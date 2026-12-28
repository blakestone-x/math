# Longer lifts for many squares with integer spacings

**28 December 2026 · AI-assisted proposed proof for independent review**

[Plane guide](README.md) · [Shared orders](shared-orders.md) · [Longer lifts](../pin-couplings/long-lifts.md) · [Checks](check_shared_lifts.py) · [Output](shared-lifts-results.txt)

## 1. Result and arithmetic reduction

Let $[M]=\{0,\ldots,M-1\}$, $L=\log(2M)$ and $P$ be a set of $n\ge2$ sites. Fix $A,C\ge1$, $0<\kappa,\epsilon<1$ and
$$
                         0<r\le 3/10,\qquad 2r<\epsilon .
$$
Suppose that after one similarity
$$
 \begin{gathered}
       P\subseteq\bigcup_{i=1}^m((a_i,0)+g_i[M]^2),\qquad
       a_i\in\mathbb R,\qquad g_i\in\mathbb Z\setminus\{0\},\\
       \log |g_i|\le C L^{1-\epsilon},\qquad
          m\le M^{1-\kappa},\qquad n\ge mM^2\exp(-A L^r).
 \end{gathered}
$$
For the number $D_x(P)$ of distinct positive distances at $x$ we propose
$$
             \boxed{\displaystyle \sum_{x\in P} D_x(P)
                   \gg_{A,C,\kappa,\epsilon,r} n^2/\sqrt{\log(2n)}.}        \tag{1}
$$
For example the log density loss $O(L^{3/10})$ is allowed with step sizes up to $\exp(O(L^{0.39}))$. Any common unit for the integer steps is allowed. Thus the result includes rational relative spacings with a common denominator and all cleared numerators of log size $O(L^{1-\epsilon})$. It allows arbitrary overlap of the sets of prime divisors of the steps.

The origins may also lie on a line of **any fixed direction** relative to the axes. Section 6 includes varying rational directions represented by a primitive Gaussian integer $w$ with $\log |w|\le C L^r$.

