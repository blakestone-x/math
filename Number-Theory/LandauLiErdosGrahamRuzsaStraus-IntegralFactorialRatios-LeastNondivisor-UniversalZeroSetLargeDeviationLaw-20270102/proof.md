# A universal least-nondivisor law for integral factorial ratios

Blake Stone — January 2, 2027

## Abstract

The central binomial least-nondivisor problem of Erdős, Graham, Ruzsa and Straus has recently been refined by Eric Li, and a companion proves sharp lower large deviations on the full square-root-logarithm scale. We show here that a much broader class of integer sequences has the same large-deviation phase after one explicit change of constant. Let \(R(n)\) be any fixed nontrivial integral homogeneous factorial ratio, with its nonnegative periodic Landau step function \(F\), and let \(\alpha\) be the measure of \(F^{-1}(0)\) in one period. If \(A_R(n)\) is the least positive integer not dividing \(R(n)\), then
\[
 \log A_R(n)=\sqrt{(-\log\alpha)\log n}+O_F(\log\log n)
\]
outside a set of natural density zero, and \(A_R(n)\) is a prime for almost every \(n\). For each \(0<c<\sqrt{-\log\alpha}\), the exact logarithmic probability on a dyad of \(A_R(n)\le e^{c\sqrt{\log X}}\) has exponent \(c-(-\log\alpha)/c\) times \(\sqrt{\log X}\). Above the threshold we give an exponential upper bound for the opposite event. In particular all fixed ordinary binomial slopes have the same constant \(\sqrt{\log2}\), while the factorial multinomial \((rn)!/(n!)^r\) has constant \(\sqrt{\log r}\). Finite products are handled by intersections of their Landau zero sets, giving simultaneous missing-prime results. We also determine the exact first moment of the count of missing primes, including a nonconstant periodic factor depending on the fractional digit depth. At the central-binomial critical scale of Li this gives an explicit oscillation of the mean between \(4e^{2z}/3\) and \(3e^{2z}/2\) at a fixed logarithmic shift \(z\), rather than a constant limiting mean. The proof resolves all prime-power layers and covers an abstract class of finite nonnegative integer-valued steps, not only factorial ratios. Landau's integrality criterion and the central binomial proofs are antecedents; no new classification of integral factorial ratios or finer multiplicative normal order is claimed.

## 1. Exact statement and scope

Let \(F:\mathbb R\to\mathbb Z_{\ge0}\) be a one-periodic function constant on each interval of a fixed finite partition of \([0,1)\) into half-open intervals, and suppose that \(F=0\) on \([0,\eta_0)\) for some \(\eta_0>0\). Assume it is not identically zero. Write
\[
 E=\{u\in[0,1):F(u)=0\},\quad
 \alpha=|E|\in(0,1),\quad a=-\log\alpha>0.
\]
For every positive integer \(n\), define the positive integer
\[
 T_F(n)=\prod_{p\ {\rm prime}}p^{\sum_{j\ge1}F(\{n/p^j\})},
 \qquad A_F(n)=\min\{m\ge1:m\nmid T_F(n)\}.                   \tag{1}
\]
The product and sums are finite because \(F=0\) near zero: for \(p^j>n/\eta_0\) the summand vanishes, including all sufficiently large primes. Write \(v_p(n)\) for the exponent in (1).

**Theorem 1.** Let \(\mathbb P_X\) denote the probability for a uniformly chosen integer \(X<n\le2X\), and put \(L=\log X\).

(i) For each fixed \(0<c<\sqrt a\),
\[
 \lim_{X\to\infty}\frac{1}{\sqrt L}
       \log\mathbb P_X(A_F(n)\le e^{c\sqrt L})
                    =c-\frac a c.                           \tag{2}
\]
Conditional on this event, \(A_F(n)\) is a prime with probability \(1-o(1)\).

(ii) For each fixed \(c>\sqrt a\), put \(h=\min(c/100,(c-a/c)/16)>0\). For all sufficiently large \(X\) depending on \(F,c\),
\[
 \mathbb P_X(A_F(n)>e^{c\sqrt L})\le e^{-h\sqrt L/4}.          \tag{3}
\]

(iii) With an absolute constant \(C_0\) (for example 25) and thresholds and exceptional-set constants allowed to depend on \(F\),
\[
 \mathbb P_X\!\left(\left|\log A_F(n)-\sqrt{a\log n}\right|
         > C_0\log\log n\right)=O_F(L^{-1/2}),                \tag{4}
\]
and \(\mathbb P_X(A_F(n)\text{ not prime})=O_F(L^{-1/2})\). The estimates in (4) imply the analogous assertion on a set of natural density one. Formula (2) and an exponential bound as in (3) hold with \(\log n\) inside the threshold rather than \(\log X\), by squeezing with fixed \(c\pm\varepsilon\).

If \(F\equiv0\), then \(T_F(n)=1\) and \(A_F(n)=2\) identically, a trivial separate case. All logarithms are natural. We do not assert bounded logarithmic fluctuations after second-order centering, a distribution limit at multiplicative scale, or a sharp supercritical rate.

Our proof adapts the aligned short prime-band Fourier resonance mechanism of the central-binomial companion [C], in which the zero set is \([0,1/2)\). Its basic pair cancellation is reused explicitly with \(\alpha\) in place of \(1/2\). The new ingredients are an exact safe-digit/possible-digit count for arbitrary finite step sets, a uniform independent-block forced-hit bound for small primes, the treatment of arbitrary integer step heights, and the resulting general factorial-ratio and common-missing-prime laws.

## 2. From factorial ratios to finite zero sets

