# Random universal arrays: exact coupon-collector critical window for every fixed occurrence quota

**Post-audit status (December 26, 2026):** Two independent mathematical/source cold checks PASSED: [prior-audit.md](prior-audit.md), [probability-audit.md](probability-audit.md). Frozen pre-status SHA-256 5326fd8164ff8ea5ff8b398875ada3e9d72a47eb9d7b918d085a405df789935e. Historical candidate wording describes pre-audit state. Research priority provisional; no external acceptance or full Lean proof claim. See [priority review](priority-screen.md). 

Candidate mathematical manuscript, 26 December 2026. Independent audits requested. No priority or formal-verification claim.

## Source and scope

M. Pavez-Signé, D. A. Quiroz and N. Sanhueza-Matamala, *Universal arrays*, Discrete Mathematics 344(12) (2021), 112626, DOI 10.1016/j.disc.2021.112626, arXiv:2001.05767, https://arxiv.org/pdf/2001.05767. Their Theorem 3 supplies the first-order threshold for independent uniform letters, fixed dimension and alphabet. Their Section 3 establishes the upper side via a dependency graph and a sum over coordinate overlaps; the final remark of that proof improves the relative error to order log k/k with sufficiently large constant. These are credited. Their Question 10 asks instead for an explicit construction, already covered by a separate repository packet; the present probabilistic refinement does not claim to solve Question 10.

Direct primary source was checked, and ordinary searches for the title/authors and random universal arrays critical windows, Poisson missing patterns, and sharp coupon-collector thresholds produced no exact matching result. The live repository source-ID check found the separate explicit ordered universal arrays manuscript (main 7f70efcbfa2e905e6eed864e8ec5ead34ae29756), which is deterministic and not the theorem below. Earlier aiXiv access was unavailable; no claim of exhaustive priority verification.

## 1. The theorem

Fix integers d,q≥2 and r≥1. For each k let A be an n-by-...-by-n random d-array with independent uniform letters in [q], n≥k. A copy of an ordered pattern τ∈[q]^[k]^d means a choice of increasing k-subsets in every coordinate, with the entries in their natural order. Write X_τ for its number of copies, and

M=q^(k^d),  L=log M=k^d log q,
μ=binom(n,k)^d/M,
b_r=L+(r−1)log L−log((r−1)!).

Let W=|{τ:X_τ<r}|. If k→∞ and μ−b_r→c, finite real c, then

W ⇒ Poisson(e^(−c)),
P(W=0)→exp(−e^(−c)).

The latter probability tends to 0 or 1 respectively when μ−b_r tends to −∞ or +∞. Thus exact centering and width in array order are

n_*=(k!)^(1/k) q^(k^(d−1)/d) b_r^(1/(dk)),
w=n_*/(dk b_r).

For integer n=n_*+cw+o(w), the displayed probability has its stated limit. In an infinite iid array on positive integer coordinates, let H be the least host order containing every pattern at least r times. Then

(H−n_*)/w ⇒ Gumbel,

with distribution function exp(−e^(−c)). For r=1 this is the sharp ordinary random-universality threshold, not merely the first-order size (k/e)q^(k^(d−1)/d). For fixed quotas the familiar coupon collector correction (r−1)log L−log((r−1)!) is exact.

We do not claim growing quota, growing dimension/alphabet, dimension one, or deterministic minimum-size results.

## 2. A two-sided avoidance lemma

We first give a self-contained relative avoidance estimate using the elementary conditional local lemma argument and a Suen-type upper bound. No positive association or monotonicity of the pattern events is assumed.

Let (B_i) be a finite event family with strong dependency graph: any two disjoint vertex sets without an edge between them generate independent event sigma-fields. Set p_i=P(B_i), p_*=max p_i, m=Σp_i, δ=max_i Σ_{j~i}p_j, and Δ=Σ_{unordered i~j}P(B_i∩B_j).

Consider a sequence of such families with δ→0, p_*→0. If mδ→0, mp_*→0 and Δ→0, then

P(no B_i)=exp(−m+o(1)).                                      (1)

Moreover the error is controlled just by these parameters, uniformly across families.

Proof. Set x_i=(1+2δ)p_i. For δ≤1/10 and p_* small, x_i<1 and

x_i ∏_{j~i}(1−x_j)
≥p_i(1+2δ)[1−(1+2δ)δ] ≥p_i.

The standard elementary conditional local lemma now proves P(B_i | avoid S)≤x_i for every S not containing i, and positivity of P(avoid S). To see it directly, induct on |S|. For D neighbors of i in S and C the remaining indices, strong independence gives P(B_i | avoid C)=p_i. So the conditional probability after also avoiding D is at most p_i divided by P(avoid D | avoid C). When D is nonempty, the latter product of conditional probabilities is at least ∏_{j∈D}(1−x_j) by induction, each conditioning set being smaller than S. When D is empty independence suffices. Positivity for larger conditioning sets follows from multiplying the bounds at the preceding induction step. This proves the claim.

In particular P(no events)≥∏(1−x_i), whose log is at least −m−O(mδ+mp_*).

