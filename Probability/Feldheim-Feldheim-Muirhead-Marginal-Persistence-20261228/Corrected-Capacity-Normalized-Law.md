# Theorem: complete marginal log-envelope persistence theorem and all spectral-profile cluster constants

Date: 2026-12-28 research packet. Internally independently audited theorem; external priority provisional.

## 1. Relation to exact source and prior packets

Naomi Feldheim, Ohad Feldheim and Stephen Muirhead, arXiv2605.20587v1, https://arxiv.org/abs/2605.20587 / https://arxiv.org/html/2605.20587v1, Sect 1.6.4 Question 3, Eq (1.22), asks marginal logarithmic singularity persistence with fixed coefficient c'. Their Theorems 1–2 and Sect 1.6.3 handle the regular subcritical alpha<d case (prior); their source explicitly leaves marginal asymptotics open. Earlier Dembo–Mukherjee arXiv1508.06659 gives order under positive correlations, not exact marginal capacity-normalized constants in this class.

Two earlier exact packets from this program:
* Feldheim-Feldheim-Muirhead-Marginal-SpectralSingularity-Question3-Exact-AllDimensions-LogLog-Persistence-Capacity-AllMovingLevels-SpectralDensity-Companion-20261228.md (positive uniform pointwise isotropic log singularity).
* Feldheim-Feldheim-Muirhead-Marginal-Question3-RadialMassOnly-Exact-Oscillating-Anisotropic-SmoothDensity-Counterexample-Capacity-and-Persistence-Subsequences-Review-20261228.md (literal radial-mass-only counterexample, exact anisotropic annuli and pointwise subsequential profiles).

The present theorem gives a complete corrected capacity-normalized asymptotic for every two-sided logarithmic density envelope, without assuming any unique profile, isotropy, pointwise scaling convergence, covariance positivity, or even a radial mass limit. It also completely characterizes the cluster set of absolute normalized constants via weak-* local spectral profiles. This unifies the two earlier packets; d=1 (and all radial densities) with the source radial mass limit is affirmative under these density-envelope/regularity assumptions. A separate agent explores envelope-free d=1; no claim on that broader regime here. Current exact-ID repository and ordinary prior queries for 2605.20587 Q3, marginal singularity and weak-profile capacity were negative outside source; specialist indexed searches provisionally negative, direct specialist coverage may be incomplete.

## 2. Theorem

Use source Fourier hat g(z)=integral exp(-2pi i z·x)g(x) dx. Centered continuous stationary real Gaussian field X on R^d, d>=1, symmetric absolutely continuous spectral density rho, total variance m>0. Let beta>0. Assume:

(H1) For constants 0<l<=u<infty and r0 in (0,1), l(log(1/|xi|))^beta <=rho(xi)<=u(log(1/|xi|))^beta a.e. on 0<|xi|<r0. Rho essentially bounded outside each fixed origin neighborhood.

(H2) Arbitrarily near-full-mass smooth minorants: for each eta>0, some even nonnegative smooth compactly supported g<=rho a.e., integral g>=m-eta. Automatic for rho continuous away from zero (approximate from below on compact sets avoiding zero; no differentiability needed). No sign assumption on covariance.

Let D be bounded compact, closure of its interior, with positive volume and null boundary. Capacity C_T defined as inverse minimal spectral energy over probabilities on TD, equivalently minimal squared Cameron–Martin norm of a function majorizing 1 there (source Prop A.1). For p_T(b)=P(X>=u_T everywhere on TD), with u_T/sqrt(loglog T)->b finite, define t_T=T^d/(log T)^beta and S_T=t_T loglog T. Then

(-log p_T(b))/(C_T loglog T) -> (b+sqrt(2m beta))_+² /2.        (2.1)

No limit of C_T/t_T assumed. For every sequence T_j→infty, select a subsubsequence (always exists) with

a_{T_j}(z)=rho(z/T_j)/(log T_j)^beta -> a(z)

weak-* locally on all closed annuli 0<r<=|z|<=R<infty, where l<=a<=u a.e., symmetric. Let
e_a(D)= inf_{nu∈P(D)} ∫ a(z)|hat nu(z)|² dz.

