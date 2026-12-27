# Pinned distances on products, sparse grids and curves

27 December 2026 · AI-assisted research drafts for independent mathematical review

[49-page manuscript](products-and-sparse-grids.pdf) · [Curve supplement](curve-pins.md) · [LaTeX](fibres.tex) · [Cover source](fibres_cover.py) · [Geometry index](../README.md)

For $P$ a set of $n$ points in the plane, let $D_x(P)$ count distinct positive distances to $P$ from $x$, and put $L=\log(2n)$. The strong form of [Erdős #604](https://www.erdosproblems.com/604) asks for some $x\in P$ with $D_x(P)\gg n/\sqrt L$. We obtain that scale under the hypotheses below. **The unrestricted pinned question and the unrestricted graph formula remain open in this project.** These arguments have had internal checks only. No claim of priority, peer review or formal certification is made.

## The main product result

Take two independent vectors $v,w$ and let
$$
 A=\left\{\sum_{i=1}^r j_i g_i: j_i\in\mathbb Z,\ |j_i|\le N_i\right\}
$$
with arbitrary real $g_i$. For arbitrary finite $Y\subset\mathbb R$ let
$$
 P\subset Av+Yw,\qquad n\ge\delta |A|\,|Y|,\qquad
 |A|\ge n^\alpha,\qquad \min_i N_i\ge c\log(2n)/\sqrt{\log\log(3n)}.
$$
Here $r$ is fixed and $\alpha,\delta,c>0$ are fixed. Repetitions in the representation of $A$ are allowed. The proposed conclusion is
$$
               \sum_{x\in P}D_x(P)\gg n^2/\sqrt L .
$$
In particular all but any prescribed fixed fraction of the pins see $\gg n/\sqrt L$ distances, with a constant that may depend on that fraction. Apply the estimate to a putative positive fraction of bad pins.

The new feature is that the first direction can use several irrational spacings while the second direction can be arbitrarily irregular. For example $A$ can use the labels $j_1+\sqrt{2}j_2$, with an unrelated set of levels and different missing labels on each level. A bound on doubling of the whole planar set would not follow from these hypotheses.

| Proof step | What it establishes |
|---|---|
| [1. Progression times arbitrary levels](progression-fibres.md) | First treat polynomially long sides. Equation (7) uses a second possible rotation to select one quadratic extension per level difference and prime range. |
| [2. Short sides](short-sides.md) | Remove injectivity, handle logarithmic side lengths and control primes whose residue information comes only from short coordinates. |
| [3. Endpoint](endpoint.md) | Enlarge the interval left out of the sieve and bound the extra valuation cost. This permits every fixed $c>0$ above. |

The arithmetic arguments use the linked specialization and sieve lemmas and the uniform prime estimate based on [Price v1, §23](https://hexagonmath.org/2612.03581v1). They do not assume the conclusion of that preprint.

## Other pinned results

* [Varying shifts and steps](row-grid.md) gives a linear bound outside a power-saving exceptional set of pins on thick parallel rows under an explicit grid occupancy condition. Without that condition it gives a covering consequence for pins with few distances. The levels are arbitrary, with algebraic complexity hypotheses on the horizontal data in the note.
* [Sparse rectangles](sparse-pins.md), [two simultaneous rotations](sparse-structure.md) and [iteration](sparse-iteration.md) study arbitrary subsets of a rank-two arithmetic rectangle of $N$ points. Write $T=\log(N/n)$, with $T\to\infty$ and $T\le c_\gamma\sqrt{\log N}$. For $0<\gamma<1/2$ we obtain
$$
               \sum_{x\in P}D_x(P)\gg_\gamma
                       n^2 T^{1/2-\gamma}/\sqrt L
$$
under any one of three tests in the iteration note. One such test is $E(P)\le n^3\exp(-C_\gamma T^{1-\kappa_\gamma})$ for some $\kappa_\gamma>0$, where $E$ counts ordered solutions of $a+b=c+d$. A failure would force many pairs of rotations acting together with small denominators, as well as high energy. The argument still permits sparse high-energy subsets of a well-shaped square grid.
* [Curve supplement](curve-pins.md) gives the same sparse gain without an energy condition for sets on algebraic curves of degree $D\le\sqrt n\exp(-C_\gamma T^{1-\kappa_\gamma})$, allowing reducible curves. Its geometric input bounds the number of pin-target pairs on which two specified distinct nonidentity rotations both return to the curve by $2nD^2$. A separate argument for sets of bounded additive doubling or in the number-field boxes of §2 there gives **at least $n/8$ distances from every point of the plane outside at most $2D^2$ exceptions** when $D\le n^{1/2-\epsilon}$ for any fixed $\epsilon>0$ and $n$ is large. The supplement also gives a finer degree cutoff.

## Graph records

For a fixed connected simple graph with $v$ vertices and $k$ bridges, count ordered edge-length lists on injective labeled placements. Our target is $\gg n^{v-1}/L^{k/2}$. The hereditary product bound above gives this for trees by recursion and for all fixed connected graphs using the additional [bridgeless drawing input and assembly argument](../pinned-604-additive-sets/extensions.md). The direct curve result of §§2–4 in the supplement gives $\gg n^{v-1}$ even on any fixed positive fraction of the injective drawings, without a separate bridgeless assumption.

[Four leaves](four-leaves.md) addresses a different setting. Suppose a positive fraction of points lies in the specified growing arithmetic box, with parameter $T$ as in that note. Under the listed geometric and intermediate preprint inputs, if contracting the components left after bridge deletion gives a tree with at most four leaves and $k\ge1$, the lower bound is
$$
                    \gg n^{v-1}L^{-k/2}T^{-94k}.
$$
Here $T$ is a box parameter, distinct from the sparse rectangle notation. This extends the comparison estimate to an endpoint but still loses a factor for growing boxes. A rectangle estimate at the intermediate stage of Price §28 is missing. The sufficient eighth-moment condition in §6 is **unproved**. The final box improvement in §5 assumes that its input has already been reached.

## Reproducibility

Run each linked Python script in this directory with assertions enabled. For example, use `python3 check_fibres.py`. The two later sparse scripts import the first. The tests cover finite identities, incidence counts, lattice examples and numerical exponent margins. They do not prove any asymptotic claim.

| Check | Saved output |
|---|---|
| [Projection, incompatible candidates and allocations](check_fibres.py) | [Results](fibres-results.txt) |
| [Conics, orders and row grids](check_row_grid.py) | [Results](row-grid-results.txt) |
| [Low primes and three-term transfer](check_sparse_pins.py) | [Results](sparse-pins-results.txt) |
| [Rotations, cubes and ideal quotients](check_sparse_structure.py) | [Results](sparse-structure-results.txt) |
| [Signed order changes and iteration](check_sparse_iteration.py) | [Results](sparse-iteration-results.txt) |
| [Four-leaf contractions](check_four_leaves.py) | [Results](four-leaves-results.txt) |
| [Translated components and pairs of rotations](check_curve_pins.py) | [Results](curve-pins-results.txt) |

The PDF contains the eight original notes, with a linked contents page. The curve supplement was added separately. To rebuild the manuscript, run `pdflatex fibres.tex` twice and `python3 fibres_cover.py` with ReportLab and pypdf installed.
