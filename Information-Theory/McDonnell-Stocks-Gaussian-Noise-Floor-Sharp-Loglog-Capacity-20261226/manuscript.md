# Sharp logarithmic-scale capacity law for regularized signal-dependent Gaussian channels

Internally audited mathematical manuscript, 26 December 2026. Source Mark D. McDonnell and Nigel G. Stocks, Maximally informative stimuli and tuning curves for sigmoidal rate-coding neurons and populations, arXiv:0802.1570, equations (1),(9), closing paragraph before acknowledgments. Their small-noise asymptotic model leads to smooth optimal tuning curves and asks about exact finite-noise optimal discrete jumps. The exact ideal continuous Gaussian version actually has infinite capacity without a noise floor, a consequence of the prior Ghourchian–Aminian–Gohari–Mirmohseni–Nasiri-Kenari theorem 2 (2017), explicitly credited. The new-specific candidate is the sharp quantitative regularization law including the exact additive constant, multiple isolated zero-variance points, a constructive near-optimal tuning distribution, and necessity of its coarse asymptotic scale distribution. No biological validation, priority claim or accepted erratum.

## 1. Theorem and scope

Let [a,b] be a fixed nontrivial compact interval. Let v:[a,b]→[0,∞) be continuous, positive except at exactly m≥1 distinct points z_1,...,z_m (endpoints or interior), and assume near each zero:
    |x−z_j|/sqrt(v(x)) → 0    as x→z_j, x≠z_j.
For each ε>0 consider the scalar memoryless channel Y=X+σ_ε(X) Z, where σ_ε(x)=sqrt(ε²+v(x)), Z∼N(0,1) independent of X, and the capacity C_ε=sup I(X;Y) over all probability laws on [a,b] (no other cost/quantization constraints). Use natural logs; nats. Let L=log(1/ε) and γ_E Euler constant. Then
   C_ε = log L + log m − h(log|Z|) + o(1)
       = log log(1/ε) + log m − (1+log π+γ_E)/2 + o(1)         (1)
as ε↓0. All parameters in v are held fixed. The capacity is finite for each ε>0, and the asymptotically optimal law may be constructed by picking a zero point uniformly and taking log noise standard deviation uniformly across an interval of length L−o(L) near that zero. No assumption v is monotone or differentiable is needed.

Necessity: For any sequence X_ε whose mutual information is C_ε−o(1), choose J_ε to be the index of a nearest zero to X_ε (ties fixed arbitrarily). Then (J_ε,U_ε) converges weakly to product of uniform law on {1,...,m} and uniform law on [0,1], where U_ε=(log σ_ε(X_ε)+L)/L. In addition min_j |X_ε−z_j|→0 in probability. The precise distribution within each noise scale, exact finite-ε support size, or exact attainment by the smooth near-optimal construction is not asserted.

For the source Gaussian model on [0,1], v(x)=s²x(1−x), fixed s>0, the two zero points are 0,1 and the condition follows x/sqrt(x(1−x))→0 near0 and analogously near1. Thus C_ε=log log(1/ε) + log 2 − (1+log π+γ_E)/2+o(1). Under a variance floor τ=ε² rather than a standard deviation floor, this reads log log(1/τ) − (1+log π+γ_E)/2 + o(1). No simultaneous s→0 assertion.

## 2. Elementary transformed noise facts

For r∈R define W_r=log|Z+r| and S_r=sign(Z+r)∈{−1,+1}. For r in any bounded set, E|W_r| is bounded uniformly: near 0 the translated Gaussian density has common finite bound and ∫_0^1 |log u|du finite; outside [-1,1], use log|Z+r|≤|Z|+|r| and Gaussian integrability. Similarly E W_r is continuous at r=0 by splitting integral into |Z+r| small (uniform integrable logarithmic singularity) and tail (uniform integrable Gaussian), with dominated convergence on intervening annulus. The joint entropy of the transformed log magnitude/sign, with Lebesgue × counting reference, is
    Hjoint(W_r,S_r)=h(Z)−E W_r.                       (2)
Indeed y↔(log|y|,sign y) bijective off0, absolute inverse Jacobian e^w; channel outputs with positive floor have densities. The formula follows by change of variables and finite expectation. At r=0 symmetry makes signs independent uniform, so
    h(W_0)=h(Z)−E W_0−log 2
           = (1+log π+γ_E)/2,                        (3)
