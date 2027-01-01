# Exponential Gaussian bandit pools: exact attainable radial spectra and covariance design budgets

Blake Stone — 1 January 2027

## 1. Model and principal findings

Manikantan and Bhattacharjee [1, Definition 4.1, Theorems 5.1–5.2, 7.2] study adaptive Gaussian candidate pools of size $K_d$, with vectors $N(0,I_d/d)$, and prove a policy-uniform Marchenko–Pastur limit whenever $\log K_d=o(d)$. They show this scale is sharp: largest-norm selection at $K_d=\lceil e^{\kappa d}\rceil$ produces a rescaled Marchenko–Pastur law, with scale the unique $r_+>1$ solving $(r_+-1-\log r_+)/2=\kappa$. Their result does not describe the entire family of attainable exponential-pool radial spectra or covariance synthesis.

We use their conventions: $n=n_d$ rounds, $n/d\to\gamma\in(0,\infty)$, each round a fresh pool of $K_d$ independent candidates $x_{ta}\sim N(0,I_d/d)$, independent of the past, and a randomized causal selection of one actual candidate. The selected design is the $d\times n$ matrix of columns $x_t$, and $G_d=\sum_{t=1}^n x_tx_t^{\mathsf T}$. Let $L_G$ be its eigenvalue probability empirical measure (including zero eigenvalues). Assume
\[
 \frac{\log K_d}{d}\longrightarrow\kappa>0,\qquad
 I(r)=\frac{r-1-\log r}{2}.
 \tag{1}
\]
Let $r_-<1<r_+$ be the two roots $I(r)=\kappa$, and $J_\kappa=[r_-,r_+]$.

We prove:

1. **Complete radial spectral range.** For policies whose choice in the current round uses only the current candidate radii (and arbitrarily uses all past directions, observations, rewards and independent random seeds), every deterministic limiting bulk law is of the form $\mathfrak P_\gamma(H)$ for a probability law $H$ on $J_\kappa$. Every such $H$ is attainable, even by independent radius-only policies. The map $H\mapsto\mathfrak P_\gamma(H)$ is injective. Here $\mathfrak P_\gamma$ is the weighted Gaussian sample-covariance limit, defined by the Stieltjes equation below. In fact the selected bulk tracks the corresponding empirical radius law uniformly, even when future selected radii depend on earlier selected directions. This dependence is the reason that simply conditioning on the whole radial array would be incorrect.
2. **Exact covariance budget.** For arbitrary causal policies, not necessarily radial, the conditional Gaussian-scaled second moment matrix $C_t$ of a selected column obeys
\[
 \frac12(\operatorname{tr}C_t-\log\det C_t-d)\le\log K_d.
\]
The same bound holds for any averaged conditional second moments and for the normalized expected Gram matrix $d\,\mathbb E G_d/n$. Conversely any sequence of positive covariance matrices with spectra in a fixed compact subset of $(0,\infty)$ and asymptotic normalized cost at most $\kappa$ can be approached by the normalized expected Gram matrices of actual pool-selection policies, and the corresponding Gaussian covariance bulk can be synthesized. Strict cost slack yields a stronger statement: the law of the complete selected design, not just its bulk, approaches the law of the independent target Gaussian design in total variation.
3. **Exact one-column critical crossover.** For Gaussian target $N(0,\Sigma_d)$ in units scaled by $\sqrt d$, define $D_d$ and $V_d$ as its likelihood-information mean and variance relative to $N(0,I_d)$. With uniformly bounded positive spectra and $V_d\to\infty$, the minimal total variation error of selecting one candidate from the pool converges to $1-\Phi(b)$ whenever $(\log K_d-D_d)/\sqrt{V_d}\to b\in\mathbb R\cup\{\pm\infty\}$. This is a Gaussian information-spectrum consequence of the approximate rejection-sampling method of Block–Polyanskiy [2], which is explicitly credited, not a new general sampling lower-bound technique.

The radial classification concerns a specified class of current-round selectors, not a claim that arbitrary direction-dependent rules have this same bulk range. The covariance budget is a constraint on second moments, not a claimed characterization of all possible empirical spectra of arbitrary policies. No claims about reward learning, regret, hardware measurements, or finite-sample computation efficiency are made.

## 2. Deterministic weighted sample covariance: uniform version

