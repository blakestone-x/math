# With unit cuts

Use [the theorem](theorem.md) and the [fan estimates](fan.md). Assume there is at least one cut.

## 1. The ordered polygon

By the [component ledger 1960, §§1–2](../unit-cut-diameter-component-ledger-1960/theorem.md), cuts cross every diameter and disjoint unit pair. The connected active tree has one pair of opposite gaps, $PR,VQ$. Suppress the inner leaves from the polygon (not from the multiplicities). The five core sites and the $c$ cut endpoints give the strict polygon
$$
 H=P,X_1,\ldots,X_s,R,Q,Y_1,\ldots,Y_t,V,T,\qquad c=s+t,\quad s,t\ge1 .
$$
Subscripts distinguish cut sites from the geometric junctions $X,Y$. Cells $X_aY_b=1$ run from $(1,1)$ to $(s,t)$ by steps $(1,0),(0,1),(1,1)$, the simultaneous steps separating the $g$ components. The only possible active units are $C_1,C_2$ of (1), since $h,y$ cannot cross a cut, and the only active-to-cut units are the four arms
$$
                   QX_1,\quad VX_s,\quad PY_1,\quad RY_t .
$$
Let $f$ count the vacancies among these six positions. All polygon sides are subunit. By (2) of the main proof $D^2<1+d^2$.

Outside the cut lists let $S_1$ count single-supported isolates (one active unit neighbor), $j$ the doubles and $i$ the unsupported isolates. The doubles are precisely the selected members of $J,L,W$: neither ordinary junction can be such a double since its supports are separated by the cut. Here and below the selected junctions under discussion in this cut branch are the pivot ones only: an ordinary junction could itself be on a cut list. A pivot junction cannot itself be a cut endpoint since its only unit partners are its two core supports, by the fan estimates. Thus
$$
 \begin{aligned}
 n&=5+k+c+S_1+j+i,\\
 1\le\mu(1)-n&=j+1-g-i-k-f,\qquad j\le3 .                  \tag{8}
 \end{aligned}
$$
This also follows by counting $c-g$ cuts, $6-f$ marks, and $S_1+2j$ other units. In particular $g+i+k+f\le j$. We have $k\in\{1,2\}$, $j\in\{2,3\}$, and at most one of $k-1,g-1,i,f$ is nonzero, then equal to one.

## 2. Polygon contacts and singles

Every vertex of $H$ is visible at scale one in the sense of [1899](../exposed-targets-pinned-distance-degree-1899/theorem.md): a unit disk enclosing the whole set touches it. Use a cut partner or a geometric pivot junction from the fan estimates. At a vertex of $H$ the entries longer than $d$ in its polygon list form one block. At the five core pins these blocks are
$$
\begin{array}{c|l}
 P&R,Q,Y_1\\
 R&Y_t,V,T,P\\
 Q&V,T,P,X_1\\
 V&X_s,R,Q\\
 T&R,Q
\end{array}
$$
omitting the end entries when the indicated arm or **old** corner is not unit. At a cut site take its opposite cut interval extended by any present arm(s). Thus a polygon $d$-pair must immediately flank both blocks at its two pins. Indeed scan from a diameter at a core pin, or a cut at a cut pin. The deviations to $d$-targets are acute, since $D^2<1+d^2$ suffices even from a unit ray. An intervening subunit vertex would be visible and at most $d$, excluding that target by the acute scan of 1899.

A single-supported isolate $B$ centered at a core site $A_0$ can meet $H$ at $d$ only at the two polygon neighbors of $A_0$. We justify the angular order, as in [1994 §4](../diameter-path-four-endpoints-1994/theorem.md). For a polygon side $M N$ with $B$ in its outer closed half-plane, both $BM,BN<MN$. If the two endpoints have a common witness at distance $r=1$ or $D$ to both, put them at $(\pm MN/2,0)$, witness above. Then $B$ is in the closed disk about the midpoint of radius $MN/2$ since it is within one of the witness. Equality of either distance to $MN$ would make $B$ an endpoint. This covers $PT,TV,QR$, and adjacent cut vertices sharing a partner. Otherwise use [1963, exterior comparison (1)](../matching-junction-locality-1963/theorem.md): two witnesses on the inner side at distance at least one from their respective endpoints, within one of each other and of the opposite endpoints, suffice since $B$ is within one of both. For adjacent cuts take their two opposite partners. For $PX_1$ take $Y_1$ as common witness when $PY_1=1$, otherwise $Q,Y_1$ (then $QX_1=1$). For $QY_1$ take $X_1$ when $QX_1=1$, otherwise $P,X_1$. Reversal gives $RX_s,VY_t$. Only this local comparison of 1963 is used.

Consequently from an exterior single all unit and $d$ targets are on the far chain in angular order; no endpoint of a tangent side is eligible. Indeed the rays hitting the polygon form a sector of width below $\pi$ and the far intersections traverse the inward-facing sides in order. From a pin on a side use the inward semicircle excluding the ends; from an interior pin use cyclic order. Starting at its only unit ray to $A_0$, the acute scan now excludes an intervening polygon vertex, proving the assertion.

