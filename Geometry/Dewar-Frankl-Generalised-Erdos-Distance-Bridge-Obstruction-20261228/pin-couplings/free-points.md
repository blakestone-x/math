# Correlated grids with arbitrary point symbols and adaptive lines

**28 December 2026 · Proposed proof for independent review**

[Grid guide](README.md) · [Moving axes](moving-axes.md) · [First digits](unbalanced-axes.md) · [Exact checks](check_free_points.py) · [Output](free-points-results.txt)

## 1. Result

Fix $0<\epsilon<1$, $0<\delta\le1$ and $C\ge1$. Let $1\le Q\le m^{1-\epsilon}$ and let $S$ be a nonempty set of Gaussian integer residues modulo $Q$. Take a set $P$ of $n\ge2$ points from the sites of $[0,m)^2\cap\mathbb Z[i]$ reducing into $S$, containing at least a $\delta$ fraction of those sites.

Reveal a uniform label from $S$, first its joint residue on the nonsplit part including 2, then its split prime powers in **any fixed order**. At each $p^k\Vert Q$, $p\equiv1\bmod4$, use the two split coordinates modulo $p^k$. On each feasible history choose $J\subseteq\{1,2\}$. Assume just these alternatives.

* For $J=\varnothing$ the joint next law is supported on at most $C$ points. Use any probabilities and any positions, including points differing on just one side or just in the last digit. We call this a point step.
* For $J\ne\varnothing$ each inactive coordinate has conditional support of size at most $C$ and each coordinate in $J$ has conditional maximum atom at most $C p^{\gamma-k}$, with $\gamma=1/100$. With both coordinates active the coupling can be arbitrary.

**Claim.** For $D_x(P)$ the positive distance count at $x$,
$$
                   \sum_{x\in P}D_x(P)\gg_{\epsilon,\delta,C}
                                    n^2/\sqrt{\log(2n)} .                  \tag{1}
$$
This permits arbitrary switches between bounded sets, bounded unions of parallel translated coordinate lines, permutation graphs and planes with uniform laws on the latter three shapes. Both the choice and the contents can depend on every earlier symbol. There is no first-digit condition, common center, separation of point symbols, or bound on the ratio of widths across histories. On a union of parallel lines we require the active marginal bound only on the whole union, even if within some lines it fails. The active marginal hypothesis still matters. For example a uniform conditional law on the product of two sets of size $\lfloor\sqrt p\rfloor$ at an unbounded sequence of split primes of exponent one is outside these hypotheses.

The argument uses [Moving axes](moving-axes.md) (MA), [First digits](unbalanced-axes.md) (UA), [Marginals](marginals.md) (M), [One-sided chains §4](../pin-depth/one-sided-chain.md) (OS), [Adaptive axes](adaptive-axes.md) (AA), the [one-band sieve](../pinned-604-additive-sets/sieve.md) and the [two-rotation bound, §6](../pin-scales/crt-pins.md) (CP). These are internal proof candidates with the dependencies given there. We use their component estimates, not an unrestricted planar conjecture.

Two new devices address the point steps. First, a point output can cost an inverse power of the denominator **after fixing both input labels**, because it prescribes digits above the modulus. This permits using both input histories to count rotations by spacing. Second, we select exceptional primes by concentration in balls for a distance measuring changes of the active sets. This lets us use the untested interval of M only on pairs with little variation. When no interval is needed we can test from a constant cutoff and handle large variation separately.

## 2. Classes, tests and a distance between labels

Put $M=\lceil m/Q\rceil$, $X=M^\theta$ for a sufficiently small fixed $\theta$, and take $H$ sufficiently large, fixed and dyadic. We may work at large $m$. Use $\mu$ uniform on $S$ and $T_0$ the labels carrying at least $\delta M^2/4$ sites of $P$, so $\mu(T_0)\gg_\delta1$, $n\asymp_\delta |S|M^2$ by the class sizes. Write $\mathcal P$ for the split divisors of $Q$ in $(H,X]$. All terms at level $p$ below use $k=v_p(Q)$, possibly zero outside $Q$. Let $J_x$ denote the designation at this level of label $x$, and use the same letters for sites.

A history at $p\in\mathcal P$ is **far** if an active marginal modulo $p$ has counting $\ell^1$ distance greater than $p^{-1/10}$ from uniform. Also call a line history ($|J|=1$) far if the largest atom on its inactive side modulo $p^k$ has mass below $1-p^{-1/10}$. Otherwise the history is near. At each near line history call the unique large atom the dominant value. Define a pseudometric
$$
              R_*(x,y)=\sum_{p\in\mathcal P:J_x\ne J_y} k\log p.
$$
Both the far status and each summand's indicator are known from the two pasts before the symbol is drawn. Neither the metric balls nor their intersections with $T_0$ need be prefix events.

We will choose $H\le Y<X$ in §3. Adapt the UA §2 tests at split $Y<p\le X$, numbering coordinates in a common order at each prime.

1. At $p\mid Q$ with two near histories, test two identical nonempty designations if both sides are active, or if they designate the same line direction and both labels take their dominant inactive values, which must be different for this test. In the line case first reveal the inactive value on each input, and use for this test the active digit laws conditioned also on the revealed values. Require different first digits on the first active side. With conditional first-digit laws $f,g$ and digits $s,t$, weight a pass by $c_g(s)c_f(t)$, where $c_g(s)=\min(1,(1-1/p)/(1-g(s)))$ with value one for $g(s)=1$.
2. In every other case, if either order of $y-x$ is at least $k$, require order exactly $k$ there, choosing side one when both qualify. Otherwise use constant weight $1-1/p$. A passed order requirement has weight one.

A failure has weight zero. Take $W(x,y)$ the product and $\Omega=\prod_{Y<p\le X,\ p\ {\rm split}}(1-1/p)\asymp\sqrt{\log Y/\log(2n)}$. Let $K=\prod K_p$ on labels, with $K_p$ the first test divided by $1-1/p$ when applied and one otherwise. On every class pair the weight on the two full boxes is $O(\Omega M^4 K(x,y))$, and on two dense classes the lower bound is $\gg_\delta\Omega M^4 K(x,y)$ for the retained points, allowing zero arms before their deletion. These are the one-band bounds of AA §2 since each free exclusion is one affine congruence after dividing the difference by $p^k$.