We use [Shared orders](shared-orders.md) (SO), [Longer lifts](../pin-couplings/long-lifts.md) (LL), [Spread sieve](../pin-couplings/spread-sieve.md) (SS), [Popular powers](popular-powers.md) (PP) and their dependencies as proposed inputs. We use the abbreviations AP, MC, TL, QR, AT from LL §1. The sieve and reciprocal-prime arguments use ideas of [Price](https://hexagonmath.org/2612.03581v1). Relative to SO, our density can be much smaller and we require the spacings to have an integer normalization of controlled size. The proof keeps the original index boxes, spending different numbers of digits in pieces with different steps.

### Horizontal offsets of large height

Assume failure along a sequence with $M\to\infty$, and assign sites uniquely among pieces. We may retain pieces of total population at least $n/2$ with **rational** horizontal offsets of polynomial height in $M$ after translation. Here height on rationals is the larger absolute value of numerator and denominator in lowest terms, and is infinity off the rationals.

Indeed call an arm high when its horizontal displacement has height above $M^{20}$. At a given pin and two target pieces the equal distances satisfy
$$
        (a+g_i u)^2-(b+g_j v)^2=Z^2-Y^2
$$
where $u,v\in[M]$, $a,b$ are the offsets from the pin's horizontal coordinate and $Y,Z$ are integer vertical displacements of size at most $M^{1+o(1)}$. If there are three noncollinear pairs $(u,v)$, subtract their equations and solve the two linear equations for $2g_i a,2g_j b$. Their coefficients have size at most $M$, their integral right sides at most $M^{2+o(1)}$, and the nonzero integer determinant has size $O(M^2)$. This places all horizontal displacements here below the height threshold.

Thus in the presence of high arms in these comparisons there are at most $M$ horizontal pairs. For each with unequal horizontal squares there are at most $M^{o(1)}$ vertical pairs by factoring $Z^2-Y^2$ and the divisor bound. The number of these exceptional comparisons at a pin is $O(m^2 M^{1+o(1)})=o(n)$. Remove their first high arms. In every remaining group of high arms of equal length both absolute coordinates are fixed, giving size at most four. Hence only $o(n^2)$ arms are high. Take a pin with $o(n)$ such arms and translate its horizontal coordinate to zero. Each piece meeting a remaining target of low height has offset of polynomial height by subtracting its integer horizontal index displacement. This proves the reduction. Rename $m,n$ after the restriction and increase $A$ by a constant.

All displacements are now Gaussian rational of polynomial height. At a rational split prime $p$ fix the two local projections to $\mathbb Q_p$ and use orders $v_1,v_2$ normalized by $v_h(p)=1$. On the integer index pair each projected square step gives a primitive form times $g_i$. For an arm $d=y-x\ne0$ the sum $v_1(d)+v_2(d)$ is determined by its length. **If either order is negative**, then both equal the negative order of the horizontal offset difference since the steps are integral. In particular neither can change between arms of the same length in this case.

## 2. Popular layers and the primes left over

Write
$$
 \begin{gathered}
  T=(A+2)L^r,\quad H_0=L^{1-\epsilon},\quad
  \delta=n/(m M^2)\ge e^{-T+L^r},\qquad U=(A+3)L^{3/10}.
 \end{gathered}
$$
Use $U$ in place of the parameter $T$ in SS, as allowed by LL §7. Its threshold $U^{2.25}$ and moment sizes refer to this larger parameter. Use only split primes, with $X=M^\theta$ as in SS for sufficiently small fixed $\theta$.

Choose a fixed $\xi>0$ with $4\xi<\epsilon-2r$. Put
$$
     \beta_0=\max(0.675,1-\epsilon+r+2\xi),\qquad
                B=C_0 L^{\beta_0},\qquad B\ge (50U)^{2.25}
$$
for a fixed sufficiently large $C_0$. In particular $\beta_0+r<1$. At each split prime let $b_p$ be the largest of the following layers, with $s_{ip}=v_p(g_i)$.

* Through $L^\xi$ take the maximum $s_{ip}$ over all $i$.
* Take the largest $j\ge1$ such that $\Pr_i(s_{ip}\ge j)\ge L^{-r-\xi}$, using zero if none. Here and throughout, sample the piece $i$ using its **assigned site mass**.
* Through $B$ take $\lceil L^{1-\epsilon+r+\xi}/p^{1-\xi/2}\rceil$.

Thus above $B$ only the second prescription is used. Let $E_i=\{p:s_{ip}>b_p\}$. Then
$$
 \begin{aligned}
    &\sum_p b_p\log p\ll B,\qquad |E_i|\ll H_0,\qquad
       p\in E_i\ \Longrightarrow\ L^\xi<p<X,\\
    &\Pr_i(p\in E_i)\le L^{-r-\xi},\qquad
                   \sum_{p\in E_i}p^{-1+\xi/2}\ll L^{-r-\xi}.             \tag{2}
 \end{aligned}
$$
Indeed the first two prescriptions cost $O(L^\xi H_0+L^{r+\xi}H_0)$ by summation and averaging. The third costs $O(B+L^{1-\epsilon+r+\xi}B^{\xi/2}\log B)$ by Chebyshev and summing over integers. For the last bound of (2), primes through $B$ cost $O(H_0/L^{1-\epsilon+r+\xi})$ by the third prescription and the rest $O(H_0 B^{-1+\xi/2})$. The initial label set consists of the split primes through $B$ and every further prime with $b_p>0$.

### Prediction before imposing any tests

For a pair of original pieces $i,j$ and each $p\in E_i\cup E_j$, require
$$
           v_h(y-x)=t_{ij,p}:=\min(s_{ip},s_{jp},v_p(a_j-a_i))
                       \qquad (h=1,2).                                   \tag{3}
$$
Use infinite order for zero. The point of enforcing (3) is that at a pin whose piece is in the residual set for $p$, **all** retained arms have equal orders on the two sides there. There can be no change there at that pin. At $p>B$ with $b_p=0$ even a residual target and a nonresidual pin force two equal nonpositive orders. As observed in §1 this also precludes any change, since an arm of total order zero must have both orders zero.

Under independent uniform sampling, ignore pieces of assigned density below $\delta L^{-4}$ at cost $O(L^{-4})$. On the rest the **sum of failure probabilities** in (3) over primes and sides is bounded by a fixed negative power of $L$. At a possible failure, after dividing by the predicted power, an affine congruence modulo $p$ must hold with at least one primitive input. For $p>\exp(10U)$ this costs $O(L^4 e^T H_0(e^{-10U}+1/M))$ in total by fixing the other site. This portion can be discarded even without a sieve.

At smaller $p$ choose an input attaining the minimum step order $t_{ij,p}$. The opposite input has the prime in its residual set, since if just one is residual its order is strictly larger than the other's. In each retained piece call a raw index residue vector heavy at $p$ when its mass exceeds $p^{-2+\xi/2}$. The expected number of such observations for $L^\xi<p\le e^{10U}$ is $O(T)$. Indeed if their respective masses per prime are $d_p$, their uniform residue probabilities are at most $p^{-\xi/2} d_p$. For $h=\lceil T\rceil$ distinct primes the joint probability is at most $2e^{2T}$ times the product of the uniform probabilities by counting in the original box, since the modulus has log size $O(TU)=o(L)$. With $Z$ the number observed and $D=\sum d_p$, summing over ordered distinct primes gives
$$
        (D-h)_+^h\le\mathbb E[Z(Z-1)\cdots(Z-h+1)]
                  \le2e^{2T}(L^{-\xi^2/2}D)^h .
$$
This proves the assertion as in LL (6). The heavy part now costs $O(T L^{-r-\xi})$ by independence and (2). On the light part an affine scalar prescription has mass at most $p^{-1+\xi/2}$ by summing over the $p$ vectors on the line. Sum this over the opposite supports using (2), as in SO §4.

## 3. Index depth for different spacings

We enlarge the initial set $\mathcal B$ only at primes $B<p\le\exp(200U^2)$. All label primes lie below $X$. Unlike the common-minimum model in LL, a digit may be genuinely unavailable on one piece, even over a whole interval of orders.

For each possible label prime define $h_p$ to be the first $h\ge1$ for which the following event has probability at most $B^{-1.08}$ under two independent uniform sites:
$$
         p\notin E_i\cup E_j,\qquad
                     v_1(y-x)\ge b_p+h\ \text{or}\ v_2(y-x)\ge b_p+h ,
$$
where the nonresidual condition is required for either side. The first $h$ with $p^h\ge e^{2T}$ suffices. Indeed on any piece with $s_{ip}\le b_p$ a prescribed residue on either side cuts out fraction at most $2p^{-h}$ of its original box, by primitivity after removing $s_{ip}$ digits. Here $p^{b_p+h}=\exp(o(L))$ by (2) and the candidate range. Averaging over one site gives the bound $O(\delta^{-1}p^{-h})$. Set
$$
                         J_p=b_p+h_p .
$$

At depth $k$ in piece $i$ take the index modulus
$$
          D_{i,k}=\prod_{p\in\mathcal B}p^{(b_p-s_{ip})_++kJ_p}.
$$
Use both raw indices modulo this modulus together with the piece as the data of an index class. The reference chooses a piece uniformly, then independent uniform index residues there. The references are consistent for all increases of $k$ and of the set of primes. Write $K_k(\mathcal B)$ for the relative entropy of the law of the actual data against this reference.

### Total modulus and visibility

For $1\le k\le1+\lceil T\rceil$ and total log weight of added primes at most $2U^{2.23}$ we have
$$
        \sum_{p\in\mathcal B} J_p\log p\ll B,\qquad
           \max_i \log D_{i,k}\ll TB=o(L),\qquad
                             K_k(\mathcal B)\le T+\log2.                 \tag{4}
$$
The entropy bound follows by counting in the box once the modulus bound is known. To prove the first inequality use the collision argument of LL §3. The sum of $\log p$ is $O(B)$ by (2) and Chebyshev, including the additions since $U^{2.23}=o(B)$. The contribution of $q_p=p^{h_p-1}\le B^{10}$ to $\sum\log q_p$ is $O(B)$, using $|\mathcal B|=O(B/\log B)$.

For $q_p>B^{10}$ choose a side on which the nonresidual collision probability modulo $p^{b_p+h_p-1}$ is greater than $B^{-1.08}/2$. Residues here are in $\mathbb Q_p$ modulo $p^{b_p+h_p-1}\mathbb Z_p$, allowing offsets of negative order. Use **subprobabilities** of these symbols restricted to the nonresidual pieces. The symbols of mass at least $B^{-1.08}/4$ then carry mass $u\ge B^{-0.54}/2$, by the sum of squared masses. The event of being nonresidual and hitting this set has reference mass at most $4B^{1.08}u/q_p$. Indeed in each nonresidual piece one symbol has reference mass at most $1/q_p$. By projection onto this event the relative entropy is $\gg B^{-0.54}\log q_p$.

For any list with $\sum\log q_p=O(B)$ the corresponding lower bounds sum to at most $T+\log2$. To justify this, record the piece and the separate index residues through $(b_p-s_{ip})_++h_p-1$ digits. Box counting applies by (2). Conditional on the piece the reference is a product, so the joint relative entropy dominates the sum of the conditional costs averaged over the **actual** pieces. Each such cost dominates the binary divergence on the indicated event against the reference using those same piece masses, by convexity. The preceding upper bound on the reference probability holds for these masses too. This avoids counting the piece entropy once per prime.

If necessary take a shortest initial list of the large $q_p$ with $\sum\log q_p\ge B$. The final term adds only $O(T)$ by minimality of $h_p$. But the total is at most $O(T B^{0.54})=o(B)$ since $T\ll L^{0.3}$ and $B\gg L^{0.675}$. This proves (4).

### Extra primes and a cheap refinement

Starting at $k=1$ use $\lceil T\rceil$ successive refinements by one, including additions as in LL §3. At each new depth use the following rule until it calls for no more additions. On index classes $E$ of density at least $\delta/8$ in their own index box use mass $\mu_E=|E|/n$. For each candidate $p$ outside $\mathcal B$ consider only pieces with $p\notin E_i$, so $s_{ip}=0$. In each such class mark sites heavy at $p$ when on at least one side their symbol modulo $p$ has conditional mass greater than $\tau=U^{-2.2}$. Translation of a form has no effect on this definition. Use the two primitive projections of the step times the indices. Set
$$
        d_p=\sum_E\mu_E\Pr_E(\text{heavy at }p)
$$
using zero for the skipped pieces. If $d_p>U^{-1.2}$ add $p$ at the current depth and recompute.

This costs $\gg U^{-1.2}\log p$ in relative entropy at each addition. Indeed a side with at least half the heavy mass has reference probability for its heavy symbols at most $1/(\tau p)$ times their actual mass. Use projection and $p>B\ge (50U)^{2.25}$. The chain rule bounds the added log weight by $O(TU^{1.2})=o(U^{2.23})$, using (4) up to any first crossing of $U^{2.23}$ since a last prime adds at most $200U^2$.

Choose a refinement with total increment at most two. Use its final prime set at both depths $k,k+1$, which can only reduce the remaining increment. Then
$$
        K_{k+1}(\mathcal B)-K_k(\mathcal B)\le 2,\qquad
            \max_p d_p\le U^{-1.2},\qquad \sum_p d_p\ll U .                \tag{5}
$$
The last two bounds are for candidates still outside $\mathcal B$ at fine depth. For the sum, use the factorial moment proof of LL (6) in each fine class with $\lceil U\rceil$ primes. The reference probabilities are at most $2U^{-0.05}$ times the actual heavy masses, the density is at least $e^{-2U}$, and the new product modulus has log size $O(U^3)=o(L)$. Every fine box has sides $M^{1-o(1)}$ by (4). Skipping primes from a piece causes no change to the argument.

### Labels and extra digits

At $p\in\mathcal B$ put $e_p=\max(0,\max_i(-v_p(a_i)))$. The label of a site $x$ records both projections of $p^{e_p}x$ modulo $p^{k_p}$, where
$$
                         k_p=e_p+b_p+kJ_p .
$$
These observations are constant in a coarse index class. Let $\mu$ be the original label law, forgetting the piece and indices. Discard fine classes of density below $\delta/8$ and classes whose likelihood ratio conditional on the coarse data exceeds a sufficiently large fixed constant relative to the reference. As in LL §3 the costs are at most $n/8$ and $n/16$ by (5).

At given coarse data, the retained subprobability of fine classes is dominated by a constant times the reference conditional law. At a nonresidual prime of the input piece this supplies $J_p$ further uniform digits on either specified side, since
$$
            s_{ip}+(b_p-s_{ip})_++kJ_p=b_p+kJ_p .
$$
The choices are independent across primes under the reference. At residual primes the extra digits need not be uniform. They are still determined through the next $J_p$ digits of the index data. For a pair of pieces we shall use both conditional references before discarding the piece information.

Delete arms reaching $b_p+h_p$ on either side at a label prime where neither piece is residual. This costs $O(B^{-0.08})$ before tests by (4) and the definition of $h_p$. This event, and all failures of (3) at label primes, are constant on pairs of fine classes. For (3) only one digit of the **original indices** is needed, even if the predicted order is large. We handle these losses in §4.

## 4. Passing the predictions through the sieve

Use split primes only. Call $p\le X$ outside $\mathcal B$ ordinary for a given pair of pieces if both step orders are zero and the offset difference is integral at $p$. Both input forms are primitive there, and their difference is integral. A common translation at this prime makes both observations integral for the application of SS.

Fix the parameters $\lambda,H$ of AP as in PP §§3,5, with $H$ large after choosing $\lambda$ small. We choose $Y\ge H$ by the label selection below. The relevant bound is
$$
                            \log Y\ll B^{0.19/0.8}+O_H(1)=o(U).        \tag{6}
$$
At $Y<p\le X$ outside $\mathcal B$ test first-side nonagreement modulo $p$ at ordinary primes. Give the constant weight $1-1/p$ at the others. Write $W$ for passing the ordinary tests and $\Omega_f$ for the product of $1-1/p$ on the ordinary tests, depending on the piece pair.

### The target partition and the cost of its extra exclusions

Use SS §2 on each retained target fine class $F$, with parameter $U$ and all split primes through $X$ outside $\mathcal B$. It partitions all but at most $|F|/100$ sites into subclasses $F'$ with exceptional lists $J=J(F')$ of at most $5U^2$ primes. Both raw indices are constant modulo each such prime within a subclass. The extraction is independent of the source, forms and tests. For each ordinary prime in $J$ additionally forbid agreement on **either** side, whether or not $p>Y$. For given pieces and $F'$ the resulting extra exclusion is an event on $x$ alone.