Then along that subsequence

C_T/t_T ->1/e_a(D),
(-log p_T(b))/S_T -> (b+sqrt(2m beta))_+²/(2e_a(D)).        (2.2)

Every such local weak-* limit contributes its exact constants; conversely every subsequential limiting value of either ratio in (2.2) comes from such a profile. Thus full cluster sets characterized (jointly). All e_a(D) between l/V and u/V, V=volume D. In particular if rho is radial and source radial mass normalization mu(B(delta))~M delta^d(log1/delta)^beta holds for M>0, then every weak-* profile is the constant A=M/|B_d|, hence C_T~V/A·t_T and zero-level -log p_T~m beta V/A·S_T. For d=1 radial symmetry automatic for real spectral density (even). More generally any unique angular profile gives a fixed constant regardless of pointwise behavior.

Same theorem for lattice field on Z^d with torus density, masks TD∩Z^d, smooth torus minorants and other identical near-origin assumptions; no continuity assumption beyond field at each lattice point. No result on all densities with radial-mass-only assumptions, nor finer scale when b+sqrt(2m beta)<=0.

## 3. Weak-* extraction and local energy limits

For T sufficiently large, all z satisfy
0<=a_T(z)<=C [1+log_+(1/|z|)]^beta,                (3.1)
by (H1) for |z|<r0 T and boundedness otherwise, and a_T is bounded below by l(1-o(1)) on any fixed annulus. Apply Banach–Alaoglu sequential weak-* compactness on each of countably many expanding closed annuli (predual L¹ separable), diagonal. Since lower and upper ratios log(T/|z|)/log T→1 uniformly on annuli, any profile a has l<=a<=u. Symmetry retained. The envelope in (3.1) integrable in a neighborhood of zero, bounded outside it.

For fixed probability L² density f compactly supported, along such a subsequence
∫ a_T(z)|hat f(z)|² dz -> E_a(f).
Indeed inner ball integral uniformly small as radius→0 by bounded Fourier and log envelope; large |z| tail uniformly small by Plancherel and bounded envelope; in between weak-* tests |hat f|²∈L¹. Same holds for f_T→f in L¹ and L² with all masses one: inner ball bounded Fourier, outer region uniform bound and L² control of difference, or direct Cauchy estimate outside unit ball.

If nu_T compactly supported probability measures with nu_T weak→nu, then hat nu_T→hat nu uniformly on compact z (pointwise plus equicontinuity from bounded support). Thus for each closed annulus energies restricted there converge by weak-* and uniform Fourier difference. Positivity gives
liminf ∫ a_T|hat nu_T|² >= ∫ a|hat nu|²
by expanding annuli. This handles singular weak limits without assuming pointwise a_T convergence.

Finite E_a forces L² density because a>=l>0 and distributional Plancherel. Weak compactness and Fatou give minimizing probability; e_a(D)>=l/V, uniform density yields <=u/V. Every admissible L² density on D approximable by nonnegative smooth compact interior probability in L² and L¹: trim a vanishing neighborhood of boundary (null boundary), normalize, then convolve by small mollifier; smooth support stays interior. Thus minimizing energies approximable. Rescaling probability on TD gives exactly spectral energy t_T^-1∫a_T|hat nu|². Apply preceding liminf to rescaled near-minimizers; fixed smooth test densities give matching limsup. Proves first formula in (2.2). Also if D enlarged by a shrinking outer neighborhood (or ball radius multiplier 1+o(1)), weak compactness still gives same lower energy bound and fixed interior test same upper; thus capacity regular growth of source (1.5) follows for balls even without radial mass assumption. In lattice case scaled transform domain extends to T times torus, set a_T zero outside fundamental scaled torus. Local convergence/liminf unchanged; upper bound may use sparse lattice quadrature in section 4, which attains E_a(f)+o(1).

## 4. Upper probability estimate uniformly over weak-* profiles

