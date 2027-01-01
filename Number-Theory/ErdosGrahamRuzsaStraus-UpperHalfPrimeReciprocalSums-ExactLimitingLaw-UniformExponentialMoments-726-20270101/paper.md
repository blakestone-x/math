# The upper-half prime reciprocal sum: exact natural limiting law and growing-deviation asymptotics

For an integer \(n\ge3\), put
\[
 S(n)=\sum_{\substack{p\le n\\n\bmod p>p/2}}\frac1p,\qquad
 D(n)=S(n)-\tfrac12\log\log n .
\]
The sum uses the least nonnegative integer residue and the strict inequality at the midpoint. Let
\[
 \mathfrak B=\lim_{x\to\infty}\left(\sum_{p\le x}p^{-1}-\log\log x\right)
\]
be the prime Mertens constant. This is the exact statistic in a conjecture of Erdős, Graham, Ruzsa and Straus (1975, printed p.90), now Erdős problem #726. Their pointwise conjecture is \(S(n)\sim\tfrac12\log\log n\) as \(n\to\infty\) through all integers. We do not claim this full pointwise assertion. Instead we identify the exact natural distribution of the unnormalized discrepancy, including exponential moments, its everywhere smooth positive density, both sharp logarithmic tails, and a growing-deviation range in the empirical law.

For each odd prime \(p\), independently take \(B_p\) Bernoulli with parameter
\[
 a_p=(p-1)/(2p),
\]
and define
\[
 c_0=\frac{\mathfrak B}2-\frac14-\frac12\sum_{p\ge3}p^{-2},
 \qquad
 Y=c_0+\sum_{p\ge3}\frac{B_p-a_p}{p}.                 \tag{1}
\]
All prime sums in this note are over primes; \(\sum_{p\ge3}\) excludes 2. The series converges almost surely and in \(L^2\) by the standard independent centered square-summable series criterion (or the Kolmogorov maximal inequality). Its exponential moments are finite at every real argument.

**Theorem 1.** For \(n\) uniform in \(\{3,\ldots,\lfloor X\rfloor\}\), the discrepancy \(D(n)\) converges in law to \(Y\) as \(X\to\infty\), with mean tending to \(c_0\), variance tending to
\[
                 \frac14\sum_{p\ge3}(p^{-2}-p^{-4}),         \tag{2}
\]
and convergence of all finite absolute moments and all real exponential moments. In fact for \(L=\log X\),
\[
 \frac{\mathbb E_X e^{sD(n)}}{\mathbb E e^{sY}}=1+o(1)
       \quad\text{uniformly for real } |s|\le L^{1/5}.        \tag{3}
\]
The law of \(Y\) has an everywhere strictly positive \(C^\infty\) density on the whole real line. In particular the discrepancy does not converge to a constant in natural density. The original ratio conjecture holds in density one; more quantitatively, for every fixed \(\epsilon>0\),
\[
 \mathbb P_X(|D(n)|>\epsilon\log\log X)
       \le 2\exp(-(\epsilon/2)L^{1/5}\log L)                 \tag{4}
\]
for all sufficiently large \(X\).

**Theorem 2.** As \(t\to\infty\), the limiting law has the sharp asymmetric extreme-tail constants
\[
 \begin{split}
  \log\log\frac1{\mathbb P(Y\ge t)}
       &=(1+o(1))e^{\,2t-2\mathfrak B+1},\\
  \log\log\frac1{\mathbb P(Y\le-t)}
       &=(1+o(1))e^{\,2t}.
 \end{split}                                                   \tag{5}
\]
These are outer logarithms of inverse probabilities and are not assertions of multiplicative asymptotics for the probabilities themselves. The same equivalents hold with \(Y\) replaced by \(D(n)\) and \(\mathbb P\) by \(\mathbb P_X\), whenever \(t=t_X\to\infty\) and
\[
                  e^{2t_X}\le \tfrac1{100}\log\log X.        \tag{6}
\]
The numerical constant is conservative; no maximal growing-deviation range is claimed.

