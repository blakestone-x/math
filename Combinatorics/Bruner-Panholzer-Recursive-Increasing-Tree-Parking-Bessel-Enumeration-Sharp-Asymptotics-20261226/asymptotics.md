# Recursive-tree parking: sharp fixed-load success probability

**Internally independently audited asymptotic companion, 26 Dec 2026.** Two independent cold mathematical audits passed on exact frozen 19,435-byte source SHA99e06ff62fe96098acea8753ab3dd306bd0302099a0b609ca7cd4e14762dd2e4. Depends on exact formal enumeration manuscript frozen source, 11609B SHA8e2bb628b56bc6903184b21ffb1b90d9419ff812a0c2151b80b462a1b502b8f6 (cold mathematical PASS reported). This is part of the same named research result, not a separate conjecture tally. The exact enumeration alone addresses the published open question; the following gives sharp asymptotic success probabilities. Priority provisional; no external peer review.

## 1. Models, constants and conclusions

Use the original labelled-driver recursive-tree model: a uniform unordered increasing tree on [n], each driver independently chooses a uniform starting vertex, walks toward root to park or escapes. Let P_{n,m} be the probability all m drivers park. Also let P_n^Pois(x) be the probability all park when each vertex independently receives Poisson(x) driver count, independently of the tree. The overflow count is order-independent by the local recursion in the exact manuscript.

Write
   b(y)=J_0(2 sqrt y)=sum_{j>=0}(-y)^j/(j!)²,
   kappa=j_{0,1}²/4,
where j_{0,1} is the first positive zero of J0. Thus b>0 on [0,kappa), b has a simple zero at kappa and b'(kappa)<0. For x>0 put
   rho(x)=integral_0^{kappa/x} e^{-v} b(xv) dv
         =(1/x) integral_0^kappa e^{-y/x} b(y)dy,
   alpha(x)= -x rho'(x)/rho(x),
   sigma²(x)=x alpha'(x).
The function alpha is a strictly increasing smooth bijection from (0,infinity) to (0,1); sigma²>0 there.

The following are the claimed sharp equivalents:

(A) For any fixed x>0,
  P_n^Pois(x) ~ (1/2) [ e^{-x}/rho(x) ]^n,
with e^{-x}/rho(x)<1.

(B) For integers m=m(n) with alpha_n=m/n in a fixed compact subinterval of (0,1), take the unique x_n with alpha(x_n)=alpha_n. Uniformly over such m,
  P_{n,m} ~ (1/2) sqrt(alpha_n/sigma²(x_n))
                   [ (alpha_n/(e x_n))^{alpha_n}/rho(x_n) ]^n.
For every fixed alpha in (0,1), the base at x(alpha) is strictly less than 1. Using alpha_n, not only its limit, in the exponential term is necessary (e.g. rounding m by one can change constant factors).

(C) At full load m=n, let rho_infty=integral_0^kappa b(y)dy=sqrt(kappa)J_1(2 sqrt(kappa))>0. Then
  P_{n,n} ~ sqrt(2 pi n)/2 [1/(e rho_infty)]^n,
with 1/(e rho_infty)<1. Of course P_{n,0}=1 and P_{n,m}=0 for m>n.

Thus recursive trees, unlike the Cayley-tree model with positive critical load, have exponential decay of the probability of all drivers parking at every fixed positive load. No claim concerning vanishing load scales, growing overflow distributions, or exact threshold for m=o(n) is made.

## 2. Exact enumeration and positivity of the inverse

The exact manuscript proved for successful counts A_{n,m,0}
  F_0(z,x)=sum A_{n,m,0} z^n/n! x^m/m!
          = W(z,x)-log b(xW(z,x)),
where W is the inverse of
  Z_x(w)=integral_0^w e^{-v} b(xv)dv.
By a change of variable the upper critical value is rho(x)=Z_x(kappa/x), and W solves the analytic initial-value equation
  W_z=e^W/b(xW), W(0,x)=0.                                    (1)

We use standard Bessel zero and product properties, directly verified in NIST DLMF §10.21(i), and (10.21.15) https://dlmf.nist.gov/10.21.E15:
  b(y)=prod_{j>=1}(1-y/kappa_j), kappa_j=j_{0,j}²/4,
