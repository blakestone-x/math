# Sharp logarithmic variance and joint normality for Pareto breaks at a one-coordinate record

2026-12-27. Candidate for independent mathematical and source review; same Fill program as the full-dimensional fluctuation theorem, no separate priority or external validation claim.

## 1. Source and theorem

James Allen Fill, *Breaking bivariate records*, CPC 30 (2021), pp105–123, arXiv:1901.08232, https://arxiv.org/pdf/1901.08232. Remark 4.10(b), printed preprint p18, conjectures the sharp order \(\operatorname{Var}R^{(1)}_{n,k}=\Theta(\log n)\) for the components counting records in the first coordinate but not the second, killing exactly k remaining bivariate records. The source Eq.4.10 only has quadratic-log upper bound. The source also notes that even the logarithmic upper bound would establish a sharper comparison with the variance of records in neither coordinate. We prove the specified sharp order, positive asymptotic coefficient and joint Gaussian convergence; the all-coordinate-free variance equivalence follows.

We use the general marked fluctuation theorem proved in the concurrent companion the frozen proof manuscript (29337B SHA256 4cbf9565ae1cbc86e49e6e87812ff900ba1987fcddfc6c0d8f745f39c80f1c8f), specifically its elementary finite-range independent-block CLT and covariance principle, and its guarded independent-input resampling method, with independent strip geometry established below. Classical one-coordinate record count mean, variance, and unmarked normality are prior. Fill §3.4–3.5, Lemmas3.7–3.8, already give finite-n single-observation one-coordinate probabilities B_k in the bivariate setting; their marginal limit is not our novelty claim. The main new claim concerns joint sample fluctuations from one indefinitely continued observation sequence.

Let observations be iid in \(\mathbb R^d\), \(d\ge2\) fixed, with independent continuous coordinate laws. As before coordinatewise CDF transforms permit taking them uniform on the unit cube, record-small direction, no ties. Fix a distinguished coordinate, say first. Let \(K_i\) be the number of prior surviving Pareto records killed by observation i, if a Pareto record. A first-coordinate record is necessarily a Pareto record. For bounded \(f:\mathbb N_0\to\mathbb R\) define \(T_n(f)\) to be the sum of f(K_i) over first-coordinate record setters among observations 1,...,n, *excluding* any observation that also sets a record in another coordinate.

**Theorem.** There is a finite positive definite bilinear form \(\Lambda_d\) on bounded real functions on \(\mathbb N_0\), given by the absolutely convergent stationary strip covariance series (5) below, such that for every finite bounded-score family
\[
\frac{\operatorname{Cov}(T_n(f_i),T_n(f_j))}{\log n}\to \Lambda_d(f_i,f_j),\qquad
\frac{(T_n(f_i)-ET_n(f_i))_i}{\sqrt{\log n}}\Rightarrow
N(0,(\Lambda_d(f_i,f_j))).
\tag{1}
\]
The matrix is positive definite for every finite linearly independent family, including finite distinct mark indicators and the constant function if adjoined. The same theorem and constants hold for the version retaining records in first coordinate even when also in another coordinate. In particular every fixed k≥0 has \(\operatorname{Var}R^{(1)}_{n,k}\sim\Lambda_2(e_k,e_k)\log n\), \(e_k(j)=1_{j=k}\), with strictly positive coefficient. This answers Remark4.10(b), including k=0. No assertion of joint fluctuation independence between different distinguished coordinates is made.

## 2. Full strip and stationary Palm marks

Write a point as \((t,x,y)\in(0,\infty)^2\times(0,1)^{d-1}\), where t is arrival time, x the distinguished coordinate and y the other coordinates. Take homogeneous intensity \(dt\,dx\,dy\) Poisson process on this domain, with x unbounded. A full x-record is a point with no earlier point of smaller x (regardless of y). Its Pareto killed mark K is defined using prior full-strip minima. Every such test concerns finite time and bounded x boxes when testing individual points, so measurable by countable exhaustion. Diffuseness excludes ties. A point with x<1 is an x-record in the actual restriction exactly if a full x-record; any possible earlier x-dominator stays in the restricted strip. Likewise prior minima inside x<1 unchanged by restriction; true K is full K minus killed points with x'>1.

