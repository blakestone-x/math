# Large deviations for the least nondivisor of the central binomial coefficient

Blake Stone — January 2, 2027

## Abstract

Let \(A(n)=\min\{m\ge1:m\nmid\binom{2n}{n}\}\). Erdős, Graham, Ruzsa and Straus (1975, p.91, equation (8)) observed that \(\log A(n)=(\log n)^{1/2+o(1)}\) for almost every integer \(n\), and asked for a more precise normal order (Erdős problem 731). Eric Li's June 2026 paper already proves the stronger density-tight second-order scale \(\sqrt{(\log2)\log n}+\frac14\log\log n+O_{\rm dens}(1)\) and mesoscopic tail estimates of order \(e^{-2z}\) for \(z=o((\log n)^{1/4})\). We credit these fully. We extend the tail theory to deviations on the full \(\sqrt{\log n}\) scale: for every fixed \(0<c<\sqrt{\log2}\), on dyads \((X,2X]\),
\[
 \mathbb P_X(A(n)\le e^{c\sqrt{\log X}})
      =\exp\{(c-(\log2)/c+o(1))\sqrt{\log X}\},
\]
and the least nondivisor is a prime with conditional probability tending to one in this rare event. For every fixed \(c>\sqrt{\log2}\) we prove \(\mathbb P_X(A(n)>e^{c\sqrt{\log X}})\le \exp(-\gamma(c)\sqrt{\log X})\) for an explicit positive \(\gamma(c)\). The lower-tail logarithmic rate is sharp; no sharp upper-tail rate or multiplicative asymptotic normal order is claimed. The proof uses a short aligned prime band, a nonnegative Fourier majorant and arithmetic two-prime resonance exclusions. We also give an independent elementary Fourier proof of the weaker additive \(O(\log\log n)\) logarithmic normal order as an intermediate check of the method, not as a new result over Li.

## 1. Statement and scope

Let \(B(n)=\binom{2n}{n}\). Every least nondivisor of a positive integer must be a prime power: otherwise it has at least two distinct prime factors and each of its maximal prime power factors is a smaller divisor, so their coprime product divides the integer. Consequently
\[
 A(n)=\min_{p\text{ prime}}p^{1+v_p(B(n))}.                    \tag{1}
\]
Throughout, logs are natural.

**Theorem 1 (macroscopic tails).** For every fixed \(0<c<\sqrt{\log2}\), writing \(L=\log X\) and taking the uniform law on the integers \(X<n\le2X\),
\[
 \lim_{X\to\infty} \frac{\log\Pr(A(n)\le e^{c\sqrt L})}{\sqrt L}
                       =c-\frac{\log2}{c}.                   \tag{T1}
\]
Moreover conditional on \(A(n)\le e^{c\sqrt L}\), the probability that \(A(n)\) is prime tends to one. For every fixed \(c>\sqrt{\log2}\), put
\[
 h=\min\{c/100,\,(c-(\log2)/c)/16\}>0.
\]
For all sufficiently large \(X\) (depending on \(c\)),
\[
 \Pr(A(n)>e^{c\sqrt L})\le \exp(-h\sqrt L/4).                 \tag{T2}
\]
The same logarithmic lower-tail limit and an upper-tail bound of this form hold with \(e^{c\sqrt{\log n}}\) in place of the dyad-constant threshold. This follows by monotonicity and squeezing with fixed \(c\pm\varepsilon\), and reducing the positive upper-tail constant if needed.

**Intermediate proposition (weaker than Li's prior theorem).** There exists an absolute constant \(C_0\) such that for all sufficiently large integers \(X\),
\[
 \frac1X\#\left\{X<n\le2X:
   \left|\log A(n)-\sqrt{(\log2)\log n}\right|>
                    C_0\log\log n\right\}
       =O((\log X)^{-1/2}).                                  \tag{2}
\]
We give a standalone proof of this proposition in Sections 2–6 to establish all the needed elementary two-prime estimates; Section 7 then changes the parameters to prove the new Theorem 1.

The classical source [EGRS] is *On the prime factors of the central binomial coefficient*, Math. Comp. 29 (1975), 83–92, equation (8), printed p.91. Their prior logarithmic exponent \(1/2+o(1)\), and the no-carry characterization of missing primes on p.84, are antecedents. Their Theorem 3 proof pp.87–89 already uses separation of the ordered periods \(p^i,q^j\) and a fixed-depth moment calculation, and our method is in that lineage. The moving-depth regime is central to the newer work [Li], which proves a stronger mesoscopic and typical-order result than (2). We seek only the distinct fixed-\(c\) large-deviation scale, not priority for the central scale or first digit correlation. The historical unrestricted multiplicative asymptotic remains beyond this paper.

