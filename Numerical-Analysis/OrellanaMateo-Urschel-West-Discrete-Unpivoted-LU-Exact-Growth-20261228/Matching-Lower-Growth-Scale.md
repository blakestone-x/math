# Exact probabilistic growth scale for discrete unpivoted LU

Internally audited lower-bound theorem; 2026-12-28. Two independent cold mathematical reviews and director check passed. This is a matching lower companion to the separately frozen upper manuscript (exact 12756 bytes), not a replacement for it.

## 1. Statement and provenance

Let A be an n by n matrix of independent copies of any fixed, nondegenerate, finitely supported real random variable ξ, whose support may be noncentered. Let E_n be the event that all strict leading square blocks are nonsingular; on E_n write the unique elimination factorization A=LU with L unit lower triangular, U upper triangular. Use the exact source quantity G_n=max(||L||_max,||U||_max/||A||_max). Then for every η>0 there exist cη,Cη>0 such that for all sufficiently large n,

 P(E_n and G_n < cη n^(3/2) sqrt(log n)) < η,
 P(E_n and G_n > Cη n^(3/2) sqrt(log n)) < η.

The second statement is the separate upper manuscript. The new content here is the first statement, also for the actual all-leading-blocks nonsingularity event contained in E_n. Since source Corollary 1.2 proves a uniform positive lower bound for that event, these give tightness and inverse tightness of G_n/(n^(3/2)sqrt(log n)) conditional on successful elimination, or strong nonsingularity. In particular log G_n/log n→3/2 conditionally in probability. No exact limiting law or fixed leading coefficient is claimed.

Primary source Samuel Orellana Mateo, John Urschel, Nicholas West, LU Factorization of Discrete Random Matrices, current unversioned arXiv HTML https://arxiv.org/html/2608.08998 currently v1 August 10, 2026, §1.3 Theorem 1.1 (finite-support iid growth upper n^(5/2+δ) with positive constant probability) and immediately following sentence predict correct exponent 3/2 for discrete and continuous matrices. Eq defining growth and distinction strict leading blocks appear lines 57–61. Corollary 1.2 lines 87–91 gives uniform positive strong nonsingularity probability. Source Bernoulli probability Conjecture 1.5 is separate and not answered.

Direct primary dependency Rudelson and Vershynin, The smallest singular value of a random rectangular matrix, https://arxiv.org/html/0802.3956v4, §3 small-ball theorem, Lemma 3.6 incompressible LCD lower bound, §4.1 Lemmas 4.4–4.8 and Theorem 4.3. Their theorem assumes centered subgaussian entries; below we explicitly adapt its actual net proof to arbitrary scalar means (not silently apply it). Source Corollary 2.6 (Jain–Sah–Sawhney theorem) gives exponentially small singularity probability for all source finite support laws. October 2026 John Urschel (sole author), https://arxiv.org/html/2610.06785v1, Theorem 1.3 gives an exact inverse-exponential limiting law for the actual Gaussian unpivoted growth factor, rate 2/(3√π), a different ensemble. Theorem 1.2 also gives the identical upper order for Haar-left preconditioning. Classical Sankar–Spielman–Teng Gaussian growth bounds are cited in source §1.1; no priority claim for the Gaussian case. Direct current repo exact arXiv ID and author search absent at prior gate, live WRS and Project Diderot direct searches absent (upper manuscript records details). Fresh targeted lower-growth search returned original and related Gaussian literature, no analogous discrete matching lower. Priority provisional.

Normalize variance to 1 by dividing ξ by positive SD; this leaves L unchanged and multiplies U and A by the same factor, preserving G. Write ξ=μ+X with EX=0, EX²=1, |X|≤B. Constants below may depend on the law.

Mandatory nearby prior: John Urschel (sole author), *On the Growth Factor of Random Matrices*, arXiv:2610.06785v1, October 5, 2026, https://arxiv.org/html/2610.06785v1. Theorem 1.2 obtains the same upper order n^{3/2}√log(en) for a fixed invertible matrix left-preconditioned by a Haar orthogonal matrix. Theorem 1.3 gives the exact inverse-exponential limiting law of the actual Gaussian unpivoted growth factor normalized by n^{3/2}. Both results are prior, for distinct ensembles; neither is the present discrete iid theorem.

