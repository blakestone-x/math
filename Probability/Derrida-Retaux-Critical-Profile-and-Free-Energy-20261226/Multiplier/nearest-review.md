# Independent review of nearest lattice singularities

26 December 2026. I tried to falsify the statement before reading nearest.tex. I found no gap, including for the full statement allowing a nearest target which is a zero. My review concerns fixed rational generating functions with positive lattice deduction. The constants may depend on that law.

## Main obstruction and independent derivation

A repeated zero of the rational function \(A\) can create a neighborhood of bounded trajectories. The exact preimage of that zero need not itself realize the smallest height of any singularity. A distinct concern is that an event much later might approach the real line more closely than the competing pole. To compare two equal-angle targets one needs resolution below order \(M^{-2}\), where \(M=\log m\).

As in the proof of the two radius limits, a sequence of events with bounded \(M|\Im t|\) can be translated to \(t=t_0+w/M\) with bounded \(w\). Otherwise a limit of the fractional phase and the escape estimates in that proof rule it out. Use the approximation in the proposition on individual hits, at the crossing time, with \(N=\lfloor t_0\rfloor\). In this window \(X_m(t)/\lambda\) stays bounded above and away from zero, and the ratio of the preceding abscissa to this one tends to zero. For a later event to occur, \(m|A(\beta+X_m(t)/\lambda)|\) has to remain bounded by a fixed constant. Otherwise the very next step has modulus above an arbitrarily large fixed multiple of \(\lambda\) with small preceding ratio and regular escape is automatic. On that compact annulus such a bound puts the argument within \(O(m^{-1/r})\) of a zero of order \(r\). At poles a punctured neighborhood already escapes. This explains why clusters near zeros cannot displace a competing nearest pole by \(M^{-2}\).

Write \(\gamma>0\) for an upper lift of the argument of \(\xi\). In the chart centered at \(\phi_m=t_0-N\), the logarithmic equation for an event reads
\[
 G(t-N)=G(\phi_m)+q^{-N}\big(\log|\xi|+i\gamma+O(m^{-\eta})\big).
\]
The approximation of \(X_m(t)\) with a relative error bounded by a negative power is essential here. The shift by \(\beta=O(1/\lambda)\) can be included in that error. Taylor inversion gives
\[
 \Im t=
 \frac{\gamma}{q^N G'(\phi_m)}
 -\frac{\gamma G''(\phi_m)\log|\xi|}{q^{2N}G'(\phi_m)^3}
 +O(q^{-3N}).
\]
Thus the upper lift with smallest argument wins, and among ties the largest modulus wins. For negative real targets the lifts \(\pi,-\pi\) account for the conjugate pair. There is only one point of a given modulus and a given upper argument. Maximality is taken over all tied targets, including zeros.

## Checks on the manuscript

* The lower bound for \(G''\) really is available. Strict convexity alone would be insufficient. The convexity proof in large.tex bounds \(q^{-j}(\log X_\infty(s+j))''\) below by a positive constant on compact intervals. Subtracting a fixed small quadratic and passing to the limit gives the claimed bound after using analyticity.
* The inverse branch at \(L=\log(\lambda/\ell)\) has the asserted disk and derivative bounds. Scale by \(q^{-N}\) into a compact subinterval of the positive axis. Small inverse disks exist with uniform radius there by compactness and \(G'>0\). The additive shift of the inverse has no effect on the bounds for derivatives. In particular \(V''=-G''(V)/(G'(V))^3\) has negative sign, uniformly of order \(L^{-2}\).
* The disk margin in the proposition on individual hits may be chosen uniformly by compactness of the limiting phases, including the two representatives 0 and 1. In a fixed such neighborhood the same positive exponent works for all large \(m\) there. The finite set of bounded argument lifts gives the asserted separation. Taking closures preserves the localization for each fixed \(m\).
* If a point on the boundary of the strip of minimal height is outside the closure of the events, then so is its conjugate. These are the only possible contacts of the corresponding closed real-centered disk. Compactness enlarges the disk, so such a point cannot be a singularity of the real germ.
* Around a winning pole the target disk can have fixed radius in the image plane. The time disk of radius \(c/M\) maps inside it for small \(c\). Simplicity and separation of the grid give exactly one pole encounter there. Other parameters in the disk escape. The local product defining energy has a holomorphic factor tending to one on approach to the pole, as proved in hit-density.tex. Its identification with the real germ inside the strip follows from the disk escape proof in radius.tex.
* Boundary disks can be taken small enough to avoid overlap of opposite boundary lines. Overlaps on one line meet the open strip. A finite cover of a period therefore gives uniform extra width for each fixed \(m\). With the Fourier convention \(e^{-2\pi i r t}\), downward translation gives \(-2\pi i\) times the residue at the lower pole. A principal coefficient \(a_{-b}\ne0\) yields leading polynomial coefficient \(-2\pi i\,a_{-b}(-2\pi i)^{b-1}/(b-1)!\). This verifies the degree and eventual nonvanishing with no inference about uniform frequency thresholds as \(m\) varies.
* For a finite positive lattice law with only real generating zeros, all nonzero zeros are negative. Their images \(dv/(1-v)\) lie strictly between \(-d\) and zero. The top degree term gives a genuine pole at \(-d\), so it wins even with multiple negative real roots.

This is a mathematical review of the proof and the cited estimates. It is not a formal verification.
