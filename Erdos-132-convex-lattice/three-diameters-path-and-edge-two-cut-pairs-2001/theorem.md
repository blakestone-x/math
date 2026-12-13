# Three diameters forming a path and an edge: two occupied pairs of cut gaps

**Theorem.** Let $n\ge19$ distinct planar sites have diameter graph consisting of two edges with a common vertex, a third disjoint edge, and isolated vertices. Scale the second-largest distinct length to one, and let $A$ be the five diameter endpoints. Suppose the unit pairs outside $A$ occupy **two** pairs of opposite active gaps in the sense of the [component ledger](https://github.com/blakestone-x/math/blob/c8303516951ceb2230b7bd448097150b82eee3ff/Erdos-132-convex-lattice/unit-cut-diameter-component-ledger-1960/theorem.md). If the unit length occurs more than $n$ times, then the third-largest distinct length occurs at most $n$ times.

Thus two lengths, including the diameter, occur on at most $n$ unordered pairs each in this case. We do not assume all outer contacts, connectivity within either pair of gaps or support of every site. This does not treat one or zero occupied pairs of gaps.

## 1. The two cut staircases

Write $\mu$ for multiplicity, $D>1$ for the diameter, $F$ for all sites outside $A$, and pair names for lengths. Assume $\mu(1)>n$. A cut is a unit pair in $F$; write $C$ for the set of cut endpoints. The component ledger gives the strict polygon $H=A\cup C$ in cyclic order
$$
     P,X_1,\ldots,X_s,S,Z_1,\ldots,Z_u,Q,R,
                     Y_1,\ldots,Y_t,T,W_1,\ldots,W_v ,
           \qquad PQ=PR=ST=D.
$$
Indeed $ST$ crosses both other diameters; the two possible pairs of gaps traversed by cuts are $PS$ with $RT$ and $SQ$ with $TP$. All four lists are nonempty. The cut cells $(h,l)$ where $X_hY_l=1$ form a monotone path from $(1,1)$ to $(s,t)$ advancing one in either or both coordinates. Simultaneous advances separate components. Similarly for $Z,W$. The only other possible unit pairs in $H$ are the outer marks
$$
       RX_1,\ TX_s,\ PY_1,\ SY_t;
            \qquad TZ_1,\ PZ_u,\ SW_1,\ QW_v.                \tag{1}
$$
In particular all polygon sides are subunit. Write $d<1$ for the third-largest distinct length. The four sides of the active quadrilateral $PSQT$ are at most $d$. Their squared sum is at least the sum of the squared diagonals, by the midpoint identity. Consequently
$$
                 D^2\le 2d^2<1+d^2,\qquad d>1/\sqrt2.          \tag{2}
$$

Write $c=s+t+u+v$, $g\ge2$ for the number of components of the cut graph on $C$ and $k$ for the number of missing marks in (1). Outside $H$ the sites are singles, junctions and unsupported sites according as they have one, two or zero unit neighbors, necessarily active. Denote their respective counts by $b,j,i$. A junction's two supports must be on the same side of **each** cut since the cut crosses both of its unit pairs. The only possibility is $Q,R$; indeed the two active partitions are $PT\mid SQR$ and $PS\mid QRT$. There is at most one such site. Counting $c-g$ cuts, the marks and the units at singles and junctions gives
$$
 \begin{gathered}
    n=5+c+b+j+i,\qquad
    \mu(1)-n=3-g-k-i+j,\qquad
    (g-2)+k+i\le j\le1 .                                     \tag{3}
 \end{gathered}
$$

Set $w=QR,\ p=D^2-1$, let $\nu$ be the internal unit bisector of $PQ,PR$ at $P$ and put
$$
     h=\sqrt{D^2-w^2/4},\quad a=\sqrt{1-w^2/4},\quad
     \ell=h-a=p/(h+a),\qquad L=P+\ell\nu .
$$
This geometric point lies strictly in the triangle $PQR$ and is the only possible junction: $QL=RL=1$ and the other intersection is outside the unit disk at $P$. We have $\ell<d$ by $p\le 2d^2-1<d^2$ and $h+a>\sqrt3$. For any $B$ with $BQ,BR\le1$,
$$
  4h\,\nu\cdot(B-P)=2BP^2+2D^2-BQ^2-BR^2\ge2p>2h\ell ,
   \qquad BL<BP.                                              \tag{4}
$$
In particular $SL,TL<d$, and a selected $L$ can be at $d$ from a cut vertex only at $Y_1$ or $Z_u$, requiring the corresponding mark at $P$.

## 2. Unit arcs and their possible contacts

For each active center $M$ use the following table of its polygon neighbors $N,N'$ and its two contact positions $U,V$:
$$
 \begin{array}{c|cccc}
 M&N&U&V&N'\\ \hline
 P &X_1&Z_u&Y_1&W_v\\
 S &Z_1&Y_t&W_1&X_s\\
 T &W_1&X_s&Z_1&Y_t\\
 Q &Z_u&L&W_v&R\\
 R &Y_1&L&X_1&Q .
 \end{array}                                                  \tag{5}
$$
Here $N'U=NV=1$, and $MU=MV=1$ except for the one deficient mark if $k=1$. In an intact row the rays to $N,U,V,N'$ are in order or reverse order. At $P,S,T$ this is polygon order. At $Q$ ray $QL$ is between $QR,QP$, and $QW_v$ is on the $QR$ side of $QP$ closer in angle to $QR$ than $QL$ is, by $RW_v<RL=1$. Reverse to handle $R$.

All site rays from $M$ lie in the open semicircle about any mate ray by the diameter disk. The ray to $L$ lies there too at $Q,R$. Thus on the unit circle at $M$, distance to any fixed site other than $M$ at an intermediate ray is strictly smaller than the larger endpoint distance. Every single $B$ supported by $M$ lies strictly on the short arc from $U$ to $V$ in an intact row: extending past either bound violates $BN',BN<1$ by (5). Along that arc distance to $N$ increases strictly and to $N'$ decreases strictly.

If a mark is missing, reverse its row if necessary to have $MU=1$ and $e=MV<1$. The same monotonicities hold for singles, all of them between the two rays, on the $N'$ side of $U$ since $N'U=1>N'B$. Indeed $U$ is between $N,N'$ as before, and $V$ is between them by polygon order. For $z=MN<1$ we have
$$
      \cos\angle NMB>z/2,\qquad
      \cos\angle NMV=(z^2+e^2-1)/(2ze)<z/2
$$
since $NV=1>NB$. This places every single on the $N$ side of $V$; no order between $U,V$ is required if there are no singles.

These observations give the following restrictions.

* No two singles are at distance $d$. On an intact arc with both bounds selected, use strict intermediate comparison since both endpoints are within $d$ of the other single. Two singles on a deficient row are separated by less than the larger of their distances to its selected $U$; all such distances are at most $d$. If $L$ is unselected, all rows are intact. Only the case of two rows from $Q,R$ then needs further attention: either single $B$ has $BL<BP\le d$ by (4), so the same comparison still applies.
* If $L$ is selected, only a $P$-single can be at distance $d$ from it, by (4), and only when the $P$ row is deficient, by endpoint comparison. Even then there is at most one such single. The closed $d$-disk at $L$ cuts the unit circle at $P$ in a short arc containing the selected $U$, since $UL\le d$. All singles are strictly to one side of $U$ within a half-turn, allowing at most one other boundary contact.
* If $i=1$ all marks and $L$ are present. The unsupported site has distance strictly below $d$ to $L$ by (4), hence also to all singles by endpoint comparison.

## 3. Localization

Every vertex of $H$ is visible at unit scale: a cut vertex has a cut partner, and every active vertex has a partner in $C$ by (1), or, in the case of $Q,R$ with a missing mark, the selected $L$ by (3). These partners belong to $F$ and their unit disks contain all sites.

If $i=1$, the unsupported site $B$ has at most two $d$-contacts in $H$. In fact their directions from $B$ lie on a common arc of width at most $\pi/2$ by (2): unwrap about one ray, then compare the extremes. For three or more take an intermediate contact $V_0$ and extremes $E_0,G_0$. Translating $B$ to the origin, a unit witness $Z\in F$ of $V_0$ satisfies $Z\cdot V_0\le\min(Z\cdot E_0,Z\cdot G_0)$ because the witness disk encloses both extremes. Thus $-Z$ points between the internal bisectors of the two consecutive angular intervals cut by $V_0$, strictly inside the arc. The scalar products with $Z$ of the extremes are strictly negative even for width $\pi/2$. Both extremes are farther than $d$ from $Z$, hence at one. This puts three points on two circles of unequal radii, impossible.

We use the acute scan of [the pinned order lemma](../exposed-targets-pinned-distance-degree-1899/theorem.md). In the list of other polygon vertices a pin in $H$ has one block of entries above $d$: at $P,S,T,Q,R$ the respective blocks are
$$
           (Z_u,Q,R,Y_1),\quad (Y_t,T,W_1),\quad (X_s,S,Z_1),
              \quad(W_v,P),\quad(P,X_1),
$$
omitting any missing mark. At each cut pin take its cut interval extended by the present outer marks. A $d$-target in $H$ must immediately flank the block. Indeed scan from a diameter at an active pin or a cut at a cut pin; all directions are acute to the starting ray by the corresponding enclosing disk. Polygon order gives angular order, and any intervening subunit vertex is visible and at most $d$ away, prohibiting the proposed target by the scan. Apply the test at **both** ends.

From a single at $M$, only $N,N'$ can be $d$-targets in $H$. We include the exterior check. For any side whose outer closed half-plane contains the single, both side endpoints are strictly nearer than the side length. Use comparison (1) of [junction locality](../matching-junction-locality-1963/theorem.md): it suffices that the two endpoints have respective inner witnesses at distance at least one with the cross distances and witness separation at most one. If there is a common witness at the same radius at least one to both endpoints, this also follows directly: in coordinates with endpoints $(\pm l/2,0)$ and witness on the positive vertical axis, the exterior point in the unit disk at the witness lies at most $l/2$ from the origin, giving both strict inequalities except at the endpoints.
For consecutive vertices on a cut list take their cut partners on the opposite list, identical or within one even at a component break. On $QR$ take $P$. On each active-cut side, use the common cut partner when the corresponding outer mark is retained. More explicitly, for lists $A_1,X_1,\ldots,X_s,A_2$ and $B_1,Y_1,\ldots,Y_t,B_2$ bounding a staircase, on $A_1X_1$ use $Y_1$ when $A_1Y_1=1$. Otherwise take $B_1,Y_1$: $A_1B_1=D,\ B_1X_1=1$ by the one-missing-mark rule. Swap lists, reverse both, or use the other staircase for the remaining sides.

Thus the relevant vertices are in polygon order along the far chain: for an exterior pin the far endpoints of rays through the polygon trace the inner-facing sides, with both ends of any tangent side excluded by the preceding comparison. On a side use the inward semicircle, and inside use cyclic order. From the single's unit ray a $d$-target is acute by (2); a forward-ray target cannot be a strict hull vertex. The same scan as before excludes any intervening polygon vertex. This proves the restriction. A selected $L$ needs no scan, by (4).

## 4. Charges

For an $X,Y$ staircase with $c_0=s+t$ endpoints, first count these polygon positions.

* A vacancy between the lists must border a cut interval in both row and column. The bordering cells differ by $(1,1)$, giving either one possible vacancy at a turn or at most two at a simultaneous advance. No pair on the same list passes the block tests.
* At the start at most one position among $PY_2,RX_2$ passes: the former requires $X_1Y_2=1$, the latter $X_2Y_1=1$; a simultaneous first step permits neither. Likewise the end permits at most one of $SY_{t-1},TX_{s-1}$. Ignore nonexistent indices. The active positions $PT,SR$ are possible only if $s=t=1$, in place of these two charges.
* Thus the bound is $c_0-1$ except at a single cell, where it is two. For one component with $l\ge2$ cells count at most $l-2$ turns and two end charges. For several components, a component with $l$ cells contributes at most $l-1$ turns and outside end charges combined, since it has at most one outside end, and a one-cell component cannot claim that end. With $g_0$ components there are $c_0-g_0$ cells, and adding $2(g_0-1)$ bridge positions gives at most $c_0-2$.

Apply the same rule to $Z,W$, with bounding vertices $(P,S;R,T)$ replaced by $(S,Q;T,P)$: the active positions there are $SP,QT$. Write $\epsilon$ for the number of single-cell staircases. The two bounds together cost at most $c-2+\epsilon$. Allow also the $k$ missing marks in (1). The only other polygon candidates are
$$
                      X_sW_1,\quad Y_tZ_1,\quad QX_1,\quad RW_v.             \tag{6}
$$
Indeed the active flanks at $P,S,T$ are all in the staircase counts, while at $Q,R$ the extra positions are $QX_1,RW_v$. At $X_1$ the predecessor of $R$ is $Q$, at $X_s$ the successor of $T$ is $W_1$, and likewise on the other lists. A missing outer entry replaces the affected flank by the missing pair itself; in particular each charge in (6) requires **every** mark extending its incident cut intervals in that direction. For instance $X_sW_1$ requires $TX_s=SW_1=1$, and $QX_1$ requires $RX_1=1$.

Use two slots per row of (5), one toward each neighbor, for all single contacts in $H$ and any endpoint contacts in those directions under (6) or (4). Each slot holds at most one pair by the monotonicities of §2. Write $b_M$ for the number of singles in row $M$.

1. $X_sW_1$ occupies both the $T$ slot toward $W_1$ and the $S$ slot toward $X_s$. The same applies to $Y_tZ_1$ in the two other slots of these rows. A group of two slots can cost two distinct pairs only if both are single contacts. Together these rows cost at most $2+b_S+b_T$ since there are at most $2(b_S+b_T)$ single contacts.
2. The $P$ row covers only singles and costs at most $1+b_P$. Equality requires a unique $P$-single meeting both $X_1,W_v$.
3. The $R$ row covers its singles, $QX_1$ and possibly $LY_1$. It costs at most $1+b_R$ plus at most one for $LY_1$ when $L$ is selected and $PY_1=1$. Indeed without that last pair the two slots hold at most one nonsingle contact. Likewise the $Q$ row costs $1+b_Q$ at most plus at most one for $LZ_u$ when selected and $PZ_u=1$. If $L$ is selected and the $P$ row is deficient, the possible single-to-$L$ charge of §2 replaces the unavailable $L$-to-cut charge.

Thus the slots and all pairs within the singles and junctions cost at most $5+b+2j$. Consequently
$$
           \mu(d)\le c-2+\epsilon+k+5+b+2j+2i
                  = n-2+\epsilon+j+i+k.                        \tag{7}
$$
If both staircases are single cells, instead use at most four staircase positions, one missing mark, ten slots, one single-to-$L$ pair and two unsupported contacts, a total of at most $18$. Otherwise (3),(7) suffice except when
$$
                  \epsilon=1,\quad j=1,\quad i+k=1,
$$
and even then an overrun requires equality in **every** charge.

## 5. The single-cell obstruction

Reverse and exchange $S,T$ and $Q,R$ if necessary, so $s=t=1$ is the single cell. Both $PT=SR=d$ are required, hence all four marks $RX_1,TX_1,PY_1,SY_1$ hold by the corresponding active block tests. Write $X=X_1,\ Y=Y_1$.

We first obtain a small radial bound:
$$
                   r=PX<\sqrt{2-\sqrt3}<1/\sqrt3.             \tag{8}
$$
Indeed $PR=ST=D$, $PT=SR=d$ make $T,R$ reflections across the perpendicular bisector of $PS$ on the same side of $PS$. In coordinates $P=(-l/2,0),S=(l/2,0)$ with $l=PS<1$ and $R,T$ above, $Y=(0,\sqrt{1-l^2/4})$ since $PY=SY=1$. Also $RX=TX=1$ puts $X$ on the same axis but below $PS$ by polygon order. Thus $XY=1$ gives $r^2=2(1-\sqrt{1-l^2/4})$, proving (8).

By the saturated $P$ and $R$ charges there must be a single $B$ and the contacts
$$
                BX=BW_v=LY=QX=d .
$$
In fact the $R$ row has only two slots, and attaining $2+b_R$ forces $b_R=0$ and both endpoint contacts. Reorient coordinates:
$$
  P=(0,0),\quad Q=(-w/2,h),\quad R=(w/2,h),\quad L=(0,\ell),
       \quad X=(x,m),\quad Y=(u_0,v_0),\quad \delta=1-d^2.
$$
Thus $2wx=QX^2-RX^2=-\delta$, so $x<0$.

**If $PZ_u<1$**, the charge replacing $LZ_u$ requires $BL=d$. Thus $B$ and $Y$ are distinct reflections about $PL$, since $PB=PY=1$ and $BL=YL$. Write $B=(-u_0,v_0)$. Now
$$
               -4u_0 x=YX^2-BX^2=\delta=-2wx ,
$$
so $u_0=w/2$. Hence $v_0=a$ (the negative sign would put $Y$ farther than one from $R$), and $B,Q$ have the same first coordinate. Since $BX=QX$, we obtain $m=(a+h)/2>\sqrt3/2$, contradicting (8).

**If $PZ_u=1$**, saturation of the two $Q$ slots also forces $b_Q=0$ and $RW_v=LZ_u=d$. In particular $QW_v=1$ by the reverse flank test. Thus $X,W_v$ reflect across $PL$ since $RX=QW_v=1,\ QX=RW_v=d$, both on the $P$ side of $QR$. Consequently $B$ is on $PL$, at $(0,1)$ rather than $(0,-1)$ by $BQ\le1$. Also $Y,Z_u$ reflect across $PL$, by their equal distances to $P,L$. They are within one of each other; they lie in the upper half-plane by their distances at most one to $Q,R$ (adding the squared distances suffices). In polygon ray order from $P$, $Y$ is on the $R$ side of $PL$ and $Z_u$ on the $Q$ side, so $u_0,v_0>0$ and $\theta=\angle YPL\le\pi/6$.

Since $PY=XY=1$, we have $2X\cdot Y=r^2$, forcing $m>0$ because $x<0$. Subtract the squared distances $QX^2=BX^2$ and use $LY=d$:
$$
               p=\delta/2+2(h-1)m,\qquad
               \delta/2=v_0\ell-\ell^2/2<\ell=\frac p{h+a}.
$$
If $h\le1$ this already contradicts $h+a>\sqrt3$. If $h>1$, $\cos\angle YPX=r/2$ and the angular triangle inequality give
$$
  m=r\cos\angle XPL\le r\sin(\theta+\arcsin(r/2))
        \le\frac{\sqrt{11}+\sqrt3}{12}<\frac9{20}.
$$
Here $\theta+\arcsin(r/2)<\pi/2$ and we substituted $1/\sqrt3$ for $r$ and $\pi/6$ for $\theta$; use $\sqrt{11}<10/3$ and $\sqrt3<7/4$ for the last bound. Since $2(h-1)<p$ and $h+a>1+\sqrt3/2>20/11$, we obtain $p<(11/20+9/20)p=p$, again impossible.

This completes the single-cell exclusion and the proof. The reflection method is also used in our separate one-occupied-pair analysis; no result from that analysis is assumed here.

Run **python3 -B verify.py** and compare with **replay.txt** for finite diagnostics of the flank inventory and bounds. These are not a substitute for the geometric proof. No external peer review, formal verification or priority claim is made.
