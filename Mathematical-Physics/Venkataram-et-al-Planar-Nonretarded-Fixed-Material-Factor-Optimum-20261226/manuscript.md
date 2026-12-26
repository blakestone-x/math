# Exact global optimum of nonretarded planar radiative heat transfer at fixed material response factors

**Post-audit status (December 26, 2026):** Independent mathematical/source cold checks PASSED: [probability-audit.md](probability-audit.md), [geometry-audit.md](geometry-audit.md). Frozen pre-status SHA-256 6227a33197b3e417f197c07964a4874e4214cddcca436ad4bd040748ded1cd33. Historical candidate wording describes pre-audit state. Research priority provisional; no external acceptance or full Lean proof claim. See [priority review](priority-screen.md). 

Candidate for independent mathematical and priority review, 26 December 2026. Source P. S. Venkataram, S. Molesky, W. Jin, A. W. Rodriguez, *Fundamental Limits to Radiative Heat Transfer: The Limited Role of Nanostructuring in the Near Field*, Phys. Rev. Lett.124 (2020), 013904, DOI10.1103/PhysRevLett.124.013904, arXiv:1903.07968v3. Source Eq(5) and accompanying discussion derive general geometric upper and scalar approximation for two half-space bounding regions, and identify resonant planar media as attaining their scalar approximation. The result below proves the scalar expression is in fact the exact global optimum within the homogeneous isotropic local nonmagnetic planar half-space model in the nonretarded limit, over all complex passive susceptibilities at fixed individual material factors, including unequal materials. It does NOT say this scalar value bounds arbitrary nanostructures (source general upper grows log² at sufficiently high material factor), does not optimize broadband response or claim a causal material realizes the optimum at every frequency, and makes no measured device claim. No novelty asserted for Landauer transmission formula, source scalar expression, or resonant attaining pair; mathematical distinction is the global sharp inequality with unique equality against arbitrary phases.

## 1. Exact model and statement
Fix one positive frequency, two homogeneous isotropic nonmagnetic half-spaces separated by vacuum gap d>0, in the local electrostatic/nonretarded limit. Let χ_i∈C, Imχ_i>0, and fix positive finite material factors
\[
\zeta_i=|\chi_i|²/\operatorname{Im}\chi_i,\qquad i=A,B.
\]
As usual relative permittivity ε_i=1+χ_i and the nonretarded p-reflection coefficient is r_i=(ε_i−1)/(ε_i+1)=χ_i/(χ_i+2). For transverse wave number k the nonretarded evanescent transmission is
\[
\mathcal T(k)=\frac{4\operatorname{Im}r_A\operatorname{Im}r_B\,e^{-2kd}}
{|1-r_A r_Be^{-2kd}|²}.
\]
This is the standard planar Polder–Van Hove/Landauer expression. The frequency spectral transfer factor, before multiplying by the thermal occupation/energy difference, is
\[
\frac{\Phi}{A}=\frac1{4\pi²}\int_0^\infty k\,\mathcal T(k)\,dk .
\]
The factor convention agrees with source Eq(5) scalar expression. In a convention taking a different factor outside the frequency integral, the normalized integral statement below is unchanged.

**Theorem.** For every ζ_A,ζ_B>0,
\[
\boxed{\frac{\Phi d²}{A}\le\frac1{4\pi²}\log(1+\zeta_A\zeta_B/4).}
\]
Equality holds if and only if both materials obey Re(1/χ_i)=−1/2, equivalently r_i=i ζ_i/2. Thus the unique susceptibilities are
\[
\chi_i=\frac{2i\zeta_i/2}{1-i\zeta_i/2}
=\frac{-2\zeta_i²+4i\zeta_i}{4+\zeta_i²}.
\]
The result also holds if the material factors are bounded above by given ζ_i instead of prescribed equal: the bound increases strictly with either ζ_i and the unique maximizing pair uses both full budgets. No statement about nonlocal, retarded, magnetic, anisotropic, finite thickness, or structured geometry beyond this model.