Let
\[
 R(n)=\frac{\prod_{i=1}^u (a_i n)!}
            {\prod_{j=1}^v (b_j n)!},
 \qquad a_i,b_j\in\mathbb Z_{>0},\quad
        \sum_i a_i=\sum_j b_j,
\]
be a fixed homogeneous balanced factorial ratio. Its Landau step function is
\[
 F(t)=\sum_i\lfloor a_i t\rfloor-\sum_j\lfloor b_j t\rfloor.
                                                                  \tag{5}
\]
Balance gives one-periodicity; there are only finitely many rational breakpoints per period and the function is right-continuous. It is identically zero on an initial interval \([0,\eta_0)\) with, for example, \(\eta_0<1/\max(a_i,b_j)\). Landau's classical criterion [L,B] states that the ratio is integral for every nonnegative integer \(n\) if and only if \(F\ge0\). In the nonnegative case, sufficiency and the exact valuation identity follow directly from Legendre's formula:
\[
 v_p(R(n))=\sum_{\ell\ge1}
    \left(\sum_i\left\lfloor\frac{a_i n}{p^\ell}\right\rfloor
           -\sum_j\left\lfloor\frac{b_j n}{p^\ell}\right\rfloor\right)
          =\sum_{\ell\ge1} F(\{n/p^\ell\}).                   \tag{6}
\]
The second equality uses periodicity. Thus \(R(n)=T_F(n)\) by unique factorization. If it is nontrivial, then \(F\not\equiv0\) (the latter would give every prime valuation zero and hence \(R(n)=1\)). Theorem 1 applies to every such ratio. The number \(\alpha\) is rational and computable by summing lengths of the intervals of the rational breakpoint partition on which (5) is zero.

For any positive integer \(T\) the least positive integer not dividing \(T\) is a prime power: if its prime factorization contained two distinct primes, all maximal prime-power divisors would be smaller and divide \(T\), so their pairwise coprime product would divide \(T\). Hence for (1)
\[
                  A_F(n)=\min_p p^{1+v_p(n)}.               \tag{7}
\]
All the following first-moment bounds must therefore retain prime powers, not merely missing primes.

## 3. Uniform first-moment estimates, including small primes

For a positive integer cutoff \(Y\) (or a real cutoff with exactly the same floor convention), set \(s=\log Y\). We will use either \(s=c\sqrt L\) for fixed \(c>0\), or \(s=\sqrt{aL}-20\log L\). In either case \(s\asymp_F\sqrt L\) with constants depending on \(c\) in the fixed-\(c\) case. For \(p\le Y\) let
\[
 J_p=\lfloor s/\log p\rfloor,\qquad
 D_p=\lfloor L/\log p\rfloor .
\]
Every missing prime power \(p^j\le Y\) forces \(v_p(n)<J_p\). Fix a prime \(p\) and consider the first \(D_p\) base-\(p\) digits of \(n\). They are independent and uniform modulo \(p^{D_p}\). As \(p^{D_p}\le X\), any event determined by these digits has probability on \((X,2X]\) at most twice its uniform-period probability: a partial period contains no more than one complete period's event count. This is a relative bound, and remains useful for very rare events.

### 3.1. Arbitrary finite steps and digit intervals

If \(d\in\{0,\ldots,p-1\}\) is the digit at position \(j-1\), then
\[
                 \{n/p^j\}\in I_{p,d}=[d/p,(d+1)/p).       \tag{8}
\]
Let \(S_p\) be the safe-zero digits whose entire interval \(I_{p,d}\) is in \(E\), and \(U_p\) the possible-zero digits whose interval intersects \(E\). Each of their counts is
\[
                 |S_p|=\alpha p+O_F(1),\qquad
                 |U_p|=\alpha p+O_F(1).                     \tag{9}
\]
Indeed all digit intervals away from the finitely many partition breakpoints either lie in one zero interval or are disjoint from it. At most a fixed number of intervals cross the boundaries, and the count of intervals inside each constituent interval differs from its length times \(p\) by a bounded integer. The half-open convention in (8) and in the step partition includes exact boundary cases, and counting interval intersections with endpoints can only change an \(O_F(1)\) error.

A digit outside \(U_p\) forces \(F(\{n/p^j\})\ge1\). Thus \(v_p(n)<J_p\) requires fewer than \(J_p\) such forced-positive digits among these \(D_p\). For large \(p\) the probability of a digit in \(U_p\) is \(\rho_p=\alpha+O_F(1/p)\). In particular this probability and its complement are bounded below by positive \(F\)-dependent constants. The uniform binomial-tail bound gives, for \(p>L^2\),
\[
 \mathbb P_X(v_p<J_p)
  \le 2\rho_p^{D_p}\sum_{j<J_p}\binom{D_p}{j}
                      ((1-\rho_p)/\rho_p)^j
  \le \exp\{-aD_p+o_F(D_p)\}.                               \tag{10}
\]
Here \(J_p/D_p\le s/(L-s)=O(L^{-1/2})\) uniformly, and
\(\sum_{j\le J_p}\binom{D_p}{j}C_F^j
   \le (D_p+1)\exp(O_F(J_p\log(eD_p/J_p)))\)
for large \(L\). This error is \(o_F(D_p)\) uniformly. Also \(\log\rho_p=\log\alpha+O_F(L^{-2})\). No assumption of independent carries is made: the independent tests are the sufficient forced-positive digit events.

### 3.2. Uniform small-prime bound using blocks

For very small \(p\), a single digit may not force a positive step at all, so the preceding argument cannot be applied with an error \(O(1/p)\) relative to \(\alpha\). Instead, since \(F\not\equiv0\) and is a finite step, choose a nondegenerate interval \([u_0,u_1)\subset[0,1)\) of length \(\delta>0\) on which \(F\ge1\). Choose an integer \(b\ge1\) with \(2^{-b}<\delta/4\). For every \(p\ge2\), the proportion of the \(p^b\) half-open intervals of level \(p^b\) contained wholly in this fixed positive interval is at least \(\delta-2p^{-b}>\delta/2\).

