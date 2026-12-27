# Exact stationary discretization error for the discontinuous sign-drift SDE: all-step Wasserstein law and first-order weak bias

Candidate, independent mathematical and priority audit required. Pure stochastic numerical-analysis theorem, not a physical simulation or application guarantee.

## 1. Source and prior

Maria Simonsen, John Leth, Henrik Schiøler, Horia Cornean, A Simple Stochastic Differential Equation with Discontinuous Drift, EPTCS124 (2013)109–123 DOI10.4204/EPTCS.124.11, arXiv1308.5339, direct https://arxiv.org/pdf/1308.5339, Eq1 dX=−k sign(X)dt+dB, k>0, §2 Euler–Maruyama density recursion, §2.5 stationary state and explicit convergence conjecture, §3 stationary Fokker–Planck Laplace density. They numerically compare recursive and continuous densities and leave rigorous stationary convergence open in that paper. Here prove existence/uniqueness, exact all-step Wasserstein-1 error kh/2, order √h total-variation convergence, local boundary layer density and first-order weak expansion for all smooth moderate-growth tests (all polynomial moments), not just qualitative convergence. The source also discusses zero-crossing existence; we do not claim novelty for that classical bounded drift SDE.

Prior: same authors, A Convergence Result for the Euler-Maruyama Method for a Simple Stochastic Differential Equation with Discontinuous Drift (2014 American Control Conference, pp. 5180–5185, DOI 10.1109/ACC.2014.6859208), direct author institutional abstract https://vbn.aau.dk/en/publications/a-convergence-result-for-the-euler-maruyama-method-for-a-simple-s/, establishes strong finite-time approximation; not claimed new. Peng Chen and Yongqiang Suo, Numerical approximation of invariant measures: A general framework and its application to discontinuous-drift SDEs, JMAA565(2)130964 DOI10.1016/j.jmaa.2026.130964, direct publisher https://www.sciencedirect.com/science/article/pii/S0022247X26005767 gives general Wasserstein-1 bounds for discontinuous drift and transformed EM; direct abstract checked, no claim that basic invariant-measure convergence is new relative to modern literature. Various ULA nonsmooth/Laplace target results and classical reflected Brownian transitions are prior methods. Current exact title/ID and Euler dry-friction/Laplace invariant bias searches found those general and finite-time results, not matching exact all-h stochastic ordering/W1 or first-order weak signed measure. Live math repo exact 1308.5339 query zero before work. Full specialty archive coverage not certified, no first novelty guarantee. Distinct contribution explicit sharp all-step law and complete first-order bias in exact source model.

## 2. Statement

Consider source Euler chain with Gaussian increments

 X_{n+1}=X_n−kh sign(X_n)+sqrt(h)Z_{n+1},    Z iid N(0,1),

for every h>0, k>0. Convention sign0 immaterial to invariant law since one-step transition has density. Let μ_h stationary law on R, and μ(dx)=k exp(−2k|x|) dx continuous SDE stationary Laplace law. Let ν_h be law of |X| under μ_h, ν exponential of rate 2k.

Then:
1. For every h>0 chain has unique invariant law, symmetric with smooth positive density, exponentially integrable for any exponent <2k. Moreover ν_h stochastically dominates ν. Exact first absolute moment and Wasserstein error:

   E_{μ_h}|X|=1/(2k)+kh/2;     W1(ν_h,ν)=W1(μ_h,μ)=kh/2.       (2.1)

2. Total variation ||μ_h−μ||_TV=O_k(sqrt h) as h↓0 (also absolute laws). This bound is not claimed sharp.
3. Boundary scale: let δ=k sqrt h, Y=|X|/sqrt h at stationarity, density f_δ on [0,∞). Then as δ↓0,

   δ^−1 f_δ(y)→2 uniformly on every compact y≥0.

   Thus physical absolute density at x=sqrt h y tends 2k on this scale. For O=(δ−Y−Z)_+ with independent standard Gaussian Z, every r>0 satisfies

   E O^r/δ → 2 E [(-Z)_+^(r+1)]/(r+1).

