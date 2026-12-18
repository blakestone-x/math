# Exact counts for Bevan's four-cell monotone grids

This series gives all four exact generating functions left as question marks in the four-cell table on [PDF p. 27 of David Bevan's 2025 Permutation Patterns talk](https://sites.cs.st-andrews.ac.uk/pp25/program/slides/bevan.pdf#page=27). The other two entries are accounted for separately below. This is about exact counts, not the five basis conjectures marked on that slide or the general unicyclic enumeration problem.

| Class | Top / bottom signs | Exact enumeration | Distinct plots at size 9 |
| --- | --- | --- | ---: |
| C₀ | −− / −− | [All-decreasing proof, 3723](../bevan-c0-exact-enumeration-3723/theorem.md) | 44,240 |
| C₁ | −− / −+ | [Single-rise proof, 3722](../bevan-c1-exact-enumeration-3722/theorem.md) | 40,916 |
| C₂ | −− / +− | [Single-rise proof in the other corner, 3721](../bevan-c2-exact-enumeration-3721/theorem.md) | 33,118 |
| C₃ | −− / ++ | Double-chevron, [A163824](https://oeis.org/A163824); [separate public Lean development](https://raw.githubusercontent.com/lefttosolve2/open-math-agents/8340209/proofs/oeis-a163824.lean) | |
| C₆ | −+ / +− | Skew-merged, [Atkinson (1998)](https://www.combinatorics.org/ojs/index.php/eljc/article/view/v5i1r6) | |
| C₉ | +− / −+ | [Checkerboard proof, 3724](theorem.md) | 22,824 |

All four proofs use an Euler count of the legal cut positions of an individual permutation. Each vertical fiber is an interval, so this characteristic measures the number of connected components and counts the permutation once exactly when its legal cuts are connected. C₂ always has connected cut positions. In C₁ and C₉ a disconnected cut set has exactly two components, with different explicit classifications. In C₀ arbitrarily many components can occur, but adjacent breaks are counted by a marked insertion and the one possible skipped gap is counted separately. This explains, for each signing, why counting the allowed cut positions does not blindly overcount the underlying permutations.

The four proofs received independent internal audits and exact finite replays through size nine. No claim of external peer review or novelty priority is made. The existing C₃ and C₆ work above is not part of the four proofs.
