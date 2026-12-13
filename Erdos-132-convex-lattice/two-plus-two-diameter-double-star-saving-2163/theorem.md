# The fourth local saving at a two-plus-two diameter double star

Let $S$ be a set of $n$ distinct planar sites. Its diameter graph has $h\ge4$ nontrivial components, of these types only:

* a single edge, a path on three vertices (a fork), or a path on four vertices (an ordinary hinge);
* a **two-plus-two double star**: two adjacent pivots, each with two additional neighbors, all four pendant.

All adjacencies, cyclic orders and isolated sites are allowed. Let $q\ge1$ count the double stars and $z_0$ the ordinary hinges. Normalize the three largest distinct distances as $D>1>d$ and write $\mu$ for unordered multiplicity. Put
$$
 p=D^2-1,\qquad \sigma=D-1,\qquad \delta=1-d^2,\qquad
 w=\sqrt{D^2-1/4}-\sqrt3/2.
$$

At each double star prune the two inner pendant sites as in §1. Write $S'$ for the retained set and $\ell$ for its cut excess as in [2154 §1](../mixed-fork-hinge-account-2154/theorem.md): for each pair of opposite ordinary gaps carrying cuts (inactive unit pairs), sum the number of components of those cuts on their participating sites minus one.

**Theorem.** Suppose $\delta\le p$, $\mu(1)>n$ and $d$ still occurs in $S'$. Let $k$ count additional independent local savings at the $z_0$ ordinary hinges as specified in §5, possibly zero. Then
$$
                    \mu(1)+\mu(d)\le 2n+z_0-\ell-k .              \tag{1}
$$
Thus these double stars cost **nothing** in the final sum above the two-per-site baseline, not one unit per component. In particular if $z_0\le1$, two of the three largest distances are rare (occur on at most $n$ pairs), without any additional assumptions on $\delta$, $\mu(1)$ or survival of $d$. For this consequence we also use [2081](../high-deficit-arbitrary-diameter-forests-2081/theorem.md), which gives existence of the third distinct length and the high-deficit case for forests.

**Local form.** Let $\Delta_i$ count the lost unit and $d$ pairs at double star $i$. In the reduced account at its retained hinge we can save at least
$$
                         \max(0,\Delta_i-3)                       \tag{2}
$$
from the usual allowance. The loss is at most seven, so the accounting must allow for a fourth saving; no sharpness of this local loss bound is asserted. This is a simultaneous statement in the actual account, with the same mark owners, strip payments and incoming transfers. Local savings at other hinges may still be taken on their own slots and lists as explained in §5. No minimum-distance budget is spent.

We use the following local proofs, not larger-scope assertions about unpruned trees:

* [A: mixed account, 2154](../mixed-fork-hinge-account-2154/theorem.md) and [L: adjacent hinges, 2146](../adjacent-diameter-hinge-account-2146/theorem.md);
* [H: one hinge, 2094](../low-deficit-diameter-single-hinge-2094/theorem.md) and [F: fork panels, 2064](../low-deficit-single-fan-diameter-2064/theorem.md);
* [R: radial bracket, 2133 §2](../two-separated-diameter-hinges-rare-distance-2133/theorem.md) and [P: angular pruning, 2156 §1](../short-sibling-pruning-credit-2156/theorem.md).

## 1. The two deleted leaves

Use the retained path $P-U-Q-V$ and extra spokes $UL,QW$. In the two mate rows the orders are $P,L,Q$ and $U,W,V$. Indeed disjoint diameters cross strictly, so the four terminal leaves are on the same side of $UQ$; order each pair from the central diameter out. In coordinates,
$$
 \begin{aligned}
 Q&=(0,0),\qquad U=(D,0),\\
 L&=D(1-\cos\alpha,\sin\alpha),\qquad P=D(1-\cos A,\sin A),\\
 W&=D(\cos\beta,\sin\beta),\qquad V=D(\cos B,\sin B).
 \end{aligned}
$$
Here $0<\alpha<A$, $0<\beta<B$. Delete $L,W$. The resulting hinge on each component retains its two outer spokes and the central one; all other components stay unchanged. In particular $|S'|=n-2q$ and the diameter persists.

For clarity about the ordering and initial losses, all mates of a pivot have mutual separation less than one by P §1, using a diameter of another component. Thus all four angles are less than $\pi/3$. Write $l=QL$, $x=QP$, $v=UV$. For example
$$
                  LV^2=D^2-2lv\cos((\alpha+B)/2).                \tag{3}
