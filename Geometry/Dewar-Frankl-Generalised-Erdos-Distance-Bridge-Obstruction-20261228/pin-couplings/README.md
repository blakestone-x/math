# Pinned distances on correlated grids, sparse rectangles and graphs

**27 December 2026 · AI-assisted proof candidates for independent review**

[Geometry project](../README.md) · [Earlier grid arguments](../pin-scales/README.md) · [Other approaches to bridge trees](../hinge-transfer/star/README.md)

Write $D_x(P)$ for the number of distinct positive distances from a point $x$ into an $n$-point set $P$ and $L=\log(2n)$. The target in these notes is
$$
                       \sum_{x\in P}D_x(P)\gg n^2/\sqrt L.
$$
This would imply the strong maximum-pin bound by averaging. For a fixed connected simple graph with $v$ vertices and $k$ bridges the target is $\gg_G n^{v-1}/L^{k/2}$ labeled length records on injective drawings. **Both unrestricted problems remain open in this work.**

## Beyond a square root in the log density loss · 28 December 2026

For $n\ge2$ arbitrary sites of a planar arithmetic rectangle of volume $N$, put $L=\log(2N)$. [Slower revelation](slower-revelation.md) proposes that for an absolute $c>0$ and sufficiently large $N$,
$$
    \log(N/n)\le c\sqrt{\frac{L\log L}{\log\log L}}
      \quad\Longrightarrow\quad
              \sum_{x\in P}D_x(P)\gg n^2/\sqrt{\log(2n)} .
$$
The steps may be any two independent vectors. [Requested digits](requested-lifts.md) reaches log density loss $c_0\sqrt L$ by revealing extra digits according to the probability of agreement at each prime. To go further we reveal them more slowly at the larger primes and center one prime-power agreement at a time inside the sieve moment.

[Rational actions](../pinned-604-additive-sets/rational-actions.md) proposes a linear average distance count if an embedding acts on the sites with $D_x\le n/10$ by a fixed rational function of degree at least two over the algebraic numbers. It also bounds the number of sites expressible using groups of small rank. [Chords on a hypersurface](../pinned-604-additive-sets/hypersurface-chords.md) uses a second realization preserving the pinned equalities. Under its hypotheses, a fixed-degree equation on a positive fraction of paired sites forces short chords on bisectors containing $\gg\rho^{-3}$ sites, where $\rho=n^{-2}\sum_xD_x$. The comparisons have bounded separation in the circular order.

These are proposed proofs for independent review. **The sharp unrestricted bound in #604 remains open.**

## Sparser arithmetic rectangles and periodic patterns · 28 December 2026

[The cube root range](cube-root.md) proposes the sharp sum $\sum_{x\in P}D_x(P)\gg_{A,\gamma} n^2/\sqrt{\log(2n)}$ in any planar arithmetic rectangle of volume $N$ with arbitrary independent steps. For $n\ge2$ sites and $L=\log(2N)$ the proposed density condition is
$$
                n/N\ge\exp\!\left(-A\big(L(\log L)^\gamma\big)^{1/3}\right)
                        \qquad (A>0,\ 0\le\gamma<2).
$$
The [sieve](spread-sieve.md) groups targets by their two index residues at exceptional primes. [Longer lifts](long-lifts.md) chooses digit depths by observing how frequently two sites agree. To reach the cube root range, the proof refines larger primes less often and bounds the test weights on small sets of labels.

[Periodic patterns](mask-lifts.md) treats any nonempty residue pattern of period $Q\le m^{1-\epsilon}$ in $[m]^2$ for fixed $\epsilon>0$. The same conclusion is proposed at density $\exp(-A(\log(2m))^{1/8})$ **inside the pattern**, with dependence also on $\epsilon$. The argument controls the source distribution on a whole list of prime powers selected by the targets. [Many squares](../pinned-604-additive-sets/shared-lifts.md) treats up to $M^{1-\kappa}$ squares of side count $M$ with origins on a line of fixed direction and integer spacings of log size $O((\log(2M))^{1-\epsilon})$, allowing log density loss $O((\log(2M))^r)$ for $0<r\le3/10$ and $2r<\epsilon$.

