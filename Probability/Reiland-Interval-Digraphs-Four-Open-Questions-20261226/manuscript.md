# Three asymptotic questions for type-II random interval digraphs

Research manuscript answering Elizabeth Honda Reiland, *Interval Digraphs*, Johns Hopkins University PhD dissertation, May 2019, Chapter 5, Open Problems 3 and 4 and Conjecture 2. Independent internal mathematical audits passed; priority review remains provisional. Source PDF: https://jscholarship.library.jhu.edu/bitstream/handle/1774.2/61488/REILAND-DISSERTATION-2019.pdf?sequence=1 (printed pp.107–108, PDF pages 116–117). Source exact wording and prior results verified via the indexed primary full-text pages. This concerns the continuous independent-endpoint model, not uniform graph sampling among representable digraphs and not type I.

## 1. Model and results

For each vertex i in [n], independently select a send interval S_i and receive interval R_i, each made by sorting two independent U[0,1] points. All 4n endpoint variables are independent; all endpoints are distinct almost surely. A directed edge i→j exists exactly when S_i intersects R_j. Type II permits a loop i→i if S_i intersects R_i (source §1.2.1, printed p.10); deleting loops does not affect directed distances between distinct vertices. An independent vertex set contains no directed edge in either direction between distinct vertices; the proof below also works if loops are disallowed in independent sets.

**Theorems.**
(A) The diameter probabilities converge:
    P(diam=2) -> p_2,        P(diam=3) -> 1−p_2,
with both limits strictly between 0 and 1. The constant p_2 is given by the explicit expectation in §2 involving only four independent Rayleigh-type variables, four independent uniform variables, and four independent mean-one exponentials. This is an exact, fixed-dimensional integral formula, not merely simulation. A non-certified simulation of the limiting expression gives about 0.566, for orientation only.
(B) The probability of at least one vertex whose send interval meets every receive interval tends to 2/3, as does the corresponding in-degree event by symmetry. If loops are deleted and one asks for out-degree n−1 (or in-degree n−1), the same limit holds.
(C) The independence number satisfies alpha(G_n)/n -> 1/16 in probability.

These answer the source's Open Problem 3 (exact diameter probabilities), Open Problem 4 (improved asymptotic out-/in-degree-n existence estimate, strengthened to exact limit), and Conjecture 2 (maximum independent set n/16+o(n) w.h.p.). The source previously proved diameter 2 or 3 w.h.p. (Theorem 4.24, printed pp.90–91), a universal-degree lower/upper probability bound 1/3 and 2/3 (discussion around Prop.4.13, pp.69–74), and independent-set lower bound n/16+o(n) (Prop.4.31, pp.102–103). No claim about type-I Conjecture 1 is made.

## 2. Exact formula for p_2

Write T for a positive random variable with tail P(T>t)=exp(−t²), t>=0. Let a,b,c,d be independent copies of T. For x,y>0 define a random variable H(x,y) >=x as follows. Independently take U uniform[0,1] and E exponential of mean one.
- If x>y and U<(x−y)/x, set H(x,y)=x.
- Otherwise set H(x,y)=y+sqrt((x−y)_+²+E).
Use independent U,E for each of the following four variables, conditionally on a,b,c,d:
    A=H(a,b), B=H(b,a), C=H(c,d), D=H(d,c).
In particular A>=a, B>=b, C>=c, D>=d. Define
    F(x,y,X,Y)=1−exp(−4xY)−exp(−4Xy)+exp(−4(xY+Xy−xy)).
The answer is
    p_2 = E[ F(a,b,A,B) F(c,d,C,D)
             (1−exp(−4ad))(1−exp(−4cb)) ].                    (1)
