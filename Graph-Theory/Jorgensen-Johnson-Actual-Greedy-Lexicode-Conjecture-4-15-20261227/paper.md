# Jørgensen's exact power-of-two greedy lexicode conjecture via the Welter game and the first differing bit

27 December 2026. Two independent internal mathematical/source audits passed; priority provisional. This proves the **greedy lexicode assertions** that remain beyond the October 2026 explicit Catalan partition prior. No first Catalan-clique-cover claim.

## 1. Source and exact scope

Søren Fuglede Jørgensen, *On the clique covering numbers of Johnson graphs*, Designs, Codes and Cryptography 93 (2025), 3689–3705, DOI10.1007/s10623-025-01663-3, arXiv:2502.15019v1 (20 February 2025), https://arxiv.org/pdf/2502.15019. Source §4, printed p10 Conjecture 4.15 explicitly requests that for every power of two k>1, the actual constant-weight binary lexicode in J(2k,k−1), obtained by inspecting the subsets in lexicographic order and greedily choosing nonadjacent ones, have cardinality C_k/2 and consist of pairwise intersecting sets. Here C_k=binom(2k,k)/(k+1). These assertions imply an independent set of size C_k in source auxiliary graph JK(2k,k−1), hence θ(J(2k,k))=C_k. Source verifies k=2,4,8,16 computationally and Remark4.14 specifically points to Conway–Sloane and Welter's game.

**Important distinct prior:** Alex Chan, *A Catalan Clique Partition of Middle Johnson Graphs at Powers of Two*, Harvard Business School Working Paper 27-042, dated 24 October 2026, SSRN abstract 7674638 (posted 3 November), DOI10.2139/ssrn.7674638, https://papers.ssrn.com/sol3/papers.cfm?abstract_id=7674638, already gives an explicit complement-invariant optimal clique partition for every power of two k using Graham–Sloane constant-weight XOR codes. The author's abstract explicitly distinguishes that theorem from establishing the code equals the greedy lexicode. The author's website https://www.alexchan.net/ lists this manuscript as revisions requested. The present proof establishes both literal greedy assertions, not just existence of an optimal partition, and fully credits Chan for the earlier Catalan conclusion. No assertion that our greedy code equals Chan's code; for example Welter's pair corrections are essential in general. No resolution of source Question4.16 for every even k.

## 2. Actual lexicode and the Welter function

Write U={0,1,...,2^d−1} with d≥2, k=2^{d−1}, m=k−1 odd. Changing source labels from 1,...,2k to 0,...,2k−1 preserves their order and intersection. On m-subsets, Johnson adjacency means replacing one label by another, or Hamming distance two. Greedy lexicode is therefore the distance-four code obtained from lexicographic order of the sorted m-tuples.

Classical Welter's coin game has positions sets of m distinct nonnegative integers, with legal move replacing one label x by an unoccupied y<x. Its exact Sprague–Grundy integer is
$$
 W(S)=\bigoplus_{x\in S}x\;\oplus\!
 \bigoplus_{\{x,y\}\subset S}(2^{v_2(x-y)+1}-1),                 (1)
$$
where ⊕ is binary XOR, v_2(x−y) is the exponent of 2 dividing the nonzero difference, and all unordered distinct pairs occur once. This is a classical theorem, not proved anew. For exact primary formula see Yuki Irie, *p-Saturations of Welter's Game and the Irreducible Representations of Symmetric Groups*, arXiv:1604.07214v3 (16 June 2016), printed p1 Eq(1.1), https://arxiv.org/pdf/1604.07214, which credits original Welter and independent Sato for the same formula, using N_2(a)=a⊕(a−1). For positive a, N_2(a)=2^{v_2(a)+1}−1 since subtraction of one toggles the lowest v_2(a)+1 bits; hence (1) exactly. Also John H. Conway and Neil J.A. Sloane, *Lexicographic codes: error-correcting codes from game theory*, IEEE Trans. Inform. Theory 32 (1986),337–348, DOI10.1109/TIT.1986.1057187, https://www2.kenyon.edu/Depts/Math/Aydin/Teach/Sp21/328/Lexicodes.pdf, printed pp345–346 Theorems9,10, gives the exact constant-weight greedy/zero-Welter equivalence. Source Jørgensen cites that work.