In addition, there are unconditional individual sequences reaching the natural CRT-scale extremal fluctuations:
\[
 \begin{split}
 \max_{3\le n\le X}D(n)
       &\ge \tfrac12\log\log\log X+\mathfrak B-\tfrac12-o(1),\\
 \min_{3\le n\le X}D(n)
       &\le-\tfrac12\log\log\log X+o(1).
 \end{split}                                                   \tag{7}
\]
These are one-sided existence bounds, not matching global bounds. The pointwise normalized question #726 remains outside this article.

## 1. Actual arithmetic centering

Write \(I_p(n)=\mathbf1_{\{n\bmod p>p/2\}}\). For the prime 2 this indicator is always zero: the possible residues 0 and 1 do not exceed 1. For an odd prime \(p\), there are exactly \((p-1)/2\) favorable residues, so the mean over one \(p\)-period is \(a_p\). Put
\[
 f_p(n)=\frac{I_p(n)-a_p}{p}\quad(p\ge3),\qquad
 F_T(n)=\sum_{3\le p\le T}f_p(n).
\]
In particular \(|f_p|\le1/p\) and each \(f_p\) has mean zero on its period. The deterministic discrepancy in its mean is
\[
 \sum_{3\le p\le n}a_p/p-\tfrac12\log\log n
 =c_0+r(n),\quad r(n)\to0,                                  \tag{8}
\]
with the \(c_0\) of (1). This follows by writing \(a_p/p=1/(2p)-1/(2p^2)\), excluding \(p=2\), and using the prime Mertens asymptotic. We will also use its standard effective form
\[
 \sum_{p\le u}p^{-1}=\log\log u+\mathfrak B+O(1/\log u)
       \quad(u\ge3).                                         \tag{9}
\]
It follows, for instance, by partial summation from the classical effective prime number theorem, and is weaker than that theorem's usual error. Thus \(|r(n)|\ll1/\log n\). We have exactly
\[
                         D(n)=c_0+r(n)+F_n(n).               \tag{10}
\]
Uniformly for \(3\le n\le X\), \(|D(n)|+|F_X(n)|\ll\log\log(3X)\) by (9).

## 2. A uniform weighted large-sieve estimate

The crucial issue is that the prime cutoffs grow with the sampled integer. Independence of fixed prime residues alone does not justify replacing the whole sum by an independent series. We supply a uniform bound for the remaining centered residue functions, including primes whose sizes approach the sampling length.

For an odd prime \(p\), use its finite Fourier expansion
\[
             f_p(n)=\sum_{j=1}^{p-1}u_{p,j}\,e(jn/p),
       \quad e(x)=e^{2\pi i x}.
\]
The coefficient of \(j=0\) is zero, and finite Parseval gives
\[
                    \sum_{j=1}^{p-1}|u_{p,j}|^2
                    =a_p(1-a_p)/p^2\le1/(4p^2).            \tag{11}
\]
Let \(\mathcal P\) be any subset of the odd primes in \([P,2P]\), all coprime to a positive integer \(M\), and consider a progression \(n=b+Mk\) over any interval of \(K\) consecutive integers \(k\). The frequencies \(jM/p\bmod1\) for \(p\in\mathcal P,\ 1\le j<p\) are all distinct reduced nonzero fractions and pairwise separated on the unit circle by at least \(1/(4P^2)\). Multiplication by \(M\) permutes the nonzero residues for each denominator, and the initial shift \(b\) only multiplies each Fourier coefficient by a unit-modulus factor. The classical additive large sieve, applied to this collection of frequencies and coefficients in (11), therefore gives
\[
 \frac1K\sum_k\left|\sum_{p\in\mathcal P}f_p(b+Mk)\right|^2
       \ll (1+P^2/K)\sum_{P\le p\le 2P}p^{-2}
       \ll \frac1{P\log(2P)}+\frac{P}{K\log(2P)}.             \tag{12}
\]
The final bound uses only the classical prime-count upper estimate. The constant is absolute and independent of \(M,b,K,\mathcal P\), in particular the shift may depend on every prime already fixed by a CRT condition. This independence is the reason to use the additive large sieve rather than estimate each covariance separately.

For completeness, the standard large sieve form used is \(\sum_{k=k_0+1}^{k_0+K}|\sum_\nu c_\nu e(k\alpha_\nu)|^2\le (K-1+\Delta^{-1})\sum_\nu|c_\nu|^2\) for frequencies circularly \(\Delta\)-separated; a harmless absolute constant version suffices. This is the usual Montgomery–Vaughan/Hilbert-inequality large sieve, not a new sieve inequality.

