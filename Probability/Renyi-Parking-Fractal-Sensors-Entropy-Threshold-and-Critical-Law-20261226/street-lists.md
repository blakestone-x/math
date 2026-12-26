# Sharp street list laws up to the scale of the street

Internal research argument, 26 December 2026. This argument concerns list recovery. Its inputs are the Poisson posterior estimates in the manuscript and the run bounds and exact-window approximation from the companion studies. It does not require a simultaneous TV comparison on an observed window of width comparable to the entire street.

## Result

Use the manuscript notation. Assume that the original spatial labels are available and the additive reports are exact reals. Let $p$ be fixed and $B$ stay in a compact subinterval of $(3,\infty)$. Write $A=cL$, $\lambda=Ad=a B^n$, $1\le a<B$, and suppose $\lambda\to\infty$.

* When $\lambda\le C L$, the manuscript's critical list laws, including the sharp small-list equivalent, hold for the actual street with no additional growth bound. The same argument works for the list laws on approach from positive $\\delta$ (negative walk drift) and the normal list profile at fixed $\delta<0$.
* For arbitrary $\lambda$, first remove the exactly readable coarse digits as described below. Apply these conclusions with the resulting digit count $n_{\rm eff}=\min(n,\log_B L)+O(1)$ in the respective regime hypotheses and conclusions. In particular at the fixed entropy boundary the actual single-choice optimum is asymptotic to $\log n_{\rm eff}/(\sigma\sqrt{2\pi n_{\rm eff}})$.

For the digit removal, if $(d/B)(1-2/(B-1))>1$, the first bit of the error of the leftmost car is readable because its true start is in $[0,1]$ and the two scaled digit intervals are separated by more than one. Consecutive gap reports are the true free lengths, lying in $[0,1]$, plus a difference of errors. The three leading differences $-1,0,1$ give three disjoint ranges under the same inequality. Recover the entire first row of bits by spatial recursion and subtract it. Iterate, dividing $d$ by $B$ each time, stopping when the inequality fails. If any digits were removed the remaining $d$ lies between two strictly positive constants. The exact transformed observation consists of the smaller experiment plus independent bits, so the optima agree. The reduction cuts the number of unresolved digits even when the original noise is arbitrarily large.

In the rest of the proof $\lambda\le CL$ denotes the effective amplitude. In the critical regime let $N=\sqrt n$. In the positive-$\\delta$ onset regime let $N=1/\delta$, with $\delta\sqrt n\to\infty$. In both cases $N\to\infty$ and $N=O(\sqrt{\log L})$.

## 1. A pointwise substitute for the posterior TV approximation

Grant the first $n-m$ bits of every sensor error, with $m\le n$ largest such that the remaining displacement is bounded by $(\log L)^{-14}$. This is an upper bound experiment. If any bits were granted then $n\asymp\log L$ and $n-m=O(\log\log L)=o(\sqrt n)$. Otherwise $m=n$. The critical parameters, small-list equivalent and all three list profile arguments are unaffected by this change of digit count. Use the posterior and scaled mark $p_R(Y_i)$ at the **remaining** amplitude $aB^m$. Take $R=(1+\log N)^4$ in the small-list regime, and a fixed $R$ for the other profiles.

Let $h=(\log L)^{-4}$. Consider a label $i$ at least two cars away from both ends. Denote its triple of indices by $i-1,i,i+1$ and its pair of exterior free lengths by $p',z'$, with incident lengths $x,y$. For this one label give the observer the exact positions and unscaled times of all cars outside the triple. Let $G_i$ require the measured exterior free lengths in $[2h,1-2h]$ and the two exterior times at most $(\log L)^8$. This is measurable in the enlarged observation for that label. On $G_i$ every admissible completion has exterior lengths in $[h,1-h]$. If the sum of the measured incident lengths exceeds $R/A+2(\log L)^{-14}$ then the event $r_i\le R$ is impossible. Otherwise every compatible completion with positive internal lengths has sum at most $R/A+4(\log L)^{-14}=o(1)$, so that the upper jam inequalities are automatic.

The full joint void density of positions and times can be decreased by replacing both minima incident to the center by the respective neighboring times. It is unchanged on the event that the center is a time peak. In the conditional probability of a peak of rate at most $R$, bound the numerator above by the modified mass of all centers of rate at most $R$, and the denominator below by the entire modified mass. After integrating the three times, the modified density has the factor

$$
 \frac{1}{x+y}
   e^{-p't_--z't_+} I(p',t_-)I(z',t_+),\qquad
 I(p,t)=\int_0^\infty e^{-(1+p)v-(1-p)\min(v,t)}\,dv .
$$

Here $t_-,t_+$ are the disclosed exterior times. Since $1/2\le I\le1$ and $|\partial_p I|\le1$, the logarithm of all factors besides $1/(x+y)$ varies by $O((\log L)^{-6})$ across compatible positions. Integrating against the additive sensor reference measure gives, uniformly on $G_i$,

$$
 \Pr\{i\text{ a peak},\ r_i\le R\mid
     \text{granted photograph and exterior for }i\}
 \le (1+o(1))p_R(Y_i). \tag{1}
