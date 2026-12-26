# Actual discrete preferential-return process: rigorous nonlinear phase diagram, age profile, and monopoly deficit

26 December 2026. Two independent internal cold mathematical and primary-source audits passed. Exact frozen audit input SHA256: 8f39f4b81e3dad4fc9157bfc5b925559d02b004a70534ada0c131bc5dce7b13c. Priority remains provisional; no external peer review or complete Lean formal verification claimed. All parameters fixed. The proof concerns the actual discrete stochastic model, not a fit to observed animal behavior.

## Primary source and prior distinction

O. Vilk, D. Campos, V. Méndez, E. Lourie, R. Nathan and M. Assaf, "Phase Transition in a Non-Markovian Animal Exploration Model with Preferential Returns," Phys. Rev. Lett. 128 (2022), 148301, DOI 10.1103/PhysRevLett.128.148301; arXiv:2111.15231v1. Direct author-hosted published PDF https://webs.uab.cat/vmendez/wp-content/uploads/sites/97/2009/05/120.pdf, pp. 2 and 4 (Eq. 1, discussion of Fig. 2). Exploration probability is q n^{-beta} and conditional return weights are m_i^alpha. Introduction explicitly identifies complete revisit statistics as an open problem; the paper develops a mean-field equation, and describes the alpha=1 transition based on analysis and simulations. The below results give pathwise exact statements for that discrete process, including a sharp strong-return deficit and a nonconstant weak-return age profile. Do not call the observed transition or its heuristic discovery new.

Independent primary prior: B. Bloem-Reddy and P. Orbanz, "Preferential Attachment and Vertex Arrival Times", arXiv:1710.02159, Theorem 2, Eq. 5–7, and Corollary 4, explicitly give the beta neutral-to-left representation for the linear return model with prescribed record times. That representation and associated limiting partition theory are prior, not discoveries here. The Rubin exponential embedding and monopoly for a fixed finite number of superlinear urn colors are classical; those mechanisms alone are not asserted novel. Here a growing number of colors is essential, and the novelty candidate is the actual nonlinear model's exact age profile and bounded losers with deficit asymptotic, together with their synthesis. Related standard prior on explosive finite urns includes "Tails of Explosive Birth Processes and the Emergence of Monopoly in Non-linear Pólya Urns", SPA 2026, DOI 10.1016/j.spa.2026.105066 (abstract directly verified). Conventional title/author/arXiv and nonlinear immigration urn searches found no exact same sharp result. Specialist archive coverage remains incomplete. Live GitHub exact source ID 2111.15231 returned no matches before substantial work and immediately before this freeze. No priority settled.

## Model and results

Time t is the positive integer total number of visits, starting with one site of mass 1 at t=1. Label sites by birth order. Let N_t be their number, T_i the birth time of site i, and m_i(t) its visit count (zero before birth). At t+1, independently of the return choice conditional on the current state, introduce a new site with probability q N_t^{-beta}, 0<q<1, beta>0. Otherwise choose site i with probability m_i(t)^alpha/W_t, W_t=sum_{i<=N_t}m_i(t)^alpha. Fix alpha>0. Write delta=1/(1+beta), C=[(1+beta)q]^delta, M_t=max_i m_i(t).

All limits in this manuscript are almost sure unless otherwise specified.

(A) For every alpha, N_t/t^delta -> C and T_i/(i/C)^{1/delta}->1.

(B) Weak reinforcement 0<alpha<1. Define r=1/(1-alpha), nu=(1-alpha)(1-delta), and

I=delta integral_0^1 v^{delta-1}(1-v^nu)^r dv,
A=1/(C I), K=A^{1/r}/(1-alpha).

Then the actual site populations satisfy the simultaneous uniform age law

max_{i<=N_t} | m_i(t)/t^{1-delta} - A(1-(T_i/t)^nu)^r | ->0.

In particular M_t/t^{1-delta}->A and every fixed upper rank has that same asymptotic. The empirical probability distribution over sites of m_i(t)/t^{1-delta} converges weakly to A(1-U^nu)^r where P(U<=u)=u^delta on [0,1], equivalently to a continuous compactly supported nonconstant distribution. Its mean is 1/C. More concretely its survival function at 0<=x<=A is [1-(x/A)^{1/r}]^{delta/nu}; outside this interval use 1 or 0. All positive empirical moments converge by uniform boundedness. M_t/t->0. Almost-sure limit does not automatically assert convergence of expectations under the finer scaling; no such claim here.

(C) Linear reinforcement alpha=1. The vector (m_i(t)/t)_{i>=1} converges in l^1 to a random probability vector P, with all coordinates positive. Conditional on T=(T_i), its law (prior representation) is

