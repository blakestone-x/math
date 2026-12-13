# Two diameters sharing a vertex: all orders

**Theorem.** For $n\ge5$ distinct planar points whose entire diameter graph consists of the two edges $PQ,PR$ and isolated vertices, at least two distinct distances have multiplicity at most $n$ among unordered pairs.

We prove this without a classification of small few-distance sets. A unit cut will force a fully marked staircase. The two lists of cut ends and their three supporting arcs give the main count. If a list is a singleton, an absolute bound leaves a short chord calculation.

## 1. Notation and the case without a cut

Scale the second-largest distinct length to one. Let $D=PQ=PR>1$, using pair names for distances, and denote multiplicity by $\mu$. Put $A=\{P,Q,R\}$, $F$ all remaining sites. A **cut** is a unit pair within $F$. A length is rare if its multiplicity is at most $n$. The diameter is already rare. Assume $\mu(1)>n$.

We will use the following small-order test. If only the diameter is rare, the number of distinct lengths **strictly below one** is at most
$$
       \left\lfloor\frac{\binom n2-2}{n+1}\right\rfloor-1
       =\left\lfloor\frac{n-3}{2}\right\rfloor-1 .            \tag{1}
$$
Indeed every nondiameter length occurs at least $n+1$ times. In particular existence of a third length suffices through $n=6$.

