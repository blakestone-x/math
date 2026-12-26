# Full finite-variance universality of random-walk bridge records: local record-count law, ranked record ages and last-record probability

Independent internal mathematical audits passed, December 26, 2026. Priority provisional; no external peer review.

## 1. Source and theorem

C. Godrèche, S. N. Majumdar, G. Schehr, *Record statistics for random walk bridges*, J. Stat. Mech. (2015) P07026, DOI 10.1088/1742-5468/2015/07/P07026, arXiv:1505.06053, https://arxiv.org/pdf/1505.06053 . The exact conjecture after Eq (1.25) on printed p9 (current arXiv PDF printed p8; also discussion Fig8–10) predicts that the three asymptotic results computed for symmetric exponential increments extend to any symmetric continuous increment distribution in the finite-variance regime (\mu=2): the local record-number scaling Eq (1.23), the probability the terminal record age is the longest Eq (1.24), and the mean maximum age scaled by n Eq (1.25). The source already proves its general mean record-count asymptotic and exact Laplace/exponential special case, and simple-symmetric lattice analogous results; all are credited.

We prove all these finite-variance conjectures, including the literal local point-probability scaling, whenever the usual density-defined bridge is well defined at some even time (equivalently, some convolution of the increment density is essentially bounded; details below). We also give a joint functional theorem of the count process, record times and ranked ages, and moment convergence. No general stable-index \mu<2 theorem is claimed.

Let X_i be iid with symmetric Lebesgue density p, zero mean and variance \sigma²∈(0,\infty). Put S_0=0, S_j=\sum_{i=1}^jX_i, and p_n=p^{*n}. Assume p^{*j} is essentially bounded for some j≥1. Write P_n^B for the standard density-conditioned bridge on increments given sum 0, with joint density of first n−1 increments proportional to \prod_{i=1}^{n-1}p(x_i)\,p(-\sum x_i), normalizer p_n(0), for n sufficiently large. For even time 2j, the canonical normalizer is \int p_j(x)^2dx by symmetry; its finiteness implies p_{2j} bounded by Cauchy–Schwarz. Conversely a bounded convolution is L² since its integral is one, hence the corresponding double convolution has finite canonical value at zero. Finiteness at some even time is thus exactly the stated mild regularity, which covers all ordinarily well-defined density bridges in the source across even n. Positivity and finiteness at all sufficiently large n follow from the uniform density local CLT.

Let R_n be the number of strict upper records among S_0,…,S_n, counting time0 as a record. In a bridge, S_n=0 is not a strict record. Let T_0=0<T_1<…<T_{R_n−1} be record times. The age sequence is T_1−T_0,…,T_{R_n−1}−T_{R_n−2}, n−T_{R_n−1}; write \ell_{\max,n} for their maximum, and Q_n for probability the final age equals the maximum (ties included, as in source Eq (1.6)). Let L_n=(L_{n,j}:j≥1) be this age sequence divided by n, decreasingly rearranged and padded with zeros.

Theorem. Under the assumptions above, as n→∞:

1. For every integer sequence m_n with m_n/\sqrt n→x∈(0,\infty),
\[
 \sqrt n\,P_n^B(R_n=m_n)\longrightarrow 2x e^{-x^2}.
\tag{1}
\]
This is exactly the point-probability universality conjectured in Eq (1.23). In addition R_n/\sqrt n converges in distribution to the law with that density, and all positive integer moments converge.

2. Let B be standard Brownian bridge on [0,1], M(t)=\max_{u≤t}B(u), and \mathcal R=\{t:B(t)=M(t)\}; its last point is the unique time \theta of the global maximum. The discrete bridge interpolated and scaled by \sigma\sqrt n, the running record-count process scaled by \sqrt n (interpolated), the scaled record times augmented by 1 (Hausdorff metric), the decreasing age vector L_n (ℓ¹ metric), and the terminal age divided by n converge jointly in distribution to
\[
 \left(B,\sqrt2\,M,\mathcal R\cup\{1\},L,1-\theta\right),
\tag{2}
\]
where L consists of the decreasing lengths of the gaps of \mathcal R\cup\{1\} in [0,1]. The limiting vector sums to one almost surely. In particular the entire ranked age law is universal and the longest age divided by n converges in every moment.

