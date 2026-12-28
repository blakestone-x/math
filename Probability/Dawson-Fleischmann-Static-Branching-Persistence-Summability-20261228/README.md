# Exact slowly varying persistence boundary in a static critical branching random medium

Internally audited, prior-aware theorem, 28 December 2026. Two independent cold mathematical reviews, director reconstruction and direct specialty source/priority searches passed. Historical question of Dawson–Fleischmann (1985) §5: strict dimension regimes and pure-power critical case are prior, their general pathwise persistence criterion is prior. This note extracts an exact critical slowly varying summability test for iid finite-type critical site scenery and proves a stronger local extinction/persistence dichotomy by a new elementary nonlinear mass argument rather than the older spine/last-exit method. No historical first-priority claim; external priority remains provisional. The exact pathwise criterion and strict/pure-power regimes are prior. Separate model from finite initial population survival/functional superprocess project: here initial state is an infinite homogeneous Poisson field of positive finite intensity.

## 1. Statement, motion assumptions and explicit critical cases

Let ξ_x iid finite types i=1,…,r with probabilities π_i>0, fixed over all times. Offspring law at x has generating function f_i, mean one, at least one law nondegenerate. Every child jumps independently by a fixed symmetric displacement distribution p on Z^d, independent of branching and scenery. Let P act on functions by convolution with p, p_n its n-step kernel, p_0=δ_0. The main nearest-neighbor case is included, and deterministic-one types are allowed. Set D_i(z)=f_i(1−z)−1+z, D(z)=∑π_i D_i(z); assume D RV at zero of index 1+α, α∈(0,1], write D(z)=z^{1+α}ℓ(1/z) near zero. Individual D_i need not be RV. Start independent Poisson(λ) particles at each site, λ∈(0,∞), independently of scenery. Quenched configuration at generation n is η_n, a locally finite counting field.

For nearest-neighbor simple random walk put a_n=√n. More generally assume a deterministic scale a_n RV at ∞ of positive index κ with all of the following:
 (H1) sup_x p_n(x)≤ C a_n^{-d} for n≥1 (replace C for finitely many n);
 (H2) S_n/a_n tight for ordinary walk S_n from zero;
 (H3) P symmetric. (This was already assumed above.)
Positive RV index implies polynomial upper and lower bounds on a_n and a_{n+1}/a_n→1, a_{n−h}/a_n→1 for h=o(n). These abstract motion hypotheses, rather than unproved arbitrary domain-of-attraction assertions, are all used. For genuinely d-dimensional symmetric lattice jump laws in a scalar stable domain of attraction of index β∈(0,2], use the usual norming a_n=n^{1/β} l(n), l slowly varying, in cases where the standard lattice local limit upper bound (H1) holds; possible periodicity only changes constants. Dawson–Fleischmann Lemma3.1(b) already uses the corresponding stable-domain heat-kernel maximum bound under their Hypothesis D.1. Nearest-neighbor case (H1) and (H2) are elementary Fourier/second-moment. No general anisotropic matrix norming or non-symmetric assertion is required.

Define
 I=∑_{n≥1} a_n^d D(a_n^{-d}) =∑_{n≥1} a_n^{-dα}ℓ(a_n^d),     (1)
where finitely many initial terms for a_n^{-d}>1 are omitted to stay in [0,1]. They do not affect convergence.

Theorem. If I<∞, then for every deterministic initial assignment of these finitely many site types the quenched law of η_n converges locally weakly to an invariant counting-field law with intensity exactly λ at every site: persistence in the source sense. In particular this holds for iid scenery. If I=∞, for almost every iid scenery every local set is empty with probability tending to one; η_n locally weakly converges to δ_empty, not merely a law of reduced intensity. Consequently (1) is the exact dichotomy for iid finite-type scenery under (H1)–(H3), for every positive finite λ. The same dichotomy holds after averaging over scenery. There is no claim that extinction occurs everywhere at finite time, or that local visits occur only finitely often, or uniqueness of equilibrium among arbitrary initial laws.

