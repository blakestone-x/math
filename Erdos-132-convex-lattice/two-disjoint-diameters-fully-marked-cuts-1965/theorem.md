# Two independent diameters with fully marked cut boundaries

Let $n\ge19$ distinct planar sites have two largest distinct distances $D>1$ and one. Assume the **entire** diameter graph consists of exactly two disjoint edges and isolated vertices. Write $A$ for the four diameter endpoints, $F$ for all other sites, $d$ for the third-largest distinct distance, and $\mu$ for unordered pair multiplicity. A *cut* is a unit pair in $F$. Let $C$ be the set of cut endpoints and $H=A\cup C$.

Use the [component ledger](../unit-cut-diameter-component-ledger-1960/theorem.md). Assume:

* there is at least one cut;
* $g=q$: in each occupied pair of opposite active gaps, the cut graph there is connected;
* $k=0$: all four outer contacts of each occupied gap pair, and both active cross legs of each unoccupied pair, have length one.

Let $I\subseteq F$ comprise the sites with no unit partner; let $i=|I|$.

**Theorem.** Under these hypotheses, if $i\ge1$ and $\mu(1)>n$, then $\mu(d)\le n$. In particular the diameter and some other distance are rare (each occurs on at most $n$ pairs).

Together with the [all-supported result](../two-diameters-supported-with-unit-cut-1947/theorem.md), this proves two rare distances throughout the indicated fully marked class. Relative to the component ledger, the remaining **unsupported** cut cases for two independent diameters under $\mu(1)>n$ have $i=1$ and either $(q,g,k)=(1,2,0)$ or $(1,1,1)$. This theorem does not include those cases.

## 1. Notation and inputs

Assume $\mu(1)>n$, $i\ge1$. Put $c=|C|$, $E=F\setminus(C\cup I)$. A site in $E$ has no unit neighbor outside $A$; it is either a *single*, with one unit contact, or a *junction site*, with two. Denote these counts by $S,j$. Then
$$
                  n=4+c+S+j+i.
$$
By the [component identity](../unit-cut-diameter-component-ledger-1960/theorem.md), $\mu(1)-n=j+q-i$ and $j\le4-2q$. Thus the possibilities are
$$
\begin{array}{c|c|c}
q&i&j\\ \hline
1&1&1,\ 2\\
1&2&2\\
2&1&0 .
\end{array}                                                     \tag{1}
$$

Read the strict polygon of $H$ in cyclic order as
$$
 P,\ X_1,\ldots,X_s,\ R,\ Z_1,\ldots,Z_u,\ Q,\
 Y_1,\ldots,Y_t,\ T,\ W_1,\ldots,W_v .
$$
Here $PQ=RT=D$, writing pair names for lengths. The $X,Y$ lists form one connected cut staircase, $s,t\ge1$, with
$$
               QX_1=TX_s=PY_1=RY_t=1.                         \tag{2}
$$
If $q=1$, $Z,W$ are empty and $PR=QT=1$. If $q=2$, $Z,W$ form a second staircase with $u,v\ge1$ and
$$
              TZ_1=PZ_u=RW_1=QW_v=1 .
$$
All active sides in the **polygon of $H$**, and indeed every side of that polygon, are of length at most $d$: cut and active-to-cut contacts have the indicated opposite positions; for $q=1$ the two surviving active polygon sides $PT,RQ$ are strictly below one. All statements about a displayed center also apply after cyclic relabeling and reversal preserving this setup.

We use [the sparse staircase theorem](../two-diameters-sparse-staircase-contacts-1967/theorem.md) (theorem file SHA-256 cadb9a3d2a7373dcc69dbec060de323b7b7f2fe25091962e376094bc2b49bb09):

* Each site in $I$ has at most two $d$-contacts in $H$ when $d\ge1/\sqrt2$, **including equality**. For $d<1/\sqrt2$ we have $q=1$, at most three runs of steps in the staircase, and at most seven such contacts per site.
* In a staircase with $r$ runs and $c_0$ cut endpoints, the $d$-pairs between its two lists number at most $\max(0,r-1)$, and $r\le c_0-2$. The latter follows by counting steps, including the single-cell case.