For the converse, order the vertices. At a vertex i let C be preceding nonneighbors, D preceding neighbors. The conditional probability of B_i given avoidance of all predecessors is at least

p_i−Σ_{j∈D}P(B_i∩B_j | avoid C),

by union bound in the numerator and the fact that the additional avoidance denominator is ≤1 (a negative lower bound is harmless). For j∈D split C into C' not adjacent to j and C'' adjacent to j. Because C contains no neighbors of i, B_i∩B_j is independent of avoid C'. The conditional local lemma bound also gives

P(avoid C'' | avoid C') ≥∏_{l∈C''}(1−x_l)≥1−(1+2δ)δ.

Therefore the displayed pair term is at most P(B_i∩B_j)/[1−(1+2δ)δ]. Multiplying conditional avoidance probabilities, and using log(1−y)≤−y, yields log P(no events)≤−m+Δ/[1−(1+2δ)δ]. This proves (1).

## 3. Uniform overlap estimates at the window

Suppose μ−b_r stays bounded. Then μ~L and

n=(1+o(1))(k/e)q^(k^(d−1)/d).                                  (2)

Indeed binom(n,k)≤n^k/k! gives the lower exponential bound n≥(k!)^(1/k)q^(k^(d−1)/d)μ^(1/(dk)). This implies k²/n→0, and then binom(n,k)=(n^k/k!)(1+O(k²/n)). Taking dk-th roots and Stirling gives (2).

Fix s≥1, distinct patterns τ_1,...,τ_s, and a coordinate box T=S_1×...×S_d with each |S_l|=k. Let B_{j,T} be the event that its entries form τ_j. We also allow these events to be independently retained with arbitrary probabilities t_j∈[0,1], indexed by pattern. Independent marks per event can be added to the underlying independent coordinates. All estimates below hold uniformly in τ_j and t_j.

Use the strong dependency graph whose vertices are events, adjacent exactly when their coordinate boxes share at least one cell. This includes distinct patterns at the same box. Two collections without cross edge depend on disjoint cells and disjoint auxiliary marks, hence their sigma-fields are independent.

Every individual probability is at most p_*=1/M. The sum m=μΣ_j t_j≤sμ. For a fixed box, uniform random k-subsets in all axes intersect it in every axis with probability at most (k²/n)^d, by independent axes and union bound in each axis. Thus including the vertex itself in an upper bound,

δ≤sμ(k²/n)^d,

so mδ and mp_* tend to zero.

For adjacent events at the identical box but different patterns, the intersection is impossible. For different boxes with coordinate overlap sizes i_1,...,i_d∈[1,k], not all k, the union contains 2k^d−∏i_l cells. Joint prescribed assignments are either impossible or have probability q^(−2k^d+∏i_l). Auxiliary retention can only reduce this probability. Each fixed first box has ∏_l binom(k,i_l)binom(n−k,k−i_l) boxes with those overlaps. Counting ordered pairs instead of unordered for an upper bound,

Δ ≤ s² μ Σ_i q^(−k^d+∏i_l) ∏_l binom(k,i_l) n^(k−i_l)/(k−i_l)! .       (3)

The sum ranges over positive overlaps excluding the all-k vector. This is the same overlap mechanism as in the source's proof; the uniform smallness here is enough to obtain relative rare-event probabilities.

By AM–GM, ∏i_l≤(1/d)Σ i_l^d. Define

F(i)=q^((i^d−k^d)/d) binom(k,i)n^(k−i)/(k−i)!.

Each summand on the right of (3) is at most ∏_l F(i_l), and F(k)=1. We show uniformly F(i)≤e^(−a k) for 1≤i≤k−1, with absolute a>0 depending on q.

Write j=k−i and fix small ε>0 with log(1+ε)≤log(q)/16. By (2), n≤(1+ε)(k/e)q^(k^(d−1)/d) for large k. Combining q exponents gives

(i^d−k^d+j k^(d−1))/d
=−i(k^(d−1)−i^(d−1))/d ≤−ij/2,

since k^(d−1)−i^(d−1)≥(d−1)i^(d−2)j and d≥2. Using j!≥(j/e)^j,

log F(i) ≤ −(log q)ij/2+log binom(k,j)+j log(k/j)+j log(1+ε).

If j≤k/2 then i≥k/2 and the positive terms are O(j log k), uniformly. For large k the bound is at most −(log q)kj/8. If j>k/2, the negative term is at most −(log q)ki/4, while log binom(k,j)=log binom(k,i)≤i(1+log k) and j log(k/j)≤i (from log(1+u)≤u). For large k these latter two terms are ≤(log q)ki/8. The final term is at most k log(q)/16, giving ≤−k log(q)/16 because i≥1. Thus a=log(q)/16 works for all sufficiently large k. Since at least one coordinate has i_l<k, at most k^d terms in (3) give

Δ ≤ s² μ k^d e^(−ak)=o(1).

All avoidance hypotheses are established uniformly. Consequently the probability that there are no retained copies of the chosen patterns equals

exp[−μΣ_j t_j+o(1)],                                           (4)

where the absolute error in the exponent tends to zero uniformly for every fixed s, all distinct patterns, and all retention probabilities. Relative rather than additive error is essential because the probabilities are exponentially small in k^d.

## 4. All fixed quotas by an exponential generating tilt

Let X_j=X_{τ_j}. For z_1,...,z_s∈[0,1] and k large use t_j=1−z_j/μ. Conditional on the array, independent retention gives probability ∏(z_j/μ)^(X_j) of no retained copies (interpret 0^0=1). Equation (4) therefore is the uniform estimate

E ∏(z_j/μ)^(X_j) = exp[−sμ+Σ_j z_j+o(1)].                     (5)

At all z_j=1, the left side Z=E μ^(−ΣX_j)>0. Define a probability law on vectors X by weighting their original law by μ^(−ΣX_j)/Z. Its generating function tends, by dividing (5) by its value at all ones, to exp[Σ_j(z_j−1)]. This is the generating function of s independent Poisson(1) variables.

For clarity, convergence of the generating functions on this cube gives convergence of every point mass: for total S=ΣX_j under the tilted law, P(S≥R)≤(1−E t^S)/(1−t^R) for 0<t<1. Choose t near 1 and R large, then use convergence to obtain tightness. Any subsequential probability limit on the countable lattice has the same generating function by bounded convergence; power series uniqueness gives the independent Poisson law. This proof works for any sequence of distinct pattern tuples, so the convergence of each fixed point mass is uniform over tuples.

Undo the tilt. For fixed m_j≥0, with integer total m_sum,

P(X_j=m_j for all j)
= Z μ^m_sum P_tilt(X_j=m_j for all j)
= (1+o(1)) e^(−sμ) μ^m_sum /∏_j m_j!,                       (6)

uniformly in the patterns. This method avoids attempting an additive total-variation Poisson approximation to the unconditioned X_j, which would not establish such tiny point probabilities.

Sum (6) over 0≤m_j≤r−1. Since μ→∞ and r is fixed, the top term in each coordinate dominates, yielding

P(X_j<r for all j)=(1+o(1))[e^(−μ)μ^(r−1)/(r−1)!]^s.         (7)

The error is uniform for each fixed s. The factorial moments of W are simply (M)_s times (7), since its factorial powers sum over distinct patterns. As μ=b_r+c+o(1),

M e^(−μ) μ^(r−1)/(r−1)! → e^(−c),

so E(W)_s→e^(−cs) for every fixed positive integer s. The Poisson moment method gives W⇒Poisson(e^(−c)). Explicitly first moments give tightness, the next higher moment gives uniform integrability for each factorial moment, and the Poisson distribution is determined by its moments (finite exponential moments). On the integer lattice this implies convergence of P(W=0).

## 5. Exact array-size window and outside regimes

The expression n_* above is the positive real solution of (n_*^k/k!)^d/M=b_r. Here b_r>0 for large k. It is exponentially large in k^(d−1); w=n_*/(dk b_r)→∞. For integer n=n_*+cw+o(w),

(n/n_*)^(dk)
=exp[dk log(1+c/(dk b_r)+o(1/(dk b_r)))]
=1+c/b_r+o(1/b_r).

Uniform binomial asymptotics give μ=b_r(n/n_*)^(dk)(1+O(k²/n))^d=b_r+c+o(1), because b_r k²/n→0. Integer roundoff is negligible. Stirling also gives

log[n_*/((k/e)q^(k^(d−1)/d))]
= [log(2πk)/2+(log b_r)/d]/k+O(1/k²),

a useful rough location but not accurate enough for the exact critical window, so the factorial expression is retained.

Couple all n by the nested initial boxes of an infinite independent array; each X_τ is nondecreasing with n. If μ−b_r→+∞, for any fixed C the order eventually exceeds the nearest integer to n_*+Cw, by strict monotonicity of binom(n,k). Its universality probability is at least the limiting probability at this comparison size; send C→∞. For μ−b_r→−∞ compare instead to n_*−Cw and send C→∞. This works even far from the threshold where the overlap estimates were not invoked.

For fixed k the hitting host order H is almost surely finite: infinitely many mutually disjoint k-boxes with independent assignments exhibit every one of the finitely many patterns arbitrarily many times. The event H≤n equals W=0 at that order. Therefore the Gumbel assertion is exactly the finite-window probability after rounding, completing the proof.

## References and attribution

Pavez-Signé, Quiroz, Sanhueza-Matamala, *Universal arrays*, Discrete Mathematics 344 (2021), 112626, arXiv:2001.05767, DOI 10.1016/j.disc.2021.112626. Definition, first-order threshold, and coordinate-overlap argument credited.

The conditional local lemma and Suen-type dependency-graph avoidance inequalities are standard probability techniques; Section 2 provides the required elementary proof rather than asserting a new avoidance theorem. The result is the uniform relative all-pattern avoidance estimate at the universal-array window and its multivariate tilted all-fixed-quota consequence.

No publication or external communication made. Exact candidate for cold independent mathematical and source-prior audits only.
