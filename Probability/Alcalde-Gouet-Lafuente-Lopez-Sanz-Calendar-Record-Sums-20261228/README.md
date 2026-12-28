# Cumulative upper-record sums at actual observation horizons: all classical max-domains, functional Fréchet law and sharp tail

December 28, 2026. Two independent internal mathematical/source reviews and director reconstruction passed. External review and priority provisional. Not a first solution of the named fixed-rank record-sum problem.

## 1. Source and distinction

M. Alcalde, R. Gouet, M. Lafuente, F. J. López, G. Sanz, *Limit laws and domains of attraction for sums of record values*, arXiv:2612.33684v1 Dec20 2026, https://arxiv.org/html/2612.33684v1. Theorem2.1 solves the two earlier Arnold–Villaseñor 1999 questions on sums of the first m upper records (rank horizon m), including normal, lognormal, finite-endpoint infinitely divisible alternatives. Example3.1 explicitly explains no nondegenerate affine limit at fixed record rank for Pareto data (also credits Su–Hu 2002). §2 discusses obstruction to one common scale at two proportional rank times for lognormal. We study a different and natural observable: sum of record values **among the first n observations**, so record count is random and dependent on record heights. For all continuous classical extreme-value max-domains it admits concrete affine limits; in particular Fréchet/Pareto has a functional calendar-time limit where the fixed-rank sum does not admit an affine limit. This is not a correction of their result. Standard Poisson representations of record values, extremal processes and record point-process convergence are prior: source §4.1, Resnick *Extreme Values, Regular Variation and Point Processes*, chapter4, the classical papers *The structure of extremal processes* and *Extremal processes and record value times* (1973), and Freitas–Freitas–Magalhães (complete convergence and records, record value/time point-process limits). We use elementary iid point-process convergence directly; novelty not claimed for record/maximum point processes themselves or source finite-endpoint ID law. Individual statements below differ from source by observation rather than rank clock; main substantive contribution is the cumulative record-height process law, backward record recursion, exact sharp tail and comparison of all classical domains.

Priority check: direct current primary abstract v1 and source full theorem checked. Current repo search exact source ID2612.33684 zero. Live WRS 13,537 papers exact ID zero; 'upper record values' 76 predominantly unrelated titles with actual record titles only regression/other record problems, no calendar sums; live Diderot exact ID zero, 'record values' only unrelated integer-lamp publication. Indexed literature searches sum of upper record values among fixed sample size, Pareto, cumulative record values and extremal process yielded existing elementary record point processes, Goldie–Grübel 2008 (cumulative *record lifetimes* in a Poisson process, explicitly not this heavy-tail cumulative record-height limit), source and books, but no matching entire theorem/tail. Independent source and priority screening found no exact matching earlier combined theorem; no assertion of exhaustive novelty.

## 2. Exact theorem

Let (X_i) iid real with continuous distribution F, nondegenerate. Write I_j=1 if X_j>max_{i<j}X_i, I_1=1, and define C_n=Σ_{j≤n} I_j X_j (C_0=0). Let U(r)=F^{-1}(1−1/r) for r>1, w(y)=U(e^y), u(y)=w(y∨1), L(t)=∫_0^t u(y)dy, V(t)=∫_0^t u(y)^2dy. Quantile is strictly increasing, possibly discontinuous if distribution has gaps, by continuity of F. No lower-tail moment assumptions.

