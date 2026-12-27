# Pareto long-range random conductances: complete ordinary-chain existence and recurrence phases, sharp displacement tails, and exact short-time annealed kernels

Mathematical candidate, 2026-12-28. No public edits. Felix Thiel and Igor M. Sokolov, Effective medium approximation for lattice random walks with long-range jumps, Phys. Rev. E 94, 012135 (2016), DOI 10.1103/PhysRevE.94.012135, arXiv:1604.06621v1 https://arxiv.org/abs/1604.06621 and direct https://arxiv.org/pdf/1604.06621. Eq(1) describes independent symmetric transition rates, §III/Appendix A power-law lattice rates, §IV.C Pareto diffusivities, §VI explicitly leaves reference-model question and suggests Pareto may lack a proper thermodynamic limit. We establish exact ordinary thermodynamic Markov-chain existence threshold, recurrence/transience, and sharp fixed-time remote displacement and all short-time annealed kernel asymptotics for their actual Pareto model. We do not identify the correct macroscopic deterministic EMA model or claim long-time stable scaling. The distinction matters: an ordinary microscopic process can exist even though a deterministic EMA ansatz fails. No extrapolation to physical hardware.

Prior credits: Berger, Transience, Recurrence and Critical Behavior for Long-Range Percolation, CMP 226 (2002), arXiv:math/0110296, direct https://arxiv.org/pdf/math/0110296, Theorem 2.13 establishes transience for independent LRP exponent d<s<2d conditional on percolation, and Theorem 1.9 uses subcritical high-conductance components to prove recurrence under iid random conductances on recurrent bounded-degree graphs; Lemma4.3 is finite-mean recurrence comparison. These are essential prior ideas, not claimed new. Our complete graph has infinitely many potential edges per vertex and distance-scaled nonidentical heavy conductances. A summable convolution bound and independent weak-edge conditioning extend component comparison to that case. Standard electrical network and stable-kernel Fourier recurrence, mass transport/detailed balance, Poisson clock coupling and reversible martingales credited. Relevant ordinary deterministic jump kernel recurrence arXiv:2209.09901, https://arxiv.org/abs/2209.09901. Current finite-mean uniformly elliptic long-range homogenization e.g. arXiv:2604.21143 does not cover infinite-mean Pareto conductances. Current exact repo searches source ID and Thiel/Sokolov Pareto returned no hits. Targeted source/citing and conventional plus indexed specialty searches did not surface these exact full heavy-edge phases and short-time annealed kernel. Priority provisional; independent review required.

## 1. Definitions and theorem

Let d≥1, 0<μ<2, K0>0, α>0, p=d+μ. On Z^d let independent variables K_{xy}=K_{yx} on unordered distinct pairs be Pareto with P(K>v)=(K0/v)^α for v≥K0. Put c_{xy}=K_{xy}|x−y|^{−p}, Euclidean norm, absorbing any fixed source lattice spacing into time/space units. Define w_z=K0|z|^{−p}, so c_{0z} has Pareto law with minimum w_z. Intended continuous-time variable-speed walk has generator Lf(x)=Σ_{y≠x} c_{xy}(f(y)−f(x)), total rate λ_x=Σ c_{xy}. It starts at 0. Define
    γ=αp−d if α<1, and γ=μ if α≥1.
For α≥1 γ>0 automatically.

**A. Ordinary thermodynamic existence.** Almost surely λ_x<∞ for all x iff γ>0. In this case the minimal jump chain is conservative for all starts a.s.; finite-box versions with jumps outside the box suppressed converge under a common clock coupling on every fixed compact time interval, almost surely eventually agree pathwise. If γ≤0 then every local total is infinite a.s. and no ordinary finite-holding-time chain with these rates exists. Suppressed finite boxes started at 0 do not have a tight family in usual D(J1) on any positive time horizon. This is not a claim ruling out all possible singularly rescaled limits.

**B. Full recurrence phase in the finite-total regime.** Recurrent iff γ≥d. Since μ<2 and γ≤μ, this can occur only in dimension1; explicitly if α<1, recurrent iff α(1+μ)≥2, and if α≥1 recurrent iff μ≥1. All remaining admitted cases transient. At α=1, μ=1, the critical logarithm still gives recurrence. This concerns embedded recurrence and conservative VSRW visits, not mean return time.

**C. Exact-order fixed-time displacement.** For each t>0, annealed from 0,
 P(|X_t|>R) ≍_t R^{−γ} if α≠1, and R^{−μ} log R if α=1, R≥2.
