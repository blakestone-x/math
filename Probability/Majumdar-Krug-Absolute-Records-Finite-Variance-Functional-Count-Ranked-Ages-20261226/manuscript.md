# Absolute records of a finite-variance symmetric random walk: functional counting law and full ranked-age partition

Author-side candidate, 26 December 2026. S. N. Majumdar, *Universal first-passage properties of discrete-time random walks and Lévy flights on a line: Statistics of the global maximum and records*, https://arxiv.org/abs/0912.2586 , conclusion PDF page 19, explicitly asks about records of the sequence 0, |S_1|,...,|S_n|; footnote [73] credits J. Krug for asking. The source's ordinary upper record count and age laws are prior. We prove a full functional counting and ranked-age limit under the finite-variance symmetric continuous jump hypothesis, including exact mean, variance, individual record-rate constant, and a Poisson representation of the limiting age partition. No infinite-variance or all finite-n law claim. Direct live repo exact arXiv source ID gave zero; query 'absolute records' gave unrelated partial-order records and sequence files. Conventional exact phrase/author searches returned the source and ordinary record literature, no matching joint functional and age theorem. Prior fluctuation theory, Donsker, Brownian meander and inverse diffusion maximum machinery are credited; priority remains provisional.

## 1. Statements

Let S_0=0, S_k=X_1+...+X_k, where the increments are iid symmetric, nonatomic, and 0<sigma²=E X_1²<∞. A positive absolute-record time is k≥1 for which |S_k|>max_{j<k}|S_j|. Let N_k count such records (exclude the initial record at zero, immaterial after scaling). Put

M_k^+=max_{0≤j≤k}S_j, M_k^−=max_{0≤j≤k}(-S_j), and A_k=max(M_k^+,M_k^-).

On [0,1], let B be standard Brownian motion and similarly M⁺(t), M⁻(t), A(t)=sup_{0≤u≤t}|B_u|. Linearly interpolate the walk and rescaled record count. Then jointly,

(1) (S_{floor(nt)}/(sigma sqrt(n)), N_{floor(nt)}/sqrt(n)) ⇒ (B_t, sqrt(2) A(t))

in the uniform path topology (step versions converge in Skorokhod topology as well). All positive real moments of N_n/sqrt(n) converge; more generally all finite-dimensional mixed moments of the rescaled count coordinates, and moments of the count supremum, converge. The limiting variable sqrt(2) A(1) has

(2) P(sqrt(2)A(1)≤x) = (4/pi) Σ_{j≥0} (-1)^j/(2j+1) exp[-(2j+1)^2 pi²/(4x²)],   x>0,

(3) E[(sqrt(2)A(1))^p] = 2^(p+1) Gamma((p+1)/2) beta(p)/sqrt(pi),   p>0,

where beta(p)=Σ_{j≥0} (-1)^j/(2j+1)^p is the Dirichlet beta function, defined by its alternating series for p>0. In particular,

(4) E N_n ~ sqrt(pi n),  Var(N_n) ~ (4 beta(2)−pi)n,

where beta(2) is Catalan's constant. The probability of an absolute record at step n satisfies

(5) P(n is an absolute record) ~ sqrt(pi)/(2 sqrt(n)).

More strongly, the random closed sets of scaled absolute-record times, including 0, converge jointly with (1) in Hausdorff distance to

C={t∈[0,1]: |B_t|=A(t)}.

Adjoin time 1 to these sets as a right endpoint for censored age. The record-age lengths are the consecutive record-time differences and the interval from the last record to n, divided by n and ranked nonincreasingly (allow zero padding). Their full sequence converges in distribution in l¹ to the ranked lengths of the complementary intervals of C∪{1} in [0,1], jointly with (1) and the closed set. The last censored age converges to the length of the terminal gap, not the full length of the interval crossing the observation horizon.

The limiting age partition has the following explicit Poisson characterization. For a>0, set beta_j(a)=pi²(2j+1)²/(8a²), j=0,1,... (different from beta(p) in (3)). Let a Poisson point process on (0,∞)² have intensity

(6) ν(da,dx) = (2/a) Σ_{j≥0} beta_j(a) exp[-beta_j(a)x] da dx.

Write T_a as the sum of all x-coordinates of points with level coordinate ≤a, and T_0=0. For b>a≥0,

(7) E exp[-λ(T_b−T_a)] = cosh(a sqrt(2λ))/cosh(b sqrt(2λ)),   λ≥0.

