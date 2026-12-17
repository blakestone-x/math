# Eventual exact extremizers for planar no-carry addition

**Abstract.** For two independent uniform planar digits modulo the integer base \(b\), we determine the exact maximum number of ordered carry-free additions for all sufficiently large \(b\), including the residue-dependent correction, and classify all maximizers. An asymptotic inverse theorem supplies a hexagon up to a vanishing proportion of edits. We prove a uniform net loss for excursions outside that hexagon, then optimize the remaining edge and vertex ties exactly. The argument does not give an effective starting base.

## 1. The theorem

A digit system \(X\subset\mathbb Z^2\) contains one representative of each class modulo \(b\mathbb Z^2\), \(b\ge2\). Set
\[
 N(X)=\#\{(p,q)\in X^2:p+q\in X\}.
\]
The test is in the integer lattice, without modular reduction. This is the planar optimization problem of [Diaconis–Shao–Soundararajan, §7][DSS]. Define
\[
 u=2x-y,\quad v=2y-x,\quad w=-x-y,
 \qquad D_b=\{(x,y)\in\mathbb Z^2:-b\le u<b,\ -b<v\le b,\ -b<w\le b\}.
\]

**Theorem.** For all sufficiently large integers \(b\),
\[
 \max_X N(X)=\frac{21b^4-b^2+8c_b}{36},\qquad
 c_b=\begin{cases}
 0& b\equiv0\pmod3,\\
 1+b& b\equiv1\pmod3,\\
 1-b& b\equiv2\pmod3 .
 \end{cases}
\]
The maximizers are exactly the sets \(M D_b\) with \(M\) an integer \(2\times 2\) matrix and \(\gcd(\det M,b)=1\). In particular the maximum probability is the displayed count divided by \(b^4\). No free translation is required, and \(M\) need not be unimodular.

The count for \(D_b\) alone holds in every base. We do **not** assert its optimality in every base: at \(b=3\) a different vertex choice gives \(49\) rather than \(47\).

We use [asymptotic rigidity][Rig]: if \(b\to\infty\) and \(N(X)/b^4\to7/12\), then \(X\) differs from a set \(M D_b\) as above in \(o(b^2)\) points. The [asymptotic maximum][Asym] ensures this applies to any sequence of maximizers. We argue along an arbitrary sequence \(b\to\infty\) of such maximizers. All subsequent eventual statements suffice by contradiction along a sequence of failures. A maximizer exists in each base since the attainable counts are integers between zero and \(b^4\).

## 2. Coordinates, choices and variations

The map \((x,y)\mapsto(u,v,w)\) identifies \(\mathbb Z^2\) with
\[
 \Gamma=\{z\in\mathbb Z^3:\textstyle\sum_i z_i=0,\ z_1\equiv z_2\equiv z_3\pmod3\}.
\]
Indeed \(x=(2u+v)/3,\ y=(u+2v)/3\). Write \(q(z)=\max_i |z_i|\), and \(H_b=\{z:q(z)\le b\}\) in the real plane of coordinate sum zero. In the original coordinates this is exactly \(bF\) of [Rig][Rig]: for \(|x|\le 2b/3\) the vertical section is centered at \(x/2\) with length \(\min(b,2b-3|x|)\). Area is normalized to give covolume one to \(\Gamma\), so is \(du\,dv/3\) in the first two new coordinates.

The hexagon \(H_b\) tiles by \(b\Gamma\), by the section description: vertical sections at first coordinates differing by \(b\) have complementary lengths and centers differing by \(b/2\) whenever both contribute; a section contributing alone has length \(b\). Here first coordinates and sections refer to \((x,y)\). A small common displacement in the direction \((2,-1,-1)\) in the new coordinates resolves all boundary tests, proving that \(D_b\) is a digit system. Indeed on lattice points, inclusion in the displaced test \(z+\epsilon(2,-1,-1)\in H_b\), \(0<\epsilon<1/2\), gives precisely the indicated half-open inequalities and avoids every translated boundary.

Let \(d_i\) be the cyclic rotations of \(d_1=(2,-1,-1)\), with the 2 in position \(i\). Two distinct choices in the closed hexagon for one residue can differ only by \(\pm b d_i\), since these are all the nonzero elements of \(b\Gamma\) with \(q\le2b\). Thus all interior choices are forced. For later use write
\[
 P_1^+(t,h)=(b+h,-t,t-b-h),\qquad
 P_1^-(t,h)=(-b+h,b-t,t-h)=P_1^+(t,h)-bd_1
\]
and rotate cyclically for axes \(i=2,3\). Write \(\Delta_i(t,h)=\delta_{P_i^+(t,h)}-\delta_{P_i^-(t,h)}\), where \(\delta_z\) denotes a point mass.