Write $d\Lambda=K\,d\mu^2$. We use the following kernel estimates with compositions and norms taken under $\mu$:
$$
    \|K-1\|_{2\to2}\ll_C Y^{-0.09},\qquad
    \sup_x\|K^2(x,\cdot)\|_8\ll_C1 .                                     \tag{2}
$$
Every conditional row and column mass is at most one, including when one entire label is held fixed. These statements follow as in UA §2. For line histories treat the inactive reveal as an extra level of weight one before the active digit. On a dominant value used for test 1 the conditional active marginal still has first-digit error $O(p^{-1/10})$ by removing at most $p^{-1/10}$ mass, and maximum first atom $O_C(p^{-1+\gamma})$. In brief the clipping gives the row bound, and the nearness and $Cp^{-1+\gamma}$ maximum first atom give a local mean $1+O_C(p^{-1-1/10+\gamma})$. Normalizing that mean and telescoping with martingale differences gives error $O_C(Y^{-1/2+\gamma})$ by AA §2, then undoing the normalization gives (2). For the second estimate two tests against an intermediate label at a prime use the same coordinate if both apply. The local average of their product is at most one unless the forbidden digits coincide. At fixed $x$ that coincidence has conditional probability $O_C(p^{-1+\gamma})$ in the other endpoint and costs at most $1+2/p$, as in MA §2. For any fixed moment the resulting conditional factor is $1+O_C(p^{-2+\gamma})$, which gives the asserted eighth moment by multiplication. Point steps never invoke test 1. In particular no estimate so far uses point separation.

## 3. Exceptional scales and the reserve of arms

For each dyadic $U\ge H$ put $s_U=U^{0.04}$ and $\eta_U=U^{-0.06}$. In $[U,2U)$ call a prime of $\mathcal P$ exceptional if **some ball of radius $6s_U$** satisfies either of the following tests. All masses are under $\mu$ and inside the intersection of that ball with $T_0$.

* A residue on side one at some depth $1,\ldots,k$ and its complement both have mass at least $\eta_U$.
* The labels with a far history here have mass at least $\eta_U$.

Choose the largest dyadic $R\ge H$ with at least $R^{0.8}$ exceptional primes in its interval, if there is one. In this case set
$$
       Y=\exp(R^{0.27}),\qquad \eta=R^{-0.06}.
$$
Since $\log m\ge\log Q\ge R^{0.8}\log R$, we have $2R<Y<X$ at large $H$, and $Y=M^{o(1)}$ including when $R$ stays bounded. Call this the **interval case**. Otherwise put $Y=H$, $\eta=1$ and call it the **fixed case**.

In the interval case choose a kind of exception with at least $R^{0.8}/2$ primes, fixing one witnessing ball per such prime. For a cut let success mean that $x$ misses and $y$ hits the indicated residue, with both in the indicated ball and $T_0$. For the other kind take both labels in the ball and $T_0$ with $x$ far. Each is a rectangle of $\Lambda$-mass at least $\eta^2/2$ by (2). Retain only arms on which the fraction $s(x,y)$ of successes among the chosen primes is at least $a_0=c\eta^2$. For small enough fixed $c>0$ their total weight, **even after multiplying each weight by $s(x,y)$**, is $\gg\eta^2\Omega n^2$ by averaging, the dense-class lower sieve, and the loss at most $n$ for zero arms. In particular on these arms
$$
                              R_*(x,y)\le12 R^{0.04}.                      \tag{3}
$$

In the fixed case we use the orientation of MA §2. Write $d_p=k\log p$ on $\mathcal P$. There is a single reference label $w$ such that on a family of $T_0$ pairs of $\Lambda$-mass $\gg1$,
$$
 \begin{gathered}
                 R_*(x,w),R_*(y,w)\le3R_*(x,y),\quad L(x)\ge L(y),\\
 L(x)=\sum_{p\in\mathcal P}d_p\left(1_{J_x\ne\varnothing}
        +0.01\,1_{J_x=\{1,2\}}-0.5\,1_{J_x=\varnothing,\ J_w\ne\varnothing}\right).
                                                                            \tag{4}
 \end{gathered}
$$
Indeed take a longest edge of a six-cycle for $K$ on $T_0$, and $w$ at distances two and three from that edge on the remaining path. The cycle has mass bounded below by (2) and the sixth trace power. Integrating out the other vertices costs the two factors $K^2(x,w),K^3(w,y)$ whose product has bounded second moment in $w$ by the fourth moments noted after (2) and the row bounds. Cauchy–Schwarz and averaging in $w$ give the distance restrictions on a positive mass. Orient by symmetry. This gives the same starting weight $\gg\eta^2\Omega n^2$ here too.

### Two estimates for close pairs

Consider a scale $U$ and a nonexceptional $p$ of that scale in $\mathcal P$. The following bounds hold in either case. We write $s=s_U$, $\zeta=\eta_U$.

1. Pairs in $T_0$ with $R_*(x,y)\le s$ and either history far have $\Lambda$-mass $O(\zeta^{3/16})$.
2. Suppose three labels in $T_0$ have $R_*(x,y),R_*(x,z)\le s$, and the first orders of the two displacements differ, the smaller being below $k$. Then at least one of the pairs $(x,y),(x,z)$ belongs to an event of $\Lambda$-mass $O(\zeta^{3/16})$ depending just on $p$. The event is on the **complete labels**.