[Power density](../pinned-604-additive-sets/power-density.md) studies the rectangle problem for $K=N/n$ with $\log K$ large and at most $c\log N$. If additive energy is at most $n^3 K^{-\epsilon}$, the proposed sum is $\gg_\epsilon n^2\sqrt{\log K/\log(2n)}$. The note gives additional geometric criteria and a quantitative inverse statement.

[Order entropy](../pinned-604-additive-sets/order-entropy.md) gives a bound based on the number of prime ideal factors in the denominator of a random rotation within a pinned circle, without a bound on their norms. [Polynomial actions](../pinned-604-additive-sets/one-sided-dynamics.md) proposes a linear number of distances per pin on average when one field embedding acts by a fixed polynomial over the algebraic numbers of degree at least two. Separately it bounds ordered isosceles triples by $O_F(n^2)$ on finite subsets of the preperiodic points of any fixed rational map $F$ of degree at least two.

These are proposed proofs for independent review. **The sharp unrestricted bound in #604 remains open here.**

## Shared prime orders · 28 December 2026

[Shared primes](../pinned-604-additive-sets/shared-orders.md) proposes the sharp sum $\sum_xD_x\gg n^2/\sqrt L$ on subsets of $m$ axis-parallel squares of side count $M$ whose origins lie along a common side direction. It allows $n\ge m M^2(\log(2M))^{-A}$ and $\log m\le C(\log(2M))^{1-\epsilon}$ with arbitrary real spacings, for fixed $A,C\ge1$ and $0<\epsilon<1$. The proof predicts the displacement orders before tiling. The note gives a more general allocation criterion.

## More thin affine grids · 28 December 2026

[Choosing the tied digit](../pinned-604-additive-sets/low-prime-tests.md) increases the number $m$ of arbitrary affine grids of side $M$ covered by [Thin grids](../pinned-604-additive-sets/thin-grids.md). Put $\ell_1=\log(2n)$ and $\ell_{i+1}=\log(2\ell_i)$. For any fixed $A\ge1,C\ge0$, the proposed sharp pin sum applies at $n\ge m M^2(\log(2M))^{-A}$ for
$$
            \log m\le\sqrt{\ell_1\ell_2}\,\ell_3^{-(1-\log 2)/4}
                                                \exp(C\sqrt{\ell_4}).
$$
The earlier denominator exponent was $1/4$. An example limits the new selection argument when the residual supports are fixed.

## Sparse periodic patterns and affine covers · 28 December 2026

[Thin masks](thin-masks.md) proposes the sharp pin sum for **any subset of relative density at least $(\log(2m))^{-A}$** of any nonempty periodic pattern on $[m]^2$, for any fixed $A>0$ and integer period $Q\le m^{1-\epsilon}$, $\epsilon>0$ fixed. It also treats translates of a square in the standard integral basis of a varying imaginary quadratic field under the stated height and size bounds. The proof controls the probability that both inputs concentrate on the same tuple of primes. [Checks](check_thin_masks.py) · [Output](thin-masks-results.txt)

[Thin affine grids](../pinned-604-additive-sets/thin-grids.md) addresses unions of $m$ affine images of $[M]^2$ with **arbitrary translations and invertible real step matrices**. For $n\ge2$ sites in the union put $\ell_1=\log(2n)$ and $\ell_{i+1}=\log(2\ell_i)$. For fixed $A\ge1$ and some $c_A>0$ the proposed implication is
$$
 n\ge m M^2(\log(2M))^{-A},\qquad \log m\le c_A\frac{\sqrt{\ell_1\ell_2}}{\ell_3^{1/4}}
       \quad\Longrightarrow\quad \sum_xD_x\gg_A n^2/\sqrt{\log(2n)} .
