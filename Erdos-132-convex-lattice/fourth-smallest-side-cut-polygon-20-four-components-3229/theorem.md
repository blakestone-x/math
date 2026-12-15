# Fourth-smallest sides in the 20-site weak cut polygon with four components (3229)

Let $S$ have $n=25$ or $26$ distinct planar sites. Normalize the largest three distances to $D>1>d$, and write the smallest four actual lengths as $m,\ell,\tau,\kappa$. A length is rare if at most $n$ original unordered pairs attain it. Let $A$ be the original diameter endpoints, $C$ the endpoints of actual unit pairs between diameter isolates (cuts), and $H$ the original polygon on $A\cup C$.

**Theorem.** Suppose $m\ge\sqrt{D^2-1/4}-\sqrt3/2$, $|A|+|C|=20$, there is a real cut and a vacant original component jump, and there are exactly four edge-bearing diameter components, one with retained path order at least eight. Retention suppresses strictly intermediate original fan leaves in the description only. If an original active–active polygon side equals $\kappa$, then two distinct distances are rare.

The proof is for four components only. It does not use the separate third- or six-component result, the 20-site rank-two certificate, or an unrestricted cut theorem.

## 1. Genuine full strips and switch constraints

Suppose failure. [2199][forest] gives the diameter forest and $\delta=1-d^2<p=D^2-1$. [3200][population] gives twelve actual lengths $\lambda_1=m<\lambda_2=\ell<\lambda_3=\tau<\lambda_4=\kappa<\cdots<\lambda_{10}=d<\lambda_{11}=1<\lambda_{12}=D$, no actual selected seam, and $h+q\le7$ since cut equality eight requires 22 sites. Here $h=4$ and $q$ counts genuinely occupied jumps.

An original cut's open arc has at most ten vertices by [2444 §1][arc], the two counts sum to 18, and a side inside a 9- or 10-vertex arc has rank at most three or two respectively, by strict nesting. Hence every cut has 8 and 10 open sites, with each $\kappa$ side in the common short open arc. Every forward span is 9 or 11. Two mates at one cut endpoint would have to be both such spans, and their two long 10-open arcs, positions $1,\ldots,10$ and $10,\ldots,19$ from that endpoint, cover every original active–active side, forcing rank at most two. Thus the cuts match.

In a 10-open arc each span-$k$ chord has rank $k$ or $k+1$. If all are lower-rank its original consecutive $m$ sides and $\ell$ two-step chords give an equal-turn circular arc with half-step $\alpha<\pi/17$ from strict growth of its eighth and ninth spans and one traversal. This contradicts the rich-minimum bound $\ell/m\le2\cos(\pi/12)$ from [1319][gap]. Its full open span is $d$, and both genuine endpoint extensions are unit: for a cut $UV$ and long arc $X_1,\ldots,X_{10}$ the strict diagonal sum in cyclic order $U,X_1,X_{10},V$ gives $UX_{10}+X_1V>UV+X_1X_{10}$, and similarly at the other end, with both cut endpoints isolates. Consecutive matching cells at one jump would translate by one physical position in both original advancing lists [1960 §1][cuts]. The first cut would then have a cut vertex as the first site of its actual long arc, incompatible with the forced extension in a matching. Thus exactly one cut per occupied jump, $c=2q$.

In the 8-open short arc every original chord containing a genuine $\kappa$ side, but not both cut endpoints, has rank $k+3$ for span $k$. Its rank-four start and its extension to one endpoint at span eight (at most unit) squeeze the rank by strict comparisons. Extending comparisons involving exactly one endpoint is strict because each farther site's mate is within the opposite open arc: no interior cut site is another mate of the reference endpoint in a matching. The short-open span seven is thus $d$ and both original short extensions are unit. Together the four actual arms are now unit and both actual same-shore extremal chords at this cut are $d$.

