# Pareto record-count fluctuation theorem: all marked counts in every fixed dimension

Candidate for independent mathematical/source audit, 2026-12-27. Companion to the empirical strong-law result. No priority settled or external validation.

## 1. Source, exact question and theorem

J. A. Fill, *Breaking bivariate records*, Combinatorics, Probability and Computing 30 (2021), 105–123, arXiv:1901.08232, https://arxiv.org/pdf/1901.08232, p.16–17 preprint Conjecture 4.7 asks \(\operatorname{Var}R_{n,k}=O((\log n)^2)\) for each fixed k≥0, where \(R_{n,k}\) counts among the first n observations the record setters killing exactly k still-surviving previous records. Conjecture 4.9 asks the corresponding restricted count for records that do not set a new one-coordinate record in either coordinate. Remark 4.8(b) predicts a positive finite asymptotic variance coefficient for each k, tending to zero as k increases, asymptotic normality, and full-dimensional joint normality for finitely many such counts; the additional suggested proportional constants and positive correlations are not required for those assertions and are not proved here. The companion strong law deals with Conjectures 4.1–4.3 independently.

Prior: Fill, *Breaking multivariate records*, EJP 28 (2023), DOI 10.1214/23-EJP968, arXiv:2109.14846v2, https://arxiv.org/pdf/2109.14846, Theorem 1.3′ identifies the marginal conditional limiting law of the killed mark, Prop.4.1 bounds all moments and Lemma 3.8 gives the exact expected far-killed-count tail in log displacement. Ao Sun dissertation *Studies in Multivariate Pareto Records* (JHU 2025) §§6.1–6.4, https://jscholarship.library.jhu.edu/server/api/core/bitstreams/7ca48c8a-5406-49b2-979f-adf49c725f4d/content#page=160, gives related orthant Poisson coupling and independent-coordinate conditional marginal laws/moments. The one-observation asymptotic distribution, and prior unmarked record-count CLT in the source, are credited. We use the stationary log-coordinate representation of our strong-law companion, but repeat its needed elementary facts. No claim of first general stabilization method: Poisson Mecke, finite-range approximations, independent-block CLT and conditional orthogonal projection are standard.

Let \(X_1,X_2,\dots\) be iid vectors with independent continuous coordinates, fixed d≥2, using record-small direction (coordinate transforms reduce to iid uniform on (0,1)^d). Let \(K_i\) be the number of surviving prior records killed by the i-th observation when it is a new record. For a bounded function \(f:\mathbb N_0\to\mathbb R\), let
\[
S_n(f)=\sum_{i\le n,\ i\text{ record}}f(K_i).
\]
Define \(\mathcal F\) as the vector space of real functions on \(\mathbb N_0\) that are constant beyond some finite index, equivalently finite linear combinations of 1 and individual-mark indicators.

**Theorem.** There is a finite bilinear covariance form \(\Gamma_d\) on bounded f, given explicitly by an absolutely convergent stationary spatial covariance series below, such that for every finite family of bounded functions \(f_1,\dots,f_m\),
\[
\frac{\operatorname{Cov}(S_n(f_i),S_n(f_j))}
{(\log n)^d/d!}\to\Gamma_d(f_i,f_j),
\qquad
\frac{(S_n(f_i)-\mathbb E S_n(f_i))_{i=1}^m}
{\sqrt{(\log n)^d/d!}}
\Rightarrow N_m(0,(\Gamma_d(f_i,f_j))).
\tag{1}
\]
For a finite linearly independent family from \(\mathcal F\) the limiting matrix is positive definite. In particular this applies to every finite set of distinct individual-mark indicators, and also with 1 adjoined. The diagonal constants for individual-mark indicators tend to zero as k tends to infinity. In d=2 this proves Conjecture 4.7 and the positive finite coefficients, decay, and full-dimensional CLT parts of Remark 4.8(b), with the source's normalization (factor 1/2 in covariance because \(d!=2\)). Conjecture 4.9 follows as well, as explained at the end. No equality to the source's suggested proportional coefficients, positive correlations, or the separate one-coordinate sharp variance prediction is claimed.

## 2. Full stationary marked record process

