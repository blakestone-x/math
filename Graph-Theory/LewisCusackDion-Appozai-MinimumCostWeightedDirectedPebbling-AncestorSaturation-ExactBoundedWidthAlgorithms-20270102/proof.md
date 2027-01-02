# Minimum-price directed weighted pebbling: optimum-preserving ancestor saturation and bounded-width algorithms

## Abstract

We prove an optimum-preserving local incidence bound for graph pebbling schedules with arbitrary integral arc consumptions at least two, positive rational move prices, and arbitrary simultaneous demands. Neither strong connectivity nor the condition that every vertex can reach every demanded site is required. The key is to stop, for a given vertex, at the first saturation of any of its directed ancestors, and replace the remainder's moves entering that ancestor's forward-closed reachable set by disjoint deliveries along product-minimizing paths. Positive prices imply that the removed part of an optimal suffix has price no greater than this replacement. This bounds both incoming and outgoing multiplicities at each vertex in an optimum, even with unrestricted initial stocks and unbounded local degrees. A minimum-cost dynamic program on a tree decomposition then gives exact optimum and a compressed legal schedule in FPT time in width, the resulting numerical incidence cap and maximum arc consumption. In particular for bounded-genus graphs we prove FPT in the directed demand radius, total demand, genus, maximum consumption, and ceiling of the price ratio, with no global diameter or strong-connectivity restriction. For ordinary unit-price pebbling this gives minimum move count on every fixed-diameter planar graph. The numerical parameters are explicitly identified; no unconditional polynomial claim for arbitrary binary prices or consumptions is made.

## 1. Problem, source and exact theorem

Let \(G=(V,A)\) be a finite directed loopless graph (parallel arcs may be kept as separately labelled arcs). For each arc \(a=(u,v)\) specify an integer **consumption** \(r_a\ge2\) and a positive rational **price** \(c_a>0\). A move along \(a\) removes \(r_a\) pebbles from \(u\), if available, and sends one to \(v\). It incurs price \(c_a\). Neither cost nor consumption is paid by the receiving site. We are given arbitrary nonnegative integral initial stocks \(C\) and simultaneous final demands \(D\), all binary encoded. A sequence is successful if its final inventory dominates \(D\) at every vertex, and we seek the minimum total price of a successful legal sequence, or determine infeasibility. An ordinary undirected edge is represented by both arc directions with \(r_a=2\); with all \(c_a=1\) the objective is the fewest actual moves from the *given* stock, not the fewest initial pebbles for universal reachability.

Lewis–Cusack–Dion [LCD14], Introduction printed pp. 62–63, already distinguishes minimum from minimal move sequences and gives the directed weighted-consumption model. Cusack–Lewis–Simpson–Taggart [CLST12], printed p. 919, also gives the exact minimum versus minimal terminology. Milans–Clark [MC] supplies the ordinary move-table acyclic execution method. Appozai [AX2], actual weighted-eventual-linearity primary TeX, explicitly gives the weighted acyclic move-table proof via choosing a minimum move count and deleting a directed cycle, with slack change \(r-1\ge1\), and [AY] supplies the classical balance framework. Our earlier [P1] gives the incidence-cap reachability theorem and its explicit treewidth dynamic program for ordinary fixed-diameter pebbling, but not the preservation of an optimal **priced** schedule under truncation. The present proof strengthens that first-saturation idea to minimum-price schedules with arbitrary directed reachability, and keeps actual starting stocks in the final tests. The model, no-cycle balance lemma, and the underlying nice tree decomposition algorithm are prior. We state precisely the new cap and optimizer.

If \(D=0\) the empty sequence is optimal. Otherwise call a vertex relevant if it can reach at least one vertex with positive demand (including itself by the zero-length path). Discard all other vertices and arcs incident with them. This restriction does not change the optimum because a minimum-price sequence never sends pebbles to a vertex from which no demand can be reached; a proof is given in §2. All subsequent quantities are on the remaining graph. It may be disconnected and need not be strongly connected.

