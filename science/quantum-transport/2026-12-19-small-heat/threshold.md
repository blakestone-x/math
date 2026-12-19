---
title: "Four probes remove an exponential mode requirement"
subtitle: "A sharp change from three to four floating reservoirs at small heat"
date: "19 December 2026"
geometry: margin=0.9in
fontsize: 11pt
---

# 1. The threshold

Use the [small-heat reciprocal model](uniform-rates.md), with one mode per external lead and fixed temperatures $H>C>0$. Let $q$ be the hot heat, $V>0$ the voltage, $p$ power, $p_\infty(q)$ the [free-probe reciprocal supremum](../2026-12-19-jeffreys/frontier.md) and $p_{N,M}(q)$ the supremum with at most $N$ floating probes and $M\ge N$ total probe modes. Optimize $V$ unless explicitly fixed. Each probe has a positive temperature and individually balances particles and energy. Put $D=H-C$, $\eta=D/H$, $v=V/D$, $U=(H+C)/H^3$ and $L=\pi^2/3$. Use full-line energies, $k_B=h=1$ and no heat leak.

**Proposed theorem.** For $q\downarrow0$, uniformly over integer budgets $2\le N\le M$,
$$
 \boxed{\displaystyle
 p_\infty(q)-p_{N,M}(q)\asymp
 \begin{cases}
 \max\left\{q^4,\dfrac{q^2}{\log^2(e+Mq)},\dfrac{q^{3/2}}{\sqrt M}\right\},
                         &N=2,3,\\[2mm]
 \max\left\{\dfrac{q^4}{N^4},
     \min\left(\dfrac1{N^2},\dfrac{q^{3/2}}{\sqrt{NM}}\right)\right\},
                         &N\ge4 .
 \end{cases}} \tag{1}
$$
The comparisons hold under exact heat or a positive heat cap $q$. The upper bounds on performance allow reciprocal probabilities and the lower constructions admit distinct states and passive symmetric rational scattering with unrestricted finite order. For $N\ge4$ a voltage ceiling $\bar V\to\infty$ adds the term $q^2/\bar V^2$ inside the outer maximum. The same addition gives the rate if the voltage must equal $\bar V$.

At fixed $N=2$ or $3$ it takes **exponential** mode growth, $\log M\gtrsim 1/q$, to reach an additive loss of order $q^4$. With **four** probes the required total mode growth is only $M\gtrsim q^{-5}$. Both statements include necessity and sufficiency up to constant factors in the displayed conditions. Four reservoirs can replace the rare exchange between two distant lead regions by exchanges at bounded Fermi logits. The two additional probes have temperatures proportional to the voltage.

For $N=3$ there is also a sharp intermediate result. Jointly for $Mq\to\infty$ and $\log(Mq)=o(1/q)$,
$$
 p_\infty(q)-p_{3,M}(q)\sim U q^2/\log^2(Mq). \tag{2}
$$
It is the same leading penalty as for two probes. At still larger mode budgets the [unlimited-mode constants](quantization.md) distinguish two from three.

The [joint rate proof](uniform-rates.md) proves (1) for $N\to\infty$, also with the voltage term. Its lower argument extends to every fixed $N\ge2$. For clarity, the $q^4/N^4$ obstruction is uniform by the approximation theorem and the voltage obstruction is independent of count. If the deficit from $p_\infty$ is $o(q^{3/2}/\sqrt{NM})$, either $NMq\to0$ along a subsequence and the global cut bound contradicts this, or $NMq$ stays bounded below and the internal cut proof there gives the contradiction. In the second case the loss is $o(q^2)$ and the same compact-contact concentration holds, in particular for fixed counts. Thus the remaining work is the extra obstruction at three probes and a matching polynomial-cost construction already at four.

# 2. Why one intermediate reservoir is insufficient

Assume $N\le3$, and consider sequences with $p_\infty(q)-p=o(q^2)$. Then
$$
 p=\eta q-O(q^2),\qquad v\longrightarrow\infty,\qquad
 \Sigma=(\eta q-p)/C=O(q^2)
$$
by the frontier theorem. There must be two probes $A,B$ converging in their own lead coordinates to the hot and cold leads, respectively:
$$
 \beta_A=1/H+o(1),\quad z_A(0)=o(1),\qquad
 \beta_B=1/C+o(1),\quad z_B(V)=o(1).                 \tag{3}
