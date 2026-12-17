# The ball strictly beats every nonround prolate spheroid at every volume share

17 December 2026. Author freeze v1.

**Theorem.** Let \(d\ge2\), and let \(I_\Omega(c)\) denote the minimum relative perimeter in \(\Omega\) of a set of volume \(c|\Omega|\). Let
\[
 \Omega_t=\{(x,y)\in\mathbb R\times\mathbb R^{d-1}:
       x^2/a^2+|y|^2/b^2<1\},\qquad a=e^t,\quad b=e^{-t/(d-1)} .
\]
For every \(t>0\) and \(0<c<1\), \(I_{\Omega_t}(c)<I_{B^d}(c)\). In particular the disk is the unique maximizer over area-preserving ellipses, up to isometries, at every prescribed share. In all dimensions the proof gives a single strictly decreasing explicit upper comparison, which is exact at the sphere. It does not assume the selected competitors minimize in the spheroid, or address non-prolate ellipsoids in dimensions above two.

## 1. Caps with exact volume and orthogonality

It suffices to use \(0<c\le1/2\), by complementation. Fix \(t\ge0\) and let \(0<\beta<\pi/2\). Put
\[
 w=b\sin\beta,\quad S=\sqrt{a^2\sin^2\beta+b^2\cos^2\beta},\quad
 C=a\sec\beta,\qquad R=S\tan\beta .
\]
The left graph of the sphere of radius \(R\) centered at \((C,0)\) is \(g_\beta(r)=C-\sqrt{R^2-r^2}\), \(0\le r\le w\). Indeed \(P:=C-a\cos\beta=a\sin^2\beta/\cos\beta>0\), and \(R^2=w^2+P^2\). At \(r=w\) the graph meets the ellipsoid at \((a\cos\beta,w)\) and has slope \(w/P=(b/a)\cot\beta\). The outward ellipsoid unit normal there has meridian components \((b\cos\beta,a\sin\beta)/S\), parallel to the tangent \((g_\beta'(w),1)\); hence the meeting is orthogonal. The competitor is the part between this graph and the right spheroid wall:
\[
 E_{t,\beta}=\{(x,y): |y|< w,\quad
       g_\beta(|y|)< x<a\sqrt{1-|y|^2/b^2}\}.
\]
The entire open graph is interior except its specified rim: \(g_\beta(r)\le g_\beta(w)=a\cos\beta\), while the right wall is strictly larger for \(r<w\). Also \(C^2-R^2=a^2+(a^2-b^2)\sin^2\beta>0\), so \(g_\beta(r)>0\), excluding any opposite-wall obstruction. Thus the spherical graph is precisely the relative boundary up to the rim of codimension two; no wall area is counted.

The caps strictly increase with \(\beta\). To verify this, \(C'>0\) and
\[
 \frac{R'}{C'}=
  \frac{1-q z^2}{\sqrt{1-(1+q)z+q z^2}},
 \qquad z=\cos^2\beta,\quad q=1-b^2/a^2\in[0,1),
\]
where primes are derivatives in \(\beta\). The positive numerator squared minus the denominator squared is \(z(1+q-3qz+q^2z^3)>0\): the bracket decreases in \(0\le z\le1\) with value \((1-q)^2>0\) at \(1\). Therefore \(R'>C'\) and
\(\partial_\beta g_\beta(r)=C'-RR'/\sqrt{R^2-r^2}<0\) for \(r\le w\). The radius \(w\) also grows. The volume integral in \(y\) has positive derivative in \(\beta\): the integrand vanishes at the outer rim and its interior derivative is \(-\partial_\beta g_\beta>0\). As \(\beta\downarrow0\), its support shrinks to zero. As \(\beta\uparrow\pi/2\), \(w\to b\), and for each fixed \(r<b\),
\[
 g_\beta(r)=\frac{C^2-R^2+r^2}{C+\sqrt{R^2-r^2}}\longrightarrow0 .
\]
Consequently the volume increases continuously from zero to half, with the latter limit justified by dominated convergence. For every strict share \(0<c<1/2\) there is a unique smooth \(\beta(t,c)\) giving the desired volume, by the positive derivative and the implicit function theorem.

## 2. Exact derivative at fixed volume

Write \(L(t,c)=P(E_{t,\beta(t,c)};\Omega_t)\). The ambient wall velocity for varying \(t\) is \(X(x,y)=(x,-y/(d-1))\); its divergence is zero, and total volume is constant. Let \(v\) be the interface normal velocity oriented outward from the cap. On the round interface this is the radial outward normal from \((C,0)\), because the cap lies on the interior side of the circle near its graph. Its scalar curvature in the first area variation is thus \((d-1)/R\). At the rim, the outward interface conormal is the outward ellipsoid normal \(n\), as the explicit meridian tangent above shows. Although the contact point may slide on the wall, its normal velocity component is \(X\cdot n\); the sliding tangential component makes no rim contribution. The ordinary first area and volume variations for these smooth surfaces, or the divergence and surface divergence formulas applied to this smooth moving cap, give
\[
 \partial_t L
   =\int_{\rm rim} X\cdot n+\frac{d-1}{R}\int_{\rm interface}v
   =\int_{\rm rim} X\cdot n-\frac{d-1}{R}\int_{\rm cap\ wall}X\cdot n .
\]
The second equality uses the volume held fixed. The rim has dimension \(d-2\) and area \(|\mathbb S^{d-2}|w^{d-2}\), with counting measure \(|\mathbb S^0|=2\) when \(d=2\). Direct substitution gives the rim flux
\[
 \int_{\rm rim}X\cdot n=
   |\mathbb S^{d-2}|\frac{\sin^{d-2}\beta}{S}
       \left(\cos^2\beta-\frac{\sin^2\beta}{d-1}\right),
\]
using \(ab^{d-1}=1\). For the wall parameter \((x,y)=(a\cos\theta,b\sin\theta\,\omega)\), \(0\le\theta\le\beta\), the speed in \(\theta\) is \(\sqrt{a^2\sin^2\theta+b^2\cos^2\theta}\), which cancels the corresponding normal denominator. Therefore
\[
 \int_{\rm cap\ wall}X\cdot n
   =|\mathbb S^{d-2}|\int_0^\beta
      \sin^{d-2}\theta
       \left(\cos^2\theta-\frac{\sin^2\theta}{d-1}\right)d\theta
   =\frac{|\mathbb S^{d-2}|}{d-1}\sin^{d-1}\beta\cos\beta .
\]
The last integral is an exact derivative. Substituting \(R=S\tan\beta\) now yields
\[
 \boxed{\displaystyle
 \partial_t L(t,c)=
    -\frac{|\mathbb S^{d-2}|}{(d-1)S}\sin^d\beta(t,c)<0.}
\]
The formula is valid without differentiating a choice of actual spheroid minimizers. At \(t=0\), the cap meets the unit sphere orthogonally and is a sharp minimizing ball cap by the classical Burago–Maz'ya relative isoperimetric classification. Thus for all strict lower-half shares and \(t>0\),
\[
 I_{\Omega_t}(c)\le L(t,c)<L(0,c)=I_{B^d}(c).
\]
At \(c=1/2\) use the exact plane section \(x=0\) of perimeter \(|B^{d-1}|b^{d-1}=|B^{d-1}|e^{-t}\), strictly smaller than the sharp equatorial ball section. Complementation supplies all upper-half shares. The planar statement for every area-preserving ellipse follows from reducing its two semiaxes to \(a\ge b\) with \(ab=1\) by a rigid motion. Homothety gives any common positive area or volume.

## Sources and scope

The ball cap classification is classical: Yu. D. Burago and V. A. Zalgaller, *Geometric Inequalities*, Springer (1988), Theorem 9.26, [monograph](https://doi.org/10.1007/978-3-662-07441-1), credited to Burago and Maz'ya; see also C. Xia and J. Zheng, [arXiv:2611.11728v1](https://arxiv.org/html/2611.11728v1), §1 and §3 (the latter for the disk). This geometric comparison is independent of the exact diffuse local ellipse result and does not claim a diffuse comparison or resolve the full convex-body conjecture of Bogoşel–Oudet. The all-convex planar half-share theorem is prior work of Esposito, Ferone, Kawohl, Nitsch and Trombetti. The proof here treats every share but only the stated spheroidal family. Literature check: 17 December 2026.
