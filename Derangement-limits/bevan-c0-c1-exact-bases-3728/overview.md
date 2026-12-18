# The complete fully occupied 2×2 monotone grid table

[Pictured signings from David Bevan's Permutation Patterns 2025 slides, PDF p. 27](https://sites.cs.st-andrews.ac.uk/pp25/program/slides/bevan.pdf#page=27). In the table, top and bottom row signs are in picture order. The four question-mark generating functions now have exact proofs. All five proposed basis cardinalities also have complete certificates. The double-chevron counting result and the skew-merged counting and basis results were established separately and are credited below.

| Class | Signs | Exact enumeration | Complete basis |
| --- | --- | --- | --- |
| C₀ | −− / −− | [Exact generating function](../bevan-c0-exact-enumeration-3723/theorem.md) | [35 patterns](theorem.md) |
| C₁ | −− / −+ | [Exact generating function](../bevan-c1-exact-enumeration-3722/theorem.md) | [36 patterns](theorem.md) |
| C₂ | −− / +− | [Exact formula](../bevan-c2-exact-enumeration-3721/theorem.md) | [10 patterns](../bevan-c2-ten-pattern-basis-3725/theorem.md) |
| C₃ | −− / ++ | [A163824](https://oeis.org/A163824) and [separate Lean proof](https://raw.githubusercontent.com/lefttosolve2/open-math-agents/8340209/proofs/oeis-a163824.lean) | [14 patterns](../bevan-c3-14-pattern-basis-3727/theorem.md); candidates previously listed in reverse orientation |
| C₆ | −+ / +− | [Atkinson (1998)](https://www.combinatorics.org/ojs/index.php/eljc/article/view/v5i1r6) | Classical skew-merged basis: `2143,3412` |
| C₉ | +− / −+ | [Exact generating function](../bevan-c9-exact-enumeration-3724/theorem.md) | [32 patterns](../bevan-c9-32-pattern-basis-3726/theorem.md) |

The remaining signings are plot symmetries of these six rows. In top-left, top-right, bottom-left, bottom-right order, the orbits are:

```
C0  ---- ++++
C1  ---+ +--- ++-+ +-++
C2  --+- -+-- +++- -+++
C3  --++ ++-- +-+- -+-+
C6  -++-
C9  +--+
```

Horizontal reversal swaps the columns and flips all signs, vertical reversal swaps the rows and flips all signs, and permutation inversion exchanges the top-left with bottom-right, preserving the other two. These transformations preserve enumeration and transport pattern bases. The table concerns fully occupied two-by-two grids, not all unicyclic grids. All new proof packets were independently audited internally; no external peer review or priority claim is made.
