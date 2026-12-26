# Exact second-order annealed survival in static Bernoulli branching scenery

## Abstract

For the nearest-neighbour simple random walk branching model in a static iid Bernoulli scenery, with critical binary branching (zero or two equally likely) at sites of branching density p and deterministic one-child reproduction at the other sites, we prove the second-order annealed survival asymptotics in every dimension. Write c=2/p, v=p(1−p), and let G_d=sum_(j≥0) P_0(S_j=0) in transient dimensions. For 0<p<1, the probability b_n of survival at generation n satisfies

- d=1: b_n = c/n + C_1 n^(-3/2) + o(n^(-3/2)).
- d=2: b_n = c/n + C_2 (log n)^2/n^2 + o((log n)^2/n^2).
- d≥3: b_n = c/n + C_d log n/n^2 + o(log n/n^2).

The exact coefficients are

    C_1 = c³ v sqrt(2/π) (5−2^(3/2))/3 > 0,
    C_2 = c³ v/(4π) > 0,
    C_d = (c³ v/2)(G_d−1)−c  (d≥3).

The first assertion resolves Engländer and Sieben's Conjecture 6.1 (2010), as restated by Chen, Gu and Zhao (2026), including its exact positive constant. We use a single-site sensitivity interpolation, rather than approximating the nonlinear survival function by a Taylor series without controlling local covariance. It gives the exact first-order Green-kernel response in both the local one-site and summed-square norms necessary to extract the annealed second-order terms. No novel claim is made for the classical critical first-order survival law.

## 1. Source and model

János Engländer and Nándor Sieben, *Critical branching random walk in an IID environment*, Monte Carlo Methods Appl. 17(2) (2011), 169–193, DOI 10.1515/mcma.2011.008; arXiv:1003.4950v1, 25 March 2010, Section 6.2, Conjecture 6.1, primary source https://arxiv.org/html/1003.4950v1. Their notation uses cookie density p_cookie, with q=1−p_cookie the density of branching sites. They ask for a positive C in the d=1 expansion 2/(qn)+C n^(−3/2)+o(n^(−3/2)), based on simulations. Their model moves, then reproduces at the new site. Xinxin Chen, Chenlin Gu and Zhiqi Zhao, *Branching random walk in random environment*, arXiv:2608.13084v1, 13 August 2026, Section 1 Equation (1.5), primary source https://arxiv.org/html/2608.13084v1, restates the same open question with p the density of branching sites and reproduction before movement. Their Theorem 1.3 establishes a uniform quenched first-order estimate and Theorem 1.4 a quenched Yaglom law. Engländer and Peres are credited in that source for the earlier special-case first-order quenched estimate. We adopt the latter notation p (so the original source's q=p here), and prove the annealed second-order assertion and further dimension-dependent conclusions.

Let ξ=(ξ_x)_(x∈Z^d) consist of iid Bernoulli(p) variables, 0<p<1, sampled once and held fixed throughout the process. At a site with ξ_x=1, one particle produces zero or two children, each with probability 1/2; at ξ_x=0 it produces exactly one. All individual reproduction trials and child jumps are independent conditional on the environment. Each child jumps to a uniformly random nearest neighbour in Z^d. Let P be the nearest-neighbour transition operator, so (Pf)(x)=(1/(2d))sum_(|e|_1=1) f(x+e). Denote its t-step transition kernel by p_t(x,y), or p_t(y−x), and p_0(x,y)=1_(x=y).

The quenched survival probability u_n(x)=P_x^ξ(Z_n>0) in the reproduction-then-move convention satisfies exactly

    u_0(x)=1,
    u_(n+1)(x) = (P u_n)(x) − (ξ_x/2) (P u_n(x))².               (1)

This follows from the generating functions of the two offspring laws; at an open/branching site nonextinction of at least one child gives (1/2)[1−(1−P u_n)^2]. In the original move-then-reproduce convention, the quenched survival v_n solves v_0=1 and v_(n+1)=P[v_n−(ξ/2)v_n²]. Induction using (1) gives v_n=P u_n for every n, including n=0. Stationarity of the environment therefore gives identical annealed survival probabilities, b_n=E u_n(0)=E v_n(0), although the quenched functions may differ.

