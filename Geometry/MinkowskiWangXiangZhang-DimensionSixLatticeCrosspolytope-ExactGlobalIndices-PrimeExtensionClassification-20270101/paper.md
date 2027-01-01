# Complete dimension-six lattice crosspolytope classification: ordinary index 256, free index 194

**Blake Stone — January 1, 2027**

## Abstract

Using an exact finite prime-extension classification of torus subgroups, we complete the non-Case-I enumeration left by Wang–Xiang–Zhang's dimension-six lattice crosspolytope work. The unrestricted maximum index is \(256\) in the ordinary problem, strictly larger than the Case-I maximum \(210\), and is \(194\) in the free problem, equal to its Case-I maximum. The missing non-Case-I classes number \(135,658\) in the ordinary problem and \(4,204\) in the free problem, with largest indices \(256\) and \(160\), respectively. There are seven equivalence classes at ordinary index \(256\). The explicit attaining lattice has quotient \((\mathbb Z/16\mathbb Z)^2\). Our complete finite recursion uses projective lines over prime fields, a faithful-coordinate nullspace criterion, exact Lee inequalities, and signed-permutation subgroup inclusion tests; it independently reproduces the previously published Case-I counts. The calculation is self-contained code apart from the credited finite bound and upper Case-I theorem. Source, full transcript, and an optional representative output are supplied for reproducibility.

## 1. Historical problem and precise scope

For \(n\ge1\), let \(O_n=\{x\in\mathbb R^n:\sum_{i=1}^n|x_i|\le1\}\). Consider superlattices \(\Lambda\supset\mathbb Z^n\) of finite index \(N=[\Lambda:\mathbb Z^n]\). A lattice is ordinarily admissible when no nonzero lattice point lies in the interior of \(O_n\); it is freely admissible when its only lattice points in the closed \(O_n\) are \(0,\pm e_1,\ldots,\pm e_n\). We classify up to signed permutations of the coordinates, exactly as in the source enumeration.

The historical problem goes back to Minkowski's lattice octahedra. In dimension six, Wang, Xiang and Zhang, [On the (free) lattice crosspolytope problem in dimension 6, arXiv:2612.28385v1](https://arxiv.org/pdf/2612.28385v1), Sections 2, 6 and 7, give the exact thresholds 194 and 210 for their Case I. Here Case I means, up to a signed coordinate permutation, a lattice basis consisting of five standard coordinate vectors and one extra vector with sixth coordinate \(1/N\). Their Theorem 6.1 and Remark 6.2 give the two existence thresholds and full Case-I class counts: 108,986 free and 410,366 ordinary representatives, excluding the index-one lattice. General non-Case-I computation in dimension six was left outside their enumeration. The current explicit formulation of the question is [Forgotten Open Questions II, question 16, p. 34, Hexagon 2612.08091v1](https://hexagonmath.org/pdf/2612.08091v1#page=34), which asks whether the full six-dimensional maxima equal these Case-I thresholds and requests classification of the missing cases. We use their finite bound \(N\le687\) (Theorem 2.5 and Corollary 2.8) and their established Case-I thresholds, and give a different exact recursion on prime-index extensions instead of coordinate-section recursion. The new classification concerns the vertex-containing lattice problem, not unrestricted densest crosspolytope packing without vertex constraints, nor the higher-dimensional asymptotic conjecture.

## 2. Exact finite torus model

Write \(H=\Lambda/\mathbb Z^6\subset(\mathbb R/\mathbb Z)^6\). It is a finite subgroup of order \(N\); every element has coordinates with denominators dividing \(N\). Conversely every such subgroup gives the unique superlattice obtained by taking its full inverse image under reduction modulo \(\mathbb Z^6\). Write a residue vector \(a\in\{0,\dots,N-1\}^6\) for the torus point \(a/N\) and set
\[
 L_N(a)=\sum_i\min(a_i,N-a_i).
 \tag{1}
\]
The smallest possible \(\ell^1\) norm of a lift of this coset is precisely \(L_N(a)/N\), by independent nearest-integer choices in all coordinates. The zero coset consists of integer points, whose contributions on the closed unit ball are exactly \(0,\pm e_i\). Thus ordinary and free admissibility are respectively the exact finite conditions
\[
 \min_{a/N\in H\setminus\{0\}} L_N(a)\ge N,\qquad
 \min_{a/N\in H\setminus\{0\}} L_N(a)>N .
 \tag{2}
\]
In particular every subgroup of an admissible \(H\) is admissible in the same sense, using its own order as denominator.

