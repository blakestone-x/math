# Moving the hit count in the first sieve

**Conditional refinement for review.** This uses the intermediate arithmetic and geometric estimates of [Price v1](https://hexagonmath.org/pdf/2612.03581v1) and the reductions in [start](start.md), [the star continuation](after.md) and [entry](entry.md). Section numbers above 10 refer to Price. The new calculation is at §25. Instead of using every survivor of one-sided avoidance, require a specified number of hits on the allowed sides. Increasing that count slightly above its usual conditional mean improves the estimate for the discarded marks to first order, at a second-order cost in retained mass.

Write $L=\log(2n)$, $W=\log L$, $h=\log 2$ and $N_\star$ for the number of injective three-arm length records. The conclusions below depend on the cited inputs.

1. If a fixed positive fraction of an $n$-point planar set each see at least $cn/L^r$ distinct distances into the set, $c>0$ fixed, the proposed sharp estimate $N_\star\gg n^3/L^{3/2}$ holds for
   $$
                     r\le h+10^{-9}.
   $$
   This includes the previous boundary $r=h$. A matching upper bound still gives a bounded-parameter box on a positive fraction.
2. There is a wider tradeoff if the target exponent can vary. Under the same supply of pins, for every fixed $1/2\le t\le4/5$ and $p$ satisfying
   $$
   p>\max\{3P(t),\,r+2/3,\,r+G(t)\},\qquad
   I(t)=1-t+t\log t,\quad P(t)=I(t)+th,\quad G(t)=3I(t)+th,       \tag{1}
   $$
   we propose $N_\star L^p/n^3\to\infty$. For instance $r=4/5$ allows $p=1.52$ and $r=9/10$ allows $p=1.57$. For $r\ge9/10$ one may take any $p>r+2/3$. The argument for this tradeoff ends before the box iteration.

Here and below $c$ and the proportion are independent of $n$. We do not prove a universal supply of pins.

[The coarse-box restart](restart.md) improves the sufficient pin condition in conclusion 1 to $r=3/4$ by a separate argument. [Exact finite checks](check_tilt.py) cover the numerical margins and selected polynomial inequalities.

## 1. Setup

Assume $N_\star\ll n^3 L^{-p}$. As in [start §1](start.md), take the high pins as the working set and use the original points to extend each hinge witness. After relabeling we have
$$
                         H\ll n^2 L^{-g},\qquad g=p-r .
$$
For conclusion 1 use $p=3/2$ and it suffices to take $r=h+10^{-9}$. Then $r<7/10$ so the compression calculation in §1 of start applies. The inequality $2r-2\le3/2-3r$ uses only this latter bound. We replace §2 of start, which required the smaller cutoff $r<h$. More generally, if $g>2/3$, take $0<\lambda\le1$ so $3(g-2/3)/4\ge0.1\lambda$. The ordinary hinge inequality gives, for segment density $\alpha$, normalized energy $q$ and $u\ge\max(1,q)$,
$$
 \alpha^4\ll L^{-g+2/3}u^{4/3},\qquad
 \alpha\ll (L^{-0.1\lambda}u)^{1/3.6036}.
$$
Use the first inequality only at $\alpha n\ge L$. For the second use the trivial estimate when $u\ge L^{0.1\lambda}$ or $\alpha n<L$. Thus [longer paths §§2–4](../next/longer.md) apply at $S=L^\lambda$ through (21.1). For conclusion 1 take $\lambda=1$.

Take $R=L^a$ with $0<a\le10^{-5}\lambda$, $\eta=a/10^5$, $X=L^{1-\eta}$ and sufficiently small height exponent $0<\rho<\eta/10^4$ as in [entry §2](entry.md). Keep the preliminary exclusions of §§25.1–25.2 in both orientations and the radial deletion at $e^R$ of [short scales §1](../short-scales.md). In the large-discriminant case use the original deletion, since $q\ll R^{0.09}$ gives $o(1)$ area by the preceding bound. The rest of the sieve discussion concerns small discriminant.

Use the $S_0,Y$ and prime ideal pairs of §§25.1–25.4. At each rational prime $p'$ with $R<\log p'\le X$ off $S_0$, let $m_{p'}$ be the number of two-element orbits of conjugation on its degree-one ideals. An ideal is hit when the displacement is divisible by it. Put
$$
 \mu(V)=2\sum_{R<\log p'\le V,\ p'\notin S_0}m_{p'}/p',
 \quad \mu=\mu(X)\le\log(X/R)+O(1),\quad j=\lfloor t\mu\rfloor .
$$
Choose a side to avoid in each pair. Require no avoided hits and exactly $j$ allowed hits. Use the parameter
$$
       \omega_t=e^{-\mu}\frac{(\mu/2)^j}{j!}
       \asymp (1+\mu)^{-1/2}e^{-P(t)\mu} .                   \tag{2}
$$
Use $0^0=1$. The comparison follows from Stirling's formula, with the case of bounded $\mu$ immediate. We count the hits on both sides by $J$. A preliminary survivor with $J=j$ passes with probability $2^{-j}$ over independent uniform choices of the sides.


## 2. Exact counts and prefixes

We detail the modification to §25.4. For any fixed choice of sides, on any product of two subsets of masses at least $\exp(-R^{0.32})$, the proportion passing is $\omega_t+O_C(L^{-C})$ for every fixed $C$. In the same estimate we may prescribe the numbers of allowed hits separately in an initial interval $(R,V]$ of log primes and in $(V,X]$, with total $O(W)$, still requiring zero avoided hits. The model probability is that of independent Poisson counts with means $\mu(V)/2,(\mu-\mu(V))/2$ on the allowed sides and zero hits for an independent Poisson variable of mean $\mu/2$ on the avoided side.

Here is a proof using the comparison with reciprocal products in §24. Choose the prescribed allowed hits, demanding distinct rational primes. Impose avoidance of all other hits at the remaining rational primes via the upper and lower Bonferroni polynomials of consecutive even and odd degrees near $W^3$, using the sum of the hit indicators at each remaining rational prime as its variable. Multiply each polynomial by the indicators of the chosen ideals and sum over the choices. Whenever there is at most one hit per rational prime, these are bounds by the ordinary sieve inequalities. In particular a displacement with extra hits is tested for their absence, even on the allowed side.

* Each monomial has distinct rational primes. Its coefficient in absolute value is at most $2^{O(W^3)}$ by choosing which factors are prescribed hits. In the §25.4 application of (24.1), take $\lambda'=R^{0.5}$, $s=R^{0.32}$ and degree bound $2\lceil W^3\rceil+10$. The hypotheses still hold since $W^3 X=o(L)$, the log heights and the remaining terms in that check are $o(\lambda')$, and $r_{\rm rank}\lambda'=o(L)$. The coefficient bound times the error $e^{-\lambda'/3}$ is negligible.
* On nonzero displacements with repeated hits over a rational prime the polynomial costs at most $(1+O(dH_*))^{O(W^3)}$ by the norm bound in §25.1, with $d$ the degree and $H_*=\exp(2L^\rho)$. This is absorbed by $\exp(2R^{0.32}-R^{0.4}/2)$ from §25.1(3). The diagonal is negligible even with $(1+de^X)^{O(W^3)}$ in place of that cost, since $W^3 X=o(L)$.
* The reciprocal products are the moments of the model choosing at most one ideal over each prime, with probability $1/p'$ per eligible tested ideal, independently across primes. Here and below only the $2m_{p'}$ tested ideals are included. The expected gap between the two polynomial bounds is at most $\exp(O(W))(O(W))^b/b!$ for the larger degree $b$ of the avoidance polynomial, by elementary symmetric sums for prescribed and other hits. This is $O_C(L^{-C})$. Replacing the model at one prime by independent Poisson variables of mean $1/p'$ per ideal costs $O(d^2/(p')^2)$ in total variation, by comparing probabilities of zero, one and multiple hits. The sum is negligible.