Set \(u=-\log x,\ a=tx,\ w=\log a\). Then the transformation gives intensity \(du\,da\,dy\) since \(x=e^{-u},t=a e^u\), and translation in u scales x and t reciprocally, preserving the strip measure, all comparisons and K. The full x-record intensity is \(e^{-a}du\,da\,dy\), by Mecke (void region earlier times and x'<x has volume a). Under its intensity-normalized mark law, A=a is standard exponential and Y=y independent uniform. The previous spatial process has rate t on x'>x with no prior smaller x. With \(z=x'/x\), it is rate a on \((1,\infty)\times(0,1)^{d-1}\). The candidate prior point (z,y') is killed if y'>y coordinatewise and minimal before t. Its dominator volume in these coordinates is \((z-1)\prod y'_j\). Thus the conditional Mecke density is \(a e^{-a(z-1)\prod y'_j}\,dz\,dy'\); integrate over A and Y to obtain for killed points with z>H≥1 the mean per unit record-center u,
\[
\int_{(0,1)^{d-1}}\int_H^\infty
\frac{\prod y'_j}{(1+(z-1)\prod y'_j)^2}\,dz\,dy'
=\int_{(0,1)^{d-1}}\frac{dy'}{1+(H-1)\prod y'_j}.
\tag{2}
\]
In particular for H=1 the mean is 1, giving almost sure finite mark at all record centers by Mecke. For H=e^R, R≥1, the right side is \(O_d((1+R)^{d-1}e^{-R})\). Indeed let \(V=-\sum\log y'_j\sim\operatorname{Gamma}(d-1,1)\) under uniform integration; split V≤R and V>R. In the first part the integrand is ≤\(2e^{V-R}\), giving \(O(e^{-R}R^{d-1})\) since density \(e^{-V}V^{d-2}/(d-2)!\); second part bounded by the gamma tail \(O(e^{-R}(1+R)^{d-2})\).

For context in d=2 this strip Palm mark has shifted geometric law \(2^{-(k+1)}\). Conditional A,Y, scan the previous points in increasing z order: their y' marks are iid uniform (homogeneous rate-a PPP along z), and the minima are precisely successive one-dimensional y' record lows. Their negative log values are the arrival times of a rate-one Poisson process, by independence of successive uniform multiplicative ratios (conditional uniform next lower observation and residual iid future). K counts those below level \(-\log Y\) in log size, that is Poisson of mean \(-\log Y\). Mixing the independent Exp(1) level gives the geometric law. This agrees with the bivariate source marginal formulas and is not required for fluctuation proof. In any d the same Palm law may be described as the count of (d−1)-coordinate record setters among an iid infinite y' sequence that lie strictly above independent Y in all coordinates. The finite mean is already established exactly by (2).

## 3. Exponential strip stabilization

Fix R≥1. A local x-record test at center u inspects only Poisson points with u'∈[u-R,u+R], keeping all a,y. Only earlier points with u'∈[u,u+R] can disqualify; their intensity is \(a q_R\), \(q_R=1-e^{-R}\). Thus intensity of local-but-not-full centers is \(q_R^{-1}-1=O(e^{-R})\). Candidate killed points considered by the local mark have \(1<z\le e^R\), all y, prior time, and local prior minimum tested in that same u window. At a full x-record, no earlier point has x'<x, and every possible dominator of a candidate of x-coordinate xz has x'∈[x,xz]. This interval lies entirely in the local window. Therefore each candidate's true prior minimum status is exactly its local one at a genuine x-record; no false-minimum correction is needed. Only omitted far candidates can change its mark. Same for true restricted-strip mark if candidate further required x'<1; its possible dominators stay inside that strip. By (2) expected number of erroneous centers per unit interval is \(O_d((1+R)^{d-1}e^{-R})\), uniformly over deterministic center cuts and location. The argument is an error-count bound, not independence of the marks.

For r specified center points in any unit u-cell, simultaneous local-record void set has intensity at least \(q_R\max_i a_i\) and their own mutual disqualification can only decrease probability. Multivariate Mecke yields rth factorial-moment bound
\[
\int_{(0,\infty)^r}e^{-q_R\max a_i}\prod da_i=r!q_R^{-r}\le r!q_1^{-r}.
\tag{3}
\]
The y integrations are one. All fixed ordinary moments uniformly bounded for full/local cell record counts, also when restricted by arbitrary deterministic center cuts. For bounded score f, local score sum \(Y^{[R]}\) and full/true score sum Y on any unit cell have error supported on at least one erroneous center, and absolute error at most \(\|f\|_\infty\) times full-plus-local record count. Fourth moments and Cauchy–Schwarz imply
\[
\|Y-Y^{[R]}\|_2\le C e^{-cR}
\tag{4}
\]
after absorbing polynomial factor into reduced c>0. Local sums on disjoint enlarged u intervals independent by Poisson restriction (whole a-axis permitted, sigma-finite). Let \(Y_j(f)\) be full-strip score sum of x-records with u∈[j,j+1). Stationary under integer shift. Choosing R proportional to distance between cells in (4) yields exponential covariance bound \( |\operatorname{Cov}(Y_i(f),Y_j(g))|\le C e^{-c'|i-j|}\) with constants only dimension and sup norms; same for deterministic masks and true marks. Set
\[
\Lambda_d(f,g)=\sum_{j\in\mathbb Z}\operatorname{Cov}(Y_0(f),Y_j(g)).
\tag{5}
\]
Absolute convergence and symmetry follow. Variance/covariance of full-strip sums in [0,L] divided by L tends to (5) by complete-cell shift counts (L−|j|)_+/L→1, uniform summable domination, and the single partial cell bounded L². Nonnegative semidefiniteness follows.

For completeness the independent-block CLT in the one-dimensional spatial case is direct. Set R=A log L with A large so total L² error of all O(L) cells by (4) is o(√L), also after centering. The local field dependence range at most 2R+2, unit-cell fourth moments uniformly bounded. Retain integer blocks of side \(b=\lfloor L^\eta\rfloor\), fixed \(0<\eta<1/3\), spaced by gaps ≥4R+4. Discarded cells O(LR/b+b) have centered local variance O((R+1)(LR/b+b))=o(L). Retained centered block sums independent, each fourth moment O(b^4) by L⁴ triangle inequality. Sum of fourth moments O(L b^3)=o(L²). If limit variance is positive, total retained variance asymptotic to LΛ by the preceding full-strip limit and centered o(√L) errors; Lyapunov gives Gaussian. If zero, full centered normalized score converges zero in L². Cramér–Wold for finite bounded scores. Strict positivity established later.

## 4. True calendar boundary and discrete observations

Actual Poissonized observation process restricts x<1, hence u>0 and time ≤e^L means u+w≤L. Compare with full-strip [0,L]. First truncate center |w|≤B=A1 log L. Mean discarded count in the true calendar region bounded by
\[
\int_{|w|>B} e^w e^{-e^w}(L-w)_+dw=O((1+L+B)e^{-B}).
\]
Comparable full-strip bound O(Le^{-B}). Whole true calendar count has factorial moments of fixed integer r bounded by C_r(1+L)^r by multivariate Mecke: union void intensity≥max a_i, \(e^{-\max a_i}\le\prod e^{-a_i/r}\), each u-length \((L-\log a_i)_+\) integrates against \(e^{-a_i/r}\,da_i\) with bound O(1+L). Thus fourth moment O((1+L)^4), also for full [0,L]. Rare discarded event Markov and Cauchy–Schwarz make total score loss L² o(√L), choosing A1 sufficiently large. Approximate both by radius R=A2 log L on O(L+B) cells, with (4) errors o(√L).

Outside u<R and |u−L|≤B, the local truncated scores of the true and full sums are exactly equal whenever present: if u≥R then any candidate xz≤e^{-u+R}≤1, and truncation ensures inclusion by either time rule precisely for u<L−B, exclusion for u>L+B. Therefore their difference, centered, is supported on O(B+R+1) cells; variance bounded by O((R+1)(B+R+1))=o(L) via local finite dependence and moments. This compares centered sums only, not discarding possible boundary bias. Covariance and CLT thus transfer to actual calendar counts, centered by their true means. The same approximation with uncentered expectation per-cell error establishes mean asymptotic \(L\,E_{\rm strip}f(K)+o(L)\): tails vanish, local boundary mean O(B+R+1), and stationary intensity-one mark mean inside [0,L].

Rate-one actual PPP arrival times τ_n have deviations outside n±n^{3/4} with probability O(e^{-c n^{1/2}}); bad event L² error negligible bounding by n+Poisson(n) and fourth moments. Inside that deterministic interval, probability any x-record at most O(n^{-1/4}), because the record center time density \(\int_0^1 e^{-tx}dx\le1/t\). On good event use total record count before n+n^{3/4}, fourth moment O(log^4 n) above, and Cauchy–Schwarz to get L² error o(1). No independence between τ_n and marks. Thus discrete first-coordinate score covariance, CLT and mean hold with log n scaling.

## 5. Guarded positivity in the strip

We prove positive variance order for every nonzero bounded f. This is the one-dimensional-strip analogue of the companion's multi-dimensional guarded resampling, but the required events differ.

Fix j,l≥0 and choose a finite record configuration inside (0,M]×(0,1)^{d-1} in space, times in (0,T], M>4, T=4. A guard g arrives first with x∈(3,3.5) and all other coordinates in (.05,.1). Then j+l points A_1,...,A_{j+l} arrive at distinct times in (1,2), with strictly decreasing x in (1,2), and with strictly increasing first y-coordinate. Choose the first l A points with first y∈(.3,.4), the last j with first y∈(.6,.7). All remaining y coordinates, if any, in (.7,.8). Strict x/time and y comparisons robust in tiny open boxes; groups may be empty. Thus all A are x-records and form a Pareto antichain (x decreases, first y increases). Optional point p arrives at time in (2,2.5), x∈(.6,.7), first y∈(.45,.55), all other y∈(.4,.5). It is an x-record and kills the last j A points, not the first l. Point q at time in (3,3.5), x∈(.2,.3) and all y∈(.2,.25), is an x-record, dominates every A and p, and kills all residual A plus p if present. None of A,p,q dominates guard g, since guard has smaller y in every coordinate, and guard cannot dominate these points because its x greater. None of their y comparisons with a nonexistent remaining coordinate is required when d=2.

Impose event that cylinder \(Z=(0,T]\times(0,M]\times(0,1)^{d-1}\) has exactly one point in each tiny guard/A/q box, zero or one in optional p box, and none elsewhere. It has positive probability. All points outside x>M cannot disqualify x-record status of these gadget points or dominate any of them, and any outside point which might be killed by A,p,q is already strictly dominated by guard g at its time (its x>M and y greater than corresponding gadget y, hence greater than guard y). This is true regardless of when that outside point arrived. Thus before gadget stages the frontier outside the box cannot contribute extra killed points. During p-to-q differences, outside points are incapable of being x-records, because at least one prior guard (or A/p) has smaller x. They cannot alter minimum status of any gadget point, and outside minima that optional p might remove are already guard-dominated. The two histories coincide before p; after q they have identical Pareto minimum frontiers and identical running x-minimum because all differing points dominated by q. Consequently all later x-record contributions equal, for every outside history, and the total bounded score difference from inserting p is exactly
\[
\Delta_{j,l}=f(j)+f(l+1)-f(j+l).
\tag{6}
\]
This also explains why the guard itself need not have any prescribed kill mark: it precedes all changes.

Reciprocally scale x by e^{-u_0} and t by e^{u_0}, retaining y, preserving intensity and all comparisons. For Ω(L) centers u_0 in a fixed spaced sublattice inside \(\log M+1<u_0<L-\log T-1\), gadgets lie in actual domain x<1 and q precedes e^L. Optional boxes have bounded u-offset and w bounded in a fixed interval independent of center. A scaled Z has \(u-u_0\ge-\log M\) and \(u-u_0\le\log T-w\). At any optional box w bounded, this bounds its distance in u from u_0; sufficiently large fixed spacing ensures no other optional box meets Z. Thus all optional boxes disjoint and no other optional intersects any chosen guard cylinder, although cylinders themselves may overlap.

Condition on actual Poisson process outside all optional boxes. For center i, goodness G_i (prescribed single points and no others in Z_i except optional box) is measurable on this outside configuration, with fixed probability p_G>0 by reciprocal scale invariance. Given outside, optional Poisson configurations U_i are independent. For each good center, changing U_i from empty to exactly one point anywhere in its prescribed box changes the whole actual calendar score F by constant Δ, for all other optional configurations. Probabilities of these two events p_0,p_1>0 fixed. Conditional expectation single-input projection \(E[F\mid U_i,\mathrm{outside}]\) has conditional variance at least \(p_0p_1\Delta^2\) on G_i (use conditional mean values on the two events and independent-copy squared-difference identity). Centered single-input projections are orthogonal given outside because U_i independent; their squared norms sum at most conditional variance of F. Taking expectation yields
\[
\operatorname{Var}F\ge cL p_Gp_0p_1\Delta^2 .
\tag{7}
\]
No independence of good events needed. If all Δ_{j,l}=0, l=0 gives f(1)=0, j=0 gives f(l+1)=f(l)−f(0), hence f(l)=(1−l)f(0); boundedness forces f=0. Thus any nonzero bounded f has some finite j,l making (7) positive. By already proved limiting variance (5), Λ_d(f,f)>0. This establishes nondegenerate joint Gaussian for linearly independent bounded families.

## 6. Exactly one coordinate and source consequences

So far F and its de-Poissonized score include first-coordinate records that also set another-coordinate record. The number of such doubly qualified observations is bounded by the sum over h=2,...,d of joint first/h coordinate record counts. The independent coordinate sequences have independent one-dimensional record-indicator processes with probabilities 1/i, by the classical independence of sequential ranks. For each pair the product indicators are independent over i with success probabilities i^{-2}, so summed count has all fixed moments uniformly bounded (factorial moments ≤(Σ i^-2)^r). The finite sum over h also has bounded L². Removing these observations changes bounded score by O_{L²}(1); their centered difference is negligible after √log n normalization. Thus both versions have exactly (1) and same positive coefficients and means.

For d=2, score e_k gives the precise source R^{(1)}_{n,k} and variance \(\sim\Lambda_2(e_k,e_k)\log n>0\). By symmetry same second-component variance. The double-coordinate marked count has bounded L² as just shown. Let full marked count R_{n,k} and its neither-coordinate counterpart R^{(0)}_{n,k}. Their difference now has centered L² norm O(√log n) by this theorem and the double count bound, giving
\[
|\sqrt{\operatorname{Var}R_{n,k}}-\sqrt{\operatorname{Var}R^{(0)}_{n,k}}|
=O(\sqrt{\log n}).
\]
With the companion's positive quadratic-log variance asymptotic, they therefore have the same leading coefficient; finite-dimensional joint normality after log n scaling transfers to neither-coordinate counts by centered L² difference. This establishes also the sharper comparison mentioned in Remark4.10(b), not merely Conj4.9's order bound.

No closed-form individual Λ coefficients, cross-coordinate joint independence, growing dimension, arbitrary dependent-coordinate distributions or centered unbounded scores claimed. Current focused exact source, variance conjecture and title searches found the original statement, no exact later matching result. Exact source ID repo query checked during same program. Priority provisional.