# Two rare lengths for every pentagonal diameter core with attached leaves

Let a finite set of $n$ distinct planar points contain a five-cycle of diameters and at least one diameter endpoint outside that cycle. No restriction is imposed on the other sites. Scale the three largest distinct lengths to $D>1>d$ and write $\mu$ for multiplicity on unordered pairs.

**Theorem.** If $\mu(1)>n$, then
$$
                       \mu(1)+\mu(d)\le 2n+1 .
$$
In particular $\mu(d)\le n$. The diameter itself occurs at most $n$ times, so there are two rare lengths. The result includes both regular and nonregular cores, with leaves allowed at arbitrary pivots. It does not claim an unrestricted solution of Erdős #132.

We adapt the active arrays and reflection payment of [2176, active §§2–4](../large-odd-diameter-cycles-with-pendants-2176/active.md). Its large-cycle theorem does not apply. Here the two-step wrap can land at the other endpoint of a loaded arc, core polygon sides may be unit, and the general acute-scan hypothesis $D^2<1+d^2$ is **not** assumed. We give the short-cycle checks explicitly. All distances and inequalities refer to the original set.

## 1. Five bridges

Write $T_i$ in diameter traversal, with indices modulo five. Diameter endpoints are strictly exposed by the diameter disks at their mates; disjoint diameters cross by the strict diagonal-sum inequality. Thus the cycle edges are the diagonals of a strictly convex pentagon. A diameter avoiding the core would cross all five edges, giving a two-coloring by sides of a line. Hence every further diameter is incident to the core.

A new mate of $T_i$ lies on the open short radius-$D$ arc between $T_{i-1}$ and $T_{i+1}$ centered at $T_i$. Indeed the remaining four cycle vertices alternate sides of its diameter, two per side, placing the new point in the polygon gap between these two core mates. For any site other than $T_i$, squared distance along the arc is strictly convex in angle: up to a constant it is a negative multiple of cosine on an acute interval, by the diameter bound at both ends. In particular at every interior position distance is strictly below the larger of the endpoint distances. Thus each new mate is a leaf. The leaves in the gap occur in their arc order.

Let $\ell_i$ count leaves at $T_i$ and $\ell=\sum_i\ell_i>0$. Call $i$ loaded if $\ell_i>0$. The active sites are the five core vertices and the leaves. Hence $\mu(D)=5+\ell\le n$. Put
$$
 \sigma=D-1,\quad p=D^2-1,\quad \delta=1-d^2,\qquad
 \theta_i=\angle T_{i-1}T_iT_{i+1},\quad z_i=2D\sin(\theta_i/2).
$$
Here $z_i=T_{i-1}T_{i+1}\le1$ are the core sides (pair names can denote lengths). In particular $\theta_i\le M=2\arcsin(1/(2D))<\pi/3$.

At $T_i$ use the list from $T_{i-1}$ through the leaves to $T_{i+1}$. For the **bridge** $i,i+1$, take the two lists at these pivots, each starting at the other pivot, omitting the starting site. At offsets $u,v$ from those starting rays the squared cross distance is
$$
             D^2-F(u,v),\qquad
 F(u,v)=8D^2\sin(u/2)\sin(v/2)\cos((u+v)/2).                 \tag{1}
$$
Indeed the positions are $D(\cos u,\sin u)$ and $D(1-\cos v,\sin v)$ after a rigid motion or reflection. The function $F$ increases strictly in either variable, by $\cos(u+v/2)>0$ and reflection. At full angles the distance is $z_{i-2}$.

Any leaf has an end offset at most $M/2$. Taking the full opposite list endpoint on that bridge gives
$$
 p\le F(M/2,M)=2\cos(M/2)-1,\qquad D^6-4D^2+1\le0,\quad D<1.367.
