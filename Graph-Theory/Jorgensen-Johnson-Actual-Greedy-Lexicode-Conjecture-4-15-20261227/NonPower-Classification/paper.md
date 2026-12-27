# The actual middle-Johnson greedy lexicode is intersecting exactly at powers of two

27 December 2026. Mathematical companion: two independent internal mathematical/source audits passed. This complements the separately frozen proof of Jørgensen's literal Conjecture4.15; not a separate original-problem count. No claim about optimal **other** clique covers, and no solution of Question4.16.

## 1. Exact classification and scope

For each integer k≥2, let L_k be the constant-weight distance-four lexicode obtained by the source's greedy lexicographic vertex order in J(2k,k−1), equivalently the set of zero-Welter positions with k−1 coins on the labels U_k={0,...,2k−1}. Then

**L_k is pairwise intersecting if and only if k is a power of two.**

For every k≥2 not a power of two, the proof constructs two explicit disjoint members of the actual lexicode by a recursion of depth at most log_2 k. In particular the source's specific doubling construction of clique partition, which associates both a star and its complementary top to every greedy codeword, cannot produce a disjoint clique partition at **any** non-power-of-two k. This is stronger than just showing that greedy cardinalities may fail at some k; we do not assert a cardinality formula or strict cardinality inequality in the non-power case. Other optimal clique partitions may exist, and indeed source knows k=6 has Catalan optimum.

Primary source Søren Fuglede Jørgensen, *On the clique covering numbers of Johnson graphs*, Designs, Codes and Cryptography 93 (2025),3689–3705, DOI10.1007/s10623-025-01663-3, arXiv:2502.15019v1 §4 p10, Conjecture4.15 and Question4.16. The parent proof of power-of-two intersecting and exact greedy code size is
[the parent proof](../paper.md)
(exact11625B SHA17e375ba7faef0e3e98e8effaaa4cb2f2e4ed8155dcff338ccdb0419abaa1f0f). Alex Chan Oct24 2026 SSRN7674638 already proves the power-of-two optimal Catalan partition using a different code, and is fully credited, not displaced.

## 2. Classical input and parity recurrence

Classical Welter Sprague–Grundy function for finite set S of nonnegative labels is
$$
W(S)=\bigoplus_{x\in S}x\oplus
\bigoplus_{\{x,y\}\subset S} N(|x-y|),\qquad N(a)=a\oplus(a-1),
$$
with all unordered distinct pairs and XOR. Its relation to the actual greedy code is classical Conway–Sloane 1986, Theorems9,10; exact SG formula Welter/Sato as cited in Irie arXiv1604.07214v3 Eq1.1 p1. Both primary sources checked in parent; no new game theory asserted. Greedy equivalence uses that Johnson neighbors differ by one replacement, and the earlier sorted tuple is the one obtained by decreasing that label.

Write the even and odd reduced sets of S as
$$
E=\{x/2:x\in S,\ x\text{ even}\},\qquad
O=\{(x-1)/2:x\in S,\ x\text{ odd}\}.
$$
They need not be disjoint from each other, and m=|S|. The score has the elementary recursion
$$
W(S)=\left(|O|+\binom m2\bmod2\right)+
 2\bigl(W(E)\oplus W(O)\bigr).                 \tag{1}
$$
Indeed each pair correction is odd, hence bit zero of W(S) is parity of |O|+binom(m,2). For a same-parity pair, N(2a)=1+2N(a), by the v_2 formula. For opposite parity, difference odd so mask N=1 has zero high bits. The singleton high bits are labels reduced by division by 2. XOR of the high bits is therefore exactly W(E)⊕W(O). This proves (1), including empty reduced sets with W(empty)=0.

Two elementary facts:
- A consecutive block {0,...,m−1} is terminal in the coin game and so has W=0. Adding such a terminal prefix of length s to the translated set s+T preserves W(T), since prefix coins are immovable and the other coins have all legal decreasing moves among the positions at least s. Thus the entire game graph is isomorphic to that for T.
- If m is even and a≥0 is even, the consecutive block {a,...,a+m−1} has W=0. Pair correction depends only on differences, hence same as terminal block. Singleton XOR is also the same: pair adjacent even/odd labels, each pair XOR1, and m/2 identical pairs in either block.

## 3. Explicit disjoint witnesses: every odd k≥3

Here m=k−1 even and both starts 0 and k+1 even. Take
$$
 A=\{0,\ldots,k-2\},\qquad B=\{k+1,\ldots,2k-1\}.
