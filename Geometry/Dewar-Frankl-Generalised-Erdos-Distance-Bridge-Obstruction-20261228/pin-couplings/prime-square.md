# Moving cosets at bounded split powers

**28 December 2026 · Proposed partial result for independent review**

[Grid guide](README.md) · [Continuation for large variation](three-labels.md) · [Scores](scores.md) · [Drift](drift.md) · [First-digit fibers](fibers.md) · [Checks](check_prime_square.py) · [Output](prime-square-results.txt)

## 1. Result and reduction

Fix $0<\epsilon,\delta<1$ and an integer $K\ge1$. Take $1\le Q\le m^{1-\epsilon}$ with $v_p(Q)\le K$ at split primes $p\equiv1\bmod4$. Allow arbitrary exponents on the nonsplit part including 2. Let $S$ be any nonempty set of Gaussian residues modulo $Q$. Take $P$ of size $n\ge2$ and relative density at least $\delta$ in the sites of $[0,m)^2\cap\mathbb Z[i]$ reducing into $S$. Reveal a uniform label in $S$ jointly on the nonsplit part, then on split prime powers in **decreasing prime order**.

At split $p^k\Vert Q$ use the two coordinates modulo $p^k$. For a label $x$ let $t_x(p)$ be the two scores of the observed marginal values given its past, from §2. Put $\psi(r)=\min(r^2,r)$ for $r\ge0$. Use
$$
 R_*(x,y)=\sum_{p\in\mathcal P}\psi(\|t_x(p)-t_y(p)\|_\infty)
$$
over the split divisors $\mathcal P$ through $X=\lceil m/Q\rceil^\theta$, with $\theta>0$ sufficiently small as in [Drift](drift.md) (D). We can use all split divisors in the next hypothesis. As in D, $\sqrt{R_*}$ is a pseudometric by concavity of $\sqrt\psi$ and Minkowski.

