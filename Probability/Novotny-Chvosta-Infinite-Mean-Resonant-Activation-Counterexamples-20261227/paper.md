# Resonant activation can persist with infinite waiting-time means

27 December 2026. Two independent internal mathematical/source audits passed; external priority provisional. Mathematical diffusion model only; no physical experiment or device claim.

## 1. Exact source and priority scope

Tomáš Novotný and Petr Chvosta, Resonant activation phenomenon for non-Markovian potential-fluctuation processes, Phys. Rev. E 63 (2001), 012102, DOI 10.1103/PhysRevE.63.012102, primary https://arxiv.org/pdf/cond-mat/0004351 (v3, 23 October 2000). Physical page 1 Eq. (1) specifies diffusion with independent symmetric sign process Q(t) switching ±1 at renewal times, Gaussian white noise variance 2, absorbing wall at 0, reflecting at 1. Physical page 4 uses initial X=1 and either sign equiprobable, force F=8 in Fig. 1 and the rate parameter μ. Stationary waiting-time initialization with residual density h(t)=(1−F_wait(t))/E W, when ordinary waiting mean finite, is explicitly distinguished from fresh waiting initialization h=f. Their abstract and conclusion p5 assert the resonance minimum is absent whenever a waiting-time density with divergent first moment is involved, including the stationary α=5/2 density example whose residual h has divergent mean. They describe this as a conjecture on generic resonance failure. Our counterexamples refute a universal interpretation, not their numerical findings for the specific inverse-gamma laws they plotted. Their source did not claim a rigorous universal theorem. Classical Markov resonance by Doering–Gadoua, PRL69 (1992),2318, and exact Markov equations/source Fig.1 are prior; our simple analytic bound supplies an independent certificate rather than numerical evidence. Source follow-up dissertation https://dspace.cuni.cz/bitstream/handle/20.500.11956/24811/150014725.pdf?isAllowed=y&sequence=1 physical p62 discusses the same waiting-time moment observation. Conventional source/title/author searches on infinite waiting mean and resonance returned the original statements and related waiting-time diffusion models, no exact disproof of this dichotomous renewal model. Live repository commit searches 0004351, Novotny Chvosta, resonant activation were empty. Specialist archive direct coverage incomplete; no priority guarantee.

## 2. Statements and model

Let B be standard Brownian motion, independent of the renewal process and its independent fair initial sign. On [0,1], before absorption at 0, solve

dX(t)=F Q_μ(t)dt+√2 dB(t)−dL(t),

where L is upper reflecting regulator at 1 and X(0)=1. The ordinary iid waiting lengths are W_i/μ with W_i>0. Fresh initialization uses W_1/μ; stationary initialization uses first residual law with density P(W>t)/E W scaled by 1/μ, independent of future W_i and initial sign. Let τ_μ first hit 0 and M(μ)=Eτ_μ.

Fix F=8. There are explicit mixtures with the following features:

(A) Stationary case. Ordinary W has finite mean 1 and infinite second moment. Its equilibrium residual has infinite first moment. Nevertheless M(μ) is continuous on (0,∞), has an attained global minimum at some strictly positive finite μ, with minimum strictly below both endpoint limits.

(B) Fresh case. Ordinary W itself has infinite first moment. The same conclusion holds, including the Brownian fast-switch endpoint M(∞)=1/2.

(C) For every fixed survival tail index α∈(0,1), a fresh waiting law with P(W>t)∼ε t^−α and small enough ε>0 gives an interior local minimum in a fixed finite rate bracket, below the Markov-like values at the bracket endpoints. We do not assert the fast-switch endpoint or global minimum in this last range.

In (A), take W=(distributional mixture) (1−ε) Exp(1)+ε Lomax(shape 3/2, scale 1/2), with heavy survival (1+2t)^−3/2. The heavy component has mean 1 and infinite variance; mixture mean 1. The residual density is accordingly the same-weight mixture of Exp(1) and residual heavy density (1+2t)^−3/2, which integrates to 1 and has infinite mean.

In (B), use fresh W=(1−ε) Exp(1)+ε Lomax(shape 1, scale 1), heavy survival (1+t)^−1. Its mean is infinite. Explicit sufficiently small ε common to (A) and (B) will be given in §5. In (C), use heavy survival (1+t)^−α instead, with ε chosen sufficiently small for the three-rate bracket.

## 3. Uniform absorption and continuity

For any given path of the independent sign process, extend the upper-reflected path after a possible hit of 0 by allowing positions below zero. It is the explicit Skorokhod path
Y(t)=1+F∫_0^t Q_μ(s)ds+√2 B(t),
X_ext(t)=Y(t)−sup_(0≤s≤t)(Y(s)−1)_+.
The map from driving Y on each finite time interval to X_ext is Lipschitz in supremum norm with constant 2. Stop at τ=inf{t:X_ext(t)=0}. All waiting lengths are positive and finite a.s.; renewal count on compact intervals finite a.s. since iid positive waits have divergent sum (by independent events W≥constant>0), and stationary first residual also positive finite a.s.

