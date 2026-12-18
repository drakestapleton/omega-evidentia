# Rumble (`OMRB01`) Native Pure-OM-2 Evidence Receipt

Evidence status: **`HOST_VERIFIED`** (MacBook Apple Silicon ARM64 + DGX Spark Linux AArch64).
Zero Rust, zero Cargo, zero C, zero Python, zero `musl`, zero `mimalloc`, zero Bazel, zero QEMU.

## Verified Commands & Outputs

### 1. MacBook ARM64 Mach-O (`~/.local/bin/omc`, `target a64macos`)
- Command: `timeout --kill-after=10s 120s make -C ~/workspace/omega-evidentia check-rumble-macos`
- Output:
  - `GATE_RUMBLE PASS` (positive `OMRB01` / LEB128 / interval / cofibration / `Sys` / `Coe` / `HCom` / `Box` / `Cap` / `V` / `Bag` HIT / `sealed` tests + `NC1..NC6` negative controls)
  - `rumble_front --emit-demo` + `rumble_kernel --verify-omrb`: `RUMBLE VERIFIED OK` (exit `0`)
  - `rumble_front --emit-bad-trust` (`WPART_TRUST_DEF=17`) + `rumble_kernel --verify-omrb`: `RUMBLE VERIFY FAIL` (exit `77`)
  - 1-byte payload flip in `demo.omrb` + `rumble_kernel --verify-omrb`: `RUMBLE VERIFY FAIL` (exit `74`)
- 2x deterministic `omc` output SHA-256 (`build/macos/rumble_kernel.om`):
  - `b4cfa1dd249743eb15d9a8a00fd6b52bb30b10bacb89e609e9686e32aca17f5f` (byte-for-byte identical)
- Note on pre-existing baseline: untouched `src/evidentia_kernel_v2.om` hits `omc: line 3663: error 12` on MacBook `~/.local/bin/omc`; `src/evidentia_store.om` compiles cleanly.

### 2. DGX Spark Linux AArch64 (`~/omega-mv/seed/out/omc`, isolated `/tmp/omega-evidentia-rumble-test`)
- Command: `timeout --kill-after=10s 120s make OMC=/home/drakestapleton/omega-mv/seed/out/omc check-rumble`
- Output: `GATE_RUMBLE PASS`, `RUMBLE VERIFIED OK` (exit `0`), trust-part refusal (exit `77`), 1-byte flip refusal (exit `74`), `Rumble CLI + gate checks passed`
- 2x deterministic `omc` output SHA-256 (`build/rumble_kernel.om`):
  - `145284e84e65966f72bf40d8e6296ed41789d313972b9c1e4cb2d9d0779d3d43` (byte-for-byte identical)

### 3. Native Evidentia OMEV02 Proof Replay (`specs/native/rumble_core.evp`)
- Authored `Rumble.Eq`, `Rumble.refl`, `Rumble.transport`, `Rumble.symm`, `Rumble.trans` with zero axioms.
- Replayed on Spark with `/home/drakestapleton/workspace/omega-evidentia/build/evidentia_kernel_v2 --verify-v2 /tmp/rumble_core.omev2 --no-axioms`:
  - `OMEV02_KERNEL_V2_PASS profile=1 decls=5 slab_merkle_root=46969a8846ffac5d1b07fcf4de83d76ea4de74ae706b518e5722d151d7135a24`
  - `payload_sha256=e8498be70ba6bcd0cfd424b76f450574a7d8d4d3db3414fe6e3193ccaae98195`

## Negative Controls Summary

| Control | Fault Injected | Observed Exit | Expected |
| --- | --- | ---: | ---: |
| `NC1` | `WPART_TRUST_DEF (17)` / unauthorized `WPART_AXIOM (8)` | `77` | `77` (`R_ERR_TRUST_PART`) |
| `NC1b` | Open blank / omitted proof tag (`51` / `52`) | `71` | `71` (`R_ERR_SORRY`) |
| `NC2` | Step budget exhaustion (`step_limit = 1`, never wraps) | `80` | `80` (`R_ERR_CAPACITY`) |
| `NC3` | Duplicate / substituted declaration ID | `74` | `74` (`R_ERR_CORRUPT`) |
| `NC4` | Disagreeing `Sys` overlap / non-total `Sys` / `HCom` boundary mismatch | `76` | `76` (`R_ERR_DEFEQ`) |
| `NC5` | Non-strictly-positive `Self -> Self` / bad `PathCon` boundary | `78` | `78` (`R_ERR_STRICT_POS`) |
| `NC6` | 1-bit flip in `OMRB01` capsule / invalid DAG back-edge | `74` | `74` (`R_ERR_CORRUPT`) |