(A) Suppose F in Fréchet max-domain of positive EVT index ξ>0; equivalently U(r) eventually positive, regularly varying at infinity with index ξ. Set a_n=U(n). For any fixed T>0, jointly in D([0,T],R²) with J1 topology,
(C_floor(nt)/a_n, M^+_floor(nt)/a_n)_{0≤t≤T} ⇒ (S_ξ(t), M_ξ(t))_{0≤t≤T},        (1)
where M^+_m=max(0,X_1,...,X_m), M^+_0=0. To construct limit take unit Lebesgue PPP of points (s,y)∈(0,∞)². A point is a lower-record point if no earlier point (s',y') has s'<s and y'<y. Define S_ξ(t) as sum of y^{-ξ} over all lower-record points with s≤t, and M_ξ(t) as maximum of these individual heights (0 at t=0). S finite a.s. on bounded times, right continuous with left limits, both share jumps. The law self-similar: (S_ξ(ct),M_ξ(ct))_t has law c^ξ times (S_ξ(t),M_ξ(t))_t.

Exact backward construction at t=1: let (E_j) iid Exp(1) and (U_j) iid Unif(0,1), independent. With T_j=∏_{i≤j}U_i, T_0=1, Y_1=E_1, and
Y_{j+1}=Y_j+E_{j+1}/T_j,
one has
(S_ξ(1),M_ξ(1)) ≡_d (Σ_{j≥1}Y_j^{-ξ}, Y_1^{-ξ}).             (2)
The series finite a.s.; T_j are actual successive backward record times, y's their tail-ranks. Sharp upper tail at each t>0:
P(S_ξ(t)>x)~t x^{-1/ξ}.                                       (3)
It has finite positive p-th moment iff p<1/ξ. In particular E S_ξ(t)=t^ξ Γ(1−ξ)/ξ for ξ<1 and infinite otherwise. No finite-sample all-moment convergence claimed, as arbitrary far lower-tail early outliers may spoil moments.

(B) For any continuous F (not necessarily in any max-domain), suppose V(t)→∞ and for every fixed K>0,
max_{y∈[0,t+K]} |u(y)|/√V(t)→0.                                (4)
Then
(C_n−L(log n))/√V(log n) ⇒ N(0,1).                             (5)
This includes every Gumbel or Weibull max-domain law with V(∞)=∞: in particular every nonzero finite right endpoint and every Gumbel law with infinite right endpoint. It also includes zero-endpoint Gumbel laws whose quantile deficit has divergent squared integral. The temporal difference from rank result is variance ∫u², not ∫(u(t)−u(y))². No source lognormal type persists in observation time if condition (4) holds.

(C) If V(∞)<∞, then the right endpoint is necessarily zero (a strictly increasing quantile bounded above tending to zero), with h(y):=−w(y)>0 and ∫_1∞ h²<∞. Then
C_n+∫_1^{log n} h(y)dy → Y a.s.,                              (6)
where Y has precisely the infinite-divisible law in source Theorem2.1(iii) at endpoint b=0,
E e^{itY}= exp(∫_0∞[e^{-it h(y)}−1+it h(y)1_{y>1}]dy).
This does not constitute a new ID distribution theorem: it transfers source's compensation to the actual observation horizon. All continuous Weibull laws with endpoint zero have finite V(∞). Therefore (A) versus (B)/(C) covers all three classical max-domains and all endpoint signs, and describes the exact calendar-time normalization in each. If F not in any max-domain and outside (4)/(C), no classification claimed.

## 3. Poisson record representation and actual observation-time clock

Use independent standard exponentials Z_i and X_i=w(Z_i). The transformation is strictly increasing because F continuous. Thus record times coincide. Exponential record heights Γ_j themselves are successive arrival times of a rate-one PPP N on (0,∞) (memoryless excess), exactly source §4.1; importantly they are not independent of actual observation-clock maximum. Let H_n=max_{1≤i≤n} Z_i. Then H_n is exactly a record height and the sum of all records whose exponential height is ≤H_n equals C_n, pathwise:
C_n=∫_{(0,H_n]} w(y) N(dy).                                    (7)
This is an identity on actual sample, not a replacement of dependent count by independent Poisson random variable. Since P(H_n≤log n+x)=(1−e^{-x}/n)^n for fixed x eventually, H_n−log n tight and converges to Gumbel. Also
H_n−log n=O(log log n) a.s.                                    (8)
Proof consider integer r and n_r=floor(e^r). P(H_{n_r}>r+A log r)≤r^{-A}; P(H_{n_r}<r−A log r)≤exp(−c r^A); summable for A>1. Borel–Cantelli and monotonicity interpolate n_r≤n≤n_{r+1}, with log n between r+o(1) and r+1+o(1).