At any such terminal let $A$ be the long active, $B$ the short active, $AB=D$; cut site $U$ is near $A$ and its actual mate $V$ near $B$. The two original terminal diameters $D$ and the two crossed extremal chords $d$ fix the short–long mirror pairs across the perpendicular bisector of one terminal base, by same-side intersections with the two prescribed radii $d,D$. The genuine unit arms put $U,V$ on this very bisector, so their connecting line is the reflection axis. This is the local reflected-strip argument of [3214 §4][matching21], with the two original filled shores checked here (no population result at order 21 imported). Write $a=UA,b=VB$; both are $m$ or $\ell$ by the true ten-step long-side endpoint prefix and reflection. Thus
\[
 p=2ab\cos(\arcsin(a/2)-\arcsin(b/2)),\qquad
 \delta=2ab\cos(\arcsin(a/2)+\arcsin(b/2)),\qquad
 p-\delta=a^2b^2.                                                 \tag{1}
\]
In particular $p\ge2m^2$ by the increasing completed-arm formula
$p=a^2b^2/2+2ab\sqrt{1-a^2/4}\sqrt{1-b^2/4}$ [3207 §2][vacancy].
Also $p\le2ab\le2\ell^2$, and $ab<2p/3$ by the two square root factors above $\sqrt3/2$, so $\delta>2p/3$ using $p\le1/3$. The actual two-junction comparison of [3202][smalloutside] gives at most one ordinary double per vacancy.

The original unit ledger [1960][cuts] with $q$ actual matching cuts, all arms filled, gives
\[
       1\le j+q-\beta-u-b_{\rm def}-i,\quad j\le4-q,\quad
       \beta+u+b_{\rm def}+i\le3 .                                \tag{2}
\]
Here $j$ is the original double count, $\beta$ the number of multiedge trees, $u$ original omitted fan leaves, $b_{\rm def}$ original missing active switches and vacant legs, and $i$ pins. The actual active count is $20-2q\ge R+8+\beta+u-3$. The reference short and long original active counts are $9-q$ and $11-q$, since each other disjoint crossing cut has one endpoint per shore.

Six induced original diameter edges are present (three in the retained path, one each in the three other components); projective head exchange gives $p/D^2\le\sin^2(\pi/12)<.067$. In particular $D<21/20$ and $m/D<.184$ by (1). A real mark exists since $R-3\ge5$ and (2) permits at most two active deficits. Its sides $x,y$ lie on opposite shores and satisfy
\[
        p=2xyv,\qquad v=\cos\bigl(\arcsin(x/(2D))+\arcsin(y/(2D))\bigr)>1/2 .
                                                                    \tag{3}
\]
No true switch side exceeds $\kappa$. The gap bound [1319][gap] applied at the first three rich ranks gives $\ell/m<1.933,\ \tau/m<3.733,\ \kappa/m<37/5$. For side ratio $t$ sine addition gives $v(1-v^2)\le(t+2+t^{-1})p/(8D^2)$. First this is below $.08$ so $v>.95$; then $p\le2\ell^2$ yields $t\le(\ell/m)^2/v<4$ and hence $v>.97$ by the same concavity check. A $\kappa$ mark would give $p>\kappa\ell$, impossible at any real vacancy by Ptolemy (its long base is at most $\ell$). Thus **no actual switch uses $\kappa$**. If any actual switch uses $\tau$, its value by (3) is $p>\tau\ell$. Consequently every vacancy has a $\kappa$ short base in that case.

If all genuine switches are of first-two side type, then $\ell/m<100/97$. To justify the pressure even for the current H20, compare a cut and a mark on the same possible type $x,y\in\{m,\ell\}$. Its cut angle difference satisfies
\[
 |\arcsin(x/2)-\arcsin(y/2)|\le |x-y|/\sqrt3
 <(x+y)/(3\sqrt3) < \arcsin(x/(2D))+\arcsin(y/(2D)).
\]
Hence for identical type the cut expression in (1) exceeds the mark expression (3). The cut expression is strictly increasing in both sides, and the unordered tier list of products $m^2,m\ell,\ell^2$ is coordinatewise ordered. Thus it must use a strictly lower product type than the genuine mark; (1) and (3) give $\ell/m\le xy/(ab)\le1/v<100/97$. Then [1319][gap] also gives $\tau/m<200/97$.

## 2. Actual terminal charts, including a sole forced exit