Partition the first \(D_p\) digits into \(\lfloor D_p/b\rfloor\) consecutive blocks of length \(b\), discarding the final shorter remainder. At the top position \(j=tb\) of block \(t\), the fractional part \(\{n/p^{tb}\}\) is in the interval of length \(p^{-b}\) specified by those \(b\) top digits, irrespective of the earlier lower digits. If that interval lies in the chosen positive interval, this block forces a contribution at least one to the valuation. These independent block successes, under the uniform residues modulo \(p^{D_p}\), have a common probability at least \(\delta/2\). They occur at distinct summation levels in (1). Thus \(v_p(n)\) stochastically dominates their number for the purpose of a lower-tail bound.

Uniformly for \(p\le L^2\), \(D_p\gg L/\log L\) and \(J_p/D_p=O(L^{-1/2})\). Therefore \(J_p/\lfloor D_p/b\rfloor\to0\) uniformly. The lower tail for the independent block count, dominated by a binomial with probability \(\delta/2\), is at most \(\exp(-c_F D_p)\) for all sufficiently large \(L\): this follows from the same entropy calculation as in (10), now with fixed probability and \(\lfloor D_p/b\rfloor\) trials. The relative dyad-period bound adds only a factor two. Summing over \(p\le L^2\) gives
\[
                \sum_{p\le L^2}\mathbb P_X(v_p<J_p)
                          \le e^{-\Omega_F(L/\log L)}.        \tag{11}
\]
This supplies the uniform small-prime treatment including \(p=2\), without any assumption that the step partition endpoints align with base \(p\).

### 3.3. Summing the rare-event upper bounds

For \(L^2<p\le\sqrt Y\), equation (10) and \(D_p\ge2L/s-1\) give
\[
 \sum_{L^2<p\le\sqrt Y}\mathbb P_X(v_p<J_p)
         \le \exp\{s/2-2(a-o_F(1))L/s+O_F(1)\}.              \tag{12}
\]
These primes, along with small primes, include all possible primes \(p\) of a deficient higher prime power \(p^j\le Y\), \(j\ge2\).

For \(\sqrt Y<p\le Y\), \(J_p=1\). The necessary possible-zero digit event then has exact uniform residue probability \((|U_p|/p)^{D_p}\le\alpha^{D_p}\exp(O_F(D_p/p))\). Here \(D_p=O(\sqrt L)\), \(p>\sqrt Y\) and \(D_p/p=o(1)\). Using the relative dyadic bound and \(D_p\ge L/\log p-1\), we obtain
\[
 \sum_{\sqrt Y<p\le Y}\mathbb P_X(v_p=0)
                         \le C_F\exp(s-aL/s).                \tag{13}
\]
Only the elementary count of at most \(Y\) primes is needed for (13).

For fixed \(0<c<\sqrt a\) and \(s=c\sqrt L\), (11)–(13) and (7) give the upper logarithmic rate in (2): the dominant exponent in (13) is \(c-a/c\), while (12) has exponent \(c/2-2a/c\), strictly smaller by \(c/2+a/c>0\). For \(s=\sqrt{aL}-20\log L\), the same estimates give
\[
               \mathbb P_X(A_F(n)\le e^s)=O_F(L^{-30}),     \tag{14}
\]
as \(s-aL/s=-40\log L+O_F((\log L)^2/\sqrt L)\), and the two other ranges are exponentially smaller. Finally, if \(s=\sqrt{aL}+O_F(\log L)\), equations (11),(12) show that the probability of **any deficient higher prime power** \(p^j\le e^s,\ j\ge2\), is \(e^{-\Omega_F(\sqrt L)}\). In all these uses the exact prime-power condition (7) is retained.

## 4. Aligned prime bands and a universal pair estimate

We describe the setup uniformly for a log cutoff \(s_0\asymp\sqrt L\). For fixed \(c>0\), take \(s_0=c\sqrt L-2\), \(D=\lceil L/s_0-1/2\rceil\); then \(s=L/(D+1/2)\le s_0\), with \(s=s_0+O_c(1)\). For the upper side of (4) instead take \(s_0=\sqrt{aL}+20\log L\) and choose \(D\) nearest to \(L/s_0-1/2\), giving \(s=s_0+O_F(1)\). Put
\[
 P=e^s,\qquad {\cal P}=\{p:P\le p\le P(1+1/D)\},\qquad N=|{\cal P}|.
\]
In both cases
\[
 D\asymp\sqrt L,\quad P^D=XP^{-1/2},\quad p^D\le e XP^{-1/2},
 \quad p^{D+1}\ge XP^{1/2}>2X/\eta_0.                        \tag{15}
\]
When the ceiling choice is used, every \(p\in{\cal P}\) lies below \(e^{c\sqrt L}\). For all \(j\le D\), \(p^j/q^j\in[e^{-1},e]\). The ordinary zero-free-region prime number theorem gives \(N\sim P/(D\log P)\asymp P/L\) exactly as in [C]; the interval has length \(P/D\), not a polynomially short prime window.

Let \(E_p=\{v_p(n)=0\}\) and \(\mu=\alpha^D\). By nonnegativity of \(F\) and the last bound in (15), the event is exactly
\[
                  E_p=\bigcap_{j=1}^D\{\{n/p^j\}\in E\}.    \tag{16}
\]
Indeed every later fraction is below \(\eta_0\). For the uniform residues modulo \(p^D\), all digits in \(S_p\) is a sufficient event for (16), whereas all digits in \(U_p\) is a necessary event. By (9), the period probability \(\mu_p\) is sandwiched between
\[
 (|S_p|/p)^D\le\mu_p\le(|U_p|/p)^D,
 \qquad \mu_p=\mu(1+O_F(D/P)).
\]
There is a **relative** partial-period error \(O(p^D/X)\) because any incomplete period has count at most \(\mu_p p^D\). Consequently uniformly in \(p\in{\cal P}\),
\[
                  \mathbb P_X(E_p)
                       =\mu(1+O_F(D/P+P^{-1/2})).            \tag{17}
\]
This is not an assumption of independent base-\(p\) step evaluations: the two bounding digit events, as well as the exact period decomposition, justify the estimate.

