# Exact joint threshold-count law for the zero-Wright–Fisher process: a tagged immigration transform and sharp small-threshold variance

2 January 2027. Candidate for independent review.

## Abstract and exact source

David Aldous and Mykhaylo Shkolnikov, *Fluctuations of Martingales and Winning Probabilities of Game Contestants*, Electronic Journal of Probability 18 (2013), no.47, DOI 10.1214/EJP.v18-2422, actual author PDF https://arxiv.org/pdf/1211.2045 , §6.1 p.18, Problem 1, asks the distributions of N_b (number of distinct contestant martingales ever reaching level b) and D_ab (total downcrossings from b to a) for the canonical 0-Wright–Fisher process. The authors explicitly state that even determining var(N_b) remains open there; they reduce this variance to a boundary PDE for two tagged alleles. We give a joint generating function by an absolutely convergent series of finite-dimensional, explicitly initialized immigration diffusions, with a uniform factorial truncation bound. In particular the variance is given by a one-stage two-tag discounted exit time, is at most 1/b, and has a sharp asymptotic c/b as b↓0, with c strictly between zero and one specified by independent four-dimensional Bessel exit times. This is an exact recursive probability law for the named process, not a claim of an elementary closed-form distribution or of the same laws for arbitrary 0-feasible martingales.

## 1. Model and statements

We use the source's continuous-time neutral Wright–Fisher normalization: for k labeled coordinates and a remaining aggregate coordinate, the state is the closed simplex Δ_k={x_i≥0, Σ_{i=1}^k x_i≤1}; its generator is

    L f = (1/2) Σ_{i,j=1}^k x_i(δ_ij−x_j) ∂_ij f.              (1)

The aggregate is x_0=1−Σ x_i. Any finite set of labeled current alleles of the infinite Wright–Fisher process evolves with precisely (1); all other alleles can be lumped into x_0. The 0-Wright–Fisher entrance process of [AS13, §6] has labeled continuous component martingale paths on t>0, total mass one, and max component→0 almost surely as t↓0. We use the conditional finite-dimensional dynamics at positive times and this pathwise entrance property, as constructed in [AS13]. There is no artificial labeling at t=0 with a countably infinite collection of positive initial coordinates.

Fix 0<a<b<1. A component contributes one to N_b iff it ever reaches b. After its first b-hit, it contributes one to D_ab each time it reaches a, then must return to b before another downcross can be counted. (The source uses the usual downcrossing definition, allowing completed b-to-a passages.) Let D_i be this component's count, zero if no b-hit. Since a,b strictly separated and interior, these counts are finite almost surely for any finite collection followed to absorption. In the 0-Wright–Fisher process N_b is finite almost surely because E N_b=1/b by optional sampling (AS13); we also prove the factorial bound below. D_ab is consequently finite almost surely: each component that hits b has the ordinary one-dimensional neutral diffusion thereafter, whose absorption time and separated crossings are finite.

For each integer k≥1, define the following finite tagged process, started at x_1=...=x_k=0 and aggregate x_0=1. At every time maintain the set U of tagged indices not yet having reached b. Initially all k are unhit. Until the next first b-hit of any member of U, use diffusion generator

    L_U f = Lf + Σ_{i=1}^k (1_{i∈U}−j x_i) ∂_i f,
                      j=|U|.                                (2)

On hitting b, remove that tag from U, but keep its coordinate evolving thereafter. If several tags hit on the same occasion, remove all of them (equivalently remove them sequentially at zero elapsed time). Once U is empty evolve under L until neutral absorption. Define

    C_k = ∫_0^∞ binom(|U(t)|,2) dt,
    D_i^* = number of completed b-to-a downcrossings of tag i
            after its first b-hit.

The integral ends when |U|≤1. All k first hits and the final neutral absorption occur in finite time almost surely, proved below. Define C_0=0 and the empty product to be one.

