# Pinned circles carrying rotations of limited height

**28 December 2026 · Proposed proof for independent review**

[Plane guide](README.md) · [Quantitative pins](quantitative-pins.md) · [Radial lines](radial-lists.md) · [Checks](check_light_rotations.py) · [Output](light-rotations-results.txt)

## 1. A height-sensitive tail

Let $P$ be $n\ge2$ distinct sites in the complex plane and $L=\log(2n)$. Take a number field $F\subset\mathbb C$ of degree $d$, and a real $H\ge0$. Use absolute **logarithmic** Weil height $h$. For each pin $x$, partition the other sites into groups, each on one circle centered at $x$. The partition can be different at every pin. Require that inside each group
$$
              u_x(y,z)=\frac{z-x}{y-x}\in F,\qquad h(u_x(y,z))\le H
                                  \quad\text{for every }y,z.
$$
The original sites may be transcendental. Write $k(x,y)$ for the size of the group at $x$ containing $y$. Define
$$
     \Lambda=d(1+H),\qquad B=\log(2+L/\Lambda),\qquad
             T(\Lambda)=\sqrt\Lambda\,B .
$$

**Claim.** There are absolute constants $C,c>0$ such that, for a uniform ordered pair of distinct sites,
$$
             \boxed{\Pr(\log k(x,y)\ge a)\le e^{-ca}
                     \qquad(a\ge C T(\Lambda)).}                          \tag{1}