with all kappa_j positive, simple, kappa_1=kappa, sum 1/kappa_j finite. The latter also follows from the local uniform convergence of the given product for the displayed order-zero case, or the standard positive-zero asymptotics. The reciprocal power series 1/b(y) has strictly positive coefficients: each reciprocal factor is geometric with positive coefficients, each finite partial product has nonnegative coefficients and the first factor alone ensures positivity; locally uniform convergence on compact |y|<kappa passes these coefficients to the limit. In particular (1) recursively shows W has nonnegative bivariate Taylor coefficients in z,x. Indeed [z^n]W_z computed from the Taylor products e^W and 1/b(xW) involves only already-known lower coefficients; all nonnegative. Its first monomials include z, z²/2, x z²/2, because b(y)=1-y+O(y²). For fixed z-degree the x degree is finite, by the same recurrence; this is not a merely formal positivity assertion but controls absolute convergence below.

Fix real x>0. Z_x is strictly increasing from 0 to rho(x) on w in [0,kappa/x], except its derivative vanishes at the final endpoint. Z_x is entire in w and x, and its derivative is nonzero for w<kappa/x. The analytic germ W near z=0 continues along the positive real interval up to rho(x) as this real inverse. The radius of convergence cannot be smaller than rho(x) because the nonnegative Taylor coefficients would give a positive real singularity at its finite radius by Pringsheim's theorem, whereas local inverse analyticity on this interval continues the same branch. At w_c=kappa/x we have Z'_x(w_c)=0 and
  Z''_x(w_c)=x e^{-w_c} b'(kappa)<0.
The inverse therefore has a genuine square-root singularity there (proved explicitly below), so its radius is exactly rho(x). On the positive boundary W(z,x) tends to w_c as z increases to rho(x). Monotone convergence of the nonnegative z series implies its coefficient absolute sum at z=rho(x) is w_c. As W has nonnegative bivariate coefficients, the bivariate series for W is absolutely summable and uniformly convergent in the closed polydisc |z|<=rho(x), |x'|<=x, by comparison at this corner. In particular it is continuous there.

## 3. Complex singularity control and uniform univariate transfer

We record the precise controls needed for the later coefficient saddle. Fix positive x0, write rho0=rho(x0), w0=kappa/x0.

