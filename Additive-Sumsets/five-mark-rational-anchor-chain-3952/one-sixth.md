# The upper five-mark shape sector starting at \(23/336\)

For the five-mark family \(K_s\), let \(\Delta(s)\) be its critical determinant. The exact one-sixth certificate proves \(\Delta(1/6)>59/200\). It follows that
\[
 \Delta(s)>7/25\qquad(23/336\le s\le11/48).
\]
This overlaps the previously certified sectors from \(s=1/3\) and \(s=1/2\), giving strict exclusion throughout \([23/336,1/2]\). The smaller positive parameters are not excluded by this theorem.

Use the scaled body \(12K_{1/6}\). Its vertices are \((\pm12,0,0),(0,0,\pm12)\), and \((\pm5,\pm12,\pm1)\), with independent signs in the last group. Its 18 normals with right-hand side 144 are \((\pm12,\pm6,\pm12),(\pm12,\pm7,0),(0,\pm11,\pm12),(0,\pm12,0)\), with independent signs. The same Minkowski-sum section argument identifies these as the complete vertices and facets. The checker is the one-third exact chart algorithm with these replacements, keeping only the eight continuing spatial reflections. Every critical contact basis is included regardless of determinant, the exact projected screening retains 829,536 plus and 416,832 minus raw tuples, and the signed contact and spatial orbit replay gives 17,422 plus and 2,316 minus representative charts. Rank drop and all simultaneous extra guards are handled by the active-set clipping already specified in the other two anchors.

The final census has 491 plus and 2,200 minus sectors. The 167,857 initial signed polarized coefficients have exact minimum \(132768/480029\), less than the desired threshold, so subdivision is essential. Apply longest-free-coordinate rational bisections with both closed children and inspect every affine leaf's signed cubic coefficients. The exact replay visits 5,253 cells, has 3,972 accepted leaves, and maximum depth 11. Over all accepted leaves it also records the smallest polarized coefficient exactly:
\[
 \frac{3229118947258705438400962273}
 {10946004512080636335369450000}>\frac{59}{200}.
\]
Every actual determinant is a convex combination of coefficients within a leaf, proving the strict inequality for the attained critical determinant. The checker uses a strict rational final comparison and errors rather than accepting unresolved sectors.

The two exact \(Y\)-rescaling bounds from the center theorem give the transfer window
\[
 \left[\,2-(2-1/6)\frac{59}{56},\quad(1+1/6)\frac{59}{56}-1\,\right]
   = [23/336,11/48].
\]
Both endpoints are strict by the anchor's strict bound. The previous one-third sector is strict for \(4/21<s<47/105\), and \(11/48>4/21\), so there is no gap. These fixed-shape computations and transfer inequalities are not a numerical scan of the family or a solution for all positive \(s\).

Reproduce with `node check-one-sixth.cjs`.
