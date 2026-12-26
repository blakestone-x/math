# Completing the recursive-tree parking rare window: dominant singleton arrivals, escaping Borel zero, and universal Lambert-W law

**Internally independently audited mathematical extension, 26 Dec 2026.** Two independent cold audits passed on exact frozen 24,426-byte source SHA9c35f7f6575829345979988f83522a1ce2a4325118302ed45963183f4a8ad15e. Companion to the exact recursive-tree enumeration (11609B SHA8e2bb628b56bc6903184b21ffb1b90d9419ff812a0c2151b80b462a1b502b8f6), rare-window theorem (21233B SHAea8a6766eac7becbb37069094baee8c1ef644d483f8c2c6c4881119482a4062e), and automatic-zero/uniform-family addendum (6990B SHAac2fc47f2c00decbb3086bbb01aebb5e8d2bb3a96dda5568f5798a5aad6692cc), all independently audited. This closes the dominant-singleton case excluded by the earlier compact-zero argument and, in conjunction with that theorem, covers all bounded arrival laws under Contat–Laulin's exact Theorem 3 assumptions. It is one consolidated research program, not separate discovery counts. Novelty remains provisional; no direct prior gate was bypassed.

## 1. Model and statements

An unordered recursive tree T_n on [n] grows by independently attaching each new vertex to a uniformly sampled earlier vertex. Every vertex holds one car at most. Iid local arrival counts are assigned on vertices; excess cars walk toward the root and exit when all reachable spots are taken. Let R_n be outgoing flux. Within a fixed arrival law this process is nondecreasing in n under the natural coupling. For r>=1 let T_r be the first tree size with R_n>=r; T_0 is instead the first size at which the root becomes occupied.

Let x tend to zero, and for each x choose a polynomial with nonnegative coefficients
   a_x(t)=1+c_x t+sum_{j=2}^K d_{j,x} t^j,
where the degree bound K>=2 is fixed, c_x->c_*>0, every d_{j,x}->0, and at least one d_{j,x}>0 for each sufficiently small x. The arrival distribution is proportional to the evaluated coefficients, exactly
   mu_x(j)=[t^j]a_x(t) x^j/a_x(x).
No relation between the rates x and d_{j,x} is required. Write
   1/a_x(t)=sum_{m>=0} b_{m,x} t^m,
   B_x(y)=sum_{m>=0} b_{m,x} y^m/m!,
   kappa_x=first positive zero of B_x, C_x=-B_x'(kappa_x)>0.
These zeros exist and are simple by the automatic-zero Volterra lemma in the earlier audited addendum. Here kappa_x escapes to infinity and C_x tends to zero, so the older compact-zero uniformity argument does not apply.

**Theorem A (all vanishing higher-rate polynomial families).** Put delta_x=sum_{j>=2}d_{j,x}. Then
   kappa_x -> infinity,
   c_x kappa_x = log(1/delta_x)+O(log log(1/delta_x)),
   C_x ~ (1/c_*) sum_{j=2}^K d_{j,x} kappa_x^{j-2}/(j-2)!,
   e^(-c_x kappa_x) ~ C_x/c_*.
The exact critical size scale is
   N_x = exp(kappa_x/x)/(C_x x).                             (1)
For every fixed integer r>=0, T_r/N_x converges in law to a positive finite nonatomic random variable S_{r+1}, whose Laplace transform is
   E exp(-t S_{r+1}) = [1+W_0(t/e)]^(-r-1),       t>=0,       (2)
with W_0 the principal Lambert W branch. S_{r+1} is distributed as the sum of r+1 iid copies of S_1. All positive integer moments converge, and exponential moments converge for each real exponent eta<1. For n/N_x->lambda in (0,infinity), the limiting flux tails are P(S_{r+1}<=lambda), r>=1. Below the scale (ratio 0) flux goes to zero; above it (ratio infinity) flux goes to infinity in probability. This is the same universal marginal renewal-count law as the earlier critical-window theorem, not a claim of joint iid hitting increments.