Fix smooth probability f supported inside D, exponent c>0 with cd<beta. Divide TD interior into cells of sidelength L=(log T)^c, use those lying entirely inside, number ~V T^d/L^d. Set w_i to mass of T^-d f(x/T) in each cell. For large T sum exactly one; w_max=O(L^d/T^d). Pick independent uniform random sample in each inner cube obtained by omitting collar sqrt L. Points separated by >=2sqrt L. Weighted expected sample measure, after scaling to D, has density f_T→f in L² and L¹: full-cell average converges by uniform continuity, collar fraction vanishes, multiplicative normalization inner/full volumes→1. Its energy by section 3 is (E_a(f)+o(1))/t_T. Independence gives expected weighted empirical spectral energy at most expected-measure energy plus m sum w_i²<=m w_max=o(1/t_T) (identity E|sum w_i e^{i phase_i}|²=|E sum|²+sum w_i² Var of unit phases). Select deterministic points with energy <=(E_a(f)+o(1))/t_T; no dependence on Gaussian field. For lattice fields equal-size integer cells/collars and sample uniform integer points; to apply section 3 to expected measure replace each scaled lattice atom by uniform scaled lattice cell. This continuous histogram converges in L²/L¹ to f. On scaled torus [-T/2,T/2]^d its transform equals discrete measure transform times product sinc(pi z_j/T), bounded away from zero by (2/pi)^d, tending to 1 locally uniformly. Thus low frequency weak-* limit unchanged and high frequency tail bounded by continuous histogram Plancherel tail as before. Therefore same energy estimate and discrete capacity test.

Fix eta∈(0,m), minorant of mass>=m-eta/2. Its covariance Schwartz (or Fourier coefficients rapidly decaying on lattice); row sums off diagonal o(1) uniformly in number and locations by packing s-separated points in annuli of width s=2sqrt L and summing C(j+1)^d(1+js)^-N, N>d+1. Gershgorin and PSD residual spectral covariance give exact covariance Sigma >=(m-eta)I at chosen points. Split X_i=Y_i+sqrt(m-eta)Z_i, with Y Gaussian independent of iid standard Z_i. Weighted barY=sum w_iY_i has variance at most (E_a(f)+o(1))/t_T. Conditional on Y the probability of sampled persistence is product Phi_i; logPhi<=0 and concave give
sum logPhi_i <= (1/w_max)sum w_i logPhi_i <= (1/w_max)logPhi((barY-u_T)/sqrt(m-eta)).
For 0<r<sqrt(2(m-eta)(beta-cd)), split event at barY=u_T+r sqrt(loglog T). Below split conditional bound exp(-w_max^-1[1-Phi(r sqrt(loglog T)/sqrt(m-eta))]) decays superexponentially on scale S_T by Mills bounds. Above split Gaussian tail exponent at least ((b+r)_+²/(2E_a(f))+o(1))S_T, trivial when threshold not positive. Therefore along selected spectral subsequence
liminf (-log p_T)/S_T >= (b+sqrt(2m beta))_+²/(2e_a(D))
by letting eta,c down to zero, r to sqrt(2m beta), smooth f approach optimum. No covariance positivity assumption.

## 5. Matching lower probability estimate: weak-* RKHS recovery (new mechanism)

The multiplier a is bounded above/below. For enlarged compact outer neighborhood D_delta={dist(x,D)<=delta}, define e_a(D_delta). As delta↓0, e_a(D_delta)↑e_a(D) by weak compactness and Fatou. Let f_delta be its energy-minimizing probability density; operator A_a on L² with real Fourier multiplier a. Directional variation toward any nonnegative L² probability v on D_delta gives ∫ v A_a f_delta>=e_a(D_delta), hence A_a f_delta>=e_a(D_delta) a.e. on D_delta by tests on subsets. Set h=A_a f_delta/e_a(D_delta). Then h>=1 a.e. on D_delta, and quadratic norm ∫|\hat h|²/a=1/e_a(D_delta). Convolve with nonnegative smooth probability mollifier supported in B(delta/2); gives continuous h_moll>=1 pointwise on D, does not increase norm, and hat h_moll∈L¹ by Cauchy–Schwarz. Smooth compact frequency truncation converges uniformly (Fourier L¹) and in norm, then approximate compact-support Fourier L² by compact smooth Hermitian functions in L² and L¹ to retain both. Divide by 1-minus uniform approximation error (and multiply by 1+small margin) to obtain real bandlimited Schwartz psi>=1+gamma on D for gamma>0 with energy ∫|\hat psi|²/a arbitrarily close above 1/e_a(D) as gamma,delta, approximation tolerances↓0.

