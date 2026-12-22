# Exact polynomial-size finite realization of signed forest density profiles

December 22. Main theorem answers the general signed-tree inequality question posed by Behague–Crudele–Noel–Simbaqueba, *Sidorenko-type inequalities for pairs of trees* arXiv:2305.16542v2 §8 lines1028–1029, in a decision-theoretic sense. The authors ask whether their approach can extend to universal real-kernel comparisons; here we give an exact finite witness reduction and real-algebraic decidability, not a linear program or promised efficient algorithm. Extends all prior spider-specific signed comparisons.

## Theorem (finite signed forest realization, preserving operator norm, PSD and rank)

Fix a finite nonempty family of finite forests ℑ. Let N be the total number of vertices across these forests (or take N equal to the number of distinct rooted descendant tree types after choosing roots in their nonempty components, as refined below). For every bounded symmetric real measurable kernel U on [0,1]^2, there is a bounded symmetric real step kernel V with at most
\[
                 N(2N-1)
\]
positive-measure atoms, reproducing simultaneously exactly
\[
                 t(F,V)=t(F,U)\qquad(F\in\mathcal F).
\]
Empty forest densities equal 1 and may be ignored. More precisely choose a root in each tree component. Let n be the number of distinct isomorphism types of all rooted descendant subtrees in these rooted components, and k the number of these types occurring as a child subtree of some nonleaf descendant type. Put d=n+k. If the forest family has at least one vertex, the number of atoms can be at most d(d+1)/2≤n(2n−1)≤N(2N−1). The integral operator T_V can be chosen as an orthogonal compression of T_U transported isometrically, and extended by zero. Consequently
* ||T_V||_{op}≤||T_U||_{op};
* if T_U is positive semidefinite, so is T_V;
* rank(T_V)≤min(d, rank(T_U)), interpreting infinite rank in the natural way.
The kernel supremum norm and entrywise nonnegativity are NOT guaranteed to be preserved. This limitation is essential to the scope; comparisons universal over |U|≤1 which are homogeneous may use scaling later (not exact reproduction after scaling).

## Proof

Let T=T_U on real L²([0,1]). For every rooted descendant type τ, define F_τ(x) as the rooted homomorphism density with root fixed at x, integrating all other vertices; for leaf F_leaf=1. It is bounded, with |F_τ|≤||U||_∞^{e(τ)} (leaf convention). For every type τ that occurs as a child, define G_τ=T F_τ, also bounded. By Fubini and independence of descendant branches, for each type τ with multiset of child types c_1,…,c_j,
\[
             F_\tau(x)=\prod_{i=1}^j G_{c_i}(x)
\]
almost everywhere, including repeating identical child types and the empty product leaf. There are finitely many such equalities, so they hold together on a full-measure set. For component root type τ, its ordinary tree density is the mean of F_τ. Forest density is product over components.

Form joint vector X(x)∈R^d of all F and relevant G functions, with first coordinate constant F_leaf=1. They are bounded and measurable, so essential range K (support of their distribution, equivalently closure of values after discarding a suitable null set) is compact. Every point of K satisfies all the polynomial identities above and first coordinate 1, because these identities hold almost surely and define closed subsets. Let
\[
                 M=\int X(x)X(x)^\top\,dx.
\]
This symmetric Gram matrix is in the convex hull of the compact set {zzᵀ:z∈K}: pushforward probability distribution, barycenter, closed convex hull equals convex hull in finite dimension for compact K (or approximate by finite sums and compactness). The matrices lie in affine hyperplane M_11=1 inside symmetric d×d matrices, affine dimension at most d(d+1)/2−1. Carathéodory's theorem therefore gives vectors z_1,…,z_s∈K and weights π_i≥0 summing to one, s≤d(d+1)/2, with M=Σ_i π_i z_i z_iᵀ. Discard zero weights; remaining π_i strictly positive, sum one. This is exact, not approximation.

On finite probability space A={1,…,s}, define compressed functions F'_τ(i),G'_τ(i) by corresponding coordinates of z_i. Their entire Gram matrix in weighted L²(A,π) equals the original. In particular F'_leaf=1 and all pointwise rooted product identities hold on every atom. Let W be the linear span of original F,G functions and W' the span of their compressed counterparts. Equal Gram matrices imply a well-defined linear isometry Q:W→W' taking each listed function to its compressed counterpart: any linear zero relation is detected by squared norm (same Gram), so all dependencies are preserved. Q is onto W' by definition. Dim W=dim W'≤d. It sends constant1 to constant1.

Let P_W be the orthogonal projection onto W and B=P_W T|_W, self-adjoint on W. For any child type τ, T F_τ=G_τ∈W, so B F_τ=G_τ exactly. Norm ||B||≤||T||; positivity if T PSD, and rank ≤rank T. Transport B to W' via Q, and extend by zero on W'^⊥ to a finite real self-adjoint L on L²(A,π). Then L F'_τ=G'_τ for each relevant child, with all norm, rank and PSD properties. This argument also handles linear dependencies and singular Gram matrices; no invertibility needed.

Identify weighted L²(A,π) with Euclidean R^s by mapping f to (√π_i f(i))_i. Let A_mat be the real symmetric matrix of L under this isometry. Define step kernel V(i,j)=(A_mat)_{ij}/√(π_i π_j) on intervals of those weights. It is finite bounded because all weights positive, symmetric, and has operator exactly L in the finite coordinate subspace and zero on orthogonal functions within intervals. (For a full interval function, only averages on atoms enter.) Thus claimed operator properties hold.

