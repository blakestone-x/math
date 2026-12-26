# Radial record clocks in every dimension: exact ladder-height weighting, lattice correction, arbitrary norms and measurement margins

**Post-audit status (December 26, 2026):** This mathematical proof passed two independent cold mathematical and source-scope checks, recorded in [energy-audit.md](energy-audit.md) and [independent-audit.md](independent-audit.md). The pre-publication source below is retained for reproducibility (SHA-256 before this status note: c8f7bb356a136e70fe092f996f925320106ba7cdb934f967c5ae40e3e0a177b0). Historical candidate wording below is superseded only as to internal mathematical audit completion. Literature screening is documented; novelty remains provisional and no human peer review or first-priority claim is made.

Candidate, 26 December 2026. Motivating primary source Y. Edery, A. Kostinski and B. Berkowitz, *Record setting during dispersive transport in porous media*, Geophys. Res. Lett. 38 L16403 (2011), DOI10.1029/2011GL048558, https://pages.mtu.edu/~kostinsk/records_yaniv.pdf, §§6,11,13, explicitly studies absolute distances (rather than ordinary one-sided position) and presents numerical sqrt(n) record-count behavior on orthogonal lattices in dimensions 1,2,3. The numerical scaling phenomenon is prior. Edery–Majumdar–Kostinski–Berkowitz, *Record-breaking statistics for random walks in the presence of measurement error and noise*, Phys. Rev. Lett. 110 (2013), 180602, arXiv:1302.0627, https://arxiv.org/pdf/1302.0627, defines fixed-margin records relative to the previous maximum, proves one-dimensional results and reports 2d/3d absolute-distance simulations in its concluding paragraph. The multidimensional theorem below concerns noiseless data, with a fixed distance margin in its final section; no additive observation noise. It is related to the Majumdar–Krug one-dimensional absolute-record program arXiv0912.2586 but uses a different mechanism (local flattening of the radial boundary and record-height clocks) and includes lattice ties and arbitrary dimension.

Classical generalized Sparre Andersen, strict ladder renewal theory, Donsker and Brownian harmonic measure are credited, particularly Dahlberg, *Estimates of harmonic measure*, Arch. Rational Mech. Anal. 65 (1977), 275–288, for the standard absolute-continuity theorem on bounded Lipschitz domains. We do not claim new results in these prior theories. Direct conventional author/title and radial-record ladder-height searches located 2011/2013 numerical sources, ordinary projection record laws, not a matching all-dimensional functional theorem. Live repository searches for DOI10.1029/2011GL048558 and the author triple were empty before derivation; final gate and external priority audit needed. No first-discovery assertion.

## 1. Result and scope

Fix dimension d≥1. Let ξ_i be iid centered random vectors in R^d, with positive-definite covariance Σ, and E||ξ_1||^{2+ε}<∞ for some ε>0 (Euclidean norm ||·||). Let S_0=0, S_n=Σ_{i≤n}ξ_i. Fix a norm ρ on R^d, with unit ball K, unit sphere M=∂K, and define strict distance record count

N_n=#{1≤j≤n: ρ(S_j)>max_{0≤i<j}ρ(S_i)}.

Assume at least one of the following:
(I) The increments have no mass on any affine hyperplane (in particular any absolutely continuous increment law); ρ is an arbitrary norm.
(II) ρ has a C² unit sphere with everywhere positive curvature (including the Euclidean norm); arbitrary increments, possibly lattice or atomic.
(III) ρ is a polyhedral norm; arbitrary increments, possibly lattice or atomic.

In dimension1 any norm is a multiple of absolute value and falls under (III); no nonatomic assumption for this case either.

For e∈M select a supporting covector ℓ_e of K normalized so ℓ_e(e)=1 and ℓ_e(y)≤ρ(y) for every y. Use any Borel selection (e.g. the unique minimum Euclidean norm covector in the exposed face {ℓ: dual norm≤1, ℓ(e)=1}; the standard compact-valued measurable selection, or minimization on a compact graph, suffices). At differentiability points it is the unique gradient of ρ. Define

σ_e²=ℓ_e Σ ℓ_e^T >0,
K_e=Σ_{k≥1} [P(ℓ_e(S_k)>0)−1/2]/k,
m_e=(σ_e/√2) exp(−K_e).                                    (1)

