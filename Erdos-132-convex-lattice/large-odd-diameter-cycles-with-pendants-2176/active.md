# Counting the two long ranks in the presence of leaves

Continue with the [theorem and notation](theorem.md).

## 2. The active arrays and the contraction

All active sites are strictly exposed by the diameter disks at their mates. Disjoint diameters cross, by the strict diagonal-sum inequality. Each leaf of $T_i$ is in the **open short arc** centered at $T_i$ between $T_{i-1}$ and $T_{i+1}$. Indeed the remaining path of $h-1$ core vertices alternates sides of the leaf diameter, so the two ends are on opposite sides. The mate rays span at most $\pi/3$, proving the assertion. Along this arc the squared distance from any site $Z\ne T_i$ is strictly convex in angle: up to a constant it is $-2D|ZT_i|\cos t$, and all rays in the arc are acute to $T_iZ$ by the diameter bound at the two ends. In particular the distance to any interior position is strictly below the larger endpoint distance.

At $T_i$ form the ordered list from $T_{i-1}$ through its leaves to $T_{i+1}$. Write $g_i^-,g_i^+$ for the first angular gaps starting from the respective ends, and $H_i^-,H_i^+$ for the respective first sites after the starting site. At an ordinary index both gaps equal $\theta_i$ and $H_i^-=T_{i+1}, H_i^+=T_{i-1}$. At a loaded index $g_i^-+g_i^+\le\theta_i$.

### The interface at $T_iT_{i+1}$

Use the list at $T_i$ starting from $T_{i+1}$ and the list at $T_{i+1}$ starting from $T_i$, omitting both starting sites. Form the array of distances between the two remaining lists. At angular displacements $u,v$ the squared distance is
$$
                         D^2-F(u,v).
$$
This is the same two-ray computation as for a leg: the two lists lie on the same side of $T_iT_{i+1}$. All these lengths are at most one. They decrease strictly along both coordinates.

Only the first pair $H_i^+H_{i+1}^-$ can be unit. Call the interface unit when it is, missing otherwise; $\kappa$ counts missing interfaces, $e$ those strictly below $d$. The first pairs contribute exactly $h-\kappa$ units and $\kappa-e$ pairs at $d$. A further entry at $d$ must be the second entry along just one coordinate, the other still first, and requires a unit first pair. Count this as a **second** on the side of the coordinate advanced. There is at most one second per end of a loaded list and none on an ordinary list. Put
$$
 E_i=2\ell_i-\#\{\text{seconds on the two ends of list }i\},
 \qquad E=\sum_i E_i .
$$
In particular $E_i\ge2(\ell_i-1)$ at a loaded index, and each incidence there of a missing interface uses a different unused place: $E_i$ is at least the number of such incidences **plus** $2(\ell_i-1)$.

The full and first-gap spacings satisfy
$$
       2\sigma/\sqrt3<2D\sin(u/2)<1,\qquad
       u\in\{\theta_i,g_i^-,g_i^+\}.
                                                               \tag{1}
$$
For the strict lower bound use $F(u,v)\ge p$ with an adjacent full or first gap, respectively. For $b=2D\sin(u/2)$ this gives $p<2b\sqrt{1-1/(4D^2)}$ since $z\sqrt{1-z^2/(4D^2)}$ increases up to $z=1$. The squared comparison $(D+1)^2>(16/3)(1-1/(4D^2))$ follows by expansion as in [2107 §2](../irregular-odd-diameter-cycle-contact-ledger-2107/theorem.md).

### Exhaustion of units

All active units are in the arrays. This is already true for core pairs. If one end is a leaf on list $i$, the other end must be a diameter mate of an endpoint of that list by strict convexity, giving exactly one of the two adjacent interfaces. The arrays do not duplicate each other: core pairs are the distinct legs, a leaf can pair there only with a leaf of an adjacent list or the core site $T_{i\pm2}$ on the corresponding side.

