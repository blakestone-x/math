# Optimal qubit reset fidelity under energy-constrained thermal Lindblad driving: exact proof of Vu–Saito's quench conjecture and general bath classification

**Review status:** Independent internal mathematical audits passed. Original frozen source SHA256 `f586968c4f06c257bd2a53c4ae1d82af48c371caa770b7ee690ac797a87a1a10`. No external peer review or settled priority.
Independently internally audited theorem, December 26 2026. Primary Tan Van Vu and Keiji Saito, *Finite-Time Quantum Landauer Principle and Quantum Coherence*, Phys. Rev. Lett.128 (2022)010602, DOI10.1103/PhysRevLett.128.010602, arXiv2106.05743v3 https://arxiv.org/pdf/2106.05743 p3 Eq11, p4 after Fig1, explicitly conjecture immediate quench to final maximum energy gap and relaxation optimizes erasure reliability from maximally mixed initial state. Their numerical controls have βε∈[0.4,10] and θ∈[−π,π], α=0.2. We give a rigorous global all-coherent-control proof and more general exact criterion when maximal allowed gap is optimal. This concerns their weak-coupling time-local model, not arbitrary non-Markovian reset or lab hardware. No rate of external peer acceptance.

## 1. Exact model
Fix inverse temperature β>0. Allowed energy gap ε in compact interval [E_-,E_+] with 0<E_-≤E_+<∞. Let \(s(\epsilon)=\tanh(\beta\epsilon/2)\); let Γ(ε)>0 be a continuous total population relaxation rate. Instantaneously choose any measurable field orientation n(t)∈S² and gap ε(t), governing H=(ε/2)n·σ. Jump operators in the instantaneous eigenbasis are \(L_\downarrow=\sqrt{\Gamma(\epsilon)(1+s(\epsilon))/2}\,|g\rangle\langle e|\) and \(L_\uparrow=\sqrt{\Gamma(\epsilon)(1-s(\epsilon))/2}\,|e\rangle\langle g|\), where g is the ground state with Bloch vector −n. Then their rate ratio is e^{-βε}. Optionally add nonnegative locally integrable pure dephasing (or stipulate a well-posed absolutely continuous evolution) along n, or an arbitrary integrable Hamiltonian commutator preserving the same dissipative rates; their radial contribution is nonpositive or zero. The original source has Γ(ε)=αε coth(βε/2), no dephasing and n=(sin θ,0,cos θ); indeed ε gap, rates αε(N+1) and αεN with N=(e^{βε}−1)^−1, difference αε. Thus this general class exactly includes Eq11 and the source bounded gap constraint. We may fix desired final pure target |g_*⟩ with Bloch vector g_*, and β>0; initial state ρ0=I/2. The source uses squared Uhlmann fidelity which for pure target equals \(F=\langle g_*|\rho(T)|g_*\rangle\). All claims are mathematical optimization under stipulated instantaneous generator. Endpoint jumps in H are permitted as in source's proposed quench; if smooth controls required, take supremum via ramps.

## 2. All-coherent-control optimality by scalar comparison
Write \(\rho=(I+r\cdot\sigma)/2\) with Bloch vector r∈R³, \(|r|\le1\), and g=−n. Standard direct 2×2 dissipator computation gives
 \[
 \dot r=\epsilon n\times r-
 \Gamma\left[(r\cdot g-s)g+\tfrac12(r-(r\cdot g)g)\right].
 \tag{1}
 \]
First term is Hamiltonian rotation, longitudinal population r·g relaxes at Γ toward s, transverse coherences decay at Γ/2. Pure dephasing adds −d(t)(r−(r·g)g) with d≥0 and thus cannot increase the radius speed. Additional Hamiltonian rotation is perpendicular r and has no radial effect. For R=|r|>0 and c=(r·g)/R∈[−1,1],
 \[
 \dot R\le \Gamma(\epsilon)\left[s(\epsilon)c-\frac R2(1+c^2)\right],
 \tag{2}
 \]
