# Simultaneous inverse fences at finitely many shares, with independent pressures

December 18, 2026. Independently cold audited. This extends the single-share inverse construction 3798 in a different direction. No external review or priority claim.

## Precise scope

Fix finitely many distinct smaller areas \(a_s\in(0,\pi/2)\). In the unit disk let \(2x_s\in(0,\pi)\) be the endpoint normal separation of the orthogonal area-\(a_s\) minimizing cap; write \(k_s=\cot x_s\) for its pressure. At each area prescribe a nonempty finite set of midpoint directions \(\beta_i\), with \(s(i)\) its prescribed area. For each mark choose integers \(r_i\ge1\), coefficients \(b_i>0\), and pressure offsets \(p_i\in\mathbb R\), and prescribed midpoint pressure slopes \(w_i\in\mathbb R\), all fixed. Put \(\gamma_i^\pm=\beta_i\pm x_{s(i)}\) modulo \(2\pi\). Impose the following separation conditions:

1. All the angles \(\gamma_i^\pm\) are pairwise distinct.
2. For each \(s\) the only ordered pairs of angles in \(\{\gamma_i^\pm\}\) whose difference (second minus first) is \(2x_s\pmod{2\pi}\) are the intended pairs \((\gamma_i^-,\gamma_i^+)\) at shares \(s(i)=s\).

For fixed areas and numbers of marks these conditions define an open dense set of configurations: pairs from distinct marks yield finitely many proper affine equalities of their angles modulo \(2\pi\); pairs from one mark cannot accidentally yield another separation since \(x_s\) strictly increases with \(a_s\), and \(0<2x_s<\pi\).

**Theorem.** For all sufficiently small \(\epsilon>0\), some analytic strictly convex body of area \(\pi\), tending smoothly to the disk as \(\epsilon\downarrow0\), simultaneously has exactly the prescribed shortest-fence midpoint directions at each \(a_s\). The reduced length near mark \(i\), with the endpoint separation minimized out at fixed midpoint and area as in 3798, has leading increment \(\epsilon b_i\tau^{2r_i}\), and the fence at \(\beta_i\) has pressure exactly \(k_{s(i)}+\epsilon p_i\). Its reduced pressure derivative in the midpoint coordinate at fixed area equals exactly \(\epsilon w_i\). The endpoint separation itself is not prescribed. There is no conclusion at unlisted areas or accidental endpoint-pair configurations. No Gutkin resonance theorem is needed because only finitely many jets must be controlled and the global landscape is constructed by separated bumps.

## Linearized maps and independent finite control