3. The terminal gap almost surely does not tie any completed positive-length gap, and hence
\[
 Q_n\to Q_*=P(1-\theta=\max_jL_j),\qquad
 E_n^B[\ell_{\max,n}/n]\to E[\max_jL_j].
\]
Comparing with the source's established symmetric exponential special case, these are exactly their constants in Eqs (1.24),(1.25):
\[
 Q_*=0.6543037\ldots,\qquad E[\max_jL_j]=0.6380640\ldots.
\tag{3}
\]
The exact integral definitions are those in source Eqs (4.9),(4.41), respectively; using the source special case to identify these constants is not a new numerical computation.

## 2. Standard input and free ladder variables

We use classical Donsker invariance and the uniform density local CLT under a bounded convolution:
\[
 \sup_z|\sigma\sqrt n\,p_n(\sigma\sqrt n z)-\phi(z)|\to0,
 \qquad\phi(z)=(2\pi)^{-1/2}e^{-z^2/2}.
\tag{4}
\]
For the strictly positive walk, let
\[
 q_l(y)\,dy=P(S_1>0,\ldots,S_l>0,\ S_l\in dy),\quad l≥1,
\]
supported on y>0. In the symmetric absolutely continuous case, replacing > by ≥ at positive times has no effect. We use Sparre Andersen's exact survival identity \(b_l=\int q_l(y)dy=4^{-l}\binom{2l}{l}\) and \(b_l\sim1/\sqrt{\pi l}\). The standard conditioned density local CLT is F. Caravenna, *A local limit theorem for random walks conditioned to stay positive*, Probab. Theory Related Fields 133 (2005), 508–530, arXiv:math/0406182, https://arxiv.org/pdf/math/0406182, Theorem 3, Assumption 1 (bounded convolution):
\[
 \sup_y \left|\frac{\sigma\sqrt l}{b_l}q_l(\sigma\sqrt l\,y)-\phi^+(y)\right|\to0,
 \qquad \phi^+(y)=y e^{-y^2/2}{\bf1}_{y>0}.
\tag{5}
\]
Continuous versions or a.e. representatives may be chosen; all integrations below are unaffected by null changes. In particular for l≥l_0, \|p_l\|_\infty≤C/\sqrt l and \|q_l\|_\infty≤C/l. We will need an extra tail bound proved in §3 rather than presume relative accuracy of (5) outside diffusive spatial scales.

In the unconditioned walk let T_k be successive strict ascending ladder times, H_k=S_{T_k} their heights, T_0=H_0=0. Increments (\tau_i,h_i)=(T_i−T_{i−1},H_i−H_{i−1}) are iid by strong Markov, almost surely finite since the centered nondegenerate finite-variance walk oscillates. Write \mu_H=E h_1. No independence between \tau_i and h_i is assumed. From Sparre Andersen, \Pr(\tau_1>l)=b_l; the probability generating function is
\[
 g(z)=E z^{\tau_1}=1-\sqrt{1-z},\quad 0≤z≤1.
\tag{6}
\]
In particular f_t=\Pr(\tau_1=t)=b_{t-1}−b_t=b_{t-1}/(2t)\asymp t^{-3/2} for t≥1, and f_1=1/2. For k/\sqrt n→x>0, using (6) at z=e^{-s/n}, the Laplace transform of T_k/n tends to e^{-x\sqrt s}, which is the first hitting time of level x/\sqrt2 by a standard Brownian motion, with density
\[
 d_x(u)=\frac{x}{2\sqrt\pi\,u^{3/2}}\exp(-x^2/(4u)),\quad u>0.
\tag{7}
\]
This also shows that for free record count R_n^{free}, R_n^{free}/\sqrt n has limiting distribution with density \pi^{-1/2}e^{-x²/4} on x>0, since R_n^{free}≥k+1 iff T_k≤n. In particular it is tight and has a strictly positive nondegenerate limit. The free running maximum equals H_{R_n^{free}−1} exactly, while Donsker gives its ratio to \sigma\sqrt n the standard half-normal law. The positive ladder heights obey the strong law, allowing +∞ mean by truncation: H_k/k→\mu_H in [0,∞]. Moreover R_n^{free}→∞ almost surely by oscillation. If \mu_H were infinite, the nondegenerate positive count-scale limit would contradict tightness of the maximum-scale limit (for each C, the probability of ratio H_{R−1}/(R−1)>C tends to1). Thus \mu_H<∞, and comparison of the two half-normal laws gives
\[
 \mu_H=\sigma/\sqrt2.
\tag{8}
\]
This is a classical mean-ladder-height identity in the continuous symmetric case, derived here from the standard free laws. Therefore for k/\sqrt n→x, H_k/(\sigma\sqrt n)→x/\sqrt2 almost surely, so jointly with (7)
\[
 (T_k/n,H_k/(\sigma\sqrt n))\Rightarrow(U_x,x/\sqrt2),\quad U_x\sim d_x.
\tag{9}
\]
No independence between the two coordinates is needed because the second limit is deterministic.