A coordinate character on \(H\) is the corresponding coordinate projection to \(\mathbb R/\mathbb Z\). Call it faithful if it is injective. Its image then has order \(N\). We use the following exact equivalence.

**Lemma 1.** A lattice is in Case I if and only if its finite subgroup \(H\) has a faithful coordinate character.

If the displayed Case-I lattice basis has its extra vector with sixth coordinate \(1/N\), that coordinate generates the cyclic group of residues and is faithful. Conversely a faithful coordinate gives \(H\simeq\mathbb Z/N\); one can choose a cyclic generator with that coordinate \(1/N\). It lifts to \(g/N\), where \(g_j=1\) exactly after choosing residues and renumbering the faithful coordinate. Then the six basis vectors consisting of \(g/N\) replacing \(e_j\), and all other \(e_i\), generate the full inverse image: the omitted \(e_j\) equals \(g-\sum_{i\ne j}g_i e_i\), an integer combination of those basis vectors, and the lattice has the prescribed cosets. Its determinant is \(1/N\). This proves the equivalence.

In particular non-Case-I means all six coordinate characters have nontrivial kernels. This includes noncyclic groups, but also some cyclic groups of composite order. One must not replace the non-Case-I condition by noncyclicity.

## 3. Prime-index extensions and the nullspace pruning

For each integer \(N\ge2\), let \(p\) be its smallest prime factor and put \(D=N/p\). Every finite abelian group of order \(N\) has a subgroup of index \(p\): for example by the structure theorem, a nontrivial cyclic primary factor of order a power of \(p\) maps onto \(\mathbb Z/p\). Let \(H_0\) be such a subgroup of an admissible \(H\), with order \(D\). It is ordinarily admissible by (2). Suppose it is already represented up to signed permutations by a lattice \(\Lambda_0\), carrying a genuine rational basis \(Q/D\), where \(Q\) is an integer six-by-six matrix (columns are basis vectors after division by \(D\)). This is possible because \(D\Lambda_0\subset\mathbb Z^6\).

All index-\(p\) superlattice extensions of \(\Lambda_0\) are precisely
\[
 \Lambda=\Lambda_0+\mathbb Z\,\frac{Qa}{pD},
 \qquad [a]\in\mathbb P^5(\mathbb F_p).
 \tag{3}
\]
Indeed \(p\Lambda\subset\Lambda_0\), and multiplication by \(p\) identifies \(p^{-1}\Lambda_0/\Lambda_0\) with \(\Lambda_0/p\Lambda_0\cong\mathbb F_p^6\) in the given basis coordinates. The new subgroup has size exactly \(p\) in that quotient, so is a line. Conversely every line defines such a superlattice. This shows both exhaustiveness and absence of repetition among the extensions of one fixed representative.

For a row of \(Q\), the order of the corresponding coordinate image of \(H_0\) is
\[
 m_i=D/\gcd(D,Q_{i1},\dots,Q_{i6}).
 \tag{4}
\]
This follows by taking the subgroup of \(\mathbb R/\mathbb Z\) generated by that row divided by \(D\), and the fact that the coordinate image of the lattice equals that of its residue subgroup. The coordinate image of the extension has size at most \(p m_i\), because it extends the old coordinate image by a quotient of a cyclic group of order \(p\).

Consequently if \(m_i<D\), the new coordinate cannot be faithful (its image size is strictly less than \(N=pD\)). If \(m_i=D\), the old image is exactly \((1/D)\mathbb Z/\mathbb Z\); the new coordinate remains of order \(D\) precisely when the new generator coordinate \((Qa)_i/N\) belongs to it, equivalently \((Qa)_i=0\pmod p\). Otherwise it acquires a factor \(p\) and is faithful of order \(N\). Thus (3) is non-Case-I exactly when
\[
              a\in W=\bigcap_{i:\,m_i=D}\ker(Q_{i,\cdot}\bmod p).
 \tag{5}
\]
This is an exact linear-algebra restriction over the prime field. The code constructs a basis of \(W\) by Gaussian elimination and enumerates its projective lines. In a basis of \(W\), each line has the unique coefficient vector with first nonzero coefficient equal to one. This explains the complete cover of all admissible non-Case-I extensions without using an optimization heuristic.

