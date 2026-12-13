# Eleven distances with cuts: three or more multiedge trees

Let $n\ge23$ distinct sites in the plane have largest two distinct distances $D>1$ and one, after scaling. A **cut** is a unit pair of diameter isolates. Suppose:

* there is at least one cut;
* the diameter graph has $h\ge3$ nontrivial components, **each with at least two edges**;
* the true minimum separation satisfies
$$
                  m\ge w:=\sqrt{D^2-1/4}-\sqrt3/2 .
$$

**Theorem.** If exactly eleven distinct distances occur, two distinct realized distances each occur on at most $n$ unordered pairs.

**Corollary.** The same conclusion holds with at most eleven distances, or with $\binom n2-\mu(D)<11(n+1)$, where $\mu(t)$ counts unordered pairs at distance $t$. In particular no label bound is needed at orders 23 and 24 under the three hypotheses. Indeed cuts give a diameter forest by [1960](https://github.com/blakestone-x/math/blob/05b50c12b67469fdc6f8647ac555fc4adced8c7a/Erdos-132-convex-lattice/unit-cut-diameter-component-ledger-1960/theorem.md). Thus $D$ occurs at most $n$ times and in any counterexample each nondiameter length occurs at least $n+1$ times. The pair bound then permits at most ten nondiameter lengths; it holds automatically since $253<264$ and $276-6<275$, using $\mu(D)\ge2h\ge6$. For at most ten lengths use [2356](https://github.com/blakestone-x/math/blob/05b50c12b67469fdc6f8647ac555fc4adced8c7a/Erdos-132-convex-lattice/ten-label-weak-cuts-multiedge-diameter-forests-2356/theorem.md).

The new ingredient is a nine-site obstruction across a star. At the other ends of jumps we use only the local mode 0 computation of [2375](https://github.com/blakestone-x/math/blob/05b50c12b67469fdc6f8647ac555fc4adced8c7a/Erdos-132-convex-lattice/eleven-label-two-diameter-components-weak-no-cuts-2375/theorem.md), not its two-component theorem. We treat neither single-edge components nor a smaller minimum.

## 1. A nine-site obstruction independent of population

Let $D>1$, and call distances in the following list below one **low**:
$$
  0<\lambda_1<\cdots<\lambda_9<\lambda_{10}=1,\qquad
                \lambda_{j+1}\le 2\lambda_j\quad (1\le j\le9).        \tag{1}
$$
The list may contain unused ranks.

**Lemma.** It is impossible for nine distinct sites $W,N,R,S,Z,X,Y,U,V$ to have
$$
 \begin{aligned}
      WR=NS=RZ&=D,\\
      WS=NR=WX=NX=RY=SY=RU=ZV=UV&=1
 \end{aligned}                                                     \tag{2}
$$
with all other pairs low, subject to these orientations:

1. $W,N,R,S,Z$ are in strict convex order, taken counterclockwise by reflection.
2. Either $Z,R,U$ is positively oriented or $Z,R,V$ is negatively oriented.

This lemma does not require $m\ge w$, a small upper bound on $D$, or any auxiliary points.

### Coordinates

Put $x=WN$, $y=RS$, $z=WZ$, $t=ZU$, $p=D^2-1$, and $F(v)=\sqrt{1-v^2/4}$. With $W=(0,0)$ and $N=(x,0)$, subtract squares for $R,S$. Their opposite projections relative to the midpoint of $WN$ have equal positive heights. Thus
$$
  p=xy,\quad H=F(x-y),\quad
  R=((x+y)/2,H),\qquad S=((x-y)/2,H).
$$
Write $f=F(x),g=F(y)$. Then $X=(x/2,f)$ and $Y=(x/2,H-g)$: the other signs would violate $RX<1$ and $WY<1$, respectively, since $f,g,H\ge\sqrt3/2$. With $J$ positive quarter-turn,
$$
 \begin{aligned}
  B=X-R&=(-y/2,y(y-2x)/(4(f+H))),\\
  Y&=(x/2,x(2y-x)/(4(H+g))),\qquad C=S-R=(-y,0),\\
  Z&=z\left(\frac{z}{2D^2}R+
              \sqrt{\frac1{D^2}-\frac{z^2}{4D^4}}\,JR\right).
 \end{aligned}
$$
Here $R\cdot Z=z^2/2$ and the sign follows from the order $W,R,Z$.

We show both orientations in item 2 hold if either holds. In the positive case put $e=(U-Z)/t$ and $v=p/t$. In the frame with origin $Z$ and axes $e,Je$, subtraction of squares and the sign give
$$
       R-Z=((t+v)/2,-F(t-v)),\qquad V-Z=(t/2,-F(t)).
$$
Indeed the other sign for $V-Z$ gives
$RV^2=2-t^2/2+tv/2+2F(t)F(t-v)>1$. Then $Z,R,V$ has negative orientation since
$$
            (t+v)^2 F(t)^2-t^2 F(t-v)^2=v(2t+v-t^3)>0 .
$$
For the converse interchange $Z,R$ and $U,V$ simultaneously and apply the same argument. It uses only $ZR=D$, $RU=ZV=UV=1$, $ZU,RV<1$ and the sign. Thus the frame is always valid. We have $0<v<2$ from the projection of $V-R$ and $RV<1$. In the original coordinates use
$$
 \begin{aligned}
    e&=\frac{(t+v)(R-Z)/2+F(t-v)J(R-Z)}{D^2},\qquad U=Z+te,\\
    A&=\frac{v-2t}{4(F(t)+F(t-v))},\qquad E=V-R=v(-e/2-AJe).
 \end{aligned}
$$
Indeed $F(t-v)-F(t)=-vA$.

### Squared low contacts and certificate

The ten initial slots are
$$
 \begin{array}{c|ccccc}
  &WN&RS&WZ&RX=SX&WY=NY\\ \hline
  \text{square}&x^2&y^2&z^2&|B|^2&|Y|^2\\[2pt]
  &XY&ZN&ZS&ZX&ZY\\ \hline
  \text{square}&1-p-2B\cdot Y&|Z-N|^2&1+2yZ_x&1-2B\cdot Z&|Y-Z|^2
 \end{array}
$$
and the twelve further slots are
$$
 \begin{array}{c|cc}
       &\text{square to }U&\text{square to }V\\ \hline
       Z\text{ (left)},R\text{ (right)}& t^2&v^2(1/4+A^2)\\
       W&|U|^2&1+2Z\cdot E\\
       N&|U-N|^2&1-p+2(Z-N)\cdot E\\
       S&1-p+2yU_x&|C-E|^2\\
       X&1-p-2B\cdot U&|B-E|^2\\
       Y&|Y-U|^2&1-p+2(Z-Y)\cdot E
 \end{array}
$$
These are squared differences, rationalized where useful. For instance $2(R-Z)\cdot E+|E|^2=-p$ by $ZV=1$, and for $Q=Y$ or $U$, $RQ=WX=1$ gives $XQ^2=1-p-2B\cdot Q$. The equal slots for $RX,SX$ and $WY,NY$ account for the two repetitions among the 24 low pairs.

The [checker](verify.cpp) uses closed boxes in $x,y,z,t$ starting from $[1/512,1]^4$, valid by (1). It encloses each forced low square and intersects with $[1/262144,1]$. A disjoint interval rejects. It intersects $v$ with $[0,2]$ before evaluating the extension. We need only the ordered stabbing test of the type in [2341](https://github.com/blakestone-x/math/blob/05b50c12b67469fdc6f8647ac555fc4adced8c7a/Erdos-132-convex-lattice/ten-label-full-diameter-jump-obstruction-2341/theorem.md) and [2359](https://github.com/blakestone-x/math/blob/05b50c12b67469fdc6f8647ac555fc4adced8c7a/Erdos-132-convex-lattice/ten-label-double-selection-order-and-shared-palette-2359/theorem.md):

* Visit slots sorted by upper endpoint. If the last stab reaches the next lower endpoint it covers the interval. Otherwise append a stab at that interval's upper endpoint if first, or at the smaller of that endpoint and four times the previous stab, repeating as needed.
* Reject on needing more than nine stabs, or if the last of $j$ stabs, $q$, has $4^{10-j}q<1$. In a feasible configuration the $j$-th stab dominates $\lambda_j^2$: each time another stab is needed none of the earlier true labels could reach the current interval, so the next true label is bounded by its upper endpoint; after the first it is also bounded by four times the preceding stab. This induction holds even within a repeated advance for one interval. It justifies the final comparison with one.

Bisect unresolved primary boxes in $x,y,z$ through depth fifteen. Test the initial ten slots everywhere. From primary depth three onward, run a local bisection of $t$ on the full interval, testing all 22 slots at each local node down to the current primary depth. Any surviving local interval retains that primary box, so this local search may stop at the first survivor. Only an exhaustive local rejection discards the box by extension.

All endpoints are integers scaled by $2^{-34}$. With magnitudes guarded below $2^{61}$ integer units, sums and differences fit signed 64-bit integers; products use signed 128-bit integers and outward shifts. Positive reciprocals use integer division with one upper unit added. Square roots use integer squares to correct a seed and add one upper unit, taking zero below zero. Lower clipping at zero for squares and roots retains all real cases. The denominators are positive on the search, in particular $t\ge1/512$ and $F(t)\ge\sqrt3/2$. The initial widths contain $2^{25}$ as a factor in endpoint units; all bisections share endpoints. With assertions enabled run

    g++ -O3 -std=c++20 verify.cpp -o verify
    ./verify | diff -u replay.txt -

There are [zero open boxes](replay.txt), proving the lemma.

## 2. Original counts and the surplus

Assume the theorem fails. We recall the original-site accounting of [1960](https://github.com/blakestone-x/math/blob/05b50c12b67469fdc6f8647ac555fc4adced8c7a/Erdos-132-convex-lattice/unit-cut-diameter-component-ledger-1960/theorem.md) and [2356](https://github.com/blakestone-x/math/blob/05b50c12b67469fdc6f8647ac555fc4adced8c7a/Erdos-132-convex-lattice/ten-label-weak-cuts-multiedge-diameter-forests-2356/theorem.md) §§1–3; none of the following counting, seam or scale arguments uses a ten-label chart. The diameter forest has $a$ active sites (the diameter endpoints). $D$ is rare, so each smaller length occurs more than $n$ times. By [1319](https://github.com/blakestone-x/math/blob/05b50c12b67469fdc6f8647ac555fc4adced8c7a/Erdos-132-convex-lattice/rich-planar-distance-sharp-gap-1319/theorem.md) the realized low lengths obey (1). Put $d=\lambda_9$ and $p=D^2-1$. By [2199](https://github.com/blakestone-x/math/blob/05b50c12b67469fdc6f8647ac555fc4adced8c7a/Erdos-132-convex-lattice/only-low-deficit-diameter-forests-2199/theorem.md), $d^2>1-p$. Also $D\le2/\sqrt3$. Indeed choose one diameter from each component. Their directions are distinct modulo $\pi$ since they cross. For a cyclic direction gap $\theta$, orient the two vectors at angle $\theta$; exchanging heads bounds their sum by two since both exchanged lengths join different components. Thus $\theta\ge2\arccos(1/D)$, and $h\ge3$ gives the claim.

The active sites and the cut endpoints are strictly exposed. Open their cyclic order at a cut; each of the two resulting active chains has only low internal pairs since a cut crosses every diameter and every disjoint unit pair. Diameter cells in the two lists advance by $(1,0),(0,1)$ or $(1,1)$, with the wrap exchanging coordinates. The simultaneous steps are the $h$ **jumps** between component blocks, each block having at least one single step. A jump is occupied if a cut joins its two open gaps, and vacant otherwise. An occupied jump can be chosen as the wrap. We allow either direction of reading and exchange of chains.

Let $u$ count repeats of the same single-step type within the blocks, $k$ the missing marks (active units) at switches of single-step type, and $i$ the number of sites incident to neither a diameter nor a unit pair. At a vacant jump $(W,R)\to(N,S)$ there are two possible crossed marks $WS,NR$; let $b_J$ be the missing count. At an occupied jump let $g_J\ge1$ count actual connected components of its cut graph and $\ell_J$ the number missing among the four possible first/last arms to the opposite active ends. There are no crossed marks there. All active units come from switches or vacant legs. In particular an active unit between different blocks must be an eligible leg at a vacant jump between those blocks.

A **selection** is a diameter isolate not on any cut, with two active unit supports. It has exactly these two unit contacts and **every other contact low**, including those to all cut endpoints. Here is the geometric input. The midpoint of a cut lies strictly inside all active unit disks. By [2255](https://github.com/blakestone-x/math/blob/05b50c12b67469fdc6f8647ac555fc4adced8c7a/Erdos-132-convex-lattice/fixed-diameter-polygon-second-rank-optimum-2255/theorem.md) §2 their intersection has no triple contacts; its boundary arcs occur in active order after deleting strict interior mates from fans, as detailed in [2356](https://github.com/blakestone-x/math/blob/05b50c12b67469fdc6f8647ac555fc4adced8c7a/Erdos-132-convex-lattice/ten-label-weak-cuts-multiedge-diameter-forests-2356/theorem.md) §2. This shortens like-step runs without changing jump sides. Thus there is at most one selection per consecutive pair of retained centers, either a jump side or a seam of two mates. A seam has span $s<1$ by the cut. The farther unit junction is outside the pivot disk, and the nearer has pivot distance
$$
           \sqrt{D^2-s^2/4}-\sqrt{1-s^2/4}<w
$$
by strict increase up to $s=1$. This excludes even equality $m=w$. Occupied sides are impossible since both unit edges from such a selection would have to cross a cut separating its two supports. Thus each selection occurs at a vacant jump, with $j_J\le2$ there.

The original count is
$$
 \mu(1)-n=-u-k-i-\sum_{J\ {\rm occupied}}(\ell_J+g_J-1)
                    -\sum_{J\ {\rm vacant}}(1-j_J+b_J).                \tag{3}
$$
Indeed if $q$ jumps are occupied and there are $c$ cut endpoints, active pairs contribute $a-3h-u-k+\sum_{\rm vacant}(2-b_J)$ units (there are $a-2h$ single steps), cut arms $4q-\sum\ell_J$, cuts $c-\sum g_J$, and all remaining sites outside the actives and cut endpoints contribute $n-a-c-i+\sum j_J$.

Call a vacancy with $j_J=2,b_J=0$ **full double**. It is the only negative cost in the two sums in (3), with cost $-1$. Let $L$ be the number of full doubles and $P$ the sum of all strictly positive jump costs. Then
$$
                           L>u+k+i+P.                                 \tag{4}
$$

## 3. Charging both ends

Consider an end of a full double, reversing the word if needed to put its incident block before the jump. Write its final two actual cells as $(Z,R),(W,R)$ by exchanging rows. The next cell is $(N,S)$. The two selections are $X$ on $WN$ and $Y$ on $RS$. They are distinct. Up to reflection, $W,N,R,S,Z$ are in counterclockwise strict hull order. Indeed this jump is vacant and so is internal to the word opened at any cut. Here $ZN,WZ,WN,RS$ are low by the two chains. Also $ZS<1$ by the strict diagonal comparison $WR+ZS<WS+RZ$.

**Nonstar end.** Its block has at least two single steps. If its last two have the same type, charge this end to that repeat in $u$. Otherwise the three cells are $(Z,T),(Z,R),(W,R)$. Charge a missing $WT$ to $k$ if it is not a unit. In the remaining case we have exactly mode 0 of [2375](https://github.com/blakestone-x/math/blob/05b50c12b67469fdc6f8647ac555fc4adced8c7a/Erdos-132-convex-lattice/eleven-label-two-diameter-components-weak-no-cuts-2375/theorem.md) §§2–3:

* $W,N,T,R,S,Z$ are in strict convex order up to reflection. The diameters are $WR=RZ=ZT=NS=D$ among these sites, and $WS=NR=WT=1$. Besides the low pairs already checked, $RT$ is low by the same chain; $TN,TS$ are at most one by distinct components. These last two contacts may each be low or unit in that mode.
* $WX=NX=RY=SY=1$, all other contacts of $X,Y$ low. In particular every one of the $n-8\ge15$ sites outside these eight is low to both $X,Y$, since these are noncut selections with exactly the indicated supports. Other auxiliary contacts may use the entire palette.
* The actual low list is (1), $p\le1/3$, $d^2>1-p$, and the separation bound is the one in that computation. No replacement of $T$ by a retained vertex is made.

The local certificate excludes this case. This reasoning at either end uses the actual last switch from that direction, not an additional three-step mark at the other end.

**Star end.** Now let $Z$ be the **first** leaf in the block, so the extreme cells are $(Z,R),(W,R)$ with the same pivot and distinct leaves. If there are intermediate leaves, the same order and low comparisons above hold for this choice of $Z$. We claim the jump immediately before $(Z,R)$ has positive cost.

First suppose it is occupied with zero cost. Then all four arms are present. Take the last cut endpoints $U,V$ in its two rows, respectively. They form an actual pair since the cut cells are coordinatewise ordered and every listed endpoint occurs. Thus $RU=ZV=UV=1$. Their only other possible active units are far arms to the block preceding the star, distinct from the block of $N,S$ since $h\ge3$. In particular $WU,WV,NU,NV,SU,SV,ZU,RV$ are low, even for a singleton shore. The order on these hull sites is $W,N,V,R,S,U,Z$ up to the chosen reflection. This follows by reading from the two open gaps immediately preceding $Z,R$; at a wrap continue with exchanged rows. Thus $Z,R,U$ is positive.

Now suppose the preceding jump is vacant with nonpositive cost. It has either both crossed marks and at least one selection, or at least one mark and both selections. Denote its earlier diameter by $(P',Q')$. We have:

* The sides $ZP',RQ'$ are low. At least one selected side has its crossed mark to that side's earlier endpoint. If $ZP'$ is so selected, use $U=P'$ and $V$ its selection: $RU=ZV=UV=1$. Otherwise use $V=Q'$ and $U$ the selection on $RQ'$, again giving precisely those three units.
* Neither $P'$ nor $Q'$ has upper contact to $W$: a cross-component mark here could use only $Z$ or $R$ on the star side. Neither has upper contact to $N,S$ since those two neighboring blocks of the star are nonadjacent if $h\ge4$; if $h=3$, their common jump must be occupied because the two jumps at the star are vacant and there is a cut. The new selection has only its two specified supports. Hence again $WU,WV,NU,NV,SU,SV,ZU,RV$ are low.
* The order $W,N,Q',R,S,P',Z$ on the active hull gives $Z,R,U$ positive when $U=P'$, or $Z,R,V$ negative when $V=Q'$. No hull order of the substituted selection is assumed.

In both readings the sites are distinct: the three blocks are different, a selection is neither active nor on a cut, and the support pairs for the different selections are different. Also $X,Y$ have no extra upper contacts. Thus (2) and all remaining low contacts hold, contradicting the lemma of §1. This is only a measurement of actual sites; a selection is not credited as a cut participant. The opposite jump must indeed have positive cost, and we charge the star end to that cost.

Each repeat or missing switch can be charged at most twice, once for each end of its block. Each positive-cost jump can be charged at most twice, once through each neighboring star, with no switch or repeat drawing on this same cost. The $2L$ ends therefore give $2L\le2(u+k+P)$, contradicting (4). This proves the theorem. $\square$
