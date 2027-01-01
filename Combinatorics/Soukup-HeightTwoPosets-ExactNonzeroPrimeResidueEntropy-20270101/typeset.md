# Nonzero prime residues of linear-extension counts at height two: sharp enumeration and typical structure

Blake Stone — January 1, 2027

## Abstract

Soukup's 2023 upper bound for the number of height-two posets whose linear-extension count is not divisible by a fixed prime has the sharp exponent. We give matching constructions for every prescribed nonzero residue, including a programmable finite middle block, and determine the complete quadratic-order entropy as a function of the exact number of comparabilities. For a fixed prime p, writing C_p=(p−1)/(4p), the logarithm to base two of the number of unlabelled m-element height-two posets with e(P) equal to any particular nonzero residue modulo p is C_p m²+O_p(m); with exactly floor(αm²) comparabilities, for 0<α<C_p, it is C_p h_2(α/C_p)m²+O_{p,α}(m). For labelled posets add log_2(m!) up to the same linear error. We also obtain exponential concentration of the relation density at C_p/2, and a typical ordered-star-block structure when p>2. The mechanism is uniqueness of consecutive connected blocks of p elements in the surviving linear extensions of Soukup's modular cancellation. No assertion is made about the separate Chan–Pak conjecture on the value set of all integer linear-extension counts.

## 1. Source and theorem

For a finite poset P let e(P) be its number of linear extensions and r(P) its number of ordered strict comparable pairs. Height at most two means that no three distinct elements form a chain. A nonisolated element is either lower (minimal) or upper (maximal), and r(P) equals its number of cover edges. We count posets up to isomorphism unless labelled is specified.

