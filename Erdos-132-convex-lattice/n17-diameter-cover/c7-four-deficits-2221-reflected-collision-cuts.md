# Eleven collision types in the reflected C7 deficit word ABCCBAD

**Proposition (narrowing, not exclusion).** In the reflected word \(\mathrm{ABCCBAD}\) with exactly four distinct positive turn deficits, eight of the 19 possible squared-distance collisions in the [2,2,2,1 structural reduction](c7-four-deficits-2221-structure.md) are impossible. The eleven other collision types have twelve remaining rational irreducible projection factors after two explicit forbidden factors are removed. The surviving angle curves and their off-core extensions are not ruled out here.

## Geometry and seven direct comparisons

Let \(a,b,c,d\) be the four deficits in the respective letter classes, \(t=a+b+c\), \(s=b+c\), and \(r=\cos t\). The total gives \(d=\pi-2t\), so \(t\in(\pi/3,\pi/2)\), \(0<r<1/2\). Using \(p=-e^{-it}\) and \(S=1+u+uv\) in the reflected closure \(2\operatorname{Re}(p\bar S)=-1\) gives
\[
 \cos c-\cos(b+c)=\tfrac12-r,\qquad
 2\cos c-1=2(\cos(b+c)-\cos t).
\]
Equivalently \(\cos c-\tfrac12=2\sin(a/2)\sin(b+c+a/2)\), so for any fixed \(a,b\) there is at most one physical \(c\): the left side strictly decreases with \(c\), while the right side strictly increases since \(b+c+a/2<\pi/2\).

Write \(q_x=2-2\cos x\) for the squared short chord and \(f(x,y)=3-2\cos x-2\cos y+2\cos(x+y)\) for the squared skip-three chord. Define \(g_a(x)=2(\cos x-\cos(x+a))=4\sin(a/2)\sin(x+a/2)\). It strictly increases for \(0<x+a/2<\pi/2\), including \(x=b,s\), and closure gives \(g_a(s)=2\cos c-1<1\). The following inequalities are strict:

* \(f(a,b)-q_a=1-g_a(b)>0\).
* \(f(a,b)-q_c=2(1-\cos a)+g_a(s)-g_a(b)>0\).
* \(f(b,c)=q_b+2r>q_b\).
* \(f(b,c)-q_d=2(\cos d+r-\cos b)>0\), since \(\cos d+r=1+r-2r^2>1\).
* \(f(c,c)=(2\cos c-1)^2\). Its square root is \(g_a(s)=2\sqrt{q_a}\sin(t-a/2)>\sqrt{q_a}\) because \(t-a/2>\pi/6\). So \(f(c,c)>q_a\).
* \(f(a,d)=1-2r(2\cos c-1)\), obtained by inserting \(a=t-s\) and \(d=\pi-2t\) and then using the displayed closure. Consequently \(f(a,d)-q_c=(2\cos c-1)(1-2r)>0\).
* \(\cos b-\cos s=2\sin(c/2)\sin(b+c/2)>1-\cos c\), hence \(\cos b>1/2+r\). The same simplified \(f(a,d)\) now gives \(f(a,d)>q_b\).

## The last exclusion, \(q_a=f(b,c)\)

Its quadratic norm numerator has exactly two rational irreducible factors: \(u^2-uv+v^2\), and the bidegree-\((4,4)\) factor calculated by the checker. The first would require \(|a-b|=\pi/3\), impossible. Put \(x=\tan(a/2)\), \(y=\tan(b/2)\). Under substitution of the two unit steps, the second factor's numerator is a symmetric real polynomial \(P(x,y)\); the attached checker verifies its two exact Bernstein expansions below. The physical domain has \(0<x,y<1/\sqrt3\) and \(x+y+xy<1\) because \(a+b<\pi/2\). By symmetry take \(x\ge y\).

For a quartic written in the Bernstein basis on \(0\le y\le h\), positive coefficients imply a positive polynomial there. If \(x\le\sqrt2-1\), take \(h=x\). In order, the coefficients are
\[
\begin{split}
 &(1+x^2)(1-3x^2),\qquad (x^2-1)(3x^2-1),\\
 &(3-x^2)(17x^4-6x^2+1)/3,\qquad -35x^6+51x^4-9x^2+1,\\
 &(x^4-12x^3+2x^2+4x+1)(x^4+12x^3+2x^2-4x+1).
\end{split}
\]
The first three are positive (use the negative discriminant of \(17q^2-6q+1\)). For the fourth \(q=x^2<9/50\) gives the lower bound \(44q^2-9q+1>0\). The first factor of the fifth is positive since \(4x-12x^3>0\). The second is positive for \(x\le1/4\) directly, and for \(x\ge1/4\) is at least \(5x^2-4x+1>0\).

If \(x\ge\sqrt2-1\), take \(h=(1-x)/(1+x)\). The first coefficient is unchanged, and the remaining four are
\[
\begin{split}
 &\frac{(1-3x^2)(x^3+3x^2-x+1)}{x+1},\\
 &-\frac{2(x^2+1)(13x^4+10x^3-12x^2+2x-1)}{3(x+1)^2},\\
 &-\frac{4x(x^2+1)^2(5x^2-2x-1)}{(x+1)^3},\qquad
 -\frac{4(x^2+1)^3(9x^2-8x+1)}{(x+1)^4}.
\end{split}
\]
The first of these is positive. For the quartic in the second use \(x^2\le1/3\), \(x<3/5\), giving upper bound \(-5x^2/3+2x-1<0\). The quadratics in the last two are negative throughout \([2/5,3/5]\) by convexity and endpoint evaluation. Thus all Bernstein coefficients are positive in both regimes. The second projected factor cannot vanish, and \(q_a=f(b,c)\) is excluded.

Combining the eight exclusions, the only candidate comparisons (short to skip-three unless both entries are two letters) are
\[
 (A,AD), (B,AB), (B,CC), (C,BC), (C,CC), (D,AB), (D,AD), (D,CC),
 (AB,CC), (AD,BC), (AD,CC).
\]
Their norm numerators have fourteen distinct factors, of which \(v+1\) is an angular boundary and \(uv+v+1=uvS^\ast\) is impossible since \(|S|\ge1/2\) by the closure equation. The other twelve are explicit in the exact generating code. No assertion that every surviving curve is physical, or that none admits additional points, is made.

**Replay.** `python c7-four-deficits-2221-reflected-collision-cuts.py | diff -u c7-four-deficits-2221-reflected-collision-cuts-replay.txt -`, Python 3 with SymPy 1.14.