$$
For the last inequality the polynomial is positive and increasing from $1.367$ onward. The five sides cannot all be one, since a regular core has sides $2D\sin(\pi/10)<1$, and equal sides and diagonals imply regularity. Thus the third length exists.

Write $e_0$ for the number of unit core sides. We have $e_0\le2$ as in [2170 §1](../irregular-five-diameter-cycle-rarity-2170/theorem.md). Indeed three maximal angles giving unit sides have indices $0,1,2$ or $0,1,3$ up to symmetry. In the first case the pairs $(2,3),(3,4),(4,0)$ give equal $F$ and force all angles equal. In the second the pair $(0,1)$ already gives $F=p$ at two maximal arguments, again forcing equality throughout. For $e_0=2$ the unit sides must be $z_0,z_1$ up to symmetry: $z_0=z_2=1$ would give $F(\theta_2,\theta_3)=F(\theta_4,\theta_0)=p$, so $\theta_3=\theta_4<\theta_2$ and $F(\theta_3,\theta_4)<p$.

The bridge arrays decrease strictly down each coordinate. Only the first pair can be unit. A unit core side forbids load at both pivots of its bridge. Every active unit is in the arrays: for a leaf its partner must be a diameter mate of one of its list endpoints by strict convexity. No pair is duplicated: the core sides are distinct pairs, and a leaf at $i$ can pair there only with $T_{i\pm2}$ or leaves at $i\pm1$, on the respective bridges. Write $\kappa$ for the number of bridges whose first pair is subunit, and $e$ for those strictly below $d$.

## 2. Junctions and a strict contraction

Call the nonactive sites isolates. There is no unit pair between isolates: in the common unit lens of such a pair each closed half cut by their line has diameter at most one, so every core diameter would have to switch sides. For the half-lens bound put the centers at $(\pm1/2,0)$ and compare the higher point to the farther center. A leaf sees every isolate strictly within one by arc convexity.

Let $K$ be the intersection of the five closed unit disks at the core. For $T=T_i$ put
$$
      U=T_{i-1},\quad V=T_{i+1},\quad P=T_{i-2},\quad Q=T_{i+2}.
$$
The junction $X_i$ in $K$ supported by $U,V$ lies toward $T$ on their perpendicular bisector, at distance
$$
 w_i=TX_i=D\cos(\theta_i/2)-\sqrt{1-D^2\sin^2(\theta_i/2)},
 \qquad \sigma<w_i<2\sigma/\sqrt3 .
$$
Indeed the rationalized denominator is strictly between $(D+1)\sqrt3/2$ and $D+1$. We use the geometric construction of [2170 §3](../irregular-five-diameter-cycle-rarity-2170/theorem.md), before imposing any selection. Its comparison uses only $D<\sqrt3$, the unit upper bound on the five sides and the two diameter mates: $X_i$ is strictly closer than $T$ to every point of $K$ and to the two core neighbors $P,Q$. Thus only $U,V$ are tight there.

Write $C_i$ for the unit circle at $T$ restricted to $K$. The rays to $Q,U,V,P$ occur in this order up to reflection. The connected arc $C_i$ has endpoints $X_{i-1},X_{i+1}$: both are transverse two-circle contacts; all the disk restrictions on the circle are short arcs. Its rays are strictly inside the mate wedge. In fact for any $Z$ at radius $a\le1$ from $T$ with $ZP,ZQ\le a$,
$$
    \angle PTZ\le\arccos(TP/(2a))<\arccos(TP/(2D))=\angle PTU
$$
and the reflected test at $Q$ gives the other side. On this wedge distance to $P$ decreases from the $U$ side toward the $V$ side, giving the stated arc order. The five junctions are therefore all the multiple contacts.

Let $j$ count selected junctions (actual sites), $s_i$ the singles in the relative interior of $C_i$, $s=\sum_i s_i$, and $I$ the other isolates (pins), with $i_* = |I|$. Under unit richness,
$$
 n=5+\ell+j+s+i_*,\quad \mu(1)=5-\kappa+2j+s,\quad
             q:=\mu(1)-n=j-\kappa-\ell-i_*\ge1 .              \tag{2}
