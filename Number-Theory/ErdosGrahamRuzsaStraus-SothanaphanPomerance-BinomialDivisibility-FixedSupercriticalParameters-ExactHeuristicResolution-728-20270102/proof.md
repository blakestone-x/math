# Prescribed supercritical gaps fail: the exact upper counterpart of Sothanaphan–Pomerance binomial divisibility

## Abstract

Sothanaphan's 2026 write-up of the solution to Erdős Problem 728 proves simultaneous shifted-central binomial divisibility below the constant \(\sqrt{\log2}\) on the \(\sqrt{\log m}\) logarithmic scale. The final appendix explicitly proposes, but does not prove, the stronger opposite assertion that the prescribed gap \(k=\lfloor e^{c\sqrt{\log m}}\rfloor\) should fail for almost all \(m\) when \(c>\sqrt{\log2}\). We prove this precise assertion, not just the existence of some failed gap below that scale. The same holds for typical pairs of positive integers \(a,b\) for the prescribed binomial coefficient \(\binom{a+b}{k}\), where \(k=\lfloor e^{c\sqrt{\log(a+b)}}\rfloor\). In fact for any dyadic scale, with high probability one prime obstructs every \(k\) in a whole fixed relative-width interval of supercritical parameters. The proof is a refinement of the aligned prime-band and nonnegative Fourier-majorant method in our first-failure companion: we keep the original prescribed short argument and impose its necessary first-digit inequality by a prime-dependent interval or triangle, while choosing an aligned prime band that avoids both endpoints of the moving digit depth. The result also gives failure at a prescribed gap just \(O(\log\log m)\) above the logarithmic threshold. Earlier existence and subcritical claims, and the exact stated heuristic, are fully credited.

## 1. Statement and exact prior

Let \(\lambda=\log2\). For positive integers \(m\) and \(a,b\), \(T=a+b\), define the assertions
\[
 C(m,k):\ \binom{m+k}{k}\mid\binom{2m}{m},\qquad
 R(a,b,k):\ \binom{T}{k}\mid\binom{T}{a},\quad 1\le k\le T .
\]
They are distinct assertions, related respectively to the equal-midpoint and general macroscopic formulations of the factorial divisibility in Erdős Problem 728.

**Theorem.** For every fixed \(c>\sqrt{\lambda}\), on a set of positive integers \(m\) of natural density one,
\[
 \binom{m+\lfloor e^{c\sqrt{\log m}}\rfloor}
             {\lfloor e^{c\sqrt{\log m}}\rfloor}
                    \nmid\binom{2m}{m}.                         \tag{1}
\]
For independent uniform positive integers \(a,b\in[1,X]\), the following has probability tending to one:
\[
 \binom{a+b}{\lfloor e^{c\sqrt{\log(a+b)}}\rfloor}
                    \nmid\binom{a+b}{a}.                        \tag{2}
\]
The same holds under every fixed bounded macroscopic split ensemble of positive-area Jordan shape, and for almost every macroscopic target a proportion tending to one of splits satisfies (2), in the precise sense of the first-failure companion's Markov and dyadic transfer.

More quantitatively, either conclusion holds with exceptional proportion \(O_c((\log X)^{-1/2})\) on its box or dyadic scale, and may replace the particular prescribed gap by **every** integer \(k\) in a common interval \([K,\lfloor1.1K\rfloor]\), where
\[
            K=\exp(c\sqrt{\log X}+O(1))
\]
is any fixed dyad-constant integer of that size. For central input \(m\in(X,2X]\), and likewise \(T\) in any fixed macroscopic range, the moving prescribed value in (1) or (2) lies within such an interval for large \(X\). For the full unrestricted square \([1,X]^2\), first discard the probability \(O((\log X)^{-2})\) of \(T<X/\log X\); the remaining \(T\)'s give the same relative interval, by choosing the lower endpoint using \(X/\log X\).