For a candidate \(a\), choose its representative with first nonzero coordinate \(a_j=1\) in the original \(\mathbb F_p^6\) basis, taking all other coordinates in \(\{0,\ldots,p-1\}\). This multiplies by a nonzero field element and changes representative only by integral multiples of \(p\), hence leaves (3) unchanged. A genuine basis of \(\Lambda\) is obtained from the basis of \(\Lambda_0\) by replacing its \(j\)-th column by \(Qa/(pD)\). Indeed the removed column equals \(p\) times the replacement minus the combination of the other columns with coefficients \(a_i\); the determinant changes by exactly the factor \(1/p\), since \(a_j=1\). Thus the new numerator matrix over denominator \(N\) has columns \(pQ_{\cdot i}\) for \(i\ne j\) and \(Qa\) in position \(j\), without reducing its entries modulo \(N\). The integer basis is carried forward exactly.

For the minimum norm test, let \(E_0\) be the complete list of denominator-\(D\) residues in \(H_0\). Let \(v=Qa\bmod N\) coordinatewise in least nonnegative representatives. The new list of residues is the disjoint union
\[
             E=\bigcup_{k=0}^{p-1}(p E_0+k v)\pmod N .
 \tag{6}
\]
The index argument proves disjointness and size \(N\). On the old nonzero residues, the minimum Lee weight is exactly \(p\) times the recorded minimum for \(H_0\). On every new coset it is tested by (1). By negation symmetry of \(H_0\) and \(H\), it suffices to test \(1\le k\le\lfloor p/2\rfloor\). The computed minimum over both parts is exact. No floating-point tolerances enter any membership or inequality.

One additional exact reduction is used for \(N=p^2\). Every cyclic group of prime-power order is Case I: if every coordinate of a cyclic generator had a nontrivial kernel, all its numerators would be divisible by \(p\), contradicting its order. Hence a non-Case-I group of order \(p^2\) is the two-dimensional vector space over \(\mathbb F_p\). Choose any nonzero coordinate character; its kernel has order \(p\) and is zero in that coordinate. Thus at \(D=p\) only parent groups with some identically zero coordinate need be considered. Signed permutations preserve this property. The code applies this reduction only when \(D=p\).

## 4. Independent generation of Case-I parents

For every \(D\le210\), we independently generate all ordinary Case-I groups. By Lemma 1, up to a signed permutation they are cyclic groups generated by
\[
                   (1,a_1,a_2,a_3,a_4,a_5)/D,
 \qquad 0\le a_1\le\cdots\le a_5\le\lfloor D/2\rfloor .
 \tag{7}
\]
These bounds lose no group: scale a faithful coordinate to numerator one by a unit modulo \(D\); choose signs for the other coordinates and sort them. For every \(1\le k\le\lfloor D/2\rfloor\), condition (2) reads
\[
 \min(k,D-k)+\sum_{i=1}^5
 \min(k a_i\bmod D,D-(k a_i\bmod D))\ge D.
 \tag{8}
\]
The omitted multiples \(D-k\) have the same weight. The actual code tests these inequalities efficiently by a bitset over the final two coordinates. For clarity: precompute all unordered pairs \(d\le e\) in the allowed range, and for each \(k\) and integer \(t\) the exact bitset of pairs whose total \(k\)-weight is at least \(t\). Iterate all prefixes \(a\le b\le c\) of the other three coordinates. For each \(k\), subtract the weights of \(1,a,b,c\) from \(D\). The intersection of the corresponding pair bitsets, additionally requiring \(d\ge c\), is exactly the set of valid completions \(d,e\). A nonpositive deficit imposes no constraint. The bitset is built by placing each pair in its exact weight bucket and taking cumulative bitwise unions, so there is no approximation. The small implementation chooses the two least-populated required bitsets first, then intersects every remaining required bitset; changing this order does not change the result.

It remains to remove equivalent generators. Two cyclic order-\(D\) subgroups are equivalent under signed coordinate permutations if and only if their generators differ by multiplication by a unit modulo \(D\), signs and permutation. The lexicographically smallest sorted vector of least absolute residues over all unit multipliers is therefore a complete invariant. In Case I it suffices to minimize over the at most six unit multipliers that send an invertible coordinate to \(1\): the vector has some coordinate of least absolute value one initially (and any zeros remain zeros), so a lexicographic minimum over all units must also contain a one. A multiplier sending a coordinate to \(-1\) is equivalent to its own negative for sorted absolute residues. The code includes a candidate of (7) only if its sorted absolute vector equals this canonical vector. Exactly one such prefix/tail tuple exists for that sorted vector (remove one occurrence of \(1\) and sort the rest). The independently computed full ordinary and free Case-I counts are compared against the directly stated counts of Wang–Xiang–Zhang.