This proves the claimed uniformity. Exclusions of negligible total area can be made after using the full passing relation for the upper bounds of (22.2).

For the later prime estimates, take dyadic $Z=2^\ell$ with $Z\ge L^{0.1}/2$ and $Z<W^5X$, and $V=Z/W^5$. Among passing pairs discard any with fewer than $t\mu(V)-2W^{2/3}$ allowed hits up to any such $V$. These tests use only $O(W)$ prefixes. In the Poisson model conditional on passage the count is binomial of parameters $j,\mu(V)/\mu$ for $\mu>0$, with mean at least $t\mu(V)-1$. A Chernoff bound gives probability $O(\exp(-c_1 W^{1/3}))$ per failure since $j=O(W)$. The case $\mu=0$ is vacuous. Summing the two-interval estimates proves that the total loss is $o(\omega_t n^2)$ uniformly for the choice of sides.

## 3. The remaining large primes

For $e^X<p'\le Y$ off $S_0$, write $J_{p'}$ for the number of hits at degree-one ideals over $p'$, with zero contribution from zero displacement. For the preliminary survivors passing both the exact count and the prefix tests, with indicator $B$, we claim
$$
       \sum_{p'}\mathbb E[BJ_{p'}]\le \omega_t(\eta W+o(W)).       \tag{3}
