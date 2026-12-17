# Analytic three-phase wetting does not accumulate along an ordered contact ray

Author proof, 17 December 2026. The accompanying independent audit is internal mathematical review.

## Theorem and local assumptions

Use Euclidean coordinates \((x,z)\) in an interior neighborhood of \((0,0)\). Let \(\sigma_0,\sigma_1,\sigma_2\) be positive real-analytic tensions for \(AB,AM,MB\), respectively, and let \(\rho>0\) be a real-analytic area density. Assume \(\delta=\sigma_1+\sigma_2-\sigma_0\ge0\) throughout the neighborhood, with \(\delta(0,0)=0\). On the outgoing ray \(x>0\) assume the partition is represented by two ordered Lipschitz heights \(u\le v\), with \(A\) below \(u\), \(B\) above \(v\), and \(M\) between them where \(u<v\). Require \(u(0)=v(0)=0\) and \(\operatorname{ess\,sup}_{0<x<t}(|u'|+|v'|)\to0\) as \(t\downarrow0\); the common tangent has been aligned with the \(x\)-axis.

For a constant pressure table \(\Pi\), assume the local pressure-adjusted comparison for compactly supported ordered graph edits: the change in perimeter minus \(\Pi\) applied to the area-vector change \(b\) is at least \(-C|b|^2\). This is a sufficient local hypothesis, not a characterization of minimizers. In particular, each of the localized one-parameter graph variations used below has \(|b|=O(|t|)\), so differentiable first variations of this adjusted energy have the usual stationary or one-sided minimizing signs.

Then for some \(r>0\) either \(u=v\) for all \(0<x<r\) or \(u<v\) for all \(0<x<r\). This includes the identically tied case of [3534] and all nonnegative analytic defects, including directions on which the leading homogeneous defect jet vanishes. It applies to any supplied ordered outgoing ray satisfying the hypotheses. At typical reduced \(AB\) contacts satisfying the local comparison and the precise hypotheses of [3518], its shortest-walk graphs supply the height and limiting slope hypotheses on each outgoing side; there is no new graph-structure assertion about arbitrary singular centers or exterior walls.

## 1. Two first-variation fluxes and exact endpoint angles