## 2. The supporting arcs

In the case $q=1$ write $x=PT$, $y=RQ$ and use the trapezoid coordinates from the sparse staircase proof:
$$
 P=(-x/2,0),\quad T=(x/2,0),\quad R=(-y/2,h),\quad Q=(y/2,h),
 \qquad h=\sqrt{1-(x-y)^2/4}.
$$
The only possible junction sites are
$$
       J=(0,\sqrt{1-x^2/4}),\qquad
       K=(0,h-\sqrt{1-y^2/4}),                                \tag{3}
$$
supported by $P,T$ and $R,Q$ respectively. Indeed any cut separates the two active blocks $\{P,T\},\{Q,R\}$, so both supports of a junction site lie in one block. The other intersection of the unit circles at $P,T$ lies outside the opposite disks, and likewise for $Q,R$. We treat $J,K$ as **geometric points** even if unselected. Their distances to the opposite active pair are strictly below $d$: for instance $JQ^2=y^2/4+(h-\sqrt{1-x^2/4})^2$, where
$$
 |h-\sqrt{1-x^2/4}|
     =\frac{|2xy-y^2|}{4(h+\sqrt{1-x^2/4})}
     \le \frac{2d^2}{4\sqrt3}.
$$
Also
$$
        JK\ge\sqrt3-1>1/\sqrt2.                               \tag{4}
$$
If both are sites then neither meets a cut and $JK\le d$. In particular $d<1/\sqrt2$ requires $j=i=1$ by (1).

For any $B\in F$ we have
$$
                BJ<\max(BR,BQ).                              \tag{5}
$$
Indeed the ray $PJ$ lies strictly between $PR$ and $PQ$, by the first components of their unit directions $(x-y)/2,\ x/2,\ (x+y)/(2D)$ respectively (the last exceeds $x/2$ since $D^2=1+xy$ and $x<1$). All rays from $P$ to the sites and to $J$ lie in the open semicircle about $PQ$. Thus on the unit circle an intermediate ray is strictly closer to $B$ than the farther endpoint ray. Extending the unit step on $PQ$ to $Q$ cannot decrease its distance to $B$, since $PB\le1$. This proves (5), and the reflected statement holds for $K$.

For either value of $q$ consider the unit contacts of $P$ in $F$. Write
$$
        L=\begin{cases}T&q=1,\\W_v&q=2,\end{cases}\qquad
        J_P=\begin{cases}J&q=1,\\Z_u&q=2.\end{cases}
$$
All these contacts lie on the closed unit arc at $P$ from $J_P$ to $Y_1$, whose endpoints may include an unselected junction. To see this, the rays from $P$ occur in the order
$$
                  X_1,\ J_P,\ Q,\ Y_1,\ L                     \tag{6}
$$
in its open semicircle, by convexity and, for $q=1$, the location just proved. The two outer rays belong to the immediate polygon neighbors of $P$ in $H$. Now $X_1Y_1=LJ_P=1$. Extending the arc past $Y_1$ violates the unit disk about $X_1$, and extending past $J_P$ violates that about $L$, by strict angular comparison. This proves the assertion. On this arc distance to $X_1$ strictly increases in the order (6) and distance to $L$ strictly decreases. Only the two endpoints can have other unit partners in $H$: for $q=1$ this follows from (2), (3) and the description of junctions; for $q=2$ it follows from the complete contact lists. Thus a $P$-single is strictly between the endpoints.

We record three consequences.