The unsieved probability of an extra agreement on ordinary primes of $J$ is $O(U^{-0.2})$ on summing with the original class and subclass masses. The calculation in LL (12) works with the ignored pieces of (5), since both pieces at an ordinary prime are counted in the heavy rule whenever their fine classes are retained. Fixing $F'$ and the source class, a light source costs at most $2\tau$ per prime. For a heavy source and light target drop the list condition and sum the subclasses back into the fine class, then use the target light bound in that class. With both heavy use the probabilities in (5) after dropping the list. This costs altogether
$$
                  O(U^2\tau+\tau\textstyle\sum_p d_p+\sum_p d_p^2)
                              =O(U^{-0.2}).
$$
Only primes $\le\exp(200U^2)$ can occur on $J$.

### Discarding pairs of classes with excessive loss

Omit original pieces of density below $\delta L^{-4}$ as in §2. On each pair of retained fine classes measure under their actual product the sum of the following probabilities.

1. All failures of (3) through $\exp(10U)$ and at all label primes, counting the separate primes and sides, and the order deletion at the end of §3.
2. An extra agreement as above, counted when the target belongs to a retained subclass, also including the reversed event with the first class partitioned instead.

The total with the original class masses is $O(L^{-c})$ for some $c>0$ by §§2–3 and the last estimate. This symmetric test uses no choice of $Y$. Mark the class pair if its conditional sum exceeds $L^{-c/2}$. Remove classes whose marked row mass is greater than $L^{-c/4}$, losing $O(L^{-c/4})$ of the site mass by Markov. Let $T_0$ be the labels retaining at least half their original mass before subclass remainders, so $\mu(T_0)>1/2$ by the costs in §3. Keep these labels. Use only unmarked pairs of surviving classes. In particular the listed bad events constant on a class pair are now absent.