There is also a near-threshold version: one can take
\[
 \log K=\sqrt{\lambda\log X}+40\log\log X+O(1)                  \tag{3}
\]
instead of \(c\sqrt{\log X}+O(1)\), with the same exceptional estimate \(O((\log X)^{-1/2})\). In particular a moving prescribed gap of this size with \(X=m\) or \(X=T\) also fails almost always. Constants are not optimized. The theorem concerns an interval of prescribed values, not every larger gap without any upper restriction.

In Nat Sothanaphan, *Resolution of Erdős Problem #728: a writeup of Aristotle's Lean proof*, arXiv:2601.07421v4, actual PDF pp.16–20, Theorem 3 and Corollary 1 give simultaneous density-one divisibility for all \(k\le\exp(c\sqrt{\log m})\) whenever \(c<\sqrt{\log2}\). The final discussion p.19 explicitly says that Corollary 1 is plausibly optimal but the authors are unable to prove it, and p.20 proposes a heuristic for the **fixed prescribed** value \(k=\lfloor e^{c\sqrt{\log m}}\rfloor\) when \(c>\sqrt{\log2}\), taking primes slightly above \(k\) and requiring the least significant digit of \(m\) in the upper part of the no-carry half. Carl Pomerance, *Remarks on the middle binomial coefficient*, INTEGERS 26 (2026), A47, Theorem 2 and final Remark printed pp.1,5, records the same subcritical constant and explicitly leaves larger constants unknown. These are the exact prior results and stated question. The initial existence version of #728 was already proved by Barreto–ChatGPT-5.2 and formalized by Aristotle. We claim a rigorous conclusion for the precise previously heuristic opposite assertion, not first resolution of #728 or first lower side.

The companion [F] proves that the first \(k\) failing each assertion has logarithm \(\sqrt{\lambda\log m}\) or \(\sqrt{\lambda\log T}\) up to \(O(\log\log m)\) or \(O(\log\log T)\) typically. That fact alone cannot imply (1) or (2), because failing at one smaller \(k\) need not imply failure at the prescribed \(k\). The present proof imposes a new first-digit condition to retain the prescribed parameter.

## 2. A prime band with a flexible aligned digit depth

Write \(L=\log X\), \(K\) a positive integer satisfying either (3) or \(\log K=c\sqrt L+O(1)\) with \(c>\sqrt\lambda\). In the moving full-row case the lower endpoint \(K=\lfloor e^{c\sqrt{\log(X/\log X)}}\rfloor\) also satisfies the latter, since changing \(\log X\) by \(-\log\log X\) changes the logarithm of \(K\) by \(o(1)\). The same holds for the version of (3) with \(X/\log X\) inserted. Let \(c_0\) be the limiting value of \(\log K/\sqrt L\), so \(c_0=c\) or \(\sqrt\lambda\).

We can find absolute-for-fixed-\(c_0\) constants \(\gamma>0\), \(D\asymp_{c_0}\sqrt L\), and \(P=e^s\) with
\[
 \begin{gathered}
 [P,P(1+1/D)]\subset [1.2K,1.5K],\qquad s=\log K+O(1),\\
 p^D\le X P^{-\gamma},\qquad p^{D+1}\ge X P^\gamma>4X,\qquad
 p^j/q^j\in[e^{-1},e]\quad (1\le j\le D)                         \tag{4}
 \end{gathered}
\]
for all \(p,q\) in the band. This exact alignment avoids an issue with rounding \(L/\log P\) when \(P\) must be in a specified fixed-ratio interval above \(K\).

