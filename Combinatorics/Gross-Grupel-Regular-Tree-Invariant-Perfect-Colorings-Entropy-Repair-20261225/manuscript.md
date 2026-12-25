# Invariant prescribed-neighbor colorings of regular trees: complete detailed-balance classification and a correction to the covering-entropy estimate

Reviewed mathematical manuscript, December 25, 2026; two independent internal mathematical audits passed. The existence and uniqueness classification answers Gross–Grupel's Question 5.4 and extends it to arbitrary finite neighbor-count matrices. The non-typicality/weak-FIID obstruction for connected prescribed matrices is prior Backhausz–Szegedy; we credit it, give an actual counterexample to their displayed entropy bound in Lemma 4.3(a), and show a corrected bound and extension to arbitrary matrices with nondegenerate marginal. No first claim of the prior obstruction, standard entropy inequalities, spectral theorem or external verification.

## 1. Definitions and exact statements

Let T_d be the infinite connected d-regular tree, d≥2 (d=2 is the doubly infinite path). Let S={1,...,q} be a finite palette. For a matrix M of nonnegative integers with each row sum d, say that a coloring X of the vertices satisfies the prescribed-neighbor rule if for every vertex v of color i, exactly M_(ij) of its d neighbors have color j, for all j. This is often called a perfect coloring, equitable partition, or the 'covering' rule of Backhausz–Szegedy [2, Definition4.3], not necessarily a proper coloring in the chromatic sense. A coloring law is invariant if invariant under every graph automorphism of T_d.

Renan Gross and Uri Grupel, *Indistinguishable sceneries on the Boolean hypercube*, Combinatorics, Probability and Computing 28(1) (2019),46–60, DOI10.1017/S0963548318000305, arXiv:1701.07667v1, §5.2 Question5.4 (physical PDF p10), ask for an invariant probability measure on locally p-biased colorings of the regular tree. Their definition means exactly b=dp neighbors of each vertex have color one, independent of its own color, and they already explain recursively building a rooted coloring. We answer existence, uniqueness and more.

**Theorem 1.** Invariant laws on prescribed-neighbor colorings of T_d with matrix M are in bijection with probability vectors π on S satisfying

    π_i M_(ij) = π_j M_(ji)          for all i,j.             (1)

For every such π there is exactly one invariant law with root marginal π. It has the explicit rooted sampling rule described in §2. The set of invariant laws is a simplex (possibly empty) whose extreme points are indexed by closed irreducible communicating classes in the directed support of M having reversible normalized row transition matrix M/d. These laws are ergodic under the full automorphism group.

In particular for b∈{0,...,d} there is a unique invariant locally b/d-biased binary coloring law, root Bernoulli(b/d), neighboring spins independent. For local stability, exactly b neighbors retain a vertex's color, the unique invariant binary law when b<d has root uniform, neighboring spins matching with probability b/d; when b=d arbitrary mixtures of the two constant colorings are the only invariant laws. Noninteger dp is impossible. This answers Question5.4 fully in its tree scope.

**Theorem 2 (entropy repair and extension).** Fix d≥3, q≥2, and η>0. There is a positive δ=δ(d,q,η) such that, for every integer row-sum-d matrix M, any Aut(T_d)-invariant S-valued law in the weak closure of factor-of-iid laws whose root marginal π has max_i π_i≤1−η must violate the prescribed rule at the root with probability at least δ. The same holds for typical processes in the sense of [2]. An explicit bound is given in §4. This is not claimed for d=2; in d=2 every invariant finite-color law is a weak limit of factor-of-iid laws, while no nontrivial exact prescribed-neighbor law is itself a factor of iid (the latter follows from [3], as credited below).

Backhausz–Szegedy already prove the weak-closure/typicality obstruction and positive error threshold for connected M in [2, Proposition4.2, Lemma4.3 and Theorem6]. Our extension permits arbitrary, including disconnected or nonsymmetric, M by imposing nondegenerate root marginal, and repairs an incorrect displayed entropy estimate in their Lemma4.3(a): their bound ε log q must include a binary-entropy term in general. We give an invariant binary counterexample even for connected M and an explicit replacement yielding the intended positive-threshold consequence. The original no-typicality conclusion under connected nontrivial M remains valid by this repair.

## 2. Exact all-matrix invariant law

