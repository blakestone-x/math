# Cyclic adjacent transpositions: microscopic, mesoscopic, diffusive and late-time distance laws

Mathematical manuscript independently cold-audited twice internally; version-specific source attribution separately verified. No external peer review or priority certification. Primary source N. Berestycki and R. Durrett, *Limiting behavior for the distance of a random walk*, Electronic Journal of Probability 13 (2008), 374–395, DOI 10.1214/EJP.v13-490, published §2.3 Conjecture 3 (Eq. 9) and its adjoining prediction that Theorems 2 and 4 carry over from linear to cyclic adjacency, https://projecteuclid.org/journals/electronic-journal-of-probability/volume-13/issue-none/Limiting-behavior-for-the-distance-of-a-random-walk/10.1214/EJP.v13-490.pdf#page=9 (printed p.382). The older arXiv:math/0604188 current 16-page version does not contain this cyclic section; the March 5, 2007 full author draft is https://sites.math.duke.edu/~rtd/distrw/newdist5.pdf printed pp.5–7,11,16. Source (1) has a single rate-one clock choosing an adjacent transposition uniformly; cyclic modification includes n equally likely edges. The source's Brownian-range formula literally tends to 1/2 as t→∞. The deterministic diameter theorem of van Zuylen–Bieron–Schalekamp–Yu (2016), arXiv:1402.4867, already implies this literal formula cannot hold at all large t, since the diameter is floor(n²/4). We credit that prior obstruction rather than claim its discovery. The theorem here determines the actual limiting cyclic metric, proves the microscopic/intermediate scales, and gives explicit torus Fourier law. The optimal displacement criterion is Jerrum (1985), not new. For the linear model, Eriksson–Eriksson–Sjöstrand, Eriksen and Bousquet-Mélou (arXiv:0909.0103 Proposition 11) provide prior exact inversion expectations, including the microscopic limiting series. The Bessel integral below equals that prior series; it supplies the explicit form of the published theorem's correct hitting-time curve and cyclic convergence, not a new line mean. A version-dependent indexing typo is noted below. Conventional exact-source/author, cyclic adjacent distance random interchange, Jerrum limit, and formula searches found these prior ingredients but no matching cyclic limiting law. Live repository exact DOI, arXiv ID and author/title gates returned no files before selection and freeze. Comprehensive specialist archive priority remains uncertified.

## 1. Theorem and time normalization

Represent n labeled cards on cyclic sites Z/nZ. Let each of the n edges carry its own independent rate-one Poisson clock and swap its two cards at a ring. Work initially from identity and denote by Π_n(s) the permutation mapping each label to its location after microscopic time s. Let L_n(s)=d_cyc(Π_n(s),id), where distance counts swaps of adjacent fixed sites including the wrap edge (cyclic rotations are NOT quotiented out). In the source total-rate-one time D_n(ns)=L_n(s) in law, since there are n edges. For n≥4 (irrelevant small exceptions), the following limits hold in probability and L¹:

(i) Fixed s>0,
L_n(s)/n→f(s)=∫_0^s e^{-4u}(I_0(4u)+I_1(4u))du,
where I_k is the modified Bessel function. Equivalently
f(s)=Σ_{d≥1} P(Y_s^0>Y_s^d)
for two labels of infinite-line rate-one-per-edge stirring. If p(u)=P(Y_u^0>Y_u^1) and T_x is the first hit of x by a total-rate-four simple random walk from 0, the exact hitting formula is
f(s)=Σ_{x≥0}∫_{[0,s]}P(T_x∈du)p(s−u), T_0=0.
The published source Eq5 (p.379) correctly uses x≥0. Its proof Eq14 (p.387) restates the sum with x≥1, an indexing typo, although the immediately following local hitting-time formula correctly uses T_{j−i−1}. The March 2007 author draft has both errors in Eq5/13 and the local hitting formula. The published line theorem's correct curve is recovered here. The analytic formula equals the Bousquet-Mélou prior line series
f(s)=s Σ_{j≥0} (−1)^j (2j)! (2s)^j/[j!(j+1)!²],
and f(s)∼s at zero. No novelty claimed for that prior series.

(ii) If s=s_n→∞ and s_n/n²→0,
L_n(s_n)/(n√s_n)→√(2/π).
This proves the source's cyclic version of Theorem 4 and the large-s behavior of f.

