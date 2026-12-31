# Gaussian finite-dimensional interface fluctuations in the Heaviside annihilating branching random walk

Blake Stone — mathematical research note, 31 December 2026

## Abstract

For the one-dimensional continuous-time two-color annihilating branching random walk with one blue particle at each negative integer and one red particle at each nonnegative integer, Ahlberg and Eriksson establish local ordering and the fluctuation scale $t^{1/4}$ under finite moment conditions. We identify the limiting interface law, jointly at every fixed finite collection of proportional times. The limit is centered Gaussian, with an explicit covariance determined by the offspring-number variance parameter and the second spatial moment of the offspring intensity. We also establish the Gaussian finite-dimensional limit of the centered signed population field on the larger diffusive observation scale. The proof retains the source's hypotheses for local and global interfaces, using its ordering theorem as an antecedent. It does not assert functional-process tightness.

## 1. Model and results

We use exactly the model of Ahlberg and Eriksson [AE, §1.1]. Each individual independently lives for an exponential time of rate one before being replaced at offsets $d\in\mathbb Z$ by $\phi_d$ same-color children, with common offspring law $\Phi$. Opposite-color individuals at the same site immediately annihilate one for one. Write $Z_x(t)$ for the red-minus-blue population, and start with $Z_x(0)=s_x:=1$ if $x\ge0$, and $s_x=-1$ otherwise. Put
$$
m_d=E\phi_d,\quad N=\sum_d\phi_d,\quad L=\sum_d |d|\phi_d,\quad
\lambda=\sum_d m_d-1,\quad \mu=\sum_d d m_d,\quad \sigma^2=\sum_d d^2m_d.
$$
Assume the offspring displacement support generates $\mathbb Z$, $0<\lambda<\infty$, and the source's condition (2):
$$
 E\sum_d |d|^3\phi_d<\infty,\qquad EN^2<\infty,\qquad EL^2<\infty.
$$
In particular $0<\sigma<\infty$. Define the positive parameter
$$
 v=\frac{E(N-1)^2}{\lambda}.
$$
Let $S_t$ be the compound Poisson random walk with generator $B f(x)=\sum_d m_d[f(x+d)-f(x)]$, started at zero, and write $p_t(j)=P(S_t=j)$. Define $b_t(x)=2P(S_t\le x)-1$.

**Theorem 1 (signed-field finite-dimensional limit).** Fix $k\ge1$, positive real times $\tau_1,\ldots,\tau_k$, real $z_1,\ldots,z_k$, and deterministic integers $x_{j,n}$ satisfying
$$
 (x_{j,n}-\mu n\tau_j)/\sqrt n\longrightarrow z_j.
$$
Then the vector with (j)-th coordinate
$$
 n^{1/4}\{e^{-\lambda n\tau_j}Z_{x_{j,n}}(n\tau_j)-b_{n\tau_j}(x_{j,n})\}
$$
converges in distribution as $n\to\infty$ to a centered Gaussian vector (G), whose covariance is
$$
 E[G_iG_j]=\frac{v}{\sigma\sqrt{2\pi(\tau_i+\tau_j)}}
 \exp\left(-\frac{(z_i-z_j)^2}{2\sigma^2(\tau_i+\tau_j)}\right).
 \tag{1}
$$
The centering $b_t(x)$ is the exact mean of $e^{-\lambda t}Z_x(t)$.

**Theorem 2 (interface finite-dimensional limit).** Let $D>0$ be as in [AE, Theorem 1.1], and on its local ordering event choose any separating integer $K_t$ in $(-e^{D\sqrt t},e^{D\sqrt t})$, with negative signed population strictly to its left and positive signed population strictly to its right within that interval. Choose a measurable such integer, arbitrarily setting $K_t=0$ if none exists. Then, under condition (2),
$$
 (n^{-1/4}(K_{n\tau_j}-\mu n\tau_j))_{j=1}^k \Longrightarrow (J_j)_{j=1}^k,
$$
where (J) is a centered Gaussian vector with covariance
$$
 E[J_iJ_j]=\frac{v\sigma\sqrt\pi}{2\sqrt2}
 \sqrt{\frac{\tau_i\tau_j}{\tau_i+\tau_j}}. \tag{2}