Indeed consider \(s\in[\log(1.25K),\log(1.45K)]\) and the continuous strictly decreasing function \(u(s)=L/s\). Its image has length tending to \(d_0=\log(1.45/1.25)/c_0^2>0\). Choose \(0<\gamma<\min(1/20,d_0/20)\). For large \(X\) that image length exceeds \(10\gamma\); hence it is not contained in the union of the disjoint intervals of radius \(2\gamma\) about the integers (each of length \(4\gamma\)). There is an \(s\) in the prescribed range for which \(\operatorname{dist}(u(s),\mathbb Z)\ge2\gamma\). With \(D=\lfloor u(s)\rfloor\), we have \(D+2\gamma\le L/s\le D+1-2\gamma\). Therefore \(P^D\le XP^{-2\gamma}\) and \(P^{D+1}\ge XP^{2\gamma}\). For \(p\le P(1+1/D)\), \(p^D\le eP^D\le XP^{-\gamma}\) for large \(X\). The lower bound for \(p^{D+1}\) follows from \(p\ge P\). The ratio condition follows from \((1+1/D)^D\le e\), and the fixed slack between 1.45 and 1.5 absorbs the short band's relative width. This proves (4).

Let \(\mathcal P\) be the primes in this band and \(N=|\mathcal P|\). The classical PNT with its de la Vallée Poussin error yields \(N\sim P/(D\log P)\asymp_{c_0} P/L\), as in [F]. Put \(\mu=2^{-D}\). Because \(D=L/s+O(1)\), 
\[
 \log(P\mu)=s-\lambda L/s+O(1).
\]
If \(c_0=c>\sqrt{\lambda}\), this is \((c-\lambda/c)\sqrt L+O(1)\). If (3) holds, it is \(80\log L+O(1+(\log L)^2/\sqrt L)\), so \(P\mu\asymp L^{80}\). In both cases the surplus \(P\mu\) exceeds every fixed low-degree polynomial needed below; \(N\mu\to\infty\).

## 3. The prime-dependent first digit

For central \(m\in(X,2X]\), let \(A_p\) be the event that \(p\) does not divide \(\binom{2m}{m}\) and
\[
                 p-K\le m\bmod p\le(p-1)/2.                    \tag{5}
\]
All \(p\in\mathcal P\) are odd for large \(X\), and \(P>K\). By Kummer and (4), no carry in this central coefficient is equivalent to every one of its first \(D\) digits lying in \(\{0,\ldots,(p-1)/2\}\), with no further constraint. In particular (5) is the exact interval condition
\(\{m/p\}\in[1-K/p,1/2)\) on its first digit, because \(p\) is odd. Define its interval length \(\alpha_p=K/p-1/2\in[1/6,1/3]\) by (4). The proportion of allowed first digits on the full period \(p^D\) is \(\alpha_p+O(1/p)\), and the other digits have allowed fraction \((p+1)/(2p)\). The exact full-period fraction is therefore \(2\alpha_p\mu(1+O(D/P))\). The relative incomplete-period count, using complete periods and at most one remaining partial period, is \(1+O(P^{-\gamma})\) by (4). Consequently
\[
             \Pr(A_p)=2\alpha_p\mu(1+O(D/P+P^{-\gamma})).        \tag{6}
\]

For the independent row model \(1\le a,b\le X\), let \(A_p\) mean that \(p\nmid\binom{T}{a}\) and that the first digit sums satisfy
\[
                     (a\bmod p)+(b\bmod p)<K .                \tag{7}
\]
By the same no-carry digit characterization as [F, §5], the first condition means all \(D\) digit pairs have sum at most \(p-1\); higher levels cannot carry by (4). Condition (7) strengthens that requirement at the first level. It is exactly the triangular torus condition \(\{a/p\}+\{b/p\}<K/p\). Its area is \(\alpha_p=(K/p)^2/2\), between positive absolute constants (in particular between \(2/9\) and \(25/72\)). The exact allowed first-digit fraction is \(K(K+1)/(2p^2)=\alpha_p(1+O(1/K))\). The other levels contribute \(((p+1)/(2p))^{D-1}\). As in [F], bounding complete squares and possible incomplete rectangles modulo \(p^D\) gives relative error \(1+O(P^{-\gamma})\). Hence (6) holds in this model too, with its own \(\alpha_p\). In both models the constants \(\alpha_p\) are genuinely bounded away from zero uniformly in all primes admitted at this scale. No replacement of \(k\) by a smaller witness is used.

## 4. Correlations with a variable first-level majorant

