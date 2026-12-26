# Reciprocal anisotropic electrostatic half-spaces cannot exceed the exact isotropic planar optimum

**Post-audit status (December 26, 2026):** Independent mathematical/source cold checks PASSED: [anisotropic-geometry-audit.md](anisotropic-geometry-audit.md), [anisotropic-prior-audit.md](anisotropic-prior-audit.md). Frozen pre-status SHA-256 dd5b6d82836885c456b47167f2165b7668410fa735811d7c6975260443e2da5f. Historical candidate wording describes pre-audit state. Research priority provisional; no external acceptance or full Lean proof claim. See [priority review](priority-screen.md). Working paths replaced by descriptive references.

Companion to homogeneous isotropic global phase theorem exact8327B frozen manuscript Venkataram-Molesky-Jin-Rodriguez-Nonretarded-Planar-Radiative-Heat-Transfer-Fixed-Material-Factor-Exact-Global-Unique-Polariton-Optimum-Review-20261226.md. Same research program, no separate count. Extends the exact logarithmic optimum to all reciprocal anisotropic homogeneous planar local nonmagnetic half-spaces under a matrix constitutive response budget. No full retardation, nonreciprocal radiation, arbitrary layered or structured geometry, broadband optimization, or fabricated device claim. Mathematical candidate for independent audit, prior provisional.

## 1. Precise tensor model and theorem
At a fixed positive frequency consider two homogeneous, reciprocal local nonmagnetic media with complex symmetric relative dielectric tensors ε_i=I+χ_i in C^{3×3}, with strictly positive Hermitian loss Imχ_i=(χ_i−χ_i†)/(2i)>0. Fix arbitrary positive finite responses ζ_i and require
\[
\chi_i^\dagger\chi_i\preceq\zeta_i\operatorname{Im}\chi_i
\quad(i=A,B)
\tag{1}
\]
in the Hermitian Loewner order. Equivalently ||χ_i−iζ_i I/2||_op≤ζ_i/2; this is a matrix generalization of |χ|²/Imχ≤ζ. It is imposed explicitly and is not an assumption that every anisotropic medium shares a scalar tabulated ζ. The matrices ε_i may be oriented arbitrarily relative to the planar interface, and their real and imaginary parts need not commute. Reciprocity here means transpose symmetry and strict loss excludes singular nondissipative directions.

In the electrostatic/nonretarded half-space model the decaying scalar potential at each nonzero tangential wavevector k t (k>0, t a real unit tangent) defines reflection coefficient r_i(t), in the convention matching the p-polarized isotropic coefficient χ/(χ+2). Homogeneous tensors make this independent of k. The nonretarded scalar transmission is
\[
\mathcal T(k,t)=4\operatorname{Im}r_A(t)\operatorname{Im}r_B(t)e^{-2kd}/|1-r_A(t)r_B(t)e^{-2kd}|².
\]
This follows as the scalar longitudinal version of standard planar fluctuational-electrodynamic transmission between reciprocal dissipative bodies, or from electrostatic surface response and multiple-reflection geometric series; no transverse magnetic channels are included. Spectral factor in source convention:
\[
\Phi/A=(4\pi²)^{-1}\int_0^\infty k\left[\frac1{2\pi}\int_0^{2\pi}\mathcal T(k,t(\theta))d\theta\right]dk.
\]

**Theorem.** The exact optimum over all such tensor media with (1) is
\[
\boxed{\Phi d²/A\le (4\pi²)^{-1}\log(1+\zeta_A\zeta_B/4).}
\]
Equality holds if and only if both tensors are isotropic χ_i=χ_i^* I with χ_i^*=(-2ζ_i²+4iζ_i)/(4+ζ_i²). This remains true for any orientations, including off-diagonal elements. No anisotropic medium satisfying the same operator material budgets improves single-frequency nonretarded planar spectral transfer. The value and isotropic resonant pair are prior as in main note; the broader tensor claim follows from a sharp reflection-circle bound and strict equality below.

## 2. Decaying electrostatic solution and reflection branch