Notation: all L² norms and expectations without a process subscript are over the scenery. E_x^S is ordinary walk expectation. Constants may depend on d,p and fixed tolerances but not on n or the sites under consideration. Write c=2/p, v=p(1−p), and η_x=ξ_x−p, so E η=0, E η²=v.

Classical ingredients below are the finite-product variance (Efron–Stein) inequality, Hoeffding's inequality, simple-walk local central limit/heat kernel estimates, and a size-biased spine identity. The latter is the binary specialization of the spine method used for first-order survival in Chen–Gu–Zhao Section 4.1, proved directly here. No outside second-order input is assumed.

## 2. Quantitative high-probability scenery and survival bounds

We first establish the estimates needed to control the sensitivity products uniformly. For simple walk in every fixed d≥1,

    sup_z p_m(z) <= C_d (m+1)^(-d/2) <= C_d (m+1)^(-1/2).        (2)

The standard estimate follows, for example, by the Fourier formula with nearest-neighbour characteristic function d^(-1)sum cos θ_i: absolute value is less than one off the two maximizer neighbourhoods of 0 and (π,...,π); there it is bounded by exp(−c distance²); integration gives C(m+1)^(-d/2). In addition ||p_m||_2²=p_(2m)(0), by symmetry and convolution, so ||p_m||_2<=C(m+1)^(-d/4).

### 2.1. Weighted scenery sums

For a walk block of M steps, let L_M(z) count time indices 0,...,M−1 visiting z. The moment bound

    E^S_x[L_M(z)^r] <= r! (C sqrt(M))^r,     r≥1,

