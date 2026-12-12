# Audit of the all-rank line-graph signature argument

**Finding.** I found no gap in the deductions on pages 2–8 of [the proposed proof](https://github.com/blakestone-x/math/blob/main/Line-graph-signature/all-ranks/proof.tex). Two quantifiers matter. The cut shore must minimize cardinality among *all* shores of two-edge cuts. The vertex omitted next to the retained port may depend on the matching lifted from the child. The proof meets both requirements.

This is a second AI-assisted mathematical review of the same project. It provides no external referee report, machine-checked proof or priority determination. The text reviewed has SHA-256 `90dc1d985f96272147f5cabdbc4f25395cd80cb3c2e26083f3a1ac369bb0fb61`.

[The companion note](PHASES.md) proves a stronger spectral implication of Theorem A for complex incidence phases, including a construction with nonsingular equality examples at **every** rank. It gives the details of the spectral audit in a form that specializes to the original argument. [An exact edge-space test](phase_check.py) checks the new statement independently of the reductions.

## 1. Matching induction

Write $O,R$ for the numbers of vertices of degree three and two in a simple connected bridgeless graph of these degrees. Set $q=O/2+R$ and $h(q)=\lfloor(q-1)/2\rfloor$. A feasible matching must induce a forest on **all** its endpoints. In particular, paths appended to selected vertices must be checked against every induced edge.

**Base and path reductions.** For a cycle, pair consecutive vertices on a proper subpath. In the cubic case [Fürst and Rautenbach, Theorem 2](https://arxiv.org/pdf/1710.10076#page=2) gives the required bound. In the exceptional cubic graph $K_{3,3}$ the target is one. Suppression of the degree-two paths otherwise gives a loopless bridgeless cubic multigraph. A returning path would leave its branch vertex with a bridge.

Shortening $a,u,v,b$ to $ab$ removes two degree-two vertices. If $ab$ was matched, use $au,vb$. Otherwise add $uv$. With both ends selected the induced forest has one edge subdivided. With fewer ends selected the pair has at most one attachment. For a link with at least three interior vertices, using the first two makes the third one an endpoint of the shortcut. It cannot already be adjacent to the initial branch vertex. Thus a surviving link has at most two interior vertices, and two require a parallel unsubdivided link.

**Parallel links.** Three links fill the entire cubic multigraph. The only possible sorted label triples are $(0,1,1),(0,1,2),(0,2,2),(1,1,1)$. Their targets are $1,1,2,1$ respectively. In the third case match each consecutive pair of interior vertices.

For a double link between $x,y$, write $a,b$ for the next vertices outside. Equality $a=b$ gives a third link or a bridge. The exterior is connected because a component with only one attachment is impossible. Each replacement below loses exactly two units of $q$. To see bridgelessness, any exterior edge on a cycle entering the old piece still lies on the cycle with the through-path replaced. The new through-path lies on a cycle via the connected exterior.

| Old piece and replacement | Child uses the replacement at the left end | Child uses neither end locally |
| --- | --- | --- |
| $xy$ and $xuvy$ to $azb$ | $az\mapsto ax,uv$, omitting $y$ | Add $uv$, omit $x,y$ |
| $xuy$ and $xvy$ to $azb$ | $az\mapsto ax,yu$, omit $v$ | Add $xu$, omit $y,v$ |
| Triangle $xwyx$ with $ab$ absent to $ab$ | $ab\mapsto ax,yb$, omit $w$ | Add $xw$, omit $y$ |
| Same triangle with $ab$ present, remaining neighbors $d,e$ distinct, to $dze$ | $dz\mapsto da,xw$, omit $b,y$ | Add $xw$, omit $a,b,y$ |

Reflect the left rule for a match at the right. In row two with $b$ selected, the selected path $azb$ becomes $axuyb$. In row three a matched $ab$ becomes $axyb$. All other new selected pieces have at most one exterior attachment, possibly losing an old connection. These observations include the case where a retained exterior edge already connects the two ports.

In the last row, exactly one of $a,b$ having degree three would give a bridge. If both have degree two the graph is exhausted and $q=4$. If $d=e$, it must have degree two, again $q=4$. Each needs a single pair.

**Marks and triangles.** Deleting the interior vertex of a once-subdivided edge outside all two-edge cuts gives an induced child with $(O-2,R+1)$, so $q$ stays fixed. A cut of size two in a bridgeless cubic graph is a matching. Otherwise deleting the common vertex would disconnect the graph, though each remaining component needs at least two incidences at that vertex. Consequently a triangle is internally unmarked once all deletable marks are gone.

For a triangle with exterior neighbors $d,e,f$, choose $e\ne f$. If all coincide the graph is $K_4$. Replace the triangle by a center $r$ joined directly to $e,f$ and through a new vertex $z$ to $d$. Contracting and subdividing preserve bridgelessness, including when $d=e$ or $d=f$. A selected $z$ maps to the corner at $d$. A selected $r$ maps to the corner at its matched exterior neighbor, or the corner at $e$ if matched to $z$. The map is injective, preserves the matching and creates no adjacency absent from the selected child. This last fact deals with coincident neighbors. Again $q$ is unchanged and $O$ drops by two.

## 2. The two cuts

Now the cubic graph $K$ is simple and triangle-free. Each remaining mark lies in a cut of size two. Choose a smallest shore $B$ of any such cut. Every nonempty proper subset of $B$ has boundary at least three. Both shores are connected. An internal bridge of $K[B]$ would leave one side having at most one exterior edge, impossible. If two internal edges disconnect $K$, some component away from the connected exterior is a proper subset of $B$ with boundary at most two. If only one deleted edge is internal, its endpoints remain connected inside $B$, so disconnection would make the other edge a bridge of $K$. Thus **no internal edge lies in any two-edge cut**.

### A marked crossing

Use the notation of page 4. The paths $auxb,cyd$ are joined by $xy$. Triangle-freeness excludes coincidence of ordinary boundary vertices or a pre-existing shortcut. A boundary vertex of degree two on a different marked edge has only its two prescribed neighbors. In particular a shortcut $cd$ to such a vertex would require the corresponding ordinary link to duplicate $yc$ or $yd$. Deleting $xy$ keeps the graph bridgeless by the preceding paragraph. Suppression to $ab,cd$ then lowers $q$ by two.

Restore $auxb$ first with $cd$ still present. The path rule gains one pair and selects $x$. For unmatched $cd$, omit $y$. For matched $cd$, deleting that edge from the current **induced forest** separates $c,d$. At least one lies outside the component of $x$. Keep such an end, discard the other and match the kept end to $y$. Discarding a vertex cannot connect two components. The selected neighbors of $y$ therefore lie in different components. This works even when both shortcuts were matched and exterior paths join some of their endpoints. Choosing the retained end before restoring $auxb$ would require a separate justification.

### Two unmarked crossings

Here $N=|B|$ is even and at least six. Replacing the entire shore by a path through a new vertex $z$ reduces $q$ by $N/2-1$. Hence at most $\lfloor N/4\rfloor$ extra pairs are needed. Let $p$ be the port used to replace the possible match to $z$ and $p'$ the other port. Omit $p'$ and an internal neighbor $s\ne p'$ of $p$. Omit $p$ too if $z$ was unused. In $H=K[B\setminus\{p,p',s\}]$, it suffices to find the extra pairs. The possible selected $p$ has at most one remaining neighbor in $H$ and only one edge to the exterior.

