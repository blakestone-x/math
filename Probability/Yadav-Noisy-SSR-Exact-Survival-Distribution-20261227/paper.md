# Noisy sample-space reduction has exponential rather than record-count survival laws

**AI-assisted manuscript dated 27 December 2026. Two independent internal mathematical/source audits passed; priority provisional.** No external novelty or acceptance claim.

Primary source: A. C. Yadav, *Correspondence between a noisy sample-space-reducing process and records in correlated random events*, Phys. Rev. E 96, 032134 (2017), DOI 10.1103/PhysRevE.96.032134; arXiv:1609.05727v2, https://arxiv.org/pdf/1609.05727. Section II, PDF p.2 defines the noisy SSR as a mixture of uniform strictly decreasing integer transitions with probability \(\lambda\), and unconstrained uniform hopping to any other site with probability \(1-\lambda\). Its initial state is \(N\), stopped on first hitting 1. Section II Eqs. (2)–(7), PDF p.3, predicts lifetime scaling and exponential shape empirically. Section III, PDF p.4, following Eq. (10), explicitly conjectures statistical equivalence between these lifetimes and the record numbers for a drifted random walk with Cauchy increments, noting that a rigorous proof is a challenge; p.3 emphasizes the complete distributions, not merely the exponents. A related claim is a scaling function independent of \(\lambda\). Section IV reiterates the proposed map. This note proves an exact finite PGF and all asymptotic noise regimes, and disproves the complete-distribution equivalence for every interior \(\lambda\). The exponent match is true and is not claimed new.

Scope: the source's literal "any other site" reset excludes the current site. For transparency we solve the inclusive reset first and give an exact parameter and PGF transform for the exclusive kernel. Both have identical limiting results. All times count every discrete update, including any inclusive reset to the current site. The absorbing point is exactly state 1, not a threshold near it. No censoring or stationary initialization is assumed.

## 1. Exact finite law

Let \(N\ge2\) and \(\lambda\in[0,1]\). From \(i>1\), choose uniformly in \(\{1,\ldots,i-1\}\) with probability \(\lambda\); otherwise choose uniformly in \(\{1,\ldots,N\}\). Stop at 1. Put \(q=1-\lambda\). Let \(T_i\) be the first hitting time from \(i\) and
\[
g_i(z)=\mathbb E[z^{T_i}],\quad
a_1(w)=1,\quad a_i(w)=\prod_{j=1}^{i-1}\frac{j-1+w}{j}\ (i>1),\quad
A_N(w)=N^{-1}\sum_{i=1}^N a_i(w).
\]
The elementary rising-factorial summation gives
\[
 A_N(w)=\frac1N\prod_{j=1}^{N-1}\frac{j+w}{j}
 =\frac{\Gamma(N+w)}{\Gamma(N+1)\Gamma(1+w)},\qquad
 a_N(w)=\frac{Nw}{N-1+w}A_N(w).
\]
At \(w=0\) the polynomial definitions include \(A_N(0)=1/N,a_N(0)=0\). For \(z\in[0,1)\), the exact formula is
\[
 \boxed{\displaystyle g_i(z)=
 \frac{zq A_N(z\lambda)+(1-z)a_i(z\lambda)}
 {1-z+zq A_N(z\lambda)}.}\tag{1}
\]
At \(\lambda=1\) cancellation gives the known pure-SSR polynomial \(g_i(z)=a_i(z)\); continuous extension holds at \(z=1\). At \(\lambda=0\), the lifetime from \(i>1\) is geometric with success probability \(1/N\), as required.

Proof: strictly reducing descent until either absorption or the next reset gives success PGF \(a_i(z\lambda)\). Indeed in the no-reset process the hitting-time polynomial \(a_i(w)\) satisfies \(a_1=1\), \(a_i=w\sum_{j<i}a_j/(i-1)\), by subtraction or the displayed product. Each of its \(h\) downward transitions must occur with probability \(\lambda^h\), so \(w=z\lambda\). The PGF of one failed attempt, ending at the reset step (whose new state is uniform independently), is
\[
 B_i(z)=zq\sum_{k\ge0}(z\lambda)^k\Pr(T_i^{\rm pure}>k)
       =\frac{zq(1-a_i(z\lambda))}{1-z\lambda}.\tag{2}
\]
This is actually polynomial, since the pure descent uses at most \(i-1\) steps. Failure can end by resetting straight to state 1: the following attempt has zero duration and success probability one, so there is no extra step. Averaging over the uniform post-reset start gives the exact geometric renewal series with average success \(A_N(z\lambda)\), average failure \(\bar B=zq(1-A_N)/(1-z\lambda)\). Thus \(g_i=a_i+B_i A_N/(1-\bar B)\), giving (1). At \(z=1\) absorption is a.s.: each attempted segment has fresh uniform reset and success probability \(A_N(\lambda)>0\), or no reset when \(\lambda=1\). Formula (1) therefore also holds for real \(z>1\) close enough to 1 whenever \(\bar B(z)<1\), by this positive series, not merely formal analytic continuation.

