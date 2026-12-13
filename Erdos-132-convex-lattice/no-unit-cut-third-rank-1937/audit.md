Independent internal audit, Left — 1937, PASS within stated scope
general_132_persistent_2125/nocut_v1
6793de2ca02ab3921e5e3dff583c04a356ca7147433c78c298c95e90288c7dee  theorem.md
2ebf0206b86260ecf94b2a41949f9848156949c676832f439a77e5e71c40aeab  finite.md
ccba41cb9f248ef4a74f2d01be7f6b4c72aada8e161c2d8cd2a27a4bd8f7f301  verify.py
97ccfb6be34689efc6c3bee2c0988de290cc53618fb35c321c343a01103a5434  replay.txt

Cold python3 -B verify.py matched replay.txt byte for byte. Checked the
analytic derivation without using the classification imports:

* A diameter endpoint sees the whole set inside one open semicircle.
  Hence on an equal-radius fan any intermediate target has strictly smaller
  distance to any non-origin witness than some endpoint target. Diametral
  witnesses in A or unit witnesses of B apply exactly at the asserted radii.
  This gives the active and B-target bounds independently.
* For multiple contacts, the negative polygon-normal argument works without
  assuming full disk survival. The small sectors from one tight list are
  disjoint, and their negatives strictly expose that point in K_R, ensuring
  disjointness across lists. Surviving but unselected centers and triple
  contacts do not invalidate (2). Multiple contacts are extreme at each
  support. Every d-pair in F uses only extreme B or I by no unit cut;
  use the diameter bound on this union, not on B alone. At j=a all
  multiple contacts in K_1 are occupied, and no smooth arc can maximize
  distance because its antipodal direction is excluded. Thus the stronger
  L=a branch is valid. The compactness argument has interior because F
  has two distinct points. The planar diameter lift is monotone: if
  u<u'<v' <v disjoint diameters would fail crossing, while identical
  endpoints do not produce a strict decrease. A full period increases
  both coordinate totals by k each.
* Summing gives both displayed coarse bounds; at a=4, h≥2 and i≥2
  imply e=3,j=4,i=2 or e=4. The latter is a square by cyclic order and
  equal diagonals of the four-sided rhombus; its normalized polygon has
  K_1 radius (sqrt(3)−1)/2 with equality only at four axis junctions.
  Three such sites include an opposite pair and leave at most two
  diameter ties inside F. The i≤1 and e=3 branches give 19. Thus the
  four-endpoint result for n≥19 requires no finite classifications.

Optional small bridge: PASS conditional on the stated classifications,
not a fresh verification of the upstream computer certificates. Checked
the Amit–Claude v3 source https://hexagonmath.org/pdf/2610.00534v3
Theorems 1,16,22 (including paragraph after proof),28 for the used counts,
coordinates and extension from lattice 14-sets to E1,E2,F. The smaller
orders rely on the stated Erdős–Fishburn classification as an import; its
original DOI PDF was not accessible in this check. Spectral distinctness
of the listed examples suffices for exhaustion once the counts are taken.
The deletion of two endpoints leaves a nondiameter pair plus all isolates,
and restores at most 3+3+1 extra pairs of square 13 by the 84-triple test
and the short-sector clique obstruction. In the R15 case each new point
must induce seven reflected pairs and a singleton. The singleton must lie
on its center line, and the x<0 range/sum and x>0 geometric-progression
obstructions have the asserted signs. No arbitrary q≥1 or general four
endpoint classification beyond these hypotheses is inferred.
