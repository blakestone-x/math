# The first failure of binomial divisibility: Pomerance's sharp threshold and the typical full-row problem

## Abstract

Pomerance's 2026 paper proves that \(\binom{m+k}{k}\mid\binom{2m}{m}\) for almost all \(m\), simultaneously for \(k\le\exp(0.8\sqrt{\log m})\). Its final remark states that the constant 0.8 may be replaced by any constant below \(\sqrt{\log2}\), but leaves the range above that constant unresolved. We show that the first failure of this simultaneous divisibility assertion has logarithm \(\sqrt{(\log2)\log m}+O(\log\log m)\) on a set of natural density one, giving the sharp leading constant. We prove the same sharp threshold for another, genuinely two-variable, question: for typical positive integers \(a,b\), writing \(T=a+b\), the first \(k\) for which \(\binom{T}{k}\nmid\binom{T}{a}\) has logarithm \(\sqrt{(\log2)\log T}+O(\log\log T)\). This strengthens the spirit of Erdős–Graham–Ruzsa–Straus's Problem 728 from existence of logarithmic gaps to simultaneous divisibility over a sharp subexponential range for typical macroscopic splits. Previously resolved existence claims and the central-binomial least-nondivisor work underpinning the upper bound are explicitly credited. We prove simultaneous lower bounds covering all prime powers and all smaller \(k\), and a two-variable moving-prime second moment using triangular no-carry events. No fixed-\(k\) supercritical failure, multiplicative asymptotic, or sharp second-order centering is asserted.

## 1. Statements and historical scope

Throughout \(\log\) is natural and \(\lambda=\log2\). Define the two integer thresholds
\[
 F(m)=\min\{k\ge1:\binom{m+k}{k}\nmid\binom{2m}{m}\},
 \qquad
 G(a,b)=\min\{1\le k\le T:\binom{T}{k}\nmid\binom{T}{a}\},
 \quad T=a+b.
\]
The first minimum exists: for fixed \(m\ge1\) the numerator coefficient tends to infinity with \(k\). If the second set is empty put \(G(a,b)=T+1\). In both cases the threshold definition concerns the first failure, not monotonicity of the individual divisibility assertions.

**Theorem 1 (sharp Pomerance threshold).** For some absolute constant \(C\), outside a set of ordinary natural density zero,
\[
 \left|\log F(m)-\sqrt{\lambda\log m}\right|\le C\log\log m.       \tag{1}
\]
In particular for every fixed \(c<\sqrt{\lambda}\), almost every \(m\) satisfies the simultaneous divisibility for all integers \(1\le k\le e^{c\sqrt{\log m}}\), and for every \(c>\sqrt{\lambda}\), almost every \(m\) has a failure for some such \(k\). Here and below “almost every” means proportion tending to one. On dyadic \((X,2X]\), the exceptional proportion in (1) is \(O((\log X)^{-1/2})\).

**Theorem 2 (typical full-row threshold).** For independent integers \(a,b\) uniform on \(\{1,\ldots,X\}\), with probability \(1-O((\log X)^{-1/2})\),
\[
 \left|\log G(a,b)-\sqrt{\lambda\log(a+b)}\right|
                      \le C\log\log(a+b).                        \tag{2}
\]
The same holds under the uniform law on any fixed nonempty Jordan-measurable macroscopic split region \((a/X,b/X)\in U\subset(0,\infty)^2\) of positive area, with implicit constants depending on \(U\) provided it is bounded. In particular for \(T\) uniform on \([X,2X]\cap\mathbb Z\), and \(a\) uniform on the positive splits satisfying \(\epsilon T\le a\le(1-\epsilon)T\) for any fixed \(0<\epsilon<1/2\), the same estimate holds. Consequently for a density-one collection of target integers \(T\), a proportion tending to one of their macroscopic splits have the claimed threshold. This last assertion is an ordinary natural-density statement about exceptional targets and a limiting fraction of splits, not a claim of uniformity over all splits.

The original Problem 728 [EGRS, p.91] asks for logarithmic excess \(k=a+b-n\) with \(a!b!\mid n!k!\). For \(T=a+b\) and \(n=T-k\), the condition is exactly
\[
                 \binom{T}{k}\mid\binom{T}{a}.                  \tag{3}
\]
The meaningful macroscopic version was already answered by Barreto and ChatGPT-5.2, formalized by Aristotle and written up by Sothanaphan [So], Theorem 1. Pomerance [Po], Theorem 2 (printed p.1), gives the related shifted-central assertion for all \(k\le e^{.8\sqrt{\log m}}\), for a density-one collection of \(m\). The final remark on printed p.5 explicitly records that .8 can be replaced by any number below \(\sqrt{\log2}\), and that no improvements above it are known there. Sothanaphan [So], Theorem 3 (printed pp.16–19) and Corollary 1 (p.19), also establish this full subcritical constant, with a quantitative valuation gap; the final p.20 discussion gives a heuristic, but not a proof, of failure at the single prescribed supercritical gap. We credit the entire prior subcritical result and that explicit heuristic, not claim them as new. The two-sided first-failure threshold (1), including the failure side and the \(O(\log\log m)\) localization, answers that specific sharp-constant question. Notice the exact equivalence
\[
 \binom{m+k}{k}\mid\binom{2m}{m}
 \quad\Longleftrightarrow\quad
 (m+k)!m!\mid (2m)!k!.
\]
This is the intended macroscopic version of #728 at \(n=2m,\ a=m+k,\ b=m\), not the same row as (3) with \(T=a+b\).