For the canonical example a_x(t)=1+t+epsilon_x t², epsilon_x->0, put theta=(1-sqrt(1-4epsilon_x))/2 and psi=(1+sqrt(1-4epsilon_x))/2. For sufficiently small x these are distinct positive numbers and
   B_x(y)=[psi e^(-psi y)-theta e^(-theta y)]/(psi-theta),
   kappa_x=log(psi/theta)/(psi-theta),
   C_x=theta e^(-theta kappa_x)=psi e^(-psi kappa_x).           (3)
These are exact, by partial fractions or the initial-value ODE. In particular kappa_x=log(1/epsilon_x)+O(epsilon_x log(1/epsilon_x)) and C_x~epsilon_x. Formula (1) with exact kappa_x applies at all coupled rates, even when epsilon_x is much smaller than x or conversely. The approximation kappa_x~log(1/epsilon_x) does NOT in general substitute into its exponential scale.

**Theorem B (dominant singleton in Contat–Laulin).** Use the exact notation of their 2025 arXiv:2501.03195 Theorem 3: alpha is the mean arrivals, a stochastically increasing bounded-support family mu_alpha with support in {0,...,K}, mu_alpha({0,1})<1 at positive alpha, and for each j>=1 either eventual zero or
   mu_alpha(j)~q_j alpha^(beta_j j), q_j>0, beta_j>=1/j.
Write beta_*=min beta_j over eventually present indices. Suppose the sole minimizer is j=1. The source's mean assumption then forces beta_*=beta_1=1 and q_1=1. Define
   gamma_j=j(beta_j-1)>0 for eventually present j>=2;
   gamma=min gamma_j; d=max{j>=2: gamma_j=gamma}.
At least one higher index is eventually present by nontriviality and finite support. Put
   x=alpha,
   a_alpha(t)=1+ [mu_alpha(1)/(mu_alpha(0)alpha)] t
                   +sum_{j>=2}[mu_alpha(j)/(mu_alpha(0)alpha^j)] t^j,
   L=log(1/alpha).
Then the exact Borel zero and slope satisfy
   kappa_alpha = gamma L -(d-2)log L
                   + log( (d-2)!/(q_d gamma^(d-2)) ) +o(1),  (4)
   C_alpha ~ q_d gamma^(d-2)/(d-2)! * alpha^gamma L^(d-2).    (5)
The exact scale N_alpha=exp(kappa_alpha/alpha)/(C_alpha alpha) has the same law (2). In particular
   log T_r ~ gamma log(1/alpha)/alpha       in probability,
and for each r>=0,
   log T_r - kappa_alpha/alpha +log(C_alpha alpha)
        => log S_{r+1}.
The sharp leading threshold is alpha (log n)/(log log n) ~ gamma: for sequences alpha_n->0, strict limsup below gamma makes flux vanish; strict liminf above gamma makes flux diverge. The exact finite-profile window is n/N_alpha->lambda in (0,infinity), not obtained simply by fixing the leading ratio. This is a logarithmic correction to the source's exponent-only threshold when beta_*=1.

For all other source bounded cases, at least one dominant index j>=2; earlier automatic-zero/uniform-family addendum proves exact window with x=alpha^beta*, a_alpha normalized by x, limiting kappa_* finite positive. Together these cases exhaust the bounded Theorem 3 assumptions. The result also recovers earlier exact binary and Poisson/geometric analytic examples; arbitrary unbounded families are not claimed.

## 2. Exact Volterra identities and estimates up to the escaping zero

Suppress x in coefficients. Let I f(y)=integral_0^y f(v)dv. The coefficient identity a(t) sum b_m t^m=1 gives the exact Borel equation
   B(y)+c I B(y)+sum_{j=2}^K d_j I^j B(y)=1,
and after differentiation
   B'(y)+c B(y)=-R(y),   R(y):=sum_{j=2}^K d_j I^(j-1)B(y).  (6)
All statements are entire-function identities, by termwise series or direct repeated integration.

