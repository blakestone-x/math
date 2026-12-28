# Intermediate marginal widths chosen on the whole history

**28 December 2026 · Proposed proof for independent review**

[Grid guide](README.md) · [Free points](free-points.md) · [Variable widths](widths.md) · [Checks](check_intermediate.py) · [Output](intermediate-results.txt)

## 1. Result

Let $0<\epsilon,\delta<1$, $C,K,L_0\ge1$ and $\rho>0$ be fixed. Take $1\le Q\le m^{1-\epsilon}$ and any nonempty set $S$ of Gaussian integer residues modulo $Q$. Let $P$ be a subset of relative density at least $\delta$ among the sites of $[0,m)^2\cap\mathbb Z[i]$ reducing into $S$, with $|P|=n\ge2$.

Reveal a uniform label in $S$, first on the nonsplit part including 2 jointly, then on the split prime powers in any fixed order. At $p^k\Vert Q$, $p\equiv1\bmod4$, use the two coordinates modulo $p^k$. On **each feasible history** write $m_i$ for the support size of marginal $i$ on its full coordinate, $i=1,2$. Assume
$$
 \begin{gathered}
     m_i\le p^{L_0},\qquad
     \max_{a\bmod p^k}\Pr(x_i=a\mid\text{history})\le C/m_i,\\
     \max_{a\bmod p}\Pr(x_i\equiv a\bmod p\mid
                          \text{history})\le C/\min(p,m_i),\qquad i=1,2,\\
     \min_i m_i\ge K^{-1}\big(\log(2+\log(\max_i m_i))\big)^{1+\rho}.
 \end{gathered}                                                           \tag{1}
$$
Here $x_i$ is the next symbol on side $i$. The width ceiling is automatic if $k\le L_0$. Neither the joint support size nor either marginal width need be specified in advance, and the coupling can be arbitrary.

**Claim.** Writing $D_x(P)$ for the number of positive distances at $x$,
$$
                \sum_{x\in P}D_x(P)\gg_{\epsilon,\delta,C,K,L_0,\rho}
                                   n^2/\sqrt{\log(2n)}.                    \tag{2}
$$

At a squarefree split level this allows a switch among individual symbols, uniform products of two sets of size $\lfloor\sqrt p\rfloor$, permutation graphs of arbitrary size, and the full plane. The choices can depend on previous split symbols. One may also take very different marginal sizes such as $\lfloor p^{1/3}\rfloor$ and $\lfloor p^{4/5}\rfloor$ with uniform marginals. The hypotheses concern the law obtained by counting completions. In particular no uniformity of the joint law on each next support is assumed.

The last condition of (1) allows much greater imbalance still. For example with $0<\rho\le1$ one support may have size $p$ and the other $\lceil(\log\log(3p))^2\rceil$. It rules out a bounded projection paired with an unbounded one, a case treated for some other families in [Free points](free-points.md).

We use **FP** for that note, including its sieve on the free digits, kernel estimates, two-rotation deletion and small rotations at an exceptional scale with the dependencies there. We use [Variable widths](widths.md) (VW) §2 for spacing. These are internal proof candidates.

Even a tiny log width difference can repeat at many primes. A factor $C$ per such prime could destroy any saving. We average over the pin using the geometric mean of the **endpoint** laws. Kneser’s finite addition theorem gives a uniform gap when a support decreases in the relevant range. If the rotation is congruent to one too often for this method, we return to the ordinary two-input probabilities and fix one label to identify a weighted set of congruences. There is no minimum nonzero weight.

## 2. A distance between histories

Take $M=\lceil m/Q\rceil$, $X=M^\theta$ with $\theta$ sufficiently small and fixed, and $H$ a large fixed dyadic integer. Work at large $m$. Let $\mathcal P$ be **all** split divisors of $Q$ through $X$. Write $\mu$ for uniform probability on $S$, $T_0$ for labels with at least $\delta M^2/4$ retained sites. As in FP, $\mu(T_0)\gg_\delta1$ and $n\asymp_\delta M^2|S|$. Use the same letters for sites and their labels.

At $p\in\mathcal P$ let $m_{x,i}$ denote a support size on the past of $x$, with $k=v_p(Q)$. For a sufficiently large constant $B$, chosen before $H>2B$, set
$$
 \begin{aligned}
 t_{x,i}&=\log\max(B,\min(p^k/2,m_{x,i})),\\
 r_p(x,y)&=\max_i |t_{x,i}-t_{y,i}|,\qquad
 R_*(x,y)=\sum_{p\in\mathcal P} r_p(x,y),\\
 L(x)&=\sum_{p\in\mathcal P}(t_{x,1}+t_{x,2}).
 \end{aligned}                                                            \tag{3}
