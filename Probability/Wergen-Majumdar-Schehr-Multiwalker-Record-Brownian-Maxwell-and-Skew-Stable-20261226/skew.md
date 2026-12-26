# Multiple-walk records in general skew stable domains: a universal positivity-parameter family

**Current verification status (26 December 2026):** two independent cold mathematical audits passed. Exact frozen source SHA256 `fba36c0a2e5e82dd2e3da02b1fa8e7709e61ad2d3ee3ee542ff37bcd42f5df7f`; editorial status update only, mathematical proofs unchanged. External acceptance and novelty provisional.

Companion to Wergen–Majumdar–Schehr (WMS) 2012, Phys. Rev. E86 011119, arXiv1204.5039, and the frozen symmetric Brownian/Maxwell theorem. This extends the heavy-tail law to continuous increments in a non-centered strictly stable domain of attraction, with positive jump tail and positivity parameter ρ strictly between 0 and1. It supplies an explicit generalized law in both iterated limits, exact finite-time infinite-walker generating function for strictly stable increments, and exact leading mean for the n-first order. It includes some constant-drift regimes, not the whole drift problem (WMS §VII future question). Prior classical single-walker drift regimes in Majumdar–Schehr–Wergen, J Phys A45 (2012)355002 DOI10.1088/1751-8113/45/35/355002, are credited; this concerns multiple walkers and the global record count, not a new single-walk theorem. Exact skew stable meander/supremum density tail prior Doney–Savov (2010), arXiv1001.4872, Prop17, critical to prefix control. Chaumont–Doney (2010), arXiv0903.3705, Theorems1,2,6 and Cor1, supply local time and meander limits. Conventional exact searches for multiple-walker record law, skew stable positivity parameter/Mittag–Leffler and drift found WMS original and single-walker related work; no matching multiple-walker family. Priority provisional, independent two independent cold mathematical audits passed.

## 1. Statement

Let iid continuous increments ξ have spatial norm b_n>0 such that the uncentered random walk S_{\lfloor nt\rfloor}/b_n converges in J1 to a nondegenerate strictly stable Lévy process X of index α∈(0,2) with positive jumps and positivity ρ=P(X_1>0)∈(0,1). This includes asymmetric two-sided stable laws, spectrally positive α>1, Cauchy with constant linear drift (α=1 self-similar location family), and subcritical drifts negligible in scaling, but excludes subordinators and deterministic drift dominating the stable scaling. In particular no centering of trajectories is allowed: summands may have drift only if the stated uncentered stable convergence holds. Here strictly stable process means X_t has the law of t^{1/α}X_1 (including α=1 Cauchy-plus-linear-location). Define the temporal ladder normalization
\[
a_n=\exp\left(\sum_{k≥1}\frac{e^{-k/n}}{k}\Pr(S_k>0)\right).
\tag{1}
\]
It is regularly varying of index ρ and tends to infinity. For exact strictly stable increments, \(a_n=(1-e^{-1/n})^{-\rho}\sim n^\rho\). For N independent walkers and their strict global upper record count R_{n,N} excluding the initial record, the fixed-N process has limiting functional (as in symmetric main)
\[
R_{\lfloor nt\rfloor,N}/a_n\Rightarrow
\mathcal R_N(t)=\sum_i\int_{(0,t]}\mathbf1\{U_i(s)>\max_{j\ne i}U_j(s)\}\,dL_i(s)
\tag{2}
\]
with independent stable processes, their running suprema U_i and their normalized continuous ladder local times L_i. Convergence in law to continuous nondecreasing path, and moments of every fixed power for fixed N.