Fix an actual occupied terminal $AB=D$, with $B$ short, $A$ long, actual cut source $U$ unit to $B$ and near $A$ at distance $a$. Let $X$ be the next short-side site past $B$ and put $z=BX$. The cut source and $X$ lie on the same strict geometric side of $AB$: from $B$ along its short block the cyclic order meets $X$ and then $U$ before $A$, or the reverse order at the other terminal. In coordinates $A=(0,0),B=(D,0)$,
\[
 U=(a r_a,a\sqrt{1-r_a^2}),\qquad
 X=(D-z r,z\sqrt{1-r^2}),\quad
 r_a=(p+a^2)/(2Da),\quad r=(D^2+z^2-AX^2)/(2Dz),
\]
with the positive side chosen. For $AX\le1$ this gives the **same-side reciprocal upper comparison**
\[
 UX^2=AX^2-p-2az\{\sqrt{1-r_a^2}\sqrt{1-r^2}-r_a r\}<d^2
               \quad\hbox{if } r_a^2+r^2<1.                     \tag{4}
\]
All actual near cut sides satisfy $r_a\le (b+a/2)/D<.45$: equation (1) gives $p>(3/2)ab$, and $\max(a,b)^2/D^2<(2/3)(.067)(1.933)<.09$. Moreover $\ell/D<9/25$ and $\ell<.378<\sin(\pi/8)$ from $m/D<.184,D<21/20$.

**Bare exit, without assuming a marked leg.** If $B$ is a true bare endpoint, the next short vertex $X$ is across a genuine vacancy, with opposite base $AY\le\ell$ where $XY=D$. In coordinates $B=(0,0),X=(z,0)$, subtraction from $BY\le1$ gives $Y_x\le(z^2-p)/(2z)$; hence $A_x\le Y_x+\ell$ and $r\le z/(2D)+\ell/D<.86$. Since $r_a<.45$, (4) applies even if $AX$ is the missing leg.

**Ordinary leaf and fork exit.** At a long terminal leaf $A$ of a nonbare path, if the actual first switch $AX$ is marked, then $z$ is one of its two real fan sides and at most $\tau$, the other being long and at most $\ell$. Hence $r=(p+z^2)/(2Dz)\le\ell/D+z/(2D)<.704<1/\sqrt2$, proving (4). If the actual first switch uses the one intermediate hidden long mate $M$ instead of $A$, this comparison still applies by rotating $X$ to a virtual point, as detailed next.

For a short-centered true star with one or two **long** extreme mates after $A$ in its opposite long row, let $A'$ be the far true terminal mate, and suppose the genuine other-vacancy leg $A'X=1$ is marked. This star may have one actual hidden long mate. Set $B$ as origin and $BA$ horizontal; $A'$ lies on the opposite strict side of $BA$ from $U,X$, at angle $-\phi$, because its actual position is beyond $A$ in the opposite row. Every actual successive long fan side is at most $\ell$, so with at most one hidden (two fan steps), $\phi<\pi/4$. The same construction uses $M$ instead of $A'$ in the preceding hidden-leaf picture, with one fan step and the present real mark $MX=1$. Write $\theta_0=\arccos((p+z^2)/(2Dz))$ and $\psi=\arg(BU)$. Then $\arg(BX)=\theta_0-\phi$, in the actual positive sector by the near-side order and the cosine equality. At a star's vacancy Ptolemy gives $p\le z\ell$, so its cosine is below $.68$; for the hidden-leaf mark the preceding $.704$ bound applies since its other marked side is long $\le\ell$ and $z\le\tau$. Hence $\theta_0>\pi/4$ and $\psi<\pi/8$ (the actual unit point $U$ sees the nearby $A$ within $\ell<\sin(\pi/8)$ and has positive horizontal coordinate). In particular
\[
                  |\theta_0-\phi-\psi|<\theta_0-\psi .
\]
Rotate \(X\) on its radius-$z$ circle up to angle $\theta_0$. The virtual point $X_0$ lies strictly farther from $U$ and $AX_0=1$, so the corresponding true-coordinate comparison (4) proves $UX<UX_0<d$. This uses the actual switch/leg to $M$ or $A'$; it never declares $AX$ an original unit.

