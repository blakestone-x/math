# Polynomial-specific sharp sparse rational-canonical-form universality
Candidate full proof of Shen Conjecture 1.4, December 27, 2026. Two independent cold reviews and updated priority checks required. No public release, Lean, or external acceptance claim.

## 1. Source, prior, and theorem

Jiahe Shen, *Sharp Threshold for Universality of Rational Canonical Forms over a Finite Field*, current arXiv:2609.01413v2 (19 October 2026), https://arxiv.org/pdf/2609.01413. Section 1.3, Conjecture 1.4, physical p4, Eq. (1.8), asks: for fixed distinct monic irreducibles f_1,...,f_J over F_p, d=min degree(f_j), and independent alpha_n-balanced entries, is the sufficient threshold for the joint primary partitions n d alpha_n−log n→+infty, with the same independent Cohen–Lenstra partition laws as uniform matrices? The source already proved the additive d=1 threshold in Theorem 1.1 and the degree-d obstruction at every fixed additive offset in §3.3. Lee arXiv:2511.13070v2, Theorems 1.3–1.4, obtained the constant-factor finite-field-cokernel threshold c log n/n, c>1; earlier iid symmetric-nonzero sparse rank/cokernel conditional results include Cooper RSA 17 (2000), 197–212. These are prior, not claimed new. Here we prove all d>=2 and all fixed joint primary families, hence complete the precise sufficiency conjecture; the d=1 case is source prior.

Other direct prior: Shen's latest arXiv:2612.14187v1, *Universality thresholds for p-adic roots* (9 December 2026), uses the uniform additive threshold n alpha_n−log n→infty, cites the exact v2 above, and does not state the polynomial-dependent improvement. Jung–Lee–Yu and later p-adic work concern uniform threshold or other symmetries; no extension to p-adic matrices or symmetric-entry dependence asserted here. Targeted current conventional searches by author, exact ID and Conjecture 1.4, polynomial-dependent degree threshold, and indexed aiXiv/WRS/LeftToSolve/Hexagon terms did not find an identical resolution. Exact live repo IDs 2609.01413 and 2511.13070 returned no match before work. Direct specialist registry completeness not established. Novelty remains provisional. Prior ingredients credited: Shen's averaged Fourier damping (Lemma 3.5), Lee/Shen extremal two-point entry laws, classical Edmonds matroid partition/union and base-packing theorem, and Sawin–Wood's moment identification in arXiv:2210.06279, Theorem 1.6 and Lemma 6.3, exactly as used in Shen §3.2. The new mechanism is a Galois-induced information-set packing for the residual graph code and a dense-profile conditional moment argument that retains the module multiplication T in small-support Fourier modes rather than taking all absolute values.

**Theorem.** Fix a prime p, a nonzero finite F_p[t]-module G, and let d>=2 be any fixed lower bound on the degrees of its irreducible annihilator factors. Let T:G→G be multiplication by t. For independently distributed entries A_{ij} in F_p with max_a P(A_{ij}=a) <= 1−alpha_n, assume

 n d alpha_n−log n→+infty.                                  (1)

Then for X_n=Cok_{F_p[t]}(t I_n−A_n),

 E #Sur_{F_p[t]}(X_n,G)→1.                                  (2)

All estimates are uniform over the entry laws subject to the stated balance condition. Zero G is trivial. Consequently for every fixed collection f_1,...,f_J of irreducibles with minimum degree d>=2, the joint primary partitions converge pointwise to independent Cohen–Lenstra measures; d=1 is already Shen Theorem 1.1. In conjunction with his §3.3 obstruction this yields the sharp universal additive threshold in Conjecture 1.4. No claim about growing degrees/targets, actual critical-window distribution, or other random matrix symmetries.

In all bounds p,G,d and any additionally fixed constants (weights, density thresholds) remain fixed as n→∞. We may decrease alpha_n to min(alpha_n,(log n+sqrt(log n))/(dn)), retaining (1). Write eta_n=n d alpha_n−log n→infty, with eta_n<=sqrt(log n), so alpha_n~log n/(dn), alpha_n<1/2 eventually. Decreasing balance only weakens assumptions, and this truncation is valid in every uniform estimate.

A profile g=(g_1,...,g_n)∈G^n gives a solution when
 T g_j=∑_i A_{ij}g_i for all j.                             (3)
