# Exact finite-market expected-demand calibration for random-order static thresholds

Complete finite answer to the explicit follow-up question in Evidence Press, *Sharp finite-market prophet inequalities for a single threshold*, Nov 24 2026, DOI 10.5281/zenodo.24506643, https://www.evidencepress.org/releases/finite-market-single-threshold-prophet/. This is NOT a new proof of the Arnosti–Ma stockout conjecture: a prior unrefereed proof candidate appears in that paper. Source framework Nick Arnosti and Will Ma, *Tight Guarantees for Static Threshold Policies in the Prophet Secretary Problem*, Operations Research 71(5) (2023)1777–1788, arXiv:2108.12893, §1.3, Theorem 3, §5.2. Source Theorem 4 (and earlier Hoeffding 1956 Corollary 2.1 for fixed mean) already proves the Bernoulli finite minimizer structure used below. We credit source's coefficients, fixed-demand-k asymptotic and all Bernoulli optimization ingredients; the result here is the exact finite heterogeneous value for all demand targets and its optimum, including matching sharp continuous hard instances. Independent internal mathematical audits passed; external priority provisional.

## 1. Setup and result

Fix integers 1≤k≤n. Independent nonnegative atomless values V_i with finite means arrive in uniformly random order, independently of values. The static threshold policy receives the first k values exceeding threshold t≥0. Write D=Σ 1{V_i>t}, and fix expected demand d∈[0,n]. We compare expected reward R(t) to expected offline sum P of the k largest values, only instances P>0. The worst-case ratio over these instances and thresholds with E D=d is F_{n,k}(d). Under atomless distributions every d∈(0,n) is attainable by continuity since P(V_i>0)=1. Moreover all thresholds realizing a given d have the same policy almost surely: monotonicity of each tail and equality of their sum implies no probability mass between them. Thus this defines a genuine calibrated rule, not a choice of an adversarial threshold among inequivalent thresholds. We need only bounded-support atomless values for worst-case constructions, though the support may scale along sequences of hard instances.

For j nonnegative integer set U_k(j)=min(j/k,1), A_k(j)=min(1,k/(j+1)). Define

U_n(d)=E U_k(Bin(n,d/n)),

A_m(s)=min{E A_k(a+Bin(b,(s−a)/b)): integers a,b≥0, a+b≤m, a≤s≤a+b},

where b=0 means s=a and deterministic count a. Then with m=n−1,

F_{n,k}(d)=min{U_n(d), A_{n−1}(min(d,n−1))}.             (1)

For n=1, m=0, A_0(0)=1; formula gives F_{1,1}(d)=d. At d=n, F=k/n (equal to 1 when n=k). At d=0, F=0. Formula applies to every real demand target, not only integers or the original choice d=k. It is a finite explicit minimum of O(n²) binomial expectations; for any rational d it gives exact rational answer via direct sums, with polynomial arithmetic operation count O(n³). This solves the finite value question without a remaining continuous optimization.

## 2. Exact rival-count lower bound

At threshold t let X_i=1{V_i>t}, r_i=P(X_i=1), D_{−i}=Σ_{j≠i}X_j, and e_i=E[(V_i−t)_+]. Uniform random order conditional on all values yields conditional selection probability A_k(D_{−i}) for each eligible i. Independence of V_i from D_{−i} yields exactly

R(t)= t E[min(D,k)] + Σ_i e_i E[A_k(D_{−i})].

This is the source's two-coefficient proof before replacing the rival count by total demand. The prophet is bounded pointwise by k t+Σ_i(V_i−t)_+, hence P≤kt+Σ_i e_i. Since t,e_i≥0,

R(t)/P ≥ min{E U_k(D), min_i E A_k(D_{−i})}.

