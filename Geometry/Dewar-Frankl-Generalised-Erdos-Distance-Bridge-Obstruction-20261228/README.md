# Generalized Erdős distances and the role of bridges

## Erdős 604 · Beyond a square root in the log density loss · 28 December 2026

For $n\ge2$ arbitrary sites of a planar arithmetic rectangle of volume $N$, put $L=\log(2N)$. [Slower revelation](pin-couplings/slower-revelation.md) proposes that for an absolute $c>0$ and sufficiently large $N$,
$$
    \log(N/n)\le c\sqrt{\frac{L\log L}{\log\log L}}
      \quad\Longrightarrow\quad
              \sum_{x\in P}D_x(P)\gg n^2/\sqrt{\log(2n)} .
$$
The steps may be any two independent vectors. [Requested digits](pin-couplings/requested-lifts.md) reaches log density loss $c_0\sqrt L$ by revealing extra digits according to the probability of agreement at each prime. To go further we reveal them more slowly at the larger primes and center one prime-power agreement at a time inside the sieve moment.

[Rational actions](pinned-604-additive-sets/rational-actions.md) proposes a linear average distance count if an embedding acts on the sites with $D_x\le n/10$ by a fixed rational function of degree at least two over the algebraic numbers. It also bounds the number of sites expressible using groups of small rank. [Chords on a hypersurface](pinned-604-additive-sets/hypersurface-chords.md) uses a second realization preserving the pinned equalities. Under its hypotheses, a fixed-degree equation on a positive fraction of paired sites forces short chords on bisectors containing $\gg\rho^{-3}$ sites, where $\rho=n^{-2}\sum_xD_x$. The comparisons have bounded separation in the circular order.

These are proposed proofs for independent review. **The sharp unrestricted bound in #604 remains open.**

The plane, grid and prescribed-root guides have 149 finite checks in this release.

## Erdős 604 · Sparser arithmetic rectangles and periodic patterns · 28 December 2026

[The cube root range](pin-couplings/cube-root.md) proposes the sharp sum $\sum_{x\in P}D_x(P)\gg_{A,\gamma} n^2/\sqrt{\log(2n)}$ in any planar arithmetic rectangle of volume $N$ with arbitrary independent steps. For $n\ge2$ sites and $L=\log(2N)$ the proposed density condition is
$$
                n/N\ge\exp\!\left(-A\big(L(\log L)^\gamma\big)^{1/3}\right)
                        \qquad (A>0,\ 0\le\gamma<2).
$$
The [sieve](pin-couplings/spread-sieve.md) groups targets by their two index residues at exceptional primes. [Longer lifts](pin-couplings/long-lifts.md) chooses digit depths by observing how frequently two sites agree. To reach the cube root range, the proof refines larger primes less often and bounds the test weights on small sets of labels.

[Periodic patterns](pin-couplings/mask-lifts.md) treats any nonempty residue pattern of period $Q\le m^{1-\epsilon}$ in $[m]^2$ for fixed $\epsilon>0$. The same conclusion is proposed at density $\exp(-A(\log(2m))^{1/8})$ **inside the pattern**, with dependence also on $\epsilon$. The argument controls the source distribution on a whole list of prime powers selected by the targets. [Many squares](pinned-604-additive-sets/shared-lifts.md) treats up to $M^{1-\kappa}$ squares of side count $M$ with origins on a line of fixed direction and integer spacings of log size $O((\log(2M))^{1-\epsilon})$, allowing log density loss $O((\log(2M))^r)$ for $0<r\le3/10$ and $2r<\epsilon$.

[Power density](pinned-604-additive-sets/power-density.md) studies the rectangle problem for $K=N/n$ with $\log K$ large and at most $c\log N$. If additive energy is at most $n^3 K^{-\epsilon}$, the proposed sum is $\gg_\epsilon n^2\sqrt{\log K/\log(2n)}$. The note gives additional geometric criteria and a quantitative inverse statement.

[Order entropy](pinned-604-additive-sets/order-entropy.md) gives a bound based on the number of prime ideal factors in the denominator of a random rotation within a pinned circle, without a bound on their norms. [Polynomial actions](pinned-604-additive-sets/one-sided-dynamics.md) proposes a linear number of distances per pin on average when one field embedding acts by a fixed polynomial over the algebraic numbers of degree at least two. Separately it bounds ordered isosceles triples by $O_F(n^2)$ on finite subsets of the preperiodic points of any fixed rational map $F$ of degree at least two.

These are proposed proofs for independent review. **The sharp unrestricted bound in #604 remains open here.**

Separate AI reviews of the cube root argument examined the moment counts, the conditional kernel bound, row pruning and the two different costs of the extra digits. The conclusion relies on the earlier rotation estimates, including the slow-pair argument in [All powers](pin-couplings/all-powers.md). The passage to arbitrary planar sets still lacks a way to recover usable arithmetic structure from many repeated pinned distances.

To reproduce the 145 finite checks in this release, run the following from this directory with Python 3.10 or later. These compare the diagnostic outputs with the saved files. The asymptotic proofs and their dependencies require separate review.

```sh
python3 -I pinned-604-additive-sets/replay.py
python3 -I pin-couplings/replay.py
python3 -I pin-depth/replay-depth.py
```

## Erdős 604 · A quantitative estimate for unrestricted planar pins · 28 December 2026

[Quantitative pins](pinned-604-additive-sets/quantitative-pins.md) proposes an explicit rate for **every** planar set of $n$ distinct sites. Choose $(x,y)$ uniformly among ordered distinct pairs and write $k(x,y)$ for the number of sites on the circle at $x$ through $y$, counting $y$. For $L=\log(2n)$ and absolute $C,c>0$ the proposed tail is
$$
               \Pr(\log k(x,y)\ge a)\le e^{-ca}\qquad(a\ge C\sqrt L).
$$
In particular $D_x\ge n\exp(-C_\epsilon\sqrt L)$ outside at most $\epsilon n$ pins for every fixed $\epsilon>0$. The proof uses the hierarchies and geometric arguments of OpenAI's *The weak pinned planar distance theorem*. A new restriction estimate uses random thinning of one cell with some targets held fixed. [Small rotations](pinned-604-additive-sets/light-rotations.md) gives a refinement. For groups on the pinned circles whose pairwise rotations lie in a common field of degree $d$ and have logarithmic height at most $H$, the group-size threshold becomes $C\sqrt\Lambda\log(2+L/\Lambda)$, $\Lambda=d(1+H)$.


[Surfaces](pinned-604-additive-sets/lift-surfaces.md) gives a different test. Put $\rho=n^{-2}\sum_xD_x$. Suppose a second complex planar realization of the labels with $D_x\le n/10$ preserves their pinned equalities and has no zero squared distance between distinct labels. Unless it comes from a similarity, every degree-$d$ algebraic surface in the four paired coordinates contains $O(d\rho n)$ labels. A fixed nontrivial degree-$e$ polynomial relation on the two squared lengths holds at most $O(e^2\rho n^2)$ times.

[Shared primes](pinned-604-additive-sets/shared-orders.md) proposes the sharp sum $\sum_xD_x\gg n^2/\sqrt L$ on subsets of $m$ axis-parallel squares of side count $M$ whose origins lie along a common side direction. It allows $n\ge m M^2(\log(2M))^{-A}$ and $\log m\le C(\log(2M))^{1-\epsilon}$ with arbitrary real spacings, for fixed $A,C\ge1$ and $0<\epsilon<1$. The proof predicts the displacement orders before tiling. The note gives a more general allocation criterion.

[Uniform graph counts](pinned-604-additive-sets/quantitative-graphs.md) uses the pin moment to control the number of other injective drawings with the same record. [Longer ears](pinned-604-additive-sets/long-ears.md) proposes, for all $3\le k\le n$, that the full class size $M_k$ of a uniform drawing satisfies
$$
                     (\mathbb E M_k^\theta)^{1/\theta}
                               \le C^k(1+L^k/n)
$$
for absolute $\theta,C>0$ for cycles with one pinned site and paths with both endpoints specified. The argument uses powers of a weighted equal-distance matrix. It gives graph bounds with absolute constants through ear size $L/\log L$. A [two-sided estimate on the square grid](pinned-604-additive-sets/ear-lower.md) gives the transition for each fixed moment order $0<\alpha\le1$. Up to factors exponential in $k$, $\mathbb E M_k^\alpha$ there is $1+n^{-\alpha} L^{(2^\alpha-1)(k-1)}$, even for $k=n$.

These are proposed proofs for independent review. **The unrestricted sharp order in #604 and the sharp general graph loss remain open here.**

The plane, grid and prescribed-root guides have 137 finite checks in this release.

## Erdős 604 · Fractional linear images and measurements with unknown scales · 28 December 2026

[Fractional fields](pinned-604-additive-sets/fractional-fields.md) gives a new class with a pin sum above the requested order. If an embedding of the field of the sites and their conjugates acts on the sites as **one nonaffine fractional linear map**, then for $L=\log(2n)$ the proposed estimate is
$$
                         \sum_xD_x\gg n^2/(L\log(2L))^{2/9}.
$$
An example consists of reciprocals $1/(s-a)$ for $s$ in any subfield of $\mathbb C$ and $a$ outside that field. The lift sends targets on each physical circle to one complex line. The count uses complex line incidences and real point-circle incidences.