The F_p-span of such a profile is T-invariant, so the solution is a surjection if and only if the profile spans G over F_p. Thus (2) equals the sum of the probabilities in (3) over spanning profiles, as in Shen Eq. (3.4).

## 2. Algebraic residual code: Galois base packing

We need a counting theorem for profiles g and deterministic residuals, on the actual finite field. First consider a single irreducible f of degree e>=2, K=F_{p^e}, a root lambda∈K, and arbitrary deterministic D∈Mat_n(F_p), acting on column profiles x∈K^n. Define scalar graph code

 C_lambda = { (x,r,r,...,r)∈K^{en}: r=(D−lambda I)x },       (4)

with e−1 copies of the residual r. It has dimension n over K. An information set is a set of n coordinate positions on which restriction of this code is bijective onto K^n.

**Lemma 1.** The en coordinates of (4) can be partitioned into e disjoint information sets.

Proof. For arbitrary coordinate subsets S,R⊆[n], let U be the K-subspace of elements x supported on S with r supported on R. We show

 e dim_K U <= |S|+(e−1)|R|.                                (5)

Let lambda_a, a=1,...,e, be the distinct Frobenius conjugates of lambda. Because D has F_p entries, conjugating U gives subspaces U_a of the same dimension supported on S, with r_a=(D−lambda_a)x_a supported on R for x_a∈U_a. The following K-linear map is injective:

 (x_a)_a ↦ (∑_a x_a, (∑_a lambda_a^k r_a)_{k=0}^{e−2})
 ∈ K^S ⊕ (K^R)^{e−1}.                                    (6)

Indeed if all components vanish, use D x_a=lambda_a x_a+r_a. Starting from ∑x_a=0 and applying D successively to the identities ∑lambda_a^k x_a=0, using the vanishing residual power sum for k=0,...,e−2, gives ∑ lambda_a^k x_a=0 for all k=0,...,e−1. The Vandermonde matrix of the distinct conjugates is invertible, so every x_a=0. This proves (5).

Apply the classical matroid base-packing criterion to the vector matroid of the en coordinate functionals of (4) on K^n (repeated residual coordinates are distinct positions, possibly parallel or zero functionals). A rank-n matroid on E has e disjoint bases iff for every I⊆E, |E\I|>=e(n−rank I); equivalently from Edmonds's matroid union rank formula |E\I|+e rank(I). Here a codeword vanishing on I has x supported on those primary coordinate positions outside I, call S, and residual supported on indices for which all e−1 copies lie outside I, call R. The dimension of such codewords is n−rank I. By (5), e(n−rank I)<=|S|+(e−1)|R|<=|E\I|. Thus e disjoint bases exist, and their total size en equals the ground size. Each basis is an information set. This uses the standard matroid theorem; the Galois inequality (5) is the content here. ∎

For a general f-primary finite module G_f, write its multiplication T on the lambda generalized-eigenspace as lambda I+N_lambda over K, with N_lambda a nilpotent Jordan form. More precisely tensor G_f with K, split into the e distinct conjugate generalized eigenspaces, and send x∈G_f to its projection in the lambda eigenspace. This is a bijection of F_p-vector spaces: if projection zero, all its conjugates zero because x is F_p-rational, so x=0; dimensions agree because conjugate spaces have equal K-dimension, say a_f, with dim_Fp G_f=e a_f. The projection is F_p-linear, commutes with T, and is an F_p-linear identification of G_f with K^{a_f} endowed with that lambda-Jordan multiplication. Thus a profile g in G_f^n and its residual Dg−Tg correspond to vector-valued versions of (4), with coordinates in K^{a_f}. Support means a coordinate position is nonzero as a vector, exactly preserved by the identification.

The same e scalar information sets from Lemma 1 each determine the entire vector-valued profile from its selected g and repeated residual coordinates. To prove injectivity, take difference of two profiles with all selected values zero. Arrange Jordan coordinates in an order where each nilpotent contribution depends only on previous coordinates (multiple chains ordered independently). For the first coordinate the selected values of x^1 and (D−lambda)x^1 vanish, so scalar information-set injectivity gives x^1=0. Inductively the nilpotent contributions from earlier coordinates are zero, and scalar injectivity forces the next coordinate zero. This proves determination; we need only injectivity, not enumeration of allowed selected values. The argument applies to every Jordan length, including multiple Jordan blocks, with no additional semisimplicity assumption.