We give the pair estimate with explicit parameters to show its uniformity across the different zero sets. Let \(H\ge1\) be an integer frequency cutoff, \(\Delta>0\), and \(K_H\) the Fejér kernel on the circle, of integral one. Denote by \(r_H=O(1/(H\Delta))\) its mass outside circular distance \(\Delta\) from zero. Choose parameters below so this is \(o(1)\). If \(E_\Delta\) is the closed circular \(\Delta\)-neighborhood of \(E\), then \(|E_\Delta|=\alpha+O_F(\Delta)\), because \(E\) is a finite union of intervals. The nonnegative trigonometric polynomial
\[
 M(u)=\frac{(1_{E_\Delta}*K_H)(u)}{1-r_H}
                =\sum_{|j|\le H}b_j e^{2\pi i j u}
\]
majorizes \(1_E\) pointwise, including any step endpoints. Its average \(b_0=\alpha+O_F(\Delta+1/(H\Delta))\) and \(|b_j|\le b_0\). In every parameter choice we will have
\[
 D(\Delta+1/(H\Delta))=o(1),\qquad
 b_0^{2D}=\mu^2(1+O_F(D(\Delta+1/(H\Delta)))).              \tag{18}
\]

Let \(W\) be a positive real parameter with \(W/H\to\infty\), \(W/P\to0\). Distinct \(p,q\in{\cal P}\) form a lower-bad pair if some \(1\le j<D\) and integers \(k,l\in[-H,H]\), not both zero, satisfy
\[
          |k/p^j+l/q^j|<(W/P)/T_j,\quad
                 T_j=\max(p^j,q^j).
\]
They form a top-bad pair if this occurs at \(j=D\) with \(P^{-1/6}/T_D\). As in [C], for fixed \(p,j,k,l\) a bad \(q\) satisfies \(|k(q/p)^j+l|<t\) for \(t=W/P\) or \(P^{-1/6}\); a singleton nonzero coefficient cannot violate either condition. The function is monotone with derivative in absolute value at least \(1/(e^2P)\), by the prime band ratio bound, so there are \(O(Pt+1)\) possible integer \(q\)'s. Union bounding over the frequencies and levels proves, per fixed \(p\), at most
\[
        O(DH^2(W+1)),\qquad O(H^2(P^{5/6}+1))                \tag{19}
\]
choices of \(q\) in the two bad classes, respectively. These counts use no distribution of primes in the resonance intervals. Thus the fractions of ordered pairs obey
\[
 f_{\rm low}=O(DH^2(W+1)/N),\quad
 f_{\rm top}=O(H^2(P^{5/6}+1)/N).
\]

For a pair that is neither type of bad, by (16) and the nonnegative majorant, \(\mathbb P_X(E_p\cap E_q)\) is at most the average of \(\prod_{j=1}^D M(n/p^j)M(n/q^j)\). For a nonconstant Fourier term let \(j\) be its smallest active exponent, so smaller-period levels before \(j\) carry only the two constant coefficients \(b_0^2\). The frequency at level \(j<D\) has modulus at least \(W/(PT_j)\), whereas all later levels collectively have modulus at most \(2eH/((P-1)T_j)\), less than half that lower bound for large \(L\). Thus the total frequency has modulus at least \(W/(2PT_j)\); for \(j=D\) it is at least \(P^{-1/6}/T_D\). This grouping is the exact same frequency mechanism as [C] and works for any choice of \(E\). All frequencies have absolute value at most \(2H/(P-1)<1/2\) in the applications, allowing the elementary geometric-sum estimate \(O(1/(X|\xi|))\) for a nonzero frequency.

After dividing by \(b_0^{2D}\), the absolute Fourier error is bounded by
\[
 C_1\sum_{j<D}(2H+1)^{2(D-j+1)}\frac{PT_j}{WX}
       +C_1(2H+1)^2\frac{P^{1/6}T_D}{X}.                    \tag{20}
\]
The factor comes from the at most \((2H+1)^2\) index choices at each active or later exponent and \(|b_j|\le b_0\). Earlier inactive levels pay no such factor. By (15), \(T_j\le eXP^{-1/2-(D-j)}\), so when \(H^2/P=o(1)\), (20) is bounded by
\[
                  O(H^4P^{-1/2}/W+H^2P^{-1/3}).             \tag{21}
\]
This is a convergent geometric error bound, not an uncontrolled product of frequency-cutoff losses.

When (21) tends to zero, the good pairs therefore have joint probability at most \(\mu^2(1+O_F(D(\Delta+1/(H\Delta))+H^4P^{-1/2}/W+H^2P^{-1/3}))\). For a top-only bad pair omit the two top step conditions, keeping the nonnegative upper bound using all lower levels. The constant term then becomes \(b_0^{2(D-1)}=O_F(\mu^2)\). The same geometric calculation for the remaining lower levels has no larger relative error. Thus top-only bad pairs have joint probability \(O_F(\mu^2)\). A lower-bad pair has joint probability at most \(2\mu\), by (17).

Writing \(Z=\sum_{p\in{\cal P}}1_{E_p}\), \(m=N\mu\), we have \(\mathbb E Z=m(1+O_F(D/P+P^{-1/2}))\). The preceding three pair estimates and the diagonal yield
\[
 \frac{\mathbb E Z^2}{m^2}\le
 1+O_F\left(D(\Delta+1/(H\Delta))+
       H^4P^{-1/2}/W+H^2P^{-1/3}
          +1/m+f_{\rm top}+f_{\rm low}/\mu\right).          \tag{22}
\]
For the rare-event regime it is more useful to keep the per-\(p\) bound (19) and the unnormalized second moment. There is no requirement in (22) that the actual step membership events for different primes be independent.

## 5. Three parameter regimes

