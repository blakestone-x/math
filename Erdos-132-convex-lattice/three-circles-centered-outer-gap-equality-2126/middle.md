# The closed middle interval

Continue [the proof](theorem.md) with $\sqrt3\le v\le2$. Here $0\le\gamma\le30^\circ$, $v=2\cos\gamma$, $28^\circ<\alpha<34^\circ$. By (2), $a+b\ge8$.

## 4. No extra low label

Since $L(60^\circ+\gamma)^2-3=2\sin\gamma(\sqrt3\cos\gamma-\sin\gamma)\ge0$, the low mixed angles lie in $[\gamma,\gamma+60^\circ)$. There are at most two low $AB$ pairs per $A$ pin, at most one per sign; alignment excludes both signs of any other low contact. On pooling three low labels, the own counts are at most $a+c-1+b$ and the center adds just $b$. Thus $3(n+1)\le a+c-1+2b+2a$ would be impossible. Suppose there is a second low label $y$ in addition to one. Pooling the two gives
$$
       a+c+5\le Q(1)+Q(y)\le\min(2a,4b),\qquad
                     Q(1)+Q(y)\ge23-b .                       \tag{5}
$$
In particular $b\ge5$. At $v=\sqrt3$ the merged minimum angle is $30^\circ$, giving $a+b\le12$ and contradicting (5). Thus $v>\sqrt3$.

**Five inner sites.** At least 18 incidences are required among the 20 possible choices of a $B$ pin, sign and label. In particular $\gamma>0$ since otherwise $Q(1)\le5$, and at least one $B$ pin gives two unit incidences since $Q(1)\ge8$. Hence $2\gamma\ge\alpha$, or $\gamma\ge15^\circ$ by $2v\sin\gamma=2\sin(2\gamma)$. Let $z$ be the mixed angle for $y$. Some sign at some pin has both contacts, so $z\ge\gamma+\alpha$. Hence
$$
              y^2\ge L(\gamma+\alpha)^2
                   =\tfrac32+2\cos(\alpha/2)\sin\gamma\ge3/2.
$$
Every nonunit $B$ gap is therefore above $75^\circ$: it is at most $120^\circ$ with five sites, so its chord is $y$ or $\sqrt3$. The excesses over $60^\circ$ sum to $60^\circ$, giving at least two $60^\circ$ gaps.

For any such gap the two inward signs at its ends seek four contacts in total. All such contacts, if present, must lie strictly inside the gap, since $z<60^\circ+\gamma$ and coming closer than $\gamma$ to the other end is forbidden. If two $A$ sites occur there, their spacing is at most $60^\circ-2\gamma$. But $2v\sin(30^\circ-\gamma)=1+2\sin(30^\circ-2\gamma)\le1$, with equality only at $\gamma=15^\circ$. Without two sites each gap loses at least two of its four incidences, and these are disjoint losses across gaps. Thus some gap has two sites, $\gamma=15^\circ$, and equality places the sites at $15^\circ,45^\circ$, so $y=L(45^\circ)=\sqrt2$.

Now the $B$ gaps are $60^\circ,90^\circ$ or $120^\circ$. Every $A$ site contributing to (5) is on one translated $30^\circ$ grid. There is no own chord $\sqrt2$ between such sites since the $30^\circ$ step is one and the $60^\circ$ step gives $v>\sqrt2$. There are at most $a-(a+c+5)/2$ other $A$ sites, and each adds at most two such chords. The $B$ circle contributes at most two $90^\circ$ steps, $C$ at most $c-1$ pairs, and $Q(y)\le10$. Thus
$$
               n+1\le a-c-5+2+c-1+10=a+6<20 ,
$$
a contradiction.

