# A joint Gaussian law for small-threshold winner counts and downcrossings in the zero-Wright–Fisher process

2 January 2027. Companion to the exact joint-law theorem; internal independent mathematical reconstruction passed.

## Abstract

For the canonical 0-Wright–Fisher process of Aldous and Shkolnikov (2013, Problem 1), let N_b count distinct contestants whose probability ever reaches b, and D_{a,b} count all completed downcrossings from b to a. For every fixed 0<ρ<1, take a=ρ b. As b↓0, the pair (N_b,D_{ρb,b}), centered by its exact expectations and scaled by √b, converges to a nondegenerate centered Gaussian with an explicitly specified two-by-two covariance matrix of one-dimensional squared-Bessel occupation probabilities. We also prove convergence of the rescaled compensated counting martingales as processes, including their terminal values, and convergence of their scaled variances and covariance. The key is that adding the expected future counts to the observed counts gives continuous martingales: every discrete threshold jump cancels against its change of conditional future value. The brackets depend only on two tagged mass statistics. A permanent product-Doob tilt converts those into first and second moments of finite immigration diffusions; their small-threshold limits are independent squared Bessel processes. An explicit one-dimensional occupation potential controls the long-time tail, including downcrossings. This strengthens our separate exact finite-threshold generating formula, which is fully credited and not claimed new here.

## 1. Model and main theorem

We use exactly the neutral inclusive Wright–Fisher normalization of Aldous–Shkolnikov [AS13, §6]: for any finite k tagged alleles with frequencies x_i, the generator on simplex {x_i≥0, Σ x_i≤1} is

    L f = (1/2) Σ_{i,j=1}^k x_i(δ_ij−x_j) ∂_ij f.              (1)

