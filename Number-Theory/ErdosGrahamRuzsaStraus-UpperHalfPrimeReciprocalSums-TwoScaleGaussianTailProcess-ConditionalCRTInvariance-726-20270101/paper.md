# A two-scale Brownian limit for the large-prime part of the Erdős–Graham–Ruzsa–Straus reciprocal sum

The statistic of Erdős problem #726, posed by Erdős, Graham, Ruzsa and Straus in 1975, assigns weight \(1/p\) to each prime \(p\le n\) for which the least nonnegative residue of \(n\bmod p\) exceeds \(p/2\). In our [companion] we give an exact natural limiting distribution for the full discrepancy about \((1/2)\log\log n\), including uniform exponential moments and growing extreme-deviation tails. The law there is a non-Gaussian convergent series of independent centered prime Bernoulli variables. Here we identify the Gaussian fine structure after removing all primes up to a growing cutoff. We obtain a full functional limit in the cutoff parameter, beyond the scales where complete CRT periods fit in the sampling interval. At small enough cutoffs the convergence is stable relative to the entire observed low-prime residue vector, and under a quantitative condition it is uniform after *every* choice of these residues, not only for typical low-prime patterns.

## 1. Statements

For each odd prime write
\[
 I_p(n)=\mathbf1_{\{n\bmod p>p/2\}},\qquad
 a_p=\frac{p-1}{2p},\qquad f_p(n)=\frac{I_p(n)-a_p}{p}.
\]
The prime 2 never belongs to the original strict upper-half event. For \(X\to\infty\), sample \(n\) uniformly in \([3,\lfloor X\rfloor]\cap\mathbb Z\), and write \(L=\log X\). Let \(y=y_X>0\) satisfy
\[
           y\to\infty,\qquad
           \frac{y\log y\,(\log L)^2}{L^2}\to0.             \tag{1}
\]
Fix \(0<a<b<\infty\). Define the right-continuous cutoff-tail process on \([a,b]\) by
\[
      T_X(t)=2\sqrt{y\log y}
                  \sum_{\substack{ty<p\le n\\p\ge3}}f_p(n),
              \qquad a\le t\le b .                          \tag{2}
\]
Thus the strict inequality at the lower prime cutoff gives a downward jump convention when a prime is crossed; the actual jump sign depends on its centered residue. Let \(W\) be standard Brownian motion started at zero. The time-reversed restriction \(t\mapsto W(1/t)\) is continuous on \([a,b]\), centered Gaussian with covariance \(1/\max(t,u)\).

**Theorem 1.** Under (1), the process \(T_X\) converges weakly in the usual Skorokhod \(J_1\) space \(D([a,b])\) to \(t\mapsto W(1/t)\). In particular, for each fixed \(t>0\) its limiting variance is \(1/t\), and the actual empirical means and pair covariances satisfy
\[
        \mathbb E_X T_X(t)\to0,\qquad
        \mathbb E_X T_X(t)T_X(u)\to 1/\max(t,u).            \tag{3}
\]
The full discrepancy
\[
 D(n)=\sum_{p\le n}\frac{I_p(n)}p-\frac12\log\log n
\]
and \(T_X\) converge jointly in law to the independent pair
\[
 \left(
 Y,\ (W(1/t))_{a\le t\le b}
 \right),\qquad
 Y=c_0+\sum_{p\ge3}\frac{B_p-a_p}{p},\quad
 c_0=\frac{\mathfrak B}{2}-\frac14-\frac12\sum_{p\ge3}p^{-2},
                                                               \tag{4}
\]
where \(\mathfrak B\) is the prime Mertens constant and all \(B_p\) are independent Bernoulli variables with parameters \(a_p\). The series and its exact natural law are those established in the companion, not a new proof claimed here. Condition (1) allows, for example, \(y=(\log X)^{2-\epsilon}\) for every fixed \(0<\epsilon<2\). It is not an optimal-window claim.

