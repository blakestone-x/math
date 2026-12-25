# Full-information shelf life for every retained rank: optimal monotone thresholds and sharp limiting thresholds

Blake Stone, AI-assisted mathematical research candidate, 25 December 2026.

## 1. Source, prior and model

Aiko Kurushima and Katsunori Ano, *Full-information duration problem and its generalizations*, RIMS Kōkyūroku 1682 (2010), pp. 50–54, §3, https://www.kurims.kyoto-u.ac.jp/~kyodo/kokyuroku/contents/pdf/1682-07.pdf, ends with a conjectured one-stage-look-ahead threshold when the selected item must be a record at acceptance and thereafter earns a unit reward while its relative rank is at most two. Porosiński, Skarupski and Szajowski, *Duration problem: basic concept and some extensions*, arXiv:1605.08364, §3.5, Conjecture 1, repeats this formulation. The original source's 2010 proof of time closure and printed coefficient expression have inconsistencies; Section 5 below supplies a direct corrected derivation.

Important priority: same authors' later *A Note on the Generalization of Utility Maximizing Problem in Optimal Stopping*, Sophia Economic Review 58 (2013), pp. 87–93, https://fe.sophia.ac.jp/wp/wp-content/uploads/2024/02/58-09.pdf, Theorem 3 on p.92, already claims optimal threshold for retained rank two. Thus we do not claim first solution of that rank-two question, notwithstanding the 2016 review's repetition. The 2013 paper's conclusion p.93 expressly suggests the generalization to any retained rank m. This is the scope of our theorem. Classical retained rank one full-information duration thresholds and asymptotic gain are prior (Ferguson–Hardwick–Tamaki 1993, Mazalov–Tamaki 2006). Szajowski–Tamaki 2016 shelf-life problem with relative ranks observed only and ability to stop at first or second record is a different no-information model. Porosiński–Skarupski–Szajowski geometric random horizon rank-two result (§3.6) is not our fixed deterministic horizon. We use only the record-only acceptance restriction and no recall.

Fix retained rank r≥1 and a finite deterministic observation horizon. Observations are IID with known continuous distribution. By probability integral transform assume uniform on [0,1], with larger values better. One may accept only a new record value; if accepted, receive one unit each period from that observation inclusive until immediately before its rank first exceeds r or horizon ends. If never accepted receive zero. Write n for remaining number of periods including current record x, and q=1−x for probability a new observation exceeds it. Relative-rank payoff is unaffected by monotone probability transform. We prove the optimal stopping rule for every integer r,n, threshold monotonicity, asymptotic constant at fixed r, and large-r asymptotic of that constant.

## 2. Immediate reward and continuation at the next record

Using superscript r when needed, define

    U_n^r(q)=E min(n,T_r(q))
            = Σ_{j=0}^{n−1} P(Bin(j,q)≤r−1),             (1)

where T_r(q) is the number of subsequent Bernoulli(q) observations needed to see r exceedances. For q=0 set T_r=∞ and U_n=n; also U_0^r=0 and U_n^0=0 by convention. The duration at acceptance is exactly min(n,T_r), because when the rth later larger observation arrives the selected item first has rank r+1. This is the expected payoff of stopping in state (n,x).

If instead wait for the next record and accept it immediately (if one appears), then waiting time K~Geom(q) on {1,2,...}, and next value is x+q V with V uniform [0,1] independent of K. Indeed the first success among IID observations has this waiting distribution, and conditional on being larger than x its value is uniform on (x,1). Its defect is qW, W=1−V uniform [0,1]. Thus the expected one-stage payoff is

    C_n^r(q)=E[1{K<n} U_{n−K}^r(q W)]
            = Σ_{k=1}^{n−1} (1−q)^{k−1} ∫_x^1 U_{n−k}^r(1−y)dy.   (2)

At q=0 no future record and C=0. Stopping at once is better than one-stage continuation exactly if R_n^r(q):=C_n^r(q)/U_n^r(q)≤1. This comparison alone does not prove global optimality without the closure shown below.

## 3. Universal elasticity lemma and monotone defect

Let A_n(q)=E min(Bin(n,q),r). The stopped sum of Bernoulli successes at time min(n,T_r) is min(Bin(n,q),r) on the same path. Bounded optional stopping (or elementary linearity conditioned on taking each trial) gives A_n(q)=q U_n^r(q). Differentiation of binomial expectations gives

    A'_n(q)=n P(Bin(n−1,q)≤r−1)=n F_{n−1}(q).                (3)

