# sharp continuous-promise AND approximation (Kretschmer Problem 8) by an elementary polynomial amplify/filter recurrence

26 December 2026. Two independent internal cold mathematical and primary-source audits passed. Exact frozen audit input SHA256: 938aeb74a42e1107ff86c51d9fc2f7c06de49759ccd5b33a76619799b501cfc2. Priority remains provisional; no external peer review or full Lean formalization is claimed.

## Source and scope

William Kretschmer, Lower Bounding the AND-OR Tree via Symmetrization, ACM Transactions on Computation Theory 13:1 (2021), DOI 10.1145/3434385, arXiv:1907.06731v5, direct https://arxiv.org/pdf/1907.06731 . Section 4, Problem 8, printed p.9, asks for the asymptotic minimum total degree of a real polynomial p on [0,1]^m satisfying:

* whenever at least one coordinate is at most 1/3 (with every other coordinate entirely arbitrary in [0,1]), 0≤p≤1/3;
* whenever every coordinate is at least 2/3, 2/3≤p≤1.

In particular, it asks whether O(sqrt(m)) is possible, with the matching lower bound explicitly credited to its Lemma 4. Its stated upper bound is O(sqrt(m) c^(log* m)) for some constant c. The source explicitly distinguishes its stronger promise from a weaker promise whose positive clause literally takes all coordinates equal to b; the related separated-cube model, where each coordinate belongs to [0,1/3]∪[2/3,1], already has optimal degree by bounded-error quantum search [HMdW03] or Sherstov's robustification.

We use the algebraic form of the amplify-and-verify recurrence of Peter Høyer, Michele Mosca and Ronald de Wolf, Quantum Search on Bounded-Error Inputs, ICALP 2003, pp.291–299, https://arxiv.org/pdf/quant-ph/0304052 , §3. In particular their factor sin(3θ)/sin θ, squared here, their majority verification with geometrically decreasing error, and their 3C_k+O(k) recurrence are exact prior mechanisms. They assume every input has a certified Boolean value with bounded error. The additional observation here is that for *decision*, the total accepting mass can be used as progress and aggregated over geometric stages; ambiguous inputs need not be classified or filtered if a definite mark exists. We give a wholly polynomial proof on the strong continuous source domain. This is not a new amplitude-amplification algorithm, nor a claim about actual hardware. The ordinary Boolean approximate degree of AND-OR is already known, and we do not claim it as a new result.

Direct current conventional queries for the source title, Problem 8, robust symmetrization, the arbitrary-coordinate promise, and the author's publication page https://wkretschmer.github.io/ showed the preceding literature and the original statement, with no directly matching completion identified. Indexed exact arXiv-ID and specialty archive queries did not identify a match. No full inaccessible specialty catalog was circumvented. Live repository connector exact ID 1907.06731 and title/author search both zero before freeze. Negative search is not an external priority certificate.

## 1. Sharp answer

**Theorem.** For every integer m≥1, there exists a symmetric real polynomial p_m of total degree O(sqrt(m)), taking values in [0,1] on the *entire* cube, satisfying both source promises above. Conversely every polynomial satisfying those promises has degree Ω(sqrt(m)). Thus the minimum is Θ(sqrt(m)).

### 1.1 Elementary filters

For integer k≥0 choose an odd integer N_k≥18(k+10) log 2, with N_k=O(k+1). Let
\[
q_k(z)=\sum_{j=(N_k+1)/2}^{N_k}\binom{N_k}{j}z^j(1-z)^{N_k-j},
\qquad \epsilon_k=2^{-k-10}.
\]
This is the majority probability of N_k iid Bernoulli(z) variables, hence is polynomial of degree ≤N_k and lies in [0,1] for every z∈[0,1]. Hoeffding's inequality at distance 1/6 from the majority threshold gives
\[
q_k(z)\le \epsilon_k\quad(z\le1/3),\qquad
q_k(z)\ge1-\epsilon_k\quad(z\ge2/3).
\]
Indeed the tail probability is at most exp(-N_k/18). No condition beyond [0,1] is needed for z strictly between the two thresholds.

### 1.2 Amplify and filter

Set z_i=1-x_i. Define nonnegative weight polynomials for i=1,...,m:
\[
w_{1,i}=q_0(z_i)/m,\quad t_k=\sum_i w_{k,i},\quad
w_{k+1,i}=(3-4t_k)^2w_{k,i}q_k(z_i)\quad(k\ge1).
\tag{1}
\]
All weights are nonnegative on the cube. Inductively 0≤t_k≤1 there, since t_1≤1 and
\[
t_{k+1}\le (3-4t_k)^2t_k
=\sin^2(3\theta_k)\le1,\qquad
\theta_k=\arcsin\sqrt{t_k}.
\tag{2}
\]
The identity is valid also at t_k=0 and t_k=1, with no division. It is precisely the polynomial form of the triple-angle amplitude-amplification gate. Equation (1) is the complete construction; no quantum amplitudes or inverse oracle are needed in the proof.

