# Actual dyadic near-unit-density covering-word formalization

Seven Lean modules plus a standalone importer; fresh author and director kernel replays passed. 60 checked names, 120 axiom reports in each replay (96 standard-three, 8 propext and Quot.sound, 12 propext, 4 no axioms); no admissions or new axioms.

The actual theorem `PinwheelDyadic.near_unit_word` constructs a total integer word from a reflected, saturated Daily schedule with stated positive-gap assumptions and an arbitrary positive rational ε. Each output gap is a positive integer, all repeated positions respect that gap, and the exact sum of reciprocal gaps lies strictly between 1 and 1+ε. `Periodic.lean` proves actual periodicity when the input is periodic. Further modules prove the exact clock quotas, all-integer dyadic partition, and reverse rational frequency and deviation-density bounds.

This is literal mathematical completeness under the explicitly stated source hypotheses. It is not the complete formalization of the complexity theorem: source reflection, extraction of cyclic gap data from an arbitrary covering schedule and final reverse assembly, binary bit-size bound, PSPACE membership/hardness inference remain prose or separate packages. The previous finite reverse-slack package is [here](../Lean-Actual-Finite-Reverse-Slack/README.md).

Lean 4.30.0-rc1 (commit 714601baf118066cbf3f282361339c6d06665b2a), pinned dependency revisions in build.sh. Run `CLONECHAIN_DEPS=/path/to/pinned/.lake/packages LEAN_BIN=/path/to/lean bash build.sh` with the listed dependencies built. The build uses a fresh temporary directory.

Root replay log SHA-256: 4db37977318d3ef4e749fa72e096855fa658bec20a9e4567afe8c6ce8423913e. Source and logs are included, no precompiled oleans. AI-assisted proof; external review pending.