### Flank inventory

The following exhausts polygon pairs at $d$:

1. **Staircase.** Missing cross cells must flank a nonempty interval in both their row and column. The two bordering cells then differ by $(1,1)$, so either they border a turn or they are consecutive across a component break. Allow one vacancy per turn and two per break. No same-list pair flanks an opposite interval with its possible extensions. Also allow the end steps $PY_2,QX_2$ at the start and $RY_{t-1},VX_{s-1}$ at the end when defined. Each end contributes at most one since the reverse flank requires respectively $X_1Y_2$ or $X_2Y_1$ at the start and the analogous alternative at the finish. A component with $l$ occupied cells has at most $\max(0,l-2)$ turns. For $g=1$ the total is at most $c-1$ if $s,t\ge2$ since $l=c-1$. For $g=2$ each component can use its outer end only if $l\ge2$, so costs at most $l-1$ besides the break; including both break cells gives $c-2$. If exactly one list is a singleton all cross pairs are unit, and the two end steps cost at most two, still at most $c-1$. If **both** are singletons this item costs zero; allow instead $PV,QR$ (at most two), possible by the blocks only in this last case.
2. **Arms and corners.** Allow each missing arm and the old corners $PR,VQ$ if eligible. We account for the corners with the actual inner lists in §4.
3. **Boundary slots.** The other positions are
$$
                         TY_1,\ TX_s,\ QY_t,\ RX_1 .
$$
For example the other flank of $P$ past an intact $PR$ is $X_s$, but $P$ is not a flank at $X_s$; similarly for $VY_1$. The four displayed positions require respectively $PY_1,VX_s,RY_t,QX_1$ unit by the test at the cut vertex. Missing end entries of blocks replace a flank by that missing pair, not by a more distant one.

### The five single rows

Here are the two neighbors $N,N'$ of a pin $A_0$ and two bounds $U,B'$ for its unit singles:
$$
\begin{array}{c|cccc}
 A_0 &N &U &B' &N'\\ \hline
 P&X_1&J&Y_1&T\\
 V&Y_t&L&X_s&T\\
 R&X_s&W&Y_t&Q\\
 Q&Y_1&W&X_1&R\\
 T&V&J&L&P
\end{array}                                                    \tag{9}
$$
We have $A_0U=N'U=NB'=1$ and $A_0B'=1$ unless one arm is missing. All geometric pivot junction rays too are in the active open semicircle because these junctions are within one of every site. In an intact row the rays occur as $N,U,B',N'$ or in reverse: $U,B'$ lie in the polygon-neighbor wedge, and $N'B'<N'U=1$ gives the order. For the geometric rays, $PJ$ is internal to triangle $PQT$ and $QW$ strictly between $QT,QP$ by [1994 §2](../diameter-path-four-endpoints-1994/theorem.md) applied to the subpath $P,Q,T,R$; reflect at the other end. At $T$ both junctions are inside the wedge by their respective triangles, and $PL<1=PJ$ gives the displayed order from $V$.

Every single ray is strictly between $U,B'$: distances to $N'$ and $N$ rule out the two extensions. Even in a row with $e=A_0B'<1$, the ray must be on the $N'$ side of $U$, and closer to $N$ in angle than $B'$ is, since for $q=A_0N<1$
$$
 \cos\angle NA_0B>q/2,\qquad
 \cos\angle NA_0B'=(q^2+e^2-1)/(2qe)<q/2 .
$$
Here $B$ is the single. In particular the first comparison puts it within an acute angle of $N$, and $N'B<1$ puts it between $U$ and $N'$ or beyond $N'$. The second comparison and polygon order exclude the latter. For an intact row the analogous two angle comparisons give the same conclusion. Distances to $N$ increase strictly and those to $N'$ decrease strictly along the ordered single list.

For each row charge the singles to $N$ in one slot, and those to $N'$ together with the boundary pair $N'B'$ (only in an intact arm row) in another. Each costs at most one by monotonicity, including the endpoint $B'$ when intact. Hence the five rows cost at most
$$
                         \min(10,5+S_1),                    \tag{10}
$$
because a row without singles costs at most one. The last row has no boundary charge.

## 3. Contacts to isolates

First suppose some loaded pivot is selected. By [fan §3](fan.md) all geometric pivot junctions are strictly within $d$ of every isolate, and have no $d$-contacts with the core. Thus singles in any intact row cannot have a $d$-pair with a single in another row: distances from that other single to both geometric ends are at most $d$ (an actual cut endpoint cannot form a cut with a single), so strict intermediate comparison applies. The same reasoning works with an unsupported pin. The comparison uses the open semicircle at the pin $A_0$, including the geometric rays. There is at most one row with a missing arm, and none if $i=1$. Two singles of the same row are closer than $d$ even there: their separation is strictly smaller than that from the farther single to $U$. If $i=1$, all three pivot junctions are selected and all arms present by (8), so every vertex of $H$ has an actual isolate unit witness. Since $d^2>.845$ and $D^2<2$ by [fan §3](fan.md), the two numeric hypotheses of fan §4 hold and the unsupported pin costs at most **four** contacts to $H$. It has none to inner leaves.