We use only Kummer's digit interpretation, equivalently Legendre's factorial formula,
\[
 v_p(B(n))=\sum_{a\ge1}
    \left(\left\lfloor\frac{2n}{p^a}\right\rfloor
                  -2\left\lfloor\frac{n}{p^a}\right\rfloor\right)
           =\sum_{a\ge1}1_{\{\{n/p^a\}\ge1/2\}}.             \tag{3}
\]
Here \(\{u\}=u-\lfloor u\rfloor\). All arguments below are on a fixed dyad \(X<n\le2X\) and all probabilities and expectations refer to its \(X\) equally likely integers. Put \(L=\log X\) and \(s_*=\sqrt{L\log2}\).

## 2. The lower bound, including all prime powers

Fix an absolute constant \(C=20\) (any sufficiently large fixed constant works in the proof), and put \(s_-=s_*-C\log L\), \(Y=\exp(s_-)\). We show
\[
 \Pr(A(n)\le Y)=O(L^{-30})                                   \tag{4}
\]
for sufficiently large \(X\).

For a prime \(p\le Y\), write \(J_p=\lfloor\log Y/\log p\rfloor\ge1\) and \(D_p=\lfloor L/\log p\rfloor\). By (1), \(A(n)\le Y\) requires at least one event \(v_p(B(n))<J_p\). The first \(D_p\) base-\(p\) digits of an integer distributed uniformly modulo \(p^{D_p}\) are iid uniform on \(0,\ldots,p-1\). Any digit at least \(\lceil p/2\rceil\) forces the corresponding indicator in (3) to be one: if that digit is at position \(a-1\), the residue modulo \(p^a\) is at least \(\lceil p/2\rceil p^{a-1}\ge p^a/2\). Thus a necessary condition is fewer than \(J_p\) such high digits among these \(D_p\), and the number of high digits modulo the period has binomial law with parameter
\[
 q_p=\frac{\lfloor p/2\rfloor}{p}\in[1/3,1/2].
\]
For any subset of residues modulo \(p^{D_p}\le X\), its probability on our dyad is at most twice its uniform residue probability: partition the \(X\) consecutive integers into complete periods and one possible partial period, whose count is bounded by the count in one complete period.

Uniformly for \(p\le Y\), \(J_p/D_p=O(L^{-1/2})\). For example,
\[
 J_p/D_p\le \frac{s_-}{L-\log p}\le\frac{s_-}{L-s_-}.
\]
Since \(q_p/(1-q_p)\le1\), the lower binomial tail is bounded by
\[
  \Pr(\operatorname{Bin}(D_p,q_p)<J_p)
    \le(1-q_p)^{D_p}
          \sum_{j<J_p}\binom{D_p}{j}
    \le \exp\{D_p\log(1-q_p)+o(D_p)\},                        \tag{5}
\]
with a uniform \(o(D_p)\). The last inequality follows, for \(J_p\le D_p/2\), from the entropy bound \(\sum_{j\le J_p}\binom{D_p}{j}\le (D_p+1)(eD_p/J_p)^{J_p}\), and \(D_p\gg\sqrt L\).

Split primes into three ranges. For \(p\le L^2\), \(D_p\gg L/\log L\), and \(\log(1-q_p)\le\log(2/3)\); summing (5) over at most \(L^2\) terms is exponentially small in \(L/\log L\). For \(L^2<p\le\sqrt Y\), \(q_p=1/2+O(L^{-2})\), \(D_p\ge 2L/s_--1\). Summing (5) over at most \(\sqrt Y\) primes gives a bound
\[
 \exp\{s_-/2-(\log2-o(1))2L/s_-+O(1)\}
                   \le e^{-c\sqrt L}
\]
with an absolute \(c>0\), for large \(L\).

Finally, for \(\sqrt Y<p\le Y\), \(J_p=1\), so the exact bound for the necessary event of zero high digits is \((1-q_p)^{D_p}\). These primes tend to infinity exponentially in \(\sqrt L\), and \(D_p=O(\sqrt L)\). Hence, using \(D_p\ge L/\log p-1\),
\[
 \Pr(v_p(B(n))=0)
      \le 2(1-q_p)^{D_p}
      \le C_1 \exp\{-L\log2/\log p\}.
\]
Summing over at most \(Y\) primes gives an upper bound \(C_1\exp(s_--L\log2/s_-)\). Since \(s_-^2=s_*^2-2Cs_*\log L+C^2(\log L)^2\), division by \(s_-\) shows
\[
 s_--L\log2/s_-=-2C\log L+O((\log L)^2/\sqrt L).
\]
The three bounds prove (4). In particular higher prime powers do not alter the leading logarithmic constant; we have not replaced the least nondivisor in the problem by the least missing prime.

## 3. A short aligned prime band for the upper bound