## 3. Counting sparse profiles with sparse deterministic residual

Let G have primary decomposition ⊕_{a=1}^J G_{f_a}, with e_a=deg f_a>=d>=2 and D_* = max e_a. Let M=|G|. For arbitrary deterministic D∈Mat_n(F_p), and g∈G^n, set r=Dg−Tg (T coordinatewise), s=|supp g| and v=|supp r|. Let N_{s,v} be number of such profiles with these support sizes. We claim, for s>=1, 0<=v<=n,

 N_{s,v} <= exp(C(s+v)) (C n/(s+v))^{s/d + (1−1/D_*)v},     (7)

where C depends only on G,d, can be enlarged as needed. We deliberately use actual vector support (union across components), not sum of primary support sizes.

Proof: decode primary components in fixed order. After decoding components 1,...,a−1, their support unions S_old,R_old are known exactly. For component a, let s_a be the number of NEW support indices outside S_old, and v_a the number of NEW residual support indices outside R_old. Their sums over a are s,v. In its e_a-copy coordinate space (primary values once, residual e_a−1 times), the known pool is all positions corresponding to S_old and R_old and has size <=s+(e_a−1)v. The number of nonzero coordinate positions outside the pool is s_a+(e_a−1)v_a. Among the e_a disjoint information sets at least one has at most

 k_a=floor((s_a+(e_a−1)v_a)/e_a)

nonzero positions outside pool. For a fixed such set, enumerating all vector values at positions inside the known pool costs <=M^{s+(e_a−1)v}; this permits every possible value, including zero, with no dependence on unknown new support. Enumerating up to k_a nonzero positions outside pool and their values costs at most ∑_{l=0}^{k_a} binom(n,l) M^l <= (C n/k_a)^{k_a} when k_a>=1, and 1 when k_a=0. This elementary binomial bound holds uniformly for 1<=k_a<=n, increasing C to cover the full range; it follows from binom(n,l) <=(en/l)^l, monotonicity of the resulting envelope in l, and absorbing k_a+1 in C^{k_a}. Multiply by e_a choices of information set. Selected coordinate values determine the entire component, so after decoding it the new support pools are known for the next component. All enumeration is an upper bound, including incompatible patterns if necessary. Therefore for fixed increments the number is at most exp(C(s+v)) times ∏_a(C n/k_a)^{k_a}. There are at most (s+1)^J(v+1)^J choices of increments, absorbed into exp(C(s+v)) for s>=1. Writing k=∑k_a and using ∏ k_a^{-k_a} <=(J/k)^k (entropy inequality with zero terms omitted) bounds the product by (C n/k)^k, with k=0 interpreted as 1. Also

 k<=∑ (s_a/e_a+(1−1/e_a)v_a)
 <= u:=s/d+(1−1/D_*)v.

The function x log(C n/x) increases for x<=2n on enlarging C, so exponent ≤u log(C n/u). Since u>=c(s+v) for c=min(1/d,1−1/D_*)>0, absorb constants to get (7). This sequential counting is important: treating each primary support independently and summing its size would not give the sharp coefficient. ∎

## 4. Uniform sparse-solution lemma at the polynomial threshold

Let w>=1 be any fixed weight. For every module G under the hypotheses, and sufficiently small fixed epsilon>0 depending only on G,d,w, uniformly in alpha-balanced entry laws,

 ∑_{1<=|supp g|<=epsilon n} w^{|supp g|} P(g solves (3))=o(1).  (8)

Moreover the portion n/(log n)^2< |supp g| <=epsilon n is bounded by exp(−c n/log n) for a fixed c>0 and all large n. The same lemma holds with T^* on the F_p-dual of G and transposed A, since the irreducible factors/degrees of the dual linear operator are identical.