Thus E|X_t|^u finite exactly for 0<u<γ, divergence at equality. More strongly there are common positive constants depending only on model parameters such that uniformly 0<t≤1,R≥2,
 P(|X_t|>R) ≍
  t^α R^{−γ}                       if α<1,
  t R^{−μ}(1+log(R^p/t))          if α=1,
  t R^{−μ}                         if α>1.
Log base natural. Constants may depend on dimensions, index and K0; no statement of long-time scaling.

**D. Exact short-time annealed kernel.** Let P_t(z)=E P_0^ω(X_t=z), z≠0. In ℓ¹(Z^d\{0}),
  t^{−α} P_t(z) → 2^{α−1}Γ(1−α) w_z^α                        α<1,
  [t log(1/t)]^{−1} P_t(z) → w_z                             α=1,
  t^{−1} P_t(z) → α w_z/(α−1)                                 α>1.
Consequently total off-origin probability shares same exact scale and coefficient sum. In infinite-mean cases the derivative off origin is infinite, so no translation-invariant finite-total-rate Markov chain can reproduce this annealed short-time propagator exactly. This does not rule out a useful long-time Markovian approximation.

## 2. Local sums, true conservativeness and finite-box limit

For a≥0, E min(c_{0z},1) is comparable for large |z| to w_z^α (α<1), w_z log(1/w_z) (α=1), or w_z (α>1), from integrating tail. Independence gives a.s. convergence of nonnegative sum iff the sum of these truncated expectations converges: sufficiency by Tonelli and finitely many >1; necessity since E exp(−Σ min(c,1))=∏ E exp(−min(c,1))=0 if sum means diverges (1−e^{-v}≥(1−e^{-1})v on [0,1]). Lattice shell criterion yields exactly γ>0, countable shifts all vertices.

Assume this condition. Fix M sufficiently large ≥2K0 and define strong edge c>M. Its independent bond probability p_M(z)=(w_z/M)^α is summable, sum q_M^str tends0 as M→∞. Choose <1. Each strong connected component finite a.s.: expected number vertices reachable from x by simple length n path at most (Σ p_M)^n, hence expected total reachable finite. All vertices simultaneously. Weak total g_M(ω)=Σ_z c_{0z}1_{c≤M} has finite annealed mean by same truncation criterion.

The minimal process before lifetime ζ has symmetric substochastic kernel p_t^ω(x,y); obtain by killing upon leaving finite boxes, symmetric finite generators and increasing killed-kernel limit. By translation covariance, stationarity of environment and symmetry, for nonnegative g,
 E E_0^ω[g(τ_{X_t}ω);t<ζ]
 = E Σ_x p_t^ω(−x,0) g(ω)
 = E[g(ω) P_0^ω(t<ζ)]≤E g.
Apply to g_M. Jump-count compensator up to lifetime (first finite jump-count localization, then increasing limit) yields expected number of weak jumps made before t∧ζ ≤ t E g_M<∞. Thus a.s. only finitely many weak jumps before each finite t. Explosion would then require infinitely many strong jumps inside the last finite strong component. Its vertex total rates finite and bounded over that finite set; a bounded-rate Poisson domination rules this out. Hence conservative, from 0 annealed, and quenched all starts on a common full-measure set by countable shifts. Equality in mass-transport display now proves stationary environment seen from walker, still with infinite E total rate permissible.

Use independent oriented-edge Poisson clocks at rates c_{xy} in each fixed environment, which are locally finite in time at each vertex because λ_x<∞; when at current vertex accept next incident outgoing clock. Globally path well-defined by conservativeness. Restrict to boxes suppressing outgoing edges that leave box; same clocks couple and the paths coincide through the first original exit, thus for every finite horizon original finitely many jumps visit finite set and paths eventually coincide. If γ≤0, λ_0^{(box)}↑∞; first holding time Exp(λ_0^{(box)})→0 in probability and first nonzero displacement at least1. For every δ>0 probability sup_{s≤δ}|X_s^{(box)}|≥1 tends1 quenched. This violates necessary initial-time J1 tightness of paths starting 0, by right continuity at 0 (compact sets uniformly right-continuous at initial endpoint in the J1 tightness sense). No standard unscaled finite-box J1 limit.

## 3. Strong component smoothing comparison

For M as above let C_x be strong component of x. Define weak expected conductance
 a_M(z)=E[c_{0z}1_{c≤M}]
 = α w_z^α (M^{1−α}−w_z^{1−α})/(1−α), α≠1,
 = w_z log(M/w_z), α=1.