$$
Under the additional source condition (3), namely
$$
 \sum_d \exp(a(\log^+|d|)^2)m_d<\infty\quad\text{for every }a>0
$$
(with the term at $d=0$ interpreted as one), the same conclusion holds for the global midpoint $I_t=(I^-(t)+I^+(t))/2$ of the rightmost blue and leftmost red individuals. Consequently,
$$
 \frac{I_t-\mu t}{t^{1/4}}\Longrightarrow \mathcal N(0,v\sigma\sqrt\pi/4).
 \tag{3}
$$
For the local interface the same single-time law requires only (2). These conclusions are distributional, not claims about convergence of interface moments, process tightness, or all-time ordering. The variance parameter (v) is positive since $E(N-1)=\lambda>0$.

## 2. Kernel facts

The mean population of the ordinary BRW started from one particle at zero is $e^{\lambda t}p_t(j)$; this is [AE, §2.1, Eq. (6) and subsequent identification], or follows by solving the bounded convolution mean equation on ℓ¹. The Fourier characteristic function of $p_t$ is
$$
 \widehat p_t(\theta)=\exp\{t\Psi(\theta)\},\qquad
 \Psi(\theta)=\sum_d m_d(e^{id\theta}-1).
$$
By the finite second moment and irreducibility, a constant $c>0$ satisfies
$$
 -\Re\Psi(\theta)\ge c\theta^2\qquad(-\pi\le\theta\le\pi).
$$
Indeed the ratio tends to $\sigma^2/2$ at zero by dominated convergence, and a zero away from zero would require every displacement in the support to satisfy $d\theta\in2\pi\mathbb Z$, impossible as their gcd is one. Fourier inversion and Plancherel give, with constants independent of $u\ge0$,
$$
 \sup_j p_u(j)\le C(1+u)^{-1/2},\quad
 \|p_u\|_2^2\le C(1+u)^{-1/2},\quad
 \|p_u(\cdot-d)-p_u\|_2\le C|d|(1+u)^{-3/4}. \tag{4}
$$
For the last bound multiply the Fourier integrand by $e^{id\theta}-1$, of modulus at most $|d\theta|$, and integrate the Gaussian bound. All bounds include $u=0$ by increasing the constant.

For any fixed $R\ge0$ and indices (i,j) as in Theorem 1, one has the cross-kernel limit
$$
 \sqrt n\sum_y p_{n\tau_i-R}(x_{i,n}-y)p_{n\tau_j-R}(x_{j,n}-y)
 \longrightarrow C_{ij},
 \tag{5}
$$
where
$$
 C_{ij}=\frac{\exp[-(z_i-z_j)^2/(2\sigma^2(\tau_i+\tau_j))]}{\sigma\sqrt{2\pi(\tau_i+\tau_j)}}.
$$
For large (n) the times are nonnegative; the sum is the probability that two independent walks of these respective durations have difference $x_{i,n}-x_{j,n}$. Its Fourier integral contains
$$
 \exp\{(n\tau_i-R)\Psi(\theta)+(n\tau_j-R)\Psi(-\theta)-i\theta(x_{i,n}-x_{j,n})\}.
$$
Set $\theta=h/\sqrt n$. Since $\Psi(\theta)=i\mu\theta-\sigma^2\theta^2/2+o(\theta^2)$, the drift terms cancel and the integrand tends to the Fourier integrand of the stated Gaussian density. On the expanding integration interval it is bounded by $e^{-c(\tau_i+\tau_j)h^2/2}$ for large (n). Dominated convergence proves (5), including identical indices or observation points.

The compound Poisson walk has mean $\mu t$, variance $\sigma^2t$ and, by the third-moment hypothesis, the uniform normal CDF approximation
$$
 \sup_x\left|P(S_t\le x)-\mathcal F\left(\frac{x-\mu t}{\sigma\sqrt t}\right)\right|
 \le C t^{-1/2}\quad(t\ge1), \tag{6}
