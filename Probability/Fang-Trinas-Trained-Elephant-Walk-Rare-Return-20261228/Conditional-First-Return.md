# Conditional first-return clock for every strongly trained superdiffusive elephant walk

Two independent mathematical/source audits passed, with mandatory unit-clock correction. Dependent on [rare-return probability](README.md). No new source-conjecture count. Source Fang JSP 193:80 (2026), arXiv:2509.15049v2, treats the trained first return clock under diffusive and critical regimes; Trinas arXiv:2611.01279v1 Thm4.1 and Lemma4.6 gives finite/infinite return kernels and exact reflection, including central sqrt(k) window and last-return law under an ordinarily started walk, not the proposed conditional rare trained clock below. Credit both and all classical machinery; external priority provisional, same direct specialty gate needed. Fixed p∈(3/4,1) only.

## 1. Exact theorem

Use all notation from parent: a=2p−1, δ=2a−1, W the signed branching limit from a plus ancestor, Y=lim e^(−h)N_h its joint total population martingale limit, Y marginal Exp(1) but dependent on W. M(u)=E e^(uW), tθ the unique minimizer of Λθ at −tθ, θ=|x|/k. Define

r(u)=E[Y e^(uW)]/M(u),
rθ=((1+θ)/2)r(−tθ)+((1−θ)/2)r(tθ).

The weighted saddle combination rθ is exactly 1. Indeed W=Y^a L for the discrete skeleton limit L independent of Y~Exp(1). Integration by parts against e^−y dy gives E[Y e^(uW)]=M(u)+a u M'(u), hence r(u)=1+a u(log M)'(u). At the saddle −tθ, rθ=1−a tθ Λθ'(−tθ)=1. The complete argument and integrability details are in [Unit-Clock-Factor.md](Unit-Clock-Factor.md). For ANY admissible states with k→∞ and |x|/√k→∞ set

B_k=k [k tθ²/(2δ)]^(1/δ).

Then, under the actual discrete trained elephant law conditional on τ0<∞,

P(τ0/B_k ≤ y | τ0<∞) → exp(−y^(−δ)), every y>0.             (1)

Here τ0 is absolute integer time, and subtracting k gives same limit since B_k/k→∞. This is a Fréchet law for the discrete return clock; logarithm has Gumbel shape. For x=o(k), use tθ~δθ to see B_k~k[δ x²/(2k)]^(1/δ). For all identical training θ=1, B_k = k^(1+1/δ)(t1²/(2δ))^(1/δ). No conditional moment claim (Fréchet index δ<1 implies infinite mean of the limit but does not by itself identify finite-k moments).

## 2. Branching martingale finite-time Laplace correction

At a deterministic branching time h, denote W_h=e^(−ah)D_h, Y_h=e^(−h)N_h for a plus ancestor. The branching property gives conditional terminal W as e^(−ah) times sum of independent signed copies of W over particles at h. For complex u in a fixed sufficiently narrow rectangle around the compact tilt range [−t_max,t_max]⊂(−b,b), the analytic logarithm of M(v) at v=0 satisfies log M(v)=v+v²/(2δ)+O(|v|³), uniformly small v. Consequently exact conditional transform is

E[e^(uW)|F_h]= e^(uW_h) exp{u² e^(−δh)Y_h/(2δ)+R_h(u)},
|R_h(u)|≤ C |u|³ e^(−(δ+a)h)Y_h,

for h sufficiently large. This remains true for the complex neighborhood since the exponential of the Taylor logarithm restores the product of local transforms exactly; each signed copy uses argument ±u e^(−ah). The error includes the sign imbalance but is bounded by total count, good for all types.

For clarity establish the analytic uniform estimate, including derivatives used later. Since W_h=E[W|F_h], Jensen yields E exp(v W_h)≤M(v) for real v∈(−b,b). On any compact strip of real parts strictly inside (−b,b), take q>1 close enough to 1 that q times those real parts still inside. Y_h is scaled geometric with parameter e^(−h) and has uniformly bounded E[e^(cY_h)] for some c>0, hence all weighted polynomial moments uniformly bounded. Hölder shows the integrals of e^(Re(u)W_h) Y_h^j e^(C e^(−δh) Y_h) uniformly bounded for j=0,1,2 and all large h. Taylor exp remainder bound |e^z−1−z|≤|z|² e^|z| then yields