holds uniformly in starting point and site. Expand the r-th power in ordered time indices (at most r! reorderings, allowing equal indices). By the Markov property, the sum over each successive time increment ≤M of a transition to z is bounded by sum_(j≤M) sup_w p_j(w) <= C sqrt(M) using (2). This proves the bound, also for the first time increment. Thus E exp(L_M(z)/(2C sqrt(M)))<=2, so the walk local-time maximum exceeds M^(3/4) with probability at most a polynomial in M times exp(−c M^(1/4)), by union over the O_d((M+1)^d) possible sites relative to its start. For M sufficiently large the polynomial is absorbed into exp(−c' M^(1/4)).

Let w_j be arbitrary deterministic weights in [0,w_*], with w_*>0, on that block. Given the path, the centered weighted scenery sum is sum_z η_z a_z, where a_z=sum_(j:S_j=z)w_j. On the good local-time event,

    sum_z a_z² <= w_*² sum_z L_M(z)² <= w_*² M max_z L_M(z)
                <= w_*² M^(7/4).

Since the η_z are independent centered variables of range length one, Hoeffding's inequality conditional on the path implies for each fixed τ>0

    P_(ξ,S)( |sum_j w_j η_(S_j)| > τ w_* M )
        <= C_τ exp(−c_τ M^(1/4)).                                (3)

This holds uniformly for the starting site; stationarity and the same proof allow any block of consecutive walk times. It also holds up to a fixed multiplicative constant when a prescribed one site of the environment is set to zero or one: this is simply conditioning on an event of probability at least min(p,1−p), leaving other sites iid. We use no endpoint conditioning of the walk.

For later uniform statements, fix an outer scale N and δ=1/8. Let R=ceil(N^δ), and consider any consecutive walk segment whose deterministic associated time indices j are a decreasing sequence within {R,...,N−1}. Applying (3) on the intersection with dyadic blocks [2^h R,2^(h+1)R), weights w=1/j, gives the following: with joint exceptional probability at most C_τ exp(−c_τ N^κ) for some κ>0 independent of sites and segment endpoints,

    |sum_(j in segment) (ξ_(walk at j) − p)/j|
        <= 2τ sum_(j in segment) 1/j + o(1).                    (4)

Here and below o(1) depends only on N and the fixed tolerances, uniformly in all these choices. Indeed a block intersection with length M≥N^(δ/2) uses (3), with w_* the reciprocal of the block lower endpoint. Since the weights vary by at most factor two, τ w_* M≤2τ sum 1/j. For shorter intersections the deterministic error is at most M/R≤N^(−δ/2); there are O(log N) blocks, giving o(1). For large intersections the failure probability is exponentially small in N^(δ/8), and the logarithmic union bound is absorbed. The same argument applies when ξ at one prescribed site is forced to zero or one. No independence between the blocks is required. For an empty segment all statements hold identically.

### 2.2. Exact spine identity and uniform leading survival

For ordinary generation n start at x, the conditional first moment E_x^ξ Z_n is exactly one because every site has mean-one reproduction. Size-bias the finite tree through generation n by Z_n, and pick a uniform surviving leaf from generation n under this biased law. Equivalently a distinguished spine has offspring law size-biased by number of children, chooses its next spine child uniformly, and all other children evolve ordinarily. The probability of a given finite realized tree and particular distinguished terminal leaf under the biased law equals its original tree probability: weighting by Z_n cancels the uniform 1/Z_n factor. In particular the probability that the distinguished leaf is the leftmost surviving leaf (with a fixed order on children) is u_n(x). The expected total number of terminal leaves times that same indicator under the biased law is E_x^ξ Z_n=1.

The spine always has one child at ξ=0 and two at ξ=1; at a branching site, a single nonspine sibling is on its left or right equally likely. The spine path is ordinary simple walk, independent of these left/right choices and with every sibling independently jumping. Write, for j=0,...,n−1,

    a_j^sp = 1 − ξ_(S_j) (P u_(n−1−j))(S_j)/2,
    W_n = prod_(j=0)^(n−1) a_j^sp,
    T_n = sum_(j=0)^(n−1) ξ_(S_j).

The event that all left sibling subtrees have died by generation n has conditional path probability W_n: an open site gives average factor (1/2)*1+(1/2)*(1−P u)=1−P u/2 and a closed site factor one. In the weighted expectation of total terminal leaves with that event, the spine contributes one, and each right sibling contributes one in expectation by criticality, with factor ξ/2 for that choice and with all other a_i retained. Independence across sibling subtrees proves the two exact identities

    u_n(x)=E_x^S W_n,
    1=E_x^S [ W_n (1+sum_(j=0)^(n−1) ξ_(S_j)/(2 a_j^sp)) ].    (5)

All a_j^sp lie in [1/2,1]; hence no division by zero occurs. These are binary versions of the prior general spine formulas.

We show that for every fixed ε>0 there exist positive constants C,c_*,κ such that for large outer scale N, uniformly for all |x|_1≤2N and all R≤m≤N,

    |m u_m(x)−c| ≤ ε                                               (6)

on an environmental event of probability at least 1−C exp(−c_*N^κ). The identical bound holds with scenery at one specified site forced to zero or one, with constants uniform in that site.

Proof. First put R_0=ceil(N^(δ/2)), and fix 0<θ<p/2. Applying (3) with unit weights and ordinary walk length ℓ, its annealed probability of |T_ℓ/ℓ−p|>θ is at most C exp(−c ℓ^(1/4)). By Markov's inequality on its conditional (quenched) probability, with probability at least 1−C exp(−c' ℓ^(1/4)) in scenery this quenched probability is at most C exp(−c' ℓ^(1/4)). Union over R_0≤ℓ≤N and |z|_1≤4N (polynomially many) shows these bounds hold simultaneously except an exponentially small environmental event in a positive power of N. Forced one-site environments inherit the same statement by conditioning. We henceforth fix scenery on this event.

By (5), 1≥E W_ℓ T_ℓ/2. Splitting into T_ℓ≥(p−θ)ℓ and the exceptional path event gives for all such ℓ,z

    u_ℓ(z) <= 2/((p−θ)ℓ) + C exp(−c' ℓ^(1/4)),
    hence u_ℓ(z) <= C_p/ℓ.                                     (7)

For m≥R and |x|_1≤2N, all spine and sibling jump evaluation positions stay within |z|_1≤4N. Equation (7) and a_j≥1/2 give

    sum_j ξ_(S_j)/(2a_j^sp) = T_m/2 + O_p(R_0+log(N+1)).

Indeed for remaining time ℓ≥R_0 the difference between ξ/(2a) and ξ/2 is O_p(1/ℓ), and for ℓ<R_0 it is bounded by one. This estimate is pathwise. The exceptional T_m>(p+θ)m event has quenched probability exponentially small in m^(1/4). Consequently (5) gives

    1 <= [1+(p+θ)m/2 + O_p(R_0+log(N+1))] u_m(x)
              + C_p N exp(−c' m^(1/4)).

Since R_0/R→0, this lower bound and (7), first choosing θ small and then N large, prove (6). We can reduce κ as needed to absorb all polynomial factors. In particular b_n~c/n by bounding the exceptional event with u_n≤1 and using (6) at N=n. This proof supplies a quantitative fixed-relative-tolerance version of the known quenched leading estimate, rather than assuming its unquantified almost-sure limit suffices for the next-order calculations.

## 3. Exact sensitivity representation

For a prescribed site y let ξ^(y,a) be the environment with the site y set to a∈{0,1}, all other sites unchanged. Write u_j^a for its survival probability and define

    Δ_j^y(x)=u_j^0(x)−u_j^1(x) >=0.

The inequality follows directly by monotonicity of (1), since v→v−ξ v²/2 is increasing on [0,1]. Subtraction of the exact quadratic recurrence gives

    Δ_(j+1)^y(x) = A_j^y(x) (P Δ_j^y)(x) + 1_(x=y) B_j^y(y),
    A_j^y(x) = 1−ξ_x^(y,0) ((P u_j^0)(x)+(P u_j^1)(x))/2,
    B_j^y(y) = (P u_j^1(y))²/2,                                  (8)

with 0≤A_j^y≤1, 0≤B_j^y≤1/2 and Δ_0^y=0. The source term uses u_j^1, from subtracting the open-site additional quadratic loss evaluated at the lower survival probability. Iterating (8) yields, with m=n−1−k,

    Δ_n^y(x) = sum_(k=0)^(n−1) Δ_(n,k)^y(x),
    Δ_(n,k)^y(x) =
       E_x^S [1_(S_m=y) B_k^y(y) prod_(h=0)^(m−1) A_(n−1−h)^y(S_h)].   (9)

The product is empty if m=0. All randomness in A,B is from scenery; the walk in (9) is independent of scenery. The site y must be at distance at most n from x for Δ_n^y(x)≠0. We will use only x=0 and its finitely many neighbours.

The key deterministic comparison kernel is

    L_n(x,y) = (c²/(2n²)) sum_(m=0)^(n−1) p_m(x,y).              (10)

Define the rates

    S_d(n) = n^(-1-d/4)      if 1≤d≤3,
             n^(-2)log(n+1) if d=4,
             n^(-2)         if d≥5;

    T_d(n) = n^(-3/2)        if d=1,
             n^(-2)log(n+1) if d=2,
             n^(-2)         if d≥3.

We prove the two sensitivity approximations

    (sum_y ||Δ_n^y(x)−L_n(x,y)||_2²)^(1/2) = o(S_d(n)),           (11)
    ||Δ_n^y(x)−L_n(x,y)||_2 = o(T_d(n))                          (12)

for any fixed x,y, in fact with (12) uniform in y for x in the finite set under study. This pair of estimates is stronger than a single L² approximation to u_n, because the local covariance later requires the distinct rate T_d.

### 3.1. Propagation products

Set N=n and R=ceil(n^δ). Apply (6) to the two forced environments at site y, and (4) to the path segment with time indices j≥R in (9). Relevant y with |y−x|_1≤n, all path positions and their neighbours are in |z|_1≤2n for large n. For j≥R on the good environmental event,

    B_j^y(y) = (c²/(2j²))(1+O_p(ε)),
    log A_j^y(z) = −c ξ_z^(y,0)/j + O_p(ε/j+j^(-2)).           (13)

The first uses uniform Pu_j^1=c/j+O(ε/j). The second follows from A=1−ξ(c+O(ε))/j with j≥R→∞ and the elementary expansion log(1−s)=−s+O(s²) for small s. For j≥R the products are positive on this good event; outside it we only use 0≤A≤1. The constants in O(ε) do not depend on the site or time. Choosing ε small ensures c+O(ε)>0.

For any starting time k≥R, combination of (4) and (13) gives on the joint good environmental/path event

    log prod_(h=0)^(n−2−k) A_(n−1−h)^y(S_h)
      = −2 sum_(j=k+1)^(n−1) 1/j
        + O_p((ε+τ) sum_(j=k+1)^(n−1) 1/j + 1/k + o(1)).       (14)

We used cp=2. The joint bad probability is bounded by C exp(−c_* n^κ), uniformly in k,x,y under consideration. Here we do not condition on the endpoint S_m=y; the failure is a joint event in unconditioned scenery and walk, which is crucial for avoiding an unjustified bridge estimate.

For every fixed θ∈(0,1/2), given any ρ>0, choose the fixed tolerances ε,τ small enough depending on θ,ρ, then n large. On the good event for k≥θ n, the harmonic sum differs from log(n/k) by O(1/k) and is bounded by log(1/θ)+O(1). Thus (13)–(14) imply uniformly in such k

    |B_k^y(y) prod A − c²/(2n²)| <= ρ/n².                        (15)

For domination on the earlier k choose instead fixed ε,τ small enough that the coefficient multiplying the harmonic sum in the error of (14) is at most η_0=1/4 (or reduce tolerances further). This yields for R≤k≤n−1

    0≤B_k^y(y) prod A <= C n^(-2+η_0) k^(-η_0).                 (16)

Indeed the product is at most C(k/n)^(2−η_0), while B_k≤C/k². For k<R, use only the initial segment of the propagation whose time indices j≥R; all omitted factors are at most one, and the source is at most 1/2. The same argument on that segment yields

    0≤B_k^y(y) prod A <= C (R/n)^(2−η_0),    k<R.                (17)

All these bounds hold outside a joint bad event with exponentially small probability, uniformly in k,x,y. For (17), if the segment begins at j=n−1 and ends at R, its harmonic sum is log(n/R)+O(1/R); formula (4) applies to any consecutive segment, irrespective of the full endpoint time.

### 3.2. From joint good events to norms, without conditioning on endpoints

For any individual term in (9), let E be its joint bad event. All products and sources are bounded by one. Define its quenched path failure probability R_E(ξ)=E_x^S[1_E|ξ]. Then 0≤R_E≤1 and ||R_E||_2²≤E R_E=P_(ξ,S)(E). This implies a uniform exponentially small L² error, since the bad integrand is bounded by a fixed constant regardless of endpoint. On the good event the deterministic endpoint indicator has ordinary walk expectation p_m(x,y), so (15) gives for k≥θ n

    ||Δ_(n,k)^y(x) − (c²/(2n²))p_m(x,y)||_2
        <= ρ n^(-2) p_m(x,y) + C exp(−c_* n^κ).                (18)

Similarly (16) and (17) give corresponding upper norm bounds with their right sides multiplied by p_m(x,y), plus the same negligible error. One can always absorb the target kernel of (10) into those bounds when estimating differences on the earlier k. The errors can be summed over at most n times and O_d(n^d) sites, so they remain negligible in all stated norms. The target and sensitivity terms are exactly zero outside the walk-reachable ball, and no bound over infinitely many exceptional events is needed.

For k≥θ n use Minkowski to sum (18) in the joint norm (sum_y E|.|²)^(1/2). By the heat-kernel bound ||p_m||_2≤C(m+1)^(-d/4),

    n^(-2) sum_(m<n) ||p_m||_2 = O(S_d(n)).
    
For a single fixed y, use p_m(x,y)≤C(m+1)^(-d/2), giving

    n^(-2) sum_(m<n) p_m(x,y) = O(T_d(n)).

Thus the macroscopic part of the difference is O(ρ S_d(n)) and O(ρ T_d(n)) respectively, plus exponentially small errors, with constants depending only on d,p (the choice of tolerances may depend on θ,ρ).

For R≤k<θ n, m=n−1−k≥n/3 for large n. Summing the coefficient (16) gives

    sum_(R≤k<θ n) C n^(-2+η_0) k^(-η_0)
       <= C θ^(1−η_0) n^(-1).

The target kernel coefficient c²/(2n²) is bounded by the same summand after increasing C. Hence the contribution to the joint norm is at most C θ^(1−η_0) n^(-1-d/4), and to any local norm at most C θ^(1−η_0) n^(-1-d/2). These are bounded by the corresponding S_d and T_d rates up to the small factor, in all dimensions.

For k<R, sum the coefficient in (17) over at most R terms. It is O(n^(-2+η_0+δ(3−η_0)))=o(n^(-1)), since η_0=1/4 and δ=1/8 give η_0+δ(3−η_0)=19/32<1. The target coefficient sums to an even smaller O(R/n²). Again m≥n/3, so this earliest contribution is o(n^(-1-d/4)) and o(n^(-1-d/2)), respectively, and hence negligible at S_d,T_d. All constants in the domination for early k can be chosen independently of θ,ρ: use fixed sufficiently small tolerances for (16)–(17), and refine only the macroscopic tolerance as needed in (15).

Finally, first let θ tend to zero and independently ρ tend to zero after taking n large for all chosen tolerances. The three bounds prove (11) and (12).

## 4. Exact variance and local covariance from the sensitivities

Define the deterministic-coefficient random linear response

    h_n(x) = −sum_y L_n(x,y) η_y.

It is centered. Flipping the scenery at y from closed to open changes h_n by −L_n(x,y), and changes u_n by −Δ_n^y(x). Apply the finite-product variance inequality

    Var(F) ≤ v sum_y E[(F(ξ^(y,1))−F(ξ^(y,0)))²]

to F=u_n(x)−h_n(x). It follows either from the standard Efron–Stein resampling inequality (resampling two independent Bernoulli variables gives the factor v after division by two), or from iterating the two-point conditional variance identity. The functions here depend on only finitely many sites. Using (11),

    ||u_n(x)−b_n−h_n(x)||_2 = o(S_d(n)).                           (19)

Let g_n=(P u_n)(0)−b_n, which is centered by stationarity. Averaging (19) over the 2d nearest neighbours gives

    ||g_n−H_n||_2=o(S_d(n)),      H_n=(P h_n)(0)
         = −(c²/(2n²)) sum_y (sum_(j=1)^n p_j(y)) η_y.            (20)

By independence the exact linear-response variance is

    E H_n² = (v c^4/(4n^4)) sum_(j,k=1)^n p_(j+k)(0).             (21)

Its L² norm is O(S_d(n)) by the heat-kernel l² norm estimate and Minkowski. In dimension 1 we will evaluate (21) to leading order, so (20) shows Var(g_n) equals (21) plus o(n^(-5/2)). In dimension 2, (20) suffices to give Var(g_n)=O(n^(-3)), and in d≥3 it gives Var(g_n)=o(n^(-3)).

For the local covariance, no inference from the weaker global error (19) is made. For a Bernoulli coordinate y, E[η_y F]=v E[F(ξ^(y,1))−F(ξ^(y,0))], directly by conditioning on the other coordinates. Hence

    E[η_0 g_n] = −v E[(P Δ_n^0)(0)]
      = −(v c²/(2n²)) sum_(j=1)^n p_j(0) + o(T_d(n)),            (22)

using (10) and the separate local norm bound (12), averaged over neighbours, and P p_m=p_(m+1). Again this average is over fixed x neighbours and y=0 with forced scenery, exactly the setting justified above.

In dimension 1 we also need to replace the weighted second moment E ξ_0 g_n² by p Var(g_n). Condition on the site as before, denote g_n^a obtained in forced environment (same deterministic b_n), and use Cauchy–Schwarz:

    |E η_0 g_n²| = v |E[(g_n^1)²−(g_n^0)²]|
      ≤ v ||g_n^1−g_n^0||_2 (||g_n^1||_2+||g_n^0||_2).

By (12) and (10), first factor is O(T_d(n)). By (20), ||g_n||_2=O(S_d(n)); conditioning on either bit value preserves this bound with only a fixed factor min(p,1−p)^(-1/2). Thus in all dimensions

    |E η_0 g_n²|=O(T_d(n) S_d(n)),

which is o(n^(-5/2)) in d=1. In d≥2 it also suffices simply to bound 0≤E ξ_0 g_n²≤E g_n². This step controls the extra dependence of the quadratic term on the same environment site.

## 5. Heat-kernel constants and the annealed recurrence

In d=1 the return probability p_j(0) is zero at odd j and equals binom(2r,r)/4^r at j=2r. Stirling's formula gives p_(2r)(0)~1/sqrt(πr), hence

    sum_(j=1)^n p_j(0) ~ A sqrt(n),     A=sqrt(2/π).              (23)

Also

    sum_(j,k=1)^n p_(j+k)(0) ~ B n^(3/2),
    B = (1/sqrt(2π)) integral_0^1 integral_0^1 (s+t)^(-1/2) ds dt
      = (4/3)(2^(3/2)−2)/sqrt(2π).                                (24)

To justify the Riemann sum, for j+k≥εn Stirling is uniform in the large even j+k and the average parity factor is one (half the pairs have even sum and p_(2r)(0)~2/sqrt(2π(2r))). Pair adjacent j values, or apply the mesh Riemann sum separately to the two parity sublattices; the continuous kernel is bounded on that region. For j+k<εn, bound p_(j+k)(0)≤C(j+k)^(-1/2); the number of pairs with sum m is at most m, so the contribution after n^(-3/2) scaling is O(ε^(3/2)). Let ε→0. The integral is evaluated directly by integrating twice.

In d=2, p_j(0)=0 for odd j and p_(2r)(0)=[binom(2r,r)/4^r]^2~1/(πr). For the latter identity, transform the two coordinates to X_1+X_2 and X_1−X_2, which have independent symmetric ±1 increments since the four original moves produce the four equally likely pairs of signs. Both must return to zero. Therefore

    sum_(j=1)^n p_j(0) ~ (1/π) log n.                             (25)

In d≥3, (2) gives summability and sum_(j=1)^n p_j(0)→G_d−1.

Taking the expectation of (1) at zero and using P u_n(0)=b_n+g_n gives exactly

    b_(n+1) = b_n − (p/2)b_n² + f_n,
    f_n = −b_n E[η_0 g_n] − (1/2)E[ξ_0 g_n²].                  (26)

Recall b_n~c/n by Section 2. Using (20)–(24), when d=1 the first correction term in f_n is

    −b_n E η_0 g_n
       = (v c³ A/2) n^(-5/2) + o(n^(-5/2)),

and the second is

    −(1/2)E ξ_0 g_n²
       = −(p v c^4 B/8)n^(-5/2) + o(n^(-5/2))
       = −(v c³ B/4)n^(-5/2)+o(n^(-5/2)),

since pc=2. Thus f_n=D_1 n^(-5/2)+o(n^(-5/2)) with D_1=v c³(A/2−B/4). In d=2, (22),(25) and variance O(n^(-3)) instead give

    f_n = (v c³/(2π)) log n/n³ + o(log n/n³).                    (27)

In d≥3, (22), summability and variance o(n^(-3)) give

    f_n = (v c³/2)(G_d−1)n^(-3)+o(n^(-3)).                      (28)

These statements use the strict local covariance estimate (12), not merely mean-square knowledge of u_n.

## 6. Solving the scalar second-order recurrence

Write e_n=b_n−c/n. From (26), pc=2 and elementary subtraction,

    e_(n+1) = a_n e_n + d_n,
    a_n=1−(p/2)(b_n+c/n)=1−2/n−(p/2)e_n,
    d_n=f_n−c/[n²(n+1)].                                        (29)

There is no missing discretization term: c/n−(p/2)(c/n)²−c/(n+1)=−c/[n²(n+1)] exactly. Since e_n=o(1/n) from the first-order estimate, the coefficients a_n are eventually positive and a_n=1−(2+o(1))/n.

For completeness first obtain a crude summable bound on e_n by variation of constants. Fix 0<λ<1/4. Eventually a_n≤1−(2−λ)/n. Hence products from j=k+1 to n−1 have upper bound C ((k+1)/n)^(2−λ), by the harmonic sum estimate. For d=1, |d_k|≤C k^(-5/2), so the resulting sum is O(n^(-3/2)) because ∑_(k≤n) k^(−1/2−λ)=O(n^(1/2−λ)); the initial term is smaller. For d≥2, |d_k|≤C(1+log k)/k³; then ∑_(k≥k0) k^(−1−λ)(1+log k)<∞ proves e_n=O(n^(-2+λ)). Thus ∑_n |e_n|<∞ in every dimension.

The product has a sharper uniform form as k→∞: by (29) and the logarithm expansion,

    log a_j = −2/j + O(|e_j|+j^(-2)),
    prod_(j=k+1)^(n−1) a_j = (k/n)^2(1+o_k(1)),

uniformly over n>k (the replacement of the harmonic sum by log(n/k) has O(1/k) error, and the summable remainder has tail tending to zero). Variation of constants therefore reduces the leading e_n to n^(-2) times the partial sums of k² d_k. More explicitly, start at some fixed K with a_j positive and use the exact sum for all k≥K; the fixed initial term is O_K(n^(-2)), and the multiplicative error relative to (k/n)² is bounded by a quantity tending to zero as K→∞, uniformly for k≥K and n>k. The sums of absolute forcing terms have the orders stated next; sending K→∞ controls the error even if the leading coefficient is zero.

For d=1, k² d_k=D_1 k^(-1/2)+o(k^(-1/2)), so its partial sum is 2D_1 sqrt(n)+o(sqrt n). For d=2 it is D_2 (log k)/k+o(log k/k) with D_2=v c³/(2π), since the separate discretization term contributes only O(log n) to the partial sum. The partial sum is (D_2/2)(log n)²+o(log² n). For d≥3, k² d_k=[(v c³/2)(G_d−1)−c]/k+o(1/k), and its partial sum is that coefficient times log n+o(log n). Thus (29) proves the three announced expansions. The first constant simplifies because B/A=(2/3)(2^(3/2)−2):

    C_1=2D_1=v c³(A−B/2)
       = v c³ sqrt(2/π)(5−2^(3/2))/3 >0,

and C_2=D_2/2. This completes the proof. If the d≥3 coefficient happens to vanish at a particular p, the theorem still gives the corresponding o(log n/n²) correction; we do not claim the first nonzero subsequent term in that degenerate case.

## 7. Scope, prior literature and reproducibility

The original Engländer–Sieben Conjecture 6.1 is for static site scenery, one-dimensional nearest-neighbour walk, and fixed cookie density in (0,1). The argument proves it with branching density p=1−p_cookie, and derives the same annealed law for either time-order convention. The source's p_cookie=0 degenerate classical case has no positive n^(-3/2) coefficient, and p_cookie=1 has no extinction; no positive-C assertion is made at the endpoints. The d≥2 results are additional conclusions in the same static model, not claims for temporal resampling of the environment or different offspring laws.

Conventional literature searches on 26 December 2026 UTC for exact source, Engländer–Sieben Conjecture 6.1, second-order annealed survival, and Chen–Gu–Zhao source found the 2010 conjecture and its restatement as open in August 2026, but no explicit competing second-order proof. This is a provisional literature screen, not a priority guarantee. The first-order theorem and prior spine framework are explicitly credited. The main proof is elementary probabilistic analysis beyond those tools. Two independent internal mathematical audits reported no blocking mathematical gap in this proof. No independent peer acceptance, Lean verification, or settled priority is claimed.

The constants can be independently checked from the explicit nearest-neighbour return probabilities and from the heat-kernel convolution identity; no simulation or asymptotic fit is relied on as proof. For example in dimension one with branching probability p=1/2, c=4 and v=1/4, so C_1=16 sqrt(2/π)(5−2^(3/2))/3, approximately 9.24, strictly positive. At this same p, C_2=4/π. These are mathematical asymptotic coefficients, not numerical finite-size error claims.
