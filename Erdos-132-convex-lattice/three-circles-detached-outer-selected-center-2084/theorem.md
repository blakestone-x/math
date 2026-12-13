# A short rare distance on two circles with their center, and a detached third circle

Call a positive realized distance **rare** if it occurs on at most as many unordered pairs as the number of sites. No assumption of equally spaced angles, common symmetries or ordered populations is made.

**Theorem A (local).** Let a finite set consist of sites on two occupied concentric circles of radii $u<v$ and the center itself. Write $m$ for the minimum distance. If $u>m$, there is a rare distance in $[m,2m)$, with the one possible exception
$$
                        u=\frac{m}{2\sin15^\circ},\qquad v/u=\sqrt2.          \tag{1}
$$
The exception in parameter space is necessary. We do not assert failure at every configuration there.

**Theorem B (transfer).** Let $n\ge19$ distinct sites occupy three concentric circles of radii $u<v<R$, together with their center. If $u>m$ and $R-v\ge2m$, there are at least two distinct rare distances. This includes (1), by a different argument there.

The issue is that adding the center can raise a previously rare length $u$ or $v$ by an entire circle's population. The no-center short result [2066](https://github.com/blakestone-x/math/blob/c4cd108f406b5e57fc12dd4f6d8a4dbd9092f12e/Erdos-132-convex-lattice/two-circles-short-rare-distance-2066/theorem.md) does **not** by itself justify the transfer. We use its signed-angle geometry, identifying the arguments that survive center contamination. The new tests include a third low length, a count of double contacts, and four scalar obstructions.

## 1. The low interval

We prove Theorem A by contradiction. Normalize $m=1$. Denote the sites of radius $v$ by $A$, those of radius $u$ by $B$, their populations by $a,b$ and put $s=a+b$. The number of sites is $s+1$. Assume every short length (meaning in $[1,2)$) that occurs has more than $s+1$ pairs.

Following 2066, use minor angles and write
$$
 C(w)=2v\sin(w/2),\quad T(w)=2u\sin(w/2),\quad
 L(w)^2=(v-u)^2+4uv\sin^2(w/2)
$$
for the outer, inner and mixed distances. All three increase strictly. Put
$$
 \theta_p(z)=2\arcsin(z/(2p)),\quad
 \alpha=\theta_v(1),\quad \eta=\theta_u(1),\quad h=T(2\eta)=2\cos(\eta/2).