P_i = Psi_i product_{j>i}(1-Psi_j), Psi_1=1,
Psi_i independently Beta(1,T_i-1) for i>=2.

Every fixed descending rank converges to the corresponding strictly positive random ranked mass; the largest P_(1) lies strictly between 0 and 1. Moreover the birth-count normalization implies

lim_{x downarrow0} x^delta #{i:P_i>x}= C Gamma(1+delta)

almost surely, so the k-th largest mass is asymptotic to [C Gamma(1+delta)/k]^{1/delta}. This last calculation is a source-specific consequence of the established beta representation; no new general partition mechanism claimed.

(D) Strong reinforcement alpha>1. With probability one there is a unique finite birth index J with m_J(t)->infinity. Every other fixed site eventually stops increasing; in fact sup_{i!=J,t}m_i(t)<infinity, a random finite bound. All but a vanishing fraction of sites have exactly one visit, and

t-m_J(t) ~ N_t ~ C t^delta.

In particular J is eventually the unique rank-one site, M_t/t->1, and t-M_t has the same asymptotic deficit. The number of nonwinner returns by time t is o(N_t), possibly unbounded; no claim of literal eventual monopoly over all return events. Since M_t/t is bounded by one, its expectation converges to 0 in (B), to E(max P_i) strictly between 0 and 1 in (C), and to 1 in (D). This rigorously yields the source's leading rank-one frequency transition (the source denominator is total mean visits, equal to t in the exact model).

## 1. Autonomous innovation process and clock construction

Construct all birth decisions first from fresh independent uniforms. They depend only on N_t, not on return choices. Successive waiting times T_{i+1}-T_i are independent geometric(q i^{-beta}) on {1,2,...}. Their means are i^beta/q, variances <= i^{2beta}/q^2. Consequently E T_i~i^{beta+1}/[q(beta+1)] and Var T_i=O(i^{2beta+1}). Chebyshev and Borel-Cantelli along geometrically spaced i give normalized convergence to 1 there. Monotonicity of T_i, comparison between neighboring geometric points and then intersection over ratios decreasing to one give all i. Inversion proves (A). In particular N_t=o(t/log t).

For the return dynamics take independent unit exponential arrays E_{i,k}, i,k>=1, independent of the birth schedule, and define a pure birth path Y_i(s) starting at 1, whose time to first reach m is

H_i(m)=sum_{k=1}^{m-1} E_{i,k}/k^alpha.

For alpha>1 the path has finite explosion age H_i(infinity), otherwise no explosion. Define common internal clock B_1=0. At a scheduled birth at t+1 set B_{t+1}=B_t and start the new path at age zero. At a return, advance B to the minimum next jump time of currently present paths. Actual site mass at step t is exactly

m_i(t)=Y_i(B_t-B_{T_i})  (T_i<=t).

There are finitely many paths at each finite step; every upcoming jump age precedes its individual explosion age, and no ties occur with probability one. At each return the exponential memoryless property gives residual independent exponentials at rates m_i(t)^alpha, and thus exactly the specified return probabilities. It also gives that the holding length times W_t is an Exp(1) random variable independent of the pre-return history, identity of selected site, and birth schedule. Write this standardized duration as e_t. At birth steps introduce independent auxiliary Exp(1) e_t. Conditional on the full birth schedule the e_t are an iid unit exponential sequence (they need not be independent of entire E_{i,k} array, nor is that claimed). The exact clock increments are

B_{t+1}-B_t = 1_{t+1 is a return} e_t/W_t.

All uses of e_t below need only its iid marginal law, SLLN, and eventual maximum O(log t) up to time t by exponential tails and Borel-Cantelli. In particular the contribution sum of e_j at births j+1<=t is o(t): it is bounded by O(N_t log t). Thus for every fixed interval [a t,b t], 0<a<b, the sum of e_j over its return steps is (b-a)t+o(t), simultaneously for rational endpoints and by monotonicity all fixed endpoints. The full partial sums obey uniformly on u in [0,1], t^{-1}sum_{j<=tu} e_j -> u. A pathwise clock bound derived from these facts may depend on the array, which is harmless; deterministic bounds with integer constants and countable localization below avoid conditioning on that random bound.

## 2. Uniform sublinear birth-path estimate

Assume 0<alpha<1. Put h(m)=E H_i(m), so h(m)~m^{1-alpha}/(1-alpha). For any fixed epsilon>0, once m is large,

P(|H_i(m)-h(m)|>epsilon h(m)) <= 2 exp(-c_epsilon m^{1-alpha}).

