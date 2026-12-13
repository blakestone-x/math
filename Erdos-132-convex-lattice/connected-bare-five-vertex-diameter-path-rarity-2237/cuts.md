# Cuts on the bare four-edge path

Use [the main notation](theorem.md). There is at least one cut. By [2113, Theorem A](../connected-high-deficit-diameter-tree-rarity-2113/theorem.md) we may assume $\delta<p$: the active graph is a tree with four edges and induced matching number two, and the second rank is rich.

## 1. The polygon and accounts

As in [2219, cuts §§1–2](../connected-four-edge-backbone-with-leaves-2219/cuts.md) and [1960](../unit-cut-diameter-component-ledger-1960/theorem.md), the five active vertices and all cut endpoints form the strict polygon
$$
 H=P,X_1,\ldots,X_s,R,Q,Y_1,\ldots,Y_t,V,T,\qquad c=s+t,\quad s,t\ge1 .
$$
The subscripted cut sites are distinguished from ordinary junctions $X,Y$. The occupied cells $X_aY_b=1$ run from $(1,1)$ to $(s,t)$ by steps $(1,0),(0,1),(1,1)$ with simultaneous steps separating the $g$ components of the cuts on their endpoints. The only possible unit contacts within this polygon besides its cuts are the two corners $PR,VQ$ and the four arms
$$
               QX_1,\ PY_1;\qquad RY_t,\ VX_s .
$$
Indeed cuts cross every diameter and disjoint unit edge; $h,y$ cannot be unit, and the two opposed gaps are the gaps between the two path rows. Every side of $H$ is subunit. Ordinary junctions cannot be off-polygon double isolates here; their two supports straddle a cut. The three pivot junctions cannot be cut endpoints by the main projection comparison. Let
$$
 u=[J\text{ selected}],\quad v=[L\text{ selected}],\quad w=[W\text{ selected}],\qquad j=u+v+w .
$$
Outside $H$ there are these $j$ sites, $S_B$ singles with unique unit partner $B$ for each active $B$, and $i$ pins without unit partners. Write $S_1=\sum_B S_B$, $f_A$ for the number of missing arms, $f_C$ for the number of missing corners, and $f=f_A+f_C$. Counting the $c-g$ cuts and the other unit pairs gives
$$
 n=5+c+S_1+j+i,\qquad
 1\le\mu(1)-n=1-g+j-i-f,\qquad g+i+f\le j\le3 .       \tag{2}
$$
By (1) of the main proof,
$$
         p\le hy\le d^2,\qquad d^2>1/2,\qquad D^2\le1+d^2<3d^2.  \tag{3}
$$
Here $d^2>1/2$ uses $\delta<p$. Whenever applying the acute scan of [1899](../exposed-targets-pinned-distance-degree-1899/theorem.md) from a unit ray, a final deviation of exactly $\pi/2$ is allowed: in that proof the intervening deviation is still acute and the coefficient called $\beta$ there remains strictly below one.

We spell out the transfer of the polygon and row tests in 2219 to the larger allowance of two vacancies here.

* At each polygon vertex the block strictly above $d$ consists of its diameter mates or cut partners with the possible flanking units. All vertices have enclosing unit witnesses, by the pivot junctions or cut partners. The first-subunit scan therefore forces a polygon pair at $d$ to flank the blocks at **both** ends. The candidate blocks are precisely those in 2219, deleting every absent end mark. At a single supported at $B$ only the two polygon neighbors of $B$ can be targets at $d$. For this latter scan an exterior single needs the side test from 2219: a single in the outer closed half-plane of a side has distances to both its ends strictly shorter than that side. The common-witness or two-witness argument there applies unchanged. In particular for $PX_1$ when $PY_1<1$ use $Q,Y_1$ as the inner witnesses, since $PQ=D$, $X_1Y_1=1$ and $QX_1,PY_1,QY_1\le1$; this does not require $QX_1=1$. For $QY_1$ use $P,X_1$ if $QX_1<1$, and reverse at the other end. Thus even a double vacancy causes no change in the angular order used by that proof.
* For a single row at $B$, use the following ordered neighbor and boundary rays as in 2219 (9):
$$
\begin{array}{c|cccc}
 B&N&U&B'&N'\\ \hline
 P&X_1&J&Y_1&T\\
 Q&Y_1&W&X_1&R\\
 V&Y_t&L&X_s&T\\
 R&X_s&W&Y_t&Q\\
 T&V&J&L&P .
