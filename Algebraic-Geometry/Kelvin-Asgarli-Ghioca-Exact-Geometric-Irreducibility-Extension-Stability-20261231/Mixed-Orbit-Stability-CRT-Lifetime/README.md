# Mixed Galois orbits improve extension stability

Companion to the audited exact orbit-capacity theorem at immutable commit d60043c800753abcbe2de10765ac9143b62c95cf.

For generic Frobenius-stable point sets of total size m=binom(n+d−1,n), with original orbit degrees a_i, all hypersurfaces in the point-evaluation space remain geometrically irreducible over F_{q^s} precisely when each shortened orbit a_i/gcd(a_i,s) exceeds n, for d≥3 outside the plane cubic and quartic exceptions. The exact first-failure index is therefore the minimum over orbit degrees of a_i divided by its largest divisor ≤n.

For each fixed n≥3 and infinitely many d, an elementary CRT choice of two orbits gives lifetime near m/2, strictly exceeding m/3, which is an unconditional upper bound for every same-size single-orbit construction in those cases. These mixed sets attain the source maximum dimension over sufficiently large finite fields. No global optimum among arbitrary linear spaces is claimed.

An alternate plane quartic maximum construction uses orbit list (3,7); no six-point Frobenius-stable plane cubic evaluation system can be good. The original maximal-dimensional source results are credited.

See [proof PDF](paper.pdf), paper.tex and [verification](VERIFICATION.md). All claims are analytic; priority and external validation remain provisional.
