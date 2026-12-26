# Unbounded centered log noise in Roth–Schreiber's LPA model: a clipped-log persistence theorem

Mathematical companion independently cold-audited twice internally. Primary target is the iid centered Gaussian case of Roth and Schreiber, J. Math. Biol. (2014), §5.1 following Theorem 5.2, https://schreiber.faculty.ucdavis.edu/wp-content/uploads/sites/568/2021/06/JoMB2014.pdf p.1279 and https://arxiv.org/abs/1304.1862. The authors explicitly conjecture that their extinction/persistence conclusions hold for centered Gaussian log fluctuations, which their compact-state hypothesis excludes. The proof below proposes a stronger stationary ergodic integrable-log theorem; both independent audits passed the broader scope. No claim at the critical value or of convergence to a unique positive invariant law.

The companion bounded-noise paper proves the exact two-time equality criterion for the deterministic critical birth rate. This companion additionally removes bounded noise and strict deterministic pointwise adult survival, using a stationary random envelope and a bounded-growth logarithmic observable. Conventional author/title/source searches found the source and generic persistence results, not an exact resolution; priority provisional. The empirical occupation invariant-measure framework is standard (Roth–Schreiber themselves use it); the specific uniform clipped coboundary and affine envelope are the essential ingredients here. No claim of novelty for the general persistence framework.

## 1. Model

Let 0<c,l<1, b>0, and positive cannibalism constants a_e,a_l,a_p. At integer times let

L' = b A exp(−(a_l L+a_e A)/V + ξ_l),
P' = l L exp ξ_p,
A' = (P exp(−a_p A/V)+c A) exp ξ_a.

This is source equation (14) with c=1−μ_a, l=1−μ_l and the habitat variable at the next time. Assume the full exogenous sequence of triples ξ_t and positive habitats V_t is stationary ergodic (two-sided, or use its natural extension), |log V_t|≤C_V almost surely, E|ξ_i|<∞ and Eξ_i=0. In particular iid centered Gaussian triples of arbitrary covariance (including degenerate covariance) with constant habitat satisfy these assumptions. No lower bound on the adult survival fraction and no requirement that it be ≤1 at every time. The model is still a well-defined nonnegative density recursion even when the instantaneous adult multiplier exceeds one.

For nonzero finite deterministic initial state, define r_t=L_t+P_t+A_t. Let B and A^0_t be the rare linearization as in the bounded-noise companion. Define χ(b) as the top Lyapunov exponent. We prove:

(i) If χ(b)<0, r_t→0 exponentially almost surely.

(ii) If χ(b)>0, for every δ>0 there is a deterministic ε>0 such that almost surely
limsup_{n→∞} n^{-1} #{0≤t<n:r_t<ε}≤δ.
This is the source's time-averaged stochastic persistence conclusion.

(iii) χ(b) is continuous and strictly increasing in log b, negative at sufficiently small b, positive for sufficiently large b, hence has exactly one zero. The equality classification of the bounded companion extends: χ(b)≥logρ(B), equality iff ξ_l(t)−ξ_a(t)+ξ_p(t+1)−ξ_a(t+1)=0 a.s. In iid time the threshold equals (1−c)/l iff all three centered noises are identical a.s., otherwise it is strictly smaller.

## 2. Stationary finite random envelope: no expectation of the envelope required

The habitat bounds yield L_{t+1}≤K exp ξ_l(t), where K=b V_max/(e a_e), since a exp(−a_e a/V)≤V/(e a_e). Thus for t≥2, P_t≤lK exp(ξ_l(t−2)+ξ_p(t−1)). Consequently for t≥2,

A_{t+1}≤C_t A_t+J_t,
C_t=c exp ξ_a(t),
J_t=l K exp(ξ_l(t−2)+ξ_p(t−1)+ξ_a(t)).

Both sequences are stationary jointly with the environment, E log C=log c<0, E log^+ J<∞. The two-sided past affine solution is
U_t=Σ_{j=1}∞ J_{t−j} Π_{i=1}^{j−1} C_{t−i}.
Backward Birkhoff ensures product log/j→log c<0. Integrability of log^+ J gives log^+ J_{t−j}/j→0 a.s. by the first Borel–Cantelli lemma, without independence. Therefore U_t is finite, stationary, and satisfies U_{t+1}=C_t U_t+J_t. Simultaneously for countably many t it bounds the adult recursion up to a vanishing initial term: A_t≤U_t+(A_2+U_2) Π_{i=2}^{t−1} C_i, and the latter product tends to zero exponentially by forward Birkhoff.

In particular there is a stationary finite nonnegative W_t, the sum of U_t and the larva/pupa upper bounds, for which r_t≤W_t+o(1) a.s. This establishes pathwise tightness of occupation measures, even if W has infinite expectation. For each fixed R>1, the limiting upper occupation fraction of {r_t>R} is at most P(W_0≥R−1). It tends to zero as R→∞.

## 3. The clipped log growth observable