Only finitely many record heights below1 a.s. (Poisson count in bounded region). Their cumulative difference replacing w by u is a random finite (possibly heavy-tailed) constant once H_n>1. This justifies all uses of u and discarding fixed early terms in diverging-scale cases without any lower-tail moments.

## 4. Fréchet process via record truncation

Use continuous F probability integral transform: 1−F(X_i) iid uniform(0,1); more formally from exponential model e^{-Z_i}. Under F continuity, X_i=U(1/(1−F(X_i))) a.s. and rank ordering strict, so point process
Π_n=Σ_{i≥1}δ_(i/n, n e^{-Z_i})
restricted to [0,T]×(0,B] converges to Lebesgue PPP. Standard triangular Bernoulli rare count proof: independent time-grid marks, each vertical event prob length/n; joint Laplace functionals or elementary multinomial limit. No tie in PPP times/marks and no atom on fixed time or mark boundary.

For any ε>0 equivalently fix vertical cutoff B>0, consider only y≤B (i.e. top marks). Such points that are record among the truncated sequence are exactly true lower record points satisfying y≤B: only earlier smaller y could disqualify, all earlier y<current≤B retained. For finite number of retained points, time and mark convergence, no ties, and uniform convergence U(n/y)/U(n)→y^{−ξ} on every compact y∈(0,B], by regular variation, gives joint step-process J1 limit of truncated record sum and record max. For marks near0, restrict to y≥δ first with error probability at most Tδ in the limit and ≤Tδ in sample (union bound). Alternatively limiting finite point configurations have positive minimum on any horizon a.s. One time change aligns all retained distinct record times, so the vector convergence is joint J1, not merely separate component convergence. Fixed deterministic endpoints carry no limiting jumps.

We must remove B→∞ uniformly on full time interval including0. For positive observations with n e^{-Z_i}>B (earlier/lower values), expected sum over actual records through nT divided by U(n) is
≤ (1/U(n))∫_{1}^{n/B} U(r)_+ dr/r
for n>B. To see this by uniform quantile v=e^{-Z_i}∈(0,1): record probability given v is (1−v)^{i−1}; geometric summation over time gives at most 1/v. Thus integral over v>B/n of U(1/v)_+ dv/v equals stated bound. Because U eventually positive and RV ξ>0, Karamata gives ∫_1^z U(r)_+dr/r~U(z)/ξ, and relative to U(n) limsup at fixed B≤B^{-ξ}/ξ. Initial portions of integral finite: U_+ bounded near r=1 by monotonicity. Markov then sends B→∞. For the negative observation contributions, all negative upper records occur before the first nonnegative observation, a finite sample index a.s. (positive upper tail unbounded). Their total absolute value is a finite random quantity, negligible after division by U(n)→∞, uniformly across all times. Hence truncated record-sum path uniformly approximates actual scaled full path in probability, without lower-tail integrability. For maximum the omitted positive marks are ≤max(U(n/B),0)/U(n)→B^-ξ and nonpositive irrelevant by M^+ convention.

In the limiting PPP, record intensity at (s,y) is e^{-sy}dsdy by Mecke and absence of previous points in rectangle (0,s)×(0,y). Therefore expected omitted record sum (y>B) up to T is
∫_0^T∫_B∞ y^{-ξ}e^{-sy}dy ds ≤∫_B∞ y^{-ξ−1}dy=B^{-ξ}/ξ.
This also proves S finite a.s.: above y>B=1 summable expectation, below1 finitely many marks, all strictly positive y. On fixed [0,T], tail contributions converge to zero a.s. by finiteness of sum, so S is uniform limit of finite step càdlàg processes and M analogue; both start at0 right continuously. Convergence-together theorem in vector J1 proves (1). Scale transformation (s,y)↦(s/c,cy) preserves Lebesgue PPP intensity and lower-record criterion; multiplying mark heights by c^ξ gives stated self-similarity.