For the full-row formulation (3), Theorem 2 proves that for typical splits all \(k\le e^{c\sqrt{\log T}}\), for any fixed \(c<\sqrt{\lambda}\), satisfy the factorial condition simultaneously at the corresponding \(n=T-k\). In particular this includes every fixed logarithmic gap scale; for \(\epsilon T\le a,b\le (1-\epsilon)T\) and \(k=o(T)\), both \(a,b\) are between positive fixed fractions of \(n\) and less than \((1-\epsilon/2)n\) for all sufficiently large \(T\). For \(c>\sqrt{\lambda}\) it gives a failure of the simultaneous guarantee, not that every \(k\) beyond the scale fails.

The supporting central-binomial least-nondivisor theorem of Li [Li] and our earlier [LD] are distinct statistics: they concern the least positive integer not dividing a central coefficient, rather than the first other binomial coefficient not dividing it. Li proves a substantially finer central least-nondivisor logarithmic centering. We explicitly use the aligned missing-prime argument from [LD] and extend it to genuinely two-variable binomial coefficients. No first central no-carry or general least-nondivisor claim is made.

## 2. Common uniform small-prime estimate

Fix a large integer \(X\), write \(L=\log X\), \(s_*=\sqrt{\lambda L}\), and let
\[
 M=\left\lfloor e^{s_*-40\log L}\right\rfloor,\qquad H_0=M^3 .
\]
All expressions are considered only for \(X\) sufficiently large that \(M\to\infty\); \(M=e^{s_*+O(\log L)}=X^{o(1)}\). In the shifted-central model \(m\) is uniform on the \(X\) integers \(X<m\le2X\). In the full-row model \(a,b\) are independently uniform in \(\{1,\ldots,X\}\), \(T=a+b\). The law of \(T\) has point masses at most \(1/X\), and \(T\le2X\). This upper bound alone suffices for interval-power exclusions.

In the central model let \(V_p=v_p\binom{2m}{m}\) and \(W_p(k)=v_p\binom{m+k}{k}\). In the row model put \(V_p=v_p\binom{T}{a}\) and \(W_p(k)=v_p\binom{T}{k}\) for \(1\le k\le T\). Legendre's factorial formula gives
\[
 W_p(k)=\sum_{j\ge1}
 \begin{cases}
 \lfloor(m+k)/p^j\rfloor-\lfloor m/p^j\rfloor-\lfloor k/p^j\rfloor,
                 &\text{central},\\
 \lfloor T/p^j\rfloor-\lfloor(T-k)/p^j\rfloor-\lfloor k/p^j\rfloor,
                 &\text{row}.
 \end{cases}                                                    \tag{4}
\]
Each summand is either 0 or 1. If \(p^j>H_0>M\) and \(k\le M\), a nonzero summand requires a multiple of \(p^j\) in the interval \((m,m+M]\) in the central case, or \((T-M,T]\) in the row case. For row splits with \(T<M\), we may discard the \(O(M^2/X^2)\) exceptional probability.

For \(p\le2M,\ p^j>H_0\), the probability of such a multiple between the relevant endpoints is \(O(M/p^j+M/X)\): over an integer range of length \(O(X)\) there are at most \(O(X/p^j+1)\) multiples of \(p^j\), each covering at most \(M\) possible starts or right endpoints, and the point masses of \(m\) and \(T\) are bounded by \(1/X\). Only \(p^j\le 3X\) can contribute except for the excluded \(T<M\) case. For each fixed prime,
\[
 \sum_{j:\ p^j>H_0}p^{-j}\le 2/H_0.
\]
There are at most \(2M\) primes under consideration, and at most \(O(L)\) exponents for every prime in the finite range. Thus the union of all exceptional events has probability
\[
 O(M^2/H_0+M^2 L/X)=O(1/M+M^2L/X).
\]
On its complement,
\[
         W_p(k)\le J_p:=\left\lfloor\frac{\log H_0}{\log p}\right\rfloor
              \qquad(p\le2M,\ 1\le k\le M).                       \tag{5}
\]
Notice that this is a single exclusion covering every choice of the short parameter \(k\), rather than a union of estimates for individual \(k\).

