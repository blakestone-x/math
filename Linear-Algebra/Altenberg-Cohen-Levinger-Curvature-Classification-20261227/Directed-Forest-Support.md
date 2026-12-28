# Levinger concavity on every fixed directed support having an undirected forest

Private candidate; exact complete directed-forest classification, distinct companion to the symmetric allowed-support theorem of Prior lane (10,962B). Primary: Lee Altenberg and Joel E. Cohen, *Nonconcavity of the spectral radius in Levinger's theorem*, Linear Algebra Appl. 606 (2020), 201–218, DOI10.1016/j.laa.2020.07.028, arXiv:2007.02618v4 https://arxiv.org/html/2007.02618v4 §5 final paragraph explicitly asks characterization of matrix families guaranteeing global concavity. Their §2.1 direct-sum maximum defect (scalar+2x2, two2x2 blocks) and positive perturbation are mandatory prior. Theorem2 gives all 2x2; Theorem8 and Cor9 give oriented hollow path/weighted shift supports; their Theorem3 concerns tridiagonal Toeplitz with coupled weights, different from freely variable individual weights. The general individual-matrix signed curvature/range and 3x3 endpoint-test classification already due to He, WRS-P004679-v1 Dec10 2026, https://worldresearchstate.com/research/papers/WRS-P004679/v/1/, mandatory credit. No first general Levinger criterion or original 3x3 solution claim.

The previous symmetric support result (every undirected edge independently permits both opposite arcs) classifies connected patterns as star-center-loop or hollow triangle, excluding disjoint edges or loop-edge disjointness. New theorem permits arbitrary fixed orientations, mixes single-direction and reciprocal edges, includes disconnected components, and gives an exact forbidden-configuration criterion for ALL forest patterns. In particular, a one-direction-only oriented tree is always globally strictly concave despite arbitrary shape; and a mixed reciprocal-edge double star is another exact family. We also record one rigorous broader obstruction for directed simple cycles as an optional paragraph, not a complete all-digraph classification.

## 1. Exact definitions and classification

Let F=(V,E) be a finite simple undirected forest, including isolated vertices and possibly empty E. For each edge {i,j} prescribe a nonempty set of available directions, either i→j alone, j→i alone, or both. An edge of the last type is called reciprocal. Also prescribe a set L of vertices whose diagonal entries are available. Admissible A≥0 has zero off-diagonal entries on unavailable ordered pairs and arbitrary strictly positive entries on all available arcs; diagonal A_ii positive exactly for i∈L and zero otherwise. All these weights vary independently. Define r_A(t)=ρ((1−t)A+tAᵀ), 0≤t≤1. A pattern is universal if every admissible A has a concave profile. Allowing any available entries to be zero does not change the answer by continuity and by strict negative counterexamples.

**Theorem.** A directed forest support is universal if and only if both conditions hold:
1. No reciprocal edge is vertex-disjoint from any other edge.
2. No permitted diagonal position is vertex-disjoint from an edge (equivalently every edge contains every i∈L).

Equivalently the universal patterns are precisely the union of the following (overlap harmless):
* E empty, any diagonal positions (constant).
* Loopless forest, all edges having only one allowed direction (arbitrary orientations and components).
* One nontrivial component which is a star, any mix of edge directions, and diagonal positions contained in intersection of its edges (center for at least2 edges, either or both endpoints for one edge), all other vertices isolated without loops.
* One nontrivial component which is a genuine double star (two adjacent centers, at least one pendant leaf at each), central edge reciprocal, every other edge single-direction, no diagonals, all other vertices isolated.

In each universal pattern, each strictly admissible profile is constant or strictly concave on (0,1); if E nonempty in second or fourth class or any single-direction edge occurs in star class it is strictly concave. For every excluded pattern and every t0∈(0,1/2), there is an admissible A with a strict midpoint failure in any prescribed neighborhood of t0; all actual available entries positive. In connected excluded patterns B(t) irreducible for interior t, but not claiming A itself strongly connected with one-direction edges. 

## 2. Necessity, robust counterexamples

