# Independent cold audit and alternative pinned-displacement proof: every fixed graph's square-grid bridge logarithm

Exact candidate Dewar-Frankl-Mansfield-Nixon-Passant-Warren-Generalised-Erdos-Distances-EveryFixedGraph-Exact-SquareGrid-BridgeLogarithm-Classification-PinnedPair-Displacement-Energy-EarDecomposition-Companion-20261228.md (18209 bytes), PASS mathematics and source scope. This is complementary to my prior bridge obstruction proof (10876B), but the new all-bridgeless part is another author's work. I independently derived a different pinned-difference energy proof before inspecting their full frozen text. The alternate proof below achieves their exact variable endpoints estimate, and avoids rational-rotation lattice parametrization and convolution induction entirely. Same program, no additional named problem count.

Primary source directly checked https://arxiv.org/html/2505.06590, §5.1 lines1107–1112 explicit logarithmic losses for cycle bounds and unresolved location between known bounds; Conjs6.5–6.6 §6.4 lines1282–1305. Bridge obstruction refutes literal Conj6.6; new all-grid theorem resolves exact square-grid count, **not arbitrary planar point set lower** for bridgeless class or Conj6.5. Source Cor1.8 prior rigid case, Landau–Ramanujan prior single-edge arithmetic. Ordinary source-specific cycle/grid/bridge/energy queries found no direct overlapping all-grid theorem; priority provisional. Earlier bridge counterexample credited.

## 1. Independent all-endpoint pinned bound via differences (alternative proof)

Let B_M=Z²∩[-M,M]² for integer M≥2, and for ℓ≥2, A,B∈Z², let N_ℓ^M(A,B) count all ordered u_1,...,u_ℓ,w_1,...,w_ℓ in B_M with
\[
 |u_i|^2=|w_i|^2,\quad \sum_i u_i=A,\quad \sum_i w_i=B.
\]
We prove uniformly N_ℓ=O_ℓ(M^{2ℓ−2}) for ℓ≥3 and also for ℓ=2 except A=B=0. The ℓ=2 zero case is O(M² log M), classical by direct counts below. Unlike the author's proof, this argument does not require a distinct-triangle base, Pythagorean rotations, or a stronger unequal-endpoint ℓ=2 exponent; it verifies exactly the estimate needed by the graph energy argument.

Set e_i=u_i−w_i∈[-2M,2M]²∩Z². Norm equality is equivalent to
\[
 2u_i\cdot e_i=|e_i|^2,\quad \sum_i e_i=A-B .
\]
Then w_i=u_i−e_i, so once e and u are counted there is no extra choice. We relax the w-in-box requirement when bounding. For nonzero e write e=\lambda a where a is primitive (integer coordinate gcd1) with canonical orientation (first nonzero coordinate positive), λ a nonzero signed integer multiple. Put R=|a|_∞∈[1,2M]. If u exists, all integer solutions to the first equation form a translate of the rank-one lattice Z Ja, J(x,y)=(-y,x). In particular their number in B_M is at most C(1+M/R) for a universal C. Define the weight T(e)=1+M/R; it bounds u choices up to C, independently of λ or parity.

Uniform dyadic distribution of this weight over nonzero e in the difference box:
\[
 \#\{e:2^j\le T(e)<2^{j+1}\}\le C M^2 2^{-j},\qquad
 \sum_e T(e)\le C M^2\log(2M).
\]
Indeed for j=0 all e count O(M²); for j≥1, T(e)≥2^j forces R≤M/(2^j−1)≤2M/2^j. There are O(r²) primitive vectors with r≤R<2r for a dyadic r, and each has O(M/r) signed multiples in the box. Thus cumulative count for R≤D≤2M is O(MD), summing dyadic r≤D. This proves tail count; nonempty j at most O(log M), each shell contributes O(M²) to the sum. All constants uniform, and no exact primitive distribution is needed.

Split into mutually exclusive cases.

**(a) All e zero.** Then A=B or there are no possibilities. Each u_i=w_i, and the first ℓ−1 can be chosen arbitrarily in B_M, last one determined by A. This gives O_ℓ(M^{2ℓ−2}).