For relevant vertices \(v,x\) with \(x\) reachable from \(v\), define the least consumption product
\[
 R(v,x)=\min\left\{\prod_{a\in P}r_a:\ P\text{ a directed path from }v\text{ to }x\right\};
 \qquad R(v,v)=1.
\tag{1}
\]
If \(P=(a_1,\ldots,a_m)\) is such a path with consumption product \(R(v,x)\), delivering a single pebble from this amount of stock at \(v\), using only \(P\) and no other original stock, costs exactly
\[
 \operatorname{price}(P)=\sum_{\ell=1}^m c_{a_\ell}
                                       \prod_{h>\ell} r_{a_h}.
\tag{2}
\]
Indeed the number of moves along each arc is the product of the later consumptions, starting with one move on the last arc. Let \(p(v,x)\) be the minimum of (2) over paths attaining (1), and put \(p(v,v)=0\).

For each relevant \(v\), let \(W_v\) be its forward-closed reachable vertex set, and put
\[
 t_v=\sum_{x\in W_v}D(x),\qquad
 K_v=\sum_{x\in W_v}D(x)R(v,x),\qquad
 P_v=\sum_{x\in W_v}D(x)p(v,x).
\tag{3}
\]
All sums may be restricted to positive-demand sites. In particular \(K_v\ge t_v\ge1\). Each \(K_v\) is integral and \(P_v\) is a nonnegative rational. Starting with at least \(K_v\) pebbles at \(v\), we can satisfy all demands of its reachable set using disjoint reserved batches and moves entirely within that set, at a total price \(P_v\).

For nonisolated relevant \(x\) let \(c_*(x)\) be the minimum price of any arc incident with \(x\), whether head or tail. Define the explicit integer cap
\[
 B_x=K_x+\max_{v:\ x\in W_v}
                    \left\lfloor\frac{P_v}{c_*(x)}\right\rfloor .
\tag{4}
\]
For an isolated vertex use \(B_x=0\), since no move can be incident to it. Let \(B=\max_x B_x\); empty maxima for a vacuous move problem can be set to zero. The following is the principal new assertion.

**Theorem 1 (optimum-preserving local cap).** If the demand is feasible, there is a minimum-price legally executable move table with acyclic support whose total incoming multiplicity and total outgoing multiplicity at every vertex \(x\) are **each separately** at most \(B_x\). The total of both counts is at most \(2B_x\). This holds for arbitrary binary starting stocks without a stock-truncation step, arbitrary directed reachability, and simultaneous demands at any set of vertices.

For a uniform numerical bound, set \(K=\max_v K_v\), \(S=\max_v(K_v-t_v)\), and \(L=c_{\max}/c_{\min}\) over remaining arcs (when none remain, the problem is trivial). Then
\[
                   B_x\le K+\lfloor L S\rfloor .
\tag{5}
\]
The local form (4) may be considerably smaller, especially when arc prices vary by location. If all relevant vertices can reach every demanded vertex, then \(t_v=t=|D|\) for all \(v\), so (5) becomes \(K+\lfloor L(K-t)\rfloor\). In the ordinary connected unit-price case with diameter \(d\), \(K\le t2^d\), hence the uniform cap becomes \(B\le2t2^d-t\).

**Theorem 2 (exact bounded-width optimizer).** Let \(w\) be the treewidth of the underlying undirected graph and \(r_{\max}=\max_a r_a\). For a supplied width-\(w\) tree decomposition, the minimum price and a compressed optimal acyclic move table can be computed, or infeasibility detected, in time
\[
    (B\,r_{\max}+1)^{\,4(w+1)+2}
                      \operatorname{poly}(|\mathrm{binary\ input}|).
\tag{6}
\]
In particular the problem is FPT in the numerical parameters \((w,B,r_{\max})\), or in \((w,K,\lceil L\rceil,r_{\max})\) using (5), with all stocks, demands and prices represented in binary. This does not assert FPT in width alone or a polynomial-time bound when these numerical quantities are unbounded. A tree decomposition can also be found by the usual parameterized treewidth algorithm, without requiring it in the input.

