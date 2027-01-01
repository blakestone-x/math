# The logarithmic square-subset spacing conjecture follows from uniform moving binary forms, with a stronger limit

Blake Stone — December 31, 2026. Conditional consequence of the reported OpenAI moving-binary-form theorem (family 383).

## Abstract

Erdős, Graham and Selfridge introduced the least positive interval length needed to complete a nonsquare integer to a square by multiplying by distinct larger integers in that interval. In 2023 Bui, Pratt and Zaharescu conjectured a pointwise lower bound of \((\log n)^{1-c}\) for every fixed \(0<c<1\), after disproving the earlier proposed universal power lower bound of Granville. We prove, under the moving-binary-forms inequality stated in OpenAI's December 11, 2026 preprint *The abc conjecture*, the stronger limit \(t_n/\log n\to\infty\) along nonsquares. The mechanism first applies a fixed-degree radical estimate to an arbitrary subcollection of factors in a square product, forcing the number of factors to remain bounded if the interval is logarithmically short. The same uniform estimate then applies to the full product, giving a contradiction. We credit the recent Hexagon powerful-number spacing result for the degree-four antecedent and do not assert that qualitative classical abc alone provides the uniform input.

## 1. Exact source question

For a positive integer \(n\), let
\[
t_n=\min\{t\in\mathbb Z_{\ge0}: n\prod_{j\in J}(n+j)\text{ is a square for some }J\subseteq\{1,\ldots,t\}\}.
\]
This is finite: \(n\cdot4n=(2n)^2\), and \(t_n=0\) if and only if \(n\) is a square. We restrict to nonsquares below.