The series is absolutely convergent uniformly in e, m_e bounded above and below by positive constants. It is the mean first strict positive ladder height of the one-dimensional projected random walk, not the mean first positive increment.

Let W be Brownian motion of covariance Σ and A(t)=max_{s≤t}ρ(W_s). Define E(t)=W_t/ρ(W_t) when W_t≠0, arbitrary point of M otherwise, and

Z(t)=∫_[0,t] (1/m_{E(s)}) dA(s).                             (2)

Then jointly on every finite time interval (linear interpolation or equivalent step versions),

(S_floor(nt)/√n, N_floor(nt)/√n) ⇒ (W_t,Z(t))                 (3)

in the usual continuous-limit uniform path topology. The function Z is continuous increasing, strictly positive for t>0 almost surely, and independent of the arbitrary covector selection on nonsmooth exceptional boundary points. For every 0<p≤2+ε the corresponding p-th moments of the count, including its supremum over a fixed interval, converge; finite-dimensional mixed count moments converge whenever total order≤2+ε. In particular mean and variance converge on their sqrt(n) and n scales to E Z(1) and Var Z(1).

Furthermore actual discrete distance-record-time closed sets, with origin, converge in Hausdorff distribution, jointly with (3), to C={t∈[0,1]:ρ(W_t)=A(t)}=support(dA)=support(dZ). The full ranked interrecord ages including terminal censored age, normalized by n, converge in ℓ¹ to ranked gap lengths of C∪{1}. No claim that this age law is Poisson–Dirichlet.

Special cases:
• Euclidean ρ, symmetric increment law (ξ≡−ξ), isotropic covariance Σ=σ² I, arbitrary lattice/atomic/continuous distribution satisfying moment hypothesis. Put R=Σ_{k≥1} P(S_k=0)/k. Then
Z(t)=√2 exp(−R/2) max_{s≤t} ||B_s||,                        (4)
where B is standard d-dimensional Brownian motion. Thus the exact mean prefactor is √2 e^(−R/2) E max||B||; covariance scale cancels. For no-hyperplane-mass symmetric jumps R=0, giving the multidimensional universal count functional. For simple symmetric nearest-neighbor walk on Z^d, R is the explicit return-probability series (finite, with standard probabilities); formula (4) supplies the lattice correction even though actual radial directions may have projection ties. In d=1 simple symmetric walk, R=log2 (from q_{2k} central binomial series) so coefficient is one, consistent with strict absolute record count exactly the maximum absolute integer position.
• Euclidean symmetric arbitrary positive-definite covariance: at generic e, K_e=−R/2; formula (2) uses weight √2 e^(−R/2)/sqrt(e^TΣe). Same correction for smooth positive-curvature norms replacing e by supporting covector.
• In (I) one can also count fixed-margin records, with a margin δ≥0 relative to the previous actual maximum, not the previous retained record. For each δ≥0, replace the weight 1/m_e in (2) by P(H_e>δ)/m_e, where H_e is the first strict positive projected ladder height. The count processes (3) converge jointly for any finite list of margins, in fact uniformly over compact time and margin rectangles to this continuous family in the count coordinate. At a positive margin strict vs weak threshold is immaterial in this setting (the projected H_e has no atoms; radial overshoot has no atoms under a continuous density, but even if finite-n equality is possible the same asymptotic follows from convergence to an atomless law). The unweighted ranked-age assertion is only for δ=0.

No individual-time record-rate asymptotic, general infinite-variance multidimensional theorem, nonzero-drift regime or observation-noise claim.

## 2. Uniform projected ladder estimates

We first prove estimates simultaneously for all supporting covectors in the compact set ℒ={ℓ:dual norm=1}. Norm equivalence bounds their Euclidean sizes above and away from zero, so the projection variances are bounded above and away from zero. Below constants may depend on the law,ρ,ε,d but not ℓ∈ℒ.

Let Y=ℓξ, centered, and p_k(ℓ)=P(ℓ(S_k)>0). Put ε_0=min(ε,1). A uniform Berry–Esseen truncation gives

|p_k(ℓ)−1/2|≤C k^(−ε_0/2), k≥1.                           (5)

