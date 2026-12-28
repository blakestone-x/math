# Many arbitrary affine grids by clearing frequent prime powers

**28 December 2026 · Proposed proof for independent review**

[Plane guide](README.md) · [Affine translates](affine-translates.md) · [Step heights](step-heights.md) · [Gaussian steps](gaussian-steps.md) · [Checks](check_popular_powers.py) · [Output](popular-powers-results.txt)

## 1. Proposed sharp bound

For each $0<\delta<1$ there is $c_\delta>0$ such that the following holds. Let $[M]=\{0,\ldots,M-1\}$ and suppose
$$
 \begin{gathered}
       P\subseteq\bigcup_{j=1}^m(a_j+A_j[M]^2),\quad
       n=|P|\ge\max(2,\delta mM^2),\\
       \log m\le c_\delta\sqrt{\log(2n)}\,(\log\log(3n))^{1/4}.
 \end{gathered}                                                            \tag{1}
$$
Here the $a_j\in\mathbb R^2$ and invertible real matrices $A_j$ are **arbitrary**. We propose
$$
                      S(P)=\sum_{x\in P} D_x(P)
                        \gg_\delta n^2/\sqrt{\log(2n)},                    \tag{2}
$$
where $D_x$ counts distinct positive distances into $P$. This extends the $O(\log n/\log\log n)$ range of [Affine translates §7](affine-translates.md) for unrelated matrices. It allows, for instance, any fixed power of $\log n$ pieces, with no common shape, field or bounds on eccentricity.

The strategy is to keep a different clearing integer on each piece. We put only the frequent prime powers and the small primes into a common multiple. Then almost every pair of pieces supplies a free index on one or the other piece at **every** split prime. Two further issues matter. The compared pairs have to retain enough mass after the residue tests. Also one must vary both the pin and the target when estimating denominators. We give those arguments in §§3–5.

The note uses [Affine translates](affine-translates.md) (AT), [Step heights](step-heights.md) (ST), [Shift heights](shift-heights.md) (SH), [Gaussian steps](gaussian-steps.md) (GS) and their dependencies as proposed proofs. In particular this includes [All powers](../pin-couplings/all-powers.md) (AP), [Moving cosets](../pin-couplings/prime-square.md) (MC), [Three labels](../pin-couplings/three-labels.md) (TL), [Translated squares](translated-squares.md) (TS) and [Quadratic rotations](quadratic-rotations.md) (QR).

## 2. Clearing the frequent powers

Suppose (1)–(2) fail for fixed $\delta$. We can then pass to a sequence with
$$
       S(P)=o(n^2/\sqrt{\log(2n)}),\qquad
       h=\log(2m)=o(\sqrt L\,(\log L)^{1/4}),\qquad L=\log M .
$$
Indeed take the exponent constant and the proposed lower bound constant both tending to zero. Necessarily $n\to\infty$, $n\asymp_\delta mM^2$ and $\log n\sim 2L$. Assign sites to their pieces. By ST (3) almost all sites lie on pieces whose matrices in the coordinates of one reference $A_0$ are rational $C_j=A_0^{-1}A_j$ of height $\exp(O(h))$. Their inverses have the same bound by minors. The reference has normalized Gram matrix of that height. After a similarity as in AT §2 its columns lie in $K=\mathbb Q(\sqrt{-d})$ with $d>0$ squarefree, field discriminant of absolute value $\Delta\le\exp(O(h))$ and column heights at most $\exp(O(h))$ in the basis $1,\sqrt{-d}$. For example take first column $1$ and obtain the real part and square of the imaginary part of the second column from the Gram matrix. By SH §1 and the argument of AT §2 we can translate and retain pieces carrying a fixed fraction of the sites with shifts in $K$ of log height $O_\delta(L^3)$. Trim to pieces each carrying $\gg_\delta M^2$ sites as in TS §2. The number retained is $\asymp_\delta m$.

For each retained piece choose an integer $l_j\ge1$ with $l_j C_j^{-1}$ integral and $\log l_j\le C h$, using a product of the four denominators. Fix $\tau=1/32$. Let $\alpha=C_1 h/L$ for a sufficiently large fixed $C_1$. Form the integer $D$ by including powers as follows.

