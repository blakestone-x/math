# Verification record

Lean 4.30.0-rc1, commit 714601baf118066cbf3f282361339c6d06665b2a. Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2.

Pinned standalone exact source via `lean -j1 --stdin` returned exit zero, 53 axiom reports, no warning/error. Every report is within the standard Lean foundation {propext, Classical.choice, Quot.sound} or fewer. No admitted proofs or trusted-native bypass.

Frozen source SHA256:
- Full.lean: 71a83a40a31f46f6948fe4e4e3d0d7d36d7db91ce1e513517fb77acffc1febbc
- Check.lean: 431ff1f7e9a6ecc1507af0cea9698e4404ab93f8f0cadb978b0ddba210c28b54
- build.sh: 6a0bd254534e2c772c5604246b3245889e513a69d64fec560fa53f301a4ceab5

Run portable build.sh to independently compile and compare source/importer reports. Full actual matching polynomial submodule edge-addition, universal thresholds, balanced sharp examples and multipartite equivalences checked. Source Dunkl duality/Hilbert series transfer remains prose.

Root independently recreated the exact frozen source and ran the pinned portable build: EXIT 0, 53 source and 53 importer reports matched. Log omits only the local temporary directory. This is local reproducibility, not public CI.