## 2. Structural lemma for a rank-one mean shift

Let V be a k by (k−2) matrix of iid ξ and W=ker(V^T). There exist fixed positive a,γ,c,ρ and δ such that with probability 1−Ce^(−ck):

(i) W is two dimensional;
(ii) every unit w in W is (δ,ρ)-incompressible, meaning its distance to all vectors with at most floor(δ k) coordinates nonzero exceeds ρ;
(iii) LCD_(a sqrt k,γ)(W) ≥ exp(ck), with LCD_(α,γ)(w)=inf{t>0: dist(tw,Z^k)<min(γt,α)}, and W LCD infimum over its unit vectors;
(iv) sup_{unit w∈W}|μ sum_i w_i|≤C.

Proof. (i) follows from exponential singularity bound for leading (k−2) square block; (iv) follows by averaging the k−2 columns. For the centered columns X_j put bar X=(1/(k−2)) sum X_j. Since w·(bar X+μ1)=0, the left side of (iv) is at most ||bar X||. Its k coordinates are independent centered subgaussian variables of scale C/sqrt(k−2), by boundedness and Hoeffding. Thus for a sufficiently small fixed h>0, each E exp(h k bar X_i²)≤C', by integrating subgaussian tails, and the product mgf of these independent coordinate squares gives P(||bar X||>C)≤e^(−ck) for fixed sufficiently large C.

For (ii) and (iii), use centered matrix Z=V−μ11^T, with ||Z||≤K sqrt k except exponentially small probability by standard bounded iid subgaussian operator norm bound (RV Lemma 2.3, transpose). Independent rows of Z^T act on deterministic w. For any unit w the scalar S=∑ w_i X_i has variance 1, fourth moment bounded uniformly (independence, centering and bounded fourth moments). Its independent difference S−S' has second moment 2 and bounded fourth; Paley–Zygmund therefore gives constants b,h>0 with sup_z P(|S−z|≤h)≤1−b, by the elementary implication that if both S,S' lie within h of z then |S−S'|≤2h. For independent copies of S, the probability that ||Z^T w+z1||≤c0 sqrt k is ≤e^(−c1 k), uniformly in deterministic z, by Chernoff on the number of coordinates outside interval [−h,h]. 

On the operator norm good event, if a unit w is compressible, it lies within 2ρ of a sparse unit vector. Take a fixed-radius ρ-net on sparse unit vectors, of size ≤binom(k,floorδk)(1+2/ρ)^(δk), and independently a constant-mesh net on z∈[−|μ|sqrt k,|μ|sqrt k], with mesh ≤c0/4 and size O(1+sqrt k). If V^T w=0, then Z^T w+μ(sum w_i)1=0. Approximate w and its scalar shift separately. With ρ sufficiently small the resulting norm is ≤c0 sqrt k; then take δ sufficiently small so the sparse net entropy is <c1 k/2. Union bound proves (ii) exponentially. The incompressible LCD baseline ≥c_* sqrt k from RV Lemma3.6 uses only incompressibility; choose γ small as allowed there.

For (iii), replicate RV Lemmas4.6–4.8 using the same deterministic LCD levels S_D={unit incompressible w: D≤LCD_(α,γ)(w)<2D}, D dyadic from c_*sqrt k, with α=a sqrt k. RV Lemma4.7 gives a (4α/D)-net INSIDE S_D of cardinal ≤(C0 D/sqrt k)^k, with C0 depending on baseline c_* but not on a if a is sufficiently small. Explicitly approximate w by normalized p∈Z^k with ||p||≤3D via LCD definition and choose representatives inside S_D. The small-ball bound of RV §3 for the centered sum S=∑w_iX_i (and arbitrary center z) yields
 sup_z P(|S−z|≤t) ≤ C(t+D^-1+exp(−c_s α²)).
