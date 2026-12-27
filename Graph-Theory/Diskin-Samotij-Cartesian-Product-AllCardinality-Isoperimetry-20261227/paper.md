# All-cardinality converse to the Diskin–Samotij product isoperimetric theorem

Two independent internal mathematical/source audits passed ([A](audit-a.md), [B](audit-b.md)); priority provisional. No first claim for the known lower bound or the original negative answer to Question 7.1.

## 1. Sources, scope and direct priority

S. Diskin, J. Erde, M. Kang, M. Krivelevich, *Isoperimetric Inequalities and Supercritical Percolation on High-Dimensional Graphs*, Combinatorica 44 (2024), 741–784, https://doi.org/10.1007/s00493-024-00089-0, §7.1 Question 7.1 asks whether a single logarithmic slope with bounded additive error describes the minimum normalized edge boundary in powers of a fixed connected regular graph. The following paragraph asks for the analogous profile when bounded base types appear in limiting proportions.

S. Diskin and W. Samotij, *Isoperimetry in Product Graphs*, Electron. J. Combin. 32(3) (2025), P3.12, https://doi.org/10.37236/13585, https://arxiv.org/pdf/2407.02058 (v2, 17 Nov 2024), Theorem 1, pp.1–3 proves the exact lower bound F below by coordinate fibers and Han entropy inequality. The paragraph following Thm1 explicitly has attaining product sets of many sizes, including a common supporting slope criterion in mixed products. Their §3.5 pp.5–6 already refutes the original general linearity Q7.1 and answers Q7.2 asymptotic projection-optimality, using a Diophantine approximation and arbitrary vertex edits. **Those answers and the lower bound are prior results, not ours.** Earlier R. Ahlswede and N. Cai, *General Edge-isoperimetric Inequalities, Part I: Information-theoretical Methods*, https://www.math.uni-bielefeld.de/ahlswede/homepage/public/125.pdf, §§5–7, also develops first-order asymptotically optimal entropy configurations under compressibility hypotheses, including cycles. 

The distinct result here is the uniform ADDITIVE all-cardinality converse (no size bound on factors), exact characterization of equality for connected bases, explicit mixed-type asymptotic with bounded finite-dimensional error and weighted variant. In particular the prior lower-envelope formula actually determines the profile up to an additive error bounded by two times the **largest factor degree**, independent of the number or orders of factors. This is substantially stronger than just sharpness along the exactly attainable product cardinalities. Direct searches of the exact DS title, authors, additive error, convex minorant, all-cardinality and specialist archive domains returned no matching converse. This priority check remains provisional, not proof of novelty. Live repository main ff962e61f6ea2c78f867dda8b29df1096b504df9; code query Diskin Samotij gave zero results; broader isoperimetric convex minorant returned unrelated square-partition material only. No public edits.

## 2. Uniform theorem (finite weighted graphs)

Let G_i be arbitrary finite nonempty undirected graphs, with nonnegative symmetric edge weights (unit weights give simple unweighted graphs). Denote m_i=|V(G_i)|, Δ_i=max_v weighted degree and Δ=max_i Δ_i. Let G be the Cartesian product with coordinate edge weights inherited unchanged, N=∏m_i. For each factor and s in [1,m_i]∩Z let b_i(s)=min_{|A|=s} w(∂A)/s. The empty-factor chain or singleton factors can be discarded, with the all-singleton product trivial. Define ψ_i as the largest convex minorant on [0,log m_i] of the finite data (log s,b_i(s)). This is the piecewise-linear lower hull; it is nonnegative and nonincreasing, with ψ_i(log m_i)=0. For x∈[0,log N] put

F(x)=min_{0≤h_i≤log m_i, Σh_i=x} Σψ_i(h_i).

Let I_G(k)=min_{|A|=k} w(∂A)/k for integer 1≤k≤N. Then

