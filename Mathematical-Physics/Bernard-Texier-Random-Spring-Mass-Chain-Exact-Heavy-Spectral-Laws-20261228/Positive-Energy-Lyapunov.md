# Exact positive-energy low-frequency Lyapunov law for the independent spring–mass chain in every genuinely heavy scaling regime

Two independent mathematical/source audits passed. No hardware or physical performance claim. Depends on [exact integrated density of states](Integrated-Density-of-States.md). Historical priority and external review remain provisional.

**Prior boundary:** The source’s Eq. 116 gives an exact *one-heavy* coefficient, credited to Stephen–Kariotis (1982), with an independent direct 2024 Bernard–Le Doussal–Rosso–Texier exact density formula and known mass/resistance duality. The one-heavy exponent, phase and coefficient are prior; the contribution is rigorous transfer to arbitrary regularly varying laws (including index-one divergent mean) and the exact universal implicit double-heavy coefficient and real-axis relation. See [mandatory detailed prior editorial](Prior-One-Heavy-Constant.md).



## 1. Source and precise novelty scope

Bernard–Texier, *Disordered harmonic chains with random masses and springs: a combinatorial approach*, Phys. Rev. E113,014143 (29 Jan 2026), DOI10.1103/bc9p-fhyz, arXiv:2506.18693v2 (submitted revision 4 Feb, PDF dated 5 Feb 2026), https://arxiv.org/pdf/2506.18693 . Source §VI gives pure-Pareto low-energy powers for both IDOS and Lyapunov exponent through an explicitly approximate combinatorial formula. For genuinely heavy indices (at least one <1), Eqs117–142 predict positive-energy γ∼const times λ^η (including certain marginal logarithmic corrections), and the ratio γ/ℕ=π cot(πη) for their approximate asymptotics. This ratio is thus not new as a prediction. Earlier exponent work is directly credited in source, including Ziman, *Localization and Spectral Singularities in Random Chains*, PRL49(1982)337 DOI10.1103/PhysRevLett.49.337 (publisher abstract explicitly perturbation and scaling), Bernasconi–Schneider–Wyss 1980, Stephen–Kariotis 1982. Exact generalized-string spectral theory (Faggionato EJP2012 arXiv0905.2900) and all classical tools in the parent remain credited. Products close to identity and spectral asymptotics also have extensive earlier study, e.g. Comtet–Luck–Texier–Tourigny J Stat Phys150 (2013)13–65, and classical Furstenberg stationary-measure theory, Kingman, and Thouless formula (source Eq14 and Thouless1972) are direct inputs. We claim no novelty for these mechanisms individually or the previously predicted exponent/ratio.

The new proposed mathematical result is a rigorous actual *positive-real-energy top transfer Lyapunov* asymptotic, with exact same continuum-string IDOS coefficient and cotangent ratio, for the full independently disordered regular-variation heavy regime, rather than a continuation of an approximate off-spectrum expression. We obtain first the actual pointwise limit via matrix product convergence and stationary projective measures, and only then identify its constant via an averaged real-axis Thouless formula on a bounded-coefficient representative. The result makes no differentiability assertion for the IDOS, and does not address the next-order Lyapunov scales when both effective indices equal1 (including both marginal laws). Conventional direct searches found the source, prior scaling work and classical random-product theory, not a matching exact full theorem. Prior exact repository ID zero as in parent. Specialized direct priority gate pending; no absolute historical claim.

## 2. Statement

Use the model, iid independent positive reciprocal stiffness r_i and mass m_i, norm functions a_n,b_n, effective indices α,β∈(0,1], inverse scale n(x) with x a_{n(x)} b_{n(x)}→1, κ=1/α+1/β and η=1/κ, as in parent. Each index1 case may be either finite mean or index-one RV infinite mean with its truncated-mean norm. Let ℕ(x) be actual IDOS per site from parent:
 ℕ(x) ∼ C_{α,β}/n(x), C_{α,β}>0.

For a state (u_i,p_{i−1}) at site i, with p_{i−1}=(u_i−u_{i−1})/r_{i−1}, define next flux and displacement by
 p_i=p_{i−1}−x m_i u_i,   u_{i+1}=u_i+r_i p_i.
 Hence one-step determinant-one transfer matrix is
 B_i(x)=U(r_i)V_x(m_i),
 U(r)=[[1,r],[0,1]],   V_e(m)=[[1,0],[-e m,1]].
 Define the top per-lattice-site Lyapunov exponent by the standard iid random product limit
 γ(x)=lim_{k→∞} (1/k) log ||B_k(x)…B_1(x)||,
 also the limit of expectations by subadditive ergodic/Kingman theory with integrable log norm. It is deterministic; no exceptional coordinate-zero convention is needed. For standard bounded-coefficient Jacobi representatives below, it equals the usual spectral Lyapunov exponent by endpoint state conjugation.

