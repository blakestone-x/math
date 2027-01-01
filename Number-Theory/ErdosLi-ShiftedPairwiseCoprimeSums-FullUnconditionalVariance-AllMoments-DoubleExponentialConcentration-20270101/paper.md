# Shifted pairwise-coprime reciprocal sums: unconditional bounded variance and all moments

Blake Stone — January 1, 2027

## Scope

Erdős problem 1210 asks for a pointwise upper bound on
\[
 M(n)=\max_{A\subset\{1,\ldots,n-1\},\ (a,b)=1\ (a\ne b)}
 \sum_{a\in A}\frac1{n-a}.
\]
Eric Li, arXiv:2606.17955v2, establishes its average and normal order, with leading coefficient \(e^{-\gamma}\). In §4, equation (4.3), he asks for an unconditional bounded mean-square error for the rough-number lower bound \(L(n)\). We prove that bound, simultaneously with the analogous stronger assertion for \(M(n)\), and obtain all-moment and double-exponential concentration. The original uniform pointwise problem remains open; neither a limiting distribution nor Li's precise two-point Buchstab asymptotic (Question 4.18) is asserted.

## Theorem

Put \(P^-(1)=\infty\), and define
\[
 L(n)=\sum_{1\le d<n}\frac{\mathbf1_{\{P^-(n-d)>d\}}}{d},\qquad
 U(n)=\sum_{16\le d<n}\frac{\mathbf1_{\{P^-(n-d)>d/(2\log d)\}}}{d}.
\]
There is an absolute \(C\) such that for all integers \(N\ge3\), all real \(p\ge2\), and \(F=L,U,M\),
\[
 \left(\frac1N\sum_{N<n\le2N}|F(n)-e^{-\gamma}\log\log N|^p\right)^{1/p}
 \le C\log(p+1).                                                \tag{1}
\]
In particular the sum of squared errors is \(O(N)\), unconditionally. There are absolute positive constants \(C_1,c_1,c_2\) such that
\[
 \frac1N\#\{N<n\le2N: |F(n)-e^{-\gamma}\log\log N|>u\}
 \le C_1\exp(-c_1e^{c_2u})\quad(u\ge0).                         \tag{2}
\]
Consequently for some absolute \(\kappa>0\) the number of exceptions to
\(M(n)\le\sum_{q<n,\ q\ {\rm prime}}1/q\)
up to \(X\) is \(O(X\exp[-c(\log X)^\kappa])\). A finite initial range can be included in the implied constant.

## 1. Pointwise comparison and deterministic band bounds

The rough distances defining \(L\) produce a pairwise-coprime set: if \(d<e\) and a prime divides both \(n-d\) and \(n-e\), it divides \(e-d<e\), contradicting \(P^-(n-e)>e\). Conversely, consider a maximizing pairwise-coprime set. For each of its distances \(d\ge16\) not counted by \(U\), assign its least prime factor \(q\le d/(2\log d)\). The assigned primes are distinct and
\(1/d\le1/(2q\log d)\le1/(2q\log q)\). The sum over primes of the last expression converges. Distances below 16 cost at most a fixed harmonic sum. Thus, as in Li's pointwise sandwich,
\[
                 L(n)\le M(n)\le U(n)+C_0.                     \tag{3}
\]

Write \(y(d)=d\) or \(d/(2\log d)\) on \(d\ge16\), and \(I_d(n)=\mathbf1_{\{P^-(n-d)>y(d)\}}\) when \(d<n\). Both thresholds increase, and \(\log y(d)\asymp\log d\). Uniformly in \(n,D\ge16\),
\[
 \sum_{D<d\le2D,\ d<n} I_d(n)\ll D/\log D.                       \tag{4}
\]
Indeed these distances avoid one residue class \(n\bmod q\) for each prime \(q\le D^{1/4}\) for large \(D\). The ordinary dimension-one upper-bound sieve on the full interval \((D,2D]\), with this threshold and sieve level a fixed power of \(D\), gives (4); equivalently use Li's Lemma 2.3. Small \(D\) is absorbed in the constant. Restricting \(d<n\) cannot increase the count. We use (4) only for upper estimates.

