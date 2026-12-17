# Eventual exact optimization of planar carries with three digit systems

**Abstract.** With independently chosen planar input and output digit systems, the exact optimum for all sufficiently large bases exceeds the same-system optimum. We determine the count and classify all extremizers. Two affine families compete; they tie at multiples of three and differ by one ordered pair otherwise. The proof removes translation modes by centering two slots, uses randomized rounding of the boundary displacements, and turns the resulting fractional centers into strict pointwise choices.

## 1. Statement

For three complete sets \(X_a\subset\mathbb Z^2\) of representatives modulo \(b\mathbb Z^2\), \(b\ge2\), write
\[
 T(X_1,X_2,X_3)=\#\{(p_1,p_2,p_3)\in X_1\times X_2\times X_3:
 p_1+p_2+p_3=0\}.
\]
To count additions of two digits landing in a specified output system, take \(X_3\) to be the **negative** of that output system.

Use
\[
 z(x,y)=(2x-y,2y-x,-x-y),\qquad q(u)=\max_i |u_i|,
\]
and let \(d_i\) have 2 in position \(i\) and \(-1\) in the other positions. For centers \(c\) of coordinate sum zero with all coordinates nonintegral, write
\[
 D(c)=\{p\in\mathbb Z^2:q(z(p)-c)<b\}.
\]
In these coordinates the integer lattice is
\(\Gamma=\{u\in\mathbb Z^3:\sum_i u_i=0,\ u_1\equiv u_2\equiv u_3\pmod3\}\).
The closed hexagon \(H_b=\{u:\sum_i u_i=0,\ q(u)\le b\}\) tiles by \(b\Gamma\), as in [the one-system exact theorem, §2][One]. The nonintegral coordinates of \(c\) prevent boundary ties, so \(D(c)\) is a complete digit system.

**Theorem.** For all sufficiently large \(b\),
\[
 \max T(X_1,X_2,X_3)=
 \frac{7b^4+b^2+4\,1_{\{3\nmid b\}}}{12}. \tag{1}
\]
The maximizing triples are precisely
\[
 X_a=t_a+M D(c_a),\qquad
 M\in\mathbb Z^{2\times2},\quad \gcd(\det M,b)=1,\quad
 t_a\in\mathbb Z^2,\quad \sum_a t_a=0 ,
\]
where, up to permuting the slots, the centers are one of
\[
 \begin{array}{c|ccc|c}
 &c_1&c_2&c_3&\text{allowed bases in the eventual range}\\ \hline
 \mathrm{A}&-d_1/3&-d_2/3&-d_3/3&\text{all}\\
 \mathrm{B}&-d_1/3&-d_1/3&2d_1/3&3\mid b .
 \end{array}
\]
The probability is the count divided by \(b^4\). Compared with [the one-system count][One], the extra freedom yields a gain of \(b^2/9+O(b)\) ordered pairs. This is an **eventual** result with no effective threshold. In particular at \(b=3\) both constructions give 48, whereas a single system with the opposite vertex choice gives 49 by [One, §6][One], hence at least 49 is attainable also here.

We use [the mixed limit][Mix] and [mixed rigidity][Inv], and refer to the one-system exact theorem as One. We argue along an arbitrary sequence of maximizing triples with \(b\to\infty\), extracting subsequences as needed. This suffices: a sequence of failures of the classification or count could not have a subsequence satisfying both. A maximum exists since the attainable counts are integers between zero and \(b^4\).

## 2. A common lattice, then a thin shell

The mixed limit and rigidity give compatible translations and a common allowed \(M\) such that the three sets, after subtracting those translations, each differ in \(o(b^2)\) points from \(M D(-d_1/3)\). The translations leave the count unchanged. Eventually every point is in \(M\mathbb Z^2\). Otherwise change a point off this lattice to the same-residue point of \(M D(-d_1/3)\) in its slot. All lost triples have another point off the lattice and hence number \(o(b^2)\). The new point gives at least \(b^2/3-o(b^2)\) triples: use the interior common points in the other two slots and the even hexagon overlap lower bound of [One, §3][One]. The \(O(b)\) boundary ambiguity and \(o(b^2)\) missing points change each fixed representation count by \(o(b^2)\). This contradicts optimality.