Here are details avoiding any independence assumption about later symbols. If $\mu(T_0\cap B(x,2s))<\zeta^{1/2}$, the $\Lambda$-mass of such close pairs is $O(\zeta^{3/16})$. Indeed for fixed $y$ let $f(y)$ count their kernel mass in $x$ with this small-ball property. In $\int f^2\,d\mu$ both such $x$ are within $2s$, and integrating in $y$ gives $K^2$ between them. The row estimate (2) and Hölder give $O(\zeta^{7/16})$ before taking the square root, hence $O(\zeta^{7/32})$ afterwards. This proves the assertion, also for the reversed pair.

Cover the other pin labels by balls about a maximal set of centers at mutual distances greater than $4s$, chosen from these labels. Their $2s$-balls are disjoint, so at most $\zeta^{-1/2}$ centers suffice. Every close triple about such a pin lies in one of the $6s$-balls. In each, the far mass is less than $\zeta$, giving the first estimate by the row bounds. For the second estimate let $l$ be the last depth with a residue of mass at least $\zeta$ in the ball intersected with $T_0$, including depth zero. Its complement there has mass below $\zeta$. If the smaller order is below $l$ one point is outside that residue. Otherwise $l<k$ and the arm with larger order agrees at depth $l+1$. Partition into those residue sets $A$, each of mass below $\zeta$.

Assign pins disjointly to the first covering center within $4s$, keeping the full $6s$-ball for endpoints. For each residue set $A$ above let $B_A$ be its assigned pin part. Count separately over all centers, keeping the index of the center implicit. By Cauchy–Schwarz and (2),
$$
   \sum_A\int_{B_A\times A} K\,d\mu^2
     \le\left(\sum_A\mu(B_A)\right)^{1/2}
         \left(\sum_A\int_{A\times A} K^2\,d\mu^2\right)^{1/2}
     \ll \left(\sum_A\mu(A)^{15/8}\right)^{1/2}
     \le\zeta^{3/16}.
$$
Indeed the total mass of the endpoint sets is at most $\zeta^{-1/2}$. Together with the exceptional labels of mass below $\zeta$ per center and the small-ball bound, this proves both estimates.

## 4. Pruning rare agreements and grouping

Here and below the order of a zero coordinate is infinite. Two input labels with the same nonempty designation and at least one far history at $p$ will be called a far pair at $p$. Let $N_U$ count such primes in the dyadic interval, whether tested or not. In every interval with fewer than $U^{0.8}$ exceptional primes,
$$
        \int_{T_0^2,\ R_*\le s_U} N_U\,d\Lambda
                            \ll U^{1-0.01125}.                              \tag{5}
$$
This follows from the first close-pair estimate. Put $\beta=0.0105$. On close pairs at these scales require
$$
                 N_U\le B_1 U^{1-\beta},\qquad
 B_1=\begin{cases}
      B &\text{fixed case},\\
      B R^{0.13} &\text{interval case},
     \end{cases}                                                          \tag{6}
$$
where $B$ is a sufficiently large fixed constant. Require this for $U\ge H$ in the fixed case, and for $U>R$ in the interval case. The dyadic Markov sum in (5) bounds the lost mass by $O(1/B_1)$, affordable compared with $\eta^2$. All mass deletions on labels here and below transfer to arm weights by the full-box upper sieve.

For a given pair of labels, the first $\lceil B_1 U^{1-\beta}\rceil$ far pairs within one interval, in the chosen order of the symbols, can be recognized just before their digits are taken. On any such pair the probability of agreement modulo $p$ on some active side is at most $2C p^{\gamma-1}$. Since $K_p=1$ there and all other conditional masses are at most one, we can delete all arms with any such agreement on close pairs in the following intervals:
$$
       U\ge H\quad\text{in the fixed case},\qquad
       2U>Y\quad\text{in the interval case}.                               \tag{7}
$$
Indeed the total loss is $O_C(\sum_U B_1 U^{\gamma-\beta})$ over these dyadic scales, arbitrarily small compared to $\eta^2$ for large $H$. For the conditioning argument one may normalize each nonnegative local kernel to a probability and retain the removed masses, which are at most one. At a recognized pair the true independent symbol law applies. This justification uses no predictability of the final metric distance.

At all tested primes also delete any pair of near histories on lines of the same direction with an active first-digit agreement and at least one nondominant inactive value. Here $K_p=1$. Given the pasts, the nondominant choice costs at most $p^{-1/10}$ and the independent other input agrees on the active side with probability at most $Cp^{-1+\gamma}$. Thus the total loss is $O_C(Y^{-0.09})$.

### Additional pruning in the fixed case

At mismatches $J_x\ne J_y$ let $e_p(x,y)$ be the largest order on $J_x\cup J_y$, truncated at $k$. Write $D_y=\sum_{p\in\mathcal D_y}d_p$ for $\mathcal D_y=\{p\in\mathcal P:J_x\setminus J_y\ne\varnothing\}$. From (4), $R_*(x,y)\le152D_y$ by MA (3). Require
$$
        \sum_{\text{mismatches}} e_p(x,y)\log p\le10^{-5}D_y+B'.           \tag{8}
$$
Indeed the conditional chance of $e_p\ge j$ is at most $2C p^{\gamma-j}$ for $1\le j\le k$ by the active atom bound, and $K_p=1$. Hence the conditional moment of $p^{e_p/2}$ is at most $1+O_C(p^{\gamma-1/2})\le p^{10^{-8}k}$ for $H$ large. The exponential Markov argument of MA (4) gives (8) outside an arbitrarily small loss by choosing $B'$ large.

For equal nonempty designations at a far pair let $e'_p$ denote the largest order on an active side truncated at $k$. Require at every scale
$$
                  \sum_{\text{far pairs in }[U,2U)} e'_p\log p
                                  \le B' U^{0.02}.                         \tag{9}
$$
The first moment is $O_C(U^\gamma\log(2U))$ by the same tail estimate and row bounds. Use Markov and sum over dyadic $U$. By (7) only $U^{0.04}<R_*(x,y)$ can contribute on the retained arms. Thus the total over all scales is $O_{B'}(1+\sqrt{D_y})$. We can absorb it into $10^{-5}D_y+O_{B'}(1)$.

### Small primes and the common comparison framework