Write $K_r$ for the intersection of radius-$r$ disks about the **core**. There are no isolate-isolate unit pairs by the half-lens odd-cycle argument of 2095 §1: every diameter would have to cross the line of the pair. All isolates belong to $K_1$ and their distances to leaves are strictly subunit by convexity. The unit arcs $C_i$ centered at $T_i$ and their junctions $X_i$ are as in 2095 §2: $X_i$ has the two core mates of $T_i$ tight and the arc $C_i$ runs strictly between the mate rays from $X_{i-1}$ to $X_{i+1}$. These conclusions there use only the core geometry and the bound of one on nonmate core distances. In particular the displacement of $X_i$ from $T_i$ toward the midpoint of its mates is
$$
 w(\theta_i),\qquad w(u)=D\cos(u/2)-\sqrt{1-D^2\sin^2(u/2)}
      =\frac{p}{D\cos(u/2)+\sqrt{1-D^2\sin^2(u/2)}} .
$$
Here $\sigma<w(u)<2\sigma/\sqrt3$ for the spacings in (1), since the denominator is greater than $(D+1)\sqrt3/2$. A junction is selected if it belongs to $S$; it must then be an isolate, since a core site has diameter mates and a leaf is distance $D$ from its parent.

Let $j$ count selected junctions, $s_i$ the single-support isolates on $C_i^\circ$, $t=\sum_i s_i$, and $I$ the unsupported isolates. Hence
$$
 q=\mu(1)-n=j-\kappa-\ell-|I|\ge1 .
                                                               \tag{2}
$$
At least one selected $X_i$ has a unit **first pair** incident to its core vertex $T_i$. Indeed of the $2h$ core incidences of the full legs, at most $2\kappa$ disappear through missing interfaces and at most $2\ell$ through replacement of a terminal core site by a leaf. This is less than $2j$.

At such an incidence let $Z$ be the unit partner of $T_i$. It is either the old leg endpoint or a leaf of $T_{i\pm2}$ replacing that endpoint, between it and the nearer mate $T_{i\pm1}$. In either case the ray $T_i Z$ is strictly outside the mate wedge, by hull order. Also $ZX_i<1$: for a core partner use 2095 §2, and for a leaf use convexity against the two core ends of its list. Thus $ZX_i\le d$. With $w=w(\theta_i)$ and $H=D\cos(\theta_i/2)$, the comparison of 2095 (3) gives
$$
    \delta\le1-ZX_i^2<2wH/D-w^2=(p-\sigma w^2)/D
                              <1-(2-D)^2 .
$$
Consequently $d>2-D$ and $\delta<p/D$. The proofs of 2095 §§3–4 now apply to the core disks: they use precisely the core geometry, the nonmate and side bounds and this deficit estimate. In particular $\operatorname{diam}K_1<d$, and at each $d\le r\le1$ the defining circles of $K_r$ have positive arcs with no triple contacts and only consecutive core centers at a junction.

### Exhaustion of active $d$-pairs

For two core sites, only legs are possible by the scan and next-chord comparison of 2107 §2, now that $d>2-D$. For clarity, its local corner test is: for a diameter $WV$, sites $X,Y$ on the same side with $XV=WY=1$ and $WX,VY\in(2\sigma/\sqrt3,1)$ satisfy $XY<2-D$. This follows from the coordinate calculation and rectangle inequality there and does not require that $X,Y$ are core vertices.

Take a leaf $X$ in list $i$ and a further active site $Y$ with $XY=d$. At least one end of list $i$, say $W=T_{i+1}$ after reflection, has $WY>d$. If $WY=D$ the pair is already in the array. If $WY=1$ and $Y$ is a core vertex, the only options are $T_{i-2}$ (already in an array) or $T_{i+4}$. In the latter case set $V=T_{i+2}$. The ray $WY$ lies strictly between $WV$ and $WX$ by active hull order. Since $WX<1=WY<WV$, the cosine law gives $XY<XV$ and $XV=1$. Here $WX$ satisfies (1)'s bounds, being at least the first spacing from $W$ and at most the full spacing. The other side $VY$ is a core spacing. The corner test gives a contradiction.

