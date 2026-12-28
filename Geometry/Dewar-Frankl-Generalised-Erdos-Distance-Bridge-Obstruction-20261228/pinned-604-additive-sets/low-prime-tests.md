# Choosing which tied digit to exclude on thin affine grids

**28 December 2026 · Proposed extension for independent review**

[Plane guide](README.md) · [Thin grids](thin-grids.md) · [Kernel averages](kernel-rectangles.md) · [Checks](check_low_prime_tests.py) · [Output](low-prime-tests-results.txt)

## 1. Statement

Let $\ell_1=\log(2n)$ and $\ell_{i+1}=\log(2\ell_i)$ for $1\le i\le3$, using natural logs. Put
$$
                 \kappa=1-\log 2,\qquad \beta=\kappa/4.
$$
Fix $A\ge1$ and $C\ge0$. Suppose $n\ge2$ distinct points of the real plane form a set $P$ with
$$
 \begin{gathered}
   P\subseteq\bigcup_{i=1}^m (a_i+A_i[M]^2),\qquad
   n\ge mM^2(\log(2M))^{-A},\qquad [M]=\{0,\ldots,M-1\},\\
   \log m\le\sqrt{\ell_1\ell_2}\ \ell_3^{-\beta}
                                    \exp(C\sqrt{\ell_4}).
 \end{gathered}                                                            \tag{1}
$$
Here the origins are arbitrary and the real matrices $A_i$ are arbitrary invertible matrices. For $D_x$ the number of distinct positive distances from $x$ into $P$, we propose
$$
                        \sum_{x\in P}D_x\gg_{A,C}
                                 n^2/\sqrt{\log(2n)}.                       \tag{2}
$$
In particular the denominator exponent in [Thin grids](thin-grids.md) (TG) drops from $1/4$ to $\beta=0.07671\ldots$.

We use TG and its dependencies as proof candidates. Among them are [Kernel averages](kernel-rectangles.md) (KR), [Popular powers](popular-powers.md) (PP), [Moving cosets](../pin-couplings/prime-square.md) (MC), [Cell scores](../pin-couplings/cell-scores.md) (CS), [Three labels](../pin-couplings/three-labels.md) (TL), [All powers](../pin-couplings/all-powers.md) (AP) and [Thin masks](../pin-couplings/thin-masks.md) (TM). We specify the changes to TG, including the estimates inside its inputs that depend on the test.

The issue in KR §4 is that **all** positive kernel entries might be on pairs sharing a step prime. In the thin-set argument the small split primes already have long observed strings on both sides. We can let a tie on both sides pass, and choose randomly which single tie to reject. For a fixed choice, when all three cells match the orders on both arms at a given length will be identical. For the average over choices, a single tie retains roughly half the weight. This reduces the concentration on small rectangles. We use this average only for finding enough allowed arms. The comparison argument always uses one choice per prime for the entire configuration.

## 2. Parameters and the new test

Assume a failing sequence for (1)–(2). Use TG §§2–3 with $h=\log(2m_{\rm old}\log(2M_{\rm old}))$ before tiling. Use $M$ for the new side after tiling, $L=\log(2M)$, $W=\log L$ and put
$$
                   V_0=\log W,\quad J_0=\log V_0,\quad P_0=W^{20}.
$$
Then $h=o(\sqrt{LW})$, so the clearing cost, count of tiles, height bounds and TG (3) all apply unchanged. In particular the small-prime maximum costs $O(h\sqrt L/W)=o(L)$ and the extra layers still give the $-7/8$ moment of the supports. The only bound lost in TG §3 concerns the product of the maximum support size $d_*$ and maximum incidence probability $\alpha_*$ under the original site law. We have
$$
              d_*\alpha_* \ll h^2/(LW)
                  \ll \exp(-\kappa J_0/2+2C\sqrt{J_0}).                    \tag{3}
$$
Here $\log n\sim2\log M_{\rm old}$ and $L\asymp\log M_{\rm old}$, which suffice for (3). As in TG, pieces meeting at a residual step prime are called disallowed. Each pair is tested on its two complete labels, with their original law $\mu$ from a uniform site. We also lift kernels on labels to the site space.

