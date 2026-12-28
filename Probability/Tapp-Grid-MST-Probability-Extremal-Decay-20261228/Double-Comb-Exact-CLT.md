# Exact Gaussian passing-time log fluctuations and explicit variance for the Tapp Conjecture11.3 counterexample

Two independent mathematical/source audits passed; external review and historical priority remain provisional. Base negative theorem, exact24772 B Tapp-MinimumSpanningTreeDistribution-Conjecture113-Exact-Negative-FiniteNonzero-ScaledPassingTimeLogVariance-DoubleCombTrunks-OrthogonalProjection-EfronStein-Review-20261229.md, already proves the full negative result with finite positive variance along an admissible subsequence. The present companion closes the exact variance limit along every construction index t and proves an actual Gaussian CLT. This shows that the Gaussian limit posited by the author's heuristic can hold in a counterexample: the error is applying that limit to exponentially tilted expectations at diverging arguments, not simply a lack of Gaussian CLT. This is no additional named conjecture count. External priority provisional and two independent audits required.

## 1. Statement and construction

Same source Tapp arXiv:2401.17947v3 https://arxiv.org/html/2401.17947v3 , Definition9.1 and Conjecture11.3. Let t run over all sufficiently large positive integers. Set side of each local block L=t^4, number of blocks per side s=t^3, number of blocks k=s²=t^6=L^{3/2}, outer grid side n=sL=t^7, vertices V=n²=kL²=t^{14}, branches M=V−1. Change only the number of blocks in the previous double-comb tree: top row trunk length L−1, left spine column1 with odd core rows attached, right spine column L with even core rows attached, all core rows y=2,...,L using horizontal edges inside columns2,...,L−1. Connect the blocks by an arbitrary quotient spanning tree as before. Core chords are vertical edges between adjacent core rows and within core columns. Their paths all contain the full corresponding trunk and length p in [L−1,5L]. Exactly (L−2)² core chords per block. Noncore chords S=O(M/L): total grid chords N=(n−1)²; subtract k(L−2)² and use n=sL. Anomalous degree vertices O(kL)=o(V), bounded-length chords all noncore, average chord path length O(L+M/L)=o(V), overlap fraction O(1/k+1/L)→0, exactly as in the base proof. Thus all original source assumptions and true Q=1/4, f(x)=1+x still apply (antecedent Hall-triangular proof credited). This is a family for all t (an infinite sequence of actual side lengths, permitted by source footnote1); no subsequence choice.

Write X=log A(T)=M^−1 sum_{i=1}^M log(P_i/M), with P_i=i+number of chords whose fundamental tree path meets first i branches in a uniform permutation. As in the base proof generate this permutation by independent Uniform[0,1] auxiliary marks U_e on branches, then order them increasingly. We prove
       M Var(X) -> v,       sqrt(M)(X−EX) => N(0,v),        (1)
where 0<v<infinity is explicitly given below. Equivalently n² Var(X)→v and n(X−EX) converges to this Gaussian.

Let T be exponential of rate1, and let Π_1, Π_2 be two independent unit-intensity Poisson point processes on [0,1]×[0,infinity), all independent of T. At u>=0 let S_j(u) be the first spatial coordinate among points (x,w) in Π_j with w<=u, or 1 if none. Define
 R(u)=e^(−u) 1_{T>u} min(S_1(u),S_2(u)),
 μ(u)=E R(u)=e^(−2u)(1−e^(−2u))/(2u) (u>0), μ(0)=1.
Then
 v = Var[ int_0^infinity (R(u)−μ(u))/(1−μ(u)) du ].        (2)
The random integral converges in L² and defines a finite positive variance; no elementary closed form claimed. The conjecture predicts Q=e^(v/2)/4, contradiction to Q=1/4.

## 2. Reusable base estimates and notation