Set \(s_+=s_*+C\log L\). Choose an integer \(D\) nearest to \(L/s_+-1/2\), and put
\[
 s=\frac{L}{D+1/2},\qquad P=e^s,\qquad
 {\cal P}=\{p\text{ prime}:P\le p\le P(1+1/D)\},\quad N_P=|{\cal P}|.
                                                                    \tag{6}
\]
For all sufficiently large \(L\), \(D\asymp\sqrt L\), \(s=s_++O(1)\), and
\[
 P^D=X P^{-1/2},\qquad
 p^D\le e XP^{-1/2}\quad(p\in{\cal P}),\qquad
 p^{D+1}\ge XP^{1/2}>4X.                                     \tag{7}
\]
The relation \(s=s_++O(1)\) follows directly from \(|D+1/2-L/s_+|\le1/2\) and \(L/(D+1/2)^2=O(1)\). For every \(a\le D\) and \(p,q\in{\cal P}\), their periods \(p^a,q^a\) differ by at most a factor \(e\). Successive exponent levels have period ratios at least \(P/e\).

The classical prime number theorem with its de la Vallée Poussin error yields
\[
 N_P\sim\frac{P}{D\log P}\asymp P/L.                          \tag{8}
\]
Indeed the endpoints differ by \(P/D\) and the classical absolute error \(O(P\exp(-c\sqrt{\log P}))\) at each endpoint is \(o(P/(D\log P))\). No primes in a polynomially short interval or in a growing progression are used.

Let \(\mu=2^{-D}\) and let \(E_p\) be the event \(p\nmid B(n)\). By (3) and (7), exactly
\[
 E_p=\bigcap_{a=1}^{D}\{\{n/p^a\}<1/2\}.                     \tag{9}
\]
All \(p\in{\cal P}\) are odd. The condition is equivalent to each of the first \(D\) digits lying in \(\{0,\ldots,(p-1)/2\}\): such digits have every lower prefix residue at most \((p^a-1)/2\), whereas a larger digit forces a carry. Consequently the exact fraction of a full period \(p^D\) satisfying (9) is
\[
 \mu_p=\left(\frac{p+1}{2p}\right)^D
          =\mu(1+O(D/P)).
\]
A partial period contains between zero and the full-period count \(\mu_p p^D\). Complete periods therefore give the **relative**, not merely absolute, dyadic error \(O(p^D/X)=O(P^{-1/2})\). In particular
\[
 \Pr(E_p)=\mu(1+O(D/P+P^{-1/2}))                              \tag{10}
\]
uniformly in \(p\in{\cal P}\). Finally
\[
 \log(P\mu)=s-D\log2
           =s-L\log2/s+\tfrac12\log2
           =2C\log L+O(1),                                  \tag{11}
\]
so \(P\mu\asymp L^{2C}\), and the expected number \(N_P\mu\asymp L^{2C-1}\) of missing primes diverges.

It remains to control pair correlations at precisely this scale; counting candidates alone cannot give the desired upper bound.

## 4. A nonnegative Fourier majorant and resonance conditions

Work on the unit circle \(\mathbb R/\mathbb Z\). Let \(H=\lfloor L^3\rfloor\), \(\Delta=L^{-1}\), and let
\[
 K_H(u)=\frac1{H+1}\left|\sum_{j=0}^H e^{2\pi i j u}\right|^2
\]
be the Fejér kernel. It is nonnegative, has integral one, and has frequencies between \(-H,H\). Its mass outside circular distance \(\Delta\) from zero is \(O(1/(H\Delta))=O(L^{-2})\), by the bound \(K_H(u)\le[(H+1)\sin^2(\pi u)]^{-1}\). Write this outside mass \(r\), and let \(I_\Delta\) be the circular \(\Delta\)-neighborhood of \([0,1/2]\). The nonnegative trigonometric polynomial
\[
 M(u)=\frac{(1_{I_\Delta}*K_H)(u)}{1-r}
       =\sum_{|j|\le H} b_j e^{2\pi i j u}
\]
majorizes \(1_{[0,1/2)}(u)\) pointwise, since for each \(u\) in that interval the shifts within distance \(\Delta\) remain in \(I_\Delta\). Its constant term is
\[
 b_0=(1/2+2\Delta)/(1-r)=1/2+O(L^{-1}).
\]
Since \(M\ge0\), every Fourier coefficient satisfies \(|b_j|\le b_0\). Thus
\[
 \sum_j|b_j|\le (2H+1)b_0,\qquad
 b_0^{2D}=\mu^2(1+O(L^{-1/2})).                              \tag{12}
\]
We use only a majorant, never a product of potentially negative minorants.

