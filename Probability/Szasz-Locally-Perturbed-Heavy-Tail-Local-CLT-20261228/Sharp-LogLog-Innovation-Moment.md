# Sharp logarithmic-logarithmic moment for the finite-defect Szász local limit profile

Independently internally audited. Same source/program, not a separate conjecture solution. Dependency exact finite-site candidate Szasz-LocallyPerturbed-HeavyTail-Walk-FiniteSite-Exact-Uniform-LocalCentralLimit-MatrixWiener-RecurrentTrace-StationaryProfile-Companion-20261228.md, 12278 bytes. Hypercube lane independently corroborated and proposed the sharp moment extension; credit that independent contribution.

## Statement

Keep the parent homogeneous two-dimensional coordinate jump kernel p(±m e_i)=C/m³, C=(4ζ(3))^−1. Fix arbitrary finite exceptional site set S and arbitrary displacement probabilities q_i at s_i∈S, not necessarily finitely supported, and assume irreducibility. Let Y_i have law q_i. The exact criterion for a bounded positive invariant density is
E log log(e^e+|Y_i|)<∞ for every i.
Under this criterion the invariant density can be uniquely normalized by π(y)→1 at infinity and the parent's exact Fourier matrix formula and uniform all-x,y Gaussian local limit hold unchanged (b_n=√(n log n), covariance CId). If any of these moments is infinite, every nonzero positive invariant measure has density tending to +∞ as |y|→∞. This negative conclusion concerns bounded normalized profiles, not existence of pointwise limits at individual sites with an unbounded profile.

The source's nearest-neighbor replacement lies strictly within the positive class. This is a finite-exception theorem, not a claim on growing defects or full Lorentz gas. All primary/recurrence citations and provisional priority caveat from parent retained.

## 1. Potential and sharp moment necessity

Let d(k)=1−φ(k)=C|k|²log(1/|k|)+O(|k|²) uniformly at zero. The recurrent potential a(w)=∫(1−cos(k·w))/d(k) dk/(2π)² satisfies
a(w)∼(2πC)^−1 loglog |w| as |w|→∞,
and a(w)≤K loglog(e^e+|w|) everywhere. To see this, outside a fixed small disk integrals are bounded uniformly. In the disk, replacing 1/d by 1/[C r²log(1/r)] changes the integral by O(1), because the difference is O(1/[r²log²(1/r)]) and angular numerator is bounded. Rotational angular integration gives 2π(1−J_0(r|w|)), where J_0 is the circle-average cosine; J_0(t)→0 by the Riemann–Lebesgue lemma for the integrable density of a coordinate of the uniform circle law. Also |1−J_0(t)|≤t²/2. For any fixed A>1, the radial integral over r<A/|w| is O_A(1/log|w|). Over A/|w|≤r≤δ, make |J_0|≤ε by choosing A large; the integral of 1/[r log(1/r)] there equals loglog|w|+O_A,δ(1). Let ε→0 after |w|→∞. This proves the exact constant and uniformity in direction (angular identity independent of direction; O(1) comparison uniform).

As in parent, Q recurrent via repetition of finite irreducible trace on S. Let ν be its positive stationary probability, and define excursion occupation m(y)=Σ_i ν_i E_{s_i}Σ_{j=0}^{τS−1}1{X_j=y}. It is invariant, m(s_i)=ν_i, and for y outside S,
m(y)=Σ_i ν_i Σ_{z∉S}q_i(z−s_i) G_S(z,y).
Even without any innovation moments m(y)<∞ for each y: G_S(z,y)≤G_S(y,y)<∞ by hitting y first. It is positive by irreducibility. For fixed z outside S and any t∈S, the killed Green subtraction proof in parent gives the finite limit
G_S(z,y)→a(z−t)−E_z a(X_{τS}−t)≥a(z−t)−max_{u∈S}a(u−t).
Also 0≤G_S(z,y)≤G_S(z,z)≤G_{ {t} }(z,z)=2a(z−t) by symmetry, hitting z, and killing monotonicity. If the stated innovation moments are finite, summation gives boundedness of m and dominated convergence to a finite limit, strictly positive by parent's fixed positive-probability path to remote z with a(z−t)>max_S a. If some moment is infinite, Fatou and the lower limiting bound show m(y)→∞ along every sequence |y|→∞ because that ν_i>0 and a(z−t) has exact loglog order. The unique positive invariant density up to a multiplicative factor follows by time reversal with respect to m: for any positive invariant measure m', finite at each site, f=m'/m is a nonnegative harmonic function of the reversed recurrent irreducible chain. Stopping at first hitting y gives f(x)≥f(y) by Fatou (martingale expectation preserved at finite stops), and interchanging x,y gives equality. This proves necessity and positive-measure uniqueness. In the finite moment case m bounded away from zero as before.

