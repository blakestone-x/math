# Exact marked empirical cluster sets for continued-fraction digits: one extreme direction and the sharp sparse-mark criterion

Blake Stone · January 1, 2027

## Abstract

The alternating-sum question posed by Dajani and Kraaikamp in 2000 was solved by Aaronson and Nakada in 2003, who proved almost-sure zero and infinite ratio limits for all distinct residue classes of continued-fraction partial quotients. We derive a strictly broader joint limit theorem, allowing arbitrary deterministic marks in any fixed compact metric space, including exceptional classes of zero ordinary density. The empirical measure of marked continued-fraction digits, normalized by n log n, has exactly the weak finite-measure cluster set consisting of the ordinary mark distribution divided by log 2, plus an arbitrary nonnegative point mass in a logarithmically recurrent mark direction. The recurrence criterion is the divergence of the reciprocal n log n sum over positions in every neighborhood of the direction. The empirical measure normalized by the sum of the digits has precisely the corresponding line segments joining the ordinary distribution to each recurrent point mass. No other limits occur. We extend this to predictable marks with a convergent conditional-tail-intensity baseline, and identify all weighted limits of the backward convergent ratio: uniform baseline plus a single atom at an arbitrary ratio. This classification uses the classical once-trimmed strong law and the uniqueness of an exceptional digit, together with deterministic test-function truncation, conditional Borel–Cantelli, and a downcrossing argument.

## 1. Setting and theorem

For irrational x∈(0,1), write x=[0;a₁(x),a₂(x),…]. Fix a nonempty compact metric space K and a deterministic sequence z₁,z₂,… in K with weakly convergent empirical measures

(A)   (1/n) Σ_{j≤n} δ_{z_j} → ν.

Define the finite positive measures and probability measures

(1)   μ_n(x)=(1/(n log n))Σ_{j≤n}a_j(x)δ_{z_j},   P_n(x)=μ_n(x)/μ_n(x)(K),   n≥2.

Their cluster sets consist of limits along sequences n→∞ in the usual weak topologies. Put c=1/log 2. The deterministic compact set of recurrent mark directions is

(2)   R={z∈K : for every open neighborhood U of z, Σ_{j≥2:z_j∈U} 1/(j log j)=∞}.

This is closed because the complementary points have some open neighborhood of finite sum. It is nonempty by compactness: otherwise finitely many finite-sum neighborhoods would cover K, contradicting divergence of Σ1/(j log j).

**Theorem 1.** For Lebesgue-almost every x, the complete sets of weak subsequential limits of (1) are respectively

(3)   {cν+tδ_z : z∈R, 0≤t<∞},

(4)   {(1−θ)ν+θδ_z : z∈R, 0≤θ≤1}.

In particular even marks of zero ordinary limiting density can contribute an entire nontrivial ray or segment. The criterion (2), not ordinary empirical support, exactly distinguishes these marks. Statements are for each fixed deterministic marking; no common null set is claimed for uncountably many possible markings chosen after observing x.

**Corollary 2 (arbitrary deterministic classes).** Let ℕ=I₁∪…∪I_d be any fixed partition into d≥1 classes with asymptotic densities p_i, including zero values. Write
S_i(n)=Σ_{j≤n:j∈I_i}a_j, and J={i:Σ_{j≥2:j∈I_i}1/(j log j)=∞}.
The complete finite cluster set of (S_i(n)/(n log n))_{i≤d} is
{c p + t e_i : i∈J, t≥0}.
In the extended space [0,∞]^d it additionally contains exactly the points with a single coordinate i∈J equal to infinity and other coordinates c p_j. The normalized share vector (S_i(n)/Σ_{j≤n}a_j) has cluster set
{(1−θ)p+θe_i:i∈J, 0≤θ≤1}.
Here p_i>0 implies i∈J by partial summation. For zero density no automatic conclusion is possible: for instance I consisting of indices roughly j log log j has divergent reciprocal n log n sum, while square indices have convergent sum. More precisely, take I={⌊j log log(j+e^e)⌋:j≥1}, which is strictly increasing, of density zero, and its reciprocal index-log sum is comparable to Σ 1/(j log j log log j), divergent.

For the even and odd classes p=(1/2,1/2), the ratio of their partial sums at even times has complete limit set [0,∞] (extended real topology). The endpoints were proved earlier, exactly including this example, by Aaronson–Nakada [AN], Lemma 3.1 and §3.1. Our statement is the vector/measure classification, not a first answer to Dajani–Kraaikamp [DK].