$$
This is a pseudometric. The local weights are known before drawing the current symbols and $r_p\le L_0\log p$. In ratios of support sizes replacing logs by $t$ incurs $O_{C,B}(1)$ error per prime.

A history is small if $\max_i m_{x,i}\le B$. On every other history both first-digit maximum atoms are below $1/2$ by (1) for large $B$, since $p\ge(\max_i m_{x,i})^{1/L_0}$. Call a nonsmall history near if both first marginals have counting $\ell^1$ distance at most $p^{-1/10}$ from uniform, far otherwise. For near histories at $p>H$, both $m_{x,i}\ge p/2$ and both maximum first atoms are at most $2C/p$.

For $H\le Y<X$ to be chosen, test at all split primes $Y<p\le X$, using $k=v_p(Q)$ possibly zero. Use the tests of FP §2 with test 1 precisely when $k>0$ and both histories are near. Thus test 1 requires distinct first digits on side one with the clipping factors there. Test 2, used otherwise, requires order exactly $k$ on the first side having order at least $k$, if any, and gives constant weight $1-1/p$ when neither qualifies.

Let $W(x,y)$ denote the product weight. Write $\Omega$ for the product of $1-1/p$ over the tested primes, $\Omega\asymp\sqrt{\log Y/\log(2n)}$. Use $\mathcal K=\prod\mathcal K_p$ for the kernel of FP, with test 1 normalized by $1-1/p$ and local kernel one elsewhere, and $d\Lambda=\mathcal K\,d\mu^2$. The near bounds give all of FP (2), including the eighth moment, with our kernel. It has conditional row and column masses at most one. The upper and dense-class lower weights per pair of classes are $O(\Omega M^4\mathcal K)$ and $\gg_\delta\Omega M^4\mathcal K$ as in FP, before deleting zero arms.

## 3. A common ball and two selections of arms

For each dyadic $U\ge H$ use radius $s_U=U^{0.04}$ and threshold $\eta_U=U^{-0.04}$. For a ball of this radius use masses under $\mu$ restricted to its intersection with $T_0$, without renormalizing. Say that $p\in\mathcal P$ in $[U,2U)$ is exceptional for this ball if

* a side-one residue at some depth through $k$ and its complement both have mass at least $\eta_U$, or
* the far histories have mass at least $\eta_U$.

Let $R$ be the largest dyadic scale with **one ball** for which at least $R^{0.8}$ primes are exceptional, if there is one. This differs from FP where the ball can vary with the prime. Put
$$
                    Y=\exp(R^{0.24}),\qquad \eta=R^{-0.04}.
$$
Here $2R<Y<X$ for large $H$, and $Y=M^{o(1)}$ since $\log m\ge R^{0.8}\log R$. Call this the interval case.

Take the witnessing ball and at least $R^{0.8}/2$ exceptional primes of one kind. Use the success events of FP §3 in this common ball intersected with $T_0$. On a cut the pin misses the residue and the endpoint hits it. For the second kind the pin is far. Each such rectangle has $\Lambda$-mass at least $\eta^2/2$ by FP (2). Keep arms with success fraction $s(x,y)\ge a_0=c_0\eta^2$ for small fixed $c_0$. As in FP their total weight even after multiplication by $s(x,y)$ is $\gg\eta^2\Omega n^2$, by averaging and the dense-class lower bound. Both labels lie in the common ball.

Otherwise we are in the fixed case and set $Y=H$, $\eta=1$. By the six-cycle argument of FP (4) choose one reference label $w$ with
$$
 R_*(x,w),R_*(y,w)\le3R_*(x,y),\qquad L(x)\ge L(y)                          \tag{4}
$$
on a family of label pairs in $T_0^2$ of $\Lambda$-mass $\gg1$. This uses symmetry to orient a long edge by our own $L$ and gives initial weight $\gg\Omega n^2$. Define
$$
 d_p(x,z)=\max(0,t_{x,1}-t_{z,1},t_{x,2}-t_{z,2}).
$$
On either oriented arm with endpoint $z$ we have $\sum_p d_p(x,z)\ge R_*(x,z)/3$. Indeed all increases together cost at most all decreases by orientation, and the latter sum is at most $2\sum_p d_p$. The local maximum absolute difference is at most $d_p$ plus the local increases.

### Agreement pruning in the fixed case

Let $I_p(x,y)$ indicate agreement on at least one side modulo $p$. Given any small fixed $\tau>0$, choose $B$ large enough and require
$$
             \sum_{p\in\mathcal P} r_p(x,y) I_p(x,y)
                   \le \tau R_*(x,y)+C_1 .                                \tag{5}
