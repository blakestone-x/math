# High-voltage penalty at fixed heat

Fix any sufficiently small $q>0$ and temperatures as in [the frontier theorem](frontier.md). Write $p_\infty=p_R(q)$, and let $p_V$ denote the power supremum at exactly this heat and bias $V$. The reciprocal frontier is approached at a definite rate,
$$
 p_\infty-p_V=
 \frac{T_C p_\infty^2}{2(1+t_C)}
 \left(\frac1{T_H\chi_H}+\frac1{T_C\chi_C}\right)V^{-2}
 +O_q(V^{-4}).
 \tag{1}
$$
Here $u_H=q/T_H^2$, $u_C=(p_\infty-q)/T_C^2$, $t_i=J'(u_i)$ and $\chi_i=A_{dd}(t_i,0)>0$ in the notation of the frontier theorem. There is an expansion to every finite order in even inverse powers of $V$. Direct hot–cold swaps change this fixed-heat supremum by at most an exponentially small amount at high bias.

## One-contact cost including charge

For a signed particle moment $n=\int(F(x)-F(z))\,dx$ in addition to heat $u$, let $K(u,n)$ be the least contact entropy. For small $(u,n)$ the map
$$
 (t,d)\longmapsto(A_t(t,d),A_d(t,d))
$$
is smoothly invertible by the strictly positive Hessian at the origin, with diagonal entries $\pi^2/6,1/2$ and zero mixed derivative. At the inverse pair,
$$
 K(u,n)=tu+dn-A(t,d).
$$
The maximizing logit profile realizes both moments, proving equality. Since $A$ is even in $d$, $K$ is even in $n$. At $n=0$, Hessian inversion gives
$$
 K(u,n)=J(u)+\frac{n^2}{2A_{dd}(J'(u),0)}+O(n^4).
$$

## The scalar equation

Put $s=1/V$, $p$ near $p_\infty$ and
$$
 R(p,s)=\frac{\eta q-p}{T_C}-
 T_H K(q/T_H^2,sp/T_H)-
 T_C K((p-q)/T_C^2,-sp/T_C).
$$
At $(p_\infty,0)$ the function vanishes with derivative $R_p=-(1+t_C)/T_C<0$. Hence a unique smooth even root $p_0(s)$ exists locally. Taylor expansion gives (1) with $p_0(1/V)$ in place of $p_V$.

For any $p$ just below $p_0(1/V)$ the optimizing profiles give compatible lead currents and strictly positive internal entropy reserve $R(p,1/V)$. These imply feasibility using only separate contacts and internal probe exchanges. To detail the moment correction, on each lead choose two separated bounded intervals on which its nonzero outgoing current density keeps a strict sign. Change the transmission there to $1-\delta$, and choose the new contact occupation
$$
 F(\widetilde z)=F(x)-\frac{F(x)-F(z)}{1-\delta}
$$
for sufficiently small $\delta>0$. The values stay strictly between zero and one by compactness. The currents are unchanged and the entropy cost changes continuously, retaining strict reserve. The four transmissions provide independent controls of the particle and energy moments on both leads, since the two signed means on a lead belong to disjoint intervals. Truncate the tails, subdivide and assign separate affine probe logits matching the profile at cell centers with any prescribed positive slope. The integrated moments, reserve and four derivative columns converge by continuity on the compact intervals and tail integrability. Restore the moments by solving the four linear equations. The corrections are small and all inequalities persist.

Apply the [contact completion](../2026-12-19-contacts/contact.md) with a noncollinear auxiliary signature and, if desired, [the distinct-state and rational realization](../2026-12-19-contacts/rational.md). For exact lead moments include the four controls above alongside the internal tree controls. The tree controls span probe balances of zero total moment. In the quotient, the total probe moments are already determined by the four lead moments by conservation. Keeping the differences from zero at all probes except one along with the four prescribed lead moments therefore gives a square invertible control system. The last probe follows by conservation. This proves $p_V\ge p_0(1/V)$, including in the model with two prescribed probe temperatures.

## Direct exchange has exponentially small influence

Conversely use at each contact the supporting pair $(t_i,d_i)$ of $K$ for these actual $(p,s)$ and write $b_i=t_i x_i+d_i$. Only the direct channel can cause double counting. Its excess reward is at most
$$
 \big[(b_H-b_C-(x_C-x_H))(F(x_H)-F(x_C))\big]_+ .
$$
For a positive term, $|x_C-x_H|\le|b_H-b_C|$. Since $x_C-x_H=(1/T_C-1/T_H)(E-E_0)$ with $E_0=T_H V/(T_H-T_C)$, and
$|b_i|\le C q |x_i|+O_q(1/V)$, this implies $|E-E_0|\le C' q V+O_q(1/V)$ for sufficiently small $q$. Here the constants in the terms linear in $q$ depend only on temperatures since $0\le p\le\eta q$ and the inverse of the moment map has uniformly bounded derivatives. Both logits are at least $cV$ there with $c>0$. The integrated excess is consequently $O_q(e^{-c' V})$ after reducing the exponent. All internal entropy costs are nonnegative. The integrated comparison gives $R(p,1/V)\ge-O_q(e^{-c'V})$. For large $V$ any power above $p_0(1/V)$ is in the root neighborhood by the frontier bound $p\le p_\infty$. The strictly negative derivative in that neighborhood proves
$$
 p_0(1/V)\le p_V\le p_0(1/V)+O_q(e^{-c'V}).
$$
This proves (1) and all finite-order even expansions.
