# Universal record laws for multiple symmetric random walks: Brownian maximum and heavy-tail Maxwell limit

**Current verification status (26 December 2026):** two independent cold mathematical audits passed. Exact frozen source SHA256 `dd87b3ff90e66239f218ae0ef72f3c0886d161eb0c185cc9e5a4d23ba0b59206`; editorial status update only, mathematical proofs unchanged. External acceptance and novelty provisional.

Candidate full answers to Wergen–Majumdar–Schehr (WMS), *Record Statistics for Multiple Random Walks*, Phys. Rev. E86, 011119 (2012), DOI10.1103/PhysRevE.86.011119, arXiv:1204.5039, https://arxiv.org/pdf/1204.5039. Source Eq(58),(59),(62), printed p12, is a finite-variance fixed-N distribution conjecture. Source Eq(11), p5, Eq(64),(65), p14, and final §VII expressly leave the analytic universal distribution for 0<μ<2 and large N unknown; numerical Weibull fit on normalized-by-mean scale not exact claim. Both are answered here in the ordered asymptotic senses below. In particular the heavy-tail limit is Maxwell, not Weibull. The source already proves mean asymptotic α_N√n (Eq41) and α_N→4/√π in the heavy-tail case (Eqs49,50); that known theorem is explicitly used for one prefix bound, not claimed new. All walk variables defined exactly as source (strict upper records of the maximum process, initial value 0, source Eq13 excludes step0); adding initial record changes normalized quantities by o(1).

Prior: exact source-ID repository search 1204.5039 returned zero; direct title/author/Maxwell/Weibull/local-time conjecture searches returned original source, Wergen 2013 review arXiv1211.6005, Godrèche–Majumdar–Schehr 2017 review, and 2024 Majumdar–Schehr book (full book not checked), no matching proof found. Classical single-walk Sparre Andersen renewal and Majumdar–Ziff (2008), WMS single-walk asymptotics, stable local-time invariance Chaumont–Doney Ann. Probab. 38 (2010), arXiv0903.3705, Theorem2/Corollary1, standard stable domain of attraction and regular variation, Doney–Savov Ann. Probab. 38 (2010), arXiv1001.4872 (continuous supremum density), and iid record time/Poisson extreme process are credited as existing ingredients. Priority remains provisional; two independent internal mathematical reviews completed.

## 1. Model and results

Let S_{i,k}=Σ_{j≤k}ξ_{ij}, i=1,...,N, independent walks with iid nondegenerate continuous symmetric increments ξ. Put M_{i,k}=max(0,S_{i,1},...,S_{i,k}) and M_k=max_i M_{i,k}. Define R_{n,N}=#{1≤k≤n:M_k>M_{k−1}}, as WMS Eq(13). For single-walk record counts we occasionally add the origin, explicitly denoted A_n=1+R_{n,1}.

(A) Finite variance σ²∈(0,∞). For every fixed N,
\[
\left(n^{-1/2}R_{\lfloor nt\rfloor,N}, 0≤t≤1\right)
\Longrightarrow
\left(\sqrt2\max_{1≤i≤N}\sup_{0≤u≤t}B_i(u),0≤t≤1\right)
\tag{1}
\]
where B_i independent variance-one Brownian motions, with process convergence uniform to continuous limit in law. In particular
\[
\lim_{n\to\infty}\Pr(R_{n,N}/\sqrt n≤x)=\operatorname{erf}(x/2)^N,\qquad x≥0.
\tag{2}
\]
This proves source Eq(58–62), including all fixed N, not merely N large. The Brownian scaling expression is equivalent to √2/σ times the scaled spatial maximum. The same classical conclusion holds in the symmetric Gaussian domain of attraction with possibly infinite variance when using the natural spatial norming. Fixed-N moment convergence holds for records. Consequently the correctly centered/scaled large-N Brownian maximum has standard Gumbel limit with the usual Gaussian extreme-value centering including loglog correction (see §8).

