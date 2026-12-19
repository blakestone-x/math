---
title: "Separate costs of reservoirs and modes at the reciprocal contact limit"
date: "19 December 2026"
geometry: margin=0.9in
fontsize: 11pt
---

Consider the [reciprocal contact law](../2026-12-19-contacts/contact.md) at the direct maximum-power heat $Q_*$. Use either $Q=Q_*$ or $0<Q\le Q_*$ throughout. Write $P_\infty$ for the corresponding power supremum with unrestricted finite probe resources, and $P_{N,M}$ for the supremum using at most $N$ separately balanced probes and at most $M$ probe modes in total. The two external leads each retain their single mode. A mode used by a probe to contact a lead counts towards $M$, as does a mode used for internal exchanges. A reservoir with $k$ modes imposes two aggregate balance equations and counts once toward $N$.

**Proposed resource law.** For $1\le N\le M$, as $N\to\infty$ uniformly in $M$,
$$
 \boxed{\displaystyle
 P_\infty-P_{N,M}\asymp
 \max\left\{N^{-4},\ \min\{N^{-2},(NM)^{-1/2}\}\right\}.} \tag{1}
$$
The comparison constants can depend on the heat convention. The lower bounds on loss permit arbitrary reciprocal probabilities. The constructions allow distinct Fermi states with positive temperatures and passive reciprocal rational scattering of unrestricted order. The upper bounds on loss continue to hold with bias fixed at a maximizing value for the chosen convention. No equality between the two unrestricted suprema is assumed.

In particular, to reach additive loss at most $\epsilon$:

* With unlimited modes the minimum number of probes is of order $\epsilon^{-1/4}$.
* With one mode per probe the minimum number is of order $\epsilon^{-1/2}$. This is also the order of the minimum **total number of probe modes**, with no condition on grouping.
* If the number of probes is of order $\epsilon^{-1/4}$, the total mode count must be at least of order $\epsilon^{-7/4}$. This joint scaling is achievable.

With any fixed finite list of at least two prescribed probe temperatures and unlimited modes, the corresponding loss is of order $N^{-2}$. Thus the [two-temperature sufficiency theorem](../2026-12-19-contacts/rational.md) for the supremum has a different convergence rate in probe count from the unrestricted-temperature case.

More generally let $P_{N,M,S}$ permit at most $S$ different probe temperatures, chosen freely. For $2\le S\le N\le M$ the following sharpening is also uniform:
$$
 \boxed{\displaystyle
 P_\infty-P_{N,M,S}\asymp
 \max\left\{(NS)^{-2},\ \min\{N^{-2},(NM)^{-1/2}\}\right\}.}
$$
Section 9 proves this version. Temperature choices can depend on all three budgets.

The small-mode construction uses arbitrarily hot probes. Its internal transmission windows can be extremely far from the lead contacts. The small-probe construction can keep all temperatures in a fixed compact subset of $(0,\infty)$. We give no control over rational order, energy extent, linewidth, phase delay or the constants in (1).

# 1. Contact prices and their optimizers

We give the needed dual facts for both heat conventions. Set $x=E-v$, $v>0$, $a_H=(x+v)/2$, $a_C=x$, $F(z)=(1+e^z)^{-1}$, and $g=-F'=F(1-F)$. A probe has logit $z_i=A_i+B_i x$, $B_i>0$. Let $u(x)=(1,x)^{\mathsf T}$. A contact with lead $l$ at transmission $t$ carries current $j=t(F(a_l)-F(z_i))$ from that lead. Use the four integrated coordinates
$$
 (n,w)=\sum_{\rm contacts}\int u j,\qquad R=-\sum_{\rm contacts}\int z_i j,\qquad Q=\int(v+x)j_H .
$$
Here $j_H$ includes direct swaps, as does $P=v\int j_H$. In a completed design $n=w=0$ and the internal entropy is
$$
 R=\sum_{i<j}\int T_{ij}|z_i-z_j|\,|F(z_i)-F(z_j)|\,dx . \tag{2}
$$
Both identities follow from the integrated balances of the probes, since their logits are affine.

Use prices $\lambda,m,r,s$ with $m\ge0$, and $\lambda\ge0$ for the cap or unrestricted $\lambda$ for equality. Write
$$
 p=v-\lambda(v+x),\qquad b=r+sx,\qquad
 u_H=p-b,\quad u_C=-b,
$$
$$
 J_l(x,z)=(u_l-mz)(F(a_l)-F(z)),\quad
 D_l=\sup_z J_l(x,z),\quad
 G=\max\{p(F(a_H)-F(a_C)),D_H+D_C\}.
$$
At fixed bias the value is
$$
 U(v)=\min_{\lambda,m,r,s}\left(\lambda Q_*+\int G\right). \tag{3}
$$

For the cap, this is the contact theorem. For equality the same argument applies to the concave contact value with $Q=q$ as the fourth constraint. Here are the details needed for this change. The strict small contact example from that theorem uses separated hot contacts above $x=v$, opposite cold currents, positive reserve, two independently adjustable hot transmissions, and arbitrarily small positive heat. An additional direct operation on a bounded portion of $E<0$ raises the heat to $Q_*$ with strictly interior transmission. Indeed the full direct contribution on that ray is at least
$$
 \int_{-\infty}^0 E\big(F(E/2)-F(E)\big)\,dE=\pi^2/4>Q_* ,
$$
since $F(E-v)\ge F(E)$. Writing $r_0$ for the required lower bound on $R$, the domain in $(n,w,r_0,q)$ contains a neighborhood of $(0,0,0,Q_*)$ with achievable powers bounded below. The same finite upper support as in the contact theorem applies. A supergradient now has free fourth component. Taking the support over the unrestricted contacts gives (3) by the same pointwise maximization. Mixing in the strict design at exactly $Q_*$ gives positive reserve whenever needed, so the internal completion in the contact theorem proves the value for actual balanced systems. The argument concerns a power supremum at fixed positive heat and allows negative powers among the trials.

