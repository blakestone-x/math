# Independent fresh integrated Lean replay

December 27 2026 UTC. Compiler Lean 4.30.0-rc1 714601baf118066cbf3f282361339c6d06665b2a, Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2 and pinned packages in wrapper. Both actual modules EXIT0 and independent standalone importer PASS. 64 unique theorem reports: 52 [propext, Classical.choice, Quot.sound], 11 [propext, Quot.sound], one [propext]. No warnings/errors/sorry/admit/custom axiom declaration. Exact SHA256:

- CylinderETD.lean 94bec8c6b11eae121dd588006195deac01016d4fa986dad09474309cdff2fea5
- CylinderETDGraph.lean 93a907371e418649ce7b9dba27a35c408efe3010cf6742c519dbf78582448f05
- Check.lean 209d9f6c16c9306c3b85d6d85bbd61464d5f31159be55a47dd30180125a89a6f
- build.sh 3d79381bf0a2ed8c0ad818bca6f8b6f56f480ab8f63605392f97792d06cccfac
- replay log 9d6a8f091574231063e01e0d12e132e9e04cb2f185c111f503b896ffdd7d0f17

Final `actualCylinder_ETD_classification` has precisely m≥2, n≥3, k≥1, and the finite subset condition in actual graph, equivalent to stated odd/even families. No other source question asserted formal in this package. Local independent fresh replay, not public CI.