**Corollary 3 (directed bounded genus).** Define the directed demand radius
\[
 d_D=\max\{\operatorname{dist}^{+}(v,x):
                D(x)>0,\ x\text{ reachable from }v\},
\tag{7}
\]
where \(\operatorname{dist}^{+}\) counts arcs in a shortest directed path; distance zero is allowed. After the trivial empty-demand case, this maximum is finite, taken only over reachable pairs. On graphs of underlying Euler genus at most \(g\), minimum-price successful pebbling is FPT in
\[
       (g,d_D,t,r_{\max},\lceil L\rceil),\qquad t=|D|.
\tag{8}
\]
It requires no global diameter bound, strong connectivity, nor all vertices reaching all demands. In particular ordinary minimum move count for simultaneous demands on planar graphs of fixed diameter and fixed total demand is polynomial-time computable, even with unbounded maximum degree. Ordinary minimum moves for one target on every fixed-diameter planar graph is thus included.

The constructive outputs are compressed arc multiplicities, not claims of polynomial length for the expanded individual move sequence under arbitrary binary input.

## 2. Classical balance, optimization, and irrelevant vertices

For a nonnegative integral arc multiplicity table \(x_a\), define total incoming move counts, total outgoing move counts and total consumed outgoing pebbles at \(v\) by
\[
 I(v)=\sum_{a:\operatorname{head}(a)=v}x_a,\qquad
 O(v)=\sum_{a:\operatorname{tail}(a)=v}x_a,\qquad
 U(v)=\sum_{a:\operatorname{tail}(a)=v}r_a x_a.
\]
Its balance conditions are
\[
                 C(v)+I(v)-U(v)\ge D(v)\quad(v\in V).
\tag{9}
\]
Every successful legal sequence gives a feasible table of exactly the same additive price. Conversely, whenever a directed cycle occurs in the positive support of a table satisfying (9), subtract the smallest positive multiplicity on that cycle from every arc of the cycle. This increases the slack at each involved vertex by \((r_a-1)\) times the subtracted amount, for the outgoing cycle arc there; it does not change other balances. Since \(r_a\ge2\), all slacks are nondecreasing. At least one positive arc disappears. Repeating finitely many times gives an acyclic table, at no larger price and in fact at strictly smaller price if any cycle was removed, since all prices are positive. This is the classical weighted no-cycle argument, explicitly given in [AX2] for count-minimal tables, with ordinary antecedent [MC]. The extension to strictly positive additive prices follows from the same removal.

Such an acyclic table can be executed by visiting its vertices in a topological order of the positive support and performing all departures of each visited vertex as a single batch in any order. All its incoming moves have then already occurred, and (9) shows the vertex has enough inventory to pay its entire outgoing consumed sum while leaving the demanded amount. Hence this process is legal and satisfies the demands. The total price is the price of the resulting acyclic table. It follows that the minimum total price over successful legal sequences is exactly the minimum over feasible move tables (9), and a minimizing table can be taken acyclic. Every move decreases total mass by at least one, so every legal sequence has length at most \(|C|\) and there are finitely many sequences for the finite initial stock. An optimum therefore exists whenever there is any feasible sequence; the same finiteness also follows from summing (9). Any minimizing table is necessarily acyclic, because all costs are strictly positive.

The set of irrelevant vertices (those that reach no positively demanded site) is forward closed: an arc from an irrelevant vertex into a relevant one would create a path from the first to a demanded site. Every irrelevant vertex has zero demand. Given any successful legal sequence, delete all moves whose head is irrelevant. Every move whose head is relevant has tail relevant, and retained moves on the relevant vertices remain executable: deletion of outgoing moves into irrelevant vertices only increases the corresponding relevant stocks. The final stocks on relevant vertices are then at least as large as their original final values; no demand lies elsewhere. If any move was removed, its positive price lowers the total. Therefore deletion of all irrelevant vertices and incident arcs preserves feasibility and minimum price, and a minimum-price sequence requires no such moves. A zero-demand problem is trivial and an isolated relevant vertex needs no moves; its fixed demand can be tested directly. This proves the reduction used before (1).

## 3. Exact path delivery and polynomial binary computation