$$
This loses arbitrarily little $\Lambda$-mass, with $C_1$ sufficiently large. In fact at any positive $r_p$ at least one of the histories has maximum support size greater than $B$ and at least $\exp(r_p)$. Writing $a$ for that maximum, $p\ge a^{1/L_0}$, so the smaller of $p$ and either support size there is at least a constant times $(\log(2+\log a))^{1+\rho}$ by (1). Thus agreement on either side is unlikely under independent symbol draws. For the conditional argument normalize each local kernel to a probability and retain its mass, at most one, as an outside factor. The normalized kernel has density at most four against independent draws by FP §2, since at test 1 the mean is at least half for large $H$. This changes all the following probability estimates by at most a constant per opportunity.

For $0<r_p\le1$ this chance tends uniformly to zero as $B$ grows. In particular the conditional mean of $\exp(r_p(I_p-\tau))$ is at most one by $e^r-1\le(e-1)r$ for $0\le r\le1$. Exponential Markov gives the desired assertion for these primes.

For each $j\ge0$ follow the successive opportunities $2^j<r_p\le2^{j+1}$. They are recognizable before drawing each pair of symbols. The conditional chance at each is at most
$$
         b_j=O_{C,K,L_0,\rho}\big((\max(1+j,\log(2+\log B)))^{-1-\rho}\big).
$$
The chance some prefix of these opportunities has at least a $\tau/2$ fraction of agreements is $O_\tau(b_j)$ for large $B$. Indeed for length $a$ use $2^a b_j^{\lceil a\tau/2\rceil}$ by conditional sampling, padding with failures after the last opportunity. Sum by the value of the ceiling. The sum of $b_j$ over $j$ tends to zero by dominated convergence. Except on this small event in the union of the bins, agreements spend at most $\tau$ times the total weight of each bin. This proves (5). The choice of $\tau$ in §7 will be independent of $B$.

## 4. Comparisons and fixed-label estimates

Use FP §4, deleting zero arms and imposing the exterior cutoff on split primes outside $Q$ through $Y$ as in [Marginals (4)](marginals.md). Its size $O(\eta^{-2}\log Y)$ is $O(R^{0.32})=o(\log m)$ in the interval case or bounded in the fixed case. The loss is arbitrarily small compared with the reserve by the auxiliary upper sieve. Group by pin, positive length and both orders at split primes above $X$, without small-prime records. This costs a bounded number of groups per pin and length since $\log X\gg\log m$.

In a group write $z=x+u(y-x)$ for distinct arms, $u=\alpha/\beta$ a reduced Gaussian rotation, $q=N\beta\le2m^2$ with Gaussian norm $N$. Each $p^r\Vert q$ is split, with the orders changing by $r$ on the two sides in opposite directions. No prime above $X$ changes. Every passed first order at $p>Y$ through $X$ is at most $k$, so changes there are in $\mathcal P$. The exterior cutoff and the prime support of $Q$ give $m^{o(1)}$ candidates as in FP. Use the two-rotation deletion of FP §4 in originally large groups (at least four arms), losing $o(\eta^2\Omega n^2)$ and leaving $q\le M^{1/2}$ there. Smaller groups need no deletion.

Bound comparisons in the originally large groups with weight $W(x,y)W(x,z)$ in units of $\Omega n^2$. We use the comparison integral of FP §4 over independent inputs, lifted uniformly through $Qq$, with output integral and allowed. Equivalently at each prime use Haar probability on integral lifts given the symbols. This integral upper bound costs one fixed sieve constant. At unchanged primes we can use the normalized first-arm kernel alone or reverse the roles of $y,z$ and use $u^{-1}$. At changes, dropping a normalized test costs at most $(1-1/p)^{-1}$. Label restrictions and necessary conditions may be retained. Write
$$
                V=R_*(x,y)+R_*(x,z),\qquad
                V_q=\sum_{p\mid q,\ p\in\mathcal P}
                              (r_p(x,y)+r_p(x,z)).
$$
In the interval case $V\le4R^{0.04}$. In the fixed case $V_q\le\tau V+2C_1$ by (5), since both arms have an order at least one on some side of each changed prime.

### One label

Fix any one of $x,y,z$, reversing when necessary. If $V_q\le A$ the conditional integral for one rotation, uniformly even in the lifts of the fixed label, is
$$
                    \ll e^A C_2^{\omega(q)}/q,                             \tag{6}
$$
where $\omega(q)$ counts distinct primes. On unchanged levels use the conditional row bound. At $p^r\Vert q$ outside $Q$ integrality costs $p^{-r}$. At a change in $\mathcal P$ let $i$ be the expanding side and $a$ the varying input, either $x$ or $y$. A prescribed output coordinate modulo $p^k$ determines that input coordinate through $k+r$ digits, since both $u$ and $1-u$ expand on this side. Therefore the mass before tests is at most
$$
              C p^{-r} m_{z,i}/m_{a,i}
                 \ll_{C,B} p^{-r}\exp(r_p(x,y)+r_p(x,z)).