[Recovering the metric](pinned-604-additive-sets/projective-lengths.md) allows an arbitrary unknown multiplier at **each end** of a squared length. Write $\rho=n^{-2}\sum_x D_x$ and $B=\{x:D_x\le n/10\}$. For sufficiently small $\rho$, any $C\rho n^2$ directed observations generate a field containing all normalized squared lengths on $B$. The note also proves height bounds and random recovery from squared absolute cross ratios with corrupted answers. The pinned equalities recover the point at infinity using two pairs of concentric circles.

[Two scales](pinned-604-additive-sets/rotation-scales.md) and [One coefficient](pinned-604-additive-sets/one-coefficient.md) address a rotation $u$ from $y-x$ to $z-x$ on one pinned circle. They test only $g=p_x u/(t_y(1-u))$ with nonzero scales chosen independently at pins and targets. For fixed positive success on uniform targets or windows, if $\rho$ and $L\rho^4$ are sufficiently small, readings in a field $F$ force all normalized coordinates and their conjugates on $B$ into $F\bar F$. For uniform targets and sufficiently wide windows the conclusion improves to $F$ itself. The height estimate uses just the same single reading. [Twisted angles](pinned-604-additive-sets/twisted-angles.md) controls products and quotients of independent rotations with an arbitrary fixed multiplier.

[Operator families](pinned-604-additive-sets/operator-families.md) gives a related simultaneous estimate. For a finite set $A\subset\mathbb C$ and $k=\log(2K)$ with $\log|A|\ge C k^2$, all scalars $\lambda$ with $|A+\lambda A|\le K|A|$ generate a single field of degree $D=O(k)$ and satisfy $D h(\lambda)=O(k)$ in logarithmic height. It applies even to a comparison test using different additive sets at each pin and target.

[Choosing the tied digit](pinned-604-additive-sets/low-prime-tests.md) increases the number $m$ of arbitrary affine grids of side $M$ covered by [Thin grids](pinned-604-additive-sets/thin-grids.md). Put $\ell_1=\log(2n)$ and $\ell_{i+1}=\log(2\ell_i)$. For any fixed $A\ge1,C\ge0$, the proposed sharp pin sum applies at $n\ge m M^2(\log(2M))^{-A}$ for
$$
            \log m\le\sqrt{\ell_1\ell_2}\,\ell_3^{-(1-\log 2)/4}
                                                \exp(C\sqrt{\ell_4}).
$$
The earlier denominator exponent was $1/4$. An example limits the new selection argument when the residual supports are fixed.

These are proposed proofs for independent review. The tests impose necessary conditions on a counterexample. We have no argument forcing one of the required arithmetic or cover hypotheses. **Unrestricted sharp #604 remains open.**

The plane, grid and prescribed-root guides have 130 finite checks in this release.

## Erdős 604 · Thin affine grids and conditional rotations · 28 December 2026

[Thin affine grids](pinned-604-additive-sets/thin-grids.md) addresses unions of $m$ affine images of $[M]^2$ with **arbitrary translations and invertible real step matrices**. For $n\ge2$ sites in the union put $\ell_1=\log(2n)$ and $\ell_{i+1}=\log(2\ell_i)$. For fixed $A\ge1$ and some $c_A>0$ the proposed implication is
$$
 n\ge m M^2(\log(2M))^{-A},\qquad \log m\le c_A\frac{\sqrt{\ell_1\ell_2}}{\ell_3^{1/4}}
       \quad\Longrightarrow\quad \sum_xD_x\gg_A n^2/\sqrt{\log(2n)} .
$$
This matches the number of pieces in [Kernel averages](pinned-604-additive-sets/kernel-rectangles.md) while permitting inverse logarithmic density. For a common matrix or common split minima, $m\le M^{1-\epsilon}$ suffices with dependence also on fixed $\epsilon>0$. [Recovering steps](pinned-604-additive-sets/thin-steps.md) gives the initial height bound. [Middle avoidance](pinned-604-additive-sets/middle-avoidance.md) keeps a constant fraction of the sieve weight after accounting for simultaneous concentrations.

[Thin masks](pin-couplings/thin-masks.md) proposes the sharp pin sum for **any subset of relative density at least $(\log(2m))^{-A}$** of any nonempty periodic pattern on $[m]^2$, for any fixed $A>0$ and integer period $Q\le m^{1-\epsilon}$, $\epsilon>0$ fixed. It also treats translates of a square in the standard integral basis of a varying imaginary quadratic field under the stated height and size bounds. The proof controls the probability that both inputs concentrate on the same tuple of primes. [Checks](pin-couplings/check_thin_masks.py) · [Output](pin-couplings/thin-masks-results.txt)

[Radial lines](pinned-604-additive-sets/radial-lists.md) gives new tests for arbitrary sets. Write $N=n^2/\sum_x D_x$ and draw a uniform ordered pair of distinct sites $x,y$. Choose $z$ on the circle centered at $x$ through $y$. To predict the rotation from $y-x$ to $z-x$ with fixed positive probability, even using lists depending on the pin and the bisector of $y,z$, the proposed lower bounds on list length are $\gg N^3$ for uniform $z$ and $\gg N^4$ for the next target in circular order. Diagonals count as misses.

[Adaptive digits](pinned-604-additive-sets/adaptive-digits.md) and [characters on the digit groups](pinned-604-additive-sets/digit-characters.md) propose a sharp exponent in a related inverse theorem. For $A\subset\mathbb C$ finite, $\lambda\ne0$, $|A+\lambda A|\le K|A|$ and $\log|A|\ge C\log^2(2K)$ with $C$ sufficiently large, the degree and log Mahler measure of $\lambda$ are $O(\log(2K))$. The exponent two is necessary. This lowers the size threshold in both [uniform](pinned-604-additive-sets/dilate-height.md) and [consecutive](pinned-604-additive-sets/consecutive-heights.md) rotation height estimates.

These are proposed proofs for independent review. Neither an appropriate cover nor a short list is known for a general hypothetical failure. **Strong #604 remains open.**

The plane, grid and prescribed-root guides have 123 finite checks in this release.

## Erdős 604 · Thin rectangles and frequent rotations · 28 December 2026

[Thin rectangles](pin-couplings/thin-squares.md) proposes the sharp pin sum for **arbitrary subsets at inverse logarithmic density** in any planar arithmetic rectangle. Let the two steps be real-linearly independent, let $N$ be the product of the side counts and take any fixed $A>0$. For $n\ge2$ selected sites,
$$
           n\ge N/(\log(2N))^A
                  \quad\Longrightarrow\quad
           \sum_x D_x(P)\gg_A n^2/\sqrt{\log(2n)} .
$$
The proof chooses a depth at which the next block of residue digits has bounded conditional entropy loss. A separate estimate bounds the number of primes missed between the small-prime tests and the sieve on the sparse sets. The aspect ratio, angle and step lengths are unrestricted.

* The many-piece version allows a common imaginary quadratic field and common minimum orders at split primes, under the stated size and integrality hypotheses. [Checks](pin-couplings/check_thin_squares.py) · [Output](pin-couplings/thin-squares-results.txt)
* [Different denominators](pin-couplings/mixed-poles.md) allows both steps and shifts to have different poles with a polylogarithmic cost per piece as specified there. A list depending on the pin bounds the possible cancellations between opposite orders. [Checks](pin-couplings/check_mixed_poles.py) · [Output](pin-couplings/mixed-poles-results.txt)

[Rotation spaces](pinned-604-additive-sets/rotation-spaces.md) applies to arbitrary planar sets with $\rho=n^{-2}\sum_x D_x$ small. Draw distinct $x,y$ uniformly, then take $z$ uniform on the circle at $x$ through $y$, or the next target in circular order. Suppose a single list of $m$ rotations captures $(z-x)/(y-x)$ with fixed positive probability. Write $k=\log(2m)$ and $L=\log(2n)$.

* If $L\ge Ck^2$, all sites with $D_x\le n/10$ and their conjugates, after normalization at two such sites, belong to one number field of degree $D=O(k)$. If $L\ge Ck^3$, the individual logarithmic heights multiplied by $D$ are $O(k(1+\log n/\log(1/\rho))^2)$ for [uniform targets](pinned-604-additive-sets/dilate-height.md) and $O(kL^2)$ for [consecutive targets](pinned-604-additive-sets/consecutive-heights.md). Constants and the threshold on $\rho$ can depend on the success probability.
* [Small sums with a dilate](pinned-604-additive-sets/dilate-height.md) bounds the full Mahler measure by $K^{O(1)}$ if $|A+\lambda A|\le K|A|$ for finite $A\subset\mathbb C$, $\lambda\ne0$ and $\log|A|\ge C\log^3(2K)$. [Dyadic sampling](pinned-604-additive-sets/dyadic-sampler.md) and [the sampling walk](pinned-604-additive-sets/sampling-walk.md) supply a progression in $4A-4A$. They use ideas of Fei and of Hosseini, Kelley and Lovett. The notes also give a total variation estimate in arbitrary finite abelian groups.
* [Sparse comparisons](pinned-604-additive-sets/sparse-tangents.md) gives logarithmic random samples for infinitesimal motions and local stability under $\max D_x\le(1/2-\sigma)n$ for fixed $\sigma>0$. [Different shifts](pinned-604-additive-sets/branching-shifts.md) gives a sharp sum on Gaussian squares allowing bounded losses of digits on most pairs with further restrictions on leading digits.

These are proposed proofs for independent review. A general set with few distances need not be known to have a short rotation list or a sufficiently dense grid cover. **Strong #604 remains open.**