Use the thresholds $H,Y,B=L^{4/5},Z=L^b,X,U_0$ of TG. Keep all the label histories, scores, variations, exceptional intervals and order of reveals there. Change tests only at split primes
$$
                               Y<p\le P_0 .
$$
All these primes are in $\mathcal B$ of TG, so on the retained arms the scaled orders are **strictly below** the label depth $k_p$ by TG (4). This deletion on allowed arms may be made last. On the new range the test and all weights will be functions of the labels alone. Use the old tests elsewhere.

### Cores and ties

At these primes refine the CS core as follows, leaving near and far status unchanged. In each variable coordinate of a near history, with approximating cell of depth $j<k_p$, remove from the core all next digits whose old core-conditional mass exceeds $(1+p^{-1/50})/p$. By CS §3 the two removed sets have combined mass $O(p^{-7/100})$, using the old counting $\ell^1$ error $O(p^{-9/100})$. Thus the new core has mass $1-O(p^{-7/100})$ and the next digits there have maximum mass $(1+O(p^{-1/50}))/p$. For a prescribed prefix of two additional digits when $j+2\le k_p$, mass is $O(1/p^2)$ by the individual core atom bound in CS §3.

At a prime choose a single side $\theta_p\in\{1,2\}$. A pair of histories is tested here only if both are near and their two approximating cells coincide **coordinate by coordinate**, with depths $j_i<k_p$ for $i=1,2$. Require also both symbols in their refined cores. If any condition fails, set $K_p=1$. Otherwise say there is a tie on side $i$ when the next digits at depth $j_i+1$ agree. Exclude exactly the event
$$
               e=1_{\{\text{tie on }\theta_p,
                                     \text{no tie on the other side}\}}.
$$
For the two next-symbol laws conditional on the cores, write $r(x)$ and $s(y)$ for the row and column probabilities of $e$ at symbols $x,y$, and $m_p$ for its mean. They are all at most $(1+O(p^{-1/50}))/p$. Use the symmetric normalized kernel
$$
          K_p(x,y)=\frac{(1-e)(1+r(x)+s(y)-m_p)}{1+8/p^2}.                 \tag{4}
$$
The physical factor at the prime is $(1-1/p)K_p$ also when $K_p=1$. Section 3 bounds the product by pruning. There is no change to $\Omega$ of TG. Denote the product of all normalized label factors by $\mathcal K$.

On matched cores as above additionally delete any arm whose order on a side exceeds $j_i+1$. When $j_i+2>k_p$ this is already excluded by TG (4). Otherwise the probability at fixed histories is $O(p^{-2})$ by the two-digit bound. We charge this separately in §3.

### Why the test suffices

In the prefix argument MC §5, AP §2, consider the largest changed prime $p>Y$ in the new range. The usual cases of a far or an off-core label and of an exceptional prime are still available by §3 below. For three near symbols on their cores the small variation enforces the same depth for all three cells **on each side**, by CS (4). If the three cells agree on both sides, a point cell is impossible by TG (4). On the other cells the two orders on every arm are the respective depths plus a bit for each tie. The possible bit pairs are $(0,0),(1,1)$ and just one of $(1,0),(0,1)$, since $\theta_p$ is common. Thus their sum determines both orders. It is fixed by the length, a contradiction.

Consequently on at least one side the three cells differ. The smaller of the two orders on this side is strictly below its common depth. Use MC §5 on that side, allowing a factor two in the bound. Cuts on both sides at all depths were already used. The predictable residue, the orientation toward the higher-order input and the prefix operator estimate MC (8) are exactly as there. At first powers in AP §5 even on untested primes in $\mathcal B$, strict visibility of both orders proves the agreement implication, by [Thin rectangles §7](../pin-couplings/thin-squares.md). This uses no restriction on which ties were allowed.

## 3. Bounds at a fixed choice of sides

All bounds here are uniform over the choices. Write $K=K_p$ locally. On the two cores the row numerator in (4) has integral
$$
                    1-\mathbb E_y e(r+s-m_p).
$$
This is $1+O(p^{-2})$ and at most $1+8/p^2$ for sufficiently large $H$. The same holds for columns. Hence **every** row and column has mass between $1-O(p^{-2})$ and one, including the core flags and the cases with no test. We have $K\le1+O(1/p)$, mean absolute deviation from one $O(1/p)$ in every row and column, and $K=1+O(1/p)$ at every positive entry.

