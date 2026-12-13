# A six-vertex diameter path with one extra leaf and a unit cut

**Theorem.** Let $S$ consist of nineteen distinct planar points. Suppose the entire diameter graph, apart from isolates, is a six-vertex path together with one additional leaf attached to an internal path vertex. Normalize the second-largest distance to one. If there is **at least one** unit pair among the twelve diameter isolates, then two distinct lengths each occur on at most nineteen unordered pairs.

No hull-size restriction is imposed. This is not an assertion about a single six-vertex path, a seven-vertex path, or the case without a unit cut. All counts and witnesses below are for the original set, including the leaf.

Suppose the assertion fails. The diameter $D>1$ occurs six times, so every other length occurs at least twenty times. By [1016](https://github.com/blakestone-x/math/blob/4df776da700270b0108db5d22b6b0566b7bccdf4/notes/Fathom-proof-batch-2026-12-11-1016utc.md) there are exactly nine distances, hence seven **low** lengths (strictly below one). Write $m$ for the minimum distance and put
$$
 p=D^2-1,\quad \sigma=D-1,\quad w=\sqrt{D^2-1/4}-\sqrt3/2,
 \qquad p=w^2+\sqrt3 w .
$$

## 1. Fan, marks and projections

Call diameter endpoints active. The other twelve sites are inactive and lie within one of every site. A unit pair among them is a cut. Let $B$ consist of the inactive sites with a unit partner (possibly inactive), $I$ of those without, $i=|I|,\ b=12-i$. Let $g$ count components of the cut graph on its endpoints; let $j$ count sites of $B$ not incident to a cut with two active unit partners.

At the degree-three pivot the middle diameter mate in angular order is a leaf $L$ and has no unit partner among the inactive sites. Indeed the pivot is strictly exposed by a diameter disk; the directions to its three mates lie in an open semicircle. A disk centered at any other site than the pivot with radius $D$ containing the two extreme mates is strict at the middle one: on the pivot's radius-$D$ circle it cuts a short arc. The same applies to unit disks centered at inactive sites. For the terminal fan this may relabel which of two leaves is called $L$.

Name the remaining path $P_1,\ldots,P_6$, reversing so $L$ attaches at $P_2$ (terminal split) or $P_3$ (central split). Write pair names also for lengths. The angles
$$
 \theta_l=\angle P_{l-1}P_lP_{l+1},\qquad
 z_l=P_{l-1}P_{l+1}=2D\sin(\theta_l/2),\quad 2\le l\le5
$$
are the retained turns. At the attachment pivot the turn is $u+v$ where $u$ leads from the lower-indexed mate to $L$ and $v$ from $L$ to the higher-indexed mate. All turns are in $(0,\pi/3)$ and their spans are low: a cut crosses every diameter, and two sites on the same side of it have separation below one by the unit lens of [1960](https://github.com/blakestone-x/math/blob/77d2aa0b4b0e0b8d2b6040609a3b7c0154a19ecb/Erdos-132-convex-lattice/unit-cut-diameter-component-ledger-1960/theorem.md) §1.

The ordered diameter cells between the two cut chains follow the path in order, inserting the edge to $L$ between the pivot's two other edges. This follows from coordinatewise order of the cells in 1960: the two parity chains advance alternately except at the single triple fan. Thus the ledger there has one component with at least two edges, one occupied jump and one straight-step defect. The three active unit slots are the switch chords
$$
 \begin{array}{c|ccc}
 \text{terminal}& LP_4 & P_2P_5 & P_3P_6\\
 \text{central}& P_1L & LP_5 & P_3P_6 .
 \end{array}
$$
Let $k_A$ count missing marks in these three slots and $k_C$ missing contacts in the four outer cut slots of that ledger. For unordered multiplicity $\mu$,
$$
 \mu(1)-19=j-g-i-k_A-k_C,\qquad
       4\ge j\ge 1+g+i+k_A+k_C\ge2+i+k_A .                  \tag{1}
$$

Set
$$
 \tau=\arccos((1+1/D)/2),\qquad
 \gamma=\arccos((3-D^2)/(2D)).
$$
Orient the retained diameters from odd to even indices. As in [2249](https://github.com/blakestone-x/math/blob/142b8a38a600782577065ec4c939a86139518692/Erdos-132-convex-lattice/n19-bare-six-vertex-diameter-path-rarity-2249/theorem.md) §1 their directions follow the four turns, with one cut inserted after the last and before the negative of the first, totaling $\pi$. Indeed their heads and tails advance on the two respective ordered chains, giving positive pairwise determinants by crossing or strict convexity at a shared end. The two terminal angles with that cut cost at least $\gamma$ each by exchanging heads (both exchanged lengths at most one). Thus
$$
                  \sum_{l=2}^5\theta_l+2\gamma\le\pi .        \tag{2}
$$
Here $D\le2$ by comparison through an inactive site.

For any three-edge subpath with turns $a,b'$ the squared chord across it is $D^2-F(a,b')$, where
$$
 F(a,b')=8D^2\sin(a/2)\sin(b'/2)\cos((a+b')/2)\ge p .
$$
This is the alternating-vector identity from 2249 §1. Equality means a mark. The expression increases strictly in each variable since $\cos(a+b'/2)>0$ and symmetrically. As in [2254](https://github.com/blakestone-x/math/blob/bd7782e8182c4e291df8b834c20686ee9aeed162/Erdos-132-convex-lattice/n19-seven-vertex-diameter-path-with-cuts-2254/theorem.md) §1 we have $ab'\ge\tau^2$: $F(a,b')\le F(\sqrt{ab'},\sqrt{ab'})$ by AM–GM and concavity of $\log\sin t$ in $\log t$ ($t\cot t$ decreases), and $F(\tau,\tau)=p$.

Consequently $4\tau+2\gamma\le\pi$, giving $D<1.18$. In the central split the actual hinges involve the pairs $(\theta_2,u),(v,\theta_4),(\theta_4,\theta_5)$, so $\theta_2+u\ge2\tau$ and $v+\theta_4+\theta_5\ge2\sqrt2\,\tau$. This improves the bound to $D<1.14$ there. In the terminal split $(v,\theta_3)$ and $(\theta_4,\theta_5)$ give
$$
                    4\tau+u+2\gamma\le\pi,\qquad u>m/D .      \tag{3}
$$
Indeed the span of $u$ is at least $m$. All scale comparisons below use increasing $\tau,\gamma$; the numerical guards are verified by [exact rational checks](verify.py).

Each of the $j$ sites is at an actual seam of the retained path. Its two supports are not $L$, and among the six retained unit disks they must be consecutive. For completeness the intersection contains the inactive sites and has interior by a strict midpoint. For a retained center $U$ choose its retained diameter mate $P$. If $P$ has no other retained mate it is outside the disk of $U$ and inside all the others (closed disks). Otherwise move $P$ a fraction $h=\sigma/D$ toward its other retained mate. The result lies at one from that mate, strictly farther from $U$ by strict triangle inequality, and at squared distance at most $1-h+\sigma^2<1$ from all remaining retained centers by the weighted square identity. Joining the outside witness to an interior point gives a positive boundary arc for each center. These short arcs occur in cyclic center order by the outward normal exposing the center in the opposite direction. At a double the two supports are on the same side of a fixed cut since both unit segments cross it. Thus, in the two chain orders $1,3,5$ and $2,4,6$, they must be $P_{l-1},P_{l+1}$ for one of the four pivots.

Call that pivot selected. The unique possible site $X_l$ lies on the internal angle bisector at distance
$$
       P_lX_l=f(z_l)=\sqrt{D^2-z_l^2/4}-\sqrt{1-z_l^2/4}
                      \in(\sigma,w)
$$
since the other intersection is farther than one from the pivot. In particular $m<w$.

## 2. The single short level and the boundary cycle

By the local proof of [2106](https://github.com/blakestone-x/math/blob/4df776da700270b0108db5d22b6b0566b7bccdf4/Erdos-132-convex-lattice/minimum-distance-rarity-supported-forests-2106/theorem.md) §1, every active pair except possibly two leaves with a common mate has separation greater than $w$; for each tested pair this uses only $D<5/4$, the forest and the absence of the sibling exception **for that pair**. The sole possible exception here is $P_1L$ in the terminal split. We retain it even at equality. Each active site has at most one inactive minimum neighbor: from that active site the ray to such a neighbor is within $30^\circ$ of any fixed diameter mate ray by the cosine bound
$$
                  \frac{p+m^2}{2Dm}\ge\frac{p+w^2}{2Dw}>
                  \sqrt3/2 .
$$
In particular the count of minimum pairs meeting the active sites is at most seven plus the possible sibling pair.

Use two local arguments of 2249 §2. For a site of $B$, the unit vector from a support to it strictly exposes it against all inactive sites. Two such normals at sites at distance $r$ differ by at most $D+r$. Hence if $D+2m<\sqrt3$:

* Minimum edges in $B$ are sides of its strict convex order. A skipped vertex on either side subtends the minimum chord at an angle at most $60^\circ$, forcing the endpoint normals to be separated through that side by more than $120^\circ$. Skips on both sides contradict $D+m<\sqrt3$.
* Each member of $I$ has at most three minimum neighbors in $B$. Their normals fit a common arc shorter than $120^\circ$ (unwrap the pairwise smaller angles below $120^\circ$ about one of them). Each normal strictly prefers its own minimum ray in dot product by exposure. Four rays would have gaps at least $60^\circ$, so the arc would have to traverse two whole angular cells of width at least $60^\circ$ each.

If $m<\sigma$, the condition holds since $D<1.18$ and $m<.18$. There is no active-inactive minimum by the triangle inequality through a diameter mate. As $i\le2$,
$$
                 \mu(m)\le1+b+3i+\tbinom i2\le18,
$$
impossible. Thus $\sigma\le m<w<2\sigma/\sqrt3$, the last inequality from $w^2+\sqrt3w=p$. Now (3) gives $D<1.156$ in the terminal case as well, so $p<.337$, $w<.18$, and $D+2m<\sqrt3$.

There is just one length at most $w$. On the twelve inactive sites such edges form a planar straight-line graph since $w<\sqrt2m$: two crossing diagonals would include a diagonal at least $\sqrt2m$ by a quadrilateral angle of at least $90^\circ$, and no edge can contain a third site. At least $b$ vertices are strict, giving at most $33-b=21+i$ edges by triangulation. At each active site at most two inactive neighbors are within $w$: the same cosine estimate at every radius in $[m,w]$ puts the rays inside a $60^\circ$ cone, and two within $30^\circ$ would have squared separation at most $(w-m)^2+4w^2\sin^2(15^\circ)<m^2$. Including the possible sibling pair gives at most $21+i+14+1\le38$, fewer than forty.

Every selected shift therefore equals $m>\sigma$, and all selected turns have a common size $x$ since $f$ is strictly increasing. In particular
$$
                        2Dm\cos(x/2)=p+m^2 .                 \tag{4}
$$
An inactive minimum neighbor at a pivot requires its ray within $x/2$ of both extreme mate rays by the cosine law. So the turn is at most $x$; at equality it has both mates as unit supports.

**Claim: $m<1/6$.** This already follows from $w$ for the central split. Otherwise in the terminal case $w>m\ge1/6$ gives $D>1.145$, hence $\gamma>.74$. Equation (3) with $u>1/(6\cdot1.156)$ gives $D<1.155$. By (4), $\cos(x/2)$ increases with $D$ at fixed $m<1$, and decreases with $m$ at fixed $D$ since $m^2<p$. The upper bound at $D=1.155,m=1/6$ is below $\cos(.345)$, so $x>.69$.

Each retained turn $\theta$ belongs to a hinge with neighboring turn $\eta$. Since $z=2D\sin(\eta/2)<1$,
$$
 z\cos(\eta/2)\le\sqrt{1-1/(4D^2)}<.902,\qquad
  1.145^2-1<p\le F(\theta,\eta)<2D\theta\cdot .902 .
$$
Here $z\sqrt{1-z^2/(4D^2)}$ increases up to one. Thus $\theta>.149$. There are at least two selected turns, so (2) requires $\pi>2(.69+.149+.74)$, impossible.

A full minimum cycle on $B$ would require at least seven edges on **each** arc joining the ends of a cut, whereas $b\le12$. Hence at most $b-1$ internal minimum pairs occur. If $i=0$, this gives at most $11+7+1=19$ even allowing a sibling pair. Thus $i\ge1$ and (1) gives $j\ge3$. In the central split at $i=1$ we have
$$
                    20\le\mu(m)\le10+3+7=20 ,
$$
so all seven actives have inactive minimum neighbors. We will only need the consequent upper bound $x$ on every turn in this case. No analogous match assumption is made for the terminal fan.

## 3. Central split

Here at least three pivots are selected, and the actual hinge pairs are
$$
              (\theta_2,u),\quad (v,\theta_4),\quad
                      (\theta_4,\theta_5).
$$
If $j=4$, the first two hinge values are strictly smaller than the third, since $u,v<x$. At most one mark is missing by (1); thus the first two are marked and $u=v=x/2$. If $j=3$, then $i=1$ and all three are marked. Hence $v=\theta_5$ and $\theta_3=u+v>\theta_5$. Since no turn exceeds $x$, the unselected turn is $\theta_5$. Again $\theta_2=\theta_3=\theta_4=x$ and $u=v=x/2$.

We give the local bisected-triple comparison (cf. [2226](https://github.com/blakestone-x/math/blob/4df776da700270b0108db5d22b6b0566b7bccdf4/Erdos-132-convex-lattice/n19-h9-connected-high-occupancy-strict-2226/theorem.md) §3.2) directly. Put
$$
 y=2\sin(x/2),\quad c=\cos(x/2),\quad z=Dy,\quad
 q=LP_2=2D\sin(x/4),\quad
 H=P_1P_4=D(1-y^2),\quad
 t=1-2mc/D=(1-m^2)/D^2,\quad Q(r)=\sqrt{m^2+tr^2}.
$$
The five retained sites $P_1,\ldots,P_5$ are on a circle of radius $D/(2c)$: successive chords of length $D$ advance by the same signed central angle $\pi-x$, since the oriented diameter directions advance by $x$ with traversal signs alternating. The three actual double sites are the inward radial projections of $P_2,P_3,P_4$ through distance $m$, that is, their dilates by $t$ about this circle's center. Consequently a chord $r$ with one projected end becomes $Q(r)$ and with both ends projected becomes $tr$. The expression for $H$ follows from the three-edge identity. We have eight actual low lengths:
$$
                 m<q<tz<Q(z)<z<Q(H)<tD<H<1 .              \tag{5}
$$
After $m,q$, the witnesses in order are $X_2X_4,X_2P_4,P_2P_4,X_4P_1,X_2X_3,P_1P_4$.

To check (5), the shortened hinge gives
$$
                  p/D^2=y^2(2c-1)
$$
by $\cos(3x/4)/\cos(x/4)=2c-1$. Also $P_1P_5=2z\cos x<1$ by the same-side cut comparison. Thus $0<y<1$ and $2y-y^3<1$, giving $y<.619$ and $c>.95$. From $p<.30$ we obtain $y^2<.26$. Put $v_0=m/D$. Then
$$
 t>.74,\qquad
 v_0^2<\frac{4\sigma^2}{3D^2}
       <\min\{.10y^2,(p/D^2)^2\},
$$
using $D<1.14$ and $p/D^2<y^2$. Here $q>w$ by the active separation test as $P_2$ is not a leaf, and $q/z=1/(2\cos(x/4))<t$. We have $tz<Q(z)$ since $0<t<1$, and $Q(z)<z$ because $(1-t)y^2>v_0^2$. Further $t(1-y^2)^2>.74^3>y^2$, giving $z<Q(H)$. Since
$$
 t-(1-y^2)^2\ge (1-y^2)y^2-v_0^2,
$$
we have $t(t-(1-y^2)^2)>v_0^2$, proving $Q(H)<tD$.

Finally (4) says $2cv_0-v_0^2=y^2(2c-1)$. At $y^2/(2c)$ the left-hand quadratic has value $y^2-y^4/(4c^2)<y^2(2c-1)$ since $2c^2<1+c$. Both inputs are below $c$, so $2cv_0>y^2$. Thus $tD<H$, completing (5), impossible with seven low lengths.

## 4. Terminal split

The actual hinges are
$$
                (v,\theta_3),\quad(\theta_3,\theta_4),
                     \quad(\theta_4,\theta_5).
$$
If all four retained turns are selected, the first value is strictly smaller than the other two because $v<x$. Two marks would be missing, contradicting (1). Thus $j=3$, $i=1$, and all hinges are marked. Consequently
$$
                     v=\theta_4,\qquad \theta_3=\theta_5 .
$$
Since $\theta_2=u+v>\theta_4$, the three selected pivots must include both 3 and 5. Either pivot 4 is selected and $v=x$, or pivot 2 is selected and $v<x$.

Take the **actual** subpath
$$
       (V_1,\ldots,V_6)=(P_6,P_5,P_4,P_3,P_2,L).
$$
Its turns are $(x,y,x,y)$ with $y=v\le x$, and it has projections $Y_2=X_5,Y_4=X_3$. Both supports at each of these projections agree with the flank pair of this subpath. Put
$$
 t=(x+y)/2,\quad r=\cos t,\quad s=\sin t,\quad
 a=2D\sin(x/2),\quad b_0=2D\sin(y/2),\quad
 c=1-2ms/b_0,\qquad Q(z)=\sqrt{m^2+cz^2}.
$$
Thus $p=2ab_0r$. By the alternating-circle calculation of 2249 §5.2,
$$
 \begin{aligned}
  V_1V_5&=2ar<1,\quad V_2V_4=b_0,\quad V_2V_6=W:=2b_0r<1,\\
  Y_2Y_4&=c b_0,\quad Y_2V_4=Q(b_0),\quad Y_2V_6=Q(W),\\
  Y_2V_5&=H:=\sqrt{1-cp}.
 \end{aligned}
$$
For clarity, the four-edge chords are low by the cut, and the two even side vectors have length $b_0$ with angle increment $2t$. The three even sites lie on a circle of radius $b_0/(2s)$ with its inward radii at 2 and 4 along their internal bisectors. One can see this by taking the first diameter vector as $D$ in complex coordinates and the following four as $-De^{\mathrm{i}x}, De^{\mathrm{i}(x+y)},-De^{\mathrm{i}(2x+y)},De^{2\mathrm{i}(x+y)}$. Thus the projection factor is $c$ (positive below). The odd sites are equidistant from the same center by the two perpendicular bisectors. Subtracting $Y_2V_3^2=1$ therefore gives $Y_2V_5^2-1=c(V_2V_5^2-V_2V_3^2)=-cp$.

The following bounds cover the slightly larger scale here. Since $4t<\pi$, $r>.70$. Also
$$
 s\le (a+b_0)/(2D)
    <\frac{1/(2r)+p}{2\sqrt{1+p}}
$$
by $b_0\le a<1/(2r)$ and monotonicity of $a+p/(2ra)$ for $a\ge b_0$ at fixed product. The right side increases with $p<.337$. Substitution gives successively $s<.456,\ r>.88,\ s<.40,\ r>.91$. Thus $a<.55$ and
$$
 \frac{m}{b_0}
 =\frac{2ar}{D\cos(x/2)+\sqrt{1-a^2/4}}
 <\frac1{\sqrt{4-a^2}}<.53 .
$$
Hence $c>.57$, $c b_0>m$ and $4cr^2>1$. Moreover $m<2b_0s$: substitute the last ratio and $ar=2D\cos(x/2)s-b_0$ to reduce this to $ms<b_0$. This yields $Q(z)<z$ for $z\ge b_0$. Finally $t\ge\tau$ and
$$
 W^2+p\le p(2r+1)\le (D^2-1)(2+1/D)<1
$$
by $D<1.156$ and monotonicity. These justify seven distinct low lengths:
$$
                m<c b_0<Q(b_0)<b_0<Q(W)<W<H<1 .            \tag{6}
$$

If $y=x$, pivot 4 of the original path is selected, so $Y_3=X_4$ also occurs. The subpath now has a single circumcircle of radius $D/(2\cos(x/2))$, and the adjacent projections give
$$
 Y_2Y_3=cD=(1-m^2)/D> W
$$
since $W^2\le2p<.674$ and $m<1/6$. But $H^2-c^2D^2=(1+c)m^2>0$, inserting an eighth length.

If $y<x$, the original pivot 2 is selected. Its **actual** projection $X_2$ has supports $P_1,P_3$, not $L,P_3$. The ray from $P_2$ toward $L$ makes angle $|x/2-y|$ with the projection ray. Thus $T=LX_2$ satisfies
$$
 T^2=1-4Dm\sin((x-y)/2)\sin(y/2),\qquad
 0<\frac{1-T^2}{p}
  =\frac{m\sin((x-y)/2)}{2Dr\sin(x/2)}
  <\frac{m}{2Dr}<.10<c .
$$
This gives $H<T<1$, again an eighth low length. Neither terminal case assumes that the sibling pair is longer than the minimum or that an unsupported site has any specified neighbor. The contradictions prove the theorem. $\square$

**Reproduction.** With Python 3 and assertions enabled, run

    python3 -IB verify.py | diff -u replay.txt -

The supplementary checker verifies rational margins (cosines by alternating Taylor lower bounds) and independently enumerates weak orders of the split and unsplit turns, imposing only the indicated strict monotonicity, selection and mark tests. The proof itself uses no coordinate search.