Begin with homogeneous rate-one Poisson process in \((t,x)\in(0,\infty)\times(0,\infty)^d\). Call p=(t,x) a full record if there are no earlier points strictly below it in every coordinate. A point \((s,y)\) with s<t, \(y_i>x_i\) for all i, is killed by p if it is a minimum among all earlier points at t. All these conditions concern finite-intensity bounded spatial boxes and finite preceding time intervals; they are measurable, even though the full process cannot be globally enumerated by time. Diffuseness eliminates all ties almost surely.

Set \(u_i=-\log x_i,\ w=\log t-\sum u_i,\ a=e^w=t\prod x_i\). Then intensity \(e^w du\,dw=du\,da\). Translation of u with w fixed is positive coordinate scaling of x and positive scaling of t, hence preserves all comparisons and record marks. Write K(p) for the full killed count. By the Mecke formula full record intensity in (u,a) is \(e^{-a}du\,da\), equivalently \(r(w)du\,dw\) with \(r(w)=e^w e^{-e^w}\). Its projected u intensity is 1. Conditional on a specified full record at parameter a, the earlier spatial process has rate t outside the empty lower box, and scaling ratios \(z_i=y_i/x_i\) gives rate a on the positive orthant outside the unit lower box. As in the source's conditional limiting law, the expected killed count in a ratio region \(D\subset(1,\infty)^d\) equals
\[
a\int_D e^{-a(Z-1)}\,dz,\qquad Z=\prod_i z_i.
\]
Mixing with \(e^{-a}da\) gives \(\int_D Z^{-2}dz\). This is finite for the whole orthant, equal to 1; in particular K is finite at every full record almost surely (Mecke and countable localization). The expected number of killed records with some log ratio bigger than b, per unit volume of record centers in u, is at most \(d e^{-b}\). The mark law under full record intensity is precisely the prior Fill \(\mu_d\) of Theorem 1.3′.

Restrict to original unit spatial cube, equivalent to all u_i>0, to obtain the true rate-one Poissonized observation process. True record status at a point in that cube equals full record status because all potential earlier dominators of that point are inside the cube. Similarly an earlier point inside the cube is a true remaining minimum if and only if it is a full remaining minimum. Thus a true record's killed mark \(K^+\) is precisely the number of its full killed points whose u coordinates are all positive.

For \(B\subset\mathbb R^d\) Borel of bounded volume, write \(S(B,f)\) for the sum of f(K) over full records with center u in B (all w). In particular for \(Q_z=z+[0,1)^d,\ z\in\mathbb Z^d\), set \(Y_z(f)=S(Q_z,f)\). This is stationary under integer shifts. We will prove
\[
\Gamma_d(f,g)=\sum_{z\in\mathbb Z^d}\operatorname{Cov}(Y_0(f),Y_z(g))
\tag{2}
\]
is absolutely convergent. Stationarity then implies symmetry.

## 3. Uniform exponential local approximation

Fix R≥1. At a prospective record center u, define a local record using only earlier dominators whose log coordinates lie in \(u+[-R,R]^d\). Those dominators necessarily lie in \(u+[0,R]^d\); their intensity is \(a q_R\), where \(q_R=(1-e^{-R})^d\). Thus every full record is local, and the expected number of local-but-not-full records per unit center u volume is
\[
\int_0^\infty[e^{-a q_R}-e^{-a}]\,da=q_R^{-1}-1=O_d(e^{-R}).
\tag{3}
\]
For each local record center define the local killed count by considering prior points with all ratio coordinates \(1<z_i\le e^{R/2}\), testing their minimum status before t using only points with log coordinates in \(u+[-R,R]^d\). The local true-mark version counts only such prospective killed points inside the original cube. Their record test can equally use full local dominators, since dominators of a point inside the cube remain inside. This defines both approximation scores using only the Poisson process in the radius-R u box (all w); to compute a unit-cell sum it suffices to inspect its radius-R spatial enlargement. No independent marks are hypothesized.