**Six inner sites.** Here $B$ is a full hexagon and (5) gives $a\ge9$. When $v<2$, each $A$ ray has both bracketing $B$ contacts low since $L(60^\circ)<\sqrt3$. Some brackets are unequal as there are only six midpoints. The two angles must be $\gamma,60^\circ-\gamma$, and no equal brackets are then possible. Among the at least nine occupied positions of the twelve-point pattern $\pm\gamma$ modulo $60^\circ$, both spacings $2\gamma$ and $60^\circ-2\gamma$ occur. Their chords on $A$ are respectively $2\sin(2\gamma)$ and $1+2\sin(30^\circ-2\gamma)$, forcing $\gamma=15^\circ$ as both must be at least one. At $y=\sqrt2$ there are no $AA$ or $BB$ pairs, and there is one mixed pair per $A$ site, not enough even with $c$ more.

When $v=2$, some $A$ ray is off-grid; its two bracketing contacts must both be $y$ and thus at $30^\circ$. Every $A$ site is on the $30^\circ$ grid and two consecutive ones occur. But $1<4\sin15^\circ<L(30^\circ)$ is a forbidden third low label.

We have proved that the **only low label is one** throughout this closed interval.

## 5. Isolated mixed clusters when $\sqrt3<v\le2$

Put $q=Q(1)$. Every $A$ site with a mixed unit has only one such contact, since $2\gamma<60^\circ$. Its possible adjacent own unit steps would give mixed angles $\gamma+\alpha$ or $|\gamma-\alpha|$. Both give length below $\sqrt3$ by the formula in §4, so only angle $\gamma$ is possible. Thus any own unit neighbor must be across the same $B$ pin and requires $\alpha=2\gamma$, i.e. $\gamma=15^\circ$.

Let $k$ count $B$ sites flanked on both signs by such paired $A$ sites at this resonance, and be zero otherwise. Let $s=1$ if any $A$ site lacks a mixed unit, and zero otherwise. These remaining sites have at most $a-q-s$ own unit edges among them: equality of edges and sites for a nonempty group requires a full circle with constant step $\alpha$. Such a full group has no room for another $A$ ray, and is incompatible with even one $B$ ray, since the nearest $A$ direction would make a mixed angle $\le\alpha/2$ and give a low contact (hence a mixed unit). Consequently
$$
          e_A(1)\le k+a-q-s,\qquad g_C+s\le e_B(1)+k-2 .       \tag{6}
$$
Here $L(\alpha/2)<\sqrt3$ follows even from $L(60^\circ)\le\sqrt3$.

### The open range $\sqrt3<v<2$

A mixed unit forbids a $B$ unit on its side of the pin: the resulting angle $60^\circ-\gamma$ gives a length strictly between one and $\sqrt3$. Every one of the $k$ pins is therefore isolated in the own $B$ unit graph. Thus $e_B(1)+k\le b$, strictly if any but not all cyclic gaps are unit, by counting path components. In particular $b\ge3$ by (6). Every $B$ gap is $60^\circ$ or at least $120^\circ$. A $60^\circ$ gap holds no $A$ ray: both mixed lengths would be low but cannot both be unit. A $120^\circ$ gap can hold only the two positions $\gamma$ from its ends, since even an angle of $60^\circ$ gives a low label. This rules out $b=5,6$ since $a+b\ge8$.

At $b=3$ we need $k=3$ and $e_B(1)=0$ by (6), so all gaps are $120^\circ$. At $b=4$ the possibilities are three $60^\circ$ gaps and one $180^\circ$ gap, or two $60^\circ$ and two $120^\circ$. In the former case $k=0$ and $s=0$ by (6), leaving at most two $A$ rays as only the two sides of the long gap can have mixed unit contacts. This is impossible. In the latter case (6) requires $k\ge1$ and the two $120^\circ$ gaps must adjoin, so $k=1$.