**Bounded variation criterion.** Suppose at least $\delta'>0$ times the number of available sites for $S$ belong to $P$ and have labels of pairwise $R_*$ at most a fixed $B$. Then for $D_x(P)$ counting distinct positive distances,
$$
         \sum_{x\in P}D_x(P)
                    \gg_{\epsilon,\delta',K,B} n^2/\sqrt{\log(2n)}.         \tag{1}
$$
The scores are always computed under the original uniform law on $S$. In particular the criterion allows the first digit to be determined by the whole preceding history and the next digit to be broad.

**Reduction without the criterion.** For arbitrary masks in this setting the interval case of D is sufficient for the conclusion, with the tests and selection below. In the fixed case we bound the comparisons of D §3 with $R_*(x,y)+R_*(x,z)\le 0.001\log(2U)$ when the largest changed prime lies in $[U,2U)$ above the testing threshold. This needs the common reference condition of D (4), or just membership of the three labels in one predetermined ball at this scale. We give the precise reduction in §§4–5. Section 6 gives a separate orientation estimate for the remaining work.

We use D, [Scores](scores.md) (S), [First-digit fibers](fibers.md) (F), [Intermediate widths](intermediate.md) (IW) and their dependencies as internal proof candidates. The new counting step uses the prefix **before** the largest changed prime. Fixing both complete input labels there can forfeit a saving when a change moves just one digit. Constants below may depend on $K$.

## 2. Scores respecting all digits

For $1\le k\le K$ a cell of depth $j$ fixes the residue modulo $p^j$, with the whole alphabet at depth zero and singletons at depth $k$. Use the rooted tree of cells with the children indexed by the next digit. Write
$$
             b_i=\frac{c_p}{\lceil i^{3/2}\rceil},\qquad
               \sum_{i=1}^p b_i=1,\qquad b_1=c_p\ge1/3.
$$
Let $\mathcal H_j$ be the convex hull of the laws obtained by permuting these $p$ weights separately at every node as the conditional distribution on its children, down to depth $j$, then continuing uniformly. Thus $\mathcal H_0$ contains just the uniform law.

Write $\chi(s)=s+s^2/4$. For a probability law $f$ on the $p^k$ symbols maximize $\sum_i f_i\log w_i$ over
$$
 \begin{gathered}
     w=\sum_{j=0}^k (s_j-\chi(s_{j+1}))h_j,\qquad h_j\in\mathcal H_j,\\
    s_0=1,\qquad 0\le s_1\le1/2,\qquad
    0\le s_j,\quad \chi(s_{j+1})\le s_j\ (1\le j\le k),\qquad s_{k+1}=0.
 \end{gathered}                                                            \tag{2}
$$
Fix a maximizer for each $f$, which exists by compactness, and take $t_f(i)=-\log w_i$. This includes S §1 for $k=1$. At $k=2$ the coefficients are $1-\chi(s_1),s_1-\chi(s_2),s_2$. Feasible vectors remain feasible under all permutations preserving the tree, including affine permutations modulo $p^k$.

For any feasible $w'$ with parameters $s'_j$,
$$
 \begin{aligned}
 &w_i\ge 7/(16p^k),\qquad \sum_i w_i\le1,\qquad f_i\ll_K w_i,\\
 &\mathbb E_f\frac{w'}w
     \le1-\frac14\sum_{j=1}^k (s_j-s'_j)^2
                      \max_{h\in\mathcal H_{j-1}}\mathbb E_f\frac h w .
 \end{aligned}                                                            \tag{3}
$$
Indeed interpolate the parameters linearly with weights $1-\alpha,\alpha$. Also interpolate the weighted vectors of (2) linearly. At depth $j-1$ the new coefficient has extra available mass $\alpha(1-\alpha)(s_j-s'_j)^2/4$. Allocate it to any member of $\mathcal H_{j-1}$. This realizes a feasible vector, so the right derivative of the objective at zero proves (3). For the atom bound take $s'_1=1/2$, $\chi(s'_{j+1})=s'_j$ for $1\le j<k$, with the product $b_1^k$ assigned to $i$ in $h'_k$. Then $s'_k\gg_K1$. The first two elementary bounds follow directly from (2).

### Rare agreements on full symbols

If $t=t_f(i)$ is large and $X$ has law $f$, then
$$
                   f_i\ll_K e^{-t/4}\Pr_f(t_f(X)\ge t/(2K)).              \tag{4}
$$
Let $E=\{a:t_f(a)<t/(2K)\}$, $m_0=|E|\le e^{t/(2K)}$. Since $p\gg_K e^{t/K}$ by (3), $m_0+1\le p$ for large $t$. When $s_k$ is sufficiently small in terms of $K$, (3) gives $f(E)\ll_K m_0/p+s_k$, hence $f(E)\le1/2$, which suffices.

Otherwise put $v_i=f_i/w_i$. Varying $h_k$ shows it maximizes $v\cdot h_k$. Every generating product with positive coefficient in a convex representation must maximize it too. Assign to each node the optimal weighted average of $v$ below it, with $v$ itself on the leaves. At each node the product orders children by decreasing such averages, by rearrangement and positivity of all path weights. Follow the path to $i$. If every child taken has rank at most $m_0+1$, its weight is at least $b_{m_0+1}^k$. At the first failure, some child among the first $m_0+1$ has subtree disjoint from $E$. Its average is at least that of the child leading to $i$, which is at least $b_1^{k-j}v_i$ for a child at depth $j$ by choosing the largest weights down to $i$. Thus in either case
$$
        \sum_{a\notin E}f_a\ge s_k\sum_{a\notin E}h_k(a)v_a
                    \ge s_k b_{m_0+1}^k v_i\gg_K e^{-3t/4}v_i.
$$
This proves (4).

With the kernel below this proves S (5) for agreement **modulo $p^k$**. In S (6) take the thresholds for $j_Y,t_{Yi}$ to be $s/(8K)$ in place of $s/8$. In the last case the reference coordinate is below $s/(4K)$, so a score of at least $s/(2K)$ gives $j_X\ge s/(4K)$ for large $s$. Apply (4) there and (3) in the other cases. This gives decay $O_K(e^{-s/(8K)})$ times $\Pr(j_X\ge s/(8K))+\Pr(j_Y\ge s/(8K))$. The integration in S §3 works with exponent $1/(64K)$, since the normalized kernel density is at most four and its marginals dominate half the independent marginals. This pruning need not hold on agreements of shorter prefixes.

## 3. Near laws and tests

At large split $p$ call a history near if each marginal is within $\varepsilon_p=p^{-1/10}$ in counting $\ell^1$ of the uniform law of a cell on its side. Otherwise it is far. Each approximating cell is unique because two distinct choices are disjoint or have overlap at most $1/p$.

For a cell $C$ of depth $j$, put $N_C=p^{k-j}$ and let $\gamma_j$ be the maximum possible $w(C)$ over (2). Write $\sigma_1=1/2$, $\chi(\sigma_{i+1})=\sigma_i$ for $1\le i<k$. At large $p$ this maximum is attained by setting $s_i=\sigma_i$ through $j$, $s_i=0$ afterwards, and choosing the largest weights along the path to $C$ in each distribution used. This gives constant value $\gamma_j/N_C$ there, with $\gamma_j\gg_K1$.

Indeed put $a_i=b_1^{\min(i,j)}p^{-(j-i)_+}$. Each $h_i$ has mass at most $a_i$ on $C$, and so
$$
 w(C)\le\sum_{i=0}^k(s_i-\chi(s_{i+1}))a_i
       =a_0+\sum_{i=1}^k\left((a_i-a_{i-1})s_i-a_{i-1}s_i^2/4\right).
$$
Through $j$ these summands increase, as $a_i/a_{i-1}=pb_1$. After $j$ only negative squares remain. All the bounds can be attained simultaneously, proving the assertion. For example $\gamma_0=1$ and $\gamma_1=b_1/2+7/(16p)$.

If $f$ is within $\varepsilon_p$ of uniform on $C$, the competitor just given, (3) and Cauchy–Schwarz give
$$
           1\ge\frac{\gamma_j}{w(C)}
                    \left(\sum_{i\in C}\sqrt{f_i/N_C}\right)^2
                \ge\frac{\gamma_j}{w(C)}(1-O(\varepsilon_p)).
$$
For the last step use $\sqrt{f_i/N_C}\ge\min(f_i,1/N_C)$. The negative square immediately after $j$ gives $s_{j+1}\ll_K\sqrt{\varepsilon_p}$ if $j<k$. Terms in (2) up through $j$ are constant on $C$, and the remaining terms have total mass at most $s_{j+1}$. Consequently
$$
          w_i\ge(\gamma_j-O_K(\sqrt{\varepsilon_p}))/N_C\qquad(i\in C).
$$

Define the core of a near law by requiring on **both** coordinates membership in the indicated cell and $w_i\le\gamma_j(1+p^{-1/100})/N_C$. The overweight fraction in $C$ under its uniform law is $O_K(\sqrt{\varepsilon_p}\,p^{1/100})$ by the last estimate and $w(C)\le\gamma_j$. Returning to $f$, the excluded probability is $O_K(p^{-1/25})$. Each score on the core is
$$
                      (k-j)\log p-\log\gamma_j+O_K(p^{-1/100}).
$$

### Kernel and transfer

When two histories are near with identical first-side approximating cell of depth $j<k$, and both symbols in their cores, use test 1. Require distinct digits at depth $j+1$ on side one. Give a pass weight $c_b(\alpha)c_a(\beta)$ with $\alpha,\beta$ the actual digits and $a,b$ their laws conditional on their respective cores. Use $c_b(r)=\min(1,(1-1/p)/(1-b(r)))$, taking one if $b(r)=1$. On all other pairs use test 2 of D §2, requiring order exactly $k$ on the first side of order at least $k$, or giving constant weight $1-1/p$ when neither qualifies. This includes $k=0$ outside the modulus. Any failed requirement gives zero weight. In either test a pass forces first-side order at most $k$.

Let $K_p$ be test 1 divided by $1-1/p$ when used and one otherwise. The tested digit on the core has maximum atom $O_K(1/p)$ by (3) and the upper cutoff, and distance $O_K(p^{-1/25})$ from uniform. Thus the local kernel has all row and column masses between $1-O_K(1/p)$ and one, and total mass $1-O_K(p^{-1-1/25})$ by S §2, revealing the two core flags first.

We also have the following transfer for either coordinate of the first input $X$ with the second input $Y$ fixed. Let $f$ be the chosen marginal and $w'$ any feasible competitor on that alphabet, allowing any tree-preserving permutation. Then
$$
                  \mathbb E_X K_p(X,Y)\,Z\le1+O_K(p^{-1-1/100}),
                  \qquad Z=\frac{w'(X_i)}{w(X_i)} .                        \tag{5}
$$
Suppose test 1 is possible and $Y$ is in its core. Otherwise use (3). For a point cell $Z$ is constant on the core so the row bound suffices. For a cell $C$ of depth $j<k$ let $Z_0$ be the mass in $C$ of the terms of $w'$ up through depth $j$, divided by $\gamma_j$. On the core $Z\ge Z_0-O_K(p^{-1/100})$ and
$$
                 \mathbb E(Z\mid\text{core})
                          \le Z_0+O_K(p^{-1/100}+s'_{j+1}).
$$
Indeed the early terms of $w'$ are constant on $C$, and the expectation of the later terms divided by $w$ is $O_K(s'_{j+1})$ by (3).

Write $m_0$ for the core mass of $X$, $A=a(\beta)$ and $b_0=\min(A,1/p)$. On this core $K_p$ vanishes on the exclusion and is otherwise at most $1/(1-b_0)$. Hence
$$
 \mathbb E(K_p-1)Z
       \le\frac{m_0}{1-b_0}
           \big[b_0\mathbb E(Z\mid\text{core})-A(Z_0-O_K(p^{-1/100}))\big]
       \ll_K p^{-1}(p^{-1/100}+s'_{j+1}).
$$
Choosing $h\in\mathcal H_j$ with $h(C)=b_1^j$ gives $\mathbb E_f h/w\gg_K1$ by the same Cauchy bound as for $w(C)$. Use $s_{j+1}\ll_K p^{-1/20}$ and absorb the term involving $s'_{j+1}$ by the $(s_{j+1}-s'_{j+1})^2$ term of (3), proving (5). The exclusion can be on a different coordinate from the ratio.

## 4. Setting up comparisons

Use D §§2–3. Put $M=\lceil m/Q\rceil$ and take $H$ sufficiently large, fixed and dyadic. Use $\mu$ uniform on $S$ and $T_0$ the labels carrying at least $\delta M^2/4$ sites of $P$, so $\mu(T_0)\gg_\delta1$ at large $m$. For (1) restrict to the indicated subset of sites and use $\delta'$ instead of $\delta$ throughout, keeping $\mu$ unchanged. The new size is comparable to $n$.

Use the tests in §3 at all split primes $Y<p\le X$, with $H\le Y<X$ as below. Write $W(x,y)$ for the product weight and
$$
      \Omega=\prod_{\text{tested }p}(1-1/p)
                           \asymp\sqrt{\log Y/\log(2n)}.
$$
Put $\mathcal K=\prod K_p$ on labels over tested divisors of $Q$ and $d\Lambda=\mathcal K\,d\mu^2$. For this kernel and also **any initial product** in reveal order, denoted by $L$, we have
$$
          \|L-1\|_{2\to2}\ll_K Y^{-1/30},
                        \qquad\sup_x\|L^2(x,\cdot)\|_8\ll_K1,               \tag{6}
$$
with norms and compositions under $\mu$.

Indeed the conditional row and column bounds, local mean estimate, and $O_K(1/p)$ absolute row and column sums of $K_p-1$ suffice for the telescoping estimate of [Adaptive axes §2](adaptive-axes.md) as used in D (3). The exponent losses there are unchanged. For the second bound, when two tests against an intermediate symbol both use test 1, they necessarily use the same cell and next digit. For distinct forbidden digits of masses $a,b$ in the intermediate core law the conditional average of the product is at most one by $1-a-b\le(1-a)(1-b)$ and clipping. For identical digits allow $1+2/p$ by one row bound. With one outside endpoint fixed, coincidence in the same cell and core has conditional probability $O_K(1/p)$ in the other. Thus each factor in the eighth moment costs $1+O_K(1/p^2)$, as in D. These arguments also work when one reveals untapped symbols with kernel one.

The full-box upper and dense-pair lower bounds on the sum of $W$ are respectively $O(\Omega M^4\mathcal K)$ and $\gg_\delta\Omega M^4\mathcal K$ per pair of labels, by the same one-band sieve as in D. Test 1 is a label weight and each free condition in test 2 is one affine exclusion.

### Selection and the integral

For dyadic $U\ge H$ use $R_*$ balls of radius $U^{0.04}$ and threshold $\eta_U=U^{-0.04}$. For one ball use $\mu$ restricted to its intersection with $T_0$, without renormalizing. A prime of $\mathcal P$ in $[U,2U)$ is exceptional if the far histories have mass at least $\eta_U$ or if some first-side residue at **any depth through $k$** and its complement both have that much mass. Take the largest dyadic $R$ with at least $R^{0.8}$ exceptions for one ball, if it exists.

* In this interval case put $Y=\exp(R^{0.24})$ and $\eta=R^{-0.04}$. As in D we have $2R<Y<X$. Retain one kind with at least $R^{0.8}/2$ exceptions and both labels in the witnessing ball and $T_0$. Success requires the pin far in the first kind, or the pin missing and endpoint hitting the chosen residue in the second. Each success rectangle has $\Lambda$-mass at least $\eta^2/2$ by (6). Retain arms with success fraction at least $a_0=c_0\eta^2$ for small fixed $c_0$. By D §2 the sum of $W$ times this fraction is $\gg\eta^2\Omega n^2$.
* Otherwise put $Y=H$, $\eta=1$. In this fixed case use the six-cycle argument of D (4) for $\sqrt{R_*}$, obtaining a fixed label $w$ with
$$
                     R_*(x,w),R_*(y,w)\le9R_*(x,y)
$$
on arms in $T_0^2$ of total weight $\gg\Omega n^2$. We may orient by any antisymmetric comparison on two labels, keeping ties, by symmetry. We can also apply the full-coordinate agreement pruning of §2 with reference scores $t_w$, as in D (5).

Use IW §4 with [Free points §4](free-points.md) as in D. Delete zero arms and use the exterior cutoff on split primes outside $Q$ through $Y$. Group by pin, positive length and the two split orders at each prime above $X$, at bounded cost per pin and length. In groups originally of size at least four use the two-rotation deletion. The inputs to these steps are unchanged. In particular the cutoff is $O(\eta^{-2}\log Y)$, changes above $Y$ are confined to divisors of $Q$ through $X$ with exponent at most $k$ by the order bound of §3, and there are $m^{o(1)}$ candidate rotations. These steps leave the indicated order of starting weight.

Write a comparison of distinct surviving arms in an originally large group as
$$
            z=x+u(y-x),\qquad u=\alpha/\beta\ne1,\qquad
                         q=N\beta=N\alpha\le M^{1/2}
$$
for a reduced Gaussian rotation with Gaussian norm $N$. At a change $p^r\Vert q$ one side expands by $p^r$ and the other contracts. Use the IW §4 upper integral for the comparison weights $W(x,y)W(x,z)$, in units of $\Omega n^2$. It uses independent labels $x,y$ and Haar lifts, requiring integral allowed output. At unchanged levels we can retain the input kernel and drop any other label requirements for upper bounds. Dropping a normalized test at a change costs a bounded factor. As in D §3, impose requirements by indicators, without conditioning the input laws on success.

Let $V=R_*(x,y)+R_*(x,z)$. For $V\le V_0$, the integral for a given rotation with **one label fixed**, uniformly also in its lifts, costs
$$
                         \ll e^{V_0} C_K^{\omega(q)}/q,                     \tag{7}
$$
where $\omega$ counts distinct prime divisors. Reverse for fixed $z$. Outside $Q$ a change costs $p^{-r}$. At a change in $\mathcal P$ let $a$ be the varying input, $i$ the expanding side. A prescribed full output on $i$ specifies $a_i$ through $k+r$ digits since both $u_i$ and $1-u_i$ have order $-r$. Its mass is at most $O_K(e^{-t_{ai}})p^{-r}$ by (3). Insert the factor $\exp(t_{ai}-t_{zi})$ and sum over output symbols using $\sum e^{-t_{zi}}\le1$ on this side given the previous output history. Unchanged levels use row bounds. Restoring the factors costs at most $\exp(V_0+O(\omega(q)))$ by the triangle inequality through $t_x$ and $r-\psi(r)\le1/4$. The same argument bounds the integral over a **suffix** starting at the largest change, after fixing the two earlier input prefixes and their lifts. Invalid output pasts give zero. The sum of the two variations restricted to this suffix is still at most $V_0$ on the paths counted.

## 5. A saving from the prefix

Let the largest changed prime $p_0>Y$ be in $[U,2U)$ with $U$ dyadic. Consider
$$
                              V\le V_0=0.001\log(2U).
$$
This holds in the interval case since $V\le8R^{0.04}$ and $2U>Y$. All labels lie in one predetermined ball for the scale intersected with $T_0$. In the fixed case use the center $w$ by §4 for sufficiently large $H$. In the interval case keep the original center. In either case there are fewer than $U^{0.8}$ exceptions in the interval for this ball.

By IW (8), summing (7) with $p_0$ specified costs $\ll_K e^{V_0}(\log(2U))^{O_K(1)}/p_0$. This suffices for exceptional primes. For any other prime, fix a far label if present for an additional $\eta_U$ factor, or an off-core label in a near history for $O_K(p_0^{-1/25})$. Thus we can take all three symbols near and in their cores. The three first-side depths must agree, since by §3 unequal depths give a score difference at least $\log p_0-O_K(1)$, impossible in this range.

Write $j$ for that depth. The two first-side orders differ, and their minimum is strictly below $j$. Indeed if both were at least $j$, the three first-side cells would be identical. For $j<k$ test 1 forces both orders exactly $j$, and at $j=k$ test 2 forces both exactly $k$.

Choose the deepest first-side residue in the ball intersected with $T_0$ of mass at least $\eta_U$, allowing depth zero. If even the whole mass is smaller fix any label for this saving. Otherwise its complement has mass below $\eta_U$ by nonexceptionality, so fix a label outside if present. With all three inside, the residue depth $l$ is at most the smaller order, hence $l<j$. Orient the comparison with the larger-order arm as input. Then $x,y$ agree through depth $l+1$. Each residue class there inside the chosen set has mass below $\eta_U$.

**The agreeing residue is predictable.** Denote the parts at depth $l+1$ by $A_b$, restricting also to near first-side depth at least $l+1$ and symbols in their cores. Membership in $A_b$ may require the complete label. But for each prefix before $p_0$ at most one index $b$ is possible, since the approximating cell is determined by that prefix and contains the actual first-side coordinate on the core. The longer arm need not agree on the entire symbol.

Let $L$ be the initial kernel product strictly before $p_0$. All these levels are unchanged by **decreasing prime order** and the choice of $p_0$. Thus one can bound their joint measure by $L$ times independent prefix laws, with lifts as needed. Write $a_b(\xi)$ for the conditional probability of $A_b$ given one prefix $\xi$. With two prefixes $\xi,\xi'$ and their lifts fixed, the two marginal densities of the suffix integral against the respective conditional label laws are at most the bound (7). This uses (7) once with $x$ fixed and once with $y$ fixed, in the same forward comparison. Membership of both labels in $A_b$ therefore costs at most (7) times $\min(a_b(\xi),a_b(\xi'))$. Since at most one index contributes, the sum of these minima is at most
$$
                       \left(\sum_b a_b(\xi)a_b(\xi')\right)^{1/2}.
$$
Cauchy–Schwarz over prefixes, using $\int L\,d\mu^2\le1$, gives the extra factor
$$
 \begin{aligned}
  \left(\sum_b\int_{A_b\times A_b}L\,d\mu^2\right)^{1/2}
   &\le\left(\sum_b\int_{A_b\times A_b}L^2\,d\mu^2\right)^{1/4}\\
   &\ll_K\left(\sum_b\mu(A_b)^{15/8}\right)^{1/4}
       \le\eta_U^{7/32}.                                                   \tag{8}
 \end{aligned}
$$
Here $L^2$ denotes composition. For the first inequality apply Cauchy–Schwarz to $\sum_b\langle 1_{A_b},L1_{A_b}\rangle$, using disjointness, then use (6). The crucial use of the prefix product in (8) lets the two suffixes have arbitrary dependence.

As in D §3 we can now sum over $p_0$, at cost
$$
        \ll_K (2U)^{0.001}(\log(2U))^{O_K(1)}
                    (U^{-0.2}+\eta_U^{7/32})\ll_K U^{-0.006}.
$$
The dyadic sum is bounded, and in the interval case it is $o(\eta^2)$ as $H$ grows.

### Completing the two claims

In the interval case with all changes through $Y$, use (7) with $V_0=8R^{0.04}$ and IW (8) to remove $\log q>R^{0.36}$ at cost $o(\eta^2)$. For the cut kind of success join arms sharing at least $a_0^2/2$ fraction of successes, in each originally large group. An independent set has sum of success fractions at most two by [Free points §6](free-points.md). At shared successes the endpoints agree through a residue where the pin differs earlier, so $1-u$ has positive order there. Thus joined pairs require $\log(4q)\gg R^{0.8-0.16}\log R$, impossible at the remaining denominators.

For the far kind join all distinct arms in each originally large group. Use the symmetric integral of D §3, replacing the two next-symbol probabilities $fg$ by $(fgh)^{2/3}$ for input laws $f,g$ and output law $h$ at their actual symbols. The full products agree by uniformity on complete labels. At unchanged nonsingular levels, meaning that $u,1-u$ are units on both sides, [One-sided chains §4](../pin-depth/one-sided-chain.md) gives conditional sum at most one before tests, and deficit $\xi$ implies $O(\sqrt\xi)$ proximity in counting $\ell^1$ to matched uniform additive cosets. They project onto uniform cells. A far pin therefore gives deficit $\gg p^{-1/5}$ at a selected nonsingular prime. These primes are untested.

At tested nonsingular primes the only extra check is test 1. A deficit at least $1/p$ pays the normalization. Otherwise if test 1 is possible, the matched input cosets project to the same approximating cell on side one by uniqueness. Under uniform input cosets, agreement on the next digit has probability $1/p$ even conditional on any one symbol of the triple. For fixed output the first input remains uniform on its coset, the output belongs to the indicated first-side cell, and $y-x=u^{-1}(z-x)$. Thus deleting both off-core sets of relative mass $O_K(p^{-1/25})$ under the input cosets costs that same fraction up to constants of the excluded event. Trim all three cosets also to relative probability error $p^{-1/8}$ as in D, losing a further $O(p^{-3/8})$ fraction by the $O(p^{-1/2})$ distance. This leaves excluded tilted mass at least $(1-O_K(p^{-1/25}))/p$, giving normalized cost at most $1+O_K(p^{-1-1/25})$. Test 2 alone gives no increase.

The determinant bound of D §3 applies elsewhere. Each retained pin is far on $\gg R^{0.8-0.08}$ selected primes, of which at most $O(1+\log q)$ are changed or singular. Thus the cost per rotation is $O(q^{O(1)})\exp(-c R^{0.52})$, summing to $o(\eta^2)$. As in D, retaining independently with probability $W$ and removing one arm per surviving joined edge leaves expected sum of success fractions $\gg\eta^2\Omega n^2$, and each group contributes at most three. This gives (1) since $\eta^2\sqrt{\log Y}=R^{0.04}$.

For the bounded variation criterion in the fixed case choose $H$ with $2B\le0.001\log H$. All comparisons above $H$ are covered by (8) and its accompanying cases. When all changes are through $H$, sum (7) with $V_0=2B$ by IW (8) at cost $O_{K,H,B}(1)$, including the boundedly many units. Thus the sum of squared group weights is $O_{K,H,B}(\Omega n^2)$, including diagonal terms and originally small groups by the full-box bound. Cauchy–Schwarz with the starting weight $\gg\Omega n^2$ and boundedly many groups per pin and length proves (1). Without the criterion the fixed case still needs estimates at larger variations.

## 6. An independent orientation lemma

This section applies to any finite sequence of pairs of real numbers $d(p)$. In the application take $d(p)=t_x(p)-t_y(p)$. Put, for $0<s\le1/2$,
$$
 \begin{aligned}
    L_s(d)&=\log\left(1-s+\tfrac{s}{2}(e^{d_1}+e^{d_2})\right),\\
    C(d)&=\tfrac12\sum_{i=1,2}\log((1+e^{d_i})/2),\\
    A_s(d)&=L_s(d)-2sC(d).
 \end{aligned}
$$
Take $0<\lambda\le1/4$ and orient by choosing the common sign of the sequence so that
$$
       \sum_p\big[L_\lambda(d)-\lambda C(d)\big]
             \ge\sum_p\big[L_\lambda(-d)-\lambda C(-d)\big].                \tag{9}
$$
This permits the six-cycle selection in §4. Define
$$
 D_y=\max\left(\sum_p L_\lambda(d),\ \sum_p L_{\lambda^3}(d)\right),
 \qquad M_\pm(d)=\max(0,\pm d_1,\pm d_2).
$$
For $A_0\ge\lambda^{-2}$ and sufficiently small $\lambda$ we obtain the bounds
$$
 \begin{aligned}
     &\lambda\sum_p\psi(\|d(p)\|_\infty)\ll D_y,\\
     &\sum_{p:\ M_\pm(d)\ge A_0} M_\pm(d)
                              \le(1+O(\lambda))D_y
                                 \qquad\text{for each sign}.              \tag{10}
 \end{aligned}
$$
Thus either total of large increases or decreases can individually be charged almost in full. The maximum defining $D_y$ is taken **after** summation. Small signed differences can contribute linearly, so no reverse comparison to the sum of $\psi$ is asserted.

Indeed $A_s\ge0$ by log concavity applied to the numbers $1,(1+e^{d_1})/2,(1+e^{d_2})/2$ with weights $1-2s,s,s$. Uniformly in $s$ we have
$$
  A_s(d)\ll\psi(\|d\|_\infty),\qquad
  C(d)+C(-d)=\sum_i\log\cosh(d_i/2)\asymp\psi(\|d\|_\infty).
$$
The first follows from zero value and gradient at zero and uniformly bounded second derivatives on the unit ball, then linear growth. The second follows by Taylor expansion and linear growth at infinity. From (9),
$$
   \sum L_\lambda(d)\ge\sum A_\lambda(-d)
                                +\lambda\sum(C(d)+C(-d)).
$$
This proves the first line of (10). Use
$$
                A_s(d)\ge(1-2s)M_+(d)-\log(2/s)
$$
since $C(d)\le M_+(d)$. Applying this to $-d$ at $s=\lambda$ and using nonnegativity elsewhere gives the minus estimate. For the plus estimate observe that $2\lambda\sum C(d)\ge-\sum A_\lambda(d)$ since $\sum L_\lambda(d)\ge0$. Hence
$$
  D_y\ge\sum L_{\lambda^3}(d)
       \ge\sum A_{\lambda^3}(d)-\lambda^2\sum A_\lambda(d)
       \ge\sum A_{\lambda^3}(d)-O(\lambda D_y).
$$
Now use the same lower bound on $A_{\lambda^3}$ on the large positive terms. For both parameters $\log(2/s)/A_0=O(\lambda)$, completing (10).

For explicit constants put $J=C(d)+C(-d)$. Then $A_s(d)\le L_s(d)+L_s(-d)\le8J$. Indeed the exponential of the middle expression is an average of $\cosh(d_i-d_j)$ with $d_0=0$. Use $\cosh(a-b)^2\le\cosh(2a)\cosh(2b)$ and $\cosh(2a)\le\cosh(a)^4$ twice. In the preceding argument this gives
$$
 (1-3\lambda)\sum_{M_-\ge A_0} M_-\le D_y,\qquad
 (1-2\lambda)\sum_{M_+\ge A_0} M_+\le(1+8\lambda)D_y ,
$$
since $\lambda\log(2/\lambda)\le1$ and $2\lambda^2+\lambda\log(2/\lambda^3)\le2$ for $\lambda\le1/4$.

### Compatibility with the rotation integral

With $y$ fixed and $x$ varying, at unchanged nonsingular levels the output is an affine permutation on each side. By (5),
$$
   \mathbb E_x K_p(x,y)\exp L_s(t_x-t_z)
                                     \le1+O_K(p^{-1-1/100}).              \tag{11}
$$
The competitors are determined by the output history. As in D (20) extend the weights to every output when upper bounding this expectation. At singular $p$ with order $v>0$ of $1-u$ on each side, the insertion $\exp((L_s(t_x-t_z)-v\log p)_+)$ costs $O_K(1)$ by the preimage bound of F §4 and (3). Thus both parameters in (10) have their own estimates. If needed one can split comparisons by the maximizing parameter before applying a bound.

At $p^r\Vert q$ in $\mathcal P$ write $P_p=r\log p$ and let $i,i'$ be the expanding and contracting sides as before. The following signed local costs also hold. With either input fixed including lifts the integral on feasible outputs, multiplied inside by $\exp(-G)$, is $O_K(p^{-r})$, where
$$
 \begin{array}{ll}
  y\ \text{fixed}&G=\min(P_p,t_{zi}-t_{xi},P_p+t_{zi'}-t_{xi'}),\\
  x\ \text{fixed}&G=\min(P_p,t_{zi}-t_{yi},2P_p+t_{zi'}-t_{yi'}).
 \end{array}
$$
Bound the maximum of the three exponential factors by their sum. The first is trivial and the second is the calculation of (7). For the third, the coefficient $1-u_{i'}$ is a unit with $y$ fixed, whereas $u_{i'}$ has order $r$ with $x$ fixed. Each contracted value therefore has at most one or at most $p^r$ preimages respectively. Use (3) on the input and sum the output weights. No marginal independence is required.

## 7. Example, checks and limits

For example take an arbitrarily long sequence of split primes $p_i\ge P_0\,2^i$, each to exponent two, and a nonsplit power $3^e$. Use all nonsplit labels. For each of them and each prime choose the two first digits arbitrarily as functions of that label. Allow every pair of lifts except one, independently across primes. Take $Q$ the resulting product and $m=Q^2$.

Even if the split order changes, each projection is supported above just one first digit on $p_i$ full values. It violates both alternatives of F for large $p_i$. Moreover with either condition on a normalized acceptable law as in F §5, each projection of its support would have size at most $C$ at $p_i>C$, giving acceptable mass at most $C^2/(p_i^2-1)$. Thus the criterion of F §5 cannot capture a fixed fraction by discarding symbols in that reveal model.

Each marginal is within $O(p_i^{-2})$ of uniform on its cell by counting the omitted pair. By §3 the labels in the cores at all primes have mass $1-O(\sum_i p_i^{-1/25})$. On these labels $R_*$ is bounded by $O(\sum_i p_i^{-1/50})$. For $P_0$ sufficiently large in terms of $\delta$, these classes still carry a positive fraction of all sites in $P$, since the boxes have equal size here. This gives (1).

Run [the diagnostic](check_prime_square.py) and compare with its [saved output](prime-square-results.txt). It tests the hierarchy, clipping and order calculations, a finite prefix estimate and orientation inequalities. It cannot establish uniform asymptotics or the input sieve and stability arguments.

The constants in the hierarchy depend on the depth bound. The prefix estimate uses that all earlier levels are unchanged and that the required matching digit is fixed on the cores. A full-coordinate agreement may be rare even when agreement of the first digit is certain. The [companion argument](three-labels.md) treats large variation at such partial agreements by counting comparisons with one fixed label in three different ways. The unrestricted planar [Erdős problem 604](https://www.erdosproblems.com/604) remains open here.