Use the disk chart, uniform transverse strict minimum, global confinement, and first variation in [3798](https://github.com/blakestone-x/math/blob/951f2265d781bffeef6e7d374d7f22fb0cd07b21/Square-Partitions/prescribed-shortest-fence-directions-3798/theorem.md), for each of the finitely many shares. All these statements hold in an open area neighborhood of each target. For mean-zero support velocity \(f\), that first variation is
\[
 T_xf(\beta)=f(\beta+x)+f(\beta-x)-\cot x\,I_f(\beta,x),
 \qquad I_f(\beta,x)=\int_{\beta-x}^{\beta+x}f.
\]
Here \(x=x(a)\) for the disk, whose derivative \(x'_s>0\) follows from the strict area derivative along orthogonal disk caps. The reduced chart \(g_h(a,\beta)\) is smooth jointly in \(a,\beta\) and finite support parameters. The pressure is the area derivative of reduced length by the constant-curvature first variation and transverse stationarity (this also defines a curvature in the chart away from its critical midpoint). Consequently the support derivative of pressure at the disk is \(x'_s\,\partial_xT_{x_s}f\), and
\[
 \partial_xT_x f(\beta)=f'(\beta+x)-f'(\beta-x)+\csc^2 x\,I_f(\beta,x)
 -\cot x\,[f(\beta+x)+f(\beta-x)].
\]

On mean-zero trigonometric polynomials one can prescribe independently, at the marked points, the derivatives \(\partial_\beta^j T_{x_{s(i)}}f(\beta_i)\) for any fixed finite jet orders \(0\le j\le J_i\), and the value and midpoint derivative of \(x'_{s(i)}\partial_xT_{x_{s(i)}}f\) at \(\beta_i\). Indeed if a linear combination vanished on these polynomials it would, by smooth polynomial approximation and mean subtraction, be a constant distribution on the circle. At each endpoint pair, the highest-order derivatives of point evaluations come only from its own mark: the integral term in the zeroth \(T_x\) is locally integrable, and after \(j\ge1\) midpoint derivatives it contributes only endpoint evaluations of order \(j-1\). Descending from the highest order, at any fixed order plus and minus endpoints have equal principal coefficients for the corresponding midpoint derivative of \(T_x\), and opposite ones for the area-variation midpoint derivative with that principal order (one higher than its midpoint derivative order). Since \(x'_s>0\), both coefficients vanish independently, with any unrequested derivative omitted. Then the order-zero coefficients vanish as well. Endpoints are globally distinct so other marks do not contribute point distributions there. Constant distributions cannot have these atomic parts. The finite linear map therefore has full range on trigonometric polynomials, hence a finite set of polynomial right-inverse controls. The same proof allows arbitrarily many area-derivative midpoint jets; we use order zero and one below.

## Construct separated global wells with exactly the target linear jets

Fix a smooth even cutoff \(\rho:\mathbb R\to[0,1]\) which is one near zero, supported in \([-1,1]\), and nonincreasing on \([0,\infty)\). Choose a common very small angular width \(\sigma>0\). All support intervals about \(\gamma_i^\pm\) are disjoint. By the second separation condition and finiteness, for each share \(s\) if both \(\beta-x_s,\beta+x_s\) lie in these support intervals, these must be the two intervals of one intended pair at \(s\). In that event the shifts from the two centers are the same \(t=\beta-\beta_i\) with \(|t|\le\sigma\).

Writing \(c_i=\cot x_{s(i)}\), put \(D_i(t)=d_i t+e_it^2/2\) and prescribe the local smooth support velocity near each marked endpoint by
\[
 f_{i,\pm}(t)=\tfrac12\rho(t/\sigma)
 \left[-2A_i+b_i t^{2r_i}+c_i\int_0^t D_i(u)\,du\ \pm D_i(t)\right].
\]
Let \(F\) be the sum over disjoint supports, and \(f=F-\operatorname{mean}(F)\). If the unknowns \(A_i,d_i,e_i\) stay bounded then every occupied-wall integral of \(F\) and its mean are \(O(\sigma)\), uniformly in midpoint, and the same remains true for the coefficients of the affine maps in the unknowns. Near mark \(i\), derivative of the cap integral in midpoint is the value at the plus endpoint minus its value at the minus endpoint, namely \(D_i(t)\rho(t/\sigma)\). It follows that the uncentered value at the mark is
\[
 (T_{x_{s(i)}}F)(\beta_i)=-2A_i-c_i I_F(\beta_i,x_{s(i)}).
\]
Set every such value equal to \(-2\). In addition set \(x'_{s(i)}(\partial_x T_{x_{s(i)}} f)(\beta_i)=p_i\). The latter equation has left side \(x'_{s(i)}(d_i+2c_i A_i)+O(\sigma)\) as an affine map of the unknowns: the cap integral and the mean subtraction contribute only \(O(\sigma)\), and the difference of endpoint derivatives is \(d_i\). Impose also \(x'_{s(i)}\partial_\beta\partial_x T_{x_{s(i)}} f(\beta_i)=w_i\). This left side equals exactly \(x'_{s(i)}e_i\), since the difference of second endpoint derivatives is \(D_i''(0)=e_i\), their value difference \(D_i(0)\) is zero, and the derivative of their sum vanishes. The joint finite affine system thus tends, as \(\sigma\to0\), to the invertible diagonally indexed triangular system \(A_i=1,\ d_i+2c_i A_i=p_i/x'_{s(i)},\ e_i=w_i/x'_{s(i)}\). There are unique bounded solutions for all sufficiently small \(\sigma\), with \(A_i\to1\). Mean subtraction changes the common minimum value only by a constant depending on share, so does not affect equality within each share.

Off all intended support intervals in midpoint at a given share, at most one endpoint contributes, every endpoint value is bounded below by \(-1-o(1)\), and the integral term is \(O(\sigma)\). Hence the uncentered reduced linear function is \(>-2\) there. Within a mark’s own interval, the increment from its marked value is exactly
\[
 2A_i(1-\rho(t/\sigma))+b_i t^{2r_i}\rho(t/\sigma)
 +c_i\int_0^t D_i(u)[\rho(t/\sigma)-\rho(u/\sigma)]\,du.
\]
Evenness and radial monotonicity bound the absolute value of the last term by \(C t^2[1-\rho(t/\sigma)]\), since \(|D_i(u)|\le C'|u|\) uniformly on the support. Therefore this increment is positive at every nonzero \(|t|\le\sigma\) for small \(\sigma\). Since \(\rho\equiv1\) near zero, it is identically \(b_i t^{2r_i}\) there. This proves the exact linear global-well, pressure, and pressure-slope claims.

## Analytic approximation and exact nonlinear repair

Approximate the mean-zero smooth \(f\) by mean-zero trigonometric polynomials in arbitrarily high \(C^J\). Correct closeness errors using the fixed polynomial right inverse so that all marked values and all midpoint derivatives through \(2r_i\), and all first area derivatives and their midpoint slopes, agree exactly with the smooth model in the linearized maps. The coefficients of the correction tend to zero. At small fixed mark neighborhoods the preserved jets and \(C^{2r_i}\) closeness retain positive local Taylor quotients; off the neighborhoods a positive compact minimum gap persists. Fix one such polynomial, still denoted \(f\).

Choose finite mean-zero polynomial controls \(f_j\) dual to within-share marked value differences, derivatives of orders 1 through \(2r_i\), and pressure values and slopes. For small \(\epsilon\) and a parameter vector \(u\), start with support \(1+\epsilon(f+\sum_j u_j f_j)\) and homothetically normalize to area \(\pi\). The derivative of that homothety at zero is zero for all \(u\), since velocities have mean zero. Hence the quantities \((g_h-g_{\rm disk})/\epsilon\) and \((\partial_a g_h-k_s)/\epsilon\) extend smoothly across zero with linearized maps just computed. At \((0,0)\) the constraints on scaled values, derivatives and pressures have identity Jacobian in the controls, giving a smooth solution \(u(\epsilon)\to0\) by the finite implicit function theorem. This makes equality of values within each share, the specified leading \(\epsilon b_i\), and the exact pressure \(k_s+\epsilon p_i\) and midpoint pressure derivative \(\epsilon w_i\) hold in the nonlinear chart. Convergence of scaled reduced functions and their needed derivatives again preserves all local Taylor signs and the off-well gaps. Disk minimizer compactness and transverse uniqueness, exactly as in 3798, apply at each angularly selected share because the shares are fixed and finite; no global competitor outside the chart can win for small perturbations. Finally \(h+h''>0\) for small \(\epsilon\) and finite trigonometric support is analytic. This completes the proof.

## Consequence with scope

At any of the prescribed areas the one-sided derivatives of the fixed wall's global perimeter profile are the minimum pressure on the right and the maximum on the left. Indeed enforce compactness localization to the finitely many exact minimizers, use a trial at each marked midpoint for the upper bound, and extract a convergent minimizing midpoint for the reverse bound by uniform differentiability in \(a\). Thus at arbitrary finitely many distinct smaller shares one may force exact prescribed (common-small-scale) positive jumps of profile slope by assigning two or more different pressure offsets, even when every midpoint minimum is nondegenerate in both endpoint directions. This is not a shape-optimality or disk conjecture result.

If a share has distinct uniquely extremal \(p_i\), the appropriate side selects its own pressure-extremizing well at first order. A well with \(r_i\ge2\) and \(w_i\ne0\) then gives a strict correction of order \(|a-a_s|^{2r_i/(2r_i-1)}\) on that side: solve its critical equation to obtain midpoint drift \(O(|a-a_s|^{1/(2r_i-1)})\) and rescale the Taylor objective, obtaining the minimum of \(\epsilon b_i y^{2r_i}\pm\epsilon w_i y\). The constant is \((2r_i-1)\epsilon |w_i|^{2r_i/(2r_i-1)}/[(2r_i)^{2r_i/(2r_i-1)}b_i^{1/(2r_i-1)}]\) with negative sign. Thus finitely many predetermined shares may have independently selected rational one-sided cusp exponents of this form, using two marks at every share with different pressures and nonzero slopes on the desired sides. No shift of the specified shares is involved.

## Concrete two-share example and provenance

Use disk half-separations 15° and 20°, which determine distinct smaller shares by the disk cap formula. Place the marks at 0°, 100° for the first share and 210°, 300° for the second. The marked endpoint angles are 345°, 15°, 85°, 115°, 190°, 230°, 280°, 320°. Checking the cyclic differences of 30° and 40° gives exactly the four intended pairs. Set the four isolation parameters to r=2,3,4,5 respectively, pressure offsets to −1,+1 at each share, and all midpoint pressure slopes to 1. One analytic near-disk then has a profile with a kink at both predetermined shares and with the right/left fractional exponents 4/3, 6/5 at the first share and 8/7, 10/9 at the second. The angular constants are in radians when used in derivative formulas.

Primary context checked 18 December 2026: [Wang and Wang](https://arxiv.org/abs/2104.04954) for convex minimizing arcs, disk profile and wall first variations; [Bogosel and Oudet](https://ems.press/content/serial-article-files/36673) for the distinct shape-optimization question. The literature search did not identify this specific simultaneous separated-endpoint construction. No priority or peer-review claim.
