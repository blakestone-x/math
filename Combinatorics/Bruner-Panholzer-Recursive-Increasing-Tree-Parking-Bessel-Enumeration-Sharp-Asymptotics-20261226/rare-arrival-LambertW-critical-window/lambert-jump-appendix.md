# Appendix: prior Lambert jump law, numerical evaluation, and inverse driver threshold
26 December 2026 UTC. Direct primary-source attribution check and independently derived mathematical corollary to the existing internally audited rare-arrival parking theorem, pinned manuscript at https://github.com/blakestone-x/math/blob/56442ea96e5add2e45aca170bdb759e358481c02/Combinatorics/Bruner-Panholzer-Recursive-Increasing-Tree-Parking-Bessel-Enumeration-Sharp-Asymptotics-20261226/rare-arrival-LambertW-critical-window/manuscript.md . Not a new independent theorem count or new special-function law claim.

## 1. The limiting summand is a known distribution

Let Y be the summand of the rare-arrival parking hitting law, with E exp(-tY)=1/(1+W_0(t/e)). Then J=eY has Laplace transform 1/(1+W_0(t)). This is the jump distribution in Anthony G. Pakes, *Self-Decomposability and the Lambert Law*, Axioms 15(8) (2026), 574, DOI 10.3390/axioms15080574, §3 Eq. (18), published 1 August 2026, https://www.mdpi.com/2075-1680/15/8/574 . Direct primary proof Eq. (17)–(18) gives its exponential-mixture transform. Pakes's Lambert law itself, denoted Λ and defined by Eq. (4), instead has transform exp(-W_0(t)); J is a different distribution, the unit-rate compound-Poisson background jump for Λ. Pakes §2 Eq. (10)–(12) identifies the mixing-rate distribution via the imaginary part of W_0 along its upper branch cut. This prior is on the law and its mixture, not a prior solution of the recursive-tree parking critical-window problem.

Earlier explicit integral: German A. Kalugin, David J. Jeffrey and Robert M. Corless, *Stieltjes, Poisson and other integral representations for functions of Lambert W*, arXiv:1103.5640v1 (27 March 2011), Theorem 3.5 Eq. (45), https://arxiv.org/pdf/1103.5640 . This exact cited arXiv version lists these three authors (not Borwein), and Eq. (45), not a general Stieltjes existence statement, directly supplies the sampler. For θ≥0 it expresses (1+W_0(θ))^-1 as the uniform-angle average of 1/(1+θ exp(v cot v) sin(v)/v), v in (0,π). This is precisely the exponential-rate mixture at rate z(v)=(v/sin v)exp(-v cot v). Equivalently the branch identity W_0(-z+i0)=-v cot v+iv gives z(v), and Pakes's ν has cumulative N(z)=Im W_0(-z+i0)/π. The prior integral and mixture are fully credited here.

The parking contribution is the emergence of the scaled jump distribution in recursive-tree root-arrival/overflow hitting times, its exact critical-size scaling and universality for the specified weighted arrival families, and related parking-specific asymptotics. No first discovery of J or first general Lambert-W integral is claimed.

## 2. Exact sampler and survival

Define r(v)=e z(v)=(v/sin v)exp(1-v cot v), v∈(0,π). Independently draw V uniform on (0,π) and E exponential with mean 1. Then
  Y  =_d  E/r(V).
Indeed conditional on V, E/r(V) has exponential rate r(V) and transform r(V)/(r(V)+t); averaging gives (1+W_0(t/e))^-1 by the cited integral. The scaling is r=e z because Y=J/e, not J times e. Thus
  P(Y>y)=(1/π)∫_0^π exp(-y r(v))dv  (y≥0).
On y>0 the density is (1/π)∫ r(v)exp(-y r(v))dv, smooth and strictly positive: for every nonnegative integer k, r^k exp(-c r) is bounded on r≥1 for c>0, permitting differentiation under the integral on each compact positive y interval. At y=0 survival is 1 by dominated convergence, so there is no atom. For numerical sampling the stable log rate is
  log_r=log(v/sin(v)) + 1 - v/tan(v)
and Y=E exp(-log_r); implementation may underflow near π but mathematical formula is exact.

A simple property of this already known law: r(v)=1+v²/2+O(v⁴) near zero by Taylor expansion. For v>0, v/sin v>1 and v cot v<1 (sin v-v cos v>0, derivative v sin v>0), hence r(v)>1, and r(v)→∞ as v→π. Therefore
  P(Y>y) ~ e^-y / sqrt(2π y)  as y→∞.
Proof: split at fixed small ε, complement exponentially negligible relative to e^-y y^-1/2 since inf_{v≥ε}r(v)>1; on [0,ε] change u=v sqrt(y), use the Taylor series and lower bound r(v)-1≥c v² for dominated convergence with a Gaussian integrand. The one-sided Gaussian integral divided by π is 1/sqrt(2π). This is a checkable consequence of the prior mixture, not claimed independently original.

