# Bivariate Pareto record variance constants cannot be proportional to the killed-mark probabilities

2026-12-27. Conditional companion to the exact fluctuation theorem; independent audit required before release. This addresses a specific additional suggestion, not a separate program count.

J. A. Fill, *Breaking bivariate records*, arXiv:1901.08232v1, preprint p.17 Remark4.8(b), https://arxiv.org/pdf/1901.08232#page=17, explicitly suggests the standard deviation coefficients \(s_k\equiv 2^{-(k+1)}s\) in the variance asymptotics \(\operatorname{Var}R_{n,k}\sim s_k^2(\log n)^2\), with \(s^2=\pi^2/6+\gamma^2\) the already known total-record-count variance coefficient. Direct rendered PDF p.17 was inspected, confirming the multiplicative s is present (some text extractions omit it). We show this particular proposed proportionality is impossible, not disprove the existence/positivity/joint CLT predictions themselves, which the fluctuation companion establishes.

Use the covariance form \(\Gamma_2\) of exact fluctuation companion 29,337B SHA256 4cbf9565ae1cbc86e49e6e87812ff900ba1987fcddfc6c0d8f745f39c80f1c8f, namely the absolutely convergent stationary covariance series (2), covariance limits (1), uniform spatial covariance bound (7), and strictly positive definiteness on finite linearly independent families of bounded eventually constant scores (the space ℱ of the main theorem), proved in §7. Put \(\|f\|_*=\sqrt{\Gamma_2(f,f)/2}\) for bounded scores f. It is a seminorm on all bounded scores by positive semidefiniteness, and a genuine inner-product norm on each finite-dimensional subspace of ℱ by the stated positive definiteness. Its triangle inequality also follows directly as a limiting centered L² norm. All scores used below (1, each e_k, and h_M) belong to ℱ. In source normalization \(s_k=\|e_k\|_*\) for \(e_k(j)=\mathbf1_{\{j=k\}}\), \(s=\|1\|_*>0\), the latter by the known unmarked variance coefficient or its positive limit. By positive definiteness for the linearly independent pair \(e_0,e_1\), strict Cauchy–Schwarz gives a positive deficit
\[
\Delta=\|e_0\|_*+\|e_1\|_*-\|e_0+e_1\|_*>0.
\]
There is no unproved interchange of countable variance and limit here: let \(h_M(j)=\mathbf1_{\{j>M\}}\). For each fixed spatial unit cell, the stationary full record count is finite a.s. and all K marks there are finite. Thus \(Y_z(h_M)\to0\) a.s. and in L² by domination by the full record count with finite second moment. Every summand of \(\Gamma_2(h_M,h_M)\) tends to zero by Cauchy–Schwarz; the uniform exponential covariance bound (7) applies with norm-one scores independently of M. Dominated summation proves \(\|h_M\|_*\to0\).

For \(M\ge1\),
\[
s=\|1\|_*
=\left\|e_0+e_1+\sum_{k=2}^M e_k+h_M\right\|_*
\le \sum_{k=0}^M s_k-\Delta+\|h_M\|_*.
\]
Passing \(M\to\infty\) yields \(\sum_{k\ge0}s_k\ge s+\Delta>s\) (including if the sum is infinite). But the suggested proportional values \(s_k=2^{-(k+1)}s\) would sum exactly to s. This contradiction rigorously excludes the whole proportionality specification. More generally in any fixed d the corresponding total variance norm is strictly less than the sum of component standard-deviation norms, by the same argument. No individual coefficient is evaluated, and no claim of negative correlations or a quantitative deficit value is made. The argument uses the actual positive definite covariance and uniform summability theorem, not merely a finite-dimensional heuristic or the marginal mark probabilities. The simple norm contradiction was suggested during independent energy-lane review, credited here.