* A single on this arc has distance **strictly below $d$** to $Q$. Both endpoints of the arc are within $d$ of $Q$ by (2), (3) and the absence of unit edges on the sides of $H$. Use strict angular comparison. More generally for any fixed site different from $P$, the distance at an interior point of the arc is less than the maximum of the two endpoint distances, by the same open semicircle.
* There is no $d$-pair from $I$ to $E$. An $I$-site has distance at most $d$ to all of $H$ and strictly less to $J,K$ by (5); apply the preceding endpoint comparison to all singles.
* Within $E$, only $JK$ can give a $d$-pair. For a pair of singles, at least one has both supporting arc endpoints selected: this holds automatically for $q=2$ or $j=2$. For $q=1$, $j=1$ the exception is when both arcs have the same unselected endpoint, say $J$. In that case the singles are supported by $P$ or $T$, so each has distance below $d$ to $J$ by (5). Thus in every case endpoint comparison gives strict shortness, since the other single can have no cut to a selected endpoint. For a single and a selected junction on the same supporting arc, both endpoints are selected and the same reasoning applies. For the opposite pairing, take a $P$-single $B$ and a selected $K$. The ray $QK$ lies strictly between $QT$ and $QP$ by the counterpart of (5). It lies therefore strictly between $QT$ and $QX_1$; both $T,X_1$ are on the unit circle about $Q$. Since $BT,BX_1\le d$, we get $BK<d$. This covers every pairing by symmetry.

**The edge inside $I$.** If $i=2$, consider
$$
             K_1(H)=\bigcap_{h'\in H}\overline B(h',1).
$$
Both sites of $I$ are strictly interior. Fix one of them, $B$. We claim the boundary of $K_1(H)$ is in the closed $d$-disk at $B$. A boundary point $U$ has distance one to some center in $H$. At an active center $P$, the same arc confinement as (6) holds: $U$ is within one of the mate $Q$ and the neighbors of $P$. The endpoints of the arc are within $d$ of $B$ by (5) and the definition of $I$.

At a cut center $X_a$, let $u_0,v_0$ be its preceding and succeeding polygon neighbors. Let $p_0,q_0$ be its first and last cut partners in the $Y$ list. We have $u_0p_0=v_0q_0=1$, by the unit steps and (2). In the view from $X_a$ the rays occur in the order $v_0,p_0,q_0,u_0$, allowing $p_0=q_0$. A feasible unit ray must be acute to both $u_0,v_0$ because $U$ lies in their two unit disks. It must lie between the rays to $p_0,q_0$: the distance condition at $u_0$ excludes every earlier ray and that at $v_0$ excludes every later one. More explicitly unwrap $v_0,u_0$ at angles $0,\theta$ with $0<\theta<\pi$. The feasible angles lie in $(\theta-\pi/2,\pi/2)$, and the two indicated disk constraints put the lower and upper bounds exactly at $p_0,q_0$. On that short arc the $d$-disk about $B$ contains both endpoints and hence the whole arc: a radius-$d$ disk with $d<1$ cuts a unit circle in a short arc, possibly a singleton or empty. This also works at each other cut center. This proves our claim; a farthest point from $B$ in $K_1(H)$ is on its boundary, so the other interior site is strictly nearer than $d$.

## 3. Where third-distance contacts can occur

All the vertices of $H$ are visible at unit scale, with enclosing unit disks witnessed by cut partners or by (2) and its counterpart. We use the acute scan of [batch 1899](../exposed-targets-pinned-distance-degree-1899/theorem.md): from a pin with a partner at length $L$, once the scan from that ray passes a visible target at scale $L$ at a distance below $L$, any later site at acute deviation on that side is strictly nearer. No global inequality on $D^2$ is needed for that statement.

At each $H$ vertex the entries above $d$ form one cyclic block of the other polygon vertices, directly from the staircase and the outer contacts. Its $d$-targets in $H$ must be immediately outside the block. Indeed from an active pin scan from its diameter ray at scale $D$, and from a cut pin from a cut ray at scale one. Deviations are acute by the diameter bound or the enclosing unit disk respectively, and polygon rays are ordered by convexity. An intervening entry below one is at most $d$ and rules out the proposed target. We apply the immediate-neighbor test **in both directions**.

