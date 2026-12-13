# Six retained vertices and at least ten active sites: the forced strict gap

**Theorem.** Let $S$ be nineteen distinct planar sites. Suppose
their whole diameter graph off its isolates is one tree of graph
diameter five (five edges on a longest path), with at least ten
nonisolated vertices. Suppose no pair of diameter isolates realizes
the second-largest distinct distance. Then the second-largest or
the smallest distance occurs on at most nineteen unordered pairs.

In particular the diameter and one other distance are rare. No
minimum-gap hypothesis is needed: richness of the second distance
here forces a strict gap, as well as the selection of **every**
junction. The latter will give a two-sided clearance test at the
remaining singly supported sites. We use no hull-size or distance-count
classification.

## 1. The saturated support polygon

Normalize the second-largest distinct distance to one. Write
$$
 D=\operatorname{diam} S,\qquad \sigma=D-1,\quad p=D^2-1,\qquad
 w=\sqrt{D^2-1/4}-\sqrt3/2,\qquad m=\min_{P\ne Q\in S}PQ .
$$
Thus $p=w^2+\sqrt3w$ and $w<2\sigma/\sqrt3$ by substitution.
Use $A$ for the diameter endpoints (active sites), $a=|A|$.
Assume the unit multiplicity $\mu(1)\ge20$.

We use the active order and disk facts of
[2265 §§1–2](../connected-diameter-trees-weak-minimum-gap-2265/theorem.md)
**only up to** the junction displacement formula, before its
weak-gap assumption is used. We detail their consequences here.

Omit the strictly intermediate mates in each ordered diameter fan
for the support geometry. They are leaves; the retained polygon
has an induced diameter path $P_1,\ldots,P_6$, and the nonleaves
of the original tree are $P_2,\ldots,P_5$. In cyclic order up to
reflection the retained letters are $1,3,5,2,4,6$. There are four
seams, between $P_{l-1}$ and $P_{l+1}$ at pivot $P_l$ for $2\le l\le5$.
Their spans $z_l$ are strictly below one. The ordinary gaps $52,61$
are not diameter pairs either. The three disjoint diameters
$12,34,56$ give
$$
        D\le(1+\sqrt3)/2<1.37,\qquad w<.411 ,
$$
the last inequality by $.411^2+\sqrt3(.411)>1.37^2-1$.

In the **original** $A$ there are at most five unit pairs: the
two ordinary legs and three turn candidates, one at each adjacent
pivot pair $P_l,P_{l+1}$ for $2\le l\le4$. This includes candidates
at omitted leaves. Specifically, the turn candidate joins the
last mate before $P_{l+1}$ in $P_l$'s fan to the first mate after
$P_l$ in $P_{l+1}$'s fan, with both fans read in path progression
as in [2101 §1](../high-deficit-forest-induced-budget-2101/theorem.md).

Every inactive site lies in the intersection $\mathcal K$ of the
closed active unit disks. The omitted disks hold strictly on the
intersection of the six retained ones. Each retained disk has
a positive boundary arc, these arcs occur in center order, and
there are no triple junctions. An inactive site has at most two
active unit neighbors, called supports; a double must occupy
one of the six distinct junctions. Let $j$ be the number of
doubles, $i$ the number with no support and $e$ the active
unit count. The no-cut hypothesis gives
$$
   20\le\mu(1)=e+19-a-i+j\le5+19-10+6=20 .
$$
Hence $a=10,\ e=5,\ i=0,\ j=6$. Write $B=S\setminus A$.
All nine of its sites have support, comprising the six junctions
and three singles. In particular at every seam the junction
$X_l$ is an actual site and
$$
   P_lX_l=f(z_l)=\sqrt{D^2-z_l^2/4}-\sqrt{1-z_l^2/4}<w .
$$
This forces $m<w$.

## 2. Pairs within the two classes

A minimum pair of active sites must consist of leaves with one
common mate. We give the scale check because we do **not** assume
$D<5/4$ as in [2106](../minimum-distance-rarity-supported-forests-2106/theorem.md).

If active $P,Q$ have no common mate and $PQ<D$, take $PU=QV=D$.
By Ptolemy,
$$
      D^2\le PQ\cdot UV+PV\cdot QU\le D\cdot PQ+1 ,
$$
so $PQ\ge p/D>w$. If instead $P,Q$ have a common mate $U$ and
$Q$ a further mate $V$, put $x=PQ,\ y=UV$ and
$\alpha=2\arcsin(x/(2D)),\ \beta=2\arcsin(y/(2D))$.
The path $P,U,Q,V$ gives the hinge test
$$
 p\le D^2-PV^2=2xy\cos((\alpha+\beta)/2)=H(x,y).
$$
Indeed $PU,QV$ cross, and direct expansion in the frame of $UQ$
gives the formula. Equivalently $H=8D^2\sin(\alpha/2)
\sin(\beta/2)\cos((\alpha+\beta)/2)$, strictly increasing in
either positive angle below $\pi/3$, since
$\cos(\alpha+\beta/2)>0$ and symmetrically. Here $x,y\le1$ by
the tree property. Thus
$$
 p< 2x\sqrt{1-1/(4D^2)}
   < x\big(\sqrt{D^2-1/4}+\sqrt3/2\big).
$$
For the first strict inequality drop $\alpha$ from the cosine
and increase $y$ to one. For the second,
$(2-D)\sqrt{1-1/(4D^2)}$ decreases from $\sqrt3/2$ for $D>1$
(derivative of sign $2-4D^3$). Hence $x>w$.

