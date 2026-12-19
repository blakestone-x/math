# Three internal steps suffice for the fastest convergence in probe count

Use [the matched reciprocal model](../2026-12-19-disconnected/pairs.md) with budgets $N$ probes and $M\ge N$ total probe modes. Restrict the internal graph to a forest of diameter at most a fixed integer $D\ge1$. One mode remains at each external lead. Apply either matched heat convention.

**Proposed theorem.** The sharp order of the infimum loss is
$$
 \boxed{\displaystyle
 \Delta_{N,M,D}\asymp
 \begin{cases}
 \max\{N^{-2}, M^{-1/2}\},& D=1,2,\\
 \max\{N^{-4}, M^{-1/2}\},& D\ge3 .
 \end{cases}}                                                       \tag{1}
$$
The constants in this formulation may depend on $D$. The same rates hold if every probe temperature must lie strictly between 1 and 2. Every construction here uses components with at most six probes and internal degree at most three. In the second line we also allow the simpler matching construction when modes are scarce.

In particular a forest of stars cannot attain order $N^{-4}$ even with arbitrarily many modes. Two adjacent centers, each joined to two leaves, can attain it. The constructions allow repeated states and arbitrary potentials. They give no bound on rational order.

## 1. Why a star loses an inverse square

For the $M^{-1/2}$ lower bound use [the diameter theorem](../2026-12-19-disconnected/diameter.md), and for $N^{-4}$ use [the resource theorem](../2026-12-19-resource-rates/resources.md). The [matching result](../2026-12-19-disconnected/matching.md) gives both bounds at $D=1$ and the upper bound at $D=2$. A forest with $D\le2$ consists of stars. Designate one center in each component, including isolated vertices. We prove the $N^{-2}$ loss bound for all stars without restrictions on temperatures or potentials.

Suppose $N^2\Delta\to0$. As in the matching proof, with $z_i=A_i+B_ix$ and $j_{li}=T_{li}(F(a_l)-F(z_i))$ the weighted contact currents have uniformly negligible tails with weight $1+|x|+|z_i|$. On every compact energy interval, the transmission measure concentrates on the contact set with the actual signatures close to the limiting tangents. After removing an arbitrarily small measure of energies, this tangent map on both labeled contact curves has a uniformly continuous inverse on what remains in the compact set. These facts use no degree restriction.

For the center $c$ in a star use its compactified parameters
$$
 a_c=A_c/(1+B_c),\qquad d_c=B_c/(1+B_c).
$$
Let $u_c+w_c z$ be the corresponding affine test of [the temperature proof](../2026-12-19-thermal/thermal.md), Section 1, and use it on every probe of that star. We claim that summed over all stars,
$$
 \sum_{i,l}\int |j_{li}|\, \frac{|(1-d_c)z_i-a_c-d_c x|}{1+|a_c|}\,dx\to0 .          \tag{2}
$$
This holds identically at the centers. At each leaf $i$, by its two balances, the signed integral over both leads without absolute values equals $-R_{ic}/((1+B_c)(1+|a_c|))$ where $R_{ic}$ denotes its internal edge entropy. Thus the sum of the absolute values of the signed integrals tends to zero by total entropy.

For (2) it suffices to justify the absolute values inside the integrals. Work on $|x|\le X$ and omit neighborhoods of the two current zeros together with an open cover of the exceptional energies of the tangent map, of total length less than $\epsilon$. On the retained compact labeled set all limiting currents stay away from zero. Keep only contacts sufficiently close to the limiting tangents. By inverse continuity, all such contacts at a single leaf have the same label and current sign, and oscillation below $\epsilon$ in both $(x,z_i)$ coordinates. This also holds for actual current signs wherever the transmissions are positive, by uniform continuity and convergence of the bias. The tested affine residual therefore varies by at most $2\epsilon$ on a leaf. Its absolute integral against the absolute currents costs at most the absolute signed integral plus $4\epsilon$ times the absolute current integral on that leaf. Restoring discarded terms inside and outside the absolute values costs $O_X(\epsilon)+o(1)$ on the compact set by the weighted contact estimates of the matching proof. On the tails the error is uniformly negligible as $X\to\infty$. This proves (2) upon taking the sequence limit first.

The external test now pays a strictly positive total amount in the limit. Indeed argument (4) of the temperature proof applies with center parameters on every contact, using (2) in place of the exact equation of the line. On compact good contacts, near any limiting point with vanishing residual the signed test product is nonnegative by compactness and the sign property there. On a smaller closed hot interval it is uniformly strictly positive. On the selected compact hot interval with good logits, a normalized residual near zero forces $|a_c|$ bounded. The compactness argument then gives uniform positivity for all these contacts. The total current on that interval is bounded below, and any set where the normalized residual is bounded away from zero has negligible absolute current by (2). This proves the assertion. But by the balances the external test summed over each component is just minus $w_c$ times its internal entropy, tending to zero in aggregate. This proves the obstruction.

