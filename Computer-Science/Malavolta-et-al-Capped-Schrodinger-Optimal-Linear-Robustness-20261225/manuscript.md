# Linear quantitative robustness of capped Schrödinger theory and geometric-capacity transport projections

**Internally mathematically reviewed manuscript, December 25, 2026.** We strengthen the recent capped Schrödinger hidden-variable theory robustness estimate from a fractional power of the input perturbation to a dimension-dependent *Lipschitz* estimate. The main result is a general finite-dimensional stability theorem for separable strictly convex divergence projections with geometric capacities. The proof uses an active-capacity comparison on alternating cycles; it applies even with zeros in weights and marginals or changing supports. No claim of external acceptance, formal verification, or polylogarithmic-in-dimension strong robustness.

## 1. Source and the main results

G. Malavolta, H. Nieuwboer, A. Ramachandran, M. Walter, *Robustness of Hidden-Variable Theories and Matrix Scaling*, arXiv:2609.14519v1 (13 September 2026), https://arxiv.org/pdf/2609.14519 , Theorem 1.3 disproves Aaronson's original polynomial robustness conjecture for **uncapped** Schrödinger theory, including fixed support. Theorem 1.4 introduces and proves robustness of its capped replacement, Definition 4.1, equation (4.1), feasibility Lemma 4.1, and quantitative Theorem 4.5 (physical PDF pp. 16–17). This last estimate is

    ||P_CST(rho,U)-P_CST(rho',U')||_1 <= 5N delta^(1/8),

when both the density-matrix and unitary perturbations have entrywise max norm at most delta. We strengthen this estimate for the *same* already-defined capped theory; no first robustness proof or first original named conjecture resolution is claimed.

The paper's Lemma 4.3 (physical PDF pp. 14–15) gives a flow-theoretic transportation-polytope projection bound using acyclic discrepancy graphs. We use the same elementary topological-order estimate, explicitly credited. The new step is to show that, **between two optimizers for different weights and capacities**, trimming a small, carefully weighted part of the discrepancy suffices to eliminate all directed cycles, and that the trimmed mass is Lipschitz in the original marginals and weights despite square roots in the capacities. This bypasses the objective-value continuity and square-root estimates in the original Theorem 4.5 proof.

Let m,n>=1. Index rows by j in [m], columns by i in [n]. Let p,p' be column probability vectors, q,q' row probability vectors. Let K,K' be nonnegative finite m-by-n matrices, lambda>0 fixed. Define

    C_ji = lambda K_ji sqrt(p_i q_j),
    D_ji = lambda K'_ji sqrt(p'_i q'_j).                     (1)

The feasible sets consist of matrices P,Q with nonnegative entries, respective marginals (p,q), (p',q'), and entrywise bounds P<=C, Q<=D. Assume both sets are nonempty; no common support or strictly positive marginals are required.

For any fixed strictly convex function f:[0,infinity)->R, continuous at zero and continuously differentiable on (0,infinity), define

    Phi_K(P) = sum_{K_ji>0} K_ji f(P_ji/K_ji).

Every zero weight forces a zero corresponding entry by (1), and is omitted. The relevant divergence is f(x)=x log x, f(0)=0, for which Phi_K(P)=sum P_ji log(P_ji/K_ji). The general assumptions include this. Each feasible polytope is compact, and strict convexity gives a unique minimizer there: any two different feasible matrices differ on an entry with positive K, where its term is strictly convex.

Write

    d = ||p-p'||_1+||q-q'||_1,
    E = ||K-K'||_F,
    v = m+n,

where ||.||_1 for a matrix is the sum of absolute entries and ||.||_F its Frobenius norm.

**Theorem 1 (geometric-capacity divergence Lipschitz bound).** Let P,Q be the unique minimizers of Phi_K, Phi_K' on the respective feasible sets above. Then

    ||P-Q||_1 <= [(3v-1)/2] d + sqrt(2) lambda v E.           (2)