* The operator bounds MC (6) continue to hold for $\mathcal K$ and all initial products. For the first use the telescoping argument in [Adaptive axes §2](../pin-couplings/adaptive-axes.md), with local mean deficit $O(p^{-2})$ at the new tests. For the second, integrate the product of two tests against an intermediate symbol, with the two outer symbols fixed. Expanding about one and using the row bounds, the mass is at most $1+O(p^{-2})$ plus the probability of both exclusions. The latter is $O(1/p)$ and requires identical cells and a matching $\theta_p$ digit in both outer core symbols. With one outer label fixed, this match costs $O(1/p)$ in the other at that level. Thus the eighth moment of the composition costs $1+O(p^{-2})$ per changed test rule as in MC §4. In TL (3) replacing the pointwise local bound by $1+O(1/p)$ still gives the required $(\log(2U))^{O(1)}$ factor.
* The signed transfer CS (5) continues to hold. Use $Z'$ for the ratio there on either coordinate. If its mean is below $1-c/p$ for a sufficiently large absolute $c$, use the pointwise bound on $K$. Otherwise the proof of CS (5) gives $Z'\ge1-O(p^{-\nu})$ on the refined core, with $\nu$ as there. Since the original mean is at most one, the integral of $|Z'-1|$ over the core is $O(p^{-\nu})$. Off that core $K=1$. On it the positive part of $(K-1)(Z'-1)$ integrates to $O(p^{-1-\nu})$ by the pointwise bound on passes and the $O(1/p)$ exclusion probability. The row bound proves the transfer. All other signed and one-label estimates at changes can still drop a local factor at bounded cost.
* For pointwise estimates on the entire label kernel, $\mathcal K\ll_a W^{O(1)}$ by TG §3 and the local upper bound through $P_0$. This suffices in TG §4 for the cost of a record meeting the opposite support, which uses $O(dh/L)$ before this factor. The sharper disallowed-pair estimate will come from averaging over the choices in §4 below.

### Bounded physical weight

For each fixed choice discard paths on which the product of $(1-1/p)K_p$ over the new range exceeds two. The mass lost in $\mathcal K\,d\mu^2$ is $O(1/Y)$. Indeed at every history normalize the next pair law times $K_p$ to mass one, which dominates the original subprobability process. For each new factor, under this law the logarithm of its physical weight is $O(1/p)$ in absolute value and has conditional mean at most $O(p^{-1-1/50})$. To see the latter, on the two cores
$$
              \mathbb E K^2=1+m_p+O(p^{-2}),
$$
by (4). Thus Jensen's inequality gives the mean bound using $\log((1-1/p)\mathbb E K^2/\mathbb E K)$, including inactive core flags. No zero entry has positive tilted probability. The sum of the upper drifts is $O(Y^{-1/50})$ and the sum of the conditional variances is $O(1/Y)$. Apply the second moment bound to the centered martingale differences. The deep-tie deletions of §2 also cost $O(1/Y)$ by summation, since the earlier and later conditional masses are at most one.

Take half the full product of physical weights on the surviving paths. It lies in $[0,1]$ and all lower bounds lose only a fixed factor. In upper bounds use the original product on the input arm and bound the other arm by one. The estimates TM (6)–(7) for free tests are unchanged up to constants since the new factors are fixed on each pair of fine classes. The discarded mass is negligible relative to the required reserve as $H$ grows, even in the interval case where $Y\ge\exp(R^{0.19})$ and the required mass in label units is of order $R^{-0.08}$.

### The symmetric estimate

We verify the special use of a test at an unchanged nonsingular prime in MC §5. Given the histories write $f,g,h'$ for the three next-symbol laws and $z=x+u(y-x)$ on the two local coordinates. The measure on $x,y$ with density $(f(x)g(y)h'(z))^{2/3}$ has mass at most one by the input there. If its deficit is at least $c/p$ for a sufficiently large absolute $c$, the upper bound for $K$ suffices. Otherwise the three laws are within $O(p^{-1/2})$ in counting $\ell^1$ of matched uniform additive cosets, say $F,G,H'$ respectively. The tilted measure is within $O(p^{-1/3})$ of $F\otimes G$ by Hölder's inequality applied to the same trilinear bound with one factor replaced by the absolute difference, using $|a^{2/3}-b^{2/3}|\le |a-b|^{2/3}$. On matched uniform cosets the tilted measure equals $F\otimes G$.

