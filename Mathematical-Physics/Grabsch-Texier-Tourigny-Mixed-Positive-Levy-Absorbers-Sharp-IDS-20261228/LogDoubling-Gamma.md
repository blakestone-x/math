# Mixed supersymmetric Brownian disorder with gamma and general logarithmically doubling positive Lévy absorbers

Internally audited companion, 28 December 2026; two independent cold mathematical/source audits and director reconstruction passed. No external validation. We prove sharp two-sided logarithmic order, not an exact coefficient. Energy lane confirmed ownership distinct: that manuscript covers ψ regularly varying with positive index α∈(0,1), and this one covers a broad zero-index regime on the logarithmic scale.

## 1. Source and actual additional result

Grabsch–Texier–Tourigny, “One-dimensional disordered quantum mechanics and Sinai diffusion with random absorbers,” arXiv:1310.6519, https://arxiv.org/pdf/1310.6519, Eq.1.6 and Eqs.1.9–1.10 factorized mixed Hamiltonian H=−∂²+φ²+φ′+κ. §7.1 p35 lines2732–2748 explicitly identifies positive infinite Lévy measure absorption for further study. Appendix A.3 Example A.2 names gamma subordinator, Lévy measure e^{−y/v}dy/y, its Laplace exponent ψ(s)=log(1+vs). Theorem below includes this exact example, all arbitrary coefficients a log(1+vs), and any logarithmically doubling unbounded exponent, including arbitrary log-regular variation. It excludes positive stable α and does not duplicate previous positive-index RV companion. Prior Kotani 1976 scalar positive Lévy potential, Comtet–Texier–Tourigny arXiv1105.5506 monolithic Lévy superpotential, and Texier–Hagendorf / Le Doussal finite-activity rare wells credited as in base. Direct source and author research page checked: scalar and mixed mechanisms distinct. Independent conventional source/title/gamma searches returned original gamma example and monolithic work, no matching mixed gamma result retrieved. This does not certify priority; Direct live WRS (13,837 versions), Diderot (330 papers) and Luminary (804 papers) source-ID and author/title searched with no exact overlapping result identified; priority provisional.

## 2. Statement

As in the RV companion, Φ is a two-sided Brownian motion with fixed drift b and variance g>0, independent of stationary positive locally finite independently scattered subordinator increment measure K without killing, Laplace law E exp(−sK(I))=exp(−|I|ψ(s)). Define φ=Φ′, κ=dK/dx distributionally; use weighted factorized finite-interval Dirichlet and natural-boundary forms in L²(e^{2Φ}dx):
q_J(f)=∫_J e^{2Φ}|f′|²dx+∫_J e^{2Φ}|f|²dK.
This yields the source sign H=Q†Q+κ after u=e^Φ f. Let N(E) be integrated density of states per unit length.

Suppose h(L)=ψ(e^L) is unbounded and eventually logarithmically doubling: there exists B<∞ with h(2L)≤B h(L) for all sufficiently large L. (Since h is increasing, B≥1; unbounded means we may assume B>1.) Equivalently up to fixed constants, h(cL)≍_c h(L) for every fixed c>0 by iterating the doubling bound and monotonicity. This includes h regularly varying with any fixed nonnegative finite index, provided h→∞; no asymptotic smoothness needed. It implies h(L)≤C L^{log₂ B} for L large. In particular ψ has zero ordinary regular variation index if it is ordinarily regularly varying, and positive drift in K is excluded.

Writing L=log(1/E), for some fixed 0<c<C<∞ and all sufficiently small E,
\[
 \exp[-C L\sqrt{h(L)}]\le N(E)\le \exp[-c L\sqrt{h(L)}].
\]
Equivalently −log N(E)≍log(1/E)√ψ(1/E). For the annealed spectral heat transform P(t)=∫e^{-tE}dN(E),
\[
 -\log P(t)\asymp (\log t)\sqrt{\psi(t)}.
\]
In particular gamma ψ(s)=a log(1+v s) with a,v>0 gives −log N(E)≍√a (log(1/E))^{3/2}, and −log P(t)≍√a (log t)^{3/2}; constants are not claimed uniform in a or v. For h(L) regularly varying with index β≥0 the logarithmic exponent is exactly 1+β/2, including its slowly varying multiplier. No claim for all α=0 ordinary slowly varying ψ (e.g. h(L)=e^{√L} is not doubling), finite mass ψ bounded (original finite-rate source), signed κ or exact constants.

## 3. Finite-interval counts and scales

