# Exact recognition of five equal-radius sites from two distance rows

Let five distinct labelled planar sites \(q_i\) have squared radius \(R>0\) about \(O\). Given the ten squared distances from two further anchors \(U,V\), this note characterizes and reconstructs the configuration **in the noncollinear-anchor case**. Congruence allows reflections. This is a finite recovery lemma, not an exclusion of any Erdős #132 case.

Translate \(O\) to zero. Let \(P\) be the matrix with rows \(U^{\mathsf T},V^{\mathsf T}\) and let \(G=PP^{\mathsf T}\). Write \(z_i=(|U-q_i|^2,|V-q_i|^2)\). Then
\[
 z_i=c-2Pq_i,\qquad c=R(1,1)+\operatorname{diag}G.
\]
Since \(P\) is invertible, the five pairs are distinct and lie on the ellipse \((z-c)^{\mathsf T}S^{-1}(z-c)=1\), where \(S=4RG\). Five distinct points on this ellipse determine its conic uniquely: a second quadratic can be pulled back to the circle. The resulting trigonometric polynomial of degree at most two has at most four distinct zeros unless identically zero, in which case the original quadratic is a scalar multiple of the ellipse equation.

Conversely, fit that conic. If it is a real nondegenerate ellipse, it yields a realization exactly when
\[
 S_{11}=4R(c_1-R),\qquad S_{22}=4R(c_2-R).
\]
Choose a real \(P\) satisfying \(PP^{\mathsf T}=S/(4R)\), and set \(q_i=\tfrac12 P^{-1}(c-z_i)\). The ellipse equation fixes the radii; the identities ensure both anchor rows have the prescribed distances. Any two choices of \(P\) differ by an orthogonal transformation. If the anchors and targets must all be different, additionally require positive supplied distances from the anchors to the targets. In a larger marking check any extra sites, ranks, or hull conditions separately.

No coordinates are needed for these additional distances:
\[
 |q_i-q_j|^2=R(z_i-z_j)^{\mathsf T}S^{-1}(z_i-z_j),\quad
 |OU|^2=c_1-R,\quad |OV|^2=c_2-R,\quad |UV|^2=\frac{S_{11}+S_{22}-2S_{12}}{4R}.
\]

## Exact integer form

Take the six signed 5-by-5 cofactors of the five-row matrix with rows \((x_i^2,2x_iy_i,y_i^2,x_i,y_i,1)\). Read the coefficients as \(A x^2+2Bxy+C y^2+D x+E y+F\). Choose the sign with \(A>0\). Put \(h=AC-B^2\), \(n_x=BE-CD\), \(n_y=BD-AE\), and \(Q=CD^2-2BDE+AE^2-4hF\). Require \(h,Q>0\). Completing the square gives
\[
 c=(n_x,n_y)/(2h),\qquad S=\frac{Q}{4h^2}\begin{pmatrix}C&-B\\-B&A\end{pmatrix}.
\]
Thus the two tests on the labels are \(QC=8Rh(n_x-2Rh)\) and \(QA=8Rh(n_y-2Rh)\). Unknown squared lengths may be treated as symbolic parameters. Do not reject an unresolved collinear-anchor branch with this test: in that branch the projected pairs lie on a line and need not be distinct. If the supplied pairs contain three noncollinear points, however, the collinear-anchor branch is impossible.

Run `node verify-five-fan.cjs`. The check recovers the center, Gram matrix, and every pair distance in 356 exact integer configurations; it also tests a valid small input and a perturbed one that is still an ellipse but fails the identities. These finite examples supplement the proof, not a census of a full branch.

This is a specialization of the three-anchor/five-site framework in [Dwij Mehta's asymptotic Erdős #132 proof](https://github.com/dwijm12/erdos-132/blob/main/part-2/lean/README.md#the-proof). The common-radius hypothesis gives an affine circle and the two exact identities. We make no priority claim or inference about a numerical cutoff for the asymptotic theorem.
