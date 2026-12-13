# Omega Evidentia

**Pure Seeded Omega (`OM-2`) deductive proof kernel, 3-axis empirical certificate engine, and self-correcting soundness ledger.**

## What This Unlocks

Most scientific and formal-verification workflows blur two completely different kinds of certainty: a pure mathematical deduction inside a formal model, and an empirical measurement on noisy real-world data. When a dataset changes or a proof checker has a bug, downstream claims either silently rot or get tangled in huge external toolchains. **Omega Evidentia** acts like a sealed double-hull laboratory vault: a tiny, self-contained Pure Seeded Omega (`OM-2`) binary proof kernel checks mathematical deductions with zero dataset or network access, while a separate empirical certificate layer binds live SHA-256 dataset fingerprints, a 5-grade diamond evidence lattice, first-class negative findings, and open reviewer critiques. If a kernel bug is ever found, an append-only ledger quarantines every affected claim and re-checks it automatically on the patched kernel without erasing history.

## Honest Scope and Two-Layer Isolation

- **Layer 1 (Deductive Kernel, `build/evidentia_kernel`):** Strictly verifies binary `OMEV01` proof terms with default-zero axioms (explicit audited opt-ins only for `propext`, `Classical.choice`, and `Quot.sound`), strict positivity checks, large-elimination guards, and exact `/proc/self/exe` self-hashing. Zero dataset I/O and zero network I/O.
- **Layer 2 (Empirical Certificates, `build/evidentia_cert`):** Tracks three orthogonal axes: **Evidence Quality** (5-grade diamond lattice with Greatest Lower Bound propagation, `meet(2,3)=1`), **Mathematical Proof Status** (`UNCHECKED`, `EVIDENTIA_VERIFIED`, `LEAN_VERIFIED`, `DUAL_VERIFIED`), and **Scientific Outcome** (`SUPPORTED`, `CONTRADICTED`, `INCONCLUSIVE`). Swapping a bound dataset breaks empirical certificate verification (`rc=74`) while mathematical proof verification remains unaffected (`rc=0`). Empirical replication never upgrades an empirical claim into a mathematical theorem (`rc=73`).

## Milestone 1 Status (Effect: 33% (1 of 3))

Lean 4 Audit Metadata: `sorry_count: 0`, `native_decide_count: 0`, `axioms: [propext, Quot.sound]`, `broken-model negative controls: 14 refuted` (`neg_ctrl_inverted_interval`, `--neg-flip-ge-gt` `rc=81`, and kernel rejections `rc=71..80`).

| Milestone | Scope | Status |
|---|---|---|
| **M1** | Pure-OM-2 `OMEV01` Deductive Kernel (`evidentia_kernel`), Shared `.espec` Dual-Emitter & 3-Way Semantic AST Verifier (`evidentia_frontend`), 3-Axis Epistemic Diamond Lattice Certificates (`evidentia_cert`), and Append-Only Soundness Re-Validation Ledger (`evidentia_reval`) | `PASS` ([Kernel Receipt](docs/evidence/M1_KERNEL_DUALCHECK_RECEIPT.md), [Cert & Reval Receipt](docs/evidence/M1_CERT_REVAL_RECEIPT.md)) |

## Planned Milestones (Pending Verification)

| Milestone | Scope | Status |
|---|---|---|
| **M2** | Executable Proof-to-Silicon Unity: Outward-Rounded Q28 Interval Core, `OSC1IR` Binary IR Mutant Collider, and Silicon Parity | `NOT_RUN` |
| **M3** | Untrusted Parallel Proof Search Checked by `evidentia_kernel`, No-Lean Release Reproduction, `LEAN_SEVERANCE` Audit, and Public Release | `NOT_RUN` |

## Reproducible Verification (Milestone 1)

```sh
# 1. Verify pinned Pure Seeded OM-2 compiler and baseline SU(3) kernel provenance
sha256sum -c TOOLCHAIN_PIN.sha256 docs/BASELINE_KERNEL.sha256

# 2. Static hazard audit (must exit 0 CLEAN with call_cycles=0)
omega-inspector scan --strict --json src/evidentia_kernel.om
omega-inspector scan --strict --json src/evidentia_frontend.om
omega-inspector scan --strict --json src/evidentia_cert.om
omega-inspector scan --strict --json src/evidentia_reval.om

# 3. Run deductive kernel, dual-check semantic verifier, empirical certs, and re-validation audit
./build/evidentia_kernel --selftest
./build/evidentia_frontend verify-dual specs/core_theorems.espec data/core_theorems.omev proofs/OmegaEvidentiaCore.lean
./build/evidentia_frontend --neg-flip-ge-gt specs/core_theorems.espec
./build/evidentia_cert self-test
./build/evidentia_reval audit-ledger data/evidentia_ledger.tsv
```

## License

Licensed under `Apache-2.0 WITH LLVM-exception` (see [LICENSE](LICENSE) and [NOTICE](NOTICE)).