Denote core chord count N0=k(L−2)² and a=N0/M→1. Resampling one branch mark moves e between insertion positions J<=J' in a fixed other-label order beta. For affected indices J<=i<J' the earlier permutation prefix is first i−1 branches of later permutation plus e; elsewhere unchanged. Write A_i,B_i for gained/lost chord discoveries. A gained chord contains e and its earliest other-branch rank R_c in beta exceeds i. A lost chord has exactly one old path branch in prefix, the displaced i-th branch, so its earliest old path rank is i; each chord can be lost at most once. Aggregate negative log difference over any contiguous subinterval of affected indices telescopes, since P_i^lo>=P_{i−1}^hi+1 and P_i^hi<=2M. In particular negative part for interval starting at index h>=J is bounded by M^−1 log[(2M+1)/h], always <=M^−1 log[(2M+1)/J].

The minimum insertion rank J is independent of beta (ordered values and label order independent), P(J=j)<=2/M. For any chord containing e with p path branches, R_c earliest rank among p−1 others satisfies P(R_c>=r)<=exp[−(p−1)(r−1)/(M−1)], E R_c^q<=C_q(M/p)^q. These are sampling without replacement, p>=3. J independent of R_c.

Let i0=ceil(A0 L log M) with sufficiently large absolute A0. Joint good event for both old and resampled permutations:
 P_i>=c min(Li,M) for all i>=i0,                         (3)
fails with probability <=2M^−10 uniformly in e. Reprove: for fixed i use threshold i/(2M). The number of marks below threshold exceeds i with probability exp(−ci); independently across blocks the count whose trunk is activated has mean at least c min(i/L,k). With probability 1−exp(−c min(i/L,k)) at least half mean activate, and each such block discovers all (L−2)² core chords. Union over i>=i0, using k>>log M. Both permutations marginal uniform, independence between them not needed.

Bad event crudely bounded by log(2M) in absolute change; aggregate squared resampling norm negligible. Indices below i0 contribute at most (i0/M)log(2M/J)1_{J<=i0} to positive change. Squared expectation <=C i0³ log²M/M³ per e; aggregate square multiplied by M is O(L log^5 M/k)=o(1).

For i>=i0 use positive log difference <=A_i/P_i^hi, and (3) gives individual chord upper contribution C W_{e,c}, where W_{e,c}=(1/M)sum_{i=J}^{R_c−1}1/min(Li,M). Base proof gives
 ||W_{e,c}||_2 <= (C/M)[1/(L sqrt(p))+1/p^{3/2}].         (4)
Indeed 1/min(Li,M)<=1/(Li)+1/M; conditional on R_c=r, harmonic sum squared averaged over J<=r is <=(C/M)sum_{j=1}^{r−1}(1+log(r/j))²<=Cr/M. Also E[R_c²1_{J<R_c}]<=2 E[R_c³]/M. This proves (4).

Define aggregate norm of a family Y_e by ||Y||_agg=(sum_e E|Y_e|²)^{1/2}; use Minkowski over groups. Noncore gain contribution bounded in aggregate by
   O(1/L²)+O(sqrt(log L/(M L))) = o(M^−1/2),              (5)
since sqrt(M)/L²≈sqrt(k)/L=L^−1/4→0. For noncore p>=L/2 their count S_long=O(M/L), and Cauchy sum_e(sum_{c:e∈P_c}p^-1/2)^2<=S_long²; multiply C/(M²L²) to get O(L^−4) squared aggregate. For p<L/2 group dyadic r<=p<2r; any branch is in O(r²) such chord paths because a chord endpoint is within lattice distance2r, and total incidences ≤2r S_r, hence sum of squared local counts O(r³ S_r). (4) gives aggregate O(sqrt(S_r)/M) per group, summing ≤C sqrt(log L/(M L)). This is valid for any rank subwindow as well as the full sum, since all gain bounds nonnegative.

## 3. Uniform variance truncation of early and late rank windows