Necessity of (1) follows by invariance under graph automorphisms swapping the endpoints of an edge uv. Conditional on X_u=i, its neighbors are exchangeable under the root stabilizer, and exactly M_(ij) have color j. Thus P(X_u=i,X_v=j)=π_i M_(ij)/d. This is unchanged by reversing uv, yielding (1). In particular if π_i>0 and M_(ij)>0, then π_j>0 and M_(ji)>0. Hence the positive support is closed under all outgoing edges and each used edge has positive reverse count. Diagonal entries are harmless.

Conversely given π satisfying (1), choose a root o and sample its color with distribution π. Conditional on root color i, assign colors of its d distinct neighbors uniformly among the assignments having counts M_(ij). Proceed recursively outward. At each nonroot vertex of color i with parent of color j, assign colors of its d−1 children uniformly among assignments having counts M_(ik)−1_{k=j}, independently of other such assignments once parent and vertex colors are known. The transition i←j occurred only if M_(ji)>0 and π_j>0, so (1) ensures M_(ij)>0; hence all counts nonnegative and sum d−1. Each assignment has a finite nonempty set of possible permutations, and independent choices on countably many vertices give a well-defined random coloring. Every vertex satisfies rule exactly, since its children plus its known parent realize the full row.

The rooted construction is invariant under all root-preserving automorphisms: each child list is a uniformly random multiset permutation and independent branch randomizations use no distinguishing child order. To show re-root consistency at an edge ou, its endpoint colors (i,j) have distribution π_i M_(ij)/d. Given the pair (i,j), the remaining neighbors of o are uniformly assigned the row with one j removed, by conditioning on that designated neighbor. On u's side the generation rule starts with its row with one i removed. Conditional on (i,j), all assignments in the two sides are independent and outward recursive; each side has exactly the same rule as an edge-rooted construction. By (1) the endpoint law is symmetric under swapping i,j. Therefore the entire coloring distribution is unchanged by moving root across ou, and agrees with the construction starting at u. Iterating along paths gives root-independent law. Given any automorphism, transported construction is the construction rooted at the image of o, so invariance under the full group follows.

For uniqueness, fix color i with π_i>0. Any restrictions to a complete rooted ball of radius R of globally valid colorings with that root color are in one orbit under root-preserving tree automorphisms. Indeed map the children of the root matching colors (counts agree); at each succeeding pair of matched vertices with same own/parent colors, the children have the same residual color counts, so one may match them by color. Recurse until depth R, or indefinitely if desired; an arbitrary extension of bijections of the remaining regular subtrees gives a tree automorphism. Thus the root-stabilizer-invariant conditional law on the finite set of ball patterns must be uniform. The construction has precisely this invariance; all such finite distributions determined by π are consequently unique. No ergodicity assumption required.

For the simplex statement let P=M/d, a finite Markov transition matrix. Detailed balance entails stationarity since summing (1) over i gives Σ_i π_i M_(ij)=π_j d. A stationary law on finite Markov chain is a mixture of stationary probabilities of closed irreducible classes (transient states have zero mass). On each class receiving positive mass, its unique stationary law must satisfy detailed balance; conversely every convex mixture of these reversible class laws does. This can also be seen directly by symmetric positive-support edges and ratio π_j/π_i=M_(ij)/M_(ji) along each positive edge, with consistency iff every cycle ratio product is one. Hence those vertices of the finite-dimensional simplex correspond by the affine law bijection to extreme invariant measures. Extremality is equivalent to ergodicity for invariant probability measures: a nontrivial invariant event gives nontrivial decomposition into conditioned laws; conversely invariant Radon–Nikodym densities are constant under ergodicity. Thus the described extreme laws are ergodic. Explicit deterministic tests of each closed class's reversibility can use rational cycle products.

For locally biased binary colors 0,1, rows M=(d−b,b) independent of root color; (1) implies π_1=b/d, including b=0,d forces constant. The pair law π_iM_(ij)/d=π_iπ_j. This existence and uniqueness strengthen the prior rooted construction in [1]. For locally stable rule rows (b,d−b) and (d−b,b) in color order (0,1), if b<d reverse-count balance requires π=(1/2,1/2); if b=d all edges monochromatic, connected tree only constant colorings, with arbitrary root mixture.

## 3. Exact error in the prior entropy bound

