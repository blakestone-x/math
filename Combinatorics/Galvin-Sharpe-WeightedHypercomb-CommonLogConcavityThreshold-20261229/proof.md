# Uniform eventual strict log-concavity for all weighted hypercombs with weights bounded below, including the full integer domain

Private candidate 29 Dec 2026. Full source-specific threshold strengthening: Galvin–Sharpe AJC94(1) 2026 Thm1.7, Note1.9/Q1.10(4), https://academicweb.nd.edu/~dgalvin1/pdf/journal/linear-hyperpaths_J.pdf. Mandatory exact prior OPENAI Codex GPT-6-Astra, *Eventual Strict Log-Concavity of Weighted Linear Hypercombs*, aiXiv.260910.000002v1.0, 10 Sep 2026, https://aixiv.science/pdf/aixiv.260910.000002v1.0.pdf, Thm1/Cor2 already proves every fixed positive weight pair, via fixed-index and tilted J0,J2 integrals; Prop3 pp2 explicitly says no common threshold for all positive weights but does not rule out common integer-domain threshold. Our NEW scope is uniformity over arbitrary weight pair (s,t)∈[c,∞)^2 for ANY fixed c>0, with no ratio upper bound. This includes every positive integer pair, uniform or not. General all-fixed-pair theorem and Fourier technique credited to exact prior. New high-variance normalized factor argument plus low-variance plateau Poisson limit and private-only coefficientwise comparison. Specialized external priority gate and dual hard cold audits required. No all-length claim, no formal verification, no explicit effective threshold.

## Theorem and model

For every c>0 there is N_c<∞ such that, for every s,t≥c and n≥N_c, weighted hypercomb polynomial C_n has all positive coefficients of degrees 0..2n+1 and
 c_{n,k}² > c_{n,k−1}c_{n,k+1}>0 for all 1≤k≤2n.
In particular a common threshold works on the entire positive integer domain, including arbitrarily disparate spine and tooth uniformities. For integers s=ℓ−2≥1, t=m−1≥1 this is exactly the strong independent-set polynomial on spine edges of size ℓ and teeth of size m. The prior's small-weight obstruction is respected: N_c may depend on c and diverge as c↓0. For uniform ℓ≥3 (`s=t−1`), this also implies the earlier finite possible-exception reduction across (n,ℓ) because rescaling and ℓ→∞ yields binomial for each fixed n; for independently unbounded s,t, no finite-discrete-exception conclusion asserted.

Use exact prior recurrence (aiXiv Eq1):
 a=(1+sx)(1+tx), b=x(1+tx),
 C_0=1+(t+1)x, C_1=(1+tx)(a+2x),
 C_n=a C_{n−1}+b C_{n−2}.
Weighted model: n+1 spine vertices of weight1 in path, each spine edge has one effective private vertex of weight s, each tooth one private vertex of weight t. Strong independent sets contain at most one endpoint/private vertex per hyperedge. All coefficients positive from all private choices; degree2n+1. Setting a positive integer private weight equals that many choices, hence integer interpretation exact.

Throughout all implicit constants may depend on c>0, not s,t,n or radius.

## 1. Uniform analytic estimates with actual tilted variance scale

Fix r>0. Let p_s=sr/(1+sr), p_t=tr/(1+tr), V=p_s(1−p_s)+p_t(1−p_t)>0. Define
 h=b/a² = r/[(1+sr)^2(1+tr)] ≤ (1/s)p_s(1−p_s) ≤ V/c
and h≤1/(4c). Characteristic roots λ=a f(h), μ=a(1−f(h)), f(h)=(1+sqrt(1+4h))/2, on positive radius. Exact decomposition C_n=G λ^n+G_- μ^n, G=(C1−μ C0)/(λ−μ), G_-=C0−G, λ−μ=a(2f−1). Here and below use same functions at complex z near r.

On z=r e^{iu}, |u|≤δ for a small fixed δ depending on c, define analytic branches. The normalized factors (1+s z)/(1+sr)=1−p_s+p_s e^{iu}, similarly t, are within O(|u|) of1 uniformly in probabilities and bounded away from0. Their logarithmic derivatives of every fixed order ≥2 are O(p_j(1−p_j)) uniformly, since the derivative rational functions have numerator divisible by p_j(1−p_j) (vanish at p_j=0,1) and uniformly nonzero denominators. The first derivatives bounded. Then h(z)=h(r) e^{iu}/[(1−p_s+p_s e^{iu})²(1−p_t+p_t e^{iu})], has all fixed-order u derivatives O(h(r)), and h(z)=h(r)+O(h(r)|u|). Since real h ranges in compact [0,1/(4c)], choose δ so discriminant 1+4h(z) lies in right half-plane bounded away from0, f bounded and nonzero, log f derivatives bounded analytic; derivatives of log f(h(z)) of every positive order are O(h(r)). Hence for K(w)=log λ(e^w), w=log r,
 K'(w)=p_s+p_t+O(V),
 |K^{(j)}(w+iu)|≤C_j V for j≥2 and |u|≤δ.
