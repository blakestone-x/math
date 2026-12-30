# Verification record

Lean 4.30.0-rc1 (714601baf118066cbf3f282361339c6d06665b2a); Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2. The exact pinned standalone source returned exit zero, 56 axiom reports, no warnings or errors. All reported axioms are in the standard Lean basis {propext, Classical.choice, Quot.sound} or fewer. No admitted proofs or trusted-native bypass.

Frozen SHA256:
- Full.lean: 0f38dc4ecfbf70d99432776b88705afb142f87dd865b79e8ee1f14285cc19d94
- Check.lean: b13a7ebaf84772d9d1fa72e71b0f1b2e41b4ed882b5e6df0455cda68f91b3ab7
- build.sh: 76e90bc3cad87bff6d9763a405d839d51b3c5853bf3a82e05080a06710c484a2

Portable build compiles the actual source and independently imports it, comparing all 56/112 reports. Exact negative finite test theorem, literal integer chain monomial squares and supports, three least-miss bounds, explicit weighted and sharp harmonic counting estimates, and zero-density epsilon theorem are actual checked propositions.

Independent root clean-directory pinned replay: PASS, 56 declarations and 112 matching standard-or-fewer axiom reports; all frozen source hashes matched. Local replay, not public CI. See portable-replay.log.