Use local coordinate z<0 inside one medium, z=0 interface, with unit normal n toward vacuum; tangential direction t. A scalar potential mode φ=e^{ik t·x+qz} c has PDE ∇·ε∇φ=0 iff
\[
\epsilon_{nn} q²+2ik\epsilon_{nt}q-k²\epsilon_{tt}=0,
\tag{2}
\]
using reciprocity. The compression to span{t,n} has positive definite loss, hence is invertible; also ε_nn nonzero. There are no purely imaginary q: putting q=i s would give minus the quadratic form of ε on a nonzero real vector k t+s n, whose imaginary part strictly positive. Along the straight homotopy from ε=iI to given ε, positive loss remains strict, so the root count with Re q>0 is constant (continuous roots and nonvanishing leading coefficient); at iI the roots are ±k. Therefore exactly one decaying root Re q>0. The determinant relation also implies roots distinct because compression invertible. This fixes the physically decaying solution and all signs.

Normalize vacuum incident scalar potential to φ_inc=e^{ik t·x+kz}. Its continuation into z<0 will serve as a reference test only. In vacuum near boundary z>0 reflected potential is −r e^{ik t·x−kz}, with our r equal the usual electrostatic p coefficient. Hence φ|_{z=0}=1−r and outward normal dielectric flux n·ε∇φ=k(1+r) (suppress common tangential phase), by continuity. Equivalently normalized admittance η=(ε_nn q+ik ε_nt)/k satisfies η²=det of 2×2 compression, and r=(η−1)/(η+1), with branch fixed by Re q>0. This denominator cannot vanish: integration against conjugate potential shows Im η>0 for nonzero transmitted amplitude. Directly, 1−r cannot vanish, since otherwise the homogeneous decaying mode has zero potential and dielectric flux, inconsistent with vacuum flux 2k. Thus the valid scattering solution is unique. For the opposite half-space choose z<0 into that body with its outward normal toward gap; sign changes of off-diagonal compression do not affect determinant. For reciprocal tensors r(t)=r(−t), since determinant depends quadratically on t and the admittance root is fixed by positive loss. Thus angular use of same t on both interfaces poses no sign issue.

## 3. Sharp material reflection circle by direct volume identity

