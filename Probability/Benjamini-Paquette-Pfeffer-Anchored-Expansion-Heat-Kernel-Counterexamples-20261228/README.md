# Anchored expansion does not imply stretched-exponential return decay in stationary random graphs: sharp quenched phases on reversible decorated trees

Two independent mathematical/source audits passed; historical priority and external review remain provisional. The result concerns the heat-kernel open question of Itai Benjamini, Elliot Paquette and Joshua Pfeffer, *Anchored expansion, speed and the Poisson–Voronoi tessellation in symmetric spaces*, Ann. Probab. 46 (2018), 1917–1956, DOI 10.1214/17-AOP1216. It is a negative answer even among reversible random trees with finite all positive degree moments and exponential ball growth, plus exact alternative logarithmic and stretched-exponential rates on an explicit family. No negative claim about positive speed.

## 1. Source and claims

Direct arXiv:1409.4312v2 PDF https://arxiv.org/pdf/1409.4312, printed p.2 Eq. (2), lines 70–76, describes Virág's heat-kernel upper bound e^{-alpha n^{1/3}} for p^n(x,y), all sufficiently large n and all y, on a bounded-degree graph with positive anchored expansion. On printed p.7, lines 360–364, the authors ask whether that bound extends to stationary random graphs with positive anchored expansion without bounded degrees. The final 2018 article's full-text indexed reproduction (https://www.academia.edu/182052232/Anchored_expansion_speed_and_the_Poisson_Voronoi_tessellation_in_symmetric_spaces) retains the verbatim same heat-kernel question. The DOI/publisher is authoritative for bibliographic identity; the arXiv v2 and reproduced final question agree. We target this specific heat question, not the adjacent positive-speed question or harmonic-measure conjectures.

For a random locally finite connected rooted graph, stationarity means invariance in distribution when rerooted at one step of simple random walk; reversibility is symmetry in law of the birooted oriented edge (see source p.1). Its anchored expansion constant uses edge boundary divided by the sum of degrees, over growing finite connected sets containing the root. The kernel p_n^G(x,y) is conditional on the realized graph, i.e. quenched. We disprove even the on-diagonal special case p_{2n}^G(x,x), and obtain the stronger exact order of log inverse return for all sufficiently large even times.

**Theorem.** For each of the degree-law families defined below there is a stationary reversible random infinite unweighted locally finite **tree** (G,rho) with anchored expansion i*(G)≥1/6 a.s. and at most exponential ball growth a.s. Almost surely, for each fixed vertex x of the realized tree,

     −log p_{2n}^G(x,x) = Theta( Phi(n) ),     n→infinity,        (1)

with positive finite constants (allowed to depend on the graph and x) and full even-time quantifier. The alternatives are:

(A) Phi(n)=(log n)^gamma for every gamma≥1. If gamma=1, choose a fixed b>log 2 in the degree law, ensuring finite first moment. If gamma>1 the stationary root degree has all finite positive moments.

(B) Phi(n)=n^{beta/(beta+2)} for every beta>0. The stationary root degree has a stretched exponential moment E exp(c deg(rho)^beta)<infinity for some c>0.

In particular case (A) with gamma=2 has all moments, exponential growth, and decay exactly of order exp(−Theta(log² n)) on the logarithmic scale, contradicting **every** stretched-exponential upper bound, even on the diagonal. Case gamma=1 yields polynomial upper and lower bounds (no claim of an exact polynomial exponent). Case (B) contradicts the source exponent 1/3 whenever 0<beta<1, even with that stretched-exponential degree moment. The value beta=1 recovers 1/3 in this particular model family; no universal upper bound from finite exponential degree moments on arbitrary stationary graphs is asserted.

These are lower and upper asymptotic orders of the negative logarithm, not equality of leading constants. The tree is bipartite, so p_{2n+1}(x,x)=0, and no finite odd-time log law is intended. A failure on even times is sufficient to refute Eq. (2).

## 2. Core tree, degree laws, exact stationary rooting

Let nu be a probability on integers D≥3 with

    nu(3)=3/4,
    nu(2^j)=c_0 exp(−h(j)),  j≥2,

and no other atoms. The positive c_0 normalizes the latter masses to 1/4. Set h(j)=b j^gamma, gamma≥1, b>0 and b>log 2 if gamma=1, for case (A); set h(j)=2^{beta j}, beta>0, for (B). Then m:=E_nu D is finite and >3; in (A) gamma>1 all moments are finite, in (B) a suitable exp(c D^beta) moment is finite. All statements below are for these fixed parameters, not uniform joint limits.

