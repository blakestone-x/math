# An intercept-one affine diameter pair has at most six isolates

Work in the normalized split all-root residue-\(\mathbb F_{64}\) eight-hue full-affine branch of a hypothetical 17-point Erdős #132 counterexample. Take a shorter mono hue \(s\) for which the two-hue mask selecting \(d,s\) (diameter and shorter) is affine with **intercept one**. Let \(G\) be their union graph. Use the pinned [eight-mono-hue Sidon theorem](https://github.com/blakestone-x/math/blob/33b377bdffd6cc65d91ae90297b7951cd52ca03c/Erdos-132-convex-lattice/erdos132-f64-eight-mono-hues-sidon.md), so all unordered pair sums of the 17 digit sites are distinct.

**Theorem.** There are at most six isolates in \(G\); if \(G\) has exactly six, the digit direction span is the full 12-dimensional binary split space. This is a bound for this affine pair mask, not an exclusion of the branch.

## Affine-space argument

If an isolate exists, translate its digit site to zero. Write the mask as \(1+Q\), where \(Q=\operatorname{Tr}(\lambda q)\) and its polar form \(b\) is nondegenerate on the ambient binary 12-space \(E^2\). Every occupied nonzero site has \(Q=1\), since its edge to the isolated origin is not selected. Thus for any two distinct nonzero sites their indicator is \(1+b(x,y)\).

Let \(I\) be the number of isolates, \(W\) the binary direction span, and \(p_1,\ldots,p_{I-1}\) the other isolates. They pair to one with every nonisolate, and with every other \(p_i\), while each pairs to zero with itself. There is at least one nonisolate, because the diameter hue occurs. The \(I-1\) linear forms \(b(p_i,\cdot)|_W\) are independent: in a dependence with coefficients \(c_i\), evaluation at a nonisolate gives \(\sum c_i=0\), and at each \(p_j\) then gives \(c_j=0\). Therefore \(I\le13\) and all \(17-I\) nonisolates lie in an affine subspace of dimension at most \(\dim W-(I-1)\le13-I\), by the \(I-1\) equations with value one.

If \(8\le I\le13\), their \(\binom{17-I}{2}\) distinct nonzero pair sums would exceed \(2^{13-I}-1\) (equivalently \(\binom n2>2^{n-4}-1\) for \(4\le n\le9\)). To exclude \(I=7\), use the following elementary Sidon bound.

**Binary dimension-six bound.** There is no ten-point Sidon set in affine binary dimension at most six. Translate one point to zero. The nine remaining column vectors give a kernel code of dimension at least three, with no nonzero word of weight at most four: weights one and two contradict distinctness, and weights three and four give binary parallelograms with the origin or among the columns. In any three-dimensional subcode the seven nonzero weights are therefore each at least five. Each of the nine coordinates contributes either zero or four to their sum, so the sum must be 36 (it is a multiple of four between 35 and 36). Thus six words have weight five and one has weight six. But weight parity is a linear functional on that subcode, and a nonzero linear functional has exactly four odd words, not six. Contradiction.

For \(I=7\) the ten outside sites would lie in affine dimension at most six, contrary to this bound. For \(I=6\), if \(\dim W\le11\) the eleven outside sites would also lie in affine dimension at most six, again impossible. Therefore \(\dim W=12\) in this case. This proves the theorem without a computation.