For clarity truncate ξ at Euclidean size √k, and let Y^{(k)}=ℓξ 1{||ξ||≤√k}. The probability that any of the k increments changes is ≤k P(||ξ||>√k)≤C k^(−ε_0/2). Its mean is −E[ℓξ;||ξ||>√k], hence the standardized sum center shift is ≤C√k E[||ξ||;||ξ||>√k]≤C k^(−ε_0/2). Truncated variance tends uniformly to the original because tail second moment tends0 and covectors bounded; it is uniformly positive for all large k. The truncated centered third absolute moment is ≤C[1+E(||ξ||³;||ξ||≤√k)]≤C k^((1−ε_0)/2), by finite 2+ε_0 moment. Berry–Esseen adds ≤C k^(−ε_0/2); probability >0 is the complement of the CDF at zero, so no atom assumption needed. Finite small k are absorbed by increasing C. The same applies to −ℓ. Summing (5)/k proves absolute and uniform convergence in (1).

For the projected walk W_k^ℓ=ℓ(S_k), let L_ℓ=inf{k≥1:W_k^ℓ>0}. Generalized Sparre Andersen for weak nonpositive survival gives

Σ_{k≥0} P(L_ℓ>k) z^k = exp(Σ_{k≥1}P(W_k^ℓ≤0)z^k/k)≤C(1−z)^−1/2

uniformly 0<z<1. As survival probabilities decrease, taking z=e^−1/k and using the first k terms gives P(L_ℓ>k)≤C/√k. In particular L_ℓ finite a.s. This bound also gives 1−E e^(−L_ℓ/k) of order k^−1/2 above and below uniformly: the matching lower generating-function bound follows from (5), and the exact identity (1−z)Σ survival=1−E z^L. The count of strict positive projected records up to k therefore has uniform exponential tail on scale √k by exponential Markov on sums of iid renewal epochs. All statements include ties: the tail uses ≤0, and record reversal uses strictly positive.

The strict-positive survival q_k^+(ℓ)=P(W_j^ℓ>0 for all 1≤j≤k) has generating function exp(Σ p_j(ℓ) z^j/j)~e^{K_ℓ}(1−z)^−1/2 as z↑1. By the monotone-density Tauberian theorem it satisfies q_k^+~ e^{K_ℓ}/√(π k). The expected number R_k^ℓ of strict positive records is Σ_{j≤k}q_j^+~2 e^{K_ℓ}√(k/π), by reversal. The uniform renewal exponential tail described above gives UI of all normalized count moments and fixed positive probability of a multiple of √k records (Paley–Zygmund).

The first strict ladder height H_ℓ=W_{L_ℓ}^ℓ is bounded by C||ξ_{L_ℓ}||. More generally the same bound works for the radial exit overshoot below. For u≥1 put p_u=P(||ξ||>u/C). For any integer M≥1, by independence of ξ_j from the event {L_ℓ≥j},

P(H_ℓ>u)≤ Σ_{j≤M}P(L_ℓ≥j) p_u + P(L_ℓ>M)
≤ C(√M p_u + M^−1/2).

Choosing M of order 1/p_u (zero p gives zero tail) gives ≤C√p_u≤C u^(−1−ε/2). Thus for any chosen 1<s<min(2,1+ε/2), sup_ℓ E H_ℓ^s<∞. The mean is finite. The successive strict projection record heights are independent copies of H_ℓ by renewal at strict ladder epochs. Their SLLN up to O(√k) terms gives uniform time difference between maximum and mean height times record count, divided by √k, tending to zero in probability (bound on R_k^ℓ as above). Both normalized variables uniformly integrable by Doob L² for maximum, renewal exp tail for count. Donsker gives expected projected maximum σ_ℓ√(2/π) in the scale √k. Comparing expectations yields exactly E H_ℓ=(σ_ℓ/√2)e^(−K_ℓ). This proves (1), including possible atoms and lattice ties.

