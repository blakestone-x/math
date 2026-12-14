# One-turn normal form for equal-displacement diameter seams

Let \(S\) be a finite planar point set whose two largest distances are \(D>1\) and \(1\) and whose diameter graph is a forest. Use the definition of a selected seam from [2808][homothety]. Let \(X_1,\ldots,X_s\), \(s\ge2\), be consecutive distinct pivots along a path of original diameter edges, each with a selected seam of the same displacement \(q\). Let \(Y_i\) be their selected isolates. Write \(\ell\) for their common extreme-mate span and \(\lambda=(1-q^2)/D^2\). Define
\[
 C=\frac{\ell^2}{2D^2}-1,\qquad
 F_j(D,\ell)=D^2\frac{1-T_j(C)}{1-C},
\]
where \(T_j\) is the Chebyshev polynomial of the first kind.

**Theorem.** The two extreme mates at the ends other than the adjacent selected pivots extend this to an original diameter path \(X_0,\ldots,X_{s+1}\). Each directed step from its predecessor turns through the same signed angle, of magnitude \(\arccos C\). All squared lag-\(j\) distances in this extended path are \(F_j(D,\ell)\), and all squared lag-\(j\) distances in \(Y_1,\ldots,Y_s\) are \(\lambda^2 F_j(D,\ell)\). In particular:
* \(\ell^2\ge D(D-1)\), with equality exactly when a lag-three chord is unit;
* if \(s\ge3\), then \(\ell<2/3\);
* if \(s\ge3\) and \(D\le7/6\), then each lag-two isolate distance exceeds \(\sqrt{2}\,w\), where \(w=\sqrt{D^2-1/4}-\sqrt3/2\). At least the three lengths \(D,\ell,\lambda\ell\) are realized and are distinct; the last one is outside the short palette through \(w\). This last statement is not an assertion that any of those labels is rare.

**Proof.** By [2808][homothety], at every selected pivot the supporting mates are exactly its two extremes, with the same span \(\ell\), and every original nonleaf mate is extreme. At an interior selected pivot its two path neighbors are both nonleaves and hence are the two extremes. At either end the adjacent selected pivot is still a nonleaf. Its other extreme produces the asserted extension: any equality of new vertices with an old vertex away from the attachment point, or with each other, would give a cycle in the original forest. All edges remain original.

Write \(\theta=\arcsin(\ell/(2D))\), so \(0<\theta<\pi/6\). Each angle between incident rays along the extended path is \(2\theta\), so successive directed steps turn through either \(+(\pi-2\theta)\) or \(-(\pi-2\theta)\). For two consecutive turns, take their three consecutive edges. The first and third cross properly by [2808][homothety]. Their endpoints not on the middle edge must therefore lie on the same open side of the middle edge's line. For consecutive directed vectors \(u,v,z\), these side signs are the signs of \(\det(v,-u)=\det(u,v)\) and \(\det(v,z)\). Thus consecutive turns have the same sign. The cosine of their common turn is \(C\), and summing the geometric progression of vectors of modulus \(D\) gives \(F_j\). Homothety from [2808][homothety] gives the isolate formula.

For lag three the chord has length \(D|1+2C|=D-\ell^2/D\), since \(0<\ell\le1<D\). It is not a diameter, because the opposite edge would create a cycle; thus it is at most one. This yields the first assertion and its equality criterion. If \(s\ge3\), a lag-four chord exists and is not a diameter, again by the forest hypothesis. Its length is \(2\ell\cos(2\theta)=2\ell-\ell^3/D^2\) by summing the four vectors. The function \(2x-x^3/D^2\) is concave on \([2/3,1]\) and its values at \(2/3\) and \(1\) are both strictly greater than one, because \(D>1\). This rules out that whole interval for \(\ell\).

Finally, let \(\sigma=D-1\) and suppose \(D\le7/6\). The definition of \(w\) gives \(w^2+\sqrt3\,w=D^2-1\). At \(2\sigma/\sqrt3\), the left side is \(2\sigma+4\sigma^2/3>D^2-1\), so \(w<2\sigma/\sqrt3\) and \(w^2<1/27\). By the near-intersection formula of [2808][homothety], \(q\le w\), hence \(\lambda>(26/27)(36/49)=104/147>2/3\). Therefore
\[
  (\lambda\ell)^2>(4/9)\sigma\ \ge\ (8/3)\sigma^2>2w^2 .
\]
The strict first inequality uses \(\ell^2\ge D\sigma\) and \(D>1\). The corresponding isolate lag-two chord exists as \(s\ge3\) and is \(\lambda\ell\). The inequalities \(0<\lambda<1\) and \(\ell\le1<D\) give the distinctness. \(\square\)

## Use in the order-21 ledger

Where a chart has a consecutive run of selected pivots all at the actual minimum displacement, it must realize the whole list of \(F_j\) and \(\lambda^2 F_j\) demanded by that run. The polynomial recurrence \(T_0=1,T_1=C,T_{j+1}=2CT_j-T_{j-1}\) lets exact chart checks require these labels with no extra independent turn variables. This is one analytic constraint for all such runs, not a closure of the two-component or connected branches. It does not require the translations of different runs to match, or their intervening unselected pivots to have the same turn.

[homothety]: https://github.com/blakestone-x/math/blob/72d77ebe987f4651adff9ae795193c1413c66491/Erdos-132-convex-lattice/adjacent-equal-displacement-seam-homothety-2808/theorem.md
