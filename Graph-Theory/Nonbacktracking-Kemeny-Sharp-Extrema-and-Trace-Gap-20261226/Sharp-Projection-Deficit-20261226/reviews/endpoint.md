# A local tree-variance inequality

All degrees are taken in the full suppressed core H, with loops counted twice. Every degree is at least 3. All edges mentioned below are in H unless explicitly described as original. Put \(w_d=1/2-1/d\) and \(r=w_d+w_e\) for link endpoints of degrees \(d,e\). Write \(p\) for the link's inclusion probability in a conductance spanning tree of H and \(q=1-p\). Write \(V\) for the contribution of its *original* path to the sum of tree variances \(\sum p_f(1-p_f)\). From the series decomposition, a direct link has \(V=pq\), a subdivided link has
\[
 V=pq+Kq^2,\qquad K=\frac{2w_dw_e}{r^2}\ge 3/8,
\]
and a loop has \(p=0,V=1/2\).

At each incidence let
\[
 y=\frac{1/r}{\sum_{f\ni i} 1/r_f},
 \qquad
 C_d(y)=\frac{w_d+1/2+3/40}{d}
 +\frac{d-3}{2d}\left(y-\frac1d\right)
 =\frac{23d+20}{40d^2}+\frac{d-3}{2d}y .
\]
Each loop counts twice in the denominator. Thus endpoint charges sum to \(w_d+1/2+3/40\) at a vertex. Since all other incidences have resistance \(\le w_d+1/2\) and \(r\ge w_d+1/6\),
\[
 0<y\le\frac{w_d+1/2}{w_d+1/2+(d-1)(w_d+1/6)}
 =\frac3{2d}\le\frac12.
\]
Consequently \(C_d(y)\le(53d-70)/(40d^2)\le89/360\) by monotonicity for \(d\ge3\).

**Bundle estimate.** For each bundle of \(m\) links between distinct vertices, with endpoint shares \(y,z\), the total of \(V+p/2\) is at least \(m(C_d(y)+C_e(z))\). The following margins can be added per bundle.

* For a single subdivided link add \(3q^2/8\).
* For \(m=2\) add \(16/225\).
* For \(m=3\) add \(23/180\).
* For \(m\ge4\) add \(71(m-1)/480\).

For a loop the bound holds with margin \(1/180\) by the endpoint charge cap. A bridge has the same elementary margin, since \(V+p/2=1/2\).

**Single links.** Upon deleting the link the sets of edges incident to its endpoints are disjoint. Cauchy–Schwarz at the two endpoints gives alternative resistance at least \(r\,y/(1-y)+r\,z/(1-z)\). Including loop incidences in the denominators weakens this lower bound. Hence
\[
 p\ge P(y,z)=\frac{y+z-2yz}{1-yz}.
\]
Write \(F(p)=p(3/2-p)\). By concavity it suffices to test the lower bound and \(p=1\), the latter immediate. On \([0,1/2]^2\), \(F(P(y,z))\) is separately concave. Indeed its second derivative in \(y\) equals
\[
 \frac{2(1-z)^2}{(1-yz)^4}
 \left[z(3/2-2P)(1-yz)-(1-z)^2\right]\le0,
\]
since \(P\ge z\) makes the bracket at most
\(- (1-2z)(1-3z/2)\). Subtracting the affine charges preserves separate concavity. It suffices to test corners of the rectangle in which all other endpoint resistances lie between \(w_d+1/6\) and \(w_d+1/2\) and analogously at the other endpoint. The four checks are given below.

**Parallel links.** At least \(m-1\) are subdivided by simplicity. For all of them \(p\le 1/m\) by symmetry. The bundle benefit is bounded below by
\[
 mF(p)+(m-1)K(1-p)^2 .
\]
Its derivative divided by \(m\) is at least
\(3/2-2p-(1-1/m)(1-p)\ge 1/2-1/m^2>0\).
On removing the whole bundle the alternative resistance is at least
\[
 A=\frac{w_d+1/6}{d-m}+\frac{w_e+1/6}{e-m},
\]
taking \(+\infty\) for a zero denominator. This gives
\(p\ge A/(mA+r)\), with limit \(1/m\) if infinite.
For the endpoint charges use the maximum
\[
 y\le\frac{w_d+1/2}{m(w_d+1/2)+(d-m)r}
\]
and likewise at \(e\).

**Seven polynomial checks.** The accompanying endpoint_certificate.py uses only exact arithmetic in \(\mathbb Z[U,V,W]\). Here are formulas for reproducing the complete checks. Always order \(d\le e\) and put \(e=d+V\). For singles and \(m=2,3\) set \(d=3+U\). For \(m\ge4\) set \(m=4+W,d=m+U\). All three variables are nonnegative. Write
\[
 R=3(de-d-e),\quad L_s=(sd-3)e,\quad M_j=(je-3)d .
\]
These are \(3de\) times \(r\) and the other resistances at the two endpoints, respectively. For a single take \(s,j\) independently in \(\{2,3\}\). For parallel endpoints take \(s=j=3\) in the charges and \(s=j=2\) in the lower probability. Put
\[
 D=mL_s+(d-m)R,\quad
 x=(23d+20)D+20d(d-3)L_s,\quad X=40d^2 D,
\]
so the charge at that endpoint is \(x/X\). Define \(y'/Y\) by exchanging \(d,e\) and \(s,j\).
For the lower probability use
\[
 a=L_s(e-m)+M_j(d-m),\quad b=ma+(d-m)(e-m)R,\quad p_{\min}=a/b.
\]
The case \(d=e=m\) follows by continuity along \(d=e\downarrow m\).
For desired bundle margin \(\delta\), the required nonnegative polynomial after clearing denominators is
\[
 XY\left[ma(3b-2a)R^2+(m-1)9de(d-2)(e-2)(b-a)^2\right]
 -2b^2R^2\left[m(xY+y'X)+\delta XY\right].
\]
Multiply by the positive denominator of \(\delta\). For the four single-link checks put \(\delta=0\), and cancel \(R^2\). The resulting polynomials have no negative coefficients. The four singles each have 135 positive coefficients of maximum total degree 17. The double has 209 of maximum degree 22, the triple has 204 of maximum degree 22 and the remaining case has 2151 of maximum degree 23.
