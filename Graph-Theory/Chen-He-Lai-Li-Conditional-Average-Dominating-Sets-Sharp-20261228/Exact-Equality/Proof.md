# Exact equality in the local two-thirds domination bound for every fixed conditioning set

Candidate prior-derived companion; two independent mathematical/source audits passed. No first claim regarding the original stem conjecture.

## Statement

Let G be a finite simple graph with no isolated vertices and n≥2. Fix S⊆V(G); put r=n−|S|. Let D be uniformly distributed among dominating sets containing S. Then E|D|≤|S|+2r/3. For r≥2, this is the exact maximum at each n,|S| even among connected graphs, and the following characterizes EVERY maximizing pair (G,S).

Let H=G[V\S] and T=N_G(S)∩V(H) (vertices of H with a neighbor in S). Equality holds if and only if
(i) H is isolate-free and star-like, i.e. can be obtained by adjoining one or two new leaves to each vertex of some graph; and
(ii) for every u∈T there is w∈V(H)\T with N_H[w]⊆N_H[u], using closed neighborhoods in H.

The other two cases: if r=0 the mean is |S|; if r=1 it is |S|+1/2, universally (since the sole unconditioned vertex has a neighbor in S by isolate-freeness). Thus all maximizers, including every order and every feasible size of S, are characterized. For S={v}, this answers the stronger equality followup explicitly left open by AFTD OP-135's blog, not merely the sharp maximum. The criterion is directly polynomial-time checkable in the graph (checking star-like via equivalent degree/leaf/stem condition from Beaton–Cameron and neighborhood containment). No claim of new global domination theorem or first stem result.

## Direct source and priority

Tingyun Chen, Weihua He, Hong-Jian Lai, Jianping Li, arXiv:2610.11446v1 https://arxiv.org/html/2610.11446v1, Theorem3.8 gives (5n−1)/6 for isolated-free graphs. AFTD direct blog https://rainwangphy.github.io/aftd-platform/blog/2026-10-09-op-135/ lines94–100 proves strict inequality n≥4 and explicitly records conjectured (2n+1)/3, open exact maximum and equality characterization. This companion gives equality for arbitrary S, including singleton (not merely stems).
Essential PRIOR:
* Beaton–Cameron, arXiv:2208.10475v2 https://arxiv.org/html/2208.10475v2, Theorem2.9, global mean≤2n/3 and equality iff star-like.
* Original Chen–He–Lai–Li §5 Theorem5.3 Eqs8–10 already uses replicated residual graphs attached to a hub with two pendant leaves.
* Trureturing https://www.trureturing.org/research/chen-he-lai-li-2026-local-average-dominating-stem/ lines43–54 gives the one-pendant hub STRICT residual inequality used below, and resolves the source Conj6.1 in Lean. The generic algebra in that proof applies to any isolate-free residual H and any T. We explicitly invoke it as prior and reprove it in two lines for self-containment; the arbitrary-S equality characterization and monotone-neighborhood subsumption are the distinct specialization. Trureturing page lines68–72 specifically distinguishes nonstem bounds from the already proved stem case. No priority for the hub mechanism and no first statement of Conj6.1. Internal repo gate for parent theorem arXiv ID exact gave zero before manuscript; current literature novelty only provisional.

## Reduction to a relaxed family

Precisely the subsets A⊆V(H) with A∪S dominating G are
F(H,T)={A⊆V(H): each x∈V(H)\T has N_H[x]∩A≠∅}.
Indeed S dominates itself and all T, leaving the displayed constraints. Thus addition of S is a bijection, and the local mean is |S| plus uniform mean μ_F.

Let I be the set of isolated vertices of H. All I belong to T because G has no isolates and every neighbor of an isolated H vertex must be in S. Every I vertex is freely and independently chosen inside F because no other closed neighborhood in H contains it, and its own constraint is absent. Put H'=H−I, T'=T−I. Then μ_F=|I|/2+μ_{F(H',T')}; H' has no isolates (removing vertices originally isolated changes no other degrees). The empty graph has mean zero. Unless I=∅, the final bound is strict relative to 2r/3, once the residual inequality is proved.

## Strict relaxed-family inequality (direct prior, general input)

For any nonempty isolate-free finite graph K of order h (necessarily h≥2) and any Z⊆V(K), let A=F(K,Z), B=ordinary dominating family of K, with counts a≥b≥1 and means α,β, respectively. Put c=2h/3. If a=b, families coincide by B⊆A, and Beaton–Cameron gives α=β≤c, equality iff K star-like.

If a>b, take m disjoint copies of K, add one new vertex z adjacent to copies of every vertex of Z, and attach one private leaf to z. Result J_m has order mh+2 and no isolates: each copy internally isolate-free, z and its leaf adjacent. A dominating set containing z freely chooses its private leaf and chooses independent elements of A in each copy; count 2a^m, mean 3/2+mα. A dominating set omitting z necessarily chooses the private leaf, which dominates z, and each residual copy must be dominated internally; count b^m, mean 1+mβ. Apply global mean≤2(mh+2)/3=mc+4/3. Rearranging the exact weighted mean gives
a^m(1+6m(α−c))≤b^m(1+3m(c−β)).
Were α≥c, this would imply (a/b)^m≤1+3mc=1+2mh since β≥0. This contradicts exponential versus linear growth for all sufficiently large m. Explicitly a/b≥1+1/b and the quadratic binomial term dominates 2mh for m large. Thus α<c whenever the relaxed family is proper. The empty residual case separately gives mean zero.

Apply this with K=H' and Z=T' to obtain μ_F≤|I|/2+2(r−|I|)/3≤2r/3. For r≥2 equality requires I=∅, then exactly A=B and H star-like. Conversely these requirements imply equality by Beaton–Cameron.

## Exact neighborhood subsumption criterion

It remains to remove the exponential family-equality test. For arbitrary finite H, A=F(H,T) equals B iff every omitted constraint associated with u∈T is implied by the retained constraints indexed by w∈V(H)\T. This implication holds iff at least one retained closed neighborhood is contained in N_H[u].
Sufficiency: any A∈F meets N_H[w], hence it meets the superset N_H[u].
Necessity: if no retained closed neighborhood is contained in N_H[u], then take A=V(H)\N_H[u]. It meets every retained closed neighborhood by the assumed noncontainments (vacuously true if there are no retained constraints), but does not dominate u. Thus A∈F\B, contradiction. All equivalences are exact and no restrictions on T are required.

## Attainment and endpoints

For r≥2 write r=2a+3b with nonnegative integers a,b. On H take a copies of K2 and b copies of the three-vertex path, designate one leaf-neighbor center in each star (for K2 either endpoint). Join all centers by a path if S empty, producing a connected star-like graph; T is empty. If S nonempty take any connected graph on S, and connect every star center to one fixed vertex in S, producing connected G and T equal to all chosen centers, while H remains disconnected star blocks. For each center u, some retained leaf w has closed neighborhood {w,u}⊆N_H[u]. Both equality conditions hold. If r=0,1 the claimed universal means follow from the direct family factorization, and connected examples K_n suffice.

For singleton v with l≥1 adjacent leaves, H has at least l isolates; the upper bound improves to (4n−l+2)/6, a direct prior-derived consequence of the stem residual calculation. The literal stronger stem Conj6.1 already has full trureturing resolution (indeed their same hub argument proves equality for l=1 iff G star-like); no novelty claim here. The genuinely distinct statement is the exact arbitrary-S extremal classification via residual star-likeness and neighborhood subsumption.