# Nearly optimal lifetime recourse on both sides of online bipartite matching

Blake Stone — January 1, 2027

## Abstract

After42 problem tcs-3 asks for a deterministic online cardinality matching algorithm under one-sided vertex arrivals and permanent rejection, achieving a $(1-\varepsilon)$ approximation with at most $O(1/\varepsilon)$ partner changes during the entire lifetime of every vertex on both sides. Its baseline is $O(1/\varepsilon^2)$, with a lower bound of order $1/\varepsilon$; existing rank-based algorithms give inverse-accuracy linear protection on the offline side only. We reduce the two-sided lifetime bound to $O(\varepsilon^{-1}\log(1/\varepsilon))$ while never dropping an accepted vertex and guaranteeing the approximation at every prefix. Assign geometrically increasing prices to each vertex's own accumulated partner changes, and take shortest augmenting paths in a directed weighted graph with a fixed cost threshold. The key invariant is monotonicity of shortest distances from every already revealed vertex to the unmatched offline set, even after orientation reversals and price increases. Disjoint augmenting paths and aggregate price accounting then bound the deficit. This closes the polynomial gap up to a logarithm, not the remaining linear-versus-logarithmic question.

## 1. Model and results

There is a fixed finite set $L$ of left vertices. Right vertices arrive one at a time with their complete incident edge lists. The algorithm starts unmatched, must accept and match a new right vertex at its arrival or reject it irreversibly, and may reassign already accepted vertices. After42 tcs-3 permits dropping accepted right vertices permanently, but our algorithm never does so. No edges among older vertices are added. A vertex's first transition from unmatched to matched is free. Each subsequent change of its partner, including changes involving the unmatched state, costs one unit of its own lifetime budget. Updates are atomic.

Let $G_t$ be the entire graph revealed by the first $t$ arrivals, including rejected right vertices, and let $\nu_t$ be its maximum matching size. As in the question, the guarantees concern deterministic adversarial arrival orders.

**Theorem 1.** For every integer $k\ge2$, there is a deterministic online algorithm such that at every prefix
\[
|M_t|\ge\frac{\nu_t}{1+1/k}\ge(1-1/k)\nu_t.
\tag{1}
\]
No previously accepted vertex is ever dropped. The number of paid changes of partner of each particular vertex on **either** side is at most
\[
B_k=1+\left\lfloor\frac{\log(8k)}{\log(1+1/(4k))}\right\rfloor.
\tag{2}
\]
Consequently, for every $0<\varepsilon<1/2$, choosing $k=\lceil1/\varepsilon\rceil$ gives the desired cardinality approximation with lifetime cap $O(\varepsilon^{-1}\log(1/\varepsilon))$, independently of graph size, number of arrivals or degree. The specified rational parameters give an exact-arithmetic algorithm whose per-arrival time is polynomial in the revealed graph size and $k$.

The endpoint cost convention is essential: this bound controls the number of changes to each arriving request itself, not merely how many times an offline resource is reassigned or the aggregate number of changes in one augmentation. First matches are free, as in the source.

## 2. Weighted shortest augmentation

Fix real $T>2$ and $\delta>0$. Later use $T=8k$, $\delta=1/(4k)$. Maintain each vertex's paid lifetime count $a(v)$, initially zero, including for each new arrival, and price
\[
w(v)=(1+\delta)^{a(v)}.
\tag{3}
\]
The alternating directed graph for the current matching has one arc for each revealed edge $\{l,r\}$: if unmatched orient it $r\to l$ with length $w(r)+w(l)$; if matched orient it $l\to r$ with length zero. Its target set consists of the unmatched left vertices, called free servers. Let $d(v)$ be the shortest directed distance to any free left vertex, with $+\infty$ if no such path exists. A free left vertex has distance zero. The length of a simple augmenting path starting at a free right vertex and ending at a free left vertex equals the sum of the prices of **every** vertex on it, each exactly once: its unmatched arcs partition its vertices into adjacent endpoint pairs.

