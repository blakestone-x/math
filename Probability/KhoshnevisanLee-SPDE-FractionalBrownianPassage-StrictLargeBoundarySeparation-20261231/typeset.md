# Large-boundary separation of SPDE and fractional Brownian passage exponents

Blake Stone — mathematical research note, 31 December 2026

## Abstract

Khoshnevisan and Lee prove a comparison between the critical curved-boundary passage exponents of a linear SPDE with time-white noise and a suitably scaled fractional Brownian motion, and ask in Open Problem 3.8 whether the comparison is equality. We answer negatively for every admissible parameter choice: the inequality is strict at every sufficiently large boundary level. We derive exact large-level logarithmic exponent asymptotics for both processes by exploiting uniform covariance control on sparse logarithmic-time samples. The controlling constant is the one-time variance, not the smaller local nondeterminism coefficient. The same result applies to the time-constant-noise endpoint, despite its exact Gaussian predictability from a positive-time accumulation set.

## 1. Statement and primary source

Davar Khoshnevisan and Cheuk Yin Lee, *On the passage times of self-similar Gaussian processes on curved boundaries*, arXiv:2506.15949v2, 30 October 2025, https://arxiv.org/pdf/2506.15949v2, define the critical curved-boundary exponent of an \(\alpha\)-self-similar continuous centered Gaussian process \(V\), \(0<\alpha<1\), by
\[
 \lambda_V(c)=-\lim_{t\to\infty}\frac1{\log t}
 \log {\mathbb{P}}\{|V(s)|\leq cs^\alpha,\ 1\leq s\leq t\},
 \qquad c>0.
 \tag{1}
\]
Its Theorem 1.1(3) and Proposition 2.5 establish existence, finiteness and continuity of this exponent. Corollary 1.2 gives, for \(\sigma_V^2=\operatorname{Var}(V(1))>0\),
\[
 \limsup_{c\to\infty}\frac{\log\lambda_V(c)}{c^2}\leq-\frac1{2\sigma_V^2},
 \tag{2}
\]
with the convention \(\log0=-\infty\), and a separate lower bound under its strong local nondeterminism hypothesis involving the coefficient \(l_V\). The distinction between \(\sigma_V^2\) and \(l_V\) matters here.

Let \(X(t)=U(t,0)\) be its process (3.8), obtained from the linear SPDE (3.4) with time-white noise, \(\nu=1\), spatial parameters either \(0<\beta<d\) or \(\beta=d=1\), and existence condition \(\beta<\gamma\). Its self-similarity index is \(H=(1-\beta/\gamma)/2\in(0,1/2)\) by Lemma 3.3. The source constructs an independent centered Gaussian process \(S\) via (3.16), and in Lemma 3.10 proves that \((X+S)/K_0\) is a standard fBm \(B_H\), with \(K_0>0\) given by (3.15). Consequently Theorem 3.7 gives
\[
 \lambda_X(c)\leq\lambda_{B_H}(c/K_0)
 \quad\text{for all }c>0.
 \tag{3}
\]
Open Problem 3.8, immediately after that theorem, asks whether equality holds.

**Theorem 1.** For the source's entire time-white-noise parameter range, there is a finite \(c_0>0\) (depending on the fixed parameters) such that
\[
 \lambda_X(c)<\lambda_{B_H}(c/K_0)\quad\text{for every }c\geq c_0.
 \tag{4}
\]
More precisely,
\[
 \lim_{c\to\infty}\frac{\log\lambda_X(c)}{c^2}
   =-\frac{1}{2\operatorname{Var}(X(1))},
 \qquad
 \lim_{c\to\infty}\frac{\log\lambda_{B_H}(c/K_0)}{c^2}
   =-\frac1{2K_0^2},
 \tag{5}
\]
and \(\operatorname{Var}(X(1))<K_0^2\). In particular the ratio of the two exponents in (3) goes to zero exponentially on the scale \(c^2\).

The theorem answers the source's equality question negatively; it does not assert strictness at every small or intermediate \(c\).

## 2. Sparse logarithmic sampling and an exact large-boundary theorem

For any process \(V\) in (1), define its stationary Lamperti transform \(Y(u)=e^{-\alpha u}V(e^u)\), \(u\in\mathbb{R}\). Let \(R(u)=E Y(0)Y(u)\), so \(R(0)=\sigma_V^2>0\). Assume
\[
 \lim_{a\to\infty}\sum_{k\geq1}|R(ka)|=0.
 \tag{6}
\]
A sufficient condition is exponential decay of \(|R(u)|\) as \(u\to+\infty\), and more generally any bound \(C(1+|u|)^{-r}\) with \(r>1\).