**F(log k) ≤ I_G(k) ≤ F(log k)+2Δ.**                         (1)

The lower bound is precisely the unweighted Diskin–Samotij Theorem 1, and its proof extends verbatim to nonnegative weights. The new upper bound holds uniformly and does not need graph regularity, connectivity, bounded orders, common degree, transitivity or identical factors. No asymptotic restrictions. In fact the proof gives error ≤Δ_j+Δ K0/k for a particular fractional index j and K0≤k defined below; if there is no fractional index the lower bound is attained exactly. A product with N=1 has both quantities zero.

### Lower bound (prior, included to fix normalization)

For X uniform on A⊂V(G), let A_i(X) be the coordinate-i fiber through X. Conditional X_i|X_{-i} is uniform on that fiber. Hence 

w(∂A)/k=Σ_i E[w_i(∂A_i(X))/|A_i(X)|]
≥Σ_i E ψ_i(log|A_i(X)|)≥Σ_i ψ_i(H(X_i|X_{-i})).

Here H uses natural logarithms. By the entropy chain rule and conditioning decreasing entropy, Σ_i H(X_i|X_{-i})≤H(X)=log k. Increase coordinates h_i within their permitted intervals to achieve equality in the sum; their total capacity is log N≥log k. Nonincrease of all ψ_i proves the bound. Convex minorants are decreasing because nonnegative, convex and zero at their rightmost endpoint (for disconnected graphs possibly flat). No unstated strictness used.

### LP with at most one fractional factor

For each i use the finitely many vertices (x_{ia},y_{ia}) of its lower hull, including both endpoints; x_{ia}=log s_{ia}, y_{ia}=b_i(s_{ia}). The optimization defining F(x) is equivalent to a linear program over nonnegative λ_{ia}:
Σ_a λ_{ia}=1 for each i, Σ_{i,a}x_{ia}λ_{ia}=x, minimize Σ_{i,a}y_{ia}λ_{ia}.
Indeed any h_i is represented by convex weights on two adjacent lower-hull vertices with cost ψ_i(h_i); conversely Jensen makes every feasible objective at least F. The feasible LP compact; an optimal extreme point exists. At an extreme point at most n+1 variables are positive (rank of n+1 equality rows is ≤n+1; any more gives a nonzero null direction supported on positive variables, whose small ± multiples remain feasible). Each factor has at least one, so every factor but at most one has exactly one positive variable. If there is one exceptional factor j, it has precisely two positive variables, representing sizes a<b. They need not be adjacent; both are lower-hull contact points and objective optimal. Replacing the convex combination there by the larger-size endpoint b can only decrease the objective, since ψ_j nonincreasing.

For each index choose an actual factor minimizer B_i of the selected integer size, using b at j. Let B=∏B_i, K=|B|, and K0=∏_{i≠j}|B_i|. Then 
K0≤a K0≤k≤bK0=K,
and w(∂_G B)/K=Σ_i b_i(|B_i|)≤F(log k).
The first inequality uses a≥1. If there was no fractional factor, K=k and the theorem is finished without truncation.

### Lexicographic rounding with randomized alphabet orders

Put j FIRST in the lexicographic order of B (most significant coordinate). Discard remaining singleton coordinates for order calculations. Independently choose each ordering of B_i uniformly at random, with independence across factors, and let A be its first k lexicographic vertices. For any vertex x∈B, its mixed-radix rank is uniform in {0,...,K−1}: each of its coordinate ranks is independently uniform in the corresponding alphabet. Thus P(x∈A)=k/K. By linearity, the expected weighted boundary from A to G\B is exactly (k/K)w(∂_G B). Independence of membership indicators of distinct vertices is neither true nor required.