(B) Heavy tails: assume positive increment tail \(\Pr(\xi>x)\) regularly varying with index −μ, 0<μ<2. This includes source Eq(9) pure power characteristic asymptotic by the standard stable domain of attraction characterization for symmetric variables. For every fixed N, normalized record count process has an explicit stable path-functional limit (below). Then in the original n-first order,
\[
\boxed{\lim_{N\to\infty}\lim_{n\to\infty}\Pr(R_{n,N}/\sqrt n≤x)
=F(x):=\operatorname{erf}(x/2)-\frac{x}{\sqrt\pi}e^{-x^2/4},\quad x≥0.}
\tag{3}
\]
Interpret inner distributional limit at continuity points of its law; equivalently the outer iterated limsup and liminf of the displayed probabilities both converge to F at every real x. This law has density \(x^2e^{-x^2/4}/(2\sqrt\pi)\) for x≥0, Maxwell (χ3 with Gaussian component variance2), mean 4/√π and variance 6−16/π. The same law holds in the reverse N-first order, with exact finite-n origin-inclusive probability generating function
\[
\boxed{\sum_{n≥0}t^n\lim_{N\to\infty}E z^{1+R_{n,N}}
=\frac{z}{(1-z+z\sqrt{1-t})^2}.}
\tag{4}
\]
Reverse limit convergence holds with all positive integer moments after √n scaling. For the source's n-first order we state distributional limit, not all higher moments uniformly in N. No unconditional arbitrary joint n,N→∞ limit claimed, although the late-record-epoch approximation below is valid in every such joint limit; controlling early-prefix counts uniformly across all joint regimes would be a further step.

## 2. Fixed-N path convergence through the ladder local time theorem

Let b_n be a spatial norming such that (S_{i,⌊nt⌋}/b_n)_{t≥0} converges in Skorokhod J1 law to independent copies X_i of a symmetric strictly stable Lévy process of index μ∈(0,2] (μ=2 Brownian). For μ=2 choose standard variance-one Brownian, b_n=σ√n in finite variance; for 0<μ<2 any fixed stable scale will do. Symmetry and continuity imply \(\Pr(S_{i,k}>0)=1/2\) for all k≥1. The strict ascending ladder time count of a single walk to step m is exactly R_{m,1}. Chaumont–Doney arXiv0903.3705 Theorem2/Corollary1 gives joint convergence of the spatially rescaled walk and its normalized local time at maximum, with normalization a_n in Eq(3.3):
\[
a_n=\exp\left(\sum_{k≥1}\frac{e^{-k/n}}{k}\Pr(S_{i,k}>0)\right)
=(1-e^{-1/n})^{-1/2}\sim\sqrt n.
\]
Their limiting Lévy process has 0 regular for the positive half-line, satisfied by every nondegenerate symmetric stable process; hence its local time at supremum is continuous. The joint convergence includes uniform convergence in probability on compact times of the local time when coupled a.s. in J1 (precise Theorem2). Thus, writing L_i^n(t)=n^{-1/2}R_{\lfloor nt\rfloor,1}^{(i)}, U_i^n(t)=b_n^{-1}M_{i,\lfloor nt\rfloor}, we may realize for fixed N a coupling where U_i^n→U_i:=sup_{s≤t}X_i(s) in J1 and L_i^n→L_i uniformly on [0,1] almost surely along subsequences (the distributional conclusion for whole sequence follows by the usual subsequence principle). Running supremum preserves J1 convergence by applying the common time change to the supremum; joint time-coordinate convergence among different i not needed. Independent copies remain independent in the limit. Let dL_i be the atomless finite Stieltjes measure.

We have exact identity for every n at mesh times, and all t under the step convention,
\[
n^{-1/2}R_{\lfloor nt\rfloor,N}
=\sum_{i=1}^N\int_{(0,t]}\mathbf1\{U_i^n(s)>\max_{j\ne i}U_j^n(s)\}\,dL_i^n(s).
\tag{5}
\]
Indeed a strict record of walk i at step k is a global new record if and only if its newly attained maximum is strictly above all other maxima up through k. At positive times ties of positive record values between different walks have probability zero by continuous distributions and finite count. The N=1 maximum over empty set is interpreted as −∞.