Proof for small support. For any fixed subset of profiles and nonnegative weights, the sum of their solution probabilities is separately linear in each entry law. Over the compact polytope {mu: max mu(a)<=1−alpha}, its maximum is attained at an extreme point for each coordinate in turn. When 0<alpha<1/2, the extreme laws are (1−alpha)δ_a+alpha δ_b, a≠b: if two coordinates strictly between the bounding faces one can perturb mass between them, hence at most one interior coordinate, and precisely one coordinate at 1−alpha with the remaining mass alpha. (At alpha=1/2 both may be saturated.) Thus it suffices to prove uniform bounds for independent sparse perturbations of arbitrary deterministic matrix B, with entry changed by a fixed nonzero increment with probability alpha. Set D=B^T in (7) to match column equations (3). For a given profile with support s, its deterministic residual v is |supp(Dg−Tg)|. In each column the number of changed coefficients among its s nonzero profile coordinates is Bin(s,alpha), and the columns are independent. If that residual is zero, exactly one change cannot cancel because increment times a nonzero vector is nonzero. Thus probability of satisfying column <=(1−alpha)^s+P(Bin(s,alpha)>=2)<=exp(−s alpha+C(s alpha)^2) for s alpha small. The inequality follows from the elementary binomial second factorial moment and log(1+x)<=x; constants uniform. If residual is nonzero, at least one change required, so probability <=s alpha. Multiplying yields

 P(g solves) <= exp[−n alpha s+C n(alpha s)^2] (e^{alpha s}alpha s)^v.

For 1<=s<=n/(log n)^2 this is bounded by

 exp[−s(n alpha−C)](C s log n/n)^v,                          (9)

using n alpha² s<=C and alpha s=O(1/log n). Absorb w^s into constants.

Combine (7) and (9) for fixed s,v, using n alpha=(log n+eta_n)/d and (s+v)>=s. Its logarithm is bounded above by

 −(s/d)(eta_n+log s)+C s
 +v[−(1/D_*)log(n/s)+log log n+C].                           (10)

This follows by replacing log(C n/(s+v)) by log(C n/s), separating s and v coefficients, and combining the log(s/n) term of (9).

If s<=sqrt n, the v bracket in (10) <=−c log n for all n sufficiently large (D_* fixed). Summing v>=0 gives at most a uniformly bounded geometric factor, and summing s>=1 of exp(−s eta_n/d + C s)s^{-s/d} tends to zero as eta_n→∞. If sqrt n<s<=n/(log n)^2 and v<=4s, discard the negative v term of (10); then −(s/d)log s <=−s log n/(2d) dominates O(s log log n), so contribution <=exp(−c s log n). If v>4s in that same range, use instead the trivial count of all support-s profiles <=(C n/s)^s (there is no extra choice of residual since it is determined by g,D). By (9) the log bound is

 s log(n/s)−n alpha s+C s
 +v log(C s log n/n).

Since log(n/s)>=2 log log n, for sufficiently large n the last coefficient <=−(1/3)log(n/s), so v>4s cancels more than the positive first term; the remainder <=−c s log n. There are at most n² size pairs. This proves the entire small-support sum o(1), uniformly.

For moderate support, use the standard averaged Fourier damping bound of Shen Lemma 3.5. We recall its proof to make constants/assumptions explicit. Let h range uniformly over G^* and let g have support s, with each nonzero g_i giving a nonzero F_p-linear form h→h(g_i). If mu_i are alpha-balanced, by separate convexity reduce average ∏|hat mu_i(h(g_i))| to two-point extremes. For these, with nonzero increments u_i, their moduli are c_alpha(u_i h(g_i))=|1−alpha+alpha exp(2πi u_i h(g_i)/p)| <= exp[−2alpha(1−alpha) sin²(π u_i h(g_i)/p)]. Each linear form is surjective onto F_p, so average of its sine squared is 1/2. Sum Y of s such sine squares lies in [0,s] and has mean s/2. The convex exponential lies below its secant on [0,s], giving

 E_h ∏_i |hat mu_i(h(g_i))|
 <= (1+exp[−2alpha(1−alpha)s])/2.                            (11)

Characters use arbitrary additive primitive p-th root. Fourier inversion in each column, regardless of target, gives probability <=this average. Hence support-s sum including weight <=binom(n,s)(M w)^s exp[−n(1−exp(−2alpha(1−alpha)s))/2]. For n/log² n<s<=epsilon n with 2alpha(1−alpha)s<=1, the damping exponent >=c n alpha s>=c' s log n, and log combinatorial factor <=C s log log n. Thus <=exp(−c'' s log n)<=exp(−c'' n/log n). In the remaining range 2alpha(1−alpha)s>1 damping >=c n. Choose epsilon small enough that H(epsilon)+epsilon log(Mw)<c/2, where H is binary entropy; then sum there <=exp(−c'n). Absorb n size factors. This proves the moderate exponential bound and (8). ∎

