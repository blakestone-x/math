# Audit of the moving-weight transition for costs d and 4d

The proposed extension holds with the height difference divided by \(d|B_n|\) in the odd chart, or with the normalized projection used in the table. A raw height difference has the extra factor \(d|B_n|\). I checked the change of variables, curvature sign and uniformity independently.

Put \(h=(p/(1-p))^{1/3}\), \(\chi=e^{i\pi/3}\), \(D_0=1-h+h^2\). With \(p_m=1/2-c/M\), \(h=1-4c/(3M)+O(M^{-2})\). The normalized pole-minus-conjugate gap before the rotation is \(\sqrt3(h-1)/(2D_0)=-2c/(\sqrt3 M)+O(M^{-2})\). The real part of \(\chi(-d-\bar\xi)/d\) is \(-1+O(M^{-1})\), so the rotated gap is the previous one minus \(\delta_m\) up to \(O(M^{-2})\).

Here \(\ell=1\), \(\lambda=(p_m/d)m(1+O(m^{-1}))\), \(L=\log\lambda=M+O(1)\), and \(\arg\xi=2\pi/3+O(M^{-1})\). Writing \(V=G^{-1}\) and \(C(t)=G(t)G''(t)/G'(t)^2\), we have
\[
 \frac{V''(L)}{V'(L)}=-\frac{C(V(L))}{L},\qquad
 V(L)-V(M)=O(M^{-1}).
\]
Since \(C\) is analytic and periodic, the rotation contributes
\[
 -M\delta_m=(2\pi/3)C(V(M))+O(M^{-1}).
\]
Both error bounds are uniform for \(c\) in compact sets.

Uniformity throughout the dynamics holds locally about \(p=1/2\). The least exponent is fixed, the leading coefficient \(p\) stays away from zero, and \(A(z)/z\) and its reciprocal are analytic with common bounds in a fixed disk about zero. The trial construction and finite continuations in the proof of the lattice grid estimate therefore have uniform bounds in \(\beta\), with the same limiting map \(1+x\), clock and \(G\). The real power comparisons up to \(\lambda\) have common constants by the same lower bound on \(p\). Thus the cutoff and phase arguments can be run on arbitrary sequences \(p_m\to1/2\), passing to a convergent phase in \([0,1]\). The limiting compact target sets consist of separated simple zeros and one pole of fixed order. On each fixed compact annulus away from these moving targets the rational functions are uniformly bounded away from zero. The winning upper angle is isolated by a uniform positive gap, and the strict disk margin at each limiting phase gives a common negative power error by a finite phase cover. This also controls \(h_0\) by a negative power of \(m\). No derivative in the varying parameter is needed.

The inverse branches throughout the alternating proof use fixed separated disks, lower bounds on the simple derivatives and the same common large-coordinate estimates. All are uniform on a small compact parameter interval. In particular the product of two consecutive limiting inverse derivatives is exactly positive real at every \(p_m\), and the relative errors sum to \(O(m^{-1})\) beyond the first branch, independently of depth. The event uncertainty is \(O(m^{-1/3})\) because every zero stays simple. The displacement of the limiting vertex is \(O(|B_n|/m)\). Thus after multiplication by \(M/(d|B_n|)\) all omitted terms are \(o(1)\), uniform over odd indices.

The resulting expression is
\[
 \frac{2\pi}{3} C(V(M))-\frac{2c}{\sqrt3}+o(1).
\]
Other alternatives have strictly positive margins when compared with the odd conjugate or the even original target at \(p=1/2\), and these persist nearby. On subsequences with strictly negative limiting expression the first odd pole wins over every event near the competing target. There is a unique simple encounter in its pole disk and all other points there escape, by the large-multiplier estimate. On subsequences with strictly positive limiting expression, the alternating choice wins at every depth by at least a fixed multiple of \(1/M\) in the normalized projection. The cone and sector arguments are for each such fixed \(m\), with opening allowed to depend on \(m\). This comparison makes no claim where the displayed leading expression approaches zero.

Finally \(C=1-(G/G')'\) and \(G/G'\) is periodic. If \(C\) were constant it would equal one, forcing \(G/G'\) constant and then \(G(t)=G(0)q^t\), which the lattice rigidity theorem excludes. Every prescribed phase \(s\) occurs at \(m_j=\exp(G(j+s))\). Therefore any \(c\) strictly inside the range of \(\pi C/\sqrt3\) gives both mechanisms on distinct sequences. The formula for the weights is to be taken for sufficiently large \(m\), or extended smoothly within \((0,1)\) below that range.