**(b) Some e zero and at least one nonzero.** Let z≥1 zeros and k≥1 nonzeros, z+k=ℓ; choose this index set (only constant many possibilities). Choose all but one of the nonzero e freely; the omitted one is determined by A−B and must still be nonzero/in-box, otherwise no extension. For that omitted nonzero e bound its T by O(M); for the other k−1 use the sum-of-weights bound. For the u's, choose all but one of the zero-e coordinates freely in B_M, the remaining zero-e u determined by closure sum A. The nonzero-e u_i choices are bounded by C T(e_i) individually; dropping any additional restrictions only increases count. Hence this mixed case contributes
\[
 O_\ell\left(M^{2(z-1)} M (M^2\log(2M))^{k-1}\right)
 =O_\ell(M^{2\ell-3}\log^{k-1}(2M))
 =O_\ell(M^{2\ell-2}).
\]
This also covers k=1 if A≠B, and any impossibility from the determined e is harmless.

**(c) Every e nonzero and not all parallel.** Choose index i maximizing T(e_i) (tie-break deterministically); some j≠i has e_j nonparallel to e_i. There are only ℓ(ℓ−1) choices of i,j, so it suffices to bound configurations for fixed pair with the stated properties. Choose freely all e_k except e_j; e_j is determined by A−B. Choose u_k only for indices k≠i,j. The remaining u_i and u_j lie on two nonparallel affine lines (perpendicular to e_i,e_j respectively), and their sum is fixed by A−Σ_{k≠i,j}u_k. Hence at most one ordered pair u_i,u_j satisfies these equations over the reals, and therefore at most one integer pair. We have eliminated the two weights T(e_i), T(e_j).

Assign dyadic levels h_k=⌊log_2 T(e_k)⌋ to the ℓ−1 free e_k's. Maximality of T(e_i) ensures h_i≥h_k for every free k. Summing over all free choices with levels prescribed, each contributes counts ≤CM²2^{-h_k}; u choices for k≠i,j contribute ≤C2^{h_k}. Their product is thus at most C_ℓ M^{2(ℓ−1)}2^{-h_i}. The number of allowed level tuples with h_i=J is at most (J+1)^{ℓ−2}, without imposing the additional e_j consistency. The sum Σ_{J≥0}(J+1)^{ℓ−2}2^{-J} converges, so total O_ℓ(M^{2ℓ−2}). This removes any logarithms; the largest free weight is discarded precisely because the two independent lines are solved simultaneously. The case ℓ=2 works as well, with no u factors and one free e.

**(d) Every e nonzero and parallel.** All have e_i=λ_i a for the same oriented primitive a, nonzero λ_i with |λ_i|≤2M/R. For each fixed direction a, choose all but last λ_i, last determined from A−B=Σ_i λ_i a (or no extension). Thus at most O_ℓ((M/R)^{ℓ−1}) choices, since R≤2M. For each e list, choose first ℓ−1 u_i on their lattice lines, each O(M/R) choices, and last u fixed by sum A. This gives O_ℓ((M/R)^{2ℓ−2}) possibilities per primitive direction. If A−B≠0, that vector already determines the primitive direction uniquely (up to sign canonicalized); hence desired O_ℓ(M^{2ℓ−2}). If A=B≠0, the equal norms imply 2u_i·a=λ_i |a|², so summing gives 2A·a=(Σλ_i)|a|²=0. Therefore a is uniquely restricted to the primitive perpendicular to A (if any), same bound. If A=B=0, sum over all primitive directions; dyadically O(r²) directions for r≤R<2r. The sum of r^{−2ℓ+4} over dyadic r converges for ℓ≥3, yielding O_ℓ(M^{2ℓ−2}); for ℓ=2 it is O(log M), yielding O(M²log M) as claimed.

These four cases exhaust all configurations. In particular the uniform pinned path estimate applies to arbitrary paired endpoints, not merely matching displacement sums. The ℓ=2 open ear needs distinct endpoints in both p and q; then A,B nonzero and the exceptional zero-zero case is impossible. Closed simple cyclic ears have ℓ≥3; the summation converges exactly there. For grid lower via iterated pinned-label CS, one only needs A=B, but the all-endpoint claim also certifies author's stronger global injective energy.

## 2. Audit of the author's different proof