For fixed 0<δ<1 and K>=2 define u_i=iL/M. Split X into three sums X_early, X_mid, X_late over u_i<δ, δ<=u_i<=K, u_i>K, each divided by M. Prove
 limsup_{t→∞} M Var(X_early) <= C δ,
 limsup_{t→∞} M Var(X_late) <= C(1+K³)e^(−cK).          (6)
These concern centered sums; their means may not be small. Efron–Stein applied separately, same resampling coupling. Bad denominator event and i<i0 positive terms negligible by Section2; noncore gains negligible by (5).

Early negative change: affected indices in this window contiguous starting at J if nonempty. Telescoping bounds magnitude <=log(2M+1)/M * 1_{J<=δ M/L}. Its squared contribution to M times Efron–Stein is O(δ log² M/L)=o(1) by P(J<=δ M/L)<=2δ/L. For core positive gains in this window and i>=i0, min(Li,M)=Li. Put h=ceil(δ M/L), upper bound harmonic sum with upper index min(R_c−1,h) instead. Conditional rank sum estimate used for (4), now bounded by Ch/M, gives
 ||W_early||_2 <= C sqrt(h/M)/(ML) <= C sqrt(δ+L/M)/(M L^{3/2}).
Core incidence counts a_e<=L², sum_e a_e=O(M L), so sum_e a_e²=O(M L³). Aggregate squared norm early core gains <=C(δ+L/M)/M. Multiplying by M yields first (6).

Late negative change: both denominators >=cM on good event, so individual loss log magnitude <=C B_i/M. Each chord lost at most once only if its earliest late-permutation rank >=h=floor(K M/L). For core p>=L−1 under uniform permutation this probability <=exp(−cK), large L fixed K. The later of old/new permutations is not marginally uniform after choosing the order, but the number of such chords in it is bounded by sum of counts over both marginally uniform permutations. For noncore at most S. Thus expected potentially lost count <=C M(e^−cK+1/L) and its squared expectation <=C M²(e^−cK+1/L) by count<=CM. After normalization by M the squared L² bound per e is <=C(e^−cK+1/L)/M², yielding the exponential term after aggregate square and multiplication by M.

Late core gains: min(Li,M)=M and affected i>h. Their W_late<=R_c/M² *1_{J<R_c,R_c>h}. E[R_c²1_{J<R_c,R_c>h}]<=2 E[R_c³1_{R_c>h}]/M. With p>=L−1 the exponential rank tail gives E[R_c³1_{R_c>h}]<=C(M/L)^3(1+K³)e^−cK by integrating tail and including h³P(R_c>h). Thus ||W_late||_2 <= C/(M L^{3/2}) sqrt[(1+K³)e^−cK]; aggregate core square <=C(1+K³)e^−cK /M from same incidence counts. Minkowski/Efron–Stein proves second (6).

## 4. Compact rank window reduces to independent block discovery functions

For block b and scaled mark time u∈[0,L], define 
 R_{b,L}(u) = (L−2)^−2 sum_{core chords c in b} 1_{all branch marks on P_c exceed u/L}.
These are functions [0,1]-valued, nonincreasing, independent and identically distributed over b. Their average denoted ar R_{k,L}(u), extended by 1 for u<0 and 0 for u>L. At scaled rank u_i=iL/M, set t_i=L U_{(i)}, U_(i) i-th smallest mark of all branches. All marks distinct a.s. Then exact
 P_i/M = u_i/L + a(1−ar R_{k,L}(t_i)) + E_i/M,
where E_i is discovered noncore chord count, 0<=E_i<=S=O(M/L). For fixed δ,K above put
 J_{δ,K}=(1/L) int_δ^K log[u/L + a(1−ar R_{k,L}(u))] du.
Claim
          sqrt(M) ||X_mid−J_{δ,K}||_2 ->0.                (7)
This treats actual empirical rank time, not an independent fictitious time.

