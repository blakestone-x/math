# Joint functional Gaussian limit for M/G/1 scheduling externalities: exact criterion and a correction to the illustrative scalar regime

**Research note.** The proof has received independent internal mathematical review. It has not been formally verified or externally peer reviewed. Source: Royi Jacobovic, Nikki Levering, Onno Boxma, *Externalities in the M/G/1 queue: LCFS-PR versus FCFS*, Queueing Systems 104 (2023), 239–267, DOI 10.1007/s11134-023-09878-8. Publisher version: https://pure.tue.nl/ws/portalfiles/portal/307934874/s11134-023-09878-8.pdf. Section 7.2, printed p. 265, explicitly proposes a unified bivariate functional CLT. Theorem 1 gives its exact bivariate compound-Poisson representation; the source and its cited [24, Thm. 5] already supply the scalar FCLT mechanism. This manuscript provides the joint limit with an explicit correlation parameter and proves that the correct busy-period third moment condition automatically controls the customer-count coordinate. It identifies a genuine obstruction to claiming joint convergence under only scalar conditions and a specific inconsistency in the printed scalar example. This is not a claim that a general multivariate compound-Poisson CLT is new.

Conventional prior search on 2026-12-26 included the exact paper title + functional central limit + bivariate and the DOI + functional central limit + bivariate. Retrieved original publication, earlier version, thesis chapter of the same work and conference abstracts; no separate exact joint threshold theorem was identified in these results. Priority remains provisional; this screening is not exhaustive and no accepted erratum is asserted.

## 1. Model and theorem

For each index m let a stable M/G/1 queue have rate lambda=lambda_m, nonnegative service time X=X_m, rho=lambda E X<1, and finite first three service moments m_j=E X^j. Assume m_2>0. Write delta=1-rho, w=lambda^2 m_2, z=lambda^3 m_3. Let (B,N) be the joint length and customer count of a busy period initiated by an ordinary independently sampled service time. A zero initial service has B=0,N=1. We use source Theorem 1's compound Poisson process S=(S_1,S_2) at rate lambda with iid marks (B,N). The fixed initial existing customers number n>=1 and have remaining times v_1,...,v_n, total v; w_i=sum_{j=i}^n v_j (distinguish the fixed offsets w_i from w above). The coupled externalities are represented as processes in x>=0 by
$$
 E_L(x)=nx+\sum_{i=1}^n [S_1(x+w_i)-S_1(w_i)],\qquad
 E_F(x)=\int_0^x S_2(v+y)\,dy.
$$
Here and throughout this representation concerns the common compound-Poisson coupling of the two disciplines of the source theorem.

For nonzero service times this is directly the source Theorem 1. When zero service is allowed, the count mark must count all arrival epochs, not merely positive jumps of the workload input. The transform (28) in the source already includes the initial customer in a zero-duration busy period, namely the mark (0,1). The count convention in its displayed (12), if read literally as counting only positive input jumps, needs this clarification. Here is a direct coupling with the all-arrivals convention.

Let T_j denote all Poisson arrival epochs and X_j their iid service marks. In an initially empty queue write Y(u)=u−Σ_{T_j<=u} X_j and L(u)=sup_{0<=s<=u}Y(s), with left limits included at arrival epochs. Then L is the regulator (cumulative idle time) for workload reflection. At T_j− write D_j=L(T_j−). Every positive busy excursion has constant D_j for its participating arrivals and its starting point; each zero-service arrival at idle time is a singleton zero-duration excursion. The independent operational idle gaps are exponential at rate lambda by the strong Markov property of the marked Poisson process; the ensuing busy-excursion marks (B,N) are iid and independent of these gaps, counting all arrivals including zero-service customers. Thus the excursion marks in idle-time coordinates produce the process S, and S_2(u) counts arrivals with D_j<=u, up to the standard right-continuous endpoint convention.