It remains to bound edges from A to B\A inside B, deterministically for every realization of the orders. In coordinate j, the total weight is at most Δ_j k simply charging each edge to its unique endpoint in A. In any later nontrivial coordinate i, an edge can cross the prefix only if the preceding lexicographic coordinates agree with the prefix-cut threshold: if their tuple is strictly earlier or later than the threshold prefix both endpoints are on the same side. There is therefore at most one block of vertices with those preceding coordinates fixed in which such edges cross. The block size M_i is the product of remaining alphabet sizes from coordinate i to last. Summed over these later nontrivial coordinates, M_i runs down geometrically by factors ≥2 from K0, so Σ M_i≤2K0. The total undirected internal coordinate-i edge weight within that block is at most Δ_i M_i/2, by weighted handshaking (both endpoints lie in the block and B). Consequently the weight of internal crossing edges is at most Δ_j k+Δ K0≤2Δ k. This includes when k is a block boundary, since then some or all crossing blocks are absent. Singleton coordinates have no internal edges.

Choose a realization with total boundary no greater than its expectation; combine the two estimates and divide by k to prove the upper bound of (1). This construction avoids any edit cost proportional to the sum of all factor degrees, and no ratio K/k enters the bound. It explains why putting the rounded factor first is essential to the stated single-degree error.

### Order-sharpness in Δ

The additive loss cannot be o(Δ) uniformly across all base graphs and cardinalities, even with one factor. For G=K_m, b(k)=m−k and convex hull is the endpoint chord ψ(x)=(m−1)(1−x/log m) by concavity of log. Choosing k=floor(m/log m), m→∞, yields 
(I_G(k)−F(log k))/(m−1)=log k/log m−(k−1)/(m−1)→1.
Thus any universal coefficient in front of Δ must be at least 1; the proof supplies 2, not claiming optimal exact constant.

## 3. All equality cases in the entropy lower bound for connected factors

Assume every nontrivial G_i has a connected positive-weight support graph. Then ψ_i is strictly decreasing on its whole interval: its last data point has value zero and all earlier data points positive, so the last hull slope is strictly negative and every earlier hull slope is no larger. For k and A the following are equivalent:

(a) w(∂A)/k=F(log k).

(b) A is a Cartesian product A=∏A_i; each A_i is an actual factor boundary minimizer, each size s_i=|A_i| is a lower-hull contact point (b_i(s_i)=ψ_i(log s_i)), and the finite set intervals ∂ψ_i(log s_i) relative to the domain share a real common value p. At the left endpoint the interval is (−∞,right slope], at the right endpoint it is [left slope,∞), and singleton domain imposes no restriction.

Proof of necessity: all inequalities in the lower-bound chain must be equalities. If Σ H(X_i|X_{-i})<log k, increasing some coordinate entropies to fill the gap strictly decreases Σψ_i, contradicting equality. Thus equality holds in Han's inequality. The gap is exactly Σ_i I(X_i;X_{>i}|X_{<i}), since H(X)=Σ_i H(X_i|X_{<i}). Each summand is nonnegative. The first being zero gives independence X_1 from the rest; recursively, the zero conditional mutual informations then give independence of X_2 from X_{>2}, etc. Thus the joint law is a product; its support A is exactly the product of marginal supports A_i. (Uniform joint law then also implies each marginal uniform, but support alone suffices.) In a product set the entropy chain simplifies to 
w(∂A)/k=Σ_i w_i(∂A_i)/s_i≥Σ_i b_i(s_i)≥Σ_i ψ_i(log s_i)≥F(log k).
Equality term by term gives factor optimality and contact. The vector log s_i minimizes the separable convex sum at fixed total.

For any feasible minimizing vector h, common p is necessary: if max left derivative exceeds min right derivative, choose two different indices i,l with finite left derivative at i and finite right derivative at l and strict gap (the same index cannot have a strict gap by convexity). Move a sufficiently small positive amount from h_i to h_l. This stays within the domains and reduces objective by the difference of the slopes, contradiction. Endpoints are handled by extended derivative conventions; there are finitely many factors and finite interior slopes, so if there is no strict gap the intervals have a common finite value (all singleton domains impose none). Conversely, common p gives ψ_i(h_i')≥ψ_i(h_i)+p(h_i'−h_i) on each domain, so summing proves optimality. This establishes necessity of all properties and sufficiency by the product boundary identity. 