Pair relation |R_M|=O(M²log M): split d=u−w, s=u+w, d·s=0; when both nonzero, d=l a, s=k Ja. Primitive dyadic r gives O(r²) directions times O((M/r)²) signed coefficients. Zero d or s directly O(M²). Good.

For two pairs, identity at zero exact. For equal positive endpoints, w lies on circle and genuine line B·w=A·u, ≤2 choices per u. Unequal C=|A|²−|B|²≠0: equation (A−B)·s+(A+B)·d=C plus orthogonality. d=0 or s=0 yields genuine line O(M) integer points. Param d=l a,s=k Ja. Fix a, at least one coefficient nonzero because RHS C≠0, get O(M/r) choices of l,k; fix l,k, coefficient vectors Jᵀ(A−B),A+B have determinant ±C≠0, hence nonzero vector, O(r) choices of a. Better shell bound min(O(Mr),O(M²/r)), sum ≤O(M^{3/2}); no small-divisor or gcd assumption needed. Exact uniform saved half-power. Good.

Closed triangle base: corresponding displacement pair triangles have same Gram matrix from closure, so orthogonal correspondence exists even rank1 or degeneracy, and if any nonzero mapped vector it is rational rotation or composition fixed lattice reflection (rational sine/cos from integer dot/det over squared norm). Reduced denominator h>1 primitive triple implies gcd(a,h)=gcd(b,h)=1 by any prime divisor argument. L_R defined by first congruence ax−by=0 mod h; multiply to show second follows since a²+b²=h² and a invertible mod h. Index h as surjective first linear map. Rotation commutes with J so ideal in Gaussian integers; Euclidean principal, index h=|γ|², a square lattice spacing √h. Nonzero vector present requires h≤2M². Box count O(M²/h) valid including short/coarse regime by this bound. Primitive Pythagorean parameterization yields O(H) rotations up to denominator H; summation h^-2 converges dyadically. Choose two side vectors in L_R box then closure fixes third, include reflecting cases and all zero. Good.

Convolution induction: split off last two pairs, unequal residual bound times all preceding choices gives O(M^{2ℓ−5/2}log^{ℓ−2}M)≤O(M^{2ℓ−2}) at fixed ℓ. Equal positive residual terms multiply O(M²) by N_{ℓ−1}^{2M}(A,B) via injective prefix plus appended residual representation, because feasible final two have sum in B_{2M}. Zero residual terms exactly |R_M| N_{ℓ−2}^M(A,B). For ℓ3 nonzero endpoints N2(2M)=O(M²); zero endpoints independently triangle case. ℓ4 N2(M)≤O(M²log M), multiplication gives O(M⁴log² M) below O(M⁶). ℓ≥5 induct same with two powers spare. Constants uniform in endpoints and no omitted corner cases. Good.

## 3. Ear and full graph audit

For a connected bridgeless simple graph, first cycle ℓ≥3; while vertex set W not all, a connected component U of G−W has at least two edges to W else unique bridge. Choose simple path within U between two entry vertices (possibly length0), plus edges; open ear endpoints distinct in old W and length≥2; closed ear old endpoints equal, then two internal endpoints distinct by simplicity, length≥3. Adds at least one vertex; after finite steps obtain spanning edge subgraph. Counts pair assignments injective over full graph, so every open ear has nonzero paired endpoint displacement sums; omit unused graph constraints, count starting cycle anchor pair n² and closed cycle displacement energy O(n^{ℓ−1}), each ear energy O(n^{ℓ−1}) with one factor n per new vertex. Uniformity ensures product total O_G(n^{v+1}). Actual injective assignments ∼n^v, CS gives Ω(n^{v−1}) measurement vectors. Singleton direct. Upper translation count. This strongly validates the full bridgeless grid theorem; no arbitrary planar-set assertion.

Bridge components stay bridgeless because nonbridge edges lie on cycles free of any bridges. Contracted tree, label product upper, previous rigid-block lower construction now valid every block. Smaller subgrid anchored and recursive shifts bounded by (2b+1)ℓ, all within ambient integer square; interblock coincidences allowed source P^V. Landau–Ramanujan matching each bridge, labels partition. Therefore exact Θ_G(n^{v−1} log^{-b/2}n) for all connected fixed G. The earlier bridge-only theorem is strictly strengthened. No public edits.