All quantities in this expectation are completely specified elementary laws. It is an integral over four positive Rayleigh variables, four uniforms and four exponentials. One may reduce it to a four-dimensional integral by taking the conditional expectations of F given its two minima, because its two H variables are independent conditional on them. Specifically, with U_xy=E exp(−4x H(y,x)) and V_xy=E exp(−4y H(x,y)),
    E[F(x,y,H(x,y),H(y,x))]=1−U_xy−V_xy+exp(4xy)U_xy V_xy,
where each U,V is just a one-dimensional exponential integral plus the explicit possible atom. Formula (1) is already a self-contained exact answer and does not require evaluating these integrals in elementary constants.

For all positive finite x,y and X>=x,Y>=y, F(x,y,X,Y) lies strictly between 0 and 1. This follows from its interpretation as the probability that two finite rectangles of positive area are both hit by a Poisson process, with intersection of positive area; the intersection being hit has positive probability and both being empty also has positive probability. The remaining cross factors also lie in (0,1), so 0<p_2<1.

## 3. Corner point-process limit

Call an interval left-short at threshold M if its right endpoint is <=M/sqrt(n), and right-short if its left endpoint is >=1−M/sqrt(n). For fixed finite M these classes are disjoint for large n. Reflect the right-short intervals through 1/2, so both kinds are described by scaled endpoints (l,r) with 0<=l<r<=M in coordinates measured from the respective boundary.

The four point processes of scaled short intervals (send-left, receive-left, send-right, receive-right) converge jointly on every bounded corner to four independent homogeneous Poisson point processes of intensity 2 dl dr on 0<l<r<infinity. Indeed a single sorted interval has density 2 on the triangle, and after scaling the probability of belonging to a given bounded region is exactly 2 times its area divided by n.

For potential intermediate vertices k, define four bridge point processes indexed by ordered pair of boundaries (s,t), s for the source send interval and t for the destination receive interval. A bridge records the endpoint of R_k toward boundary s and the endpoint of S_k toward boundary t, in each case scaled by sqrt(n). For left endpoints use l; for right use 1−r. Retain only bridges whose two recorded coordinates are <=M and whose unrecorded endpoints of both intervals lie in [M/sqrt(n),1−M/sqrt(n)]. This last restriction may omit boundary equality, a null event, and ensures each bridge interval contains any required points inward from its recorded coordinate up to M/sqrt(n) (and similarly at the right). The four bridge processes converge to independent homogeneous Poisson processes of intensity 4 dx dy on (0,infinity)^2, also independent of the four short-interval processes. To see the intensity, for a given interval its chosen boundary endpoint has probability 2 dx/sqrt(n)*(1−2M/sqrt(n)) to be in a scaled infinitesimal range dx with other endpoint in the bulk; the send and receive intervals are independent, so the product is asymptotic to 4 dx dy/n.

Here is the joint convergence proof including the possible common-vertex dependence. For one vertex, the probability of having simultaneously two different retained bridge marks is zero under the bulk restriction (each interval then has at most one endpoint near a boundary). The probability of a retained bridge and a short-interval mark at the same vertex is also zero with that restriction. Two different short-interval marks at a vertex require both its send and receive intervals short, hence probability O_M(n^(-2)). Within each category, each vertex contributes at most one point. For bounded nonnegative continuous test functions on the eight bounded domains, single-vertex expected exponential of negative test-function sum is
    1 − (1/n) sum_{categories} integral(1−exp(−f)) dμ + o(1/n),
where μ is intensity 2 or 4 as appropriate; the possible double-short case costs O_M(n^(-2)). Raise to n by independence across vertices to obtain the Laplace functional of eight independent Poisson point processes. This proves the joint finite-window convergence. It also proves convergence of the finite point counts and point coordinates for events whose boundary has probability zero, for example strict comparisons of endpoint coordinates with other independent processes' point locations.

The bridge bulk restriction is asymptotically harmless for testing two corner-short intervals. If R_k intersects an s-short interval, its endpoint toward s is at most M/sqrt(n) from s; similarly S_k has one endpoint within M/sqrt(n) of t. If either other endpoint of these two intervals is not in the bulk, then at least three of the four independent endpoint variables of vertex k lie within the union of the two boundary strips of width M/sqrt(n). The probability for any such k is at most
    n * 4*(2M/sqrt(n))³ = O_M(n^(-1/2)),
