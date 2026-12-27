# Wild-matching Ramsey stability for all connected triangle-core graphs

Candidate nonpolynomial-family answer to Crawford–Dawkins–Heath–Henderschedt–Schwieder Conjecture 2.2. Independent mathematics and priority audits required. Full unrestricted conjecture remains open; no public edits or external acceptance.

## Source and scope

Nicholas Crawford, Aleyah Dawkins, Emily Heath, Owen Henderschedt, Coy Schwieder, *Wild-matching Ramsey numbers*, arXiv:2612.40025v1 (December 2026), https://arxiv.org/abs/2612.40025 and https://arxiv.org/pdf/2612.40025. Direct source §2 physical p4 Conjecture2.2: for every fixed connected graph G with at least one edge except P2,P3,P4, r_M(G;k)=r(G;k)^(1+o(1)). Theorem2.5 physical pp.6–8 proves it if r(G;k)=k^(α+o(1)) (polynomial growth); the proof uses a multiplicative logarithmic number of palettes. The source separately treats small triangle Ramsey cases and cycle families, but not the growing-color nonpolynomial triangle-core class proved here. §6 Lemma6.4 uses matching-immune graphs for a different two-color clique-vs-graph construction; we credit that notion. Its Case2 leaf-pruning argument in Theorem2.5 also motivates the classical Ramsey comparison below, but uses a multiplicative number of colors, whereas our independent-set extraction retains all original colors at polynomial loss in order. The standard triangle Ramsey recurrence and binary lower construction are classical, not new.

The source defines the wildcard set to be a maximum matching of the host complete graph: ordinary edges receive one of k colors, and wild edges may serve any color in an otherwise monochromatic copy. Copies are ordinary not necessarily induced subgraphs. Our lower examples always use a perfect matching, hence maximum. Direct source and topical current searches for the exact source, wild-matching stability, triangles and Lesgourgues–Liebenau–Taylor antecedents found source and related small Ramsey results, not the growing-color bound. Indexed specialist searches across Left to Solve, Luminary, Evidence Press, Hexagon and itsdavis found no matching proof. Live repository search by all author names plus wild matching Ramsey returned zero before work. Negative searches provisional; no priority claim.

## Main theorem

For every fixed connected finite simple G whose 2-core is K3 (equivalently the graph consists of one triangle with arbitrary rooted trees attached at its vertices), and every integer k≥2, writing g=|V(G)| and C_k=2k(g−1)+1, one has

2(r(K3;k−1)−1)+1 ≤ r_M(G;k) ≤ r(G;k) ≤ C_k (r(K3;k)−1)+1,

and

r(G;k)/r_M(G;k) ≤ k C_k.

Consequently log r(G;k)−log r_M(G;k)=O_G(log k), while log r(G;k)≥ k log2. In particular r_M(G;k)=r(G;k)^(1+o(1)), proving Conjecture2.2 on this whole nonpolynomial class, including the classical triangle problem without assuming its unknown exact multicolor growth rate.

There is also a general structural transfer. For any fixed connected G with nonempty 2-core H, the inequality r(G;k)≤(2k(g−1)+1)(r(H;k)−1)+1 holds. If H is nonbipartite and matching-immune (has no vertex bipartition into two nonempty sides whose crossing edges form a matching), then

r_M(G;k) ≥ 2(r(H;k−1)−1)+1.

In particular stability for G follows whenever log r(H;k−1)/log r(H;k)→1. This condition is verified here for H=K3 by the classical recurrence, not asserted for arbitrary H. For general matching-immune nonbipartite H the same comparison already gives the logarithmic ratio limit on a density-one set of color counts, regardless of unknown exact Ramsey growth (proof below). No full unrestricted or all clique-core claim.

## 1. Two-copy construction preserving exact wildcard semantics

Write m=r(H;k−1)−1 and take an ordinary (k−1)-coloring ψ of K_m with no monochromatic H. On two disjoint copies, label vertices x^0,x^1 for x in [m]. Color within each layer by ψ, color each cross-layer edge except the m twin edges with the new color k, and color the twin edges x^0x^1 wild. This is a valid k-coloring with a perfect matching on 2m vertices.

For color k together with wild edges, the graph is complete bipartite with the two layers as the parts. It cannot contain nonbipartite H. For any other color c, the only edges between the layers in color c or wild are the matching twin edges. An H copy meeting both layers would give, by pulling back its sides, a matching cut of H, contrary to matching immunity. If it lies in one layer, no wildcard edge lies there (all are cross-layer), contradicting ψ's H-free property. Thus every color plus wild is H-free, hence G-free whenever H⊆G.

It follows r_M(G;k)>2m. To be precise, the property “every coloring with a maximum wild matching contains a prescribed monochromatic copy” is monotone in host order: restrict an even-order host to one fewer vertex by deleting any vertex, leaving an odd-order maximum matching; restrict an odd-order host by deleting its single unmatched vertex, leaving an even-order perfect matching. This obtains any smaller order by iteration. Ordinary Ramsey monotonicity is standard. Additionally r_M(G;k)≤r(G;k) by assigning any fixed ordinary color to all wildcard edges and applying the ordinary guarantee. H=K3 is nonbipartite and matching immune because every nontrivial bipartition of a triangle has two crossing edges sharing one endpoint.

## 2. Polynomial-order classical transfer by pruning all colors simultaneously

