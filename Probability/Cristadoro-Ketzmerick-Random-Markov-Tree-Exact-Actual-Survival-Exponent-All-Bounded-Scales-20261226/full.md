# Cristadoro–Ketzmerick random Markov-tree survival: exact exponent with bounded expanding mass ratios

**Review status:** Independent internal mathematical audits passed; original frozen source SHA256 `82615482f5c194993ec467f33f60cc6ea0d7bbfa2cb23ab300bfccb0eea36af9`. No external review or settled priority.

Internally audited manuscript, 26 December 2026. Provisional priority and no claim of accepted correction. This extends the contracting-mass theorem to bounded expanding mass ratios and corrects the residence-time prediction at logarithmic exponent level. Source: G. Cristadoro and R. Ketzmerick, Phys. Rev. Lett. 100, 184101 (2008), arXiv:0801.2756, Eqs. (1), (3), (7)–(9). The paper's mixture approximation uses local holding times, rather than full subtree escape.

## 1. Model and theorem

On the infinite rooted binary tree, independent identically distributed pairs (A_v,B_v) label nonroot edges; within-pair dependence is allowed. Assume 0<A≤a_max<∞, 0<b_min≤B<1 almost surely, and 2EA<1. Set m_o=1, m_v=product of A along its root path, q_o=q0>0, q_v=q0 times product B along the path. Choose q0(1+2a_max)≤1. From v the discrete chain jumps to its parent with probability q_v, to a child w with probability A_w q_w, and otherwise holds. Root's parent is absorbing. The closed chain instead redirects the absorbing jump to root holding. Its invariant law is π_v=m_v/Z, Z=Σ_v m_v, since detailed balance holds and EZ=1/(1−2EA). Let P_I(t) be the quenched survival probability of the absorbing chain started at π.

Define κ=∞ when P(A>1)=0, and otherwise the unique κ>1 satisfying 2EA^κ=1. Define
τ(z)=min(1,κ/(1+z)), with τ(z)=1 if κ=∞;
m(z)=min_{0≤θ≤τ(z)} 2E[(AB^(−z))^θ].
There is a unique z_c>0 satisfying m(z_c)=1, and almost surely
lim_{integer t→∞} log P_I(t)/log t=−z_c.

The original unrestricted minimization root z0 replaces τ(z) by 1. Thus z_c≤z0, with equality exactly when some unrestricted minimizer at z0 lies in [0,τ(z0)]. Otherwise z_c<z0, and a constrained minimizer at z_c is τ(z_c). Indeed, the last follows from convexity in θ and m_orig(z_c)<1. No prefactor or empirical physical statement is asserted.

## 2. Subtree mass

Let W_v=Σ_{w descendant of v, including v}m_w/m_v. It has the same law as W=Z, is independent of its own incoming prefix, and is finite almost surely. For every 0<p<κ, EW^p<∞. For finite κ,
lim_{R→∞} log P(W≥R)/log R=−κ.
Here the weighted branching-process literature supplies stronger power-tail results under additional assumptions; see Jelenković–Olvera-Cravioto, arXiv:1006.3295, Advances in Applied Probability 44(2) (2012), 528–561, DOI 10.1239/aap/1339878723, and the earlier arXiv:0905.1738. We give an elementary derivation of only the logarithmic version used here.

The function 2EA^p is continuous, is below 1 at p=1, and if P(A>1)>0 goes to infinity; convexity gives exactly one crossing beyond 1 and strict inequality before it. If A≤1, it remains below 1 for all p≥1. The first moment follows from the geometric series. For p>1, the truncated recursion W_n=1+A1W_{n−1,1}+A2W_{n−1,2} and the inequality
(x+y+z)^p≤x^p+y^p+z^p+C_p Σ_{i≠j}x_i^(p−1)x_j
for nonnegative entries give a uniform moment bound by induction on ceil(p), since the cross terms involve independent child products (the constant coordinate is harmless). The inequality follows by choosing a largest entry and applying the mean-value theorem to its increment by the other two. Thus EW_n^p≤2EA^p EW_{n−1}^p+C with C independent of n, yielding the conclusion by monotone convergence. The upper log-tail bound follows by Markov for p↑κ.