At split $p\le H$ record the endpoint designation (the pin is fixed). If at least one site has an active side, record the order on the first such side and require it below $J_0$. This loses arbitrarily little of the reserve for $J_0$ a sufficiently large constant times $1+\log R$ in the interval case and a sufficiently large constant otherwise. Indeed agreement through $J_0\le k$ costs at most $Cp^{\gamma-J_0}$ by conditional sampling. Above $k$ use also the auxiliary free-digit bound as in MA §2, since $p^{J_0}=M^{o(1)}$ and the label average through $k$ has the same bound with $k$ in place of $J_0$. On two point steps record only their designations. No order restriction there is needed. Outside $Q$ at these primes we need no record.

In the interval case impose the exterior cutoff M (4) with $O(\eta^{-2}\log Y)$ in place of $O(\eta^{-1}\log Y)$, using the reserve $\gg\eta^2\Omega n^2$. This costs an arbitrarily small fraction of that reserve by the auxiliary upper sieve and Markov. Its size is $O(R^{0.39})=o(\log m)$ for growing $R$. Group by pin, positive length, the small-prime records and both orders at split primes above $X$. The length gives the sum of the two orders at every split prime. The number of groups per pin and length is bounded in the fixed case and at most $(1+\log R)^{O_H(1)}$ times a constant otherwise.

For distinct arms in a group write $z=x+u(y-x)$ with a reduced Gaussian rotation $u=\alpha/\beta_0$, $q=N\beta_0\le2m^2$, where $N$ is the Gaussian norm. Each $p^r\Vert q$ is split, expands on one side by $p^r$ in the local absolute value and contracts on the other side. Call $p$ changed. The orders change by $r$ in opposite directions. No prime above $X$ changes. At $p>Y$ changes are confined to $\mathcal P$ and $r\le k$, since every passed first order is at most $k$ (including a line test on the second side, where the first value is inactive and differs). At $p\le H$ in $Q$ only triples of point steps can change. In the fixed case only the fixed primes through $H$ can change outside $Q$. In either case the number of potential rotations is $m^{o(1)}$ by the exterior cutoff and CP §6 as in M §3.

Apply CP (4) in groups originally of size at least four. An arm admitting a comparison of denominator norm above $M^{1/2}$ there has another distinct nonreal rotation available. Their common base pairs number at most $n^2m^{-\xi}$ for fixed $\xi>0$, as in AA §4. Remove such arms at total cost $o(\eta^2\Omega n^2)$. Smaller groups need no comparison estimate. In the larger groups we now have $q\le M^{1/2}$.

Use comparison weights $W(x,y)W(x,z)$ in units of $\Omega n^2$ below. By the upper free sieve in AA §4, for each such rotation the cost is bounded up to a constant by an integral over independent labels $x,y$ and uniform lifts through $Qq$, requiring integrality and feasibility of $z$. Nonnegative restrictions on the three complete labels can be retained. At unchanged levels use the first-arm normalized kernel $K_p$. At changed levels we may retain $K_p$ as well, allowing a factor $(1-1/p)^{-1}$ at tested primes to drop a possible free test. Indeed a test of type 1 is already a label weight and a test of type 2 has averaged normalized kernel one. Retain any necessary label consequences of passing. The remaining boxes have side $\gg M^{1/2}$, so only one sieve constant is required. In particular in an estimate with both labels fixed the base measure is $d\Lambda$. At fixed $y$ only, average over the true label law of $x$ with these weights. One may reverse the endpoints using $u^{-1}$ before the bound. The cost of normalizations at changed primes through $2U$ is at most $(\log(2U))^{O(1)}$ by Mertens' theorem.

## 5. Fixing both labels and the small-variation estimate

At $p^r\Vert q$ call the expanding side $i$. Fix the **two complete labels** of $x,y$ and first expose the lift digits at preceding levels. The history of $z$ is now known at this prime. For any prescribed output value $c_i\bmod p^k$ the condition
$$
                         x_i+u_i(y_i-x_i)\equiv c_i\bmod p^k
$$
costs at most $p^{-r}$ on the remaining lifts. Indeed for fixed $x_i$ including its lift, multiplication by $u_i^{-1}$ prescribes $y_i$ through $k+r$ digits. All $r$ extra digits are free. Thus an inactive expanding output costs at most $Cp^{-r}$ even for arbitrary point steps. For $k=0$ this is just integrality. With an active expanding output, integrality alone costs at most
$$
                  p^{-(r-k)_+}\,1_{x_i=y_i\bmod p^{\min(k,r)}} .           \tag{10}
$$
The same upper bounds apply successively when a designation restriction is prescribed on the output. Infeasible histories contribute zero.

Write $V=R_*(x,y)+R_*(x,z)$. Compared with $Cp^{-r}$ we can pay $p^k$ for any change where the three designations do not all agree. Their total extra factor is at most $e^V$. On a common designation with active expanding side use (10).

At a changed prime $p>Y$, consider the higher-order arm on the pin's first active side when $J_x$ is nonempty. If this arm has the same designation at its two ends it must be a far pair, even if the other arm is mismatched.

* With two active coordinates take the arm of higher order on side one. It cannot have passed test 1.
* With one active coordinate take the arm of higher order there. If the inactive values differ and the two histories are near, test 1 or the nondominant deletion after (7) rules it out. If inactive values agree, the other arm has inactive order strictly greater than $k$. It must use test 2. This forces its active order at least $k$, since otherwise the sole qualifying order would exceed $k$. The higher arm would then have active order above $k$ too. For both to pass test 2 with the same sum at least $2k$ would require first order $k$ on each, impossible.

In particular changes with a common nonempty designation on all three histories are excluded on all tested scales satisfying (7) with both arms close. When not close in the fixed case, the total log weight $r\log p$ of such changes is at most the sum of the two bounds from (9), by charging the higher active orders.

### An averaged sum over untested changes

