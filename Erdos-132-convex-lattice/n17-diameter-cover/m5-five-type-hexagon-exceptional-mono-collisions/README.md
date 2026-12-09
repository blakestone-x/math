# No monochromatic stratum in the exceptional /6 five-type chart

**Scope.** Use the \(0121342013\) exceptional four-dimensional /6 chart and the five squared-distance strata \(F_1,\ldots,F_5\) of the [band and radius packet](../m5-five-type-hexagon-exceptional-four-dimensional-bands/README.md). There are five unit segments, their remaining 40 endpoint pairs have squares in \((0,1)\), and the endpoint palette contains at most seven nondiameter values. We retain **exactly five** monic pair-factor types. The four midpoint coordinates are \(U=x+\mathrm i y,\ V=z(X+\mathrm i Y)\), where \(z=e^{\pi\mathrm i/6}\), \(R=\max(|U|,|V|)\). No conclusion here concerns another /6 chart, /9, or the seven exterior vertices.

**Results.** Every stratum now needs at least two numerical values. At least three distinct pairs of strata intersect. The radius must satisfy
\[
 R>\rho:=\frac{\sqrt{C^2+1}-C}{2}
    =0.0915577790126\ldots,\qquad C=\sqrt2+\sqrt{3/2}.
\]
The region above this strict radius floor remains open.

## Exact exclusion of every monochromatic stratum

The signed formulas from the band packet give the following parametrizations for a nonperpendicular monochromatic stratum. Write \(r=\tan(\pi/12)=2-\sqrt3\) and \(h\) for the free real parameter. The two possibilities in each row include the origin.
\[
\begin{array}{c|c|c}
 & (x,y,X,Y)&(x,y,X,Y)\\ \hline
F_1&(h,0,0,-rh)&(0,rh,h,0)\\
F_2&(h,0,h,0)&(h,0,-h,0)\\
F_4&(0,h,0,h)&(0,h,0,-h)\\
F_5&(0,h,rh,0)&(-rh,0,0,h).
\end{array}
\]
Every such line already has fewer than five formal \(D_4\) cross-block classes. In a within-coset monochromatic case, the two internal blocks are equivalent: both radii and the magnitudes of both relative components match. In an acute monochromatic case the two acute blocks have equal midpoint-displacement norms and the same absolute projections in the acute short/long frames: one of the projection magnitudes is zero for both. Their opposite short pairs and opposite long pairs are therefore identical as unordered pairs. The dihedral action swaps entries independently within the two opposite pairs, so these are the same retained monic type. The checker directly constructs the full eight line-specialized block tables and verifies the type drop. Subsequent numerical equalities can only merge formal label classes and never increase their dihedral block count.

For a monochromatic \(F_3\), its independent signs give \(P=X+y=0,\ Q=Y-x=0\). Substitute \((x,y,X,Y)=(x,y,-y,x)\). The two acute squared midpoint displacements and the two within-coset quadratic terms then all equal \(3(x^2+y^2)\) in the cross-square formulas (the internal terms are \(3|U|^2\) and \(3|V|^2\)). Thus the sixteen formal values from \(F_1,F_2,F_4,F_5\) share the same quadratic term, with different affine remainders. Choosing eight of them forces some equality if the complete palette has at most seven values. Their nonconstant differences give twenty distinct affine lines; a nonzero constant difference cannot vanish. This covers the whole perpendicular-monochromatic chart, including the possible extra equality to the fixed perpendicular value \(1/2\), which is checked with the other values after restriction.

Four of these twenty lines already fail by their formal dihedral type count. On every other line, the original forty cross squares still comprise at least eight different formal quadratic polynomials. Selecting eight again forces a nonzero degree-one or degree-two equality. In the coefficient field \(K=\mathbb Q(\sqrt3)\) take each monic difference. Linear roots lie in \(K\). For a monic quadratic \(h^2+a h+b\), put \(D=a^2-4b\), using the physical \(K\) embedding; if \(D\geq0\), use both roots \((-a\pm\sqrt D)/2\), with a repeated root taken once. At any such root every candidate squared distance has the form \(A+B\sqrt D\), \(A,B\in K\). Exact sign comparisons use the signs of \(A\) and \(B\), and compare \(A^2\) to \(B^2D\) when the summands oppose. In \(K\) the same comparison of rational squares handles \(a+b\sqrt3\). These sign comparisons give exact equality classes for the forty labels and hence the true dihedral block-type count.

