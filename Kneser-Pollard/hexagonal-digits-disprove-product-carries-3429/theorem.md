# Hexagonal digits beat the square in the two-dimensional carries problem

**Abstract.** Diaconis, Shao and Soundararajan conjectured a product formula for the largest probability of adding two coset representatives without carrying in \(\mathbb Z^2/b\mathbb Z^2\), with sums tested in the ambient lattice. We give \(363\) successful ordered pairs instead of \(361\) at \(b=5\), and a family with limiting probability \(7/12>9/16\). This disproves both the exact product formula and the proposed asymptotic value. It does not determine the optimal probability.

## 1. The question and a finite counterexample

Let \(X\subset\mathbb Z^2\) contain one representative of every coset modulo \(b\mathbb Z^2\), with \(b\ge2\) integral. Define
\[
 C(X)=b^{-4}\#\{(x,y)\in X^2:x+y\in X\}.
\]
The sum is **not reduced modulo \(b\)** before testing membership. This is the no-carry probability; a larger value is better. Write \(C_2(b)\) for its maximum. In [Diaconis–Shao–Soundararajan, §7, p. 13][DSS] the proposed value, using their one-dimensional result in §2, is
\[
 C_2(b)=C(\mathbb Z,b\mathbb Z)^2
       =\left(1-\frac{\lfloor b^2/4\rfloor}{b^2}\right)^2
       =\frac9{16}+o(1).
\]

For \(b=5\) use the following rows. The second entries are inclusive integer intervals of second coordinates.
\[
\begin{array}{c|rrrrrr}
 x&-3&-2&-1&0&1&2\\ \hline
 I_x&[1,2]&[-1,3]&[-2,2]&[-2,2]&[-3,1]&[-2,0]
\end{array}
\]
The first and last rows together cover the second-coordinate residues exactly once for the shared first-coordinate residue \(2\); the four middle rows each have all five residues. For a check by hand, the matrix of successful ordered-pair counts by input row is
\[
 \begin{pmatrix}
 0&0&0&4&9&6\\
 0&0&9&19&19&13\\
 0&9&18&19&18&13\\
 4&19&19&19&19&9\\
 9&19&18&19&12&0\\
 6&13&13&9&0&0
 \end{pmatrix}.
\]
Entry \((i,j)\) for row labels \(i,j\) is \(\sum_{y\in I_i}|I_j\cap(I_{i+j}-y)|\), with absent rows empty. The total is \(363\), whereas the proposed count is \((25-6)^2=361\).

## 2. A family in every base

In each residue class choose a point minimizing
\[
 Q(x,y)=x^2+xy+y^2,
\]
breaking ties lexicographically. Call the resulting set \(X_b\). Minima exist and have only finitely many ties since \(Q\) is positive definite; the zero class uses the origin. We will prove
\[
 C(X_b)=\frac7{12}+O(1/b)
\]
for any choices of minimizers at ties.

The closed nearest-point cell for \(Q\) and \(\mathbb Z^2\) is
\[
 F=\{(x,y): |2x+y|,\ |x+2y|,\ |x-y|\le1\}.
\]
Indeed comparison with the six points \(\pm(1,0),\pm(0,1),\pm(1,-1)\) gives these necessary inequalities. To see sufficiency use the linear map
\[
 (s,t)=(2x+y,-x-2y)
\]
of absolute determinant three, taking \(F\) to \(H=\{(s,t):|s|,|t|,|s+t|\le1\}\). For any lattice vector \((i,j)\) the linear term in comparing with that translate is \(is-jt\). Its maximum on \(H\), by the vertices, is
\[
 \max(|i|,|j|,|i+j|)
 =\tfrac12(|i|+|j|+|i+j|)
 \le\tfrac12(i^2+j^2+(i+j)^2)=Q(i,j).
\]
For a nonzero vector the inequality against the maximum is strict at interior points. This proves the cell description and
\[
 F^\circ\cap b^{-1}\mathbb Z^2\ \subseteq\ b^{-1}X_b
 \ \subseteq\ F\cap b^{-1}\mathbb Z^2.
\]

Thus the normalized count is a Riemann sum for the four-dimensional volume of
\[
 \{(u,v):u\in F,\ v\in F,\ u+v\in F\}.
\]
More precisely the grid points whose inclusion could depend on ties lie on the finitely many supporting hyperplanes of these inequalities in a fixed bounded box. Together with all grid cubes meeting the boundary these affect only \(O(b^3)\) cells: each hyperplane can be written as a linear graph in one coordinate, so over each of \(O(b^3)\) projected cubes it meets a bounded number of layers. Each cell has volume \(b^{-4}\), giving the stated error order.

## 3. Evaluate the limiting volume

Applying the linear map to both variables and using the central symmetry of \(H\), the volume is
\[
 \frac19\int_H |H\cap(H+w)|\,dw,
\]
where bars denote planar area. Permutations of \(s,t,-s-t\) and simultaneous sign reversal act by area-preserving linear maps. They reduce the integral to six copies over the triangle \(w=(u,v)\) with \(u,v\ge0,\ u+v\le1\): these are the six possible nondegenerate sign patterns.

On this triangle the intersection is the rectangle
\[
 [u-1,1]\times[v-1,1]
\]
cut by \(u+v-1\le s+t\le 1\). The two removed corners are right triangles with both legs one. The area is therefore
\[
 (2-u)(2-v)-1=3-2(u+v)+uv.
\]
Its integral over this triangle is \(3/2-2/3+1/24=7/8\). Hence
\[
 \lim_{b\to\infty}C(X_b)=\frac69\cdot\frac78=\frac7{12}
 =\frac9{16}+\frac1{48}.
\]
This is a lower bound on \(\liminf C_2(b)\), not a matching upper bound. [Shao, Corollary 2.4][Shao] gives an asymptotic upper bound by the corresponding disk probability. \(\square\)

**Source and scope.** The conjecture addressed is the one in the cited arXiv version. A literature check on December 17, 2026, including searches for hexagonal representatives and the \(7/12\) value, did not locate a prior refutation; this is not a claim of priority. No claim is made about a separate one-dimensional modular digit problem.

[DSS]: https://arxiv.org/pdf/1309.0434v1#page=13
[Shao]: https://arxiv.org/pdf/1308.2247#page=6
