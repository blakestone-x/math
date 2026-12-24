# Exact independent spanning trees in two broad random-regular degree regimes

Blake Stone (AI-assisted research candidate), December 24, 2026.

## Abstract

For uniform simple d-regular graphs on n vertices, we resolve two degree regimes of Hollom--Lichev--Mond--Portier--Wang Conjecture 5.2 (Random Structures & Algorithms, 2026). Write c=n-1-d. Whenever either 0<=c<=n/4 or 20 sqrt(n log n)<=d<=n/100, with high probability all roots have d independent spanning trees if c!=2, and d-1 if c=2. Trees have depth at most three. The c=0,1,2 assertions are deterministic for sufficiently large n. The proof turns each target's simultaneous path assignment into a separate Hall matching and rules out the possible failures in the sparse or moderately dense complement. It uses elementary switchings and does not assume an unproved independence of regular graph edges.

## Source and theorem

A family of spanning trees with common root r is independent if for each target v!=r, the paths from r to v in the trees have pairwise disjoint internal vertex sets. This is not the stronger completely independent spanning tree notion involving all source-target pairs. The source Conjecture 5.2 asks for d such trees in a uniform d-regular graph, with high probability, for every d in [3,n-1], except d=n-3 where it asks for d-1. Our result addresses the two stated degree regimes, proving simultaneous existence for every root.

Theorem. For every admissible sequence of integers n,d with n->infinity, nd even, 3<=d<=n-1 and either 0<=n-1-d<=n/4 or 20 sqrt(n log n)<=d<=n/100, let G be a uniformly random labelled simple d-regular graph and H its complement of degree c=n-1-d. With probability tending to one, each root of G admits d independent spanning trees if c!=2, and d-1 if c=2. Each family constructed below has maximum root-to-vertex path length at most three. When c=0,1,2 the assertions hold for every H for all sufficiently large n.

## A deterministic local matching criterion

Fix root r. Select a set R of neighbors of r in G and put U=V(G)\({r} union R). For every target v!=r set
S_v=N_H(v) intersection R,
A_v=U\(N_H(v) union {v}).
Construct a bipartite graph between S_v and A_v by joining u,w if uw is an edge in G. If each such bipartite graph has a matching saturating S_v, there are |R| independent spanning trees rooted at r of depth at most three.

Indeed, fix a saturating matching separately for each v and write w(v,u) for the matched relay whenever u in S_v. For each u in R build T_u as follows. Give u parent r. For every v other than r,u, if uv in G give v parent u. Otherwise u in S_v and give v parent w(v,u). By definition that relay lies in U, is distinct from v and adjacent in G to u,v. Its own parent in T_u is u because it is adjacent to u. Therefore every vertex reaches r in at most three edges, and exactly one parent per nonroot vertex makes T_u a spanning tree. For a fixed v, the branch corresponding to u has first internal vertex u unless u=v (direct path). These first vertices are all distinct in R. Any extra relay belongs to U, distinct from v, and by the matching all extra relays for that target are distinct. Thus pairwise internal disjointness holds, including targets in U. This proves the criterion.

For the full d-tree construction, take U=N_H(r), R=V\({r} union U). Write t=|N_H(v) intersection U| and e=1 if v in U and 0 otherwise. Then
a=|A_v|=c-t-e, and |S_v|=c-t-e=a
because the only omitted neighbor outside R and U is r, adjacent to v in H exactly when e=1.

Hall failure implies there is nonempty T subset S_v with h=|T|, and W subset A_v of size q=a-h+1>=1 such that every edge of T x W belongs to H. To see this, the G-neighbor union of T in A_v has size <=h-1, so choose q vertices outside it. Since h+q=a+1 and h,q>=1, hq>=a.

## Small complement degrees

For c=0, all target S_v are empty, and the full family is immediate.
For c=1, U has one vertex w, the H-partner of r. For v in R having a missing source u, the sole relay w is adjacent in G to u,v (since its sole H-neighbor is r). For v=w there is no missing source. The criterion gives d trees.