**Theorem 1 (joint law).** For every complex z and |w|≤1,

    E[z^{N_b} w^{D_ab}]
     = Σ_{k=0}^∞ (1/(k! b^k))
           E_*[e^{−C_k} ∏_{i=1}^k (z w^{D_i^*}−1)].          (3)

Here 0^0=1. Every summand uses just the (k+1)-allele explicitly specified process (2) with deterministic initial state. The series converges absolutely, uniformly on |z|≤R, |w|≤1 for any R<∞, and truncating after k=K gives a uniform error at most

    Σ_{k>K} ((1+R)/b)^k/k!.                                  (4)

Thus (3), or its power-series coefficients in the unit bidisk, determines the exact joint distribution. It is a finite-dimensional recursive diffusion representation with an explicit absolutely convergent outer series, not an expression in the unknown infinite-contestant distribution. In particular

    E[(N_b)_k] = b^{-k} E_* e^{−C_k} ≤ b^{-k},                  (5)

where (N)_k=N(N−1)...(N−k+1). All positive exponential moments of N_b are finite.

**Theorem 2 (variance).** Let (X,Y) start from (0,0) with generator (2) for k=j=2 and let T_b be the first time either hits b. Then

    E N_b = 1/b,
    Var(N_b) = 1/b − (1−E e^{−T_b})/b².                      (6)

In particular 0≤Var(N_b)≤1/b, strengthening the universal arbitrary-contestant bound of order b^{-2} in the source for this canonical model.

Let Z_i (i=1,2) be independent diffusions on [0,∞), started at zero, with generator (x/2)d²/dx²+d/dx (equivalently one quarter of a squared Bessel process of dimension four). Write T_i=inf{t:Z_i(t)=1}. The positive finite constant

    c_WF = 1−E min(T_1,T_2) = (1/2) E|T_1−T_2| ∈(0,1)

satisfies

    lim_{b↓0} b Var(N_b) = c_WF.                              (7)

It is specified entirely by one classical one-dimensional exit law, whose Laplace transform is

    E e^{−s T_i} = √(2s) / I_1(2√(2s)),   s>0,                (8)

with I_1 the modified Bessel function of order one. Equivalently E min(T_1,T_2)=∫_0^∞ P(T_1>t)^2 dt. Formula (6) is exact for each b, and (7) gives a sharp leading constant, not only an order estimate.

## 2. Finite tagged transform

For a fixed set U of currently unhit tags, put h_U(x)=∏_{i∈U}x_i and c_j=j(j−1)/2. Empty product one. Mixed derivatives in (1), with no repeated-variable derivatives, give exactly

    L h_U = −c_j h_U.
    
The first-order cross term from L(h_U f)/h_U is, for coordinate i,

    Σ_{l∈U} x_i(δ_il−x_l)/x_l = 1_{i∈U}−j x_i.

Consequently

    h_U^{-1} (L+c_j)(h_U f)=L_U f.                            (9)

This identity also identifies the finite-horizon Doob transform including boundary behavior. For a neutral process starting with all x_i>0 for i∈U, the nonnegative process

    Z_t=e^{c_j t} h_U(X_t)/h_U(x)

is a true martingale on every bounded deterministic time interval: Itô and (9) give local martingality and boundedness on that interval. It defines consistent probability measures on paths; under this measure the generator is L_U, by Itô's product rule with any polynomial test function. This process cannot hit a face x_i=0 for i∈U in finite time, since the corresponding neutral coordinate is then absorbed at zero, making the density zero at any later deterministic time. Equivalently L_U is the parent-independent-mutation Wright–Fisher generator with parameter 2 at unhit coordinates and zero elsewhere, including the aggregate, so it has its usual Feller realization on all of Δ_k.

