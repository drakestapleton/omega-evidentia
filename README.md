# Omega Evidentia

**Pure Seeded Omega (`OM-2`) deductive proof kernel, 3-axis empirical certificate engine, self-correcting soundness ledger, and proof-to-silicon Blackwell GB10 interval core.**

## What This Unlocks

Most scientific and formal-verification workflows suffer from two silent cracks: mathematical deductions get tangled with mutable empirical data, and formal arithmetic models drift from what actually runs on GPU silicon. **Omega Evidentia** seals both cracks at once: a tiny Pure Seeded Omega (`OM-2`) binary proof kernel checks mathematical deductions with zero dataset or network access, a separate empirical certificate layer binds live SHA-256 dataset fingerprints and a 5-grade diamond evidence lattice, an append-only ledger quarantines and re-validates affected claims on patched kernels without erasing history, and the exact same outward-rounded Q28 interval arithmetic compiles down to canonical `OSC1IR` and runs across all 48 SM121 SMs of physical Blackwell GB10 silicon with zero bit mismatches.

## Honest Scope and Two-Layer Isolation

- **Layer 1 (Deductive Kernel, `build/evidentia_kernel`):** Strictly verifies binary `OMEV01` proof terms with default-zero axioms (explicit audited opt-ins only for `propext`, `Classical.choice`, and `Quot.sound`), strict positivity checks, large-elimination guards, and exact `/proc/self/exe` self-hashing. Zero dataset I/O and zero network I/O.
- **Layer 2 (Empirical Certificates, `build/evidentia_cert`):** Tracks three orthogonal axes: **Evidence Quality** (5-grade diamond lattice with Greatest Lower Bound propagation, `meet(2,3)=1`), **Mathematical Proof Status** (`UNCHECKED`, `EVIDENTIA_VERIFIED`, `LEAN_VERIFIED`, `DUAL_VERIFIED`), and **Scientific Outcome** (`SUPPORTED`, `CONTRADICTED`, `INCONCLUSIVE`). Swapping a bound dataset breaks empirical certificate verification (`rc=74`) while mathematical proof verification remains unaffected (`rc=0`).
- **Proof-to-Silicon Unity (`build/evidentia_interval_core` + `build/evidentia_gb10_interval`):** Outward-rounded Q28 dyadic interval arithmetic verified across `393,216/393,216` outputs on 48 SM121 SMs with `0` bit mismatches (`MICROKERNEL_SASS_PASS`, `payload_bytes=4194304`, `workload_kind=sm121_q28_interval_and_hill_flux_contraction`, `NVIDIA_MODS=0`, `XID_DELTA=0`).

## Milestone 1 and Milestone 2 Status (Effect: 67% (2 of 3))

Defaults: `MICROKERNEL_SASS_PASS`, `workload_kind=sm121_q28_interval_and_hill_flux_contraction`, `payload_bytes=4194304`, `NVIDIA_MODS=0`, `XID_DELTA=0`.
Lean 4 Audit Metadata: `sorry_count: 0`, `native_decide_count: 0`, `axioms: [propext, Quot.sound]`, `broken-model negative controls: 14 refuted` (`neg_ctrl_inverted_interval`, `--neg-flip-ge-gt` `rc=81`, and kernel rejections `rc=71..80`).

| Milestone | Scope | Status |
|---|---|---|
| **M1** | Pure-OM-2 `OMEV01` Deductive Kernel (`evidentia_kernel`), Shared `.espec` Dual-Emitter & 3-Way Semantic AST Verifier (`evidentia_frontend`), 3-Axis Epistemic Diamond Lattice Certificates (`evidentia_cert`), and Append-Only Soundness Re-Validation Ledger (`evidentia_reval`) | `PASS` ([Kernel Receipt](docs/evidence/M1_KERNEL_DUALCHECK_RECEIPT.md), [Cert & Reval Receipt](docs/evidence/M1_CERT_REVAL_RECEIPT.md)) |
| **M2** | Executable Proof-to-Silicon Unity: Outward-Rounded Q28 Interval Core (`evidentia_interval_core`), `OSC1IR` Binary IR Mutant Collider (`150/173` killed; `81/81` on mul/div/gate), and Live 48-SM Blackwell GB10 `393,216/393,216` 0-Diff Parity (`--neg-bitflip` `rc=72`) | `MICROKERNEL_SASS_PASS` ([Silicon Unity Receipt](docs/evidence/M2_SILICON_UNITY_RECEIPT.md)) |

## Planned Milestone (Pending Verification)

| Milestone | Scope | Status |
|---|---|---|
| **M3** | Untrusted Parallel Proof Search Checked by `evidentia_kernel`, No-Lean Release Reproduction, `LEAN_SEVERANCE` Audit, and Public Release | `NOT_RUN` |

## License

Licensed under `Apache-2.0 WITH LLVM-exception` (see [LICENSE](LICENSE) and [NOTICE](NOTICE)).