\end{array}                                                     \tag{4}
$$
For each row $BU=N'U=NB'=1$, and $BB'=1$ unless its particular arm is missing. The single rays are strictly between $U,B'$ in the order from $N$ to $N'$. Distances to $N$ increase strictly, and those to $N'$ decrease strictly. These are independent row tests, not a restriction on other missing arms. For example when $e=BB'<1$, a single $Z$ has $\cos\angle NBZ>BN/2$ while $\cos\angle NBB'=(BN^2+e^2-1)/(2e\,BN)<BN/2$. The $N'$-constraint places the single on the $N'$ side of $U$ as in 2219. In an intact row the same monotonicity includes the unit endpoint $B'$.
* Besides the missing corners and arms, the polygon contacts consist of a strip account below and possible boundary pairs
$$
                  TY_1,\ RX_1,\ TX_s,\ QY_t .
$$
These are the $N'B'$ positions of the first four rows in (4), only if the corresponding arm is unit. Thus each row costs at most one in each of two slots: the singles meeting $N$ at $d$, and those meeting $N'$ at $d$ together with the possible boundary pair. The last row has no polygon boundary pair.
* For a selected pivot junction its distance to its own pivot is below $1/2<d$. The main comparisons give all its remaining possibilities into $H$: $JX_1$ only if $QX_1=1$, $JV$ only if $QV=1$, and the reflected $LY_t,LP$. In (4) charge $JX_1,LY_t$ to the $N$ slots at $P,V$ respectively and $JV,LP$ to the $N,N'$ slots at $T$. Each is an endpoint use and the same strict monotonicity gives capacity one. Moreover a missing $QV$ excludes the **whole** $T$-to-$V$ slot since $JV<QV\le d$ even for a virtual $J$, and likewise at $P$ for a missing $PR$. Thus the last row costs at most $2-f_C$.

For the **strip account** take $s,t\ge2$. As in the flank inventory of 2219 each missing cross cell at $d$ is at a turn or one of the two corners of a simultaneous step. No same-list pairs occur. Allow also at most one of $PY_2,QX_2$ at the start and one of $RY_{t-1},VX_{s-1}$ at the finish. These require the corresponding first or last single step. In a component of $l$ occupied cells there are at most $\max(0,l-2)$ turns. If $g=1$ this yields $c-1$ including the ends. For $g\ge2$ each outer component including its own end costs at most $l-1$, as does each inner component; the $g-1$ breaks cost at most two each. Since the occupied cells total $c-g$, this gives $c-2$. In full, the bound is
$$
                 c-\min(g,2) .                              \tag{5}
$$
When a list is a singleton, $g=1$, all cross pairs are unit, and at most two end extensions occur. When both are singletons allow instead the two possible pairs $PV,QR$. Those pairs require both singleton lists by the mutual flank test. Thus in either singleton situation the strip account costs at most two.

## 2. Supported contacts outside the polygon

Two different pivot junctions cannot contribute when selected together. First $JL<QL<y\le d$. Also $JW,LW<2-D$ by [2219, vacancy (15)](../connected-four-edge-backbone-with-leaves-2219/vacancy.md). Whenever a terminal junction $J$ or $L$ is selected,
$$
                             d>2-D.                         \tag{6}
$$
Indeed for $J$ either unit ray $QX_1,QV$ is strictly outside the wedge of the two mates $P,T$ at $Q$. The distance from $J$ to its end lies strictly between $2-D$ and one by the calculation in 2219, vacancy (16), and the main projection. Reflect for $L$. If both rays at a selected $J$ are missing, (2) forces all three junctions and the rays at $L$ are available. By (6) and the $T$ row, $W$ is then strictly within $d$ of every isolate, even if $W$ is not selected: only $T$-unit sites need checking by projection, and their bounding junctions are $J,L$.

If no terminal junction is selected, (2) gives $j=w=g=1$, $i=f=0$. Here we simply allow $S_T$ additional pairs from $W$ to $T$-singles, and no others to $W$. Throughout, the $T$ row and these additional charges together cost at most $2-f_C+S_T$. If a terminal junction is selected, equality in this allowance entails $S_T=0$.

