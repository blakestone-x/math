# A multiedge diameter tree and two single edges: the weak minimum with cuts

**Theorem.** Let nineteen distinct planar sites have as their entire diameter graph a tree of at least two edges, two single-edge components and arbitrary isolates. Normalize the largest two lengths to $D>1$ and one. Suppose there is a **cut** (a unit pair of diameter isolates) and the minimum $m$ satisfies
$$
             m\ge w_*=\sqrt{D^2-1/4}-\sqrt3/2 .
$$
Then two distinct distances each occur on at most nineteen unordered pairs.

The proof reduces the three jumps to two occupied ends and four possible middle vacancies. The last test treats two selected sides with **neither** crossed leg marked. Their two diameters need not have a common midpoint: a signed midpoint displacement is retained in the interval search.

## 1. Population, slots and three scores

Suppose the conclusion fails. The acyclic diameter graph has fewer than nineteen edges, so each smaller length has at least twenty pairs. The 171 pairs allow at most eight smaller lengths. By the reduction of [1016](https://github.com/blakestone-x/math/blob/1d1a0f6e0d2fe92a229e74fe0b529409df8df5df/notes/Fathom-proof-batch-2026-12-11-1016utc.md) there are exactly nine distances, and by [1319](https://github.com/blakestone-x/math/blob/1d1a0f6e0d2fe92a229e74fe0b529409df8df5df/Erdos-132-convex-lattice/rich-planar-distance-sharp-gap-1319/theorem.md) we have the palette
$$
       0<\lambda_1<\cdots<\lambda_7<\lambda_8=1<D,\qquad
              \lambda_{j+1}\le2\lambda_j\quad(1\le j\le7).
                                                               \tag{1}
$$
Call distances below one low. In particular $m\ge1/128$. Put $p=D^2-1$. The weak inequality gives $p\le m^2+\sqrt3m$.

Use the strict-hull bounds [1014](https://github.com/blakestone-x/math/blob/1d1a0f6e0d2fe92a229e74fe0b529409df8df5df/Erdos-132-convex-lattice/n19-nine-hull-degree-1014/theorem.md) ($H\le17$ for nine distances), [1018](https://github.com/blakestone-x/math/blob/1d1a0f6e0d2fe92a229e74fe0b529409df8df5df/Erdos-132-convex-lattice/n19-h17-nine-direct-band-1018/theorem.md) (not seventeen for nine distances), [1023](https://github.com/blakestone-x/math/blob/1d1a0f6e0d2fe92a229e74fe0b529409df8df5df/Erdos-132-convex-lattice/n19-nine-h16-complete-1023/theorem.md) (not sixteen) and [1227](https://github.com/blakestone-x/math/blob/1d1a0f6e0d2fe92a229e74fe0b529409df8df5df/Erdos-132-convex-lattice/n19-h15-complete-1227/theorem.md) (not fifteen). Thus the number $H$ of strict convex hull vertices is at most fourteen. If the tree is a star, use the all-deficit corollary of [2183](https://github.com/blakestone-x/math/blob/1d1a0f6e0d2fe92a229e74fe0b529409df8df5df/Erdos-132-convex-lattice/three-diameter-stars-low-deficit-2183/theorem.md); for a bare three-edge path use [2180](https://github.com/blakestone-x/math/blob/1d1a0f6e0d2fe92a229e74fe0b529409df8df5df/Erdos-132-convex-lattice/three-components-one-hinge-2180/theorem.md), with each star there a single edge. Hence the tree is a nonstar on at least five vertices.

We use the original-set ledger of [1960](https://github.com/blakestone-x/math/blob/1d1a0f6e0d2fe92a229e74fe0b529409df8df5df/Erdos-132-convex-lattice/unit-cut-diameter-component-ledger-1960/theorem.md) §§1–2, with the weak minimum argument of [2334](https://github.com/blakestone-x/math/blob/1d1a0f6e0d2fe92a229e74fe0b529409df8df5df/Erdos-132-convex-lattice/n19-weak-cut-arm-obstruction-and-multiedge-count-2334/theorem.md) §3. We recall the details and rederive the count for **one** multiedge component.

* The actives (diameter endpoints) and cut endpoints are all strict hull vertices. A cut crosses every diameter and every disjoint unit pair. In the two forward active chains obtained by opening at a cut, the diameter pairs are coordinatewise ordered cells. A jump advances both coordinates (exchanging rows across the half-period seam), and single steps inside a component advance one coordinate. Write $L$ for the larger component, $E_1,E_2$ for the other two, and number the jumps in this order
$$
          L \ \overset{0}{\longrightarrow}\ E_1\
            \overset{1}{\longrightarrow}\ E_2\
            \overset{2}{\longrightarrow}\ L.
$$
  Jump 0 and jump 2 are called the ends.
* In $L$ let $u$ count repeats of the previous single-step type. These correspond to intermediate mates in a fan; deleting them retains the two terminal extremes and leaves a path of $t$ edges, $t$ the graph diameter of $L$. Thus $t\ge3$, and $t=3$ requires $u\ge1$. Let $a$ count the actives, $c$ the cut endpoints, $r$ the occupied jumps (jumps with cuts). Each occupied jump needs at least two cut endpoints not used at another jump. Hence
$$
      a=t+5+u\ge9,\qquad 2r\le c\le14-a\le5,\qquad r=1\text{ or }2. \tag{2}
$$
* At a jump $(U,V)\to(W,R)$ the ordinary sides are $UW,VR$, the legs $UR,VW$. At an occupied jump both legs are low. Cut endpoints lie in its two shores between $U,W$ and $V,R$. The cut cells are coordinatewise ordered, with every entry used; first-first and last-last are actual cuts. A cut endpoint can be unit from an active only by one of the four arm slots: first on a shore to starting active on the other, last to ending active on the other. The slots are distinct even on singleton shores. A missing arm is a slot not at one. The cut graph on its endpoints is a forest; write $g\ge r$ for its number of components.
* Every noncut isolate with unit partners has one or two, all active. Indeed the active unit disks have a common interior point (the midpoint of a cut) and the positive tight arcs are in retained center order, with no triple contacts as in 2334 §3. Each double, meaning an actual site with two such supports, selects a gap between successive retained centers, at most once per gap. An occupied side straddles a cut which both support rays would have to cross. Apart from ordinary sides, the gaps are seams between mates of a pivot. Their span $x$ is low since both ends are opposite their pivot across a cut. The admissible junction is at distance
$$
                 \sqrt{D^2-x^2/4}-\sqrt{1-x^2/4}<w_*
$$
  from the pivot by strict increase; the opposite intersection misses the pivot disk. Thus only vacant ordinary sides admit selections, **including when $m=w_*$**. Each selected site is low to every site other than its two unit supports.

Use $F_j,A_j,B_j$ for a vacancy with $j$ selections ($0,1,2$) and $d=0,1,2$ missing legs respectively. Give it score $j-d$. Write $C_k$ for an occupied jump with $k$ missing arms, of score $1-k$. Let $J,B,K$ sum the selections, missing legs on vacancies, and missing arms, respectively. Let $b$ count missed internal marks at switches of single-step type and let $i$ count the sites with no unit or diameter partner. The active mark slots are the $2(3-r)$ vacant legs and $a-6-1-u$ switches. Using **all original sites**, the unit count gives
$$
 \begin{aligned}
 20&\le (a-1-u-b-2r-B)+(c-g)+(4r-K)+(19-a-c-i+J),\\
 S_{\rm sum}&:=J-B+r-K\ge2+u+b+i+(g-r).
 \end{aligned}                                                   \tag{3}
$$

## 2. Reduction to four middle vacancies

### Local rules

The four-diameter and one-cut direction bound of 2334 §1 gives $p<.159$ from two disjoint diameters in $L$ and one in each other block. We invoke the following **local** rules only.

1. An end cannot be $F_2$. Read toward the vacancy from $L$; exchange rows if needed to see terminal cells $(Z,R),(W,R),(N,S)$. The order is $W,N,R,S,Z$ up to reversal, and $WS=NR=1$. The ordinary sides and $WZ$ are low by the common chains at the occupied wrap; $ZN,ZS\le1$ across components. The two selections now give [2302](https://github.com/blakestone-x/math/blob/1d1a0f6e0d2fe92a229e74fe0b529409df8df5df/Erdos-132-convex-lattice/n19-two-nonstar-diameter-trees-weak-no-cuts-2302/theorem.md) Theorem 1. Consequently $S_{\rm sum}\le1+2+1=4$ and $u\le2$.
2. With $u=b=0$ no end can be $F_1$. The original terminal run is $(Z,V),(Z,R),(W,R)$ with $WV=1$, followed by $(N,S)$ with $WS=NR=1$. The order is $W,N,V,R,S,Z$ up to reversal. In addition to the low same-chain pairs, $ZS,VN$ are low by $WR+ZS<WS+RZ$ and $WR+VN<WV+NR$. Use [2309](https://github.com/blakestone-x/math/blob/1d1a0f6e0d2fe92a229e74fe0b529409df8df5df/Erdos-132-convex-lattice/three-diameter-one-selected-full-jump-obstruction-2309/theorem.md) §1 with either selection. Rules 1 and 2 allow the remaining twelve sites any palette ranks.
3. Two jumps meeting at a single edge will be called neighbors. For two neighboring vacancies take terminal cells $(Z,T),(W,R),(N,S)$ in successive blocks, $WR$ the single edge. The strict cyclic order is $W,N,T,R,S,Z$ up to reversal; the six induce just these three diameters. The ordinary sides are low. **All four outer pairs** between $Z,T$ and $N,S$ are low: the third jump is occupied and forbids active marks between those components.

   If at least three sides are selected, a vacancy with two selections has both legs missing (Triple). Use [2291](https://github.com/blakestone-x/math/blob/1d1a0f6e0d2fe92a229e74fe0b529409df8df5df/Erdos-132-convex-lattice/six-auxiliary-sites-three-diameter-full-legs-and-weak-no-cut-forests-2291/theorem.md) Theorem 1 with $Z,W,N,T,R,S$ in roles $B,P,K,F,Q,O$ for selections $ZW,TR,WN$; start at $T$ when $RS$ replaces $WN$, reversing if the right vacancy is doubled. Of ten further sites at most $2+u\le4$ are other diameter mates of the six (at most one inward retained mate per outer edge, plus the intermediate leaves). At least six are within distance one of every active letter and low to all three doubles; their mutual pairs may be diameters.

   Also $F_2$ cannot neighbor a vacancy with a mark (FH), $A_2$ cannot neighbor a full vacancy (HF), and two $F_1$ cannot be neighbors (TWO). Use the local charts of [2322](https://github.com/blakestone-x/math/blob/1d1a0f6e0d2fe92a229e74fe0b529409df8df5df/Erdos-132-convex-lattice/n19-weak-no-cut-diameter-forests-three-or-more-components-2322/theorem.md) §§2–3 at $p<.159<.255$: put $F_2$ on the right and take $RZ=1$ by exchanging rows for FH; for HF put $A_2$ on the left with $ZR=1$, $WT$ low. TWO takes $WN$ selected on the right and $ZW$ or $TR$ selected on the left. Every named selection is low to all sites but its supports, and the unmeasured sites may take all ranks. Only the local hypotheses are used.
4. For $C_k$ next to a vacancy through a single edge, the two arms at this edge will be called near. Read from the occupied jump, with last-last cut $ZT$ and next two diameter cells $(W,R),(N,S)$. Reflection gives the order $W,N,T,R,S,Z$. Reversing the reading uses the original first-first cut. If both near arms are present then $RZ=WT=1$. We have $WZ,RT,ZN,ZS,TN,TS$ low by the arm rule because $N,S$ belong to the third component; $WN,RS$ are low as well. Therefore $F_1,F_2$ or $A_2$ would each force a **missing near arm**: use Cut-F of 2334 §2 with one actual selection for the first two; for $A_2$ use C–A₂ of [2337](https://github.com/blakestone-x/math/blob/1d1a0f6e0d2fe92a229e74fe0b529409df8df5df/Erdos-132-convex-lattice/n19-weak-cuts-two-multiedge-trees-and-one-edge-2337/theorem.md) §3 with $WS=1$, $NR$ low and both selections. These charts respectively allow twelve or eleven other sites any ranks in (1).

### Scores and the tighter cap

Suppose the middle is $F_2$. A neighboring vacancy must be $B_0$ by FH and Triple; a neighboring occupied jump has score at most zero by rule 4. A $B_0$ would leave total score at most $2-2+0=0$ (the other neighbor too is nonpositive). Thus both ends are occupied, each missing just one near arm by (3).

Otherwise every score is at most one. A positive vacancy cannot neighbor a positive score: use Triple or TWO for two vacancies, and rule 4 against $C_0$. All three scores cannot be positive since some jump is vacant by (2), and every position has at least one neighbor. By (3) there are exactly two ones and one zero.

In both alternatives
$$
             u=b=i=g-r=0,\qquad t\ge4 .
$$
An end of positive score must be $C_0$ or $A_2$ by rule 2. For the second alternative $r=1$ is impossible: if the unique occupied jump is in the middle, the two positive ends would both be $A_2$ and force two different missing arms there (or one of these vacancies would neighbor a positive middle). If it is at an end, the ones must be the two nonneighboring ends; the $A_2$ end cannot neighbor the zero vacancy, since $F_0$ violates HF and $A_1,B_2$ violate Triple. Thus **$r=2$** throughout.

The two terminal edges of the long path and the two single edges are four induced disjoint diameters. This uses $t\ge4$ and the absence of inserted leaves. Add one actual cut from each occupied jump. The six chords have distinct endpoints and cross pairwise. Their direction order modulo $\pi$ is the cyclic order of their first ends, since for positively ordered ends $P_i,P_j,Q_i,Q_j$ the determinant of $Q_i-P_i,Q_j-P_j$ is positive. The cuts are not consecutive: each portion between them contains a component and hence a chosen diameter. Thus four gaps cost at least $\chi=\arccos((2-p)/(2D))$ and two at least $2\psi=2\arccos(1/D)$ by the exchanged-head inequalities of 2334 §1. As in 2337 (3), $\chi+\psi\le\pi/4$ forces
$$
                               p<1/8.                          \tag{4}
$$
Indeed at $p=1/8$ their sum has cosine $(2-p-p\sqrt{8-p})/(2(1+p))<.70$, and both angles increase.

### Adjacent occupied jumps

If the two occupied jumps are neighbors, at least one is $C_0$. Both have both arms present at their shared single edge: this is immediate if both are positive, and otherwise the outside positive vacancy is $A_2$, forcing the sole missing arm of $C_1$ at the **other** end of that jump. By (2), at least one shore of the $C_0$ jump is a singleton (the other occupied jump already needs two sites). Orient from this fully armed jump toward the shared edge $(W,R)$, exchanging rows so its singleton is the second shore, at $T$. Let $(A,B)$ be the preceding terminal diameter, $Z,T$ the left last-last cut, $N,S$ the right first-first cut. The cyclic order omitting $B$ is $W,N,T,R,S,A,Z$ up to reversal. The actual incidences are
$$
                WR=AB=D,\qquad ZT=RZ=WT=NS=RN=WS=AT=1 .
$$
Indeed the singleton $T$ supplies both of its arms. Among the seven sites other than $B$, all unlisted distances are low: $WZ,RT,WN,RS,AZ$ by the arm rule, $AR$ by occupancy, $AW$ by the common chain at the right cut, $AN,AS$ because $A$ lies in neither block at the right jump, and the four pairs between opposite cut pairs because each cut endpoint belongs to only one jump. Moreover $B$ is within one of $W,R,Z,T,N,S$, the first two in a different diameter component and the others diameter isolates. None of this requires $AB$ in a larger tree: it may be the other single edge. These are exactly 2337 §4 (C–C), impossible at (4).

The occupied jumps must therefore flank $L$. The four remaining score rows are
$$
       (C_1,F_2,C_1),\quad
       (C_0,A_1,C_0),\quad
       (C_0,F_0,C_0),\quad
       (C_0,B_2,C_0).
                                                               \tag{5}
$$
In the first, each $C_1$ misses one near arm. The other rows follow because two positive ends must now both be $C_0$: a positive middle vacancy cannot neighbor a positive end.

## 3. Local placement and the four tests

We give separate interval certificates. They adapt the earlier coordinate and rank tests but use (4), not a smaller cap that would require extra components.

In (5) orient the single-edge cells as $(W,R),(N,S)$, reading from the left occupied jump. Let $Z,T$ be its last-last cut, $Z$ preceding $W$, $T$ preceding $R$. The cyclic order of these six letters is $W,N,T,R,S,Z$; take positive orientation by reflection. Reversal interchanges the two occupied jumps and uses the old first-first cut. The near arms are $RZ,WT$. We have $WR=NS=D$, $ZT=1$. The pairs $WZ,RT,ZN,ZS,TN,TS$ are low by rule 4; $WN,RS$ are low as well. A selected $X$ at $WN$ or $Y$ at $RS$ is low to every site other than its two named supports. Only the stated measured distances are filtered, and the other sites may use all spectrum ranks.

Write $I=[1/128,1]$, $F(x)=\sqrt{1-x^2/4}$ and $\mathcal J$ for positive quarter-turn. For $RZ=1$ put $z=WZ$, $v=p/z$, $r_0=R-W$. The first part of the following construction needs **only that one arm**:
$$
 D^2 E=\tfrac12(z+v)r_0+F(z-v)\mathcal Jr_0,\quad Z=W+zE.      \tag{6}
$$
Indeed $E$ has unit length and $r_0\cdot E=(z+v)/2$, with positive sign from $W,R,Z$. We intersect the offset with its second evaluation using $zF(z-v)=\sqrt{z^2-(z^2-p)^2/4}$. Here $v$ need not be a chord: $p\le z^2+\sqrt3 z$ gives $0\le v\le z+\sqrt3$, $-\sqrt3\le z-v\le1$. When $WT=1$ too, the order $W,T,Z$ gives
$$
 T=W+zE/2-F(z)\mathcal JE
   =R-vE/2-\big(F(z)-F(z-v)\big)\mathcal JE,\qquad
 RT^2=v^2/4+\big(F(z)-F(z-v)\big)^2.                            \tag{7}
$$

Every selected unit intersection at $WN$ is on the side of $R$. Indeed let $x=WN$; the wrong intersection has scalar product with $R-W$, measured from $W$, at most $Dx/2<D^2/2$, so it lies outside the unit disk of $R$. Similarly the selection at $RS$ is on the side of $W$.

### 3a. Full jump, two selections and one near arm

For $F_2$ exactly one near arm at the left is present. Exchange rows to make it $RZ=1$. We omit $T$ from the measured sites. Since $WS=NR=1$, reflection across the perpendicular bisector of $WN$ exchanges $R,S$ by their reversed distances and common side. With $x=WN$, $y=RS$, subtracting squares gives $xy=p$. Thus
$$
 \begin{aligned}
 W&=(0,0),\quad N=(x,0),\quad H_0=F(x-y),\\
 R&=((x+y)/2,H_0),\quad S=((x-y)/2,H_0),\\
 X&=(x/2,F(x)),\quad Y=(x/2,H_0-F(y)).
 \end{aligned}
$$
Use (6). [F2.cpp](F2.cpp) takes $(x,y,z)\in I^3$, with low slots $WN,RS,WZ,XR,YW,XY,ZN,ZS,ZX,ZY$. The population test of §4 uses $Z,Y,X$ as anchors among these seven sites.

### 3b. Half-marked jump with one selection

Both near arms are unit in the remaining rows. For $A_1$ the single marked leg meets the selected side at exactly one of its two ends. Read from the occupied jump at **that** end and exchange rows to make $X$ the selection; then $WS=1$ and $NR$ is low. This is the C–A₁ orientation of [2344](https://github.com/blakestone-x/math/blob/1d1a0f6e0d2fe92a229e74fe0b529409df8df5df/Erdos-132-convex-lattice/n19-weak-cuts-two-multiedge-trees-and-several-edges-2344/theorem.md) §4, now requiring its own larger-cap replay.

Set $a_0=WN,\ b_0=RS,\ u_0=p/(a_0b_0)$. Ptolemy gives $1+p\le a_0b_0+NR< a_0b_0+1$. Abbreviate $a_0,b_0$ to $a,b$ locally. From $NS=WR=D$ and the signs of $W,N,R,S$,
$$
 \begin{aligned}
 i_0&=(a-u_0b)/2,\quad j_0=(b-u_0a)/2,\quad
 g_0=\sqrt{1-i_0^2},\quad q=\sqrt{1-j_0^2},\\
 S&=(0,0),\quad W=(1,0),\quad N=(1-ai_0,ag_0),\quad R=(bj_0,bq),\\
 X&=(1-ai_0/2-F(a)g_0,\ ag_0/2-F(a)i_0).
 \end{aligned}
$$
For $s=u_0 b/2$ and $\ell=(i_0+a/2)/(g_0+F(a))$, expanding gives
$2X_x=s^2(1+\ell^2)=SX^2$, $X_y=s(F(a)+a\ell/2)$ and $NR^2=1+2p+2ab(i_0j_0-g_0q)$. Use (6)–(7).

[A1.cpp](A1.cpp) takes $(a,b,u_0)\in I^2\times[0,1]$. Test $WN,RS,NR,SX,RX$; from primary depth $d\ge6$ take up to $d+1$ bisections of $z\in I$, adding $WZ,RT,ZN,ZS,ZX,TN,TS,TX$. Use $Z,T,X$ as population anchors among these seven sites.

### 3c. Full unselected jump and the extra diameter mate

For $F_0$, take a singleton shore at the left occupied jump, available by (2) since both ends are occupied. Exchange rows so $T$ is its sole site, and let $AB$ be the preceding terminal diameter of $L$. Then $AT=WT=RZ=1$, and the order is $W,N,T,R,S,A,Z$ omitting $B$. The five pairs $AW,AZ,AR,AN,AS$ are low: the first is an ordinary side, the second by the arm rule, $AR$ by occupancy, and $AN,AS$ since $L$ and the other single-edge block have their own occupied jump. The diameter mate $B$ is within one of $W,R,Z,T,N,S$ by the distinct components and isolate property. We use $B$ explicitly, not just its implied inequalities.

Take $W=(0,0), R=(D,0)$ and $x=WN,\ y=RS=p/x$ as for the full trapezoid above. With (6)–(7), use
$$
 e=\frac{1}{D}\big((x+y)/2,-F(x-y)\big),\quad
 N=xe,\qquad S=R-ye.
$$
In fact $R\cdot e=(x+y)/2$ and $N$ is below $WR$. Thus $N_x=(x^2+p)/(2D)$ and $S_x=D-(y^2+p)/(2D)$. Also $T_x=(1+D^2-RT^2)/(2D)$ and $-1\le T_y\le0$.

Put $\rho=AW$. By Ptolemy, $D^2=AB\cdot WR\le AW\cdot BR+AR\cdot BW\le\rho+1$, so $\rho\ge p$. The unit circle about $T$ contains $W,A,Z$; the orientations of $W,T,A$ and $W,T,Z$ give
$$
 A=\rho^2 T/2+\rho F(\rho)\mathcal JT,\qquad
 Z=z^2 T/2+z F(z)\mathcal JT.
$$
Since $\det(A,Z)>0$ we have $\rho>z$. The chord difference gives $AZ=\rho F(z)-zF(\rho)$, and $AR^2=D^2+\rho^2-2D A_x$. Finally put $U=T-A$. Since $AT=1,\ AB=D,\ BT\le1$, the angle between $U$ and $B-A$ has cosine at least $D/2$. Its half-angle sine $h$ lies in $[0,1/2]$; try both signs in
$$
        B=A+D\big((1-2h^2)U\ \pm\ 2h\sqrt{1-h^2}\mathcal JU\big).   \tag{8}
$$

[F0.cpp](F0.cpp) takes $(z,x,p)\in I^2\times[0,1/8]$ with $y\in I$. Test $WZ,WN,RT,RS,ZN,ZS,TN,TS$. From primary depth $d\ge5$ test $\rho$ from the maximum of the lower endpoints of $p,z$ up to one, using up to $d+1$ bisections and the five lows from $A$. For surviving terminal $\rho$ intervals at $d\ge11$, test both signs of (8), up to $d$ bisections on $h$. For each distance of $B$ to $W,R,T,N,S,Z$ allow one when its squared enclosure contains one, otherwise require a low. **After** including these low slots the population filter is available again. It always uses $Z,T,A$ as anchors among the same seven, and counts the actual $B$ as one of the twelve remaining sites, not a thirteenth.

### 3d. Two selections without unit legs

For $B_2$ both $WS,NR$ are low. In these coordinates let the directions from $W$ to $R$ and from $N$ to $S$ make the positive angle $2\alpha\in(0,\pi)$ given by the strict positive order $W,N,R,S$. This is precisely the central projective gap in the six directions of §2: the two single edges are consecutive, with the cuts outside them and the two chosen terminals on the complementary portion. Four other gaps are at least $\chi$ and the last is at least $2\psi$. Consequently
$$
 \begin{aligned}
     2\alpha+4\chi+2\psi&\le\pi,\\
     a:=D\sin\alpha&\le D\cos(2\chi+\psi)
       =\frac{(2-p)^2-2(1+p)-(2-p)p\sqrt{8-p}}{2(1+p)}.       \tag{9}
 \end{aligned}
$$
This uses the directed gap, not an assumed smaller angle between unoriented lines.

Rotate so the two vectors are $(a,H_0),(-a,H_0)$, where $H_0=\sqrt{D^2-a^2}>0$. Translate to $W=0$. Write $N=(x,k)$ and $S=(b,H_0+k)$, so $b=x-a$. Put $y=2a-x$, hence $a=(x+y)/2$, $b=(x-y)/2$. Interchanging the two rows and rotating by $\pi$ interchanges $x,y$ and sends $k$ to $-k$; the near arms, both selections and every order hypothesis are preserved, with $Z,T$ interchanged. We may take $k\ge0$, including zero. Now
$$
 W=(0,0),\quad R=(a,H_0),\quad N=(x,k),\quad S=(b,H_0+k),\qquad
 WS^2,NR^2=1+p-xy+k^2\ \pm\ 2H_0k
$$
respectively. Thus $xy>p$, and $x+y>0$ makes both $x,y$ positive. Each is at most one since $WN,RS<1$. Write $C=F(x-y)$. Since $WS<1$,
$$
   k<C-H_0=\frac{xy-p}{C+H_0},\qquad
   p=xyu_0,\quad k=xys,\quad s=\frac{\eta(1-u_0)}{C+H_0},
                \qquad 0<u_0<1,\quad 0\le\eta\le1 .
$$
In particular $s\le2/\sqrt3$ since $C\ge\sqrt3/2$. With
$$
   \lambda=ys,\quad \nu=xs,\quad L_1=\sqrt{1+\lambda^2},\quad
   L_2=\sqrt{1+\nu^2},
$$
the actual sides are $WN=xL_1$ and $RS=yL_2$. Both factors are below two, so $x,y\ge1/256$ by (1). In the code the local parameter $\eta$ is called **m**, not the minimum.

For $d_x=F(xL_1)/L_1,\ d_y=F(yL_2)/L_2$ the inward signs above give
$$
 X=(x/2-\lambda d_x,\ k/2+d_x),\qquad
 Y=(x/2-\nu d_y,\ H_0+k/2-d_y).
$$
Indeed $N-W=(x,k)$ and $S-R=(-y,k)$, so the left normals have the indicated signs. Apply (6)–(7) from $W,R$ in this frame.

[B2.cpp](B2.cpp) takes $(x,y,u_0,\eta)\in[1/256,1]^2\times[0,1]^2$ and uses (9) at positive depths. The first two levels split only $x,y$, then all four primary coordinates split. The first nine lows are $WN,RS,WS,NR,XR,YW,XS,YN,XY$. From depth $d\ge4$ bisect $z\in I$ up to $d+1$ times, adding $WZ,RT$ and all eight pairs from $Z,T$ to $X,Y,N,S$. For population use $Z,T,X$ as anchors among $Z,T,X,W,N,R,S$; $Y$ is one of the other twelve even though its measured low slots have been used.

## 4. Shared certificate and conclusion

The common routines in [common.hpp](common.hpp) adapt the dyadic tests of 2334, 2337 and 2344. Here is the coverage argument in full.

**Arithmetic.** Intervals are closed multiples of $1/G$, $G=2^{36}$. All binary products use signed 128-bit integers before floor/ceiling division, with negative floor corrected; squares include zero when straddled. Reciprocal is on intervals with lower bound at least $1/1024$. Nonnegative square-root endpoints are obtained by a seed followed by integer square comparisons for the floor and one additional lattice unit at the upper end. Negative lower arguments are clamped to zero only for a required nonnegative radicand. Thus no floating-point decision is used. Endpoints are asserted below $2^{61}$ in absolute value, so sums fit signed 64 bits, products and square comparisons fit signed 128 bits. Counts in the transcript fit the counters. The low squared interval is $[1/16384,1]$; equality at one is allowed there for an enclosure only, not as a low rank. The test against $w_*^2$ is also inclusive.

**Ranks.** Sort the squared low slots by increasing upper endpoint. Taking the first interval, then the next whose lower endpoint is strictly beyond the last chosen upper endpoint, gives disjoint intervals, requiring that many distinct low ranks; reject above seven. Also whenever an interval ending at $l$ is strictly below one starting at $h$, they need rank separation at least the smallest integer $j\ge1$ with $4^j l\ge h$ by (1). Take longest-path rank offsets forward in the list. Include the cost to reach one (at least one rank, even if an upper endpoint is one). Any total exceeding seven is impossible. All slots are genuinely low: in the extra mate step we omit the slot if one is still possible.

**Population.** If seven disjoint intervals have been obtained, they enclose the seven low labels. If there are six, they enclose six distinct lows, leaving one unknown. In either case adjoin the unit square and $D^2$. Whenever this test is enabled, use the seven actual base sites specified in §3, the first three as distinct anchors. The twelve remaining sites must have feasible positions with all distances to these seven in the palette. Some ranks may already have been constrained by a site among those twelve, which does not change the necessity of this test.

For two anchors $O,F$ at distance $d_0$ use $e=(F-O)/d_0$. For every assigned pair $u,v$ of known squared radii consider
$$
       O+te\pm\sqrt{u-t^2}\,\mathcal Je,\qquad
                       t=(u+d_0^2-v)/(2d_0).
$$
With all ranks known one pair of anchors suffices. With one unknown, take each cyclic pair of anchors. For the first pair allow the remaining anchor unrestricted, and for the other pairs require the third radius unknown (otherwise the first pair already works). Also handle two unknown equal radii at $O,F$ and a known squared radius $u$ at the remaining anchor $T$ by intersecting its circle with their perpendicular bisector:
$$
         T+te\pm\sqrt{u-t^2}\,\mathcal Je,\qquad
                       t=((O+F)/2-T)\cdot e .
$$
All three unknown radii allow at most one circumcenter, reserved unconditionally in this case. Collinear distinct anchors cause no problem. If the anchor-distance lower bound is below $1/256$, the test is skipped.

Each candidate rectangle is clipped to $[-3/2,3/2]^2$ since a measured site is the origin and $D<3/2$. Against all seven, any required unknown and any slot missing every known radius must share a common squared low value. Keep the other slots unrestricted beyond meeting some known interval. A family of rectangles whose enclosing rectangle has diameter strictly below $1/128$ holds at most one site; the code merges only on this test. Thus a final count below twelve, including any circumcenter reserve, is a contradiction. Reaching twelve simply passes this necessary test. The code may skip population testing in coarse boxes and uses it only at primary depth at least eight for seven disjoint intervals or ten for six, on the appropriate completed coordinates.

**Exhaustion.** Every split gives both closed children in each split coordinate, sharing the dyadic midpoint (rounded down on the integer grid). A primary box survives an extra coordinate if either child survives, so short-circuiting a successful branch is conservative. All roots and depth schedules are specified above; allowed primary depths are $12,13,16,15$ for $F_2,A_1,F_0,B_2$ respectively. No passing box reaches any of those limits.

The four transcripts are [F2](F2.txt), [A1](A1.txt), [F0](F0.txt), [B2](B2.txt). In this order the primary counts are 120,369; 764,129; 207,753; 1,193,189. Maximum depths are 11, 12, 11, 10. All unresolved counts are zero. Thus all four alternatives (5) are excluded, proving the theorem. $\square$

Run GCC C++20 with assertions, and Python 3 for the supplementary score check:

```sh
set -e
for f in F2 A1 F0 B2; do
    g++ -std=c++20 -O3 "$f.cpp" -o "$f"
    ./"$f" > "$f.out"
    diff -u "$f.txt" "$f.out"
done
python3 -IB ledger.py >ledger.out
diff -u ledger.txt ledger.out
```

The [score check](ledger.py) counts omitted arms at the two ends of each occupied jump separately. Among 172 coarse score words after the end $F_2$ ban and (3), it verifies the zero-slack reduction, checks the adjacent C–C near-arm pattern in eight words and recovers exactly the four rows of (5); see [ledger.txt](ledger.txt). This discrete check is supplementary, not a verification of the geometry by itself.

The proof concerns exactly the specified three components at nineteen sites with a cut and the weak minimum. It gives neither an unrestricted nineteen-point result nor a conclusion about a two-component forest.
