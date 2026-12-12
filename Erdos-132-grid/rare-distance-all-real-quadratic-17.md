# No real quadratic squared-distance-ratio field supports a 17-point counterexample

**Theorem.** Let \(P\) be a planar 17-point set with at most eight distances. If its squared-distance ratios belong to a real quadratic field, then \(P\) has at least two distinct distances of multiplicity at most 17. This covers every positive Gram determinant class over every real quadratic field, and also rational ratios by earlier work. It does not settle Erdős–Pach #132 for nonquadratic fields, arbitrary real spectra, or general numbers of points.

The proof combines local results and the exact planar classifications pinned in [the split-F4 catalog closure](rare-distance-eisenstein-split-F4-closure-17.md). We do not reprove completeness of those external catalogs here.

## 1. Coverage matrix

Write \(F=\mathbb Q(\sqrt d)\), \(d>1\) squarefree, and let \([\delta]\) be the positive Gram determinant class. Normalize one actual squared distance to 1 and use coordinates in \(F(\sqrt{-\delta})\). At a dyadic completion \(K\) of \(F\) the metric algebra is split, unramified quadratic, or ramified quadratic.

| Dyadic metric algebra | Base residue \(\mathbb F_2\) | Base residue \(\mathbb F_4\) |
|---|---|---|
| Ramified quadratic | [All-size ramified dyadic theorem](rare-distance-dyadic-ramified-any-residue.md) | Same |
| Unramified quadratic | [Inert \(\mathbb F_2\) theorem](rare-distance-dyadic-inert-17.md) | [Inert \(\mathbb F_4\) theorem](rare-distance-dyadic-inert-F4-17.md), with the \(d=5\) treatment below |
| Split | Enlarge \(K\) unramified quadratically to residue \(\mathbb F_4\); apply split argument | [Split \(\mathbb F_4\) theorem](rare-distance-split-F4-all-metrics-17.md), with the \(d=5\) treatment below |

If the residue is \(\mathbb F_4\) the original \(K/\mathbb Q_2\) is unramified quadratic, precisely \(d\equiv5\pmod8\). Otherwise \(K\) has residue \(\mathbb F_2\): it is \(\mathbb Q_2\) at a split base place, or a ramified quadratic extension of \(\mathbb Q_2\). Enlarge \(K\) only in the metric-split row: the theorem requires a local embedding, and enlarging its codomain leaves metric splitting and the real metric equalities unchanged.

For \(d\notin\{2,3,5\}\) and \([\delta]\ne[1]\) all three rows follow from the indicated results. If \([\delta]=[1]\) is split over the original \(K\) then \(i\in K\), requiring \(K=\mathbb Q_2(i)\), equivalently \(d\equiv7\bmod8\) by the dyadic square criterion. This is ruled out by the [Gaussian split theorem](rare-distance-quadratic-gaussian-split-17.md), which treats the square-dependent caps via a forbidden \(3\times3\) core. The fields \(d=2,3,5\) are addressed explicitly next.

## 2. Exact exceptional catalog extraction

The field census in the pinned catalog shows that every rigid nonrational 9- or 10-point option with at most five colors is defined over one of three quadratic fields or a degree-3/5 generator field, the latter impossible in a quadratic ratio field. The [exceptional-record checker](verify_quadratic_rare_distance_catalog_17.js) verifies all quadratic entries. For one labeled triangle of squared sides \(u,v,w\), it computes \(G=4uv-(u+v-w)^2\). This is four times its Gram determinant and has the same square class. Write \(D_5=(5+\sqrt5)/2\); the product of its two conjugates is the square \(5\) in \(\mathbb Q(\sqrt5)\), so their classes agree.

| Core size | Index | Generator equation | Exact \(G\) | Gram class in its ratio field |
|---:|---:|---|---|---|
| 9 | 0 | \(t^2-4t+2=0\) | \(2\) | \([1]\) in \(\mathbb Q(\sqrt2)\) |
| 9 | 123 | \(t^2-14t+1=0\) | \(1\) | \([1]\) in \(\mathbb Q(\sqrt3)\) |
| 9 | 49 | \(t^2-12t+16=0\) | \(4-t/4\) | \([D_5]\) in \(\mathbb Q(\sqrt5)\) |
| 9 | 143 | \(t^2-18t+1=0\) | \((11+t)/8\) | \([D_5]\) in \(\mathbb Q(\sqrt5)\) |
| 10 | 19 | \(t^2-18t+1=0\) | \((11+t)/8\) | \([D_5]\) in \(\mathbb Q(\sqrt5)\) |
| 10 | 63 | \(t^2-(5/4)t+5/16=0\) | \(t\) | \([D_5]\) in \(\mathbb Q(\sqrt5)\) |

Here \(t=(5\pm\sqrt5)/8\) in the last line, differing from a conjugate of \(D_5\) by a square; the earlier three lines with class \([D_5]\) give its two conjugates directly. The checker also verifies the labeled square-grid realization of rigid rational nine-point catalog index 84, identified as the unique rational Gram-class-1 record by the earlier census.

Replay with Node.js 18 or later and no packages. The four JSON inputs and Git object IDs are exactly the ones in [the pinned catalog provenance](rare-distance-eisenstein-split-F4-closure-17.md), at immutable commit c2b14bc8c617fbcb1ef8eea993b1185acc4d5642.

    node verify_quadratic_rare_distance_catalog_17.js L9.json solutions9.json L10.json solutions.json