On each such pair $E,F$ use SS (1) on $E\times F'$ and sum over the retained subclasses with weights $|F'|/|F|$. This gives mean $\gg\Omega_f$ after the ordinary tests and extra exclusions, setting the weight to zero outside those subclasses. Indeed the mean extra cost of SS (1) is at most $L^{-c/2}$. The proof uses only the ordinary primes for the tests and exclusions, and the same extraction still provides SS (3) on these primes outside $J$. The upper bound is $O(\Omega_f)$. Furthermore, on any ordinary untested primes we can impose agreements on one specified side per $p^j\Vert q_f$ for $q_f\le e^{C_*U}$ at cost
$$
                              O_{C_*}(\Omega_f/q_f)                     \tag{7}
$$
by SS (2), since an agreement on an ordinary prime in $J$ is impossible.

### Transferring a failed congruence

We also enforce (3) through $e^{10U}$. A single exclusion outside the label set is determined by an affine congruence modulo $p$, possibly constant on one input. Its failure set is a disjoint union of at most $p$ rectangles by matching scalar classes. We claim each rectangle $E_1\times F_1\subseteq E\times F$ of relative side masses $s,t$ costs at most
$$
                         O(\Omega_f st+e^{-20U})
$$
in the mean on $E\times F$, even keeping only $W$ in the upper bound. This is trivial when a side mass is below $e^{-20U}$. Otherwise both subsets have density at least $e^{-22U}$ in their fine boxes. Reapply SS with parameter $50U$ and the same ordinary tests. Its upper bound without extra exclusions holds on every extracted subclass by SS §5. Repeat on the remainder of $F_1$ while its relative mass in $F_1$ is at least $e^{-20U}$, so its box density still qualifies. Every extraction removes at least a fixed fraction. The last remainder costs at most $e^{-20U}$. This proves the claim. The ordinary test primes exceed $B\ge(50U)^{2.25}$, and $\theta$ is chosen sufficiently small throughout.