(iii) For t>0 fixed,
L_n(n²t)/n²→F(t)= (1/2) E|U_t−U'_t|,
where U_t,U'_t are independent centered signed representatives in [−1/2,1/2) of N(0,2t) modulo 1. Equivalently,
F(t)=1/6 + (1/π²) Σ_{k≥1} [ (−1)^k e^{-4π²k²t}−(1/2)e^{-8π²k²t} ]/k².
It is analytic and strictly increasing on (0,∞), F(t)∼√(2t/π) at zero, and
F(t)=1/6−π^{-2}e^{-4π²t}+O(e^{-8π²t}) at infinity.
This is the actual replacement for source Conjecture 3's Brownian range. In particular the limit tends to 1/6, not 1/2. This remains true independent of the misleading circle-radius wording once the jump-rate normalization (1) is fixed.

(iv) For every s_n/n²→∞, L_n(s_n)/n²→1/6 in probability and L¹, even when started from an arbitrary deterministic sequence of initial permutations and measuring distance of the final permutation to identity. No full-permutation total variation mixing is asserted or needed.

## 2. Affine lift and the deterministic crossing formula

Use indices 0,...,n−1 or 1,...,n interchangeably. For a permutation π of fixed sites, an admissible displacement lift is an integer vector d_i with i+d_i≡π(i) mod n and Σ_i d_i=0. It defines a periodic bijection W:Z→Z by W(i)=i+d_i and W(i+n)=W(i)+n. Every actual sequence of cyclic adjacent swaps from identity to π defines such a lift by counting signed ±1 movements of each card, including wrap swaps. Conversely all such lifts can be realized by affine simple swaps as shown below.

For distinct residues i<j in a common fundamental interval, put
C_{ij}(d)=floor((j−i+d_j−d_i)/n).
Final difference is not a multiple of n because π is a permutation. The absolute value |C_{ij}| counts the number of inversion orbits of this pair of residues in the periodic bijection. Indeed represent relative translates by the pairs i,j+kn for all k∈Z. Their initial difference lies in (kn,kn+n), their final difference is j−i+d_j−d_i+kn. The number of k at which the signs differ is exactly |C_{ij}|. Pairs of equal residues never invert. Thus
ell(d)=Σ_{i<j}|C_{ij}(d)|
is the number of inversion orbits.

For completeness, this equals the minimum number of affine simple swaps to realize a given lift. On the infinite periodic sequence, swap adjacent domain entries W(p)>W(p+1) and all their period translates. This preserves periodicity and the zero-sum displacement condition, even across the seam (the rep values change by offsets +n and −n). The inversion-orbit count drops by one: the involution on the domain exchanges adjacent entries and their disjoint translates, and preserves the relative order of every unordered pair of domain points other than the exchanged adjacent pairs; hence it bijects all other inversion orbits. If no adjacent inverted entries exist, the bijection W is strictly increasing on Z, and therefore W(i)=i+constant by surjectivity. Its zero-sum displacement makes this identity. Iteration thus sorts in ell(d) steps; conversely one simple swap changes the inversion-orbit count by exactly one, giving the same lower bound. Project this word to cyclic swaps of sites. Equivalently for each pair of cards the net oriented crossing count equals C_{ij} up to sign: a swap between those two cards changes the floor by ±1, any swap with a third card does not change it, since a displacement of one cannot cross a multiple of n while both distinct residues remain distinct. This also shows a path of length ell(d) realizes each pair's absolute crossing count without cancellation.

The key prior result of M. Jerrum, *The complexity of finding minimum-length generator sequences*, Theor. Comput. Sci. 36 (1985), 265–289, Corollary 3.7 and Theorem 3.9, directly restated as Theorem 4 in van Zuylen et al arXiv:1402.4867 printed p.4, is that a cyclic sorting sequence is shortest precisely when each card pair is swapped at most once and its net displacement range is at most n. Reverse a sorting path to get the same criterion from identity. Therefore a shortest path has admissible lift d^* with max d^*−min d^*≤n and length ell(d^*). Conversely any admissible lift with range at most n has |C_{ij}|≤1 (since 0<j−i<n), so its reduced affine path swaps each pair at most once, and Jerrum's criterion makes it shortest. This imports the exact prior optimality result, not a conjecture or an assumption of nearest-displacement optimality.

## 3. Balanced representative choice and quantitative small-time lift comparison