For $J$ the only possible singles at $d$ are $Q$-singles, by projection. This requires $QX_1<1$ since otherwise $JW<d,\ JX_1\le d$ and intermediate comparison applies. Even in the missing row at most one $Q$-single can count: the closed $d$-disk about $J$ cuts the unit circle at $Q$ in a short arc containing $W$ strictly, and the singles are on one side of $W$ in less than a half-turn. Reflect for $L$.

Two singles in the same row cost nothing since each has distance strictly below $d$ to $U$ by projection and their separation is strictly below the larger of those distances. For two different rows an intact row with both ends actual excludes a tie: its ends are within $d$ of the other single. The same reasoning applies with virtual endpoints whenever they are within $d$ of that single. In particular:

* If a terminal junction is selected, $W$ is strict. With all arms intact, use the $Q$ or $R$ row whenever involved. For the other three rows the endpoints $J,L$ are strictly within $d$ of the other single by projection. If just one arm is missing and $j=2$, the other selected junction may be $W$ or the other terminal. An absent $J$ can obstruct intermediate comparison only against a $Q$-single, and a virtual $L$ only against an $R$-single. **In a missing $Q$ row and with $J$ absent**, this apparent exception needs separate treatment below; reverse for $R$.
* If no terminal junction is selected, the $Q,R$ rows have both ends actual and projection again handles all other pairs.
* When $j=3$ all junctions are actual. A single-single tie needs two missing rows. Even then at most one pair is possible: in each row only the last single toward its missing end can be involved by comparison with the actual $U$.

Here and below a single has at most **two** $d$-neighbors among unit-supported isolates, including cut sites. Their mutual distances are at most one, so their rays on the $d$-circle lie in an arc shorter than $\pi/2$ by (3) (unwrap around one ray). The dot-product proof of [2219, fan §4](../connected-four-edge-backbone-with-leaves-2219/fan.md) excludes any intermediate neighbor: use its unit witness, active or not, which is within one of all isolates. The two extreme targets would be at distance greater than $d$ and hence exactly one from that witness, impossible for three targets on two distinct circles.

### Two end budgets

At the first end use the $P,Q$ rows, include the possible $J$-to-$Q$-single pair, and include any single-single tie assigned to this end. At the other end use the reversed roles $V,R,L$. We claim the bounds
$$
  2+S_P+S_Q+u,\qquad 2+S_V+S_R+v,                            \tag{7}
$$
allowing a shared tie or the virtual-junction exception to be paid with the explicit offsets below. The $T$ allowance above is separate. We give the proof also for missing arms at either end.

With both arms present, the $P$ row costs at most $1+S_P+u$ and the $Q$ row at most $1+S_Q$. If $PY_1$ alone is missing the $P$ row costs at most $1+S_P$: its second slot needs a single. If $QX_1$ alone is missing then $JX_1$ and $RX_1$ are absent, and at most one $J$-to-single charge replaces the $u$ term. In particular if $u=1$ and $PR=1$, **either single arm loss saves one** in (7) before a single-single charge. For the missing $QX_1$ case, equality would require exactly one $Q$-single $Z$ (both row slots require a single), with $ZY_1=ZR=ZJ=d$. But $Y_1,R,J$ are all at one from $P$, contradicting circle intersection.

For two arm losses on different ends, (2) gives $u=v=w=1$, both corners unit. Thus the two savings just found leave at least one even after paying the at most one single-single tie; charge the tie to one of the two savings.

For the virtual-$J$ exception above, $v=w=1$, $QX_1$ is the only missing arm and $i=0$. Only the last $Q$-single toward $X_1$ could tie to another single, since $W$ is actual. The other single can only be at $P$ or $T$, by the endpoint tests. There are at most two such ties by the two-neighbor bound. The $T$ row always has one spare: if $S_T=0$ then $J$ is absent, and otherwise its cost is at most two. If both ties occur the last $Q$-single cannot also meet $Y_1$ at $d$. By strict order no $Q$-single uses that slot, so this row costs at most one, saving another unit against $1+S_Q$. This pays both ties. Reverse for the other end.

