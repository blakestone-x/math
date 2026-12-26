# Exact time-dependent duplet law and total-variation cutoff in the perturbed compromise process

Research manuscript, December 26, 2026. Independently internally audited; no first-priority or external acceptance claim.

## 1. Source and main theorem

P. L. Krapivsky and A. Yu. Plakhov, *Finite-time consensus in a compromise process*, J. Phys. A: Mathematical and Theoretical 59, 015001 (2026), DOI 10.1088/1751-8121/ae31c1, arXiv:2509.01024v3, https://arxiv.org/pdf/2509.01024. In Section VI, printed pp.6–7, the authors introduce a noise-perturbed variant of their compromise process where, after interacting, two agents acquire the same slightly perturbed average. With independent continuous perturbation, coincidences of opinions can be newly created only as pairs, so every configuration consists of singletons and duplets. All unordered pairs of agents have rate 1 in continuous time. They derive a closed birth–death equation (39) for the number of duplets M_N(t), initially M_N(0)=0. They explicitly leave its transient solution for future work and find only its stationary distribution.

Let N≥2 and q=floor(N/2). On {0,1,...,q}, define
       λ_m=binomial(N−2m,2)=(N−2m)(N−2m−1)/2,
       μ_m=4 binomial(m,2)=2m(m−1).
The process jumps m→m+1 at rate λ_m and m→m−1 at rate μ_m. Boundary λ_q=0, μ_0=μ_1=0. This is exactly the process of Eqs.38–39. Its state 0 is transient and its recurrent class is {1,...,q}; denote the latter's unique stationary distribution, extended by π_N(0)=0, by π_N.

Theorem. Write ρ_j=j(2N−1−2j) for 0≤j≤q and let B_k(x)=binomial(x,k). For k=0,...,q, every t≥0, set
   H_k(t)= (∏_(i=0)^(k−1) λ_i)
                  Σ_(j=0)^k e^(−ρ_j t) / ∏_(0≤l≤k, l≠j)(ρ_l−ρ_j).      (1)
An empty product has value 1. The exact transient master equation solution from zero is
          P(M_N(t)=m)=Σ_(k=m)^q (−1)^(k−m) binomial(k,m) H_k(t),          (2)
where 0≤m≤q. All rates ρ_0,...,ρ_q are distinct, and these are all eigenvalue magnitudes of the complete generator (including transient 0).

Moreover, let Φ denote the standard normal distribution function and
              t_N(c)= (log N)/(4N) + c/N
for any fixed real c. Then as N→∞ along all integers, the distribution of
              (M_N(t_N(c))−N/4)/√N
converges to the normal law with mean −e^(−2c)/4 and variance 1/16. The same normalized variable under π_N converges to centered normal with variance 1/16. The total-variation distance has the precise profile
 lim_(N→∞) d_TV(Law(M_N(t_N(c))),π_N)
                    = 2 Φ(e^(−2c)/2)−1.                               (3)
Thus this chain from its specified initial configuration has total-variation cutoff at (log N)/(4N), with window 1/N and explicit limit profile. The worst-case initial-state mixing time is not asserted. Time normalization is the source's per-unordered-pair rate one, not rate one for the entire graph.

The result concerns the exact perturbed duplet model only. It does not claim that the equal-opinion cluster process in the unperturbed compromise model is Markov on cluster sizes, and does not resolve Appendix A's separate uncontrolled approximation.

## 2. Exact closed triangular moment hierarchy

Let L be the generator acting on functions of m:
 Lf(m)=λ_m(f(m+1)−f(m))+μ_m(f(m−1)−f(m)).
At boundaries, terms whose coefficients are zero are interpreted as zero; the binomial polynomials can be evaluated at arbitrary real arguments, so no boundary extrapolation of probabilities is needed.

We prove the exact identity for k≥1,
                   L B_k = λ_(k−1) B_(k−1) −ρ_k B_k.                  (4)
Use polynomial binomial identities
 B_k(m+1)−B_k(m)=B_(k−1)(m),
 B_k(m−1)−B_k(m)=−binomial(m−1,k−1),
 m binomial(m−1,k−1)=k B_k(m),
 m B_(k−1)(m)=(k−1)B_(k−1)(m)+k B_k(m).