Put \(W=L^5\). For distinct \(p,q\in{\cal P}\), call the pair lower-bad if there exist \(1\le a<D\) and integers \(k,l\in[-H,H]\), not both zero, such that
\[
 \left|\frac{k}{p^a}+\frac{l}{q^a}\right|
                 <\frac{W/P}{\max(p^a,q^a)}.                \tag{13}
\]
Call the pair top-bad if the analogous inequality occurs for \(a=D\) with threshold \(P^{-1/6}/\max(p^D,q^D)\) in place of the right-hand side of (13). A pair can be both types. A singleton nonzero coefficient cannot violate either inequality, since the thresholds tend to zero. Nor can coefficients of the same sign. We will count these arithmetic exceptional pairs using only interval lengths, without assuming that primes are equidistributed in such tiny intervals.

Fix \(p\) and \(a\). For a threshold \(t\in(0,1)\) replacing \(W/P\), a violating pair with \(kl\ne0\) necessarily satisfies
\[
 |k(q/p)^a+l|<t,
\]
by multiplying by \(q^a\le\max(p^a,q^a)\). On the entire real \(q\)-interval in (6), the function \(q\mapsto k(q/p)^a+l\) is strictly monotone and has derivative in absolute value at least \(1/(e^2 P)\): indeed \(a|k|\ge1\), the ratio \((q/p)^a\ge e^{-1}\), and \(q\le2P\). Therefore its preimage of \((-t,t)\) is an interval of length \(O(Pt)\). This contains at most \(O(Pt+1)\) integers, in particular primes.

There are at most \((2H+1)^2\) possible coefficient pairs per level. Union bounding gives, for each fixed \(p\), at most
\[
 O(D H^2(W+1))=O(L^{12})
\]
choices of \(q\) forming lower-bad pairs (a deliberately rounded-up power), and at most \(O(H^2(P^{5/6}+1))\) choices forming top-bad pairs. Dividing by \(N_P\asymp P/L\), we obtain upper bounds on the fractions of all ordered pairs
\[
  f_{\rm low}=O(L^{14}/P),\qquad
  f_{\rm top}=O(L^8 P^{-1/6}).                               \tag{14}
\]
These bounds also tolerate the possible diagonal, which we will separately account for. In particular \(f_{\rm low}/\mu\to0\) by (11), while \(f_{\rm top}\to0\). The distinction between the two exceptional levels is essential: at the very largest period a relative frequency separation of \(W/P\) would not suffice for cancellation over \(X\) integers.

## 5. Uniform good-pair upper bounds from separated Fourier levels

For a pair that is neither lower-bad nor top-bad, by (9) and nonnegativity,
\[
 \Pr(E_p\cap E_q)
 \le \frac1X\sum_{X<n\le2X}
           \prod_{a=1}^D M(n/p^a)M(n/q^a).                  \tag{15}
\]
Expand the finite product in Fourier series. The all-zero coefficients give \(b_0^{2D}\). For every other term, let \(a\) be the smallest exponent at which either Fourier coefficient's index is nonzero. This level has the largest frequencies of the active groups. Set \(T_a=\max(p^a,q^a)\). The level-\(a\) frequency is \(\xi_a=k_a/p^a+l_a/q^a\). At a lower level \(a<D\), non-exceptionality implies
\[
 |\xi_a|\ge (W/P)/T_a.
\]
The sum of the **later** frequencies (larger exponent, smaller frequency) has absolute value at most
\[
 \sum_{b>a}H(p^{-b}+q^{-b})
  \le \frac{2eH}{(P-1)T_a}.
\]
Since \(W/H\to\infty\), for large \(L\) this is less than half the preceding lower bound. Thus the total frequency \(\xi\) has \(|\xi|\ge W/(2PT_a)\); there can be no cross-level cancellation. If \(a=D\), no later term exists and the top non-exceptionality gives \(|\xi|\ge P^{-1/6}/T_D\). Also \(|\xi|\le2H/(P-1)<1/2\) in every case, as all periods are powers of primes at least \(P\).

For real \(0<|\xi|<1/2\), the geometric sum on \(X<n\le2X\) has absolute averaged value at most \(C_2/(X|\xi|)\), from the sine denominator. To sum absolute Fourier errors, group terms by their smallest active level \(a\). The inactive levels \(1,\ldots,a-1\) each have the two constant coefficients \(b_0^2\). The sum of absolute products for all choices in the other levels, even including zeros for an upper bound, is at most \(b_0^{2(D-a+1)}(2H+1)^{2(D-a+1)}\). Therefore the relative error in (15), after division by \(b_0^{2D}\), is bounded by
\[
 C_3\left[\sum_{a=1}^{D-1}
       (2H+1)^{2(D-a+1)}\frac{PT_a}{WX}
                 +(2H+1)^2\frac{P^{1/6}T_D}{X}\right].       \tag{16}
\]
No factor exponential in \(D\log H\) without a compensating frequency scale is paid: the constant Fourier indices of the smaller-period levels have already been extracted.

