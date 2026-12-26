# Weighted MaxCut above maximum spanning tree is W[1]-hard, even with a unique star optimum

**Internally independently audited negative answer to Khargeliia–Sagunov Open Question 4.** Two independent mathematical audits passed on the exact frozen 9,270-byte source SHA2454b138279ff34730ae41f8c225025c72b1b9ba2b94150bdbe6562448103c52. Priority provisional, no external peer review or formal complexity claim. No external communication.

## Source and scope

Sergei Khargeliia and Danil Sagunov, *Exploiting Spanning Trees for Directed Acyclicity*, ESA 2026, LIPIcs 388, article 118, DOI 10.4230/LIPIcs.ESA.2026.118, arXiv:2607.07705. Section 6, Open Question 4 asks whether weighted MaxCut above the maximum-spanning-tree bound is FPT in surplus k. See https://drops.dagstuhl.de/storage/00lipics/lipics-vol388-esa2026/html/LIPIcs.ESA.2026.118/LIPIcs.ESA.2026.118.html . The question concerns weighted undirected graphs with positive integer edge weights; this is not the paper's affirmative main result for directed Maximum Acyclic Subgraph above MaxST. The negative reduction applies even to its integer-weight setting, hence also to the discussed extension to rational weights at least one.

## Definitions and claim

For a finite connected undirected simple graph G with positive integer edge weights w, let C(G)=max_{A subset V(G)} sum_{e in δ_G(A)} w(e), and T(G)=max_{spanning trees T} sum_{e in T} w(e). The parameterized decision problem asks whether C(G)≥T(G)+k for integer k≥0.

Theorem. This problem is W[1]-hard parameterized by k, already on connected simple graphs whose unique maximum spanning tree is a spanning star and whose nonstar edges all have weight one. All weights can be bounded by |V(G)|, so unary encoding does not evade the reduction. In fact the surplus is exactly an arbitrary Independent Set optimum, and any cut of positive surplus constructs an independent set of cardinality at least that surplus in polynomial time. The classical decision problem is NP-complete. This excludes FPT unless FPT=W[1], rather than asserting an unconditional separation.

## Proof

Take a nonempty finite undirected simple graph H with Independent Set parameter k≥2. Instances with k≤1, empty graph, or k>|V(H)| are decidable immediately and may be replaced by fixed YES and NO instances of the target problem. This preprocessing does not affect W[1]-hardness. Adjoin a clique of three new vertices, every one adjacent to every old vertex; call the resulting join J=H∨K_3. Each old vertex gains three neighbors and every new vertex has degree |V(H)|+2≥3. Every independent set of J using any new vertex is a singleton. Consequently α(J)=α(H) for nonempty H. This explicitly supplies a parameter-preserving Independent Set reduction on min-degree-three simple graphs.

Construct G with V(G)=V(J)∪{r}, retaining every J edge at weight 1, and giving each new edge ri weight d_J(i)−1. These are integers at least 2 and at most |V(J)|−2. The edge set R={ri:i∈V(J)} forms a spanning star. If an arbitrary spanning tree T differs from R, it has the same number |V(J)| of edges, so t=|R\T|=|T\R|≥1. Every deleted star edge weighs at least 2 and every included nonstar edge weighs 1. Hence w(R)−w(T)≥t>0. R is the unique maximum spanning tree, with total w(R)=Σ_i(d_J(i)−1)=2|E(J)|−|V(J)|. Baseline cut {r} has weight w(R).

Every cut has the representation A={r}∪S after taking the complement if necessary, with S⊆V(J). Its crossing edges consist of star edges to V(J)\S and the original J edges δ_J(S). Thus
w(δ_G(A))−w(R)
= |δ_J(S)|−Σ_{i∈S}(d_J(i)−1)
= |S|−2|E(J[S])|.
The last equality is handshaking restricted to S: Σ_i∈S d_J(i)=2|E(J[S])|+|δ_J(S)|.

For any independent set I in J, choosing S=I yields surplus |I|, so C(G)−T(G)≥α(J). Conversely whenever S induces an edge, select one endpoint v, with induced degree d_{J[S]}(v)≥1. Deleting v changes |S|−2|E(J[S])| by 2d_{J[S]}(v)−1≥1, strictly increasing the surplus. Repeated deletion terminates in an independent I, since S shrinks each time, with |I|≥|S|−2|E(J[S])|. Thus C(G)−T(G)≤α(J), and indeed
C(G)−T(G)=α(J)=α(H).
For a cut of positive surplus, the produced I can contain a new universal vertex only when |I|=1, in which case replace it by an arbitrary original vertex (H nonempty). This yields an independent set in H of size at least the surplus. Equality holds for all nonempty H, not only yes-instances.

