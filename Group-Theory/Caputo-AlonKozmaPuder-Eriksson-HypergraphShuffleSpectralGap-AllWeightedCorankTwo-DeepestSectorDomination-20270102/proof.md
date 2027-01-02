# The Aldous–Caputo hypergraph shuffle conjecture for arbitrary weighted co-rank two, and a deepest-sector comparison theorem

## Abstract

We prove the weighted Aldous–Caputo spectral gap conjecture for hypergraphs whose hyperedges omit at most two vertices, without any restriction on the edge weights. More generally, for hypergraphs on n vertices whose edges omit at most k vertices, the irreducible representations with exactly k boxes below the first row cannot obstruct the conjecture. When n≥4k², all irreducibles with three or more boxes below the first row are likewise dominated by the standard representation. Thus in this range the only remaining possible obstruction to the conjecture is the two-row partition (n−2,2), using the previously established hook-sector theorem. The proof uses alternating deletion identities on ordered injective tuples, a maximum-coordinate bound and an elementary comparison with the Rayleigh quotient of a centered set indicator.

## 1. Formulation and context

Let [n]={1,...,n}. For a subset E and a finite-dimensional unitary representation ρ of S_n, let

$$P_E^\rho=\frac{1}{|S(E)|}\sum_{\pi\in S(E)}\rho(\pi).$$

Here S(E) consists of permutations supported on E. This is an orthogonal projection onto the vectors invariant under S(E). Assign nonnegative rates w_E, with total W=Σ_E w_E. Define

$$M_\rho=\sum_E w_EP_E^\rho,\qquad L_\rho=WI-M_\rho.$$

For the standard representation V=(1,...,1)^⊥, the Aldous–Caputo inequality in each nontrivial irreducible representation ρ is

$$\lambda_{\max}(M_\rho)\le\lambda_{\max}(M_V).\tag{1}$$

Equivalently, the least eigenvalue of L_ρ is no smaller than the least eigenvalue of L_V. For a connected hypergraph of positive-rate edges, the latter is positive, and the irreducible Fourier decomposition of the regular representation identifies (1), for all nontrivial irreducibles, with the interchange spectral-gap conjecture. For disconnected hypergraphs, the comparison remains true trivially since λ_max(M_V)=W and 0≤M_ρ≤WI. The normalization with a factor |E| multiplying I−P_E in the formulation of Alon–Kozma–Puder is equivalent after absorbing that factor into w_E.

The conjecture goes back to Caputo and is stated as Conjectures 1.2 and 1.2′ of Alon–Kozma–Puder, *On the Aldous–Caputo conjecture for hypergraphs*, arXiv:2311.02505v2. Their paper proves several classes including the case where all edges have size at least n−1. The graph case is the Caputo–Liggett–Richthammer theorem. An important recent adjacent result is L. Eriksson, *Hook-Sector Resolution, Co-Rank-2 Thresholds, Rank-3 Octopus Identities, and Exact Farkas Obstructions for the Aldous-Caputo Hypergraph Spectral Gap Conjecture*, AIRR ARR-2026-7DMZ0NSP2N8AFTVA (December 2026). It proves all hook-sector inequalities, reduces co-rank two to the (n−2,2) representation, proves all weighted n=4 instances and all unweighted instances, and proves weighted n≥5 when the maximum pair-degree is at least twice the maximum omitted-pair rate. Its abstract and review explicitly leave the residual weighted regime open. We credit those results and close that remaining weighted regime below; we do not claim the prior hook theorem or the general hypergraph conjecture.

We call j=n−λ_1 the deficiency of an irreducible indexed by a partition λ of n. Except for the trivial representation, j≥1, with j=1 precisely the standard representation.

**Theorem 1.** Fix 2≤j≤n−1. Suppose all positive-rate edges have size at least n−j. Then (1) holds for every irreducible of deficiency j.

**Corollary 2.** For every n≥2 and arbitrary nonnegative rates, the Aldous–Caputo conjecture holds when each positive-rate edge omits at most two vertices.

**Theorem 3.** Fix an integer K≥2 and n≥4K². If each positive-rate edge omits at most K vertices, then (1) holds for every irreducible of deficiency j≥3. Together with the known hook-sector result, the whole conjecture for these hypergraphs is equivalent to (1) for the single partition (n−2,2).

Theorems 1 and 3 are sector comparisons rather than a proof for all hypergraphs. In particular, co-rank three leaves a potentially nontrivial two-row sector.

## 2. The tuple deletion model

Let Ω_j consist of ordered j-tuples of pairwise distinct vertices. Equip its function space with counting inner product and let S_n act by permuting the vertices. The representation on this space is Ind_{S_{n−j}}^{S_n}1. Fix an irreducible V_λ of deficiency j. By Frobenius reciprocity and the symmetric-group branching rule, it occurs in this function space but not in the analogous function space on Ω_{j−1}. Indeed, trivial S_l is the partition (l), and restriction contains that partition if and only if the Young diagram of λ contains a row of length l. One direction is necessary by branching, the other follows by removing boxes outside that first-row subdiagram in a legal corner-removal order. In particular V_λ has no S(E)-invariants when |E|>n−j.