For completeness, for fixed lambda in (0,1/2), log E exp[+/-lambda(H_i(m)-h(m))] <= c lambda^2 sum_{k<m} k^{-2alpha}, by the formula for centered exponentials and Taylor's elementary bound for |lambda/k^alpha|<=1/2. This sum is O(1+m^{1-2alpha}) for alpha!=1/2 and O(log m) at equality, and is o(h(m)); Chernoff yields the estimate for both tails. In particular H_i(m)->infinity almost surely. For arbitrary eta>0 the union bound over i<=t and all integers m>=t^eta has summable failure probability in t, since t sum_{m>=t^eta}exp(-c m^{1-alpha}) decays stretched exponentially. Intersect over epsilon=1,1/2,... . On a single probability-one event, inversion of hitting times yields the following useful uniform inequality: for every epsilon>0 there is a deterministic finite c_epsilon such that eventually for all i<=t and s>=0,

|Y_i(s)-[(1-alpha)s]^r| <= epsilon [(1-alpha)s]^r + c_epsilon t^eta.

Indeed if Y_i(s)>=2 ceil(t^eta), the inequalities H_i(Y_i(s))<=s<H_i(Y_i(s)+1) and uniform h(m) approximation squeeze the ratio with arbitrarily small relative error; the difference between adjacent large integers is negligible. If the mass is smaller, the upper hitting-time bound at mass 2ceil(t^eta) also gives s=O(t^{eta(1-alpha)}), hence both terms are O(t^eta). This proves the inequality, with a harmless adjustment of epsilon under raising to the r-th power. Choose eta in (0,1-delta) henceforth.

## 3. Sublinear clock scale and compactness

Write h0=delta+alpha(1-delta)=1-nu, where nu>0. By concavity of x^alpha and sum m_i(t)=t,

W_t<=N_t^{1-alpha} t^alpha <= c t^{h0}

eventually. Therefore, for j in [floor(t/2),t-1], summation of clock increments and the return-duration SLLN gives

B_t-B_floor(t/2) >= c_1 t^nu

eventually, with deterministic c_1>0 after a path-dependent starting time. For any i<=N_floor(t/2), age at t is >= this difference. The uniform birth-path inequality implies m_i(t)>=c_2 t^{1-delta} eventually for all such i. Since N_floor(t/2)>=c_3 t^delta, we also get the matching rate lower bound W_t>=c_4 t^{h0}. This already bounds B_t from above by a constant times t^nu: split [1,t] into dyadic calendar intervals [2^k,2^{k+1}], use W_j>=c_4 j^{h0} eventually and sum e_j=O(2^k) there, then sum the geometric series in (2^k)^nu. Together with the lower bound on the final half,

0<c_5 <= B_t/t^nu <= c_6<infinity

eventually (the finite initial clock is negligible). All constants can be chosen deterministic given parameters; random starting index allowed.

For a fixed sample point in the probability-one event, put b_t(u)=B_floor(tu)/t^nu for u>=1/t and zero below, with piecewise linear interpolation if desired. For u in [0,1], its size near 0 is bounded by c_6 u^nu+o(1). On u,v in [a,1], a>0, the upper clock-increment bound and uniform SLLN yield for u<v

b_t(v)-b_t(u) <= c_4^{-1} a^{-h0} (v-u+o(1)),

where o(1) is uniform over u,v and accounts for integer endpoints. Its maximum jump tends to zero, by this estimate away from zero and the near-zero bound. Hence any sequence t->infinity has a subsequence with uniform convergence on [0,1] to a continuous nondecreasing b with b(0)=0, using Arzela-Ascoli on the interpolations. The argument is pathwise, and does not depend on choosing deterministic subsequences.

## 4. Volterra limit and uniqueness

Uniform age estimates with eta<1-delta and B_t=O(t^nu) imply for each t and all existing sites at all integer j in [1,t],

m_i(j)/t^{1-delta} = (1-alpha)^r (b_t(j/t)-b_t(T_i/t))^r + o(1)

uniformly as t->infinity. To see this, apply the estimate from section 2 using the large ambient index t, not the smaller j: each i<=N_j<=t, ages <=B_t, and epsilon>0 arbitrary. Interpolation can be omitted at integer grid points.

The innovation counting measure t^{-delta} sum_{i<=N_t} delta_{T_i/t} converges weakly on [0,1] to C delta v^{delta-1}dv, by (A), which also guarantees zero limiting mass at zero and every fixed endpoint. For each u in [0,1], mass conservation at floor(tu) gives, upon dividing by t and passing to any uniformly converging clock subsequence,

