# 1963 independent analytic review — FINAL PASS

loc1963/theorem.md SHA-256
a0865f70bf01caa004035ae8df065e716f6247db080270bad48d32c16b3ef2f6.
This is a nonauthor internal audit of both geometric theorems. I
checked the use of 1926 (including f=4), the acute part of 1899
and the following case details.

1. In (1), taking WB, WZ', WX, WC as appropriate gives
   cos α>0, cos(angle WBZ')>0 and cos(angle WBX)>0. For
   example 2 BW·BX cos(angle WBX)≥BX² since BW≥1≥WX.
   With the opposite-side orientation cos(α+θ)>0 and α+θ
   lies below 3π/2, so α+θ<π/2. Then γ+θ<π.
   Subtracting the squared lengths to Z' gives the displayed
   lower bound and the bracket is at least r when r≥x,
   since BZ'≤1≤CZ'. Equality would require r=x and
   θ=0, hence X=C. Swapping B,C and W,Z' is valid even
   with unequal BW,CZ'. For the inserted edge YT the two
   radii are YV=1, TU=D, the other distances TV,YU,UV
   are all at most one. For YQ use YU=1, QV=D and
   QU,YV,UV. The witnesses remain on the open inner side.
2. Exterior Y inserts strictly between T,Q. All retained active
   vertices still have strict diameter witnesses. Disjoint
   segments YU and QV must cross by the strict diagonal-sum
   bound D+1; likewise YV and TU. In cyclic order T,Q,U,V
   this puts Y in the intersection of arcs V-to-Q and T-to-U,
   exactly T-to-Q. It holds after deleting any other complete
   diameter pairs. Since TQ was an edge, this puts Y strictly
   outside its line on the outer side; it cannot be collinear.
3. For an exterior X the near-side edges and any tangent edge
   lose both endpoints by (1); all eligible directions are on
   the angularly ordered far chain. For an interior viewpoint
   the order is cyclic, and a viewpoint on an edge loses that
   edge. In the acute comparison, choose the nearest unit contact
   by angular deviation, so every intervening active site has
   actual distance at most d. Its unit radial witness contains
   X and Y by convexity along the mate segment. The acute
   comparison in 1899 bounds later rays without requiring the
   candidate endpoint Y to be a selected site or XY≤1. The
   enlarged-chain case needs T or Q to intervene, which follows
   from the insertion position and the two missed contacts.
4. For Y inside or on the active polygon, if H(X) contains U
   or V, the deleted cap has vertices within at most two active
   steps of that center, all at distances ≤d from it. It cannot
   remove the junction at distance one. Otherwise complete-pair
   deletion preserves TU,QV and an exterior Y for the reduced
   polygon would be strictly outside the unchanged side TQ.
   The convex-hull bound is strict because Y is not a retained
   vertex. The three lists in assertion 3 follow by opposite
   support intersection, and an open-arc maximum cannot be
   antipodal within the common strict half-plane.
5. On the open segment TQ the disks apart from U,V are strict.
   The U constraint excludes T and includes Q, and the V one
   includes T and excludes Q. If their interiors overlap, the
   two distinct chord ends are consequently on C_U and C_V
   respectively and are not the shared junction. The boundary
   path avoiding that junction contains the other arcs, including
   a radial point strictly in the active hull. Strict convexity
   separates the paths, so Y is on the open outer side of TQ.
   Conversely Y exterior lies in the added triangle, and a
   segment from Y to the interior radial witness passes through
   the open side TQ into the old polygon, strictly inside K
   except possibly at its ends. An equality-only contact with
   the side is not an interior intersection.
6. At δ=p both squared distances to M still lose TQ²/4>0
   below one, giving strict exteriority. The opposite statement
   uses the same nonzero UV. The bound UM,VM≤r places the
   full disk of radius 1−r at M in the unit lens of U,V.
   The outer projection argument for Z at UV rules out a smooth
   maximum on either lens arc: the step away from Z has a
   strictly negative projection toward the other center. Y
   is the strict farther corner since it is opposite Z across
   UV. Thus equality YZ=1 forces the unique maximizer to be
   the far radial point of the included disk. Both triangle
   inequalities through M must then be equalities with lengths
   r and 1−r, making U=V, a contradiction. This checks the
   stated strict >1 gap including the δ=p boundary.

No conclusion for the unmatched interior/exterior comparison
or for arbitrary unsupported sites follows from this local result
alone. No external peer review or formal verification is implied.