Good denominator: at scaled time δ/2, independent trunk minima activate each block with probability 1−(1−δ/(2L))^{L−1}>=cδ. With probability >=1−exp(−c_δ k), ≥c_δ k blocks activate. Thus 1−ar R(u)>=c_δ>0 all u>=δ/2. The rank-time displacement D=max_{i:δ<=u_i<=K}|t_i−u_i| obeys
 E D² <= C_K L/M + o(L/M),                                 (8)
P(D>δ/2)<=2M exp(−c_{δ,K} M/L) for large L.

To prove (8), N_M(w)=number of marks <=w. The process (N_M(w)−Mw)/(1−w) is a square-integrable martingale for w<1 in filtration revealing marks up to w: each unrevealed mark conditionally uniform on (w,1), verifying conditional expectation directly. Its variance at w=2K/L is Mw/(1−w); Doob L² gives E sup_{w<=2K/L}|N_M(w)−Mw|²<=C_K M/L. On N_M(2K/L)>=K M/L, all selected rank points lie in interval and N_M(U_(i))=i. Then D<=(L/M) sup_{w<=2K/L}|N_M(w)−Mw|. Complement probability exp(−c_K M/L) by binomial Chernoff, D<=L+K; proves (8). Stronger tail for D>δ/2 by union over at most M indices: if order statistic differs by δ/(2L) from target i/M within [δ/L,K/L], binomial count at (u_i±δ/2)/L deviates from mean by δ M/(2L), and Chernoff gives exp(−c_{δ,K} M/L). Both thresholds positive and <1 for large L.

On intersection of good denominator and D<=δ/2, all time arguments >=δ/2 and logarithm uniformly Lipschitz (a→1). Removing E_i/M changes each log <=C_δ/L, hence whole normalized sum over O(KM/L) indices by O_{δ,K}(L^−2). Multiplied sqrt(M)≈sqrt(k)L tends to zero as sqrt(k)/L=L^−1/4.

Substitute u_i for t_i. Monotonicity gives
 (L/M) sum_{i:δ<=u_i<=K} |ar R(t_i)−ar R(u_i)|
 <= (L/M) sum_i [ar R(u_i−D)−ar R(u_i+D)]
 <=2D+O(L/M).
Last deterministic bound by rounding D up to mesh L/M, extending the monotone function constantly left/right, and telescoping over whole rank mesh (total variation ≤1). So error in X_mid O_δ((D+L/M)/L). By (8) its L² norm times sqrt(M) O_δ(L^-1/2)+o(1).

Finally u↦log[u/L+a(1−ar R(u))] is nondecreasing on [δ,K], bounded on good event. Its Riemann error ≤C_δ mesh L/M (both incomplete endpoint intervals handled), so dividing by L and multiplying sqrt(M) tends to zero. On bad events X_mid, intermediate expressions and J each bounded deterministically by C_{δ,K} log(M+L)/L in absolute value since rank indices u_i>=δ, continuous denominators include u/L>=δ/L, maxima ≤2, and indices O(KM/L). Bad probabilities exp(−c_δ k)+2M exp(−c_{delta,K}M/L) dominate M and log². Thus (7) holds unconditionally.

## 5. Independent block CLT on compact windows

Let μ_L(u)=E R_{b,L}(u). For u∈[δ,K], μ_L(u)<=(1−u/L)^{L−1}<=exp(−u/2), so d_L(u)=u/L+a(1−μ_L(u)) uniformly bounded below c_δ. On good denominator event, Taylor:
 log[u/L+a(1−ar R)] = log d_L − a(ar R−μ_L)/d_L + O_δ((ar R−μ_L)^2).
Uniform fourth moment of centered mean of independent bounded block variables O(k^−2) (expand fourth power, only repeated indices contribute). By Cauchy under integration L² norm of integrated squared error O_{δ,K}(1/k). Bad denominator event exponential even scaled sqrt(k). Thus (7), centering and sqrt(M)/L~sqrt(k) give
 sqrt(M)(X_mid−EX_mid) = − k^−1/2 sum_{b=1}^k Z_{b,L} + o_{L²}(1),    (9)
