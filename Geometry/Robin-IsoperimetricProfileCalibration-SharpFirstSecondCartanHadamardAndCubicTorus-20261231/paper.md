# Robin \(p\)-eigenvalues from an isoperimetric profile: calibration, sharp first and second comparisons, and rigidity

## 1. Scope and primary inputs

Let \(M\) be a smooth Riemannian \(n\)-manifold, \(n\ge2\), and \(\Omega\Subset M\) a nonempty bounded Lipschitz open set (allowed to have several components). Write \(P(E)\) for ambient De Giorgi perimeter and \(|E|\) for volume. Fix \(1<p<\infty\) and \(\beta>0\). The Robin energy is
\[
 {\cal E}(u)=\int_\Omega|\nabla u|^p+\beta\int_{\partial\Omega}|Tu|^p,
 \qquad \lambda_1(\Omega)=\inf_{u\in W^{1,p}(\Omega),u\ne0}
                 \frac{{\cal E}(u)}{\int_\Omega |u|^p}.
\]
Here \(T\) is the Sobolev trace, the boundary measure is the induced area, and \(\lambda_2\) is the second Krasnosel'skii-genus min-max eigenvalue on the \(L^p\)-unit sphere, counting multiplicity in the linear case.

We give a general isoperimetric-profile calibration for every Sobolev test, including tests with plateaus and with a zero extension on internal nodal sets. It yields exact first and second Robin inequalities for every Cartan–Hadamard manifold with sectional curvature at most \(\kappa\le0\), using the recent generalized Cartan–Hadamard comparison as an input. For the unit cubic flat three-torus it yields a computable one-dimensional lower bound at all volumes, exact ball and two-ball optima through the first isoperimetric transition and twice that volume respectively. Beyond the first transition the one-dimensional first-eigenvalue bound cannot be attained by a Lipschitz domain.

The deep geometric inputs are:

- OpenAI, *Generalized Cartan–Hadamard isoperimetry and Euclidean equality rigidity*, 23 September 2026, Theorems 1.1–1.2, collection family 337, https://github.com/openai/math/blob/main/preprints/Generalized-Cartan-Hadamard-isoperimetry-and-Euclidean-equality-rigidity-September-23-2026/paper.pdf ; and Marcos Agnoletto, Márcio Fabiano Da Silva, Stefano Nardulli, Reinaldo Resende, *The generalized Cartan-Hadamard conjecture*, arXiv:2610.37817v1, https://arxiv.org/html/2610.37817v1, Theorem 1.1. The latter explicitly credits OpenAI's generalized comparison and supplies equality rigidity for all \(\kappa\le0\): every finite positive-volume equality region is a model geodesic ball up to its measure-theoretic representative. We use the inequality and this stronger rigidity, without re-proving either.
- OpenAI, *The Isoperimetric Conjecture for the Cubic Flat Three-Torus*, 24 September 2026, Theorem 1.1, collection family 354, https://github.com/openai/math/blob/main/preprints/The-Isoperimetric-Conjecture-for-the-Cubic-Flat-Three-Torus-September-24-2026/article.pdf and scope of the published formalization https://github.com/openai/math/blob/main/lean/docs/354.md . Its exact profile and equality classification are stated in Section 6 below.

The applications are consequences conditional on these geometric inputs. No independent proof or kernel replay of either geometric theorem is claimed. Classical Robin antecedents include Bossel and Daners (Euclidean \(p=2\)), Bucur–Daners and Dai–Fu (Euclidean \(p\)), Chen–Cheng–Li, J. Differential Equations 336 (2022), 374–386, DOI 10.1016/j.jde.2022.07.022 (positive Robin \(p=2\) in hyperbolic space and a Ricci-lower-bound sphere comparison), and Kennedy, arXiv:0910.3966, Theorem 2.1 (Euclidean second Robin \(p\)-eigenvalue minimized by two equal balls; his proof addresses possibly irregular nodal domains). No first Euclidean Robin or general nodal minimization claim is made.

## 2. Calibration without atomless level distributions