M(u)−M_h(u) = u² e^(−δh)/(2δ) E[Y_h e^(uW_h)]
 + O(|u|³e^(−(δ+a)h)+|u|⁴e^(−2δh)).               (2)

All constants uniform on the chosen complex compact. W_h→W a.s. and in L², Y_h→Y a.s. and in all fixed finite moments (geometric exponential tails), uniform integrability of the displayed product on compact from same Hölder with margin. Equicontinuity in complex u (bound E Y_h |W_h| e^(Re(u)W_h) by a slightly wider exponential strip) gives E[Y_h e^(uW_h)]→E[Y e^(uW)] uniformly. Because real M>0 on the compact interval and continuous, take narrow strip with no zeros there; M_h→M uniformly and likewise zero-free for all large h. One may define log M and log M_h analytic locally agreeing with real logarithms, or directly use log(M_h/M) near 1. It follows that

log M(u)−log M_h(u) = u² e^(−δh) [r(u)/(2δ)+o(1)],         (3)

uniformly including zero. The bracket is analytic with removable value at zero, and the o(1) and all its fixed-order derivatives tend uniformly to zero on a slightly smaller compact neighborhood by Cauchy's estimate. In particular first derivative difference O(|u|e^(−δh)), second derivative O(e^(−δh)), on actual tilt range. The positivity and continuity of r are immediate from Y>0 a.s. and moments.

## 3. Finite-time tilted sums and reflection

The signed population at h from k_+ plus and k_- minus families, multiplied by e^(−ah), is sum Z_{k,h} of independent +W_h or −W_h. Restrict x>0 without loss by reflection. Let Λθ,h use M_h instead of M. Set current θ=x/k, t=tθ, and deterministic

h_k(s)=δ^−1 log(k t²)+s

for fixed s∈R. Then h_k(s)→∞ for all our training strengths, and k t² e^(−δh)=e^(−δs). Formula (3) gives

k[Λθ(−t)−Λθ,h(−t)] = (1/(2δ)) e^(−δs)+o(1).             (4)

Under independent exponential tilt of the finite-time summands at −t, variance of sum is kσθ,h², with σθ,h²=Λθ,h''(−t)=σθ²+o(1) bounded above and below. Mean m_{k,h}=kΛθ,h'(−t)=O(k t e^(−δh)) by (3) and Λθ'(−t)=0; normalized mean m/(√k σθ,h)=O((t√k)^−1)→0. Uniform bounded third absolute centered moments follow from Jensen for exponential moments and fixed interior tilt margin.

We require the exact estimate under this tilt, including potential atom at zero:

E_{t,h}[e^(t Z_{k,h})1_{Z_{k,h}<0}] ~ (t√(2π k σθ²))^−1,
P_{t,h}(Z_{k,h}=0)=o((t√k)^−1).                          (5)

If t→0 use Berry–Esseen to compare standardized Z to a Gaussian of variance 1 and mean m/(√kσθ,h)=o(1), with uniform error O(k^−1/2). The exponential indicator has total variation 2, λ=t√kσθ,h→∞; normal expectation ~1/(λ√(2π)) by change variable and dominated convergence as in parent. Atom at zero at most twice the CDF error, negligible relative since t→0.

For subsequences where t→t*>0, finite-time summands are lattice, so cannot use high-frequency absolute continuity uniformly at every frequency (important). Instead prove local convergence on fixed Fourier bandwidth and smooth approximation with interval concentration. Tilted W_h converges weakly to tilted W for t in compact, since W_h→W and exponential UI. Characteristic functions converge uniformly on every bounded frequency set, by equicontinuity from uniformly bounded first absolute moments. Limiting tilted law is absolutely continuous, hence for any fixed 0<ε<F<∞, uniformly in t (both signs) all finite-time characteristic moduli on ε≤|u|≤F are eventually bounded by some ρ(ε,F)<1. At sufficiently small frequencies uniform log expansion with centered third moments gives absolute product ≤exp(−cku²); along scaled u=v/√k the characteristic of actual uncentered sum tends exp(−σ_*²v²/2), since its normalized mean→0, after taking convergent θ subsequence. Thus for all Schwartz φ with compactly supported Fourier transform,

