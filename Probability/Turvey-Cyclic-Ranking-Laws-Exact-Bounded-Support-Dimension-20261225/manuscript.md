# The exact bounded-support dimension of independent ranking laws: the cyclic word achieves the dimension bound for every n and k

Independently internally mathematically audited, December 25, 2026. Resolves the remaining closed-form dimension question in Turvey's §6(2), with priority provisional after direct comparison, by a short algebraic plateau argument. The existing exact computable method and several ranges are prior, credited below. We do not claim the universal minimum support per marginal or a new reconstruction algorithm.

## 1. Statement and scope

For n≥2 let A_n be the set of laws p on S_n of the increasing order of n independent real random variables with pairwise zero probability of a tie, and A_{n,k} the subset realizable with finite support size≤k for each variable. Supports of different variables in such a realization are necessarily disjoint. Turvey proved [1, Theorem 1.1] that the real semialgebraic dimension of A_n is

 d_n = Σ_{r=2}^n binom(n,r)(r−1)!.

In [1, §6(2), p13], Turvey asks for dim A_{n,k} for all k and the least support cap giving the full dimension. Remark 1 only gives full dimension when k≥floor(e(n−1)!). Zixuan He [2] subsequently gave an exact Jacobian-rank algorithm for all n,k, proved the closed formula below for n≤5 (all k) and for all n≥3 when k≤n−1, and proved the optimal total atom count for full dimension. His finite cyclic-word rank certificates cover n=3,4,5. His earlier December 1 paper [5] explicitly develops normalized squarefree signatures for the full-dimension problem, so the algebra encoding below is prior as well. We credit these facts, not claimed here as discoveries. A previous December22 repository note [3] also gives the universal per-variable support upper floor(e(n−1)!), the small-support dimension range, and exact semialgebraic reconstruction. Those are not this paper's contributions.

**Theorem.** For every n≥2 and k≥1,

 dim A_{n,k} = min{ n(k−1), d_n }.                       (1)

In fact the single explicit order of all support points given by the cyclic word (1,2,…,n)^k attains this dimension when its positive weights are varied independently within each marginal simplex. The least k attaining full dimension is

 k_full(n) = 1+ceil(d_n/n).                               (2)

This settles the general closed-form dimension and threshold using a single deterministic ordering, not an exhaustive word search. It does not say that every individual achievable ranking law is realized at k_full(n), which is Turvey's separate §6(1) problem.

More generally, for any integer m≥n, the first m letters of the same infinite cyclic word give a family of dimension min(m−n,d_n). Thus with total support budget m, the dimension is exactly this number. The full-dimension threshold for total support was already established by [2], whose rank-growing prefix construction also immediately implies the total-budget dimension formula. We do not claim either numerical total-budget result as new. Our proof supplies the single fixed cyclic-prefix realization at all intermediate prefix sizes as well, which is what yields the exact balanced-cap result. We also show that at the first full-dimensional prefix the Zariski closure of the cyclic word's ranking laws is the complete Zariski closure of all achievable laws. This is an algebraic density statement, not equality of the actual real achievable sets and not topological density.

## 2. A squarefree associative algebra that records all marginal orders

Work over C for the Zariski-closure argument. Let E be the finite-dimensional associative algebra with basis e_w indexed by injective words w on [n], including the empty word, with multiplication e_u e_v=e_{uv} if u,v have disjoint sets of letters and zero otherwise. This is associative: either the concatenation of three words uses every letter at most once, in which case both products equal its basis word, or every parenthesization is zero. The empty word is the unit, denoted 1. Write e_i for the single-letter basis vector. Then e_i²=0, so (1+s e_i)(1+t e_i)=1+(s+t)e_i, and multiplication by 1+s e_i is an invertible polynomial linear map on E with inverse multiplication by 1−s e_i.

For a finite word W=i_1…i_m and complex weights t=(t_1,…,t_m), define

 F_W(t) = ∏_{j=1}^m (1+t_j e_{i_j})                     (3)

in the indicated order. The coefficient of e_u, u injective, is

 f_u(t) = Σ_{1≤j_1<…<j_r≤m : i_{j_1}…i_{j_r}=u}
                 t_{j_1}⋯t_{j_r}.                        (4)