For both conventions the strict examples give local uniform bounds on minimizing prices as $v$ varies near any $v_0>0$. Indeed the same intervals and strict controls work continuously on a neighborhood, giving the same small ball of feasible right sides with power bounded below. The value at the center is locally bounded above, for instance by $Q_*/2$ from entropy production. Applying the supporting inequality on the ball bounds the norm of a minimizing price vector, since every minimizer in (3) supports the contact value there.

We record three properties of a minimizer.

**Positive entropy price.** One has $m>0$ and each $u_l$ has strictly positive slope. To see the first assertion, suppose $m=0$. There is an open interval where the direct reward is strictly negative. Indeed if it were nonnegative everywhere, $p$ would have to vanish at $x=v$ and be increasing there, which its formula forbids. On a smaller interval both $u_l$ are nonzero except possibly for an identically zero one, and at least one is nonzero since $p$ is not identically zero. For nonzero $u_l$, the $m=0$ supremum forces $z\to+\infty$ for positive $u_l$ and $z\to-\infty$ for negative $u_l$.

Interpolate the prices along a segment to a choice giving finite integrated reward with positive $m$, for instance $(\lambda,m,r,s)=(0,1,0,-1)$. The pointwise directional difference quotient of $G$ tends to $-\infty$ on the indicated interval. In detail, on approaching the initial endpoint any maximizing logit for the nonzero $u_l$ must escape to the stated end by convexity and pointwise convergence of the maxima. The perturbed contact reward at that logit minus the initial supremum, divided by the segment parameter, is at most the directional change evaluated at that logit. Its term $-z(F(a_l)-F(z))$ tends to $-\infty$. Any other contact quotient is bounded above by its full segment secant. Convexity also bounds the full quotient from above everywhere by the integrable endpoint difference of $G$. Reverse Fatou contradicts minimality. With $m>0$, a nonpositive slope of $u_l$ would give a positive nonintegrable tail at $+\infty$ by testing a fixed sufficiently large positive $z$. This proves both assertions.

**Smooth contact profiles.** Write $w_l=u_l/m$ and $Z_l(x)$ for the unique maximizing logit. The strict second derivative of the reward in the probability variable $y=F(z)$ is
$$
 -m\frac{F(a_l)(1-y)+(1-F(a_l))y}{y^2(1-y)^2}.
$$
The optimum is between $a_l$ and $w_l$. Its equation is
$$
 w_l= Z_l+\frac{F(a_l)-F(Z_l)}{g(Z_l)}. \tag{4}
$$
The derivative of the right side in $Z_l$ is $1+(1-F(a_l))e^{Z_l-a_l}+F(a_l)e^{a_l-Z_l}>0$. Differentiating in $x$ gives a positive numerator $w_l'+a_l'g(a_l)/g(Z_l)$, hence $Z_l'>0$. The solutions are real analytic and depend smoothly on the prices locally. The active contact set
$$
 \Omega=\{x:D_H+D_C>p(F(a_H)-F(a_C))\}
$$
contains an open interval. Its boundary and ties have measure zero, since the analytic difference is strictly positive where the direct reward is negative.

If $Z_l$ is affine, it must equal $a_l=w_l$. In fact for two increasing affine lines $Z_l,a_l$, unequal slopes would cause the fraction in (4) to grow exponentially at $+\infty$ if $Z_l'>a_l'$, or tend to $-1$ there and $+1$ at $-\infty$ if $Z_l'<a_l'$. Equal slopes with constant difference $c$ give the limits $e^c-1$ and $1-e^{-c}$, equal only at $c=0$. Also $Z_H,Z_C$ cannot agree identically. By (4) this would imply $p(F(a_H)-F(a_C))\ge0$ everywhere.

**Exact integrated targets.** Positive slopes give uniform exponential decay on a neighborhood of the prices for occupation differences and all the moment integrands of the maximizing operations, up to polynomial factors. This follows by placing the logits between the two increasing lines. Thus (3) is continuous in $v$ at fixed minimizing prices, and differentiable in the prices there using the unique maximizing operations almost everywhere. The optimum with direct swaps outside $\Omega$ and two unit contacts at $Z_H,Z_C$ inside $\Omega$ has
$$
 n=w=R=0,\qquad Q=q_0\le Q_*,\qquad
 \lambda(q_0-Q_*)=0,qquad P=U(v), \tag{5}
$$
where $q_0=Q_*$ for equality. These are integrated contacts before internal completion. At positive $U(v)$ the heat $q_0$ is positive since $q_0/2-U(v)$ equals the nonnegative entropy of the exterior operations plus $R$. At such a bias at least one $Z_l$ is nonaffine. Otherwise $p=m(a_H-a_C)$ gives strictly negative direct reward off $x=v$, and both contacts have zero current.

By the numerical upper and lower certificates of the contact theorem, biases approaching the global optimum stay in a compact subset of $(0,\infty)$. For example, the first certified bias panel and the bound above six exclude both ends. Formula (3) gives upper semicontinuity by testing the minimizing prices at a limit bias. Thus there is a maximizing bias. On any asymptotically maximizing sequence, extract a subsequence with bias and minimizing prices converging. By Fatou applied to $G\ge0$ the limiting prices minimize at the limiting bias, so all the strict properties above hold at the limit.

# 2. The loss forces approximation by affine lines

For the lower bounds use any sequence approaching $P_\infty$, with prices and biases converging as above. Put $\Delta=P_\infty-P$. All constants below may be fixed on this subsequence. Let $t_0$ be the direct transmission, $t_{li}$ the lead-to-probe transmissions. At any energy the lead operations pay
$$
 J_{\rm ext}=t_0 p(F(a_H)-F(a_C))+\sum_{l,i}t_{li}J_l(x,z_i).
$$
By (2), (3) and the balances,
$$
 \Delta\ge U(v)-P=\lambda(Q_*-Q)+mR+\int(G-J_{\rm ext}) . \tag{6}
