# Mixed supersymmetric Brownian disorder with infinite-activity positive Lévy absorbers: sharp low-energy logarithmic IDS scale

Internally audited theorem, 28 December 2026; two independent cold mathematical/source reviews and director reconstruction passed. No empirical, device or hardware claim. Sharp order of negative logarithm, including the slowly varying scale, not its exact leading coefficient. No negative-potential or all-Lévy classification.

## 1. Exact primary source and novelty scope

Aurélien Grabsch, Christophe Texier and Yves Tourigny, *One-dimensional disordered quantum mechanics and Sinai diffusion with random absorbers*, arXiv:1310.6519 (unversioned abstract current, Oct 24 2013; J. Stat. Phys. 155 (2014)), https://arxiv.org/abs/1310.6519 and https://arxiv.org/pdf/1310.6519. Their Eq. (1.6) p3 is H=−∂²+φ²+φ′+κ, with independent Brownian superpotential primitive Φ(x)=sqrt(g) B(x)+μg x, g>0, and κ=dK/dx. Eqs. (1.8)–(1.10) explicitly give the conjugation/factorization and zero mode e^Φ. Their Eq. (1.12) defines complex Lyapunov exponent and integrated density of states per unit length, Eq. (1.13) its Laplace spectral return transform. They solve finite Lévy measure compound-Poisson positive absorbers and obtain N(E) of power exponent sqrt(μ²+2ρ/g). Section 7.1 pp35–36, extracted lines2732–2748, explicitly identifies positive infinite-Lévy-measure absorption as an interesting further analysis; lines2763–2770 ask more general Lévy spectral density. Appendix A describes stable and gamma subordinators. We answer the positive subordinator regularly varying Laplace exponent index α∈(0,1) regime at sharp logarithmic IDS scale, not all infinite Lévy measures (gamma α=0 separate, drift or index1 separate), not signed Lévy noise or density derivative asymptotic.

Important prior: Shinichi Kotani, *On asymptotic behaviour of the spectra of a one-dimensional Hamiltonian with a certain random coefficient*, Publ. RIMS Kyoto Univ. 12 (1976), 447–492, cited as source ref36, treated scalar positive Lévy potential without independent Brownian supersymmetric noise. Comtet–Texier–Tourigny, *Supersymmetric quantum mechanics with Lévy disorder in one dimension*, arXiv:1105.5506 / J. Stat. Phys. 145 (2011), concerns a Lévy superpotential alone, not our mixed model. Author Texier's direct research page https://www.lptms.universite-paris-saclay.fr/christophe_texier/recherche/some-properties-of-the-one-dimensional-schrodinger-operator-with-random-potential/susy-breaking-by-a-random-potential/ distinguishes scalar and supersymmetric cases, gives singular Lévy low-energy exponent 1/[2(1−α)] in the prior Lévy superpotential regime. Source Eq. (7.2) and accompanying discussion credit Texier–Hagendorf lognormal Dirichlet ground-state rare wells and Le Doussal rare-event reasoning for finite-rate absorbers. We do not claim first use of Lifshitz bracketing, Cameron–Martin shift, Potter bounds or subordinator Laplace tails. New mechanism is a shrinking logarithmic Brownian well with finite gradient energy order 1/w, independently coupled to small weighted Lévy mass, matching an elementary short-box comparison even for arbitrary slowly varying factors.

Live indexed repo blakestone-x/math main 8fa5f511cd3e14d9fcee8f26d149d6b521133973 (returned default-branch commit on broad search) checked exact 1310.6519 and author names, both zero. Conventional direct primary and author-page queries for mixed supersymmetric Brownian stable/Lévy absorber IDS returned Grabsch et al source and prior scalar/superpotential-only studies, no matching mixed theorem. Indexed WRS, Diderot, AIProofWatch, Evidence Press, certXiv, Hexagon, LTS and Zenodo source-ID/title searches no matching result; Direct live WRS (13,837 versions/100,595 pages), Diderot (330 papers) and Luminary (804 papers) exact source ID/author/title terms no matching records as checked 28 December 2026; no exact competing mixed theorem identified, priority remains provisional. Source direct publisher identity and references should be reconfirmed; no settled priority claim.