$$
Use the full atom bound in (1) for a single input value and uniformity of its lift. All three widths are known from the pasts. Throughout the proof such conditional upper bounds multiply on restricted paths by dividing the local kernels by their masses, retaining those masses in the expectation, then applying any aggregate bounds on the paths counted.

### Two labels

For $U$ large use all nonidentity rotations with prime factors of $q$ through $2U$, still within the comparison restrictions. Suppose $V\le A$. Let $p_0>Y$ be a specified prime in $\mathcal P$ required to change, with **small output history there**. For any event $\mathcal E$ on the two input labels the total cost is
$$
                  \ll e^A(\log(2U))^{O(1)}
                                     p_0^{-1}\Lambda(\mathcal E)^{1/2}.    \tag{7}
$$
Indeed fix both labels and retain $d\Lambda$ as in FP §5. At a change in $\mathcal P$ each expanding output value costs at most $p^{-r}$ in lifts. The prescribed prime costs $\le Bp_0^{-r}$ and elsewhere the expanding side $i$ requires $x_i=y_i\bmod p$ and costs at most
$$
      \min(1,m_{z,i}p^{-r})\ll_{C,B}
                      e^{r_p(x,z)}\min(1,m_{x,i}p^{-r}).
$$
Charge all exponential factors to $e^A$. Outside $Q$ simply use $p^{-r}$. Signed prime powers determine the rotation up to four units. For $m'\le p^{L_0}$,
$$
            \sum_{r\ge1}\min(1,m'p^{-r})\ll_{L_0}\min(1,m'/p)
$$
by a geometric series after the first $\lceil L_0\rceil$ terms. Thus after extracting $O_B(1/p_0)$ by summing powers there, the Euler sum is bounded by a power of $\log(2U)$ times the product, over remaining $p\in\mathcal P$ through $2U$, of
$$
                1+C_3\sum_i \min(1,m_{x,i}/p)
                                    1_{x_i=y_i\bmod p}.
$$
The conditional second moment of this factor under the two-input law with $\mathcal K_p$ is at most $1+O(1/p)$. Indeed the increment is bounded and has conditional mean $O(1/p)$ by the first atom bound for $x$ in (1) and $\mathcal K_p\le2$. Multiplication and Cauchy–Schwarz give (7).

For (6) the elementary Euler bounds needed below are
$$
 \sum_{q(u)\ {\rm supported\ through}\ 2U}
             C_2^{\omega(q)}q^{-1+v}\ll(\log(2U))^{O(1)},
 \qquad v=1/\log(2U),                                                      \tag{8}
$$
with an extra $O(1/p_0)$ for requiring one prime $p_0$ in the denominator. Use at most $4\cdot2^{\omega(q)}$ rotations per norm, geometric series and $p^v\le e$.

## 5. Small variation and the interval case

Let the largest prime of $q$ exceed $Y$ and lie in $[U,2U)$ with $U$ dyadic. Consider the interval case, or just
$$
                        V<0.001\log(2U)                                   \tag{9}
$$
in the fixed case. In both cases all three labels lie in one predetermined ball of radius $U^{0.04}$ intersected with $T_0$. Indeed in the fixed case use the center $w$ by (4) for sufficiently large $H$, and otherwise keep the original center since $U>R$. For this ball there are fewer than $U^{0.8}$ exceptional primes in the interval. Use $A=0.001\log(2U)$ for both (6) and (7), valid also in the interval case for large $H$ since $2U>Y$.

For each possible largest prime $p_0$, (6) and (8) give $O(e^A(\log(2U))^{O(1)}/p_0)$. This suffices for the exceptional primes. At any other prime, the presence of a far history saves another factor $\eta_U$ by fixing that label in (6). If none is far, there cannot be a mixture of small and near histories since a change from $B$ to at least $p_0/2$ in (3) would contradict the bound on $V$. Three near histories would give two passed first orders zero, also impossible. Hence all are small.

On this ball take the deepest side-one residue of mass at least $\eta_U$, allowing the empty prefix. If the whole mass is below $\eta_U$, simply fix any label for that saving. Otherwise the complement of the chosen residue has mass below $\eta_U$ by nonexceptionality, so the presence of any label outside it is handled too. With all three inside, the first orders differ and are at most $k$. Their minimum is at least the prefix depth, so that depth is below $k$ and the arm of larger order agrees at the next depth. Partition the labels in this residue in the ball and $T_0$ into the next-depth sets $A_j$, each of mass below $\eta_U$. As in FP §3,
$$
       \Lambda\left(\bigcup_j A_j\times A_j\right)
            \ll\left(\sum_j\mu(A_j)^{15/8}\right)^{1/2}
            \le\eta_U^{7/16}