Pull back by \(M\), preserving distinct residues since \(M\) is invertible modulo \(b\), and use \(z\) to identify the resulting sets \(Y_a\) with subsets of \(\Gamma\). We now work in these three coordinates. Define
\[
 L=\sum_a|Y_a\setminus H_b|,\quad
 S=\sum_{a}\sum_{p\in Y_a}(q(p)-b)_+,\quad
 K=\max_{a,p\in Y_a}(q(p)-b)_+ .
\]
At first \(L=o(b^2)\). Let \(B\) be the even weight on \(\Gamma\) equal to 1 in the interior, \(1/2\) on open sides, \(1/3\) at vertices, and zero outside \(H_b\); put \(\rho=B*B\), using counting measure. We have
\(\|1_{Y_a}-B\|_1\le 2L+O(b)\)
by replacing exterior points by closed partners in their own residues. The score of a point \(p\) in slot \(a\) for fixed other slots is exactly
\[
 W_a(p)=(1_{Y_r}*1_{Y_s})(-p)=\rho(p)+O(L+b),
 \qquad \{a,r,s\}=\{1,2,3\}.
\]
It is maximal within its residue for any chosen \(p\), by maximality of the systems.

We recall the overlap facts from [One, §3][One]. In normalized area giving \(\Gamma\) covolume one, write \(G(u)=|H_b\cap(u-H_b)|\). We have \(\rho=G+O(b)\) uniformly; \(G\ge b^2/3\) on \(H_b\), and \(G=0\) for \(q\ge2b\). For \(q(p)=b+k\), \(0<k\le b\), choose an axis \(i\) attaining this norm and its sign \(\varepsilon\). The partner \(p-\varepsilon b d_i\) lies in \(H_b\) and has \(G\)-value at least \(bk/3\) larger. Since \(L=o(b^2)\), comparing scores first excludes \(q\ge2b\) and then gives
\[
 K=O(1+L/b)=o(b). \tag{2}
\]
This uses only \(L=o(b^2)\) and optimality.

### Centering two slots

Let \(\mu_a=b^{-2}\sum_{p\in Y_a}p\) be the centroid of each slot. The preceding norm bound, the evenness of \(B\), and the edit estimate imply \(q(\mu_a)=O(1+L/b)=o(b)\). Translate \(Y_1,Y_2\) independently by lattice vectors of norm \(o(b)\) making \(\mu_1,\mu_2\) bounded, which is possible since the lattice has bounded covering radius. Translate \(Y_3\) by the negative sum of those vectors. This preserves the count and completeness. We still have \(L=o(b^2)\), since an \(o(b)\)-translation of the closed hexagon affects only \(o(b^2)\) lattice points by the side lengths. Recompute \(L,S,K,\mu_a,W_a\) after centering; (2) holds again.

## 3. A mixed expansion around the hexagon

As in [One, §§2 and 4][One], in each slot assign all exterior points the partners in §2 simultaneously, and write
\[
 P_1^+(t,h)=(b+h,-t,t-b-h),\qquad
 P_1^-(t,h)=(-b+h,b-t,t-h),
\]
rotating cyclically for axes 2 and 3. Write \(\Delta_i(t,h)=\delta_{P_i^+(t,h)}-\delta_{P_i^-(t,h)}\). Then each \(1_{Y_a}-B\) is the sum of:

* nonvertex boundary pairs \(e_{a,i,t}\Delta_i(t,0)\), \(e_{a,i,t}=\pm1/2\), \(t\in I_b=\{0<t<b:t\in\mathbb Z,\ t\equiv-b\pmod3\}\), from the closed system after the replacements;
* bounded corrections at at most six vertices, with total mass zero;
* one pair per original exterior point, restoring it in place of its partner. At depth \(k>0\) the pair has the form \(+\Delta_i(t,k)\) facing the positive side, or \(-\Delta_i(t,-k)\) facing the negative side, with \(-K\le t\le b+K\).

Let \(m=|I_b|=b/3+O(1)\), and let \(E_{a,i}\) be the total signed coefficient on axis \(i\) of slot \(a\), including both the boundary and exterior pairs. Write \(E_a=(E_{a,1},E_{a,2},E_{a,3})\). For real triples define
\[
 \Pi v=v-\tfrac13(\textstyle\sum_i v_i)(1,1,1),\qquad
 Q(v,w)=3\Pi v\cdot\Pi w,\qquad Q(v)=Q(v,v).
\]
Since every pair difference is \(bd_i\), the centroids satisfy
\[
 \mu_a=\frac3b\Pi E_a+O(1/b). \tag{3}
\]
Extend \(T\) by trilinearity to finitely supported weights, with the same zero-sum relation. We claim that
\[
 T(Y_1,Y_2,Y_3)-T(B,B,B)
 =-bS-\sum_{a<r} Q(E_a,E_r)
    +O\big((L+b)(K+1)^2\big). \tag{4}
\]

The linear terms against \(\rho\) vanish on the closed choices because of reflection and permutation symmetries, including equal weight at every vertex. For an exterior pair the linear term is \(-bk+O((K+1)^2)\), by the refined \(\rho=G+O(K+1)\) for \(|q-b|\le K\) in [One, (4)][One] and the identity
\[
 3G(p)=2b^2-\tfrac12\sum_i p_i^2+(b-q(p))_+^2+\sum_i(|p_i|-b)_+^2
 \quad(q(p)\le2b).
\]
Indeed the squared norms of the exterior point and partner differ by \(6bk\).

For the quadratic term between two slots, the kernel is \(B(p+q)\) since the third weight is even. Its value on two unweighted signed pairs \(\Delta_i(t,h),\Delta_j(u,l)\) is \(-2\) on the same axis and \(+1\) on different axes, except for an exceptional set. This uses **only the sums** in the endpoint tests of [One, §5][One]: on the same axis exactly the two opposite-sign sums are inside, and on different axes exactly one equal-sign sum is inside. For each fixed first pair the exception is confined to
\[
 \operatorname{dist}(u,\{0,b,t,b-t\})\le20(K+1).
\]
Outside this exception all four sums have \(|q-b|>K\). The estimate holds even for first parameters at or just beyond an endpoint, by the margin calculation there. Hence only \(O((K+1)^2)\) second pairs per fixed first pair are exceptional: there are \(O(K+1)\) integer parameter choices per layer and \(O(K+1)\) layers, with bounded multiplicity. Vertex terms add only boundedly many more choices per pair. The matrix with diagonal \(-2\) and off-diagonal \(+1\) gives precisely \(-Q(E_a,E_r)\).

For the cubic term, all three points lie in \(|q-b|\le K\). Thus for a fixed endpoint in one slot the second pair must be exceptional or the forced third point cannot lie in that shell, by the same margin estimate and reflection of the sum. Terms involving any vertex correction cost \(O(L+b)\) by fixing that point and one other position. There are \(O(L+b)\) pairs in total, proving (4).

### Bounded shell after centering