$$
Here $z_i(E)=\beta_i(E-\mu_i)$ and $F(x)=1/(1+e^x)$. This follows by the compact-current argument of Section 2 of [the two-probe paper](two-crossover.md), which only needs a bounded number of partners. Explicitly the weighted current beyond a large logit cutoff is arbitrarily small compared to $q$ by the entropy and the exponential tail of the lead. On compact lead intervals, pairs with gap at least $q^{3/4}$ in logit contribute $o(q)$ by the entropy. Pairs separated by a fixed slope gap contribute only $O(q^{3/2})$ on the rest, and a centered intercept gap bounded below would exclude compact contributions for converging slopes. The nonzero order-$q$ weighted currents at both leads force (3), up to relabeling along subsequences.

If a third probe $S$ is present, choose a lead $l$ whose inverse temperature differs from $\beta_S$ by at least half the fixed lead slope gap. Let $A_l$ be its corresponding probe from (3). If $S$ is absent choose either lead. Cut the system into $\{l,A_l\}$ and its complement. Every pair across this cut has a slope gap bounded below by a fixed $d>0$, for sufficiently small $q$. In particular this is true even if $\beta_S$ tends to zero or infinity.

**A weighted cut estimate.** Use the coordinate $x=(E-\mu_l)/T_l$ of the selected lead. For a pair $i\in\{l,A_l\}$, $j$ in the complement, let $x_{ij}$ be its crossing in this coordinate and $X_{ij}$ its common logit. Let $a_{ij}$ be its pair capacity, at most $M$ for an internal edge and one for any edge incident to a lead. For any $c$ and either sign take the price $P(E)=\pm(x-c)$. For sufficiently large $t$,
$$
 \begin{aligned}
 &\int T_{ij}\big[P(E)(F(z_i)-F(z_j))
       -t\,|z_i-z_j|\,|F(z_i)-F(z_j)|\big]\,dE\\
 &\hspace{6mm}\le
  \frac{C_1 a_{ij}}{t^2}|x_{ij}-c|^3
        \exp\left[-|X_{ij}|+ C_1|x_{ij}-c|/t\right].
 \end{aligned} \tag{4}
$$
Indeed if $b=|z_i-z_j|$ then $|x-x_{ij}|\le C_2 b$ by slope separation. Positivity requires $b\le 2|x_{ij}-c|/t$ and $|P|\le 2|x_{ij}-c|$. Throughout this interval both logits differ from $X_{ij}$ by at most $C_3 b$, using the bounded slope of the endpoint $i$ and then the logit difference itself. The occupation gap is bounded by $b\exp(-|X_{ij}|+C_3 b)$ by the derivative of $F$. Integrate in $b$ on both sides, using $dE/db$ bounded in magnitude. This proves (4) with a constant independent of the slope of $S$.

Choose the sign so the sum of the first terms over the cut is nonnegative. By probe balance this sum equals
$$
 \left|Q_l/T_l-c I_l\right|,
 \qquad
 (Q_H,Q_C)=(q,p-q),\quad (I_H,I_C)=(p/V,-p/V).
$$
The entropy charged in (4) sums to at most $t\Sigma$. For the four pairs going to the opposite lead or its corresponding probe,
$$
 x_{ij}=v(1+o(1)),\qquad X_{ij}=v(1+o(1)), \tag{5}
$$
since the lead crossing has local logit $v$ and all coefficients converge as in (3).

We claim that necessarily
$$
 v\le(1+o(1))\log(Mq),\qquad Mq\longrightarrow\infty.        \tag{6}
$$
For the only additional two cut edges, if present, put $y=x_{A_l S}$ and $y'=x_{l S}$. By (3) and the separated slopes,
$$
 |y-y'|\le o(1)(1+|y|),\qquad
 X_{A_l S}=y+o(1)(1+|y|),\qquad X_{l S}=y'.                 \tag{7}
$$
Fix $0<\epsilon<1$.

* If $S$ is absent or $|y|\ge(1-\epsilon)v$, use $c=0$. The cut moment is asymptotic to $q/H$. All common logits have magnitude at least $(1-\epsilon-o(1))v$. Take $t=c_4/q$ for sufficiently small fixed $c_4>0$. The term $t\Sigma$ is less than half the cut moment. Using (4)–(7), and monotone decrease of $u^3 e^{-(1-o(1))u}$ for large $u$, yields
  $$
   1\lesssim Mq\,v^3 e^{-(1-\epsilon-o(1))v}.
  $$