$$
by Cauchy–Schwarz and the eighth moment of the composed kernel. Use (7) with this event after orienting the agreeing arm as input.

Summing over $p_0$ now gives
$$
     \ll (2U)^{0.001}(\log(2U))^{O(1)}
                       (U^{-0.2}+\eta_U^{7/32})\ll U^{-0.006}.
$$
All constants here may be taken independent of $H$ after fixing $B$. In particular the profiles include primes through $H$. This is summable and the sum is $o(\eta^2)$ in the interval case as $H$ grows.

### All changes through $Y$

In the fixed case with bounded largest prime we may instead use §7 below, and units cost $O(1)$ directly. In the interval case take $U=Y$ in (8). By (6) with $A=4R^{0.04}$ we may discard $\log q>R^{0.36}$ at cost $o(\eta^2)$ since $0.36-0.24>0.04$.

Apply the argument of FP §6 in the originally large groups. For cuts, join arms sharing at least an $a_0^2/2$ fraction of successes. An independent set has sum of success fractions at most two by the second moment argument there. At shared successes $1-u$ has positive order on the cut side since the endpoints agree through the cut while the pin differs earlier. Thus a joined edge requires
$$
               \log(4q)\ge\log N(\beta-\alpha)
                             \gg R^{0.8-0.16}\log R,
$$
impossible for the remaining denominators.

For the other kind of exception join every distinct pair in each originally large group. Each retained pin is far at $\gg R^{0.8-0.08}$ selected primes. Use the symmetric estimate of FP §6, replacing the input probabilities $fg$ on feasible paths by $(fgh)^{2/3}$ with $h$ the output law. The products agree by uniformity of complete labels. At a far level the failing marginal has maximum atom below $1/2$, so it is at counting $\ell^1$ distance at least $p^{-1/10}$ from every projection of a uniform additive coset. This gives the same stability deficit $\gg p^{-0.2}$ when $u,1-u$ are units at both sides. At tested nonsingular primes with test 1 the near bounds ensure the two matched input cosets, when within $O(p^{-1/2})$ of the laws, project uniformly on side one. The exclusion and trimming calculation of FP therefore costs at most $1+O(p^{-1-1/8})$. The other levels use the free sieve or determinant bound there.

At most $O(1+\log q)$ selected primes are changed or singular. Thus the cost per rotation is $O(q^{O(1)})\exp(-c R^{0.52})$ and summing over $\log q\le R^{0.36}$ gives $o(\eta^2)$.

In either kind retain each arm independently with probability $W$ and remove one arm per surviving joined edge as necessary. The expected remaining sum of success fractions is $\gg\eta^2\Omega n^2$, since all losses were controlled even without the success factor. Each group contributes at most three, including the originally small ones. This proves (2) in the interval case since $\eta^2\sqrt{\log Y}=R^{0.04}$.

## 6. A uniform gain from a decrease of width

For the rest we work in the fixed case. We now use an alternative integral for a fixed rotation. Only in this estimate, at every level including the nonsplit one replace $f(x)g(y)$ by
$$
                          f(x)\sqrt{g(y)h(z)},                             \tag{10}
$$
where $f,g,h$ denote the conditional laws of the three symbols. Their supports are still required. The products are identical on complete feasible triples because the full label probabilities are equal. Keep the same lift measures. We integrate both inputs. The previous estimates with one fixed label will be used separately.

At a change, fix the pin symbol and its lift locally. On the domain where both $y,z$ are integral, the change between these variables preserves Haar measure because multiplication by $u$ has determinant one. Cauchy–Schwarz bounds (10) after integrating $y$ by the geometric mean of the ordinary forward and reverse integrals at that pin, each retaining the other endpoint's feasibility. More explicitly one uses densities with respect to Haar measure, multiplying a symbol law by the number of residue classes. The two input and output alphabet sizes at this level agree. By the argument of (6), dropping tests, the cost is therefore at most
$$
             C_2 p^{-r}\exp(r_p(x,y)+r_p(x,z))                             \tag{11}
$$
with a possibly enlarged constant and zero profile weights outside $Q$. This does not require either endpoint law to be a product in the two coordinates.