where Z_{b,L}=int_δ^K [a(R_{b,L}(u)−μ_L(u))/d_L(u)]du. These are iid within L, centered, uniformly bounded for fixed δ,K; the scaling difference sqrt(M)/(L sqrt k)→1 harmless because normalized linear variance bounded.

Show Var(Z_{b,L})→v_{δ,K}=Var[int_δ^K (R−μ)/(1−μ)du], using exact process limit next. Then triangular iid CLT (Lindeberg from uniform boundedness and k→infinity, degenerate limit variance zero gives convergence to zero) proves via (9) both Gaussian distributional and normalized second moment convergence on this window.

## 6. Exact local block process limit

A core chord between adjacent rows y,y+1 and column x has horizontal portions lengths x−1 and L−x summing exactly L−1 independent of row parity or x. They are in different rows with distinct marks. Its vertical spine portions ascend from row depths to top using opposite spines, respectively y−1 and y edges; trunk length L−1. Hence p_c=2L+2y−3, confirming bounds.

At time u condition on all trunk/spine marks. Each core chord's undiscovery indicator is trunk inactive × both corresponding spine prefixes inactive × horizontal portions inactive. Let D_y(u) be average over x=2,...,L−1 of horizontal-only indicators in adjacent pair y,y+1. These variables lie [0,1], conditionally 1-dependent in y (nonadjacent pairs use disjoint rows), and E[D_y(u)|trunk,spines]=(1−u/L)^{L−1} for u<L. Multiplying by deterministic conditioned spine mask in {0,1}, normalized average over y=2,...,L−1 has conditional variance <=C/L, since only O(L) covariance pairs nonzero, each bounded by one. Include trunk inactivity factor ≤1. Therefore ||R_{b,L}(u)−widetilde R_{b,L}(u)||_2<=C L^−1/2, where widetilde R is (1−u/L)^{L−1} times trunk inactivity and fraction of row pairs with both required spine prefixes inactive.

Define T_L=L min_{e in trunk}U_e=>Exp1. In each spine index vertical edge between rows r,r+1 by r=1,...,L−1. Define S_{j,L}(u)=min r/L over edges with L U_e<=u, default1. Inactivity prefix requires no such index <=y or <=y−1 depending on parity. Fraction of y's satisfying both differs from min(S_{1,L},S_{2,L}) by O(1/L) uniformly: parity changes each cutoff by at most one row, grid counting and omission of endpoints change numerator by a bounded integer, and denominator L−2 vs L by O(1/L). Thus widetilde R differs by O(1/L) from
 (1−u/L)^{L−1} 1_{T_L>u} min(S_{1,L}(u),S_{2,L}(u)).

Spine point measure sum_{r=1}^{L−1} delta_{(r/L,L U_r)} converges to unit-intensity PPP on [0,1]×[0,infinity) on bounded second-coordinate windows. For nonnegative continuous φ supported in [0,1]×[0,K], its independent-edge Laplace functional for L>K is product_{r=1}^{L−1}[1−(1/L)int_0^K(1−e^−φ(r/L,w))dw]. Log expansion error O(1/L) and Riemann sum give exp(−int_0^1 int_0^K(1−e^−φ(x,w))dw dx), the PPP functional. Two spines and trunk independent, giving joint convergence. At any fixed finite list u>0 spatial-first point functionals and trunk indicator are continuous a.s. in this convergence on a larger bounded window (no PPP points on fixed time boundaries, no ties, default1 if empty; continuous T). Also (1−u/L)^{L−1}→e^−u. Conditional variance comparison above then proves finite-dimensional distribution convergence of R_{b,L}(u)→R(u)=e^−u 1_{T>u} min(S1,S2). Bounded [0,1] variables give first and pairwise joint second moment convergence. Mean follows from P(T>u)=e^−u and independent P(S_j(u)>x)=e^−ux for 0<=x<1, so E min(S1,S2)=int_0^1 e^−2ux dx=(1−e^−2u)/(2u). Thus μ_L(u)→μ(u).

