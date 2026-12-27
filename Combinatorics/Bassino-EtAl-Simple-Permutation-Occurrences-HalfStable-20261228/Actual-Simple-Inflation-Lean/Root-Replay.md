# Independent verification

Exact sources compiled in fresh object directory with Lean 4.30.0-rc1 commit 714601baf118066cbf3f282361339c6d06665b2a and verified nine immutable dependency revisions per build wrapper, using already-built dependency libraries. Both proof module and standalone importer exited zero. All 21 reports distinct, 20 use only propext, Classical.choice, Quot.sound; one only propext, Quot.sound. No warnings, errors, sorry/admit/axiom/unsafe placeholders. The checked theorem is an actual permutation cardinal identity, not the stochastic limit law. This is a local fresh proof-module replay, not public CI.

Frozen hashes:
```
d783a289f5f2afb22f0fe5c92d7a8c9062910ec85dc96cea02c6171623c05033  SimpleInflation.lean
d3d409986260609ba29a5557addef90936831812b60f084408d58782e900e891  Check.lean
d177d9503d43d73d53327e788d1b03790d4b9f8396b442e9def9dc22066f37cd  build.sh
```
Root exact log SHA256 c1f7c5f5f10b6030fe3fd6ab1d8213846068eafe19a44e95fa95978ce50d0d19. `LEAN_BIN=/path/to/pinned/lean SIMPLE_INFLATION_DEPS=/path/to/pinned/.lake/packages bash build.sh`.
