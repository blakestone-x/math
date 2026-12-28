# Abstract randomly switched oscillator: exponential second moment versus the actual sample-path clock

Two independent mathematical/source audits passed. Historical priority and external review remain provisional. No physical design, energy harvesting or engineering claim.

## Source and precise distinction

G. Aquino and M. Bologna, “Noise-induced resonant acceleration of a charge in an intermittent magnetic field: an exact solution for ergodic and non-ergodic fluctuations,” arXiv:2511.15939v4, 17 Jan 2026, https://arxiv.org/pdf/2511.15939 ; Chaos Solitons Fractals DOI 10.1016/j.chaos.2025.117670. Their transformed scalar Eq. (7) is an oscillator with squared frequency ω(t)^2/4, with complex solution and a unit-modulus phase relating it to the original position in Eq. (6). At abrupt switches the transformed solution and derivative are continuous. Eq. (25) already gives a Laplace-domain second-moment solution for general waiting-time densities. Page 5, Fig. 3 and adjacent text identify one real positive pole for specific Mittag–Leffler and Pareto waiting laws and describe poor sample convergence for heavy-tailed waiting. The broad concluding statement on p. 6 is exponential second-moment growth whenever a nonzero background is present; the authors explicitly recognize periodic stable bands in the preceding section. We do NOT claim they assert positive quenched time Lyapunov exponent, nor is periodic stability new here. The point is an exact uniform-in-time mathematical proof for the broad full-support class, a precise strict separation of typical and annealed rates, and atomic exceptions to the unrestricted measure-valued interpretation of the broad wording.

Mandatory prior: K. A. Loparo and X. Feng, “Lyapunov Exponent and Rotation Number of Two-Dimensional Linear Stochastic Systems with Telegraphic Noise,” SIAM J Appl Math 53 (1993), DOI 10.1137/0153017, explicitly establishes positivity for random harmonic oscillator with general telegraphic noise; see official abstract https://epubs.siam.org/doi/abs/10.1137/0153017. Almost sure instability and perturbative results also DOI 10.1137/0150044. We do not claim a new classical positivity mechanism. M. Ogura and C. F. Martin, “Stability analysis of linear systems subject to regenerative switchings,” arXiv:1403.6764, https://arxiv.org/pdf/1403.6764, Theorem 7 and Assumption A2 (pp. 5–6), gives the spectral-radius criterion under essentially bounded regenerative cycle lengths, so applying it to exponentially shifted systems gives the corresponding growth exponent in that scope. Their framework and the exact source moment resolvent are explicitly credited. Here the cycle lengths are unbounded and may have no positive moments whatsoever; uniform endpoint bounds on the tilted renewal and the observation Gram argument remove this obstruction. Classical Furstenberg iid matrix theorem and inverse stable renewal limit are used directly. Preliminary conventional web and exact repository ID checks did not locate this combined theorem. Current specialized direct priority check remains pending; no first-discovery claim.

## 1. Theorem

Let a,b>0, a≠b. Let independent positive finite dwell times (τ_j) have common probability law μ on (0,∞), with full topological support: every open interval there has positive probability. This allows singular or atomic laws with dense support and no moments. Starting at a fresh a-phase at time 0, alternate scalar equations u″+a²u=0 and u″+b²u=0, joining u,u′ continuously. Let X(t)=(u(t),u′(t)), with any fixed nonzero real or complex initial vector. Define
 E_c(v) = [[cos(cv), sin(cv)/c],[-c sin(cv), cos(cv)]],
 S_j=τ_{2j-1}+τ_{2j}, M_j=E_b(τ_{2j})E_a(τ_{2j-1}),
 R_n=Σ_{j≤n}S_j, C(t)=max{n:R_n≤t}, Y_n=M_n⋯M_1 X(0).

(i) There is a strictly positive Lyapunov exponent λ per cycle such that log||X(t)||=λ C(t)+o(C(t)) almost surely as t→∞. Consequently log||X(t)||/t→λ/(2 Eτ), interpreted as zero when the mean diverges. Norm is Euclidean phase norm, not the instantaneous scalar |u| which can vanish.

(ii) If P(τ>t) is regularly varying of index -α, 0<α<1, set B(t)=1/P(S_1>t). Then log||X(t)||/B(t) converges in distribution to λ I_α(1), where I_α(t)=inf{v:D_α(v)>t} for a stable subordinator with Laplace exponent Γ(1-α)q^α. Thus λ is a per-cycle constant, not a rate per second. The conventional stable limit is credited, and the clock need not be independent of the random matrices.

