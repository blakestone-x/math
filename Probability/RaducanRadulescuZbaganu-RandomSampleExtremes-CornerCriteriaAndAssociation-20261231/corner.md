# Exact corner-tail criteria for leaders and anti-leaders in iid vector samples

Blake Stone — 31 December 2026

## Scope and source

Răducan, C. Z. Rădulescu, M. Rădulescu and Zbăganu, *On the Probability of Finding Extremes in a Random Set*, Mathematics 10 (2022), 1623, DOI 10.3390/math10101623, https://www.mdpi.com/2227-7390/10/10/1623, Definition 2 and §6, ask for a criterion for the leader property and three explicit questions: whether the leader and anti-leader properties together imply the extremes property; whether independent coordinates with infinite ranges cannot have the leader property; and whether independent coordinates with all but one range finite have the leader property. The following resolves these questions in arbitrary finite dimension with arbitrary Borel probability laws. The earlier sufficient conditions, notably Proposition 9(2–4), are direct antecedents.

## 1. General joint-corner criterion

Let Z_i be iid copies of a random vector with law μ on R^d. A leader is a sample member dominating every sample member coordinatewise; an anti-leader is one dominated by every sample member. Write a_n,b_n,c_n for the respective probabilities of a leader, an anti-leader, and both. Following the source, each property means that the corresponding liminf is strictly positive.

For 0<t<1/2 define u_j(t) as the left quantile at 1−t of marginal j and l_j(t) as its left quantile at t. Thus
P(Z_j>u_j)≤t, P(Z_j<u_j)≤1−t,
P(Z_j<l_j)≤t, P(Z_j>l_j)≤1−t.
These follow from the standard left-quantile inequalities F(q−)≤p≤F(q), and hold for atoms as well as continuous marginals. All thresholds are finite and l_j≤u_j. Put
A(t)={x: x_j≥u_j(t) for all j},
B(t)={x: x_j≤l_j(t) for all j},
C(t)={x: l_j(t)≤x_j≤u_j(t) for all j}.
A,B increase as t increases; C has probability at least 1−2dt.

**Theorem 1.** The leader property holds iff liminf_{t↓0} μ(A(t))/t>0, and the anti-leader property holds iff liminf_{t↓0} μ(B(t))/t>0.

Proof. With probability at least 1−d(1−t)^n, all coordinate sample maxima are at least their u_j(t). On this event, any leader belongs to A(t). Thus
a_n≤d(1−t)^n+n μ(A(t)).
If liminf a_n>0, choose a fixed C_0>0 so d exp(−C_0) is less than half a fixed positive eventual lower bound for a_n. With t=C_0/n, we have μ(A(t))≥c/n for all large n and some c>0. Since A is increasing and t_{n+1}/t_n→1, sandwich any t between consecutive C_0/n values to get the asserted positive liminf. Identical reasoning uses coordinate minima at most l_j and B.

Conversely, if this liminf is positive, choose c>0 with μ(A(1/n))≥c/n for all large n. Enlarge each iid draw by an independent uniform mark, used solely to thin A(1/n) to a tagged event of probability exactly c/n; for example tag conditional on membership with probability c/[n μ(A(1/n))]. Let D be the event that a draw is untagged and lies coordinatewise below or equal to u_j(1/n). Then P(D)≥1−(d+c)/n. The disjoint events in which precisely one specified sample draw is tagged and all others satisfy D have total probability
c P(D)^{n−1} ≥ c(1−(d+c)/n)^{n−1}.
The tagged draw dominates the others. Taking liminf gives at least c exp(−d−c)>0. The lower-corner argument is identical with all coordinate inequalities reversed, using the stated l_j quantile directly. ∎

This criterion is a condition purely on univariate quantiles and a multivariate corner probability. It does not purport to decide membership algorithmically for arbitrary noncomputably represented probability laws.

## 2. Both extremes

**Theorem 2.** The extremes property is equivalent to the conjunction of the leader and anti-leader properties.