To verify (3), for any function g on {0,...,n}, differentiating its binomial expectation makes n times the binomial(n−1,q) expectation of g(B+1)−g(B); the latter equals 1{B<r} for g(k)=min(k,r). Write F_m(q)=P(Bin(m,q)≤r−1), identically 1 when m<r. Since A_n(0)=0, A_n(q)=n∫_0^q F_{n−1}(v)dv.

For 0<q<1 introduce elasticity

    e_n(q)=−q ∂_q log U_n(q)
          =1−q A'_n(q)/A_n(q)
          =1−F_{n−1}(q)/∫_0^1 F_{n−1}(qt)dt.              (4)

We show e_n is nondecreasing both in q and n. For m≥r, F_m(q) is the survival function of the beta distribution with parameters r,m−r+1. This follows by differentiation of binomial CDF or the distribution of the rth smallest out of m IID uniform samples. Its density proportional to q^{r−1}(1−q)^{m−r} is log-concave. Its survival function is decreasing and log-concave: for any z inside support, ratio density(z+t)/density(z) is nonincreasing z at fixed t≥0 (zero beyond endpoint), by concavity of log density. Integrating over t gives survival(z)/density(z) nonincreasing, hence hazard −(log survival)' nondecreasing. It follows that for fixed t∈[0,1], the ratio F_m(q)/F_m(qt) is nonincreasing in q: its log derivative is (log F)'(q)−t(log F)'(qt)≤0, because these derivatives are nonpositive, nonincreasing. This also holds when F_m≡1. Thus each F_m(qt)/F_m(q) is nondecreasing q, and (4) implies e_n(q) nondecreasing q. All ratios finite positive for q∈(0,1).

For monotonicity in n, binomial addition yields, for m≥r−1,

    F_{m+1}(q)/F_m(q)
      =1−q P(Bin(m,q)=r−1)/F_m(q).

The conditional mass ratio is nondecreasing q: divide each lower binomial pmf by the pmf at r−1, giving constant times (q/(1−q))^{k−(r−1)} for 0≤k≤r−1, a sum nonincreasing q. Its reciprocal is nondecreasing, and multiplying by q preserves this. If m<r−1 both CDFs identically 1. Consequently F_{m+1}(q)/F_m(q) nonincreasing q, so for t∈[0,1],

    F_{m+1}(qt)/F_{m+1}(q) ≥ F_m(qt)/F_m(q).

Integrating and using (4) gives e_{n+1}(q)≥e_n(q). This proves both monotonicities.

Now let 1≤m<n and w∈[0,1]. We claim

    q ↦ U_m(qw)/U_n(q) is nondecreasing.                    (5)

For w>0, logarithm derivative with respect to log q equals e_n(q)−e_m(qw)≥0 by the two monotonicities. For w=0 numerator constant, denominator nonincreasing by (1), so same conclusion. Extend to endpoints by continuity. For m=0 use zero.

Couple K(q) across q∈(0,1] using the first success in a common IID uniform sequence with success threshold q. K(q) decreases pathwise in q. Use common independent W. For q1<q2, (5) and monotonicity of U_m in its horizon give for every paired sample (with reward zero when K≥n)

    U_{n−K(q1)}(q1 W)/U_n(q1) ≤ U_{n−K(q2)}(q2 W)/U_n(q2).

Thus R_n^r(q) nondecreasing q. For n≥2, strict inequality in expectation when q1<q2: event all of first n−1 uniforms exceed q1 but at least one is ≤q2 has probability (1−q1)^{n−1}−(1−q2)^{n−1}>0, yielding zero left and positive right. The argument extends to q1=0 by definition. R continuous on [0,1] by finite sums and U_n>0. In particular the stopping region in value x is an upper interval, for every r.

## 4. Time closure, global optimum and exact finite endpoints

Write u_n(x)=U_n^r(1−x), g_n(x)=u_n(x)−C_n^r(1−x). The next-record payoff recurrence in n is immediate from (2):

    C_{n+1}^r(1−x)=x C_n^r(1−x)+∫_x^1 u_n(y)dy.

Also

    U_{n+1}^r(1−x)−x U_n^r(1−x)
      =1+(1−x)U_n^{r−1}(1−x).                            (6)

