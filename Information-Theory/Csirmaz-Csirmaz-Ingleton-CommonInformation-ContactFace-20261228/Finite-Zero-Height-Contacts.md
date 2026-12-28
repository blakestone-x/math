# Finite common-information sources: exact finite contact set with the stabilized Ingleton face

Status: two independent mathematical/source audits and director reconstruction passed; external priority provisional. No external submission. The fair-bit strict stabilization case is explicitly prior; this is a general finite-alphabet classification, not first resolution of Conjecture 3 or a purported proof of Conjecture 2.

## 1. Source and scope

L. Csirmaz and E. P. Csirmaz, *On the Structure and Geometry of the Ingleton Region for Pairs of Random Variables*, arXiv:2612.04559v3 (22 December 2026), https://arxiv.org/abs/2612.04559 ; exact latest PDF https://arxiv.org/pdf/2612.04559v3 . Definition 1 on printed page 6 (PDF page index 5), equation (5), defines the closure of all triplets
`(I(A;B|C), I(A;B|D), I(C;D))`
and its stabilization by independent tensor copies and normalization. Definition 2, equation (8), on printed page 7 (PDF index 6), defines the lower envelope for x,y in [0,r], r=I(A;B), equivalently by upper bounds on the first two coordinates. Theorem 1 establishes convexity of the stabilized region. Section 7, Claim 8, gives the fair-bit (p=1/2 symmetric erasure distribution, so B=1−A) stabilized envelope max(r−x−y,0). Conjecture 2 predicts the complete one-copy fair-bit lower envelope. Conjecture 3 predicts strict enlargement under stabilization.

MANDATORY PRIOR: the latest version v3, printed page 27 (PDF index 26), footnote 1, explicitly reports that T. Correia and S. Riis independently proved Conjecture 3 after submission. It cites Correia, *Stabilization strictly enlarges the Ingleton region of a fair bit*, Zenodo preprint v2.1, DOI https://doi.org/10.5281/zenodo.25021542 (reference 12, printed page 35). Its full text was not accessible via the web tool. Thus no first fair-bit strict-enlargement claim. The question here is stronger: every finite common-information source, arbitrary positive law, with an exact finite classification of the entire contact set on the zero-height stabilized segment. A direct current search for the title, DOI, general finite source, rectangle partition, Correia/Riis, and major independent specialist registries did not establish overlap; no claim of definitive priority. A live GitHub code search of blakestone-x/math for 2612.04559 returned no results at this checkpoint. The general Ingleton-stability Eq(4) of Csirmaz arXiv:2607.16773 is independently resolved by trureturing (direct search) and is unrelated to the present result.

We use only the lower envelope on [0,r]^2 and the literal triplet closure there. Conditioning can increase mutual information outside this square for general A,B; no assertion about those other coordinates is needed.

Explicit classical prior: Csiszár, Körner, Lovász, Marton and Simonyi, *Entropy splitting for antiblocking corners and perfect graphs*, Combinatorica 10 (1990), 27–40, DOI https://doi.org/10.1007/BF02122693, author PDF https://www.renyi.hu/~simonyi/csklms.pdf . Section 4 Lemma 15/Eq(9) already gives the subset-family entropy optimization (passing to downward closure does not change the optimum), Theorem 14/Eq(8) gives cross-intersection and product-factor entropy splitting, and §3 Eq(6) gives the singleton-intersection structure. These underlying combinatorial probability and entropy mechanisms are prior; the distinct candidate contribution is the ordinary Ingleton contact-face identification, closure, and its finite-witness characterization. No first entropy-splitting claim.

If the source permits countably valued auxiliaries, finite coarsenings converge in H(Z|C_k) by bounded posterior martingale convergence and I(C_k;D_k) increases to I(C;D) by relative entropy approximation. Thus finite approximants suffice for the closure argument.

## 2. Theorem

Let Z have finite support [m], p_i>0, m≥2, and H=H(Z)>0 with natural logs. Let A,B satisfy:
- Z is a deterministic function of A and also of B;
- A and B are conditionally independent given Z.

In particular A=B=Z, or two bijective copies of Z, is included. Then r=I(A;B)=H. The ordinary and stabilized lower envelopes on [0,H]^2 are exactly those of the pair (Z,Z). The stabilized envelope equals