This is an increasing independent-increment process, not stationary-increment. Stop its time axis (the value of T) at 1. Include lengths of all jump intervals completed before 1, together with the length 1−T_{a*-} for the unique jump covering time 1, where a*=inf{a:T_a>1}. Rank these lengths; they give precisely the limiting age law. Also a*=A(1) in law jointly with ages, so this construction jointly specifies the final count limit sqrt(2)a* and all ages. We do not identify this law as Poisson–Dirichlet; unlike usual one-sided records the inverse clock here has level-dependent jump intensity.

## 2. Ordinary record height clock

Let R⁺_k and R⁻_k count strict positive and negative records respectively, excluding 0. Because the increments have no atoms, all distinct walk values and their opposite signs have no ties a.s.: equality S_i=S_j for i≠j or S_i=−S_j is a nontrivial linear sum with at least one independent nonatomic increment. Strict ladder epochs form renewal sequences; their ladder-height increments H_i⁺ and H_i⁻ are iid within each sign sequence by independent increments at stopping times. The two sequences need not be mutually independent. They are infinite a.s.; for example symmetric Sparre Andersen survival probability q_n→0 ensures the first strict positive ladder time almost surely finite, whence iteration, and similarly negative.

Recall the prior symmetric Sparre Andersen identity q_n=P(S_1>0,...,S_n>0)=4^(-n) binom(2n,n), q_0=1. The first strict positive ladder epoch L has generating function E z^L=1−sqrt(1−z), since P(L>n)=q_n by sign symmetry. The source Eq. (70) is the ordinary record count GF and gives E R⁺_n=Σ_{k=1}^n q_k ~ 2 sqrt(n/pi), by reversing the increments at a candidate record. For later use, P(R⁺_n≥k)≤e(E exp[−L/n])^k≤e exp(−c k/sqrt(n)), n≥1, k≥1 with an absolute c>0; indeed for renewal epoch sum to be ≤n, its negative exponential must be ≥e^-1; sqrt(1−exp(−1/n))≥c/sqrt(n). This proves uniform exponential upper tails for R⁺_n/sqrt(n), and likewise for R⁻, hence all positive moments uniformly bounded. It also shows R⁺_n/sqrt(n) is bounded away from zero with probability bounded away from zero: by the first-moment asymptotic and the second-moment upper bound, use Cauchy–Schwarz or Paley–Zygmund. No ordinary-record theorem is claimed beyond these standard identities.

The cumulative height of the strict upper records is exactly M⁺_k=Σ_{i≤R⁺_k}H_i⁺. Let m=E H_1⁺∈(0,∞]. We establish its value without assuming a ladder-height moment theorem. If m were infinite, the averages of the iid nonnegative H_i⁺ would tend to infinity a.s. (apply the strong law to all integer truncations). For any prescribed A>0, with probability tending to1 as k0→∞ all cumulative sums from k0 onward exceed A times their index. Intersect this event with R⁺_n≥epsilon sqrt(n), which has positive liminf probability independent of A. Then M⁺_n/sqrt(n)≥A epsilon with that probability for large n. Sending A→∞ contradicts tightness of M⁺_n/sqrt(n) by Donsker or Doob's L² bound. Thus m<∞. Symmetry gives the same mean for negative ladder heights.

For finite m the strong law yields max_{i≤K}|Σ_{j≤i}H_j⁺−mi|=o(K) almost surely, as K→∞. On R⁺_n≤C sqrt(n), apply this inequality with K=ceil(C sqrt(n)); the complement probability can be made small uniformly by the exponential tail. Therefore

(8) sup_{k≤n}|M⁺_k−mR⁺_k|/sqrt(n)→0 in probability,

