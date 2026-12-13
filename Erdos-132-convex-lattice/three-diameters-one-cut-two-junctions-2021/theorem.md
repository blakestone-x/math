# Three diameters forming a path and an edge: one missing mark and two junctions

**Theorem.** Let $n\ge19$ distinct planar sites have diameter graph consisting of two edges with a common endpoint, a further disjoint edge, and isolated vertices. Scale the second-largest distinct distance to one. Suppose that the [unit-cut component ledger](https://github.com/blakestone-x/math/blob/c8303516951ceb2230b7bd448097150b82eee3ff/Erdos-132-convex-lattice/unit-cut-diameter-component-ledger-1960/theorem.md) has
$$
                   q=1,\qquad k\ge1,\qquad j=2.
$$
Thus exactly one pair of opposite active gaps carries cuts, a mark is missing and two sites outside the diameter endpoints and cut endpoints have two unit supports each. If the unit length occurs more than $n$ times, the third-largest distinct length occurs at most $n$ times.

This is the complementary deficient branch to the [three-junction proof](../three-diameters-one-cut-three-junctions-2017/theorem.md), referred to below as **A**. We specify the exact geometrical inputs that carry over, and replace its counting argument. In particular we do not assume the unselected junction is a site or that its distances to all non-cut sites are below the third-largest length.

## 1. Geometric inputs and flanks

Use pair names for lengths, write $D>1$ for the diameter, $d<1$ for the third-largest length, and $\mu$ for unordered multiplicity. Assume $\mu(1)>n$. As in A §1, with $F$ the sites other than the five active diameter endpoints, the actives and the cut endpoints form the strict polygon
$$
 H=(P,X_1,\ldots,X_s,S,Q,R,Y_1,\ldots,Y_t,T),\qquad
       PQ=PR=ST=D,\quad s,t\ge1.
$$
The cut cells $X_uY_v=1$ increase coordinatewise from $(1,1)$ to $(s,t)$. Besides the cuts the only possible unit contacts within $H$ are
$$
     PS,TQ\quad\text{(legs)},\qquad
        RX_1,PY_1,TX_s,SY_t\quad\text{(arms)}.                 \tag{1}
$$
With $c=s+t$ and $b$ singles (sites outside $H$ with one unit neighbor), the count A (2) gives
$$
 g+i+k\le j=2,\qquad (g,i,k)=(1,0,1),\qquad n=7+c+b .
$$
Indeed the cut graph is nonempty, $g$ counts its components and $i$ counts unsupported sites. Thus there is one connected path of cut cells with single-coordinate steps and exactly one missing mark from (1).

The arguments of A §2 through its order table (5) use no junction selection. In particular $D^2<1+d^2$. Write $K$ for the intersection of the active unit disks, $C_M$ for its closed boundary arc at center $M$, and $J,V,L$ for its geometric junctions on supports $TP,SQ,QR$ respectively. Every junction site outside $H$ has its supports on the same side of each cut, so exactly two of $J,V,L$ are selected outside $H$. Neither cut list can supply the third: an active partner of $X_u$ must be $R$ or $T$ and one of $Y_v$ must be $P$ or $S$. For $B\in K$ we have
$$
     BL<BP,\qquad BJ<\max(BS,BQ),\qquad BV<\max(BP,BT) .       \tag{2}
$$
These are A (4),(7), since at least one leg is retained; the first inequality also holds if just $BQ,BR\le1$. We do not use A (6).

The two products $C_P\times C_S$ and $C_T\times C_Q$ have separation strictly decreasing in either deviation from the corresponding leg, present or not, as proved at the end of A §2. The nearest endpoints in angle to these legs are $J,V$ in both cases. Only selected positions are counted. In particular, fixing a selected position on one arc, a tie at $d$ among sites on the other arc can occur only at its least deviation if all those distances are at most $d$.

Use A (8), repeated for clarity:
$$
 \begin{array}{c|cccc}
 M&N&B_0&B_1&N'\\ \hline
 P&X_1&J&Y_1&T\\
 T&Y_t&J&X_s&P\\
 S&X_s&V&Y_t&Q\\
 Q&R&V&L&S\\
 R&Y_1&L&X_1&Q .
 \end{array}                                                \tag{3}
$$
In each row $N,N'$ are the polygon neighbors of $M$. The singles supported at $M$ lie strictly between the rays to $B_0,B_1$. Along them, from $B_0$ toward $B_1$, distance to $N$ strictly increases and to $N'$ strictly decreases. These statements follow as in A §3: the disk constraints apply also to geometric junctions, with $MB_0=N'B_0=NB_1=1$. If $MB_1<1$ call the row shortened (otherwise intact) and append no actual unit endpoint there. Otherwise the $M$-singles lie strictly on the indicated unit arc. We shall use the strict angular comparison: from $M$, a unit point at an intermediate angle lies strictly nearer to any fixed site other than $M$ than the larger of its distances to the two unit endpoints. The relevant rays are in a common open semicircle by the diameter mate disk.

In a shortened row the other arm at that end is retained. Use also the virtual point $M^*$ of A §3, on the unit arc at $N$ from the mate $A^*$ to $B_1$, where
$$
              (M,A^*)=(P,R),(R,P),(T,S),(S,T)
$$
respectively for the four possibilities. It is the unique point on this arc at distance one from $M$; all $M$-singles lie strictly between $B_0,M^*$ on the circle at $M$. The construction in A uses the directions of $B_0$ only, not selection. For a tested single $Z$ not supported by $A^*$,
$$
              ZM^*<\max(ZA^*,ZB_1)\le d .                      \tag{4}
$$
To conclude that $Z$ is strictly nearer than $d$ to an $M$-single we will additionally check $ZB_0\le d$, which need not be automatic.

The flank tests of A §4 remain valid. In detail, although one of $J,V,L$ is missing, its unit disk still contains all sites by (2) on $F$ and membership in $K$ on the actives. Thus all active targets retain unit-scale visibility. Cut partners still witness all cut targets. For pins outside $H$ the exterior comparisons there use only the polygon, the cut supports, the active diameters and the unit upper bounds, with $D^2<1+d^2$ for the acute scan. Thus every $d$-target in $H$ immediately flanks the relevant block of longer entries, at both ends for pairs in $H$.

Consequently A (11) allows at most $c-1$ polygon positions for $s,t\ge2$, at most two for a singleton list, **plus** the missing mark and
$$
                       PX_s,\ QY_t,\ QX_1,\ RT .                \tag{5}
$$
The four extra positions respectively require the marks $(PS,TX_s)$, $(TQ,SY_t)$, $RX_1$, $TQ$ by the mutual flank test. A selected $V$ excludes $PX_s,RT$ since then $PX_s<VX_s\le d$ or $RT<RV\le d$ by the corresponding retained unit circles at $S,Q$. A selected $J$ excludes $QY_t$ since $QY_t<JY_t\le d$ at $T$.

Hereafter a contact or tie means distance $d$. A single at $M$ can meet only the two neighbors in (3). For junction sites the only possible contacts into $H$ are
$$
                 JY_t,\quad VX_s,\quad VR,\quad LS,\quad LY_1. \tag{6}
$$
Indeed $JX_1<d$ by (2). Also (2) shows that the first, second, fourth and fifth respectively need $SY_t,TX_s,PS,PY_1$. When both $J,V$ are selected neither of the first two can occur, by strict product comparison against $JV$.

## 2. Pairs not touching the polygon

Any two of the singles and junction sites are at distance at most $d$: none is a cut endpoint. We first isolate the possible ties between singles.

**Single-pair claim.** The only possible tie between two singles is one pair of a $P$-single and an $R$-single when $L$ is absent and $PY_1$ missing.

To prove this, write $G$ for the absent junction. An intact row with both endpoints actual immediately excludes a tie to its single by strict angular comparison; here any cut endpoint is also within $d$ of a tested single. If both tested rows are incident to $G$ in (3), the missing endpoint is strictly within $d$ of the opposite single by (2): for $J$ both centers are in $P,T$, for $V$ in $S,Q$, and for $L$ in $Q,R$. The other endpoint is actual, or in a shortened row use (4). For the latter use, its mate is not among these two centers. This covers two singles of the same incident row as well. If both singles are on the same shortened row not incident to $G$, they are strictly closer than the larger of their distances to the selected $B_0$.

The only remaining pattern has one shortened row not incident to $G$ and the other row incident to $G$. By (4) it requires the mate pair $(M,A^*)$, since the shortened row has $B_0$ selected. Check the four possibilities:
* $(R,P)$ with $J$ absent: the $R$-single is within $d$ of $J$ by (2) and of $Y_1$, so the intact $P$ row excludes a tie.
* $(S,T)$ with $J$ absent: the $T$-single is strictly between the unit points $Q,X_s$ at $T$, by (3) and A (5); both are within $d$ of the $S$-single. Likewise for $(T,S)$ with $V$ absent use the unit points $P,Y_t$ at $S$.
* $(P,R)$ with $L$ absent: allow one tie. The $P$ row has the actual endpoint $J$ and the $R$ row has the actual endpoint $X_1$. On each such circle only the single farthest along the row from that actual endpoint can be involved, by strict angular comparison to the endpoint and the last single.

This proves the claim.

For the other pairs note the following:
* A selected $V$ can meet a single only at $P,T$ by (2). A selected $J$ can meet one only at $S,Q$. If both are selected, none of these ties is possible by the two products. Also $VL<VP\le d$ if $V$ is selected, since $V$ is not supported by $P$.
* A selected $L$ can meet only a $P$-single by (2). If $J,Y_1$ are both actual $P$-unit endpoints, this is impossible by strict intermediate comparison. If $PS=PY_1=1$, the enclosing short arc from $S$ to $Y_1$ excludes it even for absent $J$, since $SL<1$ by (2) and $LY_1\le d$. In every other case at most one such tie is possible. Indeed if $PY_1=1$, use the actual endpoint $Y_1$. If $PY_1<1$, we have $PS=1$ and $JL<SL\le d$ even when $J$ is absent, by the order $PS,PJ,PQ,PL$ at $P$ and $PS=PJ=1$. Use the angular comparison from that end. Thus when $J$ is absent this exception requires a missing $PS$ or $PY_1$; when $J$ is selected it requires missing $PY_1$.
* When $J,L$ are selected but $V$ absent, count $JL$ together with any $J$ to $Q$-single ties. These cost at most one by the product on $TQ$. And this group requires $PS<1$: for $PS=1$ we saw $JL<SL\le d$, and every $Q$-single $B$ satisfies $BJ<BS\le d$. Indeed $QB$ lies between $QT,QP$ by A (5), so $B$ lies on the $T$ side of $PQ$. The ray $PJ$ lies between $PS,PQ$ on the opposite side. Compare at $P$ using $PS=PJ=1$.

## 3. Three-target obstruction

Here is the useful form of the middle-ray argument.

**Lemma.** Let $B$ be a planar point, and let three distinct targets be pairwise at most $d$ apart, where $0<d<1$. Suppose each target has a witness at distance one from it and at distance in $[0,d]\cup\{1\}$ from each of the other two. The witnesses may coincide. Then not all three targets are at distance $d$ from $B$.

**Proof.** Suppose otherwise and translate $B$ to the origin. The three distinct rays lie on an arc of width at most $\pi/3$: each pair has minor separation at most $\pi/3$, so unwrap about one of them and compare the extremes again. Write $E,M,G$ in that angular order, with $M$ strictly intermediate. The witness $Z$ of $M$ is nonzero since $d<1$. By expanding the distance inequalities,
$$
                  Z\cdot M\le \min(Z\cdot E,Z\cdot G).
$$
Thus the direction of $-Z$ lies between the two internal bisectors of the intervals $EM,MG$, including the bisectors. Indeed its dot product with the middle unit direction is at least that with either extreme; the two corresponding semicircles intersect precisely in this interval. In particular $Z\cdot E,Z\cdot G<0$ even if one inequality was an equality. Both extremes therefore lie strictly farther than $d$ from $Z$. By the stipulated gap those two distances must be one, so the three targets lie on both a unit circle and a distinct $d$-circle. This is impossible. $\square$

We use this only when $s,t\ge2$. Here are all triples needed, each whenever the named junction is selected:
$$
 \begin{array}{c|c}
 \text{targets}&\text{witnesses in the same order}\\ \hline
       V,T,X_1 & Q,\ X_s\text{ or }Q,\ Y_1\\
       V,P,Y_t & S,\ Y_1\text{ or }S,\ X_s\\
       J,Q,X_s & T,\ L,\ Y_t .
 \end{array}                                                \tag{7}
$$
The third row is used only for absent $V$, hence selected $L$.
For the first two rows use the first alternative for the middle target when its arm is retained and the second otherwise; in the latter case the corresponding leg is retained. All witnesses in $F$ cover all sites. The remaining witnesses $Q,S,T$ cover their entire row by (1) and the junction supports, whether or not the corresponding leg is retained. Thus every witness distance to another target lies in $[0,d]\cup\{1\}$ since there is no length strictly between $d$ and one. In each row the targets are distinct and their pairwise distances are at most $d$: the selected junction is not supported by the listed active target, it does not lie on a cut, and $TX_1,PY_t,QX_s$ are not marks when $s,t\ge2$.

## 4. Accounts

Use in each row of (3) one slot toward each neighbor for the single contacts in $H$ and the indicated endpoint contacts toward that neighbor. Each slot has cost at most one by strict monotonicity. In particular $QX_1,LY_1$ are the $R$-row endpoints; $VR,LS$ are the $Q$-row endpoints. If $V$ is absent, the possible $RT$ takes the $Q$ slot toward $R$: it requires $QT=1$, and $QT$ lies before $QV$ from $QR$, so it cannot tie together with a $Q$-single toward $R$. The positions $PX_s,QY_t$ occupy the $T,S$ slots toward $P,Q$ respectively.

Write $b_M$ for the single count on a row. A row with two slots and at most one nonsingle entry costs at most $1+b_M$. Without that restriction allow one further unit only if both endpoint positions are available. We show that for $s,t\ge2$ the slots and all pairs outside $H$ cost at most $7+b$, counting (5),(6) within these accounts.

**Absent $L$.** By §§1–2 the only nonsingle slot entries are $VR,QX_1$. They are in different rows, so the slots cost at most $5+b$. Allow $JV$ and one single-pair exception. This suffices.

**Absent $J$.** For the $P$ row add the $V$ to $P$-single group to its two single slots. For the $T$ row add the $V$ to $T$-single group **or** $VX_s$ to its two single slots. Each added group costs at most one by the corresponding product. Indeed $VX_s$ requires $TX_s=1$ and then any $T$-single would give a strictly larger distance from $V$ by (3) and the product order, impossible if $VX_s=d$.

Each of those two rows, including the added group, costs at most $1+b_M$. For zero singles only the possible cut endpoint can enter; for at least two singles this follows from the three available slots. With exactly one single, three charges would require that single to meet the first or second triple of (7) at $d$, impossible.

The $S$ row costs at most $1+b_S$, with only $QY_t$ as a possible endpoint. The $Q,R$ rows cost at most $1+b_M$ each, plus one extra apiece only if, respectively, $PS=1$ and $PY_1=1$, by the requirements on $LS,LY_1$. The only remaining possible tie, $L$ to a $P$-single, requires at least one of these marks missing by §2. Thus its cost replaces a lost extra and the total is at most $7+b$.

**Absent $V$.** Add to the $S$ row the group $J$ to an $S$-single **or** $JY_t$. By the product on $PS$ this group costs at most one. Indeed $JY_t$ needs $SY_t=1$, and then it cannot tie in the presence of any $S$-single. This row including the group costs at most $1+b_S$ by the same three-slot argument, now using the last triple of (7). The $P,T$ rows cost at most $1+b_M$ apiece, with at most the position $PX_s$ as a nonsingle entry.

The $Q,R$ extras again require respectively $PS=1$ and $PY_1=1$. The $JL$ or $J$ to $Q$-single group requires $PS<1$, and the $L$ to $P$-single exception requires $PY_1<1$. By §2 each costs at most one, replacing the corresponding unavailable extra. Again the total is at most $7+b$.

**Singleton lists.** Here use the ten slots without (7), plus at most three additional charges. For absent $L$ these are $JV$ and the one single-pair exception; for absent $J$ they are the two $V$ groups and the $L$ to $P$-single exception; for absent $V$ they are the two $J$ groups and the same exception. The product comparisons and endpoint conditions remain the same. This costs at most $13$.

Thus for $s,t\ge2$ the bound, including the ordinary polygon charges and the missing mark, is
$$
                \mu(d)\le (c-1)+1+(7+b)=n.
$$
For a singleton list it is at most $2+1+13=16\le n$. This proves the theorem.

Run **python3 -B verify.py** and compare with **replay.txt** for finite checks of target/witness coverage, single-pair cases, group and endpoint budgets. These checks are diagnostics, not replacements for the geometry. No formal verification, external refereeing or novelty claim is asserted.
