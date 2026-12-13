# Extending a detached outer circle down to the $\sqrt3$ gap

**Theorem.** Suppose $n\ge19$ distinct points occupy three concentric circles of positive radii $u<v<R$, with center not selected. Let $m$ be their minimum distance. If
$$
                     u>m,\qquad R-v\ge\sqrt3\,m,
$$
then at least two different distances occur on at most $n$ unordered pairs. The conclusion also holds when the center **is** selected if $u\ge2m$ or if $u=m/(2\sin15^\circ)$ and $v/u=\sqrt2$.

The proof does not appeal to a short rare label on the inner two circles and simply add the third: it could contribute new mixed pairs even below $2m$. Instead it uses tests below $\sqrt3\,m$, a compensation between two longer labels, and a [separate proof at the coincident-label profile](profile.md). This extends part of the range of [2077](https://github.com/blakestone-x/math/blob/4dd9b50bb1b3efded4c7411b03747d2cd7cd772b/Erdos-132-convex-lattice/three-concentric-circles-detached-outer-centerless-2077/theorem.md); that result includes smaller inner radii when uncentered, but requires $R-v\ge2m$. No arbitrary three-circle or unrestricted [Erdős–Pach #132](https://www.erdosproblems.com/132) solution is claimed.

## 1. Low mixed angles

Normalize $m=1$. Denote the sites of radii $u,v,R$ by $B,A,C$, of sizes $b,a,c$; put $s=a+b$. The diameter $D$ is rare by the support-direction argument: every ordered diameter pair gives the unique two extrema on an open interval of directions, while both extrema together change at most $2n$ times per turn. Also $D>2$: disjoint open half-unit disks about the sites fit in a square of side $D+1$. Suppose for contradiction that all other distances occur on more than $n$ pairs.

At the exceptional profile in the statement apply [profile.md](profile.md), with or without the center. Henceforth the center, if present, contributes no pairs at lengths below two. We use signed slots and angular reductions from [2037](https://github.com/blakestone-x/math/blob/25279c4d97a49d11cb6332fb74d58626631d5930/Erdos-132-convex-lattice/two-shells-thirty-degree-shortest-2037/theorem.md) and [2066](https://github.com/blakestone-x/math/blob/c4cd108f406b5e57fc12dd4f6d8a4dbd9092f12e/Erdos-132-convex-lattice/two-circles-short-rare-distance-2066/theorem.md), supplying the needed version here. Write
$$
 F(w)=2v\sin(w/2),\quad T(w)=2u\sin(w/2),\quad
 L(w)^2=(v-u)^2+4uv\sin^2(w/2)
$$
for $AA,BB,AB$ distances at a minor angle $w$, and put
$$
 \theta_p(z)=2\arcsin(z/(2p)),\quad
 \alpha=\theta_v(1),\quad \eta=\theta_u(1),\quad 0<\alpha<\eta<60^\circ.
$$
Low lengths are those in $[1,\sqrt3)$. Each realized low label gets at most $c$ pairs using $C$, all own chords there (a fixed chord graph has degree at most two). Thus it requires more than $s$ pairs within $A\cup B$ and has a mixed $AB$ realization. In §§1–3, “mixed” refers to $AB$.

Each own low pair uses a consecutive gap of its circle since two minimum steps give a chord at least $2\cos(\eta/2)>\sqrt3$. Thus all low own pairs on $A,B$ together number at most $s$. In particular, with a signed slot meaning a choice of initial pin and clockwise or counterclockwise direction, we have three tests:

* Two low mixed angles, positive and differing by $<\alpha$, are impossible: their combined mixed count is at most $2\min(a,b)\le s$, one per sign from each pin of either circle.
* Three positive low mixed angles spanning $<\eta$ are impossible: at most $2a$ mixed pairs, one per sign from $A$.
* One low label with positive mixed angle is impossible if no pin has simultaneous own and mixed contacts on a sign at that label. Its total incidence count on $A\cup B$ would be at most $2s$. This conclusion remains true if each slot with both contacts maps injectively to a slot with no contact.

Write $Q$ for the mixed unit count and $e_A,e_B,e_C$ for the own unit counts, with $g_A=a-e_A,g_B=b-e_B,g_C=c-e_C$. We have
$$
                      Q>g_A+g_B+g_C .                           \tag{2}
$$
Let $L(\gamma)=1$, so $0\le\gamma<\eta$ and $v-u\le1$. No mixed angle is below $\gamma$. For $\gamma>0$ assigning each mixed unit incidence at one circle to its own sign or uniformly to the opposite sign is injective. There are only $2g_A,2g_B$ missing signed own unit slots respectively, so $Q>2g_A$, for instance, forces both some own unit toward a mixed unit contact and some own unit away.

If $2\gamma>\eta$, all unit pairs on $A\cup B$ are consecutive in the merged angular order: an intervening site in a mixed unit arc shortens the mixed separation, while an opposite-circle site in an own unit arc needs width at least $2\gamma$. This gives at most $s$ active unit pairs. Hence $2\gamma\le\eta$. If $\gamma=0$, some outer site on a common ray has an own unit neighbor by (2); otherwise $g_A\ge Q$. Thus $L(\alpha)^2=1+u/v<2$ is realized. At the $Q$ common rays the outer pins cannot have mixed contacts at $\alpha<\eta$. So the two labels together have mixed count at most $Q+\min(2a-2Q,2b)\le s$, a contradiction.

## 2. Reaching the inner equality

For $\gamma>0$ note
$$
 \begin{aligned}
 L(\eta-\gamma)^2&=1+(v/u)(\cos\gamma-\cot(\eta/2)\sin\gamma)<3,\\
 L(\alpha+\gamma)^2&=1+(u/v)(\cos\gamma+\cot(\alpha/2)\sin\gamma)<3
 \end{aligned}                                                     \tag{3}
$$
since $v/u<2$ and $\sin\gamma\le1/(2u)$. Also $2\gamma\ge\alpha$ implies $\eta<2\alpha$: this is immediate if $\alpha\ge30^\circ$, while otherwise $L(\alpha/2)\le1$ implies $u/v\ge\cos(\alpha/2)-\sqrt3\sin(\alpha/2)$, so $2(u/v)\cos(\alpha/2)\ge1+2\cos(\alpha+60^\circ)>1$.

If $2\gamma\ne\alpha$, same-sign mixed and own unit contacts at $A$ are impossible. Indeed $|\alpha-\gamma|$ is either below $\gamma$ or gives a second low angle within $\alpha$ of it. Thus $Q\le2g_A$, and $Q>2g_B$ forces mixed angles $\eta-\gamma,\eta+\gamma$. If $\alpha<2\gamma<\eta$, then $\eta-2\gamma<\alpha$ contradicts the two-angle test. If $2\gamma<\alpha$, the mixed angle $\alpha+\gamma$ also occurs: each outer pin meets at most one mixed unit pair ($2\gamma<\eta$), and if none had an opposite own unit edge we would have $g_A\ge Q$. The three angles $\gamma,\eta-\gamma,\alpha+\gamma$ are low by (3) and span less than $\eta$, forcing $\eta=\alpha+2\gamma$.

In this equality write $U=\sqrt{u^2-1/4}, V=\sqrt{v^2-1/4}$. Then $(1/2,U),(1/2,V)$ are separated in angle by $(\eta-\alpha)/2=\gamma$, so $V=U+1$. Reflecting one in the vertical axis gives $y=L(\eta-\gamma)=\sqrt2$. Also
$$
                     L(\eta+\gamma)^2=2+2U/u^2,
$$
by replacing the minus sign in the first line of (3) and using $\sin\gamma=1/(2uv)$, $\cos\gamma=(UV+1/4)/(uv)$. When $u\ge2$, the last square is below three, so the two angles $\eta\pm\gamma$ contradict the two-angle test. If $u<2$ use the signed test of [2066, §2.1](https://github.com/blakestone-x/math/blob/c4cd108f406b5e57fc12dd4f6d8a4dbd9092f12e/Erdos-132-convex-lattice/two-circles-short-rare-distance-2066/theorem.md). Explicitly $v-u>\sqrt3/2$ by integrating the derivative of $\sqrt{x^2+1/4}$ from $U$ to $U+1$, so $v/u>\sqrt2$. Hence $\alpha<\theta_v(y)<\eta$, and $\eta<\theta_u(y)<2(\eta-\gamma)$ since $2u\sin(\eta-\gamma)=(2U+1)/v>\sqrt2$. The angle differences from $\eta-\gamma$ are below $\gamma$ on $A$ and strictly between $\gamma$ and $\eta-\gamma$ on $B$. A same-sign overlap at $y$ would thus require either a mixed separation below $\gamma$ or an intermediate mixed angle excluded by the two-angle test with $\gamma$. This proves the contradiction.

### The outer equality $2\gamma=\alpha$

The mixed angle $\eta-\gamma$ is impossible by (3) and $\eta<2\alpha$. Hence $Q\le2g_B$, so $Q>2g_A$ forces the angle $3\gamma$ at a low label $y=L(3\gamma)$. No mixed angle strictly between $\gamma$ and $3\gamma$ can occur. With $q=\cos\gamma$, $\tau=u/v=q-\sqrt3\sin\gamma$, one has $\gamma<15^\circ$ by $u>1$ and
$$
     y^2=1+2\tau q,\qquad
     2\gamma<\theta_v(y)<4\gamma,\qquad
     2\gamma<\theta_u(y)<6\gamma.
$$
For the upper bounds use $4q^2>3$ and $\tau^2(4q^2-1)^2>1+2\tau q$. The last difference vanishes at $\gamma=15^\circ$ and increases strictly with either $q$ or $\tau$ above those starting values, by differentiation.

At $A$ the own angle differs from $3\gamma$ by less than $\gamma$, precluding a same-sign mixed contact. At $B$ the difference can only be $\gamma$ for an overlap, since it is below $3\gamma$. Thus an excess would require $\theta_u(y)=4\gamma$. Orient that signed excess as $B$ at angle $0$ seeing $A$ at $3\gamma$ and $B$ at $4\gamma$. Assign it to the sign at the $A$ target pointing toward $4\gamma$. That sign is empty at $y$: a mixed $y$ target would be only $2\gamma<\eta$ from the existing $B$ target at $4\gamma$; an own $y$ target gives a forbidden mixed angle $\theta_v(y)-\gamma$ with that same $B$ target. The assignment is injective because the image pin and sign determine the original pin, $3\gamma$ back, and its sign. The third test supplies the contradiction. In particular the six-degree resonance does not require using a label near two.

## 3. The peak geometry $2\gamma=\eta$

It remains that $0<\gamma<30^\circ$ and $2\gamma=\eta$. This implies
$$
 u=\frac1{2\sin\gamma},\quad v=\frac{\cot\gamma+\sqrt3}{2},\quad
 d=v/u=2\cos(60^\circ-\gamma),\quad \gamma<\alpha<2\gamma .
$$
The last bounds use $F(\gamma)=d/(2\cos(\gamma/2))<1$. We have
$$
 h=T(4\gamma)=2\cos\gamma,\qquad Y=L(3\gamma)=2\cos(30^\circ-\gamma).
$$
These are distinct, both in $(\sqrt3,2)$, since $\gamma=15^\circ$ was handled separately. The angle $3\gamma=\eta+\gamma$ occurs by the first paragraph of §2. Also $v-u=(\sqrt3-\tan(\gamma/2))/2>\sqrt3-1$, so $R-u>2$; pairs shorter than two involving $C$ are only $AC$ or $CC$.

**No length in $(1,\sqrt3)$ occurs.** This is the signed-gap argument of [2066, §3.1](https://github.com/blakestone-x/math/blob/c4cd108f406b5e57fc12dd4f6d8a4dbd9092f12e/Erdos-132-convex-lattice/two-circles-short-rare-distance-2066/theorem.md), here on a smaller interval and for the full range of $\gamma$. We give the details. Every such label has a mixed angle $\sigma\in(\gamma,3\gamma)$ since $Y>\sqrt3$. At most one such label $z$ exists by the three-angle test. Pool $1,z$ on $A\cup B$. The incidence count exceeds $4s$, so some sign at a pin has three contacts, necessarily the two mixed contacts and one own, and the pin must be on $B$ because $\sigma-\gamma<\eta$. The two $A$ targets have chord $F(\sigma-\gamma)<z$. Indeed the radian derivative of $F(x-\gamma)$ on $[\gamma,3\gamma]$ is at least $v\cos\gamma>\sqrt{uv}$ (since $d\cos^2\gamma>1$), while that of $L(x)$ is at most $\sqrt{uv}$. At the right endpoint $F(2\gamma)=d<Y$. To check $d\cos^2\gamma>1$, the logarithm of $2\cos(60^\circ-\gamma)\cos^2\gamma$ is strictly concave with endpoint values $0$ and $\log(3\sqrt3/4)>0$.

The chord between the two targets must be one, forcing $\sigma=\alpha+\gamma$. An own unit contact in the triple would now give mixed separation $\alpha-\gamma<\gamma$. Thus the own angle is $\theta_u(z)\in(2\gamma,4\gamma)$, below $2\sigma$. Its difference from $\sigma$ gives a smaller mixed length, necessarily one. As $\alpha<2\gamma$, we must have $\theta_u(z)=\sigma+\gamma$. Subtract to obtain
$$
 z^2-1=T(\sigma+\gamma)F(\sigma-\gamma)=z.
$$
In particular $z\ne d$, for otherwise $z=T(\alpha+2\gamma)=\cos(\alpha/2)+\cos\gamma/d<1+1/d=z$.

Send each triple to the sign at the $A$ endpoint of its mixed unit edge pointing back toward the initial pin. This is injective. The sign has no second mixed contact since $\sigma-\gamma<\eta$, nor an own unit edge. An own $z$ edge there would have $\alpha<\theta_v(z)<2\alpha$ and hence $0<\theta_v(z)-\gamma<\sigma$, giving a smaller mixed length, necessarily one. But then $\theta_v(z)=2\gamma$, or $z=d$, impossible. Each triple is therefore paid by a sign with only one contact. The total degree is at most $4s$, a contradiction.

In consequence, a site of $A$ with a mixed unit contact cannot have an own unit neighbor on **either** side: the opposite slot would give mixed angle $\alpha+\gamma$ at a forbidden length by (3). Each $B$ pin has at most one mixed unit contact since two give $F(2\gamma)=d\in(1,\sqrt3)$. Write $p$ for the number of double-contact sites of $A$ and $r$ for those with at least one such contact. Then $Q=r+p$, $g_A\ge r$, and
$$
                    b/2\ge p>g_B+g_C,\qquad Q/2>g_C.               \tag{4}
$$
Each double uses a distinct inner unit gap (its midpoint determines the outer site). Thus $b-g_B\ge p>g_B$, and two successive inner unit gaps occur. So $h$ is realized as well as $Y$.

## 4. Paying for the extra mixed pairs

Consider the closed interval $J$ with endpoints $h,Y$. The own angles of all labels in $J$ on $B$ are in $(2\gamma,6\gamma)$, with the endpoint $h$ at $4\gamma$, since $T(6\gamma)=3-4\sin^2\gamma>2$. Their span is strictly below $2\gamma=\eta$. Thus on each sign at most one own contact in $J$ is possible. The same holds on $A$ and $C$: for two labels $z\le y$ the distance of same-sign targets on a circle of radius $q$ is
$$
             \frac{y^2-z^2}{y\sqrt{1-z^2/(4q^2)}+z\sqrt{1-y^2/(4q^2)}},
$$
decreasing with $q$.

The formal $AB$ angles of $J$ span less than $\alpha$: one is $3\gamma$ and the other, $\sigma_h$, lies in $(\alpha+\gamma,4\gamma)$ by (3) and $L(4\gamma)>T(4\gamma)$. So there is at most one mixed $AB$ contact per sign as well. All active pairs in $J$ together thus number at most $2s$. As for $AC$, the angular separation $w$ at any such pair satisfies
$$
              4vR\sin^2(w/2)<4-(R-v)^2\le1,
$$
so $w<\alpha$. There are at most two such $A$ targets at each $C$ pin, one per sign (a zero-angle target excludes all others). Thus $J$ has at most $2s+3c$ pairs in all and cannot have three realized labels. In particular the only ones are $h$ and $Y$.

We sharpen the active count. Each of the $Q$ signed slots at an $A$ pin directed to a mixed unit neighbor can have **no own contact and no mixed $h$ contact** in $J$. An own contact of length $z\in J$ would give a mixed angle $\theta_v(z)-\gamma>\gamma$ since $F(2\gamma)=d<\sqrt3$, at a length strictly less than $\sqrt3$. For this upper bound note that $F$ is increasing, so it suffices to check at $z=2$. Direct substitution gives
$$
         L(\theta_v(2)-\gamma)^2-1
          =4\cos\gamma/d-2\sqrt{1-1/v^2}<2 .
$$
Indeed after rearrangement use $(\cos\gamma-\sqrt3\sin\gamma)^2<d^2-4\sin^2\gamma$, whose strict margin is $4\sin\gamma(\sqrt3\cos\gamma-\sin\gamma)$. A mixed $h$ contact would give two inner targets of chord $T(\sigma_h-\gamma)<T(3\gamma)<3/2$, which is not one since $\sigma_h\ne3\gamma$. This too is impossible. Subtracting one unit of degree capacity at each of the $Q$ signs gives
$$
                        \#(AA,AB,BB\text{ pairs in }J)\le 2s-Q/2 . \tag{5}
$$

Write $\lambda=\theta_R(1)$ and $h_C=2\cos(\lambda/2)>h$ for the outer two-step label. If $Y<h_C$ every own $C$ chord in $J$ uses a nonunit consecutive gap, whence there are at most $g_C$. If $Y>h_C$, two consecutive unit gaps of $C$ would realize a third label in $J$. Without them, any own $C$ chord in $J$ again has no intermediate site: two steps including a nonunit step need angular width at least $(1+\sqrt3)/R$, while the angle for a length below two is less than $2/(R\sqrt{1-1/R^2})$ by $R>3$. Thus in either strict case the pooled count is at most
$$
                   2s-Q/2+g_C+2c<2(s+c)
$$
by (4), a contradiction.

**Two-step equality.** Suppose $Y=h_C$, so $R=1/(2\sin(30^\circ-\gamma))$. Then $\gamma>22^\circ$: the difference $R-v$ increases strictly with $\gamma$ and at $22^\circ$ is below $\sqrt3$. In particular $u<1.34,\ v<2.11$, $b\le8$, and any nonunit gap on $B$ exceeds $80^\circ$ since $2(1.34)\sin40^\circ<\sqrt3$. We have $g_C\ge1$. Otherwise $C$ is a full unit cycle with step $\lambda<18^\circ$ (use $R>2\sqrt3$). The first step multiple reaching $110^\circ$ and the next, still below $180^\circ$, give two different lengths above $R+v$ since $2\sin55^\circ>1+v/R$ using $v<2.11,\ R\ge v+\sqrt3$. Only $CC$ pairs contribute there; both lengths are rare.

If $g_B=0$, every $A$ site lies at a midpoint between two consecutive $B$ sites by the minimum mixed separation, and hence has no own unit edge. If $g_B>0$, then $b\le7$ by the nonunit gap bound. An own unit edge on $A$ would give $g_A\ge r+1$ since it is confined to the nonempty proper subset of sites without mixed unit contacts, using only consecutive gaps. By (2) this forces $p>1+g_B+g_C\ge3$, impossible for $b\le7$. Thus in every case $A$ has no own unit edge. All distinct $A$ sites are therefore separated by at least $\sqrt3$. But from a $C$ pin any two $A$ targets in $J$ have distance below $2\sqrt{v/R}<\sqrt3$ by the bound on $w$ above. There can be at most one, so $J$ has at most $2s+c+c$ pairs even without (5), the final contradiction.

**Reproduction and scope.** The [profile proof](profile.md) is a separate gate at $\gamma=15^\circ$. Run `python3 -IB verify.py` with assertions enabled and compare [replay.txt](replay.txt). It checks strict scalar inequalities, the resonance transfer, gap ledgers and the exceptional distance table; the continuous arguments do not assume a finite angular grid before one is deduced.