This remains valid on the whole closed feasible parameter region, including zero entries, changing support, and nonunique dual variables. It has no lower bound on any positive matrix entry or on the margins. The linear dependence on v of the marginal term is optimal in order for general nonnegative weights and geometric capacities (Section 5).

**Theorem 2 (sharper robustness of existing CST).** In the source definition p_i=rho_ii, q_j=(U rho U^*)_jj, K_ji=|U_ji|, lambda=2, f(x)=x log x, and similarly for primed inputs. Source Lemma 4.1 provides feasibility for all density matrices and unitaries of size N. Consequently, with E_U,Frobenius=||U-U'||_F,

    ||P_CST(rho,U)-P_CST(rho',U')||_1
    <= (3N-1/2)(2||rho-rho'||_tr + 2||U-U'||_op)
       + 4 sqrt(2) N ||U-U'||_F.                           (3)

Here the trace norm is the Schatten 1 norm, the operator norm is the spectral/operator 2 norm, not the entrywise norms. In particular for entrywise max norm perturbations of both inputs at most delta,

    ||P_CST(rho,U)-P_CST(rho',U')||_1 <= 18 N^(5/2) delta.  (4)

The output is precisely the existing source joint probability law, not a new hidden-variable theory. The bound is Lipschitz in perturbation size, with polynomial dimension dependence; the exponent 1 is optimal, in the sense that no bound O_N(delta^(1+eta)) for any eta>0 holds on all inputs even at fixed N>=2. The constants in N are upper bounds; no optimality in their dimension dependence is claimed for quantum inputs. This is not the notion of *strong robustness* in Appendix A.3 of the PDQP paper, which asks for only polylogarithmic dimension dependence; no DQP lower bound follows from this result.

## 2. Weighted edge trimming

Write Z=P-Q. Build a directed bipartite graph on column vertices i and row vertices j: when Z_ji>0 orient the (i,j) edge from column to row, and when Z_ji<0 orient row to column. Assign it mass |Z_ji|. No edge has both orientations. Its inflow minus outflow vector consists of the row differences q-q', and the negatives of the column differences p-p'. Thus the sum of absolute divergences is d.

Write

    W_ji = max(sqrt(p_i q_j),sqrt(p'_i q'_j)).

We now remove a nonnegative amount at most |Z_ji| from each edge, preserving the original edge orientation if any mass remains. The rule is:

* If Z_ji>0 and either p'_i or q'_j is zero, remove the full mass Z_ji.
* If Z_ji<0 and either p_i or q_j is zero, remove the full mass -Z_ji.
* On a remaining positive edge Z_ji>0 with p'_i,q'_j>0, define

    tau_ji = lambda |K_ji-K'_ji| W_ji
             + Q_ji |p_i-p'_i|/(2p'_i)
             + Q_ji |q_j-q'_j|/(2q'_j).                    (5)

  Remove min(Z_ji,tau_ji).
* On a remaining negative edge Z_ji<0 with p_i,q_j>0 define

    tau_ji = lambda |K_ji-K'_ji| W_ji
             + P_ji |p_i-p'_i|/(2p_i)
             + P_ji |q_j-q'_j|/(2q_j),                      (6)

  and remove min(-Z_ji,tau_ji). Zero discrepancies carry no edge.

Let R be the total removed mass. We will show

    R <= d + sqrt(2) lambda E.                              (7)

First note that on a positive edge removed by the first bullet, Q_ji=0. Its removed mass P_ji can be charged to the total p_i on a zero p'_i column, or the total q_j on a zero q'_j row, or both for an upper bound. Summing over these zero-margin sets is bounded by the corresponding terms |p_i-p'_i| and |q_j-q'_j|. The negative edges removed by the second bullet have the symmetric bound with zero p_i or q_j. If both corresponding margins are zero, no discrepancy is possible. Summing the zero-margin contributions thus consumes at most the part of d arising from row or column indices where one margin is zero.

