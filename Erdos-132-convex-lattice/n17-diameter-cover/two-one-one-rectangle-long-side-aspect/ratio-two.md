# Stronger aspect threshold for a long-side-parallel singleton: ratio two

In the [long-side-parallel rectangle reduction](README.md), a \(17\)-point Erdős–Pach counterexample is assumed to have exactly four disjoint diameter edges with midpoint partition \(2+1+1\), whose paired center gives a nonsquare rectangle. This supplement sharpens the analytic aspect exclusion there: **if the rectangle's long/short side ratio is at least \(2\) and a singleton is parallel to the long side, the configuration is impossible.** Ratios below \(2\), and the case when only a short-side-parallel singleton is available, are not claimed.

Normalize corners to \((\pm u,\pm v)\), \(u^2+v^2=1,\ u>v>0\), and put \(x=v^2\le1/5\) (equivalent to the stated aspect threshold). Let \(S=4v^2,\ T=4u^2\). As proved in the preceding note, a long-side-parallel singleton \(H\) has either a longitudinal or transverse axial center, and the second singleton joins the two perpendicular ears. The square/rectangle anchor palette already has seven distinct values: rectangle levels \(S,T,4\), two near values \(<S\) and two far values \(>T\) from \(H\). There is at most one novel level, and no old level in the open middle band \((S,T)\).

## Find the forced middle label

The perpendicular singleton has an endpoint of unsigned vertical major \(Y\le1\), since its two opposite-ear major coordinates sum to at most the diameter 2. Write \(X\ge0\) for its unsigned horizontal minor. We have \(Y>v\). Its far-small anchor value \(f=(u-X)^2+(Y+v)^2\) is \(>S\) and \(\le2+2v<T\), since \(v<1/2\). Its near-large anchor value \(N=(u+X)^2+(Y-v)^2\) is \(<T\) and \(>u^2\ge S\). Hence \(f=N\) is the unique novel level, denoted \(m\), and
\[
 X=vY/u,\qquad m=1+Y^2/u^2.
\]
The near-small value \(n\) is strictly less than \(m\), and the far-large value \(F=n+8vY\) is strictly greater than \(m\). They must satisfy \(n\le S,\ F\ge T\). Consequently
\[
 Y\ge Y_0=\frac{1-2x}{2v},\qquad
 0<X\le v/u\le1/2 .
\]
For comparison, the squared distance from this endpoint to the matching-sign endpoint of a hypothetical centered horizontal diameter is
\[
 C_0=(1-X)^2+Y^2,\qquad m-C_0=2X .
\]
The actual matching-sign cross-distance to \(H\) is denoted \(C\).

## Longitudinal center

Here \(H=(\pm1+a,0)\), \(t=|a|>0\). The strict maximum anchor distance gives
\[
 t<\sqrt{4-x}-1-u<1-u-x/4.
\]
The second inequality follows by squaring \(2-x/4>\sqrt{4-x}\). Thus
\[
 C=(1-X\pm t)^2+Y^2>(u+x/4-X)^2+Y^2.
\]
The right side using \(X=(v/u)Y\) increases for \(Y\ge Y_0\): its minimizing \(Y\) on the real line is \((u+x/4)vu\), less than \(vu\) since \(u+x/4<1\). Meanwhile \(Y_0\ge 3/(2\sqrt5)>1/2\ge vu\). At \(Y_0\), \(u-X=1/(2u)\). Dropping the positive \(x^2/16\) term and replacing \(x/(4u)\) by \(x/4\), we obtain
\[
 C>\frac1{4(1-x)}+\frac{(1-2x)^2}{4x}+\frac x4.
\]
The right side minus \(S\), multiplied by \(4x(1-x)\), is \(1-4x-7x^2+11x^3\ge1/125\) for \(0<x\le1/5\) (it decreases on this interval). So \(C>S\). Also \(C\le C_0+2t+t^2<m\): here \(t<1-u<1/9\) since \(u>8/9\), whereas \(2X\ge(1-2x)/u>3/5\). Thus \(C\) gives a second value in the open middle, contrary to the palette.

## Transverse center

Here \(H=(\pm1,b)\), \(t=|b|>0\). The anchor constraint gives
\[
 t<v\big(\sqrt{(3+u)/(1+u)}-1\big)<(9/20)v.
\]
For the latter use \(u>8/9\), so the quotient under the square root is \(<35/17<(29/20)^2\). In particular \(t<v/2\). Now
\[
 C=(1-X)^2+(Y\pm t)^2<m,
\]
since \(m-C\ge2X-2Yt-t^2>vY-v^2/4>0\). And \(C\) is larger than the larger of the two old near values from \(H\). Indeed \(Y\ge3\sqrt5/10,\ t<9\sqrt5/100,\ X\le1/2\) give \(C>1/4+441/2000=941/2000\), while that old near upper value is
\[
 (1-u)^2+(v+t)^2<1/81+841/2000<941/2000.
\]
Therefore the only palette value still possible for \(C\) is \(S\): the old far values start at \(T>m\), the two old near ones are smaller than \(C\), and \(m\) is the only novel value.

The cross-distance square to the *other* endpoint of \(H\) is then \(C+4X=S+4X\). It is strictly above \(S\) and at most \(4/5+2<T\), hence must equal \(m\). But \(m=n+4uX\) from the rectangle near pair, so \(n=S+4(1-u)X>S\), contradicting \(n\le S\). This finishes the transverse case and the aspect ratio two exclusion.