√k E_{t,h} φ(Z_{k,h}) → (2πσ_*²)^−1/2 ∫φ.

Furthermore, exactly as parent via scaled translated sinc² positive majorants, for each fixed ℓ>0,

limsup √k sup_y P_{t,h}(Z_{k,h}∈[y,y+ℓ]) ≤ Cℓ,

with C independent of ℓ; Fourier bandwidth is fixed 2/ℓ, then k→∞. In particular measures √k Law(Z_{k,h}) have uniformly bounded mass on each unit interval (including all translations). The convergence for band-limited Schwartz tests extends to compactly supported smooth tests: take a Schwartz kernel K with compactly supported smooth Fourier transform and integral one, and approximate φ by φ*K_R where K_R(z)=R K(Rz). Uniform local sup approximation on a fixed compact follows usual approximate identity, while off that compact rapid decay gives Σ_{j∈Z} sup_{[j,j+1]}|φ*K_R−φ|→0 as R→∞ (choose the compact containing at least distance one beyond support, bound outside by C_N R^(1−N)distance^−N). Uniform unit-interval mass bound controls the test error. Hence vague convergence to the stated Lebesgue multiple. Use concentration bound ℓ→0 for the atom at zero and boundary strips, exponential decay and unit intervals for far negative tail; get (5) exactly as parent. This argument deliberately avoids asserting an LLT at lattice mesh or full high-frequency decay for W_h.

Finite-horizon reflection in continuous branching time: starting with x>0, a path negative at h must have hit zero by h. At first zero the two type counts equal; conditional future sign reflection has the same law (including waiting times and population). Therefore

P(τ_CT≤h) = 2 P(Z_{k,h}<0)+P(Z_{k,h}=0).

Can alternatively condition on all jump-clock times, which are independent of skeleton, and apply exact Trinas finite step reflection identity. Applying finite tilt likelihood and (5), then dividing by parent exact eventual-return asymptotic, gives using (4)

P(τ_CT≤h_k(s) | τ_CT<∞) = exp{−e^(−δs)/(2δ)}+o(1).        (6)

Uniform sequential sense for θ varying, because both saddle cases and compactness handled. This identifies CT conditional log-clock distribution but not yet discrete hitting time.

## 4. Correct conversion to the actual discrete clock (unit population factor)

With k ancestors, the total Yule population clock is independent of the entire trained jump skeleton, hence independent of the event τ0<∞. Under that conditioning N_h remains Yule starting at k: E[e^(−h)N_h]=k and Var(e^(−h)N_h)=k(1−e^(−h))≤k. Therefore N_h/(k e^h)→1 in conditional probability, uniformly for deterministic h including moving h_k(s); use a union bound for two chosen times.

Put c=1/(2δ), B_k=k(k t² c)^(1/δ), s(y)=log y+δ^−1 log c. At h_k(s(y)±η), N_h/B_k→y e^(±η) in conditional probability. On the event both deterministic population inequalities hold, monotonicity gives the sandwich {τ_CT≤h_k(s(y)−η)}⊂{τ_discrete≤y B_k}⊂{τ_CT≤h_k(s(y)+η)}, since τ_discrete=N_(τ_CT) at the actual birth producing the first zero. Apply (6) already conditioned on eventual hit, then η→0, giving exp(−y^(−δ)). This proves (1).

## 5. Scope and limitations

All rare training strengths for fixed p∈(3/4,1), including macroscopic bias and near-central moderate deviations, no assumption first k signs all equal. Source central bounded x/√k window and weakly trained eventual probability are prior Trinas; ours requires diverging |x|/√k. Fixed-horizon central Gaussian Brownian clock not used as a rare-tail approximation. The exact clock independence and saddle cancellation give rθ=1; no conditional population bias. No moving p, multidimensional, conditional local times, moments, last-return interval, or path process claim. Two independent mathematical/source audits passed after required correction; historical priority and external review remain provisional.
