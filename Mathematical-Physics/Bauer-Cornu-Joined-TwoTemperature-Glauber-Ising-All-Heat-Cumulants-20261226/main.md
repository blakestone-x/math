# All heat-current cumulants across a two-temperature Glauber–Ising junction at positive temperatures

**Status:** Independent internal mathematical audits passed. External expert review and priority remain provisional. Frozen pre-publication proof SHA256: `c7649f5531ee3337ad0ddb9baef8ee6b31c3dbb25db0ca4e7942487a66bb1417`. 


Internally mathematically audited; priority provisional. No external priority or physical implementation claim.

## 1. Exact source question and scope

Michel Bauer and Françoise Cornu, “Thermal contact through a two-temperature kinetic Ising chain,” J. Phys. A: Math. Theor. 51 (2018), 195002, DOI 10.1088/1751-8121/aab9e7, arXiv:1712.02273, https://arxiv.org/pdf/1712.02273. Their Eqs (2.1)–(2.5) define nearest-neighbor ferromagnetic Ising energy and continuous-time heat-bath Glauber flip rates, with alternating thermostats in the solved model. The last paragraph of the conclusion, PDF index 19 (printed p19), explicitly asks for the calculation of heat cumulants in two joined semi-infinite chains held at distinct thermostat temperatures. The earlier physical geometry is Lavrentovich and Zia, “Energy flux near the junction of two Ising chains at different temperatures,” EPL 91 (2010) 50003, arXiv:1008.5099, Eqs (3)–(4), which obtains mean flux/two-point equations, with explicit analysis for an infinite-temperature side and arbitrary temperature on the other. Their conclusion and subsequent steady-state work by Maxim O. Lavrentovich (arXiv:1201.3906, J. Phys. A 45 (2012) 085002) are credited; the present result does not claim new mean-flux physics or alternating-chain free fermion solution.

The theorem gives the exact all-orders heat-transfer cumulants in the joined geometry for **both bath temperatures strictly positive** (infinite temperature permitted), all positive kinetic rates. It gives a convergent, explicit series algorithm using killed finite-particle dual paths, with certified exponential truncation at each fixed cumulant order, and a genuinely analytic scaled cumulant generating function (SCGF) near zero. It is constructive rather than an elementary closed formula valid for all counting fields. Exactly zero-temperature baths, vanishing refresh rates, arbitrary all-real counting fields and simultaneous thermodynamic/time limits for total bath heat remain outside scope. Finite-volume heat cumulants per unit time are taken first at long time, then volume→∞; the corresponding infinite-volume observable is the actual local transfer at the junction. A sum of infinitely many equilibrium-bath heat fluctuations at fixed time is not asserted to be a well-defined random variable.

Before investment exact source-ID searches in the live math repo for 1712.02273 and 1008.5099 returned zero. Direct exact-author/title and junction-cumulant searches found the above mean-flow papers, alternating/dual-bath-per-spin solved models, quantum ballistic joining (different dynamics), and standard Glauber random-walk correlation duality. Direct search with corrected Bauer–Cornu author pair and exact source ID, and Lavrentovich's publication list, likewise found no exact matching joined-positive-temperature all-cumulant recurrence with uniform certification located. Priority provisional. Classical graphical Glauber duality, Markov additive Feynman–Kac, analytic bounded perturbation and Poisson-equation cumulant recursions are prior tools, not new general techniques. The distinct contribution is their explicit constructive, thermodynamic-limit all-orders application to this source junction.

## 2. Local junction heat and finite half-bath energy conservation

Let spins σ_j∈{−1,1}, j∈Z. Hamiltonian bonds have energy −J σ_jσ_{j+1}, J>0. In the left half j≤0 set kinetic rate ν_- and γ_-=tanh(2β_-J), in the right j≥1 use ν_+, γ_+. Here ν_±>0, 0≤γ_±<1. The continuous-time flip rate is
    w_j(σ)=ν_j/2 [1−γ_j σ_j(σ_{j−1}+σ_{j+1})/2].
This is precisely the source Glauber rate with the thermostat assignment changed from alternating to joined halves, and equals the random-sequential heat-bath rule of the earlier joined geometry in continuous-time convention. Write σ^j for flipped configuration, and let L be the backward generator.

A flip at site j changes total Ising energy by ΔE_j=2J σ_j(σ_{j−1}+σ_{j+1}). In a finite open window [−M,M+1], end sites use the locally detailed-balance one-neighbor Glauber rule γ_end=tanh(β_jJ)≤γ_j (all endpoint estimates below remain uniform). Write Q_-(t) for accumulated heat entering the system from all left thermostats. Define left energy E_- as full bonds lying entirely left, plus half the junction bond −Jσ_0σ_1/2. Then exact pathwise identity is
    Q_-(t)=E_-(σ(t))−E_-(σ(0))+Q(t),