**Pivot exit with $z\le\ell$.** If $A$ is the true long-side terminal pivot and $X$ a second true diameter mate of $A$, the proposed $d$ exit forces
\[
         \delta_{\rm exit}=2az\cos\bigl(\arcsin r_a+\arcsin(z/(2D))\bigr)
                         =\delta.                                \tag{5}
\]
This follows by subtracting $UB^2=1$ from the squared length to the same-side point $X=(D-z^2/(2D),z\sqrt{1-z^2/(4D^2)})$. For fixed $a$ the expression increases with $z\le\ell$: its first derivative, after the positive cosine factor is removed, is $1-\frac{z}{\sqrt{4D^2-z^2}}\tan(\arcsin r_a+\arcsin(z/(2D)))>0$. For example the first fraction is below $1/\sqrt3$ and the angle sum below $\pi/3$ by $r_a<.45$ and $z/(2D)<.18$. At $z=b$ the angle is strictly greater than the strip angle in (1). Indeed with $\sigma=D-1$,
\[
 \arcsin r_a-\arcsin(a/2)
   \ge \frac{\sigma(D+1-a^2)}{2Da}
   > \frac{\sigma b}{\sqrt3D}
   \ge \arcsin(b/2)-\arcsin(b/(2D))
\]
using $a,b<1/2$. Hence $z>b$, forcing $z=\ell,b=m$ if $z\le\ell$.

We now show this last alternative is impossible in either of the following actual mark regimes: **(i)** all marks use first-two sides, or **(ii)** this terminal's true switch is marked and one of its actual sides is $z=\ell$. In regime (ii), the other side $z'$ is $m$, $\ell$ or $\tau$ (no $\kappa$ switch).
- If there is an actual mixed $m,\ell$ mark, apply the identical-type comparison of §1 to this very mark, whether or not other marks have larger side types. Its cut has lower tier $m,m$, so $a=b=m$ and $p=2m^2$. Put $\alpha=\arcsin(m/(2D))$, $\eta=\arcsin(\ell/(2D))$, $\rho=\arcsin r_m$. Then $\rho-\alpha\ge p/(2Dm)$ and $\sin(\alpha+\eta)\ge\sin2\alpha>(9/10)m/D$. Integrating sine between the two actual acute sums gives $p-\delta_{\rm exit}>(9/10)p m\ell/D^2>m^4=p-\delta$.
- Otherwise (i) contains an $\ell,\ell$ mark (not $m,m$ by $p\ge2m^2$), and (ii) has $z'\ge\ell$. The switch expression in (3) is coordinatewise increasing for positive sides below one; its first derivative has the same positivity reason as in (5) with the two switch half-angles each below $\pi/6$. Hence in both cases $p\ge p_0=2y-y^2/D^2$ for $y=\ell^2$, holding the actual $D$ fixed. In particular $p>y$. Thus $r_a$ decreases for $a\le\ell$, so (5) is at most its value with $a=\ell$. For $\gamma=\arcsin(\ell/(2D))$, even at $p=p_0$ that $r_\ell$ is $\sin(3\gamma)$, with $3\gamma<\pi/2$; actual $r_\ell$ is no smaller. Consequently
\[
        p-\delta_{\rm exit}\ \ge\ p_0-2y\cos(4\gamma)
                =y^2(3-y/D^2)/D^2>y^2\ge p-\delta .
\]
Both regimes contradict (5).

**A sole forced exit.** In the proof below, when there is only one guaranteed rank-ten short exit at a sole cut, the only $\kappa$ side is at the opposite boundary of that open short arc. Then the target's own next short side has $z\le\tau$. Not all vacancies have a $\kappa$ side (there are at least three vacancies and the anchor is unique), so all genuine marks are first-two by §1, and $p\le\tau\ell$ from a vacancy without $\kappa$. Now $\ell/m<100/97$ and $\tau/m<200/97$. A pivot exit with $z\le\ell$ is excluded by (i); if $z=\tau$, (5) gives $\delta_{\rm exit}>\tau\ell\ge p$ since its sum of angles is below $\pi/4$ by $r_a\le(3/2)\ell/D$ and $z/(2D)<.19$. Thus a pivot cannot have the sole forced exit.