Partition arbitrary \(z<p\le T\) into dyadic blocks, splitting the final one if necessary, and apply Minkowski's inequality in normalized \(L^2\) to (12). The geometric sums imply the convenient slightly weaker bound
\[
 \left\|\sum_{\substack{z<p\le T\\p\nmid M}}f_p(b+Mk)\right\|_{2,K}
                  \ll z^{-1/2}+(T/K)^{1/2},
                \quad 3\le z\le T.                          \tag{13}
\]
Indeed the \(P^{-1/2}\) terms are dominated by the first scale and the \((P/K)^{1/2}\) terms by the last scale, with constants independent of their number; dropping their \(\log\) denominators is safe. For comparison, retaining the logarithms shows that for the unconditioned progression \(M=1\), \(T=X\), the second term after summing blocks is \(O((\log X)^{-1/2})\). We shall use a slightly shorter final cutoff so that the simpler (13) suffices even at exponential-moment accuracy.

The end range has the deterministic estimate, by (9), for \(X^\eta\le T\le X\) with any fixed positive \(\eta\),
\[
              \sum_{T<p\le X}|f_p(n)|
              \le\sum_{T<p\le X}p^{-1}
               =\log\!\left(\frac{\log X}{\log T}\right)
                       +O(1/\log T).                        \tag{14}
\]
This truncation bound does not depend on the residues at all.

## 3. Uniform exponential-moment approximation

We give the stronger uniform statement (3), from which the usual finite-moment and distributional convergence follow. Write \(L=\log X\) and take
\[
       Z=\exp(L^{1/2}),\qquad
       T=X\exp(-L^{7/10}),\qquad R=\lceil L^{3/10}\rceil .
\]
For sufficiently large \(X\), \(3<Z<T<X\). A negligible rounding of \(X\) to an integer can always be made. First compare the discrepancy under \(n\) uniform on \([3,X]\cap\mathbb Z\) with the truncated centered model
\[
                       c_0+F_Z(n).
\]
The exceptional set \(n<T\) has relative size \(O(e^{-L^{7/10}})\). There both variables have magnitude \(O(\log L)\) by (9), so, uniformly over \(|s|\le L^{1/5}\), this exceptional set contributes \(O(\exp(-L^{7/10}+O(L^{1/5}\log L)))\) to the difference of their exponential means. On \(n\ge T\), (8)–(10) and (14) give
\[
 D(n)=c_0+F_T(n)+\varepsilon_n,\quad
            \sup_{n\ge T}|\varepsilon_n|=O(L^{-3/10}).       \tag{15}
\]
Consequently multiplying the exponential with argument \(c_0+F_T(n)\) by \(\exp(s\varepsilon_n)\) changes it by a uniform relative factor \(1+O(L^{-1/10})\). This is a relative estimate, not an absolute error multiplied by a potentially large exponential moment. The latter relative estimate is valid for both signs of \(s\).

On the entire sample, by (13) with \(M=1\), \(K=\lfloor X\rfloor-2\),
\[
 \|F_T-F_Z\|_{2,X}
       \ll e^{-L^{1/2}/2}+e^{-L^{7/10}/2}.                  \tag{16}
\]
Using the elementary bound
\[
 |e^{su}-e^{sv}|\le |s||u-v|e^{|s|\max(|u|,|v|)}
\]
and the uniform \(O(\log L)\) bounds for \(u,v\) from (9), (16) shows that the *absolute* difference of the exponential means of \(c_0+F_T\) and \(c_0+F_Z\) is at most \(\exp(-cL^{1/2})\) for some absolute \(c>0\) and all sufficiently large \(X\), uniformly in this \(s\)-range. Effects of using \([3,X]\) rather than \([1,X]\) are at most \(O(X^{-1})e^{O(L^{1/5}\log L)}\), and can also be included directly in the length \(K\). The exceptional-set estimates and (15) now prove that it suffices to compare the truncated exponential means, with relative \(1+o(1)\) and absolute \(e^{-cL^{1/2}}\) errors.