If $WY=1$ and $Y$ is a leaf of another list, convexity applied to that list forces one of its ends to be a core mate of $W$. Hence its list is $i-1,i+1$ or $i+3$ (list $i$ itself has spread below one). Only the last is not already in an array. In this case the reverse argument forces $VX=1$ for $V=T_{i+2}$: the other end $T_{i+4}$ cannot be unit to $X$ since neither end of list $i$ is its diameter mate. Again $WX,VY$ satisfy the spacing bounds and the two leaves lie on the same side of $WV$, contradicting the corner test. All stated orders follow also by inserting each leaf between its two consecutive core endpoints in polygon order: the arc is outside the chord on the side opposite its parent, and the strict hull order on the circle agrees with the short-arc order.

This proves the active count $\kappa-e+2\ell-E$ at $d$.

## 3. The mixed slots

An unsupported isolate belongs to $K_d$ and is strictly closer than $d$ to every leaf by convexity. Such isolates have zero, one or two $d$-partners, all core, with the two consecutive if there are two. Denote their three classes by $I_0,I_1,I_2$ of sizes $a,b,c$, respectively. Unit-supported isolates form $B$. Thus
$$
 n=h+\ell+j+t+a+b+c,\qquad q=j-\kappa-\ell-a-b-c.
$$

At $T=T_i$ put
$$
 U=T_{i-1},\quad V=T_{i+1},\quad P=T_{i-2},\quad Q=T_{i+2},
 \qquad P'=H_{i-1}^+,\qquad Q'=H_{i+1}^- .
$$
A closed-arc position $Z\in B\cap C_i$ has the following flank candidates for $d$: on the left $P,P'$, and on the right $Q,Q'$. The primed site on each side is the first site from $T$ on the corresponding list, possibly equal to the unprimed site.

For core targets use the scan of [2096 §2](../simple-odd-diameter-cycle-joint-bound-2096/theorem.md) on the core and isolates: its inputs are $D^2<1+d^2$, the core side bounds, the strict mate wedge and $\operatorname{diam}K_1<d$. It assigns each such $d$-contact exactly once to an outside neighbor of a support. A leaf target must be on a list with at least one end a unit support, by strict convexity. When only one end supports, only the first leaf from it can be at $d$: the other end and the first leaf are both within $d$, so all leaves strictly between them are closer. When both ends support, only the first leaf from either end can be at $d$, by the same argument between extreme leaves. Assign such a contact to the corresponding end, breaking the tie arbitrarily if the leaf is the only one. This gives all the mixed contacts without duplicate assignments.

Measure position $\varphi$ on $C_i$ from the ray $TU$ toward $TV$. For a site on list $i-1$ at angular gap $u$ from $T$, the squared loss from one is
$$
 J_{u/2}(\varphi)=4D\sin(u/2)[\sin(u/2+\varphi)-D\sin(u/2)] .
                                                               \tag{3}
$$
This is the cosine law as in [2117 (6)](../three-subunit-legs-odd-diameter-cycle-rarity-2117/theorem.md); for the right list use $\theta_i-\varphi$. For fixed $u$ this increases strictly in the tested displacement. It need not increase in $u$ at fixed displacement.

### Exceptional rows and the reflection payment

Here and below a contact called extra is still counted in $\mu(d)$; it leaves the ordinary arc slots and uses one of the unused active places instead. Describe the left side when $O=U$ is loaded, with $H=P'$ the first leaf, $\Theta=\theta_{i-1}$ and $u=g_{i-1}^+$. Reflect on the right.

