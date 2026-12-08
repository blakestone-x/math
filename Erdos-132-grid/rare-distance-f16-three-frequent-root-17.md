# Four root-layer colors are necessary in the split dyadic quartic case

**Reduction.** Let \(P\) be a hypothetical 17-point real-quartic counterexample to Erdős–Pach #132. In its remaining split dyadic case with residue \(\mathbb F_{16}\), the root layer has at least four actual distance colors. The [earlier root result](rare-distance-f16-three-root-with-diameter-17.md) already requires at least three frequent root colors; here we exclude the remaining three-color case, namely exactly three frequent root colors and the diameter deeper. This is not a closure of the quartic case.

Keep the same split digit grid, the no-square fact in the unramified quartic completion, and the same [core tests and exact catalog first-digit profiles](rare-distance-f16-three-root-with-diameter-17.md). With three frequent root colors, and four frequent colors plus the diameter deeper, the root has
\[
 54\le R\le 136-4\cdot18-4=60.
\]
Every row and column uses only five deeper colors and therefore has population at most 11. Choose a pivot of minimum root degree \(t\le \lfloor2R/17\rfloor\le7\). As before let \(C\) be its cell population and \(A,B\) its exclusive row and column populations, so \(A+B+C+t=17\), \(A,B\ge6-t\).

## 1. A large varying row/column, and the empty cases

A row or column with at least ten points and at least two global digits in its varying projection implies a contradiction whenever at most three root norm residues are active. In fact fix any point outside this axis group. In the varying projection, its digit can agree with at most one of the group's digits; for every other digit, the pair is root, and the residues depend injectively on that digit (multiplication by the fixed nonzero difference of the other coordinate). Thus the first nonconstant projection of the group has at most four digits. Choose ten members meeting at least two of them. Since the subset is still within the axis, it uses at most five colors. By the [quartic exact catalog analysis](rare-distance-f16-three-root-with-diameter-17.md), it cannot be a pentagonal 10-point rigid core (at least five first-projection digits), or any other irrational record (degree/cyclotomic exclusions); there are no flexible ten-point choices. The rational rigid core has Gram class 3 and five rational colors in a rational Eisenstein frame after normalization. The rational-functional purity argument yields at most three rational-distance anchors plus at most six irrational-distance anchors for an irrational outsider, impossible with ten anchors, and the rational-spectrum theorem rules out having all points rational. This reproduces the earlier purity argument without needing the axis to have exactly two varying digits.

If \(t=0\), the whole root graph is \(K_{A,B}\). With \(A,B\ge6\) and \(AB\in[54,60]\), the only ordered pairs up to swapping axes are \((6,9),(6,10),(7,8)\). In each there is a row or column with at least ten points meeting two varying digits (the pivot cell has \(C=17-A-B>0\)). The previous paragraph applies.

If \(A=B=0\), then \(C=17-t\le11\) and \(t\in\{6,7\}\), forcing \(R\ge Ct\ge66\), impossible. If exactly one shoulder is empty, then again \(t\in\{6,7\}\) by the corresponding axis cap, and the other axis through the pivot has size \(17-t\in\{10,11\}\) with at least two varying digits. The same large-axis contradiction applies. Hence in the remaining cases \(t,A,B\) are all positive.

## 2. At most two active residues

Use the [two-residue support classification](rare-distance-split-root-two-frequent-17.md) with the normalized pivot and two nonempty shoulders. The support is four cells, either precisely a two-by-two rectangle, or with the outside cell at \((w,w)\) for \(w=1+\lambda\) and \(\lambda^2+\lambda+1=0\) for the palette \(\{1,\lambda\}\). In the latter case the only residue-\(\lambda\) pairs are the \(Ct\) edges between pivot cell and outside. They cannot be a single frequent color: the forbidden monochromatic \(K_{2,3}\) limits \(Ct\) to at most 11 (each side has at most 11). They cannot carry two frequent colors either: \(Ct\ge36\) is impossible for \(t\le3,C\le11\), and if \(4\le t\le7\), it forces \(C\ge6\), against the two-color \(K_{4,5}\) bound in the square-free metric. Since another residue is active, the \(\lambda\)-edges cannot carry all three colors. Thus the nonrectangular support is impossible.

