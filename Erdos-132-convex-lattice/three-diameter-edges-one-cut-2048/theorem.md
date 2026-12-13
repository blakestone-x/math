# Three disjoint diameters: one occupied pair of gaps

Let a finite set of $n$ distinct planar sites have exactly three diameter pairs, with all six endpoints distinct. Write $A$ for these **active** sites, $F$ for the other sites, and $\mu$ for unordered multiplicity. Normalize the second largest distinct distance to $1$; the diameter is $D>1$. A **cut** is a unit pair in $F$. A site is **unsupported** if it meets neither a unit pair nor a diameter.

**Theorem.** Suppose there is at least one cut, all cuts use the same pair of opposite gaps of $A$, and at least one site is unsupported. If $\mu(1)>n$, the third largest distinct distance $d$ occurs at most $n$ times.

In particular two distinct distances, including the diameter, each occur at most $n$ times. For this last assertion the unsupported-site assumption can be removed by the [three supported diameters theorem](../three-supported-diameter-edges-1922/theorem.md), which may instead furnish a short rare length. No size threshold or restriction on component count, marks or population sizes is imposed. The case without cuts is not addressed here.

## 1. Geometry and the unit budget

Assume the theorem's hypotheses, including $\mu(1)>n$. We use [the cut ledger](../unit-cut-diameter-component-ledger-1960/theorem.md) and the row geometry of [the two-strip proof](../three-edge-matching-two-cut-pairs-2031/theorem.md), called TS below. Pair names also denote lengths. By the ledger the cut endpoints $C$ together with $A$ form a strictly convex polygon $H$ in cyclic order
$$
           P,\ X_1,\ldots,X_s,\ S,Q,U,\ Y_1,\ldots,Y_t,\ T,R,
     \qquad PU=ST=QR=D,\quad s,t\ge1.
$$
The cut cells $(r,l)$ with $X_rY_l=1$ form a staircase from $(1,1)$ to $(s,t)$, increasing one or both indices by one at each step. Put $c=s+t$ and $g$ equal to one plus the number of simultaneous steps. There are $c-g$ cuts. The only other possible unit pairs of $H$ are
$$
  \underbrace{PY_1,UX_1,SY_t,TX_s}_{\text{arms}},\qquad
  \underbrace{PQ,UR}_{\text{first vacant jump}},\qquad
  \underbrace{SR,QT}_{\text{second vacant jump}}.                  \tag{1}
$$
The four latter pairs are called legs. Let $k$ count the missing entries of (1), i.e. those shorter than one. All sides of $H$ are subunit so $d$ exists. The four sides of $PSUT$ are at most $d$ while its diagonals are $D$, giving
$$
 D^2\le 2d^2<1+d^2.
$$
Also $D\le2/\sqrt3$: the vectors along the three unoriented diameters have some pair at projective angle $\le\pi/3$; choose signs to realize this angle, and regroup their sum as two cross vectors of lengths at most one.

For $M\in A$ use the closed feasible arc $C_M$ of the unit circle at $M$ in the intersection of the six closed unit disks about $A$. By TS §2 these are positive connected arcs in active order, with the radial step toward the mate strictly inside the arc. Only consecutive supports can meet and at most two are tight. Write
$$
 J=J(P,R),\quad V=J(Q,U),\quad L=J(S,Q),\quad K=J(T,R)
$$
for geometric junctions, named by their supports. Outside $H$, the sites with unit support, denoted collectively by $E$, are either singles (one active support) or junctions with two active supports. Only these four junctions can occur: both supports must be on the same side of a cut, since each incident unit edge crosses the cut. None of the four is a cut endpoint by (1). Call one **selected** if it is a site.

Let $b_M$ count singles supported at $M$, $b=\sum b_M$, $j$ count selected junctions and $i$ count the unsupported sites $I$. Thus
$$
 n=6+c+b+j+i,\quad \mu(1)=c-g+8-k+b+2j,\qquad
      1\le i,\quad g+i+k\le 1+j,\quad 1\le j\le4.                \tag{2}
$$
In particular $i+k\le j$.

