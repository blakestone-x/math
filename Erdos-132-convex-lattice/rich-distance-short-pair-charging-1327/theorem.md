# Charging a large distance gap to short pairs

## The structural statement
Let A be N distinct planar points. Suppose 0<lambda<L<=2lambda, no distance of A lies in (lambda,L), and

L > sqrt(2+sqrt(3)) lambda.

Set eta=sqrt(4lambda^2-L^2), and let S count unordered distinct point pairs at distance at most eta (the endpoint is included). Let G_lambda contain every pair at distance lambda and write m_lambda=|E(G_lambda)|.

**Theorem.** At most 2S edges can be deleted from G_lambda to obtain a pseudoforest: every connected component has at most one cycle. Consequently

m_lambda <= N+2S.

More precisely, define a short wedge to be a pair of lambda-edges with a common vertex and outer endpoints at distance at most eta. Form the conflict graph whose vertices are the edges of G_lambda and whose edges are its short wedges. Deleting any vertex cover of this conflict graph leaves a pseudoforest. Hence the pseudoforest deletion number is at most its vertex-cover number, which is at most the number of short wedges, which is at most 2S.

This is an arbitrary-size structural statement. No optimality is claimed for the factor 2, and no conclusion about the total number of rare distances follows without further control of the short pairs.

## Geometric lemma for noninduced subgraphs
Scale lambda=1. Let G be ANY subgraph of the unit graph such that every two surviving edges at a common vertex have outer endpoint distance strictly greater than eta. We prove G is a pseudoforest. It is important that G need not contain all unit pairs.

Suppose a connected component has more edges than vertices. Repeatedly remove vertices of degree at most one. This preserves positivity of edges minus vertices, so a remaining connected component H has minimum degree at least two and more edges than vertices. The wedge condition remains valid. The classical planar diameter bound (at most n diametral pairs on n points) implies that H has two vertices at distance greater than one.

Among such pairs choose x,z minimizing their graph distance, and take a shortest path. If its length is at least three, let y,p,z be its last three vertices. Minimality gives xy,xp<=1, and yp=pz=1. The cosine law then gives angle xpy<=90 degrees. Since xz>=L and xp<=1, angle xpz>150 degrees: otherwise xz^2<=xp^2+1+sqrt(3)xp<=2+sqrt(3). Therefore angle ypz>60 degrees and yz>1, contradicting minimal graph distance. Thus some two-edge path A-B-C is straight, meaning AC>1.

Write e=B-A and f=C-B. Straightness and the empty gap give

|e+f|>=L,   |e-f|<=eta,   angle(e,f)<30 degrees.

Take any neighbor D of A other than B. If D-A-B were not straight, put b=BD<=1 and w=B-D. The surviving wedge hypothesis gives b>eta. Since D,A,B determine two unit sides, |w|=b and e dot w=b^2/2. Hence

DC^2=|w+f|^2=1+2b^2+2(f-e) dot w >=1+2b^2-2eta b>1.

The angle of w with e is at least 60 degrees, whereas that of f with e is strictly less than 30 degrees. Therefore

DC^2<1+b^2+sqrt(3)b<=2+sqrt(3)<L^2,

contradiction. Thus every such endpoint extension is straight.

Mark A->B if a straight path A-B-C exists. From a mark A->B, each neighbor D of A other than B gives the straight path D-A-B. This marks D->A and B->A. In particular every marked directed edge has its reverse marked; applying this observation also to D->A marks A->D. Connectedness propagates marks to every edge. Extension now says every pair of rays at a vertex makes an angle greater than 150 degrees. Three rays cannot do this, so all degrees in H are two. This contradicts its positive edge surplus. G is a pseudoforest.

No use was made of a missing unit edge being present in G: the shortest-path argument used only the existing path edges and ambient distances. This is why the lemma applies after deletion.

## Counting conflicts
For each short wedge delete one of its two edges, with arbitrary choices; the union has size at most the number of wedges and hits every wedge. Its complement satisfies the lemma. A fixed short outer pair has at most two possible centers, since two distinct circles of radius lambda meet at at most two points. Thus there are at most 2S wedges, proving the theorem.

The weak endpoint <=eta is necessary in the conflict definition. The proof uses b>eta to obtain DC>lambda. Equality b=eta can instead give DC=lambda. Equality at AC=L is allowed throughout. The hypothesis L>sqrt(2+sqrt(3))lambda is strict; this argument does not assert the same conclusion at the threshold. L=2lambda is allowed, with eta=0 and S=0.

## Immediate counting corollaries
If K distinct positive lengths at most eta occur and each occurs on at most N pairs, then S<=KN and

m_lambda <= (2K+1)N.

More generally the theorem reads m_lambda-N <= 2 sum_{d<=eta} m_d, where the sum is over actual positive distances. In particular any positive surplus forces at least ceil((m_lambda-N)/2) short pairs. These are multiplicity statements, not counts of distinct short lengths without the displayed assumptions.

## Near-doubling does not mean bounded branching or bounded deletion cost
For any integer t>=2 and 0<delta<sqrt(2-sqrt(3)), set s=delta/2 and c=sqrt(1-s^2). For j=0,...,t-1 place the rhombus

(j(2c+1),0), (j(2c+1)+c,s),
(j(2c+1)+2c,0), (j(2c+1)+c,-s).

There are 4t points, 4t unit sides, and t-1 unit bridges between successive tips. All other inter-rhombus pairs have horizontal separation at least 1+c>2c (nonadjacent groups are farther apart). The only distances inside a rhombus are delta,1,2c. Thus the next distance above one is L=2c=sqrt(4-delta^2), and eta=delta. There are exactly S=t short pairs and exactly m=5t-1 unit pairs.

The entire unit graph is connected and has minimum degree two, with 2(t-1) degree-three vertices. It needs exactly t-1 edge deletions to become a pseudoforest: at least m-N=t-1 are necessary, and deleting its bridges suffices. Thus even gaps arbitrarily close to doubling permit unbounded branching in the two-core and unbounded pseudoforest deletion cost. Any universal coefficient in m<=N+cS must satisfy c>=1, by taking t arbitrarily large. Whether 1 replaces 2 in our theorem is not decided here.

## Why deleting one edge does not neutralize a double witness
A single rhombus has short pair B=(c,s),D=(c,-s), with both tips A=(0,0),C=(2c,0) as unit centers. Its two short wedges have disjoint edge sets {AB,AD} and {CB,CD}. No single edge hits both. After deleting AB, for example, the path C-D-A is straight (CA=L), but the neighbor B of C gives B-C-D, whose outer distance is BD=eta, not greater than one. Endpoint propagation fails at equality exactly as predicted. This refutes only the proposed local one-edge neutralization rule, not the possible global factor-one inequality: the rhombus itself is already a pseudoforest.

## Provenance and limits
This explicitly extends the straight-path argument in batch 1319, Erdos-132-convex-lattice/rich-planar-distance-sharp-gap-1319/theorem.md, rather than claiming that argument anew. Its classical input is the planar diameter bound, as recalled in Pach's historical account, Theorem 2: https://www.renyi.hu/~pach/publications/beginnings020713.pdf . The problem context is https://www.erdosproblems.com/132 . Default-branch repository search found 1319 and earlier different grid/arc short-pair arguments, but no conflict-cover/pseudoforest formulation. Bounded literature searches for unit-distance pseudoforest gaps and short-pair distance gaps found no matching theorem. This is not a priority claim or a solution of Erdős #132.

The checker uses rational coordinates throughout. It verifies all pair distances, short wedges, graph surplus, deletion claims in finite examples, and the local equality obstruction. The all-size theorem is the geometric proof above.
