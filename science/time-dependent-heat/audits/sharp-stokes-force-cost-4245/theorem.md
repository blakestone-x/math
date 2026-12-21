# Sharp peak and RMS force costs for full-order quasistatic Stokes heat transport

Assume a smooth time-periodic quasistatic Stokes field in a unit-height periodic strip (also any flat horizontal torus), \(-\nu\Delta u+\nabla p=f,\ \operatorname{div}u=0\), with no-slip walls. Let \(T_t+u\cdot\nabla T=\Delta T\) be periodic with wall temperatures 1 and 0. Norms average horizontally and in time and integrate in \(z\) unless noted. Write \(w\) for vertical velocity. The vertical mean mode vanishes, and all other modes satisfy the clamped boundary conditions \(w_k=w_k'=0\) and
\[
 \nu (\partial_z^2-|k|^2)^2 w_k=|k|^2 f_{z,k}+i k\cdot\partial_zf_{h,k}.
\]
Use pressure elimination by taking the Laplacian of the vertical momentum equation and the derivative of its divergence. Everything holds weakly for force cutoff in \(z\). Testing with \(\overline{w_k}\), integrating by parts, with \(L_k=\partial_z^2-|k|^2\), gives
\[
 \nu\|L_kw_k\|_2^2\le \|f_k\|_2\left(|k|^4\|w_k\|_2^2+|k|^2\|w_k'\|_2^2\right)^{1/2}
 \le\|f_k\|_2\|L_kw_k\|_2.
\]
The energy identity is \(\|L_kw_k\|_2^2=\|w_k''\|_2^2+2|k|^2\|w_k'\|_2^2+|k|^4\|w_k\|_2^2\). Thus Parseval yields \(\|w_{zz}\|_2\le \nu^{-1}\|f\|_2\). Twice integrating the clamped traces from bottom gives \(\|w(z)\|_{x,t,2}\le z^{3/2}\|w_{zz}\|_2/\sqrt3\). Since \(0\le T\le1\) and horizontally/time averaged heat flux is constant, \(\mathrm{Nu}\le h^{-1}+h^{-1}\int_0^h \|w(z)\|_{x,t,2}\,dz\). At \(\mathrm{Nu}\ge2\), choosing \(h=2/\mathrm{Nu}\) gives \(\|f\|_2 \ge c\nu\mathrm{Nu}^{5/2}\). The integrated square force bound of [4244](../upward-stokes-actuation-4244/theorem.md) at transport order \(P^{1/3}\) is thus sharp in quasistatic Stokes, without any wall shear condition. Does not imply peak optimality.

## Refined peak upper on transport

Let \(F=\|f\|_\infty\), \(0<h\le 1/4\). Decompose \(f\) into the near band \(0<y<2h\) and dyadic bands \(d\le y<2d\) intersected with the strip, \(d=2h,4h,\ldots\). Define the linear vertical solutions by clamped biharmonic inversion modewise; reconstructing full Stokes is unnecessary. The near part has \(\|f_{\rm near}\|_2\le F\sqrt{2h}\), hence \(\|w_{\rm near}(z)\|_{x,t,2}\le C(F/\nu)h^2\) for \(z\le h\).

For a distant band:
1. The same tested estimate yields \(\nu\|w_{k,d}''\|_{L^2(0,1)}\le \|f_{k,d}\|_{L^2(0,1)}\). For \(kd\) small (here and below \(k\) in bounds means \(|k|\)), clamped bottom integration gives \(\|w'_k\|_{L^2(d,2d)}\le C d\|w_k''\|_2\) and \(\|w_k\|_{L^2(d,2d)}\le C d^2\|w_k''\|_2\); use intersection for final band. In the tested RHS this instead gives \(\nu\|w_{k,d}''\|_2\le Ckd\|f_{k,d}\|_2\) for \(kd\le1\), as \(\|w_k''\|_2\le\|L_k w_k\|_2\).
2. In the curl-free collar \([0,d]\) use scaled \(y=z/d,\lambda=kd\). For \(U\) a clamped homogeneous biharmonic mode, \(\sup_{[0,1/2]}|U''|\le C\|U''\|_{L^2(0,1)}\) for bounded \(\lambda\) by compactness of the two-parameter IVP (initial data \(U''(0),U'''(0)\); zero norm would give an affine clamped solution, hence zero). For large \(\lambda\), use
\[
 U'=(A+By)e^{\lambda y}+\big[-A+(-B+2\lambda A)y\big]e^{-\lambda y}.
\]
The growing part of \(U''\) on \([3/4,1]\) has \(L^2\) norm at least \(c e^{3\lambda/4}\lambda (|A|+|B|)\), by equivalence of affine norms and invertibility of \((A,B)\mapsto(A+B/\lambda,B)\). Its decaying part costs at most \(C(1+\lambda)^2 e^{-3\lambda/4}(|A|+|B|)\). The sup on \([0,1/2]\) is at most \(C(1+\lambda)^2 e^{\lambda/2}(|A|+|B|)\). Thus the compact bound gains polynomial times \(e^{-\lambda/4}\) at high \(\lambda\). Rescaling contributes \(d^{-1/2}\) to compare sup of \(w''\) to its \(L^2\) norm.
Combining and integrating twice, for \(z\le h\)
\[
 |w_{k,d}(z)|\le C\nu^{-1} z^2d^{-1/2}\phi(|k|d)\,\|f_{k,d}\|_{L^2(0,1)}
\]
with \(\phi(a)\lesssim a\) below 1 and \(\lesssim (1+a)^2e^{-a/4}\) above 1, adjusting constants on compact intervals. Since \(\sum_{d}\phi(|k|d)\le C\) uniformly over \(k\ne0\), apply Cauchy–Schwarz in \(d\) per mode and sum by Parseval:
\[
 \|w_{\rm distant}(z)\|_{x,t,2}^2
 \le C\nu^{-2} z^4\sum_d d^{-1}\|f_d\|_2^2
 \le C\nu^{-2} h^4F^2(1+\log(1/h)).
\]
Then \(\mathrm{Nu}\le h^{-1}+C(F/\nu) h^2 \sqrt{1+\log(1/h)}\). For \(\mathrm{Nu}\ge8\), substitute \(h=2/\mathrm{Nu}\). This yields \(F\gtrsim\nu \mathrm{Nu}^3/\sqrt{1+\log\mathrm{Nu}}\). When one does not require full transport order relative to the enstrophy budget, a sharper general force-only peak inequality remains open here. This is not a claim that the logarithm in actual heat transport is necessary.

## Explicit optimal slice counterexample

Choose \(W(s)=\chi(s)s\sinh s\) where smooth \(\chi=1\) on \([0,1]\), zero at \(s\ge2\), and \(G=(D^2-1)^2W\) supported \([1,2]\). Choose torus frequencies \(k_j=4^j k_0\), \(k_0\ge4\) an allowed base frequency. Use modes \(w_j=k_j^{-2} W(k_j z)\cos(k_j x)\) and \(u_{h,j}=-k_j^{-2}W'(k_j z)\sin(k_j x)\) (single horizontal component), with \(f_z=\nu\sum_jG(k_j z)\cos(k_j x)\), horizontal force zero. Divergence and clamping hold; define mean-zero periodic pressure by \(p_x=\nu\Delta u_h\). The eliminated equation above ensures the vertical momentum residual is zero at each nonzero frequency; no zero frequency is present. The force bands are disjoint, uniformly bounding \(F\). At \(z=1/k_J\), all \(W(k_jz)\ge(k_jz)^2\); orthogonality gives \(\|w(z)\|_{L^2_x}\ge z^2\sqrt{J/2}\gtrsim z^2\sqrt{\log(1/z)}\). If desired, a fixed-amplitude vertical nonnegative smooth bump on each force band can be added via a hydrostatic pressure correction, bounding the force magnitude uniformly all the same. This precludes a universal log-free \(O((F/\nu)z^2)\) boundary-slice estimate, not a log-free transport bound. Prior: compare Doering--Tobasco arXiv:1712.08945 for general wall flux method, 4243 for homogeneous collars and 4244 for force construction. No external priority claim.

## Sharp peak lower at full enstrophy order, with arbitrary wall shear

Assume also \(\|\nabla u\|_2^2\le P\) and \(\mathrm{Nu}\ge c_0 P^{1/3}\) for fixed \(c_0>0\). Then, for large \(P\), \(\|f\|_\infty\ge c(c_0)\nu P\). Combined with [4244](../upward-stokes-actuation-4244/theorem.md) this is sharp in the same model, including jointly with the sharp RMS bound, the stipulated exact bands, and \(P^{-1/3}\) collars of the attaining family.

Set \(h=2/\mathrm{Nu}\le1/4\), and split \(w\) at horizontal frequency \(K=\epsilon/h\) for a small fixed \(0<\epsilon<1\). By \(w_k'=-i k\cdot u_{h,k}\) and no slip, \(\|w_{\le K}(z)\|_{x,t,2}\le C K z^{3/2}\|\partial_z u_h\|_2\). Indeed \(w_k(z)=-i k\cdot\int_0^z(z-s)\partial_z u_{h,k}(s)\,ds\), and use Cauchy--Schwarz and Parseval. Its mean layer flux is at most \(C\epsilon\sqrt{hP}\le C\epsilon c_0^{-3/2}\mathrm{Nu}\), so take \(\epsilon=\min(1/2,c\,c_0^{3/2})\) to make this at most \(\mathrm{Nu}/4\). The near-forced part of the high horizontal projection costs still only \(C(F/\nu)h^2\) by RMS and orthogonality of the projection.

For the high, distant part the modewise Cauchy--Schwarz estimate above retains the factor \(\phi\): after Parseval, the same bound is \(C\nu^{-2} z^4\sum_d d^{-1}\sup_{|k|>K}\phi(|k|d)\|f_d\|_2^2\). Because \(Kd=2\epsilon\,2^j\) as the bands grow, the exponential high-\(\lambda\) decay implies \(\sum_d\sup_{|k|>K}\phi(|k|d)\le C(1+\log(1/\epsilon))\), independently of \(h\): only \(O(1+\log(1/\epsilon))\) bands have \(Kd\le C\), and the remainder is exponentially summable. Thus the high contribution to the mean flux is at most \(C_\epsilon (F/\nu)h^2\). Combining conduction \(1/h=\mathrm{Nu}/2\) and the low contribution leaves \(\mathrm{Nu}/4\le C_\epsilon(F/\nu)h^2\). This gives \(F\ge c(c_0)\nu\mathrm{Nu}^3\ge c'(c_0)\nu P\). No temperature spectral cutoff, sign condition, collar hypothesis or shear restriction is needed for the bound. No contradiction to the boundary-slice counterexample: the old low modes are discarded via the enstrophy relation with the actual transport, not bounded individually by force alone.

Modal decomposition detail: for each nonzero \(k\), vertical-band cutoffs can be sharp indicators, not added smoothness hypotheses. Solve on \(H_0^2(0,1)\) through the sesquilinear coercive form \(\nu\langle L_kw,L_k\varphi\rangle\) and RHS \(\langle |k|^2f_{z,k},\varphi\rangle-\langle i k\cdot f_{h,k},\varphi'\rangle\). This is bounded, and coercivity follows from the displayed energy identity and the clamped Poincaré inequality. Solutions exist uniquely and sum to the original mode by linearity. Below the support of a distant band they solve the homogeneous constant-coefficient equation in distributions and therefore are the smooth ODE solutions, including clamped bottom traces. If \(K\) is smaller than the lowest positive horizontal frequency, the low projection is simply zero (the vertical zero mode always vanishes); the high dyadic bound remains unchanged. Taking \(\epsilon=\min(1/2,c\,\mathrm{Nu}^{3/2}/\sqrt P)\) rather than using \(c_0\) yields more generally \(F\gtrsim\nu\mathrm{Nu}^{3}/\sqrt{1+\log_+(P/\mathrm{Nu}^3)}\) for \(\mathrm{Nu}\ge8\).


Independent internal audit reconstructed the modewise weak argument, both frequency ranges, the joint sharp lower bounds and the slice obstruction. No hardware, inertial momentum, or external peer-review claim.