For c=2 choose a neighbor w0 of r in G at H-distance greater than three from r, permitting infinity if disconnected. Such a vertex exists for n>7, since a degree-two graph has at most 1+2*3=7 vertices at distance at most three. Set U=N_H(r) union {w0}, of size three, and R=V\({r} union U), of size n-4=d-1. We verify Hall:
* v in R: write s=|S_v|<=2. Since v has only two H-neighbors and is not in U, |A_v|>=3-(2-s)=s+1. For each u in S_v, one H-neighbor is v, so u excludes at most one relay from A_v. Each u has at least s allowable relays, giving Hall for all subsets of S_v.
* v in N_H(r): one H-neighbor is r, so |S_v|<=1. If S_v has size one, the remaining H-neighbor is in R, and |A_v|=2; the sole missing source u excludes at most one relay, giving a match.
* v=w0: no H-neighbor of w0 lies in N_H(r), by distance. Its H-neighbors in R are all missing sources, and A_v=N_H(r) has size two. For each such u, no H-neighbor of u belongs to N_H(r), else there would be a path of length three from r to w0. Both relays are therefore allowable and Hall holds.

The criterion proves the deterministic exceptional lower bound. No claim that d trees are impossible for every c=2 graph: the source exception is probabilistic due to connectivity.

## Conditional edge bound via switching

Here a generic graph degree is denoted c, where c>=1 and c<=n/4, and n sufficiently large. For every positive-edge set F with |F|<=2c+(c+1)^2/4 and every edge uv not in F, conditional on F being contained in H (provided this event has positive probability),
P(uv in H | F subset H) <= 3c/n.
To prove it, partition the conditional finite collection of c-regular graphs into those containing uv and those not. From a graph containing uv, select oriented edge xy such that x,y,u,v are all distinct, xy not in F, and ux,vy both absent. Replacing uv,xy with ux,vy gives a simple c-regular graph containing F and not uv. There are nc oriented edges, at most 2|F| excluded for membership in F; at most 4c touch u,v; at most c^2 have x a neighbor of u; and at most c^2 have y a neighbor of v. Thus at least nc-2|F|-4c-2c^2 >= nc-(5/2)c^2-9c-1/2 >= nc/3 choices for all large n. Each resulting graph has at most c^2 inverse choices, since x must be adjacent to u and y to v. Counting legal switches in both directions yields number containing uv divided by number not containing uv <= (c^2)/(nc/3)=3c/n, and hence the probability bound (including the empty class case). The same bound can be iterated for any specified new edges as long as all accumulated conditioning sets remain within size limit; if a conditioning event becomes impossible, the whole conjunction has probability zero.

## Bounded c>=3

For fixed c>=3, any Hall failure for a pair r,v in the full construction yields the following prescribed subgraph of H. Include the c-edge star r-U, all t edges v-N_H(v) intersection U, the h edges v-T, and hq cross edges T x W. These are all distinct edges: r is outside U,R; v not in T or W; T subset R, W subset U. If v outside U, vertices comprise r,v,U,T, of number c+h+2; if v in U, number c+h+1. The edge count is c+t+h+hq, so excess over vertex count is respectively t+hq-2 or t+hq-1. Since hq>=a=c-t-e, either excess is at least c-2>=1.

With c fixed there are finitely many possible labelled abstract patterns (choose which U vertex equals v, its t neighbors, sizes h,q and W indices). Each pattern has O_c(1) edges, in fact at most 2c+(c+1)^2/4 since t+h<=c and hq<= (a+1)^2/4, and V vertices and E edges with E-V>=1. The probability of some injective embedding is at most n^V(3c/n)^E=O_c(n^{-1}) by the switching bound. Finite union shows no Hall failure anywhere with high probability. The deterministic criterion then proves d trees at every root.

## Growing c, up to n/4

Fix a pair r!=v. Condition first on U=N_H(r): this is equivalent to requiring the c prescribed edges r-U, because H is c-regular. For t=|N_H(v) intersection U|, the event t>=l requires at least l specified edges from v into a chosen l-subset of U (not containing v). None of these edges has been exposed by the r-star. Iterating the switching bound and union bounding gives, unconditionally as well,
P(t>=l)<=binom(c,l)(3c/n)^l.