Take the classical augmented Galton–Watson (AGW) rooted core (T,o): the root has D+1 independent ordinary Galton–Watson descendant branches, where D has law nu; every other vertex has D independent children away from o, with independently sampled D of law nu. In the underlying unrooted T every core degree is at least 4. This AGW law is stationary/reversible for SRW on T: choose a uniform neighbor of o, then remove that edge; each of the two rooted halves is an independent ordinary Galton–Watson tree of law nu. Reversing the oriented edge exchanges the two halves. This is the classical Lyons–Pemantle–Peres 1995 theorem 3.1, direct primary PDF https://www2.math.upenn.edu/~pemantle/papers/ergodictrees.pdf#page=6, and the preceding argument supplies it here in the needed case.

For each v∈T attach one private pendant path of length d_T(v), with vertices v_1,...,v_d, joined v-v_1-v_2-...-v_d. Denote the decorated tree by G and the cluster C_v={v,v_1,...,v_d}. Its full G-degree sum is exactly

    sum_{z∈C_v} deg_G(z) = (d+1) + 2(d−1)+1 = 3d.           (2)

In particular core vertex degree rises by only 1. Given augmented rooted T, sample rho∈C_o with probabilities deg_G(rho)/(3d_T(o)), then forget all extra labels and old root. We verify directly that this is the stationary reversible rooting for the decorated graph; there is no undefined infinite uniform root.

For a directed edge of the decorated graph, sampled by starting at rho and taking a uniform neighbor, there are two possibilities. Given rooted T, for each directed internal edge of C_o the probability is exactly 1/(3d_T(o)) by cancellation of the originating degree, and its reversal receives the same probability. Each base edge directed from o to a neighbor of o also receives probability 1/(3d_T(o)); the total probability of this case is universally 1/3, and conditional on that case the old rooted T law stays AGW and the chosen neighbor is uniform among its core neighbors. Since the decoration is an equivariant function of unrooted T and AGW base oriented edge is reversible, these directed edge laws are symmetric. Combined with the internal edges, the full law (G,rho,X_1) is symmetric under swapping its marked vertices. Thus SRW stationarity follows. Equivalently one could unbias the core root by inverse degree to get the standard unimodular GW law, bias by vertex cluster size, choose a uniform new vertex, and re-bias by decorated degree. The direct construction avoids this separate mass-transport step. If desired the inverse-degree transform of our stationary reversible law is unimodular by the standard equivalence in BPP source; no unimodular normalization issue enters the proof.

Under this rooting deg_G(rho)≤D+2 for D at the old core root, so the asserted moments follow immediately from nu (and indeed rho falls at the old core with a probability bounded below, but only the upper is needed here).

## 3. Anchored expansion and volume growth

For every finite connected set S in G meeting the core, K=S∩T is nonempty, finite and connected in the tree T. Every vertex of S outside the core is in the private pipe of a vertex in K (connectedness forces it). The core edges leaving K are also edges leaving S. Since the induced connected core subgraph is a tree,

   |partial_G S| >= |partial_T K|
      = sum_{v∈K} d_T(v) − 2(|K|−1)
      >= (1/2) sum_{v∈K} d_T(v),

using all d_T(v)≥4. Meanwhile by (2), Vol_G(S)≤3 sum_{v∈K}d_T(v). Therefore |partial_G S|/Vol_G(S)≥1/6. For any root x in a private pipe, all sufficiently large connected sets containing x must meet the core since that pipe is finite. This proves the anchored lower bound at every vertex of every realization.

Exponential ball growth under AGW follows from finite m. The expected number of core vertices at distance r≥1 is (m+1)m^{r−1}; the offspring variables at such a generation are independent of the number in that generation, so the expected sum of d_T(v) over distance r is at most C m^r. Hence for some finite deterministic C, the expected sum of cluster sizes (1+d_T(v)) over all v at core distance ≤r is at most C m^r. The decorated ball about o of radius r is contained in this union of clusters. Markov's inequality for any M>m and Borel–Cantelli give |B_G(o,r)|≤M^r eventually almost surely (a random finite multiplicative constant suffices). Any other fixed center is at a finite distance, so the same exponential growth property holds for all vertices, including the random decorated root. The same argument gives exponential volume growth of degree sums using (2). In fact our core has minimum degree 4, so there is also at least exponential growth, though only the upper is needed.