By induction on size of descendant subtree, its actual rooted density under V equals F'_τ on all atoms: leaf 1, and each child has actual density known by induction, edge integration L F'_child=G'_child, multiply to recover F'_τ by identities. For root means, Gram entry against constant1 preserved, so ∫F'_τ=∫F_τ. Thus each component density and hence each forest density reproduced exactly.

Finally k≤n−1: at least a rooted descendant type of largest vertex size cannot occur as a child of any type in the collection, since parent is strictly larger. Hence d≤2n−1 and bound. If only single-vertex components n=1,k=0 gives one atom, all densities constant1. If all forests empty, any one-atom zero kernel suffices. QED.

## Consequences: decidability and semialgebraic density profiles

For any fixed finite family of forests, its set of simultaneous homomorphism density vectors over all bounded symmetric real kernels is exactly the set from at most B=N(2N−1) atom weighted symmetric real matrices. Allow zero weights to pad every realization to exactly B atoms; zero-weight indices contribute nothing to finite homomorphism density polynomials (and conversely remove them if defining actual step kernel). Let weights a_i≥0, sum a_i=1, and real symmetric matrix entries U_ij. For any forest F,
\[
 t(F)=\sum_{f:V(F)\to[B]} \prod_{v\in V(F)} a_{f(v)} \prod_{vw\in E(F)} U_{f(v),f(w)}.
\]
This is a polynomial with integer coefficients. Thus the full unrestricted signed forest profile set is semialgebraic, by existential elimination of atom variables (Tarski–Seidenberg). In particular every universal polynomial inequality with rational or effectively algebraic coefficients in finitely many forest densities over real bounded symmetric kernels is algorithmically decidable via quantifier elimination in the real closed field of reals. Scope includes arbitrary pairs of trees' signed domination:
\[
              t(H)^{{e(T)}}\ge t(T)^{{e(H)}}.
\]
Its homogeneous comparison may restrict atom entries to [-1,1] even though exact realization did not preserve sup norm: scale V by positive constant at most 1/||V||∞ if necessary, both sides then acquire same positive factor c^{e(H)e(T)} and strict violation preserved. In fact for any graph-homogeneous polynomial (all monomials same sum of edge counts), global universal inequality equivalent to [-1,1] entry range. For nonhomogeneous inequalities universal over all bounded kernels the theorem still decides without entry bound, but we do NOT claim exact profile equality or decidability over a prescribed supnorm bound alone.

Strict counterexamples may be taken with rational atom weights and entries by density of rationals and continuity of finite polynomials, with exact simplex-preserving rational approximations and bounded [-1,1] if desired by previous scaling. Thus both decidability and fixed witness size, without complexity claim about practical elimination (number variables quadratic in B, expressions can be large). One could implement exact feasibility or proof by a complete real algebraic solver.

Operator restrictions: if considering only PSD bounded symmetric kernels, compression retains PSD, so same bound for exact profiles and universal decidability. If requiring operator norm ≤M (given nonnegative algebraic M), compression retains norm. Finite algebraic encoding: use extra variables s_i≥0 with s_i²=a_i, matrix C_ij=s_i U_ij s_j; PSD via nonnegative principal minors, op-norm bound via PSD of M I±C. Zero padding adds zero eigenvalues. Rank upper constraints via minors also retained by compression. No claim of entrywise sign preservation.

## Colored forest extension

For finitely many bounded symmetric real kernels U_c (real operator T_c), allow edges of input forests to bear colors c, density product uses that edge's kernel. Root each colored tree, list colored rooted descendant types F_τ and G_{c,τ}=T_c F_τ for every distinct color/child-type pair actually occurring. Each nonroot vertex occurrence contributes at most one such pair, so d≤2N−number_of_rooted_components (for N≥1), and same bound d(d+1)/2≤N(2N−1). Product identities use appropriate color G. Compress all functions simultaneously by Carathéodory and same isometry Q; for each c define transported self-adjoint compression of T_c to same span W, zero outside W'. Every relevant edge identity holds. Thus all colored forest density profiles exactly realized by a COMMON weighted atom partition with finite signed kernels per color, preserving per-kernel PSD, rank upper bound and operator norm. Decidability of polynomial comparisons over such colored forest profiles follows identically. Again, entrywise nonnegativity is not guaranteed.

## Prior-art gate and limitations

BCNS arXiv:2305.16542v2 §8 directly proposes comparing arbitrary symmetric real kernels by cross-powers and states their forest LP approach is unclear in signed setting. This supplies a different finite semialgebraic method, not LP. Kopparty–Rossman entropy methods for nonnegative forest comparisons remain separate. Antolín Camarena et al. arXiv:1205.6510 characterize positive trees (Cor19), not general signed forest polynomial profiles or witness size. Hatami–Norine general graph hom density inequality undecidability is classical; recent undecidability of polynomial inequalities in weighted graph homomorphism densities (2024/25 Forum Math Sigma, primary search) involves general graphs, not this forest restriction. Borowiecki et al. preprint arXiv:2612.22504 on finite-step realization of extremal graphon eigenvalues is adjacent: spectral finite realizations via moment methods; check precise scope before novelty claim. Targeted public searches Dec22 for signed kernels, finite-step exact tree/forest density realizations, Carathéodory/spectral Gram and decidability, tree profiles found no matching theorem so far. Absolute priority provisional. The proof is elementary and self-contained.

Do not generalize automatically to graphs with cycles or bounded treewidth>1: rooted branch factorization here uses separator of one vertex, joint pointwise functions on one copy of the probability space. Larger separators need joint functions on tuples and consistent pairwise tensor structure not preserved by this simple compression. No claim for nonnegative graphon preservation. This resolves the signed forest question as a finite decision procedure and may allow future finer classification. Independent internal cold proof audit passed, including exact finite operator compression and colored forest extension.
