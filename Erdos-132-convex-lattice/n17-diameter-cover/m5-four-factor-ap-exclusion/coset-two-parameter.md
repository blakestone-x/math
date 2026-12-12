# Two parameters suffice for the three-plus-two angular cosets

This is an analytic sharpening of the [four-factor angular projection theorem](../m5-four-factor-angular-geometry/README.md) for the N17 five-diameter matching. It applies only to its continuous three-plus-two coset family and reduces that family to **at most two parameters** up to similarity. It does not assert emptiness.

Use the co-rotating midpoint orbit form from that theorem, with common positive midpoint radius \(R\), two relative phases \(\psi_A,\psi_B\), and the angular translation \(\tau\) between cosets. For each coset its four within-coset nondiameter squared levels are
\[
 S_\pm(\psi)=3R^2+3/4\pm3R\cos\psi,\qquad
 C_\pm(\psi)=3R^2+1/4\pm\sqrt3\,R\sin\psi
\]
with unit diameter square one. Let \(K\) be the union of these values for the two cosets.

Each coset supplies at least three distinct values. If both sign pairs are distinct, a two-value union would identify the two sign-pair sets, contradicting their different sums. If the \(S\)-pair collapses, then \(\cos\psi=0\) and the only possible collision with the distinct \(C\)-pair requires \(R=1/(2\sqrt3)\), giving the forbidden same-ring value \(S=1\). If the \(C\)-pair collapses, then \(\sin\psi=0\) and its only possible collision with the distinct \(S\)-pair requires \(R=1/6\), giving the other same-ring value \(4/3>1\). Both sign pairs cannot collapse.

Every admissible \((R,\psi_A,\psi_B)\) with \(|K|\le7\) satisfies a genuine collision among the eight displayed functions, so these base variables have dimension at most two. If \(|K|=3\) then both cosets separately have a collision; for each fixed \(R>0\), each such equation gives finitely many phases (all phase-difference sinusoidal functions are nonconstant, or equations for a zero sine or cosine). Thus this case has base dimension at most one, and at most two with arbitrary \(\tau\).

For the other cases fix \(R,\psi_A,\psi_B\). The endpoints of the first coset consist of two full equilateral orbits; those of the second consist of two two-point fragments of equilateral orbits. Between any orbit from the first and any from the second, all three cyclic offset-squares occur: already one point of the second has all three distances to the full first orbit. The three formulas have the form
\[
 r_A^2+r_B^2-2r_A r_B\cos(\tau+\kappa+2j\pi/3),\qquad j=0,1,2.
\]
Here both radii are positive, since a zero-radius orbit would repeat endpoints. For fixed base variables, each formula is nonconstant in \(\tau\); any equality within the triple or with a prescribed member of \(K\) occurs at only finitely many phases.

If \(|K|\ge5\), one such generic triple of three distinct values disjoint from \(K\) already gives at least eight nondiameters, impossible. Thus \(\tau\) is finite in each fixed base fiber. If \(|K|=4\), consider the cross triple from the two larger-radius orbits and the cross triple from the two smaller-radius orbits. Their sums are respectively three times the sums of the participating radius squares. Unless both cosets have equal radii within themselves, these sums differ, so two triples of three distinct values cannot coincide. If the two triples are both internally distinct and avoid \(K\), their union then has at least four new values, again impossible. Therefore \(\tau\) is finite in this base fiber too. In the double equal-radius exception, both \(\cos\psi_A\) and \(\cos\psi_B\) vanish, so the phases are discrete and the free \(R,\tau\) give at most two parameters directly.

The fixed-endpoint finite completion carries the same bound to full N17 configurations. No additional finite search is used here.
