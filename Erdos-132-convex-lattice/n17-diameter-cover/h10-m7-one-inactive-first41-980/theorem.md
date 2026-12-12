# Forty-one seven-diameter types excluded in the one-inactive ten-hull case

**Theorem.** A hypothetical 17-point Erdős–Pach #132 counterexample with ten strict hull vertices, seven diameter pairs and exactly one diameter-inactive hull vertex cannot belong to any of the 41 dihedral types in the following groups. Types are numbered by the published batch-972 Python census.

| Initial hull second-distance markings | Types | Admitted after coupled filter | Completed exact chambers |
|---|---:|---:|---:|
| At most 37 | 14 | 167 | 334 |
| Exactly 64 | 15 | 435 | 870 |
| Exactly 93 | 12 | 990 | 1,980 |

Use the [one-inactive active-cycle footprint and marking rules](https://github.com/blakestone-x/math/blob/5425fcba5fb57d8e3f2cba9fb30ab62b9b562872/Erdos-132-convex-lattice/n17-diameter-cover/h10-one-inactive-adjacency-972/theorem.md) and the [four-cycle and mandatory-sponsorship filter](https://github.com/blakestone-x/math/blob/57f431f70196cc97cdbaf97e5bf0b79f0510d2fc/Erdos-132-convex-lattice/n17-diameter-cover/h10-one-tree-c4-973/theorem.md). The latter proof works for one inactive hull vertex independently of the diameter multiplicity. In particular the eight-diameter-only hull cap is not applied. The combined checker regenerates every surviving mask from the canonical diameter shapes; the first two groups have no final rank word. The single budget row in the third group (type 59) is rerun at a larger cutoff: both chambers complete, in 35,323 and 92,443 visits, with no leaves. Type 20 produces two occurrences of the same word `358887531245787542468876235678234571246135232`. Its anchored mixed Gram cubics have full 120-dimensional coefficient span modulo 1009, implying full rational span and ruling out any positive real squared-length assignment.

Replay using python3 verify.py, or python3 verify.py --accelerated with the preexisting C++17 exact hot loops. The proof leaves 43 of 84 one-inactive seven-diameter types and says nothing about the all-active case.