We call a pair at $d$ a tie. We count strip ties first, then four peripheral rows at $P,U,S,T$ and two central rows at $Q,R$, then contacts with $I$. The only symmetry conventions needed are swapping mates and reversing the strip (interchanging $P,S$ and $U,T$ while exchanging $Q,R$ and reversing the lists).

## 2. Local tools and inventory

Here is the row table. $N,N'$ are the two polygon neighbors of $M$. Read either way, $N,B_0,B_1,N'$ occur in this angular order about $M$, and $NB_1=N'B_0=1$.
$$
\begin{array}{c|cccc}
M&N&B_0&B_1&N'\\\hline
P&X_1&J&Y_1&R\\
U&Y_1&V&X_1&Q\\
S&X_s&L&Y_t&Q\\
T&Y_t&K&X_s&R\\
Q&S&V&L&U\\
R&T&J&K&P
\end{array}                                                      \tag{3}
$$
We specify the local transfers from TS §§2–3. They use only the displayed neighbor order and $D^2<1+d^2$, not the second strip.

* The active arcs lie strictly between the rays to the mate's active neighbors, in the open semicircle about the mate ray. This gives (3), with $J$ between $Q,U$ at $P$ and between $U,Q$ at $R$, and similarly for the other junctions. Singles lie strictly between the row endpoints even at a shortened arm: for $MB_1=e<1$, $MN=z$, an $M$-single $B$ has $\cos\angle NMB>z/2>(z^2+e^2-1)/(2ze)$. Distance along the list to $N$ increases strictly and to $N'$ decreases strictly, including actual unit endpoints. On a unit arc at $M$ the distance from a fixed site other than $M$ is strictly smaller at an intermediate angle than the larger endpoint distance (all rays lie in the mate semicircle).
* If at least one of $PQ,UR$ is unit, then for every $B$ in the disk intersection,
$$
                BJ<\max(BQ,BU),\qquad BV<\max(BP,BR).              \tag{4}
$$
For $PQ=1$ compare at $P,Q$ between the unit leg and the radial unit steps; extending each step to the mate increases distance from $B$. For $UR=1$ use $R,U$. Reverse for $L,K$.
* On $C_P\times C_Q$ pair distance decreases strictly in each angular deviation from the leg $PQ$, minimized deviations occurring at $J,V$ respectively. This holds even for a missing leg: both angles are on the same side and in $(0,\arccos(PQ/2))$, exactly the product test of TS §2. Similarly $C_R\times C_U$ uses $J,V$; $C_S\times C_R$ and $C_T\times C_Q$ use $L,K$. A tie between two lists of actual positions whose mutual distances are all $\le d$ must use the unique nearest positions to the leg.
* Within $H$, ties must immediately flank the longer block at **both** ends. For a single or selected junction, ties into $H$ must immediately flank its support block. In fact the [acute scan](../exposed-targets-pinned-distance-degree-1899/theorem.md) uses a cut partner or the radial unit step as enclosing witness for each $H$ vertex. For an exterior pin the side comparison (1) of [1963](../matching-junction-locality-1963/theorem.md) works as in TS: on every active side of $H$ use its mates; on consecutive cut vertices use their cut partners, and on $PX_1$ use $U,Y_1$, with the analogous choices at all ends. Cross lengths and witness distance are $\le1$, and the current pin lies in both disks. A coincident witness is a common cut partner, the equal-radius case of TS. Thus near and tangent edges lose both vertices and the relevant far-chain order is valid. At an $E$ pin a $d$-ray is acute to either unit ray by the displayed bound on $D^2$.

We also need to locate ties within $E$. Two singles can tie only at opposite or next-to-opposite supports in active order. A single tying $J$ must be at $Q$ or $U$, and similarly elsewhere. To verify the transfer of the locality argument in 1963, let $Z$ be a single and $J$ a geometric junction, with the support of $Z$ neither $U$ nor $Q$. If $J$ is outside the active polygon it inserts between $Q,U$ by its two unit crossings with the opposite diameters. The two new sides are shorter than $QU$ by the exterior comparison. For $JQ$ use $P,R$ as witnesses, and for $JU$ interchange them. The same exterior test and acute scan now give $ZJ<d$: either $Q$ or $U$ must intervene and is visible even after adding $J$ by the radial witness. If $J$ is inside or on the polygon it remains in the convex hull after deleting the single's support. For support $P$ or $R$ the removed triangle lies in the support's $d$-disk, since its two active neighbors are within $d$; $J$ is at one. For any other allowable support, delete its entire diameter: being outside the smaller polygon would place $J$ strictly across the unchanged side $QU$ by the same two crossings. Strict convexity of the $d$-disk at $Z$ proves the assertion. Both endpoints of any arc not incident to one of the two junctions facing the support of $Z$ are therefore strictly within $d$ of $Z$, hence so is its whole arc. This argument for one support requires no two-step chord bound.

