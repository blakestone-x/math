# Formal scope

The two files contain 18 checked statements in Lean 4.19.0. Each statement has an axiom report in [the transcript](replay.txt). The reports use only `propext`, `Classical.choice` and `Quot.sound`. Neither file imports the previous manuscript.

* [Oscillation.lean](Oscillation.lean) proves the symmetric polynomial identity for the two endpoint shares, its nonnegativity and the resulting inequality (B) under the displayed algebraic hypotheses. It also checks the strict 46-group margin and degree saving, square mismatch, two arm increments, subtree mass and cut change, a period identity, the integer window inequality, the peak equation and a lower bound in the critical price example.
* [Distances.lean](Distances.lean) proves the quantitative Wiener comparison in [the independent argument](../reviews/ties.md) from the sorted masses, centroid and prefix inequalities. The final sequence value is a sentinel repeating the last mass. Two more statements check the doubling algebra from the frontier expression and its transfer through a minimum. These are exact algebraic implications. The existence of the Huffman representative and the required formulas for the queue are mathematical inputs.

The graph reductions, estimates leading to (B), control of the limiting errors, finite enumeration, extremum analysis and global structure are outside these files.

With `lean` and `lake` for the pinned toolchain available, set `MATHLIB_DIR` to an already built mathlib4 checkout at `c44e0c8ee63ca166450922a373c7409c5d26b00b`. From this directory run

```sh
./replay.sh
```

The script checks the revision, compiles both sources and fails on warnings, errors or `sorryAx`. The preceding draft has [its own partial formalization](../../lean/README.md).
