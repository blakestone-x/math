# Exact local additivity dichotomy and explicit faithful nonadditive quaternary Hamming frameworks

Internally audited theorem, 28 December 2026. Two independent cold mathematical audits and director reconstruction passed. Companion to the [finite local rigidity theorem](README.md). Silva Filho and Pegg arXiv:2609.13757v3, Remark 7; He WRS-P005062-v1 has the exact prior infinitesimal theorem. He WRS-P005063-v1 https://worldresearchstate.com/research/papers/WRS-P005063/v/1/ also previously establishes strict faithful crossing-free realizations in minimal dimension and generic translated-simplex recursion; credit also Horvat–Pisanski and source Theorem 2. The distinct new claims here are exact nonadditive branches and the disconnectedness of the faithful realization space, not existence of faithful realizations. No q≥5 claim.

## Statements

Let p be any indexed Minkowski-sum realization of H(d,4) in R³ as a sum of d centered regular unit tetrahedra X_i (d≥1). Then:

1. A neighborhood of p in the full equivalent-position space consists exclusively of additive configurations (translation plus independent orthogonal factor rotations) **if and only if** the centered unlabelled factor vertex sets are pairwise distinct. The forward implication for distinct sets was the preceding local cubic-obstruction theorem. Here we prove the converse by an actual explicit analytic mixed-motion branch at every coincident pair of tetra sets, including nonfaithful indexed configurations. The statement for d=1 is vacuous distinctness and follows simplex rigidity.
2. For every d≥2 there exist faithful nonadditive unit-distance realizations of H(d,4) in R³, meaning indexed positions all distinct and ||p(a)−p(b)||=1 exactly for graph edges. This is in contrast to the authors' planar ternary global structure theorem. The base d=2 realization is explicit in the field Q(√2,√3); an exact 120-pair verifier accompanies it. Higher d extension uses generic rotations of additional tetrahedra.
3. Hence for every d≥2, the space of faithful unit realizations in R³ is disconnected, even after identifying ambient isometries. Its additive subset is nonempty, relatively open by the preceding local theorem, relatively closed by the exact additive identities, and proper by the new witnesses. The proof does not count its components or describe all nonadditive configurations.

## 1. Exact analytic pair branch

Let a=1/(2√2). Take the standard centered unit tetra set

 X={a(ε_1,ε_2,ε_3): ε_i∈{−1,1}, ε_1 ε_2 ε_3=+1}.

Its four vertex norms are √3 a; any two vertices differ in two coordinates, so distance 2√2 a=1. For y∈R³ define the symmetric matrix S_y with zero diagonal and offdiagonal (S_y)_{ij}=y_k for mutually distinct i,j,k. Its action satisfies S_y x=S_x y for all x,y, directly by coordinate expansion. For y∈X, yy^T has diagonal a² and offdiagonal y_i y_j=a y_k, hence

 yy^T=a² I+a S_y.

For real θ put c=cosθ, s=sinθ, α=(1+2c)/3, β=(1−c)/(3a), γ=s/(√3 a). Define positions for the indexed product X×X by

 F_θ(x,y)=α(x+y)+β S_y x+γ(y×x).                          (1)

This satisfies all K_4 box K_4 edge lengths exactly for every θ. Fix y∈X. The coefficient matrix of x in (1) is

 αI+β S_y+γ[y]_×
 = cI+(1−c) yy^T/(3a²)+s[y]_×/(√3 a),

where [y]_× acts by cross product y×x. This is Rodrigues' rotation about the unit axis y/(√3 a) by angle θ, hence orthogonal. Fix x∈X. Using S_y x=S_x y and y×x=−x×y, the coefficient matrix of y is the analogous rotation about x/(√3 a) by angle −θ. Each complete simplex fiber therefore is congruent to the reference tetra irrespective of θ; all graph edges precisely unit length. No reliance on infinitesimal approximations to get this exact path.

