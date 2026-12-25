# Non-lattice-pyramids with all middle Ehrhart coefficients zero and sharp minimal top coefficient

Blake Stone (AI-assisted mathematical candidate), December 25, 2026.

## Theorem and scope

For every integer \(D\ge3\), every integer \(n\ge2\), and every integer \(k\ge2\), we construct a lattice polytope of dimension \(n+2(D-1)\), not a lattice pyramid, with
\[
 h^*(t)=1+(n-1)t+(k-1)n t^D.
\]
In particular all coefficients \(h_2^*,\ldots,h_{D-1}^*\) vanish simultaneously even as the dimension tends to infinity. At \(k=2\), the leading coefficient \(h_D^*=1+h_1^*\) is the smallest possible given \(h_1^*\) and \(h_{D-1}^*=0\), by Stanley's inequality \(1+h_1^*\le h_{D-1}^*+h_D^*\).

Nill's Conjecture 1.8 (arXiv:0705.1082v2, printed page 4) asks for a dimension bound for non-lattice-pyramids with fixed degree and one fixed coefficient. The companion already disproves all its positive middle-coefficient cases, for every prescribed positive coefficient. The zero case below strengthens that conclusion, even if the coefficient in the original conjecture is understood to be positive. It is not a second independent named-conjecture resolution. Unlike the earlier companion's free joins with fixed full-dimensional factors, the new construction uses an overlattice that couples the prism's vertical coordinate to fractional coordinates in the simplex factor.

## Construction

Fix \(q=2(D-1)\). Work first in the real cone space \(\mathbb R^n\times\mathbb R^q\times\mathbb R\) with coordinates \((x,y,z)\). Let \(C\) be the rational polyhedral cone
\[
 x_i\ge0,\quad y_j\ge0,\qquad 0\le z\le \sum_{i=1}^n x_i.
\]
Write \(H(x,y,z)=\sum_i x_i+\sum_j y_j\). The height-one slice \(P=C\cap\{H=1\}\) is the convex hull of the following \(2n+q\) points:
\[
 (e_i,0,0),\quad (e_i,0,1)\quad (1\le i\le n),\qquad
 (0,e_j,0)\quad (1\le j\le q).
\]
Indeed for any \((x,y,z)\in P\), the total weight on the \(x\)-vertices is \(M=\sum_i x_i\), and \(0\le z\le M\). If \(M>0\), assign the upper and lower prism vertices weights \(x_i z/M\) and \(x_i(1-z/M)\); if \(M=0\), there are no prism-vertex weights. Assign weights \(y_j\) to the other vertices. These are a convex combination giving the claimed point. Conversely each displayed vertex satisfies the constraints. The \(x\)-prism is exposed by \(\sum y_j=0\); the \(y\)-simplex is exposed by \(\sum x_i=0\). Thus all displayed points are actual vertices. The polytope has full dimension \(n+q\) relative to the height-one hyperplane, since it has a point with all \(x_i,y_j>0\) and \(0<z<M\).

Let \(a\in\mathbb Z^{q}\) consist of \(D-1\) pairs \((1,k-1)\). Introduce the lattice
\[
 L=\mathbb Z^{n+q+1}+\mathbb Z\frac{(0,a,1)}{k}.
\]
The fractional generator has order exactly \(k\) modulo the standard lattice, because its final coordinate is \(1/k\). Its height is \(D-1\in\mathbb Z\). Therefore \(H\) is integer-valued on \(L\), and maps \(L\) onto \(\mathbb Z\) because a standard \(x\)-coordinate vector has height one. Choose \(p=(e_1,0,0)\in L\) of height one. The affine-span lattice of \(P\) is
\[
 p+(L\cap\ker H).
\]
The kernel is a rank-\((n+q)\) full lattice in the direction hyperplane (the standard kernel lattice is contained in it and it is discrete). Choosing any integral lattice basis identifies \(P\) with an ordinary full-dimensional lattice polytope in \(\mathbb R^{n+q}\); its lattice points in dilate \(mP\) correspond to \(C\cap L\cap\{H=m\}\) after translating by \(mp\). Thus the count in \(C\), graded by \(H\), is the usual Ehrhart series of \(P\) in this lattice. All displayed vertices are integral in the enlarged lattice.

## Exact Ehrhart series

Every lattice point of \(L\) belongs to precisely one of the cosets of the standard lattice indexed by \(j=0,\ldots,k-1\). In every coset \(x\) has integer coordinates. Count the lattice points of \(C\) by the formal power series with variable \(t\) marking \(H\).

In the zero coset, \(x,y,z\) are nonnegative integers. Put \(M=\sum_i x_i\), \(N=\sum_j y_j\). There are \(M+1\) allowable integer \(z\)'s, including both endpoints. The resulting series is
\[
 \begin{aligned}
 \sum_{x\in\mathbb Z_{\ge0}^n}\sum_{y\in\mathbb Z_{\ge0}^q}
       (M+1)t^{M+N}
 &=\left[\left(1+t\frac{d}{dt}\right)(1-t)^{-n}\right](1-t)^{-q}.
 \end{aligned}
\]
Equivalently, the sum is
\[
 \bigl((1-t)^{-n}+nt(1-t)^{-n-1}\bigr)(1-t)^{-q}
 =\frac{1+(n-1)t}{(1-t)^{n+q+1}} .
\]