In the rectangular case there is one root residue, and \(R=AB+Ct\). Now \(t\) is the smallest of the four positive weights. The optional exact population check in [the three-frequent verifier](verify_f16_three_frequent_root_17.js) gives exactly two tuples \((A,B,C,t)\), up to \(A\leftrightarrow B\), with \(R\in[54,60]\) and both axis caps 11:
\[
 (6,9,1,1),\qquad (7,8,1,1).
\]
The first has a size-ten axis, already excluded. The second has two size-nine axis groups overlapping in eight points, and each spans two first digits. As in the [previous catalog-profile proof](rare-distance-f16-three-root-with-diameter-17.md), the pentagonal and flexible profiles cannot be two-digit groups, and the other irrational records cannot lie in the quartic metric field. The only remaining shape class is rational Gram class 3. Normalize a common edge and the two groups yield ten rational-Eisenstein anchors, with five rational colors: each group uses at least four, and if their palettes unite in just four, the root edge between the two exclusive singleton points gives the fifth. Purity again rules this out.

## 3. Three active residues

Each residue is then monochromatic. Normalize the pivot and the two fixed shoulder sites to \((0,0),(0,1),(1,0)\), so the residue set is \(\{1,a,b\}\). Treat \(\mathbb F_4^\times\) separately. If this is the residue set, the shoulder digits are in \(\mathbb F_4\). Any outside digit pair \((x,y)\) also lies in \(\mathbb F_4^2\): if \(x=1\) or \(y=1\), the \(xy\) test suffices, and otherwise \(xy,x(y+1),(x+1)y\in\mathbb F_4\) give \(x,y\in\mathbb F_4\) by subtraction. For any one active residue \(\lambda\) on the resulting 16-cell space, the allowed nonzero increments are \((u,\lambda/u)=(u,\lambda u^2)\) over \(\mathbb F_4\). Together with zero they form a size-four additive subgroup. The fixed-residue graph is thus a union of four disjoint \(K_4\)'s on cells. In each clique:
- Four nonempty cells would give a planar equidistant four-set, impossible.
- Three nonempty cells with one doubled would give five equal edges among four points. The two points in the doubled cell would then be the two equilateral completions of the same edge and have squared distance 3 times the root color. This is impossible because 3 is a dyadic unit and within-cell edges have strictly higher local valuation. If all three cells are singleton, three edges on three vertices present no excess.
- Two nonempty cells cannot support a monochromatic \(K_{2,3}\), so their edge count is at most their total population (either one side is singleton or both sides have size two).

Thus every such monochromatic residue has at most 17 edges, contrary to being frequent.

For the remaining 90 normalized triples \(\{1,a,b\}\) the [exact finite-field verifier](verify_f16_three_frequent_root_17.js) repeats the explicit shoulder and supported-site enumeration of the [three-residue diameter scan](rare-distance-f16-three-root-with-diameter-17.md), now allowing outside weight at most seven and requiring three frequencies each at least 18. The alphabet is \(\mathbb F_2[X]/(X^4+X+1)\); the omitted \(\mathbb F_4^\times\) triple is encoded as \(\{1,6,7\}\). Count all compatible normalized sites with pivot and fixed shoulders included and any other shoulder digits subsets of the residue set. The outside support is chosen among compatible sites with both digits nonzero, with exact root residue equal to the product of digit differences. Enumerate integer weights of total 17, every active row and column population at most 11, pivot degree at most seven and minimum across all support cells, root total at most 60, and every residue count at least 18. Finally the exact common-neighbor count for any two distinct vertices in one monochromatic residue must be at most two; shared-cell pairs are considered when the cell weight is at least two.

The exact replay gives 392 labeled supports (largest size eight), 649,120 weight assignments within the population/root-window bounds, and 4,836 after the frequency and minimum-degree filters. Every one violates the monochromatic \(K_{2,3}\) constraint. This is a necessary finite relaxation, not an enumeration of real configurations. With all cases excluded, a counterexample must have at least four actual colors in the root layer.

Replay with Node.js 18 or later, no packages or inputs:

    node verify_f16_three_frequent_root_17.js

The quartic catalog profile check is reused from the preceding result and takes the same four pinned JSON files.