We will use a local upper bound on ladder times. Since g=z/(2−g), Lagrange coefficient inversion gives, for t≥k≥1,
\[
 \Pr(T_k=t)=\frac{k}{t}\,2^{-(2t-k)}
                  \binom{2t-k-1}{t-k}.
\tag{10}
\]
Indeed [z^t]g(z)^k=(k/t)[u^{t-k}](2-u)^{-t}; expand binomial. Since any binomial coefficient on N fair tosses has probability at most C/\sqrt{N+1}, (10) implies for k/\sqrt n in a fixed compact subset of (0,∞)
\[
 \sup_{n/2≤t≤n}\Pr(T_k=t)≤ C/n.
\tag{11}
\]
The source's free-walk count law is prior, not claimed new.

## 3. Two critical endpoint estimates

We prove estimates enabling local rather than only weak record-number convergence.

First, for all sufficiently large l and y>0,
\[
 q_l(y)≤ C/y².
\tag{12}
\]
The assertion can hold a.e., which suffices. Let C_j be the event the first j sums stay positive (C_0 certain). For all j≥1, using independence, mean zero, and dropping the final positivity condition for the nonnegative square,
\[
 E[S_j²{\bf1}_{C_j}]
 ≤E[S_{j-1}²{\bf1}_{C_{j-1}}]+\sigma² b_{j-1}.
\]
Thus by b_j≤C/\sqrt{j+1}, this second moment is at most C\sqrt j. Split l steps into three consecutive independent blocks of lengths comparable to l, each large enough for (4). For a positive endpoint y, at least one block displacement has absolute value ≥y/3. Retain only the survival of the first block; dropping later survival conditions yields an upper bound on each of three endpoint-density contributions by convolution of nonnegative subdensities. If the first block has large displacement, its mass jointly with survival is ≤C\sqrt l/y² by the killed second moment and Markov, and the other two blocks' convolution has density ≤C/\sqrt l. Product ≤C/y². If the second block has large displacement, its unconditional mass is ≤Cl/y² by Chebyshev, first block survival mass ≤C/\sqrt l, third unrestricted density ≤C/\sqrt l; product again ≤C/y². If the third block has large displacement, interchange roles of second and third. These estimates can be applied at each given y with its own absolute-value threshold y/3: the endpoint-density integral over the block-sum plane is covered by the three indicated regions, yielding (12). More formally choose a countable rational threshold below y/3, use the standard convolution bound for fixed threshold, then increase thresholds, leaving a common a.e. exceptional set. Constant uniform l,y. In addition \|q_l\|∞≤C/l for all l≥l_0 by (5) (or by one split of survival and unrestricted density).