For any fixed realization of i's path, the measure dL_i is atomless and supported in positive times up to irrelevant endpoint0. At each deterministic s>0, each independent U_j(s) has an atomless distribution: Brownian by reflection, strictly stable with positive jumps by the standard continuous density of the supremum (Doney–Savov arXiv1001.4872). Hence conditioning on whole ith pair (U_i,L_i), Fubini implies almost surely dL_i({s:U_i(s)=U_j(s)})=0. In addition all càdlàg U_j have only countably many discontinuities; any dL_i assigns them zero, without independence. Thus for dL_i-a.e. s all U_j continuous there and no tie with i. At any sequence s_n→s of such a good point, J1 convergence gives U_j^n(s_n)→U_j(s) for each j, so the indicator in (5) converges.

To justify the integrals against varying measures, dL_i^n→dL_i weakly by uniform convergence of cumulative functions, plus endpoint continuity. If total mass tends to zero the integrals vanish; otherwise normalize to probability, couple sampled s_n and s by quantile functions of one common uniform variable, giving s_n→s almost surely (standard weak convergence on compact real interval). Dominated convergence for these coupled variables gives convergence of integrals in (5) at terminal 1, and at any t since dL_i has no atom at t. Equivalently apply this argument to all rational t; limiting cumulative functions continuous (dominated by Σ L_i), so monotonicity upgrades to uniform convergence in t. We obtain the general fixed-N limit process
\[
\mathcal R_N(t)=\sum_i\int_{(0,t]}\mathbf1\{U_i(s)>\max_{j\ne i}U_j(s)\}\,dL_i(s).
\tag{6}
\]
Every fixed-N moment converges at any fixed t: (5) bounded by the sum of the individual local times, and the classical symmetric single-walk record count moments satisfy E A_n^p≤C_p(n+1)^{p/2} for fixed p, also proved directly from its generating function in §6. Hence uniform integrability of all fixed powers. In particular the law and moment limits in (6) depend only on μ, not slowly varying factors or positive scale: scaling each stable spatial path by a common positive constant leaves the comparisons unchanged, and normalized temporal local time is unchanged under this spatial scaling (normalization at inverse local time Laplace exponent at1; also follows from identical discrete a_n). Fixed-N existence is therefore proved even in the heavy-tail case.

## 3. Brownian specialization

For standard Brownian B, local time at its maximum is a deterministic positive constant times its running maximum U. One way to see this in the normalization above is by Brownian reflection: the regulator U in the reflected semimartingale U−B is half its right local time at0, so any fixed normalization of the local time at supremum is proportional to U. The constant in our normalization is √2, because at t=1 the classical Sparre Andersen one-walk limit R_{n,1}/√n is half-normal with density e^{-x²/4}/√π, i.e. √2 times the standard Brownian maximum, by reflection; equivalently the inverse ladder time Laplace exponent is √q. This identification is pathwise simultaneously for all t.

For continuous nondecreasing functions U_i, the Stieltjes measure of U=max_i U_i is bounded by Σ_i dU_i: increments of max between two times are at most sum of increments. On the open set where i strictly leads, U equals U_i locally by continuity, so the measures agree there. The complement consists of ties of leading paths; for each i its tie set is dU_i-null by the same conditioning/Fubini argument used above, since L_i=√2 U_i. Thus
\[
dU=\sum_i\mathbf1\{U_i>\max_{j\ne i}U_j\}dU_i.
\]
Insert into (6) to prove (1), then reflection and independence yield (2). This uses temporal normalized ladder local time rather than an unsupported equality of finite-walk record increments and spatial overshoots.

## 4. Heavy tails: uniform late-epoch identification by a single large jump

We give a two-index approximation valid as n,N→∞ jointly, for each fixed K number of final record-jump epochs. Let b=b_{Nn} chosen so Nn Pr(ξ>b)→1. Regular variation ensures convergence of independent positive increment marks \((k/n,\xi_{ik}/b)\) to a Poisson point process on (0,1]×(0,∞) with intensity dt μy^{-μ−1}dy, locally away from y=0. For clarity this follows directly by Laplace functionals: on any mark threshold η>0 probabilities of each independent summand's mark in a fixed rectangle are O(1/(Nn)); sum over N rows and n mesh columns gives Riemann intensity, sum of squared probabilities tends to zero. The Laplace functional for compact continuous tests supported y≥η then follows by approximation; marks larger than H have probability O(H^{-μ}) by union bound, allowing unbounded upper support. Both signs likewise. No simultaneous Poisson times or heights among marks bounded away from zero, by continuous intensity.

