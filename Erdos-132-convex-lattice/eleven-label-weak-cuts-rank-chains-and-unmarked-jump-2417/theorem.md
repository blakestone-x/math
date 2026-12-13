# Rank chains force an unmarked doubly selected jump

Let $n\ge23$ distinct planar sites realize **exactly eleven distances**, with the two largest normalized to $D>1$ and one. A distance is rare if it occurs on at most $n$ unordered pairs. Assume at least three nontrivial diameter components, at least one cut (a unit pair of diameter isolates), and minimum separation
$$
                   m\ge w=\sqrt{D^2-1/4}-\sqrt3/2 .
$$
The counts below are on the original set. Let $f$ count single-edge components and call these blocks single edges.

**Theorem.** If there are not two distinct rare distances, then:

1. $f=4$ or $5$. There is exactly one nonstar tree of order at least five, there is no star of order at least four, every site has a unit or diameter partner, and the unit multiplicity is $n+1$. There are five or six nontrivial components.
2. In the original cyclic diameter word, a vacant jump between two single edges has **both sides selected and neither crossed leg marked** (type $B_2$). In one of the two directions its immediate predecessor is $F_1,A_2,C^+$ or a facing $A_1$ as defined in §1. The cyclic wrap is allowed.
3. With just the active and cut endpoints retained for the convex polygon, the two open arcs of either of these two single edges each contain at least $f+2$ and at most eight vertices; together they contain at least $2f+5$. Numbering actual lengths in increasing order, the two unmarked crossed legs have ranks at least $f+2$, at least one of rank at least $f+3$. See §5 for the exact additional contacts and nearest ranks.

Consequently the two-rare conclusion holds under the stated assumptions if $f\notin\{4,5\}$ or if the indicated jump with its predecessor is absent. The same rarity implications apply with **at most** eleven lengths by [2381][m2381] for fewer, and with no label cap for $n=23,24$: the cut gives a forest by [1960][m1960], and there are at most $\binom n2-3<11(n+1)$ nondiameter pairs. This is a structural reduction, not a proof that the remaining jumps are impossible.

## 1. Cost, direction and paths

Suppose two rare lengths do not exist. The inputs from [2389 §1][m2389], [2400][m2400] and [2411][m2411] give a diameter forest with a nonstar tree of order at least five and $f\ge4$, hence $h\ge5$ nontrivial components. With $r$ the unit multiplicity minus $n$, $i$ the number of diameter isolates without a unit partner, and $B$ the number of nonstars of order at least five,
$$
              1\le r,\qquad
              2\left(r+i+B+\sum_{\rm stars\ U}\max(0,|U|-3)\right)\le f .   \tag{1}
$$
Include single edges among the stars. Put $p=D^2-1$; the actual ranks satisfy
$$
 \begin{gathered}
 m=\lambda_1<\cdots<\lambda_9=d<\lambda_{10}=1<\lambda_{11}=D,\qquad d^2>1-p,\\
 \lambda_2^2\le3.733\lambda_1^2,\qquad
 \lambda_{j+1}^2\le4\lambda_j^2\quad (2\le j\le9).
 \end{gathered}                                                          \tag{2}
$$
Call distances below one low. No padding of the list is used.

Recall the following original-set facts from [1960 §§1–2][m1960] and [2389 §1][m2389]. The actives (diameter endpoints) and cut endpoints form a strictly convex polygon. Diameter cells in the lifted order advance a single coordinate within each component block and both coordinates in a jump, exchanging row names at the wrap. Use either direction of reading and either simultaneous naming of the two rows. A jump is occupied if cuts join its two gaps, vacant otherwise. A crossed mark at $(W,R)\to(N,S)$ means $WS=1$ or $RN=1$. Such marks occur only at vacancies, and are the only possible active units across blocks. A selection is a diameter isolate outside the cuts with two unit partners. These select the sides $WN,RS$ of vacancies only, at most once per side. A selection has **all** other contacts low.

Let $F_j,A_j,B_j$ denote vacancies with respectively zero, one or two crossed marks missing, having $j$ selections. A face of $A_1$ is called **facing**, or $V$, at the block for which the selected side uses the *remote* endpoint of the marked leg. Exactly one face qualifies. For example if $(W,R)\to(O,S)$ has $WS=1$ and the selection uses $RS$, it faces $WR$. The analogous contact is available at either end of an $A_2$.

At an occupied jump the cuts are ordered in the two forward shores. The near pair is the first-first cut at the starting block or last-last cut at the ending block. There are four possible arms, units from a first or last site to the corresponding opposite active; these are the only possible active contacts at unit distance from a cut endpoint. A singleton shore can use both arms. A face with **both** its arms present is called $C$. Call it $C^+$ if a site of its near pair has another unit partner besides the pair itself and the facing arm, $C^-$ otherwise. We do not require all four arms or a connected cut graph for these labels.