We now bound the probability that any \(p\le 2M\) has \(V_p<J_p\). Set \(D_p=\lfloor L/\log p\rfloor\), so \(p^{D_p}\le X\) and \(D_p\gg\sqrt L\) in the range. Kummer's theorem identifies \(V_p\) as the number of carries in adding \(m+m\) (central) or \(a+b\) (row) in base \(p\). In the central model each digit at least \(\lceil p/2\rceil\) forces a carry, regardless of incoming carry. Under uniform residues modulo \(p^{D_p}\) the indicators are independent Bernoulli variables with probability \(q_p=\lfloor p/2\rfloor/p\). In the row model each digit pair \((u,v)\in\{0,\ldots,p-1\}^2\) with \(u+v\ge p\) similarly forces a carry; these indicators are independent under the product of uniform residues, with probability \(q_p=(p-1)/(2p)\).

In either model \(q_p\in[1/4,1/2]\), and for \(p>L^2\) we have \(q_p=1/2+O(L^{-2})\) uniformly. In the central case a specified residue occurs at most twice its uniform probability on the integer interval of length \(X\); in the row case the product law is bounded by four times the uniform-residue product law for every residue pair. This follows by counting full periods and at most one partial period in each coordinate. Thus
\[
 \Pr(V_p<J_p)
 \le 4(1-q_p)^{D_p}\sum_{i=0}^{J_p}\binom{D_p}{i}.               \tag{6}
\]
We use the slightly larger upper summation to avoid any endpoint issue. Uniformly \(J_p/D_p=O(L^{-1/2})\); indeed \(\log H_0=3\log M=O(\sqrt L)\), and \(D_p\ge (L-\log p)/\log p\). The binomial entropy estimate \(\sum_{i\le J}\binom Di\le (D+1)(eD/J)^J\) for \(1\le J\le D/2\) shows that the second factor has logarithm \(o(D_p)\) uniformly.

For \(p\le L^2\), \(D_p\gg L/\log L\) and \(q_p\ge1/4\), so summing (6) gives \(e^{-\Omega(L/\log L)}\). For \(L^2<p\le\sqrt{2M}\), \(D_p\ge2L/\log(2M)-1\), giving total at most
\[
 \exp\{\tfrac12\log(2M)-(\lambda-o(1))\,2L/\log(2M)\}
                  =e^{-\Omega(\sqrt L)}.
\]
For \(\sqrt{2M}<p\le2M\), \(J_p\le6\) since \(\log p>\tfrac12\log(2M)\) and \(\log H_0=3\log M\). The binomial sum is \(O((D_p+1)^6)=O(L^6)\). Also \((1-q_p)^{D_p}\ll e^{-\lambda L/\log(2M)}\), since \(D_p/p=o(1)\) in this range and \(D_p\ge L/\log(2M)-1\). Summing gives \(O(L^6\exp(s-\lambda L/s))\), \(s=\log(2M)=s_*-40\log L+O(1)\). The exact identity
\[
 s-\lambda L/s=-80\log L+O(1+(\log L)^2/\sqrt L)                 \tag{7}
\]
follows by expanding \(s^2-s_*^2\) and dividing by \(s\). This last contribution is \(O(L^{-73})\), with a harmless weakening of the power. Equations (5)–(7) show that, except on a set of probability \(O(L^{-70})+O(1/M+M^2L/X)\), simultaneously
\[
                        W_p(k)\le V_p
                \qquad(p\le2M,\ 1\le k\le M).                   \tag{8}
\]
All prime powers involved in these valuations are retained. In particular the lower bound does not merely ask that every small prime divide the target coefficient.

## 3. Central model: all larger primes and the upper threshold

### 3.1. Deterministic large-prime transfer

The following large-prime observation is already in Pomerance [Po], proof of Theorems 1 and 2. We state it explicitly because the distinction between \(m+k\) and \(2m\) matters. For \(p>2M\), \(k\le M\), \(p\nmid k!\) and
\[
 W_p(k)=v_p((m+1)\cdots(m+k)).
\]
There is at most one multiple of \(p\) in the short interval. If one is \(m+i\), \(1\le i\le k\), let \(e=v_p(m+i)\). The residue of \(m\) modulo \(p^j\) for every \(1\le j\le e\) equals \(p^j-i\) since \(0<i<p\). Because \(i<p/2\), that residue is at least \(p^j/2\). Accordingly each of these \(e\) terms of the Legendre/Kummer expression
\[
 V_p=\sum_{j\ge1}1_{\{\{m/p^j\}\ge1/2\}}
\]
is 1. Hence \(V_p\ge e=W_p(k)\); if no multiple occurs, \(W_p(k)=0\). This comparison is deterministic and needs no cutoff on large primes or their powers. Together with (8) it proves \(F(m)>M\) except with probability \(O(L^{-70})+O(1/M+M^2L/X)\).

### 3.2. Upper threshold from the existing central missing-prime theorem

