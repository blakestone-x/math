# The three-root split-F8 case reduces to sixteen weighted descriptions

**Necessary reduction, not an exclusion.** Suppose a hypothetical 17-point Erdős–Pach #132 counterexample has a split dyadic place of residue \(\mathbb F_8\) and exactly three actual root colors. Then all three have the same active root norm residue. Up to the usual normalization and swapping shoulders, every board is one of the weights in Section 3. These descriptions are not established geometric realizations. There is no restriction on the ramification index of the base completion over \(\mathbb Q_2\).

## 1. Ten points per old axis

There are five deeper squared colors. The exact [Amit–Claude v3, Theorem 28 and its eleven-point classification paragraph](https://hexagonmath.org/pdf/2610.00534v3#page=17) give that the eleven-point five-distance sets are a regular 11-gon and three triangular-lattice pieces (recovering Wei's classification). These cover at most five distances as well, since at most four permit no more than nine points by the [classical four-distance bound](https://www.math.ucdavis.edu/~deloera/MISC/LA-BIBLIO/trunk/Erdos2.pdf). Cardinality eleven at five colors is used as a published/pinned exact classification input; no new external catalog enumeration is asserted.

None of those eleven-point configurations can occur in the split residue-F8 metric. The regular 11-gon forces a primitive eleventh root in the complex metric field by dividing successive oriented side differences; at the split completion it would reduce to a primitive eleventh root. Indeed a nontrivial eleventh root cannot reduce to 1 since \(\Phi_{11}(1)=11\) is a dyadic unit, and its order is prime. This contradicts \(|\mathbb F_8^\times|=7\). Any eleven-point triangular-lattice piece with at most five distances is noncollinear (eleven collinear points already give ten distinct distances from one endpoint). Its metric Gram class is \([3]\): in the standard triangular-lattice basis the determinant is \(3/4\), changing to any two independent rational difference vectors multiplies the determinant by a rational square, and normalizing by a nonzero squared distance again changes it by a square factor. This class remains \([3]\) after scalar extension to the ratio field. At a split place this would imply \(\sqrt{-3}\in K\), hence a primitive cube root, impossible in residue \(\mathbb F_8\) because \(X^2+X+1\) has no root there. Thus every original row or column has population at most ten.

## 2. Both shoulders are positive, including when the pivot degree is zero

Use the [split normalization and core conditions](../Erdos-132-grid/rare-distance-split-root-two-colors-17.md). Let \(R\) be the number of root pairs, \(D=136-R\), and \(t\) the minimum root degree. For a pivot of degree \(t\), let \(C\) be its own site's population and \(A,B\) its exclusive shoulder populations. Then \(A+B+C=17-t\), and **\(t=0\) is allowed by positive shoulders**: then all 17 points are in the pivot's axes, but pairs between the two shoulders are still root.

- With the diameter at root, there are two frequent root colors and the diameter, so \(40\le R\le46\), \(90\le D\le96\), \(0\le t\le5\). An empty shoulder would put all \(17-t\ge12\) inside points on a single original axis, above cap ten.
- With the diameter deeper, three frequent colors are root, so \(54\le R\le60\), \(76\le D\le82\), \(0\le t\le7\). An empty shoulder under cap ten requires \(t=7\) and ten inside points. Each inside point then must be root to all seven outsiders, since it has no inside root neighbors and minimum total root degree is seven. Those 70 cross pairs alone exceed the root upper bound of 60.

Thus in either case normalize the pivot and a site of each shoulder to \((0,0),(0,1),(1,0)\). Each axis cap is ten, so \(A,B\ge7-t\) in addition to positivity, and \(C\le t+3\).

## 3. Exact weighted census and the remaining graph

The [standalone verifier](verify_split_F8_q3_weighted_frontier_17.js) uses the same [finite weighted support scheme and monotone residue pair caps](rare-distance-split-F8-q5-positive-shoulders-17.md#2-necessary-exact-residue-caps-including-the-diameter) as the five-root scan. It verifies the field \(\mathbb F_2[Z]/(Z^3+Z+1)\). It enumerates every eligible active palette of size \(h=1,2,3\) containing 1 up to Frobenius, both supported shoulder digit sets up to simultaneous transpose, all their permitted positive weights under cap ten, and exactly \(t\) outsiders by positive weights on compatible sites. Products zero are deeper and nonzero products must belong to the root palette. It enforces the minimum-root-degree condition exactly: every assigned vertex has deeper degree at most \(16-t\), and the normalized pivot attains \(t\) in a completed board. For each color allocation it uses monotone weighted common-neighbor caps for a mono diameter residue (1), mono frequent (2), mixed diameter-and-frequent (7), or two frequent colors (8), and none for three colors. These are the basic circle-intersection counts proved in the preceding scan; no large square-free biclique premise is used here.

The completion test includes the exact total \(D\) window and **all lower and upper frequency windows by residue**; these require aggregate edge counts of at least \(18f_\lambda+4d_\lambda\) when a residue has \(f_\lambda\) frequent colors and diameter indicator \(d_\lambda\). They do not assign actual colors to individual edges inside a residue. Across 42 shards there are 5,825 recursion nodes (945 with root diameter, 4,880 with deeper diameter). Exactly 16 complete descriptions pass, ten with root diameter and six with deeper diameter. All have exactly one active root residue; none has two or three. The verifier asserts the following complete normalized profiles, with \(A\le B\) for reporting:

| Diameter level | \(t\) | Pivot \(C\) | \(A\) | \(B\) | \(R\) | Descriptions |
|---|---:|---:|---:|---:|---:|---:|
| Root | 1 | 3 | 6 | 7 | 45 | 2 |
| Root | 1 | 4 | 6 | 6 | 40 | 1 |
| Root | 2 | 2 | 5 | 8 | 44 | 2 |
| Root | 2 | 2 | 6 | 7 | 46 | 2 |
| Root | 2 | 3 | 5 | 7 | 41 | 2 |
| Root | 2 | 3 | 6 | 6 | 42 | 1 |
| Deeper | 0 | 2 | 7 | 8 | 56 | 2 |
| Deeper | 1 | 1 | 6 | 9 | 55 | 2 |
| Deeper | 1 | 1 | 7 | 8 | 57 | 2 |

The listed multiplicity counts may include an orientation swap and are not counts of real configurations. For completeness the one-residue normalization forces each shoulder to occupy just its seed site. If there are any outsiders they must occupy precisely the opposite corner: if \((x,y)\) has \(xy=1\), its product to \((1,0)\) is \(1+y\), which is zero or 1; since \(y\ne0\), we get \(y=1\) and \(x=1\). At \(t=0\) only the three-site L is present; at \(t>0\) the opposite site has weight \(t\), and the root graph is \(K_{A,B}\) together with \(K_{C,t}\). This structure is also asserted by the checker. The geometric feasibility of the remaining three-color complete bipartite profiles is not decided here.

Replay with Node.js 18 or later, no packages or inputs:

    node verify_split_F8_q3_weighted_frontier_17.js