by a union bound over triples among four endpoints (for large n). Therefore with probability tending to one every relevant bridge is retained. Also with probability tending to one no vertex appears as both a send-short and a receive-short point, as noted above. This avoids including a diagonal u=v pseudo-pair when testing distances. For distinct u,v without a direct edge, a genuine intermediate k cannot equal u or v: those choices would require the missing direct edge as one of the two steps.

## 4. Uniform localization of the diameter-2 event

We must justify that finitely many corner-short pairs control the diameter, rather than just testing such pairs as a necessary condition. Classify each source/destination interval as left if its left endpoint is <=1/2, and right otherwise. Its inward reach from its assigned boundary is r for a left interval and 1−l for a right interval. For fixed M and sufficiently large n, any classified interval of reach <=M/sqrt(n) is precisely a left-short/right-short interval in §3, and conversely.

Fix small delta>0. With probability at least 1−4delta², every send or receive interval has reach at least delta/sqrt(n) from its assigned boundary. Indeed absence of an interval with right endpoint <delta/sqrt(n) or left endpoint >1−delta/sqrt(n) fails with probability at most 2n * 2delta²/n=4delta² by a union bound over interval types and boundaries.

For each ordered boundary pair (s,t), and for each threshold pair (M,delta) or (delta,M), seek a vertex k whose R_k covers the midpoint 1/2 and has endpoint toward s within the first threshold/sqrt(n), and whose S_k covers the midpoint and has endpoint toward t within the second threshold/sqrt(n). For n sufficiently large, the probability of a single sorted interval with one endpoint within w/sqrt(n) of a specified boundary and the other beyond the midpoint on the opposite side is exactly w/sqrt(n): the two endpoint choices give the factor 2 and opposite half has length 1/2. Hence the joint probability per k of any such bridge is M delta/n. The probability that not all eight such bridges exist is at most 8 exp(−M delta) by independence across k and a union bound. This separate event does not presume independence from the short point processes.

On the intersection of these two events, any source/destination pair for which at least one reach is >=M/sqrt(n) has a two-edge route whenever a route is needed: choose its classified boundaries (s,t) and the corresponding threshold bridge. The bridge's R interval intersects the source S since both contain points between its left/right boundary endpoint and the midpoint and the source reaches the endpoint threshold; formally a left-classified S has l<=1/2 and r>=the specified threshold, and R_bridge has l<=threshold,r>=1/2, giving intersection. The right-class case is its reflection; similarly for S_bridge and destination R. Again if no direct edge exists the intermediate is automatically distinct. Thus every possible failure of a route of length at most two is among pairs of corner-short source and destination intervals.

Let D_n(M) denote the event all distinct source/destination pairs with reach <=M/sqrt(n) have a route of length <=2. Let D_n denote the corresponding event for all pairs. We have
    D_n subset D_n(M),
    P(D_n(M) minus D_n) <= 4delta² + 8 exp(−M delta).
for all sufficiently large n. This suffices to take n→infinity first, then M→infinity and delta→0 (for instance delta=M^(-1/3)). No uncontrolled union over n² vertex pairs is used.

By §3, for each fixed M the finite-corner success event converges to its analogue E(M) for the eight independent Poisson processes, with direct edges tested by overlap of short intervals at the same boundary and cross-side direct edges absent when n large. In a same-side pair, a recorded bridge hits precisely when x<=r_source and y<=r_destination; its bulk endpoints reach farther inward than both short intervals. The same test applies cross-side. The finite-corner map is almost surely continuous at the Poisson configuration: all counts are finite, no point lies on the fixed cutoff or another independent endpoint threshold, and no overlap decision has equal endpoints. The events E(M) are decreasing in M when defined on the infinite processes, because adding more test intervals adds constraints and a bridge satisfying test coordinates <=M was already within the earlier bridge cutoff. Hence P(E(M))→P(E(infinity)). The localization inequality proves P(D_n)→P(E(infinity)).

