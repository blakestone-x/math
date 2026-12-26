# Universal logarithmic finite-size law for the maximum of periodic Gaussian 1/f^α signals, all fixed 0≤α<1

**Review status:** Independent internal mathematical audits passed; original frozen source SHA256 `9f0b6141553b505963cfd32decfffa29ea33ddb4b661c92fbc2a151cfa160fbe`. No external review or settled priority.

Internally audited answer; 26 December 2026. Original G. Györgyi, N. R. Moloney, K. Ozogány, Z. Rácz, *Maximal height statistics for 1/f^α signals*, Phys. Rev. E 75 (2007), 021123, DOI10.1103/PhysRevE.75.021123, arXiv:cond-mat/0610463 (https://arxiv.org/pdf/cond-mat/0610463). Introduction p2 and §IV pp4–5 explicitly ask whether convergence in the decaying correlation regime is slower than logarithmic, motivated by apparent deviations beyond α≈.5. The printed introductory second range has a repeated α<.5, while §IV makes the intended larger-alpha range clear. This paper uses the maximum of N sampled periodic Gaussian Fourier values with zero average, not the continuous-time supremum between sample times. Their follow-on *Finite-size scaling in extreme statistics*, PRL100(2008)210601, arXiv:0712.3993, §3 Fig2 and Eq9 derives iid shape correction and observes simulation agreement near α≤.5, deviations above .5; that iid correction is PRIOR, not new. Hall 1979 J.Appl.Prob.16,433–439 DOI10.2307/3212912 establishes exact 1/logN optimal iid Gaussian supremum-metric rate. Berman and Li–Shao (PTRF122,494–508, 2002 DOI10.1007/s004400100176) provide normal comparison; Rootzén 1983 *The rate of convergence of extremes of stationary normal sequences* and Barbe–McCormick 2004 SPA110,315–342 treat quantitative extreme approximation of fixed stationary Gaussian sequences and linear moving averages, credited prior methods. Kabluchko arXiv1010.1902 proves leading Gumbel for continuous Fourier trigonometric supremum, different sampling model. Conventional title, author, source ID and exact finite-size queries found no direct theorem of the all-fixed-alpha periodic discrete correction/skewness transfer, but priority incomplete. Internal exact source ID query zero. No external acceptance or first-priority claim.

## The theorem
For each fixed 0≤α<1, let X_{N,j}, j=0,...,N−1, be the centered periodic Gaussian Fourier signal, divided by its common ensemble marginal standard deviation, so Var=1, zero constant Fourier coefficient. Its real covariance is
\[
 r_N(j)=\sum_{k=1}^{N-1}p_{N,k}\cos(2\pi k j/N),\qquad
 p_{N,k}=\frac{\min(k,N-k)^{-\alpha}}{\sum_{l=1}^{N-1}\min(l,N-l)^{-\alpha}}.
\]
The even-N Nyquist coefficient may be multiplied by any bounded factor bounded away from zero, with renormalization, as all conventional real Fourier implementations (the odd-N formula is exact without special mode). This is the Gaussian Fourier sampling of source Eqs2–6, up to common deterministic scale. Maximum relative height from sample mean is M_N=max_j X_{N,j}, already mean-zero signal by vanished mode. Let M_N^0 be maximum of N independent standard normal variables. There exists c=c(α)>0 such that
\[
 \sup_{u\in\mathbb R}|\mathbb P(M_N\le u)-\mathbb P(M_N^0\le u)|=O(N^{-c}).\tag{1}
\]
Let b=b_N>0 solve N\bar\Phi(b)=1 (for N≥3). Then b²∼2logN. Every fixed positive integer raw moment of Y_N=b(M_N−b) differs from that of Y_N^0=b(M_N^0−b) by O(N^{-c'}), for some c'>0 (can choose same c'<c for each fixed order). Thus no correlation-dependent finite-size correction at ANY power of 1/logN survives in these moments; the same polynomial Kolmogorov closeness as (1) holds between the two respective mean/variance-standardized maxima.

Write standard Gumbel CDF Λ(x)=exp(−e^{−x}), density λ(x)=Λ'(x), G∼Λ, μ=E G, σ²=Var G, κ3=E(G−μ)³, μ4=E(G−μ)^4. The source's σ-scaling Z_N=(M_N−E M_N)/sqrt Var M_N=(Y_N−E Y_N)/sqrt Var Y_N satisfies, uniformly in real z,
\[
 \mathbb P(Z_N\le z)=\Lambda(\mu+\sigma z)+\frac{\lambda(\mu+\sigma z)}{2b_N²}\left[\sigma²(z²−1)-\frac{\kappa_3}{\sigma}z\right]+o(b_N^{-2}).\tag{2}
\]
Consequently sup distance to standardized Gumbel is Θ(1/logN), all fixed α<1, with one common leading coefficient/function. In particular skewness has exact asymptotic
\[
 \operatorname{skew}(Z_N)=\frac{\kappa_3}{\sigma^3}-
 \frac{3}{2\sigma^3 b_N²}\left(\mu_4-\sigma^4-\frac{\kappa_3²}{\sigma²}\right)+o(b_N^{-2}).\tag{3}
\]
Here μ=Euler gamma, σ²=π²/6, κ3=2ζ(3), μ4=π⁴/15+3σ⁴. The bracket strictly positive. In particular exact skewness deficit is Θ(1/logN), approaches from below, same coefficient for every fixed α. Source's apparent slow-down is a finite-size preasymptotic phenomenon. No uniform alpha→1 claim, no critical α=1 or strong regime α>1, no continuous-time supremum claim. Formula (2) concerns CDF, not a uniform PDF error (but it exactly establishes the asked distribution convergence and skewness).

## Covariance bounds
Define j's circular distance d=min(j,N−j)≥1. For 0≤α<1 the normalizing spectral sum is Θ_α(N^(1−α)), including allowed Nyquist convention, and every p_{N,k}≥c_α/N with a common c>0 for all k≠0. Thus the spectral probability weights are a convex mixture with a fixed positive fraction η of the uniform distribution on k=1,...,N−1 and another probability vector. The former has correlation −1/(N−1) at any nonzero discrete lag, the latter absolute correlation at most1. Consequently |r_N(j)|≤1−η+η/(N−1)≤ρ<1 for all N≥3 after fixing ρ=1−η/2. This is the crucial strict uniform gap, not assumed merely from pointwise limiting covariance.

For d≥2, split positive-frequency weights at K=floor(N/d), using K or N/2 whichever smaller. The early sum absolute ≤C K^(1−α). In the remaining range the partial geometric sums of exp(2πikj/N) over any consecutive indices have absolute ≤2/|1−exp(2πij/N)|≤C N/d. Abel summation with decreasing k^−α gives bound C(N/d)K^−α≤C(N/d)^(1−α). If split beyond all positive frequencies there is only early sum; d=1 has trivial normalized bound1. The negative frequencies are conjugates; altered Nyquist endpoint contributes O(N^−1). Dividing by normalization proves
\[
 |r_N(j)|\le C_\alpha d^{\alpha-1}\quad(1\le d\le N/2).
\]
At α=0, the exact ordinary covariance is −1/(N−1), so sum_{j≠0}|r_N(j)|=1 (or O(1) with Nyquist modification); for 0<α<1, sum_{j≠0}|r_N(j)|≤C N^α by the integral of d^(α−1). We could use log N at α=0 from the displayed general bound equally well. All constants depend only on fixed α and a uniform bound for the optional Nyquist convention.

## Uniform polynomial comparison
The Berman/Li–Shao normal comparison inequality, with one covariance identity, gives for all real u
\[
 |F_N(u)-\Phi(u)^N|\le C_\rho\sum_{i<j}|r_N(i-j)|
              \exp\{-u²/(1+|r_N(i-j)|)\}.\tag{4}
\]
For completeness this follows also by interpolating covariance R(s)=(1−s)I+sR, 0≤s<1. The Gaussian density satisfies derivative in s = Σ_{i<j}r_{ij}∂_{ij} density (Fourier transform), integrating rectangle gives bivariate boundary density at (u,u) times conditional remaining coordinates probability ≤1. Its expression is [2πsqrt(1−s²r²)]^−1 exp(−u²/(1+sr)); use |sr|≤ρ, bound by rhs and integrate s. Positive definite interpolation until s<1; s↑1 continuity in distribution of max (no atoms since each normal continuous), handles singular zero-mode covariance. This proves (4) in precisely our sampling model. Gaussian comparison method is classical, not new.

Choose small ε>0 and δ>0 such that 2(1−ε)/(1+ρ)>1 and 2(1−ε)/(1+δ)>1+α; possible since ρ<1 and α<1. Fix integer d0 large so |r|≤δ whenever circular distance>d0. For u≥u0=√[2(1−ε)logN], near pairs d≤d0 number≤Nd0 yield bound C N^{1−2(1−ε)/(1+ρ)}. Far pairs have total absolute correlations O(N^(1+α)) (or N logN at α=0), yield C N^{1+α−2(1−ε)/(1+δ)}. Both decay polynomially. At u<u0, both CDFs are bounded by their values at u0, independent one ≤exp[−N\barΦ(u0)]≤exp[−cN^ε/√logN]; periodic one differs by polynomial via just proven bound. Hence (1) uniformly.

This is a quantitative strengthening of leading weak Gumbel convergence. In particular rate comparison is made on the ACTUAL potentially degenerate Gaussian N-vector, rather than approximated by fixed infinite sequence or heuristic effective degrees of freedom.

## Moment transfer and standardization
For Y=b(M−b), Y^0=b(M^0−b), both positive tails obey P(Y>x),P(Y^0>x)≤N\barΦ(b+x/b)≤e^−x, x≥0. The last ratio bound follows from normal hazard q(t)=φ(t)/\barΦ(t)≥t (Mills), integrate from b to b+x/b. The same hazard gives N\barΦ(b−x/b)≥exp(x−x²/(2b²))≥exp(x/2) for 0≤x≤b²; so iid negative tail P(Y^0<−x)≤exp(−e^(x/2)). The periodic zero-average signal has M≥0, hence Y≥−b². For iid x>b², write u=−(x−b²)/b; Φ(−v)≤(1/2)e^−v²/2 by hazard, so P(Y^0<−x)≤2^−N exp[−N(x−b²)²/(2b²)]. Moment comparison uses tail layer cake with signs for odd moments. For negative x up to b², (1) bounds tail difference uniformly O(N^−c), giving O(N^−c b^(2r)) for moment order r. Beyond b² the periodic tail zero and iid integral negligible by displayed bound. On positive x up to A logN, same CDF difference gives O(N^−c (logN)^r), and beyond A logN the union tail bound at e^−x gives O(N^−A polylog). Thus moment difference O(N^−c') for any c'<c, for every fixed r (adjust constants by r). All raw positive integer moments of Y^0 are uniformly bounded by these same tail estimates. The periodic moments are then bounded too.

To compare separately standardized CDFs polynomially, note |μ_N−μ_N^0|+|s_N−s_N^0|=O(N^−c') and s_N,s_N^0→σ>0 by iid expansion below. The iid Y density is globally uniformly bounded: for u=b+x/b≥b/2, density =Nφ(u)Φ(u)^{N−1}/b≤C(u+1)/b·N\barΦ(u) e^{−(N−1)\barΦ(u)}. For b/2≤u≤2b bounded by C, beyond2b density ≤Nφ(2b)/b≤C. For 0≤u<b/2, ≤(N/b)φ(0)exp[−(N−1)\barΦ(b/2)]≪1; u<0 similarly ≤Nφ(0)2^{−N+1}/b. Here the upper hazard φ/\barΦ≤u+1/u for u>0 follows Mills lower. Thus on |z|≤AlogN threshold shifts O(N^−c' logN) produce polynomial CDF error; outside compare tails using iid exponential and periodic (1), including negative support. This proves polynomial closeness of separately standardized maxima. Only CDF closeness, not full laws in TV.

## Exact iid moment and CDF expansion (credited iid shape correction independently derived)
Let G have standard Gumbel law and E=e^{−G} exponential(1). Under quantile coupling, define M^0 by \barΦ(M^0)=1−exp(−E/N), so P(M^0≤u)=Φ(u)^N exactly. Write Y^0=b(M^0−b), b²~2logN from Mills. For |y|≤C log b, standard integration by parts Mills expansion \barΦ(u)=φ(u)(u^{-1}−u^{-3}+O(u^{-5})) at u=b+y/b gives
\[
 \log\frac{\barΦ(b+y/b)}{\barΦ(b)}
   =-y-b^{-2}(y+y²/2)+O(b^{-4}(1+|y|^3)).
\tag{5}
\]
Indeed Gaussian exponential ratio log=−y−y²/(2b²); difference of log u factors =−y/b²+O(y²/b^4); log(1−u^−2+O(u^−4)) difference O((1+|y|)/b^4). Mills expansion uniform as both u,b→∞. On event |G|≤B log b, E∈[b^−B,b^B], so log[N(1−e^{−E/N})]=−G+O(b^B/N). By evaluating (5) at y=G±1 and monotonicity, for large b the solution lies within1 of G. Equation then gives y−G=O(b^−2(1+G²)+b^B/N). Substitute again in polynomial term to obtain
\[
 Y^0=G-b^{-2}(G+G²/2)+O(b^{-4}(1+|G|^3)+b^B/N).
\tag{6}
\]
Uniform on that event. For any given finite moment order r choose B large (e.g. >20+4r) so complement probability O(b^-B) from positive Gumbel tail and doubly exponential negative tail. The preceding Y^0 tail estimates give all moments uniformly bounded; Cauchy-Schwarz bounds contributions of Y^0^r, G^r and their correction polynomials on complement by O(b^(-B/2)). Thus Taylor (6) in each fixed integer moment has integrated error o(b^−2), and indeed O(b^−4 polylog b) with appropriate B. This avoids assuming uniform integrability of unbounded quantile error without proof.

Equation (5) also gives the uniform iid CDF expansion F_{Y^0}(y)=Λ(y)+b^−2 λ(y)(y+y²/2)+o(b^−2): on |y|≤B log b, the Poisson parameter e^−y[1−b^−2(y+y²/2)+O(b^−4(1+|y|^4))] has relative error small; Taylor its exponential with second derivative bounded by exp(−e^−y/2), hence absolute remainder O(b^−4 polylog b) using bounded s e^−s/2,s²e^−s/2. Binomial Φ^N versus exp(−N\barΦ) uniform O(1/N) here (λ≤b^B, error O(λ²/N)e^−λ, or just O(b^(2B)/N)). Outside the window both CDF errors are o(b^−2) by the tail estimates and Gumbel tails (and λ polynomial term negligible), taking B>4. By (1), same CDF expansion for periodic Y.

Set X=G−μ. From (6), mean μ_N=μ−b^−2[μ+(μ²+σ²)/2]+o(b^−2). Centered variable in moment computation is X+b^−2[−(1+μ)X−(X²−σ²)/2], up to moment errors. Its variance σ²+b^−2[−2(1+μ)σ²−κ3]+o(b^−2), so standard deviation s_N=σ+b^−2[−(1+μ)σ−κ3/(2σ)]+o(b^−2). Third centered moment κ3+b^−2[−3(1+μ)κ3−3(μ4−σ⁴)/2]+o(b^−2). All hold for periodic by polynomial moment transfer. Dividing third centered moment by s_N³ proves (3). Var(X²)=μ4−σ⁴, Cov(X²,X)=κ3; strict Cauchy-Schwarz gives μ4−σ⁴>κ3²/σ² since nondegenerate continuous G cannot satisfy quadratic = affine a.s.

For standardized CDF insert y=μ_N+s_N z in expansion. Uniform Taylor in location-scale parameters (on a compact neighborhood of μ,σ>0, sup_z of each first and second parameter derivative bounded by polynomial times λ and λ'; likewise correction function derivatives) yields uniform first-order expression. The algebra is
\[
 (\mu+\sigma z)+(\mu+\sigma z)^2/2-
 [\mu+(\mu²+\sigma²)/2]-
 [(1+\mu)\sigma+\kappa_3/(2\sigma)]z
 =\tfrac12[\sigma²(z²−1)−\kappa_3 z/\sigma].
\]
This gives (2). At z=0 the correction −σ²λ(μ)/(2b²) is nonzero, ensuring exact Θ(b^−2)=Θ(1/logN) Kolmogorov rate, with uniform upper from bounded correction and remainder. Formula (3) likewise exact strictly negative skewness correction. Both agree with source 2008 iid shape prediction after integration of its density correction and normalization; what was missing is rigorous transfer to periodic power-spectrum correlations and the entire fixed α<1 range, including simulations incorrectly suggestive of a different exponent.

## Scope
Leading Gumbel and iid finite-size correction are prior, explicit positive power comparison for this finite periodic Gaussian Fourier sampling model and all-alpha common exact CDF and skewness correction resolve the stated rate question. No proof of optimal polynomial exponent in (1), no joint α_N→1 regime (constants deteriorate as α→1), no rate for continuum sup, no exact density approximation claimed. No external review or novelty claim beyond provisional priority screen.