The mapping preserves k exactly on nontrivial instances. It is polynomial in |V(H)|+|E(H)| and in unary weight encoding. Independent Set is W[1]-complete parameterized by sought cardinality (equivalently Clique on the complement; standard parameterized complexity). Therefore weighted MaxCut above MaxST is W[1]-hard on the claimed restriction. NP-hardness follows from ordinary Independent Set; membership in NP holds because maximum spanning tree weight is deterministically polynomial-time computable and a cut certifies the inequality.

For trivial instances, fixed target instances can be chosen from this construction: H=K_1 with k=1 for YES and H=K_1 with k=2 for NO; the construction works regardless of k. Parameter value for these cases is bounded by 2. The nontrivial parameterized reduction is exact. End proof.

## Why the bound matters

Above-guarantee algorithms depend critically on the chosen guarantee. Weighted MaxCut above the Poljak–Turzík bound is a separate positive result and does not imply tractability above the maximum spanning tree: a star of sufficiently heavy edges can force the maximum spanning tree much higher than that guarantee. Ordinary unweighted MaxCut above the spanning-tree bound is likewise a distinct model and is not contradicted by this weighted construction. The obstruction is precisely that moving one vertex across the star cut pays a tailored degree-dependent price. A simultaneous move across adjacent positions loses two additional units, encoding Independent Set exactly. No claim of hardness on unit-weight graphs, or under constant-bounded weights, is made.

## Prior and reproducibility

Source itself and its Q4 were checked from official ESA 2026 full text on Dec 26 2026. The repository exact arXiv and DOI searches returned no matching result. Ordinary indexed searches for weighted MaxCut above maximum spanning tree W[1]-hard, maximum cut spanning tree parameterized Independent Set reduction, exact source and title found the source question and distinct guarantees but no exact resolution. Direct WRS title/text screening (12,635 versions) by separate prior lane found zero pages for eight relevant phrases including exact ESA article number, exact title, and variations of MaxCut maximum spanning tree hardness and parameterized complexity. Stopword caveat applies to queries with common words. Direct priority screening is provisional, does not establish novelty, and any subsequently identified exact prior should be credited.

The following exact Python checker enumerates every labeled simple graph H on 1 to 5 vertices (1+2+8+64+1024=1099 instances), constructs J and weighted G, enumerates all root-side subsets S, independently evaluates direct crossing-edge weight, and compares with independent-set optimum from all original H subsets. It deliberately computes direct cut weights instead of the gain formula. This is author-side sanity testing, not the proof or a cold audit.

```python
from itertools import combinations

graphs = cuts = 0
for n in range(1, 6):
    pairs = list(combinations(range(n), 2))
    for bits in range(1 << len(pairs)):
        E = [e for i,e in enumerate(pairs) if (bits >> i) & 1]
        alpha = max(s.bit_count() for s in range(1 << n)
                    if not any((s >> u)&1 and (s >> v)&1 for u,v in E))
        N = n+3
        J = E + [(u,v) for u,v in combinations(range(N),2) if v>=n]
        deg = [sum(i in e for e in J) for i in range(N)]
        R = [(N,i,deg[i]-1) for i in range(N)]
        assert min(w for _,_,w in R)>=2
        W = sum(w for _,_,w in R)
        G = [(u,v,1) for u,v in J]+R
        best = 0
        for s in range(1 << N):
            A = s | (1 << N)
            value = sum(w for u,v,w in G if ((A>>u)^(A>>v))&1)
            best = max(best,value-W)
            cuts += 1
        assert best==alpha
        graphs += 1
print(graphs,cuts)
```

Author-side independent JavaScript replay of the same exhaustive direct weighted-cut computation passed: 1,099 graphs and 270,928 cuts. The spanning tree equality and upper bound are proved independently of computer testing above.

Bibliographic credit: Khargeliia–Sagunov 2026 source as above; Marek Cygan et al., *Parameterized Algorithms*, Springer, 2015, standard W[1] hardness of Clique/Independent Set. No ETH claim needed.

## Formalization target

Finite simple edge sets on Fin n, S⊆Fin n. Define gain s=card(s)−2*internalEdges(s). Exact cut identity and deletion lemma (gain(s\{v})=gain(s)+2*inducedDegree(v)−1 for v∈s), then induction on cardinality gives gain(s)≤α(H). Show an independent optimum attains equality. Unique star maximum proof via equal-size edge set differences and per-edge weights ≥2 versus 1. Full W[1]-hardness meta-theory remains prose unless separately formalized. Lean receipt should clearly distinguish compiled computational/finite graph core from the source-question reduction and external complexity theorem.