4. For α in any compact subset of (−2k,∞), stationary Laplace/mgf expansion uniformly:

   E_{ν_h} e^(−α x)= [2k/(2k+α)] [1−(kα/2)h+o(h)].       (2.2)

   More generally the positive finite measures

   (P_{ν_h}(x'>x)−P_ν(x'>x)) dx/h

   converge weakly to (k/2)ν(dx), with convergence against continuous functions of at most e^{a x} growth for each a<2k. Hence for every C¹ test g on [0,∞) with |g'|≤C e^{a x}, a<2k,

   [E_{ν_h}g−E_ν g]/h → (k/2) E_ν g'
                         = k²[E_ν g−g(0)].                (2.3)

   This equals the first-order weak effect of shifting an Exp(2k) variable by kh/2, not an exact shifted-exponential stationary law. In particular all positive integer absolute moments have expansion r!/(2k)^r + (kh/2)·r!/(2k)^{r−1}+o(h), and signed odd moments zero. Signed smooth tests use the evenized function g(x)=(φ(x)+φ(−x))/2. No all bounded test rate h, full second-order expansion, or exact TV constant claimed.

## 3. Stationarity and exact mean

For X, positive continuous Gaussian transition density in destination (measurable in source) makes chain irreducible relative to Lebesgue and aperiodic. Absolute chain is Markov with kernel Y'=|Y−δ+Z|, since Gaussian symmetric and sign(X)=±1 for X≠0. At zero, original sign0=0 can produce slightly different one-step law from the absolute formula, but every law has no atom there after one step and invariant law has none; for arguments starting at deterministic zero simply use absolute chain formula as its continuous extension, which has same invariant law. Absolute kernel smooth everywhere, positive, compact sets small via uniform Gaussian lower bound. Original X compact sets also small despite drift jump, since centers range bounded. For fixed δ>0, use V(y)=e^{s y}, s∈(0,2δ). The inequality e^{s|w|}≤e^{s w}+e^{−s w} gives

 E V(Y') ≤ e^{s y} e^{−sδ+s²/2}+ e^{−s y}e^{sδ+s²/2}.

First coefficient <1, second negligible relative to V(y) for large y, so geometric Foster drift outside compact. Standard irreducible small-set Foster theorem yields unique invariant probability, convergence (in particular weak from fixed initial state), and finite V moment. Same directly on X by |X| and compact minorization (zero convention harmless). Symmetry of X kernel under reflection and uniqueness imply invariant symmetric; its absolute law is the unique stationary Y law after scaling. One Gaussian convolution yields smooth strictly positive density (Gaussian all derivatives bounded, differentiate finite measure convolution). Arbitrary h positive, corresponding s physical exponent <2k. 

Under stationarity of Y, squaring removes absolute sign:

 E Y² = E(Y−δ+Z)² = E Y²−2δ E Y+δ²+1.

Hence E Y=(1+δ²)/(2δ), rescale by sqrt h to obtain exact mean 1/(2k)+kh/2. Also Y'=Y−δ+Z+2O, O=(δ−Y−Z)_+, so first moment stationarity gives E O=δ/2. These are exact identities at every positive h, not expansions.

## 4. Exact stochastic domination and W1

The absolute value of continuous source SDE is reflected Brownian motion with drift −k, diffusion coefficient1, via Tanaka formula (bounded drift implies well-defined process; no novel existence claim). Its invariant law on [0,∞) is Exp(2k), equivalently source Fokker–Planck. Let R_h^y denote the reflected transition from y≥0. Standard Skorokhod reflection representation for W_t=B_t−kt gives

 R_h^y=y+W_h−min(0, inf_{0≤s≤h}(y+W_s)).

Reverse Brownian increments on the interval; the joint reversed path and final value has same law, obtaining

 R_h^y =_d max(y+W_h, max_{0≤s≤h} W_s).

For z≥0, split tail according to y+W_h>z and its complement (the latter has W_h≤z−y≤z). Reflection principle with drift −k gives for b≤z,

 P(max W_s>z, W_h≤b)=e^−2kz P(B_h+kh ≥ 2z−b).

For clarity, apply ordinary Brownian reflection to terminal x≤b, weight by drift likelihood exp(−kx−k²h/2); reflected terminal x'=2z−x gets factor e^−2kz times positive-drift Brownian likelihood. Integrate. Thus

 P(R_h^y>z)=P(y+B_h−kh>z)+e^−2kz Φ((kh−y−z)/sqrt h),

where Φ standard Gaussian CDF. The absolute EM step |y−kh+B_h| has tail

 P(|y−kh+B_h|>z)=P(y+B_h−kh>z)+Φ((kh−y−z)/sqrt h),

so it stochastically dominates R_h^y at every y,z≥0, every h>0. This includes absolute-chain extension at y=0; stationary zero atom absent.

Continuous reflected kernel is monotone in y by pathwise Skorokhod formula or max representation. Hence if two variables A≥_st B, the EM one-step law from A dominates continuous sampled one-step law from B: first use EM transition≥continuous transition for same A, then monotonicity of latter. No EM monotonicity assumed (indeed it can fail near0). Start absolute EM in its invariant ν_h and reflected continuous process with same distribution. Inductively ν_h dominates the reflected process at each integer h step, hence its limiting Exp(2k) law. Continuous convergence follows standard reflected Brownian ergodicity or max representation: W_t→−∞ a.s. while sup W up to t↑finite Exp(2k) maximum, so distribution →Exp independently of finite initial y. Thus absolute stochastic order proven.

For real nonnegative probability laws finite first moments and stochastic dominance, monotone quantile coupling has nonnegative difference and exact W1 difference of means (also lower via Lipschitz identity). Thus W1(ν_h,ν)=kh/2. Signed symmetric laws can be coupled using same independent fair sign and monotone absolute quantile coupling giving cost kh/2; |x| is 1-Lipschitz and gives matching lower bound. This proves exact signed W1 for every h>0.

TV upper: EM absolute kernel is pushforward of N(y−kh,h) under absolute value, thus TV difference between starts y,y' ≤C |y−y'|/sqrt h by Gaussian shift derivative bound. Taking optimal W1 coupling gives ||ν_h P_EM−ν P_EM||_TV≤Ckh/sqrt h. For fixed y, difference of EM and RBM tails is d_y(z)=(1−e^−2kz) Φ((kh−y−z)/sqrt h). Both densities on z>0, so TV≤(1/2)∫|d_y'|. Differentiate and use 1−e^−2kz≤2kz; both derivative term integrals ≤2k∫_0∞ Φ((kh−y−z)/sqrt h) dz (the second by integration by parts). This is O_k(sqrt h) uniformly y≥0 for h small. Since ν P_R=ν and ν_h P_EM=ν_h, triangle inequality proves O(sqrt h). Symmetric lifted laws have same TV distance as absolute laws by sign coupling/explicit densities. No optimal TV exponent asserted.

## 5. Uniform local mass and boundary layer

Work normalized Y stationary and 0<δ≤1. Let W=Y−δ+Z. For each a≥0 consider convex kink f_a(y)=(y−a)_+ on R. Since Y' = |W|,

 f_a(|W|)=f_a(W)+(-W−a)_+.

Set R_a=f_a(W)−f_a(Y)−1_{Y>a}(Z−δ)≥0 by convexity (at Y=a choose subgradient0). First-moment finite stationarity gives exactly

 δ P(Y>a)=E R_a + E(-W−a)_+ ≥ E R_a.

If |Y−a|≤1 and Y>a, then R_a=(a−W)_+≥1 on Z≤−2. If |Y−a|≤1 and Y≤a, then R_a=(W−a)_+≥1 on Z≥3 (δ≤1). Thus conditional E R_a≥c>0 uniformly in such Y, a,δ, with c=min(P(Z≤−2),P(Z≥3)). Consequently

 P(|Y−a|≤1) ≤ δ/c,       every a≥0.                    (5.1)

Uniform all-localization mass, not just a fixed interval, is key to taking the boundary limit.

Invariant density on x≥0 has exact kernel representation

 f_δ(x)=∫_0∞ [φ(x−y+δ)+φ(x+y−δ)] f_δ(y)dy,

φ standard Gaussian density. RHS can be extended evenly to all real x. From (5.1), partition y≥0 into unit intervals; each mass O(δ), and sums of sup absolute Gaussian derivatives over translates of unit intervals bounded uniformly in x and 0<δ≤1 (Gaussian derivative polynomial times Gaussian decay, summing by distance to x). Hence δ^−1 f_δ and each fixed-order derivative bounded uniformly on R. In particular locally equicontinuous. For any sequence δ↓0 choose locally uniform convergent subsequence via Arzelà–Ascoli and diagonal extraction, limiting bounded continuous nonnegative even extension h0. In the stationary equation pass δ→0 for each fixed x using global uniform bound and integrable Gaussian envelope for y≥0; get

 h0(x)=∫_0∞ [φ(x−y)+φ(x+y)] h0(y)dy,
 equivalently h0=φ*h0 on R by even extension.

Iterating h0=φ_{sqrt n}*h0 implies for any x,x', |h0(x)−h0(x')|≤||h0||∞ |x−x'| ||φ_{sqrt n}'||_1=O(n^-1/2)|x−x'|, so h0 constant. To identify it, exact E O=δ/2 and Gaussian tails allow DCT:

 1/2=lim δ^−1 ∫_0∞ f_δ(y) E(δ−y−Z)_+ dy
     =h0 ∫_0∞ E(-y−Z)_+ dy
     =h0 E[(-Z)_+²]/2=h0/4.

