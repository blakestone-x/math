# The two triple points and all phase transitions of the cylindrical double bubble

## 1. Result

Let \(0<m\le n\) be the two finite areas on the unit-circumference
infinite flat cylinder. Use the same notation on a flat torus of systole
one for the **two smallest** of its three areas. Write \(F,C,L,B\) for
the standard planar double bubble, standard chain, band lens and double
band respectively, or for their perimeters. We count types, not placements.
Interfaces are counted once. On a torus restrict the diagram to the
admissible wedge \(m+2n\le |X|\); as in [3366], a standard hexagon
tiling can add a tie on the hexagonal torus. All counts below exclude
that extra type.

**Theorem.** On the cylinder there are exactly two triple points:
\[
   (m_0,n_0): F=C=L,\qquad (m_1,n_1): C=L=B .
\]
There is no \(F,B\) minimizing tie. Define
\[
 c=\sqrt{8\pi/3-2\sqrt3},\qquad h=\pi/3+\sqrt3/2,\qquad
 k=4\sqrt{2\pi/3+\sqrt3/4}.
\]
Let \(m_d\) be the smaller positive solution of
\(4m+h=k\sqrt m\), and set
\[
 m_1=1/c^2,\qquad m_b=(3-h)/4 .
\]
Then \(0<m_0<m_d<m_1<m_b\). The full phase diagram is as follows.
Boundary curves are analytic on the indicated open intervals; at a
transition the adjacent types tie.

* For \(0<m<m_0\) one passes from \(F\) to \(L\) as \(n\) increases,
  along a strictly decreasing graph \(n=P(m)\) with limit \(1/\pi\)
  at zero.
* For \(m_0<m<m_d\) one passes from \(F\) to \(C\) to \(L\).
  The left boundary \(n=U(m)\), where \(F=C\), decreases strictly
  from \((m_0,n_0)\) to \((m_d,m_d)\).
* The right boundary \(n=V(m)\) of the chain region increases strictly
  from \((m_0,n_0)\) to \((m_1,n_1)\) along \(C=L\), then decreases
  strictly to \((m_b,m_b)\) along \(C=B\). For \(m_d<m<m_b\) the chain
  wins from the diagonal up to this boundary. Above it \(L\) wins
  for \(m<m_1\), \(B\) for \(m>m_1\), and both tie for \(m=m_1\).
* For \(m>m_b\) only \(B\) wins. At \(m=m_0\) the chain enters just
  at the first triple point, at \(m=m_d\) it ties \(F\) on the diagonal,
  and at \(m=m_b\) it ties \(B\) only on the diagonal. The remaining
  intervals of these sections follow by the same adjacent phases.

Equivalently, let \(r_i=n_i/m_i\) for \(i=0,1\). Then
\(1<r_1<r_0\). Along a ray \(n=rm\), with \(m\) increasing, the
**complete sequence of phases** is
\[
 \begin{array}{c|c}
 1\le r<r_1 & F,\ C,\ B\\
 r_1<r<r_0 & F,\ C,\ L,\ B\\
 r>r_0 & F,\ L,\ B .
 \end{array}
\]
At \(r=r_1\) the lens phase shrinks to the second triple point and at
\(r=r_0\) the chain phase shrinks to the first. The definitions by curve
intersections below specify all constants without numerical plotting.

## 2. Candidate scores and continuation

We use [3366, §§1–4] and the original classification [C, Theorem 6.1,
Corollary 6.3]. For any \(m,n\) under consideration one may take an
arbitrarily long rectangular torus with the third area largest. The
candidate scores other than the chain are
\[
 F=F(m,n),\qquad L=2+c\sqrt m,\qquad B=3,\qquad
 E(m)=\min(L,B).
\]
Here \(F\) is the planar perimeter. The minimum is at most
\(\min(F,E)\). Whenever one of these scores equals the minimum its type
is realized: for \(F\) use [C, Proposition 5.1.1], for \(L\) use the
equality statement of [C, Lemma 5.4.14], and the double band always fits.
The transfer in [3366] gives the same conclusions on the cylinder.