For a true/full record center, failure of its full vs local mark can occur only from an omitted far killed point or a candidate point locally minimal but not globally minimal. The intensity of the first error is \(O_d(e^{-R/2})\) by §2. For the second, use two-point Mecke: given the prospective center and a specified earlier candidate with ratio z in the truncated orthant, its log coordinates v satisfy \(u_i-R/2\le v_i<u_i\). The lower-box dominator intensity for the candidate before time t is \(aZ\). Its local lower box contains \(v+[0,R/2]^d\) in log coordinates, so local dominator intensity is at least \(aZ q_{R/2}\). Center is at time t and does not enter the earlier test; candidate itself excluded. By nested Poisson void tests the probability of locally minimal but not globally minimal is at most
\[
e^{-aZq_{R/2}}-e^{-aZ}.
\]
We do not need to condition on the center being a record for this upper bound; ignoring that condition only enlarges the count of candidate errors. The earlier candidate's intensity after integrating its time over (0,t) in ratio coordinates is \(a\,dz\). Integrate over a with the unconditioned center intensity \(da\), obtaining the error upper bound per unit center volume
\[
\int_{(1,e^{R/2}]^d}\int_0^\infty a[e^{-aZq_{R/2}}-e^{-aZ}]\,da\,dz
=(q_{R/2}^{-2}-1)\int_{(1,e^{R/2}]^d}Z^{-2}dz=O_d(e^{-R/2}).
\tag{4}
\]
The same bound applies to the true-cube local approximation, since fewer candidate points are considered there and all dominators of an inside candidate are inside. Equations (3),(4) and the far-kill estimate prove expected erroneous record centers per unit u volume \(O_d(e^{-R/2})\), uniformly in the location of the unit cube and whether full or true marks are used. One can furthermore impose arbitrary deterministic restrictions on the allowed center (u,w), such as calendar and |w| cuts, without enlarging any error count.

Uniform higher moments for local record counts in any one u cell of volume≤1 follow by multivariate Mecke. For r specified prospective local record centers in it, the required joint void set is the union of r respective local dominator regions, with intensity at least \(q_R\max_j a_j\). The specified centers might themselves violate record tests of other specified centers; ignoring such restrictions only increases the probability. Thus the r-th factorial moment is at most
\[
\int_{(0,\infty)^r} e^{-q_R\max_j a_j}\prod da_j
=r! q_R^{-r}\le r!q_1^{-r},
\tag{5}
\]
using the volume of the max sublevel. Ordinary fixed moments are bounded too. Full record counts are bounded by the local counts and satisfy the same moments. Bounded scores in either actual or approximate process, with arbitrary deterministic center restrictions, have uniformly bounded fixed moments in one unit cell.

If a cell's local score differs from its full or true score, at least one center error occurs, which has probability \(O(e^{-R/2})\) by Markov. Magnitude of the difference is bounded by \(\|f\|_\infty\) times full-plus-local record counts. Cauchy–Schwarz using (5), for example with fourth moments, then gives
\[
\|Y-Y^{[R]}\|_2\le C_{d,\|f\|_\infty}e^{-cR}
\tag{6}
\]
for some c>0 (one can take 1/8), uniformly over a cell, any deterministic center restrictions, and either mark convention. Scores \(Y^{[R]}\) from cells with spatial enlargements disjoint are independent by Poisson independence, despite retaining the whole w-axis: the disjoint regions are sigma-finite and the restrictions are independent by exhaustion.