Put \(F_Z^*=\sum_{3\le p\le Z}(B_p-a_p)/p\). For each integer \(0\le k\le R\), expand the \(k\)-th powers of \(F_Z\) and \(F_Z^*\) as ordered sums over \(k\) prime labels, allowing repetitions. For a fixed ordered tuple \(p_1,\ldots,p_k\), its arithmetic product \(\prod_i f_{p_i}(n)\) has period dividing the product of its *distinct* primes, at most \(p_1\cdots p_k\). Its complete-period mean is exactly the independent expectation by the elementary CRT, including repeated primes. The function magnitude is at most \((p_1\cdots p_k)^{-1}\). The difference between its mean over any \(K\) consecutive integers and its complete-period mean is at most twice its supremum norm times period divided by \(K\), hence at most \(2/K\). This bound is valid regardless of repetitions. Summation over at most \(Z^k\) ordered tuples therefore gives
\[
                 |\mathbb E_X F_Z(n)^k-\mathbb E(F_Z^*)^k|
                        \le 2Z^k/K\quad(1\le k\le R).       \tag{17}
\]
There is zero difference at \(k=0\).

For both the arithmetic and independent truncated sums, absolute values are at most \(C\log L\) deterministically. Taylor's formula for \(e^x\) truncated at degree \(R\) has uniform absolute error at most \(e^{|x|}|x|^{R+1}/(R+1)!\). Here \(|x|\le C L^{1/5}\log L=o(R)\); Stirling's elementary bound then shows that the Taylor error is \(\exp(-c' L^{3/10}\log L)\) for sufficiently large \(X\). The difference between the averages of the retained Taylor polynomials is bounded using (17):
\[
 \frac2K\sum_{k\le R}\frac{(|s|Z)^k}{k!}
  \le \frac{2(R+1)}K \max(1,|s|Z)^R
  \le \exp(-L+O(L^{4/5}+L^{3/10}\log L))
       =O(e^{-L/2}).                                       \tag{18}
\]
Thus uniformly over \(|s|\le L^{1/5}\),
\[
 |\mathbb E_X e^{sF_Z(n)}-\mathbb E e^{sF_Z^*}|
                 \le e^{-c'' L^{3/10}\log L}.               \tag{19}
\]
The independent mean on the right is at least one, by Jensen and centering. Multiplication by \(e^{sc_0}\) therefore gives the required relative comparison for the shifted truncated sum. Even an earlier absolute error of size \(e^{-cL^{1/2}}\) is negligible relative to the shifted expectation \(e^{sc_0}\mathbb E e^{sF_Z^*}\ge e^{-|c_0|L^{1/5}}\).

It remains to pass from \(F_Z^*\) to the infinite independent sum. For any centered variable \(W\) of magnitude at most one, and \(|v|\le1\), the log moment generating function satisfies \(0\le\log\mathbb Ee^{vW}\ll v^2\): use \(e^u=1+u+O(u^2)\) uniformly for \(|u|\le1\), and Jensen. Hence for \(p>Z\), \(|s|/p\le1\) for all sufficiently large \(X\), and
\[
       0\le\sum_{p>Z}\log\mathbb E e^{s(B_p-a_p)/p}
                \ll s^2\sum_{p>Z}p^{-2}\ll L^{2/5}/Z=o(1)   \tag{20}
\]
uniformly. For any fixed \(s\in\mathbb R\), the same argument gives a convergent infinite product after omitting finitely many primes, and bounded exponential moments at \(2s\) of all partial sums. Thus almost-sure convergence of the series and uniform integrability identify its exponential moment with the product, not only a formal product. Equations (15)–(20) give exactly (3). No independence was applied directly at primes comparable with \(X\).

For clarity, convergence of the laws and all finite moments can also be proved without relying on a general moment generating function convergence theorem. By (13)–(15), the \(L^2\) discrepancy between \(D(n)\) and \(c_0+F_z(n)\) at fixed \(z\) has limsup as \(X\to\infty\) bounded by \(Cz^{-1/2}\): use the same \(T\), remove \(n<T\) whose \(O(\log L)\) size is negligible in mean square, and apply (13) between \(z\) and \(T\). The finite distribution of \(F_z(n)\) converges by CRT exactly to that of \(F_z^*\). Its independent square-summable limit in \(L^2\) then proves weak convergence to (1) and mean/variance formulas. Uniform boundedness of \(\mathbb E_X e^{\pm sD(n)}\) for each fixed \(s>0\) follows from (3), giving uniform integrability of every power and hence convergence of all absolute moments. This proves these assertions in Theorem 1.

## 4. Smooth strictly positive limiting density

The characteristic function of the centered independent series in (1) is the product of the centered Bernoulli characteristic factors. For large real \(u\), restrict to primes \(|u|\le p\le2|u|\). Each uncentered factor has squared modulus
\[
       |\mathbb E e^{iu B_p/p}|^2
       =1-2a_p(1-a_p)(1-\cos(u/p)),
\]
which is bounded above by a constant strictly less than one, uniformly for these primes; indeed \(|u/p|\in[1/2,1]\) and \(a_p(1-a_p)\ge2/9\) for odd primes. Centering does not change the modulus. The prime number theorem gives \(\gg |u|/\log |u|\) such primes. All other characteristic factors have modulus at most one. Therefore
\[
                   |\mathbb E e^{iuY}|
                        \le\exp(-c|u|/\log|u|)              \tag{21}
\]
for large \(|u|\). Every polynomial multiple of this bound is integrable. Fourier inversion gives a \(C^\infty\) density, all of whose derivatives can be obtained by absolutely convergent Fourier integrals.

To see positivity at every point, split the odd primes into two classes by alternating their positions in the increasing enumeration of odd primes. In each class the number of primes in any \([y,2y]\) is half the total up to an error of at most one; its reciprocal sum diverges, by the prime number theorem or by dyadic summation. The centered independent subseries belonging to either class has full support \(\mathbb R\). Here is a direct proof of the latter assertion, valid for either class. For any target real \(x\) and any tolerance \(\eta>0\), choose a cutoff \(P\) so large that all individual step differences \(1/p\) for \(p>P\) are at most \(\eta/4\) and the variance of the entire tail \(p>P\) is less than \(\eta^2/32\). Fix any prescribed finite sign choices on primes up to \(P\), which have positive probability. On the subsequent primes, starting from that fixed sum, choose the positive step \((1-a_p)/p\) while current sum is below \(x\), or the negative step \(-a_p/p\) while above \(x\), until the first crossing. Such a crossing occurs in finitely many steps because each sign-direction cumulative magnitude diverges. The overshoot is at most \(\eta/4\). The resulting finite assignment has positive probability, and the remaining independent tail is within \(\eta/2\) of zero with probability at least one half by the variance bound and Chebyshev. Thus there is positive probability of landing in \((x-\eta,x+\eta)\). This proves full support.

The first subseries has a continuous density by exactly (21), since it still contains \(\gg |u|/\log|u|\) primes in the specified range. Its density is nonnegative and positive on some nonempty open interval since its integral is one. The second, independent subseries puts positive probability in every nonempty open interval by full support. The convolution density of their sum is therefore strictly positive at every real argument: for any \(x\), integrate the first density over translations by those second-variable values that send \(x\) into its positive interval. Shifting by \(c_0\) changes nothing. This proves the remaining smoothness and support claims.

## 5. Both exact logarithmic tails

The asymmetric constants come from the extreme finite sign assignments, including the strict residue convention at \(p=2\). Define
\[
 A_+(y)=c_0+\sum_{3\le p\le y}(1-a_p)/p,\qquad
 A_-(y)=-c_0+\sum_{3\le p\le y}a_p/p .
\]
Then (1),(9) imply
\[
 A_+(y)=\tfrac12\log\log y+\mathfrak B-\tfrac12+o(1),
 \qquad
 A_-(y)=\tfrac12\log\log y+o(1).                             \tag{22}
\]
For example the constants \(\sum p^{-2}/2\) cancel in the first expression against the corresponding term in \(c_0\), and excluding prime 2 subtracts a total \(1/2\) from the prime Mertens constant. The lower-tail cancellation is exact for the constant term in the second expression. Set \(C_+=\mathfrak B-1/2\), \(C_-=0\), and write \(Y_+=Y,\ Y_-=-Y\).

For \(s\to+\infty\), separating the prime factors at \(p=s\) in the moment generating function gives the particularly useful estimate
\[
     \frac1s\log\mathbb E e^{sY_\pm}
                  =A_\pm(s)+O(1/\log s)
                  =\tfrac12\log\log s+C_\pm+o(1).          \tag{23}
\]
Indeed for each \(p\le s\), factor out the exponential of the maximum centered step in the chosen direction. The remaining factor is \(a_p+(1-a_p)e^{-s/p}\) for the upper direction and \((1-a_p)+a_pe^{-s/p}\) for the lower direction. Both lie between \(1/3\) and 1. The sum of their logarithms is \(O(\pi(s))=O(s/\log s)\). For \(p>s\), the logarithmic bound used in (20) gives total \(O(s^2\sum_{p>s}p^{-2})=O(s/\log s)\), by the prime-count estimate and dyadic summation. The shift \(c_0\) was already included in \(A_\pm\). This proves (23) including its error before the use of (22).

Fix a sufficiently small \(\delta>0\) and set \(y_\pm(t,\delta)=\exp(\exp(2(t-C_\pm-\delta)))\). Take \(s=y_\pm(t,\delta)\) in (23). Then \(\log\mathbb Ee^{sY_\pm}\le s(t-\delta/2)\) for all sufficiently large \(t\), and Chernoff gives
\[
                   \mathbb P(Y_\pm\ge t)\le e^{-\delta s/2}.
\]
Hence
\[
           \liminf_{t\to\infty}
         e^{-2(t-C_\pm)}\log\log(1/\mathbb P(Y_\pm\ge t))
                      \ge e^{-2\delta}.                     \tag{24}
\]

For the reverse bound choose \(y=\exp(\exp(2(t-C_\pm+\delta)))\), and prescribe all odd primes up to \(y\) in the maximizing direction for \(Y_\pm\). This has probability \(P_y\ge3^{-\pi(y)}\) since every desired sign has probability at least \(1/3\). The remaining centered independent tail is independent of this event and has variance at most \(\sum_{p>y}p^{-2}\to0\). It is at least \(-\delta/2\) in the appropriate direction with probability \(1-o(1)\). By (22) the prescribed initial sum is \(t+\delta+o(1)\), so
\[
                  \mathbb P(Y_\pm\ge t)\ge \tfrac12\,3^{-\pi(y)}
\]
for sufficiently large \(t\). The prime number theorem yields
\[
           \limsup_{t\to\infty}
         e^{-2(t-C_\pm)}\log\log(1/\mathbb P(Y_\pm\ge t))
                      \le e^{2\delta}.                      \tag{25}
\]
Letting \(\delta\downarrow0\) in (24)–(25) proves (5).

Similarly, (23) says that for \(s=L^{1/5}\), \(\log\mathbb Ee^{sY_\pm}=O(s\log\log L)\). By (3) this estimate also applies to the empirical exponential moments, and Markov at threshold \(t=\epsilon\log L\) gives (4), after making \(X\) sufficiently large depending on \(\epsilon\). The density-one statement follows either from (4), observing \(\log\log n\sim\log L\) outside \(n<Xe^{-L^{7/10}}\), or directly from tightness of \(D(n)\).

## 6. Uniform growing empirical extreme tails

The upper bounds in (24) extend to empirical probabilities on the range (6). Indeed for fixed small \(\delta>0\), the chosen \(s=\exp(\exp(2(t-C_\pm-\delta)))\) is at most \(L^{1/5}\) whenever \(t\to\infty\) obeys (6), since \(e^{-2C_\pm}\le e^2\) (the elementary estimate \(\mathfrak B>-1/2\) suffices, and its classical numerical value is approximately 0.2615), and \(e^2/100<1/5\). Thus (3) changes the logarithm of the mgf by \(o(1)\) uniformly; (23) and the same Chernoff estimate, with \(\delta/3\) instead of \(\delta/2\) if needed, prove (24) for \(\mathbb P_X\) along every such sequence. One can avoid the numerical Mertens value entirely by replacing the conservative constant in (6) by \(e^{2\min(C_+,C_-)}/100\); the stated \(1/100\) follows from the familiar bound \(\mathfrak B>-1/2\). A proof of that bound is given below.

For the empirical reverse bound, the need is a conditional estimate, not merely an unconditional \(L^2\) tail bound divided by a very small event probability. We show the following uniform fact. Suppose \(y=y(X)\to\infty\) with \(y=o(L)\), prescribe an arbitrary single residue modulo every odd prime \(p\le y\), and let \(M=\prod_{3\le p\le y}p\). Conditional on the resulting single CRT class \(n=b\bmod M\) among the sample \(3\le n\le X\), one has
\[
                     F_n(n)-F_y(n)\longrightarrow0
                  \quad\text{in conditional probability,}   \tag{26}
\]
uniformly over the prescribed residues. The number \(K\) of elements of the class in the sample is \(X/M+O(1)\), since these elements form a progression over consecutive \(k\)'s. The prime number theorem gives \(\log M\ll y=o(L)\), so \(K=X^{1-o(1)}\). Take \(T_1=K\exp(-L^{7/10})\), which eventually satisfies \(y<T_1<X\), with \(\log T_1=L-o(L)\). Equation (13) applies to the tail \(y<p\le T_1\) on this progression because every such prime is coprime to \(M\). It gives conditional \(L^2\) at most \(C(y^{-1/2}+e^{-L^{7/10}/2})\), uniformly in the class. In the progression the conditional proportion of \(n<T_1\) is \(O(T_1/X+M/X)=o(1)\), simply by counting the points in that shorter interval. On the complement, (14) bounds the additional tail between \(T_1\) and \(n\) in absolute value by \(o(1)\), since \(\log T_1/L\to1\). This proves (26), and also \(r(n)=o(1)\) there uniformly by (8). The conditional proof did not divide an unconditional estimate by the small probability of the sign pattern.

Now choose \(y=\exp(\exp(2(t-C_\pm+\delta)))\) as in (25). If \(t\to\infty\) obeys (6), then for any fixed sufficiently small \(\delta\), \(y\le L^{1/5}\), using \(e^{-2C_\pm}\le e^2\) and \(e^{2\delta}e^2/100<1/5\). In particular \(y=o(L)\), and (26) holds. The event that all indicators for the odd primes \(p\le y\) take their maximizing values is a union of exactly a product of numbers of allowed residues many complete CRT classes modulo \(M\). Over each complete period its probability is the product of the local probabilities, at least \(3^{-\pi(y)}\). In the length-\(X\) sample every single class has \(X/M+O(1)\) representatives, so the event probability is its CRT product times \(1+O(M/X)\), uniformly even when the event's CRT product is very small. This is a relative error by summing the same estimate for each allowed class, rather than an additive \(M/X\) error divided by a small event probability. Conditional on *any* of these allowed classes, (26) implies the remaining centered tail is at least \(-\delta/2\) in the desired direction with probability \(1-o(1)\), uniformly. Combining with (10),(22), the maximizing initial sum and the negligible \(r(n)\), and then averaging over classes, gives the same lower probability bound \(\tfrac12\,3^{-\pi(y)}\) for sufficiently large \(X\), perhaps with the harmless factor \(1/2\) reduced to \(1/3\). Thus (25) also holds along every sequence (6). Let \(\delta\downarrow0\); this proves the empirical equivalents (5) exactly in the stated growing range.

For the one-sided extremal statement (7), the uniform conditional fact (26) allows a larger initial cutoff since no upper-tail approximation is needed. Choose \(y=L/\log L\). Then \(y\to\infty\), \(y=o(L)\), \(\log\log y=\log\log L+o(1)\), and \(K=X^{1-o(1)}\) tends to infinity. For each sign direction, take any single CRT class realizing all maximizing signs on primes up to \(y\), possible since each desired residue set is nonempty. In this class, (26) and (8) imply that some \(n\in[3,X]\) has \(Y_\pm\)'s arithmetic discrepancy at least \(A_\pm(y)-o(1)\). Formally choose a tolerance tending to zero sufficiently slowly by a diagonal argument in the uniform convergence in probability (26); the conditional proportion of such points tends to one. Equation (22) now gives (7).

The elementary bound on the prime Mertens constant used for the numerical choice (6) can be checked without decimal data: the classical Euler product expansion gives
\[
 \mathfrak B=\gamma-\sum_p\sum_{j\ge2}\frac1{jp^j}.
\]
For example this identity follows by comparing the logarithm of the Riemann zeta Euler product as \(s\downarrow1\) with partial summation of the prime Mertens asymptotic; the constant \(\gamma\) also follows by the standard Abelian integral of \(\log\log x\). This is the usual prime Mertens constant identity. The double sum is bounded above by \(\sum_{m\ge2}\sum_{j\ge2}(2m^j)^{-1}=\frac12\sum_{m\ge2}(m(m-1))^{-1}=1/2\). Euler's constant \(\gamma>0\), so \(\mathfrak B>-1/2\). This bound is more than sufficient for the strict numerical margin in §6.

## 7. References, scope and primary-source checking

[EGRS] P. Erdős, R. L. Graham, I. Z. Ruzsa and E. G. Straus, *On the prime factors of \(\binom{2n}{n}\)*, Mathematics of Computation 29 (1975), 83–92, DOI [10.1090/S0025-5718-1975-0369288-3](https://doi.org/10.1090/S0025-5718-1975-0369288-3); [actual scanned primary PDF](https://fanchung.ucsd.edu/ron/papers/75_03_prime_factors.pdf#page=8), printed p.90. We directly inspected the original page after equation (7): the star subscript in their conjecture is precisely the restriction \(n=kp+r,\ p/2<r<p\), not full prime divisibility of the central binomial coefficient. Their earlier Theorems 2–3 give mean and second-moment assertions for the reciprocal sum of primes **not dividing** the central binomial, a different statistic. The problem is also indexed at [Erdős #726](https://www.erdosproblems.com/726), actual live problem page inspected January 1, 2027. This work is an exact natural distribution theorem for their displayed upper-half residue statistic, not a first solution of the all-integers ratio conjecture.

[MV] H. L. Montgomery and R. C. Vaughan, *The large sieve*, Mathematika 20 (1973), 119–134. We use its classical additive frequency-separation inequality; the arithmetic application to centered prime residues, uniform after a growing CRT conditioning, is developed explicitly in §§2–3 and 6.

The effective prime Mertens estimate, prime number theorem, elementary CRT, independent square-summable sums, Fourier inversion and Chernoff inequalities are classical inputs. Adjacent pointwise work on #726 remains constrained by reciprocity-phase exponential sums at small prime scales: the current working report at https://www.erdosproblemaday.com/report/726 explicitly discusses the unresolved range below \(\exp((\log n)^{2/3+o(1)})\) and the \(1/6\)–\(5/6\) partial pointwise bounds. The formalization source at https://github.com/linrock/math-proofs/blob/74888affffcf320d798f78a2fb45d13c86704d89/erdos-726/Solution.lean explicitly presents small-prime-tail equivalent reductions and conditional implications; these are not used as an unconditional pointwise input. A conditional reciprocal-prime equidistribution preprint DOI 10.5281/zenodo.21882603 is likewise distinct. Current exact queries for upper-half prime residues, reciprocal prime factors of binomial coefficients, carry indicators, limiting distributions, and centered weighted Bernoulli prime series located the original source and adjacent probability theory but no matching natural distribution and empirical growing-tail theorem. The complete title/abstract catalogues WRS (14,045 records) and AIRR (5,280 records), refreshed on January 1, 2027 at 20:35 UTC, were screened for the named problem, upper-half prime residues, reciprocal prime sums, binomial carry divisibility, and the EGRS author/title aliases, with no matching exact limit law or growing-deviation result. The independent proof audits on the full 29,764-byte mathematical manuscript by two separate readers and the coordinating reviewer reconstructed the CRT and large-sieve proof, uniform exponential moment expansion, two-sided limiting and empirical tails, and density/individual existence assertions without identifying a gap. These checks do not certify exhaustive historical priority.

No claim is made of first priority for the elementary density-one ratio asymptotic or for standard independent random-series facts. The content here is the exact law and its uniform arithmetic approximation in the presence of growing residue cutoffs, particularly (3),(5),(6), with the additional explicit one-sided existence assertions (7).

