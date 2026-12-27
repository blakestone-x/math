# Exact total-variation cutoff for one-dimensional event-chain Monte Carlo: random and sequential scans

Candidate, 27 December 2026. Independent mathematical and prior review required. No public edits.

## 1. Source question, scope, prior

Ze Lei and Werner Krauth, *Mixing and perfect sampling in one-dimensional particle systems*, EPL 124 (2018) 20003, DOI 10.1209/0295-5075/124/20003, arXiv:1806.06786 https://arxiv.org/pdf/1806.06786. Physical p4 (printed p-3) introduces the exact point-particle representation with label swaps: one event chain updates one selected coordinate by adding an independent length modulo the free-space circumference. For uniform length over the entire circumference, its Eq8 gives exact asymptotic coupon-collector TV, already proved. On the same page the authors conjecture that for more general length distributions (specifically uniform over fraction/multiple lambda of the circumference, or Gaussian) mixing is controlled by the least-moved coordinate, with a fixed m-coupon collection and only N log log N correction to N log N chains (Eq10–11). Physical p5 (printed p-4) states the expected N-particle TV behavior from single-particle Eq13,16. Physical p6 (printed p-5) expressly expects sequential scans with general lengths of order the circumference to mix after O(N) chains, based on factorization after each sweep. These two assertions are refined/corrected here for fixed nonuniform bounded-density wrapped laws. This does not address the finite-step-size lifted forward Metropolis crossover or models with interactions other than the exact hard-particle point representation. We quantify chain count, not actual collision/event count, and do not assert a theorem on the untracked global rotation of extended hard spheres outside the source point representation.

Material prior: Barrera, Lachaud and Ycart, *Cut-off for n-tuples of exponentially converging processes*, SPA116 (2006)1433–1446, DOI10.1016/j.spa.2006.03.003, https://doi.org/10.1016/j.spa.2006.03.003, generic independent-product cutoff including sharp iid estimates; see also Lachaud–Ycart, *Convergence times for parallel Markov chains* (2006), DOI10.1007/11757344_22. Chen–Kumagai *Cutoffs for product chains*, SPA128 (2018)3840–3879, DOI10.1016/j.spa.2018.01.002, author PDF https://www.kurims.kyoto-u.ac.jp/~kumagai/ProductChains_fin.pdf, general countable-state product cutoff criteria. Aldous–Fill *Reversible Markov Chains and Random Walks on Graphs* §4.6 gives classical independent product/Poissonization relation. Generic product cutoff and Gaussian likelihood fluctuation are not claimed new; our targets are exact source-model fixed-length profiles including its singular atom, the mixed transition, and fixed-count nonreversible continuous-state random scan dePoissonization. The source already proves uniform full-circle coupon case and single-coordinate Fourier behavior. Direct primary published abstract and arXiv verified; conventional exact source/title/current literature and specialized indexed aiXiv/GitHub searches found source and adjacent review, not an exact later source-model correction. Live repo exact ID and title zero before this freeze. No exhaustive priority claim; full prior comparison of BLY's exact theorems is still desirable.

## 2. Model and main statements

Normalize the circumference to 1, let T=R/Z, Haar measure dx, and let f≥0 be a fixed bounded probability density on T (equivalence a.e.). This includes every fixed nondegenerate Gaussian chain-length distribution wrapped modulo 1, every uniform length on a fixed interval of positive width, and every translate of these. Let
\[
\phi_j=\int_\mathbb T e^{2\pi i jx}f(x)dx,\quad
r=\sup_{j\ne0}|\phi_j|,\quad
\rho=\sup_{j\ne0}\Re\phi_j,\quad a=1-\rho.
\]
Riemann–Lebesgue gives coefficients tending to zero; strict triangle inequality for any nonzero integer j gives |\phi_j|<1 since f is absolutely continuous. Hence 0≤r<1, 0≤rho≤r<1, 0<a≤1. When rho>0 let M be the number of nonzero integer modes attaining real part rho (finite, even). For r>0 let M_s be the number attaining modulus r (finite, even).

