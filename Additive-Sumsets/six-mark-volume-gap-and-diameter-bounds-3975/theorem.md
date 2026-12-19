# The six-mark volume minimum and distinct-sum diameter bounds

December 19, 2026. Independently internally audited.

For \(0\le s\le t\le1\), let \(K_{s,t}=\{N_{(0,s,t,1)}\le1\}\subset\mathbb R^4\), with \(N_v(x)=\tfrac12(\|x\|_1+|v\cdot x|+|(\mathbf1-v)\cdot x|)\). Then, within this normalized family,
\[
 \operatorname{vol}K_{s,t}\ge \frac32+\frac{s+1-t}{10},
\]
with the unique minimum \(3/2\) at \((s,t)=(0,1)\). In particular the six-mark minimum distinct-sum diameter has leading coefficient \(3/32<C_6\le9/64\), with the upper bound obtained by an explicit all-order family below. No strict **critical determinant optimal shape** is claimed by the volume theorem.

## Section formula and pointwise gap

Write the original coordinates as \((x_1,y,z,x_4)\). Make the determinant-one shear \(X=x_1+((1-s)y+(1-t)z)/2\), \(W=x_4+(sy+tz)/2\). The gauge becomes
\[
 (|y|+|z|)/2+\max(|X|,|(1-s)y+(1-t)z|/2)+\max(|W|,|sy+tz|/2).
\]
On a fixed sign quadrant of \(y,z\), put \(p=|y|+|z|\), \(r=|y|/p\), and let \(a,b\) be the two threshold coefficients after dividing by \(p\); then \(q=1/2+a+b\). At fixed \(p,r\), the \((X,W)\) section area is
\[
 4\left[p^2ab+p(a+b)(1-pq)+(1-pq)^2/2\right]
 \quad (0\le p\le1/q).
\]
Indeed the first quadrant is a product of the two base intervals, two rectangular strips, and one triangle for the two excess coordinates. Multiplying by Jacobian \(p\) and integrating \(p\) gives
\[
 F(a,b)=ab/q^4+1/(2q^2)-1/(6q^3).
\]
In every sign quadrant \(q\le1\). Its partial derivatives are
\[
 -F_a=a/q^4+4ab/q^5\ge a,\qquad -F_b=b/q^4+4ab/q^5\ge b.
\]
Let \(U=(1-s)r,V=(1-t)(1-r),W=sr,Z=t(1-r)\). The same-sign thresholds are \((a,b)=((U+V)/2,(W+Z)/2)\), with \(q=1\); the opposite-sign pair is \((a',b')=(|U-V|/2,|W-Z|/2)\). Integrating the two derivative lower bounds along sequential decreases in the coordinates yields
\[
 F(a',b')-F(a,b)\ge (a^2-a'^2+b^2-b'^2)/2=(UV+WZ)/2.
\]
As \(F(a,b)=1/3+ab\), the sum of same/opposite contributions is at least \(2/3+(r(1-r)+UW+VZ)/2\). The four sign quadrants give twice the integral of this sum. It follows that
\[
 \operatorname{vol}K_{s,t}\ge 3/2+[s(1-s)+t(1-t)]/3.
\]
In particular strictness away from the three triangle vertices is immediate; the edge calculation below resolves the remaining vertices and gives a stronger stability statement.

## Fixed-mean outward monotonicity and exact edge volume

