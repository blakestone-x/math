# Arbitrarily accurate functional tail approximation need not give tight iid sample maxima

**Reviewed manuscript, December 25, 2026.** Independent mathematical cold audits by Geometry2 and Recovery4 passed exact predecessor SHA256 c0b17c9a4b2a4f50c694a78b94ab4d0b8c3c6330d7ef10f9d31975a79c694881 (review receipt SHAs f673304064b2d5a0a5608f3847d308b1f0a6ebd53e32719e58a5a287c7d38c6f and a978d5a8dea93c95ba2d2dffad0ccb00810e46c93f0450c8e0f361f1851ef8a1). This revision updates review and prior status only; mathematical text unchanged. We make a quantitative and genuinely iid-sampling distinction between a uniform copula tail expansion and weak convergence of sample maxima in continuous-function space. The qualitative distinction and the triangular-dip idea are explicitly credited to Aulbach–Falk–Hofmann; no first claim of either is made. The actual fixed-law iid strict-inclusion question was explicitly posed in the later Aulbach–Falk–Hofmann–Zott paper (2014 arXiv revision, §2 p3), and this example answers it affirmatively. This source-attribution revision preserves every mathematical statement and proof.

## 1. The theorem

For every nondecreasing function \(\epsilon:(0,1]\to(0,\infty)\) with \(\epsilon(a)\to0\) as \(a\downarrow0\), there is a **single** fixed-law random continuous copula process \(U\) on the circle \(\mathbb T=\mathbb R/\mathbb Z\), stationary under every rotation and with uniform marginal distributions on [0,1], such that
\[
0\le P(\exists t:\ U(t)>1-a g(t))-a\sup_tg(t)\le a\epsilon(a)
\tag{1}
\]
for every deterministic \(g:\mathbb T\to[0,1]\) and every sufficiently small \(a>0\), uniformly in \(g\). In particular this is an arbitrarily accurate uniform expansion to the comonotone functional D-norm (generator identically one). Yet the iid sample maxima
\[
 W_n(t)=n\left(\max_{1\le i\le n}U_i(t)-1\right)
\tag{2}
\]
are not tight in \(C(\mathbb T)\) in the uniform norm. They converge in finite-dimensional distributions to the constant standard negative exponential process and their functional lower-rectangle probabilities converge uniformly on any fixed bounded set of nonpositive thresholds to that process's probabilities.

The construction also supplies a copula process on the original interval [0,1] by periodic identification, with exactly the same claims and non-tightness in \(C[0,1]\) in the ordinary sup norm. Thus even superpolynomially small tail error (choose e.g. \(\epsilon(a)=e^{-1/a}\)) does not give weak convergence of iid sample maxima in \(C\).

## 2. Fixed process with narrow dips

Let \(Y\) be uniform on (0,1) and \(C\) uniform on \(\mathbb T\), independently. For circle distance \(d(t,C)\in[0,1/2]\) define
\[
 w(y)=\min\{1/8,\epsilon(y/2)/8\},\quad 0<y\le1,\qquad
 D(t)=Y\left[1+\left(1-\frac{d(t,C)}{w(Y)}\right)_+\right].
\tag{3}
\]
Thus \(D(t)\) has base height Y, with one triangular upward bump of height Y and half-width \(w(Y)\). The function w is positive, nondecreasing and tends to zero at zero. No continuity of w is needed. For each fixed realization, D is continuous in t. Its law is rotation-invariant. The marginal CDF \(H(z)=P(D(t)\le z)\) does not depend on t.

H is continuous: condition on C and fix a site t. The function \(y\mapsto y[1+(1-d(t,C)/w(y))_+]\) is strictly increasing because its bracket is positive and nondecreasing in y, so each prescribed value has at most one preimage. The continuous law of Y implies no atoms conditional on C, hence none unconditionally. Consequently
\[
 U(t)=1-H(D(t))
\tag{4}
\]
is a random continuous [0,1]-valued function with uniform marginals by the continuous probability integral transform. Rotation stationarity follows from (3). Its measurability as a C-valued random variable follows from coordinate measurability on a countable dense set and continuity of each path.

For all \(0\le z\le1\),
\[
 z(1-2w(z))\le H(z)\le z, \tag{5}
\]
where at zero interpret \(w(0)=0\). The upper bound follows from \(D(t)\ge Y\). For the lower bound, when \(Y\le z\) the only way that \(D(t)>z\) can occur is if the center C is at distance <w(Y) from t. The conditional probability of that event is \(2w(Y)\le2w(z)\), since \(w(Y)\le1/8\). Integrating over \(Y\le z\) gives (5). In particular \(H(z)/z\to1\).

## 3. Uniform tail rate

Let \(b=\sup_t g(t)\in[0,1]\). Exceedance of the weight g at a single deterministic t has probability \(a g(t)\), exactly by uniform marginals, so the probability of any exceedance is at least \(ab\), including if the supremum b is approached only along a sequence. It is at most the probability that \(\sup_t U(t)>1-ab\).

Since \(D(t)\ge Y\) and there are sites outside the bump where \(D(t)=Y\), the path supremum of U is \(1-H(Y)\). For \(0<x\le1/2\), (5) and \(w\le1/8\) show that \(H(Y)<x\) requires \(Y<2x\). On that event \(H(Y)\ge Y(1-2w(2x))\) and hence
\[
 P(H(Y)<x)\le\frac{x}{1-2w(2x)}
 \le x+4xw(2x).
\tag{6}
\]
At x=0 the probability is zero. Substituting \(x=ab\) with \(a\le1/2\) and \(w(2ab)\le\epsilon(ab)/8\le\epsilon(a)/8\) gives upper error at most \(ab\epsilon(a)/2\le a\epsilon(a)\). This proves (1) uniformly over all g, even those with arbitrary discontinuities. The strict exceedance event is measurable for arbitrary deterministic g: its graph is separable and the relevant continuous function of the graph coordinates has the same supremum on a countable dense subset as on the graph.

