# Canonical basis reduction for seventeen Sidon sites of binary dimension eight

This is a finite reduction, not an exclusion by itself. It applies whenever an all-root split residue-\(\mathbb F_{64}\) candidate has 17 Sidon digit sites of full binary affine dimension eight. For example, the eight-mono-hue full-affine branch has Sidon occupancy by the pinned [Sidon theorem](https://github.com/blakestone-x/math/blob/33b377bdffd6cc65d91ae90297b7951cd52ca03c/Erdos-132-convex-lattice/erdos132-f64-eight-mono-hues-sidon.md).

## Standard model and the unique deletion class

Use [Gábor P. Nagy, *On the minimum Hamming distance between vectorial Boolean and affine functions*, Table 2 and §5.2](https://publicatio.bibl.u-szeged.hu/37459/1/NagyOntheminimumHammingdistancebetweenvectorialBooleanandaffinefunctions2025.pdf#page=12) as an external classification input. It lists all complete binary Sidon sets in dimension eight up to affine equivalence. Only one class has at least 17 elements, of size 18. Thus every 17-site Sidon set in that dimension extends to the unique class of 18. The earlier [Czerwinski–Pott Proposition 2.8](https://doi.org/10.3934/amc.2023054) gives the possible maximal sizes, but is not used in place of Nagy's uniqueness.

Use the field \(F=\mathbb F_2[X]/(X^8+X^4+X^3+X+1)\) with polynomial-bit integer encoding. The checker verifies the degree-eight irreducibility criterion \(X^{256}\equiv X\) and \(\gcd(X^{16}-X,f)=1\). Let \(C=\{x\in F^\times:x^{17}=1\}\); in that encoding
\[
 C=\{1,8,29,47,53,54,57,64,74,99,102,171,179,194,211,232,239\}.
\]
The checker verifies all 153 unordered pair sums of \(C\cup\{0\}\) are distinct. This gives a representative of the unique size-18 class. Its affine automorphism group acts transitively on the 18 sites: multiplication by \(C\) is transitive on its 17 nonzero points, and an explicit affine automorphism moving 0 to 1 is \(x\mapsto Lx+1\). On the ordered binary basis \((1,8,29,47,64,54,53,171)\), \(L\) has images \((1,9,178,52,238,98,46,75)\); the checker verifies invertibility and preservation of \(C\cup\{0\}\). Consequently every 17-site Sidon set of affine dimension eight is affine-equivalent to the deletion of zero, namely \(C\).

## Edge masks and information coordinates

A residue mask \(f(z)=a+\operatorname{Tr}(\lambda z)\) pulls back on the standard pair-sum directions to an affine quadratic form of binary degree at most two, since the original split norm is the product of two \(E\)-coordinates and the affine equivalence acts linearly on direction vectors. Equivalently, set \(\Psi(x)=a+Q(x)\) on the 8-dimensional standard direction space; its evaluation at the 136 unordered pair sums gives the graph of the mask. A 9-site affine basis provides 36 information entries: choose an origin from that basis so its remaining points are \(e_1,\ldots,e_8\). Its edge directions are \(e_i\) and \(e_i+e_j\), which determine the linear and polar coefficients of \(Q\) once \(a\) is specified. There are \(\sum_{j=0}^7\binom{36}{j}=10{,}739{,}176\) masks of weight at most seven on those basis edges.

The accompanying checker reports all 12,869 affine bases of \(C\). Every pair occurs in either 3,381 or 3,432 of them, with 68 pairs of each type. Hence any graph of at most 28 edges has an affine basis with at most seven of them, since its average is at most \(28\cdot3432/12869<8\). Under the 136 permutations \(x\mapsto ax^{2^j}\), \(a\in C,\ 0\le j<8\), the bases fall into 102 orbits: one of size 17, two of size 34, ten of size 68, and 89 of size 136. There is no need to search all these orbits: the single balanced basis in the next paragraph suffices.

## One balanced basis orbit suffices

The above 136 permutations have two orbits on the 136 pairs, of size 68 each. Indeed 8 generates \(C\); encoding two nonzero sites by their exponent difference modulo 17, translations of exponents come from multiplication, and Frobenius multiplies the difference by 2. The subgroup \(\langle2\rangle\) of the nonzero residues modulo 17 is \(\{1,2,4,8,16,15,13,9\}\), has order eight, and contains \(-1\), so each of its two cosets gives one unordered pair orbit.

The affine basis \((1,8,29,47,53,54,64,194,211)\) has exactly eighteen edges in each orbit, by the explicit powers of 8 (the companion low-weight checker independently certifies this). Averaging its images under the group, any graph with at most 28 edges has at most \(28\cdot18/68<8\) masked edges on average. Thus some image has at most seven. Applying the inverse standard automorphism moves that image back to this single basis without changing graph edge count, intercept, or binary polar rank of the form on direction vectors. Therefore all masks of weight at most 28 can be tested, up to these automorphisms, among the 10,739,176 information masks at this one basis, for each of the two intercepts. No assertion about their existence or rank is made in this reduction.

Replay with `node verify_f64_dimension_eight_sidon_basis_reduction.js`. The verifier checks the standard field, 18-point Sidon representative, explicit affine automorphism moving zero, and the entire 17-point basis count and orbit accounting. The only completeness input outside the checker is Nagy's affine classification.