Iterating the last identity gives
 m² B_(k−1)=(k−1)²B_(k−1)+k(2k−1)B_k+k(k+1)B_(k+1).
Since λ_m=2m²−(2N−1)m+N(N−1)/2, the birth term in L B_k has B_(k−1) coefficient λ_(k−1), B_k coefficient k(4k−2N−1), and B_(k+1) coefficient 2k(k+1). The death term is
 −μ_m binomial(m−1,k−1)=−2k(m−1)B_k
                    =−2k(k−1)B_k−2k(k+1)B_(k+1).
The B_(k+1) terms cancel and the B_k coefficient sums to −k(2N−1−2k), establishing (4). Also L B_0=0.

The restricted binomial polynomials B_0,...,B_q form a basis on {0,...,q} (triangular values with diagonal one). Consequently (4) gives a triangular representation of L and its full eigenvalues −ρ_j. For j=0,...,q−1,
               ρ_(j+1)−ρ_j=2N−3−4j>0,
because j≤floor(N/2)−1. Thus all eigenvalues are simple, including 0. The largest ρ_q equals λ_0, the departure rate from the transient state; these formulas also cover N=2, where the recurrent state is the single state 1.

Define h_k(t)=E B_k(M_N(t)) from start M_N(0)=0. Dynkin's formula in the finite-state chain and (4) yield h_0(t)=1 and, for 1≤k≤q,
 h'_k(t)=λ_(k−1) h_(k−1)(t)−ρ_k h_k(t),        h_k(0)=0.               (5)
For Laplace argument z>0, the Laplace transforms satisfy
       Htilde_k(z)=[∏_(i=0)^(k−1) λ_i]/[∏_(j=0)^k (z+ρ_j)].
The poles are distinct, so decomposing by residues and taking inverse transforms gives exactly (1), that is, h_k(t)=H_k(t). This is an explicit finite combination of exponentials with elementary rational coefficients, not an unspecified matrix exponential. In particular each stationary factorial moment is
             H_k(∞)=[∏_(i=0)^(k−1) λ_i]/[∏_(j=1)^k ρ_j].
For arbitrary times, expand the probability generating function identically as
 E z^(M_N(t))= Σ_(k=0)^q H_k(t)(z−1)^k.
Differentiation or coefficient extraction gives (2). Hence the displayed solution exactly satisfies Eq.39 and the initial condition, because it was derived from the same chain and uniquely recovers the finite probability mass. No positivity of individual alternating terms is assumed; their sum is a probability.

As a numerical check for N=4, q=2, λ_0=6, λ_1=1, μ_2=4, ρ_1=5, ρ_2=6. Formula (1) gives H_1(t)=6(1−e^(−5t))/5, H_2(t)=1/5−(6/5)e^(−5t)+e^(−6t). Formula (2) then yields p_0=e^(−6t), p_2=1/5−(6/5)e^(−5t)+e^(−6t), p_1=4/5+(6/5)e^(−5t)−2e^(−6t), all matching the direct equations.

## 3. Fluctuation limit around the cutoff

Rescale time by u=Nt and put Y_N(u)=M_N(u/N). Its jump rates are λ_m/N and μ_m/N. For all integer states,
         λ_m−μ_m= N(N−1)/2 −(2N−3)m.
Set a_N=(2N−3)/N, κ_N=N(N−1)/(2(2N−3)); then a_N→2 and κ_N=N/4+O(1). For N sufficiently large a_N≥1.

There is a compensated-counting-process, square-integrable martingale R_N with initial value zero such that
    Y_N(u)=Y_N(0)+∫_0^u a_N(κ_N−Y_N(s))ds+R_N(u).
Its predictable quadratic variation has density (λ_(Y_N(s−))+μ_(Y_N(s−)))/N with respect to du. It has jumps of size ±1. These identities follow directly from the generator or compensation of the up/down jump counters. Multiplying the linear evolution by an integrating factor gives, for every deterministic u,
 (Y_N(u)−κ_N)/√N
    = e^(−a_Nu)(Y_N(0)−κ_N)/√N
       +∫_0^u e^(−a_N(u−s)) dR_N(s)/√N.                              (6)
