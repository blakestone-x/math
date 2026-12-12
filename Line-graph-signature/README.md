# The signature of line graphs at fixed cyclomatic number

Let $f(c)$ be the largest possible number of positive minus negative adjacency eigenvalues of the line graph $L(G)$, where $G$ ranges over all finite connected simple graphs with $|E(G)|-|V(G)|+1=c$.

**12 December 2026 · Candidate for every rank.** The [new argument](all-ranks/README.md) replaces the rank-by-rank search by induction on a bridgeless graph with degrees two and three. [Proof draft](all-ranks/proof.pdf) · [Editable source](all-ranks/proof.tex). Independent review remains open. The earlier fixed-rank results below stand separately.

For all $c\ge2$ the maximum satisfies $f(c)\le\lfloor2c/3\rfloor$. The acyclic-matching theorem and exact search give further sharp values above nine independent cycles. The manuscript treats arbitrary graph order, subdivisions and attached trees. [New exact values, general bounds and complete verification](forest-bounds.md)

## Latest exact cases in this review batch

For arbitrary graph order, the sharp maxima are [30 at rank 60](rank-sixty-exact-max.md), [31 at rank 61](rank-sixty-one-exact-max.md), [31 at rank 62](rank-sixty-two-exact-max.md), [32 at rank 63](rank-sixty-three-exact-max.md), [32 at rank 64](rank-sixty-four-exact-max.md), [33 at rank 65](rank-sixty-five-exact-max.md), [33 at rank 66](rank-sixty-six-exact-max.md), [34 at rank 67](rank-sixty-seven-exact-max.md), [34 at rank 68](rank-sixty-eight-exact-max.md), [35 at rank 69](rank-sixty-nine-exact-max.md), [35 at rank 70](rank-seventy-exact-max.md), [36 at rank 71](rank-seventy-one-exact-max.md), [36 at rank 72](rank-seventy-two-exact-max.md), [37 at rank 73](rank-seventy-three-exact-max.md), [37 at rank 74](rank-seventy-four-exact-max.md), [38 at rank 75](rank-seventy-five-exact-max.md), [38 at rank 76](rank-seventy-six-exact-max.md), [39 at rank 77](rank-seventy-seven-exact-max.md), [39 at rank 78](rank-seventy-eight-exact-max.md), [40 at rank 79](rank-seventy-nine-exact-max.md), [40 at rank 80](rank-eighty-exact-max.md), [41 at rank 81](rank-eighty-one-exact-max.md), [41 at rank 82](rank-eighty-two-exact-max.md), [42 at rank 83](rank-eighty-three-exact-max.md), [42 at rank 84](rank-eighty-four-exact-max.md), [43 at rank 85](rank-eighty-five-exact-max.md), [43 at rank 86](rank-eighty-six-exact-max.md), [44 at rank 87](rank-eighty-seven-exact-max.md), [44 at rank 88](rank-eighty-eight-exact-max.md), and [45 at rank 89](rank-eighty-nine-exact-max.md). Each proof links the upper bound, exact witness and replay files. These are fixed-rank results, not a proof of the unrestricted conjecture. The [rank-90 witness](rank90-witness/README.md) certifies a lower bound of 45.

## Arbitrary-order structural work

