# Independent review of the inverse confocal multiplicity bound

**PASS on the nonsingular fixed-polynomial theorem and multiplicity corollary.** This is an internal algebraic review, not external peer review or formal verification. I cold-replayed the frozen checker with assertions.

    d34ed4acbeb0db0b795a6c1a516d2ca0a3a6858ecfae43215b301d59cbeb05a1  theorem.md
    df64040e0176963a7ab83de0b7147381ab52219b632e1f6d921e8345eba1f47e  verify.py
    657074fab49d983c9541df1cf1d4521b2611b54da4d13483f27f84de15904bf9  replay.txt

I independently equated record coordinates after subtracting entry zero. The rows recording the edge vectors of an affine simplex are a basis, so the implied map of test points is affine invertible. Transforming the second simplex by an isometry also transforms this map, leaving every residual unchanged. If the residual quadratic part is zero, the affine map is a Euclidean isometry and the Gram matrices of the corresponding edge bases agree, so the two ordered shapes coincide; such an opposing shape is properly excluded.

For a nonzero parameter, comparing the coefficients of \(x\) gives \(L^T(q_j-t)=p_j-\lambda b\), independently of choosing a specific square root of \(I-\lambda D\). Substitution into the residual constant gives the claimed dual locus. For a direct coefficient reconstruction, diagonalize \(D\); in its eigencoordinate of eigenvalue \(d\), the difference of the squared terms divided by \(-\lambda\) is \((d p^2-2bp+\lambda b^2)/(1-\lambda d)\). Append the constant \(c\). This also handles \(d=0\) without choosing a center. The reconstructed opposing Gram matrix on the edge basis is \(P^T(I-\lambda D)^{-1}P\) (here \(P\) is the invertible edge-column matrix). Hence there is one ordered shape including reflection equivalence, noncongruent whenever \(D\ne0\) and \(\lambda\ne0\).

Homogenizing on \((p,1)\) shows that the updated matrix is \(H+\lambda HJ^TM_\lambda^{-1}JH\). After factoring \(H\) from the left, the determinant is multiplied by \(\det(I+\lambda M_\lambda^{-1}D)=1/\det M_\lambda\). It is thus nonsingular also when \(D\) has a kernel, and its quadratic part has the same rank as \(D\). The scalar derivative in the diagonal representation is a sum of \((dp-b)^2/(1-\lambda d)^2\). The positive-definite parameter domain is one interval. If the derivative is identically zero then \(Dp=b\); if the scalar value were also zero, \(c=b^Tp\) would force \(H(p,1)^T=0\), impossible. Thus every point has at most one root on the entire admissible interval, including a potential zero root.

Since the site partition fixes the first anchor's part, the unique remaining quadric has at most \(L_0\) sites there whenever one selected simplex contributes. Ordering the other distinct vertices gives the falling factorial bound. This counts one opposing ordered shape per contributing placement for the fixed comparison polynomial, not the number of placed copies of that opposing shape. No assertion about singular projective quadrics, comparing up to general affine coordinates, or unrestricted parameters is made.

The cited [Ivory literature](https://academic.oup.com/integrablesystems/article/2/1/xyx006/3939821) verifies the classical confocal cross-distance context and higher-dimensional parameter shift. The audit does not assign priority for the inverse multiplicity formulation.
