# Schreiber–Huang–Jiang–Wang deterministic endemic SIR: independent cold audit

Reviewed exact manuscript 10041 bytes, reported SHA f5d060cd61385ab4ee9a8c27aba2e50d16ae46b0388d92672a8c16c115e886d7, titled Schreiber-Huang-Jiang-Wang-Deterministic-Endemic-SIR-AllTimeSteps-Full-GlobalStability-Conjecture-Exact-TwoEntropy-Jensen-LogConcavity-Review-20261228.md. Verdict: PASS mathematics and literal original supercritical deterministic conjecture and QSD concentration corollary. Critical disease-free result is a short prior-derived clarification, not independent novelty. No external acceptance or conclusive priority is established by this review.

## Independent reconstruction

Set q in (0,1), a in (0,q], R=1−S−I, c=q−a, h=c/(1−q). The map maintains nonnegativity of S'=1−q+qS exp(−βI), I'=aI+qS(1−exp(−βI)), R'=qR+cI, and the three sum to one. I>0 persists, and S'>0 from all initial states. Equilibrium requires R*=hI*, S*=1−(1+h)I*, with (1−a)=q[1−(1+h)I*](1−exp(−βI*))/I*. The quotient is β∫_0^1 exp(−βI*u)du strictly decreasing, so the RHS decreases continuously from qβ to zero over the feasible infected interval. Therefore there is exactly one positive equilibrium iff a+qβ>1. Conversely these conditions imply all three equilibrium equations.

Write x=S/S*, y=I/I*, t=βI*>0 and B(y)=(1−exp(−ty))/(1−exp(−t)), E(y)=exp(−t(y−1)), k=q exp(−t). In equilibrium 1−q=(1−k)S*, (1−a)I*=qS*(1−exp(−t)). Define u=kS*, v=(1−a)I*. Then u+v=qS*, and the normalized map is x'=kxE+1−k, y'=ay+(1−a)xB.

Take G(z)=z−1−log z. Separately applying ordinary Jensen to each coordinate, and subtracting V=S*G(x)+I*G(y), gives
ΔV≤u[G(xE)−G(x)]+v[G(xB)−G(x)]−(1−q)S*G(x)−vG(y).
This uses u+v=qS*, not u+v=S*. Identity G(xw)−G(x)=x(w−1)−log w yields exact cancellation x[u(E−1)+v(B−1)]=0 by complementary infection and escape probabilities. Remaining terms:
ΔV≤−(1−q)S*G(x)+v[(ut/v−1)(y−1)+log(y/B(y))].
Now ut/v=t/(exp t−1)=η. Define f(y)=log(y/B(y)). Then f(1)=0 and f'(1)=1−η. Direct differentiation gives
f''(y)=−1/y²+t²/[4 sinh²(ty/2)]<0,
strict by sinh z>z for z>0. Thus the second term is v[f(y)−f'(1)(y−1)]≤0 with equality only at y=1. First strictly negative for x≠1. Every nonfixed state with S,I positive has ΔV<0, with no restriction on β, a, q beyond positivity.

The missing boundary S=0 enters S>0 in one step and remains with I>0. R=0 never causes an undefined entropy because only S,I enter V. With γ=0 equilibrium lies on R=0, and Lyapunov/global stability is relative to X0 as the source specifies. Sublevel sets in the compact simplex stay a positive distance away from S=0,I=0 because G tends to infinity at zero. Monotone entropy values converge; subsequence continuity gives V(z)=V(F(z)); strictness forces z=equilibrium. Unique zero and continuity give arbitrarily small invariant sublevel neighborhoods, establishing Lyapunov stability as well as attraction.

At α≤1 infection obeys I'≤αI−qβI²≤I−qβI² because S≤1−I and 1−e^-βI≤βI. Hence I→0, R'=qR+cI forces R→0. Stability at (1,0) follows by I_n≤I_0 and R_n≤R_0+cI_0/(1−q). This is correct, but critical equality is almost immediate from prior Eq(9.2) and simplex relation (see source details).

## Exact source and priority

Direct published author PDF:
https://schreiber.faculty.ucdavis.edu/wp-content/uploads/sites/568/2021/10/20m1339015.pdf
SIAM J Applied Mathematics 81 (2021) 2195–2217 DOI10.1137/20M1339015.

Printed p2201 Eq(4.1), lines 395–406, matches both updates. Lines 409–412 define exact simplex X and X0 with I>0, not interior requiring R>0. Lines 437–452 define exact α, reproductive number and parameter domain P (μ>0, β>0, γ≥0) and C_P as supercritical parameters with globally stable endemic equilibrium in X0. Theorem 4.1(iii) only establishes a neighborhood of zero recovery and lines 462–464 conjecture small-step stability. Section 6 p2204 lines 654–656 explicitly broadens to all supercritical parameters. Thus the audited argument addresses the full stated deterministic conjecture, not merely the small-step part.

Theorem 5.2(ii), p2203 lines 568–585: any weak QSD limit supported a compact K inside positive S,I and invariant for map (4.1), with convergence to point mass if parameter in C_P. Section 6 p2205 lines 688–689 conjectures concentration always for SIR; now valid by this existing theorem and global attraction. Indeed invariant measures of a globally convergent map supported in X0 must be point mass, applying dominated convergence to bounded continuous test function f∘F^n. At γ=0, positive removed counts can only decrease, natural R=0 class reduces exactly to SIS; use this or Perron interpretation, not claimed full irreducibility. No new rate exponent for supercritical SIR is proved here.

Critical endpoint nuance: printed Theorem 4.1(i) says α<1 and its proof p2211 Eq(9.2) bounds I'≤αI; our quadratic improvement follows directly from S≤1−I and their proof of incidence bound. Source abstract claims R0≤1 death-free convergence, and its own proof §10 p2215 lines 1783–1786 starts with α≤1 and invokes global map stability. The critical endpoint is thus consistent with prior implicit/alluded scope; describe it as explicit elementary demonstration, no new mathematical priority claim.

Fresh independent search exact source ID and author/global stability conjecture, exponential-incidence map, discrete Jensen Lyapunov, and indexed certXiv/AIProofWatch/WRS/LeftToSolve domains did not surface an exact settlement. This is a limited search, not exhaustive specialist archive proof. Earlier discrete SIR paper DOI10.1186/1687-1847-2013-42 directly retrieved full model Eq1 and limit Eq18: explicit bilinear βSI/N with mortality and recruitment, not exponential escape map. Other directly retrieved adjacent work DOI10.1155/2014/249623 and DOI10.1155/2014/472746 studies backward-Euler nonlinear SIRS schemes. Continuous nonlinear incidence entropy approach DOI10.3934/mbe.2004.1.57 is direct prior for classical entropy form, not exact discrete Jensen cancellation. Keeling–Rohani Modeling Infectious Diseases ch2 discusses local eigenvalue stability numerically for a related discrete map, not exact global theorem. No first-resolution guarantee. Clinical and physical epidemic predictions are outside scope.

Overall PASS. No edits to manuscript, no public action.