Choose an invariant copy of V_λ in the tuple function space. For each i=1,...,j the deletion operator D_i sums a function over all possible entries in position i with the other entries fixed and distinct. Its target is the function space on Ω_{j−1}. It is S_n-equivariant, so all D_i vanish identically on the chosen copy of V_λ. Thus each f in this copy satisfies

$$\sum_{x\notin\{t_1,\ldots,\widehat{t_i},\ldots,t_j\}} f(t_1,\ldots,t_{i-1},x,t_{i+1},\ldots,t_j)=0.\tag{2}$$

The hat means deletion. All P_E preserve the chosen copy. Consequently F=P_E f obeys (2) and is invariant under permuting E.

### Lemma 4 (general deletion estimate).

Write T=[n]\\E, |T|=k≥j, m=|E|=n−k. Fix a tuple t, with support S of size j, and d=|S∩E|. Then

$$|(P_Ef)(t)|\le\frac{\binom{k-j+d}{d}}{\binom{m}{d}}\|f\|_\infty.\tag{3}$$

For d=0 the ratio is 1, and for k<j the projection is identically zero.

**Proof.** The case k<j was already established from branching. If d=0 the tuple is fixed pointwise by S(E). Otherwise select one position occupied by a point of E, leaving all other entries fixed. In (2), there are m−d+1 admissible points of E, all giving the same F-value by invariance. The other admissible choices are precisely the as yet unused points of T, numbering k−j+d. Therefore F(t) is minus the sum of the F-values of tuples obtained by putting one of those points in the selected position, divided by m−d+1. Repeat for each of the d positions originally in E, in a predetermined order. Each step removes one E-entry and uses one previously unused T-entry. Each branch is a tuple wholly in T, on which F=f. There are (k−j+d)_d such injective choices, where (a)_d is the falling factorial a(a−1)...(a−d+1); the product of denominators is (m)_d. Their ratio is exactly (3). This covers d=m as well. ∎

## 3. Maximum-coordinate and standard-sector comparison

Let f≠0 be an eigenvector of M_ρ in the chosen tuple realization with eigenvalue Λ=λ_max(M_ρ). Since M_ρ is positive semidefinite, Λ≥0. Choose a tuple t where |f(t)|=||f||∞ and set S=support(t). By the triangle inequality and Lemma 4,

$$\Lambda\le\sum_{E: k\ge j}w_E\frac{\binom{k-j+d}{d}}{\binom{m}{d}},\qquad d=|S∩E|,\quad k=n-m.\tag{4}$$

Use the standard-representation unit vector

$$u_S=\frac{1_S-(j/n)\mathbf1}{\sqrt{j(n-j)/n}}.$$

The action of P_E on a vector of coordinates is to average the coordinates in E and leave the others unchanged. Its complementary orthogonal projection subtracts the within-E average. For the unnormalized centered indicator, the within-E squared deviation is d(m−d)/m. Hence, for m≥1,

$$\langle u_S,P_Eu_S\rangle=\|P_Eu_S\|^2
=1-\frac{n d(m-d)}{j(n-j)m}.\tag{5}$$

An empty E can simply be omitted from the generator (and contributes a common scalar to both M operators). Every standard projection gives a nonnegative Rayleigh contribution. Thus any termwise comparison of (4) by (5) establishes (1).

## 4. Proof of Theorem 1

By hypothesis, the only contributing projections on V_λ have k=j. Set k=j and m=n−j, so (3) becomes 1/binom(m,d), and (5) becomes

$$R=1-\frac{(j+m)d(m-d)}{jm^2}.$$

We prove R≥1/binom(m,d) for every 0≤d≤min(j,m) and j≥2. The cases d=0 and d=m give equality 1.

Suppose 1≤d<m. If j≥m, then d(m−d)≤m²/4 gives R≥1−(j+m)/(4j)≥1/2. Since binom(m,d)≥m≥2, this is sufficient.

If j<m<2j, the same bound gives R>1/4. For m≥4 this suffices since binom(m,d)≥m. The only remaining parameters in this case are j=2,m=3, for which d=1 or 2 and R=4/9≥1/3.

Now suppose m≥2j. If d<j, the j−d coordinates in S∩T survive the averaging unchanged. Each has coordinate m/n before dividing by the norm of the raw centered indicator. Their contribution to squared norm is (j−d)m/(jn), so R≥(j−d)m/(jn)≥(j−d)/(2j)≥1/m. This suffices.

If d=j, direct substitution gives R=j²/m². Because 2≤j≤m/2,

$$\binom mj\ge\binom m2=\frac{m(m-1)}2\ge\frac{m^2}{j^2}.$$

The last inequality follows from j²≥4 and m≥4. This proves the final case.

The sum in (4) is therefore bounded by the sum of all standard Rayleigh contributions in (5), proving (1). ∎