The plane, grid and prescribed-root guides have 116 finite checks in this release.

## Erdős 604 · Recovering the sites from a few pins · 28 December 2026

[Tangents at rich bisectors](pinned-604-additive-sets/tangent-rank.md) gives a proposed restriction for **arbitrary** planar sets. For $n$ distinct sites, let $r_1$ be the dimension of velocity fields preserving all pinned equalities to first order. With an absolute $c>0$,
$$
        \max_x D_x\le cn\quad\Longrightarrow\quad
        \operatorname{trdeg}_{\mathbb Q}\mathbb Q(P)\le r_1\ll\log(2n).
$$
If $\sum_xD_x=o(n^2)$ the bound holds on $(1-o(1))n$ sites. The proof interpolates the normal velocities on a common bisector. Three reflections around a triangle give a radial constraint, and two pins suffice in the case of many repeated sides.

* [Coordinate recovery](pinned-604-additive-sets/coordinate-seeds.md) uses a uniform sample of $O(\log^2 n)$ pin coordinates together with the labeled pinned equalities when $\max_x D_x\le n/4$. With high probability these inputs determine all the sites uniquely, with rational formulas of degree $O(n)$. A realization preserving the distance order and orientations exists in a single number field of degree at most $\exp(O(\log^3 n))$. This last statement allows changing the coordinates. [Private rows](pinned-604-additive-sets/private-rows.md) and [Incident directions](pinned-604-additive-sets/incident-directions.md) give the sampling estimates using polynomials affine along prescribed lines.
* [Ratio samples](pinned-604-additive-sets/ratio-samples.md) applies on the sites with $D_x\le n/10$ when $\rho=n^{-2}\sum_x D_x$ is sufficiently small. With the equalities given, $O(\log n)$ random ratios of squared distances at pins give local uniqueness up to similarity. The current global argument uses $O(\log^3 n/\log(1/\rho))$ ratios.
* [Modal orders](pinned-604-additive-sets/modal-orders.md) proposes the sharp sum $\sum_xD_x\gg n^2/\sqrt{\log(2n)}$ for $n\ge\delta mM^2$ sites on $m$ squares $a_j+g_j[M]^2$ with Gaussian rational parameters and polynomial step heights. At every split prime both orders of $a_j/g_j$ must be nonnegative after a common choice of origin. The orders of $g_j$ have **arbitrary signs and powers**, with unrestricted overlap. The result allows $m\le M^{2-\epsilon}$ or any $m$ with polynomial shift heights. [Leading digits](pinned-604-additive-sets/unit-sieve.md) gives the local estimates, including reconstruction of a pin from two targets.
* [Quotients at two pins](pinned-604-additive-sets/chord-quotients.md) bounds the chance of predicting the ratio of rotations of one chord using a list that can depend on the bisector and a sampled pivot. It also strengthens simultaneous height bounds when the rotations are algebraic.

These are proposed proofs for independent review. The sharp bound for arbitrary planar sets remains open.

The plane, grid and prescribed-root guides have 107 finite checks in this release.

## Erdős 604 · More arbitrary affine grids · 28 December 2026

Let $n\ge\delta mM^2$ sites lie on $m$ affine images of $[M]^2$ and set $\ell_1=\log(2n)$, $\ell_{j+1}=\log(2\ell_j)$. We propose the sharp sum $\sum_x D_x\gg_\delta n^2/\sqrt{\ell_1}$ for **arbitrary shifts and arbitrary invertible real step matrices** whenever
$$
                 \log m\le c_\delta\sqrt{\ell_1\ell_2}/\ell_3^{1/4}.
$$
This includes any fixed power of $\log n$ pieces at large $n$. [Popular powers](pinned-604-additive-sets/popular-powers.md) clears frequent prime powers across the pieces and varies both input sites when estimating denominators. [Kernel averages](pinned-604-additive-sets/kernel-rectangles.md) gives the displayed range by estimating the weight lost to pairs sharing a residual prime. These arguments extend [Affine translates §7](pinned-604-additive-sets/affine-translates.md).

* [Step intervals](pinned-604-additive-sets/step-intervals.md) gives a separate sharp sum for Gaussian steps with arbitrary overlap and powers in the split supports. It assumes polynomial step heights, nonnegative split orders, shifts locally divisible by their steps there and uniform reciprocal tails. It allows $m\le M^{2-\epsilon}$ for rational shifts and arbitrary $m$ with polynomial shift heights.
* [Triples of fractions](pinned-604-additive-sets/fraction-triples.md) applies without a cover. With $N=n^2/\sum_xD_x$ tending to infinity, rational half-angle parameters of height at most $N^{4/3-\epsilon}$ have vanishing probability for uniform sampling on the circle. For the next target the exponent becomes $7/3-\epsilon$. The note also allows changes of angular origin depending on the bisector.

These are proposed proofs for review. The affine cover assumption and arithmetic restrictions are substantive. **Strong #604 remains open.**

The plane, grid and prescribed-root guides have 99 finite checks in this release.

## Erdős 604 · Similar squares with independent scales · 28 December 2026

Let $S=\sum_xD_x$, $K=\mathbb Q(i)$ and $n\ge\delta mM^2$. Suppose the sites are assigned to $m\le M^{2-\epsilon}$ pieces $a_j+b_j[M]^2$ with arbitrary complex shifts and nonzero steps. [Similar squares](pinned-604-additive-sets/similar-squares.md) proposes $S\gg n^2$ whenever a fixed positive fraction of pairs cross distinct $a_j+b_jK$ or have step ratios of height above $M^C$. This removes all relative length restrictions in [Rotated squares](pinned-604-additive-sets/rotated-squares.md). The [local lemma](pinned-604-additive-sets/scale-curves.md) uses a shared cubic curve to discard $O(M\log M)$ indices once per high offset. If $S=o(n^2)$, after one similarity almost all sites lie on pieces with Gaussian rational shifts and polynomial-height Gaussian rational steps.

Three related proposed bounds apply without a cover. Write $N=n^2/S$.

* [Chord lists](pinned-604-additive-sets/chord-lists.md) bounds prediction from the pin and bisector. As $N\to\infty$, Gaussian rational half-angle parameters of height at most $N^{9/7-\epsilon}$ occur with vanishing probability for a uniform second target on the circle. For the next target in circular order the exponent becomes $16/7-\epsilon$.
* [Angle denominators](pinned-604-additive-sets/angle-denominators.md) gives one Gaussian integer box of log side length $n^{o(1)}$ for a positive fraction of the sites if a positive fraction of uniform-circle rotations have a common polynomial denominator.
* [Block matching](pinned-604-additive-sets/block-matching.md) gives a sharp logarithmic bound for coordinate tests on matched pairs of lines. Under the stated principal angle hypothesis, and a sufficiently small linear maximum pin count, the dimension of infinitesimal motions is $O(K_0\log^3(2n))$ for angle ratio bound $K_0$. The second pass requires no angle hypothesis.

**Strong #604 remains open.** The sharp sum bound is still missing even for the resulting Gaussian rational steps with unrestricted split prime support.

The plane, grid and prescribed-root guides have 95 finite checks in this release.

## Erdős 604 · Distance ratios in arbitrary local units · 28 December 2026

Let $\rho=n^{-2}\sum_xD_x$ be sufficiently small and $B=\{x:D_x\le n/10\}$. [Local scales](pinned-604-additive-sets/local-scales.md) allows arbitrary positive $\lambda_x$ at each pin. In particular the measurement $\lambda_x|x-y|^2$ can be a ratio of two squared distances at $x$ with a reference chosen separately at each pin.