**Theorem 2.** Under (6), for every \(c>0\) one has \(\lambda_V(c)>0\), and
\[
 \lim_{c\to\infty} c^{-2}\log\lambda_V(c)=-\frac1{2\sigma_V^2}.
 \tag{7}
\]
There is no local nondeterminism assumption in this statement.

*Proof.* For \(a>0\) put \(d_a=2\sum_{k\geq1}|R(ka)|\). Fix \(a\) sufficiently large that \(d_a<\sigma_V^2\), and let \(v_a=\sigma_V^2-d_a>0\). The covariance matrix of any initial segment \(Y(0),Y(a),\ldots,Y(na)\) has all diagonal entries \(\sigma_V^2\). Each row's sum of absolute off-diagonal entries is no greater than \(d_a\), since there are at most two entries at each positive grid distance \(ka\). The symmetric matrix thus has every eigenvalue at least \(v_a\), uniformly in \(n\), by the elementary inequality
\[
 2|x_i x_j|\leq x_i^2+x_j^2
\]
applied to its off-diagonal quadratic form. In particular, the least-squares error of predicting \(Y(ja)\) from the earlier sampled variables has variance at least \(v_a\): every residual coefficient vector has its final coordinate equal to 1, so its Euclidean norm is at least 1. The initial sampled variable likewise has variance at least \(v_a\).

The Gaussian conditional distribution given any earlier sampled values has this deterministic variance, and may have arbitrary mean. Its probability of lying in \([-c,c]\) is at most
\[
 q_a(c)=2\Phi(c/\sqrt{v_a})-1<1,
\]
maximized by zero mean and the smallest allowed variance. Multiplying these conditional probability bounds gives
\[
 {\mathbb{P}}\{|Y(ja)|\leq c,\ j=0,\ldots,n\}\leq q_a(c)^{n+1}.
\]
The continuous closed-band event on \([0,na]\) is contained in this event. Using (1) with \(t=e^{na}\), we conclude
\[
 \lambda_V(c)\geq-\frac1a\log q_a(c)>0.
 \tag{8}
\]

For fixed \(v_a>0\), the standard normal tail asymptotic (or the elementary logarithmic Mills bound) gives
\[
 \lim_{c\to\infty}c^{-2}\log
 \left[-\log(2\Phi(c/\sqrt{v_a})-1)\right]=-\frac{1}{2v_a}.
\]
Indeed writing \(z=2(1-\Phi(c/\sqrt{v_a}))\), we have \(-\log(1-z)\sim z\) as \(z\downarrow0\), and \(\log(1-\Phi(x))=-x^2/2+o(x^2)\). The constant \(1/a\) in (8) has no effect on this scale. Thus
\[
 \liminf_{c\to\infty}c^{-2}\log\lambda_V(c)\geq-\frac1{2v_a}.
\]
By (6), \(v_a\to\sigma_V^2\), and the liminf is at least the right side of (7). Combine with the source's Corollary 1.2, namely the upper bound (2). This proves (7). \(\square\)

The use of sparse samples here is different from assuming a mixing representation or inferring conditional independence from a small pairwise covariance. The absolute row-sum bound controls the entire covariance matrix for arbitrarily many previous observations and proves the uniform conditional estimate needed for the exponential survival bound.

## 3. Application to fBm and the white-in-time SPDE

For standard fBm \(B_H\) of any \(H\in(0,1)\), its Lamperti covariance at \(u\geq0\) is
\[
 R_H(u)=\frac12e^{-Hu}\big[1+e^{2Hu}-(e^u-1)^{2H}\big]
 =\frac12\left[e^{-Hu}+e^{Hu}\left(1-(1-e^{-u})^{2H}\right)\right].
 \tag{9}
\]
For \(u\geq\log2\) the mean value theorem applied on \(z\in[1/2,1]\) to \(z^{2H}\) bounds \(1-(1-e^{-u})^{2H}\leq C_H e^{-u}\). Consequently
\[
 |R_H(u)|\leq C'_H(e^{-Hu}+e^{-(1-H)u}),
\]
which implies (6). Theorem 2 yields
\[
 \lim_{c\to\infty} c^{-2}\log\lambda_{B_H}(c)=-1/2.
 \tag{10}
\]
Replacing \(c\) by \(c/K_0\) gives the second formula in (5).

