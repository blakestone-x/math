# Full Geelen n^{-4} first-shortest-cycle probability conjectural bound

December 22, 2026. Primary Jim Geelen, *Karger's algorithm applied to cycles*, arXiv:2612.30906v1, https://arxiv.org/html/2612.30906v1, submitted Dec17 and posted Dec21. Its Theorem 2 proves that any prescribed shortest cycle is the first cycle in a random ordering with probability ≥1/(2n^8), and immediately after (line46) explicitly suggests improvement to c/n^4. The following proves that improvement with an absolute explicit constant. No external peer review; independent cold proof audit passed. Related prior Chandrasekaran–Chekuri–Zhu arXiv:2610.33918 general regular matroid random-deletion result credited, as by Geelen.

**Theorem.** Let G be a finite simple n-vertex graph containing a cycle and C any specified shortest simple cycle. Randomly order E(G) uniformly and reveal edges sequentially. The probability that C is the first cycle encountered is at least
\[
\frac{e^{-12}}{2n^4}.
\]
The exponent 4 is optimal in general: in K_{d,d}, n=2d, every shortest cycle is a 4-cycle and by automorphism symmetry all have equal probability of being first; there are binom(d,2)^2 such cycles, so any fixed one has probability ≤1/binom(d,2)^2=O(n^{-4}). (Longer cycles might be first, which only reduces this probability.)

## 1. Random threshold reduction and two obstructions

Give edges iid uniform [0,1] weights; random order by weight is uniform (ties probability zero). Let H_p contain all edges of weight ≤p. If C lies in H_p and H_p has no other simple cycle, then C must be the first encountered. Condition on all g=|C| edges of C present, an event probability p^g; edges in G−E(C) remain independently sampled with probability p.

Any other cycle in H_p either uses no C edge, hence is a cycle of H_p−E(C), or contains some but not all C edges. In the latter case traverse simple cycle D through a maximal nonempty external segment between visits to C. A segment with endpoints two distinct C vertices and interior disjoint from C exists: some edge of D not in C exists (otherwise D=C), and D meets C in at least two vertices because it uses a C edge. Choose consecutive visits along D enclosing a non-C edge. The selected path P uses no C edge, has distinct endpoints u,v on C and internal vertices off C (if one edge, a chord allowed). Joining P to the shorter of the two u-v arcs on C gives a simple cycle, of length at most |P|+⌊g/2⌋. By shortest-cycle property this is ≥g, so |P|≥⌈g/2⌉. Consequently it suffices that outside sample contain neither a simple cycle nor a simple path with distinct endpoints on C of length at least ⌈g/2⌉; we may overcount endpoint paths with internal C vertices or C edges in G.

## 2. Girth uniqueness and segment count

Put a=⌊(g−1)/2⌋ (≥1). Every simple path of length ≤a is the unique path of at most that length between its endpoints: two distinct such paths would have a cycle in their union of length ≤2a<g (similarly a shorter competitor impossible). In particular paths of length a are determined by their unordered endpoints and count ≤binom(n,2).

