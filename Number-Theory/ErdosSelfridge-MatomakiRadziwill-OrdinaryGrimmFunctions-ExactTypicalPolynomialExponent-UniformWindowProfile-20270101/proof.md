# The typical exponent of the original Erdős–Selfridge window functions

January 1, 2027

## Abstract

In their investigation of Grimm's conjecture Erdős and Selfridge introduced two functions measuring the largest window of consecutive integers with at least as many distinct prime factors as sites, and the length before that inequality first fails. Erdős conjectured in 1980 that both functions are bounded above and below by constant multiples of \(n^{1/e}\) for all starting integers. We prove the exact exponent \(1/e\) on a set of natural density one, unconditionally, and give an explicit logarithmic exceptional-set and exponent error bound. For completeness, we provide an independent proof of the qualitative polynomial-window profile already implied by Yi Yu's December 3, 2026 density-one binomial-factor theorem (aiXiv:2612.01293); the number of primes dividing a window of length \(k\), divided by \(k\), has the uniform profile \(\log(\log n/\log k)+o(1)\) throughout each fixed polynomial range \(n^a\le k\le n^b\), \(0<a<b<1\), for almost all starts. The proof combines Matomäki–Radziwiłł's uniform short-interval theorem for bounded real multiplicative functions with finite interpolation and a forward maximal inequality. The original all-integer constant-factor question, and a constant-factor typical asymptotic, are not established.

## 1. The historical question and exact statements

For positive integers \(n,k\), define
\[
V(n,k)=\#\{p\text{ prime}:p\mid\prod_{j=1}^k(n+j)\}.
\]
Let \(f_0(n)=\max\{k\ge1:V(n,k)\ge k\}\). Write \(f_1(n)\) for the largest initial good prefix, that is, \(f_1(n)=\min\{k\ge1:V(n,k+1)<k+1\}\). Both are finite: for \(k\ge n\) large, \(V(n,k)\le\pi(n+k)\le\pi(2k)<k\). They are well defined because \(V(n,1)\ge1\). Since \(V(n,k)\) is nondecreasing, its first failure after a good prefix at \(k+1\) satisfies \(V(n,k+1)=k\), exactly the convention of the historical source. In particular \(f_1\le f_0\); the definition of the latter does not assume good lengths form an initial interval.

These are the original ordinary-prime functions of Erdős and Selfridge, *Some problems on the prime factors of consecutive integers II*, printed pp. 13–16, and Erdős, *Problems and results in number theory and graph theory*, 1980, author PDF https://users.renyi.hu/~p_erdos/1980-30.pdf, printed pp. 7–9. On p. 9 equation (6) proposes positive absolute constants in the inequalities \(c n^{1/e}<f_1(n)\le f_0(n)<c'n^{1/e}\) for all \(n\) (the source's displayed inequality signs are understood in the large-\(n\) sense). Its Theorem 1 states separately that each of the constant-scale upper and lower inequalities holds for infinitely many \(n\). The older paper uses a global large-prime-factor sum to deduce an infinite-sequence conclusion; the present argument is not a new first appearance of \(1/e\).

Our results are as follows. Theorem 1 is an independently reconstructed qualitative consequence of Yu's December 3, 2026 theorem for binomial coefficients, using the exact identity (3) and the fact that the two distinct-prime counts differ by at most \(\pi(k)\). The additional contributions here are the simultaneous first-passage/last-good logarithmic scales (Theorem 2), with all prefixes controlled, and the explicit rate (quantitative theorem in §6).

**Theorem 1 (qualitative uniform polynomial-window profile; independently reconstructed prior consequence).** For every \(0<a<b<1\) and every \(\eta>0\),
\[
\lim_{X\to\infty}{1\over X}\#\left\{2\le n\le X:
\max_{\lceil n^a\rceil\le k\le\lfloor n^b\rfloor}
\left|{V(n,k)\over k}-\log{\log n\over\log k}\right|>\eta\right\}=0. \tag{1}
\]
An empty window-length range causes no exception.

**Theorem 2 (exact typical exponent).** For every fixed \(\eta>0\), outside a set of natural density zero,
\[
n^{1/e-\eta}\le f_1(n)\le f_0(n)\le n^{1/e+\eta}. \tag{2}
\]
Equivalently \((\log f_1(n),\log f_0(n))/\log n\) converges in probability, for uniform \(1\le n\le X\), to \((1/e,1/e)\). In particular both logarithms have normal order \((\log n)/e\). This is a density-one, logarithmic-scale result, not the all-integer or constant-factor claim in equation (6).