For every label i occurring in W, define its total weight b_i=Σ_{j:i_j=i}t_j. For real positive t and W containing each label, place a probability mass t_j/b_i at the integer position j for the corresponding variable i. These are independent random variables with disjoint supports in the prescribed order. Let p be their ranking law. For every injective word u, let q_u(p) denote the probability of order u on its subset of labels, obtained by the linear marginalization of p. Direct expansion of independent draws gives

 f_u(t) = (∏_{i∈supp(u)} b_i) q_u(p).                    (5)

In particular f_i=b_i; and for u of length n, q_u(p)=p_u. Thus on the positive domain F_W(t) determines exactly (b,p) and vice versa by (5), with polynomial map (b,p)→F and rational inverse for b_i>0. The possible mass totals b∈(0,∞)^n are completely independent of the normalized marginal weights: scale each variable's positive atom masses by an arbitrary independent positive factor. Hence for a word containing each label, the image dimension of F_W equals n plus the dimension of its normalized ranking-law family. Here and below, dimension of a real semialgebraic set is its usual real dimension.

A standard elementary algebraic fact connects this to complex closures. For a polynomial map f:C^m→C^N with real coefficients, its image closure V is irreducible, and dim V equals the generic Jacobian rank (characteristic zero). The same rank is attained at some positive real input, because a nonzero polynomial minor cannot vanish on the real positive orthant. The dimension of the semialgebraic image of the positive orthant equals that rank, by the rank theorem and semialgebraic dimension (or the standard stratification of polynomial maps). To justify the generic rank formula directly, the function field of the closure is C(f_1,…,f_N)⊂C(t_1,…,t_m); the transcendence degree equals the rank of the differentials df_j over C(t) in characteristic zero. The closure is irreducible since the domain C^m is irreducible and a polynomial map is Zariski-continuous. We use precisely this equality of ranks and dimensions, not a heuristic identification of real and complex dimensions.

Consequently, for any W containing all n symbols, its image closure has dimension at most n+d_n by (5) and Turvey's theorem.

## 3. Cyclic prefix and the irreversible plateau

Let W_m be the first m letters of (1,2,…,n,1,2,…). Let V_m be the Zariski closure in E of the image of F_{W_m} on C^m, with V_0={1}, and r_m=dim V_m. Let R be the algebra automorphism cyclically relabeling each basis letter by i↦i+1 mod n. Every V_m irreducible. Setting the final weight equal to zero gives

 V_{m−1}⊂V_m,

and setting the FIRST weight equal to zero gives

 R(V_{m−1})⊂V_m.                                       (6)

The latter equality of underlying words holds because the length-(m−1) suffix of W_m is the cyclic relabeling of its length-(m−1) prefix, also when m=1. Also r_m≤r_{m−1}+1: the map (v,t)↦v(1+t e_j), where j is the last label of W_m, maps V_{m−1}×C into E and its image closure contains V_m, so dimension cannot exceed r_{m−1}+1. Thus r_m is nondecreasing with increments zero or one, and r_0=0. The initial n positions have all distinct labels, so r_m=m there, because first-level coefficients are individual t_j. For m≥n we already know r_m≤n+d_n.

Suppose an increment is zero, at some m≥1:

 r_m=r_{m−1}.

In an irreducible algebraic variety a proper closed subvariety has strictly smaller dimension. Consequently (6) forces equality simultaneously:

 V_m = V_{m−1} = R(V_{m−1}).                            (7)

Call this common closed set V. In particular R(V)=V. We claim V is stable under right multiplication by 1+s e_j for the last label j, for every complex s. In fact for any t∈C^{m−1}, the product F_{W_{m−1}}(t)(1+s e_j) belongs to the image of F_{W_m}. Right multiplication by this fixed factor is a polynomial map, so by continuity its image of V_{m−1} is contained in the closure V_m. Using (7), V(1+s e_j)⊂V. The reverse inclusion follows using −s, though only forward stability is needed. Applying cyclic relabeling, which fixes V and is an algebra automorphism, gives

 V(1+s e_i)⊂V   for EVERY label i and complex s.        (8)

Since 1∈V by setting all weights zero, iterating (8) implies V contains F_W(t) for every finite word W on [n], arbitrary length and all complex weights. This is the key plateau principle.