Otherwise $k=1,j=2,g=1,i=f=0$ and exactly the junction at the unique loaded pivot is absent. All arms are intact. Here are the extra costs beyond (10).

* Each pivot junction has offset below $d$ ($w\le p/\sqrt3<d$), is strictly nearer than $d$ to the neighboring pivots not its supports by (4) and the strict $ZJ_1<v$ comparison of fan §1 (here $x,y,z\le d$), and $WP<x,WV<z$. For $JV$ or $LP$ use $JV<QV$, $LP<RP$ by (3): if $J$ is present, either $T$ or $R$ is loaded so $QV<1$, and similarly for $L$. By (3) the only junction-to-cut candidates are $JX_1,LY_t$ when the junction is present.
* For selected junctions, $JL<QL<y\le d$. If $J$ is present then $JW<JX_1\le d$: the ray $QW$ is strictly between $QT,QP$, $QJ$ bisects that wedge, $QX_1$ is outside it and $QW=QX_1=1$. This uses no selection of $W$. Likewise $LW<LY_t\le d$ if $L$ is present.
* A single supported at $A_0$ is strictly within $d$ of the geometric pivot bound $U$ in (9), because the pivot defining $U$ is different from $A_0$ and (3) applies. Thus a same-row pair is strictly shorter than $d$. Two singles from different rows cannot give a $d$-pair either. Use the row with both ends actual, if available. Otherwise their two rows use the same missing geometric junction. Neither single is supported at the pivot of that junction, so (3) bounds its distance to both; the other endpoints are actual. Strict intermediate comparison again applies.
* A selected junction may meet a single at $d$ only when that single is supported by its defining pivot, by (3). For $J$ the row at $Q$ has bounds $W,X_1$ and $JW<JX_1\le d$, excluding every intermediate single. Reflect for $L$. For $W$ present, one of $J,L$ is missing and the other is strictly within $d$ of $W$. At most one single at $T$ can meet $W$ at $d$: the closed $d$-disk about $W$ cuts the unit circle at $T$ in a short arc containing the actual end strictly, and the singles lie to one side in less than a half-turn.

Thus when $W$ is absent there are at most two extra charges $JX_1,LY_t$, and when $W$ is present at most one of them plus a possible $W$-single charge. In either case the extra cost is at most two.

## 4. Restoring the inner lists and adding the counts

Inner leaves have no $d$-contacts in their own fan or between terminal fans because $x,y,z,h\le d$ and distances decrease strictly on shortening. Each selected load costs at most one isolate contact per inner leaf; a single unselected load costs at most two in total, by fan §1.

In each corner matrix a missing unit costs at most one $d$ at $(1,1)$ and is charged in $f$. When $(1,1)$ is unit, only $(2,1),(1,2)$ can be at $d$. If the corresponding pivot has exactly one inner leaf and is selected, the old extreme entry in that direction is strictly below $d$ by [fan §2](fan.md), holding the other index fixed at one. Both coordinates in that lemma satisfy the angular bounds by the fan geometry, and the base edge at the other index crosses the far diameter. With two inner leaves at one pivot this permits at most one charge per incident matrix, hence at most two total. By (8) this last case has all pivots selected.

If the unique load is unselected, the old corner charge **replaces** a slot in (10). Here is the complete table, with local letters as in fan §2; $B$ is the inner leaf.
$$
\begin{array}{c|c|cccc|c|c}
 \text{load}&\text{old corner}&U&M&N&P_{\rm local}&\text{row slot removed} &\text{boundary target}\\ \hline
 Q&PR&Q&T&P&R&P\text{ to }T&Y_1\\
 R&VQ&R&T&V&Q&V\text{ to }T&X_s\\
 T&PR&T&Q&R&P&R\text{ to }Q&Y_t\\
 T&VQ&T&R&Q&V&Q\text{ to }R&X_1
\end{array}
$$
In every row $P_{\rm local}B=1$ because $f=0$. With $M,N$ as in this last table, each named slot consists of $N$-supported singles meeting $M$ at $d$ and the last-column boundary target if it meets $M$ at $d$. In that column the arm to $N$ is present since $f=0$. All these isolate targets $Z$ satisfy $BZ\le d$. Thus the missing-junction debit applies to the entire slot. If an old corner is at $d$, use that same slot for the corner instead. In particular the two possible replacements for load $T$ use different rows. The bound of one per empty-single row is preserved since each such replacement uses only the second slot.

When not both lists are singletons take $c-1$ for the staircase. Add (10). With all loads selected the further costs are at most $f+k+2\mathbf1_{\{k=2\}}+4i$. With the unique load unselected they are at most four (two extra charges in §3 and two leaf-to-isolate pairs). In the first case subtraction from $n$ using (8) gives a margin at least $1+j-f-2\mathbf1_{\{k=2\}}-3i\ge0$; in the second the total is at most $c+8+S_1=n$. If both lists are singletons use two for $PV,QR$ and ten for (10); the same further costs give at most $18\le n$ (for $i=1$, $k=1,f=0$). This proves the cut branch.