For \(D>210\) Case-I ordinary admissibility is impossible by their Theorem 6.1, so those parent lists have only non-Case-I entries. This is the exact credited computational theorem used as input. The new non-Case-I recursion does not assume that all cyclic groups have a faithful coordinate.

## 5. Deduplication, exactness and complete recursion

The non-Case-I extension list is deduplicated up to signed coordinate permutations. For a cyclic extension, existence of a residue vector of order \(N\) is tested directly by \(\gcd(N,a_1,\ldots,a_6)=1\). In that case the sorted absolute canonical vector over every unit is used, including cyclic non-Case-I groups. For a noncyclic extension the code uses cheap invariants to locate possible equivalent representatives. These invariants are the sum of a fixed integer hash of the sorted absolute-coordinate vectors of all group elements, and analogous pair-coordinate signatures recording the multiset of ordered absolute-coordinate pairs. Equal groups after signed coordinate permutation necessarily have equal corresponding invariants. Hash arithmetic is unsigned 64-bit modular arithmetic. Collisions are harmless, because invariants are only used to reject impossible equivalences or choose buckets; they are never used to accept equivalence.

For a candidate \(H\) and an already stored representative \(H'\) of the same order, the code recursively enumerates coordinate permutations consistent with the coordinate image orders and pair signatures. Every actual signed permutation equivalence necessarily obeys these exact rejection conditions. For each completed permutation it tests all 32 sign choices with the first sign fixed positive; this loses no equivalence because a finite subgroup is invariant under simultaneous negation. The signed, permuted residues of every one of the six genuine lattice basis vectors of \(H\) must belong to the sorted exact residue list of \(H'\), by binary search. This is an exact subgroup inclusion test: the lattice basis residue vectors generate \(H\), and the two groups both have order \(N\). Thus inclusion implies equality. Conversely an equivalence is accepted by this test. Each retained noncyclic representative retains the genuine rational basis as well as its entire finite subgroup table. The method produces one representative per signed-permutation class.

Now proceed by increasing \(N\), taking \(p\) the smallest prime divisor and \(D=N/p<N\). For prime \(N\), all finite subgroups are cyclic of prime order and necessarily Case I: at least one generator coordinate is nonzero, hence faithful. There are no non-Case-I groups in that order. For composite \(N\), take every stored representative at order \(D\), enumerate the projective lines (5), and keep only the exact ordinary-admissible extensions (6), with equivalence removal as just proved. In addition add the complete Case-I list if \(N\le210\). This induction covers **every** ordinary-admissible group at order \(N\): any non-Case-I group has a subgroup of index \(p\), which is ordinary admissible; a signed permutation sends it to a previously retained representative, taking the larger group's lattice to an extension in (3), where (5) holds and (6) passes. The prime-square zero-coordinate choice is handled as in Section 3. Conversely every accepted group has the stated order, admissibility and classification. The list automatically identifies free admissible groups through their exact recorded minimum; no separate search is needed. Thus the same recursion simultaneously classifies them.

The finite range \(N\le687\) from the cited source bounds every ordinary or freely admissible six-dimensional vertex-containing lattice. By the above induction, the output is complete for all orders, and the maximum admissible orders are exactly the largest recorded indices after including the credited Case-I thresholds. This establishes the proof reduction to a finite executable calculation.

All acceptance conditions use integer arithmetic. To bound implementation arithmetic, for an extension \(D\to pD\) the maximum absolute numerator entry grows by at most \(6p\), while the denominator grows by \(p\). From a Case-I parent of denominator at least two, the depth is at most \(\lfloor\log_2 687\rfloor=9\). Hence every retained basis numerator is bounded by \(687\cdot6^9<2^{33}\), and products and row sums during basis replacement satisfy the same bound (with one extension accounted for). They are computed with signed 64-bit integers. Reduced residues and Lee numerators fit easily in signed 32-bit integers; the products of index and coordinate are less than \(687^2\). Residue vectors are packed losslessly in 60 bits, using ten bits per coordinate. All group equality checks are exact on these packed integers. Any runtime value reported is for reproducibility only and is not used by the mathematical tests.

## 6. Exact output and full answer

The complete C++17 program is supplied as `check.cpp`. Build and run it with

~~~sh
g++ -O3 -std=c++17 check.cpp -o check
./check 687
~~~

