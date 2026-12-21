# A wall-collar obstruction for heat transport driven by quasistatic Stokes flow

Let the strip be \(\mathbb T_L\times(0,1)\). Take a smooth time-periodic no-slip incompressible \(u=(v,w)\), and let its smooth periodic temperature \(T\) solve \(T_t+u\cdot\nabla T=\Delta T\) with prescribed temperatures \(1,0\) at the walls. Use normalized horizontal–time mean \(m\), and assume \(\int_0^1m(|\nabla u|^2)\,dz\le P\), \(P\ge1\). Assume **quasistatic Stokes**, i.e. \(-\nu\Delta u+\nabla p=f\) at every time for fixed \(\nu>0\), with \(\operatorname{curl}f=0\) on the entire bottom collar \(0<z<d\), \(0<d\le1\). No constraint on the force magnitude, curl or support outside that collar and no constraint on time frequencies. Then
\[
\mathrm{Nu}\le C\min\{P^{1/3},P^{1/6}d^{-1/2}\}.
\]
In particular, if \(\mathrm{Nu}\ge cP^{1/3}\) then \(d\le C_c P^{-1/3}\). A force supported a fixed positive distance from even just one wall therefore cannot yield full order in this model. Top-only collar follows by reflection. The flux upper bound need not be sharp for larger d. The full-order collar-width scale is sharp by the construction below. This is not a claim about Navier–Stokes or unsteady Stokes with a momentum time derivative.

### Uniform clamped ODE estimate

Taking curl and using incompressibility gives \(\Delta^2w=0\) in the collar. Indeed if \(\omega=\partial_xw-\partial_zv\), then \(\Delta\omega=0\) and \(\Delta w=\partial_x\omega\). For each time and horizontal frequency \(k\ne0\), the mode satisfies \((D_z^2-k^2)^2 w_k=0\), with \(w_k(0)=w'_k(0)=0\) by no slip and incompressibility. The zero Fourier mode of \(w\) vanishes.

We prove the uniform estimate \(\sup_{0\le z\le d/2}|w_k''(z)|\le C d^{-3/2}\|w_k'\|_{L^2(0,d)}\), including complex-valued modes. Set \(W(y)=w_k(dy)\), \(\lambda=|k|d\); it is enough to prove \(\sup_{[0,1/2]}|W''|\le C\|W'\|_{[0,1]}\). For bounded \(\lambda\), parametrize the clamped solutions by the initial data \((W''(0),W'''(0))\). On the compact product of a bounded \(\lambda\)-interval and the unit sphere of initial data, the continuous norm \(\|W'\|_2\) has strictly positive minimum (its vanishing would force \(W\equiv0\)), and the numerator has finite maximum.

For \(R=\lambda\) large, put \(V(t)=W(t/R)\), \(0\le t\le R\). Every clamped solution takes the form
\[
 V(t)=e^t(A+Bt)+e^{-t}[-A+(-2A-B)t].
\]
Writing \(a=A+(R+1)B,\ b=B\), the growing part of \(V'(R-s)\) is \(e^R e^{-s}(a-bs)\) for \(0\le s\le1\). Its \(L^2(ds)\) norm is at least \(c e^R(|a|+|b|)\) by positive definiteness for the two fixed independent functions. The decaying part in this window has norm at most \(C(R+1)^2e^{-R}(|a|+|b|)\), using \(|A|+|B|\le(R+2)(|a|+|b|)\). Consequently \(\|V'\|_{[0,R]}\ge c' e^R(|a|+|b|)\) for large \(R\). On \(0\le t\le R/2\), the direct differentiated expression gives \(|V''(t)|\le C(R+1)^2e^{R/2}(|a|+|b|)\). Since \(W''(y)=R^2V''(Ry)\) and \(\|W'\|_{[0,1]}=\sqrt R\|V'\|_{[0,R]}\), the desired ratio is bounded by \(C R^{3/2}(R+1)^2e^{-R/2}\). Combining both ranges and scaling proves the estimate.

Apply Parseval at each time and integrate in time. For each \(z\le d/2\) this gives \(m(|\partial_{zz}w|^2)(z)\le C d^{-3}P\). Twice integrate from zero (both traces vanish) to get \(m(|w|^2)(z)^{1/2}\le C z^2d^{-3/2}\sqrt P\).

### Flux consequence

The maximum principle gives \(0\le T\le1\). Horizontal–time averaging in the scalar equation gives \(m(wT-T_z)=\mathrm{Nu}\) at each height (its value follows from the usual energy identity). Integrating over \(0<z<h\) and dividing by \(h\) thus gives
\[
\mathrm{Nu}\le h^{-1} + C\sqrt P\,d^{-3/2}h^2 \quad(0<h\le d/2).
\]
Use \(h=P^{-1/6}\sqrt d\) when \(d\ge4P^{-1/3}\). The general enstrophy estimate, also elementary here, follows by once integrating \(w_z\) from the wall, \(m(|w|^2)(z)^{1/2}\le z^{1/2}\sqrt P\), and choosing \(h=P^{-1/3}\le1\). When \(d<4P^{-1/3}\), that general bound is within a factor two of \(P^{1/6}d^{-1/2}\), proving the combined assertion.

### Prior art and limitations

Compare the general optimal transport variational setting of [Doering–Tobasco, On the Optimal Design of Wall-to-Wall Heat Transport](https://arxiv.org/abs/1712.08945), and the current math repository's [pressure and sparse actuation manuscript](https://github.com/blakestone-x/math/blob/2b71791f3f4bf55bca35933a27b0401c8b6532c8/science/time-dependent-heat/pressure-and-actuators.tex) (inertial dynamics and forcing at fine scales; not a homogeneous wall collar). The [joint exact-band peak-speed result](https://github.com/blakestone-x/math/blob/2b71791f3f4bf55bca35933a27b0401c8b6532c8/science/time-dependent-heat/audits/optimal-peak-tangential-4237/theorem.md) instead prescribes velocity, including near-wall motion. The exponent gain here additionally uses the homogeneous biharmonic collar, not an imposed Fourier cap on the whole velocity. Targeted search did not locate this specific collar-width/flux inequality. No priority, hardware, or optimality of the upper exponent claimed.

### Sharp collar width for full-order transport

The necessary \(d=O(P^{-1/3})\) scale is attained, though the flux formula for larger \(d\) is not asserted sharp. Before filtering, the explicit tangential sweeps of 4237 have support at heights at least \(123s/8\) from their corresponding wall, with \(s\ge1\) in the enlarged strip; the root transfer is likewise bounded away from both walls. Positive Fejér convolution acts only horizontally and in time, so the field is still identically zero for vertical distances below a fixed positive constant in enlarged variables. In the unit-height rescaling it therefore vanishes in both collars of width \(c/H\), with \(H\asymp P^{1/3}\). Declare \(f=-\nu\Delta u\) and \(p=0\) for that known smooth field. This produces a quasistatic Stokes solution with no force in both collars of width at least \(c'P^{-1/3}\), instantaneous enstrophy at most \(P\), and \(\mathrm{Nu}\ge c''P^{1/3}\). The result is sharp in scale for the collar width at full transport, for unrestricted vector forces outside the collar; it does not impose a peak force budget or an actuator sign/direction restriction.

A fresh internal audit independently checked the clamped ODE scaling, both wall traces, averaged flux, power optimization and force-free support of the rescaled construction. It is not external peer review or a hardware prediction.