Hence for M≥2K0, with constants uniform in M and z≠0,
 a_M(z)≍M^{1−α} w_z^α (α<1),
 a_M(z)=w_z log(M/w_z) (α=1),
 a_M(z)≍w_z (α>1).
Also p_M(z)≤C a_M(z)/M for each α, given M≥2w_z. All kernels symmetric. 

Write h(z)=(1+|z|)^{−αp}; αp>d in admitted regime. Elementary convolution h*h≤C_h h by splitting the summation into |u|≥|z|/2 or |z−u|≥|z|/2 and using ∑h<∞. Since p_M≤A_M h with A_M=C M^{−α}, choose large common M0≥2K0 giving A_M C_h≤1/2 for all M≥M0. Union bound over simple paths (independent edge indicators, then bound by all ordered increments) gives for x≠u
 P(u∈C_x)≤Σ_{n≥1} p_M^{*n}(u−x)≤2 A_M h(u−x)≤C p_M(u−x).
Same upper holds for strong graph with any single edge removed. Constants uniform M≥M0. 

For deterministic bounded function f on lattice define f_ω(x)=|C_x|^{-1}Σ_{u∈C_x}f(u), constant on strong components. Jensen gives
 E|f_ω(x)−f(x)|² ≤ C Σ_{z≠0}p_M(z)|f(x+z)−f(x)|²=:J_f(x),
also when an arbitrary edge removed. Define ordered-pair half-energy E_ω(f)=(1/2)Σ_{x,z}c_{x,x+z}|f(x+z)−f(x)|², E_a deterministic analog. Strong edge energy of f_ω=0. For fixed weak edge e={x,y}, its endpoint cluster averages determined by strong graph excluding e, independent of c_e, under event c_e≤M. Thus
 E[c_e|f_ω(x)−f_ω(y)|²]
 ≤3 a_M(y−x)(|f(x)−f(y)|²+J_f(x)+J_f(y)).
Here equality of actual averages to edge-deleted averages holds on weak event; their expectation J_f bounded by path kernel as above. Summing gives
 E E_ω(f_ω) ≤ C [E_{a_M}(f)+(Σ a_M) E_{p_M}(f)] ≤ C_M E_{a_M}(f).
For a fixed M finite this is enough; we retain explicit M dependence for short-time bounds. For compact support f, f_ω also compact support almost surely, finite union of components meeting support.

## 4. Recurrence and transience

Deterministic kernel a_M is comparable at large distance to |z|^{-d−γ} for α≠1, and to |z|^{-d−μ}log(2+|z|) for α=1 (fix M0). For d1 with γ≥1, it is recurrent. Standard Fourier criterion for a summable symmetric irreducible jump kernel is divergence of ∫_{[-π,π]^d}1/Ψ(k)dk, Ψ(k)=Σ a_M(z)(1−cos(k·z)); follows Fourier transform of resolvent, integral of return probability. In d1, split at |z|=|k|^{-1}, use 1−cos≤min(2,k²z²/2) to get Ψ≤C|k|^γ for α≠1 or C |k|^μ log(2/|k|) for α=1. γ∈[1,2), μ∈[1,2), so integral diverges even α=1,μ=1 by log-log. Thus deterministic recurrent. Equivalently capacity of 0 is0, giving compact f_n with f_n(0)=1, 0≤f_n≤1 and E_{a_M}(f_n)→0. They tend to1 at each fixed point by irreducibility and energy tending zero (direct positive edge from 0). Hence for a.s. finite C_0, (f_n)_ω(0)→1. Expected energy tends0 by section3, so along deterministic subsequence energy→0 a.s. (Markov and Borel–Cantelli). Divide these functions by their values at0 (eventually positive) to obtain compact tests with value1 and original energy→0. Standard electrical capacity criterion applies to countable network with finite total rate at each node, even infinite graph degree. Recurrence follows.

For transience if α≥1 and γ=μ<d, deterministic lower bound c≥w yields transience by Rayleigh and stable-kernel Fourier criterion; same for α<1 whenever μ<d (particularly every d≥2). Remaining case d1 with α<1, γ<1 and μ≥1: retain only edges c≥K0 and give each conductance K0. Nearest-neighbor edges deterministic (K≥K0) so percolation graph connected, and long-edge probability |z|^{-αp}=|z|^{-(1+γ)}, exponent strictly between1 and2. Berger Theorem2.13 hypotheses symmetric, percolating, exponent <2, degree-summable exactly hold. Unit-conductance graph transient a.s.; Rayleigh implies original network transient. These cover every admissible case. No first claim for Berger's transience mechanism or bounded-degree strong-component recurrence argument.