Tensorization over independent rows (or integration of the exponential moment of −S²/t²) gives
 P(||Z^T w+z1||≤t sqrt k) ≤(C'(t+D^-1+exp(−c_s α²)))^(k−2)
for any z. Fix small ν>0 and choose a≤ν/(16K), so net approximation in Z^T costs ≤ν k/(4D). Independently mesh [−|μ|sqrt k,|μ|sqrt k] at spacing ≤ν sqrt k/(4D): at most C_μ,ν(1+D) mesh points. If a level contains a V^T-null vector then some net pair (w0,z0) has ||Z^T w0+z01||≤ν k/D. Take t=ν sqrt k/D. For large k, and D≤exp(c_d k), c_d>0 sufficiently small relative to c_s a², t dominates D^-1 and exp(−c_s α²). The net union bound is
 C_μ,ν(1+D)(C0 D/sqrt k)^k (C''ν sqrt k/D)^(k−2)
 ≤ C_μ,ν poly(k) (1+D)^3 (C1 ν)^(k−2).
Choose ν small first so C1ν<1/4; then c_d small so this is ≤exp(−c2 k) uniformly all such levels. There are O(k) dyadic levels. Include the centered operator norm failure and (ii) failure. Taking a final smaller positive c proves the claimed structure. The independent scalar mesh is essential: no large rank-one mean term is included in the approximation operator norm.

## 3. Rare-strip lower bound uniformly on structured null planes

Consider any sequence k→∞ and 2D subspaces W⊂R^k satisfying the structural conclusions (ii)–(iv) with fixed constants, not necessarily random. For an orthonormal pair q,p in W let Z=(q·ξvec,p·ξvec) where ξvec is an independent iid column of length k. For any fixed F,G smooth nonnegative functions of compact support in (−1,1) and (1,2), respectively, both not identically zero, and h_k∼C/k for fixed C>0, we have
 liminf inf_{eligible W,p,q} h_k^-1 E[F(Z1/h_k)G(Z2)] >0.
The lower constant can be chosen independent of fixed C>0, because the limiting argument below works along any positive polynomial sequence h_k. In particular for all large k one has P(|Z1|≤h_k, 1≤Z2≤2) ≥c h_k.

Proof. Choose distinct atoms of X with difference d≠0 and respective positive masses. Symmetrization gives |E exp(itX)|≤exp(−c_0 dist(dt/(2π),Z)^2) for all real t, since |φ(t)|²=E cos(t(X−X')) and the chosen pair contributes a fixed positive multiple of 1−cos(dt). Put a_i=(q_i,p_i). Then ||∑a_i a_i^T||=||I_2|| and the LCD structure implies, uniformly for |θ|≤exp(c'k) for some c'>0,
 |φ_Z(θ)| ≤ exp(−c_1 min(|θ|²,k)).
Indeed the vector (d/(2π))(θ1 q+θ2 p) has norm |dθ|/(2π); below the LCD threshold its distance to the integer lattice is at least min(γ|dθ|/(2π),α), giving the product CF bound. The deterministic mean exp(i times a linear shift) has modulus one.

For any eligible input sequence, reorder the coordinate pairs a_i in decreasing norm, which does not change the law of the iid centered sum. By diagonal extraction obtain limits a_i→b_i for each fixed i, and a convergent bounded shift m=(μsum q_i,μsum p_i). For each fixed j, since the complement of the first j indices has squared projection norm at least ρ² in every unit direction (incompressibility for all directions in W), I−∑_(i≤j) b_i b_i^T≽ρ²I. Hence Q=I−∑_(i≥1)b_i b_i^T≽ρ²I. The centered CF product converges pointwise to the CF of ∑_(i≥1)b_i X_i + Normal(0,Q) independent, plus shift m. For explicit verification, after the first j coordinates, max_i>j ||a_i||≤sqrt(2/(j+1)); Taylor log φ_X(t)=−t²/2+O(|t|³) uniformly for small t; for each fixed θ the tail cubic sum is ≤C|θ|³ sqrt(2/(j+1)). First k→∞ then j→∞ proves the claimed product. The series converges in L²; the Gaussian convolution density is bounded continuous and strictly positive everywhere.

Fourier inversion applied to F(Z1/h)G(Z2) gives, after dividing by h, an integral with integrand (2π)^−2 φ_Z(θ) Fhat(hθ1) Ghat(θ2) up to sign convention. For |θ|≤sqrt k bounded by Ce^(−c|θ|²) with bounded transforms. For sqrt k<|θ|≤exp(c'k) the bound Ce^(−ck) times integral of |Fhat(hθ1)Ghat(θ2)| is O(h^-1 exp(−ck)); no volume exponential problem. Beyond exp(c'k), Schwartz tails of Fhat and Ghat similarly bound this integral by o(1) for h polynomially small. Thus along extracted subsequences dominated convergence gives limiting integral equal to (∫F)∫G(y) f_∞(0,y)dy>0. Uniform positive liminf follows by contradiction: any sequence with values tending to zero has such a subsequence with strictly positive limit. This proves the strip bound. Fixed h=M/n for k in a fixed proportional interval and any fixed M is admissible, with constant independent of M by the same contradiction argument (indeed for all h between k^-2 and k^-1/2). Divide by ||F||∞||G||∞ if necessary.

## 4. Adaptive near-zero pivot

Let F_j be sigma-field of the first j full columns of A. Restrict k to I_n={ceil(n/2),...,floor(3n/4)}. Let V_k be the first k−2 columns restricted to first k rows; its null plane W_k as in §2 is F_(k−2)-measurable. On its valid two-dimensional event let R_k=||P_(W_k) e_k||. Set R_k=0 if rank fails. By exchangeability of row indices, E R_k² ≤2/k, since trace P_W=2 on rank-good event and the rank event is itself permutation invariant. Thus expected number of k with R_k>L/sqrt n is at most Cn/L². By Markov, with probability at least 1−C'/L²−o(1), at least n/8 of I_n have both full structural conclusions and R_k≤L/sqrt n. This holds for fixed L large: structural failure union O(n)e^(−cn). On such k, select p_k=P_W e_k/R_k and q_k any measurable orthonormal complement in W_k. If R_k=0 choose any measurable orthonormal pair; in this case all vectors in W have kth coordinate zero. Measurable choices via ordered coordinate pivoting or simply finite support.

Given F_(k−2), the next column a=A_[k],k−1 is independent. With h=M/n, fixed M>0, §3 says the event |q_k·a|≤h, 1≤p_k·a≤2 has conditional probability at least cM/n. In this event the line perpendicular to a within W_k is spanned by unit
 w_k=((p_k·a)q_k−(q_k·a)p_k)/sqrt((p_k·a)^2+(q_k·a)^2).
It is the full null line of the transpose of first k−1 columns in first k rows. Since q_k·e_k=0, |w_k·e_k|≤R_k h≤LM n^(-3/2). The R=0 case follows automatically.

Let k* be the earliest good index at which strip event occurs. Its selection depends only on F_(floor(3n/4)−1). The conditional hazard bound just proved implies
 P(no selected success and at least n/8 good trials)≤(1−cM/n)^floor(n/8).
For a direct proof, multiply the indicator of no success through trial k by (1−cM/n)^(-number of good trials through k). It is a nonnegative supermartingale under the increasing F_(k−1) filtration, because whether the trial is good is known one step beforehand and its conditional failure probability on good is at most 1−cM/n. Markov gives the displayed bound. In particular probability of no selection ≤C/L²+exp(−c'M)+o(1). The constants are independent of fixed L,M; choose them large in that order to make probability arbitrarily small. This argument never assumes independence between null planes at different k.

## 5. Fresh extremes on many independent trailing columns

Given the selected index and unit w=w_k*, independent full columns j>floor(3n/4) are available. All such w obey incompressibility and |μsum w_i|≤C. We show uniformly
 P(w·ξvec≥c0 sqrt(log n)) ≥ n^(-1/2)
for all sufficiently large n with k∈I_n (reducing c0 as needed). Split D={i:|w_i|≤1/log n}, H=D^c. Cardinal |H|≤(log n)^2 <floorδk. Incompressibility implies v=∑_(i∈D)w_i²≥ρ², and clearly ≤1. The centered sum over H has variance ≤1, so it lies in [−2,2] with probability ≥3/4 by Chebyshev. It is independent of S_D=∑_(i∈D) w_i X_i.

Set λ=b sqrt(log n) for small fixed b>0. Let K(λ)=log E exp(λ S_D)=∑log E exp(λ w_i X). The scalar logmgf ℓ(t) of bounded X satisfies ℓ'(0)=0 and ℓ''(0)=1, so uniformly for 0≤s≤λ, (1/2)v≤K''(s)≤2v for large n (λ max_D|w_i|→0). Hence under the exponentially tilted measure at λ, S_D has mean mλ=K'(λ) between ρ²λ/2 and 2λ, variance ≤2. By Chebyshev there exists absolute constant C0 (e.g.4) such that tilted probability of [mλ−C0,mλ+C0] ≥3/4. On this interval S_D≥ρ²λ/4 for large n. Undoing tilt, K(λ)≥0 by Jensen, so original probability of interval is ≥ (3/4)exp(−λ(2λ+C0)). Choose b sufficiently small that this is ≥2 n^(-1/2) for large n. Independently H contributes ≥−2 with probability ≥3/4, deterministic mean ≥−C. Consequently the full projection exceeds c0 sqrt(log n) with probability ≥n^(-1/2) for some c0>0.

There are at least n/4 fresh columns. Conditional on all columns used in index selection, the projections in these columns are independent with the bound above. Thus conditional probability their maximum fails to exceed c0 sqrt(log n) is at most exp(−sqrt n/4); this holds uniformly whenever a successful index is selected. No nonuniform local limit estimate in moderate-deviation regime is needed: bounded tilted variance provides the lower bound directly.

## 6. Growth lower conclusion

On E_n, the strict leading (k*−1) square block is nonsingular, so the selected w_{k*} has nonzero kth coordinate: otherwise its restriction to first k*−1 rows would be in the nullspace of that square block's transpose. The vector w/w_k* gives exactly the coefficients of the kth eliminator row on the first k* original rows. Indeed it has last coefficient 1 and annihilates the first k*−1 columns; uniqueness follows from invertibility of that leading block. For every j≥k*,
 U_{k*,j} = (w·A_[k*],j)/w_k*.
Thus on E_n, whenever the chosen rare-strip index exists and the fresh extreme exceeds c0 sqrt(log n),
 G_n≥ ||U||_max/||A||_max ≥ [c0/(LM max|ξ|)] n^(3/2) sqrt(log n).
The probability of E_n and failure is bounded by C/L²+exp(−c'M)+o(1), including rank/structure failure and trailing-column extreme failure. Given η choose fixed L,M to make this <η for all large n. This proves the matching lower in §1, using the separate upper manuscript for the upper, and source positive probability to obtain conditional statement.

## 7. Scope / adversarial points

- A nonzero mean is not discarded: one extra scalar net handles the structural theorem, and mean projection bounded via averaging independent columns. This includes ordinary biased Bernoulli {0,1}, not just Rademacher.
- Conditioning on successful elimination would alter column law. Every rare event and projection estimate above is carried out before intersecting with E_n; the final algebra alone uses E_n.
- The finite-support atom pair gives global characteristic-function decay up to exponential LCD radius. Berry–Esseen alone at strip width O(1/n) would be insufficient. Uniform positivity of the strip density limit is via compactness and a genuinely nondegenerate Gaussian convolution, not an unproved CLT for the whole normal vector.
- The trailing-column maximum adds sqrt(log n); using a single column would only prove exponent lower. The tilt argument does not require full coordinate delocalization.
- Probability of G having this order conditional on E_n is a genuine two-sided tightness statement; does not assert convergence in distribution or an exact constant. Strong nonsingularity probability itself is not newly estimated.
- The upper companion, primary source and this matching lower dependency must be audited independently; External priority and peer review remain provisional.