Since a_x(t) converges locally uniformly to 1+c_*t, on a fixed sufficiently small closed disk |t|<=R0 every a_x is bounded away from zero. For instance choose R0>0 so c_*R0<1/4 and all a_x close uniformly to this linear polynomial; eventually |a_x-1|<=1/2 there. Cauchy's bound gives |b_{m,x}|<=2 R0^-m, and coefficientwise b_{m,x}->(-c_*)^m. Hence B_x and all fixed derivatives converge locally uniformly on the entire plane to exp(-c_* y). This entails kappa_x->infinity because B_x is positive on every fixed positive compact interval for sufficiently small x. Its own first finite positive zero is guaranteed by (6) and nonnegative coefficients, as proved in the earlier addendum. On [0,kappa] we have B>=0, and R>=0 is nondecreasing there: each I^(j-1)B is nondecreasing (j>=2). Variation of constants for (6) gives
   0<=B(y)<=e^(-cy),  y in [0,kappa],
   B(y)=e^(-cy)-integral_0^y e^(-c(y-v))R(v)dv.
In particular
   C=R(kappa),
   e^(-c kappa)=integral_0^kappa e^(-c(kappa-v))R(v)dv.         (7)

For y>=2 and y<=kappa, define D(y)=sum_{j=2}^K d_j y^(j-2)/(j-2)!. For all sufficiently small x, R(y) is bounded above and below by fixed positive constants times D(y), uniformly in this full interval. Indeed
   I^(j-1)B(y)= integral_0^y (y-v)^(j-2)/(j-2)! B(v)dv
               <= y^(j-2)/[(j-2)! c]
by the exponential upper bound and c>=c_*/2. For the lower bound integrate only v in [0,1], where B converges uniformly to strictly positive exp(-c_*v), and y-v>=y/2. Because K fixed the factors 2^(-(j-2)) are uniformly positive. This proves the comparison; indices with d_j=0 contribute nothing.

For delta=sum d_j and large kappa, D(kappa)<=constant delta kappa^(K-2). Also D(y)>=constant delta for y>=2, since K fixed and y^(j-2)/(j-2)! bounded below on y>=2. In (7) upper-bound R everywhere by its value C=R(kappa) to get e^(-c kappa)<=C/c<=constant delta kappa^(K-2). Lower-bound by integrating v in [kappa-1,kappa], where R(v)>=constant delta and e^(-c(kappa-v)) bounded below uniformly, to get e^(-c kappa)>=constant delta. Thus for constants independent of x,
  log(1/delta)-(K-2)log(kappa)-O(1) <= c kappa
                                           <= log(1/delta)+O(1).
Since delta->0 and c stays bounded away from zero, kappa=O(log(1/delta)); plugging into the lower bound proves Theorem A's logarithmic estimate and kappa~log(1/delta)/c_*.

For each fixed integer j>=2, dominated convergence yields
   I^(j-1)B(kappa) / [kappa^(j-2)/(j-2)!]
      = integral_0^kappa (1-v/kappa)^(j-2) B(v)dv -> 1/c_*.
Here the factor interpreted as 1 if exponent zero, indicator v<=kappa, B locally converges to exp(-c_*v), and the entire integrand is dominated by exp(-c_*v/2) using (6). The same limit holds replacing kappa by kappa-s for every fixed real s>=0 and using the same scale kappa^(j-2), since kappa-s diverges and (kappa-s)/kappa->1. Because there are only finitely many j, the respective relative errors are uniform over j, even if the d_j have arbitrary different growth rates or vanish. Consequently
   C=R(kappa)~(1/c_*) D(kappa), and R(kappa-s)/C->1
for each fixed s>=0. The factor R(kappa-s)/C lies in [0,1] by monotonicity, and (7) after substitution s=kappa-v gives
  e^(-c kappa)/C = integral_0^kappa e^(-cs) [R(kappa-s)/C]ds
                 -> integral_0^infinity e^(-c_*s)ds =1/c_*
by dominated convergence. This also shows C->0. All claims of Theorem A before (1) proved.

## 3. The key uniform relative derivative control despite C->0

The old compact-zero proof bounded B derivatives by absolute constants near a bounded zero. Here the zero diverges and its derivative C vanishes, so that argument cannot be transplanted without a relative bound. We prove one uniform around the escaping zero and along the entire rescaled tail.

