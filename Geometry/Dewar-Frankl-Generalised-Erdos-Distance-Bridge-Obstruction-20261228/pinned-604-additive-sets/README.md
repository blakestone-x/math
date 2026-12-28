# Sharp pinned distances on structured sets and tests for the remaining case

**27 December 2026 · AI-assisted research drafts for independent review**

[28-page manuscript](pinned.pdf) · [LaTeX source](pinned.tex) · [Paths supplement](paths.md) · [Bisectors supplement](bisectors.md) · [Project index](../README.md)

Let $P$ consist of $n$ distinct planar points, $L=\log(2n)$, and $D_x(P)$ count positive distances from $x$ to $P$. The strong form of [Erdős problem 604](https://www.erdosproblems.com/604) asks for $\max_xD_x(P)\gg n/\sqrt L$ uniformly over $P$. Our main proposed result is

$$
 |P+P|\le K n\quad\Longrightarrow\quad
 \sum_{x\in P}D_x(P)\gg_K n^2/\sqrt L.
$$

The doubling bound $K$ is fixed. There is no fixed choice of generators, lattice, field, side lengths or angles. The argument permits these to change with $n$. In particular it goes beyond the [companion result for dense subsets of fixed progressions](../beyond-bridgeless/boxes.tex). Constants may deteriorate as $K$ grows. **The unrestricted pin and graph conjectures remain open in this work.**

## Beyond a square root in the log density loss · 28 December 2026

For $n\ge2$ arbitrary sites of a planar arithmetic rectangle of volume $N$, put $L=\log(2N)$. [Slower revelation](../pin-couplings/slower-revelation.md) proposes that for an absolute $c>0$ and sufficiently large $N$,
$$
    \log(N/n)\le c\sqrt{\frac{L\log L}{\log\log L}}
      \quad\Longrightarrow\quad
              \sum_{x\in P}D_x(P)\gg n^2/\sqrt{\log(2n)} .
$$
The steps may be any two independent vectors. [Requested digits](../pin-couplings/requested-lifts.md) reaches log density loss $c_0\sqrt L$ by revealing extra digits according to the probability of agreement at each prime. To go further we reveal them more slowly at the larger primes and center one prime-power agreement at a time inside the sieve moment.

[Rational actions](rational-actions.md) proposes a linear average distance count if an embedding acts on the sites with $D_x\le n/10$ by a fixed rational function of degree at least two over the algebraic numbers. It also bounds the number of sites expressible using groups of small rank. [Chords on a hypersurface](hypersurface-chords.md) uses a second realization preserving the pinned equalities. Under its hypotheses, a fixed-degree equation on a positive fraction of paired sites forces short chords on bisectors containing $\gg\rho^{-3}$ sites, where $\rho=n^{-2}\sum_xD_x$. The comparisons have bounded separation in the circular order.

These are proposed proofs for independent review. **The sharp unrestricted bound in #604 remains open.**

## Sparser arithmetic rectangles and periodic patterns · 28 December 2026

[The cube root range](../pin-couplings/cube-root.md) proposes the sharp sum $\sum_{x\in P}D_x(P)\gg_{A,\gamma} n^2/\sqrt{\log(2n)}$ in any planar arithmetic rectangle of volume $N$ with arbitrary independent steps. For $n\ge2$ sites and $L=\log(2N)$ the proposed density condition is
$$
                n/N\ge\exp\!\left(-A\big(L(\log L)^\gamma\big)^{1/3}\right)
                        \qquad (A>0,\ 0\le\gamma<2).
$$
The [sieve](../pin-couplings/spread-sieve.md) groups targets by their two index residues at exceptional primes. [Longer lifts](../pin-couplings/long-lifts.md) chooses digit depths by observing how frequently two sites agree. To reach the cube root range, the proof refines larger primes less often and bounds the test weights on small sets of labels.

[Periodic patterns](../pin-couplings/mask-lifts.md) treats any nonempty residue pattern of period $Q\le m^{1-\epsilon}$ in $[m]^2$ for fixed $\epsilon>0$. The same conclusion is proposed at density $\exp(-A(\log(2m))^{1/8})$ **inside the pattern**, with dependence also on $\epsilon$. The argument controls the source distribution on a whole list of prime powers selected by the targets. [Many squares](shared-lifts.md) treats up to $M^{1-\kappa}$ squares of side count $M$ with origins on a line of fixed direction and integer spacings of log size $O((\log(2M))^{1-\epsilon})$, allowing log density loss $O((\log(2M))^r)$ for $0<r\le3/10$ and $2r<\epsilon$.

[Power density](power-density.md) studies the rectangle problem for $K=N/n$ with $\log K$ large and at most $c\log N$. If additive energy is at most $n^3 K^{-\epsilon}$, the proposed sum is $\gg_\epsilon n^2\sqrt{\log K/\log(2n)}$. The note gives additional geometric criteria and a quantitative inverse statement.

[Order entropy](order-entropy.md) gives a bound based on the number of prime ideal factors in the denominator of a random rotation within a pinned circle, without a bound on their norms. [Polynomial actions](one-sided-dynamics.md) proposes a linear number of distances per pin on average when one field embedding acts by a fixed polynomial over the algebraic numbers of degree at least two. Separately it bounds ordered isosceles triples by $O_F(n^2)$ on finite subsets of the preperiodic points of any fixed rational map $F$ of degree at least two.

These are proposed proofs for independent review. **The sharp unrestricted bound in #604 remains open here.**

## A quantitative estimate for unrestricted planar pins · 28 December 2026

[Quantitative pins](quantitative-pins.md) proposes an explicit rate for **every** planar set of $n$ distinct sites. Choose $(x,y)$ uniformly among ordered distinct pairs and write $k(x,y)$ for the number of sites on the circle at $x$ through $y$, counting $y$. For $L=\log(2n)$ and absolute $C,c>0$ the proposed tail is
$$
               \Pr(\log k(x,y)\ge a)\le e^{-ca}\qquad(a\ge C\sqrt L).
$$
In particular $D_x\ge n\exp(-C_\epsilon\sqrt L)$ outside at most $\epsilon n$ pins for every fixed $\epsilon>0$. The proof uses the hierarchies and geometric arguments of OpenAI's *The weak pinned planar distance theorem*. A new restriction estimate uses random thinning of one cell with some targets held fixed. [Small rotations](light-rotations.md) gives a refinement. For groups on the pinned circles whose pairwise rotations lie in a common field of degree $d$ and have logarithmic height at most $H$, the group-size threshold becomes $C\sqrt\Lambda\log(2+L/\Lambda)$, $\Lambda=d(1+H)$.


[Surfaces](lift-surfaces.md) gives a different test. Put $\rho=n^{-2}\sum_xD_x$. Suppose a second complex planar realization of the labels with $D_x\le n/10$ preserves their pinned equalities and has no zero squared distance between distinct labels. Unless it comes from a similarity, every degree-$d$ algebraic surface in the four paired coordinates contains $O(d\rho n)$ labels. A fixed nontrivial degree-$e$ polynomial relation on the two squared lengths holds at most $O(e^2\rho n^2)$ times.

[Shared primes](shared-orders.md) proposes the sharp sum $\sum_xD_x\gg n^2/\sqrt L$ on subsets of $m$ axis-parallel squares of side count $M$ whose origins lie along a common side direction. It allows $n\ge m M^2(\log(2M))^{-A}$ and $\log m\le C(\log(2M))^{1-\epsilon}$ with arbitrary real spacings, for fixed $A,C\ge1$ and $0<\epsilon<1$. The proof predicts the displacement orders before tiling. The note gives a more general allocation criterion.

[Uniform graph counts](quantitative-graphs.md) uses the pin moment to control the number of other injective drawings with the same record. [Longer ears](long-ears.md) proposes, for all $3\le k\le n$, that the full class size $M_k$ of a uniform drawing satisfies
$$
                     (\mathbb E M_k^\theta)^{1/\theta}
                               \le C^k(1+L^k/n)
$$
for absolute $\theta,C>0$ for cycles with one pinned site and paths with both endpoints specified. The argument uses powers of a weighted equal-distance matrix. It gives graph bounds with absolute constants through ear size $L/\log L$. A [two-sided estimate on the square grid](ear-lower.md) gives the transition for each fixed moment order $0<\alpha\le1$. Up to factors exponential in $k$, $\mathbb E M_k^\alpha$ there is $1+n^{-\alpha} L^{(2^\alpha-1)(k-1)}$, even for $k=n$.

These are proposed proofs for independent review. **The unrestricted sharp order in #604 and the sharp general graph loss remain open here.**

## Fractional linear images and measurements with unknown scales · 28 December 2026

[Fractional fields](fractional-fields.md) gives a new class with a pin sum above the requested order. If an embedding of the field of the sites and their conjugates acts on the sites as **one nonaffine fractional linear map**, then for $L=\log(2n)$ the proposed estimate is
$$
                         \sum_xD_x\gg n^2/(L\log(2L))^{2/9}.
$$
An example consists of reciprocals $1/(s-a)$ for $s$ in any subfield of $\mathbb C$ and $a$ outside that field. The lift sends targets on each physical circle to one complex line. The count uses complex line incidences and real point-circle incidences.

[Recovering the metric](projective-lengths.md) allows an arbitrary unknown multiplier at **each end** of a squared length. Write $\rho=n^{-2}\sum_x D_x$ and $B=\{x:D_x\le n/10\}$. For sufficiently small $\rho$, any $C\rho n^2$ directed observations generate a field containing all normalized squared lengths on $B$. The note also proves height bounds and random recovery from squared absolute cross ratios with corrupted answers. The pinned equalities recover the point at infinity using two pairs of concentric circles.

[Two scales](rotation-scales.md) and [One coefficient](one-coefficient.md) address a rotation $u$ from $y-x$ to $z-x$ on one pinned circle. They test only $g=p_x u/(t_y(1-u))$ with nonzero scales chosen independently at pins and targets. For fixed positive success on uniform targets or windows, if $\rho$ and $L\rho^4$ are sufficiently small, readings in a field $F$ force all normalized coordinates and their conjugates on $B$ into $F\bar F$. For uniform targets and sufficiently wide windows the conclusion improves to $F$ itself. The height estimate uses just the same single reading. [Twisted angles](twisted-angles.md) controls products and quotients of independent rotations with an arbitrary fixed multiplier.

[Operator families](operator-families.md) gives a related simultaneous estimate. For a finite set $A\subset\mathbb C$ and $k=\log(2K)$ with $\log|A|\ge C k^2$, all scalars $\lambda$ with $|A+\lambda A|\le K|A|$ generate a single field of degree $D=O(k)$ and satisfy $D h(\lambda)=O(k)$ in logarithmic height. It applies even to a comparison test using different additive sets at each pin and target.

[Choosing the tied digit](low-prime-tests.md) increases the number $m$ of arbitrary affine grids of side $M$ covered by [Thin grids](thin-grids.md). Put $\ell_1=\log(2n)$ and $\ell_{i+1}=\log(2\ell_i)$. For any fixed $A\ge1,C\ge0$, the proposed sharp pin sum applies at $n\ge m M^2(\log(2M))^{-A}$ for
$$
            \log m\le\sqrt{\ell_1\ell_2}\,\ell_3^{-(1-\log 2)/4}
                                                \exp(C\sqrt{\ell_4}).
$$
The earlier denominator exponent was $1/4$. An example limits the new selection argument when the residual supports are fixed.

These are proposed proofs for independent review. The tests impose necessary conditions on a counterexample. We have no argument forcing one of the required arithmetic or cover hypotheses. **Unrestricted sharp #604 remains open.**

## Thin affine grids and conditional rotations · 28 December 2026

[Thin affine grids](thin-grids.md) addresses unions of $m$ affine images of $[M]^2$ with **arbitrary translations and invertible real step matrices**. For $n\ge2$ sites in the union put $\ell_1=\log(2n)$ and $\ell_{i+1}=\log(2\ell_i)$. For fixed $A\ge1$ and some $c_A>0$ the proposed implication is
$$
 n\ge m M^2(\log(2M))^{-A},\qquad \log m\le c_A\frac{\sqrt{\ell_1\ell_2}}{\ell_3^{1/4}}
       \quad\Longrightarrow\quad \sum_xD_x\gg_A n^2/\sqrt{\log(2n)} .
$$
This matches the number of pieces in [Kernel averages](kernel-rectangles.md) while permitting inverse logarithmic density. For a common matrix or common split minima, $m\le M^{1-\epsilon}$ suffices with dependence also on fixed $\epsilon>0$. [Recovering steps](thin-steps.md) gives the initial height bound. [Middle avoidance](middle-avoidance.md) keeps a constant fraction of the sieve weight after accounting for simultaneous concentrations.

[Thin masks](../pin-couplings/thin-masks.md) proposes the sharp pin sum for **any subset of relative density at least $(\log(2m))^{-A}$** of any nonempty periodic pattern on $[m]^2$, for any fixed $A>0$ and integer period $Q\le m^{1-\epsilon}$, $\epsilon>0$ fixed. It also treats translates of a square in the standard integral basis of a varying imaginary quadratic field under the stated height and size bounds. The proof controls the probability that both inputs concentrate on the same tuple of primes. [Checks](../pin-couplings/check_thin_masks.py) · [Output](../pin-couplings/thin-masks-results.txt)

[Radial lines](radial-lists.md) gives new tests for arbitrary sets. Write $N=n^2/\sum_x D_x$ and draw a uniform ordered pair of distinct sites $x,y$. Choose $z$ on the circle centered at $x$ through $y$. To predict the rotation from $y-x$ to $z-x$ with fixed positive probability, even using lists depending on the pin and the bisector of $y,z$, the proposed lower bounds on list length are $\gg N^3$ for uniform $z$ and $\gg N^4$ for the next target in circular order. Diagonals count as misses.

[Adaptive digits](adaptive-digits.md) and [characters on the digit groups](digit-characters.md) propose a sharp exponent in a related inverse theorem. For $A\subset\mathbb C$ finite, $\lambda\ne0$, $|A+\lambda A|\le K|A|$ and $\log|A|\ge C\log^2(2K)$ with $C$ sufficiently large, the degree and log Mahler measure of $\lambda$ are $O(\log(2K))$. The exponent two is necessary. This lowers the size threshold in both [uniform](dilate-height.md) and [consecutive](consecutive-heights.md) rotation height estimates.

These are proposed proofs for independent review. Neither an appropriate cover nor a short list is known for a general hypothetical failure. **Strong #604 remains open.**

## Thin rectangles and frequent rotations · 28 December 2026

[Thin rectangles](../pin-couplings/thin-squares.md) proposes the sharp pin sum for **arbitrary subsets at inverse logarithmic density** in any planar arithmetic rectangle. Let the two steps be real-linearly independent, let $N$ be the product of the side counts and take any fixed $A>0$. For $n\ge2$ selected sites,
$$
           n\ge N/(\log(2N))^A
                  \quad\Longrightarrow\quad
           \sum_x D_x(P)\gg_A n^2/\sqrt{\log(2n)} .
$$
The proof chooses a depth at which the next block of residue digits has bounded conditional entropy loss. A separate estimate bounds the number of primes missed between the small-prime tests and the sieve on the sparse sets. The aspect ratio, angle and step lengths are unrestricted.

* The many-piece version allows a common imaginary quadratic field and common minimum orders at split primes, under the stated size and integrality hypotheses. [Checks](../pin-couplings/check_thin_squares.py) · [Output](../pin-couplings/thin-squares-results.txt)
* [Different denominators](../pin-couplings/mixed-poles.md) allows both steps and shifts to have different poles with a polylogarithmic cost per piece as specified there. A list depending on the pin bounds the possible cancellations between opposite orders. [Checks](../pin-couplings/check_mixed_poles.py) · [Output](../pin-couplings/mixed-poles-results.txt)

[Rotation spaces](rotation-spaces.md) applies to arbitrary planar sets with $\rho=n^{-2}\sum_x D_x$ small. Draw distinct $x,y$ uniformly, then take $z$ uniform on the circle at $x$ through $y$, or the next target in circular order. Suppose a single list of $m$ rotations captures $(z-x)/(y-x)$ with fixed positive probability. Write $k=\log(2m)$ and $L=\log(2n)$.

* If $L\ge Ck^2$, all sites with $D_x\le n/10$ and their conjugates, after normalization at two such sites, belong to one number field of degree $D=O(k)$. If $L\ge Ck^3$, the individual logarithmic heights multiplied by $D$ are $O(k(1+\log n/\log(1/\rho))^2)$ for [uniform targets](dilate-height.md) and $O(kL^2)$ for [consecutive targets](consecutive-heights.md). Constants and the threshold on $\rho$ can depend on the success probability.
* [Small sums with a dilate](dilate-height.md) bounds the full Mahler measure by $K^{O(1)}$ if $|A+\lambda A|\le K|A|$ for finite $A\subset\mathbb C$, $\lambda\ne0$ and $\log|A|\ge C\log^3(2K)$. [Dyadic sampling](dyadic-sampler.md) and [the sampling walk](sampling-walk.md) supply a progression in $4A-4A$. They use ideas of Fei and of Hosseini, Kelley and Lovett. The notes also give a total variation estimate in arbitrary finite abelian groups.
* [Sparse comparisons](sparse-tangents.md) gives logarithmic random samples for infinitesimal motions and local stability under $\max D_x\le(1/2-\sigma)n$ for fixed $\sigma>0$. [Different shifts](branching-shifts.md) gives a sharp sum on Gaussian squares allowing bounded losses of digits on most pairs with further restrictions on leading digits.

These are proposed proofs for independent review. A general set with few distances need not be known to have a short rotation list or a sufficiently dense grid cover. **Strong #604 remains open.**

## Recovering the sites from a few pins · 28 December 2026

[Tangents at rich bisectors](tangent-rank.md) gives a proposed restriction for **arbitrary** planar sets. For $n$ distinct sites, let $r_1$ be the dimension of velocity fields preserving all pinned equalities to first order. With an absolute $c>0$,
$$
        \max_x D_x\le cn\quad\Longrightarrow\quad
        \operatorname{trdeg}_{\mathbb Q}\mathbb Q(P)\le r_1\ll\log(2n).
$$
If $\sum_xD_x=o(n^2)$ the bound holds on $(1-o(1))n$ sites. The proof interpolates the normal velocities on a common bisector. Three reflections around a triangle give a radial constraint, and two pins suffice in the case of many repeated sides.

* [Coordinate recovery](coordinate-seeds.md) uses a uniform sample of $O(\log^2 n)$ pin coordinates together with the labeled pinned equalities when $\max_x D_x\le n/4$. With high probability these inputs determine all the sites uniquely, with rational formulas of degree $O(n)$. A realization preserving the distance order and orientations exists in a single number field of degree at most $\exp(O(\log^3 n))$. This last statement allows changing the coordinates. [Private rows](private-rows.md) and [Incident directions](incident-directions.md) give the sampling estimates using polynomials affine along prescribed lines.
* [Ratio samples](ratio-samples.md) applies on the sites with $D_x\le n/10$ when $\rho=n^{-2}\sum_x D_x$ is sufficiently small. With the equalities given, $O(\log n)$ random ratios of squared distances at pins give local uniqueness up to similarity. The current global argument uses $O(\log^3 n/\log(1/\rho))$ ratios.
* [Modal orders](modal-orders.md) proposes the sharp sum $\sum_xD_x\gg n^2/\sqrt{\log(2n)}$ for $n\ge\delta mM^2$ sites on $m$ squares $a_j+g_j[M]^2$ with Gaussian rational parameters and polynomial step heights. At every split prime both orders of $a_j/g_j$ must be nonnegative after a common choice of origin. The orders of $g_j$ have **arbitrary signs and powers**, with unrestricted overlap. The result allows $m\le M^{2-\epsilon}$ or any $m$ with polynomial shift heights. [Leading digits](unit-sieve.md) gives the local estimates, including reconstruction of a pin from two targets.
* [Quotients at two pins](chord-quotients.md) bounds the chance of predicting the ratio of rotations of one chord using a list that can depend on the bisector and a sampled pivot. It also strengthens simultaneous height bounds when the rotations are algebraic.

These are proposed proofs for independent review. The sharp bound for arbitrary planar sets remains open.

## More arbitrary affine grids · 28 December 2026

Let $n\ge\delta mM^2$ sites lie on $m$ affine images of $[M]^2$ and set $\ell_1=\log(2n)$, $\ell_{j+1}=\log(2\ell_j)$. We propose the sharp sum $\sum_x D_x\gg_\delta n^2/\sqrt{\ell_1}$ for **arbitrary shifts and arbitrary invertible real step matrices** whenever
$$
                 \log m\le c_\delta\sqrt{\ell_1\ell_2}/\ell_3^{1/4}.
$$
This includes any fixed power of $\log n$ pieces at large $n$. [Popular powers](popular-powers.md) clears frequent prime powers across the pieces and varies both input sites when estimating denominators. [Kernel averages](kernel-rectangles.md) gives the displayed range by estimating the weight lost to pairs sharing a residual prime. These arguments extend [Affine translates §7](affine-translates.md).

* [Step intervals](step-intervals.md) gives a separate sharp sum for Gaussian steps with arbitrary overlap and powers in the split supports. It assumes polynomial step heights, nonnegative split orders, shifts locally divisible by their steps there and uniform reciprocal tails. It allows $m\le M^{2-\epsilon}$ for rational shifts and arbitrary $m$ with polynomial shift heights.
* [Triples of fractions](fraction-triples.md) applies without a cover. With $N=n^2/\sum_xD_x$ tending to infinity, rational half-angle parameters of height at most $N^{4/3-\epsilon}$ have vanishing probability for uniform sampling on the circle. For the next target the exponent becomes $7/3-\epsilon$. The note also allows changes of angular origin depending on the bisector.

These are proposed proofs for review. The affine cover assumption and arithmetic restrictions are substantive. **Strong #604 remains open.**

## Similar squares with independent scales · 28 December 2026

Let $S=\sum_xD_x$, $K=\mathbb Q(i)$ and $n\ge\delta mM^2$. Suppose the sites are assigned to $m\le M^{2-\epsilon}$ pieces $a_j+b_j[M]^2$ with arbitrary complex shifts and nonzero steps. [Similar squares](similar-squares.md) proposes $S\gg n^2$ whenever a fixed positive fraction of pairs cross distinct $a_j+b_jK$ or have step ratios of height above $M^C$. This removes all relative length restrictions in [Rotated squares](rotated-squares.md). The [local lemma](scale-curves.md) uses a shared cubic curve to discard $O(M\log M)$ indices once per high offset. If $S=o(n^2)$, after one similarity almost all sites lie on pieces with Gaussian rational shifts and polynomial-height Gaussian rational steps.

Three related proposed bounds apply without a cover. Write $N=n^2/S$.

* [Chord lists](chord-lists.md) bounds prediction from the pin and bisector. As $N\to\infty$, Gaussian rational half-angle parameters of height at most $N^{9/7-\epsilon}$ occur with vanishing probability for a uniform second target on the circle. For the next target in circular order the exponent becomes $16/7-\epsilon$.
* [Angle denominators](angle-denominators.md) gives one Gaussian integer box of log side length $n^{o(1)}$ for a positive fraction of the sites if a positive fraction of uniform-circle rotations have a common polynomial denominator.
* [Block matching](block-matching.md) gives a sharp logarithmic bound for coordinate tests on matched pairs of lines. Under the stated principal angle hypothesis, and a sufficiently small linear maximum pin count, the dimension of infinitesimal motions is $O(K_0\log^3(2n))$ for angle ratio bound $K_0$. The second pass requires no angle hypothesis.

**Strong #604 remains open.** The sharp sum bound is still missing even for the resulting Gaussian rational steps with unrestricted split prime support.

## Distance ratios in arbitrary local units · 28 December 2026

Let $\rho=n^{-2}\sum_xD_x$ be sufficiently small and $B=\{x:D_x\le n/10\}$. [Local scales](local-scales.md) allows arbitrary positive $\lambda_x$ at each pin. In particular the measurement $\lambda_x|x-y|^2$ can be a ratio of two squared distances at $x$ with a reference chosen separately at each pin.

* [Agreement](scale-agreement.md) gives probability $O(d\rho)$ that a measurement at a uniform ordered pair has degree at most $d$ over a given field if the normalized squared lengths within $B$ generate an extension of larger degree. The proof counts the exceptional pairs arising from inversions.
* [Heights](local-heights.md) requires just $C\rho n^2$ measurements of algebraic height at most $H\ge2$ for a bound $H^{O(1)}$ on all normalized lengths in squared form. Each output uses at most 9,120 inputs with boundedly many arithmetic operations and square-root choices.
* Given the labeled positive equalities on $B$, [random ratios](scale-agreement.md#7-a-few-random-ratios-generate-the-metric-field) determine the real configuration there up to similarity with high probability. The sample size is $n^{o(1)}$ even if a fixed fraction below one half of the values are changed, for sufficiently small $\rho$ depending on that fraction. This uniqueness proof uses [Random pins](random-pins.md).

These are proposed proofs. They allow a hypothetical failure where almost every ratio has high degree or large height. **Strong #604 remains open.**

## Fields of lengths and rotations · 28 December 2026

Let $\rho=n^{-2}\sum_xD_x$ be sufficiently small and $B=\{x:D_x\le n/10\}$. The following proposed results apply to arbitrary planar sets. Choose a uniform ordered pair $x,y$ of distinct sites from the full set.

* [Length fields](length-fields.md) gives probability $O(d\rho)$ that $\lambda|x-y|^2$ has degree at most $d$ over a fixed base field if the field generated by **all** such squared lengths within $B$ has degree greater than $d$. The positive scale $\lambda$ is arbitrary and fixed. If at least $C\rho n^2$ ordered pairs give algebraic scaled squared lengths of height at most $H\ge2$, those within $B$ all have height $H^{O(1)}$.
* [Angle cells](angle-cells.md) gives probability $O((d\rho)^{4/5})$ for degree at most $d$ of the rotation $(z-x)/(y-x)$ if the field of normalized sites of $B$ and their conjugates has degree greater than $d$. Draw $z$ uniformly from the circle about $x$ through $y$ in the full set. The proof uses a [rich-circle bound in four real dimensions](complex-circles.md). The [sampled rotation theorem](sampled-rotations.md) uses actual angles at a few pins to recover the field under a small maximum pin count.
* Thus on a failure of the sharp sum bound, a fixed positive probability of degree $d=O(\sqrt{\log n})$ in either test forces the corresponding field degree down to $d$ or less. Almost every sample then generates that field.

There are also two recovery results using just pinned equalities and known pin coordinates. For $M=\max_xD_x\le cn$, [Short frames](short-frames.md) recovers each site by boundedly many arithmetic operations from at most 24 members of **any** subset of size at least $C(1+M^2/n)$. [Expanding triangles](expanding-triangles.md) gives optimal logarithmic sample order for full comparison row coverage with failure probability at most $n^{-10}$ on square grids with a sufficiently small fixed fraction of arbitrary deletions.

**Strong #604 remains open.** The field bounds allow most samples to have high degree, and the reconstruction results impose no general height bound.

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

Use Python 3.10 or later with assertions enabled and no third-party modules. Run `python3 -B replay.py` in this directory to compare all ninety-one scripts with their saved outputs, or run the commands individually.

| Command | Saved output | Diagnostic |
|---|---|---|
| `python3 check_dyadic_sampler.py` | [dyadic-sampler-results.txt](dyadic-sampler-results.txt) | Cancellation across dyadic shifts and moments for a fourfold convolution |
| `python3 check_sampling_walk.py` | [sampling-walk-results.txt](sampling-walk-results.txt) | Reverse exposure, cyclic kernels and boxes in a cyclic model |
| `python3 check_dilate_height.py` | [dilate-height-results.txt](dilate-height-results.txt) | Polynomial fibers, reflected roots, entropy and two partners |
| `python3 check_rotation_spaces.py` | [rotation-spaces-results.txt](rotation-spaces-results.txt) | Rational subspaces, transport and two kinds of lines |
| `python3 check_consecutive_heights.py` | [consecutive-heights-results.txt](consecutive-heights-results.txt) | Multipliers around cycles, linear systems and repeated chords |
| `python3 check_sparse_tangents.py` | [sparse-tangents-results.txt](sparse-tangents-results.txt) | Erased anchors, repeated directions and Jacobian certificates |
| `python3 check_branching_shifts.py` | [branching-shifts-results.txt](branching-shifts-results.txt) | Defects at split primes and incompatible translations |
| `python3 check_hypersurface_chords.py` | [hypersurface-chords-results.txt](hypersurface-chords-results.txt) | Reflection weights, common projections and branch counts |
| `python3 check_rational_actions.py` | [rational-actions-results.txt](rational-actions-results.txt) | Heights, ramification, finite fibers and coset exchanges |
| `python3 check_shared_lifts.py` | [shared-lifts-results.txt](shared-lifts-results.txt) | Different integer spacings, split orders and lift digits |
| `python3 check_power_density.py` | [power-density-results.txt](power-density-results.txt) | Large residue observations, centered powers and order allocations |
| `python3 check_order_entropy.py` | [order-entropy-results.txt](order-entropy-results.txt) | Conditional entropy, capacities and finite cuts |
| `python3 check_one_sided_dynamics.py` | [one-sided-dynamics-results.txt](one-sided-dynamics-results.txt) | Sign changes, multiplicities and equal-length triples |
| `python3 check_quantitative_pins.py` | [quantitative-pins-results.txt](quantitative-pins-results.txt) | Extremal weights, subset thinning, nested fractions, variance and limiting maps |
| `python3 check_lift_surfaces.py` | [lift-surfaces-results.txt](lift-surfaces-results.txt) | Surface dependence, exceptional circles, row packing and resultants |
| `python3 check_shared_orders.py` | [shared-orders-results.txt](shared-orders-results.txt) | Displacement orders before tiling and shared prime allocations |
| `python3 check_quantitative_graphs.py` | [quantitative-graphs-results.txt](quantitative-graphs-results.txt) | Path and cycle classes, ordered entropy and bridge comparisons |
| `python3 check_long_ears.py` | [long-ears-results.txt](long-ears-results.txt) | Sparse matrix powers, weighted walks and incidence sampling |
| `python3 check_ear_lower.py` | [ear-lower-results.txt](ear-lower-results.txt) | Grid displacements, weighted path counts, permutations and length records |
| `python3 check_light_rotations.py` | [light-rotations-results.txt](light-rotations-results.txt) | Rotation heights and restrictions on shared fibers |
| `python3 check_one_coefficient.py` | [one-coefficient-results.txt](one-coefficient-results.txt) | Two-chord determinants, lifted lines, formal conjugate variables and mixed triples |
| `python3 check_projective_lengths.py` | [projective-lengths-results.txt](projective-lengths-results.txt) | Conic and full-rank Gram recovery, concentric circles and infinitesimal inversion |
| `python3 check_fractional_fields.py` | [fractional-fields-results.txt](fractional-fields-results.txt) | An embedding without conjugation symmetry and products on cycles |
| `python3 check_rotation_scales.py` | [rotation-scales-results.txt](rotation-scales-results.txt) | Scale recovery, exceptional bisectors and single predictions |
| `python3 check_twisted_angles.py` | [twisted-angles-results.txt](twisted-angles-results.txt) | Fractional linear graphs on two lines and opposite rays |
| `python3 check_operator_families.py` | [operator-families-results.txt](operator-families-results.txt) | Simultaneous invariance and root scales in small sums |
| `python3 check_low_prime_tests.py` | [low-prime-tests-results.txt](low-prime-tests-results.txt) | Random side choices, kernel moments and fixed residual supports |
| `python3 check_thin_steps.py` | [thin-steps-results.txt](thin-steps-results.txt) | Step heights, congruences with unequal minima and the stopping product |
| `python3 check_middle_avoidance.py` | [middle-avoidance-results.txt](middle-avoidance-results.txt) | Conditional hit sums, isolated tuples and Bonferroni truncation |
| `python3 check_thin_grids.py` | [thin-grids-results.txt](thin-grids-results.txt) | Missing inputs, frequency separation and weighted clearing |
| `python3 check_radial_lists.py` | [radial-lists-results.txt](radial-lists-results.txt) | Radial lines, rotation probabilities, determinants and quotient heights |
| `python3 check_adaptive_digits.py` | [adaptive-digits-results.txt](adaptive-digits-results.txt) | Finite-place digits, conjugates, ranks and conditional entropy |
| `python3 check_digit_characters.py` | [digit-characters-results.txt](digit-characters-results.txt) | Characters on digit quotients, real lifts and refinement costs |
| `python3 check_coordinate_seeds.py` | [coordinate-seeds-results.txt](coordinate-seeds-results.txt) | Recovering coordinates, certificates and changing the sample |
| `python3 check_private_rows.py` | [private-rows-results.txt](private-rows-results.txt) | Moment curve polynomials, local evaluation and labeled row spans |
| `python3 check_incident_directions.py` | [incident-directions-results.txt](incident-directions-results.txt) | Multiple zeros and grouping on projective curves |
| `python3 check_ratio_samples.py` | [ratio-samples-results.txt](ratio-samples-results.txt) | Local uniqueness, the quadratic velocity field and ratio Jacobians |
| `python3 check_tangent_rank.py` | [tangent-rank-results.txt](tangent-rank-results.txt) | Repeated derivatives, normal velocities and reflection cycles |
| `python3 check_modal_orders.py` | [modal-orders-results.txt](modal-orders-results.txt) | Signed widths, changes of input and summation over digit depths |
| `python3 check_unit_sieve.py` | [unit-sieve-results.txt](unit-sieve-results.txt) | Conditional leading digits, products of tests and reconstructed pins |
| `python3 check_chord_quotients.py` | [chord-quotients-results.txt](chord-quotients-results.txt) | Sampling pivots on bisectors, rotation quotients and height exponents |
| `python3 check_kernel_rectangles.py` | [kernel-rectangles-results.txt](kernel-rectangles-results.txt) | Conditional entropy, clipped factors and restrictions on the two labels |
| `python3 check_popular_powers.py` | [popular-powers-results.txt](popular-powers-results.txt) | Frequent prime powers, affine tiling, joint lifts and cut rectangles |
| `python3 check_step_intervals.py` | [step-intervals-results.txt](step-intervals-results.txt) | Overlapping split supports, allocations and two choices of inputs |
| `python3 check_fraction_triples.py` | [fraction-triples-results.txt](fraction-triples-results.txt) | Affine ratios, denominator profiles and transformations of the unit circle |
| `python3 check_similar_squares.py` | [similar-squares-results.txt](similar-squares-results.txt) | Two-pin fields, repeated multipliers and positive ideal orders |
| `python3 check_scale_curves.py` | [scale-curves-results.txt](scale-curves-results.txt) | Rank-three matches, quadratic fibers and fractional linear maps |
| `python3 check_chord_lists.py` | [chord-lists-results.txt](chord-lists-results.txt) | Rotation lists and triples of rational half-angle parameters |
| `python3 check_angle_denominators.py` | [angle-denominators-results.txt](angle-denominators-results.txt) | Families of large targets and common denominators |
| `python3 check_block_matching.py` | [block-matching-results.txt](block-matching-results.txt) | Gaussian observations, projections and reflection identities |
| `python3 check_local_scales.py` | [local-scales-results.txt](local-scales-results.txt) | Calibrating noncollinear and collinear anchors |
| `python3 check_scale_agreement.py` | [scale-agreement-results.txt](scale-agreement-results.txt) | Dual forms, inversions, projector formulas and extra ties |
| `python3 check_local_heights.py` | [local-heights-results.txt](local-heights-results.txt) | Line and circle ambiguities, auxiliary pins and recovery |
| `python3 check_length_fields.py` | [length-fields-results.txt](length-fields-results.txt) | Squared lengths, the agreement quadric and perpendicular planes |
| `python3 check_angle_cells.py` | [angle-cells-results.txt](angle-cells-results.txt) | Embedding agreement on pinned circles and exact probability masses |
| `python3 check_complex_circles.py` | [complex-circles-results.txt](complex-circles-results.txt) | Concentrated centers, cylinders and infinitesimal rotations |
| `python3 check_sampled_rotations.py` | [sampled-rotations-results.txt](sampled-rotations-results.txt) | Propagation of rotations, minors and noncommuting embeddings |
| `python3 check_short_frames.py` | [short-frames-results.txt](short-frames-results.txt) | Recovery by reflections and the count of exceptional targets |
| `python3 check_expanding_triangles.py` | [expanding-triangles-results.txt](expanding-triangles-results.txt) | Triangle expansion, square-grid deletions and row coverage |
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
