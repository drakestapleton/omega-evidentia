# Canonical Specification Format (`.espec`) for Dual-Checked Verification

Version: 1
Owner: `src/evidentia_frontend.om` (`build/evidentia_frontend`)
Status: Normative

## 1. Purpose

A `.espec` file is the single locked, versioned mathematical specification from which `evidentia_frontend` mechanically generates:
1. A compact `OMEV01` binary proof file checked by `build/evidentia_kernel`.
2. A standalone Lean 4.36.0 `.lean` file (zero `sorry`, zero `native_decide`, zero Mathlib, 100% `#print axioms`) checked by `lean -DwarningAsError=true`.

`evidentia_frontend verify-dual` then parses ALL THREE artifacts (`.espec`, `.omev`, `.lean`) back into normalized semantic ASTs and refuses `DUAL_VERIFIED` (`rc=81`) if any definition, parameter type, assumption, operator (`>=` vs `>`, `<=` vs `<`), or conclusion diverges.

## 2. File Header

Every `.espec` file begins with three header directives (blank lines and `#` comment lines are ignored):

```text
espec_version 1
namespace <LeanNamespace>
axiom_optin <0..7>
```

`axiom_optin` defaults to `0` (zero axioms). Bits `0/1/2` correspond to `propext`, `Classical.choice`, and `Quot.sound`.

## 3. Supported Declarations

### 3.1 Definitions (`def`)

Pure helper functions used in theorem statements (unfolded identically into both `OMEV01` and Lean 4):

```text
def <name> (<p1>:<T1>) (<p2>:<T2>) : <RetType> := <expr>
```

- Supported types `<T>`: `Bool`, `Nat`, `Int`, `Prop`.
- Up to 6 parameters per `def`.
- Bodies use standard infix arithmetic/boolean expressions (`+`, `-`, `*`, `^`, `&&`, `||`, `!`, parentheses).

Example:
```text
def logicGatedAction (drugPresent:Bool) (tumorMarker:Bool) : Bool := drugPresent && tumorMarker
def attractorPotential (a:Int) (b:Int) (p:Int) (s:Int) : Int := a * p + b * s
```

### 3.2 Theorems (`theorem`)

```text
theorem <name>
  params (<p1>:<T1>) (<p2>:<T2>) ...
  assume <h1> : <prop_expr>
  assume <h2> : <prop_expr>
  conclude <prop_expr>
  proof <proof_directive>
end
```

- `params` is optional if the theorem has no universally quantified parameters.
- Zero or more `assume` lines specify hypotheses in exact order (`h0`, `h1`, ...).
- `conclude` specifies the exact proposition to prove.
- `proof` specifies the constructive elaboration strategy:

| Proof Directive | Supported Theorem Shape | OMEV01 Proof Term Emitted | Lean 4 Proof Emitted |
|---|---|---|---|
| `cic_id` | `forall (P:Prop), P -> P` | `Lam(Prop, Lam(BVar 0, BVar 0))` | `exact h` |
| `cic_const` | `forall (A:Prop) (B:Prop), A -> B -> A` | `Lam(Prop, Lam(Prop, Lam(..., BVar 1)))` | `exact ha` |
| `cic_comp` | `forall (A B C:Prop), (B->C)->(A->B)->A->C` | `Lam(..., App(BVar 2, App(BVar 1, BVar 0)))` | `exact f (g a)` |
| `refl` | Closed equality `lhs = rhs` (`Nat`, `Bool`, `Int`) | `Eq.refl ty rhs` (checked by iota WHNF) | `rfl` |
| `bool_cases <p1> [p2]` | `forall (p1:Bool)..., lhs = rhs` | Nested `EX_REC Bool` + `Eq.refl` on each branch | `cases <p1> <;> rfl` (or nested `cases`) |
| `farkas <c0> <m0> [m1 ...]` | Quantified linear `Int` inequality `H_0 -> ... -> C` | `Lam` binders + `EX_FARKAS(c0, pack(m), C)` | `by omega` |
| `farkas auto` | Quantified linear `Int` inequality (frontend synthesizes small non-neg multipliers, kernel checks exact identity) | `Lam` binders + `EX_FARKAS(c0, pack(m), C)` | `by omega` |
| `and_intro <h1_idx> <h2_idx>` | `... -> P /\ Q` where `P` is `assume h1_idx` and `Q` is `assume h2_idx` | `And.intro P Q h1 h2` | `⟨h1, h2⟩` |
| `neg_farkas <c0> <m0> ...` | Contradiction `assume H_bad ... conclude False` (broken-model negative control) | `Lam` binders + `EX_FARKAS(c0, pack(m), False)` | `by omega` |

## 4. Expression Grammar and Semantic Normalization

Supported operators (in increasing precedence):
1. `->` (implication, Prop)
2. `||` (boolean OR) / `\/` (Prop OR)
3. `&&` (boolean AND) / `/\` (Prop AND)
4. `=`, `<=`, `<`, `>=`, `>` (comparisons; strictly distinct operator tags `OP_EQ`, `OP_LE`, `OP_LT`, `OP_GE`, `OP_GT`)
5. `+`, `-` (addition, subtraction)
6. `*` (multiplication)
7. `^` (natural power)
8. `!` (boolean NOT), unary `-` (negative integer literal)

Semantic normalization rules enforced by `verify-dual`:
- ASCII and Unicode Lean operators normalize identically: `>=` == `≥`, `<=` == `≤`, `/\` == `∧`, `\/` == `∨`, `->` == `→`, `!` == `¬`.
- `OP_GE` (`>=`) and `OP_GT` (`>`) are STRICTLY DISTINCT AST nodes and NEVER normalize to one another.
- `OP_LE` (`<=`) and `OP_LT` (`<`) are STRICTLY DISTINCT AST nodes and NEVER normalize to one another.
- Parentheses affect parse tree grouping only; whitespace and comments are ignored.
- User `def` calls are checked both by definition-table equivalence and by structural correspondence inside theorem ASTs.
- All theorem parameter types, assumption counts/ASTs, and conclusion ASTs must match 1-to-1 across `.espec`, `.omev`, and `.lean` before `DUAL_VERIFIED` is emitted.

## 5. CLI Contract for `build/evidentia_frontend`

```text
build/evidentia_frontend emit <spec.espec> <out.omev> <out.lean>
build/evidentia_frontend verify-dual <spec.espec> <in.omev> <in.lean> [--no-lean] [--kernel <path>] [--lean <path>]
build/evidentia_frontend --neg-flip-ge-gt [spec.espec]
```

Exit codes:
- `0`: Emission succeeded or `DUAL_VERIFIED` passed all checks.
- `71..80`: Underlying `evidentia_kernel` rejection code propagated.
- `81`: `ERR_SEMANTIC_MISMATCH` (`verify-dual` refused `DUAL_VERIFIED` due to semantic AST divergence; mandatory exit code for `--neg-flip-ge-gt`).
- `82`: Lean compiler check failed or emitted forbidden axiom/warning.
- `83`: Parse or I/O error in `.espec` / `.lean` / `.omev`.