* If the common junction $X_{i-1}$ of $T,P$ pays a leaf contact to $H$ assigned to this end, mark the leaf contact extra.
* At a noncommon position, if $ZH=ZP=d$ mark the leaf contact extra and keep the core contact.
* Otherwise keep the assigned contact, if any. In particular we **keep** a far core target $P$ if $ZP=d$ and $ZH<d$.

There is at most one extra per list end by strict monotonicity in (3) for $H$. There is at most one retained contact on this flank. Indeed beyond the common junction both targets have lengths below one, and if either is $d$ neither can give another $d$ later on; equality for both was handled explicitly. A retained contact cannot be at the same-side junction. In particular the same leaf contact is never assigned twice at a common junction.

Let $f_i$ count extras on the two ends of list $i$. If $\ell_i\ge2$, assign these to separate places out of the $2(\ell_i-1)$ which cannot be used by seconds. If $\ell_i=1$, an extra at the $T$ end forces **absence of the second from the $P$ end** of that same list. To prove this, suppose such a second exists. In the list $T,H,P$ the second from $P$ advances $H$ to $T$. Thus its opposite array site $Y$ satisfies
$$
           PY=D,\quad YH=1,\quad YT=d,
 \qquad    ZT=1,\quad ZH=d,\qquad ZP\in\{1,d\},
$$
where $Z$ pays the extra. The point $Y$ must be the reflection of $Z$ across the perpendicular bisector of $TH$. Indeed both lie on the same open side of $TH$ as $O$: with $T=(0,0),H=(b',0),O=(b'/2,H_0)$, $H_0>0$, a point $(x,y)$ unit from $T$ with $y\le0$ has squared distance $D^2+1-b'x-2H_0y>D^2$ from $O$ since $b'<1$, $x\le1$. Reverse $T,H$ for $Y$. Reflection swaps the two radii while preserving this side, and the two circle equations determine at most one point on that side.

Take arguments at $O$ with $T,H,P$ at $0,u,\Theta$. For $ZP=1$, $OZ=w(\Theta)$ and its argument is $\Theta/2$. For $ZP=d$, the equality $ZH=ZP$ puts the argument at $(\Theta+u)/2$ and $OZ=w(\Theta+u)$: the opposite ray is impossible by $ZT=1<D$, and the larger quadratic root exceeds $D$. Indeed with $v\le\Theta$ the positive radical $\sqrt{1-D^2\sin^2 v}$ exceeds $\sin(\Theta/2)$ since $2D\sin(\Theta/2)<1$; this is greater than $D(1-\cos\Theta)$ by the same bound. These arguments also exclude $Z=O$. In either case $OZ<p$, since the denominator defining $w$ is greater than
$$
        D\cos\Theta+\sin(\Theta/2)>1 .
$$
The latter follows from $\cos\Theta=1-2\sin^2(\Theta/2)$. Reflection sends the argument $\beta$ to $u-\beta$, so the smaller angle between $OY$ and $OP$ is at most $3\Theta/2$. But
$$
 2D\cos(3\Theta/2)
 =2D\cos(\Theta/2)(1-4\sin^2(\Theta/2))
 > 2p\cos(\Theta/2)/D > p .
$$
The cosine law now gives $PY<D$, a contradiction. The argument allows equal rays as well. Reflection of the entire reasoning treats an extra at the opposite end, which therefore uses a **different** missing second even if the two extras involve the same leaf. Only the list being charged owns that place, never its neighboring list.

Consequently
$$
                 W_i=E_i-f_i\ge0,\qquad W=\sum_i W_i.
$$
At $C_i$ let $c_i$ count retained contacts and put
$$
 v_i=c_i-s_i,\qquad \mathcal R=\{i:v_i=2\},\quad r=|\mathcal R|,
 \qquad L=\sum_i(1-v_i)_+ .
$$
We have $c_i\le2$ and $\sum c_i=h+t+r-L$. The exact count of all $d$-pairs is
$$
 \mu(d)=\kappa-e+2\ell-W+\sum_i c_i+b+2c .