**Theorem 2.** Suppose \(y=o(L)\), and write \(\mathscr R_X=(n\bmod p)_{3\le p\le ay}\) for the vector of *full* low-prime residues. For every fixed bounded Lipschitz functional \(\Phi\) on \(D([a,b])\) (with any fixed bounded \(J_1\)-compatible metric), one has
\[
 \sup_{\substack{g_X\text{ real measurable}\\ |g_X|\le1}}
 \left|
 \mathbb E_X g_X(\mathscr R_X)\Phi(T_X)
       -\mathbb E_X g_X(\mathscr R_X)\,
                     \mathbb E\Phi(W(1/\cdot))
 \right|\longrightarrow0 .                                  \tag{5}
\]
For the use of bounded Lipschitz functions we may take explicitly the standard \(J_1\) metric defined by infimizing the maximum of vertical sup norm and the time-change error, truncated at 1. The identity time change shows that this metric is at most the truncated sup norm. Equivalently, the conditional expectation of each such \(\Phi(T_X)\) given the entire \(\mathscr R_X\) converges in \(L^1\) to its Brownian expectation. This is much stronger than merely independence of finitely many fixed-prime signs.

If in addition
\[
                     \frac{y^{3/2}\sqrt{\log y}}{L}\to0,      \tag{6}
\]
then (5) strengthens to uniform conditional convergence over every low-prime residue vector:
\[
 \sup_{\mathbf r}
 \left|\mathbb E_X[\Phi(T_X)\mid \mathscr R_X=\mathbf r]
                     -\mathbb E\Phi(W(1/\cdot))\right|
             \longrightarrow0,                             \tag{7}
\]
and (3) holds uniformly under the same conditioning. Every vector is actually realizable in the arithmetic sample for sufficiently large \(X\) in this range, since its CRT period is \(X^{o(1)}\). The same proof permits conditioning on any subcollection of those residue coordinates. We do not claim (7) uniformly for \(y\) satisfying only (1), where the complete small-prime period itself could exceed the sampling interval.

All results here are natural-density or conditional finite-sample statements; they do not assert the pointwise conjecture for every integer \(n\).

## 2. The uniform large-sieve estimate, including logarithmic denominators

We recall the exact deterministic estimate underlying the arithmetic comparison; it is a standard additive large-sieve application, already used in the companion, with the dyadic logarithmic factors retained. Suppose \(\mathcal P\) is a set of odd primes in \([P,2P]\), all coprime to a positive integer \(M\). On a progression \(n=r+Mk\) with \(K\) consecutive \(k\)'s, the finite Fourier expansion of each \(f_p\) has its nonzero terms at frequencies \(j/p,\ 1\le j<p\), and squared coefficient sum \(a_p(1-a_p)/p^2\le1/(4p^2)\) by finite Parseval. After composing with \(r+Mk\), the frequencies are \(Mj/p\bmod1\), distinct reduced fractions with circular separation at least \(1/(4P^2)\). Phases from the additive shift \(r\) preserve coefficient magnitudes. The additive large sieve therefore gives
\[
       \left\|\sum_{p\in\mathcal P}f_p(r+Mk)\right\|_{2,K}^2
           \ll \frac1{P\log(2P)}
                     +\frac{P}{K\log(2P)},                  \tag{8}
\]
where the norm uses the uniform measure over the \(K\) integers. The prime-count upper bound is the only estimate needed for the sum of the squared Fourier coefficients. No distribution hypothesis on the original arithmetic residues is involved.

For \(3\le z\le U\), with \(U\) comparable on a logarithmic scale to \(K\), take dyadic blocks on \(z<p\le U\) and apply the triangle inequality in \(L^2\) to (8). We obtain
\[
 \left\|\sum_{\substack{z<p\le U\\p\nmid M}}f_p(r+Mk)\right\|_{2,K}
 \ll\frac1{\sqrt{z\log z}}+\sqrt{\frac U{K\log U}}.          \tag{9}
\]
To verify the endpoints of this dyadic sum, the decreasing terms are bounded by \(z^{-1/2}(\log z)^{-1/2}\) times a convergent geometric series. For the increasing terms, split at \(P=\sqrt U\). Those below \(\sqrt U\) have sum \(O(U^{1/4}/\sqrt K)\) by geometric growth after dropping their logarithms, and this is \(O(\sqrt{U/(K\log U)})\) since \(\log U\ll\sqrt U\). Those above \(\sqrt U\) have \(\log(2P)\ge(\log U)/2\), so the geometric sum is dominated by the stated final scale. This proves (9), uniformly even for truncated first and last blocks. The requirement of logarithmic comparability is not needed for the sum inequality itself, but is satisfied in all its applications below.