For completeness even missing flags cannot rescue a leaf or short-centered-star sole exit. At a long terminal leaf $A$ and the next short-site $X$ inside its component, the inward true mate $P$ of short $B$ is also a diameter mate of $X$. There are at most $u$ intermediate long fan mates between $A,P$, so $AP\le(u+1)\ell$ and projection of the ray $BX$ onto $BP$ gives exactly $z/(2D)$. Thus $r\le z/(2D)+(u+1)\ell/D$. If $B$ is the only short site of its original nonbare component, it is a short-centered star and $X$ is across the next true vacancy. Relative to the star's other true extreme $A'$ the ordinary-base projection from the bare calculation gives at most $z/(2D)+\ell/D$, whether or not the real crossed leg is marked. Replacing $BA'$ by $BA$ costs at most $AA'/D\le(u+1)\ell/D$, hence $r\le z/(2D)+(u+2)\ell/D$. In either case $AX\le1$ (terminal $A$ is a true leaf with its only diameter to $B$), $z\le\tau<2\ell$, and $u\le2$ by (2). Therefore $r<5\ell/D,\ r_a\le(3/2)\ell/D$ and
\[
           r^2+r_a^2<(25+9/4)(100\cdot.184/97)^2<1 .
\]
Formula (4) rules out that sole true exit. These projection bounds use the actual common diameter mate or actual ordinary opposite base and do not assign a virtual mark.

## 3. One occupied jump

Here $a=|A|=18$ and the short and long original active counts are 8 and 10. Label its cut endpoints 0 and 9 so the two actual short exit intervals are $[0,7]$ and $[2,9]$. At least one contains a $\kappa$ side, and if only one does, $\kappa$ occurs just at the opposite boundary side as specified in §2. Both genuine exits have span seven and thus rank ten whenever they contain such a side. A sole forced exit is already excluded, so consider two forced exits.

If the occupied jump touches any bare, its actual short exit is impossible. Otherwise its ends are two distinct nonbare components, hence $\beta\ge2$. When $\beta=2,u=0$, the two true nonbare path orders sum to 14, and they are both odd with one extra active on the long shore each (the total active imbalance is two and bares are balanced). Thus the long path end next to the cut has a true leaf $A$ on the long side. Its next short exit $X$ lies within the long path and has its actual common mate $P$ with $B$. With no hidden mate $AP\le\ell$, even if the first switch is missing. The leaf projection used in §2 gives $r\le z/(2D)+\ell/D<.86$, $r_a<.45$, so (4) excludes it without counting that switch as unit.

In the remaining cases, $\beta=2,u=1$ or $\beta=3,u=0$ (by (2)), and all real active flags are present. If $u=1$, it is on the long shore: two retained paths contribute at most two to a positive imbalance, and since their retained total is odd they can contribute at most one. Their actual imbalance is two, so the retained imbalance is one and the hidden original site is long. One retained path is odd long-heavy and the other even balanced. For $\beta=3,u=0$ the retained order total is 16; to contribute imbalance two, exactly two are odd long-heavy and one is even balanced. Thus at most one of the two occupied ends can be at a component not of the odd long-heavy type. At the other end an odd long-heavy path has its true terminal leaf $A$ on the long shore, because all diameter edges alternate across the cut and hidden long sites are intermediate leaves, not terminal cells. If its short block has another site, its real first switch is present, either at $A$ or at the sole genuine hidden long mate as in §2. If its short block has only one site, it is a true short-centered star (the retained path is $P_3$), with at most one genuine hidden mate; its relevant next-vacancy leg is present. The corresponding leaf or star calculation of §2 excludes the actual exit. This finishes the one-cut, one-occupied case without a deficit substitution in the terminal geometry.

## 4. Two occupied jumps: actual cyclic placements