Hoeffding's fixed-mean Bernoulli comparison for the concave function U_k gives E U_k(D)≥U_n(d). One can alternatively prove by pair averaging: with pair probabilities v,w and S the count from other coordinates, E f(S+Bern(v)+Bern(w)) equals E f(S)+(v+w)E Δf(S)+vw E Δ²f(S). For concave f, given v+w, averaging v and w cannot increase this expectation. Repeated averaging converges to all probabilities d/n; e.g. always average the largest and smallest and decrease sum of squared deviations by half their squared difference, forcing range to zero.

The rival mean is d−r_i≤min(d,m). Since A_k decreases, one may increase rival probabilities until their sum reaches min(d,m), not increasing E A_k. By Hoeffding's fixed-mean extremizer theorem (or source Theorem 4), a minimum at a fixed rival mean is reached at a vector consisting of zeroes, ones and one common interior probability. For completeness, compactness gives an optimal vector with as few interior entries as possible. If two unequal interior entries occur, use the pair formula. At fixed sum their product is strictly between its endpoint minimum and its equalization maximum. A nonzero coefficient permits a strict improvement; if coefficient zero then a boundary entry can be created without objective change. Contradiction. This proves the finite formula for A_m and lower bound (1).

## 3. Sharpness in continuous distributions

For the utilization coefficient, take all values i.i.d. uniform on [1,1+η], η>0, and t=1+η(1−d/n). Then D∼Bin(n,d/n), offline reward lies in [k,k(1+η)] and online reward lies in [E min(D,k),(1+η)E min(D,k)]. Let η↓0. This covers d=0,n as well (events at endpoints have probability zero).

For acceptance coefficient fix d>0 and m=n−1. Let s=min(d,m); choose a minimizing probability vector q∈[0,1]^m of sum s. First take d≤m, so s=d>0. Let the distinguished value V_n exceed t=1 with small probability δ∈(0,d), and give its rivals probabilities q_j(1−δ/d). Thus total mean remains d and rivals converge to the minimizing vector q. Each rival is a mixture of a uniform [0,1] value (ineligible) and a uniform [1,2] value (eligible) with its designated probability. Give V_n the uniform [0,1] component of mass 1−δ and a uniform [M,M+1] component of mass δ, with M=δ^−2. Offline always takes V_n on the enormous event, when M>2; contributions from rivals on all events are ≤2m. Its mean is δ(M+1/2)+O(n). Online enormous contribution is exactly δ(M+1/2) times E A_k(D_{−n}), by independence of own value, rival counts and arrival ordering. All other online rewards are ≤2n. Dividing and letting δ→0 yields ratio →E A_k(Σ Bern(q_j))=A_m(d).

For d>m, all rivals are surely eligible, use values uniform [1,2], and set r_n=d−m>0. Give the last distribution probability 1−r_n to uniform [0,1], probability r_n−δ to uniform [1,2], probability δ to uniform [M,M+1], where 0<δ<r_n and M=δ^−2. Threshold t=1 again yields expected demand d. The enormous value is selected with probability k/n by uniform order, giving limiting competitive ratio k/n=A_m(m) whenever k≤n. This also covers d=n. If n=1 the same construction gives ratio 1 for the acceptance branch; utilization controls the minimum. For d=0 the utilization construction suffices. All constructed distributions are atomless, bounded support per instance, and all calibrating thresholds equivalent almost surely as explained above.

Both branches now have matching limiting hard instances. These are independent values in random order; no assertion about adversarial arrival order or i.i.d. restrictions.

## 4. Optimal fixed demand target

For n=k the optimal value is 1 at d=n. If 1≤k<n, U_n strictly increases on [0,n] by strict stochastic coupling (a positive chance of changing a count below k). A_m is continuous and nonincreasing in s: choose probability vectors at each mean; increase or decrease coordinates by total mass |s'−s| to compare objectives (the independent Bernoulli coupling gives change in expectation ≤|s'−s|). Moreover when m≥k it is strictly decreasing on (0,m): for any s>0 the all-equal vector has positive probability of count ≥k, so any minimizer has at least k positive coordinates; to raise mean from s<m at least one coordinate not yet 1 can increase, and its rival support contains at least k−1 positive coordinates. Conditional on count of other coordinates ≥k−1 the marginal expected A_k change is strictly negative. Thus any such increase strictly decreases the objective. At s=0 A_m=1 and at s=m A_m=k/n.