$$
All terms on the right are nonnegative. In particular $R\lesssim\Delta$. Unused capacity at each lead pays zero. More precisely $G-J_{\rm ext}$ is a sum of the following nonnegative terms:

* the direct weight times the gap from the direct reward to $G$,
* $1-t_0$ times the gap from $D_H+D_C$ to $G$,
* for each lead the unused fraction $1-t_0-\sum_i t_{li}$ times $D_l$, and the losses $\sum_i t_{li}(D_l-J_l(x,z_i))$.

On any fixed compact interval, strict curvature in $y$ gives a uniform lower bound
$$
 D_l-J_l(x,z_i)\ge c\min(1,|Z_l(x)-z_i(x)|^2).
 \tag{7}
$$
Indeed the displayed second derivative is bounded above by a strictly negative constant, and $Z_l$ remains bounded. On a closed interval strictly inside the limiting $\Omega$ where the limiting contact current $F(a_l)-F(Z_l)$ is nonzero, both the direct and unused fractions therefore cost a positive amount per unit.

Choose such an interval for a nonaffine contact, further requiring $|Z_l''|\ge c>0$ there, uniformly for the sequence by smooth convergence. The length on which any one affine logit is within $\eta$ of $Z_l$ is $O(\sqrt\eta)$. Indeed the set with derivative difference below $\sqrt\eta$ in absolute value has this length by monotonicity, and on each of the two remaining monotone pieces the same bound follows by change of variables. Choose $\eta=c_0/N^2$ with $c_0$ sufficiently small. At least half the interval remains outside all $N$ such sets. Equations (6) and (7) give
$$
 \Delta\gtrsim N^{-4}. \tag{8}
$$

# 3. Internal currents and the second obstruction

Let $\chi(A,B)$ be any compactly supported Lipschitz function on the open half-plane $B>0$, extended by zero. Denote by $I_i$ the aggregate particle amount reaching probe $i$ from the leads. We first show
$$
 \left|\sum_i\chi(A_i,B_i)I_i\right|\le tR+C_\chi NM/t^2
 \qquad(t\ge t_0'), \tag{9}
$$
for a sufficiently large constant $t_0'$ depending only on the test. By particle balance the sum is the pairing of internal exchanges with price differences $\chi_i-\chi_j$. After charging $tR$ only pairs and energies with $0<t|z_i-z_j|<|\chi_i-\chi_j|$ can contribute positively.

At least one endpoint then lies in the compact support. On a unit interval $[k,k+1]$ this implies
$$
 |F(z_i)-F(z_j)|\le C e^{-c|k|}|z_i-z_j|\le C'e^{-c|k|}/t .
$$
The logits differ by at most $2\|\chi\|_\infty/t$. Also, writing $\delta A=A_i-A_j$, $\delta B=B_i-B_j$, the Lipschitz property gives
$$
 |\chi_i-\chi_j|\le C\left(|z_i-z_j|+(2+|k|)|\delta B|\right).
$$
Thus $\delta B\ne0$ on a contributing pair for $t$ sufficiently large, and the length within this unit interval where the inequality can hold is $O((2+|k|)/t)$ by the affine logit difference. Summing over the intervals costs $O_\chi(t^{-2})$ for each unit of pair capacity. With $M_i$ modes at probe $i$, $\sum_{i<j}\min(M_i,M_j)\le NM/2$. This proves (9) without bounds on the actual temperatures or potentials.

We claim
$$
 \Delta\gtrsim\min\{N^{-2},(NM)^{-1/2}\}. \tag{10}
$$
Suppose to the contrary that both $N\sqrt\Delta\to0$ and $\sqrt{NM}\Delta\to0$. By (9), taking $t=(NM/\Delta)^{1/3}$, the left side tends to zero for every $\chi$. But the first smallness condition forces the signed contact amounts to converge, when tested against $\chi$, to
$$
 \sum_{l=H,C}\int_{\Omega}
  [F(a_l)-F(Z_l)]\,
  \chi\big(Z_l-x Z_l',Z_l'\big)\,dx , \tag{11}
$$
using the **limiting** bias and prices in this expression.

To verify this, work first on a compact energy interval. By (6) and (7) we may discard contact transmissions with logit error above $\eta$ at cost $O(\Delta/\eta^2)$ in total weight. Choose $\eta$ so that $\sqrt\Delta/\eta\to0$ and $N\eta\to0$. On the remaining contacts the occupation errors tend to zero. For a nonaffine limiting curve omit small neighborhoods of the finitely many zeros of $Z_l''$ on the compact interval. On each remaining interval the approximating curves have monotone derivative for large indices. For each probe the portion with logit error at most $\eta$ and derivative difference at least $d>0$ in absolute value has length at most $4\eta/d$. Summing over the probes gives $o(1)$ for fixed $d$. Thus slopes, and hence also intercepts, approach the tangent values in measure under the contact weights, by letting $d\downarrow0$. An affine limiting curve has zero limiting current and contributes nothing. Where the contact pair wins strictly and the limiting contact current is nonzero, (6) forces the total contact transmission at that lead to converge to one in local mean. Where direct wins strictly it converges to zero. These statements suffice by exhaustion, since ties have measure zero. Finally the tails of all contacts tested by $\chi$ are uniformly exponentially small by compactness of its support and the lead capacities. This proves (11).

The signed measure in (11) is nonzero. On each open interval where $Z_l''\ne0$, the tangent map traces an analytic graph in the slope coordinate $B=Z_l'$. The derivative of its intercept with respect to $B$ is exactly $-x$. Two such graphs from disjoint parameter intervals of the same curve can intersect only in a countable set. Otherwise an analytic coincidence on an interval would force the same $x$ by that derivative. For different curves the same reasoning would imply $Z_H=Z_C$ identically, already excluded. There are at most countably many such graphs. Restrict to a small active arc of a nonaffine contact with nonzero signed current. Removing all intersections and any isolated exceptional points still leaves a set carrying nonzero measure from that arc and none from the other arcs. A compactly supported Lipschitz test detects this signed measure. This contradicts (9) and proves (10).

The subsequence argument establishes uniform positive constants in (8) and (10), since any failure would give a sequence of ratios tending to zero. It also excludes attainment at any bounded number of probes even with unrestricted mode counts.

# 4. Approximating the optimal contacts and correcting four moments

Fix a maximizing bias and prices, using (5). We first prepare two kinds of finite contact data with a common approximation parameter $k\to\infty$.

**Tail regularity.** For both optimal logits,
$$
 0<c\le Z_l'\le C,\qquad |Z_l''|\le C,\qquad
 |Z_l-xZ_l'|\le C\log(2+|x|). \tag{12}
$$
Each nonaffine curve has only finitely many zeros of its second derivative. Here is a direct verification. Drop $l$, let $d=w-a$, $t=Z-a$ and rewrite (4) as
$$
 t+(1-F(a))e^t-F(a)e^{-t}+2F(a)-1=d.
$$
It suffices to treat $x\to+\infty$, since replacing each logit $L(x)$ by $-L(-x)$ preserves (4). If $d\to+\infty$, then $0\le t\le d$ and the equation first gives $e^t=O(d)$ and then $e^t\sim d$. Its first derivative gives $t'\sim 1/x$ because the derivatives of $F(a)$ are exponentially small. Differentiating again gives $t''\sim-1/x^2$. Indeed the leading terms of the second derivative are $(1+e^t)t''+e^t(t')^2$ up to exponentially small coefficients and remainders. For constant $d$, $t$ is analytic in $e^{-a}$ at zero by the implicit function theorem. For $d\to-\infty$ put $U=e^d$, $V=e^{-w}$ and $t=d+1+\tau$. Then
$$
 (1+UV)\tau+Ue^{1+\tau}-Ve^{-1-\tau}+2UV=0 .
