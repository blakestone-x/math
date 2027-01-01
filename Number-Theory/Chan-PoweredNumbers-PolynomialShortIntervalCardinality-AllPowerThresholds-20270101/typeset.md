# Polynomial-scale local sparsity of powered numbers for every real threshold greater than one

Blake Stone — January 1, 2027

Conditional on the reported coefficient-uniform moving-binary-form inequality, OpenAI family 383 (December 11, 2026).

## Abstract

Chan's *Powered numbers in short intervals II* (latest arXiv version January 8, 2026) proved a conditional sparse interval count for numbers satisfying \(\operatorname{rad}(n)\le n^{1/k}\) when \(k>5/4\) and explicitly asked whether the range could be extended to every \(k>1\). We prove that extended range with a uniform power saving, under the newly reported moving-form extension of abc. For each real \(k>1\), every sufficiently large interval of some fixed polynomial width \(x^{\delta_k}\) contains at most \(\lfloor k/(k-1)\rfloor\) such integers; there is no arithmetic-progression hypothesis on their locations. For \(k=2\), this recovers the optimal eventual interval cardinality bound two, already implied by the December 2026 Hexagon radical estimate for Erdős's spacing question; squarefull numbers themselves include infinitely many consecutive pairs. We record the resulting elementary uniform counting consequences for Chan's 2022 squarefull interval problem, not as a new spacing theorem. We do not claim the full conjectural square-root counting bound for every interval length.

## 1. Historic questions, definitions and results