## 5. Backward recursion and exact largest-record tail

In the rectangle (0,1]×(0,∞), smallest y has Exp(1) law and its location uniform in time independent. This is exactly the final record. Conditional on (T_1,Y_1), points earlier than T_1 have y>Y_1 and form independent PPP on (0,T_1)×(Y_1,∞) by independent increments/Poisson conditioning on the first projected y point (mark time uniform). Its minimum is Y_1+E_2/T_1 with E_2 independent standard exponential and time T_1 U_2 uniform before T_1, independent. Iterating backward with the same Poisson decomposition gives (2). Conditioning in this argument may be formalized by projecting each rectangle onto y-axis as rate-length Poisson process with independent uniform time marks; after its first y-point, restrict to earlier time marks via independent thinning. This identifies all visited backward record points: any preceding record must lie before current minimum's time, and the last among those is exactly the next recursively selected minimum. There are no unvisited records at positive time because T_j decreases to0 a.s. (log products of uniforms have negative mean), and every interval [a,1], a>0, has finitely many actual records a.s. (by expected count ∫_a^1 ds/s). The nonnegative series therefore exactly S_ξ(1).

Write R=Σ_{j≥2}Y_j^{−ξ}, so S=E_1^{−ξ}+R. Choose p>0 with 1<ξp<2. We prove E R^p<∞ even when p<1. For j=2, Y_2≥E_1+E_2 has inverse moment order ξp finite because sum gamma(shape2). For j≥3 let r=ξp and choose η∈(0,1/r). From Y_j≥E_1+E_2 and Y_j≥E_j/T_{j−1},
Y_j^{−r}≤(E_1+E_2)^{−r(1−η)} E_j^{−rη} T_{j−1}^{rη}.
The three factors independent (j≥3), the first two finite expectations since r(1−η)<2 and rη<1, and E T_{j−1}^{rη}=(1+rη)^{−(j−1)}. Thus E Y_j^{-ξp} decays geometrically. If 0<p≤1 use subadditivity for sum's pth power; if p>1 use Minkowski on finite partial sums, sum of Lp norms finite. Either way E R^p finite. In particular P(R>εx)=o(x^{-1/ξ}) for each ε>0 because p>1/ξ. The leading term E_1^{−ξ} has tail 1−exp(−x^{−1/ξ})~x^{-1/ξ}. Since R≥0, trap tail of S between that and P(E_1^{−ξ}>(1−ε)x)+P(R>εx), ε↓0. Exact constant is1. Self-similarity gives t at general t. Standard tail integration proves moment criterion, and mean when ξ<1 follows Mecke:
E S_ξ(t)=∫_0^t∫_0∞ y^{-ξ}e^{-sy}dy ds = Γ(1−ξ)∫_0^t s^{ξ−1}ds = Γ(1−ξ)t^ξ/ξ.
This argument explicitly distinguishes single largest contribution to far tail from full random sum, which contains nonzero smaller record contributions.

## 6. Observation-log-clock Gaussian

Assume condition (4) and V(t)→∞. At deterministic height t, compensated Poisson integral Q(t)=∫_0^t u(y)[N(dy)−dy] has variance V(t). Dividing by sqrt V(t), characteristic exponent from source §4.1 yields ordinary CLT via uniform integrand negligibility: Taylor expansion remainder O(max|u|/√V) times unit quadratic integral. Thus (Q(t)/√V(t))⇒standard normal.

