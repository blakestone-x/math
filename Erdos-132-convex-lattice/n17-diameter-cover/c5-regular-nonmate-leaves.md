# Regular pentagon trunks: every off-axis leaf pair is dihedrally related

**Proposition.** Suppose a planar set with at most eight distances has a regular pentagon as its diameter trunk. Assume each off-trunk diameter endpoint is a leaf, and the two leaves in question attach at distinct trunk vertices. Then any two off-axis leaves are related by a dihedral motion of the core. This is a structural reduction, not in itself a bound on the number of points.

Normalize to unit circumradius. Let \(A_i\) be the regular pentagon, \(D=(5+\sqrt5)/2\) its squared diameter, and \(\lambda=\sqrt D\). By the [old-hit and axial leaf lemma](c5-regular-axial-leaves.md), off-core points have radius below one, and a diameter leaf cannot realize the other old squared value \(L\). An off-axis leaf has five distinct distances to the core (the equal-distance lines are precisely the axes), hence reveals four novel values besides its unit-normalized contact \(D\). Since at most six novel values are available, any two such leaves share at least two.

Let \(P,Q\) be such leaves, with contact anchors \(A_0,A_j\) and \(j=1,2\) after a core symmetry and choice of ordering. Choose two observably equal novel incidences, at anchors \((A_p,A_m)\) from \(P\) and \((A_q,A_n)\) from \(Q\). Subtraction of the two known contact norms gives the linear system
\[
 (A_0-A_p)\cdot P=(A_j-A_q)\cdot Q,\qquad
 (A_0-A_m)\cdot P=(A_j-A_n)\cdot Q.
\]
Both two-row matrices are invertible because the relevant three distinct core anchors are noncollinear. Thus \(Q=M P\) for a real linear map fixed by these choices. Exhaust all \(2\binom42(4\cdot3)=144\) ordered correspondences.

Parameterize \(P=A_0+\lambda(-\cos\psi,\sin\psi)\) at its contact, with signed \(t=\tan(\psi/2)\). The condition \(|P|<1\) gives \(\cos\psi>\lambda/2=\cos(\pi/10)\), so \(0<|t|<\tan(\pi/20)<4/25\). The outer bound follows from \(x=\pi/20<11/70\), \(\sin x\le x\), and \(\cos x\ge1-x^2/2\). In particular the factor of two in the half-angle range is retained. The physical numerator for \(P\) is \((1-\lambda+(1+\lambda)t^2,2\lambda t)\) over \(1+t^2\). Substitute \(Q=MP\) into \(|Q-A_j|^2=D\). This gives a quartic over the exact field \(\mathbb Q(\sin(\pi/5))\). The coefficient-field norm is constructed in two steps, first flipping \(\sin(\pi/5)\) and then conjugating its square (their two possible squares sum to \(5/4\)).

Twenty-four correspondences give an identically zero quartic; for each, the checker verifies \(M\) is orthogonal and \(MA_0=A_j\). Such a map is a dihedral motion of the core. For the other 120 correspondences there are 160 isolated real norm-root rows in the overinclusive interval \((-4/25,4/25)\). Forty are on the exact radius-one boundary: the norm of \(|P|^2-1\)'s numerator has exactly the two roots \(\pm\tan(\pi/20)\) in that interval, and the checker verifies common roots by a rational gcd within each isolating interval, not interval overlap alone. Among the other rows, 104 fail radius below one and 16 do not satisfy the required contact on the physical coefficient branch. No nonidentity correspondence survives.

**Replay.** `python c5-regular-nonmate-leaves.py | diff -u c5-regular-nonmate-leaves-replay.txt -`, Python 3 with SymPy 1.14.