To see the dimension consequence without invoking any Lie or control theorem, Turvey's theorem gives a full-dimensional family of finite ranking-law realizations (indeed his Theorem 4.6 constructs one fixed order with varying positive masses). Alternatively every p∈A_n has some finite support realization by [4, Theorem 5.4]. Taking all orders in (8), and independently scaling each marginal by arbitrary positive total masses, V contains the image of (0,∞)^n × A_n under (5), with inverse (b,p) as already established. That real semialgebraic set has dimension n+d_n. Hence dim_C V≥n+d_n, by the ordinary real-versus-complex rank fact noted earlier or by applying it to Turvey's fixed polynomial family. This proves no plateau can occur before reaching n+d_n.

The sequence starts at zero, never increases by more than one, has a universal upper n+d_n once m≥n, and cannot plateau below that number. Therefore

             r_m = min{m,n+d_n}                          (9)

for every m≥0. For m=n+d_n+1 there must be a plateau, so its common closure equals V_{n+d_n} and by (8) contains all finite word images. It is also contained in their Zariski closure by construction. Hence V_{n+d_n} is exactly the Zariski closure of all unnormalized finite weighted word images.

This argument avoids the much longer task of explicitly constructing an independent Jacobian minor for each n,k; it uses irreducible closure and cyclic symmetry exactly. Negative or complex weights are used only for the algebraic proof of rank. The nonzero minors found by (9) also hold on an open subset of real *positive* weights as in §2, so the achieved dimensions are of actual probability laws.

## 4. Deduction for bounded support

For m≥n, W_m includes all n labels. By (5) and the rank/dimension fact,

 dim (ranking laws of positive weights on W_m)
    = r_m−n = min{m−n,d_n}.                              (10)

Taking m=nk proves the lower bound in (1) because W_m=(1…n)^k contains k copies of each label. The upper bound d_n is from [1]. For the other upper bound, fix the number s_i of distinct atom positions for each label, 1≤s_i≤k, and the total increasing order of their positions. For that word the normalized masses range over a product of simplices of dimension Σ_i(s_i−1)≤n(k−1), and the ranking law is polynomial in these masses. There are finitely many words of the bounded lengths. The dimension of a finite semialgebraic union is the maximum of the individual dimensions, establishing the other upper bound. This also proves the total-support upper m−n for a total cap m≥n; (10) attains it. Formula (2) follows exactly, and d_n∼e(n−1)! gives k_full(n)∼e(n−2)! as n→∞.

Finally the normalization map on the open algebraic set b_1⋯b_n≠0 is regular/rational: p_u=f_u/(b_1⋯b_n) for full words u. The cyclic prefix m=n+d_n is Zariski dense in V_m even when restricted to positive weights, by polynomial density as above. For a polynomial in ranking coordinates vanishing on its normalized positive family, clear the product-of-masses denominator in its pullback. The resulting polynomial on E vanishes on V_m, therefore on every finite word product. Dividing back at positive mass totals shows it vanishes on every achievable ranking law, by [4]. Conversely a polynomial vanishing on all achievable laws vanishes on the cyclic family. This proves the claimed equality of Zariski closures using normalized probability coordinates, without claiming equality of the sets themselves.

## 5. Regression certificate and precise prior

The accompanying Python `checker.py` (1,505 bytes, SHA256 a36af26a33c9e6206da80282ff09e8e71a5851bb048645af7394f9fa3e74dbbf) computes exact modular derivative ranks for cyclic prefixes at seeded positive integer weights, reusing right-trivialized derivatives in the squarefree algebra. For a factor at position j, the tangent column multiplied on the right by F_W(t)^{-1} equals

    Ad(P_{j−1}) e_{i_j},      P_{j−1}=∏_{l<j}(1+t_l e_{i_l}).