At initial all-zero labeled point configuration, ordinary random scan picks i uniformly independently each chain and replaces X_i by X_i+U modulo 1, U sampled independently from f. All scans in this paper count updates, not sweeps. Stationary law is dx^N; write d_N(n) for total variation from this law, in convention sup_A absolute difference. This same distance holds for unlabeled point configurations at this compact start: the law and Haar are permutation invariant, so the Radon–Nikodym derivative of the former relative to their sum is permutation invariant, and an optimal measurable TV set can be chosen invariant by averaging. Sorting or forgetting labels therefore preserves this distance. At arbitrary labeled deterministic starts translation symmetry gives the same distance; unlabeled distances are bounded above by it, with compact start achieving it.

Define the random scan center in chains
\[
c_N=N \max\{1,(2a)^{-1}\}\log N.
\]
For every fixed real s, put n_N=floor(c_N+Ns). Then
\[
\boxed{d_N(n_N)\ \longrightarrow\ 1-\mathbb E\min\{1,w(s)\exp(\sqrt{v(s)}G-v(s)/2)\},}
\]
where G is standard normal and:
* if a>1/2, w(s)=exp(-e^{-s}), v(s)=0 (pure coupon Gumbel);
* if a=1/2, w(s)=exp(-e^{-s}), v(s)=M e^{-s} (mixed Gumbel/Gaussian);
* if a<1/2, w(s)=1, v(s)=M e^{-2as} (pure Gaussian profile, equal to 2 Phi(sqrt(v)/2)-1).

This profile tends to one as s→−infty and zero as s→+infty, so cutoff holds with order N window and exact leading mixing-time constant for every fixed target distance in (0,1). This disproves the fixed-m coupon heuristic as a general leading constant: m-coupon time for fixed m has leading N log N, while any f with rho>1/2 needs strictly larger constant. Example: centered wrapped Gaussian with 0<sigma<sqrt(log 2/(2 pi²)) gives rho=e^{-2 pi² sigma²}>1/2, a=1-rho. Translation matters in random scan through the real part of Fourier coefficients; no drift invariance for random independent scans.

For sequential scans, one full sweep means each of the N labeled points receives exactly one independent displacement. After k≥1 full sweeps write d_N^s(k) for TV. If r=0, f=1 a.e., one full sweep is a perfect sample, as in the source. Otherwise define
\[
b_N=\frac{\log N}{-2\log r}.
\]
For every integer sequence k_N with k_N-b_N bounded and L_N=N r^{2k_N}→L, the exact compact-start distance satisfies
\[
\boxed{d_N^s(k_N)\to 2\Phi(\sqrt{M_s L}/2)-1.}
\]
This gives the lattice-phase subsequential profile; no nonexistent continuous-integer phase limit is asserted. In particular the first completed sweep attaining any fixed error tolerance is at \((1+o(1))\log N/(-2\log r)\) sweeps, hence \((1+o(1))N\log N/(-2\log r)\) chains. This holds also for all individual chain counts in the labeled process by contraction. For compact-start unlabeled configurations between sweeps, the same leading cutoff holds provided at least one maximal-modulus mode has coefficient not on the negative real axis, including the source's centered Gaussian and uniform length on (0,lambda). For arbitrary translated laws the complete-sweep statement is unconditional; a partial sweep can have phase cancellation. We make no general claim about exact partial-sweep unlabeled profile.

## 3. Fourier and product overlap

Write f_k=f^{*k}, k≥1. Young's inequality gives ||f_k||_infty≤||f||_infty. Parseval gives sum_j |phi_j|²<∞. For k≥2 Fourier series of f_k absolutely converges, and
\[
||f_k-1||_\infty\le \sum_{j\ne0}|\phi_j|^k\le C r^{k-2}
\]
if r>0; if r=0 f_1=1. Thus for fixed some k0, f_k≥1/2 a.e. all k≥k0.