For |z|=rho0, |x'|=x0, the preceding uniform convergence gives |W(z,x')|<=w0, and the inequality is strict except if both z and x' are positive real. Indeed equality in the triangle inequality for an absolutely summable family of nonnegative-coefficient monomials requires all nonzero complex terms to have the same argument. The three monomials z, z²/2 and x'z²/2 therefore force arg z=0 and then arg x'=0 modulo 2 pi. This is a direct two-variable aperiodicity argument. If either modulus is strictly smaller (with z not zero), the strict inequality holds too by comparison of positive monomials. At every boundary pair except (rho0,x0), consequently |x'W|<kappa and b(x'W) is nonzero by the product. The identity Z_{x'}(W(z,x'))=z holds by analytic continuation from the origin throughout the interior and by continuity to the boundary.

At each such boundary point the analytic implicit function theorem extends W holomorphically in both variables across a neighbourhood, as derivative of Z in W is nonzero. These extensions agree with the original branch by local uniqueness and continuity, since the original W satisfies the equation on the interior and stays in the uniqueness neighbourhood near that boundary point. At fixed x' with |x'|=x0 and arg x' bounded away from zero, the circle |z|=rho0 is compact and every such point has this extension. Taking finitely many small angular boundary charts with overlapping sectors (intersections include an interior segment), the extended inverses patch to a disk |z|<rho0+delta uniform over that compact x' arc; they agree on overlapping charts by uniqueness on the interior segment, and charts can be shrunk to retain b(x'W) nonzero. This disk can be taken slightly smaller so that a uniform bound holds there; its nonvanishing b permits a holomorphic log normalized at z=0. Thus F_0 extends with a uniform bound to the same slightly smaller disk. Cauchy's coefficient bound gives, for every fixed angular cutoff theta0>0,
   [z^n]F_0(z,x0 e^{i theta}) = O((rho0+delta)^{-n})
       uniformly for theta0<=|theta|<=pi.                      (2)
Here and below the constants may be made uniform for x0 in a compact positive interval. For (2), rescale z by rho(x0) and use compactness of the pairs (x0,theta) and all z circle angles: the analytic implicit charts depend continuously on x0 and all derivatives stay nonzero on the compact perturbed boundary set, so a finite cover gives delta relative to rho(x0). This does not require analytic continuation across the simultaneous positive boundary.

For x complex close to x0, both w_c(x)=kappa/x and rho(x)=Z_x(w_c(x)) are holomorphic, with rho nonzero. Normalize z=rho(x) q. Near w=w_c(x) the Taylor expansion and the simple zero factorization give
  1-Z_x(w)/rho(x)=(w-w_c(x))² a(w,x),
where a is holomorphic and a(w_c(x),x)=-Z''_x(w_c(x))/(2rho(x)) nonzero, positive at real x0. Choose the holomorphic square root of a near this point taking the positive value there. The function (w_c(x)-w) sqrt(a(w,x)) has nonzero derivative in w. Inverting it by the analytic inverse function theorem with parameter x, for s=sqrt(1-q) on the slit branch positive for real q<1, gives
  W(rho(x)q,x)=w_c(x)-c(x)s+O(s²),
where c(x) nonzero holomorphic and c(x0)>0. The full expansion is convergent in s and x near these points. It is the desired branch: at x=x0 and q<1 near 1 the inverse is the original real inverse, then local uniqueness identifies the analytic continuations. Since b(xW) has a simple zero in s, its form is C(x)s(1+O(s)) with C nonzero holomorphic (positive at x0). Hence
  F_0(rho(x)q,x)=-(1/2)log(1-q)+H(s,x),                       (3)
where H is holomorphic in s,x near s=0 and x0.

For clarity, this local expression applies in uniform analytic Delta domains, not merely along the positive axis. At x=x0, the strict triangle estimate already extends the inverse to neighbourhoods of all normalized circle points q!=1. Take a small local disk around q=1 where the square-root inversion holds, and a closed subarc of |q|=1 avoiding a smaller disk around 1; a finite family of implicit inverse charts covers the subarc, extends to both sides and persists for all x near x0. The remaining interior closed disk is supplied by the series dominated at a slightly larger positive x. Choose radii small enough that all overlaps match the original germ there (they do at x0 by the preceding uniqueness argument and for nearby x by the identity theorem/parameter uniqueness). The local square-root chart matches an interior interval q<1 and therefore overlaps the same branch. We obtain a domain in q of the form
  |q|<1+delta, |arg(q-1)|>phi, 0<phi<pi/2,
with uniform delta and phi for x near x0, on which W and the chosen log b(xW) are holomorphic except for the branch point q=1 omitted from the domain. Other potential zeros are excluded by the same nonzero derivative charts and the local simple factorization. This construction also gives uniform boundedness away from any neighbourhood of q=1, since a smaller such domain has compact closure in the charts.

Apply the standard Delta-domain big-O transfer theorem (Flajolet–Sedgewick, Analytic Combinatorics, Theorem VI.3, direct author chapter https://algo.inria.fr/flajolet/Publications/ch4567.pdf) to H(s,x)-H(0,x)=O((1-q)^{1/2}); uniformity follows by using the same Delta-domain contour and uniform O bound for x near x0. The constant H(0,x) contributes zero for n>=1. The logarithm contributes 1/(2n) exactly. Thus
  f_n(x):=[z^n] F_0(z,x)
     = rho(x)^(-n) [1/(2n)+O(n^-3/2)]                         (4)
uniformly for complex x in a neighbourhood of x0. Compact positive x intervals use finitely many neighbourhoods. In particular this proves the real singularity equivalent without ignoring any nonreal boundary singularities.

## 4. Unique positive saddle for every strict load fraction

Write t=1/x, I(t)=integral_0^kappa e^-ty b(y)dy. Then rho=t I(t). Let Y have the probability density e^-ty b(y)/I(t) on [0,kappa]. Positivity on the interior ensures a nondegenerate law. Differentiation under the bounded integral gives
  alpha(x)=-x rho'(x)/rho(x)=t(d/dt)log(t I(t))=1-t E_t[Y].
Integrating the derivative of y e^-ty b(y) has zero endpoint terms (y=0, b(kappa)=0). Hence
  alpha(x)=E_t[ell(Y)], ell(y)=-y b'(y)/b(y).
By the Bessel product,
  ell(y)=sum_{j>=1} y/(kappa_j-y), for 0<=y<kappa.
It is strictly increasing and nonnegative, and its singularity at the first zero is at most a simple pole. Because the density has factor b(y) vanishing simply there, ell and y ell are integrable; differentiation in t on any compact positive interval is justified by domination. Consequently
  d/dt alpha(1/t)=-Cov_t(Y,ell(Y)) < 0
because if Y' is an independent copy, the covariance equals (1/2)E[(Y-Y')(ell(Y)-ell(Y'))], positive for this continuous nondegenerate distribution and strictly increasing ell. Therefore alpha(x) is strictly increasing and
  sigma²(x)=x alpha'(x)=t Cov_t(Y,ell(Y))>0.
Equivalently sigma²=t E_t[Y]-t² Var_t(Y). Also 0<alpha<1 by E ell>0 and 1-t E Y<1. As t->0 (x->infinity), t E_t[Y]->0 by bounded support, so alpha->1. As t->infinity (x->0), t E_t[Y]->1: substitute s=ty in numerator and denominator and use dominated convergence since 0<=b(y)<=1 on [0,kappa], b(0)=1, and both e^-s and s e^-s integrable. Thus alpha->0. This proves existence and uniqueness of x_n for every m/n in (0,1), with uniform positive lower/upper bounds on x and sigma² on compact load intervals.

## 5. Fixed-load coefficient asymptotic with full angular control

Fix such a compact load interval, set alpha_n=m/n and x=x_n. By Cauchy coefficient integration,
  [x^m] f_n(x) (interpreting on LHS x as formal variable)
     = (1/(2 pi x_n^m)) integral_{-pi}^pi f_n(x_n e^{i theta}) e^{-im theta} dtheta.
Near theta=0, use holomorphic log rho (rho positive real there) and (4), with Taylor expansion
  log(rho(x)/rho(x e^{i theta})) - i alpha_n theta
     = -(sigma²(x)/2) theta² + O(|theta|³).
Indeed differentiation in log x yields -alpha for log rho and -sigma² for its second derivative, giving the stated signs. All Taylor constants uniform over the compact interval, and sigma² bounded below by a positive number. Shrink a fixed theta0 so the real part is <=-c theta² on |theta|<=theta0.

On |theta|<=n^-2/5, the cubic exponent n O(theta³)=O(n^-1/5) vanishes uniformly; replacing the Gaussian integral by its full real-line value has exponentially small tail. On n^-2/5<=|theta|<=theta0, the negative quadratic bound makes its contribution exponentially negligible in n^{1/5}; uniform coefficient error in (4) is harmless relative to the leading factor. On theta0<=|theta|<=pi, (2) gives exponential negligibility compared with rho(x)^(-n) n^-3/2. These bounds establish the sharp uniform saddle estimate
  [z^n x^m]F_0(z,x)
       ~ rho(x_n)^(-n) x_n^(-m) / [2 n sqrt(2 pi n sigma²(x_n))].  (5)

Now A_{n,m,0}=n! m! times this coefficient. There are (n-1)! recursive trees (each vertex j>=2 chooses any parent in [j-1]) and n^m equiprobable driver sequences. Thus
  P_{n,m}= n m! n^-m [z^n x^m]F_0.
Apply Stirling m!~sqrt(2 pi m)(m/e)^m uniformly since m>=cn, and substitute (5), yielding exactly (B).

For Poisson(x) arrivals independently at every vertex, a fixed multiplicity vector of total m has probability e^-nx x^m/prod j_v!. Consequently
   P_n^Pois(x)= n e^-nx f_n(x).
Substitute the fixed-real x case of (4) to get (A).

For full occupancy, the exact paper's diagonal identity (8) is
  Q(t)=sum A_{n,n,0} t^n/(n!)² = -log b(Y(t)),
  t=integral_0^Y b(v)dv.
The same univariate singularity argument applies to Y':1/b(Y), with nonnegative coefficients and first terms t+t²/2, critical point Y=kappa with simple derivative zero, and radius rho_infty. Positivity of the first two coefficients rules out any nonpositive real angular boundary equality, exactly the univariate version of §3. In particular the square-root expansion again gives
  [t^n]Q(t)~rho_infty^-n/(2n).
Since P_{n,n}=n n! n^-n [t^n]Q(t), Stirling yields (C). The integral expression rho_infty=sqrt(kappa)J1(2sqrt(kappa)) follows by the verified series in the exact manuscript.

## 6. Every exponential base is strictly below one

This can be deduced without estimates of Bessel tails. The uniform recursive tree admits the independent parent-choice construction: each labelled vertex j>=2 chooses its parent uniformly in [j-1]. The number D_n of root children is the sum of independent Bernoulli(1/(j-1)) variables, mean H_{n-1}->infinity, variance <=mean, hence D_n->infinity in probability by Chebyshev.

With independent Poisson(x)>0 arrivals at each vertex, every root child receiving at least two direct arrivals necessarily sends at least one car toward the root, whether or not it also receives descendant arrivals. Conditional on the tree, the number of such children is Bin(D_n,p) for p=P(Poisson(x)>=2)>0, and tends to infinity in probability. A root of capacity one cannot accommodate two such cars, regardless of order. Therefore P_n^Pois(x)->0. As (A) has strictly positive constant 1/2 and takes the form constant times base^n, while a probability cannot exceed one, the base is strictly less than 1 (equality gives 1/2, contradiction).

For fixed m/n->alpha>0, choose arrivals by independent Poisson(alpha/2) at all vertices, with total N~Poisson(n alpha/2). Realize equivalently by choosing N independent uniform preferred vertices. With probability tending to one N<=m; on that event append independent uniform choices until there are m drivers, thereby coupling to m uniform draws (one may start with an infinite iid preference sequence independent of N and tree). Actual all-park event for m drivers implies all-park event for the first N on N<=m. Thus P_{n,m} <= P_n^Pois(alpha/2)+P(N>m)->0. At an exact fixed fraction alpha, use m=floor(alpha n) and x_n=x(alpha_n) in (B); if the base at alpha were 1, smoothness of the base on compact load intervals means n log base(alpha_n)=O(1), giving a positive lower limit for the asymptotic probability, contradiction. If base>1, the probability would diverge, also impossible. Hence it is strictly below 1 for every fixed alpha in (0,1). At m=n, (C) has positive prefactor growing like sqrt n; base>=1 violates probability <=1, or the same coupling. This proves the asserted absence of a positive fixed-load subcritical range.

## 7. Scope, numerical orientation and literature

For orientation only (ordinary numerical quadrature, not a proof), kappa≈1.44579649 and rho_infty≈0.6242295. At alpha=0.5, positive saddle x≈0.598809, rho≈0.564891, sigma²≈0.310835, probability ≈0.634147*(0.981136)^n. At alpha=0.25, x≈0.252627, base≈0.999628, so convergence may be very slow at small loads despite strict exponential decay. At full load exponential base 1/(e rho_infty)≈0.5893. These decimals are illustrative and not used in proofs.

Prior: exact open recursive-tree enumeration and defective direction from Bruner–Panholzer 1504.04972 and Panholzer 2007.14676, repeated by Srakar 2505.15826; see exact companion source. The Cayley-tree threshold at half load and other simply generated families are established prior and are not claimed here. NIST DLMF cited above for Bessel products/simple zeros; classical Pringsheim, analytic inverse, singularity transfer (Flajolet–Sedgewick Thm VI.3), saddle coefficient integration and Stirling are standard. Indexed search found no matching recursive-tree Bessel inverse and sharp all-load asymptotic; direct archival gates were unavailable in the current phase and not bypassed. No external priority or expert validation claimed.


Prior correction: Contat–Laulin arXiv:2501.03195 already proves the zero-density onset of parking flux on random recursive trees and rare binary scaling; no first threshold claim. The result here concerns the precise exponential equivalents and prefactors at fixed positive loads. Compactness detail after audit: the nonnegative truncated critical series for W increase to the continuous critical value κ/x, so Dini’s theorem gives uniform convergence on compact positive x intervals and the needed normalized boundary continuity.