This follows from cancellation of all later factors and e_i²=0. Apply conjugations in reverse prefix order using
 (1+t e_i) v (1−t e_i)=v+t[e_i,v]
 because e_i v e_i=0 for every squarefree word v (including the empty word). Thus a modular nonzero pivot is a genuine nonzero rational Jacobian minor at those integer weights. It is an exact test, not numerical floating-point rank. Actual output over the prime 1,000,000,007:

 n=2: every cyclic prefix 1..3 has full exact modular rank; counts=[2, 1]
 n=3: every cyclic prefix 1..8 has full exact modular rank; counts=[3, 3, 2]
 n=4: every cyclic prefix 1..24 has full exact modular rank; counts=[6, 6, 6, 6]
 n=5: every cyclic prefix 1..89 has full exact modular rank; counts=[18, 18, 18, 18, 17]
 n=6: every cyclic prefix 1..415 has full exact modular rank; counts=[70, 69, 69, 69, 69, 69]

These tests are auxiliary; (9) establishes all n.

[1] Luke Turvey, *Permutations from ranking independent random variables*, arXiv:2610.11895v1, October 8, 2026, https://arxiv.org/pdf/2610.11895v1 . Theorem 1.1, Remark 1 and §6(2) directly checked.

[2] Zixuan He, *Exact bounded-support dimension of independent ranking laws*, WRS-P002533-v1, December 3, 2026, historical DOI 10.5281/zenodo.24800684, https://worldresearchstate.com/research/papers/WRS-P002533/v/1/ . Independent direct full-text comparison, Theorem 1 equations (6),(7) and §2.2: exact computable bounded-support rank formula, closed min formula for n≤5 all k and n≥3 k≤n−1, cyclic modular rank certificates for n3–5, and exact total support n+d_n for full dimension via adjacent-distinct rank-growing words (therefore also the total-budget dimension by stopping at any intermediate prefix) are all prior. The prior does not state the general all-n,k closed min formula or all-n cyclic prefix theorem. These precise already-known parts are explicitly not claimed new here. This candidate is a short algebraic proof of the general closed formula, exact optimal per-variable *dimension* threshold, one cyclic family for all budgets, and its global algebraic closure.

[3] *Universal support compression and small-support dimensions for ranking laws*, December 22, 2026 repository note, immutable checkout ad851f5548ac346289f856e4276d191e2ecae0fb, https://github.com/blakestone-x/math/tree/ad851f5548ac346289f856e4276d191e2ecae0fb/Probability/Turvey-Ranking-Law-Support-Compression-0216 . Existing repository result inspected before this manuscript; it gives universal compression floor(e(n−1)!), dimensions n(k−1) for k≤n−1, and constructive Q3 algorithm. No duplication of those claims.

[4] Eric Babson, Moon Duchin, Annina Iseli, Pietro Poggi-Corradini, Dylan Thurston, and Jamie Tucker-Foltz, *Models of random spanning trees*, arXiv:2407.20226, https://arxiv.org/pdf/2407.20226 , Theorem 5.4/Lemma 5.5 establishes finite weighted word representations and universal n! marginal cap. Weighted word model and finite support reduction prior. The squarefree tensor product encodes the same order probabilities (4), not a new probabilistic model.

[5] Zixuan He, *The full dimension of independent ranking laws via normalized squarefree signatures*, December 1, 2026, WRS-P001023-v1, historical DOI 10.5281/zenodo.24700439, https://worldresearchstate.com/research/papers/WRS-P001023/v/1/ , Theorem 1 and §§2–7. Direct full-text comparison independently confirmed signed Lie group and conjugation-span method, no cyclic-prefix or plateau theorem. Prior normalized squarefree signature encoding and full dimension are explicitly credited, not claimed here.

Standard algebraic geometry rank/dimension, irreducibility, and algebraic group product growth are classical methods. No claim of a new general Zariski or product-dimension principle. Conventional author/title and exact cyclic dimension searches identified [1],[2] and no additional exact all-n closed formula. Direct WRS retrieved [2] and compared its full text; internal GitHub existing note [3] credited. Further priority review remains provisional. Two fresh independent internal mathematical audits passed the exact 17,017-byte candidate (SHA256 67f1adfb82cbc64805924e5328aef9211af6cdf46dc28f48b5cc9aafc7624c38): `audit-director.md` (1,873 bytes) and `audit-geometry.md` (6,646 bytes, SHA256 69bed0a1e392f49f577a65e1d8554ce6cc5d249b4b7ec7683d7922f290e37cea). Mathematical text unchanged; this revision updates status and direct primary-prior details only. No human-expert acceptance, formal verification, or solution of the universal support minimum problem.

**End of reviewed manuscript.**
