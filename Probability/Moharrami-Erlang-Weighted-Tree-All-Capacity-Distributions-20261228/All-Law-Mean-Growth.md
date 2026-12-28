# EWT all-law annealed mean-growth, exact fixed-generation moment threshold and Hardy essential spectrum

Two independent mathematical/source audits passed. Builds on the [all-capacity survival theorem](README.md). Historical priority and external review remain provisional.

## Source and prior

Moharrami–Subramanian–Liu–Sundaresan, arXiv:2002.03993v5, https://arxiv.org/pdf/2002.03993, Section 4 Q4 asks to what extent the exponential-moment capacity assumption can be removed. Exact source Theorem 5.6 (pp. 22–23) gives the integral of the expected generation count in terms of complementary Erlang CDFs, and Corollary 5.19 gives spectral prefactor under the exponential-moment assumption. The original min-kernel, generation counting formula and mean-rate/eigenfunction approach are their contributions.

The internal December 23 finite-mean growth papers, and He, Survival of the Erlang Weighted Tree and the giant in mutual-choice graphs, WRS-P012243-v1 (Dec24), https://worldresearchstate.com/research/papers/WRS-P012243/v/1/, extend the finite-mean theory and are mandatory credit. Live WRS exact source 2002.03993 returns precisely that paper, explicitly finite mean. The earlier all-law companion verifies repo files and scope. Searches exact EWT + essential spectrum/infinite mean/regularly varying generation moments found no exact theorem of this companion. Hardy homogeneous operators and logarithmic/Mellin conversion to convolution or Wiener–Hopf operators are classical; see Alexander Pushnitski, The spectral density of Hardy kernel matrices, arXiv:2103.12642, J. Operator Theory 89 (2023), pp. 101– (continuous kernel discussion p. 102), and Brevig–Perfekt–Pushnitski, The spectrum of some Hardy kernel matrices, arXiv:2003.11346, Ann. Inst. Fourier 74 (2024), 1061–1094, DOI10.5802/aif.3589. We do not claim novelty for the homogeneous Schur/Hardy spectral calculation or general abstract spectral theorem. The application is to EWT with infinite mean, nonattained spectral edge cases, and all fixed-generation expectation threshold. Indexed searches do not constitute exhaustive novelty clearance.

## 1. Statement

Let D be any a.s. finite positive integer capacity. Use the EWT and nonnegative min-kernel measure nu of the all-capacity survival companion:
 nu(dz)=sum_{k>=2}P(D=k) gamma_{k−1}(z)dz.
Let B(t)=nu([t,infinity)), A(t)=sum_{k>=1}P(D=k) Pr(Gamma(k,1)>t). Write beta=sup compact min-kernel norms on L²(nu), including infinity. Let Z_l count generation l from the original EWT root. For all such laws:

(1) If 0<beta<infinity, every E Z_l is finite, lim_{l→infinity}(E Z_l)^{1/l}=beta, and
lim_{l→infinity} beta^{−(l−1)} E Z_l = ||E_M({beta}) A||²,
where M is the positive self-adjoint operator on L²(0,infinity;dt) of kernel B(max(s,t)), and E_M is its spectral resolution. The limit is strictly positive iff beta is an eigenvalue of M, equivalently the min-kernel K. This states a mean limit, not a random generation martingale. If beta=infinity, the liminf of (E Z_l)^{1/l} is infinity in the extended sense, even if individual expectations can already be infinite. If beta=0, D=1 a.s., E Z_1=1/2 and Z_l=0 for l>=2.

(2) Suppose Pr(D>x)~x^{−alpha}L(x), alpha>0, L eventually positive slowly varying. For every fixed l>=1, E Z_l finite exactly when
 l < alpha(l+1), or l=alpha(l+1) and integral_1^infinity L(t)^{l+1} dt/t<infinity.
It is infinite when l>alpha(l+1), and at equality when that integral diverges. In particular alpha>=1 implies every fixed-generation expectation finite, even if beta=infinity. When 0<alpha<1 a finite generation eventually has infinite expectation.

(3) If b(t)=t B(t) is bounded and slowly oscillating in log coordinates, meaning sup_{|u|<=R}|b(te^u)−b(t)|→0 for each fixed R, then the essential spectrum of bounded M is
 sigma_ess(M)=[0,4 limsup_{t→infinity} b(t)].