To see (6), after the first future Bernoulli trial the remaining required number of exceedances is r if failure (probability x) and r−1 if success, and the current period earns one. These equalities yield

    g_{n+1}(x)=x g_n(x)+D_n(x),
    D_n(x)=1+(1−x)U_n^{r−1}(1−x)−∫_x^1 u_n(y)dy.

For fixed x, define P_{n,r}(y)=P(Bin(n,1−y)≤r−1) increasing in y, and P_{n,0}=0. Then by (1)

    D_{n+1}(x)−D_n(x)
      =(1−x)P_{n,r−1}(x)−∫_x^1 P_{n,r}(y)dy ≤0,

because first term ≤(1−x)P_{n,r}(x), and every integrand at least that endpoint value. Therefore if g_h(x)<0 first occurs at h≥2 (g_1=1), we have D_{h−1}<0 by recurrence. Then D_n≤D_{h−1}<0 for all n≥h−1, and recurrence implies all later g_n(x)<0, including x=0. The contrapositive is precisely g_{n+1}(x)≥0 ⇒ g_n(x)≥0. Induction yields all earlier horizons. Together with Section 3, from a stopping state any later record (larger x with strictly fewer periods) is still a stopping state.

The state at record arrival is (n,x), with transition to next record according to (2) or no next record payoff zero; all observations until the next record are ineligible and do not change the future conditional IID law. Backward induction on n: in a state with g_n≥0, every possible next record state also has nonnegative g and by induction optimal accepts there if it was reached; the optimal continuation value is exactly the single-next-record payoff ≤ immediate u_n. Thus accepting is optimal. In a state with g_n<0, the feasible plan to accept next record gives more than immediate payoff; optimal continues. This proves global optimality of the one-stage-look-ahead rule, not merely local optimality. Equal payoff ties can be broken in favor of acceptance.

The threshold is exact: q=0 gives R=0. At q=1, current value zero and a next record arrives immediately if n≥2. U_n(1)=min(n,r), while C_n(1)=∫_0^1 U_{n−1}(w)dw. If n≤r, C=n−1<n=U_n. If n=r+1, C=r=U_n, and all q<1 strict stop. If n≥r+2, U_n(1)=r but U_{n−1}(w)>r for w<1 with positive probability of not yet seeing r exceedances after r future trials; C>r. Hence:
- for n≤r+1, stop at every record, threshold x_n=0 (ties harmless);
- for n≥r+2, unique q_n∈(0,1) solving R_n^r(q_n)=1, and threshold x_n=1−q_n. Stop at the first record x≥x_n, or never if none.

Time closure implies x_{n+1}≥x_n. For positive q roots it is strict once n≥r+2: if first zero of g_n(x) occurs at h≤n, g_{h−1}>0 and x>0 imply D_{h−1}<0, and all later g strictly negative; so at g_n=0, D_n<0 and g_{n+1}<0. Since R_{n+1} strictly monotone, x_{n+1} > x_n. This also gives a stable bisection procedure using the one-dimensional ratio. No assumption on the optimal rule other than record-only acceptance, fixed horizon and no recall is used.

## 5. Retained rank two and the earlier printed formula

When r=2,

    u_n(x)=Σ_{j=0}^{n−1}[x^j+j(1−x)x^{j−1}]
          =2Σ_{j=0}^{n−1}x^j−n x^{n−1}.

The j=0 second term is zero. In particular u_n(1)=n, u_1=1. Kurushima–Ano 2010 and the 2016 review display variants with upper sum n−1 on an index starting at 1, which would give u_n(1)=n−2 and cannot be right under the source's stated duration convention. Deriving the payoff from (1) avoids any such indexing ambiguity. Integration gives

    ∫_x^1 u_m(y)dy=2Σ_{j=1}^m (1−x^j)/j−(1−x^m).

Consequently the correct one-stage difference polynomial is

    g_n(x)= Σ_{j=0}^{n−1}(3−2H_{n−j−1}+2H_j)x^j−2n x^{n−1},   (7)

where H_0=0 and H_k=Σ_{i=1}^k1/i. The coefficient a_j=3−2H_{n−j−1}+2H_j is precisely used in the 2010 source's p.53 proof, but its conjecture on p.54 and 2016 restatement have an inner harmonic upper index one smaller. Also their stated s_1=1 cannot be a threshold for the payoff that counts current time as one; at the final eligible record one must accept. Under that actual model n=1,2,3 always stop (at x=0 for n=3 a tie).

