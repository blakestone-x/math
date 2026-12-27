# Independent fresh integrated Lean replay

December 27 2026 UTC. Compiler Lean 4.30.0-rc1 714601baf118066cbf3f282361339c6d06665b2a, Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2 and pinned packages in wrapper. Both actual modules EXIT0 and independent standalone importer PASS. 64 unique theorem reports: 52 [propext, Classical.choice, Quot.sound], 11 [propext, Quot.sound], one [propext]. No warnings/errors/sorry/admit/custom axiom declaration. Exact SHA256:

- CylinderETD.lean 94bec8c6b11eae121dd588006195deac01016d4fa986dad09474309cdff2fea5
- CylinderETDGraph.lean 93a907371e418649ce7b9dba27a35c408efe3010cf6742c519dbf78582448f05
- Check.lean 209d9f6c16c9306c3b85d6d85bbd61464d5f31159be55a47dd30180125a89a6f
- build.sh 3d79381bf0a2ed8c0ad818bca6f8b6f56f480ab8f63605392f97792d06cccfac
- replay log 9d6a8f091574231063e01e0d12e132e9e04cb2f185c111f503b896ffdd7d0f17

Final `actualCylinder_ETD_classification` has precisely m≥2, n≥3, k≥1, and the finite subset condition in actual graph, equivalent to stated odd/even families. No other source question asserted formal in this package. Local independent fresh replay, not public CI.


## Independent combined replay including total-domatic components

27 December 2026, 20:38 UTC. Fresh pinned build with all three modules and standalone Check importer: all exited 0. **242 axiom reports, 121 distinct (64 ETD and 57 new domatic), only Classical.choice, Quot.sound, propext or subsets.** No compiler warning/error, sorry, admit, native_decide or custom axiom. Exact SHA256:

- CylinderETD.lean: 94bec8c6b11eae121dd588006195deac01016d4fa986dad09474309cdff2fea5
- CylinderETDGraph.lean: 93a907371e418649ce7b9dba27a35c408efe3010cf6742c519dbf78582448f05
- CylinderDomatic.lean: 0f9d9c74f9d9564085c186418c78f8b91d2d584aa87f74baf94a8e1c9e6491e6
- Check.lean: 0a4696015485d00d87f763e47abdbce912795d019e1c3d2a3cfd52036c4e5e15
- build.sh: eb80e72f94a03c081e198cf67125eeaf8e45c7d56e26c43f5f438fccb5d2e200

Actual graph coupon-coloring impossibility at height 4 widths 4,8 and all 16 positive finite templates with their seams are checked; arbitrary composition, height 2/3 full rules and injective chromatic remain written proofs. No public CI claimed.


## Independent complete four-module replay

27 December 2026, 20:44 UTC. Fresh pinned build of all four modules plus standalone importer passed EXIT0, no warnings/errors. 352 axiom reports, 176 distinct (64 ETD and 112 total-domatic), standard axioms only. No sorry/admit/native_decide/custom axiom. New exact SHA256: CylinderDomaticCompose.lean 3924a838e6180d50795d00375197ea0e0bbe9dd13bbbcf9e091ac652fb47f056; Check.lean 2311de655770739fd83bd3e70d45ef2cc35d409a857db814e935f82564ad8026; build.sh a1982b66c856bc28e35a6f0f96a992ae3ccde8472ad869c1041a5df2be0c31f2. The earlier three exact sources unchanged.

The actual graph theorem `CylinderDomatic.total_domatic_exact` is the greatest k for which the canonical graph has a Fin k coupon coloring. This gives total-domatic number 2 in the three exceptional classes and 3 otherwise, every m≥2,n≥3. Full ETD classification remains checked. Injective chromatic theorem remains a written proof, not part of this formal verification.