## 2. Fourier integrability and small-o convolution estimate

Let ψ_i(k)=E exp(ik·Y_i). The parent's h_i Fourier integral still exists absolutely, since near zero
|ψ_i−φ|≤E min(2,|k| |Y_i|)+d(k).
For R≥0 the radial integral
∫_0^δ min(2,r R) dr/[r log(1/r)]≤K loglog(e^e+R).
Indeed if R bounded it is a finite constant; otherwise split at 1/R, first portion ≤1/log R, second ≤2(loglog R−loglog(1/δ)). This gives L¹ Fourier domination of |ψ_i−φ|/(1−|φ|), and hence Σ_l||H_{i,l}||∞<∞ by triangle inequality inside the integral and geometric summation. Also h_i(y)→0 and (Id−P)h_i=q_i(·−s_i)−p(·−s_i), unchanged.

We need more than summability for the very late convolution tail; exact useful bound is
||H_{i,l}||∞=o(1/[(1+l)log(2+l)loglog(l+e^e)]).
For large l write b=√(l log l). On |k|≤b^−1/2 split expectation according to |Y_i|≤b^{1/4}. The small-Y term is ≤b^−1/4 uniformly there; the large-Y term is at most twice P(|Y_i|>b^{1/4})=o(1/loglog l), by finite expectation of loglog(e^e+|Y_i|) and the elementary tail fact tP(L>t)→0 for integrable nonnegative L. Also d(k)=O(b^−1 log b) uniformly in this region. Thus sup |ψ_i−φ|=o(1/loglog l) on this disk. Multiply by the homogeneous estimate ∫|φ|^l=O(1/(l log l)). On the complement of the disk, the local lower bound d≥c b^−1 log b on the small-fixed-ball annulus makes |φ|^l exponentially small in l b^−1 log b; outside fixed ball ordinary spectral gap. Together these yield the displayed small-o estimate.

## 3. Matrix inversion at the optimal weight

Use the parent exact matrix D(z)=Id−Σ z^{l+1}H_l(S,S) and its first-return identities. Invertibility on closed disk is unchanged: on z≠1 use first-return phase argument; at z=1 any left-null vector gives bounded decaying signed invariant H from the h_i, and H/m bounded harmonic for reversed recurrent chain, forcing it identically zero. Invariant positive lower bound from §1 remains valid. All these steps need only the proven summability/integrability.

By ordinary matrix Wiener, reciprocal coefficients c_j are summable. Their required sharper pointwise bound is the same little-o weight as H. Set W_j=(1+j)log(2+j)loglog(j+e^e); it is positive, increasing, and sup_n W_n/W_floor(n/2)<∞. Define ||v||_W=sup_j W_j||v_j|| and c0(W) as those sequences for which W_j||v_j||→0. This space is closed in its weighted sup norm, and convolution of v,w in ℓ¹∩c0(W) stays there. Indeed splitting at j=n/2 yields
||v*w||_W≤K(||v||_W||w||_1+||v||_1||w||_W).
For convergence to zero use simultaneous finite truncations of both sequences in ℓ¹ and weighted sup, and this same inequality. Every D coefficient lies in this space. Truncate summable c to c^M (finitely supported), choose e=Id−D*c^M with ||e||_1<K^−1. Then e∈ℓ¹∩c0(W). Inductively ||e^{*k}||_W≤k K^{k−1}||e||_1^{k−1}||e||_W. The Neumann series converges in ℓ¹ and weighted sup, and by closedness in c0(W); c=c^M*Σ e^k is therefore in c0(W). This argument does not require the reciprocal coefficients to be nonnegative or commute.

## 4. Exact uniform limits

Convolution at targets in S again Q^n(x,S)=Σ_{j≤n} p_{n−j}(S−x)c_j. Fixed j and j≤n/2 arguments in parent are unaltered. For j>n/2, sup ||c_j||=o(1/W_n) by weighted little-o and finite doubling. Multiplying by Σ_{l≤n/2}sup_z p_l(z)=O(loglog n) gives o(1/(n log n)). Hence the same uniform origin-set LLT and uniform bound for Q^n(x,S), and its logarithmic-logarithmic partial sum. Inserting into Duhamel, the analogous late-l estimate with H_{i,l} gives o(1/(n log n)); all earlier terms follow summable domination. This proves parent's stationary-profile LLT unchanged. In particular formula π=1+1ᵀD(1)^−1 h remains valid, with positivity and normalization from invariance and the LLT. It equals the unique positive normalized m found in §1.

No assertion is made for absence of the weighted little-o local limit with arbitrary unbounded invariant profile; the exact obstruction is specifically to bounded positive densities normalized at spatial infinity. Both mathematical proof and current prior need independent review. 
