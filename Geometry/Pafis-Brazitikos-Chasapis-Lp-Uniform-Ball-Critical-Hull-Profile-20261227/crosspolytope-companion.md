# The cross-polytope endpoint: exact exponential threshold and a non-Gaussian \(\sqrt{n\log n}\) random-hull window

Two independent internal mathematical/source audits passed, 27 December 2026. Companion to the fixed \(1<p<\infty\) ℓp uniform-ball Gumbel-window manuscript; here p=1 has a different leading scale and a one-sided critical profile. No claim for varying p approaching 1. Pafis arXiv:2608.29972, Theorem4.1 (sharp depth–Cramér comparison for uniform convex bodies), Corollary8.10 (known first-order threshold for p>1), https://arxiv.org/pdf/2608.29972; Brazitikos–Chasapis arXiv:2405.07253 Conjecture1 (general sharp threshold, not claimed resolved), https://arxiv.org/pdf/2405.07253. The earlier repository simplex sharp Gaussian threshold based on Frieze–Pegden–Tkocz, including uniform simplex depth and density-at-mean calculation, is prior and explicitly credited. A union of the 2^n orthant simplices would give sufficiency at the threshold below, but not the exact lower threshold or the new critical profile. We use a different exact epigraph partition calculation to see all orthants together.

## 1. Statement

Write μ_n for uniform probability on the ℓ1 unit ball (cross-polytope), and take an infinite iid sample in each dimension. Let M_n(N) be the μ_n-mass of the first N sample convex hull. Put
\[
c_n=n(\log 2+\gamma),\qquad L_n=\sqrt{n\log n},
\]
where γ is Euler's constant, and define the continuous CDF
\[
F(t)=
\begin{cases}
e^{-t^2},&t<0,\\
1,&t\ge0.
\end{cases}
\]
Then
\[
\boxed{\sup_{N\ge1}|M_n(N)-F((\log N-c_n)/L_n)|\to0}
\]
almost surely, uniformly in N along the nested sample sequence, and in every fixed positive L^r of the supremum error. No independence of the different dimensional rows is required. In particular the exponential sample threshold is (2e^γ)^{n+o(n)} and the precise transition is a one-sided stretched window \(\sqrt{n\log n}\), not the \(\sqrt n\) window for the simplex and cube or the order-n Gumbel window for fixed interior p. At log N=c_n+o(L_n) the limiting hull mass is 1; at log N=c_n−aL_n+o(L_n), a>0, it is e^-a². The deterministic core is that at an independent μ_n target X,
\[
\frac{\Lambda_{\mu_n}^*(X)-c_n}{L_n}\Rightarrow -\sqrt E,\qquad E\sim\operatorname{Exp}(1).\tag{1}
\]
The same holds for logarithmic half-space depth, by the cited prior comparison. We make no separate statement about precise expectation/variance asymptotics of the Cramér cost, or fluctuations of centered random hull mass.

## 2. Rescaling and exact Laplace partition formula

Affine depth/Cramér and hull-mass invariance allow replacing the unit ball by
\[
K_n=\{y\in\mathbb R^n:\sum_i|y_i|\le n\},\quad |K_n|=2^n n^n/n!.
\]
Write B(x)=Λ^*(x) for its normalized uniform law. By independent sign flips we may suppose all x_i>0, which holds after reflection almost surely at a uniform target. Let b=n−sum_i x_i be the positive radial slack.