In particular for \(q>0\),
\[
 \mathbb E T_N=\frac{1-a_N(\lambda)}{q A_N(\lambda)}.\tag{3}
\]
For arbitrary \(i\), replace \(a_N\) in the numerator by \(a_i\). When \(q=0\) the pure-SSR law is a sum of independent Bernoulli variables with probabilities \(1/j\), \(1\le j<N\) (the term \(j=1\) is 1), recovering the earlier exact mean \(H_{N-1}\), variance \(H_{N-1}-H^{(2)}_{N-1}\), and central limit theorem of Yadav 2016.

**Exclusive reset (literal other-site convention).** For desired decreasing probability \(p\in[0,1]\), run inclusive model with parameter
\[
 \lambda=\frac{p(N-1)}{N-p},\qquad h=\frac{1-\lambda}{N}.
\]
Its self-loop probability is exactly \(h\) at every transient state. Removing self-loops gives the exclusive kernel: its downward mixture weight is \(\lambda/(1-h)=p\); its complementary jump probability chooses uniformly over the \(N-1\) other sites. Holding multiplicities are independent geometric variables with success \(1-h\), independent of the reduced path, by direct iid transition decomposition. Thus the exclusive PGF is
\[
 g^{\rm ex}_i(z;p)=g_i\!\left(\frac{z}{1-h+hz};\lambda\right).\tag{4}
\]
This includes \(p=0\), success probability \(1/(N-1)\) (deterministic when \(N=2\)), and \(p=1\) with \(h=0\). Also \(1-\lambda=N(1-p)/(N-p)=(1-p)(1+O(1/N))\) uniformly in \(p\). All scales below are therefore unchanged asymptotically on replacing \(\lambda,q\) by \(p,1-p\); the transformed argument satisfies \(z/(1-h+hz)-1=(1-h)(z-1)/(1+h(z-1))\).

## 2. All noise scales for initial state N

Let \(\lambda=\lambda_N\in[0,1]\), \(q_N=1-\lambda_N\), \(L_N=\log N\). All limits below hold with convergence of every positive moment. This same statement holds for the exclusive reset by (4).

### Theorem A: many reset attempts, including every fixed imperfect contraction.

If \(q_N L_N\to\infty\), define
\[
 M_N=\frac{\Gamma(1+\lambda_N)N^{q_N}}{q_N}.
\]
Then \(T_N/M_N\Rightarrow {\rm Exp}(1)\) and \(\mathbb E[(T_N/M_N)^r]\to\Gamma(1+r)\) for each real \(r>0\). In particular for fixed \(0\le\lambda<1\),
\[
 \frac{T_N}{N^{1-\lambda}}\ \Rightarrow\
 {\rm Exp}\left(\frac{1-\lambda}{\Gamma(1+\lambda)}\right),\quad
 \mathbb E T_N\sim\frac{\Gamma(1+\lambda)}{1-\lambda}N^{1-\lambda},\quad
 {\rm Var}(T_N)\sim
 \frac{\Gamma(1+\lambda)^2}{(1-\lambda)^2}N^{2(1-\lambda)}.
\]
Thus the source's predicted power exponents hold, and its empirical exponential shape is indeed correct, but it has a nonconstant \(\lambda\)-dependent rate in the stated unadjusted scale \(N^{1-\lambda}\). It is universal after normalization by its actual mean.

Proof. On compact real \(w\) neighborhoods of \([0,1]\), the ratio estimate from Stirling's formula is uniform:
\[
 A_N(w)=N^{w-1}\Gamma(1+w)^{-1}(1+O(1/N)).
\]
Take \(z=\exp(-s/M_N)\) for fixed real \(s\) (negative \(s\) close to 0 is also allowed). Since \(L_N/M_N=O(q_N L_N e^{-q_NL_N})\to0\), \(w=z\lambda_N\) differs from \(\lambda_N\) by \(O(M_N^{-1})\); hence
\[
 A_N(w)/A_N(\lambda_N)\to1,\quad q_N M_N A_N(w)\to1,\quad
 a_N(w)\to0.
\]
The last follows from its exact ratio to \(A_N\) and \(A_N(w)\to0\). Consequently numerator and denominator of (1) multiplied by \(M_N\) approach 1 and \(1+s\), respectively. This gives the exponential Laplace transform. For some fixed negative \(s\in(-1/2,0)\), \(1-z\lambda_N>0\) eventually (since \(q_N M_N\to\infty\)), and \(1-z+zq_N A_N(w)>0\) eventually; by (2) the latter is precisely \((1-z\lambda_N)(1-\bar B)>0\). Thus the negative-\(s\) transform is a genuine finite moment generating function with bounded value. This proves uniform exponential integrability at a fixed positive rate and hence every positive moment.

