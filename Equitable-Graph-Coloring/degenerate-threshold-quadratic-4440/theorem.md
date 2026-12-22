# Quadratic order is necessary and sufficient in Cranston–Mahmoud Question 4

Dec22. Daniel W. Cranston and Reem Mahmoud, "Equitably Coloring Planar and Outerplanar Graphs", arXiv:2509.16123v3 (revision Dec21 2026), https://arxiv.org/html/2509.16123v3, state the d-Degenerate Theorem at lines 81–83 for s≥(2d+5)3^(d−1). For d≥3, let G have n vertices and let w_0,...,w_(d−1) be d vertices of largest degree (ties arbitrary). Assume there are disjoint independent sets I_0,...,I_(d−1) of sizes floor((n+j)/s), j=0,...,d−1, covering all these w_i in their union. Their theorem concludes G has an equitable proper s-coloring. Question 4 at lines 128–130 asks whether the exponential threshold can be replaced by a polynomial f(d), perhaps even linear.

We answer this full order-of-growth question: the polynomial possibility holds but the linear possibility is false. Targeted primary searches Dec22 found the question in latest version and older KNP degree-controlled coloring results below, but no previous polynomial-threshold answer or matching quadratic lower obstruction. Novelty/priority provisional.

## Theorem

For every integer d≥3 let f_*(d) denote the least integer threshold s0 such that the exact d-Degenerate Theorem hypothesis always implies an equitable proper s-coloring whenever integer s≥s0. Then
binom(d+2,2) ≤ f_*(d) ≤ 32d²+33d.
In particular f_*(d)=Θ(d²), and no subquadratic threshold (including linear) works. The proof supplies infinite counterexample families at s=binom(d+2,2)−1 and a uniform quadratic upper theorem.


## 1. Sharp quadratic lower bound

We prove f_*(d)≥binom(d+2,2).

Fix d≥3, put C=binom(d+2,2), s=C−1. For arbitrarily large even k, start with clique c,h_1,...,h_d of hubs. Add k disjoint blocks, each a complete graph K_(d+1) on vertices x_0,...,x_d. For each odd-numbered block select any ordering h_1,...,h_d of the d other hubs, say the displayed order, and for the following even block use its reverse. Within that block, join x_j to exactly the first j hubs in its ordering (j=0,...,d). No x_j adjacent to c. There are no edges across blocks. For each i add independent group Y_i of b=k(d+1)/2−1 vertices, each joined to every hub except h_i; these groups have no other edges.

The graph is d-degenerate. Remove all Y_i (degree d). Within each block remove x_0,x_1,...,x_d in order: at removal x_j has d−j remaining block neighbors and j hub neighbors, exactly d. Finish with the K_(d+1) hubs. Order
n=d+1+k(d+1)+d b = k C+1.
In a pair of reverse-order blocks, a hub at position r in first ordering has d−r+1 neighbors in first block and r neighbors in second, sum d+1. Thus every h_i has exactly k(d+1)/2=b+1 block neighbors. Its degree is d+(d−1)b+(b+1)=d+db+1, while c has d+db. Ordinary Y_i vertices degree d, block x_j total degree d+j≤2d. For large k the d highest-degree vertices are precisely the h_i.

Select independent I_j with h_(j+1) and floor((n+j)/s)−1 members of Y_(j+1), j=0,...,d−1. Distinct groups assure disjointness; enough capacity follows from b/n→1/(d+2)>1/(C−1), since d≥3. Thus exact hypothesis holds. But every independent set containing c has size at most k+1 (and this is attained), because all other hubs and all Y_i forbidden by adjacency and only one vertex per K_(d+1) block. As n/s=(kC+1)/(C−1)=k+(k+1)/(C−1), floor(n/s)≥k+2 for all k≥2(C−1)−1, contrary to requisite c color class size. Hence at s=C−1 there are arbitrarily large counterexamples. Combining with the upper theorem below settles the exact quadratic growth order, ruling out all subquadratic thresholds.

This independent lower construction audit: each block deletion degree d, balanced reverse permutation incidence exact, hub/fan sizes and ordinary-degree comparison correct, class containing c exact independence bound. No claim exact threshold. 


## 2. Quadratic upper bound

We prove f_*(d)≤32d²+33d using Kostochka–Nakprasit–Pemmaraju (2005), Theorem 5: a d-degenerate N-vertex graph of maximum degree Δ admits an equitable k-coloring when k≥max{62d, 31dN/(N−Δ+1)}. Primary source: https://kostochk.web.illinois.edu/docs/2008/sidma05np.pdf, p.90. If n≤s, use singleton and empty colors. Otherwise remove the d given independent sets from G to obtain H with n' vertices. Their sizes are the d smallest among the s sizes floor((n+j)/s), j=0,...,s−1, whose sum is n, so n'≥n(1−d/s). H remains d-degenerate and every vertex v of H has original degree ≤ that of every prescribed top-degree vertex.

For W={w_0,...,w_(d−1),v} of size d+1 where v is a maximum-degree vertex of H, at most d vertices outside W are adjacent to every member of W (otherwise K_(d+1,d+1)). The internal incidence contribution to Σ_(w∈W)deg_G(w) is at most d(d+1). The outside contribution is at most d(n−d−1)+d, since each outside vertex contributes at most d except at most d vertices contributing d+1. Therefore
(d+1)Δ(H) ≤ Σ_(w∈W)deg_G(w) ≤ d n+d,
so Δ(H)≤(dn+d)/(d+1).
Since n'≥n(1−d/s), hence n'−Δ(H)+1≥nβ+1/(d+1), β=1/(d+1)−d/s. Now choose s≥32d(d+1)+d. Then k=s−d≥32d(d+1)≥62d and
kβ=k/(d+1)−d+d²/s≥31d.
Thus the KNP Theorem 5 check is k≥31d/β≥31d n'/(n'−Δ(H)+1), and H admits the remaining equitable k-coloring. Its classes equal the remaining s−d sizes in the prescribed equitable size multiset, since those sizes differ by at most one and sum to n'. Give the removed d sets distinct new colors. The combined s-coloring is proper and equitable. Therefore strongest combined bounds are
**binom(d+2,2) ≤ f_*(d) ≤ 32d²+33d for every d≥3.**
Both ingredients received independent internal cold audits. This answers the polynomial and linear parts of Question 4: quadratic order is necessary and sufficient. Exact integer threshold and optimal constants remain open. External review and priority remain outstanding.
