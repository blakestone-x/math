# The exceptional staggered radii with a detached third circle

**Proposition.** Let $n\ge19$. Suppose $n$ distinct sites on three occupied concentric circles, optionally including the common center, have minimum distance $m$. Suppose the positive radii are
$$
     u=\frac{m}{2\sin15^\circ},\qquad
     v=\sqrt2\,u,\qquad R\ge v+2m .
$$
Then two different distances each occur on at most $n$ unordered pairs.

This proposition addresses the exceptional radius profile of the two-circle short-distance theorem. It allows the center **for this profile**, not for arbitrary triples of radii. The proof is included in full. It uses the short-angle slot argument at the endpoint where the two-circle theorem has a genuine short-label obstruction, then uses longer lengths via a forced grid. The grid is a deduction under the sole-rarity assumption; no angular regularity is hypothesized.

## 1. Forcing the short labels

Scale to $m=1$, so $u=2\cos15^\circ,\ u^2=2+\sqrt3,\ v=1+\sqrt3$. Use $B,A,C$ for the three positive circles in increasing radial order, $b,a,c$ for their populations, $\epsilon$ for the center indicator. Put $s=a+b,\ n=s+c+\epsilon$. The diameter $D$ exceeds two by disjoint open half-unit disks in a square of side $D+1$. It is rare (at most $n$ pairs): each ordered diameter pair gives unique extreme projections on an open interval, and the two extreme hull vertices together change at most $2n$ times per turn.

Assume only $D$ is rare. The total number $L_*$ of positive lengths must satisfy
$$
          (L_*-1)(n+1)+1\le\binom n2,\qquad
                           L_*\le\lfloor n/2\rfloor .           \tag{1}
$$
A length below $2$ receives no mixed pair to $C$, at most $c$ own pairs there, and center pairs only at $u$. Thus every realized length below $2$ other than $u$ must have more than $s$ pairs on $A\cup B$ and in particular must occur as a mixed $AB$ length. Here we used the degree-two bound on own pairs on a circle.

Write
$$
 T(w)=2u\sin(w/2),\qquad F(w)=2v\sin(w/2),\qquad
 L(w)^2=u^2(3-2\sqrt2\cos w)
$$
for the inner, middle and mixed lengths at minor angle $w$. Each increases strictly. The unit angles are
$$
        T(30^\circ)=F(\alpha)=L(15^\circ)=1,
                         \qquad 15^\circ<\alpha<30^\circ .
$$
Also $L(45^\circ)=u=T(60^\circ)$. We show that the only possible lengths below two are $1,u$.

### 1.1. Below $u$

All own chords on $A,B$ below $u$ are consecutive gaps, since two minimum steps have chord $u$ on $B$ and greater than $u$ on $A$. Thus these own pairs total at most $s$. Mixed angles for such lengths lie in $[15^\circ,45^\circ)$. From an $A$ pin, each sign (clockwise or counterclockwise) has at most one such target because $B$ has minimum angle $30^\circ$. Three such lengths are therefore impossible: together they would receive at most $s+2a\le3s$ pairs on $A\cup B$.

Suppose a length $z\in(1,u)$ is realized, at mixed angle $\sigma$. Pool $1,z$. At each pin on $A,B$ group the incidences by sign. There must be a sign with three incidences (the total degree exceeds $4s$). This requires both mixed contacts and an own contact, hence the pin is on $B$. The two middle-circle targets have distance $F(\sigma-15^\circ)<z$: indeed, for $15^\circ\le x\le45^\circ$ the function $F(x-15^\circ)$ has radian derivative at least $v\cos15^\circ>\sqrt{uv}$, while the radian derivative of $L(x)$ is at most $\sqrt{uv}$ by the chord formula. At the right endpoint $F(30^\circ)=\sqrt2<u=L(45^\circ)$. Thus the mixed targets' distance must be one, giving $\sigma=\alpha+15^\circ$.

An own unit contact on this sign is impossible since $|\sigma-30^\circ|<15^\circ$. The own $z$ contact has angle $\theta\in(30^\circ,60^\circ)$, strictly below $2\sigma$. Hence $|\theta-\sigma|$ gives a mixed length below $z$, necessarily one. We obtain $\theta=\sigma+15^\circ$ since $\sigma-15^\circ=\alpha<30^\circ$. This implies
$$
 z^2-1=L(\sigma)^2-L(15^\circ)^2
       =T(\sigma+15^\circ)F(\sigma-15^\circ)=z .