For clarity the latter standard finite-dimensional construction and uniqueness can be supplied without assuming an interior start: take independent squared Bessel processes of dimensions 4 for i∈U and 0 for other coordinates (including aggregate), with initial values x_i. Normalize by their sum and run the normalization with clock ∫4/S(u)du. Itô gives the covariance and drift in (2) under this clock. For j>0 total dimension 4j≥4 and the sum is strictly positive, and the clock diverges at infinite raw time; for j=0 use the process until total extinction and extend the normalized diffusion through its eventual fixation. The usual Bessel clock assertion follows from the logarithm Itô relation d log S=2/√S dB+(δ−2)/S dt: if clock were finite, the martingale and drift would both converge, forcing S to a finite positive limit, incompatible with finite clock on an infinite interval (or with extinction at finite time). The j=0 neutral simplex process is also the standard source's finite-dimensional Wright–Fisher diffusion. Existence for all starting points is thus available, including unhit coordinates zero. Uniqueness in law follows alternatively from polynomial moments: the generator maps polynomials of each bounded degree into that same finite-dimensional space, so the integral equations uniquely solve finite linear ODE systems for all polynomial expectations. Conditional moments yield all finite-dimensional distributions, since polynomials are uniformly dense on the compact simplex. We use the continuous-path Markov realization. This argument also supplies well-posedness of the polynomial martingale problem.

### 2.1 All stages finish, uniformly in initial state

For j≥1 the marginal of any unhit coordinate has generator

    (x/2)(1−x) d²/dx² +(1−jx)d/dx.

Until its first hit of b, solve this one-dimensional equation for a bounded nonnegative mean-time barrier on [0,b]. Define

    q_j(r)=2 [r²(1−r)^{2j−2}]^{-1}
                 ∫_0^r y(1−y)^{2j−3}dy,
    u_j(x)=∫_x^b q_j(r)dr.

Near zero q_j(r)→1 and extends smoothly, by expanding the integrand there. The denominator is positive for 0<r≤b<1, including j=1 with integrand exponent −1, so u_j is bounded and C² on [0,b]. The integrating-factor identity gives L_U u_j=−1, including at zero by continuity. Stopping at the coordinate's hit and at deterministic T, Itô gives E(T∧τ)≤u_j(x)≤u_j(0). Hence each stage's next hit is finite and has expectation uniformly bounded independently of starting state (use any currently unhit coordinate). The same bound applies if there is an instantaneous hit at initial b. There are at most k stages. Once all tags are hit, the neutral diffusion absorbs in a finite uniform expected time: each of its k+1 coordinates has mean time to hit {0,1} equal to −2[x log x+(1−x)log(1−x)]≤2 log 2, obtained by solving the one-coordinate equation or stopping the entropy function. The time when all coordinates are absorbed is bounded by the sum of their individual absorption times; when all are absorbed exactly one equals one. Thus the complete tagged process, for any initial state with all unhit coordinates at most b, has mean duration ≤ Σ_{j=1}^k u_j(0)+2(k+1)log 2. This also proves uniform tightness of its terminal time. Neutral coordinates remain absorbed at 0 or 1; the stopped full paths are constant thereafter. Continuous paths on a finite random compact time interval have only finitely many alternating crossings of two strictly separated levels.

### 2.2 Stopped likelihood and sequential removal

For the finite neutral process where every initial tagged frequency is strictly between zero and b, let E_all be the event that all k tagged coordinates eventually reach b. For any bounded measurable reward R of the entire tagged path (including after their last first hit), we claim

    E_neutral[1_{E_all} R]
      = (∏_{i=1}^k x_i)/b^k · E_*^x[e^{−C_k} R].            (10)

Here the starred dynamics starts from x, uses exactly the same coordinate paths and first-hit/downcross counting rules, but with (2). The reward can be any bounded function of those paths, not necessarily a terminal value.

