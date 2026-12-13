# Ten distances with cuts: a compulsory unmarked jump in a run of single edges

Let $n\ge21$ distinct planar sites have largest two distances $D>1$ and one, minimum $m$, and a diameter forest with $h\ge3$ nontrivial components. Assume at least two of these components are single edges, and a **cut** (unit pair of diameter isolates) is present. Suppose
$$
         m\ge w=\sqrt{D^2-1/4}-\sqrt3/2,
                \qquad \#\{\text{distinct distances}\}\le10.
$$
For $n=21,22$ omit the last condition. A distance is rare if at most $n$ unordered pairs realize it.

**Theorem.** Either there are two different rare distances, or $h\ge4$ and the following pattern occurs. Use the cyclic order of nontrivial diameter components along the diameter word. Two successive single-edge components are joined by a vacant jump with **neither crossed leg unit, but both sides selected** (type $B_2$). At one of these two single edges the *other* incident jump has one of three specified local signatures:
 
* a fully marked vacancy with one side selected ($F_1$);
* two present facing cut arms, with an additional unit at the near pair ($C^+$);
* a half-marked vacancy with a selection facing that edge ($V$).

Definitions and the stronger necessary run condition are given below. In particular the rarity conclusion holds for $h=3$, for separated single edges, and even for arbitrary runs of single edges without a $B_2$ between two of them. This does **not** exclude the displayed remaining interfaces or cover two-component forests. The case of exactly one single edge for $h\ge3$ is separate, in [2367](https://github.com/blakestone-x/math/blob/935b5112fca62e59d2783b150a7000d8697c44f7/Erdos-132-convex-lattice/ten-label-weak-cuts-one-edge-and-multiedge-trees-2367/theorem.md).

## 1. The original count and its signs

Suppose the two rare distances do not exist. The diameter is rare by acyclicity, hence all other distances occur at least $n+1$ times. At $n=21,22$ there are at most nine such lengths since respectively $210-2<220$ and $231-2<230$ pairs could be nondiameters. Write $p=D^2-1$ and call lengths below one low. By [1319](https://github.com/blakestone-x/math/blob/935b5112fca62e59d2783b150a7000d8697c44f7/Erdos-132-convex-lattice/rich-planar-distance-sharp-gap-1319/theorem.md) and padding below the minimum by halvings if needed, there is a common list
$$
      0<\lambda_1<\cdots<\lambda_8<\lambda_9=1<D,\qquad
                      \lambda_{j+1}\le2\lambda_j\quad(1\le j\le8).        \tag{1}
$$
All distances occur in the list including $D$; padding does not change the true minimum.

There is a nonstar tree, since all stars are covered by [2157](https://github.com/blakestone-x/math/blob/935b5112fca62e59d2783b150a7000d8697c44f7/Erdos-132-convex-lattice/mixed-diameter-hinges-and-stars-2157/theorem.md) for $h\ge4$ and by the all-deficit corollary of [2183](https://github.com/blakestone-x/math/blob/935b5112fca62e59d2783b150a7000d8697c44f7/Erdos-132-convex-lattice/three-diameter-stars-low-deficit-2183/theorem.md) for $h=3$. The all-order scale lemma of [2334](https://github.com/blakestone-x/math/blob/935b5112fca62e59d2783b150a7000d8697c44f7/Erdos-132-convex-lattice/n19-weak-cut-arm-obstruction-and-multiedge-count-2334/theorem.md) §1 gives $p<.159$. When $h\ge4$ we have
$$
                               p<.102.                                   \tag{2}
$$
Indeed choose two disjoint diameters in the nonstar, one diameter in each of three further components and a cut. As in that lemma, these pairwise crossing disjoint chords have distinct directions modulo $\pi$. Exchanging heads of consecutive vectors (oriented to make their projective gap) preserves their sum. Both exchanged lengths are at most one at either cut gap and at any gap between components. For the one possible same-component gap at most one exchanged length could be $D$, by acyclicity. So the two cut gaps are at least $\chi=\arccos((2-p)/(2D))$, at least three other gaps are at least $2\psi=2\arccos(1/D)$, and the remaining one is at least $2\tau=2\arccos((1+1/D)/2)$. This gives $\chi+3\psi+\tau\le\pi/2$. At $p=.102$ we have $D>1.04976$, and respectively $\chi>.441,\ \psi>.309,\ \tau>.218$ by comparing $1-t^2/2+t^4/24-t^6/720\le\cos t$ at these three rational arguments with the corresponding cosine at $D=1.04976$. Their required sum exceeds $11/7$ and all three angles increase with $D$.

**Cells and supports.** Use [1960](https://github.com/blakestone-x/math/blob/935b5112fca62e59d2783b150a7000d8697c44f7/Erdos-132-convex-lattice/unit-cut-diameter-component-ledger-1960/theorem.md) §§1–2 on the original set. Both the actives (diameter endpoints) and all cut endpoints are strictly exposed. Each cut crosses every diameter and every disjoint unit pair. On the two forward chains at a cut, pairs within one chain are low. The diameter cells advance one coordinate at a time within component blocks, both at a jump separating successive blocks, including the exchange of rows at wrap. At a jump $(W,R)\to(N,S)$ its sides are $WN,RS$ and its crossed legs are $WS,NR$.

A jump is occupied if cuts join the two open side gaps, vacant otherwise. The cut pairs at an occupied jump are coordinatewise ordered; in particular first-first and last-last along the two shores are actual pairs. The only possible active unit partners at its cut endpoints are the opposite starting active for the first on each shore, and the opposite ending active for the last. A singleton can use both arms. Neither crossed leg is unit. All active unit pairs belong to vacant crossed-leg slots or to switch slots between unlike consecutive singles inside a block.

A diameter isolate not in any cut has at most two unit partners, all active. If it has two it selects a unique side of a vacant jump; no side can be selected twice. Here is the justification, as in [2367](https://github.com/blakestone-x/math/blob/935b5112fca62e59d2783b150a7000d8697c44f7/Erdos-132-convex-lattice/ten-label-weak-cuts-one-edge-and-multiedge-trees-2367/theorem.md) §3. The midpoint of a cut gives interior to the intersection of the active unit disks. By [2255](https://github.com/blakestone-x/math/blob/935b5112fca62e59d2783b150a7000d8697c44f7/Erdos-132-convex-lattice/fixed-diameter-polygon-second-rank-optimum-2255/theorem.md) §2 and [1964](https://github.com/blakestone-x/math/blob/935b5112fca62e59d2783b150a7000d8697c44f7/Erdos-132-convex-lattice/diameter-matching-support-budget-1964/theorem.md) §§1–3 the boundary arcs are ordered by their centers after suppressing strict intermediate fan mates (leaves); this shortens like single steps without changing the sides of the jumps. A double selects a transition between successive centers. The nonjump transitions are sibling pairs of span $r<1$ by a cut. Of their unit junctions the far one misses the pivot disk and the near one has pivot distance
$$
             \sqrt{D^2-r^2/4}-\sqrt{1-r^2/4}<w.
$$
This rules out both, including when $m=w$. The two supports on an occupied side would straddle a cut that both support edges would have to cross. Each actual selection has **all other contacts low**, since any unit between isolates is a cut.

**Ledger.** Write $f$ for the number of single-edge components and $\beta=h-f$ for the other nontrivial components. Let $u$ count singles repeating the preceding single type, $k$ the missing switch marks, and $i$ the number of isolates without a unit partner. For a vacant jump $J$ let $j_J$ count selected sides and $b_J$ missing crossed legs. Write $F_j,A_j,B_j$ for $j$ selections with respectively zero, one, two legs missing. For an occupied jump let $\ell_J$ be its missing arms and $g_J$ the number of components of the cut graph there on its incident endpoints. Define
$$
 d_J=
 \begin{cases}
 1-j_J+b_J&\text{vacant},\\
 \ell_J+g_J-1&\text{occupied}.
 \end{cases}
$$
The unit count satisfies
$$
                 \mu(1)-n=f-u-k-i-\sum_J d_J .                           \tag{3}
$$
Indeed with $q$ occupied jumps the identity of [1960](https://github.com/blakestone-x/math/blob/935b5112fca62e59d2783b150a7000d8697c44f7/Erdos-132-convex-lattice/unit-cut-diameter-component-ledger-1960/theorem.md) is $\sum j_J+2q-\sum g_J-i-\beta-u-k-\sum b_J-\sum\ell_J$ for the left side. This uses $q+(h-q)=h=\beta+f$. The vacancy costs are
$$
\begin{array}{c|rrrrr}
 d_J&-1&0&1&2&3\\\hline
 \text{types}&F_2&F_1,A_2&F_0,A_1,B_2&A_0,B_1&B_0.
\end{array}
$$
We call the three vacancies of cost one **neutral**. At a single edge a facing occupied jump is called $C$ if both arms to the edge are present; it is $C^+$ if in addition some endpoint of the near cut pair (first-first or last-last as appropriate) has a further unit partner beyond its arm and cut mate.

## 2. Two selections with at least one leg

A vacancy of type $F_2$ must lie between two single edges. Indeed if the last diameter at either multiedge block is $(W,R)$, take its preceding diameter $(Z,R)$, exchanging the two coordinates or reversing the reading as needed. Write $(N,S)$ for the diameter across the jump. In the strict convex order $W,N,R,S,Z$ the marked legs are $WS=NR=1$, and $WN,WZ,ZN,RS$ are low from the chains at a cut. The strict diagonal-sum comparison $WR+ZS<WS+RZ$ gives $ZS<1$. The two actual selections have exactly the two required contacts each and are low to all further sites. Hence [2341](https://github.com/blakestone-x/math/blob/935b5112fca62e59d2783b150a7000d8697c44f7/Erdos-132-convex-lattice/ten-label-full-diameter-jump-obstruction-2341/theorem.md) applies with these five and the two selections plus any fourteen further sites; $p<.159<1/3$.

There is a further rule at any single edge:
$$
 F_2\text{ or } A_2\ \Longrightarrow\
 \text{the opposite face is }B_0\text{ or has both facing cut arms missing}.       \tag{4}
$$
Here and below the opposite face means the **other jump at the same single edge**. Use the four active ends of the tested vacancy and both its selections as the six sites of [2359](https://github.com/blakestone-x/math/blob/935b5112fca62e59d2783b150a7000d8697c44f7/Erdos-132-convex-lattice/ten-label-double-selection-order-and-shared-palette-2359/theorem.md): the two sides are low, the diagonals diameters, and one or both crossed legs unit. Reverse the order and swap rows if necessary to place a present leg at $BQ$. Any selection at the opposite vacancy would supply the additional site of that theorem, being unit to just one of the four and low to the other three and the two selections. The same holds for the exterior end of a marked leg there, or a cut endpoint carrying a facing arm. Indeed an occupied jump's arm is to the opposite row only; its other possible arm is to the exterior component. For exterior actives at two vacancies the two outside components are nonadjacent if $h\ge4$; if $h=3$ the third jump is occupied and has no legs. Thus the helper cannot have a second unit or a diameter to the four tested sites. The helper is distinct and the selections are low to all fourteen further sites. In the unequal half-marked case needing no helper there are fifteen further sites. This verifies the literal alternatives of [2359](https://github.com/blakestone-x/math/blob/935b5112fca62e59d2783b150a7000d8697c44f7/Erdos-132-convex-lattice/ten-label-double-selection-order-and-shared-palette-2359/theorem.md), proving (4).

## 3. Six local incompatibilities

Throughout this section a central single edge is $WR$. Write $F$ for either fully marked vacancy $F_0$ or $F_1$. We need the following exclusions, proved by the measurements here and the certificate in §4:
$$
\begin{array}{c|c|c|c}
 \text{mode}&\text{right face}&\text{left face}&\text{range used}\\\hline
 0& F_1 & F   &h\ge3\\
 1& F_1 & C   &h\ge3\\
 2& C^+ & C   &h\ge3\\
 3& C^+ & F   &h\ge4\\
 4& V   & C   &h\ge4\\
 5& V   & F   &h\ge4
\end{array}                                                               \tag{5}
$$
**In modes 1 and 4 the left face may also be $V$ for $h\ge4$.** At a vacancy between two single edges of type $A_1$, precisely one end is called facing, or $V$. If the adjacent edge after $WR$ is $OS$, the leg $WS$ is present and the selected site uses $RS$, then the $WR$ end is facing: the selection contains the *remote* endpoint of the marked leg. Interchange rows or reverse the vacancy to obtain the other readings. Exactly one endpoint of the marked leg belongs to the selected side, giving the stated uniqueness.

### Actual neighboring pairs

Orient $WR$ horizontally from $W=(0,0)$ to $R=(D,0)$. Read the next pair $N,S$ on the right and the preceding pair $Z,T$ on the left. At an $F$ use the actual neighboring diameter, and at a $C$ use the nearest cut pair, first-first on the right or last-last on the left. These are four distinct sites, distinct also from $W,R$. Reversing the cyclic reading places the designated face on the right. The two row names are free up to simultaneous exchange. By the lifted order the six sites have convex order $W,N,T,R,S,Z$ up to reversal; reflect to make it positive. In particular $N$ is below $WR$, $Z$ above. The measurements are
$$
   WR=D,\qquad RN=WS=RZ=WT=1,\qquad
   NS,\ ZT=
     \begin{cases} D&\text{on an } F,\\1&\text{on a } C,\end{cases}       \tag{6}
$$
with all eight other pairs low. Indeed $WN,RS,WZ,RT$ are low by the arm or chain rules. The two exterior pairs see each other only at low lengths. For two vacancies this follows as in (4); cut endpoints from different jumps cannot make another cut, and a cut endpoint's possible arms reach neither site in the opposite exterior block. The left and right pairs are each treated according to their own type in (6).

For modes 0 and 1 exchange rows so the seventh point $X$ selects $WN$. It has $XW=XN=1$ and low distance to **every** other site. For modes 2 and 3 choose the additional partner in $C^+$ and exchange rows so it is $O$ with $SO=1$. On that shore $O$ follows $N$: it is either another cut endpoint in the same gap as $N$, or the ending active after $N$ when $S$ carries its far arm. Thus $W,N,O,S$ occur in that positive order. All other contacts of $O$ to the six are low:

* $NO$ is within the shore or between a cut endpoint and a same-shore active. $WO,RO$ are low because a later cut endpoint cannot use a starting arm, and the exterior active has no marked leg at this occupied jump.
* In mode 2 the left cut endpoints cannot reach this extra site in the right jump or component. In mode 3, $h\ge4$ makes the exterior active components nonadjacent; the arm rule suffices when $O$ is itself a cut endpoint.

### A measured substitute, not an extra cut

Read a facing $A_1$ on the right as in the definition of $V$. Here $OS=D$, $WS=1$, $RO<1$, $WO,RS<1$. Denote the selection at $RS$ by $N$. It has $RN=SN=1$ and all remaining contacts low. This gives (6) with $NS=1$; the extra site $O$ has **$SO=D$**, all five other contacts to the six low. In particular $O$ and $S$ are the two ends of a single-edge component, with no other diameter contacts. All cross-pairs to the opposite exterior sites are low, by the same nonadjacency and arm rules and the actual selections' contact lists. This also applies with two facing vacancies. When a facing pair plays the left role in modes 1 or 4 its actual remote mate is not needed as an anchor, and no low or unit upper restriction is placed on auxiliary contacts to either member of the left pair.

Here are the signs for this substitution. In the actual hull $W,O,R,S$ are positively ordered, $O$ below the line and $S$ above. Put $y=RS$, $\alpha=\arccos(y/2)$. The unit junction $N$ at $RS$ must be on the same side of $RS$ as $W$. Otherwise its squared distance to $W$ exceeds $1-y^2/4+y^2/4=1$, since the midpoint of $RS$ is at distance at least $D-y/2>y/2$ from $W$. Now
$$
 \cos\angle WRS=(p+y^2)/(2Dy)>y/2,\qquad
 \cos\angle WSR=(y^2-p)/(2y)<y/2.
$$
At $R$ the ray $RN$ turns from $RS$ toward $RW$ by $\alpha$, past $RW$, so $N$ lies below $WR$. At $S$ the ray $SN$ is strictly between $SW$ and $SR$, so $W,N,S$ have positive orientation. Further
$$
 \cos\angle RSO=(y^2+D^2-RO^2)/(2Dy)>y/2 .
$$
Thus $SO$ lies between $SN$ and $SR$ (the actual convex order puts it on that side). In particular $W,O,S$ is positively oriented and $v=WO>x=WN$, since
$$
                     v^2>(D-1)^2+D x^2
$$
by $\angle WSO>\angle WSN$ and the cosine law. The left substitute has the reflected signs. Only these pair data and signs are used; the substituted pair is never treated as a cut in the count or the crossing rules.

## 4. Exact interval proof of (5)

The six modes of [verify.cpp](verify.cpp) use $p\le.159$ for 0–2, $p\le.102$ for 3–5. We detail the necessary enclosures, including all restrictions on auxiliary sites.

### Three base parameters

Let $J$ denote positive quarter-turn, $F(t)=\sqrt{1-t^2/4}$ for the formulae below, and set
$$
 \begin{aligned}
 x&=WN,\quad z=WZ,\quad a=p/x,\quad d=p/z,\\
 f_x&=F(x),\quad g=F(x-a),\qquad f_z=F(z),\quad H=F(z-d),\\
 e&=((x+a)/(2D),-g/D),\qquad r=((z+d)/(2D),H/D).
 \end{aligned}
$$
The prescribed units to $R$ fix the projections of $N=xe$ and $Z=zr$, with the indicated signs. In the frame $e,Je$, $R$ has coordinates $((x+a)/2,g)$. If $NS=D$, $S$ has $((x-a)/2,g)$ by $WS=1$ and orientation. If $NS=1$ it has $(x/2,f_x)$ instead. Thus with $C=S-R$, $E=T-R$,
$$
 \begin{aligned}
 B&=a\left(-e/2+\frac{a-2x}{4(f_x+g)}Je\right),\\
 C&=\begin{cases}-ae&NS=D,\\ B&NS=1,\end{cases}\\
 E&=\begin{cases}-dr&ZT=D,\\
 d\left(-r/2-\dfrac{d-2z}{4(f_z+H)}Jr\right)&ZT=1 .
 \end{cases}
 \end{aligned}                                                            \tag{7}
$$
The numerator of the perpendicular term in $B$ follows by rationalizing $f_x-g$; the left formula is reflected. In modes 0–1 we have $X=R+B$, since the junction at $WN$ lies on the side of $R$ by the same midpoint test used above. Consequently $XR=XS=|B|$ there. Always $|B|<1$; in the other modes it is just $RS$. A full pair requires $a\le1$ from $RS<1$, and a unit pair requires $a\le2$ from $|B|\ge a/2$. The analogous bounds apply to $d$.

The eight low squared slots are
$$
 x^2,\ |C|^2,\ z^2,\ |E|^2,\ |Z-N|^2,\ 
 1-p-2E\cdot N,\quad 1-p-2C\cdot Z,\quad |C-E|^2.
$$
The dot products give $NT^2,SZ^2$ using $RN=RZ=WT=WS=1$. Modes 0–1 add $|B|^2$, $1-p-2B\cdot Z$, $|B-E|^2$ for the other low contacts at $X$.

### Extra partner in modes 2–5

Write $v=WO$, $\delta=SO^2-1$ (zero in 2–3 and $p$ in 4–5). Since $W,O,S$ have positive orientation and $WS=1$,
$$
        a_0=(v^2-\delta)/2,\quad b_0=\sqrt{v^2-a_0^2},\qquad
        O=a_0S-b_0 JS .
$$
In this same frame $N=(x^2/2)S-x f_x JS$. Add these five low squared slots:
$$
       v^2,\quad (a_0-x^2/2)^2+(b_0-x f_x)^2,\quad
       D^2+\delta+2C\cdot O,\quad 1+\delta+2(C-E)\cdot O,\quad |Z-O|^2.
$$
The dot products are $RO^2,TO^2$ since $|O|^2-2S\cdot O=\delta$. In modes 2–3 the chord formula on the unit circle centered at $S$ gives $NO=v f_x-xF(v)$: $W,N,O$ occur on its minor arc in order, with total angle below $\pi/3$ as $WO<1$. Indeed the actual order places $SN$ between $SW,SO$. If the two successive half-angles from $SW$ to $SN$ and $SW$ to $SO$ are $\alpha_0<\beta_0$ respectively, then
$$
      \frac{v-x}{NO}
         =\frac{\cos((\alpha_0+\beta_0)/2)}
                {\cos((\beta_0-\alpha_0)/2)}\ge\sqrt3/2>.86 .
$$
The verifier can intersect the expanded squared slots with direct enclosures and apply this lower bound for $v-x$. Modes 4–5 require only $v\ge x$ as proved above.

### Rank and population tests

Use squared distances. For each box let $\eta$ be the larger of $1/65536$ and the lower endpoint for $w^2$. The first term follows from (1). Clip low slots to $[\eta,1]$ and reject any empty interval. The primary slots and those used in extensions are tested as follows.

* **Stabbing.** As in [2367](https://github.com/blakestone-x/math/blob/935b5112fca62e59d2783b150a7000d8697c44f7/Erdos-132-convex-lattice/ten-label-weak-cuts-one-edge-and-multiedge-trees-2367/theorem.md) §2 sort by upper endpoint and clip to $[1/65536,1]$. Keep the last stab $b$, initially zero. Skip any interval already reached by $b$. For one not reached, with upper endpoint $t$, place a first stab at $t$ or a next stab at $\min(4b,t)$; repeat until reaching the interval. Reject more than eight stabs or a last one satisfying $4^{9-j}b<1$ after $j$ stabs. The $j$-th stab dominates the $j$-th true squared rank: if a further stab is needed, every previous true rank is too small by induction, and the next rank is bounded by $t$ and, after the first, by $4b$. This covers the intermediate stabs too. Upper-end clipping preserves sorted order.
* **Known slots.** From the primary low slots of the seven sites, greedily take disjoint intervals in earliest-ending order; require strict separation. The resulting $k'$ intervals must contain distinct low ranks. More than eight is impossible. All modes need at least fourteen more sites. Their contacts to $W,R$ are at most one because $WR$ is a single-edge component. In modes 0–1 each contact to $X$ must be low. In 2–5 each contact to $N,S$ is at most one: actual cut endpoints in 2–3, and a noncut selection and the active with its only diameter partner already among the anchors in 4–5. All other auxiliary contacts may use any listed rank, in particular **both** upper ranks at either of $Z,T$ and at $O$.
* **Eight known.** If $k'=8$ the intervals with $1,D^2$ enclose the palette. For distances squared $l,b$ to $W,R$ try all $9^2$ ordered choices from the first nine intervals. The coordinates satisfy $\xi=(l-b+D^2)/(2D)$, $\upsilon^2=l-\xi^2$. Reject strictly negative upper bounds for $\upsilon^2$, otherwise keep both signs and test the five other contacts for overlap with their allowed intervals. Fewer than fourteen surviving pair-sign choices rejects: for the fixed true palette each gives at most one site, even if we count a tangency twice.
* **Spatial cover.** For $k'<8$ start from $[-2,2]^2$, containing every site. On each square test the seven contacts against $[\eta,D^2]$ and the above upper bounds. Add any forced low slots, including contacts missing both upper ranks, to the primary ones and repeat stabbing. An infeasible square is discarded. For a remaining square of diagonal strictly less than $\sqrt\eta$, merge with an existing rectangle if their enclosing rectangle retains that strict bound. Otherwise start a new rectangle if the side is strictly less than $\sqrt\eta/16$. If neither action applies, bisect both coordinates. Reaching fourteen rectangles or exceeding 20,000 visits is inconclusive. A completed cover of fewer than fourteen rejects since every rectangle holds at most one true site.
* **Shared missing ranks.** On an inconclusive cover, when enabled, use a second pass as in [2359](https://github.com/blakestone-x/math/blob/935b5112fca62e59d2783b150a7000d8697c44f7/Erdos-132-convex-lattice/ten-label-double-selection-order-and-shared-palette-2359/theorem.md) §3. Record each surviving small square with its assigned rectangle index, before merging can enlarge its coordinate bounds. For every contact interval missing the known slots and having no permitted upper-rank overlap, record which of the sixteen closed bins $[j/16,(j+1)/16]$, $0\le j<16$, it meets. This only omits constraints when a high rank is allowed by the test. More precisely the code may also ignore a contact whose interval reaches the diameter whenever its budget is above eight; this can only relax the test. Try all nondecreasing tuples of $8-k'$ bin indices with repetition. For each **same tuple across all sites**, count distinct rectangle indices having a square whose every recorded mask meets the tuple. A true set can mark one rank per known slot and put all other low ranks in such a tuple, so failure to reach fourteen for every tuple rejects. Hitting 64 rectangles, attempting more than 1,000 recorded squares or exceeding 20,000 visits is inconclusive.

### Complete replay

Start with $[1/256,1]^2\times[0,3/16]$ for $x,z,p$ and reject outside the respective scale caps by strict inequalities. Unresolved boxes split in all three coordinates to depth sixteen. In modes 0–1 run population from depth six. In modes 2–5 from primary depth four, search the local interval for $v$ from the lower endpoint of $x$ (plus $.86\sqrt\eta$ rounded down in modes 2–3) to one, bisecting with common midpoint. Apply the extra slots at each node, population when the width is at most the primary $x$ width and optionally at local depth at least nine when primary depth is at least ten. If any subinterval remains possible the primary box is retained for subdivision. Spatial covers start only at primary depth nine with at least six known, or depth ten otherwise. Missing-bin refinement is used from depth ten with at least four known when the first cover was inconclusive.

The endpoint arithmetic uses units $2^{-34}$, exact sums with magnitude guards below $2^{61}$, all four product extrema and outward shifts in signed 128 bits, and positive reciprocals rounded down and enlarged by one unit above. Square-root seeds are corrected by exact integer squares and enlarged by one unit above. Clipping negative lower endpoints of squares or radicands to zero is safe at actual sites. Every denominator is positive: in (7), in particular, $f_x,f_z\ge\sqrt3/2$. Primary widths $255\cdot2^{26}$ and $3\cdot2^{30}$ allow all splits; local bisection uses a shared integer midpoint and only splits widths larger than the current $x$ width. Spatial splits are checked; sides below $1/4096$ suffice to start a rectangle. Compile with assertions enabled:

    g++ -O3 -std=c++20 verify.cpp -o verify
    for mode in 0 1 2 3 4 5; do ./verify "$mode" || exit 1; done > actual.txt
    diff -u replay.txt actual.txt

Each flag is independently runnable. The [six replay rows](replay.txt) have zero open primary boxes, proving (5).

## 5. The charge on each run

Work in (3), where rarity failure requires
$$
                  u+k+i+\sum d_J\le f-1 .                              \tag{8}
$$
We assign contributions of jumps to incident single-edge components. A vacant jump between two single edges gives $d_J/2$ to each, **including** a negative half to each for $F_2$. With only one incident single edge give the whole cost to that one. Vacancies with none cost nonnegatively by §2. At an occupied jump assign each missing arm to its own face, retaining arms at multiedge faces as available budget too. There is one adjustment:

* Every $C$ face at a single edge that is not $C^+$ receives a half. Indeed the near cut has no other incident cut, hence is an isolated edge in the cut graph. If $g_J>1$, take this half from $g_J-1$; even two such faces together cost only one. If $g_J=1$, the near pair is the whole jump's cut graph. Its two far arms must both be missing since otherwise the additional partner exists. Transfer a half from their two units, leaving at least $3/2$ at the far face. This transfer cannot be needed at both ends of the same jump.

All unused amounts are nonnegative and the assignment never exceeds $\sum d_J$. In particular a face with a missing arm contributes at least one, or at least $3/2$ if both are missing.

Join successive single edges **only** across neutral vacancies. The result is a collection of paths, counting isolated vertices, since there is a nonstar block. At a singleton path, an incident $F_2$ or $A_2$ forces $B_0$ or two missing facing arms on the other side by (4), hence the total is at least $-1/2+3/2=1$. In the absence of these types it suffices if either incident jump gives at least one. This includes any neutral vacancy leading to a multiedge block. Otherwise both faces are $F_1$ or $C$. Modes 0 and 1 exclude $F_1$ in such a pair. By mode 2 both $C$ faces must lack the additional partner, and so give a half each. Thus every singleton path receives at least one.

A path of $r\ge2$ single edges gets $r-1$ from the internal neutral vacancies. Its outer faces cannot be $F_2$ or $A_2$ by (4), since their opposite faces are neutral. To get less than $r$ in total, **both** outer faces must therefore be $F_1$ or $C$, and at least one must be $F_1$ or $C^+$; two unextended $C$ faces already give one. By (8) some such deficient path exists.

### Three components, without substitutions

When $h=3$ the only possible deficient path consists of both single edges. The neutral vacancy costs one and there is no other jump between single edges. Hence (8) forces $u=k=i=0$ and both outer jumps to cost zero. The nonstar is a bare path: without like successive singles its cells alternate. At three edges [2180](https://github.com/blakestone-x/math/blob/935b5112fca62e59d2783b150a7000d8697c44f7/Erdos-132-convex-lattice/three-components-one-hinge-2180/theorem.md) applies with the other two components single edges. At four or more take the first five inward vertices $W,R,Z,V,U$ at either end, in path order. Its end cells are $(U,V),(Z,V),(Z,R),(W,R)$ and $WV=RU=1$ since all switch slots are used.

* If this end meets $F_1$, write the neighboring diameter as $NS$. Then $W,N,V,R,S,Z$ occur in strict convex order up to reflection, $WR=RZ=ZV=NS=D$ and $WS=RN=WV=1$. All other pairs are low: use the same-chain condition and $WR+ZS<WS+RZ$, $WR+VN<WV+NR$. The selection and any fourteen further sites satisfy [2352](https://github.com/blakestone-x/math/blob/935b5112fca62e59d2783b150a7000d8697c44f7/Erdos-132-convex-lattice/ten-label-one-selected-marked-run-2352/theorem.md), impossible.
* At an occupied end let $NS$ instead be the near cut. The order is $W,N,V,R,S,U,Z$ with $WR=RZ=ZV=VU=D$ and $RN=WS=NS=WV=RU=1$. These are the only upper contacts, since the remaining actives have no internal marks except switch marks, and the other possible arms at $N,S$ go to the next component. This violates the **local** lemma of [2367](https://github.com/blakestone-x/math/blob/935b5112fca62e59d2783b150a7000d8697c44f7/Erdos-132-convex-lattice/ten-label-weak-cuts-one-edge-and-multiedge-trees-2367/theorem.md) §1, which allows fourteen arbitrary further sites and $p\le1/4$.

Both readings use the original cells, not a transfer of the global one-single-edge result. This disposes of $h=3$.

### Direction along a deficient path

Now $h\ge4$. Traverse the deficient path from an end whose outer face is $F_1$ or $C^+$. At the current edge the face just behind is initially one of these two. Later it may be $V$, always referring to a real $A_1$ between single edges.

* A following $F_0$ is impossible, by modes 0, 3, 5 respectively.
* If the next neutral is $A_1$ and faces the current edge, modes 1, 4, 4 respectively give contradictions: with $F_1$ put the substitution on the left, with $C^+$ put it on the right (the $C$ requires no extra partner in this mode), and with $V$ use both measured substitutions. Therefore the $A_1$ faces the **next** edge. Advance across it; the face behind is now $V$.
* A following $B_2$ gives the claimed interface.

The traversal cannot run out of internal jumps without a $B_2$. It would have passed at least one $A_1$, ending with $V$ against the outer $F_1$ or $C$, impossible by mode 1 or 4 even if that terminal $C$ has no additional partner. Thus a deficient path must contain a $B_2$, and from its indicated end every preceding neutral on the way to the first $B_2$ is a forward-facing $A_1$. This proves the theorem. $\square$