For θ∈R^n and λ>max_i |θ_i| define
\[
Z_i(\theta_i,\lambda)=\int_{\mathbb R}e^{\theta_i y-\lambda |y|}dy
=\frac{2\lambda}{\lambda^2-\theta_i^2}.
\]
On the convex epigraph \(\mathcal E=\{(y,r):r\ge\sum |y_i|\}\) take density proportional to \(\exp(\theta\cdot y-\lambda r)\). Its total integral is \(\lambda^{-1}\prod_i Z_i\), by substituting r=sum |y_i|+s and integrating s≥0. Its r marginal is exactly the law of
\[
S=\sum_i |Y_i|+W,
\]
where Y_i independent with densities \(\exp(\theta_i y-\lambda |y|)/Z_i\), W independent exponential of rate λ. For r>0 its density is
\[
f_{\theta,\lambda}(r)=
\lambda e^{-\lambda r}(\prod_i Z_i)^{-1}
\int_{\sum |y_i|\le r} e^{\theta\cdot y}dy.
\]
In particular the objective at θ satisfies the exact identity
\[
\theta\cdot x-\Lambda(\theta)=\log|K_n|+\theta\cdot x-\lambda n-\sum_i\log Z_i
+\log\lambda-\log f_{\theta,\lambda}(n).\tag{2}
\]
For arbitrary such λ, direct exponential domination on \(K_n\) also gives
\[
\theta\cdot x-\Lambda(\theta)\ge
\log|K_n|+\theta\cdot x-\lambda n-\sum_i\log Z_i.\tag{3}
\]

For every fixed θ there is a unique λ>max|θ_i| such that E S=n. Indeed S is the r marginal of the exponential tilt in r, and differentiation shows d E S/dλ=−Var(S)<0. The derivative and mean finite on this interval by exponential tails. As λ↓max|θ| the mean diverges (one of the asymmetric exponential sides has rate tending to zero or all rates λ↓0 when θ=0); as λ→∞ it tends to zero. Equivalently explicit E|Y_i|=1/(λ−θ_i)+1/(λ+θ_i)−1/λ, plus E W=1/λ verifies both endpoints. Thus existence by continuity.

For this mean-matching λ,
\[
f_{\theta,\lambda}(n)\ge e^{-1}/n.\tag{4}
\]
Important: each |Y_i| need not have a log-concave density! Rather, the **joint** epigraph density is log-concave since its support is convex and its log density affine inside, so its r marginal f is log-concave by Prékopa. It is positive continuous for r>0 and bounded above by λ by the convolution representation with W. Compare its entropy to the exponential density \(n^{-1}e^{-r/n}\): \(E\log f(S)\ge-1-\log n\). The positive part integrable by sup bound; negative part finite by relative entropy against the exponential (the mean finite controls log reference). Jensen for the concave log f yields \(\log f(n)\ge E\log f(S)\), proving (4). This is the density-at-mean device also used in the prior simplex proof, but here the epigraph rather than an equality constraint is essential to include every sign sector.

## 3. Scalar profile and variational bounds

For each w>0 define
\[
s(w)=\frac{\sqrt{1+w^2}-1}{w}\in(0,1),\qquad
h(w)=w(1-s(w))-1-\log s(w).
\]
For x_i>0 and fixed λ, the strictly concave scalar objective \(\theta_i x_i-\log Z_i\) on \(|\theta_i|<\lambda\) has unique maximum at \(\theta_i=\lambda s(\lambda x_i)\), since \(w=2s/(1-s^2)\). Substitution yields exactly
\[
\sup_{|\theta_i|<\lambda}(\theta_i x_i-\log Z_i)
=\lambda x_i-1-\log x_i-h(\lambda x_i).
\tag{5}
\]
This follows from \(w(1-s^2)=2s\) and the log normalization. Elementary expansion or derivative gives
\[
h'(w)=1-\sqrt{1+w^{-2}}<0,\quad
h(w)\sim 1/(2w)\quad(w\to\infty),\quad
h(w)=-\log(w/2)-1+o(1)\quad(w\downarrow0).
\]
Indeed derivative by the envelope theorem is \(1-1/w-s(w)\), equal to the expression displayed; it can also be obtained by differentiating the explicit formula. The large-w limit follows from \(s=1-w^{-1}+\tfrac12 w^{-2}+O(w^{-4})\) and expansion of log s. Hence h>0, monotonically decreasing to zero, and \(\int_0^\infty h(u)^2du<\infty\).