We also use the deterministic bound for cutoff changes:
\[
       \left|\sum_{s<p\le t}f_p(n)\right|
         \le\sum_{s<p\le t}p^{-1}
         =\log\frac{\log t}{\log s}
                           +O(1/\log s),\qquad t\ge s\ge3,   \tag{10}
\]
by the classical effective prime Mertens theorem. This follows even if the upper limit \(t\) depends on \(n\), because the weight bound is samplewise. We always take \(f_p\) and periodic Fourier functions on all integer \(n\), so the sum in (8)–(9) need not impose \(p\le n\). Equation (10) supplies the necessary moving-cutoff correction separately.

## 3. Arithmetic approximation for the full fine-scale tail

Let \(K=\lfloor X\rfloor-2\) and \(U=X/L^{10}\). Under (1), \(y\) is at most a fixed power of \(L\) for large \(X\). Choose a cutoff \(z\) depending on \(X\) with \(z/y\to\infty\), \(z\le L^C\) for some fixed \(C\), and \(z\ge by\) eventually. We will take \(z=y^2\) for Theorem 1 and another such \(z\) for Theorem 2. On the event \(n\ge U\), all changing lower cutoffs \(ty\) are below \(z<U\). Consequently the difference between \(T_X\) and its finitely truncated process
\[
             T_X^{(z)}(t)=2\sqrt{y\log y}
                          \sum_{ty<p\le z}f_p(n)            \tag{11}
\]
is independent of \(t\) on \([a,b]\) and equals
\[
   2\sqrt{y\log y}\left(\sum_{z<p\le U}f_p(n)
                         +\sum_{U<p\le n}f_p(n)\right).
\]
The first sum has normalized \(L^2\) bound by (9) with \(M=1\):
\[
       2\sqrt{y\log y}\left\|\sum_{z<p\le U}f_p(n)\right\|_{2,X}
       \ll\sqrt{\frac{y\log y}{z\log z}}
                    +\sqrt{\frac{y\log y}{L^{10}\log U}}
         =o(1).                                             \tag{12}
\]
The first term tends to zero by \(z/y\to\infty\), and the second by (1), since \(\log U\sim L\). The second sum above, for every \(n\ge U\), has absolute value at most \(O(\log L/L)\) by (10). Multiplication by \(2\sqrt{y\log y}\) makes it \(o(1)\) precisely under (1).

For \(n<U\) the proportion is \(O(L^{-10})\). By (10) or the elementary prime reciprocal bound, both processes have sup norm at most \(C\sqrt{y\log y}\log L\) for all \(n\) in the sample (including \(n<ty\), when the actual tail is empty). Under (1), the squared value of this bound is \(o(L^2)\), so the exceptional-set mean square is \(o(L^{-8})\). Thus we have proved the strong whole-process approximation
\[
        \mathbb E_X
             \sup_{a\le t\le b}|T_X(t)-T_X^{(z)}(t)|^2=o(1)
                                                               \tag{13}
\]
for every such \(z\). Keeping the logarithmic factor in (9) matters when \(z/y\to\infty\) slowly. The terminal cutoff also matters: estimating with all primes up to \(X\) directly would only bound the high-prime \(L^2\) tail at order \((\log X)^{-1/2}\), too weak after the present normalization.

The same approximation, uniformly under any fixed congruence class modulo a fixed positive integer \(M\), holds if the truncated tail includes only primes not dividing \(M\). For large \(X\) all primes dividing that fixed \(M\) are below \(ay\) anyway. The sample length is then \(K=X/M+O(1)\); equations (9) and (12) have the same asymptotics, and the exceptional-set proportion is \(O(U/X+M/X)=O(L^{-10})\). This observation will establish joint independence of the full discrepancy in §6.

## 4. The independent prime-tail process