For a probability measure $H$ supported in a fixed compact interval $[a,b]\subset(0,\infty)$, write $\mathfrak P_\gamma(H)$ for the limiting eigenvalue measure of
\[
 \frac1d Y W Y^{\mathsf T},\qquad
 Y\text{ a }d\times n\text{ matrix of independent standard real Gaussians},
 \quad W=\operatorname{diag}(w_1,\ldots,w_n),
 \tag{2}
\]
when $w_j\in[a,b]$ are deterministic and $H_W=n^{-1}\sum_j\delta_{w_j}\Rightarrow H$. It has Stieltjes transform $m(z)=\int(\lambda-z)^{-1}d\mathfrak P_\gamma(H)(\lambda)$, for $\operatorname{Im}z>0$, uniquely determined in the upper half-plane by
\[
 z=-\frac1{m(z)}+\gamma\int\frac{w}{1+w m(z)}\,dH(w).
 \tag{3}
\]
This is the classical weighted sample covariance / free compound Poisson limit, with normalization appropriate to the $d\times d$ Gram matrix in [1]. In particular $\mathfrak P_\gamma(\delta_r)$ is the law of $r$ times their Marchenko–Pastur law of mean $\gamma$. We need a uniform-in-the-entire-weight-array version, because the weights in our application can depend on past directions.

For clarity, (3) and the deterministic-array limit follow directly from a standard leave-one-out argument. Let $Z=Y/\sqrt d$, $R=(ZWZ^{\mathsf T}-z I)^{-1}$, $m_d=d^{-1}\operatorname{tr}R$. Write $R^{(j)}$ for the resolvent with the $j$th column contribution removed, and $q_j=z_j^{\mathsf T}R^{(j)}z_j$, where $z_j$ is the $j$th column of $Z$. For each deterministic weight array the independent Gaussian formula gives
\[
 \mathbb E|q_j-d^{-1}\operatorname{tr}R^{(j)}|^2\le \frac{C_z}d.
\]
This is the Gaussian quadratic-form variance bound conditional on all columns except $j$; for a complex symmetric matrix use real and imaginary parts or the complex second-moment formula. A rank-one change bounds the difference of normalized resolvent traces by $C_z/d$, by eigenvalue interlacing (or integrating the rank-one difference of empirical distribution functions). Thus $\frac1n\sum_j|q_j-m_d|\to0$ in probability, uniformly in each fixed deterministic choice. The exact rank-one resolvent formula yields
\[
 1+z m_d=\frac1d\sum_j \frac{w_j q_j}{1+w_j q_j}.
 \tag{4}
\]
There is no small-denominator problem: for any Stieltjes transform $q$ of a positive finite measure supported on $[0,\infty)$, $\operatorname{Im}(zq)\ge0$, since $\operatorname{Im}[z/(\lambda-z)]=\lambda\operatorname{Im}z/|\lambda-z|^2\ge0$. This applies to $q_j$ and $m_d$, and hence $|1+wq|\ge\operatorname{Im}z/|z|$ for $w\ge0$. Substitution in (4) gives an error tending to zero in probability. Expected traces give tightness; alternatively the Gaussian operator norm bound below gives compact spectral support with probability tending to one. Any subsequential Stieltjes limit therefore is a probability transform with positive imaginary part and satisfies (3).

Uniqueness of the solution in the upper half-plane follows by taking imaginary parts in (3):
\[
 \frac1{|m|^2}-\gamma\int\frac{w^2}{|1+wm|^2}\,dH(w)
 =\frac{\operatorname{Im}z}{\operatorname{Im}m}>0.
\]
If $m_1\ne m_2$ were two upper-half-plane solutions, subtracting (3) and dividing by $m_1-m_2$ would give
\[
 \frac1{m_1m_2}=\gamma\int\frac{w^2}{(1+wm_1)(1+wm_2)}\,dH(w),
\]
which contradicts the two strict inequalities and Cauchy–Schwarz. This proves the deterministic weighted limit. It also proves continuity of $H\mapsto\mathfrak P_\gamma(H)$ for weak convergence on $[a,b]$: compactness of the corresponding law family, the same equation, and uniqueness identify every subsequential limit. Compact support may be bounded by the Gaussian matrix norm times $b$, with a fixed deterministic bound depending on $\gamma$ and $b$.