We now use a precise intermediate result already established and independently audited in [LD, Sections 3–6]. We give its form to make the transfer transparent. Put \(s_+=s_*+20\log L\), choose \(D\) nearest to \(L/s_+-1/2\), \(s=L/(D+1/2)\), \(P=e^s\), and consider primes
\[
             \mathcal P=\{p:P\le p\le P(1+1/D)\}.
\]
Then \(s=s_++O(1)\), \(D\asymp\sqrt L\), \(p^D\le eXP^{-1/2}\) and \(p^{D+1}>4X\). If \(Z\) counts the primes of this band not dividing \(\binom{2m}{m}\), and \(\mu=2^{-D}\), the earlier proof gives
\[
 \mathbb E Z\sim|\mathcal P|\mu,\qquad
 |\mathcal P|\mu\asymp L^{39},\qquad
 \operatorname{Var}(Z)/(\mathbb E Z)^2=O(L^{-1/2}).              \tag{9}
\]
The proof of (9) uses the exact no-carry digit count, a nonnegative Fourier majorant of the half-interval, and two-prime resonance exceptional sets; this is the previously established missing-prime estimate, not a new claim here. Equations (6)–(20) in [LD] are the precise dependency.

Exclude among these missing primes any for which \(m\bmod p=0\). Given a full no-carry period modulo \(p^D\), the allowed digits are \(0,\ldots,(p-1)/2\), and imposing the first digit zero removes the fraction \(2/(p+1)\). Relative partial-period counting therefore bounds the expectation of the number of excluded primes by \(O(\mathbb E Z/P)\). By Markov and Chebyshev applied to (9), with probability \(1-O(L^{-1/2})\) there is a missing prime \(p\in\mathcal P\) with \(r=m\bmod p\ge1\). Choose \(k=p-r\). Then \(1\le k<p\), \(p\mid m+k\), and \(p\nmid k!\), so \(p\mid\binom{m+k}{k}\) although \(p\nmid\binom{2m}{m}\). In particular
\[
 F(m)\le k<p\le \exp(s_*+20\log L+O(1)).
\]
With the lower bound of §3.1 this proves (1) on dyadic intervals and hence in ordinary density. Specifically, summing exceptional dyadic counts above \(\sqrt Y\) gives \(O(Y/\sqrt{\log Y})\), and smaller integers contribute \(O(\sqrt Y)\). Replacing \(\log X\) by \(\log m\) changes the square-root center by \(O(1/\sqrt L)\); constants absorb this change and the rounding of \(M\). This proves the full leading-constant sharpness in Pomerance's final remark, and slightly more. It does not claim optimality of the \(O(\log\log m)\) error.

## 4. Random row: all larger primes

For the full-row model it remains to handle \(p>2M\) after (8). We can in fact use \(p>M\) in the following calculation. Kummer/Legendre for subtracting \(k\) from \(T\) gives
\[
 W_p(k)=\sum_{j\ge1}1_{\{T\bmod p^j < k\bmod p^j\}} .
\]
For \(k\le M<p\), each \(k\bmod p^j=k\). Thus if \(W_p(k)\ge2\) then \(T\bmod p^2<k\le M\): if a level \(j\ge2\) occurs, reduction modulo \(p^2\) proves this condition, and \(p^2\le T\) since \(T\ge k\). The probability that any \(p>M\) can give such a condition is bounded by
\[
 O\left(M\sum_{p>M}p^{-2}+\frac{M\sqrt{2X}}{X}\right)
                 =O(1/\log M+M/\sqrt X).                       \tag{10}
\]
Indeed \(T\) has point masses at most \(1/X\) and lies in \([2,2X]\). There are at most \(O(X/p^2+1)\) relevant multiples, hence at most \(O(M(X/p^2+1))\) values of \(T\). Here the possible \(p^2\le T\) restricts \(p\le\sqrt{2X}\). The bound \(\sum_{p>M}p^{-2}\ll1/(M\log M)\) follows by summing dyadic prime counts using the standard Chebyshev upper bound \(\pi(t)\ll t/\log t\). A harmless exclusion of \(T<M\) was made earlier.

Outside (10), failure for any of these primes requires \(W_p(k)=1,\ V_p=0\). Necessarily \(T\bmod p<k\le M\). Under \(V_p=0\) there is no carry when adding \(a+b\); the first digits must satisfy
\[
                  (a\bmod p)+(b\bmod p)=T\bmod p<M.
\]
For \(p>M\) there are exactly \(M(M+1)/2\) such ordered pairs of digits. On each subsequent fully retained digit level, no carry permits precisely \(p(p+1)/2\) of the \(p^2\) pairs. Let \(D=\max(1,\lfloor L/\log p\rfloor)\) and note that \(p^D\le X\) except for the possible \(D=1,\ X<p\le2X\). For all \(p\le2X\) the actual residue-pair probability on the box is at most \(9\) times its uniform probability (each residue has relative weight at most \(1+p^D/X\le3\)). Therefore
\[
 \Pr\{\exists k\le M:W_p(k)=1,\ V_p=0\}
 \le 9\frac{M(M+1)}{2p^2}
                \left(\frac{p+1}{2p}\right)^{D-1}
 \ll \frac{M^2}{p^2}e^{-\lambda L/\log p}.                      \tag{11}
\]
Here \(D-1\ge L/\log p-2\) and \(D/p=o(1)\) uniformly for \(p>M\), since \(M\) grows exponentially in \(\sqrt L\).