Summing, the main cost is $O(\Omega_f L^{-c/2})$ by the unmarked condition and the errors cost $O(H_0e^{-10U})=o(\Omega_f)$ by (2) and the ordinary Mertens bound. Thus enforcing (3) preserves a fixed fraction on each unmarked pair.

Finally, on ordinary primes through $Y$ require
$$
                \sum_{p\ {\rm ordinary},\ p\le Y}
                     (v_1(y-x)+v_2(y-x))\log p\le C_2\log(2Y).            \tag{8}
$$
There is nothing to do unless $Y>B$. Otherwise use SS §5 on each $E\times F'$ with (6), removing cap hits and then using Markov with sufficiently large fixed $C_2$. This preserves a fixed positive fraction of the uniform lower bound. The diagonal may be subtracted as a final global cost.

### Label selection and the reserve

Use the full label law $\mu$ in decreasing prime order on $\mathcal B$, with the scores, histories, tests and balls of AP. Use PP §3 with balls intersected with $T_0$ and of mass at least a small fixed $b_0>0$ there. When there is a largest witnessing dyadic scale $R\ge H$, use its witnesses, $Y=\exp(R^{0.19})$ and $\eta=R^{-0.04}$. Otherwise use the fixed case $Y=H$, $\eta=1$. A witness requires at least $R^{0.8}$ exceptional primes, so (6) follows from $|\mathcal B|\ll B$.