* At primes $p\le\sqrt L$ include the maximum order among the $l_j$.
* At larger primes take the largest order attained or exceeded on a fraction at least $\alpha$ of retained pieces, taking zero if necessary.

At small primes the log cost is $O(h\sqrt L/\log L)=o(L)$ by the Chebyshev bound. At larger primes count powers separately. Each included layer of weight $\log p$ uses at least $\alpha\log p$ in the average of $\log l_j$. Thus $\log D\le\tau L$ eventually by increasing $C_1$. Write
$$
             r_j=l_j/\gcd(D,l_j),\qquad E_j=\{p:p\mid r_j\}.
$$
We have $|E_j|\le 2C h/\log L$, and therefore uniformly in $j$
$$
 \begin{aligned}
         \sum_{p\in E_j}1/p&\ll h/(\sqrt L\log L)=o(1),\\
 \Pr_k(E_j\cap E_k\ne\varnothing)&\le\alpha |E_j|
           \ll h^2/(L\log L)=o((\log L)^{-1/2}).                            \tag{3}
 \end{aligned}
$$
Here $k$ is a uniform retained piece. Both estimates concern the residual powers, even when the original clearing integers all had a large common divisor.

### Tiling

In the reference coordinates use the sublattice $D r_j\mathbb Z^2\subset C_j\mathbb Z^2$, since $D r_j$ is a multiple of $l_j$. Set $N=\lfloor M^{1-2\tau}\rfloor$. Tile each coset within the piece lattice by squares of this step and index side $N$, retaining those that meet the assigned set. Every site of such a tile pulls back to original indices within
$$
           2\|C_j^{-1}\|_\infty D r_j N\le M
$$
of some original indices for large $M$, by the height bounds. Here the matrix norm denotes the largest absolute entry. The tiles of each original piece are disjoint, so there are $O(M^2/N^2)$ of them. Discard tiles with fewer than $\delta' N^2$ assigned sites for small fixed $\delta'>0$. Each original piece still supplies $\asymp_\delta M^2/N^2$ tiles, since its starting population was $\gg_\delta M^2$.

Reindex the retained tiles and sites, using $m',n'$ for their counts. We have $n'\gg_\delta n$ and
$$
  n'\ge\delta' m'N^2,\qquad m'\ll m M^{4\tau}\le O(N^{1/2}) .
$$
In particular we may take $m'\le N^{1-\epsilon}$ with $\epsilon=1/2$ for large $M$ by the strict exponent slack. Each tile has step matrix $r_j A$ for the common $A=D A_0$, retaining its parent's $r_j,E_j$. The matrices and inverses in field coordinates have polynomial height in $N$. Tile origins are still in $K$ with log height $O_\delta((\log N)^3)$ by the index bound. Both estimates (3) persist with the uniform measure on tiles by the comparability of the counts per original piece.

Call a pair of tiles **allowed** when their residual supports are disjoint. We restrict both arms of every comparison to allowed pairs. There is no claim that we can extract two large subfamilies all of whose cross pairs are allowed.

## 3. Keeping enough allowed arms

Use AT §§2,4 with side $N$, $Z=N^{1-\epsilon/2}$, $X=N^\theta$ for small fixed $\theta$, and the local module given by the two columns of **$A$**. Thus at each split prime ideal $\mathfrak p$ the baseline $c_{\mathfrak p}$ is the minimum order of these two columns. For tile origins $a_j$ take
$$
          k_p=\max(0,\max_{j,\mathfrak p\mid p}(c_{\mathfrak p}
                                      -v_{\mathfrak p}(a_j))),\qquad
          Q=\prod_{p\ {\rm split}}p^{k_p}.
$$
Unscaled orders subtract the baseline and scaled orders then add $k_p$. Both columns of every tile have unscaled orders at least zero. The scaled label (the two residues of $Q a_j$ in local generator coordinates modulo $p^{k_p}$ at each split prime) is constant on that tile. Use AT's reveal order and the law $\mu$ of the label of a uniform tile. In particular each label has
$$
                  \sum_{p:\ \text{symbol nonzero}}\log p\ll_\delta L^3    \tag{4}
