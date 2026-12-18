# Angular stress forces acceleration on singly matched fence intervals

**Theorem.** Let K be a \(C^2\) strictly convex local maximizer of the normalized planar fence profile at a prescribed smaller share, and suppose \(U\) is an open arclength interval all of whose points have only outgoing minimizing caps (no incoming caps), with outgoing partner \(q(U)\) an interval all of whose points have only incoming caps. Use the proper positive-pressure problem, write \(s\) for source arclength, \(v=q'(s)>0\), \(k=k(s)\) for free pressure, \(L>0\) for free length, and \(b(k)=2[1-(kL/2)\cot(kL/2)]/k^2>0\). Then
\[
 v'=k\,v(1+v),\qquad k'=(1-v)/b(k)
\]
on \(U\). Both intervals are real analytic in arclength, \(v\) increases strictly, and the pressure is either strictly monotone or has a unique strict maximum (never a plateau or local minimum). Furthermore
\[
 \int_U k\,ds\le\log 2,\qquad
 \log\frac{v}{(1+v)^2}-\int^k x b(x)\,dx=\text{constant on }U .
\]
On each nontrivial compact subinterval the logarithmic bound is strict. The nonstrict bound is the correct statement for a general entire open interval, since endpoints could approach the universal transport bounds. No such branch can have the same limiting \(v\) at both endpoints. This is a condition on an actual isolated source-to-target interval, not a proof that every orientation gap contains one.

## Proof

The strict-convexity normal map is a homeomorphism, so the normal measure identity of [3647](https://github.com/blakestone-x/math/blob/2b03c16f72d867b767b831e6fc017edb6bdddad5/Square-Partitions/global-fence-normal-stress-and-variance-3647/theorem.md) pulls back to the wall. It gives a probability measure \(\mu\) on minimizing caps and a positive continuous stress density \(p\) on the wall, initially defined as
\[
 p(s)=\lambda+\int k_\gamma\,1_{W_\gamma}(s)\,d\mu(\gamma),\qquad \lambda>0,
 \qquad P_*\mu+Q_*\mu=p\,ds,
\]
where \(P,Q\) are source and terminal arclength positions and \(W_\gamma\) is the occupied counterclockwise wall interval. More precisely the expression first defines a bounded density a.e.; its distributional derivative is
\[
 dp=P_*(k_\gamma\mu)-Q_*(k_\gamma\mu),
\]
since the derivative of an oriented interval indicator on the circle is its point mass at the source minus the one at its terminal. As \(P_*\mu,Q_*\mu\) are nonnegative and sum to \(p\,ds\), the right side is absolutely continuous with bounded density, giving a globally Lipschitz representative \(p\ge\lambda\). This does not equate the separate endpoint populations in general.

On \(U\), uniqueness of the minimizing cap for each oriented endpoint and no incoming contacts there imply \(P_*\mu=p\,ds\). The pressure corresponds to the continuous actual outgoing branch \(k(s)\), so \(p'(s)=k(s)p(s)\) on \(U\), first weakly and then classically. Similarly \(p'(q(s))=-k(s)p(q(s))\) on the target interval. Source and target populations on the pair of intervals are exactly pushforwards along this branch, using uniqueness and the two exclusivity assumptions. By the locally increasing branch and transport formula of [3694](https://github.com/blakestone-x/math/blob/2b03c16f72d867b767b831e6fc017edb6bdddad5/Square-Partitions/fence-endpoint-hessian-rolling-radius-3694/theorem.md) and [3608](https://github.com/blakestone-x/math/blob/98e49b7c736ac422f9ef76d384dc35f623c617cf/Square-Partitions/positive-curved-fence-contact-transport-3608/theorem.md), \(q\) is \(C^1\) with \(v>0\), and \(p(q(s))v=p(s)\) pointwise after using the continuous representative. (A \(C^1\) partner graph locally follows by the scalar terminal stationarity IFT and positive endpoint Hessian diagonal.) Consequently \(v=p(s)/p(q(s))\) is \(C^1\), and differentiating its logarithm gives
\[
 (\log v)'=p'/p-(p'/p)(q(s))q'(s)=k(s)(1+v).
\]
The second geometric equation follows from the exact arclength transport identity \(v=1-b(k)k'\) of 3608. The positive-pressure range is interior to \(0<kL<\pi\), so the right side of this first-order system is analytic in \((v,k)\); its solutions are real analytic. The contact curvature relations in 3608 express \(\kappa_s=k\cot(kL/2)+\psi(k)k'\) and the target curvature similarly, so the arclength walls on both paired intervals are analytic.

The first equation gives \([\log(v/(1+v))]'=k\), and the universal transport bounds \(1/2<v<2\) give the integral estimate by taking interval limits. Strict positivity of \(k\) makes \(v\) strictly increasing, so the sign of \(k'\) can only change from plus to minus at a unique crossing of \(v=1\). Finally
\[
 \left[\log\frac{v}{(1+v)^2}\right]'=(1-v)k=k\,b(k)k',
\]
proving the invariant. The \(\log 2\) bound may be strengthened with the pressure-specific transport bounds if a compact pressure range is known. No priority claim or general global-successor inference. The statement received an independent internal audit; this is not an external review.