If a test is possible the projections of $F,G$ are the approximating cells by uniqueness. Write $K=1-e+D$ with $e=0$ off the cores and $|D|\ll 1/p$. The integral of $D$ differs by $O(p^{-1-1/3})$ between the tilted measure and $f\otimes g$. For $e$ we need a lower bound. Its means under $f\otimes g$ and $F\otimes G$ differ by $O(p^{-3/2})$ by replacing one law at a time and using the row and column bound $O(1/p)$ under all four laws. Under the uniform matched cosets $e$ has probability $O(1/p)$ even conditional on any one symbol, since it requires a tie on the chosen side. For fixed output this follows from $y-x=u^{-1}(z-x)$ and uniformity of $x$ in its coset conditional on $z$. Trim each coset to symbols with relative error at most $p^{-1/8}$ in its actual law. Each trim loses $O(p^{-3/8})$ of its uniform mass, hence $O(p^{-1-3/8})$ from the exclusion. On what remains the tilted density is at least $1-O(p^{-1/8})$ times the uniform density. Thus the tilted exclusion has mass at least the $f\otimes g$ mean minus $O(p^{-1-1/8})$. Using $\mathbb E_{f\otimes g}K\le1$ proves the desired tilted upper bound $1+O(p^{-1-1/8})$. The selected far successes themselves are at untested primes as before.

## 4. Averaging the side choices

Choose each $\theta_p$ independently and uniformly once for the entire label space. The kernel averaged over these choices is
$$
                 \mathcal K_{\rm hi}\prod_{Y<p\le P_0}B_p,
            \qquad B_p=(K_{p,1}+K_{p,2})/2,
$$
using split primes only. Here $\mathcal K_{\rm hi}$ uses all the other label factors, necessarily above $P_0$ for nontrivial ones. We use the average before the two small deletions of §3. All histories and labels are the same for every choice.

### Local row moments

Fix the first label and both histories through the preceding level. In the following expectations only the second symbol varies. Let $u_p$ be the probability of exactly one tie divided by two, counting the event only on tested histories and refined cores. Then $u_p\le (1+O(p^{-1/50}))/p$ and uniformly for $1/2\le r\le2$,
$$
    M_p(r):=\mathbb E B_p^r
       =1+c(r)u_p+O(p^{-2}),\qquad
                        c(r)=r-2+2^{1-r}.                                  \tag{5}
$$
Indeed $B_p$ equals $1/2+O(1/p)$ on the event of mass $2u_p$, since exactly one test excludes it. Everywhere else it equals $1+O(1/p)$. Its row mass is $1+O(p^{-2})$ by §3. Expanding the power around one off the event proves (5), with no assumption that the digits on the two sides are independent.

For a fixed $D>0$ to be chosen, take $t=D/\sqrt{J_0}$, eventually less than $1/4$. For this argument only, use the auxiliary product
$$
        \mathcal L=\mathcal K_{\rm hi}\prod_{Y<p\le P_0} L_p,\qquad
                  L_p=B_p^{1-t}/M_p(1-t).                                 \tag{6}
$$
This normalization depends on the first symbol and the preceding histories. In either orientation it keeps the row integral exactly one. Use the chosen orientation consistently, with the smaller set first. The factors $L_p$ have conditional mean one and absolute row and column deviations $O(1/p)$, since the single-tie event costs $O(1/p)$ in either direction. By the same telescoping estimate as in §3,
$$
                         \|\mathcal L-1\|_{2\to2}\ll Y^{-1/30}.             \tag{7}
$$
More explicitly, first normalize the high factors by their conditional means as in MC (6). These have total multiplicative cost $1+O(Y^{-1/25})$ on every path. In telescoping the resulting product the constant term against two preceding conditional means vanishes. The local operator norms of each factor minus one are $O(1/p)$ by the two absolute bounds. The martingale-difference argument of [Adaptive axes §2](../pin-couplings/adaptive-axes.md) uses no symmetry or column normalization here. Restoring the high factors proves (7).

Put $b_1=(\log 2)^2/2>0$, so
$$
                   c(1+x)=\kappa x+b_1 x^2+O(|x|^3).