with equality in original source model. This follows by dotting (1) with r/R. The map R(t) is absolutely continuous, and on zero set R=0 its derivative is zero a.e.; (2) may be bounded there by max Γs≥0. Alternatively upper Dini derivative at zero ≤Γs directly.

Put s_+=s(E_+), and continuous Lipschitz envelope on real r
 \[
 G(r)=\max_{\epsilon\in[E_-,E_+]}\Gamma(\epsilon)(s(\epsilon)-r).
 \tag{3}
 \]
For 0≤R≤s_+, G(R)≥0; G>0 for R<s_+, G(s_+)=0. If some chosen ε has s≥R, then for c∈[−1,1]
 \[
 (s-R)-\left[s c-\frac R2(1+c^2)\right]
 =(1-c)\left[s-\frac R2(1+c)\right]\ge0.
 \]
If s<R, complete the square:
 \[
 s c-\frac R2(1+c^2)
 \le\frac{s^2-R^2}{2R}<0,
 \]
so it is again bounded by G(R). In fact these estimates imply R(t) never exceeds s_+: for R>s_+, all s<R and the derivative is nonpositive; apply the positive part chain rule to (R−s_+) and R0=0. Therefore \(\dot R\le G(R)\) a.e. for all time.

Let u solve u'=G(u), u(0)=0. G Lipschitz as a max of affine functions with bounded slopes, so unique global solution; 0≤u<s_+ for finite t, rising to s_+. Scalar comparison (e.g. positive-part Gronwall) gives R(t)≤u(t). The final target fidelity satisfies F≤(1+R(T))/2≤(1+u(T))/2.

Equality is attainable without coherence: choose constant orientation g=g_* from the start, so r(t)=u(t)g_* and no transverse component. At every radius u(t), choose an allowed ε maximizing (3). Continuous compact ε dependence admits a Borel selector, e.g. smallest maximizing ε: the graph of argmax is closed, and lower-level projection on compact [E_-,b] is closed, so selector is Borel. This yields a bounded measurable open-loop control ε(t) after solving known deterministic u; Eq1 gives r'=u'g_*. No feedback measurement is needed. If the original n restricted to xz plane, choose final target ground orientation in this plane (source σz), and fixed orientation admissible. Extra dephasing vanishes for this path, and any optional Hamiltonian is chosen to commute or zero. Thus exact supremum fidelity over every measurable coherent protocol is
 \[
 \boxed{F_{\max}(T)=\frac{1+u(T)}2,\quad T=\int_0^{u(T)}\frac{dr}{G(r)}.}
 \tag{4}
 \]
The integral is finite for u<s_+; u(T) increases strictly. The minimal time to target fidelity F∈(1/2,(1+s_+)/2) is the corresponding integral up to 2F−1. Target ≥(1+s_+)/2 is unreachable in finite time (except trivial β=0 not considered). Smooth ε protocols approximate bounded measurable controls in L¹ on finite times, using step approximations followed by ramps preserving allowed bounds; continuity of Γ,s and integrable difference of bounded coefficients gives state convergence by Gronwall. Prescribed endpoint gap values can be imposed at isolated times, or via arbitrarily short ramps for the supremum. No claim of time-optimality under finite slew-rate constraint.

## 3. Necessary and sufficient condition for maximum-gap quench
At fixed maximal gap the diagonal Bloch radius is
 \[
 u_+(T)=s_+(1-e^{-\Gamma_+T}),\quad \Gamma_+=\Gamma(E_+).
 \]
This is optimal for every T>0 if and only if
 \[
 \Gamma_+s_+\ \ge\ \Gamma(\epsilon)s(\epsilon)\quad\text{for every allowed }\epsilon.
 \tag{5}
 \]
Proof of sufficiency: the difference between two affine radial drifts
 \[
 \Gamma_+(s_+-r)-\Gamma(\epsilon)(s(\epsilon)-r)
 \]
