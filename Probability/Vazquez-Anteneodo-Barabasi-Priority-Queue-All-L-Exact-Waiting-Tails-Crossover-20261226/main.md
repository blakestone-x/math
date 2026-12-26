# Barabási fixed-list priority queues: exact all-length waiting law and greedy-limit crossover

**Review status:** Independent internal mathematical audits passed. Original frozen source SHA256 `f60769ec94ae777228deb365c6d0f8bdd6f90b700fbe86ce25832efd540b3035`. No external peer review or settled priority.

Independent internal mathematical audits passed, 26 December 2026. Source A.-L. Barabási Nature435 (2005) 207–211; A. Vázquez PRL95 248701 (2005), arXiv:physics/0506126 exact two-task law and Eq(16) arbitrary-list mean conjecture; C. Anteneodo PRE80 041131 (2009), arXiv:0907.4687 §II exact stationary rank counts, §III printed p4 explicitly says exact waiting time beyond first two steps hard branching computation, uses approximate effective hazard Eq(18), https://arxiv.org/pdf/0907.4687. Known prior mean for arbitrary list also in "A generalization of Barabási priority model of human dynamics" (later work); mean not claimed new. PRE73 036127 (2006) simulations suggest intermediate waiting mass t^-1 near greedy and vanishing non-immediate mass; explicitly credit exponent and all-two-task prior, not claim first power-law observation. We give exact finite-list matrix law, sharp far-tail correction and full stationary rare-greedy crossover (including coefficients). Direct conventional source and exact wait-time all-L searches found Anteneodo exact stationary ranks and approximate waiting, L=2 exact prior; no identical later general waiting/crossover found. Actual repo exact source and title queries zero. Priority provisional; no external review or accepted source correction. Not growing-list invasion-percolation model or large-L p fixed scaling.

## 1. Model and result

Fixed integer list L≥2, m=L−1, each discrete step executes maximum priority with probability p, otherwise chooses uniform among all L items with probability 1−p, removes it and inserts one independent fresh priority. Continuous iid priority distribution can be converted by its CDF to uniform [0,1], preserving ranks a.s. Fix p∈(0,1), use stationary list. Let T be waiting time of a freshly inserted item (first possible execution time1). Write ε=1−p, c=ε/L, r=1−c. Let a_n=p+c n, b_n=c(m−n) for 0≤n≤m.

Theorems (all L fixed).
A. Conditional on inserted priority x∈(0,1), exact waiting survival with L×L substochastic tridiagonal K(x) and explicit initial row R(x):
    P(T>t | x)=R(x) K(x)^t 1, t=0,1,...,
    R_n(x)= [((1−x)/x)^n ∏_{j=0}^{n−1} b_j/∏_{i=1}^n a_i] / Z(x), 0≤n≤m.
K rows n≥1:
    K_{n,n−1}=a_n x, K_{n,n+1}=b_n(1−x),
    K_{n,n}=a_n(1−x)+b_n x;
row 0: K_{00}=b_0 x, K_{01}=b_0(1−x), all other entries zero, impossible boundaries omitted. Hence exact stationary survival integrated over dx; PMF from successive survival differences. No exponentially branching history sum.
B. For fixed p∈(0,1), define
    D=p [∏_{i=1}^{m−1} a_i] / [c^{m−1}(m−1)!] >0.
Then as integer t→∞,
    P(T>t) ∼ Γ(1+1/m) (r/D)^(1/m) r^t t^(−1/m),
    P(T=t) ∼ (1−r) Γ(1+1/m) (r/D)^(1/m) r^(t−1) t^(−1/m).
In particular actual far-tail power correction is −1/(L−1), with exact exponential factor r=1−(1−p)/L. Eq(18) effective hazard based on full-list P_0(x) is not the actual law; its small-x order x^L leads a different power −1/L if extrapolated to ultimate tail. At p=0 waiting geometric parameter1/L, no claim continuity of fixed-p asymptotic as p↓0; p=1 stationary degeneration distinct.
C. Near deterministic greedy dynamics ε↓0:
    P(T>1) = (m/L) ε ln(1/ε)+O(ε);
    P(T=t) ∼ (m/L) ε/t along every integer t→∞ with ε t→0.