For each column index i where p_i and p'_i are both positive, the sum of its column-dependent terms in (5)–(6) over all eligible edges is at most

    |p_i-p'_i|/2 [sum_j Q_ji/p'_i + sum_j P_ji/p_i]
       = |p_i-p'_i|.

Here the actual positive and negative edge sets can be enlarged to all rows because the terms are nonnegative. The analogous row-coordinate bound is |q_j-q'_j| whenever both row margins are positive. If p_i=0 or p'_i=0, then no nonzero discrepancy in that column is eligible for (5)–(6): all have already been removed by the first or second bullet. Same for the row indices. Therefore the previous zero-margin charges and these positive-margin charges together are bounded by d (they range over disjoint row/column index subsets, with simple overcounting of doubly assigned entries allowed).

The remaining part of the trimming bound is at most lambda sum |K-K'| W <=lambda E ||W||_F by Cauchy-Schwarz. Since sum_{ji} p_iq_j=sum p'_i q'_j=1, sum W_ji² <=2, so this is at most sqrt(2)lambda E. This proves (7).

## 3. Residual discrepancy graph is acyclic

The following local facts hold on every positive residual edge (one with Z=P-Q>tau of (5)); suppress its indices. The reverse of all statements holds on negative residual edges by interchanging P,K,p,q,C with Q,K',p',q',D.

(a) Both K,K' are positive. Indeed P>Q>=0 gives K>0. If K'=0 then Q=0 and P<=lambda K sqrt(pq)<=lambda |K-K'| W<=tau, contradicting Z>tau. (We have already removed any zero opposite marginal.) Also p,q>0 since P>0.

(b) The ratio P/K is strictly larger than Q/K'. To see this when K<=K', use P>Q and positivity of weights. When K>K',

    (Q/K')(K-K') <= lambda sqrt(p'q') |K-K'| <= tau,

by Q<=D. Since P-Q>tau, we have P>Q+(Q/K')(K-K')=K Q/K'. This is the desired strict inequality. It holds also when Q=0.