We record the detailed modification of the Fourier second moment, treating the central and row models in parallel. The method is [F, §§5.1–5.4] (and [LD, §§4–6] in dimension one). We spell out why the new prime-dependent first digit causes no loss.

Let \(d=1\) for the central model and \(d=2\) for the row. Use \(H=\lfloor L^3\rfloor\), \(\Delta=L^{-1}\), \(W=L^5\). For central input, at every level other than one use the nonnegative Fejér majorant of \([0,1/2)\); at level one take the same construction for \([1-K/p,1/2)\). For the row, take the product Fejér majorant of the triangle \(u+v<1\) on the two-torus at every level other than one, and at level one the triangle \(u+v<K/p\). All sets are expressed in a fundamental unit cube, with periodic interpretation at the seams.

Explicitly enlarge the set by circular max-distance \(\Delta\), convolve with the product of \(d\) Fejér kernels of degree \(H\), and divide by \(1-r\), where \(r=O(d/(H\Delta))=O(L^{-2})\) is the mass outside the max-distance square. The polynomial is nonnegative and pointwise majorizes the relevant indicator, because shifts within that square stay in the enlarged set. The area/length of the enlarged first-level set differs from its original \(\alpha_p\) by \(O(\Delta)\), uniformly in \(p,K\), since all relevant boundaries lie on at most a fixed number of unit-coordinate strips or line segments of bounded length. Thus if \(b_{p,j}\) is its constant coefficient at level \(j\), then
\[
 b_{p,1}=\alpha_p+O(\Delta),\qquad b_{p,j}=1/2+O(\Delta)\quad(j\ge2).
\]
Every Fourier coefficient has absolute value at most \(b_{p,j}\) by nonnegativity, so the sum of its absolute coefficients is at most \(b_{p,j}(2H+1)^d\). Crucially, for each pair \(p,q\), the all-constant coefficient in the joint product is
\[
      B_{pq}=\prod_{j=1}^D b_{p,j}b_{q,j}
          =(2\alpha_p\mu)(2\alpha_q\mu)(1+O(D\Delta)) .           \tag{8}
\]
This follows by relative multiplication since \(\alpha_p,\alpha_q\) are uniformly bounded away from zero. The error is \(O(L^{-1/2})\), and comparison to the two individual probabilities in (6) adds only \(O(D/P+P^{-\gamma})\). Thus no cost exponential in the first-digit probability is lost and the pair bound will match the actual varying first moments.

For distinct primes \(p,q\), call a pair lower-bad if for some \(1\le j<D\) and scalar integers \(h,l\in[-H,H]\), not both zero,
\[
 |h/p^j+l/q^j|<(W/P)/T_j,\qquad T_j=\max(p^j,q^j).
\]
Call it top-bad if the same condition at \(j=D\) holds with \(P^{-\gamma/2}\) instead of \(W/P\). These scalar conditions are enough also in dimension two: a nonzero vector pair has a nonzero scalar coordinate pair. As in [F], for each fixed \(p,j,h,l\) any violating \(q\) has \(hl\ne0\), and multiplying by \(q^j\) gives \(|h(q/p)^j+l|<t\) for the relevant threshold \(t\). Its derivative in \(q\) is bounded below in absolute value by \(1/(e^2P)\) throughout the band. Thus there are \(O(Pt+1)\) possible integer \(q\)'s. Summing over coefficient choices and levels gives the respective fractions of ordered bad pairs
\[
 f_{\rm low}=O(L^{14}/P),\qquad
 f_{\rm top}=O(L^8 P^{-\gamma/2}).                              \tag{9}
\]
In particular \(f_{\rm low}/\mu\to0\), \(f_{\rm top}\to0\), with ample polynomial margin in the first bound even under (3).

