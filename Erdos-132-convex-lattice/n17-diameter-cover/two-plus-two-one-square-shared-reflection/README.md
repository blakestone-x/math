# A square and a rectangle with any common reflection direction cannot form a two-plus-two diameter matching

**Theorem.** Suppose eight planar points have exactly four disjoint diameter pairs. Suppose two diameter pairs have one common midpoint and form a square, and the other two pairs have a different common midpoint and form a nonsquare rectangle. If the centered square and centered rectangle have a reflection axis in a common direction, the eight points determine at least nine distances.

The reflection axes are only required to be parallel; no assumption places either center on a line of symmetry of the other rectangle. This strictly extends the one-square common-axis reflection subcases with aligned centers. It does not settle square-plus-rectangle configurations whose centered shapes have no common reflection direction. The arithmetic is exact in `verify.py` (Python 3 and SymPy).

## 1. Four relative angle descriptions

Normalize the diameter to 2. Put the square at \(A=((1,0),(0,1),(-1,0),(0,-1))\) and write the second vertex set as \(m+B\), where \(m\ne0\), \(B=(b_0,b_1,-b_0,-b_1)\), and the \(b_j\) are unit vectors. No direction of \(B\) agrees with a square diameter direction: two antipodal cross differences would then have mean squared norm \(|m|^2+4\). Therefore
\[
 b_0=(1-t^2,2t)/(1+t^2),\qquad t\in\mathbb R\setminus\{0,1,-1\}.
\]
The four square reflection lines have angles \(k\pi/4\) with the horizontal. Any reflection of a nonsquare rectangle in such a line, after centering both rectangles, must interchange the two unoriented diagonal directions. Indeed fixing each line would mean the lines are the reflection axis and its perpendicular, making a square. In complex notation this gives \(b_1=\pm i^k\overline{b_0}\). The signs are absorbed by adding 2 to \(k\) modulo 4. Thus \(k=0,1,2,3\) covers all possibilities, including when the shared direction makes a square-side axis or a square-diagonal axis. All four chart descriptions are allowed for every triple representative, so square symmetries and independent column relabelings cause no loss.

## 2. The same fourteen displacement pins

The [general mixed-circumcenter lemma](../two-plus-two-circumcenter-rank/README.md) shows that the sixteen centered cross differences \(d_{ij}=b_j-a_i\) are distinct and that \(-m\) is the circumcenter of some noncollinear mixed triple. Mixed excludes those with a common row or a common column. Acting by the eight square dihedral row permutations and the eight antipodal column relabelings reduces the 528 mixed triples to 14 representatives, as checked directly in the source. A row action changes only the square's coordinate orientation; the relative reflection direction hypothesis is invariant.

The checker writes \(D_i=(1+t^2)d_i\) and solves the two circle-difference equations for each triple, obtaining the candidate \(-m=(X,Y)/((1+t^2)K)\) with polynomial \(X,Y,K\). An identically collinear chart is unusable. The actual determinant is required nonzero. The code places the sixteen cross squares
\[
 \frac{|K D_i-(X,Y)|^2}{((1+t^2)K)^2}
\]
and the three old nondiameter squares \(2,2\pm2b_0\cdot b_1\) over their common positive denominator. The diameter 4 cannot occur among these nineteen values, so at most seven distinct numerators are permitted.

## 3. Exact specialization and strict bounds

For each of the 56 angle/pin charts, remove identical numerators and choose the first eight distinct forms. If the chart is not already identically forbidden, there are at least eight. Some difference must vanish, so its univariate rational factors cover the possible angles. Delete only factors forcing an excluded angle, a zero original determinant or displacement, parallel or perpendicular axes of \(B\), coincident endpoints, or an extra diameter. At every remaining irreducible factor use ordinary **univariate** rational-polynomial remainders to compute its exact nineteen-entry palette. Four factors with a real root and at most seven labels survive:
\[
 t^4\pm4t^3-6t^2\pm4t+1,qquad
 t^4-2t^2-\tfrac13,qquad t^4+6t^2-3 ,
\]
where the first two signs agree. The 56 charts yielded 676 first-factor incidences after initial walls, with two purely collinear charts and two identically forbidden charts. The verifier reads each surviving factor in its rational quotient field, isolates all real roots, and checks the strict cross radius bounds by exact interval sign refinement. No real occurrence has all cross radii strictly between 0 and 4. This excludes the proposed eight-point geometry.