## 2. The theorem

Let Φ be a two-sided Brownian motion with deterministic drift b=μg and variance parameter g>0, and let K be independent, a stationary independently scattered positive random locally finite measure on R (the increment measure of a two-sided non-killed subordinator), with Laplace exponent ψ:
E exp(−s K(I))=exp(−|I| ψ(s)) for s≥0 and deterministic bounded interval I. Assume ψ(s) is regularly varying at infinity with index α∈(0,1). No first moment or tail condition on large jumps. This assumption excludes positive deterministic drift in K, since that would have index1. Define s_E for sufficiently small E>0 uniquely by
                  ψ(s_E)/s_E=E,
and w_E=ψ(s_E)^−1/2. Strict decrease and continuity of ψ(s)/s for s>0 follow from nonzero Lévy measure and the expression ∫(1−e^−sy)/s m(dy); it decreases to zero at infinity by RV α<1, so sufficiently small E have unique s_E→∞. In particular w_E is regularly varying at E↓0 with positive index ζ=α/[2(1−α)].

Define the nonnegative random Hamiltonian by the factorized weighted forms specified below, agreeing with source H as distributions in the standard supersymmetric gauge. Its deterministic integrated density of states N(E) per unit length obeys
                exp(−C/w_E) ≤ N(E) ≤ exp(−c/w_E)
for all sufficiently small E>0, with c,C strictly positive fixed constants depending on g,b and ψ. Equivalently
                −log N(E) ≍ sqrt(ψ(s_E)).
For ψ(s)=a s^α exactly, a>0, s_E=(a/E)^{1/(1−α)} and 1/w_E=a^{1/[2(1−α)]} E^{−α/[2(1−α)]}; thus stretched exponent ζ. This is a stronger logarithmic order than log-log exponent alone; slowly varying corrections are fixed by the displayed implicit scale. No asymptotic leading multiplicative constant in −log N(E) asserted.

For the averaged spectral heat transform P(t)=∫_{[0,∞)}e^−tE dN(E), corresponding to the source Eq. (1.13) in spectral form, define E_t for large t by t E_t=1/w_{E_t}, or any asymptotically equivalent monotone inverse. Then −log P(t) ≍ t E_t, a regularly varying scale of index ζ/(1+ζ)=α/(2−α). For stable ψ it gives exp[−Θ(t^{α/(2−α)})]. This is the spectral Laplace transform, no additional quenched survival or propagator assertion.

## 3. Rigorous finite interval definition and bracketing

On bounded interval J, work in Hilbert space L²(J,e^{2Φ} dx), variable f. Form
  q_J(f)=∫_J e^{2Φ}|f′|² dx + ∫_J e^{2Φ}|f|² dK.
Take domain H_0^1(J) for Dirichlet or H^1(J) for natural (weighted Neumann) boundary condition. On compact J, Φ continuous and K finite a.s. Weight bounded above/below by positive random constants; H^1 embeds continuously into C on compact intervals, so measure term finite and continuous in H^1 norm. Both forms nonnegative and closed (q+Hilbert norm equivalent to H^1 norm, lower from derivative term), compact embedding gives compact resolvent. Multiply f by e^Φ to identify with physical L²(dx). For smooth Φ and smooth measure density κ, derivative term becomes ∫|u′−Φ′u|² dx and interior differential expression −u″+(Φ′²+Φ″+κ)u, precisely source sign. For Brownian Φ this gauge defines the factorized operator without separately multiplying distributions Φ′². It is also the local form closure obtained by uniform approximation of continuous primitive Φ on bounded intervals, since weights converge uniformly and stay positive, and K finite. One may take the full-line nonnegative Friedrichs form closure on compactly supported weighted H^1 functions; only the finite-volume restrictions and bracketing are used here. Adding any constant to Φ multiplies both form and norm by the same positive factor and does not change eigenvalues.

