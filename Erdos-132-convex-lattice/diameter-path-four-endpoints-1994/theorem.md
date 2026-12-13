# A path of three diameter edges, including every unit-cut pattern

**Theorem.** For $n\ge5$ distinct planar sites whose entire diameter graph is a four-vertex path and isolated vertices, at least two different lengths occur at most $n$ times each. For $n\ge19$, if the second-largest length occurs more than $n$ times, the third-largest occurs at most $n$ times.

The new argument is for arbitrary unit cuts, and is analytic for $n\ge19$. For $5\le n\le18$ use the [four-endpoint finite bridge](https://github.com/blakestone-x/math/blob/ad817bc55a1d67725f98838fe5f8a73e52387911/Erdos-132-convex-lattice/no-unit-cut-third-rank-1937/finite.md) with its stated classification inputs, including the preprint classification. That claim does **not** require absence of unit cuts. We neither reverify the classifications here nor claim third-rank rarity in the small orders.

## 1. The possible cuts

Take $n\ge19$, scale the second-largest length to one and denote the diameter by $D>1$. Write pair names for lengths, $\mu$ for multiplicity, $A$ for the four diameter endpoints and $F$ for all other sites. The diameter is rare, so assume $\mu(1)>n$. A **cut** is a unit pair in $F$. Without cuts the [analytic four-endpoint estimate](https://github.com/blakestone-x/math/blob/ad817bc55a1d67725f98838fe5f8a73e52387911/Erdos-132-convex-lattice/no-unit-cut-third-rank-1937/theorem.md) gives the result. Henceforth there is a cut.

By the [component ledger](https://github.com/blakestone-x/math/blob/c8303516951ceb2230b7bd448097150b82eee3ff/Erdos-132-convex-lattice/unit-cut-diameter-component-ledger-1960/theorem.md), §§1–3, the cut endpoints $C$ and the active vertices $A$ form a strict polygon $H=A\cup C$, in cyclic order
$$
            P,X_1,\ldots,X_s,R,Q,Y_1,\ldots,Y_t,T,
            \qquad PQ=QT=TR=D .
$$
Indeed the disjoint diameters $PQ,RT$ cross and each cut crosses all three diameters; its two open active gaps are necessarily $PR$ and $QT$. Here $c=|C|=s+t$, with $s,t\ge1$. The cut cells $(a,b)$ for $X_aY_b=1$ increase coordinatewise from $(1,1)$ to $(s,t)$, advancing by one in either or both indices. There are $g$ connected components of the cut graph; the $g-1$ simultaneous advances separate them. For a connected staircase let $r$ count runs of identical steps (zero at a single cell). The only available active unit pair and the only available active-to-cut unit pairs are
$$
            PR;\qquad QX_1,\ TX_s,\ PY_1,\ RY_t .             \tag{1}
$$
Let $k_A,k_C$ count the missing active and outer slots in (1), respectively, and $k=k_A+k_C$. All sides of $H$ are subunit. In particular the third-largest distinct length $d$ exists.

Outside $H$ count $S$ singles, $j$ junction sites and $i$ unsupported sites: these have respectively one, two, or zero unit partners, necessarily active. The path case of the component ledger gives
$$
 \begin{gathered}
 n=4+c+S+j+i,\qquad
 \mu(1)-n=j+1-g-i-k,\qquad
          1\le g+i+k\le j\le2.                              \tag{2}
 \end{gathered}
$$
Thus at most one of $g-1,i,k_A,k_C$ is nonzero and if so it equals one and $j=2$. In particular support of all sites is **not** assumed.

## 2. Two junctions drawn toward common diameter mates

Use coordinates
$$
 \begin{split}
 Q&=(0,0),\quad T=(D,0),\\
 P&=D(\cos\alpha,\sin\alpha),\qquad
 R=D(1-\cos\beta,\sin\beta).
 \end{split}
$$
Here $0<\alpha,\beta<\pi/3$ since $x=PT=2D\sin(\alpha/2)$ and $y=RQ=2D\sin(\beta/2)$ are at most $d$. Put $p=D^2-1$. Expanding $PR^2$ gives
$$
           p\le D^2-PR^2=2xy\cos((\alpha+\beta)/2).
$$

A cut separates $\{P,T\}$ and $\{Q,R\}$, and crosses every disjoint unit pair. Hence both supports of a junction must be in the same block. For the two supports $P,T$ the only possible intersection is
$$
  J=\eta u,\quad u=(\cos(\alpha/2),\sin(\alpha/2)),\qquad
  \eta=D\cos(\alpha/2)-\sqrt{1-x^2/4}
       =\frac{p}{D\cos(\alpha/2)+\sqrt{1-x^2/4}} .
$$
The plus sign gives distance greater than one from $Q$. Define $K$ for the supports $R,Q$ by reflection and relabeling $(P,T)\leftrightarrow(R,Q)$, reversing both lists. These geometric points may be unselected; $j$ counts exactly those selected.

Write $a=\cos(\alpha/2)$ and $b=\sqrt{1-x^2/4}$. Then
$$
         1-b/a<1-(b/a)^2=\frac{x^2p}{4D^2-x^2}<D-1.
$$
Thus $Da+b>2a$ and $0<QJ=\eta<xy<y$. Also $RJ<y$: indeed
$$
          4Da\,u\cdot R=2y^2+2D^2-PR^2-TR^2
                    \ge 2y^2+p>2Da\eta
$$
by $p=2Da\eta-\eta^2$. In particular $QJ,RJ<d$ and, by symmetry, $PK,TK<d$. More importantly, **for every $B\in F$**,
$$
                        BJ<BQ,\qquad BK<BT.                  \tag{3}
$$
For $4Da\,u\cdot B=2BQ^2+2D^2-BP^2-BT^2\ge2p>2Da\eta$. This is precisely the first strict comparison after expanding squares; the other is symmetric. Thus the only possible junction-to-$C$ pairs at $d$ are $JX_1,KX_s$, requiring the corresponding $QX_1,TX_s$ marks.

The ray $QK$ lies strictly between $QT,QP$. Indeed $K$ has positive height and is acute to $QT$ from $Q$ since $TK<1$, and
$$
     \angle TQR=\arccos(y/(2D))>
     \angle KQR=\arccos(y/2)>\angle PQR .
$$
The last comparison follows from $PR\le1$ and $p>(D-1)y^2$ by the cosine law; $QK$ cannot lie past $QR$ since each of the first two angles exceeds $\pi/3$. The reversed statement puts $TJ$ strictly between $TQ,TR$. Also $J$ lies strictly inside triangle $PQT$ since $0<\eta<Da$ on the bisector. Apply symmetry to $K$.

We have
$$
                             JK<d.                           \tag{4}
$$
Indeed if $J$ is selected and $QX_1=1$, then $\angle JQK<\alpha/2<\angle JQX_1$ by the bisector and polygon order. Since $QK=QX_1=1$, this gives $JK<JX_1\le d$; there is no cut through a junction. The reflected test applies if $K$ is selected and $TX_s=1$. At least one test applies by (2), even when only one junction is selected.

## 3. Active arcs

For each center $L$ the table gives its two polygon neighbors $N,N'$ and two arc bounds $U,V$:
$$
\begin{array}{c|cccc}
 L& N & U & V & N'\\ \hline
 P& X_1 & J & Y_1 & T\\
 T& Y_t & J & X_s & P\\
 R& X_s & K & Y_t & Q\\
 Q& Y_1 & K & X_1 & R
\end{array}                                                    \tag{5}
$$
We have $LU=N'U=NV=1$; $LV=1$ except for the one missing row if $k_C=1$. All site rays from a diameter endpoint lie in an open semicircle about any mate ray by the diameter disk. The junction ray has the same property by its positions just proved. Thus for any fixed site other than $L$, distance on the unit circle of $L$ at an intermediate ray is strictly less than the larger endpoint distance.

In an intact row the rays from $L$ to $N,U,V,N'$ are in that order or its reverse. At $P$, $PJ$ lies between $PQ,PT$, and $PY_1=1$, $TY_1<1=TJ$ place $PY_1$ strictly closer in angle to $PT$ than $PJ$. At $T$, $TJ$ lies between $TQ,TR$ while $TX_s$ is beyond $TR$ toward $TP$. The other rows follow by reversal. A single $B$ at $L$ then lies strictly on the arc $U$ to $V$: the unit disks at $N',N$ exclude the two extensions, by strict angular comparison. Distance to $N$ increases strictly along this arc, and distance to $N'$ decreases strictly.

These monotonicities on the singles still hold if $LV<1$: the ray to $U$ lies between $N,N'$ as before. A single ray must be on the $N'$ side of $U$ since $N'B<1$. It must be on the $N$ side of $V$, since for $z=LN<1,e=LV<1$,
$$
     \cos\angle NLB> z/2,\qquad
     \cos\angle NLV=(z^2+e^2-1)/(2ze)<z/2
$$
by $NB<1=NV$. Here $V$ is between $N,N'$ by polygon order. If this angular interval contains no singles, no assertion on the order of $U,V$ is needed in a missing row.

The following costs apply outside $H$.

* A selected junction cannot meet the unsupported site at $d$, by (3). If $i=1$, all four arcs are intact with both bounds selected. Each single is strictly nearer than $d$ to the unsupported site by endpoint comparison.
* Two singles on the same arc cost nothing at $d$. In fact every single at $P$ or $T$ is strictly within $d$ of $J$ by (3), and similarly at $R,Q$ for $K$. The separation of two singles on one arc is less than the larger of their distances to $U$.
* Two singles on different arcs also cost nothing. If $j=2$ at least one row is intact with both ends selected. At either end the other single is within $d$ since there is no cut through it. Use strict intermediate comparison. If $j=1$, all rows are intact; the same comparison works using the row with selected junction, or, if both use the unselected junction, using the preceding strict bound to that geometric point.
* A single on an intact row has distance strictly below $d$ to every selected junction by the endpoint comparison and (4). On a missing row the single is within $d$ strictly of $U$ as before. At most one such single can meet the opposite junction at $d$: the closed $d$-disk at that junction cuts a short arc on the unit circle about $L$, with $U$ strictly inside the disk by (4). The single rays are all on one side of $U$ within less than a half-turn. If the missing center is $P$ or $R$, both strict comparisons (3) apply, since a single there has neither a $Q$ nor a $T$ unit contact. Thus the total charge among singles and junctions is at most
$
             m=\mathbf 1_{\{QX_1<1\ \text{or}\ TX_s<1\}} .
$

## 4. Flank tests

We use the acute scan in the [pinned order lemma](../exposed-targets-pinned-distance-degree-1899/theorem.md). Starting from a ray of length $M$, after an intervening target of length below $M$ visible at that scale, later rays on the same side at acute deviation are strictly shorter than that target. Here every $H$ vertex has a unit witness enclosing the whole set in a unit disk: use a cut partner in $C$ for any cut vertex, and use (1) for every active vertex or a selected junction if the row is missing.

From a pin in $H$ the entries strictly longer than $d$ form a single block in the cyclic list of the other polygon vertices. At $P,R,Q,T$ these blocks are respectively
$$
            (R,Q,Y_1),\quad(Y_t,T,P),\quad(T,P,X_1),\quad(X_s,R,Q),
$$
omitting entries for missing marks. At a cut vertex take its opposite cut interval, extended at an end by the corresponding present active mark. All $d$-pairs in $H$ must immediately flank the block **at both ends**. Indeed start from a diameter at an active pin, or a cut at a cut pin. Deviations are acute by the respective enclosing disks. An intervening subunit vertex would have length at most $d$ and prohibit the target by the scan.

A single at $L$ can meet $C$ at $d$ only at $N$, and if $s\ge2$ it can meet $A$ at $d$ only at $N'$. We prove this carefully.

First, if $s\ge2$ then
$$
                           D^2<1+d^2.                        \tag{6}
$$
Suppose the contrary. Put $e=QX_1\le1$ and $v=QY_1\le d$. We have $TX_1\le d$ since $s\ge2$. Thus by $X_1Y_1=1$ and $PY_1\le1$,
$$
 \begin{split}
  \cos\angle X_1QT&\ge(1+e^2)/(2De)\ge1/D,\\
  \cos\angle PQY_1&\ge(d^2+v^2)/(2Dv)\ge d/D,\\
  \cos\angle X_1QY_1&=(e^2+v^2-1)/(2ev)\le d/2 .
 \end{split}
$$
For the second angle we need the sharper lower bound **$d/\sqrt{1+d^2}$** on its cosine when $D$ grows. Indeed the actual lower bound $(D^2-1+v^2)/(2Dv)$ increases with $D$ for $v<1$, so evaluate it at $D=\sqrt{1+d^2}$. The first lower bound likewise sharpens to $1/\sqrt{1+d^2}$ by evaluating $(D^2-d^2+e^2)/(2De)$ there, increasing in $D$ for $D>1$. Therefore the first two angles sum to at most $\pi/2$. In polygon order their sum is $\angle X_1QY_1+\alpha$. Thus $\alpha\le\arcsin(d/2)$, and the last cell viewed from $T$ gives the same bound on $\beta$ (now $QX_s\le d$). Projecting onto $QT$,
$$
 1\ge PR\ge D(\cos\alpha+\cos\beta-1)
     \ge\sqrt{1+d^2}\left(2\sqrt{1-d^2/4}-1\right)>1,
$$
where the last comparison reduces by squaring positive sides twice to $z(4-4z^2+z^3)>0$ for $z=d^2\in(0,1)$. This proves (6).

Next we check visibility in angular order for an exterior single $B$. For any polygon side $UV$ having $B$ on its outer **closed** side,
$$
                         BU,BV<UV.                           \tag{7}
$$
For $PT$, put the endpoints at $(\pm x/2,0)$ and $Q=(0,h)$ with $h^2=D^2-x^2/4$. If $B=(u_0,v_0)$ with $v_0\le0$, then $BQ\le1$ gives $u_0^2+v_0^2\le1-h^2<x^2/4$; both distances are strictly below $x$. Reflect for $RQ$.

For every other side use the exterior test (1) of [junction locality](../matching-junction-locality-1963/theorem.md): it suffices to have two inner witnesses $Z,Z'$ with $UZ,VZ'\ge1$ and $VZ,UZ',ZZ'\le1$, since $BZ,BZ'\le1$. That comparison also works with a common unit witness: in the preceding coordinates with $D=1$ one obtains $u_0^2+v_0^2\le x^2/4$ and strict distance bounds unless $B$ is an endpoint. For adjacent cut vertices use their respective cut partners on the other list, equal or distinct even at a component break. For $PX_1$ take their common partner $Y_1$ if $PY_1=1$; otherwise take $Q,Y_1$ since $QX_1=1$. For $QY_1$ use $X_1$ if $QX_1=1$; otherwise take $P,X_1$ since $PY_1=1$. Reversal covers the two remaining sides.

Consequently all unit and $d$ targets in $H$ are in angular order along the far chain, as in the angular scan of junction locality: for an exterior pin the far intersections trace the inner-facing sides in an angular sector narrower than $\pi$, with both ends of any tangent side excluded by (7). At a pin on a side use the inward semicircle excluding both ends, and at an interior pin use cyclic order. From the only unit ray $BL$, a $d$-ray to $C$ is acute because its target is within one of $L$; so is any $d$-ray to $A$ if $s\ge2$, by (6). A forward-ray target cannot be exposed. Thus the acute scan excludes any intervening polygon vertex on the relevant side: the target must be a polygon neighbor of $L$. This proves both claims.

## 5. The unsupported-site test

Suppose $i=1$, writing $W$ for this site. By (2) the staircase is connected and all five marks are present. Let $r$ be the number of runs of identical steps, zero for a single cell. A cut vertex with at least two cut partners is a hub; there are precisely $r$ hubs, one per run. A nonhub lies strictly on the short unit arc centered at its sole cut partner, between its two polygon neighbors. In fact both these neighbors have that same partner by the one-coordinate steps and the outer contacts. Since the $d$-disk at $W$ contains both neighbors and $d<1$, its intersection with the unit circle contains the open arc strictly. This gives at most $4+r$ contacts from $W$ to $H$.

If $s,t\ge3$ there are at most **two**. Indeed $X_2$ and a cut partner both lie in the two $d$-disks at $Q,T$, since neither is a unit partner of either active site. The intersection lies in the disk of squared radius $d^2-D^2/4$ about the midpoint, by adding squared distances. Their unit separation gives
$$
             D^2\le4d^2-1<3d^2,\qquad d>1/\sqrt2.             \tag{8}
$$
Thus any two contact rays from $W$ have smaller angular separation below $2\pi/3$. All contact rays lie on one arc of width below $2\pi/3$: unwrap around one of them, so the total range is below $4\pi/3$ and the two extremes force it below $2\pi/3$.

Suppose there are at least three contacts, and call the extreme ones $L,M$. Take an intermediate contact $B$. If $LM\le1$, the arc width is below $\pi/2$ by (8). Use the unit witness $Z$ of $B$ in $C$. Translating $W$ to the origin, $Z\cdot B\le\min(Z\cdot L,Z\cdot M)$ since $ZB=1\ge ZL,ZM$. Thus $-Z$ points between the two internal bisectors of the rays $L,B$ and $B,M$, inclusive, strictly inside the arc. Both $ZL,ZM$ exceed $d$ and hence equal one. This puts three distinct points on two circles of different radii, impossible.

If $LM=D$, we claim $B$ has a unit witness $Z$ within $d$ of **both** $L,M$.

* For $PQ$, an intermediate active vertex cannot be $T$ because $TQ=D$ and a strictly intermediate chord is shorter. For $R$ use $Y_t$ (since $t>1$). An intermediate cut vertex is a hub; of its partners at most one has a unit contact with $P$ or $Q$, namely $Y_1$ on the $Y$ list or $X_1$ on the $X$ list. Reverse for $RT$.
* For $QT$ no active vertex can be intermediate by the same chord comparison. A hub on the $X$ list can use any cut partner. A hub on the $Y$ list has a contiguous partner interval of length at least two, which cannot consist only of $X_1,X_s$ since $s\ge3$.

Now the $d$-disk at $Z$ contains $L,M$, so it contains the short arc of the $d$-circle at $W$ between them (the intersection on that circle is a short arc since $Z\ne W$). This contradicts $ZB=1$. The two-contact test follows.

## 6. Charging and conclusion

For the moment assume $s,t\ge2$. By the mutual polygon flank tests, the following charges suffice.

* Cross-list contacts arise at missing corners of staircase turns, or in the two vacant corners at a simultaneous advance. Indeed a missing cell must be immediately adjacent to an occupied interval in both its row and its column. The two bordering cells then differ by $(1,1)$ and either the other corner connects them or they are successive cells. Each turn contributes at most one pair. No same-list pair can pass the tests since the opposite interval and its possible active extensions are separated from the original list by the two active vertices at either end.
* At the start at most one of $PY_2,QX_2$ is possible, as the reverse test requires respectively $X_1Y_2$ or $X_2Y_1$ unit. Similarly at most one of $RY_{t-1},TX_{s-1}$ is possible at the end. Hence in a connected path these two bullets cost at most $r+1\le c-1$. For $g=2$ let the two components have $l_1,l_2$ cells. Within a component there are at most $\max(0,l_h-2)$ turns and one outside end charge, the latter possible only for $l_h\ge2$. Adding the two bridge corners gives at most $(l_1-1)+(l_2-1)+2=c-2$.
* Allow each of the $k$ missing marks in (1). The remaining polygon positions are contained in
$$
                         PX_s,\ RX_1,\ QY_t,\ TY_1.           \tag{9}
$$
Indeed these are precisely the other sides of the active blocks of §4 in the full pattern; a missing mark replaces the affected end by the missing pair itself. In particular the position $N'V$ of (5) requires $LV=1$ by the reverse test at $V$. Thus there are at most $4-k_C$ such positions.

In each row of (5) count one slot toward $N'$ for its singles together with $N'V$ if the row is intact, and one slot toward $N$ for its singles together with the possible junction-to-$C$ contact in that row. These are exactly $JX_1$ in the $P$ row and $KX_s$ in the $R$ row when eligible. Each slot costs at most one by the angular monotonicities of §3. For a missing row a possible junction contact in its $N$ slot still has the correct ordering because its junction precedes all singles. In total these costs are at most
$$
                         \min(8,\ 4+S+j-m).                  \tag{10}
$$
Indeed **every** row, even a missing one, costs at most one plus its number of singles before adding junctions. The possible junction charges number at most $j-m$ by (3): if $m=1$, both junctions are present but one of $JX_1,KX_s$ is excluded.

If $i=0$, adding the at most $m$ charges within singles and junctions gives
$$
             \mu(d)\le c-1+k+4+S+j\le n
$$
since $k\le1$. If $i=1$ and $s,t\ge3$, we have $k=m=0$ and the two-contact test gives
$$
             \mu(d)\le c-1+4+S+j+2=n .
$$
If $i=1$ and one list has size two, the staircase has at most three runs: just one step can increase the smaller index. Thus
$$
             \mu(d)\le (r+1)+8+(4+r)\le19\le n .
$$

Finally suppose $s=1$ or $t=1$. The cut graph is connected and all cross-list pairs are unit. No same-list pair passes the mutual flank test, as above. Every active pin has at most two $d$-targets in $F$ with unit partners, as in §1 of the no-cut estimate: a strictly intermediate target of three on the same circle about the pin has a unit witness different from the pin, forcing another to be even farther although every member of $F$ is within one of the witness. This costs at most eight. There are at most $2+k_A$ active-active pairs at $d$. From $C$ to singles and junctions the four slots toward $N$ still cost at most four: the angular gate (6) was not needed for cut targets. Within singles and junctions there are at most $m$ charges. For $i=0$ this gives at most $8+3+4+1=16$. For $i=1$ we have $k_A=m=0$ and at most one run; hence at most five contacts from $W$ to $H$ and none elsewhere. Thus $\mu(d)\le8+2+4+5=19\le n$. This finishes the proof.

Run **python3 -B verify.py** and compare with **replay.txt**. The diagnostics test cyclic inventories, exact polynomial signs and finite charge ledgers, not the geometric implications or the cited small-order classifications. No external peer review, formal verification or priority claim is made.