The sixteen nontrivial line charts give 261 nonconstant difference-polynomial occurrences and 298 real-root occurrences. Of these roots, 214 still have more than seven labels and 84 have fewer than five dihedral types. No root survives, even before the final sign guard against a zero or unit squared cross value. Thus no \(F_i\) is monochromatic.

## Two acute two-value strata cannot coexist

The short and long acute square lists consist of two signed pairs each, where the pair centers are \(s^2+D_i\) and \(c^2+D_i\), with \(s=\sin(\pi/12),c=\cos(\pi/12),\ D_i=L_i^2+T_i^2\). If exactly two short values occur and both signed short pairs split, the two unordered short pairs are equal. This implies \(D_0=D_1\) and \(|T_0|=|T_1|\), hence \(|L_0|=|L_1|\), so the long pairs also agree. The acute \(D_4\) blocks would merge, which is not allowed. The same argument with short and long exchanged applies when both signed long pairs split.

Suppose both \(k_1=k_5=2\), where \(k_i=|F_i|\). Hence at most one \(T_i\) and at most one \(L_i\) can be nonzero. If both \(T_i=0\), the two short central values must differ, so the two \(|L_i|\) differ. The acute-long pairs consist of \((c\pm|L_i|)^2\), each with \(0\leq |L_i|<s<c\): the inequality \(|p_i|<s\) follows by averaging the two physical long-offset upper bounds. Distinct such magnitudes supply at least three long values, contradiction. If both \(L_i=0\), the analogous argument uses \((s\pm|T_i|)^2\) with \(|T_i|<s\).

There remain exactly one nonzero \(T\) and one nonzero \(L\). If both belong to one acute block, the other block has zero displacement and contributes the two central baselines. To have only two values in each whole stratum, its baseline must be one of the other pair's two values. Thus \(D=2s|T|=2c|L|\). Since \(D=T^2+L^2>0\), this gives \(\sqrt D=2sc=1/2>s\), impossible. If the nonzero projections are in different blocks, write \(a>0\) for the purely long magnitude and \(b>0\) for the purely short magnitude. The shared-value requirements give \(|a^2-b^2|=2s b=2c a\), or \(a=rb\) and \(b=2s/(1-r^2)>s\). This is impossible as well. Hence \(\max(k_1,k_5)\geq3\).

## At least three different intersections are required

For each coset the same-sign orbit chord condition gives the individual bounds
\[
 |U|^2+|x|<1/12,\qquad |V|^2+|X|<1/12.
\]
Indeed the two values \(3|W\pm e/2|^2\) are below one, with \(W=U,e=1\) or \(W=V,e=z\). In particular \(R<1/(2\sqrt3)\). The perpendicular midpoint displacement satisfies
\[
 P^2+Q^2=|U|^2+|V|^2+2(Xy-Yx)
 <\frac16-\left(1-\frac1{\sqrt3}\right)(|x|+|X|)
 \leq\frac16 .
\]
When a stratum has exactly two values, use the mean of those two values. If one signed constituent pair splits, it supplies the entire two-set, so its pair center is the mean. If neither splits, the mean is the mean of the two centers. Thus a two-valued \(F_1\) has mean \(<2s^2<1/4\), while a two-valued \(F_2\) has mean in \([1/4,1/2)\), and a two-valued \(F_4\) has mean at least \(3/4\). A perpendicular two-set requires exactly one of \(P,Q\) nonzero, so its mean lies in \((1/2,2/3)\). Every \(F_5\) value is \(>\sqrt3/2\): for its long offset \(A\), physicality gives \(|p|^2+2|\langle p,A\rangle|<1-|A|^2\), hence each long square \(>2|A|^2-1=\cos(\pi/6)\). By these intervals the only two different strata that could have exactly the **same two-element set** are \(F_4,F_5\).

There cannot be only one intersecting pair by the prior band packet. If there are exactly two and they are adjacent edges in the intersection graph, the ends of the three-vertex path are disjoint, so that component has at least four values; the two isolated strata each need at least two more. If the two intersecting edges are disjoint, the two paired components and the singleton each need at least two values. With at most seven altogether, at least one paired component must have exactly two values and therefore be \(F_4,F_5\). By the preceding acute lemma, \(k_1\geq3\). It is then exactly three, the unique component of size three contains it, and all other components have size two. The remaining intersecting edge cannot be \(F_2,F_3\), since this would require another identical two-set. Consequently either \(F_2\subset F_1\) or \(F_3\subset F_1\), in either case with the subset of size two.