$$
By (5),
$$
 \begin{aligned}
   \log\mathbb E L_p^{1+t}
     &=[c(1-t^2)-(1+t)c(1-t)]u_p+O(p^{-2})\\
     &=(\kappa t-b_1t^2+O(t^3))u_p+O(p^{-2}),\\
   \log\mathbb E(L_p^2/B_p)
     &=[c(1-2t)-2c(1-t)]u_p+O(p^{-2})
       =(2b_1t^2+O(t^3))u_p+O(p^{-2}).
 \end{aligned}                                                             \tag{8}
$$
By the [split-prime estimate](rank-two.md#uniform-split-prime-estimate) as in KR, the sum of $1/p$ on this range is at most $\tfrac12\log\log P_0+O_a(1)=J_0/2+O_a(1)$, where $Y\ge\Delta^a$. The same upper bound holds for the sum of the deterministic upper bounds for $u_p$. Thus for each fixed first label, integrating in the second, we have
$$
 \begin{aligned}
   \int\mathcal K_{\rm hi}\prod L_p^{1+t}\,d\mu
       &\le \exp\big(\kappa tJ_0/2-b_1D^2/2+O(1)+o(1)\big),\\
   \int\mathcal K_{\rm hi}\prod (L_p^2/B_p)\,d\mu
       &\le \exp\big(b_1 D^2+O(1)+o(1)\big).
 \end{aligned}                                                             \tag{9}
$$
These are iterated row bounds, using the original conditional laws. The $O(1)$ here is absolute from the summable errors. The $o(1)$ allows fixed parameters including $D,a$, since $t\to0$ and $t^3J_0\to0$. This separation of constants will allow the reserve to be chosen before the large-$M$ threshold.

### The disallowed rectangles

Use the site law for the following integrals. Let $S,T$ be sets of sites with $s=\mu(S)\le\mu(T)$ and $s\ge L^{-1}$. For the disallowed event $E$,
$$
               \int_{(S\times T)\cap E}\mathcal K_{\rm hi}\,d\mu^2
                   \ll s(d_*\alpha_*+L^{-3}).                              \tag{10}
$$
In fact cover $E$ by the $F_p\times F_p$ of TG §3. For the two intersections with $S,T$ of masses $u,v$ both at least $L^{-10}$, the large-prime product bound in the proof of KR (3) gives $O(uv)$. To see why the square root of the iterated log disappears, the entropy parameter $J$ there is $O(W)$, and all factors are at primes above $P_0=W^{20}$. The telescoping bound in KR §2 after (5), using KR (3) on the earlier products, gives conditional mean at most $1+O_a(\sqrt{\log J}(J/P_0)^{1/4})$. This is at most $1+o(1)$. Summing $uv$ costs at most $\alpha_* d_* s$. For smaller intersections the full KR (3) gives total $O_a(L^{-5}d_*)$ as in KR §3, which suffices.

Apply Hölder to $\mathcal L$ on the disallowed part with base measure $\mathcal K_{\rm hi}\,d\mu^2$ and exponents $1+t,(1+t)/t$. By (3), (9) and (10),
$$
 \begin{aligned}
   \frac1s\int_{(S\times T)\cap E}\mathcal L\,d\mu^2
     &\le \exp\left(
         \frac{\kappa tJ_0/2-b_1D^2/2
              +t(-\kappa J_0/2+2C\sqrt{J_0})+O(1)+o(1)}{1+t}
                \right)\\
     &\le \exp(-b_1D^2/2+2CD+O(1)+o(1)).
 \end{aligned}                                                             \tag{11}
$$
In particular this fraction can be made as small as desired. The implied constants in (3) and (10) enter raised to powers tending to zero.

For **any** event $G\subseteq S\times T$, Cauchy–Schwarz and the second estimate in (9) give
$$
       \left(\int_G\mathcal L\,d\mu^2\right)^2
          \le s\,\exp(b_1D^2+O(1)+o(1))\,
                      \mathbb E_\theta\int_G\mathcal K\,d\mu^2 .           \tag{12}
$$
Thus a lower bound of order $s$ transfers back at fixed cost. Using the auxiliary power in (6) is important at the exponent $\beta$. It produces the negative term in (11), without any growing cost in (12).

## 5. Selection and completion

Use $T_0$ of TG §3 with measure greater than $1/2$ and the same eligible-ball convention as PP. In applying (7)–(12) restrict the sites in each label set to those **already retained** by TG §3. Each label in $T_0$ retains at least half its original mass, and the retained and allowed restrictions are constant on pairs of fine classes. Ball eligibility and exceptionality still refer to the original label law restricted to $T_0$. We explain the order of the constants to avoid any dependence of the eligibility threshold on its own use.

* **Fixed case.** Apply (7) to the square of the retained sites of $T_0$, obtaining mass at least $1/16-o_H(1)$ since their site fraction exceeds $1/4$. Take $D$ sufficiently large in terms of $C$ that the disallowed loss (11) is below $1/64$ in units of total mass. By (12) some choice of the sides gives a fixed positive $\mathcal K$-mass on the allowed part of this square. Discard the two exceptional events of §3, at negligible cost for large $H$. Apply the six-cycle selection of MC §4 **on sites**, with the kernel restricted to these symmetric conditions and $T_0$. Its mass is bounded below and its row and composition bounds follow by domination by the original kernel. The trace lower bound and the upper bounds for the two paths from the chosen reference in [Adaptive axes §2](../pin-couplings/adaptive-axes.md) therefore give the same reference property with a fixed positive mass. Equivalently, along a cycle choose a maximal variation edge and use the intermediate site two and three edges away as the reference. Its label suffices. Choose $b_0>0$ small compared with the resulting mass and remove pairs in ineligible balls about that reference as in PP §3. These balls are nested and their union costs at most $b_0$ by the row bound. Orient by the original scores, and apply the first and second lists and rare-agreement pruning as in TG. For fixed parameters these further losses can be made arbitrarily small by taking $H$ large. The six-cycle bound and $b_0$ here can be fixed in terms of $C$ and absolute constants for all sufficiently large $H$.
* **Interval case.** Having fixed $b_0$, now choose a possibly larger $D$ for (11). The rectangles of TG §3 after retention each have smaller mass $s\ge R^{-0.04}/2\ge L^{-1}$ by the power margin in $R^{0.66}\log R\ll L^3$, and larger mass at least $b_0/4$. Use (7), since $Y\ge\exp(R^{0.19})$, to give $\mathcal L$-mass at least $b_0s/5$ for large $H$. Apply (11) with loss below $b_0s/10$, then (12). The expected allowed $\mathcal K$-mass on each rectangle is $\gg_{b_0,C}s$. For a cut, the order of the sets in (6) can be reversed as needed, since the actual averaged kernel is symmetric. For far histories use the symmetric event that either input is far and take the orientation by label mass, retaining at least half. The original witnessing ball and kind of success are chosen before drawing the sides. Average the success fractions over the chosen witnesses. By linearity some single choice of the sides gives this averaged mass $\gg_{b_0,C}\eta^2$ on allowed pairs, where $\eta=R^{-0.04}$. Discard the two exceptional events of §3 and then arms of success fraction below a sufficiently small fixed multiple of $\eta^2$. This preserves a lower bound of that order since total kernel mass is at most one. A simultaneous lower bound on all individual rectangles for the same choice is unnecessary.

This supplies the reserves of TG §3 with adjusted constants. Deletion of zero arms still costs at most $n$. Free exclusions and the label factors outside the new range are unchanged. All per-class lower and upper arguments of TG §§4–5 apply with the new label factors, including [Middle avoidance](middle-avoidance.md) when $Y<B$. None of the new primes lies in $\mathcal I$. The global record deletions use MC (6) or the pointwise observation of §3, and the cap (6) of TG is unchanged. In the fixed case with $T=\Delta^a\ge Z$ the new range is empty, so marking is unchanged as well.

The input lift arguments of TG §§6–7 retain the new kernel on labels in either orientation. No extra residue or lift is tested. The comparison estimates of TG §8 use the fixed-choice bounds of §§2–3. In particular at the new primes small variation uses the predictable side, the first-power argument uses strict visibility, and the signed and symmetric estimates have summable local errors. The reserve constants above may be fixed before choosing the small parameters of TG §8. Constants in the sieve and lift estimates can be absorbed by increasing $H$ or the threshold on $M$ in their stated order. Thus in the fixed case the weighted nonedge argument of TL §7 still bounds the sum of squared group weights by $O(\Omega n^2)$, against total weight $\gg\Omega n^2$. In the interval case the surviving expected sum of success fractions after the joined-pair deletions is $\gg\eta^2\Omega n^2$, with bounded contribution per pin and length. The same Cauchy–Schwarz and counting arguments as in TG now give (2).

## 6. A limit of this selection argument

Here is a variant of KR §4 for **fixed residual supports**. It concerns the kernel and the incidence estimates used for selecting arms. It does not address adaptive further clearing, and gives no point configuration contradicting a pin bound.

Take the primes $H<p\le T$, $p\equiv1\bmod4$, with $H$ sufficiently large and fixed, as the new test primes in an abstract model. Use independent uniform symbols on both sides, say through two digits. The label of a site is its word of the two first digits at each prime, together with the independent further digits. Use full uniform cells as in CS, with full cores. Write
$$
    U=\prod_p p^2,\qquad a_p=(1-1/p)/p,\qquad
              \nu=\sum_p 2a_p=\log\log T+O_H(1).
$$
There are $U$ equally likely first-digit words. For two words let $N$ count primes with exactly one tie. Join words (including loops) when
$$
                         N\le\nu/2+\nu^{2/3}.
$$
Given any first word and a random second word, $N$ is a sum of independent Bernoulli variables of means $2a_p$. Every word has the same number $d$ of neighbors.

For **every** choice of sides, (4) equals $(1+a_p)/(1+8/p^2)$ on passes, zero otherwise. The product has mean bounded below since the local means are $(1-a_p^2)/(1+8/p^2)$. Under this product normalized to a probability law, the indicators in $N$ are independent of each other with means $a_p/(1-a_p)$. Hence $N$ has mean $\nu/2+O(1)$ and variance $O(\nu)$. The normalized mass outside the relation is $o(1)$ uniformly in the choices. This argument counts all passes, before any further deletions.

The same law of $N$ results from tilting the original word pair law by $2^{-N}$, whose expectation is $\prod_p(1-a_p)=\exp(-\nu/2+O(1))$. Return to the original law by multiplying by this expectation times $2^N$. For a lower bound use $|N-\nu/2|\le\nu^{2/3}$, of tilted probability $1-o(1)$. For an upper bound use the defining inequality for neighbors. Thus
$$
                d/U=\exp(-\kappa\nu/2+O(\nu^{2/3})).
$$

As in KR, give every unordered neighboring pair its own prime in $(U^2,U^3)$ and put the product of the incident primes in the clearing integer of each word. There are enough primes by the prime number theorem. Repeat first words equally, using $m=U^{4d}$ pieces and $M=U^{Ud}$. The further digits may be sampled independently within each word. With $L=\log(2M)$ and $h=\log(2mL)$, the clearing integers have log size at most $3d\log U<h$. Each edge prime occurs on at most fraction $2/U<C_1h/L$ for $C_1\ge1$ and exceeds $L^{3/4}$ for large $T$. So the rule of TG §2 leaves these primes. Also $W=\log L\asymp\log U\asymp T$ and the tested primes are below $P_0$. Consequently
$$
                  \frac{h^2}{LW}\asymp\frac dU
                        =\exp(-\kappa J_0/2+o(J_0)).
$$
Thus any fixed reduction of $\beta$ would encounter this example in the abstract selection problem. Even the best common choice of sides leaves $o(1)$ kernel mass on the allowed relation for these marks.

## 7. Scope and checks

The proof continues to discard pairs sharing a residual prime. The improvement comes from using more possible pairs before this deletion. The entropy cost of a single tie in (5) still leaves a positive exponent $\beta$. Can comparisons use a tie on either side, without committing to a fixed choice at the prime? Or can the actual output constraints be exploited at a shared prime? There is no general reduction here of [Erdős 604](https://www.erdosproblems.com/604) to these covers.

Run [the diagnostic](check_low_prime_tests.py) against [its output](low-prime-tests-results.txt). It checks the order patterns, row and column controls, orientation averaging with dependent digits, the effect of the auxiliary power, and the singleton-tie law of §6. These finite tests do not certify the asymptotic estimates or the input proofs.
