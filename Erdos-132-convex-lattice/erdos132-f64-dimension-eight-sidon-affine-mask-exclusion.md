# Dimension eight is impossible for a sparse affine mask on seventeen Sidon sites

**Theorem.** Let 17 normalized digit sites lie in the split residue-\(\mathbb F_{64}\) model, with all unordered pair sums distinct and binary affine direction dimension eight. Fix a binary-affine hue mask \(f(z)=a+\operatorname{Tr}_{\mathbb F_{64}/\mathbb F_2}(\lambda z)\) with \(\lambda\ne0\). Then its induced graph on these sites cannot have a positive number of edges at most 28.

Consequently, in a 17-point #132 counterexample with eight active all-mono hues affinely spanning the split all-root residue field, **binary affine direction dimension is at least nine**. This excludes dimension eight in that branch, not dimensions nine through twelve or general F64. The same obstruction applies to a seven-hue mixed-diameter branch **only when the digit sites are known to be Sidon**, for example outside its two exceptional gap valuations; it is not an obstruction for nonsidon blocks.

## Why the trace polar rank is at least four

Let \(W\) be the binary direction span of the actual sites in \(E^2\), where \(E=\mathbb F_{64}\), and \(q(x,y)=xy\). The quadratic function \(Q_\lambda=\operatorname{Tr}(\lambda q)\) has nondegenerate polar form
\[
 b_\lambda(u,v)=\operatorname{Tr}(\lambda(u_xv_y+u_yv_x))
\]
on the 12-dimensional ambient binary space. Nondegeneracy follows from \(\lambda\ne0\), the nondegenerate trace pairing, and the availability of the other coordinate. Since \(\dim W=8\), its radical \(W\cap W^{\perp_{b_\lambda}}\) has dimension at most \(12-8=4\). The restricted binary polar rank is therefore at least four. Adding an affine mask intercept does not change the quadratic polar rank.

## Exact complete reduction to one information basis

We use [Nagy's published complete-Sidon classification in dimension eight, §5.2 and Table 2](https://publicatio.bibl.u-szeged.hu/37459/1/NagyOntheminimumHammingdistancebetweenvectorialBooleanandaffinefunctions2025.pdf#page=12) as the only external finite-classification input: a complete Sidon set of dimension eight with at least 17 sites is in the unique size-18 class. The companion [canonical-basis reduction](erdos132-f64-dimension-eight-sidon-basis-reduction.md) supplies the following explicit details and a checker for them.

Use polynomial-bit coordinates on \(F=\mathbb F_2[X]/(X^8+X^4+X^3+X+1)\). The norm circle \(C=\{x\in F^\times:x^{17}=1\}\) is
\[
 C=\{1,8,29,47,53,54,57,64,74,99,102,171,179,194,211,232,239\}.
\]
The checker verifies that \(C\cup\{0\}\) is an 18-site Sidon set. The group of this 18-site set is transitive: multiplication by \(C\) acts transitively on the norm circle, and \(x\mapsto Lx+1\) sends 0 to 1 and preserves the set, where \(L\) sends binary basis \((1,8,29,47,64,54,53,171)\) to \((1,9,178,52,238,98,46,75)\). In particular, every 17-site Sidon set of full dimension eight is equivalent to the standard deletion \(C\). Under affine equivalence of sites the pair-sum directions transform linearly, preserving the graph weight and quadratic polar rank.

The group \(x\mapsto c x^{2^j}\), \(c\in C,\ 0\le j<8\), has two orbits of 68 unordered pairs on \(C\). In exponents of the generator 8, they are the two cosets of \(\langle2\rangle\) among the nonzero differences modulo 17; the subgroup contains \(-1\), so it also accounts for reversal of a pair. The specific affine basis
\[
                             (1,8,29,47,53,54,64,194,211)
\]
has exactly eighteen edges in each orbit. Consequently, for every mask of graph weight at most 28, averaging its basis-edge weight over images of this one balanced basis gives at most \(28\cdot18/68<8\). Some image therefore has at most seven masked edges. Inverting that standard automorphism, we may use the displayed fixed basis and at most seven nonzero information bits. There is no scan over the 102 different affine-basis orbits.

## Bounded exact polynomial test

Fix the balanced basis's first site as basepoint, so its 36 edge directions in the resulting coordinates are the eight \(e_i\) and the 28 \(e_i+e_j\). For intercept \(a\) and graph bits \(w_i,w_{ij}\) on these edge directions, the linear coefficient at \(i\) is \(w_i+a\), and the polar coefficient at \(i,j\) is \(w_i+w_j+w_{ij}+a\). Thus these 36 bits and the intercept determine the evaluated affine quadratic form exactly. Any pulled-back trace mask is of this type because the split product of coordinate differences is binary quadratic.

The exact checker traverses all \(10{,}739{,}176=\sum_{j=0}^7\binom{36}{j}\) information masks for each intercept, sharing the same traversal. It evaluates the form on all 136 edges using precomputed bit masks. For every positive graph weight at most 28 it verifies the weight a second time by direct polynomial evaluation and computes the polar rank by explicitly counting its kernel on the 256 binary direction vectors. Its complete output for these weights is:

| Intercept | Graph weight | Count | Polar rank |
|---|---:|---:|---:|
| 0 | 24 | 147 | 2 |
| 0 | 25 | 38 | 2 |
| 0 | 27 | 503 | 2 |
| 0 | 28 | 454 | 2 |
| 1 | 28 | 227 | 2 |

No other positive weight up to 28 occurs in this balanced-basis search. In particular every possible such low-weight graph, up to the necessary standard conjugation, has rank two. This contradicts the trace polar rank bound four. The enumeration is at one fixed basis only, and the classifier and balanced orbit show that this domain covers every required candidate.

To replay, save `verify_f64_dimension_eight_sidon_basis_reduction.js` and `verify_f64_dimension_eight_sidon_balanced_quadratics.js` alongside this note and run `node` on each in turn. The first checks the standard field, representative and vertex transitivity; the second checks the balanced basis and the low-weight table. Both use integer/exact binary arithmetic and no dependencies beyond Node's standard assertion module.

## Applications

For eight mono hues the pinned [Sidon theorem](https://github.com/blakestone-x/math/blob/33b377bdffd6cc65d91ae90297b7951cd52ca03c/Erdos-132-convex-lattice/erdos132-f64-eight-mono-hues-sidon.md) already forces affine direction dimension at least eight. By the [even-relation corollary](https://github.com/blakestone-x/math/blob/231939d13645d864b4ec428e03be359e6bde866d/Erdos-132-convex-lattice/erdos132-f64-eight-hue-diameter-in-even-circuit.md), the diameter hue \(d\) belongs to the unique even relation. Choose another hue \(s\) in that relation. The indicator of \(\{d,s\}\) extends affinely because it is zero on the homogeneous-column kernel, and its trace coefficient is nonzero because the indicator is not constant on the palette. This graph includes the diameter and the selected shorter edges; other six shorter colors each consume at least 18 pairs, so the graph has positive weight at most \(136-6\cdot18=28\). The theorem eliminates dimension eight.

For seven affinely independent hues with mixed diameter, the singleton selecting the diameter hue includes its two actual colors and again has weight at most 28. It extends affinely by the affine basis property. If the digit sites are Sidon, the theorem again eliminates dimension eight. If the sites are not Sidon (possible at the two exceptional gap valuations), the canonical-ellipse reduction is not justified, and no assertion is made for those configurations.

An independently implemented evaluator is included as `verify_f64_dimension_eight_sidon_independent.js`; it reproduces the table without using either checker’s implementation.