Finally any tie in $E$ crosses each cut: these endpoints are strictly exposed among $F$ by their unit partners; a noncrossing would give diagonals of sum $>1+d$, impossible since both are $\le d$. Each site of $E$ is opposite its support across that cut. Thus a tie joins the support classes $\{P,T,R\}$ and $\{S,Q,U\}$. Together with the preceding restrictions the single–single possibilities are exactly the following candidate types:
$$
             P:U,\ S:T,\ Q:R;\qquad P:Q,\ R:U,\ S:R,\ T:Q.       \tag{5}
$$
Junction pairs must join $\{J,K\}$ to $\{V,L\}$.

### Strip and other polygon positions

Let $\sigma=1$ for a single cell $s=t=1$ with $PT=SU=d$, otherwise zero. Let $\eta=1$ if $g\ge2$ or both arms at one end are missing, zero otherwise. Write $h$ for the number of arms strictly below $d$. Count the missing entries of (1) and the within-strip ties together by
$$
                          c-1+\sigma-\eta+k-h.                    \tag{6}
$$
Indeed a vacancy must immediately adjoin both the row and column intervals of cuts: one per turn and two per simultaneous step. At either outer end allow one additional active-to-cut position according to the coordinate advanced there by a nonsimultaneous step; e.g. $PY_2$ or $UX_2$ at the start. In one component with $l\ge2$ cells this gives $l-2$ possible turns plus two ends, hence $c-1$. With several components each supplies at most its number of cells minus one in turns and outer ends together, including singleton components, so with the simultaneous steps the sum is at most $c-2$. On a single cell allow $PT,SU$ instead of the end positions. Each needs the two corresponding arms; loss of both arms at an end suppresses both and in general costs the end position. Both cross ties require all four arms.

The remaining polygon positions, with necessary unit marks, are
$$
\begin{array}{c|cccccc}
&PS&TU&RY_1&QX_1&RX_s&QY_t\\\hline
& PQ,SR&UR,QT&UR,PY_1&PQ,UX_1&SR,TX_s&QT,SY_t .
\end{array}                                                     \tag{7}
$$
This follows directly by extending each mate block by its unit marks and each cut block by its unit arms, then testing the flanks in both directions as in TS §3. A missing mark replaces the corresponding flank by itself. For $V$ selected, $RY_1$ is suppressed: with the required marks use the unit circle at $U$ to obtain $RY_1<VY_1\le d$. Likewise $J,L,K$ suppress $QX_1,QY_t,RX_s$ respectively. The junction contacts into $H$ can only be
$$
           JX_1,JT;\quad VY_1,VS;\quad LX_s,LU;\quad KY_t,KP.       \tag{8}
$$

We will use the following local saturation consequence. Put $p=D^2-1$ and $\delta=1-d^2$. If $\sigma=1$, the single-strip identity and estimate (6)–(7) of [2026 §4](../three-edge-matching-three-cut-pairs-2026/theorem.md) apply: all four arms are present, the active sides $PS,UT$ are at most $d$, both diagonals are $D$ and both cross lengths are $d$. Thus
$$
                        p/D<\delta<p .                           \tag{9}
$$
This precludes selecting both $J,V$, or both $L,K$. For instance at $P$ the radial step $B_*$ toward $U$ gives $VB_*^2=(1-1/D)VP^2+1/D-(D-1)\ge1-p/D>d^2$ since $UV=1$, and $VJ>VB_*$ by the opposite sides of $PU$. Thus $\sigma=1$ implies $j\le2$, $k\le1$.

## 3. Peripheral rows

