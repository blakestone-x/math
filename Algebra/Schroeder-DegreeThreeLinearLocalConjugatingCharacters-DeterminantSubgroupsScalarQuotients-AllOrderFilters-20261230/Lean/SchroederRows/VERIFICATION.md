# Reproduction record

2026-12-31: independent clean temporary output and separate source/import kernel runs. Exit 0 twice, 53 reports each, standard Lean axioms only or fewer, no warnings/errors/sorry/new axioms. Both output logs are byte-identical.

- SchroederRows.lean: 1445557be38b138d05e281180c1b299987102f5232ee6acd5d95fcc76793d13c
- CheckSchroederRows.lean: e78aa78d8b6abb01cbce86adfb9db8e44d1a01f5e545f3a8c1782f0c8f41aa04

The actual formalized results are conditional numerical row identities and bounds, not the complete group-theoretic conjecture proof.
