# Voronoi versus counting in stationary renewal sampling: exact integrability and variance phase

Independent candidate, following the general arbitrary-stationary-process counterexample in a separate frozen manuscript. Source Heveling–Reitzner, *Poisson–Voronoi approximation*, Annals of Applied Probability 2009, arXiv:0906.4238, PDF p.3 lines185–201, asks whether the high-intensity Voronoi variance advantage can hold generally. We prove the opposite or positive phase sharply for **all stationary one-dimensional iid renewal gap laws**. Classical Campbell–Palm equilibrium renewal representation and the key renewal theorem, including Feller's second-order renewal asymptotic and Smith's counting-variance theorem, are explicitly prior. The claimed contribution is the exact Voronoi midpoint variance formula, its arithmetic phase and second-moment threshold, not the ordinary renewal count asymptotic. Direct live WRS source/author searches 0906.4238 and Heveling returned zero; broad exact-term conventional searches for stationary renewal Voronoi volume estimator variance/midpoint showed ordinary renewal references and Poisson reconstruction, no matching formula. Internal repository has unrelated renewal and Poisson-Voronoi work. Further specialized priority, mathematical review unresolved.

## 1. Setting and theorem

Let G>0 be a random interrenewal distance with finite mean μ. Consider its stationary, two-sided equilibrium renewal point process X in R, intensity 1/μ. For [0,L], L>0, define V_L as the sum of lengths of all ordinary Voronoi cells with nucleus in [0,L], and N_L=μ X([0,L]). Both are unbiased for L. A fixed interval under deterministic point-process dilation tX is equivalent to a large L interval under X (both estimators are multiplied by t). All variances below are of these unbiased length estimates.

(i) If E G²=∞, Var V_L=∞ for *every* L>0, whereas N_L has moments of all positive orders. If G is deterministic, V_L=N_L pathwise for all L.

(ii) Suppose 0<Var G<∞. Write Fbar(x)=P(G>x), and
D(L)=(1/μ)[(1/2)∫_0^L x² Fbar(x)dx + L∫_L^∞ x Fbar(x)dx].
If G is nonarithmetic (not supported on hZ for any h>0), then
Var V_L = D(L)+o(1),      L→∞.
If G is arithmetic of maximal span h>0, let δ_L=L−h floor(L/h)∈[0,h). Then
Var V_L = D(L)−h²/6+δ_L(h−δ_L)+o(1),       L→∞.
The error o(1) is along *all* L tending to infinity, with no phase assumption. This latter formula also applies to deterministic G=h and is exact for L≥h (without error). For L<h the true variance is L(h−L), since the estimators coincide. In either case
Var N_L ∼ (Var G/μ) L           (nonconstant G),
D(L)=o(L),
so the Voronoi estimator is eventually more precise by an asymptotically vanishing variance ratio for **every** nonconstant finite-second-moment iid gap law. Thus the general source principle is valid in this natural regenerative subclass precisely on the finite-second-moment side (with equality in the constant law), and maximally false for infinite second moment.

(iii) If E G³<∞, D(L)→E G³/(6μ). The nonarithmetic variance converges to that constant and the arithmetic variance has the stated bounded exact phase correction. If Fbar(x)∼x^(−α) ℓ(x) with ℓ slowly varying, 2<α<3,
Var V_L ∼ L^(3−α) ℓ(L)/μ [1/(2(3−α))+1/(α−2)].
If α=3 and E G³=∞,
Var V_L∼(1/(2μ))∫_0^L x² Fbar(x)dx.
If α=2 but E G²<∞ (integrable slowly varying tail correction), then
Var V_L∼ (L/μ)∫_L^∞ x Fbar(x)dx.
All these growing variance laws are independent of arithmetic phase. If the second moment is infinite, even α=2 with different slowly varying factor, (i) applies instead. No claim about limit distributions at high intensity, and no iid-refinement assumption beyond the stated stationary renewal process.