## 5. Uniform fixed-time tail upper via reversible phase smoothing

Take k∈R^d. For each strong cluster use phase average F_x(ω)=|C_x|^{-1}Σ_{u∈C_x} e^{ik·u}; F_x=e^{ik·x}F_0(τ_xω). Let Ψ_a(k)=Σ_z a_M(z)(1−cos(k·z)), Ψ_p analogous. From section3 pointwise bounds,
 E|F_0−1|²≤C Ψ_p(k),
 E Σ_z c_{0z}|F_z−F_0|²≤C[Ψ_a(k)+(Σ a_M) Ψ_p(k)].
All constants uniform M≥M0. This is the local same algebra with |f(x+z)−f(x)|² stationary phase difference; no infinite spatial summation needed.

To legitimately use reversible martingale inequality even though total rate has infinite mean, augment environment process by phase θ uniform on circle independent of environment initially, update θ at each jump by k·z modulo2π. The state Z=(ω,θ) has stationary reversible probability P×Haar, since for each fixed time kernel p_t^ω(0,z), shift θ by k·z and ω by τ_z, reverse z and use microscopic symmetry; path reversibility follows Markov property. Let F(Z)=e^{iθ}F_0(ω), bounded complex function. Its jump energy expectation is E Σ_z c_{0z}|F_z−F_0|² finite by bound. Forward compensated jump martingale M_t=F(Z_t)−F(Z_0)−∫_0^t LF(Z_s)ds has E|M_t|²=t E Σ_z c|F_z−F_0|²: first localize jump compensator and rates, then use finite expected bracket and martingale L² limit. The drift integral is pathwise finite (finitely many jumps and locally finite rate at visited states). On time-reversed stationary trajectory same holds with reversed martingale M'_t, same drift integral after change of time, so 2[F(Z_t)−F(Z_0)]=M_t−M'_t a.s. (fixed-time no jump a.s.; use right-cont reversed version). Cauchy gives
 E|F_{X_t}−F_0|² ≤ t E Σ_z c|F_z−F_0|².
This avoids any unstated maximal Dirichlet-form domain assertion. Stationarity also bounds E|F_{X_t}−e^{ik·X_t}|²=E|F_0−1|². Triangle square yields
 1−Re E e^{ik·X_t}
 ≤ C [Ψ_p+t Ψ_a+t(Σ a_M) Ψ_p].
For fixed t take M0. For 0<t≤1 choose M=M0/t; p_M≤C a_M/M, Σ a_M bound above gives tΣ a_M uniformly bounded in all α (α<1 O(t^α), α=1 O(t[1+log1/t]), α>1 O(t)). Thus uniformly
 1−Re E e^{ik·X_t}≤ C t Ψ_{a_M}(k).
Using lattice shell bounds and 0<γ≤μ<2, for |k|≤1/2,
 Ψ_{a_M}(k)≤ C M^{1−α}|k|^γ (α<1),
 ≤ C |k|^μ[1+log(M/K0)+log(1/|k|)] (α=1),
 ≤ C |k|^μ (α>1).
Split |z|≤1/|k| with quadratic cosine bound, and beyond with 2; standard sums of radial powers/logs converge with the indicated order. Average k over Euclidean ball radius1/R. Uniformly |x|>R, average (1−cos(k·x))≥c_d>0: reduce to characteristic function of uniform unit ball at |x|/R≥1, continuous strictly less than1 away from0 and tending0 by Riemann–Lebesgue. Fubini gives probability upper by average characteristic defect/c_d. Integrating displayed bounds yields exactly C upper in statement, including t^α and log at α1; for fixed t>1 same using fixed M0. No long-time limit inferred from this fixed-time estimate.

## 6. Matching uniform tail lower

For every y≠0, write λ'_0, λ'_y excluding edge {0,y}. Both are dominated in law by common a.s. finite λ_0. Choose fixed B with P(λ'_0≤B,λ'_y≤B)≥1/2 uniformly y (union bound), independent of c_{0y}. Conditional on rates, probability of exactly one jump, along 0→y by time t and no more, is
 ∫_0^t c_{0y} exp(−s λ_0−(t−s)λ_y) ds.
On both other rates ≤B and c≤M, this is ≥t c exp(−t(B+M)). Hence
 P_t(y)≥ (t/2) exp(−t(B+M)) a_M(y).