As an independent rank-two check of value closure, a_j strictly increasing. For n≥4, g_n(0)=3−2H_{n−1}<0 and g_n(1)=n>0. Coefficients before degree n−1 therefore have at most one transition from negative to positive, and the final coefficient may be negative. If final is negative, Descartes' rule gives at most two positive roots, one forced in (0,1) and another in (1,∞) by negative leading coefficient and g_n(1)>0. If final nonnegative, at most one positive root, forced in (0,1). Zero coefficients do not affect the sign rule. This verifies the threshold sign on (0,1) and agrees with the general elasticity proof. We emphasize corrected formula and proof rather than novelty for r2, since 2013 Theorem 3 already claims rank-two result.

## 6. Fixed retained rank, large-horizon limit

For fixed r define

    A_r(t)=E min(Pois(t),r),
    U_r(t)=A_r(t)/t=∫_0^1 P(Pois(tv)≤r−1)dv,  U_r(0)=1.

The identity follows by differentiating A_r: derivative P(Pois(t)<r), A_r(0)=0, or by stopped Poisson process. At q=t/n for any fixed positive t, uniformly over m≤n and 0≤w≤1,

    U_m^r(t w/n)/n → ∫_0^{m/n} P(Pois(t w v)≤r−1)dv,

where the notation means the difference tends to zero uniformly, with the displayed moving upper bound. Proof: compare Bin(j,tw/n) to Pois(jtw/n) in total variation by Le Cam bound j(tw/n)^2≤t²/n; the Poisson CDF is uniformly Lipschitz in its argument since its derivative bounded by 1, so the sum in (1) divided by n is a uniform Riemann approximation. (The classical binomial-to-Poisson error may also be obtained by coupling each Bernoulli trial with Pois(tw/n), then union bound.) Hence U_n^r(t/n)/n→U_r(t). Likewise the geometric waiting distribution K/n converges to Exp(rate t), or directly the weights q(1−q)^{k−1} in (2) give Riemann integrals. It follows that

    C_n^r(t/n)/n →
       ∫_0^1 t e^{-ta} ∫_0^1 (1−a) U_r(t(1−a)w)dw da
       = (1/t)∫_0^t U_r(v)(1−e^{−(t−v)})dv.

The last equality uses change v=t(1−a)w and Fubini, all integrands nonnegative bounded. Therefore the ratio converges to

    R_r(t)=[∫_0^t U_r(v)(1−e^{−(t−v)})dv]/A_r(t).          (8)

This continuous function strictly increases from zero to infinity. To justify strictness, the elasticity of U_r(t) is 1−F(t)/∫_0^1F(tw)dw with F(t)=P(Pois(t)≤r−1) the survival of Gamma(shape r, rate 1); its log-concavity follows by the same density-ratio proof from Section 3. Thus e(t)=−t(log U_r)' increases t. For any a,w∈[0,1], ratio (1−a)U_r(t(1−a)w)/U_r(t) increases t by derivative using e(t)≥e(t(1−a)w). It decreases a for fixed t,w: rewrite numerator as ∫_0^{1−a} F(twv)dv≥0; domain shrinks with a. Couple Exp(rate t) by common Exp(1)/t, set reward zero if a≥1, and use common W. Larger t gives weakly higher ratio pathwise and strictly higher on the positive probability event a(t2)<1≤a(t1). This proves strict monotonicity. As t↓0, probability of wait within horizon ≤1−e^{-t}→0 and normalized reward ratio bounded (U_r(t)→1), so R→0. As t→∞, A_r(t)→r and U_r(v)~r/v. In (8), numerator ∼r log t: upper bound by ∫_0^t U_r; lower integrate v≤t−√t, where 1−exp(−(t−v))≥1−e^{-√t}, and use U_r(v)~r/v. Thus R(t)∼log t→∞.

There is a unique positive t_r defined exactly by

    A_r(t_r)=∫_0^{t_r} U_r(v)(1−e^{−(t_r−v)})dv.            (9)

For t_-<t_r<t_+, (8) shows R_n^r(t_-/n)<1<R_n^r(t_+/n) for large n. Unique finite thresholds imply t_-<n q_n<t_+, proving

    n(1−x_n) = n q_n → t_r.