The reference triple of type A is closed and has \(T=T(B,B,B)+O(b^2)\) by the same expansion with \(K=L=0\). By (3), \(\Pi E_1,\Pi E_2=O(b)\) since these two centroids are bounded; trivially \(E_3=O(b+L)\). Thus the quadratic term in (4) is \(O(b(b+L))\). At each depth there are \(O(b)\) possible exterior points across the three slots by (2) and the side lengths. Filling the lowest depths first gives \(bS\gg L^2\). If \(L/b\) were unbounded, along a subsequence with \(L/b\to\infty\) we would have
\[
 b(b+L)=o(L^2),\qquad
 (L+b)(K+1)^2=O(L^3/b^2)=o(L^2)
\]
by (2) and \(L=o(b^2)\). This contradicts maximality against type A in (4). Consequently
\[
 L=O(b),\qquad K=O(1). \tag{5}
\]

## 4. Independent rounding forces fractional centers

Pass to a subsequence on which \(E_a/m\) has a limit \(e_a\) in every slot. For each slot \(a\), axis \(i\), positive depth \(k\) and sign, let \(x_{aik}^\pm\) denote the limiting number of exterior points of this category divided by \(m\), extracting simultaneously. These are finitely many categories by (5), and each \(x_{aik}^\pm\) is in \([0,1]\) since at fixed depth and facing the parameter is fixed modulo three and its interval has length \(b+O(1)\). Thus
\[
 e_{a,i}=e^0_{a,i}+\sum_k(x_{aik}^+-x_{aik}^-),
 \qquad |e^0_{a,i}|\le1/2,
 \qquad C_a=\sum_{i,k} k(x_{aik}^++x_{aik}^-),
\]
where \(e^0_{a,i}\) is the limiting boundary contribution. Dividing (4) by \(m^2\), using \(b/m\to3\), the normalized excess over the reference weight tends to
\[
 \mathcal E=
 \sum_{a=1}^3\big(\tfrac12Q(e_a)-3C_a\big)
 -\tfrac12 Q(e_1+e_2+e_3). \tag{6}
\]
For the type A competitor the three \(e_a\) have \(-1/2\) at position \(a\) and \(+1/2\) at both other positions, with \(C_a=0\), giving \(\mathcal E=3\). Thus the maximizing sequence has \(\mathcal E\ge3\).

For a fixed slot write \(e=e_a\). Independently round each coordinate \(e_i\) to its two adjacent members of \(\mathbb Z+1/2\), preserving its expectation. At a half-integer keep the coordinate unchanged. Let \(Z_i\) be the resulting random value, with variance \(v_i\). We have
\[
 \sum_k k(x_{aik}^++x_{aik}^-)\ \ge\
 \tfrac12(\mathbb E Z_i^2-1/4)
 =\tfrac12(e_i^2+v_i-1/4). \tag{7}
\]
For \(|e_i|\le1/2\) the right side is zero. Otherwise at least \(|e_i|-1/2\) total mass is required in the corresponding sign. Each depth has capacity one. Filling the lowest depths first gives cost \(j(j+1)/2\) when \(|e_i|=j+1/2\), with linear interpolation between these breakpoints. That is precisely the right side.

Since the sum of three half-integers has square at least \(1/4\),
\[
 \begin{aligned}
 \tfrac12 Q(e)-3 C_a
 &\le \tfrac98-\tfrac12(\textstyle\sum_i e_i)^2-\tfrac32\sum_i v_i\\
 &=\tfrac98-\tfrac12\mathbb E(\textstyle\sum_i Z_i)^2-\sum_i v_i
 \le1-\sum_i v_i .
 \end{aligned}
\]
Independence was used in the equality. We must have equality everywhere in (6) and these bounds. Thus every \(e_{a,i}\) is a half-integer, every row sum \(\sum_i e_{a,i}\) is \(\pm1/2\), and \(Q(\sum_a e_a)=0\). The three column sums are therefore a common half-integer \(\lambda\). Summing the three row sums shows \(3\lambda\) has modulus at most \(3/2\), whence \(\lambda=\pm1/2\) and all three row sums are exactly \(\lambda\).

