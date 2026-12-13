# Three concentric circles with a detached inner circle

**Theorem.** Let $P$ consist of $n\ge19$ distinct points of the Euclidean plane, on three occupied concentric circles of positive radii $r_1<r_2<r_3$, optionally with their common center $O$. Write $m$ for the least positive distance. If
$$
                               r_2-r_1\ge 2m ,
$$
then **some length in $[m,2m)$ occurs on at most $n$ unordered pairs**. The diameter is a second such rare length.

This is one case of [Erdős–Pach #132](https://www.erdosproblems.com/132). We require no bound on the other gap. If a circle is absent, the conclusion about **two** rare lengths is already known by [2041](https://github.com/blakestone-x/math/blob/88e8ace7e3494f6730f4fbb7290f12f400843f0e/Erdos-132-convex-lattice/two-concentric-circles-all-orders-2041/theorem.md), without asserting this location of an extra length. The theorem does not treat a detached *outer* circle in place of the inner circle.

## 1. The short interval

Set $m=1$, $t=r_1/m$, $u=r_2/m$, $v=r_3/m$ (radii in minimum-distance units), so $u\ge t+2$. Call the circles of radii $u,v$ active, with $s$ sites together; the radius-$t$ circle has $b$ sites. At all lengths in $[1,2)$, there is no edge from an active circle to either the detached circle or the center, including when $u=t+2$. Each within-circle count is at most the population, by degree at most two.

The diameter $D$ exceeds $2$: open disks of radius $1/2$ about the sites fit disjointly in a square of side $D+1$, so $D\le2$ would force $n\le36/\pi$. It is rare: for every ordered diameter pair the extreme projections along its direction are unique and persist on an open interval, while the two extreme hull vertices change at most $2n$ times over a turn. This bounds the number of ordered pairs by $2n$; collinear sets are immediate.

Suppose every realized length in $[1,2)$ has at least $n+1$ pairs. If $O$ is absent or $t\ge2$, there must be a mixed active unit edge (between the two active circles). On the active circles alone, $1/u<1/2<2\sin 15^\circ$. The local argument of [2037, §§1–4](https://github.com/blakestone-x/math/blob/25279c4d97a49d11cb6332fb74d58626631d5930/Erdos-132-convex-lattice/two-shells-thirty-degree-shortest-2037/theorem.md) gives a length below $2$ with at most $s$ active pairs. This uses no active population lower bound: the order hypothesis there is used only to separate the diameter, already done here. For clarity, the same conclusion follows from the gap and slot proof below whenever $u\ge3$; we use the cited result also for $2<u<3$. There are at most $b$ additional pairs, contradiction.

Hence $O$ is present and
$$
                         1\le t<2,\quad u\ge3,\quad n=s+b+1 .
$$
Use $E(z)$ for all active pairs of length $z$, $e(z)$ for pairs on the detached circle alone. At each realized short length
$$
            E(z)+e(z)+b\,{\bf1}_{z=t}\ge s+b+2.                 \tag{1}
$$
Below we adapt the two-circle signed-slot method of 2037, with two changes: we pool tests to allow the extra center label, and handle a contaminated minimum by matching excess slots to deficient slots.

## 2. A cap on auxiliary labels

Let $\theta_p(z)=2\arcsin(z/(2p))$ be the minor angle of a chord, whenever defined. Put
$$
 \alpha=\theta_v(1),\quad \eta=\theta_u(1),\quad
 h=2\cos(\eta/2)=\sqrt{4-1/u^2},\quad
 L(w)^2=(v-u)^2+4uv\sin^2(w/2).
$$
All angular comparisons use minor angles, with signs distinguishing the two orientations from a fixed pin. The two active circles require angular separation at least $\alpha,\eta$, respectively. All within-active-circle pairs of length $<h$ use a single consecutive gap on their own circle: a second step has chord length at least $h$. Thus they number at most $s$ in total. This holds also for one or two sites on a circle, counting only a minor arc actually used.

**Any three distinct labels in $[1,h)$ receive at most $3s$ active pairs altogether.** In fact, mixed active angles for all these labels lie in an interval of width strictly below $2\alpha$. Write $\delta=v-u$. For $\delta\le1$ define $\gamma$ by $L(\gamma)=1$; then $\gamma<\eta$ and
$$
 \frac{\eta}{\alpha}\le\frac{v/u}{\sqrt{1-1/(4u^2)}}<3/2 .
$$
Consequently $\gamma<2\alpha$, and
$$
 L(\gamma+2\alpha)^2
 =1+\left(4u/v-u/v^3\right)
       \left(\cos\gamma+\cot\alpha\sin\gamma\right)
 \ge 1+3-1/u^2=h^2.
$$
Here the second factor is at least one since $\sin(\alpha+\gamma)\ge\sin\alpha$ ($\eta<20^\circ$). If $\delta\ge1$, $L(2\alpha)^2=\delta^2+4u/v-u/v^3$ is increasing with $v\ge u+1$ at fixed $u$, by differentiation, and is at least $h^2$ at $v=u+1$. This proves the width assertion. From any pin each sign therefore supplies at most two mixed neighbors over all labels below $h$. A zero angle may be assigned to either sign. Thus mixed pairs count at most four times the smaller active population, at most $2s$.

Two consequences will be used.

* If $t=1$, at most one realized label belongs to $(1,h)$. Otherwise combine two of them with $1$. Since $b\le6$ by $60^\circ$ spacing, the detached circle and center contribute at most $\binom b2+b<3b+6$, contradicting (1) for three labels.
* For arbitrary $1\le t<2$, if a label $1<y\le\sqrt{11/3}$ occurs, there cannot be a second label $z\in(1,h)$ distinct from $y$. It remains only to check $t>1$ with $t$ among $y,z$, since otherwise the extra three within-circle counts are at most $3b$. Write $t_0=\sqrt{2+\sqrt3}$, so $\sqrt{11/3}<t_0<h$. If $1<t<t_0$, both detached chords $1,t$ use only consecutive gaps: the second step there has length $\sqrt{4-1/t^2}>t$. If $t\ge t_0$, the chords $1,y$ use only consecutive gaps, since $\sqrt{4-1/t^2}\ge t_0>y$. In either case two counts together cost at most $b$, the third costs at most $b$, and the center contributes $b$, again contradicting (1).

## 3. When the active minimum has an excess

Consider either $t>1$, or $t=1$ with $e(1)\le1$. By (1), $E(1)>s$, so some mixed unit edge exists and $\delta\le1$. Write $Q$ for their number, $g_p$ for the population on radius $p$ minus its own unit edge count, $p=u,v$. Then
$$
                         Q>g_u+g_v.                            \tag{2}
$$
Each site has two signed slots on its circle at the unit step, of which $2g_p$ are missing over that circle. For $\gamma=0$ the $Q$ common rays include on **each** circle a site with a unit neighbor on that circle: otherwise the unit count there would be at most its population minus $Q$. Thus both $L(\alpha),L(\eta)$ occur, strictly above one and at most $\sqrt{1+v/u}<\sqrt{11/3}$, impossible by §2.

For $\gamma>0$, $2\gamma\le\eta$ is necessary. Otherwise all rays are distinct and every active unit pair is consecutive in the merged cyclic order. A third ray between mixed endpoints would yield a shorter mixed edge; an opposite-circle ray inside a unit chord would require arc at least $2\gamma>\eta$. Hence there would be at most $s$ unit edges.

Choose $p\in\{u,v\}$ with $Q>2g_p$, and let $q$ denote the other active radius. At radius $p$, assigning each mixed unit edge to the same-sign unit slot, or always to the opposite-sign slot, is injective (pin and sign fix the mixed endpoint). Thus there is an occupied unit slot toward the mixed contact in some instance, and one away in some instance. Writing $\lambda=\theta_p(1)$, we obtain the two actual mixed separations $|\lambda-\gamma|,\lambda+\gamma$. The latter gives a label
$$
 \begin{aligned}
  1<y=L(\lambda+\gamma)\le L(\eta+\gamma),\qquad
  L(\eta+\gamma)^2
      &=1+(v/u)\big(\cos\gamma+\cot(\eta/2)\sin\gamma\big)
          \le 11/3 .
 \end{aligned}                                                 \tag{3}
$$
Here $\gamma\le\eta/2$. The first separation must give length one by §2. Thus $\lambda=2\gamma$, $y=L(3\gamma)$, and no intervening mixed angle is possible.

From (1) the two active counts at $1,y$ must total **more than $2s$**. Indeed for $t=1$ we have $e(1)\le1$ and the extra count is at most $2b+1$. For $t>1$ it is at most $2b$, whether $t\ne y$ or $t=y$ (in the latter case $1,t$ use consecutive gaps as in §2).

At each active pin and each sign, count own-circle and mixed incidences at these two lengths. The two own lengths together supply at most one slot occupant (consecutive gaps). On radius $p$, the two mixed angles cannot both occur on a given sign. This would require a chord on $q$ of angular width $2\gamma=\theta_p(1)$, of length $q/p$. It is either below one or in $(1,y)$: in the latter case $p=u$ and $y^2=1+2(v/u)\cos\gamma>(v/u)^2$. Thus at most two incidences occupy this sign.

On radius $q$, a sign with both mixed incidences cannot also have an own unit edge. Its step $\theta_q(1)$ is different from $2\gamma$, less than $3\gamma$ by the ratio estimate, and positive. The differences from the mixed angles would give a length below one or strictly between one and $y$: if $\theta_q(1)<2\gamma$ compare with $\gamma$, and otherwise with $3\gamma$. Also
$$
                  2\gamma<\theta_q(y)<2\eta<6\gamma .
$$
The lower inequality follows from $y>q/p$, the middle from $y<h$. Thus an own $y$ incidence on the same sign as both mixed incidences is impossible unless $\theta_q(y)=4\gamma$, by comparing with $3\gamma$. Outside this exception the signed count is at most two everywhere, giving at most $2s$ unordered pairs at the two lengths, a contradiction.

### Pooling past the resonance

The exception requires $p=v,q=u$ since $\theta_q(y)<2\eta$. This is the resonance of [2037 §4](https://github.com/blakestone-x/math/blob/25279c4d97a49d11cb6332fb74d58626631d5930/Erdos-132-convex-lattice/two-shells-thirty-degree-shortest-2037/theorem.md), where $\gamma=6^\circ$; the numerical value is **not needed**. Each radius-$p$ site sees at most one mixed unit edge since $\theta_q(1)>2\gamma$. Thus $2g_p<Q$ and $Q$ is at most the population on $p$, and more than half its gaps are unit gaps. Two are consecutive, including wrap-around, so
$$
                   z=2p\sin(2\gamma)=2\cos\gamma
                        \quad\text{occurs},\qquad y=(q/p)z<z<2.
$$
In particular $y>1.4$ since $q/p\ge3/4$ and $\gamma<10^\circ$; also $z-y\le1/2$.

At each active circle, and on the detached circle if $t=y$ or $t=z$, the two own angles differ by less than one minimum step: at radius $w\ge1.4$,
$$
      \theta_w(z)-\theta_w(y)
        \le \frac{1/2}{w\sqrt{1-1/w^2}} < \frac1w
        \le\theta_w(1).
$$
This bounds the combined own count on each such circle by its population. The two mixed angles, if both used, differ by less than $2\gamma=\alpha$ since
$$
       L(5\gamma)^2-1=(q/p)\,2\cos\gamma(4\cos^2\gamma-1)>3.
$$
Thus the combined mixed count is at most twice the smaller population, at most $s$. Pooling $y,z$ gives at most $2s$ active pairs, plus at most $2b$ extra pairs (if no center contribution simply bound the two detached counts separately). This contradicts (1) even when the extra label from the resonance is itself the center length.

## 4. The contaminated minimum: $t=1$ and $e(1)\ge2$

Here $b\le6$ and $s\ge12$. There is exactly one realized length
$$
                             y=\sqrt3
$$
in $(1,h)$. Uniqueness follows from §2. For existence, two unit chords on the unit circle are $60^\circ$ steps. If they share an endpoint, the other endpoints are $120^\circ$ apart. If disjoint, after rotation and reflection write them as $(0,60^\circ)$ and $(w,w+60^\circ)$ with $120^\circ\le w\le180^\circ$ by separation. At $w=180^\circ$ the result follows. For $w<160^\circ$ the two minor separations $w-60^\circ,w$ give two different labels in $(1,h)$ unless $w=120^\circ$, which gives $y$. For $160^\circ\le w<180^\circ$, use $w-60^\circ,300^\circ-w$, again two different labels in $(1,h)$. Here a $160^\circ$ chord is shorter than $h$: $\sin 10^\circ>1/6$ by strict concavity of sine on $[0,30^\circ]$.

The necessary active counts are
$$
 \begin{aligned}
 E(y)&\ge s+b+2-e(y)\ge s+2,\\
 E(1)&\ge s+2-e(1)\ge s-4,\\
 E(1)+E(y)&\ge 2s+b+4-e(1)-e(y)\ge 2s+4-b\ge2s-2.            \tag{4}
 \end{aligned}
$$
There must be mixed $y$ pairs, of angle $\sigma\ge0$.

### 4.1. A second mixed contact and the orientation of an excess

There is also a mixed unit pair. Otherwise (4) and the combined own-circle bound $s$ give at least $s-2$ mixed $y$ pairs, forcing $\sigma>0$ (alignment gives at most $s/2$). In this step we have not yet bounded $\delta$.

For any active radius $w$, if $\theta_w(1)<2\sigma$, an own unit contact and a mixed $y$ contact on one sign would give a mixed length below $y$. There are at most eight missing own unit slots in all, by $E(1)\ge s-4$ and absence of mixed unit edges. This is impossible since $s-2>8$. Hence $2\sigma\le\alpha$. Now each site of the outer active circle has at most one mixed $y$ contact, since $2\sigma\le\alpha<\eta$. Consequently the inner active population is at most two by the bound $s-2$ on mixed pairs. Its own mixed degree at most two gives at most four such pairs, impossible.

We now have $\delta\le1$, $L(\gamma)=1$ and $0\le\gamma<\sigma$. In particular
$$
       \theta_u(y)<2\sigma ,
       \qquad
       (2u\sin\sigma)^2
          =4(u/v)(3-\delta^2)\left(1-\frac{3-\delta^2}{4uv}\right)>3 ,
$$
where $u\ge3$, $u/v\ge3/4$, $\sigma<\pi/2$. Call a pin and sign with both an own and a mixed $y$ contact an **excess**. There are at least four by $E(y)\ge s+2$ since each sign has at most two $y$ incidences. At any excess on radius $p$, with the other active radius $q$, the two targets have distance strictly below $y$, hence distance one. Thus $\theta_p(y)=\sigma\pm\gamma$. Moreover
$$
       2=L(\sigma)^2-L(\gamma)^2
        =\big(2p\sin((\sigma+\gamma)/2)\big)
           \big(2q\sin((\sigma-\gamma)/2)\big).                \tag{5}
$$
If $\theta_p(y)=\sigma-\gamma$, interchanging the two sine factors in (5) gives
$2q\sin((\sigma+\gamma)/2)=2/\sqrt3$.
But this is at least $(q/p)\sqrt3\ge3\sqrt3/4>2/\sqrt3$. This also excludes $\gamma=0$. We have proved
$$
   \gamma>0,\quad \theta_p(y)=\sigma+\gamma,\qquad
                  2q\sin((\sigma-\gamma)/2)=2/\sqrt3 .         \tag{6}
$$
Since $\theta_p(y)$ strictly decreases with $p$, all excesses are on the **same** radius $p$.

### 4.2. Matching excesses to deficiencies

Consider all signed slots on both active radii, now counting incidences at $1,y$ together. Each slot has at most one own occupant because both lengths use consecutive gaps.

* On $p$ the two mixed contacts cannot have the same sign. Their targets on $q$ would have distance $2/\sqrt3\in(1,y)$ by (6).
* On $q$ a mixed $y$ contact forbids an own $y$ on the same sign by uniqueness of the excess radius. It also forbids an own unit contact there. Indeed $0<\theta_q(1)<2\sigma$, and the target separation would give a mixed length below $y$, forcing $\theta_q(1)=\sigma\pm\gamma$. The two possible chords on $q$ would be $(q/p)\sqrt3$ and $2/\sqrt3$, both greater than one.

So every sign has count at most two. Each excess forces a sign with count **one**, injectively. In fact, placing its pin at angle zero and reflecting if needed, the own target is at $\sigma+\gamma$ and the mixed target at $\sigma$ by (6). At the latter take the sign pointing back toward the pin along the short arc, already occupied by that mixed $y$ edge. An own occupant was just excluded; a mixed unit edge would end at angle $\sigma-\gamma$ on $p$, strictly inside the own $y$ gap from $0$ to $\sigma+\gamma$, impossible. Distinct excesses give distinct such slots, since the slot fixes its pin and the signed mixed $y$ partner, and the sign of the original incidence is thereby fixed.

There are $2s$ slots and at least four deficiencies. Twice the pooled active multiplicity is therefore at most $4s-4$. By (4) equality holds throughout, so $b=6$, $E(y)=s+2$, there are exactly four excesses and no other deficiencies. Indeed $2E(y)$ is at most $2s$ plus the number of excesses, and that number is exactly four. Every slot therefore has a $y$ occupant; every slot on $p$ has precisely one own and one mixed occupant.

### 4.3. The final turn

It follows that each consecutive gap on $p$ is an own $1$ or $y$ gap: the positive sign at each site gives the forward gap. On an own $y$ gap the two inward-facing signs have mixed partners at angles $\gamma$ or $\sigma$ from their respective endpoints. The gap width is $\sigma+\gamma$. If both mixed lengths were the same, the two targets would be at the distinct angles $\gamma,\sigma$ measured from the initial endpoint, a forbidden $2/\sqrt3$ chord on $q$. Thus exactly one sign of each such gap is an excess. Conversely each excess belongs to one such gap. There are **exactly four** $y$ gaps.

On an own unit gap both inward-facing signs have mixed $y$ partners since every slot has a $y$ occupant. Hence $\theta_p(1)=\sigma-\gamma$: the target distance is below $y$ by $\theta_p(1)<2\sigma$, and the other candidate $\sigma+\gamma$ is the own $y$ step. Thus $q/p=2/\sqrt3$ by (6) whenever any unit gap occurs.

Two consecutive own unit gaps on $p$ are impossible. Their outside endpoints have mixed $y$ partners toward the common endpoint, at signed offsets $\pm\gamma$ from that common site. These partners are distinct since $\gamma>0$, but their chord on $q$ has length
$$
 \begin{aligned}
  2q\sin\gamma
    &=\frac{2}{\sqrt3}
        \left(\sqrt3\sqrt{1-\frac1{4p^2}}
                 -\sqrt{1-\frac3{4p^2}}\right)\\
    &\le\frac2{\sqrt3}\left(\sqrt3-\sqrt{11/12}\right)<1,
 \end{aligned}
$$
using $2\gamma=\theta_p(y)-\theta_p(1)$ and $p\ge3$. This applies also to the last and first gaps in cyclic order. At most four unit gaps can therefore accompany the four $y$ gaps. But every gap has width at most $2\arcsin(\sqrt3/6)<45^\circ$, so even eight do not complete a turn. This is the final contradiction.

## Checks and scope

Run `python3 -IB verify.py` and compare with `replay.txt`. The exact diagnostics test scalar margins and local counting, not a census of all possible plane configurations. The proof is analytic. In particular transferring a single active rare length without checking whether it equals the detached center radius would not suffice; the pooling at the resonance and the signed deficiency argument at $t=1$ handle this issue separately.