A pin with three tied targets sees them in a sector of width at most $\pi/2$ by $D\le\sqrt2d$ (unwrap about one ray). For the middle target $B$ and extremes $A_0,A_1$ we use
$$
      W\ne \text{pin},\quad WB\ge\max(WA_0,WA_1)
                   \quad\Longrightarrow\quad WA_0,WA_1>d.         \tag{10}
$$
Translate the pin to zero. The two dot inequalities put $-W$ between the internal bisectors of the two subintervals, strictly inside the sector. Thus $W\cdot A_i<0$. In particular a unit witness for the middle target seeing the other two within one is impossible: all three would be common to two different circles. A diameter witness seeing even one other target within $d$ is also impossible.

The basic $P$ row counts $P$-singles to $R,X_1$, the positions $RY_1,VY_1$, and ties between $V$ and $P$-singles. Reflect this row at $U,S,T$, giving the other three cut-side columns in (7), their junction counterparts in (8), and their corresponding junction–single ties. Add all $P:U$ and $S:T$ ties. Let $w$ count peripheral centers with no unit neighbor in $F$. The bound for these entries is
$$
                4+b_P+b_U+b_S+b_T-w+\chi,                       \tag{11}
$$
where $\chi=1$ if both legs of one vacant jump and an arm incident to that jump are missing, otherwise zero. Here "incident" means the same peripheral mate pair: e.g. $PQ,UR$ and one of $PY_1,UX_1$. By (2), $\chi=1$ requires $j=4,k=3,i=g=1$.

First consider the basic row at $P$. If $V$ is absent the two single slots toward $R,X_1$ and $RY_1$ cost at most $1+b_P$: $RY_1$ uses the $R$ slot when available by angular monotonicity. If $V$ is selected it suppresses $RY_1$. A tie $VY_1$ requires $PY_1=1$ by (4) since $RY_1\le d$, except possibly when both legs are missing; in the latter case with the shortened arm reserve the extra $\chi$ for this pair. Otherwise $VY_1$ and the ties from $V$ to $P$-singles together cost at most one, by the product test at $PQ$. Also $VY_1$ cannot tie in the presence of a $P$-single, which is nearer the leg. The two slots and this group cost at most $1+b_P$ unless a sole single ties all of $R,X_1,V$. That triple is excluded by (10): for middle $R$ use its mate $Q$ with $QX_1\le d$; for $X_1,V$ use unit witnesses $Y_1,U$ respectively, each within one of both others. If $P$ lacks any unit neighbor in $F$, the arm, $J$ and the singles are absent, and the whole row is empty (the $\chi$ exception requires $J$). This saves its unit in $w$.

Now consider $P:U$ ties. When neither $J$ nor $V$ is selected, $k\le1$; at least one of the bounds $PQ=PY_1=1$ or $UR=UX_1=1$ holds. In the first case every $P$-single lies strictly inside the wider unit arc from $Q$ to $Y_1$, both endpoints within $d$ of any $U$-single, excluding the tie. The other case reverses. Otherwise take $J$ selected by symmetry. A tie requires $PY_1$ missing, since both $J,Y_1$ are within $d$ of any $U$-single. Only the last $P$-single from $J$ can participate by the same comparison, using $J$ and that last single. At $U$ there is at least one actual bound on the other list: use $V$ if selected, else $X_1$ if $UX_1=1$, else $R$ (the two missing arms with $V$ absent force $k=2$). Each is within $d$ of the tested $P$-single, so at most one $U$-single can participate by the same strict comparison. Charge the resulting at most one pair to $P$. The missing arm excludes $RY_1$, and $J$ excludes all $V$ to $P$-single ties by the product test, leaving just the two slots apart from the separately reserved $\chi$. If a sole $P$-single ties both $R,X_1$ and the opposing $U$-single, use witnesses $J,Y_1,U$ in (10). They each see both remaining targets within one. Thus the charge fits in $1+b_P$ even here. Reflecting completes (11).

