# Verification record

Lean 4.30.0-rc1, commit 714601baf118066cbf3f282361339c6d06665b2a. Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2.

Standalone source invocation (`lean -j1 --stdin` with pinned dependency paths) returned exit status zero, with 57 axiom reports and no warnings or errors. All reported axioms were in `{propext, Classical.choice, Quot.sound}`, or none. No admitted or trusted-native bypass proof.

Frozen source SHA256:
- Full.lean: 47ca429e3557fcff84f75c6e0bd78f19fa187dff0b74e2dd33f7a27e14df163b
- Check.lean: 498464a5cc238538ba6e6f66c7901d71fe5f3b09220b7bff765e7b190a16e234
- build.sh: ca1169eba2f34adf047e2042eb8ec3da88be6366ae87aec7b610ab420338d680

The standalone checker imports the actual compiled source and repeats the exact 57 axiom reports. Run the portable script for an independent fresh module/importer check. The source proof is the full primitive-root Gauss sum interval equivalence at every odd prime power, not just coefficient arithmetic. Physical modeling and completed-square linear variant are not included.

Root independently recreated the exact frozen source and ran the pinned portable build: EXIT 0, 57 source declarations and 57 independent importer reports matched. Log omits only the local temporary build directory. This is local reproducibility, not public CI.
