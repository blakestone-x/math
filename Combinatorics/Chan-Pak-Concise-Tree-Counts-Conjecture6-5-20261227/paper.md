# Optimal logarithmic forest realization of every total tree count: Chan–Pak Conjecture 6.5

AI-assisted proof manuscript, 27 December 2026. Independent mathematical and priority audits required. No external acceptance or first-priority claim.

## Source, exact scope, and result

Swee Hong Chan and Igor Pak, *Computational complexity of counting coincidences*, arXiv:2308.10214v2 (10 February 2024), https://arxiv.org/abs/2308.10214, direct PDF https://arxiv.org/pdf/2308.10214, §6.8 printed p17, Conjecture 6.5. They define tr(G) as number of trees of all sizes in a simple planar graph. Singletons count, explicitly evidenced by their statement that the edgeless graph on n vertices has n trees. They conjecture that tr is concise. Their definition is polynomial in log of the required count, not a logarithmic bound specifically.

We prove the stronger conclusion:

**Theorem.** Every positive integer t is the number of nonempty tree subgraphs of a simple planar forest F on O(log(t+1)) vertices. Each component can moreover be chosen as a caterpillar, or a singleton. Thus Chan–Pak Conjecture 6.5 holds, with optimal logarithmic order even among all simple planar hosts. The construction is deterministic and polynomial time in the binary length of t. Because in a forest each tree subgraph is induced on its vertex set, it simultaneously realizes precisely t nonempty induced tree subgraphs and t nonempty connected vertex subsets. It does not assert realization by one connected tree, nor the analogous conjectures for spanning trees, degree sequences, or other counting functions.

The key elementary mechanism combines a rooted binary encoding with a square-root residual step; the simple sum of disjoint stars would already give an O(log² t) forest bound, but that is not needed for the stronger result.

**Prior checks.** The exact v2 source remains explicitly conjectural in §6.8. The authors' own Example 5.19 concerns concise matching counts on forests, and discusses related two-state arithmetic; that is credited as general context, not the same counting function. The Stong and Chan–Kontorovich–Pak planar spanning-tree work and Pak's own December 2024 discussion https://igorpak.wordpress.com/2024/12/09/concise-functions-and-spanning-trees/ concern spanning trees, not this count of every tree subgraph. Direct MathDB dedicated entry https://mathdb.com/p/q48c577cecbf/the-concise-tree-counting-conjecture-for-planar-graphs retrieved without posted solutions. Current live repository exact source 2308.10214, author/topic and exact conjecture searches at snapshot ebb9310c56fcddcb741daf37f6343aa77184c3b5 show no exact result; broad unrelated archive/index hits inspected. Current conventional keyword and specialist indexed searches (Hexagon, itsdavis, aiXiv, LeftToSolve, What AI Found) did not identify a comparable proof. This is provisional, not assurance of priority.

## 1. Rooted binary encoder

For a rooted tree (T,o) define R(T,o) as the number of its nonempty connected vertex subsets containing o, and U(T) as the number of all nonempty connected vertex subsets. Both count tree subgraphs in a tree. Start with one rooted vertex, (R,U)=(1,1).

Two elementary operations are available:
- Attach a new leaf to the current root without changing root. The old rooted subsets can either include the new leaf or not; the new leaf alone is the only additional nonroot subset. Thus (R,U)→(2R,U+R+1).
- Attach a new vertex adjacent only to the old root and take the new vertex as the root. Rooted subsets are the new vertex alone or that vertex plus an old rooted subset; all old subsets remain. Thus (R,U)→(R+1,U+R+1).

Given arbitrary integer R≥1, read its binary representation after its leading 1. For each next bit, first perform the leaf operation and then, if the bit is 1, the new-root operation. This gives precisely the desired rooted count, with at most two extra vertices per bit. The resulting tree T_R has vertex count at most 1+2 floor(log₂R). Moreover

R ≤ U(T_R) ≤ 3R.    (1)

For the upper bound induct on bits. If (R,U) presently satisfies U≤3R, bit zero changes it to (2R,U+R+1), with U+R+1≤4R+1≤6R=3(2R). Bit one changes it to (2R+1,U+3R+2), with U+3R+2≤6R+2≤6R+3=3(2R+1). Base R=1 holds, lower bound immediate. Note that the invariant is asserted after each complete bit, not necessarily after arbitrary independent parent operations.

The root-spine construction is a caterpillar: each new-root addition extends a path consisting of successive roots, and every other added vertex is a leaf attached to a vertex of this path. Degenerate trees with no interior spine are included.

## 2. A single logarithmic component leaving a square-root residual

For integer target t≥4096 put

L=floor((log₂t)/2), B=2^L,
R=floor((t−L)/(B+3))−1.