$$

The additive reference measure follows by translation before disintegration, so this works for singular errors. No lower bound on a compatible volume is needed. The bits granted initially are independent of the remaining problem.

Every winner is a peak. The expected number of small-rate peaks failing the gap margins, away from the wall strips, is at most $CRh(1+|\log h|)$ by integrating the five-car peak intensity. When the true exterior lengths are at least $h$, the exterior-time failure costs at most $CL\exp(-h(\log L)^8)$ by conditional time domination. A strip of fixed width and the end labels cost $O(R/L)$ by the run bounds. In particular the errors are $o(\log N/N)$ for small lists, and $o(1)$ otherwise. Good margins can be checked on the measured lengths since each has changed by at most $2(\log L)^{-14}$.

A decision based on the granted photograph is measurable for each of the separate enlarged observations in (1). Sum (1) only over the chosen indices of score below $v$. This costs at most $(1+o(1))Kv$. There is no requirement that the exterior disclosures for different indices can be made simultaneously. Thus the Poisson upper bound transfers, once the law of the true winning signal is compared as in Section 2. In the small-list case use $v=\exp(-(1+\epsilon)(\log K+\log N))$. For the large-list profiles use the thresholds of the manuscript.

## 2. What can be coupled without affecting the scale?

For either the original or the granted sensor, the true winner, its true rate, split and its own noisy mark can be compared with the corresponding Poisson winner at TV cost $O(L^{-1}(1+\log L)^{10})$ up to enlarging the implicit constant. Retain true rates up to $W=C_0(1+\log L)^2$ with splits in the active-gap comparison. Replace the clocks by independent exponentials on this exact window, using the peak argument. The winner is outside with the same order of error, by choosing $C_0$ large and comparing to time $1/(10\log L)$ in scaled units. End labels in the window have probability $O(W/L)$. For the mark of this one winner, append the three independent sensor errors after selecting it. The identity of the winner is independent of the errors given the true process. This is a kernel contraction at every amplitude, without an approximation of all the marks jointly. Here and below the TV comparison concerns the winning signal, with no comparison of its absolute street index.

## 3. A screened rule for the lower bound

Use the **original** effective amplitude, with no extra revelation. For fixed $R$ and fixed $J\ge1$ put

$$
 G=\left\{y:p_R(y)\ge v,\quad m_\lambda(y)\ge c_J/\lambda\right\},
$$

where $m_\lambda(y)$ is the one-point Poisson intensity density of the scaled mark. Whenever the true rate is at most $R$ and one of the first $J$ coarse digits of the true difference error is favorable, the second test holds for all sufficiently large $\lambda$. Indeed, using a strictly smaller digit in both coordinates at that digit and matching the preceding prefix gives a feasible competitor cylinder of probability at least $p_{\min}^J$. All its corrected widths are at most $C\lambda+R$, so one may take $c_J$ a sufficiently small positive constant. The event of no favorable digit has probability $(1-p_{\rm fav})^J$.

For the small-list lower estimate, let $U=\log K+\log N=o(N)$ and $v=\exp(-(1-\epsilon)U)$. The proof of the posterior lower bound in the manuscript uses a compact true signal subset of $r\le R$ and a walk ceiling $u-w_0$, with $u=(1-\epsilon)U$ and $w_0=o(u)$ tending to infinity. The first $J$ coarse digits correspond to the **last** $J$ reversed walk steps. Failure of the second test on this event costs at most

$$
 (1-p_{\rm fav})^J\Pr(M_{n-J}\le u-w_0)
    =O((1-p_{\rm fav})^J U/N)
$$

by independence of the prefix of the reversed walk and the last $J$ steps. For fixed $J$ the survival equivalent has the same leading coefficient. Thus the added test loses a vanishing fraction in the successive limit $J\to\infty$. For order-one list profiles it costs at most $(1-p_{\rm fav})^J$ on the compact set.

### Why this additional test suffices

In the three-car intensity bound, convolve the nonpeak term with the actual mark error. It gives an upper bound for its density at any $y$ of