Take independent Bernoulli variables \(B_p\) with parameters \(a_p\), and put
\[
 \xi_{p,y}=2\sqrt{y\log y}\,(B_p-a_p)/p .
\]
For all \(p>ay\),
\[
       |\xi_{p,y}|\le(2/a)\sqrt{\log y/y}\longrightarrow0.     \tag{14}
\]
The normalized variances satisfy
\[
 \begin{split}
  \sum_{p>ty}\mathbb E\xi_{p,y}^2
    &=y\log y\sum_{p>ty}(p^{-2}-p^{-4})
             \longrightarrow 1/t,\qquad a\le t\le b.
 \end{split}                                                 \tag{15}
\]
Indeed partial summation of the prime number theorem gives
\(\sum_{p>u}p^{-2}\sim 1/(u\log u)\); the \(p^{-4}\) term contributes \(o(1)\) after the indicated normalization. The convergence in (15) is uniform for \(t\in[a,b]\), either directly from the asymptotic uniformly at \(u\ge ay\) or by monotonicity and a finite mesh. Removing primes beyond \(z\), with \(z/y\to\infty\), changes the variance by \(O(y\log y/(z\log z))=o(1)\). Thus the variances of disjoint prime bands \((sy,ty]\) converge to \(1/s-1/t\).

The finite-dimensional convergence of
\[
              T_y^*(t)=\sum_{ty<p\le z}\xi_{p,y}
\]
to centered Gaussian covariance \(1/\max(t,u)\) follows from the standard triangular array Lindeberg theorem: for any fixed linear combination of the \(t\)-coordinates the summands are independent, centered, uniformly \(o(1)\) in absolute size by (14), and variance tends to that of the specified Gaussian vector by (15). If this variance is zero, convergence to the degenerate constant follows from the variance itself. All finite moments of each such linear combination also converge to the Gaussian moments. For clarity the latter follows, for every fixed real exponential argument \(v\), from multiplying the independent mgfs:
\(\log\mathbb E e^{v \xi}=(v^2/2)\mathbb E\xi^2+O_v(\|\xi\|_\infty\mathbb E\xi^2)\) for centered uniformly small \(\xi\). Summing the errors gives \(o(1)\) by (14) and bounded total variance; the bounded \(2v\) moments imply uniform integrability of every fixed power. Deterministic linear-combination coefficients bounded by a constant do not affect the argument.

We include a fourth-moment maximal estimate in a convenient form that will prove tightness for both the independent and the arithmetic processes without using martingale independence on the arithmetic sample. For any consecutive subset \(\mathcal I\) of the ordered primes in \((ay,by]\) of size \(m\ge1\), each variance and squared deterministic bound is \(O(\log y/y)\). Expansion of the fourth moment by independence and centering gives
\[
      \mathbb E\left|\sum_{p\in\mathcal I}\xi_{p,y}\right|^4
                 \ll (m\log y/y)^2.                          \tag{16}
\]
Indeed only equal-four or paired-two labels survive, and the equal-four contribution is at most \(m C(\log y/y)^2\). The same bound applies to every consecutive subinterval of this prime list, with \(m\) replaced by its length.

