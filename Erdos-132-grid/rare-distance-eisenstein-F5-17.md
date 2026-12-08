# Unramified residue-\(\mathbb F_5\) Eisenstein metrics at 17 points

**Theorem.** Let \(P\) have 17 planar points with normalized squared lengths in a real field \(F\) and positive Gram determinant square class \(3\). Suppose \(F\) embeds in a complete discretely valued field \(K\) of characteristic zero and residue field \(\mathbb F_5\), and \(\sqrt5\notin F\). Then at least two distances in \(P\) each occur on at most 17 unordered pairs.

In particular this settles the split-at-2-and-3 Eisenstein example \(\mathbb Q(\sqrt{69})\) at 17 points. More generally it applies to real quadratic \(\mathbb Q(\sqrt d)\), positive squarefree \(d\ne5\), when \(d\equiv0,1,4\bmod5\): then the quadratic field has a place above 5 of residue degree one, and \(\sqrt5\notin F\). Among the previously untreated real quadratic Eisenstein fields with simultaneous split local metric extensions at 2 and 3, it leaves the subfamilies \(d\equiv2,3\bmod5\) open. This is a local metric case of Erdős–Pach #132, not closure of the unrestricted problem.

We use the established [17-point core restriction](rare-distance-core-exclusions.md), the real rhombus–trio palette lemma in the [ramified Eisenstein proof](rare-distance-ramified-eisenstein-17.md), and the exact finite checker [verify_eisenstein_F5_coarsest_17.js](verify_eisenstein_F5_coarsest_17.js). No statistical or floating-point screening is used.

## 1. Norm residues and the root split

Normalize real points in \(F(\sqrt{-3})\), with real squared distance the norm. Since \(-3\equiv2\bmod5\) is nonsquare, \(L=K(\sqrt{-3})/K\) is unramified quadratic with residue \(\mathbb F_{25}\); a base uniformizer \(\pi\) remains a uniformizer, and \(v_K(Nz)=2v_L(z)\). Using a common local translation and scaling, put the coarsest occupied congruence level at depth zero. All points are local integers, and at least two children occur modulo \(\pi\). Call pairs crossing distinct children *root pairs*, and those within a child *deeper pairs*. A root pair's squared norm residue is the norm of its child-digit difference, one of the four nonzero elements of \(\mathbb F_5\). In coordinates \(x+y\sqrt{-3}\) this norm residue is \(x^2+3y^2\bmod5\). This local scaling preserves distinctions and equalities among colors; real distance comparisons remain in the chosen real metric. An affine change of all child digits over \(\mathbb F_{25}\) is harmless for a residue count, since it only permutes the four norms by a common nonzero factor.