Uniformity: constants depend on fixed alphabet/module and degree range only. If n' ranges over n−n/log² n <=n'<=n, then d n' alpha_n−log n' >= eta_n−O(1/log n) and alpha_n=Theta(log n'/n'); the same estimates tend to zero uniformly over these n' and corresponding independent subarrays. One may retruncate balance in each square subarray if necessary, with the same additive divergence. This will be used below.

## 5. Dense-profile shifted moment lemma

For fixed 0<delta sufficiently small, say a profile g∈G^n is delta-dense if every nonzero F_p-functional h∈G^* has at least delta n indices i with h(g_i)≠0. Such a profile necessarily spans G. Uniformly over EVERY deterministic shift b=(b_1,...,b_n)∈G^n and independent alpha-balanced arrays as above,

 ∑_{g delta-dense} P(Tg_j−∑_i A_{ij}g_i=b_j, all j)=1+o(1). (12)

No restriction that b be related to T, the modal matrix, or zero. The zero module separately has one profile, so equation (12) is trivial there.

Proof. Write m=dim_Fp G, use uniform Fourier inversion over h∈(G^*)^n:

 p^{-mn} ∑_{g dense}∑_h ψ(∑_j h_j(Tg_j−b_j))
      ∏_{ij} hat mu_{ij}(-h_j(g_i)).                         (13)

The h=0 contribution is p^{-mn} times number of dense g, tending to 1 exponentially fast. Indeed nondensity implies one of finitely many nonzero linear forms has fewer than delta n nonzeros; at most p^{(m−1)n}∑_{s<delta n} binom(n,s)(p^m)^s profiles per form. For sufficiently small delta this is <=p^{mn} exp(−c n).

Fix a small support threshold gamma>0 for h, sufficiently small for sparse lemma (8) on G^* and for the following entropy estimates. For large h support >=gamma n, each nonzero h_j satisfies h_j(g_i)≠0 for at least delta n indices by density. For any alpha-balanced mu and u≠0, |hat mu(u)|<=exp(−c_p alpha), by the two-point extreme bound (or its convexity). Thus product in (13) <=exp(−c_p alpha delta gamma n²); multiplying by p^{mn} after normalization still tends to zero faster than exponentially since alpha n asymptotic positive times log n.

For nonzero h with support <gamma n, replace the sum over dense g by sum over ALL g∈G^n. Error in absolute value is at most p^{-mn} times number of excluded g times number of small h. The former has the codimension-one entropy bound above, and the latter <=∑_{s<gamma n} binom(n,s)(p^m)^s. Choose delta,gamma sufficiently small that the total of the two entropy corrections is <(log p)/2. Then this replacement error is <=exp(−c n), uniformly in shifts and entry laws, since Fourier factors have modulus at most one.

Now perform the all-g sum *exactly*, before taking absolute values. For fixed h, expectation over A and finite Fourier orthogonality give

 p^{-mn} ∑_{g all} ψ(∑_j h_j(Tg_j−b_j))
                       ∏_{ij}hat mu_{ij}(-h_j(g_i))
 = ψ(−∑_j h_j(b_j)) P(T^* h_i=∑_j A_{ij} h_j, all i).

The last event is the dual equation with transposed array (relative to convention (3)); T^* has same irreducible factors and degrees. The shift-dependent factor has modulus 1 and is independent of g. By the sparse-solution lemma (8) its sum in absolute value over all nonzero small h is o(1). Combining the zero mode, large h and small h contributions proves (12). Crucially one cannot instead replace every nonzero Fourier mode by its absolute value before summing g; the T action is responsible for the improved threshold. ∎

All constants can be chosen simultaneously for the finitely many submodules and quotient modules of the fixed finite G. In particular for n' in the range specified following (8), (12) holds uniformly over these n' and arbitrary shifts in the corresponding target modules.

## 6. Elimination of nondense spanning profiles and proof of moments

