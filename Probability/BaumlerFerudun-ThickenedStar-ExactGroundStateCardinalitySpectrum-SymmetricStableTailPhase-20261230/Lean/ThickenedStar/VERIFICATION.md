# Reproduction record

2026-12-30: independent clean temporary output directory and separate source/import kernel checks, Lean 4.30.0-rc1 with Mathlib. Exit 0 twice; 31 reports each, no warnings or errors, no sorry or new axioms. Source and check SHA256:

- ThickenedStar.lean: f6d05d5e255ca577b25f13fd9eb2be6953203019c97fef2040b6a2b483a37cc3
- CheckThickenedStar.lean: 475f83c44824fcd2a3ec15dcd85c05280fd2ec893abd9d37fb37826bbafe981e

The formalized object is the finite end-pattern model, not the entire probability theorem.