* [Agreement](pinned-604-additive-sets/scale-agreement.md) gives probability $O(d\rho)$ that a measurement at a uniform ordered pair has degree at most $d$ over a given field if the normalized squared lengths within $B$ generate an extension of larger degree. The proof counts the exceptional pairs arising from inversions.
* [Heights](pinned-604-additive-sets/local-heights.md) requires just $C\rho n^2$ measurements of algebraic height at most $H\ge2$ for a bound $H^{O(1)}$ on all normalized lengths in squared form. Each output uses at most 9,120 inputs with boundedly many arithmetic operations and square-root choices.
* Given the labeled positive equalities on $B$, [random ratios](pinned-604-additive-sets/scale-agreement.md#7-a-few-random-ratios-generate-the-metric-field) determine the real configuration there up to similarity with high probability. The sample size is $n^{o(1)}$ even if a fixed fraction below one half of the values are changed, for sufficiently small $\rho$ depending on that fraction. This uniqueness proof uses [Random pins](pinned-604-additive-sets/random-pins.md).

These are proposed proofs. They allow a hypothetical failure where almost every ratio has high degree or large height. **Strong #604 remains open.**

The plane, grid and prescribed-root guides have 90 finite checks in this release.

## Erdős 604 · Fields of lengths and rotations · 28 December 2026

Let $\rho=n^{-2}\sum_xD_x$ be sufficiently small and $B=\{x:D_x\le n/10\}$. The following proposed results apply to arbitrary planar sets. Choose a uniform ordered pair $x,y$ of distinct sites from the full set.

* [Length fields](pinned-604-additive-sets/length-fields.md) gives probability $O(d\rho)$ that $\lambda|x-y|^2$ has degree at most $d$ over a fixed base field if the field generated by **all** such squared lengths within $B$ has degree greater than $d$. The positive scale $\lambda$ is arbitrary and fixed. If at least $C\rho n^2$ ordered pairs give algebraic scaled squared lengths of height at most $H\ge2$, those within $B$ all have height $H^{O(1)}$.
* [Angle cells](pinned-604-additive-sets/angle-cells.md) gives probability $O((d\rho)^{4/5})$ for degree at most $d$ of the rotation $(z-x)/(y-x)$ if the field of normalized sites of $B$ and their conjugates has degree greater than $d$. Draw $z$ uniformly from the circle about $x$ through $y$ in the full set. The proof uses a [rich-circle bound in four real dimensions](pinned-604-additive-sets/complex-circles.md). The [sampled rotation theorem](pinned-604-additive-sets/sampled-rotations.md) uses actual angles at a few pins to recover the field under a small maximum pin count.
* Thus on a failure of the sharp sum bound, a fixed positive probability of degree $d=O(\sqrt{\log n})$ in either test forces the corresponding field degree down to $d$ or less. Almost every sample then generates that field.

There are also two recovery results using just pinned equalities and known pin coordinates. For $M=\max_xD_x\le cn$, [Short frames](pinned-604-additive-sets/short-frames.md) recovers each site by boundedly many arithmetic operations from at most 24 members of **any** subset of size at least $C(1+M^2/n)$. [Expanding triangles](pinned-604-additive-sets/expanding-triangles.md) gives optimal logarithmic sample order for full comparison row coverage with failure probability at most $n^{-10}$ on square grids with a sufficiently small fixed fraction of arbitrary deletions.

**Strong #604 remains open.** The field bounds allow most samples to have high degree, and the reconstruction results impose no general height bound.

The six manuscripts are proposed proofs for independent review. The plane, grid and prescribed-root guides have 87 finite checks in this release.

## Erdős 604 · Recovering the plane from random pins · 28 December 2026

Let $L=\log(2n)$ and $U=\sqrt{L\log L}$. If $\max_xD_x\le(1/2-\sigma)n$ for fixed $\sigma>0$, [Random pins](pinned-604-additive-sets/random-pins.md) proposes recovery of the entire labeled configuration from a uniform sample of $\exp(O(U))=n^{o(1)}$ sites and pinned equalities, with probability at least $1-n^{-10}$. There is a polynomial exact-arithmetic decoder and a certificate with at most $5n$ positive equalities, even allowing extra ties in a competing realization. [The smaller-sample argument](pinned-604-additive-sets/random-pins.md#5-a-smaller-sample-for-few-eligible-targets) allows a decreasing $\sigma$ at cost $\sigma^{-1}\exp(O(U))$, capped at $n$.

* [Recursive rank](pinned-604-additive-sets/recursive-rank.md) gives subpolynomial dimension for first-order motions preserving the equalities, and hence for coordinate transcendence degree, under a sufficiently small linear maximum. The [Gaussian selection](pinned-604-additive-sets/gaussian-localization.md) bounds the loss at each reduction. High moments alone also yield $n^{o(1)}$.
* [Effective rank](pinned-604-additive-sets/effective-rank.md) recovers actual sites by lifting the targets to a paraboloid. It yields a model preserving all distance and orientation signs with field degree and log heights at most $\exp(\exp(O(U)))$. The [sampled equations](pinned-604-additive-sets/random-pins.md#2-the-row-covering) can supply almost all comparison rows from their linear span. On the $6\times6$ diagnostic, seven sampled pins suffice in four rounds.
* For a subquadratic pin sum the tests apply on a subset of $(1-o(1))n$ sites. **Strong #604 remains open.** These results still permit sets determined by very few sites, including rigid algebraic configurations.

The four manuscripts are proposed proofs for independent review. The plane, grid and prescribed-root guides have 81 finite checks in this release.

## Erdős 604 · Localized rank and changing grids · 28 December 2026

[Cluster rank](pinned-604-additive-sets/cluster-rank.md) proposes $O(n^{1/4}\log^5(2n))$ for the dimension of the first-order motions preserving pinned equalities, and hence for coordinate transcendence degree, on the sites with $D_x\le c_1 n$ when the total pin count is at most $c_0 n^2$. It uses even moments of a scaled matrix to find many comparisons within a smaller set of targets.

For $n\ge\delta m M^2$ sites covered by $m$ grids with index set $[M]^2$, the shifts below are arbitrary.

* [Affine translates](pinned-604-additive-sets/affine-translates.md) proposes the sharp sum for $m\le M^{1-\epsilon}$ translates of any one affine grid. It also allows different step matrices with common split valuations in an imaginary quadratic field. For $m\le c\log(2n)/\log\log(3n)$ all invertible matrices are allowed. The [rotation estimate](pinned-604-additive-sets/quadratic-rotations.md) saves a power of the field discriminant.
* [Rotated squares](pinned-604-additive-sets/rotated-squares.md) proposes a quadratic sum if a fixed positive fraction of pairs cross affine Gaussian rational spans for $m\le M^{2-\epsilon}$ individually rotated equal squares, also allowing rational squared step lengths of polynomial height. In a subquadratic sequence almost all sites lie on pieces with Gaussian rational step ratios of polynomial height to one reference.
* [Gaussian steps](pinned-604-additive-sets/gaussian-steps.md) proposes the sharp sum for $m\le M^{2-\epsilon}$ and individual Gaussian rational steps of polynomial height with nonnegative split orders supported on a bounded number of distinct primes per step. The exponents can vary within the height bound.

The three guides have 77 finite diagnostics in this release. The proofs depend on earlier proposals. Arbitrary varying grids with many pieces and the unrestricted strong problem remain open.

## Erdős 604, real shifts below the square-root threshold · 28 December 2026

[Real shifts](pinned-604-additive-sets/real-shifts.md) proposes
$$
       \sum_x D_x(P)\gg_{\delta,\epsilon} n^2/\sqrt{\log(2n)}
$$
for $n\ge\delta mM^2$ distinct sites in $m\le M^{2-\epsilon}$ arbitrary translates of the integer square $[M]^2$, up to a common similarity. If a fixed positive fraction of displacements are outside $\mathbb Q(i)$ in these coordinates, the proposed lower bound is quadratic.

[Rational translates](pinned-604-additive-sets/parabola.md) removes the previous height condition using a common square test across parabolas. The [field argument](pinned-604-additive-sets/real-shifts.md#3-identifying-the-field-from-the-length) then deals with real offsets. These proposals use earlier geometry and arithmetic proofs. The [plane](pinned-604-additive-sets/README.md), [grid](pin-couplings/README.md) and [prescribed-root](pin-depth/README.md) guides have 72 finite diagnostics. **Unrestricted strong #604 remains open.** No such cover is known for a general set, and the step lattices here are all the same.

## Erdős 604, arbitrary translates of one square · 28 December 2026

[Translated squares](pinned-604-additive-sets/translated-squares.md) proposes the sharp sum $\sum_xD_x(P)\gg_{\epsilon,\delta}n^2/\sqrt{\log(2n)}$ when $n\ge\delta mM^2$ sites are drawn from $m\le M^{1-\epsilon}$ arbitrary translates of $[M]^2$. The shifts are real and the squares may overlap. For rational shifts of individual height at most $M^A$ after translation, the proof allows $m\le M^{2-\epsilon}$ with constants also depending on $A$.

This uses [All powers](pin-couplings/all-powers.md) without needing a polynomial common denominator for the shifts. The [new checks](pinned-604-additive-sets/check_translated_squares.py) examine how rotations and repeated labels are counted. **The unrestricted planar question remains open**, including models with varying step lattices.

## Erdős 604, arbitrary correlated grids · 28 December 2026

[All powers](pin-couplings/all-powers.md) proposes $\sum_xD_x(P)\gg_{\epsilon,\delta} n^2/\sqrt{\log(2n)}$ for every nonempty Gaussian residue pattern modulo $Q\le m^{1-\epsilon}$ and density at least $\delta$ on the permitted sites of the square of side $m$. This removes the restrictions on prime powers and transitions. [Cell scores](pin-couplings/cell-scores.md) control tests at arbitrary depths. A separate [averaging argument](pin-couplings/all-powers.md#6-when-the-pin-bound-is-truncated) controls arbitrarily many orders of agreement.

The [grid](pin-couplings/README.md), [plane](pinned-604-additive-sets/README.md) and [prescribed-root](pin-depth/README.md) guides have 69 finite checks. The earlier common-modulus restrictions below describe previous stages. Separate denominators of shifts pose a further question. **The unrestricted plane problem is open.**

## Erdős 604, unbounded powers on sparse primes · 28 December 2026

[Sparse powers](pin-couplings/sparse-powers.md) proposes the sharp pin sum for arbitrary correlated residue patterns modulo $Q\le m^{1-\epsilon}$ at fixed positive density on permitted sites in a Gaussian square of side $m$, when $\sum_{p\equiv1\bmod4,\ v_p(Q)>K}p^{-1/40}$ is bounded for some fixed $K$. The exponents in this sum can grow arbitrarily. A [stable inequality](pin-couplings/sparse-powers.md#5-a-stable-inequality-for-the-orders) pays for specifying the exceptional powers. The next question is to remove the summability condition. The unrestricted planar question is open.

## Erdős 604, arbitrary masks at bounded split exponents and a planar rank test · 28 December 2026

* [Moving cosets](pin-couplings/prime-square.md) and [three choices of fixed label](pin-couplings/three-labels.md) propose $\sum_x D_x(P)\gg n^2/\sqrt{\log(2n)}$ on Gaussian squares of side $m$, for **any** nonempty residue pattern modulo $Q\le m^{1-\epsilon}$ with $v_p(Q)\le K$ at primes $p\equiv1\bmod4$. The exponent bound is fixed, and $P$ has fixed positive density on the allowed sites. The proof handles a first digit specified by previous primes with arbitrary lifts. It also handles correlations across both coordinates and all prime powers.
* [Sampled axes](pinned-604-additive-sets/sampled-axes.md) improves the dimension test for arbitrary real planar sets. A counterexample sequence to the strong maximum-pin order would have linearized nullity and coordinate transcendence degree $o(n^{1/3}/\sqrt{\log(2n)})$. It gives the same restriction on a subset of size $(1-o(1))n$ for failure of the sum bound.

These are proposed proofs. The [grid](pin-couplings/README.md), [plane](pinned-604-additive-sets/README.md) and [prescribed-root](pin-depth/README.md) guides have 66 finite diagnostics. **Unrestricted strong #604 remains open.** Two further questions are to remove the bound on split exponents, and to reduce the rank bound below the scale where sampling reflection pairs gives a graph of positive average degree.

## Erdős 604, probabilities at higher split powers · 28 December 2026

[First-digit fibers](pin-couplings/fibers.md) proposes the sharp pin sum on Gaussian squares with arbitrary prime exponents in $Q\le m^{1-\epsilon}$ and positive density on the allowed sites, under either of two [marginal conditions](pin-couplings/README.md) at each history. Both allow very different probabilities on the full residues. At exponent one there are no restrictions. The proof controls changes using a minimum of two regularized scores and a bound on the number of inputs for each output at a singular prime.

All 27 [grid checks](pin-couplings/replay.py) reproduce their saved outputs. A first digit determined by the past with arbitrary lifts at $p^2$ is already outside the new hypotheses. **Unrestricted strong #604 remains open.**

## Erdős 604, dimension of a potential counterexample · 28 December 2026

[Rank from reflected pairs](pinned-604-additive-sets/pin-rank.md) strengthens the [seed site restriction](pinned-604-additive-sets/seed-pins.md) on arbitrary planar sets. With $L=\log(2n)$, failure of the strong maximum-pin estimate would force both the transcendence degree of the coordinates and the nullity of the linearized pinned equalities to be $o(n^{1/3}(\log L)^{2/3}/\sqrt L)$. For failure of the sum estimate the same holds on a subset of size $(1-o(1))n$.

The two cases use a block matrix rank estimate and recovery by sampled reflections sharing an axis. [Exact checks](pinned-604-additive-sets/check_pin_rank.py) · [Output](pinned-604-additive-sets/pin-rank-results.txt). Removing the logarithmic loss in the sampling argument is open, as is unrestricted strong #604.

## Erdős 604, arbitrary residue patterns at squarefree split primes · 28 December 2026

[The proposed grid bound](pin-couplings/drift.md) removes all conditions on conditional probabilities and support sizes when $v_p(Q)\le1$ at every $p\equiv1\bmod4$. For an arbitrary nonempty set of Gaussian residues modulo $Q\le m^{1-\epsilon}$, take $n\ge2$ points with fixed positive density among the allowed sites of the square of side $m$. The proposed lower bound on the sum of pin counts is $\gg n^2/\sqrt{\log(2n)}$. [Scores for a finite law](pin-couplings/scores.md) handle rare observations without losing the exponential comparison used to count rotations. Internal review covered the clipping, interval argument, conditioning and rotation counts. All 26 grid diagnostics reproduced their recorded outputs.

[Cycles at a prescribed root](pin-depth/rotation-quotients.md) proposes an exact variational expression for the leading logarithmic loss in a lattice square when each vertex shares a cycle with the root. Cycles and complete graphs of the same size have the same leading coefficient within the stated density range. The proof also gives the asymptotic of this coefficient for long cycles.

**Unrestricted strong #604 remains open.** For the grid proof the next case is a split prime square with an arbitrary distribution on the two successive digits. In the unrestricted plane, [recovery from seed sites](pinned-604-additive-sets/seed-pins.md) gives a different reduction.

## Erdős 604, unequal widths and recovery from few sites · 28 December 2026

* [Unequal widths](pin-couplings/unequal-widths.md) proposes the sharp pin sum for correlated Gaussian squares under the modulus, density and atom bounds in the [guide](pin-couplings/README.md). There is no longer an imbalance condition between the two marginal support sizes. In particular a fixed projection can be paired with an arbitrary intermediate width after any history.
* [Recovering pins](pinned-604-additive-sets/seed-pins.md) gives a proposed sharp maximum-pin bound on arbitrary planar sets whose coordinates have transcendence degree $\gg(n/\log(2n))^{1/3}$. The same sufficient condition holds for the dimension of the space of infinitesimal motions preserving all pinned equalities to first order. Failing sequences would have a realization preserving distance comparisons in a single real number field per configuration of degree $\exp(o(n^{1/3}))$.
* [Ternary rotations](pin-depth/ternary-rotations.md) proposes two asymptotic terms for the logarithmic loss of a triangle at a prescribed root in a lattice square of $N$ available sites. For growing $T=\log(N/n)\le\log n$ the leading term is $\tfrac12\log(9/5) T/\log T$.

Internal reviews covered the rotation counts with two input labels, the scalar inequalities, reconstruction and sign sampling, and the ternary allocation estimate. The three guides have 58 reproducible finite diagnostics. **Unrestricted strong #604 remains open.** Next questions include nonuniform conditional probabilities in a single split coordinate and reducing the number of input sites or the degree of the algebraic realization.

## Erdős 604, intermediate widths chosen after any history · 28 December 2026

[Intermediate widths](pin-couplings/intermediate.md) gives a proposed sharp pin sum on correlated Gaussian squares with $Q\le m^{1-\epsilon}$ and fixed positive density among the allowed sites. Subject to the [marginal bounds](pin-couplings/README.md), each split prime power may use very different widths on different histories. For example, at a squarefree split prime the two widths can be $p$ and $\lceil(\log\log(3p))^2\rceil$, or both can be one on another history.

The proof averages over the pin using the geometric mean of endpoint laws. Kneser's addition theorem supplies a uniform saving even for small changes of width. Internal review covered this estimate, the weighted sum over singular primes, higher powers and the extension allowing discarded symbols. All 23 grid diagnostics matched their recorded outputs. **Unrestricted strong #604 remains open.** The next case is a bounded projection paired with a freely varying intermediate projection.

## Erdős 604, arbitrary point symbols and three collinear pins · 28 December 2026

* [Free point symbols](pin-couplings/free-points.md) proposes the sharp pin sum at fixed positive density in a Gaussian square restricted by $Q\le m^{1-\epsilon}$. At each split prime power $p^k$ a history can designate each coordinate separately as having bounded support or maximum atom at most $Cp^{1/100-k}$. No separation or first-digit hypothesis is assumed. The proof uses extra digits of two fixed inputs and a spacing bound. [First digits](pin-couplings/unbalanced-axes.md) gives a different argument for separated point symbols.
* For arbitrary planar sets, [three pins](pinned-604-additive-sets/unit-angles.md) constrains any failure of the sharp estimate. A typical triple sampled on a consecutive chord shares more than any fixed multiple of $\log n$ consecutive chords with high probability. Their rotations generate a group whose rank exceeds the transcendence degree of its field by $\gg\log\log(3n)$.
* [Mixed branches](pin-depth/mixed-branches.md) proposes a matching formula for the leading logarithmic loss at a prescribed root for every fixed connected graph on subsets of an $N$-site square when $1\le\log(N/n)=o(W\log W)$, $W=\log\log N$. For trees the sizes of the branches at the root suffice.

Internal review covered the lift and spacing estimates, the exceptional scales, the unit equation, the crossing count and the conditional Fourier estimate. All 54 finite checks in the three guides reproduced their saved output. These are proof candidates. **Unrestricted strong #604 remains open.** The next questions are how to treat intermediate marginal widths that depend on past symbols and how the common chords at different triples constrain one another.

## Erdős 604, a common lattice and moving lines · 28 December 2026

* On a fixed positive density in $m\le M^{1-\epsilon}$ affine images of an $M$ by $M$ grid, a pin sum $o(n^2/\sqrt{\log(2n)})$ would force one quadratic lattice on grids covering $(1-o(1))n$ sites. After normalization its [common denominator](pinned-604-additive-sets/owned-grids.md) is at most $(2m)^{O(m)}$ and the cleared square has side at most $M(2m)^{O(m)}$. See the [guide](pinned-604-additive-sets/README.md) for the step, translation, incidence and conic estimates.
* For arbitrary planar sets, [rotations on pinned circles](pinned-604-additive-sets/effective-lines.md) give a necessary condition. If the sharp maximum pin bound fails, any set of rotations capturing a fixed positive probability supplies rational expressions of controlled complexity for every normalized point.
* [Moving axes](pin-couplings/moving-axes.md) extends the proposed sharp estimate for correlated Gaussian squares to history-dependent translated coordinate lines, with active marginal, first-digit and point separation hypotheses. [Longer paths](pin-depth/longer-paths.md) gives the proposed coefficient of logarithmic loss for every fixed tree rooted at a leaf at intermediate lattice densities.

Internal review covered the affine interpolation, sieve projections, divisor averages, simultaneous determinants and asymmetric line estimate. All 50 finite checks across the three linked guides reproduced their recorded results. These are proposals awaiting independent review. **Unrestricted strong #604 remains open.** The next issues are controlling point symbols differing on just one split side and exploiting the subgrids inside a possibly sparse quadratic square.

## Erdős 604, adaptive grids and translations · 28 December 2026

* [Adaptive axes](pin-couplings/adaptive-axes.md) allows every earlier split symbol to influence later choices among points and coordinate lines through a common origin. [Split selectors](pin-couplings/split-selectors.md) handles arbitrary initial split residues that determine later widths, subject to a bound on order changes. Both give proposed sharp pin sums on the restricted Gaussian squares of the [grid guide](pin-couplings/README.md).
* [Affine grids](pinned-604-additive-sets/cross-grids.md) gives a necessary condition for a subquadratic pin sum on $m\le n^{1/3-\epsilon}$ grids with $n^{1+o(1)}$ available sites. Grids carrying all but $o(n)$ points must have a common rational span of step vectors, a scalar multiple of an imaginary quadratic field. For [translates](pinned-604-additive-sets/shift-incidences.md) of one lattice, the count also depends on how often the same shift occurs modulo that span.
* [Quantiles at a prescribed pin](pin-depth/radial-quantiles.md) gives estimates within constant factors at every position of an $N$-site square when $1\le T=\log(N/n)\le C\log\log N$ or the density is fixed strictly between zero and one. For a [two-edge path rooted at an endpoint](pin-depth/radial-quantiles.md#paths-of-two-edges), the leading coefficient of the worst logarithmic loss reaches $3/2$ at $T/\log\log N=2\log 2-1$ and then stays there within the stated range.

These are proposed arguments with reproducible finite checks. Internal review covered the two choices of input at a rotation, selector lifts, incidence multiplicities, uniform conic bounds and the quantile estimates. They have no formal certification or external review. Unrestricted strong #604 remains open. Two further questions are how to handle freely moving line origins on adaptive paths and how to control large families of translations that differ by rational vectors.

## Erdős 604, opposite directions and exceptional pins · 28 December 2026

[Variable widths](pin-couplings/widths.md) gives a proposed sharp pin sum for Gaussian squares with $Q\le m^{1-\epsilon}$ and fixed positive density among the allowed sites. At squarefree split primes the initial nonsplit residue may specify any number of choices. Their contents may depend on the whole history. This resolves the point with opposite line directions in that setting. [Higher powers](pin-couplings/deep-widths.md) and [an adaptive axis argument](pin-couplings/axis-switches.md) give extensions under different hypotheses.

[Three reflections](pinned-604-additive-sets/chord-triangles.md) gives a geometric restriction on arbitrary planar counterexamples. The bisector tests can ignore any direction set $T$ with $|T\bar T T|=o(n)$. A decomposition into $O(\log n)$ pieces of polylogarithmic doubling would force one set containing almost all the points to have polylogarithmic doubling, under the size assumptions in §1.

[Critical density](pin-depth/critical-pins.md) estimates the number of exceptional pins at the previously open threshold in dense lattice squares. At that threshold $n^{1-o(1)}$ pins are possible, yet the count is smaller than $n$ divided by any fixed power of $\log n$. The worst prescribed-root loss for graphs has a proposed third term.

The linked notes and scripts cover the arguments, limitations and checks. Internal review included the rotation spacing, normalization for unequal branch sizes, projected estimates at high powers, adaptive covers, reflection counting and the transition at fixed grid density. External review is pending. Unrestricted strong #604 remains open. The next grid question is how to sum over directions when the widths themselves can depend on earlier split symbols. The geometric question is whether the repeated singleton configurations in the three-reflection test can persist across scales.

## Erdős 604 and graphs with a prescribed root · 28 December 2026

* [Two edges starting at a prescribed root](pin-depth/rooted-path.md) gives a proposed resolution of the remaining case for the logarithmic loss on sparse lattice squares. For a graph with a bridge, the larger loss occurs precisely when a leaf is adjacent to the root in the regimes where the two orders differ. See the [three cases](pin-depth/rooted-path.md#1-result).
* [Exceptional pins](pin-depth/exceptional-pins.md) estimates how many pins can fall below a given radius threshold for dense targets. On square grids it gives matching examples and the first two terms of the proposed worst prescribed-root loss at fixed density.
* [Conditional projections](pin-couplings/paths.md) and [endpoint weights](pin-couplings/endpoint-weights.md) extend the proposed sharp pin sum on correlated grids, including switches from a single symbol to a full plane. [One wide transition](pin-couplings/rare.md) gives a sharp comparison with earlier tests.

The two guides cover [rooted graphs](pin-depth/README.md) and [grid restrictions](pin-couplings/README.md). These are proposed proofs pending external review. Strong #604 for arbitrary planar points remains open.

Internal checks covered the two orientations at a changed prime, the admissible-path restriction, the exceptional-pin probability comparison, and the chord Fourier estimate. The local diagnostics include 4,500 projected or joint bounds on lifts and an exact comparison of over four million off-diagonal collisions with the character formula. These checks do not certify the asymptotics. The newer work above addresses opposite line directions and the critical density threshold. Leading constants for a prescribed two-edge path at intermediate density remain open.

## Two orientations for three bridges · 27 December 2026

[Proof and dependencies](mixed-arms.md) · [Checks](check_mixed_arms.py) · [Output](mixed-arms-results.txt)

Choosing separate weights for one arm and the other two raises the proposed sufficient radial exponent from below $3$ to below $55/18$. A positive semidefinite matrix transformation handles different attachment vertices. As in the preceding incidence argument, the structural conclusion for a putative counterexample is polylogarithmic doubling on a positive fraction. The sharp graph conclusion uses either of the two arithmetic hypotheses and the cited unverified inputs.

## Erdős 604, repeated chords and cycle records · 28 December 2026

The target is a point seeing $\gg n/\sqrt{\log(2n)}$ positive distances. **The unrestricted question remains open.** These AI-assisted proof candidates narrow the possible obstructions. They await external review.

* [Dependent grid restrictions](pin-couplings/support.md) give the sharp pinned sum for a fixed positive fraction of the allowed sites. At each split prime, multiply the largest conditional probability by the largest number of possible next residues. A bound $Cp^{1/100000}$ on this product suffices. There is no marginal condition or restriction on the first joint nonsplit level. [Proof with comparable probabilities](pin-couplings/marginals.md) · [Example separating earlier tests](pin-couplings/selector.md).
* [Consecutive chords](pinned-604-additive-sets/arcs.md) give a geometric obstruction. On a failing sequence almost every consecutive ordered pair on a pinned circle would recur consecutively at far more than $\log n$ pins. The proof also gives a logarithmic gain in a two-pin counting test.
* [Rationally shifted rows](pinned-604-additive-sets/row-denominators.md) permit unbounded numbers of denominator primes under two summability hypotheses. A positive fraction of pairs across rows with irrational squared height gaps gives a linear average pin count.
* [Cycle records](pinned-604-additive-sets/cycles.md) separate congruent and noncongruent comparisons under a bound on points per line or conic. The applications to graphs with bridges in §§4–6 are conditional on the cited inputs. They include a sharper sufficient pin exponent for five or more bridges.

The [grid guide](pin-couplings/README.md) and [geometry guide](pinned-604-additive-sets/README.md) include the sources and replay commands. The [path argument](pin-couplings/paths.md) above addresses rare large branches. The next question is how to handle simultaneous variation in size and direction, as in [the opposite-line example](pin-couplings/endpoint-weights.md#opposite-directions).

## Restricted line intersections and three bridges · 27 December 2026

[Incidence argument and application](cross-arms.md) · [Checks](check_cross_arms.py) · [Output](cross-arms-results.txt)

The proposed incidence estimate imposes multiplicity caps only at the intersection and spanning plane of each counted pair, with a separate regulus bound. It keeps the lines involved in discarded pairs. Under the stated graph inputs, a three-bridge counterexample with radial second moment $O(n^2 L^{3-\epsilon})$, $L=\log(2n)$, on a positive fraction would force a positive fraction with polylogarithmic doubling. Under either additional arithmetic assumption and its dependencies this gives the sharp three-bridge bound. These are conditional implications.

## Conditional densities and a larger range of prime restrictions · 27 December 2026

[Proof](density-sections.md) · [Checks](check_density_sections.py) · [Output](density-sections-results.txt)

For the Gaussian square with modulus $Q\le m^{1-\epsilon}$ we propose the sharp pinned estimate on every fixed positive fraction of the permitted sites, under an arbitrary joint residue restriction in each independent block. A sufficiently small tail of $\sum p^{-1/3}$ over split primes per block suffices. In particular each block can have $O(R^\gamma)$ split primes up to $R$ for any fixed $\gamma<1/3$. This improves the earlier $1/6$ threshold per block and $1/4$ threshold for a single joint mask. The proof uses stability in one local field, conditional ranks and a common random shift. The arbitrary planar problem remains open in this work.

## Prescribed roots, lattice endpoints and dependent restrictions · 27 December 2026

[Prescribed roots](pin-depth/prescribed-root.md) and [typical pairs](pin-depth/typical-pairs.md) give proposed matching orders of logarithmic loss for several graph families on subsets of a lattice square. Moving the prescribed vertex on a triangle with a leaf can change that order. The proof separates a prescribed pin from the favorable pin sought in #604.

[Unequal endpoints](pin-depth/unequal-endpoints.md) sharpens the two-pair lattice estimate to $O(m\log(2m))$ with a matching example. [Block entropy](pin-depth/block-entropy.md) gives a growing gain per bridge on the squares in §7, even with every proper local digit projection uniform. [Projection sizes](pin-depth/profile-cover.md) removes the two extra alternatives A and B from the earlier transition-law test.

The [notes and reproducible checks](pin-depth/README.md) also cover joint entropy, occasional leading-digit predictions and conditional translation tests for graphs with three bridges. Unrestricted strong #604 and the universal graph law remain open in this project.

## Unions of small-doubling sets · 27 December 2026

[Proof and consequences](block-pins.md) · [Checks](check_block_pins.py) · [Output](block-pins-results.txt)

For a partition of a planar set into $m$ parts of size at least $n/H$ and difference doubling at most $H\ge\max(2,\log(2n))$, we propose an elementary dichotomy. Either the sum of pinned distance counts is $\gg n^2/m$ or some half-sized or larger subset has difference set of size at most $nH^{5500}$. The proof counts repeated pins on bisectors. The subsequent graph applications, including a radial exponent below $7/3$ in two arithmetic settings for three bridges, depend on additional unverified inputs.

## Counting simultaneous rotations · 27 December 2026

The [angular argument](angular.md) raises the sufficient growth exponent for a single arbitrary joint condition from below $1/6$ to **below $1/4$**. It suffices that the modulus of this condition have at most $C R^\gamma$ distinct split prime divisors up to each $R$, for fixed $\gamma<1/4$. All prime powers are allowed. Additional independent regular blocks can use the other primes. The proof counts intersections on one segment and uses angular separation to sum over the smallest of three factors. [Exact diagnostics](check_angular.py) · [Output](angular-results.txt).

This is a proposed proof for the specified grids. Unrestricted strong #604 and the universal graph formula remain open in this project.

## Arbitrary prime powers and growing blocks · 27 December 2026

[Main proof and scope](growing-blocks.md) · [Section sizes](three-sections.md) · [Independent counting argument for fixed block size](two-powers.md) · [One unrestricted power](one-power.md) · [Replay finite checks](replay-residue-checks.py)

In a Gaussian square with $Q\le m^{1-\epsilon}$, impose an arbitrary joint residue condition within each block of prime powers. The proposed direct proof gives $\sum_x D_x(P)\gg n^2/\sqrt{\log(2n)}$ on every fixed positive fraction of the allowed sites. It covers any bounded number of split primes per block, **all exponents** and any number of inert primes. The number of split primes can also grow, for example when each block contains $O(R^\gamma)$ of them up to every $R$ for a fixed $\gamma<1/6$. See the main proof for the precise tail condition.

The [half-active family](half-active.md) satisfies the growing-block hypothesis and has vanishing normalized additive energy. Even allowing a change of modulus, a product of comparable size capturing a positive fraction on the same grid must keep all but boundedly many original primes together. Section 4 gives a sharp leading constant for the logarithm of the number of products needed for partial covers when both the permitted block size and the ratio of total primes to block size grow.

The hinge and tree bounds follow directly. For graphs with cycles the assembly step also uses the proposed rooted bridgeless result. These proofs are for independent review. The unrestricted strong pinned problem and graph formula remain open here.

## Dependent residue choices, sparse grids and three bridges · 27 December 2026

[Proof guide and nine replay checks](pin-couplings/README.md) · [Unequal conditional probabilities](pin-couplings/balanced.md) · [Aggregate order errors](pin-couplings/concentration.md) · [Rich motions and graphs](pin-couplings/rich-motions.md)

We propose the sharp pinned sum for a class of Gaussian grids allowing unequal branching along a single chain of prime powers. The direct proof avoids the two recent distance preprints. On sparse rectangles, a separate argument forces strong concentration of the local orders in any counterexample, with a weighted bound on the total error outside an exceptional prime list. The three-bridge applications use additional conditional inputs. Neither unrestricted conjecture is claimed here.

## Coupled prime restrictions and larger displacement lists · 27 December 2026

Write $L=\log(2n)$. **The unrestricted strong pinned problem and the unrestricted graph formula remain open here.** These are proposed proofs for review.

* [Arbitrary paired primes](all-paired.md) gives the sharp pinned sum $\gg n^2/\sqrt L$ on dense subsets of a Gaussian square restricted by independent blocks of one or two prime factors of $Q\le m^{1-\epsilon}$. The two primes in a pair have exponent one, with arbitrary joint allowed residues and no size comparison. [One split prime with inert powers](split-inert-full.md) and [widely separated blocks](hinge-transfer/star/separated-blocks.md) give further direct cases.
* [Larger sieve](low-patterns.md) and [ordered summation](log-patterns.md) allow dependence across **all** primes with local row and column bounds. The latter allows a row times column size up to $Cp/(\log\log(3p))^{1+\rho}$ at the relevant split coordinates. The Gaussian proofs in these first two bullets need neither a general pinned theorem nor ordinary-distance compression.
* [Balanced projections](hinge-transfer/star/balanced-masks.md) gives a conditional route to the sharp scale under the second-moment hypothesis of [correlated residues](pin-scales/correlated.md), with no energy restriction. [An alternative test](hinge-transfer/star/rational-residues.md) allows some strongly unbalanced projections. [Larger displacement lists](hinge-transfer/star/reduction.md) raises the sufficient exponent from $B<1/2$ to $B<3/2$ for three branching bridges when $O(nL^B)$ vectors cover almost all differences with a fixed log saving. These proofs use the Price and Zou inputs detailed in the notes.
* [Full-rank projections](full-rank-pins.md) gives an elementary linear bound at **every pin** in certain sparse progressions. It also gives the full graph power with a prescribed root in that regime.

Run [replay-residue-checks.py](replay-residue-checks.py) with Python 3.10 or later to compare seven finite diagnostics with the committed outputs. Finite checks cannot establish the asymptotic arguments.

## Repeated vectors, sparse grids and arbitrary translates · 27 December 2026

[Main results](hinge-transfer/star/popular-vectors.md) · [Grid runs](hinge-transfer/star/grid-runs.md) · [One-sided residue test](hinge-transfer/star/cluster-lemma.md) · [Translate reduction](hinge-transfer/star/translated.md) · [Proof guide and checks](hinge-transfer/star/README.md)

For $L=\log(2n)$ and fixed $0<\epsilon<1/2$, suppose $O(nL^{1/2-\epsilon})$ displacement vectors cover all but $O(n^2 L^{-\epsilon})$ ordered pairs. We propose the sharp lower bound for every fixed connected graph, with no coordinate restriction. For pins the proposed loss beyond the sharp scale is at most a fixed power of $\log\log(3n)$ under the same condition. On suitably sparse square grids we obtain the sharp pinned scale under a separate condition on prime residues, including a geometric criterion using horizontal and vertical intervals. These are conditional results using the unverified inputs named in the notes. The unrestricted pinned and graph questions remain open here.

## New pinned results on structured sets · 27 December 2026

[Proof guide and reproducible checks](pin-scales/README.md) · [One bounded-doubling factor](pin-scales/horizontal-doubling.md) · [Congruence restrictions](pin-scales/crt-pins.md) · [Geometric estimates](pin-scales/perpendicular.md) · [Graph consequences](pin-scales/graphs.md)

The new drafts reach the sharp pinned scale for dense subsets of oblique products with one bounded-doubling factor and for grids with independent restrictions at the prime powers of a modulus. The perpendicular-direction argument gives linear counts at every grid pin in specified sparse regimes. The unrestricted pinned conjecture and the universal bridge formula remain unresolved here.

## Curves, pinned distances and all bridge trees · 27 December 2026

[Quantitative doubling follow-up](hinge-transfer/star/finite-degree.md) · [Box iteration](hinge-transfer/star/log-doubling.md). For subsets of fixed-rank progressions with polynomial coefficient ranges, we propose a bound losing only a power of $1+\log(|P-P|/n)$ beyond the conjectured pinned order. This conditional result allows the doubling ratio to grow.

[Proof guide and checks](hinge-transfer/star/README.md) · [Arbitrary bounded-degree curves](hinge-transfer/star/algebraic-carriers.md) · [Line and circle cases](hinge-transfer/star/carriers.md) · [All bridge trees](hinge-transfer/star/all-trees.md) · [Inverse theorem for pins](hinge-transfer/star/pin-inverse.md)

We propose the sharp pinned order for a positive fraction covered by $O(n^{2/9}\log^{7/18}(2n))$ algebraic curves of bounded degree. Separately, the conditional graph argument now allows every fixed connected graph when a positive fraction has any fixed logarithmic saving in its number of distances, even when a fraction $O(1/\log^\gamma(2n))$ of the pairs are exceptional for fixed $\gamma>0$. It uses the candidate arguments of Price and Zou. The sufficient exponent for a positive fraction of high pins in the three-arm star problem extends to every $r<5/6$. Both unrestricted problems remain open in this work.

## Products, sparse grids and algebraic curves · 27 December 2026

[Proof guide and seven diagnostics](pin-fibers/README.md) · [49-page manuscript](pin-fibers/products-and-sparse-grids.pdf) · [Endpoint](pin-fibers/endpoint.md) · [Sparse iteration](pin-fibers/sparse-iteration.md) · [Curve supplement](pin-fibers/curve-pins.md) · [Four leaves](pin-fibers/four-leaves.md)

We propose the sharp pinned order for positive-density subsets of a fixed-rank real progression times arbitrary levels, under the size and shortest-side conditions in the guide. The curve supplement gives a linear exterior-pin bound in specified arithmetic settings and a separate gain for sparse rectangles using two simultaneous rotations. The four-leaf box estimate is conditional and retains a loss when the box parameter grows. Both unrestricted questions remain open in this work.

## Exterior pins, oblique rows and branching graphs · 27 December 2026

[Scope and checks](branching-and-pins/README.md) · [42-page draft](branching-and-pins/rows-and-branches.pdf) · [Exterior pins](branching-and-pins/few-progressions.md) · [Oblique rows](branching-and-pins/oblique.md) · [Rational shifts](branching-and-pins/rows-powers.md) · [Paths and subdivided stars in boxes](branching-and-pins/spider.md)

The new pinned arguments allow arbitrary angles between the two directions of a thick row set, or independent rational shifts with boundedly many distinct denominator primes. A separate argument bounds the number of exceptional pins in the entire plane for a union of few progressions. The conditional graph argument obtains the sharp bridge exponent for any fixed number of bridges with at most three leaves after contraction, starting in a slowly growing arithmetic box. The [parallel entry argument](hinge-transfer/star/entry.md) gives sufficient conditions for reaching that box. Both unrestricted questions remain open in these drafts.

## Three-arm stars and subdivided stars · 27 December 2026

[New sufficient conditions](hinge-transfer/star/README.md) · [Entry into the first box](hinge-transfer/star/entry.md) · [Parallel proof inside a box](branching-and-pins/spider.md) · [Incidence bound](hinge-transfer/star/orientation.md) · [Checks](hinge-transfer/star/results.txt)

The three-arm star is proposed to have $\gg n^3/\log(2n)^{3/2}$ records if a fixed positive fraction of the points each see $\gg n/\log(2n)^r$ radii for fixed $r<\log 2$. A separate sufficient condition for paths and subdivided three-arm stars of bridges is that some fixed positive fraction of the points determine $O(n/\log(2n)^d)$ distinct distances for fixed $d>1-\log 2$. These arguments rely on the specified intermediate results of Price v1 and the repository drafts. The arbitrary-set star problem and sharp pinned problem remain unresolved here.

## Path of four or more bridges · 27 December 2026

[Longer paths and the two parameter scales](hinge-transfer/next/longer.md) · [Finite checks](hinge-transfer/next/check_longer.py)

For a path of $k\ge4$ bridges, the follow-up proposes the denominator exponent $2(k-1)/3+\epsilon$ for every fixed $\epsilon>0$ on arbitrary planar sets. It combines the repeated-component proof below with a revised compression argument and grouped comparisons. For four bridges this gives every fixed exponent above $2$. The exact exponent $2$ remains open here. The same intermediate dependencies on Price v1 apply. For three bridges see the separate conditional endpoint argument below.

## Two bridges, longer chains and pinned distances on rows · 27 December 2026

[Results, assumptions and checks](separated-bridges/README.md) · [36-page manuscript](separated-bridges/bridges.pdf) · [Two bridges](separated-bridges/two-bridges.md) · [Longer paths](separated-bridges/long-path.md) · [Pinned rows](separated-bridges/rows-real.md)

The conditional hinge argument now extends to any fixed connected graph with exactly two bridges, including attachments at different vertices. The proposed sharp lower bound is $\Omega_G(n^{v-1}/\log(2n))$. When the contracted tree is a path of $k\ge3$ bridges, a separate conditional argument gives logarithmic exponent $(4k-3)/5$, leaving a gap to $k/2$. An independent row argument allows arbitrary real heights with horizontally dense integer coordinates and polynomial total horizontal span. These drafts leave the unrestricted strong pinned problem and the full graph law open.

## Three bridges in series · 27 December 2026

[Conditional argument and checks](hinge-transfer/next/README.md) · [Three-edge path](hinge-transfer/next/pathmarks.md) · [Intervening blocks](hinge-transfer/next/three.md) · [Further inverse consequences](hinge-transfer/next/inverse.md)

For any fixed connected graph whose bridgeless components form a path joined by three bridges, the proposed lower bound on arbitrary planar sets is $n^{v-1}/\log(2n)^{3/2}$ up to a graph-dependent factor. The proof also gives a second route to the [parallel two-bridge result](separated-bridges/two-bridges.md). Both rows are conditional on intermediate estimates from Price v1 and their adaptations. The three-arm star and the general pinned problem remain outside this argument.

## A proposed sharp bound for hinges · 27 December 2026

[Proof map and status](hinge-transfer/README.md) · [Direct incidence theorem](hinge-transfer/hinges.pdf) · [Conditional iteration](hinge-transfer/iteration.md) · [Pins anywhere in the plane](hinge-transfer/exterior.md) · [Checks](hinge-transfer/verification.md)

The new conditional argument gives $\Omega(n^2/\log(2n))$ ordered pairs of lengths on injective hinges for arbitrary planar sets. It also predicts a positive-density subset of bounded additive doubling whenever the hinge count has this order. It depends on intermediate arguments in Price v1 and their proposed adaptations. The unrestricted strong pinned question and the full graph formula remain open here. The separate incidence theorem and external-pin draft do not require this iteration.

## Strong pinned distances under bounded doubling · 27 December 2026

[Results and verification](pinned-604-additive-sets/README.md) · [Manuscript](pinned-604-additive-sets/pinned.pdf) · [Paths of bridges](pinned-604-additive-sets/paths.md) · [Bisector criterion](pinned-604-additive-sets/bisectors.md)

The proposed pinned lower bound is $\sum_x D_x(P)\gg_K n^2/\sqrt{\log(2n)}$ whenever $|P+P|\le K n$, uniformly over generators. The graph transfer covers all fixed connected graphs on this class and on sets of positive normalized additive energy. Separate estimates give the sharp lower bound for two bridges under a condition on the number of equal-length segment pairs. These are internal research drafts. Strong #604 and the graph law on unrestricted sets with bridges remain open here.

## Chains, dense drawings and arithmetic progressions · 27 December 2026

[Results and scope](beyond-bridgeless/README.md) · [Equal-distance matrix](beyond-bridgeless/operator.pdf) · [Dense families](beyond-bridgeless/dense.pdf) · [Pinned progression theorem](beyond-bridgeless/boxes.pdf) · [Checks](beyond-bridgeless/verification.md)

The proposed sharp bound for the collision count of every fixed path gives $\Omega_k((n/\log n)^k)$ distinct lists on arbitrary planar sets. For hinges the lower bound is $\Omega(n^2/\log^2 n)$, leaving a factor of $\log n$ to the grid. The three new drafts also cover positive-density families of bridgeless drawings and give the full bridge exponent for all fixed graphs on dense subsets of fixed progressions. Internal review only.

## Arbitrary planar sets · 27 December 2026

[Proposed theorem and scope](arbitrary-plane/README.md) · [Paper](arbitrary-plane/paper.pdf) · [Proof source](arbitrary-plane/paper.tex) · [Verification record](arbitrary-plane/verification.md)

The new draft proposes a sharp criterion for a universal lower bound of $\Omega_G(n^{v-1})$ on arbitrary planar point sets. A connected simple graph has that guarantee exactly when it has no bridge. The lower bound allows injective assignments and almost every pin. The proof uses the weak pinned distance theorem. The sharp logarithmic loss for arbitrary graphs with multiple bridges remains open here. Internal mathematical review only.

## The original bridge counterexample

**Status:** two independent internal mathematical/source audits. Literal Conjecture 6.6 (arXiv:2505.06590) is false even for two triangles joined by one edge. Every bridge causes a square-root logarithmic loss on planar grids; precise matching loss for rigid or singleton bridge components. The later planar paper treats the order of growth in Conjecture 6.5 and distinguishes its literal constant. Classical Landau–Ramanujan and source rigid-graph Corollary 1.8 credited. Priority provisional; no external review.

[Proof](Proof.md) · [Audit A](Audit-A.md) · [Audit B](Audit-B.md) · [Source](https://arxiv.org/abs/2505.06590)

## Exact classification for every fixed graph on square grids

[Full theorem and pinned path energy proof](Every-Fixed-Graph-Exact-Square-Grid-Law.md): the exponent is exactly \(n^{v-1}(\log n)^{-b/2}\) for any connected fixed graph with b bridges, no rigidity constraint. [Independent cold audit](Every-Graph-Audit-A.md) · [Completely independent alternative proof](Every-Graph-Independent-Alternative-Proof.md). Possible related WRS-P008275 and P008271 titles noted; full texts unavailable, priority provisional. See the new arbitrary-plane draft above for the proposed general lower bound.

[Three-page illustrated square-grid review paper](grid-review-note.pdf) · [LaTeX source](grid-review-note.tex). [Actual Lean finite pinned displacement theorem](Formal-PinnedDisplacement/) covers the integer arithmetic and exact dyadic sum; the asymptotic graph proof stays prose.

## All fixed full-rank planar lattices

[Exact rational Gram/nonarithmetic dichotomy](Every-Fixed-Lattice-Gram-Dichotomy.md). Rational Gram up to scalar gives the same exact bridge-logarithm loss; nonarithmetic Gram gives no loss, even for every finite subset (known Kühnlein four-representation criterion; spanning-tree consequence). Fixed bounded shapes with nonempty interior included. Bernays prior credited. [Audit A](Lattice-Audit-A.md) · [Audit B](Lattice-Audit-B.md).