(iii) On the real vector space Sym(2) define K_z(H)=E[e^{-z S_1} M_1 H M_1^T] for real z≥0. There is a unique s>0 with spectral radius r(K_s)=1. For constants positive and finite depending only on a,b,μ,
 c e^{st}||X(0)||² ≤ E||X(t)||² ≤ C e^{st}||X(0)||²  (all t≥0),
 c′ e^{st}||X(0)||² ≤ E|u(t)|² ≤ C′ e^{st}||X(0)||² (all sufficiently large t).
 In particular both logarithmic moment rates equal s. No claim exact exponential prefactor, convergence of normalized matrices, or general result for a=0 or b=0 is made.

(iv) If Eτ<∞, the inequality between annealed and twice quenched rates is strict: s>2λ/E S_1. For infinite mean, s>0 versus zero quenched time exponent. This is a quantitative conceptual explanation for the slow empirical sampling described in the source, not a sample-complexity bound.

(v) Even without full support, if the common law has support with a finite accumulation point (in [0,∞)), the phase-norm conclusions (i), (ii), (iii) still hold: merely the scalar-output lower and strict inequality proof below use full support. Atoms on resonant lattices can fail exponential growth (see Section 7). The source's example densities have full support; this is not a counterexample to those examples or a claim about all possible densities' scalar asymptotics.

Proof below applies to fixed nonzero real initial vectors; for complex vectors apply to real and imaginary parts and use sums of squared norms. For the almost sure statement take the intersection over the two fixed nonzero parts and use log of sums. Starting with the b-phase swaps a,b.

## 2. Positive per-cycle exponent

E_c(v) is conjugate to a rotation, uniformly bounded with bounded inverse for all v∈R. M_j consequently lies in a fixed compact subset of SL(2,R), and all intermediate partial-cycle products and inverses are uniformly bounded. S_j>0 and iid, so R_n tends almost surely to infinity.

The closed group generated by the support of M contains both entire one-parameter rotation families E_a(t), E_b(t). Indeed, for t,t′ in the dwell support and fixed u there, products M(t,u)M(t′,u)^−1 (when varying the b dwell) give E_b(t−t′); inverses in the opposite order with fixed b dwell give E_a(t−t′). More explicitly, writing M(v,w)=E_b(w)E_a(v), M(v,w)M(v,w′)^−1=E_b(w−w′), and M(v,w)^−1 M(v′,w)=E_a(v′−v). A finite accumulation point gives a sequence of nonzero differences tending to zero. The closed additive subgroup generated by differences is therefore all R (full support is more than needed). All pairs of support points produce matrices in the support by continuity and independence.

The group is noncompact: E_b(π/(2b)) E_a(π/(2a))=diag(−a/b,−b/a), whose positive powers escape compact sets. It is strongly irreducible on R² since its continuous rotation subgroup moves projective lines transitively. Furstenberg's iid SL(2,R) positivity theorem therefore yields λ>0 and almost surely log||Y_n||/n→λ for any fixed nonzero initial vector. The logarithmic norms and inverse norms are uniformly bounded per step, hence dominated convergence also gives convergence of the mean logarithmic rate. Intermediate partial-cycle matrices have bounded condition numbers; log||X(t)||−log||Y_{C(t)}|| is bounded uniformly t. The renewal strong law gives C(t)/t→1/E S or 0. In the infinite mean case this follows also by truncation and the ordinary SLLN. This proves (i).

For (ii), the standard regularly varying renewal-clock limit gives C(t)/B(t)⇒I_α(1). One can obtain this directly from n-step sum convergence: P(S>t)∼2P(τ>t) by subexponential regular variation, and 1−E e^{-q S/t}∼Γ(1−α)q^α P(S>t) for fixed q>0. Thus R_{⌊vB(t)⌋}/t⇒D_α(v). Since the stable distribution is continuous and C(t) is its renewal inverse, at each v>0 the corresponding tail probabilities converge. The almost sure ratio in (i) and Slutsky give (ii), with no independence between clock and products assumed.

## 3. Unique Perron root

Fix z≥0. For every real symmetric H≥0, H≠0, K_z(H)>0 in positive definite order. It suffices to work with H=xx^T: if a nonzero linear functional vanished on E_b(w)E_a(v)x for every support pair v,w, fix v and view as an analytic function of w. The finite accumulation condition forces identical vanishing in w, impossible since rotations E_b(w) traverse projective space. So its expected squared value is positive. The same argument or duality shows K_z^* is strictly positive on nonzero PSD matrices. Finite-dimensional cone Perron–Frobenius gives positive definite left and right eigenmatrices at the spectral radius, which is positive and simple. This follows from the standard strongly positive map theorem for the proper PSD cone.