It remains to check **both arms missing at one end**, say $QX_1,PY_1<1$. Here $u=v=w=1$, both corners unit and $i=0$. Each of the two rows costs at most two slots, zero on an empty row. Add at most one $J$-to-$Q$-single pair and at most one single-single pair. With $m=S_P+S_Q$, the total is at most $3+m$ as required: this is immediate for $m=0,1$ or $m\ge3$; at $m=2$ six would require a single on each row and the $Q$-single to meet $Y_1,J$ and the other single at $d$, excluded by the two-neighbor bound.

In this double vacancy case, if **both missing arms are at $d$, $JV=d$**, we save one in (7). If either row is empty the assertion follows from the preceding counts. Otherwise no $Q$-single $Z$ can meet $J$ at $d$. Indeed $QZ=QV=1$, $JZ=JV=d$ would make $Z$ the reflection of $V$ in the angle bisector $QJ$. Since $QV$ is exterior past $QT$, $QZ$ lies beyond $QP$ opposite $T$. At $P$, $PZ$ thus lies on the other side of $PQ$ from $PJ$. Every $P$-single lies still farther in angle from $PZ$ than $PJ$ does by (4), so would be farther than $d$ from $Z$, impossible. Hence the claimed saving fails only if $m=2$, with singles $B,Z$ at $P,Q$ using both slots each and $BZ=d$. Then
$$
                 BZ=RZ=Y_1Z=PY_1=d,\qquad PB=PR=1 .
$$
On the $d$-circle at $Z$ the two points $B,R$ are mirror images about $ZP$; they are within $d$ of each other since $B$ is a single. Their common angle from $ZP$ is therefore at most $30^\circ$ or at least $150^\circ$. The first option contradicts $PB=1$ since $PZ\le d$. But $Y_1$ makes an acute angle with $ZP$ because $PY_1=Y_1Z=d$. Thus $BY_1>d$, again impossible for a single. This proves the saving.

## 3. Pins without unit partners

Suppose $i\ge1$. By (2), $j\ge2$, $f\le1$ and if an arm is missing all three pivot junctions are selected. Every vertex of $H$ has an **actual isolate** unit witness: at a cut site use its partner, at $T$ a terminal junction, at the other four vertices their arms or a selected junction.

A pin sees no selected pivot junction at $d$ by projection, and no single from an intact row by (4): it sees both endpoints within $d$ even if a geometric pivot is absent, by the same projection. Nor can it see a single $B$ in a missing row at $d$. Indeed that would strictly expose $B$ by the $d$-disk at the pin. By the active gap rule of [1867, Where marks can occur](../second-distance-occupancy-defect-1867/theorem.md), if $B$ is supported at $P$ then it inserts in the $Q,V$ gap, and if at $Q$ then in the $P,R$ gap or the $P,T$ seam. The seam is impossible: the unit radial steps at $Q$ toward both mates are strictly inside the pin disk by convexity, and so is the whole short unit arc between them, since the pin disk has radius below one. Crossing all cuts puts the insertion between $Q,Y_1$ or between $P,X_1$ respectively. In the first case $QX_1=1$ because only the $P$ arm is missing. Thus $X_1$ sees $Q,Y_1$ at one, with the visible $B$ between them at distance at most $d$, contradicting the acute scan. In the second use $Y_1$ seeing $P,X_1$ at one. Reflect for the other end.

Each pin has at most **three** $d$-contacts in $H$. Indeed by (3) and the short-arc proof in 2219, fan §4 the contact rays lie in an arc of width below $120^\circ$ and every nonconsecutive pair is at $D$. Four targets would require both the first-to-third and the longer first-to-fourth chords to equal $D$.

When $s,t\ge2$ and $g=1$, at most **two** such contacts are possible unless a missing arm is **strictly** below $d$. For three let $A,B,C$ be the ordered targets. We have $AC=D$. Any site other than the pin seeing $A,C$ within $d$ sees $B$ strictly within $d$: the equal-radius disk cuts the circle at the pin in a short arc. Up to reversal $AC=PQ$ or $QT$.