In these surviving cases $\gamma=15^\circ$, $v=2\cos15^\circ$, and $B$ lies on a hexagonal grid. All $A$ sites are $15^\circ$ modulo $30^\circ$ from this grid, with $(a,b)=(6,3)$ or $(4,4)$, and $g_C=1$, $c\ge9$. The $C$ sites form a chain at step $\omega$ with one exceptional gap. They realize $h_R$ on exactly $c-2$ pairs, since $(c-1)\omega<180^\circ$ by $c\le10$, $R\ge v+\sqrt3$ and $\omega<16^\circ$. We have $v<h_R<2$, and the inner circles with center have no label in $(v,2)$: the first two possible $A$ steps give one and $v$, the next exceeds two, the $B$ chord lengths are $1,\sqrt3,2$ when present, and the mixed angles $15^\circ,45^\circ,75^\circ,105^\circ$ give $1,\sqrt2,v$ and a length above two. The only further possible source is $AC$, giving
$$
                 a+b+c+2\le c-2+2a,\qquad a\ge b+4 ,
$$
a contradiction.

## 6. The two endpoints

We will repeatedly use the following tests for $v=\sqrt3$ or $2$. A mixed $AC$ pair at separation $\ge120^\circ$ is called **far**; its squared length exceeds $(R+1)^2$ since
$$
                       v^2-1-(2-v)R>0
$$
by $R<3v$. Only $AC,CC$ contribute at such a length. If $A$ is on a hexagonal grid with $a\ge4,b\ge4$, all far contacts are diametral: no translated hexagonal grid can hold five $C$ sites, since it would give both $\sqrt3 R$ and $2R$ above $R+v$, both necessarily diametral. Thus a fixed length has at most eight $AC$ pairs, four per sign, and $8+c\le n$.

When $a\ge5$ on this grid, each $C$ direction has a far partner since its closed opposite $120^\circ$ arc contains at least two grid directions. Consequently $D\le R+v$ and all $C$ directions fit in a $\lambda$ arc. As $D$ fixes the angle up to sign, $C$ lies in at most two classes modulo $60^\circ$, allowing at most four sites, impossible since $c\ge6$. At $a=4$, $c\ge8$, at least one far contact occurs: a direction with no such contact has its opposite $120^\circ$ arc strictly inside a gap of $A$. Only one gap can be wider than $120^\circ$, and it has width at most $180^\circ$, so all avoiding directions fit in a $60^\circ$ arc, too short since $\omega>9^\circ$. Thus all $C$ sites again fit in a $\lambda$ arc. This implies
$$
               c-1\le R\lambda<4.38v,\qquad R>4             \tag{7}
$$
(the last inequality from $c\ge8$ and $\lambda<101^\circ$ together with $R\lambda$ increasing: at $R=4$, $R\lambda\le8\arcsin(3/4)<7$). In particular $AC$ alignment at $\sqrt3$ is impossible. At $v=\sqrt3$ we also obtain $c\le8$.

### $v=2$

By (6), $k=0$ and $e_B(1)\ge3$. Hence $B$ consists of at least four hexagonal grid sites. With $b=4$, (6) gives $s=0$, so all $A$ sites are aligned to $B$. For $b=5,6$ the nearest $B$ direction is at most $60^\circ$ away and hence gives alignment or exactly $60^\circ$; again $A$ lies on the same grid. The label $\sqrt3$ occurs on $B$. No own $A$ chord has this length, the mixed $AB$ count is at most $2a$, and the own $C$ count is at most $g_C\le e_B(1)-2$. Allow up to $a$ additional $AC$ alignments. Therefore
$$
                  20\le e_B(\sqrt3)+e_B(1)-2+3a .
$$
At $b=4$ this fails since $a\le4$; at $b=5$ it requires $a\ge5$; at $b=6$ it requires $a\ge4$. The grid test excludes $a\ge5$. At $a=4,b=6$, (7) removes the alignment term, leaving at most $6+6-2+8=18$ pairs.

### $v=\sqrt3$

