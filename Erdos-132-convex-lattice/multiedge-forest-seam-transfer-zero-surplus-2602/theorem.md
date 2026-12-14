# Restoring selected seams in multiedge diameter forests, including zero retained surplus

Let $S$ consist of $n$ distinct planar sites. Its diameter graph has $k\ge3$ nontrivial components, **all trees with at least two edges**, and arbitrarily many isolated vertices. Normalize the three largest distinct distances as $D>1>d$ (existence follows below). Write $\mu$ for unordered multiplicity and
$$
 p=D^2-1,\quad \sigma=D-1,\quad \delta=1-d^2,\quad r=\mu(1)-n.
$$
A **selected seam** is a diameter isolate at unit distance from two distinct diameter neighbors of one vertex. Let $j_s$ be the number of these sites. Unit pairs of isolates, called **cuts**, are unrestricted, including none.

**Theorem.**

1. If $r\ge j_s$, two distinct lengths have multiplicity at most $n$. In fact if $r>j_s$ the third length satisfies $\mu(d)\le n-2(r-j_s)$, without a deficit assumption. At equality $r=j_s>0$ the second rare witness besides the diameter can be $d$ or the minimum.
2. For **any sign** of the retained surplus $r'=r-j_s$, if $\delta\le 2p/3$, then
$$
          \boxed{\mu(d)\le n-2r'-\Omega-Z.}                     \tag{1}
$$
Here $\Omega\ge0$ is an explicit structural saving in §1. $Z$ counts selected seams with no $d$-neighbor outside the strictly intermediate fan leaves; in particular $Z=j_s$ if $\delta\le\sigma$. Thus even when $r'<0$ this proves rarity whenever $2(j_s-r)\le\Omega+Z$. The scale condition in (1) is automatic if any vacant jump has both junctions selected, **even with unmarked legs**.

This extends the no-selected-seam calculation of [2594][2594], using its local proofs in a larger numerical range, not assuming its positive-surplus theorem after deletion. Compare the different path-plus-edge deletion in [2597][2597]. No bound on order or number of distinct lengths is assumed. We do not include single-edge components or assert that the third length is always rare in the remaining negative-surplus cases.

## 1. Accounting on the original configuration

We use the order and incidence facts of [2594 §1 before “The compulsory full vacancy”][2594]. In particular the disjoint diameter edges from three different components give $D\le 2/\sqrt3$ by the three projective direction gaps; $p\le1/3$. Diameter endpoints are **active**. For each pivot $O$ with at least two diameter neighbors, suppress the $h_O$ strictly intermediate mates in its ordered fan; these are leaves called **hidden** below. This is an order convention, not deletion of their pairs. Put $u=\sum h_O$, $H_*=\#\{O:h_O>0\}$, and let $e_O\in\{0,1,2\}$ count the two extreme mates of $O$ that are nonleaves. The $t$ retained active vertices form $k$ paths on at least three vertices each; let $a$ count the components that are stars, precisely those reducing to three vertices. Each retained path has two terminal leaves, and the paths have $2k-a$ distinct terminal pivots.

The retained active polygon $H_0$ has seam sides joining the two extreme mates of each pivot and ordinary sides $WN,RS$ at the $k$ simultaneous advances (**jumps**) $(W,R)\to(N,S)$ in the diameter order. The cyclic order here is $W,N,R,S$ with $WR=NS=D$. All sides before and after suppression are below one, so $d$ exists, and every two-step chord of $H_0$ is at most one. All isolates belong to the intersection $K$ of the active closed unit disks. Its boundary arcs are precisely those from retained centers, in order; hidden constraints are strict there and there is no triple tight point by [2255 §2][2255]. Thus an isolate with two active unit neighbors is at the unique junction of consecutive retained centers. In particular a selected seam lies at the inward unit junction of the two extreme mates of its pivot, and each such pivot supplies at most one. Two distinct pivots cannot have the same two mates in a forest. Hence the seam-to-pivot assignment is injective.

Cuts occupy $q$ jumps, the other $v=k-q$ being vacant. At an occupied jump the lists are $W,[G],N,\ldots,R,[L],S,\ldots$ with nonempty cut shores $G,L$. The possible arms are $WL_1,NL_{\rm last},RG_1,SG_{\rm last}$. Write $w_g$ for the number missing at jump $g$, $w=\sum w_g$, and $\ell$ for the total simultaneous steps of all cut staircases. Write $c$ for the number of cut endpoints. At a vacancy the possible legs are $WS,NR$. Let $b_g$ count missing legs there and $f_g$ count its sides without an actual **noncut** isolate at the junction; abbreviate $b_{\rm leg}=\sum b_g,\ f=\sum f_g$. Let $b_{\rm sw}$ count missing original switch marks, i.e. the fourth corners of adjacent unlike single-coordinate steps, and $b=b_{\rm leg}+b_{\rm sw}$.

A selected seam cannot be a cut endpoint: two active arms at an endpoint of a cut would have supports from distinct components. It therefore has exactly two unit partners, both active. Write $s$ for the number of noncut isolates with just one unit partner and $i$ for the remaining unsupported isolates (**pins**). No noncut double uses an occupied ordinary side, by the cut crossing rule. Besides the selected seams there are $2v-f$ noncut doubles. Removing the $j_s$ seams leaves the same active graph, legs, switches, arms, cuts, ordinary doubles, singles and pins. It removes exactly $2j_s$ unit pairs and leaves $n'=n-j_s$ sites. The counts are
$$
 n'=t+u+c+s+2v-f+i,\qquad
 r'=r-j_s=v-f-b-u-i-w-\ell .                                    \tag{2}
$$
Indeed the retained unit pairs number $(2v+t-3k-b)+(c-q-\ell)+(4q-w)+s+2(2v-f)$. Formula (2) counts unit pairs even if no such pair remains; we need not assume any post-deletion rank survives.

The savings in (1) are
$$
\begin{aligned}
 B_*&=\sum_{g\ {\rm vacant}}f_g\,{\bf1}_{\{i>0,\ b_g=2\}},\\
 \Delta_*&=2(u-H_*)+\sum_{O:h_O>0}(h_O-e_O)_+,\\
 \Omega&=k-a+b_{\rm sw}+b_{\rm leg}-B_*+2\ell+
            \sum_{g\ {\rm occupied}}|w_g-2|+\Delta_* .
\end{aligned}                                                     \tag{3}
$$
Here $x_+=\max(x,0)$; $0\le B_*\le b_{\rm leg}$ and $\Delta_*\ge0$.

## 2. Two opposite junctions suffice, without a leg hypothesis

At a vacant jump with both junctions actual noncut doubles let $x=WN\ge y=RS$ by exchanging bases, and put $F(z)=\sqrt{1-z^2/4}$. Take
$$
 W=(-x/2,0),\quad N=(x/2,0),\quad R=(u_1,v_1),\quad S=(-u_2,v_2)
$$
with $v_1,v_2>0$ by convex order. From $WR=NS=D$ and $NR,WS\le1$ we have $u_1,u_2\ge b_*=p/(2x)>0$ by subtraction. In particular $2b_*\le y\le x<1$. Let $J=(0,F(x))$ and $Q$ be the inward unit junctions of $WN,RS$ respectively. Both are on the strict inner sides by [2594 §2][2594], the ordinary-side exterior comparison of [1963 (1)][1963]: an exterior point of $K$ would see the ends strictly closer than the subunit base length. Here one uses only that comparison, not a matching theorem: at $WN$ take the two witnesses $R,S$ respectively and at $RS$ take $W,N$, using the opposite side and two cross legs at most one. Reflect and relabel $W\leftrightarrow N,\ R\leftrightarrow S$ if necessary so $Q_x\ge0$.

We justify the ray order instead of assuming a centered trapezoid. At $R$,
$$
 \cos\angle SRW\ \ge\ \frac{y^2+p}{2Dy}>\frac y2
      =\cos\angle SRQ ,
$$
since $p>\sigma y^2$. The rays to $W,Q$ are on the same side of $RS$. Therefore $Q$ is on the side of $WR$ opposite $S$, i.e. the $N$ side. Now
$$
 R_0=(b_*,F(x-2b_*))
$$
lies on the circle of radius $D$ at $W$, since $2xb_*=p$. Its ray in the upper right quadrant at $W$ is at least as steep as $WR$, since $u_1\ge b_*$. The ray $WQ$ is below $WR$ with signed argument in $(-\pi/2,\pi/2)$ since $Q_x\ge0$. All relevant differences are less than $\pi$, hence $QR_0\ge QR=1$ by the cosine rule.

Put $z_0=F(x)+F(2b_*)-F(x-2b_*)>0$. We have $(R_0)_y\ge F(x)$ since $2b_*\le x$. In the closed right half-disk about $J$ of radius $z_0$, a farthest point from $R_0$ is its bottom point $J-(0,z_0)$: expand the square, using both coordinates of $R_0-J$ nonnegative. That maximum distance is exactly one, since the displacement has absolute coordinates $b_*,F(2b_*)$. Every point in the right half with radius strictly below $z_0$ has distance strictly below one, including the case $(R_0)_y=F(x)$. Thus $JQ\ge z_0$. By the full-trapezoid scalar bound of [2210 §4][2210] recalled in [2594 §1][2594], now applied only to the two **numbers** $x,2b_*$ of product $p$,
$$
          d\ge JQ\ge z_0\ge 1-\frac{p}{2\sqrt3}.
$$
The first comparison uses that the two distinct sites are noncut isolates. Consequently $\delta<p/\sqrt3<2p/3$. In particular $r'>0$ forces this scale: (2) implies $f<v$, so some vacant jump has both doubles.

## 3. What a selected seam can see

Assume $\delta\le 2p/3$. Then
$$
 d^2\ge7/9,\qquad D^2<2d^2<1+d^2,\qquad D+d>2 .                  \tag{4}
$$
The last follows from $\delta\le 2(D+1)\sigma/3<(3-D)\sigma=1-(2-D)^2$ since $D<7/5$. Call a pair at $d$ a contact. Put $w_*=\sqrt{D^2-1/4}-\sqrt3/2$, distinct from the missing-arm count $w$. For a selected seam $Y$ at pivot $O$ let its two supports be $L,R$, of span $x<1$. Heights over their line give
$$
 \rho=OY=\sqrt{D^2-x^2/4}-F(x),\qquad
 \sigma<\rho<w_*<\min\{p/\sqrt3,3\sigma/2\}.                         \tag{5}
$$
Indeed the difference increases with $x$ and $w_*(w_*+\sqrt3)=p$.

Every contact $YT$ **except possibly to a hidden mate in the fan at $O$** has $OT=1$, and $T$ lies in the two unit disks at $L,R$. Here are the cases.

* All isolates lie in both disks. For a retained active $T$, the two supports are consecutive in $H_0$. A contact must flank them there by the angular scan of [2594 §2][2594], applied directly at $Y$. Each retained vertex has a unit-scale witness covering all sites (a seam junction, or the radial step at a fork pivot). An exterior $Y$ loses near-side endpoints by the exterior comparison. The remaining ray order is the polygon order, and the deviation from a support ray is acute by (4), so an intervening low visible vertex would contradict [1899][1899]. Thus $T$ is at most two polygon steps from both supports and belongs to both disks.
* A hidden $T$ violating a support disk must be a diameter mate of $L$ or $R$, say of $L$. The two extremes of the fan at $L$ are neither $L$ nor $R$, since $LR<1$. Both are therefore within $d$ of $Y$. The radius-$d$ disk at $Y$ clips their diameter-radius circle at $L$ in at most a short arc, since $d<D$. The intermediate $T$ is strictly inside that disk, impossible. This proves the disk assertion also here.
* Any point in both disks has height toward $O$ at most $F(x)$, hence lies strictly closer to $Y$ than to $O$. Thus $OT>d$. The only diameter mates of $O$ other than $L,R$ are its own hidden mates, and $YL=YR=1$.

For a unit-at-$O$ contact put $O=0$, $L,R=D(\cos\alpha,\pm\sin\alpha)$ and $Y=(\rho,0)$. The two disk inequalities give $T_1\ge D/(2\cos\alpha)\ge D/2$. Consequently
$$
               \delta\ge D\rho-\rho^2>D\sigma-\sigma^2=\sigma,   \tag{6}
$$
since $\rho<D/2$ by (5). Two such contacts would be separated by $\sqrt{4-(\delta/\rho+\rho)^2}>D$. Indeed
$$
 \delta\le2p/3<\sigma(\sqrt{4-D^2}-\sigma)
                <\rho(\sqrt{4-D^2}-\rho).
$$
After division by $\sigma$ the middle threshold is $\sqrt{4-D^2}>(5D-1)/3$. The squared gap times nine is $35+10D-34D^2$, decreasing for $D\ge1$, with endpoint $(20\sqrt3-31)/3>0$ at $2/\sqrt3$. The last strict comparison uses (5) and $\rho<\sqrt{4-D^2}/2$.

An own-fan hidden contact instead requires $\delta<\sigma$, since $YT\ge D-\rho>1-\sigma/2$. At most two can occur by circle intersection. This exception is real in the counting argument: **we do not charge such contacts as unit-at-pivot contacts**. In all cases there is at most one nonhidden target per selected seam, and none if $\delta\le\sigma$. If deletion removes every $d$-pair, we already have $\mu(d)\le2j_s\le n$ by distinct pivots. The stronger numerical bound (1) in this case is checked below.

### Charging hidden contacts once

All contacts from isolates to hidden leaves, **including the deleted seams**, cost at most $2H_*$ in total. In a fan with at least one hidden leaf, an isolate seeing some hidden leaf at $d$ must be unit to at least one extreme by the same short-arc clipping. If unit at just one extreme it sees the other at most $d$, and sees all hidden leaves at most $d$ by strictness of their constraints. Only the first hidden neighbor from the supported end can tie, by clipping from that neighbor to the far extreme. If unit to both, only the first and last hidden neighbors can tie, by clipping between those neighbors when distinct. These readings give at most one contact per end: for a unit partner of the extreme the distance $d$ to its adjacent hidden neighbor fixes the cosine, and all partners lie on the strict inner side of that original polygon side by the common pivot exterior test. For one hidden leaf and two supports a single hit needs only one of the two slots. Pins do not produce such hits, since they have no unit support. This argument replaces the whole $2u$ charge for those pairs in [2594 §3][2594]; it is not an additional allowance. All other contacts incident to deleted seams cost at most $j_s-Z$.

## 4. Local bounds after deletion, with no surplus hypothesis

Work on the remaining sites, but keep the original scales $D,1,d$. The preceding hidden-target charge is shared with this count. We give the local inputs of [2594 §§2–5][2594] and verify the changes; none needs the deduction of a full vacancy there. All high tests use a diameter or an actual unit, and all other distances are at most $d$. In particular an absent unit rank does not require treating the next realized length as one. For the pin cap one may work on the original set: every surviving pin is an original pin.

Write $E$ for the remaining supported noncut isolates, $C$ for cut sites and $I$ for pins. Let $H$ be $H_0$ with the cut sites inserted, and let $L_*$ count terminal leaves supporting at least two singles. Each such leaf is assigned to its unique jump.

**Strip.** The sides, witnesses and acute comparisons of [2594 §2][2594] require (4), not positive unit surplus. At an occupied jump the strip joins the opposed closed lists $(W,G,N)$ and $(R,L,S)$. Missing arms cost $w_g$. Every other internal noncut cell completes a turn or flanks a simultaneous step; there are at most two end charges when there is a single-coordinate step, and none without one. With $c_g$ cut vertices this gives $c_g-1+w_g$ as there. For singleton lists the only possible bonus requires both legs at $d$ and all arms filled; the identity in that proof gives $\delta>4(p+\delta)/9$, or $\delta>4p/5$, impossible here. The total strip cost is $c-q+w$.

**Columns.** Outside the strips the cost among active and cut sites, and from $E$ to those sites, **including the shared hidden-target charge** but not other deleted-seam contacts, is at most
$$
             t+s+b-(2k-a)-L_*+3u-\Delta_* .                       \tag{7}
$$
We spell out the reliance on [2594 §3][2594]. At an active-active flank with a diameter next to the candidate at both ends, an unused mark pays, at most $b$ outside the strips. Otherwise an intervening mark forces the marked owner to be a leaf sharing a mate with the target, by strict diagonal sum and $D+d>2$; this is a fallback in that proof. The retained fallback needs its leaf column empty of singles and without a selected ordinary junction. Remaining single, double and cut-exit assignments share the two neighbor slots at their retained center in $H$. A double or cut exit needs an empty single list there by strict angular monotonicity. Away from terminal pivots each column of $s_U$ singles costs at most $1+s_U$, saving one at $s_U\ge2$. These arguments require no lower bound on the number of occupied slots. Three details give the adjusted constants in (7).

1. Replace the isolate-to-hidden charge by $2H_*$ from §3 above.
2. A hidden leaf cannot own two active fallbacks. In the two-fallback configuration of [2594 §3][2594], the neighboring mates have span $x<1$, their other mates span $y\le1$, and $xy=p+\delta$. With $H'=\sqrt{D^2-x^2/4}$ and $z=\sqrt{d^2-(x-y)^2/4}$ the same exact subtraction gives
$$
 \frac{p-\delta}{p+\delta}
   =\frac{x(2x+y)}{4(D+H')(H'+z)} .
$$
Here $x\le d$ and $x(2x+y)\le2d^2+p+\delta\le7/3$, $H'>433/500$ and $z>\sqrt{7/9-1/4}>18/25$. The right side is less than
$$
           \frac{7/3}{4(1+433/500)(433/500+18/25)}<1/5 ,
$$
but the left side is at least $1/5$. Moreover in a hidden fan an active unit extension at a hidden mate must be an original switch, not a leg. It requires a neighboring mate with an additional diameter partner, by the adjacent-cell rule: the other end of the mark is a diameter neighbor of that neighboring mate. Only a nonleaf extreme can furnish this, to at most one adjacent hidden leaf. Thus the active fallback count there is at most $\min(h_O,e_O)$. Together with the first adjustment, the hidden contribution is $3u-\Delta_*$.
3. Each of the $2k-a$ distinct terminal pivots still saves one. Let $B$ be such a pivot, $A'$ a terminal leaf there and $P,S$ its two neighbors in $H$. As in [2594 §3][2594], $A'P,A'S,PS\le1$ including cut neighbors. For a unit ray at $B$ tying $X=P$ or $S$, put $z=BX$. The two complementary angles relative to $BX$ for the unit ray and $BA'$ have sines
$$
        \sin b_z=\frac{z^2+\delta}{2z},\qquad
        \sin c_z=\frac{z^2+D^2-A'X^2}{2Dz}
$$
and both lie in $[0,\pi/2]$. Their sine difference is at most $\sigma(z-c_*/z)/(2D)$ with
$$
         c_*=(D+1)(1-D\delta/p)\ge(D+1)(1-2D/3)>49/100 .
$$
The last quadratic decreases on $[1,2/\sqrt3]$ and the bound holds even at $231/200>2/\sqrt3$. A positive difference requires $z^2>c_*>\delta$, so $\sin b_z\le1/(2d)<3/5$ by monotonicity up to $z=d$. Passing to angle differences multiplies a positive sine difference by at most $5/4$ and never increases a nonpositive one. In particular
$$
                   b_z-c_z\le\frac{\sigma}{2D}(5z/4-c_*/z).
$$
If a single ties both neighbors, their angle differences sum to zero by splitting at each ray inside the polygon angle. The positive spans $z_1,z_2$ therefore satisfy $z_1z_2\ge4c_*/5>49/125$. As both are below one, each exceeds $49/125$. On $[49/125,d]$ the convex function $(z+\delta/z)/2$ is below $3/5$ at both ends by (4). Hence the two angles from the unit ray to the neighbors exceed $\arccos(3/5)$, so
$$
        PS^2\ge4z_1z_2\sin^2(\angle PBS/2)>
                         4(49/125)(4/5)^2>1 ,
$$
a contradiction. For a double or a cut exit, at the other neighbor the unit-ray sine becomes $z/2$, giving angle difference at most $-\sigma(D+1-z^2)/(2Dz)\le-\sigma/2$; the positive contribution on the contact side is at most $(5/4)(1-49/100)\sigma/(2D)<\sigma/2$. Thus these assignments cannot use a pivot. A pivot owns no fallback. It costs zero with no single, at most one with one single and at most two otherwise, as required in (7).

**Supported pairs and pins.** We use [2594 §§4–5][2594] on $E$ without the selected seams. The necessary local hypotheses are as follows.

* The virtual-junction comparison there uses the two-step bound at most one on $H_0$, the unit witnesses, the exterior test and the acute scan, available by §1 and (4). This localizes supported pairs to a unique jump after excluding the adjacent-pivot pair. For that exclusion the same two angular lower bounds and convex endpoint comparison apply: $D<6/5$, $\delta\le p$, and in the last case of that calculation $2\sigma^2<p/3\le p-\delta$ (the final inequality need not be strict).
* The common-support test still forbids a member of $E$ tying two members with one support in common. The bisector calculation there gives $\delta>\min\{\sigma(\sqrt3-\sigma),\sqrt3-1\}$, impossible by §3 and $\delta\le2/9$. The two-junction leaf exclusion only needs cross legs at most one and the two actual junctions within $d$. Thus the vacant internal bound before inserting pin targets is $3-j_g=1+f_g$, where $j_g=2-f_g$ counts selected sides.
* A pin sees at most two active or cut targets together by [2594 §5][2594]: the angular cap and active exclusion use $\delta\le p,\ D\le\sqrt2d,\ k\ge3$, and the cut exclusion uses its unit partner. The radial test for pin targets in $E$ and the protected-arm test for singles use the same unit comparisons and jump geometry. The resulting pooled count charges at most $i+\sum|T_g|$ by the planar diameter bound on the pins together with the target sets $T_g$, with any internal pairs charged there removed from each corresponding local expense. Its occupied local cost including $|T_g|$ is at most $\min(2w_g,4)+L_g$ as in [2594 (9)][2594], where $L_g$ counts terminal leaves with at least two singles at that jump.
* At a vacancy without pin insertion use $1+f_g$. Insertion requires both legs missing and the insertion side unselected. If exactly one side is unselected then the only possible inserted target is the opposite selected junction. Thus the cost including $|T_g|$ is at most $1+f_g+1$. With both unselected use [2594 (8)][2594], namely $1+f_g+2+L_g$. This replaces the summed missing-leg allowance by $B_*$ in (3), and $\sum L_g=L_*$.

The cost beyond the strips and columns, excluding all contacts to deleted seams, is therefore at most
$$
           3i+v+f+B_*+L_*+
                            \sum_{g\ {\rm occupied}}\min(2w_g,4).
$$
These local arguments use the original upper bounds on distances, not that some actual pair on the remaining set must attain each rank. In particular the same inequalities apply if no unit remains: sources using a unit then do not occur, the active flank starts at a diameter, and the cap for pins still uses the original set.

Adding $c-q+w$, (7) and at most $j_s-Z$ for restored contacts outside the hidden leaves, and using $\min(2w_g,4)=2+w_g-|w_g-2|$, gives exactly (1) by (2). If all $d$-pairs disappeared on deletion one can also check (1) directly: there are at most $2H_*+j_s-Z$ such pairs and
$$
 \begin{aligned}
 n'-2r'-\Omega
  &=t-k+a+3u-\Delta_*+c+s+f+3i+b+B_*+2w
                              -\sum_{g\ {\rm occupied}}|w_g-2|\\
  &\ge 2H_*
 \end{aligned}
$$
by $t\ge3k$, $c\ge2q$, and $3u-\Delta_*=2H_*+\sum_{O:h_O>0}\min(h_O,e_O)$.

## 5. The remaining zero-surplus case uses the minimum

Assume $r\ge j_s$. If $r=0$ the unit length is already rare, while for $\delta\le2p/3$ use (1). Thus suppose $r>0$ and $\delta>2p/3$. Section 2 forces every vacancy to miss at least one junction, so $f\ge v$. By (2),
$$
         r'=0,\quad j_s=r>0,\quad f=v,\quad
                        u=i=b=w=\ell=0 .
$$
In particular we have only paths, including possible three-vertex forks, and every isolate is unit-supported. Let $m$ be the minimum; (5) gives $m<w_*<p/\sqrt3$. Then
$$
 \delta/m>2/\sqrt3\ge D,\qquad 2m^2<2p^2/3<\delta,\qquad
 D-d=\frac{p+\delta}{D+d}>
                    \frac{5p/3}{1+2/\sqrt3}>p/\sqrt3>m .            \tag{8}
$$

Call the active sites $A$ and the isolates $B$. The local estimates of [2106 §§1–2][2106] give:

* a minimum pair inside $A$ must be sibling leaves (the no-common-mate test and three-edge test are pairwise, independent of any other siblings);
* each active has at most one inactive minimum neighbor;
* the minimum graph inside $B$ has maximum degree two.

Indeed $D\le2/\sqrt3<5/4$, $m<w_*$, and the last estimate uses a unit witness seeing all of $B$ within one, also when the witness is itself inactive. The sibling-separation hypothesis of that source's global theorem is **not** assumed.

Every sibling minimum pair now consists of the two leaves $L,R$ of a three-vertex component, with its own distinct pivot $O$. Charge that pair to the unused active-to-inactive minimum incidence at $O$ if there is one. Otherwise there is an inactive $Y$ with $OY=m$. Because $D-m>d$ and $Y$ is inactive, $LY=RY=1$. This seam site is isolated in the minimum graph inside $B$. In fact if $YZ=m$ there with $Z\in B$, the support sets of $Y,Z$ must overlap. If disjoint, take a unit support of each: its distance to the other isolate is at most $d$. Projecting on $YZ$ with $Y$ at zero and $Z$ at $m$ gives coordinates at least $(m+\delta/m)/2$ and at most $m-(m+\delta/m)/2$ respectively, a separation at least $\delta/m>D$. Thus say $LZ=1$. Subtract the two differences of squared distances:
$$
            |RZ^2-1|=|2(R-L)\cdot(Y-Z)|\le2m^2<\delta.
$$
Hence $RZ=1$ as well, impossible for a second common unit partner within $m$ of $Y$ (the two unit intersections are separated by $\sqrt{4-m^2}>m$). The support set of $Y$ really is just $\{L,R\}$ by §1. Distinct forks produce distinct isolated witnesses by the injection there.

If $U_0$ actives lack inactive minimum neighbors and $B_0$ isolates are isolated in this last minimum graph, there are therefore at most $U_0+B_0$ internal active minimum pairs. Adding at most $|A|-U_0$ mixed pairs and $|B|-B_0$ internal inactive pairs gives $\mu(m)\le n$. Since in every case the diameter has at most $n$ occurrences and is distinct from the supplied witness, this completes the theorem.

## Reproduction and limits

Run **python3 -IB verify.py** and compare with **replay.txt**. The supplementary rational guards and finite combinatorial checks test the arithmetic, including the larger scale, the orientation comparison, hidden fan and pin credits and summation. They do not certify arbitrary geometric realizability or replace the analytic proof. This is a family result, not an unrestricted resolution or a novelty claim.

[1899]: https://github.com/blakestone-x/math/blob/0cb944c3065cf89875358c0bc211a51baa0b023d/Erdos-132-convex-lattice/exposed-targets-pinned-distance-degree-1899/theorem.md
[1963]: https://github.com/blakestone-x/math/blob/0cb944c3065cf89875358c0bc211a51baa0b023d/Erdos-132-convex-lattice/matching-junction-locality-1963/theorem.md
[2106]: https://github.com/blakestone-x/math/blob/0cb944c3065cf89875358c0bc211a51baa0b023d/Erdos-132-convex-lattice/minimum-distance-rarity-supported-forests-2106/theorem.md
[2210]: https://github.com/blakestone-x/math/blob/0cb944c3065cf89875358c0bc211a51baa0b023d/Erdos-132-convex-lattice/two-diameter-stars-one-occupied-jump-2210/theorem.md
[2255]: https://github.com/blakestone-x/math/blob/0cb944c3065cf89875358c0bc211a51baa0b023d/Erdos-132-convex-lattice/fixed-diameter-polygon-second-rank-optimum-2255/theorem.md
[2594]: https://github.com/blakestone-x/math/blob/0cb944c3065cf89875358c0bc211a51baa0b023d/Erdos-132-convex-lattice/many-multiedge-trees-arbitrary-cuts-no-seam-2594/theorem.md
[2597]: https://github.com/blakestone-x/math/blob/0cb944c3065cf89875358c0bc211a51baa0b023d/Erdos-132-convex-lattice/seam-deletion-zero-surplus-2597/theorem.md
