# At full-order Stokes heat transport, actuation must reach both wall collars at the transport wavelength

Let the setting be the periodic flat strip of [4245](../sharp-stokes-force-cost-4245/theorem.md), with any horizontal torus, no-slip walls, and time-periodic quasistatic Stokes velocity \(-\nu\Delta u+\nabla p=f\), \(\operatorname{div}u=0\), driving the fixed-temperature advection-diffusion equation. Normalize horizontally and in time in all norms, and integrate vertically. Let \(Q=\mathrm{Nu}\) and \(P\ge\|\nabla u\|_2^2\). For fixed \(c,C_0>0\), assume \(Q\ge cP^{1/3}\) and at least one of
\[
\|f\|_2\le C_0\nu Q^{5/2},\qquad
\|f\|_\infty\le C_0\nu Q^3.
\]
These budgets include respective optimal-order force upper bounds expressed in \(P\) by adjusting \(C_0\). Then there exist constants \(M,\Lambda>1\), \(0<\epsilon<1\), \(b>0\), depending only on \(c,C_0\) and constants in 4245, such that for sufficiently large \(Q\), with \(h=2/Q\), each of the two wall collars \(\mathcal C=\{0<z<Mh\}\) and \(\{1-Mh<z<1\}\) satisfies
\[
\big\|\mathbf1_{\mathcal C}\Pi_{\epsilon/h<|k|\le\Lambda/h} f\big\|_2
 \ \ge\ b\nu Q^{5/2}.
\tag{1}
\]
Here \(\Pi\) projects the force itself, vector componentwise, onto the indicated horizontal Fourier shell; it does not project the temperature. There is no extra regularity or pressure restriction. If the peak budget holds, the horizontally and temporally averaged volume of the actual force support in each collar is at least \(b^2 C_0^{-2}/Q\). Consequently a fixed spatial actuator region of vanishing relative volume in shrinking collars at either wall cannot achieve full-order heat transfer at the optimal peak force scale. The same obstruction holds if the relative collar density has liminf zero along the proposed attaining sequence. This statement allows arbitrary full-density distributions and does not give a sufficient condition for prescribed actuator sets.

## Proof

Consider the lower wall; reflection gives the other. For any scalar field \(W\) write \(\mathcal J_h(W)=h^{-1}\int_0^h\|W(z)\|_{L^2_{x,t}}\,dz\). When \(w=u_z\), the constant mean vertical heat flux and \(0\le T\le1\) give \(Q\le1/h+\mathcal J_h(w)\). In particular \(\mathcal J_h(w)\ge Q/2\). Decompose the vertical field linearly by forcing and horizontal frequencies using the coercive clamped mode form of 4245; sharp force layer indicators preserve its weak formulation.

