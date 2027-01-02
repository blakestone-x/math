# Fixed-cost triangle width hardness arbitrarily near the polynomial boundary

January 2, 2027. Exact graph and uniform-hypergraph reductions from cubic cutwidth.

## 1. Problem, source and results

Luc Libralesso, Vincent Jost, Khadija Hadj Salem, Florian Fontan and Frédéric Maffray, *Triangle width: at the intersection of graph theory, scheduling and matrix visualization*, Annals of Operations Research 337 (2024), 715–730, DOI https://doi.org/10.1007/s10479-024-05890-0 , actual author preprint https://librallu.gitlab.io/pdfs/2019_triangle_width.pdf , §2 and §4.1, define the following investment/project ordering model. Each vertex of a hypergraph costs \(a>0\), each hyperedge gives one unit of revenue once all its vertices have been bought. Vertices are bought one at a time and the entire cost of each vertex must be available before its purchase, including before any newly earned revenues. Minimize the initial treasury over all orders; call this optimum \(T_a(H)\). Their Theorem 4 proves NP-hardness for a graph when \(a\) is allowed to be part of the instance, via Clique. Their Theorem 6 and Corollary 1 give polynomial time for \(k\)-uniform hypergraphs when \(a\le1/(k-1)\). Immediately after Corollary 1 (printed p.13), the author preprint explicitly says the complexity for \(a>1/(k-1)\) is open. We address fixed, non-input-dependent rational costs, not the already solved varying-cost question.

**Theorem 1 (graph costs approaching one).** For every fixed integer \(L\ge0\), triangle width is NP-complete on simple graphs of maximum degree three at the fixed cost
\[
 a_L=1+\frac{1}{3L+2},
 \tag{1}
\]
with all edge revenues one. For \(L=0\) the hard graphs are cubic and their exact initial treasury is \((3+\operatorname{cw}(G))/2\). For \(L\ge1\) the hard graphs are uniform subdivisions of simple cubic graphs. These fixed NP-complete costs approach the source's polynomial-time graph boundary \(a=1\) arbitrarily closely. No assertion is made for every fixed real or rational \(a>1\).

**Theorem 2 (uniformity and clone families).** Fix integers \(k\ge2,\ell\ge1\) with \(2\ell\le k\), put \(p=k-2\ell\), and fix any positive integer \(r\) (take \(r=1\) if \(p=0\)). Triangle width is NP-complete on simple \(k\)-uniform hypergraphs at the fixed cost
\[
 a=\frac{3r}{2\ell+3rp},\qquad R=1-ap=\frac{2\ell}{2\ell+3rp}.
 \tag{2}
\]
In fact the reduction below has exact treasury
\[
 T_a(H)=\frac{rR}{2}\operatorname{cw}(G)+a(k-\ell)
 \tag{3}
\]
for the source cubic graph \(G\). The hypergraphs have maximum vertex incidence degree \(3r\), and all private vertices have degree one. Every cost in (2) lies strictly above the known polynomial boundary: \(3r(k-1)-(2\ell+3rp)=3r(2\ell-1)-2\ell>0\). In particular \(\ell=r=1\) gives \(a=3/(3k-4)\), incidence degree at most three, and the ratio to the tractable \(1/(k-1)\) tends to one as \(k\to\infty\). For each fixed \(k\ge3\), \(\ell=1\) and increasing \(r\) additionally gives infinitely many fixed hard costs tending upwards to \(1/(k-2)\).

**Theorem 3 (accumulation at every fixed uniformity boundary).** For each fixed \(k\ge2\) and every fixed \(L\ge0\), triangle width is NP-complete on simple \(k\)-uniform hypergraphs of maximum incidence degree three at the cost
\[
 a_{k,L}=\frac{3L+3}{3(k-1)L+3k-4}
 =\frac{1}{k-1-1/(3L+3)}.
 \tag{4a}
\]
In particular, for every separate fixed uniformity \(k\), these fixed NP-complete costs decrease to exactly the source's polynomial boundary \(1/(k-1)\). More generally there is an exact affine transfer for arbitrary graph source costs, yielding all the clone/private variants stated in §5.