For each row i write
\[
S_{i,k}=\sum_{l≤k}\xi_{il}\mathbf1_{\{|\xi_{il}|>\eta b\}}+T_{i,k},
\quad T_{i,k}=\sum_{l≤k}\xi_{il}\mathbf1_{\{|\xi_{il}|\le\eta b\}}.
\]
The truncated increments have mean zero by symmetry. By Kolmogorov maximal inequality, union across rows, and Karamata truncated second moment asymptotic,
\[
\Pr(\max_{i≤N,k≤n}|T_{i,k}|>\gamma b)
\le \frac{Nn E[\xi^2;\ |\xi|≤\eta b]}{\gamma^2 b^2},
\quad
\limsup_{n,N\to\infty}\text{RHS}\le C_\mu \gamma^{-2}\eta^{2-\mu}.
\tag{7}
\]
Karamata applies to tail index −μ, μ<2: E(ξ²;|ξ|≤u)∼ μ/(2−μ) u² Pr(|ξ|>u). Also the probability some row contains two or more increments above absolute threshold ηb is bounded by N binom(n,2) Pr(|ξ|>ηb)²→0 as N→∞ at fixed η, because Nn tail tends to finite constant. The analogous probability of two in one time column is O(1/n)→0. On the complement, every row has at most one macroscopic jump and its entire spatial trajectory is within γb of the simple staircase consisting only of that jump, uniformly in row/time by (7).

Define reverse record-jump times from the largest positive increment over the whole time interval (if no positive exists, fallback arbitrarily, negligible in joint limit); recursively next largest positive increment among times preceding the last selected time, until K are selected. Equivalently use iid per-time maxima Q_k=max_i ξ_{ik}, and take J_1=argmax_{1≤k≤n}Q_k, J_{r+1}=argmax_{1≤k<J_r}Q_k when J_r>1, without positivity restriction; relevant selected maxima are positive on the high probability event described next. Put J_0=n+1. Epoch r consists of times J_r≤k<J_{r−1}. Let P_r=(J_{r−1}−J_r)/n.

In the limiting positive Poisson point process, the analogous backward sequence of K record marks exists almost surely, with distinct positive heights and times strictly between0 and1. Indeed every interval of positive length has a unique finite positive maximal mark; recursing into earlier interval preserves positive length and each next maximum exists, since infinite intensity near0 and finite at infinity. Throughout each of these K epochs, its leading mark exceeds every other positive mark which occurred before the epoch ends by a strictly positive random gap: only finitely many marks exceed half its height, and by construction no larger mark occurs in that time interval (next switch excluded). Earlier marks before its start strictly lower as well. Taking a minimum over K such gaps and heights yields a strictly positive random number. Thus for any desired failure probability, first take fixed γ>0 sufficiently small so all these heights and relevant gaps exceed 4γ with high probability. Next choose η<γ sufficiently small so the probability bound in (7) is arbitrarily small. These macroscopic gap properties and the K reverse indices converge from the finite increment marks by finite-point Poisson convergence above η: on the specified event the selected leaders and every runner-up able to violate gaps are among the finitely many marks above η; inequalities can be made strict and boundary events have probability zero (or slightly reduce γ). Consequently in joint limit n,N→∞ the following good event has probability tending to1 in this order of parameter choices: selected K jumps in distinct rows, all macroscopic heights/gaps >3γ, and each row trajectory uniformly within γb of its one-jump staircase.

On this event each selected epoch begins with a genuine global record: at the jump time the new leading row position exceeds the largest position attained by any row at any previous time, by the gap >3γb versus two errors ≤2γb. At every time in that epoch, the leading row has the greatest current spatial position, because its unique positive large jump persists in its staircase and every other staircase value is smaller by the same gap (small or negative ones cannot compete). Therefore new global records during that epoch are exactly the strict records of this row's subsequent increments, counted relative to its value at the epoch start, including the record at that start. No macroscopic jump comparison is used to resolve the much smaller record increments: once row identity is determined, the actual residual path exactly gives those record events.

