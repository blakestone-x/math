# Higher split powers with uneven probabilities on the full residues

**28 December 2026 · Proposed proof for independent review**

[Grid guide](README.md) · [Squarefree argument](drift.md) · [Regularized scores](scores.md) · [Checks](check_fibers.py) · [Output](fibers-results.txt)

## 1. Statement

Fix $0<\epsilon,\delta<1$ and $C,L\ge1$. Take $1\le Q\le m^{1-\epsilon}$ with **arbitrary exponents**, a nonempty set $S$ of Gaussian residues modulo $Q$, and $P$ of size $n\ge2$ with relative density at least $\delta$ among the sites of $[0,m)^2\cap\mathbb Z[i]$ reducing into $S$.

Reveal a uniform label in $S$, jointly on the nonsplit part including 2, then in any fixed order on the split prime powers. At each $p^k\Vert Q$, $p\equiv1\bmod4$, and each feasible past, consider separately the two marginal laws on $\mathbb Z/p^k\mathbb Z$. Write $m_f$ for the support size of such a law $f$. Suppose each satisfies **either** of the following.

* **A.** Each residue modulo $p$ has at most $C$ elements of the support over it.
* **B.** $m_f\le p^L$ and every residue modulo $p$ has probability at most $C/\min(m_f,p)$.

The alternative may depend on the marginal and the past. There is no upper bound of the form $C/m_f$ required on individual probabilities beyond these hypotheses. All laws at exponent one qualify by A.

**Claim.** For $D_x(P)$ counting distinct positive distances at $x$,
$$
                \sum_{x\in P}D_x(P)\gg_{\epsilon,\delta,C,L}
                                       n^2/\sqrt{\log(2n)}.                \tag{1}
$$

This extends the full-law result of [Unequal widths](unequal-widths.md) (UW). For instance at $p^2$ take the first digit uniform and conditionally give one lift probability $1/2$ and each other lift probability $1/(2(p-1))$. This satisfies B with $C=1,L=2$, although the largest atom times support size is $p/2$. Alternatively place any probability law on one representative of each first digit, using A even when a first digit has nearly all the mass. Such rational laws can occur by counting completions. For instance one later split symbol with enough choices can encode the prescribed numbers of completions using distinct first digits.

Use [the squarefree proof](drift.md) (D), [the local score argument](scores.md) (S) and their dependencies as internal proof candidates. We give the changes, retaining the notation and exponents of D where possible. A key point is to use the **smaller** of the two input scores in an average on the expanding side. Even when neither first-digit fiber has bounded size, the price of this replacement can be charged on the actual agreements.

## 2. First digits and full scores

At $p^k\Vert Q$ in $\mathcal P$ use the score from S §1 on the full marginal alphabet of size $N=p^k$. All estimates below are uniform in $k$ at fixed $C,L$. At any symbol in the support,
$$
          t_f(i)\le\tfrac32\log m_f+O(1)\le L'\ell_p,\qquad\ell_p=\log p,  \tag{2}
$$
for a fixed $L'\ge2$. Indeed for $m_f>N/12$ use $w_i\ge7/(16N)$. Otherwise S (1) gives $1\le6(m_f/N+d)$, so $d\ge1/12$. Every maximizing permutation used in S (2) places the positive $f_i/w_i$ among the first $m_f$ weights. This gives $w_i\gg m_f^{-3/2}$. Use $m_f\le\max(Cp,p^L)$.

For sufficiently large $s$ and any specified first digit $a$ we have
$$
 \Pr_f(X\equiv a\bmod p,\ t_f(X)\ge s)
       \ll e^{-\nu s}\Pr_f(t_f(X)\ge 2\nu s),\qquad
                       \nu=1/(4L').                                       \tag{3}
$$
Under A sum S (2) over at most $C$ full values. Under B if one such value is present then $m_f\gg e^{2s/3}$ and $p\ge e^{s/L'}$. Every first digit therefore has probability $O(e^{-s/L'})$. At most $e^{2\nu s}$ full symbols have score below $2\nu s$ since $\sum w_i\le1$. Thus the probability on the right is at least $1/2$ for large $s$, proving (3).

