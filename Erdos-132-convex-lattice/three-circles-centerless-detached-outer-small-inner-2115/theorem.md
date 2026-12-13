# An outer $\sqrt3$ gap when the inner radius is small

**Theorem.** Let $n\ge19$ distinct planar sites occupy three concentric circles of positive radii $u<v<R$, **without** their common center, and let $m$ be their minimum distance. Suppose
$$
                           u\le m,\qquad R-v\ge\sqrt3\,m.
$$
Then two different lengths each have at most $n$ unordered pairs.

Together with [2088](https://github.com/blakestone-x/math/blob/0014186827a18b76e1b7a1e866c91267da8a8e41/Erdos-132-convex-lattice/three-circles-sqrt-three-outer-gap-2088/theorem.md), this treats all inner radii for this outer gap and order without the center. If $u<m$ the center is impossible, but at $u=m$ selecting it would change the counts. We do not cover the latter case here.

The proof adapts the sector and small-circle arguments of [2071](https://github.com/blakestone-x/math/blob/fecb346370e3c625b9daf4118bf938078dfdb658/Erdos-132-convex-lattice/three-concentric-circles-detached-outer-tiny-inner-2071/theorem.md) to a closer outer circle. The mixed pairs incident to that circle may now interfere at $\sqrt3\,m$ itself. We work strictly below it, then use far distances at the surviving alignment.

## 1. Outer sector and populations

Scale $m=1$. Let $B,A,C$ occupy the radii $u,v,R$ and have populations $b,a,c$, so $n=a+b+c$. A length is rare if it has at most $n$ pairs. The diameter $D$ is rare by rotating support directions and exceeds two by packing, as in 2071 §1. Suppose that it is the only rare length. Call the lengths in $[1,\sqrt3)$ **low**. Each low length must involve a mixed pair between $A,B$, since all own-circle contributions together are at most $n$ by degree two, and $R-v\ge\sqrt3$. Thus
$$
              v-u\le1,\qquad v\le2,\quad a\le12,\quad b\le6
$$
by circumference and the minimum angular spacing at $u\le1$.

Here are the sector bounds with their adjusted constants. Put
$$
     \lambda=2\arcsin((R+v)/(2R)),\qquad
     \omega=2\arcsin(1/(2R)).
$$
We have $\lambda<101^\circ$ since $v/R\le2/(2+\sqrt3)$. Each $CC$ chord of angular separation greater than $\lambda$ exceeds $R+v$, hence is diametral (it can occur only on $C$). If $R\le6$, then $\omega>9^\circ$, and either
$$
       c\le8\qquad\text{or all but at most one $C$ ray fit in an arc of width $\lambda$.}      \tag{1}
$$
If no chord exceeds the threshold, **all** rays fit: unwrap at a ray to $[-\lambda,\lambda]$ and use $3\lambda<360^\circ$. Otherwise take diameter directions $0,\beta$ with $\lambda<\beta\le180^\circ$. Apart from those two and possible extras $2\beta,-\beta$, all other directions lie in
$$
   I=[\beta-\lambda,\lambda],\qquad
   J=[360^\circ-\lambda,\beta+\lambda],
$$
since they must be within $\lambda$ of both endpoints. Reversed intervals are empty. The latter arc has width below $22^\circ$, so holds at most three sites. If both are occupied every cross pair has separation at least $360^\circ-2\lambda>\lambda$ and must be diametral, so each arc holds at most two. If only $I$ is occupied and there is an extra, reflect to take it at $2\beta$ with $\beta<180^\circ$. A ray $x\in I$ has $2\beta-x>\beta$, hence $x=3\beta-360^\circ$ or $x\le 2\beta+\lambda-360^\circ$. This last portion has width at most $\beta+2\lambda-360^\circ<22^\circ$, giving at most four sites altogether in $I$. In the remaining case all but at most one ray fit, proving (1).

If $a+b\le4$, the unit count in $A\cup B$ exceeds $a+b$. Hence four sites form two unit equilateral triangles sharing a side, with the sixth pair at $\sqrt3$. This last length remains rare if $R-v>\sqrt3$, as only $CC$ can add pairs. At equality $R\le2+\sqrt3<4$ and (1) gives $c\le8$ since $c\le R\lambda+2<(2+\sqrt3)101\pi/180+2<9$ in the arc case (products use radians). This too is impossible. Therefore $a+b\ge5$. If $R\ge3v$, the [two-circle theorem 2041](https://github.com/blakestone-x/math/blob/88e8ace7e3494f6730f4fbb7290f12f400843f0e/Erdos-132-convex-lattice/two-concentric-circles-all-orders-2041/theorem.md) on $A\cup B$ gives a rare label strictly below $2v$ there, still rare globally since mixed contacts to $C$ begin at $2v$ or higher. Thus
$$
       v+\sqrt3\le R<3v\le6,\qquad R\lambda<6v\arcsin(2/3)<4.38v .
$$
Indeed $R\lambda$ increases with $R$ at fixed $v$: writing $x=v/R<.54$, its derivative is $\lambda-x/\sqrt{1-(1+x)^2/4}>0$ using $\lambda\ge\pi/3$. In particular
$$
   c\le10;\qquad c\le9\ \text{if }v\le\sqrt3;\qquad
   c\le8\ \text{if }v\le1.59.                                   \tag{2}
$$
These follow from (1) and $c\le R\lambda+2$ in its arc case. If $v\le1$ then $a\le6$, $b\le5$ and $R<3$. Here $v/R\le1/(1+\sqrt3)$ gives $\lambda<90^\circ$, so $J$ and the portion of $I$ below $2\beta+\lambda-360^\circ$ are empty, giving at most five sites with an extra, and $c\le R\lambda+2<7$ otherwise. Thus $n<19$. Hence $v>1$.

For $p>1$ write $\theta_p(z)=2\arcsin(z/(2p))$. All low own chords on $A,C$ together use only consecutive gaps, since the two-step chord $\sqrt{4-1/p^2}$ exceeds $\sqrt3$. One gap on $C$ is wider than $\theta_R(\sqrt3)$: if $c\le9$ use $R>1+\sqrt3$ and $\theta_R(\sqrt3)<37^\circ$; if $c=10$, then $R\lambda\ge8$, so $R>4$. For $c=1$ take the full turn. Consequently at most $a+c-1$ low own pairs come from $A,C$.

## 2. Mixed angular width

Let $Q$ denote the mixed $AB$ unit count, $e_X$ the own unit counts and $g_X=|X|-e_X$. Then
$$
                   Q\ge g_A+g_B+g_C+1,\qquad g_C\ge1.           \tag{3}
$$
Here $Q\le2b$ gives $b\ge2$ (for $b=1$ also $g_B=1$). Set
$$
 L(w)^2=(v-u)^2+4uv\sin^2(w/2),\quad
 L(\gamma)=1,\quad\alpha=\theta_v(1),\quad
 \eta=2\arcsin(1/(2u)).
$$
Thus $\eta\in[60^\circ,180^\circ]$, and $0\le\gamma<90^\circ$ since $v>1$. We have $2\gamma\le\eta$: otherwise every active unit chord on $A\cup B$ is a consecutive gap in the merged angular order. Indeed a ray inside a mixed unit arc gives a shorter edge; an opposite-circle ray inside either own unit arc would require width at least $2\gamma>\eta>\alpha$. The bound of $a+b$ such edges would contradict (3).

Suppose $1<y<\sqrt3$ occurs. From the own bound of §1 and at most $2b$ mixed contacts per label,
$$
                n+3\le 3b+\binom b2 ,
$$
so $b\ge5$ and $\eta\le72^\circ$. Now **all low mixed angles lie in $[\gamma,\gamma+\eta)$**. Indeed $v/u\ge2\cos\gamma$ follows by solving the mixed unit equation since $u\le1$. Thus
$$
   L(\eta+\gamma)^2
    =1+(v/u)(\cos\gamma+\cot(\eta/2)\sin\gamma)\ge3,
$$
because $\gamma\le\eta/2\le36^\circ$ gives $\cot(\eta/2)\ge\tan\gamma$. Each $A$ pin therefore has at most two mixed low contacts, one per sign (an aligned contact excludes all others). Three low labels would give
$$
      3(n+1)\le a+c-1+\binom b2+2a ,
$$
impossible at $5\le b\le6$. Hence the only low labels are $1,y$.

### Five inner sites

Here $B$ must contribute at least $n+3-3b\ge7$ low pairs to reach the two required counts. For $u=1$ at most its five neighboring pairs are low, impossible. When $u<1$ all five adjacent gaps are strictly between $60^\circ,120^\circ$ and each two-gap sum lies strictly between $120^\circ,180^\circ$ (the other three gaps exceed $180^\circ$ in total). Thus all adjacent chords are low and disjoint in length from the longer two-step chords. Some two-step chord must be low, forcing every adjacent chord to be one. Therefore $B$ is the regular pentagon,
$$
                  .85<u=1/(2\sin36^\circ)<.86,\qquad y=2\cos36^\circ.
$$
The mixed low count must be at least $2(n+1)-(a+c-1)-10=n-2\ge17$, so $a\ge9$. Every $A$ site sees its nearest $B$ site at length one, because $L(36^\circ)^2\le1+8\sin^218^\circ<y^2$. Hence every $A$ ray is $\pm\gamma$ modulo $72^\circ$. Nine of the possible ten positions require $0<\gamma<36^\circ$ and a realized angle $2\gamma$ on $A$, giving $\gamma\ge\alpha/2>14^\circ$. The next $B$ contact then has length strictly between one and $y$, since
$$
        L(72^\circ-\gamma)^2\le1+4uv\sin^229^\circ<
                         1+1.86\cdot .86<y^2 .
$$

### Six inner sites

Here $u=1$, $B$ is a full regular hexagon, and its six unit pairs are its only low pairs. Therefore $2a\ge n+3\ge22$. Write $v=2\cos\gamma$ with $0\le\gamma\le30^\circ$. If $v<2$, each $A$ ray sees both bracketing $B$ rays at low lengths since $L(60^\circ)^2=v^2-v+1<3$. At least one bracket is unequal as $a>6$. Its angles must be $\gamma$ and $60^\circ-\gamma$ and these are now the only possibilities anywhere. Among at least eleven of the twelve positions $\pm\gamma$ modulo $60^\circ$, both spacings $2\gamma,60^\circ-2\gamma$ occur. Thus their chords
$$
             2\sin(2\gamma)\ge1,\qquad
             1+2\sin(30^\circ-2\gamma)\ge1
$$
force $\gamma=15^\circ$. Then $y=L(45^\circ)=\sqrt2$. Each $A$ pin has only one such mixed contact; its own circle has no such chord on this grid (the $30^\circ$ step is one and the $60^\circ$ step is $v$). There are at most $a+c$ pairs at $y$, impossible.

If $v=2$, then $\gamma=0$. An off-grid ray exists since $a>6$. Both its bracketing angles are strictly between zero and $60^\circ$, giving the only possible label $y$ there, so both equal $30^\circ$. All $A$ positions are thus on the $30^\circ$ grid and two consecutive ones occur. But
$$
                  1<4\sin15^\circ<L(30^\circ)=\sqrt{5-2\sqrt3},
$$
another contradiction. We conclude that **the only low label is $1$**.

## 3. The sole low label

For a mixed unit incidence on $A$, the signed own unit step away from its mixed neighbor is impossible, since
$$
    1<L(\alpha+\gamma)^2
       =1+(u/v)(\cos\gamma+\cot(\alpha/2)\sin\gamma)<3.
$$
Here $2u\sin\gamma\le1$ by $2\gamma\le\eta$. The assignments to missing signed slots are distinct by pin and sign (take one fixed sign for $\gamma=0$). Thus $Q\le2g_A$ and (3) gives
$$
                   Q/2\ge g_B+g_C+1\ge g_B+2 .
$$
Since $Q\le2b$, we have $e_B\ge2$. Also $\gamma>0$: at alignment both own unit signs at each aligned $A$ site are forbidden by the same comparison, so $g_A\ge Q$, impossible.

**If $u<1$**, the two $B$ unit edges force $b=3$ and $u=1/\sqrt3$. Indeed if they share a vertex, the other endpoints have chord $2\cos(\eta/2)<\sqrt3$ and hence form an equilateral triangle with it; no fourth point fits. If they are disjoint there are at least four sites. All cyclic gaps are at most $180^\circ$, exceed $60^\circ$ and unless unit exceed $120^\circ$. At most one can be nonunit, forcing adjacent unit edges, already excluded for four or more.

Now $v\le1+1/\sqrt3<1.59$, so $c\le8$ and $a\ge8$. Thus $2\gamma<\eta$: equality would have $\gamma=60^\circ$ and $v=2/\sqrt3$, too small for eight sites. Each $A$ site has at most one mixed unit contact. Some such site must have an own unit edge, else $g_A\ge Q$. The edge must be toward the mixed contact. The angle $|\alpha-\gamma|$ gives a mixed length below $\sqrt3$ by the bound for $\alpha+\gamma$, forcing $\alpha=2\gamma$. Since $u=1/\sqrt3$ and $v>1$, substitution yields $v^2=7/3$ (the quadratic for $v^2$ has roots $1/3,7/3$). Thus $\alpha>38^\circ$ and $\theta_v(\sqrt3)>68^\circ$. At least two gaps are nonunit since $g_A\ge Q/2\ge2$, and $6\cdot38+2\cdot68>360$ excludes even eight sites.

**If $u=1$**, the $B$ rays lie on a regular hexagonal grid, as gaps are $60^\circ$ or at least $120^\circ$ with at least two $60^\circ$ gaps. We have $b\ge3$. If $0<\gamma<30^\circ$, a mixed unit incidence at $B$ prevents an own unit on the same sign: the resulting mixed angle $60^\circ-\gamma$ gives length strictly between one and $\sqrt3$ by $v<2$. Thus $Q\le2g_B$, impossible. We are left with
$$
                      \gamma=30^\circ,\qquad v=\sqrt3 .
$$

## 4. Sparse grid and far angles

We have $c\le9$ by (2), so $a+b\ge10$. Let
$$
       \sigma=\arccos(1/(2\sqrt3))=90^\circ-\alpha/2,
       \qquad L(\sigma)=\sqrt3 .
$$
Here $33^\circ<\alpha<34^\circ$. Thus any $A$ ray must be at angular distance $30^\circ$ or at least $\sigma$ from each $B$ ray. We show that $b\ge4$, and $A$ occupies at least four positions of the **midpoint** hexagonal grid and no other directions.

* In an occupied-endpoint $B$ gap of $60^\circ$, only its midpoint is possible; in a $120^\circ$ gap only the two rays $30^\circ$ from one endpoint are possible.
* For $b=3$ the $B$ sites are consecutive on the grid; the $240^\circ$ gap can contain only the positions $30^\circ,210^\circ$ measured from its start, and the interval $[\sigma,240^\circ-\sigma]$ of width less than $3\alpha$. This allows at most five sites. Reaching $a\ge7$ requires both listed positions and three in the interval. But the latter three would have to lie in $[90^\circ,150^\circ]$: a separation from the listed positions in $[\sigma-30^\circ,60^\circ)$ gives an own $A$ chord strictly between one and $\sqrt3$ since $\sigma-30^\circ>\alpha$. This narrower interval has width less than $2\alpha$.
* For $b\ge4$ the only additional gap size is $180^\circ$ at $b=4$. In that gap one may also try rays in $[\sigma,180^\circ-\sigma]$, of width exactly $\alpha$. An off-grid ray there excludes the middle position $90^\circ$ by minimum spacing and one of the flanking positions $30^\circ,150^\circ$ by the same forbidden interval as above. If there are two off-grid rays they are the endpoints of the allowed interval and exclude different flanks. Thus any off-grid use loses at least one of the six positions net, impossible since $a\ge6$ for $b=4$.

It follows in particular that $c\ge19-6-6=7$.

No translated angular copy of the hexagon grid holds five $C$ sites: it would give both $\sqrt3 R$ and $2R$ above $R+v$ since $R\ge2\sqrt3$, yet both would have to be diameters. Hence at any fixed length, at most **eight** $AC$ contacts occur, at most four for each angular sign as the $A$ grid is fixed. For any $AC$ separation of at least $120^\circ$ the length exceeds $R+1$, since
$$
                v^2-1-(2-v)R>0
$$
by $v=\sqrt3$ and $R<3v$. Only $AC$ and $CC$ contribute there, at most $8+c\le n$, so all such lengths must equal $D$.

At $a\ge5$ every $C$ site has such a far contact, since the closed opposite arc of width $120^\circ$ contains at least two grid rays. Hence $D\le R+v$, so all $C$ sites fit in an arc of width $\lambda$. They are also in at most two angular classes modulo $60^\circ$, since $D$ fixes that separation up to sign. An arc shorter than $120^\circ$ contains at most four such sites, impossible.

Finally if $a=4$, then $b=6,c=9$. A $C$ direction with no far contact must have its closed opposite $120^\circ$ arc strictly inside a gap between $A$ sites. There can be only one such gap, of width $180^\circ$ at most. So all directions with no far contact fit in a single arc of width at most $60^\circ$, too narrow for nine $C$ sites since $\omega>9^\circ$. Thus at least one far contact occurs and again **all** $C$ sites fit in the $\lambda$ arc, with no spare site. This requires $8\le R\lambda<4.38\sqrt3<8$. The contradiction completes the proof. $\square$

## Reproduction and scope

Run `python3 -IB verify.py` with assertions enabled and compare [replay.txt](replay.txt). The diagnostic checks strict numerical bounds, the discrete populations, and finite angular ledgers. It is not a search over arbitrary real placements. The far-distance test does not require a rare label strictly below $\sqrt3\,m$. No statement for arbitrary sets on three circles or unrestricted [Erdős–Pach #132](https://www.erdosproblems.com/132) follows without additional work.