For simple random walk, I=∑ n^{-dα/2}ℓ(n^{d/2}). Thus d>2/α gives persistence, d<2/α local extinction, and at critical integer d=2/α,
 persistence iff ∫_1^∞ ℓ(s) ds/s<∞.                          (2)
For 0<α<1 this can go either way: e.g. local critical offspring law in stable domain with D(z)∼c z^{1+α} (log(1/z))^{-b}, then threshold is b>1. Such laws exist by putting heavy tail probability P(K≥k)∼c' k^{-(1+α)}(log k)^{-b} with sufficiently small tail coefficient and adjusting probabilities at zero and one to make mean one. Karamata gives generating defect asymptotic c z^{1+α}(log(1/z))^{-b} (positive factor −Γ(−α) c' under this tail convention; only positivity matters). At α=1 and d=2 an actual nondegenerate critical law has D(z)≥cz², so ℓ bounded below and local extinction always, even if variance infinite. 

For scalar stable motion a_n=n^{1/β}l(n) with (H1), (H2), the strict dimension criterion is dα≷β, and at dα=β the exact series reads
 ∑ [ℓ(n^{d/β}l(n)^d)/(n l(n)^{dα})]<∞.                     (3)
This includes slow variation in both motion and offspring. It explains the type of boundary example in DF1985 Example6.3 where Cauchy attraction with a logarithmic motion scale makes a critical-dimensional model persistent. We do not claim their general ergodic random media without iid/finite-type conditions, or nonsymmetric walks. The convergence-side deterministic statement is stronger in environment scope only for the fixed finite type family.

## 2. Exact nonlinear local generating equations

For a deterministic finite-support initial test z:Z^d→[0,1], define
 u_n(x;z)=1−E_x^ξ ∏_{particles u at n}(1−z(S_u)).
Then u_0=z and (reproduction before movement)
 u_{n+1}=P u_n−D_ξ(Pu_n),                                  (4)
where D_ξ(v)(x)=D_{ξ_x}(v(x)). Every scalar g_i(u)=u−D_i(u) is nonnegative nondecreasing, every D_i nonnegative increasing convex, with D_i(0)=0 and D_i(u)≤π_min^{-1}D(u). These facts follow from criticality and convexity of f_i; no finite variance assumed. Nondegenerate type ensures D(u)>0 for every u>0. Also D(u)=o(u) at zero.

Since 0≤u_n≤P^n z and P preserves counting-measure sum by translation invariance, A_n(z):=∑_{x∈Z^d}u_n(x;z) finite and nonincreasing. Summing (4) gives exact identity
 A_{n+1}=A_n−∑_x D_{ξ_x}((Pu_n)(x)), A_0=∑z(x).             (5)
All summands nonnegative, Tonelli legitimate since Pu_n summable and D_i(u)≤u. Let A_∞(z) be its limit.

For the infinite Poisson initial field, independence over initial ancestors in fixed scenery and Poisson generating functional imply
 E^ξ exp(−∑_y φ(y)η_n(y))
   =exp[−λ A_n(z)], z(y)=1−e^{−φ(y)},                       (6)
for every nonnegative finitely supported φ. This can first be proved in finite starting boxes, then monotone limit of exponent sums, since A_n≤A_0 finite. Each local count is finite a.s.: conditional first moment from one ancestor at x equals p_n(y−x) by every local mean exactly one, so Eη_n(y)=λ∑_x p_n(y−x)=λ. Under increasing initial boxes expected finite local count yields finite limit a.s. for all countably many sites and times.