## 2. Midpoints and exact stationary transport

Boundaries of an interval contain no renewal point almost surely under stationarity at finite intensity. At a location t, let [a_t,b_t] be the adjacent renewal endpoints bracketing t, write gap H_t=b_t−a_t, age t−a_t and residual R_t=b_t−t. Let M(t)=(a_t+b_t)/2 be the midpoint of that gap, e(t)=M(t)−t=R_t−H_t/2. In one dimension successive Voronoi divisions are precisely renewal-gap midpoints. If [0,L] contains one or more renewals, the union of their cells is the interval from M(0) to M(L); if no renewals, the two midpoints are equal, and both its length and the empty reconstruction are zero. Consequently
V_L−L=e(L)−e(0)                (1)
always, up to the null endpoint ambiguity.

The equilibrium renewal representation gives joint (H_0,R_0) expectation
E f(H_0,R_0)=(1/μ) E∫_0^G f(G,r) dr
for all nonnegative or integrable f, by length-bias and uniform location in the gap. It also gives independent ordinary iid renewal futures beyond b_0=R_0, and independent past beyond a_0. The process is reflection invariant (left and right iid gap sequences and uniform initial position). The Palm Voronoi cell length W=(G_left+G_right)/2, with the two gaps independent of law G. Hence E^0 W=μ; Campbell proves EV_L=L (finite), and E N_L=L by intensity. If E G²=∞ then E^0 W²=∞. The nonnegative squared sum has diagonal expectation E Σ_{x∈X∩[0,L]} W_x²=(L/μ) E^0 W²=∞. Thus Var V_L=∞. For any fixed L, conditional on the first renewal in [0,L] (if one exists), the count is at most one plus the number of ordinary renewals in duration L. For θ>0, ρ=E exp(−θG)<1 and P(S_n≤L)≤exp(θL) ρ^n, hence every count moment is finite. This proves (i), except the constant gap case which follows directly from equal Voronoi cell lengths.

## 3. An exact cancellation of the size-biased gap terms

Assume E G²<∞. Let E={R_0≤L} denote distinct gaps of 0 and L; events with equality have probability zero from stationarity. On E^c the gap midpoint stays the same, so error in (1) is −L. On E its squared error is e(0)²+e(L)²−2e(0)e(L). Reflection plus stationarity sends t→L−t and preserves E while swapping the two squared midpoint errors. Thus using the equilibrium formula,
Var V_L=L² μ^−1 E[(G−L)_+] +(2/μ) E∫_0^{min(G,L)}(r−G/2)²dr −2 C(L),
C(L)=E[e(0)e(L)1_E].                       (2)
Every displayed squared term is finite since E G²<∞ (the integral is at most L G²/4). This is important if E G³=∞: E e(0)² itself is then infinite, so do not formally subtract two stationary midpoint covariances.

For G≤L the integral equals G³/12. For G>L,
2∫_0^L (r−G/2)²dr+L²(G−L)=L G²/2−L³/3.
Consequently the first two terms in (2) are μ^−1 E f_L(G) with
f_L(g)=g³/6 for g≤L and Lg²/2−L³/3 for g>L.
This increasing continuous function vanishes at zero, with derivative g²/2 up to L and Lg above L. Tonelli yields exactly D(L) of Section 1. We have the master identity
Var V_L=D(L)−2 C(L).                      (3)

## 4. Renewal-theoretic control of the distinct-gap covariance

