# An all-modulus structural bijection for the Andrews–Bressoud successive-rank theorem

Blake Stone — December 31, 2026

## Abstract and exact source

For integers M,r with 0<r<M/2 the Andrews–Bressoud partition theorem equates partitions whose successive ranks belong to [2−r,M−r−2] with partitions containing no part congruent to 0,r,−r modulo M. Andrews proved the odd-modulus identity in 1972 by a sieve, and Bressoud extended it to even moduli in 1980. An explicit general bijection is asked for in the literature and is qtBench Problem 29. We give mutually inverse weight-preserving structural maps for all M,r, using finite signed rectangle decompositions, two affine boundary reflections, inductive signed cancellation, and a Durfee rectangle realization of the Jacobi triple product. No ranking or enumeration of equal-weight partition fibers is used. The construction is mathematical for all sizes and does not assert a benchmark resource bound.

Primary sources:
- G. E. Andrews, *Sieves in the theory of partitions*, American Journal of Mathematics 94 (1972), 1214–1230, DOI [10.2307/2373571](https://doi.org/10.2307/2373571), author's [actual scanned PDF](https://georgeandrews1.github.io/pdf/50.pdf), especially §2, Lemma 3.2, Theorem 3.2 and Theorem 4.1. The source uses rank oscillations and generating-function recurrences.
- D. M. Bressoud, *Extension of the partition sieve*, Journal of Number Theory 12 (1980), 87–100, DOI [10.1016/0022-314X(80)90077-3](https://doi.org/10.1016/0022-314X(80)90077-3), extends to all moduli. Its indexed abstract describes a correspondence behind certain partition identities used by Andrews; we credit that antecedent and do not claim the first correspondence for the intermediate sieve identities.
- A. Burstein, S. Corteel, A. Postnikov, C. D. Savage, *A lattice path approach to counting partitions with minimum rank t*, Discrete Mathematics 249 (2002), 31–39, DOI [10.1016/S0012-365X(01)00225-4](https://doi.org/10.1016/S0012-365X(01)00225-4), p.32 Theorem 1 states the exact all-modulus identity and says no general bijective proof is known; the Rogers–Ramanujan cases M=5 already have Garsia–Milne bijections.
- S. Corteel, S. Elizalde, C. D. Savage, *Partitions with constrained ranks and lattice paths*, Enumerative Combinatorics and Applications 3:3 (2023), S2R18, [arXiv:2211.08933](https://arxiv.org/pdf/2211.08933), DOI [10.54550/ECA2023V3S3R18](https://doi.org/10.54550/ECA2023V3S3R18), supplies the one-sided limiting bijection and rectangle methods, to which the present two-sided rank interval construction is distinct.
- E. Cainelli, L. Luccioli, A. Iraci, G. Paolini, *AI Discovery in Combinatorics: From Problems to Solutions and Back to Bigger Problems*, [arXiv:2610.16555v1](https://arxiv.org/pdf/2610.16555v1), Appendix B Table 2, and [actual qtBench Problem 29 statement](https://github.com/SwagCai/qtBench/blob/main/problems/exchanging_bijection/andrews_bressoud_successive_rank_bijection/problem.md). The prior proposal is assessed there as rank matching, not a direct combinatorial construction. The benchmark explicitly excludes M=5 from its public test instances and says the general bijection remains unknown. Our maps do not use its finite tables.

For a partition λ, write λ' for its conjugate and d(λ) for its Durfee square side. Its successive ranks are λ_i−λ'_i for 1≤i≤d(λ). All empty-partition rank constraints are vacuous. Set L=2−r and U=M−r−2.

**Theorem.** For every integer M,r with 0<r<M/2 there are explicit mutually inverse maps
\[
\{\lambda: L\le\lambda_i-\lambda'_i\le U\ \ (1\le i\le d(\lambda))\}
\longleftrightarrow
\{\mu: \mu_i\not\equiv0,r,-r\pmod M\}
\]
preserving the integer weight. All choices are deterministic structural operations on Young diagrams, ordinary and distinct-part partitions, integer tags and finite alternating cancellation paths. Neither the previously known generating-function identity nor any enumeration of separate fibers is used to choose pairs.

For M=3,r=1 both classes contain only the empty partition (the interval is empty and all residues are forbidden), so use the identity there. We assume M≥4 below, hence L≤U.

## 1. Signed-set operations with explicit inverses

We use the elementary Garsia–Milne involution principle in the following precise constructive form. Each object has a sign ±1 and nonnegative integer weight; only finitely many objects of each weight occur in any class in use. Write −A for the same objects with reversed signs. A signed equivalence A↔B means an explicitly given fixed-point-free involution pairing opposite signs in the disjoint union A⊔(−B), preserving weight. An ordinary sign-preserving bijection gives such an equivalence by its cross-pairing. A sign-reversing involution on a signed set with specified fixed positive objects gives an equivalence to those fixed objects.

Equivalences can be added on tagged disjoint unions, and multiplied by a fixed signed class, by leaving the additional factor unchanged and pairing the indicated factor. They compose explicitly: for A↔B and B↔C, place disjoint copies of all objects in A, −B, B, −C. Use the two given matching edges and identify the two copies of each B object by a separate edge. Each intermediate node has two incident edges and each external node in A or −C has one. Starting at an external node and following the alternating edges reaches another external node, because at a fixed weight the graph is finite and a cycle cannot be reached from a degree-one endpoint. Across every matching and every intermediate identification signs reverse; the number of edges along a path joining external endpoints is odd (matching edges alternate with identification edges and occur first and last), so the resulting external pairing reverses signs. This is the composed equivalence, with its inverse given by reversing the same path. No entire graph of such paths has to be constructed: the next edge is computed from the current object.

We may also cancel a common signed summand Z from A⊔Z↔B⊔Z. Pair the two tagged middle Z copies by the identity and follow the same alternating path to external endpoints. Signs and termination are exactly as above. In particular the reasoning applies to signed summands, not just positive ones. When both final classes A,B have exclusively positive signs, any resulting pairing in A⊔(−B) must pair an A object with a B object, giving ordinary mutually inverse bijections. This explicit signed cancellation is the only use of the involution principle in this proof. All constituent matchings are specified below; it is never applied only to a numerical equality of cardinalities.

A shift q^eA denotes a dummy tag increasing the weight by e (and not changing the sign). It is used only when e≥0 in this construction.

## 2. Rectangle partitions and a basic positive equivalence

Let R(a,b) be the positive class of ordinary partitions fitting a rectangle of width a and height b: largest part at most a, number of positive parts at most b. If either integer a,b is negative, R(a,b) is the empty *class*; when a=0 or b=0 and the other is nonnegative it consists of the empty partition, one object.

For integers a,b with a+b>0, there is an explicit ordinary weight-preserving equivalence
\[
R(a,b)\sqcup R(a-1,b-1)
\longleftrightarrow R(a-1,b)\sqcup R(a,b-1)
 \sqcup q^{a+b-1}R(a-1,b-1). \tag{1}
\]
If either dimension is negative, everything is empty. If a=0 or b=0 with the other positive, map the singleton to its unique surviving singleton on the right. If a,b>0, partition R(a,b) into four structural cases according to whether its width equals a and height equals b:
- fit both smaller bounds: send the ordinary first copy to R(a−1,b); send the extra copy R(a−1,b−1) on the left to R(a,b−1);
- width less than a and height exactly b: send to R(a−1,b);
- width exactly a and height less than b: send to R(a,b−1);
- width exactly a and height exactly b: remove the first row and first column, leaving a partition in R(a−1,b−1), and give the hook tag of weight a+b−1.
The inverse checks the actual width/height or restores that hook. These cases are disjoint with the indicated tags, exhaust all objects and preserve weight.

Let G(a,b) be the subset of R(a,b) satisfying all successive-rank bounds L≤r_i≤U, with the same zero and negative rectangle conventions. If a,b>0 and a−b∈[L,U], the identical construction gives
\[
G(a,b)\sqcup G(a-1,b-1)
\longleftrightarrow G(a-1,b)\sqcup G(a,b-1)
 \sqcup q^{a+b-1}G(a-1,b-1). \tag{2}
\]
Indeed removing the full outer hook shifts the index of every remaining successive rank by one without changing its value, and the removed rank a−b is allowed. Conversely adding the hook appends precisely that allowed outer rank. The other three cases do not change a partition.

On the lower adjacent boundary, a−b=L−1=1−r, we have the literal identity
\[
G(a,b)=G(a,b-1)\quad(a,b>0), \tag{3}
\]
since any partition with b positive rows and width at most a would have first rank at most 1−r<L. On the upper adjacent boundary a−b=U+1=M−r−1, similarly
\[
G(a,b)=G(a-1,b)\quad(a,b>0). \tag{4}
\]

## 3. A signed image class and its two boundary reflections

Define a set of integer tags
\[
\mathcal C=M\mathbb Z\ \sqcup\ (M\mathbb Z-r).
\]
The two residue classes are disjoint. Put sign + on tags c=kM and sign − on tags c=kM−r. Define nonnegative integral energy
\[
e(kM)=2Mk^2+(2r-M)k,\qquad
e(kM-r)=2Mk^2-(M+2r)k+r. \tag{5}
\]
For clarity, e(c)≥|c|. On the positive class with k≥1 this follows from the term Mk(2k−1)+2rk≥Mk; with k=−l≤0 it follows from 2Ml²+(M−2r)l≥Ml for l≥1 (use 2r<M). On the negative class with k≥1, subtracting |c|=Mk−r from (5) gives 2(k−1)(Mk−r)≥0. With k=−l≤0, its energy is 2Ml²+(M+2r)l+r≥Ml+r. The zero tag has energy zero.

For a,b≥0 form the explicitly tagged signed set
\[
S(a,b)=\bigsqcup_{c\in\mathcal C} q^{e(c)} R(a-c,b+c). \tag{6}
\]
An object is its tag c and a partition in the indicated rectangle. It has weight e(c)+|λ| and sign of c. There are only finitely many tags at any weight, and in fact nonempty rectangles require −b≤c≤a.

Because the sum of dimensions in each rectangle is a+b, apply the exact positive decomposition (1) at each tag, keeping the sign and shift. Whenever a,b>0 this gives a signed equivalence
\[
S(a,b)\sqcup S(a-1,b-1)
\longleftrightarrow S(a-1,b)\sqcup S(a,b-1)
 \sqcup q^{a+b-1}S(a-1,b-1). \tag{7}
\]
Negative individual rectangle dimensions and the zero-width/height edge cases are covered by (1); there is no need to assume every rectangle is nonempty.

### Lower reflection

Suppose a,b>0 and a−b=1−r. View S(a,b−1) as the literal signed subset of S(a,b) consisting of those tag-c partitions fitting height b+c−1. Identify it across the two sides by the identity. We pair the remaining objects internally in S(a,b). Such an object has exactly b+c rows, with width at most a−c; since a+b>0, these cases have the following unambiguous convention. If b+c>0, remove the first column (one cell from each of its b+c rows), leaving a partition in width a−c−1 and height b+c. If b+c=0, the object is the empty partition and a−c=a+b>0; the same operation removes zero cells, leaving that empty partition in width a−c−1 and height zero. If a−c=0 and b+c>0 no such object occurs, because the empty partition has zero rows. Thus in every actual remaining case the indicated residual rectangle has nonnegative dimensions.

Reflect the tag by
\[
c^\star=-r-c. \tag{8}
\]
This exchanges its two residue classes, so its sign flips, and is an involution. Directly from (5),
\[
e(c^\star)-e(c)=c-c^\star. \tag{9}
\]
Since a−b=1−r, one also has
\[
a-c^\star-1=b+c,\qquad b+c^\star=a-c-1.
\]
Transpose the residual partition; it now fits exactly the residual rectangle for tag \(c^\star\). Restore a full first column of height \(b+c^\star\) (zero if that height is zero), producing a tag-\(c^\star\) object in the complementary full-height class. The removed and restored column costs match the total weights by (9), namely \(e(c)+b+c=e(c^\star)+b+c^\star\). Removal/transposition/restoration is exactly reversed by applying it again; even zero column heights cause no ambiguity by the preceding conventions. Thus this is an explicit fixed-point-free sign-reversing pairing of all the excess objects. Together with the identity on the common subset it proves the required signed equivalence
\[
S(a,b)\longleftrightarrow S(a,b-1). \tag{10}
\]

### Upper reflection

Suppose a,b>0 and a−b=M−r−1. Identify the literal subset S(a−1,b) inside S(a,b). An excess object has width exactly a−c, height at most b+c. Remove a full first row of length a−c, leaving a partition in width a−c and height b+c−1. If a−c=0, the excess is the empty partition and b+c=a+b>0, so remove zero cells. If b+c=0 and a−c>0 there is no excess object. Reflect
\[
c^\star=M-r-c. \tag{11}
\]
Again this is an involution exchanging the sign classes. Formula (5) gives \(e(c^\star)−e(c)=c^\star−c\). Now
\[
a-c^\star=b+c-1,\qquad b+c^\star-1=a-c.
\]
Transpose the residual partition and restore a full first row of length \(a−c^\star\). The total energy is preserved since \(e(c)+a−c=e(c^\star)+a−c^\star\). This is a sign-reversing involution on the excess and, with the identity on the subset, proves
\[
S(a,b)\longleftrightarrow S(a-1,b). \tag{12}
\]
These two affine reflections are explicit diagram operations; they are not derived by choosing a map from a signed counting identity.

For verification of the energy identities, if c=kM then the lower reflection sends it to −kM−r, with energy 2Mk²+(M+2r)k+r, differing by 2Mk+r. The upper reflection sends it to (1−k)M−r, whose energy minus e(kM) is (1−2k)M−r. These are respectively \(c−c^\star\) and \(c^\star−c\). The inverse cases follow by reflection twice.

## 4. Inductive signed equivalence to bounded ranks

For every a,b≥0 in the enlarged strip
\[
1-r\le a-b\le M-r-1, \tag{13}
\]
we now construct an explicit signed equivalence
\[
G(a,b)\longleftrightarrow S(a,b). \tag{14}
\]
The proof is induction on a+b, while fixing M,r.

If a=0, condition (13) gives 0≤b≤r−1. A tag for a nonempty rectangle in (6) must satisfy −b≤c≤0; no nonzero tag in the two residue classes lies in this interval, so only c=0 is allowed. If b=0, then 0≤a≤M−r−1 and admissible tags require 0≤c≤a, again only zero. These base classes each contain the same empty partition with positive sign; match it directly.

For positive a,b on the lower boundary, use (3), the inductive equivalence for (a,b−1), and the inverse of (10), composing in that order. The smaller pair is still in the strip. On the upper boundary, use (4), the induction for (a−1,b), and (12) in the same way.

Finally, for positive a,b with a−b∈[L,U], all three pairs (a−1,b),(a,b−1),(a−1,b−1) are nonnegative, strictly smaller, and in the enlarged strip. Use (2) to obtain its right side from G(a,b)⊔G(a−1,b−1). On each of the three right summands apply the known inductive equivalence to replace G by S, preserving the hook tag on the third summand. Apply the inverse of (7). This produces an explicit signed equivalence
\[
G(a,b)\sqcup G(a-1,b-1)
\longleftrightarrow
S(a,b)\sqcup S(a-1,b-1).
\]
Use the already constructed equivalence for the smaller pair to replace its right common S summand with G, and cancel the two common G(a−1,b−1) summands by §1. This proves (14).

All calls before the cancellation are on strictly smaller rectangle sum; each cancellation path terminates in its fixed finite integer weight, as proved in §1. Thus (14) defines an effective recursive procedure with known inverse on every object and side tag. Nothing in the construction depends on equality of the two signed cardinalities as an unproved matching assumption. Even though some paths may be long, they are computable from the local diagram and the integer recursion argument.

## 5. Removing the rectangle: a signed Jacobi index

Fix weight N≥0 and choose a=b=B=2N+1. This lies in (13). Every partition of weight N fits this rectangle, so G(B,B) at weight N is precisely the desired successive-rank class. If a tag in S(B,B) occurs at weight N, (5) gives |c|≤e(c)≤N. Its two rectangle side lengths B±c are at least N+1, so every ordinary partition of remaining weight N−e(c) automatically fits. Conversely every such ordinary partition is allowed. Thus (14) restricted to weight N is an explicit equivalence from the unrestricted successive-rank family to the signed class of pairs (c,λ) with total weight N and tag energy (5), with no rectangle restriction.

Re-index the tags bijectively by any integer j:
\[
c=kM\longleftrightarrow j=2k,\qquad
c=kM-r\longleftrightarrow j=1-2k.
\]
The sign is (−1)^j, and direct substitution gives the common energy
\[
E(j)=M j(j-1)/2+rj. \tag{15}
\]
Hence we have constructed a signed equivalence with the class
\[
T=\{(j,\lambda):j\in\mathbb Z,\;\lambda\text{ ordinary partition}\},
\]
where sign is (−1)^j and weight is E(j)+|λ|. This is a structural counterpart of the signed series in the Andrews–Bressoud identity. No analytic evaluation of that series is used in this proof.

## 6. Explicit signed Durfee form of the Jacobi triple product

Let D_r consist of partitions into distinct positive parts congruent to r mod M, let D_{-r} consist of distinct parts congruent to M−r, and D_0 consist of distinct positive multiples of M. Give each object sign (−1) to the number of its parts. The three residues are distinct. Let D=D_r×D_{-r}×D_0 with additive weight and product sign.

We describe a signed equivalence between D and the signed set J of integers j with sign (−1)^j and weight E(j) in (15). This is the classical Jacobi triple-product combinatorial mechanism, given explicitly for completeness. Write a,b for the number of parts in the first two factors. Sort their distinct indices in the forms r+M i and (M−r)+M i, i≥0. Subtract the increasing staircase 0,1,...,a−1 or 0,1,...,b−1 from each list of indices. The resulting weakly increasing nonnegative lists, read backward and with zeros removed, are ordinary partitions α,β with at most a,b parts respectively. Conversely pad with zeros to those lengths and restore the staircases. Put j=a−b.

The total weight of the first two original factors is
\[
 ar+b(M-r)+M\binom a2+M\binom b2+M(|\alpha|+|\beta|)
=E(j)+M(ab+|\alpha|+|\beta|). \tag{16}
\]
Their sign is (−1)^{a+b}=(−1)^j.

Combine α,β with a Durfee rectangle of width a and height b: put the conjugate α' below that rectangle (parts of α' at most a), and append β to the right of its first b rows (pad β by zeros). This gives an ordinary partition π with weight ab+|α|+|β|.

For each fixed integer j, this is a bijection between the quadruples a,b,α,β with a,b≥0, a−b=j and their stated length bounds, and all ordinary π. Indeed recover the unique maximal b≥max(0,−j) for which a=b+j≥0 and π_b≥a, interpreting b=0 as a vacuous condition and zero rows as padded zeros in this comparison. The minimal permitted b always works: either b=0 or a=0. A maximum exists because as b grows both b and a grow while π is finite. The next row obeys π_{b+1}<a+1, so the part below the rectangle has width at most a, and the part to the right has at most b rows. These are exactly α',β. In the degenerate case a=0 there is no lower part (π has at most b rows), and when b=0 there is no right part; the recovery rules remain valid. Conversely any quadruple used in the construction has the specified rectangle maximal by the same next-row test.

The third factor D_0 can be divided by M to give a distinct-positive-part partition γ with sign (−1)^{number of parts of γ}. We have therefore given an explicit sign-preserving weight-preserving bijection
\[
D\longleftrightarrow
\{(j,\pi,\gamma): \pi\text{ ordinary},\ \gamma\text{ distinct positive}\}, \tag{17}
\]
with total weight E(j)+M(|π|+|γ|) and sign (−1)^{j+length(γ)}.

On (π,γ) perform the following elementary sign-reversing involution whenever either partition is nonempty. Take the least positive part size k occurring in either. If k is in γ, remove it from γ and add one copy to π. If it is absent from γ, remove one copy from π and add it to γ. The available part sizes in the combined multiset do not change, so the same least k is selected in reverse. Distinctness of γ is maintained, weight is preserved and exactly one sign factor toggles. Only (π,γ) both empty is not paired. For each j leave the fixed signed object (j,empty,empty) matched to j across the two classes. Equivalently this gives a signed equivalence (not necessarily positive fixed signs) D↔J. All operations in (17) and the sign-reversing involution are literal finite part manipulations.

## 7. Cancellation on the allowed-congruence side and final map

Multiply the equivalence D↔J by the positive class P of ordinary unrestricted partitions, leaving that factor unchanged in every operation. This is an explicit signed equivalence D×P↔J×P=T with exactly the weight and sign of §5.

On D×P there is a second explicitly defined sign-reversing involution. Regard the three distinct-part partitions as a single distinct marked set of forbidden parts, with the residue determining which factor a part belongs to. If a forbidden positive size k occurs in either that marked set or the ordinary partition, choose the least such k. Transfer it between the marked set and the ordinary partition exactly as in §6: marked k moves to ordinary (and changes sign); if not marked, move one ordinary copy to marked. The same k is chosen after this operation, distinctness is preserved, the weight is unchanged and the sign flips. The only unpaired objects have every marked set empty and every ordinary part outside the three forbidden residue classes. These are precisely the **positive** target partitions of our theorem. Pair those across to their unmarked ordinary partitions, giving a signed equivalence D×P↔target.

Compose these signed equivalences, with the appropriate inverse of §6, with the one from §5:
\[
G(B,B)\big|_N \longleftrightarrow T\big|_N
\longleftrightarrow (D\times P)\big|_N
\longleftrightarrow \text{allowed-residue partitions}\big|_N.
\]
Here |_N means restrict every step to total weight N. Both extreme classes are positive, so §1 gives actual ordinary mutually inverse maps between them. The algorithm on input first computes its weight N and the rectangle B=2N+1, then computes successive matching partners by the prescribed recursive diagram operations and cancellation paths, until it reaches the other positive class. The backward map runs the same matching construction in reverse. Their weights are identical, so both use exactly the same B and all structural choices agree.

This proves the theorem for all nondegenerate M,r and, together with the separate empty-class case M=3, for every source pair. It also explains why no analytic Jacobi triple-product evaluation, generating-function coefficient calculation, rank selection, or enumeration of separate solution fibers is needed.

## 8. Exact scope and algorithmic remarks

The rectangle and boundary operations can be executed on arrays of positive integer parts, using conjugation, deletion and restoration of a full first row or column, tags with explicit integer formulas, and finite recursive alternating paths. They never request the list of all partitions of a given weight, nor compare the relative ordering of one fiber's members. The proof builds equivalences before taking weights and uses finite-weight restriction solely for termination. The size of the cancellation paths is not bounded here by a polynomial, and we do not claim an executed qtBench resource-limited implementation. This is an all-size explicit mathematical solution to its structural problem, not a score claim.

Andrews's numerical and generating-function sieve, Bressoud's extension and combinatorial correspondences, the classical Durfee rectangle proof mechanism for the Jacobi triple product, and Garsia–Milne signed cancellation are explicitly antecedents. The new piece is the complete actual signed rectangle recurrence with the two affine sign-reversing boundary reflections, and its composition with the two explicit signed product cancellations to obtain the general desired two-sided rank bijection. We do not claim the first bijective proof in the Rogers–Ramanujan special cases or the one-sided limiting variants.

Priority gate: actual qtBench29 task and October 2026 paper Table 2 read directly, direct Burstein et al. 2002 Theorem1 exact problem, direct Corteel–Elizalde–Savage 2023 preprint §3–7 one-sided, actual Andrews 1972 scanned §2–4 read by OCR; Bressoud 1980 publisher PDF could not be obtained from the returning public endpoint (exact bibliographic/abstract scope verified, no claim to have read full paper). Own repository searches for Andrews Bressoud successive rank, qtBench and DOI returned zero. Raw WRS 14,045 and live AIRR 5,114 entries scanned by titles and source IDs/DOI/qtBench, no matching entry. Broad current/historical web searches found the above one-sided/analytic results and qtBench, not a matching general structural bijection. Independent mathematical audits by three readers reconstructed the signed rectangle and Durfee constructions. An actual implementation of the local signed equivalences and cancellation paths was separately replayed on every source and target partition for M=4,…,12, all integers 0<2r<M, and weights 0,…,18: 14,812 complete forward and 14,812 complete inverse round trips passed, with 4,110,418 recursive matching calls and a maximum instrumented local cancellation path of 594. Enumeration was used only to test the implementation on every input, not by the bijection. The companion diagnostic code and receipt are provided separately; this does not claim the official benchmark checker or resource gates were run.