$$
Here a selected junction is necessarily an isolate: core sites and leaves all have a diameter mate in the core.

Some $T_i$ with $X_i$ selected is incident to a unit first pair. Indeed among the ten core incidences of the five full bridge pairs at most $2\kappa+2\ell<2j$ are lost by nonunit bridges and replacements of core endpoints by leaves. For its unit partner $Z$, the ray $T_i Z$ lies strictly outside the mate wedge by polygon order, also when $Z$ is a leaf inserted in the adjacent gap. We have $ZX_i<1$ by the junction comparison or leaf convexity. Hence
$$
 \delta\le 1-ZX_i^2<2w_i\cos(\theta_i/2)-w_i^2
       =(p-\sigma w_i^2)/D<(p-\sigma^3)/D=1-(2-D)^2 .
$$
Thus $d>2-D$.

In fact $\operatorname{diam}K<d$. Its maximal distance occurs at two junctions: for a fixed point of $K$ a maximum in an open arc would require the antipode, impossible since all of $K$ is in the open half-plane from that center toward a mate. For two diameter mates the corresponding junctions are strictly closer than $2-D$ by the last calculation of [2170 §3](../irregular-five-diameter-cycle-rarity-2170/theorem.md), which uses only (1) at full arguments, $D<\sqrt3$ and $z_i\le1$. For the other pairs we must allow **both junctions unselected**. Let $T,R$ share a core mate $U$. On its unit circle the angle between their junctions is $\theta_U-\epsilon_T-\epsilon_R$, writing vertex subscripts for indices, where
$$
   \epsilon_T=\arcsin(D\sin(\theta_T/2))-\theta_T/2
            \ge \sigma\sin(\theta_T/2)
            >\frac{\sigma p}{4D\cos(\theta_U/2)} .
$$
The formula follows from the two equal unit radii at the junction; the last bound follows from $p\le F(\theta_T,\theta_U)$ and $2D\sin(\theta_U/2)\le1$. Reflect for $R$. By concavity of sine the junction chord is therefore strictly below
$$
       1/D-\sigma p/(2D)<2-D.
$$
This proves the contraction. No isolate pair contributes at $d$.

## 3. All active pairs at the third length

For a full or first list gap $u$ its spacing $b=2D\sin(u/2)$ satisfies
$$
                        2\sigma/\sqrt3<b\le1.                \tag{3}
$$
Indeed an opposite spacing $z\le1$ gives $p\le F(u,v)<2bz\sqrt{1-z^2/(4D^2)}\le2b\sqrt{1-1/(4D^2)}$. The squared comparison follows from
$$
 3D^2(D+1)^2-16D^2+4=(D-1)(3D^3+9D^2-4D-4)>0 .
$$

Use the corner estimate of [2107 §2](../irregular-odd-diameter-cycle-contact-ledger-2107/theorem.md): if $WV=D$, $X,Y$ lie on the same open side of $WV$, $XV=WY=1$, and $WX,VY$ satisfy (3), then $XY<2-D$. Indeed the displayed coordinate proof there allows the closed upper bound $1$: the separately convex rectangle test has equal upper corner $\sigma+D(2-D)/(2+D)<1$ and at a mixed corner
$$
            1-G^2=\frac{4\sigma^2(5-6\sigma^2)}
                              {(4-D^2)(12D-\sigma^2)}>0
$$
since $D<1.367$. No large-cycle estimate is used.

Suppose a leaf $X$ at $T_i$ sees an active site $Y$ at $d$. One list endpoint, say $W=T_{i+1}$ after reflection, has $WY>d$. If $WY=D$ the pair is already in an array. Otherwise $WY=1$. Put $V=T_{i+2}$.