u= C delta (1-alpha)^r integral_0^u v^{delta-1}(b(u)-b(v))^r dv.

Here nu r=1-delta, so the left arises exactly. One can pass for all rational u and extend by continuity, or use each fixed u directly. The integrand is uniformly bounded and converges uniformly using b_t convergence; use zero positive-part extension for v>u, since b_t and b are nondecreasing. No differentiability or unproved stochastic averaging enters this identity.

There is exactly one continuous nondecreasing solution b with b(0)=0. The proposed b_*(u)=K u^nu satisfies the equation by substitution and the definition of I,A,K. To establish uniqueness, if d=b-b_* takes a positive value, take u>0 attaining a positive maximum on [0,1]. Then d(u)>=d(v) for all v<=u, and strict inequality for v near 0 because d(0)=0. Thus b(u)-b(v)>=b_*(u)-b_*(v), strictly on an interval of positive integration measure. Both differences nonnegative, r>0, so the defining integral for b at u strictly exceeds that for b_*, contradiction. If d takes a negative value use a negative minimum analogously. Hence all subsequential limits equal b_*, and the entire sequence converges uniformly. Taking j=t in the uniform mass formula proves the age profile in (B). For a fixed finite number of early sites T_i/t->0, so their masses asymptotically achieve the maximum allowed by the profile, proving all fixed upper ranks. The empirical age measure normalized by N_t converges to the law of U; continuous mapping and uniform error give the stated profile distribution. All scaled masses bounded eventually, giving convergence of every fixed positive empirical moment. Direct integral yields mean A I=1/C, as required.

## 5. Linear case via established beta representation

Conditional on T, the actual model's return label is chosen with probability equal to its count divided by total t, i.e. the bias parameter of Bloem-Reddy–Orbanz is zero. Their Theorem 2 and Corollary 4, arXiv:1710.02159, give the exact conditional law: independent Psi_i as displayed, each nonbirth label drawn independently conditional on T,Psi with probability Psi_i product_{i<j<=N_t}(1-Psi_j), and birth labels fixed. This paragraph invokes an established theorem, not a new proof or a claim requiring a new independent mechanism.

Since T_i~(i/C)^{1/delta} and 1/delta>1, sum 1/T_i<infinity. Conditional expectation gives sum_{i>=2}Psi_i<infinity almost surely. The infinite tail products are strictly positive and converge to one as i tends to infinity. All P_i are positive; telescoping sum_{i<=k}P_i=product_{j>k}(1-Psi_j)->1. Conditional on T,Psi, each fixed site's nonbirth membership indicators are independent bounded variables with probabilities converging to P_i; a bounded independent-variables strong law (variance sum divided by t^2 summable) yields m_i(t)/t->P_i for all i. Births are o(t) and do not change this conclusion. One can also obtain the same result on the original process without assuming this particular coupling by equality in law of the infinite label sequence. Since both vectors have total mass one, coordinatewise convergence gives l^1 convergence by separating a finite initial segment from its arbitrarily small limiting tail. Descending rearrangement is continuous in l^1 for nonnegative summable sequences, or each fixed rank by the simpler sup-norm inequality between sorted coordinates. Infinite positivity and total mass one show max P_i<1 and every finite rank >0.

For the small-mass count, conditional on T couple Psi_i=1-exp(-Z_i/(T_i-1)), where Z_i iid Exp(1), i>=2. By exponential tails Z_i=O(log i) almost surely. Therefore, uniformly eventually along the integer index i,

P_i / [C^{1/delta} Z_i i^{-1/delta}] ->1.

Ratios are well-defined almost surely, and use (1-exp(-z))/z->1 at z=0. The tail products tend to one. To compute the count of Q_i=C^{1/delta} Z_i i^{-1/delta} exceeding x, the independent indicator sum has mean

mu(x)=sum_{i>=2} exp[-(x/C^{1/delta})i^{1/delta}] ~ C Gamma(1+delta) x^{-delta},

by integral comparison and substitution. Variance is <=mu(x). The infinite sum is almost surely finite for each x>0 by its finite mean. Chebyshev/Borel-Cantelli along x_m=r^{-m}, r>1, and monotonicity with r decreasing to one give actual count/mu(x)->1 for all x down to zero. Comparing P_i with (1+/-epsilon)Q_i after finitely many i, and epsilon decreasing to zero, proves the sharp count. Inverting a decreasing count yields the ranked mass asymptotic. This result is a direct specialization of the prior representation; classical regular variation and ranked frequencies are acknowledged, novelty of this standalone corollary not asserted.