For FCFS the workload seen by customer j with initial workload h is max(h,D_j)−Y(T_j−), by reflection. Thus increasing initial workload from v to v+x adds waiting time
$
(v+x-D_j)_+-(v-D_j)_+=\int_0^x 1_{\{D_j<v+t\}}dt.
$
Summing over j (Tonelli, and finite expectation on compact x from the mark first moment) gives the integral of S_2 above; equality at isolated idle-time levels is immaterial to the integral. In LCFS-PR the already-present customer's delay is the change in inverse workload descent time as in source (15)–(16); zero-length marks add nothing to S_1. The same excursion decomposition therefore yields both formulas with the all-arrivals counting convention, including atomic service distributions at zero. All process statements use the right-continuous versions of the externalities. In particular the later scalar zero-length counterexample is independent of the choice of count convention.

Set
$$
 a_m=\sqrt{\lambda E B^2},\quad b_m=\sqrt{\lambda E N^2},\quad
 r_m=\frac{w+\rho\delta}{\sqrt{w(w+1-\rho^2)}}.
$$
Suppose lambda_m -> infinity, and
$$
 R_{B,m}:=\frac{E B^3}{\sqrt{\lambda}(E B^2)^{3/2}}\longrightarrow0.
$$
If r_m -> r, then the two centered processes divided respectively by a_m,b_m converge jointly on D([0,infinity), R^2) with the J1 topology to
$$
 \left(\sum_i[W_1(x+w_i)-W_1(w_i)],\ 
 \int_0^x W_2(v+y)dy\right)_{x\ge0},
$$
where W_1,W_2 are standard Brownian motions with cross covariance r min(s,t). The convergence can be coupled to be uniform almost surely on every compact interval. Under the same assumptions on lambda and R_B, the joint convergence exists if and only if r_m converges. All subsequential limits correspond exactly to subsequential limits of r_m. The scalar marginal limits always exist, independently of r_m. More generally the two coordinate jump Lindeberg conditions together with r_m convergence suffice, and hence one can use second-moment conditions without a third-moment hypothesis.

The necessary centering functions can be written explicitly:
$$
 E E_L(x)=nx/\delta,\qquad E E_F(x)=\lambda( vx+x^2/2)/\delta.
$$
The covariance between the two limiting externalities, at arguments x,y, is
$$
 r\sum_i\int_0^y\{\min(x+w_i,v+t)-\min(w_i,v+t)\}\,dt.
$$
For x,y>0 the coefficient multiplying r is strictly positive; in particular the term w_1=v alone gives a positive integral.

## 2. Joint busy-period moments

The ordinary workload exploration produces a Galton–Watson tree with conditional offspring count K given X distributed Poisson(lambda X); every descendant carries an independent service mark and descendants have iid copies of the joint busy period. Thus
$$
 B=X+\sum_{i=1}^K B_i,\qquad N=1+\sum_{i=1}^K N_i.
$$
Stability makes the tree finite a.s.; the following moments can also be obtained by truncating at generation h. At each degree the recurrence for the raw moment of the truncated tree has coefficient rho on the same-degree moment at height h-1 and a polynomial in bounded lower-degree moments. Induction on degree 1,2,3 bounds the pure moments uniformly in h (service and mixed Poisson offspring have finite third moments). Monotone convergence establishes their finiteness, and Cauchy–Schwarz establishes finiteness of EBN.

Direct first moments give EB=m_1/delta, EN=1/delta. Conditional variance in the first recursion gives E B^2=m_2/delta^2+rho E B^2. The corresponding count second moment uses conditional mean 1+lambda X/delta and conditional variance lambda X E N^2. Conditional covariance of the two compound Poisson sums equals lambda X E BN; their conditional means are X/delta and 1+lambda X/delta. Consequently
$$
 E B^2=\frac{w}{\lambda^2\delta^3},\quad
 E N^2=\frac{1-\rho^2+w}{\delta^3},\quad
 E BN=\frac{\rho\delta+w}{\lambda\delta^3}.
$$
These yield r_m as above; 0<=r_m<=1 follows from Cauchy–Schwarz. The conditional third cumulant of B equals lambda X E B^3, conditional variance lambda X E B^2, and conditional mean X/delta. Expanding the third raw moment and rearranging yields
$$
 E B^3=\frac{3w^2+z\delta}{\lambda^3\delta^5}.
