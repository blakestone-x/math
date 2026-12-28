# Bonnet Question 6: robust linear edge-edit hardness for every fixed clique factor

Internally audited theorem, 28 December 2026; two independent cold mathematical/source reviews and director reconstruction passed. Companion to independent same-session Q1 Hamiltonian result using related but separate packing reduction. No external submission. Exact linear order, not exact best coefficient. No per-vertex maximum degree edit Q5 claim.

## Source and prior status

Édouard Bonnet, *Answering Related Questions*, arXiv:2501.10633, final ESA 2026 LIPIcs 388, 73, DOI 10.4230/LIPIcs.ESA.2026.73, direct publisher full text https://drops.dagstuhl.de/storage/00lipics/lipics-vol388-esa2026/html/LIPIcs.ESA.2026.73/LIPIcs.ESA.2026.73.html . §1.3 lines201–209 defines TRIANGLE PARTITION for n divisible by 3, cites easy FP at total edge-edit radius 2n/3, and Question 6 asks its hardness radius under dist_e. Separate Q5 asks max-degree symmetric difference radius one; not addressed here. Source §1 lines69–79 total number of undirected edge additions/deletions, same labeled vertex set. Function output correct solution for nearby graph or binary answer depending on target specification; our robust promise works for either.

Current GitHub searches exact source and Sidestep Hamiltonian produced no matches earlier same session. WRS live library 13,646 works: exact 2501.10633 zero and "Sidestep" one result (He WRS-P005447 on distinct Dominating Set question, no triangle result). Luminary direct 802-paper archive https://research.luminaryoddities.org/all-research?q=sidestep zero. Indexed searches exact Bonnet source title and question across AIProofWatch, Hexagon, LTS, Diderot found no exact result; direct Diderot (330 records) negative, other indexed gates not exhaustive. Current direct primary gap theorem is acknowledged immediately. No unconditional global priority claim.

## Theorem

For every fixed integer h≥3, there exists an absolute-for-h constant c_h>0 for which it is NP-hard to distinguish finite simple undirected graphs G on N vertices (N a multiple of h) with:

YES: Every graph G' on the same labeled vertices within floor(c_h N) total edge edits of G possesses a partition into h-cliques (a K_h-factor).

NO: No graph G' at that distance possesses such a partition.

In particular Sidestep(Triangle Partition,dist_e,c_3 n) is NP-hard, and together with the author's existing FP upper 2n/3 the total edit radius has exact linear asymptotic order Θ(n) unless P=NP for exclusivity. Every fixed K_h-factor problem also has exact linear order (trivial FP upper by adding missing edges to arbitrary partition into h-cliques, ≤(h−1)N/2). It follows no o(n) edit budget can be a worst-case polynomial solver unless P=NP. The minimum linear coefficient is not determined.

## 1. Perfect-completeness packing gap input

Use Gupta–Lee–Li–Manurangsi–Włodarczyk, *Losing Treewidth by Separating Subsets*, SODA 2019 DOI10.1137/1.9781611975482.104, arXiv:1804.01366, direct https://arxiv.org/pdf/1804.01366 Lemma 27 pp19–20 (PDF pages20–21, extracted lines1219–1227). For some ε>0 it is NP-hard to distinguish a graph H_3 of maximum degree 4 with a triangle factor from one with maximum disjoint triangle count <(1−ε)m/3, m=|V(H_3)|. The lemma proof (pp20–22) uses bounded-degree Max1-in-3SAT perfect-completeness gap and van Rooij et al. cloud/fan gadgets; this is established cited prior, not new hardness of triangle packing. The hard graphs can be assumed m divisible by 3: the perfect-factor side requires it, and nondivisible inputs are immediate NO and can be replaced by fixed divisible NO examples, or decided without oracle. Finite small input sizes can be settled by exhaustive search. Choose 0<ε≤1 rational smaller than the fixed lemma gap once and for all.

For every fixed h≥3, lift this to a gap in h-clique packing as follows. Add h−3 disjoint independent classes of size m/3 each; join all pairs from different new classes and each new vertex to all of H_3. Call resulting graph H, on M=h m/3 vertices divisible by h. Any h-clique has at most one vertex from each new independent class, hence at least three original H_3 vertices, which yield a triangle. Disjoint h-cliques give disjoint original triangles, even if some contain more than three original vertices. Therefore in NO maximum h-clique packing size is <(1−ε)m/3=(1−ε)M/h. In YES extend each of the m/3 original triangles by exactly one vertex of every new class, using all vertices once. For h=3 this is just original input. Therefore every fixed h≥3 has a perfect factor vs uncovered fraction >ε NP-hard promise. This elementary lift includes no assertion about maximum degree when h>3.

## 2. Balanced reservoir construction and parameters

Let b=M, t=h floor(ε M/[4h(h−1)]), r=(h−1)b+t. Add disjoint sets A and B with |A|=r, |B|=b, make A a clique and B independent, and all edges between A and H∪B. No H–B edge and no B–B edge. Keep exactly the edges of H inside H. The output graph G has

N=M+r+b=(h+1)M+t,
N ≡ 0 mod h,
N≤(h+2)M.

Here r≥h−1 for large M, t≥0 is a multiple of h, and t≤ε M/[4(h−1)]. Set d=floor(ε M/[16h(h−1)^2]). For all sufficiently large M,

h(h−1)d ≤ t,
d(h−1)/(r−1)<1,
(h−1)t+[h(h−1)^2+h]d < ε M.