using Z²∼Gamma(1/2, scale 2) and E log|Z|=−(γ_E+log 2)/2 (differentiate gamma integral). 

The density of W_r is
    f_r(w)=e^w[φ(e^w−r)+φ(−e^w−r)]
where φ is standard Gaussian density. For |r|≤1, common dominating function
    F(w)=2(2π)^−1/2 e^w exp(−((e^w−1)_+)²/2)
is integrable, and F(w) is O(e^w) as w→−∞, decays faster than any exponential as w→∞, and bounded. Hence for η↓0,
    ∫sup_{|r|≤η} f_r(w)dw → 1                         (4)
by dominated convergence and continuity in r. Also h(W_r)→h(W_0): pointwise f_r→f_0, and for small f, |f log f|≤C√f, while for f≥1 it is bounded by F(w) log(max(1,||F||∞)); sqrt(F) integrable. Dominated convergence. All convergence statements have uniform error for |r|≤η because they are ordinary continuity at 0 or envelope convergence. These elementary facts are sufficient; no asymptotic Gaussian approximation of the original channel required.

## 3. Converse

Fix δ>0 sufficiently small so disjoint δ-neighborhoods I_j of the zero points intersected with [a,b] have no other zeros. Define discrete branch B(X)=j on I_j, B=0 on their complement I_0 (partition boundary arbitrary). Let
    η(δ)=max_j sup_{x∈I_j\{z_j}} |x−z_j|/sqrt(v(x)),
so η(δ)→0. For x in branch j, r_ε(x)=(x−z_j)/σ_ε(x) satisfies |r|≤η(δ), including 0 at x=z_j. Let V=log|Y−z_j|, S=sign(Y−z_j). Given x, V=logσ_ε(x)+W_r, S=S_r. Choose M>0 independent of ε≤1 so σ_ε(x)≤M everywhere (M≥1). Then logσ lies in interval [−L, log M] of length A=L+log M. For L large use the reference log-magnitude density
   Q_L(w)=(A+2√A)^−1 exp(−dist(w,[−L,log M])/√A).
It integrates to 1 by elementary exponential tails. Use independent uniform sign, reference Q=Q_L×Unif{−1,+1}. For any conditional input distribution supported on I_j, the mutual-information duality identity is
  I(X;Y|B=j) + D(P_{V,S|B=j}||Q)
   = E_{X|B=j} D(P_{V,S|X}||Q)
   = log(A+2√A)+log 2 + E dist(V,[−L,log M])/√A
      −h(Z)+E W_{r_ε(X)}.                            (5)
First equality is KL chain rule after bijective output transform. The last uses (2). Dist term ≤|W_r| since logσ lies in interval, uniformly bounded from §2. Thus for each j≥1
  I_j + D(P_{V,S|B=j}||Q) ≤ log L − h(W_0)+ω(δ)+o(1),
where ω(δ)→0, nonnegative, and o(1) uniform over input laws for fixed δ. We used no continuity of input density: KL identity valid for arbitrary input measure and positive conditional density. All displayed divergence expectations finite for fixed ε, by uniform bounds (including finite E log|Z+r|). 

On central region I_0 with |x−z_j|≥δ, σ_ε bounded below by positive constant c(δ), above M. Entropy upper bound by Gaussian with second moment uniformly bounded and conditional Gaussian entropy ≥(1/2)log(2π e c(δ)²), giving I_0≤C_0(δ)<∞ independent ε and input law. Increase C_0 to nonnegative; empty region can simply be assigned p_0=0. For any p_j=P(B=j), chain rule I(X;Y)=I(B;Y)+Σ p_j I_j≤H(p)+Σ p_j I_j. Combining
 C_ε ≤ log( exp C_0(δ) + m exp[log L−h(W_0)+ω(δ)+o(1)] ).
Here H(p)+Σ p_j a_j≤log Σ e^{a_j}, by KL to normalized e^{a_j}. Hence limsup(C_ε−log L)≤log m−h(W_0)+ω(δ). Send δ→0 to obtain the upper bound in (1). This argument also proves finiteness without reliance on prior attainment theorem.

## 4. Achievability with actual input construction