For each fixed real s>0,
    ε^(-1) P(T> floor(s/ε)) → H_L(s)
       = integral_0^∞ R_+(y) exp(s G_y) 1 dy.                    (C1)
Here limit probability weights R^(0)_n(y) ∝ (m)_n/(L^n y^n), n=0,...,m, R_+(y) restricts to n≥1 (subprobability row, not renormalized). G_y acts on active states n=1,...,m with birth (m−n)/L, death y, and independent killing rate1/L; transitions to 0 absorbed, no births above m. Diagonal −[y+(m−n)/L+1/L], upper/lower rates as given when destinations active. Function finite positive, sharp endpoints
    H_L(s) ∼ (m/L) ln(1/s), s↓0,
    H_L(s) ∼ Γ(1+1/m) [(m−1)!/L^(m−1)]^(1/m)
                  exp(−s/L) s^(−1/m), s→∞.                    (C2)
Thus exact rare-event cutoff scale 1/ε, exact intermediate t^-1 prefactor for each fixed L, and limiting scaling function via finite generator. No interchange with L→∞. Convergence C1 at fixed s then endpoints of limiting function; intermediate theorem separately proven, not inferred by unjustified joint limit.

## 2. Exact post-departure count and marked kernel

For ε>0, stationary unique: regard list as L slots and a random execution chooses slot uniformly in random branch. A prescribed sequence of L random-branch choices replacing every slot once has positive probability (ε/L)^L, producing all independent fresh uniforms regardless initial list. This gives Doeblin regeneration; stationary law has no ties a.s. Tag is a new independent uniform inserted immediately after departure.

For fixed threshold x in (0,1), track count n∈{0,...,m} of old items above x just after departure and before inserting new item. The next arrival above x with probability1−x, below x with x. At next removal, if n>0 and new below, high priority chosen with prob a_n, so next old count n−1; if new above and some old low is selected, prob b_n, next old count n+1. Thus unmarked old-count chain has down rate a_n x (n≥1) and up b_n(1−x) (n≤m−1), other probability hold. At n0 death boundary no down; n=m no up. Chain irreducible for x∈(0,1) and p<1. Detailed balance immediately gives R_n product formula in theorem. This rederives old-count rank distribution consistent with Anteneodo §II, credit source prior.

Now insert tagged item of priority x, and track number n of other high items while tag alive, before next execution. For n≥1: high competitor selected with probability a_n (all greedy plus random of n highs); then replacement low with prob x gives down, high otherwise hold. Other low selected with b_n; then high replacement gives up, else hold. The tag is killed with c. For n0, tag is maximum and selected with p+c; random lower competitor selected with b0, then replacement gives n0 or1 as above. This is exactly K in theorem; old-count unmarked stochastic matrix minus c I minus p E00. No need details of other priorities or identity/age; threshold count Markov conditional tag. Fresh tag's initial counts distributed R(x) independently of value conditional x. Thus survival and PMF exact by standard killed-chain multiplication.

The unconditional mean E T=L, e.g. by stationary mass transport / Little's law: unit arrival per step, occupancy L, each tag survival≤r^t by random hazard c>0, hence finite mean; summing stationary probabilities that each prior arrival still resident gives L=∑_{t≥0}P(T>t). Mean known prior, not claimed new. No assertion p=1 retains stationary finite mean.

## 3. Fixed-p sharp ultimate tail via the analytic simple root

At x=0 extend K continuously. It is upper triangular with diag0 at n0 and a_n=p+cn at n≥1, top r=a_m simple, others modulus<r. For x∈(0,1), K irreducible nonnegative with positive diagonal, PF eigenvalue λ(x)>0, λ(x)<r: row sums r except n0 sum r−p, and normalized positive left PF vector π satisfies λ=r−p π_0. At x=1 K lower triangular, max diagonal b0=r−p<r. By continuity of spectral radius, λ uniformly below r on any compact [δ,1].

