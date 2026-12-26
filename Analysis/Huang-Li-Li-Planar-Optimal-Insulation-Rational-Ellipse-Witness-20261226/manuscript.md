# Explicit rational planar ellipse counterexample above critical insulation mass

**Post-audit status (December 26, 2026):** Two independent cold mathematical and primary-source checks PASSED: [geometry-audit.md](geometry-audit.md), [energy-audit.md](energy-audit.md). Frozen pre-status SHA-256 93d27994299a9e90a711678c6843adf4cf87aea0624152e48d05508c3f565273. Historical candidate wording describes pre-audit state. Research priority provisional, no human peer review or full Lean formalization claim. See [priority review](priority-screen.md). Clarified unit radius rather than area, exactly as in Section 1.

Candidate companion to the independently audited analytic BBN/Huang–Li–Li global disk conjecture disproof. The energy lane's separate parameterized universal witness uses the exact first Neumann eigenvalue and supplies a uniform proportional mass interval. Here we give a concrete unit-radius disk example (area π) with *all domain, mass, and polynomial coefficients rational*, independent of numerical eigenvalue approximations or the prior abstract critical continuity argument. Same named conjecture, no extra count. Source Huang–Li–Li arXiv2011.00291v1 Eq1.8, p4 following Thm1.4 (literal strict-supercritical disk conjecture), Thm1.3 Eq1.9 m0 μ=2π in dimension2; BBN arXiv1601.02146 Thm3.1 exact radial strict supercritical branch; source and exact threshold credited. No claim first priority or expert acceptance. 

## 1. Exact counterexample

Let D be unit disk (area π), E the ellipse with semiaxes s=103/100 and 1/s=100/103 (area π). Set m=93/50, and q_test=169/50=3.38. We prove
 m>m0(D),       Λ_m(E)<q_test<Λ_m(D).
This is a concrete same-area smooth strictly convex witness. We use the standard elementary rational π bounds 157/50<π<22/7.

## 2. Rigorous lower bound for disk and supercriticality

Write k=√q_test, z=k²/4=169/200<1. Bessel series
 J0(k)=Σ_{j≥0}(-z)^j/(j!)²,
 k J1(k)=(q_test/2) Σ_{j≥0}(-z)^j/[j!(j+1)!],
 2 J1'(x)=Σ_{j≥0}(2j+1)(−x²/4)^j/[j!(j+1)!].
For J0(x), on 0≤x≤k its z_x≤169/200 and the alternating terms decrease, so J0(x)≥1−z_x>0. For derivative J1', from j≥1 the absolute term ratio is ((2j+3)/(2j+1)) z_x/[(j+1)(j+2)]<1 uniformly. Hence an odd truncation j≤3 is a lower bound for 2J1'(x) (the possible increase j0→j1 does not affect the alternating tail):
 2 J1'(x)≥D(z_x)=1−3z_x/2+5z_x²/12−7z_x³/144.
D decreases on [0,169/200] since D'≤−3/2+5/6<0 there. Its endpoint value is 784337/1152000000>0. Thus J1' has no zero on [0,k], and the first nonzero Neumann unit-disk eigenvalue μ, the square of the first positive zero of J1', satisfies μ>q_test. HLL's exact m0 relation gives m0=2π/μ<2(22/7)/q_test<m, the final strict rational inequality.