* If $|y|<(1-\epsilon)v$, use $c=y$. The cut moment is at least $(\epsilon+o(1))q/H$ since $v I_H\sim q/H$ and $v I_C\sim-q/H$. This price makes the right side of (4) **zero** on the potentially large $A_l S$ edge. Its only companion $l S$ has capacity one. Its contribution is $O(t^{-2})$ uniformly by (7) and the exponential factor in (4), even as $|y|$ grows. Take $t=c_4(\epsilon)/q$ with fixed small positive $c_4(\epsilon)$, again absorbing $t\Sigma$. The four opposite pairs give
  $$
   1\lesssim_\epsilon Mq\,v^3 e^{-(1-o(1))v}.
  $$

The two estimates and arbitrary $\epsilon$ prove (6). They explain why one intermediate state cannot remove the logarithmic voltage restriction. An affine price can be made zero at its only heavily populated crossing out of the chosen local pair.

Use now the tilted contact bound (8)–(9) of [the two-probe calculation](two-crossover.md). This bound on the charge penalty is independent of probe count. It gives
$$
 p_\infty(q)-p\ge(1-o(1))\,Uq^2/v^2
$$
since the direct correction is $o(q^2/v^2)$. By (6) this proves the required logarithmic obstruction whenever the gap is $o(q^2)$. If the gap is bounded below by a positive fraction of $q^2$ the logarithmic order bound holds directly. The matching upper estimates for $N=2,3$ follow by using only two probes and applying (2), (4) of the two-probe paper. For bounded $M$ the usual one-mode direct comparator at optimized voltage has deficit from reversible power of order $q^{3/2}$ at exact heat. For instance a short unit interval just above the positive direct crossing has heat of order width squared and entropy of order width cubed. An interior transmission factor suffices as well and allows exact rational restoration of heat. These estimates prove the first line of (1) and yield (2) by the matching two-probe equivalent. Under a heat cap any competitive sequence has actual heat asymptotic to the cap, so the same estimates apply by monotonicity of $p_\infty$.

# 3. A four-probe construction

We prove for each fixed $N\ge4$ at any prescribed $V\to\infty$ that
$$
 p_\infty(q)-p\lesssim
       \max(q^4,q^2/V^2,q^{3/2}/\sqrt M).                    \tag{8}
$$
For unrestricted voltage one can use $V\ge1/q$. Only four probes are used. First take $M\to\infty$. Choose a large fixed constant $D_0$ and set
$$
 \rho=\max(q^4,q^2/V^2,q^{3/2}/\sqrt M),\qquad
 p=p_\infty(q)-D_0\rho.
$$
Then $\rho=o(q)$. Give each lead one probe with its exact full-line affine profile (12) in the two-probe paper. These two profiles realize the particle currents $\pm p/V$ and centered heats $q,p-q$. They have excess contact entropy over the ideal zero-charge costs bounded by $O(q^4+q^2/V^2)$ by that formula, uniformly for $p/q\to\eta$. Thus the reserve is $R\asymp D_0\rho$ for sufficiently large fixed $D_0$, with comparison constants independent of $D_0$. Their centered physical slopes tend to $1/H,1/C$, and their centered intercepts to zero. Denote the two contacting probes by $A,B$.

Introduce two other probes $S,T$ with logits
$$
 z_S=a+E/V,\qquad z_T=b+2E/V,\qquad 1<a<b .
$$
The constants $a,b$ are fixed. In either centered lead coordinate these two probes have intercepts separated by a fixed margin and slopes tending to zero. Connect $A$ to each of $S,T$ and likewise $B$ to each, and connect $S$ to $T$. Give each of these five edges entropy $R/5$. No edge between $A$ and $B$ is needed.

Here are the moment equations. Work near lead $l$ in centered physical energy $x=E-\mu_l$. Use the signature $y_i$ equal to minus the intercept and slope of each probe logit in this variable. At the corresponding contact probe $i=A$ or $B$ solve
$$
 c_{iS}+c_{iT}=(I_l,Q_l),\qquad
 (y_i-y_j)\cdot c_{ij}=R/5\quad(j=S,T).                   \tag{9}
