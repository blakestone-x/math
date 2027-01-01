# Uniform abundance and spatial distribution of rough integers inside actual prime gaps

## Abstract

Gafni and Tao proved the density-one prediction of Erdős that a consecutive prime gap contains an integer whose least prime factor is at least the gap length. Uğurdoğan subsequently studied low multiplicity at fixed thresholds. We prove a quantitative uniform normal-order statement for the entire spatial and subcritical roughness profile in actual prime gaps. If \(W=W(X)\to\infty\) is arbitrary (and, with uniform constants, for every sufficiently large fixed or varying \(W\)), then for all but
\[
 O_{\delta,\varepsilon}\left(\frac{X}{\log X}
       \left[W^{-1/10}+(\log X)^{-1/100}\right]\right)
\]
prime gaps \((p,p')\) with \(X\le p\le2X\), simultaneously every subinterval of length at least \(\delta(p'-p)\) and every roughness threshold \(2\le z\le\exp((p'-p)/W)\) contain their predicted number of \(z\)-rough integers, to within relative error \(\varepsilon\). The threshold may approach the critical exponential-in-gap scale from below by an arbitrary diverging factor, and may depend on the observed gap. In particular the number of integers with least prime factor at least the gap length has normal order \(e^{-\gamma}(p'-p)/\log(p'-p)\). We also give a quantitative small-exponent relative statement for the critical-scale threshold \(z=p^\alpha\) when \(\alpha>0\) is fixed but sufficiently small. The proof combines a polynomial-error singular series average for one and two rooted shifts with standard weighted Bombieri–Vinogradov and the fundamental lemma, a geometric cutoff grid whose error sum is uniform even for very slowly growing \(W\), and elementary upper and lower bounds for typical prime gap lengths.

## 1. Source and exact result

Write \(p^-(m)\) for the least prime factor of \(m\ge2\), and \(V(z)=\prod_{q\le z}(1-1/q)\), the product over primes. Say \(m\) is \(z\)-rough if \(p^-(m)>z\). The convention with \(p^-(m)\ge z\) is obtained by using the product over \(q<z\); we treat it explicitly below. Let \(p'\) be the next prime after a prime \(p\), and \(g(p)=p'-p\). For any interval \(J\subseteq(p,p')\) of real length \(|J|\), let
\[
 N_p(J,z)=\#\{m\in J\cap\mathbb Z:p^-(m)>z\}.
\]
Either inclusion convention for endpoints of \(J\) is permitted, provided the two prime endpoints themselves are not counted. If discussing a closed interval whose endpoints coincide with gap endpoints, remove those endpoints when counting. The length is the ordinary real length, differing from its integer count by at most two.

**Theorem 1.** Fix \(0<\delta,\varepsilon<1\). There are constants \(W_0=W_0(\delta,\varepsilon)\ge2\) and \(X_0=X_0(\delta,\varepsilon)\) such that for every real \(W=W(X)\ge W_0\), fixed or varying, and \(X\ge X_0\), outside at most
\[
 O_{\delta,\varepsilon}\big((X/L)(W(X)^{-1/10}+L^{-1/100})\big)    \tag{1}
\]
primes \(p\in[X,2X]\) (where \(L=\log X\)), the following holds simultaneously for every interval \(J\subseteq(p,p')\) with \(|J|\ge\delta g(p)\) and every real \(z\in[2,\exp(g(p)/W(X))]\):
\[
 \left|\,N_p(J,z)-|J|V(z)\,\right|\le\varepsilon |J|V(z).         \tag{2}
\]
An empty threshold range is vacuous. The same conclusion holds with \(p^-(m)\ge z\) and \(V(z)\) replaced by \(V_<(z)=\prod_{q<z}(1-1/q)\), outside an exceptional set with the same bound. One may use a single exceptional set for both conventions.

In particular this applies to arbitrary \(W(X)\to\infty\), no matter how slowly. This yields a uniform-in-probability relative normal order on every fixed macroscopic portion of an actual prime gap and at every subcritical roughness threshold. In particular, with
\[
 M(p)=\#\{p<m<p':p^-(m)\ge g(p)\},
\]
the normalized quantity
\[
 \frac{M(p)\log g(p)}{g(p)}
\]
converges in probability to \(e^{-\gamma}\) when \(p\) is sampled uniformly among primes in \([X,2X]\). It has the analogous limit along a natural-density-one subsequence of prime indices (by dyadic summation for each tolerance and a diagonal selection). This is a relative growing-multiplicity conclusion, not just the existence of one survivor or a fixed multiplicity bound. More generally, for each fixed \(a>0\), counts with threshold \(z=g(p)^a\) on a relative subinterval \(J\) of length \(\theta g(p)\), \(0<\theta\le1\), have normal order
\[
 (e^{-\gamma}\theta/a)\frac{g(p)}{\log g(p)} ,
\]
and for every \(\beta\in(0,1)\), \(a>0\), threshold \(z=\exp(a g(p)^\beta)\) has normal order \((e^{-\gamma}\theta/a)g(p)^{1-\beta}\). The theorem's uniform formulation permits considerably larger subcritical cutoffs, even with an arbitrarily slowly increasing \(W\).

The historical problem is [E, printed p. 74] and [GT, Theorem 1.1], Erdős Problem 682. The affirmative density-one existence statement and the sharper exceptional bound \(O(X/L^2)\) were already proved in [GT], and are not claimed as new. The authors also derive conditional Hardy–Littlewood asymptotics for the exceptional count. Uğurdoğan [U, Theorems 1.4–1.5 and Remark 1.6], arXiv:2610.10582 (October 2026), extends that analysis to fixed lower multiplicities \(r\) and their constants; the actual paper explicitly distinguishes its fixed-\(r\) theorem from any growing-threshold result. The earlier marked-Poisson companion [P] addresses prime-rooted but not actual prime-gap sampling, and rare thresholds with bounded expected counts in windows \(k=o(\log X)\). The present theorem is distinct: actual consecutive prime gaps at their random length, simultaneous relative concentration for a continuum of thresholds with growing expected multiplicities, and a uniform exceptional-rate bound while \(W\to\infty\) however slowly. We do not claim the fixed-\(r\) secondary constants, an exact law at \(\log z\asymp g(p)\), or a distribution for prime gaps themselves.

## 2. A uniform polynomial-error average of rooted singular factors

We first give an elementary averaging estimate sufficiently strong to permit a growing grid in the logarithmic cutoff. Throughout this section, \(r\in\{1,2\}\). Consider ordered tuples of distinct nonzero integer shifts \(j_1,\ldots,j_r\), each in an interval of length \(h+O(1)\), with all shifts of absolute value \(\le h^2\). The intervals can be the same. The dependence on the absolute location is important later. In the prime-rooted independent residue model, at each prime \(q\) take the residue of the anchor uniformly among the nonzero classes. Then
\[
 \Pr_{\rm root}(p^-(p+j_i)>z\ \forall i)
       =V(z)^r\,\mathcal S_z(\mathbf j),\qquad
 \mathcal S_z(\mathbf j)
       =\prod_{q\le z}\frac{1-\nu_q/q}{(1-1/q)^{r+1}},
                                                               \tag{3}
\]
where \(\nu_q=|\{0,j_1,\ldots,j_r\}\bmod q|\). The notation on the left denotes the model event, not actual primes.

**Lemma 2.** Uniformly over \(z\ge2\) and the above shift intervals,
\[
 \frac1{h^r}
 \sum_{\substack{j_i\text{ in their intervals}\\
                j_i\ne0,\ j_i\ne j_\ell\ (i\ne\ell)}}
     \mathcal S_z(\mathbf j)
 =1+O(h^{-1/10}).                                                \tag{4}
\]
For the intervals of length \(h+O(1)\) the implied constant also depends on a fixed bound for the rounding error. Only \(h\) sufficiently large is needed. All singular factors are nonnegative, including zero from inadmissible residue patterns.

Here is a proof with a polynomial error, rather than just the qualitative mean value. Put \(s=r+1\). For \(q>s\) define
\[
 b_q=\frac{1-s/q}{(1-1/q)^s},\qquad
 B_q(\mathbf j)=\frac{s-\nu_q}{q-s}.
\]
Then the local factor in (3) is \(b_q(1+B_q(\mathbf j))\). The product of the \(b_q\)'s is bounded above and below by positive absolute constants (each is \(1+O(q^{-2})\)). The finitely many small-prime factors \(q\le s\) together form a nonnegative bounded function periodic modulo the product of those primes. In particular this handles \(q=2\) and \(q=3\) without division by zero. If \(r=1\) put \(D=j_1\); if \(r=2\), put \(D=j_1j_2(j_1-j_2)\). For distinct nonzero shifts, \(D\ne0,\ |D|\le 2h^6\). Whenever \(B_q\ne0\), a residue collision means \(q\mid D\), and \(0\le B_q\le C/q\) with an absolute \(C\) for both choices of \(r\).

Expand the product of \(1+B_q\) over squarefree \(d\) composed of \(s<q\le z\), with term \(\prod_{q|d}B_q\). The terms with \(d>h^{1/4}\) are bounded uniformly on valid tuples by
\[
 \sum_{\substack{d\mid D\\d>h^{1/4}}}
                 \frac{C^{\omega(d)}}d
 \le h^{-1/8}\prod_{q|D}(1+Cq^{-1/2})
 \le h^{-1/8+o(1)}.                                             \tag{5}
\]
For the last bound split primes at \(\log h\). The sum of \(q^{-1/2}\) below this bound is \(O(\sqrt{\log h})\) even summing all integers. Above it, the number of distinct prime divisors of \(D\) is \(O(\log h)\), since \(|D|\le2h^6\); their total reciprocal square roots are at most \(O(\sqrt{\log h})\). The product is therefore at most \(\exp(O(\sqrt{\log h}))\). This deterministic bound does not require a uniform estimate for prime factors of \(D\) in short intervals.

Each remaining term, including the small-prime factor, is periodic separately in each shift modulo \(Qd\), with \(Q\) a divisor of the fixed product of primes at most three, and is bounded by \(C_1 C^{\omega(d)}/d\). The empirical distribution of a uniform integer in an \(h+O(1)\)-length interval modulo \(Qd\) differs from uniform residues in total variation by \(O(Qd/h)\), uniformly in the interval location, simply by dividing its length by the modulus. Taking the product for the \(r\) intervals, the averaging error for this term is \(O(C^{\omega(d)}/h)\). Summing over \(d\le h^{1/4}\) yields \(h^{-3/4+o(1)}\), since \(C^{\omega(d)}\le d^{o(1)}\) uniformly as \(d\to\infty\) (the product of the first \(k\) primes is at least \(k!\)). In this finite truncated computation we may average over all tuples, removing repeated and zero shifts at cost
\[
 O\left(h^{-1}\sum_{d\le h^{1/4}}\frac{C^{\omega(d)}}d\right)
 =h^{-1+o(1)},                                                  \tag{6}
\]
because there are \(O(h^{r-1})\) degenerate tuples and the truncated terms are bounded whether or not the tuple is valid. Again the fixed products \(Q\) and \(\prod b_q\) cost only absolute factors.

In the uniform independent CRT model of the shift variables, the omitted expectation of terms with \(d>h^{1/4}\) is
\[
 O\left(\sum_{d>h^{1/4}}\frac{C_2^{\omega(d)}}{d^2}\right)
 =O(h^{-1/8}).                                                  \tag{7}
\]
Indeed at each prime the expected collision contribution \(B_q\) is at most \(C_2/q^2\): the collision probability among at most three independent uniform residues (including the fixed zero) is at most \(3/q\). The expectations factor across primes, and the displayed sum is bounded by \(h^{-1/8}\prod_q(1+C_2/q^{3/2})\). The full normalized product in (3) has expectation exactly one in this model. One can see this without expanding it: for a fixed nonzero anchor residue, independent uniform shifts avoid its forbidden class with probability \((1-1/q)^r\); normalization by that probability gives expectation one at every prime, and the primes are independent. Combining (5)–(7) proves (4), with room to spare in exponent \(1/10\). This is an elementary singular mean estimate in a small fixed dimension, not a first singular-series averaging theorem.

## 3. Transfer to actual prime roots with uniform error

Let \(\mathbb P_X,\mathbb E_X\) denote the uniform law on primes in \([X,2X]\). We give the needed quantitative form of the standard fixed-dimensional sieve transfer, retaining the relative error instead of merely writing \(o(1)\).

For \(r=1,2\), distinct nonzero shifts with \(|j_i|\le L^2\), and \(2\le z\le X^{1/s_*}\), for a sufficiently large absolute constant \(s_*\), put
\[
 s_0=\log X/\log z\ge s_*.
\]
The probabilities of the arithmetic event in (3) satisfy, for every fixed \(A>0\),
\[
 \mathbb P_X(p^-(p+j_i)>z\ \forall i)
 =V(z)^r\mathcal S_z(\mathbf j)\{1+O_r(e^{-c s_0})\}
   +O_{r,A}(L^{-A}).                                           \tag{8}
\]
All constants are uniform in the indicated shifts and cutoffs once \(s_0\) is sufficiently large, and \(c>0\) is absolute for the two dimensions.

We detail the input. At each sieving prime \(q\le z\), restrict the anchor variable to unit residues; the forbidden classes are \(-j_i\bmod q\) other than zero, of number \(\nu_q-1\le r\). If all unit classes are forbidden, no actual large prime anchor can survive and the model mass is zero; otherwise the density is \(g(q)=(\nu_q-1)/(q-1)\). For squarefree \(d\) the joint divisibility count over prime anchors in the forbidden CRT residue classes differs from the prime-count main term by at most \(r^{\omega(d)}E_X(d)\), where \(E_X(d)\) is the maximum over unit classes of the absolute prime-count error on \([X,2X]\) against \((\operatorname{Li}(2X)-\operatorname{Li}(X))/\varphi(d)\). The local sieve dimension bound is uniform: \(g(q)\le r/(q-1)\) and the finitely many small prime terms, when not zero, have a universal lower positive allowed fraction. Mertens supplies the dimension-\(r\) product bound with absolute constants in these fixed dimensions. The fundamental lemma at level \(D=X^{1/2}L^{-B_0}\) (a fixed \(B_0\) depending on the desired logarithmic error) has \(s=\log D/\log z\ge s_0/3\) for large \(X\), so gives \(1+O_r(e^{-c s_0})\) relative error. The summed absolute remainder is controlled by the ordinary Bombieri–Vinogradov theorem:
\[
 \sum_{d\le D}E_X(d)\ll_{A_0}XL^{-A_0}.
\]
Here one chooses \(B_0\) large for any fixed \(A_0\). The prime-count version follows by partial summation from the usual \(\psi\) version and discarding prime powers. To remove the \(r^{\omega(d)}\) factor, use the trivial bound \(E_X(d)\ll X/\varphi(d)\) and Cauchy–Schwarz:
\[
 \sum_{\substack{d\le D\\d\ {\rm squarefree}}}r^{\omega(d)}E_X(d)
 \le \Big(\sum_{d\le D}E_X(d)\Big)^{1/2}
      \Big(\sum_{d\le D,\ {\rm sf}}r^{2\omega(d)}E_X(d)\Big)^{1/2}
 \ll_{r,A_0} X L^{(r^2-A_0)/2}.
\]
The last sum is bounded by \(X\prod_{q\le D}(1+r^2/(q-1))\ll_r XL^{r^2}\). Taking \(A_0\) large and dividing by the prime count \(\sim X/L\) gives \(O_{r,A}(L^{-A})\) for any fixed \(A\). The common normalization from \(\operatorname{Li}(2X)-\operatorname{Li}(X)\) to the prime count has error smaller than every fixed inverse logarithmic power by the standard prime number theorem with error term. This proves (8). It is the same classical sieve and weighted BV mechanism used in [P, Section 5], whose fixed-height version was already established there. In (8) we explicitly retain the \(s_0\)-dependent uniform error, needed when summing over a cutoff grid. No Hardy–Littlewood tuple asymptotic is used.

Consider a real interval \(I\subseteq[0,L^2]\) of length \(h\) with \(h\to\infty\), all its shifts satisfying \(|j|\le h^2\), and let
\[
 Z_X(I,z)=\sum_{j\in I\cap\mathbb Z,\ j\ne0}
               {\bf1}_{p^-(p+j)>z},\qquad \mu=h V(z).
\]
Its first and second factorial moments follow from (4),(8) at \(r=1,2\) respectively:
\[
 \begin{split}
 \mathbb E_X Z_X(I,z)&=\mu\{1+O(h^{-1/10}+e^{-c s_0})\}
                                    +O_A(h L^{-A}),\\
 \mathbb E_X (Z_X(I,z))_2&=\mu^2\{1+O(h^{-1/10}+e^{-c s_0})\}
                                    +O_A(h^2 L^{-A}).
 \end{split}                                                    \tag{9}
\]
The number of tuples is at most \(O(h^r)\), and each model product is nonnegative, so a uniform relative transfer error sums against the full positive model main term; no cancellation or growing-dimension invocation is needed. The linear normalization in the first moment and square normalization in the second are exactly (4).

In the range \(2\le z\le e^L=X\) (and still \(s_0\ge s_*\) for using (8)), \(V(z)\gg L^{-1}\) by Mertens. Taking \(A\) sufficiently large, (9) and \(\mathbb E(Z-\mu)^2=\mathbb E(Z)_2+(1-2\mu)\mathbb EZ+\mu^2\) give
\[
 \mathbb P_X(|Z_X(I,z)-\mu|>\eta\mu)
 \ll_\eta \frac1{hV(z)}+h^{-1/10}+e^{-c L/\log z}+L^{-10}.         \tag{10}
\]
Indeed the main terms cancel exactly except for the linear contribution \(\mu\); all remaining errors divided by \(\mu^2\) are bounded by the right-hand side after possibly enlarging constants, including the harmless error factor on the linear term. This estimate has no requested relative rate in \(z\) outside the stated range and uses only first and second moments.

## 4. Typical gap length and geometric grids

Set
\[
 B=\min\{W^{1/10},L^{1/100}\},\qquad
 H_{\min}=L/B,\quad H_{\max}=BL,\quad Z=\exp(BL/W).
                                                               \tag{11}
\]
For sufficiently large \(X_0,W_0\), we have \(B\ge\min(W_0^{1/10},(\log X_0)^{1/100})\) and \(W/B\ge W_0^{9/10}\), so \(Z\le X^{1/s_*}\) uniformly after increasing \(W_0\). If \(W\to\infty\) these bounds give \(B\to\infty\) and \(Z=X^{o(1)}\); for fixed \(W\ge W_0\) the finite-parameter sieve estimate (8) is still valid. If \(Z<2\), all gaps of length \(\le H_{\max}\) have empty cutoff range and there is nothing to prove for them. Otherwise work on the common cutoff interval \([2,Z]\).

We use only elementary unconditional estimates for the typical prime gap range:
\[
 \mathbb P_X\big(g(p)\notin[H_{\min},H_{\max}]\big)\ll 1/B.        \tag{12}
\]
For the upper bound, the sum of the next-prime gaps over all anchor primes in \([X,2X]\) telescopes to at most \(O(X)\) by Bertrand's postulate (including the gap across \(2X\)). There are \(\asymp X/L\) such prime anchors, so Markov bounds the upper tail by \(O(1/B)\). For the lower bound, the dimension-two upper-bound sieve bounds the number of prime pairs \(p,p+d\), \(X\le p\le2X\), at even \(d\le H_{\min}\), by
\[
 \ll \frac{X}{L^2}\prod_{\substack{q\mid d\\q>2}}\frac{q-1}{q-2}.
\]
The sum of the product over \(1\le d\le H_{\min}\) is \(O(H_{\min})\): expand as \(\sum_{v\mid d,\ v\ {\rm odd,sf}}\prod_{q\mid v}(q-2)^{-1}\) and sum \(d\), bounded by \(H_{\min}\prod_{q>2}(1+1/[q(q-2)])\). Odd shifts are impossible for large anchors. A union bound and normalization by \(X/L\) prove the lower estimate. No assumption about the distribution of gaps of size comparable with \(L\) is made.

Fix a small constant \(\eta>0\) depending only on \(\delta,\varepsilon\), to be chosen at the end. Throughout the cutoff grid it is harmless to decrease \(\eta\) by a fixed factor. Use a spatial endpoint grid of spacing \(\Delta=\eta\delta L/(10B)\), covering \([0,H_{\max}+\Delta]\), including zero. Its size is \(O_{\eta,\delta}(B^2)\). Retain all grid intervals of length at least \(\delta L/(2B)\), giving at most \(O_{\eta,\delta}(B^4)\) intervals. Their lengths satisfy \(h\gg_{\eta,\delta}L/B\), their maximal shift is \(O(BL)\), so \(|j|\le h^2\) for sufficiently large \(X\) since \(B\le L^{.01}\). In particular (10) applies to every grid interval. If desired take half-open grid intervals; different endpoint choices change counts by at most two, which will be absorbed since the means tend to infinity uniformly.

For the cutoff grid one needs an error sum uniform even for very slowly growing \(W\). Fix \(z_0=z_0(\eta)\) so large that for all \(z\ge z_0\) the relative Mertens estimate \(V(z)/(e^{-\gamma}/\log z)\) lies within \(1\pm\eta/10\). Include every distinct product value of \(V(z)\) for \(2\le z\le z_0\) by including the finite primes up to \(z_0\) and the endpoint \(2\); if it is necessary also include a single left-limit representative for a small prime (any point just below it with identical product suffices). Include \(Z\) also. Above \(z_0\) take points whose logarithms decrease geometrically from \(\log Z\) by the factor \(1/(1+\eta/10)\), stopping at \(z_0\). This grid has \(O_\eta(1+\log(1+\log Z))\le O_\eta(\log L+1)\) points and ensures
\[
 \frac{V(z_-)}{V(z_+)}\le 1+C\eta
\]
for adjacent enclosing high-cutoff grid points \(z_-\le z\le z_+\). Below \(z_0\) the exact step values are represented, so there is no relative loss from a small-prime jump. The count itself is constant between prime cutoffs, exactly as \(V\) is.

For each fixed spatial grid interval \(I\), sum (10) over this cutoff grid. The first term is bounded by
\[
 \sum_z\frac1{hV(z)}
 \ll_\eta \frac{1+\log Z}{h}
 \ll_{\eta,\delta} \frac{B}{L}+\frac{B^2}{W},                    \tag{13}
\]
using Mertens and the geometric series in \(\log z\), not the maximum value multiplied by the number of cutoffs. For the exponential sieve error at the high points, the exponents \(L/\log z\) increase geometrically from \(W/B\), hence
\[
 \sum_z e^{-c L/\log z}
 \ll_\eta e^{-c' W/B}+O_\eta(e^{-c' L}).                          \tag{14}
\]
For example if \(x=W/B\ge1\), then \((1+\eta/10)^j\ge1+j\eta/10\), giving a geometric upper bound with initial term \(e^{-cx}\) and denominator uniformly bounded away from zero for \(x\ge W_0^{9/10}\). The finite small-cutoff terms are bounded by exponentials in \(L\); the stated form includes them. The singular average term and inverse-log error in (10) contribute at most
\[
 O_{\eta,\delta}\big((B/L)^{1/10}\log L+L^{-10}\log L\big).         \tag{15}
\]
Equations (13)–(15) are crucial: multiplying a very slow sieve error or \(1/W\) by the full \(\log L\) grid size would not justify the theorem for arbitrary \(W\to\infty\).

Taking a union bound over the \(O_{\eta,\delta}(B^4)\) spatial grid intervals, with relative tolerance \(\eta\) in (10), gives probability of any grid failure at most
\[
 \ll_{\eta,\delta}
 B^4\left[
       B/L+B^2/W+(B/L)^{1/10}\log L
       +e^{-c'W/B}+L^{-10}\log L\right].                         \tag{16}
\]
In particular it tends to zero if \(W\to\infty\). The quantitative bound in (1) follows as well: \(B^6/W\le W^{-2/5}\), \(B^5/L\le L^{-19/20}\), \(B^{4+1/10}L^{-1/10}\log L\le L^{-0.059}\log L\), and \(B^4 e^{-c'W/B}\le W^{2/5}e^{-c'W^{9/10}}\). The other terms are smaller; all are \(O_{\eta,\delta}(W^{-1/10}+L^{-1/100})\). The additional gap-range cost (12) is of this same order, since \(1/B=\max(W^{-1/10},L^{-1/100})\).

## 5. From grids to actual random gaps and all thresholds

On the complement of these exceptional events, fix the actual next prime \(p'=p+g\) (its position was not used to condition the sieve). We now have \(\frac{L}{B}\le g\le BL\) and every grid test succeeded. Any requested \(J\subseteq(p,p')\), \(|J|=h_0\ge\delta g\), corresponds after translating by \(p\) to a subinterval of \((0,g)\). Round its two endpoints inward to get a lower grid interval and outward to get an upper grid interval. Their lengths are within \(2\Delta\) of \(h_0\); in particular both are at least \(\delta L/(2B)\). Their relative length error is at most \(\eta/5\). Choose grid endpoints \(z_-\le z\le z_+\) enclosing the requested high cutoff, so
\[
 Z_X(I_-,z_+)\le N_p(J,z)\le Z_X(I_+,z_-)
\]
apart from at most two integer endpoints when rounding or excluding a prime endpoint. At low cutoffs choose the exact matching count/product instead. All quantities can be compared on the same event uniformly: (11) guarantees \(z\le e^{g/W}\le Z\); (2) follows from the grid relative tolerance, the length ratio \(1+O(\eta)\), and the product ratio \(1+O(\eta)\). The endpoint error is negligible compared with the common lower bound
\[
 h_0 V(z)\gg_{\delta} \frac{L/B}{1+BL/W}
 \gg_\delta \min\{L/B,W/B^2\}.
\]
Here \(L/B\ge L^{99/100}\), \(W/B^2\ge W^{4/5}\). Thus choose \(\eta\) sufficiently small in terms of \(\varepsilon\), then \(W_0,X_0\) sufficiently large in terms of \(\eta,\delta,\varepsilon\); the endpoint errors are uniformly within the remaining relative tolerance. This also justifies the asserted uniformity for fixed large \(W\). The proof is completely samplewise after establishing the grid event: no independence of the next-prime gap length and the rough count is assumed.

The convention \(p^-(m)\ge z\) is the left-continuous version of the same cutoff count. For \(z>2\), take \(z'\uparrow z\), \(z'<z\), inside the allowed range. These counts and products stabilize to the strict-threshold exclusion of primes \(q<z\), so (2) passes to them. At \(z=2\), every \(m\ge2\) qualifies and the exact product is empty, equal to one; the estimate follows from the real-length rounding error uniformly as above. Consequently no enlarged exceptional set is needed.

For the stated corollaries choose, for example, \(W=L^{(1-\beta)/4}\) when \(\beta\in(0,1)\); for power thresholds including \(z=g\), choose \(W=L^{1/4}\). On the good gap range (11), \(B\le L^{.01}\) and \(g\gg L^{.99}\). For the exponential threshold, to guarantee \(a g^\beta\le g/W\) for all sufficiently large \(X\), note \(g^{1-\beta}/W\gg L^{.99(1-\beta)-(1-\beta)/4}\to\infty\). For \(z=g^a\), \(a\log g\ll_a\log L\) while \(g/W\gg L^{.74}\). Thus these genuinely gap-dependent thresholds lie in the theorem's range, and Mertens gives their stated normal orders (with \(g\to\infty\) uniformly on good gaps). For a fixed tolerance the exceptional proportion of dyadic prime anchors goes to zero, hence so does its proportion in the initial prime sequence by summing dyadic intervals (discard finitely many small dyadic intervals first). A diagonal sequence of tolerances yields the density-one normal-order interpretation, while (1) is the stronger fixed-tolerance quantitative statement.

The actual prime endpoints are deliberately removed. Although our sieve tests allow a prime at any other position in their spatial grid intervals, the interior of the actual next-prime gap has none, and inclusion/exclusion of endpoints changed counts by at most two. No transfer of the earlier rare-rough Poisson law to the critical \(k\asymp \log X\) scale or to the first-prime event is claimed.

## 6. Small fixed relative thresholds and transport of gap-length laws

The immediately preceding uniformity gives a consequence for the relative threshold suggested in Catral [C, Section 6 item 3], namely \(p^-(m)\ge p^\alpha\). It is not a full fixed-\(\alpha\) asymptotic law.

**Corollary 3.** Fix \(0<\delta,\varepsilon<1\). There is \(\alpha_0(\delta,\varepsilon)>0\) such that for each fixed \(0<\alpha\le\alpha_0\), except for a set of prime anchors of upper relative proportion \(O_{\delta,\varepsilon}(\alpha^{1/11})\) in dyadic intervals as \(X\to\infty\), every \(J\subseteq(p,p')\) of length at least \(\delta g(p)\) satisfies
\[
 \left|\#\{m\in J\cap\mathbb Z:p^-(m)\ge p^\alpha\}
       -\frac{e^{-\gamma}|J|}{\alpha\log p}\right|
       \le\varepsilon\,\frac{e^{-\gamma}|J|}{\alpha\log p}.
\tag{17}
\]
Thus for each sufficiently small fixed positive \(\alpha\), a positive proportion of prime gaps contain a composite \(m\) whose least prime factor is at least \(p^\alpha\); the lower bound for this proportion tends to one as \(\alpha\downarrow0\). Neither density one for any fixed \(\alpha>0\), nor an asymptotic formula for the exceptional count at fixed \(\alpha\), is asserted.

To prove it, run the theorem and its gap-range estimate with relative tolerance \(\varepsilon/2\) and \(W=\alpha^{-10/11}/2\) fixed. Choose \(\alpha_0\) sufficiently small that \(W\ge W_0\). Eventually \(B=W^{1/10}\) in (11), and on the good gap range \(g/W\ge L/(BW)\). Since
\[
 \alpha BW=\alpha W^{11/10}=2^{-11/10}<1,
\]
we have \(\alpha\log p\le g/W\) for all sufficiently large \(X\), using \(\log p\le L+\log2\). Therefore \(p^\alpha\) is an allowed cutoff. Its product \(V_<(p^\alpha)\) is \((1+o_\alpha(1))e^{-\gamma}/(\alpha\log p)\) uniformly over the prime anchors by Mertens, which proves (17) for \(X\) sufficiently large (possibly depending on \(\alpha\)). The exceptional proportion from (1),(12) has limsup at most \(O_{\delta,\varepsilon}(W^{-1/10})=O_{\delta,\varepsilon}(\alpha^{1/11})\), as claimed. For small enough \(\alpha\) this is strictly less than one. For the whole gap the predicted count is positive, indeed bounded below by a constant times \(1/(\alpha B)\to\infty\) as \(\alpha\downarrow0\). Taking \(\varepsilon<1\) yields a nonempty composite interior count. This proof uses only the fixed large \(W\) version and not a diagonal interchange of \(X\) and \(\alpha\).

There is also a simple exact connection to the normalized-gap distribution. With \(M(p)\) as in Section 1,
\[
 \frac{\log\log X}{\log X}M(p)-e^{-\gamma}\frac{g(p)}{\log X}
       \longrightarrow0\quad\text{in }\mathbb P_X\text{-probability}.
\tag{18}
\]
Indeed for any fixed \(B_1>1\), the elementary estimate (12) with \(B_1\) puts \(g/L\) in \([1/B_1,B_1]\) outside probability \(O(1/B_1)\). On this range \(\log g/\log L\to1\) uniformly, and Section 5 gives \(M(p)\log g/g\to e^{-\gamma}\) in probability. Let \(B_1\to\infty\) after \(X\to\infty\). Equation (18) follows; it transports every subsequential weak law of the tight nonnegative scaled gaps \(g/L\) to the correspondingly scaled rough multiplicities and vice versa, with factor \(e^{-\gamma}\). In particular no new unconditional law of \(g/L\) is being assumed or proved.

## References and distinction from antecedents

[E] P. Erdős, *Some unconventional problems in number theory*, Acta Math. Acad. Sci. Hungar. 33 (1979), 71–80, actual printed p. 74: https://static.renyi.hu/~p_erdos/1979-23.pdf . The author predicts density zero for prime gaps having no integer whose least prime factor is at least their length (now Problem 682).

[GT] A. Gafni and T. Tao, *Rough numbers between consecutive primes*, arXiv:2508.06463, https://arxiv.org/abs/2508.06463 . Their Theorem 1.1 proves Erdős's assertion with \(O(X/\log^2 X)\) exceptions, and conditional asymptotic with a constant. Their higher-moment concentration estimates rely on the classical Montgomery–Soundararajan singular means. We do not claim the original prediction or their sharper exceptional bound for the fixed no-survivor event.

[U] B. Uğurdoğan, *Multiplicity Constants for Rough Numbers in Prime Gaps*, arXiv:2610.10582 (October 2026), https://arxiv.org/abs/2610.10582 . Actual paper Theorems 1.4–1.5 and the remark immediately following Theorem 1.5, printed pp. 3–4, explicitly limits its arithmetic count asymptotic to each fixed \(r\) and distinguishes growing \(r=r(X)\), although its deterministic local constants have their own large-\(r\) asymptotic. Its prior fixed-\(r\) exception estimates and higher moments are credited. We provide a different relative normal-order theorem for a dynamic growing threshold, not its precise asymptotic for small-multiplicity exceptional counts.

[C] A. Catral, *Generalized Rough Numbers in Prime Gaps*, September 3, 2025, Zenodo record https://zenodo.org/records/17050335 ; actual PDF directly read at https://zenodo.org/api/records/17050335/files/Art1.pdf/content , §3 Theorem 3.1 sketches bounds for the absence of a number with least prime factor at least a fixed multiple \(k g\). Its §6 item 3 proposes the relative threshold \(p^\alpha\). We credit this exact predecessor, do not use its sketch or numerical/heuristic claims as inputs, and address the small fixed-exponent regime in Corollary 3 rather than assert a full critical-scale solution.

[P] Fathom research companion, *A marked Poisson process of the least prime factors in growing short intervals, including prime starting points*, January 1, 2027, immutable manuscript https://github.com/blakestone-x/math/blob/eb5c31656669bfc3b37b270164eb635f4e40481a/Number-Theory/ErdosHooleyFreiberg-LeastPrimeFactors-ExactMarkedPoissonShortIntervals-ActualPrimeAnchors-20270101/paper.md . Sections 2 and 5 contain the qualitative fixed-dimensional rooted singular averaging and weighted BV sieve transfer at rare-event thresholds, while Section 6 precisely excludes a conclusion about actual next-prime gaps. We credit the shared arithmetic inputs and derive the needed uniform quantitative averaging and error summation here. The current result concerns a growing multiplicity and a gap-dependent near-critical subexponential threshold.

[MV] H. L. Montgomery and R. C. Vaughan, *On the distribution of reduced residues*, Ann. Math. 123 (1986), 311–333, DOI10.2307/1971274. [G] P. X. Gallagher, *On the distribution of primes in short intervals*, Mathematika 23 (1976), 4–9, and corrigendum 28 (1981), 86. Classical mean-singular-series and higher-moment techniques are antecedents of Section 2. The elementary divisor expansion is given to establish the particular uniform rooted two-shift error required here.

[IK] H. Iwaniec and E. Kowalski, *Analytic Number Theory*, AMS Colloquium Publications 53 (2004), fundamental lemma of sieve, upper-bound sieve in dimension two, Bombieri–Vinogradov and Mertens. All substantial sieve inputs are unconditional classical theorems; no prime-tuple distribution conjecture is required.

Audit status. Exact primary Erdős printed p.74, Gafni–Tao 2508.06463 theorem, Uğurdoğan 2610.10582 Theorems 1.4–1.5 and actual p.4 Remark 1.6 (no growing-r arithmetic asymptotic), and Catral Zenodo actual PDF §3 and §6 item 3 checked. Existing fixed-k, fixed-r and marked rare-neighbor results explicitly credited; our uniform relative concentration is distinct from their precise small-multiplicity exceptional asymptotics. Two independent workers and the root independently cold-reconstructed the 28,259-byte core and integrated 32,971-byte version including fixed-W uniformity, small fixed alpha and normalized-gap transport, all passed. Final live raw check 19:03 UTC January 1, 2027: WRS direct index HTTP200 14,045 entries unchanged; AIRR live 5,260, exact rough-gap/Gafni/Uğurdoğan/Catral broad query only unrelated Shapley-Shubik hit. Own immutable untruncated snapshot eb5c31656669bfc3b37b270164eb635f4e40481a (87,629 paths): no prime-gap roughness or these author aliases beyond the distinct marked neighbor paper credited above. Current exact semantic search found the three credited recent primary antecedents but no matching all-cutoff, actual-gap spatial normal-order result. No first solve of Erdős 682 or fixed positive-alpha density-one claim.