# Referee reconstruction: sharp common-pressure area spread

**Verdict: PASS.** I reviewed the exact theorem, its independent 1888 input, the strict threshold, disconnected claim, four-face attainment and sparse infinite sequence of connected attainments. This is internal mathematical review. I did not check historical priority, an enumeration of all equality cases, or stability of the examples; none is claimed.

Frozen SHA-256:

* theorem.md ae694a07cfac65d90cfe15448499022f584c01425b64a8aa0a19517f1b34e4d6
* verify.py bd20d5c09920c0a175d20088753ee6bb4a9794bd9e585fc55f3eb719b76acb73
* replay.txt a3ed2fc3a7ae029ff9008f857bb56912056fb59abccfeac741cb8a4e33313363
* Sorted SHA-line digest 9393a13cc76a342ca95f1c03814f69b6a103447bdb45d33f6626e011000a9963

The cold command **python3 -IB verify.py | cmp - replay.txt** succeeded. The separate standard-library **python3 -IB independent.py** uses literal oriented cell paths in the quadratic field, both signs of each straight seam, arc normals at both ends, a triple force ledger and chord-plus-cap signed areas. The $\pi\sqrt3/6$ coefficient is exact, not estimated by a decimal. It checks every vertex on the rhombus and on chains of 2 through 25 patches, 5,688 chain junctions. These checks supplement the all-length construction, not a computational extrapolation.

## 1. Strict exclusion

Using $\sqrt3$ times the normalized areas, let $z=\pi\sqrt3/6$, $\omega=z-1/4$. The [1888 local formulas](https://github.com/blakestone-x/math/blob/c9187dae67ee8b1abda4025e6380990226d58c10/Square-Partitions/equal-area-equal-pressure-classification-1888/local.md) allow repeated exterior contacts; no simplicity of the exterior word is being smuggled in. Both ends of a singleton run are exterior. A (1,1) therefore forces a second such face (the two other singleton possibilities are too small). A seam of a (2,1) has only one exterior end and at the other sees its remaining exposed neighbor. This makes the competing (3,1) area exactly $3z+1-\omega$, not merely at most that number. The (4,1) with one zero parameter is bounded by $z+7/4$, also valid for signed middle parameters. A (2,2) without (1,1) can only connect to (2,2) or (3,2); the latter difference is exactly $\omega$. The all-(2,2) word violates the turn count. Thus the use of the strict inequality is essential.

Suppose the two ordinary boundary degrees change from three to four. Subtracting the two Green formulas gives exactly $\omega+y(1+y-2x)$. For $x\le1/2$ strictness demands $y<0$, forcing some cell with scaled area at most $3/2$, whereas the corner has area at least $2z+1/2>3/2+\omega$. Thus $x>1/2$ and $0<y<2x-1$. The common third site is hidden. On the other side of the corner, (3,2) would expose this very site. If the other side is ordinary degree three, its next middle-side neighbor in the hidden hexagon is exposed. Otherwise the same estimates apply at the other ordinary degree four. Consequently one can select the larger $y$ with $0\le y'\le y$ and still compare a genuine degree-four face.

Center the hidden site at zero and write $t=x+1/2$. Its three successive supports toward the exposed neighbors have distance $t$. The neighboring two supports have distances $t-y,t-y'$. The remaining support $X=h$ must satisfy $h>-y$: on the upper-right side the ordered abscissas are $-y$ then $h$, and the signed length is $2(h+y)/\sqrt3$. In fact the reflected comparison gives $h>-y'$ too; the weaker bound suffices. Thus all supports contain the section $-t\le X\le-y,\ \sqrt3|Y|\le2t+X$, including the two right-slanted inequalities since $X\le-y\le-y'$. Its scaled area is $3t^2-4ty+y^2$. For an independent sign check put $u=1-x>0$, $v=2x-1-y>0$. Subtracting both the compared four-neighbor area and the proposed range $\omega$ leaves
$$
                  5/2-2z+v(3+2u+2v)>0 .
$$
This excludes the change regardless of the inaccessible sixth support or the position of the site relative to the cell.

If the exterior cycle is not all ordinary degree three, that degree still occurs by the turn budget. A maximal such string meets a (3,2) at its end and has the same exposed middle label throughout. The resulting degree-three area forces **every** area above $z+3/2$. Consequently every interior offset exceeds one and a (4,1) is impossible. All neighbors of all remaining exposed labels are exposed; connectedness then puts every vertex of the simple bounded dual on its outer walk. Such a graph cannot have minimum degree three. For a cut vertex take an end block; its only possible attachment to the rest is one vertex, while a polygon triangulation of a 2-connected end block has at least two ears, one not that attachment. An end consisting just of a bridge supplies a degree-one vertex. This excludes also exterior walks with repetitions. Four component means differ successively by $2z-3/4,\omega,(9z-2)/7$, each at least $\omega$. The residual flower comparison follows from its central area and six equal petals.

## 2. Attainment and embedding

At the four-cell diagram the inner vertices lie on the common vertical bisector and all inner slopes give the indicated triples. Circular caps lie beyond their junction lines on disjoint sides. The scaled areas from directed polygons are two copies each of $3z+1$ and $2z+5/4$.

For a right tip, the cut point at abscissa $2/\sqrt3$ lies strictly between the central vertex and the original outward junction. Connecting it to $(\sqrt3,\pm1)$ gives the slopes $\pm\sqrt3$. For the upper petal the radius angle at the old tip was $-30^\circ$ and the new one is $30^\circ$; the retained part is from $30^\circ$ to $90^\circ$. In particular it stays on the inward side of $X=\sqrt3$; all nonincident arcs are farther in, and the lower case is reflected. Convexity of the original petals places the new straight cuts inside them away from the endpoints. Opposite tips involve disjoint pairs. Consecutive tip centers at distance one have facing unit semicircles intersecting at both ends of the common chord. Removing the middle $120^\circ$ and keeping the two $30^\circ$ pieces on each side leaves the patches in opposite closed half-planes with only this shared chord. Every new exterior vertex balances. Nonadjacent patches are strictly separated by the intervening cut lines; this proves embeddedness for arbitrary finite lengths.

For $r\ge2$ patches the directed paths give $r$ centers of scaled area $8/3$, $2r-2$ joined tips of area $z+7/4$, $4r-4$ affected petals of area $z+47/36$, and $2r+4$ unaffected petals of area $2z+19/18$. They total $9r-2$ faces. Both petal kinds occur and determine the range exactly $\omega$; both intervening values are strictly inside. The sequence $r=k+2$ suffices for a liminf, not equality for each sufficiently large size.