The function r(K_z) is continuous (bounded matrix M and dominated convergence). It tends to zero as z→∞ since S>0. It is strictly decreasing: K_z−K_{z′} is strongly positive for z<z′, by exactly the preceding argument with a strictly positive multiplier; pairing the positive dual PF matrix of K_z and primal one of K_{z′} gives r(K_z)>r(K_{z′}).

At z=0, E||Y_n||²=tr K_0^n(xx^T). Jensen and mean log growth imply liminf n^−1 log E||Y_n||²≥2λ. Hence r(K_0)≥e^{2λ}>1 by the finite-dimensional spectral-radius formula. The intermediate value theorem gives a unique s>0. The source Eq. (25) already identifies the matrix moment transform; existence and uniqueness of its positive spectral root for arbitrary full-support waits and all-time bounds are the present scope.

## 4. Change of measure without any original dwell moments

Let L>0 satisfy K_s^*(L)=L. Define V(x)=x^T Lx, comparable to ||x||². There exist constants 0<m≤M<∞ such that m≤V(M_j x)/V(x)≤M for all nonzero x and every dwell pair. The PF identity means that the nonnegative factor
 G(x,v,w)=e^{-s(v+w)} V(E_b(w)E_a(v)x)/V(x)
 has expectation 1 under the original dwell pair law. At each epoch, given the current state x, change the law of its next pair by this factor. This constructs an infinite tilted path law Q by successive probability kernels. On the first n complete pairs its Radon–Nikodym derivative relative to the original law P telescopes to e^{-s R_n} V(Y_n)/V(x0). No optional stopping or interchange of unbounded martingales is needed.

Under Q, the next duration conditional on all information at an epoch has upper tail at most M e^{-s u}. Also, for a fixed δ>0 with P(S≥δ)>0, the conditional probability of S≥δ is at least p=m E_P[e^{-sS};S≥δ]>0. These bounds imply nonexplosion and a uniform bound A on the expected number of epochs R_n (including 0) in ANY unit interval [r,r+1], under Q for any starting state. To see this, on reaching the first epoch in that interval, count subsequent draws until k=⌊1/δ⌋+1 durations at least δ have occurred. At that point the sum of durations exceeds 1. The expected number of draws needed is at most k/p, because at every draw the conditional probability of a long duration is at least p; conditional waiting tails for the next success are bounded by (1−p)^j. The first epoch index is a stopping index for the pair filtration. Hence A=1+k/p works independently of r. The same probability bound ensures infinitely many long durations almost surely.