Write
\[
D_n(x)=\log|K_n|-n-\sum_i\log x_i,\quad
P_x(\lambda)=\lambda b+\sum_i h(\lambda x_i),\quad
A(x)=\inf_{\lambda>0} P_x(\lambda).
\]
By (3),(5), evaluating λ freely and θ maximizing separately at that λ,
\(B(x)\ge D_n(x)-A(x)\).
Conversely, for every θ choose its unique mean-matching λ, use (2),(4), then (5). Taking the supremum over θ and bounding by the unrestricted supremum over λ gives
\[
D_n(x)-A(x)\le B(x)\le
D_n(x)+1+\log n+\sup_{\lambda>0}[-P_x(\lambda)+\log\lambda].
\tag{6}
\]
No minimax interchange is claimed: both are separate rigorous inequalities, one may use any λ in the lower bound and only mean-matching λ in the upper, which is enlarged to all λ afterwards. On b∈[a,A_0]⊂(0,∞) and A(x)≤n, for λ≤n² the last sup integrand is ≤−A(x)+2log n. For λ>n², h positive gives ≤−aλ+logλ≤−a n²/2 for all large n, hence also ≤−A(x)+2log n. Thus
\[
B(x)=D_n(x)-A(x)+O(\log n)\tag{7}
\]
on those events, uniformly over x. The next section will show A(x)=O_p(L_n), so their probability tends arbitrarily close to one upon taking a small, A_0 large. We use capital A(x) for the minimum and A_0 for fixed upper slack bound.

## 4. Independent target distribution and exact loss asymptotics

A uniform point on K_n has independent uniform signs; its absolute coordinates admit
\[
x_i=t_n Z_i,\qquad t_n=R_n n/\sum_j Z_j,\qquad R_n=U^{1/n},
\]
where Z_i iid unit exponentials, U independent uniform(0,1). This is standard simplex cone and radial representation, also immediate from Gamma product variables normalized to the simplex and radius CDF r^n. It follows t_n→1, \(b=n(1-R_n)\Rightarrow E=-\log U\), a unit exponential. In fact n log R_n=−E exactly. The scalar exponential has E log Z=−γ, finite log variance π²/6. By elementary second moment bounds and S_n=sum Z_i=n+O_p(sqrt n), we get
\[
-\sum_i\log x_i
=-\sum_i\log Z_i-n\log t_n
=n\gamma+O_p(\sqrt n).
\]
Here \(n\log t_n=-E+n\log(n/S_n)=O_p(\sqrt n)\). Stirling gives \(\log|K_n|=n(\log2+1)+O(\log n)\); thus \(D_n(x)=c_n+O_p(\sqrt n)=c_n+o_p(L_n)\).

We now prove the nontrivial penalty limit
\[
A(x)/L_n-\sqrt b\ \longrightarrow 0\quad\text{in probability}.\tag{8}
\]
For a unit exponential Z and λ→∞, substitution and the properties of h show
\[
E h(\lambda Z)=\lambda^{-1}\int_0^\infty h(u)e^{-u/\lambda}du
\sim\frac{\log\lambda}{2\lambda},\qquad
E h(\lambda Z)^2\le\lambda^{-1}\int_0^\infty h(u)^2du=O(1/\lambda).
\tag{9}
\]
For the first equivalence, h integrable near zero, and on [1,λ] the integral of h is asymptotic to (1/2)logλ by the tail equivalent. The error from replacing e^-u/λ by 1 on [1,λ] is at most C λ^-1∫_1^λ (u/u)du=O(1) using h(u)≤C/u. The tail beyond λ is bounded by C∫_1^∞e^-v/v dv after scaling. This proves the exact 1/2 coefficient, which comes from moderately small exponential coordinates, not a finite-mean approximation to 1/x_i.

For each c>0 fixed, at λ=c L_n, independence and (9) yield
\[
\frac{\sum_i h(c L_n Z_i)}{L_n}\ \longrightarrow\frac1{4c}
\quad\text{in probability}.
\]
Mean tends to 1/(4c) since \(L_n^2=n\log n\) and log(cL_n)/log n→1/2; variance after division by L_n² at most C n/(L_n^3)→0. The convergence is uniform on every compact positive interval of c by monotonicity of h in its argument: bound each c between adjacent fixed grid values, use finite simultaneous convergence at grid points then uniform continuity of 1/(4c). It also holds with Z_i replaced by x_i=t_n Z_i: apply the uniform convergence on an enlarged constant interval and evaluate at c t_n, using t_n→1. No independence of the normalized x_i is needed.

