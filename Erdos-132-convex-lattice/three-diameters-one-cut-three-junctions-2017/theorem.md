# Three diameters forming a path and an edge: deficient marks with three junctions

**Theorem.** Let $n\ge19$ distinct planar sites have diameter graph consisting of two edges with a common endpoint, a further disjoint edge, and isolated vertices. Scale the second-largest distinct distance to one. Use the [unit-cut component ledger](https://github.com/blakestone-x/math/blob/c8303516951ceb2230b7bd448097150b82eee3ff/Erdos-132-convex-lattice/unit-cut-diameter-component-ledger-1960/theorem.md) and assume
$$
             q=1,\qquad k\ge1,\qquad j=3.
$$
That is, cuts occupy a single pair of opposite gaps, at least one active or outer mark is absent, and three non-cut sites outside the diameter graph have two unit supports. If the unit length occurs more than $n$ times, the third-largest distinct distance occurs at most $n$ times.

Consequently two lengths, including the diameter, are rare in this case. All missing-mark types, cut component counts and unsupported sites permitted by these hypotheses are included. We do not include the deficient two-junction branch here.

## 1. The strip and the remaining defects

Write $D>1$ for the diameter, $\mu$ for unordered multiplicity, $A$ for the five active (diameter) endpoints and $F$ for the remaining sites. A cut is a unit pair inside $F$; $C$ denotes the cut endpoints. Assume $\mu(1)>n$. The component ledger gives a strictly convex polygon $H=A\cup C$ in cyclic order
$$
     P,X_1,\ldots,X_s,S,Q,R,Y_1,\ldots,Y_t,T,\qquad
     PQ=PR=ST=D,\qquad s,t\ge1,
$$
where pair names denote lengths. Indeed $ST$ crosses both other diameters, and the two possible occupied gap pairs are interchanged by reversal and swapping $S,T$ and $Q,R$. The cells $(u,v)$ where $X_uY_v=1$ form a monotone path from $(1,1)$ to $(s,t)$ advancing by one in either or both indices. Simultaneous advances separate the $g$ components of the cut graph on its $c=s+t$ vertices.

The only possible unit pairs in $H$ besides the cuts are the six marks
$$
 \underbrace{PS,\ TQ}_{\text{active legs}};\qquad
 \underbrace{RX_1,\ PY_1}_{\text{start arms}};\qquad
 \underbrace{TX_s,\ SY_t}_{\text{end arms}} .                  \tag{1}
$$
Count the absent legs by $k_A$, absent arms by $k_C$, and put $k=k_A+k_C$. A mark is absent if its length is below one. All sides of $H$ are subunit, so the third-largest length $d<1$ exists. The sites outside $H$ have one, two or zero unit partners, necessarily active; call them singles, junction sites and unsupported sites respectively. With their counts $b,j,i$, summing the $c-g$ cuts, the marks and the $b+2j$ supports gives
$$
     n=5+c+b+j+i,\quad
     \mu(1)-n=1+j-g-i-k,\quad g+i+k\le j\le3.                 \tag{2}
$$
Thus all deficient tuples $(k,g,i,j)$ are
$$
 (1,1,0,2);\quad
 (1,1,0,3),\ (1,2,0,3),\ (1,1,1,3),\ (2,1,0,3).
$$
We treat the last four.

## 2. The active unit arcs

We include the active-arc arguments so that no no-cut or full-mark result is required. All rays to sites from an active center lie in the open semicircle about any diameter mate ray, by that mate's enclosing diameter disk. The same holds for rays to the intersection $K$ of the five closed active unit disks. Thus on the unit circle of such a center the distance to a fixed site other than the center at any intermediate ray is strictly smaller than the larger endpoint distance.

By the [acute scan](../exposed-targets-pinned-distance-degree-1899/theorem.md) at scale $D$ in the active polygon, $SQ<SR\le d$: scan at $S$ from $T$ through $R$ to $Q$, using diameter-disk visibility. The sum of the squared sides of $PSQT$ is at least the sum of the squared diagonals by the midpoint identity. Hence
$$
                         D^2<1+d^2.                           \tag{3}
$$
Let $w=QR,\ p=D^2-1$ and let $\nu$ bisect $PQ,PR$ internally at $P$, of unit norm. Set
$$
  h=\sqrt{D^2-w^2/4},\quad a=\sqrt{1-w^2/4},\quad
  \ell=h-a=p/(h+a),\qquad L=P+\ell\nu.
$$
Then $QL=RL=1$, $0<\ell<d^2/\sqrt3$, and $L$ lies strictly inside triangle $PQR$. Whenever $BQ,BR\le1$ we have
$$
     4h\,\nu\cdot(B-P)=2BP^2+2D^2-BQ^2-BR^2\ge2p>2h\ell,
       \qquad BL<BP.                                         \tag{4}
$$
In particular $SL,TL<1$.

Each center $M$ contributes one positive closed arc $C_M$ to $\partial K$. At $P,S,T$ the unit step toward a mate $N$ is strictly inside the other four disks: for a different center $Z$ besides $M,N$ its squared distance to $Z$ is
$$
            (1-1/D)MZ^2+NZ^2/D-(D-1)
              \le (D-1)^2+1/D<1
$$
by $D<\sqrt2$ and $NZ\le1$. At $Q,R$ use instead their transverse intersection at $L$ inside the other three disks. Each circle's feasible part is connected since the restrictions are short closed arcs. A strict arc witness moved slightly inward gives interior to $K$. The arcs occur in active cyclic order: on the arc at $M$, the direction $M-Y$ at its point $Y$ strictly exposes $M$ among the centers, by the disk inequalities. The outward normals $Y-M$ of the arcs rotate in order on the convex boundary, and exposing cones occur in polygon order. Triple junctions cannot occur: tight normals lie in an open semicircle by the interior, so an intermediate one would lose both local directions of its circle to the other two constraints, contradicting connectedness and positivity.

Use the successive junction labels $U,V,L,W,J$ for the supports $PS,SQ,QR,RT,TP$ respectively. Here the geometric labels do not by themselves assert site selection. The angular orders, starting at the next active ray and ending at the previous one, are
$$
 \begin{array}{c|cccccc}
   P&S&\mathbf J&Q&R&\mathbf U&T\\
   S&Q&R&\mathbf U&T&\mathbf V&P\\
   T&P&\mathbf W&S&\mathbf J&Q&R\\
   Q&R&T&\mathbf V&\mathbf L&P&S\\
   R&T&P&\mathbf L&\mathbf W&S&Q .
 \end{array}                                                \tag{5}
$$
The bold letters bound $C_M$. To check the order, a unit step on a ray toward any nonmate active center lies outside $K$. Indeed it reaches or passes that center, outside its mate disk, while the starting center is in that disk. For the exception $Q,R$ use that distance to $P$ increases beyond the other equal-radius point along the chord. At $P,S,T$ this and the strict radial witnesses locate the arcs between the indicated rays. At $Q$, $QL$ lies between $QR,QP$, beyond $QT$ toward $QP$: the unit step along $QT$ is outside the disk at $S$, while $SL<1$, so compare angles to $QS$. At $R$ use the reversed comparison with $RS$ and the disk at $T$. On each arc the distance to the next active vertex increases strictly and to the preceding one decreases strictly, which identifies the endpoint labels.

Any junction site must have both supports on one side of every cut, since a cut crosses both unit edges. These sides partition $A$ into $PT$ and $SQR$. Thus exactly $J,V,L$ are the three junction sites. They are outside $C$; in particular their distances to every other member of $F$ are at most $d$. From $LJ\ge1-\ell$ and $LJ\le d$,
$$
                         d>1/\sqrt2,                           \tag{6}
$$
since $1/\sqrt2+1/(2\sqrt3)<1$.

Here and below, if $k_A\le1$ then for any $B\in K$
$$
          BJ<\max(BS,BQ),\qquad BV<\max(BP,BT).                 \tag{7}
$$
If $PS=1$, use $PJ$ between $PS,PQ$ and $SV$ between $SP,ST$. If $TQ=1$, use $TJ$ between $TQ,TS$ and $QV$ between $QT,QP$. On either circle compare the intermediate point against the leg endpoint and the radial unit step toward the mate, then extend the step to that mate, which increases distance from $B$ since $B$ is within one of the center. Feasibility of the radial step at $Q$ is not needed.

We shall also use a product comparison even for an absent active leg. On the leg $PS$ the two arcs $C_P,C_S$ are on the same side of its line toward $Q,T$, by (5); likewise for $TQ$ toward $S,P$. If the leg has length $z$, the two unit rays make deviations $0<\alpha,\beta\le\phi=\arccos(z/2)$ from the leg by the disk constraints. Squared separation
$$
       2+z^2+2\cos(\alpha+\beta)-2z(\cos\alpha+\cos\beta)
$$
decreases strictly with either deviation. For example
$\sin(\alpha+\beta)/\sin\alpha\ge\cos\beta+\cot\phi\sin\beta\ge z$;
the minimum on the right occurs at an endpoint, with strict decrease of separation in the interior. By (5) the two products have the same unique maximizing pair $J,V$. Thus all other such separations are strictly below $JV\le d$.

## 3. Shortened rows and a virtual witness

For each center $M$ the following table gives its neighbors $N,N'$ in $H$ and two contact positions $B_0,B_1$:
$$
 \begin{array}{c|cccc}
 M&N&B_0&B_1&N'\\ \hline
 P&X_1&J&Y_1&T\\
 T&Y_t&J&X_s&P\\
 S&X_s&V&Y_t&Q\\
 Q&R&V&L&S\\
 R&Y_1&L&X_1&Q .
 \end{array}                                                \tag{8}
$$
In every row $N'B_0=NB_1=MB_0=1$. The row is intact when $MB_1=1$, shortened otherwise. In an intact row the rays to $N,B_0,B_1,N'$ occur in that order or the reverse, by (5) and polygon order. At $R$ use also $QX_1<QL=1$ on the unit circle at $R$. Hence all $M$-singles lie strictly between the indicated contacts, since their distances to the two neighbors are below one.

In a shortened row the single still lies strictly between the rays to $B_0,B_1$. Indeed $B_0$ is strictly between the neighbor rays by (5), as is $B_1$ by polygon order. The disk at $N'$ confines a single $B$ to the $N'$ side of $B_0$ in angle. With $z=MN$ and $e=MB_1<1$, the disk at $N$ gives
$$
 \cos\angle NMB>z/2>(z^2+e^2-1)/(2ze)=\cos\angle NMB_1
$$
because $NB_1=1$. Thus in all rows distance to $N$ strictly increases along the ordered singles from $B_0$ and distance to $N'$ strictly decreases. Only in an intact row do we append $B_1$ as a unit-circle endpoint.

The following extra comparison handles a shortened row whose **other arm at the same end** is retained. Use the mate $A^*$ of $M$ in that arm, so $A^*=R,P,S,T$ for $M=P,R,T,S$ respectively. Then $NA^*=1$ and $NB_1=1$. On the short unit arc at $N$ from $A^*$ to $B_1$, distance to $M$ runs strictly from $D$ down to $e<1$, by polygon order (the rays at $N$ to all sites are acute to the cut ray). Let $M^*$ be the unique point of that arc at distance one from $M$. **This is a geometric point, not a counted site.** All $M$-singles $B$ lie strictly between $B_0,M^*$ on the unit circle of $M$: both $M^*$ and $B_0$ are on the polygon side of $MN$ and $\cos\angle NMM^*=z/2<\cos\angle NMB$. Thus, for any unsupported site or any single $Z$ at a center other than $A^*$ or $M$,
$$
             ZM^*<\max(ZA^*,ZB_1)\le d,\qquad ZB<d.            \tag{9}
$$
The first inequality uses the order at $N$, the second the unit arc at $M$ with $ZB_0\le d$. The latter comparison uses angles strictly within a half-turn: at $M$ all actual rays are in the open semicircle about $MA^*$, and $M^*$ lies on that semicircle as well since the unit arc at $N$ has $M^*A^*<B_1A^*\le1$.

Consider all $d$-pairs among singles, junctions and the possible unsupported site.

* Of the junction pairs, only $JV$ is possible: $JL<JV$ by the product on $TQ$, and $VL<VP\le d$ by (4). If there is an unsupported site, then $k=1$, so (4),(7) exclude its contacts to junctions; intact rows exclude contacts to their singles, and (9) excludes the remaining singles.
* An intact single has no tie to another single or a junction, by intermediate comparison with its two endpoints, both within $d$ of the tested site. Two singles on the same shortened row are strictly closer than the larger of their distances to $B_0$. For two shortened rows at different ends use (9). For two at the same end allow **one** tie: on either circle only the last single away from $B_0$ can be involved, since both $B_0$ and that last single are within $d$ of any tested single.
* A shortened row implies $k_A\le1$. By (7) a single at $d$ from $J$ must be supported by $S$ or $Q$, and one at $d$ from $V$ by $P$ or $T$; all these are excluded by the two products. By (4), only a $P$-single can tie with $L$, thus only when $PY_1$ is absent. Allow **one** such tie by the same last-single rule.

There is an important compatibility condition on the last exception. If $PS=1$ and $LS=LB=d$ for a $P$-single $B$, then $S,B$ are distinct reflections in $PL$. Since $PS$ precedes $PQ$, ray $PB$ is past $PR$ toward $T$. Therefore at $R$ ray $RB$ is on the $T$ side of $RP$. By (5) every $R$-single $B'$ has its ray beyond $RL$ on the other side, so $BB'>BL=d$, impossible. Also, if $RX_1=1$, ray $RX_1$ is strictly beyond $RL$ toward $RQ$, forcing $BX_1>BL=d$, again impossible. Here $RX_1$ is between $RP,RS$ and $QX_1<QL$.

## 4. Flank tests

Every vertex of $H$ is visible at unit scale: use a cut partner for each cut vertex, or an incident selected junction for any active vertex. These witnesses are in $F$ and hence within one of all sites. At a pin in $H$ the entries longer than $d$ form one block in polygon order. At the active vertices $P,S,Q,R,T$ take respectively
$$
        (S,Q,R,Y_1),\quad(Y_t,T,P),\quad(T,P),
                       \quad(P,X_1),\quad(X_s,S,Q),
$$
deleting absent marks at the ends. At cut vertices take the cut interval extended by the retained arms. A $d$-partner within $H$ must immediately flank the block. Indeed start the acute scan of §2 at a diameter or a cut, respectively. Every other ray is acute to that starting ray by the enclosing disk, and any intervening subunit vertex is visible and at most $d$ away, which would force a strict decrease. Apply the test at **both** ends.

A single or junction site likewise can meet only the immediate polygon flanks of its support block at $d$. We spell out the exterior check. For each side, if the tested site is in its outer closed half-plane, both ends are strictly nearer to it than the side length. Use comparison (1) of [junction locality](../matching-junction-locality-1963/theorem.md): it suffices to exhibit two inner witnesses with their respective contacts of length at least one, the cross contacts and witness separation at most one. The tested site is within one of both witnesses. For a common witness at equal radius at least one, the same conclusion follows directly: in coordinates with ends $(\pm l/2,0)$ and witness on the positive vertical axis, an exterior point within one of the witness lies at most $l/2$ from the origin, giving strict inequalities except at the ends themselves.
On $PT,SQ$ use $Q,S$ and $T,P$ respectively; on $QR$ use $P$. On consecutive vertices of a cut list use their cut partners on the opposite list. On $PX_1,RY_1,SX_s,TY_t$ take the respective witness pairs
$$
          (R,Y_1),\quad(P,X_1),\quad(T,Y_t),\quad(S,X_s).
$$
These work even if both arms of an end are absent.

Thus relevant vertices remain in angular order along the far chain: from outside, the far endpoints of rays through the polygon traverse the inner-facing sides, with both endpoints of any tangent side excluded. On a side use the inward semicircle; inside use cyclic order. By (3) a $d$-ray is acute to the nearest unit support ray. A site strictly between the tested site and a support cannot be a strictly exposed polygon vertex. An intervening polygon vertex in the angular scan would be subunit and visible, excluding the target as before. This proves the restriction.

### Polygon charges

Besides the absent marks themselves and
$$
                         PX_s,\ QY_t,\ QX_1,\ RT,              \tag{10}
$$
the polygon pairs at $d$ cost at most
$$
 \begin{cases}
  2, &\min(s,t)=1,\\
  c-1-\eta, &s,t\ge2,
 \end{cases}
 \qquad
 \eta=\mathbf1_{\{g>1\text{ or both arms at one end absent}\}} .
                                                               \tag{11}
$$
Here are the details of the mutual flank inventory.

* Deleting marks removes only block-end entries, replacing affected flanks by missing marks themselves. In the full inventory a cross-list vacancy must immediately border a cut interval in its row and column. The bordering cells differ by $(1,1)$, giving one possible vacancy at a turn or at most two at a simultaneous advance. Same-list pairs cannot pass.
* At the start the only ordinary charges are $PY_2$ or $RX_2$, requiring the first step to increase only the $Y$ or only the $X$ index respectively and the corresponding arm $PY_1$ or $RX_1$ to be retained. At the end allow likewise $SY_{t-1}$ or $TX_{s-1}$. Ignore nonexistent positions. In place of those two end charges a single cell allows $PT,RS$. These and (10) exhaust the other positions by the displayed active blocks and the cut-pin blocks: for example the preceding vertex of $R$ is $Q$, and the following vertex of $T$ is $P$.
* A component of $l$ cells has at most $\max(0,l-2)$ turns. One component with $s,t\ge2$ gives $c-1$ including the two end charges, saving one when both arms at an end are absent. With $g>1$ each component contributes at most $l-1$ turns and outside end charges together, since even an end component of one cell cannot claim an end charge. Sum over $c-g$ cells and add $2(g-1)$ bridge vacancies. Singleton lists have neither turns nor breaks.

Of (10), $PX_s$ requires $PS=TX_s=1$, but then $PX_s<VX_s\le d$ by the order $X_s,P,V$ at $S$ and $SP=SV=1$. Similarly $QY_t$ needs $TQ=SY_t=1$, giving $QY_t<JY_t\le d$ at $T$. Also $RT$ needs $TQ=1$, giving $RT<RV\le d$ at $Q$. Only $QX_1$ remains, requiring $RX_1=1$.

### Junctions and singles into the polygon

From the support flanks the junction candidates are
$$
                    JX_1,\ JY_t,\ VX_s,\ VR,\ LS,\ LY_1.
$$
In fact $JY_t<d$: if $SY_t=1$ use the product on $PS$; if not, use (7) since $Y_tS,Y_tQ\le d$ and $k_A\le1$. Likewise $VX_s<d$ using the product on $TQ$ or (7). Also $JX_1<d$ unless $k_A=2$ by (7); $LS,LY_1$ require $PS,PY_1$ respectively by (4).

Use two slots per row of (8), one toward each neighbor, for the single-to-polygon contacts, including endpoint contacts in the corresponding directions. Each slot costs at most one by strict monotonicity. The $P$ row includes $JX_1$, the $Q$ row includes $VR,LS$, the $R$ row includes $LY_1,QX_1$ (the last as an intact endpoint), and the $S,T$ rows have only single contacts.

## 5. A seven-plus-singles account

Let $b_M$ count singles in a row. Let $\lambda=1$ if both arms of one end are absent, zero otherwise. For now leave out unsupported contacts. We claim that **all ten slots plus all pairs among singles and junctions** cost at most
$$
                 7+b+\lambda-\mathbf1_{\{b_T=0\}}.             \tag{12}
$$
In particular the indicator is a genuine saving, not merely a condition on equality.

The $P,S,T$ rows cost at most $1+b_M$ apiece, saving one for $T$ if empty. For $P$ only one endpoint pair is available, for $S,T$ none. The $Q,R$ rows cost at most $1+b_M$ plus one apiece under the respective conditions
$$
     PS=1;\qquad RX_1=PY_1=1,
$$
since two nonsingle positions in one row require the stated marks. To spend that extra one with equality requires zero singles there and both endpoint ties. Allow one more for $JV$. This gives at most $8+b-\mathbf1_{\{b_T=0\}}$ before the missing-mark savings. There can also be the $P$-single to $L$ exception, and at most $\lambda$ shortened-single pairs from §3.

First suppose $PY_1$ is absent. The $R$ extra is unavailable. The possible $P$-single to $L$ is paid by dropping the $Q$ extra if $PS<1$ or $LS<d$. Otherwise by the compatibility condition of §3 it requires $RX_1<1$ and no $R$-singles. Thus $\lambda=1$ and there is no shortened-single tie; use the $\lambda$ allowance for this exception instead. This proves (12) in that case. If $PY_1=1$ but $PS$ or $RX_1$ is absent, (12) follows directly.

Finally let $PS=RX_1=PY_1=1$. The only possible overrun requires both row extras with equality, $JV=d$, and saturation at $P$. In particular
$$
                     LS=LY_1=d,\qquad VR=QX_1=d.              \tag{13}
$$
Also $k_A\le1$ so $JX_1<d$. Hence there is exactly one $P$-single $B$, meeting both $T,X_1$ at $d$.
Reflection across $PL$, the perpendicular bisector of $QR$, exchanges $S,Y_1$ by their distances to $P,L$; it exchanges $V,X_1$ by their distances to $Q,R$ since $QV=RX_1=1$ and (13) holds. The latter two points are both on the $P$ side of $QR$ by (5) and polygon order. Reflect $J$ to $J'$. Then $J'X_1=d$ and $PJ'$ is strictly between $PR,PY_1$, since $PJ$ is strictly between $PS,PQ$. On the unit arc $S$ to $Y_1$ centered at $P$, distance to $X_1$ strictly increases, so $B=J'$. But $BT<RT\le d$: the unit ray to $B$ is closer in angle to $PT$ than $PR$ is, and extending the unit step on $PR$ increases distance to $T$. This contradiction proves (12).

## 6. The unsupported site

Suppose $i=1$ and write $Z$ for that site, so $k=g=1$. By §3 it has no $d$-contacts outside $H$. We prove
$$
  \#\{B\in H:ZB=d\}\le
  \begin{cases}
       4,&\min(s,t)=1,\\
       2+\mathbf1_{\{b_T=0\}},&s,t\ge2 .
  \end{cases}                                                 \tag{14}
$$
All contacts are on an arc about $Z$ of width below $2\pi/3$ by (3),(6), as $D^2<3d^2$: unwrap directions about one of them and use the extreme separation again. If there are three or more contacts, their extremes must be a diameter. Otherwise the angular width is below $\pi/2$ since $d>1/\sqrt2$. Translate $Z$ to the origin. For an intermediate contact $B$ and extremes $E,G$ a unit witness $Z'$ in $F$ satisfies $Z'\cdot B\le\min(Z'\cdot E,Z'\cdot G)$ by its enclosing unit disk. Thus $-Z'$ points between the internal bisectors of the two angular intervals cut by $B$, strictly inside the arc, and $Z'\cdot E,Z'\cdot G<0$. Both extremes are then farther than $d$ from $Z'$, hence at one. This puts three contacts on circles of unequal radii, impossible.

For any diameter extremes, an intermediate contact cannot have a unit witness within $d$ of both extremes: that witness's closed $d$-disk contains the short $d$-arc between them. In particular no cut vertex with at least two cut partners can be intermediate. For each diameter $PQ,PR,ST$, on either opposite list at most one vertex can be at unit distance from either extreme, by (1).

A cut vertex with only one cut partner lies on the open unit arc at that partner between its own two neighbors in $H$, unless the corresponding outside arm is missing. Indeed the connected path advances in one index at a time, so the unique partner meets both neighbors at one, using the outside arms at a list end. Then $Z$ is strictly within $d$ of that vertex by intermediate comparison; the site rays at the partner are all in the open semicircle about the cut ray. A missing arm affects at most one such vertex: respectively $Y_1,X_1,Y_t,X_s$ for missing $RX_1,PY_1,TX_s,SY_t$.

* If an active leg is absent, all cut vertices are excluded. With extremes $P,Q$, vertex $R$ cannot be intermediate since $PR=D$; $T$ is excluded by $X_s$, and $S$ by $Y_t$ unless $t=1$. With extremes $S,T$, both $Q,R$ are excluded by $L$, and $P$ by $Y_1$ unless $t=1$. With extremes $P,R$, $Q$ cannot be intermediate, $S$ is excluded by $V$, and $T$ by $X_s$ unless $s=1$. The indicated excluding witnesses are within $d$ of both extremes.
* If an arm is absent, then $PS=TQ=1$. In this case neither $PQ$ nor $ST$ can be a tight pair at $Z$. To see this put $x=PT,\ y=SQ$; the four vertices form the isosceles trapezoid $P,T=(\mp x/2,0)$ and $S,Q=(\mp y/2,h_0)$ with $h_0=\sqrt{1-(x-y)^2/4}$ by the swapped distances, and $D^2=1+xy$. For either diagonal the triangles with either of the other vertices have circumradius $D/(2h_0)<1/\sqrt2$ since $2h_0^2-D^2=1-(x^2+y^2)/2>0$. If both ends are tight, $Z$ lies farther along the perpendicular bisector from its midpoint than either circumcenter. The opposite vertex across that diagonal from $Z$ is therefore outside its $d$-disk: the squared difference of distances to that vertex and a diagonal endpoint is affine on the bisector, vanishing at the corresponding circumcenter and increasing away from the vertex.
  
  Thus the extremes are $P,R$. Again $Q$ is impossible and $S$ excluded by $V$. For a singleton list at most $T$ and the one affected cut vertex can remain between them. For $s,t\ge2$ the affected cut vertex itself is excluded: its partner is within $d$ of $P,R$, since for a missing start arm that very contact is absent, and for a missing end arm the partner is on the far end of a nonsingleton list. Finally $T$ is excluded by $X_s$ unless $TX_s$ is absent, and even then any $T$-single is within $d$ of both $P,R$ and excludes $T$. This proves (14).

## 7. Total

For $s,t\ge2$ combine (11),(12),(14), allowing all $k$ missing marks at $d$. Since $\lambda\le\eta$ and $i\le1$,
$$
    \mu(d)\le c-1-\eta+k+7+b+\lambda+2i
             \le c+b+6+k+2i\le c+b+8+i=n
$$
by $k+i\le2$. For a singleton list use the ten slots directly. Allow one for $JV$, one for a possible $P$-single to $L$, and at most one for two shortened singles (only for $k=2$). Thus
$$
      \mu(d)\le 2+k+10+2+\mathbf1_{\{k=2\}}+4i\le19\le n.
$$
This finishes the proof.

Run **python3 -B verify.py** and compare with **replay.txt** for finite diagnostics of the inventories and charges. The argument is analytic; the script does not substitute for the geometric steps. No formal verification, external refereeing or priority claim is asserted.