The [cotree reservation theorem](cotree-reservation/README.md) combines certified local dimer savings without spending extra pairs on the compression edges. It gives an all-even-rank zero-excess class theorem for positive-complete optimal partitions with at most five exposed ordinary vertices, and an exact criterion for pseudoforest compression. For cactus compressions, an [exact bipartite matching criterion](cotree-cactus/README.md) computes how many local savings can be kept. The [cyclic-connectivity theorem](cotree-cyclic-connectivity/README.md) proves the zero-excess bound at every even rank for cyclically six-edge-connected cubic cores, with additional cyclic-four and cyclic-five classes. The [marked-excess work](marked-excess-cyclic-connectivity/README.md) gives an exact connectivity-loss obstruction and [direct positive-excess classes](marked-excess-cyclic-connectivity/small-excess.md), including [all excess counts through eight](marked-excess-cyclic-connectivity/excess-eight.md) in cyclically six-edge-connected hosts. The [marked-component reconfiguration theorem](cotree-cyclic5-pseudoforest-reconfiguration.md) covers cyclically five-edge-connected zero-excess hosts with at most eight marked unicyclic components, including all marked forests. A [uniform quotient matching bound](linear-high-order-bound/README.md) replaces the fixed high-order mark cutoff by sufficient linear-in-rank bands. The [portable necklace repair](portable-literal-necklace-improvement.md) handles literal subcubic quotients with a direct connector. These results do not close the general conjecture.

## Earlier constructions and certificates

| Cyclomatic number $c$ | Exact $f(c)$ | Order of an attaining example |
| --- | ---: | ---: |
| 2 | 1 | 9 |
| 3 | 2 | 14 |
| 4 | 2 | 18 |
| 5 | 3 | 23 |
| 6 | 3 | 27 |
| 7 | 4 | 32 |
| 8 | 4 | 36 |
| 9 | 5 | 41 |
| 10 | 5 | 45 |
| 11 | 6 | 50 |
| 12 | 6 | 54 |
| 13 | 7 | 59 |

The upper bounds allow every graph order and arbitrary pendant forests. The lower constructions are due to Andrea Paone and Marco Paone. Their Conjecture 5.4 predicts $f(c)=\lfloor(c+1)/2\rfloor$ for all positive $c$. Their earlier bounds already agree at $c=1$. The first two manuscripts settle the cases through seven. The third finds the exact values at eight and nine and proves existence of $\lim f(c)/c$. The fourth bounds this limit between $1/2$ and $2/3$ and gives all exact values through thirteen. The next case is $7\le f(14)\le8$. [Eight and nine cycles](eight-nine.md) · [Ten through thirteen cycles](forest-bounds.md) · [Original conjecture](https://doi.org/10.5281/zenodo.21706797)

The core of the proof is a reduction of arbitrary trees to a choice of at most one leaf per vertex of the 2-core. Bipartite path interiors then bound the signature in terms of the core's branch vertices. A singular principal submatrix rules out equality for cubic kernels with six or more vertices. [Manuscript PDF](manuscript.pdf) · [LaTeX source](manuscript.tex)

The accompanying Python program uses integer congruence elimination to check the six attaining examples and selected graphs directly on their line graphs. It checks the rooted-tree lemma on all 1,205 rooted tree types through order ten and checks the cubic multigraph obstruction with loops and parallel edges. Run `python3 verify.py` from this directory. The manuscript gives a mathematical proof, and the program provides independent finite checks. [Verifier](verify.py) · [Recorded output](verification.txt)

## Exact maxima at six and seven independent cycles

The addendum proves $f(6)=3$ and $f(7)=4$. It also shows that for every $c\ge2$ an extremal graph exists on at most $17c-17+14\lfloor(c-2)/2\rfloor$ vertices. The finite reduction turns each fixed-$c$ problem into an exhaustive search. For the two new cases the proof uses a smaller enumeration of kernel multigraphs and exact integer matrices. The general conjecture remains open. [Addendum (PDF)](addendum.pdf) · [LaTeX](addendum.tex) · [Exact verifier](addendum_verify.py) · [Recorded output](addendum_verification.txt)

An independent enumeration starting from simple subcubic graphs reproduced the 388 and 2,592 cubic kernel types and all four exceptional-kernel counts. A separate calculation using exact characteristic polynomials reproduced the four reduced signature maxima and excluded every rank-one candidate for a larger value.

```sh
python3 -B addendum_verify.py --cross-check
```

The [linear high-mark band](linear-high-mark-band.md) is complementary to the uniform low-mark range: above its threshold, the two-cut cactus count forces a rank-two transfer at every even rank. No upper bound on ordinary order is needed.