The laws of η_n are tight in N^{Z^d} with product topology (locally finite counting measures with vague topology on discrete lattice): choose coordinate cutoffs M_y with ∑_y λ/M_y arbitrarily small by countability; Markov plus product of finite integer sets compact. Equation (6) and monotonicity A_n→A∞ show all finite-dimensional Laplace transforms converge. By tightness, uniqueness of the finite-dimensional Laplace transforms determines the weak limit η_∞ for every deterministic scenery, and Eη_∞(y)≤λ by Fatou. The fixed-scenery one-step transition maps bounded cylinder-continuous functions (arbitrary bounded functions of finitely many integer coordinates) to cylinder-continuous functions in the nearest-neighbor case by finite dependency range. More generally for unbounded jumps, finite cylinder test dependence on distant starting vertices is not automatically a Feller property on all product configurations. For the present laws, however, uniform intensity bounds allow truncation: probability any offspring from origins outside radius R reaches a fixed finite target set B is at most
 λ∑_{x:|x|>R}∑_{y∈B}p(y−x)→0 uniformly in n,
and similarly for η_∞ because Eη_∞(x)≤λ. Restricted transition depends on finite starting coordinates and respects weak convergence. Hence law η_{n+1}→η_∞ also equals transition applied to η_∞, proving invariance for all assumed motions. No global Feller assertion without intensity bounds.

For single target y, initial z=z_0 δ_y, z_0∈(0,1], one has u_n(x)≤z_0 p_n(y−x), and using Poisson initial field (6) for one coordinate,
 E[e^{-θ η_∞(y)}]=exp[-λ A_∞((1−e^{-θ})δ_y)].
Mean of η_∞(y) is λ times lim_{z_0↓0} A_∞(z_0δ_y)/z_0 when that limit exists: use (1−e^{-θK})/θ↑K as θ↓0, θ∼z_0, and standard e^{-λ a} expansion since A∞≤z_0. Also initial test z_0=1 gives occupancy probability
 P^ξ(η_n(y)>0)=1−exp[−λ A_n(δ_y)],                          (7)
by direct no-descendants product (or φ→∞). These identities distinguish intensity persistence from complete local extinction.

## 3. Convergence of the series implies full intensity for every scenery

Write M_n=sup_x p_n(x)≤C a_n^{-d}; for fixed target y and amplitude z∈(0,1], let u_n=A_n field for zδ_y. From (4) and first-moment domination,
 Pu_n(x)≤ z p_{n+1}(y−x), max Pu_n≤ z M_{n+1}.
Because D convex with D(0)=0, ratio D(w)/w nondecreasing (defined 0 in limit at 0). For each x,
 D_{ξ_x}(Pu_n(x))≤ π_min^{-1} [D(z M_{n+1})/(z M_{n+1})] Pu_n(x).
Sum and use A_n≤z in (5) to get
 0≤(z−A_∞(zδ_y))/z
 ≤ π_min^{-1}∑_{n≥0} D(z M_{n+1})/(z M_{n+1}).             (8)
For every fixed n, summand→0 as z↓0 (D(w)=o(w)). Uniformly z≤1 it is ≤D(M_{n+1})/M_{n+1}, which is at most C' a_{n+1}^d D(a_{n+1}^{-d}) for large n: apply monotonicity of D(w)/w, M_{n+1}≤C a_{n+1}^{-d}, then RV for the fixed factor C. The series is summable by I<∞. Dominated convergence gives A∞(zδ_y)/z→1. From §2 Eη_∞(y)=λ for every y, deterministic scenery arbitrary, proving persistence. This sufficiency argument is not using a rare-event independence claim or a spine; it remains valid in recurrent motion if the displayed series is summable (for actual nearest neighbor at d2 α1 it never is).

## 4. Divergence implies complete local extinction: smoothing and typewise Jensen losses

Work on one good iid scenery event, as follows. Let h_n=floor(n^{1/2}) (any fixed power η∈(0,1) works) and choose integer K large enough that a_{n−h_n}=o(n^K), using positive RV index. For all types i, spatial x with |x|≤ n^K,
 P^{h_n+1}1_{ξ=i}(x)→π_i uniformly almost surely.             (9)