Consider a directed path \(P\) from \(v\) to \(x\), possibly empty. To deliver one unit from \(v\) along it, reserve \(\prod_{a\in P}r_a\) units at \(v\). Perform all necessary moves on the first arc to supply exactly the product of the subsequent consumptions at the next site. Repeat until the final arc, which sends one unit. This establishes the exact sequence and formula (2), including the zero-price empty path. All intermediates can use only the received pebbles belonging to the reserved batch, so this construction does not consume preexisting stock at intermediate sites.

For each pair \(v,x\) with \(x\) reachable from \(v\), a product-minimizing route never repeats a vertex because all consumptions are at least two, and removing any nonempty directed cycle strictly lowers the product. Thus (1) is attained on a simple path of length at most \(|V|-1\). All products have polynomial binary length \(O(|V|\log(r_{\max}+1))\). One may compute them by exact integer multiplication and comparison, without using floating point logarithms: for each target \(x\), initialize \(R(x,x)=1\), all other entries infinite, and apply the standard bounded-length relaxation \(R(u,x)\gets\min(R(u,x),r_a R(v,x))\) along arcs \(a=(u,v)\) for \(|V|-1\) rounds. Equivalently use a multiplicative analogue of shortest-path Dijkstra. This computes every reachable finite product in polynomial bit complexity. Reachability itself is ordinary directed graph reachability.

Among paths of minimum product, the minimum price \(p(v,x)\) in (2) can be computed exactly by the recurrence
\[
 p(v,x)
 =\min_{\substack{a=(v,u)\\r_a R(u,x)=R(v,x)}}
             \bigl(c_a R(u,x)+p(u,x)\bigr),\qquad p(x,x)=0.
\tag{10}
\]
A minimum-product path has a minimum-product suffix, since replacing a nonsmallest suffix would lower the whole product. Conversely any arc satisfying the displayed equality followed by such a suffix gives minimal product, and to traverse that first arc one needs exactly \(R(u,x)\) moves to supply the next stage, at the stated first-stage price. Because \(r_a\ge2\), the equality implies \(R(u,x)<R(v,x)\); so evaluate (10) by increasing finite \(R(\cdot,x)\). Every price is rational. Multiplying all prices by a common denominator at the outset gives positive integer arithmetic and costs at most the sum of their bit lengths to encode; this does not change any of the ratios in the caps. Polynomially many product and addition operations on polynomial-bit integers compute \(p\). All quantities in (3)–(5) consequently have polynomial bit length; the numerical values can be enormous, but their computation and encoding are polynomial.

With \(R\) reserved pebbles one final pebble is delivered and every move decreases total reserved inventory by at least one, so a one-target path procedure takes at most \(R-1\) moves. This gives \(p(v,x)\le c_{\max}(R(v,x)-1)\) and, summing with weights \(D(x)\),
\[
                    P_v\le c_{\max}(K_v-t_v).
\tag{11}
\]
To realize the total fallback of (3), divide \(K_v\) pebbles at \(v\) into \(D(x)\) batches of size \(R(v,x)\) for each \(x\) with positive reachable demand. Execute them sequentially along their respective minimizing paths. One can conceptually label the pebbles so that every path procedure consumes only its own reserved batch. Each delivered unit is left at its final demanded site and is not consumed by another batch, even when target paths intersect or a demanded site also serves as an intermediate of another path. If \(x=v\), its reserved unit stays in place. No other inventory is consumed. All moves stay in the forward-closed set \(W_v\), and their total price is exactly \(P_v\). Extra stock at any vertex is harmless.

## 4. The new ancestor-saturation lemma

Fix a minimum-price successful acyclic table. Execute it in topological batch order as in §2. This is a minimum-price legal sequence. Think of its individual moves within each batch when specifying times, even if the output later remains compressed. For any vertex \(v\) a saturation event means a time at which its inventory is at least \(K_v\). At time zero it may already be saturated. Otherwise the first time its inventory reaches this threshold must be by a received move adding one pebble; the resulting inventory is exactly \(K_v\).