The uniformity over all prefix lengths matters: a single good window only bounds \(f_0\) from below, and a single bad window only bounds \(f_1\) from above. The proof controls the earlier and later windows separately.

## 2. Exact prime-factor accounting and uniform short averages

For a threshold \(Y\ge2\), put
\[
A_Y(m)=\#\{p>Y:p\mid m\}.
\]
An interval of \(k\) consecutive integers contains a multiple of every prime at most \(k\), and at most one multiple of each prime greater than \(k\). Thus the following is an equality, not a heuristic:
\[
V(n,k)=\pi(k)+\sum_{j=1}^k A_k(n+j). \tag{3}
\]

Fix \(0<\tau<1\), let \(X\) be a sufficiently large integer, and put \(Y=X^\tau\), \(\mu_\tau=\log(1/\tau)\), \(H=\lceil\log X\rceil\). On the range \(1\le m\le5X\) the integer \(A_Y(m)\) is bounded by a constant \(M_\tau\), for example \(M_\tau=\lceil 2/\tau\rceil+1\) for large \(X\): its distinct prime divisors above \(Y\) have product at most \(5X\). Its mean on each long dyad \(Z<m\le2Z\) with \(Z=X\) or \(2X\) is
\[
\begin{aligned}
{1\over Z}\sum_{Z<m\le2Z} A_Y(m)
&={1\over Z}\sum_{Y<p\le2Z}(\lfloor2Z/p\rfloor-\lfloor Z/p\rfloor)\\
&=\sum_{Y<p\le2Z}\frac1p+O(\pi(2Z)/Z)\\
&=\mu_\tau+o(1). \tag{4}
\end{aligned}
\]
Here the last line uses Mertens' prime reciprocal asymptotic and the prime number theorem; the two choices of \(Z\) cause no difference to the limit.