The first follows since t≥ε M/[4(h−1)]−h and h(h−1)d≤ε M/[16(h−1)]. The second follows r≥(h−1)M and ε≤1. For third, the bound is at most εM/4+εM/16+εM/[16(h−1)^2]≤(1/4+1/16+1/64)εM< εM using h≥3.

Take fixed c_h=ε/[32(h+2)h(h−1)^2]. Then floor(c_h N)≤floor(ε M/[32h(h−1)^2])≤d. All parameters and edges computed in polynomial time for fixed h, ε. Finite exceptional sizes can be decided directly in the gap algorithm; a robust one-call reduction for large inputs suffices for hardness under Bonnet's polynomial Turing convention. If desired fixed tiny source YES/NO can map to arbitrary sufficiently large complete/empty target graphs, respectively robust YES by random factor permutation union bound and NO by edge count (factor needs (h−1)N/2 edges). We prove robustness for all graphs within d total edits, stronger than c_h N.

## 3. Robust completeness

Suppose H has K_h-factor. Let G' differ arbitrarily from G on ≤d edges total. Discard each clique in this factor containing an original H–H edge deleted from G'. The cliques of a factor are vertex-disjoint and distinct deletions affect at most one each, so at most d cliques discarded. Thus there are s≤hd uncovered H vertices, with s a multiple of h, and the retained h-cliques in H remain intact in G'.

Construct a partition template of all vertices: for each of b B vertices and each of s uncovered H vertices, create a block with that single fixed vertex and h−1 A-slots. Number of A-slots used is (h−1)(b+s)≤(h−1)b+h(h−1)d≤r. Remaining A-slots count r−(h−1)(b+s)=t−(h−1)s is a nonnegative multiple of h, since t and s multiples of h. Partition them into blocks of h A-slots. Include also the retained original H-cliques (no A-slots). Any bijective placement of A labels in these slots gives a K_h-factor using only original G edges.

Permute A uniformly. A deleted A−H or A−B edge can appear in a template block only when the A-label lies in that fixed vertex’s ≤h−1 A-slots; probability ≤(h−1)/r. A deleted A−A edge occurs when its two labels share a block; conditioning on one label's slot leaves at most h−1 eligible partner slots among r−1, so ≤(h−1)/(r−1). All retained H−H cliques were chosen to avoid deletions; no other original edge types. Union bound over ≤d deleted edges yields probability of any used deleted edge ≤d(h−1)/(r−1)<1. Hence some factor survives all deletions; additions only help. This is an existence proof per G', not a randomized reduction. It establishes robust YES.

## 4. Robust soundness

Suppose every collection of disjoint h-cliques in H has size <(1−ε)M/h. Suppose nevertheless a modified graph G' with ≤d total edge edits has a K_h-factor. Call a factor clique bad if it contains any edge not in G. Since distinct factor cliques are vertex-disjoint and their internal edge sets disjoint, there are at most d bad cliques. They contain at most hd vertices total, in particular at most hd B and at most hd H vertices (using each upper separately is harmless).

Every good clique containing a B vertex must contain exactly one B and exactly h−1 A vertices: original B vertices pairwise nonadjacent and have no H neighbor. At least b−hd B vertices occur in good cliques, so these good B cliques consume at least (h−1)(b−hd) A vertices (if b−hd negative this lower bound remains harmless; actual constants give positive). Consequently the number of A vertices not allocated to those cliques is at most r−(h−1)(b−hd)=t+h(h−1)d.

Among all H vertices, any that belongs to a good clique not entirely in H must occur with some A, since a good clique containing B cannot contain H. Such a mixed clique contains at most h−1 H vertices for each available A vertex. Count all H vertices outside good all-H cliques: at most (h−1)(t+h(h−1)d) from good mixed cliques, plus hd from bad cliques. Total ≤(h−1)t+[h(h−1)^2+h]d<εM. Thus the good all-H cliques form a disjoint clique collection in original H covering more than (1−ε)M vertices, contradicting the gap. Every addition is accounted for by at most one bad clique; deletions cannot invalidate the argument. All estimates uniform in arbitrary mixed edit choices. This establishes robust NO.

## 5. Conclusion and further scopes

Any solver returning valid nearby graph plus yes/no (or actual factor witness/nil) at radius floor(c_h N) on G must return YES in the first case and NO in the second. Single oracle call decides a known NP-hard promise. The constructed graph has minimum degree ≥r (A universal, B/H joined to all A), so hardness already holds dense inputs. For h=3, source's upper 2N/3 can itself be seen using a maximum matching: if it has fewer than N/3 edges, no triangle factor can exist (one edge per disjoint triangle gives a matching); otherwise choose N/3 matching edges, attach one remaining distinct vertex to each, add at most two missing edges per block. This matches Bonnet's quoted upper, not a novelty claim. For h≥3 trivial arbitrary h-block completion gives upper (h−1)N/2. The main contribution is robust linear lower matching order.

This companion is mathematically distinct from Q1 path-cover degree identities, though shares the controlled reservoir and random slot placement. The perfect-completeness packing gap is essential to the efficient YES repair. It does not address Q5 or any maximum-degree edit bound (one edit per vertex allows Θ(N) edits potentially chosen to destroy all original cliques, outside our small-total-edge budget). Does not determine exact critical coefficient, no weighted-graph variant claimed. Two independent cold teams and director verified source Lemma27 and Q6, all-h gap lift, divisibility, constants and bad-clique counting. Priority provisional.