David Soukup, *Complexity of sign imbalance, parity of linear extensions, and height 2 posets*, [arXiv:2311.02203v1](https://arxiv.org/pdf/2311.02203), Theorem 1.6, gives the bound

    #{P on m vertices, height two : p does not divide e(P)}
                       ≤ 2^{(p−1)m²/(4p)+O_p(m)}

for every fixed prime p. The source Theorem 1.5 gives the matching quadratic exponent for p=2 (and more precise finite enumeration information); the source §4.2 gives a connected-block cancellation and an extremal edge-capacity calculation, which we reproduce with explicit stability. Our new lower construction matches the upper for all primes and separately for every nonzero residue. The direct source's Conjecture 1.4 (Chan–Pak almost-completeness of the set of linear-extension numbers of height-two posets) is a different problem: counting many posets does not imply many distinct e(P) values. The recent Igor Pak manuscript [P26], dated December 31, 2026, concerns precisely distinct values and their differences, not the present modular enumeration.

Fix a prime p, and put c_p=(p−1)/(4p). Let F_{p,a}(m) be the number of isomorphism types of height-at-most-two m-element posets P with e(P)≡a (mod p), and F_{p,a}(m,k) the same with r(P)=k. For labelled ground set [m], write L_{p,a}(m) and L_{p,a}(m,k). Let

    h_2(u)=−u log_2 u−(1−u)log_2(1−u), 0≤u≤1,

with its continuous endpoint interpretation.

**Theorem 1.** For every fixed p and every a∈{1,...,p−1}, as m→∞,

    log_2 F_{p,a}(m)=c_p m²+O_p(m),
    log_2 L_{p,a}(m)=c_p m²+log_2(m!)+O_p(m).             (1)

In particular this supplies the matching lower bound for Soukup's Theorem 1.6, and equally for each separate nonzero residue. Further, for every fixed α∈(0,c_p), with k= floor(αm²),

    log_2 F_{p,a}(m,k)=c_p h_2(α/c_p)m²+O_{p,α}(m),
    log_2 L_{p,a}(m,k)=c_p h_2(α/c_p)m²+log_2(m!)+O_{p,α}(m).  (2)

The error is uniform for α on compact subintervals of (0,c_p). The theorem concerns exact integer k, not a window of comparability counts. Every nonzero residue class eventually has such a poset.

**Theorem 2 (conditional typical structure, unconditional mathematics).** Sample uniformly from either the unlabelled or the labelled family with e(P)≡a (mod p), a≠0. For every fixed ε>0, except for probability at most 2^{−δm²+O_p(m)} for some δ=δ(p,ε)>0, the relation density lies within ε of c_p/2. In addition, if p>2, every adapted linear extension (defined in §2) partitions its first p floor(m/p) vertices into consecutive connected p-vertex blocks, of which all but ε floor(m/p) have the following form: the first half of the ordered blocks consists of stars with p−1 lower vertices and one upper vertex, and the second half of stars with one lower vertex and p−1 upper vertices. More precisely count exceptions separately according to which half the block belongs to. Thus the conditional typical block profile is balanced and nearly ordered. The p=2 connected blocks are simply two-element chains, so no distinct two-type ordering assertion is necessary.

We use source cancellation as an explicitly credited ingredient, and prove the lower construction, every-residue prescription, entropy, and structural statement below.

## 2. Modular cancellation and the exact capacity

Write m=pN+r with 0≤r<p. Partition the first pN positions of any linear extension into blocks of length p, in their order, leaving the last r positions as a remainder. Call the extension adapted if each of its first N induced block posets is connected in its cover graph.

**Lemma 2.1 (Soukup's cancellation).** For every finite poset, the number of nonadapted extensions is divisible by p.

**Proof.** Partition nonadapted extensions by the first disconnected block and the elements at every position outside that block. Each resulting class has size e(B), where B is the induced poset on the p elements of the block: fixing the earlier and later positions leaves every legal internal ordering possible. The block is a disjoint sum of nonempty posets B_1,B_2 with sizes b,p−b for some 1≤b≤p−1. Thus e(B)=binom(p,b)e(B_1)e(B_2) is divisible by p. The first disconnected block remains the same under reordering that block since connectivity depends only on its vertex set. Summing classes proves the assertion. This is precisely the mechanism of [S23, Lemma 4.1]. QED.

In particular if e(P) is nonzero modulo p, an adapted extension exists. For a height-two poset, each connected p-vertex block B_i in an adapted extension has a_i lower vertices and p−a_i upper vertices, where 1≤a_i≤p−1. Connectedness (p≥2) means every vertex has some within-block comparability, so its global lower or upper status is unambiguous. Between B_i and B_j for i<j all comparabilities must go from a lower vertex of B_i to an upper vertex of B_j. There are at most

    E(a_1,...,a_N)=Σ_{i<j} a_i(p−a_j)                       (3)

potential cross-block edges; this is an ordinary capacity, not a number of edges necessarily retained.

**Lemma 2.2 (exact maximum and deficit).** Write

    E_max(N)= (p−1)binom(N,2)+(p−1)(p−2) floor(N²/4).       (4)

Then E≤E_max and equality is attained by floor(N/2) consecutive low-heavy blocks (a_i=p−1) followed by the remaining high-heavy blocks (a_i=1). If p=2 all a_i=1 and E=binom(N,2). If p>2 define d=p−2,

    x_i=(a_i−1)/d∈{0,1/d,...,1}, X=Σ_i x_i,
    I=Σ_{i<j}(1−x_i)x_j.

The following exact identity holds:

    E=(p−1)binom(N,2)
       +d(p−1)[ X(N−X)−Σ_i x_i(1−x_i)] −dp I .          (5)

**Proof.** The expression (3) is separately affine in the a_i. Its maximum on the real box [1,p−1]^N can therefore be attained with each a_i an endpoint. For such a vector, swapping an adjacent high-heavy then low-heavy pair to the opposite order changes only the mutual cross capacity, increasing it by (p−1)^2−1=p(p−2), since every other term involves their aggregate lower or upper counts unchanged. Therefore the maximum is sorted. For A low-heavy and N−A high-heavy blocks the within-type pairs each contribute p−1 and the cross pairs each contribute (p−1)^2, giving (4) after maximizing A(N−A). Expanding a_i=1+d x_i in (3) gives

    E=(p−1)binom(N,2)+d(p−1)(N−1)X
             −dp Σ_j (j−1)x_j −d²Σ_{i<j}x_ix_j.

Use Σ_j (j−1)x_j=I+Σ_{i<j}x_ix_j and 2Σ_{i<j}x_ix_j=X²−Σ_i x_i². Since p+d=2(p−1), this simplifies to (5). QED.

For fixed p, E_max(N)=p(p−1)N²/4+O_p(N)=c_p m²+O_p(m). The upper bound in Theorem 1 follows by counting ordered connected block descriptions (there are only finitely many types and vertex orderings per fixed size p), their cross edge subsets (at most 2^{E_max(N)}), and any edges involving the r remainder vertices, contributing a factor 2^{O_p(m)} since r<p. The internal block edges and remainder data likewise contribute only 2^{O_p(m)}. This encoding may be nonunique, which is harmless for an upper bound. An unlabelled encoding can use arbitrary within-block labels in {1,...,p}, so the upper bound does not incur an m! penalty. For labelled posets one can multiply by m!. The proof will also give the finer entropy upper in §5.

## 3. A unique adapted block construction

We construct many independent optional comparabilities whose presence does not change the adapted block partition. Begin with N ordered p-element blocks and a remainder of r isolated vertices. Each ordinary block is a complete star, in one of the forms

    L = A_{p−1} ⊕ A_1  (p−1 lower, one upper),
    H = A_1 ⊕ A_{p−1}  (one lower, p−1 upper),

where A_s is an antichain of s elements. Take A roughly half of the N ordinary block slots as L and the others as H, with all L blocks before all H blocks. We will also allow a middle cluster of at most two special blocks, specified below, which leaves A and B numbers of ordinary L and H blocks satisfying A+B=N−O(1) and |A−B|≤1. For large enough m both A,B≥1.

All ordinary within-block star edges are mandatory. Permit arbitrary lower-to-upper edges between different ordinary blocks, but only in the forward block direction. The following are mandatory among permitted interblock edges:

(i) between two consecutive L blocks, all edges from the lower vertices of the first to the upper vertex of the next;

(ii) between two consecutive H blocks, all edges from the lower vertex of the first to the upper vertices of the next;

(iii) from the p−1 lower vertices of the final L block to every upper vertex of every H block and every upper vertex of each special middle block.

For a nonempty middle cluster additionally require

(iv) from every lower vertex of every special block to every upper vertex of the first H block.

All within-special-block relations are specified in §4, and there are no edges between two different special blocks. Edges not specified by (i)–(iv) and not internal to a block may be omitted; for the count of optional edges it suffices to permit free forward edges between ordinary blocks only. All edges are between global lower and upper vertices, so every choice defines a height-two poset without extra strict relations created by transitivity. The respective outgoing and incoming requirements in (iii),(iv) concern distinct layers, are consistent, and cost O_p(N) edges, as do (i),(ii). There are no edges involving the r isolated vertices.

**Lemma 3.1 (forced extremes).** Provided each special block is connected and every one of its lower vertices has at least one upper neighbor inside that block, every adapted extension has all the L blocks first, in their given order, and all the H blocks last (among its N connected blocks), in their given order. The middle cluster is the only possible residual sequence of p-vertex connected blocks. Its blocks are as in §4.

**Proof.** No isolated vertex can lie in a connected p-element block, so the remainder consists of exactly the r prescribed isolated vertices. Start at the first adapted block. A connected block must contain an upper vertex (otherwise all its elements are incomparable). While the final L block is unprocessed, every upper vertex of a special block or H block has its own lower neighbor and the p−1 lower vertices of that final L block as predecessors, by (iii). These p distinct predecessor vertices must precede it. In the induction all unprocessed blocks are intact and no vertex of any of those predecessors has yet been used. A p-element current block cannot contain an upper vertex and all p unprocessed predecessors. Thus no such upper vertex appears.

An upper vertex of an L block has all its p−1 own lower vertices as predecessors. If the previous L block is still unprocessed, it also has all p−1 lower vertices of that block as predecessors by (i), totaling 2(p−1)≥p predecessors, again impossible. The only possible upper vertex is therefore the unique upper vertex of the earliest remaining L block. Its p−1 own lower neighbors must all occur in this same current block, filling it. Remove this whole block and iterate. This proves the entire forward L phase, including the final L block, without allowing any partial earlier block.

Now work backwards from the last adapted connected block, ignoring the r isolated remainder vertices. With every L block already fixed, while any H blocks remain, a lower vertex of a special block has at least one own upper neighbor, and by (iv) all p−1 upper vertices of the first H block as successors. In the backwards induction the first H block is still present, and every unprocessed special/H block is intact. These p distinct unprocessed successors would all have to lie after it inside the current last block, impossible. A lower vertex of an H block which still has its next H block unprocessed also has 2(p−1)≥p unprocessed successors by its star and (ii). Hence the only possible lower vertex in a connected last block is the unique lower vertex of the final remaining H block. It forces all its p−1 own upper vertices in the same block. Iterating backwards fixes all H blocks in order. In both directions additional optional forward edges can only add constraints, and never prevent an extension respecting the whole specified block order. The residual vertices belong exactly to the special cluster. QED.

In particular with an empty middle cluster there is exactly one ordered partition into the connected p-element blocks for any adapted extension. Each star has (p−1)! internal linear extensions, and the isolated remainder can be ordered in r! ways. Therefore by Lemma 2.1,

    e(P) ≡ ((p−1)!)^N r! ≡ (−1)^N r! (mod p),            (6)

using Wilson's theorem. This is nonzero. It already proves the matching sharp exponent for the union of all nonzero residue classes. We now make the residue arbitrary without altering the quadratic capacity.

## 4. Prescribing the exact nonzero residue

### 4.1. A finite connected two-lower gadget

For p≥5 consider two lower vertices x,y and p−2 upper vertices. Let u be the number of upper vertices with sole predecessor x, v the number with sole predecessor y, and w=p−2−u−v≥1 the number above both x,y. The poset is connected, and each lower vertex has an upper neighbor. Denote this block by T(u,v).

Its linear extensions may start with x or with y (these are the only minimal vertices). If x is first then i of its u private upper vertices can occur before y, in (u)_i=u(u−1)...(u−i+1) orders, for 0≤i≤u. After y all remaining p−2−i uppers are unconstrained among themselves. The y-first case is symmetric. Thus

    e(T(u,v))=Σ_{i=0}^u (u)_i(p−2−i)!
                  +Σ_{i=0}^v (v)_i(p−2−i)!.             (7)

Here (u)_0=1. Wilson's theorem gives (p−2−i)!≡(−1)^i/(i+1)! mod p for 0≤i≤p−3. The denominators are invertible. Hence by the binomial identity

    Σ_{i=0}^u (−1)^i binom(u,i)/(i+1)=1/(u+1)

(which follows, for example, by integrating (1−t)^u on [0,1] as a polynomial over the rationals and reducing the resulting identity mod p),

    e(T(u,v)) ≡ (u+1)^{-1}+(v+1)^{-1} (mod p).           (8)

Take v=0 and u=0,...,p−3, so all w are at least one. The values 1+(u+1)^{-1} run through every nonzero residue except 1 (the inverse set is all nonzero residues except −1). Take u=v=1, which has w=p−4≥1, for the value 1. Thus every nonzero residue occurs on a connected p-element height-two block.

For a target a∈{1,...,p−1}, choose the one middle special block to have e(T)≡a( (−1)^{N−1}r! )^{-1} mod p, using (8). The remaining N−1 ordinary blocks are split as evenly as possible into L and H. By Lemma 3.1, in every adapted extension the sole middle block consists of all these p special vertices. Every internal ordering of each block and of the remainder is admissible because interblock comparabilities all go forward, and global block order is fixed. Thus

    e(P) ≡ (−1)^{N−1} e(T) r! ≡ a (mod p).              (9)

### 4.2. The primes 2 and 3

For p=2 equation (6) already gives the unique nonzero residue. For p=3 the two possible nonzero residues are ±1. If (6) gives the desired one, use an empty middle cluster. Otherwise use a middle cluster of two disjoint three-element stars, with no edges between them, and split the remaining N−2 ordinary block slots evenly between L and H. Every lower vertex of those middle stars has a neighbor, so Lemma 3.1 applies unchanged. Within the residual middle cluster a connected three-element block must be exactly one of the two stars (there are no interstar edges). They may be ordered in either order; outside relations are all forward from L to the middle and from the middle to H. Thus the adapted count has an extra factor 2, and

    e(P) ≡ 2 (−1)^N r! (mod 3),

the other nonzero residue as required. This uses at most two special blocks in all cases.

## 5. Counting the constructions and the entropy law

Put A and B for the numbers of ordinary L and H blocks. With A+B=N−O(1), |A−B|≤1, the number of permitted forward edges between ordinary groups is

    T=(p−1)[binom(A,2)+binom(B,2)]+(p−1)^2 AB
                           = c_p m²+O_p(m).              (10)

Of these only O_p(m) are mandatory; all other ordinary cross edges may be chosen independently. Let M_f be their actual number. Then M_f=c_p m²+O_p(m). All mandatory edges, including internal ones, those involving special groups, and the forced interblock connections (i)–(iv), number M_0=O_p(m). We choose no other edges. The construction of §§3–4 has fixed the residue a independently of all M_f free choices.

We count these choices as distinct labelled posets on a fixed ordered set of labelled blocks first. Each free subset yields a distinct strict order matrix on that set. To pass to isomorphism types without losing more than an exponential linear factor, observe that the ordered partition on the ordinary groups is intrinsic: any adapted extension has exactly the same L and H blocks in the same order, and the special middle block(s) occupy the same positions except for the possible exchange of the two special stars when p=3. Isomorphisms preserve adaptedness, so they must map this ordered partition to that of the image, and the isolated remainder to itself. The possible maps are at most

    2(p!)^N r! = 2^{O_p(m)}.                              (11)

This bound includes harmless permutations within each block and the potential special exchange. In particular each isomorphism class can be represented by at most that many of the fixed-label constructions, regardless of its actual automorphisms. Conversely, by permuting all m vertex labels we get m! times as many labelled descriptions, with at most the same multiplicity (11) for any specific resulting labelled poset: its intrinsic block partition fixes the original block assignment, and an assignment of labels to the p positions of each block determines the free edge mask exactly. For the empty or one-special cluster the possible adapted block orders are unique; for the two-star cluster there are only two. This proves the necessary multiplicity bound even if an isomorphism interchanges special blocks or lower/upper leaves of a star.

With unrestricted masks the construction supplies at least 2^{M_f−O_p(m)} unlabelled posets and at least m! times that many labelled posets. Combining the upper of §2 gives (1).

For the exact comparable-pair count k=floor(αm²), retain exactly j=k−M_0 of the free potential edges. Since α stays a fixed positive distance from 0 and c_p, for all sufficiently large m we have 0≤j≤M_f. Then the same multiplicity bound gives the unlabelled lower

    binom(M_f,j) / 2^{O_p(m)}.

Because M_f=c_p m²+O_p(m), j=αm²+O_p(m), Stirling estimates imply

    log_2 binom(M_f,j)
          = c_p h_2(α/c_p)m²+O_{p,α}(m).

This uses only bounded derivatives of h_2 on a fixed compact subset of (0,1), and the standard logarithmic Stirling error. The labelled lower gains m!. For the upper, encode an adapted ordered block description as in §2. Its internal and remainder comparable pairs number at most O_p(m). Thus the chosen cross edges have size k−O_p(m); their potential number is ≤E_max(N) by (4). For every prescribed number j' of chosen cross edges the number of masks is at most binom(E_max(N),j') (or zero if infeasible), which follows simply by adding unused positions to the set of allowed edges. Multiply by the 2^{O_p(m)} possibilities for the internal and remainder data and the O_p(m) possible j' values. Applying the same entropy estimate with E_max(N)=c_p m²+O_p(m) proves the unlabelled upper in (2), and the labelled one follows by multiplying by m!.

This proof gives exact k rather than requiring a relation-density interval. We make no assertion at k=0 or at an exact endpoint k near the absolute capacity, where linear-order mandatory costs can matter.

## 6. Conditional concentration and ordered star structure

For every fixed nonzero residue class the total unlabelled count is at least 2^{c_p m²−O_p(m)}. Labelled counts have the same lower bound times m!. If an encoding has |r(P)/m²−c_p/2|>ε, then its chosen cross edge count differs from E_max(N)/2 by at least εm²/2 for all sufficiently large m, since at most O_p(m) edges are internal or involve the remainder. For a block description with capacity E≤E_max, we can regard its cross-edge masks as masks of the E_max available slots with the extra slots forced absent. Thus the number of possible masks in either extreme cardinality event is bounded by

    2^{E_max(N)} exp(−c_{p,ε}m²)

by the elementary binomial tail bound (e.g. Hoeffding for E_max independent fair bits). Multiply by 2^{O_p(m)} block and remainder descriptions, and divide by the lower bound in the residue class. The factor m! cancels in the labelled case. This proves the edge density concentration for Theorem 2.

For p>2, put h=floor(N/2) and use (5). Subtracting from (4), and using floor(N²/4)=N²/4+O(1), shows

    E_max−E ≥ d(p−1)(X−N/2)² + dp I − O_p(1),            (12)

since Σ x_i(1−x_i)≥0. Let

    A'=Σ_{i≤h}(1−x_i),     B'=Σ_{i>h}x_i .

Then A'B'≤I and A'−B'=h−X. If at least εN blocks are not the designated extreme (x_i=1 in the first half, x_i=0 in the second half), each contributes at least 1/d to A'+B'. Consequently A'+B'≥εN/d. If |A'−B'|≥εN/(2d), then |X−N/2|≥εN/(2d)−1. Otherwise

    A'B'=[(A'+B')²−(A'−B')²]/4 ≥ 3 ε² N²/(16d²).

In either case (12) yields E≤E_max−δ' N² for some fixed δ'>0 and all large N. An extreme connected p-element block has one element on one side and p−1 on the other; connectivity forces every one of those p−1 star edges, so it is exactly the type stated in Theorem 2.

Count all posets in a given residue class admitting any adapted extension with ≥εN incorrect blocks. The corresponding block encoding has E≤E_max−δ'N²; there are at most 2^{E_max−δ'N²+O_p(m)} unlabelled encodings by the argument of §2, and at most m! times as many labelled posets. Divide by (1). The exponentially small exceptional fraction proves that **every** adapted extension of a typical conditional poset has the required block profile. This is stronger than asserting existence of a favorable adapted extension; any unfavorable one gives one of the counted low-capacity descriptions. No uniqueness of adapted extension for a typical poset is assumed (uniqueness was only used for the explicit lower families).