Let $U\ge Y/2$ be real. Put $v=1/\log(2U)$. We give an upper bound with the factor $q^v$ included. Use $V\le V_0$ and suppose that common nonempty designation changes above $Y$ are excluded. With any additional event $\mathcal E$ on the input labels, the cost over nonidentity rotations with changed primes through $2U$ is at most
$$
   (\log(2U))^{O_C(1)}\exp(V_0+E_0)\,\Lambda(\mathcal E)^{1/2},              \tag{11}
$$
where $E_0=O_{C,H}(1)$ in the fixed case and $O_{C,H}(1+R^{0.14})$ in the interval case on arms satisfying (3) and (6). Requiring a specific prime $P_1>Y$ as a divisor of $q$ gains a further factor $O_C(1/P_1)$.

Indeed signed split orders determine a rotation up to four units. Use an Euler product for the sum with fixed labels after charging $e^{V_0}$. At tested primes, exterior primes and primes through $H$ the local factors are at most
$$
                 1+C_1\sum_{r\ge1}p^{-r(1-v)}
$$
by the lift estimate, with the mismatch factor already charged. They account for a power of $\log(2U)$ and give the specified-prime saving. For large $U$ take $v\le1/10$. At untested primes in $\mathcal P$ allow also, on equal designations, the terms
$$
                C_1\sum_{i\in J_x}\sum_{r\ge1}
                   p^{rv-(r-k)_+}1_{x_i=y_i\bmod p^{\min(k,r)}} .           \tag{12}
$$
Only the interval case needs these factors. Given the histories, at a near pair the first agreement probability per active side is $O_C(1/p)$. This follows by pairing one first-digit deviation in $\ell^1$ with the other maximum atom. For $j\ge2$ the probability is at most $Cp^{\gamma-j}$, also valid at $j=1$ for far pairs. Thus the conditional second moment of the full local factor is at most
$$
                      1+O_C(1/p)+O_C(p^{-1+\gamma})\,1_{\rm far\ pair}.
$$
For example in the squared sum order the two indices by their maximum $r$, paying at most $2r$ choices and using the deeper agreement. Above $k$ the excess geometric factors are summable. Here $p^v\le e$ and $H$ is large.

By (3) both arms are close at all scales $U'> C_2 R$ with $C_2=13^{25}$. Use the trivial bound through $C_2 R$ and apply (6) only above $C_2 R$. The total far contribution to the log second-moment bound is then
$$
     O_C\left(1+(C_2R)^\gamma+
                   B_1\sum_{U'>C_2R}(U')^{\gamma-\beta}\right)
                                  \ll_{C,H}1+R^{0.14}
$$
by dyadic summation. To justify the product on restricted paths, divide each squared local factor times the two-input law by its conditional mass and retain that mass outside the new probability kernels. Where no untested factor is used the $K_p$ kernels have mass at most one. The displayed bounds apply pathwise on the retained set. Cauchy–Schwarz with $\mathcal E$ against $\Lambda$ gives (11). In the fixed case no factors (12) occur and one may use the full first power of $\Lambda(\mathcal E)$.

### Large prime of change, small variation

Let the largest changed prime exceed $Y$ and belong to $[U,2U)$. Consider the interval case, or just the part
$$
                              V<10^{-5}\log(2U)                            \tag{13}
$$
of the fixed case. Common nonempty changes above $Y$ are excluded in the interval case by (3) and (7). In the fixed case under (13), any such changes not explicitly excluded by (7) have total logarithmic size $O(1+\sqrt V)$ by (9) and dyadic summation. For these changes use the trivial bound, paying this much more in the exponent of (11). For fixed bounded $U$ we can use a constant bound by the same argument with $v=0$.

For sufficiently large $U$ the largest change has three identical designations since a mismatch would contribute $\log U$ to $V$. Both arms are close at this scale. By (7) and the preceding order argument all three are point steps. The first orders differ and are at most $k$, so §3 gives an event on one input arm of $\Lambda$-mass $O(U^{-0.01125})$ unless the prime is exceptional. Reverse the comparison if needed. There are fewer than $U^{0.8}$ exceptional primes since $2U>Y$. Apply (11) with the prime specified and sum over it. The resulting bound is
$$
   (\log(2U))^{O_C(1)}
       \exp(V_0+E_0+O(1+\sqrt{V_0}))
              \left(U^{-0.2}+U^{-0.005625}\right)
                         \ll_{C,H}U^{-0.004}.                             \tag{14}
$$
Here use (13) for $V_0$ in the fixed case and $24 R^{0.04}$ otherwise. In the latter case $R^{0.14}=o(\log U)$ uniformly as $R$ grows. The bounds are summable over dyadic $U$, with total $o(\eta^2)$ in the interval case for $H$ large. In that case all contributing $U$ are large compared to $H$, and the constants from primes through $H$ can be taken uniform by the same Euler estimate including those primes.

## 6. Completing the interval case

It remains to count comparisons with all changed primes through $Y$. At $U=Y$ in (11) we may discard comparisons with $\log q>R^{0.44}$ at cost $o(\eta^2)$ in normalized units, since $0.44-0.27=0.17>0.14$. The bounded number of uncharged units causes no problem.

For the cut kind of exception, join arms in each originally large group when they share successes on at least $a_0^2/2$ of the selected primes. An independent set has **sum of success fractions at most two**. Indeed on such a set of $t$ arms the count $F$ of successes at a uniform chosen prime has mean $A=\sum s(x,y)\ge ta_0$. Thus $A^2\le\mathbb EF^2\le A+t^2a_0^2/2\le A+A^2/2$. At each shared prime, on the chosen side the endpoints agree through the cut depth while the pin differs earlier. Thus $u-1=(z-y)/(y-x)$ has positive order there. Consequently
$$
    \log(4q)\ge \log N(\beta_0-\alpha)
       \ge (a_0^2/4) R^{0.8}\log R > 2R^{0.44}
$$
for large $H$, since $0.8-4(0.06)=0.56>0.44$. No joined pairs remain at these denominators.