Indeed it is weighted sum of independent Bernoulli indicators with weights p_{h_n+1}(x,y), sum1 and sum squares ≤max p_{h_n+1}≤C a_{h_n+1}^{-d}; a_{h_n+1} has positive polynomial growth. Hoeffding at any tolerance →0 sufficiently slowly (e.g. a_{h_n+1}^{-d/4}) gives stretched-exponential failure; union over polynomial many x and finite i, summable. This uses a single deterministic time power, not false iid scenery observed along a path. Symmetry of P allows transferring the smoothed indicator across counting sum. For unbounded displacements, (9) still applies: weights may be countably many; weighted Hoeffding follows by finite truncation and approximation in L¹ of weights. Uniform radius n^K covers all relevant mass by (H2), rather than a claim of finite propagation.

Fix any target y∈Z^d and z∈(0,1], and suppose for contradiction A_∞(zδ_y)=a>0. Write h=h_n. From (4), P u_n≤P^{h+1}u_{n−h} pointwise, and by counting sum,
 ∥P^{h+1}u_{n−h}−Pu_n∥₁=A_{n−h}−A_n→0.                 (10)
This is exact even if individual local offspring means elsewhere could vary? Here means all one, and the operator P preserves total sum; no random stationarity assumption. The nonnegative field u_{n−h}(x)≤z p_{n−h}(y−x); by tightness S_{n−h}/a_{n−h} and a_{n−h}=o(n^K), mass outside |x|≤n^K tends to zero. For each i, apply (9) and symmetry of P:
 ∑_{x:ξ_x=i} P^{h+1}u_{n−h}(x)
   =∑_x u_{n−h}(x) P^{h+1}1_{ξ=i}(x)
   =π_i A_{n−h}+o(1)→π_i a.
Together (10) therefore yields
 ∑_{x:ξ_x=i} (Pu_n)(x)→π_i a.                              (11)
Key point: even though Pu_n is a random function correlated with the scenery, (11) follows by deterministic positivity/small total loss and a uniform smoothing event, not by declaring the field independent of its local type.

Now choose fixed R large so the mass of Pu_n outside B_n={x:|x−y|≤R a_n} is bounded by π_min a/4 for all sufficiently large n. This follows from Pu_n(x)≤z p_{n+1}(y−x), tight S_{n+1}/a_{n+1}, a_{n+1}/a_n→1. Equation (11) implies that for every i and all large n,
 ∑_{x∈B_n:ξ_x=i} Pu_n(x)≥π_i a/2
after choosing tail bound and margins. Put c=π_min a/2 and V_n=|B_n|∼C_R a_n^d. For each type apply Jensen to the V_n slots in B_n, using the values Pu_n(x) in type i slots and zero in others. Because D_i(0)=0 and D_i increasing convex,
 ∑_{x∈B_n:ξ_x=i} D_i(Pu_n(x))≥ V_n D_i(c/V_n).
Summing i and using ∑ D_i≥D (each π_i≤1) gives lower bound on actual total defect loss
 A_n−A_{n+1}
   =∑_x D_{ξ_x}(Pu_n(x))
   ≥V_n D(c/V_n)
   ≥c_0 a_n^d D(a_n^{-d})                                  (12)
for all sufficiently large n, with c_0>0 possibly dependent on a,z,R. Last inequality follows from regular variation at fixed scale factor c/C_R and V_n/a_n^d→C_R; no need any individual type defect asymptotics. If I diverges, summing (12) contradicts A_n nonnegative and A_0=z. Therefore A∞(zδ_y)=0. The good event (9) is common to all fixed y,z and observations are deterministic after fixing that scenery; no uncountable union over test amplitudes is being made. In particular apply z=1, and (7) gives Pη_n(y)>0→0. A union bound over any finite target set establishes complete local extinction in probability, hence η_∞=empty almost surely. This is stronger than mere non-persistence (loss of mean intensity). The finite time expectations remain λ, so this extinction entails severe lack of uniform integrability, not a contradiction.