Work on the extended Polish state space
E × [0,∞) × Δ,
where E is the product space of two-sided environment coordinates, carrying stationary ergodic law P_E and shift T, and Δ is the closed probability simplex for stage direction θ. For r>0 write x=rθ and apply the model map F_e(x). Define r'=||F_e(rθ)||_1 and θ'=F_e(rθ)/r'. For r=0 set r'=0 and θ'=A^0_e θ/||A^0_e θ||_1. All column sums of the nonnegative matrix A^0_e are positive, so the normalization is well-defined even on the simplex boundary. For r>0 the nonlinear map also has positive mass. The extended update (e,r,θ)→(Te,r',θ') is continuous: finite coordinate dependence, fixed positive habitat bounds, and F_e(rθ)/r→A^0_eθ as r↓0 uniformly in θ locally in e. Restrict E to habitat coordinates in the fixed compact interval.

Use h(r)=log(min(r,1)) for r>0, with h≤0. Set
g(e,r,θ)=h(r')−h(r) for r>0,
g(e,0,θ)=log||A^0_eθ||_1.
This is continuous including r=0, by the same local limit and r'→0 near zero.

There is a constant K_0 depending on model coefficients and habitat bounds, but not on r or direction, with
|g(e,r,θ)|≤K_0+max_i |ξ_i(e)|.
Proof: for 0<r≤1, F_e(rθ) is bounded coordinatewise above by A^0_e rθ and below by the same matrix times a fixed positive scalar (all density exponents bounded below uniformly on r≤1). Its mass ratio r'/r is between fixed positive multiples of exp(min ξ) and exp(max ξ). Clipping log at zero cannot increase the absolute increment, yielding the bound. If r≥1, h(r)=0 and g≤0. At least one stage is ≥1/3. If adult A≥1/3 its surviving portion is ≥c exp ξ_a/3. If larva L≥1/3 then pupa next ≥l exp ξ_p/3. Otherwise pupa P≥1/3 and adult <1/3, whence adult recruitment next ≥exp(−a_p/(3V_min)) exp ξ_a/3. Thus r' has a strictly positive lower bound times exp(min ξ), proving the same uniform bound. The bound at r=0 follows from positivity of column sums. This uniform integrable bound is essential; using the unmodified log growth does not furnish it automatically.

## 4. Occupation measures and exclusion of the zero-population boundary

Fix an initial nonzero state. It never reaches zero. On a common probability-one event the environmental empirical law converges weakly to P_E (Birkhoff applied to a countable convergence-determining family on Polish E), the envelope in Section 2 holds, and the empirical averages of (K_0+max|ξ|) times its tail indicator above H converge for every integer H. The trajectory empirical probability measures ν_n on the extended state space are tight: their environment marginals converge weakly, directions lie in compact Δ, and the radius has the preceding deterministic occupation tail bound. Every subsequential weak limit ν is invariant for the continuous extended map, by telescoping bounded continuous observables, and has environment marginal P_E. Since g is continuous and uniformly bounded by the integrable environmental function, truncating g and using the pathwise tail bounds yields
∫g dν = lim ∫g dν_n
along that subsequence. But ∫g dν_n=(h(r_n)−h(r_0))/n has limsup≤0. Thus ∫g dν≤0.

The zero-radius boundary and the positive-radius region are both invariant and neither maps into the other. Decompose any invariant ν into its normalized restrictions, weighting by their masses. Both normalized restrictions are invariant when nonzero, and their environment marginals are P_E: their marginals are invariant under the environment shift, absolutely continuous with respect to P_E, and P_E is ergodic. On the positive-radius restriction, g is an integrable coboundary with zero integral. To see this even if h is not integrable, h_H=max(h,−H) is bounded, hence ∫(h_H(r')−h_H(r))=0. The magnitude of this difference is bounded by |h(r')−h(r)|=|g| since clipping is 1-Lipschitz. Dominated convergence yields ∫g=0.

On a boundary restriction, g telescopes as log norm of the product A^0_{n−1}⋯A^0_0 applied to θ_0. Every four-step product has strictly positive entries (primitive support), including when noise is unbounded but finite. For any simplex direction, after the first four steps the resulting vector is strictly positive. For the remaining product, its norm is comparable to the norm of that product times the strictly positive vector 1, with constants depending only on the realized first four matrices and starting direction. Thus n^{-1} log norm converges to χ(b) by Kingman along the shifted environment, for every θ_0, even if θ_0 depends on the entire environment. The exponent exists and is finite by the integrable log norm upper bound and the adult self-loop log lower bound. Equivalently apply Birkhoff to g under the boundary invariant measure; its time average equals χ(b) a.s., so its expectation equals χ(b). This step does not require ergodicity of the full joint boundary measure. Hence any invariant ν above satisfies ∫g=ν(r=0)χ(b). For χ(b)>0, ∫g≤0 forces ν(r=0)=0.

To obtain a deterministic ε in the stated persistence definition, consider the entire deterministic class K of invariant measures with environment marginal P_E, ∫g≤0, and the tail bounds ν(r>R)≤P(W_0≥R−1) at integer R≥2. This class is compact for weak convergence: tightness follows from the fixed environment marginal, compact simplex and deterministic radius tails, invariance is closed by continuity of the map, and each bound on an open radius set is closed by Portmanteau. Also ∫g is continuous on measures with the fixed environment marginal, via its common integrable bound. All empirical limits lie in K (open-set Portmanteau and the pathwise tail bounds). Every member of K has no boundary mass by the argument just given. Compactness implies sup_{ν∈K}ν(r≤ε)→0 as ε↓0: otherwise choose measures with positive closed shrinking-interval mass, take a convergent subsequence, and apply Portmanteau on every fixed closed interval [0,η], then let η↓0 to obtain boundary mass. Choose deterministic ε with sup≤δ. If the trajectory's limsup occupation fraction of {r<ε} exceeded δ, tightness gives a subsequential limit and the closed-set upper bound for {r≤ε}, contradiction. This proves (ii), without any irreducibility of the noise law or expectation of the upper envelope.

For (i), the nonlinear update is coordinatewise at most its linearization applied to the current input, so iteration of the nonnegative linear maps dominates the nonlinear state by the rare product applied to x_0. Negative top exponent implies exponential convergence to zero.

## 5. Exact critical birth rate with integrable log noise

The Perron normalization and weighted log identity in the bounded-noise companion remain exact for every time, no boundedness assumption. For any fixed positive starting vector, the norm exponent equals χ(b)−logρ. Even if ratios d_t,e_t are not bounded, Φ(y_t) differs from log norm by o(t): each length-four product at time t has all entries between exp(−C−Σ_{j=t−4}^{t−1}max_i|ξ_i(j)|) and exp(C+Σ max_i|ξ_i(j)|), so its output coordinate ratios have log magnitude bounded by twice this quantity. Integrability and stationarity imply max_i |ξ_i(t)|/t→0 a.s. by Borel–Cantelli. Thus telescoping and ergodicity again give nonnegative gap as limit of π_a n^{-1}Σg(e_t), where here g(e)=log(1−p+p exp e)−p e is the scalar Jensen gap (not the clipped observable above).

If the mismatch M_t is nonzero with positive probability, choose a>0 with P(|M_0|>a)>0. The exact ratio identity M_t=e_{t+2}+L(e_t)+L(e_{t+1}) and |L(e)|≤|e| imply some |e|>a/3 among these three times. The scalar gap g(e)>0 away from zero, indeed tends to infinity as e→±∞ because p∈(0,1), hence inf_{|e|≥a/3}g(e)>0. Count overlaps at most three and apply Birkhoff to the mismatch event to obtain a strictly positive exponent gap. This proves equality only if M=0 a.s. Conversely the exact diagonal-conjugacy product identity holds as before; D_t and inverse have log norms o(t) by the integrable-log Borel–Cantelli bound, so χ=logρ. In iid time, independent centered mismatch summands vanish a.s. iff both vanish a.s. (independent variables whose sum is almost surely zero must be constants, by independence and variance-free degeneracy; Gaussian also has finite variances), giving the stated criterion.

Continuity in log b follows from entrywise product comparison as before. Strict increase also follows by the length-seven block comparison from the bounded proof, but with uniform positive fractional improvement only on bounded-noise blocks. Avoid possible nonergodicity of the shift by seven: for each starting offset j=0,...,6, count good disjoint blocks with all seven triple magnitudes ≤H. By one-step ergodicity the sum of their counts through time n, divided by n, tends to P(good)>0 for sufficiently large H. There exists an offset (possibly depending on subsequence) with limsup good-block fraction per time ≥P(good)/7, by pigeonhole. For each offset products at b'≥b compare on all blocks, and improve by a uniform positive scalar on good blocks; fixed initial and terminal incomplete block log norms are o(n) (for terminal, bounded log entries o(n) and positive adult loops or, using comparison on a positive vector, per-step min and max column sums). The norm growth exponent exists along all times and shifted initial offsets. Therefore χ(b')−χ(b)>0. Alternatively use overlapping-block comparison and pick disjoint fixed-length intervals greedily, at least one seventh of all good starts, with uniform nondecrease on intervening matrices.

For b=0, A^0 becomes lower triangular with only adult row possibly nonzero after two time steps; its positive adult self-loop product has exponent log c. The norm differs from that product by a fixed finite random prefactor after these first two steps (adult coordinate positive from adult initially), so χ(0)=log c<0 by ergodicity. Kingman gives χ(0)=inf_n E log||Q_n(0)||/n (integrable upper/lower bounds). Choose n fixed with expectation negative. As b↓0, product entries converge pointwise and monotonically to those at b=0. Log norms for b∈[0,1] are bounded below by adult loop log product and above by sum of per-step log upper entry bounds, both integrable. Dominated convergence gives E log||Q_n(b)||<0 for all sufficiently small b. Kingman then χ(b)<0 there. At large b, positive logρ implies χ>0. Continuity and strict increase yield a unique zero, and the equality criterion implies the deterministic threshold if mismatch vanishes, otherwise a strict decrease.

This concludes the iid Gaussian result and the proposed broader stationary ergodic integrable-log extension, under bounded habitat assumption retained from the source. The critical zero itself, stationary positive-state uniqueness, fluctuation scales, and unbounded habitat are not addressed.
