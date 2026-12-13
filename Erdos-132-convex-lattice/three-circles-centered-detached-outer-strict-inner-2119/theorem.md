# A selected center, a strict inner radius and an outer gap of at least $\sqrt3$ minimum steps

**Theorem.** Let $n\ge19$ distinct planar sites consist of the common center and sites on each of three concentric circles of positive radii $u<v<R$. Write $m$ for the minimum distance. If
$$
                         u>m,\qquad R-v\ge\sqrt3\,m ,
$$
then two distinct positive distances each occur on at most $n$ unordered pairs.

This concerns [Erdős–Pach #132](https://www.erdosproblems.com/132). It lowers the gap in [2084, Theorem B](https://github.com/blakestone-x/math/blob/a44fc132cfccfdaa4ccbe11f05eded8d33eccaf0/Erdos-132-convex-lattice/three-circles-detached-outer-selected-center-2084/theorem.md). The center may add many pairs at a low length, while the detached circle can now add mixed pairs below $2m$. We use a missing-gap count and work directly at the length contributed by the center. The hypothesis $u>m$ is strict; the selected-center case $u=m$ is not included.

## 1. A low interval and a missing gap

Normalize $m=1$. Call a positive realized distance rare if its multiplicity is at most $n$. The diameter $D$ is rare: each ordered diameter pair gives the unique extrema in its own projection direction, hence over some open interval of directions. For example, a second site at the maximum would have distance strictly larger than $D$ from the minimum. The two extrema together change at most $2n$ times around the circle, by the convex hull. Also $D\ge R>2$. Suppose henceforth that every realized length below $D$ has at least $n+1$ pairs.

We use [2088](https://github.com/blakestone-x/math/blob/0014186827a18b76e1b7a1e866c91267da8a8e41/Erdos-132-convex-lattice/three-circles-sqrt-three-outer-gap-2088/theorem.md) for $u\ge2$ and the profile $u=1/(2\sin15^\circ),\ v/u=\sqrt2$, both explicitly included there with center selected. Thus $1<u<2$, outside that profile.

Use minor angles. Write $B,A,C$ for the three populations of sites of radii $u,v,R$, and $b,a,c$ for their sizes; $s=a+b$, $n=s+c+1$. Put
$$
\begin{aligned}
 F(w)&=2v\sin(w/2),\quad T(w)=2u\sin(w/2),\\
 L(w)^2&=(v-u)^2+4uv\sin^2(w/2),\\
 \theta_p(z)&=2\arcsin(z/(2p)),\qquad
 \alpha=\theta_v(1),\quad\eta=\theta_u(1).
\end{aligned}
$$
Here $F,T,L$ give the $AA,BB,AB$ lengths. Until explicitly indicated, “mixed” refers to $AB$. We have $0<\alpha<\eta<60^\circ$. Call lengths in $[1,\sqrt3)$ **low**. Every low pair on a single circle uses a consecutive gap there: two minimum steps give a chord at least $2\cos(\eta/2)>\sqrt3$. Measure gaps around a full turn, allowing a single $360^\circ$ gap for one site.

Let $g_X$ be the population of circle $X$ minus its number of own unit edges, equivalently the number of nonunit gaps. As the center contributes no unit edges and $C$ has no mixed unit edges with either smaller radius, the number $Q$ of mixed unit edges satisfies
$$
             Q\ge g_A+g_B+g_C+2.                                      \tag{1}
$$
Thus $v-u\le1$, and $L(\gamma)=1$ for some $0\le\gamma<\eta$. No mixed angle is below $\gamma$. As in 2088, $2\gamma\le\eta$: otherwise all rays in $A\cup B$ are distinct and every unit pair uses a consecutive gap of the merged circular order. Indeed, a site inside a mixed unit arc contradicts its minimum separation, and putting an opposite-circle site in an own unit arc requires width at least $2\gamma$. The resulting at most $s$ unit pairs would contradict (1). Completing the square in $L(\eta/2)^2\ge1$ now gives
$$
                  3>v\ge\sqrt{u^2-1/4}+\sqrt3/2>\sqrt3 .
$$
Here $v>u$ selects the upper root; the lower estimate also gives $v-u>\sqrt3-1$ by comparison at $u=1$ and differentiation. Thus $R>2\sqrt3$ and $R-u>2$.

**Outer reserve.** Some gap on $C$ exceeds $\theta_R(2)<34^\circ$. Otherwise, from a starting ray the first site reaching $110^\circ$ and the following site both lie below $178^\circ$, and they give two different lengths above $R+v$ since
$$
                 2\sin55^\circ>1+\frac{3}{3+\sqrt3}>1+v/R.
$$
Only $CC$ pairs can give these lengths, each with degree at most two, impossible. Consequently $g_C\ge1$. Every own low length on $C$ uses a gap other than this reserved one, even if that gap is the long way around between two nearby sites.

A signed slot is an initial site and a direction (clockwise or counterclockwise). An incidence of a positive angle less than $180^\circ$ uses the sign of the minor arc. For $\gamma>0$, assigning the mixed unit incidences on either circle to their own signs, or uniformly to the opposite signs, is injective. Thus $Q>2g_A$ forces both some own unit contact toward a mixed unit contact and some own unit contact away on $A$, and likewise for $B$.

## 2. When $\sqrt3\le u<2$

Here the center contributes no low pairs. We record precisely how the argument of [2088, §§1–4](https://github.com/blakestone-x/math/blob/0014186827a18b76e1b7a1e866c91267da8a8e41/Erdos-132-convex-lattice/three-circles-sqrt-three-outer-gap-2088/theorem.md) applies. Each realized low label has at most $c$ pairs using $C$, hence more than $s$ in $A\cup B$. This and the unit inequality (1) suffice for the angular reduction of §§1–2 there: the aligned, strict and outer-equality contradictions use only low labels. It leaves $2\gamma=\eta$, with
$$
 u=(2\sin\gamma)^{-1},\quad v=(\cot\gamma+\sqrt3)/2,\quad
 Y=L(3\gamma)=2\cos(30^\circ-\gamma),\quad h=T(4\gamma)=2\cos\gamma .
$$
We have $14^\circ<\gamma\le\gamma_*=\arcsin(1/(2\sqrt3))\in(16.77^\circ,16.78^\circ)$. The case $\gamma=15^\circ$ is the excluded profile.

Section 3 there uses low labels for its signed-slot contradiction; the comparison to the larger $Y$ uses only its formula. Thus no label in $(1,\sqrt3)$ occurs, both $h,Y$ are realized, and (4) there gives $Q/2>g_C$. For the closed interval $J$ between $h,Y$, the center again contributes **nothing**: $v>2$, and $u>h>Y$ for $\gamma<15^\circ$, while $u<h<Y$ for $\gamma>15^\circ$ (compare $2\sin(2\gamma)$ with one). The count through (5) of 2088 now applies, giving at most $2s-Q/2$ pairs in $A\cup B$ and at most $2c$ pairs from $AC$ in $J$. In fact $\theta_R(1)/2<9^\circ<30^\circ-\gamma$ and $\theta_R(1)<2\gamma$, so both endpoints are strictly below the two-step chord $2\cos(\theta_R(1)/2)$. Thus $CC$ adds at most $g_C$, and $BC$ adds nothing. This totals less than $2(s+c)$, impossible for two distinct realized labels.

## 3. The low center label: $1<u<\sqrt3$

Let $E(z)$ count the pairs in $A\cup B$ of length $z$. The center supplies $b$ pairs at $u$ and no others at low labels. At $u$ there are at most $g_C-1$ pairs using $C$, by the reserved gap. Therefore
$$
                     E(u)\ge a+c+3-g_C\ge a+3.                      \tag{2}
$$
This lower bound will replace the tests at longer lengths in 2084.

**Three-label test.** Three distinct realized low labels cannot have all their mixed angles positive and lying in an interval of width less than $\eta$. This includes the possibility of a label with no mixed realization. At most one $B$ target then fits per sign from each $A$ pin, giving at most $2a$ mixed pairs. All low own pairs number at most $s+c-1$ and the center gives at most $b$ further pairs. The sum is below $3(n+1)$.

If $\gamma=0$, some $A$ site on a common ray has an own unit neighbor (otherwise $g_A\ge Q$), and similarly for $B$. The mixed lengths $L(\alpha),L(\eta)$ are realized, low and distinct from each other and one: their squares are $1+u/v$ and $1+v/u<3$. They have at most $2a$ mixed pairs together; one adds $Q\le b$. The three lengths still total at most $2a+b+s+c-1+b<3(n+1)$.

Let $\gamma>0$. We recall the direct trigonometric identities
$$
\begin{aligned}
 L(\eta-\gamma)^2&=1+(v/u)(\cos\gamma-\cot(\eta/2)\sin\gamma)<3,\\
 L(\alpha+\gamma)^2&=1+(u/v)(\cos\gamma+\cot(\alpha/2)\sin\gamma)<3
\end{aligned}                                                        \tag{3}
$$
by $v/u<2$ and $2u\sin\gamma\le1$. Also $2\gamma\ge\alpha$ implies $\eta<2\alpha$. Indeed this is immediate for $\alpha\ge30^\circ$, and otherwise $L(\alpha/2)\le1$ gives $u/v\ge\cos(\alpha/2)-\sqrt3\sin(\alpha/2)$, hence $2(u/v)\cos(\alpha/2)\ge1+2\cos(\alpha+60^\circ)>1$.

### Neither equality: $2\gamma<\eta,\ 2\gamma\ne\alpha$

A mixed unit edge at $A$ cannot have an own unit edge on the same sign. For $2\gamma>\alpha$ their targets would have mixed angle $|\alpha-\gamma|<\gamma$. For $2\gamma<\alpha$ they would realize $\alpha-\gamma>\gamma$. If $\alpha+\gamma$ occurs too, (3) and the three-label test with $\gamma$ give a contradiction. If not, $Q\le2g_A$ by the opposite missing signs, so $Q>2g_B$ by (1). The angle $\eta-\gamma$ then occurs, and $\gamma,\alpha-\gamma,\eta-\gamma$ contradict the same test.

Thus $Q\le2g_A$, so
$$
                   Q\ge2g_B+2g_C+4\ge2g_B+6.                        \tag{4}
$$
In particular $\eta-\gamma$ occurs. The angle $\alpha+\gamma$ occurs as well: an $A$ pin meets at most one mixed unit edge since $2\gamma<\eta$, and missing both own unit signs at those $Q$ pins would give $g_A\ge Q$. The three angles $\gamma,\eta-\gamma,\alpha+\gamma$ span less than $\eta$ and give low lengths. Hence $\eta=\alpha+2\gamma$, forcing $2\gamma<\alpha$ by the comparison above; in particular $Q\le b$.

Put $U=\sqrt{u^2-1/4}$ and $V=\sqrt{v^2-1/4}$. The points $(1/2,U),(1/2,V)$ have angular separation $(\eta-\alpha)/2=\gamma$, so $V=U+1$. Reflecting one point in the vertical axis gives $L(\eta-\gamma)=\sqrt2$. Also
$$
            L(\eta+\gamma)^2=2+2U/u^2>3,
$$
using the plus-sign version of (3), $\sin\gamma=1/(2uv)$, $\cos\gamma=(UV+1/4)/(uv)$, and $4u^2-1>u^4$ for $1<u^2<3$. All low mixed angles now lie in $[\gamma,\eta+\gamma)$. By the three-label test, $1,u$ are the only low labels, so $u=\sqrt2$. This gives $41^\circ<\eta<42^\circ$, $b\le8$ and $g_B\ge1$ since $\eta$ does not divide a turn. Thus (4) forces $b=8,g_B=1$. The one nonunit gap has size $360^\circ-7\eta\in(66^\circ,73^\circ)$, between $60^\circ$ and $\theta_u(\sqrt3)>74^\circ$. Its forbidden low chord finishes this case.

## 4. The outer equality: $2\gamma=\alpha$

Put
$$
 v=\frac1{2\sin\gamma},\qquad u=\frac{\cot\gamma-\sqrt3}{2},\qquad
 \tau=\theta_v(u).
$$
These follow from $F(2\gamma)=L(\gamma)=1$ and $v>u$, and $\gamma<15^\circ$ by $u>1$. The mixed angle at the length $u$ is formally given by $\cos\omega=v/(2u)$. We have
$$
              L(\eta+\gamma)^2=2+\frac{\sqrt3}{2u}+\sqrt{1-1/(4u^2)}>3
$$
by $v\cos\gamma=u+\sqrt3/2$ and the plus-sign version of (3). Again the three-label test leaves only $1,u$ low. By (1), either $Q>2g_B$, giving $\eta-\gamma$, or $Q>2g_A$, giving $3\gamma$. Both candidate angles are above $\gamma$ and give low lengths by (3); they are distinct since $\eta<2\alpha=4\gamma$. Thus exactly one is realized and equals $\omega$.

**Minus case $\omega=\eta-\gamma$.** The absence of $3\gamma$ gives $Q\le2g_A$ and (4). The following strict bounds are in degrees:
$$
 12.904<\gamma<12.905,\quad 44.64<\eta<44.66,\quad
 31.73<\omega<31.76,\quad 34<\tau<35,\qquad L(60^\circ-\gamma)<\sqrt3 .
$$
Their certification is given below. At $u$, no signed slot in $A\cup B$ can have both own and mixed contacts. Such contacts would give a mixed angle $|\tau-\omega|<\gamma$ from $A$, or $60^\circ-\omega\in(\gamma,\omega)$ from $B$.

In fact each signed slot pointing to a mixed unit neighbor is **empty** at $u$. A mixed $u$ target would differ from the unit target by $\omega-\gamma<\alpha$. An own $u$ target would give a mixed angle $\tau-\gamma\in(\gamma,\omega)$ from $A$, or $60^\circ-\gamma>\omega$ from $B$ with a length still low. Thus $E(u)\le s-Q$ by counting incidences at both ends. But $b\le8$ by $\eta>44.64^\circ$ and $Q\ge6$, contradicting (2).

**Plus case $\omega=3\gamma$.** Here $\gamma=12^\circ$: the equation $v/(2u)=\cos(3\gamma)$ has increasing left side and decreasing right side, with equality at $12^\circ$ by $4\cos72^\circ\cos36^\circ=1$ (the usual fifth-root identity). Then $\alpha=24^\circ,\tau=\omega=36^\circ$ using $u/v=2\cos72^\circ=2\sin18^\circ$, and $39^\circ<\eta<40^\circ$. Again no sign has both kinds of $u$ contact, by the angle differences $0$ on $A$, $24^\circ\in(\gamma,\omega)$ on $B$.

At $A$ a sign pointing to a mixed unit edge is empty at $u$: a mixed target would require separation $24^\circ<\eta$ on $B$, an own target the forbidden mixed angle $24^\circ$. At $B$ each own unit sign is empty at $u$: own low pairs consume consecutive gaps, and a mixed target would force separation $|\eta-36^\circ|<\gamma$ between the targets. Thus $E(u)\le a-Q/2+g_B$. Each nonunit gap on $B$ has width at least $60^\circ$ as $u$ is the only other low label. So $g_B\le6$ and $Q\ge g_B+3$ by (1). This gives $E(u)\le a+3/2$, again impossible.

## 5. The inner equality: $2\gamma=\eta$

In this section $\gamma_*<\gamma<30^\circ$, and the peak formulas give
$$
 u=(2\sin\gamma)^{-1},\quad v=(\cot\gamma+\sqrt3)/2,\quad
 d=v/u=2\cos(60^\circ-\gamma),\quad \gamma<\alpha<2\gamma .
$$
Indeed $F(\gamma)=d/(2\cos(\gamma/2))<1$. As $L(3\gamma)=2\cos(30^\circ-\gamma)>\sqrt3$, all low mixed angles are in $[\gamma,3\gamma)$, so only $1,u$ are low. At $u$ the formal mixed angle is $\omega=60^\circ-\gamma$, the own $B$ angle $60^\circ$, and the own $A$ angle $\tau=\theta_v(u)\in(33^\circ,42^\circ)$ because $\sqrt2<d<\sqrt3$.

At $u$ each $A$ sign has at most one contact since $|\omega-\tau|<\gamma$. Each $B$ sign with an own unit contact is empty at $u$: an own low contact uses a consecutive gap and a mixed one would give $|\omega-\eta|=|60^\circ-3\gamma|<\gamma$. There are thus at most $4g_B$ incidences at $u$ on $B$ (at most one of each kind on each of the $2g_B$ remaining signs). Also the own unit sign toward a mixed unit neighbor at $A$ is impossible by $\alpha-\gamma<\gamma$, so $Q\le2g_A$ and (4) holds.

**If $d\ne u$**, each $B$ pin has at most one mixed unit contact: two would have $AA$ chord $F(2\gamma)=d$ strictly between one and $\sqrt3$, but not $u$. Hence $Q\le b\le10$ since $\eta>33^\circ$, and (4) gives $g_B\le2$. Each $A$ sign pointing to a mixed unit neighbor is empty at $u$: a mixed $u$ target would differ from the existing target by $\omega-\gamma<\eta$. An own target would give a mixed angle $\tau-\gamma\in(0,\omega)$, necessarily $\gamma$, forcing $\tau=2\gamma$ and $d=u$. Thus
$$
                   E(u)\le a-Q/2+2g_B\le a+g_B-3,
$$
contrary to (2). This argument does not require longer labels to avoid $v$.

**The coincidence $d=u$** is equivalent to
$$
          v=u^2,\qquad \sin(2\gamma-60^\circ)=(1-\sqrt3)/2.
$$
The sine is strictly increasing here. We use the certified bounds
$$
 19.26^\circ<\gamma<19.27^\circ,\quad
 38.52^\circ<\eta<38.54^\circ,\quad
 1.515<u<1.516,\quad 25^\circ<\alpha<26^\circ,\quad
 \theta_u(\sqrt3)>69.6^\circ .
$$
At an $A$ pin with a mixed unit contact both own unit signs are impossible. The opposite sign would give angle $\alpha+\gamma>\omega$ at a low mixed length by (3).

Let $r$ be the number of $A$ pins having a mixed unit contact and $p$ the number having two. Then $Q=r+p$, $g_A\ge r$, and (1) gives $p\ge g_B+g_C+2\ge g_B+3$. Each double uses a different unit gap on $B$, as its midpoint determines the $A$ pin. Write $e=b-g_B$ for the number of these unit gaps, so $e\ge p$. Since $\eta$ does not divide a turn, $g_B\ge1$. Every nonunit gap on $B$ is either $60^\circ$ or greater than $69.6^\circ$, by the low list and the bound for $\theta_u(\sqrt3)$. Therefore
$$
                     360^\circ\ge(g_B+3)\eta+60^\circ g_B
$$
implies $g_B\le2$.

* If $g_B=1$, the only nonunit gap cannot equal $60^\circ$, as $300^\circ/\eta$ is not integral. Thus $B$ has no own $u$ edge and there are at most two mixed $u$ edges, one per remaining sign on $B$. Hence $E(u)\le a+2$.
* If $g_B=2$, then $e=5$ or $6$. With six unit gaps the two others would total strictly between $120^\circ$ and $129.6^\circ$, impossible. Thus $e=p=5,\ b=7,\ g_C=1,\ g_A=r$ by (1). Every $A$ pin now has a mixed unit contact: otherwise the nonempty complement of the $r$ pins is a proper subset of the cyclic order, so its own unit edges number at most $a-r-1$, contradicting $g_A=r$.

In this last case let $t$ count the $60^\circ$ gaps on $B$. The five unit gaps permit at most one $A$ pin each, at the midpoint. Each other gap permits at most two, at angle $\gamma$ from one of its endpoints, since every $A$ pin has a mixed unit contact. In a $60^\circ$ gap the candidate sites have separation $60^\circ-2\gamma<\alpha$, permitting only one. Thus $a\le9-t$. At $u$ there are at most $a-1$ own $A$ pairs since $\tau=2\gamma=\eta$ does not divide a turn and low chords consume consecutive gaps. There are $t$ own $B$ pairs and at most $2g_B=4$ mixed ones. Now (2) yields
$$
                   a+c+2\le E(u)\le a-1+t+4,\qquad c\le1+t .
$$
So $n=a+7+c+1\le18$, the final contradiction.

## 6. Reproduction

In §4 the minus equation is $v/(2u)=\cos(\eta-\gamma)$. The left side increases since $u/v=\cos\gamma-\sqrt3\sin\gamma$ decreases; the right side decreases since, in radian derivatives, $\eta'=\csc^2\gamma/(2u^2\sqrt{1-1/(4u^2)})>2$. Thus opposite endpoint signs certify the root interval. In §5 we similarly bracket the sine equation (using a tighter inner interval to certify $u$). For any stated own angle bound compare its chord at the bounding angle with the desired length.

Run `python3 -IB verify.py` with assertions enabled and compare [replay.txt](replay.txt). The [checker](verify.py) uses rational interval arithmetic, the Machin identity for $\pi$, and monotone endpoint bounds from alternating sine truncations through degrees 15 and 17. It also enumerates necessary integer gap conditions, not a discretization of angular configurations. The theorem is restricted to the stated class; it does not assert a result for an arbitrary set on three circles.
