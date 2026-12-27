# Independent fresh root replay

December 27, 2026 UTC. The actual exact sources were copied into a fresh directory and compiled independently using the pinned Lean 4.30.0-rc1 compiler (714601baf118066cbf3f282361339c6d06665b2a) and Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2 plus pinned dependencies. Both source modules EXIT0 and standalone importer PASS. 64 distinct theorem reports: 63 propext, Classical.choice and Quot.sound; 1 propext and Quot.sound. No warnings/errors, no sorry/admit or custom-axiom declaration in source or importer. Exact SHA256:

- SquareCES.lean 3af1920a6db0e59eb192be109d42e7d52c66e3c762e5021031096969816782c6
- SquareCESWitness.lean 7ed437bb8c2166b54c4b4358c92540a214063fc3b051fcbf5a07f16527e61e04
- Check.lean d547fae796763a11d42fbfcb5ae6abd6df352806cd110477916323764e9f3733
- build.sh 8432668e6e202ed5319179a94fb8458b3dae7e8c3df8a715dc2fe4b965a4726e
- root replay log b10fea7b4e53f2677d93370b4be519bf73f3cdf697a56a2a0205693d95df0a0f

The exact final `actual_witness` theorem asserts Q PSD with rank 4, W Hermitian and non-PSD, product block-positivity, and witness zero-span proper. `square_counterexample` asserts the actual subspace rank, support and nonspanning properties. No witness optimality claim.
