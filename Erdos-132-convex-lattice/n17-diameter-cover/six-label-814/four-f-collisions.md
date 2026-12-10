# The four six-label collisions of the five-step chord are excluded

Within the same 15-hull, ten-diameter-edge, one-tree isolated-path case, suppose the asymmetric six-star chain has exactly six distinct nondiametral lengths, and that its five-step length \(f\) equals one of \(a,b,R=\lambda a,S=\lambda b\), with \(u>v\). None of these four strata can occur. We do not assume anything about the separate cases where the chain has at most five distinct lengths.

Let \(h=(u+v)/2,\ k=(u-v)/2\), \(c=\cos h,\ s=\sin h,\ \lambda=2c,\ F=\lambda(\lambda^2-1)\). Then \(ab=2(\cos k-c)\),
\[
 f^2=1-2F(\cos k-c),\quad a^2=2-2c\cos k+2s\sin k,\quad b^2=2-2c\cos k-2s\sin k.
\]
In \(f^2=\eta(2-2c\cos k+\varepsilon 2s\sin k)\), the four choices \((\eta,\varepsilon)=(1,+1),(1,-1),(\lambda^2,+1),(\lambda^2,-1)\) give the named collisions. Put \(A=2\eta c-2F,\ B=-2\eta\varepsilon s,\ C=2\eta-1-2Fc\). The equation \(A\cos k+B\sin k=C\) is equivalent, for \(K=\tan(k/2)\), to
\[
                   (A+C)K^2-2BK+C-A=0.
\]
All coefficients are rational functions of \(H=\tan(h/2)\). For each admissible pair,
\[
 0\le K\le H,\quad x=\tan(u/2)=(H+K)/(1-HK),\quad
 y=\tan(v/2)=(H-K)/(1+HK).
\]
The six distinct old lengths are \(1,a,b,t,R,S\) on every one of these charts.

The endpoint cut \(1/1024<H<1/2\) is safe. Indeed \(t^2-a^2=1-2\cos v+2\cos(u+v)\) by elementary cosine expansion; \(a<1,\ t\ge a,\ v<\pi/3\) imply \(\cos(u+v)>0\). Thus \(h<\pi/4\) and \(H<\tan(\pi/8)<1/2\). For \(H\le1/1024\), \(0\le K\le H\) gives \(x\le2H/(1-H^2)<3H\), \(y\le H\); all two- and four-step lengths are at most \(12H\). But \(ab<12H^2\) and \(f^2=1-Fab>1-72H^2>1/4\), so \(f\) is greater than each. This endpoint proof does not use the prior seven-distinct-angle facet.

For each outer interval of \(H\), bisect the entire inner range \(0\le K\le\sup H\); discard a subinterval only when the Horner enclosure for the quadratic does not meet zero. If the inner width is at most the outer interval's original width, transform the box to \(x,y\) and apply the six-old-label anchor, circumcenter and seven-clique checker exactly as in the [previous side-collision proof](../unequal-collisions-813/six-side.md). Negative \(y\) values are trimmed by \(y\ge0\); \(x>3/5\) is impossible since \(u<\pi/3\). If any inner sub-box cannot be eliminated, subdivide the outer interval and restart its inner cover (the early return never discards the unexamined possibilities). Sorted multiscale gaps and safe chained products are treated as in the [\(R=1\) proof](R-equals-d.md). The padded binary64-to-dyadic bounds at precision \(2^{-30}\) retain interval coincidences, multiple roots and zero leading coefficients; no numerical root choice, division by a polynomial leading coefficient, or assumption of a smooth chart is used. All closure and clique implications are necessary-condition tests.

Outer interval counts, unresolved intervals, and deepest undecided levels, in order:
\[
 (276,0,7),\qquad(312,0,7),\qquad(2616,0,14),\qquad(670,0,7).
\]
These count outer recursion nodes, not algebraic roots or physical sets; the inner interval tests are additional. The run throws on any unresolved region or unexpected total.

[Checker](verify_four_f.cjs) · [Exact replay](four-f.out).