The second derivative has a matching positive lower bound K''(w)≥γV for γ defined below. Proof: prior's two-root Fibonacci factorization (Galvin–Sharpe Eq28–30) writes C_n as two nonnegative summands, one includes C1 and the other C0 b, each n/2+O(1) factors a²+4by (0≤y≤1) and possibly a. For any such factor, tilted law is mixture with first component a² and weight 1/(1+4hy)≥1/(1+1/c)=:γ>0. The law of a² is sum of 2 Bernoulli(p_s) and 2 Bernoulli(p_t), variance2V. Thus every factor variance≥2γV, each summand independent product has ≥(n−O(1))γ V, and mixture variance same lower. For fixed s,t,r, dominant decomposition implies (log C_n(e^w))''/n→K''(w) as n→∞, since λ positive dominant and G>0 locally, with derivative remainder exponential. Thus K''≥γV uniformly in all parameters.

Uniform amplitude: algebraic formula
 G(z)/(1+t z) = [1+2z/a(z)+(f(h(z))−1)(1+z/(1+t z))]/[2f(h(z))−1].
At real r this is bounded above and below by constants because r/a≤1/s≤1/c, r/(1+tr)≤1/c, f in compact and numerator≥1. All normalized functions have uniformly bounded derivatives on small fixed arc by same denominator bound. Thus G(r)≈1+tr, G(re^{iu})/G(r)=1+O(|u|) uniformly. Also |G_-(re^{iu})|≤C G(r), and |μ(re^{iu})|/λ(r)≤q<1 uniformly shrinking δ (at real h compact, ratio=(f−1)/f<1; λ(z)/λ(r)=1+O(u) uniformly). These statements need no global complex branches beyond the local arc.

## 2. Uniform all-angle bound

For |θ|≤π,
 |a(re^{iθ})|/a(r)
 = ∏_{j=s,t} sqrt(1−2p_j(1−p_j)(1−cosθ))
 ≤ e^{−V(1−cosθ)},   |b(re^{iθ})|≤b(r).