At θ=0, α=1 and β=γ=0, so F_0(x,y)=x+y is the coincident-pair additive position. Its derivative at0 is (y×x)/(√3 a), exactly the additional alternating 3-form infinitesimal motion of the linear classification. For sufficiently small nonzero θ this path is nonadditive: its unique multi-affine interpolation has the nonzero bilinear term β S_y x+γ(y×x). Indeed under exchanging x,y its symmetric part is β S_y x, antisymmetric part γ(y×x), and γ≠0 when θ sufficiently small nonzero. A bilinear polynomial could not be hidden in singleton terms on X×X because tetra vertices affinely span and tensor interpolation is unique. Equivalently additivity would imply all rectangle mixed differences vanish, which this nonzero bilinear term cannot satisfy on the spanning differences.

For coincident tetra sets in an arbitrary original additive configuration, apply a common orthogonal change of physical coordinates to map the two equal unlabelled sets to X, relabel the pair indices accordingly, use (1), then map back and add the untouched coordinate-factor positions. This exactly preserves all product edges, passes through the original position, and remains nonadditive for arbitrarily small nonzero θ (mixed differences on the chosen pair unchanged by adding independent other factors). Thus any equal pair prohibits an exclusively additive neighborhood. Combining with the preceding local theorem proves the stated iff, with no genericity. Nonfaithful additive collisions at coincident sets are permitted in this indexed equivalent-position theorem.

## 2. Explicit faithful nonadditive pair witness

Take c=3/5,s=4/5 in (1). For x=y=aε, the symmetric term satisfies S_x x=2a x and cross term zero, giving

 F_θ(x,x)=2(2+c)x/3.

For distinct x=aε,y=aη, the signs differ in exactly two slots. Then S_y x=−a(x+y) and

 F_θ(x,y)=c(x+y)+γ(y×x).

Scale all positions by 15/a for exact verification (this is only checker coordinates; actual unit drawing is F_θ). Write X_a's four sign triples as rows of

 E=((1,1,1),(1,−1,−1),(−1,1,−1),(−1,−1,1)).

For tuple (i,j), scaled position Z_{ij}=15F_θ(a E_i,a E_j)/a is

 Z_{ii}=26 E_i,
 Z_{ij}=9(E_i+E_j)+4√3(E_j×E_i)    for i≠j.               (2)

This follows from c=3/5, γ=4/(5√3 a), α−aβ=c. The latter has one ordinary coordinate ±18, two radical coordinates ±8√3, with signs fixed by cross product. Since a²=1/8, actual squared distance1 corresponds to scaled squared distance (15/a)²=1800. Write each scaled coordinate as A+B√3 with integers A,B. For two distinct tuples, let (ΔA_k,ΔB_k) be coordinate difference integers. Its squared distance is u+v√3, with

 u=Σ_k (ΔA_k²+3ΔB_k²),  v=2Σ_k ΔA_k ΔB_k.

By irrationality of √3, distance1 before scaling iff u=1800 and v=0. Coincidence iff u=v=0 (or equivalently u=0, since u nonnegative exact sum). The attached standalone JavaScript verifier computes (2) directly with integer arithmetic and checks all C(16,2)=120 unordered tuple pairs. It reports exactly 48 adjacent pairs satisfying u=1800,v=0, 72 nonadjacent pairs all different from that value, and zero coincidences. No numerical tolerances. This matches the 16 vertices, degree6, 48 edges of H(2,4). Thus (1) at these parameters gives a genuine faithful unit-distance realization. It is nonadditive because mixed bilinear coefficient is nonzero as above. All actual coordinates belong to Q(√2,√3).

Independently of this one explicit parameter, the branch (1) is faithful for arbitrarily small θ≠0: the finitely many nonedge squared-distance-minus-one and unequal-pair squared-distance functions are real analytic in θ and nonzero at the witness θ=arctan(4/3) (first quadrant), hence not identically zero. Their zeros are isolated on an open interval about0; shrinking a neighborhood of0 excludes every other zero for each of the finitely many functions, even when value at0 vanishes. All edge constraints hold identically. Thus the branch through the degenerate additive pair immediately gives faithful nonadditive configurations. Their limit at θ=0 is nonfaithful, consistent with the prior no-local-escape theorem at faithful additive configurations.

