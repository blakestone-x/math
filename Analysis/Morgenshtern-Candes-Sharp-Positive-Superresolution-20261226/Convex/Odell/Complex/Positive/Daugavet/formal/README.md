# A three-dimensional counterexample in Lean

27 December 2026. This proves a negative answer to Question 5.4 of [Dantas, Martínez-Cervantes, Rodríguez Abellán and Rueda Zoca](https://arxiv.org/abs/2007.05288v1) in the concrete model of the ordinary real free Banach lattice over the three-dimensional cube. Read [the written proof and identification](../cube.tex) alongside the source.

For a real linear functional on the cube take its values on the four vertices whose coordinates multiply to 1. These sum to zero and any four real numbers summing to zero arise uniquely, since three of the vertices are independent. Together with their negatives they suffice to test the norm by convexity. In [Cube.lean](Cube.lean), `Row` is this entire hyperplane over the reals. The sublevel predicate Cap quantifies over every finite list of rows and every system of nonnegative real weights. It means that the free norm is at most the stated number. Exact says this bound is least. Regular is continuity and positive homogeneity. Octahedral uses arbitrary finite families of regular exact unit functions, arbitrary positive real errors, and a common regular exact unit witness.

* [Envelope.lean](Envelope.lean) derives a common convex majorant by separating two convex sets in real four-space. The proof assumes only the full tuple bound. No smoothness, representation axiom or polyhedral duality oracle is used.
* [Sharp.lean](Sharp.lean) proves the upper bound once a coefficient is at least one quarter.
* [Witness.lean](Witness.lean) provides the triangles of rows, all unit norm equalities and simultaneous attainment.
* [Answer.lean](Answer.lean) proves CubeFBL.sharp and CubeFBL.negative. The simultaneous guarantee for the four tests is exactly 7/4. Even an arbitrary function satisfying the unit-ball tuple bound cannot do better.

The passage from the universal definition to the standard function representation and its four-coordinate identification is written mathematics. The lower estimate for **every other family** in the paper is also outside Lean. The general classifications and subsequent results are separate written proofs.

Run with a built mathlib4 checkout at revision `58f6e1abecd1dd1ec62c854c5c1d0aa266502bcf` and Lean 4.37.1.

```bash
set -o pipefail
bash check.sh /path/to/mathlib4 | diff -u receipt.txt -
```

The script builds fresh object files with warnings treated as errors. [Receipt](receipt.txt) gives the exact compiler build, mathlib revision, source hashes and 18 axiom reports. The reported axioms are propext, Classical.choice and Quot.sound throughout.