Let ε↓0, L=log(1/ε). Define T_L=e^{−√L}, eventually ε<T_L. From each isolated zero choose one side of a small interval contained in [a,b] with no other zero, parametrized by x=z_j+e_j t, t∈[0,d_j], e_j=±1, so v positive for t>0. For each scale s∈[ε,T_L], define t_j(s) as the first t≥0 on this interval for which σ_ε(z_j+e_j t)=s. Exists for all sufficiently small ε because σ_ε(z_j)=ε and σ_ε(z_j+e_j d_j)>T_L. The first-hit map is nondecreasing in s (continuity prevents a higher level before a lower level) and therefore Borel. If s=ε the point is zero, and t_j(T_L)→0: for any fixed small d>0, σ_ε(z_j+e_j d) eventually exceeds T_L. Hence all chosen x approach z_j uniformly, and r_ε(x)→0 uniformly by hypothesis. Distinct scales give distinct chosen x.

Choose label J uniform on 1,...,m, and conditional on J choose U=logσ_ε(X) uniform on [−L,−√L], of length D=L−√L, by X=z_j+e_j t_j(e^U). Conditioned on J the log-output magnitude V=log|Y−z_j| has density
 p_V(w)=D^−1∫_{−L}^{−√L} f_{r_ε(x(u))}(w−u) du
       ≤ D^−1 ∫_R sup_{|r|≤η_ε} f_r(z) dz
       = (1+o(1))/D
by (4), η_ε→0, uniformly in w and all labels. Therefore h(V)≥log D−o(1). Its entropy is finite: for fixed ε the first absolute moment finite by §2 and bounded U, and the density bounded, so lower and upper entropy bounds follow (upper via Laplace reference). Likewise h(V|U)=E h(W_r)=h(W_0)+o(1) by §2. Because X is an injective measurable function of U and U is its noise-scale function, I(X;Y|J=j)≥I(U;V|J=j)≥log L−h(W_0)+o(1). 

The label J is recoverable with error probability→0: Y=z_j+σ (r+Z), σ≤T_L→0 and |r|→0 uniformly, so nearest-zero output decoding succeeds except probability o(1), using fixed positive minimum separation for m>1; m=1 trivial. Fano finite alphabet implies I(J;Y)→log m. J is a function of X for large L because the chosen intervals are disjoint. Chain rule now yields I(X;Y)≥log L+log m−h(W_0)+o(1), matching converse. The constructed law can be approximated by finite-level quantizers at each fixed floor if desired, but no assertion of exact finite-step optimality.

## 5. Characterization of every asymptotically optimal sequence

Fix δ as in §3 and write a_j=log L−h(W_0)+ω(δ)+o(1) for j≥1, a_0=C_0(δ), with uniform o(1) chosen as an upper error. Let w_j=e^{a_j}/Σ e^{a_i}. Keeping the nonnegative divergences in (5) and using the entropy variational identity gives
 D(p||w) + Σ_{j≥1} p_j D(P_{V,S|B=j}||Q_L×Unif sign)
   ≤ log Σ e^{a_i} − I(X;Y).                         (6)
For an asymptotically optimal sequence the RHS has limsup≤ω(δ). Since w_0=O(1/L) and the KL of the binary projection {0,not0} is ≥p_0 log(1/w_0)−log 2, p_0→0 for every fixed δ. This proves distance from zero set→0 in probability. Pinsker also gives weighted total variation error O(sqrt(ω(δ))) for the branch distribution and each transformed conditional output, more directly by constructing a joint reference law: let output variable (B,V,S) use arbitrary dummy for B=0 and actual branch-centered coordinates otherwise; reference branch law w, reference independent Q_L×Unif sign in each nonzero branch, and same dummy on branch0. Its joint KL is exactly the LHS of (6). Thus limsup TV to this reference ≤sqrt(ω(δ)/2). Map V to (V+L)/L; under Q_L the uniform core interval maps to [0,1+log M/L] and its mass A/(A+2√A)→1. The two tails have total mass→0, so this scaled reference converges weakly to Unif[0,1]. Reference branch w tends uniform on m nonzero labels. On actual nonzero branches, scaled input U_ε and scaled V differ by W_r/L, tending to zero in probability uniformly by bounded first absolute moments. B and nearest index J_ε agree there for disjoint sufficiently small δ; branch0 probability vanishes. Hence for any bounded Lipschitz test on label × scaled value, difference from desired independent uniform limit has limsup at most a test-dependent constant sqrt(ω(δ)). Finally δ→0 gives weak convergence asserted. No claim of convergence of input laws in total variation or uniqueness of exact capacity maximizer; this is a necessary coarse log-scale law for all o(1)-optimal sequences.