There is a nonnegative universal random variable Z_ρ depending only on ρ, not α or stable scale or other details, such that
\[
\boxed{\lim_{N\to\infty}\lim_{n\to\infty}\mathcal L(R_{n,N}/a_n)
=\lim_{n\to\infty}\lim_{N\to\infty}\mathcal L(R_{n,N}/a_n)
=\mathcal L(Z_\rho).}
\tag{3}
\]
The moments and Laplace transform are
\[
E Z_\rho^k=\frac{(1/\rho)_k}{\Gamma(1+k\rho)},\quad k=0,1,2,\ldots,\qquad
E e^{-sZ_\rho}=\sum_{k≥0}\frac{(1/\rho)_k(-s)^k}{k!\Gamma(1+k\rho)},\quad s≥0.
\tag{4}
\]
Here (x)_k=x(x+1)...(x+k−1), with (x)_0=1. The transform is a Prabhakar-type Mittag–Leffler function (standard named power series, not claim a new special function). The first moment in the n-first order also converges to \(1/(\rho\Gamma(1+\rho))\); reverse order all moments converge. No universal arbitrary simultaneous full limit, or all high moments in the n-first large-N outer limit, asserted. At ρ=1/2, (4) is the Maxwell law of symmetric main. For exact strictly stable increments, the reverse order additionally has origin-inclusive finite-n generating function
\[
\boxed{\sum_{n≥0} t^n\lim_{N\to\infty}E z^{1+R_{n,N}}
=\frac{z}{[1-z+z(1-t)^\rho]^{1/\rho}}.}
\tag{5}
\]

## 2. Temporal normalization and one-walk records

Uncentered stable DOA implies p_k:=Pr(S_k>0)→ρ by convergence at continuity point0. For any c>0 the log ratio a_{cn}/a_n from (1) is sum of (e^{-k/(cn)}−e^{-k/n})p_k/k (round integer indices if desired). The coefficients all have the same sign; sum of their absolute values equals the absolute difference of −log(1−e^{-1/(cn)}) and −log(1−e^{-1/n}), tending to |log c|. Finite initial k terms vanish, while the remaining p_k−ρ are uniformly small after a sufficiently large fixed k. This proves a_{cn}/a_n→c^ρ and hence regular variation and divergence. a_n is nondecreasing in n directly from (1).

By strict ascending ladder epoch fluctuation identity (Fristedt formula as in Chaumont–Doney Eq(3.3) and proof of Thm1), for first strict record waiting time T_1,
\[
1-E e^{-T_1/n}
=\exp\left(-\sum_{k≥1} e^{-k/n}p_k/k\right)=1/a_n.
\]
The waiting times between strict records are iid by strong Markov (defect absent here since a_n→∞). If R_{n,1}≥k, their sum T_k≤n, so
\[
\Pr(R_{n,1}≥k)\le e(E e^{-T_1/n})^k\le e\,e^{-k/a_n}.
\tag{6}
\]
Therefore normalized counts have uniformly bounded every positive moment, and a uniform exponential moment at any fixed exponent θ<1; in particular UI of every fixed power. One-walk normalized record count tends to H_ρ, the inverse ρ-stable subordinator of Laplace exponent q^ρ evaluated at1. This follows either from Chaumont–Doney ladder local time invariance (normalization (1)), or directly: \(a_n(1-E e^{-qT_1/n})=a_n/a_{n/q}\to q^\rho\), so sums over floor(a_n u) iid waiting times divided by n converge to stable subordinator with Laplace exponent u q^ρ. Inverting at level1 gives H_ρ. Its moments are
\[
E H_\rho^k=k!/\Gamma(1+\rho k).
\tag{7}
\]
Indeed if \mathcal T_u is this subordinator and inverse L_t, then \Pr(L_t>u)=\Pr(\mathcal T_u<t) up to immaterial equality events. Integrating against e^{-qt}, then u^{k−1}, gives ∫_0∞e^{-qt} E L_t^k dt = k!q^{-1-kρ}; scaling L_t\stackrel d=t^\rho L_1 gives (7). Bound (6) proves convergence of all fixed moments.

In particular for fixed N the sum of individual counts dominates global count and gives moment UI. The proof of (2) is exactly the same as symmetric main §2: CD local time convergence with normalization (1), 0 regular both signs for stable ρ∈(0,1), running supremum preserves J1, and Doney–Savov's continuous marginal supremum density for positive-jump non-subordinator makes tie sets dL_i-null by conditioning and Fubini. The integral identity uses no symmetry. The quantile-coupling varying-measure argument gives process convergence to continuous limit. For each fixed N the spatial norm b_n and the details of p_k affect only a_n and the common stable spatial scale; the law in (2) equals that from exact iid increments X_1 of the same stable limiting process, with normalization n^ρ. For justification of normalization independence, CD normalizes limiting ladder process by Laplace exponent at unit temporal argument equal to1, and (6)–(7) identify the same one-walk temporal inverse independent of positive spatial scaling. Here we may choose exact same stable prototype law, not just its index. Thus fixed-N mean in this normalization can be computed using exact stable increments.