Let a'=a e^{−V(1−cosθ)}, so a'≥a/e since V≤1/2. Nonnegative recurrence with a', b and initial C0(r),C1(r) dominates |C_n(re^{iθ})| by induction. Its positive root Λ=(a'+sqrt(a'^2+4b))/2. Along real a'' from a' to a, relative log derivative d logΛ/d log a''=a''/sqrt(a''²+4b)≥d_c>0 (since b/a²=h≤1/(4c), a''≥a/e). Consequently Λ/λ≤exp(−d_c V(1−cosθ)). The corresponding negative root has modulus≤Λ; root separation Λ−μ'≥Λ. In explicit recurrence solution the two amplitudes are bounded by C(1+tr) independently, because C0≤(1+1/c)(1+tr), C1/a=(1+tr)(1+2r/a)≤(1+2/c)(1+tr), and Λ≥a/e. Therefore
 |C_n(re^{iθ})|≤C G(r) λ(r)^n exp(−d n V θ²)
uniform n,s,t,r,θ (1−cosθ≥2θ²/π²). This avoids any loss when ratio s/t diverges.

## 3. High-variance uniform strict LC by actual prior's tilted Fourier J0,J2 strategy

Take 1≤k≤2n−1. Since K''>0 and K' has limits 0,2 as r→0,∞ at each fixed positive s,t (degree a=2, b=2), choose unique r with K'=k/n. Write N=nV and D=nK''≈N. For real u∈[k−1,k+1] define
 J_j(u)=∫_{−π}^π θ^j C_n(r e^{iθ}) e^{−iuθ} dθ, j=0,2.
Both integrals real by conjugate symmetry. Claim for N sufficiently large by one c-dependent threshold, uniformly in all parameters, both are positive. On |θ|≤N^{-2/5}, Taylor dominant exponent
 n[K(w+iθ)−K(w)]−iuθ = −Dθ²/2 + i(k−u)θ + O(N |θ|³).
Uniform nonquadratic correction O(N^-1/5), and ratio G(re^{iθ})/G(r)=1+O(|θ|). Thus after multiplying θ^j and integrating inner arc, the real integral equals G(r)λ(r)^n times the positive Gaussian moment over that arc up to relative o(1), uniformly; absolute pointwise error ≤C(N^-1/5+N^-2/5) times nonnegative Gaussian integrand for j even. Negative root inner integral negligible compared full Gaussian moment because q^n and N≤n/2. Gaussian full moment ∼D^{−(j+1)/2}, tail outside inner arc exponentially small since D≈N; actual outer integral also exponentially small by §2, ≤C G(r)λ^n N^{−(j+1)/2}e^{-c' N^{1/5}}. Both J_j>0. Now J_0''(u)=−J_2(u) by differentiation under bounded integral. Real positive interpolant F(u)=r^{−u}J0(u)/(2π) equals coefficients at integer u by Cauchy and is strictly log-concave throughout [k−1,k+1], since (log J0)''=−J2/J0−(J0'/J0)^2<0. Thus desired adjacent-square inequality whenever N≥K_c. This is the exact method credited to aiXiv Lemma5, but its hypotheses have been proved with N=nV uniformly through the entire unbounded ratio domain.

## 4. Uniform fixed-index estimates at both endpoints

We will need uniformly strict LC for each finite set of k near left and deficits near right. Standard prior fixed-index Taylor method, with parameter-dependent rescaling.

Let M=max(s,t)≥c, m=min(s,t). For left polynomial replace x by x/M (adjacent-square ratios unchanged). Then normalized recurrence a=(1+(s/M)x)(1+(t/M)x), b=(x/M)(1+(t/M)x), C0=1+(t/M+1/M)x, C1=(1+(t/M)x)(a+2x/M). All coefficients bounded uniformly, s/M,t/M∈[0,1] with max=1, 1/M≤1/c. At zero λ=G=1, λ′=(s+t+1)/M≥1 and bounded, μ(0)=0. Uniform complex disk analytic Taylor of λ,G,μ follows from bounded coefficients and discriminant at0=1. For fixed k, [x^k]C_n=(n λ′)^k/k!(1+O_k(1/n)) uniformly in parameters: λ^n=exp(n log λ) Taylor polynomial in n with top n^k λ′^k/k!, G higher coefficients contribute degree≤k−1, μ^n has order≥n. Relative uniformity from λ′≥1. Therefore ratio of adjacent-square to neighboring product tends uniformly (k+1)/k>1 at each fixed k≥1.

Right reverse and normalize:
 P_n(x)=x^{2n+1}C_n(1/x)/(t(st)^n).
Recurrence A=1+(1/s+1/t)x+x²/(st), B=x²/(s²t)+x³/(s² t²), P0=(x+t+1)/t=1+1/t+x/t; P1=(1+x/t)[1+(s+t+2)x/(st)+x²/(st)]. Replace x by m x, preserving ratios. All coefficients bounded in c because m/s,m/t≤1, one equals1, m²/(st)≤1, m²/(s² t)≤1/c, m³/(s²t²)≤1/c, 2m/(st)≤2/c. P1(0)=1, A(0)=1, B(0)=0, so λ(0)=G(0)=1, μ(0)=0, λ′=m(1/s+1/t)∈[1,2]. P0(0)=1+1/t bounded, harmless to dominant G(0)=P1(0)/A(0)=1. Same uniform fixed-degree theorem proves strict LC at every fixed deficit d=2n+1−k≥1. The k=2n boundary (outside finite saddle) covered in particular.

## 5. Low-variance plateau: uniform strict LC by Poisson limits and coefficientwise error

Argue by contradiction: if no N_c exists, choose n→∞, s,t≥c and violating indices 1≤k≤2n. By §4 exclude bounded k or bounded right deficit along subsequences; by §3 may assume N=nV≤K (fixed finite constant). Thus at the chosen saddle r (finite since k=2n excluded), each p_j lies within O(1/n) of0 or1. As K'=p_s+p_t+O(V), if both tend0 then k=nK'=O(1), contradiction §4; if both tend1 then 2n−k=O(1), similarly. Passing subsequence, one tends1 and other0; necessarily p_M→1 and p_m→0 where M=max(s,t), m=min(s,t). Then n/(M r)=O(1), n m r=O(1), hence M/m≥c_1 n² (positive constant depends only K). Also k=n+O(1). In particular n/M→0 since m≥c.

Private-only polynomial B_n(x)=(1+s x)^n (1+t x)^{n+1}. We have coefficientwise
 B_n ≼ C_n ≼ (1+1/M)^{n+1} B_n.
Proof: choosing no spine vertices gives exactly B_n. For a fixed set J of chosen spine vertices, they are pairwise nonadjacent in the path. Its contribution is x^{|J|} times the private factors of unblocked edges/teeth (all other private choices forbidden, and choosing none has weight1). If M=t, each chosen vertex blocks its distinct own tooth, and coefficientwise x≼(1+t x)/t allows replacing its x by that missing private factor divided by M. If M=s, each chosen vertex blocks at least one incident spine edge (n≥1); no two such vertices share any incident edge because they are nonadjacent, so choose a different blocked edge for every vertex, and use x≼(1+s x)/s. Insert any remaining omitted factors (constant term1, nonnegative coefficients) to bound J-contribution by M^{−|J|} B_n. Sum over at most all subsets of n+1 vertices. This works for all positive real weights. Since n/M→0, every coefficient ratio C_n,k/B_n,k→1 uniformly in k, along this plateau sequence.

Let N_M be multiplicity of large-weight factor in B_n (n or n+1), N_m remaining multiplicity. Then d=k−N_M is bounded integer; take subsequence d fixed and large factor identity fixed. Choose fresh tilt y>0 at which the mean of baseline coefficient distribution equals exactly k; exists since B_n has positive degree2n+1 and Bernoulli-sum mean strictly increases from0 to2n+1. Put A=N_m m y/(1+m y), B=N_M/(1+M y). These are mean small-factor successes and large-factor failures, with A−B=d. Their product
 AB = N_m N_M (m y)/[(1+m y)(1+M y)] ≤ N_m N_M m/M = O(1).
Thus A,B both bounded (nonnegative, bounded difference and product), and pass subsequence A→a_*, B→b_* in [0,∞), a_*−b_*=d. Baseline tilted degree minus N_M has law X−Y with independent binomials X~Bin(N_m,A/N_m), Y~Bin(N_M,B/N_M). Hence it converges in distribution to independent Poisson(a_*)−Poisson(b_*), including zero parameters; e.g. elementary characteristic generating function, or direct binomial fixed-index probability with tail Markov. For integer-valued variables convergence gives probability at each fixed integer d±1 by intervals with half-integer boundaries.

Write p_j=P(Pois(a_*)−Pois(b_*)=j). Then p_d>0 and p_d²−p_{d−1}p_{d+1}>0. If both parameters zero, d=0 and delta distribution; if one zero, one-sided Poisson and d its integer mean, strict LC via factorial ratios (or boundary if parameter zero). If both positive, prove strict by Toeplitz convolution: Poisson sequences u_i on i≥0 and reflected v_i on i≤0 are log-concave with no internal zeros, hence their bi-infinite Toeplitz matrices T(u)_{ij}=u_{j−i} and T(v)_{ij}=v_{j−i} have all 2×2 minors nonnegative (iterate adjacent ratios over overlapping indices; boundary zeros preserve sign). Product is T(p) by convolution. Cauchy–Binet for rows0,1 and cols d,d+1 after finite truncation of intermediate indices, then limit (entries absolutely convergent), gives the central determinant as sum of nonnegative terms. It has a strictly positive summand from intermediate adjacent rows/columns r,r+1 with r=max(0,d): factors are u_r²−u_{r−1}u_{r+1}>0 and v_{d−r}²−v_{d−r−1}v_{d−r+1}>0 by exact Poisson factorial inequalities, with boundary zero convention. Thus strict.

Let baseline tilted probabilities at degrees k+j, j=−1,0,1 be P_j(n)=B_{n,k+j} y^{k+j}/B_n(y); they converge to p_{d+j}. For actual coefficients rescaled by same common normalization, Q_j(n)=c_{n,k+j} y^{k+j}/B_n(y) differs by multiplicative 1+o(1) uniformly, hence same limits. Therefore Q_0(n)^2−Q_{−1}(n)Q_1(n)→p_d²−p_{d−1}p_{d+1}>0. This contradicts the selected violation. This argument handles vanishing neighboring baseline probabilities without requiring relative probabilities to stay positive: relative coefficientwise comparison was uniform, and central limiting determinant positive. All actual coefficients positive regardless. Every possible violation sequence is ruled out, proving a uniform N_c.

## 6. Source and attribution

The precise fixed-pair result and the J0,J2 interpolation method are prior aiXiv Thm1, Lemmas4–5; source Prop3 after Eq3 states common integer-domain threshold not excluded. New theorem covers all pairs bounded below, even weight ratios diverging arbitrarily; previous diagonal compact extension subsumed. Standard Poisson-binomial limit and total positivity/Cauchy–Binet credited. No claim uniform threshold on weights tending to zero, or resolved all-length uniform conjecture. Distinct general variance-control mechanism is useful for other separated-scale transfer polynomials. Repeat direct WRS/aiXiv/Hexagon/Cinna/internal gate, and obtain dual cold proof audit before release.
