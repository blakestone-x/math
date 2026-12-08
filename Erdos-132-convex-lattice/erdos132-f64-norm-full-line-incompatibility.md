
# Full-line incompatibility in the doubled \(\mathbb F_{64}/\mathbb F_8\) norm residue

Assume the **all-root, scalar-\(\mathbb F_8^\times\) palette** branch in the split dyadic residue-\(\mathbb F_{64}\) plane on 17 physical points, and exactly eight actual squared colors. By the [prior subfield reduction](erdos132-f64-split-subfield-obstructions.md), the 17 distinct sites are in the anisotropic norm plane \(E=\mathbb F_{64}\) over \(k=\mathbb F_8\), with hue \(N(x+y)\) on an edge. All seven hues occur, so exactly one hue \(d\) carries two actual colors and the other six are monochromatic. The \(d\)-edge graph on the ambient field is a Hamming graph \(H(3,4)\) with three directions, each a line over \(\mathbb F_4\).

**Occupancy obstruction.** Three parallel full \(\mathbb F_4\)-lines in a direction of hue \(d\) cannot all be occupied while having no cross edge of hue \(d\) between any two of them. Consequently, if one direction contributes at least 22 edges of hue \(d\), the other directions contribute at least four more, giving at least 26 edges of this hue in total.

This is not the ordinary pigeonhole fact about directions: each direction already has at least one edge because its 16 parallel lines contain 17 sites. The new bound arises from the occupancy of whole lines and forces *four linked* cross edges.

## Incompatible parallel \(d\)-edge tokens

Normalize by a nonzero vector in the chosen direction so that \(d=1\) and the direction is \(L=\mathbb F_4\). Suppose three full distinct cosets \(A_1,A_2,A_3\) of \(L\) have no cross unit edge between any two. Fix \(w\in L^\times\). Each full line contains exactly two unordered \(w\)-edges, one on each coset of \(\{0,w\}\) in that line; call these the two tokens of the line.

For tokens on different lines write the endpoints as \(x,x+w\) and \(y,y+w\). If \(x+y\notin w k\), their binary parallelogram spans two independent \(k\)-directions. Its two other hues are both nonunit under the no-cross-unit assumption. If the two parallel \(w\)-edges had the same actual color, all three pairs of opposite lengths would match, and the real quadruple would be a rectangle, as in the earlier subfield parallelogram proof. Its Pythagorean relation would give \(N(w)+N(x+y)+N(x+y+w)=0\), incompatible with nonzero polarized norm for two independent \(k\)-directions. Thus the two tokens must have **different** actual colors. The criterion \(x+y\notin w k\) is invariant under either choice of token endpoints.

Let \(\pi:E\to E/L\) be the additive quotient. Between the two token sets of any two full lines the incompatibility graph is a complete \(K_{2,2}\) unless the difference of their line classes lies in \(\pi(w k)\). If it does lie there, the incompatibility graph is a perfect matching: the translated copy of \(L\) made up of the cross differences meets \(w k\) in exactly one class modulo \(\{0,w\}\), since \(L\cap w k=w\mathbb F_2\); precisely two of the four token pairs yield that class. In either situation every token on either line has an incompatible token on the other.

Choose \(\omega\in L\setminus\mathbb F_2\). The images \(\pi(k)\) and \(\pi(\omega k)\) intersect only in zero, since \(E=k\oplus\omega k\) and \(L=\mathbb F_2\oplus\omega\mathbb F_2\). Hence for the nonzero difference of the classes of \(A_1,A_2\), some choice \(w=1,\omega\) gives a complete \(K_{2,2}\) between their tokens. Pick any token on \(A_3\) and one of its incompatible tokens on each of \(A_1,A_2\). They form a triangle of mutual incompatibilities, requiring three actual colors of hue 1 instead of two. This proves the occupancy obstruction.

## Conditional density conclusion

In any one direction the parallel lines partition the 17 occupied sites. A line with \(j\le3\) occupied sites gives \(\binom j2\le j\) edges of its hue; a full line gives \(6=4+2\). Thus 22 or more edges in one direction require at least three full lines. The proved obstruction forces a cross unit edge between some two of those full lines. In Hamming coordinates this means their two fixed coordinates differ in exactly one place. All four choices of their shared free coordinate give a cross edge, in the same other direction, as claimed.

The proof is analytic. The optional standalone \(\texttt{node verify_f64_norm_doubled_direction_17.js}\) verifies the quotient identity and all 96 triples of cross-unit-free parallel full lines. The [separate four-line exclusion](erdos132-f64-norm-four-full-lines-obstruction.md) sharpens the conditional lower bound to 27 and gives a per-direction upper bound. This is not a full scalar-subfield, F64, or sextic exclusion.