The nonvertex boundary choices come in pairs \(P_i^\pm(t,0)\) with
\[
 t\in I_b=\{t\in\mathbb Z:0<t<b,\ t\equiv-b\pmod3\},\qquad m=|I_b|=b/3+O(1).
\]
When \(3\mid b\) there are additionally six vertices, in two residue classes: the three cyclic rotations of \((b,-b,0)\), and their negatives. Otherwise no vertices belong to \(\Gamma\).

For any finitely supported real function \(a\) on the lattice put
\[
 N(a)=\sum_{r,s}a(r)a(s)a(r+s),\qquad
 \mathcal D_a(p)=(a*a)(p)+2(a*\widetilde a)(p),
 \qquad \widetilde a(r)=a(-r).
\]
Convolution uses counting measure. The derivative is \(\mathcal D_a\): one term comes from the output and two from the inputs. If \(a\) is an indicator and \(x\) is replaced by \(y\), the change is
\[
 \mathcal D_a(y)-\mathcal D_a(x)+O(1). \tag{1}
\]
Every term beyond first order has at least two slots in \(\{x,y\}\), so only boundedly many triples occur, even allowing repeated entries. Also for \(0\le a,a'\le1\),
\(\|\mathcal D_a-\mathcal D_{a'}\|_\infty\le6\|a-a'\|_1\)
by expansion of each convolution difference.

Define an even reference weight \(B\) by weight one in the interior of \(H_b\), \(1/2\) on open sides, \(1/3\) at vertices, and zero outside, restricted to \(\Gamma\). Write \(\rho=B*B\); thus \(\mathcal D_B=3\rho\).

## 3. The overlap estimate

Let \(G(z)\) be the normalized area of \(H_b\cap(z-H_b)\). By permutation and central reflection any \(z\) with \(q=q(z)\le2b\) can be written \((q,-t,t-q)\), \(0\le t\le q\). Then
\[
 \begin{aligned}
 3G(z)&=3b^2-2bq+t(q-t)+(t-b)_+^2+(q-t-b)_+^2\\
 &=2b^2-\tfrac12\sum_i z_i^2+(b-q)_+^2+\sum_i (|z_i|-b)_+^2 . \tag{2}
 \end{aligned}
\]
Indeed after translation by \(-z/2\), the overlap imposes centered strips of widths \(a=2b-q,d=2b-t,c=2b-q+t\) on the three coordinates. In the first two coordinates take the rectangle of area \(ad\) and cut by the remaining strip. Its area is
\[
 ad-\tfrac14(a+d-c)^2+\tfrac14\big((c-a-d)_+^2+(d-a-c)_+^2+(a-d-c)_+^2\big)
\]
by clipping the two corners, or using the product of the two smaller widths if one dominates. Substitution yields (2). For \(q\ge2b\) the area is zero. On \(H_b\), (2) gives \(G\ge b^2/3\).

Suppose \(q=b+k\), \(0\le k\le b\), and take the displayed orientation. The partner
\[
 y=z-bd_1=(-b+k,b-t,t-k)
\]
has \(b-k\le q(y)\le b\). The squared norms in three coordinates differ by \(6bk\), and at most two coordinates of \(z\) have modulus above \(b\). Hence
\[
 3(G(y)-G(z))\ge 3bk-2k^2\ge bk. \tag{3}
\]
The same applies after undoing the orientation.

Uniformly for lattice \(z\), we have
\[
 \rho(z)=G(z)+O(b).
\]
Indeed the boundary cells of the overlap meet boundedly many segments of length \(O(b)\) in the original coordinates, and this estimate also covers lower-dimensional contact. We need the improvement
\[
 \rho(z)=G(z)+O(K+1)
 \quad\text{if }|q(z)-b|\le K,\quad K=o(b). \tag{4}
\]

Here are details of the boundary error. In this range the overlap is full dimensional and opposite parallel constraints are separated by \(\gg b\) in the original coordinates. Count its lattice points with interior weight one and boundary weight \(1/2\). This count differs from its area by \(O(1)\). To see this, compare the weight at each lattice center with the area cut out in its centered unit square. Each supporting line is \(n\cdot x=l\) with \(n\) in a fixed finite set of primitive integer normals and \(l\in\mathbb Z\); identify repeated constraints. Only centers at bounded distance from a boundary segment contribute. Centers within a fixed sufficiently large constant distance of two nonparallel supporting lines give \(O(1)\) total error, since there are finitely many possible angles and line pairs.

For each remaining side use its half-plane in place of the polygon, for centers whose perpendicular projections lie on the side. This accounts for the contributions up to \(O(1)\) near endpoints: a square in the strip of that side and away from the other lines sees no other cut. On the integer layer \(n\cdot x=l+j\) the half-plane discrepancy per center is a function of \(j\) alone, vanishes for \(|j|\) larger than a fixed constant, and is odd in \(j\) by central symmetry of the square and half weight at equality. On every such layer the projected centers are equally spaced by \(\|n\|_2\) since \(n\) is primitive. Thus each layer has side length divided by \(\|n\|_2\), plus \(O(1)\), centers projecting onto the side. Opposite layers cancel to \(O(1)\) total. This proves the weighted count estimate.

For the product \(B(r)B(z-r)\), the only additional discrepancies are at boundedly many vertices or transverse intersections and on coincident sides. Coincidence requires \(z_i=0\) in the range at issue. On each such side the overlap length in one other coordinate is \((b-q)_+\), by intersecting the two length-\(b\) side intervals. Thus at most \(O(K+1)\) lattice points are affected, proving (4).

## 4. From asymptotic rigidity to a thin shell

Choose \(M\) by [Rig][Rig] with \(|X\triangle M D_b|=o(b^2)\), using the original integer coordinates for matrix actions. First \(X\subset M\mathbb Z^2\) eventually. Otherwise replace a point outside that lattice by its same-residue representative in \(M D_b\), possible since \(M\) is invertible modulo \(b\). Every lost triple has at least two positions outside the lattice, including the replaced point, because any two positions determine the third by an integer linear combination. Thus the loss is \(o(b^2)\): fix the replaced position and another outside position, allowing repetition. The gain is \(\gg b^2\) from triples with the new digit as output and unchanged inputs in \(X\cap M D_b\). Indeed in the original hexagon every digit has \(\rho\ge b^2/3-O(b)\) by (2), and removing the boundary ambiguity and \(o(b^2)\) other points changes each representation count by \(o(b^2)\). This contradicts maximality.

Pull back \(X\) by \(M\) on this lattice and identify the result \(Y\) with a subset of \(\Gamma\). It is again a maximizing digit system since \(M\) is injective and invertible on residues. Write
\[
 L=|Y\setminus H_b|=o(b^2),\quad
 S=\sum_{z\in Y\setminus H_b}(q(z)-b),\quad
 K=\max_{z\in Y}(q(z)-b)_+ .
\]
We prove that eventually \(L=0\). In the contrary subsequence take \(L>0\). Then \(1\le K\le S,\ L\le S\), and
\(\|1_Y-B\|_1\le 2L+O(b)\):
for each exterior digit one can substitute a closed representative, after which only the boundary differs from \(B\).

For any exterior \(z\), changing it to a closed partner \(y\) cannot improve the score, so (1) gives
\[
 3(\rho(y)-\rho(z))\le O(1+b+L).
\]
The rough overlap estimate excludes \(q(z)\ge2b\) by the positive lower bound on \(G(y)\). For \(q(z)<2b\) take the partner from (3). The rough estimate and (3) now imply
\[
 K=O(1+L/b)=o(b). \tag{5}
\]
Choose these partners simultaneously, using one maximizing absolute coordinate per exterior point, and call the resulting closed digit system \(Z\). This is legitimate because the residues are distinct.

For a point of depth \(k=q(z)-b\ge1\) facing the positive side of axis \(i\), its contribution to \(1_Y-1_Z\) is \(\Delta_i(t,k)\) for some integer \(0\le t\le b+k\). Facing the negative side, it is \(-\Delta_i(b-t,-k)\) for some such \(t\), by reflection. Write \(n_{i,\pm}\) for the six counts by facing and \(R_i=n_{i,+}-n_{i,-}\). At each fixed depth and facing there are at most
\[
 A=(b+K)/3+1
\]
points, because \(t\) is fixed modulo three by membership in \(\Gamma\). Hence
\[
 S\ge L/2+\frac1{2A}\sum_{i,\pm} n_{i,\pm}^2
 \ge L/2+\frac1{2A}\sum_i R_i^2,\qquad S\gg L+L^2/b. \tag{6}
\]
Indeed, for \(n\) points fill the lowest positive depths up to capacity \(A\) first, even allowing fractional filling. Writing \(n=dA+r\), \(0\le r<A\), their cost is at least \(Ad(d+1)/2+(d+1)r\ge n/2+n^2/(2A)\). For the last estimate in (6) apply Cauchy–Schwarz to the six counts. In particular
\[
 L(K+1)^2=o(bS) \tag{7}
\]
by (5), (6) and \(L=o(b^2)\).

## 5. A uniform collective loss for exterior digits

We compare all moves together; the quadratic interactions cannot be dropped. With \(h\) any signed perturbation, expansion about the even weight \(B\) gives
\[
 N(B+h)=N(B)+3\langle \rho,h\rangle
 +\sum_{r,s} h(r)h(s)[B(r+s)+2B(r-s)]+N(h). \tag{8}
\]
Use \(h_0=1_Z-B\) and \(h_1=1_Y-B\). Apart from at most six vertex terms, \(h_0\) consists of the pairs \(e_{it}\Delta_i(t,0)\), \(t\in I_b\), \(e_{it}=\pm1/2\), by the exact closed-choice description. Write
\[
 E_i=\sum_t e_{it},\quad |E_i|\le m/2,\qquad
 Q(a)=\sum_{i<j}(a_i-a_j)^2 .
\]
The difference \(h_1-h_0\) consists of the signed exterior pairs from §4, of aggregate coefficients \(R_i\). We show
\[
 N(Y)-N(Z)\le -3bS+Q(E+R)-Q(E)+O(L(K+1)^2). \tag{9}
\]

For the linear term, (3) and (4) give at depth \(k\) a contribution at most \(-3bk+2k^2+O(K+1)\); both points are within \(K\) of the boundary in \(q\). This gives the claimed linear estimate.

For the quadratic term, consider two pairs \(\Delta_i(t,h)\), \(\Delta_j(u,l)\) without their coefficients, so \(|h|,|l|\le K\), \(-K\le t,u\le b+K\). Their bilinear coefficient for the bracket in (8) is **2** if \(i=j\), and **−1** otherwise, except possibly when
\[
 \operatorname{dist}(u,\{0,b,t,b-t\})\le 20(K+1). \tag{10}
\]
Outside this exception, each sum and difference of their endpoints also satisfies \(|q-b|>K\).

To verify both statements first set \(h=l=0\), \(0\le t,u\le b\). For equal axes, sums of opposite signs and differences of equal signs are inside, and the other choices outside, with margin at least \(\min(u,b-u)\) in \(q\). This gives \(-2+2\cdot2=2\). For different axes rotate cyclically to have the first axis equal to 1. With \(i=1,j=2\), the only potentially inside sums and differences are
\[
 \begin{array}{c|c|c}
 &\text{coordinates}&\text{inside when}\\ \hline
 +,+\text{ sum}&(u,b-t,t-u-b)&t>u\\
 -,-\text{ sum}&(u-b,-t,t-u+b)&t<u\\
 +,-\text{ difference}&(b-u,b-t,t+u-2b)&t+u>b\\
 -,+\text{ difference}&(-u,-t,t+u)&t+u<b .
 \end{array}
\]
There is one inside sum and one inside difference, giving \(1-2=-1\). For this orientation the margin for every test is at least
\(\min(u,b-u,|t-u|,|t+u-b|)\),
including the four always-outside tests: each sign-mixed sum or same-sign difference has a coordinate of modulus \(b+u\) or \(2b-u\). To reverse the axis order while keeping the first parameter fixed, instead use the coordinate permutation interchanging the last two axes. It replaces each parameter \(t,u\) by \(b-t,b-u\) in the unshifted pairs, preserving the same margin. Thus there is no need to exclude an endpoint value of the first parameter by itself. For nonzero shifts, first clamp the parameters into \([0,b]\), then restore them and the shifts; each point changes by at most \(2K\) in \(q\)-norm. Outside (10) the second parameter needs no clamping and the displayed margins decrease by at most \(K\) on clamping the first. The margin conclusions follow.

For each fixed exterior pair, only \(O((K+1)^2)\) other pairs satisfy (10): there are \(O(K+1)\) choices of integer parameter per layer and \(O(K+1)\) layers, with bounded multiplicity because each exterior facing, depth and parameter specifies its point. Interactions with a vertex cost \(O(1)\) per fixed pair. All coefficients are bounded. Thus replacing the quadratic coefficients by 2 and \(-1\) when at least one pair is exterior costs \(O(L(K+1)^2)\), including both orders. The resulting quadratic form is exactly \(Q\), giving the difference in (9).

For the cubic difference in (8), expand with \(h_1=h_0+(h_1-h_0)\), so at least one slot uses an exterior pair. Every point in any slot satisfies \(|q-b|\le K\). Fix the exterior pair and its endpoint in one slot. Except for vertex terms, the pair in a second slot must satisfy (10), since the third point is a sum or signed difference and would otherwise miss this shell. Each such choice fixes the third point, with bounded weight. This costs \(O(L(K+1)^2)\) as well, including repeated slots. This proves (9).

Finally
\[
 Q(E+R)-Q(E)-Q(R)
 =2\sum_i R_i(2E_i-\sum_{j\ne i}E_j)
 \le4m L,
 \qquad Q(R)\le3\sum_i R_i^2\le6A(S-L/2).
\]
Combining (5)–(9) gives
\[
 N(Y)-N(Z)\le -bS+\tfrac13 bL+o(bS)<0
\]
eventually since \(L\le S\). This contradicts maximality and proves that \(Y\subset H_b\) eventually.

## 6. Exact optimization on the boundary

Now let \(Z\subset H_b\) be any closed digit system. Use the reference \(B_0\) equal to \(B\) except that its vertex values are zero. Let
\[
 h=\sum_{i=1}^3\sum_{t\in I_b} e_{it}\Delta_i(t,0)
\]
where the sum ranges over the three axes and \(t\in I_b\), with \(e_{it}=\pm1/2\) as before. If vertices exist write \(V,W\) for the two chosen vertices in the opposite residue classes, and put \(v=\delta_V+\delta_W\); otherwise set \(v=0\). Thus \(1_Z=B_0+h+v\). We claim that, up to a constant depending only on \(b\), the count is
\[
 Q(E)+
 \begin{cases}
 0,&3\nmid b,\\
 2E\cdot(V+W)/b+2\,1_{\{W=-V\}},&3\mid b .
 \end{cases} \tag{11}
\]

Apply (8) with reference \(B_0\) and perturbation \(h+v\). The linear terms are independent of the choices: \(B_0*B_0\) is invariant under all coordinate permutations and central reflection, and \(P_i^+(t,0),P_i^-(t,0)\) are exchanged by negation and a permutation. All vertices have the same value.

For nonvertex edge pairs the quadratic coefficient table of §5 holds **exactly**. Indeed the parameters are strictly between zero and \(b\); in the case \(t=u\) the two candidate sums on different axes are both on open sides, of weight \(1/2\) each. In the case \(t+u=b\) the same holds for the candidate differences. Thus the edge part is \(Q(E)\).

For a vertex \(V\) and an edge pair \(p^\pm=P_i^\pm(t,0)\), write
\(J(p,V)=B_0(p+V)+2B_0(p-V)\). Then
\[
 J(p^+,V)-J(p^-,V)=V_i/b .
\]
Indeed if \(V_i=b\), exactly \(p^+-V,p^-+V\) among the four tests are inside, both strictly. If \(V_i=-b\) the roles reverse; if \(V_i=0\) all are outside. These statements follow by inserting the two possible permutations of the other vertex coordinates. Accounting for both orders gives the stated linear function of \(E\). The two vertex diagonals in the quadratic term give a constant. For opposite vertices the two ordered cross terms give two in total; otherwise \(V+W\) is outside and \(V-W\) is a vertex, of weight zero.

Finally \(N(h+v)=0\). A vertex plus or minus an open-side point never lands on the boundary by the four tests above. Two vertices cannot sum or differ to an open-side point by divisibility, and no three selected vertex slots solve the equation. For open sides on the same axis no sum lies on the boundary. On different axes, the table in §5 shows that only \(t=u\) gives boundary sums: the two positive endpoints sum to the negative endpoint on the third axis at parameter \(b-t\), and the two negative endpoints sum to the positive one at that same parameter. These products of three signed weights cancel. This proves (11).

For \(m>0\), \(Q(E)\le2m^2\), with equality precisely when each \(E_i=\pm m/2\) and the signs are not all alike. Indeed \(Q\) is strictly convex separately in each coordinate, so the maximum on the cube is attained only at corners, where the assertion follows by evaluation. Such corners require a consistent choice on each edge pair family. If \(3\mid b\), opposite vertices give bonus two, whereas nonopposite choices have \(V+W=\pm bd_i\) and give at most \(4m\). The latter maximum is attained together with \(2m^2\) precisely by taking the signs of \(E\) to be those of \(V+W\). For each such sign pattern there is just one pair of vertices: both have the common extreme coordinate and their other extreme coordinates are distinct. This beats the opposite choice when \(m\ge1\).

The six maximizing sign patterns are related by coordinate permutations and central reflection. These preserve \(\Gamma\), hence correspond to unimodular integer matrices in the original plane. The system \(D_b\) has signs \((-,+,+)\) and, when present, vertex sum \((-2b,b,b)\), as required. Therefore when \(m>0\) every maximizing closed system is a symmetry of \(D_b\). When \(b=3\), \(m=0\) and the opposite vertices instead give two more successes than \(D_b\), as asserted. Combined with §5 and the original matrix pullback, this proves the classification for all sufficiently large \(b\); conversely any allowed matrix preserves distinct residues and exact addition.

## 7. Counting one oriented hexagon

For completeness we derive the formula for \(N(D_b)\) using only small exact calculations. In the four variables of the two input digits, require that each input and their sum lie in the oriented hexagon. First close the facets. In the four coordinates \((u,v,u',v')\) the nine strip normals, up to sign, are
\[
 (\alpha\gamma,\alpha\delta,\beta\gamma,\beta\delta),
 \qquad
 (\alpha,\beta),(\gamma,\delta)\in\{(1,0),(0,1),(1,1)\}.
\]
Of the \(\binom94=126\) four-row determinants, 45 are zero and 81 have absolute value one. Thus every vertex at scale one is integral in these coordinates by Cramer's rule, and has denominator dividing three in the original integer coordinates. The same holds for every face.

It follows that the number of integer points in the dilate, with the specified facets removed, is a polynomial of degree at most four in \(b\) on each residue class modulo three, for positive \(b\). Here is a direct justification. Use inclusion-exclusion on the removed faces and triangulate closed polytopes using only their vertices (for example, order the vertices and cone from the first to the recursively triangulated facets not containing it, using the same order on faces). Inclusion-exclusion on simplices reduces to a closed simplex of dimension \(d\le4\), as intersections are common faces. For vertices \(p_0,\ldots,p_d\) use the cone generated by the linearly independent integer vectors \((3p_i,3)\). Its lattice points have unique representations as a lattice point in the half-open parallelepiped of these vectors, with coefficients in \([0,1)\), plus a nonnegative integer combination of the vectors, by taking integer parts. For a parallelepiped point of last coordinate \(r\), the count at height \(b\) vanishes unless \(b\equiv r\pmod3\); on that class it equals
\[
 \binom{(b-r)/3+d}{d}.
\]
This polynomial also gives zero for \(0<b<r\) on the same class since \(0\le r<3(d+1)\). The height section counts precisely the dilated simplex. This proves the polynomial assertion.

It remains to check five values in each class. Direct counts for \(b=1,\ldots,15\) are
\[
 1,\ 9,\ 47,\ 150,\ 363,\ 755,\ 1401,\ 2386,\ 3825,\ 5833,\
 8535,\ 12092,\ 16659,\ 22401,\ 29525 .
\]
These agree with the displayed formula, hence determine it in all positive bases. Both the determinant counts and this table are reproduced by [the exact checker](check.js), runnable with Node.js. It enumerates four-element row subsets using Laplace expansion and, for each small base, takes all input digits in \([-b,b]^2\) passing the six half-open tests and checks every ordered pair's sum. The box contains the entire hexagon by the inverse coordinate formulas. All operations are on integers well within exact arithmetic range. This completes the proof. \(\square\)

**Scope.** The finite table determines the count of one construction by the polynomial argument. It is not an optimization search over arbitrary digit systems. The eventual upper bound and classification rely on asymptotic rigidity and the uniform perturbation argument. No effective threshold or classification for the omitted small bases is asserted.

[DSS]: https://arxiv.org/pdf/1309.0434v1#page=13
[Rig]: https://github.com/blakestone-x/math/blob/84d68d13f830d0937eb456e90de13f65994f1949/Kneser-Pollard/asymptotic-rigidity-planar-discrete-carries-3460/theorem.md
[Asym]: https://github.com/blakestone-x/math/blob/3122aee93a7daa414bb3f7bd1fc1b6ff1b034999/Kneser-Pollard/sharp-arbitrary-planar-discrete-carries-3455/theorem.md