For every fixed \(c>0\) and the band aligned below \(e^{c\sqrt L}\) in Section 4,
\[
  \log(P\mu)=s-aD=s-aL/s+a/2,\qquad
  m=N\mu=\exp((c-a/c+o(1))\sqrt L).                         \tag{23}
\]
If instead \(s_0=\sqrt{aL}+20\log L\) in that section, then \(P\mu\asymp_F L^{40}\) and \(m\asymp_F L^{39}\). The identity in (23) verifies both claims by direct expansion with the bounded alignment error.

### 5.1. Exact subcritical lower rate and conditional primality

Take fixed \(0<c<\sqrt a\), \(H=\lfloor L^3\rfloor\), \(\Delta=L^{-1}\), \(W=L^5\). The errors (18),(21) tend to zero, and (19) gives at most \(O_c(L^{12})\) lower-bad primes per fixed prime. Since every non-lower-bad pair has joint probability \(O_F(\mu^2)\), and every lower-bad pair at most \(2\mu\),
\[
                     \mathbb E Z^2=O_{F,c}(m^2+L^{12}m).
\]
As \(m\to0\) exponentially, the rare-event Cauchy lower bound gives
\[
 \mathbb P_X(A_F(n)\le e^{c\sqrt L})
       \ge\mathbb P_X(Z>0)
       \ge(\mathbb E Z)^2/\mathbb E Z^2
       \gg_{F,c} \frac{m}{L^{12}+m}.
\]
The logarithmic loss \(O(\log L)\) is \(o(\sqrt L)\), so (23) exactly matches the upper rate of (12),(13). This proves (2). Conditional nonprimality has probability at most \(\exp(-(c/2+a/c+o(1))\sqrt L)\), upon dividing the higher-power aggregate (11),(12) by this matching lower bound. This proves all of (i).

### 5.2. Supercritical macroscopic upper-tail estimate

Take fixed \(c>\sqrt a\), \(d=c-a/c\), \(h=\min(c/100,d/16)\), and choose \(H=\lfloor e^{h\sqrt L}\rfloor\), \(\Delta=H^{-1/2}\), \(W=H^2\). Then \(W/H\to\infty\), \(W/P\to0\), \(H^2/P=o(1)\), and (18) has relative error \(O(DH^{-1/2})\). By (19),(23), the low-bad contribution divided by \(\mu\) in (22) is at most \(\exp((4h-d+o(1))\sqrt L)\), and the top-bad fraction is at most \(\exp((2h-c/6+o(1))\sqrt L)\). The Fourier errors in (21) are \(\exp((2h-c/2+o(1))\sqrt L)\) and \(\exp((2h-c/3+o(1))\sqrt L)\). The diagonal loss \(1/m=\exp((-d+o(1))\sqrt L)\) and relative mean errors (17) decay faster too. Since \(c\ge100h,\ d\ge16h\), all errors in (22) are at most \(\exp((-h/2+o(1))\sqrt L)\), with the slowest possible one coming from the majorant mean. Subtracting the square of \(\mathbb E Z/m\), and absorbing fixed constants and polynomial factors in the slack, proves
\[
 \frac{\operatorname{Var} Z}{(\mathbb E Z)^2}
                        \le e^{-h\sqrt L/4}
\]
for large \(X\). If \(A_F(n)>e^{c\sqrt L}\), every prime in the band divides \(T_F(n)\), so \(Z=0\). Chebyshev's inequality proves (3). This is an upper bound only, not an exact rare-event exponent on the large side.

### 5.3. Logarithmic normal order and density-one primality

Use the band aligned near \(s_0=\sqrt{aL}+20\log L\). As remarked after (23), \(m\asymp_F L^{39}\). Use the polynomial parameters \(H=\lfloor L^3\rfloor,\Delta=L^{-1}, W=L^5\) from Section 5.1. In (22), the relative majorant-mean error is \(O_F(L^{-1/2})\), the geometric Fourier and top-bad errors are exponentially small in \(\sqrt L\), and
\[
       f_{\rm low}/\mu=O_F(L^{14}/(P\mu))=O_F(L^{-26}),
       \quad 1/m=O_F(L^{-39}).
\]
The relative mean error is negligible. Hence \(\Pr(Z=0)=O_F(L^{-1/2})\). On \(Z>0\),
\[
            \log A_F(n)\le \log(P(1+1/D))
                         \le \sqrt{aL}+20\log L+O_F(1).
\]
Combine this with (14). Replacing \(L\) by \(\log n\) changes the square-root center by \(O_F(1/\sqrt L)\), and \(\log L\) by \(O(1/L)\). This proves the first assertion (4) after taking threshold 25 and increasing the sufficiently-large cutoff depending on \(F\).

On the same high-probability event the least nondivisor is at most \(e^{\sqrt{aL}+25\log L}\). It is a prime power by (7). The higher-power first moment immediately after (14), with that cutoff, is \(e^{-\Omega_F(\sqrt L)}\). Thus \(\Pr(A_F(n)\text{ not prime})=O_F(L^{-1/2})\). Finally cover the initial integer interval by dyads: the part below its square root has negligible relative count, each other dyad has comparable logarithm, and their lengths sum geometrically. A final truncated dyad is bounded by its full dyad. This yields natural-density-one assertions. Likewise \(\log n=L+O(1)\) gives the fixed-\(c\) threshold squeeze described after (4). Theorem 1 is proved.

## 6. Consequences for explicit factorial-ratio families

**Ordinary fixed binomial slopes.** For positive integers \(r>s\), \(R(n)=\binom{rn}{sn}\) has
\(F(u)=\lfloor ru\rfloor-\lfloor su\rfloor-\lfloor(r-s)u\rfloor\in\{0,1\}\).
Away from its finite breakpoint set, \(F(u)+F(1-u)=1\), using
\(\lfloor k(1-u)\rfloor=k-1-\lfloor ku\rfloor\) at nonintegral \(ku\). Its zero set therefore has measure \(1/2\). All the fixed binomial slopes have the same macro-deviation rate \(c-(\log2)/c\) below critical coefficient \(\sqrt{\log2}\), including those quite far from the central case.

