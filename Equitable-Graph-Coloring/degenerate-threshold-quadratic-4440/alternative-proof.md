# Quadratic order is necessary and sufficient in Cranston–Mahmoud Question 4

Dec22. Daniel W. Cranston and Reem Mahmoud, "Equitably Coloring Planar and Outerplanar Graphs", arXiv:2509.16123v3 (revision Dec21 2026), https://arxiv.org/html/2509.16123v3, state the d-Degenerate Theorem at lines 81–83 for s≥(2d+5)3^(d−1). For d≥3, let G have n vertices and let w_0,...,w_(d−1) be d vertices of largest degree (ties arbitrary). Assume there are disjoint independent sets I_0,...,I_(d−1) of sizes floor((n+j)/s), j=0,...,d−1, covering all these w_i in their union. Their theorem concludes G has an equitable proper s-coloring. Question 4 at lines 128–130 asks whether the exponential threshold can be replaced by a polynomial f(d), perhaps even linear.

We answer this full order-of-growth question: the polynomial possibility holds but the linear possibility is false. Targeted primary searches Dec22 found the question in latest version and older KNP degree-controlled coloring results below, but no previous polynomial-threshold answer or matching quadratic lower obstruction. Novelty/priority provisional.

## Theorem

For every integer d≥3 let f_*(d) denote the least integer threshold s0 such that the exact d-Degenerate Theorem hypothesis always implies an equitable proper s-coloring whenever integer s≥s0. Then
floor((d+2)^2/4) ≤ f_*(d) ≤ 32d²+49d.
In particular f_*(d)=Θ(d²), and no subquadratic threshold (including linear) works. The proof supplies infinite counterexample families at s=floor((d+2)^2/4)−1 and a uniform quadratic upper theorem.

## 1. Upper theorem

We invoke an earlier primary theorem, rather than reprove their more elaborate equitable-coloring algorithm: A. V. Kostochka, K. Nakprasit, S. V. Pemmaraju, "On Equitable Coloring of d-Degenerate Graphs", SIAM J. Discrete Math. 19(1) (2005), 83–95, DOI 10.1137/S0895480103436505, Theorem 5, p.90, primary author-hosted PDF https://kostochk.web.illinois.edu/docs/2008/sidma05np.pdf. For n'≥1 and d≥1, each n'-vertex d-degenerate graph of maximum degree at most Δ admits an equitable proper integer k-coloring if
k ≥ max{62d, 31d n'/(n'−Δ+1)}.
This theorem is exactly the required low-degree-completion ingredient. All parameters in the application below are checked.

Fix s≥32d²+49d. If n≤s, give each vertex its own color and leave the other classes empty, an equitable proper s-coloring. Otherwise n>s≥(d+1)(2d+3).

Remove the prescribed d independent sets from G and call the remaining induced graph H. Let n'=|H|. The lengths floor((n+j)/s), j=0,...,s−1, form a nondecreasing sequence summing to n, so the d smallest sum to at most dn/s. Thus n'≥(1−d/s)n>0. Also H is d-degenerate.

We use the preliminary degree bound from Cranston–Mahmoud's proof (v3 lines 111–113), reproved here. For any vertex v∈H, its degree in H is at most its degree in G, which is at most the degree in G of every one of the prescribed top d vertices. If Δ(H)≥(2d+1)n/(2d+3), choose max-degree v∈H; the d+1 vertices w_0,...,w_(d−1),v are distinct because H excludes all w_i. Their summed G-degrees would be at least
(d+1)(2d+1)n/(2d+3) = (d+1/(2d+3))n.
Each vertex in G accounts for at most d of these incidence counts unless it is adjacent to all d+1; consequently at least n/(2d+3)≥d+1 vertices are common neighbors of the d+1 distinguished vertices. A common neighbor is not itself distinguished (simple graph). This gives K_(d+1,d+1) as a subgraph, which has minimum degree d+1, impossible in a d-degenerate graph. Thus Δ(H)<(2d+1)n/(2d+3).