Use finite-volume definitions and bracketing proved in initial RV companion (exact source-independent form argument). Briefly: on each compact J continuity of Φ and finite K make q+norm equivalent to H¹ (H¹₀) squared norm, compact resolvent; D_J(E) Dirichlet count, M_J(E) relaxed H¹ weighted Neumann count satisfy D≤M≤D+2. Splitting into boxes, minmax gives sum D≤D_full≤sum M. Endpoint atoms vanish at deterministic points. Independent stationary increments and invariance under adding constants to Φ yield IID counts at each deterministic box length. Drop K and compare max/min weight by minmax:
\[
 M_J(E)\le1+\frac{|J|}{\pi}\sqrt E\,e^{\operatorname{osc}_J\Phi}.
\]
Gaussian oscillation bounds yield finite moments for every fixed length, SLLN gives N(E) deterministic via E D_k/k≤liminf≤limsup≤E M_k/k, difference ≤2/k; real box lengths by expected bracketing. Thus for each deterministic l>0
\[
 \mathbb E D_{[0,l]}(E)/l\le N(E)\le \mathbb E M_{[0,l]}(E)/l,
 \qquad N(E)\le C(1+\sqrt E).
\]
(the latter from l=1). Taking right limits if needed preserves bounds; same setup as prior independently audited RV companion. No raw multiplication of white-noise distributions.

Put h=h(L), R=L√h and T=L/√h, so T h=R and L²/T=R. Since h→∞ and polynomially bounded in L, T≤L eventually, T is bounded below by a fixed inverse power of L, |log T|=O(log L)=o(R), T=o(R), L/T=√h→∞. All constants below may depend on fixed law and g,b; no varying-parameter uniformity.

## 4. Upper bound with naturally weighted Neumann boxes