$$
But
$$
 z=T(\alpha+30^\circ)
   =\cos(\alpha/2)+\cos15^\circ/\sqrt2
   >\cos15^\circ(1+1/\sqrt2)>(1+\sqrt5)/2,
$$
a contradiction.

### 1.2. Between $u$ and two

Such a length $z$ has a mixed angle $45^\circ<\sigma<52.5^\circ$, since $\cos52.5^\circ=\sqrt{(1-\sin15^\circ)/2}<\sqrt{3/8}$ gives $L(52.5^\circ)^2>(3-\sqrt3)u^2=3+\sqrt3>4$. Its own angle on $A$ is strictly between $40^\circ$ and $60^\circ$: $F(40^\circ)<u$ by $2\sqrt2\sin20^\circ<1$, and $F(60^\circ)=v>2$. A same-sign own and mixed contact from $A$ would give a mixed separation below $15^\circ$.

The own angle $\theta$ on $B$ satisfies $60^\circ<\theta<90^\circ$, and
$$
  \frac{L(\theta-15^\circ)^2-T(\theta)^2}{u^2}
                   =1-(\sqrt3-1)(\cos\theta+\sin\theta)>0,
$$
since the sum decreases from its value at $60^\circ$. Thus $\theta-15^\circ>\sigma$, so a same-sign overlap at $B$ gives a mixed separation $\theta-\sigma$ strictly between $15^\circ,45^\circ$, already forbidden. No signed slot supports both contacts; the at most $2s$ incidences preclude the required excess at $z$.

In particular unit edges of $C$ are a matching, since two unit neighbors on $C$ have mutual distance $\sqrt{4-1/R^2}\in(u,2)$.

## 2. A grid with at most two missing inner sites

Let $g=b-e_B$ where $e_B$ counts own unit pairs on $B$. Equivalently $g$ is the number of cyclic gaps different from $30^\circ$; a singleton has one full-turn gap. Every such gap is at least $60^\circ$ by §1. Thus
$$
                          b+g\le12 .                           \tag{2}
$$
A site of $A$ with a mixed unit contact has no own unit neighbor. The same-sign step would give mixed separation below $15^\circ$, and the opposite-sign step gives a separation strictly between $15^\circ,45^\circ$. Each $B$ site has at most one mixed unit partner: the two possible targets have mutual distance $F(30^\circ)=\sqrt2$, impossible.

Let $d,\ell,t$ count $A$ sites with respectively two, one and zero mixed unit partners. Then $a=d+\ell+t$ and $2d+\ell\le b$. Let $P=t-e_A$, where $e_A$ is the number of own unit pairs on $A$. Thus $P\ge0$, and $P\ge1$ if $t>0$: at least one mixed unit pair exists by §1, and the $t$ sites form a proper subset of the cyclic order, with own unit edges using only consecutive gaps.

The exact number of unit pairs on $A\cup B$ is
$$
          b-g+t-P+2d+\ell=s+d-g-P .
$$
Adding at most $\lfloor c/2\rfloor$ more gives
$$
 \begin{aligned}
 d&\ge g+P+\epsilon+1+\lceil c/2\rceil,\\
 c&\le2d-2g-2P-2\epsilon-2,\\
 n&\le 2b+d+t-2g-2P-\epsilon-2.                              \tag{3}
 \end{aligned}
$$
In particular $g\le2$ by $g+2\le d\le b/2$ and (2). A site counted in $t$ has to be at angular distance at least $45^\circ$ from every $B$ site. Thus on an inner gap of width $w$ it must be at least $45^\circ$ from each end along that gap, and multiple such sites are separated by at least $\alpha>20^\circ$ (since $2v\sin10^\circ<1$).

We detail the remaining population check.

* For $b\le7$, necessarily $g\ge1$, $d\le3$ and $P=0$ by (3). Hence $t=0$ and $n<19$.
* For $b=8,9$ we have $d\le4$. If $g=2$, then $P=t=0$ by (3). If $g=1$, the only large gap is respectively $150^\circ,120^\circ$, leaving width $60^\circ,30^\circ$ for the sites counted by $t$. Thus $t\le3,2$ respectively. Since any positive $t$ costs $P\ge1$, (3) gives $n\le17,18$ respectively in this latter case, and strictly smaller bounds when $g=2$.