For completeness the equivalence with the finite source's actual order can also be checked immediately from the winning-position property. If two m-subsets are Johnson neighbors, one is obtained from the other by moving its unique differing label to the smaller one. The earlier sorted tuple in lexicographic order is exactly the result of that decreasing move. The finite game on U has the same options and Grundy values as the infinite strip restricted to U, since every move decreases a label and stays in U. By induction along the chosen finite lex order, the greedy rule includes S iff none of its earlier Johnson neighbors is included, i.e. no legal move from S leads to a zero-Grundy position. The mex characterization of SG makes this exactly W(S)=0. Thus
$$
\mathcal L=\{S\subset U: |S|=m,\ W(S)=0\}.
$$
This argument works for any linear order orienting each Johnson edge from smaller replacement to larger. If the alternative word-lex convention lists coordinates in reverse priority and reverses the label ordering, reflecting all labels gives an isomorphic code and the same cardinality and intersection conclusions. No assumption that the actual lexicode is a prescribed XOR-syndrome class.

## 3. Exact uniformity of all Welter values on dyadic ground sets

The following argument proves a slightly more general identity: for every odd m between 1 and 2^d, each SG value in U occurs equally often among its m-subsets.

For any t∈U, the map x↦x⊕t is a bijection U→U. It preserves v_2(x−y), because for every j the equality of lower j binary digits of x and y is equivalent to equality after applying the same XOR; this is precisely the congruence x≡y mod2^j. Thus all pair correction terms in (1) stay fixed. Since m is odd, the singleton XOR transforms by
$$
 \bigoplus_{x\in S}(x\oplus t)=(\bigoplus_{x\in S}x)\oplus t.
$$
Consequently W(S⊕t)=W(S)⊕t. Every SG value lies in U: all labels below 2^d, and for distinct labels v_2(x−y)≤d−1, giving pair masks less than 2^d. For any u,v∈U the bijection t=u⊕v carries the fiber W=u onto W=v. Partitioning the binom(2^d,m) subsets into 2^d equal fibers proves
$$
 \#\{S:|S|=m, W(S)=v\}=2^{-d}\binom{2^d}{m}\quad(v\in U).
$$
In particular, for m=k−1 odd,
$$
 |\mathcal L|=\frac1{2k}\binom{2k}{k-1}
 =\frac1{2(k+1)}\binom{2k}{k}=C_k/2.              (2)
$$
The power-of-two property is essential to the closure under all XOR translations; no arbitrary 2k claim is inferred.

## 4. Pairwise overlap: use the first differing bit of the two omitted labels

Suppose to the contrary that A,B∈L are disjoint. Their sizes equal k−1 odd; their union omits exactly two distinct elements c,d' of U. Set j=v_2(c−d'), so 0≤j≤d−1 and c,d' agree modulo 2^j but have opposite bit j. Partition U into residue classes r modulo 2^j, each of even size h=2^{d−j}. Let a_r=|A∩r|, b_r=|B∩r| and s_r=a_r+b_r. All s_r even: all equal h except a single class containing both omitted labels, where s_r=h−2.

From (1), bit j of a pair mask is 1 exactly if that pair's labels are congruent modulo 2^j. Therefore the XOR of the jth pair-correction bits for A and B is the parity
$$
 P=\sum_r\left[\binom{a_r}{2}+\binom{b_r}{2}\right]
 =\sum_r \binom{s_r}{2}-\sum_r a_rb_r\pmod2.       (3)
$$
Since s_r is even, a_r and b_r have the same parity, giving
$\sum_r a_rb_r\equiv\sum_r a_r=|A|\equiv1\pmod2$.
For the intact U, the number of unordered pairs congruent modulo 2^j is $2^j\binom h2$, an even integer: when j≥1 the prefactor even; at j=0 the capacity 2^d is divisible by 4 because d≥2. Removing the two congruent labels changes this total by
$$
 \binom h2-\binom{h-2}{2}=2h-3