Set \(m=(s+t)/2\), \(d=(t-s)/2\); by reflection assume \(m\le1/2\). For same signs the product \(ab\), integrated in \(r\), strictly decreases with \(d^2\): write \(b=(m+d(1-2r))/2,\ a=1/2-b\) and integrate. Pair opposite-sign integrands at \(r\) and \(1-r\). Assuming \(r\ge1/2\), put \(a_0=(1-m)(2r-1)/2\), \(b_0=m(2r-1)/2\), \(x=d/2\), so \(a_0\ge b_0\). The two terms are
\[
 G(x)=F(a_0+x,|b_0-x|)+F(|a_0-x|,b_0+x).
\]
If \(0\le x\le b_0\), both values of \(q\) are fixed and the sum of products is \(2a_0b_0-2x^2\), so \(G\) is nonincreasing. If \(x\ge a_0\), all four coordinates are nondecreasing and both partial derivatives of \(F\) are nonpositive. In the intermediate interval write \(U=a_0-b_0\) and \(z=2x\). The first term has derivative at most \(-(U+z)/(\tfrac12+U+z)^4\), by the exact derivative formulas. The second has derivative \((U-z)/q_0^4\), \(q_0=\tfrac12+a_0+b_0\ge\tfrac12+U\). It is nonpositive if \(z\ge U\); otherwise
\[
 \frac{U+z}{U-z}\ge \left(1+\frac{z}{1/2+U}\right)^4
\]
because the logarithm on the left is at least \(2z/U\), that on the right is at most \(4z/(1/2+U)\), and \(0<U\le1/2\). Thus \(G'(x)\le0\) on every smooth piece and the function is continuous at the breakpoints. The total volume therefore strictly decreases with increasing positive separation at fixed mean; the minimum for fixed mean is on \(s=0\) or its reflected edge.

For \(s=0,t=1-u\), \(0\le u\le1\), the same-sign integral is \(3/8+(u-2u^2)/24\). For the opposite signs the breakpoint is \(r=u/(1+u)\). On the first segment \(q=1-r\), \(a+b=q-1/2\), and \(b=tq/2\); the radial integral over \(r\) is \((8u+u^2-3u^3)/24\). On the second segment \(q=1-u(1-r)\), \(b=t(1-q)/(2u)\) and \(a=q-1/2-b\). Integrating the powers \(q^{-2},q^{-3},q^{-4}\) between \(1/(1+u)\) and 1 gives \(3/8-u/8\); the case \(u=0\) follows directly or by continuity. Doubling the sum gives
\[
 \operatorname{vol}K_{0,1-u}=\frac32+\frac{6u-u^2-3u^3}{12}\ge\frac32+\frac u6.
\]
For the normalized triangle let \(w=s+1-t\) and \(e=|s-(1-t)|=|1-s-t|\). At fixed mean the edge bound implies a gap at least \(e/6\), while the pointwise bound implies a gap at least \((w-(w^2+e^2)/2)/3\). If \(e\ge3w/5\) the first bound is at least \(w/10\); otherwise \(w\le1\) makes the second at least \((1-(1+(3/5)^2)/2)w/3>w/10\) for \(w>0\). This proves the stated global stability and unique volume minimizer.

## Consequences for six-mark distinct sums

The same projected-volume and endpoint-compression argument as the earlier five-mark result works in four dimensions. For \(v=\alpha\mathbf1+\ell u\), \(u=(0,s,t,1)\), convexity of \(z\mapsto|z|+|S-z|\), \(S=\sum x_i\), gives \(N_v\le N_u\), so the original body contains \(K_{s,t}\). Conversely every compressed body is a limit of strictly ordered original weights; the gauges are uniformly comparable to \(\|x\|_1\), so the critical determinant is continuous. By the [critical-determinant limit theorem](../critical-size-regularity-and-diameter-3813/theorem.md) the six-mark diameter constant equals the minimum critical determinant over the compressed shape family. The same uniform norm comparison and Mahler compactness show this joint minimum is attained by a lattice and shape. Minkowski gives at least \(3/32\), with equality requiring the unique minimizing volume shape \((s,t)=(0,1)\).

At this shape the body before shear is the convex join of two planar origin-centered hexagons in complementary two-planes, since its gauge is the sum of their two hexagon gauges \(\max(|x|,|y|,|x+y|)\). Choosing an edge of each hexagon and a supporting functional of value one on each selects as exposed face their join. That face is a genuine three-dimensional tetrahedron: each pair of edge endpoints is linearly independent in its own plane, and the two planes are complementary. The body therefore cannot tile by translation by the centrally symmetric facet necessity in [McMullen's translative tiling theorem](https://doi.org/10.1112/S0025579300010007). Equality in Minkowski would make \(K_{0,1}/2\) tile by the lattice: equality gives density one of the lattice packing, and any uncovered point lies in an open gap since the union of lattice translates of the closed bounded body is closed and locally finite. This contradicts the tetrahedral facet. Thus the global attained critical determinant is strictly greater than \(3/32\).

In original ordered \([0,1]^4\) weight coordinates the only volume minimizer is \(v=(0,0,1,1)\). Indeed if the compressed shape is balanced but \(\ell<1\), evaluate \(N_u-N_v>0\) at \(x=(1,1,-1,-1)\), where \(\sum x_i=0\) and \(u\cdot x=-2\ne0\). Homogeneity puts an open set of positive volume inside \(K_v\) and outside \(K_u\), so volumes differ strictly. An all-equal \(v\) has \(N_v=\tfrac12(\|x\|_1+|S|)\le N_{(0,0,1,1)}\), and the same strict evaluation handles that degenerate case.

This proves no claim that the minimizing *critical determinant* occurs at the balanced endpoint, and no quantitatively sharp strict determinant gap above \(3/32\).

## Explicit upper bound at every large order

For a short geometric witness at the balanced body, let \(L\) be the planar lattice with columns \((1,-1/2),(1/2,1/2)\), determinant \(3/4\), and write \(H(x,y)=\max(|x|,|y|,|x+y|)\). No nonzero point has \(H<1\): if \(x=a+b/2,\ y=-a/2+b/2\) for integers \(a,b\), the integers \(2x,2y,2x+2y\) would all have absolute value at most one. Since \(2x-2y=3a\), one gets \(a=b=0\). Now take half of the index-four sublattice of \(L^2\) with the two coordinates congruent modulo \(2L\). A vector with both components nonzero has sum gauge at least two before scaling; if one is zero the other lies in \(2L\), giving the same bound. This is an admissible lattice of covolume \(4(3/4)^2/2^4=9/64\). Since the balanced weight lies on the boundary of the ordering cone, one may slightly expand this lattice before moving to strictly ordered weights; uniform gauge continuity gives the same limiting upper constant in the variational theorem.

Here is also a concrete integral realization, giving \(D_6(h)\le(9/64)h^4+O(h^3)\) rather than just the asymptotic bound. Set
\[
 A=\begin{pmatrix}6&2&1&3\\0&2&1&0\\0&0&3&1\\0&0&0&1\end{pmatrix},
 \quad u=(0,0,1,1),\quad
 y=(-2,-3,2,1),\quad w=yA=(-12,-10,1,-3).
\]
Then \(\det A=36\), \(N_u(Az)\ge4\) for every nonzero integral \(z\), and \(\|z\|_\infty\le N_u(Az)\). The first norm assertion follows by testing every integer point of balanced gauge below 4, using triangular back substitution to test membership in \(A\mathbb Z^4\). The second follows by evaluating the adjugate rows on the twelve vertices of the join of the two hexagons; all absolute values are at most 36. Both finite checks are in `check.cjs`.

For a positive multiple \(m\) of 6 put \(M=mA+I\) and append row \(-uM+w\) and a final row making column sums zero. Write \(b=\det M\); the other four positive marks divided by \(b\) are the entries of \(v=u-wM^{-1}\), because \(vM+(-uM+w)=0\). These marks are integers by the adjugate identity. For large \(m\), \(v=(2/m,3/m,1-2/m,1-1/m)+O(m^{-2})\), so they are strictly ordered between 0 and 1. The relation columns are saturated: if rank drops modulo a prime \(p\), a nonzero kernel vector \(z\) satisfies \(Mz=0\) and \(wz=0\). If \(p\mid m\) this is impossible. Otherwise \(Az=-z/m\), hence each of \(y,yA,yA^2,yA^3\) annihilates \(z\). Their determinant is 48, so \(p\in\{2,3\}\), contrary to \(6\mid m\). Thus the columns give the full integer kernel of the signed order and weight equations.

For a coefficient vector \(z\), the completed signed relation differs from the \(m\)-scaled balanced one by an error of half-\(\ell^1\) norm at most \(27\|z\|_\infty\): the middle four error rows are \(I\), the upper error row is \(w-u\), and the zero-mark error row is \(u-\mathbf{1}-w\). Its collision order is therefore at least \((m-27)N_u(Az)\ge4(m-27)\) for every nonzero \(z\), once \(m>27\). Choose the least sufficiently large multiple of 6 satisfying \(4(m-27)>h\). Then \(m=h/4+O(1)\), and \(b=\det(mA+I)=36m^4+O(m^3)=(9/64)h^4+O(h^3)\). This construction is not a claim that the upper constant is optimal.
