# Small-distance cores of a 17-point Erdős–Pach counterexample

**Theorem.** Let \(X\) be a 17-point planar counterexample to the first question of Erdős #132, in the sense that only one positive distance occurs on at most 17 unordered pairs. Then \(X\) has exactly eight distances. It contains no 14-point subset with at most seven distances, no 13-point subset with at most six distances, and no 12-point subset with at most five distances. In particular, the union of the graphs of any one, two or three distinct distances has vertex-cover number at least 4, 5 or 6, respectively.

The theorem uses the updated exact few-distance classification of [Amit and Claude, *The Largest Planar Seven-Distance Sets*, v3 (6 December 2026)](https://hexagonmath.org/pdf/2610.00534v3) and the [four equally spaced anchors theorem](https://github.com/blakestone-x/math/blob/a51be32f81f76705ea09768b00d0631257b7f600/Erdos-132-grid/four-equally-spaced-eight-distance.md). The external source is a computer-assisted preprint with exact certificates and replay code; the new replay below independently checks the implications for its classified core shapes, not the preprint's entire classification. No assertion about unrestricted #132 follows.

## Count and classification inputs

For \(d>0\), write \(G_d(X)\) for the graph on \(X\) joining pairs a distance \(d\) apart, and write \(\mu_X(d)=|E(G_d(X))|\). A vertex cover is a subset meeting each edge of a graph. The planar diameter theorem of Hopf–Pannwitz (as quoted in [Clemen, Dumitrescu and Liu, Section 1.1](https://arxiv.org/html/2505.04283v5)) makes the diameter the unique rare distance if \(X\) is a counterexample. Every other distance occurs at least 18 times, so \(\binom{17}{2}=136<8\cdot18\) allows at most eight distance values. Theorem 1 of Amit–Claude gives \(g(7)=16\), so there are exactly eight and the diameter has multiplicity at most \(136-7\cdot18=10\).

We use the following precise inputs from their v3 preprint:

| Subset size and maximum distances | Exact possible cores up to similarity | Location in the preprint |
|---|---|---|
| 14, at most 7 | \(R_{14}\); \(R_{15}\) minus a vertex; \(R_{13}\) plus its center; 81 triangular-lattice classes, each contained in \(E_1,E_2\) or \(F\) | Theorem 22 and the extension paragraph immediately after its proof (Section 9); coordinates of \(E_1,E_2\) in the introduction, \(F\) in Section 8 |
| 13, at most 6 | \(R_{13}\); \(R_{12}\) plus its center; triangular-lattice \(H\) | Theorem 28 |
| 12, at most 5 | A unique triangular-lattice set | Theorem 28 |

Here \(R_m\) denotes the vertex set of a regular \(m\)-gon. The statements include “at most,” not just the exact-distance cases. The same source gives \(g(4)=9\); consequently the 12-point set in the last row has five distances.

## Triangular cores have a four-term progression

In coordinates \(a+b\omega\), \(\omega=e^{i\pi/3}\), the preprint's set \(H\) consists of the lattice points with \(a^2+ab+b^2\in\{0,1,3\}\). It already contains the horizontal progression \((a,1)\) for \(a=-2,-1,0,1\). Both \(E_1\) and \(E_2\) contain three disjoint progressions:
\[
 (a,1)\ (a=-2,\ldots,1),\qquad
 (a,-1)\ (a=-1,\ldots,2),\qquad
 (a,0)\ (a=-2,\ldots,1).
\]
Their 14-point subsets omit only two points, so one such progression survives. The preprint's \(F\) contains two disjoint progressions \((a,0)\) and \((a,1)\) with \(a=-1,\ldots,2\); its 14-point subsets omit only one point.

For the unique 12-point five-distance core, take the explicit rows
\[
 (a,0):a=0,1,2;\quad
 (a,1):a=-1,0,1,2;\quad
 (a,2):a=-1,0,1;\quad
 (a,3):a=-1,0.
\]
Their squared distances, checked by \(a^2+ab+b^2\) on differences, are \(1,3,4,7,9\), so the uniqueness theorem identifies this set as the classified one. Its row \(b=1\) is a four-term progression. The earlier four-AP theorem excludes all of these triangular cores from \(X\).

## Extending the three circular 14-point cores

In a 14-point core of this kind, seven distances are already present. Any added point \(q\) may use at most one new distance to the entire core, with no assumption that the new distance is the diameter. In fact:

- \(R_{14}\) permits at most its center as an added point.
- \(R_{15}\) minus a vertex permits at most the missing vertex and the center.
- \(R_{13}\) plus its center permits no added point.

To check this, normalize the circle radius to one. Deal with the center separately, and assume \(q\) is noncentral. There are at least 13 circle vertices and at most eight distance values to them, so two vertices have the same distance to \(q\). Their perpendicular bisector is a reflection axis of the full regular polygon, and \(q\) lies on it. At most two vertices can be at the one new distance from \(q\): the circle about noncentral \(q\) and the original circle intersect in at most two points. Hence at least 11 circle vertices are at old distances. In terms of the radial levels, there are seven or eight distinct levels; hence at least six distinct levels are old. Two matching levels already determine the signed radial coordinate, so the test is finite, with no unexamined position of \(q\).

For odd \(m\), orient the reflection axis toward its unique polygon vertex and write \(r\ne0\) for the signed coordinate of \(q\). The possible squared distances to the circle vertices are \(1+r^2-r c_j\), \(c_j=2\cos(2\pi j/m)\), \(j=0,\ldots,(m-1)/2\). For \(R_{15}\) minus a vertex, omit \(j=0\) exactly when the removed vertex is the axis vertex. Removal of any other vertex does not remove an entire pair level. For \(R_{14}\) the vertex axes give \(\cos(2\pi j/14)\), \(0\le j\le7\), and the edge axes give \(\cos((2j+1)\pi/14)\), \(0\le j\le6\). These are the only two types of reflection axes. For fixed sign of \(r\), level order is fixed. The verifier matches increasing levels to increasing old squared colors, allowing any one level to be absent from the old palette.

If two levels \(j,k\) match squared colors \(u,v\), set \(A=u-v\), \(B=c_k-c_j\). Then \(r=A/B\) with \(B\ne0\); a proposed match of level \(\ell\) to \(w\) is checked by
\[
 (1-w)B^2+A^2-AB c_\ell=0.
\]
All computations are exact in the real cyclotomic field generated by \(s=z+z^{-1}\), with \(z\) a primitive root of order \(13,28,15\) for the three cases. The cosine recurrence is \(c_0=2,c_1=s,c_{j+1}=s c_j-c_{j-1}\). Dividing the cyclotomic equation by its middle monomial gives the monic relations \(1+\sum_{j=1}^6 c_j=0\), \(c_6-c_4+c_2-1=0\), \(c_4-c_3+c_1-1=0\), respectively, in this recurrence's variable. These have the correct field degree \(\varphi(\operatorname{ord} z)/2\): \(z\) is nonreal and quadratic over the real field generated by \(s\). For the \(R_{13}\)-plus-center palette, insert the squared radius 1 between the second and third chord squares since \(4\pi/13<\pi/3<6\pi/13\).

| Core | Monotone assignments tested | Metric identities | Result for a noncentral added point |
|---|---:|---:|---|
| \(R_{13}\) plus center | 100 | 1 | existing vertex |
| \(R_{14}\) | 116 | 2 | existing vertices |
| \(R_{15}\) minus a vertex | 116 | 9 | existing axis vertex or the omitted vertex |

The identities in the last row have \(r=1\), and \(r=1\) is genuinely new only when the axis vertex was omitted. With at most two extras in any case, none of the three circular cores extends to 17 points with at most eight distances. This proves the exclusion of 14-point cores, even when the missing color is not the diameter.

## Thirteen-point cores and covers

The \(H\) case already has an AP4. Suppose the core is \(R_{13}\). Since \(X\) uses eight distances and the core uses six, at least one absent distance \(e\) is frequent. Without the addition of the center, its multiplicity is at most \(2\cdot4+\binom42=14\): each of the four added points can meet the circumcircle of the core in at most two points at the specified distance. Thus the center must be added, creating the already forbidden \(R_{13}\)-plus-center core.

For an \(R_{12}\)-plus-center core choose again one absent frequent distance \(e\). Each of the four added points has at most two partners on the circumcircle at \(e\), and at most one partner at the center. The multiplicity is at most \(4\cdot3+\binom42=18\); equality would require the four added points to be mutually equidistant, impossible in the plane. Thus this core is excluded as well.

If the union of \(k\) color graphs, \(k\in\{1,2,3\}\), had a cover of at most \(k+2\) vertices, deleting a cover would leave a \((15-k)\)-point subset with at most \(8-k\) distances, one of the excluded cores. For the diameter this yields \(\mu_X(D)\ge\tau(G_D(X))\ge4\). It also gives at least seven diameter endpoints, all extreme points, by Lemma 8 of Amit–Claude: unless the nonisolated diameter graph is one odd cycle, its independent set has size at least half its nonisolated vertices rounded up, so a diameter cover of at least four needs at least eight such vertices.

## Hull bound

A 17-point counterexample has at most 15 extreme points. In fact, suppose it had a strictly convex 16-point subset. The Altman–Fishburn equality classification, as restated in Theorem 9 of [Amit–Claude](https://hexagonmath.org/pdf/2610.00534v3), says that a strictly convex 16-point set with at most eight distances is either a regular 16-gon or a regular 17-gon minus one vertex. Both have eight chord lengths, so the remaining point cannot introduce a new distance. Normalize the circumradius to one. The center is not an option: a chord of a regular polygon has length one only when the number of vertices is a multiple of six.

For a noncentral added point, two of its distances to the 16 vertices coincide, so their perpendicular bisector is a reflection axis of the full polygon. In the regular 16-gon, a vertex axis would give nine distinct radial levels. An edge axis gives eight squared radii, whose set is centrally symmetric by pairing opposite vertices. But the eight old squared chord lengths \(d_1<\cdots<d_8\) are not centrally symmetric: \(d_8=4\) and \(d_7=4-d_1\), so symmetry would require \(d_2=2d_1\), whereas \(d_2/d_1=4\cos^2(\pi/16)>2\).

In the 17-gon case orient the axis toward its unique polygon vertex. Only removing that axis vertex leaves eight levels instead of nine. With \(c_j=2\cos(2\pi j/17)\), \(1\le j\le8\), and signed position \(r\) on the axis, the required equal sets of squared distances are \(\{1+r^2-rc_j\}\) and \(\{2-c_j\}\). Equality of their ranges gives \(|r|=1\). For \(r=-1\), equality would require \(c_1=-c_8\), contradicting \(\cos(2\pi/17)<\cos(\pi/17)\). For \(r=1\), the point is the missing vertex, giving a regular 17-gon. In this set every one of its eight distances has multiplicity 17, so it is not a counterexample. This proves the hull bound. By the preceding core exclusion any 14- or 15-point strictly convex subset of a counterexample already uses all eight distances.

**Replay:** `node verify_rare_distance_core_extensions.js`. This verifies the lattice witnesses and the exact cyclotomic assignment counts, using only integer polynomial arithmetic.
