# Exact planar local independent-class threshold is nine

Dec22. Companion to [planar counterexample](../planar-threshold-counterexample-4439/theorem.md) and the d-degenerate local threshold in [degenerate threshold](theorem.md). Cranston–Mahmoud arXiv:2509.16123v3 Conjecture2 concerned sufficiency of prescribed independent classes for top two vertices and s≥5; the earlier counterexamples disprove that conjecture and force s≥9. Here nine is shown to be exactly sufficient for the *individual* independent-class-size condition at every remaining vertex. No assertion about simultaneously choosing all classes or equitable 9-colorability.

## Theorem

Let G be any finite simple planar graph on n≥3 vertices, a,b any two highest-degree vertices (ties arbitrary). For every c outside {a,b}, let α_c maximum size of an independent set containing c. Then
n ≤ 9 α_c −1,
and in particular α_c≥floor(n/9)+1. Hence for s≥9 every remaining vertex belongs to an independent set of size at least floor(n/s). The known planar counterexample family with n=9k+1 and α_c=k+1 shows that this local condition fails for s=8 even with exact prescribed disjoint classes of the two highest-degree vertices. Therefore nine is the exact local threshold.

## 1. Counting top-pair incidences

Write T={a,b}, h=|N(c)∩T|, Q=N(c)\T with q vertices, and R=V(G)\(T∪N[c]) with r vertices. Then n=3+q+r. At most two vertices of Q can be adjacent to both a,b, since any three such vertices with a,b,c form K_{3,3}, nonplanar. Thus total Q-to-T edge incidence at most q+2. Using top-degree choices,
2(q+h)=2d(c)≤d(a)+d(b)≤2e(T)+h+(q+2)+e(T,R).
Consequently q≤2e(T)+2−h+e(T,R)≤4+e(T,R), and
n≤7+r+e(T,R). (1)

## 2. Improved planar edge cap componentwise

Let c_R be number of connected components of induced G[R] (zero if R empty). We claim
e(R)+e(T,R)≤3r−c_R+1. (2)
For each component C of R with t≥1 vertices, count edges inside C and from C to a,b, omitting potential edge ab. Ordinary planar edge bound on t+2 vertices is at most 3t because t+2≥3. If one can adjoin edge ab while retaining planarity, then counted edges≤3t−1 (one extra edge goes into the 3t total). This condition holds whenever G has an a-b path whose interior avoids C: restrict G to C, a,b and path; contract the path to edge ab (delete other edges if necessary). This produces planar graph on t+2 vertices containing all required original internal/cross edges and ab. It holds also trivially if ab is already present.

If component C has neighbors in both a,b, connectedness gives an a-b path through C with interior in C. Therefore if at least two distinct components attach to both, each such component has external a-b path via another and enjoys the stronger cap. If exactly one component attaches to both, allow it to use the weaker cap 3t; at most one exception. For a component attaching at most one hub, the edge subgraph is planar on t+1 vertices (or fewer), giving bound 3t−3 for t≥2, and bound1 for t=1, both≤3t−1. This also covers isolated from both hubs and zero a-b connections in the full graph. Summing all caps over components yields (2), including the empty R case by direct 0≤1.

Combine (1),(2):
n≤4r−e(R)−c_R+8. (3)

## 3. Component-aware independence lower bound

Use connected Turán theorem: Long-tu Yuan, "A note on Turán's theorem", Applied Mathematics and Computation 361 (2019) pp.13–14, DOI 10.1016/j.amc.2019.05.020, Theorem1.1; primary https://www.sciencedirect.com/science/article/pii/S0096300319304138. It states that an N-vertex connected graph with independence number at most a (N≥a+1,a≥1) has at least binom(N,2)−t(N,a)+a−1 edges, where t(N,a) is ordinary Turán edge number. Since binom(N,2)−t(N,a)≥N²/(2a)−N/2, each nontrivial connected component C of R satisfies
e(C)+1≥|C|²/(2α(C))−|C|/2+α(C).
For singleton C the same formula holds as exact equality. Let α=α(R) (sum of independence numbers over components). If r=0, (3) gives n≤8≤9α_c−1 since α_c≥1. Otherwise α≥1. Summing and applying Cauchy–Schwarz to the first terms gives
e(R)+c_R ≥ r²/(2α)−r/2+α.
Since planar R is 4-colorable, r≤4α. Hence
4r−e(R)−c_R ≤ (9/2)r−r²/(2α)−α ≤ 9α.
The last quadratic is increasing for r≤4α (derivative≥1/2), and at r=4α value is (18−8−1)α=9α. By definition every independent set of R extends with c, so α_c≥1+α. Now (3) implies
n≤9α+8≤9(α_c−1)+8=9α_c−1,
as desired.

## 4. Sharpness of local threshold and scope

Earlier explicit planar graph with n=9k+1 at every sufficiently large even k, three main hubs a,b,c, K4 blocks outside N[c], and two disjoint independent top-hub classes of requisite sizes, has α_c=k+1 while floor(n/8)≥k+2. Thus s=8 fails this local condition. The present result for all s≥9 proves local threshold exactly9. This does NOT prove that prescribed classes at top two plus feasibility of every remaining class individually can be made into equitable s-coloring even for s≥9; full sufficient threshold is still between9 and40 by earlier proof. The component-aware argument complements the sharp general d-degenerate local threshold binom(d+2,2), exploiting planarity, K3,3, four-color theorem and Yuan's connected Turán theorem. Independent internal cold audit passed the component edge augmentation, primary connected Turán theorem, Cauchy–Schwarz and exact local-vs-global scope.