This holds in particular for b(t) tending to finite c>=0, and bounded slowly varying b(t). For nonzero nu it also holds for K. The case b→c is enough for the explicit model below. No absolutely continuous spectral type claim is made.

(4) Explicit infinite-mean family: D tail Pr(D>=1)=1, Pr(D>=k)=c/(k−1) for k>=2, fixed c∈(0,1]. Then beta=4c, beta is never attained by a nonzero eigenvector, and the all-law survival theorem yields survival iff c>1/4. In this supercritical range E Z_l/beta^l→0 despite exponential growth in expectation at rate beta. At c=1/4 extinction is a.s. and E Z_l→0. This exactly exhibits the failure of a universal positive Perron normalization without the original finite-mean/compactness regime.

## 2. Edge-cost operator and exact annealed mean

The complementary Erlang CDF has the Poisson interpretation Pr(Gamma(k)>t)=Pr(Poisson(t)<=k−1). Therefore
 A(t)=Pr(Poisson(t)<D), B(t)=Pr(Poisson(t)<D−1).
In particular A(t) is the probability a single incident edge of cost t falls among a fresh vertex's D chosen edges; B(max(s,t)) is the probability two distinguished edges of costs s,t both qualify. At an interior point of a length-l line, both include each other in their rank count, so at most D−2 other arrivals precede the larger. Rate-one independent Poisson candidate processes yield the path formula
 E Z_l = integral_{(0,infinity)^l} A(t_1) A(t_l) product_{j=1}^{l−1} B(max(t_j,t_{j+1})) dt_1...dt_l.    (1)
This is precisely the original Theorem 5.6 after summing the capacities, including A(t_1)^2 if l=1 and empty product. It is valid with extended values via Tonelli even no finite E D: one can derive it by repeated Poisson Campbell–Mecke insertion of distinguished independent edge costs, or by applying the known bounded-capacity version to the coupled replacement D^{(J)} and monotone convergence. For the latter, the retained tree is nested under increasing capacities, and its union gives each finite-depth ball since each ball finite. Thus Z_l^{(J)}↑Z_l a.s. The functions A_J,B_J increase to A,B by nested D^{(J)}. No illicit signed reordering.

To check the norm relation when finite beta, first let J_0 f(z)=integral_0^z f(s)ds initially on bounded compactly supported f in L²(dt). Its formal adjoint is J_0* g(s)=integral_{z>=s}g(z)nu(dz). On compactly supported bounded g in L²(nu),
 ||J_0* g||²=double integral min(z,w)g(z)conj(g(w)) nu(dz)nu(dw)
 <=beta||g||².
Density extends J*: L²(nu)→L²(dt) boundedly and its adjoint J agrees with J_0 on this dense core by testing against g. Then J J*=K by the same quadratic form and J* J=M by Fubini, initially testing bounded compact supports:
 <f,M g>=int nu(dz) int_0^z conj(f(s))ds int_0^z g(t)dt
 =double integral conj(f(s))B(max(s,t))g(t)dsdt.
Thus beta=||K||=||J||²=||M||. Both positive self-adjoint; K=JJ*, M=J*J have identical spectral resolutions away from zero up to polar-decomposition unitary on kernel orthogonal complements. For nonzero nu, its density is strictly positive on (0,infinity) since at least one gamma component positive. Then both J and J* injective: J f=0 implies indefinite integral F(z)=0 for almost every z, hence all z by continuity, f=0 a.e. J*g=0 implies the continuous tail integral of g nu zero almost everywhere, hence everywhere; g=0 nu-a.e. (g∈L²(nu) lies in L¹(nu), finite measure.) Therefore J polar unitary between the whole spaces, so K and M are fully unitarily equivalent. This includes zero in their spectra/essential spectra. If nu=0 use the direct D=1 computation.