$$
One can always take the smaller of $T(\Lambda)$ and $\sqrt L$, using [Quantitative pins](quantitative-pins.md) (QP) for the latter. In fact (1) improves the threshold whenever $\Lambda=o(L)$, in the sense that $T(\Lambda)=o(\sqrt L)$ there. We use QP and its inputs as proposed proofs. In particular we use the arithmetic identities of OpenAI, [*The weak pinned planar distance theorem*](https://github.com/openai/math/tree/adc7f1241b42e322a6451854ab7e4b4c146bf78a/preprints/The-weak-pinned-planar-distance-theorem-September-23-2026/build/sections) (WP).

Here is an application with **no given partitions**. Put $\rho=n^{-2}\sum_x D_x(P)$, using positive distances. Draw $x,y$ as above and then a uniform site $z$ at the distance $|y-x|$ from $x$. For $0<\delta<1$ we obtain
$$
        \Pr\big(u_x(y,z)\in F,\ h(u_x(y,z))\le H\big)\ge\delta
                   \quad\Longrightarrow\quad
               \rho\ge \exp(-C_\delta T(\Lambda)).                       \tag{2}
$$
In §5 we remove the choice of field for a test of degree and Mahler measure. In particular, probability at least $\delta$ on a single list of at most $\exp(c_\delta\sqrt L)$ rotations already implies $\rho\ge\exp(-O_\delta(L^{1/4}\log(2L)))$ for sufficiently small $c_\delta$.

The earlier individual height estimates from [Effective lines](effective-lines.md) and [Dilate height](dilate-height.md) recover coordinates from frequently occurring rotations. [Radial lines](radial-lists.md) (RL) gives strong low-height bounds by counting possible rotations. Here we use the entropy of the distribution of orders **within** a group. At a finite place the two coordinates have opposite order changes, and the cost of losing a fraction of a group integrates to binary entropy. To use this we keep even the original very large cells, where comparing two distinct-pair laws gives exact cancellation.

## 2. A maximizing subset in the field

First apply an $F$-linear map from the span of the sites over $F$ to $F$, nonzero on all distinct-site differences. Such a map exists by avoiding finitely many proper hyperplanes over an infinite field. It preserves all the required rotations by linearity. Thus we may take the sites in $F$, with the same prescribed groups even when new ties appear. Under passage to a subset intersect each surviving pin's groups with that subset and drop empty intersections.

Suppose (1) fails for every choice of constants. As in QP §2, taking $C\to\infty$ and $c\to0$ gives a sequence with
$$
     a/T(\Lambda)\to\infty,\quad a\le\log n,\qquad
     \eta=\Pr(\log k(x,y)\ge a)>0,\qquad \log(1/\eta)=o(a).
$$
In particular $a\to\infty$. Put
$$
    \sigma=\sqrt{(1+\log(1/\eta))/a}=o(1),\qquad
    G(m)=\frac{a}{4B}\log\left(1+\frac{\log m}{\Lambda}\right),\qquad
    w_m(k)=\big(\exp(\sigma(\min(\log k,a)-a/4-G(m)))-1\big)_+ .
$$
Here $G(m)\le a/4$ for $2\le m\le n$. Choose a subset $Q$ of $m\ge2$ sites maximizing the mean $d_0$ of $w_m(k_Q(x,y))$ over ordered distinct pairs within the subset. Use $k_Q$ for the sizes of the restricted groups. We have $d_0\ge\eta(e^{\sigma a/2}-1)\to\infty$ and $m>e^{a/4}$. For $2\le s\le m$ the gain function satisfies
$$
                    G(m)-G(s)\ge
             \frac{a\log(m/s)}{4B(\Lambda+\log m)}.                       \tag{3}
$$

Use QP's notation with $\alpha$ uniform on $Q$, $\pi$ uniform on its ordered distinct pairs, $q=\pi w_m(k_Q)/d_0$. Both pair laws are uniform on the targets of each positive-mass group $e$ given the pin and group. Write $\mu_e$ for that uniform law, $x_e$ for the pin. For $C\subseteq Q$ let $p_C(x,y)=\mu_e(C)$ on the group of $(x,y)$, and
$$
           J_\nu(C)=\mathbb E_\nu 1_{\{x,y\in C\}}\log(1/p_C(x,y))
$$
for $\nu=q,\pi$, with zero contribution off $C^2$.

The deletion estimate QP (3) holds with $\xi=2\sigma$,
$$
              \zeta=q_X+q_Y-2(1-\xi)\alpha\ge0,\qquad
                              \|\zeta\|_1=2\xi .
$$
Indeed $G$ is increasing and deletion of any site costs at most $\sigma(1+w_m(k_Q))$ in further weight in its one affected group at each other pin. The proof only compares subsets. On $C$ of size $s\ge2$ use (3) in the same exponential comparison as QP (4)–(4a), obtaining
$$
 \begin{aligned}
    (1+\sigma (G(m)-G(s)))q(C^2)
           &\le \pi(C^2)+\sigma(J_q(C)+J_\pi(C)/d_0),\\
   q\{x,y\in C,\ p_C(x,y)\ge u\}
           &\le 2u^{-\sigma}\pi(C^2)\qquad(0<u\le1).
 \end{aligned}                                                           \tag{4}
$$
In particular the second inequality holds on every random restriction used in QP. There is no need to merge groups on equal circles.

## 3. The scale and the entropy cost

Use QP §3 in a number field containing $F,\bar F$ and $\mathrm i$. Write $Z_1(x)=x,\ Z_2(x)=\bar x$ and $i_j(x,y)=-\log|Z_j(x)-Z_j(y)|_v$ at a place $v$. The depths $d_j$ of sharing in the two nested hierarchies equal $i_j$ at finite places, and have the WP grid errors of common mean and absolute exponential tail at complex places. The raw sum $i_1+i_2$ at a pin is constant on each of its groups. Use $\langle\cdot\rangle$ for expectation over grids summed with normalized product-formula weights over places.

As in QP let $\mathcal I$ sum over both coordinates and cells, integrate over the levels and apply $\langle\cdot\rangle$, replacing each giant (a cell of mass greater than $1/2$) by its complement and counting multiplicities. Keep $W_2=\mathcal I(\pi(C^2))$, $A$ the integrated mass of the complement occurrences, $W=W_2+A$ and $I_\nu=\mathcal I(\nu(C^2))$. Write $S^*(x)$ for the averaged time of $x$ outside the giant while one exists, summed over the two coordinates. QP (5)–(7) hold unchanged. In particular
$$
 \begin{aligned}
         I_q&=W_2-2\xi A+\sum_x\zeta(x)S^*(x),\\
        \mathcal I(J_\nu(C))&\ll I_\nu+W+1 .
 \end{aligned}                                                           \tag{5}
$$
For clarity, the proof of the second bound needs only the retained-fraction estimate in (4), the uniform laws within groups, and the constant raw sum for opposite-coordinate transfers. The sets $H_y(C)$ in the thinning argument are still increasing in $C$ because we intersect each fixed group with $C$. A pair still specifies a unique group. We will also use the estimate there that the integrated mass for $l<\log(1/p_C)\le l+1$ is $O(e^{-c_1 l}(I_\nu+W+1))$ for integers $l\ge1$. Integrating (4) on the transformed cells and dropping the nonnegative gain gives $I_q\ll W+1$, hence
$$
                   \sum_x\zeta(x)S^*(x)\ll\sigma(W+1).                   \tag{6}
$$

### Field size forces a lower bound on the scale

Uniformly in the field,
$$
                              \log m\ll d(W+1).                            \tag{7}
$$
In fact take uniform distinct $x,y\in Q$ and an independent uniform $z\ne x$ given $x$. The expected absolute logarithmic height of $(z-x)/(y-x)$ is at most $W+O(1)$ by the product formula. To see this, twice the height is the place sum of $|i_1(x,y)-i_1(x,z)|$. Pass to $d_1$ with bounded mean error, then use QP (5). The common level and the time outside the giant of $x$ cancel. The two overlap terms have total mean at most $2W_2$ and the two remaining times outside the giant at most $2A$. Fix some $x,y$ for which at least half the $z$ give height $O(W+1)$. Their ratios are distinct in $F$.

Here are the counting details. In a specified field of degree $d$ the number of elements of height at most $R\ge0$ is at most $\exp(O(d(1+R)))$. Each denominator ideal has norm at most $\exp(dR)$. The number of such ideals is at most $\exp(2dR)\zeta_F(2)\le\exp(2dR)\zeta_{\mathbb Q}(2)^d$ by the Euler factors. For each ideal $\mathfrak d$ there are $N\mathfrak d$ cosets of the integers of $F$ in $\mathfrak d^{-1}$. At the archimedean embeddings use boxes $|z_v|\le 2^{j_v}$ with nonnegative integers $j_v$ and $\sum_v j_v\le d(1+R/\log 2)$. There are $\exp(O(d(1+R)))$ choices by counting compositions. Each box can be partitioned into at most $\exp(O(d(1+R)))$ sets of diameter less than one in every real or complex coordinate. Two distinct members of a coset cannot share such a set, since their difference would be a nonzero algebraic integer of absolute norm less than one. This proves the count and (7), including when the fields vary.

### Using all original cells

Now use $\mathcal I_0$ for the same operation as $\mathcal I$ with the **original** partitions, keeping giants and omitting their complementary occurrences. Unlike $I_q$, the integrated original overlap itself can be infinite. For a difference of pair laws we have the exact identity
$$
                         \mathcal I_0(q(C^2)-\pi(C^2))=0 .                \tag{8}
$$
Indeed at a fixed place, coordinate and realized hierarchy, the difference vanishes on both the whole-set and singleton rays. Integrating gives the difference of the two mean depths $d_j$. Their place and grid averages coincide by the product formula and the common error mean. At fixed $m$ only finitely many finite places contribute and the grid depth range has finite first moment as in WP.

We claim the improved estimate
$$
        \mathcal I_0(J_\nu(C))\ll
           (H+1)\log\left(2+\frac{W+1}{H+1}\right)
                       \qquad(\nu=\pi,q).                                \tag{9}
$$
First the exponential estimate on the logarithmic bins after (5) still holds for $\mathcal I_0$, in units of $W+1$. At each giant $C$ and on the indicated bin, set $p=\mu_e(C)$. Then $p\log(1/p)\ll (l+1)e^{-l}(1-p)$ for $l\ge1$. The integral of the group average of $1-p$ at giants is the $\nu$-target mean of $S^*$, at most $I_\nu+2A$ by QP §3. Thus the large-log tail costs $O(e^{-c_2 l}(W+1))$ for some absolute $c_2>0$ after summing the bins from $l$ onwards.

For the rest use
$$
          \mathcal I_0\left(\mathbb E_\nu
                   1_{\{x,y\in C\}}(1-p_C(x,y))\right)\ll H+1.            \tag{10}
$$
At fixed group, coordinate and level $r$, only the source cell matters and its group mass is
$$
                 p_j(r)=\Pr_{y\sim\mu_e}(d_j(x_e,y)\ge r).
$$
The contribution is $p_j(r)(1-p_j(r))$. Its integral is half the expected absolute difference of the two depths for independent $y,z$ from the group, by integrating the interval between those depths. On replacing $d_j$ by $i_j$ the mean error over places and grids is bounded. For the first coordinate twice the height of $u_{x_e}(y,z)$ is the place sum of the absolute raw differences, and the second coordinate uses its inverse. This proves (10). At a finite place $p_2$ is, up to reversal, translation of levels and endpoint ties, $1-p_1$. The sum of the two contributions to (9) there thus integrates $-p_1\log p_1-(1-p_1)\log(1-p_1)$, with $0\log0=0$.

On $\log(1/p)\le l$ one has $\log(1/p)\le (1+l)(1-p)$ for $l\ge0$, by $e^t\ge1+t$. Use (10) here and choose $l$ a sufficiently large constant times $\log(2+(W+1)/(H+1))$, rounded up. The tail bound proves (9). We also have $\mathcal I_0(J_\nu(C))\ll W+1$, since $p\log(1/p)\le 1-p$ handles the entire giant contribution.

## 4. Applying the gain

Integrate the first inequality in (4) on original occurrences of size at least two. The gain is zero for whole-set cells. By (8)–(9) this gives
$$
 \mathcal I_0\big((G(m)-G(|C|))\,q(C^2)\big)
             \ll (W+1)\min\left(1,\frac{\log(2+v)}{v}\right),
                          \qquad v=(W+1)/(H+1),                           \tag{11}
$$
with integrand zero below size two. For $U$ the $q$-overlap on **actual** cells with $\alpha(C)\le r_0=e^{-a/32}$, (3) implies
$$
           U\ll \frac{B(\Lambda+\log m)}{a^2}
                  (W+1)\min\left(1,\frac{\log(2+v)}v\right)
            \ll \frac{\Lambda B^2}{a^2}(W+1)=o(W+1).
$$
Indeed $(\log m)/\Lambda\ll v$ by (7). For $(\log m)/\Lambda\ge1$ use that $\log(2+v)/v$ decreases, and $\log(2+(\log m)/\Lambda)\le B$. For smaller ratios the minimum is at most one.

On the transformed nonsmall occurrences integrate (4) without its gain. The result is $I_q$ on these occurrences bounded by the uniform overlap there plus $O(\sigma)(W+1)$ by (5). On small complements one must still control $q(C^2)$. For these use (4) itself, with (5) and $\pi(C^2)\le r_0\alpha(C)$, giving a bound $r_0 A+O(\sigma)(W+1)$. Thus the **whole** small $q$-overlap is $o(W+1)$. By (5) the uniform small overlap is also $o(W+1)$, exactly QP (9).

This is sufficient for the remainder of QP. In detail, (6) gives QP (9a) by the off-diagonal averaging there. With $K=e^{a/16}$ we have $Kr_0\to\infty$ and $e^{\sigma a}K/(d_0(m-1)r_0^2)\to0$. The variance argument QP (10)–(12) applies to the uniform group laws and the layers of incoming weights, which are bounded by $e^{\sigma a}$. The unbounded-scale argument uses the log integral (5), variance and the fractional linear identity on each group. The bounded-scale argument uses the same variance bounds and the same identity. Both require only that all targets in a group have one positive distance at their pin. The weight depends just on the group size, so none of the conditional uniformity is lost. Both alternatives give contradictions as there, proving (1).

## 5. Consequences for the uniform experiment

### Successful partners do not need to form groups in advance

On each circle of size $k$ join any two targets when their rotation belongs to $F$ and has height at most $H$. Include loops. This relation is symmetric. Repeatedly choose a vertex with most neighbors among the remaining vertices and remove it together with those neighbors as one group. Pairwise rotations in a group have height at most $2H$ and are still in $F$, by taking quotients. A removed group of size $s$ accounts for at most $2s^2$ ordered successful pairs removed at this step, since each of its members has current degree at most $s$.

Write $g$ for the new group size at a sampled arm. The total success probability is bounded by $2\mathbb E(g/k)$. By (1), for $a\ge C' T(\Lambda)$ it is at most
$$
             2e^{-ca}+2e^a\mathbb E(1/k)
                      =2e^{-ca}+2e^a\,n\rho/(n-1).                        \tag{12}
$$
Here doubling $H$ increases the threshold by at most an absolute factor. This proves (2).

### Individual degrees and Mahler measures

We use [Angle cells](angle-cells.md) via RL (8), with its hypotheses on the ordinary uniform experiment. For any integer $d\ge1$ and real $R\ge0$, a hit may now mean
$$
          e(u)=[\mathbb Q(u):\mathbb Q]\le d,\qquad
                \log M(u)=e(u) h(u)\le R ,
$$
with transcendental rotations excluded. Then
$$
          \Pr(\mathrm{hit})\ge\delta
               \quad\Longrightarrow\quad
         \rho\ge\exp\big(-C_\delta T(d+R)\big).                            \tag{13}
$$
In particular a bound $h(u)\le H$ together with $e(u)\le d$ still gives (2), as $R=dH$ suffices.

Indeed we may assume $\rho\le c_\delta/d$ for sufficiently small $c_\delta$, since $T(d+R)\ge(\log2)\sqrt d$. As in RL §4 the chance of a site outside $B_0=\{x:D_x(P)\le n/10\}$ or a diagonal draw is $O(\rho)$. For a pair of distinct labels $p,q\in B_0$ set $z_x=(x-p)/(q-p)$ and take $F_0=\mathbb Q(z_x,\bar z_x:x\in B_0)$. Write $D=[F_0:\mathbb Q]$. If $D>d$ including $D=\infty$, RL (8) bounds the remaining probability by $O((d\rho)^{4/5})$, impossible for our choice. Thus $D\le d$. If $D>1$, apply the same estimate at $D-1$ to remove the rotations generating proper subfields. We are left with probability at least $\delta/2$ on rotations in $F_0$ of height at most $R/D$. Applying (2) proves (13) since $D+R\le d+R$ and $T$ is increasing up to an absolute factor. For the latter observation, if $0<s\le t$, use $\log(2+L/s)\le \log(2+L/t)+\log(t/s)$ and $\sqrt{s/t}\log(t/s)=O(1)$.

The explicit powers of RL (2) can give better results at very small $d,R$. Estimate (13) gives an improvement over the unrestricted threshold when $d+R=o(L)$, and a sublinear exponent in $d+R$ when $d+R\gg\log^2(2L)$ with the ratio tending to infinity.

### Short global lists

For a single list of size $m_0\ge1$ let $b_0=\log(2m_0)$. In the ordinary uniform experiment we obtain
$$
 \Pr(u\text{ on list})\ge\delta,\qquad L\ge C_\delta b_0^2
       \quad\Longrightarrow\quad
                \rho\ge\exp(-C'_\delta T(b_0)).                            \tag{14}
$$
Here we use [Dilate height (7)–(8)](dilate-height.md) with the replacement in [Adaptive digits §6](adaptive-digits.md) for the quadratic threshold. Indeed we may assume $\rho$ sufficiently small in terms of $\delta$. These results give $D\ll_\delta b_0$ and, on hits of probability bounded below in terms of $\delta$, $D h(u)\ll_\delta b_0$. Restrict the three sites to $B_0$ as before, so $u\in F_0$. Use (2). The same conclusion holds for the single-coefficient list with pin and target scales in [Rotation scales (3)](rotation-scales.md), by the reduction there to an ordinary list of size $O_\delta(m_0^3)$, enlarging the threshold constant. These list conclusions use the uniform experiment throughout. A single successful immediate successor need not give large groups for (1).

## 6. A failed extension by separating sources from targets

In the finite-place calculation suppose a radius splits between two complementary source cells, one in each coordinate. The union of the cells can preserve the whole group even when either cell alone would lose a substantial fraction. All pins in the intersection are candidates for such a saving. This suggests normalizing by the product of the number of available pins and the number of available targets, then restricting them separately.

There is a serious obstacle to an unrestricted estimate with this normalization, even for the threshold $C\sqrt{\log(2n)}$ of QP. For integers $N,K\ge2$ take
$$
 \begin{aligned}
   X&=\{(x,0):1\le x\le N\},\\
   T_0&=\{(u,\sqrt{b-u^2}):1\le u\le K,\quad K^2<b\le K^2+NK\},\\
   Y&=X\cup T_0 ,
 \end{aligned}
$$
with integer indices. The $NK^2$ points of $T_0$ are distinct and disjoint from $X$. From $(x,0)$ their squared lengths are $b-2xu+x^2$, at most $3NK$ different integers. Thus at every pin in $X$, at most $3/8$ of these targets lie on circles with fewer than $K/8$ targets in $T_0$. This gives a positive fraction with at least that multiplicity even for sampling targets in $Y\setminus\{(x,0)\}$. With $K=\lceil\exp((\log N)^{3/4})\rceil$ one has $X\subset Y$, $|X|=|Y|^{1-o(1)}$, yet $\log(K/8)/\sqrt{\log|Y|}\to\infty$. The log imbalance is only $2\log K+O(1)$. This example concerns a potential strengthening of QP with different source and target sets. It imposes no common low-height constraint.

### Checks and limitations

Run [the diagnostic](check_light_rotations.py) and compare with [its output](light-rotations-results.txt). It checks the two-coordinate entropy identity, the cancellation in the untransformed partitions, the varying subset gain, the grouping of successful partners and the example in §6. These checks do not establish the asymptotic conclusions.

There is an obstruction to improving (9) group by group. In $\mathbb Q(i)$ take distinct split rational primes $p_1,\ldots,p_k$ and Gaussian primes $\pi_j$ above them. At pin zero use the group of unit complex numbers $\pi_j/\bar\pi_j$. At the two places of $p_j$ the first-coordinate orders are zero except at the $j$-th member, where they are $1$ and $-1$ respectively. Thus the finite part of the two-coordinate entropy integral for this group is
$$
     \left(-\frac1k\log\frac1k-\left(1-\frac1k\right)\log\left(1-\frac1k\right)\right)
                          \sum_j\log p_j .
$$
The mean rotation height is at most $k^{-1}\sum_j\log p_j$ by the triangle inequality for heights. Thus the logarithmic loss can grow for an isolated group.

The bound does not control arbitrary rotations of large height, or force a common small field from the sole hypothesis of a small pin sum. The unrestricted sharp form of [Erdős 604](https://www.erdosproblems.com/604) remains open here. One question is whether in (9) one can control the contribution to entropy from very small fractions by a constant times the mean absolute order difference plus one, at least on the maximizing subsets. That would save a square root of a logarithm in (1).