Three occupied jumps are impossible: $c=6$ would force $a=14$, hence precisely a true $P_8$ and three bares by (2) and the population bound. The active counts would be 7 and 7 across any cut, and with the two other crossing cuts this gives 9 and 9, not 8/10. For $q=2$ we have $a=16$, short/long counts $7,9$, and the only original retained possibilities are
\[
\begin{array}{c|c|l}
 \beta&u&\text{retained nonbare paths, and hidden positions if any}\\\hline
 1&1\text{ or }2&P_9 \text{ or }P_8,\ \text{all hidden long}\\
 2&0&P_9+P_3,\ \text{both odd long-heavy}\\
 2&1&P_8+P_3,\ \text{one hidden long}\\
 3&0&P_8+P_3+P_3,\ \text{both }P_3\text{ short-centered}.
\end{array}
\]
Indeed $R$ plus the other nonbare retained orders plus $2(4-\beta)+u=16$, with retained alternation across the cut and the long population exceeding the short by two. If $\beta=2,u=1$, a hidden on the short side could not increase the imbalance: the total retained order is odd and the two retained paths have maximum imbalance one. The other entries follow in the same way, in particular $\beta=1$ needs one or two hidden on its long side to give its original sizes $4,6$. All accompanying components are original bare edges. If $\beta=2,u=1$ or $\beta=3,u=0$ then $b_{\rm def}=i=0$.

Unwrap the two actual cuts in order along the component cycle, first at $(0,K)$, second at $(f+1,K+g+1)$, where $K$ is 9 or 11 and $f,g$ are the original active counts of the component **block** between them in the two forward coordinate lists. There are no other cuts in the block and both second endpoints are in the appropriate open arcs of the first (also when the original indices wrapped). The second span is $K+g-f$. If the spans flip then the block imbalance is two. For $K=9,g=f+2$ the common short interval is exactly $1,\ldots,f$; for $K=11,f=g+2$ it is exactly $12,\ldots,11+g$. In each case these are precisely the smaller-shore actives of the intervening block. If the spans are equal, $f=g$; exchanging shores we take $K=9$, and the short common interval is $f+2,\ldots,8$, a portion of the **other** block. These positions follow by taking the nine-step forward short arc of each true cut, including the short arc that wraps at zero. All original $\kappa$ sides must lie wholly in the indicated common interval.

### 4.1 Adjacent occupied jumps

The intervening block is one genuine component. If the spans flip, that component has original imbalance two. By the displayed table it is either the sole long path from the $\beta=1$ row, or the true star with three long mates at the sole short center in the $\beta=2,u=1$ row. The latter short block has one vertex and contains no active $\kappa$ side. In the former case every original short-side fan advance lies in the long component's retained small row, since all its hidden vertices are long. With $u=2$ its actual switches are all marked; every such advance is a single-coordinate run of one and has at least one true marked interface (the component is not a single run). With $u=1$ the retained $P_9$ has its four smaller-shore vertices strictly interior along the path, so **each** of their adjacent fan advances has two true interface switches, even if an adjacent large-row advance was expanded by the original hidden mate. At most one switch is missing by (2), so each such side is part of a real mark. No mark uses $\kappa$. This contradicts a $\kappa$ side in the common short block in both cases.

Thus spans are equal and the intermediate component is balanced. It cannot be bare: if $f=g=1$, the true cut sites at 2 and 9 form a span-seven interval containing the original $\kappa$ side, so equal $d$. These cut sites are on the same side of the actual bare diameter joining 1 and 10 and are each unit to its opposite endpoint, with both small sides at most $\ell$ from (1); formula (4) gives less than $d$. From the table the only balanced nonbare possibility here is the **true long $P_8$ with $u=0$ in that component**, either from $\beta=2$ with the hidden site in the other (unbalanced) star, or from $\beta=3$. In both cases every original active flag is present.

Now both literal span-seven intervals are forced: from the cut source $V_0$ at 9 to the active at 2 in the balanced component, and from its other cut source $U_1$ at $f+1$ to the active at $f+8$. Both contain the common $\kappa$ side and are the second inward short site of their respective terminal. If a terminal uses the leaf type, the true first switch is present and the same-side leaf test in §2 excludes the exit. If both use the pivot type, the two real sides $z$ are on opposite shores of the first cut, so one is on its 10-open long side and at most $\ell$. Its own corresponding original first switch is marked, and the pivot exit test of regime (ii) excludes that exit. No arithmetic for a retained $P_8$ switch with an omitted mate is needed, as there is no hidden vertex in this balanced component.