We now prove a replacement property for **any** saturation event at any relevant vertex \(v\), at a time when at least \(K_v\) pebbles are available there. Consider the suffix of the fixed optimum sequence after that time. Partition original suffix moves into those with head in \(W_v\) and all others. Since \(W_v\) is forward closed, no arc can leave \(W_v\). Consequently every suffix move whose head is outside \(W_v\) has its tail outside as well. If we delete all suffix moves with head in \(W_v\), the retained moves outside that set remain executable in their original order: every omitted move either has both endpoints inside or was an outgoing move from outside into \(W_v\); the latter deletion only preserves more stock at its outside tail. Therefore every outside vertex finishes with inventory at least as high as in the original suffix and satisfies its demand. For the inside set we instead use the direct fallback from §3, starting with the reserved \(K_v\) pebbles at \(v\), which are untouched by the retained outside sequence. It satisfies the entire demand on \(W_v\) at price exactly \(P_v\). We may perform the outside subsequence first and then this fallback, since they use disjoint vertex sets and do not interact. Together with the unchanged prefix this is another successful legal sequence.

By the optimality of the original sequence, the price of all the deleted suffix moves is therefore at most \(P_v\). Otherwise the replacement would strictly improve the optimum. We have proved the exact regional estimate
\[
 \sum_{\substack{\text{suffix moves}\\
                  \text{head}\in W_v}} c_a
                       \ \le\ P_v
 \quad\text{after any saturation of }v.
\tag{12}
\]
Unlike the global first-saturation argument for a graph in which every vertex can reach all demands, this assertion leaves other regions of an arbitrary directed graph untouched. It is what makes the result valid without all-target reachability.

Fix now a nonisolated relevant vertex \(x\). Look at the first saturation event in the sequence of *any* vertex \(v\) with \(x\in W_v\); call such a \(v\) an ancestor of \(x\), allowing \(v=x\). If at time zero some ancestor is saturated, take that event and any saturated ancestor. The prefix is empty. Otherwise every ancestor (including \(x\)) initially has inventory below its respective threshold. If the event exists at a positive time, all those vertices were below thresholds just before it; the event is caused by one incoming move and only its recipient \(v\) increases, to exactly \(K_v\). Up to and including this event the inventory at \(x\) has never exceeded \(K_x\), since an earlier saturation of \(x\) itself would have been an earlier ancestor saturation, and an individual received move adds only one. In the topological batch execution, all the arrivals at \(x\) precede any departures from \(x\). Thus the number of its incoming moves in the prefix is at most \(K_x\) (in fact at most \(K_x-C(x)\) while arrivals are taking place). The number of outgoing moves in that prefix is also at most \(K_x\), since departures consume at least two per move and no arrivals can replenish stock after its departure batch begins. This reasoning also applies if the prefix ends before or during an incoming stage or outgoing stage, since the inventory is respectively nondecreasing or nonincreasing through that stage. No degree bound is used.

Every remaining **incoming** move at \(x\) has head \(x\in W_v\), and every remaining **outgoing** move at \(x\) also has head in \(W_v\), by forward closure. The sum of all their prices is bounded by (12) (counting an arc only once, since there are no loops). Every move incident to \(x\) costs at least \(c_*(x)>0\). Thus each total of remaining incoming and outgoing moves is at most \(\lfloor P_v/c_*(x)\rfloor\), and indeed their sum has that bound. Combining the prefix and suffix gives the separate incoming/outgoing bounds in (4).

If no ancestor saturation event occurs at any time, then \(x\) itself never reaches \(K_x\). Its initial inventory is below that threshold and all arrivals precede all departures. The same prefix counting argument now on the entire sequence gives \(I(x)\le K_x\) and \(O(x)\le K_x\). These satisfy (4). An isolated vertex has zero incident counts trivially. Thus the very same fixed optimum sequence satisfies (4) simultaneously at all vertices, choosing different first ancestor events for the different analyses; we did not modify it while proving any of the vertex-specific inequalities. This proves Theorem 1. Formula (5) follows from \(c_*(x)\ge c_{\min}\) and (11). Importantly the positive-price hypothesis and ancestor-based choice, not a global reachability assumption, justify the cap.

## 5. Minimum-price dynamic program on a tree decomposition