Put t=log n. On event |H_n−t|≤K, the absolute difference between ∫_0^{H_n}u dN and ∫_0^t u dN is at most max_{0≤y≤t+K}|u(y)| times N([t−K,t+K]). The count on deterministic window has Poisson mean2K hence tight regardless of its dependence on H_n. Condition (4) makes divided difference o_P(1) for fixed K, remove bound by tightness of H_n−t. Fixed low-height w−u replacement likewise negligible. Equation (7) gives (5). No random-sample-size independence used. Centering deterministic L(log n) is in general not exact expected record sum; all lower-tail moment issues avoided.

Check all non-Fréchet max-domains: for finite nonzero endpoint b, u bounded and u→b, V(t)~b²t and (4). For zero endpoint, u bounded and tends0, if V diverges (4) holds directly. Infinite endpoint in Gumbel max-domain, U(r) eventually positive and admits extended regular variation U(r x)−U(r) over auxiliary A(r)>0→ log x (after dividing by A(r); no need A(r) diverge). For any fixed K>0, U(r)-U(re^{-K})∼K A(r), and U(re^{-K}) eventually positive. Hence liminf U(r)/A(r)≥K for every K, so A(r)/U(r)→0. It follows U(rx)/U(r)→1 for each x>0, equivalently w(t+s)/w(t)→1 for each fixed real s. Monotonicity gives for any fixed J,K>0
V(t)≥∫_{t−J}^t w(y)^2 dy≥J w(t−J)^2,
for all large t, while max|u| on [0,t+K] is max of fixed initial absolute value and w(t+K). Their ratio to sqrt V(t) has limsup≤J^-1/2, and J arbitrary yields (4). V diverges trivially for unbounded w. All Weibull max-domains have finite b; endpoint zero square integrability can also be checked from standard Weibull quantile gap: h(log r)=b−U(r) regularly varying with strictly negative index, so h(y) decays exponentially up to subexponential factors as y→∞. For F outside classical domains satisfying (4) the elementary CLT still holds.

## 7. Finite square integral and inherited ID law

If V(∞)<∞, monotonic strictly increasing w must have finite upper endpoint b=0 (otherwise limit nonzero or +∞ forces divergence), and w(y)<0 all y. Write h=−w>0 decreasing. Since h² integrable on [1,∞), compensated Poisson martingale ∫_(1,T] (−h)dṄ converges almost surely and in L² as T→∞. The integral over initial (0,1] uncompensated is finite a.s., even without moments because Poisson count finite, record heights >0. This gives exactly source ID limit Y via compensated Poisson characteristic exponent and deterministic horizon T. Apply at random H_n→∞ almost surely using pathwise convergence as continuous parameter→∞:
C_n+∫_1^{H_n}h→Y a.s.
The clock substitution ∫_1^{log n}−∫_1^{H_n} is bounded in absolute value by |H_n−log n| h(min(H_n,log n)), eventually. Monotonicity and integrability imply h(t)=o(t^-1/2) (t/2 h(t)^2≤∫_{t/2}^t h²→0). By (8) product vanishes a.s. This proves (6) with exact same source characteristic exponent; no new class of ID distributions claimed. The result could similarly follow by source almost sure rank result and more careful clock approximation but our calculation avoids any assumption of independence.

## 8. Additional boundaries and credit

We do not claim a complete calendar-domain-of-attraction characterization outside classical max-domains, necessity of Gaussian sufficient criterion (4), log-horizon full functional Gaussian invariance for all possible slowly varying scales, convergence of finite-sample moments, or new record-point-process theory. The full Fréchet functional limit includes all t down to zero by positive small-mark control, and its sharp tail and explicit backward series are concrete stronger information not supplied by fixed-rank source. The finite ID case is explicitly source-derived; Gumbel/Weibull comparison highlights true variance clock change. Classical PPP/extremal-record mechanisms credited. Two independent cold reviews reconstructed the actual observation-time identity, the early truncation bound, joint J1, backward independence, sharp tail moment split and classical max-domain scope.