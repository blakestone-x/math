# Ramification and the parity of squared-distance ratio fields at 17 points

**Theorem.** Let a planar 17-point set have at most eight distances, with normalized squared distances in a real number field \(F\). It has two distinct distances each occurring on at most 17 pairs if either:
1. its metric quadratic extension \(F(\sqrt{-\delta})/F\), where \([\delta]\) is its positive Gram determinant class, is ramified at any finite place; or
2. \(F\) has a unit of negative norm to \(\mathbb Q\).

In particular **every real number field of odd degree, including every real cubic field even if 2 is inert, is excluded as a squared-distance ratio field for a 17-point counterexample**. Equivalently, a number-field counterexample must have a totally positive Gram class, a metric extension everywhere unramified at finite places, and no unit of negative norm. This is a theorem only at 17 points. The proof invokes pinned few-distance classifications; it does not claim unrestricted #132 or independently reprove the external catalogs.

## 1. Inputs and the complete nine-point four-color slice

If all points are collinear, each distance occurs at most 16 times (direct each pair from left to right and use outdegree at most one), and there are at least two distances. Hence assume a noncollinear counterexample. The planar diameter theorem identifies the diameter \(\Delta\) as its sole rare distance. Here “rare” means multiplicity **at most 17**; each other color is therefore frequent with **at least 18** pairs. The pinned [seven-distance theorem and core exclusions](rare-distance-core-exclusions.md) give exactly eight colors, \(4\le \mu_\Delta\le10\), and population caps 11, 12, 13 for subsets with at most five, six, seven colors respectively. We use the [published real-conjugate obstruction](rare-distance-indefinite-real-conjugate.md) to infer that \(\sigma(\delta)>0\) for every real embedding of \(F\): a negative Gram determinant under a real embedding would give two rare distances by the signed-product argument. The sign is independent of representative because a real nonzero square is positive.