The reductions are elementary but not interchangeable: in a graph a subdivided edge yields partial rewards before the whole path is completed; in a hypergraph the private prerequisites yield no reward before the entire hyperedge is completed. The graph reduction uses a tight rounding gap; the hypergraph reduction is exact.

## 2. Deficit and primitive cutwidth identity

For a prefix \(S\) of vertices already purchased, let \(e_H(S)\) count fully contained hyperedges. Paying rewards immediately is dominant: postponing money already earned cannot increase feasibility. Thus the deficit after that prefix is
\[
 D_H(S)=a|S|-e_H(S).
\]
The minimum initial treasury for an order \(\pi\) is exactly \(a+\max\{D_H(S):S\text{ is a proper prefix of }\pi\}\). This is the inequality of the source's §2.1–2.2, in particular (2), and includes the empty prefix. The full prefix need not be tested because no additional purchase occurs there.

For an ordinary graph \(G\), let \(e_G(S)\) be the number of edges internal to \(S\), and \(c_G(S)\) the number crossing from \(S\) to \(V(G)\setminus S\). The cutwidth \(\operatorname{cw}(G)\) is the minimum over vertex orders of the maximum \(c_G(S)\) over their prefixes. In a cubic graph,
\[
 3|S|=2e_G(S)+c_G(S).
 \tag{4}
\]
The NP-completeness of cutwidth on **cubic** graphs is the Monien–Sudborough result, explicitly stated as Theorem 6 in Bodlaender et al., *Treewidth is NP-complete on cubic graphs*, IPEC 2023, actual primary PDF https://drops.dagstuhl.de/storage/00lipics/lipics-vol285-ipec2023/LIPIcs.IPEC.2023.7/LIPIcs.IPEC.2023.7.pdf . Their statement explains the cubic version (rather than just maximum degree three) from the original construction. We use this established source theorem.

For \(a=3/2\), (4) gives \(D_G(S)=c_G(S)/2\); the proper-prefix maximum is the same as the all-prefix maximum because the full cut is zero. Therefore
\[
 T_{3/2}(G)=\frac32+\frac12\operatorname{cw}(G).
\]
This proves Theorem 1 at \(L=0\). The remaining graph proof extends the reduction to costs converging to one without assuming an exact subdivision invariance of triangle width itself.

## 3. Subdivided graphs: a strict enough additive gap

Fix \(L\ge1\), take any simple cubic source graph \(G\), and replace each edge by a path of length \(L+1\), adding \(L\) internal vertices, different for each edge. Denote this graph \(G_L\). Put
\[
 \varepsilon=a-1=\frac{1}{3L+2},\qquad q=L\varepsilon,\qquad R=1-q.
\]
These satisfy \(a=3R/2\), \(R>0\) and the crucial strict gap
\[
 q<\frac R2,\qquad \frac R2-q=\frac1{3L+2}.
 \tag{5}
\]
After accounting separately for the original vertex costs, the total contribution of a completely purchased subdivided path to the deficit is \(aL-(L+1)=-R\). The corresponding contribution for an incomplete path is nonnegative and at least \(\varepsilon s\) if it has \(s\) paid internal vertices. Indeed the induced subgraph of an incomplete path is a disjoint union of segments or isolated vertices; no component contains both endpoints of the original edge because such a connected component would contain the whole path. Each component thus contains at most one original endpoint and has at most as many included path edges as included internal vertices. Summing gives at most \(s\) paid path-edge rewards. This holds even when both original endpoints have already been purchased but some internal vertex is missing.

We will prove the two-sided estimate
\[
 \boxed{\displaystyle
 \frac R2\operatorname{cw}(G)+a+q
 \ \le T_a(G_L)\le\
 \frac R2\operatorname{cw}(G)+a+2q.}
 \tag{6}
\]

### Lower bound, all possible interleavings