If reciprocal edge e and another disjoint edge f exist, put weights c,c on the two directions of e, giving constant 2x2 radius c. On f put a>0 on one available orientation and zero reverse initially, giving g(t)=a√(t(1−t)); if both available, reverse zero is temporary. Set all other allowed entries temporarily zero. For any fixed t0∈(0,.5), choose c=g(t0), so block spectrum maximum max(c,g(t)) has a strict midpoint defect:
```
r(t0−h)=r(t0)=c, r(t0+h)>c
```
for all sufficiently small h>0. Perturb all available zero off-diagonal entries and all available zero diagonal entries to sufficiently small ε>0, retaining all forbidden entries zero. Spectral continuity at the three fixed parameters preserves the strict defect. If permitted loop i is disjoint from edge f, instead put scalar c at i, same g block on f, and perturb as above. This is precisely source §2.1's known mechanism now localized in arbitrary directed patterns (we do not pretend to invent the block principle). It proves both conditions necessary and robust failures arbitrarily near any left-half parameter, reflected by transposition symmetry on right half.

## 3. Graph combinatorics and symmetrization

Suppose conditions hold and E nonempty. If any loop position allowed, every edge contains it, hence all edges form a single star. The loop intersection restriction follows, and other components are isolated loopless. If no reciprocal edge and no loops, arbitrary oriented forest remains. Otherwise choose reciprocal edge uv. Since every edge meets u or v, all nontrivial edges lie in the same component, and because forest, any other endpoint is a leaf adjacent to exactly one of u,v (adjacent to both would make triangle; other leaf edge would miss central edge). Thus component is a star if one side has no leaves, or genuine double star otherwise. In the genuine double star any pendant edge on one side is disjoint from a pendant edge on other side, so neither can be reciprocal. Therefore only central edge reciprocal. Conversely each enumerated class satisfies both conditions exactly.

For any forest and t∈(0,1), every undirected edge has both B_ij,B_ji>0, even if only one allowed A arc. Positive diagonal similarity symmetrizes each component: root each tree, take D_root=1, and for adjacent parent i child j set D_j/D_i=√(B_ji/B_ij). Unique tree paths ensure consistency. Then D^{-1}BD symmetric, retaining diagonal entries and undirected edge weight
```
 w_{ij}(t)=√[ B_ij B_ji ]=√[ab+(a−b)^2 u],  u=t(1−t),
```
where a=A_ij,b=A_ji (one possibly identically zero). This elementary forest symmetrization is standard, not a novel linear algebra identity. For a single-direction edge w=a√u. All radii continuous to t=0,1 so interior proofs extend globally.

## 4. Pure oriented forest and star sufficiency

If E empty, A diagonal and B=A constant. If all edges single-direction and all diagonals zero, the symmetric representative is exactly √u M with M the symmetric weighted forest adjacency matrix (entry given by available arc weight), regardless of component or orientation. Hence
```
 r_A(t)=ρ(M)√u.
```
When E nonempty, ρ(M)>0 (e.g. 2x2 principal submatrix on an edge) and profile strictly concave interior. This includes disjoint components: all share same √u, so taking max across them does not introduce a switch. It extends Altenberg–Cohen Thm8/Cor9 oriented path case using standard tree symmetrization.

If the unique nontrivial component is a star with ≥2 edges and possible center diagonal d≥0, leaf edge weights w_i as above; symmetric representative's nonzero spectral part is 2x2 [[d,W],[W,0]], W²=Σ_i [a_i b_i+(a_i−b_i)^2 u]. Thus radius [d+√(d²+4Σ_i a_i b_i+4Σ_i(a_i−b_i)^2u)]/2. The square root is increasing concave on positive radicand, u concave; constant if all a_i=b_i and otherwise strict. Isolated loopless components contribute zero, do not change max. Single-edge star permits both endpoint diagonals d1,d2, formula (d1+d2)/2+√[(d1−d2)²/4+ab+(a−b)^2u], same conclusion, already prior Theorem2. These are also consistent with the Prior lane symmetric support theorem.

## 5. Novel mixed double-star sufficiency