$$
Each has k−1 labels; they are disjoint in U_k, omitting {k−1,k}. Both have W=0 by the consecutive-block fact. Thus every odd k≥3 fails intersecting, regardless of the value of its clique-cover number.

## 4. Even base case k≡2 mod4, k≥6

Write k=2l with l≥3 odd. Define explicit disjoint m=k−1 sets
$$
 A=\{0,\ldots,k-4\}\cup\{k-1,k\},
 \qquad B=\{k-2\}\cup\{k+2,\ldots,2k-1\}.
$$
Both have k−1 elements, lie in U_k and omit exactly {k−3,k+1} between them. For A the consecutive prefix has size s=k−3; remaining labels subtract s to {2,3}. This has score W({2,3})=2⊕3⊕N(1)=0. Prefix lemma gives W(A)=0.

For B its even reduced set is E={l−1}∪R and odd reduced set O=R, where R={l+1,...,2l−1}, size l−1. The low bit in (1) is zero because m=2l−1 and |O|+binom m2=(l−1)+(2l−1)(l−1)=2l(l−1) is even. Compare the two high scores:
$$
W(E)\oplus W(O)
 =(l-1)\oplus\bigoplus_{y=l+1}^{2l-1} N(y-(l-1))
 =(l-1)\oplus\bigoplus_{a=2}^{l} [a\oplus(a-1)]
 =(l-1)\oplus l\oplus1=0.
$$
The XOR telescopes, and l odd means l⊕1=l−1. Thus W(B)=0. This is actual Welter-zero disjoint pair for every k≡2 mod4 except k=2 (which is a power of two and intentionally excluded). At k=6 the sets are {0,1,2,5,6} and {4,8,9,10,11}; no asymptotic or computer assumption.

## 5. Doubling lift for all remaining even nonpowers

Suppose l≥2 is even and not a power of two, and there are disjoint zero-Welter subsets X,Y of U_l of size l−1. For k=2l form
$$
 A=\{2a:0\le a\le l-1\}\cup\{2x+1:x\in X\},
 \qquad B=\{2b:l\le b\le2l-1\}\cup\{2y+1:y\in Y\}.
$$
They have 2l−1=k−1 elements and are disjoint: the even blocks partition all available even positions, the odd positions use X,Y disjoint, and different parities never collide. The reduced even sets are consecutive blocks of even length l at even starts 0,l, hence both W=0. The odd reduced sets X,Y have W=0 by induction. Their low bit in (1) vanishes just as in §4 because both have l−1 odd labels, with total m=2l−1. Thus W(A)=W(B)=0.

For every even non-power k=2^s a, a≥3 odd, s≥1, the base k0=2a≡2 mod4 applies. Repeatedly doubling (s−1 times) covers k. Combined with §3 this proves explicit disjoint codewords in every non-power k≥2. The positive direction k power2 is parent theorem, via XOR-translation and first-differing-bit. Thus exact all-integer intersecting classification.

Given disjoint A,B∈L_k, choose one omitted label t∈U_k\(A∪B), possible since both have size k−1. Then X=A∪{t} belongs to star A_A and to complementary top B_{B^c} simultaneously. Thus the source's full greedy star/top family contains intersecting cliques and cannot be a partition. This does **not** rule out a subfamily or different code/cover attaining the Catalan lower bound, and does not infer any strict inequality about θ for these k.

## 6. Exact diagnostic and prior

Standalone exact integer diagnostic /agent_notes/Jorgensen-Johnson-Graph-Lexicode-NonPowerOfTwo-Disjoint-Witness-Exact-Checker-20261227.js 905B SHAc060b11488ed60c9014d800d6b38156538d12f516ac2894cbae9da70bbb8ac68 verifies all 247 non-power k in [2,256]: sizes/ranges/disjointness and W(A)=W(B)=0 by direct unordered-pair masks, 5,441,174 exact pair terms, independent of recurrence use in proof. Uses safe 32-bit XOR only for these small labels; mathematical recursion unrestricted k.

Source and classical SG prior as parent. Targeted direct current searches for Welter, disjoint lexicode, non-power-two, Jørgensen C4.15 find original/Chan and no matching converse classification; specialty archive completeness not established. Current repo gate exact source 2502.15019 and broad Welter lexicode zero at eea557fa… in parent, repeat on release. The additional structural result is iff intersecting for the actual greedy code, not the value of non-power clique covering. No external priority or acceptance claim.