Let \(J:(0,V]\to(0,\infty)\) be continuous, \(J(0)=0\) continuously, and suppose \(P(E)\ge J(|E|)\) for all finite-perimeter \(E\subset M\) of positive volume at most \(V\). Let \(\Phi:[0,V]\to[0,\beta]\) be continuous and positive on \((0,V]\), with \(J\Phi\) absolutely continuous and
\[
 (J(s)\Phi(s))'=\Lambda+(p-1)\Phi(s)^{p'},\quad
 p'=\frac{p}{p-1},\qquad (J\Phi)(0)=0. \tag{1}
\]
The profile only needs this one-dimensional calibration; we do not assume the existence of nested isoperimetric sets in \(M\).

For every nonnegative \(u\in W^{1,p}(\Omega)\) of positive support volume \(V=|\{u>0\}|\), writing \(U_t=\{x\in\Omega:u(x)>t\}\), \(m(t)=|U_t|\), we prove the stronger estimate
\[
 {\cal E}(u)-\Lambda\int_\Omega u^p
 \ge \int_0^\infty p t^{p-1}\Phi(m(t))[P(U_t)-J(m(t))]\,dt \ge0. \tag{2}
\]
The integrand is taken as zero when \(m(t)=0\). Thus no regularity of the positive support is initially needed.

Since volume is nonatomic, a measurable rank \(s:\{u>0\}\to[0,V]\) can be chosen such that it pushes volume forward to Lebesgue measure on \([0,V]\) and
\[
 s(x)\in[m(u(x)),|\{u\ge u(x)\}|],\qquad
 U_t=\{s<m(t)\}\quad\text{modulo null sets}. \tag{3}
\]
To construct it, assign \(s(x)=m(u(x))\) except on the at most countably many positive-mass positive levels \(A_c=\{u=c\}\). On each such level use a measurable map onto \([0,|A_c|]\) with uniform pushforward (construct recursively by halving measurable sets of equal measure), and add \(m(c)\). For any \(r\in(0,V)\), the decreasing quantile of the positive-value distribution identifies the level \(c\) with \(m(c)\le r\le|\{u\ge c\}|\), using generalized inverses and the one-sided limits of \(m\). The points with value greater than \(c\) contribute \(m(c)\), and the tie interval contributes \(r-m(c)\) (zero if no atom). It follows that \(|\{s<r\}|=r\). Monotonicity in value then gives the second statement in (3), since \(U_t\) lies in \(\{s\le m(t)\}\) and both sets have volume \(m(t)\); the rank endpoint has zero volume. This remains valid for gaps in the distribution.