## 2. Three classical facts and a weighted trimmed law

We work first under the Gauss invariant measure dG(x)=dx/((1+x)log 2), which is equivalent to Lebesgue measure. Its digit process is stationary. We use three classical facts, stated here precisely.

1. The tail law is G(a_j≥m)=log(1+1/m)/log 2 for each integer m≥1.
2. The continued-fraction digit process is exponentially ψ-mixing: for two events depending on digit i and digit j, i<j, the absolute discrepancy from product probability is at most Cρ^{j−i−1} times the product of their probabilities, for absolute C and 0<ρ<1. This is the classical continued-fraction mixing property quoted and used by [AN], §3.1, referencing Doeblin (1940). Integration extends the inequality to nonnegative functions of individual digits. The single lag j=i+1 is included with a bounded constant.
3. Diamond and Vaaler [DV] established the almost-sure once-trimmed law
(5)   (Σ_{j≤n}a_j−M_n)/(n log n) → c,  M_n=max_{j≤n}a_j.
This is stated in [AN], §3.1, and is used here as an input, not claimed as new.

The tail law follows directly from G([0,1/m]). For completeness we later prove the conditional probability bounds for extreme digits directly from cylinder lengths, instead of requiring another large-deviation theorem.

**Lemma 3 (deterministic marks survive trimming).** If b(n) is any positive integer maximizing a_j over j≤n (choose the earliest in case of ties), then almost surely

(6)   T_n=μ_n−(M_n/(n log n))δ_{z_{b(n)}} → cν weakly.

*Proof.* Choose B_n=⌊n/(log n)^2⌋ for all sufficiently large n, so B_n is nondecreasing and tends to infinity. Replace finitely many early values by any positive nondecreasing extension. Let g_n(a)=min(a,B_n). For a nonnegative continuous test function f on K, normalized to 0≤f≤1, put Z_n(f)=Σ_{j≤n}f(z_j)g_n(a_j). The tail identity gives

E_G min(a_j,B_n) = Σ_{m≤B_n} G(a_j≥m)
 = c log(B_n+1) = c log n(1+o(1)),
E_G min(a_j,B_n)^2 ≤ Σ_{m≤B_n}(2m−1) C/m ≤ C' B_n.

The constant-log expression in the first line uses telescoping logarithms. Mixing integrated against the layer-cake functions gives
|Cov_G(g_n(a_i),g_n(a_j))| ≤ Cρ^{j−i−1}(E_G g_n(a_1))².
Therefore Var_G Z_n(f) ≤ C'' n(B_n+(log n)^2). In particular,
Var_G(Z_n(f)/(n log n)) \(\ll\) (log n)^{−4}+n^{−1}.

Assumption (A) yields E_G Z_n(f)/(n log n)→c∫f dν. Along each geometric mesh n_k=⌊(1+ε)^k⌋ for fixed positive ε, the variance bound is summable. Chebyshev and Borel–Cantelli then imply convergence along this mesh. Since Z_n(f) is nondecreasing in n, interpolation between n_k and n_{k+1}, whose n log n ratio tends to 1+ε, bounds the liminf/limsup for all n respectively by c∫f dν/(1+ε) and (1+ε)c∫f dν. Intersect the full-probability events for ε=1/m, all m≥1. This proves the limit for every n for the specified f.

The space C(K) with uniform norm is separable, as K is compact metric. Take a countable dense set in its nonnegative unit ball and include the constant 1. Intersect the preceding probability-one events, then use the bounded total masses implied by the limit for 1 and uniform approximation. This proves weak convergence of the clipped empirical measures
C_n=(1/(n log n))Σ_{j≤n}g_n(a_j)δ_{z_j} → cν.

Remove the clipped digit at b(n) as well: its mass is at most B_n/(n log n)=o(1). The resulting measure C'_n is dominated by T_n, since each other clipped weight is no larger than its original weight. By (5), T_n(K)→c, and C'_n(K)→c, so the positive difference T_n−C'_n has mass tending to zero. This proves (6). ∎

## 3. Rare digits and exact recurrence