For clarity, recall the short chain chart of [3366] at axis length one:
\[
 \begin{gathered}
 0<x<1/2,\quad 1/2\le y<1,\quad z=1-y,\quad t=y-z,\quad
 \beta=\pi/6,\qquad \tan\delta=t/(\sqrt3+2yz/x),\\
 0\le\delta<\beta,\quad v_\pm=\beta\pm\delta,\quad
 J(v)=v/\sin v,\quad M(v)=\frac{v-\sin v\cos v}{2\sin^2v},\\
 n=xy+y^2M(v_+)-x^2M(\delta),\qquad
 m=xz+z^2M(v_-)+x^2M(\delta),\\
 C=2D=2[xJ(\delta)+yJ(v_+)+zJ(v_-)] .
 \end{gathered} \tag{1}
\]
Use continuous extensions at zero. All minimizing chains occur here
because \(C\le3\); conversely these parameters give embedded cylinder
chains. On this chart the inverse is single-valued and nonsingular,
including by smooth extension at \(m=n\). By [3366, (2)],
\[
 C_m=2p_m=2\sin(v_-)/z,\quad C_n=2p_n=2\sin(v_+)/y,\qquad
 C/2-mC_m-nC_n=Q,
 \tag{2}
\]
where
\(Q=(\sqrt3/2-x)\cos\delta-(t/2)\sin\delta\in(0,1)\).

In particular, the chain-winning set is precisely where the chart exists
and \(C\le\min(F,E)\). That set is relatively closed in \(0<m\le n\);
at every point of it the analytic score extends locally. Here are the
boundary checks, so no discontinuous switching is assumed. At a limit of
winning parameters, \(x=1/2\) would give \(D>3/2\); \(x=0,\ y=1\)
would give \(m=0\). At \(x=0,\ y<1\), the planar comparison with two
disks gives
\(F\le2\sqrt{\pi M(\beta)}<2J(\beta)=\lim C\).
At \(y=1,\ x>0\) one has
\(L=2+cx\sqrt{M(\beta)}<2[J(2\beta)+xJ(\beta)]=\lim C\).
These are the same strict comparisons as in [3366, §3]. Thus a winning
branch can be continued as long as its inequalities persist at positive
finite masses. It cannot run out of chart before a score tie. For fixed
\(m\) the winning set is bounded in \(n\) by (1).

## 3. A strict pressure ordering

The key comparisons, wherever (1) has \(C\le3\), are
\[
             0<C_m<L_m<F_m,\qquad 0<C_n<F_n . \tag{3}
\]