Consequently S (5) holds with agreements **modulo $p$**, scores on full values and a possibly smaller positive exponential parameter. In S (6) take $t_{Xi}\ge s$ and replace $s/8$ by $\nu s/2$. For $j_Y\ge\nu s/2$ use (3) on $X$ at threshold $s$ with $Y$ fixed. Otherwise $j_X\ge s/2$. When $t_{Yi}\ge\nu s/2$ use (3) on $Y$ at that threshold with $X$ fixed. In the remaining case the reference coordinate is below $\nu s$, so (3) on $X$ costs $O(e^{-\nu s})\Pr(j_X\ge\nu s)$. This gives the required tail estimate with exponential decay depending only on $C,L$, hence the same pruning D (5) by the integration there and in S. The normalized kernel still has the required marginal domination as shown next.

### Kernels and near histories

Use S §2 on the **full** marginal laws, still with tolerance $p^{-1/10}$ for flatness or concentration at a single symbol. Use the same classification as D §2. In the core, every flat coordinate must have $w_i\le(1+p^{-1/100})/N$, and concentrated coordinates take their dominant full symbols. Test 1 still excludes just equality of the **first digit on side one**. Its clipping factors use the first-digit conditional laws on the cores.

Indeed for a flat law the S (3) bounds hold with the same powers of $p$ since their proof uses the tolerance, independently of alphabet size. In the core the maximum full atom before conditioning is $O(1/N)$ on a flat side, hence the conditional first-digit bound is $O(1/p)$ and its distance from uniform $O(p^{-1/25})$. Thus all kernel and moment estimates of D §2 hold. S (4) holds for a competitor permuted on the full alphabet, with error $O(p^{-1-1/100})$. The ratio on a flat core is still at least $1-O(p^{-1/100}+d')$, since numerator and denominator use the same $1/N$ scale. The excluded event in S (4) uses the first digit, and on a concentrated side the ratio is constant on the core.

The stability step for the interval case of D §3 uses the following observation. A uniform additive coset projects on a full side to a point, the full uniform law, or a law supported in one first digit with at least $p$ equally probable values. The last possibility is far from either A or B for large $p$. In A its overlap is at most $C/p$. In B, if $m_f<p/2$ the overlap is at most $1/2$, and otherwise at most $2C/p$. Thus a far history still gives deficit $\gg p^{-1/5}$ at a selected nonsingular level. At tested nonsingular levels with eligible histories and deficit below $1/p$, the matched input cosets project fully on side one. The argument trimming cosets and cores in D §3 is unchanged.

Use D (2)–(5), replacing the possible cut by any first-side residue at **any depth through $k$**, as in [Intermediate widths](intermediate.md) (IW). The two cases, choices of reference and orientation, starting weights, and rotation reduction are as there. In particular changes $p^r\Vert q$ above $Y$ are in $\mathcal P$ with $1\le r\le k$. No such restriction on $r$ is used through $Y$.

## 3. The cost of changes

Write $i$ for the expanding side of $u$ at a change $p^r\Vert q$ with $p\in\mathcal P$, and $i'$ for the other. With $B\ge1$ and $P_p=r\ell_p$ define
$$
   g_{p,z}=1_{\Delta\ge B}\min(P_p,\Delta),\qquad
   \Delta=t_{zi}-t_{xi},\qquad
   a_{pi}=(t_{xi}-t_{yi})_+ .
$$
Define $g_{p,y}$ on the reverse comparison with $i'$ in place of $i$. These quantities are used also at untested changes unless expressly restricted.

**One fixed label.** Fix $y$ including lifts. For a prescribed full expanding output value, $x_i$ is prescribed modulo $p^{k+r}$ since $1-u_i$ has order $-r$. This costs the mass of one full value times $p^{-r}$. If $\Delta\ge P_p$ and $\Delta\ge B$, inserting $e^{-g_{p,z}}$ pays $p^{-r}$ directly on this event. Otherwise
$$
                   e^{-g_{p,z}}\le e^B e^{t_{xi}} e^{-t_{zi}} .
$$
Sum over output values using S (1) on both laws. As the output past is known, the cost with this insertion is $O(e^B)p^{-r}$. With $x$ fixed instead, $u_i$ has order $-r$, and the same estimate holds upon inserting also $e^{-a_{pi}}$.

**Two fixed labels.** With input labels prescribed, each full expanding output value costs at most $p^{-r}$ in the lifts, by the same argument. In particular the integral of $\exp(-g_{p,z}-a_{pi})$ in lifts is bounded by
$$
       O(e^B) 1_{x_i=y_i\bmod p^{\min(k,r)}}
                     \min(1,e^{\min(t_{xi},t_{yi})}p^{-r}).                \tag{4}
$$
Use integrality for the agreement. The capped part uses $e^{-g_{p,z}}=p^{-r}$, and on the rest use the displayed bound above, summing $e^{-t_{zi}}$ over full values. The integrand is itself at most one.

Summing the last minimum over $r\ge1$ costs
$$
                O_{L'}(1)\min(1,e^{\min(t_{xi},t_{yi})}/p)
$$
by (2) and a geometric series. Even retaining agreement only modulo $p$, the conditional mean of the resulting bound including that agreement is $O_{B,C,L}(1/p)$ under the independent input laws, hence also against $K_p\le2$.

* If one law satisfies A, fix the other digit. Sum $f_j e^{t_f(j)}/p\le6/p$ over the at most $C$ possibilities in the A law.
* For two B laws, if either support has size at least $p$, agreement itself costs $O_C(1/p)$. Otherwise use the score on the smaller support. On each of its $m_1$ values the factor of mass times exponential is at most six, while agreement by the larger support of size $m_2$ has probability at most $C/m_2$. This gives $O_C(m_1/(pm_2))$.

Thus summing (4) with both signs gives bounded increments of conditional mean $O_{B,C,L}(1/p)$, so the second moment of the product with one added to each increment has the same logarithmic bound as in D §3. The unmodified squarefree proof with $t_{xi}$ alone in (4) would require controlling a sum over possibly many tiny atoms on one fiber.

**Why the minimum matters.** At $p^2$ put $d=\lceil p^{2/3}\rceil$ and take $p$ large. Give $d$ first digits probability $1/d$ each, using one lift per nonzero digit and $d+1$ equiprobable lifts for digit zero. This satisfies B with $C=2$. Take the other input to be a point at zero.

At the optimizer the weights on the $d-1$ single lifts are equal, as are those on the $d+1$ lifts of zero, by permutation averaging at fixed mixing parameter and strict concavity on positive coordinates. Write $v=f/w$. On the single lifts $v\ge(d-1)/d$ since the weights sum to at most one. If $v$ on the lifts of zero is at least this large, each of their weights is at most $1/(d^2-1)$. Otherwise every maximizing permutation puts the single lifts ahead of them, giving weight at most $1/p^2+1/(2d^{3/2})$ including the uniform part. Both bounds are at most $1/p$. On agreement the exponential of the first input score is thus at least $p$, while the point input has exponential at most six. In the $r=1$ term of (4) using just the first input score gives mean $1/d$, too large for the $O(1/p)$ estimate. Using the minimum gives at most $6/(pd)$.

### Smaller variation and the interval case

Use $B=1$. Restoring the two factors in (4) costs at most $\exp(V+O(\omega(q)))$ since $g_{p,z}\le r_p(x,z)$ and $a_{pi}\le r_p(x,y)$ in D (2). Outside $Q$ use $p^{-r}$ as before. Thus we have D (7), and also D (8) for a prescribed change expanding on side one with small output in its core. Indeed the latter condition prescribes **one full output value**, giving $p_0^{-r}$ directly, summable in $r$ at cost $O(1/p_0)$.

Use the proof in D §3 with the following details. On cores near and small first scores are respectively $k\ell_p+O(1)$ and $O(1)$, precluding a mixture at the largest changed prime in the small variation range. If all three are small, take the deepest first-side residue in the predetermined ball intersected with $T_0$ of mass at least $\eta_U$, allowing depth zero as in IW §5. If even the whole mass is smaller use one fixed label. If a label lies outside the chosen residue use it for the same saving by nonexceptionality. Otherwise the minimum first order is at least the chosen depth, necessarily less than $k$ since the orders differ and are at most $k$. Take the larger-order arm as input, agreeing at the next depth where every class has mass below $\eta_U$. This is the event for D (8), with the same $\eta_U^{7/32}$ saving. The interval case now follows by the summation, common cuts, and stability argument in D §3 using §2 here. No constants depending on $H$ are needed in these small-variation estimates.

## 4. The large-variation estimates

Use the fixed case and parameters of D §4. In the remaining argument take $B=A_0$ and include only $p>H$ in $g$ and all changed or singular sums. At $p\le H$ the number of possible full output values per side is bounded in terms of $C,L,H$ by A or B, even for unbounded $k$. Thus changes there cost at most $O_{C,L,H}(1)$ times the reciprocal of the corresponding part of $q$ in all estimates. Scores there are bounded by (2).

In $v_{p,y},d_{p,y}$ of D §4 threshold at $A_0$ with **no upper cap**, retaining (9) and (10) of D. In $g_{p,y},g_{p,z}$ keep the cap $P_p=r\ell_p$. All later uses of weights of signed denominator powers refer to $P_p$.

### Price of the smaller score

The total of $a_{pi}$ on changes can be absorbed in D (12), (17), (21). More precisely
$$
          \sum_{p\mid q,\ p>H}(a_{pi}-A_0)_+
                         \ll\lambda^6D+O_\lambda(1).                       \tag{5}
$$
Indeed $a_{pi}>A_0$ implies $J_y(p)\ge a_{pi}/2$, and both $b_{pi}\ge a_{pi}$ and agreement on $i$ hold. Thus D (5) applies. In (4) use $O(e^{2A_0})$ per prime and extract only the remaining price (5). This also works for fixed $x$ with $y$ varying. As in D, the exponential per prime is inside the Euler sums, except when the number of primes is $O(D/\log H)$ and it costs $\exp(o(D))$ directly.

Use the mark of D §4 and $c_{p,y}=\min((1-\lambda^2)P_p,4J_y(p))$ there, zero otherwise. In the Euler sum for D (12), (4) with the price above gives extra increment from insertion of $e^{c_{p,y}}$ at most
$$
       O_{A_0}(1)J_y(p)p^{2L'\lambda^4}
                            \sum_{r\ge1}p^{-r\lambda^2}
                   \le\lambda^3 J_y(p)
$$
by $J_y(p)\le2L'\ell_p$ and the mark, taking $\lambda$ small and $H$ large. This proves the same two exponents. Unmarked changes with $J_y(p)\ge A_0/4$ are covered by D (5) as before. Thus D (13)–(15) hold with $P_p$ in place of $\ell_p$ in the definitions and weights of $\mathcal Y,\mathcal Z,h,a,b$. Indeed $J_y(p)\le2L'P_p$ suffices for D (14), and $b_{pi}\le 2L'\lambda^4P_p$ on marks suffices for the color assertion.

### Powers on the lists

At an unchanged singular prime let $s_p\ge1$ be the common order of $1-u$ on both sides, and use
$$
        T_y=\sum_{p\ {\rm singular}}\min(d_{p,y},s_p\ell_p)
$$
and its reverse. Define $F_s$ with the larger of these two local contributions wherever $s$ lists the prime. D (16) holds by $N(\beta-\alpha)\le4q$. For the congruences round each nonzero contribution **up** to a multiple of $\ell_p$, with no change at equality. The power required is at most $s_p$ and at most $\lceil L'\rceil$ by (2). On $\mathcal Y\cup\mathcal Z$ the denominator exponent is at most $2L'$ by (2) and $g\ge P_p/2$ for one endpoint.

Consequently the lists of D §5 still cost $\exp(o(D))$ including the powers. The spacing estimates there apply with these weights. With $x,y$ fixed, use (4) on $\mathcal Y$ at cost
$$
             \exp\left(-h-a+\sum_{\mathcal Y}g_{p,z}+o(D)\right),
$$
since on marks the two input scores on $i$ are small in sum across these primes, and (5) handles the change of score. Use one for lifts on the missing powers. On the prescribed powers outside the union sum by the unmodified Euler product of §3 after extracting their aggregate $g$ and the price (5). This yields D (17). For D (18) use $P_p$ for $B_s$ and the capped contribution above for $F_s$. The same list coverage holds since positive $d_{p,y}$ implies $J_y(p)\ge A_0/2$, and on the intersection the marked scores are at most $2L'\lambda^4P_p$ on the respective agreeing sides. D (19) already counts arbitrary powers with the required signed and congruence restrictions.

### Recovering the drift above a singularity

Fix $y$ including lifts. At nonsingular unchanged levels the permutations in D (20) are now on full residues, still covered by §2. At a singular level put $\phi=\Phi(t_x-t_z)$, and insert
$$
                             \exp((\phi-s_p\ell_p)_+).
$$
This costs $O(1)$ conditionally. Indeed it is bounded by $1+p^{-s_p}\exp(\phi)$. Each coordinate affine map has at most $p^{s_p}$ preimages per full value, even if $s_p\ge k$. Use $K_p\le2$, the bound $f_j/w_j\le6$ for the input, and total mass at most one for the output weights, in each ratio of D (20). Thus
$$
               \phi-(\phi-s_p\ell_p)_+
                         \le\min(d_{p,z},s_p\ell_p)+A_0
$$
by the definition of the thresholded decrease. This accounts for exactly $T_z$ up to bounded cost per singular prime, which D (19) allows.

At changes the thresholded decreases account for the loss of the signed sum up to $A_0$ per prime. They are negligible in sum by D (15). Use the one-label estimate of §3, paying (5) if the pin is fixed, and repeat D §6. This proves all three exponents D (21), with the same option of omitting the signed sum. There are still only finitely many scalar totals to bin, all $O_{C,L}(D+1)$, including the capped singular contributions. The incompatibility and summation of D §7 now give (1).

## 5. Discarded symbols and limitations

Here is one extension. At each split level and history designate some next symbols acceptable. Impose A or B on the two marginals of the **normalized acceptable law** whenever the acceptable mass is positive. Require that the sites in $P$ surviving every step have fixed positive density $\delta'$ among all the allowed sites of the original $S$. Then (1) holds with constants also depending on $\delta'$.

Use the original measure $\mu$ and restrict the sites to survivors, as in [IW §8](intermediate.md). Reveal an acceptance flag before testing. Compute scores on the acceptable conditional laws and give rejected symbols score zero in the label profiles. For the local upper bounds summing over all possible outputs in D (20) and at singular primes, use the positive weight vector of the normalized acceptable law on the whole alphabet. Rejected outputs have zero contribution before this extension, and a zero acceptable mass kills the branch. If a level has acceptable mass below $1-p^{-1/10}$, classify it as far. Otherwise classify on the accepted law as before. Use test 1 only for two accepted core symbols with eligible histories. The kernel bounds hold by inserting the flag as a level of weight one, and D (5) counts only agreements with both inputs accepted. Indeed S (5) applies conditionally on two acceptances, and otherwise the local exponential is at most one. The reference in the fixed case is a surviving label as the six-cycle uses retained dense classes.

In all comparison integrals require acceptance of all three. Conditional input probabilities on accepted symbols only decrease upon restoring the factors of acceptable mass. In the averaged Euler product include both input acceptance indicators in every increment. This gives the same moment bounds by conditioning first on the flags. For the symmetric integral of the interval case the complete-path identity still uses the original probabilities, since complete labels have equal mass. Locally factor out the product of the three acceptable masses to power $2/3$ before applying stability to the normalized laws on accepted values. A far pin due to low acceptable mass gives deficit $\gg p^{-1/10}$ already. On accepted paths all later estimates use the normalized scores and the same subprobability bounds. This proves the extension.

**Remaining case.** Even at $p^2$ a history may prescribe one first digit and give the $p$ lifts equal probabilities. This violates both A and B for large $p$. For two identical laws of this kind the first-digit agreement is certain, and each score is at least $\log p-O(1)$ by symmetry on the support. Indeed the optimizing weights there must be equal by strict concavity on positive coordinates and permutation averaging. Hence the $r=1$ term in (4) before its constant can have order one. A replacement for the two-label estimate would have to exploit other information, for example how the leading digits are chosen by earlier primes. A fixed global congruence alone can sometimes be removed by rescaling. The general higher-power mask and unrestricted planar [Erdős 604](https://www.erdosproblems.com/604) remain open.

Run [the checks](check_fibers.py) and compare with [the saved output](fibers-results.txt). They address the finite local estimates on lifts, first fibers and singular maps. The uniform assertions and dependencies require separate proof review.