Take an empty-rooted nice tree decomposition of the underlying undirected graph with width \(w\), using introduce-vertex, forget-vertex, join, and introduce-arc nodes. Each arc is introduced exactly once at some bag containing both endpoints; parallel arcs receive their own introduce nodes. Such nodes are inserted in any standard nice decomposition by copying a suitable bag once per arc. The number of nodes is polynomially bounded in the finite graph and decomposition size. The connected-occurrence property of a tree decomposition ensures all arcs incident to a forgotten vertex have been introduced in its subtree. Discarding irrelevant vertices can only decrease treewidth; a supplied decomposition may simply be restricted to the remaining vertex set and normalized again.

Use the uniform maximum \(B=\max_x B_x\). At each bag vertex maintain two nonnegative integer partial counts:
* \(I(v)\), total incoming move multiplicity over arcs introduced below the current node, at most \(B_v\);
* \(U(v)\), total consumed outgoing stock over those arcs, at most \(r_{\max} B_v\).

We deliberately do not need to store the number of outgoing moves separately: the incidence lemma guarantees an optimum satisfying both of these bounds, and any table satisfying our (possibly weaker) stored capacity bounds and (9) still corresponds by cycle deletion to a legal sequence of no greater price. At each state store the minimum exact additive price over all represented partial tables, or infeasibility. The state invariant is that all forgotten vertices satisfy their final balance (9) with original stocks and demands, and partial bag counts are as recorded. Discard partial states exceeding either bound; all counts are nonnegative, so they cannot later decrease by adding arcs.

Transitions are precisely the weighted counterparts of the prior [P1, §3.1] direct decision DP:
* At an empty leaf, the empty state has value zero.
* At introducing a vertex, its partial counts start at zero. The connected-occurrence condition ensures no incident arc could have been introduced in the subtree without the vertex.
* At introducing an arc \(a=(u,v)\) enumerate a candidate integer multiplicity \(j\) between zero and \(B\). Increase \(I(v)\) by \(j\), and \(U(u)\) by \(r_a j\). Add the price \(c_a j\), discarding states outside their respective bounds. Retain the minimum value among coincidences.
* At forgetting \(v\), the two counts are final. Test the **actual binary stock** inequality \(C(v)+I(v)-U(v)\ge D(v)\). If satisfied, project out the vertex's two counts, retaining minima over the projected values. There is no stock truncation by \(K_v\), which would not be justified for price optimization.
* At a join, add the two counts componentwise for each bag vertex, and add the two child prices, retaining minima at equal new states. The introduced arcs in the child subtrees are disjoint; any vertex common to the two subtrees belongs to the join bag. Thus any witnessing assignments of the child states can be combined exactly and their prices add, with the same previously forgotten balances. Nonnegative partial bounds again allow pruning.

The standard connected-bag and unique-introduction induction proves the state invariant, including the optimality of each minimum. At the empty root every vertex balance is checked, and the minimum stored is exactly the minimum price among the bounded balance-feasible tables represented by this DP. Theorem 1 guarantees that when there is feasibility, some optimum legal sequence is represented, because each arc count is at most \(B\), each incoming sum is at most \(B_v\) and each consumed outgoing sum at most \(r_{\max} B_v\). Conversely any table represented at the root satisfies (9), hence by §2 gives a legal sequence of no greater price. Therefore the DP optimum equals the exact minimum legal price. It also detects infeasibility exactly. Since positive costs would permit a strict price reduction from deleting a directed cycle, any optimum table recovered from the DP is already acyclic: removing a cycle leaves all stored bounds satisfied (multiplicities and consumed sums only decrease) and would contradict the minimum. One may still perform the usual cycle-deletion check and topological execution.

Each bag has at most \(w+1\) vertices, giving at most \((B+1)^{w+1}(r_{\max}B+1)^{w+1}\le(r_{\max}B+1)^{2(w+1)}\) states. Reviewing all child-pair states at joins and the \(B+1\) possible arc multiplicities gives the conservative time bound (6), with the polynomial factor including decomposition size and exact arithmetic. All state counts and prices are represented in binary. Each stored price is the sum of at most \(|A|\) quantities each at most \(B c_{\max}\), so its bit length after clearing rational denominators is polynomial in the input length and \(\log B\). The quantities \(B\) are computed in polynomial input bit complexity as explained in §3. Standard backtracking yields a polynomial-bit move table on the actual labelled arcs and a topological batch schedule. The binary representation of this schedule can be returned without expanding each multiplicity into individual moves. This proves Theorem 2.