If min(α,β)<1, the exact law is
 γ(x) ∼ π cot(πη) C_{α,β}/n(x),       x↓0,
 γ(x)/ℕ(x) → π cot(πη) >0.                         (1)
 Thus this positive-real-energy Lyapunov asymptotic holds even for atoms, singular disorder, arbitrary slowly varying factors at heavy or marginal indices, and arbitrary behavior of the positive mass or resistance law close to zero. It is not an assertion about pointwise spectral density or spectral type/localization of eigenfunctions in every model. It gives the exact top-transfer growth, often used as inverse localization length.

If α=β=1, we prove only n(x)γ(x)→0. In particular no claim about the source's separate finite-variance/intermediate/marginal next-order Lyapunov exponents.

## 3. Scaling the transfer products, and uniform integrability

Put D_n=diag(1,a_n), a deterministic similarity. Then
 D_n B_i(x) D_n^{-1} = U(r_i/a_n) V_{e_n}(m_i/b_n),       e_n=x a_n b_n.
 Consider any sequence n→∞ with e_n→e>0; in the final application n=n(x), e=1. The normalized r,m sums converge jointly to the independent stable or deterministic drift processes R,M of the parent. Define a continuum matrix process J_e(t) on physical length by the chronological products of resistance upper shears U(ΔR) and mass lower shears V_e(ΔM) at jumps, and their corresponding infinitesimal shear flows for deterministic drifts. Independence ensures the stable processes have no simultaneous jumps; drift is continuous. Both processes have finite total variation on compact intervals almost surely. This gives a well-defined determinant-one product: truncate jump sizes below ε first, retain continuous drift, and let ε↓0. The order of finitely many retained jumps and intervening drifts is unambiguous. The Cauchy estimate in the next paragraph proves existence.

For any finite chronological shear list with bounded parameter e and total sum of positive shear increments H, each factor norm ≤1+C increment≤exp(C increment) and product norm≤exp(CH). Replacing some factors by identity changes the product by at most C exp(CH) times the sum of deleted increments, by telescoping. Continuous deterministic flows satisfy the same bound by approximation. Thus on tight total variation sets, small removed increments are negligible if their total tends to zero. For α<1 stable normalization, the large-increment marked point process converges, and expected total of increments ≤ε a_n divided by a_n is O(ε^{1−α−o(1)}) uniformly in sufficiently large n (Karamata or Potter). Similarly for β<1. The corresponding limiting small jumps have expected total O(ε^{1−α}) or O(ε^{1−β}). This proves truncation convergence in probability uniformly as ε↓0. For one drift index1, the normalized cumulative process converges uniformly in probability to t (parent), and its largest single normalized increment tends to0 in probability. Between retained jumps of the other process, the drift-family shears commute, so their product is exactly a shear at their accumulated increment. At grid coincidences of one retained jump with drift increment, the negligible largest drift increment makes the within-cell order immaterial. Thus the finite-jump products plus intervening drift converge. If both indices<1, distinct retained jump times almost surely and the joint point process convergence ensures chronological products converge at every fixed endpoint without a fixed-time jump. With both indices1, divide [0,1] into k deterministic subintervals. On each subinterval, product differs from I plus the sum of its two generator increments by at most C H_interval² exp(C H_interval), by expanding the product and bounding all terms of degree≥2. Uniform convergence of both cumulative sums gives H_interval=O(1/k) in probability as n→∞ for fixed k. Telescope and then let k→∞; the limiting product is exp([[0,1],[-e,0]]). These arguments prove for all cases
 Law[∏_{i=n down to 1} U(r_i/a_n) V_{e_n}(m_i/b_n)] ⇒ Law[J_e(1)].
 The same proof with truncation defines J_e(t) for any fixed t; disjoint physical intervals give independent stationary matrix increments under chronological composition.

