# Verification record

Lean 4.30.0-rc1, commit 714601baf118066cbf3f282361339c6d06665b2a. Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2.

Pinned standalone exact source via `lean -j1 --stdin` returned exit zero, 23 axiom reports, no warning/error. All reported axioms are standard Lean {propext, Classical.choice, Quot.sound} or fewer. No admitted or trusted-native bypass.

Frozen SHA256:
- Full.lean: a2e43dd93796a0e285afa1172a96e4f22d947284e469505004e99cffe7675870
- Check.lean: 3e7698e0c8617fe670f8988e1e0eaa4a5894dbacc32ec9bea25c274844a4d1ef
- build.sh: 711a585a55540785ea84fbda46db2fa56ba8ead407c7e14b1cc920a5f0412e92

The exact finite dual and concrete mesh, actual truncated subset log count, continuous floor-free upper envelope and all associated inequalities checked. Full practical-number theorem still uses the prose encoding, count extraction and asymptotic limit.

Root independently recreated the exact frozen source and ran the pinned portable build: EXIT 0, 23 source and 23 independent importer reports matched. Log omits only the local temporary build directory. This is local reproducibility, not public CI.