Suppose \(P\) is a counterexample. Hopf–Pannwitz makes the diameter \(\Delta\) the only rare color, so all others occur at least 18 times. By \(g(7)=16\) and the total of 136 pairs there are exactly eight colors, and \(4\le m_\Delta\le10\) by the [17-point core restriction](rare-distance-core-exclusions.md). The same core restriction excludes a 12-point child on at most five colors, a 13-point child on at most six, and a 14-point child on at most seven. A square cannot occur in this metric: its equal perpendicular vectors would give \(i\in F(\sqrt{-3})\), equivalently \(\sqrt3\in F\), impossible because 3 is a nonsquare unit in a field of residue \(\mathbb F_5\). The hypothesis \(\sqrt5\notin F\) excludes a regular pentagon in these squared ratios. In particular every subset with at most two colors has size at most four, by [Erdős–Fishburn, Theorem 1](https://www.math.ucdavis.edu/~deloera/MISC/LA-BIBLIO/trunk/Erdos2.pdf).

## 2. At least one frequent color must occur deeper

If there are no frequent deeper colors, all deeper pairs have the diameter length. Each child is then an equidistant clique of size at most three. If a child is a triangle, no other diameter pair can occur: the diameter has one norm level; an edge outside the triangle would have disjoint endpoints, whereas a diameter edge must cross each disjoint diameter segment and cannot cross all three triangle sides. (See [Pach, p. 3](https://math.nyu.edu/~pach/publications/beginnings020713.pdf#page=3) for the diameter crossing fact.) Thus the digit weights are either all singletons, one triple and singletons, or \(k\) doubles and \(17-2k\) singletons with \(1\le k\le8\). Any repeated child puts the diameter deeper, so all root colors are frequent in those cases. In all cases the root must supply seven frequent colors, giving the necessary capacity condition
\[
 \sum_{\lambda=1}^4 \big\lfloor E_\lambda/18\big\rfloor\ \ge 7,
\]
where \(E_\lambda\) is the number of root pairs of residue \(\lambda\).

The unweighted or one-triple cases have capacity at most six by exact scan. For clarity, each residue norm graph on the 25 digits has degree six and 75 edges. If \(T\) is the complement of the occupied digit support, the unweighted support edge count in residue \(\lambda\) is \(75-6|T|+E_\lambda(T)\). With all singletons \(|T|=8\), so use \(27+E_\lambda(T)\). In the triple case affine-translate its digit to 0; \(|T|=10\). Its two extra vertices add \(2(6-t_\lambda)\) root pairs, where \(t_\lambda\) counts complementary neighbors of 0 of residue \(\lambda\). Thus this count is \(27+E_\lambda(T)-2t_\lambda\). The checker enumerates all 1,081,575 and 1,961,256 complement choices respectively, with maximum capacity six in both.

For doubles, let \(D\) be their digit set and \(S\) the singleton digit set. Enumerate these sets, using affine similarity to place one double at 0 or two at 0 and 1. For \(|D|\ge2\), use the least bit mask among all affine images normalizing an ordered distinct pair of \(D\) to \((0,1)\); every double set has such a representative, and singleton sets in its complement are still unrestricted. Weight each cross pair of digits by the product of the child sizes. Apply the capacity condition and require every nonzero \(E_\lambda\ge18\) (the diameter is deeper). If residue \(\lambda\) contains a pair of doubled digits, its actual cross colors number at least two: otherwise the two within-child diameter chords would have identical cross radii, hence be perpendicular with a common midpoint and equal length, giving a square. Thus also require \(E_\lambda\ge36\) for such residues.

The exact scan's counts after the capacity/nonzero test for \(k=1,\dots,8\) are \(0,0,0,5,332,441,167,47\); after the doubled-pair lower bound they are \(0,0,0,5,79,12,0,0\). Among all latter survivors every residue count is less than 54. In particular for every pair of doubled digits its cross pairs must use exactly two actual colors, not one and not three.

We now exclude these final survivors geometrically. In a two-color \(2\times2\) cross array of two disjoint diameter chords, a row-constant or column-constant \(2+2\) pattern would put one chord on the perpendicular bisector of the other. Since the chords have equal nonzero length, this implies a square metric, impossible. In a checkerboard \(2+2\) pattern, writing the midpoint difference \(M\) and half-chords \(u,v\), the two equalities of opposite cross edges give \(M\cdot(u-v)=M\cdot(u+v)=0\). The two diameter segments cross and therefore have linearly independent directions (distinct equal-length segments on one line cannot both be diameters), so \(M=0\). The two squared cross colors then sum to \(\Delta^2\). But both have the same nonzero norm residue at the root and \(\Delta^2\) is deeper; modulo \(\pi\) the sum would be twice a nonzero residue, impossible in characteristic 5. Thus the color pattern is \(3+1\).

In a \(3+1\) pattern, one endpoint of each chord is equidistant from both endpoints of the opposite chord: the relevant exact perpendicular-bisector equations have the form
\[
 (M\pm u)\cdot v=0,\qquad (-M\pm v)\cdot u=0 .
\]
The half-chords \(u,v\) of every doubled pair have the same local valuation \(j\ge1\), since their common actual length is \(\Delta/2\) and the local norm is unramified. Divide each equation by \(\pi^j\) in its inner product with the corresponding chord and reduce modulo \(\pi\). Then the nonzero leading vectors of both chords are perpendicular over \(\mathbb F_5\) to the difference of the two doubled digits, the residue of \(M\). The residue inner product is nondegenerate (the norm form is \(x^2+3y^2\)). It follows for *all* doubled digits that their leading chord vectors are parallel and their digit differences lie in a common perpendicular line. Hence \(D\) is collinear over \(\mathbb F_5\). The exact scan reports zero surviving collinear placements. In particular \(k=6\) cannot be collinear, and for \(k=4,5\) the placement line after normalization is the five digits \(0,1,2,3,4\). This concludes that at least one frequent color is deeper.

## 3. Census of remaining root splits

Let \(k\ge1\) be the number of frequent colors deeper, \(d=1\) if the diameter is deeper and \(d=0\) otherwise, and \(E\) the total deeper pair count. A root child of size \(a\) contributes \(\binom a2\) to \(E\). Since seven colors are frequent and \(m_\Delta\ge4\), the exact necessary windows are
\[
 18k\le E\le18k+6\quad(d=0),\qquad
 18k+4\le E\le18k+10\quad(d=1).
\]
The upper bounds follow by subtracting the minimum root pair count \(18(7-k)+4(1-d)\) from 136. The capped child sizes allowing \(0,1,\ldots,8\) deeper colors are respectively \(1,3,4,7,9,11,12,13,17\), by the two-distance result, the few-distance bounds of Erdős–Fishburn, and the rare-core restriction stated above. Enumerating the partitions of 17 into at least two parts with the windows and cap for \(k+d\) leaves just nine rows, all with \(d=1\):
\[
\begin{array}{c|l}
k & \text{child-size partitions}\\ \hline
3 &(9,8)\\
2 &(7,7,3),\ (7,7,2,1),\ (7,7,1,1,1),\ (7,6,4),\ (7,5,5),\ (6,6,5)\\
1 &(4,4,4,4,1),\ (4,4,4,3,2).
\end{array}
\]

A final small digit scan assigns 0,1 to the first two groups and tests all distinct placements of the rest. For each residue its actual color count lies between a lower bound and \(\lfloor E_\lambda/18\rfloor\). Any nonempty cross pair of digit groups contributes a lower bound of 1 for its residue; it raises this to 2 if one group has at least three points and the other at least two (two fixed centers and a single radius have at most two intersections); it raises it to 3 if the first group has at least nine and the other at least two (only two radii would give at most \(2\cdot2^2=8\) intersections). Take the maximum such lower bound within a residue, and require that the sum of actual color counts is \(7-k\). This eliminates the rows \((7,7,2,1)\) and \((7,7,1,1,1)\). For both \(k=1\) rows, it also shows each surviving norm class has fewer than 72 edges, so at most three actual colors. The checker gives the exact counts per row.

## 4. Both four-rich rows

For \(k=1\) the deeper colors are \(\Delta\) and a frequent \(r\). Some child must contribute more \(r\)-edges than its vertex count; since the maximum child size is four this gives five \(r\)-lengths on four vertices, and \(\Delta=\sqrt3r\). Every size-four child on the palette \(\{r,\Delta\}\) is an \(r\)-side rhombus or a diameter triangle with center (the elementary two-color four-point classification audited in the [dyadic inert note](rare-distance-dyadic-inert-17.md)). A diameter triangle cannot coexist with the diameter pair of a different rhombus child, by the diameter crossing fact; hence all the size-four children are rhombi.

Take one rhombus and three vertices of another. At the root their cross norm class has at most three colors; the [exact real rhombus–trio projection](rare-distance-ramified-eisenstein-17.md) forces cross squared palette \(\{r^2/3,4r^2/3,7r^2/3\}\). All multipliers are 5-adic units, so these squared norms have precisely the same valuation as \(r^2\), which is deeper. This is impossible for root pairs.

## 5. A seven-point child forces too few outside points

If a child has seven points, \(k=2\) and its at most three distances force either a regular heptagon or a centered regular hexagon, by Erdős–Fishburn. A regular heptagon's squared chord ratio gives \(t=2\cos(2\pi/7)\in K\). Its monic polynomial \(t^3+t^2-2t-1\) has no root modulo 5, impossible (a root of this monic polynomial in \(K\) would be integral). So the child is the centered regular hexagon. Normalize its radius to one and center to zero. This normalization can be made by a similarity in the real complex field \(F(\sqrt{-3})\), by division by an edge vector and translation; a unit side length then shows that root pairs have negative local norm valuation. Each point outside the child has local coordinate of negative valuation, since the center is in that child. There are ten such points and at most five actual root colors overall (\(7-k=5\)).

Any such point has two equal distances to the six circle vertices by pigeonhole. It therefore lies on a reflection axis of the hexagon. A vertex-axis orbit about the center can be written as rotations of the real point \(u>0\), with local \(v_K(u)<0\). Its five squared radii to the hexagon and center are
\[
 u^2,\quad 1+u^2-2u,\quad 1+u^2-u,\quad 1+u^2+u,\quad 1+u^2+2u.
\]
They are all distinct, and every difference between two has valuation \(v_K(u)<0\): the five linear coefficients are distinct modulo 5. Their maximum \((1+u)^2\) determines \(u\). An edge-midpoint-axis orbit can be written as rotations of a point of radial length \(\sqrt3 v\), where \(v>0\) belongs to \(F\) and has local valuation \(<0\) (the direction vector \(1+\omega\), \(\omega=(1+\sqrt{-3})/2\), has norm 3, a local unit). Its four squared radii are
\[
 C=3v^2,\qquad L=1+3v^2-3v,\qquad M=1+3v^2,\qquad H=1+3v^2+3v.
\]
Only \(C,M\) have difference of valuation zero, namely 1. All other differences have negative valuation \(v_K(v)\). Thus an edge-midpoint-axis orbit cannot share the five-color palette of a vertex-axis orbit (its valuation-zero difference never occurs there). Only one vertex-axis orbit can occur, since its palette has five values and its maximum determines the orbit. If two edge-midpoint-axis palettes are contained in the same five values, they share at least three. If the overlap contains the close pair \(\{C,M\}\) of either palette, it identifies the close pair of the other and fixes \(v^2\), hence \(v\). Otherwise the three shared values contain both \(L,H\) of each palette and their common maximum \(H\) fixes \(v\) by strict increase for \(v>0\). Again the orbits coincide. Thus at most one orbit of six outside points can occur, fewer than ten.

## 6. The last two rows

**Sizes \((6,6,5)\).** The deeper pair total is 40, and two colors there are frequent, so there are at most four diameter pairs deeper. Each size-six child must contain at least two diameter pairs: with zero or one, deleting one endpoint if necessary leaves five points with at most two distances, hence a regular pentagon, excluded by \(\sqrt5\notin F\). The size-five child must contain a diameter pair for the same reason. Thus there are at least five diameter pairs deeper, impossible.

**Sizes \((9,8)\).** The size-nine child \(A\) has at most four colors and is one of the classified [nine-point four-distance sets](https://www.math.ucdavis.edu/~deloera/MISC/LA-BIBLIO/trunk/Erdos2.pdf) (Erdős–Fishburn, Theorem 1, Fig. 1). The regular nonagon is excluded: \(t=2\cos(2\pi/9)\) would be in \(K\) by a squared chord ratio, but its integral polynomial \(t^3-3t+1\) has no root modulo 5. Their exceptional nonlattice configuration contains a square (explicitly described on p. 116), so is excluded. The two remaining types are triangular lattice sets represented in \(a+b\omega\) coordinates by
\[
\begin{aligned}
T_1={}&(0,0),(1,0),(0,1),(-1,1),(-1,0),(0,-1),(1,-1),(1,1),(-1,2),\\
T_2={}&(0,0),(1,0),(0,1),(-1,1),(1,-1),(1,1),(-1,0),(2,-1),(0,2).
\end{aligned}
\]
To identify the two types without using a diagram to read coordinates, these direct examples both have squared palette \(\{1,3,4,7\}\) and respective multiplicity vectors \((16,9,7,4)\), \((15,9,6,6)\), checked by the script, so they are the two nonsimilar remaining types from the classification.

Normalize \(A\) to its listed triangular-lattice coordinates. This similarity, allowing reflection, preserves \(F(\sqrt{-3})\), since it is determined by two matched distinct points and the allowed complex rotation, scale and translation. Its unit distances have local norm valuation zero, so the root level is strictly lower and each of the eight outside points is nonintegral locally. An outside point sees the nine anchors in at most four actual root colors; hence it is equidistant from at least three anchors. They must be noncollinear (three distinct collinear points cannot lie on a circle), so the outside point is their circumcenter. The linear equations for that circumcenter come from subtracting the squared radii. If the determinant of the two lattice difference vectors is a unit modulo 5, then the circumcenter is integral locally: the lattice basis norm Gram determinant is \(3/4\), a 5-adic unit, and the two right-hand sides are integral. Thus only triangles with nonzero lattice determinant divisible by 5 can give an outside point. The exact count in \(T_1\) is one and in \(T_2\) is three. Each gives at most one circumcenter, fewer than eight outsiders. This final contradiction closes the theorem.