This reproduces classical rank-one asymptotic, and extends it to every fixed retained rank. Numerical Simpson/bisection illustrations (not rigorous numerical certificates): t_1≈2.11982441, t_2≈2.99249789, t_3≈3.83988207, t_4≈4.68057430, t_5≈5.52180326, t_10≈9.78500811.

## 7. Large retained rank asymptotic of the limiting threshold

As r→∞, the unique t_r of (9) satisfies

    t_r = r−sqrt(r log r)(1+o(1)).                          (10)

This concerns the continuum limiting constants after n→∞ at each fixed r; not a claim of simultaneous n,r asymptotics without additional analysis.

Proof. Define B_r(t)=E(Pois(t)−r)_+, so A_r(t)=t−B_r(t). Substitution into (8) yields numerator minus A_r(t) exactly

    B_r(t)−1+e^{-t}−J_r(t),
    J_r(t)=∫_0^t (B_r(v)/v)(1−e^{−(t−v)})dv ≥0.

For t<r and 0<v≤t, termwise comparison of Poisson probabilities gives for k≥r+1

    [p_v(k)/v]/[p_t(k)/t] = e^{t−v}(v/t)^{k−1}
      ≤ exp(−(r/t−1)(t−v)),

using log(v/t)≤−(t−v)/t. Sum after multiplying by k−r to get B_r(v)/v ≤ [B_r(t)/t] exp(−(r/t−1)(t−v)). Integrate v to obtain J_r(t)≤B_r(t)/(r−t).

Fix a>0 and put t=r−a sqrt(r log r), positive for large r. Stirling p_t(r)=e^{-t} t^r/r! = r^{−1/2−a²/2+o(1)}: log of exponential part = r log(t/r)+r−t=−a² log r/2+o(1), Taylor cubic remainder O((log r)^{3/2}/sqrt r)=o(1), and log Stirling prefactor −(1/2)log r+O(1). Since p_t(r+j)≤p_t(r)(t/(r+1))^j for j≥1,

    B_r(t) ≤ p_t(r) Σ_{j≥1} j(t/(r+1))^j
            ≤ r^{(1−a²)/2+o(1)}.

Conversely for 1≤j≤floor(sqrt r/log r), p_t(r+j)/p_t(r)=∏_{k=1}^j t/(r+k). Log ratio is −O(j sqrt(log r/r)+j²/r)=o(1) uniformly in this range, for fixed a. Therefore B_r(t)≥(1−o(1))p_t(r)Σ_{j≤sqrt r/log r}j=r^{(1−a²)/2+o(1)}. Bounds suffice without sharper logarithmic prefactors.

If a>1 then B_r(t)→0, so gap <0 eventually. If 0<a<1 then B_r(t)→∞ and J≤B/(r−t)=o(B), so gap >0 eventually. Since the ratio in (8) strictly increasing and its unique root t_r occurs at gap zero, for any fixed 0<δ<1 and all sufficiently large r,

    r−(1+δ)sqrt(r log r) < t_r < r−(1−δ)sqrt(r log r).

This is (10). In particular the retained-rank threshold grows asymptotically like r but lies below it by the precise moderate-deviation scale.

## 8. Priority status

Primary 2010 Kyoto source and 2016 review explicitly state rank-two record-only conjecture; later 2013 Sophia paper Theorem3 already claims it and p.93 explicitly proposes general retained rank m. This is why the manuscript claims only all-r new scope and new limiting hierarchy, not first rank-two resolution. Indexed searches for Kurushima–Ano conjecture, full-information shelf life for top k, and fixed deterministic horizon surfaced the original 2010 conjecture, 2013 later theorem, rank-one classical results, geometric random horizon, and no-information shelf-life papers, not a matching all-r theorem. Separate direct WRS exact source ID 1605.08364, title Full-information duration problem and its generalizations, fulltext duration problem relatively best second best full information, exact 2013 title A Note on the Generalization of Utility Maximizing Problem in Optimal Stopping, title/fulltext Kurushima Ano retained rank duration, fulltext duration relatively best remains within rank, all zero matches. Separate reviewer also directly read 2013 p.93 retained rank m clause and found only original and r≤2 related indexed results. All-r priority remains provisional. No Lean claim, no claim of optimality when second/other non-record candidates can be accepted or when recall is allowed.