Take K=1+ceil(log_9(2m)). Set
\[
p_m(x)=\left(\prod_{k=1}^K(1-t_k(x))\right)^{32}.
\tag{3}
\]
This is symmetric by the permutation-equivariance of (1), and lies in [0,1] on the full cube.

### 1.3 Null input: all x_i≥2/3

All z_i≤1/3, so t_1≤ε_0=1/1024 and (1) implies t_{k+1}≤9ε_k t_k≤(9/2048)t_k. Consequently
\[
\sum_{k=1}^K t_k \le \frac{1/1024}{1-9/2048}=\frac{2}{2039}.
\]
For numbers in [0,1], product(1-u_j)≥1−sum u_j (by induction), and Bernoulli's inequality gives (1−v)^32≥1−32v for 0≤v≤1. Thus
\[
p_m\ge 1-\frac{64}{2039}>\frac23.
\]

### 1.4 Marked input: some x_i≤1/3

Fix one i_* with z_{i_*}≥2/3. No restriction at all is made on any of the other z_i. Suppose for contradiction that S=\sum_{k=1}^K t_k≤1/16. For each k≤K−1 we have t_k≤1/16. Iteration of (1) and the good-coordinate filter inequality imply
\[
w_{K,i_*}\ge \frac{9^{K-1}}{m}(1-\epsilon_0)
\prod_{k=1}^{K-1}(1-\tfrac43t_k)^2
\prod_{k=1}^{K-1}(1-\epsilon_k).
\]
The first product is at least 1−(8/3)Σt_k≥5/6, because (1−4t/3)^2≥1−8t/3 with all quantities nonnegative in this range. The second product is at least 1−Σ_{k≥1}ε_k=1023/1024. Since 9^{K−1}≥2m, the resulting lower bound is
\[
2(1023/1024)^2(5/6)>1,
\]
contradicting w_{K,i_*}≤t_K≤1. Therefore S>1/16 and
\[
p_m\le\exp(-32S)<e^{-2}<1/3.
\]
This is the crucial difference from search with a requirement to return a valid Boolean-marked index. If other ambiguous coordinates force t_k large, that is harmless and already gives the desired decision. If the cumulative total stays small, the genuinely good coordinate is amplified almost at rate 9 per stage. The proof never calls an ambiguous coordinate good or bad, and has no all-input separation assumption.

### 1.5 Degree

Let D_k=max_i deg w_{k,i}. Equation (1) gives D_1≤N_0 and D_{k+1}≤3D_k+N_k. Since N_k≤C(k+1), division by 3^k and summation give D_k≤C'3^{k-1}, with an absolute constant independent of m and k. The degree of (3) is at most
\[
32\sum_{k=1}^K D_k \le C''3^K.
\]
Since K=1+ceil(log_9(2m)), 3^K≤9 sqrt(2m). Thus deg p_m=O(sqrt(m)). This is an exact finite polynomial for every m, not a limit or a random construction.

### 1.6 Matching lower bound

The source's Lemma4 (Nisan–Szegedy) suffices by restricting to Boolean corners. Here is also a concise direct proof. Multilinearize the candidate on Boolean inputs without increasing degree, symmetrize over all coordinate permutations, and restrict to strings of Hamming weight j. Each symmetric multilinear monomial sum of degree r becomes binom(j,r). This gives a univariate polynomial Q of degree at most d satisfying 0≤Q(j)≤1 for j=0,...,m, with Q(m)≥2/3 and Q(m−1)≤1/3.

Let M=max_{s∈[0,m]}|Q(s)|. Markov's classical polynomial inequality, after affine rescaling of [−1,1], gives ||Q'||∞≤(2d²/m)M. Each point has an integer within distance 1/2, so M≤1+(d²/m)M. If d²≥m/2 we already have the result; otherwise M≤2. By the mean value theorem ||Q'||∞≥1/3, so 1/3≤4d²/m and d≥sqrt(m/12). This includes m=1. The lower bound does not assume p is bounded on the unpromised real inputs.

## 2. General bounded filters and constant threshold interval extension

The construction can be used for arbitrary input variables or functions whenever each supplies a bounded polynomial filter.

**Composition corollary.** Let D be any nonempty set, and let r_i be real polynomials on its ambient finite-dimensional space, taking values in [0,1] on D and with degree at most L. Then p_m(r_1,...,r_m) is bounded on D, has degree O(L sqrt(m)), is small if one r_i≤1/3 and large if all r_i≥2/3. No condition other than boundedness is needed on the remaining r_i. This follows directly from Theorem and the degree of composition. The same filter proof works for exact continuous input thresholds 0≤a<b≤1, with constants depending on b−a, by replacing majority with a binomial threshold between a and b (or the following Fejér construction).