`z_*(x,y)=max(H−x−y,0).`

The following is the ordinary contact set at the zero-height segment x+y=H:
`E_p = {x∈[0,H] : (x,H−x,0) ∈ W(Z,Z)}.`
It is a finite set containing 0 and H. An explicit characterization is as follows.

Choose two nonempty families R,S of nonempty subsets of [m], such that every U∈R and V∈S intersect in exactly one element. Choose probability weights r_U and s_V on these families. Define
`a_i=Σ_{U∋i} r_U,quad b_i=Σ_{V∋i} s_V.`
Keep precisely those choices for which a_i b_i=p_i for all i. Then
`E_p = { H + Σ_i p_i log a_i : all such choices }.`
For each fixed pair of families R,S there is at most one vector a=(a_i), and then b is uniquely determined too, even if the weights r,s are not unique. Hence |E_p| is bounded by the finite number of pairs of subset families, for example 2^{2(2^m−1)}. The pair (a,b) and entropy split can be computed by this finite semialgebraic feasibility description for rational p (logarithms used only to express the final entropy).

In particular, for every such source the ordinary envelope has positive height at all but finitely many interior points on x+y=H, whereas the stabilized envelope is zero everywhere on that segment. Stabilization strictly enlarges the region, and the ordinary region is nonconvex. Moreover, the positive gap is bounded away from zero on any closed subset of [0,H] disjoint from E_p, by closedness of W. For m=2, E_p={0,H} for every positive biased or fair bit. This binary strict-enlargement corollary includes the fair-bit result already credited to Correia and Riis. We do not determine the whole ordinary envelope and make no claim on Conjecture 2.

## 3. Reduction to the common variable and the stabilized envelope

For any auxiliary C, the chain rule and the deterministic relations give
`I(A;B|C)=H(Z|C)+I(A;B|Z,C) ≥ H(Z|C).`
The same holds for D. Conversely, given any joint law of Z,C,D extending the fixed marginal of Z, sample A,B independently according to their given conditional laws given Z, without further dependence on C,D. Then equality holds simultaneously for C and D and I(C;D) is unchanged. The lower-envelope characterization (8) therefore gives equality of the envelopes for (A,B) and (Z,Z). This also applies to all independent tensor powers since Z^n remains common and the conditional independence remains valid. In fact the ordinary triplet sets in the relevant square coincide: if a witness has x≥H(Z|C), y≥H(Z|D), x,y≤H, independently erase C or D (replace by a new erasure symbol, retaining the erase indicator), with probabilities chosen to raise their respective conditional entropies to x and y. This does not increase I(C;D), by data processing. If necessary append an independent common random variable of arbitrary specified finite entropy to both auxiliaries to restore their mutual information exactly to its original value without altering the two conditional entropies. Every nonnegative finite entropy is attainable with a finite random variable (by taking sufficiently large alphabet and continuously interpolating a point mass to uniform). The same argument extends to closure using equation (8), which suffices for all claims here.

For the common variable pair, the Shannon identity is
`H(Z|C)+H(Z|D)+I(C;D)−H(Z)=H(Z|C,D)+I(C;D|Z) ≥0.` (1)
It proves the lower bound max(H−x−y,0), both for W and for W* after scaling. For every n, splitting the n independent copies Z^n into first k and remaining n−k gives independent auxiliaries C,D and exact normalized point ((n−k)H/n,kH/n,0). These points are dense on x+y=H. The vertices (0,0,H), (0,H,0), (H,0,0) and (H,H,0) also have obvious witnesses (both know Z, exactly one knows Z, or neither). Theorem 1 convexity of the stabilized region, or direct coordinate splitting into three or four blocks of prescribed asymptotic proportions, gives both triangles with lower envelope max(H−x−y,0). This part is a direct generalization of source Claim 8; no first fair-bit claim.

## 4. The hidden issue: closure and arbitrarily large auxiliary alphabets

For actual finite witnesses, equality in (1) at x+y=H,z=0 says C and D are independent, independent conditionally on Z, and reconstruct Z jointly. Then the conditional support given Z=i is a rectangle in the Cartesian product of the two supports. The rectangles are disjoint, one per i, and cover every cell of positive unconditional product mass. It is essential, however, to establish this structure also for a limit of arbitrary witnesses, because W in Definition 1 is a closure and auxiliary alphabet sizes are unrestricted.