Take an arbitrary purchase order of the subdivided graph and restrict it to original vertices, giving an order of \(G\). Select a proper prefix \(S\) of this restricted order attaining its maximum cut. Since a nonempty cubic graph has edges and this maximum is positive, at least one original edge is not contained in \(S\). In the full purchase order, look at the instant immediately after the last original vertex of \(S\) was bought (or initially if necessary). Every subdivided path that was fully purchased by that instant has both original endpoints in \(S\). Subsequently there must be a first completion of some subdivided path whose two original endpoints are not both in \(S\). Choose one of the first such paths if several are completed in the same purchase. Set \(P\) to be the set of vertices bought strictly before this purchase, and let \(v\) be the vertex being bought. We estimate the treasury required just before the revenues from buying \(v\): this requirement is precisely \(a|P|+a-e_{G_L}(P)\).

Every original vertex of \(S\) is already paid. Each original edge with both endpoints in \(S\) has contribution to this deficit at least \(-R\) from its internal costs and counted path-edge revenues, whether its path was completed, is incomplete, or is completed by this last purchase. For each other path, none was fully completed in \(P\) by the choice of the first completion. Thus all those other paths have nonnegative contributions, by the incomplete-path lemma, and can be ignored for a lower bound apart from the selected path.

The selected path has at least one original endpoint outside \(S\), and that endpoint is paid either earlier in \(P\) or by the current purchase. If the current purchase is an original endpoint, the selected path has all \(L\) internal vertices already paid and is incomplete in \(P\). Its previous rewards therefore amount to at most \(L\). Its internal contribution is at least \(q=L(a-1)\), and the new original endpoint contributes its cost \(a\). If instead the current purchase is an internal vertex of this path, both original endpoints are already paid, including at least one outside \(S\), and \(L-1\) internal vertices are paid in \(P\). Previous path-edge rewards are at most \(L-1\). Counting the current purchase's cost without its new rewards, the internal contribution is at least \(aL-(L-1)=q+1\); the outside original endpoint contributes at least \(a\). These cases exhaust the last prerequisite of the selected path. In either case the additional cost above old original-vertex costs and the allowances \(-R\) per old internal edge is at least \(a+q\). All other outside original-vertex costs, and incomplete nonselected path net costs, are nonnegative.

It follows that the required treasury is at least
\[
 a|S|-R e_G(S)+a+q
 =\frac R2 c_G(S)+a+q
 \ge\frac R2\operatorname{cw}(G)+a+q,
\]
where (4) and \(a=3R/2\) were used. This argument allows arbitrary early purchases of internal vertices, arbitrary delays in finishing old paths, and simultaneous completion of multiple paths. It does not assume an optimal order is contiguous along paths.

### Upper bound via one anticipatory path per original vertex

Choose a cutwidth-optimal order of \(G\). At each stable stage purchase exactly the original prefix \(S\), and complete every subdivided path having both endpoints in \(S\), with no internal vertices purchased on any other path. At this stage the deficit is
\[
 D=a|S|-R e_G(S)=\frac R2c_G(S).
\]
Let \(v\) be the next original vertex, with \(r_v\in\{0,1,2,3\}\) neighbors already in \(S\).

If \(r_v=0\), purchase \(v\) directly, at peak required treasury \(D+a\); there is no closing path and the next stable stage is achieved.