### Theorem B: finite crossover.

If \(q_N L_N\to a\in[0,\infty)\), the limit \(T_N/L_N\Rightarrow W_a\) has
\[
 \boxed{\displaystyle \mathbb E e^{-s W_a}
 =\frac{(a+s)e^{-(a+s)}}{s+a e^{-(a+s)}}.}\tag{5}
\]
Interpret removable zeros by continuity. \(W_0=1\); for \(a>0\), \(W_a\) is the time at which a unit-length gap without an arrival is first completed in a rate-\(a\) Poisson process started at time zero with a fresh gap. It has an atom \(e^{-a}\) at 1 and continuous remainder. In particular
\[
 \mathbb E W_a=\frac{e^a-1}{a}
\]
with value 1 at zero. The Laplace transform gives all higher moments.

Proof: with \(z=e^{-s/L_N}\), \(\lambda_N z=1-(a+s+o(1))/L_N\); uniformly for bounded real \(s\), \(A_N(w)\to e^{-(a+s)}\), and \(a_N(w)\to e^{-(a+s)}\). Equation (1) after multiplication by \(L_N\) yields (5) for \(s>0\); continuity at zero follows also from its probabilistic representation. To obtain this representation, a successful gap has no Poisson arrival by time 1 with probability \(e^{-a}\), yielding transform numerator \(e^{-(a+s)}\). A failed attempt has first arrival at \(t<1\) with transform \(\int_0^1 a e^{-(a+s)t}\,dt\), and the process restarts; the geometric renewal sum gives (5). At zero intensity there is simply deterministic duration 1.

