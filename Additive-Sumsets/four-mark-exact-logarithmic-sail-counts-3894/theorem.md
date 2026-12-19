# Exact compressed sail counts for four-mark toric intervals

December 19, 2026 UTC. Independently internally audited. Let \(0<p<q<b\), \(\gcd(p,q,b)=1\). The ordinary minimal generator count \(G_b\) of the projective monomial curve with marks \(0,p,q,b\) can be computed in \(O(\log b)\) exact integer arithmetic operations by the angular scan below (or \(O(\log^2 b)\) with the simpler pairwise block checks), even when some sail has \(\Theta(b)\) points. More generally the same construction applies in fixed codimension two with a fixed number of reduced Gale rays and bounded input bits, if duplicate rays are removed and consecutive cones are pointed. This result does **not** prove the all-degree median conjecture or supply a practical numerical Hecke cutoff.

## Rays and exact generator count

Put \(j=\gcd(q,b)\), \(m=b/j\), \(h\equiv-p(q/j)^{-1}\pmod m\), \(0\le h<m\), and \(c=(pj+qh)/b\). The active-coordinate congruence lattice has basis \((j,h),(0,m)\): both satisfy the congruence and their determinant equals the congruence index \(b\). Lift to four coordinates by \(T(z)=(-(1-p/b)z_1-(1-q/b)z_2,z_1,z_2,-(p/b)z_1-(q/b)z_2)\). Rotate the four rows by 90 degrees and take primitive rays. In counterclockwise order before primitive scaling these are
\[
(m-q/j,-j-h+c),\quad(q/j,-c),\quad(0,j),\quad(-m,h).
\]
The four successive determinants are \(q-p,q,b,b-p\) respectively. These are indeed cyclically ordered: the third points vertically up, the fourth points left with nonnegative ordinate, the second points right with nonpositive ordinate, and the positive determinant from first to second orders the first two right-half-plane rays. Thus each successive angle is strictly between zero and pi. Each primitive determinant is positive and at most \(b\).

Form the Hilbert basis of each two-ray cone, keeping its initial boundary and dropping its terminal boundary. Their union \(S\) has no repeated points. By Peeva–Sturmfels (Theorem 3.7, https://doi.org/10.1007/PL00004645), as stated in Sullivant (Theorem 2.3, https://arxiv.org/abs/1610.07476), the antipodal pairs in \(S\) index indispensable binomials, and supply a generating set in the non-complete-intersection case. The ideal is homogeneous and saturated of height two. If it is a complete intersection it needs two minimal generators, so the number of indispensable binomials is then at most two. Consequently the robust exact formula is
\[
G_b=\max\!\left(2,\frac12|S\cap(-S)|\right).
\]
It makes no assumption that the antipodal count itself is always two in complete intersections.

## AP block compression

For primitive \(U,V\) with \(D_0=\det(U,V)>0\), choose \(W\) with \(\det(U,W)=1\) using an extended gcd, then add a multiple of \(U\) so \(E=\det(W,V)\) is in \([0,D_0)\). The ordinary negative-continued-fraction sail recurrence, for consecutive points \(P,W\) with \(D=\det(P,V)>E>0\), uses \(k=\lceil D/E\rceil\) and updates
\[
(P,W;D,E)\longmapsto(W,kW-P;E,kE-D).
\]
The consecutive determinants are one. Each new point lies between its predecessor and \(V\) since in coordinates relative to the predecessor and \(V\) it is the combination with coefficients \(E_{\mathrm{new}}/E\) and \(1/E\). On termination, \(W=V\) by primitivity and the determinant-one condition. For completeness, each adjacent pair defines a linear form equal to one there. Propagating that form in both directions by the recurrence, with all \(k\ge2\), shows it is at least one on every ray in the list. Each lattice point in the cone is in a unimodular cone on such a pair, hence decomposes as a nonnegative integer combination. The linear form proves that no drawn ray is decomposable. Thus this is exactly the Hilbert basis.

Record \(U\) as a singleton and do not record \(V\). For \(k\ge3\) record \(W\) as a singleton and take the ordinary step. For \(k=2\), put \(\Delta=D-E>0\) and \(L=\lfloor E/\Delta\rfloor\). The next \(L\) steps all have \(k=2\) and the next point after them is not to be recorded by this block. Record the block
\[
W,\ W+(W-P),\ldots,W+(L-1)(W-P).
\]
Indeed the \(k=2\) condition is \(\Delta\le E\), and each such step decreases both determinants by \(\Delta\), preserving \(\Delta\). The state jumps to \((W+(L-1)(W-P),W+L(W-P); E-(L-1)\Delta,E-L\Delta)\). If \(E-L\Delta=0\) the newly acquired terminal point is correctly omitted. Every \(k\ge3\) step more than halves the preceding determinant, and two \(k=2\) blocks cannot be directly consecutive. The number of block operations is therefore \(O(1+\log D_0)=O(\log b)\). A non-singleton step \(W-P\) is primitive because its determinant with \(P\) is one. Initial ray coordinates are \(O(b)\) and all subsequent rays are in the triangle \(\operatorname{conv}(0,U,V)\): each successive combination has coefficient sum \((E_{\mathrm{new}}+1)/E\le1\). Thus all coordinates and block lengths have \(O(\log b)\) bits, as do products needed for the final count.

## Exact block intersections

For blocks \(P+iU\) (\(0\le i<M\)) and \(Q+jV\) (\(0\le j<N\)), singleton cases are a determinant and index test. Otherwise if \(\det(U,V)\ne0\), test whether
\[
 i=\det(Q-P,V)/\det(U,V),\qquad j=\det(Q-P,U)/\det(U,V)
\]
are integers in range. For parallel directions first test whether the lines coincide. If so, their primitive steps equal up to sign; test index alignment and count the integer overlap of the two closed index intervals. Sum intersections between every block of \(S\) and every negated block of \(S\). Because blocks within each list are disjoint, this gives exactly \(|S\cap(-S)|\), not an upper bound. The direct method uses \(O(\log^2 b)\) operations and \(O(\log b)\) stored blocks of \(O(\log b)\)-bit coordinates. This is a count, not enumeration of an exponentially large set of actual generators. One can also use a linear angular merge instead of all pairs: each block has a closed circular angular interval with disjoint intervals inside each list. Split a seam-crossing block once by its monotone angular order (using binary search or solving the affine sign inequality). Then scan both interval lists, advancing the list whose right endpoint comes first after testing each overlap. Each advancement settles at least one block, for \(O(\log b)\) additional arithmetic operations, yielding an \(O(\log b)\) arithmetic implementation: at most one block in each list needs the binary-search split, costing at most \(O(\log b)\) exact steps. This is an arithmetic-operation bound on \(O(\log b)\)-bit integers, not a bound of \(O(\log b)\) bit operations.

Credits: negative continued fractions and two-dimensional Hilbert sails are classical; the codimension-two criterion above is prior art. The contribution here is bulk compression and exact checking of antipodal intersections, with fixed-bit-size control and the complete-intersection safeguard. No novelty or external-reputation statement.

Run `node check-linear.cjs` to compare exact block merging, expanded sails, and independent fiber counts. The test also runs an exact 101-digit degree instance with only eight blocks. No arithmetic conjecture is asserted solved.