Here is the elementary dyadic maximal consequence of (16), valid for *any* sequence of random variables satisfying its fourth-moment interval bound. Pad a block of length \(m\) with zeros to the next power of two, \(m'\in[m,2m)\) (use \(m'=1\) when \(m=1\)). Every initial subinterval of the padded block is a disjoint union of at most one dyadic block at each level of the standard binary partition. Hence its partial sum is bounded in absolute value by the sum over levels of the maximum absolute dyadic block sum at that level. Taking \(L^4\) norms and using the triangle inequality,
\[
 \begin{split}
     \left\|\max_{1\le j\le m}
               \left|\sum_{i=1}^j X_i\right|\right\|_4
     &\le\sum_{\ell=0}^{\log_2 m'}
       \left(\sum_{\substack{I\text{ at level }\ell}}
                \mathbb E\left|\sum_{i\in I}X_i\right|^4\right)^{1/4}\\
     &\ll\sum_{\ell=0}^{\log_2 m'}
         \left(2^\ell (m' 2^{-\ell}\log y/y)^2\right)^{1/4}\\
     &\ll \sqrt{m\log y/y}.                                  \tag{17}
 \end{split}
\]
The geometric series in the second line has ratio \(2^{-1/4}\). A padded interval contains at most its full length of nonzero variables, so the same moment estimate applies there without alteration. This proof did not use any independence beyond the assumed fourth moments.

Partition \([a,b]\) into a fixed grid of mesh at most \(\eta\) with intervals of equal length comparable to \(\eta\) (if the total length is smaller, only one interval is needed). As \(y\to\infty\) for a fixed grid, the prime number theorem bounds the number of primes in each grid interval \((uy,vy]\) by \(C\eta y/\log y\), uniformly across those finitely many intervals, for sufficiently large \(y\). Apply (17) within each grid interval, then Markov and the union bound. For any fixed \(\epsilon>0\) the probability that a partial increment inside one of the grid intervals exceeds \(\epsilon\) in absolute value has union bound
\[
     O_{a,b}\left(\frac{\eta}{\epsilon^4}\right)              \tag{18}
\]
in the \(\limsup\) as \(y\to\infty\). If a grid interval has no primes its increment is zero. The full process \(T_y^*\) has the negative of these partial-sum increments: the primes beyond \(by\) cancel from every increment. For an interval of \(t\)-distances shorter than the grid spacing at most two grid intervals need be traversed, giving the same estimate (with a fixed numerical change to \(\epsilon\)) for the uniform modulus of continuity at that spacing. Together with tightness at any one endpoint from (15), this proves stochastic equicontinuity. One explicit way to pass to path-space tightness is linear interpolation of these finite step paths at their jump times, with sup-norm difference at most the maximal single jump from (14); (18) and the endpoint bound give tightness of the interpolated paths in the uniform continuous-function topology by the standard Arzelà–Ascoli probability criterion. FDD convergence to the continuous Gaussian process identifies the unique limit there, so the step paths converge in \(D([a,b])\) with the \(J_1\) topology. We have proved the full independent process convergence, including (16)–(18).

## 5. Moment transfer and tightness despite growing non-complete CRT periods

For Theorem 1 take \(z=y^2\) in (11); the requirements of §3 hold. Put \(h_y=2\sqrt{y\log y}\). For each odd prime \(p\) we regard the arithmetic version of \(\xi_{p,y}\) as \(h_y f_p(n)\). We compare fixed moments of any bounded-coefficient sum over primes \(ay<p\le z\) with the independent counterpart. For a fixed ordered \(j\)-tuple of prime labels, repeats allowed, the product of the corresponding \(f_p(n)\)'s is periodic with period dividing the product of the distinct labels and has supremum norm at most the reciprocal of the product of *all* labels. Its exact mean over a full period equals its independent expectation by CRT, including repetitions. The incomplete-period difference of averages over the length \(K=\lfloor X\rfloor-2\) ordinary sample is at most twice its supremum norm times its period divided by \(K\), hence at most \(2/K\). After multiplication by \(j\) coefficients each at most \(C h_y\) in magnitude, the difference per tuple is at most \(2(C h_y)^j/K\). Summation over at most \(z^j\) tuples yields, for each fixed \(j\),
\[
 \left|\mathbb E_X \left(\sum_{ay<p\le z} u_p h_y f_p(n)\right)^j
        -\mathbb E \left(\sum_{ay<p\le z}u_p \xi_{p,y}\right)^j\right|
       \le \frac{2(C h_y z)^j}{K}
       \longrightarrow0,\qquad |u_p|\le C.                  \tag{19}
\]
The convergence is uniform over all the deterministic coefficient choices. In fact the error is \(X^{-1}(\log X)^{O_j(1)}\), by (1), regardless of whether the *complete* product of all primes up to \(z\) is far greater than \(X\). This is the main reason not to impose full-vector CRT coupling in Theorem 1.

By (19) for every fixed moment and the independent Gaussian moments from §4, the arithmetic finite-dimensional distributions of \(T_X^{(z)}\) converge to the same Gaussian FDD. More explicitly, for a fixed linear combination of time coordinates, (19) transfers all integer moments; the Gaussian law is moment determinate and the bounded second moment gives tightness of the real linear combination. Along any weakly convergent subsequence its moments converge by the transferred even higher moments and uniform integrability, so its law must be the Gaussian (including the degenerate zero case). Cramér–Wold then proves the stated FDD convergence.

The fourth moments required for tightness also transfer uniformly. For a nonempty contiguous block \(\mathcal I\) of \(m\ge1\) primes in \((ay,by]\), use (19) with \(j=4\) and coefficients that are one on this block and zero elsewhere. Its absolute error is \(O(X^{-1}(\log X)^{O(1)})\), which is \(o((\log y/y)^2)\) by (1), uniformly in the chosen block. The independent bound (16) thus implies the identical upper estimate
\[
 \mathbb E_X\left|h_y\sum_{p\in\mathcal I} f_p(n)\right|^4
                     \ll (m\log y/y)^2.                     \tag{20}
\]
For an empty block the left hand side is exactly zero. Every arithmetic single jump is bounded deterministically by (14). The maximal estimate (17) uses only the just established interval fourth moments, so (18) follows verbatim on the arithmetic sample. The endpoint variances are bounded by (19) at \(j=2\). The same interpolation or stochastic-equicontinuity criterion therefore proves full functional convergence of \(T_X^{(z)}\), not merely the FDD. Finally (13) implies that its distance in the \(J_1\) metric from \(T_X\) goes to zero in probability, so the full process (2) has the same limit. Equations (19) at first and second moments, (15), and the \(L^2\) strength of (13) yield the actual mean and covariance convergence (3) as well, by Cauchy–Schwarz. This proves the main process assertion of Theorem 1.

## 6. The full discrepancy and tail are asymptotically independent

For a fixed finite cutoff \(v\ge3\), consider \(D_v(n)=c_0+\sum_{3\le p\le v}f_p(n)\). Prescribe an arbitrary residue for each odd prime up to \(v\), yielding a CRT progression of a fixed modulus \(M\). The proof of §5 has identical bounds on this progression: for large \(X\), all tail primes \(p>ay\) are coprime to \(M\), and their full-period means and the tuple moment errors now use normalized length \(K=X/M+O(1)\). The result (19) continues with error \(O_{M,j}(X^{-1}(\log X)^{O_j(1)})\), uniformly across the finitely many fixed choices of residue vector. The conditional version of (13) was checked at the end of §3. Hence the tail process converges to the same Brownian-time law in every one of those classes. The residue vector itself converges by the finite CRT to an independent uniform residue vector. This proves joint convergence of \((D_v(n),T_X)\) to the independent pair \((Y_v,W(1/\cdot))\), where \(Y_v=c_0+\sum_{3\le p\le v}(B_p-a_p)/p\).

The uniform unscaled \(L^2\) truncation bound of the companion says
\[
 \limsup_{X\to\infty}
      \|D(n)-D_v(n)\|_{2,X}\ll v^{-1/2}.
\]
It can also be obtained here from (9) with \(U=X/L^{10}\) and (10), since the negligible small-\(n\) set and the deterministic centering error \(O(1/\log n)\) vanish in \(L^2\). On the independent side \(Y_v\to Y\) in \(L^2\) by convergence of \(\sum p^{-2}\). Apply the bounded-Lipschitz convergence criterion for the joint product space, first with fixed \(v\) and then let \(v\to\infty\). The two approximations show directly that \((D(n),T_X)\) converges to (4). This proves the remaining assertion of Theorem 1 and exhibits the two distinct fluctuation scales of the original statistic.

## 7. Stable convergence conditional on a growing residue vector

Suppose now \(y=o(L)\). Choose
\[
                         z=\sqrt{yL},
\]
so \(z/y\to\infty\), \(z=o(L)\), \(z\le L\) and \(z>by\) eventually. This cutoff also satisfies the requirements of §3. The difference between the full tail \(T_X\) and its truncated version in (11) goes to zero in sup-norm \(L^2\) by (13).

The complete CRT modulus of the odd primes up to \(z\) is \(\mathcal M=\prod_{3\le p\le z}p\). By the prime number theorem \(\log\mathcal M=O(z)=o(L)\). Each residue class modulo \(\mathcal M\) occurs \(K/\mathcal M+O(1)\) times over our ordinary sample. Thus the total variation distance of its residue law from uniform modulo \(\mathcal M\) is at most \(\mathcal M/K=X^{-1+o(1)}\). CRT identifies the uniform law on these classes with the entire independent uniform residue vector of those primes, of which the coordinates below \(ay\) and above \(ay\) are independent. The truncated process (11) is a function only of the coordinates above \(ay\); conditional on the independent full lower vector it therefore has exactly the law of \(T_y^*\). This process converges to the same Brownian law by §4, now with this \(z\) (the proof only requires \(z/y\to\infty\)).

For any fixed bounded Lipschitz \(\Phi\) and any \(|g_X(\mathscr R_X)|\le1\), replacing \(T_X\) by \(T_X^{(z)}\) changes their joint expectation by at most a constant times \(\mathbb E_X\min(1,\sup|T_X-T_X^{(z)}|)=o(1)\), uniformly in \(g_X\). The analogous change in the separate expectation is also \(o(1)\). The CRT total variation estimate changes both bounded expectations by \(O_\Phi(\mathcal M/K)=o(1)\) uniformly, and in the independent model the lower vector and the truncated process factorize exactly. The limiting expectation of \(\Phi(T_y^*)\) is \(\mathbb E\Phi(W(1/\cdot))\). This proves (5), including the full supremum over arbitrary test functions that may depend on \(X\) and every low residue. Taking \(g_X\) to be the sign of the deviation of the conditional expectation proves the equivalent \(L^1\) conditional formulation. The equivalent characterization uses finite residue vectors at each \(X\), so no disintegration subtlety arises.

## 8. Uniform conditional convergence over every residue class

Finally assume (6), which in particular gives \(y=o(L)\), and take the same \(z=\sqrt{yL}\). For any prescribed \(\mathbf r=(r_p)_{3\le p\le ay}\), condition on the corresponding CRT class \(n=r\bmod M\) with
\[
                M=\prod_{3\le p\le ay}p,\qquad
                \log M=O_a(y)=o(L),\qquad
                K_r=X/M+O(1).
\]
This gives a progression of consecutive indices \(k\) of length \(K_r\), tending to infinity uniformly over the classes. We show that the strong truncation estimate (13) remains valid uniformly after the conditioning. For the upper prime cutoff use
\[
                  U_r=K_r/(2L^{10})
\]
instead of \(X/L^{10}\). It obeys \(\log U_r=L-O_a(y+\log L)=L-o(L)\) and eventually \(z<U_r<X\), uniformly over \(r\). All primes above \(z\) are coprime to \(M\), so (9) yields after normalizing
\[
 h_y\left\|\sum_{z<p\le U_r}f_p(r+Mk)\right\|_{2,K_r}
      \ll\sqrt{\frac{y\log y}{z\log z}}
                      +\sqrt{\frac{y\log y}{L^{10}\log U_r}}=o(1)
\]
uniformly. On the event \(n\ge X/L^{10}\), which implies \(n\ge U_r\) for large \(X\), the remaining end range has deterministic weight bounded by (10):
\[
        \sum_{U_r<p\le X}p^{-1}
                   =O_a((y+\log L)/L).
\]
After multiplication by \(h_y\), this is \(o(1)\) under (6). Indeed the \(y\) term is exactly of order \(y^{3/2}\sqrt{\log y}/L\), and the other term \(h_y\log L/L\) tends to zero since (6) implies (1). This handles even classes chosen adversarially. The exceptional event \(n<X/L^{10}\) has conditional proportion \(O(L^{-10}+M/X)\), uniformly by progression counting. Both process sup norms are bounded as before by \(C h_y\log L\), whose square is \(o(L^2)\), so this conditional exceptional mean square is negligible. Therefore
\[
 \sup_{\mathbf r}
     \mathbb E_X[\sup_{t\in[a,b]}|T_X(t)-T_X^{(z)}(t)|^2
                  \mid\mathscr R_X=\mathbf r]=o(1).          \tag{21}
\]

For the finite-prime portion, \(k\mapsto r+Mk\) gives all residues modulo each prime \(ay<p\le z\) by invertible maps, and the complete product of these primes \(M'\) has \(\log M'=O(z)=o(L)\). The conditional total variation bound from uniform over the finite upper-prime product is \(M'/K_r=X^{-1+o(1)}\) uniformly. Thus the conditional law of \(T_X^{(z)}\) differs from the independent \(T_y^*\) by this negligible variation. Its limiting distribution is the Brownian-time law, independent of \(\mathbf r\). Together with (21) this proves (7). Because the finite truncated process is bounded samplewise by \(C h_y\log L\), the total variation approximation also transfers its first and mixed second moments uniformly (its squared supremum grows at most polynomially in \(L\), whereas the variation is \(X^{-1+o(1)}\)). Equation (21), Cauchy–Schwarz and the independent mean/covariance computation of §4 then give (3) uniformly after the same conditioning.

If only a subcollection of the low-prime residues is prescribed the proof is unaltered: its modulus divides the full product and has logarithm \(O_a(y)\), every prime above \(ay\) remains coprime to it, and the same conditional estimates apply. No assertion is made if the conditioning includes arbitrary primes beyond \(ay\).

## 9. Antecedents and scope

The exact original EGRS question is on printed p.90 of P. Erdős, R. L. Graham, I. Z. Ruzsa and E. G. Straus, *On the prime factors of \(\binom{2n}{n}\)*, Mathematics of Computation 29 (1975), 83–92, DOI [10.1090/S0025-5718-1975-0369288-3](https://doi.org/10.1090/S0025-5718-1975-0369288-3), [actual scanned paper](https://fanchung.ucsd.edu/ron/papers/75_03_prime_factors.pdf#page=8). The full original page was inspected directly in the companion. Their star-sum conjecture uses the very strict indicator \(p/2<n\bmod p<p\). It is distinct from their earlier mean/variance theorems for the reciprocal sum of primes not dividing the central binomial coefficient. Current problem #726 https://www.erdosproblems.com/726 retains its all-integers pointwise scope. The current working report https://www.erdosproblemaday.com/report/726 concerns reciprocal-phase prime equidistribution and discusses the \(1/6\)–\(5/6\) partial pointwise bounds; neither this nor the conditional preprint DOI 10.5281/zenodo.21882603 supplies the two-scale natural FCLT here. The formalized small-prime-tail reduction source pinned in the companion is likewise not an unconditional distribution theorem.

The companion *The upper-half prime reciprocal sum: exact natural limiting law and growing-deviation asymptotics* (January 1, 2027; [immutable manuscript](https://github.com/blakestone-x/math/blob/206687d1a4d037945d0537e1b709ea63279851c2/Number-Theory/ErdosGrahamRuzsaStraus-UpperHalfPrimeReciprocalSums-ExactLimitingLaw-UniformExponentialMoments-726-20270101/paper.md)) gives the whole-discrepancy law, exponential moments, smooth density, and extreme tails. This article concerns the residual after a moving prime cutoff and its Gaussian process, including the stable and class-uniform conditioned statements. The base comparison methods, and the classical additive large sieve of Montgomery–Vaughan, the independent triangular-array CLT and CRT are credited. The novel scope is their combined uniform arithmetic transfer to the fine-scale Gaussian path and conditioned limit, not the standard independent CLT. No claim of a full pointwise solution of #726 is made.

Current targeted searches of #726 exact upper-half reciprocal residue tail, central-binomial carry Gaussian fluctuations, conditional CRT and Brownian process found the original and the above pointwise sources but no matching FCLT. WRS (14,045 records) and AIRR (5,280 records at 20:35 UTC, with the subsequently inspected versioned search index of 5,277 records), screened January 1, 2027 for upper-half prime-residue sums, reciprocal binomial carries and the EGRS aliases with Gaussian/Brownian and conditional CRT scope, gave no matching theorem. Two independent mathematical readers and the coordinating reviewer each reconstructed the full 30,297-byte proof, including the logarithmic dyadic large-sieve transfer, fourth-moment tightness in the cutoff parameter and the stronger all-class conditional variant, without finding a mathematical gap. The direct companion pin above was verified. The prior-art screen is scoped rather than exhaustive.