Start an ordinary renewal at 0, sums S_n, and let e_*(s) be its midpoint error (taking the gap immediately to the right when s is exactly a renewal). The signed forcing function is
z(u)=E[(G/2−u)1_{G>u}], u≥0,
and the ordinary renewal measure is U=Σ_{n≥0} Law(S_n), S_0=0. A disjoint decomposition by the last renewal before s, then independence of its next gap, gives
m(s):=E e_*(s)=∫_[0,s] z(s−v) U(dv).       (4)
The same formula bounds E|e_*(s)| by convolution of U with the nonnegative decreasing envelope (1/2)E[G 1_{G>u}], since |G/2−u|≤G/2 on 0≤u<G. This envelope has integral E G²/2 and is bounded at zero. Renewal measure of any interval of length one is uniformly bounded by U([0,1])<∞, by conditioning on its first incoming renewal and using the ordinary process from that point onward. The latter finite follows from the exponential count bound. Summing decreasing envelope suprema over unit strips proves sup_s E|e_*(s)|<∞. Also E|e(0)|=E G²/(4μ) <∞ by equilibrium formula. Conditional on the gap at 0, if R_0≤L, the future midpoint beyond R_0 is an independent fresh renewal midpoint. Therefore
C(L)=E[e(0) 1_{R_0≤L} m(L−R_0)].             (5)
In particular it is bounded uniformly even when stationary midpoint square integrability fails.

The function z is directly Riemann integrable: on compact intervals it is the difference of locally Riemann integrable bounded functions (monotone truncated first moment and u times monotone tail); its discontinuities lie among countably many atoms. The integrable decreasing envelope controls upper absolute tail sums on mesh intervals. Its integral is zero, because inside each G, ∫_0^G (G/2−u)du=0, justified absolutely by E G². The classical nonarithmetic key renewal theorem applied to (4) gives m(s)→0. Then dominated convergence in (5) proves C(L)→0 exactly, not just boundedness. Combining (3) gives the nonarithmetic formula in (ii).

If G is arithmetic with maximal span h, put s=nh+δ, 0≤δ<h. No ordinary renewal occurs strictly between consecutive grid times, so e_*(nh+δ)=e_*(nh)−δ and m(nh+δ)=m(nh)−δ. By the classical lattice key renewal theorem,
m(nh)→(h/μ) Σ_{j≥0} z(jh)=h/2.
The computation of this sum: conditional on G=kh, the sum of (kh/2−jh) for j=0,…,k−1 is kh/2=G/2. Multiply by h/μ? More explicitly Σ_{j=0}^{k−1}(kh/2−jh)=kh/2, then (h/μ) E[G/2]=h/2 as asserted. Absolute convergence follows from E G². Thus m(s)=h/2−(s mod h)+o(1) uniformly in the phase.

Under the stationary arithmetic renewal law the entire lattice phase is uniform on [0,h), and independent of the enclosing gap size and age in grid units: conditional G=kh under length bias, the equilibrium age uniform on [0,kh) factors as a uniformly chosen integer j∈{0,…,k−1} times h plus independent uniform phase U∈[0,h). Hence E[e(0)|U]=h/2−U from the uniform age index, and (L−R_0) mod h=(U+L) mod h. In (5), uniform phase convergence and dominated truncation of the integrable |e(0)| show
C(L)=E[(h/2−U)(h/2−((U+L) mod h))]+o(1).
To justify replacing 1_{R_0≤L} by one, the omitted expectation is bounded by (h/2) E[|e(0)|1_{R_0>L}]→0. The uniform error follows from splitting s=L−R_0 at a large fixed threshold and using uniform boundedness of m; the remaining event R_0>L−threshold vanishes similarly.
Integrate the product of the two affine sawtooth functions on the intervals U∈[0,h−δ_L) and [h−δ_L,h) to obtain
C(L)=h²/12−h δ_L/2+δ_L²/2+o(1).
Substitute in (3) to prove the arithmetic formula. This also handles deterministic G=h: D(L)=h²/6 for L≥h; midpoint phase result is exact because the fresh error is exactly h/2−phase. The variance δ(h−δ) is the familiar randomly translated lattice counting variance.

## 5. Comparison with classical renewal counting variance