$$
which is odd even at h=2. Thus $\sum_r\binom{s_r}{2}$ is odd. Equation (3) gives bitlevel pair correction P=0.

The singleton XOR bit j for A∪B is instead 1: among all labels U precisely 2^{d−1} have bit j=1, an even number, while the two omitted labels have opposite bit j and therefore remove precisely one such label. Since A,B disjoint this is exactly the bit j in the XOR of their singleton contributions. Adding the pair correction 0, equation (1) yields **bit j of W(A)⊕W(B) equals 1**, contradicting W(A)=W(B)=0. Hence every pair of selected sets intersects. This handles j=d−1 (capacity h=2) unchanged, as well as k=2 where m=1 and the code consists of the sole label 0, making pairwise overlap immediate.

This proves both actual greedy assertions of Conjecture4.15.

## 5. Consequence for Johnson clique covers, with prior credits

For each S∈L, define two cliques in the middle Johnson graph J(2k,k):
$$
 A_S=\{X\subset U:|X|=k, S\subset X\},\qquad
 B_{S^c}=\{X\subset U:|X|=k,X\subset U\setminus S\}.
$$
Each has k+1 members. Distinct stars A_S,A_T disjoint because distinct lexicode words differ by at least two replacements, so |S∪T|≥k+1; tops disjoint by complementation. A star and top can overlap only if S∩T=∅; impossible by §4 (also S=T nonempty). Therefore all 2|L| cliques disjoint, of total size C_k(k+1)=binom(2k,k); they partition the whole graph and are paired by complementation. Every clique of J(2k,k) has ≤k+1 vertices by the source maximal-clique classification: fixing two adjacent X=A∪{x},Y=A∪{y}, a common neighboring k-set either contains A or lies in A∪{x,y}; if a clique has a member not containing A, no member containing A except X,Y can lie outside A∪{x,y}. Thus each clique contained in a star or top, sizes k+1. The partition realizes the trivial Catalan lower bound. This is precisely the source code-clique correspondence, and the Catalan equality/explicit complement-invariant partition at powers of two was already obtained by Chan. Here it is realized by the **specified actual greedy lexicode**, as conjectured. No separate result count for the already known equality or general complement-invariant optimal partition.

## 6. Reproduction and final prior scope

An independent finite diagnostic of the proof uses actual greedy subset selection (not precomputed code) using the set of all already covered (m−1)-subsets, and separately computes (1) by XOR masks d⊕(d−1). For n=4,8,16 all odd m∈[1,n−1], it verifies equality of the greedy acceptance bit with W=0 for all 32904 subsets (8+128+32768), uniform histogram for every SG value, pairwise intersections in the middle-minus-one cases, and exact full clique partitions. The middle-minus-one zero counts are 1,7,715, matching C_2/2,C_4/2,C_8/2. Exact checker /agent_notes/Jorgensen-Johnson-Graph-Welter-Lexicode-Exact-PowerOfTwo-Greedy-Checker-20261227.js 1342B SHA25fd6982d06e710960120be7136c0f63d6bbe23bc2a12091146ff57179bf76b1. This is a finite diagnostic only; proof above handles arbitrary d and relies on classical SG theorem.

Direct current primary arXiv2502.15019 v1, publisher DOI links, CS1986 primary Theorems9,10 and Irie2016 Eq1.1 inspected. Direct Chan SSRN and author homepage establish exact prior and distinction. Conventional searches for Jørgensen, Welter, lexicode, Catalan, Conjecture4.15, current title and source ID find the original and Chan, but no matching proof of the greedy assertion. Indexed WRS/Hexagon/aiXiv terms yielded no match; direct archive completeness not established. Current repo code search at indexed main eea557fa0e99e6d24370546ff64968856465e0c9 for exact source ID 2502.15019, Jorgensen clique covering Johnson, Welter lexicode yielded zero; A Catalan Clique Partition Middle Johnson generic query only unrelated archive. Priority provisional, no contact or accepted novelty claim. The proof is an elegant consequence of classical Welter's formula and parity of residue classes; it does not claim new SG theory or first power-of-two Catalan partitions.