At label primes above $Y$ use test 1 including clipping whenever eligible. Otherwise use constant $1-1/p$. We need the order implications of test 2 only **at changes**, as checked in §5. In particular the constant here applies also on a pair of residual inputs with high order. Put $\mathcal K$ equal to the product of these label weights divided by their corresponding factors $1-1/p$. We have
$$
       \mathcal K\ll\log(2B),\qquad
       \Omega=\prod_{Y<p\le X,\ p\ {\rm split}}(1-1/p)
                         \gg\sqrt{\log Y/L},\qquad
                         \eta^2\Omega\gg L^{-1/2}.                         \tag{9}
$$
For the first bound use the ordinary Mertens product through $B$ and the bounded reciprocal sum of at most $O(B)$ further primes above $B$. For the second use the split-prime estimate in LL. In the interval case $\eta^2\sqrt{\log Y}=R^{0.015}$.

Each surviving arm has weight $w$ equal to its product of label and free weights, including the prescribed constants. On an unmarked retained pair of fine classes the mean after §4's restrictions is between absolute positive multiples of $\Omega\mathcal K$, up to the stated global deletions. Indeed all free normalizations, including the constants at skipped primes, now multiply to precisely the required product. For the upper estimate one can also use (7) with the additional factor $1/q_f$.

Consequently the selection in PP §3 applies. To make the loss on small rectangles explicit, on a label rectangle with smaller side of mass $s$ the loss of marked class pairs against the kernel is $O(s\log(2B)L^{-c/4})=o(s)$ by the row pruning and symmetry. Both sides retain at least half their label masses on $T_0$. Each cut or either-far success contains a rectangle with larger side of mass at least $b_0/2$ and smaller side at least $\eta$ in the eligible ball. MC (6) gives kernel mass comparable to its product mass before pruning. For the either-far event orient by smaller pin label mass on this symmetric allowed relation before applying the class lower bound. The subclass partition need not be symmetric. Retain success fraction at least $a_0=c_0\eta^2$ as in PP for a small fixed $c_0$. In the fixed case the six-cycle selection, removal of ineligible balls, orientation, lists and pruning of PP §3 and AP §2 use the original law and lose only an additional $o(1)$ kernel mass to marked pairs.

This leaves weight $\gg\eta^2\Omega n^2$, including the success fraction as a multiplier in the interval case. Remove the diagonal and remaining failures of (3) beyond $e^{10U}$ globally, harmless by (9) and §2.

## 5. Order changes and the rotation integral

For each pin and positive length group by the two orders above $X$. Their sums are fixed by the length. Each nonzero displacement has polynomial height, so the sum of the absolute orders at these primes is bounded in terms of $\theta$ by the norms of the numerator and denominator. Thus the number of groups is bounded. For a comparison $z=x+u(y-x)$ in one group write $q$ for its denominator norm as in QR. Its exponent at a split prime is the gap between the two orders of the arms on either fixed side. At a change the order on the expanding side is larger on the input arm than on the output arm. The orders are nonnegative by §1.