$$
This has an analytic solution $\tau(U,V)$ vanishing at the origin, necessarily the desired branch by uniqueness. In both analytic cases, after the affine part one has an absolutely convergent series of decaying exponentials. The exponents form a locally finite set, being nonnegative integer sums of one or two positive rates. The series and its first two derivatives converge absolutely for all sufficiently large $x$. Unless the curve is affine the first nonzero decaying term gives the eventual sign of the second derivative. This proves all assertions by real analyticity and positivity of $Z'$.

**Four independent corrections.** Select four bounded contact intervals, with a lead specified on each, inside $\Omega$. A common intercept shift on the selected lead over each selected interval gives four independent columns of derivatives of $(n,w,R,Q)$. In fact the pointwise columns at the ideal logits are
$$
 g(Z_l)(1,x,-w_l,\mathbf1_{l=H}(v+x))^{\mathsf T}
$$
by (4). If a row $(a,b,c,d)$ annihilates them on any open part of $\Omega$, then subtracting the two equations gives $-cp/m+d(v+x)=0$. Since $v>0$ this forces $c=d=0$ and then $a=b=0$. Select four independent point columns and small intervals around them, disjoint by small perturbations if necessary. The integrals of the columns are still independent.

**Mesh and operations.** Use a cutoff $L_k=10\log k/\kappa$ with $\kappa>0$ sufficiently small that the ideal occupation differences, derivatives of $F$ at the ideal logits, and those quantities times any of the fixed polynomial weights below are bounded by $C e^{-\kappa|x|}$. Partition $[-L_k,L_k]$ into $O(k)$ cells of lengths
$$
 h_i\le C k^{-1} e^{\kappa |t_i|/50}
$$
with centers $t_i$. For instance partition in the coordinate with derivative $e^{-\kappa |x|/50}$ using mesh $1/k$, then include zero, the four control interval boundaries and all isolated zeros of the two curvatures. This gives the asserted lengths since the maximal length is $O(k^{-4/5})$. On each cell use a private probe per lead on its contact portion, taking unit swaps, and a direct swap on the direct portion. These are finite unions of intervals by analyticity on the bounded range. Omit empty contacts. Reflect outside the cutoff. All ideal tail errors in the moments and objective are $O(k^{-10})$.

We will use the following two choices of probe logits on the contact portions.