Near x=0, λ analytic simple, π analytic normalized sum1 (by simple eigenvalue perturbation), and π_m→1, π_n→0 others (left PF row of K(0) is δ_m). We show
    π_0(x) ∼ [∏_{i=1}^{m−1} a_i]/[c^{m−1}(m−1)!] x^m.
Row-0 left eigen equation gives exact π_0/π_1= a_1 x/(λ−b0 x) ∼(a_1/r)x. For n=1,...,m−1, incoming from lower state n−1 is b_{n−1}(1−x) π_{n−1} (including n−1=0); incoming from above is a_{n+1}x π_{n+1}. Solve using previous ratio:
    π_n/π_{n+1} = a_{n+1} x /
     [λ−a_n(1−x)−b_n x−b_{n−1}(1−x)(π_{n−1}/π_n)].
Denominator tends r−a_n=b_n>0, so ratio ∼(a_{n+1}/b_n)x, inductively all. Multiply and π_m→1; a_m=r cancels initial denominator, ∏_{n=1}^{m−1}b_n=c^{m−1}(m−1)!. m=1 direct row0 ratio. Analyticity then gives λ(x)=r−D x^m+O(x^(m+1)), D as stated (since π0 expansion analytic). This is accurate at p fixed only.

For small fixed δ>0, split matrix power into simple leading projection P(x) and uniform subleading term O(r_0^t), r_0<r. Such uniform bound follows by contour integral for powers on complementary spectrum, compact δ interval and uniform resolvent along appropriate circles. At x=0, initial R(x)→δ_m (old priorities all positive almost surely, or product weights highest term), K(0) top left δ_m, right eigenvector normalized v_m=1; hence R(x)P(x)1→1. For x≥δ entire matrix family has spectral radius uniformly <r; uniform power bound by compact resolvent on fixed circle between supremum radius and r, including endpoint degeneracies. Thus
    P(T>t)= ∫₀^δ [λ(x)^t f(x)] dx + O(r_1^t), f continuous, f(0)=1, r_1<r.
Use λ(x)/r=1−(D/r)x^m+O(x^(m+1)); for δ small dominated by e^(−C x^m), scale x=t^(-1/m)z and dominated convergence. Integral ∼r^t t^-1/m ∫₀∞exp(−Dz^m/r)dz, constant Γ(1+1/m)(r/D)^(1/m). PMF difference since survival ratio S_t/S_{t−1}→r<1. At p=0 all row sums r and exact geometric, as expected.

Source approximate Eq(18) used hazard f_eff(x)=p P_0(x)+c, where P0 probability no high before selection among full stationary L-list. From exact R law P0=x R_0(x)~constant x^(m+1)=x^L at fixed p, whereas real killed PF shift ∼D x^m. Hence effective unconditioned approximation cannot give correct ultimate polynomial factor; if directly extrapolated its mass factor (1−r1)(f_eff) tends r*c>0 as x→0 and its exponential defect scales x^L, giving t^-1/L, not actual t^-1/m. For L=2 source earlier exact Vázquez already gives actual geometric-mixture exponent1; no first claim there. For all L>2 this is an exact resolution of practical approximation gap.

## 4. Greedy limit stationary old-rank scales and initial delay mass

Let ε=1−p↓0, L fixed; b_n=ε(m−n)/L, a_n=1−ε+ε n/L. Conditional x=ε y (fixed y>0), product weights converge to
    w_n(y)=(m)_n/(L^n y^n), w_0=1,
so R^(0)_n=w_n/∑w_j. In particular R^(0)→δ_m at y↓0, active mass ∼m/(L y) at y→∞.

For x≥8ε, p≥1/2, product terms for n≥1 bounded by C_m(ε/x)^n, so active mass R_{≥1}(x)≤C_m ε/x, and
    R_{≥1}(x)= (b0/a1)(1−x)/x + O_m((ε/x)^2)