Second, let k/\sqrt n→x>0. For each fixed integer l≥1, as n→∞,
\[
 n E[q_l(H_k){\bf1}_{T_k=n-l}]\to0.
\tag{13}
\]
This matters if some small convolution density is unbounded, in which case one cannot casually use a uniform density bound for q_l. Condition on the complete vector of positive integer iid durations (\tau_1,\ldots,\tau_k), with realized sum t=n−l. Given these durations, the ladder-height increments are independent with conditional densities (each h_i is a continuous random variable since each S_j has a density). The conditional density of h_i given \tau_i=j is bounded above a.e. by p_j(y)/f_j because the conditioning event has mass f_j and implies S_j=y in distributional calculation. If j sufficiently large then (4),(6) give \|p_j/f_j\|∞≤Cj≤Cn for j≤t. In every duration vector with total t=n−l, for all large n at least one \tau_i exceeds any fixed threshold j_0 because k=O(\sqrt n), so this bound gives a density bound Cn for H_k conditional on the whole duration vector, by convolution with probability distributions.

For typical duration vectors the much sharper bound holds: if at least k/4 durations are 1, the corresponding conditional height laws are all the positive jump distribution with density 2p(y){\bf1}_{y>0}. This distribution has finite nonzero variance and some bounded convolution (its j-fold convolution is dominated by 2^j p_j). Centered uniform density local CLT consequently gives the density of the sum of at least k/4 such heights bounded by C/\sqrt k. Convolving the remaining independent conditional heights retains the bound. The event of fewer than k/4 durations equal1 has probability exp(−c k) by the usual binomial bound (unconditional durations iid, f_1=1/2). Since \int q_l≤1, the typical contribution to (13) is at most n(C/\sqrt k)\Pr(T_k=t)≤C/\sqrt k by (11). The atypical contribution is at most n·Cn·exp(−ck)→0 using the conditional density bound valid on t=n−l. This rigorously proves (13) without bounded p itself.

For l from a fixed large l_0 to \varepsilon n (0<\varepsilon<1/2), these estimates yield
\[
 \limsup_n n \sum_{l_0≤l≤\varepsilon n}
 E[q_l(H_k){\bf1}_{T_k=n-l}]\le C_x\varepsilon.
\tag{14}
\]
Choose c_x>0 sufficiently small so H_k≥c_x\sqrt n fails with probability exp(−c'k), by Chernoff using positive increments and finite positive mean: the Laplace transform has derivative −\mu_H at zero, and k/\sqrt n→x. On H_k≥c_x\sqrt n use (12), giving ≤C_x/n for q_l, and sum \Pr(T_k=n-l)≤C\varepsilon by (11). On H_k<c_x\sqrt n use \sup_{l≥l_0}\|q_l\|∞≤C; the events T_k=n−l for distinct l are disjoint, so the total bad contribution after multiplying n is at most C n e^{-c'k}→0. Equations (13),(14) control all small remaining durations. No large-deviation estimate on h_i above their mean is needed.

## 4. Literal local PMF for a bridge

For integer m≥2 set k=m−1. Exact last-record decomposition under the density bridge is
\[
 p_n(0)P_n^B(R_n=m)
 = E[{\bf1}_{T_k<n} q_{n-T_k}(H_k)].
\tag{15}
\]
Explanation: given last strict ladder time t=T_k and height h=H_k>0, the remaining walk of length l=n−t must stay below h and end at 0. Subtract its position from h; by symmetry its increments have the original law, and its endpoint is h with all partial sums positive (strict versus nonstrict ties have zero bridge probability before n). The endpoint subdensity is q_l(h). This decomposition is justified directly in the product density defining the bridge, splitting at each integer t<n and integrating over h; thus it holds at the canonical endpoint 0, not merely for a.e. conditioned endpoint. For k≥1 the term t=n cannot occur on the bridge because final point zero is not a strict record; the law of H_k has a density, so a.e. choices of q_l representatives are immaterial. Our scaling m/\sqrt n→x>0 has k≥1 eventually.