* In the **constant approximation**, take the constant $Z_l(t_i)$ at first. This is only a limiting operation. The slope is subsequently made strictly positive. The error in logit is at most $C h_i$.
* In the **tangent approximation**, use $Z_l(t_i)+(Z_l'(t_i)+d_i)(x-t_i)$, with $|d_i|\le C/k$. Its logit error is at most $C(h_i^2+h_i/k)$. The specific slope adjustments are given below. All slopes lie in a fixed compact subset of the positive ray by (12).

Write $a=1,2$ for these two cases respectively. The four integrated data before correction differ from (5) by $O(k^{-a})$. This follows by integrating the pointwise errors against an exponentially decreasing majorant, using the mesh bound. The controls have derivatives converging to the four selected columns and uniformly bounded second derivatives. For any prescribed
$$
 0<\rho\le k^{-a}
$$
solve for the four shifts giving
$$
 (n,w,R,Q)=(0,0,\rho,q_0). \tag{13}
$$
They have size $O(k^{-a})$ by the inverse function theorem with uniform bounds. Explicitly, the inverse linearization at zero is bounded, and on a ball of a sufficiently large fixed multiple of $k^{-a}$ the resulting Newton map with that fixed inverse sends the ball into itself with derivative norm tending to zero.

After the shifts the moment demand $b_i=\int u j$ of a contact probe satisfies
$$
 |b_i|\le C_L k^{-1}(1+|t_i|)^{-L}
 \quad\text{for each fixed }L>0. \tag{14}
$$
The exterior reward loss is $O(k^{-2a})$ by stationarity in the logits and the squared error estimate. In detail, on each contact cell the second derivative of $J_l$ between ideal and approximate logits is bounded by $C e^{-\kappa |x|}$ after decreasing the initial $\kappa$ if necessary. The integrated square of either error estimate with this weight has the claimed order by the mesh rule. Direct swaps have no loss inside the cutoff. Thus (6), now with $P_\infty=U(v)$, gives
$$
 P_\infty-P=O(k^{-2a}+\rho). \tag{15}
$$
Here the contact calculation alone gives the identity, and the internal completion below realizes the right side exactly at (13).

# 5. One mode per probe by rescaling the internal energies

Use the constant approximation with $\rho=k^{-2}$. For each fixed $k$ give each contact probe a distinct positive number $c_i$ in $(1,2)$, and now use slope $B_i=\theta c_i$ with $\theta>0$ arbitrarily small. The four shifts solving (13) continue continuously with $\theta$ for fixed $k$, so (15) holds with the same order for sufficiently small $\theta$. At most three extra probes with no contacts and different $c_i$ can ensure noncollinearity of the vectors $y_i=(-A_i,-c_i)$ at $\theta=0$. Put $b_i=0$ on the extra probes.

In the coordinate $s=\theta x$ write $\widetilde b_i=((b_i)_1,\theta (b_i)_2)$. We have
$$
 \sum_i \widetilde b_i=0,\qquad
 \sum_i y_i\cdot\widetilde b_i=\rho>0 .
$$
These relations persist at $\theta=0$. At zero, the internal completion argument from the contact theorem gives antisymmetric currents $c_{ij}^{\rm int}$ with the indicated divergences and $(y_i-y_j)\cdot c_{ij}^{\rm int}>0$ on each edge of the complete graph. Recall that one first assigns positive components along every edge difference using up the reserve, then solves the residual by perpendicular corrections. On a noncollinear complete graph the only annihilators of such corrections are translations and scalar multiples of the signature field, so these two conditions suffice.

Bracket every current strictly by two independent signed directions $(F(A_i+c_i s)-F(A_j+c_j s))(1,s)$ on its edge. This is possible since the first factor has the sign of $(y_i-y_j)\cdot(1,s)$ and the desired direction is in that open half-plane. Even a vertical direction is bracketed by taking points on opposite sides of the logit crossing. The finitely many bracketing points can all be chosen distinct and nonzero by openness. Replace them by small disjoint intervals away from zero, retaining independent integrated columns and strictly positive coefficients.

For small $\theta$ the demands and columns in the $s$ coordinate vary continuously. The coefficients can still be chosen positive and bounded for this fixed $k$. Indeed the two columns on each edge of a spanning tree allow correction of all small zero-sum changes in divergence, by eliminating the leaves in order. Use the same intervals in $s$, hence far from all external operations in $x$, with transmission equal to **$\theta$ times** each coefficient. The change of variables $dx=ds/\theta$ now gives precisely the demanded particle and energy moments $b_i$. Every coefficient is strictly interior for small positive $\theta$. All the internal intervals are disjoint and every probe has just one mode. This proves a loss upper bound $O(k^{-2})$ using $O(k)$ probes and $O(k)$ modes.

# 6. Many modes with only order $k$ probes

Use the tangent approximation with
$$
 k^{-4}\le\rho\le k^{-2}.
$$
We construct an internal completion with $O(k)$ probes and $O(1/(k\rho^2))$ modes. The two issues are spread of currents over many partners and reuse of the same modes at different partner energies.

## Auxiliary probes and crossing separation

Introduce six groups each of $k$ auxiliary probes without contacts. Use signatures $y=(-A,-B)$ for logits $A+Bx$. Group centers have six distinct slopes separated by fixed gaps and larger than all contact slopes by a fixed positive amount. For three groups the intercepts are large positive constants and for the other three they are large negative constants. Choose each triple noncollinear in signature space. In each group vary the intercepts around the center by equally spaced offsets in $[-\delta,\delta]$, for a sufficiently small fixed $\delta>0$. Join every two different groups by all possible edges. Join every contact probe to every member of its corresponding three groups, using the positive triple for $t_i>0$ and the negative triple for $t_i<0$.

For a contact line and any of its partners let $X_i$ be their crossing, the energy where their logits agree. The auxiliary line at $t_i$ is strictly above the contact value by at least a fixed positive constant for $t_i>0$, strictly below for $t_i<0$. Indeed its slope exceeds every $Z_l'$ and its intercept can be chosen on the indicated side of both $Z_l(0)$ with ample margin. Hence
$$
 X_i<t_i-c\quad(t_i>0),\qquad
 X_i>t_i+c\quad(t_i<0),\qquad
 |X_i|\le C\log(2+|t_i|).
 \tag{16}
$$
The last bound follows from (12), the bounded auxiliary intercepts, slope separation and $|t_i|/k=O(1)$.

We choose the contact slope adjustments to separate the crossings even near zero curvature. Treat each lead and half-axis separately. Split at the finitely many curvature zeros and control boundaries. Within one resulting interval let $s$ be the sign of $Z_l''$, or take $s=1$ on an affine curve. Order the contact centers by increasing $|t_i|$, with rank $j=1,2,\ldots$, and set
$$
 d_i=\operatorname{sign}(t_i)\,s\,j/k^2 .
$$
These are $O(1/k)$. For a fixed auxiliary partner, consecutive crossings in this list have distance at least $c'/k^2$ and are monotone. Indeed for consecutive centers $t_i,t_{i+1}$ the difference of the next and current contact lines at $X_i$ is
$$
 \int_{t_i}^{t_{i+1}} Z_l''(r)(X_i-r)\,dr
 +(d_{i+1}-d_i)(X_i-t_{i+1})-d_i(t_{i+1}-t_i).
$$
The common correcting intercept cancels. By (16) all nonzero terms have sign $-s$, and the middle term has magnitude at least $c/k^2$. Divide by the bounded positive difference between auxiliary and next contact slopes to obtain the claim. The number of lists is bounded independently of $k$. With a contact probe fixed, the crossings against members of any one group have spacing at least $c''/k$ by the intercept offsets. The same assertion holds between two auxiliary groups.

## Distributing the demands

Write $w_i=(1+|t_i|)^{-L}$ for contact probes, with $L$ a sufficiently large fixed exponent to be specified below. By (14) each contact demand has size $O(w_i/k)$. On every contact-to-auxiliary edge prescribe a positive entropy amount comparable to $\rho w_i/k^2$, and on edges between auxiliary groups prescribe amounts comparable to $\rho/k^2$. Normalize all amounts by a common factor so their sum equals $\rho$. That factor is bounded above and below by positive constants since there are $15k^2$ edges between groups and $O(k^2)$ other edges. Denote the amounts by $r_{ij}$. Start with the currents
$$
 c^0_{ij}=r_{ij}\frac{y_i-y_j}{|y_i-y_j|^2}.
$$
All used edges have slope separation bounded away from zero. We claim the currents can be corrected perpendicularly to give exact divergence $b_i$, while keeping the final bounds
$$
 |c_{ij}|\lesssim w_i/k^2\quad\text{on contact edges from }i,\qquad
 |c_{ij}|\lesssim 1/k^2\quad\text{between groups}. \tag{17}
$$

At a contact probe divide its residual evenly among the $k$ triples of its partners, one from each group with the same index. For each triple resolve this demand using two perpendicular **unit** directions from the contact to members of the triple. These can be chosen with an inverse bound $C(1+|y_i|)^2$, since some two differences have determinant bounded below by one third of the area determinant of the triple by expansion. To account for this factor, the part of the residual due to the original $b_i$ uses (14) with exponent $L+3$ and (12). The part due to the starting currents has size $O(\rho w_i/k)$, and $\rho(1+|y_i|)^2$ stays bounded on our truncated domain. This gives the first bound in (17). Each auxiliary probe now has residual load $O(1/k)$, and these loads have zero total and zero pairing with the auxiliary signatures.

For clarity we prove the required uniform right inverse for these auxiliary loads. At the six unperturbed centers, first handle the deviations from each group's mean load. For a given group, use two independent fixed perpendicular directions towards two other groups. Resolve each deviation into these two directions and distribute each coefficient evenly among all $k$ partners in that group. Every receiving probe sees zero net load from this operation since the deviations sum to zero within their source group. The remaining six total loads have zero sum and zero pairing with the centers. Solve this fixed complete graph by perpendicular corrections as in Section 5 and distribute each group current equally over its $k^2$ edges. In all, for loads of maximum size $B$ the individual edge currents are $O(B/k)$.

For the actual small offsets use the following converging correction. Let $Y_a$ denote the six centers, $\bar Y$ their mean. A load with zero pairing at the actual signatures has pairing $O(\delta k B)$ with the centers. Subtract from each member of group $a$ an appropriate common scalar times $Y_a-\bar Y$, with the same scalar for all groups. This restores zero center pairing at cost $O(\delta B)$ per node by $\sum_a|Y_a-\bar Y|^2>0$, preserving zero total. Solve the centered problem just described. Replace each perpendicular unit direction by the actual perpendicular unit direction with the same orientation. This changes each edge current by $O(\delta B/k)$ by center separation. The residual is now $O(\delta B)$ at every node, and still has zero total and zero actual pairing. Taking $\delta$ small enough and iterating gives a convergent solution with edge bound $O(B/k)$. This proves (17).

## Implementing the currents

On an edge put $X$ for its crossing and $q=(c_{ij})_2-X(c_{ij})_1$. Let $w=w_i$ for a contact edge and $w=1$ between groups. Since $y_i-y_j=(B_j-B_i)(-X,1)$,
$$
 (B_j-B_i) q=r_{ij},\qquad |q|\asymp\rho w/k^2,
 \qquad |(c_{ij})_1/q|\lesssim1/\rho .
$$
Use two windows $h\le\pm(x-X)\le2h$, $h=c_0\rho$, with fixed small $c_0>0$. For each unit of transmission the two integrated columns have $q$ coordinate of the required sign, while their particle-to-$q$ ratios have opposite signs and magnitudes at least $1/(2h)$. This follows since the current has the sign of $(B_j-B_i)(x-X)$ and the mean displacement on either window lies within it. Thus for small $c_0$ the desired vector is strictly bracketed.

On these windows the absolute logits are bounded by $C\log(2+|t_i|)$ for contact edges by (16) and the fixed auxiliary lines. They are bounded by a constant between auxiliary groups. Choose $L$ sufficiently large in the definition of $w_i$ so that $g(z)\ge c w$ on every intervening logit segment. This choice uses only the line bounds, independently of the current construction. The absolute occupation gap is at least $c' w h$ by the slope separation. The absolute $q$ contribution at unit transmission on either window is at least $c''w h^3$. The two positive coefficients implementing the desired vector are therefore at most
$$
 C/(k^2\rho^2).
$$
Split them over a common integer number of parallel channels of that order and strictly larger than either coefficient, yielding interior transmissions.

At every vertex the windows of partners from a single list are disjoint by the spacing estimates, taking $c_0$ smaller if necessary since $\rho\le k^{-2}$. Use separate channel lists for the bounded number of such partner classes at that vertex. The same channels serve all partners within a class at their disjoint energies. A distinct channel can be reserved for its lead contact. At each energy each mode takes part in at most one reciprocal two-mode swap. There are $O(k)$ probes with $O(1/(k^2\rho^2))$ modes each. This proves the claimed mode count and gives loss $O(\rho)$.

# 7. Exact balances with rational scattering and the budget choice

The small-mode construction already has distinct slopes. For the tangent construction one may require all contact slopes distinct by arbitrarily small generic changes of those slopes about their centers. With $k,\rho$ fixed, recompute the four intercept shifts using the invertible control map of Section 4. Choose the perturbations sufficiently small to keep the crossing gaps at least half as large, the line bounds with harmless constant enlargements, and the error bound (15). One can do this before implementing the internal currents. The auxiliary states are already distinct. Thus in either construction the probe states can be kept distinct under all sufficiently small control variations.

For each fixed finite design the internal graph is connected, and each used pair has two independent transmission columns with strictly interior coefficients. Pick a spanning tree. Varying these two controls per tree edge spans the entire subspace of internal balance changes whose two sums over probes vanish. The sum of all probe balances is $-(n,w)$ for every choice of controls. The four grouped external intercept shifts have an invertible derivative in $(n,w,R,Q)$, hence some three give full rank in $(n,w,Q)$. The internal tree controls leave this last triple unchanged. Thus the tree controls and these three intercept shifts have a nonsingular square derivative for all probe balances and the equation $Q=q_0$. Vary the shifts here at fixed windows, keeping the probe slopes positive. The construction permits probe states as design variables.

Use the [rational gate construction](../2026-12-19-contacts/rational.md) on this finite collection of disjoint swaps at each energy. Its symmetric rational inner matrices use exactly the same ports. The gate convergence away from endpoints is uniform on any sufficiently small compact control ball. Variations of intercepts preserve an integrable majorant for all moments because for this fixed design the positive slopes are fixed. Hence both the balances and the heat converge uniformly on that ball. In the limiting design use the balances and heat error as local coordinates by the inverse function theorem. The approximating equation is then $y+e_j(y)=0$ on a small closed ball around zero with continuous errors converging uniformly to zero. Brouwer applied to $-e_j$ restores all equalities exactly, and the corrected powers converge to the original one. One can make the added power loss arbitrarily small at each fixed size. This justifies the assertion with passive rational scattering even when one mode is imposed on every probe in Section 5.

For $N\le M\le N^3$ choose $k$ a sufficiently small fixed multiple of $N$, rounded down, and use Section 5. For $M\ge N^3$ take $k=\lfloor c N\rfloor$ and
$$
 \rho=\max\{k^{-4},\sqrt{C/(kM)}\}.
$$
Choose $C$ larger than the mode constant in Section 6, then $c$ small enough that $Ck^3\le M$ and the probe count is at most $N$. This ensures $\rho\le k^{-2}$ and the mode count is at most $M$. The resulting rates match (8) and (10), proving (1).

# 8. A fixed finite list of allowed temperatures

Let $\mathcal B$ be a fixed finite set of at least two positive inverse temperatures and let the mode count be unrestricted. Then
$$
 P_\infty-\sup_M P_{N,M}(\mathcal B)\asymp N^{-2}. \tag{18}
$$
For the lower bound choose the interval in Section 2 smaller, so the derivative of the nonaffine active logit stays a positive distance from $\mathcal B$. This is possible since the derivative varies strictly there. The distance persists along the convergent subsequence of prices. Each affine logit is then within $\eta$ of the ideal one only on a set of length $O(\eta)$ in this interval. Taking $\eta=c/N$ gives the claim by (7). The same lower rate is uniform over lists of bounded cardinality, even if the entries vary, since one may extract a converging subsequence of each allowed slope in $[0,\infty]$ before choosing the interval.

For the upper bound replace the constant approximation in Section 4 by a line of any fixed slope $B_1\in\mathcal B$ through the cell-center value. Its error is $O(h_i)$ by (12), giving the same power estimate with $a=1$ and $\rho=k^{-2}$. Use distinct intercepts. To see that this is possible, allow independent small changes in the individual intercepts, correcting (13) by the four grouped shifts. At the unperturbed solution each individual intercept column for (13) is $O(1/k)$ by the mesh and exponential tail bounds. The inverse of the grouped derivative is uniformly bounded. Thus the derivative of any corrected pairwise intercept difference in the first member's own perturbation is $1+O(1/k)$. For fixed large $k$ one can avoid all finitely many equality surfaces by arbitrarily small perturbations, retaining the loss estimate.

Add one auxiliary probe of a different allowed slope $B_2$. The signatures span the plane since there are at least two distinct contact intercepts. Apply complete-graph internal completion with unrestricted modes as in the contact paper. A pair of equal slopes poses no problem here, since a strict current then has a nonzero particle component of the permitted sign and can be bracketed at two finite energies. The connected tree controls and intercept shifts of Section 7 again give rational implementations at unchanged temperatures and probe count. Unlike (1), (18) places no upper bound on the number of internal modes. The constants for the upper estimate here can be chosen uniformly when $B_1$ ranges over a bounded positive interval, regardless of the size of the nonzero separation from $B_2$, since only the unconstrained internal mode count and approximation order need absorb poor conditioning.

# 9. Counting distinct temperature values as well

Now count at most $S$ distinct inverse temperatures, allowing their values to be chosen with the design. For $2\le S\le N\le M$ we prove
$$
 \boxed{\displaystyle P_\infty-P_{N,M,S}\asymp
 \max\{(NS)^{-2},\min\{N^{-2},(NM)^{-1/2}\}\}.} \tag{19}
$$
We impose two balance equations on each probe, even when temperatures repeat.

**Lower bound.** On the interval used in Section 2 remove the portion where the derivative of $Z_l$ lies within $c_1/S$ of any of the $S$ allowed slopes. Since its curvature is bounded away from zero, the removed length is at most $C c_1$. On the rest, each affine line is within $\eta$ of $Z_l$ on a set of length at most $4\eta S/c_1$. This follows by splitting at the two sides of the region where the derivative is close to that line's slope, before any other deletions. Take $c_1$ small and then $\eta=c_2/(NS)$ with $c_2$ sufficiently small. A fixed positive length remains, proving $\Delta\gtrsim(NS)^{-2}$. The other obstruction (10) is unchanged.

**Two freely chosen temperatures in the small-mode construction.** In Section 5 take $c_i=1$ for every contacting probe and $c_i=2$ for a single auxiliary probe. At $\theta=0$ use distinct corrected intercepts as justified in Section 8, which works also for the zero-slope limiting contacts. This gives distinct noncollinear signatures in the rescaled coordinate. Equal slopes on an edge always give a strict particle component under the positive pairing constraint, so the two bracketing intervals still exist. The rest of Section 5 and the rational completion use just the two temperatures $1/\theta$ and $1/(2\theta)$. This proves an $O(N^{-2})$ loss with one mode per probe. It suffices for all $M\le N^3$ and for all $S$ below any fixed threshold.

**Quantizing the tangent slopes for larger budgets.** We give the changes to Section 6. Use six temperatures for the auxiliary groups as there. Choose $s_0$ equally spaced positive slopes on a fixed interval containing the full ranges of the two ideal derivatives in its interior. Take the auxiliary slopes larger than this interval by a fixed margin. Assume $s_0$ exceeds a sufficiently large fixed constant, and $s_0\le k$. Use
$$
 (k s_0)^{-2}\le\rho\le k^{-2}.
$$
Keep the lists of Section 6, but include virtual lines even in cells without contacts for the spacing argument. Each virtual line inherits the common intercept correction of its list. Let $s$ denote the curvature sign for a list, with the same convention for affine curves. For the center $t_i$ of rank $j$ in order of increasing $|t_i|$, set $m_i$ to the grid slope obtained by rounding $Z_l'(t_{i+1})$ in the direction $s\operatorname{sign}(t_i)$, using $t_i$ itself for the last center. Thus a positive direction means rounding upward. Use the line
$$
 Z_l(t_i)+m_i(x-t_i)-s j\rho
$$
before the common grouped intercept corrections. Since consecutive centers are at distance $O(k^{-1}e^{\kappa|t_i|/50})$, the slope error is $O(s_0^{-1}+k^{-1}e^{\kappa|t_i|/50})$. The vertical edit is $O(k\rho)=O(\sqrt\rho)$. Together these give logit errors at most $C\sqrt\rho e^{\kappa |t_i|/25}$ on the cells. This tends uniformly to zero on the chosen cutoff interval. The weighted integrated error and its weighted square are $O(\sqrt\rho)$ and $O(\rho)$ respectively by the exponential majorant of Section 4. The four shifts are therefore $O(\sqrt\rho)$ for (13), and (15) becomes $P_\infty-P=O(\rho)$.

As in (16), the crossing with a fixed partner is on the strictly smaller side of the positive center, or strictly larger side of the negative center. For consecutive centers the difference between the two lines at the first crossing $X_i$ is
$$
 \int_{t_i}^{t_{i+1}} (Z_l'(r)-m_i)\,dr
 +(m_{i+1}-m_i)(X_i-t_{i+1})-s\rho .
$$
The first term has sign $-s$ or vanishes by the chosen rounding direction, including the reversed orientation on the negative half-axis. The second term has the same property by monotonicity of the rounded slopes. The last term gives separation $c\rho$ between consecutive crossings, enough for the same windows with a sufficiently small width constant. The grouped shifts cancel in this difference. As before the spacing against any fixed partner group in the other direction is at least a constant times $1/k$.

The last bound of (16) now becomes
$$
 |X_i|\le C\log(2+|t_i|)+C|t_i|/s_0
$$
with constants independent of $s_0,k,\rho$, by the slope error and (12). The absolute logits on a crossing window satisfy a bound of the same form, using the auxiliary line and the bounded slope difference. Take $s_0$ larger than a fixed threshold so $g$ on those windows is bounded below by $c e^{-\kappa|t_i|/3}$. The polynomial factor from the logarithmic term is absorbed by choosing $C/s_0<\kappa/6$ and decreasing $c$. In the construction of the currents replace $w_i$ by $e^{-\kappa |t_i|/3}$. The contact loads satisfy $|b_i|\le C k^{-1}e^{-49\kappa |t_i|/50}$ by the mesh and tail bounds. Thus any polynomial conditioning factor from the contact signature is absorbed by this weight, since $|y_i|=O(1+|t_i|)$. Also $\rho(1+|y_i|)^2$ is uniformly bounded. All estimates in (17) and the mode count follow unchanged. Distinct signatures are obtained by the generic intercept perturbations of Section 8, keeping the slopes fixed and making the changes sufficiently small to preserve half the crossing separation at each fixed size. The rational gate argument also keeps every slope fixed.

Finally for $M\ge N^3$ and sufficiently large $S$ use
$$
 k=\lfloor cN\rfloor,\qquad s_0=\min(k,S-6),\qquad
 \rho=\max\{(ks_0)^{-2},\sqrt{C/(kM)}\}.
$$
Take $C$ large enough for the mode bound, then $c$ small enough for the probe bound and $Ck^3\le M$. Since $s_0\asymp S$, this proves (19), together with the two-temperature construction for the other regimes.

## Interpretation and limitations

At the contact optimum an ideal lead generally needs a curved function of energy for the partner logit. A finite probe offers a straight line. Tangents approximate the curve to second order in cell width, and the reward is stationary at the ideal partner, giving the fourth power in (8). A rate faster than the inverse square of probe count forces these lines to concentrate at the tangent states. Their signed particle demands do not cancel there. The small internal entropy and the limited energy range of near-equality of two different logits then force the extra mode cost in (9). The construction with very hot probes circumvents concentration on those finite-temperature states at the price of a second-order approximation error in power.

The argument proves rates up to constants. It supplies neither a useful finite-size estimate at the quoted numerical precision of the contact theorem nor a lower bound on rational implementation order. In particular, energy extent and maximum probe temperature are unrestricted resources in (1). All probe balances are integrated ideal Fermi moment constraints. The results give no claim of uniqueness or stability of the corresponding physical states at fixed device parameters. AI-assisted research for independent review.
