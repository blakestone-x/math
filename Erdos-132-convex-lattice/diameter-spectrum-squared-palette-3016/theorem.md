# Extracting a diameter-forest spectral constraint from the squared-distance palette

Let P={x_1,…,x_n}⊂ℝ² have n≥2 distinct points. Let Λ consist of the positive squared distances, D∈Λ be the largest squared distance, V=span_Q Λ and ℓ=dim_Q V. Put v=dim_Q span_Q(P−P) and q=n−1−v. Let A be the real symmetric zero-one adjacency matrix of the **actual** diameter graph (edge squared length D), not of a retained subgraph. Write H=I−11ᵀ/n, and let W be the rational affine dependency space: the rational column vectors w satisfying 1ᵀw=0 and Σ_i w_i x_i=0. Then dim_Q W=q.

For any Q-linear functional F:V→Q, let M_F be the symmetric rational matrix with off-diagonal entries F(|x_i−x_j|²) and zero diagonal. Then

    H M_F w=0 for every w∈W.                                     (1)

Indeed Σ_i w_i |x_i−x_j|²=Σ_i w_i |x_i|² is independent of j because both affine sums vanish. Each of its expressions lies in V; apply F termwise. The displacement rank satisfies v≤2ℓ: for any two nonparallel actual displacements, their dot products embed the rational span of displacements into V×V by polarization. If P is collinear, one nonzero displacement suffices (v≤ℓ).

## The centered adjacency signal

Suppose F(λ)=1 for every shorter positive squared distance λ<D and put c=F(D)−1. Then M_F=11ᵀ−I+cA. Thus on W, equation (1) becomes

    (I−c H A H)w=0.                                               (2)

In particular q>0 forces c≠0, and θ=1/c∈Q∖{0} has multiplicity at least q as an eigenvalue of HAH restricted to 1⊥.

For any real symmetric A and real θ, put E_θ=ker(A−θI), m_θ=dim E_θ. The θ eigenspace of HAH on 1⊥ consists precisely of vectors w∈1⊥ such that (A−θI)w=a1 for some scalar a. The subspace with a=0 is E_θ∩1⊥, so its dimension is at most m_θ; the image of w↦a has dimension at most one. Hence the compression multiplicity is at most m_θ+1, and the extra one cannot be replaced by an assumption of equality with m_θ. More precisely, if E_θ contains a vector with nonzero coordinate sum, symmetry forces a=0 and the multiplicity is m_θ−1. Otherwise choose u∈E_θ⊥ with (A−θI)u=1, which is possible by symmetry (including E_θ=0). All solutions have the form a u+z with z∈E_θ. The compression multiplicity is m_θ+1 when 1ᵀu=0 and m_θ otherwise. This also establishes the multiplicity comparison for a rational space W, since rational independence of rational vectors implies real independence. For sharpness of the extra one, take A to be the adjacency of a single edge plus an isolate: (1,1,−2) is a centered eigenvector of eigenvalue 1/3, while 1/3 is not an eigenvalue of A.

If the actual diameter graph is a disjoint union of b nontrivial paths and isolates, any nonzero eigenvalue of A has uncentered multiplicity at most b. Each path contributes at most one: for an eigenvector on the path, the first coordinate and the adjacency recurrence determine every coordinate; the zero first coordinate forces the entire vector to vanish. Isolates contribute only the zero eigenvalue. Thus (2) gives q≤b+1 if q>0. For instance for n≥19 and ℓ≤6, q≥6, so if b≤4 no such F exists.

If q≥2 and (2) holds, the linear map w↦a on the θ-eigenspace has a nonzero kernel. Hence θ is itself an eigenvalue of integer A, and since θ is rational it is an integer (it solves a monic integer characteristic polynomial). In a disjoint union of paths and isolates all eigenvalues lie strictly between −2 and 2: the adjacency bound is 2 by the eigenvector maximum argument, and for equality that maximum propagates to a path endpoint where equality is impossible. Thus θ=±1. The path of order h has either such eigenvalue precisely when h+1 is divisible by 3: start with w_0=0 and w_1≠0, use w_{i+1}=θw_i−w_{i−1}, and observe directly that for θ=±1 the zeros are exactly the multiples of three, requiring the final w_{h+1}=0. Consequently for q≥2 the sharper bound is q≤1 plus the number of nontrivial path components with order congruent to 2 modulo 3.

Write V_< for the span of shorter positive squared labels, and W_< for the span of all differences of two shorter positive labels. When the shorter set is nonempty, F exists exactly when W_< is a proper subspace of V_<: the images of all shorter labels in V_</W_< agree and span the quotient, so when it is nonzero prescribe their common image the value 1 and extend linearly to V. Consequently q>b+1 in the path example forces W_< = V_<. In particular, if D belongs to V_<, eliminating D from cross terms alone cannot lower the available rational difference span below ℓ. But if D is independent of V_<, the shorter-label span has dimension ℓ−1, a genuinely different branch.