### A charge in half-units

Let $b$ count internal defects, meaning a repeat of single-step type or a switch without a mark at the fourth corner. Use jump costs
$$
 d_J=\begin{cases}
    1-j+b_J &\text{vacant, with }b_J\text{ missing marks},\\
    \ell_J+g_J-1 &\text{occupied, with }\ell_J\text{ missing arms and }
          g_J\text{ cut components on their endpoints}.
 \end{cases}
$$
By [2389 §1][m2389], $r=f-i-b-\sum d_J$. Only $F_2$ has negative cost, namely $-1$. As in [2411 §6][m2411], start with two credits per defect and $2d_J$ credits at each positive jump. Spend one for each end of an $F_2$: the nearest defect at a nonstar, or the opposite face of that same block at a star. The existence and disjointness are [2400 §§2–4][m2400]. In particular each defect is used at most twice, and a star's opposite jump must be a $B_0$ or have **both** arms missing at that star. This leaves $2(f-i-r)$ credits, less than $2f$. We redistribute only the unspent credits, using no other reservations from (1).

Join successive single edges across the **neutral vacancies** $F_0,A_1,B_2$ of cost one. These form paths, including isolated vertices: they are subgraphs of the original component circle and a nonstar is present. Assign unspent credits to the paths as follows, adapting the run count of [2371 §5][m2371]:

* Each internal path jump gives two. A neutral vacancy with only one incident single edge gives both credits to that edge. Indeed no credit at a neutral jump paid for an $F_2$. Each vacancy of cost at least two gives two per incident single edge: at cost two nothing was spent and at cost three at most two were spent.
* At an occupied jump set aside two per missing arm at its own face, less any $F_2$ spending there. A face with one missing arm has two, one with two has at least three. Give one credit to each $C^-$ face at a single edge. Its near pair is an isolated edge of the cut graph. If $g_J>1$, use the $2(g_J-1)$ spare credits, enough even if both faces need one. If $g_J=1$, this cut is the whole cut graph at the jump and **both far arms are missing**, or a further partner would exist. Transfer one from those missing arms, leaving at least two at the far face. Both faces cannot need this transfer. Thus every face at a single edge with a missing arm gives its path at least two.
* An outer $F_1,A_2$ or $C^+$ gives zero. An outer $F_2$ was already paid; it can occur only at a singleton path and its other face gives at least two by the preceding rules.

These are assignments to distinct incidences, including the occupied wrap with the opposite row names. The first and last arms of a singleton shore are **different pairs**, and the transfer is counted only once. No credit is used by two paths.

A path on $a$ single edges gets $2(a-1)$ from its internal jumps. Some path has outer contributions totaling less than two. Its two outer faces are therefore from $F_1,A_2,C^+,C^-$ and at least one is not $C^-$. This is the starting point of the directional argument in §5.

## 2. Rank chains and the two scales

Fix **any** single edge $WR$. Let $\mathcal H$ consist just of all actives and cut endpoints. Every $Q\in\mathcal H\setminus\{W,R\}$ has a partner $Y$ across $WR$: use a diameter at an active or a cut otherwise. This is a proper crossing by [1960 §1][m1960], since $W,R$ have no other diameter partners. In particular $PY\le QY$ for every site $P$, as a cut mate cannot have a diameter.

On either open arc of the polygon $\mathcal H$ from $W$ to $R$, distances to $W$ increase strictly and those to $R$ decrease strictly. In fact for $P$ before $Q$ on the arc, $W,P,Q,Y$ are in convex cyclic order up to reflection, with $Y$ on the other arc, so
$$
                  WQ+PY>WP+QY .
$$
This gives $WQ>WP$; reverse the arc and use a partner of $P$ for the other assertion. Each arc has at most ten vertices since all its distances to $W$ are nondiameters.

Let $M_-,M_+$ be the two arc populations, below and above $WR$ when $W$ is at the origin and $R=(D,0)$. Then
$$
   M_-,M_+\ge f+2\ge6,\qquad M_-+M_+\ge 2f+5\ge13.                    \tag{3}
$$
Indeed the other $f-1$ single edges, two disjoint diameters in the nonstar, and one cut each contribute a vertex to each arc. Together there are at least $2(f-1)+5+2$ distinct sites, since the nonstar has order at least five. No disjointness of rank **sets** on the two arcs is asserted. On an arc of size $M$, the nearest distance to $W$ and the nearest distance to $R$ each have rank at most $11-M$. They refer to opposite ends of the arc, not to the first two distances to $W$. Thus both are among the first five, and on at least one arc both are among the first four.