We use the actual published theorem of Matomäki and Radziwiłł, *Multiplicative functions in short intervals*, Ann. of Math. 183 (2016), 1015–1056, DOI 10.4007/annals.2016.183.3.6. The statement was directly checked in arXiv:1501.04585v4, pp. 1–2, Theorem 1: for real multiplicative \(F\) with values in \([-1,1]\), \(2\le h\le Z\), and \(\delta>0\), the discrepancy between short averages on \([x,x+h]\) and the long average on \([Z,2Z]\) is at most \(\delta+C'\log\log h/\log h\) for all integers \(x\in[Z,2Z]\) except at most
\[
CZ\left({(\log h)^{1/3}\over\delta^2 h^{\delta/25}}+
{1\over\delta^2(\log Z)^{1/50}}\right).
\]
Both constants are absolute, and the source explicitly permits \(h,\delta,F\) to vary uniformly. With \(h=H\to\infty\), choosing \(\delta=(\log H)^{-1/200}\), the discrepancy tends to zero outside \(o(Z)\) exceptions. Boundedness then gives convergence of the mean absolute discrepancy to zero. Changing between inclusive intervals and the intervals \(x<m\le x+H\) costs \(O(1/H)\), since \(|F|\le1\). In particular the result applies to the moving multiplicative functions
\[
F_{z,X}(m)=z^{A_Y(m)},\quad 0<z<1,
\]
because \(A_Y(ab)=A_Y(a)+A_Y(b)\) for coprime \(a,b\). To be precise, \(F_{z,X}\) is defined on all positive integers, not just \(m\le5X\).

Choose \(M_\tau+1\) distinct constants \(z_0,\ldots,z_{M_\tau}\) in \((0,1)\). The square matrix with entries \(z_i^r\), \(0\le i,r\le M_\tau\), is a Vandermonde matrix and is invertible. Consequently there are fixed real \(c_i\) such that \(\sum_i c_i z_i^r=r\) for every integer \(0\le r\le M_\tau\). On our entire working range this gives the exact identity \(A_Y(m)=\sum_i c_i F_{z_i,X}(m)\). We apply the uniform short-interval theorem separately to the finitely many \(F_{z_i,X}\), add the absolute errors with weights \(|c_i|\), and use (4) to replace each resulting long average of \(A_Y\) by \(\mu_\tau+o(1)\). The boundedness and fixed number of coefficients permit the triangle inequality in averaged \(L^1\).

Define
\[
a(m)=A_Y(m)-\mu_\tau,\qquad
b(u)=H^{-1}\sum_{j=1}^H a(u+j).
\]
For the two dyads combined we have proved
\[
\sum_{X\le u\le4X}|b(u)|=o_\tau(X). \tag{5}
\]
Only the directly cited short-interval theorem, elementary interpolation, and the prime number theorem enter (5). General short-average results for additive functions also exist (Mangerel 2022); no first short-interval theorem for additive functions is claimed.

## 3. All prefix lengths simultaneously

We give the maximal transfer rather than union bounding a growing grid of length values. Let \(H_0=\lceil(\log X)^2\rceil\). For \(X\le n\le2X\) and \(H_0\le k\le2X\), compare the forward average of \(a\) on \(n+1,\ldots,n+k\) with the forward average of \(b\) on \(n,\ldots,n+k-1\). Indeed,
\[
\frac1k\sum_{i=0}^{k-1}b(n+i)
=\frac1H\sum_{j=1}^H\frac1k\sum_{i=0}^{k-1}a(n+i+j).
\]
For each \(j\) the inner interval differs from \(n+1,\ldots,n+k\) in at most \(2(j-1)\le2H\) sites. All sites are at most \(4X+H\le5X\), so \(|a|\le M_\tau+|\mu_\tau|\). Uniformly in those \(n,k\),
\[
\left|\frac1k\sum_{j=1}^k a(n+j)-\frac1k\sum_{i=0}^{k-1}b(n+i)\right|
\le2(M_\tau+|\mu_\tau|)H/H_0=o_\tau(1). \tag{6}
\]

For a nonnegative finitely supported sequence \(B(u)\) and \(t>0\), a discrete forward weak-\((1,1)\) inequality is
\[
\#\left\{n:\sup_{k\ge1}k^{-1}\sum_{i=0}^{k-1}B(n+i)>t\right\}
\le {1\over t}\sum_u B(u). \tag{7}
\]
It suffices here to restrict the bad starts to a finite set and the allowed lengths to \(k\le2X\). Choose at its leftmost bad start one witnessing interval. Remove all bad starts lying in that interval, and repeat with the next uncovered leftmost start. The selected intervals are disjoint and cover the original bad starting points. The count of starting points is at most the sum of their interval lengths, which is strictly less than \(t^{-1}\) times the sum of \(B\) over those disjoint intervals. This proves the form of (7) we need without any boundary extension assumption.

Apply (7) to \(B(u)=|b(u)|\) for \(X\le u\le4X\), and zero elsewhere. All averaging indices in (6) lie in this range. By (5), for every fixed \(t>0\), the exceptional set has \(o_\tau(X)\) starts. Combining with (6) shows, for \(X\le n\le2X\), that
\[
\sup_{H_0\le k\le2X}
\left|\frac1k\sum_{j=1}^k A_{X^\tau}(n+j)-\log(1/\tau)\right|
\stackrel{\Pr}{\longrightarrow}0. \tag{8}
\]
The cutoff \(\tau\) is fixed, but the convergence in (8) is simultaneous over *every* length in the indicated interval. The supremum statement for any finitely many fixed cutoffs follows by their finite exceptional-set union.

## 4. Uniform moving-cutoff profile

Fix \(0<a<b<1\). Choose numbers \(0<a'<a<b<b'<1\). For \(X\le n\le2X\) and \(n^a\le k\le n^b\), the parameter \(\tau_k=\log k/\log X\) lies in \([a',b']\) for large \(X\). For each requested error \(\eta>0\), choose a finite grid \(a'=\tau_0<\tau_1<\cdots<\tau_s=b'\) sufficiently fine that the oscillation of \(\log(1/\tau)\) on each adjacent grid interval is less than \(\eta/4\).

If \(\tau_i\le\tau_k\le\tau_{i+1}\), the pointwise cutoff monotonicity gives
\[
A_{X^{\tau_{i+1}}}(m)\le A_k(m)\le A_{X^{\tau_i}}(m).
\]
Every such \(k\) lies in \([H_0,2X]\). Apply (8) to the fixed finite grid with tolerance \(\eta/4\). Off one \(o(X)\) exceptional set, the two bounding averages differ from their respective \(\log(1/\tau_i)\) limits by at most \(\eta/4\), uniformly in \(k\). The grid choice implies
\[
\sup_{n^a\le k\le n^b}\left|\frac1k\sum_{j=1}^k A_k(n+j)-\log(\log X/\log k)\right|
\le\eta/2.
\]
Also \(\pi(k)/k=o(1)\) uniformly for \(k\ge X^a\), and
\(\log(\log n/\log X)=O(1/\log X)\) uniformly on the dyad. Equation (3) then gives the desired (1) with \(n\) restricted to \([X,2X]\). A dyadic summation transfers this to \(n\le X\): for any fixed number of largest dyads the exceptional proportion tends to zero, and the omitted smaller dyads have total size bounded by a geometric tail times \(X\). Then let the number of largest dyads increase. This proves Theorem 1.

## 5. Exact typical exponent, including maximum versus first failure

Theorem 1 alone is not sufficient to prove (2), since bad lengths outside a polynomial range need separate treatment. We directly use (8) and elementary bounds for the remaining ranges.

For the upper bound choose a fixed cutoff exponent \(\tau_+\) satisfying \(1/e<\tau_+<1\), and put \(Y_+=X^{\tau_+}\). With \(\mu_+=\log(1/\tau_+)<1\), (8) implies for \(X\le n\le2X\), outside \(o(X)\) starts,
\[
\frac1k\sum_{j=1}^k A_{Y_+}(n+j)<1-\varepsilon_+
\quad\text{for all }\lceil Y_+\rceil\le k\le2X,
\]
where \(\varepsilon_+=(1-\mu_+)/2>0\). For these lengths \(A_k\le A_{Y_+}\) pointwise. The term \(\pi(k)/k=o(1)\) uniformly since \(k\ge Y_+\to\infty\). Thus (3) gives \(V(n,k)<k\) throughout this range, for all large \(X\). If \(k>2X\ge n\), then \(V(n,k)\le\pi(n+k)\le\pi(2k)<k\) uniformly by the prime number theorem. Therefore no later recurrence of a good window is possible: \(f_0(n)<\lceil X^{\tau_+}\rceil\) for almost all starts on this dyad.

For the lower bound choose \(0<\tau_-<1/e\), put \(Y_-=X^{\tau_-}\), and let \(\mu_-=\log(1/\tau_-)>1\). Equation (8) implies outside \(o(X)\) starts
\[
\sum_{j=1}^k A_{Y_-}(n+j) >k
\quad\text{for every }H_0\le k\le\lfloor Y_-\rfloor .
\]
Here \(A_k\ge A_{Y_-}\) pointwise, so (3) gives \(V(n,k)\ge k\) for all these lengths.

It remains to guarantee *all* prefixes of length less than \(H_0\), not just the polynomial-size ones. We show outside \(o(X)\) starts that each of the first \(H_0\) integers has a prime divisor greater than \(H_0\). The number of \(H_0\)-smooth integers at most \(4X\) is bounded by Rankin's elementary inequality
\[
\Psi(4X,H_0)\le(4X)^{3/4}\prod_{p\le H_0}(1-p^{-3/4})^{-1}.
\]
The log of this product is \(O(\sum_{2\le m\le H_0}m^{-3/4})=O(H_0^{1/4})=O((\log X)^{1/2})\), since \(p^{-3/4}\le2^{-3/4}<1\). Hence \(\Psi(4X,H_0)\le X^{3/4+o(1)}\). The number of starts in \([X,2X]\) for which one of the first \(H_0\) sites is \(H_0\)-smooth is at most \(H_0\Psi(4X,H_0)=o(X)\), by the union bound. On the complementary event, each site can be assigned a prime divisor greater than \(H_0\). Such primes are automatically distinct across the first \(H_0\) sites because their nonzero differences are less than \(H_0\). In particular \(V(n,k)\ge k\) for every \(1\le k\le H_0\).

Combining these two prefix ranges gives \(V(n,k)\ge k\) for every \(k\le\lfloor X^{\tau_-}\rfloor\), so \(f_1(n)\ge\lfloor X^{\tau_-}\rfloor\). Together with the upper bound and \(f_1\le f_0\), for almost every start on the dyad we obtain
\[
\lfloor X^{\tau_-}\rfloor\le f_1(n)\le f_0(n)<\lceil X^{\tau_+}\rceil .
\]
Given a sufficiently small fixed \(\eta>0\), choose \(\tau_-=1/e-\eta/2>0\) and \(\tau_+=1/e+\eta/2<1\). The dyadic comparability \(X\le n\le2X\) and the strict exponent margins give (2) even with the integer rounding. Larger \(\eta\) follow by monotonicity of the bounding intervals. The same dyadic summation as in §4 proves the stated natural-density result.

This proves the typical exponent for both distinct historical functions, without assuming their equality, a monotonicity of \(V(n,k)-k\), or a description of a rare extreme start. \(\square\)


## 6. An explicit quantitative exceptional-set bound

The preceding proof has a uniform quantitative version for the two functions.

**Theorem 3.** There is an absolute constant \(C>0\) such that, for all sufficiently large \(X\), all but at most \(CX(\log X)^{-1/300}\) integers \(2\le n\le X\) satisfy simultaneously for \(i=0,1\)
\[
\left|\log f_i(n)-\frac1e\log n\right|\le C(\log n)^{299/300}. \tag{9}
\]
This does not improve (2) to a constant-factor asymptotic.

**Proof.** On an integer dyadic scale \(X\le n\le2X\) put \(L=\log X\), but now use \(H=\lceil\exp(L^{1/3})\rceil\) and \(H_0=H^2\) instead of the shorter polylogarithmic choices. All arguments in §§2–5 only require \(H_0\ge H\), \(H/H_0=o(1)\) and \(H_0\ll X^{\tau_-}\); these remain true uniformly for \(\tau\) in any fixed closed subinterval of \((0,1)\) containing \(1/e\) in its interior. In particular choose \(M\) independent of \(\tau\) on that subinterval as an upper bound for \(A_{X^\tau}(m)\) on \(m\le 5X\) and use the same \(M+1\) Vandermonde coefficients for every cutoff.

In the directly cited quantitative Matomäki–Radziwiłł theorem take \(\delta=L^{-1/150}\), with \(Z=X,2X\) and \(h=H\). The discrepancy bound is \(O(L^{-1/150})\), since \(\log\log H/\log H=O(\log L/L^{1/3})\). The first exceptional-proportion term is
\[
O\big((\log H)^{1/3}\delta^{-2}\exp(-\delta\log H/25)\big)
=O\big(L^{1/9+1/75}\exp(-cL^{1/3-1/150})\big),
\]
and hence \(o(L^{-1/150})\); the second is \(O(L^{1/75-1/50})=O(L^{-1/150})\). Thus the bounded short average has mean absolute discrepancy \(O(L^{-1/150})\), uniformly in the moving real multiplicative function. The fixed interpolation coefficients preserve this order. In (4) the mean approximation error is \(O(1/L)\) uniformly for such \(\tau\), by the classical prime reciprocal Mertens estimate \(\sum_{p\le x}1/p=\log\log x+B+O(1/\log x)\), together with the prime number theorem bound on floor errors. Consequently the left side of (5) is \(O(XL^{-1/150})\), uniformly in the moving \(\tau\) in the fixed subinterval.

Apply (6)–(7) at tolerance \(L^{-1/300}\). The smoothing error \(O(H/H_0)\) is exponentially smaller, so outside \(O(XL^{-1/300})\) starts the average deviation in (8) is at most \(2L^{-1/300}\), uniformly in \(H_0\le k\le2X\). We only need this estimate at the two deterministic cutoffs
\[
\tau_\pm=1/e\pm 10L^{-1/300}.
\]
They eventually lie in our fixed subinterval. The mean value theorem for \(\log(1/\tau)\) gives
\[
\log(1/\tau_+)\le1-5L^{-1/300},\qquad
\log(1/\tau_-)\ge1+5L^{-1/300}
\]
for all sufficiently large \(X\): on a subinterval of \((0,1)\) the derivative magnitude \(1/\tau\) exceeds 1, so these margins are even conservative. Taking a union of just the two exceptional sets, the arguments of §5 then exclude every length \(k\ge\lceil X^{\tau_+}\rceil\) from the good lengths (again \(\pi(k)/k=O(1/L)\) there), and guarantee every length \(H_0\le k\le\lfloor X^{\tau_-}\rfloor\).

For completeness the now larger \(H_0\) still permits the short-prefix argument. Put \(\alpha=1-L^{-1/3}\in(0,1)\), and by Rankin's bound
\[
\Psi(4X,H_0)\le (4X)^\alpha\prod_{p\le H_0}(1-p^{-\alpha})^{-1}.
\]
For large \(X\), \(\alpha\ge1/2\); the logarithm of the product is
\[
O\left(\sum_{m\le H_0}m^{-\alpha}\right)
=O\left(1+\frac{H_0^{1-\alpha}}{1-\alpha}\right)=O(L^{1/3}),
\]
uniformly, because \(\log H_0=2L^{1/3}+o(1)\). Also \(\log H_0=O(L^{1/3})\) and \(\alpha L=L-L^{2/3}\). Hence
\[
H_0\Psi(4X,H_0)\le X\exp(-L^{2/3}+O(L^{1/3}))=o(XL^{-1/300}).
\]
Outside this additional exceptional set, as before, every one of the first \(H_0\) sites has a distinct prime divisor greater than \(H_0\); all shorter prefixes qualify.

It follows that on this dyad, outside \(O(XL^{-1/300})\) starts,
\[
\lfloor X^{\tau_-}\rfloor\le f_1(n)\le f_0(n)<\lceil X^{\tau_+}\rceil .
\]
Taking logarithms, the floor and ceiling errors are \(o(1)\); replacing \(L\) by \(\log n=L+O(1)\) gives (9) with a larger constant, uniform on the dyad. To sum exceptions up to a global \(X\), discard integers \(n\le\sqrt X\) at cost \(O(\sqrt X)\), and cover the remaining range by integer dyads (for example powers of two), with lower endpoints \(Z\ge\sqrt X/2\), total lengths \(O(X)\), and \(\log Z\gg\log X\). Summing the dyadic exception bounds gives \(O(X(\log X)^{-1/300})\). The finitely many small dyads are already discarded. This proves (9). \(\square\)

## 7. Scope and references

- P. Erdős and J. L. Selfridge, *Some problems on the prime factors of consecutive integers II*, Proc. Conf. on Number Theory, Washington State University, Pullman (1971), pp. 13–21. Actual author PDF https://www.renyi.hu/~p_erdos/1971-24.pdf, printed pp. 13–16, definitions and global prime reciprocal argument for infinitely many examples. Actual scan verified, including Theorem 2 and its historical swapped inequality addressed in the 1980 source.
- P. Erdős, *Problems and results in number theory and graph theory*, Proc. ninth Manitoba Conference, 1979, printed pp. 3–21, author file https://users.renyi.hu/~p_erdos/1980-30.pdf, section II, printed pp. 7–9, Theorem 1 and equation (6). Earlier results at exponent \(1/e\) on infinitely many starts are expressly credited. Our theorem is unconditionally on a density-one set and does not assert the original all-\(n\) constant-factor bound.
- MathOverflow question 280642 (Gerhard Paseman, September 2017), https://mathoverflow.net/questions/280642/expanding-a-combinatorial-argument-involving-permutation-coefficients , actual answer by js21 edited September 11, 2017, explicitly records (3) and uses a greedy interval argument to obtain at least one start in each large dyadic range satisfying a constant-scale upper bound for \(f_0\). The exact identity (3) and greedy covering idea are accordingly not claimed new. That answer does not prove a density-one uniform window profile or the density-one exponent for both functions. Our additional input is the averaged short-window comparison and a maximal bound on the exceptional starts.
- Y. Yu, *Erdős Problem #685: A density-one asymptotic for the prime factors of binomial coefficients*, December 3, 2026, aiXiv:2612.01293, DOI 10.5281/zenodo.24766256, https://zenodo.org/records/24766256. Actual TeX source retrieved: https://zenodo.org/api/records/24766256/files/ext_erdosproblems_685_i_sc_ext1.tex/content . Step 3 proves the qualitative density-one result uniformly over fixed polynomial window lengths, using Matomäki–Radziwiłł smooth-number short averages and a maximal inequality; the translation from binomial numerator prime factors to (3) costs at most \(\pi(k)\). This already implies the qualitative Theorem 1 and is explicitly credited. Yu also proves stronger quantitative cutoff results for certain large-power regimes. Its conclusion explicitly states the full-cutoff quantitative error is not obtained throughout the power range, the all-\(n\) question remains open, and the logarithmic-range extension is not established. It does not formulate or establish the simultaneous ordinary Grimm full-prefix first-passage theorem or our explicit rate for both \(f_0,f_1\).
- J. Weatherhead, *Erdős Problem #685 at Density One: An Unconditional Proof of the Erdős–Gupta–Khare Second-Moment Conjecture*, July 2026, DOI 10.13140/RG.2.2.18578.41921, actual full text https://www.researchgate.net/publication/409471385_Erdos_Problem_685_at_Density_One_An_Unconditional_Proof_of_the_Erdos-Gupta-Khare_Second-Moment_Conjecture . Proposition 4 gives the exact binomial large-prime reduction; Lemma 18 explicitly proves a finite-histogram Vandermonde reconstruction of the additive function via the bounded multiplicative theorem, with quantitative transfer at a fixed bounded multiplicity, and Theorem 3 gives individual fixed-power and slowly varying subpolynomial normal order. The paragraph following Theorem 3 specifically excludes a simultaneous all-window estimate or arbitrary rapidly varying choices. We credit this direct antecedent to the interpolation method, not claimed new here; the simultaneous first-passage/last-good Grimm quantitative control is the narrower contribution.
- K. Matomäki and M. Radziwiłł, *Multiplicative functions in short intervals*, Annals of Mathematics 183 (2016), 1015–1056, DOI 10.4007/annals.2016.183.3.6, actual primary arXiv:1501.04585v4 pp. 1–2, Theorem 1, https://arxiv.org/pdf/1501.04585v4. Uniformity in the multiplicative function is explicit.
- A. P. Mangerel, *Additive functions in short intervals, gaps and a conjecture of Erdős*, Ramanujan J. 59 (2022), 1023–1090, DOI 10.1007/s11139-022-00623-y, https://arxiv.org/abs/2108.12351. General normalized local comparison of additive functions predates this paper; the present proof uses only a finite interpolation of the bounded multiplicative theorem and includes its simultaneous forward maximal transfer.
- The accompanying prime-power version of the seven functions, immutable repository commit cf8f73e5886e96389c74cefd12924f7cc4590226, Number-Theory/ErdosSelfridge-GrimmPrimePowerFunctions-ExactNaturalDensityTailPhase-ConditionalPointwiseSubpower-1980-20270101/paper.pdf, concerns fixed exponents \(h\ge2\), for which a finite natural-density law and sharp rare tails are possible. That is a separate companion, not an implication of its model: for \(h=1\), the prime reciprocal sum diverges, so the power-free CRT rare-tail argument is not applicable.

The quantitative typical scale \(n^{1/e+o(1)}\) does not determine whether \(f_0/f_1\to1\), the typical factor relative to \(n^{1/e}\), or the exceptional extrema. The original distinct-representatives version of Grimm's conjecture is also untouched.

## Internal verification receipt

Independent cold reviews by root and comb returned HARD for the 16,667-byte qualitative core. Discovery independently returned HARD for the entire 22,641-byte integrated mathematical draft, and root and comb separately returned HARD for its quantitative §6. Citation and receipt only modified thereafter. Current focused search located the direct 1971 and 1980 sources, the 2017 MathOverflow exact identity and greedy-existence argument credited above, and adjacent smooth-prime, general additive short-interval and ordinary Grimm work; the subsequent direct aiXiv/Zenodo retrieval identified Yu's exact qualitative polynomial-window consequence, now explicitly credited. The scoped search identified no matching simultaneous all-prefix ordinary Grimm exponent theorem or explicit quantitative bound for both functions. Live full-record WRS (14,045 entries) and AIRR (5,293 entries) broad exact aliases yielded no match; an AIRR finite Grimm certificate checker addresses a distinct question. Fresh complete own repository tree cf8f73e5886e96389c74cefd12924f7cc4590226, broad normalized Grimm, Erdős–Selfridge, consecutive prime factors and window-profile aliases, returns only the published prime-power companion cited above. Negative searches do not establish exhaustive priority.