* A core $Y$ must be $T_{i-2}$ (already in an array) or $T_{i-1}$, the other endpoint of the very list containing $X$. In the latter case $WY$ lies strictly between $WV$ and $WX$ in ray order at $W$, since the new vertices are inserted in the side gap. As $WX<1=WY<WV$, the cosine law gives $XV>XY$, so $XV=1$. Now $WX,VY$ satisfy (3) and $X,Y$ lie on the same side of $WV$, contradicting the corner estimate.
* A leaf $Y$ on the same list cannot have $WY=1$. The remaining lists outside the neighboring arrays are $i+2,i+3$. The first is impossible since its endpoints $W,T_{i+3}$ are both within one of $W$, contradicting strict arc convexity. On list $i+3$ the endpoints are $V,T_{i-1}$. Since $XT_{i-1}<1$, it is at most $d$, so $XV>d$ and $XV=1$. Both leaves lie on the chain from $W$ through $T_{i-1}$ to $V$; their distances to $W,V$ respectively are between their own first and full spacings. Again the corner estimate contradicts $XY=d$.

Thus the arrays exhaust the active $d$-pairs. Besides $\kappa-e$ first pairs, a $d$ entry must be a **second**: it follows a unit first pair, advancing just one coordinate by one. For list $i$ let $E_i=2\ell_i$ minus the number of seconds advancing that list at its two ends. This is zero on an unloaded list and at least $2(\ell_i-1)$ on a loaded one.

## 4. Two slots per arc

At $T=T_i$ use $U,V,P,Q$ as in §2. A tie in this section means a realized distance $d$. Each supported isolate on $C_i$ can be tested against $P$ and $Q$, its two flanks. This suffices for core targets. Indeed
$$
                           ZV<ZP\qquad (Z\in C_i).
$$
It holds at $X_{i-1}$ since the distance to $P$ is one and $V$ is not a support there. At the unit radial step $W$ from $T$ toward $V$ we have
$$
                 UW^2\le\sigma^2+1/D<1,
$$
by $UV\le1$ and $D<1.367$. Hence $WP>D-1=WV$ by $UP=D$. On the intervening arc the same strict comparison holds: in coordinates centered at $T$ it is $2Z\cdot(V-P)>D^2-TP^2>0$, preserved on the short angular interval by positive combinations with coefficient sum at least one. Reflect for $ZU<ZQ$. Thus if $ZV=d$ then $ZP=1$ and the pair is counted via support $P$, whose core neighbor is $V$. At a junction the two adjacent supports have distinct outside neighbors. No pair is counted twice.

For the left flank include also the first leaf $H$ from $T$ on the list at $U$, if loaded. Similarly on the right. Every leaf tie to a supported isolate fits: a list endpoint must be a unit support by strict convexity. If only one end supports, only the first leaf from it can tie, by convexity between that first leaf and the other endpoint. With both endpoints supporting only extreme leaves can tie. Assign each such pair to its appropriate end, choosing one if it could use either.

On $C_i$ let $\varphi$ be measured from $TU$ toward $TV$. For a left target at angular gap $u$ from $T$ on the $U$ list, the loss from one in squared distance is
$$
       4D\sin(u/2)\,[\sin(u/2+\varphi)-D\sin(u/2)].
$$
This increases strictly with $\varphi$. At the common junction $X_{i-1}$ count any assigned leaf tie as **extra**. Elsewhere if $ZH=ZP=d$, count the leaf tie as extra and retain the core tie. Retain all other assigned pairs. At most one extra occurs per flank, and at most one retained tie: after the common junction both targets are subunit, so if either ties, neither can tie farther along. Reflect on the other side.

### Paying extras

For each loaded list $i$ let $f_i$ count its extras on the two ends. We claim $f_i\le E_i$. This is immediate for at least two leaves. For one leaf we give the reflection check of 2176 with **unit full spacing permitted**.