For later use, we show elementary bounds under Lebesgue measure P, which suffice because all full-measure conclusions transfer between P and G. Conditional on an initial continued-fraction cylinder a₁,…,a_{j−1}, the coordinate y=Gmap^{j−1}(x), where Gmap is the Gauss map, has density
(1+u)/(1+uy)^2 on (0,1), with u=q_{j−2}/q_{j−1}∈[0,1].
Indeed the inverse branch is x=(p+yp')/(q+yq') with Jacobian (q+yq')^{-2}; normalization gives the asserted density. For j=1 take u=0. This density lies between 1/2 and 2. Hence, uniformly over all past cylinders and integer m≥1,
(7)   1/(2m) ≤ P(a_j≥m | a₁,…,a_{j−1}) ≤ 2/m.

Using the upper bound first at the later index, for i<j,
(8)   P(a_i≥m,a_j≥m)≤4/m².
For dyadic n=2^{k+1}, the probability that at least two of a₁,…,a_n exceed 2^k k^{3/4}, rounded down if needed, is O(k^{-3/2}) by (8) and a pair union bound. Summation and dyadic interpolation prove that almost surely the second-largest digit M_n^{(2)} obeys

(9)   M_n^{(2)}/(n log n) → 0.

For interpolation, for 2^k≤n≤2^{k+1} eventually at most one digit exceeds the above threshold, which is o(2^k log 2^k). Ties pose no problem. This is also a known consequence of classical trimming estimates, and is proved directly here.

For a fixed deterministic subset I⊂ℕ and any constant L>0, (7) gives the following exact Borel–Cantelli criterion:

(10)   a_j≥L j log j infinitely often for j∈I, almost surely
          iff Σ_{j≥2:j∈I}1/(j log j)=∞.

Integers are handled by ceiling the threshold. The convergent case is the first Borel–Cantelli lemma. In the divergent case condition successively on all earlier digits using the lower bound in (7); the probability of no success in I between deterministic indices m and n is ≤∏_{j∈I∩[m,n]}(1−c_L/(j log j))→0 as n→∞. The union over m proves the result. This is the same basic conditional argument as the sub-sum divergence criterion of Ma and Nair [MN], Lemma 3.1; we need both the fixed-threshold and arbitrary deterministic set versions.

One more useful observation is that almost surely
(11)   liminf_n M_n/(n log n)=0.
By a union bound from (7), P(M_n≥ε n log n)≤C/(ε log n). Choose n_k=⌈exp(k^4)⌉ and ε_k=1/k. The probabilities are summable, yielding the assertion by Borel–Cantelli. No independence is needed.

Let α_n=M_n/(n log n) for n≥2. Take a countable base of open sets for K. Intersect the probability-one events in (10) for each base set and each rational positive L, together with (6), (9), (11). All subsequent arguments are deterministic on this single full-measure event.

For every z∈R there are arbitrarily late indices j with z_j arbitrarily close to z and a_j/(j log j) arbitrarily large: choose a nested sequence of base neighborhoods U_k containing z of diameters tending to zero, and use (10) with L=k. The selected times j_k can be taken strictly increasing. For all sufficiently large k these new digits are unique maxima at time j_k by (9). Hence

(12)   there exist j_k↑∞ with α_{j_k}→∞ and z_{b(j_k)}→z.

Conversely, for any subsequence n_k→∞ with α_{n_k}≥ε>0, every limit of its marks z_{b(n_k)} belongs to R. For put j_k=b(n_k)≤n_k. Necessarily j_k→∞ (any fixed finite prefix has finite maximum). Also
a_{j_k}/(j_k log j_k) ≥ a_{j_k}/(n_k log n_k) = α_{n_k} ≥ ε
for j_k≥2. If its mark limit z were outside R, some base neighborhood of z would have finite weighted sum, but this violates the convergent half of (10). This proves the necessary direction without any probabilistic uniformity over arbitrary open sets beyond the chosen countable base.

## 4. Exact occupation cluster classification

The decomposition (6) first shows that any finite weak limit of μ_n equals cν+tδ_z with t≥0. To see this, its total mass converges, and T_n(K)→c, so α_n→t along the subsequence. For t=0 the conclusion is immediate. For t>0 compactness of K lets us pass to a further subsequence on which the exceptional marks converge to z; the preceding argument forces z∈R. The same reasoning works for a subsequence of P_n: by passing to a further subsequence, α_n has an extended limit t∈[0,∞] and the marks converge. If t=0, P_n→ν. If 0<t<∞, its limit is (cν+tδ_z)/(c+t); if t=∞, its limit is δ_z. In both nonzero cases z∈R. This gives the upper inclusions.

Now fix z∈R and finite t>0. Use (12) to get large maxima in the desired mark direction at times j_k. By (11), for each sufficiently large k there is a first n_k>j_k with α_{n_k}≤t. In the interval of integer times from j_k to n_k−1, α>t. The maximizing index cannot switch on this interval or at n_k for all sufficiently large k. Indeed at any first switch time ν, the old maximal value is M_{ν−1}>t(ν−1)log(ν−1) and the new contender is at least as large. Then the second-largest digit at time ν divided by ν log ν is ≥t((ν−1)log(ν−1))/(ν log ν)→t>0, contradicting the uniform eventual bound in (9). Thus z_{b(n_k)}=z_{b(j_k)}→z. Even without using this constancy, monotonicity of M_n implies that
t ≥ α_{n_k} ≥ α_{n_k−1} ((n_k−1)log(n_k−1))/(n_k log n_k) > t(1−o(1)).
Hence α_{n_k}→t. By (6), μ_{n_k}→cν+tδ_z. The limit cν itself is attained by (11), and pure point probability limits are attained by (12). All conclusions hold simultaneously for all z∈R and real t because the probability-one event was fixed before choosing z,t, using only countably many base events. This proves (3) and (4).

For Corollary 2, equip the finite class label set with the discrete topology. Necessarily ν=p and R=J. Formula (6) and compactness of the extended scalar coordinate α show that the only limits with an infinite coordinate are exactly those stated, which are achieved by (12). Positive p_i implies divergence by partial summation: if the counting function A_i(n)∼p_i n, then Σ_{j≤n:j∈I_i} 1/(j log j)=p_i log log n+o(log log n). The sparse examples follow by ordinary series comparison.

For the even/odd ratio at even times, the same construction works: select j_k with giant digit on the desired parity, and move to the next even time if needed. At most one giant digit is present by (9); the old maximum persists and α still tends to infinity. For a finite ray magnitude t>0 use the first even time after j_k with α≤t (the sparse small-max sequence in (11) can be rounded to an even integer by choosing the largest even integer below it; its value is then bounded above by that at the original n times a factor tending to one). Across each two-step downcrossing the old digit remains active, because at the two preceding steps it has value at least t n log n (1−o(1)), and any contender creates two giant digits, contradicting (9). Thus the extended ratio cluster set is the image of the two extended rays under the continuous ratio map (the baseline coordinate in the denominator is positive unless its own ray grows, in which case the ratio tends to zero). As expected this includes [0,∞], and the endpoints are already in [AN].

## 5. Predictable random marking and the past environment of a giant digit

The preceding deterministic theorem has a substantially different adaptive counterpart. Write F_j for the sigma field generated by the first j digits under Lebesgue measure. Let z_j now be any K-valued F_{j−1}-measurable marks; they need not be independent of previous extremes. Put u_j=q_{j−2}/q_{j−1}, with u₁=0, and define the predictable baseline measures

(13)   B_n^*=(1/n)Σ_{j≤n}(1+u_j)δ_{z_j}.

Assume these measures converge weakly to a finite measure ν_* on an event Ξ (possibly of less than full probability). Define R(x) by (2) along the realized mark path. The event Ξ need not be specified in advance; equivalently take the event that B_n^* converges.

**Theorem 4.** For almost every x belonging to Ξ, the limit measure ν_* has total mass c=1/log 2, and the exact cluster sets of μ_n and P_n are
(14)   {ν_*+tδ_z:z∈R(x), 0≤t<∞},
(15)   {(1−θ)(ν_*/c)+θδ_z:z∈R(x), 0≤θ≤1}.
In particular the recurrence criterion remains identical, but the baseline is the predictable conditional-tail-intensity measure (13), not the unweighted empirical distribution. These are almost-sure results for each fixed predictable rule, and on an event where its baseline converges; they do not give a simultaneous statement over all data-dependent rules chosen retrospectively.

### 5.1. Conditional truncation

The conditional density from §3 in fact integrates exactly to
(16)   P(a_j≥m|F_{j−1})=(1+u_j)/(m+u_j),  m≥1.

For B=B_n and a nonnegative fixed f∈C(K) with supremum at most one, put Y_{n,j}= f(z_j) min(a_j,B). Then uniformly over j and histories,
E[Y_{n,j}|F_{j−1}]= f(z_j)(1+u_j)log B + O(1),
E[Y_{n,j}²|F_{j−1}]≤C B.
The first follows because Σ_{m≤B}(m+u)^{-1}=log B+O(1) uniformly for u∈[0,1], and the second follows by summing (2m−1) times the tail bound. The centered summands are martingale differences for each fixed n, so their sum has variance ≤C n B under Lebesgue measure. Thus after division by n log n, the variance is O((log n)^{-4}). Along the countable geometric meshes of Lemma 3, Borel–Cantelli gives vanishing centered discrepancy almost surely. The conditional mean divided by n log n equals ∫f dB_n^*+o(1). On Ξ this tends to ∫f dν_*. Interpolating the raw nondecreasing sums Z_n(f)=ΣY_{n,j} between these meshes, exactly as in Lemma 3, yields the limit for every n on Ξ. The argument uses positivity of f and the monotone common cutoff, not monotonicity of the random conditional expectations. Taking a countable dense collection of f including 1 gives clipped weak convergence on Ξ.

We show ν_*(K)=c independently of the marking. The classical natural extension of the Gauss transformation is
(17)   (x,u)↦({1/x},1/(⌊1/x⌋+u)),   dν_nat= dx du/((1+xu)^2 log 2)
on the unit square, with null exceptional points omitted. It is ergodic, with the stated invariant probability measure; see the original Nakada natural extension, explicitly stated in Haas [H], p.346, and the classical applications therein. The second marginal has density du/((1+u)log 2). By Birkhoff applied to a countable dense family of continuous functions of u and Fubini for this positive density, for almost every fixed irrational x there exists a starting u∈(0,1) for which all the second-coordinate empirical integrals tend to this law. This remains true for starting u=0, because the first coordinates and hence the forward digit sequence are the same. The second-coordinate iterates starting at any two values in [0,1] differ by a quantity tending to zero uniformly: their maps are compositions t↦1/(a+t), represented by determinant-one-in-absolute-value fractional linear matrices, whose denominators grow at least as consecutive Fibonacci numbers. Specifically the image length of [0,1] for n such maps is at most 1/F_{n+1}², by the convergent interval formula for the reversed digit sequence. Uniform continuity and Cesàro averaging transfer the empirical integrals to u=0. Its second coordinates before digit j are exactly u_j. We conclude

(18)   (1/n)Σ_{j≤n}δ_{u_j} → du/((1+u)log 2).

In particular (1/n)Σ(1+u_j)→1/log 2, proving the total-mass assertion. The residual domination using (5) therefore applies exactly as in Lemma 3: after removing a clipped maximal digit, the positive difference of the full once-trimmed measure and the clipped measure has mass tending to zero. The analogue of (6) now has baseline ν_* on Ξ.

### 5.2. Conditional recurrence for an adaptively selected mark set

We give the precise conditional Borel–Cantelli step because ordinary independence, or applying (10) to a realized random index set as if deterministic, would be invalid. For a fixed base open set U⊂K and L>0, put
A_j={z_j∈U, a_j≥L j log j} for j≥2 and p_j=P(A_j|F_{j−1}).
Predictability, (16), and ceiling of the threshold imply that p_j is bounded above and below by constant positive multiples (depending on L) of 1_{z_j∈U}/(j log j).

The conditional Borel–Cantelli lemma for these events says almost surely their number is infinite iff Σp_j=∞. Here is a short proof. Write d_j=1_{A_j}−p_j and C_j=Σ_{2≤k≤j}p_k. The series Σ d_j/(1+C_j) is a martingale with predictable denominator. Its expected quadratic variation is at most
E Σ p_j/(1+C_j)^2 ≤ E ∫_0^∞(1+t)^{-2}dt = 1,
using C_j−C_{j−1}=p_j and monotonicity of the integrand. Hence it converges almost surely by the L² martingale convergence theorem. On C_j→∞, the elementary Kronecker lemma applied pathwise with increasing 1+C_j (nondecreasing, sufficient by summation by parts) gives Σ d_k/(1+C_j)→0. Thus Σ1_{A_j} tends to infinity. On sup C_j≤M, the predictable restriction 1_{C_j≤M} gives E Σ1_{C_j≤M}1_{A_j} = E Σ1_{C_j≤M}p_j ≤M, so the restricted count is finite almost surely; taking integer M→∞ proves the convergent case. This proves the conditional lemma.

Intersect the resulting full-probability events over the countable open base and rational positive L. Along any realized path in this event, all the recurrence and nonrecurrence conclusions of §3 hold exactly as before, now with R(x). The global unique-large-digit and liminf statements (9) and (11) concern only the digits and still apply. Consequently the deterministic decomposition and downcrossing proof of §4 gives (14)–(15) on Ξ. This proves Theorem 4.

### 5.3. Example: the backward convergent ratio

Take K=[0,1] and z_j=u_j. From (18) the baseline ν_* is exactly du/log 2. Every nonempty relative open interval U in [0,1] has positive Gauss marginal mass, so the visit set has positive asymptotic density (interval endpoints have zero mass), and its reciprocal j log j sum diverges by partial summation. Every point of [0,1] is therefore in R(x) almost surely; use a countable interval base to make this simultaneous. Thus
(19)   Σ_{j≤n}a_j δ_{q_{j−2}/q_{j−1}}/(n log n)
has exact finite cluster set {du/log 2 + tδ_y: 0≤y≤1, t≥0}; with normalization by Σa_j its exact probability cluster set is {(1−θ)du+θδ_y:0≤θ≤1, 0≤y≤1}. The baseline is uniform even though the ordinary empirical backward ratio is Gauss-distributed. This explicitly distinguishes heavy digit weighting from an ordinary ergodic average. Formula (18) is classical; (19) is the one-atom cluster classification, rather than a new natural-extension theorem.

## 6. Historical scope and literature

[DK] K. Dajani and C. Kraaikamp, *The mother of all continued fractions*, Colloquium Mathematicae 84/85 (2000), 109–123, p.122 Eq. (10), https://matwbn.icm.edu.pl/ksiazki/cm/cm84/cm84111.pdf. The old parity ratio question is explicitly at the end.

[AN] J. Aaronson and H. Nakada, *Trimmed sums for non-negative, mixing stationary processes*, Stochastic Processes and their Applications 104 (2003), 173–192, author PDF https://www.math.tau.ac.il/~aaro/trimsum4.pdf. Actual §3.1 proves the backward/modified continued-fraction mean liminf 2 and limsup infinity; Lemma 3.1 proves zero and infinite ratios for all distinct arithmetic residue classes. Both results predate our work. Their Theorem 1.1 gives a general trimmed law, and §3.1 explicitly credits [DV] for the Gauss digits. No first-solution claim about [DK] is made.

[DV] H. G. Diamond and J. D. Vaaler, *Estimates for partial sums of continued fraction partial quotients*, Pacific Journal of Mathematics 122 (1986), 73–82, https://msp.org/pjm/1986/122-1/pjm-v122-n1-p06-p.pdf. Corollary 1 gives the once-trimmed strong law (5); [AN] cites it directly.

[MN] L. Ma and R. Nair, *Limit theorems for sub-sums of partial quotients of continued fractions*, Indagationes Mathematicae 28 (2017), 913–927, https://doi.org/10.1016/j.indag.2017.06.006, especially actual Lemma 3.1 for subsequence threshold divergence, and §4–6 for scalar sub-sum asymptotic laws and distributional trimming. The present result is a simultaneous all-finite-cluster classification for arbitrary deterministic compact marking, including sparse marks and normalized shares, not a new scalar Borel–Cantelli theorem or a new once-trimmed law.

[H] A. Haas, *An ergodic sum related to the approximation by continued fractions*, New York Journal of Mathematics 11 (2005), 345–349, https://nyjm.albany.edu/j/2005/11-17p.pdf, p.346 explicitly states the invariant ergodic Gauss natural extension (17), credited there to Nakada. The classical reverse-coordinate contraction and marginal law are not claimed as new.

Scope: broad own GitHub tree (48,140 paths) searched by Dajani, Kraaikamp, partial quotient and continued fraction; only unrelated Franel and polar-metric continuation results. Direct untruncated category-level top trees also checked Number-Theory (277 entries), Probability (1,530), Analysis (367), Dynamical-Systems (23), and no matching marked digit theorem. WRS 14,045 and cached AIRR 5,181 records scanned by author, backward continued fractions, partial quotient and marked/partition/cluster/trimming terms, no matching exact joint limit theorem. Current semantic searches of author/source, continued-fraction vector or marked cluster sets, and trimmed empirical measures found [AN], [MN], other scalar results and unrelated complex Hurwitz Hausdorff-dimensional arithmetic mean results. Additional targeted queries on predictable marks, weighted backward ratios and giant-digit environments found the classical natural extension and scalar statistics only. No exact matching deterministic or predictable compact-mark cluster theorem located. Independent cold review reconstructed the complete proof including the adaptive extension without finding a gap; this is scoped rather than exhaustive priority.

