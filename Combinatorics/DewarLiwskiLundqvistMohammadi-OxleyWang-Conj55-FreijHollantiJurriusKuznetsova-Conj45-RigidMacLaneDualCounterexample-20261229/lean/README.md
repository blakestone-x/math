# Lean 4 exact finite certificate

This is the actual kernel-checked arithmetic of the 28 labelled points in the four conjugation configurations, not a formalization of the full geometric matroid theorem. Twelve theorems cover the lengths, all 378 pairs and all 3,276 triples in each of the four cases, the three distinguished line memberships, determinants 6/0/0/6, and evaluation of integer quadratic-ring operations and determinants at a root of r^2-r+1=0. Projective rigidity, irreducible-component structure and dual circuit-row implications are proved in the prose manuscript, not here.

Run `LEAN_DEPS=/path/to/pinned/packages LEAN_BIN=/path/to/lean bash build.sh` using the pinned Lean 4.30.0-rc1 and prebuilt Mathlib packages specified by the script. The proof module and a standalone importer each ran successfully; the 24 reports use only propext, Classical.choice, Quot.sound or fewer. No sorry, new axioms or native_decide. Root reproduction receipt: verification.txt.