Fix \varepsilon∈(0,1/2). On T_k≤(1−\varepsilon)n, by (5) uniformly over all such integer l=n−T_k and real h, together with uniform scalar asymptotics for b_l,
\[
 n q_l(h)=
 \frac1{\sigma\sqrt\pi(1-T_k/n)}
 \phi^+\!\left(\frac{h/(\sigma\sqrt n)}{\sqrt{1-T_k/n}}\right)+o(1).
\tag{16}
\]
Indeed n/l is bounded by 1/\varepsilon. The displayed function of the two scaled variables is bounded continuous on u≤1−\varepsilon, except the indicator cutoff at u=1−\varepsilon, where the limiting U_x has no atom, so by (9)
\[
 n E[q_{n-T_k}(H_k){\bf1}_{T_k≤(1−\varepsilon)n}]
 \to \frac{1}{\sigma\sqrt\pi}
 \int_0^{1-\varepsilon}\frac{\phi^+(x/\sqrt{2(1-u)})}{1-u}d_x(u)\,du.
\tag{17}
\]
Equations (13),(14) allow \varepsilon→0 with negligible remaining expectation; the integrand is integrable by the Gaussian exponential at both endpoints for x>0. Since p_n(0)\sim1/(\sigma\sqrt{2\pi n}), (15),(17) give
\[
 \lim \sqrt n P_n^B(R_n=m)
 =\frac{x²}{2\sqrt\pi}
 \int_0^1 [u(1-u)]^{-3/2}
              \exp[-x²/(4u(1-u))]\,du.
\]
For exact evaluation let z=(2u−1)/\sqrt{u(1-u)}, increasing from −∞ to ∞, with dz/du=1/[2(u(1-u))^{3/2}] and z²+4=1/[u(1-u)]. The integral becomes \(2e^{-x²}\int_\mathbb R e^{-x²z²/4}dz=4\sqrt\pi\,e^{-x²}/x\). Thus the limit is \(2x e^{-x²}\), proving the literal Eq (1.23) local law, not merely its distributional version. It holds along any sequence m/\sqrt n→x>0, and therefore uniformly for scaled m in fixed compact subsets of (0,∞) by subsequence compactness. We make no uniform local error estimate all the way to x=0 or infinity.

## 5. Bridge functional convergence and record counts

For completeness establish joint weak convergence independent of the preceding PMF proof. Under the bridge law the density of the first j increments relative to free iid law is
\[
 p_{n-j}(-S_j)/p_n(0).
\tag{18}
\]
For j≤(1−\delta)n with fixed \delta>0, (4) bounds this uniformly by C_\delta. At j=floor(nt) fixed t∈(0,1) the ratio is uniformly approximated by \((1-t)^{-1/2}\exp[-(S_j/(\sigma\sqrt n))²/(2(1-t))]\) with error o(1), using (4) and j/n→t. Free Donsker and bounded continuous change of measure then give convergence of interpolated rescaled bridges restricted to [0,t], to the Brownian bridge restriction by its Gaussian endpoint density ratio. Formula (18) on t=1/2+small constant gives tightness of the first half; by exchangeability of increments conditioned on their sum, reversal of their order under bridge has the same law, and time reversal of positions equals the negative of the partial sums with reversed increments. Thus tightness on the last half follows too. Together these give uniform-topology bridge convergence to B on [0,1]: tightness on two adjacent compact intervals implies global tightness by modulus of continuity (crossing join can be split into two increments), and limits determined on [0,t], t<1, with endpoint zero.

For the free walk uniformly in j≤n, the identity of running maximum with H_{R_j^{free}−1} and strong law (8) give
\[
 \sup_{j≤n}
 \frac{|\max_{i≤j}S_i-\mu_H(R_j^{free}−1)|}{\sqrt n}
 \to0\quad\text{in probability}.
\tag{19}
\]
To see this precisely, restrict R_n^{free}≤C\sqrt n (tight by (6),(7)); the maximum of |H_i−\mu_H i| over i≤C\sqrt n divided by \sqrt n tends to zero by the strong law (finite initial indices negligible, all later normalized errors ≤\eta i). Let C→∞. Formula (18) with \delta>0 transfers (19) to any initial segment j≤(1−\delta)n under bridge. The global Brownian bridge has a.s. unique maximizer \theta∈(0,1); classical Brownian oscillations imply max>0, and uniqueness follows from diffuseness of maxima on separated time intervals (or usual Brownian maximum-time theorem). Under uniform bridge convergence its discrete first-max time divided by n converges to \theta (continuous functions with unique maximizer have continuous argmax under uniform convergence). With probability tending to \(P(\theta<1-\delta)\), all bridge records are made before (1−\delta)n. On that event both record count and running maximum stay constant after this cutoff. Taking \delta↓0 transfers (19) to the full bridge. Linear interpolation changes count by at most1 compared with step values, and maximum interpolation is the same running maximum at grid points with gap controlled by the bridge modulus. Combining with uniform bridge convergence and \mu_H=\sigma/\sqrt2 yields jointly the first two components of (2).