$$
where $\mathcal F$ is the standard normal CDF. This is also the Berry–Esseen estimate used in [AE, Eq. (16)]; one can derive it from the independent unit-time increments and the final fractional-time increment, which has uniformly bounded absolute third moment. More explicitly, apply the independent nonidentical Berry–Esseen inequality to the centered increments; total variance is $\sigma^2t$ and sum of absolute third moments is (O(t)). Thus, for fixed $a\in\mathbb R,\tau>0$ and $x_n=\lfloor\mu n\tau+a n^{1/4}\rfloor$,
$$
 n^{1/4}b_{n\tau}(x_n)\longrightarrow
 \frac{\sqrt{2/\pi}}{\sigma\sqrt\tau}a. \tag{7}
$$

## 3. Signed dynamics and late-time noise

The infinite system is the source's locally finite ABRW. Its signed jump at a natural reproduction event of a live individual at (y) is
$$
 \Delta Z_{y+d}=\operatorname{sgn}(Z_y(s-))(\phi_d-1_{d=0}).
$$
Annihilations make zero additional change to the signed counts. If $Z_y(s-)=0$, there is no event at (y). Coupling with unpruned ordinary BRW families, as discussed explicitly in Section 4 below, gives the uniform bound $E|Z_y(s)|\le e^{\lambda s}$. Independent exponential clocks and offspring marks give marked event intensities $|Z_y(s-)|ds\,\Phi(d\phi)$; different natural events are almost surely at distinct times. Denote the compensated point measures by $\widetilde N_y(ds,d\phi)$. For each site the signed drift is
$$
 (AZ)_x=\sum_d m_d Z_{x-d}-Z_x.
$$
The expected absolute number of affected individuals at any fixed site in a finite interval is bounded by integrating $e^{\lambda s}(1+\sum m_d)$; thus the local equation is legitimate.

For $0\le R<T$ define the deterministic backward test
$$
 \xi_s(y)=e^{-\lambda s}p_{T-s}(x-y),\quad R\le s\le T .
$$
Its derivative satisfies $\partial_s\xi_s+A^*\xi_s=0$ on ℓ¹, where $A^*f(y)=\sum_d m_df(y+d)-f(y)$. The exact convolution representation is
$$
 e^{-\lambda T}Z_x(T)-e^{-\lambda R}\sum_y p_{T-R}(x-y)Z_y(R)
 =\sum_y\int_R^T\int \operatorname{sgn}(Z_y(s-))
 \sum_d(\phi_d-1_{d=0})\xi_s(y+d)\,\widetilde N_y(ds,d\phi).
 \tag{8}
$$
Here and below square-integrable martingale integrals are understood as their $L^2$ limits. To justify (8) without infinite interchanges, first pair the site equations with the finite-support test $\xi_s^M(y)=1_{|y|\le M}\xi_s(y)$. Its derivative and drift pairing are valid in expectation since mean total absolute jump input at the finitely many tested sites is finite. As $M\to\infty$, the deterministic endpoints converge in $L^1$ by the ℓ¹ test norm and $E|Z_y(s)|\le e^{\lambda s}$. The drift term converges to zero in $L^1$ by the backward equation, boundedness of $A^*$ on ℓ¹, pointwise ℓ¹ convergence of the cutoffs of $\xi_s$ and $\partial_s\xi_s$, and dominated convergence on the finite time interval. For the martingale terms the isometry for compensated marked counts and orthogonality of distinct site events give an upper bound on the squared error by
$$
 \int_R^T e^{\lambda s}E[(N+1)^2]\|\xi_s^M-\xi_s\|_2^2\,ds.
$$
Indeed the ℓ² norm of the convolution with $(\phi_d-1_{d=0})$ is at most ((N+1)) times the test norm, by the triangle inequality. The last integral tends to zero by dominated convergence. This proves (8).

Write its right side as $M_{R,T}(x)$. It has mean zero and, by (4) and the same isometry,
$$
 E|M_{R,T}(x)|^2\le C\int_R^T e^{-\lambda s}(1+T-s)^{-1/2}ds. \tag{9}
$$
In particular for $T=n\tau$ at fixed $\tau>0$,
$$
 \limsup_{n\to\infty}\sqrt n\, E|M_{R,n\tau}(x)|^2\le C_\tau e^{-\lambda R}. \tag{10}
$$
Split the integral at (T/2): the earlier part is bounded by $C(1+T)^{-1/2}e^{-\lambda R}$, the latter by $C T e^{-\lambda T/2}$. This bound is uniform in (x). Taking $R=0$ in (8) also proves the exact mean identity
$$
 e^{-\lambda T}EZ_x(T)=\sum_y p_T(x-y)s_y=2P(S_T\le x)-1.