Crucial step: weak-* convergence of a_T does NOT justify replacing 1/a_T with 1/a. Instead put g(z)=hat psi(z)/a(z), real-Hermitian bounded measurable, compact support. Define
v_T(x)=∫ exp(2pi i z·x) a_T(z)g(z) dz.
Then v_T→psi uniformly on D. For each x convergence follows weak-* on closed annuli using L¹ test exp(...)g plus negligible tiny origin ball (g bounded and (3.1) integrable). Uniform follows Lipschitz bound uniform in T on x, since spectral support bounded and ∫|a_T g| uniformly bounded; finite net on compact D. Thus v_T>=1 on D eventually. Actual physical-space shift V_T(x)=v_T(x/T) has Fourier density T^d a_T(T xi)g(T xi). Its representation in RKHS of X uses multiplier T^d/(log T)^beta·g(T xi), so

||V_T||_H² <= t_T ∫ a_T(z)|g(z)|² dz
            = t_T[ ∫|\hat psi(z)|²/a(z) dz + o(1)].

The last integral convergence is weak-* on annuli and uniform origin error by bounded g. This exact construction remains valid when rho vanishes outside the log neighborhood and requires no inversion of oscillating a_T. On lattice sample V_T at integer coordinates; since its defining Fourier support is compact in B(R/T), no aliasing for T large, and same torus RKHS representation and norm. No claimed convergence of reciprocal densities.

Set ell=(b+sqrt(2m beta)+2epsilon)_+, shift ell sqrt(loglog T) V_T. On TD shift >=ell sqrt(loglog T). With probability exp(-o(S_T)), |X| is strictly less than (sqrt(2m beta)+epsilon/2)sqrt(loglog T) everywhere on TD: O(T^d) unit cubes, finite local sup expectation by Fernique, Borell–TIS variance m gives each failure (log T)^(-beta-delta+o(1)), delta>0; Gaussian correlation inequality for symmetric convex bounded-absolute-value events gives product lower bound (finite dense sampling then closed-event limit at slightly lower threshold). Lattice use single sites. Therefore shift of that event gives persistence above u_T eventually, including ell=0. By Cameron–Martin shift identity, probability of shifted event A has lower bound (P(A)/2) exp(-||h||²/2-r_T), r_T=sqrt(2||h||²[-log P(A)+log2])=o(S_T) for h=ell sqrt(loglog T)V_T whose norm squared=O(S_T). This follows by excluding linear Gaussian functional tail, and h=0 trivial. Let epsilon and majorant errors→0; limsup normalized exponent <=(b+sqrt(2m beta))_+²/(2e_a(D)). Combined with section 4 proves second formula in (2.2).

## 6. Full sequence and radial mass corollary

For every T sequence there is weak-* subsubsequence; both ratios in (2.2) converge there and 1/e_a(D) is uniformly positive finite. Thus quotient gives full (2.1) by contradiction/subsequence principle. Same reasoning proves the exact joint cluster set. If spectral density radial and mu(B(delta))~M delta^d(log1/delta)^beta, then every weak-* profile radial and satisfies ∫_{B(r)} a(z) dz=M r^d for every r>0: rescaled mass convergence directly from radial source formula and slow variation; weak-* on annuli and uniformly negligible origin by (3.1) justifies passage to ball integral. Radiality plus this identity forces a(z)=M/|B_d| a.e. Hence exact fixed coefficient from (2.2). For d=1 this radiality is evenness of real-field spectral density. Without radiality the earlier explicit annular counterexample fits (H1),(H2) and has distinct cluster e_a, while still satisfying (2.1). This is the corrected general statement for this broad envelope class; arbitrary radial-mass-only condition without the envelope and minorants is not resolved.

No claim of experimental validation, physical device, or source authors' agreement. Two independent mathematical and source audits passed.