Write the list as $T,H,P$ at $O$ with gaps $u,\Theta-u$; $0<u<\Theta\le M$. An extra at the $T$ end has a site $Z$ satisfying $ZT=1,ZH=d,ZP\in\{1,d\}$. A second advancing this list from the opposite end would supply a site $Y$ with $YP=D,YH=1,YT=d$. They must be reflections across the perpendicular bisector of $TH$. Indeed both are on the same open side of $TH$ as $O$: if $T=(0,0),H=(b,0),O=(b/2,h)$ with $h>0$, a point $(x,y)$ unit from $T$ with $y\le0$ has squared distance $D^2+1-bx-2hy>D^2$ from $O$ since $b<1$. Reflect for a point unit from $H$. Reflection of $Z$ thus gives the unique such $Y$.

Measure angles at $O$ with $T,H,P$ at $0,u,\Theta$. Then $OZ$ has argument $\beta=\Theta/2$ or $(\Theta+u)/2$ according as $ZP=1$ or $d$, by equal radii and $ZT=1<D$. In either case $\beta<\Theta$. Its length is
$$
     \rho=\frac{p}{D\cos\beta+\sqrt{1-D^2\sin^2\beta}}<p .
$$
Indeed the radical exceeds $\sin(\Theta/2)$ since $2D\sin(\Theta/2)\le1$ and $\beta<\Theta$. This exceeds $D(1-\cos\beta)$, excluding the larger quadratic root, and $D\cos\Theta+\sin(\Theta/2)>1$. Reflection gives $OY=\rho$ with angle to $OP$ at most $3\Theta/2$. But
$$
    2D\cos(3\Theta/2)\ge 2p\cos(\Theta/2)/D>p
$$
since $D<\sqrt3$. Thus $YP<D$, a contradiction. Each extra rules out a different opposite-end second, proving the claim.

### The residual inequality

An arc retaining two contacts with no singles must use both junctions, each paying the opposite flank. If the left list at $U$ were loaded, its first leaf would already be within $d$ of $X_{i-1}$ and strictly closer at $X_{i+1}$. Also $PV<1$ since it is not first on that bridge; hence $PX_{i+1}<PV\le d$. Thus the left list is unloaded and $PV=1$. Reflect for the right. Both incident bridges therefore have unit **full** pairs. There is at most one such arc since $e_0\le2$; let $r$ be the actual number.

Altogether at most $5+s+r$ retained pairs occur, since an arc with singles costs at most two. Each $Y\in I$ has $d$-partners only in the core by contraction and strict leaf convexity. Set
$$
 W=\sum_i(E_i-f_i)\ge0,\qquad
 \Delta=\sum_{Y\in I}\max(0,\deg_d(Y)-2),
$$
taking $f_i=0$ at unloaded indices. We obtain
$$
 \begin{aligned}
 \mu(d)&\le\kappa-e+2\ell-W+5+s+r+2i_*+\Delta,\\
 \mu(1)+\mu(d)&\le 2n+r-e-W+\Delta.                         \tag{4}
 \end{aligned}
$$

## 5. Pins and the one exceptional row

If a loaded junction $X_i$ is selected, its distance to a leaf at $T_i$ is subunit and at most $d$. The loss from one in its squared distance is at most $2Dw_i(1-\cos(\theta_i/2))$ by comparison with the arc endpoints. Consequently
$$
 \delta < \frac{\sigma}{D\sqrt3(1+\sqrt3/2)} < .31\sigma/D.
$$
This forces $d>D^3/(2D^2-1)$: for $R=D^3/(2D^2-1)$,
$$
  1-R=\sigma(1+D-D^2)/(2D^2-1)>.18\sigma,\qquad R>.9
$$
by $1<D<1.367$ (the cubic $D^3-1.8D^2+.9$ has positive minimum at $1.2$). A pin at $d$ from two diameter mates would have to give angle $\arccos(D/(2d))>M$ at one of them, contrary to the strict mate wedge of §2 with radius $d$. Any three core sites include diameter mates. Hence $\Delta=0$.

