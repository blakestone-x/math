# Exact minimum five states for persistent late relative-entropy nonconvexity and DV activity nonmonotonicity

AI-assisted companion dated 27 December 2026. Two distinct-proof internal mathematical audits passed; priority provisional. This is the same Polettini–Esposito/Maes source program as the preceding 16-state counterexample and the N≤4 affine/sector affirmative companion (corrected editorial exact15761B SHA256 6bdf32fb066a49aa90b4ce6f31b48258538ee50cce0a6e2f6fa7b47987f18472). The latter supplies the general lower bound N≥5, subject to its independent audits. Here we give a fully certified five-state strictly positive rational-rate counterexample, for *both* quantities on each generic fixed trajectory, proving the exact minimum conditional only on that lower-bound theorem. This replaces the preceding upper bound N≤16, not another named count. Literal source Polettini–Esposito PRE88 012112 (2013), arXiv:1304.6262, §III.B universal late-time recovery question, Appendix A previous three-state complex K2 numerical observation; Maes–Netočný–Wynants arXiv:1102.2690 ThmIII.1 strict sufficient condition and §IV.A transient four-state prior, not disproved. Prior complex-mode Fisher matrix criterion credited; quadratic sign calculation here written directly. Conventional source/author/status search for persistent 5-state counterexample and broad live repo checks did not find matching theorem; priority provisional. Same no physical/hardware inference.

## 1. Exact rational chain and theorem

Use states j=0,...,4 with cyclic indices and r=(5,1,5,1,10). Let π_j=(1/r_j)/Z, Z=Σ_j1/r_j=5/2, so π=(2,10,2,10,1)/25. Define the Markov generator on functions
\[
 Lg(j)=r_j[g(j-1)-g(j)]+\eta\left[\sum_k\pi_k g(k)-g(j)\right],\qquad
 \eta=1/1000.
\tag{1}
\]
Every off-diagonal rate is positive rational, at least 1/25000. The unrefreshed directed cycle has stationary flow π_j r_j=1/Z; refresh preserves π. With stationary inner product ⟨f,g⟩=Σπ f g, adjoint L* acts with forward shift j→j+1 at rate r_j plus same refresh. This orientation is important: density x=p/π−1 evolves by A=L*. The centered subspace is invariant; denote A_0=L*_0 before refresh and B_0=−(L_0+L*_0)/2>0 there. Then A=A_0−ηI, B=B_0+ηI on centered subspace.

The theorem: A has an isolated simple dominant nonreal conjugate pair −a_η±iω, and for every initial law with nonzero spectral projection onto its real plane, the exact relative entropy H(p_t)=Σp_t log(p_t/π) and DV occupation rate I(p_t)=−inf_{h>0}Σ p_t(j)(Lh)(j)/h(j) both have repeated strict sign reversals respectively of H'' and I' on intervals arbitrarily late. The quantity H itself decreases as usual. Nonzero pair projection is open dense in probability simplex, including strictly positive laws arbitrarily near π; all statements hold for fixed law and fixed chain. Strict margins also imply an open set of generators in full positive-rate space. Together with N≤4 theorem this gives minimum N=5 for such persistent behavior for either quantity individually and both simultaneously.

## 2. Exact eigenvalue isolation

For A_0 eigenfunction f satisfying A_0 f=λ f,
\[
 f_{j+1}=(1+\lambda/r_j)f_j.
\tag{2}
\]
Periodic closure requires product_j(λ+r_j)=product_j r_j. The roots are λ=0 and roots of
\[
 P(\lambda)=\lambda^4+22\lambda^3+166\lambda^2+520\lambda+625.
\tag{3}
\]
This follows by expanding (λ+5)^2(λ+1)^2(λ+10)−250=λP(λ). Every root gives actual eigenvector by f_0=1 and (2); for λ≠0 stationary mean Σπ_j f_j=0 from ⟨1,A_0 f⟩=0. The real and imaginary parts for nonreal root independent because otherwise a real eigenvector would have nonreal eigenvalue.

