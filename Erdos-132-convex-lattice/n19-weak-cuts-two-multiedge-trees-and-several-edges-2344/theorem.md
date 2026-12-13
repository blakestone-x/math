# Two multiedge diameter trees and at least two single edges, with cuts

**Theorem.** Let nineteen distinct planar sites have diameter graph a forest with exactly two nontrivial trees of at least two edges and $f\ge2$ further single-edge components. Allow arbitrary isolates. Normalize the top two distinct distances to $D>1$ and one. Suppose two diameter isolates are a unit apart (a **cut**) and the minimum $m$ satisfies
$$
               m\ge w_*=\sqrt{D^2-1/4}-\sqrt3/2.
$$
Then two distinct lengths each occur on at most nineteen unordered pairs.

The proof charges missing marks and cut contacts to jumps that would otherwise carry excess unit pairs. With consecutive single edges there are two new geometric obstructions: one selected side at a half-marked vacancy next to a cut in a specified orientation, and a full unselected vacancy with a cut and one extra arm. The latter does not need to locate that arm's diameter mate.

## 1. The original count

Assume failure. The forest has rare diameter, so all other distances occur at least twenty times. With only 171 pairs there are at most seven distances below one, called low. By [1319](https://github.com/blakestone-x/math/blob/e0f7ab32bdf9aa1a92485d96bb2af747d5e0bde4/Erdos-132-convex-lattice/rich-planar-distance-sharp-gap-1319/theorem.md), padding below the minimum by halvings if necessary, the whole set uses a palette
$$
     0<\lambda_1<\cdots<\lambda_7<\lambda_8=1<D,\qquad
                   \lambda_{j+1}\le 2\lambda_j\quad (1\le j\le7).
                                                              \tag{1}
$$

Use [1960](https://github.com/blakestone-x/math/blob/e0f7ab32bdf9aa1a92485d96bb2af747d5e0bde4/Erdos-132-convex-lattice/unit-cut-diameter-component-ledger-1960/theorem.md) §§1–2 and the **original** inequalities (3)–(4) of [2334](https://github.com/blakestone-x/math/blob/e0f7ab32bdf9aa1a92485d96bb2af747d5e0bde4/Erdos-132-convex-lattice/n19-weak-cut-arm-obstruction-and-multiedge-count-2334/theorem.md) §3, with $\beta=2,\ h=f+2$. In particular we do **not** assume the saturation conclusion for $f=1$. We recall the notation and counts.

* The actives (diameter endpoints) and cut endpoints are strictly exposed. The diameter cells follow the two forward lists from a cut. Their single-coordinate advances form blocks separated by jumps advancing both coordinates, with the rows exchanged at the wrap. A block is an entire nontrivial component.
* A jump $(U,V)\to(W,R)$ has ordinary sides $UW,VR$ and legs $UR,VW$. Its cut endpoints are in two shores between $U,W$ and $V,R$. The jump is occupied if a cut joins those shores, vacant otherwise. At an occupied jump, cuts form coordinatewise ordered cells, so first-first and last-last are actual cuts. The arm slots join the first on each shore to the starting active of the opposite shore, and the last to the ending active of that opposite shore. No other active unit contacts at the cut endpoints are possible. Even for singleton shores the two slots at the starting end and the two at the ending end are distinct.
* A noncut diameter isolate with two active unit partners selects the ordinary side between them. Only vacant jumps admit selections, at most one per side: in the tight-arc order after suppressing intermediate fan mates, all other gaps are sibling seams. Their spans $x$ are low, and the possible junction is at distance $\sqrt{D^2-x^2/4}-\sqrt{1-x^2/4}<w_*$ from the pivot. This is the weak-gap argument in 2334, including equality. Each selected site is low to every site except its two unit supports. All measurements refer to the original set; no actual fan entry is discarded.
* For the two bigger components let $t_1\ge t_2\ge2$ be the tree diameters in edges and put $L=t_1+t_2-4$. Write $u$ for the number of intermediate fan mates, $b$ for the number of missed internal marks at changes of advance type in the original word. The active count is $a=2f+6+L+u$. Write $r$ for the number of occupied jumps, $c$ for the number of cut endpoints, $g$ for the number of components of the cut graph on its endpoints, and $i$ for the number of sites with no partner at either top length. Thus $g\ge r\ge1$ and $\Delta=c-2r\ge0$.

Give each jump a **score** $s$ and **cost** $e$ as follows.
For vacancies use $F_j,A_j,B_j$ with $j=0,1,2$ selected sides and $d=0,1,2$ missing legs, respectively. Set $s=j-d,\ e=d$. For an occupied jump $C$ with $k$ missing arm slots put $s=1-k,\ e=1+k$. Let $S$ and $E$ sum these scores and costs. Then
$$
 \begin{aligned}
 S &\ge 3+\varepsilon,\qquad \varepsilon=u+b+i+(g-r),\\
 L+2u+2i+b+(g-r)+\Delta+E &\le 10-2f.                         \tag{2}
 \end{aligned}
$$
Indeed, let $J$ sum the selections, $B$ the missing legs on vacancies and $k_C$ the missing arms. Then $S=J-B+r-k_C,\ E=r+B+k_C$. The four contributions to the number of unit pairs are
$$
       a-2-u-b-2r-B,\quad c-g,\quad4r-k_C,\quad19-a-c-i+J .
$$
Their sum is at least twenty. Also $a+c+i+J\le19$, giving (2).

If all components are stars or bare three-edge paths, use [2157](https://github.com/blakestone-x/math/blob/e0f7ab32bdf9aa1a92485d96bb2af747d5e0bde4/Erdos-132-convex-lattice/mixed-diameter-hinges-and-stars-2157/theorem.md). Otherwise either some $t_s\ge4$ or a tree of graph diameter three has an intermediate fan mate. Thus $L\ge1$, $L+2u\ge2$. Since $E\ge1$, (2) implies
$$
            f=2\text{ or }3,\qquad u\le2,\qquad E+\Delta\le8-2f .
                                                               \tag{3}
$$
If $\varepsilon=0$, the bigger components are bare paths, all internal marks are present and $t_1\ge4$.

## 2. Scale and local readings

Write $p=D^2-1$. We have
$$
                              p<.106.                          \tag{4}
$$
Use two disjoint diameters of one nonstar and one diameter in each of three other components, plus a cut. These six disjoint chords cross pairwise. As in [2334](https://github.com/blakestone-x/math/blob/e0f7ab32bdf9aa1a92485d96bb2af747d5e0bde4/Erdos-132-convex-lattice/n19-weak-cut-arm-obstruction-and-multiedge-count-2334/theorem.md) §1, set
$$
 \chi=\arccos((2-p)/(2D)),\quad \psi=\arccos(1/D),
                    \quad \tau=\arccos((1+1/D)/2).
$$
Each projective gap incident to the cut is at least $\chi$. Of the other four, at least three are between components, hence at least $2\psi$; the remaining gap is at least $2\tau$ by acyclicity. This gives $\chi+3\psi+\tau\le\pi/2$. At $p=.106$ the three angles exceed $.44,.31,.21$, respectively, giving a sum with those coefficients of more than $1.58>\pi/2$. Use monotonicity; the comparisons follow by $\cos t\ge1-t^2/2$ and the rational squares in [verify.py](verify.py).

We give the local restrictions used below. They apply **only at the specified sites**, not by inferring any no-cut conclusion on a smaller set.

### Ends of bigger blocks

1. **No $F_2$** at a multiedge block. Read toward that vacancy and exchange rows if necessary to see original cells $(Z,R),(W,R),(N,S)$. The order is $W,N,R,S,Z$ up to reflection, the legs $WS,NR$ are unit, and $WN,RS,WZ$ low by the common chains at the occupied wrap. The other two pairs $ZN,ZS$ are within one since they cross components. Even if $Z$ is an intermediate leaf, these two actual selections give exactly [2302](https://github.com/blakestone-x/math/blob/e0f7ab32bdf9aa1a92485d96bb2af747d5e0bde4/Erdos-132-convex-lattice/n19-two-nonstar-diameter-trees-weak-no-cuts-2302/theorem.md) Theorem 1.
2. **If $\varepsilon=0$, no $F_1$ at the longer block.** Read the actual cells $(Z,V),(Z,R),(W,R),(N,S)$ with $WV$ the marked switch, $WS=NR=1$. The order is $W,N,V,R,S,Z$. Besides the low pairs on the two chains, $ZS,VN$ are low since $WR+ZS<WS+RZ$ and $WR+VN<WV+NR$. Apply [2309](https://github.com/blakestone-x/math/blob/e0f7ab32bdf9aa1a92485d96bb2af747d5e0bde4/Erdos-132-convex-lattice/three-diameter-one-selected-full-jump-obstruction-2309/theorem.md) §1 with the selected site on either side. In both tests the twelve unused sites may have any palette distances.

### Two vacancies separated by a single-edge block

Write the three measured terminal cells as $(Z,T),(W,R),(N,S)$, the middle one the single edge. The cyclic order is $W,N,T,R,S,Z$ up to reflection; the six induce just these diameters. The ordinary sides $ZW,TR,WN,RS$ are low, and the four outer pairs between $Z,T$ and $N,S$ are low because their components are nonadjacent for $h\ge4$. In these readings each measured selection is low to every site but its two specified supports, including to cut endpoints.

* **Triple.** If three or more sides are selected, any jump with two selections has both legs missing. For $ZW,TR,WN$ use the roles $Z,W,N,T,R,S$ of [2291](https://github.com/blakestone-x/math/blob/e0f7ab32bdf9aa1a92485d96bb2af747d5e0bde4/Erdos-132-convex-lattice/six-auxiliary-sites-three-diameter-full-legs-and-weak-no-cut-forests-2291/theorem.md) Theorem 1, starting instead at $T$ for $ZW,TR,RS$. Reverse if the right jump has two selections. Excluding the nine measured sites leaves ten; there are at most two further retained diameter mates of the letters (one inward per outer terminal edge), and at most $u\le2$ additional fan mates. Hence at least six sites are within one of all six and low to all three selections. Their mutual distances may be diameters.
* **FH, HF, TWO.** An $F_2$ cannot abut a jump with a mark. An $A_2$ cannot abut a full jump. Two $F_1$ cannot abut.
* **LAST.** If the right jump is $F_1$ and the left selects $ZW$, then $RZ=1$. Use also with the two rows exchanged and with the reading reversed.
* **FF.** A full jump with a selection cannot abut a full jump, provided five induced disjoint diameters can be chosen with the three measured ones consecutive in their direction order.

The last three bullets use the local charts of [2322](https://github.com/blakestone-x/math/blob/e0f7ab32bdf9aa1a92485d96bb2af747d5e0bde4/Erdos-132-convex-lattice/n19-weak-no-cut-diameter-forests-three-or-more-components-2322/theorem.md) §§2–3, with the coordinates of [2319](https://github.com/blakestone-x/math/blob/e0f7ab32bdf9aa1a92485d96bb2af747d5e0bde4/Erdos-132-convex-lattice/n19-weak-no-cut-long-trees-arbitrary-edge-runs-2319/theorem.md) §§2–4. For FH put the full double selection on the right and use $RZ=1$ by row exchange. For HF put the $A_2$ on the left, using $Z,W,N,T,R,S$ in roles $B,P,K,F,Q,O$ when $ZR=1$. For TWO put the right selection at $WN$ and use either $ZW$ or $TR$; for LAST both right-selection choices are included. For FF use $WN$ selected. All used slots have the stated status by the outer-pair and contact facts above. The unmeasured sites in those charts need only obey (1), allowing both upper ranks even in their mutual pairs. The cap for FH, HF, TWO is $.255$ and for LAST, FF it is $.106$, so (4) suffices.

For the extra FF inequality, ordered pairwise crossing chords turn positively in the order of their first ends, as in [2337](https://github.com/blakestone-x/math/blob/e0f7ab32bdf9aa1a92485d96bb2af747d5e0bde4/Erdos-132-convex-lattice/n19-weak-cuts-two-multiedge-trees-and-one-edge-2337/theorem.md) §1. The two full jumps at the central edge have their measured terminal diameters on either side. With five induced directions including this consecutive triple, the remaining three gaps cost at least $2\psi$ each. Hence the two measured half-gaps sum to at most $\pi/2-3\psi$, exactly the FF comparison of 2322. For $h=5$ take one edge from each block. For $h=4$ we invoke FF only when $\varepsilon=0$ and the longer path is **outside** the measured triple. Both its terminal edges are then available and induced since $t_1\ge4$. The chosen outer terminals on the vacant jumps leave no intervening chosen ends toward the central edge, and both extra edges are on the complementary portion. This supplies all five directions without assuming five components.

### A cut at a single-edge block

For an occupied jump touching the central edge $(W,R)$ call the two arm slots at that edge the **near** arms. Read the occupied jump from the left, with last-last cut $ZT$; if both near arms are present then $RZ=WT=1$. Reversal uses the original first-first cut. If the right jump is vacant with next cell $(N,S)$, the order is $W,N,T,R,S,Z$ up to reflection. The six pairs $WZ,RT,ZN,ZS,TN,TS$ are low by the arm rule: $N,S$ are in a third component. The ordinary sides $WN,RS$ are low.

* If the opposite vacancy is $F_1$ or $F_2$, at least one near arm is missing, by Cut-F of [2334](https://github.com/blakestone-x/math/blob/e0f7ab32bdf9aa1a92485d96bb2af747d5e0bde4/Erdos-132-convex-lattice/n19-weak-cut-arm-obstruction-and-multiedge-count-2334/theorem.md) §2. Use either one actual selection, ignoring a second if present. Likewise an $A_2$ forces a missing near arm by C–A₂ of [2337](https://github.com/blakestone-x/math/blob/e0f7ab32bdf9aa1a92485d96bb2af747d5e0bde4/Erdos-132-convex-lattice/n19-weak-cuts-two-multiedge-trees-and-one-edge-2337/theorem.md) §3, orienting the single mark as $WS=1$ and using both selections. The bounds are valid by (4); the other twelve or eleven sites are unrestricted beyond the common hypotheses.
* Two occupied jumps with all arms cannot meet at a single edge. In fact (3) gives $\Delta\le2$ when there are two occupied jumps, so one of their four shores is a singleton. Put that shore at $T$ by reversal and row exchange, with preceding diameter $(A,B)$ and opposite first-first cut $N,S$. The order is $W,N,T,R,S,A,Z$. The only unit pairs on these seven are $ZT,RZ,WT,NS,RN,WS,AT$. Indeed $AT$ is the singleton's remote arm. $AZ$ is on its own shore, $AR$ an occupied leg, $AW$ on the same chain at the right cut, and $AN,AS$ outside the arm slots. A unit across the cuts would be a cut between different jumps. The only diameter on the seven is $WR$. The **actual** mate $B$ of $A$ satisfies $BW,BR,BT,BN,BS,BZ\le1$: $W,R$ are in another component and the other four are isolates. This gives the C–C obstruction of [2337](https://github.com/blakestone-x/math/blob/e0f7ab32bdf9aa1a92485d96bb2af747d5e0bde4/Erdos-132-convex-lattice/n19-weak-cuts-two-multiedge-trees-and-one-edge-2337/theorem.md) §4 since $.106<1/8$. The same obstruction works with intact near arms on both sides and any singleton supplying its remote arm on one side. No other remote arm is required.

## 3. Spending the costs

An $F_2$ is between two single edges. Each of its two distinct neighboring jumps costs at least two: a vacancy has no mark by FH, an occupied jump misses a near arm. Thus $f=3$ cannot have an $F_2$. For $f=2$ this would spend all four possible units of cost. Its two neighbors have nonpositive score and the remaining jump (between the two bigger components) costs zero. By (2), $L=2$, $\varepsilon=0$, so this last jump cannot be $F_1$ at the longer path. Its score is at most zero, giving $S\le2$. Hence there is no $F_2$.

### Three single edges

Now $E\le2$. The only positive scores are from $A_2$, occupied jumps with no arm misses, and $F_1$. The first two already have one unit of cost apiece. An $F_1$ between the two bigger blocks can occur at most once and then only if $\varepsilon>0$.

For each other $F_1$ choose one incident single edge. Charge the jump across that edge as follows.

* At an occupied jump charge one missing near arm. A second demand at its other end uses a **different** slot, even at singleton shores.
* A full vacancy is excluded by FF, and $A_2$ by Triple. A vacancy with two missing legs can take two charges, one per end.
* An $A_1$ can take at most one charge. For if both ends face $F_1$, the selected side of $A_1$ meets its one unit leg at one end. Read through that end's single edge $(W,R)$ toward the $F_1$, writing the selected side $ZW$. Then the marked leg is at $W$ and $RZ$ is low, contrary to LAST.
* An $A_0$ can use its single cost for one demand; if both ends are charged its own score $-1$ cancels the other.

These charges are distinct from the costs already used by positive jumps. Consequently $S\le E+\mathbf1_{\{\varepsilon>0\}}<3+\varepsilon$, a contradiction.

### Two single edges

At any single edge the neighboring scores sum to at most one. Indeed two positive vacancies are impossible by Triple or TWO; an occupied and a vacant positive jump violate the near-arm rule, and two positive occupied jumps violate C–C. If the bigger blocks alternate with single edges, the two bounds give $S\le2$.

Thus the order is $P,Q,K,K$ with $P$ the longer of the two larger blocks and $K$ denoting a single edge. Write $q_0,q_1,q_2,q_3$ for the jumps after these blocks, respectively. We have $s_0\le1$, $s_1+s_2\le1$, $s_2+s_3\le1$, and $s_j\le1$ throughout. Therefore $S\ge3+\varepsilon$ requires
$$
           \varepsilon=0,\qquad (s_0,s_1,s_2,s_3)=(1,1,0,1).
                                                               \tag{5}
$$
Indeed if $s_2>0$ both neighbors are nonpositive; if $s_2<0$ the other three cannot suffice. Thus $P$ is a bare path of at least four edges. Both $q_0,q_3$ are $A_2$ or fully armed occupied, costing one each. The jump $q_1$ is one of these or $F_1$.

We eliminate each possibility for $q_2$.

* **Occupied with one missing arm.** The cost is two, so $E=4$, $\Delta=0$ and $q_1=F_1$. The missing arm must face $q_1$. The other end therefore has both near arms and cannot face $A_2$. If $q_3$ is occupied it has all arms and both its shores are singletons. Use one of them for the remote arm in C–C, again impossible.
* **$B_2$.** The cost is two, so again $q_1=F_1$. Read through the first single edge toward $q_1$. Either selected side of $q_2$ has the corresponding leg missing in LAST, impossible.
* **$A_1$.** Neither neighbor is $A_2$ by Triple. In particular $q_3$ is fully armed occupied. The selected side of $q_2$ meets the marked leg at one of the two single edges. Its neighbor there cannot be $F_1$ by LAST, with the same orientation as in the charge to $A_1$ above. Thus at this very end there is a fully armed occupied jump. Read from it through $(W,R)$ to the other single edge $(N,S)$, exchanging rows to put the selected side at $WN$. Since the unit leg meets that side at $W$, the mark is $WS=1$ and $NR$ is low. This is precisely C–A₁ below. In particular when both outer jumps are occupied we choose the one at the marked end, not a predetermined cut.
* **$F_0$.** Neither neighbor can be $A_2$ by HF. If $q_1=F_1$ use FF through the first single edge, with $P$ outside the triple as required in §2. Hence both $q_1,q_3$ are fully armed occupied. Since $E=3$, (3) gives $\Delta\le1$, so each of these jumps has a singleton shore. The additional scale and the C–F₀ reading are detailed next.

For this last case take the two terminal diameters of $P$, one of $Q$, and both single diameters, an induced matching of five. Add a cut at each of $q_1,q_3$. These seven chords are disjoint and pairwise crossing. In projective direction order the two cuts are separated on one portion by the two single diameters and on the complementary portion by the other three chosen diameters. Thus there are four gaps incident to cuts and three between diameters, giving $2\chi+3\psi\le\pi/2$. At $p=.08$ we have $\chi>.385,\ \psi>.27$, so $2\chi+3\psi>1.58$. Consequently
$$
                              p<.08.                            \tag{6}
$$

Take one of the occupied jumps as the left neighbor of $(W,R)$, with last-last cut $Z,T$. Exchange rows so $T$ is on a singleton shore. Let $(A,B)$ be the preceding terminal diameter and $(N,S)$ the next single diameter. The cyclic order is $W,N,T,R,S,A,Z$, with $AT=WT=1$ by the singleton, $RZ=1$ by the remaining near arm. Both legs $WS,NR$ are unit. The six pairs at the beginning of §2's cut reading are low, as are $WN,RS$. Also $AZ,AR,AW$ are low by the arm rule, occupied-leg prohibition and same-chain property at the other cut. The pairs $AN,AS$ are low because the two blocks on either side of $(W,R)$ are nonadjacent when $h=4$. The original $B$ exists but the new C–F₀ test uses neither its location nor any condition on it beyond (1).

## 4. Two seven-site tests

In both local claims take nineteen distinct planar sites with (1), minimum $m\ge w_*$, and the indicated cap on $p$. Orient the stated strictly convex order positively by reflection if necessary. All pairs among the seven **other** than the explicitly listed diameters and units must be low. The twelve other sites may use any palette ranks.

Use $F(t)=\sqrt{1-t^2/4}$ and positive quarter-turn $\mathcal J$. In both tests $WR=D$, $ZT=RZ=WT=1$, and $W,T,R,Z$ occur in that order. Write $z=WZ,\ v=p/z,\ r_0=R-W$. Then $v\le z+\sqrt3$ from $z\ge m$. The common arm of [2337](https://github.com/blakestone-x/math/blob/e0f7ab32bdf9aa1a92485d96bb2af747d5e0bde4/Erdos-132-convex-lattice/n19-weak-cuts-two-multiedge-trees-and-one-edge-2337/theorem.md) §2 is
$$
 \begin{aligned}
 D^2E_0&=(z+v)r_0/2 + F(z-v)\mathcal Jr_0,\qquad Z=W+zE_0,\\
 T&=W+zE_0/2-F(z)\mathcal JE_0,\\
 RT^2&=v^2/4+\big(F(z)-F(z-v)\big)^2 .
 \end{aligned}
$$
The signs follow from $W,R,Z$ and $W,T,Z$ respectively. The second enclosure for $zE_0$ uses $zF(z-v)=\sqrt{z^2-(z^2-p)^2/4}$.

### C–A₁

**Claim.** For $p\le .106$ the cyclic six $W,N,T,R,S,Z$ and one more site $X$ cannot satisfy
$$
                WR=NS=D,\qquad WS=ZT=RZ=WT=XW=XN=1
$$
with all other pairs low. This requires the specified placement of the one selected side; we make no claim here for the reflected location of the selection **without** changing the unit leg.

Use only the coordinates for $W,N,R,S,X$ of [2337](https://github.com/blakestone-x/math/blob/e0f7ab32bdf9aa1a92485d96bb2af747d5e0bde4/Erdos-132-convex-lattice/n19-weak-cuts-two-multiedge-trees-and-one-edge-2337/theorem.md) §3, not the other selected point. Set $a=WN,\ b=RS,\ u_0=p/(ab)$, with $0<u_0<1$ by $WR\cdot NS\le ab+WS\cdot NR<ab+1$. Then
$$
 \begin{aligned}
 i_0&=(a-u_0b)/2,\qquad j_0=(b-u_0a)/2,\quad
 g_0=\sqrt{1-i_0^2},\quad q=\sqrt{1-j_0^2},\\
 S&=(0,0),\qquad W=(1,0),\quad N=(1-ai_0,ag_0),\quad R=(bj_0,bq),\\
 X&=(1-ai_0/2-F(a)g_0,\ ag_0/2-F(a)i_0).
 \end{aligned}
$$
The other circle choice for $X$ misses the unit disk of $S$, having first coordinate at least $3/2$. With $s=u_0b/2$ and $t=(i_0+a/2)/(g_0+F(a))$, use $2X_x=s^2(1+t^2)=SX^2$ and $X_y=s(F(a)+at/2)$ by expansion. Also $NR^2=1+2p+2ab(i_0j_0-g_0q)$.

The [C–A₁ checker](ca.cpp) uses five primary low slots $WN,RS,NR,SX,RX$ and the eight additional slots $WZ,RT,ZN,ZS,ZX,TN,TS,TX$. With $I=[1/128,1]$ start at $(a,b,u_0)\in I^2\times[0,1]$. At primary depth $d\ge6$ test $z\in I$ with up to $d+1$ bisections. The population anchors are $Z,T,X$. The [replay](ca.txt) reaches depth eleven of a permitted thirteen, visiting 631,257 primary boxes and making 12,014,268 axis calls with none unresolved.

### C–F₀

**Claim.** For $p\le .08$ the cyclic seven $W,N,T,R,S,A,Z$ cannot satisfy
$$
             WR=NS=D,\qquad WS=NR=ZT=RZ=WT=AT=1
$$
with all other pairs low.

Set $W=(0,0), R=(D,0)$. Let $x=WN$, $y=RS$. Reflection of $R,S$ in the perpendicular bisector of $WN$ follows from their interchanged distances to $W,N$ and their common side of this line. Thus $W,N,R,S$ form the full isosceles trapezoid and $xy=p$. In the chosen orientation
$$
  e=\left((x+y)/2,-F(x-y)\right)/D,\qquad N=xe,\qquad S=R-ye.
$$
Indeed $R\cdot e=(x+y)/2$ and $N$ lies below $WR$. This also gives $N_x=(x^2+p)/(2D)$ and $S_x=D-(y^2+p)/(2D)$. For the common arm we intersect with $T_x=(1+D^2-RT^2)/(2D)$, $-1\le T_y\le0$, and
$$
             T=R-vE_0/2-\big(F(z)-F(z-v)\big)\mathcal JE_0 .
$$

Let $\rho=AW$. The unit circle at $T$ contains $W,A,Z$, and the cyclic order gives
$$
             A=\rho^2T/2+\rho F(\rho)\mathcal JT,\qquad
             Z=z^2T/2+zF(z)\mathcal JT .
$$
Since $\det(A,Z)>0$, $\rho>z$. Subtraction of the two chord angles gives $AZ=\rho F(z)-zF(\rho)$, as in 2337 §4. This time no bound $\rho\ge p$ and no test for a mate are applied.

The [C–F₀ checker](cf.cpp) takes $(z,x,p)\in I^2\times[0,1/9]$ with the cap $.08$, computes $y=p/x\in I$, and uses $WZ,WN,RT,RS,ZN,ZS,TN,TS$ as the eight primary low slots. At depth $d\ge5$ test $\rho$ from the lower endpoint of $z$ up to one, with up to $d+1$ bisections. The five added lows are $AW,AZ,AR,AN,AS$, using also $AR^2=D^2+\rho^2-2DA_x$. The population anchors are $Z,T,A$. The [replay](cf.txt) reaches depth eleven of sixteen, visiting 104,545 primary boxes and making 1,139,279 axis calls, with none unresolved.

### Shared certificate

Both programs use the identical [grid.hpp](grid.hpp) of [2337](https://github.com/blakestone-x/math/blob/e0f7ab32bdf9aa1a92485d96bb2af747d5e0bde4/Erdos-132-convex-lattice/n19-weak-cuts-two-multiedge-trees-and-one-edge-2337/theorem.md) §5 with seven measured sites. The primary domain splits into eight closed children; a tested extra axis must fail on **all** subintervals to reject the primary box. Integer endpoints in units of $2^{-36}$ are rounded outwards with signed 128-bit products, integer division and integer-corrected square roots. The lower bounds from $m\ge w_*$ and $m\ge1/128$ retain equality. A disjoint upward step of squared ratio greater than $4^k$ costs more than $k$ ranks; propagate these lower bounds on increasing chains, requiring a final step or steps to the unit rank. More than seven steps rejects.

At the terminal extra-axis depth greedily extracted strictly disjoint intervals in earliest-finish order enclose distinct realized low squares. With seven such intervals at primary depth at least eight, or six at depth at least ten, every further point must fit the known ranks (including both upper ranks) or at most one missing low. Test both signs for circle intersections at known distances from two anchors; with just one known anchor use its circle and the other two's perpendicular bisector. Reserve one place for the circumcenter if all three anchor distances may be missing. Check consistency of forced missing distances to all seven measured sites against one common low square. Merging only when the enclosing rectangle has diagonal below $1/128$ respects minimum separation. Fewer than twelve places rejects. This uses no other restrictions on the remaining sites; the precise clipping, projection and rounding rules are those in 2337 §5.

Both seven-site tests therefore hold. They exclude the two last alternatives in (5), proving the theorem. $\square$

## 5. Reproduction and discrete cross-check

Use GCC C++20 with assertions and Python 3 without optimization.

```sh
g++ -std=c++20 -O3 ca.cpp -o ca && ./ca | diff -u ca.txt -
g++ -std=c++20 -O3 cf.cpp -o cf && ./cf | diff -u cf.txt -
python3 -IB verify.py | diff -u ledger.txt -
```

The [supplementary ledger](ledger.txt) checks the scalar signs and a relaxation of the hand argument. Rotate the longer block to position zero and reflect so the second is at one or two. The final index flag records $\varepsilon>0$, in which case require only $S\ge4$ and allow $F_1$ at the longer block. Impose (3) on $E$, without spending any further slack. Distinguish $A_1$ by the end (L or R) where the selected side meets the marked leg, and $C$ by the two missing-arm counts. The C–C rule with one fully armed and one partly armed jump is invoked only with $E=4$, hence $\Delta=0$, and both near arms present. FF in the four-block check requires the measured central edge at position two with position zero outside the triple and $\varepsilon=0$.

Of 4,990 coarse score words before the local tests, six reach C–A₁ and two reach C–F₀ when these last tests are deferred. The eight words are printed in jump order after $P,Q,K,K$; the other counts are first rejections, not geometrically realized configurations. The argument covers neither arbitrary single-tree companions nor the unrestricted nineteen-point conjecture.