The latter is impossible: the upper member of a perpendicular two-set exceeds \(1/2\), and every \(F_1\) square is \(<4s^2<1/2\). In the former, all \(F_2\) squares are \(<4s^2\). Averaging each internal signed pair gives \(R^2<(4s^2-1/4)/3\). Every actual \(F_1\) length is at most \(s+2R\), now strictly less than \(s+2\sqrt{(4s^2-1/4)/3}<1/2\). But \(F_2\) has some square at least \(1/4\), so cannot be contained in \(F_1\). Thus at least three distinct stratum-pair intersections are required.

## Strict radius bound from the path of possible overlaps

For \(R<B=19/200\), only the adjacent intersection edges of the path \(F_1-F_2-F_3-F_4-F_5\) are possible. To check this, the \(F_1\) lengths are at most \(s+2R<1/2\), and \(F_3\) lengths lie between \(1/\sqrt2-2R\) and \(1/\sqrt2+2R\), above \(F_1\) and below \(F_5\). Here \(F_5\) lengths are \(>\sqrt{\sqrt3/2}\) by the physical acute bound just proved. The \(F_2\) lengths are at most \(1/2+\sqrt3R<1/\sqrt2\), below \(F_4\) lengths because every within-coset long square is \(>\cos(\pi/3)=1/2\), by the same physical offset bound. The other nonadjacent separations follow from these inequalities. They all hold by checking exact radicals at \(B\).

Then \(F_1,F_3,F_5\) are pairwise disjoint. Because all three have at least two values and \(k_1,k_5\) cannot both be two, they exhaust seven palette values, with \(k_3=2\). Hence \(P Q=0\) and \(b=\sqrt{P^2+Q^2}>0\). The perpendicular lower square is \(H=1/2+b^2-b\) and its upper square exceeds \(1/2\). Every \(F_2\) square is below \(1/2\) and cannot lie in \(F_5\). Its only possible classes are therefore in \(F_1\) or the single value \(H\). The two signed pairs making up \(F_2\) each have center \(1/4+3|W|^2\geq1/4\), but all \(F_1\) squares are below \(1/4\), so each pair must contain \(H\). Moreover
\[
 H\geq 1/2+4R^2-2R > 1/4+3R^2
\]
for \(R<B\), where the first inequality uses \(0<b\le2R<1/2\) and monotonicity of \(1/2+b^2-b\) on that interval. Thus \(H\) is the upper value of each signed \(F_2\) pair.

Set \(m=\min(|y|,|Y|)\). Then \(H\leq 1/4+3R^2+\sqrt3m\). If \(P=0\) then \(X=-y\), giving \(|y|^2+|Y|^2\le R^2\) from the \(V\) radius, and
\[
 b=|Y-x|\le |Y|+\sqrt{R^2-y^2}\le2\sqrt{R^2-m^2}.
\]
If \(Q=0\) then \(Y=x\); the same conclusions follow from the \(U\) radius and \(b=|X+y|\). In either case \(m\le R/\sqrt2\). With \(q=m/R\), monotonicity of the perpendicular smaller value now gives
\[
 \frac14\le
 R(2\sqrt{1-q^2}+\sqrt3 q)+R^2(4q^2-1),\qquad 0\le q\le1/\sqrt2 .
\]
The right side is at most \(\sqrt7 R+R^2\) by Cauchy–Schwarz and \(4q^2-1\le1\), so \(R\ge(\sqrt8-\sqrt7)/2>1/20\). At such \(R<B\), the right side is strictly increasing in \(q\): its second derivative divided by \(R\) is \(-2/(1-q^2)^{3/2}+8R<0\), and the first derivative at \(q=1/\sqrt2\), divided by \(R\), is \(\sqrt3-2+4\sqrt2R>0\). Therefore setting \(q=1/\sqrt2\) yields \(1/4\le C R+R^2\), or \(R\ge\rho\).

At equality in the radius bound, strict monotonicity requires \(q=1/\sqrt2\), so \(|y|=|Y|=R/\sqrt2\). The perpendicular axis relation gives one coset radius \(R\), and the common \(F_2\) upper value gives equal radii. Thus all of \(|x|,|y|,|X|,|Y|\) equal \(R/\sqrt2\). The two internal blocks now have identical respective opposite short and long pairs, so have the same retained \(D_4\) type, contradiction. Finally \(\rho<B\), so the strict floor also holds in the complementary region \(R\ge B\).

## Replay

Run the companion under SymPy 1.14. It reconstructs the forty block squares, checks the eight linear charts and all twenty perpendicular affine lines, and verifies the exact radical sign comparisons used for the analytic bounds. The receipt has no numerical approximation, arbitrary parameter cutoff, or unresolved candidate.