Now $\gamma=30^\circ$, $33^\circ<\alpha<34^\circ$. As in §5 an $A$ site with at least one mixed unit has no own unit step. Write $k$ now for the number of such sites with **two** mixed units, and $s$ again for the indicator of any site with no mixed unit on $A$. Each double is a midpoint of a unit $B$ gap, so $k\le e_B(1)$. The same degree count as in (6), with $q-k$ sites having mixed units instead of $q$, gives
$$
                        g_C+s\le e_B(1)+k-2 .
$$
In particular $e_B(1)\ge2$. Thus $B$ consists of at least three sites on a hexagonal grid. Also $a+b\ge9$ and $\omega>11^\circ$.

An $A$ direction must be $30^\circ$ or at least $\sigma=90^\circ-\alpha/2$ from every $B$ direction; this follows from $L(\sigma)=\sqrt3$. The $B$ gaps of $60^\circ,120^\circ$ admit only rays of the midpoint grid ($30^\circ$ modulo $60^\circ$). A gap of $180^\circ$ admits, besides the two flanks $30^\circ$ from its ends, the interval $[\sigma,180^\circ-\sigma]$ of width $\alpha$. Any point there other than $90^\circ$ excludes at least one of the flanks, by the forbidden own separation $(\alpha,60^\circ)$ since $\sigma-30^\circ>\alpha$. Two points there must be the endpoints and exclude both flanks. Thus at most three sites fit and equality uses only the midpoint grid. At $b=3$ the two short gaps leave a $240^\circ$ gap. Its two flanks and the interval $[\sigma,240^\circ-\sigma]$ of width $<3\alpha$ give at most five sites in that gap. Five would require both flanks, forcing all three remaining sites into $[90^\circ,150^\circ]$, too short for two steps $\alpha$.

Consequently $a\le6$ always, and $A$ lies on the midpoint grid if $b\ge5$ or if $b=4,a=6$. In these grid cases the preceding tests exclude $a\ge5$. At $a=4$ they imply (7), so $c=8$, $b=6$. At $\sqrt3$ the center adds $a$, the own $A$ count is at most three (adjacent grid steps), and $C$ contributes at most four since each such chord consumes arc length at least $\sqrt3$ in the $\lambda$ arc and $R\lambda<8$. The $AB$ count is zero as $\sigma$ is not on the midpoint grid relative to $B$. Even adding $b$ own $B$ pairs is insufficient. At $a=3$ we must have $b=6,c=9$ and $R-v>\sqrt3$ since $c=9$ requires $R\lambda\ge7$ by §1. Here $g_C\le6+3-2=7$, so $C$ contributes at most six $\sqrt3$ pairs owing to its long gap. At most two come from $A$, none from $AB$, and $a+b$ more from center and $B$, still too few.

This leaves $(a,b)=(5,4),(6,3)$, with $c=9$ and $n=19$. Some $A$ site has a mixed unit, since otherwise $k=0,s=1$ and $e_B(1)\le3$ would contradict the last gap bound. Its two adjacent $A$ gaps are at least $60^\circ$. A far contact is impossible: it would be diametral, forcing $c\le8$ by the arc estimate. Indeed at $(5,4)$ at most $2a+c=n$ pairs contribute; at $(6,3)$ we have $g_C=1$ since $e_B(1)=2$ and at most four $A$ sites can have mixed units, so $s=1$. Here $R\lambda\ge7$ implies $R>4$, hence $2\omega<\alpha$. On the chain of nine $C$ sites at unit steps, every three consecutive sites admit at most one incidence per sign at a fixed $AC$ separation. There are at most six such pairs, as required.

Finally all nine $C$ directions would have their opposite $120^\circ$ arcs strictly inside $A$ gaps of widths $w>120^\circ$. At most two gaps qualify. For a single such gap the interval of possible directions has width $w-120^\circ<81^\circ$, since at least one other gap is at least $60^\circ$ and three more exceed $33^\circ$. For two, the two intervals have total width below $21^\circ$ by the three remaining gaps. Neither allows nine directions with step at least $\omega>11^\circ$. This finishes the proof. $\square$
