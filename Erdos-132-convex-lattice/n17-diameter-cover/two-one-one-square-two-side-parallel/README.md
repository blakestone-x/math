# Four diameter edges with a square and two side-parallel additional diameters

**Scope.** In the 17-point Erdős–Pach problem, suppose the diameter occurs on exactly four disjoint edges; one midpoint is shared by two, whose four endpoints form a square. The other two diameters have distinct midpoints. If both other diameters are parallel to sides of this square, the configuration cannot be a counterexample. Moreover, even if only one of the other diameters is side-parallel, its center must lie on a square symmetry axis through the midpoint of a side. This does not exclude a square with two oblique additional diameters, or a square with just one side-parallel diameter centered on an axis.

Indeed, if every nondiameter distance has multiplicity at least 18, the 132 nondiameter pairs permit at most seven such distances. We work with the resulting palette of at most eight **squared** distance values.

## 1. A side-parallel diameter has axial center

Normalize square vertices to \((\pm1,\pm1)\), and write \(r=\sqrt2\); squared side and diameter values are 4 and 8. Rotate so a side-parallel additional diameter has endpoints \(P_\pm=(a\pm r,b)\), center \((a,b)\ne(0,0)\). Since its endpoints already have diameter mates and the diameter is a matching, every distance from them to a square vertex is strictly less than the diameter. The farthest square distance among the two endpoints gives
\[
 (r+|a|+1)^2+(1+|b|)^2<8.
\]
Hence \(|a|<1/4,\ |b|<1/2\): setting \(b=0\) gives \(|a|<\sqrt7-r-1<1/4\), and setting \(a=0\) gives \(|b|<\sqrt{5-2r}-1<1/2\). For example use \(r>11/8\) in both comparisons, squaring the positive sides. In particular the two endpoints are on opposite horizontal sides outside the square.