For the far kind join all distinct arms of each originally large group. A retained pin is far at $\gg\eta^2R^{0.8}$ selected primes. Use the symmetric estimate of OS §4, detailed here for the present tests. On complete feasible paths in the comparison integral replace the next-symbol probability factors $fg$ by $(fgh)^{2/3}$, where $f,g,h$ denote the laws of $x,y,z$ at their actual symbols. This does not alter their full product because each complete label has probability $1/|S|$. Use this also on the first joint level. Extra uniform lifts are unchanged.

At unchanged nonsingular split levels ($u,1-u$ units on both sides) the conditional sum before tests is at most one by Hölder on the three pair laws, and deficit $\xi_0$ from one forces all three laws within $O(\sqrt{\xi_0})$ in $\ell^1$ of matched uniform additive cosets by OS §4. A far history at a selected prime therefore gives deficit $\gg p^{-0.2}$. Indeed an active first marginal has maximum at most $Cp^{\gamma-1}$, and a projected uniform coset modulo $p$ is either constant or uniform. For an inactive line marginal of support at most $C$, any approximating uniform additive coset projected modulo $p^k$ is either a singleton or has at least $p$ points. The latter has overlap at most $C/p$ with the marginal. Thus a far history due to the inactive side gives the same deficit. The selected primes are untested.

At tested nonsingular primes where test 1 is possible, if the deficit is at least $1/p$ the normalization is paid. Otherwise the three approximating cosets have error $O(p^{-1/2})$ and their projections on the tested side are full modulo $p$ by the active marginal bound on the two inputs and matching of the cosets. For lines the inactive projections of the two input cosets must be the respective dominant singletons by the same support argument. Hence on these two cosets test 1 applies everywhere. On the two uniform input cosets the output is uniform on its matched coset, and the excluded first-digit agreement has probability $1/p$ even conditional on any one symbol. For fixed output this follows by varying the first input in its full coset and using $y-x=u^{-1}(z-x)$. Trim the three cosets to relative probability error at most $p^{-1/8}$, losing $O(p^{-3/8})$ of each uniform mass, hence the same fraction of the excluded event up to constants. The excluded tilted mass is at least $(1-O(p^{-1/8}))/p$. Ignoring clipping and bounding any type 2 contributions by the same normalization factor therefore leaves at most $1+O(p^{-1-1/8})$ after normalization. Test 2 gives no normalized increase at unchanged levels.