Here uniform fδ/δ bounded, E(1−y−Z)_+ integrable over y≥0. Hence h0=2. Every subsequence has further subsequence same limit, yields full locally uniform convergence. Similarly for r>0, ∫_0∞ E(1−y−Z)_+^r dy finite, so DCT gives E O^r/δ→2 E[(-Z)_+^(r+1)]/(r+1). In particular E O³/δ→3/4. More generally for each fixed integer r≥0 and bounded s0, E[O^r e^{s0 O}1_{O>0}]≤C δ by same uniform density bound and integrated Gaussian tails. This strong tail control justifies expansion below.

## 6. Exact transform identity and first-order bias

For real s with |s|<2δ when s negative (positive s unrestricted), finite stationary exponential moments as above. Let Q(s)=E e^−sY. Using W=Y−δ+Z and Y'=|W|,

 Q(s)=E e^−sW + E[(e^{sW}−e^−sW)1_{W<0}]
     =e^{δs+s²/2}Q(s)−2E sinh(sO).

Hence exact (e^{δs+s²/2}−1)Q(s)=2E sinh(sO) for all such s. At s=0 use continuous limit. Now physical α, s=α sqrt h, δ=k sqrt h. Let A(α)=kα+α²/2. Denominator e^{h A}−1 =h α(k+α/2)[1+(h/2)A+O(h²)] uniformly α in compact subset of (−2k,∞), with factored removable α=0. Numerator

 2s E O+(s³/3)E O³+O(|s|⁵ E[O⁵ e^{|s|O}])
 =k α h+(k α³/4)h²+o(h² |α|),