For \(V(z)=\prod_{q\le z}(1-1/q)\) over primes, quantitative Mertens gives
\(V(z)=e^{-\gamma}/\log z+O(1/\log^2 z)\) for \(z\ge2\).
In particular, if \(a\ge16\),
\[
 \sum_{a<d\le a^2} I_d(n)/d \ll1,\qquad
 \sum_{a<d\le a^2} V(y(d))/d\ll1.                               \tag{5}
\]
For the first estimate, divide into ordinary dyadic intervals, use (4) and sum reciprocal logarithms. For the second, sum \(O(1/(d\log d))\). The same arguments show that the contribution of all distances \(N^\theta<d<n\le2N\) is \(O_\theta(1)\) for every fixed \(\theta>0\).

## 2. Uniform local two-point estimates

Let \(\mathbb E_N\) denote the uniform average on the integers \(N<n\le2N\). Fix a sufficiently small positive constant \(\theta<1/4\), to be specified solely in terms of the sieve constants. For \(16\le d,e\le N^\theta\), the dimension-two fundamental lemma of the beta sieve, applied at level \(Q=N^{1/2}\), supplies the following estimates. If \(z=\max(y(d),y(e))\), \(s=\log Q/\log z\), and \(s\ge s_0\), then
\[
 \mathbb E_N I_d=V(y(d))(1+O(e^{-cs}))+O(N^{-1/2+o(1)}),
\]
\[
 \mathbb E_N I_dI_e=
 V_{d,e}(1+O(e^{-cs}))+O(N^{-1/2+o(1)})\quad(d\ne e),            \tag{6}
\]
with \(V_{d,e}\) the product of the surviving local fractions. For the first formula one may use the larger \(z\) to weaken the error bound. All constants and the \(o(1)\) are uniform in the distances and thresholds under consideration.

For clarity, these are exactly the standard fundamental-lemma inputs used in Li's Lemmas 4.3–4.5: the number of forbidden residues at a prime is at most two and the dimension-two product bound is uniform by Mertens. For squarefree level modulus \(r\), the CRT count error is at most \(2^{\omega(r)}\), and \(\sum_{r\le Q}2^{\omega(r)}=O(Q\log Q)\). The fundamental lemma has relative error exponentially decreasing in \(s\) (a stronger superexponential version also suffices). The absolute error after dividing by \(N\) is thus as in (6). The prime 2 case with two forbidden residues makes the actual expectation and product both zero and is dealt with exactly. Removing that case ensures all local factors are positive. Taking \(\theta\le1/(2s_0)\) suffices. This argument uses the actual sieve parameter, not only its value at the largest threshold.

If \(d<e\) and \(h=e-d\), we have
\[
 V_{d,e}=V(y(d))V(y(e))C_{y(d)}(h),
\quad
 C_y(h)=\prod_{\substack{q\le y\\q\nmid h}}\left(1-\frac1{(q-1)^2}\right)
       \prod_{\substack{q\le y\\q\mid h}}\frac q{q-1}.            \tag{7}
\]
This is obtained by comparing the local one- or two-residue count with the product of the separate factors; between the thresholds only one residue is forbidden.

## 3. Signed covariance cancellation inside one band

For finite \(y\), expand
\(C_y(h)=\sum_{r\mid\prod_{q\le y}q}a_r\mathbf1_{r\mid h}\).
The coefficients are nonnegative, including when the constant term at 2 is zero. For one prime the constant is \(b_q=1-1/(q-1)^2\), and the indicator coefficient is \(q/(q-1)-b_q\). Direct arithmetic gives \(b_q+(q/(q-1)-b_q)/q=1\). Multiplication shows
\[
 \sum_r a_r/r=1,\quad \sum_r a_r=C_y(0)=1/V(y)\ll\log(2y).
\]
Therefore for every integer \(H\ge0\),
\[
 \left|\sum_{h=1}^H(C_y(h)-1)\right|\ll\log(2y),                \tag{8}
\]
by the error at most one in each floor. This finite-product cancellation is also the mechanism behind Li's Lemma 4.6.