Conditional on the entire large-increment mask and values (all increments with absolute value >ηb), all remaining increments are independent with the original law conditioned |ξ|≤ηb. The winning row and the epoch lengths are functions of those masks/values on the event that K selected leaders exceed ηb (in defining auxiliary variables on other events use arbitrary choices). Since the selected rows are distinct and each has no second large jump, their post-start residual increments within epochs are iid truncated and from disjoint variable sets. For all ≤Kn of these increments, they can be coupled to corresponding independent original-law increments with probability of any discrepancy at most
\[
Kn\,\Pr(|\xi|>\eta b)=O_\eta(K/N)\to0.
\tag{8}
\]
This conditional coupling is made without conditioning on the small-deviation bound (7), so no selection bias arises from the good event: compare on its intersection with successful coupling. The auxiliary original-law samples can be chosen with conditional law independent of the entire mask and its selected lengths/labels, and independent across the selected rows; on bad mask events define independent samples directly.

Hence for each fixed K and arbitrary error tolerance, the actual late-epoch record sum (ignoring prefix before J_K) agrees in a coupling with the sum of K independent ordinary record counts A_{\ell_r−1}^{(r)}, where \(\ell_r=J_{r−1}−J_r\) are the epoch lengths. Formally: for every K, the limsup joint-limit probability of discrepancy can be made arbitrarily small by choosing γ then η as above; it is therefore zero in an appropriate coupling (or supremum of differences of bounded test expectations tends to zero). A small technical point: if define J_r by all per-time maxima, then J_r may depend on small increments on a bad mask event; for the auxiliary unconditional independent samples choose a full independent family for every row/time length, and use conditional coupling only when the selected J_r and owner labels are mask-measurable (the good mask event that all selected >ηb, no repeated rows). Outside, use independent samples independent of the full array; on the good mask event the coupled original arrays have free product law conditional on the mask, even though actual truncated residuals are dependent with all small entries. The law of the selected ideal counts given the good mask and its J_r is then exactly the desired product. The complement has arbitrarily small probability by Poisson convergence; thus the auxiliary marginal comparison to the ideal construction using the full unconditional law of J_r is valid. There is no need to condition ideal samples on the good event involving (7).

## 5. Length distribution and control of the initial prefix in source order

For every n,N the per-time maxima Q_k are iid continuous. Their order permutation is uniform. The time J_1 of overall largest Q is uniform on {1,...,n}; conditional on J_1, the relative ordering of the preceding J_1−1 entries is a uniform permutation, and this recursion continues. Therefore for fixed K, as n→∞, the reversed fractions \(\ell_r/n\) converge jointly to
\[
P_1=1-U_1,\quad P_2=U_1(1-U_2),\quad ...,\quad
P_K=(U_1\cdots U_{K-1})(1-U_K),
\tag{9}
\]
where U_r iid Uniform(0,1); remaining initial fraction J_K/n→U_1...U_K. This follows directly by discrete uniform recursion at each step (all finite-step residual fractions strictly positive a.s. and hence discrete lengths tend to infinity in probability). The probability of reaching time0 before selecting K is o(1), where we can put missing lengths zero.

The classical one-walk limit A_m/√m⇒H, half-normal density e^{-x²/4}/√π, m→∞, implies jointly for the independent ideal counts of §4, with random lengths independent of their sample arrays,
\[
\sum_{r≤K} A_{\ell_r-1}^{(r)}/\sqrt n
\Longrightarrow Z_K:=\sum_{r≤K}\sqrt{P_r}\,H_r
\tag{10}
\]
for iid H_r, independent of the U's. To justify conditioning on changing lengths, for each r the length→∞ in probability and the sequence of single-walk normalized laws converges, hence its characteristic functions at deterministic arguments converge uniformly for arguments in compact intervals (tightness plus elementary Lipschitz truncation). Conditional products of those characteristic functions, with argument times √(\ell_r−1)/n, converge to the claimed mixture by bounded convergence. Thus actual late record counts have the same limit (10) in every joint large n,N regime.

