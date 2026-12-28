# Global coalition graphs: complete no-isolate classification, even for clique-union hosts

Independently internally audited theorem, 28 December 2026; **not a first negative answer to the literal universality question.** Source Marcin Anholcer, Nazli Besharati, Doost Ali Mojdeh, Mohammad Reza Samadzadeh, *Global coalitions in graphs*, current arXiv:2509.15386v4 (25 Oct 2026), https://arxiv.org/pdf/2509.15386v4. Source §7 Problem 58 p.29 asks whether every graph is realizable as a global coalition graph. Definitions 1–2 pp.3–4 require every nonempty partition class to have a partner and no class individually globally dominating. Thus isolated vertices are impossible, already explicitly settled negatively by TrueTuring's public formal counterexample https://the-omega-institute.github.io/trureturing-mdbook/Problems/anholcer-2025-global-coalition-universality.html and https://the-omega-institute.github.io/trureturing-mdbook/Library/FiniteGeometry/anholcer2025globalcoalitions.html. We credit this as direct prior; do not count a first negative resolution. Ordinary (not global) coalition graph universality was proven by Haynes et al., *Coalition graphs* (2022), DOI 10.22049/CCO.2022.27916.1394, primary PDF https://comb-opt.azaruniv.ac.ir/article_14431_a7f093b82d7cfb1bf521fdf78f7dd886.pdf, Theorem 1 pp.426–428, including isolates by singleton dominating classes, not permitted in the global model. Their witness construction uses base complete graph with added vertices; Corollaries 1–2 make classes independent. Our stronger classification below has host a disjoint union of complete graphs, with exact minimal component/count characterization.

## Theorem

Let H be a finite nonempty simple graph. Then the following are equivalent:

(i) H is the global coalition graph GCG(G,π) of some finite host G of order at least two with a global coalition partition π.

(ii) H has no isolated vertices.

(iii) H is a global coalition graph even with a host G that is a disjoint union of at least two nonempty cliques, and with every partition class independent.

Moreover for every H with no isolated vertices, write n=|V(H)|≥2 and write K=the loopless complement of H. Define a vertex-and-edge clique cover of K to be a collection of nonempty cliques S_1,...,S_q in K whose union covers all vertices and such that every edge is contained in some S_j. Then the minimum possible number q of components of any disjoint-clique host realizing H is exactly the minimum size of a vertex-and-edge clique cover of K (equivalently the ordinary edge clique cover number of K plus the number of K's isolated vertices, with the usual edge-cover convention). The minimum possible order of such a host, without constraining its number of components, is exactly
```
min Σ_{j=1}^q (n−|S_j|),
```
over all its vertex-and-edge clique covers of K. More generally each achievable component-support design arises from such a cover, allowing empty missing sets for redundant components, and positive vertex multiplicities in each present label. These are exact finite combinatorial optimizations, not claims about polynomial-time optimization.

## Proof

(i) implies (ii) by definition: every actual block has a distinct partner in the same partition. In particular a host of order≥2 cannot give a zero-vertex global coalition graph, and singleton target is impossible. The literal source negative is not new (see TrueTuring above).

For (ii) implies (iii), one may take the following explicit clique cover of K: all singleton sets {i}, and all two-element nonedge sets {i,j} of H. Every element in this cover is a clique of K. More generally use any vertex-and-edge clique cover S_1,...,S_q of K. H contains an edge, so each S_j is a proper subset of V(H). A single clique cannot cover all vertices of K, since H has an edge; thus q≥2. For every index j create a host clique C_j with one vertex (j,i) for every i∈V(H)\S_j, with no edges between distinct host cliques. All C_j nonempty. Define the block A_i to consist of all (j,i) that occur. Every i has an H-neighbor i'; some S_j contains i' by vertex coverage, and cannot contain i, since S_j is independent in H. Hence A_i is nonempty. It is independent as it contains at most one vertex of each host clique. The A_i partition all host vertices.

In a disjoint union of q≥2 nonempty cliques, a set dominates G iff it intersects every component; any such set also dominates the complement (for any outside vertex choose a set member from a different component), so global domination is identical. Block A_i misses a component because i lies in some S_j. Thus no A_i globally dominates. For distinct i,i', their union meets every component iff no S_j includes both; by independence of each S_j in H and coverage of every edge of K, this is exactly the condition that {i,i'} is an edge of H. It follows that the coalition graph of this partition is H. Every block has a partner because H has no isolates. This proves all positive cases. The simple explicit singleton/nonedge cover uses at most n+binom(n,2) components and at most n(n−1)+(n−2)|E(K)| vertices; for n=2, H=K_2, take the two singleton missing sets and obtain two isolated host vertices, with two singleton blocks.

(iii) trivially implies (i), concluding the exact classification.

For the optimization converse, let G be any host which is a disjoint union of at least two nonempty cliques C_j and which realizes H via an actual partition A_i labeled by V(H). For each j define
```
S_j = {i : A_i∩C_j=∅}.
```
Because C_j is nonempty, S_j is proper. If it contains two labels i,i' adjacent in H, their block union would miss C_j, contradicting that they are partners, so S_j is independent in H (a clique in K). Each i occurs in at least one S_j because its block is not globally dominating. For each nonedge of H, the two corresponding blocks are not partners and both individually nonglobal; their union must therefore fail to meet some C_j, so the nonedge is covered by S_j. If a missing set is empty, drop it in the cover (the remaining sets still cover all vertices and edges), with a strict decrease in cost and count. Since H has an edge the remaining cover still has ≥2 sets. Thus each host yields a clique cover with no greater component count and with
```
|V(G)|=Σ_j |C_j| ≥Σ_j (n−|S_j|),
```
because each label outside S_j occurs at least once in C_j. The previous construction realizes equality for every nonempty clique cover, proving both minima. An edge clique cover already covers every non-isolated vertex of K; add exactly one singleton for each isolated vertex to get the vertex-and-edge cover size. The weighted order formula may favor a different cover; no conflation of the two objectives is made.

## Priority and scope

Direct current source v4 verified §7 rendered lines1594–1601, including its reference to ordinary universality and its claim that coalition graphs of radius≥3 hosts transfer. Our disjoint-clique host is a more specific class and the proof directly uses its complete-transversal structure. The cited ordinary coalition theorem uses complete base plus edge/nonedge witness vertices and allows dominating singleton classes for isolated targets; it does not state this exact global cluster-host classification or optimization. TrueTuring directly proves the impossibility of isolated targets, and this candidate must credit that prior negative answer, preserving v4 (Problem 58) and earlier version (Problem4) distinction as a single question. The new content is sufficiency of the no-isolate condition even on clique-union hosts, and exact component/order minimization within that class. No claim on smallest arbitrary host, connected hosts of bounded radius, self-coalition graphs, or general coalition-number complexity.

Current repo exact source arXiv ID and title code search zero before freeze; direct title/source/Problem58 and cluster-host query across current indexed archive found the above TrueTuring result and ordinary source, but no exact positive cluster-host classification. Provisional priority only, independent cold audit required; no external contact, announcement or acceptance claim.