$$
These four scalar equations have a uniformly bounded inverse. After eliminating one vector, the two remaining rows are the differences to $S,T$. At the limit they have equal nonzero slope component and distinct first components with fixed separation. Thus the two outgoing internal current vectors at each contact are $O(q)$, since $R=o(q)$.

Transform the currents to the scaled energy $s=E/V$ by
$$
 (n,e)\longmapsto(n,(\mu_l/V)n+e/V).
$$
At $S$ and $T$ the remaining outgoing demands are $O(q)$ and opposite by global particle and energy conservation. One edge realizes the demanded vector at $S$ and its negative at $T$. Its pairing with the signature difference in $s$ equals precisely $R/5$. Indeed the total pairing to be spent is $R$, the four previous edges have used $4R/5$, and the coordinate changes preserve all pairings. The crossing in $s$ is $a-b$ and the slope gap is one.

All five edges thus have bounded crossings with bounded logits and uniformly separated slopes in their respective coordinates. On an edge with crossing $X$ the moment relative to $X$ has absolute value comparable to $R$, and the particle-to-relative-moment ratio is $O(q/R)$. Two windows on opposite sides of $X$ at distances between $c_5 R/q$ and $2c_5 R/q$ strictly bracket this ratio, for a sufficiently small fixed $c_5>0$. Their columns in the relative moment have the required sign and absolute size at least a constant times $(R/q)^3$ at unit transmission. Hence the two strictly positive coefficients are
$$
 O(q^3/R^2)=O(M/D_0^2).
$$
Divide these coefficients by $V$ for the $S,T$ pair since $dE=V\,ds$. The constants here are independent of $D_0$ once $q$ is sufficiently small for that fixed choice. Split each edge over separate parallel modes with interior coefficients. Since there are only five edges, taking $D_0$ sufficiently large fits the total count $M$ including one extra mode on each of $A,B$ for the contacts. This proves (8) in the unbounded mode case.

**Bounded mode counts.** Use exactly one mode on each of the four probes. Choose $p=\eta q-D_0 q^{3/2}$. At each lead take two separated compact intervals of centered energy, for example $[-2,-1]$ and $[1,2]$. Use an interior constant transmission to the corresponding probe on both intervals. The two affine logit coefficients near the lead logit restore the two required moments exactly. The Jacobian at equality is the weighted Gram matrix of $1,x$ with positive Fermi weight and is invertible. The centered changes are $O(q)$ uniformly at large $V$. Thus the contact entropy is $O(q^2)$, leaving $R\sim D_0 q^{3/2}/C$. Use the same $S,T$ and equations (9). Choose $a,b$ sufficiently large and separated that the two crossings at each contact lie strictly outside its compact intervals and away from each other. Their limits in the respective centered variable are $H a,H b$ and $C(a+1),C(b+2)$. At a shared probe the two different contact windows are separated by distance of order $V$ and the scaled $S,T$ crossing is strictly negative, separated from $0,1$. Therefore all incident internal windows are disjoint from each other and from the relevant external contacts for small enough $q$. The necessary transmission coefficients are $O(D_0^{-2})$ and are interior using a sufficiently large fixed $D_0$. This gives one mode per probe. Its loss of order $q^{3/2}$ suffices for bounded $M$.

**Exact rational implementation.** In the unbounded case first truncate the full-line contacts at fixed design and decrease transmission slightly below one, re-solving the two affine coefficients per lead. The whole-line moment map has an explicit smooth inverse, so these changes can be arbitrarily small. The internal tree controls can restore the balances after any resulting small perturbations, with interior coefficients. In both cases the four external affine controls and the two internal window controls on each of three tree edges have invertible derivative for the two lead moments and all probe balances except one, by the independent moment columns. The last balance follows by conservation. The [rational gate proof](../2026-12-19-contacts/rational.md) with inverse function coordinates and Brouwer gives exact realization without additional modes. States are distinct by construction. No bound is claimed on the necessary order.

For arbitrary sequences with $N\ge4$, use the [growing-$N$ proof](uniform-rates.md) along subsequences with $N\to\infty$ and the four-probe construction along bounded subsequences. This is a uniform comparison. A violation with diverging or vanishing comparison ratio would retain that violation along a subsequence of one of these types. The same heat-cap argument applies as in Section 2, which completes (1).

The cost change at four probes relies on arbitrary chemical potentials, the allowed temperatures of order $V$, and unlimited spectral precision. It gives no assertion about equilibration time or fabrication tolerances.