Here is a moment bound sufficient to turn this weak count convergence into all positive integer moment convergence. For free R_l and 1≤k≤l, from (6) and Markov,
\[
 \Pr(R_l≥k+1)=\Pr(T_k≤l)\le \exp(tl) g(e^{-t})^k
 \le \exp(tl-k\sqrt{1-e^{-t}}).
\]
Choose \(t=(k/(4l))²≤1\); since \sqrt{1-e^{-t}}≥\sqrt{t/2}, this yields \Pr(R_l≥k+1)≤\exp(-c k²/l) with an absolute c>0. Under the bridge split into two deterministic consecutive blocks each of length ≤ceil(n/2); every global record after a block start is a strict record relative to the walk in that block from its own initial position. Thus R_n is at most the sum of the two local count variables (counting their initial records, possibly overcounting). Each block's increment law is absolutely continuous wrt iid free law with uniformly bounded density by (18), using exchangeability also for the second block. A union bound gives \Pr_n^B(R_n/\sqrt n>t)≤C e^{-ct²} after adjusting C,c for bounded t, all n large. Therefore all positive integer powers are uniformly integrable. The Brownian bridge maximum has \Pr(M(1)>y)=e^{-2y²}, y≥0, by reflection principle and the endpoint density ratio; hence \sqrt2 M(1) has density in (1), consistent with the now independently proved PMF law. This proves all count moments.

## 6. Record set and ranked ages: deterministic continuity and Brownian regularity

Write \mathcal R_n={j/n: j=0 or j is a strict record} and let K_n=\mathcal R_n∪{1}. We prove the Hausdorff convergence in (2) on any coupling where interpolated rescaled paths converge uniformly to a Brownian bridge sample B (Skorokhod representation on continuous path space provides such a coupling). The running maxima also converge uniformly since the running-max map is 1-Lipschitz in supremum norm.

We first verify the necessary Brownian property: a.s. every contact t with B(t)=M(t) belongs to the support of the increasing Stieltjes measure dM (except the harmless time0 which is included by convention). Equivalently, if a relative neighborhood of t has flat M, then t is not a contact. On any interval [0,b] with b<1, Brownian bridge is absolutely continuous wrt standard Brownian motion, so it suffices to establish there the latter assertion for Brownian motion simultaneously on rational intervals. If M is constant over an open interval and there is a contact in its interior, choose rational u<v within that interval with t∈(u,v). At time u the random level M(u) is measurable. The first hitting time of this level at or after u is a stopping time, is ≤t<v, and by strong Markov Brownian motion immediately exceeds its value after this hitting time, a.s. (including if the hitting time equals u). This contradicts flat M up to v. Countably many rational u,v give the property on all interiors before1. Time0 is a point of immediate positive oscillation and contacts at time1 are absent since B(1)=0<M(1). This proves the claim. Conversely at any point with B<M, by continuity there is a neighborhood in which M is flat (no new maximum). Thus the closed contact set \mathcal R is exactly the support of dM including0.

Every subsequential limit of points j/n in \mathcal R_n is in \mathcal R by uniform convergence, since at each discrete record vertex the interpolated path equals its running max there. Conversely take a contact t>0 and any relative neighborhood of t. It contains subinterval endpoints u<v where M(v)>M(u) by support property. Uniform convergence of the maxima forces discrete record vertices arbitrarily close inside this neighborhood for all sufficiently large n: if no grid record occurred between the first grid time past u and the last before v, their grid running maxima would coincide, contrary to M(v)>M(u) after choosing u,v strictly inside the neighborhood and using convergence and continuity. At t=0 the vertex always belongs. Compactness now gives Hausdorff convergence of \mathcal R_n to \mathcal R (finite ε-net for lower inclusion, subsequence compactness for upper) and thus K_n→K=\mathcal R∪{1}. In particular maximum record-time vertex converges to \theta, giving terminal age/n→1−\theta. This also follows directly from argmax.