This is exact Gram arithmetic and a direct labeled geometry check, not a verification of external catalog completeness.

## 3. The fields \(d=2,3\)

Both original dyadic places have residue \(\mathbb F_2\), so the nonsplit cases in the matrix are unconditional. The split case cannot have class \([1]\): neither \(\mathbb Q_2(\sqrt2)\) nor \(\mathbb Q_2(\sqrt3)\) contains \(i\), since its local quadratic defining class differs from that of \(-1\). It also cannot have \([3]\) since \(X^2-X+1\) is irreducible and separable over the residue field \(\mathbb F_2\), giving an unramified nonsplit extension. In \(F=\mathbb Q(\sqrt3)\) the two global classes already coincide.

Enlarge the base unramified quadratically and reuse [the nonequilateral nonsquare split proof](rare-distance-split-F4-all-metrics-17.md), modifying only its catalog exclusions. All rigid rational class-1 or class-3 records and the flexible class-3 record remain forbidden. The one rigid quadratic 9-point record over the field at issue is now excluded by class 1 from the table; there are no rigid 10-point exceptions over these two quadratic fields. Finally a regular-12-gon option in the upstream 12-point classification is impossible even over \(\mathbb Q(\sqrt3)\): its fragments delete at most one polygon vertex, and the regular 12-gon contains three disjoint inscribed squares, so a square remains. All odd polygon cases are still excluded by the residue-\(\mathbb F_4\) argument, the pentagon is still unavailable, and the 34-board checker is unchanged. This closes both fields.

## 4. The field \(d=5\)

The dyadic base is unramified quadratic with residue \(\mathbb F_4\), so ramified metric classes are covered, including \([1]\). The class \([3]\) is covered by the [ramified Eisenstein theorem at 3](rare-distance-ramified-eisenstein-17.md), since the base at 3 is unramified. The regular pentagon has Gram class \([D_5]\): for two consecutive edge directions the squared sine is \((5+\sqrt5)/8\). Thus no other Gram class can contain a two-distance pentagon. And by the table, no other Gram class can contain a rigid \(\sqrt5\) catalog record on 9 or 10 points with at most five colors. Consequently the split and inert \(\mathbb F_4\) arguments remain valid for all classes different from \([1],[3],[D_5]\): replace the hypothesis \(\sqrt5\notin F\) precisely by these two consequences, not by an assertion about the field. The odd polygon obstruction used by those proofs concerns orders \(7,9,11,13\) and remains valid over \(F=\mathbb Q(\sqrt5)\).

For \([D_5]\), use \(K=\mathbb Q_5(\sqrt5)\) with residue \(\mathbb F_5\). Here \(v_K(\sqrt5)=1\), \(v_K(5)=2\), and \(v_K(D_5)=1\). Hence \(L=K(\sqrt{-D_5})\) is totally ramified quadratic and neither \(D_5\) nor \(D_5/3\) is a global square. There can be neither a square nor an equilateral triangle. In fact the two-rare-distance bound holds for all \(n\ge3\) in this metric class by the following specialization of the [ramified norm-tree argument](rare-distance-rational-unbounded.md).

At an occupied level the first separating valuation is \(v_L(z)=v_K(Nz)\), and a squared color specifies one unordered digit step \(\{a,-a\}\) in \(\mathbb F_5^\times\): the reduced norm of a unit is the square of its residue as the residue degree is one. The two step types each give a 5-cycle on the child digits. If there is only one rare color, the planar diameter bound identifies it as the diameter. At the deepest occupied level children are singletons, hence each fixed color contributes at most \(n\) edges globally by degree at most two. This deepest level is monochrome diameter; each of its clusters has at most two points (no equilateral triangle). A penultimate occupied level exists for \(n\ge3\); its children have at most two points, including when any integer levels are skipped. Its \(k\) colors are all frequent, and every vertex has at most eight penultimate neighbors, so \(k\le3\). If one step type alone is active, every occupied child set is a clique of that 5-cycle and uses at most two children. Their populations satisfy \(xy\le x+y\) for \(x,y\le2\), so the level cannot hold even one frequent color. Thus both step types are active.

If \(k=3\), one step type has just one actual color. Two doubled children cannot be joined in that type: their four equal cross edges between two equal-length diameter chords would make a square (the chords have the same midpoint and are perpendicular). Hence the doubled digits form a clique in the other 5-cycle and number at most two. Each parent has at most seven points, so the level has at most \(3n\) edges, contrary to three frequent colors. If \(k=2\), both types have one color and each parent has at most one doubled digit, hence at most six points. Unless some parent has six points, the level has at most \(2n\) edges, contrary to two frequent colors. In a size-six parent the four singleton points each have equal squared distances to the two points of the doubled child, since the two edges have the same step type and thus the same actual color. These four singleton points lie on the doubled pair's perpendicular bisector. Their mutual edges use at most the two penultimate colors, impossible for four distinct collinear points. This proves the pentagon-class claim and finishes \(d=5\).

Every matrix entry is now covered for all positive squarefree \(d>1\). No claim is made beyond the real quadratic ratio fields at 17 points, except for the separately stated all-size local results.