$$

## 4. Finite early annihilation loss and independent ancestors

Use independent ordinary BRW genealogical trees, one at each $y\in\mathbb Z$, with colors inherited from $s_y$. Assign independent lifetimes and offspring marks to each individual in its tree; on an annihilation prune both live individuals and their future descendants. This yields the prescribed ABRW: until removal the independent individual laws are the correct ones, and selection/removal uses only present and past events. For clarity this can be constructed pathwise on any finite horizon (R) as follows. Ordinary unpruned trees are nonexplosive, and the combined forest is locally finite at any site on ([0,R]), because its expected number of initial, natural death and newborn events at the site is bounded by $1+\int_0^R(1+\sum m_d)e^{\lambda s}ds$.

Call a particle minority if it is red at a negative site or blue at a nonnegative site, referring to the fixed initial boundary, not the moving interface. No initial particle is a minority and an individual does not move during its life. The expected total number of ordinary red minority newborns on ([0,R]) equals
$$
 \int_0^R e^{\lambda s}\sum_d m_d\sum_{y\ge0,z<0}p_s(z-y-d)\,ds
 =\int_0^R e^{\lambda s}\sum_d m_d E[(-S_s-d)_+]\,ds.
$$
The sum counts exactly the number of nonnegative initial positions (y) for which $y+S_s+d<0$. Its integrand is bounded by $e^{\lambda s}[(\sum m_d)E|S_s|+\sum |d|m_d]$, which is integrable on ([0,R]). The blue estimate uses $E[(S_s+d)_+]$, since initial positions are negative and final positions nonnegative. Hence the total number of minority newborns in the ordinary forest is almost surely finite and has finite expectation. Their sites constitute a finite random set, and the ordinary forest has finitely many relevant events at those sites on the horizon. Every possible collision requires a minority individual, so chronological pruning is well-defined by examining this finite list of events; all other events have no collisions and follow their ordinary trees. Equivalently this is the adapted construction obtained by revealing each individual's clock and offspring as events arise. No explosion or simultaneous distinct natural events occur, because the countable underlying individuals use continuous independent lifetime clocks and each finite tree is nonexplosive. Arbitrary deterministic tie-breaking among individuals of the same color at an annihilation gives the same law for the count field. Consistent tie-breaking and the same trees yield compatible constructions for all finite horizons. Domination by the ordinary forest proves $E|Z_y(s)|\le e^{\lambda s}$.

Each actual annihilation pair involves a distinct minority individual, so the expected number of annihilation pairs by (R) is finite. Let $Z^{\rm ind}(R)$ be the red-minus-blue counts of the unpruned independent forest. At every annihilation the missing descendants of each removed individual at time (R) have conditional expected number $e^{\lambda(R-s)}$ if the annihilation time is $s\le R$: this uses the exponential residual lifetime, independent further marks, and the branching mean formula. This conditional statement is with respect to the usual adapted event-revelation filtration, without revealing future marks. If several individuals are removed at one branching event, sum their individual conditional expectations. Applying this at the successive collision times, with a cutoff in the number of collisions followed by monotone convergence, gives
$$
 E K_R<\infty,\qquad K_R:=\sum_x |Z_x(R)-Z^{\rm ind}_x(R)|,
 \tag{11}
$$
because $K_R$ is at most the total number of missing descendants of removed individuals, bounded in expectation by $2e^{\lambda R}$ times the expected number of annihilation pairs. These descendant families can be counted with overcounting harmless. The construction above also proves (11) for arbitrary long-range offspring with finite first absolute mean, at a fixed finite horizon.

For any fixed (R) and $T=n\tau$ with $\tau>0$, (4) and (11) imply
$$
 n^{1/4}e^{-\lambda R}E\left|\sum_y p_{T-R}(x-y)(Z_y(R)-Z_y^{\rm ind}(R))\right|
 \le C_\tau n^{-1/4}e^{-\lambda R}E K_R\longrightarrow0. \tag{12}
$$
This is the key finite-early-loss estimate: an entire finite expected loss of genealogical mass is negligible after later smoothing on the diffusive spatial scale. It does not require there to be only finitely many annihilations over the whole infinite time axis.