uniform on x≥8ε. (Ratios ≤2ε/x, geometric sum; divide by normalization 1+O(ε/x).) P(T>1|x)=r−pR0=b0+pR_{≥1}. Integrate x≥8ε and bound smaller x contribution≤8ε. Main coefficient p b0/a1= m ε/L +O(ε²), integral ∫_{8ε}^1 (1−x)/x dx=ln(1/ε)+O(1); higher terms integrate O(ε²∫_{8ε}^1 x^-2 dx)=O(ε). Add b0. This proves first C.

A uniform survival bound for x≥8ε: take h(n)=2^n. For n≥1,
    (K h)_n/h_n
       = a_n[(1−x)+x/2]+b_n[x+2(1−x)]
       ≤r−p x/2+ε ≤1−x/4+ε≤1−x/8,
since p≥1/2, x≥8ε. At n0, ratio=b0[x+2(1−x)]≤2ε≤1−x/8 for sufficiently small ε. Therefore K h≤(1−x/8)h, and survival S_j(x)=R K^j1≤2^m exp(−j x/8); sharper for j≥1:
    S_j(x) ≤ C_m (ε/x) exp(−(j−1)x/8),
because R K h ≤2^m R K1 =2^m S_1 and S_1≤C_m ε/x. These estimates will supply integrable domination uniformly in varying time and priority.

## 5. Exact intermediate power law

Write z_n(j)=mass in active tagged n state after j transitions (R K^j)_n, survival S_j=sum z_n(j). Exact PMF at t≥2:
    r_t(x)=c S_{t−1}(x)+p z_0(t−1),
    z_0(t−1)=b0 x z_0(t−2)+a_1 x z_1(t−2).
Thus r_t≤(c+x) S_{t−2} because a1+b0=1.

Take t→∞, ε t→0 and set x=y/t for fixed y>0. Then ε/x→0. Product weights give R1∼b0/(a1 x)∼ε m/(Lx), R_{≥2}=O((ε/x)^2)=o(R1). Initial n0 path contributes at most survival after first ≤b0=O(ε)=o(R1) to z1(t−2). Starting from n1, paths ending at n1 at time t−2 that did not stay there throughout must have at some point left it upward (any upward chance per step ≤ε, probability ≤ε t) or first left downward to n0 and survived a subsequent step (probability≤b0, by Markov at first downward exit; if exit at final time, ends n0 not n1). Thus their total contribution relative to R1 is o(1); starting n≥2 negligible as just shown. Consequently
    z_1(t−2) = R1 [K_11^(t−2)+o(1)] ∼ R1 e^(−y),
because K11=a1(1−x)+b1 x=1−x+O(ε) and tε→0. Also S_{t−2},S_{t−1}≤S_1=O(ε/x)=o(1), so direct kill c S_{t−1}/ε→0; row0 stay contribution b0 x z_0(t−2)/ε≤(b0 x/ε) S1→0. Main term a1 x z1 p/ε →(m/L)e^-y. Thus pointwise r_t(y/t)/ε→(m/L)e^-y.

For domination, if x≥8ε and t≥6, preceding sharpened S bound yields r_t(x)/ε≤C_m exp(−t x/16) (absorb (c+x)/x bounded). If x<8ε, r_t(x)≤c+x≤C_m ε, and y=t x≤8ε t≤8 eventually. Extend integrand as zero for y>t. Hence dominator C_m[1_{y≤8}+e^-y/16] integrable. Substitute dx=dy/t in P(T=t)=∫ r_t dx and DCT to obtain t P(T=t)/ε→m/L, exact intermediate power. No path independence or mean-field hazard assumed.

## 6. Macroscopic rare-greedy survival crossover

With x=ε y fixed y>0, restrict K to n=1,...,m active submatrix K_+(ε y). Entry expansion K_+=I+ε G_y+O_y(ε²), directly from a_n,b_n; losses to n0 at n=1 at rate y, and uniform tag random c=ε/L. Thus K_+^floor(s/ε)→exp(s G_y) for s>0 by finite matrix Euler limit. Paths visiting n0 and still alive at terminal step contribute o(1): if initial n0 must survive first step O(ε); if first visits n0 before final time, must survive next step probability≤b0=O(ε); if visits n0 for first time exactly final step, transition probability≤a1 x=O_y(ε), since only from n1. This disjoint first-hit accounting avoids multiplying a per-step O(ε) by O(ε^-1). Hence exact conditional survival →R_+(y)exp(sG_y)1, using R limit above. When m=1 generator scalar, all formulas remain valid.

