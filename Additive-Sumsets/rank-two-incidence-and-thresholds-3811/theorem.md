# Saturated relation planes improve the popular-size threshold in every dimension

Independently reconstructed in two parallel proofs and cold audited. This strengthens the earlier [threshold bounds](../most-frequent-thresholds-question-one-3808/theorem.md); the [growing-order constant](../growing-order-collision-density-3809/theorem.md) is unchanged.

This strengthens the companion answer to [Awan et al. §5.2 Question 1](https://arxiv.org/html/2611.07303v2). For fixed \(k\ge4\) we prove
\[
 q_0(h,k)=O_k(h^{2k-4}).
\]
In addition for every fixed \(k\ge3\), \(h\to\infty\) and \(h^{k-2}=o(q)\) suffice for
\[
 \frac{N_{h,k}(q)}{\binom qk}\sim \frac{C_k h^{k-2}}q
\]
with the companion primitive-integral constant. The exact \(k=3\) popular-size threshold remains \(h+2\). These are not sharpness claims about \(q_0\) at \(k\ge4\). This proof uses many relation planes per degree and the one-plane volume estimate from the companions.

## Counting rank-two saturated sublattices by height

For \(n\ge3\) let \(L\) range over saturated rank-two sublattices of \(\mathbb Z^n\) (integer points of rational planes), and write \(D(L)\) for the Euclidean covolume in the plane. Then
\[
 \#\{L:D(L)\le X\}\ll_n X^n,\qquad
 \sum_{D(L)\le X}D(L)^{-2}\ll_n X^{n-2}\quad(X\ge1).
\]
For an elementary proof, choose a shortest nonzero \(u\in L\); it is primitive in \(L\), and extends to a lattice basis. Choose a companion \(v\) completing that basis, and shift by integer multiples of \(u\) so \(|v_\parallel|\le |u|/2\) along \(u\). Then \(|v_\perp|=D(L)/|u|\); also \(|v|\ge|u|\), so \(|v_\perp|\ge(\sqrt3/2)|u|\). Thus \(|u|\ll\sqrt X\). For dyadic \(R\le|u|<2R\), there are \(O_n(R^n)\) choices for \(u\). Each \(v\) is in a cylinder along \(u\), longitudinal size \(O(R)\) and transverse radius \(O(X/R)\), so there are \(O_n(R(X/R)^{n-1})\) integer choices by enclosing the unit cubes at the candidate lattice points in the enlarged cylinder. Both dimensions are bounded below at this scale, so enlargement changes only constants. Every \(L\) appears among these bases, and summing \(O_n(X^{n-1}R^2)\) over dyadic \(R\ll\sqrt X\) proves the first bound. The second follows by dyadic summation since \(n-2>0\); all heights are at least 1 as witnessed by a nonzero integral minor of the basis.

## Orthogonal integer counts and incidence

Fix \(k\ge4\) and put \(n=k-1\). An increasing \(k\)-set \(A\subset[q]\) is specified by its translation \(a_1\) and translated coordinates \(x=(a_2-a_1,\ldots,a_k-a_1)\) with \(0<x_1<\cdots<x_n<q\). Delete the first coordinate of each balanced relation vector, obtaining an integer normal in \(\mathbb Z^n\), of length \(O_k(h)\) if active. This identification is invertible because the deleted coordinate is minus the sum of all the retained ones. Distinct primitive lines remain distinct.

A set with at least two active lines supplies a saturated rank-two plane \(L\) generated over the reals by any pair of such lines. Each such plane has \(D(L)\ll_k h^2\) by the area of the parallelogram of the two active vectors. For any fixed plane admitting two such independent short vectors, the number of active lines lying in it is \(O_k(h^2/D(L))\): use the two vectors' sublattice with fundamental cells of diameter \(O_k(h)\), count points in each index-coset by area of cells in an enlarged radius-\(O_k(h)\) disk, and multiply by the index.

For each such plane, all possible \(x\) lie in \(L^\perp\). Let \(B\) be the two-row matrix of an integral basis of \(L\). Its largest absolute \(2\)-minor \(\Delta\) satisfies \(\Delta\asymp_n D(L)\) by the sum-squares formula for the area. Delete the corresponding two coordinates to project \(L^\perp\). The image of the integer lattice \(L^\perp\cap\mathbb Z^n\) is a sublattice of \(\mathbb Z^{n-2}\) of index exactly \(\Delta\), containing \(\Delta\mathbb Z^{n-2}\): if \(M\) is the corresponding \(2\times2\) invertible block, the other coordinates \(y\) must satisfy \(Ny=0\) in \(\mathbb Z^2/M\mathbb Z^2\), and then the omitted two are uniquely determined integers. The latter congruence is surjective, since the rows forming \(L\) are an integral basis of a primitive sublattice and extend to the rows of a unimodular matrix, so \(B:\mathbb Z^n\to\mathbb Z^2\) is surjective. The quotient has order \(\Delta\), proving both assertions. For \(q\ge\Delta\), count by residue classes modulo \(\Delta\) to obtain \(O_n(q^{n-2}/\Delta)\) possible projected points, even without imposing increasing order. Indeed there are \(\Delta^{n-3}\) classes and each has \(O_n((q/\Delta)^{n-2})\) points of the box. The unprojected tuple is unique, and the translation has at most \(q\) choices. Hence the plane is met by \(O_k(q^{k-2}/D(L))\) sets.

Every active line of every set with at least two active lines belongs to at least one such plane for that set. Counting line incidences via planes therefore overcounts, which is safe. When \(q\ge C_k h^2\), the previous bounds give total incidence on such sets
\[
 O_k\!\left(h^2 q^{k-2}
      \sum_{D(L)\le C_k h^2}D(L)^{-2}\right)
 =O_k(h^{2k-4}q^{k-2}).
\]

## Consequences

For each degree \(2\le s\le h\), the companion threshold proof supplies selected primitive planes of that degree with total normalized ordered section volume uniformly bounded below. Their summed incidence is at least \(c_k q^{k-1}-O_k(h^{k-1}q^{k-2})\) by the uniform single-plane estimate. Subtract the incidence bound above to leave one-line sets. Each degree is represented more often than any outsider once \(q\) exceeds a sufficiently large constant times \(h^{2k-4}\), since the total number of all outsiders is bounded by the same multi-line incidence. The no-line size is also more frequent, since the union of relation planes has \(O_k(h^{k-1}q^{k-1})\) points by fixing all but one coordinate, much smaller than \(\binom qk\) after choosing the constant (for \(k=4\) and higher, \(2k-4\ge k-1\)). This proves the new threshold.

For aggregate density, the same incidence bound gives
\[
 N_{h,k}(q)=\frac{c_{h,k}}{k!}q^{k-1}
   +O_k(h^{2k-4}q^{k-2})
\]
for \(k\ge4\) and \(q\ge C_k h^2\), combining the boundary errors \(O_k(h^{k-1}q^{k-2})\). Divide by the main term, using \(c_{h,k}\sim C_k h^{k-2}\), to obtain relative error \(O_k(h^{k-2}/q)\). The case \(k=3\) has no multiple-line sets and its error is \(O(h^2q)\) as previously noted. Thus every fixed dimension has the natural sparse regime in the stated sense.