At unchanged levels $y\mapsto z$ is bijective for given $x$. Before tests the mass is at most one by Cauchy–Schwarz, valid also for the joint nonsplit level. This bound persists with normalized tests. If either arm uses test 2, retain just that arm's free exclusion or constant weight, paying the single sieve normalization. If both use test 1 retain both. In Cauchy–Schwarz the squared weights are bounded by the original weights, and the two conditional row bounds pay the normalization after the square root. The choice whether test 1 applies is known from the pasts, so we can use these rules inside one upper sieve on each pair of lifted classes.

Call an unchanged $p\in\mathcal P$ nonsingular if $1-u$ is a unit on both sides. Otherwise $p\mid N(\beta-\alpha)$, and it is singular. At a nonsingular prime we claim that for $p>H$ the local mass with tests is at most
$$
                           \exp(-c_C d_p(x,z))                              \tag{12}
$$
for some $c_C>0$ independent of $B$ once $B$ and $H$ are large enough. This estimate uses averaging in $x$ at the current step. All the widths are determined by earlier symbols.

Indeed suppose $d=d_p(x,z)>0$ and choose a side $i$ attaining it. Let $a=m_{x,i}$, $b=m_{z,i}$. Then $a>B$, $b<p^k/2$, $a/b\ge e^d$. First drop tests, costing at most $(1-1/p)^{-1}$. Before this normalization the bound is $\sqrt{Cb/a}$ by Cauchy–Schwarz over $x,y$. In the forward factor fix $y$ and use the unit $1-u_i$ to bound the chance of landing in the allowed $z_i$ support by $Cb/a$, while the reverse factor is at most one. This suffices for large $d$.

Here is a uniform gap for bounded $d$. Denote the laws of the full coordinate modulo $p^k$ on side $i$ by $F,G,J$ for the pin and two endpoints. By Cauchy–Schwarz on each fiber the untested mass is at most
$$
          \sum_s F(s)\sum_t\sqrt{G(t)J(\lambda s+\nu t)}
$$
with $\lambda,\nu$ units modulo $p^k$. If this exceeds $1-\xi$, a set $E$ of $F$-mass at least half has inner sum at least $1-2\xi$. Then $|E|\ge a/(2C)$ by (1), and $E$ meets at least two residues modulo $p$ by the first-digit bound since $p>H$ and $a>B$. In counting $\ell^2$, the vector $\sqrt{J(\lambda s+\nu\,\cdot)}$ for each $s\in E$ is within $2\sqrt\xi$ of $\sqrt G$. Consequently translation by any element of $\lambda(E-E)$ moves $\sqrt J$ by at most $4\sqrt\xi$.

Put $A=\lambda(E-E)$. A sum of $l=\lceil 8C\rceil$ copies of $A$ contains at least $2b$ elements. Indeed for nonempty $D\subseteq\mathbb Z/p^k$, either $D+A$ is the whole group or its stabilizer $H'$ is contained in $p\mathbb Z/p^k$. In the latter case $A$ meets at least two cosets of $H'$. Kneser's addition theorem for finite abelian groups gives
$$
       |D+A|-|D|\ge |A+H'|-|H'|\ge |A|/2\ge a/(4C).
$$
Start with $D=\{0\}$ and use $a\ge b$ and $p^k>2b$. Each such translation moves $\sqrt J$ by at most $4l\sqrt\xi$. Taking $\xi>0$ small in terms of $C$ gives autocorrelation greater than $3/4$ at every such shift. This contradicts the sum of all autocorrelations being $(\sum\sqrt J)^2\le b$. Hence there is a gap independent of $B$, preserved up to a constant factor after the normalization for $H$ large. Together with the large-$d$ bound this proves (12).

## 7. Large variation and the singular primes

Use a dyadic interval $[U,2U)$ for the largest prime of $q>1$ and the integer $N=\lfloor V\rfloor$ (here $N$ without argument is a bin index). It suffices to treat $N+1\ge0.001\log(2U)$, as well as all $N$ for $U\le H$. In the following estimates we may replace $U$ by $\max(U,H)$ in logarithmic factors and smoothness bounds.

Reverse the comparison if needed to have $R_*(x,z)\ge V/2$. Thus $\sum d_p(x,z)\ge V/8$. The contribution through $H$ is bounded in terms of $H$ and changed primes contribute at most $\tau V+O(1)$. Take $\tau<1/64$ for now.

If the nonsingular primes above $H$ contribute at least $V/32$, use (10)–(12). The aggregate cost before summing over rotations is
$$
               \ll C_2^{\omega(q)}q^{-1}\exp((\tau-c_C/32)V).
$$
Summing by (8) saves an exponential in $N$ times a power of $1+\log(2U)$ for $\tau<c_C/64$.