Var(Z_{b,L}) is double integral of covariance R_{b,L}(u),R_{b,L}(w) multiplied by a²/[d_L(u)d_L(w)]. Factors bounded depending on δ, all covariances bounded, pointwise convergence by moment convergence; d_L(u)→1−μ(u), a→1. Dominated convergence on compact rectangle proves Var(Z_{b,L})→v_{δ,K}. Section5 is complete.

## 7. Removing truncations and explicit positive variance

Near zero μ(u)=1−3u+O(u²), so 1−μ(u)>=c u. Since R∈[0,1], Var R<=E(1−R)^2<=1−μ(u)=O(u). Therefore ||(R−μ)/(1−μ)||_2<=C u^-1/2. For large u, R<=e^−u and μ<=e^−u, giving norm O(e^−u). Thus centered random integral (2) converges absolutely in Bochner L² (also absolute a.s. by Fubini bound of expected absolute integral), and v_{δ,K}→finite v as δ↓0,K↑infinity.

Positivity: condition on T independent of spines. Set m(u)=(1−e^−2u)/(2u). Conditional mean of integral is
 g(T)=int_0^infinity [e^−u m(u)(1_{T>u}−e^−u)/(1−μ(u))]du.
Exchange justified by L² integrable norm; formula finite for deterministic T>0 (near zero cancellation 1−e^−u=O(u) before T). For t2>t1>0,
 g(t2)−g(t1)=int_{t1}^{t2}e^−u m(u)/(1−μ(u))du>0.
Since Exp T nondegenerate continuous, Var(g(T))>0 and finite; v>=Var(g(T))>0.

Let Y_t=sqrt(M)(X−EX), Y_{t,δ,K}=sqrt(M)(X_mid−EX_mid). From (6), Minkowski gives
 limsup_t ||Y_t−Y_{t,δ,K}||_2 <= C sqrt δ + C sqrt(1+K³)e^−cK/2.
Fixed δ,K: Section5 gives distribution N(0,v_{δ,K}) and second moments→v_{δ,K}. Let δ→0,K→infinity; v_{δ,K}→v, displayed L² error tends to zero. Converging-together argument for characteristic functions (difference bounded by |ξ| times L¹ error) yields Y_t=>N(0,v). Norm comparison | ||Y_t||_2−||Y_{t,δ,K}||_2 |<=||Y_t−Y_{t,δ,K}||_2 yields E Y_t²→v. Establishes (1) along every t, no variance subsequence. Source n=t^7 actual side and n²/M→1, so conjecture's predicted Q=e^{v/2}/4 strictly above true 1/4.

## 8. Scope and priority

Stronger fluctuation theorem for a specifically constructed sequence of admissible square-grid sizes t^7, not for every integer square side or all bounded/neighbor-independent trees. It proves the precise Gaussian law hypothesized (but not generally justified) by source's §11 heuristic in this family, while refuting its extrapolated Jensen formula at exponentially tilted argument −M. No universal CLT, numerical variance value, or change to previously solved named conjecture count. Direct source and base theorem priority gates credited; prior lane exact live WRS/Diderot no matching Tapp variance/neighbor-independent/Jensen-gap result before this freeze, Luminary direct unavailable; conventional MathDB exact problem zero solutions. Classical Chernoff, Efron–Stein, binomial-count martingale, Doob, Poisson convergence and triangular iid CLT used as standard results; no novelty claimed for these principles. Renew direct specialty search for explicit spine-Poisson fluctuation theorem before publication.


[Energy audit](Audit-Exact-CLT-Energy.md) · [Geometry audit](Audit-Exact-CLT-Geometry.md).
