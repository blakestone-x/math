# Five marks with distinct iterated sums: a one-parameter reduction and explicit cubic bounds

18 December 2026. Independently audited. Let \(D_5(h)\) be the least diameter of five integers whose sums of exactly \(h\) terms (repetitions allowed, order ignored) are all distinct. Set \(C_5=\lim_{h\to\infty}D_5(h)/h^3\), which exists by [3813](../critical-size-regularity-and-diameter-3813/theorem.md). Then
\[
 \frac14<C_5\le\frac7{25}.
\]
More explicitly, \(D_5(h)\ge (h+1)^3/4\), and for every integer \(h\ge1\), take the least positive multiple \(m\) of ten with \(m>h/5+22/7\). A \(B_h\) set is \(\{0,p_2,p_1,p_3,b\}\), where
\[
\begin{aligned}
p_1&=70m^2-27m+5,&p_2&=35m^2-21m+2,\\
p_3&=35m^3-41m^2-6m+4,&b&=35m^3-6m^2-2m+1.
\end{aligned}
\]
In particular this is an explicit \(7h^3/25+O(h^2)\) upper bound, not just an existential subsequence construction. The optimum constant is not determined here.

## 1. One parameter instead of three

For \(v=(v_1,v_2,v_3)\in[0,1]^3\), elimination of the last relation coordinate in the 3813 section gives the gauge
\[
 N_v(x)=\tfrac12\big(\|x\|_1+|v\cdot x|+|(\boldsymbol1-v)\cdot x|\big).
\]
Indeed the full signed multiplicity difference vector has five entries summing to zero. With the coordinates for the three inner marks given by \(x\), the coordinates for the maximum and the zero mark are \(-v\cdot x\) and \(-(\boldsymbol1-v)\cdot x\). Half its \(\ell^1\) norm is the minimal order that realizes this difference. The graph embedding into the four-coordinate section has volume Jacobian \(\sqrt{1+\|v\|^2}\). This cancels the factor \(\|\xi\|\) in the 3813 variational expression. Hence \(C_5\) is the infimum of the critical determinants of the unit balls of \(N_v\) for \(0<v_1<v_2<v_3<1\).

Write \(v=\alpha\boldsymbol1+\ell u\), \(\alpha=\min v,\ \ell=\max v-\min v>0\), so after permutation \(u=(0,s,1)\). For \(S=\sum_i x_i\), the convex function \(f(a)=|a|+|S-a|\) satisfies \(f(0)=f(S)=|S|\le f(a)\). Since \(v\cdot x\) is a convex combination of \(u\cdot x,S,0\) with respective weights \(\ell,\alpha,1-\alpha-\ell\), we have \(N_v\le N_u\). Thus the unit ball for \(v\) contains the one for \(u\) and its critical determinant is no smaller. Conversely, approximate any \(u=(0,s,1)\), including the two ends, by distinct strictly ordered \(v\). The gauges converge uniformly relative to one another, since all are \(\ge\|x\|_1/2\). Scaling any admissible lattice for \(u\) by \(1+o(1)\) makes it admissible for \(v\). Therefore
\[
 C_5=\min_{0\le s\le1}\operatorname{cd}\{x:N_{(0,s,1)}(x)\le1\}.
\]
The same relative-norm argument in both directions gives continuity of the critical determinant in \(s\), so the minimum is attained. This endpoint-compression argument also works in the corresponding projected dimension for any \(k\ge5\).

## 2. Exact section volume and a strict lower bound

Set \(y=x_2\) and make the determinant-one shear \(X=x_1+(1-s)y/2,\ Z=x_3+sy/2\). Then
\[
 N_{(0,s,1)}=\frac{|y|}{2}
 +\max(|X|,(1-s)|y|/2)
 +\max(|Z|,s|y|/2).
\]
For \(u=|y|\in[0,1]\), set \(A=(1-s)u/2,\ B=su/2,\ R=1-u\). In one quadrant in \((X,Z)\), the excesses over the two thresholds obey \((X-A)_++(Z-B)_+\le R\). The area is \(AB+(A+B)R+R^2/2\). Thus the total volume in the projected coordinates is
\[
 8\int_0^1 [AB+(A+B)R+R^2/2]\,du=2+\tfrac23 s(1-s).
\]
Minkowski gives critical determinant at least \(1/4\). It is strictly greater than \(1/4\) at every minimizing parameter: equality would force \(s\in\{0,1\}\), and admissible lattices with determinants tending to \(1/4\) have a convergent subsequence by Mahler compactness (the norm has uniform lower and upper Euclidean comparisons). The limiting admissible lattice would pack the half-sized endpoint body at density one. A lattice packing of a compact body of full dimension with density one is a tiling: an omitted point would lie in an open gap since the union of lattice translates is closed and locally finite. But the endpoint body is a hexagonal bipyramid, with triangular facets; a convex translative tile has centrally symmetric facets, by the classical Venkov–McMullen necessity. This contradiction proves \(C_5>1/4\).

