# A sharp radius exception for short rare distances on two circles

**Theorem.** Let $P$ consist of $n$ distinct points on two occupied concentric circles of radii $u<v$, with **no point at the center**. Write $m$ for the minimum distance. If $u>m$, there is a realized distance in $[m,2m)$ with at most $n$ unordered pairs, except possibly at the single radius profile
$$
             u/m=\frac1{2\sin15^\circ},\qquad v/u=\sqrt2.            \tag{1}
$$
This exception is necessary: there are configurations at (1) with no such short rare distance. It is an exception in parameter space, **not** an assertion that all configurations at (1) fail.

This concerns the *location* of a rare distance, not the already established existence of two rare distances for $n\ge5$ on two concentric circles [2041](https://github.com/blakestone-x/math/blob/88e8ace7e3494f6730f4fbb7290f12f400843f0e/Erdos-132-convex-lattice/two-concentric-circles-all-orders-2041/theorem.md). It extends the no-center part of the $30^\circ$ short regime [2037](https://github.com/blakestone-x/math/blob/25279c4d97a49d11cb6332fb74d58626631d5930/Erdos-132-convex-lattice/two-shells-thirty-degree-shortest-2037/theorem.md). We use the latter's local result and signed-angle method. A transfer to three circles appears in §5.

## 1. Short angles and simultaneous tests

Normalize $m=1$ and denote the outer and inner sets by $A,B$, of sizes $a,b$. For angular separation $w\in[0,180^\circ]$ put
$$
       C(w)=2v\sin(w/2),\quad T(w)=2u\sin(w/2),\quad
       L(w)^2=(v-u)^2+4uv\sin^2(w/2).
$$
These are strictly increasing outer, inner and mixed lengths. Write $\theta_p(z)=2\arcsin(z/(2p))$ for the inverse chord angle,
$$
             \alpha=\theta_v(1),\qquad \eta=\theta_u(1),
             \qquad 0<\alpha<\eta<60^\circ .
$$
When $\eta<30^\circ$ use [2037, §§1–4](https://github.com/blakestone-x/math/blob/25279c4d97a49d11cb6332fb74d58626631d5930/Erdos-132-convex-lattice/two-shells-thirty-degree-shortest-2037/theorem.md): the proof of the local conclusion uses no lower bound on the number of sites; its $n\ge12$ hypothesis is used to separate the diameter, not for that conclusion. Henceforth
$$
        30^\circ\le\eta<60^\circ,\qquad 1<u\le\frac1{2\sin15^\circ},
   \qquad h=T(2\eta)=2\cos(\eta/2)>\sqrt3.
$$
Call a length short if it lies in $[1,2)$ and low if it lies in $[1,h)$. Suppose there is no short rare length.

Each own-circle low pair occupies a single consecutive gap on its circle: an intermediate point on the minor arc would require at least twice the minimum angular separation, giving length at least $h$. Hence all low own pairs together number at most $n$, allowing singletons and counting only the relevant minor gap on a two-point circle. More generally each fixed positive own length has at most as many pairs as the circle has sites. Every short length must therefore occur on a mixed pair.

In particular $L(\gamma)=1$ for some $0\le\gamma<\eta$ and $v-u\le1$. Let $Q$ count mixed unit pairs and let $g_A,g_B$ equal the corresponding populations minus the numbers of own unit pairs. Then
$$
                         Q>g_A+g_B.                             \tag{2}
$$
At each pin use a slot for each sign (clockwise, counterclockwise). For a fixed positive angle and target circle there is at most one target on each sign. All angles tested below are strictly less than $180^\circ$. In particular $L(180^\circ)=u+v>2$, and $2u>2$.

We record three tests for contradiction.

* Two realized low mixed angles of positive separation from zero and differing by $<\alpha$ have at most $2\min(a,b)$ mixed pairs altogether, since on each sign at either circle the two target options are too close to coexist. With own pairs the total is at most $2n$.
* Three distinct realized positive low mixed angles spanning $<\eta$ similarly give at most $2a$ mixed pairs by counting from $A$. With own pairs this is at most $3n$.
* At one realized short label, if no signed slot on either circle can hold both an own and a mixed contact at that label, the total count is at most $n$ by summing degrees. More generally for two labels, at most two incidences per signed slot suffice for the paired bound $2n$. This still holds if each excess above two is assigned injectively to a slot with at most one incidence.

When comparing two targets on the same sign, a mixed separation below $\gamma$ is impossible, and a mixed separation in $(\gamma,\gamma+\alpha)$ with low length would contradict the first test together with $\gamma$, when $\gamma>0$.

## 2. Getting to an equality

If $2\gamma>\eta$, every unit edge is consecutive in the merged cyclic order. Indeed all rays are distinct, a point inside a mixed unit arc gives a shorter mixed edge, and a point of the other circle inside an own unit arc would require width at least $2\gamma$. This gives at most $n$ pairs. Thus $2\gamma\le\eta$.

If $\gamma=0$, some common ray has an outer unit neighbor, since otherwise the outer unit count is at most $a-Q$, violating (2). The actual length $L(\alpha)$ has square $1+u/v<2$. At a common ray neither sign of this mixed angle can be occupied from the outer site since $\alpha<\eta$. The two lengths $1,L(\alpha)$ therefore have mixed count at most
$Q+\min(2a-2Q,2b)\le n$ by averaging. Both are low, contradiction. Take $\gamma>0$.

We shall use
$$
 \begin{aligned}
 L(\eta-\gamma)^2
   &=1+(v/u)(\cos\gamma-\cot(\eta/2)\sin\gamma)<3,\\
 L(\alpha+\gamma)^2
   &=1+(u/v)(\cos\gamma+\cot(\alpha/2)\sin\gamma)<3 .
 \end{aligned}                                                \tag{3}
$$
The first follows from $v/u\le1+1/u<2$. In the second, the term $(u/v)\cot(\alpha/2)\sin\gamma$ is at most one since $\sin\gamma\le\sin(\eta/2)=1/(2u)$.

When $2\gamma\ge\alpha$ we have $\eta<2\alpha$. Indeed this is automatic at $\alpha\ge30^\circ$; otherwise $L(\alpha/2)\le1$ implies
$$
 \frac{u}{v}\ge\cos(\alpha/2)-\sqrt3\sin(\alpha/2),
 \quad 2(u/v)\cos(\alpha/2)\ge1+2\cos(\alpha+60^\circ)>1 ,
$$
by solving the quadratic and using $1=2v\sin(\alpha/2)$. Thus $\sin(\eta/2)<\sin\alpha$ as claimed.

At a given circle assign each mixed unit incidence to the same-sign own unit slot, or always to the opposite-sign slot. Either assignment is injective since the pin and sign fix the mixed partner. There are $2g_A$ and $2g_B$ missing unit slots, respectively.

### 2.1. The case $2\gamma\ne\alpha$

If $2\gamma<\alpha$, the mixed angle $\alpha-\gamma$ cannot occur by (3) and the first test. If $2\gamma>\alpha$, the angle $|\alpha-\gamma|$ is below $\gamma$. In both cases the same-sign outer unit slot is impossible for each mixed unit incidence. Thus $Q\le2g_A$, whence $Q>2g_B$ by (2). There must be an inner unit slot toward a mixed unit contact in some instance, and one away in some instance. Thus both $\eta-\gamma,\eta+\gamma$ occur.

If $\alpha<2\gamma<\eta$, the first of them differs from $\gamma$ by $\eta-2\gamma<\alpha$, impossible by (3). We treat $2\gamma=\eta$ in §3. Suppose now $2\gamma<\alpha$. The angle $\alpha+\gamma$ occurs too: each outer site has at most one mixed unit edge since $2\gamma<\eta$. If none of those $Q$ sites had an own unit neighbor away from its mixed contact, all $Q$ would lack both own unit slots, impossible by (2). The three low angles
$$
                     \gamma,\quad\eta-\gamma,\quad\alpha+\gamma
$$
span less than $\eta$. Hence by the second test $\eta=\alpha+2\gamma$.

In this equality put $\beta=\eta/2,\ \xi=\alpha/2$, so $\gamma=\beta-\xi$ and $\sigma=\alpha+\gamma=\beta+\xi$. Let $U=\sqrt{u^2-1/4}$ and $V=\sqrt{v^2-1/4}$. The sites $(1/2,U)$ and $(1/2,V)$ have separation $\gamma$ in angle, so $V-U=1$. Reflecting one in the vertical axis gives $y=L(\sigma)=\sqrt2$.

The outer angle at $y$ belongs to $(\alpha,\eta)$, since $v/u>\sqrt2$. For the latter, $v-u=(2U+1)/(v+u)>\sqrt3/2$ also follows by integrating the derivative of $\sqrt{x^2+1/4}$ from $U$ to $U+1$, as $U>\sqrt3/2$; now $u<2$ and $1+\sqrt3/4>\sqrt2$. Thus the outer own angle differs from $\sigma$ by less than $\gamma$ and a same-sign mixed contact precludes an own contact. The inner angle at $y$ is greater than $\eta=\sigma+\gamma$ but below $2\sigma$. Indeed $\sigma<60^\circ$ and
$$
             2u\sin\sigma=\frac{2U+1}{v}>\sqrt2 ,
$$
since $(2U+1)^2-2v^2=2U^2-3/2>0$. A same-sign inner slot overlap would therefore give a mixed separation strictly between $\gamma$ and $\sigma=\gamma+\alpha$, impossible by the first test. This proves rarity of $y$ by the third test.

### 2.2. The case $2\gamma=\alpha$

We have $\eta<2\alpha$. The mixed angle $\eta-\gamma$ is impossible by (3) and the first test. Thus $Q\le2g_B$, $Q>2g_A$, giving an outer unit slot away from a mixed unit contact and hence the actual low length $y=L(3\gamma)$ by (3). No mixed angle strictly between $\gamma,3\gamma$ can occur. Let $c=\cos\gamma,\ t=u/v$. From $L(\gamma)=2v\sin\gamma=1$,
$$
 t=c-\sqrt3\sin\gamma,\qquad y^2=1+2tc,\qquad
                              \gamma<15^\circ .
$$
The other quadratic root exceeds one. The angle bound follows from $t>2\sin\gamma$ ($u>1$), i.e. $\cot\gamma>2+\sqrt3$. We have
$$
          2\gamma<\theta_v(y)<4\gamma,\qquad
          2\gamma<\theta_u(y)<6\gamma .
$$
For the outer upper bound use $y^2<3<4c^2$. For the inner one use
$t^2(4c^2-1)^2>1+2tc$. The difference of the two sides vanishes at $c=\cos15^\circ,\ t=2\sin15^\circ$ and is strictly increasing in each variable above those values, by differentiation.

On the outer circle this forbids a same-sign overlap at $y$. On the inner circle the angle difference from $3\gamma$ must be at least $\gamma$ and cannot lie strictly between $\gamma,3\gamma$. Thus an overlap requires $\theta_u(y)=4\gamma$. But then
$4t^2c^2=1+2tc$, or $tc=(1+\sqrt5)/4$. Substituting $t$ gives $\cos(2\gamma+60^\circ)=(\sqrt5-1)/4$, i.e. $\gamma=6^\circ$ as in 2037 §4. This makes $u=t/(2\sin6^\circ)>2$, outside the current range (for instance $t>.8$ and $\sin6^\circ<.11$). The third test again gives rarity.

## 3. The inner equality $2\gamma=\eta$

Here $15^\circ\le\gamma<30^\circ$. From $L(\gamma)=2u\sin\gamma=1$,
$$
 d:=\frac vu=\cos\gamma+\sqrt3\sin\gamma
             =2\cos(60^\circ-\gamma),\qquad \sqrt2\le d<\sqrt3 .
$$
The other quadratic root is less than one. We have
$$
             \gamma<\alpha<2\gamma ,
$$
since $C(\gamma)=d/(2\cos(\gamma/2))<1$. The angle $3\gamma$ occurs by §2.1. Its mixed length is
$$
 Y=L(3\gamma)=\sqrt{1+2d\cos\gamma}
             =2\cos(30^\circ-\gamma).
$$
At $\gamma=15^\circ$ this is exactly the exception (1), referring to the radii. Hence suppose $15^\circ<\gamma<30^\circ$. Then $h<Y<2$.

### 3.1. No label strictly between $1$ and $h$

Suppose $z\in(1,h)$ is realized. It must have a mixed angle $\sigma\in(\gamma,3\gamma)$. By the three-angle test there is at most one such label, for all these angles together with $\gamma$ span strictly less than $\eta=2\gamma$.

Pool $1,z$. There is at most one own incidence on any signed slot because both are low. To have both counts exceed $n$ some signed slot must therefore contain three incidences. It contains both mixed angles, so is on $B$: an outer pin would require an inner angular separation $\sigma-\gamma<\eta$.

The two outer targets in this triple have chord $w=C(\sigma-\gamma)<z$. To see strictness, for $\gamma\le x\le3\gamma$ compare $C(x-\gamma)$ with $L(x)$: in radian derivatives the former has derivative at least $v\cos\gamma>\sqrt{uv}$ since $d\cos^2\gamma>1$, while the latter has derivative at most $\sqrt{uv}$ by the chord formula. At the right endpoint $C(2\gamma)=d<Y$. Thus $C(x-\gamma)<L(x)$ throughout. Because $w$ is realized, and $z$ is the only label strictly between $1,h$, we have $w=1$, or equivalently
$$
                            \sigma=\alpha+\gamma .
$$

The own unit step $\eta=2\gamma$ is impossible in this triple since $|\sigma-\eta|=\alpha-\gamma<\gamma$. Thus the own incidence uses $z$. Its inner angle satisfies
$$
             \alpha<\eta<\theta_u(z)<4\gamma<2\sigma .
$$
Subtracting the mixed angle $\sigma$ in absolute value yields a mixed length smaller than $z$, necessarily one. Hence $\theta_u(z)=\sigma+\gamma$, since $\sigma-\gamma=\alpha<\eta$. We deduce
$$
             z^2-1
              =4uv\sin((\sigma+\gamma)/2)\sin((\sigma-\gamma)/2)
              =z .
$$
In particular $z\ne d$: if equal, then
$$
 z=T(\alpha+2\gamma)=\cos(\alpha/2)+\cos\gamma/d
                        <1+1/d=z .
$$

Now assign each triple slot on $B$ to the signed slot at the outer endpoint of its mixed unit edge, directed back toward that inner site. This is injective, as the destination slot determines the mixed unit partner. This slot cannot also hold the mixed $z$ edge ($\sigma-\gamma=\alpha<\eta$), or an own unit edge ($\alpha-\gamma<\gamma$). An own $z$ edge would have
$$
               \gamma<\alpha<\theta_v(z)<2\alpha ,
$$
so $\theta_v(z)-\gamma<2\alpha-\gamma<\sigma$. The resulting mixed distance must be one, forcing $\theta_v(z)=2\gamma$ and $z=d$, impossible. Each triple therefore has a distinct slot with only one incidence. All remaining slots have at most two; the third test on $1,z$ gives a contradiction.

### 3.2. The narrow upper interval

Suppose some $z\in[h,Y)$ is realized. Its mixed angle $\sigma$ satisfies $\alpha+\gamma<\sigma<3\gamma$ by (3), so $3\gamma-\sigma<2\gamma-\alpha<\alpha$. Hence $z,Y$ have at most $n$ mixed pairs together. We claim their own pairs together number at most $n$ too, even though they need not be consecutive gaps.

On the inner circle both own angles lie in $[4\gamma,6\gamma)$: $T(4\gamma)=h$ and $T(6\gamma)=3-4\sin^2\gamma>2$. The difference is below $2\gamma=\eta$, so two same-sign own targets would have distance less than one. On radius $p$ the distance between such targets is
$$
 \frac{Y^2-z^2}
  {Y\sqrt{1-z^2/(4p^2)}+z\sqrt{1-Y^2/(4p^2)}} .
$$
It decreases as $p$ increases, so the same exclusion holds on the outer circle. This proves the claim and the contradiction.

There are now no labels between one and $Y$. At length $Y$, the outer angle is strictly between $2\gamma$ and $4\gamma$ since $C(2\gamma)=d<Y$ and $C(4\gamma)=dh>2$. Thus at an outer pin mixed and own $Y$ contacts cannot have the same sign. The inner angle is strictly between $4\gamma$ and $6\gamma$, so an inner overlap would give a mixed separation strictly between $\gamma,3\gamma$, impossible. This last use of the third test proves the theorem.

## 4. Necessity of the parameter exception

Take $u=1/(2\sin15^\circ)$, $v=\sqrt2u=1+\sqrt3$. Put twelve sites on the inner circle at the multiples of $30^\circ$, and six on the outer at $15^\circ+60^\circ j$, $0\le j<6$. The inner first and second steps give $1$ and $h=2\cos15^\circ$, twelve pairs each. Its third step already has length $v>2$. The outer first step also has length $v$. The mixed angles $15^\circ$ and $45^\circ$ likewise give $1$ and $h$, twelve pairs each; the next one, $75^\circ$, has squared length $5+2\sqrt3>4$. Thus the only short labels both occur $24$ times on $18$ sites.

## 5. Transfer to a detached outer circle

Let three occupied concentric circles have radii $u<v<R$, no center, global minimum $m$, and $R-v\ge2m$. Assume $u>m$ and exclude profile (1). Then there is a globally rare length in $[m,2m)$. Indeed, if $m$ is not rare globally, it must occur between different circles, as each own circle contributes at most its population. Thus the inner two circles realize the global minimum, and the theorem applies. The outermost circle adds at most its population at the resulting short label; the radial gap excludes any other contribution. When $n\ge12$ the diameter exceeds $2m$ by the disjoint-disk bound $n\pi(m/2)^2\le(D+m)^2$, and is rare by rotating the two extreme supporting lines (each diameter direction has unique extrema and both extrema together change at most $2n$ times). This gives two distinct rare lengths in the stated subclass of [Erdős–Pach #132](https://www.erdosproblems.com/132).

The parameter exclusion is needed also for this short-label corollary. Adding a single point at any radius $R\ge v+2$ to §4 preserves both short counts at $24$, now on $19$ sites. This does **not** disprove two-distance rarity: the $75^\circ$ mixed length occurs twelve times before insertion and gains at most four pairs by intersecting a circle about the new point with the two old circles.

## Reproduction and limits

Run `python3 -IB verify.py` and compare with `replay.txt`. These diagnostics check the strict scalar margins, signed-slot transfers and exact geometric example; they are not an exhaustive proof over real radii. The theorem does not classify all configurations at (1), does not include center contamination, and does not settle unrestricted three-circle or planar rarity.