$$
Indeed the extras were added back by subtracting $W$ rather than $E$. Using (2) gives
$$
                   r\ge L+e+W+2a+b+q+1 .                    \tag{4}
$$

## 4. Value two and the exclusion of loaded junctions

For $i\in\mathcal R$ there are no singles, both endpoints of $C_i$ must be selected, and both retained contacts are at opposite endpoints. Neither neighbor can be loaded. For example, were $U$ loaded, the first leaf is already within $d$ at $X_{i-1}$ so strictly closer at $X_{i+1}$. Also $PV<1$ since $P$ is not first on that interface, and $PX_{i+1}<PV$ by 2095 §2. Neither target can pay. The right side reflects. Similarly $T_i$ cannot be loaded: then each full leg on these flanks is subunit. Thus all three indices are ordinary and both incident interfaces are unit.

Here are the opposite-end comparisons we use also outside $\mathcal R$. At an ordinary $i$, the left effective target $P'$ gives
$$
 P'X_{i+1}=\Phi(\theta_{i+1},g_{i-1}^+)
 \quad\text{if }P'V=1,\qquad P'X_{i+1}<d
 \quad\text{if }P'V<1 .
$$
Indeed in the second case $X_{i+1}$ is strictly closer to $P'$ than $V$ is, by 2095 §2 for a core target and by the same projection for a leaf seeing the two supporting centers within one. The formula in the first case is [2107 (4)](../irregular-odd-diameter-cycle-contact-ledger-2107/theorem.md), unchanged since $TP'$ is the effective spacing, $P'$ is on the same side as $P$ of $TV$, and $X_{i+1}$ uses the **full** neighbor angle. Explicitly
$$
 \Phi(A,B)^2=1+w(A)^2-2w(A)\cos(A/2+\psi_B),\qquad
 \cos\psi_B=\frac{D^2+1-4D^2\sin^2(B/2)}{2D}.
$$
This positive length increases strictly in both arguments on (1) by the derivative proof of 2107 §3. A far unprimed target beyond a leaf always gives a strict sub-$d$ length at the opposite endpoint by the same core comparison. All these statements reflect.

In particular at an index in $\mathcal R$ the two neighbors have the same angle by strict increase of $F$. The pair of angles $\lambda,\tau$ is the same for every such index by strict increase of $\Phi$ and $F$:
$$
  (\theta_{i-1},\theta_i,\theta_{i+1})=(\lambda,\tau,\lambda),\qquad
  F(\lambda,\tau)=p,\quad d=\Phi(\lambda,\lambda).
                                                               \tag{5}
$$
The indices $i+1$ for $i\in\mathcal R$ are reserved; they are distinct and have selected junctions. There are at least **three distinct ordinary indices** of angle $\lambda$: the union of the left and right neighbor sets has size at least $r+1$, since otherwise $\mathcal R$ would be invariant under the two-step cyclic shift, impossible on an odd cycle with a loaded index. Here $r\ge2$ by (4). These are distinct sites, not claims about distinct angle values.

### A bound for every loaded angle

Fix any loaded angle $\Theta$ and set $x=\Theta/2$. We claim
$$
                           \rho:=\delta/p>\sin x .            \tag{6}
$$
Besides this angle and three indices of angle $\lambda$, at least nine further angles each exceed $\sigma$ by (1) and $D<1.062$. Thus $3\lambda/2<\pi/2-x-4.5\sigma$. By [2117 (8)](../three-subunit-legs-odd-diameter-cycle-rarity-2117/theorem.md),
$$
 \psi_\lambda-\lambda\le
 \frac{2(\sqrt D-1)\sin(\lambda/2)}
      {\sqrt{1-D^2\sin^2(\lambda/2)}}<\sigma/\sqrt3 ,