Let (Z,C_n,D_n) have finite alphabets and triplets tending to (x,H−x,0). By (1),
`I(C_n;D_n)→0,quad I(C_n;D_n|Z)→0,quad H(Z|C_n,D_n)→0.`
For each n, let P_n be this joint law. Define Q_n by keeping the ZC_n and ZD_n marginals and coupling C_n,D_n independently conditionally on Z. Thus D(P_n||Q_n)=I_{P_n}(C_n;D_n|Z), so total variation ||P_n−Q_n||TV→0 by Pinsker. The two unconditional marginals of C_n,D_n are unchanged, and another Pinsker application to P_n's CD marginal gives
`|| (Q_n)_{CD}−(P_n)_C⊗(P_n)_D ||TV→0.` (2)

Also H_{Q_n}(Z|C_n,D_n)→0. Here no growing-alphabet continuity estimate is being assumed: conditional entropy of the fixed m-valued Z is uniformly continuous in TV with a bound independent of the alphabet of the conditioning variable. For completeness, for two laws at distance δ on a common finite set, decompose them as (1−δ)R+δP' and (1−δ)R+δQ' via the normalized componentwise minimum. A mixture selector E then gives
`(1−δ)H_R(Z|Y)+δH_{P'}(Z|Y) ≤ H_P(Z|Y) ≤ (1−δ)H_R(Z|Y)+δH_{P'}(Z|Y)+h(δ).`
The analogous inequality for Q and the bound 0≤H(Z|Y)≤log m show the difference at most δ log m+h(δ). This proves the claimed convergence.

Now map C_n to the posterior vector U_n=(P_n(Z=i|C_n))_{i=1}^m in the compact simplex Δ_m, and similarly D_n to V_n. Let μ_n and ν_n be their marginal laws. These are also the marginals under Q_n. Pass to a subsequence with μ_n⇒μ and ν_n⇒ν weakly. The product laws converge weakly, by standard compact product-space approximation (or Stone–Weierstrass). Their coordinate means are still p_i, and
`∫h_m(u)dμ(u)=x,quad ∫h_m(v)dν(v)=H−x,`
where h_m is the m-ary Shannon entropy, continuous on Δ_m.

Under Q_n, the law of U_n,V_n has density
`w(u,v)=Σ_i u_i v_i/p_i`
relative to μ_n⊗ν_n. Indeed in the conditional-independence law Q_n, P(U_n=u|Z=i)=μ_n(u)u_i/p_i, and similarly for V_n. In fact this formula and posterior law below also hold for the original uncompressed C_n,D_n, so compression loses no Z-conditional information under Q_n. By (2) and data processing,
`∫|w−1|d(μ_n⊗ν_n)→0.`
The integrand is continuous on the compact product; hence w=1 μ⊗ν-a.e.

Write t_i=u_iv_i/p_i. Where w>0 the posterior vector of Z under Q_n is (t_i/w)_i. Then
`H_{Q_n}(Z|C_n,D_n)=∫ Φ(u,v) d(μ_n⊗ν_n),quad Φ=w log w−Σ_i t_i log t_i.`
This equality follows by direct Bayes formula on every atom, not by an approximation to the conditionals. The function Φ is continuous everywhere on Δ_m×Δ_m, with 0 log0=0, including w=0. It is nonnegative, being w times an entropy. Thus in the limit its integral vanishes, and Φ=0 μ⊗ν-a.e. Combining this with w=1, exactly one t_i is 1 and every other t_j is zero for almost every (u,v).

For a posterior vector u define its support U={i:u_i>0}, and similarly V for v. Let R and S consist of all support sets of positive μ,ν probability, respectively, and let r_U,s_V be the corresponding probabilities. There are at most 2^m−1 support types in each family. For every U∈R and V∈S the product of their probabilities is positive, so the preceding a.e. property implies |U∩V|=1. Define a_i=μ(u_i>0), b_i=ν(v_i>0). Their positivity follows from means p_i>0. On the product event u_i>0 and v_i>0, one has u_i v_i=p_i almost surely. Integrating this over μ⊗ν yields p_i² = p_i a_i b_i, so a_i b_i=p_i. Moreover by Fubini, for μ-almost every u with u_i>0, integrating u_i v_i=p_i over ν restricted to v_i>0 gives u_i p_i=p_i b_i, hence u_i=b_i=p_i/a_i. Similarly v_i=a_i=p_i/b_i whenever v_i>0. (The same conclusion holds for a finite law without taking limits.)