Annealed statements follow by bounded convergence of local test probabilities on the good scenery set. For persistence, mean λ of quenched limiting fields implies mean λ of mixed annealed limit by Tonelli. For non-persistence, limiting field empty. Strict dimension and integral tests follow from positive-index a_n RV, D(z)=z^{1+α}ℓ(1/z) and Potter (series exponent −dακ); under simple random walk at dα=2, use integral equivalence on logarithmic multiplicative blocks or RV uniform convergence to justify sum n^-1 ℓ(n^{d/2}) finite iff ∫∞ ℓ(s)ds/s finite, even if ℓ oscillatory. For general stable norming dα=β, substitution a_n=n^{1/β}l(n) gives (3) exactly. 

Move-then-reproduce convention: corresponding operator S=P g_ξ, whereas T=g_ξ P. For finite-support initial z on [0,1], S^n z=P T^{n−1} g_ξ(z) for n≥1. Counting-sum P preserves mass. Use terminal z'=g_ξ(z) (same support). For single target z'=g_{ξ_y}(z_0)δ_y; positive for z_0>0 and z'/z_0→1 by criticality. Thus both convergence-side intensity and divergence-side extinction carry over without identifying nonconstant T/S lattice recurrences.

## 5. Historical source and precise novelty scope

D.A. Dawson and K. Fleischmann, Critical Dimension for a Model of Branching in a Random Medium, Z. Wahrscheinlichkeitstheorie verw. Gebiete70 (1985)315–334, DOI10.1007/BF00534864. Direct full PDF https://link.springer.com/content/pdf/10.1007/BF00534864.pdf (also individual indexed PDF pages verified). The actual model is spatially static critical local offspring, initialized with homogeneous Poisson field. Section3 defines persistence as limiting intensity no loss, cites Liemant for convergence of the counting field, and proves Theorem3.1 (3.5) exact pathwise spine summability criterion involving g_x(s)=1−f'_x(1−s). This is prior Kallenberg-type persistence criterion, not ours. Their §5 Theorem5.1 proves strict dimension regimes under ergodic RV (necessity iid), with critical index not fully classified; Theorem5.2 adds normal motion domain and pure-power defect derivative expectation to get exact dimension cutoff. Example6.3 illustrates critical persistence by slowly varying Cauchy motion norming. Primary p.4 (Theorem3.1), p.8–10 (Theorems5.1/5.2 and proof), p.11–12 (classical medium example) verified directly by web PDF extracts. In particular their exact formula already suggests a summability refinement: retaining the averaged regularly varying g rather than weakening it to a neighboring power in their proof would yield a closely related criterion. We do not claim the dimension threshold, general pathwise criterion or averaging insight new. The independent elementary nonlinear mass proof here bypasses spine last-exit, obtains exact series including arbitrary slowly varying factor in this finite-type iid symmetric setting, and proves complete local extinction on divergent side. Its convergence proof for Poisson initial field is also elementary rather than a new general cluster equilibrium theorem. If the exact series is found elsewhere, retain as prior-derived alternative and no first criterion claim.

Direct related classical medium stable-domain branching literature (Kallenberg prior) and source Klenke spatial catalytic branching review §1.1 support the historic averaging intuition in the static critical setting. Main linked survival/Slack, total-mass and spatial superprocess manuscripts concern finite initial masses and conditional survival; none of their limits alone proves this infinite-field persistence criterion. No extra general ergodic, unbounded-type, nonsymmetric, or non-Poisson initial-field statement.

Indexed exact searches historical title + persistence summability/slow variation returned primary paper and the above classic discussion, no matching separate finite-type explicit boundary/local-extinction theorem yet. Direct WRS full-text, Diderot and AI Proof Watch screening completed 28 December 2026; no exact explicit finite-type slowly-varying criterion found apart from the closely related classical source. Treat this as a standalone prior-aware summability refinement and elementary proof, not the first persistence criterion. Current evidence does not establish historical priority.
[Extension to all stationary ergodic finite-type media](All-Stationary-Ergodic-Finite-Types.md): exact borderline and complete local extinction without independence or mixing, including periodic scenery, for symmetric support generating Z^d. Two independent mathematical cold audits.