The last four single–single types of (5) are not yet counted. Allow $\xi=1$ if a vacant jump lacks both its junctions and at least one of its legs, zero otherwise. Their total cost is at most $\xi$. Indeed either selected $J,V$ excludes $P:Q,R:U$ by the respective products (using the junction against one of the singles). For both legs present apply the [full-jump lemma](../separated-missing-cross-legs-1939/theorem.md) locally as in TS §4: equal diagonals $PU=RQ=D$, equal legs $PQ=RU=1$, sides $PR,QU\le d$, singles on the same side of the leg with distances $\le d$ to the other active sites. These are precisely the local hypotheses; no other diameter or unoccupied-gap assumption enters that comparison. Otherwise if neither junction is selected, (2) forces $j=2,k=1,i=g=1$ with $L,K$ selected. The products allow one each of $P:Q,R:U$, but these cannot coexist. The four singles are strictly exposed on the convex disk intersection in support order $P,Q,U,R$ and those two disjoint pairs would not cross, whereas every other pair among them is at most $d$. This proves the claim, also with the jumps exchanged.

## 4. Central rows

Consider the actual lists on $C_Q,C_R$, including their selected endpoints $V,L$ and $J,K$ respectively, and all their singles. They contain no cut sites. At least one list is populated by (2). The central charges are

* $PS,TU$;
* ties from $C_Q$ into $S,U$ and from $C_R$ into $P,T$, including the remaining four flank entries of (8);
* all ties between the two lists, say $r$ in number.

This is the rest of the inventory outside $I$, by (5), (7), (8) and the junction–single restriction. In particular opposite junctions are counted here just once. Let $\nu_0$ be the number of empty central lists, either zero or one. Let $\lambda=1$ if a vacant jump has both legs missing and exactly one junction selected, zero otherwise. We will show the central bound
$$
      3+b_Q+b_R-\sigma-\chi-\xi-\lambda
                      - (1-\sigma)\nu_0 .                       \tag{12}
$$
The cases $\chi,\xi,\lambda$ are mutually exclusive, and none has an empty list.

### Controls

At most one site per list can tie each active flank by monotonicity. A tie $PS$ leaves at most $L$ on $C_Q$ and $J$ on $C_R$: it needs $QP=RS=1$, and every position after the ray $QP$ on $C_Q$ is strictly farther than $d$ from $S$ and can only be the unit endpoint $L$; likewise compare from $RS$ at $R$. Reverse for $TU$. Thus a next chord $PS$ or $TU$ excludes its corresponding flank tie on either arc, and with both arcs populated it permits just one site on each. Both chords together are then impossible.

With both arcs populated, none of the four junction flank entries can tie. We use the mixed comparison of [1946](../two-adjacent-single-leg-gaps-1946/theorem.md), giving details to isolate its scope. Suppose $JT=d$. Put $w'=QJ\le d$, $q=QT$, $\gamma=\angle RQJ$, $\theta=\angle RQT$. The rays $QJ,QT$ lie on the same side of $QR$, opposite $QP$. We have $\gamma>\theta$. If $q=1$, putting $z=QP$ gives $\cos\angle PQJ=(z^2+(w')^2-1)/(2zw')<z/2\le\cos\angle PQT$ by $PT\le d$. If $q\le d$ and $\gamma\le\theta$, then $\theta-\gamma\ge\pi/3$ since $JT=d\ge\max(q,w')$. Consequently
$$
       RT^2-JT^2
       =D^2-(w')^2-2q[D\cos\theta-w'\cos(\theta-\gamma)]
       >(D-w')(D+w'-q)>0
$$
using $\gamma>0$ and $\cos(\theta-\gamma)\le1/2$, impossible. The whole $Q$-arc precedes $QT$ in tilt toward $T$. The unit step on $QT$ is at least $d$ from $J$ by convexity along the ray, so every list member would be farther than $d$ from $J$, impossible. The other orientations are identical.

Call $Q$ **good** if $RS=RU=1$, and $R$ good if $QP=QT=1$. A good single has no tie to the other list: that list lies strictly between the two unit rays to the single's active flanks and both flanks are within $d$ of the single. A bad single cannot tie both flanks when both lists are populated. To see this at $Q$ with $RU\le d$, the radial step toward $R$ is strictly within $d$ of $U$, so equality at $U$ requires tilt toward $S$. If $RS\le d$ the opposite tilt would be required at $S$. If $RS=1$ and $B$ is the single tying both, $v=RB\le d$ and $z=RU\le d$ give
$$
     \cos\angle BRU=(v^2+z^2-d^2)/(2vz)
        < (1+z^2-d^2)/(2z)\le\cos\angle SRU