More generally, for real N>0 and 0≤a<b≤N define
\[
\Delta=\arccos(1-2b/N)-\arccos(1-2a/N)>0.
\]
There is a polynomial p on [0,N]^m, bounded by 0 and 1 on the whole cube, with p≤1/3 whenever some x_i≤a, and p≥2/3 whenever all x_i≥b, of degree O(sqrt(m)/Δ), with absolute constant. Since 0<Δ≤π, the implicit constant can absorb the case Δ≥1.

Proof of the univariate prefilter needed for this statement: let θ_x=arccos(1−2x/N)∈[0,π], θ_0=(θ_a+θ_b)/2. On the circle let f(θ)=1 when its distance to 0 is greater than θ_0, and 0 when smaller (the endpoints are immaterial). Convolve with the normalized nonnegative Fejér kernel
\[
K_L(t)=L^{-1}\left(\frac{\sin(Lt/2)}{\sin(t/2)}\right)^2,\qquad
R_L(\theta)=\frac1{2\pi}\int_{-\pi}^{\pi}K_L(t)f(\theta-t)\,dt .
\]
The value at t=0 is given by continuity. K_L is an even trigonometric polynomial of degree L−1 and integrates to 2π (e.g. expand as the squared modulus of L consecutive complex exponentials divided by L). Thus R_L is even, real, of degree≤L−1, and lies in [0,1]. On either promised arc θ=θ_x, the distance to any jump is at least Δ/2, including the reflected jump at −θ_0. For |t|∈[δ,π], sin(|t|/2)≥|t|/π, so
\[
\frac1{2\pi}\int_{|t|\ge\delta}K_L(t)\,dt
\le\frac{\pi}{L\delta}.
\]
Take δ=Δ/2 and L≥6π/Δ, giving error at most 1/3. Evenness expresses R_L as a polynomial in cos θ, using cos(jθ)=T_j(cosθ), where T_j is the Chebyshev polynomial. In particular r(x)=R_L(θ_x) is a real polynomial of degree≤L−1, with range [0,1], ≤1/3 on [0,a] and ≥2/3 on [b,N]. Composition p_m(r(x_1),...,r(x_m)) proves the claimed bound.

For fixed constants 0<a<b and N≥b, the angular gap satisfies
\[
\Delta=2(\arcsin\sqrt{b/N}-\arcsin\sqrt{a/N})
\ge 2(\sqrt b-\sqrt a)/\sqrt N.
\]
Thus the degree is O_{a,b}(sqrt(mN)). This matches the source's Theorem5 lower bound for fixed a,b as N→∞, because its assumptions hold for sufficiently large N (b²<aN) and its expression ((N−b)/(b−a)) sqrt(am/N) is Θ_{a,b}(sqrt(mN)). For bounded N∈[b,N_0], restricting each coordinate to {a,b} gives Ω(sqrt(m)) by the Boolean proof, with constants uniform for fixed N_0, hence Ω(sqrt(mN)) as well. Handle m=1 for large N by the known univariate lower bound or by Markov on the full range after a suitable Boolean affine embedding: set x=a+(b−a)j, j=0,...,floor((N−a)/(b−a)). The values at j=0 and j≥1 satisfy the respective source promises; the same discrete proof with OR orientation gives Ω_{a,b}(sqrt N). Therefore the exact degree order for fixed thresholds a,b is Θ_{a,b}(sqrt(mN)), uniformly N≥b and m≥1. Varying threshold dependence beyond our upper bound is not claimed optimal.

The source discussion also asks for improving its Theorem6 *transformation of an arbitrary Boolean approximating polynomial* so as to remove a logarithmic loss in a particular lower-bound proof. Our explicit construction does not provide such a degree-preserving transformation, and does not itself solve that distinct method question. The standard tight approximate degree of Boolean AND-OR is independent prior.

## 3. Audit targets and status

Check all intermediate-value quantifiers, literal source Problem8 footnote5 and prior separated-cube bound, 3-stage degree recurrence, null sum, geometric amplification with cumulative mass rather than per-stage stopping, and exact product bounds. Verify Fejér angular endpoint and fixed-threshold lower matching as a corollary, not as a general varying-threshold sharp classification. The proof is deterministic algebra apart from the elementary majority tail interpretation; no numerical test or black-box quantum theorem is needed. Prior claims limited to explicit credit and no exact overlap found in the stated search. Two independent cold mathematical audits passed on the frozen proof; the audit receipts accompany it.
