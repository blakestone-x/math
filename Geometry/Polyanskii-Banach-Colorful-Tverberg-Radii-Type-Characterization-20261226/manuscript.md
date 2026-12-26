# Extreme Banach-space colorful no-dimensional Tverberg radii and the nontrivial-type characterization

**Status:** independently internally audited mathematical proof; external review and priority remain provisional. This is a purely mathematical note; no experimental or external acceptance claim.

## Sources and exact scope

1. Alexander Polyanskii, *No-dimensional Tverberg-type problems*, arXiv:2506.13451v1 (16 June 2025), DOI 10.48550/arXiv.2506.13451; direct primary full text https://arxiv.org/html/2506.13451v1. Section 5 defines the colorful radius and poses Open Problem 23 (whether Hilbert space always gives a lower bound among infinite-dimensional Banach spaces), Open Problem 27 (whether both ℓ₁ and ℓ∞ have radius exactly 1/2), and Open Problem 29 (which Banach space maximizes the radius). Section 5.3 explicitly proposes the same questions for the inter-color diameter normalization.
2. Polina Barabanshchikova, Grigory Ivanov, Alexander Polyanskii, *Tight colorful no-dimensional Tverberg theorem*, arXiv:2408.05814v3 (25 September 2025), direct primary full text https://arxiv.org/html/2408.05814v3. Section 6.1, Conjecture 6.3, asserts equivalence of the ordinary and inter-diameter Tverberg properties and nontrivial Rademacher type. Their new sharp Euclidean theorem and Theorem 6.4 for inter-diameter ℓ∞ are existing results, not claimed here. They use Tv_c and Tv_cid in place of R_c and R'_c.
3. B. Maurey and G. Pisier, *Séries de variables aléatoires vectorielles indépendantes et propriétés géométriques des espaces de Banach*, Studia Mathematica 58 (1976), 45–90, DOI 10.4064/sm-58-1-45-90. The classical finite-representability theorem is an essential credited input to the type characterization and rate lower bound. Publisher confirms full bibliographic details at https://www.impan.pl/en/publishing-house/journals-and-series/studia-mathematica/all/58/1/101288/series-de-variables-aleatoires-vectorielles-independantes-et-proprietes-geometriques-des-espaces-de-banach. We use the standard type-side statement: if X is an infinite-dimensional real Banach space, p_X=sup{p∈[1,2]: X has Rademacher type p}, then ℓ_{p_X}^{N} is (1+ε)-isomorphic to a subspace of X for every positive integer N and ε>0. In particular absence of any type p>1 implies almost-isometric finite ℓ₁ copies.
4. G. Ivanov, *No-dimension Tverberg's theorem and its corollaries in Banach spaces of type p*, Bull. London Math. Soc. 53 (2021), 631–641. Its type-side upper bound and disjoint-basis obstruction are credited; a short self-contained fixed-k upper proof is given below, rather than assuming it as a new result.

## Summary

For every k≥2 and r≥1, the maximum of the ordinary colorful Tverberg radius over real Banach spaces is exactly (k−1)/k. An explicit r(k−1)-dimensional space attains this bound, and, for r≥2, the very same configuration and norm also maximize the inter-color radius. One separable infinite-dimensional Banach space simultaneously attains all these extremal values. This answers Open Problem 29 and its §5.3 analogue (an attainment/value answer, not an exhaustive isometry classification of every maximizing space).

For all k,r, R_c(ℓ∞,k,r)=1/2. In contrast, R_c(ℓ₁,k,r)=1/2 iff k=2 or 3; for even k its exact value is (k−1)/k, and for odd k≥5 it is at least (k−1)/(k+1)>1/2. The exact odd-k value beyond 3 is not asserted. These statements fully decide the equality question of Open Problem 27, including arbitrarily many colors.

Open Problem 23 has a negative answer already with X=ℓ∞, r=1 and every k≥3, by the classical finite regular simplex bound in Hilbert space.

For the follow-up Conjecture 6.3, both Tverberg properties are equivalent to nontrivial Rademacher type. More quantitatively, an infinite-dimensional X with type index p_X has both radii at least (1/2)r^{1/p_X−1} for every k and r in their respective ranges. For every p<p_X and fixed k they are O(r^{1/p−1}); thus their exact logarithmic decay exponent is 1−1/p_X. For p_X=1 both radii stay at least 1/2. If X has type at p_X>1, the full two-sided order follows. The type characterization is a direct application of standard finite representability to the credited obstruction and does not constitute new Banach-space type theory.