## 5. Independent-family mass approximation and Gaussian limit

Fix $R>0$. For an independent tree rooted at (y), write $Y_d^{(y)}=e^{-\lambda R}X_{y+d}^{(y)}(R)$ for its normalized displaced counts, and $W_R^{(y)}=\sum_d Y_d^{(y)}$ for its normalized total mass. The pairs of sequences and masses are iid over (y), after translation. They satisfy
$$
 EW_R^{(y)}=1,\qquad \operatorname{Var}W_R^{(y)}=v(1-e^{-\lambda R}). \tag{13}
$$
Indeed the single-tree total (N(s)) changes by (N-1) (using (N) without time argument for the offspring number), at rate (N(s)). Its normalized mass $e^{-\lambda s}N(s)$ is the classical mean-one branching martingale. Its predictable squared-increment integral has expectation
$$
 E(N-1)^2\int_0^R e^{-2\lambda s}EN(s)ds
 = E(N-1)^2\int_0^R e^{-\lambda s}ds.
$$
The identity can be justified first for a stopped martingale and then by the square-integrable compensated-integral construction, since this expectation is finite. This gives (13). The source recalls this mass martingale in §2, with attribution to Athreya–Ney and earlier BRW Fourier martingales.

Also, at fixed (R),
$$
 E\left(\sum_d |d|Y_d^{(y)}\right)^2<\infty. \tag{14}
$$
To see this, put $U(s)=\sum_x (1+|x|)X_x(s)$ for one ordinary tree rooted at zero. At a branching at (x) its increment is bounded in absolute value by $w_x(N+1+L)$, where $w_x=1+|x|$. Thus the generator applied to $U^2$ is bounded above by
$$
 C U\sum_x w_x X_x+C\sum_x w_x^2 X_x\le C' U^2
$$
using finite second moments and $\sum_x w_x^2X_x\le U^2$. Stop when (U) reaches level (M), apply the generator expectation inequality (the final jump overshoot has finite second moment because of the stated bound), and use Gronwall to obtain a bound on $EU(s\wedge T_M)^2$ independent of (M) for each fixed (s). Nonexplosion of the single tree and finite offspring positions at each event give $T_M\to\infty$ almost surely. Fatou proves (14). Translation gives the assertion for displacement coordinates for every (y).

Writing $u=T-R$, the independent smoothed signed field is
$$
 H_{R,T}(x)=\sum_y s_y\sum_d p_u(x-y-d)Y_d^{(y)} .
$$
Its expectation is $b_T(x)$: ordinary mean convolution gives $\sum_d p_u(x-y-d)p_R(d)=p_T(x-y)$. The sum is absolutely integrable since the corresponding sum with all $s_y=1$ has expectation one. Its centered version has the following mass approximation:
$$
 H_{R,T}(x)-b_T(x)=
 \sum_y s_y p_u(x-y)(W_R^{(y)}-1)+E_{R,T}(x),\tag{15}
$$
where
$$
 E|E_{R,T}(x)|^2\le C(1+u)^{-3/2}E\left(\sum_d |d|Y_d^{(0)}\right)^2. \tag{16}
$$
Indeed the centered difference is a sum of independent centered variables over (y), each obtained by centering $s_y\sum_d[p_u(x-y-d)-p_u(x-y)]Y_d^{(y)}$. The sum of second moment bounds equals, with one generic tree translated to zero,
$$
 E\left\|\sum_d (p_u(\cdot-d)-p_u)Y_d^{(0)}\right\|_2^2.
$$
Apply the last bound of (4) and the triangle inequality, then (14). This also justifies the infinite centered sum in $L^2$. The main centered sum in (15) converges in $L^2$ by (13) and $\|p_u\|_2<\infty$. Alternatively the original centered independent-family sum has finite sum of variances by $E W_R^2\|p_u\|_2^2$, using the same generic-tree ℓ² triangle inequality. Thus (15) holds for the full sums, not just formal rearrangements.

For fixed (R), consider the vector of these leading independent mass sums at $T_j=n\tau_j,x_{j,n}$, multiplied by $n^{1/4}$. For any real coefficients $a_1,\ldots,a_k$, their linear combination is the scalar independent sum
$$
 \sum_y h_{y,n}(W_R^{(y)}-1),\qquad
 h_{y,n}=n^{1/4}s_y\sum_j a_j p_{n\tau_j-R}(x_{j,n}-y).