For any fixed bound B>0, write a=B/n and g=−f/B for functions \(-B\le f\le0\). For n sufficiently large, (1) gives the single-draw exceedance mass \(\|f\|_\infty/n+O(B\epsilon(B/n)/n)\), uniformly. Raising the complementary probability to the nth power yields uniformly
\[
 P(W_n\le f)\longrightarrow \exp(-\|f\|_\infty).
\tag{7}
\]
The elementary approximation \((1-u/n)^n=e^{-u}+O_B(1/n)\) for bounded nonnegative u applies here, since the normalized error is uniformly small. The same formula at any finitely supported threshold f identifies finite-dimensional distributions of W_n as converging to the constant negative exponential process, whose one-dimensional CDF at x≤0 is \(e^x\). The iid law in (2) is that of one fixed U; it is not a triangular array.

## 4. Failure of tightness despite the rate

Let Y_i,C_i be the independent pairs underlying the iid U_i. Define \(E_n\) as the event that exactly one \(Y_i\) belongs to \([1/n,2/n]\) and all the other Y_j are at least \(4/n\). For n>4,
\[
 P(E_n)=n(1/n)(1-4/n)^{n-1}\longrightarrow e^{-4}>0.
\tag{8}
\]
The unique selected index i has center C_i and base height Y_i. At its center \(D_i(C_i)=2Y_i\le4/n\), while all other deficits are \(\ge Y_j\ge4/n\). At a site \(s_i\) at distance \(w(Y_i)\) from its center \(D_i(s_i)=Y_i\), still the smallest deficit. Thus using monotonicity of H,
\[
 W_n(s_i)-W_n(C_i)=n[H(2Y_i)-H(Y_i)]
 \ge nY_i[1-4w(2Y_i)]
 \ge 1-4w(4/n),
\tag{9}
\]
by (5) and \(H(Y_i)\le Y_i\). As \(w(4/n)\to0\), this difference is at least 1/2 for large n. Meanwhile \(d(s_i,C_i)=w(Y_i)\le w(2/n)\to0\). We may choose s_i to be one of the two sites at that circular distance whose ordinary interval coordinate differs from C_i's by exactly w(Y_i), because \(w(Y_i)\le1/8\); so the same bound gives ordinary interval modulus.

Let \(\omega(f,\delta)=\sup_{d(s,t)\le\delta}|f(s)-f(t)|\). For every fixed \(\delta>0\), equations (8)–(9) show
\[
 \liminf_n P(\omega(W_n,\delta)\ge1/2)\ge e^{-4}.
\]
This precludes tightness on continuous-function space by Arzelà–Ascoli: every compact set in C is uniformly equicontinuous, so for sufficiently small δ all its elements have modulus <1/2, and the last bound forces positive mass outside it. Thus the sequence is not weakly convergent in that space despite (1).

## 5. Source credit and scope

S. Aulbach, M. Falk, M. Hofmann, *On Max-Stable Processes and the Functional D-Norm*, [arXiv:1107.5136v3](https://arxiv.org/pdf/1107.5136v3), Example 3.3 pp13–15, gives the random triangular downward dip in a sequence of continuous processes and proves convergence of their functional distribution functions without weak convergence; Proposition 3.2 gives the one-way implication from weak convergence. Their example is a sequence \(\eta_n=\eta-\Delta^U_n\) with changing imposed dip width, not the normalized pointwise maxima of iid copies of one specified distribution. M. Falk and M. Hofmann, *Sojourn times and the fragility index*, SPA122 (2012)1110–1128, DOI10.1016/j.spa.2011.11.009, [arXiv:1107.5696v2](https://arxiv.org/pdf/1107.5696v2), p5 after Lemma 2.3, already states qualitatively that the functional domain of attraction is strictly weaker than weak convergence in C. We credit both prior statements and the exact dip mechanism, not claiming novelty of the qualitative distinction itself. Importantly, the later S. Aulbach, M. Falk, M. Hofmann and M. Zott, *Max-stable processes and the functional D-norm revisited*, DOI [10.1007/s10687-014-0210-0](https://doi.org/10.1007/s10687-014-0210-0), [arXiv:1303.2452v4](https://arxiv.org/pdf/1303.2452v4), December 11, 2014, §2 p3, explicitly asks whether the functional max-domain of attraction is strictly larger than the ordinary weak-convergence domain, despite the earlier Example 3.3. Its Theorem 2.1 equation (5) gives precisely the fixed-law iid copula criterion, fulfilled by (7); the ordinary weak-convergence characterization recalled in the same source requires weak convergence of the canonical copula maxima, contradicted by (9). Thus the actual iid strict inclusion is established, independently of the earlier triangular-array sequence example. The contribution here is an explicit single stationary uniform-marginal input law, actual iid sample maxima, and the separation even at any prescribed positive uniform error rate (including every polynomial order at once).

Direct conventional author/title/example, copula-process non-tight iid maxima and functional domain-of-attraction searches found the cited Example 3.3 and related qualitative statements, but no exact fixed-input arbitrary-rate construction. Direct WRS exact 1107.5136 and supplemental 'functional copula iid maxima non-tight' and 'functional maxima non-tightness' returned zero; internal repository exact1107.5136 zero. Supplemental direct WRS exact 1303.2452, DOI10.1007/s10687-014-0210-0 and full title Max-stable processes and the functional D-norm revisited all returned zero; internal repository exact ID and DOI zero. These prior screens are provisional. No claim of an accepted correction or a first qualitative weak-convergence separation. Internal mathematical review passed, not external peer review.