The initial records omitted in this comparison are R_{J_K−1,N}. With any fixed δ>0 they are at most R_{\lfloor δn\rfloor,N} if J_K−1≤δn. For the source's heavy-tail pure-power class, WMS Eqs41,49,50 prove for every fixed N \(E R_{m,N}/\sqrt m\to\alpha_N\), with α_N→4/√π. For any symmetric continuous regularly varying-tail law with the same μ, the preceding fixed-N limit and moment convergence show that α_N is the same: choose the pure-power stable domain-of-attraction law (e.g. symmetric strictly stable increments) covered by WMS, and use that (6) is invariant under common positive spatial scale, with same temporal local-time normalization and same μ. Thus in the entire regularly varying class considered here,
\[
\limsup_{N\to\infty}\limsup_{n\to\infty}
 \Pr(R_{J_K-1,N}>\epsilon\sqrt n)
\le \Pr(U_1\cdots U_K>\delta)
   +\frac{4\sqrt{\delta}}{\epsilon\sqrt\pi}.
\tag{11}
\]
The first term follows from uniform rank law and Markov or convergence; for the second, use Markov then WMS fixed-N mean at floor δn, multiplied by √δ. This is where we use the source order: no uniform bound on mean for arbitrary simultaneous n,N is assumed. For each ε, choose δ small then K large; \(U_1\cdots U_K\to0\) a.s. Consequently the prefix is negligible in source order. On the other hand Z_K increases to finite Z because E√P_r=(2/3)^r and EH=2/√π. Combining (10),(11) via the standard truncation-in-probability argument gives both iterated limiting CDFs equal to the law of Z, at its continuity points. Existence of inner fixed-N weak limit was already established by (6), making (3) the actual ordered weak limit. Its CDF formulation can use limsup/liminf in n when a particular finite-N limiting CDF might have an atom: these have same outer limit at all continuity points of final law by the corresponding open/closed set arguments.

## 6. Reverse order exact generating function and Maxwell identification

For fixed n finite and N→∞, the same one-big-jump argument applies with discrete-time Poisson intensity on {1,...,n} and spatial norming b_{Nn}: for every η>0, the marks at distinct time indices have independent Poisson limits above η, unique positive largest mark per time and all distinct heights. Probability of two >ηb in the same row is O(1/N) (time-column collision not needed for fixed n, since each per-time maximum unique). The truncated sum bound (7) still holds and (8) for finitely many rows. There are at most n reverse epochs of the iid per-time maximum permutation; all their leader heights/gaps strictly positive in limiting finite-time Poisson process, so choosing γ then η proves the exact in-law limit: concatenate independent ordinary record counts for all epochs of a uniform permutation of n time positions, plus the global origin. This construction is independent of μ (indeed any regularly varying positive tail with μ<2 suffices here).

Let Y_n be this limiting count including initial time0; Y_0=1. The time J of the largest per-time maximum is uniform 1,...,n, and all earlier relative ranks are a uniform permutation independent of J and the residual increment marks used for the last epoch. It follows that
\[
Y_n\ \stackrel d=\ Y_{J-1}'+ A_{n-J}',
\tag{12}
\]
conditionally on J, with independent copies of the indicated variables. The origin included in Y_{J−1} accounts for the initial global time0; A includes the new record at J; no double-count because they are disjoint epochs.

The standard Sparre Andersen survival generating function for continuous symmetric increments is Q(t)=(1−t)^{-1/2}; strict ascending ladder waiting time has probability generating function f(t)=1−√(1−t). Ladder increments of waiting times renew by strong Markov. Thus for single walk A_m including origin,
\[
\sum_{m≥0}t^m E z^{A_m}
=\sum_{r≥1}z^r f(t)^{r-1}Q(t)
=\frac{z}{\sqrt{1-t}\,(1-z+z\sqrt{1-t})}.
\tag{13}
\]
This classical result follows because r−1 completed waiting intervals followed by an unfinished one give convolution f^{r−1}Q. Put F(t,z)=Σ t^n E z^{Y_n}. Multiplying (12) by n t^{n−1} and summing gives ∂_t F=F times (13), with F(0,z)=z. Integration using y=√(1−t) yields F=z/(1−z+z√(1−t))², proving (4).