**Planar side.** Write \(\theta\in[0,\pi/3)\) for the planar internal
half-angle, \(v=2\pi/3-\theta,\ w=2\pi/3+\theta\), and \(d\) for the
common chord length. Standard segment formulas [F, §2] give
\[
 m=\tfrac{d^2}2(M(v)+M(\theta)),\quad
 n=\tfrac{d^2}2(M(w)-M(\theta)),\quad
 F=d[J(v)+J(w)+J(\theta)] .
\]
These are analytic coordinates: \(M'\) increases strictly on \((0,\pi)\)
by the derivative computation of [3366, §2] (valid up to \(\pi\), since
\(\sin u-u\cos u>0\) throughout). Thus \(m/n\) decreases with strictly
negative derivative at fixed chord. The identities \(J'=\sin u\,M'\),
\(J-2\sin u\,M=\cos u\), \(\sin v-\sin w=\sin\theta\) and
\(\cos v+\cos w+\cos\theta=0\) yield
\(F_m=2\sin v/d,\ F_n=2\sin w/d\).

Set \(f(u)=u-\sin u\cos u\). Since \(\sin v\ge\sin\theta\),
\[
 mF_m^2\ge f(v)+f(\theta)
 =2\pi/3-(\sqrt3/2)\cos(v-\theta)>c^2/4=m L_m^2 .
\]
For the larger area,
\[
 nF_n^2=f(w)-\sin^2w\,f(\theta)/\sin^2\theta
 \ge f(2\pi/3)=2\pi/3+\sqrt3/4>12/5 .
\]
Indeed \(f(\theta)/\sin^2\theta\le\theta\) by
\(\theta\cos\theta\le\sin\theta\), and
\(f(w)-f(2\pi/3)\ge2\theta\sin^2w\) by integration. Use limits at
\(\theta=0\).

**Larger chain chamber.** As \(\sqrt3\tan\delta\le t\),
\(\sin v_+\le y\). Also \(x\le1/2-y(J(v_+)-1)\) by \(D\le3/2\).
Consequently
\[
 np_n^2\le \tfrac12\sin v_+
 +\sin^2v_+\,[M(v_+)-J(v_+)+1]<3/5 .
\]
The bracket is nonnegative and increasing, since its derivative is
\((1-\sin v)M'(v)\); at \(\pi/3\) it is
\(1+2\pi/9-\sqrt3/6-2\pi/(3\sqrt3)<21/100\). Hence the expression is
at most \(\sqrt3/4+(3/4)(21/100)<3/5\). This proves \(C_n<F_n\).

**Smaller chain chamber.** We prove \(mp_m^2<3/10<c^2/16\).
Convexity and \(M(0)=0\) give
\(M(v_-)+M(\delta)\le M(\beta)<1/5\).
If \(x\le z\), then
\[
 mp_m^2=\sin^2v_-\big[x/z+M(v_-)+(x/z)^2M(\delta)\big]
 <\tfrac14(1+1/5)=3/10 .
\]
Otherwise put \(q=z/x\in(0,1)\) and \(a=\tan(v_-)/q\).
Using (1), with \(y=1-qx\),
\[
 a=\frac{\sqrt3 x+y}{1+y+\sqrt3 qy}
 \le \frac{2+\sqrt3-q}{4+(2\sqrt3-1)q-\sqrt3 q^2}=\frac{N}{R}.
\]
The bound is substitution of \(x=1/2\) at fixed \(q\), since the numerator
increases and the denominator decreases. It follows that
\[
 mp_m^2=\frac{a^2}{1+q^2a^2}
       [q+q^2M(v_-)+M(\delta)]
 <\frac{N^2(q+1/5)}{R^2+q^2N^2}\le 3/10 .
\]
For the last inequality set \(u=1-q\) and expand:
\[
 3R^2+(3q^2-10q-2)N^2
 =u[(16-4\sqrt3)-(4+4\sqrt3)u+10u^2+12u^3]\ge0.
\]
The quadratic part has positive leading coefficient and negative
discriminant. This proves (3). All displayed elementary constant
comparisons follow, for example, from \(3.141<\pi<3.142\) and
\(1.732<\sqrt3<1.733\).

## 4. Fixed smaller area: no missing islands

At fixed \(m\), \(F\) strictly increases to infinity with \(n\).
The unboundedness follows already by the isoperimetric bound for the
larger planar chamber. First suppose \(F(m,m)<E(m)\). Let \(n=P(m)>m\)
be the unique crossing \(F=E\), without yet requiring optimality.
On \(n<P(m)\), if \(C\) wins anywhere it remains winning as \(n\)
increases to \(P(m)\): by (3), \(C-F\) strictly decreases, and §2
precludes any premature chart loss. On \(n>P(m)\), if \(C\) wins
anywhere it remains winning as \(n\) decreases to \(P(m)\), since
\(C_n>0\). Thus there are exactly three possibilities:

1. No winning chain at \(P(m)\): the only transition is \(F\) to \(E\).
2. A tie \(C=F=E\) there: the chain wins at this single point.
3. \(C<F=E\) there: the chain wins on a closed interval of positive length
   containing the crossing in its interior. Its left endpoint is either
   the diagonal or a tie \(F=C\); its right endpoint is a tie \(C=E\).

If instead \(F(m,m)\ge E(m)\), then a winning chain anywhere must remain
winning as \(n\) decreases to the diagonal, and the right endpoint is
again a tie \(C=E\). These statements use only strict local slopes
on the winning set, its relative closedness, and local continuation at
strict inequalities. In particular they do not assume a global chain
score when a chain is absent.

## 5. Determining the two triple points

On the diagonal \(F=k\sqrt m\); a short chain has \(y=1/2\) and
\(C=4m+h\), with \(x=2m-M(\beta)/2\). The following elementary
checks locate the switches:
\[
 .1<m_d<.18<.20<m_1<.21<.27<m_b<.28 .
\]
Indeed \(4m+h-k\sqrt m\) has opposite signs at \(.1,.18\)
(positive then negative), and as a quadratic in \(\sqrt m\) its
larger root has square greater than \(.28\). The short chain exists on
the full diagonal interval \([m_d,m_b]\) by the displayed value of \(x\).
For \(m\le m_1\), \(F(m,m)<E(m)\), since \(k<3c\).
For \(m_d\le m\le m_1\) this gives \(C\le F<E\) on the diagonal.
For \(m_1\le m\le m_b\) we have \(C\le3=E\) and \(C<F\) there.
For \(m<m_d\) any short diagonal chain loses to \(F\), and for \(m>m_b\)
the diagonal has \(F>3\) and no chain of length at most 3. The section
description in §4 therefore determines every section with \(m\ge m_d\).
In particular at \(m_1\) the chain exits at an \(n_1>m_1\), where
\(C=L=B\) and \(F>C\) (the chain starts below \(F\) and gains
strictly relative to it). There is no other such point.

It remains to understand \(0<m<m_d\). On \(0<m\le m_1\) the crossing
\(P(m)\) is analytic away from the endpoint, with
\[
 P'(m)=(L_m-F_m)/F_n<0.
\]
The planar inequality in §3 is valid independently of the chain. As
\(m\downarrow0\), \(P(m)\to1/\pi\): sandwich \(F\) between the perimeter
of a disk of area \(n\) and the sum for disjoint disks of areas \(m,n\).

A chain cannot win at the crossing for sufficiently small \(m\): by
convexity of \(J\) on \([0,\pi/3]\) we have
\(D\ge yJ(v_+)+zJ(v_-)\ge J(\beta)>1\), whereas \(L\to2\).
Here \(J'=\sin v\,M'(v)\) is increasing. At \(m_d\), however, the
diagonal tie \(C=F<E\) and the strict slope \(C_n<F_n\) give
\(C<F=E\) at \(P(m_d)\).

Whenever the chain wins at the crossing for \(0<m\le m_d\), it continues
to win there with increasing \(m\), strictly after the starting point:
\[
 \frac{d}{dm}\{C(m,P(m))-L(m)\}
     = C_m-L_m+C_n P'(m)<0 .
\]
Again use §2 to preclude chart loss. Relative closedness and strict
continuation now give one and only one first \(m_0\in(0,m_d)\); there
\(C=F=L\) at \(n_0=P(m_0)\). This proves the claimed sections and
excludes a minimizing \(F,B\) tie (at \(m\ge m_1\) any planar score
as low as 3 loses to a chain by §4 and the strict diagonal comparison
until \(m_b\); above \(m_b\) it exceeds 3).

## 6. Transition graphs and rays

The endpoint graphs in the statement follow from §4. By (3) and the
implicit function theorem,
\[
 U'=\frac{C_m-F_m}{F_n-C_n}<0,\qquad
 V'=\begin{cases}
      (L_m-C_m)/C_n>0,&m<m_1,\\
      -C_m/C_n<0,&m>m_1 .
     \end{cases}
\]
All endpoints attach as stated: take subsequential limits using the
uniform bound from (1) and §2, and use uniqueness of the corresponding
ties in the endpoint section. In particular no extra components occur.
For the increasing part of \(V\), (2) at \(C=L\) yields
\[
 mV'-V=\frac{mL_m-mC_m-nC_n}{C_n}=\frac{Q-1}{C_n}<0.
\]
Thus \(V(m)/m\) decreases strictly **throughout**, from \(r_0\) to 1,
passing \(r_1\) at \(m_1\). The ratios \(P(m)/m\) on the direct
planar–lens transition and \(U(m)/m\) on the planar–chain transition
also decrease strictly, respectively from infinity to \(r_0\) and
from \(r_0\) to 1. This proves the ray description, including its
degenerate triple cases.

## Sources and limits

* [3366] [Short axes and the double-bubble phase portrait of every flat two-torus](https://github.com/blakestone-x/math/blob/6447aa2c183b11ddc36acf35290994320d2338bf/Square-Partitions/flat-torus-phase-portrait-3366/theorem.md).
* [C] Corneli, Holt, Lee, Leger, Schoenfeld and Steinhurst,
  [The double bubble problem on the flat two-torus](https://arxiv.org/pdf/math/0308262),
  especially the computational portraits of Figure 2 and §8.
* [F] Foisy, Alfaro, Brock, Hodges and Zimba,
  [The standard double soap bubble in R² uniquely minimizes perimeter](https://msp.org/pjm/1993/159-1/pjm-v159-n1-p03-p.pdf).

This determines transition topology and monotonicity, not a closed form
for the two implicit triple points. It does not classify non-minimizing
chains or claim priority, external peer review or formal verification.