For k<n, U_n(m)>k/n: indeed U_k(D)≥D/n with strict inequality for 0<D<n, since k<n. At d=m∈(0,n), this gives U_n(m)>m/n≥k/n. At d=0 U_n(0)=0<A_m(0). Hence there is a unique d* in (0,n−1) solving U_n(d*)=A_{n−1}(d*). Formula (1) is strictly increasing up to d* and strictly decreasing from d* to n−1, followed by constant k/n for d≥n−1. This identifies the exact optimal finite demand policy and its guarantee by one monotone root (bisection with rational bounds yields arbitrary precision). The root is algebraic, since finitely many polynomial branches of A_m and U_n in d have rational coefficients on each fixed feasible interval. At d* at least one branch intersects; the strict opposition ensures the corresponding polynomial is nonidentically zero on an interval when d* lies in its interior; endpoints are integers. No closed elementary expression for general n,k claimed.

For example with k=1 and n≥2, A_k(j)=1/(j+1) is convex in j. Its expectation at mean s∈[0,1] is at least 1−s/2, the line through j=0,1, attained by one Bernoulli(s). Thus the optimum d* is the unique root in (0,1) of (1−d*/n)^n=d*/2: at d=1 and n≥2, (1−1/n)^n<1/2. The guarantee is 1−d*/2. As n→∞ this yields d*→W(2), guarantee 1−W(2)/2≈0.573697, where W is the principal Lambert function. This example is a consequence, not a claim of novel asymptotic k=1 formula.

At ordinary fixed demand d=k with n>k, the source Lemma 5 applies at rival count m and mean k (for m=k deterministic). Thus A_m(k)=min_{k≤b≤m} E A_k(Bin(b,k/b)). Moreover exact identity U_n(k)=E A_k(Bin(n−1,k/n)), by the symmetric pair selection identity Σ_i r_i E A_k(D_{−i})=E min(D,k). Since rival mean k(n−1)/n<k, A_m(k)≤U_n(k). Consequently (1) simplifies to

F_{n,k}(k)=min_{k≤b≤n−1} E A_k(Bin(b,k/b)).

For k≤4, source Lemma 6 establishes this equals k/(k+1) for all n>k, the deterministic b=k candidate attaining it. For k≥5, the general finite minimum gives exact finite value; no claim that only endpoint b=n−1 minimizes. The source's all-n asymptotic (or inf over n) is recovered from Lemma 6.

## 5. Attribution and scope

Direct primary source arXiv:2108.12893 §1.3 states Theorem 3 for d=k over arbitrary n, and §5.2 rules out globally optimal fixed demand calibration for k≤4. Its Theorem 4 gives the {0,p,1} minimizer for arbitrary single expectation constraint, explicitly crediting Hoeffding 1956 Corollary 2.1 for the fixed mean case used here. Its Appendix C.1 already writes the exact rival-count selection identity. The all-demand finite sharp formula follows from keeping this exact finite rival count and constructing a vanishing-probability distinguished eligible high value. Evidence Press directly credits the source coefficients, presents an unrefereed proof of the former stockout conjecture, and explicitly lists the exact finite expected-demand rule as an unfinished next direction; no new stockout result is claimed.

Conventional web searches of the exact finite heterogeneous expected-demand value and source title returned original source, Evidence Press's open follow-up statement and Arnosti's 2020 blog calculation for IID fixed demand, not this heterogeneous finite formula. Independent internal review passed; external expert review and priority remain outstanding. No GitHub write, external outreach, or Lean claim.