On arrival of right vertex $r_*$, compute a shortest path from $r_*$ to any free left vertex before changing prices or orientations. If none exists or its length exceeds $T$, reject $r_*$ permanently. Otherwise choose a shortest such path, breaking ties deterministically and taking a simple path, and augment once along it. The two previously free endpoints become matched for the first time; all internal vertices remain matched but change partner exactly once. Multiply the price of each internal vertex by $1+\delta$ and leave both new endpoints at price one. Other prices do not change.

All previously rejected vertices are still kept in the revealed graph for computing and analysing distances. This does not allow them to be matched on future accepted paths. A free right vertex has no incoming arc in the alternating orientation, so it cannot occur internally on a directed augmenting path. Starting only at the new arrival guarantees that previously rejected vertices are never used. Every accepted right and every already matched left vertex retains a match thereafter. Nonnegative arc lengths ensure a shortest simple path exists when the new distance is finite.

The path-length test is an auxiliary price measure, not an additional real reassignment charge. In particular it includes the two new endpoints, which have price one but cost zero actual paid reassignment.

## 3. Monotonicity of all old shortest distances

The crucial invariant is:
\[
\text{after every arrival and update, no already revealed vertex's distance }d(v)
\text{ has decreased.}
\tag{4}
\]
First reveal a new right vertex without changing the matching. All its incident arcs are outgoing from the new vertex. No old vertex can reach it, so no old directed path to a free left vertex can use it. Every old price and the free left set are unchanged. Their distances stay exactly the same.

If the arrival is rejected, nothing further changes. Otherwise let $d$ denote the distances just before augmentation, including the new vertex. Every old arc $u\to v$ of length $c(u,v)$ satisfies the extended-real triangle inequality
\[
d(u)\le c(u,v)+d(v).
\tag{5}
\]
In particular an infinite-distance vertex has no arc to a finite-distance vertex. Every suffix of the chosen shortest path is itself a shortest path to the free left set. A cheaper suffix would produce a cheaper walk and hence, by deleting cycles, a cheaper simple path. Thus on every arc $u\to v$ of the chosen path both labels are finite and
\[
d(u)=c(u,v)+d(v).
\tag{6}
\]

Now reverse the path orientations and increase internal prices. For every unchanged directed arc, its length is unchanged or increased, so the old labels satisfy (5). There are two types of reversed arc.

- An old unmatched arc $r\to l$, of length $w(r)+w(l)>0$, becomes the matched arc $l\to r$ of length zero. By (6), $d(r)=w(r)+w(l)+d(l)\ge d(l)$. Thus $d(l)\le0+d(r)$ for the new arc.
- An old matched arc $l\to r$ of length zero becomes an unmatched arc $r\to l$ with new positive length $w'(r)+w'(l)$. By (6), $d(l)=d(r)$, which implies (5) for the new arc.

Consequently the old distance labels remain feasible lower-bound potentials on the new directed graph. Every left vertex still free after the update was free before it and has old label zero: an augmentation consumes a single free left vertex and creates no new one. For every finite directed path from any vertex $v$ to a remaining free vertex, the inequalities (5) give that the old $d(v)$ is at most the new path length. This remains valid with infinite labels: no path from an old infinite label to a finite one exists by the same arc inequalities, and all reversed arcs have finite endpoint labels. If no free left vertex remains, all new distances are infinite. Taking infima over paths proves (4).

This is a weighted extension of the standard shortest-augmentation invariant; ordinary unweighted distances are not being assumed monotone under arbitrary augmentations. Only shortest paths in the specified current price metric are selected.

## 4. Aggregate price and matching deficit

Let $m=|M_t|$ at any prefix and write
\[
S_t=\sum_{v\text{ matched at }t}w(v).
\tag{7}
\]
Each successful augmentation adds two newly matched vertices of price one to this sum and changes the prices of internal path vertices. The increase in their sum is exactly $\delta$ times their old total price. If the path has length $C\le T$, this internal total is $C-2\le T-2$ because both free endpoints have price one. No previously matched vertex is removed from the sum. Rejections leave it unchanged, and each successful augmentation increases $m$ by exactly one. Induction therefore gives
\[
S_t\le [2+\delta(T-2)]m.
\tag{8}
\]

Take a maximum matching $M_t^*$ of the entire revealed graph $G_t$, of size $\nu=\nu_t$. The symmetric difference $M_t\triangle M_t^*$ is a disjoint union of alternating cycles and paths. Every component in which $M_t^*$ has one more edge is an augmenting path for $M_t$, with both endpoints free under $M_t$. Because the graph is bipartite, one endpoint is a free right vertex and one is a free left vertex; it forms a directed path under our orientation when traversed from the right endpoint. Let $D$ count these components. The opposite excess components, if any, would be augmenting paths for the maximum matching $M_t^*$, so none exist. Hence $D=\nu-m$. One could also use only $D\ge\nu-m$, which does not require excluding the opposite excess components.

All free right vertices of the revealed graph were rejected at arrival, since accepted ones are never dropped. At arrival their distance to a free left vertex exceeded $T$ (or was infinite), and (4) ensures their current distances still exceed $T$. Each of the $D$ disjoint augmenting paths has length strictly greater than $T$, so the sum of prices of its internal vertices is greater than $T-2$. The endpoints have price one because no currently free vertex has ever been matched. All internal path vertices are currently matched. Since the paths are vertex-disjoint, their total internal price is at most $S_t$. Thus for $D>0$,
\[
(T-2)D<S_t\le[2+\delta(T-2)]m.
\tag{9}
\]
The resulting weak inequality also holds when $D=0$:
\[
\nu_t-m\le\left(\frac2{T-2}+\delta\right)m.
\tag{10}
\]
If $m=0$, (9) rules out a positive $D$ as well. Equivalently, a first arrival with any neighbor has a path of length two and is accepted.

For $k\ge2,\ T=8k,\ \delta=1/(4k)$,
\[
\frac2{8k-2}+\frac1{4k}\le\frac1k.
\tag{11}
\]
Indeed $2/(8k-2)\le3/(4k)$ reduces to $8k\le24k-6$, which holds. Equation (1) follows; $1/(1+1/k)\ge1-1/k$ by multiplication by the positive denominator.

The deficit is charged to the current total of both sides' prices on disjoint paths, not simply to the count of exhausted participants. This avoids the extra path-length factor in the elementary freeze-and-count argument.

## 5. Individual lifetime control and implementation

If a vertex incurs a paid change at a successful augmentation, it is internal to the chosen path. Its old price is at most the path's total length, which is at most $T$. If $j\ge1$ is the number of this paid change, its old price equals $(1+\delta)^{j-1}$. Thus
\[
(1+\delta)^{j-1}\le T,
\qquad
j\le1+\left\lfloor\frac{\log T}{\log(1+\delta)}\right\rfloor.
\tag{12}
\]
For a vertex never changed this is trivial. There are no unrecorded changes at rejected arrivals or matched-to-unmatched transitions, because the matching only grows by accepted augmentations. The argument applies identically to every vertex on both sides, proving (2). In fact $T-2$ could replace $T$ in (12), since the internal vertex price is bounded by the internal total; the stated bound is simpler.

For $k\ge2$, the inequality $\log(1+x)\ge x/(1+x)$ gives
\[
B_k\le1+(4k+1)\log(8k).
\tag{13}
\]
Equation (2) is the explicit integer cap. Choosing $k=\lceil1/\varepsilon\rceil$ proves the asymptotic assertion in Theorem 1.

For exact implementation, use integer counters and rational base $1+1/(4k)=(4k+1)/(4k)$. All exponents are bounded by $O(k\log k)$, so each price numerator and denominator has $O(k(\log k)^2)$ bits. All prices share the denominator $(4k)^{B_k}$ if desired. Shortest path lengths are sums over at most the total vertex count of such rational numbers, adding $O(\log |V(G_t)|)$ bits with a common denominator. Standard exact shortest-path algorithms for nonnegative rational lengths, run from the free set in the reversed alternating graph, compute the distances in polynomial time per arrival in graph size and $k$. Deterministic tie-breaking can use ordered vertex identifiers and a minimal edge-count secondary criterion to ensure a simple path. The algorithm does not need to know the ultimate number of arrivals or optimum size.

### Parameter-family formulation

The proof yields, for any fixed $T>2,\ \delta>0$, simultaneous prefix approximation
\[
|M_t|\ge\frac{\nu_t}{1+2/(T-2)+\delta}
\tag{14}
\]
with lifetime cap $1+\lfloor\log T/\log(1+\delta)\rfloor$. For prescribed large integer lifetime budget $B$, take for example $T=B/(2\log B)+2$ and $\delta=4\log B/B$. Then $1+\lfloor\log T/\log(1+\delta)\rfloor\le B$ for sufficiently large $B$. In fact $\log(1+\delta)\ge\delta/(1+\delta)$ and $(1+\delta)\log T\le2\log B$ for large $B$, so the bound is at most $1+B/2\le B$. If rational arithmetic is desired replace $\log B$ by the integer $\lceil\log_2 B\rceil$, preserving the same inequalities for sufficiently large $B$. Equation (14) gives a $1-O(\log B/B)$ approximation, the equivalent budget-versus-accuracy statement.

## 6. Exact source and scope

The source is After42, *Near-Optimal Matching with Lifetime Reassignment Limits*, question tcs-3, original ID online-algorithms-q10, expert-reviewed October 24, 2026, https://after42.org/questions.html . Its exact statement and discussion appear in the actual public dataset https://after42.org/data/questions_data.js under that ID, provenance source label q:lifetime. It explicitly requires simultaneous lifetime bounds on both sides, atomic updates, permanent rejection and no rematching after drops; its target is $C/\varepsilon$ for a universal constant. The source discussion gives the $\Omega(1/\varepsilon)$ deterministic lower bound (flexible vertex repeatedly displaced by single-neighbor arrivals) and elementary $O(1/\varepsilon^2)$ upper via short augmenting paths with frozen exhausted pairs. It explicitly distinguishes an existing $O(1/\varepsilon)$ lifetime protection result on the offline side only. We use exactly its model; the new result is a near-tight upper bound on both sides, not a proof or disproof of the remaining exact linear target.

Direct antecedents:

- D. Leniowski, *On Maintaining Online Bipartite Matchings with Augmentations*, §§3.1, 4.1–4.2, https://www.mimuw.edu.pl/media/uploads/doctorates/thesis-dariusz-leniowski.pdf . Rank/tier-controlled online augmentations with deterministic approximation and bounded offline-side rank, explicitly cited by the source. It does not charge the full lifetime history of arriving requests.
- Y. Shin, K. Kim, S. Lee, H.-C. An, *Online Graph Matching Problems with a Worst-Case Reassignment Budget*, arXiv:2003.05175, https://arxiv.org/pdf/2003.05175 . Per-arrival assignment budget and improved cardinality approximation; its unweighted shortest-path monotonicity (Lemma 11 and Theorem 1) is an antecedent of §3. The model does not impose the per-vertex lifetime requirement.
- *Deterministic online matching under short augmenting paths and restricted vertex reassignments*, arXiv:2609.19001, https://arxiv.org/abs/2609.19001 . September 2026 study of vertex-specific budgets with length-one or length-three augmentations, and exact competitive ratios in that restricted class. Its short fixed path model differs from our variable threshold.

Shortest distance labels as lower-bound potentials and exponential prices for accumulated use are classical techniques. Our specific combination supplies the stated simultaneous two-sided lifetime approximation; no first invention of either general technique is claimed. The preliminary priority search found no identical near-tight theorem: own repo searches for exact title/ID and matching recourse, raw WRS 14,045 and AIRR 5,021 cached entries for lifetime reassignments, and targeted historical/current searches for deterministic exact per-vertex lifetime recourse and exponential weighted augmentation returned only adjacent results. Further independent mathematical and source checks are required before publication.