First bound the finite state of derivatives at y=kappa in units of C. We know B(kappa)=0, B'(kappa)=-C. For j>=2 and 1<=p<=j-1, the same exponential upper estimate gives
   I^p B(kappa) <= kappa^(p-1)/[(p-1)! c].
On the other hand, the lower comparison established in §2 gives
   I^(j-1)B(kappa)>=const kappa^(j-2)
with a constant uniform for j in {2,...,K}, and C>=d_j I^(j-1)B(kappa). Therefore
   d_j I^p B(kappa) <= const C kappa^(p-j+1) <= const C
for sufficiently large kappa and all 1<=p<=j-1; if d_j=0 LHS zero, so no division by d_j is needed. For p=0 the same upper bound is trivial since B(kappa)=0.

Differentiate (6) ell-1 times for ell>=1:
   B^(ell)=-c B^(ell-1)-sum_{j=2}^K d_j H_{j,ell},
   H_{j,ell}=I^(j-ell)B if j>=ell,
              B^(ell-j) if j<ell.
This uses D(I f)=f, with I^0 the identity. At kappa the primitive terms have the bound just proved (when ell>=1, j-ell<=j-1); the remaining derivatives have lower order than ell-1, and d_j are uniformly bounded. Induction through ell=K-1 proves
   max_{0<=ell<K}|B^(ell)(kappa)| <= H C                     (8)
with H independent of x. For ell=K the differentiation gives the constant-coefficient ODE
   B^(K)+c B^(K-1)+sum_{j=2}^K d_j B^(K-j)=0.                (9)