Necessity follows from c_n≤min(a_n,b_n). Suppose both properties hold. If every coordinate is almost surely constant, the vector law is a point mass and c_n=1. Otherwise one nonconstant marginal has l_j(t)<u_j(t) for all sufficiently small t: choose two separated real points with strictly positive probabilities of fall below the first and above the second, and take t smaller than both probabilities. Consequently A(1/n) and B(1/n) are disjoint for large n. By Theorem 1 choose c_+,c_->0 such that μ(A(1/n))≥c_+/n and μ(B(1/n))≥c_-/n. Use independently marked draws as above, tagging upper points with probability c_+/[n μ(A)] and lower points with probability c_-/[n μ(B)]. The two tags are mutually exclusive. An untagged draw in C(1/n) has probability at least 1−(2d+c_++c_-)/n. The events selecting precisely one specified upper tag i and a distinct lower tag j, all other draws untagged and central, are mutually disjoint. Each gives both extremes: coordinatewise the lower tagged point is below the central points and the upper point, and the upper tagged point is above the central points and the lower one. Thus
c_n≥n(n−1)(c_+/n)(c_-/n)[1−(2d+c_++c_-)/n]^{n−2}.
The liminf is at least c_+c_- exp(−2d−c_+−c_-)>0. ∎

## 3. Independent coordinates

Call a marginal top-atomic if its essential supremum is a finite number carrying positive probability. This includes every finite-range marginal and every constant marginal.

**Theorem 3.** For independent coordinates the leader property holds exactly when at most one marginal is not top-atomic.

If all coordinates are top-atomic, their endpoint atoms have positive product probability, so with probability tending to one an observed point is the coordinatewise endpoint vector. If exactly one marginal is not top-atomic, choose a sample index maximizing that coordinate (break ties by first index). Its choice is independent of the other coordinate samples. The probability that this index has all the other coordinate values at their essential suprema is their positive product mass, giving a uniform lower bound on a_n.

Conversely suppose two independent marginal variables X,Y are not top-atomic. Their upper strict tails have arbitrarily small positive probabilities, since neither has an attained finite essential supremum of positive mass. Choose thresholds x_k with r_k=P(X>x_k)>0 decreasing to zero, fix C>0, and set n_k=ceil(C/r_k), which tends to infinity. Fix y with q=P(Y>y)>0 arbitrarily small. A sample possessing a leader either has no observation exceeding x_k in X, has no observation exceeding y in Y, or contains a point exceeding both thresholds. Independence of the two coordinates gives
a_{n_k}≤(1−r_k)^{n_k}+(1−q)^{n_k}+n_k r_k q.
Thus liminf_n a_n≤exp(−C)+Cq. First take q↓0, then C↑∞, proving zero liminf. ∎

In particular the source's finite-range-all-but-one question is affirmative. The assertion about infinite ranges alone is false as literally formulated: take every marginal supported on 0,−1,−2,…, with probability 2^{−k−1} at −k. They are all infinite-range and top-atomic, and independent coordinates give strong leader property. If infinite range is intended to mean no attained upper-endpoint atom (e.g. unbounded above), the answer is affirmative for at least two coordinates by Theorem 3. This distinction avoids imposing an unstated unboundedness condition.

Reflect each coordinate to obtain the exact analogous bottom-atom criterion for anti-leaders. Combined with Theorem 2, this classifies the extremes property for product laws: at most one marginal lacks a top atom and at most one (possibly different) lacks a bottom atom.

If exactly one marginal is not top-atomic, denote its sample maximum tie count by M_n, and let P be the product of the other top-atom masses. Conditional on its coordinate sample, its maximizing indices independently have all other coordinates at their endpoints with probability P. The event that all other coordinate sample maxima equal their endpoints fails with exponentially small probability (or is certain if those coordinates are constant). Hence
a_n=E[1−(1−P)^{M_n}]+O(∑_{j≠exception}(1−p_j)^n).
This identity up to a uniform exponentially small error also describes possible finite-size oscillations; no universal convergence of M_n is asserted.

## Attribution and status

The arguments above use quantile inequalities, iid auxiliary thinning and union bounds. The source's positive-result cases in Proposition 9 are credited, not claimed new. The distinctive conclusion is a necessary and sufficient arbitrary-law quantile criterion and the complete resolution of the three explicit §6 questions, including atoms and independent infinite ranges. The result uses weak coordinate order (ties permitted); it would not describe strict coordinatewise inequalities between distinct sample indices. No claim about algorithmic computability for arbitrary real distributions is made.

Prior update: The adjacent follow-up Răducan and Zbăganu, *The Leader Property in Quasi Unidimensional Cases*, Mathematics 10 (2022), 4199, DOI 10.3390/math10224199, §6, reports no example of nonfactorizing joint limits and continues the search for criteria in mapped one-dimensional models. It is explicitly credited for those cases. Current/historical targeted searches and direct adjacent-source check found no earlier exact arbitrary-law corner criterion or complete product-law classification. Independent mathematical review completed; the scoped priority gate is clear.