$$
by the individual heights of the origins and of $A$. At every split prime and on either side an allowed pair has at least one input with a unit coefficient in the local index form.

Take the parameters $\lambda,a,H$ in AT §§4–6 and threshold $Y\ge\max(H,\Delta^a)$, with the choice of interval below. Keep the label test 1, with its clipping, whenever AT prescribes it. If instead test 2 applies at $Y<p\le X$ in $E_i\cup E_j$ for the two input tiles, replace the free exclusion by the constant $1-1/p$ as in GS §4. Additionally at such step primes in this range, whether test 1 or test 2 applies, require **both** unscaled orders of the arm to be nonpositive. As in GS (6) the relative loss on an allowed pair is $O(\sum_{E_i\cup E_j}1/p)=o(1)$ by (3). Indeed each positive order where possible is an affine condition of density $1/p$ on the two input boxes. The auxiliary upper sieve of ST §5 applies with one unit coefficient. All free tests at other primes have a unit in each input block. Take $\theta$ sufficiently small also for the auxiliary bounds.

Thus with $W$ the physical weight, $\Omega$ the product of test means and $\mathcal K$ the normalized label kernel, we still have
$$
 \Omega\gg_a\sqrt{\log Y/\log N},\qquad
 \sum_{\text{assigned pair}} W\gg_{\delta'}\Omega N^4\mathcal K,\qquad
 \sum_{\text{full pair}} W\ll\Omega N^4\mathcal K                           \tag{5}
$$
on allowed pairs, by AT §4. Test 1 and the normalized kernel are unchanged on the **whole** label space. Lift the kernel to uniform tiles by their labels as in GS §4, writing $\mu$ also for uniform measure on tiles.

### Controlling lost mass row by row

In addition to MC (6) we have the pointwise bound
$$
                        \mathcal K(i,j)\ll_{a,\delta}\sqrt{\log L}.
$$
Indeed a local kernel can exceed one only at a prime where test 1 passes. Then the two labels differ at this prime, and the factor is at most $(1-1/p)^{-1}$. Above $L^4$ the product costs $O(1)$ by (4). Below it apply the [uniform split-prime estimate](rank-two.md#uniform-split-prime-estimate) with lower endpoint $Y\ge\Delta^a$ when $Y<L^4$. This proves the bound, uniformly over the scale choice. Hence by (3),
$$
      \sup_i\int_{j:\ (i,j)\ \mathrm{not\ allowed}}
                       \mathcal K(i,j)\,d\mu(j)=o(1).                     \tag{6}
$$
This is for each fixed choice of the proof parameters. A bound on the **total** lost mass alone might exceed the whole mass of the interval successes.

### Only large balls need to be tested

Fix an absolute small $b_0>0$. Use AP §2 and AT §4 with the following modification. At scale $U$ a ball in the variation $R_*$ of radius $U^{0.04}$ is eligible only if its mass is at least $b_0$. The full label set is $T_0$. Use the same exceptions (far histories of mass at least $\eta_U=U^{-0.04}$ in the ball, or a cut at any depth on either side with both parts of mass at least $\eta_U$). Only eligible balls may witness a scale with at least $U^{0.8}$ exceptions. For the largest witnessing scale $R$, if it exists, the same bound $R^{0.66}\log R\ll_\delta L^3$ holds by (4) and TS §4.

* **Interval case.** Take $Y=\max(\Delta^a,\exp(R^{0.19}))$, $\eta=R^{-0.04}$. Restrict both inputs to the witnessing ball. Keep one kind of exception on at least half its exceptional primes. For a cut take the rectangle with pin missing and endpoint hitting the residue. For a far exception use the symmetric event that **at least one** of the two histories is far, containing the rectangle of far pins and arbitrary endpoints in the ball. Each rectangle has smaller mass $s\ge\eta$ and larger mass $t\ge b_0/2$. Its kernel mass before restrictions is at least $st-O(Y^{-1/30}\sqrt{st})$ by MC (6), hence at least $3st/4$ at sufficiently large $H$. By symmetry and (6) the disallowed part costs $o(s)$, leaving at least $st/2$. In the far case orient by requiring label multiplicities $w_x\le w_y$, losing at most half by symmetry of the allowed relation and the event. Thus each success has allowed mass $\gg_{b_0}\eta^2$. Averaging and retaining arms with success fraction at least $c_0\eta^2$ as in GS §4 gives weight including the success fraction $\gg\eta^2\Omega(n')^2$ by (5). All larger balls at later dyadic scales with the same center are eligible. This is the only center needed for the interval prefix argument.
* **Fixed case.** Take $Y=\max(H,\Delta^a)$. Use the original six-cycle selection of MC §4 with the full kernel before restricting to allowed pairs. It supplies a reference $w$ with a fixed positive mass of pairs satisfying $R_*(x,w),R_*(y,w)\le9 R_*(x,y)$. By (6) imposing the allowed relation costs $o(1)$. For this center remove pairs with both labels in any ineligible ball used at a dyadic scale. These balls are nested, so their union has mass at most $b_0$. The cost is at most $b_0$ by the row bound on the kernel. Take $b_0$ small compared with the absolute mass from the cycle selection. Orient and prune by AP §2, using only eligible balls for the second lists and the rare agreements. This leaves weight $\gg\Omega(n')^2$.

For the latter assertion, first lists and their bounds do not require balls. On an omitted scale leave the second lists empty there. The upper estimates for the lengths of second lists and the losses of TL (3) only decrease. Every use of nonexceptionality for the prefix estimate MC §5 or the extra saving AP §5 places **both** labels of a retained arm in the indicated ball about $w$, so the scale is then eligible. Ties and repeated labels present no difficulty since the selections can be made on tiles, using upper estimates on the unrestricted label law. The two cases cover all scales. In both cases $\Omega$ is the actual product in (5), so its lower bound is needed only in the final count.

## 4. Uniformly few candidate rotations before the lifts

We next enforce $q\le Z$ for comparisons in a bounded number of parts per pin and positive length. Here $q$ is the norm of the denominator ideal of a direct rotation $u\in K$ as in QR. Its support is split. We explain the modifications of AT §§3–4 because AT (5), a **fixed-pin** lattice bound, need not hold when the first target has a residual step prime.

First separate high displacements, of field-coordinate height greater than $N^B$, using $B$ a sufficiently large fixed constant. The affine interpolation and conic estimate of AT §3 on these displacements still apply. At each pin and target tile pair, away from $O_\sigma(N^{1+\sigma})$ comparisons, there are at most two affine isometry graphs in index coordinates. All step matrices are rational of polynomial height in field coordinates. Remove one arm per exceptional comparison. Also remove first arms on graphs with index matrix denominator above $Z$. Their number per graph is $O(N+N^2/Z)$ by the index of the lattice of integral inputs, independent of residual primes. Group by determinant sign from a reference as in AT. Within a part the physical ratios are now direct rotations of polynomial height with exponent independent of $B$. The loss at the pin for $\sigma=\epsilon/2$ is $O(n' N^{-\epsilon/2})$. Defer the deletion by physical denominator $q$.

For the low displacements and the high ones group further as in AT §4.

1. On low arms keep the small-prime cutoff there on unscaled orders through $Y$ when both are nonnegative at the prime, with bound $C_0\log(2Y)$ for the weighted sum of the orders. The affine condition of order at least $l$ uses one unit input on the indicated side, sufficient for the auxiliary estimate $O(p^{-l})$ on powers through $N^\kappa$. For higher powers use the last such power. Here $Y<N^{\kappa/2}$ eventually since $\log\Delta=o(\log N)$ and $R^{0.19}=o(\log N)$ from §3. The first moment is $O(\log(2Y))$ as in AT.
2. Above $X$ remove opposite strictly nonzero signs at a split prime. The negative order depends only on the two origins and the baseline, hence there are $O_\delta(L^3)$ candidates. A positive order costs $O(1/p+1/N)$ of the full box by one unit coordinate. Even dropping the sieve for this deletion the loss is negligible. Record both orders above $X$ on low arms. There are boundedly many choices per length since orders sum to the known order of the squared length minus the two baselines, and the length and the baseline ideals have polynomial numerator and denominator norms.
3. On high arms record allocations at primes $X<p\le Z$ with positive unscaled sum, requiring bounded total positive orders there. As in AT, for order at least one split **both** input boxes modulo $p$. The density is $1/p$ in their product, and the remaining side $N/p\ge N^{\epsilon/2}$ permits the two-block upper sieve on all free test primes. The sum of $1/p$ in this range is bounded. For order at least two use the full box bound $O(1/p^2+1/N)$ by one free coordinate, which sums to $o(\Omega)$ there. Markov gives the bounded recording with arbitrarily small relative loss.

All small relative losses here are measured against the full pair bound in (5) for a given tile pair, sufficient since label selections and success fractions are constant there. Global losses of a power of $N$ are negligible against the reserve. We may perform the global deletions last, retaining the groups even when a reference is removed.

### Vary both inputs

For any fixed three tiles $i,j,k$ of pin, target and second target, respectively, the number of possible $u$ **across all pins, lengths and surviving parts** is $N^{o(1)}$.

* For high arms there is at most one. Indeed
$$
        a_k-a_i-u(a_j-a_i)=(1-u)r_i A s+u r_j A t-r_k A w                 \tag{7}
$$
for some three integer indices. Two different rotations on high comparisons, even at different pins, would give $a_j-a_i$ of polynomial height with exponent independent of $B$ by subtraction, since both rotations have this bound. Choose $B$ above the resulting displacement exponent.
* For low arms all negative parts are fixed for a given pair of tiles, because the step forms are integral after subtracting the baseline. Their prime support across the two arms has product at most $N^{O_B(1)}$ whenever a comparison exists, using the actual two low displacements and the baseline ideals. There are $N^{o(1)}$ choices of signed powers on this support with product at most $N^{O_B(1)}$ by TS §5. This suffices since $q$ itself has that polynomial bound. Elsewhere no changes of orders occur above $X$ by grouping. In $(Y,X]$ off the support both arms have both unscaled orders nonnegative. Test 1 would require a difference within the labels, impossible there. The ordinary free test or the additional step restriction forces the first order to be zero on both arms. Thus the remaining signed powers come from primes through $Y$ and their product is at most $(2Y)^{C_0}=N^{o(1)}$ by the cutoff. The signed ideal leaves at most six rotations by QR.

For one such $u$ of denominator norm $q>Z$, multiply (7) locally at the expanding side over $p^l\Vert q$ by $p^l$ and divide by the local generator of the baseline module. The output step term vanishes modulo $p^l$. The two input scalars $p^l(1-u)$ and $p^lu$ are units on this side. Thus either the fixed term obstructs integrality or we have one primitive affine congruence modulo $p^l$ in the four input coordinates, by the allowed pair property. Together the congruences give one lattice coset of index $q$. There are
$$
                        O(N^3+N^4/q)
$$
input pairs by a triangular integer basis with diagonal product $q$, multiplying the four spacing bounds and using that each diagonal entry is at least one. Each input pair specifies at most one output. Delete first arms of these comparisons at total cost
$$
       (m')^3 N^{o(1)}(N^3+N^4/Z)\ll_\delta (n')^2 N^{-\epsilon/2+o(1)} .
$$
This proves the required denominator cutoff.

## 5. Lifts and conclusion

At $q\le Z$ split **both** inputs modulo the integer $q$, with remaining sides comparable to $N/q\ge N^{\epsilon/2}$ as in AT §5. On unchanged levels the output label is determined by the input labels. At a change $p^l\Vert q$ the contracting side is already determined too. On the expanding side the next $l$ lifted digits used for output integrality and the output label come from one affine form modulo $p^l$ on the two input vectors. Its linear part is precisely the primitive form of §4. Thus under the product average of the two lifts it is uniform, independently across these primes by the Chinese remainder theorem.

As in GS §6 this gives exactly the same output tests as independent Haar lifts of the two labels, after averaging both vectors **before** fixing any lift. We need not claim uniformity when fixing one actual input vector. Use the upper sieve for the remaining free tests on the first arm, whose primes do not divide $q$ and where both blocks have unit coefficients. At changes pay the usual $(1-1/p)^{-1}$ for dropping a normalized test. Keep label conditions and necessary consequences on labels of the order restrictions. The physical output is unique. Thus the upper comparison integral of AT §5 holds after dropping the allowed-pair restriction, with independent input labels, including the reversed estimate since both arms were allowed.

For precision, the remaining applications of AT §§5–6 have the following inputs.

* At changes above $Y$ the first order is at most $k_p$ in scaled terms, and the smaller first order is strictly below $k_p$. This follows from test 1 or test 2, the extra exclusion on step primes and the records above $X$, exactly as in GS §7. Test 1 is always used when eligible. In the extra saving at a first power in AP §5, if the second side expands and test 1 is precluded by the score gap, the first order on the input arm is below $k_p$. Thus the second is at most $k_p$ by the ordinary test, the extra exclusion or the record. The predictable agreements needed there and in MC §5 are visible on the labels. For $H<p\le\Delta^a$ in the fixed case the AT §6 marking argument is unchanged. A positive unscaled order on either side is controlled by the single unit coefficient, and the missed test 1 probability is estimated on the unrestricted label law. The marked log weight is $O(\log(2\Delta^a))$ after the same pruning.
* The largest-change estimate at small variation now applies on the eligible balls of §3. For interval successes and changes through $Y$ use AT §5, with its discriminant saving if $\Delta^a>\exp(R^{0.19})$. In the other branch use the shared cut proof or the far deficit of MC §5. In the far case order endpoints so $w_y\le w_z$. Since $w_x\le w_y$ on both surviving arms after this ordering, $\mu(x)\mu(y)\le(\mu(x)\mu(y)\mu(z))^{2/3}$ for the **label** probabilities. As in GS §7 either input history far suffices for the conditional deficit. Thus the proof with repeated labels works. In particular $\eta^2\sqrt{\log Y}\ge R^{0.015}$, enough for (2).
* In the fixed case the small-variation terms use MC and QR as in AT §§5–6. The signed estimates, prescriptions and large-family contradiction of AP use only the labels, the two input orientations just proved and the order implications above with AT's marked loss. The resulting sum of squared group weights is $O(\Omega(n')^2)$. By (5), the fixed-case reserve and Cauchy–Schwarz this yields (2).

This contradicts the sequence in §2. In taking the parameters of AT and AP, (3) and (6) tend to zero for **every fixed** parameter choice. In particular they require no uniformity as $a$ or $\lambda$ decreases in the large-family contradiction.

## 6. Scope and verification

The same argument applies to any fixed positive fraction of the sites with adjusted constants and exponent threshold. Thus a sequence with $S=o(n^2/\sqrt{\log(2n)})$ cannot have a fixed positive fraction covered with $mM^2=O(n)$ and $\log m=o(\sqrt{\log n}(\log\log n)^{1/4})$ even using arbitrary affine grids. In particular one cannot build a counterexample this way with a polylogarithmic number of pieces.

Run [the finite checks](check_popular_powers.py) against [the saved output](popular-powers-results.txt) and the AT, GS and AP diagnostics. They test the clearing, tiling and pair selection and the need to use both lifts. They do not establish the limiting estimates or independently certify the earlier proof candidates.

The product of the cost of the frequent powers and the residual intersection estimate in (3) limits this argument. Many primes can belong to an intermediate fraction of the pieces, with pairs sharing at least one such prime. At a shared prime the four-variable congruence in §4 need no longer be primitive. Can one replace disjoint supports by a count weighted by the actual common index? Nor is a suitable affine cover known for arbitrary hypothetical failures of [Erdős 604](https://www.erdosproblems.com/604). The unrestricted problem remains open.