For the scale choose four of the single edges including $WR$ and two disjoint diameters in a nonstar. Add one actual cut. The seven directions modulo $\pi$ are distinct by crossing. As in [2334 §1][m2334], the gap between a cut and a diameter is at least $\chi$, between diameters of different blocks at least $2\psi$, and for the only possible pair in the same block at least $2\tau$, where
$$
    \chi=\arccos((2-p)/(2D)),\quad \psi=\arccos(1/D),\quad
    \tau=\arccos((1+1/D)/2).
$$
Indeed swapping heads in a sum of vectors at the gap gives two lengths at most one, except that the pair in the nonstar permits one exchanged diameter (not two by acyclicity). Thus $\chi+4\psi+\tau\le\pi/2$.

When actual cuts occur on **both** faces of $WR$, take instead those two near cut pairs with the same six diameters. The cut endpoints are in distinct gaps and the cuts are disjoint. They are immediately on either side of $WR$ in projective order: no chosen end intervenes between $W$ and either near end. Crossing chords in their endpoint order have this direction order, by the positive determinant on $a,b,a',b'$ for the vectors $a'-a,b'-b$ and reversal at the wrap. The opposite route from one cut to the other has the other five diameters. There are four cut-diameter gaps and four diameter-diameter gaps, at least three of the latter across blocks. Thus $2\chi+3\psi+\tau\le\pi/2$.

We use the resulting strict bounds
$$
  p<.069,\qquad p<.060\ \text{in the two-actual-cut case}.           \tag{4}
$$
For direct rational checks, at $p=.069$ use $D>1.0339$ and $(\chi,\psi,\tau)>(.365,.2567,.1812)$ componentwise. At $p=.060$ use $D>1.02956$ and $(.3417,.2401,.1695)$ respectively. At each given argument $u$, $1-u^2/2+u^4/24-u^6/720$ exceeds the corresponding defining cosine using that lower bound for $D$ and the indicated $p$. The required sums already exceed $11/7$ and all three angles increase with $D$. The second bound is never applied to a selection playing a measured role.


## 3. Six incompatible local readings

Here and in the directional proof let $F$ mean $F_0$ or $F_1$, and $V^*$ mean $A_2$ or the facing end of $A_1$. At the latter two take the selection on the side containing the remote endpoint of the present crossed mark. Reverse the word to put the desired face on the right of $WR$, and simultaneously exchange the two row names when needed. We exclude all these combinations:

| Mode | Right | Left | Seventh site | Scale cap |
| :-- | :-- | :-- | :-- | :-- |
| 0 | $F_1$ | $F$ | selection $X$ | $.069$ |
| 1 | $F_1$ | $C$ or $V^*$ | selection $X$ | $.069$ |
| 2 | $C^+$ | $C$ | further unit partner $O$ | $.060$ |
| 3 | $C^+$ | $F$ | further unit partner $O$ | $.069$ |
| 4 | $V^*$ | $C$ or $V^*$ | actual active $O$ | $.069$ |
| 5 | $V^*$ | $F$ | actual active $O$ | $.069$ |

The proof of the table is by the signed roles here and the certificate in §4. In particular a $C^+$ facing a $V^*$ is mode 4 with $V^*$ on the right, **not** mode 2.

### Roles and contacts

Use the six basic sites $W,R,N,S,Z,T$ with right pair $N,S$ and left pair $Z,T$. In all cases
$$
         WR=D,\qquad RN=WS=RZ=WT=1.                                \tag{5}
$$
The right and left pairs have length $D$ for an $F$, one otherwise. All other pairs among these six are low. Take $W=0,R=(D,0)$, with the next first-row active below $WR$, the second above, reflecting if necessary. When all four neighboring sites are actual actives or cut endpoints, the cyclic order is $W,N,T,R,S,Z$ positive. This follows by reading along the rows around $WR$, using the exchanged rows at any occupied wrap.

