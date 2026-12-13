# A $\sqrt3$ separation at the inner gap of three concentric circles

**Theorem.** Let $n\ge19$ distinct sites occupy three concentric circles of increasing radii $r_1,r_2,r_3$, possibly together with the center. Write $m$ for the minimum distance. Suppose
$$
                          r_2-r_1\ge\sqrt3\,m .
$$
If the center is selected, assume also $r_1>m$; without the center there is no lower bound on $r_1/m$. Then two distinct positive distances each occur on at most $n$ unordered pairs.

The separated circle is now **inside** the active pair. The angular packing bound from [the outer-gap result 2088](https://github.com/blakestone-x/math/blob/0014186827a18b76e1b7a1e866c91267da8a8e41/Erdos-132-convex-lattice/three-circles-sqrt-three-outer-gap-2088/theorem.md) cannot simply be reversed. Instead an exact difference of two squared labels gives the signed separation, except at a radial alignment. We also charge missing slots on both active circles. At gap at least $2m$, [2060](https://github.com/blakestone-x/math/blob/0b841ed74c4ffaa71b74d3dd8f8eaae4a2f5404a/Erdos-132-convex-lattice/three-concentric-circles-detached-inner-2060/theorem.md) already gives two rare distances, even when the center is selected and $r_1=m$. Thus we can restrict to gaps below $2m$. This does not settle arbitrary configurations on three circles or the unrestricted [Erdős–Pach problem](https://www.erdosproblems.com/132).

## 1. Angular reduction, including center contamination below $\sqrt3$

Scale $m=1$. Use the notation of 2088 for the active pair: $A$ on radius $v=r_3$, $B$ on $u=r_2$, but $C$ is now on $t=r_1$. Put
$$
  G=u-t\in[\sqrt3,2),\qquad s=a+b,\qquad n=s+c+\epsilon,
$$
where $a,b,c$ are their populations and $\epsilon$ is one if the center is present and zero otherwise. We have $u>\sqrt3$ and if $\epsilon=1$ then $t>1$. As in 2088 §1 the diameter is rare and exceeds two by support and packing. Suppose for contradiction that every other distance has more than $n$ pairs.

Set
$$
 F(w)=2v\sin(w/2),\qquad T(w)=2u\sin(w/2),\qquad
 L(w)^2=(v-u)^2+4uv\sin^2(w/2)
$$
for $AA,BB,AB$ distances and put $\theta_q(x)=2\arcsin(x/(2q))$, $\alpha=\theta_v(1)$ and $\eta=\theta_u(1)$. A sign at a pin chooses clockwise or counterclockwise. Let $e_A,e_B,e_C$ count own unit edges and put $g_A=a-e_A,\ g=b-e_B,\ f=c-e_C$. The only possible mixed unit contacts are $AB$; the center gives none at one. Thus for their count $Q$,
$$
                Q> g_A+g+f+\epsilon,\qquad L(\gamma)=1             \tag{1}
$$
for some $\gamma\in[0,\eta)$. In particular $v-u\le1$.

Call lengths in $[1,\sqrt3)$ low, and pairs in $A\cup B$ active. If no center contribution occurs at a given low length, more than $s$ active pairs are needed there: $C$ can add only its own chords, at most $c$ by degree two. For **any two or three distinct realized low lengths**, respectively, we need more than $2s$ or $3s$ active pairs in total. Indeed, when $\epsilon=1,\ 1<t<\sqrt3$, all low $CC$ chords together number at most $c$: they are consecutive gaps since the two-step chord is $\sqrt{4-1/t^2}>\sqrt3$. The center adds at most $c$ more. In all other cases just count each label separately. Every realized low label has an $AB$ realization: otherwise pool it with one, using at most $s$ active own chords (all consecutive) and $Q\le2\min(a,b)\le s$.

Consequently the two- and three-angle tests of [2088, §1](https://github.com/blakestone-x/math/blob/0014186827a18b76e1b7a1e866c91267da8a8e41/Erdos-132-convex-lattice/three-circles-sqrt-three-outer-gap-2088/theorem.md) apply literally: two positive low $AB$ angles cannot differ by less than $\alpha$ and three cannot span less than $\eta$, by signed counts. Its one-length slot test applies to every low label except possibly the center label $t$.

We detail precisely how the reduction of 2088 §§1–2 is used.

* $2\gamma>\eta$ gives only consecutive active unit pairs. At $\gamma=0$, pooling one and $L(\alpha)$ suffices. For $0<2\gamma<\eta,\ 2\gamma\ne\alpha$ the two- and three-angle tests there force $\eta=\alpha+2\gamma$ with $2\gamma<\alpha$. Both $L(\eta-\gamma)=\sqrt2$ and $L(\eta+\gamma)$ occur. If $u\ge2$, they are low and their angle difference is smaller than $\alpha$ as shown there. When $u<2$ the center is impossible ($u=t+G$), so the one-label exclusion there at $\sqrt2$ suffices.
* For $2\gamma=\alpha$ the same two-angle test forces $Q\le2g$; $Q>2g_A$ then gives $y=L(3\gamma)<\sqrt3$, with no intermediate mixed angle between $\gamma$ and $3\gamma$. The empty-slot transfer of 2088 §2 handles this unless $\epsilon=1$ and $t=y$. In this last case $u=t+G<\sqrt3+2$. The signed contact bounds there are $2\gamma<\theta_v(y)<4\gamma$ and $2\gamma<\theta_u(y)<6\gamma$, so simultaneous own and mixed $y$ on one sign could occur only at $\theta_u(y)=4\gamma$. As in [2066, §2.2](https://github.com/blakestone-x/math/blob/c4cd108f406b5e57fc12dd4f6d8a4dbd9092f12e/Erdos-132-convex-lattice/two-circles-short-rare-distance-2066/theorem.md), this forces $\gamma=6^\circ$. But $u=(\cot6^\circ-\sqrt3)/2>\sqrt3+2$. Thus every signed slot has at most one $y$ contact, and moreover the $Q$ signs on $A$ toward mixed unit neighbors have none. A mixed $y$ target there would be $2\gamma<\eta$ from the existing $B$ target; an own $y$ target would give a mixed angle in $(\gamma,3\gamma)$. The active $y$ count is at most $s-Q/2$. The $CC$ count is at most $f$, being nonunit consecutive gaps. Even with $c$ center pairs the count is below $n$ since $Q\le2g$ and (1) give $Q/2>f$.

## 2. Surviving unit peaks

Thus $2\gamma=\eta$ and
$$
  0<\gamma<30^\circ,\qquad u=\frac1{2\sin\gamma},\qquad
  v=\frac{\cot\gamma+\sqrt3}{2},\qquad
  d=v/u=2\cos(60^\circ-\gamma),\qquad \gamma<\alpha<2\gamma.
$$
The two auxiliary labels are
$$
                  h=T(4\gamma)=2\cos\gamma,\qquad
                  Y=L(3\gamma)=2\cos(30^\circ-\gamma).
$$
Both are strictly between $\sqrt3$ and two. Also $v-u=(\sqrt3-\tan(\gamma/2))/2>\sqrt3-1$, so $v-t>2$; there are no short $AC$ pairs. The same-sign own unit slot at $A$ toward a mixed unit contact is impossible since $\alpha-\gamma<\gamma$. Thus $Q\le2g_A$, and $Q>2g$ gives a mixed angle $\eta+\gamma=3\gamma$ by the opposite slot count. In particular $Y$ occurs.

No length in $(1,\sqrt3)$ occurs. This uses the low-angle exclusion of [2088, §3](https://github.com/blakestone-x/math/blob/0014186827a18b76e1b7a1e866c91267da8a8e41/Erdos-132-convex-lattice/three-circles-sqrt-three-outer-gap-2088/theorem.md), which also works when $h=Y$: up to and including that exclusion only $Y>\sqrt3$ is used, not the ordering of $Y,h$. Explicitly every further low label has angle $\sigma\in(\gamma,3\gamma)$, so the three-angle test permits only one. Pool it with one; the active incidence count exceeds $4s$ by §1 above. The triple-sign argument there uses only this inequality and the angle geometry: both mixed contacts and one own contact must share a sign on $B$, the two mixed targets give a shorter chord forcing $\sigma=\alpha+\gamma$, and every such triple injects into a sign with just a mixed unit contact on $A$. The pooled degree bound $4s$ contradicts §1. Thus if the center is included, $t\ge\sqrt3$.

A site on $A$ with any mixed unit contact has no own unit edge (an opposite one would give $1<L(\alpha+\gamma)<\sqrt3$ by 2088 (3)). No $B$ site has two mixed unit neighbors since $F(2\gamma)=d\in(1,\sqrt3)$. Let $P$ count $A$ sites with **two** mixed unit neighbors, called double peaks. As each of the $Q-P$ incident $A$ sites has no own unit edge, $g_A\ge Q-P$. The double peaks give disjoint pairs of endpoints of inner unit gaps, so
$$
               b/2\ge P>g+f+\epsilon,\qquad Q/2\ge P.           \tag{2}
$$
In particular $b-g>b/2$, so two successive unit gaps on $B$ realize $h$.

### 2.1. The coincident case $\gamma=15^\circ$

Here $u=2\cos15^\circ,\ v=1+\sqrt3$ and $t\le u-\sqrt3<1/2$, so $c=f=1$ and there is no center. We specify the small adaptation of [2088, profile §§2,4–5](https://github.com/blakestone-x/math/blob/0014186827a18b76e1b7a1e866c91267da8a8e41/Erdos-132-convex-lattice/three-circles-sqrt-three-outer-gap-2088/profile.md). In the notation there, $d$ is our $P$ and its $f=1$ is known outright here. The gap bound (P2), unit ledger (P3) and isolated-pin width bounds there need only the absence of $(1,\sqrt3)$, (1) and these active radii. The unit matching on $C$ is automatic, so (P5) holds without that file's two-step proof. As there $b\ge10$; at $b=10,g=2$ the necessary $d=5,\ell=0$, no isolated pins and $n=19$ would require $c=4$, impossible. Therefore $B$ is on the dodecagonal grid and the $A$ sites meeting unit pairs occupy at most six nonadjacent positions of the shifted grid. At $b=10,11$ there are at most one, zero other $A$ sites respectively, giving $n\le18$. At $b=12$ we need the full six apices. The mixed $75^\circ$ length has exactly twelve active pairs by the distance table there, and gains at most four from a single extra site. It is distinct from the diameter since $BB$ includes an antipodal pair of greater length. This is impossible.

## 3. The active deficit at two longer labels

Suppose $\gamma\ne15^\circ$. Initially $J$ denotes the interval with endpoints $h,Y$. For $t\ge1$ we instead take the **larger** interval $J=[\sqrt3,h]$: indeed $u\ge1+\sqrt3$, so $\gamma<11^\circ$ and $Y<h$. In this latter case $\alpha>3\gamma/2$, since $d<1.32$ and
$$
       F(3\gamma/2)=d\,\frac{\sin(3\gamma/4)}{\sin\gamma}
                     <1.32\cdot .75/.993<1
$$
by the cubic lower bound for sine on this range.

On either active circle, each signed slot has at most one own contact in $J$ and at most one mixed $AB$ contact. For the original interval these are the first estimates of 2088 §4 (the own angles on $B$ straddle or meet $4\gamma$ and lie in $(2\gamma,6\gamma)$; the mixed angles straddle or meet $3\gamma$ and lie in $(\alpha+\gamma,4\gamma)$). In the enlarged interval the $B$ own angles are between $2\gamma$ and $4\gamma$, and the mixed span is below $3\gamma-\alpha<\alpha$ by the stronger step bound. Own separation on a common sign only becomes tighter at larger radii, by the same-sign chord formula in 2088 §4.

As in 2088 §4, the $Q$ signs on $A$ toward $B$ unit neighbors forbid own contacts in $J$. Indeed for $z\in J$, $F(2\gamma)=d<\sqrt3\le z$, and
$$
      1<L(\theta_v(z)-\gamma)^2\le L(\theta_v(2)-\gamma)^2
          =1+4\cos\gamma/d-2\sqrt{1-1/v^2}<3.
$$
On each such sign only $Y$ can be mixed: the two $B$ targets would have separation below $3\gamma$, hence chord below $3/2$, necessarily one.

There is a further loss on $B$ when $\gamma<15^\circ$, the only case needing it. For a sign with an own unit edge, a mixed $J$ target must again be at $Y$. Indeed its angle $\sigma\in(\alpha+\gamma,4\gamma)$ gives the mixed separation $\sigma-2\gamma\in(0,2\gamma)$ with the own unit target, and $L(2\gamma)<L(\alpha+\gamma)<\sqrt3$. Thus $\sigma=3\gamma$. Each of these $Y$ contacts gives an $AB$ unit pair using that own unit target, injectively since this mixed unit pair determines the sign and original pin $2\gamma$ back. Thus among the $2e_B$ own unit signs at most $Q$ can have a mixed $J$ contact. More specifically the $2P$ signs on $B$ pointing across double-peak bases cannot have one: their existing mixed unit partner and proposed mixed $Y$ target would give the chord $F(2\gamma)=d$.

Write $E(J)$ for the pooled active count. Subtracting signed shortages from $4s$ gives
$$
 E(J)\le2s-Q/2;\qquad
 E(J)\le 2s-\max(e_B,2P)\quad(\gamma<15^\circ).               \tag{3}
$$
Indeed on $B$ we can subtract either $2e_B-Q$ or $2P$ in addition to $Q$ on $A$. Also when $\gamma<15^\circ$,
$$
                           E(Y)\le s-P .                       \tag{4}
$$
For this single label both active own angles are strictly between $2\gamma,4\gamma$ (use $d<Y<h$), so own and mixed $Y$ cannot share a sign. The $2P$ double-base signs cannot have even an own $Y$ since $Y<h$ and a unit edge already uses their consecutive gap.

When $\gamma>15^\circ$ there is just one $C$ site and no center, as in §2.1. Here (2) gives $Q/2\ge P\ge2$. The two labels $h,Y$ can gain at most four pairs together, two $BC$ per label. By (3) their total is at most $2s-2+4=2n$, a contradiction. Henceforth $\gamma<15^\circ$.

## 4. The detached circle

For $t\ge1$ the only realized labels in $J=[\sqrt3,h]$ are $Y,h$. To see this, own $CC$ edges in $J$ together have degree at most two, since even on radius one the same-sign separation of a $\sqrt3$ target and a target strictly below two gives distance less than one. For higher radii this separation decreases. For a $BC$ pair of angle $w$ in $J$,
$$
                      4ut\sin^2(w/2)<4-G^2\le1 ;
$$
hence $w<\theta_t(1)$ and there are at most two such contacts at any $B$ pin (a zero-angle contact excludes all others). Including up to $c$ center pairs, the total is at most
$$
            2s-e_B+c+2b+c = 2s+b+g+2c <3n
$$
by $g<P\le a$. This proves the assertion because both endpoints $Y,h$ of the original interval occur.

At precisely the two lengths $Y,h$, the same bound of two $BC$ contacts per **$C$** pin holds whenever $G<Y$. This requires a different reason. Denote the two possible angles by $w_Y<w_h$. The amplitude identity
$$
                  h^2-Y^2=1-Y/u
$$
follows from $u=1/(2\sin\gamma)$ and subtraction. Thus two $B$ targets on the same sign would have squared mutual distance
$$
   4u^2\sin^2((w_h-w_Y)/2)
      \le \frac ut(h^2-Y^2)
      =\frac{u-Y}{t}<1,                                      \tag{5}
$$
where $\sin^2(x-y)\le\sin^2 x-\sin^2 y$ for $0\le y\le x\le90^\circ$, and $t=u-G$. If either angle has no solution the bound is immediate. When $G=Y$, one can instead have **three** contacts: radial at $Y$ and at angles $\pm\eta$ for $h$. We count radial incidences separately below.

Every $CC$ pair at $h$ or $Y$ uses a single nonunit gap except possibly a pair across two unit steps on $C$. Indeed for $t\ge1$ three steps have chord at least two ($3-1/t^2\ge2$ at three minimum steps); two steps including a nonunit one need angular width at least $\theta_t(1)+\theta_t(\sqrt3)>\theta_t(h)$ by the same-sign separation estimate. When $t<1$, a unit and a step of length at least $\sqrt3$ cannot fit on a semicircle, and two unit steps on such an arc have chord below $\sqrt3$ (at $t=1$ it is exactly $\sqrt3$). The assertion includes the case of an antipodal chord on $C$ by choosing either semicircle.

Let the two-step label of $C$ be $h_C=\sqrt{4-1/t^2}$ when $t\ge1$. It is strictly below $h$. So the only possible exception to the bound of $f$ own $CC$ pairs at $h,Y$ is
$$
                            t\ge1,\qquad h_C=Y .                \tag{6}
$$
Without (6), when $G\ge Y$ and $t=Y$ is **not** a selected-center label, (4) already suffices: the $Y$ gains are at most $f+c$ ($BC$ only radial, if present), and $P>f$. In fact when $G>Y$ this works even at a center tie $t=Y$ since there are then no $BC$ pairs at $Y$. When $G<Y$ and neither label is a selected-center distance, their combined gains are at most $f+2c$ by (5), which (3) absorbs. We handle the two possible obstructions separately.

## 5. A center at one of the tested lengths

Assume $\epsilon=1$, $t\in\{Y,h\}$. Then $t\ge\sqrt3$ and $\gamma<11^\circ$, so
$$
              Y<2\cos19^\circ<\sqrt{11/3}\le h_C<h .
$$
By §4 the $C$ unit edges form a matching, as otherwise $h_C$ is a third label in $J$. In particular $e_C\le c/2$. In fact $c\le8$: every unit gap exceeds $28^\circ$ since $t<2$, and every other gap exceeds $51^\circ$ since $2t\sin(51^\circ/2)<\sqrt3$. Nine sites would require at least $4\cdot28+5\cdot51>360$ degrees. For $G<Y$, using (3), (5), and (2), the two counts total at most
$$
           2s-2P+f+2c+c \le 2n+e_C-2g-6\le2n.
$$

The only case left here is $G=Y=t$ with $u=2Y$. Let $r$ count radial $BC$ pairs. We have $c\le7$ since $\theta_t(1)>30^\circ$ by $Y<2\cos19^\circ<2\cos15^\circ$, and nonunit gaps have width at least $60^\circ$ because no label between one and $Y=t$ is possible. Also $g\ge1$: a full $B$ unit cycle would make $\gamma$ a rational multiple of $\pi$, whereas $u=2Y$ gives $\sin(30^\circ-2\gamma)=1/4$. Twice this sine would be a rational algebraic integer (a sum of roots of unity), impossible.

For $\lambda=\theta_t(1)$, two aligned sites of $C$ separated by a unit edge require missing $B$ unit slots at their radial partners, on the signs pointing toward one another. Otherwise two $B$ sites would have chord
$$
                   T(\lambda-\eta)=2\cos\gamma-\cos(\lambda/2)
                                 \in(1,\sqrt3).
$$
Indeed $\sin(\lambda/2)=2\sin\gamma$ gives $\lambda>2\eta$ and $\lambda<60^\circ$. These signed charges are injective: the radial partner and specified sign fix the original $C$ edge. Thus at most $g$ matching edges have both endpoints aligned, giving $r\le c-e_C+g=f+g$. Pool $h,Y$: there are at most $2c+r$ possible $BC$ pairs, so the count is at most
$$
          2s-2P+f+2c+r+c
             \le 2n+e_C+r-2g-6
             \le 2n+c-g-6\le2n .
$$

## 6. When the detached two-step equals $Y$

Assume (6). The center is absent by §5's bound $h_C>Y$ whenever $t\ge\sqrt3$, and the earlier exclusion of $1<t<\sqrt3$ with a center. When $G>Y$ use (4) and at most $c$ own $CC$ pairs at $Y$. Thus $G\le Y$. We have
$$
       t=\frac1{2\sin(30^\circ-\gamma)},\qquad
       G=\frac1{2\sin\gamma}-\frac1{2\sin(30^\circ-\gamma)} .
$$
The gap decreases strictly, and $Y$ increases. Substitution at $8.8^\circ$ and $9.2^\circ$ gives
$$
             8.8^\circ<\gamma<9.2^\circ,\qquad
             41.6^\circ<\lambda=60^\circ-2\gamma<42.4^\circ .
$$
Consequently $f\ge1$ (a full turn cannot have an integer number of these steps), nonunit gaps exceed $75^\circ$ since $t<1.42$ and $2(1.42)\sin37.5^\circ<\sqrt3$, and $c\le7$ since $7\cdot41.6+75>360$. We also have $g\ge1$: a full $B$ cycle forces $\gamma=9^\circ$ and $b=20$, but then any $C$ site has a $B$ site within $9^\circ$, giving squared distance at most $G^2+4ut\sin^2(4.5^\circ)<Y^2$ and at least three, contrary to §4.

If there are no consecutive $C$ unit gaps, the $f$ bound on $CC$ at the two labels holds and the center-free arguments of §4 finish. Otherwise the $CC$ count at the two labels is at most $c-1$: at most $f$ single nonunit gaps plus at most $e_C-1$ adjacent pairs of unit gaps since $f\ge1$. If $G<Y$, use $P\ge3$ and (3), (5):
$$
                2s-2P+(c-1)+2c\le2n.
$$

Finally consider the double equality $G=Y=h_C$. Again let $r$ be the radial $BC$ count. At least $e_C-2(c-r)=2r-c-f$ unit edges on $C$ have both endpoints aligned. Each costs two missing $B$ unit signs as in §5, now because $23.2^\circ<\lambda-\eta<24.8^\circ$ and
$$
              1<T(\lambda-\eta)<\sqrt3
$$
by the angular bounds above. Thus $2r-c-f\le g$. At $Y$ alone, (4), (2) give at most
$$
       s-P+(c-1)+r
            \le n-2+\left\lfloor\frac{c-g-f}{2}\right\rfloor\le n ,
$$
the final contradiction.

**Reproduction and limits.** Run `python3 -IB verify.py` with assertions enabled and compare [replay.txt](replay.txt). It checks the strict scalar margins, resonance ranges and finite counting implications; no real configuration search is used. In particular this argument has not treated the selected-center minimum $t=m$ below the separation of $2m$.
