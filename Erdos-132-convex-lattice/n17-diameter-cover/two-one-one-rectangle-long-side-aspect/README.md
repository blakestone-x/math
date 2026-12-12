# A long-side-parallel singleton at an elongated diameter rectangle

**Theorem.** Suppose a \(17\)-point counterexample to Erdős–Pach #132 has exactly four disjoint diameter edges with midpoint partition \(2+1+1\). The paired midpoint gives a nonsquare rectangle. Normalize its vertices to \((\pm u,\pm v)\) with \(u^2+v^2=1,\ u>v>0\), so the diameter equals 2, and suppose one singleton diameter is parallel to a long rectangle side. Then:

1. Its center lies on a rectangle symmetry axis. The other singleton does not join the same pair of opposite long-direction ears, for **any \(u>v\)**.
2. If \(u/v\ge1+\sqrt2\), the configuration is impossible, including when the other singleton joins the perpendicular ears. Equality of the aspect bound is included.

This does not decide arbitrary aspect ratios below \(1+\sqrt2\) for a long-side-parallel singleton, nor singletons parallel only to a short side. It is separate from the square case and the midpoint \(2+2\) case.

## 1. Rectangle ears and palette bands

There are 132 nondiameter pairs after the four diameter pairs have been removed. In a counterexample each nondiameter level occurs at least 18 times, so there are at most eight squared levels in total. The three distinct rectangle levels are
\[
 S=4v^2,\quad T=4u^2,\quad 4,\qquad S<T<4.
\]
Every diameter endpoint is extreme: the dot product in the direction from its diameter mate is uniquely maximized there, by Cauchy–Schwarz. Thus a singleton endpoint cannot lie in the rectangle. It is in one of its four ears, such as \(x>u,\ |y|<v\) on the right: being simultaneously on or beyond the bounds of both coordinates would make a distance to an opposite rectangle corner at least 2, with equality allowed only at the rectangle vertex itself. All distances from the singleton endpoints to the rectangle are strictly subdiameter because the four diameter edges are disjoint and exhaustive.

Any two disjoint diameter edges cross, since their endpoints are extreme and the strict triangle inequalities at the intersection of the diagonals of their convex quadrilateral exclude the two opposite sides both being diameters. Applying this to the rectangle diagonals, each singleton must join opposite ears: endpoints in adjacent ears are strictly on the same side of one diagonal, by the linear inequalities for \(y=\pm(v/u)x\), and endpoints in a common ear cannot cross both diagonals either.

For a horizontal-ear point with unsigned major \(X>u\) and unsigned minor \(Y<v\), the two near squared lengths to the rectangle are \((X-u)^2+(v\pm Y)^2\), and the two far lengths are \((X+u)^2+(v\pm Y)^2\). The farthest square-distance inequality makes the near maximum \(<4-4uX<S\), and the far minimum \(>4u^2=T\). Thus neither band meets any rectangle level, and the two pair gaps both equal \(4vY\). The same formulas with the axes interchanged apply to a vertical ear; there near values are \(<T\) and far values \(>S\), but they may be in the open middle interval \((S,T)\).

Let the long-side-parallel singleton have endpoints \((a\pm1,b)\). Its farthest anchor distance satisfies \((1+u+|a|)^2+(v+|b|)^2<4\), so \(|a|<1-u\) and \(|b|<v\), giving the two opposite horizontal ears. Its four near lengths and four far lengths use independent signs in
\[
 (1-u\pm a)^2+(v\pm b)^2,\qquad
 (1+u\pm a)^2+(v\pm b)^2.
\]
If \(ab\ne0\), each band has at least three distinct labels, and its two middle labels coincide only when \(v|b|=(1-u)|a|\) for the near band or \(v|b|=(1+u)|a|\) for the far band. These ties cannot both hold. There would be at least seven near/far labels plus three rectangle levels, impossible. Thus the center is axial, longitudinal (\(b=0\)) or transverse (\(a=0\)). It is not zero, from the prescribed midpoint partition.

Put \(t=|a|\) longitudinally and \(t=|b|\) transversely. In the first case \(0<t<1-u\); in the second, the farthest distance inequality gives
\[
 0<t<v\left(\sqrt{(3+u)/(1+u)}-1\right)<v/2
\]
since \(u>1/\sqrt2>3/5\). In either case there are exactly two near and two far labels, so together with the three rectangle levels we have seven old labels with room for **at most one novel label**. Write \(B_\pm=2\pm2u\), \(\kappa_\pm=1\pm u\). The old near/far labels for longitudinal type are \(B_\pm+t^2\pm2\kappa_\pm t\) (the leading sign selects the band; the final sign ranges over both choices). For transverse type they are \(B_\pm+t^2\pm2v t\). None of the seven old labels is in \((S,T)\).

## 2. The other singleton cannot use the same two horizontal ears