## 4. Abundance of large pipes at cheaply reachable endpoints

We show that all sufficiently large dyadic target sizes occur at depths with controlled path transition probabilities. Use an arbitrary inherited independent ordering of children in the rooted AGW construction, later ignored. A non-root core vertex is good if its sampled D=3, equivalently d_T=4. At a good vertex let its first two children be candidate good descendants and reserve the third child as a probe, never used in the good-descendant process. Keep a candidate child only if good. From a good seed this gives a Galton–Watson good subtree with offspring Binomial(2,3/4), mean a=3/2. The event of its infinite survival has positive probability. On survival its size Z_r in generation r satisfies Z_r≥a_0^r eventually almost surely for each fixed 1<a_0<a. For this elementary bounded-offspring statement the normalized martingale Z_r/a^r is bounded in L² (sum of normalized conditional variance increments finite) and converges with mean 1; the branching property gives that probability of zero limit solves the offspring generating-function fixed point, and since it is not 1 it equals the extinction probability. Thus the limit is positive on survival.

Almost surely some surviving good subtree is reachable at finite distance from the old root. For example, follow an infinite ray by taking the first child at each step (there are always at least three children). At each ray vertex outside the original root, its second child's independent forward tree is disjoint from the ray and the other such side trees. The event that this child is good and its retained good-descendant process survives has one constant positive probability, independently over these trees. Thus at least one succeeds almost surely by Borel–Cantelli.

Fix any such seed in a realized graph. More formally, for each of the countably many possible seeds of the construction, condition on its entire good process and its survival. Given that process, the reserved probes at every retained vertex have independent fresh D samples of law nu, since no probe's degree or descendants enters the good process. This also holds for a seed determined using only good-subtree survival. Taking a countable intersection proves the following eventual property for every surviving seed, so no selection issue remains.

For each j≥2 choose integer

       r_j=ceil(C_1 h(j)),

with C_1>1/log a_0, enlarged if necessary. Conditional on the surviving good tree, for large j the generation has at least a_0^{r_j} vertices, and each probe independently has D=2^j with probability c_0 exp(−h(j)). The chance that none does is at most

       exp{−c_0 exp( r_j log a_0 − h(j))},

summable over j, since h(j)≥c j eventually in both cases. Conditional Borel–Cantelli yields that for every sufficiently large j a probe w_j with D=2^j exists, at core distance r_j+1 from the chosen good seed. Its core degree, hence private pipe length, is exactly M_j=2^j+1.

For every fixed x in G, concatenate a fixed finite path from x to the good seed and the good-subtree path followed by the terminal probe edge. This may not be geodesic, but is a prescribed legal path of length ell_j=r_j+O_x(1) to w_j, with transition probabilities along the variable portion from good core vertices exactly 1/5. The fixed initial route contributes a positive quenched constant. On reverse traversal, the first departure from w_j contributes 1/(M_j+1) and the remainder of the variable route again has transition factor 1/5 at each good vertex, with another fixed positive factor. Any finite overlaps of the initial route with the eventual route are harmless since we prescribe a walk, not a self-avoiding path.

## 5. All even-time lower heat-kernel bound

Consider the private pipe at w of length M≥4, with positions 0=w,1,...,M. In its interior positions 1,...,M−1, SRW is the ordinary line walk with each direction probability 1/2. Kill the walk if it hits 0 or M. The finite transition operator on 1,...,M−1 is symmetric and has normalized sine eigenfunctions, eigenvalues cos(pi k/M), k=1,...,M−1. Thus at even t≥0, all eigenvalue powers are nonnegative and isolating the first term gives

   P_1(X_t=1, X_0,...,X_t∈{1,...,M−1})
      >= (2/M) sin²(pi/M) cos^t(pi/M)
      >= c M^{-3} exp(−C t/M²),                       (3)

with deterministic c,C>0, uniformly M≥4. The last estimate uses sin(pi/M)≥2/M and log cos(pi/M)≥−C/M². This lower bound remains valid in the actual pendant pipe since every such path avoids its reflecting endpoint.