where Q counts only actual flips at the junction:
    k_0(σ)= J σ_0σ_1 on a flip at 0,
    k_1(σ)=−J σ_0σ_1 on a flip at 1,
    Q(t)=Σ_{junction flips s≤t} k_j(σ(s−)).
Indeed a hot interior flip contributes precisely its full energy change to E_-; a hot junction flip contributes ΔE_0−Jσ0σ1; a cold junction flip contributes Jσ0σ1 to E_- but zero to Q_-; other cold interior flips contribute zero to both. This proves the identity including signs/preflip values. Alternative assignment of the full interface bond changes Q only by a bounded local coboundary, hence the same long-time cumulants. Q_+ =−Q plus a bounded finite right energy change in finite volume, so joint heat cumulants per time follow by opposite sign. The energy changes are bounded for each fixed finite M (not uniformly in M, hence explicit time-first order).

In infinite volume define Q(t) by the local formula, which is well-defined for all finite t. The number of junction flips is bounded by the two independent driving clock counts with total rate ν_-+ν_+, hence all finite-time exponential moments exist uniformly in initial configuration and volume. The generator admits the graphical representation at rate ν_j: with probability γ_j, copy a uniformly chosen neighbor; with probability 1−γ_j, refresh to independent symmetric spin. This has exactly the stated actual flip rates, including self events not counted in Q. Bounded rates give the infinite-volume process by ordinary finite-speed stochastic graphical construction (backward influence walks are nonexplosive). The local Q tilt concerns actual flips, not every update.

## 3. Explicit dual coefficient calculus

Let finite A⊂Z, e_A(σ)=∏_{j∈A}σ_j, including e_∅=1. Products satisfy e_A e_B=e_{AΔB}. For nonempty A,
    L e_A=Σ_{j∈A} ν_j[-e_A+(γ_j/2)(e_{AΔ{j,j−1}}+e_{AΔ{j,j+1}})].
At finite endpoints replace two neighbor probabilities by one. Proof: each graphical update in A replaces the spin by a neighbor (duplicate factors cancel) or refresh expectation zero; updates outside A have no effect. Thus a backward finite-particle dual has state A, each occupied j moves to a neighbor with total rate ν_jγ_j, annihilating if occupied; at rate ν_j(1−γ_j) any refresh kills the entire monomial expectation (cemetery payoff 0). Empty state absorbs with payoff 1. This is the exact moment dual, not an assumption of independent forward spin trajectories. In particular parity is preserved until killed and number of particles never increases.

Set ν_min=min(ν_-,ν_+)>0, ν_max=max, γ=max(γ_-,γ_+)<1, δ=ν_min(1−γ)>0. Nonempty dual life before either empty or cemetery has survival ≤exp(−δt), because kill rate while nonempty ≥δ. Each jump clock total q_A=Σ_{j∈A}ν_j; at each event, probability of avoiding kill is ≤γ. Consequently probability of at least r successive nonempty moves is ≤γ^r. All these bounds persist in finite open windows.

For nonempty A,B define nonnegative substochastic K_{AB}, the embedded transition matrix of the dual restricted to nonempty states:
    K_{AB}=(1/q_A)Σ_{j∈A}Σ_{neighbors k:j±1} (ν_jγ_j/2) 1{AΔ{j,k}=B}.
At endpoints use ν_jγ_end for the single neighbor. Let b_A be the same sum for B=∅. Then explicit stationary monomial expectation is
    p_A=Σ_{r≥0} (K^r b)_A,   p_∅=1.                          (1)
The series converges absolutely in max norm since row sums of K≤γ and b≤1. It is precisely empty absorption probability before refresh. From duality,
    P_t e_A = p_A + Σ_{B nonempty} k_t(A,B)(e_B−p_B),         (2)
where k_t is transient continuous-time dual kernel (alive nonempty). This follows by conditioning at time t: if nonempty continue future independent dual until absorption, and if empty count payoff1. Thus P_t e_A→p_A uniformly in σ, and these limits define the unique invariant probability π: finite cylinder distributions converge from any start by finite linear combinations of monomials, consistency gives a probability, invariance follows from Markov property and local continuity, uniqueness from pointwise convergence. No Gibbs assumption across the interface. Formula (1) extends linearly to the coefficient algebra below.

Define explicit dual occupation matrix
    M_{AB}=Σ_{r≥0} (K^r)_{AB}/q_B.                          (3)