## 2. Six probes for each group of four bins

It remains to obtain the second upper bound when $M\ge N^4$, since for fewer modes the matching rate suffices. We construct loss $O(\rho)$ with $O(k)$ probes and $O(\rho^{-2})$ modes, where $k\to\infty$ and
$$
                         k^{-4}\le\rho\le k^{-2}.
$$
Use the fixed bias $v_m$ and optimal direct interval throughout. We first prepare one contact for each bin with a line approximating the return curve to second order, then split the bins into groups and join two leaves to each of two adjacent central probes.

Put $h=1/k$ and use the notation $u=1+|x|$, $r_l=\min(1,|x-x_l^0|)$ and the simple-zero estimates (2) in [the matching proof](../2026-12-19-disconnected/matching.md). Retain the separate contacts only for
$$
             |x|\le C_0\log k,\qquad r_l(x)\ge A h^2
$$
where $A$ is a sufficiently large fixed constant. Use $O(k)$ bins of single sign on the two rays at each lead with lengths bounded by
$$
                   \ell_i\le C h\,r_l(x)^{1/2}u(x)^{5/4}             \tag{3}
$$
everywhere on each bin, as in the matching proof. The same transformed mesh works since $\sqrt{r_l}\ge\sqrt A h$ near a zero and the variation of $\sqrt{r_l}$ is $O(h)$ there. Thus $r_l,u$ are uniformly comparable within bins. Use a sufficiently large $C_0$ that omitted tail moments and integrated support scores are $O(h^5)$. The omitted neighborhoods of the zeros cost $O_A(h^4)$ in the moments and $O_A(h^6)$ in score by simple vanishing and stationarity.

On each retained bin use unit transmission to a private probe with the line $L_i$ tangent to $Z_l$ at the midpoint, with grouped intercept shifts described below. Use the original sign on both leads. Let
$$
 J_i=\int_i (F(a_l)-F(L_i))\,dx,\qquad
 \xi_i=J_i^{-1}\int_i x(F(a_l)-F(L_i))\,dx .
$$
Require the total particle and $x$ moments of the contacts to vanish, the heat to equal $Q_*$, and the reserve to satisfy
$$
                  -\sum_i J_i L_i(\xi_i)
                    =\rho\sum_i |J_i|(1+\xi_i^2).                    \tag{4}
$$
Apply the four grouped shifts of [the resource theorem](../2026-12-19-resource-rates/resources.md), Section 4, on fixed compact control intervals away from the zeros with endpoints in the mesh. They solve these four equations exactly with size $O(h^2)$. Here are the quantitative details.

The logit error before shifting is $O(\ell_i^2)$ by the bounded curvature. Relative to $r_l$ this tends to zero uniformly by (3), so the current sign agrees with the ideal one by the simple-zero estimates. The initial errors in the four equations are $O(h^2)$ by exponential decay including the polynomial factors from (3), and $\rho\le h^2$. The extra term on the right of (4) has derivatives up to order two with respect to the grouped shifts of size $O(\rho)$ since all controls lie on compact intervals of nonzero current density. In particular the derivatives of each controlled $\xi_i$ are bounded uniformly by dividing both its defining integrals by the bin length. The four Jacobian columns therefore converge to the usual independent ones and second derivatives are uniformly bounded. The inverse argument gives the claimed exact shifts. They preserve all signs, and the probe slopes are strictly between $1/2$ and 1. Stationarity and the integrated squared-error estimate from (3) give contact score loss $O(h^4)$ including omitted regions. The total reserve is $O(\rho)$ by decay, so power loss at exact heat is $O(\rho)$ by the support identity.

## 3. Effective contact points

Give each bin the effective point
$$
            (\xi_i,\zeta_i),\qquad
 \zeta_i=L_i(\xi_i)+\rho\,\operatorname{sign}(J_i)(1+\xi_i^2).
$$
Thus $\sum_i J_i(1,\xi_i,\zeta_i)=0$ by (4). We verify that these points satisfy the conclusions of [the cone lemmas](../2026-12-19-disconnected/cone.md), including the two slope ranges for the final chords.

Write $e_i=\zeta_i-Z_l(\xi_i)$. Uniformly,
$$
 |e_i|\le C h^2(1+|\xi_i|)^{5/2}.
