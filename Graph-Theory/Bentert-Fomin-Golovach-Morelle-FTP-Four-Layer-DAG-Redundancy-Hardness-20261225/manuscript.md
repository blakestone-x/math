# Fault-Tolerant Path is W[1]-hard by redundancy even on four-layer DAGs

Private research candidate. Exact elementary specialization of the source authors' Biclique reduction; priority provisional and independent audit pending. This concerns abstract edge-labeled graph optimization only.

## Source question

Matthias Bentert, Fedor V. Fomin, Petr A. Golovach and Laure Morelle, *When does FTP become FPT?*, arXiv:2506.17008v1 (20 June 2025), §5 Conclusion, PDF p.11, lines 593–594 in the indexed full text
https://arxiv.org/pdf/2506.17008
asks whether Fault-Tolerant Path (FTP) on directed acyclic graphs, known to be in XP by redundancy k, is FPT or W[1]-hard. The authors' journal version is Theoretical Computer Science 1076 (2026), 115970, DOI 10.1016/j.tcs.2026.115970; its bibliographic record and abstract were verified, but the full publisher text was unavailable in the direct indexed lookup, so the exact open-question attribution here is to the arXiv v1 Conclusion.

Their Theorem 4 already proves W[1]-hardness in general graphs by reducing from Biclique and exploiting the cost of shared safe edges. In particular general-graph redundancy hardness is already known. Our argument is a simpler directed acyclic specialization of that same mechanism, giving the specific DAG answer with only four layers. We do not claim novelty of the general reduction idea or general-graph hardness. Conventional indexed searches found the original paper, but no exact matching DAG theorem; direct World Research State searches on December 25, 2026 returned zero results for exact arXiv identifier 2506.17008 and full-text query 'fault tolerant path fixed redundancy two' (common words 'fixed' and 'two' ignored). This is only a provisional priority screen.

## Definitions

Given an edge-weighted directed graph G=(V,E), edges partitioned into safe S and vulnerable U, two terminals s,t, redundancy k, and budget ℓ, FTP asks whether there is a chosen edge set K⊆E of total cost at most ℓ such that after deleting any subset F⊆K∩U of at most k vulnerable edges, G[K\F] still contains an s–t path. This is exactly the definition in the source. Safe edges are never deleted and their cost is paid only once, even if multiple paths use them. All edges below have unit cost.

Balanced Biclique takes a finite simple bipartite graph B=(A⊔C,E_B) and positive integer d, and asks whether there are subsets X⊆A,Y⊆C with |X|=|Y|=d and every possible edge between X and Y present. This problem is W[1]-hard by d. The source Theorem 4 cites its ETH lower bound: no f(d) n^{o(√d)} algorithm for arbitrary computable f (their reference 11). We may assume d≥2, since d=1 is polynomially decidable, and d≤min(|A|,|C|), handling the immediate no cases separately.

## Theorem

FTP parameterized by required redundancy k is W[1]-hard even on unweighted directed acyclic simple graphs whose vertices occupy four layers, all arcs run from one layer to the next, every s–t path has exactly three arcs, and only middle-layer arcs are vulnerable. The same holds for parameter k+ℓ. Under ETH there is no f(k)N^{o(k^{1/4})} time algorithm on this restricted class, where N is graph order. In conjunction with the prior DAG XP algorithm of Adjiashvili–Hommelsheim–Mühlenthaler–Schaudt (SWAT 2022, source reference 2), this answers the stated DAG choice in the W[1]-hard direction; it does not establish exact W[1] membership.

## Proof

From B form D with layers {s}, A, C, {t}. Add safe arcs s→a for every a∈A, and c→t for every c∈C. For every edge ac∈E_B add exactly one vulnerable arc a→c. No other arcs exist. Put weight 1 on every arc and set

k=d²−1,    ℓ=d²+2d.

The graph is simple, acyclic, and all paths from s to t are of length three. If B contains K_{d,d} on X,Y, take all d safe arcs from s to X, all d safe arcs from Y to t, and all d² vulnerable arcs from X to Y. The total cost is exactly ℓ. Deletion of at most k=d²−1 vulnerable arcs always leaves at least one surviving middle arc. Its two endpoint safe arcs are untouched, so there is still a three-arc directed s–t path. Thus D is a yes-instance.

Conversely suppose D has a feasible selected edge set K with |K|≤ℓ. Define X by the selected safe arcs s→a, and Y by the selected safe arcs c→t. A selected vulnerable arc a→c lies on a selected s–t path if and only if a∈X and c∈Y, since these are the only possible paths. Call the set of such middle arcs T. If |T|≤k, deleting exactly T would destroy every selected s–t path, contradicting feasibility. Therefore |T|≥d². The budget must include the |X|+|Y| distinct safe arcs and at least these |T| middle arcs; even any other useless arcs only increase cost. Hence

|X|+|Y| ≤ ℓ−|T| ≤ 2d,
d² ≤ |T| ≤ |X||Y| ≤ ((|X|+|Y|)/2)² ≤ d².

All inequalities are equalities. In particular |X|=|Y|=d and T consists of all d² arcs between X and Y. By construction these correspond to edges of B, so X,Y form a balanced biclique. This establishes equivalence, with no reliance upon alternative undirected routes or a minimum-cost-flow relaxation.

The construction is polynomial in graph size, and k=d²−1, ℓ=d²+2d are functions of d. Thus W[1]-hardness transfers to either k or the pair (k,ℓ), equivalently their sum. If an f(k)N^{o(k^{1/4})} algorithm existed, it would solve Biclique in f(d²−1)(|A|+|C|+2)^{o((d²−1)^{1/4})} = f'(d)n^{o(√d)}, contrary to the cited ETH lower bound. The equality of exponents is asymptotic as d grows.

If desired one can remove every isolated vertex of B before construction, handling immediate no-instances. Then every remaining vertex lies on at least one s–t path, so D has unique source s and unique sink t as well. Those promises do not change the reduction.

## Exact scope and attribution

The source's Theorem 4 includes a long safe prefix and fallback paths to control the below-guarantee parameter b; those additions are unnecessary for the DAG redundancy question. The directed layer structure makes all middle arcs in usable paths exactly identifiable by their two safe endpoint arcs. Our proof is an explicit specialization of the source authors' mechanism, not an independent invention of their Biclique approach. The theorem concerns parameter k growing with the Biclique size; it makes no claim for fixed k=2 or for XP/para-NP-hardness on general directed graphs. We also make no claim about approximation ratios or deployment in a real physical network.