The precise theorem of Fürst and Rautenbach subtracts one from the numerator for each $K_{2,3}$ or once-subdivided $K_4$ component and two for each $K_{3,3}$ component, before division by four. An isolated vertex would see $p,p',s$, contradicting the edge $ps$ and triangle-freeness. The subdivided $K_4$ contains a triangle and $K_{3,3}$ has no spare incidence.

If a component $D$ is $K_{2,3}$, it sends three edges to the deleted set. If two go to the same vertex $v$, the set $D\cup\{v\}$ has boundary at most two. It is proper since $N\ge8$. Thus the attachments are one each to $p,p',s$. Let $t$ be the neighbor of $p$ in $D$ and delete $t$ in place of $s$. In the new graph any exceptional component must, by the same counting, contain the sole remaining internal neighbor $s$ of $p$. Yet $D-t$ is a four-cycle with exactly one edge out, to $s$. Its component has a bridge, impossible for $K_{2,3}$. This also rules out a *different* exceptional component created by the switch.

The resulting bound is $\lceil(N-3)/4\rceil=\lfloor N/4\rfloor$. This closes the induction with no search over side sizes.

## 3. Spectral conclusion and scope

The spectral proof in [PHASES.md](PHASES.md) checks the loss and correction from every rooted tree, the interaction of dependent path equations, the direction of the semidefinite inequalities, the bridge inequality for singular matrices, and the parity calculation for blocks. The ordinary specialization gives $2s(L(G))\le c(G)+1$. Attaching trees does not change cycle rank, so Conjecture 6.2 of [Paone and Paone, v1.3](https://aletheia-technologies.it/research/line-graph-signature-beyond-the-2-core/reader/) follows by subtracting the integer signature of the core. Conjecture 6.1 follows for extremal cores. The standing connectedness assumption matters here.

The finite test addresses the phase extension. It does not establish the induction. No assertion is made about every possible signing of a line graph, the classification of equality, or the priority of either argument.