For the lower, put U=log A and H0(θ)=log E exp(θU). H0(κ)=−log2 and u=H0'(κ)>0 by convexity and H0(1)<−log2. Tilt the edge law at κ by density exp(κU−H0(κ)). For fixed δ∈(0,u), take N sufficiently large that a length-N block with empirical U in [u−δ,u+δ] has tilted probability at least 1/2. Its expected number of good descendants from one vertex lies between (1/2)exp(−κ N(u+δ)) and exp(−κ N(u−δ)), both from the change of measure. The good-block tree is a bounded-offspring subcritical Galton–Watson process with mean M∈(0,1). Its generation count Z_k has EZ_k=M^k and EZ_k²≤C M^k, by conditional variance recurrence. Paley–Zygmund gives P(Z_k>0)≥c M^k. Such a path has weight at least exp(kN(u−δ)) and hence W at least that. Take k=ceil(log R/(N(u−δ))) and then δ arbitrarily small and N arbitrarily large. This proves for each η>0 a constant c_η>0 with P(W≥R)≥c_η R^(−κ−η) for all sufficiently large R.

## 3. The modified root

Continuity of m follows by compact minimization, continuity of τ, and dominated convergence on compact (θ,z) ranges (A bounded above, B bounded below, no negative θ). At z=0, τ=1 and m<1. For large z pick a>0 and b<1 such that P(A≥a,B≤b)>1/2. Then AB^(−z)≥1 on this event, so all allowed θ give a uniform lower bound >1. For z2>z1, if m(z2)<2 its minimizer θ2 is positive, so m(z2)>2E[(AB^(−z1))^θ2]≥m(z1), since B<1 and θ2 is also feasible at z1. Since θ=0 gives 2, this gives strict increase wherever needed and the unique root asserted.

## 4. Effective slow-subtree mass

Write X=−log B>0, U=log A. Let S_r be the union of all full descendant subtrees rooted at v with q_v/W_v≤r. Its complement D_r is ancestor closed. Almost surely it is finite and its root-path lengths are O(log(1/r)) as r↓0: every v in D_r has q_v>r. Choose s>0 with 2EB^s<1, then δ0>0 with 2e^(sδ0)EB^s<1. The expected number of depth-n paths with ΣX≤δ0 n is bounded by (2e^(sδ0)EB^s)^n. Borel–Cantelli proves the depth assertion.

We show almost surely π(S_r)=r^(z_c+o(1)). Upper: for 0<z<z_c choose θ∈(0,τ(z)] with 2E[(AB^(−z))^θ]<1. If needed reduce θ slightly to have θ(1+z)<κ, retaining strict inequality. Regardless of overlap of slow subtrees,
π(S_r)≤Σ_v π_v W_v 1_{q_v/W_v≤r}≤r^z Σ_v π_v q_v^(−z) W_v^(1+z).
The expectation of the sum of θ-powers of m_v(q_v/q0)^(−z)W_v^(1+z) is
EW^(θ(1+z)) Σ_{n≥0}(2E[(AB^(−z))^θ])^n<∞.
Here the prefix and descendants are independent. Thus the unpowered sum is finite almost surely, because θ≤1. The claimed upper power bound follows.

Lower: fix z>z_c, set τ=τ(z), L=U+zX, H(θ)=log E e^(θL), g(θ)=log2+H(θ)>0 on [0,τ]. For θ>0 define I(θ)=θH'(θ)−H(θ). It is nondecreasing since I'=θH'', and tends to 0 as θ↓0 by dominated convergence, using θ|U|e^(θU)≤1/e on U<0. There is θ in (0,τ] with R=log2−I(θ)>0 and R+τ H'(θ)>0. If I(τ)<log2 choose θ=τ and use R+τ H'=g(τ). Otherwise choose θ just below the first point I=log2, where θH'=g(θ)>0. Under the tilt with density e^(θL−H(θ)), the finite means u=E_θ U and x=E_θ X>0 satisfy H'=u+zx.