uniformly such α, using E O=δ/2 exact, E O³=(3/4+o(1))δ, and last expectation O(δ). Divide factored expressions to obtain

 Q(α sqrt h)=2k/(2k+α) [1+h(α²/4−A/2)+o(h)]
             =2k/(2k+α) [1−(kα/2)h+o(h)].

At α=0 both sides normalized exactly1. This proves (2.2), including fixed positive exponential moments by negative α.

## 7. From transform expansion to full first-order weak law and all moments

Define nonnegative tail difference d_h(x)=P_{ν_h}(Y_phys>x)−P_ν(Y_phys>x) by stochastic domination. Its integral equals Eν_h x−Eν x=kh/2 exactly. For α>0, tail integration identity E e^−αY=1−α∫ e^−αx P(Y>x)dx yields

 ∫ e^−αx d_h(x) dx/h = [Eν e^−αx−Eν_h e^−αx]/(α h) → (k/2)·2k/(2k+α).

Thus positive finite measures d_h(x)dx/h with exact mass k/2 have Laplace transforms converging to that of (k/2)ν. Standard uniqueness and continuity theorem yields weak convergence (or tightness by small α and uniqueness), not merely selected transforms. For α=−a, 0<a<2k, exponential tail identity E e^{aY}=1+a∫e^{ax}P(Y>x)dx and same expansion yield ∫ e^{a x}d_h dx/h→(k/2)·2k/(2k−a), finite. Hence uniform higher-exponential-moment bound extends weak convergence to continuous functions at growth e^{a' x}, a'<2k, using choose a between a' and2k. 

For C¹ g with derivative moderate growth, tail integration via g(x)=g(0)+∫_0^x g'(s)ds and exponential moments yields

 [Eν_h g−Eν g]/h=∫ g'(x)d_h(x)dx/h → (k/2)Eν g'.

Integrate by parts under Exp(2k), boundary at infinity zero by growth less than2k, gives Eν g'=2k(Eν g−g(0)), hence (2.3). Polynomial g=x^r, integer r≥1, derivative normal moments, coefficient (k/2)r Eν x^{r−1}=(k/2)r!/(2k)^{r−1}. Symmetric sign law gives signed odd moments zero, even moments same expansion. This establishes complete first-order weak bias for smooth moderate-growth tests, not only isolated polynomials or formal stationary expansions. No strong path-discretization rate or exact sign convention issue at initial point claimed.

## 8. Scope

Actual Euler recursion from source Eq1 and original sign-drift model, all positive step sizes exact W1, local stationary boundary layer, and full first-order weak expansion. Modern general discontinuous-drift invariant convergence and classical reflection/Foster theory credited; novelty confined to explicit sharp formulas/proof. Any stronger stationary density asymptotic in L1 not asserted (only O(sqrt h) TV upper). Independent audits required. No public edits.