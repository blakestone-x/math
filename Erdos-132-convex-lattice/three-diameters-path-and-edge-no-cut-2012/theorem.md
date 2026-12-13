# Three diameters forming a path and an edge: every unit pair touches a diameter

**Theorem.** Let $n\ge5$ distinct planar sites have diameter graph consisting of two edges with a common vertex, a third disjoint edge, and isolated vertices. Suppose every second-largest pair touches at least one diameter endpoint. Then at least two distinct lengths occur on at most $n$ unordered pairs each.

In fact for $n\ge19$, scale the second-largest length to one, denote the diameter by $D>1$, and write $\mu$ for multiplicity. If $\mu(1)>n$, the third-largest distinct length $d$ satisfies **$\mu(d)\le19$**. The hypothesis concerns only unit pairs, not pairs at $d$. No bound on unsupported sites is assumed.

The analytic argument below proves this stronger rank-specific assertion. It adapts the [no-cut estimate](https://github.com/blakestone-x/math/blob/ad817bc55a1d67725f98838fe5f8a73e52387911/Erdos-132-convex-lattice/no-unit-cut-third-rank-1937/theorem.md) by exploiting the support geometry of this particular diameter graph. For $5\le n\le18$ we use the classification inputs and arithmetic of the [finite bridge](https://github.com/blakestone-x/math/blob/ad817bc55a1d67725f98838fe5f8a73e52387911/Erdos-132-convex-lattice/no-unit-cut-third-rank-1937/finite.md), including its preprint assumptions. To specify the transfer: the count through order 16 uses only that at least two pairs are diameters. At orders 17 and 18 the only additional graph input is that two vertices cover all diameter edges; here delete the common endpoint and one endpoint of the disjoint edge. Thus the same residual seven-distance classification and extension argument apply, without requiring exactly four diameter endpoints. We do not reverify those classifications or assert third-rank rarity at the small orders.

## 1. Active polygon and support circles

Assume $n\ge19$ and $\mu(1)>n$. Write $A$ for the five **active** diameter endpoints and $F$ for the other sites. All pairs in $F$ are subunit by hypothesis, so $d$ exists and $\operatorname{diam}(F)\le d$. The diameter is rare. In strict polygon order the active vertices are
$$
             P,S,Q,R,T,\qquad PQ=PR=ST=D
$$
with pair names denoting lengths. Indeed the diameter disks strictly expose the endpoints, and disjoint diameters cross by strict diagonal-sum comparison.

From each active pin all site rays lie in the open semicircle about any mate ray, by its mate's enclosing diameter disk. Along either active chain away from a diameter the active distances strictly decrease after the last diameter. This follows from the [acute scan](../exposed-targets-pinned-distance-degree-1899/theorem.md) at scale $D$, using visibility by the diameter disks. Thus the only possible unit legs inside $A$ are
$$
                   PS,\ TQ;\qquad PT,\ SR.                    \tag{1}
$$
For example $SQ<SR,\ RT<QT,\ QR<\min(RS,QT)$ by scanning at $S,T,R,Q$ respectively. Let $e$ be the number of unit entries in (1), and call each of the two displayed groups a jump. A jump is full if both legs are unit, empty if neither is. We call its legs retained when unit. In particular $e\le4$. By the midpoint identity on $PSQT$, $D^2\le2$ since each quadrilateral side is at most one.

Let $K$ be the intersection of the five closed unit disks about $A$. Put
$$
 w=QR,\quad p=D^2-1,\quad h=\sqrt{D^2-w^2/4},\quad a=\sqrt{1-w^2/4},
 \quad \ell=h-a=p/(h+a),\quad L=P+\ell\nu ,
$$
where $\nu$ bisects $PQ,PR$ internally at $P$ and has length one. Then $QL=RL=1$, $L$ lies strictly inside triangle $PQR$, and for any $B$ with $BQ,BR\le1$,
$$
  4h\,\nu\cdot(B-P)=2BP^2+2D^2-BQ^2-BR^2\ge2p>2h\ell ,
               \qquad BL<BP.                                \tag{2}
$$
Thus $SL,TL<1$ and $PL<1$.

Every active center has a positive closed support arc on $\partial K$. At $P$ either unit step toward a mate is strictly inside the other four disks. Indeed for a center $M$, mate $N$ and radial step $B=M+(N-M)/D$,
$$
       BZ^2=(1-1/D)MZ^2+NZ^2/D-(D-1).
$$
For $M=P$ and $Z\notin\{M,N\}$ the right side is at most $(D-1)^2+1/D<1$ since $D\le\sqrt2$; similarly at $S,T$. **Do not use this argument at $Q,R$**: the step from $Q$ toward $P$ has squared distance $1+(1-1/D)QR^2$ from $R$. Instead $L$ is strictly within the other three disks, and the circles at $Q,R$ intersect transversely there. Each therefore supplies a positive arc.

For clarity, each circle meets the other disks in short closed arcs, so its positive feasible portion is connected. A strict arc witness can be moved inward to give an interior point of $K$. The arcs occur in the cyclic order of $A$: at a point $Y$ on the arc of $M$, the vector $M-Y$ strictly exposes $M$ among the centers, by expanding the disk inequalities. The outward normals $Y-M$ along the convex boundary rotate in order, and the exposing cones of the active polygon occur in this same cyclic order. No triple junction is possible: the tight normals at a common point lie in an open semicircle by the interior, and an intermediate normal would leave its circle no feasible arc there (the other two constraints exclude its two local directions), hence none anywhere by connectedness. Use the labels
$$
        U=J(P,S),\quad V=J(S,Q),\quad L=J(Q,R),\quad
             W=J(R,T),\quad J=J(T,P)
$$
for the junctions, where $J(M,N)$ denotes the common point of the successive support arcs $C_M,C_N$. Their use as geometric points does not imply they are sites.

Let $j$ count selected junctions, $b$ sites on open support arcs (singles), and $i$ sites strictly inside $K$ (unsupported sites). All are in $F$. Thus
$$
       n=5+j+b+i,\qquad \mu(1)=e+2j+b,\qquad
          e+j\ge 6+i,\quad j\le5.                            \tag{3}
$$
In particular $e=0$ is impossible.

Write $A_d,B_d,I_d,F_d$ respectively for the numbers of $d$-pairs inside $A$, from $A$ to boundary sites, from $A$ to unsupported sites, and inside $F$. They partition the count. By §§1–2 of the no-cut estimate,
$$
           B_d\le10,\qquad F_d\le10-j+i,\qquad
             F_d\le5\quad\text{if }j=5.                       \tag{4}
$$
Indeed a middle boundary target among three at one radius below one from an active pin would force another target farther than one from its unit support. For $F_d$ every contributing boundary site is extreme at each of its supports by the same angular argument. There are at most $10-j$ such sites, and their union with the interior sites has at most its size in diameter pairs. With all junctions selected, a maximum over $K$ can occur only at a junction, so in that case every $d$-pair in $F$ is between selected junctions.

## 2. Angular order, products and the active pairs

The geometry of the five rows is summarized by the following table. On each row the rays from the named center go in polygon order from its successor to its predecessor; the two bold entries are the endpoints of its support arc.
$$
 \begin{array}{c|cccccc}
    P&S&\mathbf J&Q&R&\mathbf U&T\\
    S&Q&R&\mathbf U&T&\mathbf V&P\\
    T&P&\mathbf W&S&\mathbf J&Q&R\\
    Q&R&T&\mathbf V&\mathbf L&P&S\\
    R&T&P&\mathbf L&\mathbf W&S&Q .
 \end{array}                                                 \tag{5}
$$
Here are details establishing the strict order, including at the two shared-mate leaves. The unit ray to a nonmate active center $N$ is excluded from $C_M$: it reaches or passes $N$, which is outside its own mate's disk, while $M$ is in that disk. For the latter assertion, at least one mate of $N$ is within one of $M$ **except** when $M,N$ are $Q,R$. For that exceptional pair the unit step from $Q$ toward $R$ is outside the disk at $P$, since along the extension past $R$ the distance to $P$ increases from $D$ (and similarly with labels reversed). For nonexceptional rays use the chosen mate's disk and convexity. At $P,S,T$ the radial witnesses therefore locate the arcs between the indicated nonmate rays. At $Q$, $QL$ is strictly between $QR,QP$ and lies beyond $QT$ toward $QP$: the unit step on $QT$ is outside the disk at $S$, while $SL<1$, and $QS$ lies beyond $QP$ away from $QT$. Compare angles to $QS$ in the open semicircle. Reflect for $R$. Finally on each arc distance to the successor increases strictly and to the predecessor decreases strictly, giving the indicated endpoint labels.

On any one of the four legs $MN$ in (1), whether retained or not, points on $C_M,C_N$ lie on the same side of the line $MN$. This follows from (5), since their rays are toward the two mates on that side. More explicitly the side contains $Q,T$ for $PS$, $S,P$ for $TQ$, $R,S$ for $PT$, and $T,P$ for $SR$. If $z=MN$, the two unit rays make angles $0<\alpha,\beta\le\arccos(z/2)$ with that leg, by the disk constraints. Squared separation
$$
          2+z^2+2\cos(\alpha+\beta)-2z(\cos\alpha+\cos\beta)
$$
decreases strictly in either angle. For example with $\phi=\arccos(z/2)$,
$\sin(\alpha+\beta)/\sin\alpha\ge\cos\beta+\cot\phi\sin\beta\ge z$;
the latter minimum occurs at an endpoint of $[0,\phi]$, and the derivative gives strict decrease in the interior. Hence each **leg product**, the pairs of sites on those two closed arcs, contributes at most one $d$-pair: both angles must be the least selected on their respective arcs, since all inactive distances are at most $d$. By (5) the minimizing endpoints for the two products of the first jump are the same unordered pair $J,V$; for the second jump they are $U,W$. A selected pair of minimizing endpoints thus merges two product bounds into one, even if it does not itself tie.

Also (5) gives the following strict suppressions of active candidates, when the named junction is selected:
$$
 \begin{array}{c|cc}
   TQ=1 & RT<RV & QR<RJ\\
   SR=1 & SQ<QW & QR<QU .
 \end{array}                                                 \tag{6}
$$
For example compare the two unit points $T,V$ at $Q$ in their order from $QR$, and $Q,J$ at $T$ in their order from $TR$. All four right sides are then at most $d$, as there are exactly two supports at each junction.

Combining §1 and (6) gives this rule for $A_d$:

* Allow $4-e$ positions for the missing legs.
* Allow $SQ$ only for $SR=1$ with $W$ unselected, and $RT$ only for $TQ=1$ with $V$ unselected.
* Allow $QR$ only for $SR=TQ=1$ with both $U,J$ unselected.

## 3. Counting the pairs inside $F$

The key junction bounds for $B\in K$ are:
$$
 \begin{array}{c|ll}
 PS=1\ \text{or}\ TQ=1&
 BJ<\max(BS,BQ)& BV<\max(BP,BT)\\
 PT=1\ \text{or}\ SR=1&
 BU<\max(BR,BT)& BW<\max(BP,BS).
 \end{array}                                                 \tag{7}
$$
For $PS=1$, for example, $PJ$ is between $PS,PQ$ and $SV$ between $SP,ST$ by (5). Compare distances from $B$ on the two unit circles; extending a radial unit step to the mate cannot decrease distance from $B$ since the center is within one of $B$. For $TQ=1$ use $TJ$ between $TQ,TS$ and $QV$ between $QT,QP$. Only the direction to $P$, not feasibility of its radial step at $Q$, is needed. The other two cases follow by reversal, swapping $S,T$ and $Q,R$. All comparisons use the open semicircle at the pin, which contains the rays to $K$ by its mate disk.

With both jumps nonempty, an interior site has no $d$-contact in $F$: all junctions are strictly inside its $d$-disk by (2),(7), and a maximum over $K$ must occur at a junction. A selected $J$ can tie in $F$ only to a site supported by $S$ or $Q$, by (7); this is a product of the first jump since $J$ is supported at $P,T$. Likewise for $V$ and for the other jump. A selected $L$ can tie only to a site on $C_P$ by (2). When $j=5$ all pairs in $F$ are between junctions by (4), hence for both jumps nonempty **$F_d\le2$** by the two merged products. Even with one empty jump, $j=5$ gives **$F_d\le4$**: the two junctions of the nonempty jump can only contribute through its one merged product, leaving at most three pairs among the other three junctions.

For $e\ge3$, we prove the sharper
$$
                    F_d\le4\quad(j\ge4\text{ or }e=4),
                 \qquad F_d\le6\quad(e=3,\ j=3).            \tag{8}
$$
Both jumps are nonempty. First, $L$ when selected cannot tie even to a $P$-single. If $PS=PT=1$, the entire $P$-arc lies strictly between those unit points by (5), and $LS,LT\le d$ by (2) since $L$ is selected. Otherwise reverse if necessary so $PS=TQ=SR=1$ and $x=PT<1$. Write $y=SQ<1$. The trapezoid with equal diagonals $PQ=ST=D$ and equal legs $PS=TQ=1$ gives $xy=p$; see the coordinates below in §4. Let $\gamma=\angle SPR=\arccos(D/2)$, $\beta=\angle SPQ$. Since $y=p/x\ge p$,
$$
           \cos\beta=\frac{2+p-y^2}{2D}
                 \le(2-p)D/2=\cos(\pi-3\gamma).
$$
Thus $\angle SPL=(\beta+\gamma)/2\ge\pi/2-\gamma>\pi/6$. Since $PS=PU=SU=1$, ray $PU$ is closer in angle to $PL$ than $PS$ is. Hence $LU<LS\le d$. Also $LJ<LS$ by (5) and $PJ=PS=1$. The intermediate arc then proves the assertion, whether or not $U,J$ are selected.

It remains to count pairs of singles not in the four leg products. If such a pair is at $d$, an endpoint of each of the two support arcs must be at distance **greater** than $d$ from the opposite single, by strict intermediate comparison on the unit circle. That endpoint must be unselected. Equations (2),(7) give the following exhaustive list of possible opposite supports, according to the endpoint responsible:
$$
 \begin{array}{c|ccccc}
 \text{endpoint}&J&V&U&W&L\\ \hline
 \text{opposite support}&S,Q&P,T&R,T&P,S&P
 \end{array} .
$$
In particular a common endpoint of the two arcs cannot serve on either side; its allowed opposite supports exclude its own two centers. The only non-leg possibilities are $P,Q$ or $P,R$ or $S,T$. If $j\ge4$, there are not two missing endpoints. If $e=4$, the $P$ arc lies between the two unit points $S,T$ and the $S$ arc between $R,P$; neither a $Q$- nor an $R$-single has unit contact with $S,T$, and a $T$-single has none with $R,P$. Thus all three non-leg possibilities are excluded.

Finally suppose $e=j=3$. For any one of the three non-leg possibilities the supporting arcs have disjoint endpoint sets. Of the two missing junctions one must be on each arc. At most one pair can occur for this choice of supports: on each arc the single must be the extreme toward its missing junction, since otherwise comparison with a farther single in that direction and the selected endpoint at the other end gives strict shortness. Moreover a $P,Q$ pair requires missing $J$ and one of $V,L$, while $P,R$ requires missing $U$ and one of $L,W$. These requirements cannot coexist with just two missing junctions. Hence at most two extra pairs are needed, completing (8).

## 4. Unsupported sites

Only $e\ge2$ need be considered when $i>0$, by (3). We show
$$
\begin{array}{c|c}
  (e,j)& I_d \text{ at most}\\ \hline
 (2,5)&3i\\
 (3,4),(3,5)&2i+1\\
 (4,3)&3i\\
 (4,4),(4,5)&2i .
\end{array}                                                   \tag{9}
$$

**Size bounds.** First suppose $e=2,3$. For $e=3$ reverse if needed so $PS=TQ=1$. Then in either case at most two of $PS,SR,RT,TP$ are unit. The midpoint identity on $PSRT$ gives $2D^2\le 2+2d^2$, so $p\le d^2$. Also $j\ge4$. When $L$ is selected so is at least one of $U,J$. Its distance to $L$ is at least $1-\ell$, so $d>1/\sqrt2$: otherwise
$1-\ell>1-1/(2\sqrt3)>1/\sqrt2$.
If $L$ is absent then $e=3,j=4$ and $J,V$ are selected. For the full jump we can take
$$
 P=(-x/2,0),\ T=(x/2,0),\ S=(-y/2,h_0),\ Q=(y/2,h_0),
 \quad h_0=\sqrt{1-(x-y)^2/4},\quad p=xy
$$
with $x=PT,\ y=SQ$. Indeed the two bottom endpoints have swapped distances to the top pair, giving the symmetry. Then
$$
       d\ge JV\ge \sqrt{1-x^2/4}+\sqrt{1-y^2/4}-h_0
                     \ge\sqrt3-1>1/\sqrt2 ,
$$
since the nearer unit-circle intersections at the two bases are the only ones in the opposite disks. Thus $D^2<3d^2$ for $e=2,3$.

For $e=4$, $j\ge3$. If $L$ is absent, at least one of the opposite junction pairs of the full jumps is selected, giving the same lower bound on $d$. If $L$ is selected, we use $LS$. Here the full-jump formulas give $SQ=RT=p$ since $PT=PS=1$, and reflection interchanges $S,T$ and $Q,R$ fixing $P,L$. For example, $P,S,T$ form an isosceles triangle and $Q,R$ are uniquely specified by their respective distance pairs $(p,1)$ and $(1,p)$ to $S,T$ on the side opposite $P$. Thus with $h_1=\sqrt{1-D^2/4}$ we have
$$
                  d^2\ge LS^2=D^2/4+(h_1-\ell)^2>1/2 .
$$
For the strict inequality it suffices that $\ell<h_1-\sqrt{1-p}/2=1/(\sqrt{3-p}+\sqrt{1-p})$. This follows from $\ell<p/\sqrt3$: putting $z=\sqrt{1-p}$, concavity gives
$$
  p(\sqrt{3-p}+\sqrt{1-p})
       =(1-z^2)(\sqrt{2+z^2}+z)
       \le\sqrt2+z-\frac{3z^2}{2\sqrt2}
       \le\sqrt2+\frac1{3\sqrt2}<\sqrt3 .
$$

**The contact test.** At an unsupported site $B$ the closed $d$-disk contains all sites. Whenever $PS=TQ=1$, the disk cannot be tight at both ends of $PQ$ or both ends of $ST$ if $d>1/\sqrt2$. Indeed in the displayed trapezoid each of the two triangles on either diagonal has circumradius $D/(2h_0)<1/\sqrt2$ by $2h_0^2-D^2=1-(x^2+y^2)/2>0$ since $y<1$. On the perpendicular bisector of the diagonal the center $B$ would be farther from its midpoint than either circumcenter. The vertex across the diagonal from $B$ would then be outside its disk, since the difference of squared distances to that vertex and a diagonal endpoint is affine along the bisector and vanishes at the circumcenter. Reverse for the other full jump. Thus $e=4$ excludes **every** pair of active contacts at distance $D$ from one another.

All active $d$-contacts around $B$ lie on one arc of width below $2\pi/3$. For $e=2,3$ this follows from $D^2<3d^2$, and for $e=4$ the pairwise separations are at most one, giving width below $\pi/2$. To see the common-arc assertion unwrap around one ray; the total range is less than $4\pi/3$, so the extreme rays force it below $2\pi/3$.

If the two extreme contacts are at distance at most one, the width is below $\pi/2$. Every intermediate contact then lacks a selected junction at both of its incident positions. Indeed, a selected junction $Z$ supporting that contact $M$ has $ZM=1$ and $Z$ is within one of both extremes $E,G$. Translate $B$ to the origin. From $Z\cdot M\le\min(Z\cdot E,Z\cdot G)$ the direction $-Z$ is between the internal bisectors of $E,M$ and $M,G$, strictly inside the arc. Hence $Z\cdot E,Z\cdot G<0$, so $ZE,ZG>d$ and both must be unit. This puts three points on two circles of unequal radii. With $j\ge4$ every active site has an incident selected junction; with $j=3$ at most one lacks one. This proves the $e=4$ rows and handles narrow arcs in the other cases.

If the extremes are at $D$, no interior chord among these rays can be a diameter. With extremes $P,Q$ or $P,R$, this excludes the other leaf and excludes $S,T$ occurring together. With extremes $S,T$, the only row still requiring this test is $e=2,j=5$; $Q,R$ cannot be intermediate since $L$ is selected, with $LS,LT\le d$. The $d$-disk at $L$ contains the short arc between $S,T$ on the $d$-circle at $B$ (the intersection on the circle is a short arc because $L\ne B$), contradicting $LQ=LR=1$ for either proposed contact. So each such triple has just one intermediate contact at most.

For $e=3$ the only possible extreme diameter is $PR$. At most one unsupported site can be tight at both $P,R$: if two were, their common $d$-lens would contain all of $A$ and have $P,R$ as its unique diametral pair, impossible since $ST=D$. Indeed in coordinates with centers $(0,\pm b_0)$ and intersections $(\pm D/2,0)$, every lens point $(u,v)$ has $u^2+v^2+2b_0|v|\le D^2/4$, with $b_0>0$. This proves the claim and (9).

## 5. Final counts

These are upper bounds; $I_d=0$ when $i=0$. Use (3) for the largest allowed $i$, (6) and the rule following it for $A_d$, (4),(8) and the all-junction argument for $F_d$, and (9) for $I_d$.
$$
\begin{array}{cc|r|rrr|r}
 e&j&i_{\max}& A_d&F_d&I_d& A_d+10+F_d+I_d\\ \hline
 1&5&0&4&5&0&19\\
 2&4&0&3&6&0&19\\
 2&5&1&2&4&3&19\\
 3&3&0&3&6&0&19\\
 3&4&1&2&4&3&19\\
 3&5&2&1&2&5&18\\
 4&2&0&3&4&0&17\\
 4&3&1&2&4&3&19\\
 4&4&2&1&4&4&19\\
 4&5&3&0&2&6&18
\end{array}
$$
For instance, of the three possible extra active positions $SQ,RT,QR$, the first two require distinct omitted junctions and the third requires two more disjoint omissions. Thus one omission allows at most one extra; two allow at most two. With $e=1$ at most one is eligible even before the junction test. These arguments do not assert that all individual maxima can be attained together.

The totals are at most $19\le n$, proving the assertion. Run **python3 -B verify.py** and compare with **replay.txt** for the finite charge, identity and inequality diagnostics. They do not prove the geometric implications or the imported classifications. No priority claim, formal verification or external review is made.