Set \(h=v-u\). Denote by \(\Delta\Pi_i\) the pressure of the upper label minus the pressure of the lower label on branch \(i\), so \(\Delta\Pi_0=\Delta\Pi_1+\Delta\Pi_2\). Set
\[
 G(x,z)=\int_0^z\rho(x,s)\,ds,\qquad
 L_i(x,z,p)=\sigma_i(x,z)\sqrt{1+p^2}+\Delta\Pi_i G(x,z).
\]
The adjusted graph action is the integral of \(L_0(x,u,u')\) on \(h=0\), and of \(L_1(x,u,u')+L_2(x,v,v')\) on \(h>0\). Write \(P=\sum L_{i,p}\) and \(K=\sum(L_i-pL_{i,p})\), using the active branches and each branch's own slope. On the dry set the heights and slopes agree almost everywhere.

A compactly supported simultaneous height variation \(u+t\phi,v+t\phi\) preserves the wet set and gives
\[
 P'=\sum L_{i,z}
\]
distributionally. A compactly supported common horizontal variation \(X_t(x)=x+t\eta(x)\) with \(u_t(X_t(x))=u(x)\), \(v_t(X_t(x))=v(x)\) carries the wet set. Changing variables in its action gives the first variation \(\int [\sum L_{i,x}\eta+K\eta']\,dx\), hence \(K'=\sum L_{i,x}\) distributionally. These derivatives and the area differentiability follow by dominated convergence on the compact support: heights and slopes are uniformly bounded and in both variations the branch indicator is fixed after the indicated change of variables. The signs are equalities because both signs of the parameter are allowed and the repair is quadratic. The right sides are bounded, so \(P,K\) have Lipschitz representatives.

The pressure potential
\[
 G_\Pi(x)=\Delta\Pi_1 G(x,u(x))+\Delta\Pi_2 G(x,v(x))
\]
is continuous and agrees with the dry potential when \(h=0\). Thus \({\bf M}=(K-G_\Pi,P)\) is continuous. Writing \(\theta_i=\arctan p_i\), where \(p_i\) is graph slope, and \(\tau_i=(\cos\theta_i,\sin\theta_i)\), this vector is \(\sigma_0\tau_0\) almost everywhere on the dry set and \(\sigma_1\tau_1+\sigma_2\tau_2\) almost everywhere on the wet set.

Let \(S\) be the **essential support of the dry set** relative to the ray: a point belongs to \(S\) if every neighborhood in the ray meets \(\{h=0\}\) in positive measure. This is closed relative to the ray, and \(h=0\) on \(S\) by continuity. On each component \(J\) of its open complement, \(h>0\) almost everywhere (cover \(J\) by countably many intervals with zero dry measure). Call such a component a wet train. We first justify its ODE even when its null zero set is not discrete.

Within a train, a compactly supported nonnegative upward variation of \(v\), or downward variation of \(u\), leaves the configuration wet almost everywhere, so the split action can be differentiated irrespective of the shape of the null zero set. For the two graph momenta \(P_i=L_{i,p}\) this gives \(P_1'-L_{1,z}\ge0\) and \(P_2'-L_{2,z}\le0\) in distributions, with equality on \(h>0\). Thus \(P_i\) are locally BV, with possible upward jumps for \(P_1\) and downward jumps for \(P_2\) only at zeros of \(h\). At any such point the one-sided graph slopes exist by solving for the slope in \(P_i=\sigma_i\sin\theta_i\). If \(g=\theta_2-\theta_1\), a gap minimum gives \(g^-\le0\le g^+\), whereas the jump signs give \(g^+\le g^-\). Therefore both are zero, and the individual monotonicity signs force each slope to have no jump. This also gives continuous slopes: the one-sided limits of the BV momenta coincide, and their inverses agree with the actual derivatives of the Lipschitz graphs. On the entire closed zero set within \(J\), the common angle is \(\arcsin[P/(\sigma_1+\sigma_2)]\) at the common height, so its restriction to that set is Lipschitz. On every open wet component the analytic Euler–Lagrange equation gives a uniform Lipschitz bound on angle, independent of component size. Patching using the first and last zero between two comparison points gives \(C^{1,1}\) graphs locally in the train. Because the zero set in \(J\) has measure zero, each split equation holds almost everywhere throughout \(J\). The angle form of the ordinary differential equation is
\[
 \theta_i'=A_i(x,z_i,\theta_i)
 :=\frac{\sigma_{i,z}}{\sigma_i}
   -\frac{\sigma_{i,x}}{\sigma_i}\tan\theta_i
   +\frac{\Delta\Pi_i\rho}{\sigma_i\cos\theta_i},\qquad i=1,2.
\]
The analytic system \(z_i'=\tan\theta_i\), \(\theta_i'=A_i\) thus holds and makes the graphs analytic through these null dry sets. The angle derivatives are uniformly bounded while the slopes stay small, so a train also has well-defined one-sided endpoint angles.

At each interior endpoint of a train there are points on the dry set of positive measure arbitrarily near where the dry flux formula holds. By continuity, \(|{\bf M}|=\sigma_0\) at the endpoint, while by the wet trace it equals \(|\sigma_1\tau_1+\sigma_2\tau_2|\). Thus the exact unsigned opening angle at the point is
\[
 B(x,z)=2\arcsin\sqrt{\frac{\delta(x,z)(\sigma_0+\sigma_1+\sigma_2)(x,z)}
                                      {4\sigma_1(x,z)\sigma_2(x,z)}} .
\]
This is used only in a small neighborhood of the tie, where its argument lies in \([0,1)\). For a bounded train \((a,b)\) with interior endpoints, \(h\ge0\) and \(h(a)=h(b)=0\) fix the signs:
\[
 g(a)=B(a,u(a)),\qquad g(b)=-B(b,u(b)).
\]
The transmission law is exact even if \(B=0\), there is no open dry interval immediately adjacent, or the dry set has positive measure but empty interior. It requires no a priori isolated triple points.

If a train starts at zero, the limiting height and slope yield its initial data for the analytic split ODE at zero (the equations have bounded right sides and integrate to zero). Its gap is analytic through zero and is not identically zero because the train is wet almost everywhere. Hence its gap is strictly positive immediately to the right of zero, proving the desired conclusion. In the remaining case there are arbitrarily small \(r\in S\), since an interval \((0,r)\) disjoint from \(S\) would belong to a train beginning at zero. At any such dry cutoff all trains below it have both endpoints interior to the original ray. We use this restriction whenever taking suprema over all trains.

## 2. Dry baseline and uniform comparisons

Use the state \(U=(u,P)\), defined and Lipschitz across the entire ray, including fractal dry sets. The dry field for this state is
\[
 u'=\tan\theta_0,\qquad
 P'=\sigma_{0,z}(x,u)\sec\theta_0+\Delta\Pi_0\rho(x,u),\qquad
 \theta_0=\arcsin(P/\sigma_0(x,u)).
\]
Let \(U_*=(z_*,P_*)\) be its analytic solution at the origin with initial state \((0,0)\), and let \(\theta_*\) be its angle. Write
\[
 e=|U-U_*|,\qquad
 D(x)=\sqrt{\delta(x,z_*(x))},\qquad
 f(x)=A_1(x,z_*(x),\theta_*(x))-A_2(x,z_*(x),\theta_*(x)).
\]
The analytic nonnegative dry-baseline defect either vanishes identically, in which case \(D=0\) and set \(m=\infty\), or has even order \(2m\ge2\), in which case \(D\) is comparable to \(x^m\) for small \(x>0\). Similarly let \(n\) be the order of \(f\), or \(n=\infty\) if \(f=0\). Any term \(x^\infty\) below means zero. This order \(m\) is taken along the dry baseline, not on the straight tangent line or from the ambient homogeneous defect.

We use the elementary fact that the square root of a nonnegative \(C^2\) function is locally Lipschitz, with \(|\nabla\delta|\le C\sqrt{\delta}\) on a smaller compact neighborhood. To see this, use a Taylor upper bound in the direction opposite to its gradient with step proportional to \(|\nabla\delta|\), taking a uniform Hessian bound enlarged to keep the step inside the neighborhood. Nonnegativity gives \(|\nabla\delta|^2\le C\delta\); apply the resulting derivative estimate to \(\sqrt{\delta+\varepsilon}\) and let \(\varepsilon\downarrow0\). Therefore at the actual graph heights \(\sqrt{\delta}\le D+C(e+h)\), with the same type of bound for \(|\delta_z|\), and \(B(x,u(x))\le C(D(x)+e(x))\).

On wet trains, \(\theta_1\) is recovered analytically from
\[
 P=\sigma_1(x,u)\sin\theta_1+\sigma_2(x,u+h)\sin(\theta_1+g).
\]
The derivative in \(\theta_1\) is positive and uniformly bounded below near the limiting state, so one analytic local inverse applies throughout a sufficiently small ray. The wet state derivative differs from the dry field at the same state by \(O(h+|g|+D+e)\). Indeed its first component is \(\tan\theta_1\); its second is \(\sigma_{1,z}(x,u)\sec\theta_1+\sigma_{2,z}(x,v)\sec(\theta_1+g)+\Delta\Pi_1\rho(x,u)+\Delta\Pi_2\rho(x,v)\). At equal heights and angles the potentials telescope and the only non-common tension contributions are controlled by \(\delta,\delta_z\). The substitutions in height and angle are Lipschitz on the small-slope region. On dry points this state equation holds exactly almost everywhere by the vertical flux formula and agreement of heights and slopes almost everywhere on the dry set. Since \(h'=O(|g|)\) on trains and is zero almost everywhere on the dry set, with \(g=0\) assigned outside the trains for estimates, this proves
\[
 e(x)+h(x)\le C\int_0^x (e+h+|g|+D)\,ds.                               \tag{1}
\]

On trains let \(F=-g'=A_1(x,u,\theta_1)-A_2(x,v,\theta_1+g)\). The analytic inverse and dry comparison give \(F=f+O(e+h+|g|+D)\). Integrate \(g'\) from its own train's left endpoint \(a\), using \(|g(a)|\le C(D(a)+e(a))\) and (1) to bound \(e(a)\). Since \(a\le x\), this gives
\[
 |g(x)|\le C x^m+C\int_0^x(|f|+e+h+|g|+D)\,ds
\]
on a train and trivially elsewhere for the assigned value. All constants are uniform over trains. Gronwall and then (1) yield
\[
 |g|+e+h=O(x^m+x^{n+1}),\qquad e+h=O(x^{m+1}+x^{n+2}).              \tag{2}
\]

## 3. Exclusion of bounded trains

If \(m<\infty\) and \(n\ge m\), the force \(F=O(x^m)\) by (2). At a right endpoint \(b\), however, \(B(b,u(b))\ge c b^m\) for small \(b\), since \(\sqrt{\delta}\) is Lipschitz and \(e(b)=O(b^{m+1})\). This contradicts \(B(a,u(a))+B(b,u(b))=\int_a^b F\,dx=O(b^{m+1})\).

If \(m=n=\infty\), (1) and the homogeneous bound on \(g\) give zero by Gronwall. Assume now \(n<m\), including \(m=\infty\). By (2) \(F=f+O(x^{n+1})\), so its sign is fixed on all sufficiently small trains. A negative sign contradicts the displayed endpoint impulse. In the positive case \(F\) is comparable to \(x^n\), and the two kick bounds and (2) give, on each small train,
\[
 c(b^{n+1}-a^{n+1})\le \int_a^b F
 \le C b^{n+2}.
\]
Thus \(b-a\le C b^2\) and \(b\le2x\) throughout such a train after shrinking. Because \(g\) decreases, it is bounded in modulus by its larger endpoint magnitude. In particular
\[
 |g(x)|\le C\left(x^m+\sup_{0<s\le2x}e(s)\right).                    \tag{3}
\]
For \(m=\infty\), use a small dry cutoff \(r\in S\) so all these trains lie in \((0,r)\). The sharper endpoint form of (3) gives \(\sup|g|\le C\sup e\) on this interval. Equation (1) then implies \(\sup(e+h)\le Cr\sup(e+h)\), forcing zero for small \(r\). There is no accumulation.

For finite \(m>n\), if \(e+h=O(x^q)\), (3) yields \(g=O(x^{\min(m,q)})\) on a smaller fixed interval, and (1) improves \(e+h\) to \(O(x^{\min(m,q)+1})\). Starting at \(q=n+2\) from (2), finitely many steps give
\[
 e+h=O(x^{m+1}),\qquad g=O(x^m).
\]
At each step the old bound is used for \(s\le2x\); shrinking the interval by a factor two finitely many times preserves a positive interval, and all bounds remain uniform over trains.

It remains to compare the relative Young kick at the two endpoints without an error independent of train length. Write \(d=u-z_*\); the preceding estimate and the first state equation give \(d=O(x^{m+1})\), \(d'=O(x^m)\) almost everywhere. Taylor expansion along the baseline gives
\[
 \delta(x,u)=\delta(x,z_*)+\delta_z(x,z_*)d+O(d^2).
\]
The analytic coefficient \(\delta_z(x,z_*)\) is \(O(x^m)\) by the gradient bound, hence its derivative is \(O(x^{m-1})\). The remainder is \(d^2\) times a smooth function of \((x,d)\). Consequently the error relative to the dry-baseline defect is \(O(x^{2m+1})\), with derivative \(O(x^{2m})\) almost everywhere. Both the actual and baseline defects are positive for small \(x>0\). From the exact formula for \(B\) it follows that \((\log B(x,u(x)))'=m/x+O(1)\) almost everywhere; the additional multiplier \(B/\sqrt\delta\) is positive analytic in the tensions and \(\delta\) near the tie, and has bounded logarithmic derivative along the Lipschitz graph.

Likewise \(F'=f'+O(x^n)\) on every small train. For precision, evaluate the analytic expression for \(F\) in \((x,U,h,g)\) by the angle inverse above. The initial estimates (2) give \((U-U_*)'=O(x^{n+1})\), \(h'=O(x^{n+1})\), \(g'=O(x^n)\), with state errors bounded by these respective integrated orders. The chain rule and smoothness give the derivative comparison to the same split inverse on \((x,U_*,0,0)\) with error \(O(x^n)\). At this baseline the split-inverse angle differs from \(\theta_*\) by \(O(x^{2m})\) and its derivative by \(O(x^{2m-1})\), by analyticity and \(\sigma_1+\sigma_2=\sigma_0+\delta\). This proves the stated comparison to \(f'\), and hence \(F'/F=n/x+O(1)\).

On a train \(h'=k g\) exactly, with \(k=\int_0^1\sec^2(\theta_1+t g)\,dt>0\); bounded angle derivatives give a uniformly bounded logarithmic derivative of \(k\). The endpoint identity \(\int_a^b k g=0\) and \(g'=-F\) give for left and right magnitudes \(L=g(a)>0\), \(R=-g(b)>0\),
\[
 \frac RL=\frac{\int_{a<s<t<b} k(s)F(t)\,ds\,dt}
                {\int_{a<s<t<b} F(s)k(t)\,ds\,dt}
 \le (b/a)^n e^{C(b-a)}.
\]
This follows by comparing the two positive integrands pointwise using the two logarithmic derivative bounds. But the exact endpoint law and the logarithmic derivative of \(B\) give \(R/L\ge(b/a)^m e^{-C(b-a)}\). Since \(\log(b/a)\ge(b-a)/b\) and \(m>n\), these inequalities contradict each other for all sufficiently small \(b\), even if \(b-a\) is arbitrarily small relative to \(a\).

Thus there are no small interior bounded trains. If there is no train starting at zero, take a sufficiently small cutoff in \(S\); every train below it would be an excluded bounded train. The cutoff interval is then dry by continuity. This completes the proof. For comparison, if \(\delta(0,0)>0\) and the same ordered near-horizontal hypotheses hold, the endpoint flux equality is itself incompatible with both graph angles tending to zero, since the wet flux norm tends to \(\sigma_1(0,0)+\sigma_2(0,0)>\sigma_0(0,0)\). Thus no small bounded trains are then possible either.

## Sources and scope

- [3518] [Planar shortest-walk wetting stacks](https://github.com/blakestone-x/math/blob/7758342348d0a3f41e94fc7436f5f908a65b6529/Square-Partitions/planar-shortest-walk-wetting-stacks-3518/theorem.md), the source of ordered graph hypotheses at its qualifying reduced contacts. No new structure theorem at arbitrary singular centers is assumed.
- [3534] [Analytic three-phase wetting: identically tied case](https://github.com/blakestone-x/math/blob/db6013c94beeb66780affd681dbf9fb3a5f69a17/Square-Partitions/analytic-identically-tied-three-phase-3534/theorem.md), the exact-identity case. The present proof adds the horizontal flux, essential-dry endpoints, and exact angular transmission.
- M. Novack, [Regularity for minimizers of a planar partitioning problem with cusps](https://link.springer.com/article/10.1007/s00526-024-02917-z), Calc. Var. PDE 64 (2025), Article 68, concerns a constant-coefficient cusp model. See also the variational triple-junction balance conditions in J. W. Barrett, H. Garcke and R. Nürnberg, [*Parametric approximation of surface clusters driven by isotropic and anisotropic surface energies*](https://ems.press/content/serial-article-files/36433?nt=1), Interfaces Free Bound. 12 (2010), 187–234. These are background, not substitutes for the above transmission proof. A targeted search found no matching variable-analytic-tension theorem, without establishing historical priority.