We prove the stronger estimate
\[
 \sup_{w\in[a,b]^n}
 d_{\rm BL}\left(L_{YWY^{\mathsf T}/d},\,\mathfrak P_\gamma(H_W)\right)
 \longrightarrow0\quad\text{in probability},
 \tag{5}
\]
where $d_{\rm BL}$ is the bounded-Lipschitz probability distance. In fact it holds in $W_1$ in probability. All weight vectors in this supremum are compared on the same Gaussian matrix.

For a fixed $z$ in the upper half-plane the map $Y\mapsto m_d(z)$ is globally Lipschitz with constant at most $C_{a,b,z}/d$ in the Euclidean norm on the $dn$ unscaled Gaussian entries. To prove this, let $X=YW^{1/2}/\sqrt d$, then for real perturbations
\[
 dm_d=-\frac1d\operatorname{tr}\left(R^2(dX\,X^{\mathsf T}+X\,dX^{\mathsf T})\right).
\]
The matrix gradient has Euclidean norm at most
\[
 \frac{2\sqrt b}{d\sqrt d}\|R^2X\|_{\rm F},\qquad
 \|R^2X\|_{\rm F}^2
 =\sum_{i=1}^d\frac{\lambda_i}{|\lambda_i-z|^4}\le C_z d.
\]
The last inequality holds uniformly since $\lambda\ge0$ and the displayed scalar function is bounded. Thus the gradient bound is uniform even for large $Y$. Apply real Gaussian concentration separately to real and imaginary parts:
\[
 \mathbb P\big(|m_d(z)-\mathbb E m_d(z)|>\delta\big)
 \le 4e^{-c_z d^2\delta^2}.
 \tag{6}
\]

