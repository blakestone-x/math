# Five roots including the diameter need at least three norm residues

**Reduction.** Consider a hypothetical 17-point Erdős–Pach counterexample in the remaining split dyadic residue-\(\mathbb F_{16}\) quartic case. If the root layer consists of exactly four frequent colors and the diameter, it has at least three active norm residues. This is only a restriction on that root palette; it does not prove the palette impossible.

The [split normalization and no-square argument](../Erdos-132-grid/rare-distance-split-root-two-colors-17.md) are unchanged. With four frequent root colors and the diameter, the root edge count \(R\) satisfies
\[
   76=4\cdot18+4\le R\le136-3\cdot18=82.
\]
The row and column population cap is seven, since they use only three deeper colors. At a minimum-root-degree pivot let \(t\) be its degree, \(A,B\) the exclusive row/column populations, and \(C\) the cell population. Then \(t\le9\), \(A,B\ge10-t\ge1\), and \(A+B+C+t=17\). The degree-zero case is impossible: with \(t=0\), all root edges would be in the two shoulders and \(R=AB\le(7-C)^2\le36\).

Suppose at most two root residues are active. The [two-residue digit-support argument](../Erdos-132-grid/rare-distance-split-root-two-frequent-17.md) is valid before any color multiplicity hypotheses: after normalization, the only supported outside site is \((1,1)\), or possibly \((w,w)\) where \(w=1+\lambda\), \(\lambda^2+\lambda+1=0\), for a palette contained in \(\{1,\lambda\}\). Both shoulders each have one occupied site. The rectangle case gives \(R=AB+Ct\le57\) by the [four-cell bound](../Erdos-132-grid/rare-distance-f16-four-root-diameter-two-residues-17.md), impossible. In the alternative support the root edges of residue \(\lambda\) are exactly \(K_{C,t}\) between the pivot cell and the outside cell; the other residue 1 includes the edges \(K_{t,A+B}\) to both shoulders. This outside cell uses its own row and column; hence \(t\le7\). Because both shoulders are positive and their axes have cap seven, \(C\le6\). In particular \(Ct\le42\).

Consider which actual colors the residue \(\lambda\) can use, recalling the [two-color bipartite bounds](../Erdos-132-grid/rare-distance-split-root-two-colors-17.md).
- One frequent color is impossible: monochrome \(K_{2,3}\) is forbidden, and both part sizes are at most seven, so not even 18 edges fit.
- Two frequent colors would need at least 36 edges. With part sizes at most seven, this means both are at least six, contrary to the two-color \(K_{4,5}\) bound.
- One frequent plus the diameter needs at least 22 edges. If both sizes are at least four, it contradicts the \(K_{4,4}\) bound specific to such a diameter palette. Otherwise the product is at most \(3\cdot7=21\).
- Two frequent colors plus the diameter requires at least 40 edges, forcing \(t,C\ge6\). The residue-1 graph would then have exactly the other two frequent colors, but includes \(K_{t,A+B}\) with \(t\ge6\) and \(A+B\ge2(10-t)\ge6\), contrary to the two-color \(K_{4,5}\) bound.
- Three or more frequent colors require at least 54 edges, more than \(Ct\le42\).

The remaining allocation is the diameter alone. A monochromatic diameter \(K_{2,2}\) is impossible, so \(\min(C,t)=1\). Here \(t\ge4\) follows from \(A,B\ge10-t\) and \(A,B\le6\). Thus \(C=1\), \(4\le t\le7\), and \(A+B=16-t\) with \(A,B\le6\). The exact root count in the nonrectangle is
\[
  R=AB+t(17-t).
\]
The minimum possible \(AB\) for this fixed sum and cap occurs when the larger part is six (the product is concave as a function of one part). The resulting lower bounds for \(R\) at \(t=4,5,6,7\) are respectively \(88,90,90,88\), all above 82. This excludes the last support with at most two active residues.