## Definitions and a universal upper bound

Let r be the number of colors, each Q_i a set of k points of a real Banach space X. A complete rainbow partition consists of k disjoint transversals P_j, each having one point of every Q_i. For each partition consider the least radius of a ball centered anywhere in X intersecting all convex hulls conv P_j. Set D=max_i diam Q_i; the universal normalized infimal bound is R_c(X,k,r). For r≥2, set D'=max{||a−b||: a∈Q_i,b∈Q_l,i≠l}; normalization by D' defines R'_c. We work with pairwise disjoint point sets as in the survey. All upper bounds remain true for labeled multisets in the follow-up source, and counterexamples are distinct points.

For every fixed partition, let z_j=(1/r)∑_{i=1}^r q_{ij}, where q_{ij} is the point of P_j in Q_i. Then z_j∈conv P_j. For any j,l, by comparing same-color points, ||z_j−z_l||≤D. If r≥2,
 
    z_j−z_l = [1/(r(r−1))]∑_{i≠h}(q_{ij}−q_{hl}).

Every summand compares distinct colors and has norm≤D', so also ||z_j−z_l||≤D'. Take o=(1/k)∑_j z_j. Then

    ||z_j−o|| ≤ (1/k)∑_{l≠j}||z_j−z_l|| ≤ (k−1)/k · min(D,D')

when both are defined, and the one-normalization version when r=1. Therefore R_c≤(k−1)/k and R'_c≤(k−1)/k. The ordinary bound is already source Lemma 28 (and the r=1 bound Bohnenblust); the source also indicates the analogous inter-color bound. The proof is included for completeness and explicitly covers both normalizations without replacing D' by D.

## Theorem 1. Sharp simultaneous maximum across Banach spaces

Fix k≥2 and r≥1. Define the real vector space

    X_{k,r}={ x=(x_{ij})∈R^{r×k}: ∑_j x_{ij}=0 for every i }

with norm

    ||x||_* = 2 max { ∑_i max_j x_{ij},  ∑_i max_j (−x_{ij}) }.

This is a norm: both sums are nonnegative by the zero-sum constraint, their maxima are subadditive, multiplication by a negative scalar swaps the two sums, and zero norm implies every block has all entries≤0 and sum zero, hence is zero. The space has dimension r(k−1) and is Banach by finite dimension.

For each i∈{1,...,r}, let q_{ij} have block i equal to e_j−(1/k)1 and every other block zero, with j∈{1,...,k}. Let Q_i={q_{i1},...,q_{ik}}. All points distinct, including across blocks. Same-block differences equal e_j−e_l, so ||q_{ij}−q_{il}||_*=2 for j≠l. For different blocks i,h, q_{ij}−q_{hl} has positive block i with maximum (k−1)/k and negative block h with maximum 1/k; the sum is 1. The corresponding negative maxima also sum to 1. Thus all cross-color distances are 2, and D=D'=2 (the latter for r≥2).

Every partition is encoded by r permutations σ_i of {1,...,k}: P_j consists of q_{i,σ_i(j)}, i=1,...,r. Define the linear functional

    f_j(x)=2∑_i x_{i,σ_i(j)}.

By definition of the norm, |f_j(x)|≤||x||_*. Furthermore f_j(q_{i,σ_i(j)})=2(k−1)/k for each i, so f_j(y)=2(k−1)/k for every y∈conv P_j, even with arbitrary nonuniform convex coefficients. For any center o∈X_{k,r}, if a ball of radius R intersects all hulls at points y_j, then for each j,

    R ≥ ||y_j−o||_* ≥ f_j(y_j−o) = 2(k−1)/k−f_j(o).

Average over j. Since each σ_i is a permutation and each o block sums to zero, ∑_j f_j(o)=0. Hence R≥2(k−1)/k. This proves the required normalized lower bound for both diameters, matching the universal upper bound.

The origin is itself an attaining center: every q_{ij} has norm 2(k−1)/k, so every convex combination in each hull has norm at most that value. Thus within every partition there is exact equality for this configuration.

Moreover there is one infinite-dimensional separable Banach space simultaneously attaining both maxima for all k,r. Let Y be the countable ℓ₁-direct sum of all X_{k,r}, k≥2,r≥1. Each summand embeds isometrically into Y and admits the coordinate projection of operator norm 1. A ball centered anywhere in Y intersecting the test convex hulls within that summand projects to a ball of no larger radius with center in the summand, so its lower bound persists. This gives a concrete affirmative extremizer to both versions of Open Problem 29. We do not claim uniqueness of the maximizing Banach space.

## Theorem 2. Complete equality criterion at 1/2 for ℓ₁ and ℓ∞ (Open Problem 27)

For all k≥2,r≥1:
 
    R_c(ℓ∞,k,r)=1/2;
    R_c(ℓ₁,k,r)=1/2 iff k∈{2,3};
    R_c(ℓ₁,k,r)=(k−1)/k for every even k;
    (k−1)/(k+1) ≤ R_c(ℓ₁,k,r) ≤ (k−1)/k for every odd k≥5.

Proof of common lower bound 1/2 (Ivanov's example, survey Examples 25–26). In ℓ₁ use the kr distinct coordinate basis vectors grouped into r arbitrary k-element colors. Distinct rainbow hulls have disjoint supports. Any point of each hull is nonnegative of ℓ₁ norm 1, hence any pair from distinct hulls has distance 2. Since a common ball of radius R has diameter≤2R, R≥1. Within-color diameter satisfies D=2. The same construction gives the ℓ∞ lower bound by the finite-dimensional linear isometry T:ℓ₁^{kr}→ℓ∞^{2^{kr}} defined by T(x)=(∑_{i}ε_i x_i)_{ε∈{−1,1}^{kr}}, then pad with zeros in infinite ℓ∞. Distances and convex hulls in the image are preserved; the lower argument requires no constrained center in the image.

For ℓ∞ upper bound, every rainbow partition has centroid set {z_1,...,z_k} of diameter≤D by the universal comparator above. The coordinatewise midrange o_s=(max_j z_{j,s}+min_j z_{j,s})/2 defines a bounded sequence because the finite centroids are bounded. Each ||z_j−o||∞≤D/2. This proves the ordinary statement independently. The analogous inter-diameter statement follows from the same comparison and is already explicitly proved in follow-up Theorem 6.4.

For ℓ₁ and k=2, midpoint the two rainbow centroids; radius≤D/2. For k=3, denote the three centroids by a_1,a_2,a_3 and let m be their coordinatewise median. It belongs to ℓ₁ because |m_s|≤∑_j|a_{j,s}|. For each pair, m_s lies between their coordinate values, so ||a_j−a_l||₁=t_j+t_l, where t_j=||a_j−m||₁. Relabel so t_1≥t_2≥t_3. Their diameter is D_0=t_1+t_2≤D. When t_1=0 all coincide; otherwise choose o=m+((t_1−t_2)/(2t_1))(a_1−m). Then ||a_1−o||₁=(t_1+t_2)/2 and ||a_j−o||₁≤t_j+(t_1−t_2)/2≤D_0/2 for j=2,3. Hence common radius≤D/2. This works in either normalization, also beyond the source's ordinary question.

For even and odd larger k, we provide exact finite configurations. Enumerate all k! permutations π of a base sign vector w∈{−1,0,1}^k. Treat repetitions of coordinate columns as distinct coordinates (not as repeated points). Define v_j=(w_{π(j)})_π ∈ℓ₁^{N}, N=k!. Construct Q_i as the vectors v_j supported in their own disjoint copies of these N coordinates, i=1,...,r. Let L=||v_j||₁, independent of j by symmetry, and let D_0=||v_j−v_l||₁, also independent of distinct j,l. All vectors are distinct because D_0>0.

For even k choose k/2 entries of w equal +1 and k/2 equal −1. Then L=N. For any distinct rows j,l, a uniformly random permutation selects two different positions uniformly, giving probability of differing signs k/[2(k−1)]. Thus D_0=Nk/(k−1).

For odd k choose (k−1)/2 entries +1, (k−1)/2 entries −1, and one 0. Then L=N(k−1)/k. Put t=(k−1)/2. The sum of absolute differences |w_a−w_b| over unordered distinct positions is 2t²+2t=(k²−1)/2. Dividing by binom(k,2) gives D_0/N=(k+1)/k. This also covers k=3, where the ratio is 1/2.

In both constructions, each coordinate of the k vectors sums to zero, and their values belong to {−1,0,1}. For any rainbow partition encoded by σ_i, define a continuous linear functional g_j on ℓ₁ by using the coefficient vector v_{σ_i(j)} on block i and zero on unused coordinates. All coefficients have magnitude≤1. On each chosen vector q_{i,σ_i(j)}, the functional evaluates to ∑_π v_{σ_i(j),π}²=L, so on every convex hull point of P_j it still equals L. Meanwhile ∑_j g_j=0 because each block's chosen coefficient vectors exhaust the k rows whose coordinate sum is zero. Thus whenever a ball radius R and center o intersects every hull at y_j, we have R≥g_j(y_j−o)=L−g_j(o). Average over j to obtain R≥L, regardless of the ambient center or convex coefficients. This is sharp for the test configuration by center 0.

Since D=D_0, these bounds give normalized radius L/D_0=(k−1)/k if k even, and (k−1)/(k+1) if k odd. The universal upper bound proves exact equality for even k. The odd k lower is strictly larger than 1/2 exactly when k>3. Together with the exact k=2,3 and ℓ∞ conclusions, the equality question in Open Problem 27 is completely decided for all k,r. We leave the precise odd k≥5 ℓ₁ radius open. For this disjoint-block construction the inter-color diameter is 2L, so it yields only 1/2 for that normalization; no stronger general ℓ₁ inter-color claim is made.

## Corollary 3. Negative answer to survey Open Problem 23

For r=1, R_c(ℓ₂,k,1)=sqrt((k−1)/(2k)) by classical Jung's theorem (survey §3.1). For k≥3 this is strictly greater than 1/2=R_c(ℓ∞,k,1). Thus it is false that every infinite-dimensional Banach space has ordinary colorful radius at least the Hilbert radius, as asked in Open Problem 23. No claim is made that the inequality fails for all r≥2. In fact the newer sharp Euclidean result in arXiv:2408.05814v3 shows the Hilbert radius equals sqrt((k−1)/(2kr)), and for r≥2 this is less than 1/2. The newer exact Hilbert theorem is fully credited.

## Theorem 4. The Tverberg properties characterize nontrivial type (Conjecture 6.3)

For a real Banach space X and fixed k≥2, set A_r=R_c(X,k,r) and B_r=R'_c(X,k,r), latter for r≥2. The ordinary (respectively inter-diameter) Tverberg property means A_r→0 (respectively B_r→0) for every fixed k≥2. The following are equivalent:

(a) X has the ordinary Tverberg property.
(b) X has the inter-diameter Tverberg property.
(c) X has Rademacher type p for some p>1.

In fact for an infinite-dimensional X with type index p_X=sup{p∈[1,2]: X has type p} and every fixed k≥2, both normalized radii obey

    A_r,B_r ≥ (1/2) r^{1/p_X−1},

in their respective ranges. For every p>1 at which X has type p, with constant T_p in the L¹ Rademacher inequality, both obey

    A_r ≤ 2k T_p r^{1/p−1},
    B_r ≤ 4k T_p r^{1/p−1}.

(The prefactors are not claimed sharp.) Consequently, if X is infinite dimensional, the limiting logarithmic exponents satisfy

    lim_{r→∞} [−log A_r / log r] =
    lim_{r→∞} [−log B_r / log r] = 1 − 1/p_X.

When X has type at p_X>1, both have order Θ_{X,k}(r^{1/p_X−1}). When p_X=1, both are bounded below by 1/2 uniformly, hence the exponent is zero. The exact-log-exponent conclusion is not asserted for finite-dimensional spaces.

Proof of type upper implication. Assume X has type p>1, so for deterministic u_1,...,u_r,

    E_ε ||∑ ε_i u_i|| ≤ T_p (∑||u_i||^p)^{1/p}

for independent uniform signs. This is the L¹ Rademacher type convention of the follow-up source. Choose independent uniform permutations of each color to form a random rainbow partition. Fix one group j; its chosen q_{ij} are independent uniform color points. Let c_i be the centroid of Q_i, o=(1/r)∑ c_i, and Y_i=q_{ij}−c_i. These are independent, mean-zero and ||Y_i||≤D by the triangle inequality. An independent copy Y_i' gives, by conditional Jensen,

    E||∑Y_i|| ≤ E||∑(Y_i−Y_i')||.

Differences are independent symmetric, hence unchanged by independent signs. Condition on the differences and apply type p, using their norms≤2D, to bound the right side by 2T_p D r^{1/p}. Therefore each centroid z_j obeys E||z_j−o||≤2T_p D r^{1/p−1}. The sum of the k expected distances is at most 2kT_p D r^{1/p−1}; some partition attains at most that sum, and its maximum individual distance is at most the sum. This proves A_r bound. For r≥2, any two points of the same color have distance at most 2D' through any point in another color, so D≤2D'; hence B_r bound. This elementary fixed-k proof is consistent with the stronger previously credited Ivanov theorem. Thus (c) implies (a),(b), including every finite-dimensional X (equivalence of norms with Euclidean gives type 2).

Proof of lower bound and necessity. Let X be infinite-dimensional and q=p_X. By Maurey–Pisier, for each fixed kr and ε>0 there is a real linear embedding T:ℓ_q^{kr}→X, normalized so

    ||x||_q ≤ ||T x||_X ≤ (1+ε)||x||_q.

Take kr distinct coordinate basis vectors in ℓ_q^{kr} in disjoint k-element color sets, and transport them linearly by T. Both diameters are ≤(1+ε)2^{1/q} (inter-color when r≥2). Two distinct rainbow hulls have disjoint coordinate supports of size r. Any points u,v in them are nonnegative coordinate vectors of mass one, hence by convexity or Hölder ∑u_l^q≥r^{1−q}, ∑v_l^q≥r^{1−q} (for q=1 these are equalities). Consequently

    ||T u−T v||_X ≥ ||u−v||_q ≥ 2^{1/q}r^{1/q−1}.

Any ball in X meeting both hulls has diameter at least this, so normalized radius≥r^{1/q−1}/[2(1+ε)]. This argument is independent of center location and does not require the almost-isometric copy to be complemented. Let ε↓0, taking the supremum over admissible configurations, to obtain the claimed lower for both normalizations. If there is no nontrivial type then q=1, and the uniform lower 1/2 rules out both properties. Thus either (a) or (b) implies (c) by contraposition. If considering complex Banach spaces, one can use the underlying real space since the convex hulls are over nonnegative real coefficients and the Rademacher type inequality is unchanged under realification.

For the logarithmic limits, when p_X>1 one can take any 1<p<p_X (type p then holds by monotonicity of ℓ_p norms and definition of supremum). Lower bound at q=p_X gives limsup of −log(radius)/log r ≤ 1−1/p_X; the upper at p gives liminf ≥ 1−1/p. Let p↑p_X. When p_X=1, the lower 1/2 and universal upper (k−1)/k give exponent 0 directly. No assumption that type at the supremum is attained is needed for the logarithmic assertion. This proves every part of the follow-up Conjecture 6.3 and gives an exact rate exponent.

## Priority gate and limitations

Direct GitHub default-branch queries on 2026-12-26 in blakestone-x/math: exact survey source ID 2506.13451, DOI 10.48550/arXiv.2506.13451, and exact title all returned zero; author/title keyword Polyanskii Tverberg returned only the top-level START-HERE.md, where the matches concern Roldán–Pensado alternating Tverberg and Balitskiy–Mitrofanov–Polyanskii Viterbo covers, not these questions. Follow-up ID 2408.05814 returned zero. These are duplicate screens, not a guarantee of priority. Conventional exact-source and phrase queries for Open Problems 23, 27, 29 and Conjecture 6.3 returned the survey, its discussion and follow-up; no exact result found. As of that check, priority remains provisional; no exhaustive specialized archive screening is claimed.

The later Barabanshchikova–Ivanov–Polyanskii v3 is essential prior context: it solves the optimal ordinary Hilbert-space colorful radius and already proves inter-diameter ℓ∞ exact 1/2 in Theorem 6.4, while explicitly posing Conjecture 6.3. These are not counted as our new results. The main new-to-this-note contributions are the simultaneous explicit extremizer across Banach spaces, exact/qualitative ℓ₁ classification at 1/2, ordinary ℓ∞ conclusion, survey comparison counterexample, and direct derivation of the type characterization and logarithmic exponent from classical finite representability. The first and second normalizations are kept distinct wherever lower bounds differ. No all-k odd exact ℓ₁ formula beyond k=3, no classification of all maximizing spaces, no other Tverberg survey open questions, and no priority relative to unpublished work are claimed.