$$
The maximum absolute coefficient tends to zero by (4), and the sum of squared coefficients converges to $a^\top C a$ by (5), because $s_y^2=1$. The weighted iid central limit theorem with finite variance therefore gives a Gaussian limit of variance $v(1-e^{-\lambda R})a^\top C a$. To cover the countably infinite index set explicitly, note that the centered independent sums converge in $L^2$. For any fixed characteristic-function argument, expand the log characteristic function of $W_R-1$ uniformly as $-\operatorname{Var}(W_R)t^2/2+o(t^2)$ near zero. The sum of remainder terms is $o(1)\sum_y h_{y,n}^2=o(1)$, by the maximum-coefficient condition; finite truncations pass to the infinite characteristic product by $L^2$ convergence. This proves the stated scalar CLT, even for a zero limiting variance. Cramér–Wold proves the vector limit.

For fixed (R), (16) makes the normalized centered approximation error converge to zero in $L^2$. The early-pruning error in (12) converges to zero in $L^1$. By (8), the vector in Theorem 1 differs from the independent-family Gaussian approximation by these vanishing errors and the vector of normalized $M_{R,n\tau_j}$. For any fixed real linear combination the latter has limsup $L^2$ norm at most a constant times $e^{-\lambda R/2}$, using (10) and the finite sum triangle inequality. Pass first $n\to\infty$ at fixed (R), then $R\to\infty$. Specifically, the absolute difference of characteristic functions is bounded by a constant times the $L^1$ norm of the scalar errors, using $|e^{iu}-e^{iv}|\le |u-v|$. The fixed-(R) Gaussian covariance tends to (vC) by (13). Every scalar characteristic function hence converges to the one with variance $va^\top Ca$. This proves Theorem 1.

## 6. From the signed field to the interface

Take any thresholds $a_j\in\mathbb R$ and define $x_{j,n}(a_j)=\lfloor\mu n\tau_j+a_j n^{1/4}\rfloor$. Here $z_j=0$ in Theorem 1. Combining Theorem 1 and (7) gives convergence of the signed field with no mean subtraction:
$$
 (n^{1/4}e^{-\lambda n\tau_j}Z_{x_{j,n}(a_j)}(n\tau_j))_j
 \Longrightarrow (G_j+c_j a_j)_j,\qquad c_j=\frac{\sqrt{2/\pi}}{\sigma\sqrt{\tau_j}},
 \tag{17}
$$
where (G) has covariance (1) with $z_j=0$. Each marginal of (G) has strictly positive variance. Hence a rectangular strict sign event in (17) has boundary probability zero even if the full Gaussian vector is singular.

For the finite collection of times, the intersection of the [AE, Theorem 1.1] local ordering events has probability tending to one, by a union bound. The finitely many tested points lie inside the ordering intervals for large (n). Fix $epsilon>0$. On this intersection, the event that $Z_{x_{j,n}(a_j-\epsilon)}(n\tau_j)>0$ for all (j) implies $K_{n\tau_j}\le x_{j,n}(a_j-\epsilon)$, hence $n^{-1/4}(K_{n\tau_j}-\mu n\tau_j)\le a_j$ for every (j). Conversely, if these interface inequalities hold, then $x_{j,n}(a_j+\epsilon)>K_{n\tau_j}$ for every (j) once (n) is large, so those signed populations are all strictly positive. This holds for every allowed selection of the separating integer, including cases where the population at that integer is nonzero.

Thus the joint distribution function of the scaled local interfaces is bounded, up to errors tending to zero, by the joint strict positive-sign probabilities at thresholds $a_j-\epsilon$ and $a_j+\epsilon$. Using (17), sending $n\to\infty$ and then $\epsilon\downarrow0$ gives the joint Gaussian distribution function of $(-G_j/c_j)_j$. Continuity follows from nondegenerate individual marginals. Rectangular distribution functions determine convergence in distribution. The covariance of that Gaussian vector is
$$
 \frac{v}{\sigma\sqrt{2\pi(\tau_i+\tau_j)}}\frac{\pi\sigma^2\sqrt{\tau_i\tau_j}}2
 =\frac{v\sigma\sqrt\pi}{2\sqrt2}\sqrt{\frac{\tau_i\tau_j}{\tau_i+\tau_j}},