and likewise negative. Both M⁺_n/sqrt(n) and R⁺_n/sqrt(n) are uniformly integrable (Doob's L² inequality for the former and exponential tail for the latter), so dividing expectation difference in (8) by sqrt(n) gives o(1). By Donsker and UI, E M⁺_n/sqrt(n)→sigma E sup B=sigma sqrt(2/pi). Comparing with 2m/sqrt(pi) gives m=sigma/sqrt(2). Thus jointly with walk,

(9) (M⁺_{floor(nt)}/(sigma sqrt(n)), M⁻ analogous, R⁺_{floor(nt)}/sqrt(n), R⁻ analogous) ⇒ (M⁺,M⁻,sqrt(2)M⁺,sqrt(2)M⁻)

in uniform topology after linear interpolation. The step functions have the same limit by (8), since Donsker implies vanishing rescaled largest jump (or use nP(|X|>epsilon sqrt(n))→0) and record counts jump by 1.

## 3. Selecting the leading boundary: two mutually singular record measures

On positive record time k, it is an absolute record if and only if M⁺_k>M⁻_k; analogously for negative. Thus the absolute count measure is exactly the sum of the positive and negative record-count measures restricted to the sign of the **current** leader M⁺−M⁻. This exact selection is why the limit is not the sum of the two one-sided record counts.

To pass to the limit, let μ_n⁺=n^-1/2 Σ_{k positive record≤n}δ_{k/n}, and similarly μ_n⁻. From (9), joint weak convergence of measures holds to sqrt(2)dM⁺ and sqrt(2)dM⁻, simultaneously with uniform convergence in distribution of D_n=(M⁺−M⁻)/(sigma sqrt(n)) to D=M⁺−M⁻. In an almost sure Skorokhod representation of this joint convergence, use step functions D_n to evaluate at atom times, which converge uniformly since limit continuous. Let E={t:D(t)=0}. We prove that dM⁺(E)=dM⁻(E)=0.

For every t>0 the Brownian path on [0,t] is not constant a.s. (it is enough to check all rational t>0), so M⁺(t)+M⁻(t)>0. The positive running-max measure is supported on {B_t=M⁺(t)}, the negative one on {B_t=−M⁻(t)}; these two closed sets are disjoint away from time0. Both measures are atomless, including at0. Thus they are mutually singular and their signed difference is dD, whose total variation is dM⁺+dM⁻.

For a continuous bounded-variation real function D, the Stieltjes derivative signed measure dD restricted to {D=0} is zero. Here is an elementary proof avoiding a differentiability assumption: let φ_e be a continuously differentiable clipping of the identity, bounded by epsilon, whose derivative is 1 at0, supported in [-epsilon,epsilon] and between0 and1. The chain rule for continuous BV functions gives dφ_e(D)=φ_e'(D)dD. For every continuous test function g that is C¹, integrating by parts bounds ∫g dφ_e(D) by O_g(epsilon), and dominated convergence with respect to the finite variation measure on the right gives ∫_{D=0}g dD=0. Approximate continuous tests and use uniqueness of finite signed measures. Since dM⁺ and dM⁻ are mutually singular, zero signed restriction implies both positive restrictions zero.

Consequently for any continuous test g, ∫g 1{D_n>0}dμ_n⁺→sqrt(2)∫g 1{D>0}dM⁺ (and likewise <0, minus). To justify the varying indicator, sandwich outside |D|≤epsilon where uniform convergence fixes the sign, and bound residual mass by μ_n(|D|≤epsilon). Portmanteau on the closed set gives limsup bounded by limiting mass; send epsilon↓0 using the proven zero boundary mass. Approximate fixed indicators by continuous functions, or use the same argument. Finally continuous BV identities give

d max(M⁺,M⁻) = 1{D>0}dM⁺ + 1{D<0}dM⁻,

using max=(M⁺+M⁻+|D|)/2, the BV chain rule with sign outside the zero set, and zero boundary mass. The limit selected measure is sqrt(2)dA. As this is atomless, its cumulative distribution functions converge uniformly (finite nonnegative measures on compact interval with continuous cumulative limit), yielding (1). Moment convergence follows from N_n≤R⁺_n+R⁻_n and their uniform exponential tails. This proof uses no assumed independence of the two boundaries or their clocks.

## 4. Exact Brownian marginal and individual rate

The reflection/Dirichlet eigenfunction expansion for survival in (-u,u), starting at0, gives P(A(1)≤u)=4/pi Σ_{j≥0}(-1)^j/(2j+1) exp[-(2j+1)² pi²/(8u²)]. This follows by integrating the sine kernel on interval width2u over its terminal coordinate; only odd modes remain with sine at midpoint alternating. Substitute u=x/sqrt(2) for (2).

Let τ_1 be first exit of standard Brownian from (-1,1). Brownian scaling gives A(1)=law τ_1^(-1/2). Its Laplace transform is 1/cosh(sqrt(2λ)) by optional stopping of e^(−λt)cosh(sqrt(2λ)B_t) until exit (bounded stopped integrand, DCT). For p>0 use Mellin-Laplace gamma identity:

E A(1)^p = 1/Gamma(p/2) ∫_0^∞ λ^(p/2−1) sech(sqrt(2λ)) dλ
= 2^(1−p/2)/Gamma(p/2) ∫_0^∞ x^(p−1) sech(x) dx
= 2^(2−p/2) Gamma(p) beta(p)/Gamma(p/2).

The last equality expands sech(x)=2Σ_{j≥0}(-1)^j exp[−(2j+1)x], justified for all p>0 by dominated convergence of partial alternating sums, bounded by 2e^-x. Duplication formula yields (3) after multiplying by 2^(p/2); likewise E A(1)=sqrt(pi/2), E A(1)²=2 beta(2). The variance in (4) follows by UI. (The count includes no +1, which does not affect these limits.)

For the individual rate, reverse the increments at time n. The event S_n>0 and S_n>|S_k| for all k<n is equivalent to reversed partial sums S'_j=S_n−S_{n−j} satisfying 0<S'_j<2 S'_n for each 1≤j≤n. (The last inequality at j=n is automatic from positivity.) Thus exactly

P(n absolute record)=2 q_n P(max_{j≤n}S_j<2S_n | S_1,...,S_n>0).

By the credited conditioned invariance principle of Bolthausen (1976), *On a functional central limit theorem for random walks conditioned to stay positive*, Ann. Probability 4, 480–485, the conditioned rescaled path converges to standard Brownian meander e on [0,1]. The event max e<2 e(1) is a continuity set. For justification use Imhof (1984), *Density factorizations for Brownian motion, meander and the three-dimensional Bessel process, and applications*, J. Appl. Probab. 21(3), 500–510; https://www.cambridge.org/core/journals/journal-of-applied-probability/article/abs/density-factorizations-for-brownian-motion-meander-and-the-threedimensional-bessel-process-and-applications/F9310E6BCC0BFABB3DC295C35E3F29DD . Meander conditional on endpoint x>0 is a BES(3) bridge. Condition on x; the deterministic boundary 2x>x is not a possible atom of bridge maximum: first hit before1 is followed by immediate crossing for the nondegenerate Bessel diffusion, by local equivalence to Brownian motion away from zero, and the bridge law is absolutely continuous on every initial interval [0,t], t<1. Take rational t above any such hitting time; terminal value x<2x excludes a first hit at1. Thus P(max e=2 e(1))=0. The probability above tends to a fixed p0.

By the exact q_n asymptotic, P(n absolute record) ~ (2p0/sqrt(pi)) n^-1/2 in the sense that the scaled limit exists (even if p0=0). Summing to n yields E N_n/sqrt(n)→4p0/sqrt(pi), by elementary summation of convergent scaled probabilities (finite prefix negligible). But (4) gives sqrt(pi). Hence p0=pi/4, proving (5). This also gives the Brownian-meander identity P(sup e<2e(1))=pi/4 independently of direct kernel integration.

## 5. Actual record-time set and age partition

Work in an almost surely convergent joint realization from Sections 2–3. Every limit point of actual discrete record times satisfies |B_t|=A(t) by uniform walk and running maxima convergence. Conversely every point of support of dA is approximated by these times, because μ_n converges weakly to sqrt(2)dA and every neighborhood of a support point has positive limiting mass. We check that C={|B_t|=A(t)} is exactly support(dA) on [0,1] a.s. (at0 include it; Brownian immediately attains nonzero absolute values, so it is a support point anyway). The support is contained in C by continuity of B and A. If t>0 is a contact not in support, then A is constant on a relative neighborhood of t. Choose rational q<t in that neighborhood. Conditional on F_q, A(q)=a>0 is a known finite level. If |B_q|<a, first future hit of ±a is a stopping time; at it Brownian immediately crosses that signed boundary by strong Markov and oscillation, contradicting a flat neighborhood containing the hit. If |B_q|=a, the immediate crossing applies already at deterministic q. This excludes any contact in interior of a flat interval, simultaneously for countably many q. At t=1 a contact in a flat left-neighborhood would imply a prior level a=A(q) reached at time1, but P(|B_1|=A(q)|F_q)=0 by the continuous Gaussian transition law; countable q exclude it. Hence C equals the support. Maxima/contact set Lebesgue measure zero almost surely: at every deterministic t>0, probability of reaching current absolute max at t is zero (reverse increments over [0,t] are Brownian, immediate oscillation before the final point excludes a one-sided extremum there). Fubini. In particular 1∉C a.s.

Compactness of [0,1] implies Hausdorff convergence from the two inclusions above (otherwise choose subsequences of points separated by a fixed positive distance). Joint with path/count via the same coupling. Adding 1 preserves Hausdorff convergence. For closed subsets containing 0,1 with null Lebesgue measure, their complement is a countable family of open intervals with total length1. If closed sets F_n→F in Hausdorff and have null measure, sorted gap lengths converge in l¹: for any target gap (a,b), a point-free interval (a+eta,b−eta) in F_n exists for small eta, since any F_n point must be near F; approximating a,b by F_n points forces its containing gap length to converge to b−a. Distinct finitely many target gaps of positive lengths correspond to distinct gaps eventually, since their endpoints/any separating F point are approximated. Conversely any sequence of F_n gaps of lengths bounded away from0 has subsequential endpoints a,b in F and interior disjoint from F by Hausdorff; hence it is a gap of F. These facts yield convergence of every order statistic (including ties, by matching finite lists). Since all gap sequences have total mass1, coordinatewise convergence implies l¹ convergence: bound the remaining tails by the mass missing from first K coordinates, then let K→∞. This proves the full ranked-age law, not just the largest gap. The artificial endpoint 1 represents the final censored age. Since C does not contain1 a.s., the last actual contact converges as well by Hausdorff of original record sets.

## 6. Explicit inverse radius clock and Poisson description (credited diffusion mechanism)

For general one-dimensional reflected diffusions, independent-increment inverse running maxima and their excursion-based Poisson representation are standard; credit Pitman–Yor, *Hitting, occupation, and inverse local times of one-dimensional diffusions: martingale and excursion approaches*, Technical Report 607 (2001), §2.5 Eq(35), https://statistics.berkeley.edu/sites/default/files/tech-reports/607.pdf ; Ito–McKean is cited there. We specialize directly and explicitly to reflected Brownian |B| for the absolute-record limit, not a new generic diffusion theorem.

Take Brownian on [0,∞). Define right-continuous inverse T_a=inf{t:A(t)>a}. Since A continuous unbounded and monotone, this inverse is nondecreasing right continuous. At every fixed a>0 it agrees a.s. with first hitting ±a, by strong Markov and immediate oscillation; at0 it is0. For deterministic b>a, conditional on history to hit ±a, the time to exit (-b,b) has identical law from +a or −a by reflection. Thus T_b−T_a independent of the past, and all deterministic-level increments independent. The first-exit transform from x∈(-b,b) is cosh(x sqrt(2λ))/cosh(b sqrt(2λ)), by bounded stopped martingale as in Section4. This proves (7).

To get (6), use the classical entire-function product cosh z=∏_{j≥0}[1+4z²/(pi²(2j+1)²)] (the ordinary sine product, or integrate the partial fractions of tanh). With z=a sqrt(2λ),

log cosh(a sqrt(2λ)) = Σ_j log(1+λ/beta_j(a)).
Derivative in a>0 is (2/a)Σ_j λ/(λ+beta_j(a)), where local uniform termwise differentiation follows from Σ_j (2j+1)^(-2)<∞. For each positive β, λ/(λ+β)=∫_0∞ (1−e^-λx) β e^-βx dx. Integrating derivative from a to b and Tonelli yields the incremental Laplace exponent in (6)–(7). The Poisson sum exists a.s. on any finite level interval [0,b], because integral of x over intensity there equals ∫_0^b (2/a)Σ_j 1/beta_j(a) da <∞; in fact Σ_j(2j+1)^(-2)=pi²/8 gives ∫_0^b 2a da=b². Hence T process specified by Poisson Laplace functional has precisely Brownian inverse clock finite-dimensional laws; equality of laws of the càdlàg monotone processes follows from their rational-level values. No deterministic drift term appears. Both processes are unbounded as a→∞ (Brownian inverse because paths bounded on compact time intervals and reach every fixed radius a.s.; Poisson version by law).

Jumps of the inverse correspond exactly to flat intervals of A at that level (left endpoint T_{a-}, right endpoint T_a); the record support C is their complement in the observation time. Since C has zero measure and time1 belongs a.s. to a flat gap, it lies in precisely one jump interval of T, so stopping the interval partition at1 gives the completed jump lengths and truncated last one. The crossing level a* is A(1); flat interval may straddle1 and is handled by censored age. This justifies the Poisson representation and the joint count/age law.

## Scope

Finite-variance symmetric nonatomic increments (including the full continuous density finite-variance regime of the question); no statement about lattice ties or general infinite variance. The finite-n one-sided record formulas, inverse diffusion maximum independent increments, Brownian marginal maximum and conditioned invariance principles are established prior tools. The contribution is the absolute-record selected-measure invariance principle, full all-moment count and record-rate law, and joint ranked-age limit with explicit reflected-Brownian inverse Poisson law. No independent external acceptance or first-priority assertion.
