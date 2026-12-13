# An explicit sharp family of odd fork forests

**Construction.** For every odd integer $k\ge5$, there are $n=5k$
distinct planar points with at least $3(k-1)/2+5$ different lengths.
The diameter graph apart from isolates is a union of $k$ disjoint
forks (paths on three vertices). The three largest lengths, normalized
as $D>1>d$, have unordered-pair multiplicities
$$
                     \mu(D)=2k,\qquad \mu(1)=6k,\qquad \mu(d)=3k.
$$
No two diameter isolates are unit distance apart (**no cuts**).
No isolate is at unit distance from both leaves of a fork
(**no selected seams**).

**Sharpness consequence.** The construction is independent of any
upper bound. Combined with
[2382, Theorem (1)](https://github.com/blakestone-x/math/blob/e1bd8e671bd04fb4c8f9968df7f0ac0a6b5f2a48/Erdos-132-convex-lattice/many-multiedge-diameter-trees-including-stars-no-cuts-no-selected-seams-large-palette-2382/theorem.md),
it attains
$$
                  \mu(d)=n-2(\mu(1)-n)
$$
in the indicated family. Indeed $n\ge25$ and there are at least
eleven lengths, all $k$ components are stars, a three-vertex path
has no switch slots, and $\mu(1)-n=k>0$. This is sharpness under
the stated hypotheses, not an unrestricted extremal claim.

## 1. An isolated cubic gives the coordinates

Set $\beta=\pi/(2k)$ and $T=\tan\beta$. We have $0<\beta<.315$,
$\cos\beta\ge1-\beta^2/2>.95$ and $\beta<T<\beta/.95<1/3$.
Take the unique root $z\in(.19,.20)$ of
$$
                       G(z)=1-5z+T^2z(z^2+5z-2)=0.              \tag{1}
$$
In fact $G(.19)>1-5(.19)-2(.19)/9>0$ and $G(.20)<0$.
Throughout this interval $G'(z)<-5+(3(.20)^2+10(.20))/9<0$.

Put
$$
 u=Tz,\qquad x=\frac{4u}{1+u^2},\qquad
 F=\frac{1-u^2}{1+u^2},\qquad m=\frac{T-x}{2}.
$$
Take these five points and all their rotations about the origin $O$
by multiples of $4\beta=2\pi/k$:
$$
 \begin{aligned}
 B&=(-1/2,T/2),\qquad A=(1/2,T/2-x),\\
 C&=A-\frac{2(T-x)}{1+T^2}(T,1),\\
 J&=(F-1/2,m),\qquad K=(1/2-F,m).
 \end{aligned}
$$
We use the same letters for individual points and their orbits when
unambiguous. Even the generating rotation is rational in $T$:
in complex notation it is multiplication by
$((1+iT)/(1-iT))^2$.

Define
$$
 D=\sqrt{1+x^2},\qquad d=2F-1,\qquad
 \delta=1-d^2=4F(1-F)=x^2\frac{F}{1+F}.
$$
Useful bounds are
$$
 .75T<x<.8T,\qquad .75\beta<x<.85\beta,\qquad
 0<m<.14\beta,\qquad .98<F<1,\qquad 0<\delta<.37\beta^2 .
$$
Indeed $x/T>4(.19)/(1+(.20/3)^2)>.75$ and $x/T<4(.20)$;
use $m<.125T$, $F^2=1-x^2/4$ and $\delta<x^2/2$.

Here $C$ is the reflection of $A$ across $OB$, whose normal is
$(T,1)$. Hence
$$
              BA=BC=D,\qquad BJ=AK=1,\qquad JK=d,
$$
using $J-B=(F,-x/2)$ and $A-K=(F,-x/2)$. The purpose of
(1) is to force $KC=d$ as well. Since $B-K=(F-1,x/2)$,
$$
 KC^2-KA^2=2(C-A)\cdot(B-K)
          =-\frac{2(T-x)(x-2(1-F)T)}{1+T^2}.
$$
Indeed $BA=BC$ gives the first equality. Clearing the denominator,
$$
\begin{aligned}
 2(T-x)(x-2(1-F)T)-\delta(1+T^2)
 &=\frac{8u}{(1+u^2)^2}
   \big[(T(1+u^2)-4u)(1-uT)-u(1-u^2)(1+T^2)\big]\\
 &=\frac{8uT}{(1+u^2)^2}G(z)=0 .
\end{aligned}
$$
Thus $KC^2=1-\delta$ as required.

## 2. Sorting every orbit pair

Write $\alpha=\arctan(2x-T)$ and $\omega=\beta-\alpha$. Then
$$
           \beta/2<\alpha<2\beta/3,\qquad \beta/3<\omega<\beta/2;
$$
indeed $\tan(\beta/2)=T\cos\beta/(1+\cos\beta)<T/2<2x-T$
and $\alpha<.6T<2\beta/3$. The radii are
$$
 R_B=\frac{1}{2\cos\beta},\qquad R_A=R_C=\frac{1}{2\cos\alpha},
 \qquad R_J=R_K=\sqrt{(F-1/2)^2+m^2}.
$$
Since $F(1-F)=x^2 F/(4(1+F))>(.75)^2(.98)\beta^2/8>m^2$,
$$
                 .48<R_J<1/2<R_A<R_B.
$$
For $q=\arctan(m/(F-1/2))$ we have $0<q<.30\beta<\alpha$.
The actual arguments of $B,A,C,J,K$ can be taken to be
$\pi-\beta,-\beta+\omega,-\beta-\omega,q,\pi-q$.
Since $k$ is odd, $\pi\equiv2\beta\bmod 4\beta$.
Thus the angular phases modulo $4\beta$ are
$$
                   \beta,\ -\beta+\omega,\ -\beta-\omega,\quad
                   q,\ 2\beta-q .
$$
The equal-radius orbit pairs have different phases, so all $5k$
points are distinct. Reflection in the vertical axis fixes the $B$
orbit and exchanges $A,C$ and $J,K$.

For a given pair of orbits use as **deviation** the angular distance
of the argument difference from $\pi$ modulo $2\pi$, in $[0,\pi]$.
For radii $R,S$ the squared length is $R^2+S^2+2RS\cos v$
at deviation $v$. The smallest deviation is the distance of the
phase difference to $2\beta+4\beta\mathbb Z$; for one orbit exclude
the pair of a site with itself. This gives the following exhaustive
table, with the last column referring to the smallest deviation.

| orbit pairs | smallest deviation | greatest length |
|---|---:|---:|
| $BB$ | $2\beta$ | $1$ |
| $AA,CC$ | $2\beta$ | $2R_A\cos\beta$ |
| $JJ,KK$ | $2\beta$ | $2R_J\cos\beta$ |
| $AC$ | $2\alpha$ | $1$ |
| $BA,BC$ | $\omega$ | $D$ |
| $BJ,BK$ | $\beta+q$ | $1$ |
| $AK,CJ$ | $\alpha-q$ | $1$ |
| $CK,AJ$ | $\beta+\omega-q$ | $d$ |
| $JK$ | $2q$ | $d$ |

The named distances $BA,BC,BJ,AK,CK,JK$ from §1 are at their
respective smallest deviations, by the actual arguments above.
Reflection supplies the other readings involving $J,K$.
The $AC$ maximum is $2R_A\cos\alpha=1$; it need not be the
length between the displayed $A$ and $C$. For two different
orbits the minimum deviation $v$ lies strictly between $0$ and
$2\beta$. It occurs once from each point of the first orbit,
and the next deviation is $4\beta-v$. Within one orbit the
smallest deviation occurs twice from each point, giving $k$
unordered pairs, with all remaining deviations at least $6\beta$.

We show that the listed $D,1,d$ entries are the **only** distances
at least $d$. Use $\sin s\ge s-s^3/6$ to obtain $\sin s>.89s$
for $0<s\le2.5\beta$ and $\sin s>.93s$ for $0<s\le2\beta$.
First
$$
 1-(2R_A\cos\beta)^2
 =\frac{\sin(\beta+\alpha)\sin\omega}{\cos^2\alpha}
 >(.89)^2(3/2)(1/3)\beta^2>\delta.
$$
Thus the same-orbit $AA,CC,JJ,KK$ maxima are below $d$.
The second $AC$ deviation exceeds $2\beta$, so these other
$AC$ lengths are below $d$ too. Any deviation at least
$2.7\beta$ gives length at most $2R_B\cos(1.35\beta)$:
first reduce the deviation to $2.7\beta<\pi/2$, then increase
both radii to $R_B$. This is below $d$ since
$$
 1-(2R_B\cos(1.35\beta))^2
 =\frac{\sin(2.35\beta)\sin(.35\beta)}{\cos^2\beta}
 >(.89)^2(2.35)(.35)\beta^2>\delta.
$$
This covers all remaining $BB$ and all later $BA,BC,BJ,BK,AK,CJ$
pairs, since each of those cross-orbit minimum deviations is
below $1.30\beta$. In the last two rows of the table, strict
decrease of length after the maximum suffices.

Consequently each $B$ is a pivot with one leaf from each of
$A,C$, and each leaf occurs once, giving $2k$ diameters.
The unit pairs comprise $k$ each of $BB,AC,BJ,BK,AK,CJ$.
Each isolate in $J,K$ sees just one pivot and one leaf at
one, proving both exclusions. Finally $CK,AJ,JK$ give
exactly $3k$ pairs at $d$.

## 3. A lower bound on the number of lengths

Write $t=(k-1)/2$. For $1\le j\le t$ the three same-orbit lengths
$2R\sin(2j\beta)$, $R=R_J,R_A,R_B$, are strictly increasing in
that order. These triples occur successively without overlap.
In fact $\sin s/\sin(s+2\beta)$ increases up to the last needed
ratio (its derivative is $\sin(2\beta)/\sin^2(s+2\beta)$).
That last ratio satisfies
$$
 \frac{\cos(3\beta)}{\cos\beta}=1-4\sin^2\beta
 <1-.87\beta^2<d\cos\beta<R_J/R_B,
$$
using $d>1-\delta$ and $\cos\beta\ge1-\beta^2/2$.
Neither $D$ nor $d$ is a same-orbit chord by §2.

Three further lengths, in increasing order and below all these
chords, are
$$
           \sqrt{2(1-F)},\qquad x,\qquad 2R_A\sin(2\beta-\omega).
$$
The first is the distance between the displayed $A$ and $J$,
since $A-J=(1-F,-x/2)$. The second is between $B$ and the
vertical reflection of $A$. The third uses the two equal-radius
orbits $A,C$ with angular separation $4\beta-2\omega$.
The first is strictly below $x$ by $1-F=x^2/(4(1+F))$.
The third exceeds $.89(1.5)\beta>x$, and is at most
$(5/3)\beta/.95<2(.48)(.93)(2)\beta<2R_J\sin(2\beta)$.
This gives at least $3t+5\ge11$ lengths. $\square$

## Reproduction

The proof is analytic. Run **python3 -IB verify.py** with
assertions and compare [replay.txt](replay.txt). The diagnostic
checks the scalar guards and cubic identity, then all 32,340
relative offsets representing 2,204,020 unordered pairs across
the 49 odd values $5\le k\le101$. It brackets $T$ using the sign
of $\operatorname{Re}((1+iT)^k)$ in $[1/k,2/k]$: the angle
$\pi/(2k)$ gives the only zero there since the next angle
$3\pi/(2k)$ exceeds $2/k$. The cubic is decreasing in each
of $T,z$ on $0<T<1/3$, $.19<z<.20$, so bracketing at both ends of
the $T$ interval encloses $z$. The remaining operations use
integer intervals rounded outward at scale $10^{24}$. Interval
overlap does not prove an exact equality; those identities
were proved above.
