# Sharp pressure multiplicity for planar bubbles with isolated interior faces

[Read the corrected 21-page paper (v3)](chains.pdf) · [LaTeX source](chains.tex) · [Bibliography](references.bib)

**Correction, December 13, 2026.** In the [archived version](https://github.com/blakestone-x/math/blob/f2e95df6746f5acb68e7a0bba43e7b702907d8a1/Square-Partitions/planar-pressure-multiplicity-review-manuscript-1844/chains.pdf), p. 15 incorrectly gave 4 as the exact scaled line penalty coefficient. The correct value is 12. The archived checks at 4 still prove lower bounds. Both theorem statements and all pressure counts are unchanged. The [erratum](https://github.com/blakestone-x/math/blob/1731b0326f87d2b7a8cf1cecf3d8c2fac882e9d4/Square-Partitions/straight-edge-reduction-erratum-1853/README.md) gives the derivation, affected passages and a [comparison](https://github.com/blakestone-x/math/blob/1731b0326f87d2b7a8cf1cecf3d8c2fac882e9d4/Square-Partitions/straight-edge-reduction-erratum-1853/compare.py) of 19 certificate rows at both coefficients.

How many different strictly stable planar bubble clusters can have the **same labelled pressure vector and the same oriented topology**? With $N\ge3$ bounded faces, no two interior faces sharing an edge, and pairwise distinct positive pressures sufficiently close in ratio to one, the sharp maximum is

$$
5^{\lfloor(N-2)/5\rfloor}.
$$

The maximum is attained on open pressure sets arbitrarily near equality, in one suitable topology for each $N$. It is not a sum over topologies. For example, one 17-face topology admits exactly **125** strictly stable realizations at the same 17 distinct pressures.

There is no fixed-area multiplicity claim. Each equilibrium passes a stability test preserving *its own* individual areas. Across different equilibria those areas may change. These are not asserted to minimize globally. The bound is restricted to actual connected complementary faces, with no two hidden from the exterior adjacent to one another. The allowed pressure spread may depend on $N$.

## Reading guide

- Pages 1–2 state the two theorems and their scope. See the [earlier single-flower paper](https://github.com/blakestone-x/math/blob/f9692304c5a80212bdd7c9a1d3a63599184eec1b/Square-Partitions/planar-flower-pressure-coordinates-review-manuscript-1807/pressure.pdf) for the pressure-coordinate question.
- Pages 3–8 prove the upper bound: [contact structure](https://github.com/blakestone-x/math/blob/f9a36480da354f3b27d90000618e9686009322ee/Square-Partitions/isolated-interior-stars-pressure-count-1817/structure.md), [dissection and assembly](https://github.com/blakestone-x/math/blob/f9a36480da354f3b27d90000618e9686009322ee/Square-Partitions/isolated-interior-stars-pressure-count-1817/theorem.md), and [six angular moments](https://github.com/blakestone-x/math/blob/1db2f7f024df4cd385879e99bfd0ea759e3b599f/Square-Partitions/complex-sixfold-moment-elimination-1804/lemma.md).
- Pages 9–13 construct the simultaneous quintic singularities and prove that the [short contacts open](https://github.com/blakestone-x/math/blob/d57a301bb83351c0b359197f9f314d48e408ec42/Square-Partitions/flower-chain-product-pressure-multiplicity-1831/geometry.md). Figure 3 is a limit with marked zero-length arcs, not itself an admissible two-fan equilibrium.
- Pages 14–16 prove [strict stability for every finite chain](https://github.com/blakestone-x/math/blob/d57a301bb83351c0b359197f9f314d48e408ec42/Square-Partitions/flower-chain-product-pressure-multiplicity-1831/stability.md). A correction cancels between neighboring modules, so four exact matrix calculations suffice for all lengths.
- Pages 17–20 obtain all regular branches and [complete the remaining sizes](https://github.com/blakestone-x/math/blob/1793544e0704fa7b91b4d2c583ff585d079c23da/Square-Partitions/flower-chain-terminal-pressure-multiplicity-1833/theorem.md) using terminal additions, a separate eleven-face construction and four small patches. Page 21 provides references and pinned calculations.

All proof inputs are linked at fixed revisions. For the finite modular rank calculation use C++17 as specified on page 21. The single-fan coefficient check uses Python with SymPy. For stability run `python3 -IB check.py` with assertions enabled in each of the [chain](https://github.com/blakestone-x/math/blob/d57a301bb83351c0b359197f9f314d48e408ec42/Square-Partitions/flower-chain-product-pressure-multiplicity-1831/check.py), [ordinary addition](https://github.com/blakestone-x/math/blob/c742211a32a25ce0cdd6aeb0c2f34291d943f0cb/Square-Partitions/decorated-planar-flower-pressure-examples-1820/check.py) and [terminal](https://github.com/blakestone-x/math/blob/1793544e0704fa7b91b4d2c583ff585d079c23da/Square-Partitions/flower-chain-terminal-pressure-multiplicity-1833/check.py) directories, comparing the corresponding `replay.txt`. These three tests use standard-library rational arithmetic.

**Status.** AI-assisted research manuscript for mathematical review. The source arguments and exact computations have internal checks, not external peer review or formal proof verification. No claim of priority.

## Build

Use TeX Live with pdfLaTeX, BibTeX, Palatino/Pazo and Courier fonts, and TikZ. The five figures are vector drawings in the source. In a clean directory containing the two source files:

```sh
export TZ=UTC SOURCE_DATE_EPOCH=1797120000 FORCE_SOURCE_DATE=1
pdflatex -interaction=nonstopmode -halt-on-error -no-shell-escape chains.tex
bibtex chains
pdflatex -interaction=nonstopmode -halt-on-error -no-shell-escape chains.tex
pdflatex -interaction=nonstopmode -halt-on-error -no-shell-escape chains.tex
```

This PDF used pdfTeX 1.40.26. Fonts and package versions can affect line breaks and binary hashes.