For completeness diam(G_n)>=2 and <=3 w.h.p. (the source's Theorem 4.24). The lower bound follows by considering floor(n/2) disjoint labelled pairs, each direct edge missing with probability 1/3 independently. An explicit proof of the upper bound is as follows. Put t_n=log(n)/n. With probability tending to one every send/receive inward reach exceeds t_n, since the union bound for endpoints both in one boundary strip gives O(n t_n²)=o(1). For each boundary s, find a vertex k_s whose R interval covers midpoint and has endpoint within t_n of s, while its S interval covers midpoint. Each such vertex occurs with probability t_n/2, so at least one exists w.h.p. Likewise for each boundary t find j_t with S covering midpoint and endpoint within t_n of t, and R covering midpoint. Every source with boundary s intersects R_k_s; every destination with boundary t intersects S_j_t; and S_k_s intersects R_j_t at midpoint. This gives a walk of length at most three between all vertices (repeated vertices may be removed to give a path). Thus the probability of exact diameter 2 tends to P(E(infinity)) and diameter 3 to its complement.

## 5. Evaluate the infinite-corner event using at most six rectangles

At each boundary view the two independent interval Poisson processes of send and receive points (l,r), intensity 2 for 0<l<r. The minimum right endpoint of a process has tail
    P(min r>u)=exp(−2*area{0<l<r<=u})=exp(−u²).
Thus the four minima are independent a,b,c,d as in §2. Almost surely each minimum is attained uniquely and lies in (0,infinity). Conditional on the minimum r=x, its l-coordinate is uniform on [0,x], and the other points are a Poisson process restricted to r>x. This follows either by the Poisson void formula and Palm conditioning or directly by expressing the process as a Poisson process of right endpoints with intensity 2r dr decorated by independent marks uniform on [0,r]. The processes have infinitely many intervals beyond any prescribed l-threshold almost surely.

For cross-side source-destination pairs, direct overlap is absent. The pair with minimal source reach and minimal destination reach gives the smallest rectangle [0,a]×[0,d] for left-to-right, and [0,c]×[0,b] for right-to-left. Hitting each of these rectangles is necessary and sufficient for reaching all pairs of that boundary type: larger endpoints only enlarge rectangles. The two independent bridge PPPs give success probabilities 1−exp(−4ad) and 1−exp(−4cb).

For a same-side pair with no direct overlap, either r_source<l_destination or r_destination<l_source. For the first case let source minimum right endpoint be a. If any source comes before a given destination, then also the source with min right a comes before it. Among destinations with l>a choose the one with minimum right endpoint B. Then the single disjoint pair with endpoints (a,B) gives a rectangle contained in every other rectangle for this first ordering. Therefore a hit in [0,a]×[0,B] is necessary and sufficient for all such pairs. For the reverse ordering interchange the roles: b is the minimum destination right endpoint, and A is the minimum source right endpoint among sources with l>b. The critical rectangle is [0,A]×[0,b]. All potentially missing same-side pairs fall into one of these two orderings, with equality null. The same bridge process must hit both rectangles. Their areas are aB and Ab and their intersection is [0,a]×[0,b] of area ab. Inclusion-exclusion of the two empty-rectangle events yields F(a,b,A,B). Repeat at the right boundary after reflection, giving F(c,d,C,D). The four bridge processes are independent conditional on the four interval processes, so their success probabilities multiply. This gives (1) once the conditional law of A,B,C,D is established.

For one process with its minimum right endpoint x, ask for the minimum right endpoint of an interval with left endpoint >y. The minimal interval itself qualifies with probability (x−y)_+/x by its uniform left coordinate. If it qualifies the new minimum is x. Otherwise the remaining process is independent PPP on r>x; the points with y<l<r<=z, r>x have total intensity (z−y)^2−(x−y)_+² for z>=max(x,y). Its void probability is the exponential of the negative of that expression. Hence the conditional law of the new min is y+sqrt((x−y)_+²+E). This exactly proves the H definition in §2. Conditional on the four minima, the other interval processes and minimal left coordinates remain independent, so the four H draws are conditionally independent (their thresholds use only the other process's minimum, not its marks). Therefore P(E(infinity)) equals the exact formula. This completes theorem A.

## 6. Universal out-degree and in-degree (Open Problem 4)

Condition on all the receive intervals. Define a_n=min_j r(R_j) and b_n=1−max_j l(R_j). A send interval meets all receive intervals exactly if its left endpoint is <=a_n and its right endpoint >=1−b_n. With probability tending to one a_n<1−b_n. On that event a fresh independent send interval qualifies with probability 2a_n b_n, as its two unsorted endpoints must lie in the two disjoint boundary ranges in either order. Since all send intervals are iid independent of all receive intervals, the conditional probability no qualifying sender exists is (1−2a_n b_n)^n.

By the one-interval version of §3 (or a direct void calculation), (sqrt(n)a_n,sqrt(n)b_n) converges in distribution to independent copies a,b of T. For instance for fixed x,y>=0 the joint survivor is (1−(x²+y²)/n)^n for large n, because the left-short and right-short events for the same interval are disjoint. Therefore the conditional probability of no universal sender converges in law to exp(−2ab); the bounded range [0,1] lets expectations converge. The exceptional ordering event has probability tending to zero. The independent density of a,b is 4ab exp(−a²−b²), giving
    E exp(−2ab)=int_{a,b>0}4ab exp(−(a+b)²) da db
             =4 int_0^infty s³ exp(−s²) ds int_0^1 t(1−t) dt
             =4*(1/2)*(1/6)=1/3.
Here a=st,b=s(1−t), Jacobian s. Thus the universal out-degree probability tends to 2/3, and so does the universal in-degree probability by interchanging send and receive.

If self-loops are deleted, a sender may meet all receive intervals except its own. These extra cases have negligible probability: conditional on S_i=[l,r], the chance R_i is disjoint is q=l²+(1−r)², while meeting all n−1 other receive intervals has probability (1−q)^(n−1). By union bound over i, the probability of at least one such extra case is at most
    n E[q(1−q)^(n−1)]
      <= 2n int_{l,t>=0} (l²+t²) exp(−(n−1)(l²+t²)) dl dt
      = O(1/n),
where t=1−r, and we enlarged the true triangular domain to the quadrant. A polar coordinate calculation gives the stated order. Thus both conventions have the same limit, resolving the source's n-vs-n−1 degree wording.

## 7. Independence number (Conjecture 2)

For the lower bound choose all vertices having S entirely in [0,1/2] and R entirely in [1/2,1]. A vertex qualifies with probability (1/2)^4=1/16 and choices are iid. The set is independent almost surely because there are no endpoint equalities. LLN gives liminf alpha/n>=1/16 in probability, the source's Proposition4.31.

For the upper bound, fix small epsilon>0, and start with any independent vertex set I, allowing it to depend on the entire random graph. For distinct i,j in I, S_i∩R_j is empty, so the individual nonempty intersections J_i=S_i∩R_i are pairwise disjoint. There are at most 1/epsilon of them with length at least epsilon because their union lies in [0,1]. Those of positive length less than epsilon can be removed at cost bounded by the total number of such vertices in the whole graph. Its expected fraction p_epsilon tends to zero as epsilon↓0, and LLN for each fixed epsilon bounds the fraction by p_epsilon+o_P(1), uniformly in I. Intersections of length zero occur with probability zero here by endpoint continuity. Thus after these deletions all remaining vertices have S_i∩R_i empty. Remove also any vertex with either interval having length less than epsilon; fraction lost at most 4epsilon+o_P(1) because the probability an iid-uniform endpoint difference is less than epsilon is 2epsilon−epsilon². At most
    (p_epsilon+4epsilon+o_P(1))n + 1/epsilon
vertices have been lost, uniformly over the choice of I.

For the remaining vertices let U be the union of their send intervals and V the union of their receive intervals. By independence-set property and removal of own intersections, U∩V is empty. Each nonempty component of either finite union of closed intervals has length at least epsilon, so each union has at most 1/epsilon components. The total lengths satisfy |U|+|V|<=1.

Fix an integer grid resolution M, independent of n. Enlarge every component of U,V to its outer interval whose endpoints are multiples of 1/M (rounded outward). Call the resulting unions U',V'. Each is among a fixed finite collection of grid unions; there are at most 2^(2M+1) possible such unions when identified by grid points and open mesh cells; finiteness alone suffices. Their total measure satisfies
    |U'|+|V'| <=1+4/(epsilon M).
Overlaps after enlargement cause no problem. Every remaining vertex lies in the sample subset with S_i contained in U' and R_i contained in V'. For any fixed U',V' the probability of this event is at most |U'|² |V'|², since both unsorted endpoints of S_i must belong to U', and both unsorted endpoints of R_i to V'. This bound holds even for disconnected sets (the reverse implication is not assumed). Thus it is at most ((1+4/(epsilon M))/2)^4 by AM-GM. The ordinary LLN simultaneously over the finitely many grid choices shows that, with probability tending to one, all such subsets have size at most n times this bound plus o_P(n), uniform over the adaptively chosen I. Combining the deletions yields
    alpha(G_n)/n <= (1+4/(epsilon M))^4/16 + p_epsilon+4epsilon+o_P(1)
for fixed epsilon,M. Let n→infinity, then M→infinity, then epsilon↓0. This proves the required upper bound in probability and hence Conjecture 2. If independent sets also exclude loops, the proof is unchanged, with initial overlap deletions unnecessary.

## 8. Checks and prior

Direct primary source excerpts:
- Dissertation cover PDF p1, author Elizabeth Honda Reiland, JHU May 2019.
- Printed p10 (PDF19), type-II loops from self send/receive overlap; printed pp58–59 (PDF67–68), edge probability2/3 and model.
- Printed pp90–91 (PDF99–100), Theorem4.24 diameter2 or3 and independent uniform interval endpoints.
- Printed pp69–74 (PDF78–83), Prop4.13 exact finite universal-degree integral and lower/upper discussion.
- Printed pp102–103 (PDF111–112), Prop4.31 independent-set lower n/16+o(n).
- Printed pp107–108 (PDF116–117), exact Open Problems3,4 and Conjecture2.

Conventional source-title/author/type-II diameter, universal degree and independent set searches on December 26, 2026 found only the dissertation and unrelated undirected interval graphs, interval-catch digraphs, and general geometric models. Specialist prior art not exhaustively checked; novelty remains provisional. The use of Poisson limits, order statistics, LLN, and finite grids is classical; specific source answers are the claimed contribution. No claim of solving the type-I diameter conjecture, exact finite-n degree or independence laws, or a closed elementary form of p_2.

Independent arithmetic simulation of formula (1), purely to check scale: using a 32-bit linear congruential generator seed 0x53A76211, update seed=(1664525*seed+1013904223) mod 2^32, uniform=(seed+.5)/2^32, draw T=sqrt(−log U), H as defined in §2, 2,000,000 simulated tuples. Numerically stable evaluation F=1−e^(−4xy)+e^(−4xy)(1−e^(−4x(Y−y)))(1−e^(−4y(X−x))). Sample mean .56558135, nominal Monte Carlo standard error .00021544. This is not a certified interval or external computation; the exact mathematical result is the expectation in (1).
