2095 independent audit by left_0652: FINAL PASS
===============================================

general_132_persistent_2125/odd_v2 exact SHA-256:
theorem.md 3706af7010c52a0943d989dceff0267dd9d4f93581deb2be99ae480112d89de7
verify.py 76328673a77559a75df9a81281715730fd12a474430c7e1c230ce321368abf26
replay.txt 304d662473611a74d8882d267fae2862f97085134267573daa8251ec0892a736

Fresh python3 -IB verify.py matched replay exactly. My analytic checks:

* The two active offsets are forced by path alternation. At h=7,
  W and Z are still distinct from P,Q and both mates. Both lengths
  adjacent to a side occur on the strict mate scan. Reversing both
  vectors at the common mate gives exactly the stated inter-vertex
  turns; (1) follows from the quadrilateral, with p/D² capped by
  4(1−cos(π/h))cos(π/h). The angular range for C_T follows from
  the short cut, strict exposure of the two corner triangles and
  the closer X_V than X_U to P. For exceptional P the squared
  height bound uses H²−p/2−w²/4=(H+a)²/4. The half-lens forces
  bipartiteness if there were an inactive unit pair.
* Counting incidences in (2) guarantees an apex with a unit leg
  and actual corner, hence WX_T≤d. Its strict angle inequality is
  precisely (3) since 2Hw=p+w². The radial interpolation (4)
  gives the required strict comparison with p/D by
  D(D+1)(H−σ)−H(H+1)=(D−H)(H−p)>0. At diameter-separated apices
  each cosine error is σu²/(cosα+sqrt(1−D²u²)), and
  σ(u/v+v/u)≤σ(2/p+1)<sqrt(3). All cases are strict, including
  nonselected corners. Maximizers must be junction pairs because
  each support sees the fixed point and whole arc acutely from
  one common ray, with no antipode on that arc.
* In the shared-apex proof the angular Voronoi cell of the middle
  ray is exactly the short interval cited. If D>sqrt(2)r the lower
  bound on cosψ uses YU≥D−r in the correct direction. Intersecting
  the active >d lists leaves P,T,Q, so both shared legs are unit.
  With λ,γ as given, U tilts toward Q because λ_b>γ_b; subtracting
  (1) gives sin(γ_b−γ_c) times a strictly positive cosine. At b=c,
  expansion gives p=(2b²/r) cosλ_b (sqrt(D²−b²/4)−sqrt(r²−b²/4)).
  Since PQ²=4b²cos²λ_b≥3b² the stated ratio is <4/9,
  contradicting δ<p. No triple persists or first occurs even at r=d.
  Transversality thus preserves the positive arcs regardless of
  simultaneous failures, and yields the two consecutive contact cap.
* The inequality for active sides follows from strict decrease of
  (2−D)sqrt(1−1/(4D²)), and so every minimum pair at an active site
  goes to the narrow cone of one mate; the angle is strictly below
  30 degrees on each side. In the supported degree test the two
  extreme interval differences are π/2−β/2 and π/2−(θ−β)/2,
  both ≤π/3. Thus distinct support centers would exceed the diameter.
  Counting degrees gives the supported conclusion only; arbitrary
  unsupported sets receive the contraction and contact bounds but
  are not claimed resolved. No revisions needed.