Suppose instead that no loaded junction is selected. Let $g$ count loaded pivots. By (2), $1\le g\le\ell\le4$. Let $a$ count runs of loaded pivots in the cyclic five-word. There are $g+a$ incident bridges, including the wrap. Therefore
$$
    5-\kappa\le g+a+e_0,\qquad j\le5-g,\qquad
                         1\le q\le a+e_0-\ell-i_* .          \tag{5}
$$
If $i_*=0$ there is nothing to prove. Otherwise $a\le\ell$ forces $e_0=2$. Label the unit sides $z_0=z_1=1$. Their bridges $(2,3),(3,4)$ force all load onto $0,1$, so $a=1$. Thus $\ell=i_*=1$, and (2),(5) give $j=4,\kappa=1$, with both bridges at the single loaded pivot unit. Reflect to load $0$.

By [2174 §3](../irregular-five-diameter-cycle-third-rank-2174/theorem.md), or directly from (1) and the two unit sides, $\theta_0=\theta_1=M$, $z_3=D-1/D$, and
$$
 T_2,T_4=(\mp z_3/2,0),\quad T_3=(0,H),\quad
 T_0,T_1=(\mp D/2,y),\qquad H=\sqrt{D^2-z_3^2/4},\quad y=\sqrt{1-1/(4D^2)} .
$$
All heights have the same sign by the side $T_2T_4$. Put $C=\theta_3$ and $b=z_4=z_2=\sqrt{D^2/4+(H-y)^2}$. The leaf offset from $T_4$ at $T_0$ equals $C$, since its bridge gives $F(\text{offset},\theta_4)=p=F(C,\theta_4)$. The other bridge gives
$$
                         F(M-C,M)/D^2=1-D^{-2}.
$$
Thus $1.32<D<1.33$. Indeed the left side decreases strictly while $M>C$, as $M$ decreases and $C=2\arcsin((1-D^{-2})/2)$ increases. At the two rational endpoints the left side is respectively greater than $.443$ and less than $.425$, against right sides below $.427$ and above $.434$. For these evaluations put $a_0=1/(2D)$, $t=(1-D^{-2})/2$, $v=\sqrt{1-t^2}$. The expression is $8a_0(a_0v-yt)((1-2a_0^2)v+2a_0yt)$.

Here $y>.92$, $y<.927$, $0<H-y<.41$, so $b<.782$. The only missing first pair is $T_0T_3$ on bridge $(1,2)$, of length $b$. In contrast $X_4$ is selected and $T_1X_4<1$, so
$$
              d\ge T_1X_4>.79.
$$
Indeed, as in 2174 §4, the angle between $T_4T_1$ and the junction bisector is $\psi-\alpha$ with $\cos\psi=1/(2D)$ and $\sin\alpha=b/(2D)$: the common diameter mate of the unit side is on the farther diagonal ray. Thus $\cos(\psi-\alpha)<.38+.927\cdot.782/2.64<.655$ and $w_4<.382$, giving squared distance above $1+.382^2-2(.382)(.655)>.79^2$. This proves $e=1$.

Finally any four core vertices contain three consecutive in diameter traversal. Such a triple has circumradius at most $D^2/\sqrt{4D^2-1}\le1.33^2/\sqrt{4(1.32)^2-1}<.79$ by the isosceles triangle formula. Thus the single pin has at most three $d$-neighbors, giving $\Delta\le1=e$. This completes the exceptional row.

In all cases $\Delta\le e$. Equation (4) with $r\le1$ proves the theorem. $\square$

The proof is analytic. Run `python3 -IB verify.py` for the [supplementary rational and cyclic checks](verify.py); compare with [replay.txt](replay.txt). The finite checks do not enumerate planar realizations.