$$
This matches the number of pieces in [Kernel averages](../pinned-604-additive-sets/kernel-rectangles.md) while permitting inverse logarithmic density. For a common matrix or common split minima, $m\le M^{1-\epsilon}$ suffices with dependence also on fixed $\epsilon>0$. [Recovering steps](../pinned-604-additive-sets/thin-steps.md) gives the initial height bound. [Middle avoidance](../pinned-604-additive-sets/middle-avoidance.md) keeps a constant fraction of the sieve weight after accounting for simultaneous concentrations.

## Thin arithmetic rectangles · 28 December 2026

[Thin rectangles](thin-squares.md) proposes the sharp pin sum for **arbitrary subsets at inverse logarithmic density** in any planar arithmetic rectangle. Let the two steps be real-linearly independent, let $N$ be the product of the side counts and take any fixed $A>0$. For $n\ge2$ selected sites,
$$
           n\ge N/(\log(2N))^A
                  \quad\Longrightarrow\quad
           \sum_x D_x(P)\gg_A n^2/\sqrt{\log(2n)} .
$$
The proof chooses a depth at which the next block of residue digits has bounded conditional entropy loss. A separate estimate bounds the number of primes missed between the small-prime tests and the sieve on the sparse sets. The aspect ratio, angle and step lengths are unrestricted.

* The many-piece version allows a common imaginary quadratic field and common minimum orders at split primes, under the stated size and integrality hypotheses. [Checks](check_thin_squares.py) · [Output](thin-squares-results.txt)
* [Different denominators](mixed-poles.md) allows both steps and shifts to have different poles with a polylogarithmic cost per piece as specified there. A list depending on the pin bounds the possible cancellations between opposite orders. [Checks](check_mixed_poles.py) · [Output](mixed-poles-results.txt)

## Varying the grid · 28 December 2026

[Affine translates](../pinned-604-additive-sets/affine-translates.md) applies the correlated label argument to translates of any affine grid, using a [uniform rotation estimate](../pinned-604-additive-sets/quadratic-rotations.md) in imaginary quadratic fields. [Gaussian steps](../pinned-604-additive-sets/gaussian-steps.md) handles a bounded number of distinct split primes per piece, and [rotated squares](../pinned-604-additive-sets/rotated-squares.md) constrains the relative orientations in a subquadratic sequence.

## Larger families of translates · 28 December 2026

[Parabolic matches](../pinned-604-additive-sets/parabola.md) and [real shifts](../pinned-604-additive-sets/real-shifts.md) propose the full range $m\le M^{2-\epsilon}$ for **arbitrary real translates** of the same integer square $[M]^2$ and $n\ge\delta mM^2$ sites. This supersedes both shift restrictions in the next entry.

## Beyond a common modulus · 28 December 2026

[Translated squares](../pinned-604-additive-sets/translated-squares.md) applies the grid argument to positive density in $m\le M^{1-\epsilon}$ arbitrary real translates of $[M]^2$, allowing repeated residues and overlapping squares. It gives a wider range $m\le M^{2-\epsilon}$ with polynomial bounds on the individual rational heights of the shifts. The earlier common-denominator requirements below refer to the periodic model.

## Every modulus and every pattern in the periodic model · 28 December 2026

[All powers](all-powers.md) proposes the sharp pin sum for **any** nonempty set of Gaussian residues modulo $Q\le m^{1-\epsilon}$. Take any fixed positive density among the sites of $[0,m)^2$ allowed by those residues. The implied constant depends only on the density and $\epsilon$. This supersedes the restrictions on the local laws and exponents in the earlier grid notes below.