By (7),
\(T_a\le e X P^{-1/2-(D-a)}\).
Writing \(r'=D-a\ge1\), the first sum in (16) is bounded by
\[
 \frac{e}{W}\sum_{r'=1}^{D-1}
            (2H+1)^{2(r'+1)}P^{1/2-r'}
       =O(H^4 P^{-1/2}/W),
\]
since the ratio of successive terms is \((2H+1)^2/P=o(1)\). The second is \(O(H^2P^{-1/3})\). Both are exponentially small in \(\sqrt L\) up to polynomial factors. In combination with (12), uniformly for the good ordered pairs,
\[
 \Pr(E_p\cap E_q)\le \mu^2(1+O(L^{-1/2})).                  \tag{17}
\]

If a pair is top-bad but not lower-bad, simply omit the two top-level factors in (15). This increases the indicator upper bound because the omitted conditions are necessary for \(E_p\cap E_q\) and the remaining trigonometric majorants are nonnegative. It is not necessary that \(M\ge1\) everywhere. The all-zero term becomes \(b_0^{2(D-1)}\). The same smallest-active-level argument applies to every \(a\le D-1\) with the lower threshold, since the geometric later-frequency upper bound only decreases. Relative to \(b_0^{2(D-1)}\), the first sum in (16) now uses exponent \(2(D-a)\) in place of \(2(D-a+1)\), and remains \(o(1)\). Hence uniformly for top-only bad pairs
\[
 \Pr(E_p\cap E_q)\le 5\mu^2                                  \tag{18}
\]
for all sufficiently large \(L\). The loss of one level in each base costs an asymptotic factor four and is harmless by (14).

If a pair is lower-bad we use just the single-event bound (10):
\[
 \Pr(E_p\cap E_q)\le 2\mu.                                   \tag{19}
\]
Although crude, its contribution is also negligible, because the much stronger lower-bad count in (14) and the surplus in (11) compensate the missing power of \(\mu\).

## 6. Completing the second moment and transferring to natural density

Let \(Z(n)=\sum_{p\in{\cal P}}1_{E_p}\). By (10),
\[
 \mathbb E Z=N_P\mu(1+O(D/P+P^{-1/2})).
\]
The second moment consists of \(N_P\) diagonal terms and the three disjoint ordered-pair classes used in (17)–(19). Hence
\[
 \frac{\mathbb E Z^2}{(N_P\mu)^2}
 \le 1+O(L^{-1/2})
       +O(1/(N_P\mu))
       +O(f_{\rm top})
       +O(f_{\rm low}/\mu).
\]
The last three terms are \(O(L^{1-2C})\), \(O(L^8P^{-1/6})\), and \(O(L^{14-2C})\) respectively, by (8),(11),(14). With \(C=20\), this proves
\[
 \frac{\operatorname{Var}Z}{(\mathbb E Z)^2}=O(L^{-1/2}).
\]
Chebyshev's inequality yields \(\Pr(Z=0)=O(L^{-1/2})\). On the complementary event some prime \(p\in{\cal P}\) does not divide the central binomial coefficient, and so by the original least-integer definition
\[
 \log A(n)\le\log p\le s+\log(1+1/D)
                      \le s_*+C\log L+O(1).                 \tag{20}
\]
This proves the upper bound for the correct least nondivisor, irrespective of any smaller missing prime powers.

Equations (4),(20) hold together for all but \(O(X/\sqrt L)\) integers in the dyad. Since \(L\le\log n\le L+\log2\), replacing \(s_*\) by \(\sqrt{(\log2)\log n}\) changes it by \(O(1/\sqrt L)\), and replacing \(\log L\) by \(\log\log n\) changes it by \(O(1/L)\). Enlarge \(C_0\), for example to 25, and increase the sufficiently-large threshold to absorb the fixed \(O(1)\) constants. This establishes (2). To pass to natural density, cover the integer interval \((1,Y_0]\) by dyads plus at most a final truncated dyad, which may be bounded by the full dyad exceptional count. Exceptional integers below \(\sqrt{Y_0}\) are \(o(Y_0)\), and each remaining dyad has logarithm comparable to \(\log Y_0\). The geometric sum of dyad lengths is \(O(Y_0)\), giving \(O(Y_0/\sqrt{\log Y_0})\) exceptions. The finite initial range is immaterial. This proves the intermediate proposition (2). The precise prior theorem [Li] is stronger in its central centering and moderate-tail control. We now use the same elementary estimates to investigate a quantitatively different regime.

## 7. Full fixed-constant large deviations

### 7.1. Exponentially rare small least nondivisors

Fix \(0<c<\sqrt{\log2}\) and set \(Y=e^{c\sqrt L}\). We first bound the probability of \(A(n)\le Y\) from above, retaining every prime power. Repeat the first-moment calculation of Section 2 with \(s_-\) replaced by \(c\sqrt L\). All its estimates apply: \(J_p/D_p\ll_c L^{-1/2}\), small primes \(p\le L^2\) contribute \(e^{-\Omega_c(L/\log L)}\), and for \(L^2<p\le\sqrt Y\) equation (5) gives the aggregate bound
\[
 \exp\{(c/2-2(\log2)/c+o(1))\sqrt L\}.                       \tag{21}
\]
For clarity, the \(o(D_p)\) in (5) is uniform as a fraction of \(D_p\); for the indicated range we may bound the entire exponent by \(-(\log2-o(1))(2L/\log Y-1)\), whether \(p\) is near its upper endpoint or much smaller. The remaining primes \(p>\sqrt Y\) have \(J_p=1\) and exact zero-high-digit residue fraction as in Section 2. Their aggregate probability is at most
\[
 C_1 \exp\{(c-(\log2)/c)\sqrt L\}.                            \tag{22}
\]
The exponent in (21) is strictly less than the one in (22), by \(c/2+(\log2)/c>0\). Thus (22) bounds the full probability on the logarithmic scale, and (21) bounds the aggregate probability of **any missing higher prime power** \(p^j\le Y\) with \(j\ge2\) (together with the small-prime exponential bound). This distinction will prove the conditional primality assertion.

For a lower bound, choose the aligned band (6) just below \(Y\), as follows:
\[
 D=\left\lceil\frac{L}{c\sqrt L-2}-\frac12\right\rceil,
 \qquad s=\frac{L}{D+1/2},\quad P=e^s,\quad
 {\cal P}=\{p:P\le p\le P(1+1/D)\}.
\]
Then \(s\le c\sqrt L-2\), and by the bound of one on the ceiling error \(s=c\sqrt L+O_c(1)\). All primes in the band are below \(Y\) for sufficiently large \(X\). We still have \(D\asymp_c\sqrt L\), \(P^D=XP^{-1/2}\), and \(p^{D+1}>4X\). Therefore (7)–(10) remain valid, now with constants allowed to depend on \(c\). In particular, setting \(\mu=2^{-D}\) and \(Z=\sum_{p\in{\cal P}}1_{E_p}\),
\[
 m:=N_P\mu
      =\exp\{(c-(\log2)/c+o(1))\sqrt L\},\qquad
 \mathbb E Z=(1+o(1))m.                                     \tag{23}
\]
Indeed \(s-D\log2=s-L\log2/s+\tfrac12\log2\), and \(N_P\asymp_c P/L\). In this range \(m\to0\), not infinity.

Use exactly the parameters \(H=\lfloor L^3\rfloor,\Delta=L^{-1},W=L^5\) from Section 4. All pair estimates (13)–(19) precede any use of the surplus (11), and their proofs require only \(D\asymp_c\sqrt L\), (7), the prime band ratio bound \(p^a/q^a\in[e^{-1},e]\), and \(P=\exp(c\sqrt L+O_c(1))\). In particular every pair that is not lower-bad has joint probability at most \(5\mu^2\) (top-only bad included). For each fixed \(p\), at most \(O_c(L^{12})\) choices of \(q\) are lower-bad, and on these pairs the single-event bound \(2\mu\) applies. The diagonal contributes \(O(m)\). Consequently the second moment now has the useful **rare-event** form
\[
                  \mathbb E Z^2=O_c(m^2+L^{12}m).            \tag{24}
\]
We do not claim small relative variance when \(m\ll1\). Instead Cauchy–Schwarz gives the exact nonnegative-variable inequality
\[
 \Pr(Z>0)\ge\frac{(\mathbb E Z)^2}{\mathbb E Z^2}
                \gg_c \frac{m}{L^{12}+m}.
\]
Since \(m\to0\), this is at least \(m L^{-12}\) times a positive constant. Every \(n\) counted has a missing prime in \({\cal P}\subset[1,Y]\), implying \(A(n)\le Y\). Taking logs, \(\log L=o(\sqrt L)\); (23) thus yields the lower logarithmic rate \(c-(\log2)/c\), exactly matching (22).

If \(A(n)\le Y\) and is not prime, it is a higher prime power by (1). Its unconditional probability is at most the bound (21) plus \(e^{-\Omega_c(L/\log L)}\). Dividing by the just-established lower probability of \(A(n)\le Y\) shows that this conditional nonprime probability is at most
\[
 \exp\{-(c/2+(\log2)/c+o(1))\sqrt L\},
\]
which tends to zero. This proves the first part of Theorem 1. One may also deduce for each fixed \(0<c'<c<\sqrt{\log2}\) that \(\Pr(A(n)\le e^{c'\sqrt L}\mid A(n)\le e^{c\sqrt L})\) tends to zero exponentially in \(\sqrt L\), since \(c\mapsto c-(\log2)/c\) is strictly increasing. No prefactor beyond the stated logarithmic rare-event rate is asserted.

### 7.2. Exponentially small large least nondivisors

Fix now \(c>\sqrt{\log2}\), and use the same aligned band just below \(Y=e^{c\sqrt L}\) as in Section 7.1. Set \(d=c-(\log2)/c>0\), and let
\[
 h=\min(c/100,d/16)>0,\qquad
 H=\lfloor e^{h\sqrt L}\rfloor,\quad
 \Delta=H^{-1/2},\quad W=H^2 .
\]
Equations (7)–(10) apply unchanged; the expected missing-prime count \(m=N_P\mu=\exp((d+o(1))\sqrt L)\) now grows exponentially. We show how all errors in (12)–(19) change under these parameters, rather than extrapolating the previous polynomial-cutoff calculation.

The Fejér kernel outside mass is \(O(1/(H\Delta))=O(H^{-1/2})\); the nonnegative majorant's mean is \(b_0=1/2+O(H^{-1/2})\). Hence \(b_0^{2D}/\mu^2=1+O_c(DH^{-1/2})\). The same coefficient bound \(|b_j|\le b_0\) remains true. All frequencies still lie in \((-1/2,1/2)\), since \(2H/(P-1)\to0\) by \(h\le c/100\).

Use the two resonance thresholds \(W/P\) at lower levels and \(P^{-1/6}\) at the top level exactly as in Section 4. These tend to zero, and \(W/H\to\infty\), so the later-frequency domination remains valid. The same derivative count bounds the lower-bad \(q\) for each \(p\) by \(O_c(DH^2(W+1))\); the top-bad \(q\) count is \(O_c(H^2(P^{5/6}+1))\). Thus after dividing by \(N_P\asymp_c P/L\),
\[
 \frac{f_{\rm low}}{\mu}
       \le\exp\{(4h-d+o(1))\sqrt L\},
 \qquad
 f_{\rm top}\le\exp\{(2h-c/6+o(1))\sqrt L\}.                \tag{25}
\]
The first inequality follows from \(W=H^2\) and \(P\mu=\exp((d+o(1))\sqrt L)\), with \(D,L\) polynomial. No lower-bad fraction has been assumed independent of the arithmetic events.

The Fourier error bound (16) is again a geometric sum, because \((2H+1)^2/P\to0\). Its two contributions satisfy
\[
 O(H^4 P^{-1/2}/W)
       =\exp\{(2h-c/2+o(1))\sqrt L\},\qquad
 O(H^2 P^{-1/3})
       =\exp\{(2h-c/3+o(1))\sqrt L\}.                       \tag{26}
\]
In the top-only bad case the omission of the top two factors is exactly as before and the corresponding relative Fourier error is no larger. The diagonal second-moment loss is \(1/m=\exp((-d+o(1))\sqrt L)\). The relative mean error in (10) is \(O(D/P+P^{-1/2})\), also exponentially small.

The slowest of these upper bounds is at most \(\exp((-h/2+o(1))\sqrt L)\): the mean-majorant error is \(DH^{-1/2}\), while \(d\ge16h,\ c\ge100h\) ensure that (25), (26), the diagonal, and the relative one-prime period error decay faster. The good-pair contribution to \(\mathbb E Z^2/m^2\) is at most one plus this error. The top-only bad contribution is at most a fixed multiple of \(f_{\rm top}\), and the lower-bad contribution at most a fixed multiple of \(f_{\rm low}/\mu\), just as in Section 6. Subtracting the square of \(\mathbb E Z/m=1+O_c(D/P+P^{-1/2})\) now gives
\[
 \frac{\operatorname{Var} Z}{(\mathbb E Z)^2}
             \le \exp(-h\sqrt L/4)
\]
for all sufficiently large \(X\), absorbing the fixed and polynomial factors in the exponent slack. Chebyshev bounds \(\Pr(Z=0)\) by the same quantity. Since \(A(n)>Y\) forces every prime in our band's subset of \([1,Y]\) to divide the binomial coefficient and hence \(Z=0\), this proves (T2).

This is an exponential upper bound on the full logarithmic-deviation scale, not a proposed exact large-upper-tail rate. The different parameter choices on the two sides are essential: the lower-tail proof uses a rare-event second moment and only polynomial loss, while the upper tail uses exponentially sharpened Fourier smoothing and substantial positive expectation.

## 8. References and precision of the contribution

[EGRS] P. Erdős, R. L. Graham, I. Z. Ruzsa, E. G. Straus, *On the prime factors of the central binomial coefficient*, Mathematics of Computation 29 (1975), 83–92. Author archive https://static.renyi.hu/~p_erdos/1975-27.pdf ; alternative UCLA archive https://fanchung.ucsd.edu/ron/papers/75_03_prime_factors.pdf . Actual author archive pp.84,87–91 inspected: original no-carry characterization, fixed-depth separated-period calculation in Theorem 3, and weaker logarithmic scale equation (8), p.91. The historical asymptotic formula question explicitly follows (8).

[Li] Eric Li, *A Resolution of Erdős Problem 731 under Dyadic Regularity*, arXiv:2606.29062v2 (first posted June 27, version 2 July 26, 2026), actual PDF https://arxiv.org/pdf/2606.29062v2 , pp.1–5, 9–11, 13–14, 20–22 read directly. Theorem 1.3, printed p.5, states lower-tail two-sided order and upper-tail upper order \(e^{-2z}\) uniformly \(1\le z\le Z(X)=o(L^{1/4})\), with \(L=\log(2X)\) and centering \(F_X=\sqrt2(\log2)^{1/4}L^{1/4}\exp(\sqrt{(\log2)L})\). It yields the stronger central tightness and the negative result for dyadically regular functions, both fully prior. Its Proposition 3.3 and Lemma 3.2 treat the first moment and higher prime-power layers in that mesoscopic band, and its Theorem 5.2 gives a moving-base strip variance theorem in its specified range \(D_0=o(L^{1/4})\). Section 6 proof of Theorem 1.3 explicitly uses this restriction and the saddle error \(o(1)\); it does not state the fixed-\(c\ne\sqrt{\log2}\) full \(\sqrt L\)-deviations proved here. The prior source also credits Zeraoulia Rafik's April 26, 2026 public heuristic for second-order centering and a conjectural limiting law. We adopt no claim of first leading constant, first second moment, first central typical scale, first moderate deviations, or first restricted-normal-order result. The intermediate proposition (2) is an independent weaker result used as a transparent proof vehicle for the new large-deviation regime. The elementary first-moment upper calculation extends the prior digit-counting method; the matching macroscopic lower rare-event bound and exponential full-scale upper-tail estimate use the explicit two-prime resonance mechanism here.

The current Formal Conjectures exact statement https://github.com/google-deepmind/formal-conjectures/blob/main/FormalConjectures/ErdosProblems/731.lean records both the old scale and the finer multiplicative question. The community metadata https://github.com/teorth/erdosproblems/blob/main/data/problems.yaml currently marks 731 open; the current source discussion https://erdosproblems.ai/problems/731 distinguishes Li's dyadic-regularity formulation from the unrestricted wording. We make no assertion concerning the full multiplicative normal-order problem, nor about the correctness of any stronger conjectured limiting law.

The only analytic external input beyond elementary factorial identities is the classical prime number theorem with its classical zero-free-region error, used for (8) in a relative interval of length \(P/D\). The Fejér majorant, resonance counts and geometric sums are explicit in the proof and do not rely on a probabilistic model of simultaneous base representations. The large-deviation logarithmic rate on the lower side is exact, with no prefactor claimed, and the upper side is an exponential upper estimate only.

## Final independent and prior audit receipts

- Root director, January 2, 2027: independent cold HARD of the complete initial 19,515-byte mathematical baseline, including every prime-power layer, aligned strip, relative incomplete-period error, two resonance thresholds, Fourier-level decay, top-only omission, and natural density conversion. The new fixed-constant theorem is the separate Section 7 extension.
- Comb worker: independent cold HARD of the complete initial 19,515-byte baseline, and of the new integrated 30,625-byte Section 7 extension. Verified the strictly smaller higher-power rare-event exponent; the rare-event second moment with its polynomial loss; both exponential-cutoff exceptional-pair counts; all Fourier geometric series and exponent margins.
- Discovery worker: independent cold HARD of the integrated 30,625-byte mathematical manuscript, including both baseline and Section 7, exact conditional primality, and supercritical Chebyshev exponent.
- Own repository: director's fresh canonical broad aliases for #731, central binomial least nondivisor, and carry-free digit problem returned no matching packet. The separately published prior arXiv Li 2606.29062v2 is directly checked and fully credited above. This manuscript's weaker initial proposition is not presented as a new central normal-order theorem.
- Current primary: author-archive [EGRS] pp.84,87–91 and actual [Li] v2 pp.1–5,9–11,13–14,20–22 directly read. Li's stated Theorem 1.3 and moving-strip Theorem 5.2 have mesoscopic range. Current searches for the exact fixed-constant full logarithmic large-deviation law, least nondivisor and central binomial, returned Li's distinct stronger central/mesoscopic result and no matching full-scale theorem.
- Live direct full-registry scan January 2, 2027 about 02:43 UTC: WRS research index 14,045 records and AIRR search index 5,310 full records; aliases central binomial/least nondivisor/missing prime/large deviation/Erdős 731 returned zero matching records in both. The broader erdős metadata and current assessment acknowledge Li's separate dyadic regularity claim. No claim of absolute priority beyond this scoped audit.

- Director final January 2, 2027: independently cold HARD of complete 32,746-byte integrated note including Section 7. Checked the rare-event prime power exponent gap, aligned below-target band, all second-moment contributions, Cauchy lower bound and conditional primality; exponential Fourier parameters, resonance fractions and geometric margins, and the supercritical variance bound. All three independent reviews pass.