Fix the nonzero module G with dimension m and alphabet size M. Choose one sufficiently small constant delta>0 meeting the dense-lemma assumptions of §5 for G and all its T-invariant subspaces, and so M delta is within every sufficiently small epsilon allowed by sparse lemma (8) for all nonzero quotient modules and weights up to M. Further decrease delta if needed for entropy bounds below. This is possible because G finite and there are finitely many such modules. Fix a spanning profile g which is not delta-dense. Let W be the F_p-linear span of values of G appearing at least delta n times in that profile. Some nonzero functional has <delta n nonzero values on the profile, so every popular value lies in its kernel; hence W is a proper subspace. Let S={i:g_i∉W}, s=|S|. All values outside W have multiplicity <delta n, hence s<=M delta n. Because g spans G, s>=1. Among coordinates outside S (called regular), each nonzero functional on W is nonzero on some popular value, and therefore on at least delta n coordinates. So these regular W-profiles are delta-dense on their n'=n−s positions (also when n' used as size, since delta n>=delta n'). If W=0, regular profile unique. This remains a necessary property when we overcount by ignoring exact popularity.

We need bound the contribution for each W. Fix S and all exceptional values g_i∉W, i∈S. Condition on all random entries in rows indexed by S, so their contributions to every column are known. Remaining entries independent with original balanced laws. Treat equations for regular columns j∉S, dropping some constraints for upper bounds when specified below.

### Case A: W not T-invariant.