For the time-white-noise process of §1, set \(r=\beta/\gamma\in(0,1)\) and \(H=(1-r)/2\). By the time-white covariance calculation appearing after (3.10) of the source, for \(t\geq s>0\) a positive constant \(A\) satisfies
\[
 E[X(t)X(s)]
 =A\int_0^s (t-s+2v)^{-r}\,dv
 =\frac{A}{2(1-r)}\big[(t+s)^{1-r}-(t-s)^{1-r}\big].
 \tag{11}
\]
For the Lamperti transform with index \(H\), take \(t=e^u,s=1\) and multiply (11) by \(e^{-Hu}\). For \(u\geq\log2\), this gives
\[
 |R_X(u)|\leq C e^{Hu}
 \left[(1+e^{-u})^{2H}-(1-e^{-u})^{2H}\right]
 \leq C'e^{-(1-H)u}.
 \tag{12}
\]
The last bound follows by the mean value theorem on \([1/2,3/2]\). Thus (6) holds also for \(X\). Theorem 2 gives the first formula in (5), with \(\sigma_X^2=\operatorname{Var}(X(1))>0\) directly from (11).

It remains to compare the constants. The source's Lemma 3.10 gives \(K_0 B_H=X+S\), where \(X,S\) are independent and \(B_H(1)\) has variance 1. Therefore
\[
 K_0^2=\sigma_X^2+\sigma_S^2.
\]
The variance \(\sigma_S^2\) is strictly positive: formula (3.16) in the source gives a stochastic integral with nonzero kernel \((1-e^{-|\xi|^\gamma})/|\xi|^{(d+\gamma-\beta)/2}\), square-integrable in the source's white-noise measure by \(\beta<\gamma\) and \(\beta>0\). It is not zero on a set of positive Lebesgue measure in \(\mathbb{R}^d\). This proves \(K_0^2>\sigma_X^2\) with precisely the normalization of its comparison theorem. By (5),
\[
 \lim_{c\to\infty}\frac1{c^2}
 \log\frac{\lambda_X(c)}{\lambda_{B_H}(c/K_0)}
 =-\frac12\big(\sigma_X^{-2}-K_0^{-2}\big)<0.
 \tag{13}
\]
Hence the ratio is below 1 for every sufficiently large \(c\), proving (4) and the stated negative answer.

## 4. The time-constant-noise endpoint

The same conclusion (7) also holds for the source's \(\nu=0\) process in Open Problem 3.6, where \(b=\beta/\gamma\in(0,2)\) and \(\alpha=1-b/2\). This endpoint is useful because it shows the large-level rate is independent of the availability of strong local nondeterminism.

Indeed by the residual-variance identity in Open Problem 3.6, polarizing and taking radial coordinates gives, up to a positive scalar,
\[
 E[X(t)X(s)] = A\int_0^\infty(1-e^{-tr})(1-e^{-sr})r^{b-3}\,dr .
 \tag{14}
\]
The integral is finite by \(0<b<2\). Taking \(t=e^u\geq2,s=1\), split the integral into \(0<r<1/t\), \(1/t\leq r\leq1\), and \(r>1\). On the first interval use the product bound \(tr^2\), obtaining \(O(t^{1-b})\); on the second use the bound \(r\), obtaining \(O(t^{1-b})\) for \(b<1\), \(O(\log t)\) for \(b=1\), and \(O(1)\) for \(b>1\); on the third use the bound 1, obtaining \(O(1)\). Thus multiplying by \(t^{-\alpha}\) gives
\[
 |R_X(u)|\leq C_b(1+u)e^{-\min(b/2,\,1-b/2)u}.
\]
Condition (6) holds, including at \(b=1\), and Theorem 2 applies. In particular this smooth and exactly predictable endpoint has a positive critical exponent for every finite \(c>0\), and the precise large-boundary constant is still \(1/(2\operatorname{Var}(X(1)))\).

This assertion concerns the persistence exponent of a closed symmetric band; zero conditional variance when observing an accumulating sequence is not a contradiction to the positive conditional innovation variances on a sufficiently sparse grid.

## References and priority scope

* D. Khoshnevisan and C. Y. Lee, *On the passage times of self-similar Gaussian processes on curved boundaries*, arXiv:2506.15949v2 (30 October 2025), https://arxiv.org/pdf/2506.15949v2. Direct Theorem 1.1, Proposition 2.5, Corollary 1.2, Lemma 3.3, the covariance computation following (3.10), Theorem 3.7, Open Problem 3.8 and Lemma 3.10 consulted. The exact upper bound (2), Gaussian decomposition and non-strict exponent comparison are the source's results, explicitly credited here. Open Problem 3.8 appears on pp. 15–16.
* Gaussian least-squares prediction, row-sum spectral bounds, and the ordinary Gaussian Mills logarithmic asymptotic are classical. The additional step is the uniform sparse-sample lower exponent estimate and the resulting variance-exact rate, applied to the literal SPDE comparison problem. No general equality or strictness at all positive boundary levels is asserted.
