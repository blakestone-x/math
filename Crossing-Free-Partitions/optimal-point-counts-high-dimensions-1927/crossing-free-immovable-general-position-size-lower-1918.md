# Sharp point-count lower bounds for isolated crossing-free partitions in general position
22 Dec 2026. Stronger convex-shadow argument supersedes initial two-blocker counting. Candidate theorem independent of construction details. Combined with crossing-free-dimension-2kminus3-1912 gives exact minimum point counts k(k−1) for nontrivial isolated partition in GP at k=4,d5; k=5,d7; k=6,d9. Not a lower bound for arbitrary disconnected graphs lacking isolated vertices, or smaller dimensions / degenerate point sets.

## Convex-shadow lemma
For disjoint nonempty compact convex sets J and B in R^d, the set of points whose addition to J creates an intersection with B is
F_{B|J}={p:conv(J∪{p})∩B≠∅}=B+cone(B−J).
Proof: intersection point r=t p+(1−t)q∈B with q∈J,t∈(0,1] (t=0 impossible as disjoint). Then p=r+λ(r−q) for λ=(1−t)/t≥0. Conversely p=b0+λ(b1−q), λ≥0, gives p=(1+λ)r−λq with r=(b0+λb1)/(1+λ)∈B. Since B−J convex, its cone is convex, so F convex. If p not in B, the intersection t<1, and dist(r,J)≤t dist(p,J)<dist(p,J), using convexity of distance to convex J (or nearest point argument).

## Necessary three third-blocker classes
Let S⊂R^d be in affine general position (every ≤d+1 points affinely independent), d≥2, partition into k≥2 nonempty classes with disjoint convex hulls, isolated, n>k. Fix target P_j of size a and J=conv(P_j). Call any other class a potential third blocker if size≥d+1−a, necessary because after moving one point into target its expanded hull has ≤a+1 vertices, and an intersection of disjoint point-set hulls in GP requires union ≥d+2 points. Suppose all potential blockers nonsingleton; this is automatic for minimal class a≥2, or a=1 and d≥2 (threshold d). Then there must be at least THREE potential blockers.

If none, some other nonsingleton source exists for target of minimum size (or whenever such source exists), choose unique point p minimizing a strict separator from J to source, so residual source cannot intersect expansion. With no third blocker available, move legal, contradiction. If one or two potential blockers, choose one A closest to J in Euclidean set distance. It's nonsingleton. Let closest pair a0∈A,q∈J, n0=a0−q≠0. Convex projection optimality yields n0·x≥n0·a0 for x∈A and n0·y≤n0·q<n0·a0 for y∈J. Let F be exposed minimizing face of A; it contains a0. Every vertex p of F is original point and extreme vertex of A. Then expansion conv(J,p) has n0·x<n0·a0 except at p itself; residual hull A after removing p cannot contain p because extreme vertex. Therefore no self-block possible for any p from F. If there is only one potential blocker (A), valid move. If exactly two (A and B), every vertex p of F must be blocked by B, so F⊂F_{B|J} by convex-shadow lemma. In particular a0∈F is shadowed by B, and hence ∃b∈B with dist(b,J)<dist(a0,J)=dist(A,J)≤dist(B,J), contradiction. Consequently ≥3 potential blockers. This proof does not require GP except when converting potential eligibility into size.

## Consequences
Take target minimal size a. If a≥2, all other classes nonsingleton and the three-blocker result implies
n≥(k−3)a+3 max(a,d+1−a).
If a=1, n>k guarantees a nonsingleton source; potential blockers have size≥d≥2, so n≥3d+k−3.

For k4,d5:
a=2 gives ≥14; a≥3 gives ≥12 by all classes size≥3; singleton gives≥16. Exact min n=12, attained by GP R5 construction four triples.
For k5,d7:
a=2 gives≥22; a=3 gives≥21; a≥4 gives≥20; singleton gives≥23. Exact min n=20, attained by GP R7 construction five quadruples.
For k6,d9:
2≤a≤5 gives n≥3a+3(10−a)=30; a≥6 gives≥36; singleton gives≥30. Exact min n=30, attained by GP R9 construction six quintuplets. Other k≥7 not claimed exact.
Thus the Vandermonde construction attains sharp point counts for k=4,5,6 in dimension d=2k−3.

Also for k=4,d3, lower bound n≥8? Formula a=2 yields n≥2+3*2=8; a≥3 gives≥12, singleton≥10. Pair theorem 1846 excludes n8 GP R3; n9 only pattern (2,2,2,3) possible, n10 including others. No claim on these residual cases. For k=4,d4, a=2 gives≥11 (2+3*3), a≥3 gives≥12, singleton≥13; our current d4 search n12 remains possible. No minimum ambient dimension claim.

Additional obstruction useful for further work: for any target J in an isolated partition, closest eligible donor A has a positive-dimensional exposed nearest face with at least two vertices shadowed by distinct blockers at distance ≥dist(A,J), because otherwise convexity would shadow closest point by a single blocker. This is not yet a complete lower-dimensional proof.

## 19:26 singleton strengthening: four eligible blockers
If a target is singleton {q}, any third blocker must have at least d points by GP. Among eligible classes define directed edge B→A if some ray from q meets B nearer than A. Direction is consistent: choose a strict separating hyperplane for A and B. Any ray from q meeting both crosses that hyperplane exactly once, and the order of the hulls is determined by which side contains q (if q lies on the hyperplane, such a ray is impossible). Thus no bidirectional edges.

Every eligible class has an incoming edge: choose extreme vertex p of minimizing face of strict separator to singleton, so [q,p] does not meet its residual class, and isolation requires third eligible blocker along ray. At least three eligible classes already shown; if exactly three, minimum indegree≥1 and no bidirectional edges force directed 3-cycle, each with unique predecessor. Choose closest eligible A to q, and its exposed face at closest point. Every vertex of that face must be shadowed by unique predecessor B; convex-shadow implies closest point also shadowed by B, contradicting minimum distance. Thus ≥4 eligible classes, and n≥4d+k−4 whenever a singleton target exists (d≥2). In k≥6, compare sharp no-singleton bound n≥2k+3(d−3) to singleton lower: difference (4d+k−4)−(2k+3(d−3))=d+5−k. Therefore whenever 6≤k≤d+5, exact unrestricted nontrivial GP isolated minimum is 2k+3(d−3), attained by 3-core lift [new note forthcoming]. For k>d+5 singleton residual unknown. For k4 singleton impossible entirely because there cannot be four other classes; for k5 singleton possible only if all four others have size≥d. These are lower bounds for isolated vertices, not arbitrary disconnected components.