## Exact finite diagnostics

The accompanying standalone Node.js program `SoukupPrimeResidueEntropyDiagnostic.js` checks the constructed residue classes by an independent upper-subset dynamic recurrence for linear extensions of height-two posets. It uses deterministic choices of optional masks on primes 2, 3, 5, 7 and 11, including the special middle mechanisms and isolated remainders, and tests the capacity identity and maximum bound on all small block-size vectors in the specified range. The exact replay reports `PASS exact modular linear-extension fixtures: 70; exact capacity identities: 10756`. This is a finite regression check; the general proof is Sections 2–6.

## 7. Scope and references

[S23] David Soukup, *Complexity of sign imbalance, parity of linear extensions, and height 2 posets*, arXiv:2311.02203v1, actual PDF https://arxiv.org/pdf/2311.02203 , Theorems 1.5–1.6, Lemma 4.1 and §4.2. The credited upper exponent and modular cancellation are prior. We supply the lower construction for all p and all nonzero residue classes, its linear-error isomorphism counting, and the comparability-density entropy and typical ordered-block conclusions.

[P26] Igor Pak, *Linear extension numbers of posets of height two*, December 31, 2026, [actual Hexagon manuscript 2612.13580v1](https://hexagonmath.org/pdf/2612.13580v1), Theorem 1.1 and Lemma 2.2. Gives exponential numbers of distinct linear-extension values and differences containing long arithmetic progressions, with bounded-degree highly connected constructions. Different counting object and theorem; credited, no duplication.

[CP24] Swee Hong Chan and Igor Pak, *Computational complexity of counting coincidences*, arXiv:2308.10214, Conjecture 5.17 cited as Soukup Conj.1.4. The conjecture that every sufficiently large integer is a linear-extension number of a height-two poset is not settled here. No almost-completeness or all-prime simultaneous residue claim is made.

The source isomorphism-count convention is retained, and labelled counts are stated separately. The asymptotic results fix the prime and nonzero residue, and constants are not asserted uniform in growing p. Broad initial own-repository and recent exact-source searches found no matching residue-by-residue sharp entropy or lower enumeration beyond the credited p=2 and upper results. Independent mathematical reconstruction passed. Broad own-repository, current-source and refreshed raw WRS14,045/AIRR5,180 priority checks found no matching exact result beyond the noted antecedents.
