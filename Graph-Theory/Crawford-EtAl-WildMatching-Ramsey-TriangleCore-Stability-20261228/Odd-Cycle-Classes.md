# Wild-matching Ramsey numbers: all short odd-cycle classes and superexponential growth for every nonbipartite graph

Candidate companion to triangle-core Conjecture 2.2 result. Same program, no extra named solve count. Independent cold audit required.

## Source and exact prior

Crawford–Dawkins–Heath–Henderschedt–Schwieder, *Wild-matching Ramsey numbers*, arXiv:2612.40025v1, https://arxiv.org/pdf/2612.40025, §2 Conjecture2.2 and Theorem2.5. Source conjectures log-scale stability for fixed connected graphs excluding short paths; proves polynomial-growth case. It also obtains linear lower bound for every connected graph not a subgraph of P4 (Lemma2.1). Our conclusions address a natural family-version of stability and show no collapse to merely exponential growth for any nonbipartite graph. Individual longer odd-cycle stability remains open here.

Essential prior: Raphael Steiner, *Locally bipartite subgraphs via multicolor Ramsey numbers*, arXiv:2608.02522v2, 7 September 2026, https://arxiv.org/pdf/2608.02522, Theorem1.7, physical p4. For p fixed and O_p={C3,C5,…,C_{2p+1}}, proves the lower bound

R_k(O_p) ≥ (log^{(p−1)} k)^{k/3−o(k)},

with log^{(0)} k=k, repeated natural logarithm for higher index. Direct latest abstract and PDF checked. The earlier arXiv:2608.02537v1 was withdrawn in September 2026 because its proof is superseded and included in 2608.02522v2; do not cite the withdrawn version as current. Steiner explicitly builds upon OpenAI's preceding triangle Ramsey superexponential theorem. These deep classical-Ramsey lower bounds are prior, not reproved. Our new ingredient is an exact one-extra-color wildcard matching transfer. Direct source/title and indexed specialist searches found no matching wild class transfer; live repo search wild matching odd cycle Steiner Crawford returned zero. Priority provisional.

## Theorem

For any integer p≥1, define R_k(O_p) to be the least n forcing a monochromatic copy of at least one cycle in O_p in every ordinary k-edge-coloring of K_n. Define R^M_k(O_p) analogously, but with an arbitrary maximum matching wild, so monochromatic means every cycle edge has its one designated color or wild.

For all k≥2,

2(R_{k−1}(O_p)−1)+1 ≤ R^M_k(O_p) ≤ R_k(O_p)
≤ k(R_{k−1}(O_p)−1)+2.                                     (1)

In particular R^M_k(O_p)=R_k(O_p)^(1+o(1)), with log difference O(log k). For every fixed nonbipartite graph G, let 2p+1 be the length of any odd cycle in G (taking its shortest is strongest). Then

r_M(G;k) ≥ 2(R_{k−1}(O_p)−1)+1
         ≥ (log^{(p−1)} k)^{k/3−o(k)}.                      (2)

Thus r_M(G;k) grows superexponentially in k for every fixed nonbipartite G, connected or not: for every fixed c>1, r_M(G;k)/c^k→∞. This is a qualitative all-nonbipartite growth result and exact inherited iterated-log lower exponent; it is not an asymptotic equality with the individual r(G;k). For any fixed bipartite graph, ordinary Ramsey upper bounds from the Kővári–Sós–Turán theorem give polynomial growth; wildcard numbers no larger. Thus, combining source and classical results, for connected G with at least one edge, the small paths P2,P3,P4 have bounded wild numbers, other bipartite G have growth bounded above by a polynomial and below by a positive linear function, and all nonbipartite G have superexponential lower growth. No assertion of a precise exponent for all bipartite graphs.

## Proof

Let m=R_{k−1}(O_p)−1. Take a (k−1)-coloring ψ of K_m with no monochromatic odd cycle of length at most 2p+1. Make two layers x^0 and x^1 of each vertex x. Inside each layer use ψ. Color all edges crossing the layers except the twin edges x^0x^1 in the new color k, and mark all twin edges wild. The wild set is a perfect matching, hence a maximum matching, on 2m vertices.

In the graph consisting of color k plus wild edges there are only cross-layer edges, so it is bipartite, with no odd cycle. Now consider any old color c. Suppose its colored edges together with wild edges contain a simple odd cycle of length l≤2p+1. All cross-layer edges in this graph are wild twin edges, hence the cycle crosses the layers an even number r of times. Project x^a↦x. Every wildcard edge collapses to an identical consecutive vertex; remove that zero-length step. Every remaining edge came from inside one layer and projects to an ordinary color-c edge between DISTINCT base vertices. This gives a closed walk of length l−r, positive and odd, at most l. The base graph is simple, so no remaining loop occurs (even if some projected vertices and edges repeat). Every positive odd closed walk in a loopless graph contains an odd simple cycle of length at most the walk length: recursively split at a repeated interior vertex into two shorter closed walks, one odd; if no interior repetition remains, the walk is a simple cycle. Length one cannot occur without a loop. Thus ψ contains a color-c odd cycle of length≤2p+1, contradiction. This proves the first lower inequality in (1); the same construction is G-free in every designated color because a G copy would contain its selected odd cycle. Host-order monotonicity holds as documented in the triangle-core parent: delete any vertex of even order or the unmatched vertex of odd order to retain maximum matching. So an avoiding coloring on 2m implies Ramsey number≥2m+1.

The middle inequality of (1) follows by assigning any ordinary color to each wildcard edge and invoking the ordinary class Ramsey property. For the final inequality, in any k-coloring avoiding the class, fix a vertex and group neighbors by their incident edge color c. Such a group contains no color-c edge, since that would form a monochromatic triangle, which belongs to O_p. Its induced coloring on the other k−1 colors therefore avoids O_p and has at most R_{k−1}(O_p)−1 vertices. Sum over k groups to get host order at most k(R_{k−1}(O_p)−1)+1. This reproduces the classical triangle recurrence for the class. Binary first-differing-bit coloring gives R_k(O_p)>2^k because each color graph is bipartite. Combining (1) proves logarithmic stability, with numerical ratio R_k/R^M_k≤k (indeed slightly sharper).

Finally Steiner's Theorem1.7 applied to k−1 implies (2), since for fixed p, log^{(p−1)}(k−1)/log^{(p−1)}k→1 and replacing k−1 by k changes the exponent by o(k) in the displayed asymptotic form. For fixed p the iterated logarithm tends to infinity, so the bound dominates c^k for every fixed c. For a fixed bipartite graph with bipartition sizes at most s,t, its avoiding color classes are K_{s,t}-free because G⊆K_{s,t}. Classical Kővári–Sós–Turán yields at most O_{s,t}(n^{2−1/s}+n) edges per color; summing gives ordinary Ramsey polynomial upper in k (one may take s≥2 by enlarging K_{s,t}). The Crawford et al. Lemma2.1 gives the linear lower for connected G not contained in P4, whereas P2,P3,P4 bounded cases are in their §2. This completes the qualitative classification without making the still-open individual odd-cycle equality claim.

No formal proof-assistant verification or external review; no public edits.