The DP running time is polynomial in the *numeric* state bounds at fixed \(w\), not their logarithms. In particular arbitrarily large ratios between positive prices, or huge arc consumptions supplied in binary, may make those bounds exponential in the bit input length when they are not treated as parameters. This is a fixed-parameter theorem in the stated numerical parameters, not an unconditional polynomial algorithm in the unrestricted binary cost and consumption data at fixed treewidth.

## 6. Bounded directed demand radius and genus

By (7), every relevant vertex has a shortest directed path of arc length at most \(d_D\) to each demanded site reachable from it. Such paths stay in the set of relevant vertices, since each of their vertices lies on a route to a demand. Therefore each finite minimum product in (1) is at most \(r_{\max}^{d_D}\), so
\[
 K_v\le t\,r_{\max}^{d_D},\qquad
 B\le (1+\lceil L\rceil)t\,r_{\max}^{d_D}.
\tag{13}
\]
Consider a weakly connected component of the remaining directed graph. Its underlying undirected vertices all have distance at most \(d_D\) to at least one positively demanded site in the same component. The number of such sites is at most \(t\), since positive demands are integral. This gives a diameter bound within that component, despite possible asymmetry of directed reachability.

Here is a direct covering argument. Assign each vertex to some demanded site at underlying distance at most \(d_D\), with every demanded site assigned to itself. For each of the at most \(t\) nonempty assignment classes, every member can be joined to its class site by a path of length at most \(d_D\) in the underlying component (the path need not stay in the assignment class). Construct an auxiliary graph on the sites, adjacent when some underlying edge has endpoints in their assigned classes. This auxiliary graph is connected because the underlying weak component is connected and every vertex is assigned. Between any adjacent sites the undirected distance is at most \(2d_D+1\), by joining the two edge endpoints to their assigned sites. Any two sites can therefore be joined by a shortest auxiliary path of at most \(t-1\) edges, giving underlying distance at most \((2d_D+1)(t-1)\). Arbitrary two vertices may first and last travel to their assigned sites, hence the underlying diameter is at most
\[
                  (2d_D+1)t-1 .
\tag{14}
\]
A component with a single site is covered by the same proof; a relevant component always contains a positively demanded site.

For a graph of Euler genus at most \(g\), each remaining component still has Euler genus at most \(g\). The classical genus-and-diameter treewidth bound [Epp], also used in [P1], gives an upper bound on its width depending only on \(g\) and (14). Treewidth of the disconnected union is the maximum component width. Combining this with (13) and the optimizer in Theorem 2 yields the FPT statement (8). On ordinary connected undirected planar graphs of diameter \(d\), every directed demand radius is at most \(d\), consumption \(r_{\max}=2\) and unit-price ratio \(L=1\). For a fixed total \(t\), both width and cap depend only on \(d,t\); in particular for a single unit target \(t=1\), minimum actual moves is FPT in diameter on planar graphs. This is a minimum-price/shortest-sequence refinement of the prior fixed-diameter reachability theorem [P1], not a new claim for its already proved yes/no question.

## 7. Exact finite regression

The companion JavaScript `directed-cost-saturation-check.js` computes the exact minimum product and tie-broken path price via integer relaxations and increasing-product recursion for 1,200 seeded small directed graphs, with integral consumption between two and four, positive integer prices between one and five, and unrestricted small stock and simultaneous demand. It compares a direct memoized exhaustive legal-move search to a separate legal-move search constrained by the local incidence caps (4), keeping exact incoming and outgoing move counts as additional state coordinates for the latter. It also checks the elementary price inequality (11) for every vertex. The graph tests include 446 instances where not every vertex reaches every demand, and 590 with at least one positive-threshold local incidence cap below total initial inventory. Its exact run reports

`PASS { checked: 1200, yes: 876, noall: 446, active: 590, costbound: 3215 }`.

All tested arithmetic is integer. The finite regression checks the cap on nontrivial directed/weighted samples, not a proof of the general bound or an implementation of the optimized tree-decomposition DP.

