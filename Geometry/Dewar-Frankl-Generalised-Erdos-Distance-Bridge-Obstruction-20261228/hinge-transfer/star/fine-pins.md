# Near-sharp pins at the small scale of the box iteration

**Proposed argument.** Assume the steps of [Price v1](https://hexagonmath.org/pdf/2612.03581v1) specified in [box localization](box-local.md) through §31, the high-test estimates there, and the input $\Phi(M)\gg(\log(2M))^{-C_{\rm p}}$ of the [weighted lemma](weighted.md). Section numbers above 10 refer to Price.

Work after (30.1) and the change of units at the start of §31. Here $n$ is the new size, $L=\log(2n)$, $T$ the relabeled box parameter, $R=T^a$ with $a=10^{-4}$ and $X=T^{100}$. Let $U=P-P$ and use the box field $K$ with $d=[K:\mathbb Q]\le(\log T)^{3/2}$. The collinear case is elementary. Choose before §30
$$
 0<\sigma<1/100,\quad Q=R^\sigma,\quad Z=Q^{0.02},\qquad
 0<\nu\le a\sigma/10^8,\quad 0<\xi<\nu/10^6 .
$$
All exponents are fixed. Use (5.3) in §31.1 with these smaller $\nu,\xi$, since (30.1) is available for any fixed $\xi>0$, giving (31.1) with $T^{\nu/100}$. We claim that for every $A\subseteq P$ with $m=|A|\ge n/Q$,
$$
 \sum_{x\in A} D_x(A)\gg m^2/(\sqrt L\,Q^B),\qquad B=3+C_{\rm p}. \tag{1}
$$
There is no lower bound on $T$ in terms of $\log L$. Even errors exponentially small in $Q$ relative to the *whole* square could be too large.

## 1. Common estimates

Write $\omega_{\rm h}$ for the high product of §27 with cutoff $X$. Use that test and the exclusions of §§27.1 and 31. Use $P_*=Q$ or $Z$ in place of $R$ in §§31.2–31.3 without changing $X$ or the long indices in §31.1. Indeed $P_*=T^{a_*}$ with $a_*\ge0.02a\sigma$ and $\nu\le a_*/10^5$. Thus $T^{\nu/100}\le P_*^{10^{-7}}$, $b'=\lceil T^{\nu/16}\rceil\le P_*^{0.005}$, $|S_0|\le\exp(P_*^{0.01})$ and $d=P_*^{o(1)}$. The factorials in (31.4) beat the representation cost since the selected counts have powers strictly above $\nu/100$ in $T$. In (31.5) the frozen-width cost has log $O(P_*^{0.05}T^{\nu/100})$, and the error in (26.5) absorbs the congruence lists. In §31.3 the log of every tested product is still at most $T^{105}$, so (26.7) applies. The losses remain $O_D(\omega_{\rm h}n^2 T^{-D})$ for every fixed $D$. Use both orientations.

We use [the counting device (4)](box-four.md) only for $W=U\cap u^{-1}U$. Its subgroup argument applies to all nonzero scalars, as does [the overlap bound (2)](weighted.md). We can remove every high-passing edge whose displacement belongs to one of these sets whenever the list has size at most $\exp(T^{108})$ and
$$
 \sum_u |U\cap u^{-1}U|\le n e^{-P_*^\delta}
 \quad(\delta>0\text{ fixed},\ P_*^\delta\gg T^{2\nu/100}). \tag{2}
$$
Indeed the main term carries $\omega_{\rm h}T^6\exp(O(T^{\nu/100}))$ using (31.1) for the doubling exponent in (4). The error after summing is negligible by $T^{112}\gg T^{108}$. The loss is again $O_D(\omega_{\rm h}n^2 T^{-D})$.

## 2. Small discriminant

Suppose $\log D_K\le Q^{0.1}$ and use $P_*=Q$. At primes off $S_0$ with $Q^{0.1}<\log p\le X$ avoid one member of each exchanged degree-one pair. In the band
$$
                    Q^{0.1}<\log p\le Q^{0.6}
$$
avoid every degree-one ideal, including self-conjugate ones. Write $\omega$ for the total product, including the high test. Applying (23.1) first above $Q^{0.6}$ with the half sum and then on the band with the full sum gives
$$
 \omega\gg \sqrt{Q^{0.6}/L}\,Q^{-0.5}
         =Q^{-0.2}/\sqrt L,\qquad
 \omega_{\rm h}/\omega\le T^{O(1)}.                          \tag{3}
$$
The discriminant hypothesis is used at the lower endpoint. Count each included ideal just once.

Section 32.3 gives $\gg\omega m^2$ passing pairs on $A^2$ before exclusions. Here the Bonferroni argument allows any list of distinct degree-one ideals. In (32.4) the upper bound is now $\exp(-Q^{0.1}+O(\log T))$. The Gram argument uses exactly the long indices of §31.1 with log modulus at most $2((\log T)^3+3)X<T^{105}$. The cost of passing to $A$ and to the chosen representations is at most $Q\exp(O(T^{\nu/100}))$. The high-polynomial replacement error in (26.7) is negligible by (3). The preliminary exclusions and diagonal cost $o(\omega m^2)$. By §31.3 there are no remaining hits of any degree in the band.

For each retained difference $v$ take as key $J$ its vector of relative orders off $S_0$ above $\log p>Q^{0.6}$. Any two retained differences $v,w$ with the same key, **even at different lengths**, have ratio on one joint list of size $\le\exp(Q^{0.15})$. Indeed their orders agree also in the band. Use (31.6) through $Q^{0.1}$ including $S_0$, and the unit-bin count of §27.2. The latter uses only the archimedean bounds on the two displacements, so costs $\exp(O(d\log T+d^2))$ per fixed ideal. Remove the scalars on this list of height above $Q^{0.25}$ by (2), using the progression of log length at least $T^{110}$ and the overlap bound. The exponent saving before summing is $\gg Q^{0.25}/d$, sufficient for (2).

Use the surviving undirected edges in each layer $J$. By [weighted §3](weighted.md), every completed pair carries the same $J$, and the local sets have size at most $\exp(Q)$. There are $O(1)$ keys at a given length. Indeed the avoided side and the higher-degree exclusions on **one seed** force all orders above the cutoff up to log ideal norm $\theta L$. Higher-degree primes for $\log p\le X$ are handled by §31.3 and the rest by §27.1. The remaining allocations have bounded count by §27.2. An added pair need not pass through the band itself, since only the orders in $J$ are used to count keys. Apply (1) of the weighted lemma with no exceptional incidences, then (3). This gives (1) above.

## 3. Large discriminant

Suppose $\log D_K>Q^{0.1}=Z^5$. Use $P_*=Z$ with just the high test. Its density $\omega_{\rm h}\gg1/\sqrt L$ supplies $\gg\omega_{\rm h}m^2$ ordered edges of $A$ by (26.5). Keep the vector $J_{\rm h}$ of all relative orders over $\log p>X$, which takes $O(1)$ values at a fixed length on survivors of §27.1, as in §27.2.

Apply §32.2 at scale $Z$. For equal lengths and equal $J_{\rm h}$ the sum of overlap sizes for rotations with $\log Q(u)\ge Z$ is at most $n e^{-Z^{0.4}}$, where $Q(u)$ denotes the denominator norm off the set in that section. Indeed $Z^{0.8}<\log D_K\le T=Z^{1/a_*}$, $b'\le Z^{0.005}$, and $\log Q(u)\le T^{105}$ is polynomial in $Z$. The saving $\exp(-Z^{0.5})$ of (23.3) absorbs the log cost $O(Z^{0.13}+d\log T+T^{\nu/100})$ of grouping and the parameter count. These rotations are among the high list of §27.2. Apply (2) to remove their source edges. For the remaining at most $\exp(Z^{1.1})$ rotations, remove those with $h(u)>Z^2$ by (2) and the overlap bound. Thus all residual comparisons at equal lengths and equal $J_{\rm h}$ have ratios in a proper subfield $F$ of $K$. In detail take $F$ generated by these ratios. As in [coarse pins §4](coarse-pins.md), the discriminant of the field they generate has logarithm $O(d^2 Z^2+d\log(2d))<Z^5$ by a monomial basis in integral multiples of the generators.

Use as key the pair consisting of $J_{\rm h}$ and the affine $F$-line of the edge. For any two seed differences along that line with equal $J_{\rm h}$, every relative order off $S_0$ in $Z^{0.1}<\log p\le X$ agrees by [weighted §3](weighted.md). This uses §31.3 and exclusion of the ramified primes in $S_0$. Hence the ratios of these differences are on a list of size $\le\exp(Z^{0.15})$ by (31.6) and the unit-bin count. Remove those of height above $Z^{0.25}$ by (2). This last deletion is needed to keep $J_{\rm h}$ unchanged under completion.

The local sets have size at most $\exp(Q)$ and each added pair determines its key, by [weighted §3](weighted.md) with $Y=X$. It passes the high test. A generated pair failing the preliminary or scalar exclusions can be charged individually to an exceptional incidence. The total cost $O_D(\omega_{\rm h}n^2 T^{-D})$ is negligible against $\omega_{\rm h}m^2Q^{-C_{\rm p}}$. For the others there are $O(1)$ keys per pin and length. Indeed $J_{\rm h}$ has boundedly many choices, and at one pin all retained edges of a given length and vector lie in a single affine $F$-line by the rotation restriction. Now (1) of the weighted lemma proves (1) in this case too.

Neither case proves sharp pins when $Q$ grows. The freedom to take any sufficiently small **fixed** $\sigma$ will be used for [all bridge trees](all-trees.md).