The complement gaps of a compact subset K⊂[0,1] containing 0 and1 determine a decreasing sequence of lengths. If K_n→K in Hausdorff distance then each fixed ranked gap length converges. Here are precise details: if the distance is η, each limiting gap (a,b) of length>2η has its middle (a+η,b−η) free of K_n, so lies in a gap of K_n. Near both a and b there are K_n points within η, so its endpoints differ from a,b by at most η and its length by at most2η. Conversely every K_n gap of length>2η has analogous correspondence to a K gap. For any fixed threshold ε>0 and η<ε/4, correspondences for gaps of length>ε are one-to-one unless crossing the near-threshold band ±2η, and distinct such gaps map to distinct gaps (there is a corresponding K_n point between their middle intervals). Hence the sorted lengths converge coordinatewise: for a fixed positive kth length choose ε below it and away from all gap lengths (only finitely many gaps above any positive threshold), then use the finite correspondences; if kth length is zero tails likewise vanish by converse. This handles ties among the lengths, because order rearrangement in a finite list is continuous.

For the Brownian bridge K has zero Lebesgue measure almost surely: for each deterministic t∈(0,1), Brownian motion has probability zero of being its running maximum at t (by reversing increments on [0,t], or ordinary reflection formula for maximum of Brownian motion), and the same for the bridge by its absolute continuity on [0,t]. Fubini then gives |K|=0. Thus all its gap lengths sum to one. K_n is finite so lengths also sum to one exactly. Coordinatewise convergence of nonnegative sequences of total one to a sequence of total one implies ℓ¹ convergence: fix finitely many coordinates carrying ≥1−ε limiting mass, tails then ≤2ε for n large. This proves ranked-age convergence jointly with the path and contact set. One must use endpoint-augmented sets for this argument; the terminal gap is explicitly included. Longest age convergence follows, bounded in [0,1], so all positive integer moments converge.

## 7. Probability the final record is the longest, including tie nullity

Let \theta=max\mathcal R be the a.s. unique global maximum time. It lies in (0,1), and final gap length is 1−\theta>0. We show it almost surely does not equal any completed positive-length gap (a,b) of \mathcal R with b≤\theta. In fact b<\theta: if b=\theta then M stays constant throughout [a,b] (increments only on contact set), and both endpoints contacts, so a<\theta would attain the identical global maximum, contradiction. Thus every such gap admits rational q with b<q<\theta.

Given the past through rational q, enumerate those completed gaps lying wholly before q by choosing rational numbers r in their interiors (the open complement has countably many connected components). Their endpoints and lengths are measurable from that past: they are the nearest past contact points bounding r, with right endpoint already before q. The candidate event \theta=1−(b−a)>q would therefore locate the global maximum in the future at a past-measurable time t∈(q,1). Conditional on the past, the future is a Brownian bridge from B(q) to0. For every fixed t∈(q,1) this future process almost surely has no local maximum exactly at t: on a compact interval around t strictly before1 its law is absolutely continuous wrt Brownian motion begun at B(q), whose right increments immediately take positive values after deterministic t. This conditional probability is zero for the fixed past-dependent value t. The global maximum at that t is in particular a local maximum, so tie probability zero. Taking countable q and r proves no ties involving terminal gap. This argument avoids requiring distinctness among completed gaps themselves.