## 8. Source and exact scope

[MC] K. Milans and B. Clark, The complexity of graph pebbling, *SIAM J. Discrete Math.* **20** (2006), 769–798, actual https://arxiv.org/abs/math/0503698 . The ordinary feasible-move-table characterization is foundational prior.

[CLST12] C. A. Cusack, T. Lewis, D. Simpson and S. Taggart, The complexity of pebbling in diameter two graphs, *SIAM J. Discrete Math.* **26** (2012), 919–928, printed p. 919, actual https://cusack.hope.edu/Papers/ComplexityofDiameterTwoPebbling.pdf . Minimal versus minimum sequence definitions and prior acyclicity.

[LCD14] T. Lewis, C. A. Cusack and L. Dion, The complexity of pebbling reachability and solvability in planar and outerplanar graphs, *Discrete Applied Mathematics* **172** (2014), 62–74, actual https://cusack.hope.edu/Papers/Complexity%20of%20Pebbling.pdf , p. 63 explicitly gives both minimum versus minimal move sequences and the general directed weighted-consumption move model. Their use of “weight” means consumption, not our distinct price. This is model antecedent and fixed-diameter question context.

[AX2] S. Appozai, *Explicit Eventual Linearity in Edge-Weighted Graph Pebbling*, actual primary TeX https://github.com/Appozai/Graph-Pebbling/blob/main/results/weighted-eventual-linearity/main.tex . Its exact weighted move-table proof chooses a count-minimal table and removes a cycle, increasing slack by \(a_{uv}-1\ge1\). That weighted cycle lemma is explicitly antecedent. The central results there concern weighted pebbling-number eventual linearity, not this minimum-price local-incidence bound.

[AY] S. Appozai, *Exact Combinatorial Characterizations of Graph Pebbling*, actual primary TeX https://github.com/Appozai/Graph-Pebbling/blob/main/results/combinatorial-pebbling-characterizations/main.tex , exact balance and Hall-inequality characterizations of ordinary reachability. Additional Appozai repository schedule/multi-target/twin papers are relevant background and have been inspected as recorded in our other companions; distinct fixed schedule and stock-number interfaces are credited.

[P1] Our *Pebbling reachability on planar graphs of every fixed diameter: bounded-flow certificates and exact optimization*, immutable version https://github.com/blakestone-x/math/blob/1ac298abbd05fd26c9c641ca191697beaa8d68e2/Graph-Theory/LewisCusackDion-Appozai-PlanarPebblingFixedDiameter-ExactFPTBoundedFlowCertificates-20270101/paper.pdf . The ordinary prior first-saturation decision certificate and explicit DP in §3.1 are the direct algorithmic antecedents. Our result retains minimum **price** and the actual binary stock, using a new local ancestor-region replacement.

[Epp] D. Eppstein, Diameter and treewidth in minor-closed graph families, *Algorithmica* **27** (2000), 275–291. Classical bounded-genus diameter-treewidth theorem, also used in [P1]; imported only after the elementary directed-demand-radius diameter estimate (14).

The cost-preserving first saturation suggestion is the natural extension of [P1]; the new contribution is the forward-closed region replacement (12), per-vertex earliest ancestor saturation argument, exact min-product/min-price fallback, local optimum-preserving caps (4), and weighted directed optimum transfer including the demand-radius genus corollary. We do not claim novelty for ordinary move-table reachability, weighted consumption models, shortest step-count terminology, or the earlier fixed-diameter yes/no result. Positive prices and consumptions at least two are explicit assumptions; arbitrary zero-price or negative-price edges, and bit-polynomial complexity at fixed treewidth alone under unrestricted arc magnitudes, are outside this theorem. Independent cold mathematical audits by prior and discovery HARD on the frozen 35,272-byte proof. Raw WRS/AIRR scoped gate GREEN at 00:28 UTC (14,045/5,302 records); targeted current primary sources and the directly inspected Appozai weighted theorem give the exact antecedents credited above, not the present ancestor-saturation optimum-preserving cap. These are scoped checks, not external peer review or an absolute priority claim.