$$
by $SU\le d$. The ray $RB$ lies beyond $RS$ toward $S$, so every $R$-arc position is farther than $BS=d$, impossible.

Each list contributes at most two active ties, and if bad at most one per single with both lists populated. If good, an excess of one over its number of singles requires one single tying both flanks. We need two restrictions on this event.

1. If $\sigma=1$, there is no good single. At its radial step, squared distance to either flank is at least $1-p/D>d^2$ as in the proof after (9); the two flank rays straddle the radial ray.
2. If $JV=d$ and $PQ=UR=1$ (or $LK=d$ and $SR=QT=1$), no good single can tie both flanks. In fact $\delta<p/\sqrt3$ by the local trapezoid formula of [1919](../ratio-free-full-cross-structure-1919/theorem.md): writing $x=PR,\ y=QU$, the isosceles trapezoid gives $xy=p$ and
$$
     JV=\sqrt{1-x^2/4}+\sqrt{1-y^2/4}-\sqrt{1-(x-y)^2/4}.
$$
For $f(z)=1-\sqrt{1-z^2/4}$ on $[0,1]$, $f'(z)\le z/(2\sqrt3)$; for $x\ge y$ integrate on $[x-y,x]$ and $[0,y]$ to obtain $1-JV\le xy/(2\sqrt3)$, and reverse otherwise. On the other hand a double tie to good flanks bisects their angle at the mate internally (the two flanks are on the mate's unit circle, at separation $\le d$, and all relevant rays lie in the same open semicircle). For distance $v$ from that mate this forces
$$
                \delta\ge v(\sqrt3-v)>p/\sqrt3 .
$$
Indeed $D-1\le v\le1$ and both endpoint values exceed $p/\sqrt3$ for $1<D\le2/\sqrt3$.

### The central count

For each cross-list tie both positions are list extrema by strict angular comparison; there are at most two participants per list. Four ties would include two disjoint noncrossing pairs of the strictly convex boundary, impossible by strict diagonal sums since all these distances are at most $d$. Thus $r\le3$. Each junction can tie only one site of the opposite list by the relevant product test: e.g. $J\in C_P$ versus $C_Q$, and $V\in C_U$ versus $C_R$. In particular $r\le2$ when a list contains both endpoints or when either center is good (all its participating sites are junctions).

If one list is empty, the two active slots of the other list and the corresponding chord exclusions give at most two charges, as required. For two populated lists with a next chord present there is at most that chord and one cross tie. Here $\chi,\lambda$ require at least three selected endpoints and $\xi$ requires both endpoints of the other jump, incompatible with the two exceptions left by a next chord. This gives (12) in that case.

Suppose both lists populated without such a chord. If both centers are bad, $r\le3$ suffices, or $r\le2$ in the $\chi,\lambda$ cases since $j\ge3$; $\sigma,\xi$ require $k\le1$, hence at least one good center. With just one good center, the flank count is at most $1+b_Q+b_R$ and $r\le2$, saving one further unit in saturation. With both good, only junctions can participate. If $r\le1$ this suffices (in saturation there are no singles); if $r=2$ all endpoints are present and the disjoint pairs must cross, hence are $JV,LK$. This invokes restriction 2 above and excludes saturation. Finally for $\xi=1$ there is just one good center, and the only available junction on each list belongs to the intact jump. The product test restricts $r\le1$, and if a cross tie occurs it must join those two junctions: on the intact jump both are present and nearest the corresponding leg. This excludes saturation and invokes restriction 2; when $r=0$ use the one-good bound, with its extra saving in saturation. This proves (12).

## 5. Unsupported contacts

At each $B\in I$ mark the intermediate tied targets between the two extremes of all its tied rays, as in [the degree method of 2000, §3](../high-deficit-pure-matching-cuts-2000/theorem.md). Charge the ties to supported sites by at most $2i$ plus those marks that are on supported sites. Internal $I$ pairs will be counted separately. No target can be marked twice: a second unsupported pin at $d$ would see both extremes within $d$, contrary to (10). Nor can a target with a unit partner in $F$ be marked, since the partner sees both extremes within one. Thus no cut endpoint is marked, and peripheral active marks are paid by $w$ in (11).