Let π:G→G/W be vector-space quotient, and t0=rank(πT|_W)>=1. In a regular column j∉S, the quotient of the RHS of (3) depends only on exceptional rows, since all regular g_i∈W; therefore πTg_j must equal a deterministic known quotient value. This is an affine linear restriction on g_j∈W with at most |W| p^{-t0} possible choices, independently as a counting constraint on each j (whether or not the targets are attainable). For any fixed regular profile satisfying these restrictions and dense in W, the remaining W-part of the equations in the regular columns has probability at most

 |W|^{-n'} (1+C exp(−c_p alpha delta n))^{n'}
 <= |W|^{-n'} exp(O(n^{1-c1}))                               (14)

for some fixed c1>0 (decrease it if necessary). Indeed Fourier inversion over W in each column, for every nonzero functional, gives damping at >=delta n regular indices, all entries of the regular square subarray independent. Equation target in W is determined when the quotient is satisfied and exceptional rows fixed. The per-column product bound is uniform and the columns independent. The exponent follows alpha n asymptotic log n/d. W≠0 here. Multiply by maximum number of profiles |W|^{n'} p^{-t0 n'} and sum over exceptional choices: conditional expected contribution at most p^{-n'} exp(O(n^{1-c1})) for each fixed S, exceptional values. This upper bound remains true after averaging over exceptional rows. Their total number for s<=M delta n is <=exp(n[H(M delta)+M delta log M]+O(log n)). Choose delta so entropy plus M delta log p is <(log p)/2. Then total is exponentially small. This case does not use any unjustified T action on a noninvariant quotient: πT|W is simply a linear map.

### Case B: W T-invariant.

Now G/W is a nonzero genuine module with irreducible degrees >=d. Quotient profile q_i=πg_i is zero outside S and nonzero exactly on S. The quotient equations
 T_bar q_j=∑_{i∈S} A_{ij} q_i, for ALL j
depend only on the exceptional rows. Condition on those rows and require this event E_q; if not satisfied no lift can solve. Given E_q, the regular columns j∉S require equations on W for regular variables g_j with T restricted to W and deterministic shifts b_j=∑_{i∈S} A_{ij}g_i (which belong to W because q_j=0 and E_q). Signs irrelevant for (12). We ignore W-part equations for exceptional columns j∈S. The regular n'×n' subarray is independent of exceptional rows and satisfies same balance. Sum probabilities over all regular dense profiles in W. If s<=n/log² n, then n'd alpha_n−log n' retains divergence uniformly as established after (8). Dense shifted lemma (12) bounds this conditional sum by 1+o(1) uniformly over exceptional shifts, supports, values and exceptional row realizations. If W=0 the same bound is trivial. If s>n/log² n, use crude bound (14) times |W|^{n'} (all profiles), yielding exp(O(n^{1-c1})) uniformly (or 1 if W=0).

For each fixed quotient profile q with support s, there are exactly |W|^s choices for exceptional lifts (values on S only), regardless of E_q; all regular variables are already covered by the dense sum above. Conditional row proof now gives after averaging:

 contribution for s<=n/log² n
 <=(1+o(1)) ∑_{q sparse nonzero} |W|^s P(E_q) = o(1)

by the weighted sparse-solution lemma (8) applied to G/W and weight |W|. The probability E_q is exactly that q solves the full quotient equation, since other q_i are zero. For moderate s>n/log² n up to M delta n, the analogous upper bound is exp(O(n^{1-c1})) times the weighted moderate-support sum, bounded by exp(−c n/log n) in §4. Since n^{1-c1}=o(n/log n), this is o(1). Thus every invariant proper W also contributes o(1). No conditioning on regular rows or their values is performed in enforcing E_q, a key independence point.

Finally there are only finitely many W. Every nondense spanning solution has one of the above W and its contribution is bounded by these sums (ignoring exact popularity only overcounts). Hence total nondense spanning contribution o(1). The dense contribution at zero shift is 1+o(1) by (12); all dense profiles span G, so no non-surjective solutions enter it. This proves (2) for every fixed finite target module with minimum irreducible degree >=d. ∎

## 7. From joint finite-module moments to source partitions

This step is exactly the prior argument in Shen §3.2, now at the polynomial-dependent threshold. Fix f_1,...,f_J and desired partitions lambda^(a), and choose k_a strictly greater than their maximum part (k_a=1 if empty). Let Q(t)=∏_a f_a^{k_a}, R=F_p[t]/(Q), and M_target=⊕_a⊕_j F_p[t]/(f_a^{lambda_j^(a)}). For X_n=Cok(tI−A_n), the event X_n/Q X_n≅M_target is equivalent to the exact desired primary partitions: factors outside Q disappear; truncation at k_a distinguishes any larger parts from all prescribed smaller parts. Every surjection onto a finite R-module factors through X_n/Q X_n. Theorem (2) gives limiting surjection moments 1 for every fixed finite R-module, since its factors are among the selected irreducibles. Apply Sawin–Wood Theorem 1.6 and Lemma 6.3, as in Shen Eq. (3.17), to identify point probabilities.

For clarity, in the local ring R_a=F_p[t]/f_a^{k_a}, every target summand R_a/(f_a^l), 1<=l<k_a, has the standard alternating free resolution with maps multiplication by f_a^l and f_a^{k_a−l}. Applying Hom(−,K_a) for K_a=F_p[t]/f_a makes both maps zero, so Hom and Ext^1 each have K_a-dimension one per summand. By direct sums, the Ext/Hom cardinality ratio in Sawin–Wood's formula equals 1. Chinese remaindering and automorphism product split the formula, giving

 lim P(all specified primary partitions)=
 ∏_a [ #Aut_{F_p[t]}(⊕_j F_p[t]/f_a^{lambda_j^(a)})^{-1}
        ∏_{l>=1}(1−p^{-l deg f_a}) ].

These are exactly the independent Cohen–Lenstra measures in source Theorem 1.1, and hence Conjecture 1.4 follows. For d=1 use the source's own established Theorem 1.1. The lower threshold is sharp by Shen §3.3: perturb fixed diagonal degree-d companion blocks with entrywise probability alpha=(log n+C)/(dn); untouched d-row blocks have asymptotic Poisson(e^{-C}/d) count, contributing independent K-line quotient maps. Its Poisson tail eventually exceeds Cohen–Lenstra rank tail O((p^d)^{-k²}), so no universal limit at any fixed C. This obstruction and the moment-identification mechanism are already in the source and credited; the candidate is sufficiency at all degrees and all joint primary families.

## 8. Audit targets and exact boundaries

Key independent checks requested: Galois residual injection and matroid rank criterion with repeated slots; scalar information sets determine arbitrary Jordan chains; sequential support-union enumeration (not counting sum of supports); sparse residual probability at two-point extremes; all s,v ranges including eta→∞ arbitrarily slowly; arbitrary-shift dense Fourier phase summation and entropy subtraction; conditional independence of exceptional rows in the invariant/noninvariant popularity split; uniform reduced square size; exact primary truncation. No growing-module uniformity, p-adic or symmetric random model claim. No settled priority or external verification claim.