**All height-one integral ratios.** More generally, (5) gives \(F(t)+F(1-t)=v-u\) outside its breakpoints. Thus if the height \(v-u=1\) and \(F\ge0\), its integer values are zero or one almost everywhere and the same symmetry gives \(\alpha=1/2\). Bober's and related factorial-ratio classifications are classical and are not used to establish this deduction. The theorem covers their individual families and all sporadic height-one examples without further hypotheses.

**Equal-entry multinomials.** For every integer \(r\ge2\), \(R(n)=(rn)!/(n!)^r\) gives \(F(t)=\lfloor rt\rfloor\) on \(0\le t<1\), so \(\alpha=1/r\) and the logarithmic threshold is \(\sqrt{\log r}\). This supplies explicitly distinct constants of arbitrarily large size among integral factorial ratios.

**Finite products and common missing primes.** If \(R_1,\ldots,R_m\) are fixed integral ratios and their nonnegative Landau step functions are \(F_i\), then their product has step \(F=\sum_i F_i\) and zero set \(E=\bigcap_i E_i\). The intersection has positive length near zero; if at least one factor is nontrivial its length is less than one. The theorem applied to the product therefore gives the common-missing-prime threshold and exact lower large-deviation exponent in terms of this intersection, which is generally not obtained by just adding the individual constants. Indeed a prime is missing from the product if and only if it is missing from **each** ratio, by nonnegative valuations. The constructed missing-prime events in Sections 4–5 always concern one single common prime. The least nondivisor of the product is prime with density one and conditionally prime in the subcritical event, so the same assertions apply to the least prime missing from every member of the family. For example \(R_1(n)=\binom{2n}{n}\), \(R_2(n)=\binom{3n}{n}\) have simultaneous zero set of measure \(1/3\): on the first set \([0,1/2)\), the second is zero exactly on \([0,1/3)\), up to endpoints. The threshold for their common missing prime is therefore \(\sqrt{\log3}\), not \(\sqrt{\log2}\).

These are common-prime results, not assertions about the full joint law of the separate least nondivisors \(A_{R_i}(n)\). The product formula is specific to nonnegative valuations; no cancellation of negative factorial-ratio terms has been assumed.

## 7. Exact missing-prime expectation and the fractional-depth oscillation

The same step-set mechanism gives a finer first-moment result, independent of the second-moment inequalities. For \(Y=e^w\), define
\[
 N_F(n;Y)=\sum_{p\le Y}1_{\{v_p(n)=0\}},\qquad
 B_F(n;Y)=\sum_{p^j\le Y,\ j\ge1}1_{\{v_p(n)<j\}}.
\]
Thus \(B_F\) counts all deficient prime-power layers, not each distinct prime only once.

**Theorem 2 (exact phase factor).** Suppose \(w=w(X)>0\), \(w/\sqrt L\to c\in(0,\infty)\), and put \(\theta=\{L/w\}\). Define the following continuous periodic function of \(\theta\in[0,1]\), whose endpoint values agree:
\[
 {\cal M}_{\alpha,c}(\theta)=
    \alpha^{-\theta}\left(
       1-\frac{(1-\alpha)e^{-c^2(1-\theta)}}{1-\alpha e^{-c^2}}
       \right).                                             \tag{24}
\]
Then
\[
 \mathbb E_X N_F(n;Y)
  \sim \mathbb E_X B_F(n;Y)
  \sim \frac{Y}{w}e^{-aL/w}{\cal M}_{\alpha,c}(\theta).        \tag{25}
\]
This equivalence holds along arbitrary varying fractional parts \(\theta\), including approach to either side of a digit-depth boundary. It is an asymptotic for an expectation, not for the probability of a missing prime or a limiting distribution of the least nondivisor. In particular no Poisson limit is asserted.

**Proof.** Let \(D=\lfloor L/w\rfloor\). If \(p\) is a prime with \(p\ge\sqrt Y\), let \(v=\log(Y/p)\ge0\) and \(d_p=\lfloor L/\log p\rfloor\ge D\). From the possible-zero digit bound (9) and the relative period upper bound used in (13),
\[
             \mathbb P_X(v_p(n)=0)\le C_F\alpha^{d_p}
                                      \le C_F\alpha^D        \tag{26}
\]
uniformly over this range: \(d_p=O_c(\sqrt L)\) and \(d_p/p=o(1)\). This upper bound holds even when an additional top step is not automatically zero, because the first \(d_p\) levels remain necessary.

For \(\sqrt Y\le p\le Ye^{-V}\) with a fixed positive \(V\), the prime number theorem upper bound \(\pi(t)\ll t/\log t\), applied at \(t=Ye^{-V}\), shows that their total contribution to the expectation, divided by \((Y/w)\alpha^D\), is \(O_F(e^{-V})\) as \(X\to\infty\). For \(p<\sqrt Y\), equations (11),(12) bound the expectation by \(\exp((c/2-2a/c+o(1))\sqrt L)\) plus the exponentially smaller small-prime bound. Since
\[
 \frac{Y}{w}\alpha^D
    =\exp((c-a/c+o(1))\sqrt L),
\]
this latter part is negligible relative to the proposed scale. These two estimates reduce the computation to \(0\le v\le V\), and the error from the first is uniform in the phase for every fixed \(V\). At the end let \(V\to\infty\).

For bounded \(v\) we have, uniformly on any such fixed interval,
\[
 \frac L{\log p}=\frac L{w-v}
       =\frac Lw+\frac{L}{w^2}v+O_c(V^2/\sqrt L)
       =D+\theta+v/c^2+o(1).                               \tag{27}
\]
The effect of the floor in \(d_p\) cannot be discarded: it is exactly the phase in (24).