Write k=s−d and β=2/(2d+3)−d/s. Then
n'−Δ(H)+1 ≥ n β
and n'≤n. The chosen s gives k≥16d(2d+3), so β positive because
kβ = 2k/(2d+3)−d+d²/s ≥ 32d−d =31d.
Also k≥62d. Therefore
k ≥31d/β ≥31d n'/(n'−Δ(H)+1).
All KNP Theorem 5 preconditions now hold, providing an equitable proper k-coloring of H.

The prescribed d sets form the d smallest class sizes of a putative equitable s-coloring. The other s−d sizes in that same size multiset differ by at most one and sum to n', so they coincide as a multiset with the sizes of the equitable k-coloring just obtained. Assign d distinct new colors to the removed independent sets and k other colors to H. The whole coloring is proper and equitable with s colors. This proves f_*(d)≤32d²+49d.

## 2. Quadratic obstruction construction

Fix d≥3, put r=floor(d/2), A=r+1, B=d+1−r. Then A+B=d+2, AB=floor((d+2)^2/4), r≥1, B≥3. Set s=AB−1. We construct d-degenerate counterexamples for arbitrarily large n.

Begin with a clique of d+1 hubs c,h_1,...,h_d. Choose arbitrarily large positive integer a divisible by d(r+1) binom(d,r). Add a ordinary vertices in disjoint cliques of size r+1, with the following distribution: for each r-element subset R of [d], use exactly a/[(r+1)binom(d,r)] such cliques. Join every vertex of such a clique to all h_i with i notin R and to no other hub (in particular not c). No edges between distinct added cliques.

For each i∈[d], add an independent group Y_i of b=(d−r)a/d−1 vertices, each joined to every hub except h_i. These groups have no edges to one another or to any of the added cliques. Then the graph has
n=d+1+a+db=(d+1−r)a+1=Ba+1.
It is d-degenerate: each ordinary clique vertex has r internal neighbors and d−r hub neighbors, total exactly d; each Y_i vertex has d hub neighbors. Remove all ordinary vertices first in any order, then the remaining K_(d+1), whose degeneracy is d. Large a ensures b>0.

The vertex c has G-degree d+db; by equal subset distribution each h_i has G-degree d+(d−1)b+(d−r)a/d=d+db+1. All other degrees d. Thus the d largest-degree vertices are precisely h_1,...,h_d, independent of tie-breaking.

Their required independent sets can be chosen disjointly: for each j=0,...,d−1 take I_j containing h_(j+1) with exactly floor((n+j)/s)−1 vertices chosen from Y_(j+1). Those vertices are independent and nonadjacent to their omitted hub. They suffice for all large a since
lim b/n=(d−r)/(dB)>1/s.
For strict inequality, (AB−1)(d−r)−dB = B r(B−2)−(B−1) ≥ B−(B−1)=1, as r≥1, B≥3. Thus every prescribed independent-set size possible for sufficiently large a. Different sets use disjoint hubs and distinct Y groups, and cover every top-degree vertex.

But every independent set containing c avoids all other hubs and all Y_i. It can include exactly at most one vertex from each ordinary clique, and can choose one from each because there are no edges across cliques. Hence α_c=1+a/A. Since n/s=(Ba+1)/(AB−1), its difference from a/A grows linearly:
n/s−a/A = a/[A(AB−1)] + 1/(AB−1).
For all sufficiently large divisible a this is at least 2, giving floor(n/s)≥a/A+2>α_c. The color class containing c in any equitable s-coloring must be an independent set of size at least floor(n/s), contradiction. Therefore the exact hypothesis is insufficient at s=AB−1 for every d≥3, and f_*(d)≥AB as claimed.

## 3. Significance and scope

This supplies both sides of the explicit polynomial-versus-linear Question 4: an earlier KNP theorem converts the source's initial degree-count argument to O(d²) with no iterative peeling, while new symmetric hub/clique examples force Ω(d²), even with uniquely determined top-degree subset and explicit independent sets. It is a complete asymptotic-order answer, not the exact optimal integer threshold. The proof does not require the planar threshold conjecture or solve the separate outerplanar conjecture; independent results in those settings remain distinct. KNP supplies the substantial classical coloring result, and all new reduction arithmetic and construction provided above. Independent internal cold audits passed. The sharpened sections supersede the initial constants.