## 3. Exact large-N mean constant for controlling early prefix

Let increments be exact iid X_1, so S_m\stackrel d=m^{1/α}X_1 and p_m=ρ. The time-reversal record formula (source WMS Eq15 derivation, which does not require symmetry) gives
\[
\Pr(\text{global record at }m)
=Nq_m^+ E[F_m(V_m)^{N-1}],
\tag{8}
\]
where q_m^+=Pr(S_j>0,1≤j≤m), V_m=m^{-1/α}S_m conditioned on that positivity event, and F_m is the CDF of the normalized running maximum of an unconditioned walk. Time reversal here is reversing the order of identically distributed increments, not negating them: S_m>S_j for every j<m iff all partial sums of the reversed increments are positive. Conditional on its endpoint x>0, every other trajectory must have maximum below x. Ties have zero probability. General Sparre Andersen exponential identity gives Σ q_m^+ t^m=(1−t)^{-ρ}, since p_k=ρ; hence q_m^+∼m^{ρ−1}/Γ(ρ).

Chaumont–Doney Theorem6 gives meander path convergence conditioned on nonnegative steps; continuity of increments makes positive equivalent except time0. Thus V_m converges to X's time1 positive meander endpoint with density \tilde p(x). Meanwhile F_m converges uniformly to F, the continuous CDF of X's supremum U(1), by invariance and continuity. Consequently for every fixed N the expectation in (8) tends to ∫_0∞\tilde p(x) F(x)^{N−1}dx. Summing (8) up to n and using the power asymptotic q_m^+ yields
\[
E R_{n,N}/n^\rho\to c_N=
\frac{N}{\Gamma(1+\rho)}\int_0^\infty \tilde p(x)F(x)^{N-1}dx
\tag{9}
\]
for strict stable increments, and the same c_N for general domain-of-attraction increments with a_n in place of n^ρ by fixed-N moment/UI equality in (2).

Crucially Doney–Savov arXiv1001.4872 Proposition17 proves, for every strictly stable process with positive jumps and not a subordinator,
\[
m(x)\sim \rho\,\tilde p(x)\sim A x^{-1-\alpha}\quad(x\to\infty),
\tag{10}
\]
where m(x)=F'(x). Our hypotheses 0<ρ<1 and positive jumps are within this theorem's scope. This implies
\[
\boxed{c_N\to \frac1{\rho\Gamma(1+\rho)}.}
\tag{11}
\]
Indeed for x≥M sufficiently large, \tilde p/m between 1/ρ±ε, and N m(x)F(x)^{N−1} integrates there to 1−F(M)^N. The part x<M contributes at most N F(M)^{N−1} (since \tilde p integrates to1), tending to zero because F(M)<1. Let ε→0. No unproved uniform ratio estimate near0 needed. This gives a bounded early-prefix coefficient in the required order; in symmetric ρ=1/2 it recovers WMS mean constant 4/√π by an independent route using established meander asymptotics.

## 4. Skew stable large-jump coupling: checking the only new obstacle, truncated drift

The heavy-tail proof in symmetric main §4 applies with positive-extreme intensity determined by the positive tail, because the uncentered stable DOA with α<2 and positive jump component implies tail regular variation: b_n regularly varying with index1/α, m Pr(ξ>b_m x)→c_+ x^{-α} with c_+>0, and m Pr(|ξ|>b_m x)→(c_++c_−)x^{-α}. A vanishing negative tail constant is allowed. Choose B=B_{Nn} normalized by Nn Pr(ξ>B)→1; it is asymptotically a positive constant times b_{Nn}. PPP positive jumps, row collision probability O(1/N), time collision O(1/n), and residual coupling to original increments exactly as in main. For clarity the uniform small-jump remainder must now include a deterministic drift, since increments need not be symmetric. For fixed η>0 put
\[
T_{i,k}=\sum_{j≤k}\xi_{ij}\mathbf1_{\{|\xi_{ij}|≤\eta B\}},\qquad
\beta_{\eta B}=E[\xi\mathbf1_{\{|\xi|≤\eta B\}}].
\]
Centered truncated increments have variance ≤E[\xi²;|\xi|≤ηB]. The same Kolmogorov bound gives probability ≤Cγ^{-2} η^{2−α} in limsup that max centered |T_{i,k}−k β_{ηB}| exceeds γB. We prove
\[
n|\beta_{\eta B}|/B=O_\eta(1/N)
\tag{12}
\]
for fixed η, including α=1 without an unverified finite-mean assumption.