## 6. Consequence for the original rate-coding model and constraints

The source uses Y=T(A)+s sqrt(T(A)(1−T(A)))Z for Gaussian Z, A denoting the random stimulus and T a deterministic monotone tuning mapping into [0,1]. For fixed nonatomic stimulus A with continuous distribution function F_A, F_A(A) uniform on [0,1]; any Borel probability law of X on [0,1] is achievable by T=quantile_X∘F_A (nondecreasing, allowing jumps, endpoint extensions immaterial). Data processing/Markov chain and deterministic T imply I(A;Y)=I(T(A);Y)=I(X;Y) whenever viewed as KL (including infinity). If strictly smooth tuning is imposed, the exact quantile can be approximated at fixed ε by smooth monotone maps under weak convergence of input law, and mutual information is lower semicontinuous there by continuity of the channel and lower semicontinuity of relative entropy; but the primary theorem requires only monotone Borel tuning, consistent with the source asking about jumps. If the model is a finite spike-count channel rather than a real-valued Gaussian analog, output alphabet size caps capacity, so (1) does not transfer to it.

Without ε, the ideal Gaussian model's σ(x)=s sqrt(x(1−x)) is continuous and monotone on a sufficiently small one-sided interval near each zero and tends to zero, so Theorem2 of Ghourchian et al. 2017 applies directly, showing existence of both continuous and discrete input laws attaining infinite mutual information. Thus the source's finite-count discrete-jump speculation cannot define an unconstrained finite maximum for that exact continuous Gaussian version. This negative observation is a prior-derived implication, not a new discovery claim. Our sharp regularization quantifies the divergence: it is only double logarithmic, but unbounded, with two equivalent zero-variance scale regions and exact constant. It also provides a rigorous constructive asymptotic design and necessary coarse law under a simple noise-floor model. Gaussian output discontinuity at the zero floor precludes arguing from a naive uniform small-noise approximation; no empirical neuronal/receiver model validation claimed.

## 7. Source and priority gate

Direct McDonnell–Stocks arXiv:0802.1570 PDF p2 equations1–3 define arbitrary additive noise and Gaussian specialization, p3 equation9 gives variance s² T(1−T), p4 closing paragraph asks how true optimum differs at finite noise and conjectures discrete steps. Their finite-spike example and small-noise Fisher analysis are distinct: the current result is only the continuous Gaussian version and a specified regularization, not a disproof of discrete-binomial model results.

Direct Ghourchian, Aminian, Gohari, Mirmohseni and Nasiri-Kenari, On the Capacity of a Class of Signal-Dependent Noise Channels, arXiv:1702.03590v2, §3.1 Theorem2 and Remark2 (PDF p7) already give infinite capacity for variance vanishing continuously/monotonically on an interval, including absolutely continuous achieving laws; Theorem1 gives finite-floor finiteness and existence. These are fully credited. Classical noncoherent Gaussian fading high-SNR double-log and fading-number literature (Lapidoth–Moser, Capacity bounds via duality with applications to multiple-antenna systems on flat-fading channels, IEEE Trans IT 49(10), 2426–2467, 2003) uses closely related logarithmic amplitude and entropy duality; these are not claimed as new techniques. The fading model generally has a different input-to-noise scaling, and this paper's claimed specific contribution is the isolated multi-zero continuous mean channel formula and necessity law, including its implication for the 2008 source.

Conventional exact source/topic searches and direct 2017 theorem read on 26 December 2026, including signal-dependent Gaussian vanishing variance floor, double-log capacity, exact two-end neural Gaussian channel, and indexed WRS source query, found adjacent information-theory references but no matching finite-multiple-zero sharp constant/necessity theorem. Live repository START-HERE and exact source-ID/author searches returned no matching prior internal work. Direct full-text special archive workflow unavailable under earlier access restrictions; no bypass attempted. This priority screening is deliberately provisional; independent mathematical and specialist priority audit needed. No external submission or repository edit performed.