Otherwise singular primes above $H$ contribute at least $V/16-O_H(1)$. Since $d_p(x,z)\le r_p(x,w)+r_p(z,w)$, one fixed-label choice $j=x$ or $j=z$ gives weights $a_p=r_p(j,w)$ on $p\in\mathcal P$ above $H$ with
$$
                  \sum a_p\le3(N+1),\qquad
                  \sum_{p\mid N(\beta-\alpha)}a_p\ge N/32-O_H(1).          \tag{13}
$$
The first inequality is (4). Fix the label $j$ before counting rotations and revert to (6), which costs at most $O(e^{\tau N} C_2^{\omega(q)}/q)$.

For clarity, VW (2) with its denominator divisor set to one bounds the sum of $C_2^{\omega(q)}/q$ over these smooth nonidentity rotations with $f\mid N(\beta-\alpha)$ by
$$
                     \ll (\log(2\max(U,H)))^{O(1)} f^{-1/2}                \tag{14}
$$
for any squarefree product $f$ of split primes. The estimate uses angular separation after fixing congruences, followed by Cauchy–Schwarz with the Euler estimate. It does not require the primes of $f$ to be small.

Take $\sigma=1/(8L_0)$ and expand
$$
       \exp\Big(\sigma\sum_{p\mid N(\beta-\alpha)}a_p\Big)
            =\prod_p(1+(e^{\sigma a_p}-1)1_{p\mid N(\beta-\alpha)}).
$$
Using (14) termwise, the cost of inserting this factor in the rotation sum, besides the power of the logarithm, is at most
$$
        \prod_p(1+(e^{\sigma a_p}-1)p^{-1/2})
             \le \exp\big(3\sigma H^{-3/8}(N+1)\big)
$$
since $a_p\le L_0\log p$. By (13) this gives a saving $\exp(-\sigma N/64+O_H(1))$ for large $H$, uniform in the fixed label. Average over that label and absorb the $e^{\tau N}$ loss for $\tau<\sigma/128$. This argument needs only the total list weight, even when very many positive weights are arbitrarily small.

Choose $\tau$ satisfying all these inequalities, then $B$, then $H$. Both cases have a bound of the form
$$
                O_H(e^{-cN}(1+\log(2U))^{C_4})
$$
with $c>0$. This is summable over the required bins since $U$ is dyadic. Together with §5 the off-diagonal cost is bounded in the fixed case. Diagonal terms and groups originally of size at most three cost at most three times the total arm weight, which is $O(\Omega n^2)$ by §2. Cauchy–Schwarz with the retained weight $\gg\Omega n^2$ and boundedly many groups per pin and length gives (2). This completes the proposed proof.

## 8. A family and the remaining gaps

Take three split primes $r>q>p$ tending to infinity within a factor two, $Q=rqp$, $m=Q^2$. At $r$ choose uniformly between $(0,0)$ and $(1,1)$. According to this selector, put the uniform diagonal set
$$
                \{(j,j):1\le j\le\lfloor\sqrt p\rfloor\}
$$
at one of $q,p$, putting $(0,0)$ at the other. These are the actual conditional laws in decreasing order, since the number of completions is the same for both selector values. Such triples may also be concatenated independently. Condition (1) holds with fixed constants. The earlier [single condition](support.md) has largest atom times largest support at least $\lfloor\sqrt p\rfloor$ at both varying levels.

At the same modulus no mask of FP with fixed constants can have overlap bounded below as a fraction of **both** masks, even if the other mask changes the order. In that mask, at either varying prime, an active first coordinate lands in the entire permitted set of first values with probability $O(p^{1/2-0.99})$ including its history event. Thus a fixed fraction of both masks in common would leave a fixed fraction of our labels with inactive first coordinate in the competing mask at both primes, since the two fractions imply comparable mask sizes. But conditional on our selector, our free diagonal variable is uniform and independent of everything else. On revealing in the competing order, any earlier symbols therefore specify at most boundedly many possible first values for that variable on an inactive step, at cost $O(1/\sqrt p)$ under our law. This is a separation from those hypotheses. A single selector can of course be handled by restricting to one branch.

### An extension allowing discarded symbols

There is a version of (1) on just part of each transition law. Choose a subset of acceptable next symbols at each split level and history. Apply the probability bounds of (1) to the **subprobability** on these symbols, using the original law of a uniform label in $S$ and giving the other symbols mass zero. Use arbitrary positive integers $m_i\le\min(p^k,p^{L_0})$ bounding the two acceptable support sizes from above, still satisfying the minimum-width inequality of (1). Suppose the sites of $P$ whose labels use acceptable symbols throughout constitute at least a fixed $\delta'$ fraction of *all* available sites for $S$. Then (2) holds with dependence also on $\delta'$.

We give the modifications, since simply conditioning on survival through the last step could change all the atom bounds.