Let M=Nn. By uncentered stable DOA, S_M/B is tight. At cutoff B, decompose S_M into centered truncated sum, deterministic M β_B, and sum of jumps |ξ|>B. The centered sum divided by B is tight by variance bound and Karamata (M E ξ²1_{≤B}/B²=O(1)); the large-jump sum divided by B is tight because its number has bounded mean, maximum absolute scaled mark has uniformly vanishing upper tail (union bound and tail regular variation), and absolute total is bounded by number times maximum. Therefore deterministic M β_B/B is bounded: otherwise subtracting two tight random variables from tight S_M/B would yield an unbounded deterministic sequence. The change from B to ηB satisfies
\[
(M/B)|\beta_B-\beta_{\eta B}|
\le M\Pr(|\xi|>\eta B)=O_\eta(1)
\]
for 0<η≤1. This establishes (12). Thus for fixed η and N→∞ the drift displacement in each row over n steps is negligible compared to B. Combined with centered variance and η→0 it gives the same uniform staircase approximation as symmetric case, with γ replaced by a fixed factor if needed.

All remaining late-epoch details of the symmetric main carry over literally: reverse record times of iid per-time maxima uniform by rank; above any small positive mark threshold Poisson convergence ensures the last K leading jump heights and gaps are positive and separated on a high-probability event; no row has two macroscopic jumps with high probability; the actual leading row at all times in those epochs equals jump owner, the switch is an actual record, and residual small steps give exact within-row records. Conditional on entire large mask and its values, winner row identities and lengths are measurable whenever all selected above threshold, and their distinct-row residual increments are iid truncated; TV coupling to original law on at most Kn variables costs O_\eta(K/N), not conditional on small-deviation event. This gives convergence in joint n,N for actual late K-epoch record sum to the ideal independent segment count.

Temporal scaling now uses a_n rather than √n. For epoch fractions P_r=(1−U_r)∏_{j<r}U_j in reverse uniform stick breaking and length \ell_r, regular variation gives a_{\ell_r−1}/a_n→P_r^ρ jointly in distribution for fixed K (positive P_r a.s.; uniform convergence on compact positive fractions, extend by tightness). The one-walk limit (7) under independent length-conditioned copies therefore proves
\[
(\text{actual counts in last K epochs})/a_n
\Longrightarrow Z_{\rho,K}=\sum_{r≤K}P_r^\rho H_{\rho,r}
\tag{13}
\]
for all joint n,N→∞, with iid H_ρ independent of U's. There is no residual conditioning bias, exactly as in symmetric proof.

## 5. Ordered limits and complete law

The prefix omitted in (13) is R_{J_K−1,N}; if J_K−1≤δn it is bounded by R_{\lfloorδn\rfloor,N}. By (9)–(11), for any ε>0,
\[
\limsup_{N\to\infty}\limsup_{n\to\infty}
\Pr(R_{J_K-1,N}>\epsilon a_n)
\le\Pr(\prod_{r≤K} U_r>\delta)+\frac{\delta^\rho}{\epsilon\rho\Gamma(1+\rho)}.
\]
Indeed Markov and a_{\lfloorδn\rfloor}/a_n→δ^ρ in the inner n-limit. First take δ small, then K large. The sum in (13) converges in L¹ because E P_r^ρ=(1/(1+ρ))^r and E H_ρ finite. Thus source n-first order converges weakly to \(Z_\rho=\sum_{r≥1}P_r^\rho H_{\rho,r}\). Fixed-N weak inner limits exist by (2). The source n-first mean itself tends to (11), which equals E Z_ρ directly by summing the geometric expectation.