It is expected amount of time spent in nonempty B before absorption or kill, obtained by summing successive embedded visits with mean exponential holding 1/q_B. Row sums ≤1/δ also by lifetime integration. Truncating r≤l in (1) and (3) gives respective errors ≤γ^(l+1)/(1−γ) in p_A and ≤γ^(l+1)/[ν_min(1−γ)] in M row-sum. These are explicit geometric bounds and require no solving a large infinite system. Each summand is finite for finite initial A and r; all sites lie within r of A and |B|≤|A|.

## 4. Infinite-chain analytic SCGF: rigorous operator neighborhood

Use the complex Banach algebra W of absolutely summable monomial coefficients f=Σ_A f_A e_A, norm ||f||_1=Σ|f_A|. This uniquely defines continuous functions by uniformly convergent series; uniqueness follows integrating against fair independent spins for each coefficient. Multiplication is bounded by the product of norms since symmetric difference. Evaluation is bounded uniformly in σ. Define equivalent adapted norm
    ||f||_* = |π f|+Σ_{A≠∅}|f_A|,
so ||f||_1≤2||f||_* and ||f||_*≤2||f||_1. Write W=C·1 ⊕ W_0 (π f=0). Formula (2) gives the semigroup exactly diagonal in these components and
    ||P_t|W_0||_*≤exp(−δt),   ||P_t||_*≤1.                   (4)
Indeed nonempty coefficients act by row kernel k_t of row sum≤exp(−δt), and constants reconstructed by centering. Strong continuity at 0 follows first on finite monomials (finite rate of first dual event), then density and uniform norm bound. This proves an algebra spectral gap sufficient for the counting problem even though the unweighted sup norm on the entire infinite configuration system need not mix uniformly. All constants remain volume-independent.

For χ∈C, the tilted generator is L_χ=L+T_χ, bounded perturbation
    T_χ f=Σ_{j=0,1} w_j(σ)(exp(χ k_j(σ))−1) f(σ^j).
Indeed local jump Feynman–Kac for actual flips, diagonal stay rates unchanged. It is analytic entire as a bounded operator on W, and using ||w_j||_1≤ν_max, ||exp(χ k_j)−1||_1≤exp(J|χ|)−1 and sign multiplication from flip,
    ||T_χ||_*≤8ν_max (exp(J|χ|)−1).                         (5)
Dyson expansion from P_t converges in bounded operator norm for every finite t and agrees with the physical expectation P_t^χ f(σ)=E_σ[e^(χQ(t)) f(σ(t))]. For rigor, expand the multiplicative product over junction flips using 1+(e^(χ k)−1), then condition at ordered inserted flip times by the strong Markov property and rate-w_j compensator; absolute domination follows from local Poisson jump count and bounded f, and also from the Dyson norm estimate. Equivalently standard bounded jump Feynman–Kac. The perturbation defines a strongly continuous analytic-in-χ semigroup. No uniform generator boundedness assumed.

Choose t0=log(8)/δ. Then P_t0 is identity on constants and norm≤1/8 on W_0. Let A_χ=P_t0^χ. By Dyson and (5),
    ||A_χ−P_t0||_*≤exp(t0 ||T_χ||_*)−1.
Choose explicit r>0 so the right side is <1/16 for |χ|≤r, for example any r satisfying
    8ν_max t0 (exp(Jr)−1)<log(17/16).
On contours |z−1|=1/4 and |z|=1/2, (z−P_t0)^−1 exists with norm bounded by the maximum of 1/|z−1| and 1/(|z|−1/8), because the constant and centered blocks are diagonal. Thus Neumann series gives both resolvents for A_χ and uniform bounds; the same reasoning outside the two disks confines all spectrum to their union. The Riesz projection Π_χ on the disk about 1 is analytic, rank one by its continuous perturbation from rank-one Π_0=π(.)1. Its eigenvalue α(χ) is analytic with |α−1|<1/4. The rest yields uniform power norm O((1/2)^n), by contour integral around |z|=1/2 of z^n(z−A_χ)^−1. Therefore
    A_χ^n=α(χ)^n Π_χ+O((1/2)^n)
in operator norm, uniformly in a possibly smaller disk. The same constants work in every finite volume.

Define λ(χ)=t0^−1 Log α(χ), principal analytic branch near zero. The continuous tilted semigroup commutes with A_χ, hence preserves its eigenline and acts there by a scalar continuous multiplicative semigroup. For real χ near zero its scalar is real positive by continuity and value 1 at time0; so equals e^(tλ(χ)). For complex χ the same identity follows by analyticity (or analytic continuation from real interval). Therefore for all t=m t0+s, 0≤s<t0,
    P_t^χ 1=e^(tλ(χ)) Π_χ 1+O((1/2)^m).