Independently Poissonize the scans, each coordinate receiving K~Pois(t) jumps and the sum of K independent f-distributed displacements, with atom at zero for K=0. Its single-coordinate law is
\[
e^{-t}\delta_0+g_t(x)dx,\qquad
g_t=e^{-t}\sum_{k\ge1}\frac{t^k}{k!}f_k,\qquad h_t=g_t/(1-e^{-t}).
\]
The density h_t converges uniformly to 1 (bounded first terms and uniform Fourier mixing). The nonzero Fourier coefficients of g_t are e^{-t}(e^{t\phi_j}-1). To obtain the uniform Fourier residual even for merely bounded f, split the series at k=1:
\[
g_t-(1-e^{-t})=te^{-t}(f-1)+\sum_{j\ne0} e^{-t}(e^{t\phi_j}-1-t\phi_j)e^{-2\pi i jx}.
\]
For all z complex, |e^z-1-z|≤(|z|²/2)e^{max(Re z,0)} by integral Taylor remainder. The last series is absolutely convergent from sum |phi_j|². If rho>0, maxima are finite and the remaining real parts bounded by some rho'<rho, possibly 0 chosen as upper bound. This implies
\[
h_t-1=e^{-at}\sum_{j:\Re\phi_j=\rho}
    \exp(i t\Im\phi_j-2\pi i jx)+o(e^{-at})
\]
uniformly, as t→∞ (the remainder at most C(1+t²)e^{-(1-\rho')t} plus finite low-mode O(e^{-t}) terms). The sum is real because conjugate symmetry. Its Haar squared norm =M and sup ≤M irrespective of phases. If rho=0 or all real parts≤0, the same Taylor bound gives ||h_t-1||_infty≤C(1+t²)e^{-t}, sufficient even when the maximum not attained. If 0<rho<1/2, a>1/2 and the dominant formula simply gives a negligible contribution at t≈log N.

Let t=n_N/N. The N independent Poissonized endpoints have singular mass 1-w_N where w_N=(1-e^{-t})^N, supported on at least one coordinate equal to initial zero, Haar-null. On the complement the density relative to Haar is w_N prod_{i≤N}h_t(x_i). The mass common to Haar and this law is exactly
\[
\mathbb E_0 \min\{1,w_N\prod_{i=1}^N h_t(U_i)\},
\]
where U_i iid Haar; TV equals one minus this overlap. This expression accounts for both the never-updated atom and all small continuous residuals.

For t=max(1,1/(2a))log N+s+o(1), w_N tends to w(s) in statement. Set u_t=h_t-1 with integral zero, sup→0, and v_N=N∫u_t². The Fourier estimates give v_N→v(s) and uniform small sup, including v=0. Under Haar independent coordinates, triangular bounded-array CLT (or Chebyshev if v=0) gives sum u_t(U_i)⇒N(0,v). Moreover sum u_t(U_i)²→v in probability, since its variance ≤||u_t||_infty² v_N→0. Taylor log(1+u)=u-u²/2+O(||u||_infty u²) uniformly for large t. Hence the log density sum tends to sqrt(v)G-v/2. The overlap function is bounded continuous of this log variable and w_N, yielding the claimed Poissonized profile. For w=1, Gaussian integration gives 1−E min(1,e^{sqrt(v)G-v/2})=2 Phi(sqrt(v)/2)−1. No moment bound on likelihood ratios is needed.

The same argument for f_k after full sequential sweeps uses
\[
f_k-1=r^k\sum_{j:|\phi_j|=r}(\phi_j/r)^k e^{-2\pi ijx}+o(r^k)
\]
uniformly by the strictly smaller second modulus and absolute Fourier convergence. Thus Haar squared norm squared of residual is (M_s+o(1))r^{2k}, and the Gaussian overlap calculation gives the stated lattice profile. Leading cutoff before the window at all individual chain counts in the labeled chain follows by monotonic TV and the completed-sweep bounds. For compact-start unlabeled partial sweeps choose a maximal-modulus mode j whose coefficient is not negative real, if such a mode exists. If a fraction theta of the coordinates have received k+1 updates and the rest k, the symmetric empirical complex Fourier sum has expectation
\[
N \phi_j^k(1-\theta+\theta\phi_j).
\]
Its variance (mean squared complex modulus centered) is at most N by independence, and under Haar its mean is zero and variance N. The segment from 1 to phi_j omits zero by the hypothesis, so the expected modulus is at least C N r^k uniformly in theta. Chebyshev shows that before (1−epsilon)b_N sweeps the unlabeled TV tends to one uniformly in partial completions. Upper bound after (1+epsilon)b_N follows by labeled contraction. This criterion includes every centered Gaussian (positive coefficients) and every uniform (0,lambda) noninteger length, since the imaginary part of any nonzero coefficient at positive j is sin²(pi j lambda)/(pi j lambda)>0. The test by modulus is also invariant under common rotation. For arbitrary translated laws a negative real coefficient could cancel in an intermediate sweep, so no all-partial-sweep unlabeled conclusion is asserted if every maximal mode is negative real. Complete-sweep results still hold.

## 4. Exact dePoissonization of random scan (conditional count LLT)

We prove a stronger comparison: for any t=t_N→∞ with t~c log N, c>0 fixed, and Nt integer, the labeled endpoint law of exactly Nt random scans has TV distance o(1) from its Poissonized product law. This is not the invalid claim that concentration of the random clock plus monotonic TV alone proves both bounds.

Let independent (K_i,X_i) have the single-coordinate Poissonized joint law. Conditional on sum K_i=Nt, the counts are multinomial with Nt trials, each coordinate probability 1/N. Given counts, endpoint displacements independent. This is precisely the fixed-step chain, because random scan order commutes in each coordinate. For a single coordinate, conditional count law given X=x is, for Lebesgue-a.e. x,
\[
q_x(k)=p_t(k)f_k(x)/g_t(x),\quad k\ge1,\qquad q_x(0)=0,\quad
p_t(k)=e^{-t}t^k/k!.
\]
At x=0 (the atom), q_0=delta_0. All versions of densities chosen on a common full-Haar-measure set; position samples landing at zero through a positive number of jumps have probability zero. For large t, g_t bounded between 1/2 and a fixed upper bound (uniform convergence above). Hence q_x(k)≤C p_t(k) for k≥1 and q_x(k)≥c_0 p_t(k) for all k≥k0, uniformly in continuous x. Conditioned on endpoints, the K_i remain independent.

### Count conditioning changes the mean and variance negligibly

Let m_t(x)=E[K|X=x], v_t(x)=Var(K|X=x). For x≠0,
\[
|m_t(x)-t|\le C t e^{-c_1t}.
\]
Indeed subtract the zero-centered Pois(t) mean in the numerator:
\[
g_t(x)(m_t(x)-t)=t e^{-t}+\sum_{k\ge1}p_t(k)(k-t)(f_k(x)-1).
\]
The finitely many k<k0 contribution is polynomial times e^{-t}, and the rest bounded using ||f_k-1||∞≤C r^{k-2}; for r>0, sum p_t(k)(k+t)r^k=t(1+r)e^{-t(1-r)}. Choose any fixed c1 strictly below min(1,1-r) to absorb polynomial constants; r=0 is simpler. At atom m_t=0, mass e^{-t}. Since unconditional E m_t(X)=t,
\[
\operatorname{Var}(m_t(X))\le C t^2 e^{-c_2t}=o(t).
\]
Independence of endpoint coordinates gives for posterior total mean A_N=sum m_t(X_i)
\[
(A_N-Nt)/\sqrt{Nt}\to0
\]
in probability.

From q_x≤C p_t for continuous x and centered Poisson second/fourth moments E(K-t)^2=t, E(K-t)^4=3t²+t, one gets v_t(x)≤Ct and E_{q_x}|K-m_t(x)|³≤Ct^{3/2} by Cauchy–Schwarz and Jensen; for atom both are zero. Law of total variance gives E v_t(X)=t-Var(m_t(X))=t(1+o(1)); bounded v_t(x)/t and independence imply posterior total variance B_N=sum v_t(X_i) satisfies B_N/(Nt)→1 in probability. Posterior third absolute centered moments sum ≤ CNt^{3/2}, which implies normalized Lyapunov O(N^{-1/2}) whenever B_N comparable to Nt. This establishes conditional centered characteristic convergence to exp(-u²/2) after scaling by sqrt(Nt), in probability for each fixed u (indeed uniformly on compact u by elementary Taylor).

### Uniform characteristic domination and LLT

For any continuous endpoint x, set chi_x(theta)=sum_k q_x(k)e^{ik theta}, theta∈[-pi,pi]. There is universal (for fixed f) c_3>0 for large t such that
\[
|\chi_x(\theta)|\le \exp[-c_3\min(t\theta^2,1)].
\]
Here are details avoiding any assumption about high-frequency posterior smoothness. With independent K,L of law Pois(t), q_x≥c0 p_t on k≥k0 yields
\[
1-|\chi_x(\theta)|^2\ge c_0^2
 E[(1-\cos(\theta(K-L)))\,1_{\{K,L\ge k0\}}].
\]
For |theta|≤1/(A sqrt t) with fixed large A, restrict K,L to an event of probability uniformly positive on which sqrt t≤|K-L|≤A sqrt t and both K,L≥k0. This event follows for all sufficiently large t by independent centered normalized Poisson CLT (difference has continuous nondegenerate Gaussian limit; discarded finite counts probability exponentially small). Then |\theta(K-L)|≤1 and 1−cos≥const theta²(K−L)², yielding >=c t theta². On the complement range |theta|≥1/(A sqrt t), exact full expectation is 1−exp[-2t(1−cos theta)]≥c_A>0 uniformly on [-pi,pi], using 1−cos theta≥2 theta²/pi². Discarded small-count pairs have contribution ≤4 P(Pois(t)<k0)→0. Combine and use sqrt(1-z)≤e^{-z/2}. Atoms have characteristic modulus 1.

With probability tending to one at least N/2 endpoint coordinates are nonatom (their atom probability e^{-t}→0). On that event the total conditional characteristic is dominated by
\[
\exp[-c_4 N \min(t\theta²,1)].
\]
Fourier inversion at integer m=Nt gives exact conditional probability of sum K_i=m. Change variables u=theta sqrt(Nt). On |u|≤sqrt N the bound is exp(-c_4u²). The remaining integral after scaling has size at most 2pi sqrt(Nt)e^{-c_4N}→0 because t~c log N. Conditional centered Fourier expansion from preceding Lyapunov estimate has limit exp(-u²/2) on each compact in probability. The factor exp[-i(m-A_N)u/sqrt(Nt)] tends to one in probability, and the bounded Gaussian envelope controls tails. Thus Fourier inversion and dominated convergence in probability give
\[
\sqrt{Nt}\,P(\sum K_i=Nt\mid X_1,\ldots,X_N)
\ \longrightarrow\ (2\pi)^{-1/2}
\]
in probability. More formally, from any subsequence extract one along which posterior mean and variance convergence and nonatom event hold almost surely; deterministic Lyapunov and the displayed integrable bound then yield the limit along it, proving convergence in probability for the original sequence. Stirling gives the same asymptotic unconditionally because sum K_i~Pois(Nt). Consequently the nonnegative likelihood ratio of fixed-count endpoint law to Poissonized endpoint law is
\[
R_N(X)=P(\sum K_i=Nt\mid X)/P(\sum K_i=Nt)\to1
\]
in probability. Its expectation is exactly one. Therefore E|R_N−1|=2 E(1−R_N)_+→0 by bounded convergence in probability. This proves TV o(1) without hidden uniform-integrability conditions. Pushforward to unlabeled configurations preserves o(1), and compact start permutation invariance ensures actual profile equality as above. Apply at t=n_N/N to finish random-scan theorem.

## 5. Concrete source consequences and limits

For wrapped centered Gaussian, coefficients e^{-2pi²sigma² j²} positive, M=M_s=2. The random scan constant equals max(1,1/[2(1-e^{-2pi²sigma²})]); the exact phase boundary sigma²=log2/(2pi²) separates Gaussian from coupon and at equality has overlap product e^{-e^{-s}} times Gaussian likelihood with variance 2e^{-s}. In sequential full sweeps r=e^{-2pi²sigma²}, leading number of updates N log N/(4pi²sigma²), not O(N). For uniform lengths on (0,lambda), phi_j=e^{pi i j lambda} sin(pi j lambda)/(pi j lambda), so both random and sequential constants are explicitly computable via their real-part and modulus maxima (finite whenever positive maxima attained); integer lambda produces Haar and matches exact prior coupon/full-sweep theorem. For every fixed noninteger lambda, r>0 and completed-sweep cutoff logarithmically diverges. An arbitrarily large but fixed sigma or lambda can give very small positive sequential coefficient, masking the asymptotic log factor at moderate N; no assertion for length distributions varying with N.

In sequential source, the precise correction is full-sweep factored TV and the centered Gaussian and unshifted uniform counterexamples for arbitrary chain time. For random assignment it is the exact fixed-count profile for all bounded wrapped densities, including pure-coupon regime where fixed-m heuristic happens to have the right leading order but not generally its proposed correction. We do not claim every mathematical reading of source least-moved statement is false for every distribution. The same Gaussian Fourier mode test remains valid for compact configurations quotiented by global rotation if using empirical modulus, but the exact profiles are for the actual point configuration/origin convention of source Eq7–8. No assertion on nonuniform rotational observables, discrete forward Metropolis, simultaneous vanishing chain length, or hardware. 