## 3. First-overflow risk without tree simulation

The existing parking theorem at n/N_x→λ gives limiting probability of at least one escaped car F_2(λ)=P(Y_1+Y_2≤λ). More generally at least r escaped cars uses S_{r+1}=sum of r+1 iid Y, in marginal distribution only.

For two independent uniform angles, let a≤b be their rates r(V_1),r(V_2). The survival of independent exponential variables of rates a,b at λ, conditional on these rates, equals
  e^(-aλ) [1 + a(1-e^(-(b-a)λ))/(b-a)]
for a<b, with equal-rate value e^(-aλ)(1+aλ). This follows by integrating the convolution density or conditioning on the first variable; the equal-rate expression is the continuous limit. Averaging on the square of angles gives an exact two-dimensional integral. The strictly positive densities imply F_2 continuous and strictly increasing on (0,∞).

Independently replayed deterministic product-midpoint quadrature, N=128,256,512 grid nodes per angle, and 35-step bisection on λ∈[0,5]. All three grids gave the same values to the displayed precision:
  limiting overflow risk     λ quantile      s=-log λ
             5%              0.00251053       +5.987260
            50%              0.41639783       +0.876114
            95%              2.55604212       -0.938460

These values are numerical orientation, not certified error bounds, finite-n error estimates or empirical tests. Quadrature implementation: rate array r_i=exp(log(v_i/sin v_i)+1-v_i/tan v_i), v_i=π(i+1/2)/N. Sum diagonal exp(-r_i λ)(1+r_i λ), and twice upper triangular exp(-aλ)[1+a(-expm1(-(b-a)λ))/(b-a)], then divide by N². When rate b overflows floating-point range, interpret the fraction as zero (continuous b→∞ limit); when exp(-aλ) underflows it contributes zero. Rates strictly increasing since d(log r)/dv=1/v-2cot v+v csc² v=(sin²v-2v sin v cos v+v²)/(v sin²v)>0. Quantile bisection compares 1-survival to target risk. No tree samples or special-function package needed.

## 4. Inverting the fixed-driver theorem

Fix n, couple all numbers of drivers using the first m terms of one infinite iid uniform preference sequence on the random recursive tree T_n. Let R_{n,m} be the overflow count and M_{n,r}=min{m:R_{n,m}≥r}, r≥1 fixed. The threshold is finite (at most n+r) and positive; overflow nondecreasing in m by sequential arrivals. Let κ and C be the Poisson Bessel constants of the existing parking theorem; n/N_x=n C x exp(-κ/x). Put
  b_n=log n - log log n + log(Cκ).
For any fixed real s, set m_n(s)=floor(κn/(b_n+s)) for large n, so m_n(s)>0. Rounding changes κ n/m by O((log n)^2/n)=o(1) when m≈κn/log n. Hence x_n=m_n(s)/n→0 and
  n C x_n exp(-κ/x_n)→exp(-s).
The already published fixed-m limit (proved there by Poisson sandwich) yields
  P(M_{n,r}≤m_n(s)) = P(R_{n,m_n(s)}≥r) → P(S_{r+1}≤e^-s).
Since M is integer, {κ n/M_{n,r}-b_n≥s} is exactly {M_{n,r}≤m_n(s)} for sufficiently large n; S_{r+1} has continuous law by the mixture. Consequently
  κ n/M_{n,r} - log n + log log n - log(Cκ)  =>  -log S_{r+1}.
This is an inverse corollary of the prior fixed-driver parking theorem, not another solution of the original enumeration problem. Equivalently, using b_n~log n,
  (M_{n,r}-κn/b_n)/(κn/b_n²) => log S_{r+1}.
Indeed if D_n=κn/M-b_n, then M=κn/(b_n+D_n) and the standardized difference is -D_n/(1+D_n/b_n)→log S_{r+1} by tightness and Slutsky. Thus the threshold location is n/log n but its nondegenerate fluctuations are of order n/(log n)^2. The table above gives s values for first-overflow risk; increasing s corresponds to fewer drivers and smaller λ, consistently lower risk. Neither this inverse marginal nor the renewal representation implies joint convergence or independence of actual successive overflow increments.

## Audit scope
Primary Pakes §1 Eq. (4), §2 Eq. (10)–(12), §3 Eq. (17)–(18) directly checked; KJC arXiv v1 Theorem 3.5 Eq. (45) directly checked. Pinned public parking source's exact fixed-m Poisson sandwich and continuous limiting law checked. Scaling, conditional exponential convolution, tail Laplace estimate, inverse threshold and fluctuation normalization reconstructed independently. Numerical orientation independently reproduced as above. No general or historical archive search attempted; priority of the parking-specific emergence remains provisional. No external peer review or additional theorem count.