Let G be a fixed connected graph with nonempty 2-core H and g vertices. The graph G is obtained from H by iteratively attaching leaves: this follows from the recursive deletion of degree≤1 vertices defining the 2-core, in reverse order, and connectedness with nonempty core ensures each deleted vertex has exactly one retained neighbor at the time it was deleted. More explicitly, while H remains nonempty, deleting a degree-one vertex does not disconnect the remaining connected graph; no isolated vertex can occur while H persists. Therefore every copy of H in any graph of minimum degree at least g is greedily extendible to a copy of G, adding one vertex at a time to its specified parent; at most g−1 vertices have been used, so an unused neighbor remains. Noninduced copies permit additional edges.

Suppose K_N has a k-coloring with no monochromatic G. In each color graph F_c, repeatedly delete an available vertex of current degree at most g−1 until minimum degree at least g (or empty). The retained color subgraph is H-free by greedy extension. Orient every deleted edge from the endpoint deleted earlier towards the endpoint still remaining at that deletion. Each vertex has outdegree at most g−1 in this deleted-edge graph. Every original edge of F_c is either retained in its final minimum-degree core or is one such deleted edge.

Let B be the union of deleted-edge graphs across all original colors. Edge colors partition the complete graph, so the orientations combine into an orientation of B of outdegree at most k(g−1). Every induced subgraph of B has at most k(g−1) times its order edges, hence contains a vertex of degree at most 2k(g−1). Thus B is 2k(g−1)-degenerate and properly colorable with C_k=2k(g−1)+1 colors, by successive deletion and reverse greedy coloring. In particular B has an independent set I with at least ceil(N/C_k) vertices.

On K_I, every original-colored edge has survived the relevant color pruning (no deleted edge lies inside I). Each original color therefore remains H-free there, since its surviving graph is H-free. Thus |I|≤r(H;k)−1, implying N≤C_k(r(H;k)−1) and the asserted classical upper bound. The original k colors, not C_k k colors, are preserved in this reduction.

## 3. Triangle colors, all attached trees, and exact asymptotic comparison

Set R_k=r(K3;k). A k-coloring with no monochromatic triangle on N vertices has, from any fixed vertex v, each color-c neighbor set of order at most R_{k−1}−1: no color-c edge within this set is permitted, and a monochromatic triangle in any other color is also forbidden. The k neighbor sets partition N−1 other vertices, so

R_k ≤ k(R_{k−1}−1)+2.

Also R_k>2^k, by the standard first-differing-coordinate coloring of the 2^k distinct binary strings of length k. For any triple, at its first coordinate not all equal, two strings agree there and their mutual edge has a later color, so not all three edges have the same color. These classical facts are recalled for completeness.

For a triangle-core G, H=K3. Combine the two-copy lower and pruning upper to get

r_M(G;k)≥2x+1,  r(G;k)≤C_k(kx+1)+1,

where x=R_{k−1}−1≥2 and k≥2. Since C_k(kx+1)+1≤ k C_k(2x+1), the promised ratio holds. Also r(G;k)≥R_k>2^k by subgraph monotonicity. Taking logs and dividing by log r(G;k) proves the conjectured exponent with an O_G((log k)/k) relative error. There is no assumption of a sharp exponential growth constant for the triangle Ramsey sequence.

## 4. General conditional transfer and density-one statement

For arbitrary connected G with nonbipartite matching-immune core H, put a_k=log r(H;k). The binary coloring above has each color graph bipartite (edges of a fixed first differing coordinate lie between its two bit classes), so it avoids every nonbipartite H and gives a_k≥k log2. Classical elementary multicolor Ramsey recursion gives a_k=O_H(k log(k+1)): write h=|V(H)|≥3, it suffices to force a monochromatic K_h. For completeness, greedily choose vertices v_1,…,v_L with L=k(h−2)+1, retaining each time a largest monochromatic neighbor class among remaining vertices (factor at most k). Starting with N≥2k^(L+1) ensures at least one further vertex remains after L choices. Among the L colors associated with selected vertices, one occurs on at least h−1; those vertices plus a final retained vertex form a monochromatic K_h. Thus upper as stated.

By monotonicity, a_k≥a_{k−1}>0. The two-copy lower yields log r_M(G;k)≥a_{k−1} (since 2(r−1)+1≥r), and the pruning upper gives log r(G;k)≤a_k+O_G(log k). This proves the transfer if a_{k−1}/a_k→1.

For the density-one statement, for N large define a bad index k≤N, k≥2, by a_k/a_{k−1}≥1+ε_N with ε_N=1/√log(N+2). Then
sum_{k=2}^N log(a_k/a_{k−1})=log a_N−log a_1=O_H(log N).
All terms nonnegative, so at most O_H((log N)^(3/2)) bad indices. To obtain a single density-one set of k with ratios tending to1, declare index k bad when a_k/a_{k−1}≥1+1/√log(k+2). Every such index k≤N is also bad under the smaller threshold ε_N, so the set of all bad indices has counting function O_H((log N)^(3/2)). Along its complement the ratio tends to one, and the transfer gives Conjecture2.2 along this density-one set. This is not an all-k assertion for arbitrary H. In particular, for clique cores beyond K3 one obtains density-one stability unconditionally, and full stability if their one-color logarithmic continuity holds (for example if log R_k has a finite positive linear asymptotic coefficient).

## Boundaries

This proof answers Conjecture2.2 for every fixed connected graph whose 2-core is a triangle, a whole nonpolynomial-growth family, and gives a broad conditional/density-one mechanism for other nonbipartite matching-immune cores. It does not answer the conjecture for all graphs, even all larger clique cores at every k, or determine exact finite wild Ramsey numbers. The source's polynomial-growth theorem and matching-immune concept, classical multicolor Ramsey recurrence and binary coloring are fully credited. No formal or external review.