$$
 \frac{C}{L}\big(1+\log^+(A/\lambda)\big)^2
       \le \frac{C'}{\lambda},\qquad \lambda\le C L. \tag{2}
$$

To verify this, each marginal $D_i$ has digits $-1,0,1$ of maximal mass strictly below one and strong separation. Hence $\sup_z\Pr(|D_i-z|\le t)\le C t^\alpha$ for some $\alpha>0$, uniformly on the base compact set. The squared logarithm $\log^+(1/|D_i-z|)^2$ has bounded mean uniformly in $z$. On $0<x_i=y_i-\lambda D_i<A$ use $\log(A/x_i)\le\log^+(A/\lambda)+\log^+(1/|y_i/\lambda-D_i|)$ and Cauchy–Schwarz between the two coordinates. Finally $(\lambda/L)(1+\log^+(A/\lambda))^2$ is bounded.

On $G$, (2) is at most $C_Jm_\lambda(y)$. The peak term is bounded by $C m_\lambda(y)$ directly. Consequently, if $Z_G$ is the number of actual interior labels in $G$,

$$
 \mathbb E Z_G\le C_J\mu(G)
 \le \frac{C_J R}{v}\Pr_R\{p_R(Y)\ge v\}. \tag{3}
$$

Here $\mu$ is the observed Poisson intensity and $\Pr_R$ uses true rate uniform on $(0,R)$. In particular $\mathbb E Z_G/K=O_{J,R}(U e^{-\epsilon U})=o(1)$ for the small-list thresholds. In the other profiles $\mathbb E Z_G/K=o(1)$ by the larger-list choice of $v$. For those profiles Markov's inequality already suffices.

## 4. Relative control of overflow for small lists

Let $Z_A$ count labels in $G$ with true rate at most $R$. The run estimate and the posterior-size bound of the manuscript give

$$
 \mathbb E Z_A\le C_R U/N+O_R((1+\log L)^2/L).
$$

It suffices to show that the probability of $Z_G>K$ and at least one counted $A$ label is $o(U/N)$. Each counted $A$ label in an overflowing pattern has at least $K$ other $G$ labels. Bound the expected number of ordered such pairs and divide by $K$.

**Distant pairs.** Locate a center by its true start in a unit cell. Both cell events are localizable using padding $C\log L$ with error at most $L^{-15}$ per cell, by the separating tiles. Attach the iid errors to proposals from the start. The large shifts do not change the cells on which the events depend. Unit cells contain at most one center. For cells with disjoint padding the local events are independent, so the sum of distant pair expectations is at most $\mathbb E Z_A\,\mathbb E Z_G+O(L^{-10})$. By (3) this gives the required negligible relative cost.

**Nearby pairs.** A candidate in $G$ must have each reported free coordinate within $[0,R]$ of the corresponding scaled error support. For any one actual free length $g$ occurring in that pair, the physical free length must belong, conditional on its own error difference $D_i$, to

$$
 \mathcal E(D_i)
   =\big(\lambda(\operatorname{supp}D_i-D_i)+[0,R]\big)/A .
$$

Uniformly in the translation the Lebesgue measure of this set is $O_R(L^{-\rho})$ for some $\rho>0$. The one-coordinate support has three branches with fixed contraction $B^{-1}$. Cover it by $O(1+(\lambda/R)^{\log_B3})$ intervals of length at most $R/\lambda$ when $\lambda\ge R$. Use $\lambda\le CL$ and $\sup_B\log_B3<1$. The estimate uses only the support in **one** coordinate.

An $A$ center within $O(\log L)$ of a wall can be discarded even after paying $O(\log L)$ partners per center, by the boundary run bound. At time $T_0=60\log L$ discard small-rate centers already present and gaps capable of multiple fills, at negligible cost even with this multiplicity. The remaining $A$ center is a one-car fill of an opening of width at most $R/A$ between old anchors. In the nearby-pair bound drop its mark test, retaining just this true-width constraint. Every other center, including a direct neighbor, has at least one incident free length **outside** the two created by this distinguished fill. For a nearby $G$ center that exterior length belongs to a set $\mathcal E(D_i)$ above. There are two possibilities.

1. Both endpoints of the exterior length are old. Insert the two old anchors of the distinguished opening and the old endpoints of the extra length, allowing one shared anchor. The two relative distances have constraints of lengths $R/A$ and $O_R(L^{-\rho})$. They are independent integration coordinates with unit Jacobian. With four proposals there is one origin in the street and a second origin within $O(\log L)$. With three there is one origin only. Summing via the factorial moment formula gives $O_R(L^{-\rho}(1+\log L)^5)$ up to a constant multiplicity. The two endpoint errors can be fixed before integrating these distances because the associated marks are independent of proposal positions.
2. One endpoint is a different late fill. Adjacent late fills are impossible on the retained event since each active opening has just one fill. If the other opening has width at most $L^{-\rho/2}$, inserting the two pairs of old anchors gives $O_R(L^{-\rho/2}(1+\log L)^5)$ by the same calculation. Otherwise condition on the old street and the endpoint errors. Each free length created by that other fill is uniform on its opening, independently of its errors, so the support test costs at most $C_R L^{-\rho/2}$. Sum over $O(\log L)$ nearby openings per distinguished one. The expected number of distinguished openings is at most $O_R((1+\log L)^2)$ by anchor insertion.

The choice of exterior length may depend on adjacency. The bounds sum over all possible exterior lengths, so conditioning on a selected neighboring label is unnecessary. Each tested length can be incident to at most two centers. In particular shared errors of neighboring triples do not affect the estimate. The nearby-pair cost is polynomially small up to logarithms, hence $o(U/N)$. This proves the relative overflow bound.

Name every candidate in $G$ whenever there are at most $K$. Combining Sections 2–4 transfers the sharp Poisson lower bound on the compact signal set, then one lets $J,R$ grow, the compact margins shrink and $\epsilon$ decrease to zero. The pointwise estimate (1) gives the matching upper bound. For the large-list profiles the compact exhaustion and continuity of the limiting CDF give the same conclusions, with endpoints by monotonicity.