Young's scalar inequality, applied with \(a=|\nabla u|\), \(b=u^{p-1}\Phi(s(x))\) and \(b=0\) outside positive support, gives
\[
 \int_\Omega|\nabla u|^p
 \ge p\int_\Omega u^{p-1}\Phi(s)|\nabla u|
      -(p-1)\int_\Omega u^p\Phi(s)^{p'}.
\]
On each positive-mass level, the weak gradient vanishes almost everywhere by Sobolev locality; hence in the gradient term we may replace \(\Phi(s(x))\) by \(\Phi(m(u(x)))\). Coarea in \(\Omega\) gives the gradient integral as
\[
 \int_0^\infty pt^{p-1}\Phi(m(t))P(U_t;\Omega)\,dt.
\]
By layer cake and (3), the last term equals
\[
 (p-1)\int_0^\infty pt^{p-1}\int_0^{m(t)}\Phi(r)^{p'}\,dr\,dt.
\]
All quantities are finite by boundedness of \(\Phi\), Hölder, and \(u\in W^{1,p}\); Tonelli applies to nonnegative terms.

Extension by zero of \(u\) to \(M\) is BV, since \(\Omega\) is relatively compact Lipschitz and \(u\in W^{1,1}\). For almost every \(t>0\), \(U_t\) has finite ambient perimeter, its trace on \(\partial\Omega\) is the indicator of \(\{Tu>t\}\), and the zero-extension BV formula gives
\[
 P(U_t)=P(U_t;\Omega)+\mathcal H^{n-1}(\partial\Omega\cap\{Tu>t\}).
\]
Here the trace fact also follows from the defining approximate trace limit and layer cake (for almost every threshold the trace threshold is not equal to that threshold); zero-extension BV variation separates the interior and boundary parts. Thus the boundary term in \(\mathcal E(u)\), written by layer cake, supplies at least \(\int pt^{p-1}\Phi(m(t))P(U_t;\partial\Omega)\,dt\), because \(\Phi\le\beta\). Combining the three terms and using (1) proves (2) exactly.

Equality in \({\cal E}(u)\ge\Lambda\int u^p\) implies all nonnegative losses vanish. In particular, for almost every positive \(t\) with \(m(t)>0\),
\[
 P(U_t)=J(m(t)), \tag{4}
\]
and Young equality gives
\[
 |\nabla u|^{p-1}=u^{p-1}\Phi(s(x))\quad\text{a.e. on }\{u>0\}. \tag{5}
\]
Thus \(|\nabla u|\le \beta^{1/(p-1)}u\) also outside positive support by locality. For \(\epsilon>0\), \(\log(u+\epsilon)\in W^{1,p}_{\mathrm{loc}}(\Omega)\) and its gradient is bounded by \(\beta^{1/(p-1)}\). In coordinate balls, this implies a Lipschitz representative with a uniform local Lipschitz constant (bounded gradient and a locally integrable function). Passing between Lebesgue points along a chain of balls and letting \(\epsilon\downarrow0\) shows that on each connected component \(u\) is either zero almost everywhere or positive almost everywhere. Consequently a sign-changing function on a connected set cannot have both its positive and negative parts attain their support-volume calibrations.

Furthermore the positive-value distribution of an equality test has no atom: on a positive-mass positive level the gradient vanishes, while (5) and \(\Phi(s)>0\) for almost every \(s\in(0,V]\) forbid that. If \(U=\{u>0\}\), choose \(t_j\downarrow0\) from the full-measure set in (4); \(U_{t_j}\to U\) in volume. Lower semicontinuity and continuity of \(J\) at \(V\) imply \(P(U)\le J(V)\). The assumed profile comparison gives the opposite, so \(U\) itself is an equality region.

## 3. Model-ball calibration and strict radius monotonicity

Let \(M^n_\kappa\) be the simply connected constant-curvature model, \(\kappa\le0\). For the ball of radius \(R>0\), write \(A(r)\) for its sphere area and \(V(r)=\int_0^r A(t)\,dt\). These satisfy
\(A(r)=n\omega_n \operatorname{sn}_\kappa(r)^{n-1}\), with \(\operatorname{sn}_0(r)=r\), \(\operatorname{sn}_\kappa(r)=\sinh(\sqrt{-\kappa}\,r)/\sqrt{-\kappa}\) for \(\kappa<0\). Its profile is \(J(s)=A(V^{-1}(s))\), since geodesic balls minimize perimeter. Let \(\Lambda_R\) be the first Robin \(p\)-eigenvalue of that model ball and \(v(r)>0\) its radial first eigenfunction.

We recall why this profile exists: the nonnegative first minimizer exists by compact Sobolev and trace embeddings on the smooth bounded ball; the energy is positive on the unit sphere. Interior regularity and the strong minimum principle give positivity inside. First eigenfunction simplicity follows from the usual hidden-convexity argument described in Section 4, and rotation invariance gives radiality. Radial weak equation and boundary condition are
\[
 -(A|v'|^{p-2}v')'=\Lambda_R A v^{p-1},
 \quad -|v'(R)|^{p-2}v'(R)=\beta v(R)^{p-1}.
\]
The flux vanishes at zero by regularity (radial derivative zero), so \(v'(r)<0\) for \(r>0\) by integrating the equation. The boundary value is positive: if \(v(R)=0\), the boundary condition would make the outward flux zero, contradicting its negative integral. Interior positivity, compactness and radial continuity therefore give \(v>0\) on \([0,R]\). The equation gives smooth radial derivative away from zero because \(v'<0\), even if the original regularity at the center is only \(C^1\).

Define \(\phi(r)=(-v'(r)/v(r))^{p-1}\), \(\phi(0)=0\). Then
\[
 \phi'+(A'/A)\phi=\Lambda_R+(p-1)\phi^{p'},\qquad
 \phi(R)=\beta. \tag{6}
\]
Near zero, integration of the flux, continuity and \(v(0)>0\) show \(\phi(r)=\Lambda_R r/n+o(r)\); equation (6) and \(A'/A=(n-1)/r+O(r)\) give \(\phi'(r)\to\Lambda_R/n>0\). Since \((A'/A)'<0\) for all \(r>0\), at any zero of \(\phi'\) we have \(\phi''=-(A'/A)'\phi>0\). A first point where a positive derivative becomes zero cannot have positive derivative of that derivative there. Therefore \(\phi'>0\) throughout the ball, and \(0<\phi(r)\le\beta\).

Set \(\Phi(s)=\phi(V^{-1}(s))\); division by \(A\) in the derivative of \(A\phi\) proves (1) with \(\Lambda=\Lambda_R\). The endpoint at zero gives \(J\Phi=0\), and the continuous right hand side in (1) yields absolute continuity on the closed volume interval. This model calibration applies on every ambient manifold with perimeter profile at least \(J\) up to the support volume.

The function \(\ell(s)=\Lambda_{V^{-1}(s)}\) strictly decreases in \(s>0\). For a useful proof in volume coordinates, \(Y=J\Phi\) solves
\[
 Y'=\Lambda+(p-1)(Y/J)^{p'},\qquad Y(s)=\Lambda s+o(s)\quad(s\downarrow0).
\]
Two solutions at unequal \(\Lambda\) are strictly ordered by their parameter on their common interval, by the expansion and a first-crossing comparison; the difference of derivatives at a crossing has the sign of the parameter difference. At equal parameter they coincide: near zero \(J(s)\asymp s^{(n-1)/n}\), both \(Y=O(s)\), and the mean value theorem bounds the Lipschitz coefficient in \(Y\) by \(C s^{p'/n-1}\), which is integrable. Gronwall and then ordinary ODE uniqueness give coincidence. If a larger model volume \(s_2>s_1\) had \(\ell(s_2)\ge\ell(s_1)\), comparison would give \(\Phi_2(s_1)\ge\Phi_1(s_1)=\beta\), contradicting the strict increase of \(\Phi_2\) and \(\Phi_2(s_2)=\beta\). This proves strict decrease without any ambient-domain monotonicity claim for Robin eigenvalues.

## 4. Sharp first and second comparisons: a general local-profile theorem

Suppose the preceding model perimeter lower bound holds for volumes up to \(S_0\), possibly \(S_0=\infty\). Then for \(0<|\Omega|\le S_0\),
\[
 \lambda_1(\Omega)\ge\ell(|\Omega|). \tag{7}
\]
Indeed apply (2) with the calibrated model ball of the support volume of \(|u|\), which is no larger than \(|\Omega|\), and use strict monotonicity. Equality requires that the positive support have full volume and that \(\Omega\) be an ambient isoperimetric equality region (by Section 2). The bound is attained for actual embedded isometric model balls, where the model eigenfunction gives equality.

For the next eigenvalue, use the same argument only on positive supports of size at most \(S_0\). For \(V=|\Omega|\le 2S_0\),
\[
 \lambda_2(\Omega)\ge\ell(V/2). \tag{8}
\]
This holds directly for the genus min-max even before discussing nodal regularity: put \(c=\ell(V/2)\). On the \(L^p\)-unit sphere, define the continuous odd functional
\[
 F(u)={\cal E}(u_+)-c\|u_+\|_p^p
          -{\cal E}(u_-)+c\|u_-\|_p^p.
\]
Positive and negative part maps are continuous on \(W^{1,p}\); energy and trace split exactly, by locality. Any compact symmetric genus-at-least-two set contains a zero of \(F\), since otherwise \(F\) is an odd map to \(\mathbb R\setminus\{0\}\). If all its energies were strictly less than \(c\), such a zero would force both signed-part energy differences strictly negative, hence both parts nonzero. At least one part has support volume at most \(V/2\le S_0\); its calibration and strict volume monotonicity give quotient at least \(c\), contradiction. This proves (8), regardless of connectedness.

For equality analysis we record the standard variational details. On each connected Lipschitz component, the first minimizer exists by compact embedding into \(L^p\) both in the interior and on the boundary. The relevant trace compactness is the usual Lipschitz-chart trace theorem and compact embedding of \(W^{1-1/p,p}\) on the compact boundary. The energy is bounded below by a positive multiple of the \(L^p\) norm to the \(p\)-power, since a normalized sequence with energy tending to zero would converge to a constant on the component with zero trace. Replacing \(u\) by \(|u|\) preserves the quotient. A nonnegative eigenfunction is strictly positive in the interior by the strong minimum principle for the \(p\)-Laplacian, since \(-\Delta_p u=\lambda u^{p-1}\ge0\). The usual local regularity and minimum principle hold in smooth Riemannian coordinates. If an eigenfunction of the first eigenvalue changed sign, its nonzero positive and negative parts would both be minimizers and hence positive everywhere, contradiction. Two positive normalized minimizers \(u,v\) are equal: \(((u^p+v^p)/2)^{1/p}\) has the same norm and boundary energy, and its gradient energy is at most the average by convexity, with equality forcing \(\nabla\log u=\nabla\log v\) locally. Connectedness and normalization give equality. Thus the first eigenspace on a connected component consists of a single antipodal pair on the normalized sphere.

Any nonnegative higher eigenfunction would be positive in the interior and cannot have a different eigenvalue. For detail, for such \(u\) and a bounded truncation \(v_M\) of a nonnegative first minimizer \(v\), use the test \(v_M^p/(u+\epsilon)^{p-1}\). It lies in \(W^{1,p}\) by boundedness of \(v_M\), \(\epsilon>0\), and the Sobolev chain rule. The Picone inequality
\[
 |\nabla u|^{p-2}\nabla u\cdot \nabla(v_M^p/(u+\epsilon)^{p-1})
 \le |\nabla v_M|^p
\]
is just Young's inequality after differentiating; the Robin boundary contribution is at most \(\beta\int(Tv_M)^p\). Letting \(\epsilon\downarrow0\) by positivity almost everywhere in the interior, then \(M\to\infty\), proves \(\lambda\|v\|_p^p\le{\cal E}(v)\), hence \(\lambda\le\lambda_1\).

For completeness, the constrained functional satisfies Palais–Smale on the \(L^p\)-unit sphere: bounded energy gives a bounded \(W^{1,p}\) sequence and subsequential strong interior and trace \(L^p\) convergence. The multiplier is bounded by testing against the sequence itself. Testing the constrained derivative against the difference to its weak limit and using strict uniform monotonicity of the \(p\)-gradient map gives strong \(W^{1,p}\) convergence (for \(1<p<2\) use its usual weighted monotonicity followed by Hölder). The standard even-functional genus minimax theorem therefore supplies an eigenfunction at \(\lambda_2\). Also \(\lambda_2>\lambda_1\) on a connected component: any sequence of normalized functions with energy tending to \(\lambda_1\) converges subsequentially strongly to one of the two first minimizers by compactness and equality of the energy norms. Hence a sufficiently small sublevel lies in disjoint neighborhoods of that pair and admits a continuous odd map to \(\{\pm1\}\). It has genus one. Thus on a connected component every second-eigenvalue eigenfunction changes sign.

If equality held in (8) on a connected \(\Omega\), take such a sign-changing second eigenfunction. Testing its equation with \(u_+\) and \(-u_-\) gives the same quotient \(c\) for either part. Neither support volume can be less than \(V/2\), by the strict volume comparison, which applies to every smaller support. Hence both volumes equal \(V/2\) and both tests attain their calibration. This contradicts (5) and its connectedness consequence. Therefore (8) is strict on connected Lipschitz sets.

On a general bounded Lipschitz open set there are finitely many components and their closures are mutually disjoint: a small boundary Lipschitz epigraph chart has a connected inward cylinder, and interior balls each lie in one component. A finite cover of the compact closure by such neighborhoods (shrinking the chart regions as needed) accounts for every component and rules out accumulating or touching components. The Sobolev space and energy split as the finite direct sum. Order the first component eigenvalues \(a_1\le a_2\le\cdots\), choose a component \(\Omega_1\) attaining \(a_1\), and put \(b_1=\lambda_2(\Omega_1)\). The global \(\lambda_2=\min(a_2,b_1)\), interpreting missing \(a_2\) as infinity. Upper bounds follow by the two-component first-eigenfunction circle, or by admissible genus sets embedded from component 1. For the lower bound take a normalized global symmetric compact genus-at-least-two set with max energy strictly below \(\min(a_2,b_1)\). Every vector has nonzero restriction to \(\Omega_1\), since all other components have quotients at least \(a_2\). Their energy contribution also implies that its normalized restriction has quotient at most the global bound (subtract the other components' energies from the total and compare the \(L^p\) masses). Normalized restriction is a continuous odd map to a compact admissible genus-at-least-two set on component 1, contradicting \(b_1\). This proves the decomposition, including ties.

If equality holds globally at \(c=\ell(V/2)\), no component second eigenvalue can be \(c\): its volume is at most \(V\), and the connected strict result and strict volume monotonicity give a larger value. Thus \(a_2=c\). Each of the two lowest-first-eigenvalue components has volume at least \(V/2\); if its volume were smaller, (7) would apply and give quotient larger than \(c\). Both have volume exactly \(V/2\); no other components remain. They each attain (7) and hence are perimeter equality regions. Conversely two disjoint model balls of volume \(V/2\) attain equality by their disjoint first minimizers. The argument remains valid even when the original profile lower bound is only known up to \(V/2\).

## 5. Cartan–Hadamard application

By the generalized Cartan–Hadamard comparison stated in Section 1, the model profile is a global ambient lower bound, and by Agnoletto–Da Silva–Nardulli–Resende Theorem 1.1 every equality region is an isometric model ball. Thus for every relatively compact nonempty Lipschitz open \(\Omega\) in a smooth Cartan–Hadamard \(M^n\) with \(\operatorname{Sec}\le\kappa\le0\), every \(1<p<\infty,\beta>0\), writing \(B_s^\kappa\) for the equal-volume model ball,
\[
 \lambda_{1,p,\beta}(\Omega)\ge\lambda_{1,p,\beta}(B^\kappa_{|\Omega|}),\qquad
 \lambda_{2,p,\beta}(\Omega)\ge\lambda_{1,p,\beta}(B^\kappa_{|\Omega|/2}).
\]
Equality in the first is precisely an open region isometric to the model ball; equality in the second is precisely two disjoint such regions each of half volume. The isoperimetric input speaks of a measure-theoretic representative; on a Lipschitz open set equality up to null sets with a regular open model ball representative implies equality of open regions, because both have positive exterior volume density at boundary points and positive interior volume in the interior. Representation changes at the boundary do not change the variational problem. The constants are sharp in the model manifold itself, by balls and disjoint pairs. No assertion is made that an arbitrary negatively curved manifold realizing no model balls actually attains them.

## 6. Cubic three-torus: exact first and second small-volume ranges, and a full profile comparison

From family 354 the unit flat torus \(\mathbb R^3/\mathbb Z^3\) has profile
\[
 J(s)=\min\{(36\pi)^{1/3}v^{2/3},\,2\sqrt{\pi v},\,2\},\qquad v=\min(s,1-s),\quad 0<s<1.
\]
For \(0<s<V_0=4\pi/81\) its only isoperimetric regions are embedded Euclidean balls; for \(V_0<s<1/\pi\) only circular tubes around coordinate shortest geodesics; at \(V_0\) both families occur, with radii \(1/3\) and \(2/9\) respectively. The subsequent slabs and complements need not be used for the sharp small-volume claims.

In particular Sections 2–4 give
\[
 \min_{|\Omega|=V}\lambda_1(\Omega)=\lambda_1(B^{\mathbb R^3}_V)\quad(0<V\le V_0),
 \qquad
 \min_{|\Omega|=V}\lambda_2(\Omega)=\lambda_1(B^{\mathbb R^3}_{V/2})\quad(0<V\le2V_0).
\]
For the second attainability, place two balls at torus points differing by \((1/2,1/2,1/2)\): their center distance is \(\sqrt3/2>2/3\), larger than the sum of their radii throughout the range. The first equality region at \(V=V_0\) must be a ball, not a competing tube. Indeed for an equality test of full support volume, the positive-value distribution has no atom (Section 2). Its decreasing volume function \(m(t)\) is continuous for \(t>0\) and runs from \(V\) to zero, possibly with an initial constant part. Choose levels with \(m(t_j)<V_0\) tending to \(V_0\) from below and satisfying (4). Those sets are balls; by compactness of centers and convergence of radii, their volume limit is a ball of volume \(V_0\), and is the whole support modulo a null set. Thus the original set is a ball. The same argument for each component at \(V/2=V_0\) shows the second optimizers are exactly disjoint pairs of equal balls, also at the endpoint. The standard open-representative argument applies since these shapes and the domains have Lipschitz boundaries.

There is also a usable all-volume first comparison with this exact profile \(J\), without pretending it is attained when the isoperimetric shape changes. For \(0<V<1\) define the profile eigenvalue
\[
 \Lambda_J(V)=\inf_{w\ne0}
 \frac{\displaystyle\int_0^V J(s)^p|w'(s)|^p\,ds+
             \beta J(V)|w(V)|^p}{\displaystyle\int_0^V |w(s)|^p\,ds}. \tag{9}
\]
The admissible functions are locally absolutely continuous on \((0,V]\) with finite displayed integrals; equivalently they correspond to radial \(W^{1,p}\) functions on the Euclidean ball of volume \(V\) by the Euclidean volume coordinate \(s=4\pi r^3/3\). To verify this equivalence and compactness, put \(J_0(s)=(36\pi)^{1/3}s^{2/3}\). The ratio \(J/J_0\) is positive, bounded above and below on \((0,V]\) and equals one near zero. Substitution \(s=4\pi r^3/3\) converts the gradient integral precisely to \(\int |w_r'|^p (J/J_0)^p\,d\operatorname{vol}\), and the trace to the radial boundary trace. The radial Sobolev equivalence holds across the origin since the weighted radial gradient is \(L^p\): integration by parts on annuli has vanishing inner boundary flux for a sequence of radii, which follows from radial \(L^p\) and gradient integrability (equivalently the standard radial Sobolev characterization). To detail this without a pointwise boundary growth assumption, truncate radial functions at \(\pm N\), for which inner boundary area times \(N\) tends to zero; the truncated gradient equals the original only where \(|w|<N\). Each bounded truncation belongs to \(W^{1,p}\) by integration by parts, and truncations converge in both weighted \(L^p\) and gradient \(L^p\) by dominated convergence. This proves the asserted characterization.

Compactness and lower semicontinuity therefore give a nonnegative minimizer and positive eigenvalue for (9). Its one-dimensional flux satisfies
\[
 -(J^p |w'|^{p-2}w')'=\Lambda_J(V)w^{p-1},
 \quad -J(V)^p|w'(V)|^{p-2}w'(V)=\beta J(V)w(V)^{p-1}.
\]
Near zero this is the radial Euclidean equation. The radial weak equation extends to arbitrary tests near the center by averaging them over rotations; standard interior regularity and the strong minimum principle apply there. In particular the minimizer is nonzero and positive near the origin: if it vanished identically on a neighborhood, the integrated flux, nonpositivity of the derivative once it becomes positive, and continuity would prevent any subsequent positive value. The flux is zero at \(s=0\); its integrated formula then makes \(w\) strictly decreasing while \(w>0\). Nonnegativity forbids reaching zero in the interior with strictly negative flux, and the boundary condition forbids reaching zero at \(V\). This proves positivity all along. Define \(\Phi(s)=(-J(s)w'(s)/w(s))^{p-1}\), obtaining
\[
 (J\Phi)'=\Lambda_J(V)+(p-1)\Phi^{p'},\quad \Phi(V)=\beta,
 \quad \Phi(s)\sim\Lambda_J(V)s/J(s)\quad (s\downarrow0).
\]
The actual \(J\) is continuous and piecewise smooth concave on \((0,1)\): each ball/tube branch has strictly negative second derivative, complementary branches preserve concavity, the slab branch is constant, and at transitions slopes jump downward (the minimum of concave branches is concave). On every smooth nonconstant branch, at a zero of \(\Phi'\), differentiating
\(\Phi'=[\Lambda+(p-1)\Phi^{p'}-J'\Phi]/J\)
gives \(\Phi''=-J''\Phi/J>0\). Initially \(\Phi'>0\) by the Euclidean center calculation. On a constant branch \(J'=0\) gives immediate positivity; at junctions the right derivative is at least the left since the slope of \(J\) drops and \(\Phi\) is continuous. Thus \(\Phi\) is strictly increasing to \(\beta\) and gives the calibration (1). Exactly the volume-coordinate comparison in Section 3 proves \(\Lambda_J(V)\) strictly decreases in \(V\), since the common \(J\) has the same Euclidean center behavior and the same ODE for \(Y=J\Phi\).

Applying (2) to any positive support volume \(S\le V\), and then monotonicity, gives \(\lambda_1(\Omega)\ge\Lambda_J(V)\). When \(V\le V_0\), (9) is exactly the radial Euclidean ball quotient; this agrees with the sharp bound above. For \(V>V_0\), equality cannot hold on any bounded Lipschitz \(\Omega\). Otherwise its equality first eigenfunction must have support volume \(V\), has no positive plateaus, and satisfies the exact isoperimetric equality at almost every level. The continuous distribution \(m(t)\) attains values arbitrarily close to \(V_0\) both below and above. Choose sequences of equality levels with \(m(t_j^-)<V_0<m(t_j^+)<1/\pi\) tending to \(V_0\). Their sets are respectively balls and coordinate tubes, by the primary classification. They are nested with symmetric difference equal to the difference of volumes, tending to zero. By compactness of their center parameters (and the finite coordinate directions for tubes), subsequential volume limits are a ball and a tube both of volume \(V_0\), and must agree modulo null sets. This is impossible: the two regular open shapes would then agree as open sets, whereas the tube contains an entire noncontractible coordinate circle of length one and an embedded ball of radius \(1/3<1/2\) cannot contain such a loop. The profile bound is therefore strict, not a solved all-volume Robin optimization theorem. This obstruction follows from the equality mechanism, not just from the existence of different individual competitors.

## References and remaining scope

- D. Bucur, D. Daners, *An alternative approach to the Faber-Krahn inequality for Robin problems*, Calc. Var. Partial Differential Equations (2009), DOI 10.1007/s00526-009-0252-3, https://www.maths.usyd.edu.au/u/daners/publ/abstracts/fkineq/isoper.pdf . The Euclidean positive Robin \(p\)-inequality and test-function approach are antecedents.
- J. B. Kennedy, *On the isoperimetric problem for the higher eigenvalues of the Robin and Wentzell Laplacians*, Z. Angew. Math. Phys. 61 (2010), 781–792, DOI 10.1007/s00033-009-0052-9, arXiv:0910.3966, Theorem 2.1. The Euclidean all-\(p\) second-eigenvalue bound and unique two-ball optimum are already established.
- Chen–Cheng–Li, *Faber-Krahn inequalities for the Robin Laplacian on bounded domain in Riemannian manifolds*, J. Differential Equations 336 (2022), 374–386, DOI 10.1016/j.jde.2022.07.022, https://www.sciencedirect.com/science/article/abs/pii/S0022039622004338 . The \(p=2\) constant hyperbolic-space and Ricci comparison are credited.
- OpenAI family 337 and Agnoletto–Da Silva–Nardulli–Resende arXiv:2610.37817v1, Theorem 1.1, exact geometric inputs as specified in Section 1.
- OpenAI family 354, exact cubic torus profile/classification input as specified in Section 1.

The new scope emphasized is the direct rank calibration with arbitrary Sobolev positive supports, profile deficit and equality obstruction, the generalized Cartan–Hadamard first/second comparison as a consequence of recent geometric theorems, and the torus applications. No first claim for classic Robin comparison in Euclidean or constant hyperbolic space, nor all-volume torus optimal shape, is intended.