Put
\[
 c_a=\Pi e_a=e_a-\tfrac{\lambda}3(1,1,1).
\]
Then \(\sum_a c_a=0\), each \(c_a\) has coordinate sum zero, and **all nine coordinates are congruent to the same \(1/3\) or \(-1/3\) modulo one**. We next show that these limiting centers determine every actual digit.

## 5. Strict comparisons determine even the corner choices

For fixed \(a\) consider the score \(W_a\) against the other slots \(r,s\). For any lattice pair \(p^\pm=P_i^\pm(t,h)\) with \(|h|=O(1)\), \(-O(1)\le t\le b+O(1)\), we have
\[
 W_a(p^+)-W_a(p^-)
 =-bh-\sum_{\ell\ne a}3(\Pi E_\ell)_i+O(1)
 =-b(h-c_{a,i})+o(b). \tag{8}
\]
Both estimates are uniform for fixed bounds on the parameters. Indeed \(q(p^\pm)=b+O(1)\) and \(\sum_j(p_j^+)^2-\sum_j(p_j^-)^2=6bh\). The overlap formula and refined error in §3 give \(\rho(p^+)-\rho(p^-)=-bh+O(1)\), regardless of whether both points are exterior. Each other slot contributes the mixed quadratic coefficient against the fixed pair, namely \(-2E_{\ell,i}+\sum_{j\ne i}E_{\ell,j}=-3(\Pi E_\ell)_i\), up to bounded error. The remaining two-perturbation term is bounded by the same shell test: with the fixed pair there are only boundedly many exceptional second points. Here use the margin estimate with a larger fixed shell constant if needed to cover the tested pair as well as (5). Finally \(3m/b\to1\) and \(\sum_\ell c_\ell=0\), proving (8).

Suppose a chosen point \(p\in Y_a\) is outside \(c_a+H_b\). Write \(q(p-c_a)=b+\alpha\) with \(\alpha>0\), bounded by (5) and boundedness of \(c_a\). Choose a maximizing coordinate \(i\) with sign \(\varepsilon\). Its partner \(p-\varepsilon b d_i\) is in \(c_a+H_b\) by the geometry in §2 applied to \(p-c_a\); both points are in \(\Gamma\). If \(\varepsilon=+1\) then \(p=p^+\) with \(h=c_{a,i}+\alpha\), whereas if \(\varepsilon=-1\) then \(p=p^-\) with \(h=c_{a,i}-\alpha\). In both cases \(h\) is integral and \(\alpha\ge1/3\). The other coordinates put \(t\) in the range of (8): after subtracting the center, the two other coordinates have sign opposite to the maximizing coordinate or are zero, and have modulus at most \(b+\alpha\). Thus (8) gives a strict gain on changing to the partner, a contradiction.

Since all tested boundary coordinates are nonintegral after subtracting \(c_a\), every digit is in the open translated hexagon. The tiling property therefore gives \(Y_a=z(D(c_a))\) exactly for all sufficiently large indices on this subsequence.

## 6. The two center classes

Use common negation if necessary so all center coordinates are \(1/3\) modulo one. Such centers of coordinate sum zero have three classes modulo \(\Gamma\), represented by \(-d_i/3\), \(i=1,2,3\). Indeed the differences between centers are integral triples of sum zero; modulo \(\Gamma\) this integer lattice has order three, by the map \(u\mapsto u_1-u_2\bmod3\). The three representatives are distinct modulo \(\Gamma\).

Let \(n_i\) count how many centers are in class \(i\). The sum of the chosen representatives is \((1-n_1,1-n_2,1-n_3)\), which lies in \(\Gamma\) since the centers sum to zero. Thus the \(n_i\) are congruent modulo three, and sum to three. Either they are all one or they are \(3,0,0\) in some order. Permute coordinates and slots as necessary. In the first case choose the representative centers of type A. In the second case use those of type B, since \(2d_1/3\) differs from \(-d_1/3\) by \(d_1\in\Gamma\). Both lists have total zero, so the changes are compatible lattice translations. Coordinate permutations and common negation on \(\Gamma\) correspond to unimodular matrices in the original plane. Undoing the earlier common matrix and compatible translations leaves exactly the forms in the statement, subject to comparing the counts.

