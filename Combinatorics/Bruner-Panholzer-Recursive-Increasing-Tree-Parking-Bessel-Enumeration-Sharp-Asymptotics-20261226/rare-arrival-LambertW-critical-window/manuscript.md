# Sharp rare-arrival parking window on random recursive trees and universal Lambert-W hitting laws

**Internally independently audited proof, 26 Dec 2026.** Two independent mathematical audits passed on exact frozen 21,233-byte manuscript SHAea8a6766eac7becbb37069094baee8c1ef644d483f8c2c6c4881119482a4062e. Companion to exact all-load enumeration manuscript frozen source, 11609B SHA8e2bb628b56bc6903184b21ffb1b90d9419ff812a0c2151b80b462a1b502b8f6. Also companion to sharp fixed-load success asymptotic manuscript, 19435B SHA99e06ff62fe96098acea8753ab3dd306bd0302099a0b609ca7cd4e14762dd2e4. This is a substantive next-stage result on an explicitly published open direction, not a new unrelated line. It credits Contat–Laulin's existing density-zero theorem and binary exponent, and identifies the exact critical constant, finite nonzero flux and first-hit scale in several of their models, including the previously requested unbounded Poisson/geometric cases. Priority provisional.

**Additional attribution (26 Dec 2026).** The universal limiting summand Y has eY equal in law to the previously known compound-Poisson jump law in Anthony G. Pakes, [Self-Decomposability and the Lambert Law](https://www.mdpi.com/2075-1680/15/8/574), Axioms 15(8), 574 (2026), Eq. (18); this is not Pakes's Lambert law itself. The exponential-mixture representation follows earlier from Kalugin, Jeffrey and Corless, [arXiv:1103.5640v1](https://arxiv.org/abs/1103.5640), Theorem 3.5, Eq. (45). The new parking-specific contribution is the occurrence of this known scaled jump law at the critical hitting-time scale, not discovery of the distribution itself. See [attribution, sampler and inverse-driver appendix](lambert-jump-appendix.md).

## 1. Source, model and theorem

Contat and Laulin, *Parking on the Random Recursive Tree*, arXiv:2501.03195 (2025), directly inspected primary https://arxiv.org/pdf/2501.03195. Their Theorem 1 already proves zero critical density (positive limiting linear flux for fixed nontrivial positive load). Their Theorem 2 for binary arrivals (1-alpha/2)delta_0+(alpha/2)delta_2 establishes flux tending to zero when alpha<<log(n)^-2 and tending to infinity if alpha>>log(n)^(-2+delta) for any delta>0. Theorem 3 extends the exponent to bounded arrival laws. End of §1 Extensions, PDF p4 lines 196–202, explicitly asks extension to unbounded Poisson or geometric arrivals, a refinement to finite nonzero flux, and the order of log(theta) or theta(first specified flux). We address these questions for the analytic local-weight subclass below, not all conceivable arrival laws. Their results are essential prior and the density-zero fact is not a new claim.

Use the same naturally coupled recursive trees T_n: independently attach vertex j to a uniform earlier vertex for j>=2. Cars all move towards root, one parking spot at each vertex. For a small parameter x>0, take independent identically distributed local arrivals with law
  mu_x(j)=a_j x^j/a(x),  a(t)=sum_{j>=0} a_j t^j,
where a_0=1, all a_j>=0, a analytic in a complex neighbourhood of 0, and some a_j>0 for j>=2. Weighted arrival families are stochastically increasing in x (monotone likelihood ratio), although only monotonicity in n for fixed x is needed below. Let R_n(x) be escaped cars. Let T_r(x)=inf{n>=1:R_n(x)>=r} for integer r>=1; define T_0(x) separately as first size at which root is occupied. These are finite almost surely: infinitely many vertices attach directly to root (independent Bernoulli(1/(j-1))), infinitely many such children have at least two local arrivals for any fixed positive x, and each sends at least one car to root. Parking is monotone in n by bottom-up overflow recursion. Root occupancy is likewise monotone.

Write 1/a(t)=sum_{j>=0} b_j t^j, and B(y)=sum_{j>=0} b_j y^j/j!, the exponential/Borel transform of the reciprocal coefficients. Assume B has a first positive zero kappa, is positive on [0,kappa), and B'(kappa)<0. Set C=-B'(kappa)>0. For x->0 put the exact critical size scale
   N_x = exp(kappa/x)/(C x).

**Theorem:** There is a universal positive, finite, nonatomic nondegenerate random variable Y, independent of the weight series a, with Laplace transform
   E exp(-t Y)= 1/(1+W_0(t/e)),       t>=0,                    (1)
where W_0 is the principal Lambert W branch. For every fixed integer r>=0,
   T_r(x)/N_x => S_{r+1}=Y_1+...+Y_{r+1},                    (2)
where Y_i are independent copies of Y. The convergence holds for every positive integer moment, indeed for exponential moments E exp(eta T_r(x)/N_x) at every real eta<1. The limiting mean and variance are (r+1)/e and 3(r+1)/e² respectively.

For any n=n(x) with n/N_x->lambda in (0,infinity) and every fixed r>=1,
   P(R_n(x)>=r) -> P(S_{r+1}<=lambda).                         (3)
This specifies a proper finite nonzero limiting flux distribution. Equivalently its marginal law is (K(lambda)-1)_+, where K(lambda) counts renewals by time lambda in a renewal process with iid waiting times Y and first renewal at Y_1. This is a marginal characterization at each lambda, not a claimed joint process or iid limit of the actual successive hitting increments. When n/N_x->0 the flux tends to zero in probability; when n/N_x->infinity it tends to infinity in probability. For all r the first-time statement also says
   log T_r(x) - kappa/x + log(Cx) => log S_{r+1},
and in particular log T_r(x)~kappa/x in probability.

## 2. Exact EGF input and analytic justification for real inverse use

The exact enumeration companion proves, for unnormalized weight a_j x^j at each vertex, the formal EGF F(z,x,u) of recursive trees with overflow u:
   F(z,x,u)=w-log a(xu)-log S_x(w,u),
   S_x(w,u)=sum_{j>=0} (xu)^j B^{(j)}(xw),
   z=Z_x(w)=integral_0^w e^-v B(xv)dv,
where w=W(z,x) is the formal inverse choosing w(0)=0. In particular
   F_0(z,x)=w-log B(xw).
The exact combinatorial recurrence was uF_z=a(xu)e^F+(u-1)e^{F_0}. All of these follow for arbitrary formal local weight series over a commutative Q-algebra; here the specific numerical coefficients are nonnegative real.

For our normalized probability model, summing all arrivals on a recursive tree contributes a(x)^n. The number of recursive trees on [n] is (n-1)!, and the vertex EGF divides by n!. Therefore exactly
   F(z,x,u)=sum_{n>=1} E[u^{R_n(x)}] (a(x)z)^n/n,
   zF_z(z,x,u)=sum_{n>=1} E[u^{R_n(x)}] (a(x)z)^n.             (4)
For each fixed x sufficiently small, these converge on |a(x)z|<1 and |u|<=1; absolute domination follows from total probability 1. Put z_0(x)=1/a(x).

Since 1/a is analytic at 0, there are M,R>0 such that |b_j|<=M R^-j. Consequently B is entire and for every j>=0
   |B^{(j)}(y)| <= M R^-j exp(|y|/R).                          (5)
This follows by differentiating the exponential series and bounding the remaining sum. Thus S_x(w,u) converges locally uniformly at |xu|<R and is analytic in w,u; for small x and |u|<=1 all formulas used below converge. W is analytic near z=0 by inverse derivative one. The formal identities are analytic identities there, and can be continued along the positive real branch whenever 0<=w<kappa/x, because Z_x'(w)=e^-w B(xw)>0.

The endpoint value rho_x=Z_x(kappa/x). We will show rho_x>z_0 for all sufficiently small x. Until that endpoint, the inverse is locally analytic on the real interval [0,rho_x), with B(xw)>0. For each fixed |u|<=1 the identity e^-F=e^-w a(xu) S_x(w,u) agrees by continuation for 0<=z<z_0; e^-F is nonzero there. For derivatives and coefficient extraction beyond z_0, fix an overflow degree r>=0: each [u^r]F and its z derivative agrees near zero with an analytic expression in w obtained by differentiating the formal logarithm, whose only denominator factors B(xw) and a(xu) at u=0 are nonzero for w<kappa/x (and a(0)=1). Thus [u^r]F has analytic continuation along the positive real interval [0,rho_x). Its z coefficients are nonnegative from (4); by Pringsheim's theorem its Taylor radius cannot be smaller than rho_x, for otherwise a positive real singularity in the interval contradicts local continuation. Therefore fixed overflow coefficients of (4) legitimately converge at every real z<rho_x, including the small interval beyond z_0 we use to control moments. This argument does not require that every complex u series beyond z_0 converges simultaneously; only the finite coefficient sums in u are used.

## 3. Exact asymptotic critical size and inverse point

For small x<R, Fubini by sum_j |b_j| x^j<infinity and integral_0^infinity e^-v v^j/j! dv=1 proves the exact Laplace identity
  integral_0^infinity e^-v B(xv)dv=sum b_j x^j=z_0(x).        (6)
Write w_c=kappa/x. For any fixed real s (in particular, any positive s) the normalized tail is
  N_x [z_0-Z_x(w_c-s)]
    = integral_{-s}^infinity e^-q B(kappa+xq)/(Cx) dq
    -> integral_{-s}^infinity (-q)e^-q dq
    = e^s(s-1).                                               (7)
For sufficiently small x, all integration arguments kappa+xq are nonnegative. The limit follows from B(kappa)=0, B'(kappa)=-C. Domination is rigorous from (5) with j=1: the difference B(kappa+xq)-B(kappa) in absolute value divided by x is at most a constant times |q| exp(x |q|/R), uniformly for lower q bounded. For x<R/2, after multiplication by e^-q this is integrable on the positive half-line; the bounded negative interval is harmless. Dominated convergence also works uniformly for s in any fixed compact interval by bounding the integral of the error over the containment interval. Taking s=0 gives
   rho_x-z_0(x)~1/N_x>0.                                      (8)

For fixed real t>-1 with t!=0 initially, evaluate at
   h_x=e^-t/N_x, z=z_0(x) h_x.
For all small x this lies inside (0,rho_x): for t>=0 it is below z_0, and for -1<t<0 its excess over z_0 is asymptotic to -t/N_x<1/N_x by (8). Let w=W(z,x) be the positive real inverse, and s_x=w_c-w. Since z<rho_x, s_x>0. Then N_x(z_0-z)->t since z_0->1. The right side of (7) is a strictly increasing continuous function of s>0, ranging from -1 to infinity, derivative s e^s>0. By choosing two positive fixed s bracketing the unique solution and using monotonicity of Z_x near w_c, we get
   s_x -> s=s(t)>0,  e^s(s-1)=t,
   s(t)=1+W_0(t/e).                                          (9)
This works also at t=0 if needed for the analytic expression z=z_0, though transform identities there are interpreted by continuity. In particular, for t>0 the limiting s>1; for -1<t<0 it lies in (0,1).

## 4. Abel transform of flux and extraction of fixed finite tails

Differentiate the exact F in z (holding x,u fixed):
   F_z=(1-(S_x)_w/S_x) e^w/B(xw).                             (10)
At z=z_0 h_x we have xw=kappa-x s_x. For any fixed disk |u|<=u_*<s(t) and u_*<1,
  B(xw)/(Cx) -> s,
  S_x(w,u)/(Cx) -> s-u,
  (S_x)_w(w,u)/(Cx) -> -1,                                    (11)
uniformly in u. Indeed the zeroth term is B(kappa-x s_x)=Cx s_x+O(x²); the first is xu B'(kappa-x s_x)=-Cx u+O(x²); all higher terms are O(x²) by (5). Differentiating in w adds x, so the first term becomes x B'(kappa-x s_x)=-Cx+O(x²), the others O(x²). All denominators in the limiting disk are bounded away from zero after division by Cx. Since e^w/N_x=Cx e^-s_x and z->1, (10) yields the uniform holomorphic convergence
   (z F_z(z,x,u))/N_x -> (e^-s/s) (1+1/(s-u)).                 (12)
When t<0 this refers to the locally defined analytic expression on the stated u disk and its finitely many coefficients, which agree with convergent z expansions by §2.

Fix integer r>=1. Extract the first r coefficients of u in (12) by Cauchy's formula on a fixed small circle. The first r coefficients of zF_z sum, by (4) or the fixed-coefficient continuation of §2, to sum_{n>=1}P(R_n<r)h_x^n. Therefore
   N_x^-1 sum_{n>=1} P(R_n(x)<r) h_x^n
       -> H_r(t):=(e^-s/s) [1+sum_{j=1}^r s^-j].              (13)
This is finite for each t>-1, with t=0 limit for the expression if desired; at h_x=1 the sum is finite by ρ_x>z_0 and positivity for these coefficients, but we only need t!=0.

Because flux is monotone in n, P(R_n<r)=P(T_r>n). For h>0, h!=1, for which the sum on RHS converges, the elementary finite/geometric sum identity gives
   E[h^{T_r}] = h-(1-h) sum_{n>=1} P(T_r>n) h^n.              (14)
For h>1, verify by summing h+...+h^{T_r-1}=(h^{T_r}-h)/(h-1) and monotone convergence (finiteness follows from the observed convergent survival series). For 0<h<1 the identity follows from the same finite sum and bounded expectation. Since N_x(1-h_x)->t, (13),(14) give
  E exp(-t T_r/N_x) -> 1-t H_r(t).
Using t=e^s(s-1) and finite geometric telescoping,
  t H_r(t)= (s-1)/s [1+sum_{j=1}^r s^-j] =1-s^{-(r+1)}.
Hence for every fixed integer r>=1 and t>-1 (with t=0 trivially)
  E exp(-t T_r/N_x) -> s(t)^(-(r+1)).                          (15)

For root occupancy r=0, let E(z,x) count the unnormalized weighted trees whose root is empty. Root is empty if and only if zero local arrivals and no child overflow, so root deletion gives E_z=e^{F_0} (the local zero-arrival weight a_0=1). As in (4), z E_z=sum_{n>=1}P(root empty at size n)h^n. Its nonnegative coefficients continue to z<rho_x by the same Pringsheim argument, as F_0 is analytic along that interval. We have e^{F_0}=e^w/B(xw), so N_x^-1 z E_z -> e^-s/s by (11). This is (13) with r=0 and empty sum, since root occupancy is monotone. Applying (14) to T_0 yields (15) also for r=0, with exponent one. 

## 5. Limit law, moments and critical flux distribution

For t>=0 the limiting transforms (15) are continuous at 0 and equal 1 there. The continuity theorem for Laplace transforms of nonnegative random variables gives a finite probability law for Y=lim_d T_0/N_x and convergence to it. By uniqueness of Laplace transforms, (15) for r>=1 identifies S_{r+1} as the distribution of the sum of r+1 independent copies of Y. No joint independence claim for successive actual hitting increments follows from this. The same transform convergence for all t in (-1,0) supplies a uniform bound on a fixed small positive exponential moment, e.g. E exp(T_r/(2N_x)), and indeed a stronger margin for any chosen eta<1 by taking a larger eta'<1. Uniform integrability therefore yields all positive integer moments and exponential moments at eta<1. Differentiating the limiting log transform near t=0, using W_0(t/e)=t/e-(t/e)^2+O(t^3), gives mean (r+1)/e and variance 3(r+1)/e².

Y and S_j are positive almost surely since their transforms tend to zero as t->infinity. They have no atoms: the principal Lambert W branch is analytic on C minus (-infinity,-1/e] by NIST DLMF §4.13 https://dlmf.nist.gov/4.13, directly checked. The transform formula in (15) extends holomorphically to Re t>0 via uniqueness of analytic continuation and its own formula there; the denominator cannot vanish there since W_0=-1 only at argument -1/e. Taking t->-i omega from Re t>0 gives the characteristic function phi(omega)=(1+W_0(-i omega/e))^-j, by bounded convergence on the probability integral and continuity on the imaginary axis. It tends to zero as |omega|->infinity, since any bounded W value would keep |W e^W| bounded, contrary to its argument. For two independent copies X,X' of S_j,
  (1/(2T))integral_{-T}^T |phi(omega)|² d omega
     = E[sin(T(X-X'))/(T(X-X'))] ->P(X=X')
by dominated convergence, interpreting the ratio as 1 at zero. The left tends to zero, so no atoms. This gives continuity at every evaluation point in (3).

For clarity the critical limit is genuinely nontrivial at every finite lambda>0. If S_j were bounded below by a positive lambda, its transform would be <=exp(-lambda t), inconsistent with (1+W_0(t/e))^-j decaying only as an inverse power of log t (or simply W_0(t/e)<=log t for t large). Thus P(S_j<lambda)>0. If S_j had a finite upper bound, its transform would be entire in t, whereas (1+W_0(t/e))^-j diverges as t decreases to -1 from above, where W_0 reaches -1. Identity theorem on t>-1 contradicts bounded support. Hence P(S_j>lambda)>0. These arguments also guarantee nondegeneracy without using the variance calculation.

If n/N_x->lambda>0, (2) and nonatomicity yield (3). For each t>0, P(S_{r+1}<=lambda)<=e^{t lambda} s(t)^(-(r+1)), which tends to zero as r->infinity; thus the limiting tails define a probability distribution on the nonnegative integers. The renewal count representation follows because P(K(lambda)>=r+1)=P(S_{r+1}<=lambda). If n/N_x->0, (2) and no atom at zero give P(R_n>=1)->0. If n/N_x->infinity, (2) and finiteness give P(R_n>=r)->1 for every fixed r. The log-scale statement follows by continuity of logarithm on positive finite laws. This completes the proof.

## 6. Explicit models in and beyond Contat–Laulin

(A) Poisson with mean x: a(t)=exp(t), B(y)=J_0(2sqrt y), kappa=j_{0,1}²/4≈1.44579649, C=-B'(kappa)=J_1(2sqrt(kappa))/sqrt(kappa)>0, by standard Bessel series/zeros as cited in asymptotic companion. Thus sharp threshold is x log n≈kappa: if limsup x log n<kappa then n/N_x->0; if liminf x log n>kappa then n/N_x->infinity (x->0 assumed), by taking logarithms. The actual window is n Cx e^-kappa/x->lambda; equivalently for 0<lambda<infinity,
  kappa/x = log n - log log n + log(C kappa/lambda)+o(1).
The logarithmic shift is essential: at x=kappa/log n the scale ratio tends to zero. Prior Contat–Laulin Theorem 3 excluded unbounded Poisson and specifically asked its extension; here much sharper than an exponent.

For fixed m uniform labelled drivers, let x=m/n->0 and suppose n/N_x->lambda in (0,infinity); then x~kappa/log n. Couple Poisson arrivals of means x±x³ per vertex with a common infinite uniform preference sequence, using independently chosen Poisson total counts of means n(x±x³). Their deviations from m have magnitude n x³ >> sqrt(n x), so with probability tending to one the two counts bracket m (by Chebyshev). Their normalized critical scales have the same limit since
   log [(x±x³)e^-kappa/(x±x³)/(x e^-kappa/x)] = O(x)->0.
Monotonicity in arrivals and (3) now sandwiches the fixed-m flux tails to the same limits. Subcritical and supercritical statements for limsup/liminf m log n/n relative to kappa follow by monotone comparison with fixed constants strictly between, using Poisson threshold in the same way. This proves the rare critical window for the original labelled-driver count model as well.

(B) Binary law of Contat–Laulin Theorem 2: set a(t)=1+t², so x=sqrt(alpha/(2-alpha)), since mu_x(2)=x²/(1+x²)=alpha/2, and a0 normalized accordingly. Then B(y)=cos y, kappa=pi/2, C=1. The sharp threshold in their mean parameter is alpha (log n)²≈pi²/2: below that constant flux tends zero, above tends infinity (strict limsup/liminf). Exact first-hit scale N_x=exp((pi/2)/x)/x and finite nonzero window n x exp(-(pi/2)/x)->lambda sharpen their Theorem 2/Corollary 1, which gave exponent log^-2+o(1), not this constant or distribution.

(C) Geometric number of arrivals with mu_x(j)=(1-x)x^j, 0<x<1: a(t)=1/(1-t), B(y)=1-y, kappa=C=1. Therefore N_x=exp(1/x)/x, exact threshold x log n≈1, or equivalently for mean alpha=x/(1-x), alpha log n≈1. The precise window uses x (equivalently N_x=(1+alpha) exp(1+1/alpha)/alpha). This is the other unbounded arrival example explicitly mentioned in source Extensions.

(D) General rare groups k>=2, mu_x(0)=1/(1+x^k), mu_x(k)=x^k/(1+x^k), a(t)=1+t^k. Then B(y)=sum_{j>=0}(-1)^j y^{kj}/(kj)!, B^(k)=-B and B(0)=1, B'(0)=...=B^(k-1)(0)=0. Its first positive zero is finite and simple: if B stayed positive, B^(k)<0, repeated integration gives each derivative of order 1,...,k-1 strictly negative for y>0. In particular B' strictly negative and nonincreasing (if k=2 then B''=-B<0 directly), hence bounded above by a negative constant after y=1, contradiction to B>0 forever. At first zero B' remains strictly negative by integrating the same inequalities on the preceding interval. Thus our theorem applies with k-specific kappa_k and C_k=-B'(kappa_k). For mean alpha=k x^k/(1+x^k), sharp threshold alpha(log n)^k≈k kappa_k^k, exact finite nonzero profile given by the same Lambert-W law. This refines source Theorem 3 for the single-type bounded subclass.

In general any weight series a as stated with first nonzero positive-arrival coefficient a_k yields mean alpha(x)~k a_k x^k; the sharp threshold translates to alpha(log n)^k≈k a_k kappa^k under the simple-zero hypothesis. The separately audited automatic-zero addendum proves the simple-zero property for all analytic nonnegative weight series with some a_j>0 for j≥2, and gives a uniform-family extension under stated convergence. It does not encompass arbitrary stochastic families or a dominant-singleton-only limit.

## 7. Prior attribution and scope

Contat–Laulin 2501.03195 source Theorems 1–3 and explicit Extensions directly inspected. We credit them with the zero positive-density threshold, linear flux law, natural coupling and log-power exponents for bounded arrivals; our contribution is the exact first-hit law, exact threshold constants, loglog shift and finite nonzero flux window in the listed models plus general Borel-zero criterion. Our fixed-load success equivalent from earlier companion is consistent with their zero-threshold theorem but stronger on the rare event of no overflow, not an improvement to their typical linear flux law. Their threshold theorem did not include unbounded Poisson/geometric critical window; those were explicitly open in the source. Full exact enumeration prior sources are in the companion papers. Lambert W analytic branch facts are classical (direct DLMF §4.13), and the Laplace continuity and uniqueness theorems are standard.

Indexed conventional searches for "parking on random recursive tree", logarithmic thresholds, Bessel/Lambert W and exact source revealed Contat–Laulin and related Cayley/GW models, not an exact matching critical-window theorem. Direct prior archive gates were unavailable in this phase; no bypass attempted. Novelty/priority remains provisional and no external review or Lean claim. This is a single coherent recursive-tree-parking program with all-load exact enumeration, fixed-load rare-success equivalents and rare-arrival critical hitting law.