$$
If $\eta<30^\circ$, [2037, §§1–4](https://github.com/blakestone-x/math/blob/25279c4d97a49d11cb6332fb74d58626631d5930/Erdos-132-convex-lattice/two-shells-thirty-degree-shortest-2037/theorem.md) already gives a short rare length, including with the center. The order condition there is used to separate the diameter, not for the local short-length argument. Thus
$$
        0<\alpha<\eta,\qquad 30^\circ\le\eta<60^\circ,\qquad
        1<u\le1/(2\sin15^\circ),\qquad u\le h,\qquad h>\sqrt3 .
$$

Each fixed own-circle distance has degree at most two on its circle. As $u,v>1$, the center contributes nothing at one, so some mixed unit pair exists, say $L(\gamma)=1$. Then $0\le\gamma<\eta$, $v-u\le1$. Write $Q$ for the mixed unit count, $g_A,g_B$ for the populations less the respective own unit counts. We have
$$
                             Q>g_A+g_B+1.                         \tag{2}
$$
If $2\gamma>\eta$, every unit edge uses a consecutive gap of the merged order: all rays are distinct; an intermediate site in a mixed unit arc gives a smaller mixed angle, and one on the other circle in an own unit arc requires width at least $2\gamma$. This would give at most $s$ unit edges. Hence $2\gamma\le\eta$. In particular
$$
 v\ge\sqrt{u^2-1/4}+\sqrt3/2>h.                                    \tag{3}
$$
Indeed $L(\eta/2)\ge1$ gives the weak inequality after completing the square and using $v>u$. The two sides of the strict inequality agree at $u=1$ and the left derivative exceeds one, whereas $(2\sqrt{1-1/(4u^2)})'\le1/\sqrt3$.

Call lengths in $[1,h)$ **low**. Every own low pair consumes a consecutive gap on its own circle; an intermediate site requires two steps, of resulting chord at least $h$. Thus all own low pairs together number at most $s$. All center contributions at low lengths total at most $b$, and are possible only at $u$. A short length other than $u,v$ must have a mixed realization. We will repeatedly use the following tests:

1. Three distinct realized low lengths whose mixed realizations all have positive angles in a common interval of width $<\eta$ are impossible. From each pin in $A$, at most one such $B$ target fits on each sign (clockwise or counterclockwise). The pooled count is at most $s+b+2a\le3s$. A length realized only by center or own pairs is allowed in this test; it contributes zero mixed pairs.
2. Two distinct realized low lengths with positive mixed angles differing by $<\alpha$ are impossible **unless one equals $u$**. Their combined mixed count is at most $2\min(a,b)\le s$ by counting from either circle. Without a center contribution, their combined count is at most $2s$.
3. At any realized short length $z\notin\{u,v\}$ with mixed angle $w>0$, forbid simultaneous own and mixed incidences of the same sign at every pin in $A,B$. This suffices for a contradiction: there are two signs per pin, so at most $s$ edges. Indeed such a simultaneous incidence at radius $p$ gives an actual mixed angle $|\theta_p(z)-w|$, impossible if below $\gamma$ or independently forbidden. All the angles of short chords considered here are below $180^\circ$, since $2u>2$ and $u+v>2$.

Each circle has $2g_A$ or $2g_B$ missing signed own unit slots. At $\gamma>0$, assigning each mixed unit incidence on that circle to its own sign, or uniformly to the opposite sign, is injective. Thus $Q>2g_A$ forces at some outer sites an own unit contact toward and at some an own unit contact away from a mixed unit incidence, and likewise for $B$.

## 2. Strict angular cases

At $\gamma=0$, each of the $Q$ common rays has one site of each type. Some such outer site must have an own unit neighbor: otherwise the own outer count is at most $a-Q$, contrary to (2). Likewise for the inner circle. Thus $L(\alpha),L(\eta)$ are realized, low and distinct from one and each other, since their squares are $1+u/v$ and $1+v/u<3$. They have at most $2a$ mixed pairs together (angle difference below $\eta$); one adds $Q\le b$ mixed pairs. The total count is at most $s+b+2a+b=3s$, impossible.

Let $\gamma>0$. As in [2066, §2](https://github.com/blakestone-x/math/blob/c4cd108f406b5e57fc12dd4f6d8a4dbd9092f12e/Erdos-132-convex-lattice/two-circles-short-rare-distance-2066/theorem.md),
$$
 \begin{aligned}
 L(\eta-\gamma)^2&=1+(v/u)(\cos\gamma-\cot(\eta/2)\sin\gamma)<3,\\
 L(\alpha+\gamma)^2&=1+(u/v)(\cos\gamma+\cot(\alpha/2)\sin\gamma)<3.
 \end{aligned}                                                   \tag{4}
$$
Here $v/u<2$ and $(u/v)\cot(\alpha/2)\sin\gamma\le1$. Also $2\gamma\ge\alpha$ implies $\eta<2\alpha$: if $\alpha<30^\circ$ use $L(\alpha/2)\le1$ and $u/v\ge\cos(\alpha/2)-\sqrt3\sin(\alpha/2)$, giving $2(u/v)\cos(\alpha/2)\ge1+2\cos(\alpha+60^\circ)>1$. At larger $\alpha$ the assertion is immediate.

Suppose $2\gamma<\eta$ and $2\gamma\ne\alpha$. We first exclude an own outer unit contact directed toward a mixed unit contact.

* For $2\gamma>\alpha$ this would give $|\alpha-\gamma|<\gamma$.
* For $2\gamma<\alpha$ it realizes $\alpha-\gamma>\gamma$ as a mixed angle. If $\alpha+\gamma$ also occurs, these two angles and $\gamma$ contradict test 1 by (4). Otherwise every mixed unit incidence on $A$ loses the opposite own unit slot, so $Q\le2g_A$ and $Q>2g_B$. Thus $\eta-\gamma$ occurs. Now $\gamma,\alpha-\gamma,\eta-\gamma$ contradict test 1.

In either case $Q\le2g_A$ and $Q>2g_B$, giving mixed angles $\eta-\gamma,\eta+\gamma$. Moreover $\alpha+\gamma$ occurs: each outer site is on at most one mixed unit pair since $2\gamma<\eta$, and losing both own unit slots at those $Q$ sites would give $g_A\ge Q$. Hence the low angles
$$
                   \gamma,\quad\eta-\gamma,\quad\alpha+\gamma
$$
span less than $\eta$. Test 1 forces $\eta=\alpha+2\gamma$. This is impossible for $2\gamma>\alpha$ by $\eta<2\alpha$.

In the remaining equality put $U=\sqrt{u^2-1/4}, V=\sqrt{v^2-1/4}$ and $\sigma=\alpha+\gamma=(\alpha+\eta)/2$. The unit mixed separation is $(\eta-\alpha)/2$, so $(1/2,U),(1/2,V)$ have distance one and $V=U+1$. Reflecting one of these points in the vertical axis gives
$$
                         y=L(\sigma)=\sqrt2 .
$$
No mixed angle strictly between $\gamma,\sigma$ is possible, by test 1 with these endpoints. We recall the signed test of 2066 §2.1 to force $y=u$. Indeed $\alpha<\theta_v(y)<\eta$ because $v/u>\sqrt2$ (integrate the derivative of $\sqrt{x^2+1/4}$ from $U$ to $U+1$ to obtain $v-u>\sqrt3/2$, then use $u<2$). Also $\eta<\theta_u(y)<2\sigma$, using $2u\sin\sigma=(2U+1)/v>\sqrt2$ since $2U^2>3/2$. Thus the angle differences from $\sigma$ at the two radii are respectively below $\gamma$ and strictly between $\gamma,\sigma$. By test 3 and (3) we must have $u=y$.

But now $U=\sqrt7/2$ and
$$
              L(\eta+\gamma)^2=2+2U/u^2=2+\sqrt7/2<h^2=7/2.
$$
This follows by the plus-sign version of the first identity in (4) and $\cos\gamma=(UV+1/4)/(uv),\ \sin\gamma=1/(2uv)$. The two distinct low angles $\eta-\gamma,\eta+\gamma$ differ by $2\gamma<\eta$, so have at most $2a$ mixed pairs together. At one we have $Q\le b$ since $2\gamma<\alpha$. As in the radial case, these three labels total at most $3s$, impossible.

## 3. The outer equality $2\gamma=\alpha$

Here $\alpha<\eta<2\alpha$, and solving the unit equations gives
$$
           v=\frac1{2\sin\gamma},\qquad
           u=\frac{\cot\gamma-\sqrt3}{2},\qquad \gamma<15^\circ .
$$
The angle bound uses $u>1$. Put $y_-=L(\eta-\gamma)$ and $y_+=L(3\gamma)$. By (4) these are low, with $\gamma<\eta-\gamma<3\gamma$. We distinguish the two **mixed** realizations.

* If $\eta-\gamma$ occurs, then $y_-=u$ by test 2. No mixed angle $3\gamma$ occurs by test 1. Consequently $Q\le2g_A$ (opposite slots) and $Q>2g_B$, so $z=L(\eta+\gamma)$ occurs. This gives row I of §5.
* Otherwise $Q\le2g_B$ (same-sign slots), so $Q>2g_A$, and $3\gamma$ occurs. No mixed angle strictly between $\gamma,3\gamma$ occurs by test 1. We must have $y_+=u$, as checked below. Since $Q\le a$, more than half the outer cyclic gaps are unit gaps. Two successive such gaps realize $z=C(4\gamma)=2\cos\gamma$, giving row II of §5.

To verify the second tie, the geometry in [2066, §2.2](https://github.com/blakestone-x/math/blob/c4cd108f406b5e57fc12dd4f6d8a4dbd9092f12e/Erdos-132-convex-lattice/two-circles-short-rare-distance-2066/theorem.md) gives, with $c=\cos\gamma$ and $t=u/v=c-\sqrt3\sin\gamma$,
$$
 y_+^2=1+2tc,\qquad
 2\gamma<\theta_v(y_+)<4\gamma,\qquad 2\gamma<\theta_u(y_+)<6\gamma .
$$
For the two upper bounds use $4c^2>3$ and $t^2(4c^2-1)^2>1+2tc$ respectively; the last difference vanishes at $\gamma=15^\circ$ and increases as $c,t$ increase from those values by differentiation. The angle differences from $3\gamma$ therefore exclude same-sign overlaps except possibly $\theta_u(y_+)=4\gamma$. This would give $4t^2c^2=1+2tc$, hence $\cos(2\gamma+60^\circ)=tc-1/2=(\sqrt5-1)/4$ and $\gamma=6^\circ$. This is outside $u\le1/(2\sin15^\circ)$, by the formula for $u$ above. Now use test 3.

## 4. The inner equality $2\gamma=\eta$

As in 2066 §3,
$$
 15^\circ\le\gamma<30^\circ,\quad
 u=\frac1{2\sin\gamma},\quad v=\frac{\cot\gamma+\sqrt3}{2},\quad
 d=v/u=2\cos(60^\circ-\gamma),\quad \gamma<\alpha<2\gamma.
$$
Indeed $C(\gamma)=d/(2\cos(\gamma/2))<1$. Exclude (1), so $\gamma>15^\circ$. The same-sign own unit slot on $A$ is impossible because $\alpha-\gamma<\gamma$. Hence $Q\le2g_A$ and $Q>2g_B$: a mixed angle $3\gamma$ occurs, with
$$
             Y=L(3\gamma)=2\cos(30^\circ-\gamma),\qquad h<Y<2 .
$$
The center gives a realized low length $u$ strictly between $1,h$; its only possible mixed angle is $\omega=60^\circ-\gamma\in(\gamma,3\gamma)$, since $v/(2u)=\cos\omega$. **There is no other mixed angle between $\gamma$ and $3\gamma$ giving a low length.** Indeed, test 1 would apply to one, $u$ and the new label, whether or not $\omega$ occurs on a mixed pair.

Suppose an outer pin on a mixed unit edge also has an own unit edge. This must be on the opposite sign, giving $\alpha+\gamma$ as a mixed angle. By (4) and $\gamma<\alpha<2\gamma$ it gives a low length strictly between $1,Y$, hence equals $\omega$ in angle. Substituting $\alpha=60^\circ-2\gamma$ in $2v\sin(\alpha/2)=1$ gives $\cos(2\gamma)-1/2=\sin\gamma$, so $\gamma=18^\circ$. This yields row III of §5, with $z=Y$.

Otherwise let $r$ count outer pins meeting a mixed unit pair, and $p$ those with two such contacts. These pins lose both own unit slots, giving $g_A\ge r$. Therefore $Q=r+p$ and (2) force $p>g_B$. Each double uses one inner unit gap of angular size $2\gamma$; it determines its midpoint uniquely, so $p\le b-g_B$. More than half the inner gaps are unit gaps, so two successive ones realize $h$.

Unless $v=Y$, the two labels $h,Y$ cannot both be nonrare. Neither equals $u$ or $v$ by (3), $u<h$ and $v\ne Y$. Both must therefore have mixed pairs; the angle $\sigma$ at $h$ satisfies $\alpha+\gamma<\sigma<3\gamma$ by (4). Consequently $3\gamma-\sigma<\alpha$, bounding the combined mixed count by $2\min(a,b)\le s$. The combined own count is at most $s$ too: at $B$ the own angles lie in $[4\gamma,6\gamma)$ since $T(6\gamma)=3-4\sin^2\gamma>2$. Their difference is below $\eta$, so the same-sign targets would be less than one apart. On radius $q$ their separation is
$$
             \frac{Y^2-h^2}{Y\sqrt{1-h^2/(4q^2)}+h\sqrt{1-Y^2/(4q^2)}} ,
$$
decreasing with $q$, so simultaneous own contacts on a sign are impossible at $A$ as well.

Thus $v=Y$, equivalent to $4\cos(60^\circ-\gamma)\cos(3\gamma)=1$. The left side decreases strictly on $(15^\circ,30^\circ)$ by $\tan(60^\circ-\gamma)<3\tan(3\gamma)$, and equals one at $24^\circ$ by $4\cos36^\circ\cos72^\circ=1$. This gives row IV of §5, with $z=h$ (not the contaminated $Y$).

## 5. Four signed-slot exclusions

Each row has given a realized $z$. The following strict enclosures are in degrees for angles, with $w$ the formal mixed angle at $z$. The displayed decimals are rationals. Exact values of $\gamma$ in rows III and IV are from §4.

| Row | $\gamma$ | $z$ | $w$ | $\theta_v(z)$ | $\theta_u(z)$ |
|---|---:|---:|---:|---:|---:|
| I | $(12.904,12.905)$ | $(1.891,1.895)$ | $(57.54,57.57)$ | $(49,51)$ | $(91,93)$ |
| II | $(11.999,12.001)$ | $(1.955,1.957)$ | $(54,55)$ | $(47,49)$ | $(82,83)$ |
| III | $18$ | $(1.955,1.957)$ | $(53.99,54.01)$ | $(47,49)$ | $(74,75)$ |
| IV | $24$ | $(1.827,1.828)$ | $(64,65)$ | $(54,55)$ | $(95,97)$ |

In every row $u<z<\min(v,2)$, so neither center radius contributes. At the outer pin the angle difference is below $\gamma$. At the inner pin put $\delta=\theta_u(z)-w$. In every row $\gamma<\delta<3\gamma$, and:

* I: $\eta-\gamma<\delta$, since $44.64<\eta<44.66$ and the bounds above hold. Thus $\gamma,\eta-\gamma,\delta$ would be distinct mixed angles at low lengths, spanning less than $\eta$ (use $\delta<3\gamma$ and (4)).
* II: a mixed angle $\delta$ is excluded by the endpoints $\gamma,3\gamma$ as in §3.
* III and IV: $\delta<60^\circ-\gamma=\omega$, so its mixed length would be strictly between one and $u$, impossible by §4.

Thus test 3 gives the final contradiction in all four rows.

**Certification of the table.** The companion [verify.py](verify.py) is a finite rational-arithmetic check, not a search over configurations. In rows I and II the respective equations are
$$
                \frac v{2u}=\cos(\eta-\gamma),\qquad
                \frac v{2u}=\cos(3\gamma).
$$
Their left side increases as $u/v=\cos\gamma-\sqrt3\sin\gamma$ decreases. The right sides decrease: in radian derivatives
$\eta'=\csc^2\gamma/(2u^2\sqrt{1-1/(4u^2)})>2$ since $u<v=1/(2\sin\gamma)$. Thus the two opposite-sign endpoint evaluations for each equation suffice. Compute $u,v$ from §§3–4. Bound $\eta$ by bracketing $T(\eta)=1$. In I use $w=\eta+\gamma$, in III $w=3\gamma$; in both, bound $z^2=L(w)^2$ directly. In II and IV use $z=2\cos\gamma$ and bracket $L(w)^2=z^2$. Bracket the own angles by their chord lengths. All sine arguments after conversion of cosines are in $[0,90^\circ]$; use monotone endpoints and alternating sums through degrees 15 and 17. The checker brackets $\pi$ by the Machin arctangent identity and $\sqrt3$ by squaring. Run `python3 -IB verify.py` with assertions enabled and compare [replay.txt](replay.txt).

## 6. Necessity and transfer

For necessity of the profile exception in Theorem A use the [2066 §4 example](https://github.com/blakestone-x/math/blob/c4cd108f406b5e57fc12dd4f6d8a4dbd9092f12e/Erdos-132-convex-lattice/two-circles-short-rare-distance-2066/theorem.md) with the center added: twelve sites on $u$ at multiples of $30^\circ$ and six on $v$ at angles $15^\circ+60^\circ j$. Its only short labels before adding the center are $1$ and $h=2\cos15^\circ$, with 24 pairs each. The center contributes twelve further pairs at $u=h$ and six at $v>2$, so neither short label is rare on the 19 sites.

For Theorem B the diameter is rare and greater than $2m$, by the support and packing argument of [2037 §1](https://github.com/blakestone-x/math/blob/25279c4d97a49d11cb6332fb74d58626631d5930/Erdos-132-convex-lattice/two-shells-thirty-degree-shortest-2037/theorem.md). If the minimum is rare we are done. Otherwise it must be realized between the two smaller circles: each own-circle contribution is at most its population, the center distances exceed $m$ by hypothesis, and the detached outer radius has radial separation at least $2m$. Theorem A therefore applies with the true global minimum, except at (1). The resulting short rare label gains at most the population of the last circle, since even at equality $R-v=2m$ there are no new mixed pairs below $2m$. It remains rare globally. At (1) use the [2077 profile proposition](https://github.com/blakestone-x/math/blob/4dd9b50bb1b3efded4c7411b03747d2cd7cd772b/Erdos-132-convex-lattice/three-concentric-circles-detached-outer-centerless-2077/profile.md), which explicitly includes the selected center. Its proof does not require a short rare label.

This is a sufficient class toward [Erdős–Pach #132](https://www.erdosproblems.com/132). It makes no claim for the selected-center branch $u=m$, or for all configurations on three circles or arbitrary planar sets.