On the uniform-path coupling K_n→K, terminal gap length converges to 1−\theta. The maximum completed gap also converges to maximum completed limiting gap. For instance, all positive limiting completed gaps have endpoints b<\theta and correspond for large n to nonterminal discrete gaps via the Hausdorff middle-interval argument, since a neighborhood of the larger last contact \theta contains discrete records. Conversely a sequence of completed discrete gaps of lengths bounded away from zero must limit to a completed limiting gap: endpoints in K, right endpoints≤\theta_n→\theta<1, interiors have no K points by Hausdorff lower inclusion, hence a positive gap ending at or before \theta. Such a gap ending at \theta is impossible as above. Thus convergence of maximum completed gaps, with maximum zero if none, follows. Since no tie with terminal gap in limit, indicator of terminal age≥all preceding ages converges almost surely on this coupling. Bounded convergence proves Q_n→Q_*. Combined with ranked ages it gives all the probabilities and means conjectured. To identify Q_* and mean longest, simply apply this universality theorem also to the symmetric exponential jump density, which satisfies every hypothesis; source Eqs (1.24),(1.25) have already computed its limits. This gives exact integral values via prior work, without relying on numerical matching.

## 8. Scope of density regularity and prior review

The source says any symmetric continuous distribution with finite variance. For an arbitrary density, finite variance alone does not ensure a density-defined bridge has a finite canonical normalizer at zero. The condition used here is precisely equivalent to finiteness at some even time and hence holds automatically for the usual bridges defined across all even times. To illustrate the literal pathology, take a nonnegative even C∞ bump density \varphi supported on [−1/4,1/4], positive near0, and place disjoint scaled bumps near ±j, each with total mass a_j/2, a_j proportional to e^{−j}, and width w_j=e^{−j²}. The symmetric mixture p is smooth (locally finite sum), probability density and finite variance since centers grow linearly and masses exponentially decay. For each fixed m≥1 the canonical convolution p_{2m}(0) includes the nonnegative contributions from exactly m bumps at +j and m at −j, each a positive constant (depending m) times a_j^{2m}/w_j, because centers cancel and the rescaled bump's 2m-fold convolution is strictly positive at zero. These contributions diverge when summed over j. Therefore no finite density-normalized bridge at even times exists for this p by the stated convention. This is a definitional limitation, not a claimed counterexample to another possible bridge construction; the theorem covers the complete naturally well-defined density-bridge formulation under finite variance. No stable-flight regime, nonsymmetric increment, or distinct finite-n universality asserted.

Direct primary source arXiv:1505.06053 and its Eq (1.23) local form, conjecture after Eq (1.25), Eq (1.6) age convention, Fig8–10 and exponential values checked December 26, 2026. Caravenna arXiv:math/0406182 Theorem3 and Assumption1 directly checked (conditioned uniform density LLT exactly matches input), classical Sparre Andersen and Donsker, ordinary uniform density local CLT and renewal strong law credited. Related Szabó–Vető arXiv:1510.01152 proves general free record-age Poisson–Dirichlet convergence, and classical Brownian first-hit-conditioned excursion length work (https://statistics.berkeley.edu/sites/default/files/tech-reports/583.pdf) addresses distinct excursions. The 2017 review arXiv:1702.00586 §7 still discusses the finite-variance universality for bridges. Related Chaumont–Doney, *Invariance principles for local times at the supremum of random walks and Lévy processes*, arXiv:0903.3705 (2010), gives general unconditioned record/local-time functional convergence; it is prior to our free count-max relation and is not claimed new here. Its abstract was directly checked and pertains also to positive conditioning, not the three bridge conjecture statements. Classical Brownian bridge max-time and reflection results are prior; no novelty claimed for those. Exact candidate's contribution is the bridge PMF via ladder-height and residual meander endpoint estimates including small residual durations, plus deterministic contact-set transfer and terminal tie argument to give complete age universality.

Conventional searches 'record statistics for random walk bridges conjecture proof universal limit longest record Majumdar', 'record statistics bridge universality Brownian bridge ladder record longest age proof', exact arXiv ID 1505.06053 and author/topic queries targeted to aiXiv, GitHub including Long's repository namespace, World Research State and TrueTuring returned source and adjacent works, no exact later solution indexed. Direct repository and shared-note exact source ID zero before undertaking. Separate specialist nonindexed archive and self-published-gaps prior check requested; no prior certainty, blocked-route bypass, external review, Lean verification or submission.