### 4.2 Separated occupied jumps

Each intervening block has two components. The block that contains the common short interval is **always** of original shore imbalance two. For a flip this is the explicit smaller-shore block just described. For equal spans the first block is balanced and the other block, which contains the common short interval, supplies the total excess of two long actives. We call this the anchor block.

Both cut sources directed into the **nonanchor** block have actual $d$ exits. In the equal-span version $K=9,f=g$, the nonanchor block is the balanced one. Its span-seven forced targets are at 2 from the cut site at 9 and at $f+8$ from the cut site at $f+1$, since $f\ge2$ and the common $\kappa$ side is within $f+2,\ldots,8$. These are precisely the two inward exits into the respective ends of that block. In the flipped version take $K=9,g=f+2$ by exchanging shores if needed. The anchor block contributes the common short interval $1,\ldots,f$. The nonanchor block contributes at least two short actives before the other cut on each relevant short arc (one per component), so $f\le5$. From the first cut the span-seven chord from 0 to 7 contains the anchor and targets the nonanchor boundary. For the other cut the short forward arc goes from $V_1=f+12$ through the wrap to $U_1=f+1$. Its span-seven chord from $V_1+2$ along this arc to $U_1$ also contains the anchor: the omitted first short site belongs to the nonanchor block, which has at least two sites before index 0. Its target is the second such nonanchor site. Thus the forced exits are at **different boundary components of the same nonanchor block**, not hypothetical exits in the anchor block.

Neither nonanchor component can be bare, by the mark-free bare comparison in §2. If $\beta=2$, both original bares would then lie in the anchor block, which is balanced rather than of imbalance two. If $\beta=3$, the only original bare and one of $P_8,P_3,P_3$ must lie in the anchor block; their two shores differ by at most one, again impossible. And $\beta=1$ cannot supply two nonbare nonanchor components at all. This exhausts the separated case.

All comparisons used true original cuts, terminal cells and sides; the only virtual vertices in the proof were the specified same-side reciprocal comparators after rotating an actual short-exit target. No virtual contact is counted as an original pair. This ends the proof. $\square$

**Reproduction.** Run sha256sum -c 3229.sha256 and python3 -IB verify.py | diff -u replay.txt -. The exact cyclic, numerical and roster checks supplement the analytic geometry.

## Immutable references

[gap]: https://github.com/blakestone-x/math/blob/114c4c97454ba20ffe02f6a3525f88db32a4c3d2/Erdos-132-convex-lattice/rich-planar-distance-sharp-gap-1319/theorem.md
[cuts]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/unit-cut-diameter-component-ledger-1960/theorem.md
[forest]: https://github.com/blakestone-x/math/blob/4df776da700270b0108db5d22b6b0566b7bccdf4/Erdos-132-convex-lattice/only-low-deficit-diameter-forests-2199/theorem.md
[arc]: https://github.com/blakestone-x/math/blob/69eb0dbf2d9943493f015c15bd0cde166675f3ee/Erdos-132-convex-lattice/nonstar-diameter-forests-cut-arc-rank-bound-2444/theorem.md
[population]: https://github.com/blakestone-x/math/blob/41d24f55552971f4358527d16a55f9ca24ae2e69/Erdos-132-convex-lattice/weak-long-retained-path-population-3200/theorem.md
[smalloutside]: https://github.com/blakestone-x/math/blob/b507504edcc0303cd21f00f89fc274e2890ed5db/Erdos-132-convex-lattice/small-outside-population-third-rank-3202/theorem.md
[vacancy]: https://github.com/blakestone-x/math/blob/fe2397f45dd11f61a0b3d7bd1dd8974bed48110a/Erdos-132-convex-lattice/saturated-weak-cut-polygon-with-vacancy-3207/theorem.md
[matching21]: https://github.com/blakestone-x/math/blob/044fa782bb1d6124ef6746adcaf8400321a9e48d/Erdos-132-convex-lattice/matching-cut-polygon-21-vacancy-orders25-and26-3214/theorem.md