For a good pair, multiply the nonnegative majorants and average on the central interval or the independent row square. The fully constant term is (8). Group nonconstant terms by their first active exponent \(j\); in an active coordinate, all later frequencies have absolute sum at most \(2e H/((P-1)T_j)\), less than half the lower-level separation if \(j<D\). If the active level is \(D\), there are no later frequencies. Hence the total nonzero scalar frequency in that coordinate has absolute value at least \(W/(2P T_j)\) or \(P^{-\gamma/2}/T_D\), respectively, and is less than \(1/2\). The average exponential on the corresponding interval of \(X\) integers is at most a constant times the reciprocal of \(X\) times the absolute frequency. Bound every other coordinate average by one. Extract the constant coefficients at all inactive earlier levels and bound the remaining absolute Fourier coefficient sums relatively to their own constants. This operation is valid also when the active first-level factor is prime-dependent, by its bound in the first paragraph of this section. The relative Fourier error after division by \(B_{pq}\) is at most
\[
 O\left[\sum_{j=1}^{D-1}(2H+1)^{2d(D-j+1)}
              \frac{P T_j}{W X}
       +(2H+1)^{2d}\frac{P^{\gamma/2}T_D}{X}\right].             \tag{10}
\]
By (4), \(T_j\le X P^{-\gamma-(D-j)}\). The first sum is \(O(H^{4d}P^{-\gamma}/W)\) because its ratio as \(D-j\) increases is \((2H+1)^{2d}/P=o(1)\); the top term is \(O(H^{2d}P^{-\gamma/2})\). Both are exponentially small in \(\sqrt L\) up to polynomial factors. Thus, uniformly on good pairs,
\[
         \Pr(A_p\cap A_q)
            \le \Pr(A_p)\Pr(A_q)(1+O(L^{-1/2})).               \tag{11}
\]
For top-only bad pairs omit the top condition/majorants, leaving the first-level condition unchanged (since \(D\to\infty\)). The same bound with \(D-1\) levels and lower thresholds yields at most a fixed constant times \(\mu^2\); the all-constant product increases by a factor \(4+o(1)\). For lower-bad pairs use the trivial single-event bound \(O(\mu)\) from (6).

Set \(Z=\sum_{p\in\mathcal P}1_{A_p}\). From (6), \(\mathbb E Z\asymp N\mu\). Summing (11), the diagonal and the two bad pair classes gives
\[
 \frac{\operatorname{Var} Z}{(\mathbb E Z)^2}
 \ll L^{-1/2}+(N\mu)^{-1}+f_{\rm top}+f_{\rm low}/\mu
              =O(L^{-1/2}).
\]
This is valid with varying \(\Pr(A_p)\) because the good-pair term is their exact product up to the common relative error, and summing all such products is at most \((\mathbb E Z)^2\). Chebyshev gives \(\Pr(Z=0)=O(L^{-1/2})\) in both models. This is the rigorous moving-prime estimate that the heuristic alone does not supply.

## 5. A single prime defeating the entire prescribed interval

Every prime \(p\) in the chosen band has \(p\ge1.2K\), so \(k<p\) for every integer \(K\le k\le\lfloor1.1K\rfloor\).

In the central model, on \(A_p\) the first digit \(r=m\bmod p\) is at least \(p-K\). Then \(m+k\) is at or beyond the next multiple of \(p\) for every \(k\ge K\): indeed \(m+(p-r)\) is a multiple with \(1\le p-r\le K\). The numerator product \((m+1)\cdots(m+k)\) therefore contains a multiple of \(p\), while \(p\nmid k!\). So \(p\mid\binom{m+k}{k}\) whereas by \(A_p\)'s definition \(p\nmid\binom{2m}{m}\). Thus \(C(m,k)\) is false for every \(k\) in the entire interval, witnessed by the same prime.

In the row model, (7) and absence of any carry imply \(r=T\bmod p=(a\bmod p)+(b\bmod p)<K\). For each \(k\ge K\) in the interval, \(r<k<p\); hence the first Legendre level in \(v_p\binom{T}{k}\) is 1. But \(p\nmid\binom{T}{a}\) by \(A_p\), so \(R(a,b,k)\) fails simultaneously for all these \(k\). In the box discard the negligible event \(T<1.1K\) (probability \(O(K^2/X^2)\)), ensuring \(k\le T\).