The integral is against a deterministic bounded function for each terminal u; there is no future-dependent stochastic integrand.

Let
           b_N(m)=(λ_m+μ_m)/N².
This is uniformly bounded on the state space, and uniformly in m it differs by O(1/N) from the continuous function b(m/N)=1/2−2(m/N)+4(m/N)². In particular b(1/4)=1/4. The martingale isometry in (6) gives for all u≥0, uniformly over deterministic or random starting states,
 E[(Y_N(u)/N−κ_N/N)²] ≤ C e^(−2a_Nu)+C/N.                            (7)
For this, the first term of (6) divided by √N is bounded by C e^(−a_Nu) because Y_N(0) lies in [0,q], and the stochastic integral divided by √N has variance at most (C/N)∫_0^u e^(−2a_N(u−s))ds. The factor 2 in the squared-sum bound avoids any need for orthogonality to a random initial state. Hence
 sup_(u≥s_N) E|Y_N(u)/N−1/4|→0 whenever s_N→∞.

Let u_N→∞ be any deterministic sequence and consider the terminal stochastic integral in (6). For each N the process of integration up to s≤u_N is a square-integrable martingale, whose jumps have magnitude at most1/√N. Its total predictable quadratic variation is
               V_N=∫_0^u_N e^(−2a_N(u_N−s)) b_N(Y_N(s−))ds.
We show V_N→1/16 in L¹. For any fixed T>0, split the integral at u_N−T (for sufficiently large N). The part before that time is bounded by C e^(−2a_N T), because b_N is uniformly bounded and a_N bounded below. Over the remaining interval u_N−T≤s≤u_N, (7) and continuity (indeed Lipschitz on [0,1/2]) of b imply sup E|b_N(Y_N(s−))−1/4|→0. Deterministic times s have zero probability of a jump, so the left limits cause no difficulty. Integrating and comparing with (1/4)∫_0^u_N e^(−2a_N(u_N−s))ds gives the convergence by first letting N→∞ and then T→∞, because this deterministic integral tends (1/4)/(2·2)=1/16.

The standard terminal martingale central limit theorem applies to this sequence of compensated-jump stochastic integrals: the predictable quadratic variations converge in probability to deterministic 1/16 and the conditional Lindeberg condition follows from the deterministic jump bound1/√N (there are no jumps exceeding any fixed threshold for sufficiently large N). One may use the usual continuous-time martingale triangular-array CLT, e.g. Rebolledo, *Central limit theorems for local martingales*, Z. Wahrscheinlichkeitstheorie verw. Gebiete 51 (1980), 269–286, or its terminal-value version after deterministic time reparametrization. Integrability holds since all rates are finite for each N and terminal times are deterministic. Thus the second term in (6) converges in distribution to N(0,1/16). No uniform tightness of the full time processes over the growing physical interval is needed for this terminal-value conclusion.

At time u_N=(log N)/4+c, with any fixed c∈R, the first term of (6) from Y_N(0)=0 equals
 −(κ_N/√N) e^(−a_N((log N)/4+c)) → −e^(−2c)/4.
Indeed a_N=2−3/N and κ_N/N→1/4, so √N exp(−a_N log N/4)→1. Replacing κ_N by N/4 in the centering changes the normalized variable by O(N^-1/2). This proves the claimed shifted Gaussian weak limit.

For stationary π_N, start Y_N(0) with exactly that law and choose u_N=log N. The first term of (6) then tends to zero uniformly over its possible start values (bounded by C√N e^(−a_N log N)). The law of Y_N(u_N) remains π_N, while the same terminal martingale proof gives the centered N(0,1/16) limit. This proves the stationary weak limit independently, rather than relying on the source's local Stirling approximation.

## 4. Exact total-variation profile

Weak convergence alone generally does not imply total-variation convergence of lattice distributions. We use an additional shape property of this exact chain to bridge the gap.

On the recurrent class {1,...,q}, the stationary law has strictly positive weights given by the detailed balance ratios π_N(m+1)/π_N(m)=λ_m/μ_(m+1), m=1,...,q−1. All interior rates used here are positive and the class is finite and irreducible (for q=1 the statements are immediate). Therefore the restricted transition kernel P_t is reversible:
                    P_t(1,j)/π_N(j)=P_t(j,1)/π_N(1).