Then √t/2<B≤√t and R≥1 (for t≥4096, since L≤(log₂t)/2 and (t−L)/(B+3)>2). Construct T_R with its final root o. Add a new vertex w adjacent to o alone in T_R, and L new leaves attached to w. This produces a caterpillar S_t with precisely

U(S_t)=B(R+1)+U(T_R)+L.   (2)

Indeed every subtree containing w independently chooses any subset of its L leaves (B choices) and either no old vertex or a connected old subset containing o (R+1 choices). Subtrees not containing w lie completely in T_R, or are one of the L singleton leaves. There is no other possibility because w separates every new leaf from the old tree.

From (1) and the definition of R,

U(S_t)≤B(R+1)+3R+L≤(B+3)(R+1)+L≤t.

In particular this component does not overshoot. Let t'=t−U(S_t)≥0. Because (B+3)(R+1) is the largest multiple of B+3 not exceeding t−L, and U(T_R)≥0, we obtain

t' < (B+3)+3(R+1) ≤ √t+3+6√t = 7√t+3 ≤ 8√t.   (3)

Here we used R+1≤t/B<2√t and t≥4096. Thus the residual is at most a universal constant times √t, not a constant fraction of t. The cost of the component satisfies

|V(S_t)|≤2 floor(log₂R)+1+L+1≤ 3log₂t+2,

using R≤t and L≤(log₂t)/2, with ample slack in the constant. In fact R=O(√t), but this refinement is unnecessary. All counts and parameters are exact integers and no real logarithm is needed: L can be computed as floor((bitlength(t)−1)/2).

## 3. Iterate on the residual using disjoint union

Define F_t recursively. If 1≤t<4096, take t isolated vertices, each contributing one singleton tree. If t=0, take the empty forest. For t≥4096, construct S_t as in Section 2 and let F_t be the disjoint union of S_t and F_(t'). By (3), t'≤8√t≤t/8<t when t≥4096, so recursion terminates. A nonempty connected tree subgraph is contained in exactly one component; sums of counts across components are additive. Thus induction proves U(F_t)=U(S_t)+t'=t exactly.

It remains to count total vertices. At a recursive stage with positive residual t', (3) gives log₂t'≤3+(1/2)log₂t≤(3/4)log₂t because t≥4096 implies log₂t≥12. If residual is zero no further component is needed. Consequently positive stage logarithms are bounded by a geometric sequence of ratio 3/4 starting at log₂t. Each stage costs at most 3log₂t+2 at its own target; for t≥4096 this is at most 4log₂t. Sum the geometric series to get ≤16log₂t for all nonterminal components. The final isolated-vertex component collection contributes at most 4095 vertices. Therefore

|V(F_t)|≤16log₂t+4095,

for t≥1 (t=1 trivial), which is O(log(t+1)). The rooted building steps and the number of written vertices are O(log(t+1)); exact arithmetic operates on integers having at most O(log(t+1)) bits. Even with ordinary long division and multiplication the construction is polynomial in the input bit length and outputs a labeled forest explicitly.

## 4. Optimal order

For a forest with n vertices each nonempty connected vertex set determines a unique tree subgraph: omitting any edge of the induced connected forest would disconnect it. There are at most 2^n−1 nonempty vertex subsets, hence any forest with count t must have n≥log₂(t+1). This shows the logarithmic order is optimal within forests.

Even allowing every simple planar graph, the order cannot be smaller than logarithmic: a tree subgraph is specified by its vertex and edge sets, hence the number of possible tree subgraphs is at most 2^(n+m)≤2^(4n) for a planar graph with m≤3n (including small n). Thus n≥(1/4)log₂t for every planar host realizing t. We do not assert the sharp leading constant of the minimum host size.

## 5. Reproducibility diagnostic

An exact integer recurrence check (not needed for the proof) evaluated every t=1,...,100000 and t=2^b−17 for b=64,256,1000,10000. It checked the rooted invariant, exact arithmetic count addition, no overshoot and each residual squared ≤64 times its preceding target. All passed. The larger target checks gave counts of output vertices 1393,996,3823,30657 respectively (the conservative terminal isolated-vertex cutoff can dominate at small and moderate bit length; the asymptotic order is unaffected). The following reference pseudocode recreates the checks or actual graphs by implementing the root operations above:

rooted(R):
    r=1; u=1; n=1
    for each binary bit b of R after the leading bit:
        u += r+1; r *= 2; n += 1
        if b=1: u += r+1; r += 1; n += 1
        assert u <= 3*r
    assert r=R
    return (u,n)

forest(t):
    if t<4096: return (t,t)
    L=floor((bitlength(t)-1)/2); B=2^L
    R=floor((t-L)/(B+3))-1
    (u,n)=rooted(R)
    z=B*(R+1)+u+L
    assert 0<z<=t and (t-z)^2<=64*t
    (v,w)=forest(t-z)
    return (z+v,n+L+1+w)

The mathematical construction, not this finite test, proves all positive integer counts. No other concise-function conjecture is claimed.