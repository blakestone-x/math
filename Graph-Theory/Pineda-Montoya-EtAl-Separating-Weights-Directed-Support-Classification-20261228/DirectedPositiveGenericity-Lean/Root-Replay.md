# Independent pinned clean proof-module replay

All seven sources copied into a fresh object directory, with pinned Lean commit 714601baf118066cbf3f282361339c6d06665b2a and nine immutable dependency revisions as checked by `build.sh`. Build each source and separately compile the importer. All eight compiler invocations exit 0. Results: RankOnePencil 11, DirectedCycleCoeff 39, DirectedConnectivity 5, DirectedMoving 45, DirectedSeparation 23, DirectedCertificate 26, DirectedGenericity 7. Exactly 156 distinct theorem reports verified in Check.log: 153 depend on propext, Classical.choice, Quot.sound; 3 depend on propext, Quot.sound only. No warning/error or prohibited placeholders. This is a fresh replay with pinned prebuilt dependency objects, not an assertion of a new public clean checkout CI run.

Frozen source SHA256:
```
2767540ade556a220d8120d34777f9cce82919f683e0f2f5eee2904f417f1e1c  RankOnePencil.lean
955f8417ec14d52cf32062f5aa3fbe4124da9c4f43344a0bbcac38536803f0b7  DirectedCycleCoeff.lean
13509a0494595a51e551dbd6ad3db77de957c9ce209599311df9cd7c9850237c  DirectedConnectivity.lean
8577a2323db0e359d8f929740a9d2581fdfc589198df6d72c485748ae63b2c8e  DirectedMoving.lean
e2665ba6be9e16b39f2531c0c9aaae5f41515eef0f5c3a6328b65c7cb12da6c2  DirectedSeparation.lean
d1710712ce1a859cbfa48f56da916a120a35ccb5ae774d43dbcb70745354536f  DirectedCertificate.lean
8d266872b0da780f4304644c01171ffcb0ffccc721cc4a283269164a9a8633bb  DirectedGenericity.lean
49cb2d69aba7790b1962d735ed601fc67841f18cfaf0bf954497181729618ce8  Check.lean
affdadd5f1838d45d9a3d3af1439f181effd1e93868aadbfba7322de3ea75d01  build.sh
```
Root independent transcript SHA256 bec2dd293150ec946337e2afc1cf56d2c1643da8facbd42b3166bb39d865eaba (includes temporary path). Reproduce `LEAN_BIN=/path/to/lean DIRECTED_GENERICITY_DEPS=/path/to/pinned/.lake/packages bash build.sh`.