(c) The smaller entry is strictly below its own cap, Q<D. Otherwise Q=D, and since p',q'>0 and K'>0 we have D>0. The geometric mean g(p,q)=sqrt(pq) is jointly concave on the positive quadrant (with continuous extension to its boundary). Its tangent at (p',q') gives, for nonnegative p,q,

    sqrt(pq)-sqrt(p'q')
      <= (sqrt(p'q')/(2p'))(p-p')
       + (sqrt(p'q')/(2q'))(q-q').

Equivalently this is AM-GM applied to p/p' and q/q'; it does not require either difference to have a sign. Consequently

    C-D
      =lambda (K-K')sqrt(pq) + lambda K'[sqrt(pq)-sqrt(p'q')]
      <=lambda |K-K'| W + D (p-p')/(2p') + D (q-q')/(2q')
      <=tau,

where the last inequality uses Q=D and replaces signed differences by magnitudes. Then P-Q<=C-D<=tau, a contradiction. Thus Q<D, permitting a small increase in Q; P>Q>=0 permits a small decrease in P.

On every negative residual edge, the same reasoning says both weights positive, P/K<Q/K', P<C, and Q>0.

Suppose a directed cycle existed after trimming. It is enough to consider a simple directed cycle, necessarily even and alternating positive and negative original discrepancies in the bipartite orientation. Let A_cycle be the signed array with +1 on positive edges of the cycle, -1 on the negative ones, zero outside. Every row and column sum of A_cycle is zero, because the cycle enters and leaves each participating vertex once and the two incident signs are opposite.

For sufficiently small t>0, form

    P_t=P-t A_cycle,  Q_t=Q+t A_cycle.

These arrays have precisely their original marginals; all cycle coordinates stay nonnegative and below their own caps by fact (c) and its reverse, and by choosing t smaller than the entries actually reduced. All other coordinates are unchanged. Hence they are feasible. For every positive edge, at t=0 the ratio P/K exceeds Q/K'; by continuity the inequality between (P-t)/K and (Q+t)/K' persists for sufficiently small t>=0. On every negative edge the reverse ratio inequality persists for (P+t)/K and (Q-t)/K'. Choose one positive t bound valid for the finitely many edges on the cycle, also satisfying feasibility.

On a positive cycle edge and 0<t within this bound, the derivative of the sum of the two edge objective terms as a function of t is

    -f'((P-t)/K)+f'((Q+t)/K') < 0.

On a negative cycle edge it is

    f'((P+t)/K)-f'((Q-t)/K') < 0.

Strict negativity follows from strict convexity and differentiability of f, which gives strictly increasing f' on (0,infinity): equal derivatives at two distinct positive arguments would imply affinity of f on the intervening interval. Every argument of f' is positive for t>0 small; if a smaller entry was initially zero, the derivative at t=0 itself is not needed. Objective terms are continuous down to t=0 because f continuous at zero and the weights are positive on the cycle. Thus for t>0 the sum of the two entire objectives strictly decreases from its value at t=0 (by strict decrease on (0,t] and continuity). But P,Q individually minimize their own objectives over their respective feasible sets, so the sum cannot decrease on the two feasible competitors. Contradiction.

The residual directed bipartite graph is therefore acyclic. This reasoning is the key new stability step: comparing objective derivatives using the **original weights** K,K' instead of capacity matrices C,D avoids a square-root dependence on marginal variations. The weighted trimming choices make all cap constraints feasible even when caps are active and ensure strict ratio separation. No nonsingular KKT system or differentiability of optimizers is assumed.

## 4. Topological flow bound and proof of Theorem 1

Apply the elementary acyclic graph estimate used in source Lemma 4.3 to the residual masses. For completeness, number the v=m+n vertices in a topological order v_1,...,v_v, so every edge v_a->v_b has a<b. With flow mass h_e, let Delta_b be inflow minus outflow at v_b. Then sum_b Delta_b=0 and

    sum_e h_e
      <= sum_{e=v_a->v_b} (b-a)h_e
       = sum_b b Delta_b
       = sum_b [b-(v+1)/2] Delta_b
      <= (v-1)/2 sum_b |Delta_b|.

Initially the divergence L1 magnitude was exactly d. Removing flow of mass R changes the divergence by L1 at most 2R, since removing mass x on an oriented edge changes the divergences of its two endpoints by opposite amounts ±x. Consequently the residual mass is <=(v-1)(d+2R)/2. Adding back the removed mass,

    ||P-Q||_1 <= R+(v-1)(d+2R)/2
                = (v-1)d/2+v R
                <= (3v-1)d/2+sqrt(2)lambda v E,

by (7). This proves Theorem 1. It applies to any nonempty feasible sets for each instance, without assuming feasible sets overlap or share support. Dimension m+n=2 also fits the inequality (indeed only one entry and probability margins then make the actual difference zero).

## 5. Linear dimension order for general weights cannot be removed

For N>=2 take N rows and N columns. Put weights K=K'=1/lambda on the edges of the alternating path

    row1 - col1 - row2 - col2 - ... - col(N-1) - rowN,

zero elsewhere, with column N isolated. Let P put mass 1/(2N-2) on each of the 2N-2 edges. Let Q put the same base mass plus alternating +h,-h along the path, where 0<h<1/(2N-2). The number of edges is even, so total Q mass remains 1. Both arrays nonnegative. Define their own row and column margins p,q and p',q' respectively. For every edge P_ji<=min(p_i,q_j)<=sqrt(p_i q_j)=lambda K_ji sqrt(p_i q_j), and the same for Q. Thus both feasible under their geometric capacities. Each is the only feasible matrix with its own margins because the support graph is a tree plus an isolated vertex: a difference with all marginal sums zero must vanish, as seen by repeatedly deleting leaves. So they are automatically the unique minimizers for any permitted f.

The column marginal differences vanish (each nonisolated column has one +h and one -h incidence), the internal row differences vanish, and the two endpoint row differences are +h and -h. Thus d=2h and E=0, whereas ||P-Q||_1=(2N-2)h=(N-1)d. The coefficient of d in a general estimate of type (2) cannot be o(N). This example is for arbitrary finite weight matrices, not necessarily unitary entrywise moduli; it makes no quantum-specific dimension lower-bound claim.

## 6. Application to the source CST

The primary source Definition 4.1 and (4.1) use K=|U|, C=2K sqrt(p_i q_j), p_i=rho_ii, q_j=(U rho U^*)_jj, and objective Phi_K(P)=sum P_ji log(P_ji/K_ji). Source Lemma 4.1 guarantees nonempty feasible sets for every density matrix rho and unitary U (via max-flow-min-cut). Its equation (4.3) notes that KL(P||C) differs from KL(P||K) only by a marginal-dependent constant on each feasible polytope. We have deliberately used the equivalent K objective, as in the original Definition 4.1, for the alternating-cycle derivative comparison. Thus Theorem 1 with m=n=N and lambda=2 bounds the *actual same* CST law:

    ||P_CST-P'_CST||_1 <= (3N-1/2) d + 4sqrt(2) N || |U|-|U'| ||_F.

Each entry satisfies ||U_ji|-|U'_ji|| <= |U_ji-U'_ji|, hence weight Frobenius distance <=||U-U'||_F. For any Hermitian matrix X, the sum of absolute diagonal entries is at most its trace norm; e.g. pair with the diagonal sign matrix of operator norm <=1. It follows

    ||p-p'||_1<=||rho-rho'||_tr,
    ||q-q'||_1<=||U rho U^* - U' rho' U'^*||_tr
       <=||rho-rho'||_tr+2||U-U'||_op.

For the last bound use unitary invariance, write the difference with rho' fixed after separating U(rho-rho')U^*, and telescope the two remaining unitary factors; trace norm ideal inequality and ||rho'||_tr=1 give the two operator-norm terms. Substituting proves (3).

If both input entrywise max differences are <=delta, then ||rho-rho'||_F<=N delta, ||rho-rho'||_tr<=sqrt(N)||rho-rho'||_F<=N^(3/2)delta, ||U-U'||_op<=||U-U'||_F<=N delta. Hence

    ||P_CST-P'_CST||_1
       <= 6 N^(5/2) delta + (6+4sqrt(2))N² delta
       <= 18 N^(5/2) delta.

This proves (4). In this comparison we use exactly the source's entrywise norm perturbation convention (Theorem 4.5), and exactly the same output L1 norm; only the stability power and dimension exponent differ. Prior 5N delta^(1/8) may numerically be the smaller expression in some regimes, and the trivial bound 2 also applies; our new point is a global Lipschitz power independent of lower-entry bounds.

Exponent 1 is optimal even for the source's whole input class at fixed N>=2: set U=U'=I_N and compare rho=diag(1/2,1/2,0,...) with rho'=diag(1/2+delta,1/2-delta,0,...) for 0<delta<1/2. Both valid states, entrywise difference delta. Indifference/zero off-diagonal capacity makes both CST distributions diagonal with their respective p marginals. Their L1 distance equals 2delta. Thus no estimate valid for all such N-dimensional inputs with power strictly >1 and finite constant depending on N can hold. This does not claim a sharp N constant or the stronger polylogarithmic dimension dependence of the 2014 PDQP Appendix A.3.

## 7. General capacity-only comparison (supporting elementary observation)

The same cycle argument also directly gives a useful version when the capacity itself is the divergence weight. If arbitrary nonnegative capacities C,D replace (1) and Phi_C, Phi_D (same f) are minimized over their respective marginal-and-capacity polytopes, with feasibility assumed, then

    ||P-Q||_1 <= [(m+n-1)/2] d + (m+n)||C-D||_1.            (10)

Indeed trim min(|P-Q|,|C-D|) from each signed edge. A positive residual edge P>Q+|C-D| ensures C,D>0, P/C>Q/D (because Q<=D), and Q<D; otherwise P<=C would contradict P-Q>|C-D|. Negative edges reverse the roles. The directed-cycle proof then applies verbatim to Phi_C,Phi_D. Trimmed mass <=||C-D||_1 and the topological flow bound proves (10). This would already improve the source objective argument when using KL(P||C), but relating C-D to the quantum inputs via its square roots would still yield only a square-root power. The geometric-capacity comparison (2) is stronger for precisely this reason.

For fixed weight and cap it reduces to the marginal-order bound (m+n-1)d/2, matching the order needed by the path example. No first fixed-weight marginal stability claim is made.

## 8. Prior checks, limitations, and credits

Source: Malavolta–Nieuwboer–Ramachandran–Walter, arXiv:2609.14519v1, Section 4.1 definition and Lemma 4.1 (physical pp11–12), Eq(4.3) equivalence, Lemma 4.3 topological acyclic discrepancy flow (physical pp14–15), Theorem 4.5 robustness bound (physical pp16–17). The original uncapped negative result Theorem 1.3 and the definition/existence/robustness of CST (Theorem 1.4 and Theorem 4.5) are credited as prior. Source §1.6 already discusses known fixed-support/fixed-matrix scaling stability and prior entropic capacity-constrained transport; no first general scaling continuity or transport feasibility claim is made.

General entropic OT stability is well-developed: P. Ghosal, M. Nutz, E. Bernton, *Stability of Entropic Optimal Transport and Schrödinger Bridges*, J. Funct. Anal. 283 (2022)109622, arXiv:2106.03670, establishes qualitative stability via cyclical invariance, and other quantitative stability work is cited in source §1.6. Capacity-constrained entropic transport prior includes J.-D. Benamou et al., *Iterative Bregman projections for regularized transportation problems*, SIAM J. Sci. Comput. 37 (2015) A1111–A1138, §5.2, as credited by the source. Source Lemma 4.3 already gives the exact topological order flow bound used here for a nearest feasible point; our distinct argument eliminates cycles between two *different constrained optimal solutions* after weighted trimming and thereby derives the stronger Lipschitz estimate directly, not an objective-value comparison. No priority assertion for ordinary directed-cycle geometry or strict convexity.

Conventional indexed searches on exact capped Schrödinger theory Lipschitz robustness, capacity-constrained entropic transport stability in capacities, and source authors located general OT continuity, the source's fractional-power bound, and related capacity feasibility/projection discussions, but no matching linear estimate with geometric capacities. Internal repository code search for the topic "capped Schrodinger" found no result. Indexed targeted domain searches for the capped source/title/linear robustness at EulerSolve, Hexagon, EvidencePress and Zenodo found no matching result. Independent direct WRS search (approximately 12,447 works) for exact2609.14519, capped Schrodinger Lipschitz robustness, capped Sinkhorn linear stability all returned zero; these searches are not comprehensive. Search coverage is provisional and cannot guarantee priority. The exact underlying mathematical candidate (22,519 UTF-8 bytes, SHA-256 f6bddad55834d5805691c0d8d04ce7c0d5d9d0f78fcc537431beb16a69573d11) received two independent internal mathematical PASS reviews, including the active-cap ratio argument, zero entries and moving margins. The two review records are supplied as director-review.md (1,868 bytes) and independent-review.md (5,164 bytes, SHA-256 43bdd7c664c3fec8f7fd9b956a8dabb970d6caa9bcf82e16af1fe4cd4374e226). Only this review-status prose and the opening status sentence differ from that exact candidate; all mathematical content is unchanged. These are internal AI mathematical reviews, not external expert acceptance, peer review or formal proof verification.

Author numerical regression (not a proof): 50,000 seeded near-pair 2x2 trial weights/marginals, 18,999 jointly feasible instances by explicit interval for the single free entry and numerical bisection of the entropy derivative. All satisfied (2); no alternating four-cycle survived weighted trimming within numerical tolerance. This supplements but is not needed for the all-dimensional analytic proof.