Let V=(B,B',...,B^(K-1)) and M its companion matrix V'=MV. All coefficients of M are uniformly bounded because c->c_*, d_j->0 and K fixed. Fix any subordinate matrix norm, e.g. max row sum with vector sup norm, and L0>=1 uniform bound for ||M||. By entire ODE uniqueness,
   V(kappa+z)=e^(zM)V(kappa), z complex.
Taking the first coordinate of M^m e^(zM)V(kappa) and using (8) gives the crucial global bound
   |B^(m)(kappa+z)| <= H C L0^m e^(L0 |z|), for all m>=0.   (10)
Moreover B(kappa)=0 and B'(kappa)=-C, so by integrating derivatives along the segment,
   |B(kappa+z)| <= H C L0 |z| e^(L0|z|),
   B(kappa+z) = -C z + O(C |z|² e^(L0|z|)),
   B'(kappa+z)=-C+O(C |z| e^(L0|z|)),                       (11)
uniformly over all sufficiently small x, with constants depending only on the uniform coefficient bound and K. This proves the full relative control; no estimate deteriorates with kappa or C.

## 4. Exact inverse/generating functions and real normalized tail

By the exact enumeration theorem, with the current x-specific polynomial a=a_x but evaluated at x, the unnormalized vertex/car weighted overflow EGF is
   F(z,x,u)=w-log a(xu)-log S(w,u),
   S(w,u)=sum_{j>=0}(xu)^j B^(j)(xw),
   z=Z(w)=integral_0^w e^-v B(xv)dv.
Set z_0=1/a(x). The probabilistic interpretation remains exact at every x:
   zF_z=sum_{n>=1}E[u^(R_n)] (a(x) z)^n.                   (12)
All coefficients in z,u are nonnegative. This identity first valid for |z|<z_0 and |u|<=1 is as in earlier rare-window theorem.

The reciprocal coefficient uniform bound from §2 implies that for x<R0,
   integral_0^infinity e^-v B(xv)dv=sum_m b_m x^m=1/a(x)=z_0
by absolute Fubini. Put w_c=kappa/x, rho=Z(w_c), N=exp(kappa/x)/(Cx). For any fixed real s,
   N[z_0-Z(w_c-s)]
       =integral_{-s}^infinity e^-q B(kappa+xq)/(Cx)dq.
By (11), for q fixed the integrand converges to -q e^-q, and its absolute value is <=H L0 |q|e^-q exp(L0 x |q|). On the positive half line, for x<=1/(2L0) this is at most H L0 q exp(-q/2); for bounded negative q it is uniformly bounded. Thus dominated convergence on the full infinite tail, not a truncated interval, yields
   N[z_0-Z(w_c-s)] -> e^s(s-1),                              (13)
uniform in s on any compact real interval (dominate the error over a containing interval). At s=0, N(rho-z_0)->1, so rho>z_0 eventually. N->infinity because kappa/x->infinity and Cx->0. In the real inverse, Z'(w)>0 for w in [0,w_c).

For each fixed t>-1 set h=exp(-t/N), z=z_0 h. Since z_0->1 and rho-z_0~1/N, z lies in [0,rho) for all sufficiently small x, including t in (-1,0). Let w be its real inverse. From N(z_0-z)->t, monotonicity, and (13), choosing two fixed positive s values bracketing the solution gives
   s_x=w_c-w -> s>0, e^s(s-1)=t, s=1+W_0(t/e).             (14)
This step uses only compact-s expansion; the a priori unknown s_x is trapped by the two bracketing values, so no circular assumption about it being bounded.

At z<rho, analytic continuation of w along the real interval exists by the inverse theorem, and B(xw)>0. For each fixed finite overflow coefficient [u^r]F, its expression from the formal logarithm is analytic locally in z at every real point in [0,rho), because its denominator is B(xw) and a(0)=1. This expression agrees near z=0 and propagates along the interval by uniqueness. Each such coefficient has nonnegative z series by (12); by Pringsheim its radius cannot be less than rho, since any smaller positive real radius would be a singular point on that analytic continuation. Hence sums of finitely many overflow coefficients are genuinely convergent at z=z_0 exp(-t/N) even when -1<t<0. This is important for moments. We make no assertion about infinite overflow PGF convergence outside |z|<z_0.

## 5. Uniform local overflow generating function and hitting transforms

Differentiate F in z:
   F_z=(1-S_w/S)e^w/B(xw).
For the w in (14), xw=kappa-x s_x. From (10)–(11), uniformly for u in any fixed disk |u|<=u_* with u_*<min(s,1),
   B(xw)/(Cx) -> s,
   S(w,u)/(Cx) -> s-u,
   S_w(w,u)/(Cx) -> -1.
For detail, the j=0 term of S is Cx s_x+O(Cx²), the j=1 term is xu [-C+O(Cx)]=-Cx u+O(Cx²), and (10) bounds all j>=2 by a geometric tail O(Cx²) since x u_* L0<1/2. In S_w=x sum (xu)^j B^(j+1)(xw), the j=0 term is -Cx+O(Cx²), the rest O(Cx²) by the same bound. Uniformity on the disk and s_x->s follow from (14); denominator S/(Cx) is bounded away from zero there. As e^w/N=Cx exp(-s_x) and z->1,
   zF_z(z,x,u)/N -> (e^-s/s)(1+1/(s-u))                     (15)
uniformly on this disk. Coefficient extraction by Cauchy's formula for any fixed u-degree is legitimate, including at t<0 by the finite-coefficient continuation in §4. This is exactly the same Abel-transform limit derived in the compact-zero theorem, now rigorously uniform for the escaping-zero and vanishing-C regime.

Summing the first r coefficients of u for fixed r>=1 in (15) and using (12),
   N^-1 sum_{n>=1}P(R_n<r) h^n
       -> (e^-s/s)[1+sum_{j=1}^r s^-j]=:H_r(t).
Since R_n monotone, P(R_n<r)=P(T_r>n). The elementary geometric sum, including h>1 when the above finite-coefficient series converges, gives
   E[h^(T_r)]=h-(1-h)sum_{n>=1}P(T_r>n)h^n.
For h>1 the equality and finiteness follow by monotone convergence from summing up to T_r-1; T_r is finite a.s. at each fixed x, since some higher arrival type has positive probability and infinitely many direct root children have ≥2 arrivals. For h<1 the same identity follows by bounded geometric sum. As N(1-h)->t, the limit of E exp(-tT_r/N) is 1-t H_r(t). Using t=e^s(s-1) and geometric telescoping, t H_r=1-s^(-r-1). Thus (2) holds for real t>-1 (at t=0 both equal 1), not just t>=0.

For r=0 (root occupation), the root-empty EGF E satisfies E_z=exp(F_0)=e^w/B(xw) by deleting the root with zero arrivals and requiring no overflow from every child. Hence zE_z= sum_{n>=1}P(T_0>n)h^n, same finite-coefficient positivity/continuation to rho, and (15) with factor only e^-s/s. The same hitting identity gives limit s^-1 and hence all r as specified.

Now use the earlier audited rare-window theorem's standard distribution steps, re-stated for clarity. Continuity and value 1 at t=0 imply weak convergence of these nonnegative hitting times by the Laplace continuity theorem. The r=0 limit has transform s(t)^-1; uniqueness identifies r-limit as independent convolution powers in distribution, not joint increments of actual process. Convergence also at negative -1<t<0 supplies a uniform positive exponential moment; hence all polynomial moments and every exponential moment with exponent eta<1 converge by uniform integrability (for any eta choose larger eta'<1). The laws have no atom at zero since transforms tend to 0 as t->infinity. They have no atoms elsewhere because Lambert W principal branch is analytic on C minus (-infinity,-1/e] (NIST DLMF 4.13) and characteristic function is (1+W_0(-i omega/e))^(-r-1), via analytic continuation on Re t>0 then bounded convergence to imaginary boundary. Its modulus tends to 0, since W e^W=-i omega/e implies unbounded |W| when |omega| diverges. The average of squared modulus over [-T,T] equals E[sinc(T(X-X'))] -> P(X=X') for independent copies; that average tends to 0, so no atoms. Thus the hitting convergence can be evaluated at every finite n/N limit. Finiteness yields divergence above scale; positivity yields vanishing below. For finite lambda>0 the tail limits are proper because P(S_{r+1}<=lambda)<=exp(t lambda)s(t)^(-r-1)->0 as r increases. As shown earlier these limits are also genuinely nontrivial at each finite positive lambda (the transform decays slower than exponential at +infinity, excluding a positive lower support bound, and diverges at t=-1 from above, excluding bounded upper support). This completes Theorem A including full limiting flux law and moment statements.

## 6. Specialization to dominant singleton under the source's exact assumptions

The primary source Contat–Laulin arXiv:2501.03195 PDF pages 3–4 (Def general critical window and Theorem 3 lines138–183; Extensions lines196–202) assumes mean alpha, bounded K, mu_alpha({0,1})<1, and each present mu_alpha(j)~q_j alpha^(beta_j j), beta_j>=1/j. For each j absent for all small alpha use coefficient zero. Their beta_*=min beta_j cannot exceed 1 because the sum of j mu_alpha(j) equals alpha with fixed finite K. If its sole minimizer is j=1, beta_1>=1 forces beta_1=1 and every present j>=2 has beta_j>1. The mean constraint then forces q_1=1. More sharply,
   mu_alpha(1)=alpha-sum_{j>=2}j mu_alpha(j),
   mu_alpha(0)=1-alpha+sum_{j>=2}(j-1)mu_alpha(j).
Since every present j>=2 has exponent beta_j j=j+gamma_j>2, we have c_alpha=mu_alpha(1)/(mu_alpha(0)alpha)=1+O(alpha). Our polynomial weights d_{j,alpha}=mu_alpha(j)/(mu_alpha(0)alpha^j) obey d_j~q_j alpha^gamma_j with all gamma_j>0. These are exactly the model of Theorem A for x=alpha; the normalized evaluated coefficients equal original probabilities since a_alpha(alpha)=1/mu_alpha(0).

Let L=log(1/alpha), gamma=min gamma_j and d=max j attaining gamma. With delta=sum d_j, log(1/delta)=gamma L+O(1). Therefore kappa~gamma L, by Theorem A. In D(kappa)=sum d_j kappa^(j-2)/(j-2)! the largest order is uniquely the index d. Indeed if gamma_j>gamma, the ratio to index d term is asymptotic to a fixed constant times alpha^(gamma_j-gamma) kappa^(j-d), which vanishes since kappa~gamma L and any positive power of alpha dominates any fixed power of L. If gamma_j=gamma and j<d, its ratio is a constant times kappa^(j-d)->0. These exhaust present indices other than d; absent indices contribute zero. Thus
   C~ q_d alpha^gamma kappa^(d-2)/(d-2)!
      ~ q_d gamma^(d-2) alpha^gamma L^(d-2)/(d-2)!,
using c_*=1. In e^(-c kappa)~C/c_* take logarithms:
   c kappa=gamma L -(d-2)log kappa +log((d-2)!/q_d)+o(1).
Since c=1+O(alpha) and kappa=O(L), replacing c kappa by kappa introduces only O(alpha L)=o(1). Since log kappa=log L+log gamma+o(1), equation (4) follows, and the previous C equivalent is (5). Neither the source's rate asymptotic nor (4) gives errors o(alpha); consequently we keep exact kappa_alpha (not its displayed approximation) in exp(kappa_alpha/alpha). This is deliberate and essential to the sharp law.

Taking logs in exact N_alpha and using log C=-gamma L+O(log L), obtain log N_alpha~gamma L/alpha. For any sequence alpha_n->0 and n->infinity, if limsup alpha_n log n/L<gamma then n/N_alpha->0, and strict liminf above gamma gives n/N_alpha->infinity, by comparing log n with log N_alpha (both diverge). The same leading threshold may be written with loglog n instead of L: putting H=log n, the value alpha H/log H converging to any positive finite a forces L=log H-loglog H-log a+o(1), so L/log H->1. If alpha H/log H->0 then eventually alpha<=log H/H, hence L>=log H-loglog H, and alpha H/L->0. If alpha H/log H->infinity then eventually alpha>=log H/H, hence L<=log H-loglog H and alpha H/L->infinity. Subsequence argument gives strict limsup/liminf implications in the threshold statement when the ratios do not converge. At n/N_alpha->finite lambda the exact law follows directly from (2). The log hitting statements follow since S_{r+1} positive finite; log T_r-log N_alpha is tight and converges to log S_{r+1}.

If the prior minimizer set contains some j>=2, previous compact-zero uniform-family addendum applies with x=alpha^beta* and finite positive limiting Borel zero. By contrast this manuscript handles exactly the remaining dominant-singleton case; indeed if beta*=1 and no j>=2 attains it, then j1 must be present and the just-verified reasoning applies. Thus no bounded case in the stated source assumptions is left out.

## 7. Prior and audit qualifications

Direct source: Contat & Laulin, *Parking on the Random Recursive Tree*, https://arxiv.org/pdf/2501.03195, Theorem 3, PDF pp3–4 lines138–183, and their explicit Extensions p4 lines196–202 asking finite nonzero flux regime and exact theta order. Their prior zero-density theorem and log-power bounds are fully credited; this theorem supplies the missing precise scale, distribution and logarithmic correction, not the original discovery of density zero. Indexed search 26 Dec 2026 for singleton-dominant exact parking scales, Lambert W critical first-hit, and Contat–Laulin follow-up yielded source paper and related literature, no matching exact dominant-singleton result. Earlier archive gates were unavailable and not bypassed. Mathematical priority remains provisional; no Lean or external reviewer claims. This addendum uses only the earlier exact inverse enumeration, elementary Volterra/ODE estimates, and the demonstrably uniform Abel-transform argument above, not an assumption of uniform fixed-load saddle asymptotics.


Additional attribution: the universal summand is a scaled known Lambert jump distribution, Pakes Axioms 2026 15(8),574 Eq.(18), DOI10.3390/axioms15080574; earlier mixture Kalugin–Jeffrey–Corless arXiv1103.5640v1 Theorem3.5 Eq.(45). See the existing rare-window credited appendix. Parking-specific escaping-zero scale and convergence are the contributions, not discovery of the special-function law.