Take length T. Fix a=1/8. By reflection Gaussian tail for centered variance-g Brownian motion, and |b|T=o(L),
\[
 \Pr(\operatorname{osc}_J\Phi>aL)\le C\exp(-cL^2/T)=C e^{-cR}.
\]
This controls the expected bad count as follows. If centered Brownian maximum is M in absolute value, osc Φ≤2M+|b|T. Reflection implies Pr(M>u)≤4e^{-u²/(2gT)}. Integrating the tail or completing square gives for fixed v>0 E e^{v osc Φ}≤C_v e^{C_v(1+T)} (the drift is absorbed in constant times T). Therefore by the natural comparison and Cauchy–Schwarz,
\[
 \mathbb E[M_J(E);\operatorname{osc}>aL]\le Ce^{-cR}
 +CT\sqrt E\,e^{C(1+T)}e^{-cR/2}\le C e^{-c'R}.
\]
Here T=o(R) and log T=o(R), so any exponential moment cost and prefactor are absorbed. This is valid both for T shrinking and growing.

On good event shift weight primitive to min0 so 0≤Φ≤aL. If λ_0^M≤E, take a real eigenfunction normalized by ∫e^{2Φ}f²=1; then ∫f²≥e^{-2aL}, ∫|f′|²≤E. For some x, |f(x)|≥e^{-aL}/√T, and for every y, |f(y)-f(x)|≤√(TE). Its ratio to this lower bound is T exp[−(1/2−a)L]→0. Hence |f(y)|≥e^{-aL}/(2√T) for every y, which with positive weight yields
\[
 K(J)\le4 E T e^{2aL}=4T e^{-(1-2a)L}.
\]
The minmax first-excited natural lower bound e^{-2aL}(π/T)²>E for large L (because T≤L), so good-box count is at most one. Chernoff at t_0=e^{L/4} gives
\[
 \Pr(K(J)\le4T e^{-3L/4})
 \le \exp[-T\psi(e^{L/4})+4T e^{-L/2}].
\]
Doubling twice gives ψ(e^{L/4})=h(L/4)≥B^{-2}h(L) when L large enough. The positive error is negligible, proving bound e^{-cTh}=e^{-cR}. Combine bad and good expected counts and divide by T through bracketing; absorb log T into exponent. This proves upper bound.

## 5. Matching lower bound with long logarithmic-depth tent

On J=[−T,T] choose deterministic tent ϕ(x)=−γ L |x|/T, with fixed γ>2. Let χ smooth, between zero and one, equal one on |x|≤T/2, zero at the endpoints, |χ′|≤C/T. Consider event 𝓑:
\[
 \sup_{x\in J}|\Phi(x)-\Phi(-T)-(\varphi(x)-\varphi(-T))|\le1.
\]
The required centered Brownian Cameron–Martin path starts at zero and equals ϕ(x)-ϕ(-T)-b(x+T); its variance-g CM norm squared is at most C(L²/T+T)≤C'R. Indeed ∫|ϕ′|²=2γ² L²/T, and drift cross-term bounded by twice their separate energies. For the centered variance-g Brownian tube A of radius 1 on length 2T, P(A)≥exp[-C_g(1+T)]. This standard Brownian small-ball bound follows e.g. the Dirichlet survival probability in (−1,1) at time 2T from start0, first eigenfunction and alternating series for T≥1, monotonicity for T≤1. By Cameron–Martin formula, relative deterministic shift costs exp(−norm²/2), and Jensen on symmetric A (conditional Gaussian linear stochastic integral has mean zero by sign reversal) gives P(𝓑)≥P(A)exp(−norm²/2)≥e^{-C R}, since T=o(R).

On 𝓑 the weight after common scalar re-normalization is between e^{-2} e^{2ϕ} and e² e^{2ϕ}. On central |x|≤T/L, χ=1 and ϕ≥−γ, so trial norm at least c T/L. On support of χ′, |x|≥T/2, e^{2ϕ}≤e^{-γL}. Hence kinetic quotient at most C (L/T²) e^{-γL}=o(E) (T inverse-polynomial in L, γ>2). Define independent nonnegative weighted absorber X=∫_J e^{2ϕ(x)}dK. Its Laplace exponent satisfies
\[
 -\log \mathbb E e^{-t X}=\int_J\psi(t e^{2\varphi(x)})\,dx\le 2T\psi(t).
\]
by independent increments and monotonicity; no moment on large jumps. On X≤c_1 E T/L with fixed sufficiently small c_1>0, the potential quotient is ≤E/2. Thus together with 𝓑 this gives λ_1^D(J)≤E for sufficiently large L.

Reverse Laplace bound for any nonnegative X and x,t>0 is P(X≤x)≥E e^{-tX}−e^{-tx}. Choose t=e^{2L}, x=c_1 E T/L. Then tx=c_1 e^L T/L, whereas Ψ_X(t)≤2T h(2L)≤2BT h(L) =2BR. Their ratio tends to infinity since h polynomially bounded: tx/R=c_1 e^L/(L h(L))→∞. In particular tx−Ψ_X(t)≥tx/2→∞ because T inverse-polynomial. Therefore
\[
 \Pr(X\le c_1 E T/L)\ge\tfrac12 e^{-\Psi_X(t)}\ge\tfrac12 e^{-2BR}.
\]
The event is independent of 𝓑. Their intersection has probability ≥c e^{-CR} and yields D_J(E)≥1. Bracketing N(E)≥c(2T)^{-1}e^{-CR} gives lower bound after absorbing log T.

The proof's mechanism is distinct from positive-index RV companion: a logarithmically deep triangular well whose width is L/√ψ(e^L), not a narrow logarithmic-tail well of width ψ(s_E)^−1/2. Both Brownian cost L²/T and Lévy suppression Tψ(e^L) balance at L√ψ(e^L). For gamma this leads the exact 3/2 log exponent rather than the naive √log inherited from the positive-index formula; there is no contradiction because α=0 was excluded from that theorem.

## 6. Annealed spectral heat transform

Let ℛ(E)=log(1/E)√ψ(1/E) for sufficiently small E. It is positive, continuous, decreasing in E, tends ∞ as E↓0. For large t there is unique small E_t with t E_t=ℛ(E_t). Write L_t=log(1/E_t). The identity gives log t=L_t+log[R(L_t)]. Since R(L) is between L and C L^{1+log₂B/2}, log R(L)=O(log L); L_t/log t→1. Thus L_t in [0.5 log t,log t] eventually, monotonicity and doubling give R(L_t)≍(log t)√h(log t)=(log t)√ψ(t).

By N(0)=0 and polynomial bound high-energy, integration by parts P(t)=t∫ e^{-tE}N(E)dE. Split at E_t: first contribution ≤e^{-cR(L_t)}; second ≤C e^{-tE_t/2} using N(E)≤C(1+√E) and integrate remaining half exponential uniformly for t≥1. Lower using Stieltjes form P(t)≥e^{-tE_t}N(E_t)≥ e^{-C'R(L_t)}. This proves sharp heat logarithmic scale. As in source Eq1.13 and base, this is spectral averaged return transform, not quenched survival or kernel asymptotic outside diagonal.

## 7. Limits
Only independent Gaussian primitive plus positive non-killed subordinator and log-doubling unbounded exponent; no all slowly varying, drift in K, signed, precise constant or source entire question solved. Exact gamma source example resolved at log-order. Two independent cold mathematical reviews passed; external priority provisional.