If \(r_v\ge1\), select exactly one of its edges to an earlier neighbor. Buy all \(L\) internal vertices of that path consecutively starting from the old neighbor, stopping just before \(v\). Each of these internal purchases realizes exactly one new path-edge reward and hence increases the deficit by \(\varepsilon\). The highest required treasury during this preparatory phase is
\[
 D+(L-1)\varepsilon+a=D+1+q.
\]
Now buy \(v\), at treasury requirement \(D+q+a\). Exactly one path-edge reward is newly obtained on the prepared path (the other closing paths' first internal vertices are not yet bought, and \(L\ge1\)). Deficit becomes \(D+q+a-1=D+q+\varepsilon\).

Complete all other paths from \(v\) to earlier neighbors by buying their internal vertices consecutively from one endpoint. For a path with both endpoints already paid, its first \(L-1\) internal purchases give one reward each, and the last gives two. Hence its total effect on deficit is \(-R\) and its maximum additional required treasury relative to its starting deficit is \((L-1)\varepsilon+a=1+q\). If there is at least one such path, the largest requirement occurs in the first since each lowers the stable starting deficit by \(R>0\). It is at most
\[
 D+q+\varepsilon+1+q=D+a+2q.
\]
This is valid also for \(L=1\), when the lone internal purchase gives two rewards. Any further closing path is no worse. We have reached exactly the next stable stage with original prefix \(S+v\) and completed only its internal-edge paths, as required. Across the full order the maximum stable cut is at most \(\operatorname{cw}(G)\); all the displayed local requirements are bounded by its half-\(R\) multiple plus \(a+2q\). This proves the upper half of (6).

For a cubic cutwidth decision instance \((G,K)\), output triangle-width threshold
\[
 C=\frac R2 K+a+2q.
\]
If \(\operatorname{cw}(G)\le K\), the upper bound gives \(T_a(G_L)\le C\). If \(\operatorname{cw}(G)\ge K+1\), the lower bound is at least \(R(K+1)/2+a+q>C\) by (5). Thus membership is preserved exactly. The reduction is polynomial for every fixed \(L\), and its rational numerical data have polynomial bit size (indeed constant denominators for fixed \(L\)). A witnessing vertex order can be checked by updating earned edge rewards and rational deficits in polynomial time. This completes Theorem 1, with simple subcubic hard instances for every fixed listed graph cost (1). We make no assumption that an additive approximation with a greater error would solve cutwidth.

## 4. Uniform hypergraphs with cloned original prerequisites

Let \(k,\ell,p,r,a,R\) be as in (2); then \(a\ell=3rR/2\) and \(R>0\). Starting from any nonempty simple cubic graph \(G\), replace each original vertex \(v\) by a set \(B_v\) of \(\ell\) distinct new vertices. For each original edge \(uv\), introduce \(r\) hyperedges
\[
 B_u\cup B_v\cup P_{uv,j},\qquad 1\le j\le r,
\]
where \(P_{uv,j}\) is a set of exactly \(p\) private vertices, disjoint from all other vertices already specified. Every project has \(2\ell+p=k\) prerequisites. All hyperedges are distinct because private sets are disjoint and nonempty if \(p>0\); if \(p=0\) we required \(r=1\), and original edges were distinct. This is therefore a simple uniform hypergraph. Every block vertex has incidence degree \(3r\); each private vertex has incidence degree one. All costs are the same \(a\), all rewards one. A completed project has net private-vertex contribution \(ap-1=-R\), while an incomplete project contributes its nonnegative paid private costs, with no project reward. This is the property that differs from ordinary path subdivisions.

For an upper bound, choose a cutwidth-optimal order of original vertices, buy each block contiguously, and whenever a new block is completed, immediately buy all private vertices of every newly available project. At each stable prefix of completed blocks \(S\), the deficit is
\[
 D=a\ell|S|-rR e_G(S)=\frac{rR}{2}c_G(S)
\]
by (4). Buying the next block costs \(\ell a\). If \(p=0\), its resulting revenue is immediate and the peak within this block is at most \(D+\ell a=D+a(k-\ell)\). If \(p>0\), no newly available project has yet paid, so after the block purchase, deficit is at most \(D+\ell a\). Completing the first newly available project by its \(p\) successive private purchases incurs treasury at most \(D+a(\ell+p)\) and then lowers deficit by \(R\) from its preproject level. Each subsequent newly available project starts with lower deficit, and so cannot require more treasury. A block closing no project is already bounded by the same maximum. The stable deficit formula holds again and induction gives
\[
 T_a(H)\le \frac{rR}{2}\operatorname{cw}(G)+a(\ell+p).
 \tag{7}
\]

For the reverse bound, take any order of all vertices of the hypergraph and order the original blocks by the times their last vertices are purchased. These times are distinct, because every vertex belongs to at most one block. Choose a proper prefix \(S\) of this completion order attaining its positive maximum cut. At the instant when exactly these blocks have been completed, every fully paid project corresponds to an original edge contained within \(S\); other blocks may be partially purchased and arbitrary private purchases may have occurred. Later, some project of an edge not wholly in \(S\) must be completed. At the instant before the purchase that first causes such a completion, include its upfront cost and exclude all revenues earned as a result of that purchase. The paid original block vertices include all \(\ell|S|\) vertices of old blocks, and, because the selected project has some endpoint block outside \(S\), all \(\ell\) vertices of at least one outside block (including the current purchase if it is the last of them). That project's \(p\) private vertices are also all paid by this purchase. Its project reward is not yet counted. Any project of an edge contained in \(S\) contributes at least \(-R\) from its private costs and previously received reward, even if some private purchases are delayed. Every other project has no prior reward by the choice of first completion, and its private costs are nonnegative. Other original-block vertices have nonnegative costs. Thus the required treasury is at least
\[
 a\ell|S|-rR e_G(S)+a(\ell+p)
 =\frac{rR}{2}c_G(S)+a(\ell+p)
 \ge\frac{rR}{2}\operatorname{cw}(G)+a(\ell+p).
\]
The argument does not require clone-block contiguity in the arbitrary order, and handles simultaneous completions when \(p=0\). Combining with (7) and \(\ell+p=k-\ell\) proves exact formula (3).

Use threshold \(rR K/2+a(k-\ell)\) to reduce cubic cutwidth. Input size and numerical encoding are polynomial for the fixed parameters, and a feasible order is a polynomial certificate. This proves Theorem 2.

## 5. Exact affine transfer and accumulation for every fixed uniformity

The preceding clone/private argument has an exact general form not requiring regularity of the source graph. Take a nonempty simple graph \(G\) without isolated vertices, any integers \(k,\ell,p,r\) as in §4, and a fixed rational \(a>0\) satisfying \(R=1-ap>0\). Form the same project hypergraph \(H\) (each edge gives \(r\) clone-block projects with separate private sets). Put
\[
 \alpha=\frac{a\ell}{rR}.
\]
Then
\[
 \boxed{T_a(H)=rR\,T_\alpha(G)+ap.}
 \tag{8}
\]
For an arbitrary original order, the stable deficit in the upper scheduling construction is exactly \(rR(\alpha|S|-e_G(S))\), and the local maximum additional treasury is at most \(a(\ell+p)\). Choosing a minimum-treasury order for \(G\) proves
\[
 T_a(H)\le rR(T_\alpha(G)-\alpha)+a(\ell+p)=rR\,T_\alpha(G)+ap.
\]
For the lower bound, order the original blocks by their completion times in an arbitrary order for \(H\), and choose the proper prefix \(S\) maximizing the source deficit \(\alpha|S|-e_G(S)\). It is proper because the source treasury tests only proper prefixes; it is allowed to be empty. Since the source graph has no isolated vertices, at least one original edge has an endpoint outside this prefix. Thus the first subsequent completion of any project not corresponding to an edge within \(S\) exists. The identical first-new-project argument of §4 then furnishes lower treasury \(a\ell |S|-rR e_G(S)+a(\ell+p)\), which equals \(rR\) times the source order's required treasury plus \(ap\) and hence is at least the claimed optimum. This proves (8), including an empty maximizing prefix, without assuming the source graph is cubic or its deficit balanced.

Conversely, to transfer a fixed graph cost \(\alpha>0\) choose
\[
 a=\frac{r\alpha}{\ell+r p\alpha}.
 \tag{9}
\]
Then \(R=\ell/(\ell+r p\alpha)>0\) and (8) applies. Every hard fixed graph cost in Theorem 1 therefore produces a hard fixed uniform-hypergraph cost (9) at every allowed set of parameters. To prove Theorem 3, set \(\ell=r=1,\ p=k-2\), and choose \(\alpha=a_L=(3L+3)/(3L+2)\) from Theorem 1. Formula (9) gives exactly (4a). The hard source graphs are cubic or uniform subdivisions of cubic graphs, all without isolated vertices and maximum degree three. Consequently the resulting hypergraphs have maximum incidence degree three; distinctness and uniformity were checked in §4. The threshold transforms by (8) with fixed rational constants. Each cost (4a) lies strictly above \(1/(k-1)\) and the sequence decreases to that exact boundary for every fixed \(k\). This is stronger than merely taking a joint limit in which the uniformity also grows.

## 6. Scope and antecedents

[LJHFM] Luc Libralesso, Vincent Jost, Khadija Hadj Salem, Florian Fontan, Frédéric Maffray, *Triangle width: at the intersection of graph theory, scheduling and matrix visualization*, Annals of Operations Research 337 (2024), 715–730, DOI https://doi.org/10.1007/s10479-024-05890-0 , actual author preprint https://librallu.gitlab.io/pdfs/2019_triangle_width.pdf . Theorem 3 establishes the exact equivalence of scheduling, matrix and hypergraph treasury formulations; Theorem 4 gives variable-\(a\) graph hardness; Theorem 5 gives hypergraph hardness for \(a=1\) by clone expansion of variable-size hyperedges. That earlier prerequisite clone idea is expressly credited: Theorem 2 here combines fixed uniform clones, private prerequisites and the neutral cubic revenue identity to prove fixed rational costs in every uniformity, not the first use of column duplication or hypergraph hardness. Theorem 6 and Corollary 1 give the tractable region and explicitly leave the larger fixed-cost region open in the author preprint. The final publisher version's full text was not needed for the cited author statement; the publisher DOI is given for bibliographic identity.

[MS] B. Monien and I. Hal Sudborough, *Min Cut is NP-complete for edge weighted trees*, Theoretical Computer Science 58 (1988), 209–229, DOI https://doi.org/10.1016/0304-3975(88)90028-X. The cubic cutwidth NP-completeness from that work is explicitly stated in [BD], Theorem 6.

[BD] Hans L. Bodlaender, Édouard Bonnet, Lars Jaffke, Dušan Knop, Paloma T. Lima, Martin Milanič, Sebastian Ordyniak, Sukanya Pandey and Ondřej Suchý, *Treewidth is NP-complete on cubic graphs*, IPEC 2023, LIPIcs 285, 7:1–7:14, actual primary https://drops.dagstuhl.de/storage/00lipics/lipics-vol285-ipec2023/LIPIcs.IPEC.2023.7/LIPIcs.IPEC.2023.7.pdf , Theorem 6. Our reductions use their explicit prior cubic cutwidth theorem, not their treewidth result.

The exact fixed-cost assertions here do not settle every \(a>1/(k-1)\). They show that for every fixed uniformity the exact polynomial boundary is accumulated from above by NP-complete fixed rational values, using incidence degree three, and give additional exact clone transfer regimes. We do not claim a fixed-rational full dichotomy, a first variable-cost hardness theorem, or a first sparse PET theorem from this separate argument. Independent mathematical reconstruction and exact recent prior screening pending.

## Independent reconstruction and exact diagnostic

Root, geometry, discovery and prior independently returned HARD cold reconstructions of graph subdivision bounds, strict rounding seam, uniform clone equality and arbitrary no-isolates affine transfer. The portable exact integer diagnostic `TriangleWidth-FixedCostSubdivisionsUniformClones-ExactDiagnostic-20270102.js` (2,548 bytes) was executed successfully: 7 subdivided graph checks, 16 cubic uniform clone checks, 75 arbitrary graph affine-transfer checks, 20,247,244 total DP states. It includes K4, K3,3, triangular prism, a path and a star. The diagnostic is corroboration, not the proof. Own complete tree at d492ceb845baa3ca06cccd4935a0cfabcdf62529 found no matching TriangleWidth/Libralesso/HadjSalem/FixedCostCutwidth aliases; prior source exact. Current native dual at 15:16 UTC January 2, 2027 over AIRR5,397 and WRS14,045 fixed cost/triangle width/treasury/cutwidth/cubic and budget/precedence/reward/ordering/hyperedge statement rankings found no exact result. Direct focused fixed-cost graph and expanded uniformity/clone queries found the original source and adjacent budget/PET work only; source variable-cost, clone duplication and polynomial boundary expressly credited. No full fixed-rational dichotomy is asserted. Frozen after independent checks.
