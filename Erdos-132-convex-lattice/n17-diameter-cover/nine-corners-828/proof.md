# The remaining saturated nine-edge, two-component family: corners, turns, and the full-turn obstruction

Suppose a putative 17-point counterexample to Erdős #132 has a single nontrivial diameter component, a tree with \(m=9\) diameter edges \(D\), and \(c=2\) nonempty components of the graph of second-distance \(d\) pairs with both endpoints diameter-isolated. Normalize \(d=1\). Earlier saturation and the fourteen-hull result give precisely fourteen strict vertices in cyclic order
\[
 A_1,\ldots,A_5,\ X_1,X_2,\ B_1,\ldots,B_5,\ Y_1,Y_2.
\]
The only isolated chords are \(X_1Y_1,X_2Y_2\); these both have length 1. The mixed pairs \(X_1Y_2,X_2Y_1\) have third-largest length \(t<1\). The quartet is a cyclic isosceles trapezoid, allowing a rectangle, with coordinates, up to similarity,
\[
 X_1=(0,a/2),\ X_2=(0,-a/2),\
 Y_2=(h,b/2),\ Y_1=(h,-b/2),\
 t^2=1-ab,\quad h^2=1-(a+b)^2/4 .
\]
Both \(a,b>0\) are lengths below 1 and hence at most \(t\); \(h>0\). The vertical pairs are actual hull sides, so all other strict vertices have \(0<x<h\). The upper-bank vertices lie strictly above the \(X_1Y_2\) line and lower ones strictly below its reflected \(X_2Y_1\) line.

## The fourth-largest label pins four active endpoints

Each of the eight-vertex caps of an isolated spoke has that spoke as a longest side: every diameter edge crosses it. Any near-full span-six diagonal in this cap is either 1 or \(t\); if strictly below 1, Altman's descent gives six distinct lengths at most that diagonal, leaving only \(1,D\) above it. Likewise the upper cap \(Y_2,A_1,\dots,A_5,X_1\), and the corresponding lower cap \(X_2,B_1,\dots,B_5,Y_1\), have their mixed side as a side of maximum length \(t\). Indeed any \(D\)- or 1-pair must cross or meet *both* isolated spokes, because a pair disjoint from and on one side of a spoke cannot tie its maximal length within that cap. Upper A sites can therefore attain 1 to isolated hull ends only at \(X_2\) or \(Y_1\), neither of which lies in the upper cap. Pairs of A sites miss a spoke; the two isolated ends of the cap are in different components. The corresponding sides are interchanged for the lower cap.

Let \(s\) be the globally fourth-largest distance. From the span-five near-full descent in a seven-vertex \(t\)-cap and the span-six near-full descent in an eight-vertex 1-cap,
\[
 |A_1X_1|\in\{s,t\},\qquad |A_1X_2|\in\{t,1\}.
\]
The second is strictly larger than the first, because \(A_1\) lies above the upper chord. The option \((|A_1X_2|,|A_1X_1|)=(1,t)\) uniquely gives \(Y_2\) on the right of the vertical line through \(X_1,X_2\), contradicting distinctness. Thus \(|A_1X_1|=s\), and similarly the two near-full diagonals of **both** seven-caps equal \(s\). If \(R\in\{t,1\}\) is the far distance of \(A_1\), its coordinates are exactly
\[
 y_R=\frac{R^2-s^2}{2a},\qquad x_R=\sqrt{s^2-(y_R-a/2)^2}.
\]
Call this upper position \(P_R\). Reflect \(P_R\) about the horizontal axis for the two choices for \(B_5\). Interchanging left and right (including \(a,b\)) gives upper positions \(Q_R\) for \(A_5\) and reflected positions for \(B_1\). Nonreal or outside-strip choices are not eligible. These formulas are necessary without any presumed symmetry of the upper or lower active bank.

## At most six endpoint patterns

The cross-bank diameter cells in rows \(A_1,\ldots,A_5\), columns \(B_1,\ldots,B_5\), form a monotone path from \((1,1)\) to \((5,5)\) with one-index increments. Disjoint global diameters must cross, so the index cells are pairwise comparable; every row and column occurs. A monotone cell chain from its first to last cell must begin at \((1,1)\) and end at \((5,5)\) (otherwise row or column 1 or 5 is absent). Its nine cells use the total available coordinate increment 8, forcing every step to advance exactly one index. In particular \(|A_1B_1|=|A_5B_5|=D\).

Let \(\sigma\) denote horizontal reflection. For the available \(P_R,Q_S\) in the upper region, \(|P_R-\sigma Q_S|\) is strictly increasing when either available choice changes \(t\to1\) while the other stays fixed. To check the left side, parameterize \(P=X_1+s(\cos\phi,\sin\phi)\), with \(\cos\phi>0\). Larger \(R\) means larger \(\phi\) because the y-coordinate increases. With \(Q=(x_Q,y_Q)\), the squared distance derivative divided by \(2s\) is
\[
    x_Q\sin\phi+(a/2+y_Q)\cos\phi .
\]
Both eligible endpoints, and all intermediate angles, satisfy \(\tan\phi>(b-a)/(2h)>-a/(2h)\), by the upper chord condition and monotonicity of tangent. Since \(0<x_Q<h,\ y_Q>0\), the derivative is strictly positive. The right-side derivative is identical after reversing the x-axis and exchanging \(a,b\). If only one of the two positions is available, this comparison is not required.