If τ=1 set w=0, so R+u+zx>0. If τ<1, κ is finite and 1+z>κ. At w0=R/κ we have
R+u+zx+(1+z−κ)w0=u+zx+R(1+z)/κ=(R+τH')/τ>0.
Take w>0 slightly less than w0. Choose η,δ>0 small enough and block length N large enough for the following estimates. Under the tilt a good length-N block (both empirical means U,X within δ of u,x) has probability at least 1/2 by the law of large numbers. Its original expected good-descendant count M_N is at least (1/2) exp(N[R−θ(1+z)δ]); set R_N=log M_N/N. Choose parameters to ensure x−δ>0, R_N>0, and, if w>0,
R_N−(κ+η)w>0,
u−δ+z(x−δ)+R_N+(1+z−κ−η)w>0.
If w=0 the last inequality is interpreted with the w term omitted and follows directly.

For any fixed starting vertex, good blocks form a bounded-offspring supercritical Galton–Watson family. The normalized generation count has bounded second moment by the conditional variance recurrence, and its martingale limit has expectation one. On a positive-probability event, the count at every sufficiently large k is at least c M_N^k for some c>0. There are infinitely many pairwise incomparable deterministic vertices (e.g. words 1^j0), and their descendant families are independent. Almost surely at least one has this success event.

It remains essential to handle subtree mass without conditioning on future branching survival. Fix a deterministic starting vertex and c>0 rational. At relative depth n=kN, the good descendants and their count are measurable in the weights up to that absolute depth. Conditional on that prefix, their W_v are independent with the original law of W. For w>0 each passes W_v≥e^(wn) with probability at least c_η e^(−(κ+η)wn) for all large n. Conditional Chernoff bounds imply that the event of at least c e^(R_N n) good descendants but fewer than half c c_η e^([R_N−(κ+η)w]n) successful ones has summable probability: its bound is exp(−c' exp([R_N−(κ+η)w]n)). Borel–Cantelli simultaneously for the countable starting vertices and rational c therefore gives the success count on the branching success event, with no conditioning on that event in the binomial argument. If w=0 all W_v≥1, so every good descendant passes and the count bound is unchanged.

Choose a successful starting vertex with original constants q_* and π_*. Each successful v at relative depth n has q_v/W_v≤q_* exp(−n[x−δ+w]), while its full subtree mass is at least π_* exp(n[u−δ+w]). These subtrees are disjoint at fixed depth. The combined mass is at least C exp(n[u−δ+R_N+(1−κ−η)w]), omitting terms in w when w=0. For small r choose k=ceil(log(q_*/r)/(N[x−δ+w])). All successful subtrees lie in S_r. The strict parameter inequality shows π(S_r)≥C' r^z for small r. This argument for countably rational z above and below z_c proves the asserted mass logarithmic exponent.

## 5. Actual quenched discrete survival

Eventually the root is outside S_r because q_o/W_o>0. Cut S_r into disjoint descendant subtrees at its first-hit roots v. The closed stationary outward flux across the cut is Σ_v π_v q_v≤rΣ_v π_v W_v=rπ(S_r), and detailed balance makes inward flux equal. Consequently the stationary probability of starting in S_r and staying there for t steps is at least π(S_r)(1−tr), by the union bound over t exit transitions. This event never hits root, so surviving in the killed chain has at least this probability. Take r=1/(2t) for the lower exponent.

For the upper, couple the closed and killed walks until killing. Under closed stationarity the probability of hitting S_r by time t is at most (1+tr)π(S_r), again by union bound over entrances. For paths not hitting S_r, killed survival is bounded by ⟨1_D,P_D^t1_D⟩_π, where P_D is the finite restriction of the killed transition matrix to D=D_r. Extend functions f by zero outside D and at the ghost. Detailed balance gives Dirichlet energy
E(f)=Σ_{v in tree} π_v q_v(f_v−f_parent(v))²
(including the root-ghost edge). Telescoping each root path, Cauchy–Schwarz and counting descendants show, with maximum path length including ghost L_r=O(log(1/r)),
||f||_π²≤L_r Σ_{v∈D}π_v W_v(f_v−f_parent(v))²≤(L_r/r)E(f).
Thus top eigenvalue of P_D≤1−r/L_r. There is no required laziness: symmetry and entrywise nonnegativity give |⟨f,P_D f⟩|≤⟨|f|,P_D |f|⟩, so its absolute norm is at most the top eigenvalue. Hence the no-hit probability is at most exp(−tr/L_r).

Take r=t^(−1+ε), with any fixed ε∈(0,1), to obtain
P_I(t)≤(1+t r)π(S_r)+exp(−tr/L_r).
The second term decays faster than any power; the first has log exponent at most ε−(1−ε)z_c. Let ε↓0 and combine with the lower. This proves the theorem.

## 6. Prior scope

The original C–K formula concerns their random recursive tree in the asymptotic residence-time approximation; the theorem here is for the actual discrete chain, with bounded A and B bounded away from zero. Original Eq1 and the invariant-start distribution are used, not a modified stochastic dynamics. Their earlier underlying random-tree work (including Kearney–Dwyer–Bressloff 1997), later fluctuation studies by Ceder–Agam arXiv:1210.3773 and numerical ensemble investigations by Alus–Fishman–Meiss arXiv:1706.02519, and the separately established weighted-branching-process tail results are credited. Direct conventional primary literature searches did not locate this exact constrained effective-subtree exponent. This is only a provisional priority screen, not an assertion of first discovery. The earlier contracting-case proof and explicit expanding-A example belong to the same research program, not additional named results.