The function j→P_t(j,1) is nonincreasing. To see this, start two continuous-time copies in ordered states i≤j; run them independently up to their first meeting and then use the same future Markov evolution. Each chain makes nearest-neighbor jumps and independent finite-rate continuous-time jumps occur at distinct times almost surely until meeting. Thus their order cannot reverse before meeting, and equality afterwards is preserved. This coupling gives stochastic ordering of the laws at all times. Since state 1 is the minimum recurrent state, the probability of being there is nonincreasing with the starting state. No monotonicity of the individual birth and death rates is required.

It follows that for each t, j→P_t(1,j)/π_N(j) is nonincreasing on the recurrent class. From the full chain's initial zero state, the entrance time into 1 is Exp(λ_0), after which there is no return to 0. Hence for j≥1,
          p_t(j)=∫_0^t λ_0 e^(−λ_0 s) P_(t−s)(1,j) ds,
and p_t(0)=e^(−λ_0 t)>0 for finite t. The ratio p_t(j)/π_N(j), j≥1, is a nonnegative weighted mixture of the preceding nonincreasing functions, so is itself nonincreasing. Consequently the signed sequence p_t(j)−π_N(j) has at most one change from positive to negative as j increases: it starts with the nonnegative state-zero difference and on j≥1 its sign is determined by whether the nonincreasing ratio exceeds 1. Zero differences do not cause any problem.

For a finite signed sequence of total sum zero with that sign pattern, the total variation distance equals the sum of positive terms, which is the largest partial sum. Thus exactly at every time,
        d_TV(p_t,π_N)=max_(0≤k≤q) [P(M_N(t)≤k)−π_N({0,...,k})].         (8)

Applying a common affine normalization (m−N/4)/√N does not change TV or the supremum of these cumulative differences (CDFs are constant between consecutive normalized states). By Section 3, at t=t_N(c) both normalized distribution functions converge pointwise to the respective Gaussian CDFs, which are continuous on the real line. For distribution functions, pointwise convergence to a continuous CDF implies uniform convergence on the real line: restrict to a central finite interval with small tail probabilities, bound by monotonicity between finitely many mesh points, and use uniform continuity of the limiting CDF there. Thus the exact supremum in (8) tends to the supremum of the limiting CDF difference.

The two limiting normal laws have standard deviation 1/4 and means respectively −δ and 0, with δ=e^(−2c)/4. Their CDF difference is Φ(4(x+δ))−Φ(4x); it is positive and vanishes in both tails, and its derivative is zero only at x=−δ/2 (symmetry and strict monotonicity of the standard normal density in |x|). There it equals
           Φ(2δ)−Φ(−2δ)=2Φ(e^(−2c)/2)−1.
This establishes (3). As c→−∞ the profile tends to1, and as c→∞ it tends to0. Since the TV distance to stationarity is nonincreasing in physical time by Markov contraction, this gives the usual cutoff from initial zero at stated time and window. In particular the location divided by window diverges as log N/4. □

## 5. Scope, significance, prior gate

The source already derives the stationary law (Eq.42) and its Gaussian central approximation (Eq.43), credited here. Its transient Eq.39 is explicitly left open, now given exact finite exponential formula and the spectral rates for every N and all times. The exact likelihood-ratio property adds a sharp total-variation cutoff rather than mere moment convergence. No conclusion about the unperturbed consensus time or cluster-size heuristic at all N is implied.

Direct primary source arXiv:2509.01024v3 Section VI Eq.38–39 and printed p.7 text, N state space, rate normalization and initial state checked. Journal reference and DOI independently confirmed through arXiv and publisher listing. Conventional prior searches December 26, 2026 using exact title plus duplets/transient/Hahn polynomials and compromise process plus duplets time dependence found source and summaries, no matching transient solution/profile located. Specialist prior art not exhaustively checked; historical priority provisional. The triangular polynomial method and monotone birth–death coupling are classical types of reasoning; originality claim is limited to the stated explicit model result and profile subject to independent review and further prior checking.