Consequently on every compact c interval,
\[
P_x(c L_n)/L_n= cb+\frac1{4c}+o_p(1)
\tag{10}
\]
uniformly, with b random. To justify minimization over the entire positive line, fix event b∈[a,A_0]; for c large the linear term alone ≥a c. Choose C sufficiently large that a C>A_0+2. For c very small, h monotonic yields \(\sum_i h(cL_n x_i)/L_n\ge\sum_i h(c_0L_n x_i)/L_n\to1/(4c_0)\) when c≤c_0; choose c_0 small enough that 1/(4c_0)>A_0+2. In contrast the value at c=1 is b+1/4+o_p(1)≤A_0+1 with probability tending to one on this event. Thus the minimum lies in [c_0,C] with probability tending to one there. Enlarge the compact if necessary to contain all \(c_*(b)=1/(2\sqrt b)\) for b∈[a,A_0]. The minimum of \(cb+1/(4c)\) over c>0 is exactly sqrt b at c_*(b). Equation (10) therefore proves (8) on the compact slack event, and exhaustion using b⇒Exp(1) proves (8) unrestricted. In particular A(x)=O_p(L_n) and A(x)≤n with probability tending to one.

Use (7),(8) and \(D_n(x)=c_n+o_p(L_n)\) on each compact slack event, then exhaustion again:
\[
(B(x)-c_n)/L_n=-\sqrt b+o_p(1)\Rightarrow-\sqrt E .
\]
This is (1). The one-sided support and exact window reflect optimization of the tradeoff between radial slack cost λ b and the aggregate signed-sector cost \(n\log\lambda/(2\lambda)\). An uncorrected simplex sector estimate cannot produce this window.

## 5. Transfer and exact prior scope

Pafis's direct arXiv:2608.29972 Theorem4.1 bounds \(0\le -\log q_n(x)-B(x)\le\tfrac12\log n+C\) on the interior of every uniform convex body. Since log n=o(L_n), the depth law also tends to -sqrt E. Its CDF F is continuous even at zero. The all-N transfer follows directly from the same argument used in the audited BC log-concave manuscript and the companion p-interior ball manuscript. To repeat succinctly: for fixed target x of positive depth q, first capture time T satisfies P(T≤m)≤mq by the halfspace union bound, and P(T>m)≤2^-floor(m/k) where k=ceil(3n/q) by Hayakawa–Lyons–Oberhauser arXiv:2101.04250v2 Theorem16 (independent sample blocks). Let omega=-log q and h_n=10 log(n+1). Integer roundings give P(log T<omega−h_n)≤e^-h_n and P(log T>omega+h_n)≤2^-floor[(n+1)^10/(2(3n+1))]. The measure-zero boundary can be discarded. Integrate over targets to get exceptional random mass E_n with E E_n=O(n^-10), hence E_n≤n^-2 eventually a.s. by Markov and Borel–Cantelli. For all integer N at once, hull mass lies between deterministic depth CDF at log N±h_n, with errors E_n. Normalized depth CDF converges uniformly to F by continuity and weak convergence; since h_n/L_n→0, shifts vanish uniformly. This proves the claimed all-N a.s. profile and boundedness gives all fixed L^r. 

The live source/priority check read Pafis Proposition8.9/Corollary8.10 explicitly p>1; source does not address p=1 in that conclusion. Earlier Frieze–Pegden–Tkocz simplex source and same-program exact simplex Gaussian theorem use all-positive simplex mass with γ threshold; applying to 2^n orthants only implies enough samples above log2+γ, no lower threshold, no exact window. Indexed cross-polytope random convex hull volume threshold / Cramér depth searches retrieved primarily random projections and neighborliness (distinct object) or other uniform balls but no matching actual cross-polytope uniform sampling profile. Current repo broad cross-polytope/half-space/depth and exact Pafis ID search showed simplex, Dirichlet, block-beta, discrete product work, not matching p1 endpoint. No exhaustive priority certificate. This is a same-program extension, not an extra original conjecture count. The result concerns uniform volume sampling in the cross-polytope, not projecting vertices or sampling only from its boundary.