## 5. Proof of Corollary 2

For n≥4 the only partitions with first-row length at least n−2 are (n), (n−1,1), (n−2,2) and (n−2,1,1). All other projections vanish identically by branching, so their M operators are zero. The deficiency-two partitions are covered by Theorem 1. The deficiency-one partition is the comparison representation itself. This proves the result for n≥4.

For n=3, the only nontrivial irreducibles are standard and (1,1,1), the latter covered by Theorem 1 with j=2 when edges are nonempty. For n=2 only the standard representation is nontrivial. Empty or singleton hyperedges contribute zero to L and can be discarded. ∎

## 6. Proof of Theorem 3

If j>K, all projections vanish by branching. It remains to consider 3≤j≤K. Terms with k<j vanish on V_λ. For the others, j≤k≤K and m=n−k, we compare (3) and (5) for each possible d.

If d=0 both equal 1. For d≥1 the binomial ratio satisfies

$$B=\frac{\binom{k-j+d}{d}}{\binom m d}\le \left(\frac{k}{m-d+1}\right)^d
\le\left(\frac{K}{n-2K+1}\right)^d.$$

Since n≥4K² and K≥2, the last base is at most 1/(2K) and at most 1. When d<j, the unchanged coordinates of S in T contribute at least

$$R\ge\frac{(j-d)(n-j)}{jn}\ge\frac1{2K}\ge B.$$

When d=j, direct simplification of (5) instead gives

$$R=\frac{jk}{(n-j)m}\ge\frac{jk}{n^2}.$$

Here B≤(2k/n)^j≤(2k/n)^3≤3k/n², where n≥4K²≥4k² and 2k/n≤1. Thus again B≤R. This proves the pointwise comparison, and (4) establishes (1) in all these representations.

For completeness, the hook representation (n−2,1,1) is ∧²V. If E has at least two points, V restricted to S(E) is the direct orthogonal sum of a trivial fixed subspace U and the standard S(E)-representation W. The nonzero exterior powers of W are nontrivial irreducibles (including the last exterior power, the sign representation). Therefore the S(E)-fixed subspace of ∧²V is ∧²U, and P_E there equals ∧²P_E^V. On V⊗V the projection P⊗P satisfies P⊗P≤(P⊗I+I⊗P)/2; restricting to the antisymmetric tensors and summing shows the desired inequality because the right-hand operator has norm at most λ_max(M_V). Empty or singleton sets give identity directly. This is a short special instance of Eriksson's prior all-hook result, included only to make the reduction self-contained. It leaves precisely (n−2,2) as the possible obstruction. ∎

## References

- G. Alon, G. Kozma and D. Puder, *On the Aldous–Caputo conjecture for hypergraphs*, arXiv:2311.02505v2, https://arxiv.org/abs/2311.02505 .
- P. Caputo, T. M. Liggett and T. Richthammer, *Proof of Aldous' spectral gap conjecture*, Journal of the American Mathematical Society 23 (2010), 831–851.
- L. Eriksson, *Hook-Sector Resolution, Co-Rank-2 Thresholds, Rank-3 Octopus Identities, and Exact Farkas Obstructions for the Aldous-Caputo Hypergraph Spectral Gap Conjecture*, AIRR ARR-2026-7DMZ0NSP2N8AFTVA, https://airr.science/papers/ARR-2026-7DMZ0NSP2N8AFTVA/ARR-2026-7DMZ0NSP2N8AFTVA-v1.pdf (reported December 2026).
- Standard symmetric-group branching rule, Frobenius reciprocity and hook exterior-power realization, e.g. G. James and A. Kerber, *The Representation Theory of the Symmetric Group*, Addison-Wesley, 1981.

## Scope

The co-rank-two theorem covers every omitted-pair rate, including precisely the residual weighted case left open by the adjacent AIRR manuscript. Theorem 1 addresses all deepest partitions, not just hooks or two-row partitions. Theorem 3 gives a uniform bounded-co-rank reduction, not a full inequality for arbitrary co-rank three or higher. No assertion of independent priority relative to unindexed work is made.

Independent cold mathematical audits by the combinatorics and prior-work lanes both passed the exact 12,858-byte mathematical manuscript, reconstructing branching, ordered deletion, every scalar comparison and the bounded-co-rank reduction. The prior worker directly retrieved and parsed the full Eriksson AIRR PDF, whose abstract and stated theorem explicitly distinguish the open weighted low-degree regime from the previously solved unweighted and degree-dominant cases. The own repository full tree `4ea4497ea2cdf40ee436847e4b7c8e2143a4d8ad` returned no matching earlier Aldous–Caputo hypergraph-interchange result (distinct independent-walk meeting-time papers do not address this conjecture).

Final prior gate returned GREEN after targeted current searches and full live WRS/AIRR records; the sole adjacent weighted co-rank-two result remains Eriksson's explicitly partial theorem, directly parsed. The Director independently reconstructed and passed the exact 13,560-byte manuscript before this final prior receipt. No mathematical changes were made.