Condition additionally on the exact v-star. Both stars together are equivalent to requiring at most 2c positive edges. Now S_v,A_v are determined, and Hall failure T,W as above with hq>=a=c-t-e must have all cross edges present in H. None is already exposed, because all endpoints are outside r,v. Also hq<= (a+1)^2/4 <= (c+1)^2/4. Thus throughout the iterated edge bound the conditioning size is at most 2c+(c+1)^2/4 as required. Conditional on both stars, union bounding over T,W of the required sizes yields
P(Hall failure | stars) <= sum_{h=1}^a binom(a,h) binom(a,a-h+1) (3c/n)^{h(a-h+1)}.
When a=0 the empty sum is zero, as there are no missing sources. We use two estimates.

First, if c->infinity with c<=sqrt(n), take l=ceil(c/2) and exclude t>=l with probability at most 2^c(3c/n)^(c/2). On t<l, a>=c/2-1; the sum is bounded by 4^c(3c/n)^(c/2-1) because there are at most 4^c pairs of subsets. Union over n^2 root-target pairs yields failure probability at most
n^2[2^c(3c/n)^(c/2)+4^c(3c/n)^(c/2-1)].
Since 3c/n<=3/sqrt(n), this tends to zero: the negative exponent proportional to c log n dominates 2 log n and all exponential-in-c fixed factors.

Second, if sqrt(n)<=c<=n/4, then theta=3c/n<=3/4. Take l=ceil(0.99c). The binomial entropy bound binom(c,l)<=exp(c H(l/c)) with H(x)=-x log x-(1-x)log(1-x) implies
P(t>=l)<=exp[c H(.01)](3/4)^(.99c)<=exp(-.18c).
Indeed H(.01)<.06 by log100<5 and -(1-x) log(1-x)<=x; also .99 log(.75)<=-.2475. On t<l, a>=.01c-1. Use symmetry h <-> q=a-h+1 in the sum, and for h<= (a+1)/2 use q>=a/2, binom(a,h)binom(a,q)=binom(a,h)binom(a,h-1)<=a^(2h). The conditional failure probability is at most
2 sum_{h=1}^floor((a+1)/2) [a^2 (3/4)^(a/2)]^h
<= 2g/(1-g), where g=a^2 (3/4)^(a/2)<1
for all sufficiently large a. As a>=.01 sqrt(n)-1 and a<=n, this is uniformly exponentially small in sqrt(n) up to polynomial factors. The union over n^2 pairs tends to zero.

Together with fixed c results, subsequence reasoning handles all c in the stated dense range, including sequences alternating bounded and diverging c values. Thus Hall holds simultaneously for every root and target with high probability in this range.

## A second degree range: 20 sqrt(n log n)<=d<=n/100

Now work directly in the uniform d-regular G rather than H. For each r set R=N_G(r), U=V\({r} union R), so the same deterministic matching criterion and equality |S_v|=|A_v|=a remain valid. Let t_G=|N_G(v) intersection R|. Then
a=d-t_G-1_{v in R}.
This follows by subtracting both the G-neighbors of v in R and v itself (if in R) to count S_v; counting A_v by regularity gives the same value.

Condition on the r-star in G, apply the preceding positive-edge switching bound with degree d in place of c, and select a subset of R of size ceil(d/2). The conditional probability of t_G>=ceil(d/2) is at most 2^d(3d/n)^(d/2). None of these additional required edges has an endpoint r. The union over n^2 pairs is o(1) since d>=20 sqrt(n log n) and 3d/n<=.03. Outside this bad-overlap event we have a>=d/2-1>=d/3 for large n.

Condition on the two exact stars of r,v in G, then delete vertices r,v. The residual law is uniform over simple graphs with prescribed degree sequence d_i in [d-2,d], because every residual realization uniquely restores the same two stars to produce a d-regular G. The sets S_v,A_v are now fixed and exclude r,v. A Hall failure as before means T subset S_v and W subset A_v are disjoint, with sizes h,q=a-h+1 and no G-edges between T,W. Both h,q<=a<=d.

We prove a lower conditional edge bound in this residual law. For any forbidden edge set F^- contained in T x W, condition on absence of F^- (if feasible). For any uv in (T x W)\F^-, let A be the set of residual realizations without uv and B the set with uv. From a realization in A, choose distinct x in N_G(u), y in N_G(v). Because uv is absent, both avoid u,v; there are at least (d-2)^2-d>=d^2/2 choices for large d. Choose an oriented residual edge ab, all its vertices disjoint from u,v,x,y, with xa,yb both absent and not forbidden. Write D=sum residual degrees >=(n-2)(d-2). At most 8d oriented edges touch u,v,x,y. At most d^2 have a in N_G(x), and at most d^2 have b in N_G(y). Every vertex is incident to at most d forbidden edges (as F^- subset T x W and both parts size<=d), so the further exclusions for xa,yb forbidden are at most 2d^2. At least D-8d-4d^2>=nd/2 choices remain for all sufficiently large n, given d<=n/100 and d>=20 sqrt(n log n).