Substitute x=ε y in ε^-1 P(T>floor(s/ε)), extend integrand0 beyond 1/ε. For y≥8, uniform first survival bound (or unsharpened) gives S_floor(s/ε)(ε y)≤2^m exp(−s y/16) for small ε; y≤8 trivial≤1. DCT yields H_L(s) formula C1, finite positive; positivity for y fixed because Rm>0 and probability no first event in active CTMC >0.

## 7. Endpoint asymptotics of scaling function

Let F_y(s)=R_+(y)e^{s G_y}1, active CTMC subprob. At y→∞, R_{≥1}^(0)∼m/(L y), initial first-rank mass R1^(0) same. For y≥4, using h(n)=2^n on active n≥1,
    (G_y h)_n/h_n ≤ −y/2+1 ≤−y/4
(death to0 killing at n1 only improves; birth coefficient≤1, uniform killing≥0), so F_y(s)≤C_m y^-1 exp(−s y/4) for large y. Also F_y≤R_+1. Lower by initial n1 and no transition/killing during interval:
    F_y(s)≥R_1^(0)(y) exp(−s[y+(m−1)/L+1/L]).
Fix A large so for y≥A both upper initial active mass and lower R1 differ from m/(Ly) by arbitrary relative η. For s↓0, integrate [A,1/s], using upper mass and lower exp(−s(y+1)); ∫_A^{1/s} e^-sy dy/y=ln(1/s)+O_A(1). Lower interval finite contribution positive, upper y≤A bounded A, and tail y≥1/s exponentially controlled by C/y exp(−sy/4) giving O(1). Send η↓0 to conclude first C2.

Large s: at y=0 G_0 upper triangular, diagonal −[(m−n)/L+1/L], unique maximal eigenvalue −1/L at n=m, gap1/L to others when m>1. Let λ_*(y) be active top eigenvalue, and normalized left eigenvector π(y). For y>0 irreducible active tridiagonal (m1 scalar), λ_*<−1/L by row sums: λ_*=−1/L−y π_1, extra death to0 only at n1. For m>1, left row1 equation gives π1/π2 = y/[λ_*+y+(m−1)/L+1/L]~ y/[(m−1)/L]. Higher ratios via recursion exactly as §3, denominators tend (m−n)/L. Thus π1∼L^(m−1)/(m−1)! y^(m−1), π_m→1, analytic near0. For m1 λ_* exact−1/L−y. Therefore
    λ_*(y)=−1/L−E y^m+O(y^(m+1)), E=L^(m−1)/(m−1)!.
Leading projection amplitude R_+ P_*(y)1→1 as y↓0. On compact away from0, all eigen real parts uniformly <−1/L; uniform semigroup bound by compact resolvent or diagonal similarity to symmetric birth-death killed matrix (reversible weights positive continuously away from0). For y sufficiently large, above h bound gives integrable tail ≤C/y exp(−s y/4), choose large threshold A>4/L so decays faster than e^-s/L. For small y, uniform gap to subleading eigenvalues and analytic leading expansion, apply Laplace integral scale y=s^-1/m z as in §3. Hence H_L(s)∼ e^-s/L s^-1/m Γ(1+1/m) E^-1/m, proves second C2. This endpoint law is consistent with fixed-p tail because as ε↓0, D∼E ε^(1−m), r=1−ε/L, but no unproved simultaneous far-tail interchange asserted.

Full theorem applies stationary arrivals (and hence departure waiting-duration distribution by one-arrival/one-departure conservation with finite mean). Distinguish fixed p ultimate tail, near-greedy intermediate joint limit, and rare macroscopic scaling. No claim matching all empirical human waiting-time distributions or general selection policy. No external priority/outreach.