To see this, consider a stage with U and stop at τ, the first time an unhit tag reaches b. If any unhit coordinate dies before the stage ends, the original all-hit event is impossible. On the transformed side this cannot occur before τ. The likelihood identity at the stopping time follows from Z_t by optional sampling on τ∧T and restriction to τ≤T, then T↑∞ using the finite stage time on the starred side and bounded rewards. At τ the product h_U(X_τ) is exactly b^r h_{U'}(X_τ) if r tags hit simultaneously and U' is U with those tags removed. This is true even if some other unhit coordinate is zero, in which case its contribution on the original all-hit event is zero.

Proceed by backward induction over the number of unhit tags, allowing any fixed history/reward dependence in the conditional continuation. For U empty no transformation is made and the same neutral continuation is used. In a nonempty stage the continuation conditional expectation on the original side equals h_{U'}(X_τ)/b^{j−r} times the remaining starred discounted expectation by induction. The stopped density identity converts this factor to h_U(x)/b^r, since h_U(X_τ)=b^r h_{U'}(X_τ), and contributes e^{−c_j τ}. Multiplying gives h_U(x)/b^j times the full starred discounted expectation. The factor is unchanged with simultaneous hits and no additional discount for zero-length sub-stages. If τ may be infinite on the original side, no all-hit event occurs in that case. The proof starts with nonzero unhit frequencies; continuations with zero frequencies contribute zero and are not divided by zero. This proves (10) for all bounded rewards by conditioning, including signed or complex ones (apply real and imaginary parts).

## 3. Continuity at the entrance

We justify that the right side of (10) divided by its explicit product prefactor converges as all starting tagged frequencies tend to zero. In particular no conditional process started by dividing by h_U=0 is invoked. The following bounded-path argument establishes the needed continuity of the starred rewards with threshold flags, including possible simultaneous hits, for fixed k,a,b.

Take any sequence of starting states x^(n) converging to x in the simplex, with initially unhit tags below or at b. Run the switched process by concatenating the Feller diffusions with generator (2) at their first-hit times. Its coordinate martingale decomposition has drift b_i(t)=1_{i∈U(t)}−|U(t)| X_i(t), uniformly bounded by k+1, and covariation rate a_ij(X)=X_i(δ_ij−X_j), continuous and bounded independent of flags. Thus the laws of paths, drift integrals and continuous martingale parts are tight on uniform-on-compacts path space: the drift paths are uniformly Lipschitz, and the bounded quadratic variations give the standard fourth-moment increment estimate E|M_i(t)−M_i(s)|^4≤C_k|t−s|² by Burkholder–Davis–Gundy. Tightness follows from Kolmogorov's criterion or the equivalent continuous-process modulus criterion. Consider a subsequential joint limit, on a common probability space with uniform convergence on compact time intervals (the standard Skorokhod representation on this Polish path space). Passing bounded martingale tests at finitely many past times, using uniform integrability from bounded drift and bounded coordinate paths on deterministic compact intervals, proves that the limiting decomposition has a continuous martingale part with covariation ∫ a_ij(X)dt, and a drift part with the same Lipschitz bound. This identifies nondegenerate crossing behavior even before identifying the limit's drift flags.

Specifically any coordinate, at any finite stopping time at level a or b, immediately takes values on both sides of that level on arbitrarily short subsequent intervals, almost surely. In a neighborhood of a or b the quadratic variation rate x(1−x) is bounded strictly below by a positive constant and above. By the continuous martingale time-change theorem, the martingale increments are a Brownian motion under a strictly increasing clock whose rate stays in such bounds until the coordinate leaves the neighborhood. Brownian local oscillation (e.g. the law of the iterated logarithm at zero after the stopping time) provides both signs of amplitude larger than the bounded O(t) drift on arbitrarily short intervals. This argument applies to each successive first passage and alternating crossing stopping time, of which only countably many are in question. It also applies at time zero if a tag starts exactly at a threshold.

For continuous paths starting strictly below b (or at b, counted as an immediate hit), uniform convergence on compact intervals plus this crossing property implies convergence of the first hit time of b, allowing infinity if no finite hit occurs: on compact subintervals strictly before first hit the maximum stays below b; just after a finite hit there exists a strict overshoot, so the approximating path hits by that time. For initial at b there is the same strict overshoot upper bound, and no lower bound needed. Apply this coordinatewise, so simultaneous hits are handled without any assumption of distinct hit times. Therefore the unhit indicators of the approximating paths converge for every t outside the finite set of limiting first-hit times on each compact interval. Bounded convergence under the time integral identifies the limiting drift exactly as (2) with its own unhit flags. Consequently the limit is the unique switched process: use uniqueness in law of the fixed polynomial martingale problem until the first hit, then conditional uniqueness at each successive hit, with all ties removed there. For a fixed-stage martingale problem the stopped law is unique because a stopped solution can be extended using the well-posed Feller continuation. Conditional martingale identities at stopping times follow by optional sampling; there are only finitely many stages. This identifies every subsequence and hence the entire convergence.

In particular on every compact interval, first-hit and subsequent alternating downcross times converge whenever finite, using the same crossing argument and induction over the sequence of separated threshold levels. At a deterministic terminal time T which is not equal to any such crossing time, the corresponding finite crossing counts by T therefore converge. To justify this without assuming an a priori bound on the number of approximating crossings, uniform convergence to the continuous limiting path yields a common positive time gap for moves between a and b on [0,T]: choose a modulus-of-continuity interval on which the limiting path changes by <(b−a)/3, and approximating path discrepancies <(b−a)/3 in total. Thus only finitely many such moves can occur and no spurious extra crossing survives. For the limiting process the total crossing set is finite a.s. after eventual absorption. Select deterministic T increasing to infinity outside the at most countable set of atoms of all these stopping-time distributions. Up to such T the counts converge a.s. in the path coupling, and bounded convergence applies to bounded functions of the counts and to the discount e^{-∫_0^T c_j dt} (the drift flag convergence also implies the discount integral convergence). By the uniform expected terminal-time bound above, taking T large makes the probability of uncompleted absorption uniformly small. On its complement all full-path counts and the discount integral coincide with the truncated ones. Hence the expectation of e^{-C_k} times any bounded function of the finite vector (D_1^*,...,D_k^*) converges as x^(n)→x. This proves the entrance continuity used below at x=0, where all tags are initially unhit and the aggregate is one.

The argument used only ordinary finite-dimensional diffusion facts (polynomial martingale problem, continuous martingale time change and local oscillation) and does not presume an inaccessible limit h=0.

## 4. Exact factorial expansion at the zero-entrance

Start at positive time t in the source's 0-Wright–Fisher process and condition on its past. Its current allele masses x_\alpha sum to one. On the event G_t that max x_\alpha<b, count N_b(t) and D_ab(t) from the future alone, resetting every component to unhit. By the process's entrance property, almost surely all sufficiently small t have G_t and no component has hit b before t, so these future counts then equal their full-history values N_b and D_ab. Even if G_t holds at a later time with past hits, the future reset counts themselves are well-defined. For the canonical process only finitely many masses are positive at t>0 (AS13); equivalently one may use monotone finite-coordinate approximations for the factorial sums.

Let N=N_b(t), D=D_ab(t). Pathwise

    z^N w^D = ∏_\alpha [1+1_{\{\alpha\ {\rm ever\ hits}\ b\}}
                                (z w^{D_\alpha}−1)].

A product over distinct selected labels yields the exact inclusion expansion by subsets. Replacing each subset by k! ordered tuples and using (10) on their projected k-tag dynamics, the conditional contribution of order k on G_t is

    1/(k! b^k) · Σ_{distinct α_1,...,α_k}
       (∏_i x_{α_i}) R_k(x_{α_1},...,x_{α_k};z,w),

    R_k(x;z,w)=E_*^x[e^{-C_k}∏_i(z w^{D_i^*}−1)].             (11)

For |z|≤R and |w|≤1, |R_k|≤(1+R)^k, and the ordered weight sum ≤(Σ x_\alpha)^k=1. Thus the term bound is exactly ((1+R)/b)^k/k!, uniformly in the random state on G_t. At fixed k the weight sum tends to one as max x_\alpha→0: sample k labels independently from the mass distribution, and use the union bound P(duplicate)≤binom(k,2) Σ x_\alpha²≤binom(k,2) max x_\alpha. By the continuity proved in Section 3, R_k(x;z,w)→R_k(0;z,w) as all its coordinates tend to zero. This convergence is uniform over a sufficiently small cube around zero for each fixed z,w, by the sequential criterion for continuity. Therefore (11) converges a.s. on sufficiently small t to the corresponding term in (3).

For |z|,|w|≤1 the entire pathwise generating function is bounded by one in absolute value; the probability of G_t^c tends to zero. Dominated convergence for this generating function and the summable outer term bound prove (3) first on the unit bidisk.

For the factorial moments repeat the expansion without reward, simply counting ordered k-tuples all attaining b. On G_t the conditional factorial expectation is at most b^{-k} by (10) and the weight sum bound. As t↓0, 1_{G_t}(N_b(t))_k→(N_b)_k a.s.; Fatou gives E(N_b)_k≤b^{-k}. This proves integrability and then dominated convergence (N_b(t)≤N_b), so the fixed-k limit is exactly (5). In particular the series E(1+r)^{N_b}=Σ r^k E(N_b)_k/k!≤exp(r/b) for r≥0 by monotone convergence. Thus the joint PGF is entire in z at each fixed |w|≤1, with dominated convergence on compact z sets, and (3) extends by the identity theorem or direct integrable expansion. The right side is also entire in z and analytic for |w|<1 (bounded expected powers of w within compact disks). Uniform convergence and the explicit tail bound (4) follow. Hence the joint distribution is uniquely recovered by its Taylor coefficients at z=w=0 with ordinary Cauchy coefficient extraction; the outer series is an explicit convergent recipe with error (4).

No assertion of elementary formulas for the coefficients is needed. Each R_k is a finite-dimensional killed/immigration diffusion expectation with given generator, thresholds, initial state and bounded weight; it can equivalently be derived by finite recursive backward boundary problems until absorption, with two alternating flags for the already-hit tags. This is not the source's original infinite-contestant probability or its unresolved singular initial limit.

## 5. Variance and sharp coefficient

When k=1 the killing potential is always zero, so (5) gives E N_b=1/b. When k=2 the potential equals one until the first tag hits b and zero thereafter. Thus C_2=T_b exactly, including simultaneous removal, yielding (6) by Var N=E(N)_2+EN−(EN)^2.

Let b↓0 and rescale both unhit tagged paths by Y_b(t)=X(bt)/b until their first hit of level one. Their two-coordinate generator in these variables is

    (1/2) Σ_{i,j=1}² y_i (δ_ij−b y_j) ∂_ij
                       + Σ_i (1−2b y_i) ∂_i.                (12)

The limiting generator has independent coordinates (y/2)∂²+∂, both initially zero. For precise paths convergence one can localize before either coordinate reaches a fixed upper bound greater than one, use the same bounded drift/covariance tightness estimate and polynomial martingale-test limit as in Section 3, and use uniqueness of the limiting independent square-root diffusion (equivalently Z_i=|B_i^{(4)}|²/4 for independent standard four-dimensional Brownian motions). Local uniqueness follows from the one-dimensional squared Bessel martingale problem or its standard square-root SDE uniqueness, and the independent pair's product law. A stopped limit at an auxiliary larger bound separates this localization from the level-one exit. At the level-one first hit the coordinate diffusion is nondegenerate, so the Brownian oscillation argument gives the required strict overshoot. Thus T_b/b converges in law to min(T_1,T_2), by the same hitting-time continuity argument.

Uniform integrability is elementary. Before T_b both original coordinates are below b; for b<1/4, an unhit coordinate has drift 1−2X_i≥1−2b≥1/2. Optional sampling of its martingale decomposition at T_b∧t gives

    (1−2b) E(T_b∧t) ≤ E X_i(T_b∧t)−x_i ≤ b,

for any initial tagged state below b. It follows that uniformly from any such state E T_b≤2b. By the strong Markov property applied at deterministic multiples of 4b before the stage exits, Markov's inequality shows P(T_b>4bn)≤2^{-n}. This bounds every positive moment of T_b/b uniformly and yields convergence of its mean. Also 0≤T_b−(1−e^{-T_b})≤T_b²/2, whose expected value divided by b tends to zero by the same uniform second moment. Therefore (6) gives

    b Var(N_b) = 1−E[(1−e^{-T_b})/b]
                 → 1−E min(T_1,T_2).

For Z_i the generator sends x to one. Optional sampling up to T_i∧t gives E(T_i∧t)=E Z_i(T_i∧t)≤1; hence T_i finite almost surely, and dominated convergence of the stopped coordinate (bounded by one) gives E T_i=1. T_i is strictly positive a.s. by path continuity and its law is nonconstant: Z=|B^{(4)}|²/4, so its level-one hit is Brownian exit from the radius-two Euclidean ball, which has positive probability to occur before any positive time and positive probability to remain inside for that long. Independence gives E min =1−E|T_1−T_2|/2 strictly between zero and one. Finally the bounded solution of (x/2)u''+u'=su, u(1)=1, regular at zero, is proportional to x^{-1/2} I_1(2√(2s x)). Its limit at zero is √(2s) times that proportionality constant, yielding (8). This can be verified termwise from the entire I_1 series (singular second solution excluded); Itô up to the finite exit and bounded convergence identifies it as the Laplace transform. All constants here correspond precisely to the generator (1).

## 6. Prior and exact scope

[AS13] D. Aldous and M. Shkolnikov, *Fluctuations of Martingales and Winning Probabilities of Game Contestants*, Electronic Journal of Probability 18 (2013), 47, DOI 10.1214/EJP.v18-2422, actual https://arxiv.org/pdf/1211.2045 . Section 6 gives the canonical zero-entrance via ranked Wright–Fisher and consistent labels; §6.1 p.18 Problem 1 asks both distributions, and explicitly prints the two-coordinate boundary problem and states even variance is open in that text. We credit the prior 0-feasible formalization, expectation E N_b=1/b, general variance bound, and the two-tag PDE reduction. The standard generator, h-transform, Bessel and diffusion facts are not new. The new combination is the product of unhit tags, its exact eigenvalue c_j and successive immigration removal, which resolves the singular initial-frequency prefactors and gives the convergent joint law and sharp small-b variance.

Actual dual independently designed normalized statement-only top10 searches over AIRR5391 and WRS14045 on Jan2 returned no exact match. Closest primary AIRR AIRR-2027-5FGP3GJ1KH9KWB7N v1 Jan1 2027 is separation cutoff and genealogical extinction of a discrete two-type refresh chain; ARR-2026-4FD5K9V7EH9JSSJJ v1 Dec10 is stationary Jacobi/Wright–Fisher logarithmic Sobolev analysis. WRS-P011068 Dec20 is variance of iid sample Dirichlet Pareto maxima/generators, and WRS-P011180/P011174 Dec20 are catalytic renormalization and equilibrium interaction laws, all actual abstracts inspected and distinct. Direct current searches for threshold winners/downcrossings, joint-hit h-transforms and small-threshold variance found AS13 and generic Wright–Fisher sources, no exact answer. Own canonical Probability tree 14,336 paths (nontruncated) has adjacent Hummel mutation/CDI and Wright–Fisher models, none with this target. These are scoped searches, not proof of exhaustive novelty.

The result gives the joint law as a convergent finite-dimensional diffusion expansion with a sharp variance limit. It does not claim a closed elementary formula for the full count law, a normal limit at b↓0, a solution of the separate Brownian coupling Problem 2, or any assertion about all possible 0-feasible processes. Independent cold review pending.