For fixed finite n and N→∞, the same PPP across fixed discrete time columns and truncated drift (12) show the exact independent-segment construction of symmetric main: a uniform permutation of n time maxima, ordinary independent record counts (now with original skew law) within segments, plus the global origin. Let Y_n denote this limiting count including origin. The reverse recursion is \(Y_0=1,\quad Y_n\stackrel d=Y_{J-1}'+A_{n-J}'\), where J uniform 1,...,n and conditional copies independent, A_m includes origin. Its finite n law holds for all increments under assumptions, not necessarily exact strict stable.

For the strictly stable case, single-walk strict record waiting-time generating function is f(t)=1−(1−t)^ρ by fluctuation identity. The unfinished waiting survival generating function is (1−f(t))/(1−t)=(1−t)^{ρ−1}. Hence
\[
G(t,z)=\sum_{m≥0}t^m E z^{A_m}=
\frac{z(1-t)^{\rho-1}}{1-z+z(1-t)^\rho}.
\]
The uniform last-maximum recursion gives ∂_t F=FG for F=Σ t^n E z^{Y_n}, initial F(0,z)=z. Integrate with y=(1−t)^ρ: F(t,z)=z[1−z+z(1−t)^ρ]^{-1/ρ}, proving (5). At z=1 the k-th derivative has leading term \((1/\rho)_k(1-t)^{-1-\rho k}\): write F=z y^{-1/\rho}[1−(z−1)(1−y)/y]^{-1/\rho} and differentiate. Remaining terms are finite linear combinations of smaller powers. Standard coefficients of (1−t)^{-a} therefore give \(E Y_n^k/n^{\rho k}\to (1/\rho)_k/\Gamma(1+\rho k)\), including ordinary rather than factorial lower powers. These moments determine the distribution, since the exponential series \(\sum E Z^k s^k/k!\) has infinite radius (ratio from Gamma functions decays like k^{-ρ}, times fixed |s|). Tightness and next higher moment bounds give moment method. Consequently this strict stable reverse limit has (4).

For every other law with the same ρ, the reverse limit has the same stick representation Z_ρ and all moment convergence, by a uniform tail bound for the ideal segments. For any q≥1, (6) gives \(\|A_m\|_q≤C_q a_{m+1}\) (a_1>0 and origin term absorbed). Potter's bound for monotone regularly varying a_n (index ρ) gives \(a_\ell/a_n≤C(\ell/n)^{\rho/2}\) for integers 1≤\ell≤n, extending over finitely many small \ell by increasing C. Let m_j be integer remaining prefix size after j uniform reverse reductions, m_0=n, m_{j+1} uniform on {0,...,m_j−1} for m_j>0 (absorbed at0). For every s>0, E[m_{j+1}^s|m_j]≤m_j^s/(1+s) by the left Riemann sum for x^s. The j-th segment length ℓ_j=m_{j-1}−m_j≤m_{j-1}. Its normalized L^q norm in unconditional mixture obeys
\[
 \|A_{\ell_j-1}/a_n\|_q
 \le C_q (E[(\ell_j/n)^{q\rho/2};\ell_j>0])^{1/q}
 \le C_q (1+q\rho/2)^{-(j-1)/q}.
\]
Set missing terms to zero. Minkowski and a summable geometric tail bound control all omitted ideal segments after K uniformly in n in every L^q. The global initial record 1/a_n disappears. For any fixed K its segment fraction/count joint convergence already gives (13) for the ideal model as n→∞, with all fixed moments by the q+1 bound. Hence reverse full limit is precisely Z_ρ (and all moments). In particular this identifies strict stable generating-function limit with Z_ρ and justifies (4) for all increments under the assumptions. For real s≥0 interchange series with expectation by the whole exponential moment bound from (4), or monotone convergence of the absolute series followed by signed convergence. The normalized limiting law is uniquely determined.

## Scope

This extension establishes a universal family indexed by positivity ρ, including source symmetric law ρ=1/2, skew stable positive-jump non-subordinators and uncentered stable domains with possible slowly varying temporal normalization. It covers a linear shift of Cauchy and smaller drifts in stable scaling, not general deterministic drift dominated cases or spectrally negative stable laws with no positive jumps (where the one-big-positive-jump mechanism fails). It uses Doney–Savov's existing tail ratio and standard CD meander/local time invariance, and single-record renewal prior. Both iterated orders complete, no arbitrary simultaneous full limit or external peer review/priority claim.