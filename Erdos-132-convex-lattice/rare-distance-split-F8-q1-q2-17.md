# One or two actual root colors are impossible in split dyadic residue-F8

**Reduction.** A hypothetical 17-point Erdős–Pach #132 counterexample with split metric at a dyadic place of residue \(\mathbb F_8\) has neither one nor two actual root colors, whether or not the diameter is root. Nothing here eliminates the [separate three-root frontier](rare-distance-split-F8-q3-weighted-frontier-17.md), or assumes that the base completion is unramified over \(\mathbb Q_2\).

Use the [pinned split setup](https://github.com/blakestone-x/math/blob/2b92b8db91779ada722ac49530e4080cd150fa98/Erdos-132-grid/rare-distance-split-root-two-colors-17.md) and the [pinned core bounds](https://github.com/blakestone-x/math/blob/2b92b8db91779ada722ac49530e4080cd150fa98/Erdos-132-grid/rare-distance-core-exclusions.md): there are eight colors, seven frequent of multiplicity at least 18, and the rare diameter \(\Delta\) of multiplicity 4 to 10. There is no 14-point seven-color core or 13-point six-color core. Independently normalize the split coordinates to integral values with nonconstant first digits, so root pairs differ in both digits. The root is nonempty (two nonconstant projections force a pair differing in both). Fix a minimum-root-degree pivot of degree \(t\); let \(C\) denote the size of its own digit site, and \(A,B\) the populations of its exclusive shoulders. Then \(A+B+C+t=17\), and the root includes disjoint \(K_{A,B}\) and \(K_{C,t}\). With axis cap \(M\) we have \(A,B\ge17-M-t\), and the total root count \(R\) gives \(t\le\lfloor2R/17\rfloor\).

## 1. The single-root palette

Every original axis uses at most seven deeper colors and therefore has population at most 13 by the no-14-point-core theorem. If the diameter is root, \(R\le10\) and \(t\le1\). If a frequent color is root, the other six frequent colors and the diameter give \(R\le24\) and \(t\le2\). In either case, for \(t\le1\) each shoulder has at least three points and the monochromatic \(K_{A,B}\) contains a forbidden \(K_{2,3}\) (two equal-radius circles intersect in at most two points). At \(t=2\) we have \(A,B\ge2\), so
\[
           R\ge AB+2C = (A-2)(B-2)+26>24.
\]
This excludes a single actual root color.

## 2. Elementary two-color bipartite geometry, including squares

We record separately the two facts needed from the [pinned four-anchor analysis](https://github.com/blakestone-x/math/blob/2b92b8db91779ada722ac49530e4080cd150fa98/Erdos-132-grid/rare-distance-split-root-two-colors-17.md#2-the-needed-complete-bipartite-bounds), adding the square exception explicitly.

**Ordinary \(K_{4,5}\) classification.** For two specified cross squared colors, four collinear anchors admit at most two opposite centers; nonconcyclic noncollinear anchors admit at most four by the pinned affine subset-sum argument. Four concyclic anchors admit at most four noncentral centers (at most two fixed-point-free reflection axes, each with at most two centers) and at most one circumcenter. To get even three noncentral centers requires two such axes, the four anchors then forming a rectangle; the common squared palette fixes the absolute offset on either midaxis, and equality of the squared color difference on both axes forces the rectangle to be a square. Thus \(K_{4,6}\) is impossible, and \(K_{4,5}\) forces four square anchors, two opposite centers on each midaxis, and the circumcenter as fifth center. This also excludes \(K_{5,5}\): among any five distinct anchors one can choose a nonsquare four-subset (if the first four form a square, replace one by the fifth; the same three vertices uniquely determine the fourth square vertex).

**With diameter among the two cross colors, \(K_{4,4}\) is always impossible.** The pinned proof excludes the nonconcyclic and collinear cases, and excludes the concyclic nonsquare case by its at most one reflection axis and at most three centers. In the remaining square case, write the square anchors as \((\pm a,\pm a)\), with \(a>0\), and denote the common absolute offset of a noncentral center on a midaxis by \(h>0\). This offset is common because the sum of the two squared cross radii is \(2(h^2+2a^2)\). At least three of the four opposite centers are noncentral, so two lie opposite on one axis and have gap \(2h\). The larger cross squared color is
\[
              \Delta^2=h^2+2a^2+2ah.
\]
It is at least the square diagonal squared \(8a^2\) and at least the squared opposite-center gap \(4h^2\). These force, respectively,
\[
          h/a\ \ge\sqrt7-1,\qquad h/a\ \le(1+\sqrt7)/3.
\]
The first bound exceeds the second, a contradiction. We also use the pinned elementary \(K_{2,8}\) bound for two colors including \(\Delta\): the two radius-\(\Delta\) circles about distinct centers cannot have both intersections in a set of diameter \(\Delta\), and each of the other three ordered radius choices has at most two intersections.

## 3. Two root colors with the diameter at root

Axis cap twelve follows from the no-13-point-six-color core. Here \(22\le R\le28\), so \(t\le3\) and \(A,B\ge5-t\). If \(t=0\) or 1, both shoulders have at least four points, contradicting the preceding diameter \(K_{4,4}\) bound. At \(t=2\), \(A,B\ge3\) and
\[
          AB+2C=(A-2)(B-2)+26\le28,
\]
so \((A,B)=(3,3)\) or \((3,4)\) up to order, and \(C\ge8\). The \(K_{C,2}\) is impossible with these two colors. At \(t=3\), both \(A,B\ge2\), and \(AB+3C=(A-3)(B-3)+33\le28\). Up to order this forces \(A=2,\ B\ge8\), giving the forbidden \(K_{2,8}\) between shoulders. This excludes this diameter placement without any computer scan.

## 4. Two frequent root colors with the diameter deeper

Here \(36\le R\le42\), so \(0\le t\le4\), and with the same axis cap twelve both shoulders are positive. Normalize a pivot and one site on each shoulder to \((0,0),(0,1),(1,0)\). The active residues are contained in \(\{1,\rho\}\) for \(\rho\ne0,1\) (enlarge to such a set for reasoning if only one is active).

If any outside site \((x,y)\) is occupied, it has \(x,y\ne0\) and \(xy,(x+1)y,x(y+1)\in\{0,1,\rho\}\). If \(x,y\ne1\), all three products are nonzero, and each of the latter two differs from \(xy\). Hence \(x=y=1+\rho\), and \(xy=(1+\rho)^2\) would have to be either 1 or \(\rho\). The first is impossible because \(\rho\ne0\), and the second would give a root of \(X^2+X+1\) in \(\mathbb F_8\), impossible. If exactly one of \(x,y\) equals 1, one product is the other digit \(\rho\) and another is \(1+\rho\), again impossible. Thus the only possible outside site is \((1,1)\). If it is occupied, a second digit on either shoulder would have to be \(\rho\) (by its product to the opposite normalized shoulder), but its product to \((1,1)\) would be \(1+\rho\), forbidden. In particular, when \(t>0\) we have just a four-corner board, and \(R=AB+tC\). When \(t=0\), all root pairs are between shoulders, so the same count still holds even if a shoulder has more than one site.

Assume \(A\le B\).
- \(t=0\): \(A,B\ge5\), contrary to the ordinary \(K_{5,5}\) bound.
- \(t=1\): \(A,B\ge4\); if \(A\ge5\) use \(K_{5,5}\). For \(A=4\), \(R=3B+12\ge36\) requires \(B\ge8\), contrary to \(K_{4,6}\).
- \(t=2\): \(A,B\ge3\). With \(A=3\), \(R=B+24\) requires \(B\ge12\), while \(B+C\le12\) and \(C\ge1\). With \(A=4\), \(R=2B+22\ge36\) requires \(B\ge7\), again impossible. With \(A\ge5\) use \(K_{5,5}\).
- \(t=3\): for \(A=2,3\) the formulas \(R=36-B\) or \(R=33\) contradict \(R\ge36\). For \(A=4\), \(R=B+30\ge36\) requires \(B\ge6\), impossible, and \(A\ge5\) is again excluded.
- \(t=4\): all four corner weights are at least four, because each vertex's root degree is the weight at the opposite site. Since they sum to 17, they are a permutation of \((5,4,4,4)\).

Thus only a rectangle with root components \(K_{4,5}\) and \(K_{4,4}\) remains. The former is exactly the ordinary two-color square exception from Section 2. In the original coordinates of that exception, the four anchors are \((\pm a,\pm a)\), and the five opposite points are the circumcenter and the four midaxis centers at signed offsets \(\pm h\). The circumcenter squared radius \(2a^2\) must equal one of \(h^2+2a^2\pm2ah\). Since \(h>0\), this implies \(h=2a\). Rotate by \(45^\circ\) and scale lengths by \(1/(\sqrt2 a)\): the nine points become precisely the standard grid \(\{-1,0,1\}^2\), with the four original anchors at the unit coordinate vectors. Its two actual root squares are \(1,5\); the old squares within the two sides are exactly \(2,4,8\).

## 5. Exact square-grid outsider bound

The eight points in the other root component are deeper to every point in the nine-point grid, since any pair across the two root components shares an original digit axis. Thus each would have squared distances to the nine grid points in the common old palette of size six, containing \(2,4,8\) and omitting \(1,5\).

The [standalone exact checker](verify_split_F8_q2_square_grid_outsiders_17.js) determines all points outside the grid that can satisfy even this single-outsider constraint. For each pair of grid anchors compute their perpendicular bisector, consolidating equal lines. A point off all the lines sees nine distinct squares and is impossible. A point on two or more distinct lines is tested as one of their pair intersections (which are rational). On exactly one line, its equal-distance classes are precisely the equivalences induced by pairs whose bisector is that same line. There are 20 distinct bisectors: eight give six classes, and the other twelve give eight. Only the first eight can survive alone. A point seeing six classes with at most six old squares in union with \(\{2,4,8\}\) must see all of \(2,4,8\); thus it suffices to test its intersections of that line with circles of any of those three squared radii about the grid anchors. For line \(a x+b y=c\), center \((u,v)\), \(N=a^2+b^2\), and \(z=c-au-bv\), the candidates are exactly
\[
          (u,v)+\frac{z(a,b)}{N}
           \ \pm\ \frac{\sqrt{\ell N-z^2}}{N}(-b,a)
\]
for prescribed squared radius \(\ell\), if the discriminant is nonnegative. Each squared-distance identity for a candidate is tested over its exact rational or quadratic surd representation, including excluding the grid itself and the forbidden squares 1 and 5.

The checker hard-asserts 578 candidate evaluations (including duplicates) and 60 passing evaluations. They describe only the four distinct points \((\pm1/2,\pm1/2)\). There cannot be eight distinct outsiders. This excludes the last ordinary two-color board without asserting anything about the surviving three-root profiles.

Replay with Node.js 18 or later, no packages or inputs:

    node verify_split_F8_q2_square_grid_outsiders_17.js