is nonnegative at r=0 by (5), and at r=s_+ because s(ε)≤s_+. Therefore nonnegative throughout [0,s_+]. The envelope G equals maximal-gap drift, and Eq4 becomes (1+u_+(T))/2. Conversely if (5) fails at ε_0, then constant ε_0 initially generates radial speed Γ0 s0>Γ_+s_+, so achieves strictly higher fidelity for all sufficiently small positive T by differentiability at 0 (instantaneously set prescribed final gap at T without modifying ρ). A smooth endpoint ramp approximates that strict advantage. Hence quench-to-largest-gap not globally optimal over every time. The actual optimal control is still purely classical by Eq4, even if criterion fails; this is not merely a sufficient claim.

For Vu–Saito Eq11 Ohmic bosonic rates, Γs=αε strictly increasing, so (5) holds. Their conjecture is true for any β, α>0 and E_+ finite, starting maximally mixed:
 \[
 F_{\max}(T)=\frac12\left[1+\tanh(\beta E_+/2)
 \left(1-\exp[-\alpha E_+\coth(\beta E_+/2)T]\right)\right].
 \tag{6}
 \]
No coherence, field-angle variation, or additional Hamiltonian can improve this. With their values β=1, α=.2, E_+=10, T=10, this yields F≈0.9999546 (the finite-time correction exponential ≈2×10^-9). The precise formula matters more than the numerical example, and the \(\tanh\) normalization is checked against ordinary Gibbs occupation. This addresses λ=0 objective in their Eq12, not general λ>0 heat/fidelity tradeoff. Heat dissipation bounds and Landauer cost are distinct and not altered.

For more general bosonic spectral density J(ε)>0, with down/up rates αJ(ε)(N+1), αJ(ε)N, the drift intercept Γs=αJ(ε). Therefore maximum-gap quench is optimal for all times exactly if J reaches its maximum on allowed interval at E_+. This includes all usual monotonically rising positive power-law J(ε)=ε^a, a≥0 (also a=0 not strict) but fails for sufficiently strong high-frequency cutoff turning J downward before E_+. Eq4 still determines the exact better protocol with bounded gap. For a simple explicit counterexample to an unrestricted *generalized* bath assertion, choose β=1, gaps [1,2], J(ε)=e^{-ε}; α=1 then J(1)>J(2), so a smaller gap strictly beats E_+ quench at small times. This is not a counterexample to the original Ohmic conjecture.

## 4. More general fixed initial radius and prior boundary
The radial upper bound and scalar optimizer also apply to an initial state of radius R0≤s_+ if its Bloch vector is aligned with target g_*, by replacing u(0)=R0. For an arbitrary differently oriented initial state, the radial upper bound remains, but attaining target orientation requires control time and the source's maximally mixed qualification is important. We make no equality claim there.

Prior exact root: Mukherjee et al., "Speeding up and slowing down the relaxation of a qubit by optimal control", Phys. Rev. A88,062326 (2013), DOI10.1103/PhysRevA.88.062326, arXiv1307.7964, directly inspected §III Eq15 and following discussion, already gives the same angular radial-speed formula for fixed generalized amplitude-damping channel and optimal ground alignment in cooling. We explicitly credit that mechanism and do not claim it original. Distinct source application is optimization over all varying bounded gaps and axes, exact envelope, and necessary/sufficient maximal-gap criterion for all rates. Liu, Huang, Zhang and He, "Optimally Fast Qubit Reset", PRL134 (2025)100401 DOI10.1103/PhysRevLett.134.100401, arXiv2412.04883 direct p2 adopts fixed radial protocol for heat cost optimization and §p3 gives unbounded gap time/heat limits; these important prior results are credited. Their model analysis fixes the orientation rather than proving bounded-gap all-direction global fidelity optimum as above. No claim of originality for fixed-basis scalar rate optimization, cooling alignment, or arbitrary-time heat minimization. No general proof that coherence never helps heat cost; only fidelity/time objective above.
Live current repo exact arXiv2106.05743 returned zero matches; private exact ID search returned none. Author/source/conjecture exact conventional searches identified original and related fixed-channel and heat-optimal prior just credited, no exact complete varying-gap criterion identified. Further priority check required; no external review or hardware validation. All endpoints and probability conventions verified against source PDF. 