## 2. Material circle and phase reduction
Since χ=2r/(1−r), direct calculation gives Imχ=2 Im r/|1−r|², |χ|²=4|r|²/|1−r|². Hence ζ=2|r|²/Im r, and all allowable r have the exact parametrization
\[
r_i=(\zeta_i/2)\sin\theta_i\,e^{i\theta_i},\qquad 0<\theta_i<\pi .
\]
This ranges over the full passive circle of r with fixed ζ (the origin is excluded as a nonpositive-loss degenerate point). No r=1 issue arises because r has strictly positive imaginary part. Put
\[
Q=\zeta_A\zeta_B/4,\quad p=\sin\theta_A\sin\theta_B,\quad\varphi=\theta_A+\theta_B .
\]
Then r_A r_B=Qp e^{i\varphi} and Im r_A Im r_B=Qp². Substituting u=2kd and then v=Qp e^{-u}, the normalized dimensionless objective is
\[
I=4\pi²\frac{\Phi d²}{A}
=Qp²\int_0^\infty\frac{u e^{-u}}{1-2Qp\cos\varphi e^{-u}+Q²p² e^{-2u}}du
=p\int_0^{Qp}\frac{\log(Qp/v)}{1-2v\cos\varphi+v²}dv.
\tag{1}
\]
All denominators are positive because 0<φ<2π (if φ=π the square is positive, if φ approaches endpoints the loss remains strictly positive). At fixed φ this expression is strictly increasing in p>0: increasing p increases the prefactor, upper integration endpoint and log integrand pointwise on the old interval, with positive integrand on added interval. The phase sum fixes p≤sin²(φ/2), since
\[
\sin\theta_A\sin\theta_B=
\tfrac12(\cos(\theta_A-\theta_B)-\cos\varphi),
\]
with equality if and only if θ_A=θ_B=φ/2. Thus any maximizer must have equal phases, even when the two material factors differ. The equal-phase objective invariant under θ→π−θ because it depends only on sin²θ and cos2θ. Restrict to 0<θ≤π/2, p=sin²θ, φ=2θ. At θ=π/2, p=1, r_i pure imaginary.

## 3. One-crossing integral dominance
With v=pw in (1), the equal-phase expression becomes
\[
I_p(Q)=\int_0^Q\log(Q/w)\,K_p(w)\,dw,
\qquad
K_p(w)=\frac{p²}{1-2pw+(4w+w²)p²}
=\frac1{p^{-2}-2w/p+4w+w²}.
\tag{2}
\]
For p=1, K_1(w)=(1+w)^{-2}. For 0<p<1 the difference of denominators is
\[
K_p(w)^{-1}-K_1(w)^{-1}=(p^{-1}-1)(p^{-1}+1-2w).
\]
Thus K_p−K_1 is strictly negative below w_0=(1+p^{-1})/2, strictly positive above it, zero at it. The total mass of K_p is strictly smaller:
\[
\int_0^\infty K_p(w)dw
=p\int_0^\infty\frac{dv}{1-2v\cos2\theta+v²}
=\frac{p(\pi-2\theta)}{\sin2\theta}
=(\pi/2-\theta)\tan\theta<1.
\tag{3}
\]
Indeed integrating the completed square gives the middle expression for θ∈(0,π/2); the last inequality is x cot x<1 for x=π/2−θ∈(0,π/2), because tan x>x. Meanwhile ∫K_1=1.

Let H_p(s)=∫_0^s(K_p−K_1)dw. It is strictly negative for every s>0: before crossing it decreases from zero, thereafter it increases to the strictly negative total in (3). By integration by parts or Fubini, since the kernels bounded near zero and H_p(s)=O(s),
\[
I_p(Q)-I_1(Q)=\int_0^Q H_p(s)\frac{ds}{s}<0
\qquad(Q>0).
\]
At p=1, primitive ∫_0^s K_1(w)dw=s/(1+s), so
\[
I_1(Q)=\int_0^Q\frac{ds}{1+s}=\log(1+Q).
\]
This proves the exact bound and strictness. Equal phases and p=1 force θ_A=θ_B=π/2. Solving χ=2r/(1−r) gives equality pair stated above. Strict budget monotonicity is immediate from the logarithm.

## 4. Consequences and limitations
For large fixed-factor product Q, the exact planar optimum grows as log Q, not log² Q. The source's general all-shape upper bound has a different log² large-Q behavior, so a potentially meaningful asymptotic geometric gap remains; our proof neither closes it nor proves arbitrary nanostructuring cannot exploit it. For small Q≤1 the source general shape upper equals its scalar value; known equality of planar resonant response and that upper is prior. Our strict phase result extends across all products, including Q>1 where the general upper is larger.

The exact reflection coefficients offer an analytic benchmark for single-frequency nonretarded planar material optimization under individual response-factor budgets: off-resonant phase tuning of homogeneous halfspaces cannot improve it, even with asymmetric material factors. This does not constrain integrated thermophotovoltaic/thermal-band heat flux without causal dispersion constraints, finite nanogap corrections or nonlocal response. It is a mathematical model statement, not evidence of performance of any fabricated material or device.

Source credit: Venkataram et al Eq(5) gives the same scalar value, recognizes attainment at Re(1/χ)=−1/2, and distinguishes the general geometric upper. Molesky et al arXiv1907.03000, PRB101 (2020), 035408 supplies general operator bounds and scalar approximation; Polder and Van Hove Phys. Rev. B 4 (1971), 3303 is classical planar transfer. The new narrowly defined candidate is proof of global optimality and unique equality among all homogeneous planar material phases with fixed ζ_A,ζ_B, not first discovery of value or polariton matching. Direct conventional title/author/phase-material-factor searches found these prior bounds and broadband material optimization by Zhang/Miller, not a matching explicit phase inequality; repo exact1903.07968 returned zero. Direct specialized archives remain provisional (ordinary aiXiv access earlier returned HTTP403; no bypass). No external edits or claims.