$$
For completeness the count pgf F(s)=E s^N satisfies F=s phi(F), where phi(t)=E exp(lambda X(t-1)). Differentiate from s<1 and pass to 1 by finite moments and monotone convergence. The factorial moments are
$$
 F'(1)=1/\delta,\quad
 F''(1)=2\rho/\delta^2+w/\delta^3,
$$
$$
 F'''(1)=(3w+6\rho^2)/\delta^3+(9\rho w+z)/\delta^4+3w^2/\delta^5.
$$
Indeed the third derivative identity at 1 is delta F'''=3w(F')^2+3rho F''+z(F')^3+3w F'F''. In particular
$$
 E N^3=F'''+3F''+F'\le C\,\delta^{-5}(1+w+w^2+z\delta).
$$

## 3. One Lyapunov condition controls both coordinates

The exact expression of the busy-length Lyapunov ratio is
$$
 R_B=\frac{3w^2+z\delta}{\sqrt\lambda\, w^{3/2}\sqrt\delta}.
$$
Write q=1-rho^2+w. The third raw count bound gives
$$
 R_N:=\frac{E N^3}{\sqrt\lambda(E N^2)^{3/2}}
 \le\frac{C(1+w+w^2+z\delta)}{\sqrt\lambda\,q^{3/2}\sqrt\delta}.
$$
If w>=1/4 then 1+w<=20w^2 and q>=w; consequently R_N<=C'R_B. If w<1/4, then rho<=sqrt(w)<1/2 by Jensen, delta>1/2, q>=3/4 and R_N<=C''(1+z)/sqrt(lambda). Also R_B>=z sqrt(delta)/(sqrt(lambda) w^{3/2})>=z/sqrt(lambda) in this case. Thus globally
$$
 R_N\le C_0(R_B+\lambda^{-1/2})
$$
with an absolute constant. This estimate includes vanishing traffic, heavy traffic, changing service shape and arbitrary triangular arrays satisfying the displayed conditions.

## 4. Joint process convergence

For each m define J=(B/a_m,N/b_m), and the compensated compound-Poisson martingale M_m=(S_1-lambda EB t,S_2-lambda EN t) divided coordinatewise by (a_m,b_m). Its deterministic predictable quadratic covariance matrix at t equals t times the matrix with unit diagonal and off-diagonal r_m. Moreover lambda E||J||^3 <= C(R_B+R_N) ->0, which gives the vector jump Lindeberg condition. If instead one assumes the two coordinate Lindeberg conditions separately, on ||J||>eps one of its coordinates has magnitude >eps/sqrt(2), and the sum of their squares is bounded by twice the largest square; hence these conditions also imply vector Lindeberg.

For clarity the needed multivariate compound-Poisson FCLT follows directly. Its compensated characteristic exponent in a time interval t is t lambda E(exp(i theta dot J)-1-i theta dot J). Subtract the quadratic Taylor term; on ||J||<=eps the Taylor remainder is bounded by C_theta eps ||J||^2, and on the complement by C_theta ||J||^2. Since lambda E||J||^2=2 and vector Lindeberg holds, the error tends to zero, by first taking m to infinity then eps to zero. When r_m->r this yields the stated Brownian finite-dimensional laws by independent increments. Tightness in D with J1 follows from Aldous' stopping-time condition: martingale square increments after a bounded stopping time over deterministic interval h have expected squared norm 2h by optional sampling and the deterministic quadratic covariance; Doob's inequality gives compact containment. Expected number of jumps larger than eps in a fixed interval is bounded by T eps^-2 lambda E[||J||^2 1_{||J||>eps}] ->0. This also ensures continuous limit paths. The same argument applies to the 1D marginals without assuming r convergence.

Since the two coordinates have continuous limits, Skorokhod representation in the usual Polish J1 space gives uniform a.s. convergence on compact intervals in a coupling. For T fixed, the externality maps take any input path pair to a centered sum of differences, and to an integral. Their uniform errors are bounded respectively by 2n and T times the supremum input errors on [0,T+v]. These bounds prove continuity at every continuous input and yield the asserted joint functional limit and compact-uniform coupling. The centering follows from the mark means and Theorem 1. The covariance formula is immediate by Brownian cross covariance and deterministic integration. If r_m has two different subsequential limits, the limiting jointly Gaussian externalities have different cross covariance at any positive x,y because w_1=v. Compactness of [0,1] and the established subsequential CLTs prove the necessity assertion. In particular no single universal joint law follows only from the scalar assumptions.

## 5. Two explicit triangular arrays: nonconvergence and the source numerical regime

First, let lambda_m=m and fix rho in (0,1). In even rows let X=rho/m deterministically; in odd rows let X be exponential with mean rho/m. Every displayed Lyapunov condition is satisfied because w,z,delta are each fixed positive constants within each parity and the ratio is O(1/sqrt(m)). Deterministic service gives B=(rho/m)N pathwise, hence r=1. Exponential service gives w=2rho^2 and
$$
 r=(1+\rho)/\sqrt{2(1+\rho^2)}<1
$$
(the strict inequality is equivalent to (1-rho)^2>0). The two scalar functional CLTs therefore hold but no joint law exists. This is why the correlation convergence must be included, rather than treated as automatic.

Second, the publisher's PDF p.263 Eq. (83) writes the busy period second moment as m_2^3/delta^3, whereas the recursion in Section 2 above gives m_2/delta^3. The correct Eq. (84) for the third moment is unchanged. The actual ratio in Condition (III) of Theorem 6 is therefore
$$
 3\sqrt{\lambda m_2/\delta}+
 \frac{m_3}{m_2^{3/2}}\sqrt{\delta/\lambda}.
$$
This is consistent with the scalar CLT if sigma,nu are interpreted as the actual busy-period second and third moments; it is not the numerical expression printed in Eq. (85).

The example on printed p.265 (§7.1.1) sets X=m^a with probability m^{-p}, zero otherwise, lambda=q_0 m^{p-a}, for 0<q_0<1 and 6p/11<a<p. Then rho=q_0, m_2=m^{2a-p}, so lambda m_2=q_0 m^a ->infinity, violating the actual third-moment condition. In fact, it disproves the putative Gaussian conclusion if the example is treated as satisfying the conditions via the erroneous expression: a busy period has positive length iff its initial service is positive, so the nonzero-length marks in the compound Poisson process have rate lambda m^{-p}=q_0 m^{-a}->0. On any fixed interval [0,v+T], with probability tending to one there is no such mark. The centered LCFS process then has value -n x lambda EB (using Theorem 1), and lambda EB=q_0/(1-q_0) is fixed. Its true scaling sqrt(lambda E B^2) grows as a positive constant times m^{a/2}. Thus the process converges to the zero path uniformly in probability on compact intervals, not the nondegenerate Brownian sum in Theorem 6 (n>=1). The erroneous scaling involving m_2^3 also tends to infinity and gives the same zero limit. The counting coordinate or its joint law need not be considered to see the problem with that example.

This identifies a mathematical inconsistency in the printed formula and example, not an officially accepted correction. It leaves the correctly formulated scalar Theorem 6 intact and gives the precise joint answer to the source's §7.2 using the corrected hypothesis.

## 6. Scope and relation to prior work

The main ingredient is the existing joint compound-Poisson decomposition, not a new queue representation. Standard multivariate independent-increment FCLT theory is explicitly credited; Section 4 spells out the elementary argument. The source already calculates cross covariance and discusses correlation in Section 4.2; we use the exact mark correlation in the limiting-law criterion. The additional queue-specific content is a uniform inequality reducing two third-moment conditions to one, a sharp subsequential convergence characterization, and a constructive obstruction to the unqualified joint statement. The separate heavy-tail and stationary-externality programs of the same source are excluded here. No claim of peer review, formal verification or settled priority is made.