For \(n\ge1\) write \(R(n)=\log\operatorname{rad}(n)\), with \(\operatorname{rad}(1)=1\). For real \(k>1\), call a positive integer \(n\) **\(k\)-powered** if
\[
 R(n)\le k^{-1}\log n .
\]
This agrees with the Mazur-inspired definition in Tsz Ho Chan, *Powered numbers in short intervals II*, [arXiv:2406.10014v2](https://arxiv.org/abs/2406.10014v2) (January 8, 2026), [actual PDF](https://arxiv.org/pdf/2406.10014v2), p. 2. Define the count
\[
 P_k(x,y)=\#\{n\in\mathbb Z_{>0}:x<n\le x+y,\ R(n)\le k^{-1}\log n\}.
\]
A positive integer is \(k\)-full for integer \(k\ge2\) if all its positive prime exponents are at least \(k\); in particular a squarefull integer is 2-full. Every \(k\)-full integer is \(k\)-powered.

Chan's latest Theorem 3 (p. 3) conditionally on classical abc provides, for \(k>5/4\), a uniform upper bound of the form \(O_k(y/\exp(C_k(\log\log y)^c))\) for \(1\le y\le x\), in the nontrivial large-\(y\) range. Immediately following that theorem he explicitly asks whether the range can be extended all the way to \(k>1\), using other identities or ideas. We answer that extension question under the reported moving-binary-form theorem, with a stronger estimate.

**Theorem A.** Assume the moving-form input in Section 2. For every fixed real \(k>1\) there exist \(\delta_k\in(0,1/4)\), \(C_k>0\), \(x_0(k)\) such that for every real \(x\ge x_0(k)\),
\[
 P_k(x,x^{\delta_k})\le \left\lfloor\frac{k}{k-1}\right\rfloor .
 \tag{1}
\]
For every real \(x\ge1,\ 1\le y\le x\), we then have
\[
 P_k(x,y)\le C_k(1+y/x^{\delta_k}),
 \qquad
 P_k(x,y)\ll_k y^{1-\delta_k}.
 \tag{2}
\]
In particular there is a uniform power saving for **all \(k>1\)**. In addition, for each fixed \(\epsilon>0\), setting \(a=1/k+\epsilon\), one has the stronger optimized counting estimate
\[
 P_k(x,y)\ll_{k,\epsilon} y^{a/(a+\delta_k)}
 \qquad(1\le y\le x).
 \tag{3}
\]
For \(0<\epsilon<1-1/k\), the exponent in (3) is also a strict improvement on \(1-\delta_k\) when \(a+\delta_k<1\); improvement is not needed to assert a power saving.

For a second historical question, Chan's *A note on powerful numbers in short intervals*, [arXiv:2207.08874v1](https://arxiv.org/abs/2207.08874), [actual PDF](https://arxiv.org/pdf/2207.08874), pp. 1–2, Conjecture 1 asks whether for each integer \(k\ge2\) the \(k\)-full interval count \(Q_k(x+y)-Q_k(x)\) is \(O_k(y^{1/k})\) uniformly in \(1\le y\le x\), \(Q_k(t)\) denoting the total up to \(t\). Its Theorem 5 conditionally on ordinary abc proves only \(O(y/\log^{1+c}(y+1))\) for squarefull numbers using the exclusion of 3-term arithmetic progressions of squarefull integers at sufficiently short scales (proof, §6). The earlier De Koninck–Luca–Shparlinski, *Powerful numbers in short intervals*, Bull. Austral. Math. Soc. 71 (2005), 11–17, [primary PDF](https://www.jeanmariedekoninck.mat.ulaval.ca/fileadmin/Documents/Publications/2005_powerful_numbers_in_short_intervals.pdf), Theorem 2, gives a conditional at-most-one result for \(k\)-full numbers at width \(x^{1-(2+\epsilon)/k}\), which does not give a positive polynomial-width assertion at \(k=2\). Chan's 2022 Theorem 4 gives the corresponding \(O_\epsilon(y^{(2+\epsilon)/k})\) estimate for \(k\ge3\), including a correction of the earlier gcd handling. Those antecedents are not claimed as new.

The local squarefull specialization is already known conditionally: the Hexagon research note *A conditional proof of Erdős's spacing conjecture for powerful numbers*, [2612.02694v1](https://hexagonmath.org/pdf/2612.02694v1) (December 16, 2026), actual p. 1 equation (1), proves \(\log\operatorname{rad}(n(n+a)(n+b))\ge (7/4)\log n-K\log b\) using the same reported moving binary forms theorem. It directly implies exclusion of three 2-powered numbers in a sufficiently short polynomial-width interval, since their combined log radical is at most \((3/2)\log n+O(1)\). It explicitly resolves the arbitrary-gap strengthening of Erdős Problem #364 stated in Erdős's 1976 article, *Problems and results on number theoretic properties of consecutive integers and related questions*, [primary p. 31](https://old.renyi.hu/~p_erdos/1976-39.pdf#page=7). Its revised manuscript [2612.02694v2](https://hexagonmath.org/pdf/2612.02694v2), Theorem 1, proves a stronger exponent strictly greater than \(1/5\) for three powerful numbers under the joint radical hypothesis, and Theorem 4 treats arbitrary integer fullness orders \(r\ge2\). The newer all-real-threshold result below is not a first solution of Erdős's spacing conjecture. Its essential new range, including \(1<k\le5/4\), requires more than three terms and is not covered by those triple or integer-full results.

**Theorem B (known local specialization and counting consequences).** Under the same input there is an absolute \(\delta\in(0,1/4)\) such that, for all sufficiently large real \(x\),
\[
 Q_2(x+x^\delta)-Q_2(x)\ \le\ P_2(x,x^\delta)\ \le\ 2.
 \tag{4}
\]
Both bounds of two are sharp even for unit-size gaps, in the sense that infinitely many pairs of consecutive squarefull integers exist. Moreover, uniformly for \(1\le y\le x\),
\[
 Q_2(x+y)-Q_2(x)\ll1+y/x^\delta,\qquad
 Q_2(x+y)-Q_2(x)\ll y^{1/(1+2\delta)}.
 \tag{5}
\]
Thus we obtain the conjectured \(O(\sqrt y)\) bound at least throughout \(1\le y\le x^{2\delta}\), and a power-saving estimate uniformly over the entire requested range. We do not solve the entire 2022 Conjecture 1 for unrestricted \(x,y\), or the separate exact finite nonexistence of three consecutive powerful integers. In particular (4) excludes all sufficiently large triples in this polynomial-width range, without settling any possible small exceptions.

## 2. Exact conditional input

We use the reported OpenAI *The abc conjecture*, December 11, 2026, Theorem B, [primary manuscript](https://github.com/openai/math/tree/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-abc-conjecture-December-11-2026), [exact statement and normalization](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-abc-conjecture-December-11-2026/build/main.tex#L163-L188). Its rational-field special case asserts that for every fixed \(D\ge3\) and \(\eta>0\), every squarefree binary form \(F\) of degree \(D\) over \(\mathbb Q\) and projective rational point \(P\) not in its zero divisor satisfy
\[
 (D-2-\eta)h(P)
 \le N^{(1)}_{\mathbb Q}(F,P)+C_{D,\eta}(1+h(F)).
 \tag{6}
\]
Here \(N^{(1)}_{\mathbb Q}\) is the finite contact count, counting each contacting prime once with weight \(\log p\); the coefficient coordinates of \(F\) and projective point coordinates are separately locally primitive. \(h(F)\) is the logarithmic projective coefficient height, \(h(P)\) the absolute logarithmic height. For primitive integral form coefficients and primitive integral coordinates this is exactly \(\log\operatorname{rad}|F(P)|\). We assume the coefficient-uniform statement (6), which is stronger than just applying a fixed-form inequality with a constant allowed to depend arbitrarily on \(F\). No independent verification of the originating input is claimed.

The proof mechanism below is a single fixed-degree translated form, related to the fixed-support moving-form method of the companion Erdős–Turk and Bui–Pratt–Zaharescu short-interval results. We do not assert a first use of binary forms or the ordinary abc exclusion of finite fixed patterns.

## 3. A full class of variable-position local obstructions

We first prove a slightly more general statement about numbers with small radicals. Fix an integer \(r\ge2\) and nonnegative real constants \(\lambda_1,\ldots,\lambda_r\) with
\[
 \sum_{i=1}^r\lambda_i<r-1.
 \tag{7}
\]
Then there exists \(\delta>0\), depending only on this tuple, such that all sufficiently large \(x\) admit no distinct integers
\[
 x<n_1<\cdots<n_r\le x+x^\delta
 \qquad\text{with}\qquad
 R(n_i)\le\lambda_i\log n_i \quad(1\le i\le r).
 \tag{8}
\]
The order of the thresholds in (8) does not matter for the conclusion.

To prove this, let \(n=n_1\), \(h_i=n_i-n_1\), so \(h_1=0\) and the integer offsets are distinct, with \(0\le h_i\le x^\delta\le n^\delta\). Consider the form
\[
 F(X,Y)=Y\prod_{i=1}^r(X+h_iY).
\]
It is squarefree of degree \(D=r+1\ge3\), since all finite roots \(-h_i\) are distinct and none is the infinity root from \(Y\). It is primitive because its \(X^rY\) coefficient is one. Its coefficient height satisfies
\[
 h(F)\le \sum_i\log(1+h_i)
 \le r\log(1+n^\delta)\le r\delta\log n+r\log2.
 \tag{9}
\]
The first inequality follows by bounding each coefficient by the sum of their absolute values, which is \(\prod_i(1+h_i)\). At \(P=(n:1)\), \(F(P)=\prod_i n_i\ne0\). By (6),
\[
 R\left(\prod_i n_i\right)
 \ge(r-1-\eta-C_{r+1,\eta}r\delta)\log n
 -C_{r+1,\eta}(1+r\log2).
 \tag{10}
\]
On the other hand (8), the elementary subadditivity of the log radical on products, and \(n_i\in[n,n+n^\delta]\) imply, if \(0<\delta<1\),
\[
 R\left(\prod_i n_i\right)\le \sum_iR(n_i)
 \le\left(\sum_i\lambda_i\right)\log n+O_{r,\lambda}(1).
 \tag{11}
\]
Choose \(\eta>0\) smaller than one third of the positive gap \(r-1-\sum_i\lambda_i\), and then fix \(0<\delta<1/4\) so small that \(C_{r+1,\eta}r\delta\) is also smaller than one third of that gap. Equations (10) and (11) contradict each other for large \(n\). All degree parameters and constants were chosen with the tuple fixed, before \(x\) varies. There is no use of an abc estimate with degree increasing as \(x\) grows.

For each real \(k>1\) take
\[
 r=\left\lfloor\frac{k}{k-1}\right\rfloor+1,\qquad
 \lambda_i=1/k .
\]
Then \(r>k/(k-1)\), which is exactly \(r/k<r-1\). By (8) no interval of the chosen width \(x^{\delta_k}\) for sufficiently large \(x\) contains \(r\) distinct \(k\)-powered numbers. This proves (1), including the threshold cases when \(k/(k-1)\) is an integer. For \(k=2\), \(r=3\), giving the bound two in (4). Although (7) is useful for mixed thresholds, we make no claim that it characterizes all possible local radical patterns.

## 4. Uniform power savings, with and without a global count

Fix \(k>1\) and its exponent \(\delta_k>0\). Partition \((x,x+y]\) into at most \(1+y/x^{\delta_k}\) consecutive disjoint half-open intervals, each of length at most \(x^{\delta_k}\). Each left endpoint \(z\) is at least \(x\), so \(x^{\delta_k}\le z^{\delta_k}\). For \(x\ge x_0(k)\), (1) applies to each such interval and gives the first bound in (2). For \(x<x_0(k)\) and \(1\le y\le x\), enlarge a constant depending only on \(k\) to cover all finitely bounded \(x+y\). Since \(x\ge y\ge1\), \(1+y/x^{\delta_k}\le1+y^{1-\delta_k}\le2y^{1-\delta_k}\), proving the second bound in (2).

The global estimate used for (3) is classical here: Jörg Brüdern and Olivier Robert, *On the distribution of powered numbers*, Open Mathematics 22 (2024), 20240007, [DOI 10.1515/math-2024-0007](https://doi.org/10.1515/math-2024-0007), actual Eq. (1.1), explicitly gives this upper bound and proceeds to stronger global asymptotics. We include an elementary proof of the upper estimate to keep the local argument self-contained; the global count itself is not new. For \(X\ge2\) partition the \(k\)-powered integers at most \(X\) according to their radical \(q\le X^{1/k}\). Each \(n\) with radical exactly \(q\) has \(n=qm\) where every prime dividing \(m\) divides \(q\). For fixed \(\epsilon>0\),
\[
 \#\{m\le X/q:\ p\mid m\Rightarrow p\mid q\}
 \le (X/q)^\epsilon \prod_{p\mid q}(1-p^{-\epsilon})^{-1}
 \ll_\epsilon X^\epsilon .
\]
In the last inequality, for all sufficiently large primes \(p\), \((1-p^{-\epsilon})^{-1}\le p^\epsilon\); finitely many smaller primes contribute a fixed multiplicative constant. Therefore the global number of \(k\)-powered integers at most \(X\) is \(O_\epsilon(X^{1/k+\epsilon})\). Since \(x+y\le2x\), this gives \(P_k(x,y)\ll_{k,\epsilon}x^a\) with \(a=1/k+\epsilon\). Combining with (2), if \(x\le y^{1/(a+\delta_k)}\) use this global bound, whereas if \(x>y^{1/(a+\delta_k)}\) use the partition bound. In both cases \(P_k(x,y)\ll_{k,\epsilon}y^{a/(a+\delta_k)}\) because \(y\ge1\), proving (3).

For squarefull numbers themselves one avoids the arbitrary \(\epsilon\) in the global estimate. Every squarefull integer has a representation \(n=a^2b^3\) with \(b\) squarefree and \(a,b\ge1\): for each prime exponent \(e\ge2\), assign it to the cubic factor exactly when \(e\) is odd, and use the remaining even exponent in \(a^2\). Hence
\[
 Q_2(X)\le\sum_{b\ge1}\sqrt{X/b^3}\ll\sqrt X.
\]
Applying the identical partition/global combination with \(a=1/2\) and \(\delta=\delta_2\) proves (5). When \(y\le x^{2\delta}\), one directly has \(y/x^\delta\le\sqrt y\), giving the claimed square-root-count subrange.

## 5. Sharpness of the local cardinality two

The known elementary construction of consecutive squarefull pairs comes from Pell's equation. For \(\ell\ge1\), put
\[
 v_\ell+u_\ell\sqrt8=(3+\sqrt8)^\ell .
\]
The positive integers \(u_\ell,v_\ell\) satisfy \(v_\ell^2-8u_\ell^2=1\). Thus \(8u_\ell^2\) and \(v_\ell^2\) are consecutive distinct positive integers tending to infinity. Both are squarefull: every prime dividing the squared factor has exponent at least two and the extra prime 2 in the first has exponent at least three. They are consequently both 2-powered. Any such pair far enough out fits inside a half-open interval of width \(x^\delta\), for example with \(x=8u_\ell^2-1\). This proves that the bound two in (4) cannot be replaced by one for those eventual polynomial widths, and indeed there are pairs at distance one. No claim is made that a similar cardinality bound is sharp for every other real \(k>1\). The Pell construction itself is classical and not a new discovery.

## 6. Exact scope and antecedents

The new conditional consequence is the all-threshold \(k>1\) polynomial-width bound without any arithmetic-progression restriction and the resulting uniform power savings. This directly addresses the extension question following Theorem 3 of the January 2026 arXiv version of Chan's paper, by a moving-form argument rather than searching for more arithmetic-progression polynomial identities. For the 2022 uniform squarefull-count question, the stated elementary consequences of the already known conditional spacing result improve the older logarithmic estimate and recover its conjectured exponent in the specified short-range subdomain; no independent priority for that spacing specialization is claimed. Classical abc consequences for fixed patterns, the 2005/2022 \(k\)-full large-power pair exclusion, the progression bounds in the cited works, and the Pell pairs are all antecedents, not claimed here as first results. The argument neither checks the reported abc proof independently, nor supplies an explicit numerical \(\delta_k\) or a numerical effective starting point. In particular it does not assert that every small finite exceptional triple of consecutive squarefull numbers has been eliminated.