For a site $B$ of $E$, too, all its $d$-targets in $H$ must immediately flank its block of one or two active unit contacts. Here are details to cover exterior sites. Consider a polygon side $U_0V_0$ of length $b\le d$. In its open inner half-plane there is a witness $Z$ with $U_0Z\ge1$, $V_0Z=1$, and another (possibly the same one) with the roles reversed. On adjacent cut vertices take their shared cut partner; on $P X_1$ take $Q$ and $Y_1$; on $PT$ for $q=1$ take $Q$ and $R$. These examples and symmetry cover all sides.

Suppose $B$ is in the opposite closed half-plane. Put $U_0=(0,0)$, $V_0=(b,0)$, $Z=(z,a_0)$ with $a_0>0$, $B=(t_0,b_0)$ with $b_0\le0$. For $\Delta=U_0Z^2-1\ge0$ we have $2bz=b^2+\Delta$; hence from $BZ\le1$,
$$
              0<U_0B^2\le 2zt_0-\Delta.
$$
In particular $t_0>0$, and by reversal $t_0<b$, whence $U_0B^2<b^2$ and likewise $V_0B^2<b^2$. Thus both ends of every such side are excluded. As in the angular localization argument of [batch 1963](../matching-junction-locality-1963/theorem.md), the relevant rays follow polygon order: from outside, far endpoints on rays through the polygon trace the far chain in a sector of width below $\pi$; tangent sides lose both ends by the preceding test. For a pin on a side use the inward semicircle after excluding both ends; for an interior pin use cyclic order.

From a unit ray $BP$, a $d$-target different from $Q$ makes an acute deviation, since its distance to $P$ is at most one. The mate $Q$ itself is strictly nearer than $d$ to $B$ by §2, including for junctions. A forward-ray target cannot be a strict hull vertex. For either direction of scan choose the starting unit contact nearest to the target in angle, leaving no intervening unit ray. An intervening polygon vertex would be visible and at most $d$ away, impossible by the acute scan. This proves the claimed restriction.

## 4. Counting the polygon pairs

We decompose the mutually eligible positions from §3 into staircase contributions and side slots. First consider the $X,Y$ staircase, with $c_0=s+t$ endpoints.

* Cross-list contacts cost at most $\max(0,r-1)$ by the sparse staircase theorem. There are no same-list contacts, since the unit block on one list is on the opposite list with possibly its bounding active vertices, and the immediate positions do not reach back to the first list.
* At the start there is at most one candidate among $P Y_2,Q X_2$, ignoring nonexistent indices. In fact the former needs $X_1Y_2=1$ by the reverse immediate-neighbor test at $Y_2$, hence a first step increasing the $Y$ index. The latter needs a first step increasing the $X$ index. At the end at most one of $R Y_{t-1},T X_{s-1}$ is possible, according to the last step.
* The candidate active sides $PT,RQ$ are possible only if $s=t=1$; for instance $PT$ requires $t=1$ at $P$ and $s=1$ at $T$. In this case neither preceding bullet contributes.

We have charged at most
$$
              b(c_0)=\max(2,c_0-1)                              \tag{7}
$$
positions to the staircase, since $r\le c_0-2$. If $d<1/\sqrt2$, we may also bound this by **four positions** by $r\le3$. For $q=2$ apply the same rules to the second staircase (the active sides it tests are $PR,QT$).

Here is the rest of the polygon list, obtained by taking the other flanks of the corresponding blocks:
$$
\begin{array}{c|l}
 q=1 & P X_s,\quad R X_1,\quad Q Y_t,\quad T Y_1\\
 q=2 & X_1 Z_u,\quad W_v Y_1,\quad X_s W_1,\quad Z_1 Y_t .
\end{array}                                                     \tag{8}
$$
For clarity, the block at $P$ is $(R,Q,Y_1)$ or $(Z_u,Q,Y_1)$ respectively, and at $X_a$ the block is its cut interval extended by $Q$ if $a=1$ and $T$ if $a=s$. For $q=1$ the position before $R$ at pin $P$ gives $P X_s$; the other flanks at actives follow by symmetry. For $q=2$ the active flanks are already in the two staircase lists. At $X_1$ the position before $Q$ gives $X_1 Z_u$ and at $X_s$ that after $T$ gives $X_s W_1$; the other lists give the same pairs or the remaining two in (8). This exhausts also singleton lists.

