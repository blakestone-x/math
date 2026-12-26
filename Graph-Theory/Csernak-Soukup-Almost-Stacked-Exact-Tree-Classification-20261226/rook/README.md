# Clearing every rectangular rook board

Research checkpoint · 26 December 2026 · Proposed hand proofs

[Paper](paper.pdf) · [Editable LaTeX](paper.tex) · [Squares and cyclic blocks](rook.md) · [Rectangles and the prism](rectangular-rooks.md) · [Path certificates](certificates.md) · [Project index](../README.md)

On a chessboard of any rectangular shape, a move spends two pebbles
on a cell and puts one on a different cell in its row or column.
There is no blocking. Put one pebble on every cell and no move is
possible. With **one more pebble than cells**, can you always finish
with one pebble, no matter how uneven the placement?

**Proposed classification.** For $1\le m\le n$ and $n\ge3$ the
rook graph $K_m\square K_n$ has
$$
 \operatorname{stack}=\operatorname{clear}=
 \begin{cases}
 8 & (m,n)=(2,3),\\
 mn+1 & \text{otherwise}.
 \end{cases}
$$
These are the least initial sizes from two at which every placement
can be reduced to one occupied vertex or one surviving pebble,
respectively. The destination is free. These are precisely the
connected nonbipartite rook boards, the convention for clearing in
[Csernák and Soukup, Definition 2.1](https://arxiv.org/abs/2610.09650v1).

The prism obstruction at seven pebbles is small enough to see directly.

```text
5 0 0
0 1 1
```

The first two moves must send to the same cell to keep a pair alive.
That pair would then have to sweep three singletons in succession.
The upper left singleton has no neighbor among the other two.
The [prism proof](rectangular-rooks.md#the-triangular-prism) also
shows by hand that eight always suffice.

## A consequence for a proposed sparse construction

Tamás Csernák and Lajos Soukup introduced these thresholds in
[April 2026](https://arxiv.org/abs/2604.22341v1). In [October, Theorem
6.11](https://arxiv.org/abs/2610.09650v1) they proved a family with
clearing number one above its order conditional on their Almost
Stacked Hypothesis. [That hypothesis fails](../critical/README.md).
Here the conclusion follows unconditionally for every uniform block
size $s\ge1$, including their $s=5$. Take $k^2$ cyclically indexed
cliques of order $s$, $k\ge2$. Completely join distinct cliques at
cyclic distance at most $k-1$ or with equal indices modulo $k$.
Both thresholds are $sk^2+1$.

We make no priority claim for sparse examples in general or for the
other family $W_k$. See [Ximing Wang, Theorem 1.3](https://doi.org/10.5281/zenodo.24648755),
[Lluis Eriksson](https://doi.org/10.5281/zenodo.24731571) and the
[comparison of techniques](rook.md#context-and-scope).
Our focus is the specific conditional theorem and the exact
classification on rook boards.

## The proof idea and the tests

Reserve a pebble on each odd cell. If $P$ pairs remain, there are
exactly $2P-1$ cells without a reserve at the target size.
A pair can follow a path of reserves, picking up each in turn.
One path need not suffice, since even a dense set of odd cells can
have an isolated cell. Missing reserves also increase the budget of
pairs. The proof spends that budget to reach the starts of several
paths. With few pairs it uses a cycle in the graph of rows and columns
to vary the starting point.

* [Constructive check](verify_rook.py) replays 1,520,181 legal moves,
  including all 43,758 placements of mass ten on the three by three
  board. See the [output](rook-check.txt).
* [Independently checked witnesses](small-rooks.json) for 18, 144
  and 2,812 classes certify every admissible set of odd cells at
  sides three, four and five, regardless of pair placement.
  [Orbit counting and start criteria](certificates.md) explain why
  these represent 256, 32,768 and 16,777,216 labeled sets.
  See the [output](small-check.txt).
* [The prism check](verify_prism.py) and [three other rectangles](verify_rectangles.py)
  use direct move search. All six failures at seven on the prism
  are relabelings of the display. [Counts](rectangle-check.txt)
  include all 1,287 mass-eight placements.
* [Square](RookArithmetic.lean) and [rectangular](RectangularArithmetic.lean)
  arithmetic lemmas are checked in Lean 4.19.0. See the [axioms](lean-check.txt).
  The path constructions and the full graph theorems are prose proofs.
  They do not depend on any finite search.

From this directory with Python 3.12, Lean and TeX Live, run the
[checks](verify.sh) and rebuild the paper as follows.

```sh
sha256sum -c SHA256SUMS
bash verify.sh
pdflatex paper.tex
pdflatex paper.tex
```

**Next question.** Which deletions of cells preserve perfect
pebblability? A useful first test is the square with one diagonal
deleted, where the parity count changes and some choices of a
common neighbor disappear. The unrestricted version of the
authors' general Theorem 6.9 also lies beyond this proof.