The remaining levels together cost at most $O(q^{O(1)})$ by the determinant argument of OS §4. On lifted densities the three pair integrals are bounded by $1,1,|\det(1-u)|^{-1}$ locally. The product of singular losses is bounded using $N(\beta_0-\alpha)\le4q$, including the joint level. Test normalizations there and at changes cost at most a further fixed power. At most $O(1+\log q)$ selected primes are changed or singular. The far property is determined by preceding histories, so one may divide by its conditional saving before multiplying kernels, as in OS. For each remaining rotation the cost is thus
$$
            O(q^{O(1)})\exp(-c'\eta^2 R^{0.8-0.2}).
$$
The sum for $\log q\le R^{0.44}$ is $o(\eta^2)$ since $0.8-0.2-0.12>0.44$ and the number of rotations is at most $\exp(O(R^{0.44}))$.

In either kind, independently retain each arm with probability $W(x,y)$ and remove one arm per surviving joined edge as necessary. The expected sum of success fractions before edge deletion is $\gg\eta^2\Omega n^2$ by §3. The previous arm and edge losses suffice since $s(x,y)\le1$. Originally small groups count at most three and the others contribute at most two each after deletion. Hence
$$
       \sum_xD_x(P)\gg
             \frac{\eta^2\Omega n^2}{(1+\log R)^{O_H(1)}} .
$$
This gives (1) since $\eta^2\sqrt{\log Y}=R^{0.015}$ and $H$ is fixed. This finishes the interval case.

## 7. Full tests and large variation

We now work only in the fixed case, with (4), (7)–(9) in force. We need the part outside (13). Write $D_z,\mathcal D_z$ for the analogues of $D_y,\mathcal D_y$ and $D=\max(D_y,D_z)$. Thus
$$
                         D\le V\le304D .
$$
Use $[U,2U)$ for the largest prime of $q$, so $D\ge c_*\log(2U)$ for $c_*=10^{-5}/304$ outside (13). If no prime changes there are only four possible units, each costing at most a constant by the comparison integral. The case of bounded largest prime also admits the following estimates.

### Splitting up the changed powers

Write $i$ for the expanding side at a changed prime, $i'$ for the other. The arm to $y$ has the higher order on $i$, that to $z$ the higher order on $i'$. Assign the weights $r\log p$ for $p^r\Vert q$ to five sums as follows.

| Sum | Changes contributing |
|---|---|
| $g$ | Triples of point steps (including all changes through $H$ and all changes outside $Q$) |
| $h$ | $J_x=\varnothing,\ J_y=\{i'\},\ J_z=\{i\}$ |
| $a$ | $J_x=J_z=\varnothing,\ J_y=\{i'\}$ |
| $b$ | $J_x=J_y=\varnothing,\ J_z=\{i\}$ |
| $l$ | All other changes |

Write $h_*=h+a+b$, so $\log q=g+h_*+l$. Then
$$
                              l\le0.0001D+O(1).                           \tag{15}
$$
In fact if $x$ is a point and a change was put in $l$, the endpoint with the higher order on at least one side has that side active. This charges $r$ to (8). For a pin on a line take the arm with higher order on its active side. If mismatched, (8) pays. If matched, the order argument following (10) shows it must be a far pair, charged to (9). For a pin with both sides active take the higher arm on side one, using (8) or (9) likewise. These are all possibilities. Sum the two arm bounds, using $r\le k$ above $H$.

For $j=y,z$ put
$$
 H_j=\sum_{p\in\mathcal D_j:J_j=\varnothing,\ J_w\ne\varnothing}d_p,\qquad
 v_0=\sum_{p\ {\rm in}\ h:J_w=\varnothing}r\log p.
$$
At primes counted in $h$ both arms increase their score from $x$ to the endpoint by at least $d_p$, plus $d_p/2$ if $J_w\ne\varnothing$. Primes in $a$ give an increase at least $d_p$ on the arm to $y$ and those in $b$ on the arm to $z$. The total decrease on an arm is bounded by $1.01D_j+H_j/2$ as in MA (3). Thus
$$
 \begin{aligned}
 1.01D_y+H_y/2&\ge1.5h-v_0/2+a,\qquad h+a\le1.51D_y,\\
 1.01D_z+H_z/2&\ge1.5h-v_0/2+b,\qquad h+b\le1.51D_z .                     \tag{16}
 \end{aligned}
$$

### Congruences and known lists

Take $t_p=\min(k,v_p(1-u))\log p$ on unchanged primes of $\mathcal P$, zero elsewhere. The two valuations agree by inversion. Define
$$
 \begin{gathered}
 T_j=\sum_{p\in\mathcal D_j}t_p,\quad
 I=\sum_{p\in\mathcal D_y\cap\mathcal D_z}t_p,\quad
 T=\tfrac12\log q+\log 2,\\
 B_y=\sum_{p\ {\rm in}\ h,a,b:J_y\ne J_w} r\log p,\qquad
 F_y=\sum_{p\in\mathcal D_z:J_y\ne J_w}t_p ,
 \end{gathered}
$$
and define $B_z,F_z$ in reverse. The norm of $\beta_0-\alpha$ gives $\sum t_p\le T$. As in MA (8),
$$
 \begin{aligned}
  B_y+B_z&\ge h_*+v_0,\quad T_y+T_z\le T+I,\quad I\le T,\\
  H_y&\le D_y-I+F_y,\qquad H_z\le D_z-I+F_z .                            \tag{17}
 \end{aligned}
$$
Indeed the designations of the endpoints differ in each of $h,a,b$, both differing from a reference point in $h$. Each contribution to $I$ at a prime of $H_y$ is in $F_y$, and likewise in reverse.

Group the quantities $g,h,a,b,l,D,D_j,T_j,H_j,I,B_j,F_j,v_0$ into unit intervals, with $j=y,z$. Only $g$ need exceed $O(D+1)$. A fixed input label $y$ gives its list of primes with $J_y\ne J_w$. By (4) the total $d_p$ on the list is at most $456D$. A pair of fixed labels $x,y$ gives both lists of total at most $912D$. To specify signed denominator powers and positive congruence powers on any subset of such a list requires at most
$$
                  \prod_{p\ {\rm on\ list}}(1+3k)
                               \le \exp(0.001 D+O(1))
$$
choices on taking $H$ large. Indeed $1+3k\le 4^k$. If the specified denominator powers have total log weight $B_*$ and the congruences to one have log weight $F_*$, the number of rotations in the bin for these fixed labels is
$$
                 \ll\exp(0.001D+(\log q-B_*-F_*)_+),                       \tag{18}
$$
where $(t)_+=\max(0,t)$. Use interval representatives in exponents throughout, at cost $O(1)$ in the logarithms. For each specification the quotient of two candidates cancels the signed powers, with remaining denominator norm at most $\exp(2(\log q-B_*)+O(1))$. The numerator of its difference from one must be divisible on both sides by all prescribed congruence powers. Distinct candidates thus have separation $\gg\exp(F_*-\log q+B_*)$ on the unit circle, proving (18).

## 8. Four bounds on the same bin

For now divide every comparison weight by $C_3^{\omega(q)}$, where $\omega$ counts distinct prime divisors and $C_3$ is a sufficiently large fixed constant for the point-step choices and the dropped tests. We restore this factor in §9. The cost for any bin after this division is at most a constant times the exponential of
$$
               0.015D+\min(A_y,A_z,P_y,P_z),                              \tag{19}
$$
where
$$
 \begin{aligned}
  A_y&=-D_z+T_z+\max(-g-a,\ h+b-B_y-F_y),\\
  P_y&=\max(-g-a,\ b-a-T_y).
 \end{aligned}                                                            \tag{20}
$$
Interchange $y,z$ and $a,b$ together for the other bounds.

**Holding one endpoint fixed.** Given the complete label $y$, use (18) with $B_*=B_y,F_*=F_y$. For any fixed rotation and even fixing the lift of $y$, integrate $x$. At each change in $g$ or $a$ the expanding side of $z$ has at most $C$ possible values given its preceding history, since $z$ takes a point step there. Each value prescribes the $r$ extra digits of $x$ on that side, since $1-u$ expands by $p^r$ as well. These factors cost at most $C p^{-r}$ apiece.

At a prime in $\mathcal D_z$ take an active side of $x$ inactive for $z$. This is disjoint from the preceding costs since there $x$ is a point. Require $(1-u_i)x_i+u_i y_i$ to be one of at most $C$ possible residues modulo $p^k$ on the selected side $i$. At a change this prescribes at least $k$ digits of $x_i$ when feasible. Otherwise it prescribes $k-t_p/\log p$ digits. The conditional atom bound gives cost at most $C^2 p^{\gamma-k}\exp(t_p)$, before a possible normalized test factor $\le(1-1/p)^{-1}$. Choose $H$ so the product of the extra factors $C^2p^\gamma/(1-1/p)$ on $\mathcal D_z$ costs at most $\exp(0.011D)$. All other levels have conditional mass at most one, apart from test normalizations included in $C_3$. These estimates apply on the binned paths by normalizing the restricted conditional integrals as in (6). Indeed the designations of all three symbols are known before sampling the current inputs, and the specified costs are for necessary current conditions. Later restrictions can be kept as indicators on the resulting paths. Therefore the cost per rotation after division is at most
$$
                      O(\exp(0.011D-g-a-D_z+T_z)).
$$
Combine with (18) and (15) for $A_y$.

**Holding both labels fixed.** Instead fix $x,y$ and use the lift estimate of §5 at changes in $g$ or $a$. The cost after division is $O(\exp(-g-a))$ against $\Lambda$. We now know a list covering **all** primes in $h$ and $a$, since $J_x\ne J_y$ there. It also covers every prime of $\mathcal D_y$ where a congruence costs $t_p$. Apply (18) with $B_*=h+a,F_*=T_y$. Average the result against $\Lambda$, of total mass at most one. Since $\log q=g+h+a+b+l$, this gives $P_y$ in (19). In both arguments reverse the calculation by interchanging arm roles before passing to the upper integral. The four estimates concern the very same comparison sum.

### Strict saving

We show
$$
                       \min(A_y,A_z,P_y,P_z)\le-0.02D+O(1).               \tag{21}
$$
It suffices to consider large $D$. Write $\sigma=0.02$.

First suppose $g+a$ and $g+b$ both exceed $\sigma D$. Unless one of the pair bounds already gives (21), one must have
$$
                    T_y+T_z<2\sigma D
$$
by adding their second branches. If either one-endpoint maximum takes the first branch we are done since $T_j\le D_j$. Otherwise by (17),
$$
   A_y+A_z\le -(D_y+D_z)+2\sigma D+h .
$$
As $2h\le1.51(D_y+D_z)$ and $D_y+D_z\ge D$, this suffices.

If the smaller of $g+a,g+b$ is at most $\sigma D$, then unless (21) holds the larger is at most $2\sigma D$. Indeed the pair estimate for the larger would otherwise have both branches below $-\sigma D$. Hence $g+a+b\le3\sigma D$ and
$$
                              T\le h/2+0.031D+O(1)
$$
by (15). If $h\le D/2$, take the one-endpoint estimate with larger deficit. Its value is at most $-D+T+h+2\sigma D$, sufficient. If $h>D/2$ and either one-endpoint maximum takes the first branch, (16) bounds that estimate by $-h/1.51+T$, again sufficient.

In the remaining case both second branches occur. Put $F=F_y+F_z$. By (16)–(17),
$$
 \begin{aligned}
       1.51(D_y+D_z)&\ge3h-v_0+I-F/2,\\
       A_y+A_z&\le -(D_y+D_z)+T+I+h-v_0-F\\
                &\le (1-3/1.51)h+(2-1/1.51)T\\
                &\le -0.31h+0.042D+O(1).
 \end{aligned}
$$
Here we used $I\le T$ and dropped nonpositive terms in $v_0,F$. This proves (21). The two-label bound prevents a long list of point changes from paying for all the congruences in the one-endpoint argument.

## 9. Summation, scope and checks

Put $N=\lfloor D\rfloor$. For any fixed $C_4\ge1$ there is also an upper bound for the original comparison weights **multiplied** by $C_4^{\omega(q)}$. Summing on this $N$ with primes through $2U$ and including $q^{1/\log(2U)}$, it is
$$
                     \ll_{C_4} e^{C_5(N+1)}(\log(2U))^{O_{C,C_4}(1)},        \tag{22}
$$
with $C_5$ absolute. For bounded $U$ replace the power exponent by $\min(1/10,1/\log(2U))$ here and throughout. To see this, for fixed rotation and both input labels use the lift bound $Cp^{-r}$ on $g$. Pay the entire remaining part of $q$ since $h_*+l\le4D+O(1)$ by (15)–(16). This gives $O(e^{4D}(C_6 C_4)^{\omega(q)}/q)$ after integration. Sum with the multiplicity of rotations at most $4\cdot2^{\omega(q)}$ and use the Euler product as in (11). We may use $C_5=10$.

First discard bins with $\log q>100(N+1)(1+\log(2U))^2$. Their original weight is summable over $U,N$ by (22) with $C_4=1$. In the remaining range the number of bins at $U,N$ is polynomial in $N+1$ and $1+\log(2U)$. Equations (19) and (21) sum the divided weights to at most
$$
                       \ll e^{-0.004N}(1+\log(2U))^{O(1)}
$$
by absorbing polynomial factors in $N$. To restore the divisor factors choose a fixed $t>0$ small enough that $0.004(1-t)-10t>0$, and use Hölder with powers $1-t,t$ of this estimate and (22) with $C_4=C_3^{(1-t)/t}$. The bound becomes $O(e^{-c_1N}(1+\log(2U))^{C_7})$ with fixed $c_1>0,C_7$. It is summable since $N+1\ge c_*\log(2U)$ and $U$ is dyadic. This completes the fixed case outside (13). The same argument at bounded $U$ works for every $N$, without (13).

Combining with (14), the normalized weight of off-diagonal comparisons in the originally large groups in the fixed case is bounded. The diagonal and the small groups cost at most three times the total arm weight. Restoring the factor $\Omega n^2$, Cauchy–Schwarz on the groups of total weight $\gg\Omega n^2$ gives (1). This and §6 complete the proposed proof.

**Scope.** For example, on arbitrary histories one can use point steps at $(0,0)$ or $(1,0)$, earlier digits selecting between them, interspersed with full lines in either direction, translated as desired, and planes with highly dependent coordinates. The two point values can differ on one side only. All such descriptions concern the actual conditional laws of a uniform allowed label. Simply specifying a tree of possible symbols may bias early laws through its numbers of completions. The [separate argument with separated points](unbalanced-axes.md) uses three single-label estimates for a subcase and supplies the tests adapted above.

Positive fractions of $P$ satisfy the same result with a new density constant. Thus all but an arbitrarily small fixed fraction of pins see $\gg n/\sqrt{\log(2n)}$ distances, and the tree argument of [Graph assembly](../pin-scales/graphs.md) applies. No general graph theorem or unrestricted [Erdős 604](https://www.erdosproblems.com/604) follows. The next question is how to treat intermediate projection widths, where even after fixing the input labels the free output digits may have many possible targets.

Run the [standard-library checks](check_free_points.py) and compare with [the saved output](free-points-results.txt). These check the small-displacement order rules in the split coordinates, the fixed-label lift counts, the two-label gain, the concentration calculation and the exponent inequalities. They do not verify the asymptotic proof or its dependencies.