Uniform bounds: at any integer time k, conditional on no absorption yet and all the independent renewal path (which can be revealed initially), Brownian increment on [k,k+1] is independent. If B(k+1)−B(k)∈[−8,−7], then √2 times this increment <−9 and even maximal drift +8, starting X≤1, gives negative final extended position. Upper reflection regulator can only decrease it. Thus absorption must occur before k+1. The probability of this Brownian event is at least p0=e^(−34) because its standard normal probability is ≥(2π)^−1/2 e^−32>e^−34. Hence P(τ>k)≤(1−p0)^k uniformly over every switching law and every μ; in particular E τ²≤2/p0² by domination of ceil(τ) by geometric(p0) on positive integers. This crude bound is enough for uniform integrability and the explicit perturbation estimate.

Hitting-time continuity: if independent sign drivers converge uniformly in probability on compact intervals (integrated drift paths suffice), and the limit driver also is Brownian plus independent bounded drift, then τ converges in probability. For a subsequence with a.s. uniform convergence on all integer compact intervals (obtain by diagonal subsequence), use the Lipschitz map. Before τ−η the continuous extended limit path has positive compact minimum, and immediately after τ takes negative values arbitrarily near it a.s. The latter follows from Brownian strong Markov property with the whole independent environment revealed initially, and Brownian oscillation dominating any bounded drift over arbitrarily short times; the upper regulator only decreases. Thus first hit times converge on those paths. Uniform second moment gives convergence of expectations. This also justifies convergence if the limit is zero drift or fixed fair sign drift. For the same renewal realization with scaled waits W_i/μ, Q_μ(t)=Q_1(μt), integrated drift varies continuously uniformly on compact t as μ varies over positive values; Q_1 bounded and its primitive Lipschitz. Hence M continuous for every law considered.

As μ↓0, first scaled wait diverges a.s. (for every fresh or residual initialization), so sign is constant on each fixed compact interval eventually. Then M(0+) equals average of the two fixed drift MFPTs. For drift b≠0, backward equation u''+bu'=−1, u(0)=0,u'(1)=0 gives u(1)=(e^b−1−b)/b². For drift0, u(1)=1/2. Consequently

M(0+)=(cosh 8−1)/64 >1/2,

the strict inequality by cosh x>1+x²/2 for x>0.

## 4. Exact Markov interior reference

For ordinary and first waiting Exp(1)/μ, sign jumps at rate μ. Let u_±(x) be expected absorption time starting at x in sign ±; solve backward system

u_±'' ±F u_±' + μ(u_∓−u_±)=−1, u_±(0)=0, u_±'(1)=0.

The expected times solve uniquely: using smooth solution and stopped Itô/Dynkin, the boundedness of solution and exponential absorption bounds justify identifying it with Eτ (uniqueness same argument for homogeneous system). Write m=(u_++u_-)/2 and d=(u_+−u_-)/2, k²=F²+2μ. Then

m''+F d'=−1, d''+F m'−2μd=0,
m'=C−x−F d,
d''−k²d=F(x−C),
d=A sinh(kx)−FC cosh(kx)/k² +F(C−x)/k².

Here m(0)=d(0)=0; d'(1)=0 yields A=F sech(k)/k³ + FC tanh(k)/k². Since m'(1)=0, C=1+F d(1), giving

C=[1−F²/k²+ F² tanh(k)/k³]/[1−F²/k²+F² sech(k)/k²].

Integrate d''+F m'−2μd=0 from x=0 to1 to get ∫d=(F m(1)−d'(0))/(2μ). Integrate m' to get m(1)=C−1/2−F∫d. Thus