The optional argument `dump` after the cap outputs all the retained non-Case-I representatives, one line per class:
\[
  \texttt{CLASS}\quad N\quad \min L_N \quad
  \mathbf1_{\{H\text{ cyclic}\}}\quad
  (\text{36 row-major entries of }Q).
\]
The corresponding superlattice has genuine basis matrix \(Q/N\). This is a full reproducible classification, not just a search over selected quotient groups. The default run gives per-index Case-I and non-Case-I counts, counts of non-Case-I cyclic and free classes, and candidate/pass totals, followed by the complete summary.

The exact full-range run produced these aggregate counts (index-one lattice excluded throughout):

| Class type | Ordinary classes | Free classes | Largest ordinary index | Largest free index |
|---|---:|---:|---:|---:|
| Case I | 410,366 | 108,986 | 210 | 194 |
| Non-Case-I | 135,658 | 4,204 | 256 | 160 |
| All (index \(>1\)) | 546,024 | 113,190 | 256 | 194 |

Of the 135,658 missing ordinary classes, 8,798 are cyclic; the others are noncyclic. The last non-Case-I index admitting a free representative is 160, with exactly one free class there. There are no ordinary classes of any kind above index 256. In particular the only indices above the Case-I ordinary maximum with any ordinary classes are:

| Index | Non-Case-I ordinary classes | Non-Case-I free classes |
|---:|---:|---:|
| 216 | 15 | 0 |
| 250 | 2 | 0 |
| 252 | 1 | 0 |
| 256 | 7 | 0 |

The ordinary and free Case-I counts agree exactly with the independent previously reported counts in Remark 6.2 of Wang–Xiang–Zhang, an especially useful regression check of the separate bitset enumeration. The non-Case-I recursion enumerated 71,926,424 projective extension candidates; 643,534 passed the Lee inequalities before equivalence removal. The Case-I search examined 10,922,344 prefix triples, obtained 1,286,871 passing completions before canonical equivalence selection, and retained the exact counts in the table. The run finished in 43.417 seconds on the executed C++17 build (g++ 14.2.0, optimized; runtime is diagnostic only). The full per-index transcript is included. The executed source SHA-256 is

~~~text
0b45ca593330987c8c86ed82afa6e8701af3ee5cad4a610c11f50242e7c84cc6
~~~

