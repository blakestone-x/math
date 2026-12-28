# Sharp cover times on planar graphs and surfaces

**28 December 2026 · Proof proposals · Independent review pending**

[Paper](Surface-cover-times.pdf) · [Editable source](Surface-cover-times.tex) · [Proof review and sources](Audit.md) · [Run the checks](verify.sh) · [Earlier periodic results](../README.md)

A simple random walk on a connected graph starts at a vertex and moves to a uniformly chosen neighbor. Write $T$ for the number of steps until it has seen every vertex. With $n$ vertices and a fixed cap $d$ on the number of neighbors, how small can $T$ be if one can draw the graph without crossings on a surface with at most $g$ handles?

## Main proposal

Let $m$ be the number of edges. For simple graphs, fixed integer $d\ge3$ and $g+1=o(n)$, Theorem 2 gives the following lower bound with probability tending to one, uniformly over all such graphs and all starts.

$$
T\ge (1-o(1))\,\frac{\tan(\pi/d)}{2\pi}\,m\log n\log\frac{n}{g+1}.
$$

For $d=3,4,6$ one can achieve this at every large order with $m/n\to1$, in probability and all fixed positive moments, for any such sequence of genus budgets. The minimum expected cover time therefore has the same asymptotic with $n$ in place of $m$, for either best or worst start. The proof treats arbitrarily slowly growing $n/(g+1)$.

For the plane, divide the time by $n\log^2 n$. The comparison with [Dembo, Peres, Rosen and Zeitouni, p. 462, §9 item 3](https://annals.math.princeton.edu/wp-content/uploads/annals-v160-n2-p02.pdf#page=30) is as follows.

| Maximum degree | 2004 conjectural lower coefficient | Proposed sharp minimum | Extremal construction starts with |
|---|---|---|---|
| 3 | $3\sqrt3/(4\pi)$ | $\sqrt3/(2\pi)$ | Honeycomb |
| 4 | $1/\pi$ | $1/(2\pi)$ | Square |
| 6 | $\sqrt3/(2\pi)$ | $1/(2\pi\sqrt3)$ | Triangular |

The [earlier project](../README.md) already refuted the conjecture and [obtained upper infima](../Extremal-Upper-Infimum.md). Here the proposed lower bound applies even to nonperiodic graphs with bottlenecks. The factor $m$ explains what survives from the old formula. At prescribed limiting density $\rho=m/n$, multiply the sharp minimum column by $\rho$. Corollary 6 gives the attainable interval even with a minimum degree constraint. Full limiting density $d/2$ restores the conjectured coefficients.

## Other results in the paper

- **Targets.** Theorem 1 bounds the mean maximum of the pinned Gaussian free field on any $N$ targets, at scale $\sqrt{\log N\log(N/(g+1))}$ with the sharp factor at the three lattice caps. At target cover, almost all targets have accumulated the corresponding normalized local time. The ambient graph may be much larger than $N$.
- **Which degrees are sharp?** [Section 11](Rigidity.tex) gives a positive improvement over $\tan(\pi/d)/(2\pi)$ for every other fixed integer cap. This uses simplicity of the graph. It leaves the optimal constants at those caps open.
- **Large degree.** [Section 12](Growing-degree.tex) gives order $n\log n(1+\log n/d)$ in the plane, uniformly in the cap. When $1\ll d\ll\log n$ the coefficient of $n\log^2 n/d$ lies between $1$ and $2\sqrt3/\pi\approx1.10266$ asymptotically. In particular a uniform positive multiple of $1/\log(d+2)$ as suggested after Theorem 1.2 of [Jonasson and Schramm](https://arxiv.org/abs/math/0002034) is impossible, even with the size limit taken first.
- **Degree five.** [Section 13](Diagonal-grids.tex) gives sharp coefficient $3/(8\pi)$ in a class built from square grids with a matching of diagonals, including nonperiodic choices, subgraphs and specified sparse decorations. This is an upper bound for the unrestricted problem. [Section 14](Snub-stability.tex) identifies the four optimal snub square translates in the periodic matching problem. It bounds the fraction of local defects in terms of the determinant loss uniformly in the period.
- **A conductance budget.** [Section 15](Weighted-degree.tex) gives $\sqrt{\det K}\le D/(2\sqrt3)$ for a cellular torus graph of maximum weighted degree $D$, with $K$ defined by minimizing the cell energy at each prescribed period. The sharp case has equilateral triangular harmonic coordinates after an area-preserving change of basis and merging parallel copies. Equivalently via planar duality, the sum of squared dual edge displacements divided by the respective primal conductances is at least $4\sqrt3/D$ times the area of a period. The regular hexagonal tiling attains this. The result explains a limitation of constructions based on bundles of long paths.

## Proof route

Glue a polygonal tile at each vertex, one side per incident edge. The variance of the side averages is bounded sharply by the Dirichlet energy inside. Test this inequality with logarithmic cutoffs in conformal charts, including long thin collars when the surface degenerates. A comparison with a forest of Gaussian processes uses all scales at which the cutoffs separate points. The passage from a large mean maximum to a lower tail for cover goes through local times on dense and separated sets. It avoids requiring a small resistance diameter on the input graph.

For the upper bound, take a planar half-turn quotient or glue many lattice sheets along cuts with permutation labels. The mean field of one sheet and the modes orthogonal to it require separate bounds. Pendant paths on sparse subdivisions reduce $m/n$ while changing the field maximum by lower-order terms.

## Reproduction

Run `bash verify.sh` with Python 3.10 or newer and assertions enabled. The standard-library programs compare their output with four saved transcripts.

| Program | Evidence |
|---|---|
| [check.py](check.py) | [Rational tile inequalities, reduced cells, sphere quotients, lifts, local times and Gaussian comparisons](checks.txt) |
| [snub_check.py](snub_check.py) | [Exact cell determinants and quotient repairs](snub_checks.txt) |
| [stability_check.py](stability_check.py) | [Matching enumeration, including all 27,749 partial patterns on the four by four torus](stability_checks.txt) |
| [weighted_check.py](weighted_check.py) | [2,138 weighted map tests with independent primal and dual calculations](weighted_checks.txt) |

Build the paper with `latexmk -pdf -interaction=nonstopmode -halt-on-error Surface-cover-times.tex` and TeX Live including TikZ, Latin Modern and microtype. The computations test finite identities and examples. The general theorems are mathematical arguments awaiting independent scrutiny. The prior audits of earlier results do not extend to this work.

See also [fastest coverage without planarity](../../Dubroff-Kahn-Early-Cover-Exponent-20261228/README.md) and [early coverage on tori and by random interlacements](../../Sharp-Early-Cover-Tori-and-Interlacements-20261228/README.md).
