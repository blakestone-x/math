# Sharp pinned distances on structured sets and tests for the remaining case

**27 December 2026 · AI-assisted research drafts for independent review**

[28-page manuscript](pinned.pdf) · [LaTeX source](pinned.tex) · [Paths supplement](paths.md) · [Bisectors supplement](bisectors.md) · [Project index](../README.md)

Let $P$ consist of $n$ distinct planar points, $L=\log(2n)$, and $D_x(P)$ count positive distances from $x$ to $P$. The strong form of [Erdős problem 604](https://www.erdosproblems.com/604) asks for $\max_xD_x(P)\gg n/\sqrt L$ uniformly over $P$. Our main proposed result is

$$
 |P+P|\le K n\quad\Longrightarrow\quad
 \sum_{x\in P}D_x(P)\gg_K n^2/\sqrt L.
$$

The doubling bound $K$ is fixed. There is no fixed choice of generators, lattice, field, side lengths or angles. The argument permits these to change with $n$. In particular it goes beyond the [companion result for dense subsets of fixed progressions](../beyond-bridgeless/boxes.tex). Constants may deteriorate as $K$ grows. **The unrestricted pin and graph conjectures remain open in this work.**

## Recovering the plane from random pins · 28 December 2026

Let $L=\log(2n)$ and $U=\sqrt{L\log L}$. If $\max_xD_x\le(1/2-\sigma)n$ for fixed $\sigma>0$, [Random pins](random-pins.md) proposes recovery of the entire labeled configuration from a uniform sample of $\exp(O(U))=n^{o(1)}$ sites and pinned equalities, with probability at least $1-n^{-10}$. There is a polynomial exact-arithmetic decoder and a certificate with at most $5n$ positive equalities, even allowing extra ties in a competing realization. [The smaller-sample argument](random-pins.md#5-a-smaller-sample-for-few-eligible-targets) allows a decreasing $\sigma$ at cost $\sigma^{-1}\exp(O(U))$, capped at $n$.

* [Recursive rank](recursive-rank.md) gives subpolynomial dimension for first-order motions preserving the equalities, and hence for coordinate transcendence degree, under a sufficiently small linear maximum. The [Gaussian selection](gaussian-localization.md) bounds the loss at each reduction. High moments alone also yield $n^{o(1)}$.
* [Effective rank](effective-rank.md) recovers actual sites by lifting the targets to a paraboloid. It yields a model preserving all distance and orientation signs with field degree and log heights at most $\exp(\exp(O(U)))$. The [sampled equations](random-pins.md#2-the-row-covering) can supply almost all comparison rows from their linear span. On the $6\times6$ diagnostic, seven sampled pins suffice in four rounds.
* For a subquadratic pin sum the tests apply on a subset of $(1-o(1))n$ sites. **Strong #604 remains open.** These results still permit sets determined by very few sites, including rigid algebraic configurations.

## Localized rank and changing grids · 28 December 2026

[Cluster rank](cluster-rank.md) proposes $O(n^{1/4}\log^5(2n))$ for the dimension of the first-order motions preserving pinned equalities, and hence for coordinate transcendence degree, on the sites with $D_x\le c_1 n$ when the total pin count is at most $c_0 n^2$. It uses even moments of a scaled matrix to find many comparisons within a smaller set of targets.

For $n\ge\delta m M^2$ sites covered by $m$ grids with index set $[M]^2$, the shifts below are arbitrary.

* [Affine translates](affine-translates.md) proposes the sharp sum for $m\le M^{1-\epsilon}$ translates of any one affine grid. It also allows different step matrices with common split valuations in an imaginary quadratic field. For $m\le c\log(2n)/\log\log(3n)$ all invertible matrices are allowed. The [rotation estimate](quadratic-rotations.md) saves a power of the field discriminant.
* [Rotated squares](rotated-squares.md) proposes a quadratic sum if a fixed positive fraction of pairs cross affine Gaussian rational spans for $m\le M^{2-\epsilon}$ individually rotated equal squares, also allowing rational squared step lengths of polynomial height. In a subquadratic sequence almost all sites lie on pieces with Gaussian rational step ratios of polynomial height to one reference.
* [Gaussian steps](gaussian-steps.md) proposes the sharp sum for $m\le M^{2-\epsilon}$ and individual Gaussian rational steps of polynomial height with nonnegative split orders supported on a bounded number of distinct primes per step. The exponents can vary within the height bound.

## Real shifts below the square-root threshold · 28 December 2026

[Real shifts](real-shifts.md) proposes the sharp pin sum for $n\ge\delta m M^2$ distinct sites in $m\le M^{2-\epsilon}$ arbitrary real translates of $[M]^2$. The constants depend only on $\delta,\epsilon$. In particular a failing sequence in the unrestricted plane could have only $o(n)$ sites covered by $m\le n^{1/2-\eta}$ translates with $mM^2=O(n)$, even after a common similarity.

* [Rational translates](parabola.md) first removes the individual height restriction of [Translated squares §7](translated-squares.md). At a fixed pin, parabolic matches between one piece and many others force one rational square condition on the targets of that piece.
* [Crossing arms](real-shifts.md#3-identifying-the-field-from-the-length) give a quadratic pin sum if a fixed fraction of displacements are outside $\mathbb Q(i)$ in grid coordinates. When the two displacement coordinates generate a field of degree at most four and have polynomial height, the squared length usually determines the field. Counting possible ideals then reduces to comparisons on lines over $\mathbb Q(i)$.

## Arbitrary translates of one square · 28 December 2026

[Translated squares](translated-squares.md) proposes the sharp sum for any $m\le M^{1-\epsilon}$ translates of $[M]^2$ with $n\ge\delta mM^2$ distinct sites in the union. The shifts can be real and the squares can overlap. If after one translation the shifts are rational of height at most $M^A$, the [wider range](translated-squares.md#polynomial-individual-heights) is $m\le M^{2-\epsilon}$. Here $\delta,\epsilon,A$ are fixed.

[Shift heights](shift-heights.md) reduces the first case to individual rational shifts of log height $O((\log M)^3)$. The new argument uses [all powers](../pin-couplings/all-powers.md) with the actual multiplicities of the residue classes. It counts rotations separately for each pin and ordered pair of pieces, so no polynomial common denominator is required. Arbitrary changes of the step lattice remain a further question.

## Reusing sampled reflection axes · 28 December 2026

[Sampled axes](sampled-axes.md) proposes the sharp maximum-pin bound for any planar set with coordinate transcendence degree or linearized nullity $\gg n^{1/3}/\sqrt{\log(2n)}$. In the [previous rank argument](pin-rank.md), the extra logarithmic factor came from sampling new witnesses in each round. Here the same samples can be used throughout. Overlapping lists of axes give many reflected images directly. Sparse overlap allows counting short cycles to find large connected components.

## A smaller dimension for a potential counterexample · 28 December 2026

[Rank from reflected pairs](pin-rank.md) proposes that if $\rho=n^{-2}\sum_xD_x$ is sufficiently small, the pins with $D_x\le c n$ have linearized nullity and coordinate transcendence degree at most $O(n^{1/3}\rho\log^{2/3}(2/\rho))$. Thus for $L=\log(2n)$ either dimension $\gg n^{1/3}(\log L)^{2/3}/\sqrt L$ on all sites suffices for the sharp maximum-pin bound. The proof uses matrix scaling for sparsely repeated comparisons and propagates zero velocities using pairs sharing a reflection axis in the high repetition case. The degree and height bounds from [seed sites](seed-pins.md) remain unchanged.

## Recovering pins from few input sites · 28 December 2026

[Seed sites](seed-pins.md) proposes a restriction on arbitrary planar sets with $\rho=n^{-2}\sum_xD_x$ sufficiently small. From the coordinates of $O((n\rho^2)^{1/3})$ sites and the labeled equal-distance relations, one can recover all pins with $D_x\le c n$ in $O(\log\log(3n))$ rounds. The argument intersects two distinct bisectors found using the old targets and a fresh batch of sites. In particular the sharp maximum-pin bound follows if the transcendence degree of the coordinates, or the nullity of the linearized pinned equalities, is $\gg(n/\log(2n))^{1/3}$. A failure would admit an algebraic realization preserving the order of all distances, including equalities, with field degree and log heights $\exp(o(n^{1/3}))$.

## Angles at three pins on a common bisector · 28 December 2026

[Three pins](unit-angles.md) gives a necessary condition in the unrestricted plane. Suppose $\sum_xD_x=o(n^2/\sqrt L)$. Starting with a random pin and target, take the next target around its circle. Choose two further pins uniformly among those giving the same ordered consecutive pair. With high probability these three pins do not form an arithmetic progression. The number of consecutive pairs shared by the three pins divided by $L$ tends to infinity in probability. The group generated by their rotations must have rank exceeding the transcendence degree of its field by $\gg\log\log(3n)$. The proof uses a unit-equation theorem and a crossing count. The note also treats uniform sampling on the circle and short lists of possible angles.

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

Use Python 3.10 or later with assertions enabled and no third-party modules. Run `python3 -B replay.py` in this directory to compare all thirty-two scripts with their saved outputs, or run the commands individually.

| Command | Saved output | Diagnostic |
|---|---|---|
| `python3 check_random_pins.py` | [random-pins-results.txt](random-pins-results.txt) | Decoder, coverage, iterative lifts and certificate rank |
| `python3 check_effective_rank.py` | [effective-rank-results.txt](effective-rank-results.txt) | Lifted linear recovery, small eigenvalues and collinear pins |
| `python3 check_recursive_rank.py` | [recursive-rank-results.txt](recursive-rank-results.txt) | Separate pin variables, two passes and high moments |
| `python3 check_gaussian_localization.py` | [gaussian-localization-results.txt](gaussian-localization-results.txt) | Projection identities, conditional overlap and leverages |
| `python3 check_cluster_rank.py` | [cluster-rank-results.txt](cluster-rank-results.txt) | Even moments, localization and matching witnesses |
| `python3 check_affine_translates.py` | [affine-translates-results.txt](affine-translates-results.txt) | Affine index lattices and lifts at split primes |
| `python3 check_quadratic_rotations.py` | [quadratic-rotations-results.txt](quadratic-rotations-results.txt) | Primitive generators, denominators and angular separation |
| `python3 check_rotated_squares.py` | [rotated-squares-results.txt](rotated-squares-results.txt) | Weighted conics and rotation uniqueness across pins |
| `python3 check_gaussian_steps.py` | [gaussian-steps-results.txt](gaussian-steps-results.txt) | Missing digits, valuation records and two-input congruences |
| `python3 check_real_shifts.py` | [real-shifts-results.txt](real-shifts-results.txt) | Fields of squared lengths, rotations and ideals |
| `python3 check_parabola.py` | [parabola-results.txt](parabola-results.txt) | Affine ranks, common square test and Gaussian ideals |
| `python3 check_translated_squares.py` | [translated-squares-results.txt](translated-squares-results.txt) | Rotations, orders on both sides and repeated residue labels |
| `python3 check_sampled_axes.py` | [sampled-axes-results.txt](sampled-axes-results.txt) | Repeated axes, witness dependence, first reuse and growth of components |
| `python3 check_pin_rank.py` | [pin-rank-results.txt](pin-rank-results.txt) | Matrix scaling, linearized reflection, sampling and collision deletion |
| `python3 check_seed_pins.py` | [seed-pins-results.txt](seed-pins-results.txt) | Bisector recovery, linearized equalities and sign sampling |
| `python3 check_unit_angles.py` | [unit-angles-results.txt](unit-angles-results.txt) | Three-pin equation, exponent ranks, progressions and sampling |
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