Shrinking r uniformly if needed, Π_χ1 is uniformly close to 1 in coefficient norm by resolvent contour perturbation, so evaluation at every σ (or any initial probability) is bounded away from zero. Also e^(t Re λ) has magnitude comparable to |α|^m with |α|>3/4. This proves analytic convergence
    (1/t) log E_σ e^(χQ(t)) → λ(χ)
uniformly on a small complex disk, taking the analytic log branch at χ=0, for all sufficiently large t and uniformly in initial distribution. In detail divide expectation by e^(tλ), use Π_χ1 evaluation plus uniformly vanishing analytic remainder, logarithm near 1 bounded independent of t; divide by t. Cauchy's derivative formula gives
    lim_{t→∞} t^−1 cumulant_n(Q(t)) = λ^(n)(0)              (6)
for every n≥1. Thus local SCGF and all cumulants exist, not merely formal derivatives. No result for counting fields beyond this neighborhood claimed.

## 5. Exact all-orders recurrence

Let h(χ)=Π_χ1/[π(Π_χ1)], so π h(χ)=1. It is analytic, in generator domain at every χ near0 because the full semigroup on eigenline acts by e^(tλ), and satisfies (L+T_χ)h=λ h. To avoid differentiating an unbounded generator without justification, let R be the bounded inverse of −L on W_0:
    R f=∫_0^∞ P_t f dt, f∈W_0;  ||R||_*≤1/δ.
Identity follows from strong continuity and (4), using difference quotient of semigroup integral. It also maps into the generator domain. By (2),(3) its action on centered monomial is explicitly
    R(e_A−p_A)=Σ_{B nonempty} M_{AB}(e_B−p_B).              (7)
Projecting eigen equation first onto constants and then W_0 gives bounded analytic identities
    λ=π T_χ h,
    h−1= R[(I−Π_0)T_χ h−λ(h−1)].                         (8)
Thus derivative recursions rigorously follow in W, no unbounded differentiation issue.

Set h_0=1, h_n=h^(n)(0), C_n=λ^(n)(0), n≥1; π h_n=0. Let T_i f=Σ_{j=0,1} w_j k_j^i f(σ^j), so T_χ=Σ_{i≥1} χ^i T_i/i!. Then
    C_n=Σ_{i=1}^n binom(n,i) π(T_i h_{n−i}),                (9)
    h_n=R[Σ_{i=1}^n binom(n,i)(T_i h_{n−i}−C_i h_{n−i})]. (10)
The bracket in (10) has π mean zero by (9). C_n is computed before h_n. Equations (1),(3),(7),(9),(10) constitute the explicit all-orders scalar answer: all operations are additions, products and specified geometrically convergent sums of finite dual path weights. T_i acts on a monomial by sign (flip at site j present or absent), multiplication by w_j (degrees zero and two), and k_j^i (degree zero if even, degree two if odd). Hence T_i increases maximal degree by ≤4, only adding sites from {−1,0,1,2}. R preserves maximal degree by dual annihilation. Therefore h_n has degree ≤4n, with absolutely summable coefficients. No unknown infinite-spin eigenfunction is required for the recurrence.

First examples:
    C_1=π(T_1 1), h_1=R(T_1 1−C_1),
    C_2=π(T_2 1)+2π(T_1 h_1),
    C_3=π(T_3 1)+3π(T_2 h_1)+3π(T_1 h_2).
For explicit connection to prior mean heat current,
    T_1 1= (J/2)[(ν_-−ν_+) e_{0,1}
                      −ν_-γ_-/2 (e_{−1,1}+1)
                      +ν_+γ_+/2 (1+e_{0,2})],
and all p-values are given by (1). This is the same net junction current, expressible in two-point functions; no first-mean novelty. C_2 and higher are exact computable dual occupancy/absorption sums.

## 6. Certified exponentially convergent finite algorithm and thermodynamic limit

For integer cutoff l, truncate the geometric series (1),(3) at r≤l, with explicit uniform errors above. For actual coefficient computation use approximate p_A^l and centered representatives e_A−p_A^l. Implement a linear map R^l on arbitrary f by retaining its nonempty coefficients and mapping each e_A to Σ_B M_{AB}^l(e_B−p_B^l). Define R on all W similarly via nonempty coefficients; this is the same R(I−Π_0), since subtracting constants does not change nonempty coefficients. Both uniformly bounded on ||.||_1; their operator difference tends geometrically to zero. More explicitly let e_p=γ^(l+1)/(1−γ), e_M=γ^(l+1)/[ν_min(1−γ)]. Since |p|,|p^l|≤1, row sums of M^l≤1/δ, 
    ||π^l−π||_{1→C}≤e_p,
    ||R^l−R(I−Π_0)||_{1→1}≤2 e_M+e_p/δ.