The squared distances to the four near square vertices (the two square corners on each endpoint's own side) are
\[
 (r-1\pm a)^2+(1\pm b)^2.
\]
The squared distances to the four far square vertices similarly use \(r+1\) instead of \(r-1\). The independent signs in each formula range over all four choices. Every near value is \(<4\), by \((r-1+|a|)^2+(1+|b|)^2<(3/4)^2+(3/2)^2<4\); every far value is \(>4\), since \(r+1-|a|>2\), and \(<8\) by the matching hypothesis. With \(ab\ne0\), each of these quartets is a base plus two independent nonzero signed summands. It has four distinct values unless its two middle values coincide, in which case it has three. Coincidence requires \(|b|=(r-1)|a|\) for the near quartet, versus \(|b|=(r+1)|a|\) for the far quartet. Both cannot hold. Thus if \(ab\ne0\), the two quartets together give at least seven distinct values plus 4 and 8, a contradiction. This proves the single-diameter claim.

## 2. Two side-parallel diameters: only two templates

Any two distinct disjoint diameter edges cross. For a diameter endpoint \(p\) with mate \(q\), the linear functional \(x\mapsto(p-q)\cdot(x-q)\) has unique maximum at \(p\) over the point set: Cauchy and \(|x-q|\le |p-q|\) give the bound, with equality only at \(p\). Thus all four endpoints of the disjoint edges are extreme and form a convex quadrilateral. If the diameter edges were opposite sides, at the intersection of the two diagonals the two strict triangle inequalities for these sides would make their total length strictly less than the sum of the diagonals. This is impossible since neither diagonal exceeds the diameter. The diameter edges must therefore be the crossing diagonals. In particular two disjoint side-parallel diameters must be perpendicular.

By §1 each center has a positive absolute axial shift \(t\), either longitudinal (along that diameter's orientation, \(0<t<1/4\)) or transverse (\(0<t<1/2\)). Set \(B_-=4-2r,\ B_+=4+2r\). Its two near and two far values respectively have forms
\[
 \begin{array}{c|c|c}
 &\text{near}&\text{far}\\ \hline
 \text{longitudinal} &B_-+t^2\pm2(r-1)t&B_++t^2\pm2(r+1)t\\
 \text{transverse} &B_-+t^2\pm2t&B_++t^2\pm2t .
 \end{array}
\]
In each pair the signs correspond to strictly above and below the relevant base. Within a fixed type each of the two branches is strictly monotone throughout its allowed shift range, because \(t<r-1\) in the longitudinal case and \(t<1\) in the transverse case. Therefore with the same type but unequal shift magnitudes there are no shared near or far values; then their two palettes alone exceed eight when 4 and 8 are included.

For different types let \(t\) be the longitudinal and \(u\) the transverse shift. Equality of an entire pair of near values (or of an entire pair of far values) would imply \(t=u\) by equality of the means, then unequal half-gaps \(2(r\mp1)t\) and \(2t\). Thus there can be at most one intersection in each of the near and far pairs. At least two total overlaps are needed, so both intersect. Equality for each type of value uses the same sign relative to its base. The equations are
\[
 t^2-u^2+2\varepsilon((r-1)t-u)=0,\qquad
 t^2-u^2+2\eta((r+1)t-u)=0.
\]
If \(\varepsilon=\eta\), subtraction forces \(t=0\). If \(\eta=-\varepsilon\), subtraction gives \(u=rt\), and the first equation gives \(t=-2\varepsilon\) or \(t=0\). Neither is admissible.

There remain equal shift magnitudes of the same type. Reflections arrange both axial signs positive independently, as the centers lie on different axes. The four cross-distance values between these two additional diameters are the following three levels, with the middle one occurring twice:
\[
 D=4+2t^2-4rt,\quad M=4+2t^2,\quad U=4+2t^2+4rt.
\]
For equal longitudinal shifts, \(D<4\) but \(D>5/2\), whereas the largest near value is \(<(3/4)^2+1\). Also \(4<M<U\) and \(U\) is below the smallest far value: their difference, far minus \(U\), is \(2r-t^2-(6r+2)t>r/2-9/16>0\). Hence \(D,M,U\) are three new levels on top of the four near/far values and 4 and 8, a contradiction.

For equal transverse shifts \(0<t<1/2\), we still have \(D<4<M<U<8\), and \(M\) lies below the smaller far value because \(2r-t^2-2t>0\). This forces at least one of \(D,U\) to be old if there are at most eight levels. The only possible collisions are \(D=B_-+t^2\pm2t\) and \(U=B_++t^2\pm2t\). They give
\[
 t^2-(4r\pm2)t+2r=0
 \quad\text{or}\quad
 t^2+(4r\mp2)t-2r=0 .
\]
Of these four equations, the down collision with coefficient \(4r-2\) is positive at \(t=1/2\) and decreasing throughout the interval, and the up collision with coefficient \(4r-2\) is negative there and increasing throughout. Neither has a root in the interval. The two remaining cases are
\[
 t^2+\epsilon(4r+2)t-\epsilon 2r=0,\qquad \epsilon\in\{1,-1\}.
\]
Each has exactly one root in \((0,1/2)\) by strict monotonicity and its endpoint signs, and they cannot have a common nonzero root by addition. In particular only one up/down collision holds in either case. With positive shifts the four extra endpoints are \((\pm r,t),(t,\pm r)\), giving the two finite templates used below. Both roots are below \(2/5\): the positive-sign polynomial is positive there and strictly increasing, and the negative-sign polynomial is negative there and strictly decreasing. The largest square-to-singleton distance squared is at most \((r+1)^2+(7/5)^2<8\), while the largest cross square \(U\) is at most \(4+8/25+8r/5<8\). The exact palette check below confirms distinct endpoints, so both templates actually realize the four-diameter matching.

## 3. Exact support replay: neither template admits any additional point

In each template work over the real number field \(\mathbb Q(r,t)\) with \(r^2=2\) and \(t^2=\epsilon(2r-(4r+2)t)\). The basis \(1,r,t,rt\) is independent. Indeed the quadratic discriminants over \(\mathbb Q(r)\) are \(36+24r\) for \(\epsilon=1\) and \(36+8r\) for \(\epsilon=-1\). The latter has rational norm \(1168=16\cdot73\), not a rational square. If \(36+24r=(a+br)^2\) with rational \(a,b\), then \(a^2+2b^2=36,\ ab=12\) imply \(a^2=12\) or \(24\), neither a rational square. Thus the formal coefficient equality checks are exact in each fixture without choosing a numerical embedding.

The verifier first builds the complete palette of the eight fixed endpoints; it has exactly eight squared levels in each template. Any additional point must use only these same levels and cannot use 8 to any fixed endpoint, because the four diameter edges are already accounted for. Assign its squared distances \(a,b,c,e\) to the square points \((1,1),(1,-1),(-1,1),(-1,-1)\), respectively, from the seven remaining levels. The only possible point has scaled coordinates
\[
 (8x,8y)=(e-a+c-b,\ e-a-c+b)
\]
by subtracting the squared-circle equations. The checker loops over all \(7^4\) assignments, checks all four square distances again, skips the eight fixed points themselves, then checks the four other fixed endpoints. Coordinates are kept with scale 8, hence squared lengths with scale 64; every operation is on four integer coefficients. Each fixture has just eight square-compatible assignments; all yield existing endpoints or fail the remaining tests. Thus there is **no additional point**, let alone nine more.

Run the companion JavaScript with Node and compare its two-line receipt. This result is confined to the square plus **both** side-parallel singleton diameters; no classification with only one such orientation is asserted here.