m(1)=[C−1/2+ F d'(0)/(2μ)]/[1+F²/(2μ)],
d'(0)=F(sech(k)−1)/k² + FC tanh(k)/k.

Take F=8, μ=18 so k=10, then C≤1+64/(10·36)=53/45, and d'(0)≤FC/k. Therefore

M_Markov(18) ≤ [(53/45)²−1/2]/(25/9) < 8/25 = .32.

No numerical approximation needed; this proves an interior reduction below the zero-drift value .5. For context direct numerical evaluation gives about .312898, but all proof bounds rational. The ordinary Markov resonance phenomenon is prior.

## 5. Explicit robustness despite infinite moments

Let H=ceil(400/p0²), an integer, and choose
ε=1/[100 H(1+18H)]>0.
For stationary law (A) the initial residual mixture has same weights ε because each ordinary component mean is exactly1; in fresh (B) initial mixture is by definition same weights. Couple mixture at μ=18 to the pure exponential process by using common baseline exponential waits, Brownian path and initial sign, and iid Bernoulli contamination flags of probability ε for both first and subsequent waits. If all flags for the baseline waiting intervals begun through time H are zero, the paths agree throughout [0,H]. The number of these baseline intervals is 1+Poisson(18H), independent of flags, so discrepancy probability ≤ε(1+18H) by the union bound. The mean difference of truncated absorption times min(τ,H) is at most H times this probability. Each expected truncation error is ≤Eτ²/H≤2/(p0² H). Altogether

|M_mixture(18)−M_Markov(18)| ≤ H ε(1+18H)+ 4/(p0² H) ≤ .02.

Therefore M_mixture(18)<.34<.5 for both (A) and (B). This is an explicit, very small but nonzero contamination fraction, not a numerical-only perturbation. For any fixed finite rate μ, the same argument with Poisson(μH) shows M_mixture(μ)→M_Markov(μ) as ε↓0 (first H large, then ε small). Heavy component moments do not enter the absorption bound.

## 6. Fast-switch endpoints

(A) Ordinary waiting mean finite. For unit-rate alternating renewal, write S_n=Σ_(i=1)^n W_i and signed cumulative sums A_n=Σ_(i=1)^n (−1)^(i−1) W_i for complete ordinary future intervals. Strong law gives S_n/n→1 and A_n/n→0 by applying it separately to even and odd iid subsequences. Individual W_n/n→0 a.s. by subtraction of consecutive strong laws. Hence signed occupation primitive R(t)=∫_0^t Q_1(s)ds satisfies R(t)/t→0 a.s.; the first residual is finite a.s. even though its expectation is infinite, and adds only a fixed duration. For uniform convergence, for any fixed T, sup_(0≤t≤T) |R(μt)|/μ→0 a.s. (split μt≤a finite cutoff, and above use |R(v)|≤η v). Thus integrated drift vanishes and §3 gives M(∞)=1/2.

(B) Fresh infinite mean. This is a borderline heavy-tail case: P(W>t)=(1−ε)e^−t+ε/(1+t). For r→∞ let W_i^(r)=min(W_i,r), with mean b_r=(1−ε)(1−e^−r)+ε log(1+r)∼ε log r and second moment O(r) by integrating 2tP(W>t) over 0≤t≤r. Given fixed physical T, choose C>T/ε and N_r=ceil(C r/log r). Then total truncated duration S_N^(r)/r→Cε in probability by variance ≤N_r O(r) and Chebyshev; chance any of first N_r has W_i>r is ≤N_r P(W>r)=O(1/log r)→0, so S_N/r→Cε too. Thus by time rT all needed waits lie among first N_r with probability tending to one.

For the alternating signed partial sums, the centered variables (−1)^(i−1)(W_i^(r)−b_r) are independent mean zero. Kolmogorov maximal inequality gives maximum absolute partial sum divided by r tends to zero in probability, because total variance/r²=O(1/log r). Their deterministic means alternate, so signed mean partial sums have absolute value at most b_r=o(r). Also max_(i≤N_r) W_i/r→0 in probability by the union bound at any fixed ηr, since N_r P(W>ηr)=O(1/log r). Any intermediate signed occupation primitive between completed waits differs from the previous signed partial sum by at most one wait. Consequently sup_(0≤v≤rT) |R(v)|/r→0 in probability. Set r=μ to obtain uniform vanishing integrated drift as μ→∞. This is an elementary relative-stability argument, not an assumption of finite mean. By §3, M(∞)=1/2 in this fresh infinite-mean case as well.

Combining §3, §5 and §6: continuous M tends to values strictly above M(18) at both endpoints for (A),(B), hence choose a compact positive rate interval containing 18 outside which M>M(18). On that compact interval the continuous function attains its global minimum, necessarily at a finite positive interior rate. This is genuine resonant activation under the respective infinite mean conditions.

(C) For any fixed α∈(0,1), use fresh mixture heavy survival (1+t)^−α, so mean infinite and P(W>t)∼ε t^−α. For pure Markov process both endpoint limits from §3 and §6(A) are >.32; choose a finite low rate μ_-<18 and high rate μ_+>18 with Markov M(μ_±)>.4 (possible since endpoint at fast .5 and slow >.5). By §5 fixed-rate perturbation convergence, choose common ε>0 sufficiently small that mixture M(18)<.35 and mixture M(μ_±)>.38. Continuity gives a minimum over [μ_-,μ_+] attained in its interior, hence a local minimum strictly below both bracket values. No claim about global shape or fast endpoint when α<1. This includes tail exponent for survival α=.5, the density exponent 3/2 of the source example (not the same exact law).

## 7. Conclusion and limits

Waiting-time first-moment divergence alone cannot rule out a resonant minimum. In the stationary case even infinite residual mean with finite mean ordinary renewal intervals is compatible with a true global minimum. In the fresh case a borderline t^−1 survival tail gives a true global minimum although mean ordinary time diverges; heavier arbitrary power tails allow a local minimum. The mechanism is finite-observation-horizon robustness of absorption under rare waiting-time contamination plus, where proved, independent control of the fast and slow endpoints. The specific source numerical curves are not claimed false, and no universal criterion for resonance is proved. No assertion about stationary initialization when ordinary waiting mean infinite (such finite residual law does not exist), actual microscopic devices, or experimental performance.