Let z_0=(-2799855+1362158i)/10^6, radius 10^−6. Exact outward rational intervals (checker below) prove
\[
 |P(z_0)|<3\cdot10^{-5},\quad |P'(z_0)|>77,\quad
 |P''(z_0)/2|<48,\quad |P'''(z_0)/6|<13.
\]
Taylor polynomial on circle of radius ε=10^−6: total constant and degree≥2 terms ≤3×10^−5+48ε²+13ε³+ε⁴<77ε. Rouché with linear P'(z_0)(z−z_0) proves exactly one root counting multiplicity in disk; conjugate root in disjoint conjugate disk. Hence simple and nonreal. Exact real signs P(−6.535)<0<P(−6.534), P(−9.866)>0>P(−9.865) isolate two other roots in disjoint real intervals. Degree four ensures exhaustive and all simple. Thus dominant pair λ=−a+iω satisfies
\[
 2.799854<a<2.799856,\quad 1.362157<\omega<1.362159.
\tag{4}
\]
The two other eigenvalues are real below −6.534. Refresh shifts every nonzero eigenvalue by −η, preserving eigenfunctions, so a_η=a+η and the pair remains strictly dominant and simple.

## 3. Exact two-metric anisotropy criterion

For real density x near 0 and y=A x, the analytic variational argument in preceding companions (included here for exact scope) gives
\[
 H=\tfrac12\langle x,x\rangle+O(\|x\|^3),\qquad
 I=\tfrac14\langle y,B^{-1}y\rangle+O(\|x\|^3).
\tag{5}
\]
Indeed for h=e^v centered the variational objective is strictly concave in v for positive p, has Hessian −2B invertible at stationary point x=v=0, and analytic implicit maximizer v=−B^-1 A x/2+O(x²). Strict concavity yields global maximum; Taylor substitution (5). Along bounded linear flow time derivatives first/second preserve cubic error by analyticity.

For eigenvector f complex, set (using its actual stationary metric)
N_E=Σπ_i|f_i|², S_E=Σπ_i f_i², N_D(η)=⟨f,B^-1 f⟩ with complex Hermitian extension, and S_D(η)=Σπ_i f_i(B^-1 f)_i bilinear no conjugation. For a generic trajectory leading x(t)=Re(z f e^{μt})+o(e^−a_ηt), μ=−a_η+iω and complex z≠0. Faster terms and their derivatives exponentially small by explicit isolated spectrum. Since ||Re(w f)||²=(|w|²N_E+Re(w² S_E))/2, twice differentiating leading entropy yields
\[
 H''(p_t)=e^{-2a_\eta t}|z|^2\big[
 a_\eta^2 N_E+\Re(\mu^2 e^{2i(\omega t+\arg z)} S_E)\big]
 +o(e^{-2a_\eta t}).
\tag{6}
\]
For DV apply same norm identity in B^-1 metric to y=Re(z μ f e^{μt}), then differentiate once:
\[
 I'(p_t)=\tfrac14 e^{-2a_\eta t}|z|^2\big[
 -a_\eta |\mu|^2 N_D(\eta)+
 \Re(\mu^3 e^{2i(\omega t+\arg z)} S_D(\eta))\big]
 +o(e^{-2a_\eta t}).
\tag{7}
\]
Therefore the strict conditions for both signs of the corresponding quantities are
\[
 |S_E|/N_E>a_\eta^2/(a_\eta^2+\omega^2),\qquad
 |S_D(\eta)|/N_D(\eta)>a_\eta/\sqrt{a_\eta^2+\omega^2}.
\tag{8}
\]
The two thresholds differ: DV first derivative uses the *square root* of entropy's second derivative threshold. In each case strict amplitude larger than absolute mean produces positive and negative open phase intervals, and the o-small error then preserves signs at all sufficiently late repeats. The signs of the two quantities need not be synchronized. This is equivalent to the earlier real-plane quadratic indefinite criterion, expressed in eigenfunction moments to allow exact certification.

## 4. Exact interval certificate of the inequalities

All computations use unnormalized weights w_j=1/r_j instead of π_j, which multiply both numerator and denominator ratios by same positive Z. Compute f from f_0=1, recurrence (2) one step per j=0,...,3. For entropy let N_E^u=Σ|f_j|²/r_j, S_E^u=Σ f_j²/r_j.

For DV at η=0, solve B_0 g=f. Since B_0 g(j)=r_j[2g_j−g_{j-1}−g_{j+1}]/2, write u_j=f_j/r_j and differences d_j=g_j−g_{j-1}. Then d_{j+1}=d_j−2u_j. Exact constructive solution: start provisional d_0=0, recursively generate d_1,...,d_4, subtract their common mean (over all five d's), set g_0=0 and g_j=g_{j−1}+d_j for 1≤j≤4. Sum d_j=0 ensures cyclic closure for g; Σu_j=0, because centered eigenvector, ensures last difference equation d_0=d_4−2u_4. Thus B_0 g=f exactly; possible weighted-mean adjustment of g has no effect on ⟨f,g⟩ or bilinear Σπ f g by centered f. Set N_D^u=Re Σ \bar f_j g_j/r_j, S_D^u=Σ f_j g_j/r_j. Their exact ratios equal stationary metric ratios. N_D^u positive real (B_0^-1 positive).

Using the enclosing root box with endpoints from (4) and these explicit polynomial/linear recurrences, fixed-point outward rounded rational arithmetic produces the following enclosing intervals (listed here widened further to finite decimal rationals):
\[
 1.2925147<N_E^u<1.2925236,\qquad
 1.1339462<|S_E^u|^2<1.1339709,
\]
\[
 .9540478<N_D^u<.9540649,\qquad
 .7510988<|S_D^u|^2<.7511405.
\tag{9}
\]
Each lower/upper number displayed is a rational, not a statistical confidence bound. In particular exact rational comparison gives
\[
 |S_E^u|/N_E^u>82/100,\qquad
 |S_D^u|/N_D^u>181/200=.905. \tag{10}
\]
For first, square both positive sides: 1.1339462 > (.82)^2 (1.2925236)^2. For second, .7510988 > (.905)^2 (.9540649)^2. The refreshed a_eta in (4) gives
\[
 19 a_\eta^2<81\omega^2,\qquad
 a_\eta^2/(a_\eta^2+\omega^2)<81/100,\quad
 a_\eta/\sqrt{a_\eta^2+\omega^2}<9/10. \tag{11}
\]
Exact intervals for left and right in first comparison are [149.05087,149.05110] and [150.29320,150.29365] respectively (widened from output). This proves entropy (8) immediately, independent of refresh change in B.

For DV after refresh, bound loss rigorously instead of recomputing inverse. For arbitrary centered complex q, stationary variance identity gives ||q||²=(1/2)Σπ_iπ_j |q_i−q_j|². On the undirected 5-cycle every pair can be connected by path length at most two, so Cauchy–Schwarz along shortest path gives |q_i−q_j|²≤2Σ_cycle |q_{j+1}−q_j|². Weighted pair average then ||q||²≤Σ_cycle |q_{j+1}−q_j|². The Dirichlet form of B_0 is (1/(2Z))Σ_cycle |q_{j+1}−q_j|² with Z=5/2. Hence λ_min(B_0)≥1/5 on centered space. Since refresh adds ηI, elementary scalar spectral bounds give
\[
 0\le B_0^{-1}-B^{-1}\le \eta/\lambda_{\min}(B_0)\,B_0^{-1}
 \le(1/200) B_0^{-1}.
\]
(Actually strict scalar loss <1/200, unnecessary.) For real symmetric positive semidefinite operator D, any complex q satisfies |bilinear(q,Dq)|≤Hermitian(q,Dq), by real eigenbasis and triangle inequality. Thus N_D(η)≤N_D(0) and
\[
 |S_D(\eta)|\ge |S_D(0)|-\tfrac1{200}N_D(0),
 \quad |S_D(\eta)|/N_D(\eta)>.905-.005=.900.
\]
This strictly exceeds square-root threshold in (11), proving second part of (8). All quantities concern fixed positive η=1/1000, not an asymptotic unquantified perturbation.

## 5. Reproducible exact certificate, rational arithmetic details

Standalone checker frozen separately:
Polettini-Esposito-Maes-FiveState-Minimal-Persistent-DV-Entropy-Exact-BigInt-Interval-Certificate-20261227.js, 3622B SHA256 44b1cc984aa06f97da3565a59d6b34d8ed534acd3a34a9d7203998c814630c92. It uses only BigInt integer comparisons for all decisions; output conversion to Number solely readable display, no floating-point root solving or sign tests. Fixed scale S=10^15; interval [l,u] stored as integers representing endpoints l/S,u/S. Rational insertion uses floor/ceil division (correct for negative integers); addition/subtraction exact; multiplication takes min/max of four endpoint products then divides by S rounding outward; squared intervals include 0 minimum when crossing; positive integer division rounds endpoints outward. Complex operations use standard component arithmetic. Thus induction proves every arithmetic interval contains the exact result for arbitrary λ in isolating box. Rouché center bounds by squared modulus exact comparisons, real sign brackets via Horner evaluation exact, and (10),(11) checked via squared inequalities exact; no need irrational square-root computation.

Mathematical Rouché inequality itself is explicitly given in §2. The code proves |P(center)|²<9/10^10, |P'|²>77², |P''/2|²<48², |P'''/6|²<13², and signs on bracket endpoints. This certificate has been replayed in hosted exact BigInt JS. Output intervals (nearest decimal display; widened exact bounds in (9),(11) above) were:
NE [1.292514723322323,1.292523554975472];
absSE2 [1.133946235184984,1.133970858734549];
ND [0.954047820735706,0.954064805004167];
absSD2 [0.751098810600289,0.751140413368159];
leftThreshold [149.050879457004,149.051092321984];
rightThreshold [150.29320710456898,150.293648443761];
realRootSigns [−1,+1,+1,−1]; pass true.
An independent reviewer may reproduce the inequalities directly from recurrences using any rational interval implementation or replay the exact checker. This is a finite exact arithmetic certificate, not a Lean claim. The source-specific upper state bound is rigorous conditional on this replay; the lower-bound and minimum use the separate N≤4 theorem.

## 6. Genericity, robust scope

Strict dominance after refresh means pair spectral projection nonzero is complement of proper linear kernel in centered initial state coordinates, open dense in probability simplex. Any small multiple of either real/imag eigenvector plus stationary density yields positive examples. Because all rates strictly positive, simple nonreal pair and strict spectral gap and both sign-margin forms persist under sufficiently small arbitrary generator perturbations (π and B continuous, eigenvectors via isolated spectral projection), not merely cyclic-preserving changes. Each fixed such chain has open phase windows with positive and negative H'', I' recurring arbitrarily late by (6),(7). No assertion that entropy itself increases, that signs synchronized, or that every initial nonstationary density exhibits reversals (the real-mode-only exceptional linear subspace need not). Exact minimum of number of states for existence is 5 once lower theorem verified; no claim minimum number of edges or largest magnitude. Source earlier transients exactly credited and no contradiction of sufficient positivity condition. No public edits.