The low horizontal projection of the *entire* field contributes at most \(C\epsilon\sqrt{hP}\le C'c^{-3/2}\epsilon Q\). This is the same no-slip and divergence bound as 4245, obtained by inserting \(\partial_z u_h\) in the twice-integrated incompressibility identity for \(w_k(z)\). Choose \(\epsilon\) small so the contribution is at most \(Q/8\).

Take a dyadic \(M\ge2\) and assume \(Mh<1/2\). The remaining high horizontal projection produced by the far force \(\{z\ge Mh\}\) also has arbitrarily small flux relative to \(Q\), uniformly in \(h\) as \(M\) increases. To see this, separate the far force into bands \(d\le z<2d\) with \(d=Mh,2Mh,\ldots\), and intersect the last band with the strip. For \(d\ge Mh\), the mode estimate from 4245 at \(z\le h\) is
\[
 |w_{k,d}(z)|\le C\nu^{-1}z^2 d^{-1/2}\phi(|k|d)\|f_{k,d}\|_{2,z}.
\]
For \(a\ge1\) the profile \(\phi(a)\) is bounded by \(C(1+a)^2 e^{-a/4}\). Once \(\epsilon M\ge1\), there is a fixed \(\gamma>0\) such that \(\sup_{|k|>\epsilon/h}\phi(|k|d)\le C e^{-\gamma\epsilon d/h}\). Parseval and Minkowski therefore give
\[
 \mathcal J_h(w_{\mathrm{high,far}})\le C\nu^{-1}h^2
    \sum_{j\ge0}(2^jMh)^{-1/2}e^{-\gamma\epsilon 2^jM}
          \|f_{2^jMh}\|_2 .
\]
Under the RMS budget, bound each band norm by \(C_0\nu Q^{5/2}\), obtaining \(C' C_0 Q M^{-1/2} e^{-\gamma\epsilon M}\). Under the peak budget, bound each band norm by \(C_0\nu Q^3 \sqrt d\), giving \(C'C_0Q e^{-\gamma'\epsilon M}\). In either case fix \(M\) large so the contribution is at most \(Q/8\).

Write \(f_{\mathrm{near}}=\mathbf1_{\{z<Mh\}}f\). Under the RMS hypothesis it has norm at most \(C_0\nu Q^{5/2}\); under the peak hypothesis it has norm at most \(C_0\nu Q^3\sqrt{Mh}\le C'_M\nu Q^{5/2}\). To discard its very high frequencies, test the clamped equation as in 4245, obtaining \(\nu |k|^2\|w_k\|_{2,z}\le\|f_k\|_{2,z}\) from the exact energy identity. Hence
\[
 \mathcal J_h(w_{\mathrm{very\, high,near}})\le
 h^{-1/2}\nu^{-1}(\Lambda/h)^{-2}\|f_{\mathrm{near}}\|_2
 \le C_M' \Lambda^{-2}Q.
\]
Fix \(\Lambda\) large so this contribution is at most \(Q/8\). The sole remaining component is the near-forced field in the designated spectral shell. Its flux contribution is at least \(Q/8\) by the triangle inequality. The clamped RMS bound \(\nu\|w_{zz}\|_2\le\|f\|_2\) applied to this component and twice integrating from the bottom imply \(\mathcal J_h(w_{\mathrm{remaining}})\le C h^{3/2}\nu^{-1}\|\mathbf1_{\mathcal C}\Pi f\|_2\), proving (1).

Finally \(\Pi\) is an \(L^2\) contraction, so (1) lower-bounds the unprojected force norm on the same collar. With a peak upper bound this entails the stated support measure by \(\|\mathbf1_{\mathcal C} f\|_2^2\le\|f\|_\infty^2\,|\mathcal C\cap\operatorname{supp}f|_{x,z,t}\). If all forces are contained in a fixed set in space, its volume inside that collar must be at least the corresponding time-averaged support volume. This yields a positive density lower bound uniform along any attaining sequence. The static pressure/hydrostatic degrees of freedom do not affect any derivation, which applies to arbitrary \(f\) in the Stokes equation.

## Comparison and limits
[Doering–Tobasco](https://arxiv.org/abs/1712.08945) provide standard enstrophy and flux context. [4243](../stokes-wall-collar-4243/theorem.md) gives homogeneous collar upper bounds; [4245](../sharp-stokes-force-cost-4245/theorem.md) supplies the mode response and sharp global costs. The repository's earlier [pressure and actuators manuscript](../../pressure-and-actuators.tex) addresses support bounds in its momentum model with wall-shear conditions, not the joint vertical/horizontal localization above. The present conclusion is a necessary forcing-localization theorem in quasistatic Stokes, not a device, an inertial momentum result, or a claim on optimal constants or external priority.

## Exact-band compatibility with fixed spatial holes

There is a separate obstruction that does not require either force norm upper bound. Suppose the *velocity* has exact finite horizontal Fourier support, and for every height \(z\in(0,d)\) there is a horizontal point whose position \((x,z)\) has an open spatial neighborhood disjoint from the allowed force region. The region is fixed in time; the chosen points and neighborhoods may depend on height. For such \(z\), every entry of \(\partial_i f_j-\partial_j f_i\) is zero on a nonempty open horizontal subset, at every time, since all force components vanish in an open spatial neighborhood there. By the Stokes equation its exterior derivative is \(-\nu\Delta(\partial_i u_j-\partial_j u_i)\), a trigonometric polynomial horizontally. Analytic uniqueness on the connected torus makes it zero on the entire cross-section. Thus the nominally perforated wall collar is actually curl-free across every height. The homogeneous-collar bound of 4243 prevents full-order transport if \(d>0\) is fixed (at fixed \(d\), \(Q\lesssim_d P^{1/6}\)). In particular a fixed proper vertical actuator strip, leaving a genuine open horizontal gap, cannot support full-order transport with exact horizontal velocity bandwidth, even if it reaches both walls. This does not require that the force itself be bandlimited and uses exact, not approximate, spectral support.

Independent internal audit checked the weak decomposition and both force budgets, spectral energy and support implication. The exact-band obstruction uses only spatial analytic uniqueness of the velocity curl equation. Not externally peer reviewed.