The remaining alleles are lumped into one aggregate. In the canonical 0-Wright–Fisher entrance process, total mass is one, for each positive time only finitely many components are positive almost surely, and the maximum component tends to zero almost surely as time decreases to zero. At every positive time labeled paths henceforth have neutral Wright–Fisher finite-dimensional dynamics (the source's consistent labeling construction). For each such time, fixation of one allele occurs in finite future time almost surely, as for the finite neutral process; no mutation creates new labels.

For 0<a<b<1, define K_b(t) as the number of distinct components attaining b at or before time t. Let D_{a,b}(t) count completed passages from b to a by that time, summed over all components, requiring a new b-hit between successive completed passages of the same component. The path begins with no hits or downcrossings at time zero. Write N_b=K_b(∞) and D_{a,b}=D_{a,b}(∞).

Immediately after its first b-hit call a component **active** until it reaches a, when it becomes inactive until its next b-hit. An active component therefore has frequency at least a; an inactive one has frequency at most b. The component that has never yet hit b is always inactive, and is called unhit. At an exact threshold hit use its new status. These definitions include extinguished labels of mass zero, which are inactive; the eventual winner of mass one is active. Let

    U_b(t)= total mass of unhit components,
    A_{a,b}(t)= total mass of active components.

They are from disjoint sets, so U_b+A_{a,b}≤1. At time zero we set U_b=1,A_{a,b}=0; indeed these equal their respective almost sure values for sufficiently small times on each path because the maximum tends to zero.

Fix 0<ρ<1 throughout and set a=ρ b. Write Z(t)=|B^{(4)}(t)|²/4, where B^{(4)} is standard four-dimensional Brownian motion starting at zero. Thus Z is the immigration diffusion with generator

    (z/2) d²/dz² + d/dz ,

a quarter of squared Bessel of dimension four. Mark it unhit until its first hit of 1, and active after a hit of 1 until next hitting ρ (and inactive until next hit of 1), with exactly the same status conventions as before. Define continuous deterministic probabilities

    u(t)=P(Z has not hit 1 by t),
    v_ρ(t)=P(Z is active at time t),       t≥0.

Define the symmetric covariance-rate matrix

    C_ρ(t)=
       [ u(t)(1−u(t))      u(t)v_ρ(t)/(1−ρ)       ]
       [ u(t)v_ρ(t)/(1−ρ)  v_ρ(t)(1−v_ρ(t))/(1−ρ)² ].

Write V_ρ(t)=∫_0^t C_ρ(s) ds, V_ρ(∞)=∫_0^∞ C_ρ(s)ds. These integrals are finite at infinity. The matrix is positive semidefinite at every time because the status events unhit and active are disjoint.

Let F_t be the natural filtration of all component paths, and define the conditional count martingales

    M_N(t)=E[N_b | F_t],
    M_D(t)=E[D_{ρb,b} | F_t].

**Theorem.** As b↓0 at fixed ρ,

    Y_b(t) = √b ( M_N(bt)−1/b ,
                   M_D(bt)−(1−b)/((1−ρ)b) )
       ⇒ G_ρ(t)                                             (2)

as continuous processes on t≥0 with their terminal values at infinity (uniform topology on the compactification [0,∞], using the finite terminal limits). Here G_ρ is a continuous centered Gaussian process with independent increments and covariance

    E[G_ρ(s) G_ρ(t)^T]=V_ρ(min(s,t)).

In particular

    √b ( N_b−1/b, D_{ρb,b}−(1−b)/((1−ρ)b) )
          ⇒ Normal_2(0,V_ρ(∞)).                              (3)

The covariance matrix V_ρ(∞) is positive definite. Moreover the scaled covariance matrices of the actual terminal counts converge to V_ρ(∞), so (3) includes exact sharp orders and leading constants for both variances and their covariance. For the first diagonal entry,

    V_ρ(∞)_{11}=∫_0^∞ u(s)(1−u(s))ds
              = (1/2) E|T_1−T_2|,

where T_1,T_2 are independent copies of the first hit time of one by Z. This agrees with the exact variance asymptotic of our separate joint-law parent. The second diagonal and off-diagonal entries are the strictly positive integrals displayed above, involving only the one-dimensional Z and its alternating status.

We also have the uniform-in-time law of large numbers

    sup_{0≤t≤∞}|b K_b(bt) − (1−u(t))| → 0 in probability,      (4)

with u(∞)=0. Thus the count of distinct first hits has a deterministic time profile on scale b, while the terminal fluctuations are Gaussian. The functional CLT in (2) is for the conditional count martingales, not an unproved CLT for the uncompensated within-time discovery counts alone.

## 2. Conditional future counts and continuous martingales

The conditional probability that a neutral allele currently at x<b ever attains b is x/b, by the bounded scalar martingale stopped at 0 or b. Thus

    M_N(t)=K_b(t)+U_b(t)/b.                                  (5)

This follows from conditional linearity even though future allele trajectories are dependent: each still unhit allele contributes exactly its own probability. At positive times the list of live labels is finite. Before the first hit all paths have M_N=1/b exactly, by the entrance property. This also gives E N_b=1/b, known in [AS13]; the parent proves all its moments. One may derive integrability by knowing this source formula or by Fatou from the conditional finite-start formula at times decreasing to zero.

For the downcross count let d_b be the expected number of future completed downcrossings of a scalar neutral allele at b in active status. Its probability of ever hitting a is (1−b)/(1−a), by stopping at a or1. If it does hit a, the probability to return to b is a/b. By renewal at b,

    d_b = [(1−b)/(1−a)] [1+(a/b)d_b],
    d_b = b(1−b)/(b−a).

This finite value follows directly by summing the geometric continuation series, whose repeat probability (a/b)(1−b)/(1−a)<1. For an inactive allele at x≤b, its expected future count is x d_b/b = (1−b)x/(b−a). For an active one at x≥a it is (1−x)/(1−a) times [1+(a/b)d_b] = b(1−x)/(b−a). These formulas also hold at the absorbing endpoints with the assigned statuses.

Thus

    M_D(t)=D_{a,b}(t)
       + (1−b)/(b−a) Σ_{inactive i} X_i(t)
       + b/(b−a) Σ_{active i} (1−X_i(t)).                    (6)

The sums over inactive positive mass and active components are finite at positive time; a zero-mass component is inactive. Formula (6) is the conditional future expectation because all the future per-component counts are nonnegative and each scalar neutral component has exactly the future count just computed. Integrability and the centering E D_{a,b}=(1−b)/(b−a) are given by [AS13] and follow from the same single-component calculation by letting positive-time starts with all unhit tend down to zero. The total downcross count is finite almost surely since only finitely many contestants ever hit b and their subsequent neutral scalar motions absorb in finite time. Before the first hit (6) equals the deterministic constant (1−b)/(b−a). In particular it agrees with the conditional expectation at time zero.

Every jump of the count K_b at a first b-hit by a component is exactly canceled by the jump of U_b/b, because the component has mass b then. Every change of a downcross status similarly preserves continuity of (6): at b the inactive value (1−b)b/(b−a) equals the new active value b(1−b)/(b−a), and at a the old active value b(1−a)/(b−a) equals 1+(1−b)a/(b−a), so the increment of D is canceled. Simultaneous changes add these canceling increments independently. All component paths themselves are continuous. There are finitely many such events over the entire path for fixed b,a: finite number of ever-hit labels, each with finite absorption time and uniform continuity on its compact pre-absorption interval, hence finitely many alternating separated crossings. Before the first hit both martingales are constant. Thus these genuine conditional expectation martingales have continuous versions extending to t=0. Their terminal values are N_b,D_{a,b}; after the eventual fixation time all further expected terms are zero and the counts remain fixed.

## 3. Exact brackets

At any positive initial time the finite live allele list has covariance rates

    d〈X_i,X_j〉_t = X_i(t)(δ_ij−X_j(t))dt,

with zero drift. No new positive labels subsequently appear. Between status changes the compensators (5)–(6) are affine in these frequencies. The coefficient of X_i in (5) is b^{-1}1_{i unhit}. The coefficient in (6), disregarding its count and constant terms while statuses are fixed, is

    (1−b)/(b−a) − (b−a)^{-1} 1_{i active}.

The constant first term multiplying total mass one has no martingale variation. Because count jumps cancel as shown above and all changes occur at finitely many times, their continuous quadratic covariations are exactly the time integrals of the above infinitesimal covariance form. In particular,

    d〈M_N〉_t     = b^{-2} U_b(t)(1−U_b(t)) dt,
    d〈M_D〉_t     = (b−a)^{-2} A_{a,b}(t)(1−A_{a,b}(t)) dt,
    d〈M_N,M_D〉_t = [b(b−a)]^{-1} U_b(t) A_{a,b}(t) dt.       (7)

For the cross, the disjoint indicator sets have instantaneous covariance −U_b A, and the active coefficient is negative, giving the displayed positive sign. These formulas hold from time zero, because before the first hit U_b=1,A=0 and the martingales and brackets are constant. Alternatively integrate first from a deterministic positive time then decrease it to zero. The preceding finite-live construction justifies every sum and no infinite-dimensional stochastic differential is needed. At fixation the rates are zero. We will prove integrability of the full brackets and thereby justify square integrability, including of M_D, in Section 5.

## 4. Permanent tagged tilts and deterministic small-scale mass limits

The following use of a Doob transform is subtly different from the sequential-removal transform in our exact-law parent. Here we weight the actual mass of tags at a deterministic time, keeping the same tilt active on all selected tags up to that time, regardless of their threshold statuses.

For k distinct positive tagged coordinates let h(x)=∏_{i=1}^k x_i. Direct calculation with (1) yields Lh=−c_k h, c_k=binom(k,2). On every bounded time interval e^{c_k t} h(X_t)/h(x) is a true martingale by Itô and boundedness on that interval. Its Doob-transformed generator is

    L^(k) f = L f + Σ_{i=1}^k (1−k x_i) ∂_i f .               (8)

Equivalently this is the finite Wright–Fisher parent-independent mutation process with parameter 2 in each tagged coordinate and zero in the aggregate. In particular it is well-defined and Feller on the whole closed simplex, including zero tagged starting state. For context our parent gives a construction by independent squared Bessel dimensions 4 for tagged coordinates and 0 for aggregate, normalization and clock ∫4/S, and a proof of uniqueness from polynomial martingale problems. We use these standard finite-process facts with that precise normalization.

For a bounded path functional Φ through deterministic time t, the exact likelihood identity is

    E_x[h(X_t) Φ] = h(x) e^{−c_k t} E_x^{(k)} Φ.              (9)

This holds even on paths where a neutral tag dies, because its factor in h is then zero. It uses no exceptional first-hit conditioning and no change in the tilt when a tag reaches b. Starting at positive masses and then taking the entrance limit x→0 is justified below.

### 4.1 Entrance identities for unhit and active mass

For an individual component define its indicators I_U(t), I_A(t) of unhit and active statuses under levels a,b. With one tag started at zero under (8), use superscript (1) for its permanent immigration law; with two tags initially both zero use superscript (2). Mark all initially unhit, and track statuses by their respective individual paths even under immigration. Then for each deterministic t>0,

    E U_b(t) = P_0^(1)(I_U(t)=1),
    E A_{a,b}(t)=P_0^(1)(I_A(t)=1),                            (10)

and for X=U or A (respectively Y=X indicators on the two tags),

    E X(t)^2 = e^{−t} P_{0,0}^(2)(I_{X,1}(t)=I_{X,2}(t)=1)
                  + E Σ_i X_i(t)^2 I_{X,i}(t).              (11)

Here X_i denotes allele frequency (distinct notation from the mass statistic X in this formula).

Proof: condition at a positive time δ<t. On the event that no component has ever attained b by δ, the future status of each current allele up to t starts unhit. This event is measurable at δ and tends to probability one as δ↓0, because maximum frequency tends to zero pathwise for all sufficiently early times. Apply (9) over duration t−δ to one chosen allele, or two distinct chosen alleles, and sum the initial weights x_i(δ), respectively x_i(δ)x_j(δ). Those sums are one and 1−Σ x_i(δ)^2→1. All tagged initial masses tend uniformly to zero. On the complement of the event the quantities being computed are bounded by one, so its probability is a sufficient error bound. Taking δ↓0 gives (10) and the distinct-label terms of (11); the diagonal is the stated separate term.

We detail why the tilted status probabilities are continuous in the tagged initial values and time at the point needed here. Fixed k diffusion (8) has bounded drift and covariation and a well-posed compact-simplex polynomial martingale problem, so laws started at converging initial points converge on continuous path space uniformly on compact time intervals in distribution. This follows also by the bounded fourth-moment increment estimate and identification of every subsequential limit with that martingale problem, as in the parent. At any hit of a or b in the interior of [0,1], a tagged coordinate has bounded drift and strict positive local quadratic variation rate x(1−x); its path crosses to either side immediately almost surely by the Brownian time-change/local-oscillation argument. Hence alternating threshold-hit times are continuous under uniform compact path convergence, up to a deterministic horizon not equal to a hit, and the separated levels allow only finitely many crossings on any such horizon. No simultaneous hit obstruction exists because statuses are recorded coordinatewise, without changing the permanent tilt.

At a deterministic positive time, a marginal of (8) has no atom at any interior point a or b. One elementary justification is localization to a small closed interval about that interior point, where the scalar diffusion is uniformly nondegenerate with smooth coefficients. The Lamperti transformation on the interval has unit diffusion coefficient and bounded drift, and Girsanov absolute continuity with respect to stopped Brownian motion gives no interior atoms after any positive time as long as the path remains inside. On the event that the final coordinate is at the specified interior point, continuity ensures that it remains inside the interval over a sufficiently short final deterministic time segment, so the event is covered by the countable union of those no-atom events, conditioning at the beginning of the segment. Consequently a deterministic horizon is almost surely not a threshold-hit time. This argument covers arbitrary starting states including zero, since the last segment is in the interior. The crossing and no-atom facts prove continuity of the status expectations under the small initial and time perturbations used above. Together with boundedness by one and the convergence of initial weight sums they justify all the conditional limits in (10)–(11).

The diagonal term in (11) is nonnegative and bounded above by E Σ_i X_i(t)^2=1−e^{-t}. To verify the latter exact identity, condition at any δ>0 and apply (1) to Σ_i X_i² over the finitely many live labels. Its generator is 1−Σ_i X_i². The conditional mean at t is 1−e^{−(t−δ)}(1−Σ_i X_i(δ)^2). Since Σ X_i(δ)^2≤max_i X_i(δ)→0, let δ↓0. This establishes the asserted equality. In particular for t=b s with fixed s the diagonal error tends to zero. (For unhit mass alone it is also pathwise bounded by b.)

### 4.2 Small-threshold scaling of the permanent immigration diffusions

For fixed k, under (8) started at all tagged coordinates zero, put Y_i(s)=X_i(bs)/b. Their rescaled generator is

    (1/2) Σ_{i,j} y_i (δ_ij−b y_j) ∂_ij
                         + Σ_i(1−k b y_i) ∂_i.             (12)

It tends locally uniformly to the generator of k independent copies of Z, the immigration diffusion introduced in Section 1. We give the compact-containment detail because the rescaled simplex grows without bound. Each coordinate is nonnegative, with drift at most one. Stopping at its first hit of L (or at deterministic time T) gives E Y_i(τ∧T)≤T, hence P(sup_{s≤T}Y_i(s)≥L)≤T/L. The union bound over the fixed k gives compact containment uniformly in b. On any fixed compact box the coefficients are bounded, and the continuous martingale fourth-moment increment bound and tightness argument apply to the stopped paths. Passing polynomial or compactly supported smooth test-function martingale identities then identifies each limit with the limiting martingale problem, using localization. That problem is well-posed: each coordinate is the standard nonnegative squared Bessel diffusion of dimension four divided by four (square-root SDE pathwise uniqueness, or the standard Bessel martingale problem), and the diagonal covariance generator gives the product law of independent copies. Thus the full rescaled paths converge weakly on compact time intervals to independent copies of Z.

The interior-level crossing property holds for Z at levels ρ and1 by the same nondegenerate local martingale argument; its one-time marginal |B^{(4)}(t)|²/4 for t>0 has a continuous density, so no deterministic-time threshold atom. Therefore for t>0 fixed the unhit and active indicators under the scaled permanent tilt converge jointly in law to the corresponding path indicators of the independent Z's (same argument of compact uniform convergence and threshold separation used in §4.1). Combining (10)–(12) with the vanishing diagonal bound proves

    U_b(bt) → u(t)   in L²,
    A_{ρb,b}(bt) → v_ρ(t)   in L²,                            (13)

for every fixed t≥0. Indeed each variable lies in [0,1], its mean tends to the stated limit, and its second moment tends to the square because the limiting pair of tilted copies is independent and e^{-bt}→1. At zero the limits are exact by convention.

The functions u,v_ρ are continuous: for any t>0 there is almost surely no hit exactly at t, and by path continuity and the strictly separated alternating thresholds the statuses are locally constant near t except at hits. Dominated convergence gives continuity; at zero both assertions follow from the paths starting at zero and first hit1 strictly positive. Also u(t) tends to zero as t→∞ since the hit time T has mean one (shown in the parent, or stop the one-coordinate drift-one martingale). Finally u,v_ρ,1−u−v_ρ are each strictly positive for every t>0. For u use positive probability that four-dimensional Brownian stays within radius two up to t. For v and the remaining status, there is positive probability to reach radius>2 early and then remain above radius 2√ρ up to t, or, respectively, to subsequently reach radius<B=2√ρ then remain below radius two up to t. These path events have positive probability by the support of standard Brownian motion on continuous paths from zero (equivalently approximate explicit radial piecewise linear paths in small open tubes, via independent increments and Brownian small-ball probabilities). Thus the instantaneous rate matrix is positive definite at every t>0: its determinant is u v_ρ(1−u−v_ρ)/(1−ρ)^2.

## 5. Uniform tail control

Pointwise L² convergence (13) implies convergence of the integrated bracket rates over any fixed scaled time interval by dominated convergence. Control on the half-line is needed for the terminal fluctuations and covariance; it is not inferred from the compact convergence alone.

### 5.1 First-hit mass tail

Under the one-tag tilt of (8) the coordinate X has drift 1−X and covariance x(1−x). Until its first hit of b, if b≤1/2, its drift is at least 1−b≥1/2. Starting anywhere x≤b, optional sampling of its martingale part up to t∧τ_b gives (1−b)E(t∧τ_b) ≤ b−x≤b. Hence E τ_b≤2b uniformly. The strong Markov property and Markov's inequality in successive blocks of length 4b give

    P_x^(1)(τ_b>4bn)≤2^{-n},      x≤b.

Using (10), this supplies an integrable exponential tail bound for E U_b(bs) as a function of s, uniform in b≤1/2. In particular

    lim_{T→∞} sup_{b≤1/2} ∫_T^∞ E U_b(bs) ds=0.             (14)

This controls the first bracket integrand and the cross integrand, since both are ≤U_b in absolute value before multiplying by the fixed ρ-dependent constants.

### 5.2 Active mass tail via inactive occupation

An inactive allele necessarily has frequency <b (or equals b at the instantaneous convention boundary, where it is in fact declared active). Thus by (10)

    E[1−A_{ρb,b}(t)] ≤ P_0^(1)(X(t)<b).                      (15)

We bound the future occupation of the low interval for the one-tag drift-immigration diffusion X. Its generator is

    L^(1) g = (1/2)x(1−x)g'' +(1−x)g'.

For 0<b≤1/2 define the nonnegative potential on [0,1]

    H_b(x)=∫_x^1 (2/r²) ∫_0^{min(r,b)} y/(1−y) dy dr.

It is finite, continuously differentiable, piecewise C², smooth at zero by the power-series expansion of the inner integral, and H_b(1)=0. Direct differentiation using the integrating factor x² gives

    −L^(1) H_b(x)=1_{x<b}    for x in (0,1), x≠b,

and the identity at zero by continuity; at the absorbing endpoint one both sides vanish. Itô's formula (or smooth approximations of the indicator and the corresponding smooth integrating-factor solutions) therefore gives, for arbitrary initial x,

    E_x^(1) ∫_0^∞ 1_{X(r)<b} dr ≤ H_b(x).

For precision one can approximate the indicator from below by bounded smooth nonnegative functions on [0,1], equal to zero near 1, increasing pointwise off b to 1_{[0,b)}. The integrating-factor construction gives smooth potentials bounded above by H_b. Apply the elementary finite-time stopped Itô identity and monotone convergence both in the smoothing and in time. This proves the stated inequality without any assumption of a finite expected absorption time for the tilted diffusion. The value at b itself is immaterial, or use smooth approximations vanishing at b exactly.

Since y/(1−y)≤2y for y≤b≤1/2, the integrand in H_b is bounded above by 2 min(r,b)^2/r². Integrating gives

    H_b(x)≤ C b min(1,b/x) ,                                 (16)

with min(1,b/0)=1. By the Markov property at time bT and (15)–(16),

    ∫_T^∞ E[1−A_{ρb,b}(bs)] ds
      ≤ b^{-1} E_0^(1) H_b(X(bT))
      ≤ C E_0^(1) min(1,b/X(bT)).                            (17)

As b↓0 with T fixed the last bounded continuous function of X(bT)/b converges in expectation to E min(1,1/Z(T)), by the scaling (12). Since Z(T) has law T χ²_4/4, this tends to zero as T→∞. In particular (17) proves the required sequentially uniform tail

    lim_{T→∞} limsup_{b↓0} ∫_T^∞ E[A_{ρb,b}(bs)(1−A_{ρb,b}(bs))] ds=0,  (18)

using A(1−A)≤1−A. It also proves integrability of the full active-bracket integral for each fixed b≤1/2 by applying the occupation bound from x=0 over the entire time axis. This step is important: the active mass itself can tend to one rather than zero, so it would be incorrect to use the first-hit tail for it.

Together with (14) and (7), these occupation bounds give finite expected total quadratic variations for the conditional martingales. Standard localization (or Itô's isometry for the stopped continuous martingale followed by the integrable bracket limit) then makes both martingales square integrable from their deterministic initial values and ensures equality of their centered terminal covariance with the expected total covariation. Their terminal values have already been identified; no higher-moment assumption on downcrossings is needed.

### 5.3 Integrated deterministic limits

For compact scaled time intervals, (13) and boundedness of masses imply convergence in expected absolute value of each integrand U_b(1−U_b), A(1−A) and U_b A to u(1−u), v_ρ(1−v_ρ), uv_ρ. Equations (14),(18) make the tails negligible in the limit; the associated deterministic limiting integrands are integrable by Fatou using the same tail bounds and pointwise convergence. Thus the entire integrated differences over [0,∞) tend to zero in L¹.

Define the two-dimensional centered compensated martingale Y_b as in (2). Its bracket matrix over scaled time t is b times (7) integrated up to bt, so exactly the integrals of those three products with coefficients 1, (1−ρ)^−2, (1−ρ)^−1. The integrated convergence just proved yields

    E sup_{0≤t≤∞} ||〈Y_b〉_t − V_ρ(t)|| → 0,                (19)

for any fixed matrix norm. The inequality follows simply by taking the absolute integral of each entrywise difference over the full half-line. This proves in particular the exact limiting covariance constant for the terminal variables, since their covariance is the expected terminal bracket matrix. Positivity and finiteness of all entries and positive definiteness of the limiting matrix follow from §4.2 and tail estimates. For the first diagonal entry, u(t)=P(T>t) for a mean-one exit time T; hence ∫u=1 and ∫u²=E min(T_1,T_2), giving the stated identity and agreement with the parent.

## 6. Martingale functional limit and uniform discovery law

We include the convergence argument, since small-scale bracket convergence only in expectation at a single time would not by itself establish a terminal functional law.

For any fixed deterministic linear combination of the two coordinate martingales at finitely many scaled times t_1,...,t_m∈[0,∞], express the combination as the terminal value of one real continuous martingale obtained by integrating Y_b against deterministic piecewise constant vector coefficients on the consecutive time intervals. This includes a possible final interval extending to infinity (the square-integrable terminal limit exists by Section 5). Its terminal bracket is the corresponding sum of contractions of the increments of 〈Y_b〉 on those intervals. By (19) this converges in probability, even in L¹, to the deterministic analogous contraction of increments of V_ρ. The Dambis–Dubins–Schwarz representation, with an independent Brownian continuation on an enlarged space beyond the finite total bracket if needed, writes the real martingale terminal value as B_b of that random terminal bracket, where B_b is a standard Brownian motion (not assumed independent of the bracket). If the bracket converges in probability to a deterministic c≥0, Brownian modulus of continuity on an interval containing c shows B_b(random bracket)−B_b(c)→0 in probability, without any independence requirement. Consequently this linear combination converges to a centered Gaussian of variance c. Cramér–Wold proves all finite-dimensional (including terminal-time) Gaussian limits, with covariance V_ρ(min(s,t)).

For process tightness, apply DDS separately to each of the two component martingales. Their time changes converge uniformly in probability on [0,∞] to the corresponding continuous deterministic bounded diagonal functions V_ρ(t)_{ii}, by (19). Brownian modulus of continuity on fixed compact clock intervals and tightness of the clock suprema give tightness of each coordinate on the compactified continuous-time domain, including infinity. To see explicitly the compactification, parametrize t by t/(1+t) in [0,1], and extend Y_b and V_ρ continuously at infinity by their terminal limits. Uniform convergence of the clocks in (19) and continuity of their deterministic limits in that parametrization give the usual uniform modulus tightness for the time-changed Brownian paths. The pair is then tight in the product continuous-path topology. The finite-dimensional laws identified above determine the unique continuous Gaussian process G_ρ with independent increments and covariance V_ρ(min). Existence can also be given by integrating a two-dimensional standard Brownian motion against the measurable positive square root of C_ρ(s), whose square integrability follows from Section 5. Therefore tightness and uniqueness yield (2), hence (3).

Finally from (5),

    b K_b(bt)=b M_N(bt)−U_b(bt)
             =1+√b Y_b^{(N)}(t)−U_b(bt).

The process Y_b is tight in the global uniform topology, so √b times its sup tends to zero in probability. Combine with the pointwise L² convergence (13) to obtain b K_b(bt)→1−u(t) in probability for each finite t. For t=∞, M_N(∞)=N_b and U_b(∞)=0 since the surviving allele has hit b; the same convergence holds. The count K_b is nondecreasing in t, while the deterministic limit is continuous and nondecreasing on the compactification [0,∞], with limits zero and one. For any tolerance select a finite deterministic mesh (including infinity) so the limit changes by less than that tolerance between successive mesh points. At the mesh points the convergence in probability holds simultaneously by the finite union bound. Monotonicity sandwiches every intermediate value between adjacent mesh values, proving the uniform convergence (4). This argument does not assume monotonicity of the unhit mass itself.

## 7. Prior and exact scope

[AS13] D. Aldous and M. Shkolnikov, *Fluctuations of Martingales and Winning Probabilities of Game Contestants*, Electronic Journal of Probability 18 (2013), 47, DOI 10.1214/EJP.v18-2422, actual author PDF https://arxiv.org/pdf/1211.2045 . Section 6.1 p.18 Problem 1 asks the distributions of both counts in the canonical process and explicitly states the two-tag variance problem as open. We credit their general 0-feasible construction, the exact expectations, scalar geometric continuation law (used in (6)), the canonical zero-entrance and all standard Wright–Fisher generator facts. Their Proposition 8 gives bounded-variance noncanonical constructions for some arbitrary feasible processes, not the Gaussian fluctuation law of the canonical model studied here.

[Parent] B. Stone, *Exact joint threshold-count law for the zero-Wright–Fisher process: a tagged immigration transform and sharp small-threshold variance*, Jan.2 2027, companion; immutable proof https://github.com/blakestone-x/math/blob/ac24946b94407666a7f3e75fede55950ff202fcd/Probability/AldousShkolnikov-0WrightFisher-ThresholdWinnersDowncrossings-ExactJointGeneratingLaw-TaggedImmigrationTransform-SharpSmallThresholdVariance-20270102/proof.md (verified main, proof blob de66b9f6b367a03510f107c173ab25d00e6851e6). The parent establishes the full finite-threshold joint generating law, the tagged product eigenfunction identity, finite polynomial-martingale and Bessel construction details and the sharp leading variance coefficient for N_b. The present results distinguish the permanent deterministic-time tilt in (8) from that parent's sequential removal tilt, and use it for mass moment limits and continuous conditional counting martingale brackets. The scalar drift/conditional downcross formula is elementary from the source; the new step is combining the mass bracket with the tilted small-threshold limits and low-interval tail control to give the joint Gaussian/FCLT and exact limiting covariance. No first claim is made for the generic continuous martingale CLT/DDS principle.

Scoped prior gate, January 2, 2027 at 14:00 UTC: two independent statement-only normalized rankings over the full native AIRR (5,391 records, including working deposits) and WRS (14,045 records) catalogues, with direct source inspection of the closest records. WRS-P009836 (December 14/31) concerns quenched Kingman partitions in partially selfing pedigrees; WRS-P004594 concerns Aldous–Janson beta-splitting fringe branchpoints; WRS-P011180/P011174 concern catalytic Wright–Fisher scaling; AIRR discrete refresh-chain separation and Jacobi log-Sobolev papers are distinct. Direct current CLT and threshold-count searches returned AS13 and generic Wright–Fisher sources. Explicit refreshed Hexagon-domain searches at 14:09 for Wright–Fisher contestants/downcrossings and infinite-allele threshold martingale Gaussian laws also produced no exact match. This is a scoped no-exact-match finding, not a claim of exhaustive global priority or external validation.

We make no claim of a uniform CLT as ρ tends to zero or one, no CLT for arbitrary 0-feasible processes, and no claim that the uncompensated two observed counting processes themselves have the Gaussian process law (2) within time. The terminal joint count CLT (3) and the full compensated FCLT (2), sharp limiting covariance, and uniform first-discovery law (4) are the exact statements. Independent cold mathematical reconstruction passed on January 2, 2027 by the root, combinatorics and discovery lanes, on the full mathematical manuscript (35,134 bytes after the immutable parent and source-scope editorial additions). These are internal independent proof audits, not external peer review or formal verification.