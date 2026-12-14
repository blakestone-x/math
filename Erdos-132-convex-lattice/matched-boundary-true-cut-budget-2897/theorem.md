# Matched diameter words on the supported boundary, and one occupied jump at order 21 (2897)

Let the two largest realized distances be $D>1$ and one, and the minimum be $m$. A site incident to a diameter is **active**; other sites are **isolates**. A **cut** is a unit pair of isolates. An isolate is **supported** when it has a unit partner anywhere, including at a cut; all remaining isolates are **pins**. Write $a,B,i$ for the numbers of actives, supported isolates and pins, respectively. Thus $a+B+i=n$ counts all original sites.

**Results.** Section 1 proves a boundary-defect inequality for a supported matching over diameter edges in a cut geometry, without a fixed order or a palette hypothesis. Here is the order-21 application. Call a distance rare if realized by at most 21 unordered pairs. An ordinary component jump is occupied if there is an actual cut in its paired gaps in the original diameter word [1960][cuts]. Retain each component by removing only true leaves strictly intermediate in an original diameter fan. Never reclassify the ranks, supports, pins, or cuts after this operation.

**Theorem.** On 21 distinct planar sites with exactly two diameter components containing edges and exactly one occupied jump, there are two distinct rare distances if

* there is at most one pin; **or**
* some retained component has at least seven vertices.

More exactly, a hypothetical failure here must have a sole original nonstar whose retained order is $t=5$ or $6$. Let $b=0$ if the other component is an edge, $b=1$ if it is a multiedge star. Write $u$ for the total number of removed leaves. The following are **necessary** surviving rows, not claims of attainability:

| $t$ | $(b,u)$ | pins $i$ |
|---|---|---|
| 5 | $(0,0)$ | 2 or 3 |
| 5 | $(1,0)$ or $(0,1)$ | 2 |
| 6 | $(0,0)$ | 2 or 3 |

There is no restriction to either side of $x^2=D(D-1)$ for the selected mate span $x$; equality is included. The application does not settle the listed cases, the no-cut cases, or unrestricted order 21.

## 1. A matched-list boundary inequality

Here the order is arbitrary. Suppose there is a cut $UV$ and $B\ge3$. The supported isolates are strictly exposed among the isolates by tangent lines to their unit support disks. On their convex polygon let $f$ be the number of sides not of length $m$. Fix any $l$ of these nonminimum sides of length at most $2m$, possibly none. Treat each of the $l$ as a link of **cost two**, each minimum side as a link of **cost one**, and the other $f-l$ sides as breaks. No additional site is introduced.

Choose a nonempty set of diameter edges. Suppose the $k$ different ends $X$ of those edges have distinct supported partners $Y_X$ at distance $m$, each with a unit support $T_X$ which is an actual diameter mate of $X$. Require that no $Y_X$ has an isolate unit partner, so in particular none is $U$ or $V$. Assume
$$
        D-1<m<w=\sqrt{D^2-1/4}-\sqrt3/2,\qquad m<1.
$$
Put $p=D^2-1$, and define
$$
       x=\sqrt{4-((p-m^2)/m)^2}\in(0,1),\qquad
       \psi=\arccos(1/D),\qquad
       \gamma=\arccos((3-D^2)/(2D)).
$$
The displayed domain of $x$ follows from $p>m^2+\sqrt3 m$ and $D<1+m$. The arccosines are defined since the cut gives $D\le2$.

Take the half-period of these chosen diameters between $UV$ and its reversal, taking the chain orders counterclockwise. A transition changes one or both endpoint coordinates. The two transitions involving the cut change both. For any transition take an integer weight as follows, where the ceiling is applied before subtracting the number of changed ends; negative weights are replaced by zero:

| transition | weight before truncation |
|---|---|
| cut to diameter or diameter to cut | $\lceil (D+1-2m)\sin(\gamma/2)/m - x/D\rceil-2$ |
| disjoint diameters with both exchanged lengths $\le1$ | $\lceil 2(D-2m)\sin\psi/m - 2x/D\rceil-2$ |
| diameters sharing an end, other ends at distance $z$ | $\lceil(1/m-1/D)z-x/D\rceil-1$ |
| other | $0$ |

If a disjoint pair occurs consecutively in the list of **all** diameter edges induced on any subset of matched active sites, both exchanged lengths are at most one. Indeed a crossed leg of length $D$ would give an intermediate chosen cell. For an arbitrarily thinned edge list this conclusion must be checked separately.

