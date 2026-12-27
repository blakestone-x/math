# Catalan upper bound for arbitrary irreducible split-graph list-coloring obstructions

Internally audited companion to the [logarithmic-deficit theorem](../Proof.md). Same program, no separate named count. An exact quantitative improvement of Haviv's full-version Proposition 3.3, not an improvement of its conditional lower bound.

**Primary**: Ishay Haviv, *Setwise Distinguishable Permutations*, arXiv:2606.21298v2 https://arxiv.org/pdf/2606.21298, §3.1–3.3 (pp9–12), MFCS2026 DOI10.4230/LIPIcs.MFCS.2026.83 shortened proceedings. Full-version p12 immediately after Theorem3.2, explicit bound on minimal NO list-coloring instances, is |V|≤2^q binom(q,⌊q/2⌋)+q. The introduction p4 lines140–157 quotes Jansen–Kratsch upper transfer: if every NO q-list coloring instance of hereditary class G has NO subinstance on at most t(q) vertices then q-coloring on G+k vertex deletion admits a kernel on O(k^{q t(q)}) vertices. Their original prior result for union of split graphs was t(q)≤4^q+q. Full-version Theorem3.1 lower transfer and Theorem3.2 construction require coverage of all permutations, not merely distinguishability. These exact prior bounds credited.

**Theorem.** For every integer q≥1, every irreducible NO instance of q-list coloring on split graphs has at most C_q+q vertices, C_q=binom(2q,q)/(q+1). This holds with arbitrary (possibly empty) lists and arbitrary neighborhood sizes, and for disjoint unions of split graphs. Therefore with fixed q, q-COLORING on (union of split graphs)+k vertices admits a kernel with O(k^{q(C_q+q)}) vertices by the quoted Jansen–Kratsch transfer. This improves the polynomial degree upper bound of that transfer by a factor asymptotic to order q compared with Haviv's source obstruction bound. It does not prove lower kernel exponent matching or an optimal kernel.

## Proof

Let graph vertex partition C⊔I with clique C and independent set I. Fix lists L(v)⊂[q]. If |C|>q then a subclique of q+1 vertices alone is a NO instance, so irreducibility forces graph exactly that subclique, giving bound. Otherwise |C|≤q. Identify clique vertices with distinct labels in [q]. If I empty, trivial bound. For i∈I let A_i⊂[q] be its clique neighbor labels, B_i=L(i). For any permutation π of [q], define the blocking indicator

    f_i(π)=1{B_i⊂π(A_i)}.

Here π restricted to clique may or may not be an allowable list coloring; define f_i on all permutations nonetheless. A valid injective clique list coloring extends to vertex i iff B_i is not contained in its neighbor color set. Since all vertices of I are independent, the only extension obstruction is one or more of these f_i=1. This includes empty B_i (identically blocks) and all |B_i|>|A_i| (never blocks).

By irreducibility of the NO instance, for each i∈I there is a valid proper list coloring of graph minus i. Its clique injection extends arbitrarily to a permutation π_i of [q]. For each j≠i the actual color at j lies in B_j outside π_i(A_j), so f_j(π_i)=0. If f_i(π_i)=0 as well, the coloring extends to i, contradicting NO. Thus f_j(π_i)=δ_ij. In particular none of the f_i are identically zero, each has its own witness, and f_i linearly independent as functions S_q→C.

For every i, the sets B' of size |A_i| containing B_i give disjoint events π(A_i)=B', so

    f_i(π)= Σ_{B'⊇B_i, |B'|=|A_i|} 1{π(A_i)=B'}.

Hence all f_i lie in the span of Boolean-cube permutation matrix-coefficient functions. The tensor representation ρ on (C²)^⊗q permutes subset basis e_A; entry (B',A_i) is exactly 1{π(A_i)=B'}. The dimension of the space of these functions is the rank of their rectangular evaluation table over all permutations, equal by row-column rank to dim span{ρ(π)}. By classical Schur–Weyl and hook-length (independently reviewed in parent), only irreducibles indexed (q−j,j) occur and their degrees d_j=binom(q,j)−binom(q,j−1). Therefore

    |I|≤dim span{ρ(π)}≤Σ_{0≤j≤q/2} d_j²=C_q.

For completeness last equality follows by extending j=0,...,q+1: d_(q+1−j)=−d_j, midpoint zero when present, and Vandermonde gives Σ_(all j)d_j²=2binom(2q,q)−2binom(2q,q+1)=2C_q. Adding |C|≤q proves bound. If graph is a disjoint union, any NO instance has a NO component, so irreducibility reduces to just one component. Every finite NO instance has an irreducible NO induced subinstance by successive deletions, so the exact Jansen–Kratsch hereditary transfer premise holds.

The asymptotic comparison C_q~4^q/(√π q^(3/2)) vs 2^q binom(q,⌊q/2⌋)~√(2/π)4^q/√q follows Stirling. No use of the parent Motzkin construction in this upper bound. In particular no assumption all |A_i|=|B_i|; containment expansion is the key distinction in extending the coefficient-rank bound to full Proposition3.3 arbitrary lists. Matrix rank and Schur–Weyl are classical, not claimed new.

## Scope and priority

Source literal full-version Proposition3.3 printed p12 exact old upper. Primary arXiv v2 lines701–735 directly inspected; shortened proceeding only discusses application overview. Author prior Jansen–Kratsch 2013 kernel transfer quoted by Haviv lines140–144 with q factor in exponent; no claim of a new kernelization algorithm. Earlier combinatorial Boolean tensor image dimension classical. Indexed title+Catalan+irreducible list coloring, exact source ID and WRS/AIProofWatch/certXiv/LeftToSolve searches in parent located no matching quantitative improvement; MathArena only original 2−o(1) rate. New distinct transfer uses arbitrary-list containment witness in matrix-coefficient function span. No observed exact prior, but priority provisional. Two independent cold mathematical and source audits passed. 