## Extracting D itself

Suppose D∉V_<. Choose F annihilating V_< and taking value 1 on D. Then M_F=A and (1) says Aw=a1. If the diameter graph has an isolate, its row is zero, so a=0 and W⊆ker A. Let I be the set of isolate sites and T=P∖I the active sites; put a_I=dim_Q span_Q{(1,x): x∈I}. For the restriction map W→Q^T, its kernel is the affine dependency space on I of dimension |I|−a_I, and its image lies in the rational kernel of A restricted to T, dimension |T|−rank A_T. Therefore, when at least one isolate exists,

    v+1 ≥ rank A_T + a_I.                                         (3)

In particular with at least two isolates, a_I≥2, so v≥rank A_T+1. Any invertible active component forces the coefficients of all its sites to vanish in every rational affine dependence. These observations concern actual diameter components only.

For an actual forest, rank A_T=2ν, where ν is its maximum matching size. A proof is by leaf reduction. Choose a leaf x adjacent to y. The 2×2 block on x,y is invertible; its Schur complement is precisely the adjacency of the graph with x,y removed, since x has no coupling to that remainder. Hence rank increases by two at each such reduction. Some maximum matching contains xy: if not, either both are unmatched (impossible by maximality), or y is matched to a different vertex, and replacing that edge with xy preserves the matching size. Thus the maximum matching decreases by one in the same reduction. Isolated vertices contribute rank and matching size zero.

Any forest containing a P8 and a second nontrivial component has ν≥5, even if its components have additional vertices. Thus at least two isolates exclude ℓ≤5 in this branch. It also excludes ℓ≤6 if ν≥6 and at least two isolates, or if ν≥5 and the isolate set contains four rationally affinely independent sites (a_I≥4).

As examples, for actual P8+P2 with ≥2 isolates, (3) gives v≥11 and excludes ℓ≤5 in the D-independent branch. For actual P8+P4 with ≥2 isolates it gives v≥13, excluding ℓ≤6 in that branch. No claim is made about these path decompositions after removing original diameter edges, or about elimination of the D-dependent branch.

## Stand-alone actual odd cycle, without attachments

In a planar diameter graph any two edges with disjoint endpoints cross in their interiors. To see this, if xy is a diameter edge, projection along y−x has unique minimum x and unique maximum y among the sites: at a projection no greater than that of x, the distance to y would exceed the diameter unless the point is x, and similarly for y. Thus the four endpoints of two disjoint diameter edges are extreme and form a strictly convex quadrilateral. If the edges did not cross, they would be opposite sides. With the crossing point of the quadrilateral diagonals as an intermediate point in the two strict triangle inequalities for those opposite sides, their total length would then be strictly less than the sum of the two diagonal lengths. This is impossible since each side is a diameter and neither diagonal exceeds a diameter.

If a diameter graph has an odd cycle and an edge in a distinct component, every edge of the cycle must therefore cross that fixed edge internally. The line of the fixed edge puts all cycle vertices strictly into its two open half-planes, and each cycle edge joins opposite half-planes. This contradicts the odd length. Hence an actual odd cycle cannot coexist with a second component containing an edge. This argument does not forbid attachments within its own component.

Suppose the actual diameter graph is precisely an odd-cycle component of order g and isolates, without attachments. The cycle adjacency is invertible: a kernel vector satisfies w_{i+2}=−w_i, hence has period four; the odd cyclic period forces all entries equal and then zero. Each eigenvalue on the cycle has multiplicity at most two, since two initial entries determine the full eigenvector by the adjacency recurrence. Nonzero eigenvalues gain no eigenspace from the isolates. Formula (2) and compression therefore give q≤3 when the shorter-label functional exists and q>0. In the D-independent branch with at least one isolate, (3) gives v+1≥g+a_I. In particular with at least two isolates it gives v≥g+1, excluding ℓ≤5 if g≥11, and ℓ≤6 if g≥13. For a decorated actual component containing an induced odd cycle of order g, its invertible principal adjacency submatrix still gives rank A_T≥g, so the independent-D inequality v+1≥g+a_I persists. The bare-cycle centered spectral multiplicity bound does not automatically persist with attachments.

## Clean two-pivot response

For a diameter pivot e=xy and responding segment g=zt, if z,t are distinct from x,y and from their actual diameter neighbors, the dot product is half a signed sum of four positive shorter squared labels with coefficient sum zero. Hence v_e·v_g belongs to W_<. For two nonparallel diameter pivots, impose the same condition at both. The displacement span of those common responding segments then has rational dimension at most 2 dim_Q W_<, by injectivity of the two dot projections. This is a finite conditional bound; the centered-signal lemma explains why it need not give a rank saving in the D-dependent branch. There is no claim about unrestricted angles or a resolution of #132.

Finite diagnostic: run `python3 verify.py` and compare with `replay.txt`. This tests exact rational graph compression and forest/odd-cycle component ranks; it is not a geometric exhaustive search.