Finite beta forces t B(t)<=beta as previous Rayleigh test. Independent Exp(1) shift of Gamma(D−1) represents Gamma(D), with the D=1 contribution Y=0; hence A(t)<=B(t/2)+e^{-t/2}=O(1/t) for t>=1. A bounded by one elsewhere; A∈L²(dt). For nonnegative f, M f represented a.e. by its integral using monotone truncation f_R=min(f,R)1_{[0,R]}, convergence L² and monotonicity; likewise repeated applications. Applying Tonelli to (1) gives E Z_l=<A,M^{l−1} A>. Thus finite. The upper exponential rate <=beta.

For lower rate, fix epsilon>0 small. By density and positivity of the kernel choose bounded nonnegative compactly supported unit f with <f,M f>>beta−epsilon. (Start with approximate norm Rayleigh maximizing vector, absolute value does not reduce expectation, then truncate and renormalize.) A(t) is continuous positive and nonincreasing for finite t, with A(t)>=e^{-t}; hence f<=C A. Positivity-preserving M^m gives <A,M^m A> >= C^{−2}<f,M^m f>. Jensen for probability spectral measure of f on [0,beta] gives latter >=<f,M f>^m for integer m>=1. Taking l-th roots and epsilon↓0 proves exact exponential rate. The normed mean limit follows from dominated convergence of (lambda/beta)^{l−1} in spectral calculus. If beta is an eigenvalue, choose a norm-one eigenfunction at beta. Absolute value does not decrease Rayleigh; attains same maximum, hence |f| eigenfunction by positive operator beta I−M. It is nonzero nonnegative; A strictly positive gives <A,|f|>>0, so projection nonzero. Conversely positive projection means eigenvalue. No assertion of strict Perron separation if beta=essential edge.

If beta=infinity, bounded capacity norms beta_J↑infinity by the prior companion; (1) dominates each corresponding bounded-capacity expectation with exact growth beta_J. For any finite C choose J with beta_J>C, then liminf l-th roots >=beta_J>C. If beta=0, P(D>=2)=0 because otherwise positive kernel; root of capacity1 accepted edge probability E threshold etc gives (1) E Z1=integral e^{−2t}dt=1/2, and no interior branch possible. All these conclusions hold with no mean D assumption.

## 3. Exact fixed-generation moment threshold (regular variation)

Suppose Pr(D>x)~x^{−alpha}L(x), alpha>0. Then both A(t) and B(t) asymptotic to t^{−alpha}L(t). One proof uses the Poisson interpretation: restrict Poi(t) to [(1−eps)t,(1+eps)t], probability complement exponentially small by elementary Chernoff for fixed eps>0. On the event the capacity tail is between P(D>(1+eps)t+2) and P(D>(1−eps)t−2); exponential errors negligible relative to regularly varying tail. Then eps↓0. All shifts by 1 or 2 irrelevant.

Partition costs in (1) into I_0=(0,1] and I_r=(2^{r−1},2^r] for integer r>=1. Set positive L_r=L(2^r) for large r and arbitrary strictly positive constants for finitely many remaining r. Since A,B positive everywhere (P(D>=2)>0) and monotone, and regularly varying at large t, they are bounded above and below by fixed positive multiples of 2^{−alpha r} L_r on I_r. The factor B(max(t_i,t_j)) thus comparable to 2^{−alpha max(r_i,r_j)} L_{max(r_i,r_j)}. Length I_r comparable to 2^r. With fixed l, E Z_l finite iff the nonnegative series
 sum_{r∈{0,1,...}^l} 2^{F(r)} L_{r_1} L_{r_l} product_{i=1}^{l−1} L_{max(r_i,r_{i+1})}
converges, where
 F(r)=sum_i r_i−alpha[r_1+r_l+sum_{i=1}^{l−1}max(r_i,r_{i+1})].
There are l+1 L factors, including both endpoint factors even l=1.

Let S_j={i:r_i>=j}, j>=1, and let c(S) be number of contiguous (nonempty) components in S⊂{1,...,l}. The number of factors with level >=j equals |S_j|+c(S_j): each contiguous run of length k touches k−1 internal gaps and two adjacent gaps/endpoints, counted once, so k+1. Distinct runs have disjoint adjacent-factor sets even if separated by a single skipped vertex. Consequently
 F(r)=sum_{j>=1} [(1−alpha)|S_j|−alpha c(S_j)],
where empty sets contribute zero.