This follows by subtracting row sums in (7), triangle inequality, and ||e_B−p_B||_1≤2. For γ=0 the sums end after their first term. Apply exactly the algebraic recurrences (9),(10), replacing π and R by π^l and R^l, without requiring approximate bracket true-centered. Their norm and error can be propagated by finite arithmetic and binomial coefficients. In detail, for each n use a bound ||T_i||_1≤2ν_max J^i, ||π||,||π^l||≤1, ||R||_1,||R^l||_1≤2/δ. Inductively obtain finite uniform bounds B_n≥||h_n||_1,||h_n^l||_1 and scalar bounds for C_n,C_n^l. Then each difference in a product is bounded by differences of factors times their known bounds; e_p and e_M enter only linearly at each step. Consequently for fixed n there is an explicitly recursive A_n<∞ depending only on n,J,ν±,γ± such that
    |C_n^l−C_n|+||h_n^l−h_n||_1≤A_n γ^(l+1).
This is an actual certified exponential convergence algorithm, not merely formal asymptotic approximation. Coefficients can be computed using exact rational arithmetic when J,ν,γ are rational; arbitrary specified computable real parameters by interval arithmetic with controlled finite operations. Every truncated intermediate state explores at most l additional sites per dual recursion, starting in {−1,0,1,2}; after n levels support lies within distance nl of this block and degree ≤4n. The finite number of possible nonempty subsets therein is at most Σ_{k≤4n} binom(2nl+4,k); each dual step ≤8n transitions. Thus for fixed n and fixed model parameters, finite calculation on a line segment polynomial in l (and hence polynomial in log(1/ε) for geometric accuracy, ignoring arbitrary-real oracle cost); no guarantee polynomial in n. One may use sparse matrix propagation instead of enumerating exponentially many path histories. Evaluating p_A^l for p appearing in centered representatives may require another l sites, but degree still ≤4n and fixed-order segment radius may be taken (2n+2)l+4 to cover all auxiliary operations. No finite full spin state-space enumeration.

Now compare finite window [−M,M+1] with infinite chain. All truncated arithmetic at a fixed l,n is exactly identical once M exceeds radius (2n+2)l+4, because all relevant embedded dual transitions lie strictly away from changed endpoints. The infinite and finite approximation errors use the same A_n (bounds uniform). Therefore C_n^{(M)}→C_n, exponentially in M at each fixed n by choosing l proportional to M/(2n+2). Uniform analytic disk from Section4 and bounded analytic λ_M there imply their Taylor coefficients uniformly bounded by Cauchy's estimate; coefficient convergence gives λ_M→λ uniformly on any smaller disk by dominated geometric series. Thus local SCGF itself is thermodynamic-limit analytic, not just each separately convergent derivative.

Finally the exact finite-volume energy identity in Section2 and bounded E_-(σ(t))−E_-(σ(0)) imply for real counting field χ the mgfs of Q_- and Q differ by multiplicative factors bounded by exp(±constant_M |χ|), so their long-time scaled log mgfs agree. Finite-volume strictly positive-temperature Markov chain irreducible; tilted-generator simple principal eigen near zero gives the analytic long-time SCGF and cumulant convergence also for the finite-volume total Q_- additive functional. Equality on real interval implies identical analytic derivatives. Joint Q_-,Q_+ analog follows since Q_+=−Q plus bounded energy change. Thus the finite-volume source heat cumulants per time have exact limits (9) in the time-then-size order, equal to the actual local transfer cumulants of infinite chain. No illegal infinite total bath heat sum or volume-uniform energy bound used.

## 7. Scope and source comparison

The source's genuine inhomogeneous junction loses the alternating Fourier blocks used in its main solution. The present answer applies to that geometry using finite-degree dual paths and a uniform centered coefficient spectral gap instead. It determines all cumulants with explicit convergent sums and controlled error for positive temperatures and finite rates; not an elementary closed all-field SCGF or a zero-temperature theorem. The standard tools and previous mean/correlation work are credited. The general conjugation/Poisson recursion is standard; the explicit killed-dual matrix entries, occupation evaluation and certified thermodynamic-limit application are the claimed new contribution to the concrete source problem. Independent mathematical and current priority audits required before release.