Use natural logarithms for all entropies. Let X denote root color and Y_1,...,Y_d ordered neighbor colors; let C be the full star, C' the star with Y_d removed. Write A for the event of exact prescribed-neighbor rule at the root, ε=P(A^c). On A the missing color Y_d is determined by X,Y_1,...,Y_(d−1), because its required multiplicity is the one still missing from the row of M. Hence the valid conditional entropy calculation is

    H(Y_d | X,Y_1,...,Y_(d−1))
      ≤ H(1_A | X,Y_1,...,Y_(d−1))
          + H(Y_d | X,Y_1,...,Y_(d−1),1_A)
      ≤ h_2(ε)+ε log q,                                      (2)

where h_2(ε)=−ε log ε−(1−ε)log(1−ε). The first entropy term cannot generally be dropped: A depends on Y_d and need not be determined by C'.

Backhausz–Szegedy [2, Lemma4.3(a), physical PDF p27] instead asserts the smaller bound ε log |S| for an invariant process (not just a typical process), for connected prescribed matrix M. Its derivation expands the entropy of C' as if A were determined by C', dropping H(A|C'). The asserted smaller bound is false even for q=2 and connected M. Here is an invariant counterexample.

Take the proper binary coloring of T_d with global phase chosen uniformly between the two bipartitions. This gives an Aut(T_d)-invariant law because any automorphism either preserves or swaps the two parity classes. Independently at each vertex flip its color with probability t∈(0,1/2), forming the observed spins. The result is still fully invariant. Let M have offdiagonal entries d and diagonal zero (connected, locally stable b=0). Its root marginal is uniform. On a star with no noise flips all edges are proper, so the defect ε is at most (d+1)t by the union bound. More precisely the star satisfies M iff all d+1 flip indicators agree, giving ε=1−(1−t)^(d+1)−t^(d+1)>0. Conditioned on the global base phase and the observed colors in C', the missing vertex's independent flip still has entropy exactly h_2(t). Conditioning reduces entropy, so

    H(C)−H(C') = H(Y_d | C') ≥ H(Y_d | C',base phase)=h_2(t).

For sufficiently small t, h_2(t)> (d+1)t log 2 ≥ ε log 2, since h_2(t)/t→∞. Thus Lemma4.3(a)'s literal bound fails under all its assumptions. The correction (2) has the right order in this example. We do not claim that the underlying positive defect conclusion fails: replace the erroneous bound by (2), both terms of which tend to zero with ε, and the intended qualitative obstruction follows; the numerical error threshold depending on their formula must be adjusted accordingly.

## 4. Uniform all-matrix entropy obstruction with explicit defect bound

The star-edge entropy inequality for typical processes on T_d, and hence for factors of iid and their weak limits, is

    H(C) ≥ (d/2) H(X,Y_1).                                  (3)

This is Backhausz–Szegedy [2, Theorem4], also recorded as equation(2) in Backhausz–Gerencsér–Harangi [4]. The latter explicitly states the FIID version. Finite-color entropy continuous in finite local marginals extends it to weak limits. We derive the following direct consequence with explicit constants for arbitrary row-sum-d M and a nondegenerate color marginal, including matrices outside the connected setting of [2, Lemma4.3]. The general entropy machinery and rigid-process obstruction are prior.

Let I=I(X;Y_1) and J=I(Y_1;Y_2|X), nonnegative, and b_ε=h_2(ε)+ε log q. All ordered leaves exchangeable given X by invariance and all marginals equal π. By conditional entropy subadditivity, for d≥3,

    H(C') ≤ H(π)+(d−1)H(Y_1|X)−J.

The inequality includes the first two retained leaves jointly and bounds the remaining d−3 retained leaves separately given X. Combining (2), (3) and the edge identity H(X,Y_1)=H(π)+H(Y_1|X) gives

    (d/2−1) I + J ≤ b_ε.                                   (4)

In the exact case ε=0, I=J=0. Thus two adjacent colors independent, i.e. for every i in positive support row M_(i,·)/d equals π. Conditional on X=i, neighbor colors form a uniformly random permutation of the corresponding multiset (exchangeability). For any t with 0<π_t<1, the conditional probability of two specified neighbors both t is M_(it)(M_(it)−1)/(d(d−1))<π_t², contradicting conditional independence J=0. Therefore any nondegenerate exact law fails (3). This is also an elementary instance of the rigid-process criterion [2, Proposition4.2], not a new general obstruction under connected M.

To obtain an explicit uniform positive defect, a useful prior consequence of (3), [2, Proposition4.1], is the bound on total correlation of C' relative to independent marginals. For completeness write D=relative entropy of law(C') versus product π on its d vertices, so D=dH(π)−H(C'). If the conditional missing entropy satisfies H(C)−H(C')≤b_ε, then (3) gives

    H(C') ≥ (d/2)(2H(π)−I)−b_ε,
    D ≤ (d/2) I+b_ε ≤ [2(d−1)/(d−2)] b_ε,

using (4), or just that inequality with J omitted. Pinsker's inequality in natural logarithms gives

    TV(law(C'), π^⊗d) ≤ sqrt((d−1)/(d−2) b_ε).             (5)

Now let max_i π_i≤1−η. Choose root color s with π_s≥1/q. There exist two distinct colors t_1,t_2 each having probability at least u=min(1/q,η/(q−1)): the maximizer of π qualifies, and the other colors collectively have mass≥η so another qualifies. At least one of t_1,t_2, say t, has M_(st)≤floor(d/2)≤d−2, since row sum d and d≥3. The event X=s and all d−1 retained leaves equal t is incompatible with validity A. Its probability under actual partial star law is at most ε, whereas under product π it is at least

    c_0=(1/q) u^(d−1)>0.

Thus (5) implies the necessary condition

    max(c_0−ε,0) ≤ sqrt((d−1)/(d−2) [h_2(ε)+ε log q]).     (6)

This explicit inequality is uniform over all finite q-color matrices of row sum d; it makes no connectivity or lower bound on each individual color mass assumption, only the nonconcentration of π. For example choose δ>0 so small that δ≤min(c_0/2,1/2) and h_2(δ)+δ log q < ((d−2)/(d−1)) c_0²/4. The scalar function h_2(ε)+εlog q increases on [0,1/2]. Then ε≤δ is impossible by (6); such δ always exists by continuity at zero. This proves Theorem2. If η>1−1/q the marginal restriction is impossible and statement vacuous. If η=0 it is false for matrices with a monochromatic closed row, which is why that condition is explicit.

In the connected nontrivial case treated by [2] one may also obtain their positive-threshold conclusion by retaining their positive marginal argument as ε→0 and substituting b_ε instead of ε log q into their Proposition4.1. Their Theorem6 already uses the typical-process/random-graph correspondence to derive lower defect bounds on random regular graphs. We claim only the entropy repair and all-matrix nondegenerate extension, not first discovery of the connected-covering obstruction or the general random graph correspondence.

## 5. The degree-two boundary and the spectral prior

For d=2 the tree is a line. Every Aut(Z)-invariant finite-color law ν (not only prescribed-neighbor laws) is a weak limit of Aut(Z)-factors of iid. An elementary marker construction gives this. Put independent iid Bernoulli(ρ) markers on Z, with ρ>0, and separate iid continuous priority and sampling seeds at each vertex; these can be encoded by independent coordinates of one uniform label. Almost surely markers exist infinitely in both directions, with finite gaps. Between successive markers orient the finite interval by comparing the two markers' priorities (ties null); from the independent sampling seed at the marker chosen as its oriented start, sample a full bi-infinite template of law ν. Such sampling from a single independent uniform seed exists on the standard Borel configuration space; equivalently sample just a finite block via its finite marginal. Color the interior of the interval by the template indexed starting at that marker and proceeding in its chosen orientation. Marker colors themselves may be any fixed palette element. The rule is automorphism-equivariant because markers, priorities and oriented sampling all are transported under translations/reflections; it uses only finitely distant markers almost surely.

For every finite radius R around zero, probability of a marker in that ball is at most (2R+1)ρ; otherwise the whole ball lies in a single marker interval. Conditioned on all markers and priorities, its template samples from ν independently of orientation and locations; translation and reflection invariance make its distribution on this ball exactly ν's respective marginal. Therefore total variation error for that ball ≤(2R+1)ρ→0. This proves weak approximation by factors of iid; if finite-radius block factors are required, truncate marker searches at a radius tending to infinity after fixing ρ, using a default color when endpoints unavailable. Probability of truncation on each fixed finite ball tends zero, so block factor approximation also holds in the weak sense. This is the usual amenable sparse-marker approximation; no novelty for the general amenable phenomenon.

Nontrivial exact prescribed-neighbor laws are not themselves factors of iid even for d=2 (or d≥3). This follows directly from the spectral-measure prior of Backhausz–Virág [3]: the centered single-site process of any square-integrable factor of iid on a vertex-transitive graph has spectral measure absolutely continuous relative to the graph's spectral measure. On T_d d≥2 the adjacency spectral measure has no atoms (classical regular-tree/Kesten density, for the line simply Fourier pushforward of uniform angle). For any invariant exact prescribed law with nondegenerate π, restrict M to positive support. Detailed balance makes M self-adjoint for the inner product weighted by π; the constant function is an eigenvector with eigenvalue d. The orthogonal complement is invariant and nonzero. Choose a nonzero centered real eigenfunction h with eigenvalue λ. Then the random real field F(v)=h(X_v) is centered, positive variance, and obeys adjacency eigenvector equation Σ_(u∼v)F(u)=λF(v) almost surely by the neighbor counts. Its spectral measure is a nonzero atom at λ (for instance the variance of (A−λ)F is zero, so ∫(x−λ)^2 dσ=0). This contradicts the prior absolute continuity if F were a factor of iid. The eigenfunction argument includes reducible support; if λ=d, random constant phase still has an atom and cannot be an exact factor. We explicitly credit [3] for this stronger general spectral result; our application is a corollary, not a new spectral theorem.

## 6. Prior scope and source locators

[1] R. Gross, U. Grupel, *Indistinguishable sceneries on the Boolean hypercube*, CPC 28(1),46–60 (2019), DOI10.1017/S0963548318000305, https://arxiv.org/pdf/1701.07667v1 , Question5.4 physical PDF p10. Existing rooted greedy construction and statement all rooted-color-type restrictions are combinatorially isomorphic are credited.

[2] A. Backhausz, B. Szegedy, *On large girth regular graphs and random processes on trees*, Random Structures Algorithms (2018), DOI10.1002/rsa.20769, https://arxiv.org/pdf/1406.4420 . Theorem4 (physical pp22–23), Proposition4.1 (pp25–26), Proposition4.2 (p26), Definition4.3, Lemma4.3(a)–(d) (pp27–28), Theorem6 (p29) directly checked. Their connected-covering non-typicality and lower defect result predate this work; Lemma4.3(a)'s entropy bound is corrected, and quantitative arbitrary-matrix theorem explicitly builds on their prior.

[3] A. Backhausz, B. Virág, *Spectral measures of factor of i.i.d. processes on vertex-transitive graphs*, Ann. Inst. Henri Poincaré Probab. Statist. 53 (2017), https://arxiv.org/abs/1505.07412 . Absolute continuity theorem and consequent no exact pure point eigenfield FIID on the tree are prior in substance; §5 applies them.

[4] A. Backhausz, B. Gerencsér, V. Harangi, *Entropy inequalities for factors of IID*, Groups Geom. Dyn. 13 (2019), https://arxiv.org/pdf/1706.04937v2 , physical p2 eq(2) restates [2]'s prior star-edge inequality.

The lattice Z^n question 5.7 in [1] already has the complete answer in van Hintum, *Biased partitions of Z^n*, arXiv:1805.05283; no claim on that question. The present manuscript addresses tree Question5.4, explicit invariant-law uniqueness, general prescribed matrices and the entropy bound correction. Question5.10 arbitrary finite generators on Z has a matching prior: Zixuan He, WRS-P009442-v1, December 14, 2026 (https://worldresearchstate.com/research/papers/WRS-P009442/v/1/); we claim no new resolution of it. Internal exact source identifier query in the existing repository returned zero. Conventional exact source/author locally biased tree invariant law and perfect-coloring queries found [1] and the strong prior [2]–[4], not a matching invariant detailed-balance classification or correction to Lemma4.3(a). Independent direct WRS screening (12,447 works) returned only the integer and cube papers P009442 and P009441 for the exact source identifier 1701.07667; targeted queries for Gross–Grupel locally biased tree invariant law and Backhausz–Szegedy entropy repair returned no matching work. This is a provisional priority check, not proof of novelty. No formal or human expert review.

## 7. Verification provenance

This revision changes status and attribution only, retaining the complete mathematical text from the exact 22,428-byte candidate SHA-256 c006e949fc3b1694f16cbef460657412c6f2d5239da0a022794819ba6b546659. Two independent internal (AI) mathematical audits passed: Recovery4 (7,896 bytes, SHA-256 b7c60bd0b2cfae2501fb7ff2bfc3b8ec3c33478ac517702eb162866983346b14) and director (3,811 bytes). The accompanying receipts independently reconstruct detailed-balance uniqueness, all entropy inequalities, the correction counterexample and the line approximation. No external referee or formal checker has accepted this proof.