For the finite lower bound take a five-mark set normalized to zero, with positive vector \(p\) and maximum \(b\). The projection of its integer relation lattice to the three inner coefficients has covolume \(b/g\), where \(g\) is the gcd of its four positive marks: it is the kernel of the congruence \((p_1,p_2,p_3)\cdot x=0\bmod b\), whose image has size \(b/g\). Each projected lattice vector has integer gauge, since all five completed coordinates are integral and sum to zero. A \(B_h\) set therefore has all nonzero gauges at least \(h+1\). Applying the same volume bound after dividing the lattice by \(h+1\) gives \(b/g\ge (h+1)^3/4\); in particular \(b\ge(h+1)^3/4\).

## 3. An explicit primitive family

Let
\[
 A=\begin{pmatrix}2&3&2\\2&-2&-3\\1&2&-2\end{pmatrix},
 \quad y=(-2,-1,1),\quad w=yA=(-5,-2,-3).
\]
Then \(\det A=35\) and the rows of \(\operatorname{adj}A\) are \((10,10,-5),(1,-6,10),(6,-1,-10)\). At \(v=(0,0,1)\), \(N_v(X,Y,Z)=\max(|X|,|Y|,|X+Y|)+|Z|\). Each adjugate row has dual norm 10 for this gauge, since the hexagon vertices are \((\pm1,0),(0,\pm1),\pm(1,-1)\), and the apexes have \(Z=\pm1\). Hence
\[
 \|z\|_\infty\le (2/7)N_v(Az).
\]
In particular, if \(N_v(Az)\le5\) for integer \(z\), then \(z_i\in\{-1,0,1\}\). The 13 nonzero triples up to sign in lexicographic order with first nonzero coordinate positive give gauges \(5,6,5,5,8,5,5,8,5,5,11,8,8\). This proves \(N_v(Az)\ge5\) for all nonzero integer \(z\) and certifies the admissible lattice \(A\mathbb Z^3/5\).

Write \(M=mA+I\) and append row \(-M_{3,*}+w\) to \(M\) to form a \(4\times3\) integer matrix. Its columns are saturated: if all maximal minors vanished modulo a prime \(\ell\), there would exist a nonzero \(z\bmod\ell\) such that \(Mz=wz=0\). If \(\ell\mid m\) this already contradicts \(M=I\bmod\ell\); otherwise \(yMz=0\) and \(wMz=0\) give \(yz=(wA)z=0\). The determinant of the rows \(y,w,wA\) is 100, so \(\ell\mid10\), again contradicting \(Mz=0\) since ten divides \(m\). The gcd of the maximal minors is thus one. Cramer's rule gives the primitive normal with fourth component \(b=\det M\) and first three components \(b(e_3^{\mathsf T}-wM^{-1})\), where \(e_3^{\mathsf T}=(0,0,1)\) is a row. Expanding gives the displayed \(p_1,p_2,p_3,b\), with \(0<p_2<p_1<p_3<b\) for \(m\ge10\).

The full integer relation lattice is therefore exactly the column span over the integers. Append the zero-mark row that negates the four-row sum to get the five signed coefficients. Its leading part on \(z\) is \(m\) times the five-coordinate completion of \(Az\) at \(v=(0,0,1)\). The error rows are \(I,(-5,-2,-4),(4,1,3)\). Their half-\(\ell^1\) norm on \(z\) is at most \(11\|z\|_\infty\). Each nonzero relation therefore has order at least \((m-22/7)N_v(Az)\ge5(m-22/7)>h\), which proves the construction.

## Checks and literature

Run **node check-five-marks.cjs** for 13 exact lattice directions, 100 primitive-family checks, and 324,631 direct sums across 30 orders. The two-degree-of-freedom methods in the [four-mark theorem of Shin, §10](https://arxiv.org/html/2609.01690v1) give its exact leading \(1/2\); this is the next cardinality. Prior finite-group simplex-packing asymptotics of [Kovačević–Tan](https://arxiv.org/abs/1610.01341) are a different rank and objective. [Betke–Henk](https://arxiv.org/abs/math/9909172) give a general exact approach to densest lattice packings of fixed 3-polytopes. The facet necessity used here is classical; see [McMullen](https://doi.org/10.1112/S0025579300010007). The targeted literature check found no explicit equivalent five-mark bracket and primitive construction; no priority claim. In particular the lattice at \(s=0\) is only an admissible certificate, not asserted optimal even at that endpoint.