With probability \(1-O(L^{-1/2})\) an \(A_p\) occurs, as just proved. For moving \(k(m)=\lfloor e^{c\sqrt{\log m}}\rfloor\) on \(m\in(X,2X]\), the upper and lower extreme prescribed values have ratio \(1+O(1/\sqrt L)\), so all are in the interval beginning at \(K=\lfloor e^{c\sqrt L}\rfloor\). The same holds with the extra factor \((\log m)^{40}\) for (3). For the row first discard \(T<X/L\); over \(X/L\le T\le2X\), the ratio of extremes is \(1+O(\log L/\sqrt L)\). Choose the lower extreme for \(K\), which has the required logarithmic asymptotic, and conclude (2). For macroscopic Jordan regions and uniform target plus macroscopic split, transfer the box exceptional count exactly as [F, §6]. In particular averaging split bad fractions and applying Markov yields a density-one statement about the target and a fraction tending to zero of its bad splits. Summing dyads proves the ordinary natural-density central assertion. This completes the proof.

## 6. Scope, prior and verification

[So] Nat Sothanaphan, *Resolution of Erdős Problem #728: a writeup of Aristotle's Lean proof*, arXiv:2601.07421v4, 20 January 2026, exact full PDF https://arxiv.org/pdf/2601.07421v4 . Theorem 1 original existence, Theorem 3 (printed pp.16–19) and Corollary 1 (p.19) subcritical density-one statement; precise final heuristic printed p.20. Actual PDF directly read. The present central prime-specific first digit condition is explicitly the one in that heuristic, which we credit, rather than claim a new heuristic. We supply the missing correlations and flexible alignment. No claim to first solution of #728.

[Po] Carl Pomerance, *Remarks on the middle binomial coefficient*, INTEGERS 26 (2026), A47, DOI 10.5281/zenodo.19403814, actually read https://math.colgate.edu/~integers/aa47/aa47.pdf . Theorem 2 printed p.1 and final remark p.5.

[F] B. Stone, *The first failure of binomial divisibility: Pomerance's sharp threshold and the typical full-row problem*, 2 January 2027, companion manuscript. It proves the exact logarithmic first-failure threshold; the present result is a distinct stronger statement about prescribed supercritical values, and a method modification for a prime-dependent first level. Immutable parent manuscript: https://github.com/blakestone-x/math/blob/06f109132a8e8a8384125794d3f1ab582341b453/Number-Theory/ErdosGrahamRuzsaStraus-Pomerance-Li-BinomialDivisibility-ExactFirstFailureLogarithmicThreshold-SharpRandomRowAndCentralShift-728-20270102/proof.md .

[LD] B. Stone, *Large deviations for the least nondivisor of the central binomial coefficient*, immutable actual paper https://github.com/blakestone-x/math/blob/d37037c645417154a4ea41520e9175241e19604b/Number-Theory/ErdosGrahamRuzsaStraus-Li-CentralBinomialLeastNondivisor-FullLogarithmicScaleLargeDeviations-731-20270102/proof.md . Scalar moving-prime Fourier correlations and original EGRS/Li antecedents explicitly credited. Our [F] transfers these to the two-dimensional triangular digit indicators. No new prime error theorem is needed.

Current prior search on 2 January 2027 identified the exact Sothanaphan v4 Corollary 1 and heuristic, Pomerance's p.5 remark, Li's central least-nondivisor theorem, and prior #728 existence proofs. No primary result proving the prescribed supercritical failure was identified. Fresh WRS 14,045 / AIRR 5,332 binomial-divisibility and #728 screening found only three unrelated WRS binomial records; root's own repository gate clear before the new companion. Three independent cold audits passed the exact 20,726-byte mathematical version (Director, combinatorics and discovery lanes): independent fractional-depth alignment, exact first-digit interval/triangle fractions, p-dependent relative Fourier constants, lower/top resonance separation, one-prime simultaneous prescribed k interval, and moving/dyadic target transfer. Frozen for release. This is a scoped prior receipt, not a universal priority claim.