We detail the convergence across the discontinuities. It suffices to take any sequence of \(X\) along which \(\theta\to\theta_0\in[0,1]\), because every sequence has a subsequence with such a limit and the final function will be continuous on the phase circle. In the compact interval \(0\le v\le V\), discard a small fixed neighborhood of each point at which \(\theta_0+v/c^2\) is an integer, intersected with that interval. The union of these neighborhoods has length \(O_{c,V}(\varepsilon)\) if their widths are \(O_c(\varepsilon)\). On its complement, for sufficiently large \(X\),
\[
 d_p-D=\lfloor\theta_0+v/c^2\rfloor,\qquad
 \varepsilon'\le \{L/\log p\}\le1-\varepsilon'
\]
with a fixed \(\varepsilon'>0\) depending on the chosen neighborhoods. Here (27) is uniform, so the conclusion applies to every prime \(p\) in that complement.

Writing \(\tau_p=\{L/\log p\}\), exactly \(p^{d_p}=Xp^{-\tau_p}\) and \(p^{d_p+1}=Xp^{1-\tau_p}\). Thus on this complement \(p^{d_p}/X=o(1)\) and \(p^{d_p+1}>2X/\eta_0\) eventually, both uniformly. There are exactly the first \(d_p\) step conditions to check, just as in (16). The safe/possible digit count (9) bounds their full-period fraction between \((\alpha+O_F(1/p))^{d_p}\) from below and above, with the two bounded errors possibly different. Both are \(\alpha^{d_p}(1+o(1))\) uniformly, because \(d_p/p\to0\). The relative incomplete-period error is \(O(p^{d_p}/X)=o(1)\), so we obtain the exact asymptotic
\[
 \mathbb P_X(v_p(n)=0)
       =\alpha^D\alpha^{\lfloor\theta_0+v/c^2\rfloor}(1+o(1))
                                                                  \tag{28}
\]
uniformly on this complement. This excludes any issue from the additional mixed top digit near a base-threshold switch: only the discarded neighborhoods need the general upper estimate (26).

The PNT implies the following simple asymptotic measure on logarithmic distance below \(Y\): for fixed \(0\le v_1<v_2\le V\),
\[
 \frac{w}{Y}\#\{p:v_1\le\log(Y/p)\le v_2\}
                \longrightarrow e^{-v_1}-e^{-v_2}.           \tag{29}
\]
Indeed the endpoints are \(Ye^{-v_2},Ye^{-v_1}\); the usual prime-count asymptotic at both fixed relative endpoints gives the formula, and integer endpoint atoms are negligible. Accordingly any fixed finite union of intervals of total length \(O_{c,V}(\varepsilon)\) has normalized prime count \(O_{c,V}(\varepsilon)+o(1)\). By (26), the discarded neighborhoods contribute at most this much to the expected count normalized by \((Y/w)\alpha^D\). For the complement the integrand in (28) is a fixed piecewise-constant function of \(v\) with finitely many pieces. Applying (29) on each gives its integral against \(e^{-v}\,dv\). Let \(\varepsilon\downarrow0\) after taking the \(X\) limit along our subsequence, and then let \(V\to\infty\) using the uniform tail estimate. We obtain
\[
 \frac{\mathbb E_X N_F(n;Y)}{(Y/w)\alpha^D}
 \longrightarrow
 J_{\alpha,c}(\theta_0):=
   \int_0^\infty e^{-v}\alpha^{\lfloor\theta_0+v/c^2\rfloor}\,dv.
                                                                  \tag{30}
\]
This argument is valid even at \(\theta_0=0\) or \(\theta_0=1\): a potential jump at \(v=0\) is covered by the same small endpoint neighborhood and has zero limiting integral mass. The integral on the right is positive and uniformly bounded above and below for \(\theta_0\in[0,1]\).

Let \(b=c^2\). Its explicit evaluation is
\[
\begin{split}
 J_{\alpha,c}(\theta_0)
 &=1-e^{-b(1-\theta_0)}+
   \sum_{k\ge1}\alpha^k e^{-b(k-\theta_0)}(1-e^{-b})\\
 &=1-\frac{(1-\alpha)e^{-b(1-\theta_0)}}{1-\alpha e^{-b}}.
\end{split}
\]
The first segment has length \(b(1-\theta_0)\); when \(\theta_0=1\) this is zero and the displayed series still holds. Since
\(\alpha^D=e^{-aL/w}\alpha^{-\theta}\), the resulting phase multiplier is (24). At \(\theta=0\) it equals \((1-e^{-b})/(1-\alpha e^{-b})\); at \(\theta=1\) the same value follows by direct substitution. Hence it is continuous as a periodic function. Because the normalized expression has the indicated limit on every phase-convergent subsequence, it differs from \({\cal M}_{\alpha,c}(\theta)\) by \(o(1)\) along the original arbitrary sequence, proving the first equivalence in (25). Positivity on the compact circle makes this an asymptotic ratio rather than merely an additive approximation.

Finally the expectation of \(B_F-N_F\) is at most the sum of the first-moment bounds (11),(12) times the maximum number of deficient layers per prime, which is at most \(w/\log2=O_c(\sqrt L)\). Equation (12) has exponent \(c/2-2a/c\), against \(c-a/c\) for (30), a strictly negative difference as before. The polynomial layer count does not alter this. Thus the higher-power contribution is exponentially smaller relative to \(\mathbb E N_F\), completing (25). \(\square\)

### 7.1. Exact oscillation at the critical center

For fixed \(z\in\mathbb R\), take the critical logarithmic center
\[
      w(L)=\sqrt{aL}+\tfrac14\log L
              +\tfrac12\log2+\tfrac14\log a+z .
\]
For the central binomial case \(a=\log2\), this agrees with Li's choice [Li] up to the immaterial change from \(\log(2X)\) to \(\log X\), which changes \(w\) by \(o(1)\). More generally
\[
   w-aL/w-\log w=\log2+2z+o(1),
 \quad
   \frac{e^w}{w}e^{-aL/w}\longrightarrow 2e^{2z}.
\]
With \(c^2=a\) and \(e^{-a}=\alpha\), the exact multiplier becomes
\[
        {\cal M}_{\alpha,\sqrt a}(\theta)
             =\alpha^{-\theta}
                  -\frac{\alpha}{1+\alpha}\alpha^{-2\theta}.
                                                                  \tag{31}
\]
Set \(x=\alpha^{-\theta}\in[1,1/\alpha]\). The polynomial \(x-\alpha x^2/(1+\alpha)\) has equal values \(1/(1+\alpha)\) at its endpoints and a strict maximum \((1+\alpha)/(4\alpha)\) at the interior point \(x=(1+\alpha)/(2\alpha)\). Thus its phase dependence is genuinely nonconstant for every \(0<\alpha<1\).

Every phase is actually approached as \(X\) tends through positive integers, or even through positive integer powers of two, under this prescribed center. Indeed \(g(L)=L/w(L)\) is eventually strictly increasing to infinity and \(g'(L)\sim1/(2\sqrt{aL})\). Along \(L=j\log2\), the successive differences tend to zero; crossing each increasing integer target plus a fixed phase therefore gives a subsequence approaching that phase on the circle. The same holds over all integers \(X\). Combining (25),(31) gives exact limiting extremes of the expected deficient-layer count (and of the expected missing-prime count):
\[
 \liminf\mathbb E_X N_F(n;e^{w(L)})=\frac{2e^{2z}}{1+\alpha},
 \qquad
 \limsup\mathbb E_X N_F(n;e^{w(L)})=
                \frac{(1+\alpha)e^{2z}}{2\alpha}.             \tag{32}
\]
For the central binomial \(\alpha=1/2\), this reads \(4e^{2z}/3\) and \(3e^{2z}/2\), respectively. The phase function is \(2^\theta-2^{2\theta}/3\), varying from \(2/3\) to \(3/4\).

These oscillations concern exact means; by themselves they neither give a limiting law nor preclude a distribution limit with nonuniformly integrable tails. They explain why replacing integer digit depths by a smooth real approximation loses a nonvanishing factor in the critical expectation. Li explicitly does not claim a limiting multiplicative constant in the moderate-scale first moment or in the strip mean (his Lemma 3.2 and Section 6 discussion); his stronger probability-tail bounds are fully prior to ours. Theorem 2 adds the exact expectation and its phase, not a first central-scale or first Poisson-law result.


## 8. Sources and scope of contribution

[L] Edmund Landau's criterion for integral factorial ratios, classical 1900 theorem; see [B] for the precise general statement and history. We use only the one-variable balanced ratio case, whose valuation identity (6) is proved directly.

[B] Jonathan W. Bober, *Factorial ratios, hypergeometric series, and a family of step functions*, J. London Math. Soc. 79 (2009), 422–444, DOI 10.1112/jlms/jdn078, arXiv https://arxiv.org/pdf/0709.1977 . The Landau criterion and classification framework are full antecedents; no first integrality theorem or classification is claimed.

[EGRS] Erdős, Graham, Ruzsa and Straus, *On the prime factors of the central binomial coefficient*, Math. Comp. 29 (1975), 83–92, actual author archive https://static.renyi.hu/~p_erdos/1975-27.pdf . Their p.84 digit criterion, fixed-depth separated-period calculation under Theorem 3, and p.91 equation (8) are the historical central-binomial antecedents.

[Li] Eric Li, *A Resolution of Erdős Problem 731 under Dyadic Regularity*, arXiv:2606.29062v2, July 26, 2026, actual https://arxiv.org/pdf/2606.29062v2 . Theorem 1.3 p.5 proves the stronger central-binomial logarithmic tightness with second-order center and mesoscopic tails \(z=o((\log X)^{1/4})\); Theorem 5.2 p.14 is the moving-base strip variance input. These results and the restricted normal-order negative result are fully prior. This paper does not claim to improve the central typical centering or its mesoscopic tail theorem.

[C] Blake Stone, *Large deviations for the least nondivisor of the central binomial coefficient*, January 2, 2027, directly preceding companion; immutable pin d37037c645417154a4ea41520e9175241e19604b, https://github.com/blakestone-x/math/blob/d37037c645417154a4ea41520e9175241e19604b/Number-Theory/ErdosGrahamRuzsaStraus-Li-CentralBinomialLeastNondivisor-FullLogarithmicScaleLargeDeviations-731-20270102/proof.md . Sections 3–7 establish the aligned-band resonance proof and the fixed-\(c\) rates for the central-binomial zero set. The core Fourier argument in Section 4 here is explicitly the transfer of that method. The new content is its validity for arbitrary finite nonnegative zero sets with initial zero interval, the small-prime block and arbitrary-step prime-power analysis, and the resulting family of factorial-ratio and common-prime laws. The classical PNT error at relative interval length \(1/D\) remains the only non-elementary analytic input.

Fresh current and registry scope and independent cold audit receipts pending.


### Final independent verification and current-prior receipt (2 January 2027, 02:56 UTC)

Discovery and combinatorics reviewers independently reconstructed the entire 39,954-byte integrated proof, including the exact periodic-prefactor expectation in §7; both report HARD. The director independently reconstructed the same integrated proof and reports HARD, including safe/possible digit boundaries, small-prime positive-block valuation, all prime-power tails, Fourier separation, phase subsequences, endpoint continuity and explicit critical extrema. Fresh direct registry fetches `https://worldresearchstate.com/research/index.json` (14,045 records) and `https://airr.science/catalog.json` (5,316 records) have no matching combined aliases for least nondivisor, missing prime, factorial ratio, or Landau step with phase, periodic mean, oscillations or large deviations. Current targeted search for the central binomial phase expectation found no matching theorem beyond the directly credited Li antecedent. The current own-tree screen `ca51e02` before the central parent found no integral factorial-ratio or Landau least-nondivisor packet; the central parent is explicitly credited by immutable pin. These are scoped checks, not claims of exhaustive priority. This manuscript does not claim a limiting distribution or re-prove Li's central normal-order theorem as new.