We also need logarithmic uniform integrability, not just weak convergence. Pick δ∈(0,min(α,β,1)). The bound
 n E[(1+C X/c_n)^δ−1] ≤ C′
 holds for each normalized r or m law, for e in any bounded compact range. Finite mean follows from concavity. For heavy or marginal law, split tail integral at normalized s=1: derivative bounded there, so small contribution ≤C n E[min(X,c_n)]/c_n, uniformly bounded by parent. Above 1, use derivative O(s^{δ−1}) and Potter bound nP(X>c_n s)≤C s^{-α_X+ε} with ε<α_X−δ, giving integrable tail. Thus the normalized n-block matrix G_n has uniformly bounded positive norm moment:
 E||G_n||^δ ≤ ∏_{i=1}^n E(1+C r_i/a_n)^δ E(1+C m_i/b_n)^δ ≤ C′′,
 by independence. All determinant-one matrices have ||G_n^{-1}||=||G_n|| in Euclidean operator norm. Hence log norm and absolute logarithmic cocycle are uniformly integrable. Fatou under weak convergence gives finite positive norm moment of the limiting block J_e(1). This step uses growing block lengths but does not require any finite original first or second moment.

## 4. Irreducibility and continuity of actual Lyapunov exponents

For e>0 and at least one index<1, the closed group generated by the support of J_e(1) is noncompact and strongly irreducible over R². Here is the support verification.

For a stable subordinator with index<1, path total can be arbitrarily small with positive probability: exclude all jumps above a sufficiently small threshold (finite Poisson count), and use Markov's inequality on the independent smaller-jump total whose mean tends to0. It also has positive probability of a single jump within any positive size interval and any specified interior time window, no other jumps above the threshold, and arbitrarily small remaining total, by independence and the positive Lévy density. Together with the telescoping estimate and independence of R,M, this implies that, when both are stable, the closed support of J_e(1) contains U(r) and V_e(m) for all positive r,m by taking limits of these events. Their powers are unbounded, and a nontrivial shear has just one fixed projective line, all other orbits infinite. The two shear families have different fixed lines, so no nonempty finite invariant set.

If R is unit drift and M stable, support contains U(1) and U(1)V_e(m) for any positive m, by taking one M jump near the initial endpoint and making remaining M total small. Hence the generated group contains U(1) and V_e(m). If M is unit drift and R stable, use V_e(1) and V_e(1)U(r), same conclusion. No irreducibility assertion for the double-drift case. Thus in heavy cases Furstenberg's theorem gives a unique stationary projective probability σ_e for the iid block law J_e(1), and positive block Lyapunov exponent
 g(e)=∫ log(||Gv||/||v||) dLaw[J_e(1)](G) dσ_e([v]) >0.
 This is a finite quantity by the norm moment bound.

At each microscopic x>0 in heavy cases at least one original family is nonconstant. Its one-step matrix law itself generates a noncompact strongly irreducible group: varying r at fixed m gives a nontrivial upper shear between two support matrices; varying m at fixed r gives a nontrivial lower shear via inverse product. If only one varies, its shear still forces any finite invariant projective set to be the unique fixed line, which a support matrix U(r)V_x(m) moves since r,m>0. Therefore microscopic Furstenberg stationary measure exists uniquely and formula holds. Conjugate this measure by D_n to obtain σ_n on normalized projective coordinates. It is stationary also for the normalized n-block law. The additive cocycle identity and stationarity give exactly
 n γ(x)=∫ log(||Gv||/||v||) dLaw[G_n](G) dσ_n([v]).
 Similarity does not change the per-site exponent for fixed n,x, and the block formula also follows by telescoping n steps. No need to prove block-law irreducibility independently.

Projective space is compact. Any subsequential σ_n weak limit is stationary under law[J_e(1)]: the group action is continuous, and weak convergence of the independent product of the matrix law and σ_n passes bounded continuous functions of the image. By uniqueness it equals σ_e. The cocycle is continuous on SL(2,R)×projective space and bounded in absolute value by log||G||, uniformly integrable by §3. Passing its expectation gives
 n γ(x_n) → g(e) whenever n→∞, x_n a_n b_n→e>0.            (2)
 This is a direct proof of the needed Lyapunov-continuity assertion using Furstenberg's classical formula, not an assumed small-noise perturbation expansion. It avoids taking a boundary value of an asymptotic analytic function.

If both effective indices=1 and e_n→1, the limiting normalized block is the rotation exp([[0,1],[-1,0]]) of norm1. Thus E log||G_n||→0 by §3 and weak convergence. Subadditivity gives 0≤nγ(x_n)≤E log||G_n||, proving the weaker double-drift conclusion. If both are nonrandom constants this is consistent with the exact band spectrum. No further order follows from the argument.

## 5. Homogeneity of the continuum Lyapunov constant