Sum (11) over all primes \(M<p\le2X\). It suffices to sum over all integers in dyadic ranges \([P,2P]\), starting at \(P=M\) and stopping after \(O(L)\) ranges. Each range contributes at most a constant times
\[
 M^2 P^{-1} e^{-\lambda L/\log(2P)}
 =2 M^2\exp\{-u-\lambda L/u\},\qquad u=\log(2P)>0.
\]
By \(u+\lambda L/u\ge 2s_*\), the total is \(O(L M^2 e^{-2s_*})=O(L^{-79})\). Combining this with (8),(10) proves
\[
                  \Pr\{G(a,b)\le M\}=O(L^{-1/2}).              \tag{12}
\]
This argument is uniform over every \(k\le M\). The extra factor \(M/p\) in (11) compared with a single first-digit test is essential: both independently chosen digits must sum to less than \(M\), on the event of zero carries.

## 5. Random row: aligned prime band and two-dimensional second moment

Write now \(s_+=s_*+40\log L\) and \(M_+=\lfloor e^{s_+}\rfloor\). Choose
\[
 D=\left\lceil\frac{L}{s_+-2}-\frac12\right\rceil,\qquad
 s=\frac{L}{D+1/2},\quad P=e^s,\qquad
 \mathcal P=\{p\text{ prime}:P\le p\le P(1+1/D)\}.
\]
Thus \(s=s_++O(1)\) and \(s\le s_+-2\), so all primes in the band are smaller than \(M_+\) for sufficiently large \(X\). As in [LD],
\[
 D\asymp\sqrt L,\quad
 p^D\le eXP^{-1/2},\quad p^{D+1}\ge XP^{1/2}>4X,\quad
 p^j/q^j\in[e^{-1},e]\quad(1\le j\le D,\ p,q\in\mathcal P).       \tag{13}
\]
The prime number theorem with classical de la Vallée Poussin error implies \(N=|\mathcal P|\sim P/(D\log P)\asymp P/L\). The interval has length \(P/D\), and the classical error \(O(Pe^{-c\sqrt{\log P}})\) is \(o(P/L)\); no polynomially short prime interval theorem is needed.