$$
This distance is strictly decreasing in either of its two angles: in the expression $D^2+l^2-2Dl\sin(B+\alpha/2)$ the sine increases strictly, and one may interchange the roles. Therefore $PW,LV<LW\le1$, so $PW,LV\le d$ and $PV<d$. Within this component the only possible unit is $LW$.

For any site $Z$ outside the component the distances to $P,Q$ are at most one. Strict angular convexity on the diameter circle about $U$ (P §1) gives $LZ<1$, and if $LZ=d$, one of $PZ,QZ$ must be one. There is at most one solution of each end test
$$
         PX=1,\ LX=d,\qquad QY=1,\ LY=d,                        \tag{4}
$$
since the paired chord has length less than one and the witness lies within $D$ of the common pivot. Explicitly place one endpoint at zero, the other at $(s,0)$ and the pivot at $(s/2,H)$ with $H>0$. A witness $(u,y)$ at one from zero has squared pivot distance $1+D^2-su-2Hy$, greater than $D^2$ if $y\le0$; the two circle equations fix $u$ and there is at most one positive $y$. The same argument on the other row gives the two tests
$$
          VX'=1,\ WX'=d,\qquad UY'=1,\ WY'=d.                    \tag{5}
$$
These tests use the original sites. A witness cannot be an inner pendant at another component, since it has a unit to this one. The sole possible lost unit per component is consequently $LW$. Hence $\mu_{S'}(1)\ge\mu(1)-q>n-2q$; with $d$ retained we may use A with $z=z_0+q$ hinges and the literal ranks $D,1,d$.

In particular A §1 and H §1 give $D<1.084$, $p<.172$, $x,v<d$ and $A,B<\omega=\arccos(D/2)<\pi/3$. Thus $PL,QL,WV,UW<d$ too. If $e_1,e_2$ count the distinct external losses at $L,W$ and $f$ counts the unit or $d$ pairs among $LW,PW,LV$, then
$$
 \Delta_i=e_1+e_2+f,\qquad e_1,e_2\le2,\qquad f\le3 .
$$
An end witness passing both tests on one row counts only once. The case $f=3$ requires
$$
                         LW=1,\qquad PW=LV=d.                   \tag{6}
$$
Even without assuming $d$ retained, at most six $d$-pairs per component can be lost: the two extreme row chords $PQ,UV$ are strictly below one, so are at most $d$, and each shorter row chord is strictly below $d$; at most two of the three cross pairs equal $d$. Thus $\mu(d)>n$ implies survival since $6q\le n$.

## 2. What the hinge center can save

We recall the accounting interface of L §§2–5 and A §§2–4. At this hinge $PV<d$, so no diagonal is paid. The central allowance is $3+b$, where $b$ counts central singles. The only center costs are possible uses of the two inward slots
$$
  Q\to P:\ QC=1,\ PC=d,\qquad U\to V:\ UZ=1,\ VZ=d
$$
and at most one tie at distance $d$ between the two inner lists. Write $s_1,s_2\in\{0,1\}$ for slot occupancy and $\eta\in\{0,1\}$ for the tie. Each inner list consists of its central singles and, if selected, its seam junction ($J$ at $P,Q$ and $J'$ at $U,V$). In particular a tie without either seam needs at least two central singles.

On the $Q$-unit circle use $C(\theta)=(\cos\theta,\sin\theta)$. Every actual $Q$-unit partner here is within one of $P,U$: the only possible diameter mates of $U$ are $P,L,Q$, none of which is a $Q$-unit partner. Hence it has
$$
           \theta_0=\arcsin(x/2)-A/2\le\theta\le\omega .
$$
This follows from $UC\le1$ and $PC^2=1+x^2-2x\sin(\theta+A/2)\le1$. Both $PC$ and $LC$ decrease strictly throughout this interval, by $A,\alpha<\pi/3$. Such a site has $LC\le d$ by §1, since the other spokes at $Q$ have length $D$. A used inward slot is strictly before the radial direction $\theta=B$: the unit step toward $V$ is internal to $QV$ and sees $P$ strictly within $d$ by $PQ,PV<d$. By L §§1–2 this slot is an ordinary single: no passing charge is possible since $PV<d$, it is not $J$, and the outer junction is beyond the radial direction. The reflected statements hold on the other side.

### The lower range: $\delta\le p-2w^2$

The entire radial bracket $0\le\theta\le B$ satisfies
$$
           1-C(\theta)J'^2\ge(p-\sigma w^2)/D>p-2w^2\ge\delta.
$$
This is R §2: $QJ'\le w$ by the common-mate height formula, the worst position is a bracket end since $QJ'$ bisects the angle, and the strict difference after multiplication by $D$ is $(D+1)(w^2-\sigma^2)>0$. In particular $JJ'<d$, ruling out an inner tie by H §4. The reflected bracket also holds.

Each occupied slot is paid independently. If central its single is included in $b$. Otherwise $B/2<\theta<B$. For any actual position $T$ of the $V$-list, including $J'$ if selected, or the polygon neighbor $N$ after $Q$ when $VN=1$, A §4 and L §5 give $PT\le d$ and the ray order $VP,VQ,VJ',VT$, with the last two possibly coincident. Write $\rho=VC<1$; indeed $VC^2=1+D^2-2D\cos(B-\theta)<1$ since $B<\omega$. Then
$$
 \cos\angle PVT-\cos\angle PVC
       \ \ge\ \frac{(1-\rho)(\rho+d^2-PV^2)}{2\rho\,PV}>0 .
$$
The ray $VC$ is on the $J'$ side of $VQ$ and acute to it. Hence $VT$ precedes $VC$ there and $CT\le CJ'<d$. This is precisely the before-radial panel saving of L §5. If a later outer $Q$-position exists, $C$ is nonlast and has no panel flank, opposite tie, mark or transfer. Otherwise it is the sole outer $Q$-position: any earlier one would see $P$ strictly between $d$ and one. The comparison just proved excludes all opposite ties at $C$ and the ordinary flank to $N$ if $VN=1$; for $VN\le d$ the radial strictness in H §3 excludes that flank. It is unmarked and not a transfer position. Thus in either case the $C$ single allowance may be omitted from this panel, without changing any of its paid positions. This description matters in §4.

Counting actual unused allowances rather than applying the one-saving corollary of L twice, the two sides use distinct singles and disjoint panels. This frees at least **three** units, enough for (2) unless $e_1=e_2=2$ and $f=3$.

### The upper range: $\delta>p-2w^2$

Neither seam is selected. Indeed a selected $J$ would have $LJ\le d$, whereas angular subtraction about $U$ gives
$$
        1-LJ^2=(UJ/D)\,PL\cdot QL<w<p-2w^2<\delta.
$$
Here $UJ\le w$, $PL,QL<1$ and $p-2w^2=w(\sqrt3-w)>w$ since $w<.102$. Reflect for $J'$. In particular $\eta\le b$.

We claim that $Y$ in (4) cannot coexist with an occupied $Q\to P$ slot. In fact $PY\le d$ since the seam is absent; $LC\le d$ as above. Thus $PC\ge PY$ and $LC\le LY$, forcing $C=Y$ by strict monotonicity. Now $YP=YL=d$ gives the ray $UY$ at angle $\psi=(A+\alpha)/2$ from $UQ$ toward $UP$ (the opposite ray gives $YQ>D$). For $\kappa=UY\le1$,
$$
              \kappa^2-2D\kappa\cos\psi+p=0,\qquad
              \delta=YQ^2-YL^2=\kappa xl/D .
$$
The quadratic is negative at both $1$ and $p$ since $\cos\psi>\cos A>D/2$. Thus $\kappa<p$, giving $\delta<p d^2/D$ and hence $\delta<p/(D+p)<p-2w^2$. The last step uses $p^2/(1+p)>2p^2/3>2w^2$. This contradiction proves the claim.

Consequently
$$
              e_1+s_1\le2,\qquad e_2+s_2\le2,                 \tag{7}
$$
and equality in the first requires $X$ present, in the second $X'$ present. The center saves $3+b-s_1-s_2-\eta\ge3-s_1-s_2$. This is enough for (2) since $e_1+e_2+f+s_1+s_2\le6$ unless $f=3$ and both inequalities (7) are equalities.

**Common remainder.** In both ranges, at most one extra saving is needed. Whenever needed, (6) holds and **both** $X,X'$ are present. It suffices to obtain a spare on one of the two panels, in addition to any before-radial single already omitted there.

## 3. The reflected witness excludes an entire seam slot

Assume (6) and both witnesses. Reflect the spelling of the hinge if necessary so $\alpha\ge\beta$. Then
$$
                             2B+\beta+\alpha<\pi.                \tag{8}
$$
Indeed $p=2l\cdot UW\cos((\alpha+\beta)/2)>l\cdot UW\ge UW^2$, so $\beta<\pi/6$. If $\alpha<\pi/6$ use $B<\pi/3$. Otherwise $l>2\sin(\pi/12)>.5$, and (3) gives $lv<p+\delta\le2p<.344$, whence $v<.688<2\sin(\pi/8)$. Thus $B<\pi/4$ and (8) follows.

The two equations $VX'=1,WX'=d$ have a unique solution within distance $D$ of $Q$, by the two-circle argument in §1 on the chord $VW$. Reflecting $L$ in the bisector of $QW,QV$ gives that solution because $LW=1,LV=d$. In particular $QX'=l$. About $Q$ the polar angles of $L$ and $X'$ are $\pi/2-\alpha/2$ and $B+\beta-\pi/2+\alpha/2$, respectively. It follows that
$$
 UX'^2-LV^2=-2Dl\,[\sin(B+\beta+\alpha/2)-\sin(B+\alpha/2)]<0
$$
by (8).

In fact for **every actual** site $T$ with $VT=1$ one has $UT<d$. Such a site cannot be any of the six sites of the double star. Thus $QT\le1$, $WT\le d$ by §1. At $V$ measure the signed angle $t$ from $VQ$ toward $VW$. Then $|t|\le\omega$ by $QT\le1$; the rays $VW,VU$ have respective angles
$$
           \pi/2-(B-\beta)/2,\qquad \pi/2-B/2,
$$
both greater than $\omega$. Distances from a point on this unit arc to $W$ and to $U$ decrease strictly with $t$, since each angular difference stays in $(0,\pi)$. As $WX'=d$, necessarily $t\ge t_{X'}$, and $UT\le UX'<d$. In particular $J'$ is absent and the outer seam slot $V\to U$ is unused, even for a possible polygon witness. The actual unit partner $X'$ survives pruning.

## 4. A panel spare with all shared charges in place

Use the right panel in L §§2–4 and A §§2–3 after the possible reversal in §3. We detail why the absent seam slot really saves an additional unit. This is not inferred just from a decrease in the number of displayed slots.

Use $m_1$ for the number of $V$-singles and $m_2$ for the number of outer $Q$-singles, **after** omitting the allowance at $C$ if already used in §2. The unmodified panel allowance is two plus its original single count. We will fit the remaining charges into $1+m_1+m_2$. Write $M,N$ for the next polygon sites after $V,Q$, with the polygon consisting of active and cut sites. Write $L_1,L_2$ for the ordinary flanks $MT=d,VT=1$ and $NT=d,QT=1$, and $S_0$ for $UT=d,VT=1$. Let $r$ count opposite-list ties including the assigned requests and omissions in L §3. Use $X_o,Z_o$ for the ordinary junctions on the $V,Q$ sides, respectively, not the witness in (4). Thus the basic cost is $L_1+S_0+L_2+r$.

By §3 and the panel inequalities of F §4, H §3 and L §3,
$$
                 S_0=0,\quad L_1\le m_1,\quad L_2\le m_2,\quad
                 L_2+r\le m_2+1 .                              \tag{9}
$$
Indeed $J'$ is absent, and an ordinary $X_o$ sees $M$ at one, not $d$. The $Q$ flank uses only a single. Omitting $C$ does not change the counted lists for these comparisons: in the nonlast case it participates in none of the charges, and in the sole-position case $L_2=r=0$. The inequalities concerning a repeated tie in F §4 use the remaining actual positions, so also hold with the reduced $m_2$.

Here are the additional charges, using the same ownership and transfers as L §§3–4 and A §3.

* **Vacancy with a unit leg (F or S).** Without a mark, (9) suffices. An active $V$ mark empties its list, so $L_1=r=0$ and $L_2\le m_2$ leaves the unit for the mark. No ordinary mark or transfer is needed here.
* **Vacancy without a unit leg (E).** $V$ cannot be marked: it has the surviving partner $X'$, which is inactive since $PV<d$ and the only possible active unit at this jump would be $VN$. Here $X'$ lies on the ordinary $V$-list: any inactive cut endpoint at unit distance from $V$ would require this very jump to be occupied by the arm classification of L §1. In particular $m_1\ge1$ whenever $X_o$ is absent.
  * If this panel owns the mark at $Z_o$, then $X_o$ is absent and $L_1=0$ by suppression. The $m_1$ unit pays the mark. At a mark owned here at $X_o$, L §3 gives $L_2=0$, $r\le m_2$ with the ordinary special/request assignments, so (9) again leaves room. For precision, the leaf-owner exception $m_2=1,r=2$ in that proof uses only the last outer single and the same two tying positions. When $C$ was omitted as nonlast, those positions and assignments remain unchanged, exactly as in [2122 §§3–4](../sharp-separated-diameter-hinges-2122/theorem.md); if omitted as the sole position, $r=0$. A mark owned at the other end is not charged here.
  * Without a junction mark, a marked $Q$-single excludes both junctions and blocks $L_1$, so pays for itself by $m_1\ge1$. A simultaneous marked $V$-single blocks $L_2$, and the $Q$ wing gives $r\le1\le m_2$, paying the second. For a $V$-single mark alone, both junctions are absent and $L_2=0$. If $L_1<m_1$ that spare suffices. Otherwise $m_1=L_1=1$; there is only one actual $V$-position since both its junctions are absent. All opposite ties use a common outer $Q$-position (F §4), so $r\le1$ and $r=0$ if $m_2=0$. Thus $r\le m_2$ also here.
  * A receipt at a $V$-single suppresses $L_1$, with $m_1\ge1$; a receipt at a $Q$-single suppresses $L_2$ and gives $r\le1\le m_2$. The other marks toward this jump are excluded by F §5 and L §4, with the mixed comparison in A §3. The omitted $C$ is never a receiver. No new outgoing demand is needed; in particular the only sending pattern of L §4 requires $S_0$.
* **Occupied jump (O).** Again $V$ has an inactive unit partner, so is not marked. The strict-arm credits cover ordinary marks and any end reciprocal as in F §5 and L §3. If both marks and the reciprocal occur, $L_1=L_2=0$, $r\le1$, $m_1,m_2\ge1$, more than enough for the extra unit not covered by those credits. At saturation $r=0$ (no ordinary $X_o$, and the outer arm to $Q$ is present). Hence $L_1+L_2\le m_1+m_2$ leaves the required half-unit as well.

This proves the extra panel saving. All of (9) and the additional checks charge only the actual surviving lists. In particular, omitting a before-radial allowance is not a new geometric deletion, and cannot introduce a new marking pin.

## 5. Combination and scope

The reduced mixed account A gives $2|S'|+z_0+q-\ell$ before local savings. Sections 2–4 save (2) at each of the named hinges. They use only that hinge's own center and panels, preserving the ordinary and mixed jump rules; no reassignment of a marked junction or extra jump spare is requested. If both ends of a jump save, they use different singles and slots. Dropping an outgoing demand no longer needed can only reduce the charge at the other end. Thus the usual L §5 savings at untouched hinges remain available. More generally the same holds for simultaneous offsets proved there by the actual allowance calculation: a central single used once, or a before-radial single omitted on each of two distinct panels as in §2, never twice on one panel. In particular distinct before-radial savings on both panels of one untouched hinge may both enter $k$ if their individual hypotheses hold and their center fits independently. A payment needed merely to cover an overrun is not an additional saving. When a surviving minimum-scale pair is used to justify another hinge's saving it must still be present in the current calculation; the present proof never spends it.

Restoring the losses gives
$$
 \mu(1)+\mu(d)
 \le 2(n-2q)+z_0+q-\ell-k+
    \sum_{i=1}^q\big(\Delta_i-\max(0,\Delta_i-3)\big)
 \le 2n+z_0-\ell-k .
$$
The proof uses no minimum-distance credit or assumption on the number of pins (isolates without unit partners). It applies afresh after other deletions whenever the displayed component and rank hypotheses hold. In particular, removing pins cannot remove a witness in (4) or (5); the incidence account and any new marks must be evaluated on the current retained set.

If $z_0\le1$, simultaneous $\mu(1),\mu(d)>n$ would preserve $d$ by §1 and contradict (1) when $\delta\le p$, or 2081 when $\delta\ge p$. The diameter itself has at most $n-h$ pairs. This proves the stated rarity consequence, not a theorem for arbitrary forests or for components with a longer spine. $\square$