* For $F$ take the actual neighboring diameter. At a right $F_1$ arrange for $X$ to select $WN$; all its contacts other than to $W,N$ are low.
* For $C$ take the nearest actual cut, first-first on the right or last-last on the left. For right $C^+$ put the further partner $O$ at $SO=1$ by row exchange. It follows $N$ on that shore, either another cut endpoint or the far active. Thus $W,N,O,S$ are in positive order. The pairs $NO,WO,RO$ are low. A later cut endpoint cannot use the starting arm; for the remote active there is no crossed mark at this occupied jump. A same-shore active cannot be an arm partner.
* For right $V^*$ the actual next diameter is $OS$, with $WS=1$ and $RO<1$. The selection $N$ is on $RS$. Thus $SO=D$, $WO,NO<1$, and (5) holds. A second selection in an $A_2$ is not needed. On the left use the reflection of this rule in **either** row order. Explicitly, from a preceding actual cell $(U,V')$ with $RU=1$ and $WU$ selected, take $Z=U$ and $T$ that selection. With $WV'=1$ and $RV'$ selected take $T=V'$ and $Z$ that selection.

There are no other high contacts involving the seventh site within the seven. For all these statements, cut endpoints from different jumps cannot be paired, their arms reach only their own two adjacent blocks, and exterior actives at opposite jumps are in different, nonadjacent blocks since $h\ge5$. All selections use only the indicated supports. This also shows distinctness: the two jumps are different in the original word, their selection pairs are different, and the named cut sites and actives are distinct from them.

For the substitution at right $V^*$, $N$ lies below $WR$ and $W,N,S$ is positive, with
$$
       \angle WSN<\angle WSO<\angle WSR,\qquad
                  WO^2>(D-1)^2+D\,WN^2 .                            \tag{6}
$$
These are the signs in [2411 §4, mode 0][m2411]; they use $W,O,R,S$ positively ordered, $WS=1$, $RO<1$, $RN=SN=1$ and $WN<1$, not the second selection. In detail, the other junction on $RS$ misses the unit disk at $W$ by the midpoint bound $D-RS/2>RS/2$. With $\alpha=\arccos(RS/2)$ the cosine law gives $\angle WRS,\angle RSO<\alpha<\angle WSR$. The ray $RN$ passes $RW$, and $SO$ lies between $SN,SR$. This proves the signs and (6) by the cosine law at $S$. In particular $W,N,R,S$ is positively oriented in the sense of convex order: $R,S,N$ is positive as $N$ is on the side of $RS$ containing $W$, and the other triples have the signs just obtained. On the left $Z$ is above and $T$ below $WR$ in both readings. Thus (6) shortens exactly the substituted side, and the virtual pair is never used as a crossing cut.

### Rank restrictions

Write $x=WN,y=RS,z=WZ,t=RT$. For actual neighboring roles these are the nearest distances in $\mathcal H$: $x,t$ on the lower arc from its two ends, $z,y$ on the upper. Indeed the active gaps of a vacancy have no cut endpoints, and at an occupied gap the chosen sites are nearest on the shores. If a selection substitutes for an end in a $V^*$, the measured distance is **smaller** than that to the actual nearest site by (6) or its reflection. It too is an actual length and has strictly smaller rank. Therefore in all modes
$$
  \operatorname{rank}(\max(x,t))\le 11-M_-,
       \qquad\operatorname{rank}(\max(z,y))\le11-M_+ .               \tag{7}
$$
Both right sides are at most five and one is at most four. For a right $V^*$ we also use (7) with $WO$ in place of $x$.

At least sixteen sites beyond the seven remain. They are within unit distance of both $W,R$. In modes 0–1 they are low to $X$. In modes 2–3 they are within unit distance of both $N,S$ because those are actual cut endpoints. In modes 4–5 they are low to $N$ because it is the selection, but $S$ may have **additional diameter partners**. No other restrictions on their upper ranks are used in the general contact test.

For the two chain tests take just the remaining members of $\mathcal H$. Their contacts to $W,R$ are **low**. Indeed the nearest arms or crossed marks at either end of $WR$ are all present among the named anchors whenever unit. In particular the unmeasured active across a $V^*$ has no crossed mark to $WR$, and an unmeasured selection is not in $\mathcal H$. Modes 0–1 and 4–5 remove at most two vertices of each open arc, since $X$ or the substituted $N$ is not in $\mathcal H$. Modes 2–3 remove at most three below ($N,T,O$) and two above ($S,Z$). By (3), among remaining sites the lengths of strictly ordered low chains of distance pairs to $W,R$ must be at least
$$
  \begin{array}{c|ccc}
     &\text{below}&\text{above}&\text{combined}\\ \hline
     0,1,4,5 &4&4&9\\
     2,3     &3&4&8 .
  \end{array}                                                       \tag{8}
$$
Extra sites in a gap that do not belong to $\mathcal H$ never enter this argument.

## 4. Certificate of the table

For coordinates put $J$ equal to positive quarter-turn and
$$
 L(v)=\sqrt{1-v^2/4},\quad
 A(v,s)=2L(v)L(s)+vs/2,\quad
 H(v,s)=vL(s)+sL(v),\quad
 U(v,s)=1-2vs(L(v)L(s)-vs/4).
$$
We use the measured identities of [2411 §4][m2411], restating them to specify the search. With $a=p/x$, $b=p/z$, all the quotients are below two since $p/m\le p/w=w+\sqrt3<2$. Set
$$
 \begin{aligned}
    e&=((x+a)/2,-L(x-a))/D,\quad e'=((z+b)/2,L(z-b))/D,\quad N=xe,\quad Z=ze',\\
    K&=a\left(-e/2+\frac{a-2x}{4(L(x)+L(x-a))}Je\right),\\
    K'&=b\left(-e'/2-\frac{b-2z}{4(L(z)+L(z-b))}Je'\right).
 \end{aligned}
$$
Then $C=S-R$ equals $-ye$ for $NS=D$ (with $y=a$), or $K$ for $NS=1$. Likewise $E=T-R$ equals $-te'$ for $ZT=D$ (with $t=b$), or $K'$ for $ZT=1$. These formulas follow by projection in the frame $e,Je$ and its reflected version on the left. For a unit pair $NS$ use $p=xyA(x,y)$: in the frame $N=(0,0)$, $S=(1,0)$ we have
$$
              W=(x^2/2,xL(x)),\qquad R=(1-y^2/2,-yL(y)),
$$
including the measured $V^*$ since the same signs hold. Thus with $p/y=xA(x,y)$ we can also read $C=y(-(y+p/y)/2,L(y-p/y))/D$. For $ZT=1$ use $t=|K'|$ with the common factor $b$ pulled out, and the reflected identity $E=t(-(t+p/t)/2,-L(t-p/t))/D$ with $p/t=zA(z,t)$.

Take the eight squared low slots
$$
 x^2,\ y^2,\ z^2,\ t^2,\ |Z-N|^2,\ 1-p-2E\cdot N,\ 1-p-2C\cdot Z,\ |C-E|^2 .
$$
The dot products give $NT^2,SZ^2$ by (5). In modes 0–1 $X=R+K$ from the unit junction on $WN$ in the direction of $R$; add
$$
             |K|^2,\quad |K-E|^2,\quad 1-p-2K\cdot Z
$$
for $RX=SX,TX,ZX$.

### A common parameter for the actual extra partner

In modes 2–5 let $\rho=SO$, one for a cut partner (modes 2–3), $D$ for the actual active across a $V^*$ (modes 4–5). Put $\sigma=\rho-1$, $\delta=\rho^2-1$ and $O'=S+(O-S)/\rho$. Let $q=NO'$ and $u=WO'$. Along the unit circle about $S$ the order is $W,N,O'$ on the minor arc. For a $C^+$ this follows from the convex order $W,N,O,S$ and $SW=SN=SO=1$. For a $V^*$ use (6). In either case $WO^2=\sigma^2+\rho u^2<1$, so $u<1$ and $0<q<u$. The minor arc statement uses that the angle at $S$ through $SN$ is less than $\pi$; in particular the other possible arc is not used.

By chord addition $u=H(x,q)$. Returning to $W=0,R=(D,0)$ gives
$$
 \begin{aligned}
 O&=(-\sigma+\rho u^2/2)S-\rho u L(u)JS\\
  &=S+\rho(q^2/2-1)(S-N)-\rho qL(q)J(S-N).
 \end{aligned}
$$
Indeed in the $NS$ unit frame used above $O=(1-\rho+\rho q^2/2,-\rho qL(q))$. The five added squared slots are
$$
\begin{array}{c|l}
 WO,\ NO&\sigma^2+\rho u^2,\quad \sigma^2+\rho q^2\\
 RO & \sigma(\rho-y^2)+\rho U(y,q)=D^2+\delta+2C\cdot O\\
 TO,\ ZO & 1+\delta+2(C-E)\cdot O,\quad |O-Z|^2 .
\end{array}
$$
The $RO$ expression follows by subtraction in the $NS$ frame, and the dot expressions by $|O|^2-2S\cdot O=\delta$. Intersecting two enclosures or using direct squared differences as well does not lose any true values.


### Search and rank proof

Use [verify.cpp](verify.cpp), assertions enabled.

    g++ -std=c++20 -O3 verify.cpp -o verify
    for i in 0 1 2 3 4 5; do ./verify "$i" || exit 1; done > actual.txt
    diff -u replay.txt actual.txt

Bisect the three primary variables $x,y,z$ together on $[1/512,1]^3$, starting at depth zero. See (2). In modes 0–1 take $p=xy$; in 2–5 take $p=xyA(x,y)$. Use the closed caps (4) with $.060$ only in mode 2. On the left take $b=p/z\le1$ for a diameter pair, $\le2$ otherwise. Add the slot $[1-\overline p,1]$ for $d^2$ and clip low slots to $[\eta,1]$, where $\eta$ is the maximum of $1/262144$ and the lower bound on $w^2$. From primary depth four in modes 2–5 bisect $q$ on $[0,1]$ to the current primary $x$ width or less and clip $u$ to $[0,1]$. All bisections share endpoints. Any surviving $q$ branch defers the primary box for further subdivision. Count terminals still unresolved at depth 13 in modes 0–1 or 12 in modes 2–5 as open.

**Stabs with rank bounds.** On the initial list and after adding the local slots, sort by increasing upper endpoint. Use the first upper endpoint as the first stab. If a new lower endpoint is not reached by the last stab, advance to the lesser of its upper endpoint and four times the previous stab, except use the multiplier $3733/1000$ rounded upward for the second stab. Repeat until reached. As in [2411 §5][m2411], stab $j$ dominates $\lambda_j^2$: when an advance is needed the earlier true ranks are all too small, so the next is bounded by both this slot's upper endpoint and (2). Thus reject more than nine stabs or a final one $c$ at index $j$ with $4^{9-j}c<1-\overline p$.

For a required lower bound $v$ on the square of a length, the first stab reaching $v$ gives a **lower bound** on that length's true rank, by the same domination. If no stab reaches it, the number made is still a lower bound. Thus test (7) using the maximum lower endpoint in each of the pairs of squared slots. The larger of the two maxima must be reached by rank five, the smaller by rank four, using the above lower-bound convention. In modes 4–5 test also with $WO^2$ instead of $x^2$ when available.

**Auxiliary tests.** Apply to all seven sites, from depth nine in modes 0–1 or at the terminal $q$ intervals in modes 2–5. Greedily select a disjoint sublist of squared slots in earliest-ending order with strict separation. If there are $k$ entries, entry $j$ numbered from zero has rank at most $10-k+j$. Hence use as a lower bound $m_0^2$ on $m^2$ the maximum of $\eta$ and these lower endpoints divided by their corresponding $4^{9-k+j}$ rounded down.

For $k=9$ these intervals cover the nine ordered low ranks. Append $1,D^2$ and for each of the $10^2$ ordered pairs $l,b'$ among the first ten squared ranks try both signs at
$$
              \xi=(l-b'+D^2)/(2D),\qquad
                  (\xi,\pm\sqrt{l-\xi^2}).
$$
Discard strictly negative upper radicands or a contact to any remaining anchor missing all allowed intervals from §3. For fixed true ranks at least sixteen choices must remain as each gives at most one site. Both signs at a tangency only relax this condition.

For each sign put a one in a table at each surviving pair with both ranks low, ordering the first coordinate by increasing rank and the second by **decreasing** rank. Require (8) for the longest chains of ones strictly increasing in both table indices. Maximize on each prefix, dropping the last row or column or adding the corner entry to the upper-left prefix maximum. A chain omitting the corner cannot use the last row and column together. The true chains exclude the seven anchors. Reusing ranks across signs is allowed. If both tests still pass from depth ten, bisect the squared rank-nine interval to four levels or one grid unit; require both tests on **one common subinterval for all choices**. A feasible branch retains the box.

For $k<9$ use the spatial cover of [2411 §5][m2411] with the new contact budgets and sixteen-site target. From primary depth eight (nine when $k\le6$), bisect both coordinates on $[-2,2]^2$. On each square test all contacts against $[m_0^2,D^2]$ and the upper restrictions, adding required low contacts and contacts unable to meet either upper rank to the list for stabbing again. A surviving square with diagonal strictly below $m_0$ can join an existing rectangle only if the bounding rectangle still has diagonal strictly below $m_0$. Otherwise start a rectangle when the square side is below $m_0/16$, subdividing if not. Each rectangle holds at most one site. Reject a completed cover with fewer than sixteen rectangles. Reaching sixteen or exceeding 3,000 visits defers.

If deferred with $k\ge6$ at depth at least twelve, repeat collecting the square-to-rectangle assignments, deferring if exceeding 3,000 visits or 1,000 records or reaching 64 rectangles. For a forced low contact not meeting any disjoint interval record which of the sixteen closed bins $[j/16,(j+1)/16]$ it meets. One may omit a contact meeting either high interval unless restricted to low. Try every nondecreasing tuple of $9-k$ bins with repetitions. Keep only squares whose every record meets the tuple. Reject only if **every** tuple leaves fewer than sixteen distinct rectangle IDs. Indeed the true ranks, after assigning one to each disjoint interval, give a single tuple working simultaneously for every other true low contact. No ordered-chain condition is required of this second cover.

Endpoints are integers scaled by $2^{34}$, with exact sums and differences guarded below $2^{61}$ in magnitude, all four product extrema by signed 128-bit integers with outward shifts in C++20, and positive reciprocals by division enlarged one unit above. All variable divisors are positive by the length domains and $L(x),L(z)\ge\sqrt3/2$. Integer-square corrections in both directions and one-unit upper enlargement make the root enclosures independent of floating accuracy. Lower bounds of squares and roots can clip at zero. Primary widths have a factor $2^{25}$ in grid units and the spatial splits are checked. The [replay](replay.txt), identical with `-fsanitize=undefined -fno-sanitize-recover=undefined`, gives zero open terminals, proving all six exclusions.

## 5. Following a path and reading the surviving jump

Orient the deficient path of §1 from an outer face of type $F_1,C^+$ or $A_2$. Use these three types, and later $V$, as the incoming types. A singleton path is impossible:

* $F_1$ against $F_1$ uses mode 0; against $C$ or $A_2$ use mode 1.
* $C^+$ against $C$ uses mode 2; against $F_1$ mode 1; against $A_2$ use mode 4 with the $A_2$ on the right.
* $A_2$ against any remaining possibility uses mode 4 or 5.

Now follow the path forward. At an internal neutral vacancy:

* $F_0$ is impossible by modes 0, 3, 5 for incoming $F_1,C^+,V^*$ respectively.
* If an $A_1$ faces this block, use mode 1 for incoming $F_1$, mode 4 with the facing $A_1$ on the right for incoming $C^+$, and mode 4 again for incoming $V^*$. Thus it must face the **next** single edge. Advance there, with incoming type $V$.
* A $B_2$ gives the required jump and immediate predecessor.

Without a $B_2$ we would arrive after at least one step with $V$ against an outer face $F_1,A_2$ or $C$, impossible by modes 4–5. This proves the directional assertion without an assumption on the far end of the first $B_2$ reached.

### Actual sites and ranks at this $B_2$

Write the two consecutive single edges as $WR,NS$, with $W,N,R,S$ positively ordered. There are actual selections $X,Y$ with $WX=NX=RY=SY=1$, and $WN,RS,NR,WS$ are low. The incoming face supplies $Z,T$ with $RZ=WT=ZT=1$. For $C^+$ these are the last-last cut pair. For $V^*$ take the preceding active and selection as in §3; for $F_1$ take the endpoint of the actual selected side in the preceding block and that selection, using the crossed mark to this endpoint. All contacts among these eight except the listed diameters and units are low, by the selection, arm and nonadjacency rules in §3. Each further site is at distance at most one from **each** of $W,R,N,S$ and low to **both** $X,Y$; no restrictions on auxiliary contacts to $Z,T$ beyond the global assumptions are needed.

The passage from $WR$ to $NS$ deletes $N$ and inserts $R$ in the lower open arc list, and deletes $S$ and inserts $W$ in the upper open arc list. More explicitly the cyclic order on $\mathcal H$ is
$$
                  W,\ N,\ \mathcal P,\ R,\ S,\ \mathcal Q ,
$$
because the vacancy has consecutive actives with no cut endpoints on either side. The two lists for $WR$ are $N,\mathcal P$ and $\mathcal Q$ reversed followed by $S$. For $NS$ they are $\mathcal P,R$ and $W$ followed by $\mathcal Q$ reversed. Each has the same size as its predecessor. This uses the physical cyclic order, unaffected by the location of the wrap.

In the first $WR$ list $N$ is farthest from $R$ and $RN<1$; in the second $S$ is farthest from $W$ and $WS<1$. Thus
$$
        M_-\le\operatorname{rank}(RN)\le9,\qquad
        M_+\le\operatorname{rank}(WS)\le9 .                         \tag{9}
$$
Each maximum follows the other $M_\pm-1$ distinct contacts measured from that same endpoint in the increasing direction. This proves the stated lower ranks by (3). For $x=WN,y=RS,z=WZ,t=RT$ we also have
$$
 \begin{aligned}
    \operatorname{rank}(x),\operatorname{rank}(y)&\le11-\max(M_-,M_+),\\
    \operatorname{rank}(t)&\le10-M_-,\qquad
    \operatorname{rank}(z)\le10-M_+ .
 \end{aligned}                                                       \tag{10}
$$
Indeed use $WR$ and then $NS$ for $x,y$ (nearest at opposite ends of each of the shifted lists). For $t,z$ use the all-low orders in (9). At $V^*$ the substituted length is smaller by (6); at $F_1$ it is smaller as well: the projection for a full pair gives actual opposite side $a=p/x$ while its corresponding selected displacement has length $|K|<a$ by the formula in §4 with $0<x,a<1$. Apply the reflected or row-exchanged formula as needed. This argument uses substitution only for these **bounds**; the predecessor's unlisted active in $F_1$ can still realize its own crossed mark.


## 6. No nine-site arc at this jump

First neither side $x=WN,y=RS$ is a shortest distance. To see this, in the positive $WN$ frame put
$$
 a=(D^2-NR^2)/x,\qquad b=(D^2-WS^2)/x,\qquad H_c=\sqrt{D^2-(x+c)^2/4}.
$$
By projection as in [2381 §2][m2381],
$$
   R=((x+a)/2,H_a),\qquad S=((x-b)/2,H_b),\qquad X=(x/2,L(x)).
$$
Indeed both heights are positive by convex order, and the other sign for $X$ misses the unit disk at $R$ by the midpoint bound $D-x/2>x/2$. Then $c=\min(a,b)\le(a+b)/2\le y$, with $p<cx$ by the two missing marks. Take $G=R$ if $c=a$, $G=S$ otherwise. Thus
$$
 XG^2=c^2/4+\Delta^2,\qquad
 \Delta=L(x)-H_c=\frac{c(2x+c)/4-p}{L(x)+H_c}.
$$
The numerator lies strictly between $c(c-2x)/4$ and $c(c+2x)/4$. Hence
$$
       |\Delta|/c < (2x+c)/(4(L(x)+H_c))<\sqrt3/2,
$$
using $c,x<1$ and $L(x)>\sqrt3/2$. So $XG<y$. Exchanging $W,R$ and $N,S$ simultaneously, and using $Y$, gives a smaller length than $x$ as well.

If either arc has nine vertices, (10) and this observation give $x=y=\lambda_2$. In the **same** convex polygon $\mathcal H$ the sides $WN$ and $RS$ are disjoint consecutive-vertex pairs, since their gaps are vacant. The other $M_-+M_+\ge9+6=15$ sides have lengths at least $m$. For a convex polygon the sum of absolute projections of its edges on any line equals twice its width in that direction, at most $2D$. Integrate over directions in $[0,\pi]$; each edge contributes twice its length. Therefore
$$
     (2+15/\sqrt{3.733})x\le 2x+15m\le\pi D,
       \qquad x<\frac{(22/7)1.034}{2+15/1.933}<.334 .
$$
Now $c\le x$, $L(x)>.985$, $H_c>\sqrt{1-.334^2}>.942$. For either sign,
$$
       |\Delta|/c<\frac{3(.334)}{4(.985+.942)}<.131,\qquad
       3.733(XG/x)^2<3.733(.25+.131^2)<1.
$$
This contradicts (2) since $XG\ge m$.

Both arcs thus have size at most eight, whence $2f+5\le16$ and $f\le5$. Now (1) forces $r=B=1$, $i=0$, with no star of order greater than three. In $|\mathcal H|\le18$ we already have $2f$ single-edge endpoints, at least five sites in the nonstar, and at least two cut endpoints. Thus for $f=5$ no other block fits; for $f=4$ at most one further block of order three fits. This proves the theorem. $\square$

[m1960]: https://github.com/blakestone-x/math/blob/2ed667ed22a9a42d60f99c38505b6357e6d71233/Erdos-132-convex-lattice/unit-cut-diameter-component-ledger-1960/theorem.md
[m2334]: https://github.com/blakestone-x/math/blob/2ed667ed22a9a42d60f99c38505b6357e6d71233/Erdos-132-convex-lattice/n19-weak-cut-arm-obstruction-and-multiedge-count-2334/theorem.md
[m2371]: https://github.com/blakestone-x/math/blob/2ed667ed22a9a42d60f99c38505b6357e6d71233/Erdos-132-convex-lattice/ten-label-weak-cuts-single-edge-runs-and-unmarked-jumps-2371/theorem.md
[m2381]: https://github.com/blakestone-x/math/blob/2ed667ed22a9a42d60f99c38505b6357e6d71233/Erdos-132-convex-lattice/ten-label-weak-cuts-three-or-more-diameter-components-2381/theorem.md
[m2389]: https://github.com/blakestone-x/math/blob/2ed667ed22a9a42d60f99c38505b6357e6d71233/Erdos-132-convex-lattice/eleven-label-weak-cuts-single-edge-deficit-2389/theorem.md
[m2400]: https://github.com/blakestone-x/math/blob/2ed667ed22a9a42d60f99c38505b6357e6d71233/Erdos-132-convex-lattice/eleven-label-weak-cuts-two-terminal-defects-2400/theorem.md
[m2411]: https://github.com/blakestone-x/math/blob/2ed667ed22a9a42d60f99c38505b6357e6d71233/Erdos-132-convex-lattice/eleven-label-weak-cuts-two-zero-faces-2411/theorem.md