* At a label prime, a change requires $p\notin E_i$ for the pin piece by (3), so at least one primitive input for the extra digits is available in **either orientation**. Each actual order on either arm is strictly below $b_p+h_p$. For an arm with two nonresidual pieces use §3's order deletion. For a residual target use (3), so the order is at most $s_{ip}\le b_p$. Consequently the gap is at most $J_p$, and the two scaled orders on each arm are strictly below $k_p$.
* At any prime through $X$ outside the label set a change requires the prime to be ordinary for both arms by (3) and §1. It cannot exceed $Y$ because above $Y$ both first-side orders are zero. Thus, writing $q_f$ for the part of $q$ outside $\mathcal B$, we have $q_f\le(2Y)^{C_2}$ by (8). On each expanding side modulo its exact power in $q_f$, the two inputs must agree since the output displacement is integral. This holds for $u^{-1}$ with inputs $x,z$ as well.

Fix $u\ne1$. Allow at most the unique physical output at any actual pair of inputs. Use (7) on their fine classes for $q_f$, keeping at label primes the necessary local integrality of the scaled output and its required label. These latter tests are determined by the fine classes. Indeed at a change of order $l$ the expanding coefficients $u,1-u$ have order $-l$ there, so only $l\le J_p$ additional digits are needed. The contracting side and unchanged primes require no extra digits.

Bound the weight of the second arm by one. Use the label selections on both arms and retain any needed order implications on the labels. Summing over fine classes, use the likelihood domination in §3 at the two coarse classes, paying a fixed factor per input. Under the conditional references, at each label change the prescribed extra difference on the expanding side is uniform even if the second input cannot vary there, since the pin supplies uniform digits. These prescriptions are independent across primes by the Chinese remainder theorem. Thus the output tests have exactly the same averages as with independent uniform lifts of the two labels. This replacement uses only tests of the output label and integrality, after enforcing the availability of the pin digits. We can now drop the piece restrictions and sum with the original label probabilities. As in LL (14) the weighted comparison count for this rotation in units of $\Omega n^2$ is therefore at most a constant times
$$
           \frac1{q_f}\int\mathcal K(c_x,c_y)1_{\rm required}
                         \,d\mu(c_x)d\mu(c_y)d\mathcal H .                \tag{10}
$$
Here $c_x,c_y$ are the input labels, and $\mathcal H$ supplies the independent lift digits. Reversal is done on the actual comparisons before bounding as in LL, so we can use (10) with inputs $x,z$ too. There is no factor for the number of possible output pieces.

### Completion

This is the AP integral with the factor at primes outside the label modulus. We specify the applications since the label set need not be an initial prime segment.