Suppose there is no cut. The third-largest distinct length $d$ exists by $|F|\ge2$. Apply the [no-cut bound, analytic proof](https://github.com/blakestone-x/math/blob/ad817bc55a1d67725f98838fe5f8a73e52387911/Erdos-132-convex-lattice/no-unit-cut-third-rank-1937/theorem.md) with $a=3,h=2$. The active unit count $e$ is at most one. If $i$ is the number of sites in $F$ without unit contacts, and $j$ the sum, over sites of $F$ with positive unit degree, of that degree minus one, that proof gives
$$
                 3+i<e+j,\qquad j\le3 .
$$
Thus $i=0,e=1,j=3$, and (1) of that proof gives $\mu(d)\le 0+6+0+3=9$. This proves the theorem for $n\ge9$. For $7\le n\le8$, (1) above would leave only a single length within $F$, impossible for at least four planar sites. Smaller orders follow as noted.

## 2. A cut forces one connected staircase

Suppose a cut exists. Let $C$ denote the set of cut endpoints. The [component ledger, §§1–3](https://github.com/blakestone-x/math/blob/c8303516951ceb2230b7bd448097150b82eee3ff/Erdos-132-convex-lattice/unit-cut-diameter-component-ledger-1960/theorem.md) applies to this two-leaf star. For clarity, its notation has $a=3,s=q=b=1,u=0$, so $g+i+k\le1$. Thus the cuts form one connected component, no site is unsupported, and all four outer contacts occur. The same identity forces exactly one site $J$ outside $A\cup C$ with two unit contacts, both active. All other sites outside $A\cup C$ are **singles**, each with exactly one unit contact, to a member of $A$. Denote their number by $S$.

Every cut crosses both diameters in relative interiors and separates $P$ from $Q,R$. It also crosses every disjoint unit edge, so $QR<1$ and the two supports of $J$ must be $Q,R$. The third-largest length $d$ therefore exists. In strict polygon order the vertices of $H=A\cup C$ are
$$
                  P,X_1,\ldots,X_s,Q,R,Y_1,\ldots,Y_t ,
$$
where from now on $s,t\ge1$ are the two list sizes. Writing $c=s+t$ gives $n=c+4+S$. By the component ledger the cuts $X_aY_b$ are the cells of a path from $(1,1)$ to $(s,t)$, increasing one index by one at each step: crossing gives coordinatewise order, no index can be skipped, and a simultaneous step disconnects. The **only** active-to-cut unit contacts are
$$
                   RX_1=PX_s=PY_1=QY_t=1 .                  \tag{2}
$$

Set $x=QR\le d$ and choose coordinates
$$
 Q=(-x/2,0),\qquad R=(x/2,0),\qquad
 P=(0,h),\qquad h=\sqrt{D^2-x^2/4}.
$$
With $r=\sqrt{1-x^2/4}$, the junction is $J=(0,r)$: the lower alternative is farther than one from $P$. Every other site of $F$ has vertical coordinate strictly below $r$, by the two unit disks at $Q,R$. Consequently
$$
                 JB<PB\quad (B\in F\setminus\{J\}).          \tag{3}
$$
Project $X_1,Y_t$ horizontally. By (2) and $QX_1,RY_t\le d$, their respective coordinates are at most $-(1-d^2)/(2x)$ and at least $(1-d^2)/(2x)$. Since $X_1Y_t\le1$,
$$
               1-d^2\le x\le d,\qquad
               d\ge (\sqrt5-1)/2>3/5.                       \tag{4}
$$

## 3. Supporting arcs and contacts to the cut endpoints

All site rays from a diameter endpoint lie in an open semicircle about the direction of a mate, by the enclosing diameter disk. In an arc of directions in that semicircle, a point on the unit circle at an intermediate ray is strictly nearer to any fixed site other than the center than the farther of the two endpoints, by angular comparison.

The following table gives, for each active center $L$, two sites $U,V$ on its unit circle and two tests $M,N$. The rays to $M,U,V,N$ occur in that order or the reverse, with equality of consecutive rays permitted at a repeated site.
$$
\begin{array}{c|cccc}
 L & M& U & V & N\\ \hline
 P & X_1 & X_s & Y_1 & Y_t\\
 Q & R   & Y_t & J & X_s\\
 R & Q   & X_1 & J & Y_1
\end{array}                                                   \tag{5}
$$
At $P$ this is polygon order. At $Q$, $J$ is strictly inside the triangle $PQR$ and $RY_t<1=RJ$ while $QY_t=QJ=1$, placing $QJ$ strictly between $QY_t$ and $QP$. Reflect the labeling for $R$. In all three rows $MV=NU=1$ by (2), the outer cells and the junction contacts. Thus the disks at $M,N$ confine any single at $L$ to the open short arc from $U$ to $V$: moving past either endpoint violates one disk. Distance on that arc to $M$ strictly increases and to $N$ strictly decreases from $U$ to $V$.

No single can be at distance $d$ from another single or from $J$. The endpoints $U,V$ are selected sites in $F$, and neither can have a cut to the tested site, so both endpoint distances are at most $d$. Apply the strict intermediate comparison.

Here is a useful localization within $C$. A single $B$ at $L$ can meet a cut vertex at $d$ only if that vertex is a cut partner of an endpoint in (5), by the same comparison. At an endpoint $U$ in $C$, list its cut partners starting nearest to the direction from $U$ to $L$. Explicitly:

* From $Y_1$ for $L=P$ start with $X_1$; from $X_s$ for $L=P$ start with $Y_t$.
* From $Y_t$ for $L=Q$ start with $X_s$; from $X_1$ for $L=R$ start with $Y_1$.

The partners are on one side in strictly increasing angular deviation from $UL$, by polygon order and the cut intervals. Each deviation is at most $\pi/3$, since all these points are unit from $U$ and within one of $L$. But $0<UB<1$ gives
$$
                 \angle LUB=\arccos(UB/2)\in(\pi/3,\pi/2).
$$
The ray $UB$ must be on that same side: otherwise the first partner would be farther from $B$ than $L$ is, since the sum of the deviations is below $\pi$. Thus distances from $B$ to the partners strictly decrease from the first onward. Only the first can be at $d$, since even that distance is at most $d$. The argument applies to either endpoint of (5).

It follows that the only possible single-to-$C$ contacts at $d$ are to the members of $C$ in the $M,N$ columns of (5). Also $J$ can meet $C$ at $d$ only at $X_s,Y_1$ by (3). By the strict monotonicities:

* the $P$-singles cost at most two contacts to $C$, one per target $X_1,Y_t$;
* the $Q$-singles and $J$ cost at most one to $X_s$, and the $R$-singles and $J$ cost at most one to $Y_1$.

In particular there are at most four $d$-pairs from $C$ to $F\setminus C$.

## 4. The count for $s,t\ge2$

At each polygon vertex, the entries longer than $d$ occupy one block in the cyclic order of the other vertices. Every $d$-neighbor in $H$ must immediately flank that block, **at both ends of the tested pair**. Indeed use the acute scan of [the pinned order theorem](../exposed-targets-pinned-distance-degree-1899/theorem.md), starting from a diameter ray at an active pin or from a cut ray at a cut pin. All deviations are acute by the corresponding enclosing disks. Every vertex of $H$ has an enclosing unit-disk witness from $C$ by (2) or a cut partner. Thus an intervening subunit target would force strict decrease.

At $P,Q,R$ the blocks are respectively
$$
          (X_s,Q,R,Y_1),\qquad (Y_t,P),\qquad (P,X_1).
$$
At each cut vertex the block is the opposite cut interval extended by the outer marks (2) where applicable. The resulting candidates are as follows.

1. Each cross-list vacancy at $d$ borders the occupied cells in both its row and its column. Those two neighboring cut cells differ by $(1,1)$, and the connected path passes through the other corner. Thus each candidate uses a different turn of the $c-2$ steps, giving at most $c-3$. No same-list pair passes both flank tests: e.g. at $X_s$ the position after $P$ is $X_1$, but at $X_1$ neither flank can be $X_s$. The other list is symmetric.
2. At the start, at most one of $RX_2,PY_2$ can occur: the reverse tests require $X_2Y_1$ or $X_1Y_2$ to be unit, respectively. Similarly at the end at most one of $PX_{s-1},QY_{t-1}$ occurs. This brings the count to at most $c-1$.
3. The remaining polygon candidates are $QX_1,RY_t$. In particular $QR$ fails the mutual test.

The only possible active contacts of a single at $d$ are from $Q$-singles to $R$, or from $R$-singles to $Q$. Indeed each such contact requires a unit distance from the tested active to one of the two arc endpoints in (5), and (2) lists all the possibilities since $s,t\ge2$. Thus $RY_t$ and the $Q$-singles together cost at most one at $R$ by monotonicity along the $Q$ arc. Similarly $QX_1$ and the $R$-singles together cost at most one at $Q$.

In addition to the $c-1$ positions from items 1 and 2, we have at most four charges from the $Q,R$ arcs (the two just counted and the two toward $C$ in §3), two from the $P$ arc if it has a single, and one for $PJ$. This gives $\mu(d)\le c+4+S=n$ unless $S=1$ and the lone single is on the $P$ arc. In that case exceeding $n$ would in particular require
$$
                        PJ=JX_s=JY_1=d.
$$
But then the unit rays from $P$ to $X_s,Y_1$ make equal angles $\alpha$ to $PJ$ on opposite sides, with $\cos\alpha=1/(2d)$ by the cosine law. Consequently $1\ge X_sY_1=2\sin\alpha$, giving $d\le1/\sqrt3$ contrary to (4). This settles both nonsingleton lists.

## 5. A singleton list

By reversal suppose $t=1$ and write $Y=Y_1$. All $X_a$ are at one from $Y$, which is also one from $P,Q$. There is no $d$-pair within $C$: every cross-list pair is a cut, and for a same-list pair the mutual flank test fails. Indeed at $X_a$ the block is $Y$ extended by $R$ if $a=1$ and $P$ if $a=s$; the only possible same-list flank for $s>1$ is $X_1$ at $X_s$, failing in reverse. This is the same acute scan as in §4, allowing a block to reach an end of the linear list at a pin.

At each active center there are at most two targets in $F$ at distance $d$, by the two-target observation in §1 of the no-cut proof (which applies also to unit cuts). To see it directly, all these targets have a unit neighbor different from the pin, enclosing all $F$ in its unit disk. A middle target at equal radius would force an extreme target farther from this neighbor than one. Thus the total at $d$ is at most
$$
                 6+1+4=11,
$$
for active-to-$F$, active-to-active and internal-$F$ pairs respectively, using §3. It suffices to handle $n\le10$. The following elementary argument avoids finite classification results.

Suppose only the diameter is rare. By (1) there are at most two subunit lengths. If there are two, denote them by $u<d$, and put
$$
      \alpha=2\arcsin(u/2),\qquad \beta=2\arcsin(d/2).
$$
We use degrees for the rest of this proof. These are the chord angles on a unit circle. If there is only one subunit length retain just $\beta$. Always $30^\circ<\beta<60^\circ$ by (4), since $2\sin15^\circ=\sqrt{2-\sqrt3}<3/5$.

The rays at $Y$ to $P,X_1,\ldots,X_s,Q$ are in that order in an open semicircle. Thus the $s$ subunit chords $QX_a$ are strictly decreasing and $s\le2$.

**If $s=2$**, both lengths occur, with $QX_1=d$ and $QX_2=u$. The chord $X_1X_2$ has angle $\beta-\alpha<\beta$, so is $u$, giving $\beta=2\alpha$. Since $PX_2=1$, $PX_1$ has angle $60^\circ-\alpha>\alpha$, hence equals $d$. This forces
$$
                   \alpha=20^\circ,\qquad \beta=40^\circ.     \tag{7}
$$

**If $s=1$**, then $S=n-6\ge1$ by (1). A single at $Q$ or $R$ lies strictly on a unit arc whose endpoint separation is below one, since $J$ has no cut. Its distances to the endpoints are strictly below their separation, so two subunit lengths are required, both distances equal $u$ and the endpoint chord is $d$. Hence such an arc has at most one single and $\beta=2\alpha$ whenever it has one. The $P$ arc has endpoints $X_1,Y$ at separation one. It admits at most two singles, since distances along it from $X_1$ increase strictly and are subunit. With only one subunit length a single there would give $2\beta=60^\circ$, impossible. With two subunit lengths (1) implies $n\ge9$, so $S\ge3$ and there must be at least one single on the $P$ arc and at least one other single on a $Q$ or $R$ arc. Therefore $\beta=2\alpha$, and $60^\circ$ is one of $2\alpha,\alpha+\beta,2\beta$. The first and last contradict the strict bounds on $\beta$, again leaving (7).

To exclude (7), $3u-u^3=1$ by the triple-angle identity, and $d^2=4u^2-u^4$. The strictly increasing cubic $3u-u^3$ on $(0,1)$ gives
$$
                 .34<u<.35,\qquad 2/3<d<.70.                \tag{8}
$$
For $s=2$ the angles of $P,X_1,X_2,Q$ from $Y$ are $0,40,60,80$ degrees. Thus $D^2=2-u$. Put $w=RY$, which is either $u$ or $d$. Since $RX_1=1$, the angle from $YP$ to $YR$ is $40^\circ+\arccos(w/2)$ by polygon order. For $w=u$ this is $120^\circ$, giving $PR^2=1+u^2+u<2-u$ by (8); for $w=d$ it is $110^\circ$, giving $PR^2=1+2d^2>2-u$. Neither equals $D^2$.

For $s=1$, reflection in the perpendicular bisector of $X_1Y$ fixes $P$ and sends $Q$ to $R$. Indeed $PQ=PR$, $YQ=X_1R=1$, and the reflected point and $R$ are on the same side of the polygon side $PX_1$, which determines the intersection uniquely. Put $X_1,Y=(\mp1/2,0)$. Since $QX_1<QY$, the horizontal coordinates of $Q,R$ are respectively $-x/2,x/2$. Subtracting squared distances gives $QX_1^2=1-x$. If $x=u$ this exceeds $d^2$; if $x=d$ it lies strictly between $u^2$ and $d^2$ by (8). Both are impossible. This proves the theorem.

Reproduce the finite diagnostics with **python3 -B verify.py** and compare with **replay.txt**. They check the cyclic inventories and rational inequalities, not the geometric implications themselves. No external refereeing, priority or formal verification is claimed.