Let u,v be central vertices (to avoid collision rename homotopy scalar s=t(1−t)). The reciprocal central edge has a,b>0, squared symmetric weight c+d s with c=ab>0,d=(a−b)^2≥0. All pendant edges are single-direction; sum of their squared original available arc weights at first center A²>0 and second center B²>0. By symmetrization and aggregating each leaf side's weighted leaf vector, the symmetric representative has nonzero spectral part a four-vertex path of weights A√s, √(c+d s), B√s; additional eigenvalues are zero. Indeed each leaf group maps to center through exactly one linear functional, and perpendicular leaf vectors are killed. The spectral radius λ>0 solves
```
(λ²−A²s)(λ²−B²s)=(c+d s)λ².
```
This follows by eliminating two weighted-leaf coordinates or expanding 4x4 path determinant. Let z=λ² and D=d+A²+B²>0, E=D²−4A²B²≥0 (since d≥0). The larger root gives
```
 z(s)=[c+D s+√(c²+2cD s+E s²)]/2.
```
Both roots nonnegative and Perron λ corresponds larger (symmetric spectrum ±√z_+,±√z_−; central and pendant weights positive, largest strictly positive). Radicand q positive for s≥0. Its square-root derivative (cD+E s)/√q positive; second derivative
```
( c² E−c² D² )/q^(3/2) = −4c² A²B²/q^(3/2)<0.
```
Thus z(s) increasing strictly concave, and sqrt(z) also increasing concave (z≥c>0). Composition with s=t(1−t) strictly concave interior. At endpoints s=0, λ=√c (even when directed original graph reducible), continuity exact. This provides the missing sufficiency for every nonstar forest with one reciprocal central edge. Conditions theorem now proved.

## 6. Optional separate obstruction beyond forests: consistently oriented simple cycles of length at least four

For a directed simple cycle n≥4 with positive unit-direction weights a_i normalized product ∏a_i=1, choose all reverse directions initially absent. The characteristic determinant of B(t) can be expanded via disjoint adjacent transpositions and the two oriented Hamiltonian permutations. Let u=t(1−t), P=Σ_i a_i², M=Σ_{i<j, disjoint underlying edges} a_i²a_j². Near t=0,
```
F(λ,t)=λ^n−uP λ^{n−2}+u² M λ^{n−4}+ terms O(u³)
          −[t^n+(1−t)^n].
```
For n=4 this includes both disjoint-edge perfect matchings and the two directed 4-cycles, separately. At t=0, Perron λ0=1 is algebraically simple even though other cyclic complex eigenvalues may have modulus1; positive eigenvalue continues as Perron locally by irreducibility. F_λ=n,F_t=n−P,F_λλ=n(n−1),F_λt=−(n−2)P,F_tt=2P+2M−n(n−1). Therefore
```
λ'(0)=(P−n)/n,
λ''(0)=(n−3)P²/n²−2M/n.
```
Second identity follows substituting λ' into −(F_λλ λ'^2+2F_λt λ'+F_tt)/F_λ; P-linear and constant terms cancel. Set a1=R, every other a_i=R^{-1/(n−1)}. Then P∼R² and M=O(R^{2−2/(n−1)}+R^{−4/(n−1)})=o(P²), so λ''(0)>0 for sufficiently large R whenever n≥4. Hence strict convexity on some interior interval near0 by continuity; choosing a fixed interior midpoint triple gives robust Jensen defect. Embed cycle in any larger prescribed directed pattern by setting other entries initially zero and perturbing all other available arcs/diagonals small positive. Thus any allowed pattern containing a consistently oriented directed simple cycle of length≥4 fails universal concavity, independent of forest theorem. Source already had nonconcave cyclic weighted shifts including explicit n16, and general individual-matrix curvature prior; no first nonconcave cycle claim. Our simple all-n obstruction needs priority check separately. It does not say all *undirected* cyclic supports fail (hollow triangle supports universal; graded orientations may stay concave).

## 7. Priority status

Conventional targeted searches direct Levinger homotopy oriented tree/forest/double-star support returned primary source oriented path/weighted shift theorem and unrelated graph spectral-radius papers; no exact arbitrary fixed-directed forest criterion located. Prior lane direct WRS search source ID2007.02618 sole He P004679 previous theorem, no graph classification in inspected full text. Need direct forest/directed support/Diderot/repo-specific gate before release. Existing symmetric pattern classification is separate Prior candidate, credited; its star and necessity arguments shared. No full arbitrary directed support theorem, no external acceptance.

## Geometry cold audit, 2026-12-28 21:00 UTC
PASS: independent reconstruction verified tree similarity, necessity through stable positive perturbation of the three-point Jensen defect, exact graph classification, star and double-star eigenvalue aggregation, monotonicity and strict negative discriminant curvature (including endpoints by continuity). Optional directed cycle determinant includes both matchings and Hamiltonian permutations separately for n=4; derivative identity and large-weight asymptotic check out. Preserve Altenberg–Cohen block-switch prior and He WRS-P004679-v1 general curvature/3x3 criterion. No new priority clearance from this receipt.