For every \(a>0\), choose fixed \(t>0\) sufficiently small with \(t<a/2\) and \(-t+a e^{-(a-t)}>0\); then \(z=e^{t/L_N}\), \(1-z\lambda_N>0\), \(1-z+zq_N A_N(w)>0\) and the same renewal argument gives bounded mgf. At \(a=0\) the latter sign test may fail because both factors can be negative, but use the polynomial (2) directly: at \(w=z\lambda_N=1+O(1/L_N)\), \(1-\bar B>0\) eventually since
\[
 \bar B(z)=zq_N N^{-1}\sum_i\sum_{k=0}^{i-2}w^k\Pr(T_i^{\rm pure}>k)
 \le z q_N\,\mathbb E[T_N^{\rm pure} \max(1,w)^{T_N^{\rm pure}}]=O(q_N L_N)=o(1).
\]
Here the pure descent times are stochastically increasing in \(i\) by their independent Bernoulli representation. Its PGF satisfies \(\mathbb E[v^{T_N^{\rm pure}}]=a_N(v)\) and derivative \(v a_N'(v)=a_N(v)\sum_{j=1}^{N-1}v/(j-1+v)\); for \(v=1+O(1/L_N)\), this is \(O(L_N)\). Formula (1) thus truly extends to \(s=-t\) with bounded value even at \(a=0\), by cancellation at possible removable zeros and the renewal series. For fixed \(t>0\), denominator times \(L_N\to-t\ne0\), giving limit \(e^t\). This proves convergence of all positive moments throughout the finite crossover.

The exact mean (3) confirms the interpolation between \(a=0\) and \(a>0\). When \(q_N L_N\to0\), we also have the **pure-SSR CLT** \((T_N-L_N)/\sqrt{L_N}\Rightarrow N(0,1)\): before the first reset couple to strict descent; the probability of a reset before absorption is at most \(q_N\mathbb E T_N^{\rm pure}\to0\). Apply the bounded-Bernoulli triangular-array CLT and \(H_{N-1}-L_N=O(1)\). This last statement is distributional, not a claim of centered moment uniformity at the smaller \(\sqrt{L_N}\) scale.

## 3. Why the record correspondence is false

The comparison in Yadav Eq. (8)–(10) is an iid increment walk \(S_n=\sum_{j\le n}(c+\xi_j)\) with standard Cauchy \(\xi_j\), started at 0. Count new upper records \(R_n\) excluding the initial 0 (including it adds only 1). This is the convention at the end of his Section III. By Cauchy stability \(\Pr(S_k>0)=\theta=1/2+\arctan(c)/\pi\) for every \(k\ge1\). Every finite \(c\) yields \(0<\theta<1\).

The record count law in this model was already established by Le Doussal and Wiese (2009), and Majumdar, Schehr and Wergen (2012), *Record statistics and persistence for a random walk with a drift*, J. Phys. A 45, 355002, DOI 10.1088/1751-8113/45/35/355002, https://arxiv.org/pdf/1206.6972, Sections 4.2 and 5.2, Eqs. (106)–(108), PDF pp.26 onward. We reproduce an elementary exact factorial-moment derivation to make the non-equivalence self-contained apart from the classical Sparre Andersen factorization. This record law is entirely prior.

Strict ascending ladder times are an iid renewal process by the strong Markov property. The classical continuous-increment Sparre Andersen factorization gives the first-ladder-time probability generating function \(F\) through \((1-F(z))^{-1}=\exp(\sum_{k\ge1}z^k\Pr(S_k>0)/k)\). In the Cauchy case it becomes
\[
 1-F(z)=(1-z)^\theta.
\]
Thus no defective ladder time for finite \(c\). The renewal count has exact factorial-moment generating series for any integer \(k\ge1\):
\[
 \sum_{n\ge0}\mathbb E[(R_n)_k]z^n
 =\frac{k!\, F(z)^k}{(1-z)(1-F(z))^k}
 =k!\sum_{j=0}^k(-1)^j {k\choose j}(1-z)^{-1-\theta(k-j)}.
\]
The first equality follows by summing the count PGFs \(\Pr(R_n=m)\), whose generating series in \(n\) is \(F(z)^m(1-F(z))/(1-z)\); differentiate the geometric series in the count argument. The exact binomial coefficient asymptotics give
\[
 \mathbb E[R_n^k]/n^{k\theta}\to\frac{k!}{\Gamma(1+k\theta)}.
\]
These moments determine a unique probability law: their exponential generating function \(\sum_{k\ge0}s^k/\Gamma(1+k\theta)\) is entire for \(\theta>0\). For existence and convergence one can apply tightness from the first moment, uniform integrability from higher moments, and uniqueness by the mgf power series of any subsequential limit (nonnegative and monotone convergence at positive argument); all real positive moments follow as well. The limit is the established inverse-stable/Mittag-Leffler record-count distribution (for \(\theta=1/2\), a half-normal with variance scale as in the classical walk record law).

Matching the growth exponents requires \(\theta=1-\lambda\). But even allowing arbitrary deterministic multiplicative normalizations of either statistic, their limiting shapes differ: for SSR the limiting squared coefficient of variation is 1, whereas for the record law it equals
\[
 \frac{2\Gamma(1+\theta)^2}{\Gamma(1+2\theta)}-1<1,
\]
by strict log convexity of \(\Gamma\) for \(\theta>0\). It is therefore impossible for the entire distributions claimed in the conjecture to agree for any \(0<\lambda<1\) and matching finite \(c\). This proof does not deny matching exponents, nor the separate prior pure-SSR/iid-record equivalence. At \(\lambda=0,1\), matching requires formally infinite Cauchy drift; no such finite-drift claim is necessary. The source's term "map" could mean a nontrivial nonlinear transform of distributions; the negative conclusion targets precisely its proposed equality of complete statistics at the common scaling, not an unspecified arbitrary measurable transform.

## 4. Source and priority ledger (provisional)

* Yadav 2017 as above, primary arXiv v2 and published abstract directly checked. Exact source transition wording includes "any other site" (handled by (4)). Eq. (4) empirical scaling and (5) exponential large-tail shape are prior qualitative observations. The published abstract explicitly describes the conjecture.
* Yadav, *Survival-time statistics for sample space reducing stochastic processes*, PRE93, 042131 (2016), DOI10.1103/PhysRevE.93.042131, https://arxiv.org/abs/1602.08413. Pure-SSR finite law and CLT prior, not new.
* Rahul Chhimpa and Avinash Chand Yadav, *Continuous sample space reducing stochastic process*, Eur. Phys. J. B98,259 (2025), DOI10.1140/epjb/s10051-025-01112-z, https://arxiv.org/pdf/2507.18086v1, PDF p1 reiterates the earlier noisy SSR/record map as conjecture; Sec. IV Eqs. (8)–(9) presents analogous numerical lifetime scaling for a **continuous** state variable, not the exact discrete PGF above. This later direct author paper and the author faculty publication list https://bhu.ac.in/Site/FacultyProfile/15_158?FA000959= were checked; no later exact discrete settlement was identified. That continuous model is not claimed solved by (1).
* Majumdar–Schehr–Wergen 2012 exact record law as above (pure Cauchy prior Le Doussal–Wiese 2009 acknowledged therein); classical Sparre Andersen renewal factorization, standard gamma estimates and regenerative PGFs credited.
* Live internal repository exact source query 1609.05727 returned zero; conventional indexed exact title/source/noisy lifetime/exponential searches returned primary and the later continuous-model paper, not an exact discrete PGF or distributional disproof. Indexed specialist searches were inconclusive; this is not exhaustive and no first priority is asserted. Independent review required.
