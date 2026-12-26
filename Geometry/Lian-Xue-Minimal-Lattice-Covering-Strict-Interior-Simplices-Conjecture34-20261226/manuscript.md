# A three-dimensional counterexample to the boundary-vertex conjecture for minimal lattice covering bodies

**Review status:** Independently checked by separate internal mathematical audit(s); original frozen source SHA256 `6e20833437322fb6a7e65040aacc26427663516f85444284a0756c5191034c66`. No external peer review or settled priority. 

Source: Yanlu Lian and Fei Xue, *Minimal Covering Bodies and a Minkowski-Type Criterion for Lattice Coverings*, arXiv:2606.14584, current PDF https://arxiv.org/pdf/2606.14584, §3.1 Conjecture 3.4, printed p12 (PDF page 12). The earlier version was listed as Conjecture 3.3 (DeepMind formal-conjectures issue #4838, OpenConjecture 3747). The current formulation asks whether for every inclusion-minimal lattice covering body K and every full-dimensional lattice polytope Q with some translate t+Q⊂K, all vertices of t+Q lie on ∂K. The answer is negative already in dimension three; indeed every vertex can be strictly interior, and Q can be a unimodular lattice simplex. This does not contradict their exposed-point lemma or result when a translated vertex is also an actual vertex of K. Their current paper supplies prior local exposed-cap geometry and explicit 12-vertex minimal L84 body; we use a different congruence lattice. Codenotti–Freyer–Krivokuća arXiv:2606.14442, Theorem2.4 and Lemma2.2/Cor2.5 independently relate minimal covering bodies to unique-representative regions, and Props2.8–2.9 provide families by fiber constructions; these are credited. Conventional source/author/title/conjecture and indexed aiXiv searches, current PDF and internal note search on 26 December 2026 show no matching disproof. Priority remains provisional and external review pending.

## Theorem

Let Λ be the full-rank lattice in R³ defined by
 Λ = {k∈Z³ : 106 k_1+147 k_2+169 k_3 ≡ 0 (mod 198)}.
Let Δ=conv(0,e_1,e_2,e_3) be the standard simplex. There exists an inclusion-minimal covering body K for Λ contained in 14Δ which contains **strictly in its interior** a translate of a Λ-unimodular simplex. Specifically take
 k_0=(0,2,3), k_1=(2,0,7), k_2=(9,3,0), k_3=(4,7,2),
 Q=conv(0,k_1−k_0,k_2−k_0,k_3−k_0),
 t=k_0+(1,1,1)/100.
Every inclusion-minimal covering subbody of 14Δ has these four points in its interior. This disproves source Conjecture3.4 in the strongest vertex-quantifier sense, including primitive simplex. By products with unit fundamental lattice cubes, a counterexample with at least one interior vertex in every dimension d≥4 is not automatic because full-dimensional factor cube cannot have interior lattice simplex; we do not claim higher-dimensional extension here.

## 1. An elementary forced-body principle

For a full-dimensional compact convex covering body C with C+Λ=R^d, let a private representative be a point p∈C such that p+λ∉C for every nonzero λ∈Λ. Every covering subbody K⊂C must contain every such p. Indeed coverage gives p=k+λ with k∈K⊂C, so private property forces λ=0. By closedness and convexity, every covering subbody contains the closed convex hull of all private representatives. In particular, interior points of any full-dimensional convex hull of private limit points belong to the interior of every covering subbody.

An inclusion-minimal covering subbody exists. For any descending chain of compact convex covering subbodies K_i of C, intersect them. For each fixed x∈R^d, the finite nonempty sets (x+Λ)∩K_i have the finite intersection property (because C compact and Λ discrete), so the intersection contains a representative of every coset. Thus the intersection covers R^d, is nonempty compact convex, and has nonempty interior: otherwise it lies in a proper affine subspace and its countably many translates have zero Lebesgue measure, contradicting coverage. This gives a lower bound in the partially ordered covering subbodies under inclusion, so the descending-chain form of Zorn's lemma yields an inclusion-minimal K. Equivalently one can use Blaschke compactness and minimum volume, since proper convex inclusions of full-dimensional compact convex bodies yield strictly lower volume. We need no formula for K itself, and no assertion that the hull of private points alone covers.

## 2. Exact lattice covering by 14Δ

Define residue φ(k)=(106 k_1+147 k_2+169 k_3) mod198. Since gcd(106,147,169,198)=1, the map Z³→Z/198 is surjective and [Z³:Λ]=198. In fact the first two weights already generate gcd(106,147)=1. For each residue r, among nonnegative integer triples of residue r choose a minimum total coordinate sum. The following exact finite counts of residues with minimum sum j follow by enumerating all nonnegative triples with sum≤11, applying φ, and recording the smallest j:
 j:       0  1  2  3  4  5  6  7  8  9 10 11
 counts:  1  3  6 10 15 21 26 30 32 28 18  8
These sum to 198, so every residue has a nonnegative representative k with sum(k)≤11. Integer checker below verifies each count and no missing class.

For any x∈R³, write x=m+u with m∈Z³, u∈[0,1)³. Pick such k with φ(k)=φ(m); then k+u∈14Δ since coordinates nonnegative and sum(k)+sum(u)<14. Since m−k∈Λ, x lies in 14Δ+Λ. This is exact, including boundary points with some u_i=0. Set C=14Δ.

## 3. Thirteen explicit forced limit points