An important consequence is uniform tightness of the age A_Q(t)=t−R_{C(t)} at deterministic time t under Q. For h≥0,
 Q(A_Q(t)>h)=Σ_n E_Q[1_{R_n<t−h} Q(S_{n+1}>t−R_n|F_n)]
 ≤ M Σ_{j≥⌊h⌋} e^{-sj} E_Q[# epochs in [t−j−1,t−j]]
 ≤ M A Σ_{j≥⌊h⌋} e^{-sj}.
 Here one may use half-open intervals to avoid double counting; negative time intervals contain no epochs. This argument works for arbitrary atoms, including arithmetic duration laws.

## 5. Exact exponential two-sided phase bound

On the original path, for any t, condition on the last epoch R_n≤t<R_{n+1}. All partial-cycle propagators and their inverses are uniformly bounded, giving
 E_P V(X(t)) ≍ Σ_n E_P[1_{R_n≤t} V(Y_n) P(S>t−R_n)].
 Each term uses the independent original next pair. Changing only its completed n-pair history converts the right side into
 V(x0)e^{st} Σ_n E_Q[1_{R_n≤t} e^{-s(t−R_n)} P(S>t−R_n)].
 The sum is bounded above by A Σ_{j≥0} e^{-sj}. For a lower bound, at any epoch and age h≥0, Q(S_{n+1}>h|F_n)≤ M e^{-sh} P(S>h). Thus the sum is at least M^−1 Σ_n Q(R_n≤t<R_{n+1})=1/M. These are exact deterministic-time inequalities, including possible atoms at t, using the convention that the completed endpoint belongs to the next epoch. Nonnegative Tonelli justifies summing. This establishes the phase part of (iii).

Unlike the bounded-cycle stability criterion, these arguments use no upper bound or mean for the original duration. The only temporal tail suppression occurs in the precisely normalized PF-tilted law.

## 6. Scalar output and strict annealed/quenched gap

For the output assume full support. Choose any ℓ0>0 and set r=t−ℓ0. Fix K large enough that Q(A_Q(r)≤K)≥1/2 for every r≥0, by Section 4. For each potential last epoch before r, restrict to R_n≤r and h=r−R_n∈[0,K]. Under the original law, impose on the next dwell pair v∈(h+ℓ0/4,h+ℓ0/2), w>h+ℓ0−v. These events ensure first switch after r, second switch after t. In particular n really is C(r) under the original law, so contributions for distinct n are disjoint. The observed scalar at t is the row
 B_h(v) x = e_1^T E_b(h+ℓ0−v) E_a(v) x
 evaluated at x=Y_n. For each h, rows B_h(v) over the indicated open interval span R². Indeed B_h′(v)=e_1^T E_b(h+ℓ0−v)(A_a−A_b)E_a(v), where A_c=[[0,1],[-c²,0]]. Multiplying both rows on the right by E_a(v)^−1, their determinant has magnitude |a²−b²| (sin(b(h+ℓ0−v))/b)^2; this is nonzero except at isolated v. Hence for every unit x the scalar B_h(v)x does not vanish identically in that interval.

The integral of |B_h(v)x|² against μ(dv) restricted to this interval, times P(w>h+ℓ0−v), is uniformly bounded below by a positive constant over (h,x)∈[0,K]×unit circle. Indeed w survival is at least P(w>ℓ0)>0; for any convergent sequence (h_j,x_j)→(h,x), the strict interval indicator is eventually 1 at each point strictly inside the limiting interval, and B is continuous. Fatou's lemma then gives lower semicontinuity of the integral without the survival factor; it is strictly positive at each point by full support and the spanning assertion. Compactness gives the uniform minimum. This proof does not require a density.

Sum the disjoint contributions and change measure on each completed history only, as in Section 5. It yields
 E_P |u(t)|² ≥ c V(x0)e^{sr} Σ_n E_Q[1_{R_n≤r, r−R_n≤K} e^{-s(r−R_n)}]
 ≥ c V(x0)e^{s(t−ℓ0)} e^{-sK} Q(A_Q(r)≤K)
 ≥ c′e^{st}||x0||².
 In the middle inequality every path with actual tilted age ≤K has at least that corresponding epoch in the nonnegative sum. The upper follows from the phase bound. This proves the output statement for t≥ℓ0 without assuming finite mean.

For strict separation with finite mean, use the same G as above under each original conditional dwell law. Since S has unbounded support, there exists H such that M e^{-sH}≤1/2 and P(S≥H)>0. Then G≤1/2 on this event uniformly in current state. From log z≤z−1 and strict gap at z≤1/2, E_P[log G|F_n]≤−(log 2−1/2)P(S≥H)=−η<0 . The expectation is finite since E S finite and the V-ratio bounded. Summing n steps by telescoping gives
 −s n E S + E_P log(V(Y_n)/V(x0)) ≤ −nη.
 Divide by n, use Section 2 mean logarithmic convergence and V-comparability to conclude s E S ≥2λ+η. This strict rate separation is not claimed for bounded-support laws by this argument.

## 7. Exact scope and resonant atomic obstruction

If a=b>0, E_a(t) is a single bounded rotation family, so both phase growth rates vanish for any switching; this is the trivial transformed-system degeneracy. If a,b>0 unequal are rationally commensurate, choose h>0 with ah,bh both integer multiples of π and take any nondegenerate iid waiting distribution supported on positive integer multiples of h, e.g. probabilities 1/2 at h and 2h. Then each individual completed dwell transition is ±I. Every intermediate partial transition is uniformly bounded. All phase and scalar moments of each fixed initial vector are bounded in time, irrespective of the mean (one can also give the integer multiple distribution infinite mean). This is a genuinely random, not deterministic periodic, counterexample to an unrestricted arbitrary measure interpretation of exponential moment growth. The source formulates its trajectories primarily with waiting densities; this atomic example is therefore not asserted to contradict its specific density examples. Source already includes stable deterministic periodic waiting intervals; that observation is credited.

There is no complete classification of finite atomic supports, no result for frequencies equal to zero, no assertion about nonlinear or dissipative systems, and no hardware or practical acceleration claim. The exact statistical conclusion is a mathematically sharp growth-rate distinction for an explicitly defined linear random oscillator model. A typical infinite-mean path has zero physical-time exponential growth although its ensemble second moment has strictly positive exponential growth.

[Exact prefactor companion](Exact-Second-Moment-Prefactor.md) · [Geometry audit](Audit-Geometry.md) · [Hypercube audit](Audit-Hypercube.md).