$$
The expectation here is uniform on the full square. The restriction to preliminary survivors is part of the definition of $B$, so there are no repeated hits on its support. Put $\tau_{p'}=\log(Y/p')$ and use $P(t)<0.58$ on the indicated interval of $t$. As in §25.5, the range $\tau_{p'}<L^{0.1}$ costs $O(d L^{-0.9}+e^{-\lambda_{\rm ar}/3})=o(\omega_t)$ by (25.2) without imposing the tests, where $\lambda_{\rm ar}=R^{0.07}$.

When $\tau_{p'}\ge W^5 X$ use the exact pass test up to $X$. Otherwise for $Z\le\tau_{p'}<2Z$ in the remaining range take the prefix $V=Z/W^5$ from §2 and impose no avoided hits there, with the allowed count between $t\mu(V)-2W^{2/3}$ and $j$. In either case multiply the corresponding upper polynomial of §2 by $J_{p'}$. This time use (25.2) on the full square, including diagonal agreements when evaluating monomials. Each monomial uses distinct rational primes, the largest being $p'$, and its product is at most $Y$ by the $W^5$ slack and degree $O(W^3)$. Thus each ideal product has total coefficient at most $2^{O(W^3)}$ even after summing over $p'$ and all allowed counts. The resulting aggregate error is negligible.

We justify this upper bound in the presence of repeated hits or the diagonal. For an even avoidance degree $b$, the upper polynomial on the remaining rational primes is nonnegative if at least $3b$ such primes are hit. Indeed its elementary symmetric sums are nondecreasing up to degree $b$ since a term of degree $i-1$ can be extended in at least $3b-i+1$ ways by a factor at least one, counting each extension at most $i$ times. Consequently a negative contribution can occur only with at most $3b+j$ hit primes in the tested range. Its absolute value before multiplying by $J_{p'}$ is then at most $(1+d)^{O(b+j)}$ by expanding over those primes. With no repeated hits the polynomial is already a valid upper bound. Over nonzero pairs with repetitions the total negative error is therefore bounded by
$$
 (1+d)^{O(b+j)} O(dH_*)e^{-R^{0.4}/2},
$$
using the norm to bound $\sum_{p'}J_{p'}$. The diagonal costs at most $(1+d)^{O(b+j)} dY/n$ in negative error, negligible by the definition of $Y$ and (21.1). This proves the required comparison with the reciprocal model.

For the full test, the model costs $\omega_t+O_C(L^{-C})$ per unit reciprocal weight by §2. The sum of those weights is at most $\log((\log Y)/X)+O(1)\le\eta W+O(1)$ by (23.1). For a prefix the model probability is at most
$$
 \exp\big(-P(t)\mu(V)+O(W^{2/3})\big)+O_C(L^{-C}).
$$
Indeed use the exponential moment $(2t)^{J_{\rm allowed}}$ for the lower count and zero avoided hits. The combined Poisson moment equals $\exp((t-1)\mu(V))$. By (23.1) on the omitted interval this bound is at most
$$
 \omega_t \exp(O(W^{2/3})) (XW^5/Z)^{P(t)}+O_C(L^{-C}).
$$
The weight of the dyadic interval is $O(dZ/L)$ by prime counting as in §25.5. Summing the geometric series, using $P(t)<1$, costs $O(\omega_t d\, e^{O(W^{2/3})} XW^5/L)=o(\omega_t)$ since $\eta>0$ is fixed. This proves (3). Removing pairs with more than $10\eta W$ such hits therefore loses at most $(1/10+o(1))\omega_t n^2$.

## 4. Restricting the marks

Before choosing sides, use a least-conflicted reference for each length as in [start §2](start.md). Among the marks restrict to $J=j$ and at most $10\eta W$ further hits as in (3). With area $\alpha$ we still have $q\ll R^{0.09}$. Use the group and label comparison of [path marks §2](../next/pathmarks.md), now with at most $2^{j+10\eta W}$ labels per length and group.

We check the change in that note's large-product estimate. Drop the hits up to log prime $R^6$ and denote the remaining count and mean by $J'$ and $\mu'$. On product sets of side sizes at least $ne^{-R^3}$,
$$
  \mathbb E[t^{J'}]\le e^{-(1-t)\mu'}+O_C(L^{-C})
$$
for the eligible pairs, counting excluded pairs with weight zero. This is the relaxed sieve of [the first sieve §3](../direct-sieve.md), with independent thinning probability $1-t$ per hit in (25.5). The symmetry and generation checks are unchanged. In particular the omitted mean is at most $5\log R+O(1)$ by (23.1). Since $J'\le j$ on the marks in question, their density on such products is
$$
 \ll t^{-j} e^{-(1-t)\mu'}+O_C(t^{-j}L^{-C})
 \ll R^{5(1-t)}e^{-I(t)\mu}.
$$
The different-group part has normalized norm $O(R^{1/2})$ by the radial deletion and the short-range motion bound. For the same-group part multiply the last density by $O(R^3)$ and the number of labels, as in the path proof. Thus the grouped matrix divided by $n$ has norm bounded by
$$
 D\ll R^{1/2}+R^{11/2}
       \exp\big((th-I(t))\mu+10\eta hW\big).                 \tag{4}
$$
The second term dominates since $th-I(t)>0$ for $1/2\le t\le4/5$.

By the two-edge stationary bound of [path marks §1](../next/pathmarks.md), $\alpha^4\ll L^{-g}q D$ unless $\alpha n<L$, already negligible. Consequently
$$
 \alpha^4 e^{4I(t)\mu}
 \ll L^{-g+5.59a+10\eta h}\exp(G(t)\mu).
$$
It suffices that
$$
                 g> G(t)+5.59a+10\eta h.                      \tag{5}
$$
Indeed $\mu\le W+O(1)$, so $\alpha\ll e^{-I(t)\mu}L^{-\epsilon}$ for some fixed $\epsilon>0$. Multiplication by $2^{-j}$ and (2) show that these marked pairs have expected passing area $o(\omega_t)$. Fix a choice attaining this bound. The prefix and further-hit losses are uniform in that choice. Preliminary exclusions cost $o(\omega_t)$. The retained family now has $\gg\omega_t n^2$ segments with the original common rotation list and at most $2^{10\eta W}\le R^{0.04}$ labels per length, since the allowed side at every prime is fixed. This only uses the uniqueness and allocation checks of §25.6.

The same calculation permits two other inputs from [entry](entry.md).

* With a two-bridge connector and the projected upper bound of exponent $g$, use $\alpha^{4(1+\delta_1)}\ll L^{-g}qD$ as in [branching §2](branching.md), for arbitrarily small fixed $\delta_1>0$. This invokes just the connector derivation of (2) there, not the ensuing estimates using $\Delta$. The rectangle selection in [the repeated list §1](../next/longer.md) works for any such loss, independently of $r$. The strict margin in (5) absorbs $4\delta_1 I(t)$ by choosing $\delta_1$ small enough.
* With only $O(n/L^d)$ distinct distances, Cauchy–Schwarz gives $\alpha^2\ll q L^{-d}$. Thus $d>2I(t)+0.09a$ suffices for mark removal. Compression is unchanged when $d>0.1$.

## 5. Exact endpoint and numerical choices

Take $a=10^{-16}$ and $t=1/2+2\cdot10^{-9}$ for the star. Since $P(1/2)=1/2$, $P'(1/2)=0$, $P''(t)=1/t\le2$, we have
$$
 P(t)\le 1/2+4\cdot10^{-18}.
$$
By (2) and $\mu\le(1-a-\eta)W+O(1)$, this implies $\omega_t\sqrt L\ge R^{0.4}$ eventually. Also $G(1/2)=3/2-h$, $G'(1/2)=-2h$, $G''(t)=3/t\le6$, whence
$$
 G(t)+5.59a+10\eta h < 3/2-h-10^{-9}.
$$
Thus (5) holds throughout the claimed range. For $r=h+10^{-9}$ the connector variant may for example take $\delta_1=10^{-10}$. In particular this improves the three-bridge conclusion of [branching](branching.md) with the same precautions about outer components.

The exact hit relation satisfies the first upper bound of (22.2) by §2 here. All remaining product upper bounds in (22.2) and [the modified box construction §1](../improve.md) follow even from the trivial bound, since $1/\omega_t\le R^{O(1)}$ for fixed $a$. The constant exponent may depend on $a$, which is allowed in those applications. Use $V=R^3$ for the full rotation list and the unaltered height deletion in [the first sieve §5](../direct-sieve.md). The latter error beats every fixed power even after dividing by $\omega_t$. The construction and iteration of [the continuation](after.md) now apply, since only positive retention is needed in the first construction. All later tests retain their own parameters. This proves conclusion 1 under the cited hypotheses.

The same observation improves tests A and B of [entry](entry.md) for a fixed $k\ge3$. In that application set $a=10^{-17}/(k+1)$ and $t=1/2+0.2\sqrt a$. The $\omega_t\sqrt L$ condition again holds. Test A may use $d>1-h-0.1\sqrt a$ since $I'(1/2)=-h$ and $I''\le2$. Test B may use $g>3/2-h-0.1\sqrt a$, by the bound for $G$ above and arbitrarily small connector loss. The previous compression inequalities remain valid at these exponents. This changes neither the required shape of the contracted tree nor the reductions leading to the tests.

## 6. Tradeoff before a box

In (1) choose $a$ sufficiently small for (5), the compression conditions and the strict margin at $3P(t)$. We need a product estimate with loss $R^{O(1)}$ whose exponent is now **independent** of $a$. In the small-discriminant case discard passing pairs with more than $10\log R$ hits at $R<\log p'\le R^6$. This costs $o(\omega_t n^2)$ by §2 with one additional prefix. Indeed the conditional binomial mean is at most $t(5\log R+O(1))$ by (23.1), so Chernoff suffices. The case $\mu=0$ has no hits.

For subsets of sizes at least $ne^{-4R^3}$ drop the tests up to log prime $R^6$ in estimating the remaining weight from above. The new relation still requires zero avoided hits on the remaining interval and between $j-10\log R$ and $j$ allowed hits there. The exact-count proof of §2 applies with the relaxed sieve parameters of [the first sieve §3](../direct-sieve.md), using $s=4R^3$, $\lambda'=R^5$ and degree $2\lceil W^3\rceil+10$. In particular the repetition error on a product is bounded using $\exp(8R^3-R^6/2)$ times the same norm factor. The model mean of all remaining hits is $\mu'\in[\mu-5\log R-O(1),\mu]$. As in §3 use the moment $(2t)^{J'}$ and no avoided hits. The model probability is at most
$$
  \exp\big((t-1)\mu'-(j-10\log R)\log(2t)\big)
  \ll e^{-P(t)\mu}R^{5(1-t)+10\log(2t)}
  \ll \omega_t R^{10}.
$$
Here the factor $(1+\mu)^{1/2}$ is $R^{o(1)}$ and $5(1-t)+10\log(2t)<8$. This bound holds after all restrictions. For large discriminant the trivial estimate with $\omega_t$ replaced by one suffices.

The single common list and this product bound give, for the same-color comparison counts $D(x,x')$ of the survivors,
$$
      \mathbb E (D/(n\omega_t))^3\ll R^{39}
$$
by [the selected-pair estimate §§2–3](../improve.md) with $v=R^3$ and $M=O(R^{10})$. For tiny products the trivial product bound gives the hypothesis $R^{C_0}\omega_t n^{1/10}(bc)^{19/20}$, possibly with $C_0$ depending on $a$. That dependence occurs only multiplied by an exponential saving in $v$ and does not affect the power $39$. Three identical arms and [the continuation §1](after.md) give
$$
 N_\star\gg n^3\omega_t^3 R^{-39.12}
       \gg n^3 L^{-3P(t)-39.12a}(1+W)^{-3/2}.
$$
For $39.12 a<p-3P(t)$ this contradicts the assumed upper bound, giving the divergence claimed in conclusion 2. For the examples use $t=0.577$ and $0.65$, respectively. At $t=0.65$, $G(t)<2/3$ and $3P(t)<0.9+2/3$, proving the assertion throughout $r\ge0.9$.

The count $j$ always refers to the first sieve. No inference here says that arbitrary configurations have the required number of high pins, or that entering the height-compressed regime is automatic.
