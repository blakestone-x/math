# Two terminal defects forced by a full double

Let $n\ge23$ distinct planar sites realize exactly eleven distances. Normalize the largest two to $D>1$ and one. A **cut** is a unit pair of diameter isolates. Assume at least one cut, at least three nontrivial diameter components and minimum distance
$$
                m\ge w=\sqrt{D^2-1/4}-\sqrt3/2.
$$
Let $\mu(l)$ count unordered pairs at length $l$; a length is rare if $\mu(l)\le n$. Use counts on the original set:

* $f$ is the number of single-edge components, $i$ the number of sites with neither a diameter nor a unit partner, $r=\mu(1)-n$.
* $N_5$ counts tree components of order five and $N_6$ tree components of order at least six.

**Theorem.** If two distinct rare lengths do not exist, then
$$
                         r+i+N_5+N_6\le f.                            \tag{1}
$$
In particular the number of tree components of order at least five is at most $f-1-i$. The coefficient of $N_5$ in [2389](https://github.com/blakestone-x/math/blob/b92eb66e35b0d2a14e164a4a8494c70d715bb18d/Erdos-132-convex-lattice/eleven-label-weak-cuts-single-edge-deficit-2389/theorem.md) is thus increased from $1/2$ to one. We obtain a stronger account in (6).

We prove two local exclusions in §1. They force both nearest internal defects at a full double when the incident block has at least three steps. They also show that a single edge or a larger star at a full double loses **all** facing units at its other end. This is a necessary condition, not a general closure for multiple single edges.

## 1. Two local tests, with all further diameter partners permitted

Here are the local hypotheses. Write $p=D^2-1$, with $0<p\le.159$. Suppose the actual distance list is
$$
 m=\lambda_1<\cdots<\lambda_9=d<\lambda_{10}=1<\lambda_{11}=D,
 \qquad d^2>1-p,
$$
with $m\ge w$, $n\ge23$, and
$$
 \lambda_2^2\le3.733\lambda_1^2,\qquad
 \lambda_{j+1}^2\le4\lambda_j^2\quad(2\le j\le9).                  \tag{2}
$$
Call a distance below one low. Fix six distinct sites $W,N,R,S,X,Y$ with $W,N,R,S$ in strictly convex positive cyclic order, reflecting if necessary, and
$$
             WR=NS=D,\qquad RN=WS=WX=NX=RY=SY=1.
$$
The other seven pairs are low. Every additional site is low to $X,Y$.

**Direct test.** There is no seventh site $Z$ with $RZ=1$, all other contacts to the six low, and $W,R,Z$ positively oriented.

**Sibling test.** There are no two further distinct sites $Z,T$ with $RZ=D$, $ZT=1$, all other new contacts to the eight low, and $W,R,Z$ positively oriented, $Z,R,T$ negatively oriented.

In the sibling test “new contacts” means pairs involving $Z$ or $T$ among these eight. In both tests there are **no restrictions beyond the palette and minimum on auxiliary contacts to any anchor except $X,Y$**. In particular another diameter from $R$ to an omitted sibling, or from $T$ to a site outside the anchors, is permitted.

### Coordinates

Take $W=(0,0),R=(D,0)$, with $J$ a positive quarter-turn, $F(u)=\sqrt{1-u^2/4}$. Write $x=WN,y=RS,z=WZ$. As in [2389 §2, test S](https://github.com/blakestone-x/math/blob/b92eb66e35b0d2a14e164a4a8494c70d715bb18d/Erdos-132-convex-lattice/eleven-label-weak-cuts-single-edge-deficit-2389/theorem.md), the swapped lengths imply $p=xy$. In the orthonormal frame along $WN$, $R,S$ have first coordinates $(x+y)/2,(x-y)/2$ and common height $H=F(x-y)$ by subtraction of squares. The two junctions $X,Y$ have coordinates $(x/2,F(x))$ and $(x/2,H-F(y))$, since the other signs violate $RX<1$ or $WY<1$. In the original frame
$$
 \begin{aligned}
 e&=((x+y)/2,-H)/D,\qquad N=xe,\qquad C=S-R=-ye,\\
 B&=X-R=y\left(-e/2+\frac{y-2x}{4(F(x)+H)}Je\right),\\
 Y&=(x/2)e+\frac{x(2y-x)}{4(H+F(y))}Je .
 \end{aligned}
$$
The seven low pairs supply the squares
$$
 WN^2=x^2,\quad RS^2=y^2,\quad RX^2=SX^2=|B|^2,\quad
 WY^2=NY^2=|Y|^2,\quad XY^2=1-p-2B\cdot Y .
$$

For the direct test put $\nu=p/z$, $Z=z((z+\nu)/2,F(z-\nu))/D$. For the sibling test put $Z=z(z/2,\sqrt{D^2-z^2/4})/D$. Indeed $2R\cdot Z=z^2+D^2-RZ^2$ and $Z$ is above $WR$. The five new low squares are
$$
 z^2,\quad |Z-N|^2,\quad RZ^2-p-2C\cdot Z,\quad
             RZ^2-p-2B\cdot Z,\quad |Z-Y|^2                         \tag{3}
$$
in order $WZ,NZ,SZ,XZ,YZ$. To see the middle two, expand from $RZ^2$ and use $|R+C|=|R+B|=1$.

For the sibling test let $t=RT$, $\nu=p/t$. With $U=Z-R$,
$$
       E=T-R=\frac{t}{D^2}\left(\frac{t+\nu}{2}U+F(t-\nu)JU\right).
$$
Indeed $|U|=D$, $2U\cdot E=t^2+p$ by $ZT=1$, and the sign is positive since $R,Z,T$ is positive. The six further low squares, in order $RT,WT,NT,ST,XT,YT$, are
$$
 \begin{array}{ccc}
  t^2,&1+2Z\cdot E,& 1-p+2(Z-N)\cdot E,\\
  |C-E|^2,&|B-E|^2,& 1-p+2(Z-Y)\cdot E .
 \end{array}                                                         \tag{4}
$$
These follow from $2R\cdot E+t^2=2Z\cdot E-p$. The bound $0<\nu<2$ for **either** chart follows directly from $m\ge w>0$ and $p/w=\sqrt3+w<2$ at $p\le.159$.

### Reproducible exclusions

The [checker](verify.cpp) uses both modes with assertions enabled:

    g++ -std=c++20 -O3 verify.cpp -o verify
    ./verify | diff -u replay.txt -

Here are the precise computations, adapting [2389 §3](https://github.com/blakestone-x/math/blob/b92eb66e35b0d2a14e164a4a8494c70d715bb18d/Erdos-132-convex-lattice/eleven-label-weak-cuts-single-edge-deficit-2389/theorem.md). Each low length is in $[1/512,1]$ by (2). Bisect this cube in $x,y,z$ with common endpoints through depth 12 (direct) or 14 (sibling), starting at depth zero. Reject $p$ strictly above the cap and intersect $\nu$ with $[0,2]$ when used. Intersect the ten initial squared slots with $[\eta,1]$, where $\eta$ is the maximum of $1/262144$ and the lower bound on $w^2$. Include $[1-\overline p,1]$ as a slot for $d^2$. In the sibling test, starting at primary depth three, bisect $t$ on $[1/512,1]$ to the current primary depth. Add (4) clipped as above, intersecting $WT^2,NT^2,YT^2$ also with direct squared differences. Any feasible local interval retains the primary box for further subdivision; only complete rejection on the $t$ interval discards it by extension.

For each list of low slots, use the following rank test. Sort by increasing upper endpoints and clip to $[1/262144,1]$, rejecting empty intervals. Use the first upper endpoint as the first stab. Whenever the last stab fails to reach a lower endpoint, advance to the lesser of the current upper endpoint and the previous stab multiplied by four, **except** use $3733/1000$ rounded upward at the second stab. Continue until the interval is reached. The $j$-th stab dominates the true $\lambda_j^2$: whenever another stab is required, every preceding true rank is too small for this slot, so the next is at most its upper endpoint and bounded by (2). This applies to intermediate advances as well. Hence reject more than nine stabs or a final stab $c$ at index $j$ with $4^{9-j}c<1-\overline p$.

Starting at primary depth nine, for the direct test or the retained local $t$ boxes at the target depth, require room for at least $23-7=16$ or $23-8=15$ further sites. From the sorted slots select a disjoint sublist by earliest upper endpoint, requiring strict separation. If it has size $k$, its slot $j$ numbered from zero has rank at most $10-k+j$. Thus each such lower endpoint divided by $4^{9-k+j}$ and rounded down is a lower bound for $m^2$. Combine those and $\eta$ by maximum, denoted $m_0^2$.

* At $k=9$ we have intervals for all nine low squares. Append one and $D^2$. For each ordered pair $l,r'$ of **all eleven** squared ranks to $W,R$ try both signs at
$$
 \xi=\frac{D^2+l-r'}{2D},\qquad (\xi,\pm\sqrt{l-\xi^2}).
$$
Discard a strictly negative upper radicand or any other contact outside all its allowed rank intervals. Use only the first nine at $X,Y$, all eleven at every other anchor. For the fixed true ranks a pair and sign gives at most one point. If the count is still large enough and primary depth is at least ten, bisect the interval for rank **nine** up to four times (unless already one grid unit wide). Recount using one common subinterval for **all** auxiliary choices, keeping the box if any branch has sufficient capacity. Thus a rejection covers the entire true rank interval, even at a split point.
* Otherwise cover $[-2,2]^2$ by squares with dyadic bisections in both coordinates. Test each squared contact against $[m_0^2,D^2]$. Insert contacts to $X,Y$ and all contacts unable to meet either high slot into the low list and retest the ranks. If a surviving square has diagonal below $m_0$, merge it with a previous rectangle only when the enclosing rectangle still has diagonal below $m_0$. Failing that, start a new rectangle if the square side is below $m_0/16$, or subdivide further. Each rectangle covers at most one actual auxiliary. Only a complete cover with too few rectangles rejects. Hitting the required number or exceeding 5,000 visits is inconclusive.

All endpoints are integers in units of $2^{-34}$, with magnitudes guarded below $2^{61}$ units, exact sums, signed 128-bit products using all four extrema with outward shifts, and positive reciprocal by integer division with one extra upper unit. Square-root seeds are corrected by integer squares, adding one upper unit. Clipping negative lower bounds of squares and roots to zero retains real cases. All variable denominators are positive on the search; $D\ge1$, $F(x),F(y)\ge\sqrt3/2$, and the primary and local lengths are positive. The widths contain $2^{25}$ as a factor in endpoint units; each bisection shares its midpoint. The [replay](replay.txt) has zero open terminal boxes, proving both tests.

## 2. The two last positions

Now assume failure of two rare lengths under the hypotheses of the theorem. We recall the exact setup from [2389 §§1,4](https://github.com/blakestone-x/math/blob/b92eb66e35b0d2a14e164a4a8494c70d715bb18d/Erdos-132-convex-lattice/eleven-label-weak-cuts-single-edge-deficit-2389/theorem.md) and [1960](https://github.com/blakestone-x/math/blob/b92eb66e35b0d2a14e164a4a8494c70d715bb18d/Erdos-132-convex-lattice/unit-cut-diameter-component-ledger-1960/theorem.md).

* There is a diameter forest with a component neither a star nor a path on four vertices. The diameter is rare and $r>0$. The numerical assumptions of §1 hold: $p<.159$, $d^2>1-p$ and (2), with the first bound of (2) obtained from $2+\sqrt3$ at the actual shortest distance by [1319](https://github.com/blakestone-x/math/blob/b92eb66e35b0d2a14e164a4a8494c70d715bb18d/Erdos-132-convex-lattice/rich-planar-distance-sharp-gap-1319/theorem.md).
* The diameter endpoints (actives) and cut endpoints are strictly exposed. In the two forward active chains opened at a cut, pairs within each chain are low. The diameter cells of a tree form a block of $s=l-2$ single steps on $l$ sites, each advancing the first or second coordinate, denoted $a$ or $b$. A jump between blocks advances both, with row exchange at the wrap. An occupied jump has cuts joining its two gaps. A vacant jump has no such cuts. We can open at any occupied jump, read in either direction and exchange the rows.
* A **mark** is a unit pair of actives. Internal marks occur only at switches of successive single-step types and are the fourth corner of the square of three successive cells. A **defect** is a repeat of step type or a switch missing this mark. Across blocks only the two crossed legs of a vacant jump are possible marks. Since there are at least three blocks, two given blocks cannot meet at two jumps.
* A **selection** is a noncut isolate with two active unit partners. It has all other contacts low, and selects a side of a vacant jump. Here we use the disk argument of [2389 §1](https://github.com/blakestone-x/math/blob/b92eb66e35b0d2a14e164a4a8494c70d715bb18d/Erdos-132-convex-lattice/eleven-label-weak-cuts-single-edge-deficit-2389/theorem.md), including $m=w$, only to locate the selections. In the word all steps and marks refer to **actual** sites, with no removal of interior mates.

A full double is a vacant jump $(W,R)\to(N,S)$ with $WS=RN=1$ and selections $X,Y$ on $WN,RS$ respectively. Its six sites satisfy §1: the two sides are low and the selections have just the stated unit partners. Take the positive order $W,N,R,S$. The sites strictly earlier in the first chain are on the positive side of $WR$; earlier sites of the second chain are on its negative side.

**Claim.** At a full double each incident block with $s\ge2$ has its nearest internal position defective, and if $s\ge3$ its two nearest positions are both defective.

Read toward the full double and exchange rows so the final step is $a$. If the final two steps are $aa$, the nearest position is a repeat. For $ba$ the last three cells are
$$
                      (Z,T),(Z,R),(W,R).
$$
If the mark $WT$ is present, $T$ is low to $R,S$ by the second chain, to $N$ since it is not a terminal endpoint at this jump, and to $X,Y$ by the support lists. Also $R,W,T$ is positive. Exchange the rows, i.e. $(W,N,R,S,X,Y)\mapsto(R,S,W,N,Y,X)$. The direct test with additional site $T$ now applies, a contradiction.

For the next position the complete table is as follows, with $a$ the final step as above. The letters are the last three **steps**, not the order after suppressing leaves.

| Steps | Last four cells in order | Penultimate position |
| :---- | :----------------------- | :------------------- |
| $aaa$ | $(A,R),(B,R),(Z,R),(W,R)$ | repeat |
| $bba$ | $(Z,A),(Z,T),(Z,R),(W,R)$ | repeat |
| $aba$ | $(U,T),(Z,T),(Z,R),(W,R)$ | missing $UR$ |
| $baa$ | $(A,T),(A,R),(Z,R),(W,R)$ | missing $ZT$ |

The last two rows require justification.

* In $aba$, if $UR=1$, then $WU,UN$ are low in the first chain. $US$ is low since $U$ is not a terminal endpoint of this jump, and $UX,UY$ are low by the selections. Since $W,R,U$ is positive, the direct test with $U$ gives the contradiction. Its diameter $UT$ is allowed.
* In $baa$ the earlier sibling $Z$ is **diametrically** adjacent to $R$. The pairs $WZ,ZN$ are low in the first chain. In the order $W,N,R,S,Z$, the diagonal comparison $WR+ZS<WS+RZ$ gives $ZS<1$. Suppose $ZT=1$. We have $TR,TS$ low in the second chain, and $TN$ low since $T$ is not terminal at the jump. Also $WT$ is low: the final leaf $W$ has its only diameter at $R$, and the final repeat supplies no switch mark at $W$. All the other contacts to $X,Y$ are low by their support lists. The order $W,N,T,R,S,Z$ gives $W,R,Z$ positive and $Z,R,T$ negative. This is the sibling test, even though $T$ has its diameter to $A$ outside the eight sites.

At $s=3$ these four cells are the entire block, so this also handles both orientations at order five. There is no assumption that a penultimate and an opposite test require distinct additional defects. Instead, here **the same end** forces two different positions.

## 3. A lost face at a star

A star includes the single edge. Suppose a star ends at the full double above. If it has several leaves, take the first and last cells $(Z,R),(W,R)$, with $R$ the pivot, where $Z\ne W$. This is possible by row exchange. If it is a single edge the first cell is $(W,R)$ and either endpoint can play $R$. Write $L=Z$ or $L=W$ for the respective first-row site of the first cell.

**Claim.** If the preceding jump is vacant, it has no crossed marks and no selections. If occupied, both arms to $(L,R)$ are absent.

In the preceding gaps the possible partners of $R$ are a first-row exterior active or a selection on the second-row side (vacant), or the last first-row cut endpoint (occupied). The possibilities at $L$ are the row reversals. We test one such unit at a time. For an occupied jump, even a singleton on a shore can have another arm only to the preceding block, distinct from the one containing $N,S$. For a vacancy an exterior active cannot have unit or diameter contact with $N,S$: if there are four or more blocks the exterior blocks are nonadjacent, and at three blocks the third jump must be occupied since both jumps under consideration are vacant. A selection has only its own two supports. Thus every tested partner has low contacts to $N,S$ and to $X,Y$, and it is distinct from them. It is also low to the other central sites except for the indicated arm, mark or selection incidence: an arm or mark to the star here uses the opposite row of the first cell only, and the two blocks share just this one jump.

For the signs, any actual preceding first-row exterior active or last first-row cut endpoint $P$ has $W,R,P$ positive, and also $L,R,P$ positive. The corresponding second-row site $Q$ gives the negative signs. These follow from the cyclic order: read the two gaps immediately before $L,R$ in the lift, obtaining $W,N,Q,R,S,P,L$ for distinct $L,W$ or $W,N,Q,R,S,P$ for a single edge, omitting unused sites. If this is the occupied wrap the preceding endpoints are taken in the exchanged rows, giving exactly the same order.

Here is the sign rule for a selection. Suppose $AB=D$, $BC=t<1$, $AC\le1$ and the triangle is noncollinear. A site $J_0$ with $BJ_0=CJ_0=1$ and $AJ_0\le1$ lies on the same side of $BC$ as $A$. Indeed the midpoint of $BC$ is at distance at least $D-t/2>t/2$ from $A$, so the opposite junction has squared distance greater than $t^2/4+1-t^2/4=1$. But
$$
     \cos\angle ABC\ge\frac{p+t^2}{2Dt}>\frac t2
$$
since $p=(D-1)(D+1)>(D-1)t^2$. Thus the turn from $BC$ toward $BA$ by $\arccos(t/2)<\pi/2$ strictly passes the ray $BA$. The junction and $C$ lie on **opposite** sides of $AB$.

A partner $U$ at $R$ has $W,R,U$ positive, directly if it is a first-row site or by the rule with $(A,B,C)=(W,R,Q)$ for the selection on $RQ$. Here $WQ\le1$ by distinct components. Thus it contradicts the direct test. For a single edge this argument in both row orders suffices. For a larger star a partner $V$ at $Z=L$ gives $Z,R,V$ negative, directly if a second-row site or by the same rule with $(A,B,C)=(R,Z,P)$ for the selection on $ZP$, since $RP\le1$. Also $WZ,ZN$ are low by the first chain and $ZS<1$ by $WR+ZS<WS+RZ$, as before. This is exactly the sibling test with $T=V$. This proves the claim without giving a selection any hull role.

## 4. The account

Use the original identity of [2389 §1](https://github.com/blakestone-x/math/blob/b92eb66e35b0d2a14e164a4a8494c70d715bb18d/Erdos-132-convex-lattice/eleven-label-weak-cuts-single-edge-deficit-2389/theorem.md). A vacant jump with $j_J$ selections and $b_J$ missing marks has cost $D_J=1-j_J+b_J$. An occupied jump with $\ell_J$ missing arms and $g_J\ge1$ cut components has $D_J=\ell_J+g_J-1$. Thus a full double has cost $-1$ and every other jump has nonnegative cost. Let $b$ be the total internal defects, $L_2$ the number of full doubles, and $P_+$ the sum of the positive costs. Then
$$
                        r=f-i-b+L_2-P_+.                              \tag{5}
$$
Give each defect two credits, and at each positive jump give $D_J$ credits to each of its two incident faces (one per neighboring block). This includes the wrap. Spend one credit for each end of a full double: the nearest defect at a nonstar, or the opposite face of the same block at a star. The latter always has enough credits since §3 gives opposite cost three for a vacancy and at least two when occupied. Distinct blocks use disjoint faces, even at a jump between two stars. A defect can be spent at most twice, once from each end of its block. Thus $2(f-i-r)$ credits remain.

For a nonstar of order at least five, let $c$ count defects, $e$ ends at a full double and $t$ ends at a positive jump. It reserves at least $2c-e+t$ unspent credits, including one per positive face. If $e\ge1$, §2 gives $c\ge2$, hence $2c-e\ge2$. For $e=0,t=2$ the faces suffice. For $e=0,t<2$ one end has a zero-cost jump and [2389 §4, Long blocks](https://github.com/blakestone-x/math/blob/b92eb66e35b0d2a14e164a4a8494c70d715bb18d/Erdos-132-convex-lattice/eleven-label-weak-cuts-single-edge-deficit-2389/theorem.md) forces $c\ge1$: this is the seven-site test there for a clean four-edge end at such a jump, under the present original hypotheses. No zero-cost condition on the **other** end is needed.

Every star $A$ contributes all its $\max(0,|A|-3)$ repeat positions unspent. In addition each star at a full double has at least one unspent credit at its opposite face by §3. Let $B$ count nonstars of order at least five, and $G$ count stars at full doubles, including single edges. The disjoint reservations give
$$
                 r+i+B+\sum_{\text{stars }A}\max(0,|A|-3)+G/2\le f.    \tag{6}
$$
This implies (1). No charge is taken here for a single edge between two zero-cost jumps, and no exclusion of that pattern is asserted. $\square$