For k a nonnegative integer triple uniquely minimizing coordinate sum in its residue class, let m_2 be the second-smallest sum (over all other nonnegative triples of that residue). If m_2>11 and u lies in (0,1)^3 with sum(u)>14−m_2, then k+u is in C and is private: any competing point p+λ with λ∈Λ has same fractional coordinates u, so equals l+u with l∈Z³ and φ(l)=φ(k). Its coordinates can be nonnegative only if l∈Z³_{≥0}; otherwise a negative integer component plus u_i<1 remains negative. If l≠k then sum(l)≥m_2, and sum(l+u)>14, so l+u∉C. Meanwhile k+u∈C because sum(k)≤11, sum(u)<3. Thus every q=k+u_0 with u_0∈{0,1}³ and sum(u_0)≥14−m_2 is a limit of such private interior points. The strict inequality is approachable even at equality: m_2>11 ensures 14−m_2<3. Take u_ε=(1−ε)u_0+ε w for fixed w∈(0,1)^3 with sum(w)>14−m_2, then ε↓0. This avoids guessing boundary behavior at u_i=0 or1.

The table lists thirteen such q, with their k, residue r, unique minimal degree m_1 and second degree m_2. All entries are verified exactly by enumeration of nonnegative triples of sum≤14. Since every displayed second minimum is at most13, triples outside that finite enumeration have strictly greater sum and cannot alter either minimum or uniqueness.

| q | k | r | m_1 | m_2 |
|---|---|---:|---:|---:|
| (2,9,2) | (1,8,1) | 65 | 10 | 13 |
| (2,2,9) | (1,1,8) | 21 | 10 | 13 |
| (0,2,1) | (0,1,0) | 147 | 1 | 12 |
| (0,2,9) | (0,1,8) | 113 | 9 | 12 |
| (7,3,4) | (6,2,3) | 51 | 11 | 12 |
| (11,0,2) | (10,0,1) | 41 | 11 | 12 |
| (1,0,1) | (0,0,0) | 0 | 0 | 12 |
| (2,0,9) | (1,0,8) | 72 | 9 | 12 |
| (7,5,2) | (6,4,1) | 7 | 11 | 12 |
| (1,2,0) | (0,1,0) | 147 | 1 | 12 |
| (2,9,0) | (1,8,0) | 94 | 9 | 12 |
| (12,1,0) | (11,0,0) | 176 | 11 | 12 |
| (6,4,4) | (5,3,3) | 92 | 11 | 12 |

Let H be the convex hull of these thirteen q. By §1, H⊂K for every covering subbody K⊂C.

## 4. Four explicit strictly interior witnesses

For each j=0,1,2,3, write p_j=k_j+(1,1,1)/100. The following exact rational barycentric certificates express p_j as a strictly positive convex combination of four affinely independent members of the table in §3. Numerators in each row are divided by its denominator. The determinant of the three difference vectors in the ordered list of corners is given as d_j.

| j | four ordered corners | numerators | denominator | d_j |
|---:|---|---|---:|---:|
| 0 | (2,9,2); (2,2,9); (0,2,1); (0,2,9) | 4, 10, 2093, 693 | 2800 | -112 |
| 1 | (7,3,4); (11,0,2); (1,0,1); (2,0,9) | 79, 576, 5342, 17703 | 23700 | -237 |
| 2 | (7,5,2); (1,2,0); (2,9,0); (12,1,0) | 78, 764, 3785, 10973 | 15600 | 156 |
| 3 | (7,5,2); (1,2,0); (2,9,2); (6,4,4) | 3597, 373, 5209, 421 | 9600 | -96 |

The positive numerators sum exactly to the denominator, and multiplying the coordinate equations by 100 verifies p_j equality using integers. Nonzero d_j proves each tetrahedron full-dimensional. Therefore all four p_j lie strictly inside H, hence inside every covering K⊂C.

The integer triples k_j all satisfy φ(k_j)=9. Thus differences k_j−k_0∈Λ. Their determinant (difference rows versus columns gives the same determinant) is
 det[ (2,−2,4), (9,1,−3), (4,5,−1) ] =198.
Since lattice index/determinant is 198, these vectors are a basis of Λ: their generated sublattice has equal finite index, and is contained in Λ, hence equality. The lattice polytope Q is a full-dimensional unimodular simplex for Λ, and its translate by t=k_0+(1,1,1)/100 has vertices exactly p_j. The inclusion t+Q⊂int K follows since int K is convex, indeed all vertices individually interior. Existence of a minimal covering subbody of C from §1 now completes the counterexample, with all four vertices interior.

## 5. Reproducibility

The finite enumeration and barycentric/determinant equalities are short exact integer computations. The attached standalone checker (Python standard library, no floating arithmetic) is the entire numerical certificate. The author independently executed it, returning PASS. It enumerates all triples with sum≤14, verifies all198 residue classes have a representative of sum≤11 and the count distribution, all thirteen displayed private anchors have unique min and specified second degree, all barycentric numerators positive and coordinate equalities exact, all affine determinants and residue values exact. Every enumeration bound is mathematically justified in §2–3. No floating hull computation is used in the proof. Discovery used a random congruence search and numerical hull, but final witness has complete exact arithmetic verification.

No claim of a particular explicit minimal subbody or minimum covering volume, no contradiction to source local vertex lemma, no characterization of minimal covering bodies in general, no accepted erratum or first external priority certification.