To identify its asymptotic law, set y=√(1−t). Then
\[
F(t,z)=z y^{-2}\left(1-(z-1)(1-y)/y\right)^{-2}.
\]
For k≥1, ∂_z^k F(t,1) is a finite combination of powers y^{-j}, with leading term (k+1)! y^{-k−2}. Explicitly the derivative consists of (k+1)! y^{-2}[(1-y)/y]^k and k·k! y^{-2}[(1-y)/y]^{k−1}. Since [t^n](1−t)^{-a}∼n^{a−1}/Γ(a) for a>0, we get
\[
\lim_{n\to\infty}E\left(\frac{Y_n}{\sqrt n}\right)^k
=\frac{(k+1)!}{\Gamma(1+k/2)}
=\frac{2^k\Gamma((k+3)/2)}{\Gamma(3/2)}.
\tag{14}
\]
Lower factorial-vs-ordinary moments are smaller powers, so formula is ordinary moments as stated. These are exactly Maxwell moments for density x²e^{-x²/4}/(2√π), by Gaussian integration/Gamma duplication. Moment determinacy follows finite exponential moments of Maxwell, and tightness follows bounded first moment; bounded higher moments provide uniform integrability along subsequences, proving convergence by moments. Similarly (13) gives \(E A_n^k=O((n+1)^{k/2})\) and normalized limiting moments \(k!/\Gamma(1+k/2)\), exactly the half-normal law; this confirms all one-walk estimates used above.

Finally Y_n/√n also tends to the same Z of (9),(10). Indeed the uniform permutation construction has the identical finite-prefix approximation for its final K epochs, and omitted Y_m with m the residual number of earlier positions has expected value ≤C√(m+1) by (14) for k=1 and finite small n adjustment. At each recursive discrete-uniform reduction of current size m to uniform j∈{0,...,m−1}, \(E\sqrt j≤(2/3)\sqrt m\) by left Riemann sum, and set j=0 when m=0. Hence E√m≤(2/3)^K√n after K reductions, and expected omitted normalized count ≤C[(2/3)^K+n^{-1/2}]. It tends to zero in iterated n→∞ then K→∞. This identifies Z with Maxwell and establishes (3),(4) without relying on the proposed numerical fit. At small x its CDF behaves x³/(6√π), not the numerically fitted Weibull exponent 2.558.

## 7. Interpretation of the full result and order

The fixed-N prior Brownian conjecture becomes exact from the local time integral (6); this also describes the heavy-tail fixed-N process, whose general N finite law need not simplify. The infinite-walker heavy-tail law has a transparent mechanism: a few final increasingly large record jumps assign leadership to different independent walkers, each of whom accumulates a conventional renewal record count until displaced. Reversed leadership duration fractions converge to uniform stick breaking. The exact iid record-renewal generating function identifies the resulting aggregate as Maxwell. The known source first moment 4/√π is recovered, but was only used to control the early prefix in the n-first order. In particular the proof does not confuse the largest spatial jump (scale (Nn)^{1/μ}) with the number of its smaller successive records (scale √n).

Both source Eq(58–62) and heavy-tail Eq(11)/(64) ordered distribution problems are answered. The reverse order gives additional exact generating function and moments. Late epoch approximation is joint n,N, but no universal full joint limit without extra early-prefix control claimed. No claims in asymmetric increments, lattice ties, general nonstable heavy tails, constrained bridges, or finite-N closed form for μ<2.

## 8. Corrected finite-variance Gumbel normalization

The exact fixed-N limiting CDF in (2) is maximum of N iid half-normal H. A standard tail expansion \(1-\operatorname{erf}(x/2)\sim 2e^{-x^2/4}/(\sqrt\pi x)\) at infinity shows that for
\[
b_N=2\sqrt{\log N}-\frac{\log\log N+\log\pi}{2\sqrt{\log N}},\qquad
a_N=(\log N)^{-1/2},
\]
\(N\Pr(H>b_N+a_N y)\to e^{-y}\), so \((\max_i H_i-b_N)/a_N\Rightarrow\) standard Gumbel. The source Eq(7) leading centering 2√logN alone does not give a nondegenerate centered standard Gumbel at the displayed shrinking scale: it omits the diverging rescaled −½(loglogN+logπ) term. This is a classical extreme-value normalization correction, not a new separate theorem; the substantive proof of their underlying fixed-N conjecture is above.