For completeness we recover the relevant standard counting asymptotic instead of inferring a variance from a CLT. Let Q_L=X([0,L]), and let U(t)=U([0,t]) for the ordinary renewal measure including zero. Campbell under Palm gives
E Q_L= L/μ,
E[Q_L(Q_L−1)]=(2/μ)∫_0^L (U(t)−1) dt.
The second identity counts pairs with later point within the remaining subinterval, integrates the first point's position, and uses the ordinary future renewal expectation U(t)−1. Hence
Var Q_L=L/μ +(2/μ)∫_0^L (U(t)−1)dt−L²/μ².

The ordinary mean residual R_*(t) has renewal convolution forcing g(u)=E[(G−u)_+], integrable decreasing when E G²<∞, with ∫g=E G²/2. Wald's identity at the first renewal strictly after t gives U(t)=(t+E R_*(t))/μ: the stopping index is the number of epochs S_n≤t including S_0, its mean finite by the exponential count estimate. Nonarithmetic key renewal theorem gives E R_*(t)→E G²/(2μ). In the arithmetic case with maximal span h, the lattice key renewal theorem at grid times gives limit (h/μ) Σ_{j≥0} g(jh) = E G²/(2μ)+h/2; the sum identity follows from G=kh: Σ_{j=0}^{k−1}(kh−jh)=hk(k+1)/2. For general t=nh+δ the residual decreases by δ relative to grid time, yielding an asymptotic correction h/2−δ whose time average is zero. Therefore in both cases
∫_0^L U(t)dt = L²/(2μ) + L E G²/(2μ²)+o(L).
Insert above: Var Q_L=(Var G/μ³)L+o(L), the classical counting variance theorem (Smith 1954/Feller, credited). Multiplying by μ² gives Var N_L=(Var G/μ)L+o(L).

Divide D(L) by L. The first term is at most (1/(2μ))∫_0^∞ x Fbar(x) (x/L)1_{x≤L} dx, tending to zero by dominated convergence since E G²/2=∫ x Fbar. The second term divided by L is the same integrable tail ∫_L∞ x Fbar/μ→0. Thus D(L)=o(L). The bounded covariance correction is negligible at scale L. For nonconstant finite-variance G, Var N_L grows linearly with positive coefficient, proving the complete eventual ratio phase. Under dilation tX of the process and fixed interval, both variances multiply by t² after replacing L by fixed length/t; the same comparison applies.

## 6. Moment and regularly varying asymptotics

If EG³ finite, the first term in D tends to E G³/(6μ); the second term is ≤∫_L∞ x² Fbar(x)dx/μ→0. If EG³ infinite, the first term tends to infinity, so the bounded arithmetic correction and o(1) cross term are negligible. In the regular-variation regimes apply the usual Karamata integral theorem:
- For 2<α<3, ∫_0^L x² Fbar∼L^{3−α}ℓ(L)/(3−α), and L∫_L∞x Fbar∼L^{3−α}ℓ(L)/(α−2). Both lead to the stated constant.
- For α=3 and EG³=∞, the first integral diverges and is slowly varying; the second is asymptotic ℓ(L), negligible versus the first (borderline integral theorem).
- For α=2 and EG²<∞, L∫_L∞x Fbar = L times a finite, slowly varying integral tail. This tail dominates ℓ(L), while the first integral is asymptotic Lℓ(L). The second therefore dominates. Moreover L times that slowly varying tail tends to infinity, so bounded corrections may again be discarded.
When α≤2 leads to infinite EG², Section 2 applies instead and no finite-variance asymptotic is asserted.

## 7. Scope

The exact arithmetic phase is a stationary effect, not the variance of a fresh renewal reconstruction starting with an artificial boundary at zero. No second moment of the size-biased gap is assumed for the finite-EG² theorem: the squared midpoint cancellation on a common gap and the distinct-gap renewal control are the essential extra steps. Classical renewal laws are dependencies, not new claims; no assertion for non-iid gaps, higher-dimensional renewal analogues, arbitrary stationary mixing processes or source-prior first solution. This is a complementary source-specific regenerative variance theorem distinct from the previously frozen universal negative and exact all-window constant-cell characterization.