For \(p\in\mathcal P\) let \(E_p=\{v_p\binom{T}{a}=0\}\), and \(E'_p=E_p\cap\{T\bmod p\le p-2\}\). Because \(p^{D+1}>4X\), the top unrestricted digits cannot cause a carry after the first \(D\) levels when those are carry-free: their total is at most \(2X/p^D<p\). Equivalently the indicators above level \(D\) in Legendre's formula are zero since \(T\le2X<p^{D+1}\). Thus
\[
 E_p=\bigcap_{j=1}^{D}
       \{\{a/p^j\}+\{b/p^j\}<1\}.                             \tag{14}
\]
Equivalently each of the first \(D\) digit pairs has sum at most \(p-1\), as follows either from the absence of incoming carries at every such step or by summing the digit pairs in each prefix. On the entire residue square modulo \(p^D\), its exact fraction is
\[
 \mu_p=\big((p+1)/(2p)\big)^D=\mu(1+O(D/P)),\qquad\mu=2^{-D}.
\]
Imposing the additional condition for \(E'_p\) excludes the \(p\) pairs of first digits of sum exactly \(p-1\). Its exact fraction within the no-carry set is \(2/(p+1)\). Counting complete period squares in \([1,X]^2\), and bounding each incomplete rectangle's number of favorable points by the count on one complete square, gives relative error \(O(p^D/X)\). More explicitly if \(u=\lfloor X/p^D\rfloor\), the total favorable count lies between \(u^2\) and \((u+1)^2\) times the count in one full square; dividing by \(X^2\) proves the bound. Hence uniformly
\[
 \Pr(E_p)=\mu(1+O(D/P+P^{-1/2})),\quad
 \Pr(E'_p)=\mu(1+O(D/P+P^{-1/2})).                             \tag{15}
\]
Since \(\log(P\mu)=s-\lambda L/s+\lambda/2=80\log L+O(1)\), the expected number \(N\mu\asymp L^{79}\) diverges.

We must control pair correlations in the two free arithmetic variables. We adapt the scalar Fourier method of [LD, §§4–6], with explicit new triangular symbol; no independence among primes is presumed.

### 5.1. A nonnegative two-dimensional majorant

On \((\mathbb R/\mathbb Z)^2\), using coordinates \(u,v\in[0,1)\), let \(A=\{u+v<1\}\). Its area is \(1/2\). Set \(H=\lfloor L^3\rfloor\), \(\Delta=L^{-1}\), and take the product Fejér kernel \(K_H\otimes K_H\), each coordinate kernel having integral one, nonnegative, frequencies in \([-H,H]\), and mass \(O((H\Delta)^{-1})=O(L^{-2})\) outside circular distance \(\Delta\) from zero. By the union bound its mass \(r\) outside the max-distance \(\Delta\) square on the torus is \(O(L^{-2})\). Let \(A_\Delta\) be the closed max-distance \(\Delta\) neighborhood of \(A\) in the torus. Its area differs from \(1/2\) by \(O(\Delta)\): in the fundamental square its added part is contained in strips of width \(O(\Delta)\) about the coordinate seams and the straight line \(u+v=1\). Define
\[
 M_A(u,v)=\frac{(1_{A_\Delta}*(K_H\otimes K_H))(u,v)}{1-r}
           =\sum_{|h_1|,|h_2|\le H} b_{\boldsymbol h}
                  e^{2\pi i(h_1u+h_2v)} .
\]
It is nonnegative and majorizes \(1_A\) pointwise, since when \((u,v)\in A\), every kernel shift within the max-distance \(\Delta\) remains in \(A_\Delta\). Its constant term and coefficient bounds are
\[
 b_0=1/2+O(L^{-1}),\quad |b_{\boldsymbol h}|\le b_0,\quad
 \sum_{\boldsymbol h}|b_{\boldsymbol h}|\le(2H+1)^2 b_0,
 \quad b_0^{2D}=\mu^2(1+O(L^{-1/2})).                          \tag{16}
\]
Nonnegativity justifies the Fourier coefficient bound and multiplying the majorants.

### 5.2. Exceptional prime pairs

Put \(W=L^5\). For distinct \(p,q\in\mathcal P\), call the pair lower-bad if for some \(j<D\) and integers \(h,l\in[-H,H]\) not both zero,
\[
       |h/p^j+l/q^j|<(W/P)/\max(p^j,q^j).                      \tag{17}
\]
Call it top-bad if the same condition at \(j=D\) holds with \(P^{-1/6}\) replacing \(W/P\). These are the exact same scalar exceptional conditions as in [LD]. They control either coordinate of a vector Fourier frequency.

For completeness fix \(p,j\). For any threshold \(t\in(0,1)\) in place of \(W/P\), a violating pair must have \(hl\ne0\) with opposite signs, and satisfies \(|h(q/p)^j+l|<t\). On the real \(q\)-band of (13) its monotone derivative has absolute value at least \(1/(e^2P)\), because \(j|h|\ge1\), \((q/p)^j\ge e^{-1}\), \(q\le2P\). Hence the violating \(q\)'s lie in an interval of length \(O(Pt)\), containing \(O(Pt+1)\) integers. Union bounding over at most \((2H+1)^2\) pairs of indices and at most \(D\) levels, then dividing by \(N\asymp P/L\), bounds the fractions of ordered pairs by
\[
          f_{\rm low}=O(L^{14}/P),\qquad
          f_{\rm top}=O(L^8 P^{-1/6}).                          \tag{18}
\]
The intentionally rounded-up powers of \(L\) suffice. We use \(f_{\rm low}/\mu=o(1)\) with polynomial margin since \(P\mu\asymp L^{80}\), and \(f_{\rm top}=o(1)\).

### 5.3. Good-pair upper bound

For a pair that is neither lower-bad nor top-bad, (14) and (16) give
\[
 \Pr(E_p\cap E_q)\le \frac1{X^2}\sum_{a,b=1}^X
 \prod_{j=1}^D M_A(a/p^j,b/p^j)M_A(a/q^j,b/q^j).                \tag{19}
\]
In its finite Fourier expansion the fully constant term is \(b_0^{2D}\). In each other term let \(j\) be the smallest exponent at which any vector index is nonzero. At this level, in at least one of the two coordinates the pair \((h,l)\) is not both zero. The scalar nonexceptional condition for that coordinate gives absolute frequency at least \((W/P)/T_j\) if \(j<D\), or \(P^{-1/6}/T_D\) if \(j=D\), where \(T_j=\max(p^j,q^j)\). The later frequencies of that same coordinate have total absolute magnitude at most \(2eH/((P-1)T_j)\), less than half the lower bound for \(j<D\). There are no later frequencies in the top case. The total frequency in the chosen coordinate thus has absolute value at least \(W/(2PT_j)\) or \(P^{-1/6}/T_D\) respectively, and less than \(1/2\) because \(\sum_{r\ge1}2H/P^r<1/2\). On that coordinate the average of the complex exponential over \(1,\ldots,X\) has absolute value at most a universal constant divided by \(X\) times the absolute frequency, by the geometric-sum formula. In the other coordinate simply use a bound of one for its average. This is the key two-dimensional step: the scalar separation suffices since at least one coordinate is active at the first nonconstant level.

Grouping the absolute Fourier errors by the smallest active level \(j\), the earlier inactive levels each contribute the two constant factors \(b_0^2\). By (16), after dividing by \(b_0^{2D}\) the total relative error is at most
\[
 C_1\left[\sum_{j=1}^{D-1}
    (2H+1)^{4(D-j+1)}\,\frac{P T_j}{W X}
     +(2H+1)^4\,\frac{P^{1/6}T_D}{X}\right].                    \tag{20}
\]
Here each vector Fourier series has at most \((2H+1)^2\) coefficients, so two series per level contribute at most \((2H+1)^4\) in the normalized absolute sum. This is the difference from the one-dimensional product in [LD]. From (13), \(T_j\le e X P^{-1/2-(D-j)}\). The first sum is at most \(O(H^8 P^{-1/2}/W)\), by summing a geometric bound with ratio \((2H+1)^4/P=o(1)\) as \(D-j\) increases from one. The second is \(O(H^4 P^{-1/3})\). Both tend to zero exponentially in \(\sqrt L\) up to polynomial factors. By (16) this proves
\[
             \Pr(E_p\cap E_q)\le\mu^2(1+O(L^{-1/2})).          \tag{21}
\]
The argument chooses an active coordinate separately for each Fourier term, which is legitimate because the expectation of each exponential factors under the independent box law.

For top-bad but not lower-bad pairs, omit the two top majorants/conditions from (19); the remaining nonnegative majorants still bound the joint indicator. Repeating the argument with \(D-1\) levels and only the lower threshold gives relative error \(o(1)\) and all-constant term \(b_0^{2(D-1)}\). Thus the joint probability is at most \(5\mu^2\) for large \(X\). For lower-bad pairs use the single-event bound \(\Pr(E_p\cap E_q)\le 2\mu\) from (15). These pair estimates also bound \(\Pr(E'_p\cap E'_q)\), since \(E'_p\subseteq E_p\).

### 5.4. Second moment and a first failure

Set \(Z'=\sum_{p\in\mathcal P}1_{E'_p}\). By (15) its mean is \(N\mu(1+O(D/P+P^{-1/2}))\). The diagonal and three pair types above give
\[
 \frac{\mathbb E(Z'^2)}{(N\mu)^2}
 \le 1+O(L^{-1/2})+O((N\mu)^{-1})+O(f_{\rm top})
                  +O(f_{\rm low}/\mu).
\]
Using (18) and \(P\mu\asymp L^{80}\), we obtain
\(\operatorname{Var}(Z')/(\mathbb E Z')^2=O(L^{-1/2})\).
Chebyshev gives \(\Pr(Z'=0)=O(L^{-1/2})\).

On the complementary event choose \(p\in\mathcal P\) satisfying \(E'_p\) and write \(r=T\bmod p\). Then \(0\le r\le p-2\), and \(k=r+1\) is between 1 and \(p-1\le M_+\). Except on the \(O(M_+^2/X^2)\) event \(T<M_+\) we have \(k\le T\). The first Legendre level in \(v_p\binom T k\) is 1 since \(T\bmod p=r<k<p\); hence \(\binom T k\) is divisible by \(p\), whereas \(\binom T a\) is not. Therefore
\[
                       \Pr(G(a,b)>M_+)=O(L^{-1/2}).             \tag{22}
\]
The strict exclusion \(r=p-1\) is important: if \(k=p\) the first-level argument would be incorrect. The negligible removal of that first-digit boundary was already included in (15).

Equations (12) and (22) give the asserted threshold about \(s_*=\sqrt{\lambda\log X}\) with error \(40\log L+O(1)\). Except on an additional \(O(L^{-2})\) event, \(X/L\le T\le2X\); indeed \(T<X/L\) requires both \(a,b<X/L\). Thus \(\log T=L+O(\log L)\), changing the center by \(O(\log L/\sqrt L)\) and leaving \(\log\log T=\log L+o(1)\). This proves (2).

## 6. Macroscopic transfer and the target-quenched consequence

All exceptional events in the full-row model have count \(O(X^2/\sqrt{\log X})\) in the square \(\{1,\ldots,X\}^2\). The bound also applies to any square of this form with size \(\lfloor K X\rfloor\) for fixed \(K>0\), with the threshold expressed in terms of \(T=a+b\) as in (2). A bounded Jordan region \(U\subset(0,\infty)^2\) of positive area has \((|U|+o(1))X^2\) integer pairs in its rescaling, by the ordinary Riemann integral lattice-count argument, and lies inside some such larger square. Thus the exceptional proportion still tends to zero at rate \(O_U(1/\sqrt{\log X})\).

For uniform target \(T\in[X,2X]\) and conditioned split \(a\in[\epsilon T,(1-\epsilon)T]\cap\mathbb Z\), each allowed pair has mass \(O_\epsilon(X^{-2})\). The pairs all belong to \([1,2X]^2\), so the same exception bound and hence (2) hold under this law, independently of the target-dependent sampling probabilities. Let \(e_T\) be the fraction of those splits where (2) fails. Averaging over \(T\in[X,2X]\) gives \(X^{-1}\sum e_T=O_\epsilon((\log X)^{-1/2})\). Markov implies that all but \(O_\epsilon(X(\log X)^{-1/4})\) target integers satisfy \(e_T\le(\log X)^{-1/4}\). Summing dyadic exceptions above \(\sqrt Y\) and treating the initial segment trivially yields a density-one set of target integers on which the exceptional split fraction tends to zero. This gives the precise typical-target assertion in Theorem 2.

## 7. Exact sources and attribution

[EGRS] P. Erdős, R. L. Graham, I. Z. Ruzsa and E. G. Straus, *On the prime factors of the central binomial coefficient*, Math. Comp. 29 (1975), 83–92. Actual author archive PDF https://www.renyi.hu/~p_erdos/1975-27.pdf ; historical problem on printed p.91. Problem 728 is catalogued at https://www.erdosproblems.com/728 and the accepted Barreto–Sothanaphan and Pomerance source accounts at https://erdosproblems.ai/wiki/problems/factorials_binomials/E0728 . Prior no-carry and moving-prime digit correlation methods for central coefficients are credited.

[So] Nat Sothanaphan, *Resolution of Erdős Problem #728: a writeup of Aristotle's Lean proof*, arXiv:2601.07421v4, https://arxiv.org/pdf/2601.07421v4 . Theorem 1 gives the original logarithmic-gap existence theorem in its meaningful macroscopic formulation, and Theorem 3 / Corollary 1 (printed pp.16–19) establish the exact subcritical density-one constant; the final p.20 heuristic explicitly leaves the failure side open. It credits Barreto, ChatGPT-5.2 and Aristotle. No claim to first answer the existence question of #728 is made.

[Po] Carl Pomerance, *Remarks on the middle binomial coefficient*, INTEGERS 26 (2026), A47, received 15 January, accepted 23 March, published 3 April, DOI 10.5281/zenodo.19403814. Actual journal PDF https://math.colgate.edu/~integers/aa47/aa47.pdf ; Theorem 2 printed p.1, Lemmas 4–5 and proof pp.4–5, explicit sharp-constant remark printed p.5. The lower result with every fixed \(c<\sqrt{\log2}\) is already recorded there; we only claim the sharp first-failure two-sided logarithmic scale, including above-threshold failure, and the distinct two-variable threshold. The deterministic argument for \(p>2k\) in his Theorem 2 proof uses the earlier argument for Theorem 1; our §3.1 is credited accordingly.

[Li] Eric Li, *A Resolution of Erdős Problem 731 under Dyadic Regularity*, arXiv:2606.29062, https://arxiv.org/pdf/2606.29062 . The finer central least-nondivisor normal order and mesoscopic estimates are acknowledged. This is not a claim to improve his second-order central least-nondivisor theorem.

[LD] B. Stone, *Large deviations for the least nondivisor of the central binomial coefficient*, 2 January 2027, actual immutable manuscript
https://github.com/blakestone-x/math/blob/d37037c645417154a4ea41520e9175241e19604b/Number-Theory/ErdosGrahamRuzsaStraus-Li-CentralBinomialLeastNondivisor-FullLogarithmicScaleLargeDeviations-731-20270102/proof.md .
In particular sections 3–6, equations (6)–(20) prove the aligned-band central missing-prime second moment, precisely the imported estimate (9); §7 gives fixed-constant large deviations. This antecedent is fully credited. The first-failure application and the triangular two-dimensional Fourier argument are distinct from that proof.

The present central threshold proof does not depend on new or unproved prime estimates; the classical PNT error, Chebyshev prime-count upper bound, Kummer/Legendre and elementary Fourier majorants suffice. The random-row theorem likewise does not rely on any unpublished two-dimensional equidistribution theorem. The #728 original existence problem was already solved; this paper sharpens the simultaneous typical divisibility range substantially. Current targeted web searches on 2 January 2027 for Pomerance threshold sharpness, #728 random row and binomial first-failure returned the source theorem and its older related literature, no matching two-sided result. Fresh WRS 14,045 and AIRR 5,332 title/abstract search for binomial divisibility, least nondivisor and #728 yielded three unrelated WRS congruence/divisibility records and no matching AIRR. The Director's fresh repository tree search for #728 and binomial-divisibility phase aliases was clear except an unrelated timestamp. This is a scoped prior-art check, not universal priority assurance.

## 8. Verification status

All arguments are stated quantitatively with exact half-open integer and digit conditions. The central missing-prime estimate (9) is imported from the previous independently audited immutable proof rather than reasserted as new. Every new pair correlation step in the two-variable model is written in full. The Director independently cold-audited the complete 33,171-byte mathematical draft, checking all common prime-power and digit cutoffs, large-prime comparisons, central missing-prime transfer, and new triangular two-dimensional Fourier pair estimates, with exact source verification. The combinatorics and discovery lanes independently cold-audited the full 33,171-byte mathematical version and passed all arguments, including the uniform valuation cutoff, large-prime comparison, aligned triangular Fourier majorant, scalar resonance/active-coordinate estimates and quenched-target transfer. No mathematical changes after all three audits. Frozen for release. Editorial prior credit added for actual Sothanaphan v4 Theorem 3, Corollary 1 and its precise final heuristic; mathematical statements unchanged.