For a nonzero coset indexed by \(j\in\{1,\ldots,k-1\}\), every coordinate of \(y\) has fractional part \(j/k\) or \(1-j/k\); each pair sums to one, so the total fractional \(y\)-height is exactly \(D-1\). These statements hold also for composite \(k\), since \(1\le j<k\) makes both fractional parts strictly between zero and one. We can uniquely write \(x\in\mathbb Z_{\ge0}^n\), \(y=\lfloor y\rfloor+\{ja/k\}\) with \(\lfloor y\rfloor\in\mathbb Z_{\ge0}^q\), and then \(H=M+\sum_l\lfloor y_l\rfloor+D-1\). The allowed \(z\)'s have fractional part \(j/k\), and the cone inequality \(0\le z\le M\) admits exactly \(M\) of them for every nonnegative integer \(M\) (none when \(M=0\)). Hence each nonzero coset contributes
\[
 \begin{aligned}
 \sum_{x,b\text{ nonnegative integer}}
 M t^{M+\sum_l b_l+D-1}
 &= t^{D-1}nt(1-t)^{-n-1}(1-t)^{-q}\\
 &=\frac{nt^D}{(1-t)^{n+q+1}} .
 \end{aligned}
\]
Summing over all \(k\) cosets gives
\[
 \sum_{m\ge0}|mP\cap L|t^m
 =\frac{1+(n-1)t+(k-1)n t^D}{(1-t)^{n+q+1}}.
\]
As the slice dimension is \(n+q\), this is precisely the asserted Ehrhart numerator. The degree is \(D\), since \((k-1)n>0\).

## Failure of every lattice-pyramid apex

A lattice pyramid admits a vertex \(v\) and an affine functional integral on its affine-span lattice, equal to one at \(v\) and zero at all other vertices. This necessary criterion follows by taking the last-coordinate functional in the standard lattice-pyramid form.

Each prism vertex belongs to a parallelogram with three other prism vertices, using another index in \(\{1,\ldots,n\}\), possible since \(n\ge2\). In particular the affine dependence
\[
 (e_i,0,0)+(e_{i'},0,1)=(e_i,0,1)+(e_{i'},0,0)
\]
rules out an affine function that is one on any of those four points and zero at all the others. So none of the prism vertices is even a geometric pyramid apex.

For a simplex vertex \((0,e_j,0)\), the unique affine function on the height-one hyperplane taking value one there and zero at all other vertices is the coordinate \(y_j\): this function has the required values, and the vertices affinely span that hyperplane, ensuring uniqueness. But the lattice point
\[
 \frac{(0,a,1)}{k}+(2-D)p
\]
has height \((D-1)+(2-D)=1\) and has \(j\)-th \(y\)-coordinate \(1/k\) or \(1-1/k\), strictly fractional. (This lattice point need not belong to \(P\); integrality is required on its whole affine-span lattice.) Therefore this coordinate function is not integral on the affine-span lattice. Every simplex vertex fails the lattice apex test.

This proves that \(P\) is not a lattice pyramid, despite being geometrically an iterated pyramid over a prism.

## Consequences and exact attribution

For \(k=2\) this gives \(h^*=1+a_1t+(a_1+1)t^D\) with \(a_1=n-1\) any positive integer, and dimension \(a_1+2D-1\). Stanley's inequality \(1+h_1^*\le h_{D-1}^*+h_D^*\), quoted explicitly by Nill in Remark 1.9 (arXiv:0705.1082v2, printed page 4), proves that the top coefficient in this example is sharp given the first coefficient and the vanishing penultimate coefficient. The example is also nonspanning in the enlarged lattice: all height-one points lie in the zero coset, since nonzero cosets have fractional y-height \(D-1\ge2\); this is consistent with the theorem of Hofscheier--Katthän--Nill that spanning lattice polytopes have no internal zeros.

As \(n\) grows, the middle coefficient vector is identically zero, the degree remains fixed, and both dimension and normalized volume grow without bound. Combining with our independent positive-coefficient companion and the known endpoint cases therefore leaves exactly the first and leading coefficients as the positions with the dimension-bounding property for every feasible fixed value. More strongly, every possible fixed value \(c\ge0\) at every middle position admits an unbounded-dimensional non-lattice-pyramid family. The assertion at the leading coefficient concerns only its feasible positive values. We do not claim classification of all Ehrhart numerators with internal gaps, nor that the earlier spanning-polytope inequality or the endpoint dimension bounds are new.

Direct primary-source checks: Nill *Lattice polytopes having h*-polynomials with given degree and linear coefficient*, European J. Combin. 29 (2008), DOI 10.1016/j.ejc.2007.11.002, arXiv:0705.1082v2, Theorem 1.7, Conjecture 1.8 and Remark 1.9; Hofscheier--Katthän--Nill, *Ehrhart theory of spanning lattice polytopes*, arXiv:1608.03166, Theorem 1.3. The earlier Henk--Tagami free join formulas (arXiv:0710.2665v2, Lemma 1.3 and Example 1.4) and ordinary prism formula (Example 1.7) are credited in the positive-coefficient companion, exact SHA b4de85af585ddeacfd5f3a24498a04f9695a07538e7c5f24b15e3e9d6e76152c. They use a product structure in the ordinary lattice; here the enlarged lattice couples the vertical coordinate with the apex coordinates, producing the missing penultimate coefficient. Indexed searches for all-zero middle coefficients, h* gap/nonpyramid and prism overlattice constructions returned no matching construction or dimension consequence. A separate direct WRS search for the source 0705.1082 and Nill middle coefficients, title/summary Ehrhart polynomial lattice simplex prism and Nill lattice pyramid, and fulltext Ehrhart prism pyramid returned no matching works. Priority remains provisional.

Independent exact small-case corroboration: direct scaled-lattice enumeration of all permitted coordinates and final-coordinate choices, with n=2..5, D=3..5, k=2..6 and every dilation m=0..D+2, matched the Ehrhart counts from the claimed numerator in 420 cases. This is a finite arithmetic check, not a substitute for the all-parameter proof. Private candidate source awaiting independent audits. No Lean or human peer review claimed.