For any band \(B=(a,b]\) with \(b\le a^2\), \(a\ge16\), fix an integer \(d\in B\). The weight \(V(y(d+h))/(d+h)\) is nonnegative and nonincreasing in \(h\). Partial summation using (8) bounds the absolute signed inner covariance by
\[
 \left|\sum_{\substack{e\in B\\e>d}}\frac{V(y(e))}{e}
                  (C_{y(d)}(e-d)-1)\right|
 \ll \log(2y(d))\,\frac{V(y(d+1))}{d+1}\ll 1/d.                 \tag{9}
\]
Multiplying by \(V(y(d))/d\) and summing yields
\[
 \left|\sum_{d<e,\ d,e\in B}\frac{V_{d,e}-V(y(d))V(y(e))}{de}\right|
 \ll a^{-1}.                                                  \tag{10}
\]
Also the sum of the nonnegative \(V_{d,e}/(de)\) is \(O(1)\), because the corresponding product of one-point masses sums to at most half the square of the band mass in (5), and (10) adds \(O(a^{-1})\).

## 4. Logarithmically dyadic decomposition

For large \(N\) set \(b_j=N^{\theta2^{-j}}\), and take
\(J=\lfloor\log_2(\theta\log N/\log16)\rfloor\). Thus \(16\le b_J<256\).
Use the disjoint bands \(B_j=(b_{j+1},b_j]\), \(0\le j<J\), of upper endpoint equal to the square of the lower endpoint \(a_j=b_{j+1}\). Define
\[
 S_j=\sum_{d\in B_j}I_d/d,\quad \mu_j=\sum_{d\in B_j}V(y(d))/d.
\]
Both are bounded by absolute constants by (5). On this band the parameter in (6) is at least \(2^j/(2\theta)\). Thus the relative error in (6) is at most \(C e^{-c'2^j}\).

Expanding \(\mathbb E_N(S_j-\mu_j)^2\), the main diagonal term is bounded by \(\sum_{d>a_j}1/d^2\ll a_j^{-1}\). The signed off-diagonal main terms satisfy (10). The absolute two-point relative-error contribution is at most \(C e^{-c'2^j}\), by the nonnegative product bound after (10). The one-point relative-error term is bounded by the same expression since \(\mu_j=O(1)\). The absolute errors contribute \(O(N^{-1/2+o(1)}\log^2N)=O(N^{-1/3})\). Consequently
\[
 \mathbb E_N|S_j-\mu_j|^2\ll a_j^{-1}+e^{-c'2^j}+N^{-1/3}.       \tag{11}
\]

This is the key improvement: use a summable sequence of square roots of band covariance errors, rather than multiply a worst-cutoff error by the total squared reciprocal mass. The remaining fixed-power transition and near-prime tail have uniformly bounded *pointwise* mass by (4), so cannot obstruct bounded variance. This does not establish their limiting distributions.

## 5. All moments

The uniform bound in (5) implies \(\mathbb E|S_j-\mu_j|^p\le C^{p-2}\mathbb E|S_j-\mu_j|^2\) for \(p\ge2\). Taking roots in (11) gives
\[
 \|S_j-\mu_j\|_p\ll a_j^{-1/p}+e^{-c'2^j/p}+N^{-1/(3p)}.         \tag{12}
\]
The constant is uniform in \(p\). Both
\(\sum_{j<J}a_j^{-1/p}\) and \(\sum_{j<J}e^{-c'2^j/p}\)
are \(O(\log(p+1))\). Indeed the second has \(O(\log(p+1))\) terms with \(2^j\le p\) and a geometrically decreasing remainder; the first uses the reverse order of the bands, in which the values \(\log a_j\) start at least \(\log16\) and double at each step.

If \(p\le \log N/(6\log(2+J))\), the sum of the third terms in (12) is at most \(J/(2+J)^2\le1\). Minkowski therefore gives
\[
 \left\|\sum_{j<J}(S_j-\mu_j)\right\|_p\ll \log(p+1).             \tag{13}
\]
For larger \(p\), \(\log(p+1)\gg\log\log N\) (uniformly for large \(N\) since \(J=O(\log\log N)\)), and the pointwise bound \(O(J)=O(\log\log N)\) from (5) proves (13) directly. Small \(N\) can be absorbed into the universal constant.

The omitted bottom distances \(d\le b_J<256\) have bounded mass, as do the omitted upper distances \(d>N^\theta\) by (4). Finally
\[
 \sum_{16\le d\le N^\theta}\frac{V(y(d))}{d}
 =e^{-\gamma}\log\log N+O_\theta(1).                            \tag{14}
\]
For \(y(d)=d\) this is Mertens and integral comparison; for \(y(d)=d/(2\log d)\), the additional weighted error is bounded by a convergent sum of \(O(\log\log d/(d\log^2 d))\). The constant \(\log\theta\) in the integral is fixed. Equations (13)–(14) prove (1) for \(L,U\). Equation (3) gives
\[
 |M(n)-c_N|\le|L(n)-c_N|+|U(n)-c_N|+C_0,\quad c_N=e^{-\gamma}\log\log N,
\]
so (1) holds also for \(M\).

## 6. Concentration

For sufficiently large \(u\), choose real \(p=e^{u/(2C)}\ge2\) in (1), increasing the fixed constant \(C\) if needed. Then \(C\log(p+1)\le3u/4\). Markov's inequality gives a tail at most \((3/4)^p\). Adjusting constants on the bounded initial range proves (2).

The prime reciprocal sum equals \(\log\log N+O(1)\) uniformly on \(N<n\le2N\). Since \(e^{-\gamma}<1\), violation of the pointwise inequality forces an upward deviation at least \(\frac12(1-e^{-\gamma})\log\log N\) for sufficiently large \(N\). Equation (2) yields \(O(N\exp[-c(\log N)^\kappa])\) exceptions in each dyadic block. Choose \(\kappa<1\) by weakening if necessary. Sum over blocks above \(X^{1/2}\) and absorb the smaller integers into the bound. This proves the final assertion.

## Sources and verification scope

* P. Erdős, 1980 problem survey, printed p.112; current registry https://www.erdosproblems.com/1210. The uniform pointwise problem is not resolved here.
* Eric Li, arXiv:2606.17955v2, https://arxiv.org/html/2606.17955v2, Theorems 1.1 and 1.4, equations (1.5)–(1.7), Section 4 equation (4.3), Lemmas 2.3 and 4.3–4.6, Proposition 4.17 and Question 4.18. The mean, normal order, pointwise comparison and local finite sieve mechanism are credited to this source; the unconditional full variance and all-moment bound follow from the logarithmically dyadic decomposition above.
* Standard beta-sieve fundamental lemma (Li, Lemma 4.3, equations (4.11)–(4.13), and Appendix A Theorem A.1; directly verified) and quantitative Mertens product theorem. For an independent explicit uniform sieve statement see T. Tao, *254A, Notes 4: Some sieve theory*, January 21, 2015, [Lemma 17 and Corollary 19](https://terrytao.wordpress.com/2015/01/21/254a-notes-4-some-sieve-theory/), with relative error O(exp(-s)) and additive squarefree-level remainder. In our case the dimension product condition follows from Mertens and the convergent sum of reciprocal prime squares, uniformly in all moving offsets.

Two independent cold adversarial audits completed without a mathematical gap. Current targeted searches for the exact shifted pairwise-coprime rough variance and all-moment problem returned Li's own paper and summaries of its conditional formulation, not a matching later theorem. Direct raw screening of WRS (14,045 entries) and AIRR (5,202 entries) by exact source, author/subject and variance-related synonyms found no relevant hit. Own exact untruncated recursive Git path snapshot 0fd70edb6455a4faac47753747261702e817f13d (Number-Theory 2,181; Additive-Combinatorics 72; Combinatorics 2,814; Probability 12,053; Analysis 3,546), using Erdős 1210, shifted coprime/rough, Li rough variance/moment, exact source ID and pairwise-coprime reciprocal queries, found no matching path; current broad connector searches independently found no matching actual proof. The result resolves Li's unconditional bounded-variance question, not the original pointwise Erdős problem.