Let D_J(E), M_J(E) denote eigenvalue counts ≤E for the Dirichlet and natural boundary forms, respectively, including multiplicities. Minimax gives D≤M≤D+2 because H_0^1 has codimension2 in H^1. On an interval split into boxes, glue Dirichlet domains by zero boundary values for a subspace of the original form; relax continuity and boundary constraints into direct sum of H^1 boxes for a larger domain. K has no atoms at deterministic endpoints a.s.; even if there were a single endpoint, take half-open measure intervals and the same direct integrals, but not needed here. Thus Σ D_box ≤ D_full ≤ Σ M_box. The random box counts of fixed deterministic length are iid since increments of Φ, K independent across disjoint interiors and the additive offset of Φ irrelevant.

For every box length l≤L_0 fixed, dropping nonnegative K and comparing weight min/max by minimax gives natural eigenvalues λ_j≥e^{−2 osc_J Φ}(π j/l)^2 for j=0,1,... . Hence
         M_J(E)≤1+(l/π) sqrt(E) exp(osc_J Φ).
Brownian oscillation over bounded interval with drift has all fixed exponential moments, uniformly bounded for l≤L_0, by Gaussian reflection bound. Thus counts have finite expectations and finite moments; all bracketing limits legitimate.

For clarity, the IDS exists directly by counts. On integer interval [0,n], for each fixed integer box length k, SLLN for the iid counts on successive k-boxes, and remainder bound, give
 E D_[0,k](E)/k ≤ liminf_n D_[0,n](E)/n ≤ limsup_n D_[0,n](E)/n ≤ E M_[0,k](E)/k
almost surely for each fixed E, simultaneously countably many k. Remainder ≤1+k sqrt(E) exp(osc of enclosing k-box)/π yields remainder/n→0 a.s. by a finite second moment and BC. Upper and lower deterministic approximants differ by ≤2/k; therefore limsup and liminf agree, and their common value deterministic. Expected counts converge likewise by bounds and uniform remainder expectation. For any real l>0, the same expected bracketing (floor n/l boxes) then yields
               E D_[0,l](E)/l ≤ N(E) ≤ E M_[0,l](E)/l.
This suffices for energy-dependent deterministic box lengths in later estimates. The standard right-continuous IDS convention can be achieved by taking right limits of this monotone function; bounds proved for every E with fixed scale survive, since s_E continuous. The almost-sure statement at continuity E is enough to identify spectral measure. At l=1 the count bound above gives N(E)≤C(1+sqrt E), proving high-energy integrability against e^−tE. No arbitrary formal differential products or unproven boundary conditions are needed.

## 4. Upper bound: short good boxes force tiny absorber mass

Abbreviate w=w_E and s=s_E. Use natural boundary box J of length w. Since w→0 and Φ drift fixed, Brownian reflection gives P(osc_J Φ>1)≤C exp(−c/w). On this bad event the expected eigen count is bounded using previous estimate and Cauchy–Schwarz:
  E[M_J(E);osc>1] ≤ P(bad)+(w/π) sqrt E (E exp(2 osc_J Φ))^{1/2} P(bad)^{1/2}
                         ≤C exp(−c′/w).
Here E denotes expectation where in front of brackets; the energy E>0 is the scalar in sqrt E. This bound controls counts, not just probability of a bad box.

On good event osc≤1, subtract constant from Φ to normalize 0≤Φ≤1. If an eigenvalue≤E exists, take real normalized eigenfunction f, ∫e^{2Φ}f²=1, q≤E. Then ∫f²≥e^−2, so some x has |f(x)|≥e^−1/√w. For every y, |f(y)−f(x)|≤√w ||f′||₂≤√(wE). Since Ew²→0, uniformly |f(y)|≥c/√w for small E. Consequently ∫e^{2Φ}|f|² dK≥c² K(J)/w and thus K(J)≤C_1 Ew. Good-box eigen count is at most1 for small E by natural nonconstant eigenvalue lower bound e^−2(π/w)^2>E.