Consequently
`x=∫h_m(u)dμ=−Σ_i p_i log (p_i/a_i)=H+Σ_i p_i log a_i,`
and the analogous formula for H−x follows by a_i b_i=p_i. This proves necessity of the finite rectangle classification even in the closed region, not just for bounded alphabets.

## 5. Converse and finite uniqueness

Given R,S and weights as in the theorem, discard any zero-weight types and draw independent random variables C∈R,D∈S with these weights. Set Z to the unique element of C∩D. Then P(Z=i)=P(i∈C)P(i∈D)=a_i b_i=p_i. Conditioning on Z=i exactly restricts the product law to the rectangle {C:i∈C}×{D:i∈D}; hence the auxiliaries remain conditionally independent. The posterior law given C is P(Z=i|C=U)=1_{i∈U} b_i, and similarly given D. These are probability distributions because each intersection is a singleton. Thus the three coordinates are (H+Σ p_i log a_i,H+Σ p_i log b_i,0), with the first two summing to H. Sufficiency is exact with finite alphabets.

Fix any pair R,S. Let (a,b) and (a',b') come from two choices of probability weights satisfying a_i b_i=a'_i b'_i=p_i. Cross pairing of any R-family row distribution with any S-family column distribution gives
`Σ_i a_i b'_i = Σ_{U,V}r_U s'_V |U∩V|=1,`
and similarly Σ_i a'_i b_i=1. Therefore
`Σ_i p_i (a_i/a'_i)=1,quad Σ_i p_i (a'_i/a_i)=1.`
By Cauchy–Schwarz these two equalities force a_i/a'_i to be constant (all p_i strictly positive); since the first weighted mean is 1, that constant is 1. Hence a=a', and b=b'. This is independent of the number of weights or their possible nonuniqueness. Only finitely many pairs of families exist, so the entropy split set is finite. For rational p, feasibility can be decided by polynomial equations and inequalities in finitely many real variables (quantifier elimination); no polynomial-time assertion is made.

The trivial families R={[m]}, S={{1},…, {m}} and their transposes give the endpoints. Since H>0 there are infinitely many segment points, and all but finitely many have positive ordinary lower envelope. The lower envelope is achieved in W by definition of closure and the nonnegative bound: a minimizing sequence at fixed coordinates has a finite convergent z-subsequence. Uniform positivity on a compact set outside E_p follows likewise by contradiction using any x_n approaching a point of that compact set and z_n→0. Nonconvexity follows because W contains both endpoints but excludes some points of the segment joining them.

For m=2, any family pair with positive p_1,p_2 must have one family containing the full set {1,2} and the other consisting of the singleton sets only, or one family consisting only of singleton sets and the other having full set. More explicitly, if R contains the full set then every V∈S is singleton; positivity means both singleton columns occur, and the condition that every row intersect each implies all rows are full. If R does not contain the full set, positivity means both singleton rows occur, so all columns must be full. Thus E_p={0,H} regardless of the bias. The earlier fair-bit strict-enlargement is prior and not presented as a new solve.

## 6. Remarks on what is and is not proved

This is a complete classification of ordinary zero-height contacts with the stabilized boundary for all finite common-information sources, not a characterization of all ordinary lower-envelope points. It exhibits a combinatorial obstruction (finitely many compatible rectangle support partitions; unique factor probabilities per partition) not needed in the original fair-bit case. It also handles genuinely nonproduct rectangle tilings. For example, a three-atom distribution can be represented by splitting one row into two columns and leaving the other row unsplit; the associated entropy split need not be an entropy of two independent factors of Z. The theorem does not assert product factorization of p, only exact rectangular partitions with cross-intersection singleton.

The full Conjecture 2, even for the fair bit, is left open here. Its zero-height curved boundary away from the stabilized segment requires a much stronger optimization over non-reconstructing dependent/independent auxiliaries. The simple fair-bit strict inequality can also be proved using a product-mixture TV identity and Pinsker (independently reconstructed here), but it is redundant and already cited as prior. All proof arguments above are symbolic; no numerical or formal Lean check is claimed.