## 3. Higher d faithful witnesses and disconnectedness

We use the elementary generic Minkowski-product faithfulness transfer. Suppose finitely many indexed unit-distance graphs have faithful placements p_i in R³. Form their Cartesian-product positions Σ U_i p_i(v_i), U_i∈SO(3) independent variable rotations. Edges differing only in one factor preserve unit lengths. For a pair of distinct tuples differing in exactly one factor, their positional difference is a rotation of that factor difference, so no collision or accidental edge by its faithfulness. For tuples differing in at least two factors, the difference is a sum of at least two nonzero vectors, each independently rotated. Its squared norm is a real-analytic function of all U_i on the connected product of rotation groups. It is not constant: choose all but one summand aligned in one direction so their sum W is nonzero; rotate the last nonzero vector parallel and antiparallel to W to give different norms. In particular this function is neither identically0 nor identically1. Each zero-distance or unit-distance accidental equation is a proper real-analytic zero set, empty interior (and measure zero via analytic local charts). The finitely many such conditions may be avoided simultaneously; for instance the intersection of their open dense complements is nonempty. This proves faithful generic transfer. No assumption on nonedge lengths beyond not 0 or 1 originally.

Apply this to the explicit 16-vertex nonadditive placement for two coordinates, and d−2 additional regular tetrahedra. The resulting placement is faithful for some (indeed generic) rotations by transfer. The mixed coefficient in the first two coordinates remains nonzero after ambient rotation of the pair placement and adding the independent remaining factor vectors, so the result is nonadditive relative to the Hamming tuple coordinates. This proves faithful nonadditive realizations for all d≥2. The same transfer with only individual tetra factors gives a nonempty faithful additive subset for every d.

For any indexed position on H(d,4), being additive relative to the d tuple coordinates is closed: exactly equivalent to all pairwise mixed rectangle differences (of any two coordinates with all other coordinates fixed) vanishing. To see sufficiency, choose a base tuple. Its first-coordinate differences are unaffected by changing any other coordinate because their mixed differences vanish; telescoping over coordinates expresses the position as a constant plus the sum of individual factor difference functions. Necessity immediate. Alternatively these identities are finite linear equalities on the position array. For equivalent positions, each single factor function must form a regular unit tetra, so closed additive identities coincide with the earlier geometric additive class.

At any faithful additive realization, all centered factor tetra sets are pairwise distinct (otherwise coordinate swap yields collision), and preceding local theorem gives a neighborhood of exclusively additive equivalent positions. Therefore the additive subset is both relatively closed and relatively open within the full faithful unit-realization space. It is nonempty and proper by the constructions above, so the faithful space is disconnected. These sets are invariant under common ambient Euclidean isometries because mixed differences transform linearly; hence after quotient by ambient isometries their images remain complementary nonempty relatively open-and-closed subsets, and disconnectedness survives. We do not assert how many connected components each class has. Our distinction is for the named tuple coordinate factors; ordinary coordinate permutations and per-factor relabelings also preserve the additive identities.

## Prior and scope

Direct primary Silva Filho and Pegg latest v3 Theorem5 and §11 explicitly classify faithful *planar ternary* positions as additive; the new counterexamples are quaternary in the minimal ambient dimension3, not contradicting his planar theorem. Latest Remark7 concerns higher-alphabet infinitesimal rank; no separate source conjecture is attributed for the finite statement. The preceding two new theorem candidates explain exact tangent-versus-finite distinctions. Conventional targeted searches on Hamming tetra Minkowski nonadditive, Rodrigues rotation pair construction, and finite mixed motions returned general rigidity references rather than this exact branch. Direct specialty registry gate completed on 28 December 2026, including the two related He results credited above. No matching nonlinear result located. Standard Rodrigues rotations, affine interpolation and finite algebraic checks credited as standard. No external acceptance or novelty certainty, no q≥5 or all-equivalent-global classification. 

[Lean formalization of the actual 16-point real witness and all-angle unit-edge branch](Actual-Quaternary-Witness-Lean/README.md), 25 declarations independently replayed. Generic higher-dimensional and local classification arguments remain prose.
