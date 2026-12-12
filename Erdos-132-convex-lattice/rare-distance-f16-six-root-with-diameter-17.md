# Six root colors cannot include the diameter in the split dyadic quartic case

**Reduction.** In the remaining split dyadic \(\mathbb F_{16}\) quartic case for a hypothetical 17-point Erdős–Pach #132 counterexample, the root cannot have exactly five frequent colors and the diameter. Together with [the preceding palette bounds](rare-distance-f16-five-frequent-root-17.md), this implies at least **six frequent colors in the root layer**. The cases of six frequent root colors with diameter deeper, or seven actual root colors, remain open in this reduction.

The key new input is that if six root colors include the diameter, the other two squared colors have the same dyadic valuation, so any non-singleton digit cell is isolated in its entire row and column. This yields a bounded exact support scan using only necessary geometric pruning. There is no real-coordinate enumeration.

## 1. The old colors have equal dyadic valuation

Normalize the two split projections as in [the earlier split-grid proof](../Erdos-132-grid/rare-distance-split-root-two-colors-17.md), independently translating and dividing by powers of the local uniformizer so each has integral coordinates and at least two distinct residue digits. The product of the projected differences is the image of the original squared color multiplied by the same nonzero scalar for every pair. A root pair differs in both digits and has product valuation zero; every deeper pair has positive valuation and shares its row or column. Each projected difference for distinct points is nonzero, since their product is a nonzero exact squared distance times this common scalar.

A square in the real set would put \(i\) in the quadratic metric field by the quotient of adjacent side vectors, so the global Gram determinant would have square class 1. The split local metric over the unramified quartic \(K/\mathbb Q_2\) would then imply \(i\in K\). This is impossible: \(i\) would reduce to 1, forcing \(v(i-1),v(i+1)\ge1\), but \(v((i-1)(i+1))=v(-2)=1\). Likewise \(\sqrt3\notin K\): it would reduce to 1 and \((\sqrt3-1)(\sqrt3+1)=2\) gives the same contradiction. In particular there is no square geometry and \(\sqrt3\notin F\).

If the root uses five frequent colors and the diameter, its complement in the total palette of eight colors consists of two frequent colors. There are at least 36 deeper pairs. Every row and column uses these two colors only, so has at most five points by the planar two-distance bound. If both sets of axis populations were all at most three, the row pair sum and column pair sum would each be at most \(5\binom32+\binom22=16\). Subtracting any cell overlaps only decreases that combined count, contradicting at least 36 deeper pairs. Consequently some row or column contains four points in the two-color palette.

The [standalone four-point Gram-mask theorem](four-point-two-color-ratios-17.md) shows that the larger squared color divided by the smaller belongs to \(\{2,3,2+\sqrt3,(3+\sqrt5)/2\}\). Ratio 2 produces a square, already excluded, and ratio \(2+\sqrt3\) would require \(\sqrt3\in F\). The other two ratios are **dyadic units**: 3 is odd, and \((3+\sqrt5)/2\) and its inverse are algebraic integers (the monic polynomial is \(X^2-3X+1\)). Thus the two exact deeper squared colors have a common product valuation \(k\ge1\) after split normalization.

If a row has occupied cells in two or more columns, no cell of that row has more than one point. Indeed suppose two points \(P,Q\) are in a single such cell, and \(S\) is in a different column of their row. On each of \(P S,Q S\), the \(V\)-difference has valuation 0 (different column digits) and the normalized product has valuation \(k\); therefore each \(U\)-difference has valuation \(k\). The ultrametric inequality yields \(v(U_P-U_Q)\ge k\). Since \(V_P,V_Q\) have the same digit, \(v(V_P-V_Q)\ge1\), so the product on \(P Q\) would have valuation at least \(k+1\), impossible for a deeper pair. We use \(v(0)=+\infty\) in the ultrametric inequality; in fact both coordinate differences on \(P Q\) are nonzero by the nonzero norm property above. Interchanging coordinates proves the analogous column statement. Consequently **every occupied site with population at least two is isolated in both its row and its column**.

## 2. Minimum pivot and small residue palettes

