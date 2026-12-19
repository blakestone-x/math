# Exact exclusion of the five-mark one-forty-eighth shape sector

Use the five-mark family \(K_s\) and critical determinant \(\Delta(s)\) of batch 3920. An exact rational contact and determinant certificate gives \(\Delta(1/48)\ge1409/5000\). The two diagonal shape-transfer inequalities give
\[
\Delta(s)\ge7/25 \quad (109/13440\le s\le263/9600),
\qquad
\Delta(s)>7/25 \quad (109/13440<s<263/9600).
\]
This excludes any strictly better lattice in the indicated closed interval, not across the entire positive shape range.

## Geometry and complete finite coverage

Scale physical basis and body by 96: \(A=96B,\ Q=96K_{1/48}\). The vertices are \((\pm96,0,0),(0,0,\pm96)\), and \((\pm47,\pm96,\pm1)\) with independent signs in the last family. The physical \(|Y|=y\) section is the Minkowski sum of the axis-aligned rectangle of halfwidths \((1-s)y/2,sy/2\) and the diamond of radius \(1-y\), verifying this vertex set by linear interpolation. The eighteen facet normals, each with right side 9216, are
\[
(\pm96,\pm48,\pm96),\quad(\pm96,\pm49,0),\quad
(0,\pm95,\pm96),\quad(0,\pm96,0).
\]
Expansion of the two gauge maxima gives these normals, and the incident vertex sets verify sixteen triangles and two supporting rectangles. The eight sign reflections preserve this fixed shape, but \(X,Z\) swap does not.

Use the Minkowski critical six-contact basis theorem of [Betke–Henk, Lemma 2.2](https://arxiv.org/pdf/math/9909172), with the two sets \(U_+,U_-\) and additional nonintrusion tests from the endpoint proof. No determinant cap is used. Every critical contact tuple passes the necessary projection tests for its three pair relations and in the difference type for the fourth relation summing the three oriented differences. The exact vertex projections, spatial sign reflections and unimodular contact-set relabelings leave 17,422 and 2,316 orbit representatives of the 829,536 plus and 416,832 minus raw tuples. The checker verifies raw orbit coverage and correct selected-facet signs under the action.

Every chart is determined by its facet equalities and adjacent inequalities; the contact columns imply boundedness. Exact integer elimination and rational active-set clipping handle rank drops and lower-dimensional polytopes. Extra nonintrusion tests are enforced simultaneously by considering all facet halfspace branches and deduplicating only identical complete vertex lists. The final census has 491 plus and 2,175 minus sectors of contact rank six; the original polynomial has 161,757 tested Bernstein triples with least raw coefficient \(33709425264/126943200995\).

For vertex matrices \(A_i=V_i/w_i,\ w_i>0\), the physical signed Bernstein coefficients are \(\epsilon T(V_i,V_j,V_k)/(6\cdot96^3w_iw_jw_k)\), with \(\epsilon\) the common determinant sign checked at the sector vertices. The symmetric trilinear form \(T\) sums the determinant over the six assignments of inputs to column slots. The normalization \(6\cdot96^3=5308416\) accounts both for polarization and physical scaling. Where the coefficient test fails, bisect a longest free-coordinate range at its exact rational midpoint and test both closed children by rational clipping. Every point of the parent is covered, including the midpoint face; each new vertex comes from the new active plane and enough old independent active planes. Branches that do not pass by the finite depth guard are errors. The exact check visits 7,656 nodes including roots, with 5,161 accepted leaves and maximum depth fifteen. Every accepted leaf has every coefficient at least \(1409/5000\), and trilinearity expands every actual determinant as a nonnegative weighted sum of those coefficients with weight one.

## Transfer and replay

The diagonal inclusions give \(\Delta(s_0)\ge(2-s_1)\Delta(s_1)/(2-s_0)\) and \(\Delta(s_1)\ge(1+s_0)\Delta(s_0)/(1+s_1)\) for \(s_0\le s_1\). The ratio of the anchor bound to \(7/25\) is \(1409/1400\). The lower comparison threshold is \(2-(95/48)(1409/1400)=109/13440\), and the upper threshold is \((49/48)(1409/1400)-1=263/9600\). Only non-strictness is asserted at those exact threshold endpoints; the interior comparisons are strict.

Run the standalone Node checker for exact small integer geometry and combinatorial indexing, followed by BigInt Gaussian elimination, active-set clipping and polarization. No formal verification, external refereeing or priority claim.


Reproduce with `node check-one-forty-eighth.cjs`.