* [Cell scores](cell-scores.md) optimize the logarithmic score subject to convex constraints on every residue class at every depth. This repairs a failure of ordinary powered probabilities when one digit is excluded. [Checks](check_cell_scores.py) · [Output](cell-scores-results.txt)
* [Limiting orders](all-powers.md#4-limits-of-fixed-families) allow distinct orders of agreement to coincide after rescaling. The resulting distributional inequality is independent of the number of orders and the gaps between them. [Checks](check_all_powers.py) · [Output](all-powers-results.txt)

The common modulus, size and density assumptions remain. For example, even if every shift of a translated square has polynomial height, clearing all the shifts at once could require a much larger modulus.

## Unbounded powers on sparse primes · 28 December 2026

[Sparse powers](sparse-powers.md) allows arbitrary exponents on the split primes above a fixed exponent bound $K$ provided their sum of $p^{-1/40}$ stays bounded. This includes any fixed number of such primes, or any sequence growing at least geometrically. All other assumptions of [Three labels](three-labels.md) are unchanged. A stability estimate on the orders controls the cost of specifying these powers. [Checks](check_sparse_powers.py) · [Output](sparse-powers-results.txt)

## Every mask at bounded split exponents · 28 December 2026

[Three choices of fixed label](three-labels.md) proposes the sharp pin sum whenever $Q\le m^{1-\epsilon}$ and $v_p(Q)\le K$ for every prime $p\equiv1\bmod4$, with $K$ fixed. Take any nonempty set of Gaussian residues modulo $Q$ and fixed positive density on the allowed sites of the square of side $m$. There are no conditions on the probabilities, branching or correlations of the residues. The exponents at all other primes are unrestricted.

* [Moving cosets](prime-square.md) treats the next digit of a moving cell by giving the successive digits different weights. At the largest change it estimates the remaining choices from the two earlier histories. This also gives a separate bounded variation criterion. [Checks](check_prime_square.py) · [Output](prime-square-results.txt)
* [Large variation](three-labels.md#3-three-bounds) uses three estimates for the same pair of arms. The cases of equality are incompatible in a sufficiently large family at the same pin and length. [Checks](check_three_labels.py) · [Output](three-labels-results.txt)

The exponent bound still enters the score estimates and the argument about orders in a family. Also the modulus size and density restrictions leave the unrestricted planar question open.

## Uneven probabilities at higher split powers · 28 December 2026

[First-digit fibers](fibers.md) extends the [squarefree argument](drift.md) to arbitrary split exponents under a choice of two marginal conditions. Take the same modulus size and density assumptions. Reveal a uniform label jointly on the nonsplit part, then in any fixed order on the split powers. At each history and on each side of $p^k$ allow either

* at most $C$ supported full values over each digit modulo $p$, or
* support size $a\le p^L$ with each digit modulo $p$ having probability at most $C/\min(a,p)$.

The coupling is arbitrary. The proof uses the smaller of two observed scores. A [counterexample to using just one score](fibers.md#3-the-cost-of-changes) explains its role. See [§5](fibers.md#5-discarded-symbols-and-limitations) for the extension on acceptable symbols. [Exact checks](check_fibers.py) · [Output](fibers-results.txt)

## Arbitrary masks at squarefree split primes · 28 December 2026

[Signed differences of scores](drift.md) proposes the sharp pin sum for every set of allowed Gaussian residues modulo $Q\le m^{1-\epsilon}$ with $v_p(Q)\le1$ at primes $p\equiv1\bmod4$. The points have fixed positive density among the allowed sites of the lattice square of side $m$. There are no hypotheses on support sizes, probabilities or correlations. Nonsplit prime powers are unrestricted.

[Regularizing a finite law](scores.md) assigns scores to the symbols on each marginal. An optimization over permutations of a fixed probability vector controls both rare agreements and exponential averages against a competing law. The rotation argument uses these scores after the current digit is observed. [Score checks](check_scores.py) · [Output](scores-results.txt) · [Rotation and inequality checks](check_drift.py) · [Output](drift-results.txt). For higher split powers the output can be partly determined before taking the free digits. See [§8](drift.md#8-scope-and-checks) for the remaining restrictions.

## Arbitrary imbalance between the two coordinates · 28 December 2026

[Unequal widths](unequal-widths.md) removes the minimum-width inequality in the preceding research on intermediate widths. It proposes the sharp pin sum on Gaussian squares with $Q\le m^{1-\epsilon}$ and fixed positive density among the allowed sites. After the joint nonsplit residue, reveal the split powers in any fixed order. At each history the two marginal support sizes $m_i$ can vary independently, subject to $m_i\le p^L$ for fixed $L$, maximum atom $O(1/m_i)$ and maximum first-digit atom $O(1/\min(p,m_i))$. Thus one coordinate can be fixed and the other have any number of values from 1 to $p$ at a squarefree split level. The coupling is arbitrary. See [§8](unequal-widths.md#8-scope-examples-and-checks) for discarded symbols.

The proof charges agreements on the coordinate where they occur, counts rotations by fixing two input labels and averages over arms widening in opposite directions. [Exact checks](check_unequal_widths.py) · [Output](unequal-widths-results.txt). A remaining question is how to handle many scales of probabilities within one marginal law.

## Intermediate widths determined by the whole history · 28 December 2026

[Intermediate widths](intermediate.md) proposes the sharp sum for $Q\le m^{1-\epsilon}$ and fixed positive density among the allowed sites. In any fixed order after the nonsplit residue, let $m_i$ be the two next marginal support sizes at $p^k$. The conditions in (1) are

* $m_i\le p^{L_0}$ for fixed $L_0$, with maximum atom $O(1/m_i)$ and maximum first-digit atom $O(1/\min(p,m_i))$,
* $\min_i m_i\gg(\log(2+\log(\max_i m_i)))^{1+\rho}$ for some fixed $\rho>0$.

These permit history-dependent changes of size from points to intermediate widths to full planes at bounded prime exponents. The coupling need not be a product. The [extension to discarded symbols](intermediate.md#an-extension-allowing-discarded-symbols) works on part of each law when enough complete paths survive. The [example and remaining issues](intermediate.md#8-a-family-and-the-remaining-gaps) include the failure of a deletion argument based on realized information. [Exact checks](check_intermediate.py) · [Saved output](intermediate-results.txt)

## Arbitrary point symbols and mixtures of lines · 28 December 2026

[Free point symbols](free-points.md) gives a proposed sharp pin sum for positive density on Gaussian squares with $Q\le m^{1-\epsilon}$. After any history, each split coordinate modulo $p^k$ can have bounded support or maximum atom at most $Cp^{1/100-k}$. There is no restriction on their coupling. The two coordinates can switch roles or both use the same alternative. The proof works in any fixed order of the split primes, after revealing the nonsplit residue. In particular neither first-digit uniformity nor separation on two sides is required. Intermediate marginal sizes still pose a problem.

* [Two-label estimate](free-points.md#8-four-bounds-on-the-same-bin) · [Checks](check_free_points.py) · [Output](free-points-results.txt). Even after fixing two labels, an output with bounded support can prescribe extra digits. The spacing argument then uses both known lists of primes.
* [First digits](unbalanced-axes.md) · [Checks](check_unbalanced_axes.py) · [Output](unbalanced-axes-results.txt). An alternative proof for separated deterministic points and single lines uses three estimates fixing just one label each and counts a fraction of the comparisons.

## Translating the coordinate lines · 28 December 2026

[Moving axes](moving-axes.md) gives a proposed sharp pin sum with independently moving inactive coordinates at split prime powers. Earlier residues may determine where each line lies. Point symbols must coincide or differ on both sides modulo the prime. The proof uses bounds on active marginal atoms and an average first-digit condition for moving lines and two active coordinates. It retains the modulus and density hypotheses below. Section 6 gives an example escaping bounded coverings by the earlier common-origin masks. [Finite checks](check_moving_axes.py) · [Saved output](moving-axes-results.txt)

## Restrictions chosen by earlier split residues · 28 December 2026

[Adaptive axes](adaptive-axes.md) removes the earlier restriction on when to use a point or a coordinate line through a common origin. The choices can depend on all previous symbols, in any fixed prime order. It also permits two active coordinates under a marginal atom bound and an average condition on the first digit. The method uses a reference label chosen from a cycle of six labels.

[Split selectors](split-selectors.md) treats arbitrary joint restrictions at a group of split prime powers that set the widths at the remaining levels. A bounded number of bounded exponents works without further tests on that group. The [general condition](split-selectors.md#1-a-condition-on-pairs-of-initial-residues) compares changes of orders to differences in subsequent widths, and can hold on just a positive fraction of pairs. The [example](split-selectors.md#7-a-family-where-many-orders-can-change) has unboundedly many possible changes.

Both proposed proofs use $Q\le m^{1-\epsilon}$ and fixed positive density among the permitted sites. Arbitrary correlated restrictions remain open.

## Opposite line directions · 28 December 2026

[Arbitrary widths at squarefree split primes](widths.md) allows the initial nonsplit residue to set each later number of choices. Their identities may depend on the full history. This includes arbitrary switches among uniform point, line and plane laws, since unique factorization fixes their sizes on each initial class. The result uses spacing between rotations subject to two divisibility conditions.

[Higher powers](deep-widths.md) allows arbitrarily large changes of width at any exponent if both projected laws are uniform on supports of sizes fixed by the initial residue. Without this assumption the note allows ratios up to $p^{7/4}$ at higher powers. [The axis argument](axis-switches.md) treats points and perpendicular lines with a common origin, including adaptive directions at any depth. Its §6 gives a family with adaptive widths and measures the cost of covering it by earlier criteria.

These are proposed proofs for the Gaussian square with the modulus and density assumptions below. The hypotheses on how the widths are chosen still matter.

## Projections and exceptional branches · 28 December 2026

[Conditional projections](paths.md) allows one to control the two split projections separately, even for arbitrary dependence between them. An alternative test assigns weights to the actual symbols on a path. The product up to each scale $U$ can fall as low as a constant times $U^{-\kappa}$ for fixed $0\le\kappa<9/1600$ on a positive fraction of the sites. [One wide transition per path](rare.md) gives matching bounds on the number of earlier masks needed to cover an example.

[Endpoint weights](endpoint-weights.md) gives a second proof candidate. The two projections at one history may grow or shrink together by any factor. Uniform conditional laws can switch among points, permutation graphs, full planes and balls of arbitrary depths. The general criterion includes a reciprocal sum, and §7 shows both a separation from the path criterion and an obstruction involving oppositely directed lines.

These results concern the square and density conditions below. The two proofs have undergone internal mathematical review. The unrestricted question and arbitrary correlated masks remain open here.

## Removing the marginal conditions · 28 December 2026

The [single transition condition](support.md) combines the [earlier one-sided estimate](../pin-depth/one-sided-chain.md) with a new use of overlapping predictions. At split prime $p$ let $V_p$ be the largest next-symbol probability and $W_p$ the largest support size, both over all feasible histories. We propose the target under $V_pW_p\le C p^{10^{-5}}$ alone at these levels. Reveal the nonsplit part first, then split prime powers in descending prime order. There is no test of the unconditional laws, common projection depths or minimum positive probability. The result still requires the square, modulus and relative density conditions below.

[Marginals](marginals.md) gives a separate argument using ratios of positive conditional probabilities. Its opening sections supply the common sieve setup. The [selector family](selector.md) shows why removing the marginal condition matters even with deterministic split transitions. At the same modulus no mask satisfying either older one-sided criterion and having comparable size can capture a fixed fraction of this family.

The new proofs and the witness exponents received internal mathematical review. The finite diagnostics check the principal counting identities. External review and the unrestricted pin estimate remain outstanding.

## Main direct argument

Take the integer square of side $m$, impose a single set of allowed classes modulo $Q\le m^{1-\epsilon}$ and keep any fixed positive fraction of the allowed sites. A label means one allowed residue pair. Reveal a uniform label one prime power at a time, in the specified order.

* [Equal branching](global-mask.md) reaches the pinned target when $Q$ is a squarefree product of primes $1\bmod4$ and each projection onto any subset of the prime coordinates has equal nonempty fibers. It also gives a version for prime powers.
* [Unequal probabilities](balanced.md) uses just one chain of conditional laws. At a split prime $p$ the ratio of positive transition probabilities, including across different histories, may grow like $(1+\log p)^\nu$ for fixed $\nu<1/2$, up to a constant. See §1 for the precise singleton, prefix and nonsplit hypotheses. Section 7 gives a family with full individual projections, dependence across the entire chain and vanishing density even after comparison to equal branching at the same modulus and order.

The proof counts a pin and two arms of equal length. The new weights give the same product on each feasible triple but allow a symmetric inequality at a prime where the three conditional supports differ. These two arguments use the earlier elementary sieve and rotation lemmas and do not require the Price or Zou preprints. The tree conclusion follows as in [graph assembly](../pin-scales/graphs.md), since each positive fraction still satisfies the original density requirement with a new constant. Graphs with cycles additionally require the rooted drawing input specified there.

Compare the separate [paired prime](../all-paired.md) and [row and column](../log-patterns.md) arguments. Those impose different restrictions and allow cases with no control on the conditional probabilities.

## What a sparse counterexample would need

Here $N$ is the number of grid sites and $T=\log(N/n)$ is large but at most $c\sqrt{\log N}$.

1. [Leading digits](leading-digits.md) and [an extra digit of squared length](norm-digit.md) give lower bounds when the first nonzero residue digit of a displacement is predictable up to a small list.
2. [Overlapping successes](overlap.md) allows predictions that succeed only a vanishing fraction of the time.
3. [Concentration at one depth](concentration.md) deduces a necessary condition with no prediction assumption. At most split primes in a fixed polynomial range, on each side, almost all points must agree through one level and then spread out at the next. Section 4 bounds the **sum of the expected absolute order errors**, weighted by log primes, by $O_A(T^{1-\kappa})$ for some $\kappa>0$ outside an exceptional list. Section 5 turns that estimate into a common ideal with small individual clearing denominators. This allows common depth zero, so it need not reduce the box size.

These arguments rely on the linked local estimates, including the reciprocal-prime input for varying fields in the sparse rectangle results. They do not use the two global distance claims.

## Other results and conditional steps

* [Successive reductions](restart.md) gives a small-difference-set inverse result on grids with a power bound on projection fiber ratios. The condition is imposed once on the original allowed set. The sharp conclusion in §7 is conditional. Compare [the second-moment argument](../hinge-transfer/star/balanced-masks.md), which uses a different measure of the projection fibers.
* [Mixed local predictors](local-predictors.md) allows different tests at different primes and gives a conditional sharp bound on sparse arithmetic boxes.
* [Rich isometries](rich-motions.md) §§1–3 use the classical Guth–Katz motion estimate to obtain concentric circles or a subset with a small difference set. Sections 4–7 apply the result conditionally to graphs, including a radial second-moment exponent below $11/6$ for three bridges under the stated arithmetic assumptions.

The conditional steps are subject to the specified repository arguments and intermediate inputs from [Price v1](https://hexagonmath.org/2612.03581v1) and [Zou v1](https://www.proofforum.org/abs/PF:2026.000053). We have not certified those inputs.

## Reproduction

Run `python3 replay.py` in this directory. The [runner](replay.py) uses the standard library and compares all forty-one scripts with their corresponding text outputs. The tests check finite identities, examples, counts and exponent calculations. They cannot verify the full proofs, the asymptotic estimates or novelty.