## 4. Stronger lower bound (independently developed by independent researcher)

This supersedes the lower constant in §2: f_*(d)≥binom(d+2,2). The upper bound and order conclusion remain unchanged.

Fix d≥3, put C=binom(d+2,2), s=C−1. For arbitrarily large even k, start with clique c,h_1,...,h_d of hubs. Add k disjoint blocks, each a complete graph K_(d+1) on vertices x_0,...,x_d. For each odd-numbered block select any ordering h_1,...,h_d of the d other hubs, say the displayed order, and for the following even block use its reverse. Within that block, join x_j to exactly the first j hubs in its ordering (j=0,...,d). No x_j adjacent to c. There are no edges across blocks. For each i add independent group Y_i of b=k(d+1)/2−1 vertices, each joined to every hub except h_i; these groups have no other edges.

The graph is d-degenerate. Remove all Y_i (degree d). Within each block remove x_0,x_1,...,x_d in order: at removal x_j has d−j remaining block neighbors and j hub neighbors, exactly d. Finish with the K_(d+1) hubs. Order
n=d+1+k(d+1)+d b = k C+1.
In a pair of reverse-order blocks, a hub at position r in first ordering has d−r+1 neighbors in first block and r neighbors in second, sum d+1. Thus every h_i has exactly k(d+1)/2=b+1 block neighbors. Its degree is d+(d−1)b+(b+1)=d+db+1, while c has d+db. Ordinary Y_i vertices degree d, block x_j total degree d+j≤2d. For large k the d highest-degree vertices are precisely the h_i.

Select independent I_j with h_(j+1) and floor((n+j)/s)−1 members of Y_(j+1), j=0,...,d−1. Distinct groups assure disjointness; enough capacity follows from b/n→1/(d+2)>1/(C−1), since d≥3. Thus exact hypothesis holds. But every independent set containing c has size at most k+1 (and this is attained), because all other hubs and all Y_i forbidden by adjacency and only one vertex per K_(d+1) block. As n/s=(kC+1)/(C−1)=k+(k+1)/(C−1), floor(n/s)≥k+2 for all k≥2(C−1)−1, contrary to requisite c color class size. Hence at s=C−1 there are arbitrarily large counterexamples. With the upper theorem in §1, the strongest combined conclusion is
binom(d+2,2) ≤ f_*(d) ≤ 32d²+49d,
settling Question 4 at sharp quadratic growth order, and ruling out all subquadratic thresholds.

This independent lower construction audit: each block deletion degree d, balanced reverse permutation incidence exact, hub/fan sizes and ordinary-degree comparison correct, class containing c exact independence bound. No claim exact threshold. 


## 5. Strengthened upper bound after independent audit

ST cold audit passed the original upper theorem and supplied a sharper exact incidence count; the following improves f_*(d)≤32d²+33d. It does not change the order conclusion.

For W={w_0,...,w_(d−1),v} of size d+1 as in §1, at most d vertices outside W are adjacent to every member of W (otherwise K_(d+1,d+1)). The internal incidence contribution to Σ_(w∈W)deg_G(w) is at most d(d+1). The outside contribution is at most d(n−d−1)+d, since each outside vertex contributes at most d except at most d vertices contributing d+1. Therefore
(d+1)Δ(H) ≤ Σ_(w∈W)deg_G(w) ≤ d n+d,
so Δ(H)≤(dn+d)/(d+1).
As before n'≥n(1−d/s), hence n'−Δ(H)+1≥nβ+1/(d+1), β=1/(d+1)−d/s. Now choose s≥32d(d+1)+d. Then k=s−d≥32d(d+1)≥62d and
kβ=k/(d+1)−d+d²/s≥31d.
This is exactly the same KNP Theorem5 check k≥31d/β≥31d n'/(n'−Δ(H)+1), and the class-size concatenation remains identical. Therefore strongest combined bounds are
**binom(d+2,2) ≤ f_*(d) ≤ 32d²+33d for every d≥3.**
Both ingredients were independently checked. Earlier upper and lower constants are superseded by §§4–5, no other mathematical changes.
