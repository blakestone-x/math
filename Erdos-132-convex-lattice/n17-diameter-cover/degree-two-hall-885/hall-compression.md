# Independence compression for degree-two attachments

Let G have a vertex partition H disjoint union I, with I independent and every vertex of I of degree at most two. Retain the arbitrary graph G[H]. Form a multigraph Q on H by replacing each vertex of I with two neighbors by an edge between them, each vertex with one neighbor by a loop at that neighbor, and each isolated vertex by nothing. Parallel edges and loops are retained and counted.

Let C be the following ordinary graph. Its vertices are exactly those components of Q that are loop-free trees and whose whole vertex sets are independent in G[H]. Two such components are adjacent in C if some edge of G[H] connects their vertex sets.

**Theorem.** alpha(G) = |I| + alpha(C).

For any independent J in G[H], the largest independent set whose H portion is J has size |I|+|J|-e_Q(J), where e_Q(J) counts all Q edges incident with J, including loops. Consider a connected component W of Q. If J contains a nonempty proper subset of W, root a spanning tree at a vertex outside J and assign to each selected vertex its edge toward the root. These are distinct edges incident with J, so the component contributes at most zero to |J|-e_Q(J). An empty intersection contributes zero. Taking all of W contributes |W|-|E(W)|, which is positive exactly when W is a loop-free tree, in which case it is one. Therefore deleting all partial and nonpositive component intersections cannot reduce the objective or harm independence. The retained full tree components must themselves be independent and have no G[H] edges between them: they form an independent set in C. Conversely any independent set of C attains its cardinality as the objective. This proves the identity.

## Nine-hull consequence

Under the pinned nine-point-core input for the 17-point Erdős–Pach candidate, take H to be the nine hull vertices, I the eight nonextremes, and G the union of the D and d graphs. Whenever every nonextreme has d-degree at most two, alpha(G)<=8 is equivalent to **every loop-free tree component of Q containing a hull D or d edge**.

The active-disk lemma makes every double edge consecutive on the hull cycle. If a selected double subset has e<=8 edges, its components are paths, including isolated vertices. Call a component good if it contains a hull D/d edge. Every other component needs at least one singleton attachment, represented by a loop. If there are g good components and z d-isolated interior points, the slot count implies z<=g-1. This is a necessary restriction even if singleton locations are otherwise unconstrained.

The theorem is purely graph-theoretic and has no novelty claim. Its Erdős application depends on the pinned nine-core theorem; it does not solve the nine-hull case.

## Replay

The independent checker exhausts every hull graph on h=1,...,5 vertices and every multiset of at most three attachment profiles of size zero, one, or two. It compares the compressed identity with direct enumeration over independent hull subsets (including every allowed I vertex). Parallel edges, repeated loops, and isolated attachments are explicitly included.

Result: 1,016,592 checked cases, with counts 10,70,960,23,296,992,256 for h=1,2,3,4,5.