For ℓ≥1, split any path of length ℓ into t=⌈ℓ/a⌉ consecutive segments of lengths a except possibly the last. For fixed ordered endpoints, the t−1 interior breakpoint vertices uniquely determine those segments by uniqueness (each segment's prescribed length ≤a). Thus number of simple paths of length ℓ with distinct endpoints on C is at most g² n^{t−1}. For any simple cycle of length ℓ≥g choose deterministic starting vertex (minimum under fixed order) and orientation (smaller next vertex), split into the same t segments whose last endpoint equals first. The t start vertices uniquely determine the cycle; count ≤n^t. These bounds are counts in G, hence also upper bound counts in G−E(C).

## 3. Small fixed girths g=3 or 4

Take p=1/(4n). Conditional outside probability of any cycle at most Σ_{ℓ≥3}n^ℓ p^ℓ=Σ_{ℓ≥3}4^{-ℓ}=1/48, even without girth restrictions. Number of simple paths with endpoints on C ≤g² n^{ℓ−1} trivially; external path obstruction lengths ≥2, so probability ≤(g²/n) Σ_{ℓ≥2}4^{-ℓ}=g²/(12n)≤1/3 (n≥g, g≤4). Sum ≤17/48<1/2. All g edges of C present with probability p^g≥1/(256 n^4) since g≤4. Hence event C only cycle probability ≥1/(512n^4).

## 4. Large girth relative to n

Assume g≥5 and g≥ln n. Take p=n^{-2/a}, a as above. In outside sample the union bound for any a-edge simple path is binom(n,2)p^a≤1/2. If no a-edge path in outside, neither of the obstructions of §1 occurs, because outside cycles have length ≥g>a+1 and long endpoint paths length≥ceil(g/2)>a. Thus conditional success≥1/2.

For g odd, g=2a+1, and even g=2a+2. In either case
\[
p^g=n^{-2g/a}\ge n^{-4}\exp(-4\ln n/a).
\]
Since a≥g/3 for all g≥5, and g≥ln n, this is at least e^{-12} n^{-4}. Multiplying by 1/2 gives claimed constant. This part is Geelen's existing unique-short-path method with refined large-g specialization.

## 5. Intermediate girth 5≤g<ln n

Take κ=1/1024 and p=(κ/n^4)^{1/g}. Then p^g=κ/n^4. We bound conditioned failure using segment counts. Write p_0=n^{-4/g}, so for ℓ≥ceil(g/2), p^ℓ≤κ^{1/2} p_0^ℓ, and for all ℓ≥g, p^ℓ≤κ p_0^ℓ. Express ℓ=ja+u with integers j≥0 and 1≤u≤a (unique), t=ceil(ℓ/a)=j+1.

**Long endpoint paths.** For ℓ≥ceil(g/2) we have j≥1, since g=2a+1 or 2a+2. In either case:
\[
t-1-4\ell/g=j-\frac{4(ja+u)}g
\le -1-(j-1)/3.
\]
To verify, if g=2a+1 with a≥2, expression is −j(2a−1)/(2a+1)−4u/(2a+1); at j=1,u=1 it is −(2a+3)/(2a+1)<−1, and j-increment decreases at least 3/5. If g=2a+2, expression −j(a−1)/(a+1)−2u/(a+1); at j=1,u=1 exactly −1, j-increment decreases at least1/3. Hence at p_0 the sum of expected endpoint paths is bounded by
\[
g^2\sum_{\ell≥\lceil g/2\rceil}n^{t-1}p_0^\ell
\le \frac{g^2 a}{n(1-n^{-1/3})}
\le \frac{2g^3}n
<\frac{2(\ln n)^3}n<4.
\]
Used n≥3 => 1/(1−n^{-1/3})≤4, a≤g/2; maximum of 2x³e^{-x} on x≥0 is 54/e³<4. At actual p this is <4√κ=1/8.

**Outside cycles.** For ℓ≥g, j≥2. When j=2:
- odd g=2a+1: u≥1, t−4ℓ/g=1−2(2a−1)/(2a+1)−4u/(2a+1)≤−1;
- even g=2a+2: u≥2, t−4ℓ/g=1−2(a−1)/(a+1)−2u/(a+1)≤−1.
For j≥3, at u=1 the odd-g increment slope ≤−3/5 yields bound ≤−2/3−(j−3)/3 (in fact stronger); even-g value at j=3,u=1 is −2(a−1)/(a+1)≤−2/3, with subsequent slope ≤−1/3. Hence at p_0,
\[
\sum_{\ell≥g} n^t p_0^\ell
\le a n^{-1}+\frac{a n^{-2/3}}{1-n^{-1/3}}
\le 5a n^{-2/3}
<\frac52\ln(n)n^{-2/3}<\frac52.
\]
The last bound uses sup_{x≥0} x e^{-2x/3}=3/(2e)<1. Actual p contributes factor κ, so expected outside cycles <(5/2)κ.

Conditional failure union bound <1/8+5κ/2<1/2. Therefore C only cycle probability ≥κ/(2n^4)=1/(2048 n^4).

Combining §§3–5 and using e^{-12}/2<1/2048 (e>2), all n,g yield ≥e^{-12}/(2n^4), proving Geelen suggested exponent. No finite-small-n exceptions needed. The proof gives direct random-subgraph success as well, with p chosen based on g; random-order algorithm need not know g to enjoy probability.

## 6. Status and scope

The bound is for every prescribed shortest simple cycle in every finite simple graph (connectedness not required), precisely Geelen's Theorem2 scope, not just some shortest cycle. Complete bipartite symmetry verifies exponent optimal. Union bound is analytic and no computation needed. Primary citation: J. Geelen arXiv:2612.30906v1 Theorem2 and following conjectural improvement, §§2–3 source of large-g short-path method; K. Chandrasekaran, C. Chekuri, W. Zhu, arXiv:2610.33918 prior regular-matroid random deletion. Targeted searches Dec22 for Geelen title and c/n4 first-cycle probability found no subsequent proof. Novelty provisional, independent cold proof audit passed.