Remove edges ux,vy,ab and add uv,xa,yb. This three-edge switch preserves the prescribed degrees, simplicity and absence of F^-, and produces a realization in B. Each resulting graph has at most D^2<=(nd)^2 inverse choices, determined by the ordered oriented edges xa and yb. Thus by counting switches,
|A|/|B| <= (nd)^2 / [(d^2/2)(nd/2)] = 4n/d.
If A is empty the desired lower bound is trivial, and if A is nonempty the positive number of switches ensures B nonempty. Consequently the conditional probability of uv present is at least 1/(1+4n/d)>=d/(5n). No independence assumption is involved.

By iterating this lower bound, conditional on the fixed two stars, the probability that every one of the hq cross edges of T,W is absent is at most (1-d/(5n))^(hq)<=exp(-d hq/(5n)); each intermediate forbidden set is contained in T x W, so the same bound applies at every step. If any conditioning event is impossible, the conjunction has zero probability.

For the favorable overlap a>=d/3, union bounding over Hall witnesses and using h<->q symmetry gives conditional failure probability at most
sum_{h=1}^a binom(a,h)binom(a,h-1) exp[-d h(a-h+1)/(5n)]
<=2 sum_{h=1}^floor((a+1)/2) [a^2 exp(-d a/(10n))]^h.
Here q>=a/2 for the retained h, and the binomial product is <=a^(2h). Since
a^2 exp(-d a/(10n)) <= n^2 exp(-d^2/(30n)) <= n^{2-400/30},
the geometric sum is o(n^-2) uniformly in the fixed admissible stars. Adding the bad-overlap event and union bounding over n^2 pairs shows that Hall holds at every root and target with high probability in this second range as well. The deterministic criterion therefore gives d depth-three independent spanning trees. The two ranges together prove the theorem.

## Significance and scope

This establishes the full exact claim of the published Conjecture 5.2 in two substantial ranges: d>=3n/4-1, including the exceptional c=2 case, and 20 sqrt(n log n)<=d<=n/100. The intermediate degree gap n/100<d<3n/4-1 and the range d<20 sqrt(n log n) are not resolved here. The trees are constructive via independent bipartite matchings per target; no edge-disjointness across distinct targets is required or asserted. It does not resolve arbitrary d or the full Itai--Zehavi conjecture. The method uses the free relay set of nonneighbors of the root and exact regularity; either a sparse-to-moderate complement or the residual direct-graph switching bound ensures local matching failures are rare.

Primary exact source: L. Hollom, L. Lichev, A. Mond, J. Portier, Y. Wang, Approximate Itai--Zehavi Conjecture for Random Graphs, Random Structures & Algorithms (2026), DOI 10.1002/rsa.70095, section 5 Conjecture 5.2. Direct full text https://onlinelibrary.wiley.com/doi/full/10.1002/rsa.70095, lines 704--709, first published Sept16 2026. The source asymptotic results do not reach exact number d in this regime except trivial possibilities.

N. Draganic, K. Frankston, M. Krivelevich, A. Pokrovskiy, L. Yepremyan, On Independent Spanning Trees in Random and Pseudorandom Graphs, arXiv:2509.26401 (Sept30 2025), Theorem 1.2 establishes exact delta(G) ISTs in the binomial G(n,p) model for C log n/n<=p<=0.99, and remarks extension to p=1-o(1) by more careful argument; the pseudorandom and random regular consequences are approximate (1-o(1))d. These distinct results are explicitly credited; one must not claim that the binomial model dense result is new. Source https://arxiv.org/html/2509.26401.

Indexed searches December 24, 2026 for exact Conjecture 5.2, dense/near-complete regular graphs, complement and n-3 IST formulations located the cited source and distinct CIST family literature, but no matching exact random regular theorem in these two ranges. Novelty remains provisional. No external peer review or full general conjecture claim.