Start at x. Prescribe the route of length ell_j to w_j, enter position 1 with probability 1/(M_j+1), spend an even t doing the event (3), step back to w_j with probability 1/2 and retrace the route. All steps are legal SRW moves; where route segments overlap, their chronological probabilities still multiply. For n_even=t+2ell_j+2 this gives

   p_{n_even}^G(x,x) >= c_x 5^{-2r_j} M_j^{-5}
                         exp(−C n_even / M_j²).        (4)

Constants may absorb fixed route length and factors. For any sufficiently large even n_even select j as below, so t=n_even−2ell_j−2 is automatically even and nonnegative. Case (A): j=floor(log_2 sqrt(n_even)), so M_j comparable to sqrt(n_even), r_j=O((log n_even)^gamma)=o(n_even). Formula (4) gives p_{n_even}≥exp(−C_x (log n_even)^gamma), using gamma≥1. Case (B): j=floor(log_2 n_even^{1/(beta+2)}), so M_j comparable to n_even^{1/(beta+2)}, r_j=O(n_even^{beta/(beta+2)})=o(n_even). Both route and killed-diffusion costs in (4) are then O(n_even^{beta/(beta+2)}), giving the matching lower. Every sufficiently large integer j is available by §4, so this is an all-large-even-time estimate, not just subsequences.

## 6. Matching upper bound via embedded core chain and maximum pipe length

First control max pipe length in the core r-ball,

       M_max(r)=max {d_T(v): dist_T(o,v)≤r}.

For case (A), nu(D≥t)≤C exp(−c(log t)^gamma) for sufficiently large t (the dyadic atom tail has this bound since h(j)=b j^gamma). In case (B), nu(D≥t)≤C exp(−c t^beta). At each ordinary GW generation the expected count of vertices with D≥t is the expected generation size times this probability, because their offspring marks have not determined that generation's membership; the root has the same D law but extra degree 1. Hence

   P(M_max(r)>t) ≤ C m^r nu(D+1>t).

Choose a sufficiently large deterministic C_2 and t=exp(C_2 r^{1/gamma}) in (A), or t=C_2 r^{1/beta} in (B). The probabilities are summable over r. Borel–Cantelli gives, almost surely for all large r,

   M_max(r) ≤ exp(C_2 r^{1/gamma})    in (A),
   M_max(r) ≤ C_2 r^{1/beta}          in (B).            (5)

Now start SRW on G at the old core root o. Count only traversals of core edges. Define T_0=0, T_j the time of the j-th actual core-edge move, and Y_j=X_{T_j}. A visit to a core vertex v of degree M+1 in G consists of a geometric sequence of attempts: each attempt chooses one of the M core neighbors with probability M/(M+1), uniform among them on success, or the private pipe entrance with probability 1/(M+1). A failed attempt is an excursion returning to v in finite time because the pipe is finite. On restarting, choices are fresh. Thus Y is exactly SRW on the unweighted core T. The destination of the final successful attempt is independent of the preceding excursion count and lengths at that visit. No independence between different waiting times beyond the ordinary strong Markov property is needed.

Core return probabilities have a uniform exponential upper bound. Every step of Y toward its starting root has probability at most 1/4 since the core is a min-degree-4 tree, while other steps away increment distance. The number of toward-root steps can be coupled from above with a Binomial(j,1/4) variable using independent uniforms. Returning at time j requires exactly j/2 such steps; a Chernoff bound gives P_o^T(Y_j=o)≤a_1^j for some deterministic a_1<1, all j≥1 (odd times zero).

We also need a uniform exponential moment for an individual core waiting time when all relevant pipe lengths ≤M_*. The expected time to hit its base 0 from position i in a reflected line pipe of length M≤M_* is i(2M−i)≤M_*². This follows by solving the nearest-neighbor expected hitting-time difference equation with m_0=0 and m_M=1+m_{M−1}. Restart Markov's inequality after intervals of 2M_*²: for every initial pipe position and integer l≥0, P(H>2l M_*²)≤2^{-l}. It follows that, for sufficiently small deterministic c>0,

       e^{theta} E exp(theta H) ≤2,   theta=c/M_*²,

uniformly in M and starting position (bound the expectation by a geometric series or integrate the tail; the bound tends to one uniformly as c↓0). By the geometric attempt representation, the conditional moment for W, the time until the next core edge move starting from v, is

  E exp(theta W)
      = [ (M/(M+1)) e^theta ] /
        [ 1−(1/(M+1)) e^theta E_1 exp(theta H) ]
      ≤ 2,