$$
as claimed. Under (3), the source's global ordering event and its gap assertion (or the discussion immediately following source Theorem 1.2) give $|K_t-I_t|\le 1/2$ on a high-probability event. More generally even a bound by one suffices; on the local-and-global event when tested sites exist on both sides, the negative and positive signs force $I^-\in\{K_t-1,K_t\}$ and $I^+\in\{K_t,K_t+1}$, only one possibly equal to $K_t$. Transfer at finitely many times follows. Taking $\tau=1$ gives (3) along $n\to\infty$; every argument above works with a positive real scale $n\to\infty$, so it holds as $t\to\infty$. This completes Theorem 2.

## 7. Interpretation, example, and scope

The limiting signed field on the diffusive scale has covariance of the heat kernel evaluated at sum of times. Indeed it can be represented in finite-dimensional law as
$$
 G(\tau,z)=\sqrt v\int_{\mathbb R}
 \frac{e^{-(z-u)^2/(2\sigma^2\tau)}}{\sigma\sqrt{2\pi\tau}}\,\mathcal W(du),
$$
where $\mathcal W$ is real spatial white noise. This representation follows from the Gaussian heat-kernel convolution identity, and is not an assertion of path-space convergence for the original process. The limiting interface is the signed mass fluctuation at the drift line divided by its deterministic local slope. Its correlation at two proportional times is
$$
 \operatorname{Corr}(J(\tau),J(\eta))
 =\left(\frac{2\sqrt{\tau\eta}}{\tau+\eta}\right)^{1/2}.
$$
It is therefore not the covariance of standard fractional Brownian motion with Hurst parameter (1/4), despite the common scale. For instance for fixed $	au=1$, $eta\to\infty$, our correlation decays as $\sqrt2\eta^{-1/4}$, whereas the fractional Brownian correlation with that Hurst parameter decays as $\eta^{-1/4}/2+o(\eta^{-1/4})$.

For the nearest-neighbor deterministic offspring pattern with one child at each of offsets (-1,0,1), we have $N=3$, $\lambda=2$, $\sigma^2=2$, $\mu=0$, $v=2$. The limiting variance of $(I_t-\mu t)/t^{1/4}$ is $\sqrt{2\pi}/2$. Both hypotheses hold. This is an analytic instantiation, not a simulation claim.

## References and priority scope

[AE] Daniel Ahlberg and Kalle Eriksson, *Interface fluctuations in two-type annihilating branching random walks*, arXiv:2612.48514v1, 30 December 2026. Primary source: https://arxiv.org/abs/2612.48514. Theorems 1.1–1.3 establish asymptotically local/global ordering, the $t^{1/4}$ fluctuation scale with lower and upper probability bounds, and infinitely often fluctuations. Their §2 recalls ordinary BRW means and Fourier martingales; §3 treats a conservative signed coupling; their §5 already uses early-event conditioning, suppressing early annihilations, and a conditional CLT to prove directional probability bounds. We credit these direct antecedents. Our precise contribution is the signed-field finite-dimensional Gaussian law, exact Gaussian interface law and covariance, from a late-noise vanishing estimate and finite-early-loss comparison. No novelty is claimed for the fluctuation scale, source ordering, ordinary branching martingale, kernel CLT, or the general idea of early conditioning.

[AGJ] Daniel Ahlberg, Simon Griffiths and Svante Janson, *To fixate or not to fixate in two-type annihilating branching random walks*, Annals of Probability 49(5):2637–2667 (2021); see [AE, reference 3 and §2]. The homogeneous/random-initial-condition Fourier-martingale and conditional CLT framework is a direct methodological antecedent, not a claim about the Heaviside interface.

The own repository source-ID check and dated research-register scan found no matching source or exact result. A current and historical literature search found the source itself, its announced seminar and related annihilating BRW/Brownian-motion works, not this finite-dimensional Heaviside interface law. This is a scoped priority finding, not an exhaustive assertion about unpublished results. The proof relies on the ordering theorem of [AE], which is not reproved here.