### Central active marks

A central active mark requires an empty list and is paid by $(1-\sigma)\nu_0$ when $\sigma=0$. We prove it impossible for $\sigma=1$. Suppose $Q$ is marked at $B$. In particular $V,L$ are absent, so $j\le2$, $k\le1$. The extremes are both unit neighbors of $R$ by (10) and uniqueness of $RQ$ as its sole diameter. They must be $S,U$. Indeed $J,K$ even as geometric positions are strictly within $d$ of $B$ by (4) and its reflection, hence so is all of $C_R$ by the angular comparison. The only other unit neighbors of $R$ can be $S,U$.

Thus $S,Q,U$ are on the circle of radius $d$ enclosing all sites at $B$, with $Q$ intermediate on its short arc. The arc angle is at most $\pi/3$ since $SU\le d$. Set $z=SU$, arrange $S,U=(\mp z/2,0)$ with $Q$ above. By the local lens estimate of [1926](../diameter-matching-circumradius-barrier-1926/theorem.md),
$$
 D=QR\le\sqrt{1-z^2/4}+d-\sqrt{d^2-z^2/4}
       \le G(d)=\sqrt{1-d^2/4}+(1-\sqrt3/2)d .
$$
Indeed $R$ is in the unit lens of $S,U$; the projection of $Q$ is strictly between them so the farthest lens point is the lower corner, and on the upper short arc distance to that corner is maximized at the summit. The bound increases with $z$. But $G$ is concave with $G(1)=1$, $G'(1)>-1/5$, so $G(d)\le1+(1-d)/5<\sqrt{2-d^2}$. Here $\sqrt{2-d^2}-1=(1-d^2)/(1+\sqrt{2-d^2})>(1-d)/3$. This contradicts $\delta<p$ in (9).

### Junctions and singles

A mark on a junction such as $J$ requires both legs missing by (4). Moreover $V$ cannot be selected. Indeed $BJ=d$ places $J$ outside $\operatorname{conv} A$ by strict convexity of the $d$-disk about $B$. It is exterior across $QU$ as in §2 and projects strictly between $Q,U$ by the exterior test. The farthest point from $J$ in the $d$-lens at $Q,U$ is the inner corner (on the polygon side of $QU$): along a smooth arc an antipodal maximum would point away from the other center. This corner is strictly nearer $J$ than the corresponding unit corner $V$ on that same side. Thus $JV>BJ=d$, impossible for two selected junctions. It follows that at most one junction can be marked and it costs exactly the allowance $\lambda$, since $k\le3$.

Consider a marked single $Z$ at center $M$, with mate $M'$. On $C_M$ the radial step is strictly within $d$ of the marking pin $B$ by convexity on $MM'$. On each half from this step at most the farthest single of that half can be marked, independently of the choice of $B$: the $d$-disk cuts the unit circle in a short arc containing the step strictly. Also $Z$ is strictly exposed in the original set by the enclosing $d$-disk at $B$. The unit segment $MZ$ crosses every disjoint diameter and cut: for a diameter use strict diagonal sums (one diagonal meets $Z$ and the other is at most $D$); for a cut use the unit crossing rule. Thus $Z$ inserts on the indicated half next to $M'$ in active order. In detail, the two other diameters restrict $Z$ to the two gaps adjacent to $M'$; the side of line $MM'$ selects the gap.

For example at $M=P$ on the half toward $J$, the gap is $QU$. The geometric $J$ must lie strictly outside the $d$-disk by the short arc test just given. So $J$ is absent and both legs are missing by (4). Thus $j\ge3$ and $V$ is selected. But $Z$ is exterior across $QU$ and projects strictly inside it by the exterior comparison with witnesses $R,P$. The previous lens argument gives $ZV>BZ=d$, impossible since $Z$ is not a cut endpoint. This applies to either side of either vacant jump, also for a single on a central row.

