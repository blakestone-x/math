# Exact exclusion of the five-mark one-twelfth shape sector

Use the five-mark family \(K_s\) and critical determinant \(\Delta(s)\) of batch 3920. An exact rational contact and determinant certificate gives \(\Delta(1/12)\ge287/1000\). The two diagonal shape-transfer inequalities therefore give
\[
\Delta(s)\ge7/25 \quad (17/480\le s\le53/480),
\qquad
\Delta(s)>7/25 \quad (17/480<s<53/480).
\]
This rules out a strictly better lattice in the indicated closed interval. It does not determine \(\Delta(1/12)\) exactly or settle the full shape problem.

## Geometry and complete finite coverage

Scale physical basis and body by 24, writing \(A=24B\), \(Q=24K_{1/12}\). Its vertices are \((\pm24,0,0),(0,0,\pm24)\), and \((\pm11,\pm24,\pm1)\) with independent signs in the last family. Indeed at \(|Y|=y\) in physical units the section is the Minkowski sum of the axis-aligned rectangle of halfwidths \((1-s)y/2,sy/2\) and the diamond of radius \(1-y\). This is a linear Minkowski interpolation between the central diamond and either supporting rectangle. The eighteen facet normals, each with right side 576, are
\[
(\pm24,\pm12,\pm24),\quad(\pm24,\pm13,0),\quad
(0,\pm23,\pm24),\quad(0,\pm24,0).
\]
These are obtained by expanding the two maxima in the gauge. There are sixteen triangles and two supporting rectangles, checked by the incident vertex sets. The eight sign reflections preserve this fixed shape; \(X,Z\) swap does not.

Use Minkowski's critical six-contact basis theorem as stated by [Betke–Henk, Lemma 2.2](https://arxiv.org/pdf/math/9909172), with the contact sets from the [endpoint proof](../five-mark-endpoint-critical-determinant-3936/theorem.md). The extra guards are \((1,1,1)\) in the plus type and \((-1,1,1),(1,-1,1),(1,1,-1)\) in the minus type. There is no determinant cap. Every critical contact tuple is included: each contact in its chosen facet must pass the projection tests for the three pair relations; in the difference type the three oriented differences sum to zero, giving the fourth relation. Necessary projection intervals are calculated exactly from facet vertices. The two spatial/contact orbit enumerations retain 17,422 and 2,316 representatives of the 829,536 plus and 416,832 minus raw tuples. The spatial maps are the eight sign reflections; exact unimodular contact relabeling tests give twelve and forty-eight moves. Orientation and selected facet signs are transformed accordingly. The program checks orbit coverage.

Each chosen facet assignment is tested by all of its linear equalities and adjacent facet inequalities, using exact integer elimination and rational active-set clipping. Rank drops and lower-dimensional polytopes are included. The contact columns bound every feasible chart. All additional nonintrusions are enforced simultaneously by branching over all possible supporting-halfspace choices and deduplicating only identical vertex lists. The final census gives 491 plus sectors and 2,177 minus sectors, all of contact rank six; the original polynomial has 162,046 Bernstein triples and least raw coefficient \(5039556/18623675\).

For an oriented sector with vertex matrices \(A_i=V_i/w_i\) where \(w_i>0\), the physical signed Bernstein coefficients are
\[
\frac{\epsilon T(V_i,V_j,V_k)}{6\cdot24^3\,w_iw_jw_k}.
\]
Here \(T\) sums the determinant over the six permutations of which argument supplies each ordered column, and \(\epsilon\) is the common determinant sign checked at the sector's vertices. If a polytope does not pass the target coefficient lower bound, bisect along a longest free-coordinate range at its exact rational midpoint. Both closed children are clipped exactly; their union covers the parent, including its midpoint face. Their vertices arise either from surviving old vertices or intersections of the new equality with enough independent old active rows. Repeat only on failing children with finite depth guard. Every passing leaf has every coefficient at least \(287/1000\), hence this is a lower bound on the actual signed determinant throughout by trilinearity and convex weights. The exact replay visits 5,084 polytopes including roots, with 3,876 passing leaves and maximum depth ten; an unresolved leaf is an error. The normalization \(6\cdot24^3=82944\) accounts for the polarization factor and physical scale.

## Shape transfer and reproducibility

The proved diagonal inclusions give \(\Delta(s_0)\ge(2-s_1)\Delta(s_1)/(2-s_0)\) and \(\Delta(s_1)\ge(1+s_0)\Delta(s_0)/(1+s_1)\) for \(s_0\le s_1\). Set the appropriate anchor to \(1/12\) and compare \(287/1000\) with \(7/25\); their ratio is \(41/40\). The lower endpoint is \(2-(23/12)(41/40)=17/480\); the upper endpoint is \((13/12)(41/40)-1=53/480\). The lower bound at the endpoints is deliberately non-strict.

Run the Node checker accompanying this note. The geometry and combinatorial indexing use small integers, Gaussian elimination/active-set and determinant comparisons use BigInt. No formal verification, external peer review or novelty priority claim.


Reproduce with `node check-one-twelfth.cjs`.