$$
Near a current zero, outside the fixed control intervals, the estimate refines to $|e_i|\le C(h^2 r_l(\xi_i)+\rho)$. These constants near the zeros are independent of $A$. The small uniform errors preserve all strict comparisons (C) in the cone proof since the ideal inequalities have fixed positive margins on the contact rays. They also preserve (A) and (B) evaluated at the individual columns. Indeed the hot derivative lies above $.5+c/(1+|x|)$ and below $.5588$, by Section 6 of [the temperature proof](../2026-12-19-thermal/thermal.md). The cold secant about its current zero is at least $1+s>.6645$ with fixed margin, and its derivative is bounded strictly below $.90$ uniformly there and elsewhere. Outside fixed neighborhoods of the zeros the logit errors divided by the distance to the respective zero are $o(1/\log k)$, which suffices for all slopes on the truncated range. Inside smaller fixed neighborhoods the errors divided by distance are at most $C(h^2+1/A)$ and all ideal slope margins are uniformly positive. Choose $A$ large enough. The signs of $J_i$ agree with the signs at the mean points, so the signed inequalities follow.

Reverse cold signs in the cone decomposition only. As in Lemmas 3–4, split into $O(k)$ groups of two hot and two cold bins. All resulting common means $X$ satisfy $2.86<X<15.2$. In particular $X$ is separated from the contact rays by the [direct endpoint certificate](../2026-12-19-pair/pair.md), Section 2. On one lead within a group the two points either lie on opposite rays or have opposite signs, since $X$ is the signed mean of their abscissas. Thus if their separation is small they straddle the current zero, with separation equal to the sum of the distances to that zero. The secant slope through the perturbed points then differs from the ideal one by at most $C(h^2+1/A)$, and on such a small fixed neighborhood $Z_H'$ lies uniformly inside $(.5,.56)$ and $Z_C'$ uniformly inside $(.57,.90)$. For larger separations the slope error is $o(1/\log k)$, again smaller than the uniform margins on the truncated range. The required chord slopes follow.

## 4. A tree with two centers

For each group use one leaf for each bin share with its original line $L_i$. Its external transmission on the bin is the assigned fraction $f_i$ of the original unit transmission. The fractions on any bin sum to one, and its current from the lead on this leaf is exactly $f_iJ_i(1,\xi_i)$. Both hot leaves meet a hot-side center probe, and both cold leaves meet a cold-side center probe. These centers have no external contacts. Give the hot center the chord through its two effective points. Give the cold center the chord through its two effective points shifted up by $\rho/2$. Join the centers to each other.

At the mean $\xi_i$ of a leaf, the center logit minus the leaf logit has sign $J_i$ and magnitude between $\rho(1+\xi_i^2)/2$ and $2\rho(1+\xi_i^2)$. Thus the required outgoing current to the center has positive entropy. On $|x-\xi_i|\le\rho(1+\xi_i^2)/4$ the logit difference retains its sign and at least a quarter of $\rho(1+\xi_i^2)$ by the slope bounds. Its maximum absolute size is $o(1)$ uniformly. The unit-transmission current available on each half of that interval has magnitude at least
$$
               c\,g(Z_l(\xi_i))\rho^2(1+\xi_i^2)^2
$$
by the Fermi derivative and the uniform approximation. The two means bracket $\xi_i$, so positive coefficients supply the exact current. The total number of parallel modes for all such edges is at most
$$
 C k + \frac C{\rho^2}\sum_i
             \frac{|J_i|}{g(Z_l(\xi_i))(1+\xi_i^2)^2}
       =O(k+\rho^{-2}).
$$
Indeed the sum drops the shares since they sum to one on each bin. It is bounded by a constant times the integral of
$$
 \frac{|j_l(x)|}{g(Z_l(x))(1+x^2)^2}
$$
over both leads, by the uniform current comparison, bounded logit derivatives and vanishing maximum bin width. This integral converges since $|j_l|/g(Z_l)=|w_l-Z_l|=O(1+|x|)$ by stationarity with the affine contact price $w_l$.

The leaves of the hot center give total demand $(J,JX)$, $J>0$, and the opposite demand reaches the cold center. The two center logits at $X$ differ by $\rho/2$ with the cold center higher. They are uniformly bounded there by the cone estimates. Two further windows on the two sides of $X$ of width $\rho/4$ therefore supply the required moments with $O(1+J/\rho^2)$ parallel modes, as in the matching proof. Summing over groups gives $O(k+\rho^{-2})$ modes since $J$ sums to a bounded amount. This balances each leaf and center separately.

Use separate modes for the incident edges, and a separate mode on each leaf for the external contact. The lead contact shares on each bin are a mixture of allowed choices. Internal operations are disjoint reciprocal partial swaps, and the [same purification argument](../2026-12-19-disconnected/pairs.md) applies if full swaps are desired. Thus modes in total are $O(\rho^{-2})$ and probe count is $O(k)$ with no condition on internal bandwidth.

For $M\ge N^4$ take $k=N$ and $\rho=\max\{N^{-4},M^{-1/2}\}$. Since $M\le N^4$ was already covered by the matching result, reducing both input budgets throughout by a sufficiently large common factor and rounding down gives the stated upper budgets. This proves (1).