Suppress common tangential plane-wave amplitude and integrate in z per unit interface area. Define p=χ∇φ inside material, extended by zero into vacuum. This p is the gradient convention (opposite sign to electrical polarization E=−∇φ), so ∆φ=−∇·p distributionally. The scalar Fourier Green function for −∆, at fixed tangential wave number k, is e^{-k|z−z'|}/(2k). Therefore the vacuum scattered potential coefficient at z=0 is
\[
-r=\frac1{2k}\int_{-\infty}^{0}e^{kz}\left(ik\,p_t+\partial_z p_n\right)dz
=-\frac1{2k}\int_{-\infty}^{0}(\nabla\phi_{\rm inc})^\dagger p\,dz.
\tag{3}
\]
The derivative in first expression is distribution derivative of the zero-extended polarization, so the interface contribution is already included; the second expression is integration by parts on the whole line with p supported below boundary. The decaying tensor mode ensures all integrals finite. The tangent phase cancels in the inner product. This is the elementary electrostatic counterpart of standard volume polarization response identities.

Passivity energy identity: multiply ∇·ε∇φ=0 on material by conjugate scalar potential, integrate per unit tangential area in z; decaying root kills the far boundary. Then
\[
\int_{-\infty}^0 (\nabla\phi)^\dagger\,\operatorname{Im}\chi\,\nabla\phi\,dz
=\operatorname{Im}\big[(1-r)^*k(1+r)\big]
=2k\operatorname{Im}r.
\tag{4}
\]
Strict positivity of loss and nonzero transmitted field give Im r>0. Since
\[
\int_{-\infty}^0|\nabla\phi_{\rm inc}|²dz=
\int_{-\infty}^0 2k²e^{2kz}dz=k,
\]
Cauchy–Schwarz in (3), followed by (1) and (4), gives
\[
|r|²\le \frac1{4k}\int|p|²dz
\le\frac\zeta{4k}\int (\nabla\phi)^\dagger\operatorname{Im}\chi\nabla\phi\,dz
=\frac\zeta2\operatorname{Im}r.
\tag{5}
\]
Thus every direction's scalar r belongs to the same material response circle interior as isotropic susceptibility budget. This proof does not assume tensor diagonalization, square-root determinant choices beyond decaying root, or positive real permittivity. It is a direct passivity/volume-overlap estimate consistent with the classical optical-theorem material bounds. In fact a similar per-wavevector inequality holds for depth-varying media under pointwise (1), but their r may depend on k and the integrated theorem does not follow; no layered claim is made here.

Alternative determinant proof of the circle, if desired: set c=1+iζ/2,R=ζ/2. Matrix (1) implies ||ε−cI||≤R and the 2×2 compression inherits this bound, hence both its eigenvalues in closed disk D(c,R) and in open upper half-plane. This disk is strictly logarithmically convex: rotate/scale to disk D(1,ρ), ρ=R/|c|<1; write z=e^{x+iy}, then membership is equivalent to sqrt(1−ρ²) cosh(x−(1/2)log(1−ρ²))≤cos y, |y|≤arcsinρ<π/2. The difference has strictly positive diagonal Hessian on that interval, so log image strictly convex. Thus the geometric mean of two eigenvalues, with principal log, lies in D(c,R). It is the square-root determinant with positive imaginary part, hence physical η. Therefore |η−1|²≤ζ Imη, equivalent via r=(η−1)/(η+1) to (5). This is corroboration, not needed for the energy argument.

## 4. Global integrated optimum and exact equality

For each unit tangent t, the homogeneous r_i(t) is independent of k, strictly upper half-plane, and obeys (5) with its own ζ_i. Define scalar effective factors ζ_i(t)=2|r_i(t)|²/Im r_i(t)≤ζ_i. The exact homogeneous isotropic phase theorem from main note applies to the radial k integral for every t, with ζ_i(t) and equal unknown phases. Thus
\[
4\pi²d²\left[(4\pi²)^{-1}\int_0^\infty k\,\mathcal T(k,t)dk\right]
\le\log(1+\zeta_A(t)\zeta_B(t)/4)
\le\log(1+\zeta_A\zeta_B/4).
\]
Angular averaging proves the sharp bound. The isotropic pair χ_i^* I satisfies matrix budget with equality and realizes the scalar value, so the upper is attained.

For equality in angular mean, each directional nonnegative deficit is zero for almost every t; by continuity of the decaying root, of r and of the positive-loss scalar integral, in fact every t (or argue via a dense full-measure set). Since log monotone strictly in both positive factors and main theorem strict in phase, r_i(t)=iζ_i/2 for each i,t. In particular (5) is equality. Equality in complex Hilbert Cauchy–Schwarz in (3) forces p(z)=C∇φ_inc(z) throughout material for a scalar C. Equation (3) gives C=2r. Since χ is invertible (strict loss), actual field ∇φ is a nonzero constant vector times e^{kz}, while homogeneous decaying solution has exponential e^{qz}; thus q=k. Continuity of boundary potential then yields φ=(1−r)e^{ik t·x+kz}, so
\[
\chi(i t+n)=\frac{2r}{1-r}(i t+n)=\chi^*(i t+n).
\tag{6}
\]
Equality for both t and −t gives χ n=χ^* n and χ t=χ^* t by addition/subtraction. Since t ranges over all real tangent unit vectors, these vectors span R³, implying χ=χ^* I. This uses no hidden assumption that a general complex symmetric dielectric tensor is unitarily diagonalizable. The unique optimum is isotropic even under arbitrary orientation and polarization anisotropy within this nonretarded scalar model.

## 5. Prior and scope
Venkataram–Molesky–Jin–Rodriguez arXiv1903.07968 assumes homogeneous local isotropic scalar χ; its Eq5 and resonant saturation are credited. Molesky et al arXiv1907.03000 Eq10 and Appendix E optimize within T=iτ I and discuss local stationarity, not the all-phase anisotropic planar result here. Classical anisotropic half-space Fourier solution and polarization identities are existing techniques; see also anisotropic electrostatic image methods and review DOI10.1088/2631-7990/ac64d6 (full-wave anisotropic thermal response, not the present bounded-matrix theorem). Hyperbolic media can offer enhanced transfer when measured against other baselines, but those comparisons may use different tensor material budgets, nonlocal/retarded channels or broadband criteria. This theorem is fixed-frequency, fixed operator budget, homogeneous nonretarded scalar channels only. Direct ordinary targeted anisotropic/response-factor searches retrieved related reviews, isotropic bounds and broadband loss optimization Pascale–Papadakis arXiv2207.01386, none exact matching global tensor phase/unique equality proof. Priority provisional (specialized archive access blocked earlier). No external edits or claims.