Diskin–Samotij already explicitly give the sufficient contact/common-slope product construction after their Thm1; the new point here is the NECESSITY, i.e. no nonbox equality sets when all factors are connected. For disconnected factors equality may occur on unions of components which are not boxes (e.g. two diagonal isolated pairs), and the classification is intentionally not claimed there.

## 4. Explicit all-type scaling and original linear question

For H_1,...,H_q a fixed finite collection of factors (weighted graphs optional), let n_l(t) factors of type l, Σ n_l(t)=t, n_l(t)/t→α_l≥0. Put m_l=|V(H_l)|, N_t=∏ m_l^{n_l(t)}, L=Σ α_l log m_l. If log k_t/t→R∈[0,L], then

lim I_{G_t}(k_t)/t = min_{0≤h_l≤log m_l, Σ α_l h_l=R} Σ α_l ψ_l(h_l).       (2)

For every finite t the right-side expression using n_l(t)/t and R_t=(log k_t)/t differs from I/t by at most 2Δ/t. Grouping identical factor variables in F gives this exactly, since Jensen reduces cost by averaging each type; choosing all h_i identical within type attains the grouped optimum. Continuity follows by explicit slope allocation below (valid even for vanishing α). Consequently all exponential subset-size scales including endpoints covered. In the homogeneous case I_{H^t}(k)=t ψ_H(log k/t)+O(Δ_H), uniformly k. The limit is actually piecewise linear in log k/t, not in general a single straight line.

To evaluate (2), list all consecutive lower-hull segments of each ψ_l, of lengths L_{la} and nondecreasing slopes p_{la}≤0. Start from value Σ α_l ψ_l(0) and budget R, allocate horizontally over all segments of lengths α_l L_{la} in increasing order of slopes, consuming a final fraction of a segment as needed. Add slope times allocated length to initial value. Slopes within each type already ordered, so even tied slopes can be filled respecting type order. Optimality follows either by exchange or the common-slope supporting-line criterion. This is a finite linear program/greedy fractional knapsack, not an uncontrolled variational approximation. Each consumed length is a clipping of R minus earlier lengths to the allowed segment length, continuous in (α,R); ties do not change value. This proves (2) and gives a quantitative O(Δ/t) finite-profile approximation uniform in the exact type proportions.

For the literal Q7.1 with 0≤log k≤log N−log 2, a single leading logarithmic coefficient with uniformly vanishing relative error and bounded additive error exists for connected regular H exactly when ψ_H is linear. Necessity: take k=1 and k≈exp(rt) at any 0<r<log m; divide the asserted approximation by t. The coefficient must be d/log m in natural logs (d/log_2 m in base2), and continuity gives linearity everywhere. Sufficiency: (1) gives a bounded additive error with that coefficient and no multiplicative error. Equivalent factor condition is every s has b_H(s)≥d(1−log s/log m), by convex minorant definition and fixed endpoints. The negative general statement and criterion for projection optimality are already in DS §3.5: this companion provides the uniform positive converse in the entire cardinality range whenever the condition holds, and the actual non-linear profile otherwise. We do not count these as newly solved original questions.

## 5. Caveats and independent checks requested

The method supplies exact normalized edge-boundary profile up to absolute additive 2Δ, not exact finite minima at noncontact cardinalities. No vertex-boundary isoperimetry, all minimizer classification away from the lower hull, nor percolation result is asserted. Mixed type limits solve the original optimization direction via the DS prior plus new all-cardinality rounding, not a first lower-bound or broad priority claim. Positive-weight connectivity is necessary only for the equality classification, not (1). All logs natural.
