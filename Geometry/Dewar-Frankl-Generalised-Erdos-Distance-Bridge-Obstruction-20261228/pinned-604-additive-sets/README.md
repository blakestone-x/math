# Sharp pinned distances on structured sets and tests for the remaining case

**27 December 2026 · AI-assisted research drafts for independent review**

[28-page manuscript](pinned.pdf) · [LaTeX source](pinned.tex) · [Paths supplement](paths.md) · [Bisectors supplement](bisectors.md) · [Project index](../README.md)

Let $P$ consist of $n$ distinct planar points, $L=\log(2n)$, and $D_x(P)$ count positive distances from $x$ to $P$. The strong form of [Erdős problem 604](https://www.erdosproblems.com/604) asks for $\max_xD_x(P)\gg n/\sqrt L$ uniformly over $P$. Our main proposed result is

$$
 |P+P|\le K n\quad\Longrightarrow\quad
 \sum_{x\in P}D_x(P)\gg_K n^2/\sqrt L.
$$

The doubling bound $K$ is fixed. There is no fixed choice of generators, lattice, field, side lengths or angles. The argument permits these to change with $n$. In particular it goes beyond the [companion result for dense subsets of fixed progressions](../beyond-bridgeless/boxes.tex). Constants may deteriorate as $K$ grows. **The unrestricted pin and graph conjectures remain open in this work.**

## One quadratic lattice for many grids · 28 December 2026

Consider a hypothetical sequence with $\sum_xD_x(P)=o(n^2/\sqrt L)$. Suppose $n\ge\rho mM^2$ sites are drawn from $m\le M^{1-\epsilon}$ arbitrary invertible affine images of $[M]^2$, with fixed positive $\rho,\epsilon$. The grids may overlap.

* [Step heights](step-heights.md) finds a reference grid so that the normalized Gram matrix and relative step matrices for grids carrying almost all sites have rational height $(2m)^{O(1)}$. Even a subquadratic sum forces [a single quadratic coset](field-cosets.md) on almost all sites. The crossing estimate also treats different box sizes and arbitrary pins.
* [Overlapping grids](owned-grids.md) and [Common shifts](common-shifts.md) give one similarity and a common integer denominator $Q\le(2m)^{O(m)}$ on grids carrying all but $o(n)$ points. After clearing $Q$ the coordinates in $1,\sqrt{-d}$ are integers of magnitude at most $M(2m)^{O(m)}$, with squarefree $d\le(2m)^{O(1)}$. The smaller-$m$ proof uses a sieve that accounts for first membership in a grid. The other proof averages conic counts over parallel slices.
* [Shift heights](shift-heights.md) gives a separate height bound using logarithmically many variables. In particular if the maximum pin count fails at the sharp scale then **every site** has polynomial height in the field normalization when $\log(2m)\ll(\log n)^{1/3}(\log\log(3n))^{2/3}$. See [Common shifts §6](common-shifts.md#6-individual-denominators) for individual denominators.
* [Recovering sites from rotations](effective-lines.md) works on any planar set. If the maximum pin count fails, any prescribed set of rotations that captures a fixed fraction of the random comparisons in §1 supplies short rational expressions for all normalized sites. This includes height bounds when the input rotations have bounded height.

The resulting lattice square can still be sparse. There is no unconditional assertion that arbitrary planar sets admit this decomposition. These are research drafts open for review.

## Further results · 28 December 2026

* [Affine grids](cross-grids.md) treats $m\le n^{1/3-\epsilon}$ pieces in $n^{1+o(1)}$ available sites. A subquadratic pin sum forces grids carrying almost all the points to have the same rational span of step vectors, a scalar multiple of an imaginary quadratic field.
* [Translated squares](shift-incidences.md) treats the same step lattice. For $m\le n^{1/3-\epsilon}$ squares and fixed density, a positive proportion of arms across distinct shifts modulo $\mathbb Q^2$ gives a quadratic pin sum when the shifts have bounded multiplicity in the quotient. The sharp pin scale persists for multiplicities $O((\log(2n))^{2/3})$. [The affine extension](cross-grids.md#8-translates-of-one-affine-lattice) permits any common invertible step matrix.
* [Three reflections](chord-triangles.md) shows that the bisector tests can omit directions in $T$ with $|T\bar T T|=o(n)$. For a partition into $m$ sets of small doubling, it improves the denominator from $m$ to $\sqrt m$ in the alternative forcing one large set of small doubling. See §4 for the quantitative assumptions and §5 for the conditional graph application.
* [Consecutive pairs on circles](arcs.md) gives sufficient criteria for a dense family of pin–target pairs. In particular the maximum number of ordered reflections on one bisector may be $O(\log^2(2n))$. On a hypothetical failing sequence the same consecutive chord must usually recur at far more than $\log n$ pins. This sampling rule differs from drawing a second endpoint uniformly.
* [Thick rows](row-denominators.md) treats real heights and rational horizontal shifts. The two denominator conditions allow unbounded numbers of prime factors. The proof includes a separate linear bound under the irrational squared-gap hypothesis.
* [Cycle records](cycles.md) gives a power saving for noncongruent comparisons if every line and conic contains $O(n^{1-\beta})$ points for fixed $\beta>0$. The bridge applications in §§4–6 have additional dependencies. In particular the proposed inverse for a graph containing both a cycle and a bridge uses a polylogarithmic pinned theorem.
* [A companion grid argument](../pin-couplings/support.md) gives the sharp pinned sum for classes with one restriction on the transitions of their residue laws.

These drafts supplement the earlier PDF. The checks and new proofs are separate from the formal [finite allocation result](Actual-Tensor-Valuation-Lean/README.md).

## Main argument

The proof embeds the set densely in an additive box and preserves all relevant distance tests in an algebraic model. Rotations that preserve many differences generate a sequence of fields. On each range of primes the long coordinates support an order in the corresponding field. The short coordinates tell us which member of a conjugate pair of prime ideals to test. The critical step is bounding how many allocations of valuations can survive at the same length, even when the generators are rationally dependent.

| Part | What to check |
|---|---|
| [Main proof](bounded-doubling.md) | Choice of scales, order action, normalized local tests, removal of rare rotations and descent |
| [Algebraic inputs](specialization.md) | Preservation of sign patterns, degree and height bounds, uniform reciprocal prime sums |
| [Sieve](sieve.md) | Fourier estimates when exclusions depend on the shorter coordinates, including relative bounds for small sets |
| [Valuation allocations](leaves.md) | Two-color tensor witnesses, simultaneous determinant charges and the sign rule |
| [Extensions](extensions.md) | Two dense subsets under arbitrary relative translation, sparse integer rows, high additive energy and graph assembly |

We use the prime-sum argument and one-sided sieve idea in [Price, §§23, 26–27](https://hexagonmath.org/2612.03581v1). The unrestricted ordinary-distance result and inverse statements in that program are not assumed. There are also separate treatments of [rank two](rank-two.md), [all pins in balanced boxes](axes.md) and [unequal sides](anisotropic.md).

## Graph consequences

A record lists the lengths of the labeled edges of an injective drawing. The proposed universal worst-case order for a fixed connected simple graph with $v$ vertices and $b$ bridges is

$$
                     n^{v-1}/L^{b/2}.
$$

Square grids give the corresponding upper example. For the lower bound we obtain the following routes, with constants depending on the fixed parameters.

| Input on the point set | Graphs covered | Where to look |
|---|---|---|
| Bounded doubling, or $E^+(P)\ge c n^3$ for fixed $c>0$ | Every fixed connected graph | [Extensions §§3–4](extensions.md) |
| The sparse integer row hypotheses, permitting unrestricted vertical spacings | Every fixed connected graph | [Extensions §2](extensions.md) |
| A tail condition on perpendicular bisector multiplicities, including $\sum_\ell w_\ell^2=O(n^2 L^{3/2})$ | Every fixed connected graph | [Bisectors](bisectors.md) |
| At most $O(n^3 L^{1/4})$ pairs of directed positive-length segments of equal length | Every graph with two bridges, even for a positive fraction of all injective drawings | [Hinges, (8)](hinges.md) and [Paths, (2)](paths.md) |
| The motion count or two-orientation cover condition in the paths supplement | Every graph whose contraction after deleting bridges is a path, also for dense families | [Paths](paths.md) |

In the first three rows, trees need only the pin argument. For graphs with cycles the transfer invokes the separate [bridgeless manuscript](../arbitrary-plane/paper.tex). The last two rows use the incidence estimates in §§2–3 of the [equal-distance matrix manuscript](../beyond-bridgeless/operator.tex) and, for nonsingleton components, the [dense drawing manuscript](../beyond-bridgeless/dense.tex). The 28-page PDF includes the main argument, extensions, hinge and localization results. The paths and bisector notes are later supplements.

## What a counterexample would have to do

Here $E^+(P)$ counts ordered solutions to $a+b=c+d$. If $\max_xD_x(P)=o(n/\sqrt L)$, the same failure persists on every subset of size comparable to $n$. Our arguments impose all of the following restrictions, with sampling recomputed on each such subset.

* [Additive energy](extensions.md) must be $o(n^3)$. Otherwise Balog–Szemerédi–Gowers gives a linear-sized subset with bounded doubling.
* Choose a uniform ordered distinct pair $(x,y)$ and choose $y'$ uniformly on its circle around $x$. With probability tending to one $y'\ne y$. The [bisector](bisectors.md) of $y,y'$ must contain many more than $\sqrt L$ pins and support many more than $L^{3/2}$ ordered reflected pairs, in the precise sense of divergence in probability.
* Even given the pin, radius and original endpoint, the chance of locating $y'$ using a fixed number of disks each containing $O(\sqrt n\log n)$ points must vanish. [Localization](localization.md) also controls proper subfields and rotation degrees.

A failure of the sharp support bound for **all injective hinges** would imply the pin failure above, since one pin with $D$ radii gives at least $D(D-1)$ ordered records. It would also force $Q/(n^3 L^{1/4})\to\infty$ for the equal-length count $Q$ in the table. Under uniform hinge sampling followed by a uniform hinge of the same record, [the two arm scales](hinges.md) would have to escape every global list of $O(\log n)$ scale pairs and every bounded-degree relation chosen separately for the two centers. These results do not show that such behavior is impossible. A failure for some other graph need not imply failure for hinges.

## Verification and scope

Three internal mathematical reviews of the bounded-doubling argument and its dependencies found no fatal gap. Separate reviews covered the hinge estimates, the operator decomposition, the extension arguments and the original localization proof. The working drafts include later refinements. None of this is external peer review or formal verification. We do not assert priority.

Use Python 3.10 or later with assertions enabled and no third-party modules. Run `python3 -B replay.py` in this directory to compare all sixteen scripts with their saved outputs, or run the commands individually.

| Command | Saved output | Diagnostic |
|---|---|---|
| `python3 check_field_cosets.py` | [field-cosets-results.txt](field-cosets-results.txt) | Repeated cosets, arbitrary pins, different steps and both orientations |
| `python3 check_step_heights.py` | [step-heights-results.txt](step-heights-results.txt) | Interpolation, frequency projections and rotations grouped by split valuations |
| `python3 check_shift_heights.py` | [shift-heights-results.txt](shift-heights-results.txt) | Pin recovery, clearing rows and lifting groups to lines |
| `python3 check_common_shifts.py` | [common-shifts-results.txt](common-shifts-results.txt) | Root counts, divisor averages, parallel slices and common minors |
| `python3 check_owned_grids.py` | [owned-grids-results.txt](owned-grids-results.txt) | First membership, character cancellation on progression sections and simultaneous denominators |
| `python3 check_effective_lines.py` | [effective-lines-results.txt](effective-lines-results.txt) | Asymmetric growth, collinear ratios, formal polynomials and circumcenters |
| `python3 check_allocations.py` | [allocations-results.txt](allocations-results.txt) | Gaussian allocations, 1,920 candidates, 2,118 witness colorings and 1,129 charged minors |
| `python3 check_boxes.py` | [boxes-results.txt](boxes-results.txt) | Seven exact algebraic examples of ranks two through four |
| `python3 check_hinges.py` | [hinges-results.txt](hinges-results.txt) | Motion richness by two independent constructions, four choices of orientation and 72 relation checks |
| `python3 check_profiles.py` | [profiles-results.txt](profiles-results.txt) | Exact bisector weights and sampling probabilities, block counts, motion counts, comparisons and walks through three steps |
| `python3 check_cross_grids.py` | [cross-grids-results.txt](cross-grids-results.txt) | Rational pin recovery, primitive directions, lattice indices and trace spacing |
| `python3 check_shift_incidences.py` | [shift-incidences-results.txt](shift-incidences-results.txt) | Conic slices, both isometry orientations, spacing and incidences with repeated shifts |
| `python3 check_chord_triangles.py` | [chord-triangles-results.txt](chord-triangles-results.txt) | Reflection products, windows of consecutive chords, directions and singleton counts |
| `python3 check_arcs.py` | [arcs-results.txt](arcs-results.txt) | Consecutive steps, target thinning and short chords across two pins |
| `python3 check_row_denominators.py` | [row-denominators-results.txt](row-denominators-results.txt) | Fractional digits, mixed projections in walks and repeated row labels |
| `python3 check_cycles.py` | [cycles-results.txt](cycles-results.txt) | Nine cycle counts, geometric identities and exponent checks |

Build the paper with two passes of `pdflatex pinned.tex` in a standard TeX Live installation. The diagnostics check finite identities and examples. They cannot establish the asymptotic bounds, uniform constants or geometric inputs.