The external catalog here is Alon Amit and Claude (Anthropic), [*The Largest Planar Seven-Distance Sets*, v3](https://hexagonmath.org/pdf/2610.00534v3), specifically the \(L_9\) classification and realization proposition in §8; the exact provenance and external completeness scope are detailed in [the pinned catalog closure](rare-distance-eisenstein-split-F4-closure-17.md). The associated immutable input commit is [c2b14bc8c617fbcb1ef8eea993b1185acc4d5642](https://github.com/alonamit1729/planar-distance-sets/tree/c2b14bc8c617fbcb1ef8eea993b1185acc4d5642/seven-distances). The [new exact catalog checker](verify_cubic_rare_distance_catalog_17.js) extracts the **entire** at-most-four-color nine-point slice from the 635 catalog patterns and verifies the following four normalized records, with no flexible alternatives:

| Pattern index | Palette field | A checked \(4\det G\) | Gram class |
|---:|---|---|---|
| 61 | Rational | \(3\) | \([3]\) |
| 97 | Real ninth-cyclotomic cubic | \(3\) | \([3]\) |
| 123 | \(\mathbb Q(\sqrt3)\) | \(1\) | \([1]\) |
| 330 | Rational | \(16/3\) | \([3]\) |

The norm-class test uses a labeled noncollinear triangle of squared sides \(u,v,w\): \(4\det G=4uv-(u+v-w)^2\), whose square class is that of the configuration. For 123 the generator satisfies \(t^2-14t+1=0\); the tested triangle has squared radii \(1,1,(1+t)/4\), so the expression reduces to \(1\). For clarity the checker verifies all three cubic 9-/10-point records at up to five colors, even though only 97 is needed here. In \(\mathbb Q[s]/(s^3-3s+1)\), the substitutions are:

| Core size, pattern | Cubic palette parameter \(t\) in \(s\) | \(4\det G\) from triangle \((0,1,2)\) |
|---|---|---|
| 9, 97 | \((2-s)/3\) | \(3\) |
| 9, 219 | \((1-s+s^2)/3\) | \(s+s^2\) |
| 10, 62 | \(2-s\) | \(3\) |

The checker verifies the exact parameter equations and identities \(3=(4-s^2)(s^2-1)^2\) and \(s+s^2=(4-s^2)s^2\). Hence all three cubic classes are \([3]\). The complete four-record slice proves that any metric of class different from \([1]\) and \([3]\) contains at most eight points in a four-distance subset, **regardless of the degree of \(F\)**.

## 2. Finite metric ramification

Let \(v\) be a finite place where the metric field ramifies, \(K=F_v\), and \(L=K(\sqrt{-\delta})\) its local quadratic metric field.

If the residue characteristic is 2, apply [the all-size ramified dyadic theorem](rare-distance-dyadic-ramified-any-residue.md), which assumes only ramification index 2 and has no residue-degree restriction. This handles residue degrees 1, 2, 3 and greater: nothing about the split or unramified dyadic types is needed here. In particular for a cubic where the earlier residue-1/2 local tests do not apply, the dyadic place has residue \(\mathbb F_8\) and this same theorem covers all its ramified metric types.

Now let the residue characteristic be odd. A ramified quadratic field then has odd valuation of its defining square class: if the valuation were even, rescale to a unit whose residue is either square, giving split by Hensel, or a nonsquare with irreducible separable reduction, giving an unramified quadratic extension. Hence \(v_K(\delta)\) is odd and \([\delta]\ne[1]\). If \([\delta]=[3]\), the odd valuation is possible only over the rational prime 3. Apply [the ramified Eisenstein n=17 theorem](rare-distance-ramified-eisenstein-17.md). Its hypotheses are exactly the global Gram class 3 and a ramified quadratic \(K(\sqrt{-3})/K\) in residue characteristic 3, and its proof works over any residue field of characteristic 3, not just \(\mathbb F_3\). There is no further residue-degree or degree-one-place condition. This disposes of class 3. We now assume \([\delta]\ne[1],[3]\), so real squares and equilateral triangles cannot occur in \(P\).

Normalize local positions to be integral in \(L\) using a common local scalar. This multiplies every squared color by a common nonzero constant and preserves its equality class and multiplicity. For a uniformizer \(\pi\) of \(L\), the valuation of the norm of a difference is \(v_K(Nz)=v_L(z)\) in integer normalizations, since the quadratic extension is totally ramified and conjugation preserves valuation. Thus every squared color appears in a single difference-valuation level. At a level \(j\), the child digits of one congruence class modulo \(\pi^j\) are residues after division by \(\pi^j\). If a pair has unit part \(u\ne0\) at this level, the reduction of its norm divided by \(N(\pi)^j\) is \(u^2\), because conjugation is trivial on the common residue field. A fixed normalized norm residue therefore allows exactly the two opposite nonzero digit steps \(a,-a\) when active. This remains true over residue fields of any finite degree over their prime field.

### Every proper threshold is the diameter alone

At a difference-valuation threshold \(j\), the within-cluster pairs of the partition modulo \(\pi^j\) are exactly the pairs at valuation at least \(j\). Thus all occurrences of the \(c\) colors at these levels belong to those disjoint clusters. If \(e\in\{0,1\}\) says whether the diameter is among the colors, their pair count is at least \(18(c-e)+4e\). For a nonempty proper threshold \(1\le c\le7\), the following are the complete population and comparison bounds. The total-pair cap packs the 17 vertices into groups of the maximum permitted population and one remainder, since transferring a vertex from a smaller group to an unfilled larger group increases the sum of the binomial pair counts.

| \(c\) | Cluster population cap | Pair cap | Lower bound without diameter | Lower bound with diameter |
|---:|---:|---:|---:|---:|
| 1 | 2 | 8 | 18 | 4 |
| 2 | 5 | 31 | 36 | 22 |
| 3 | 7 | 45 | 54 | 40 |
| 4 | 8 | 56 | 72 | 58 |
| 5 | 11 | 70 | 90 | 76 |
| 6 | 12 | 76 | 108 | 94 |
| 7 | 13 | 84 | 126 | 112 |

For one color, the only permitted threshold is exactly the diameter. For two colors with the diameter present, any size-five cluster would be the regular pentagon and have exactly five pairs of each distance. Within smaller clusters each color is a triangle-free graph on at most four vertices, with no more edges than vertices. Thus each such color has total multiplicity at most 17 in the full threshold, contradicting a frequent color.

For three colors with diameter present, the only seven-point possibility is the regular heptagon: the seven-point three-distance classification gives it or a centered regular hexagon, and the latter has equilateral triangles. A regular heptagon has seven pairs per color and therefore exactly seven diameter pairs (the group uses all three threshold colors). Two such groups would give at least 14 diameter pairs, exceeding 10. With exactly one size-seven group the rest have size at most six; the pair cap drops to \(\binom72+\binom62+\binom42=42\), but the two frequent colors and the heptagon's seven diameter pairs require at least 43. If no size-seven group occurs, the pair cap drops to 40, forcing the partition \(6+6+5\) and exactly four diameter pairs. Each size-six group must have at least two diameter pairs: otherwise removing a vertex meeting its only diameter edge (or any vertex if none) gives a regular pentagon to which the removed vertex sees at least four old radii, impossible by the [pentagon radius lemma](rare-distance-all-residue-F4-17.md), §2(i). The size-five group therefore has no diameter edge and supplies the common old pentagon palette. Now [the stronger old-radius lemma](rare-distance-all-residue-F4-17.md), §2(ii)–(iii), forces at least three diameter edges in each six-point group. Its standalone [exact replay](verify_pentagon_old_radius_extension_17.js) verifies the 64 two-color masks and 32 three-radius assignments used in that lemma. This also contradicts the four diameter pairs. All rows \(c=4,5,6,7\) are ruled out directly by the displayed comparisons; the four-color population cap is precisely the preceding universal catalog slice.

### The only two occupied levels cannot occur

At the deepest occupied level, each child is a singleton. A fixed residue step type \(\{\pm a\}\) gives at most two neighbors per vertex, so every color at that level occurs at most 17 times and is rare. Since there is just one rare color, the deepest level is monochrome diameter. Each of its clusters has at most two points (no equilateral triangle). There must be another occupied level, since otherwise all eight colors would be rare. There cannot be three or more occupied levels: the threshold containing the deepest two would be nonempty and proper with at least two colors, contrary to the preceding comparison. Hence there are exactly two, even if unoccupied integer depths intervene.

At the shallower level all 17 points belong to one parent, and each child has at most two points, as each within-child pair has the deeper valuation and is a diameter edge. All seven colors at the shallower level are frequent. For one active squared norm residue, each point sees at most two permitted child digits (its own digit plus \(a\) or minus \(a\)), with at most two points per permitted digit. Thus its entire residue graph, over **all actual colors of that residue**, has degree at most four and at most \(2\cdot17=34\) edges. Two frequent colors in a residue would require at least \(18+18=36>34\) edges. Each active residue therefore carries exactly one actual color.

If two child digits were doubled, all four cross edges between their pairs would be in the same residue and hence have the same color. The two chords within the doubled children each have length \(\Delta\). Since the four cross radii coincide, each chord lies on the perpendicular bisector of the other, so they have a common midpoint and are perpendicular. As they have equal length their endpoints form a square, forbidden by \([\delta]\ne[1]\). Thus there is at most one doubled child, and hence at most one diameter edge, contradicting \(\mu_\Delta\ge4\). This finishes the theorem for **any** finite ramified metric place.

## 3. Hilbert reciprocity forces ramification when a unit has negative norm

Let \(\epsilon\) be a unit of \(F\) with \(N_{F/\mathbb Q}(\epsilon)<0\). If the metric extension were unramified at every finite place, the quadratic Hilbert symbol \((-\delta,\epsilon)_v\) would equal \(+1\) at every finite \(v\). Indeed if the local quadratic algebra is split then all elements are norms (the product map). If it is an unramified quadratic field, every local unit is a norm. To see the latter directly, first lift its residue using surjectivity of the finite-field norm; then on principal units, for \(m\ge1\),
\[
 N(1+\pi^m b)\equiv1+\pi^m\operatorname{Tr}(\bar b)\pmod{\pi^{m+1}}
\]
with a uniformizer of the base also a uniformizer of the unramified extension and trace in the residue fields. The finite-field trace of this separable extension is surjective, so one can successively correct every higher digit and take the limit by completeness. This also works in residue characteristic 2. A unit of \(F\) is a unit in every finite completion.

At a real place \(-\sigma(\delta)<0\) by total positivity, so the local metric extension is \(\mathbb C/\mathbb R\), whose nonzero norms are positive. The Hilbert symbol there is \(\operatorname{sign}(\sigma(\epsilon))\). At complex places it is \(+1\). The product over real places is negative because the pairs of complex embeddings contribute only positive factors to \(N_{F/\mathbb Q}(\epsilon)\). Thus all-place multiplication would give \(-1\), contrary to the Hilbert product formula. For the norm criterion and formula see [J. S. Milne, *Class Field Theory*, Theorem III.4.4(d) and Example V.5.4](https://www.jmilne.org/math/CourseNotes/CFT.pdf). There must be a finite ramified place, and Section 2 has excluded it.

Finally every odd-degree number field has the unit \(-1\) of norm \(-1\). No further dyadic splitting or signature condition is needed. For an even-degree hypothetical counterexample, the same argument instead requires all units to have positive norm and the metric extension to be unramified at every finite place, but does not assert those two conditions are sufficient for a counterexample.

### Replay

Run Node.js 18 or later, with the four original JSON files from the immutable [catalog provenance and Git blob table](rare-distance-eisenstein-split-F4-closure-17.md):

    node verify_cubic_rare_distance_catalog_17.js L9.json solutions9.json L10.json solutions.json

This checks the exact arithmetic and complete four-record extraction from the pinned lists. Their mathematical completeness as classifications is the cited computer-assisted input. The separate pentagon old-radius checker uses Node with no input files.