The stable/drift pair is exactly self-similar: (R(Lt),M(Lt)) law=(L^{1/α}R(t), L^{1/β}M(t)). To compare J_e(L) with J_{eL^κ}(1), use diagonal similarity C=diag(1,L^{1/α}). For upper shear C U(L^{1/α}r) C^{-1}=U(r); for lower shear C V_e(L^{1/β}m) C^{-1}=V_{eL^κ}(m). Thus
 C J_e(L) C^{-1} law=J_{eL^κ}(1)
 also for all drift components by approximating flows. The same relation holds for products of iid increments over arbitrarily many blocks of length L. The Lyapunov exponent per unit physical length is well-defined independently of taking unit or length-L iid blocks. To justify this without a continuous-time ergodic theorem, use unique stationary projective measure for unit increments, which is stationary for every length-t law: the matrix increment laws form a multiplicative convolution semigroup, hence these laws commute under convolution, and applying a length-t transition to the unique unit-block stationary measure gives another stationary measure for the unit law, so the same. The expectation of the logarithmic cocycle with this stationary measure is additive in lengths by independent increments and cocycle identity; it is locally bounded because expected log norm on bounded intervals is finite and bounded there by e.g. stationary nonnegative ∑log(1+increment) over larger interval plus drift. The additive function is therefore linear in length. For length-L law strong irreducibility follows by the same support proof with unit drift amount replaced by L. Its Lyapunov exponent equals that cocycle mean. Hence length-L exponent = Lg(e). Similarity/law relation gives
 g(e L^κ)= L g(e),
 or g(e)=e^η g(1).
 Alternatively this homogeneity follows by applying (2) at scales n(x) and n(cx) with their known RV ratios, avoiding any semigroup formalism. In particular (2) applied with n=n(x) yields pointwise and locally uniform over c∈(0,∞) convergence
 n(x) γ(cx) → c^η g(1).                                    (3)
 Uniformity on each compact follows from the sequential version of (2) and continuity of c^η. This already gives the exact positive-real-energy Lyapunov law with positive implicit constant g(1) for every law in the heavy classes. The remaining step identifies that universal constant in terms of C_{α,β}.

## 6. Identify the universal constant using bounded-coefficient representatives

The preceding limit constant depends ONLY on α,β and the fixed stable quantile normalizations, not on any other features of r,m. The same is true of parent C_{α,β}. To use the classical Jacobi Thouless identity we may therefore choose **one representative law for each effective pair**: pure Pareto P(X>t)=t^{-α_X} for t≥1 when α_X<1, and deterministic X=1 for α_X=1. This choice has both r,m≥1 and finite absolute logarithmic moments. It realizes exactly the same limiting stable/drift block law and same generalized string intensity as any pair of the stated classes, including the original index-one infinite mean cases. Thus no logarithmic inverse-moment assumptions on the original arbitrary near-zero laws will be needed.

For these representatives the mass-conjugated stiffness is a bounded ergodic Jacobi operator with diagonal (r_{i−1}^{−1}+r_i^{-1})/m_i and offdiagonal −a_i^J where a_i^J=r_i^{-1}/√(m_i m_{i+1})>0; a harmless alternating sign conjugation changes offdiagonal to positive. The coefficients are bounded and E|log a_i^J|<∞ (r,m≥1 Pareto logs integrable). The standard Jacobi transfer top exponent equals the flux transfer γ(x): coordinate change from (u_i,p_{i−1}) to (√m_i u_i,√m_{i−1}u_{i−1}) is matrix
 C_i=[[√m_i,0],[√m_{i−1},−√m_{i−1}r_{i−1}]],
 with integrable log-plus norm and inverse norm. The endpoint conjugation has sublinear log size almost surely by stationarity and Borel–Cantelli under these log moments. Thus products' top exponent unchanged. If using determinant-normalized Jacobi transfer, endpoint scalar ratios similarly contribute zero since the log offdiagonals integrable. IDOS is unchanged by mass conjugation or alternating signs, and agrees with parent finite-volume definition.