The means are bounded away from zero alternatively by observing a strict positive first jump of size at least b, with probability at least p>0 uniformly in ℓ∈ℒ. Indeed each centered projection with positive variance has positive chance of positive values; for each ℓ choose b_ℓ,p_ℓ>0, use lower semicontinuity of P(ℓ'ξ>b_ℓ) as function of ℓ' and compactness to obtain universal b,p. This is also useful for radial record count tails.

## 3. Radial record overshoots and the good boundary set

For radius r≥0, e∈M, start at re and use a fresh independent copy S'_k of the increments. Let

T_{r,e}=inf{k≥1:ρ(re+S'_k)>r},
H_{r,e}=ρ(re+S'_{T_{r,e}})−r.

Supporting-covector inequality ρ(re+y)≥r+ℓ_e(y) shows T_{r,e}≤L_{ℓ_e}. Consequently its tail is uniformly O(k^-1/2), and the same final-jump argument §2 applies because H_{r,e}≤ρ(ξ_{T_{r,e}})≤C||ξ_{T_{r,e}}||. Thus uniformly in r,e,

sup E H_{r,e}^s<∞ and E H_{r,e}≥ b p>0,                     (6)

where the lower bound follows already from the first step if ℓ_e(ξ_1)>b. Denote m_r(e)=E H_{r,e}. All functions are Borel by the stopping definitions. The exit time family is uniformly tight (not uniformly integrable in time).

The important convergence in (6) is local at suitable boundary points. Call e∈M good if it is a differentiability point of ρ, and either

(A) P(ℓ_e(S_k)=0, S_k≠0)=0 for every k≥1; or
(B) e lies in the relative interior of a facet of a polyhedral norm ball.

In case (A), for any e_j→e and r_j→∞, along every fixed finite increment path one has

ρ(r_j e_j+y)−r_j→ℓ_e(y)                                    (7)

for every fixed y. To see this even when nearby e_j are nondifferentiable, use convex supporting inequalities for the increment between e_j and e_j+y/r_j, multiply by r_j; all their subgradients converge to the unique ℓ_e as the points converge to e, by compactness of the dual ball and the closed supporting graph. This sandwiches the increment between covectors applied to y. If y=0, the increment is exactly zero for every j. Thus, on an event of probability one, for every finite k the strict comparison ρ(r_j e_j+S'_k)>r_j eventually equals ℓ_e(S'_k)>0: all nonzero ties excluded by (A), while S'_k=0 remains exactly neutral. If e satisfies (B), the same comparison is exact for large j for each fixed finite path, including all ties: on the open cone above the facet's relative interior, norm is the single linear form ℓ_e, and both e_j and e_j+S'_k/r_j eventually lie in that cone. No arithmetic genericity needed in (B).

Since L_{ℓ_e} finite, applying the comparisons up to its finitely many steps gives T_{r_j,e_j}=L_{ℓ_e} eventually a.s. under this fresh-path coupling, with overshoot H_{r_j,e_j}→H_{ℓ_e}. Similarly strict projected ladder heights H_{ℓ_{e_j}}→H_{ℓ_e} a.s.: in (A) every nonzero projection settles and zero vectors remain zero, in (B) covectors eventually identical. Uniform s-moment bounds imply

m_{r_j}(e_j)→m_e, and m_{e_j}→m_e,                         (8)

where m_{e_j}=E H_{ℓ_{e_j}}. Thus m_e is continuous at each good point even relative to arbitrary approaching boundary points.

Good points have full surface measure on M in all three regimes of the theorem. For (I), every S_k has hyperplane-null law by convolution; thus (A) holds at every differentiability point, and differentiability holds surface-a.e. by convexity and the Lipschitz boundary (equivalently local Rademacher graph differentiability and unique normal). For (II), for each fixed nonzero y the sphere of covector directions orthogonal to y is surface-null; Fubini over S_k≠0 shows (A) for spherical-a.e. covector direction simultaneously countably k. The Gauss map of the C² strictly positive-curvature unit sphere is a smooth local diffeomorphism and one-to-one onto the sphere, so inverse images of surface-null sets are surface-null; normalization ℓ_e(e)=1 only rescales normal, does not change zeros. For (III) the union of relative facet interiors has full surface measure and satisfies (B), including d=1 (the two endpoints each a 0-dimensional facet). All good sets can be taken Borel, since probability of the moving hyperplane event is Borel.

For later use, (8) gives a uniform-near-compact statement: for any compact C_0 consisting of good points and any η>0, there exist ζ>0 and R<∞ such that

|m_r(e)−m_e|≤η whenever dist(e,C_0)<ζ, r≥R.               (9)

Otherwise there would be sequences e_j approaching C_0, r_j→∞ and a convergent subsequence to a good point in C_0, contradicting (8). Uniform boundedness and positivity of m_r,m_e hold everywhere including nongood points.

## 4. Actual record filtration and occupation of bad directions

Write τ_0=0, r_0=0, e_0 an arbitrary point of M and define successive strict radial record times τ_i and values r_i=ρ(S_{τ_i}), e_i=S_{τ_i}/r_i for i≥1. All τ_i finite a.s. and r_i→∞: a fixed nonzero centered projection with positive variance has unbounded positive supremum a.s. (Donsker already shows for each fixed R the probability all partial sums stay below R tends0), and ρ dominates that projection up to scale. Nondegeneracy gives first positive radius eventually. Let H_i=r_i−r_{i−1}. Conditional on the record filtration F_{τ_{i−1}}, the overshoot law is exactly H_{r_{i−1},e_{i−1}}, by the independent increments strong Markov property. In particular E(H_i|F_{τ_{i−1}})=m_{r_{i−1}}(e_{i−1}), with (6) uniform. The record count up to n equals the largest i with τ_i≤n.

We use the standard martingale SLLN repeatedly. If adapted Y_i have sup_i E|Y_i|^s<∞ for a fixed 1<s≤2, then
k^-1 Σ_{i≤k}[Y_i−E(Y_i|F_{τ_{i−1}})]→0 a.s.
Indeed the weighted martingale difference series with weights 1/i converges in L^s and almost surely by the standard martingale L^s (von Bahr–Esseen/Burkholder) bound and Σ i^-s<∞, then Kronecker lemma. Uniform conditional s-moment (6) is more than sufficient. It applies also after multiplying by bounded predictable functions of e_{i−1}, and to all the bounded marks used below. The finitely many initial terms never matter.

First obtain a uniform count-tail bound. At each successive record conditional probability H_i≥b is at least p>0 by one-step success. Exponential Markov for the adapted Bernoulli indicators, using conditional expectation E exp(−λ1{H_i≥b})≤1−p+p e^-λ, gives
P(Σ_{i≤k}1{H_i≥b}<pk/2)≤e^-c k.
Hence, writing A_n^*=max_{j≤n}ρ(S_j),

P(N_n≥k)≤P(A_n^*≥ bp k/2)+e^-c k.                        (10)

This uses r_k=Σ H_i, and is valid without independent overshoots. Doob/Rosenthal moment estimates give A_n^*/√n uniform L^(2+ε), and in fact its (2+ε)-th powers uniformly integrable. For the latter truncate and center each vector at a fixed large threshold, decompose original walk into truncated plus tail-centered walk, apply Doob and Rosenthal to tail walk; its scaled L^(2+ε) norm is uniformly arbitrarily small as truncation→∞ (n^(1−p/2)≤1 for p=2+ε). The truncated walk has all higher scaled max moments bounded. Combining these via moment uniform integrability proves the assertion. Integrating tail bound (10) gives uniform integrability of (N_n/√n)^(2+ε) as well (and lower powers); in particular normalized count tight on any compact time horizon.

Second, consecutive record directions become close in a height-weighted mean along the record sequence. Uniform tightness of T_{r,e} implies that for an exit, its total displacement S'_{T_{r,e}} is uniformly tight in r,e: first bound exit length by a fixed J with high probability and then the maximum of finitely many walk increments/sums. Starting at re, r→∞ makes normalized exit direction (re+S')/ρ(re+S') close to e in probability uniformly in e, by norm equivalence and continuity of normalization away from zero. Conditional s-moment bound on H proves uniformly in e that E[H_{r,e}||e_new−e||]→0 as r→∞, by Hölder on small-probability events and bounded directions. Applying the martingale SLLN at actual records and r_i→∞, we obtain

k^-1 Σ_{i≤k} H_i ||e_i−e_{i−1}||→0 a.s.                  (11)

For every fixed Borel subset D⊂M, the same SLLN on H_i1{e_{i−1}∈D}, and lower bound m_r≥c>0, imply the deterministic-after-error inequality

Σ_{i≤k}1{e_{i−1}∈D} ≤ c^-1 Σ_{i≤k}H_i1{e_{i−1}∈D}+o(k) a.s.              (12)

for that D. This is the required control of the number (not just total heights) of visits to bad directions. We will only use countably many predetermined sets from compact approximations, so simultaneous versions pose no issue.

## 5. Marked running-radius measure convergence

On [0,T] define A_n(t)=A_floor(nt)^*/√n and its time/direction marked measure

ν_n = Σ_{τ_i≤nT} (H_i/√n) δ_{(τ_i/n,e_i)}.

Define ~ν_n the same measure with mark e_{i−1}. Donsker gives joint convergence of the scaled walk to W and A_n→A uniformly in a Skorokhod representation (vanishing step jumps; continuous limits). The finite positive time marginals dA_n converge weakly to dA, since A continuous. The marks at record times are exactly the directions of the walk. Consequently

ν_n ⇒ ν(dt,de):=dA(t) δ_{E(t)}(de)                         (13)

jointly with path. Here is a direct verification for continuous tests on the compact product [0,T]×M. Restrict first to scaled norms at record times ≥η>0 by a smooth norm cutoff; then the normalized directions of the walk converge uniformly to those of W on the cutoff support, so test functions converge uniformly there and weak dA_n convergence applies. Missing mass of the radius increments for which scaled record norm≤2η is at most 2η, since radii increase and such increments all occur before crossing 2η. The same bound in the limit follows by monotonicity of A and contact support: dA is supported on {ρ(W)=A} for continuous paths (any strict gap remains positive locally and A cannot increase there). Let η↓0. This gives (13). Uniformity in t of cumulative integrals holds whenever the limiting weighted measure has no time atoms, as will be true here.

By (11), count tightness, and uniform continuity of tests, ~ν_n and ν_n have the same weak limit: the height-weighted direction distance divided by √n tends to zero in probability. Their total masses are tight (A_n(T)); splitting test errors according to a small directional distance and its complement gives o_P(1).

Crucially ν almost surely charges only good boundary directions. For each a>0, let T_a be the first hit of radius a by W (finite a.s. by any one projection). For continuous A and its Stieltjes measure, the change of variables A(t)=a sends dA to Lebesgue da, and flat levels form a countable set in each path. Outside those levels the unique inverse time is T_a, and the radius is attained there. Thus for Borel D⊂M,

ν([0,T]×D)=∫_0^{A(T)}1{W_{T_a}/a∈D} da.

For each deterministic a, this hit distribution is absolutely continuous with respect to surface measure on M. Indeed transform W by Σ^(-1/2) to standard Brownian motion; the image of aK is a bounded convex body with interior and Lipschitz boundary. The classical Dahlberg theorem gives AC of harmonic measure (first-hit distribution) to surface measure for bounded Lipschitz domains. Nonsingular linear transformation and scaling preserve surface-null sets. In dimension1, counting measure on two endpoints makes this immediate. By full surface measure of good points §3, Fubini gives ν([0,T]×(M\good))=0 a.s. Expected total measure finite, since A(T) has finite Brownian moments. The deterministic finite Borel measure E ν of direction marks is therefore concentrated on good points. By regularity of finite Borel measures on the compact metric sphere, for arbitrarily small η>0 choose compact C_0⊂good with E ν([0,T]×(M\C_0))≤η.

For a compact C_0 as above choose ζ from (9), and let D={dist(e,C_0)≥ζ}. It is closed and outside C_0. Inequality (12), at k=N_floor(nT), gives

(# old directions in D through time nT)/√n ≤ c^-1 ~ν_n([0,T]×D)+o_P(1).

The error o_P follows from a.s. SLLN at k→∞ and count tight on √n scale; finite k trivially negligible. By joint weak convergence and Portmanteau on the closed set D, the right-hand side is tight with subsequential upper bound c^-1 ν([0,T]×D) in a representation. Its probability of exceeding any fixed positive number is bounded in limsup by a constant times η divided by that number (choose a smaller threshold to avoid discontinuities, or use Markov after the limiting bound). This is the needed smallness of counts of bad old directions. It does not assume that lattice radial directions themselves are generic.

## 6. From weighted heights to exact count clock

Set h(e)=1/m_e, a bounded positive Borel function continuous at each good point. Apply the record martingale SLLN to h(e_{i−1})H_i. Then, uniformly for cumulative sums up to k,

Σ_{i≤k} h(e_{i−1}) H_i − k
= o(k) + Σ_{i≤k}[h(e_{i−1}) m_{r_{i−1}}(e_{i−1})−1].            (14)

Here the SLLN o(k) also bounds the maximum over shorter prefixes by o(k). On e_{i−1} within ζ of C_0 and r_{i−1} large, the summand in brackets has absolute value at most Cη by (9). Elsewhere it is bounded by a fixed C; the small radii occur only finitely many times a.s. By (12)–(13) and the compact good approximation, the contribution of old directions outside the ζ-neighborhood, divided by √n, is arbitrarily small in probability as η↓0. The good contribution divided by √n is ≤Cη N_floor(nT)/√n, tight times η. Thus (14), evaluated up to all times t≤T, gives

sup_{0≤t≤T} |N_floor(nt)/√n − ∫_[0,t] h(e) ~ν_n(ds,de)| →0 in probability.       (15)

This conclusion holds for every compact horizon; the proofs use finitely or countably many deterministic compact cutoffs, as needed.

Since ~ν_n⇒ν, h bounded and continuous ν-a.e. by good-point concentration, weak measure convergence extends to bounded tests h(e) times any continuous time test. The weighted limit is h(E(t))dA(t) with no atoms in time because A continuous. Positive finite measures with continuous cumulative limit give uniform convergence of their cumulative functions on compact horizons. Combining (13),(15) proves (3) with (2), jointly with the original path. Uniform integrability from (10) gives all stated moment convergence; use count supremum as domination for finite-dimensional mixed moments of total order≤2+ε. Positivity Z(t)>0 from h bounded below and A(t)>0. Independence from choices of nonsmooth covectors follows because only good points are charged.

For symmetric increment laws in cases with ℓ-projection zero only if S_k=0 (generic points in (I),(II)), symmetry gives p_k(ℓ)=(1−P(S_k=0))/2. Thus K_e=−R/2, yielding the stated weighted formula. With Euclidean norm and Σ=σ²I, h constant √2 e^(−R/2)/σ, A(t)=σ max||B_s|| in law jointly, proving (4). The sum R is finite by (5) applied to one generic projection; in d=1 simple symmetric walk, Σ_{k≥1}P(S_k=0)/k=1/2 Σ_{j≥1}4^-j binom(2j,j)/j=log2 by integrating the standard (1−z)^−1/2 series. Polyhedral norms may have positive projected ties with S_k≠0; formula (1) uses the actual projected law and no universal R substitution is made there.

## 7. Full record-time and age law

For any continuous path A(t)=max rho(W), dA is supported in closed contact set C as explained above. Conversely at a contact t∈(0,1) lying in a flat open interval of A, choose rational q<t inside the interval and let a=A(q)>0. If ρ(W_q)=a, choose any supporting covector at W_q/a. Its future projected Brownian increment, conditionally on F_q, is a nondegenerate one-dimensional Brownian motion since Σ positive definite, hence immediately strictly positive at arbitrarily small times; support inequality forces radius >a, contradiction. Otherwise first hit of radius a after q occurs no later than t, is a stopping time conditional on F_q-measurable a, and the same argument by strong Markov at that hit yields immediate strict exceedance before the interval ends. Countably many rational q suffice. At0 Brownian immediately attains positive norm, so C=support(dA) except possibly deterministic terminal point; the latter is almost surely not a contact.

To justify last assertion and null Lebesgue measure, for each fixed t>0 condition on W_t=x≠0 (the zero event has probability zero). The reversed increments W_t−W_{t-s}, 0≤s≤t, have the law of Brownian bridge with covariance Σ from0 to x. On any initial strict subinterval their law is absolutely continuous relative to Brownian motion from0, by Gaussian transition density. Choose deterministic supporting covector ℓ_{x/ρ(x)}. Its projected bridge has negative values arbitrarily near zero a.s. by this local absolute continuity and nondegenerate Brownian oscillation. Hence at some prior s, ρ(W_{t-s})≥ℓ(W_{t-s})=ρ(x)−ℓ(W_t−W_{t-s})>ρ(x), so W_t not contact. Conditional exceptional probability zero for every x≠0. Therefore P(t∈C)=0 and Fubini makes C Lebesgue-null almost surely; in particular 1∉C. We obtain C=support(dA)=support(dZ), the last equality by positive bounded h bounded below.

On the uniform convergent joint representation (or convergent subsequence), every limit of scaled genuine strict record times is in C by continuity of W and A. Conversely every point of support(dZ) is approximated by record times because the normalized count measures converge weakly by (3), and a support neighborhood has positive limiting mass. Compactness gives Hausdorff convergence of scaled record sets including zero. Adjoin1 to represent terminal censored age. Every target complementary gap has approximating gap lengths by trimming its interior and approximating endpoints; conversely any subsequence of nonvanishing approximating gaps has endpoint limits in C∪{1} and no interior point there by Hausdorff convergence. Distinct finitely many target gaps are eventually distinct, by approximating a separating endpoint. Thus every rank converges (including ties). Both total gap masses equal one (finite discrete sets and C null), so coordinatewise convergence upgrades to ℓ¹ by tail mass. Terminal age separately converges to 1−max C by Hausdorff of original sets. This proves the full joint ranked-age law.

## 8. Fixed measurement margin, case (I)

A margin-δ distance record in the convention of the 2013 source exceeds the previous actual maximum by δ, so at the ordinary record times it is precisely the mark 1{H_i>δ}. All other steps fail a nonnegative margin. For case (I), every projection ℓ(S_k) has nonatomic distribution for every nonzero ℓ, hence the projected ladder height H_ℓ has no atoms (its distribution is an at most countable sum of restrictions of these distributions). At good e and sequences r_j→∞, e_j→e, the local exit comparison §3 gives H_{r_j,e_j}⇒H_e and H_{e_j}⇒H_e, so for any fixed δ≥0 both upper-tail probabilities converge to p_δ(e):=P(H_e>δ). Thus p_δ(e) is continuous at good points, bounded, and the margin exit success probabilities converge locally uniformly near compact good sets in the same manner as (9). At δ=0 all H are positive; if equality at a positive δ is permitted finite-n, the limit is the same by the atomless limiting law and the same argument. At δ=0 the record convention stays strict; allowing arbitrary weak zero-threshold ties is not part of this assertion.

Let h_δ(e)=p_δ(e)/m_e. Apply the martingale SLLN to the record marks 1{H_i>δ} and the weighted heights h_δ(e_{i−1})H_i. Their conditional-mean discrepancy is
P(H_{r,e}>δ)−h_δ(e)m_r(e),
which tends to zero uniformly near compact good sets for large r, and is uniformly bounded elsewhere. The exact bad-direction occupation reasoning (12)–(15) now gives the stated weighted limit ∫h_δ(E)dA, jointly for any finite list of δ. Count moment convergence follows because margin count≤ordinary count. Joint continuity of the limit in (t,δ) on compact rectangles: no time atoms, h_δ bounded uniformly, and δ↦p_δ(e) continuous by atomlessness for every good e, so dominated convergence gives continuity in δ uniformly in time using bound by total variation over full horizon. Finite-grid approximation with monotonicity of counts in each coordinate and continuity of the limiting field now yields joint uniform-in-time/margin convergence in distribution on compact rectangles (finite-grid errors controlled by limiting modulus of continuity). This addresses fixed systematic measurement margins in any dimension/norm under (I), not noise and not age ranking for δ>0.

## Scope recap

Multidimensional centered finite-(2+ε)-moment walks, positive-definite covariance, all norms for hyperplane-null jumps and all arbitrary jump laws for smooth positively curved or polyhedral norms. Lattice ties handled by generic supporting covectors where only actual vector zero is a projected tie, or exact facet linearity. Absolute radius count functional, exact Euclidean symmetric scaling including return-probability correction, full ranked ages, fixed-margin family as above. The source's numerical 1/2 scaling and classical fluctuation/harmonic-measure tools are prior; the explicit ladder-height-weighted radial functional and joint laws await independent review. No settled priority, physical transport claim or general heavy-tailed multidimensional theorem.