* Every largest change above $Y$ is labelled and all larger label primes are unchanged. The upper bounds for actual orders at changes and the imposition of test 1 verify the first-side depth and predictable residue arguments of MC §5 and AP §2. As in PP §3 it suffices to use eligible balls here and in the extra first-power saving. The cost for small variation $V\le0.001\log(2V_0)$ when the largest change is in $[V_0,2V_0)$ is $O(V_0^{-0.006})$ after summing rotations using QR (1). In the interval case this covers all changes above $Y$ since $V\le8R^{0.04}$.
* At changes through $Y$ in the interval case (10) gives the same bound $O(e^{16R^{0.04}} C_3^{\omega(q)}/q)$ as LL §6 for an individual rotation, with $\omega$ counting distinct prime divisors. QR (1) removes $\log q>R^{0.36}$ at cost $o(\eta^2)$ as $H$ increases. For a cut join arms sharing at least $a_0^2/2$ fraction of the witnesses. These put $\gg R^{0.64}$ distinct prime divisors into $qN(1-u)\le4q$, impossible. For either-far success join all distinct arms. Order the endpoints by label mass, using reversal, so the symmetric estimate of PP §5 applies with the smaller pin label mass. The deficit at $\gg R^{0.72}$ successes apart from $O(1+\log q)$ changed or singular primes gives cost $O(q^{O(1)})\exp(-c'R^{0.52})$ per rotation, summing to $o(\eta^2)$. The constant kernel when test 1 is ineligible has normalized factor one. There is no need to force further exclusions at unchanged primes. Retain arms independently with probabilities $w$ and remove one per surviving joined pair. As in LL the sum of success fractions is bounded per remaining group and its expectation in total is still $\gg\eta^2\Omega n^2$. This gives (1) by (9).
* In the fixed case eventually $Y=H<B$ and $q_f=1$. For bounded variation and changes through $H$ use QR (1) and AT (7). On the other untreated comparisons apply AP §§3–7 as in PP §5. At every change both orders on each arm are visible on the labels. In particular the agreement of the pin with the larger-order arm at the digit following the smaller order, and its disagreement with the other arm, are visible in AP §5 even for a residual target. No hypotheses on extra digits at **unchanged** primes enter the signed estimates or the limiting-family argument. Hence for suitable fixed parameters the slow pairs have bounded clique number, and the remaining bins have bounded total in units of $\Omega n^2$. The diagonal and real rotations cost at most twice the total weight, itself $O(\Omega n^2)$ by §4. As in TL §7 the weighted nonedge estimate gives $\sum_g(\sum_{(x,y)\in g}w(x,y))^2\ll\Omega n^2$ for our groups $g$. Cauchy–Schwarz with the reserve and (9) gives (1).

This contradicts failure in either case.

## 6. Directions of the line of origins

First take origins $w a_i$ with $a_i\in\mathbb R$, where $w$ is as in §1. For the height reduction alone multiply the entire configuration by $\bar w$. The offsets are horizontal, with integer step vectors of size $M^{o(1)}$. For a given pin the equation in §1 now has horizontal entries $a+u,b+v$, where the integer contributions $u,v$ and both vertical displacements have size $M^{1+o(1)}$. The same three-pair subtraction gives polynomial height. In the collinear case there are at most $M^{1+o(1)}$ distinct horizontal pairs. Each unequal-square pair still permits at most $M^{o(1)}$ pairs of vertical displacements, which suffice to specify the two sites. Thus the same reduction works. Divide back by $\bar w$, obtaining offsets $w a_i$ with rational $a_i$ of polynomial height and the original integer steps.

At $p\nmid |w|^2$ the order of a difference of offsets on each side is exactly $v_p(a_j-a_i)$. This gives all the order arguments in §§1–5 there. Use the actual two local projections of the offsets in the congruences and labels, with $e_p$ large enough to clear both sides.

At split $p\mid |w|^2$ include $p$ in the initial label set and take $b_p$ at least $\max_i s_{ip}$. This costs $O(H_0 L^r)$ in (2) since there are $O(L^r)$ such primes. They are all below $X$ for large $M$. They have no residual pieces, so (3) is never used there. Put $\nu_p=v_p(|w|^2)$ and increase $J_p$ to $b_p+h_p+\nu_p$ before taking the index moduli. This adds $O(L^r)$ to the sum in (4), and the collision proof defining $h_p$ still works for the actual offsets. If either order is below $-\nu_p$, both are negative and equal to
$$
                    v_p(a_j-a_i)+v_h(w),\qquad h=1,2,
$$
since $v_1(w)+v_2(w)=\nu_p$ and both are nonnegative. Their sum is below $-\nu_p$. Every other arm of that length must also have both orders negative, since otherwise its lower order would be below $-\nu_p$, forcing both negative. The sum then uniquely determines the ordered pair by the displayed formula. Hence at any change all orders are at least $-\nu_p$, and the gap is at most the enlarged $J_p$ by the visibility deletion. All remaining arguments apply in the original axes.

For a line of irrational slope use [Shift heights §1](shift-heights.md) on a failure sequence. Its volume is $mM^2\le n^{1+o(1)}$, the piece count is $\le n^{1/3-\kappa'}$ for some fixed $\kappa'>0$ by the hypotheses, and the matrices $g_i I$ are integral. Working over $\mathbb Q(\mathrm i)$ the conclusion after translation on whole pieces retaining at least half the sites puts all their origin differences in $\mathbb Q(\mathrm i)$. A line of irrational slope contains no nonzero rational direction, so all these origins coincide. This gives the horizontal case after a translation.

## 7. Range and checks

The result passes to every fixed positive fraction by increasing $A$. Thus for all but any prescribed fixed fraction of pins the corresponding lower bound on $D_x(P)$ is a constant times $n/\sqrt{\log(2n)}$. For instance the family of integer steps with many shared primes in SO §6 has log step size $O(t\log^2 t)$ with $L\asymp t^{3/2}$. One can take $\epsilon=1/4$ there and allow log density loss $O(L^{1/10})$ with no regularity of the occupancy.

The restriction $2r<\epsilon$ comes from clearing layers with incidence slightly below $1/T$ and then taking $O(T)$ depth increments. This gives a cost slightly above $T^2 H_0$ in the log modulus. With separately varying rational denominators the two orders of a negative displacement need not coincide in the original units. The reduction to ordinary changes outside the labels then needs additional ideas. Arbitrary two-dimensional offsets also lack this symmetry. Arbitrary sparse covers and the unrestricted [Erdős problem 604](https://www.erdosproblems.com/604) remain open here.

Run [the diagnostic](check_shared_lifts.py) and compare with [the saved output](shared-lifts-results.txt). It tests the horizontal reduction, the order predictions, the additional digits with unequal steps and the scale inequalities. The finite tests do not verify the asymptotic estimates or the cited proof inputs.
