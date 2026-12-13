# A seven-vertex diameter path without unit cuts at nineteen points

**Theorem.** Let $S$ consist of nineteen distinct planar points. Suppose its diameter graph is one path $P_1,\ldots,P_7$ with six edges and twelve isolated vertices. Normalize the second-largest distinct length to one. If no two of the twelve isolates are at unit distance, then $S$ has two distinct positive distances, each occurring on at most nineteen unordered pairs.

There is no restriction on the number of strict hull vertices. This concerns the original diameter graph, not a path obtained by pruning leaves. We do not assume that the isolates lie in the convex hull of the seven path vertices.

Suppose the theorem fails. Write $D>1$ for the diameter, $m$ for the minimum, and $\mu$ for multiplicity on unordered pairs. By [1016](https://github.com/blakestone-x/math/blob/4df776da700270b0108db5d22b6b0566b7bccdf4/notes/Fathom-proof-batch-2026-12-11-1016utc.md) there are exactly nine lengths. The diameter occurs six times, so every other length occurs at least twenty times. In particular there are just **seven low lengths** (strictly below one), and by [1319](https://github.com/blakestone-x/math/blob/4df776da700270b0108db5d22b6b0566b7bccdf4/Erdos-132-convex-lattice/rich-planar-distance-sharp-gap-1319/theorem.md) the successive ratios of those lengths through one are below two. Set
$$
 p=D^2-1,\qquad \sigma=D-1,\qquad
 w=\sqrt{D^2-1/4}-\sqrt3/2,\qquad p=w^2+\sqrt3w .
$$

## 1. Orders and slots

We call the path vertices active and the twelve diameter isolates inactive. An inactive site lies within one of every site. The inactive sites are mutually low by hypothesis, so their unit partners, called supports, are active. Each has at most two supports by [1030](https://github.com/blakestone-x/math/blob/142b8a38a600782577065ec4c939a86139518692/Erdos-132-convex-lattice/second-distance-local-degree2-1030/README.md). Write $i$ for the number without a support, $j$ for the number with two. A pair name such as $13$ denotes the pair $P_1P_3$, or its length when indicated.

The active sites are strictly exposed in $S$ by their mates' diameter disks. Their cyclic order, up to reversal, is
$$
                            1,3,5,7,2,4,6 .
$$
Indeed the lifted diameter word of [1867](https://github.com/blakestone-x/math/blob/4df776da700270b0108db5d22b6b0566b7bccdf4/Erdos-132-convex-lattice/second-distance-occupancy-defect-1867/theorem.md) has one double step separating components (here the unique component from its next copy), and five single steps along the path, alternating the moving end since the maximum degree is two. To see the count, the six steps advance a total of seven indices, so exactly one advances both coordinates. Starting just after this step, the six cells traverse the path in order or reverse; the two increasing endpoint lists are the two parity classes. The active unit pairs, or marks, lie among the six slots
$$
                     14,25,36,47;\qquad 17,26 .              \tag{1}
$$
The first four are the hinge slots (switches of single steps), and the last two are the ordinary legs at the double step. This uses the active mark rule of 1867, not any restriction on inactive hull sites. In particular all consecutive active sides in the displayed cyclic order are low.

Let $\theta_l=\angle P_{l-1}P_lP_{l+1}$ at pivots $l=2,\ldots,6$. They are in $(0,\pi/3)$ since the corresponding sides $z_l=P_{l-1}P_{l+1}=2D\sin(\theta_l/2)$ are low. As in [2249](https://github.com/blakestone-x/math/blob/142b8a38a600782577065ec4c939a86139518692/Erdos-132-convex-lattice/n19-bare-six-vertex-diameter-path-rarity-2249/theorem.md) §1 the successive diameter vectors oriented from odd to even turn through these angles: shared ends use the order on a strict convex polygon, and disjoint chords cross with their starts and ends in the same orders on the two chains. Reversing the first vector completes the turn of $\pi$. At this closing step the two exchanged lengths are $17,26$, at most one, so the turn is at least $2\arccos(1/D)$ by adding the two vectors. For consecutive turns $x,y$, the squared length across the three-edge subpath is $D^2-F(x,y)$, where
$$
          F(x,y)=8D^2\sin(x/2)\sin(y/2)\cos((x+y)/2)\ge p.    \tag{2}
$$
This follows by expanding the alternating sum of successive vectors. Equality is precisely a hinge mark. The function is strictly increasing in either argument, since its derivative in $x$ has the sign of $\cos(x+y/2)$.

Set $\tau=\arccos((1+1/D)/2)$. We have $xy\ge\tau^2$ by $F(x,y)\le F(\sqrt{xy},\sqrt{xy})$ and $F(\tau,\tau)=p$. The comparison uses AM–GM for cosine and concavity of $\log\sin u$ in $\log u$ (its derivative $u\cot u$ decreases). The product $(\theta_2+\theta_4+\theta_6)(\theta_3+\theta_5)$ contains four terms at least $\tau^2$ and two further terms of product at least $\tau^4$. Thus
$$
       2\sqrt6\,\tau+2\arccos(1/D)\le\pi,\qquad
             D<1.20,\quad p<.44,\quad w<.23 .               \tag{3}
$$
At $D=1.20$ the two angles exceed $.41,.58$ and both increase with $D$.

Every site counted by $j$ is at a junction between consecutive active unit disks. Here is the positive-arc check of 2249 §1 in this setting. Their intersection has interior by taking the midpoint of two inactive sites. To show that the disk at $U$ has a positive arc, take a diameter mate $P$. If $P$ is a leaf it lies outside this disk but in all the others. If $P$ has another mate $V$, shift $P$ a fraction $h=\sigma/D$ toward $V$. The result is at one from $V$, strictly farther than one from $U$ by the strict triangle inequality, and at squared distance at most $1-h+\sigma^2<1$ from all remaining centers by the weighted square identity. Joining the outside witness to an interior point gives the claimed arc. Each disk contributes just one arc (the other disks cut short arcs on its circle). These follow the cyclic order of centers since the outward normal at a contact strictly exposes the center in the opposite direction. Hence a double with exactly two supports occurs only at one of the transitions
$$
                 13,24,35,46,57;\qquad 27,16 .             \tag{4}
$$
Each pair supports at most one double: two circle intersections would be over one apart since the chord is low. The first five transitions, called seams, correspond to the pivots $2,\dots,6$. A pivot is **selected** if an actual double $X_l$ occurs at its seam. Its distance to that double is
$$
       P_lX_l=f(z_l)=\sqrt{D^2-z_l^2/4}-\sqrt{1-z_l^2/4}
                        \in(\sigma,w).                      \tag{5}
$$
The junction is on the internal angle bisector, since the other circle intersection is farther than one from $P_l$.

If $e$ marks are present from (1), then
$$
                 20\le\mu(1)=e+12-i+j,\qquad i\le e+j-8.   \tag{6}
$$

## 2. The six-mark gate

We detail the local **Six diameters** calculation of [1231](https://github.com/blakestone-x/math/blob/142b8a38a600782577065ec4c939a86139518692/Erdos-132-convex-lattice/n19-h7-high-second-distance-1231/theorem.md) to isolate it from that paper's seven-hull hypothesis. In its notation the path is $3,0,4,1,5,2,6$, with all four three-edge and both closing slots marked. The calculation needs the seven active letters, their exact top two ranks, and that any double lies at one from its supports and strictly below one from every other active site. We give a direct rational check here.

Suppose $e=6$. All hinges are marked, so the turns are $x,y,x,y,x$ by (2). Write
$$
 t=(x+y)/2,\quad r=\cos t,\qquad
 a=2D\sin(x/2),\quad b=2D\sin(y/2).
$$
The three successive odd-index side vectors have common length $a$ and directions progressing by $2t$; the two even-index side vectors likewise have length $b$. Thus
$$
              1=(4r^2-1)a=2rb,\qquad p=2abr=a .
$$
So $r^2=(1+p)/(4p)$, $b^2=p/(1+p)$. Cosine addition gives $4D^2(1-r^2)=a^2+b^2+2abr$, or
$$
                    p^4-p^3-3p^2-p+1=0 .
$$
This is strictly decreasing on $(0,.44)$ and has opposite signs at $.42208244,.42208245$. The four low squared lengths on the path vertices are
$$
                 p^2,\quad p/(1+p),\quad p,\quad p(1+p).
$$
Indeed the two four-edge chords other than $26$ have length $2ra$. The two five-edge chords have equal length by the palindromic turns, so $1,7,2,6$ form a parallelogram with equal diagonals, hence a rectangle with these squared sides $p$ opposite one another.

For a double on a side $uv$, let $q=uv^2$, $R=uk^2$, $T=vk^2$ for any other active index $k$. Its squared radius to $k$ equals
$$
  1+\frac{R+T-q}{2}
       \ \pm\sqrt{(4-q)\left(R-\frac{(R-T+q)^2}{4q}\right)} .
$$
This is the midpoint and height decomposition at $uv$. In the following cells the plus sign exceeds one. The minus sign lies strictly within $.001$ of the displayed value, with $k$ before the colon:

| side | four squared radii |
| --- | --- |
| $13$ | $2:.038,\ 4:.250,\ 5:.699,\ 6:.752$ |
| $24$ | $1:.151,\ 3:.040,\ 6:.736,\ 7:.415$ |
| $16$ | $2:.108,\ 3:.831,\ 4:.492,\ 5:.455$ |

The four old squares lie within the same tolerance of $.178,.297,.422,.600$. Each row therefore gives eight disjoint intervals for low squares, impossible. The [checker](verify.py) brackets each entry by rational substitution and comparison of squares. Reversal covers $57,46,27$. This leaves only $35$, whereas (6) requires at least two doubles. Thus $e\le5$.

## 3. Masks, common angle and weak orders

By $e\le5$ and (6), $j\ge3+i$. At most two doubles are ordinary (the last two slots of (4)), so at least one pivot is selected. Thus $m<w$. Apply Theorem 1 and §1 of [2106](https://github.com/blakestone-x/math/blob/4df776da700270b0108db5d22b6b0566b7bccdf4/Erdos-132-convex-lattice/minimum-distance-rarity-supported-forests-2106/theorem.md): $D<5/4$, the diameter graph is a forest and no two leaves share a mate. All active separations exceed $w$, each active site has at most one minimum neighbor and full unit support on the inactive sites would make $m$ rare. Hence $i\ge1$.

Use the **local claim** of [1838](https://github.com/blakestone-x/math/blob/4df776da700270b0108db5d22b6b0566b7bccdf4/Erdos-132-convex-lattice/n19-h9-five-centers-strict-gap-excluded-1838/theorem.md). In a cyclic reading $B',P,K,F,Q,O$ of six active letters in either direction with
$$
                    B'F=PQ=KO=D ,
$$
if the three support pairs $B'P,FQ,PK$ all occur in the selected subset of (4), neither $B'Q$ nor $PF$ can be marked. Indeed other diameters are allowed. The three support pairs are low. The three actual doubles are distinct and have exactly the required contacts among the six. Add any seven of the nine remaining inactive sites to these three; all ten are mutually low and within one of all six letters. We have $D<6/5$ and the common ratio-bounded palette. These are the full local hypotheses, with no application of the five-center or nine-hull conclusions.

The finite reduction in [verify.py](verify.py) uses the following complete masks. Take every subset of (1) of size $e\le5$, every subset of (4) of size $j$, and every integer $1\le i\le e+j-8$. Omit each active letter in turn and use both orientations and all six rotations of the others; reject the records violating the preceding local test. Exactly 33 records survive and all have $i=1$.

For these records the supported inactive set has eleven sites. Its internal minimum graph has degree at most two, by 2106 §2 (the radius-one witnesses are the supports and $m<w<.23$). The unique unsupported site has at most three supported minimum neighbors. Indeed, for such a neighbor $Z$ with support $R$, the unit normal $Z-R$ strictly exposes $Z$ against all other inactive sites. The normals of those neighbors fit a common arc shorter than $120^\circ$ since the differences are at most $D+2m<1.66<\sqrt3$; lift about one of them and use that the extreme difference is below $240^\circ$. As in 2249 §2, the normal at each neighbor strictly prefers its own ray from the unsupported site among those minimum neighbors. Four rays would have gaps at least $60^\circ$, requiring the short arc of normals to traverse two whole angular cells, each of width at least $60^\circ$.

Consequently at least $20-11-3=6$ of the seven active sites must have minimum neighbors. This is impossible for $m<\sigma$ by the triangle inequality through a diameter mate, so $\sigma\le m<w<2\sigma/\sqrt3$. There is only one length at most $w$. Indeed edges of length at most $w<\sqrt2m$ on the twelve inactive sites form a straight-line planar graph: crossing diagonals would include one of length at least $\sqrt2m$, and no edge can contain a third site. At least the eleven supported sites are strict vertices, giving at most $3\cdot12-3-11=22$ edges by triangulation. At each active site such edges to inactive sites lie within $30^\circ$ of any fixed diameter mate ray (cosine at least $(p+w^2)/(2Dw)>\sqrt3/2$). Three such neighbors would give two at squared distance at most $(w-m)^2+4w^2\sin^2(15^\circ)<m^2$. The total is therefore at most $22+14=36$, short of the forty needed for two low lengths.

Every selected shift (5) equals $m>\sigma$, excluding the equality $m=\sigma$. The selected turns all have one value $x$ by strict increase of $f$, with
$$
                        p+m^2=2Dm\cos(x/2).
$$
At any pivot a minimum neighbor has its ray within $x/2$ of both diameter mate rays because it is inactive and within one of both mates. Thus a turn exceeding $x$ cannot be matched at the minimum; at equality the neighbor is a double supported by both mates. At most **one** unselected turn can therefore be greater than or equal to $x$.

For each surviving mask enumerate all weak orders of the five turns: words over $0,\ldots,k-1$ using every symbol, $1\le k\le5$. Demand a common selected symbol and the preceding one-exception bound. Sort the two symbols in each hinge pair. Any pair coordinatewise below or equal to a marked pair must be identical and also marked by (2). This is the whole order test; allowing incomparable pairs to represent equal values of $F$ only enlarges the search. The 19 records left are as follows, counting before reversal but displaying one orientation per word.

| turn word up to reversal | records |
| --- | ---: |
| $xyxyx$ | 5 |
| $xyxxx$ | 4 |
| $xyxxy$ | 4 |
| $xxyxx$ | 2 |
| $yxyxx$ | 4 |

In every row $0<y<x$, the selected pivots are exactly the $x$ positions, and every mixed hinge $xy$ or $yx$ is marked. In every row except the first both ordinary legs $17,26$ are marked. Reversal preserves the ordinary slots individually.

## 4. Common scalar comparisons

Use the notation
$$
    t=(x+y)/2,\quad r=\cos t,\quad s=\sin t,\quad
    a=2D\sin(x/2),\quad b=2D\sin(y/2),\quad
    c=1-2ms/b,\qquad Q(z)=\sqrt{m^2+cz^2}.
$$
In each displayed word there is a window of turns $xyx$. Consequently $2ar$ is a four-edge chord, so $2ar\le1$. Also $4t<\pi$ by the five-turn sum, $p=2abr$ by a mixed hinge, and $b<a$. These facts give
$$
 s\le (a+b)/(2D)\le\frac{1/(2r)+p}{2\sqrt{1+p}} .
$$
Indeed $a+p/(2ra)$ increases for $a\ge b$ at fixed product. The right side increases in $p<.44$. Starting with $r>.70$ gives $s<.482$, then $r>.875$, $s<.422$, $r>.905$, $s<.414$, $r>.91$. Hence
$$
       a<.55,\quad x<.56,\quad t<.43,\quad \cos(x+t)>.53 .
$$
From (5),
$$
  \frac{m}{b}=\frac{2ar}{D\cos(x/2)+\sqrt{1-a^2/4}}
        <\frac1{\sqrt{4-a^2}}<.53 .
$$
So $cb>m$ since $.53(1+2\cdot.414)<1$, and $c>.56$. Also $m<2bs$: substituting $ar=2D\cos(x/2)s-b$ in the ratio above, this is equivalent to $ms<b$ since $m=D\cos(x/2)-\sqrt{1-a^2/4}$. Thus $Q(z)<z$ for every $z\ge b$ and
$$
                   m<cb<Q(b)<b<a .                          \tag{7}
$$

Here are the directed chord identities underlying the comparisons (also cf. 2249 §5). Start a six-vertex window with first edge vector $D$ in complex coordinates. For initial turns $x,y,x$ the next vectors are $-De^{\mathrm{i}x},De^{\mathrm{i}(x+y)},-De^{\mathrm{i}(2x+y)}$, up to reflection. The second-to-fourth chord vector is $\mathrm{i}b e^{\mathrm{i}(x+y/2)}$; the second and fourth vertices project along their bisectors by vectors
$$
          -m e^{\mathrm{i}x/2},\qquad -m e^{\mathrm{i}(3x/2+y)} .
$$
The two projections are therefore separated by $cb$; the first projection is at $Q(b)$ from the fourth vertex. Thus (7) consists of actual low lengths.

## 5. The extra lengths

**Alternating row $xyxyx$.** Here pivots 2, 4 and 6 are selected. Put $W=2br=P_2P_6$. The even sites form a circular orbit with angular step $2t$ about $O=P_2-(b/(2s))e^{\mathrm{i}x/2}$ and radius $b/(2s)$, by the vectors just given and their rotation by $2t$. All three projections are dilations of factor $c$ about $O$. All odd sites are equidistant from $O$, since the bisectors at 2, 4, 6 are the perpendicular bisectors of $13,35,57$. Thus
$$
             X_2X_6=cW,\qquad X_2P_6=Q(W),\qquad
             X_2P_5=L=\sqrt{1-cp}.
$$
For the last identity subtract $X_2P_3^2=1$; the difference equals $c(P_2P_5^2-P_2P_3^2)=-cp$. The three odd side vectors give $(4r^2-1)a=P_1P_7\le1$. Hence $a<.433$ and $W<2r/(4r^2-1)<.79$ using $r>.91$ and the decreasing quotient. Since $p=aW$, we have $W^2+p<1$. Also $2rc>1$. We obtain the eight low lengths
$$
              m<cb<Q(b)<b<cW<Q(W)<W<L<1 .
$$

**The other four rows.** In each, take a window of turns $x,y,x,x$ and write its vertices $V_1,\ldots,V_6$, its projections $Y_2,Y_4,Y_5$. The first-to-fifth distance is $2ar$. Compared to the second-to-fourth vector above, the fourth-to-sixth vector $\mathrm{i}a e^{\mathrm{i}(5x/2+y)}$ has angle increment $x+t$. Thus
$$
    a+m<a+b\cos(x+t)<V_2V_6<2ar .                            \tag{8}
$$
The upper bound compares the sum of vectors of lengths $a,b$ at angle $x+t$ to two of length $a$ at angle $2t<x+t$. For $xyxxx$ and $xyxxy$, take the first six vertices. Then $V_2V_6=P_2P_6=1$ contradicts (8).

For $xxyxx$ and $yxyxx$ take the last six vertices, so $2ar=V_1V_5=P_2P_6=1$ and therefore $b=p$. The scalar product of the displacement to $Y_2$ with the vector from $V_2$ to $V_6$ is $m[b s+a\sin(2x+y)]>m^2/2$ since $m<2bs$ and $2x+y=x+2t<\pi$. Hence $a<Y_2V_6<V_2V_6$ by (8).

Finally $q=Y_5V_3=X_6P_4$ satisfies
$$
             q^2=m^2+(1-m^2)a^2/D^2 .
$$
Indeed the last two turns are $x,x$, so these four sites lie on a circle of radius $D/(2\cos(x/2))$ and the displacement at $V_5$ is radially inward by $m$. The dilation factor is $1-2m\cos(x/2)/D=(1-m^2)/D^2$ and $V_3V_5=a$. We have $q<a$ because $m^2<.53^2p^2<a^2p/D^2$, using $a=1/(2r)>1/2$. Also $q>b$: if $D\le1.19$, $q>a/D>1/(2\cdot1.20)>p$; otherwise $m>D-1>.19$ and
$$
 q^2>.19^2+(1-.19^2)/(4\cdot1.20^2)>.44^2>p^2.
$$
Thus the last two rows give eight low lengths too:
$$
         m<cb<Q(b)<b<q<a<Y_2V_6<V_2V_6<1 .
$$
This proves the theorem. $\square$

## Reproduction

Run with Python 3.10 or later, assertions enabled:

    python3 -B verify.py | diff -u replay.txt -

The finite checks use integers and exact fractions. Decimal cutoffs are rational, angles are in radians unless specified otherwise, and the only trigonometric estimates in the checker are alternating Taylor bounds on $[0,1]$. The cited local six-letter obstruction and prior distance-count reduction remain imported inputs. No general result for all nineteen-point configurations follows.