Assume it does. Its rectangle lengths are entirely in the near/far bands below \(S\) and above \(T\). Since at most one novel label is allowed, one of these bands is fixed to its two old labels. A nonaxial endpoint in that band is fixed in both major and unsigned minor, since its pair gap gives the minor and the pair mean fixes the major in \(X>u\). If both endpoints were nonaxial, they would have the same major and unsigned minor. Equal signed minors would make them parallel to the first horizontal singleton, impossible for crossing disjoint diameters; opposite signed minors would place their midpoint at the rectangle center. Two axial endpoints would also be horizontally parallel. Thus there is one axial mate of one nonaxial point.

In the transverse first type the fixed pair gives the nonaxial endpoint \(X=1,Y=t\). Its axial mate then has \(A=\sqrt{4-t^2}-1=1-\delta\), \(\delta=t^2/(2+\sqrt{4-t^2})<t^2/3\). In either fixed band the axial label lies below \(B_\pm\) by less than \(2(1+u)\delta<4t^2/3\), using \(A>u\) for the near sign. The old lower label lies below \(B_\pm\) by \(2vt-t^2\), greater than \(3vt/2\) because \(t<v/2\); on the other hand \(4t^2/3<2vt/3\). Thus the axial mate's label lies strictly between the lower old label and its base, and cannot lie in the fixed band.

In the longitudinal first type, let \(\kappa=1-u\) if the fixed band is near or \(1+u\) if it is far. Its fixed pair gives the nonaxial minor \(Y=\kappa t/v\) and the fixed mean
\[
 (X\mp u)^2+Y^2=\kappa^2+t^2
\]
with the sign corresponding to the band. The axial endpoint has \(A=1+\epsilon t\), \(\epsilon=\pm1\), by the fixed-band old singleton and strict monotonicity of the axial label in its major. Hence \(X=1-\epsilon t-\delta\), \(\delta=2-\sqrt{4-Y^2}\). The diameter and mean equations simplify to
\[
 (2-\kappa+\epsilon t)\delta=\kappa\epsilon t
\]
by \(Y^2=4\delta-\delta^2\). The coefficient on the left is positive because \(t<1-u\); therefore \(\epsilon=-1\) is impossible. For \(\epsilon=1\), use \(\delta<\kappa^2t^2/(3v^2)\) (since \(Y<v<1\)). Since \(\kappa(2-\kappa)=v^2\), the ratio of this upper bound on the left to \(\kappa t\) is
\[
 \frac{t}{3}+\frac{\kappa t^2}{3v^2}<\frac{2t}{3}<1.
\]
The strict inequality follows from \(\kappa t/v^2\le t/(1-u)<1\). This excludes the fixed band in the longitudinal case too, proving part 1.

## 3. The perpendicular ears are excluded at aspect ratio \(1+\sqrt2\) or larger

Now assume \(x=v^2\le(2-\sqrt2)/4\), equivalent to \(u/v\ge1+\sqrt2\). The other singleton joins the vertical ears by §2. Pick its endpoint with unsigned vertical major \(Y\le1\), possible because the sum of the two majors is at most the diameter 2. Let \(X\) be its unsigned horizontal minor. Its far-small squared anchor length
\[
 f=(u-X)^2+(Y+v)^2
\]
is in \((S,T)\): \(Y>v\) gives the lower bound, and \(f\le u^2+(1+v)^2=2+2v<T\) since \(v<1/2\). Its near-large length \(N=(u+X)^2+(Y-v)^2\) is also in \((S,T)\), because \(N\ge u^2>S\) in this aspect range, and vertical near lengths are \(<T\). These must be the same unique novel label, so \(uX=vY\).

Its near-small value \(n\) must be \(\le S\), and its far-large value \(F=n+8vY\) must be \(\ge T\), since each is distinct from \(f=N\) and the old labels avoid the open middle. Thus \(Y\ge Y_0=(1-2v^2)/(2v)\) and
\[
 n(Y)=(u-vY/u)^2+(Y-v)^2.
\]
This quadratic is increasing for \(Y\ge Y_0\): its unconstrained minimizer is \(2u^2v\), and \(Y_0-2u^2v=(1-6x+4x^2)/(2v)>0\) since \(x\le(2-\sqrt2)/4<1/6\). Direct substitution gives
\[
 4x(1-x)\big(n(Y_0)-S\big)=1-8x+8x^2.
\]
For \(x<(2-\sqrt2)/4\) this is positive, contradicting \(n\le S\). At equality all of the inequalities force \(Y=Y_0=u\), \(X=v\), \(n=S,\ F=T,\ f=N=2\). Here use \(2uv=1/\sqrt2\). Thus the selected endpoint has coordinates \((\pm v,\pm u)\) and the one novel level is 2.

For the longitudinal first type, its squared distance to the horizontal singleton endpoint with matching sign of \(x\) is \((1-v\pm t)^2+u^2\). This is \(>S\) since \(u^2>S\), and \(<2\) since \(|t|<1-u\) and \(1-v+t<2-u-v<1\) with the analogous upper bound for \(-t\). For the transverse first type this matching squared distance is \(2-2v+t^2\pm2ut\) with \(0<t<v/2\). It is \(>2-3v>S\) (here \(v<2/5\)), and \(<2-v+v^2/4<2\). Both cases force a second distinct novel level in \((S,2)\), contradiction. This excludes the threshold and proves part 2.