## 6. Superlinear case: attained explosion and bounded losers

Assume alpha>1, and put c=(alpha-1)(1-delta)>0. Convexity yields W_t>=N_t^{1-alpha} t^alpha>=c_7 t^{1+c} eventually. Hence the clock has a finite limiting B_infinity, because sum e_j j^{-1-c}<infinity almost surely by finite expectation. More precisely B_infinity-B_t<=K t^{-c} eventually, with K a finite random constant: use SLLN e_j on dyadic intervals [2^k t,2^{k+1} t], each contributing O((2^k t)^{-c}) (or the uniform bound of prefix sums and summation by parts). This is a sample-path inequality with no conditional independence of B_infinity asserted.

Choose an integer m such that c m/delta>1; it is also possible to choose the stronger c m>1. If site i born at T_i obtains at least m additional visits during its entire history, its individual path satisfies H_i(m+1)<=B_infinity-B_{T_i}<=K T_i^{-c} eventually. By (A), there is a finite random integer K' such that this is <=K' i^{-c/delta} for all sufficiently large i. For each fixed integer L>0 and i, the event H_i(m+1)<=L i^{-c/delta} implies each of the first m independent exponential durations <=that value. Its probability is at most (m!)^alpha L^m i^{-cm/delta}. Sum finite. Applying Borel-Cantelli for each integer L and then countable intersection proves pathwise that every sufficiently late site has at most m additional visits, even though K' and actual birth/clock times may depend on the clock array. This is the essential localization avoiding an invalid conditioning on the random explosion horizon.

If every early site also had bounded mass, total mass would be O(N_t) pathwise, contradicting t/N_t->infinity. Thus some finite index J has unbounded mass and, by monotonicity, m_J(t)->infinity. Its embedded explosion time B_{T_J}+H_J(infinity) equals B_infinity: before explosion the clock cannot exceed its next jump, and visiting arbitrarily large masses forces B_infinity to be at least its limiting jump time. We must show that two sites cannot have equal explosion times, notwithstanding random birth times. Fix i<j. Just before insertion of site j, B_{T_j} and the full array of sites with labels <j (and birth schedule) determine the previous path history and the potential explosion time B_{T_i}+H_i(infinity). The new site's array is independent of these data. Its lifetime H_j(infinity) is finite and atomless, as a convolution with the first independent Exp(1) variable. Thus probability of equality B_{T_j}+H_j(infinity)=B_{T_i}+H_i(infinity) is zero conditional on those data. Countable intersection over pairs proves uniqueness. Every old nonwinner's mass is bounded, since a nondecreasing unbounded count would force its explosion time to equal B_infinity. Combining finitely many old sites with the uniform late bound above gives a random finite bound on all losers over all time. This also establishes that J eventually dominates every site.

Finally, a late loser that ever makes even one return necessarily has E_{i,1}<=B_infinity-B_{T_i}<=K' i^{-c/delta}. For any fixed integer L, almost surely the fraction among i<=n satisfying E_{i,1}<=L i^{-c/delta} tends to zero. Indeed for any fixed epsilon>0 and all sufficiently large i, the event is contained in {E_{i,1}<=epsilon}, whose empirical frequency tends to 1-exp(-epsilon) by iid SLLN; send epsilon down to zero. Intersect over integer L. This applies pathwise to K', with no conditioning on it. A finite number of early losing sites have only a finite number of total visits, while each late losing site has at most m additional visits. The total number of nonwinner returns up to t is consequently o(N_t). Counting one initial visit per nonwinner site yields t-m_J(t)=N_t-1+o(N_t), as claimed. The event count and bounds hold along all t, and for this actual process no continuous-time approximation is used.

## 7. Scope and verification needed

The results hold for all fixed parameters in the source Eq. 1: q in (0,1), beta>0 and alpha>0. The innovation asymptotic agrees with the source's known leading mean-field count rate, not itself a new discovery. The three-regime nonlinear result proves the source qualitative rank-one transition, supplies exact pathwise age-profile and leading deficit constants, and gives the already-known linear partition representation with its source-specific tail count. It does not claim a finite-time exact full nonlinear distribution, joint critical alpha(t)->1 limit, fit to bats or movement locations, equality of individual site frequencies in weak regime, or universal strong all-return monopoly. No external submission/contact. The proof uses elementary exact exponential embedding, uniform Chernoff and compactness, plus the cited prior beta representation; no numerical evidence. Cold review should especially check adaptive clock memorylessness at zero-time insertions, uniform array inversion, uniqueness of Volterra power solution, and conditional distinctness/localization of explosive path horizons.