It remains to deal with the occupied strip. For instance if $M=U$ and $Z$ lies on the side toward $X_1$, then $Z$ inserts between $P$ and $X_1$ by crossing the first cut. We claim $PY_1<d$. As in the positive-combination test of 2000 §4, put the origin at $Y_1$. The vertices $P,Z,X_1,Y_1$ in this order form a strictly convex quadrilateral, so $Z=aP+b'X_1$ with $a,b'>0$, $a+b'>1$ by diagonal crossing. If $PY_1\ge d$, then $2B\cdot P,2B\cdot X_1\ge|B|^2$ since $X_1Y_1=1$ and $BP,BX_1\le d$. Hence $2B\cdot Z>|B|^2$ since $B\ne Y_1$. This gives $BZ<Y_1Z\le d$, impossible. The four half-arcs at the occupied strip correspond to four distinct arms, and at most one mark uses each. So all single marks are paid by $h$ in (6).

### Ties inside $I$

For $g\ge2$ we have $i\le3$ by (2), and there is no triangle of ties in $I$. Otherwise all sites are in the intersection of three $d$-disks about the vertices of an equilateral triangle of side $d$. That intersection has diameter $d$ (the three $60^\circ$ normal cones at the vertices and their negatives cover all directions, each opposite width bounded by the disk there), impossible. So at most two pairs are required, covered by $\eta+g-1$.

Take $g=1,i\ge2$, hence $k\le2$. If both arms of an end are missing then $i=2$ by (2) and the possible pair costs $\eta$. Otherwise there is no tie inside $I$. Here are details of the TS §5 boundary argument in this setting. For $B\in I$, the entire boundary of the intersection of the unit disks at $H$ lies within $d$ of $B$.

* At a tight active center $M$, use the closed row bounds (3). For a vacant jump with at least one leg, its junctions are strictly within $d$ by (4). If both legs of a jump are missing we necessarily have $i=2,j=4$, so its junctions are actual and within $d$. For a missing arm, say $PY_1$, the other arm $UX_1$ is present. Take the intermediate point $\widehat Y$ on the short unit arc about $X_1$ from $U$ to $Y_1$ at unit distance from $P$. Existence and uniqueness follow from strict angular decrease in distance to $P$ along that arc, from $D$ to $PY_1<1$. Its ray at $P$ has cosine $PX_1/2$ with $PX_1$, so bounds that side of the feasible row by the neighbor disk at $X_1$. It is in the mate semicircle since $U\widehat Y<UY_1\le1$. Moreover $B\widehat Y<\max(BU,BY_1)\le d$. Here use angular comparison at $X_1$: all the rays concerned are acute to $X_1Y_1$ by the unit disk at $Y_1$. Apply the analogous replacements wherever needed. Thus all bounding points of the active rows are within $d$ and the intermediate comparison applies.
* At a tight cut center, bound the feasible arc using the first and last cut partners. With single-coordinate steps only, the preceding neighbor shares the first partner and the following neighbor the last, where an active neighbor shares it by the corresponding arm. If that arm is missing, use exactly the same virtual point instead: e.g. at $X_1$ use $\widehat Y$ instead of $Y_1$ toward the preceding neighbor $P$. In polygon order the ray to the following neighbor precedes the first contact and the ray to the preceding neighbor follows the last contact, allowing coincident first and last contacts. On the mate semicircle about a cut ray, extension before the first or after the last would exceed one to the corresponding neighbor, by angular comparison. Thus these actual or replacement bounds enclose the feasible directions. Every endpoint is within $d$ of $B$ as required.

Convexity gives containment of this entire intersection in the $d$-disk of $B$. Any other site of $I$ is interior to the intersection and is strictly within $d$.

## 6. Total

The accounts (6), (11), the $\xi$ allowance, and (12) count the pairs disjoint from $I$. Those meeting $I$ cost at most
$$
        2i+w+(1-\sigma)\nu_0+\lambda+h+\eta+g-1.
$$
All subtractions cancel against distinct charges. Adding gives
$$
               \mu(d)\le 6+c+b+k+2i+g-1\le n
$$
by (2), as asserted.

Run **python3 -IB verify.py** and compare stdout with **replay.txt** for finite diagnostics of the staircase inventory and the abstract ledger. These do not replace the geometric proof. No formal verification, external review or priority claim is asserted.