Given an actual lift d, let v_i be its representative modulo n in [−n/2,n/2). Then Σ_i v_i=nK for some integer K (since Σd_i=0). If K>0 subtract n from the K largest representatives; if K<0 add n to the |K| smallest; if zero make no change. These operations are feasible: for positive K, the total sum cannot exceed n/2 times the number of strictly positive entries, so there are enough positive largest representatives; analogous negative case. The adjusted vector v' has sum zero and spread≤n. For example when K>0, shifted positive entries lie below all unshifted entries, the largest unshifted is no larger than the smallest shifted's original value, and the wrap by n gives spread≤n. The K<0 case is the reflection, with the signed endpoint convention harmless (ties allowed). Thus ell(v') is the actual cyclic distance by Section 2.

If l_i=(d_i−v_i)/n, then K=−Σ l_i, so
Σ_i |d_i−v'_i|/n ≤ Σ_i|l_i|+|K|≤2Σ_i |l_i|.
Changing individual displacement by integer multiples of n changes C_{ij} by the difference of those integers, hence
|ell(d)−L_n|≤(n−1)Σ_i |d_i−v'_i|/n≤2(n−1)Σ_i |l_i|.
Also |l_i|≤2|d_i|/n·1{|d_i|≥n/2}, directly from nearest representative choice (including ties).

In the stirring process each actual unwrapped displacement d_i(s) is a total-rate-two continuous-time symmetric simple random walk on Z started at zero: conditional on the entire past, the two incident edge clocks give exactly unit rates for ±1 moves. In particular E d_i(s)^2=2s and E sup_{u≤s}|d_i(u)|²≤8s by Doob. It follows that
E|ell(d(s))−L_n(s)|≤4(n−1) E[|d_1(s)|1{|d_1(s)|≥n/2}]≤16s.
Thus the affine-lift inversion count can replace the true cyclic distance in L¹ error o(n√s) whenever s=o(n²) and s bounded away from zero, including fixed s>0. No maximum displacement event is required, which matters for arbitrary mesoscopic sequences approaching n² slowly.

## 4. Reduction to local pair crossings at fixed and mesoscopic times

Unwrap label indices periodically so d_{i+n}=d_i. The absolute affine inversion count can equivalently be written
ell(d)= (1/2) Σ_{i=0}^{n−1} Σ_{h=1}^{n−1} |floor((h+d_{i+h}−d_i)/n)|.
Indeed the reverse oriented pair has difference n−h+d_i−d_{i+h} and its floor is the negative of the forward floor (noninteger arguments). Therefore it is the sum over 1≤h<n/2 with full weight, and h=n/2 half weight if n even. For h≤n/2 and Δ=d_{i+h}−d_i, the floor absolute value agrees with 1{h+Δ<0} whenever |Δ|<n/2. Otherwise the absolute error is bounded by C(1+|Δ|/n). Since EΔ²≤8s by Cauchy–Schwarz, the expected error per summand is O(s/n²), hence total expected error O(s). The half-weight central term can be dropped at expected cost O(s/n) by its indicator tail plus the same floor error. Combining with Section 3, for fixed s or s=o(n²) tending to infinity,
L_n(s)=Σ_i Σ_{1≤h<n/2} I_{i,h}(s)+O_{L¹}(s),
I_{i,h}=1{h+d_{i+h}(s)−d_i(s)<0}.
Here O_{L¹}(s) means an error whose expected absolute value is ≤Cs.

Let a_s=max(1,√s). Since I=1 implies |d_i| or |d_{i+h}|≥h/2, the expected sum over h>K a_s is at most C n s/(K a_s) by the second-moment tail and Σ_{h>H}h^{-2}≤1/(H−1) for H large. Divided by n a_s this is ≤C/K. This controls truncation uniformly in fixed/intermediate regimes. For h≤K a_s, approximate I_{i,h} by computing the two labels using only the edge Poisson clocks in the cyclic interval centered at i of radius (K+L+2)a_s, suppressing all outward jumps there. (Round outward to integer radii.) If neither genuine label leaves its start's distance L a_s by time s, neither encounters a suppressed edge, so the trajectories coincide with the original under the natural shared-clock coupling. The probability of discrepancy per term is ≤16s/(L² a_s²)≤16/L² by Doob, uniformly i,h. The normalized expected sum of errors is at most C K/L².

The truncated local sum at center i is bounded by K a_s and depends only on that interval's edge clocks. Distinct disjoint intervals yield independent truncated sums: their starting particle labels are distinct deterministic locations and only the two tagged trajectories are followed in the interchange graphical construction; no global configuration is queried. The variance of the sum of truncated local variables over all i is thus at most
C n (K+L+2)a_s (K a_s)^2,
because each local interval intersects O((K+L+2)a_s) others. When a_s/n→0 this variance divided by n² a_s² tends to zero for fixed K,L. Round-off costs do not affect the bound. Fix K,L, let n→∞, then L→∞ and K→∞; the expectation error bounds prove normalized L¹ concentration around the mean for the original pair sum, also yielding convergence in probability. This elementary local-window method works on the circle without any seam loss, and does not assert independence of original unstopped labels.

## 5. Microscopic expectation and exact corrected curve

With s fixed, for each fixed positive h the two tagged paths on the circle converge to their infinite-line counterparts by the same fixed-window shared-clock coupling: first take the window radius large enough to make exit probability arbitrarily small, then take n larger than twice its diameter. Translation invariance gives
n^{-1}Σ_i Σ_h E I_{i,h}(s)→Σ_{h≥1}P(Y_s^0>Y_s^h)=f(s),
by the uniform tail summation above. Section 4 proves the asserted L¹ and probability limit.

For infinite-line stirring the signed difference of the two distinct tag locations is a continuous-time Markov chain on Z\{0}. At |z|≥2 its two neighbor jumps each have rate2; at +1 it jumps to +2 with rate2, and to −1 with rate1 (the interchange); the negative side is symmetric. Starting from gap h=d≥1 the first possible change of order must pass through +1; until then the difference behaves like a total-rate-four simple symmetric random walk, and the hitting time of +1 is distributed as T_{d−1} from zero by symmetry. At this time the subsequent sign-change probability over the remaining u is p(u)=P_1(Z_u<0). The strong Markov property including d=1 (zero hitting time) proves the displayed corrected convolution. The source defines T_x as the first hit of x from zero, x≥0, and p as the adjacent-pair reversal probability. The March 2007 author draft Eq5/13 sums x≥1 and locally uses T_{j−i}; this misses p(s). The actual published theorem Eq5 p.379 correctly sums x≥0, and its proof p.387 immediately following Eq14 correctly uses T_{j−i−1}; only the Eq14 displayed restatement retains x≥1. See published journal PDF pp.379,387 (#page=6 and #page=14). In fact p(s)>0 for s>0 by the event of one interchange and no further gap jump, and p(s)=s+O(s²) from the finite-rate gap generator. This is an exact version distinction and a minor remaining proof-display typo, not a correction to the published Theorem 2 or an accepted erratum. For the linear chain the same fixed-window proof away from the two endpoints (only O(window length) centers are lost), together with the lift-free line inversion formula and tail bound from reflecting tag walks, yields this same f(s); alternatively the prior Bousquet-Mélou exact mean agrees as shown next.

The signed difference generator is symmetric with respect to counting measure. For a starting gap d>0, the derivative of its probability to be negative is P_d(Z_s=1)−P_d(Z_s=−1): apply the bounded generator to the negative-half indicator, whose generator is +1 at +1, −1 at −1, and zero elsewhere. The sum of each of these two nonnegative probabilities over d≥1 is ≤1 by symmetry of the semigroup; hence Fubini in their integrated derivatives is justified. Summing gives
f(s)=∫_0^s [P_1(Z_u>0)−P_{−1}(Z_u>0)]du=∫_0^s [1−2p(u)]du.
The expected sign function for start z≥1 solves the bounded positive-half evolution with initial value1, interior generator 2 discrete Laplacian and boundary z=1 derivative 2u(2)−4u(1), by antisymmetry under z→−z. This is exactly the killed total-rate-four simple random walk on {1,2,...}, absorbing at zero. Uniqueness of bounded solutions follows by bounded generator and its exponential series (or Markov semigroup) on bounded functions. Thus 1−2p(u)=P_1(T_zero>u). The killed-walk reflection formula (continuous time via conditioning on jump count or reflected paths) gives its survival as Σ_{j≥1}[p_u(j−1)−p_u(j+1)]=p_u(0)+p_u(1), where p_u(k)=e^{-4u}I_{|k|}(4u) is the unrestricted total-rate-four jump kernel. This proves the Bessel integral.

To make the exact prior equivalence explicit, use its elementary Fourier representation
p_u(0)+p_u(1)=π^{-1}∫_0^π e^{-4u(1−cosθ)}(1+cosθ)dθ.
Expand the exponential and integrate in u. Each coefficient uses
π^{-1}∫_0^π (1−cosθ)^j(1+cosθ)dθ
= (2j)!/[2^j j!(j+1)!]
by θ/2 substitution and the beta integral. This yields the absolutely convergent series in Section 1, precisely s times Bousquet-Mélou arXiv:0909.0103 Prop11's f(s) for the line discrete-time expected inversion count per step when number of steps is proportional to number of edges. Its Poissonized expectation has the same limit, e.g. by the 1-Lipschitz change per adjacent swap and E|Pois(ns)−floor(ns)|=O(√n). It begins s−s²+O(s³), versus the older-draft/misindexed proof-display missing-adjacency formula f(s)−p(s)=O(s²). Large u, the Fourier integral near zero gives p_u(0)+p_u(1)∼1/√(2πu) by Gaussian scaling, and f(s)∼√(2s/π) by integration. Hence the line mean mechanism and series are appropriately prior.

## 6. Tagged martingale diffusive independence

For any two tagged labels, let their actual lifted displacements be d_i,d_j, and let K_u be their position difference modulo n in {1,...,n−1}. At interior states 2,...,n−2, K jumps ±1 at rates2 each; at 1 it jumps to 2 at rate2 and to n−1 at rate1 (their mutual swap); at n−1 the symmetric rule holds. The predictable quadratic variation of each lifted displacement is exactly 2u, and their cross variation is −∫_0^u 1{K_v∈{1,n−1}}dv, because only a mutual interchange is a simultaneous jump, with product −1 and intensity one.

For diffusive time n²T, consider h(k)=k(n−k). The gap generator satisfies
Lh=−4+2(n−1)1_{k∈{1,n−1}},
by direct difference at the interior and endpoint rates (for all sufficiently large n). Since 0≤h≤n²/4, Dynkin gives
E∫_0^{n²T}1_adj dv≤(n²/4+4n²T)/(2(n−1))=O_T(n)
uniformly in the initial two positions. For any fixed number of distinct tags this controls every off-diagonal bracket, uniformly over all initial positions. Scaling displacements by n and time by n², the off-diagonal brackets vanish in L¹ uniformly over [0,T] and diagonals remain 2t. All jumps are bounded by a fixed dimension-dependent constant/n. The multidimensional martingale FCLT then gives independent variance-2 Brownian coordinates, started in displacement at zero, uniformly in the sense that the result holds along every sequence of distinct starting positions. This provides a direct circle adaptation of classical stirring invariance principles (e.g. Durrett–Neuhauser, cited in the source).

For mesoscopic s→∞, s/n²→0 and initial gap h=O(√s), use r(k)=min(k,n−k) and stop at τ=first time r(k)≥floor(n/4). Before τ and for n large, Lr=2·1_adj (at k=1, simultaneous interchange to n−1 leaves r=1, and outward step rate2 increases it by1; all other states of distance <n/4 have zero drift). Therefore
2 E∫_0^{s∧τ}1_adj dv=E r(K_{s∧τ})−r(K_0)≤ E|d_j(s∧τ)−d_i(s∧τ)|≤C√s.
The inequality uses the circular-distance Lipschitz bound in the unwrapped difference and stopped martingale L² bounds. Also τ≤s requires max_{v≤s}|d_j(v)−d_i(v)|≥floor(n/4)−h, of order n for h=O(√s), so has probability O(s/n²) by Doob. The remaining adjacency time has expectation ≤s P(τ≤s)=o(s). Thus total adjacent time divided by s tends to zero in L¹, uniformly for h≤K√s, fixed K. The same pair martingale FCLT scaled by √s and time s yields independent normal endpoints of variance2. In particular along h/√s→z∈[0,K],
P(I_{i,h}(s)=1)→P(N(0,4)<−z),
including z=0 by continuity. Compactness of the bounded scaled gaps implies uniform convergence of the difference between these probabilities and the limiting continuous function on that mesh (otherwise take a discrepant subsequence with convergent scaled h/√s). Consequently the expectation in Section 4 divided by n√s tends to ∫_0^∞P(N(0,4)<−z)dz=√(2/π), by the finite Riemann sum and the previous tail truncation. Section 4's L¹ concentration proves (ii).

## 7. Diffusive-time displacement permuton and optimal wrap cut

At time n²t, put x_i=i/n∈[0,1), and V_i=d_i(n²t)/n mod1, represented on the unit circle. Define empirical probability μ_n=n^{-1}Σ_i δ_{(x_i,V_i)} on the unit torus squared. For any fixed continuous test φ, one tagged martingale invariance principle and a Riemann sum give E μ_n φ→∫_0^1∫_0^1φ(x,v)q_t(v)dv dx, where
q_t(v)=Σ_{l∈Z}(4πt)^{-1/2} exp[−(v+l)²/(4t)]
=1+2Σ_{k≥1}e^{-4π²k²t}cos(2πkv)
is the wrapped N(0,2t) density. The two-tag invariance principle uniformly across distinct starting labels gives Var(μ_n φ)→0: off-diagonal pair expectations asymptotically factor, uniformly by compactness and the uniform sequence property, and diagonal terms are O(1/n). A countable convergence-determining family on the compact torus then implies weak convergence in probability of μ_n to dx q_t(v)dv. In particular signed representatives u_i∈[−1/2,1/2) have empirical joint law (x_i,u_i) converging weakly in probability to dx q_t(u)du, because the wrap cut and x seam have zero limiting measure.

The actual optimal displacement lift d_i^* has zero sum and spread≤n by Jerrum, so w_i=d_i^*/n all lie in [γ_n,γ_n+1] with γ_n=min_i w_i∈[−1,0]. Each w_i mod1 equals V_i. We claim γ_n→−1/2 in probability. To prove it directly, from any subsequence take a further subsequence on which the empirical torus displacement measure converges almost surely (in a compatible weak metric). On each such sample path, any accumulation point γ of γ_n has the property that the empirical real lifts w_i converge along that further subsubsequence to q_t(v mod1)dv on [γ,γ+1]. To justify this, for γ_n→γ, outside an arbitrarily small neighborhood on the circle of the common endpoint γ mod1, the γ_n-cut lift equals the γ-cut lift eventually; inside that neighborhood its proportion is asymptotically bounded by the continuous-density measure of a slightly larger neighborhood, tending to zero. Representatives at ties differ only there; all lifts are bounded in [−1,1]. Thus the convergence and mean limit follow by bounded continuous test functions. Since every empirical real lift mean is zero,
m_t(γ)=∫_γ^{γ+1} v q_t(v)dv=0.
The derivative m_t'(γ)=q_t(γ)>0 by periodicity, and m_t(−1/2)=0 by symmetry. Hence γ=−1/2 is the only accumulation point. This implies the claimed convergence in probability. It also proves that the fraction of labels whose optimal lift w_i differs from the canonical signed representative u_i tends to zero in probability, since when γ_n is close to −1/2 only displacements near its endpoint can be changed. The argument holds for any choice of shortest lift, and does not assume the unbalanced coordinatewise shortest representatives are exactly feasible.

In the crossing sum of Section 2, each pair term is at most one for either the optimized or the canonical displacement family (both have spread≤1 in normalized units, even if the canonical sum is not zero). Changing o_P(n) entries therefore changes the pair sum by o_P(n²). Consequently
L_n(n²t)/n² − n^{-2} Σ_{i<j} |floor(x_j−x_i+u_j−u_i)| →0
in probability. The empirical joint convergence and product convergence yield the limit
∫_{0≤x<y≤1} dxdy E |floor(y−x+U'_t−U_t)|.
There is no discontinuity obstruction: in the limiting absolutely continuous product measure the seam, x=y, and integral-valued floor arguments all have zero measure; the cost function is bounded by 1 on these intervals except immaterial boundary points. The expression is an ordinary symmetric empirical double integral with indicator x<y, and diagonal terms vanish. The convergence follows by the bounded almost-everywhere-continuous test criterion, or by continuous approximation outside neighborhoods of the discontinuities.

## 8. Evaluate the exact torus curve

Let U,U' be independent signed wrapped Gaussian representatives. Their difference lies in [−1,1]; for gap v∈(0,1), the floor magnitude of v+U'−U equals 1 precisely when U−U'>v or U'−U>1−v, ignoring null equalities. Since the difference law is symmetric,
F(t)=∫_0^1(1−v)[P(U−U'>v)+P(U−U'>1−v)]dv
=∫_0^1 P(U−U'>v)dv=E[(U−U')_+]=(1/2)E|U−U'|.
The first equality integrates over x<y having gap v, which has unnormalized density 1−v. This normalization is essential.

If H_t(x)=P(U_t≤x), x∈[−1/2,1/2], the standard iid absolute-difference identity gives F(t)=∫ H_t(x)(1−H_t(x))dx by Fubini. Integrating the heat kernel Fourier series,
H_t(x)=x+1/2+π^{-1}Σ_{k≥1}e^{-4π²k²t} sin(2πkx)/k.
The linear cross term integrates using ∫_{−1/2}^{1/2}x sin(2πkx)dx=−(−1)^k/(2πk). Orthogonality of the sine functions contributes the squared correction −(2π²)^{-1}Σ e^{-8π²k²t}/k². Since ∫ (x+1/2)(1/2−x)dx=1/6, this gives the exact Fourier formula. Absolute convergence and uniform convergence of all differentiated series on compact t>0 justify analyticity there.

For monotonicity, q_t solves ∂_t q=q'', with q' vanishing at ±1/2 by symmetry and periodicity. Thus ∂_t H=q'. Integrating by parts,
F'(t)=∫(1−2H)q' dx=2∫ q² dx−2q(1/2)>0.
Indeed ∫ q²>1 by strict Cauchy–Schwarz for the nonconstant positive density on an interval of length1; q(1/2)<1 since its alternating Fourier correction 2Σ_{k≥1}(−1)^k e^{-4π²k²t} is strictly negative by grouping consecutive terms. Large-t expansion follows directly from the Fourier series. For t↓0, coupling U to a real N(0,2t) variable shows E|U−Z|≤2E[|Z|1{|Z|≥1/2}] (a nearest displacement wrap changes by integer, bounded by 2|Z| on this event), which is exponentially small relative to √t. Hence F(t)∼(1/2)E|Z−Z'|=√(2t/π). The limit at infinity is 1/6, the value for two independent uniform representatives. L¹ convergence in (iii) follows from probability convergence and boundedness by the deterministic n²/4 diameter (or by n(n−1)/2 without the prior sharp bound).

The source Eq9, (4π)^{-1} times the expected covered arc length of a unit-speed Brownian motion at time4t on the radius-one circle, tends to 1/2 as t→∞: Brownian lift range eventually exceeds the circumference and covers the circle almost surely, and the arc length is bounded by 2π. Thus it differs from the actual limit for all sufficiently large finite t. The diameter theorem published in 2016 already provides this literal negative comparison; our result supplies the exact missing curve rather than treating that prior elementary obstruction as new.

## 9. Longer times and general initial permutations

For any s_n/n²→∞, fix T>0 and for n large condition on the configuration at s_n−n²T. Regardless of this configuration, from that time until s_n the one and two-tag actual displacement increments have the same uniform invariance principle of Section 6, since it depends only on initial tag positions and all estimates were uniform. For each bounded continuous test of the initial label coordinate and final position, the conditional expectation is uniformly approximated by averaging the time-T circle heat kernels started from those intermediate positions, and the conditional variance tends to zero uniformly over configurations by the two-tag statement. As T→∞, every circle heat kernel tends uniformly to the uniform distribution (its Fourier series); thus the empirical measure of (label coordinate, final position) tends in probability to uniform product on the torus. More formally bound its distance for each fixed test by the uniform kernel error at T plus errors tending to zero with n at this fixed T, then send T→∞. No independence of the intermediate initial positions is needed. The transformation to (label coordinate, signed displacement modulo1) preserves the uniform product limit. Section 7's balanced-cut proof then works with q≡1 (strictly positive symmetric density), giving the limit in Section 8 with two independent U[-1/2,1/2] variables, namely 1/6. Boundedness gives L¹. This proves (iv) even from arbitrary initial permutation without assuming full mixing; only finite-tag distributional mixing is used.

## 10. Source and prior scope

All results use genuinely cyclic adjacent swaps of fixed labeled positions, each edge equally likely at a total-rate-one jump, not the quotient of permutations by rotations and not unrestricted random transpositions. The published Theorem 2 uses the correct microscopic curve; older-draft and published proof-display indexing typos are distinguished above. Its line limit and large-s coefficient have prior exact treatments credited. The published source's Theorems 2 and 4 circular extensions are proved. The deterministic diameter-based disproof of the literal Brownian range is prior-available, while the actual affine/torus limit curve and complete cyclic scaling law are distinct. We make no claim for the source's unrelated random regular graph or riffle shuffle questions. No external acceptance, formal verification, or priority settlement asserted.