If alpha>l/(l+1), this bracket strictly negative for every nonempty S: for alpha<=1 use |S|<=l,c>=1; for alpha>1 immediate. There is uniform eta>0 over finitely many subsets. Since R=max_i r_i, all S_j nonempty for 1<=j<=R, hence F<=−eta R. Slow variation (Potter or exponential dyadic growth bound) gives L_r<=C 2^{epsilon r} and therefore L product <=C^{l+1}2^{epsilon(l+1)R}. Choose epsilon small, sum over at most (R+1)^l vectors with maximum R to get convergence. If alpha<l/(l+1), the subseries r_1=...=r_l=R equals 2^{[l−alpha(l+1)]R} L_R^{l+1}; by L_R>=c_epsilon 2^{-epsilon R}, terms do not tend to zero. Divergence.

At equality alpha=l/(l+1), the bracket vanishes for full S, and is at most −1/(l+1) for every proper nonempty S. Write m=min_i r_i. Therefore F(r)<=−(R−m)/(l+1). Potter gives L_r/L_R <=C_epsilon 2^{epsilon(R−r)} uniformly 0<=r<=R (enlarge constant for finitely many small r using slow lower bound for L_R). Each index of an L factor is >=m, so product <= C L_R^{l+1}2^{epsilon(l+1)(R−m)}. Choose epsilon<1/[2(l+1)^2]. Then sum at each fixed R is at most C L_R^{l+1} times sum over vectors of deficits d_i=R−r_i, min d_i=0, max d_i=D, of 2^{-D/[2(l+1)]}. At most (D+1)^l such vectors for each D, summable uniformly in R. Lower bound from all r_i=R gives L_R^{l+1}. Thus convergence iff sum_R L(2^R)^{l+1}<infinity, equivalent to the stated integral by the uniform convergence theorem for slowly varying functions on ratios [1,2]. Standard regular variation estimates used here apply after modifying L on bounded interval to positive bounded. This proves exact threshold including slowly varying boundary and all fixed l. No claim about higher moments of Z_l or simultaneous l-dependent regular variation exponents.

## 4. Full Hardy essential spectrum under bounded slow oscillation

Assume b(t)=tB(t) bounded and sup_{|v|<=R}|b(te^v)−b(t)|→0 for each R. Then beta finite by prior Hardy bound. Let x=log t and unitary U:L²(dt)→L²(dx), Uf(x)=e^{x/2}f(e^x). The transformed M has kernel
 T(x,y)= b(e^{max(x,y)}) e^{−|x−y|/2}.
This is a nonhomogeneous perturbation of the classical homogeneous Hardy kernel max(s,t)^{-1}. Set d(x)=b(e^x), c*=limsup_{x→infinity}d(x), finite. As x→−infinity, d(x)<=e^x nu(total) tends to zero. For fixed R, the part of T with at least one variable <=R is Hilbert–Schmidt. To see this, take x<=y by symmetry. For y<=R, integrate e^{−(y−x)} over x<=y gives 1, so squared kernel integral <= ∫_{−infty}^R d(y)^2dy<infinity (bounded near finite, exponential decay toward negative infinity). For x<=R<y, the x integral gives e^{−(y−R)}, whose product with bounded d(y)^2 is integrable. Thus T is compact perturbation of tail compression to [R,infinity) extended by zero on (−infinity,R). Schur bound of tail norm <=4 sup_{x>=R}d(x), since ∫_R^infinity e^{−|x−y|/2}dy<=4. Positivity and Weyl's theorem imply sigma_ess(T)⊂[0,4c*]. In particular c*=0 yields compactness as before.

For reverse inclusion if c*>0, pick lambda∈(0,4c*]. Classical convolution on full line with C(x)=c* e^{−|x|/2} has Fourier multiplier
 m(ξ)=c*/(1/4+ξ²),