Classical ergodic Jacobi Thouless formula (Thouless1972, source Eq14; standard bounded Jacobi theorem with E|log a_i^J|<∞) gives for negative spectral parameter z<0 outside the nonnegative spectrum, and for Lebesgue-almost every real positive z,
 γ(z)=∫ log|y−z| dℕ(y)−E log a_i^J,
 where the flux definition extends to negative z using the same formula for transfer matrices. Only the almost-everywhere positive-axis version is needed. We first remove the constant at zero without assuming pointwise boundary regularity: B_i(0)=U(r_i), product U(Σ r_i), and γ(0)=0 by integrable log tails (expectation of log total grows sublinearly: ≤log n+max log^+ r_i, with expected maximum divided by n→0 by tail truncation). For fixed k, E log||B_k(z)…B_1(z)|| is continuous as z→0 by dominated convergence using bound Σ log(1+C r_i)+Σ log(1+C m_i) on compact z intervals. Subadditive infimum over k gives limsup_{h↓0}γ(−h)≤γ(0)=0; determinant1 gives lower 0. The parent IDOS asymptotic ensures ∫|log y| near zero finite; bounded operator gives bounded spectral support. Thus passing h↓0 in the negative-axis formula implies ∫log y dℕ(y)−Elog a_i^J=0. Consequently for a.e. positive z,
 γ(z)=∫ log|1−z/y| dℕ(y).                              (4)
 We deliberately use this identity only for bounded-coefficient representative laws; universality transports the conclusion below to every stated law.

## 7. Integrate on a moving real-axis band, then compute the exact ratio

A pointwise Tauberian extrapolation of (4) would be unjustified: the kernel has a moving logarithmic singularity at y=z, and regular variation of the integrated distribution alone does not guarantee control. Instead use the already proved actual pointwise and uniform Lyapunov convergence (3) and average over c∈[1,2]. Let x↓0 and use the representative IDOS ℕ. By (3) and parent,
 [∫_1² γ(cx) dc]/ℕ(x) → [g(1)/C_{α,β}] ∫_1² c^η dc.      (5)

On the other hand integrate (4) over c and set t=y/x:
 [∫_1² γ(cx)dc]/ℕ(x)=∫ G(t) dℕ(xt)/ℕ(x),
 G(t)=∫_1² log|1−c/t|dc.
 This Fubini step is valid absolutely: for t in compact subsets of (0,∞), the integral of |log|1−c/t|| in c is uniformly bounded because the interval endpoint singularities are integrable, while near0 it is O(1+|log t|) and at infinity O(1/t). Integrability near y=0 for each x follows from parent IDOS RV. The averaged kernel G is continuous on (0,∞), since ∫_1² log|t−c|dc is continuous, even at t=1,2. It has the stated small/large bounds. Vague regular-variation measure convergence dℕ(xt)/ℕ(x)⇒η t^{η−1}dt locally on (0,∞). Uniform integrability at 0 follows by dyadic decomposition, Potter bound ℕ(xt)/ℕ(x)≤C t^{η−ε} for t≤1, and logarithmic bound. At infinity t≥1, t until x_0/x use Potter exponent η+ε<1 and O(1/t) dyadic bound; beyond x_0/x the integral is ≤C x/ℕ(x)→0 using finite mass of the IDOS. Therefore
 [∫_1² γ(cx)dc]/ℕ(x) → ∫_0^∞ G(t) η t^{η−1}dt.
 Another absolutely justified Fubini interchange gives
 ∫_0^∞ G(t) η t^{η−1}dt
  = ∫_1² c^η dc · ∫_0^∞ η u^{η−1} log|1−1/u|du.
 For 0<η<1 the inner integral equals π cot(πη): integrate by parts on (0,1−ε) and (1+ε,∞), the endpoint terms at0 and ∞ vanish and the two singular-boundary terms cancel up to O(ε|log ε|). The remaining integral is
 PV ∫_0^∞ u^{η−1}/(1−u)du=π cot(πη),
 the standard beta-function principal value identity (or split at1, substitute u↦1/u above1, expand 1/(1−u), and use the digamma reflection formula).
 Comparing with (5) identifies g(1)=π cot(πη) C_{α,β}. Since min(α,β)<1 gives 0<η<1/2, coefficient strictly positive, consistent with Furstenberg. Universality from §§3–5 and parent transfers this value to every original law in the heavy classes, proving (1) including arbitrary behavior near zero. This is a real-axis argument; it never takes the analytic continuation of a small-negative-parameter asymptotic.

## 8. Correct final scope

The exact result recovers the heavy exponent and cotangent relation predicted by the source but uses the actual continuum-string coefficient from the parent, not the source's approximate proposed prefactor. It does not prove that prefactor correct, or derive a pointwise density of states by differentiation. When both effective indices=1 the leading scaled Lyapunov tends to zero; the finer critical and intermediate finite-mean asymptotics remain open in this analysis. The mathematical Lyapunov law describes norm growth of transfer products and does not by itself establish physical localization of all eigenfunctions or any transport/conductivity/device result. No public implementation or outreach.


[Prior coefficient editorial](Prior-One-Heavy-Constant.md) · [Geometry audit](Audit-Geometry.md) · [Hypercube audit](Audit-Hypercube.md).