by choosing c small (denominator≥1−2/5=3/5, numerator≤e^c). Failed attempt time is 1+H, successful attempt one step; this formula is exact. We may take M_*=M_max(k) for all of the first k core moves, since their starting vertices lie within core distance k of o. Iterating the conditional moment via the strong Markov property yields

       P_o^G(T_k>n) ≤ 2^k exp(−c n/M_max(k)^2).         (6)

If X_n=o and at least k core edges have been traversed by time n, then Y_j=o for some j≥k: while in a core vertex or its private pipe the latest core position is the owner, and at X_n=o that owner is o. The union bound and core return estimate give at most sum_{j≥k}a_1^j≤C a_1^k. If fewer than k actual core moves have occurred, then T_k>n. Therefore

       p_n^G(o,o) ≤ C a_1^k + 2^k exp(−c n/M_max(k)^2).      (7)

In case (A), choose k=floor(epsilon (log n)^gamma), with fixed sufficiently small epsilon>0 depending on C_2. By (5), M_max(k)^2≤n^{1/2} eventually. The second term in (7) is then ≤exp(k log2−c sqrt(n)), negligible compared to exp(−c' k), so p_n≤exp(−c'' (log n)^gamma) eventually. In case (B) choose k=floor(epsilon n^{beta/(beta+2)}). By (5),

      n/M_max(k)^2 >= C_2^{-2} n/k^{2/beta}.

With epsilon sufficiently small, c C_2^{-2} n/k^{2/beta}≥(log2+1)k, so second term≤e^{-k}. Both terms in (7) then give exp(−c'' n^{beta/(beta+2)}). The upper bounds hold over all n, but we interpret log inverse only at even n.

For every fixed x, choose a fixed finite path of length d from o to x, with positive probability b_0 to follow it and positive b_1 to reverse it (conditional on G). By the Markov property, p_{n+2d}^G(o,o)≥b_0 b_1 p_n^G(x,x). Thus the upper bound transfers to x with changed constants. The order functions at n+2d and n are asymptotically equivalent. Together with §5, this proves (1) simultaneously for every x on the rooted-tree realization (countably many vertices and the proof of the random properties did not depend on x). The law of the random decorated root is exactly the stationary law of §2, so no distinction between a.s. old root and a.s. stationary root obstructs the conclusion.

## 7. Scope, prior and review status

Virág, *Anchored expansion and random walk*, GAFA 10 (2000), arXiv:math/0102199, Thm1.2 and §6, directly proves the optimal 1/3 exponent for bounded geometry; his examples with long pipes already motivate the slow heat mechanism. We explicitly credit Virág's bounded-degree theorem and pipe examples, and do not claim invention of trapping by pipes or of the sine-chain eigenbasis. The new geometric idea is balancing an arbitrarily long pipe by **the same incident core vertex's arbitrarily large degree**, preserving a uniform anchored volume ratio under a stationary rooted law. The embedded core/excursion and rare-degree argument then permits exact tail-dependent quenched heat decay and disproves the source extension. AGW stationarity is the classical Lyons–Pemantle–Peres 1995 result cited in §2; finite-volume spectral decomposition and bounded-offspring martingale are standard.

The source separate positive speed theorem under exponential growth remains consistent with our examples, and in fact applies to them. No claim to remove its exponential growth hypothesis. The source asks the heat extension for general stationary anchored graphs, not specifically the Poisson–Voronoi or Delaunay graphs, and our counterexample does not assert a slow heat kernel for those special spatial models. All extra conclusions are explicitly in this constructed family; no general optimality claim over stationary graphs with a given degree moment.

Direct current prior checks: repository source-ID 1409.4312 search no match; broad anchored expansion/heat kernel returned unrelated archived or other model results, no analogous counterexample. World Research State live catalog 13,749 works/13,943 versions, exact source ID 0 matches, anchored expansion broad 16 titles including adjacent hyperbolic bounded-cell/anchored-controls paper but no heat-kernel counterexample. Diderot live anchored expansion no matching paper among 330. Conventional searches combining BPP, anchored expansion, stationary random graphs, heat kernel, counterexample, unbounded degree, Galton–Watson and pipe terms retrieved Virág classical work, original source and related anchored expansion papers, but no matching result. Additional indexed registry search found no exact target. The historical priority remains provisional; this proof and exact citation are proposed for independent review only.


[Hypercube audit](Audit-Hypercube.md) · [Geometry audit](Audit-Geometry.md).