For the supercritical disk Λ_m(D)=λ_R(2π/m), the radial principal Robin eigenvalue (source radial branch or direct spectral split). The strictly positive radial eigenfunction J0(k r), 0≤r≤1, yields λ_R(α)=q_test with α=kJ1(k)/J0(k)>0 by boundary derivative (positivity of J1(k) follows J1'(x)>0 on [0,k] and J1(0)=0). To show α<2π/m, bound its numerator above by even truncation j≤4, denominator below by odd truncation j≤5. Define
 L0=Σ_{j=0}^5 (−z)^j/(j!)²,
 U1=(q_test/2) Σ_{j=0}^4 (−z)^j/[j!(j+1)!].
Exact rational arithmetic gives L0>0 and U1/L0<314/93=2(157/50)/m<2π/m. Alternating series estimates valid for z<1. Strict monotonicity of λ_R for positive Robin parameter, justified by positive principal trace and Rayleigh comparison, yields Λ_m(D)>q_test. No numerical Bessel root is used.

## 3. Explicit polynomial and exact ellipse upper bound

Let v=x²+y² on D and
 P(v)=Σ_{j=0}^4 (−339/400)^j v^j/(j!)²,
 Q(v)=(12/25) Σ_{j=0}^4 (−339/400)^j v^j/[j!(j+1)!].
Let u(x,y)=P(v)+x Q(v) and transport ~ u to E by ~ u(s x,y/s)=u(x,y). Its Rayleigh quotient uses unnormalized u, so divide by unchanged ∫_D u². The boundary trace P(1)+x Q(1) on x²+y²=1 is strictly positive, since exact
 P(1)=517817563849/1638400000000 > Q(1)=15533422494747/51200000000000>0.
Interior positivity not needed for an admissible Rayleigh test. Boundary surface cofactor j(θ)=(s^-2 cos²θ+s² sin²θ)^{1/2} is invariant under θ→θ+π, so the odd term x Q(1) integrates to zero on transported boundary. Thus ∫_∂E|~ u|=P(1) L_E, where L_E is its perimeter. Jensen/Cauchy gives 
 (L_E/(2π))²≤(s²+s^-2)/2.
The determinant-one deformation exactly changes bulk gradient energy to s^-2 I_x+s² I_y.

Define scaled norms N=π^-1∫_D u², X=π^-1∫_D(∂_x u)², Y=π^-1∫_D(∂_y u)². Using polar angular means E cos²θ=1/2, E cos⁴θ=3/8, E cos²θ sin²θ=1/8 and odd cross terms vanish, substitution v=r² gives exact one-variable polynomial integrals
 N=∫_0^1 [P²+(v/2)Q²]dv,
 X=∫_0^1 [2v(P')²+Q²+2v QQ'+(3/2)v²(Q')²]dv,
 Y=∫_0^1 [2v(P')²+(1/2)v²(Q')²]dv,
where prime differentiates v. Indeed ∂x u=2xP'+Q+2x²Q', ∂y u=2y P'+2xy Q'. Then
 Λ_m(E)≤[s^-2 X+s² Y+(4π/m)P(1)²(s²+s^-2)/2]/N.
The exact rational integral values are
 N=691263848791243557959338522127/1468006400000000000000000000000 > 47088/100000;
 X=5348094085814851111182137757/10485760000000000000000000000 < 51004/100000;
 Y=30022002500439632038106683599/73400320000000000000000000000 < 40902/100000;
 P(1)<31606/100000.
Substitute these favorable upper/lower bounds and π<22/7, giving a fully rational upper bound U
 U=[s^-2(51004/100000)+s²(40902/100000)+
     (4(22/7)/m)(31606/100000)²(s²+s^-2)/2]/(47088/100000)
 <169/50.
This last strict rational comparison and each coefficient calculation can be replayed by the included Fraction checker. The decimals are not used for proof. Even the generous Jensen perimeter upper and π<22/7 leave a strict gap; no numerical integration, optimized-domain eigenvalue computation, or shape Taylor remainder required.

This proves exact explicit m=1.86 above disk's threshold, axis ratio s²=10609/10000, same-area ellipse with strictly better optimal boundary insulation value. It is independent of the critical-point-only argument and does not assert optimal ellipse, exact global threshold, or a fixed-m local instability. Prior classical π inequality, Bessel series, Robin monotonicity, radial branch and spectral formula credited. The only new named count is the parent disproof; this is a reproducible rational witness strengthening it, with no physical validation claim.