* Restrict the sites used to those surviving, using $\delta'$ for dense classes and keeping the original $S,\mu$ in the proof. This costs at most a fixed factor in $n$. Define small histories by the same $m_i$. For other histories write $a$ for the acceptable mass. Require $a\ge 1-p^{-1/10}$ for nearness, and apply the two closeness tests to the conditional first marginals among the acceptable symbols. All other nonsmall histories are far. At a near history $m_i\ge p/2$ and the conditional maximum first atoms are $O_C(1/p)$.
* In the kernel on the whole label space, reveal the acceptance flag of each current input before testing and apply test 1 only on two accepted symbols from near histories, using their conditional laws. This inserts a level of kernel one, exactly as for the inactive reveal in FP §2. All mixing, coincidence and conditional mass bounds persist. In (5) count agreement only if both symbols are accepted. Its conditional chance has the same upper bound, since the agreement estimate uses the subprobability of one prescribed first digit before the flags are revealed. The arms selected for comparison are accepted throughout.

* In all comparison estimates impose acceptance on each input and output. Thus (6) uses a bound on an accepted atom and an upper bound on the number of acceptable output values. For (7) include the acceptance indicators in the increments of the Euler factors before averaging under $\Lambda$. Their conditional means are still $O(1/p)$ by the same subprobability bound.
* For the symmetric estimate of §5 factor out the product of the three acceptable masses to power $2/3$, using normalized acceptable laws on the remaining symbols. A zero factor gives zero. A far pin with small acceptable mass already gives a deficit $\gg p^{-1/10}$, and otherwise the previous stability estimate applies. At tested primes the clipping is exactly for the normalized accepted laws when both histories are near. On complete accepted paths the original product identity still holds since we have made no change in the probabilities of those symbols.
* For (10) use the three subprobabilities directly. All untested Cauchy bounds remain valid with total masses at most one. When both tests are of type 1 the row bounds for the accepted laws still suffice. In the gap argument $F,G,J$ are now subprobabilities. An average exceeding $1-\xi$ still forces $F(E)\ge1/2$, and squared norms at most one suffice for the same $\ell^2$ distance and translation bounds. An autocorrelation at shift $v$ is the inner product of $\sqrt J$ and its translate by $v$. Here $\sum J\ge (1-\xi)^2$ by Cauchy–Schwarz from the same average, so small enough $\xi$ still forces the autocorrelations used in §6 above $3/4$. The singular-prime argument is unchanged.

This proves the extension. In particular the entire discarded part can have arbitrarily uneven probabilities. The retained support and imbalance requirements still constrain which paths can be used.


### Scope and checks

The minimum-width condition in (1) enters the summable opportunity bounds in (5). With a bounded coordinate and an unbounded one, agreement on the bounded side can be automatic even when the other width changes substantially. Applying the same deletion at such primes therefore fails. A next test is to allow arbitrary switching among **one-sided intermediate intervals** in addition to the present family, even with all split exponents one. FP deals with broad lines by charging opposite directions separately, but its two-label estimate would lose an unbounded number of output choices on intermediate supports. Another gap is a transition with substantial probability at many different scales which cannot be reduced to a single acceptable range on enough complete paths.

There is also a pitfall in replacing the predictable $t_i$ by realized information $-\log\Pr(x_i)$ to address nonuniformity. Against a point at $(0,0)$ take a transition at $p>2T+2$ with mass $1-1/T$ at $(1,1)$ and the remainder uniform on $(0,b)$ for $2\le b\le T+1$. Let $r$ be the maximum absolute difference of the two realized marginal log probabilities, and $I$ indicate agreement on at least one side. On the rare branch $I=1$ and $r=2\log T$, while on the common branch $I=0$ and $r=-\log(1-1/T)$. Hence $\mathbb E(rI)/\mathbb E r\to1$. Even the two realized information values on the rare branch are within a factor two. Repeating independent draws with fixed large $T$ defeats a small-fraction estimate of the form (5) for these scores by the law of large numbers. This concerns a proposed probabilistic step outside (1), without implying a counterexample to (2).

The conclusion persists on fixed positive fractions under the original full hypotheses, so the usual almost-all-pins and tree consequences of [Graph assembly](../pin-scales/graphs.md) follow there. This is neither an unrestricted planar proof of [Erdős 604](https://www.erdosproblems.com/604) nor a bound for every correlated mask.

Run the [exact standard-library checks](check_intermediate.py) and compare with the [saved output](intermediate-results.txt). They test complete and restricted path weights, clipping, changes and reversal in the lifted variables, the gap and sumset arguments including proper stabilizers at prime powers, and the expansion over singular primes. They do not prove the asymptotic statements, the stated classical inputs or the arguments in the linked notes.