Chernoff using subordinator exponent:
 P(K(J)≤C_1 E w) ≤ exp(−w[ψ(t)−C_1 E t]).
Choose fixed small a_0>0 with a_0^α>4 C_1 a_0, and t=a_0 s. By RV, ψ(a_0 s)≥(a_0^α/2)ψ(s) for small E; E s=ψ(s), so bracket≥(a_0^α/4) ψ(s). This gives exp(−c w ψ(s))=exp(−c/w). Hence E M_J(E)≤C exp(−c/w). Divide by w through IDS bracketing and absorb polynomial prefactor (log1/w=o(1/w)), proving asserted upper.

## 5. Lower bound: a logarithmic superpotential well at shrinking length

A tent profile of depth log1/E over width w would lose extra logarithmic factors. Instead choose δ with 0<δ<ζ and let T=w E^−δ→0. Choose large fixed γ satisfying 2γ(α−ε)>1 for some ε∈(0,α), and δ(2γ+1)>1+2ζ. On J=[−T,T], define deterministic profile
            φ_w(x)=−γ log(1+|x|/w).
It is absolutely continuous with ∫_J |φ_w′|² dx≤2γ²/w. Let χ be a smooth cutoff, 0≤χ≤1, equal1 on |x|≤T/2, vanishing at endpoints, |χ′|≤C/T. It is admissible Dirichlet variable f=χ.

Let B event |Φ(x)−Φ(−T)−(φ_w(x)−φ_w(−T))|≤1 for all x∈J. We may shift Φ by its starting constant and by φ_w(−T) for comparisons, so on B the weight is between e^−2 and e² times e^{2φ_w}. Cameron–Martin lower: relative Brownian increment target h(x)=φ_w(x)−φ_w(−T)−b(x+T), starts at0, CM squared norm for variance g at most C_g(1/w+b²T)≤C/w. For centered Brownian path event A=sup_{J} |sqrt(g)(B(x)−B(−T))|≤1, P(A)→1 since T→0. Cameron–Martin formula and Jensen on A yield target tube probability ≥P(A) exp(−½||h||_CM²), because the Gaussian stochastic linear functional has conditional mean zero by symmetry of A under sign reversal (integrable). Therefore P(B)≥c exp(−C/w). This does not require differentiability of stochastic Φ.

On B, trial norm ∫e^{2Φ}χ²≥c_0 w by central |x|≤w, after cancelling constant shift. Derivative numerator ∫e^{2Φ}|χ′|²≤C T^−1 (T/w)^−2γ (cutoff varies only |x|≥T/2). Its quotient ≤C w^−2 (T/w)^−(2γ+1)=C w^−2 E^{δ(2γ+1)}=o(E) by w RV exponent ζ and strict γ choice. Thus kinetic energy ≤E/2 for small E. Potential numerator ≤C X where
                       X=∫_J e^{2φ_w(x)} K(dx).
It suffices for X≤c_2 Ew with fixed small c_2>0 to ensure Rayleigh quotient≤E. This event independent of B since X deterministic profile functional of K.

For deterministic bounded nonnegative measurable v on bounded J, independent increments and approximation by simple functions (or Lévy Laplace functional) give
 E exp(−t∫v dK)=exp(−∫_J ψ(tv(x))dx).
Here v=e^{2φ_w}=(1+|x|/w)^−2γ. Put Ψ(t)=∫_J ψ(t v(x)) dx. For any t≥s sufficiently large and region tv≥S0 (fixed sufficiently large), Potter bound for RV ψ gives ψ(tv)≤C ψ(t) v^{α−ε} (since v≤1 and both arguments≥S0). Integrate over whole line to get contribution ≤Cγ w ψ(t), using 2γ(α−ε)>1. On complement tv<S0, use ψ(tv)≤ψ(S0) regardless small-argument behavior or infinite first moment. Total contribution ≤2Tψ(S0)≤o(w ψ(s)) because T/w=E^−δ and ψ(s)=w^−2 RV exponent −2ζ at E↓0, δ<ζ. Hence Ψ(t)≤C_3 w ψ(t) uniformly t≥s, E small.