We conclude $b\ge10$. If $b=12$ all gaps are $30^\circ$; if $b=11$ only one is larger, of width $60^\circ$; if $b=10$ the exceptions are either two $60^\circ$ gaps or one $90^\circ$ gap. **Thus $B$ is a subset of a regular dodecagon.** A site with a mixed unit partner is $15^\circ$ away from that inner site. A site counted in $t$ can occur only at the midpoint of the possible $90^\circ$ gap. So **all $A$ sites are on the grid offset by $15^\circ$**, with no adjacent positions occupied because $F(30^\circ)=\sqrt2$.

For $b=10,11$, (3) gives $n\le21,23$ respectively: $d\le5$, $g\ge1$ and $t-2P\le0$. Also $a\ge d\ge3$. For $b=12$ every $A$ site is a double contact, $d=a\le6$, and (3) gives
$$
                        n\le10+3a-\epsilon.
$$
In particular $a\ge3$. If $\epsilon=0$, both $1,u$ have count $12+2a$ before adding $C$: the inner ring is full, there are two mixed contacts per $A$ site at each label, and no own $A$ contacts at either. Both labels occur and the total contribution on $C$ is at most $c-1$: they are consecutive own gaps since $u<\sqrt{4-1/R^2}$, and cannot fill the turn since $c\le 2a-2\le10$ and each uses angle less than $30^\circ$ ($R\ge3+\sqrt3$). Hence
$$
                    2(12+2a)+c-1\ge 2(12+a+c+1),
                 \qquad c\le2a-3 .
$$
In either center convention we therefore have $n\le9+3a\le27$ when $b=12$.

## 3. More distinct labels than the budget permits

The complete grid on $B$ has twelve positions, and a difference of any prescribed number of steps is still realized after at most two deletions (the set and its translate intersect). Likewise $a+b>12$, so the shifted grids realize **every** odd multiple of $15^\circ$ as an $AB$ difference, because the appropriate translate of $A$ onto the inner grid intersects $B$. The following table lists exact **squared** lengths, with $(p,q)$ denoting $p+q\sqrt3$. Different ordered pairs give different values.

| Type | Minor angles in order | Squared lengths in the same order |
|:---|:---|:---|
| $BB$ | $30,60,90,120,150,180$ | $(1,0),(2,1),(4,2),(6,3),(7,4),(8,4)$ |
| $AB$ | $15,45,75,105,135,165$ | $(1,0),(2,1),(5,2),(7,4),(10,5),(11,6)$ |
| $AA$ | $60,90,120,150,180$ | $(4,2),(8,4),(12,6),(14,8),(16,8)$ |

These follow by the cosine rule with $u^2=2+\sqrt3,\ v^2=2u^2,\ uv=\sqrt2 u^2$. The first two lists already yield nine different values. At least one of the last three entries of $AA$ occurs: otherwise all its pair separations are at most $90^\circ$, placing the whole set in a $90^\circ$ sector (using a pin and the span argument on its two sides), which admits at most two nonadjacent grid positions. If $a\ge5$, at least two of the last three entries occur. Indeed six nonadjacent sites have all gaps of two grid steps, realizing four and six steps. With five sites, the gaps in steps are either four twos and a four, or three twos and two threes. The first arrangement realizes four and six; the second has both a neighboring pair of twos and a neighboring two and three, realizing four and five.

All the lengths above are at most $2v$. Choose one $C$ site. On the complete inner grid the closed angular window from $105^\circ$ to $255^\circ$ relative to its ray contains at least five positions. At each such position the squared distance is at least
$$
     R^2+u^2+2Ru\sin15^\circ=R^2+u^2+R
       \ \ge\ 17+8\sqrt3\ >\ 16+8\sqrt3=(2v)^2 .
$$
Here $R\ge3+\sqrt3$. At most $12-b$ positions are absent, and at most two give the same length. Hence there are at least two additional distinct labels for $b=10,11$ and at least three for $b=12$. The center, if present, cannot reduce any distinct-label count; (1) and (3) already use the total order including the center.

For $b=10,11$ we get at least $9+1+2=12$ lengths on at most $23$ sites. When $b=12$ and $3\le a\le4$ we get at least $13$ lengths on at most $21$ sites. When $b=12$ and $5\le a\le6$ we get at least $14$ lengths on at most $27$ sites. Each contradicts (1), proving the proposition.

## Exact checks

Run `python3 -IB verify.py` and compare with `replay.txt`. It checks the endpoint inequalities, population elimination, and staggered grid labels using exact arithmetic. It is not a numerical search over the original real points.