Let the bits in order \(A_1,B_5,A_5,B_1\) mean far distance 1 (one) or \(t\) (zero). Call them \((i,j,k,l)\). The two equal diameters imply that \((i,l)\) and \((j,k)\) cannot be distinct comparable pairs. Only six patterns survive: \(i=j,\ k=l\) (four horizontally reflection-symmetric patterns), and \((1,0,1,0),(0,1,0,1)\). Thus the number \(e=i+j+k+l\) of far second-distance incidences is 0, 2, or 4; \(e=4\) forces both reflection symmetries \(A_1\leftrightarrow B_5,\ A_5\leftrightarrow B_1\) about the same horizontal line.

## Second-distance incidences within the fourteen-site core

For convex sites cyclically ordered in two banks, the cross-distance matrix in **ordinary, not squared, lengths** satisfies the strict diagonal-sum inequality for any two rows and columns:
\[
 M_{ij}+M_{kl}>M_{il}+M_{kj}\qquad(i<k,\ j<l).
\]
The two diagonals on the left cross, and the strict triangle inequalities at their intersection prove the assertion. In a row of the active five-by-five grid the entries strictly increase before their block of \(D\)'s and decrease after it. Indeed for \(j+1\) before the first diameter in row \(i\), column \(j+1\) has a \(D\) in an earlier row, and strict comparison with that row gives \(M_{i,j+1}>M_{ij}\). At the first diameter the claim is immediate. Apply the same argument backwards after the final diameter and symmetrically for columns.

An active-active cell at length 1 must therefore have an immediately neighboring \(D\) both in its row and in its column. The monotone diameter path includes these two neighboring cells, and the intervening cell joining them cannot be the 1-cell. Thus the 1-cell is the missing fourth corner of a turn of three consecutive path cells. Each turn contributes at most one such pair. Denote the number of turns by \(T\le7\).

Extend the cross matrix to row bank \(Y_2,A_1,\ldots,A_5,X_1\) and column bank \(X_2,B_1,\ldots,B_5,Y_1\). In its first row the distances to \(B_1,\ldots,B_5\) strictly decrease: for consecutive active columns use the lower active row with \(D\) in the earlier column. The last row behaves in reverse and analogously for the first and last columns. Thus the only isolated-endpoint/active 1-pairs are exactly the four far options above. With the two isolated spokes, at most \(2+e+T\) pairs at the second distance lie in the 14-site core. All remaining second-distance pairs connect one of the three nonextreme sites to an active hull site, since the isolated graph already consists of its two single edges. Hence at least \(16-e-T\) such nonextreme incidences are required.

## Conditional use of the separate ear-separation certificate

The [independently checked nonextreme-degree bound](../nine-edge-incidence-826/proof.md) \(\deg_d Z\le2\) on this 14-hull restricts those three sites to at most six incidences. **Use that bound only with its accompanying ear/ray certificate; it is not derived by the turn count.** It forces \(e+T\ge10\), so \(e=4,\ T\ge6\). All four endpoint far distances are therefore exactly 1, and the eight pinned hull sites are symmetric about the horizontal axis. For all 70 monotone paths with no degree restriction, the turn histogram is \(1:2,\ 2:6,\ 3:18,\ 4:18,\ 5:18,\ 6:6,\ 7:2\). Exactly eight labeled paths remain.

Even when \(T=7\), **not all seven turn cells can be 1**. In that event the alternating-turn diameter path gives an ordered simple chain \(V_0,\ldots,V_9\) through all ten active sites. Consecutive edges have length \(D\) and all seven three-edge displacements length 1 (they are the seven missing turn corners). Without loss the order is \(A_1,B_1,A_2,B_2,\dots,A_5,B_5\), or interchange the banks for the second path. Consecutive triples have the same strict orientation by the convex bank order. The equal-three-step identity of batch 803 forces consecutive directed turns to alternate \(\alpha,\beta\): comparing neighboring three-step chords gives \(\cos(\alpha_i+\alpha_{i+1}/2)=\cos(\alpha_{i+2}+\alpha_{i+1}/2)\). Unequal turns here would make \(\alpha_i+\alpha_{i+1}+\alpha_{i+2}=2\pi\), making two disjoint diameters parallel, though they must cross. Those angles are in \((0,\pi)\) after orientation, so \(0<\alpha+\beta<2\pi\). The two-step update is one fixed rotation of factor \(e^{i(\alpha+\beta)}\) on both even and odd sites: in complex coordinates \(V_{j+2}=H+e^{i(\alpha+\beta)}V_j\) for a common translation \(H\), since the step directions two apart differ by that rotation. Both five-site subsequences lie on concentric circles. The endpoint reflection from \(e=4\) makes \(|A_1A_5|=|B_1B_5|\), which are the first-to-last chords of these circles, with the same nonzero chord multiplier \(|1-e^{4i(\alpha+\beta)}|\) (zero would repeat distinct endpoints). Their radii are equal. All ten active sites would be cocircular, contradicting the earlier [at-most-seven-cocircular result](../eight-circle-reductions.md) for a 17-point counterexample.

Consequently \(T=6\) requires all six turn cells at 1, while \(T=7\) requires exactly six. The three nonextreme sites must each have two second-distance neighbors, and the second distance occurs exactly 18 times. The actual existence of the remaining nine-edge layouts is not claimed or excluded here.

In the [batch 826 enumeration](../nine-edge-incidence-826/replay.txt), keep exactly the row keyed by (10,4), because there are ten nongiven hull pairs of length 1 and all four far endpoints occur. This leaves exactly **20 relaxed labeled hull pair sets** (without quotienting by reflection), not 20 certified geometric realizations.
