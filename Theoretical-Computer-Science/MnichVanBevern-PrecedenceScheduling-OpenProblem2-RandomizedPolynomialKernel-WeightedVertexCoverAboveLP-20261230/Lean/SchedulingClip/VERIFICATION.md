# Reproduction record

2026-12-30: independent clean temporary output and separate source/import kernel runs. Exit 0 twice, 46 reports each: 45 with standard axioms and one with none. No warnings, errors, sorry or new axioms. Exact output for source and import is byte-identical.

- SchedulingClip.lean: 31ff3de266c04e02c6fffaa97d13fb505efd43713f36895e54a1acd9a7681454
- CheckSchedulingClip.lean: 4e327a0b52ce94a609a7adca12d840c33485e798a268edbd5b6f0dfbab4fff5c

This covers the finite mathematical reduction, not its complete algorithmic complexity proof.