* In the first case the only intermediate actives possible are $V,R$ (another diameter to either end is too long); test them with $X_s,Y_t$ respectively. Both test sites see $P,Q$ within $d$. In the second case the only possible intermediate active is $V$, tested by $X_s$ which sees $Q,T$ within $d$. Thus an active intermediate forces its tested arm strictly below $d$.
* For a cut site $B$ use one of its cut partners. On either opposite list at most one partner has a unit arm to one of $A,C$: for $PQ$ the exceptions are $X_1$ on one list and $Y_1$ on the other; for $QT$ only $X_1$. If the sole partner is exceptional with that arm present, both polygon neighbors of $B$ have this same partner by the connected staircase and that arm. Explicitly the cells in the first row or column advance singly until the first advance in the other coordinate; a site with just this first partner must occur before that change, and the corresponding initial arm supplies the preceding neighbor if needed. The two neighbors lie on the partner's short unit arc with $B$ strictly between them by polygon order. The pin disk contains both neighbors, hence $B$ strictly because $d<1$. This is impossible.

Finally if $i=2$, (2) forces $g=1$ and every arm present. The two pins cannot be at $d$ from one another. Otherwise each is exposed by the disk at the other. Their segment must cross all diameters, cuts and arms: the whole set lies in the common $d$-lens and two sites in the same closed half-lens are at distance at most $d$. In the augmented strict polygon the pins therefore occupy the two opposed gaps, by alternating sides of the diameter path. A position before $X_1$ or $Y_1$ is excluded by the corresponding crossing with $QX_1$ or $PY_1$, and similarly after the last sites. For interior insertions after $X_a,Y_b$ every cut $(r,l)$ must have $r\le a,l\le b$ or $r>a,l>b$, by crossing. To get from $(1,1)$ to $(s,t)$ would require a simultaneous step, a contradiction.

Thus for $s,t\ge2,g=1$ we may count $2i$ plus any third contact, paying that third by a missing arm **not** at $d$: when a loss is needed $i=1$. For $g\ge2$ at most one pin is possible.

## 4. Summation and the unique remaining pattern

If a list is a singleton, (5)'s singleton replacement costs at most two. Allow $f\le2-i$ missing entries, all ten row slots and $3i$ pin contacts. Outside these, if neither terminal junction is selected there are at most two $W$-to-single pairs by circle intersection. Otherwise there are at most three additional supported-isolate pairs by §2: two possible terminal-to-single pairs and a single-single tie, or the virtual exception with at most two ties. With $i=2$ there are none of these additional pairs, since all junctions and arms are present. Hence the total is at most $19\le n$.

Take $s,t\ge2$. First use (5), $f$ for missing arms and corners adjusted as in §3, the two budgets (7), $2-f_C+S_T$ and $2i$. For $g\ge2$ also allow one pin surcharge if $i=1$. This gives
$$
 \mu(d)-n\le 1-\min(g,2)+f_A-w+i+[g\ge2,\ i=1]
 \le 1-\min(g,2)-g+u+v-f_C+[g\ge2,\ i=1].                \tag{8}
$$
The virtual exception uses the indicated spare(s) in these same allowances, never an additional payment. For $g\ge2$ the right side is nonpositive. For $g=1$ a violation requires $u=v=1$, $f_C=0$, and equality in all the accounts. In particular $S_T=0$ and $JV=LP=d$. With one missing arm at an end §2 saves one, even after any third pin payment from §3. With losses on opposite ends it still saves one after the possible shared tie. With two on the same end $i=0$ and both losses would have to be exact $d$-pairs, so the double vacancy saving applies. Hence every arm is present.

At the first end $PR=1$ and $J$ actual imply $RX_1<JX_1\le d$: at $P$, $PR$ lies between $PX_1$ and $PJ$ by polygon order and the interior position of $J$ in triangle $PQT$. The $Q$ row therefore needs a single to use either slot. Equality in (7) forces $S_P=0$, $S_Q=1$, both slots in each row, hence
$$
           JX_1=TY_1=JV=d,\qquad QZ=1,\quad RZ=Y_1Z=d         \tag{9}
$$
for the sole $Q$-single $Z$. The reflected conditions hold at the other end. In particular $S_1=2$ and $n=5+c+2+j+i\le c+12$ gives $c\ge7$.

Equality in (5) requires every pair of successive single steps to turn, and every turn's missing cross cell and both allowed end extensions to have distance $d$. These conditions together with (9) are impossible by the [alternating-strip obstruction](strip.md), completing the cut proof.