For a nonnegative random X and t,x>0 one has E e^−tX ≤P(X≤x)+e^−tx. Set x=c_2 Ew, t=A_0 s with fixed sufficiently large A_0. Since ψ(A_0 s)≤2 A_0^α ψ(s) eventually, choose A_0 such that c_2 A_0>4 C_3 A_0^α. Then tx=c_2 A_0 w ψ(s)≥2 Ψ(t) and tx also grows like 1/w. In fact Ψ(t)≥c w ψ(s) by |x|≤w and RV at fixed v>0; but not needed: tx−Ψ(t)≥tx/2→∞. Therefore
  P(X≤c_2 Ew) ≥exp(−Ψ(t))−exp(−tx)≥(1/2)exp(−Ψ(t))≥(1/2) exp(−C/w).
No assumption on large subordinator jumps or inverse tail formula used.

Independence gives P(B and low X)≥c exp(−C/w). On this event λ_1^D(J)≤E; D_J(E)≥1. IDS bracketing N(E)≥(2T)^−1 c exp(−C/w). Since log T=o(1/w), absorb prefactor. This matches upper. Essential point: logarithmic tails achieve arbitrary boundary depth while ∫|φ′|² stays O(1/w) and weighted α-mass stays O(w); a single fixed-width tent would produce spurious logs.

## 6. Spectral heat transform

R(E)=1/w_E is decreasing continuous at small E, tends ∞ and RV with index −ζ. For large t choose unique E_t small with t E_t=R(E_t), by opposite monotonicities. Asymptotic inverse RV yields tE_t RV index ζ/(1+ζ). N(0)=0 by upper bound and monotonicity. Integration by parts justified by polynomial N(E) bound:
                 P(t)=t∫_0^∞ e^−tE N(E)dE.
Lower P(t)≥e^−tE_t N(E_t)≥exp(−C′ tE_t) by original Stieltjes integral. Upper: on [0,E_t], N(E)≤N(E_t)≤exp(−c tE_t), giving contribution ≤exp(−c tE_t). On [E_t,∞), use N(E)≤C(1+√E) so contribution ≤C′ exp(−tE_t/2) for t≥1 (split e^−tE into two halves, integrate remaining polynomial). Thus −log P(t)≍tE_t. For stable law exact ζ gives α/(2−α). Interpreted only as spectral heat density/annealed return transform per source; no claim density N′ exists or has exact asymptotic, no quenched path theorem.

## 7. Boundaries and integrity

φ and K independent essential to lower joint cost. g>0 fixed (no uniform g→0). Drift b arbitrary finite fixed, harmless in CM and Gaussian tails. α∈(0,1) required for both sublinear ψ and positive ζ; includes all stable and slowly varying modifications in small jump intensity. Gamma logarithmic ψ, finite activity, positive deterministic absorber drift, signed jumps, and exact leading constant not resolved here. A priori infinite total Lévy activity remains positive finite measure on each bounded interval by subordinator integrability, so all finite-domain arguments apply. Source broad open question addressed in this explicit substantive regime, not a full statement for every Lévy process. Two independent cold source and mathematical audits passed, including rigorous finite-form operator comparison; external review remains provisional.
## Complementary logarithmically doubling class

[Gamma and log-doubling positive absorbers](LogDoubling-Gamma.md) establishes sharp log-scale bounds in a distinct class, including the source's gamma example and logarithmic exponent 3/2 for the spectral tail and heat transform. Two independent cold audits passed. Full slowly varying and signed cases remain outside the claim.