The primary source is H. M. Bui, K. Pratt and A. Zaharescu, *A problem of Erdős–Graham–Granville–Selfridge on integral points on hyperelliptic curves*, Mathematical Proceedings of the Cambridge Philosophical Society, DOI [10.1017/S0305004123000488](https://doi.org/10.1017/S0305004123000488), [arXiv:2211.12467](https://arxiv.org/abs/2211.12467). In the actual arXiv manuscript p. 20 (PDF page index 19), Conjecture 1 asserts that for every fixed \(0<c<1\) and all sufficiently large nonsquare \(n\),
\[
t_n\ge(\log n)^{1-c}.
\]
The preceding paragraph notes an elementary Runge-type lower bound \(\gg\log n/\log\log n\) when a minimal square product has an even number of factors, and seeks a comparable conclusion generally. Their earlier Theorem 1.1 refutes the original suggestion of a positive power lower bound for all nonsquares, so that earlier question is not being reopened here.

## 2. Precise new input and statement

We assume the mathematical statement of Theorem B (Moving binary forms), OpenAI, *The abc conjecture*, December 11, 2026, [primary manuscript](https://github.com/openai/math/tree/main/preprints/The-abc-conjecture-December-11-2026), actual [TeX lines 179–188](https://github.com/openai/math/blob/main/preprints/The-abc-conjecture-December-11-2026/build/main.tex#L180). Its specialization to \(\mathbb Q\) is as follows. For each fixed integer \(r\ge3\) and real \(\eta>0\), there is a constant \(C_{1,r,\eta}\) such that for every squarefree binary form \(F\) of degree \(r\) over \(\mathbb Q\) and every rational projective point \(P\) outside its zero divisor,
\[
 (r-2-\eta)h(P)
 \le N_{\mathbb Q}^{(1)}(F,P)+C_{1,r,\eta}(1+h(F)).
 \tag{1}
\]
Here \(h\) is the absolute logarithmic projective height with maximum norm at infinity, and the truncated count takes each finite prime at which the separately primitive form and point reduce to \(F(P)=0\) once. In particular for a primitive integral form and a primitive integral pair \((x,y)\), the count is \(\log\operatorname{rad}|F(x,y)|\). Uniformity of \(C_{1,r,\eta}\) in the coefficients for fixed \(r,\eta\) is the key. We assume this reported theorem, not an independently certified complete proof of it.

**Theorem.** Under (1) for each fixed \(r\ge4\) (for the single choice \(\eta=1/4\), already enough),
\[
 \lim_{\substack{n\to\infty\\ n\text{ nonsquare}}}\frac{t_n}{\log n}=+\infty.
 \tag{2}
\]
Thus the entire Conjecture 1 of Bui–Pratt–Zaharescu follows, with a stronger logarithmic limit rather than merely fractional powers of \(\log n\).

The claimed limit is a conditional consequence of the stated new theorem. We do not claim that classical abc alone, or machine checks of a separate classical abc Lean statement, establish (1).

## 3. Uniform subcollection estimate

Let \(n\ge2\), \(t\ge1\), and suppose a square product
\[
 Q=\prod_{i=1}^{k}(n+j_i)
\]
has distinct shifts \(0=j_1<j_2<\cdots<j_k\le t\). Choose any \(\ell\) factors with \(\ell\ge3\), containing \(n\), and write their shifts as \(0=a_1<a_2<\cdots<a_\ell\le t\). Let \(M=\prod_{i=1}^{\ell}(n+a_i)\) and use the primitive degree-\(\ell+1\) binary form
\[
 F(X,Y)=Y\prod_{i=1}^{\ell}(X+a_iY).
\]
It is squarefree over \(\mathbb Q\), since it has exactly the \(\ell\) distinct finite roots \(-a_i\) and the one root at infinity. Its coefficient of \(X^\ell Y\) is 1, making it primitive. The point \(P=(n:1)\) is primitive and has height \(\log n\); \(F(n,1)=M>0\). Every coefficient has modulus at most \((1+t)^\ell\), as is seen by evaluating the sum of its nonnegative coefficients at \(X=Y=1\). Thus (1), with \(r=\ell+1\) and \(\eta=1/4\), gives uniformly in all these shifts:
\[
 \log\operatorname{rad} M
 \ge(\ell-1-\eta)\log n - C_\ell(1+\ell\log(1+t)).
 \tag{3}
\]
Here \(C_\ell=C_{1,\ell+1,\eta}\) is fixed for fixed \(\ell\). This is an all-fixed-degree version of the exact uniform degree-four radical argument given in *A conditional proof of Erdős's spacing conjecture for powerful numbers*, Hexagon [2612.02694v1](https://hexagonmath.org/pdf/2612.02694v1), December 16, 2026, equation (1). That work derives a power gap for three powerful numbers under the same moving-forms hypothesis. We use precisely its radical mechanism and do not claim first three-factor uniform spacing.

Let \(S(M)=\prod_{p:v_p(M)=1}p\) denote the product of the primes occurring exactly once. For each prime dividing \(M\) it is immediate by its valuation that \((\operatorname{rad}M)^2\le M S(M)\). Since \(M\le(n+t)^\ell\), we obtain
\[
 \log S(M)\ge(\ell-2-2\eta)\log n
 -2C_\ell(1+\ell\log(1+t))-\ell\log(1+t/n).
 \tag{4}
\]
On the other hand, every prime with valuation exactly one in \(M\) divides some chosen factor \(n+a_i\). Because the full product \(Q\) is a square, that prime must also divide a factor of \(Q/M\); otherwise its valuation in \(Q\) would be one. The two shifts are distinct integers differing by at most \(t\), so the prime is at most \(t\). It follows that
\[
 \log S(M)\le\theta(t):=\sum_{p\le t}\log p.
 \tag{5}
\]
Combining (4)–(5) yields a lower bound on \(\theta(t)\) valid for every such subcollection. The key use of the total square requirement is precisely the confinement in (5). If the selected collection is the entire product, \(S(M)=S(Q)=1\), giving the stronger upper bound zero on the left of (4).

## 4. Proof of the main theorem

Suppose contrary to (2) that for some fixed real \(A>0\) there is a sequence of nonsquare \(n\to\infty\) such that \(t_n\le A\log n\). Choose for each \(n\) a square product witnessing \(t_n\) and write its number of factors as \(k\). We have \(k\ge2\), since \(n\) is not square.

Choose a single fixed integer \(\ell\ge3\) with \(\ell-2-2\eta>A+1\). If \(k\ge\ell\), apply (4)–(5) to any \(\ell\) factors containing \(n\), with \(t=t_n\). Because \(\ell\) and \(A\) are fixed and \(t\le A\log n\), the last two terms on the right of (4) are \(o(\log n)\), uniformly. The prime number theorem gives \(\theta(t)\le\theta(A\log n)=(A+o(1))\log n\). Hence (4)–(5) would imply
\[
 (A+o(1))\log n\ \ge\
 (\ell-2-2\eta-o(1))\log n,
\]
an impossibility for large \(n\). Thus \(k<\ell\) eventually. Alternatively the classical Chebyshev upper bound \(\theta(x)\le C_0x\) suffices by choosing \(\ell>C_0A+4\); no precise prime-counting asymptotic is needed.

The crucial outcome is that the total number of factors is bounded by a constant depending on \(A\), not on \(n\). For any \(3\le k<\ell\), apply (4) with the full product \(M=Q\) and \(\ell\) there replaced by this \(k\). Since \(Q\) is a square, \(\log S(M)=0\), whereas (4) requires
\[
 0\ge(k-2-2\eta)\log n-o(\log n).
\]
With \(\eta=1/4\) the coefficient is at least \(1/2\). The finitely many \(k\)'s ensure the error is uniformly \(o(\log n)\). This is impossible for large \(n\).

The only remaining case is \(k=2\). Then \(n(n+j)\) is a square with \(0<j\le t_n\). The two positive integers have the same squarefree part, so write \(n=a x^2\), \(n+j=a y^2\) with \(a\ge1\) squarefree and integers \(1\le x<y\). Thus
\[
 j=a(y^2-x^2)\ge a(2x+1)>2a x=2\sqrt{a n}\ge2\sqrt n.
\]
This too contradicts \(j\le A\log n\) for large \(n\). All possible cases have been excluded, establishing (2).

Since \(t_n/\log n\to+\infty\) implies \(t_n\ge\log n\) eventually along nonsquares, it implies \(t_n\ge(\log n)^{1-c}\) for every \(0<c<1\), as asserted by the source conjecture.

## 5. Scope and additional quantitative interpretation

For each fixed \(A\), the proof uses (1) only in the finitely many degrees \(4,\ldots,\ell+1\) with a single tolerance \(\eta=1/4\), where \(\ell>A+4\) can be chosen using the prime number theorem as above (or a larger value with the Chebyshev bound). In particular it does not require any estimate that is uniform when the degree grows with \(n\). This matters because the reported moving-forms theorem permits the implied constant to depend on the degree. We deliberately avoid asserting an explicit quantitative divergent factor beyond (2); that would require tracking the degree dependence of those constants.

The proof also gives the following useful intermediate statement. Whenever square products of the indicated form have \(k\) factors and \(k\ge \ell\) for a fixed \(\ell\ge3\), the inequality
\[
 \theta(t)\ \ge\
 (\ell-2-2\eta)\log n
 -2C_\ell(1+\ell\log(1+t))-\ell\log(1+t/n)
\]
must hold, without requiring that the product length be bounded. Once \(t=O(\log n)\), this immediately bounds \(k\). Applying the same estimate to the full square product is the additional step that upgrades a constant-times-logarithm lower bound from three selected factors to the divergent ratio (2).

Classical abc with fixed shifts would give a constant depending arbitrarily on those shifts and would not suffice for the argument as written. The recent Hexagon three-factor spacing result explicitly isolates the required uniform moving-form input; its degree-four argument and the prime-occurring-once inequality are direct antecedents. The distinct contribution here is the subcollection-to-bounded-full-collection argument and the resulting full Bui–Pratt–Zaharescu logarithmic conjecture, strengthened to (2), conditional on the reported new theorem. The original Granville power bound remains refuted as proved by Bui–Pratt–Zaharescu; no conflicting universal power claim is made. No independent foundational verification of the OpenAI theorem or unconditional claim is asserted.