since ∫_R e^{−|x|/2}e^{−iξx}dx=(1/4+ξ²)^{-1}. Choose real ξ with m(ξ)=lambda. Fix smooth compactly supported phi of L²-norm 1, supported [-1,1]. Let g_j(x)=j^{−1/2} phi(x/j) e^{iξx}. By Plancherel its frequency profile concentrates at ξ, so ||C*g_j−lambda g_j||₂→0. Choose x_j→infinity with x_j−2j→infinity, d(x_j)→c*, and sup_{|v|<=2j}|d(x_j+v)−c*|→0. This is possible by the slow-oscillation assumption separately for each fixed j and then diagonal choice far along a limsup sequence. Let f_j(x)=g_j(x−x_j), norm 1, support [x_j−j,x_j+j], hence weakly zero. On output region x∈[x_j−2j,x_j+2j] and input support, kernel difference |T(x,y)−C(x−y)| <=epsilon_j e^{−|x−y|/2}, so norm <=4epsilon_j. Off output region, |x−y|>=j; kernel diff bounded by C' e^{−|x−y|/2}1_{|x−y|>=j}, whose Schur or Young norm O(e^{-j/2}). Thus ||T f_j−lambda f_j||₂→0, yielding lambda in essential spectrum by Weyl criterion. Closedness includes zero if c*>0. If c*=0, compact self-adjoint on infinite-dimensional L² has essential spectrum {0}. K and M unitarily equivalent for nonzero nu as §2. This proves full interval with no claim about type of spectral measure. For bounded slowly varying b in multiplicative variable, slow oscillation follows from uniform convergence ratio theorem and boundedness. If b(t)→c, obvious. In a slowly varying RV capacity law with alpha=1 and bounded L this applies by §3 tail equivalence even if L has several limit points. A limsup of infinity implies beta infinity directly by prior Hardy lower bound; no bounded-operator spectrum claim then.

## 5. Exact solvable non-Perron infinite-mean family

Define Pr(D>=1)=1, Pr(D>=k)=c/(k−1) for k>=2, c in (0,1]. Then P(1)=1−c, P(k)=c/[(k−1)k] for k>=2. E D=infinity via harmonic tail. For independent N~Poi(t),
 B(t)=Pr(D>=N+2)=c E[1/(N+1)]=c (1−e^{−t})/t (at t=0 interpret c).
Hence b(t)→c, bounded by c. By essential spectrum theorem beta>=4c; conversely Schur on transformed kernel gives beta<=4c, exactly beta=4c. For any nonnegative nonzero f in L²(dt), comparison to homogeneous operator M_0 kernel c/max(s,t) gives strict quadratic form: (M_0−M)(s,t)=c e^{−max(s,t)}/max(s,t)>0 for all positive s,t, and integral over nonzero positive support gives strictly positive. Both forms bounded by 4c on unit vectors (log conversion), so <f,M f><4c||f||². For possible signed eigenvectors use |f| and positivity as earlier. Thus beta not an eigenvalue. All-law survival theorem says positive survival iff beta>1, giving exact threshold c>1/4, at c=1/4 and below a.s. extinction. All mean generations finite by §2 (also §3 alpha=1) and have exponential rate 4c. The normalized prefactor tends zero by §2, even above criticality. At c=1/4 unnormalized mean tends zero. This does not contradict the finite-mean source theorem or assert a random almost-sure growth theorem. It shows explicitly that extending the source to arbitrary capacity cannot in general retain a strictly positive limiting mean at the exponential normalization, despite the exact survival threshold being the spectral supremum.

## 6. Scope

The survival/giant extension is a separate dependency and was not reproved here. Source fixed-generation formula and homogeneous Hardy theory are credited. Main new statements are use of the spectral edge rather than an assumed principal eigenfunction for every finite-beta law, the all-alpha exact fixed-l annealed expectation threshold including slowly varying boundary, and an explicit noncompact critical/supercritical family showing the fundamental normalization failure. No source Yaglom or random martingale theorem under arbitrary infinite mean is implied. Priority remains provisional pending direct external scrutiny.

[Formal lane audit](Audit-Formal.md) · [Geometry audit](Audit-Geometry.md).

[55 actual finite/analytic-core Lean declarations](EWTFactors-Lean/README.md): uniform strict binomial survival gap, gamma linearization, exact dyadic path exponents and critical bound, Poisson harmonic-tail summable identity and limit. Fresh root module and standalone importer passed 110 standard-or-fewer reports, no warnings/errors/admissions. Full stochastic fixed-point, giant and spectral theorems remain audited prose.