$$
directly from $\sin(\psi_\lambda/2)\le\sqrt D\sin(\lambda/2)$. It follows that
$\cos(\lambda/2+\psi_\lambda)>\sin(x+3\sigma)>\sin x+2\sigma$:
use $x+3\sigma<.71$ and the derivative of sine. Formula (5) gives
$$
 \rho=\frac{2\cos(\lambda/2+\psi_\lambda)-w(\lambda)}
           {D\cos(\lambda/2)+\sqrt{1-D^2\sin^2(\lambda/2)}}
      >\frac{\sin x+(2-1/\sqrt3)\sigma}{D}>\sin x .
$$

A selected junction at this loaded index would see every leaf strictly below one, hence at most $d$. But for any leaf its squared loss from one is at most $2D w(\Theta)(1-\cos x)$ by the cosine law about the parent. Dividing by $p$ this is below $2(1-\cos x)<\sin x$, since $w(\Theta)<p/D$ by its denominator and $0<x<\pi/6$. This contradicts (6). **No loaded junction is selected.**

### A residual credit whenever the far core target pays

Suppose a far core contact $ZP=d$ on a loaded list has $ZH\le d$ in the notation of §3, including the possible extra row. Put $x=\Theta/2,\ y=u/2$. Then
$$
 \rho\le
 B(x,y):=\frac{4D\sin x\sin y}
 {D\cos(x+y)+\sqrt{1-D^2\sin^2(x+y)}}< d^2/D .             \tag{7}
$$
Indeed (3) gives $J_y(\varphi)\ge J_x(\varphi)=\delta$. Subtracting,
$$
 J_x(\varphi)-J_y(\varphi)
 =4D\sin(x-y)[\sin(x+y+\varphi)-D\sin(x+y)] .
$$
The second root $\pi-\arcsin(D\sin(x+y))-(x+y)$ is above $\pi/3$, since $D\sin(x+y)<D\sin(2x)<\cos x$ and $y<\pi/6$. Hence $\varphi$ is at most the first root. At that root $J_x$ equals $4D w(2x+2y)\sin x\sin y$ by expansion. This gives the upper bound since the first root is below $\pi/2-x$. The denominator in (7) exceeds one by §3 and $2D\sin x\le d$, proving the strict comparison.

By (6) this forces $y>.312$. In fact for $y\le.312$, $x+y<.836$, $4\sin y<1.23$ whereas
$\cos(x+y)+\sqrt{D^{-2}-\sin^2(x+y)}>.669+\sqrt{.886-.743^2}>1.24$.
The elementary bounds follow from the alternating sine and cosine series through degrees five and six, respectively. Thus at most one end of a loaded list can have a far core contact: two would require $\Theta>4(.312)>\pi/3$.

For a single leaf this same end cannot have an active second either. Otherwise for some opposing effective gap $g$,
$$
 F(2y,g)=p,\qquad F(2x,g)=p+\delta,\qquad
 \frac{\rho}{\sin x}
 =(\cot y-\cot x)\frac{\cos(x+y+g/2)}{\cos(y+g/2)}
 \le(\cot y-\cot x)\frac{\cos(x+y)}{\cos y}<1.
$$
The identity is the difference of sines. The last expression decreases in $y$ and increases in $x$ on $.312\le y\le x\le\pi/6$. For the latter derivative its sign is that of
$\csc^2x\cos(x+y)-(\cot y-\cot x)\sin(x+y)>0$, since the first term is at least two and $\cot(.312)-\sqrt3<1.374$. At $x=\pi/6,y=.312$ the product is below $1.374(.867-.161)<1$, using $\tan(.312)>.312+.312^3/3>.322$. This contradicts (6).

We conclude that **any list with a far core contact has $W_i\ge1$**. For a single leaf it misses the same-end second and the only possible extra uses the opposite end. For two or more leaves, $E_i\ge2$ and at most one extra remains. There are no other extras since loaded junctions are absent. In particular any loaded list with $W_i=0$ has just one leaf, no far substitution, no extras, two unit interfaces and both its second entries at $d$.

[Continue to the alternating level.](level.md)