The explicit ordinary index-256 witness, independently verifiable without the main classification, is
\[
 \Lambda=\mathbb Z^6+\mathbb Z a/16+\mathbb Z b/16,\qquad
 a=(1,0,4,2,8,1),\quad b=(0,1,2,4,1,8).
 \tag{9}
\]
The first two coordinates give injective parameters \(i,j\in\mathbb Z/16\mathbb Z\) and hence index 256. The exact Lee numerator histogram in this denominator is \(0:1,\ 16:54,\ 20:24,\ 24:84,\ 28:64,\ 32:17,\ 36:8,\ 40:4\). All 255 nonzero cosets have norm at least one. The quotient is not cyclic, so by Lemma 1 it is not Case I. The witness alone disproves the anticipated unrestricted equality with 210, independently of the global upper bound; its elementary proof is also recorded in the [immutable explicit-witness companion](https://github.com/blakestone-x/math/blob/488226004906554862c88899de3dc2f7aa8070a9/Geometry/MinkowskiWangXiangZhang-DimensionSix-Index256OrdinaryAdmissibleExplicitWitness-20270101/paper.md).

For clarity the free index lower bound 194 can be verified directly from the published Case-I cyclic generator \((35,61,75,81,91,1)/194\): the minimum Lee numerator over its 193 nontrivial multiples equals 196, hence it is freely admissible. Together with the exhaustive absence of any free class above 194, this gives the free maximum.

**Theorem.** The exact dimension-six unrestricted vertex-containing lattice crosspolytope indices are
\[
                         p_6=256,\qquad p_6^*=194 .
\]
The tables above give the complete non-Case-I signed-permutation classification counts; the accompanying finite procedure outputs a representative basis for every missing class. The equality with the Case-I ordinary index 210 is false, whereas the equality with the Case-I free index 194 is true.

As a direct interpretation, for translated half-size crosspolytopes \(O/2\) at the vertices of such a superlattice (equivalently a lattice containing the standard vertices under the stated normalization), the largest ordinary packing density in this vertex-containing class is \(256/720=16/45\). We do not make a claim about unrestricted translative or lattice packing density without this vertex condition. Nor do these results give the requested asymptotic growth in dimension tending to infinity.

## 7. Attribution

The geometric lattice formulation and finite admissibility tests are classical, and Wang–Xiang–Zhang's coordinate-section recursive classification, their published Case-I computation, and their Blichfeldt upper bound are credited explicitly. The new computational proof is the fixed-dimensional order recursion by prime-index extensions with the exact faithful-coordinate nullspace restriction, together with the exhaustive non-Case-I enumeration and full resulting six-dimensional maxima. It does not reassert priority on their Case-I results. The current historical question is the modern question 16 in the cited compilation.

The explicit index-256 witness was independently replayed in Python and JavaScript by multiple separate reviewers. The full finite proof and its correspondence with the exact executable received four independent cold mathematical reconstructions. Multiple independent full-range C++17 executions reproduced every summary count, including all 71,926,424 extension candidates, all 643,534 passing candidates before deduplication, all Case-I counts, the missing class counts, and both extrema. The actual primary PDF's Corollary 2.8, Theorem 6.1 and Remark 6.2 were checked directly. A fresh source and registry search did not surface a matching full-dimensional-six non-Case-I classification. Matching the previously reported Case-I counts is a regression check, not a substitute for the completeness proof.

## 8. Independent all-output basis audit and seven extremal classes

A second program, `verify_dump.cpp`, was written separately from the classifier and checks the actual output matrices, not its extension or deduplication data structures. Run

~~~sh
./check 687 dump > classes.log
g++ -O3 -std=c++17 verify_dump.cpp -o verify_dump
./verify_dump classes.log
~~~

As throughout, compile without disabling assertions. For every one of the 135,658 missing ordinary classes this independent checker:

1. computes the determinant of the dumped integer basis numerator \(Q\) by fraction-free Bareiss elimination with checked signed 128-bit arithmetic, asserting exact divisibility at each step and \(|\det Q|=N^5\);
2. independently generates the entire residue subgroup from the six columns of \(Q\) modulo \(N\), by repeatedly adjoining cosets of each generator to the subgroup generated by the preceding columns, asserting all newly added residue points are distinct and final cardinality exactly \(N\);
3. recomputes the exact minimum in (1) over every nonzero group point, verifies ordinary admissibility and the recorded free/ordinary classification, and checks the recorded cyclicity by testing for an element of order \(N\);
4. checks directly that every coordinate projection has image order \(<N\), hence every dumped class is genuinely non-Case-I.

The determinant and residue-order tests together independently confirm that the dumped basis \(Q/N\) generates the full superlattice of those residue classes (the lattice spanned by the columns is contained in that full inverse image and has the same covolume \(1/N\)). This auxiliary checker has no dependence on the code of the primary classifier and does not use its hash invariants.

It also independently tests inequivalence of each of the 21 unordered pairs of the seven displayed extremal index-256 instances, going through all coordinate permutations and signs modulo simultaneous negation. Inclusion of basis generators is tested directly in the independently computed residue sets. All 21 pairs are inequivalent; this direct extremal check requires no hash or signature pruning. The exact output was

~~~text
PASS determinant+residue generation 135658 ordinary, 4204 free, 8798 cyclic; max noncase ordinary 256, free 160; 21 extremal pair inequivalences by all signed permutations
~~~

This corroborates the completeness argument and separately guarantees the validity of every output representative. Completeness still follows from the induction in Sections 3–5, not merely from validation of the retained candidates.

For additional structural information, the seven extremal classes have the following abstract quotient types, as determined by the exact element-order distribution of their independent residue lists:

| Quotient \(\Lambda/\mathbb Z^6\) | Number of extremal equivalence classes |
|---|---:|
| \((\mathbb Z/16)^2\) | 2 |
| \(\mathbb Z/4\times(\mathbb Z/8)^2\) | 1 |
| \(\mathbb Z/2\times\mathbb Z/8\times\mathbb Z/16\) | 2 |
| \((\mathbb Z/2)^2\times(\mathbb Z/8)^2\) | 2 |

For a finite abelian \(2\)-group the sequence of the numbers of elements killed by \(2^k\) determines the invariant-factor exponents, because its base-two logarithm is \(\sum_j\min(k,e_j)\) for factors of order \(2^{e_j}\). The four sequences of nonidentity element-order counts at orders \(2,4,8,16\) are respectively \((3,12,48,192)\), \((7,56,192,0)\), \((7,24,96,128)\), and \((15,48,192,0)\); their multiplicities are \(2,1,2,2\). Each sequence together with the identity has total 256, and the above factor types follow immediately from these cumulative counts.