For 0<t≤1 use M=M0/t, exponential uniformly positive. Sum |y|>R using exact power/log kernel tail estimates and matching lower shell R<|y|≤2R. This gives claimed joint lower; for fixed t>1 use M0. Sharp moment threshold follows layer-cake. No assumption of independence of λ_0' and λ_y' (not needed; union bound); both independent of singled-out edge by unordered-pair independence.

## 7. Exact short-time endpoint kernel

First note Pareto Laplace asymptotics for a rate with unit minimum:
 ℓ_α(s)=−log E exp(−s K/K0) ∼ Γ(1−α)s^α for α<1; ∼s log(1/s) for α=1; ∼α s/(α−1) for α>1.
Proof via identity 1−E e^{-sY}=s∫_0∞ e^{-sv}P(Y>v)dv and dominated/Karamata elementary scaling. Independent λ_0 rates imply −log E e^{-t λ_0}=Σ_z ℓ_α(t w_z), and after scaling by h(t)=t^α, t log(1/t), t respectively, sum tends to constant times Σ w_z^α or Σ w_z. DCT: α<1 global bound C (tw)^α for small arguments; α>1 ≤C tw; α=1 bound C tw[1+log(1/(tw))] divided by t log(1/t) dominated by C w(1+|log w|), summable. Consequently E(1−e^{-tλ_0}) and E min(1,tλ_0) are O(h(t)) (comparable inequalities). First-jump probability exact E(1−e^{-tλ_0}).

For α<1 fix ε>0 and let incident edges at 0 be strong for this step if c>ε/t. Expected number A_t=(t/ε)^α Σ w_z^α for small t; probability two or more ≤A_t²/2 by independence. On event no such edge, probability any first jump before t bounded in expectation by t Σ E[c 1_{c≤ε/t}]≤C ε^{1−α} t^α. On event unique such edge 0y, couple full process to isolated two-state chain at 0,y with this edge alone via same edge clocks. Before other-edge departure, paths coincide, so difference probability ≤min(1,t(λ'_0+λ'_y)). Summing over all y and using independence of c_{0y}, with uniform marginal stochastic bounds for λ'_0,λ'_y, yields unconditional coupling-error sum ≤C A_t t^α=o(t^α) for fixed ε. Dropping uniqueness restriction from isolated contributions costs at most expected count on multiple-strong event ≤A_t², also o. Thus the off-origin endpoint probability vector differs in ℓ¹ by at most C ε^{1−α}t^α+o(t^α) from vector with component
 b_{t,ε}(y)=E[1_{c_{0y}>ε/t}(1−exp(−2t c_{0y}))/2].
Factor2 because both states have same rate c, the exact two-state transition probability is elementary. Pareto integration for t w_y<ε (uniform y for t sufficiently small) gives exactly
 b_{t,ε}(y)=t^α w_y^α α∫_ε^∞ (1−e^{-2v})/(2 v^{α+1}) dv.
As ε↓0 this scalar integral tends to 2^{α−1}Γ(1−α), by integration by parts and Γ integral. Σ w_y^α finite. Hence ℓ¹ convergence asserted in D. In particular dominant short-time coefficient smaller than first-jump coefficient by 2^{α−1}; repeated rapid traversal of the same exceptional edge is crucial and not approximated by single jump.

For α≥1 use pointwise lower from section6 but replace B with ε/t and M=ε/t. Uniformly y, event both rates excluding edge ≤ε/t has probability tending1 since λ_0 finite a.s., and independent of c. Thus liminf P_t(y)/h(t)≥e^{-2ε} limit t a_{ε/t}(y)/h(t), equal to e^{-2ε}w_y at α1 and e^{-2ε} αw_y/(α−1) at α>1. Send ε↓0. Total off-origin probability at most first-jump probability, whose normalized limit equals sum of these lower coefficients by Laplace product. Nonnegative sequences, pointwise liminf and total mass limsup equal sum of target imply ℓ¹ convergence (finite-set lower and total upper, tails controlled by target summability). This proves exact coefficients even at logarithmic α1 boundary. For α<1 total rate divergence in expectation manifests t^α departure law; for α1 logarithm. A deterministic ordinary finite-total-rate chain has finite first derivative per off-origin probability and total departure O(t), cannot match these short-time annealed laws. This is a precise short-time obstruction, not an assertion that no thermodynamic reference at asymptotic long times exists.

All conclusions under explicitly stated iid symmetric Pareto law and μ∈(0,2); no general dependence or macroscopic stable limit. Independent mathematical/source and priority cold review requested.