Minimum leaf chords in a fan can only join consecutive leaves,
by strict chord order on the short fan. At $P_2,P_5$ with $t$
omissions there are $t+1$ leaf mates, and at $P_3,P_4$ with
$t>0$ omissions there are only $t$ leaf mates. Thus the four
omissions allow at most **four** active minimum pairs, with
equality requiring no omissions at $P_3,P_4$.

Within $B$ there are at most **nine** minimum pairs. Indeed
the supported-layer test of [2106 §2](../minimum-distance-rarity-supported-forests-2106/theorem.md)
bounds each site’s number of neighbors at distance $m$ within
this layer by two: every support
is within one of all of $B$, and its required numerical condition
with support radius one is
$$
      1+(1-m)^2+(1-m)>1+.589^2+.589>1.37^2>D^2 .
$$

## 3. A clearance test at a single

We claim that for any single $X$ supported by $R$ and any
diameter mate $V$ of $R$,
$$
                         XV<D-m .                               \tag{1}
$$
Both endpoints of the arc of $\mathcal K$ centered at $R$ are
actual sites distinct from $X$. Hence in both directions from
$RX$ the arc continues for at least $\beta=2\arcsin(m/2)$
radians. This arc lies in the part of the unit circle at $R$
within one of $V$, an interval of half-angle $\arccos(D/2)$
about $RV$. Therefore $\angle XRV\le\arccos(D/2)-\beta$.
By the cosine law,
$$
 \begin{aligned}
 1-XV^2
   &\ge 2D\sqrt{1-D^2/4}\sin\beta-D^2(1-\cos\beta)\\
   &= Dm\left(2\sqrt{1-D^2/4}\sqrt{1-m^2/4}-Dm/2\right)>m .
 \end{aligned}
$$
The bracket is greater than $2(.728)(.978)-1.37(.411)/2>1$.
On the other hand
$1-(D-m)^2\le2(m-\sigma)<(2-\sqrt3)m$, proving (1).

## 4. Mixed minimum pairs

Suppose $PX=m$, $P$ active and $X\in B$. If $PU=D$ then
$UX\le1$ forces $m\ge\sigma$ and $UX\ge D-m$. This includes
equality $m=\sigma$. We use the following implication:
$$
          RX=1,\ R\ne U,\ PR\le1 \quad\Longrightarrow\quad UR=D .
                                                                    \tag{2}
$$
Indeed set $h=UX$. Then
$\cos\angle PXU\le(m^2-p)/(2m)<-\sqrt3/2$
by increasing $h$ to one. If $UR\le1$ then
$$
       \angle UXR\le\arccos(h/2)
       \le\pi/3+(1-h)/\sqrt3<\pi/3+.08m ,
$$
since $1-h\le m-\sigma<(1-\sqrt3/2)m$.
Thus $\angle PXR>\pi/2-.08m$, whereas $PR\le1$ gives
$\angle PXR\le\arccos(m/2)\le\pi/2-m/2$. This proves (2).

For a single $X$ its sole support $R$ must be a diameter mate
of $P$: otherwise (2) would imply $RU=D$ and (1) would give
$XU<D-m$. Two distinct active sites at distance $m$ from $X$
would consequently be on the circle of radius $D$ at $R$,
each at $m$ from $X$. Their separation squared would be
$$
          4D^2-(D^2+1-m^2)^2=4m^2-(p-m^2)^2<m^2 ,
$$
impossible. Thus the three singles allow at most **three**
mixed minimum pairs.

If $X$ is a double and $P$ is nonleaf, a support not a diameter
mate of $P$ would, by (2), be a diameter mate of both of two
distinct mates of $P$, making a four-cycle. So both supports
are the two retained mates of $P$, and $X$ is its seam junction.

If instead $P$ is a leaf with sole mate $U$, (2) puts both
supports in the set consisting of $U$ and its diameter mates.
They cannot include $U$, since the two supports at a junction
are consecutive retained letters and these never form a diameter.
They would therefore be the two retained mates of $U$,
and $X$ would be the seam junction at $U$. But then
$PX\ge D-UX>D-w>m$, impossible.

Thus there are at most **four** mixed minimum pairs at doubles:
each requires one of the four pivots and its own seam junction.
Ordinary doubles allow none.

## 5. Why equality is impossible

Adding the four bounds gives $\mu(m)\le4+9+3+4=20$.
If $m<\sigma$ there are no mixed minimum pairs, and otherwise
equality still requires that all four seams match their pivots
at distance $m$. Since $f$ increases strictly, all four spans
would equal a common $z$; in particular this requires $m>\sigma$.
Equality also forbids omissions at $P_3,P_4$.

The turn between these two pivots is marked since $e=5$, so
$H(z,z)=p$. At least one terminal fan, say $P_2$ after reversal,
contains an omission. Its actual turn with $P_3$ uses the mate
immediately before $P_3$ in this fan, not $P_1$. The new chord
to $P_3$ is strictly shorter than $P_1P_3=z$, while the span
at $P_3$ remains $z$. The turn would give $H(x,z)<p$ with
$x<z$, contrary to the hinge test on its actual three edges.
Hence $\mu(m)\le19$, proving the theorem. $\square$

[verify.py](verify.py) gives exact supplementary checks of the
scalars and the count; run `python3 -IB verify.py | cmp - replay.txt`.