For distant cells z,z′ take R proportional to their sup-norm distance, less than half the gap, and use the independent local scores; the difference of covariances is bounded by (6) and the uniform L² moments. For nearby cells use the latter moments alone. In particular
\[
|\operatorname{Cov}(Y_z(f),Y_{z′}(g))|
 \le C e^{-c'|z-z′|_\infty}
\tag{7}
\]
and the same bound holds uniformly for cell subregions, deterministic center cuts and either mark convention. This proves absolute convergence of (2), with a uniform dominating bound depending only on d and the score sup norms. Any sum over a finite set of cells, even with differing deterministic center cuts, has variance bounded by a constant times the number of cells.

## 4. Full spatial covariance limits and CLT

Write \(T_L=\{u_i\ge0,\sum u_i\le L\}\), \(V_L=L^d/d!\). Let \(I_L\) be the indices of unit cubes wholly contained in \(T_L\) (up to null boundaries). Then \(|I_L|=V_L+O(L^{d-1})\); there are \(O(L^{d-1})\) other cells meeting the boundary. Their centered score sum has \(L^2\) norm \(O(L^{(d-1)/2})=o(\sqrt{V_L})\) by (7). For fixed z, \(|I_L\cap(I_L-z)|/V_L\to1\), by the same boundary estimate. The covariance of the complete-cell sums divided by \(V_L\) tends to (2), by dominated convergence using (7). Thus this is also the covariance limit for \(S(T_L,f)\), and \(\Gamma_d\) is positive semidefinite.

Here is a direct CLT proof for any bounded scalar f. Use complete cells and approximate with radius \(R=A\log L\) with A large enough that summing (6) over \(O(L^d)\) cells gives \(o(\sqrt{V_L})\). The same remains true after centering. The local field has dependence range \(2R+O(1)\) and uniformly bounded fourth moments per cell. We divide the integer lattice into cubical blocks of side \(b=\lfloor L^\eta\rfloor\), \(0<\eta<1/3\), separated by corridors of width \(\lceil4R+4\rceil\), retaining whole blocks contained in \(I_L\). The discarded cells in \(I_L\) are \(O(L^d R/b+L^{d-1}b)\): the corridors occupy this fraction in enclosing boxes, and blocks cut by the simplex boundary lie within \(O(b+R)\) of it. The centered discarded local sum has variance at most \(C R^d\) times their number by finite range and bounded second moments, hence is \(o(L^d)\). The retained local block sums, centered, are independent. Each has fourth moment bounded by \(C b^{4d}\) by the L⁴ triangle inequality over at most \(b^d\) cells, so sum of block fourth moments is \(O((L/b)^d b^{4d})=o(L^{2d})\). If \(\Gamma_d(f,f)>0\), their total variance is asymptotic to \(V_L\Gamma_d(f,f)\) by the previously proved full variance limit and all \(o(\sqrt{V_L})\) errors, giving the independent triangular array Lyapunov CLT. If variance coefficient is zero, the centered full statistic divided by \(\sqrt{V_L}\) converges to zero in L² already. Thus a possibly degenerate scalar Gaussian limit always holds. Cramér–Wold gives joint convergence for finite bounded f families.

## 5. Centered boundary transfer to the true calendar process

Let \(S^+(t,f)\) sum the true scores f(K+) up to Poissonized calendar time t in the unit cube. Compare \(S^+(e^L,f)\) with \(S(T_L,f)\). The expectation difference need not be small at the fluctuation scale, so we compare after centering exactly.

First truncate centers to |w|≤B with \(B=A_1\log L\), where \(A_1\) will be large. The expected number of discarded true records is at most
\[
\frac1{d!}\int_{|w|>B}r(w)(L-w)_+^d\,dw
\le C_d(L+B+1)^d e^{-B};
\tag{8}
\]
for negative w use \(r(w)\le e^w\), for positive w use its faster tail. The corresponding bound for the full simplex is \(C V_L e^{-B}\). The count of full records in the calendar region \(\mathcal A_L=\{u_i>0,\sum u_i+w\le L\}\) has fourth ordinary moment \(O((1+L)^{4d})\). To check, apply r-point Mecke, for each \(r\le4\), with union void intensity at least \(\max a_j\) and bound \(e^{-\max a_j}\le\prod e^{-a_j/r}\). Integrating each u over the simplex of volume \((L-\log a_j)_+^d/d!\) gives a bound \(C_r(1+L)^{dr}\) because logarithmic moments near a=0 and exponential tails at infinity are integrable. The same argument proves that fourth-moment order for the full simplex bound. Loss magnitude is at most \(\|f\|_\infty\) times total record count, and is zero unless at least one discarded record exists. Cauchy–Schwarz, Markov and (8) make its L² norm \(o(L^{d/2})\) with sufficiently large \(A_1\). This applies both before and after centering. Thus discard tails with negligible scaled centered error.

After truncation all centers for either sum have u in \(T_{L+B}\). Now locally approximate with radius \(R=A_2\log L\); the sum of (6) over the \(O((L+B)^d)\) cells is \(o(L^{d/2})\) with sufficiently large \(A_2\). The two locally truncated score sums are identical off the boundary layer where either some u_i<R (and so a candidate killed point could be outside the cube), or \(|\sum u_i-L|\le B\) (and so calendar inclusion differs from simplex inclusion). Indeed at centers with all u_i≥R, every local candidate ratio≤\(e^{R/2}\) has all v_i>0, so the local true and full marks exactly agree. When \(\sum u_i<L-B\), both sums include all retained w's. When \(\sum u_i>L+B\), both exclude them. Hence the centered difference of the local sums involves only \(O(L^{d-1}(B+R+1))\) cells. Uniform second moments per difference cell and local dependence range \(2R+O(1)\) bound its variance by
\[
C L^{d-1}(B+R+1)(R+1)^d=o(L^d).
\tag{9}
\]
The actual vs full centered statistic differs in L² by \(o(\sqrt{V_L})\). This proves the same covariance limits and joint CLT for \(S^+(e^L,f)\), with its own exact expectation centering. Boundary bias has not been discarded.

## 6. L² de-Poissonization

The unit-cube Poisson process has independent iid arrival marks and iid exponential interarrivals. Its n-th arrival time \(\tau_n\) lies in \([n-n^{3/4}, n+n^{3/4}]\) except with probability at most \(C\exp(-c n^{1/2})\) by Chernoff for sums of exponentials. In the bad event bound the difference of scores at \(\tau_n\) and n by \(\|f\|_\infty(n+N(n))\), where N(n) is the rate-one arrival count, whose fourth moment is \(O(n^4)\). Cauchy–Schwarz makes its L² contribution negligible.

On the good event the score difference vanishes unless some true record lies in the deterministic time window of width \(2n^{3/4}\). Its expectation is \(O(n^{-1/4}(1+\log n)^{d-1})\): the expected true record count at time t has intensity
\[
J_d(t)=\int_{(0,1)^d} e^{-t\prod_i x_i}\,dx
=\frac1{(d-1)!}\int_0^1 (-\log y)^{d-1}e^{-ty}\,dy
\le C_d(1+\log t)^{d-1}/t
\]
for large t, by product-coordinate density or log simplex and substitution \(ty=s\). For the bound integrate \((1+\log t+|\log s|)^{d-1}e^{-s}\) over s>0. On the good event magnitude of score difference is bounded by \(\|f\|_\infty\) times true record count at \(n+n^{3/4}\). By the fourth-moment estimate in §5 it has fourth moment \(O((1+\log n)^{4d})\). Cauchy–Schwarz with the small probability of any record in the interval implies L² difference \(o(1)\). Thus \(S^+(\tau_n,f)=S_n(f)\) and \(S^+(n,f)\) differ by \(o(1)\) in L²; their centers do too. This establishes (1), including covariance convergence, for actual discrete n.

## 7. Positive definiteness by guarded independent resampling

It remains to prove \(\Gamma_d(f,f)>0\) for nonzero f of constant-tail type, not merely a possibly degenerate normal limit. We prove a linear-order lower variance directly for the true calendar count, taking advantage of d≥2.

**A finite scoring difference gadget.** For any j,l≥0 there exist two finite histories in a fixed bounded spatial box at bounded positive times having the same final set of surviving minima, differing only by insertion of an optional point p. The histories give total score difference
\[
\Delta_{j,l}=f(j)+f(l+1)-f(j+l).
\tag{10}
\]
Construct \(j+l\) spatial points \(A_1,\ldots,A_{j+l}\) in the interior of the positive orthant, mutually incomparable, at distinct times before p, followed by a point q strictly below every A and p in all coordinates. Arrange p strictly below exactly j of the A and incomparable to the other l. This is possible in every d≥2: choose p first two coordinates (2,2); choose l A points with first coordinate in (1,1.5) and second coordinate in (3.5,4), in strictly decreasing order of second coordinate as first increases. Choose j A points with first coordinate in (2.5,3) and second in (2.5,3.5), likewise strictly decreasing. Thus all j+l form a single strict antichain in the first two coordinates. In remaining coordinates take their coordinates 3 and p coordinate 2; none of the first-two-coordinate comparisons used for incomparability changes. Choose q all coordinates 1/2. Empty groups are simply omitted. All indicated comparisons hold with positive margin, and hence persist in small open disjoint space-time boxes. With appropriate earlier guards described next, they are all new records at their times, and p if inserted kills exactly j. Then q kills p and the l remaining A, or without p kills all j+l. This gives precisely (10), and q restores identical minima after its arrival. All other observations in a guarded environment have equal record contributions in both histories.

**Guards and outside shielding.** Fix M>5 and a time T larger than all the chosen finite event times, for example distinct times in (1,3) and T=4; guards occur at distinct times before all A's. For each coordinate i add one guard point g_i with i-th coordinate in (M−1,M−1/2) and other coordinates in (1/10,1/5). Guards are mutually incomparable since d≥2, precede all gadget points, do not dominate or get dominated by any A,p,q, and each remains a prior minimum until q's arrival under the following condition: the entire cylinder
\[
Z=(0,T]\times(0,M]^d
\]
contains just one point in each prescribed guard box, A box, q box, and either zero or exactly one in the optional p box. This condition has positive Poisson probability by disjoint boxes of positive volumes and finite intensity. Any point outside the spatial box that is dominated by one of A,p,q is already dominated by a guard at the corresponding times: select a coordinate whose value exceeds M; all remaining coordinates exceed the relevant gadget coordinates and hence the small guard coordinates. For a point that could dominate any gadget point, all its coordinates are in (0,M], so any earlier one must have been prescribed in Z. Similarly an earlier point outside Z that might be *killed* by a gadget point after the guards is already dominated by a guard and cannot be a surviving minimum; this holds even if it arrived before the guards. All points outside the spatial box which are not comparable to the differing gadget point cannot have their record status altered by it. Moreover the killed counts of later outside records during the interval between p and q cannot differ through killing p or one of the A removed by p: any such record would have to be coordinatewise smaller than a gadget point, hence inside the prohibited spatial box. If its killed points differ in minimum status elsewhere, those points would be dominated by p and outside, impossible by the same guard argument. Before p the histories agree and after q they have identical minimum frontiers (all changes are strictly dominated by q). Thus variation of the optional box from no points to exactly one point changes the entire true cumulative score, at a time after q, by the deterministic \(\Delta_{j,l}\), regardless of the rest of the Poisson process. No independence of outside frontier is needed.

**Many shielded resampling cells.** Scale this fixed configuration around any center \(u^0\) by multiplying original x_i by \(e^{-u_i^0}\) and t by \(e^{\sum u_i^0}\). This is precisely u translation with w unchanged, preserves intensity, and preserves the gadget conditions. Choose centers on a sufficiently widely spaced fixed sublattice of \(\mathbb Z^d\) lying deep in \(T_L\), with each \(u_i^0>\log M+1\) and \(\sum u_i^0<L-\log T-1\). There are at least \(c L^d\) such centers for large L, by elementary lattice volume comparison. All gadgets now lie in the true unit cube and their q times are before \(e^L\).

Denote the corresponding optional-box Poisson inputs by \(U_i\) (index now labels centers). These boxes lie in a bounded u neighborhood of their centers and bounded w range, so are disjoint and independent for sufficiently large spacing. Important: each scaled guard cylinder \(Z_i\), though not bounded in log coordinates, is disjoint from all other optional boxes. Indeed any point in \(Z_i\) has
\(u_r\ge u_r^0-\log M\) for every coordinate and \(\sum u_r\le\sum u_r^0+\log T-w\). On other optional boxes w is in one fixed compact interval, so these inequalities also bound every \(u_r-u_r^0\) above by a fixed constant. Therefore such an optional box could meet \(Z_i\) only if its center is within a fixed bounded sup-norm distance of i's center, which is ruled out by spacing. This avoids any false independence claim for infinite lower cones.

Condition on the Poisson process outside the union of all optional boxes. Goodness for a given i is the event on this outside configuration requiring the prescribed guard/A/q points and no other points anywhere in \(Z_i\setminus U_i\) (here \(U_i\) also denotes its deterministic region when writing a set difference). This event is measurable in the outside configuration precisely because no other optional region meets \(Z_i\). Its unconditional probability is a fixed p_G>0 independent of i,L, by intensity-preserving scaling of a fixed finite cylinder. Different good events need not be independent.

Given the outside configuration, optional-box Poisson inputs are independent. On a good i, compare two events for its input: empty, or exactly one point anywhere in its prescribed tiny box. Both probabilities p_0,p_1>0 are fixed. For every realization of the other optional inputs, the entire score \(F=S^+(e^L,f)\) differs on these two events by exactly \(\Delta_{j,l}\), by the guarded shielding argument. Therefore the conditional expectations of F given these two events (also given outside) differ by \(\Delta_{j,l}\). By \(\operatorname{Var}Z=\frac12\mathbb E[(Z-Z')^2]\) for independent copies, the conditional variance of the single-input projection \(\mathbb E[F\mid U_i,\text{outside}]\) is at least \(p_0p_1\Delta_{j,l}^2\) on a good i. The conditional centered single-input projections for different i are orthogonal in L² because the inputs are independent. Their sum is an orthogonal projection component of F−its conditional mean; expanding inner products gives
\[
\operatorname{Var}(F\mid\text{outside})\ge
\sum_i \operatorname{Var}(\mathbb E[F\mid U_i,\text{outside}]\mid\text{outside}).
\]
Taking expectation and counting good centers gives \(\operatorname{Var}F\ge c L^d p_Gp_0p_1\Delta_{j,l}^2\). This holds for every chosen fixed j,l, with constants allowed to depend on j,l,d.

Finally if \(\Delta_{j,l}=0\) for every j,l, putting l=0 yields \(f(1)=0\). Putting j=0 yields \(f(l+1)=f(l)-f(0)\) for all l; hence \(f(l)=(1-l)f(0)\). A bounded f of this form is zero. Thus for any nonzero bounded f there exist finite j,l with nonzero scoring difference. In particular all nonzero f in \(\mathcal F\) (indeed every nonzero bounded f) give positive variance coefficient by the covariance limit in §5. We stated the weaker finite-family assumption explicitly because it is the one needed for the source, but the proof shows positive definiteness on every finite family of linearly independent bounded functions. No conclusion about unbounded affine scores such as \(1-K\), which can be linked to the remaining-minima count, is implied. This proves the full-dimensional normality claim.

## 8. Source consequences and checked boundaries

For \(f=\mathbf1_{\{k\}}\), (1) in d=2 yields \(\operatorname{Var}R_{n,k}\sim [\Gamma_2(f,f)/2](\log n)^2\) with strictly positive finite coefficient, including k=0. For k tending to infinity, \(Y_z(\mathbf1_{\{k\}})\to0\) almost surely for each fixed cell, because the full cell contains finitely many records, each with finite mark. These variables are dominated by the full record count with all finite moments. Dominated convergence makes each term of (2) tend to zero for the pair of these k-indicators. Bound (7) is uniform in k, so summing gives \(\Gamma_2(\mathbf1_{\{k\}},\mathbf1_{\{k\}})\to0\); the same holds in any fixed dimension. Joint finite sets of distinct indicators are linearly independent, so their covariance matrix is positive definite by §7.

For Conjecture 4.9, in d=2 the difference between total marked count and the count of records setting no one-coordinate record is bounded by the sum of the two one-coordinate record counts. Each is the ordinary iid continuous record count with independent indicators of probabilities \(1/i\), so has second moment \(O((\log n)^2)\). The L² triangle inequality for centered counts, with the already proved marked result, gives the required \(O((\log n)^2)\) variance of the restricted statistic. This uses the same source's classical bounds (4.10)–(4.11); the sharper covariance equivalence of the restricted count or \(\Theta(\log n)\) variance for individual one-coordinate-mark components is not proved.

Focused title, author, conjecture and specialist-domain searches returned the prior Fill 2019/2023 papers, Sun dissertation and separate frontier/record-probability results. The exact project repo source ID and broad terms checked before freeze returned no matching result. Priority remains provisional. No claim of the particular guessed proportional variances, coefficient evaluation in elementary constants, arbitrary dependent-coordinate laws, growing dimension, or concentration restrictions beyond stated assumptions.