## 5. Side slots and the junction debit

There are eight directed slots, one from each active center to each of its two neighbors in $H$. At $P$ the two slots cover these candidates:

* toward $X_1$: a $P$-single to $X_1$, or $J_P X_1$ if $J_P$ is a site;
* toward $L$: a $P$-single to $L$, or $Y_1 L$.

Each slot accounts for at most one pair at $d$ by strict monotonicity on (6). The slots cover (8) and all $E$-to-$H$ possibilities by §3, since the candidates at a junction immediately flank its two active supports. For $q=1$ the only junction-to-$H$ candidates are $J X_1, J Y_t, K X_s, K Y_1$. We show that the number of **distinct pairs** covered by the eight slots is at most
$$
                         \min(8,4+S).                          \tag{9}
$$

When $q=2$, each pair in (8) occupies two slots if realized, for example $X_1Z_u$ occupies $P$ toward $X_1$ and $Q$ toward $Z_u$. The four such groups partition the slots. A group costs at most one pair unless both slots charge single contacts. Each such extra cost uses two single contacts, and all singles together supply at most $2S$ of them, proving (9).

When $q=1$, four slots point to actives and four point to cut endpoints. Single contacts in the latter cost at most $S$ since each single has only one slot of that kind. Each junction charge in the latter cancels a **distinct** slot in the former. We prove this for $J X_1=d$, which cancels the slot $Q$ toward $R$.

Here $J$ is an actual site of $E$. At $Q$, the angle from $QT$ to $QJ$ is $\arccos(QJ/2)>\pi/3$, since $TQ=TJ=1$ and $0<QJ<d$. The ray $QJ$ is on the $R$ side of $QP$ by the position of $PJ$ between $PR$ and $PQ$. The contact ray $QX_1$ lies on that same side, but makes angle at most $\pi/3$ with $QT$ since $TX_1\le1$. The other $Q$ contacts in $F$, if any, have rays strictly between $QT$ and $QX_1$ by the $Q$ counterpart of (6) and the position of $K$ between $QT$ and $QP$. All these directions lie in the open semicircle about $QP$. Thus every such other contact is **strictly farther** from $J$ than $X_1$ is. It cannot have distance one from $J$: both sites are in $F$ and $J\in E$ excludes any cut through it. Nor can it be a diameter endpoint. This rules out all such other contacts, in particular $Q$-singles.

Also $RX_1<JX_1=d$, since $PR=PJ=1$ and the rays from $P$ to $X_1,R,J$ occur in this order in an open semicircle. This eliminates the other possibility in the slot $Q$ toward $R$. The four cancellations, displayed to make injectivity explicit, are
$$
    J X_1\mapsto Q\to R,\quad J Y_t\mapsto R\to Q,\quad
    K X_s\mapsto T\to P,\quad K Y_1\mapsto P\to T .
$$
Thus (9) holds without assuming a strict diameter bound on an abstract intersection of disks.

## 6. The total

Only staircase pairs, slot pairs, possible $JK$, and $I$-to-$H$ contacts remain.

* If $d<1/\sqrt2$, then $q=1$ and $i=j=1$. The respective bounds are $4,8,0,7$, summing to $19\le n$.
* Let $d\ge1/\sqrt2$. For $q=1$, $c\ge3$, the total is at most
  $$
            c-1+(4+S)+(j-1)+2i=n-2+i\le n.
  $$
  For $c=2$ use $2+8+1+4=15$.
* For $q=2$ we have $i=1,j=0$. Write $\epsilon$ for the number of single-cell staircases. The staircase charges sum to at most $c-2+\epsilon$, giving at most $c+4+S+\epsilon\le n$ if $\epsilon\le1$. If both are single cells use $4+8+2=14$.

This proves the theorem. Run **python3 -B verify.py** and compare with **replay.txt** for finite cyclic-inventory and arithmetic diagnostics, not a substitute for the geometric proof. No external peer review, priority or formal verification claim is made.