**Boundary inequality.** Write the weights in nonincreasing order $w_1,w_2,\ldots$. Then
$$
                \boxed{\displaystyle B+l-k-2\ \ge \sum_{j>f-l} w_j .}                 \tag{1}
$$
An empty sum is zero. This charges missing sides and spare supported sites separately; unchosen supported sites, even if stationary in some other list, are simply part of $B$.

### Order of the marked sites

Use $U=(0,0)$, $V=(1,0)$. All sites are in the cut lens, every nonendpoint has abscissa strictly between 0 and 1, and any two nonendpoints in the same closed half have distance strictly below one. For the last assertion take the one $(s,y)$ of greater absolute height: the squared distance is below $\max(s,1-s)^2+y^2\le1$. Thus every diameter and every disjoint unit pair crosses the cut. In particular $X,Y_X$ are in the same open half since both are opposite $T_X$. The actives and cut endpoints are strictly exposed among all sites. Disjoint diameters cross by the strict diagonal-sum inequality. Consequently the oriented chosen diameter cells advance coordinatewise along the two open hull chains in their **forward** orders, as in [1960, §1][cuts]. The angles advance positively by less than $\pi$ between successive oriented chords (including the end swap), by crossing or strict convexity at a shared end. In the lift from $UV$ to $VU$ each has angle in $(0,\pi)$ from the initial direction.