The root total satisfies
\[
     94=5\cdot18+4\le R\le136-2\cdot18=100.
\]
For the minimum-degree pivot let \(t\le\lfloor2R/17\rfloor\le11\) be its root degree, \(A,B\) its exclusive row/column shoulders, and \(C\) its cell population. Each axis has population at most five, so \(A,B\ge12-t\ge1\). The case \(t=0\) is immediately impossible with this lower bound and axis cap. Thus the pivot and its two shoulders normalize as usual to \((0,0),(0,1),(1,0)\), and its outside population is positive.

If the active root residues are at most two, the [characteristic-2 four-cell support theorem](../Erdos-132-grid/rare-distance-split-root-two-frequent-17.md) applies. A rectangle has root edge count at most 57 by the [four-cell bound](../Erdos-132-grid/rare-distance-f16-four-root-diameter-two-residues-17.md). In the nonrectangle, the outside points all occupy a single cell on its own row/column and have \(t\le5\). But \(A,B\ge12-t\ge7\), contradicting their axis caps. Therefore \(3\le k_\mathrm{res}\le6\) active root norm residues, where \(k_\mathrm{res}\) is unrelated to the common deeper valuation \(k\).

## 3. Exact finite support and weight scan

The [standalone checker](verify_f16_six_root_with_diameter_17.js) uses the same exact field model, normalized site enumeration, and proved root-color graph restrictions as the [five-root-with-diameter scan](rare-distance-f16-five-root-with-diameter-17.md). We spell out the enumerated quantities and the decisive new weight constraint.

For each \(k_\mathrm{res}\in\{3,4,5,6\}\), choose normalized palettes containing 1 modulo residue-field Frobenius, then the two nonempty shoulder digit sets modulo axis swap; both contain 1 and all their mutual products lie in the palette. Recursively enumerate compatible subsets of the outside digit candidates with both coordinates nonzero, of size from one to eleven, where all anti-rook pairs have permitted norm residues. Keep supports using every active residue. As before, all coordinate labels and their compatibilities are checked in the exact polynomial field \(\mathbb F_2[X]/(X^4+X+1)\), including direct verification of the multiplication table.

At the weighted stage assign positive site populations of total 17 with row/column caps five, outside weight at most eleven and total root pairs at most 100. **Force weight one for any site whose row or column contains a different occupied site**, exactly by the equal-valuation argument. The checker calculates this isolation flag on each unweighted support before weights are assigned. At completion the pivot must be of minimum degree.

Allocate \(f_\lambda\) frequent colors and a diameter flag \(d_\lambda\in\{0,1\}\) across active residues, with totals five and one, respectively, and at least one color per residue. The necessary residue edge window is \(18f_\lambda+4d_\lambda\) through \(18f_\lambda+4d_\lambda+6\), because the root total is at most 100 and the sum of lower bounds is 94. As proved in the [previous scan](rare-distance-f16-five-root-with-diameter-17.md), a mono residue cannot contain a four-vertex equidistant clique or a three-site triangle with a doubled cell. A mono frequent residue confined to one additive \(\mathbb F_4\) direction cannot be frequent. A mono diameter residue cannot have a triangle and a disjoint diameter edge. The pair-neighborhood caps are the prior monochrome \(K_{2,3}\) bound, the diameter \(K_{2,2}\) bound, and the two-color \(K_{2,8}\) or \(K_{2,9}\) bound as applicable; no pair-neighborhood cap is assumed for three or more colors. While assigning weights, all unassigned occupied sites have lower weight one, so upper caps on edge and common-neighbor counts are monotone necessary tests. No board reached the frequency-lower-bound or the optional larger mixed-biclique tests.

| Active norm residues | Palette representatives | Shoulder branches | Supports | Static surviving allocations | Complete weighted assignments |
|---:|---:|---:|---:|---:|---:|
| 3 | 25 | 111 | 5,191 | 18,806 | 0 |
| 4 | 94 | 856 | 694 | 9,317 | 0 |
| 5 | 257 | 5,112 | 13,770 | 43,592 | 0 |
| 6 | 508 | 21,442 | 96,607 | 26,629 | 0 |

These are finite counts of normalized necessary support descriptions, not geometric configuration counts. The absence of any complete weighted profile finishes the exclusion.

Replay with Node.js 18 or later, no input files:

    node verify_four_point_two_color_ratios_17.js
    node verify_f16_six_root_with_diameter_17.js

This result eliminates six actual root colors **with** the diameter. Six frequent roots with deeper diameter and seven actual root colors are not excluded here.