For a fixed mesh $\eta>0$, cover $[a,b]^n$ in maximum norm by at most $(1+(b-a)/\eta+1)^n$ deterministic grid points. Since $n=O(d)$, the grid size grows only exponentially in $d$ while (6) decreases exponentially in $d^2$ for fixed $\delta>0$. A union bound yields concentration simultaneously at every grid point. To transfer to arbitrary weights, the resolvent identity and trace-ideal bound give
\[
 |m_{W}(z)-m_{W'}(z)|
 \le\frac{\|Z(W-W')Z^{\mathsf T}\|_1}{d(\operatorname{Im}z)^2}
 \le\frac{\|W-W'\|_{\rm op}}{d(\operatorname{Im}z)^2}
                 \operatorname{tr}(ZZ^{\mathsf T}).
 \tag{7}
\]
For the last inequality one may sum the rank-one column contributions with absolute weights. The normalized trace on the right converges in probability and mean to $\gamma$, so the transfer costs $O(\eta)$ uniformly, including for the deterministic expectation.

We also have uniform deterministic convergence
\[
 \sup_{w\in[a,b]^n}\left|\mathbb E m_d(z)-m_{\mathfrak P_\gamma(H_W)}(z)\right|\to0.
 \tag{8}
\]
If not, choose a violating deterministic sequence of weight arrays. Their empirical laws have a weakly convergent subsequence by compact support. The deterministic weighted limit and boundedness of Stieltjes transforms imply convergence of their averaged transform, and continuity of the map defined by (3) gives the same limiting transform for $\mathfrak P_\gamma(H_W)$, a contradiction. Equations (6)–(8), followed by $\eta\downarrow0$, give uniform convergence of Stieltjes transforms in probability at each fixed nonreal $z$.

For passage to measures, the largest singular value of $Y/\sqrt d$ is bounded in probability by a fixed constant since $n/d$ is bounded. One elementary proof uses a fixed-radius net on the two Euclidean unit spheres, union bounds on the $N(0,1/d)$ bilinear forms and the usual net-to-norm estimate; a sufficiently large constant beats the exponential net sizes. Hence all spectra in (5) lie in a common bounded interval with probability tending to one, and so do their deterministic limits. A finite subcollection of nonreal Stieltjes tests controls any given bounded-Lipschitz tolerance on this compact family: otherwise take probability subsequences with equal transforms on a countable dense nonreal set but separated weak distance, contradicting determination by the transform. This proves (5). Since $W_1$ and weak convergence induce the same topology on a fixed compact support, it also gives the stated uniform $W_1$ version. The suprema in question are measurable by continuity of the matrix and limiting-measure maps on the compact weight cube.

Finally the transform map is injective. If $\mathfrak P_\gamma(H)=\mathfrak P_\gamma(H')$, then (3) yields
\[
 \int\frac{w}{1+w m(z)}\,dH(w)=
 \int\frac{w}{1+w m(z)}\,dH'(w).
\]
As $z=iR\to i\infty$, the nonzero $m(z)$ approaches zero. The two analytic functions of $m$ near zero therefore coincide by the identity theorem (there is a sequence of distinct values accumulating at zero since $m(iR)\sim i/R$). Their Taylor coefficients are all positive power moments of $H,H'$ up to alternating signs. The zeroth moment is one for both, so polynomial density on the compact interval proves $H=H'$. This injectivity is useful for determining the selected norm law from its deterministic bulk spectrum.

## 3. Exact radial law set for exponentially many arms

A norm-based current-round policy is a causal rule whose selected index is measurable with respect to the full past, fresh independent seeds, and the current set of squared radii $\|x_{ta}\|^2$, but not the current candidate directions. The past may include arbitrary direction-dependent rewards or earlier observations. Write its selected column as
\[
 x_t=\sqrt{w_t}\,u_t,\qquad w_t=\|x_t\|^2,\quad \|u_t\|=1.
\]
Gaussian polar coordinates show that all current candidate directions are independent uniform vectors on the unit sphere, independent of the current radii and the past. Conditional on the selected index and the information used for selecting it, $u_t$ is therefore fresh uniform. By induction the selected directions $(u_t)_{t\le n}$ are iid sphere-uniform, even though the entire weight array $(w_t)$ can depend on these directions via future decisions.

The squared radius of a single candidate is $\chi_d^2/d$. Its large-deviation rate on $(0,\infty)$ is (1): in particular for any fixed open interval around any $r$ its probability has logarithmic rate at least the negative infimum of $I$ on that interval, and the corresponding closed tail upper follows from Chernoff. A direct proof is the Gaussian exponential change of variance used by [1, Appendix C.1]: under variance $r$ the normalized radius concentrates at $r$, and the Gaussian likelihood ratio on a small radius window has exponent tending to $-I(r)$. The same proof applies below and above one. Chernoff on both sides gives the matching upper bounds. By monotonicity of $I$ on $(0,1)$ and $(1,\infty)$, for any sufficiently small fixed $\varepsilon>0$ the probability of any candidate radius outside $[r_- -\varepsilon,r_++\varepsilon]$ over $nK_d$ candidates is at most $\exp(-c_\varepsilon d)$ for all large $d$. Thus for every fixed neighborhood of $J_\kappa$, all selected weights lie there with probability tending to one, **for every policy**, radial or not. In particular one fixed positive compact interval $[a,b]$ contains all selected weights with probability tending to one.

For our radius-only current-round policies, couple the iid directions $u_t$ with additional independent radii $s_t\sim\chi_d^2/d$ by setting $z_t=\sqrt{s_t}u_t$. The resulting columns are iid $N(0,I_d/d)$, with Gaussian matrix $Z$. We do not assume $Z$ is independent of the selected weights, which may depend on the earlier directions. The additional $s_t$ satisfy $\max_{t\le n}|s_t-1|\to0$ in probability by both-sided Chernoff and $n=O(d)$. The exact relation between the selected Gram matrix and the Gaussian comparator on the same directions is
\[
 G_d=\sum_t w_t u_tu_t^{\mathsf T},\qquad
 ZWZ^{\mathsf T}=\sum_t w_t s_t u_tu_t^{\mathsf T}.
\]
On the event all weights are bounded by $b$,
\[
 \frac1d\|G_d-ZWZ^{\mathsf T}\|_1
 \le\frac{bn}{d}\max_t|s_t-1|\longrightarrow0
 \quad\text{in probability}.
 \tag{9}
\]
The Hermitian eigenvalue trace-norm perturbation inequality (sum of absolute eigenvalue differences in sorted order is at most the trace norm) therefore gives the same upper bound for the empirical $W_1$ distance. Applying the uniform theorem (5) on this coupled Gaussian matrix proves
\[
 W_1\big(L_{G_d},\,\mathfrak P_\gamma(H_d)\big)
 \longrightarrow0\quad\text{in probability},
 \qquad H_d=\frac1n\sum_t\delta_{w_t}.
 \tag{10}
\]
Weights outside the fixed compact interval can be arbitrarily truncated for purposes of the uniform assertion, since the event of any such weight tends to zero. Thus (10) is rigorous even for weights depending on the entire prior trajectory of selected directions.

The possible deterministic limits now have the claimed description. Any subsequential limit in probability of $H_d$ is supported on $J_\kappa$, by the uniform radius bounds. Conversely if $L_{G_d}$ converges in probability to a deterministic measure, then compactness and (10) imply the limit must be $\mathfrak P_\gamma(H)$ for some $H$ supported on $J_\kappa$: any weak subsequential distribution of $H_d$ is supported on that compact measure set and its image by the continuous map is a point mass at the claimed deterministic limit. Injectivity proved above then implies $H_d$ itself converges in probability to the unique such $H$. Equivalently, if the distance from the preimage set failed to vanish, choose subsequences in the compact family and use continuity to contradict the deterministic bulk convergence. More generally, random subsequential radius-law limits push forward under the same map by (10).

To attain an arbitrary fixed $H$ on $J_\kappa$, independently draw a desired squared radius $R_t$ of law $H$ in each round (using a fresh seed) and select the candidate whose squared radius is closest to $R_t$, breaking ties by a fixed index rule. For any fixed tolerance $\varepsilon>0$, choose finitely many open intervals inside the strict rate region $I(r)<\kappa$ such that every desired $r\in J_\kappa$ is within $\varepsilon$ of every point in at least one interval. This is possible by compactness, taking intervals near the endpoints on their interior side. Each interval has single-candidate probability at least $\exp(-(\kappa-\eta)d)$ for some common $\eta>0$ and all sufficiently large $d$ by the lower large-deviation bound. The probability any such interval is missing from any of the $n=O(d)$ pools is at most a finite multiple of $n\exp(-\exp(\eta d/2))\to0$. Therefore $\max_t|w_t-R_t|\to0$ in probability. The iid empirical law of the $R_t$ converges weakly in probability to $H$; the discrepancy bound gives the same for $H_d$. Equation (10) yields the desired limiting bulk. Endpoint masses are allowed: using nearby interior windows supplies them in the limit without needing a positive probability of an exact endpoint radius. Thus the attainable set in Section 1 is exact.

## 4. Covariance synthesis at an entropy budget

Now allow arbitrary current-round direction-dependent as well as history-dependent policies. Put $y_t=\sqrt d\,x_t$, so the candidate law is $P=N(0,I_d)$. For each conditional past and independent current policy seed, let $\nu_t$ be the selected vector law. As in [1, proof of Theorem 5.11], any Borel set $A$ obeys
\[
 \nu_t(A)\le \mathbb P(\exists a:y_{ta}\in A)\le K_d P(A),\qquad
 D_{\rm KL}(\nu_t\|P)\le\log K_d .
 \tag{11}
\]
The bound holds for conditional selection rules even if they are highly nonlinear. All moments needed below are finite by domination; the conditional second moment $C_t=\int yy^{\mathsf T} d\nu_t$ is positive definite since $\nu_t$ is absolutely continuous with respect to the nondegenerate Gaussian law and cannot be supported on a proper subspace.

For any law $\nu$ with finite entropy relative to $P$ and positive definite second moment matrix $C$, let $Q_C=N(0,C)$. The log-density ratio $\log(dQ_C/dP)$ is a quadratic plus a constant, so its expectation under $\nu$ equals its expectation under $Q_C$, regardless of a possible nonzero mean of $\nu$. Consequently the exact identity
\[
 D_{\rm KL}(\nu\|P)
 =D_{\rm KL}(\nu\|Q_C)+D_{\rm KL}(Q_C\|P)
 \ge J(C):=\frac12(\operatorname{tr}C-\log\det C-d)
 \tag{12}
\]
holds. The entropy quantities are finite here by (11) and finite second moments. This is the Gaussian entropy extremal property in a form using the second moment, rather than assuming the policy-centered covariance. Combining (11),(12) yields the claimed conditional budget. The function $J$ is convex on positive definite matrices by convexity of $-\log\det$. Jensen gives the same budget for averaged conditional second moments and in particular
\[
 J\left(\frac d n\mathbb E G_d\right)\le\log K_d .
 \tag{13}
\]
The latter follows since $\frac d n\mathbb E G_d=n^{-1}\sum_t\mathbb E C_t$. Thus if their deterministic eigenvalue laws converge weakly to some $H$, lower semicontinuity and nonnegativity of $I$ give the necessary condition
\[
 \int I(r)\,dH(r)\le\kappa,
 \tag{14}
\]
with $I(0)=+\infty$. This necessity need not imply a corresponding bound on the actual random Gram eigenvalues, which differ from those of its expectation even in unselected designs.

We next construct sharp Gaussian targets under strict slack, using the approximate rejection-sampling mechanism in [2] (Theorem 3 proof and Lemmas 29,32). For any positive definite $\Sigma_d$, set
\[
 Q=N(0,\Sigma_d),\qquad \Lambda(y)=\log(dQ/dP)(y).
\]
Under $Q$, after orthogonal diagonalization, with iid standard Gaussians $g_i$ and eigenvalues $\sigma_i$ of $\Sigma_d$,
\[
 \Lambda=\frac12\sum_{i=1}^d ((\sigma_i-1)g_i^2-\log\sigma_i),\quad
 D_d=\mathbb E_Q\Lambda=J(\Sigma_d),\quad
 V_d=\operatorname{Var}_Q\Lambda=\frac12\sum_i(\sigma_i-1)^2 .
 \tag{15}
\]
If $\sigma_i$ lie in a fixed positive compact interval, their coefficients $\sigma_i-1$ are uniformly bounded, and the centered independent quadratic terms have uniform exponential moments near zero. Directly using $\mathbb E e^{s(g_i^2-1)}=e^{-s}(1-2s)^{-1/2}$, whose logarithm is at most $Cs^2$ for $|s|\le1/4$, gives
\[
 Q(|\Lambda-D_d|>u)\le 2\exp[-c\min(u^2/d,u)]
 \tag{16}
\]
for constants depending on that interval.

For threshold $b_d$ let $A=\{\Lambda\le b_d\}$. Independently for each candidate $y_a$ draw a uniform seed and accept it with probability
\[
 e^{-b_d}e^{\Lambda(y_a)}\mathbf1_A(y_a),
\]
which is at most one. Select the first accepted candidate, or the first candidate if no acceptance occurs. A single acceptance probability is $e^{-b_d}Q(A)$, and conditional on at least one acceptance the selected candidate law is exactly $Q(\cdot|A)$ (sum the geometric prefix probabilities; the accepted candidate's law is this normalized tilted law). Hence the one-column error is bounded by
\[
 \operatorname{TV}(\nu_{\rm sel},Q)
 \le Q(A^c)+\exp[-K_d e^{-b_d}Q(A)] .
 \tag{17}
\]
This procedure always selects an actual member of the pool. It need not be computationally efficient at exponential pool sizes; it is an attainable statistical law.

If $\limsup D_d/d<\kappa$, choose a fixed $c_*>0$ with $D_d+c_*d\le\log K_d-c_*d$ eventually, and take $b_d=D_d+c_*d$. By (16) the first term of (17) is exponentially small in $d$, and the second is smaller still. Using this independent policy in each fresh round gives a complete selected design law within $n$ times this error of the iid target Gaussian design, by independent maximal couplings or the product total variation inequality. Since $n=O(d)$, the full design total variation distance tends to zero, indeed exponentially.

The normalized expected Gram matrix also approaches $\Sigma_d$ in operator norm. On a successful coupling where the two column vectors (scaled by $\sqrt d$) agree the second-moment discrepancy is zero. On its complementary event, the norm of their outer-product difference is at most the sum of their squared norms. Cauchy–Schwarz bounds its expectation by
\[
 [\,2(\mathbb E\|y_{\rm sel}\|^4+\mathbb E_Q\|y\|^4)\,]^{1/2}
       \operatorname{TV}(\nu_{\rm sel},Q)^{1/2}.
\]
The target fourth moment is $O(d^2)$ by bounded eigenvalues. The selected vector norm is at most the pool maximum in every realization, whose squared radius in the original scaling has bounded second moment uniformly in $d$ by the same chi-square tail bound as [1, Appendix C.1]. For completeness, at sufficiently large $r$, $I(r)\ge r/4$, so for the maximum squared norm divided by $d$, the union bound is $\le e^{d(\kappa+1-r/4)}$ for large $d$, bounding all fixed moments uniformly. The above estimate is therefore $O(d)e^{-cd}\to0$. This proves operator-norm second-moment realization with strict slack.

The closed limiting budget is attainable as well for bounded-spectrum targets. Suppose $\limsup D_d/d\le\kappa$. If $D_d/d\le\kappa/2$ eventually, no modification is needed. Otherwise in the dimensions where the cost is at least $\kappa/2$, replace $\Sigma_d$ by
\[
 \Sigma'_d=(1-\eta_d)\Sigma_d+\eta_d I
\]
with $\eta_d\downarrow0$ chosen slowly enough to dominate the positive excess of $D_d/d$ over $\log K_d/d$ and also satisfy $d\eta_d^2/\log d\to\infty$. Since $\log K_d/d\to\kappa$, that excess tends to zero along any dimensions with $D_d/d\ge\kappa/2$ and positive excess. Convexity and $J(I)=0$ give $J(\Sigma'_d)\le(1-\eta_d)D_d$, so with a sufficiently large proportional dominance the gap $\log K_d-J(\Sigma'_d)\ge c d\eta_d$ in those dimensions. For the other dimensions take $\Sigma'_d=\Sigma_d$ if the strict gap already holds. The correction norm is $o(1)$ and uniform spectral bounds persist. Use $b_d$ halfway between $J(\Sigma'_d)$ and $\log K_d$. Equation (16) bounds error in (17) by $\exp(-c d\eta_d^2)$ plus a smaller term, which is smaller than every inverse fixed power of $d$. Thus the full selected design approaches the modified independent target in TV, and the same fourth-moment argument gives $\|\frac d n\mathbb E G_d-\Sigma_d\|_{\rm op}\to0$. This proves asymptotic attainability at the budget boundary without falsely asserting exact finite-dimensional covariance or design equality to the unmodified target there.

As a result, for deterministic covariance eigenvalue laws $H$ supported in a fixed compact subset of $(0,\infty)$, the exact limiting feasible region for normalized expected Gram matrix covariance laws is given by (14). Necessity is (13); for sufficiency choose deterministic matrices with empirical eigenvalue law converging to $H$ in its compact support, so $D_d/d\to\int I\,dH$, and use the above construction. Their corresponding \(d\times d\) Gram bulk laws are the ordinary generalized Marchenko–Pastur laws for population covariance $H$ and aspect $\gamma$ as in [1, Theorem 5.13 and its discussion], because the selected full law is close in TV to the independent Gaussian design with covariance $\Sigma'_d/d$ and this modification has the same limiting covariance spectrum. Here the covariance law is on the **spatial** side, distinct from the radial-column law of Section 2. The usual independent sample-covariance theorem supplies this limit; no independence claim for arbitrary selected policies is made.

## 5. Exact critical information-spectrum crossover for one selected column

For each dimension let $e_d(K_d,Q)$ be the infimum of the total variation distance to $Q$ over all ways to choose one actual candidate out of the iid $P$ pool of size $K_d$. The upper selecting procedure was given in (17). A matching information-spectrum lower bound is immediate from the domination (11), equivalently the $E_{K_d}$ divergence lower bound in [2, Lemma 32]. For every $a>0$, on $A_+=\{\Lambda>\log K_d+a\}$ one has $P(A_+)\le e^{-(\log K_d+a)}Q(A_+)$ and hence any selector has $\nu(A_+)\le e^{-a}$. Thus
\[
 e_d(K_d,Q)\ge Q(\Lambda>\log K_d+a)-e^{-a}.
 \tag{18}
\]
Taking $b_d=\log K_d-a$ in (17) gives the other side:
\[
 e_d(K_d,Q)\le Q(\Lambda>\log K_d-a)
 +\exp\!\big[-e^a Q(\Lambda\le\log K_d-a)\big].
 \tag{19}
\]
These inequalities are the standard truncated rejection and pool-union mechanism explicitly established in [2]. They are included to derive the exact Gaussian threshold with its own variance, not presented as new selection theory.

Under bounded eigenvalues and $V_d\to\infty$, the sum (15) satisfies
\[
 (\Lambda-D_d)/\sqrt{V_d}\ \Longrightarrow\ N(0,1).
 \tag{20}
\]
Indeed, its independent centered summands have third absolute moments bounded by a constant times $|\sigma_i-1|^3$, whose sum divided by $V_d^{3/2}$ tends to zero because $\max_i|\sigma_i-1|$ is bounded. The Lyapunov central limit criterion applies.

If $(\log K_d-D_d)/\sqrt{V_d}\to b$ is finite, choose $a=a_d\to\infty$ with $a_d/\sqrt{V_d}\to0$. Then the Gaussian tail limits in (18),(19) both tend to $1-\Phi(b)$. In (19) the mass below the threshold tends to $\Phi(b)>0$, so the exponential failure vanishes. Consequently
\[
 e_d(K_d,Q)\longrightarrow 1-\Phi(b).
 \tag{21}
\]
When $b=+\infty$, the same choice of $a_d$ makes the excluded probability tend to zero and the acceptance mass to one, so (19) gives zero limit. When $b=-\infty$, (18) gives limit one and the trivial upper bound one suffices. This extends (21) to both infinite limits. No statement is made for $V_d$ bounded, where the likelihood fluctuation law need not be normal; for $\Sigma_d=I$ the target is of course exactly attained by selecting the first candidate.

The critical width in $\log K_d$ is the standard deviation of the target likelihood, not the dimension alone. If the eigenvalue empirical laws converge to a bounded target $H\ne\delta_1$, then $V_d/d\to\frac12\int(r-1)^2\,dH(r)>0$, so the one-column transition occurs on the scale $\sqrt d$ around the extensive entropy cost $D_d$. This is a sharp information-spectrum design limit even allowing arbitrary randomized selection and direction-dependent policies in a single round. The full-design emulation in Section 4 uses the stricter margin needed to make all $O(d)$ columns jointly close, and (21) is not claimed to guarantee full-design equality at the one-column critical window.

## 6. Source comparison and limits

[1] Sudarshan Manikantan and Abhishek Bhattacharjee, *Adaptive random matrices in Gaussian bandits: spectral universality and selection-induced outliers*, arXiv:2609.30321v2, https://arxiv.org/html/2609.30321v2 . Actual Definition 4.1, Theorems 5.1–5.2, 5.11–5.13, Appendix A proof of Theorem 5.11, and Definition 7.1 / Theorem 7.2 / Appendix C.1. The Gaussian coupling, subexponential-pool MP theorem, the entropy inequality $\nu\le K P$, the scalar maximum-norm exponential-pool counterexample and underlying $\chi^2$ rate are their direct antecedents, explicitly credited. Our distinction is the full attainable radial spectral range with correlated future weights, covariance entropy range and synthesis, and Gaussian critical likelihood transition applied to their exponential-pool model.

[2] Adam Block and Yury Polyanskiy, *The sample complexity of approximate rejection sampling with applications to smoothed online learning*, COLT 2023, PMLR 195, 228–273, arXiv:2302.04658, https://proceedings.mlr.press/v195/block23a.html and https://arxiv.org/pdf/2302.04658 . Actual Theorem 3 proof uses likelihood truncation and rejection; Appendix D Lemmas 29 and 32 give the selector-domination and $E_\gamma$ total-variation lower mechanism. These are the exact antecedents of Sections 4–5, and the Gaussian critical curve is their information-spectrum method specialized to the present model. No novelty is claimed for generic rejection sampling or its domination lower bound. The Gaussian entropy extremal identity, Gaussian concentration and independent sample covariance limits are classical.

Targeted current/historical search for exponential-pool adaptive bandits with arbitrary radial weighted MP range, future-correlated radial weights, and covariance synthesis returned the actual source, independent covariance limits and approximate rejection antecedents; no exact combined spectral design characterization as stated here was located. Raw recent registries showed no exact source-ID/semantic match. The primary claimed result is the precise attainable range and uniform future-feedback-compatible radial convergence, plus the explicit covariance design consequences, not generic random matrix or sampling theory.

The lower and upper attainable radial characterization assume iid within-pool Gaussian candidates and current selection based only on current norms; allowing current directions is not covered by that spectral theorem. The covariance budget necessity (13) holds for all causal selectors, and covariance-target synthesis uses independent within-pool Gaussian candidates and bounded target spectra. No efficient computational method for an exponentially large pool is claimed. 