The partners $Y_X$ occur on the supported polygon in **the same order** as the $X$ on each chain. To see this, reflect if necessary and take two upper sites $X,X'$ in increasing abscissa. If $T_X,T_{X'}$ differ, on the lower half $T_X$ is farther right than $T_{X'}$, by crossing. Moreover lower active abscissa order is also increasing distance from $U$ and decreasing distance from $V$. Indeed no lower active can weakly dominate another in both distances with one strict inequality: then its distance from the other's opposite diameter mate would strictly increase. For that comparison, increasing either endpoint distance at the other fixed increases distance to any opposite point by the cosine law at the fixed endpoint (the angular sum lies in $(0,\pi)$). For two increasing coordinates interpolate linearly in the endpoint distances: strict triangle inequalities with 1 and the unit upper bounds are preserved, and the two partial derivatives are positive. Subtracting the squared distances now gives the abscissa order.

The affine difference of squared distances to $T_X$ and $T_{X'}$ is positive at $U$, negative at $V$, nonnegative at $Y_X$ and nonpositive at $Y_{X'}$. Reversed partner order on the supported polygon is impossible: the diagonals of the purported convex quadrilateral $U,Y_{X'},Y_X,V$ would have strictly opposite signs at their common interior intersection.

If $T_X=T_{X'}=T$, set $\delta=2\arcsin(m/(2D))$. About $T$ the rays to $X,X'$ are separated by at least $\delta$, and the offsets of $Y_X,Y_{X'}$ from their own rays have magnitude $\theta$ with
$$
 \cos\theta=(D^2+1-m^2)/(2D)>0,\qquad 2D\sin\theta=mx<m .
$$
Thus $\theta<\delta/2$. The two active rays are in their hull order seen from $T$ and their difference is at most $\pi/3$ by the diameter bound. Their order is preserved under these offsets. Both partner sites lie on the upper semicircle about $T$, so they are in the same abscissa order. This proves the claim also for a shared support.

### The charge

In the original ordered diameter cells, replace each chosen endpoint $X$ by its own $Y_X$, not its opposite partner. The cells need not remain diameters. By the order just proved, each changing end traverses precisely one interval between consecutive marked vertices of the supported polygon. The $k+2$ intervals between the marked sites (including $U,V$) are traversed once each: one coordinate runs from $U$ to $V$ through one chain, the other from $V$ to $U$ through the other. A repeated endpoint traverses nothing.

For each actual chosen diameter at $X$, the vector from $X$ to $Y_X$ is within angle $\arcsin(x/(2D))$ of the direction to the opposite end, even if that end is not the chosen unit support. In fact the distance to it from $Y_X$ is at most one, so the angle cosine is at least $(p+m^2)/(2Dm)>0$ and the squared sine is at most $x^2/(4D^2)$ by expansion.

Let $\phi$ be the true turn in a transition. Project the difference of the two successive oriented vectors on the normal to their angular bisector, positive toward the later direction. Before replacement the projection is the sum of their lengths times $\sin(\phi/2)$. A changed active endpoint contributes error at most $m(\sin(\phi/2)+x/(2D))$ by the angle bound. An unchanged endpoint incurs **no** error, since its vector cancels. The projected difference after replacement is bounded above by the sum of the lengths between the respective old-list and next-list partner positions on the changed chains (using $U,V$ unchanged). For cut–diameter transitions, $\phi\ge\gamma$, by exchanging heads: the squared length of the vector sum is $D^2+1+2D\cos\phi\le4$. Between disjoint diameters with both exchanged lengths at most one, $\phi\ge2\psi$ by the same argument. For a shared end, $2D\sin(\phi/2)=z$.

It follows, dividing by $m$, that the changing-end intervals in any transition without a break require at least the indicated ceiling in total cost, since their lengths are bounded by the link costs times $m$. They also cost at least one each. Charge one per interval first, including broken intervals. On an unbroken interval the surplus available is the number of unmarked intervening vertices plus the number of two-cost links there. Over the whole polygon this surplus is at most $B-k-2+l$. At most $f-l$ transitions can contain a break, since each break lies in just one interval. Removing the largest that many weights is conservative and proves (1).

## 2. True-cut weights and defects at order 21

Assume failure of two rare distances with two original diameter components containing edges and at least one cut. The original reductions in [2795][seam], [2803][span], [2812, §1][scale], [2788, §1][ledger] and [2863, §1][half] give a diameter forest, exactly ten realized distances,
$$
       16/15<D<7/6,\qquad 1/13<m<w<1/5,\qquad D-1<m,
$$
and at least one selected pivot. A pivot is selected if an isolate is unit from two of its diameter mates. Every such isolate is at distance $m$ from its pivot, and the defining mates have common span $x\in(w,1)$, with exactly the formula of §1. These are the two extreme mates: the common near unit intersection cuts out the arc between them on the pivot's diameter circle, containing all its other mates. Moreover $x<2-D$, since the mate span is opposite any exterior diameter in their strict quadrilateral and both cross-component diagonals are at most one [2803][span]. Every nondiameter distance has multiplicity at least 22.

Let $r\ge1$ count occupied ordinary jumps, $\beta$ the number of multiedge components (not the number of nonstars), $s$ the selected pivots, and $J$ the ordinary doubles. An ordinary double is an isolate without an isolate unit partner, unit from exactly two actives which have no common diameter mate. Put $N=\mu(1)$, $T=N-21\ge1$. Write $M$ for missing crossed active legs of vacant jumps, $K$ for missing cut arms, $L$ for missing switches between unlike consecutive single steps, and $g$ for nontrivial components of the isolate cut graph. These are the original, not compressed, marks [1960][cuts]. The original population and vacant-jump argument of [2788, §1][ledger], prior to any use of its minimum equality, gives
$$
     s+J=T+\beta+u+i-r+M+K+L+(g-r),\qquad J-M\le2-r,\quad g\ge r.        \tag{2}
$$
In particular the noncut doubles at vacant jumps are precisely the ordinary ones; the other doubles are the internal selected seams. By [2797][matching] a selected pivot and its inward isolate match uniquely, and this isolate has only its two defining unit partners. The actual consumption of cut endpoints and marked arms is already in (2); we do not charge cut endpoints as additional doubles.

Use $+$ and $-$ for the two open sides of **any one** true cut. Every ordinary double belongs to exactly one side: on the open segment between cut ends the distance to every active is strictly below one by strict convexity of squared distance. Each selected pivot and its inward isolate are in the same open side [2863][half]. If $J_\pm=0$ use [2878][six] on that side; otherwise [2889][ordinary] gives $J_\pm=1$ and the same bound including that additional site. Hence
$$
               a_\pm+s_\pm+J_\pm\le6,\qquad a+s+J\le12 .                    \tag{3}
$$
The count is of distinct sites: a selected inward site is not an active or ordinary double, and cannot belong to a second pivot by the original matching.

Put $A=a-u$, the total number of retained actives, and let $H_\pm$ count unselected retained internal pivots on the respective sides; $H=H_++H_-=A-4-s$. Each retained path of order $v$ alternates sides. On each side, its vertex count plus its internal-vertex count equals $v-1$, by counting incident edges there. Therefore
$$
 H_\pm\ge\max(0,A-8+u_\pm+J_\pm),\qquad
 H+3u+2i+2\beta+2T\le10+r .                                              \tag{4}
$$
Indeed the side identity gives $a_\pm+s_\pm=A-2+u_\pm-H_\pm$. Also $2A\le16-u+H-J$ by (3). Substitute $A=4+H+s$ and (2), drop nonnegative $2K+2L+2(g-r)$ and use $J-2M\le2-r$.

From now on $r=1$. Two stars are impossible, and if there is a sole nonstar it retains order at least five by the original diameter-three exclusions in [2812, §1][scale]. Two original nonstars are covered by [2846][nonstars]; this does **not** exclude a nonstar plus a multiedge star, even though both alternatives have $\beta=2$. A pin is necessary by [2819][nopins]. The original order ceiling [2870][ceiling] gives $t\le7$. The remaining notation is
$$
  \beta=1+b,\quad A=t+2+b,\quad a=A+u,\quad B=19-t-b-u-i .
$$
The nonstar retains $t$ vertices; the other component retains $2+b$. Equations (2)–(3) give
$$
 \begin{split}
 b+u+i&\le s\le t+b-2,\\
 t+2b+2u+i+(N-22)+M+K+L+(g-1)&\le9.                                  \tag{5}
 \end{split}
$$
All corrections on the second line are nonnegative. In particular $b+u\le1$ and $1\le i\le3$: even at $t=5$ the first line forces $i\le3$. At $t=7$ we have $b=u=0$, $i\le2$; at $t=6$ and $i\ge2$ we have $b=u=0$.

## 3. Numerical scale and the minimum budget

Use the occupied insertion of [2870, §1][ceiling], with $\gamma,\psi$ as in §1; the two original component jumps cost at least $2\gamma+2\psi$. For any two consecutive full retained turns $\alpha,\alpha'$ the extreme chords have product at least $D(D-1)$ by Ptolemy on the actual three-edge diameter path, since the opposite end chord is at most one by acyclicity. Thus
$$
  \sin(\alpha/2)\sin(\alpha'/2)\ge\sin^2(\tau/2),\qquad
  \tau=\arccos((D+1)/(2D)).
$$
In particular $\alpha\alpha'\ge\tau^2$: as in the local estimate [2849, §1][connected], the derivative of $\log\sin(e^z)$ is $e^z\cot(e^z)$, decreasing at these half angles. No connected-tree bound is being applied. The turns are positive and below $\pi/3$ because their extreme span is opposite an exterior diameter. Applying the weighted parity means of [2870, §2][ceiling] to the $t-2$ turns yields
$$
         2\gamma+2\psi+\sqrt{(t-2)^2-\mathbf1_{t\ {\rm odd}}}\,\tau\le\pi .
$$
For the even number of turns this follows by disjoint pairs; for three or five turns apply weights $(1/2,1/2)$ or $(2/3,1/3,1/3,2/3)$ to the successive products. Their product with those exponents bounds the product of the odd and even geometric means after taking the reciprocal total weight as exponent. Arithmetic means and AM–GM give the display. All full turns include any original intermediate spokes, without overlapping the two gaps.

Here are strict upper bounds, in the original unit normalization:
 
| $t$ | $D<$ | $m<w<$ |
|---|---|---|
|5|1.114|.130|
|6|1.090|.103|
|7|1.076|.087|

At the three diameter thresholds respectively, lower bounds for $(\tau,\psi,\gamma)$ in millionths are $(321276,456351,660798)$, $(288345,409220,589624)$ and $(266555,378094,543208)$. The cosine polynomial through degree six bounds cosine below there, and substitution gives a cost $>22/7$; the angles increase with $D$. Use $w^2+\sqrt3w=p$ with $\sqrt3>1.732$ for the $m$ column. In particular $D+3m<\sqrt3$.

For use in (1), the unrounded expressions **before** ceiling and before subtracting changed ends have the following strict lower bounds in the cut, disjoint and shared columns respectively; for the disjoint column one must have both exchanged lengths at most one, and for the shared column $z\ge\sqrt{D(D-1)}$:
$$
 \begin{array}{c|ccc}
 16/15\le D\le1.114 &4&4&1\\
 16/15\le D\le1.090 &4&5&2
 \end{array}                                                          \tag{6}
$$
In each row use the original upper bound $x<2-D$. The [exact check](verify.py) partitions the closed interval into 1,024 equal closed bins $[d,e]$. Bound $x$ by $X=2-d$ and $m$ by $\sqrt{e^2-X^2/4}-\sqrt{1-X^2/4}$ (increasing separately with diameter and span). Write $v$ for this upper bound rounded up. Bound the three columns below by
$$
 (d+1-2v)\sqrt{(d-1)(d+3)/(4d)}/v-X/d,\quad
 2(d-2v)\sqrt{1-d^{-2}}/v-2X/d,\quad
 (1/v-1/d)\sqrt{d(d-1)}-X/d .
$$
All multiplying factors are positive. The roots in the lower expressions are rounded down by integer square roots at scale $10^{10}$. For $v$ round the first root up and the subtracted root down. This is a finite rational certificate for all bins, not sampling the midpoints.

### Minimum accounting

Let $c$ be the number of cut endpoints, $h$ the number of mixed minimum pairs joining an active to a **supported** isolate, $k_A$ the active–active minimum count, and $P$ all minimum edges incident to a pin, including pin–active edges. Then
$$
 \begin{split}
 h &\le \min(a,B-c-J),\qquad k_A\le u+b,\\
 \mu(m)&= k_A+h+B-f+P,\qquad
 P\le G_i,\quad (G_1,G_2,G_3)=(3,6,10).                              \tag{7}
 \end{split}
$$
In particular the minimum surplus is $k_A+h+P-(a+i)-f$. This convention includes all cut endpoints in $B$, not merely those with active unit partners.

The supported mixed pairs form a matching by the **two-component** clause of [2797][matching], and every unit support of their isolate is a diameter mate of the active. Hence neither cut endpoints nor ordinary doubles can occur in them. A minimum between actives must join two true leaves at a common mate by [2787 A][siblings], and they are consecutive along that short fan. The active bound follows: at most one retained end of a nonstar fan can be such a leaf, and only the multiedge star can have two. A single-edge component gives no sibling pair.

For a supported isolate $Z$ choose any unit support $R$ and set $N_Z=Z-R$. For each other isolate $W$,
$$
 N_Z\cdot(Z-W)\ge |Z-W|^2/2,\qquad |N_Z-N_{Z'}|\le D+|Z-Z'|.
$$
Consequently a minimum pair of supported isolates is a side of the supported polygon. Indeed if there were an intervening vertex on each side of the chord, each would see that shortest chord under angle at most $60^\circ$. Strict exposure forces the angular separation of the endpoint normals through each such side to exceed the sum of the two base angles, at least $120^\circ$. This contradicts $D+m<\sqrt3$; this is the local boundary argument of [2249, §2][normal]. There are at least three supports by (5) and the value of $B$. This proves the identity in (7). The next argument verifies its pin bound without using any matching conclusion for a single connected diameter component.

### Mixed minima at pins

By [2809][shared], if a pin $Q$ had two active minimum neighbors, they would be true leaves $X_1,X_2$ whose unique mates $T_1,T_2$ are joined by a diameter, since $2m<D$ and $m<w$. The local angular calculation behind [2849, §2][connected] suffices here with a different exterior charge. In coordinates at $Q$ put $r_j=QT_j$. We have
$$
 .98<D-m\le r_j\le1,\qquad
 D^2=(r_1-r_2)^2+4r_1r_2\sin^2(\angle T_1QT_2/2).
$$
Here $D-w$ decreases, and at 1.114 it exceeds $1.114-.130$. Thus $\angle T_1QT_2<1.25$ by $\sin(.625)>1.114/(2\cdot.98)$. The angle $\varepsilon_j$ between $-X_j$ and $T_j$ has cosine
$$
      (D^2-r_j^2-m^2)/(2r_jm)\ge (p-m^2)/(2m)>\sqrt3/2.
$$
The vector $T_j-X_j$ therefore differs in bearing from $T_j$ by less than $.077$ radians: the difference is acute and its sine is $(m/D)\sin\varepsilon_j\le m/(2D)<\sin(.077)$. The two oriented outside diameters of the path $X_1,T_1,T_2,X_2$ use $T_1-X_1$ and **the negative** of $T_2-X_2$, up to simultaneous reversal. They lie in one original component block. Their angular spend there is greater than $\pi-1.25-2(.077)$, even if a leaf is intermediate in a fan. But the two exterior gaps alone spend at least $4\psi>4(.355)>1.25+2(.077)$, a contradiction. Each pin has at most one active minimum contact.

### The three-contact independence test, including active contacts

Count at each pin just its **nonpin** minimum neighbors for now. All minimum rays at a pin are separated by at least $60^\circ$. For a supported neighbor the outward unit normal strictly prefers its own ray to every other **isolate** minimum ray by the preceding normal inequality. Accordingly it lies in the open angular cell of that ray, bounded by adjacent gap bisectors when there are two or more such rays. We never apply this preference to an active competitor.

If a pin has no active minimum contact, it has at most three supported ones. Indeed the normals of any four would fit an arc shorter than $120^\circ$ since their pairwise distances are at most $D+2m<\sqrt3$. To justify the arc criterion, lift about one normal to within $120^\circ$ on either side; an extreme difference at least $120^\circ$ and less than $240^\circ$ is excluded by the pairwise bound. Four rays would require the normal arc to contain two whole intermediate cells of width at least $60^\circ$. Also two adjacent pins of this kind cannot both have three supported contacts: take a common normal arc of width less than $120^\circ$ for all six contacts using $D+3m<\sqrt3$. At each pin the ray to the other cannot intervene among the three cells along this arc, again by the two-whole-cell test. Use just the three support rays and the other pin ray. Lifting the three support rays as $0,\alpha,\lambda$ in their normal order, the midpoint direction $v$ of the common normal arc obeys
$$
 (\alpha+\lambda)/2-60^\circ<v<\alpha/2+60^\circ .
$$
Indeed the arc crosses both intervening bisectors. Thus $|v-\lambda/2|<30^\circ$, since both inner gaps are at least $60^\circ$. The ray to the other pin is at angular distance at least $\lambda/2+60^\circ\ge120^\circ$ from $\lambda/2$. It is obtuse to $v$ at both pins, impossible for opposite rays. This recovers the local [2249, §2][normal] test.

Now let $Q$ have an active minimum contact $X$, and take a diameter mate $T$ of $X$. Write $r=QT\in[D-m,1]$ and $e=(T-Q)/r$. Every **isolate** minimum ray $v$ at $Q$ obeys
$$
 e\cdot v\ge (r^2+m^2-1)/(2rm)
 \ge(p-2Dm+2m^2)/(2(D-m)m)>-1/6 .
$$
Use $p>m^2+\sqrt3m$, $D<1+m$ and $D-m>.98$. Thus the rays lie between $-105^\circ$ and $105^\circ$ from $e$. For a supported neighbor $Z$,
$$
 |re+N_Z|\le D+m,\qquad
 N_Z\cdot e\le(4Dm-1)/(2r)<0 .
$$
The first inequality is the triangle inequality applied to $T-R+Z-Q$; the second uses $r\ge D-m$. In any three of the isolate rays in the indicated lift, with gaps at least $60^\circ$, the middle one cannot be a supported ray. Its preferred normal would lie between the two gap bisectors, hence within $75^\circ$ of $e$. Therefore at most two supported contacts are possible; if there are two and another pin $P'$ at distance $m$, the ray $QP'$ is middle, within $45^\circ$ of $e$.

Suppose in this last case $P'$ also attains three nonpin contacts. If it has an active contact, apply the same conclusion with roles reversed and corresponding mate $T'$. Projection on $QP'$ yields
$$
                  TT'>2(.98)\cos45^\circ-m>D,
$$
impossible. Otherwise $P'$ has three supported contacts. Each such normal satisfies
$$
 |re+N_Z|\le D+2m,\qquad N_Z\cdot e\le(6Dm+3m^2-1)/(2r)<0.
$$
The last strict sign holds even at $D=1.114,m=.130$. These three normals lie within $90^\circ$ of $-e$ and in that lift their span is less than $120^\circ$ by the pairwise bound. The ray $P'Q$ lies within $45^\circ$ of $-e$, so the normals and this ray together span less than $135^\circ$. In the four-ray diagram at $P'$, the ray $P'Q$ cannot lie between the extreme normals, since this would require two whole cells between them. If it is outside instead, proceeding from that ray past the three normals in order would require at least $30^\circ$ to leave its own cell and then at least $60^\circ$ each for two entire cells, also impossible.

Thus every pin has at most three nonpin contacts, and pins attaining three are independent in the pin minimum graph. For $i=2$ an internal pin edge removes at least one nonpin slot from six; for $i=3$ its $d$ internal edges require at least $\max(0,d-1)$ deficient vertices. Adding each internal edge only once gives the three bounds $G_i$ of (7).

## 4. One pin at any surviving order

Write $b'=u+b\le1$. For $i=1$ we have $B=18-t-b'$ and (7) forces
$$
                   h\ge t+1+f,\qquad  f\le1+b'.
$$
There must be at least one missing supported side: the perimeter of a cycle of $B\le13$ minimum sides is less than two, whereas both routes between the cut ends have length at least one.

We first give the path test for $t=6,7$. If $f=1$, deleting that side leaves a single supported path on **all** $B$ vertices, in particular both ends $U,V$ of the actual cut. In any such path the sum of index gaps for $d$ disjoint pairs is at most $d(B-d)$: subtract the sum of the $d$ smallest indices from the sum of the $d$ largest. A matching of original diameters whose ends all have supported partners gives disjoint supported pairs at distances at least $D-2m$. These pairs are also disjoint from $U,V$ by [2797][matching].

* At $t=7$ we have $b'=0$, $B=11$ and $h=9$, so every active is matched. Three disjoint retained diameters and the exterior diameter give four such pairs. They have gaps at least eight and $U,V$ gap at least ten, since $D>9m$ and $1>9m$. This needs at least $42>5(11-5)$.
* At $t=6$ we have $h\ge8$, and there are four disjoint original diameters (three along the path, one in the other component). Now $D>8m$ and $1>7m$. If $b'=0$ all actives are matched, giving at least $4\cdot7+8=36>5(12-5)$. If $b'=1$ at most one active is unmatched, so at least three of these diameters remain fully matched, giving $3\cdot7+8=29>4(11-4)$.

For $t=6$ and $f=2$, necessarily $b'=1$, $B=11$, $h=9$, $k_A=1$. The possibilities are a multiedge star without omissions, or an edge star and one omission. The active minimum joins true siblings $X,X'$ at some $T_0$. Their supported partners $Y,Y'$ are unit from $T_0$ because it is their respective unique diameter mate. These partners are consecutive on the supported polygon with a missing side of length **strictly between** $m$ and $2m$. Indeed [2803, §4][span] proves consecutiveness and strict lower bound for this actual pair; about $T_0$ the partner gap is $\delta+2\theta<2\delta$ as in §1, giving chord $<2m/D<2m$. Restore this side alone, leaving one supported path with one link shorter than $2m$ instead of $m$. Any subpath with index gap $j$ has length $<(j+1)m$. The four mapped diameter gaps must now be at least six each and the disjoint cut gap at least seven, giving $31>5(11-5)$. This covers either possible source of the sibling pair, with no assumption about which switch is marked.

Finally let $t=5$. If $b'=0$ then $f=1$ and all seven actives are matched. If $b'=1$ we have $B=12$ and $a=8$.
* With $f=2$ all eight actives are matched, $k_A=1$, and restore the sibling side as above.
* With $f=1$ at least seven actives are matched. If just seven, $k_A=1$ and the unmatched active must be one of the sibling leaves. Otherwise the one missing side is again the sibling side, and the supported polygon has perimeter $<(B+1)m<2$, impossible.

In each case we can select a fully matched five-vertex path and a disjoint fully matched exterior edge. If a sibling is unmatched, either drop it from the three-vertex star, or retain its sibling in place of it at a terminal fan of the five-vertex path (a pair of true leaf mates in the nonstar requires precisely that terminal omission). All chosen edges are original. Use (1) on these $k=7$ endpoints, with $l=0$ if $f=1$ and $l=1$ if $f=2$. The cut has two transitions, and the two components have one disjoint transition with both exchanged legs at most one. Indeed no exterior edge can intervene between two successive edges of the retained subpath since their common endpoint occupies a single block. Each of these three transitions costs at least three **extra** by (6). At most one transition is broken, but $B+l-7-2\le4<6$. This excludes the one-pin case.

## 5. Seven retained vertices with two pins

Only $b=u=0$ remains, so $a=9,B=10$. We have $f\ge2$, since even a path of nine minimum sides cannot span the cut when $m<.087$. From (7),
$$
                 22\le h+10-f+6,\qquad h\le 10-c-J\le8.
$$
Thus $f=2$, $h=8$, $c=2$ and $J=0$. Equations (2), (3) now force $s=3$ and all the defects $M,K,L,g-1,N-22$ zero. In particular every actual switch along the unsplit path $P_0,\ldots,P_6$ is marked unit.

Write the five successive full turns as $\alpha_1,\ldots,\alpha_5$ at $P_1,\ldots,P_5$. For each adjacent pair $\alpha,\eta$ the three-edge end chord is unit, so
$$
   p=8D^2\sin(\alpha/2)\sin(\eta/2)\cos((\alpha+\eta)/2).
$$
This is the squared length identity from the alternating sum of the three unit-direction diameter vectors multiplied by $D$. The right side strictly increases in either angle on the actual range: the derivative in $\alpha$ has sign $\cos(\alpha+\eta/2)>0$ since both angles are below $\pi/3$. Hence turns two apart coincide.

All three selectors have the same turn $2\arcsin(x/(2D))$. If both parities are selected, all five turns are equal to it. But a pivot with that turn can have an isolate at distance $m$ only if it is selected: the ray to the isolate must be within $\arcsin(x/(2D))$ of **both** extreme rays by §1, so it bisects them and gives equality of both unit constraints. Two unselected pivots could not be matched, contradicting $h=8$ among nine actives. Otherwise the three selected indices must be $1,3,5$. They lie in one half of the cut, which also contains one endpoint of the exterior diameter. That side has $a_\pm+s_\pm\ge4+3$, contradicting (3).

Combining with (5) leaves exactly the restrictions stated at the start. The comparison to earlier inputs and reproduction instructions are in [sources.md](sources.md).

[cuts]: https://github.com/blakestone-x/math/blob/c8303516951ceb2230b7bd448097150b82eee3ff/Erdos-132-convex-lattice/unit-cut-diameter-component-ledger-1960/theorem.md
[normal]: https://github.com/blakestone-x/math/blob/142b8a38a600782577065ec4c939a86139518692/Erdos-132-convex-lattice/n19-bare-six-vertex-diameter-path-rarity-2249/theorem.md
[siblings]: https://github.com/blakestone-x/math/blob/2952889e87aef4c835b8914ae5425f59e0cc34af/Erdos-132-convex-lattice/universal-short-active-siblings-2787/theorem.md
[ledger]: https://github.com/blakestone-x/math/blob/239f3e92f8ecc31b805578251a19e1e6aa647dee/Erdos-132-convex-lattice/n21-two-components-equality-minimum-2788/theorem.md
[seam]: https://github.com/blakestone-x/math/blob/a3f9f7f66dd0ee1778478050e1f09e79d44301da/Erdos-132-convex-lattice/n21-minimum-selected-seams-2795/theorem.md
[matching]: https://github.com/blakestone-x/math/blob/7810ba93e64926682c548e518363c7e95f4073e2/Erdos-132-convex-lattice/short-mixed-support-matching-2797/theorem.md
[span]: https://github.com/blakestone-x/math/blob/1201dabdd607625fed3483c662698a384b2a9db7/Erdos-132-convex-lattice/n21-common-seam-beyond-short-band-2803/theorem.md
[shared]: https://github.com/blakestone-x/math/blob/e5d1c0af1c9e3343d59a7c9e1ac34e1c38b07d87/Erdos-132-convex-lattice/shared-mixed-minimum-p4-2809/theorem.md
[scale]: https://github.com/blakestone-x/math/blob/700db6b6f14f28a4f1b43dacb7d8b77e82ed13fc/Erdos-132-convex-lattice/n21-no-pins-short-sibling-runs-2812/theorem.md
[nopins]: https://github.com/blakestone-x/math/blob/3169cb40ffa95cb904057528ec8fa966844a0dfe/Erdos-132-convex-lattice/n21-no-pins-all-sibling-runs-2819/theorem.md
[nonstars]: https://github.com/blakestone-x/math/blob/05f485c76d83befb8fb7f4a8f48fcc05dbd2a245/Erdos-132-convex-lattice/n21-two-nonstars-one-occupied-2846/theorem.md
[connected]: https://github.com/blakestone-x/math/blob/21566dda63a1ea2a9e77cf4dfeb414da819c5d4a/Erdos-132-convex-lattice/connected-long-mixed-matching-2849/theorem.md
[half]: https://github.com/blakestone-x/math/blob/07a09927aad7a5bcc902eaeb1e730b0014990811/Erdos-132-convex-lattice/weighted-true-cut-half-2863/theorem.md
[ceiling]: https://github.com/blakestone-x/math/blob/7e180dc7081df9d7015630e2a62d7f4369d04b6b/Erdos-132-convex-lattice/two-component-retained-order-ceiling-2870/theorem.md
[six]: https://github.com/blakestone-x/math/blob/670d59d6fd46cc31d9b7079243390649daf3149c/Erdos-132-convex-lattice/two-contact-cut-half-2878/theorem.md
[ordinary]: https://github.com/blakestone-x/math/blob/3b4887cd3f15700cb4be021bbd16be89fe62477a/Erdos-132-convex-lattice/ordinary-double-cut-slot-2889/theorem.md