## 7. Exact count for each type

For each listed type subtract the three centers in real coordinates. The inputs now lie in fixed translated integer lattices, with the requirement that the two inputs and their negative sum be in the **open** centered hexagon. The third lattice congruence is automatic since the centers sum to zero. The four-dimensional polytope before removing facets is precisely the one of [One, §7][One], by central symmetry. Its vertices have denominator dividing three in the original four coordinates, as is proved there by the nine strip normals and their four-row minors.

For each fixed type the count is again a polynomial in \(b\) of degree at most four on each class modulo three, for positive integers \(b\). To check the effect of the translated lattice, use the cone argument of [One, §7][One] after inclusion-exclusion on the removed faces and triangulation. For a simplex of dimension \(d\) with vertices \(p_i\), the generators \((3p_i,3)\) are integer vectors. Their integer multiples preserve the fixed coset \((\mathbb Z^4+\beta)\times\mathbb Z\) being counted, where \(\beta\) is the negative of the two input centers expressed in the original coordinates. Thus subtracting integer parts of the cone coefficients gives the same unique decomposition into a point of this coset in the half-open fundamental parallelepiped plus nonnegative integer combinations of the generators. A point at height \(r\) in the parallelepiped contributes \(\binom{(b-r)/3+d}{d}\) on \(b\equiv r\pmod3\) and zero otherwise. Here \(0\le r<3(d+1)\), so even for \(0<b<r\) in that class the polynomial vanishes, as required. This proves the assertion for the open polytope too.

For \(b=1,\ldots,15\) the counts of the two constructions are
\[
 \begin{array}{c|rrrrr}
 b&1&2&3&4&5\\ \hline
 \mathrm A&1&10&48&151&367\\
 \mathrm B&0&9&48&150&366\\ \hline
 b&6&7&8&9&10\\ \hline
 \mathrm A&759&1405&2395&3834&5842\\
 \mathrm B&759&1404&2394&3834&5841\\ \hline
 b&11&12&13&14&15\\ \hline
 \mathrm A&8551&12108&16675&22426&29550\\
 \mathrm B&8550&12108&16674&22425&29550
 \end{array}
\]
The [exact checker](check.js) reproduces this table with Node.js. It tests the strict side inequalities after multiplication by three, enumerating all digit points in \([-b-2,b+2]^2\), which contains these translated hexagons by the inverse coordinate formulas of [One, §2][One]. It checks every ordered pair against the negated sum condition, using only integers in the exact range.

These five values per class show that the type A count is (1) in every positive base, and the type B count is less by exactly \(1_{\{3\nmid b\}}\). Thus type A always wins or ties among the two types. Compatible translations and a common allowed matrix preserve the count and produce valid digit systems. Together with the preceding classification this proves the theorem. \(\square\)

**Scope.** The table interpolates the counts for two fixed constructions, not the unrestricted maximum for the small bases. The unrestricted eventual assertion uses the preceding analytic argument and the asymptotic inverse theorem. No external verification or priority claim is made.

[Mix]: https://github.com/blakestone-x/math/blob/2dc5a124d62ad3827f84b1f1e6f388a7be59d4ab/Kneser-Pollard/sharp-mixed-planar-carries-3462/theorem.md
[Inv]: https://github.com/blakestone-x/math/blob/cf3dbc0c220d3c197ba8a72ebb2e2e9a688bf703/Kneser-Pollard/mixed-planar-digit-rigidity-3463/theorem.md
[One]: https://github.com/blakestone-x/math/blob/3aa0141ce231c0f634abd9e2f66e3fb45ba7cd91/Kneser-Pollard/exact-eventual-planar-discrete-carries-3461/theorem.md
