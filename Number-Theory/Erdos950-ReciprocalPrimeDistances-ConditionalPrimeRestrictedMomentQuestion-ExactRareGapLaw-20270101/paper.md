# The prime-restricted reciprocal-distance moments of Erdős: a conditional RH resolution and rare-gap law

Blake Stone — January 1, 2027

## Abstract

For \(f(n)=\sum_{q<n,\ q\ {\rm prime}}(n-q)^{-1}\), Erdős in 1977 explicitly asked whether the mean of \(f(p)^2\) over primes \(p<x\) tends to one. Under the classical Riemann hypothesis (RH), we answer this affirmatively, in fact proving convergence to 1 in every fixed finite \(L^r\), and determine the first-order centered moments in terms of the weighted fixed-gap prime-pair counts. The corresponding moments over all integers have the explicit leading constants \(\zeta(r)\). A stronger rare-event description shows that at first order all nonzero upward excursions of \(f(n)-1\) are caused by one nearby prime. Over primes, the analogous rare-event mass is given by the actual fixed-gap pair counts; under the additional Hardy–Littlewood prime-pair conjecture the limits are explicit singular-series masses at reciprocal gaps. No prime-pair asymptotic is needed for the prime-restricted second-moment answer. The analytic input is RH via the classical Selberg integral, not a new proof of RH. This gives a concrete historical application of the recently reported RH theorem; it remains explicitly conditional on RH here.

## 1. Statement and exact scope

In P. Erdős, *Problems and results on combinatorial number theory III*, 1977, printed p. 63, [actual author archive](https://www.renyi.hu/~p_erdos/1977-27.pdf), equations (1)–(2) and the text preceding (6), Erdős defines \(f\) and says he could not prove that \(\pi(x)^{-1}\sum_{p<x}f(p)^2\to1\). This is the prime-restricted variant of Erdős Problem 950, recorded verbatim as `erdos_950.variants.sum_primes` in the [current FormalConjectures source](https://github.com/google-deepmind/formal-conjectures/blob/main/FormalConjectures/ErdosProblems/950.lean). The three main pointwise questions about \(\liminf f(n)\), \(\limsup f(n)\), and \(f(n)=o(\log\log n)\) are not settled here. The same source records integer first and second moment asymptotics and credits Gorodetsky's modern proof of the latter [MathOverflow 508491](https://mathoverflow.net/questions/508491). We do not claim the first answer to those integer questions.

Throughout assume RH for the usual Riemann zeta function. Define \(\pi(x)=|\{p\le x:p\text{ prime}\}|\), and for any positive integer \(d\) put
\[
P_d(x)=|\{p\le x:p,\ p-d\text{ are prime}\}|.
\]
The nonpositive integers are never regarded as prime.

**Theorem 1.** Under RH, for every fixed real \(s>0\),
\[
\frac1{\pi(x)}\sum_{p\le x}|f(p)-1|^s\longrightarrow0.
\tag{1}
\]
In particular the historical prime-restricted second-moment assertion holds. Moreover for every fixed integer \(r\ge2\),
\[
\begin{split}
\frac1{\pi(x)}\sum_{p\le x}(f(p)-1)^r
&=\frac1{\pi(x)}\sum_{d\ge1}\frac{P_d(x)}{d^r}
+o(1/\log x),\\
\frac1{\pi(x)}\sum_{p\le x}|f(p)-1|^r
&=\frac1{\pi(x)}\sum_{d\ge1}\frac{P_d(x)}{d^r}
+o(1/\log x),\\
\frac1{x}\sum_{2\le n\le x}(f(n)-1)^r
&=\frac{\zeta(r)}{\log x}+o(1/\log x),\\
\frac1{x}\sum_{2\le n\le x}|f(n)-1|^r
&=\frac{\zeta(r)}{\log x}+o(1/\log x).
\end{split}
\tag{2}
\]
The prime right-side sum divided by \(\pi(x)\) is \(O_r(1/\log x)\) unconditionally. Under the additional fixed-gap Hardy–Littlewood prime-pair asymptotic \(P_d(x)\sim {\mathfrak S}(\{0,d\})x/\log^2x\) for fixed even \(d\), with the evident zero-leading formula for odd \(d\), this gives the exact prime centered-moment coefficient
\[
\lim_{x\to\infty}\frac{\log x}{\pi(x)}
 \sum_{p\le x}|f(p)-1|^r
 =\sum_{d\ge1}\frac{{\mathfrak S}(\{0,d\})}{d^r}.
\tag{3}
\]
The signed moments have the same limit.

**Theorem 2 (rare-event measure).** Under RH, for each continuous function \(g:\mathbb R\to\mathbb R\) with compact support not containing zero,
\[
\begin{split}
\frac{\log x}{x}\sum_{2\le n\le x}g(f(n)-1)
&\longrightarrow\sum_{d\ge1}g(1/d),\\
\frac{\log x}{\pi(x)}\sum_{p\le x}g(f(p)-1)
-\frac{\log x}{\pi(x)}\sum_{d\ge1}g(1/d)P_d(x)&\longrightarrow0.
\end{split}
\tag{4}
\]
Under the additional prime-pair conjecture the second limit is the explicit measure \(\sum_{d\ge1}{\mathfrak S}(\{0,d\})\delta_{1/d}\) tested against \(g\). Thus the ordinary rare-event measure is unconditional given RH, and the prime rare-event measure is reduced to fixed-gap prime-pair counts. All limits in (1)–(4) are ordinary, unweighted, through all real \(x\to\infty\).

## 2. Uniform long-distance control from the Selberg integral

For integer \(X\to\infty\), consider separately the uniform probability measures on the integers and on the primes in \(X<n\le2X\), denoted by \(\mathbf E_{\mathrm I}\) and \(\mathbf E_{\mathrm P}\); write \(\|\,\cdot\,\|_{r,\bullet}\) for their norms. PNT ensures that the prime normalization is \(\asymp X/\log X\). All estimates below hold for both measures, with the larger prime normalization loss used for convenience.

Write \(L=\log X\). For every fixed integer \(r\ge2\), take \(A>3r+10\), \(H=\lceil L^A\rceil\) and \(J=\lfloor X/2\rfloor\). For large \(X\), \(1<H<J\). Define
\[
S_H(n)=\sum_{1\le d\le H}\frac{1_{n-d\in\mathbb P}}d,
\qquad F_H(n)=f(n)-S_H(n).
\]
We prove the quantitative long-range estimate
\[
\|F_H-1\|_{r,\bullet}\ll_r\frac{\log L}{L}.
\tag{5}
\]

The classical RH Selberg-integral bound is
\[
\int_0^Y|\psi(t+h)-\psi(t)-h|^2dt
 \ll hY\log^2(2Y/h),\qquad 1\le h\le Y.
\tag{6}
\]
Here \(\psi(t)=\sum_{m\le t}\Lambda(m)\). This is stated explicitly in D. A. Goldston and L. Yang, *The average number of Goldbach representations*, [arXiv:1601.06902](https://arxiv.org/pdf/1601.06902), Lemma 6, equation (6.4), attributing it to Saffari and Vaughan and giving their reference [6]. We use only (6), not any conjecture about pair correlation or prime tuples.

For positive integers \(h\le J\), set
\[
B_h(n)=\sum_{1\le d\le h}\Lambda(n-d).
\]
For \(t\in[n-h-1,n-h)\), except endpoints of length zero, \(B_h(n)=\psi(t+h)-\psi(t)\). The intervals for distinct \(n\) are disjoint, all contained in \([0,2X]\) for \(X<n\le2X\), so (6) with \(Y=2X\) gives
\[
 \sum_{X<n\le2X}|B_h(n)-h|^2\ll Xh L^2.
\tag{7}
\]
Also \(|B_h(n)-h|\le C h L\) since \(\Lambda(m)\le\log(2X)\). Dividing the worst-case bound for the \(r-2\) remaining powers times (7) by the sample size (at least \(cX/L\) for either measure) now gives
\[
 \| (B_h-h)/h\|_{r,\bullet}^r
 \ll_r L^{r+1}/h.
\tag{8}
\]
No exceptional set of real endpoints has been presumed to avoid primes; the loss of a full factor \(L\) in (8) makes the prime-restricted bound rigorous.

Let \(C_h(n)=\sum_{1\le d\le h}1_{n-d\in\mathbb P}\log(n-d)\). The difference \(B_h-C_h\) is nonnegative and counts only proper prime powers in \([X/2,2X]\), with weights at most \(\log(2X)\). There are \(O(\sqrt X L)\) such powers by summing the trivial bounds \((2X)^{1/a}\) for \(a\ge2\). Each power contributes to at most \(h\) integer windows, hence
\[
 \sum_{X<n\le2X}(B_h(n)-C_h(n))
 \ll h\sqrt X L^2.
\tag{9}
\]
The prime sample has at most this total, and size \(\gg X/L\). The pointwise bound \(0\le(B_h-C_h)/h\le C L\) therefore implies
\[
 \|(B_h-C_h)/h\|_{r,\bullet}^r
 \ll_r X^{-1/2}L^{r+2}.
\tag{10}
\]
Combining (8) and (10),
\[
 \|(C_h-h)/h\|_{r,\bullet}
 \ll_r L^{(r+1)/r}h^{-1/r}
     +X^{-1/(2r)}L^{(r+2)/r}.
\tag{11}
\]

Let \(D_h=C_h-h\). Discrete partial summation yields
\[
\sum_{H<d\le J}\frac{1_{n-d\in\mathbb P}\log(n-d)-1}{d}
 =\frac{D_J}{J}-\frac{D_H}{H+1}
   +\sum_{h=H+1}^{J-1}\frac{D_h}{h(h+1)}.
\tag{12}
\]
The expression is exact by collecting the coefficient of each increment \(D_h-D_{h-1}\). Applying Minkowski and (11), the norm of (12) is at most
\[
 O_r\left(
 L^{(r+1)/r}H^{-1/r}
   +X^{-1/(2r)}L^{(r+2)/r+1}\right);
\]
the sum of \(h^{-1-1/r}\) is \(O_r(H^{-1/r})\), whereas the sum of \(h^{-1}\) is \(O(L)\). By the choice of \(A\) this norm is \(O_r(L^{-2})\).

Set \(V(n)=\sum_{H<d\le J}1_{n-d\in\mathbb P}\log(n-d)/d\).
The preceding analysis says in \(L^r\) that
\[
 V(n)=\sum_{H<d\le J}1/d+O_{L^r}(L^{-2})
      =L-A\log L+O_{L^r}(1).
\tag{13}
\]
Here and below \(O_{L^r}\) denotes an error bounded in the specified two norms, not a pointwise estimate. For \(d\le J\) and \(X<n\le2X\) we have \(\log(n-d)=L+O(1)\) uniformly. Since each summand is nonnegative, 
\[
\left|\sum_{H<d\le J}1_{n-d\in\mathbb P}/d-V(n)/L\right|
 \le C V(n)/L^2.
\]
Consequently the norm of this difference is \(O_r(1/L)\) by (13). The remaining contribution \(d>J\) to \(F_H(n)\) is uniformly at most \(\pi(2X)/J=O(1/L)\). Dividing (13) by \(L\) and adding the two errors proves (5).

## 3. Short shifts: only one distinct prime matters at first order

For distinct shifts \(a_1,\dots,a_k\) in \([-2X,2X]\), the standard Selberg upper-bound sieve gives, uniformly over such shifts for fixed \(k\), an upper bound \(O_k(X(\log X)^{-k}{\mathfrak S}(\{a_i\}))\) for simultaneous primality of the \(k\) linear forms in \(X<n\le2X\). We need it only for \(|a_i|\le H=o(X)\); all forms then exceed \(X/2\), so inadmissible families contribute zero for large \(X\). The actual statement of Lichtman–Teräväinen [LT, Lemma 2.3] has bounded shifts in \([-Y,Y]\) and \(n\le Y\), applied with \(Y=2X\). It cites Friedlander–Iwaniec, *Opera de Cribro*, Theorem 7.16. Their Lemma 2.4 states the useful bound
\[
{\mathfrak S}(\{a_1,\ldots,a_k\})
\ll_k \prod_{i<j}
 \left(\frac{|a_i-a_j|}{\varphi(|a_i-a_j|)}\right)^k .
\tag{14}
\]
This follows directly by separating primes where two shifts agree from the locally generic primes. The product over generic primes is bounded and the remaining factors are bounded by \((1-1/p)^{-k}\). Mertens' theorem implies \(d/\varphi(d)\ll\log(3d)\), enough to obtain the crude but sufficient uniform bound
\[
 {\mathfrak S}(\{a_i\})\ll_{k,A}(\log L)^{C_k}
 \quad\text{for all distinct }a_i\in[-H,0].
\tag{15}
\]
When there is exactly one difference \(d\) in the prime-restricted pair \(\{0,-d\}\), (14) also shows that the fixed majorant \({\mathfrak S}(\{0,d\})\ll(\log(3d))^2\) works for all \(d\ge1\). In particular
\[
 \sum_{d\ge1}\frac{{\mathfrak S}(\{0,d\})}{d^r}<\infty
 \quad(r>1).
\tag{16}
\]

Expand the integer \(r\)-th power of \(S_H\) as an ordered tuple of offsets. Group tuples by the number \(k\) of distinct offsets. For \(2\le k\le r\), a contribution involving distinct \(d_1,\dots,d_k\) is weighted by \(d_1^{-b_1}\cdots d_k^{-b_k}\) where the positive integers \(b_i\) sum to \(r\). Replace each exponent \(b_i\) by 1 to upper bound this nonnegative contribution. The expectation of the primality product is at most
\[
 O_{r,A}\big((\log L)^{C_r}/L^k\big)
\]
for either sample: the ordinary sample uses the \(k\) shifts \(-d_i\); for the prime sample, append 0 to require \(n\) itself prime, then divide the \((k+1)\)-tuple bound by the number of sample primes \(\asymp X/L\). Thus both samples have the same logarithmic exponent. Summing the harmonically weighted offsets up to \(H\) costs at most \((1+\log H)^k=O_{r,A}((\log L)^k)\). There are only finitely many multiplicity patterns for fixed \(r\). All terms with \(k\ge2\) combined are therefore
\[
 o_r(1/L).
\tag{17}
\]
The \(k=1\) terms are exact, with no multiplicity coefficient: they are precisely the single repeated offset in all \(r\) slots. We have proved
\[
 \mathbf E_\bullet S_H^r
 = \sum_{d\le H}d^{-r}\mathbf E_\bullet 1_{n-d\in\mathbb P}
    +o_r(1/L).
\tag{18}
\]
For either sample the right-side sum is \(O_r(1/L)\). In the ordinary case the number of prime values \(n-d\) in the indicated interval is \(O(X/L)\) uniformly in \(d\le H\), by PNT at endpoints near \(X\). In the prime case use the pair sieve and (16).

The change from \(S_H\) to \(f(n)-1=S_H+E(n)\), \(E=F_H-1\), preserves the estimate to order \(o(1/L)\) for both signed and absolute integer \(r\)-th powers. Indeed for \(u\ge0\) and real \(v\),
\[
 |(u+v)^r-u^r|+
 \big||u+v|^r-u^r\big|
 \le C_r(|v|u^{r-1}+|v|^r).
\]
By (5), (18) and Hölder the expectation of the right side is
\[
 O_r\left(\frac{\log L}{L}L^{-(r-1)/r}
     +(\log L/L)^r\right)=o_r(1/L).
\tag{19}
\]

Combining (18)–(19) gives the following two exact local statements. On the integers in \((X,2X]\), the centered \(r\)-th moments have leading term \(\zeta(r)/L\): for each fixed \(d\), the proportion of points with \(n-d\) prime is \((1+o(1))/L\) by PNT; extend the finite sum using the uniform \(O(1/L)\) marginal bound and \(\sum d^{-r}<\infty\). On primes in \((X,2X]\), the leading term is their observed weighted prime-pair count, extending the offset sum from \(H\) to all positive \(d\) with absolute error at most \(\sum_{d>H}d^{-r}=O(H^{1-r})=o(1/L)\). The pair-count term is \(O_r(1/L)\) even without RH, by (16) for \(d\le H\) and this elementary bound for the rest.

## 4. Globalization and the moment constants

The preceding local statements hold along all sufficiently large integer \(X\). Equivalently they hold for \((Y,2Y]\) with arbitrary real \(Y\to\infty\): changing at most two endpoints costs \(O((\log Y)^r)\) in the unnormalized moment sum by \(0\le f(n)\le1+\log n\). Similarly an endpoint contributes at most \(\zeta(r)\) to the unnormalized pair sum. Both costs are negligible relative to either local first-order scale.

Partition \((\sqrt{x},x]\) into disjoint descending dyadic blocks, with perhaps one final partial block absorbed into \([1,2\sqrt{x}]\). The latter costs \(O_r(\sqrt{x}(\log x)^r)\), which is negligible against \(x/\log^2x\) and \(x/\log x\). On the others every logarithm \(L\) is at least \(\tfrac12\log x+O(1)\). A local \(o(1/L)\) estimate means a coefficient tending to zero uniformly beyond its threshold, hence all local normalized errors can be bounded by the same \(o(1)/L\). In the ordinary case their total unnormalized size is \(o(x/\log x)\), and on primes it is \(o(\pi(x)/\log x)\). The ordinary main term adds up to \((1+o(1))x/\log x\) times its coefficient; for example the finitely many top blocks have logarithm asymptotic to \(\log x\) and the lower blocks have a uniformly geometric total. The prime pair counts add exactly with no logarithmic reweighting, because each counts the larger prime in its given block and uses the same all-positive-gap sum. This proves (2), including the unconditional prime upper bound for its leading term.

For (3), under the stated additional fixed-gap prime-pair hypothesis, for each fixed \(d\) we have \((\log x)P_d(x)/\pi(x)\to {\mathfrak S}(\{0,d\})\). For \(d\le H_x=\lceil(\log x)^A\rceil\), the simultaneous upper-bound sieve gives the summable majorant \(C_r{\mathfrak S}(\{0,d\})d^{-r}\) after multiplying by \(\log x/\pi(x)\). The tail \(d>H_x\) is \(O(\log x\,H_x^{1-r})=o(1)\). Dominated convergence gives (3).

Finally (2) shows that \(\mathbf E_{\mathrm P,x}|f(p)-1|^r=O_r(1/\log x)\) for every integer \(r\ge2\), where the expectation is uniform over primes up to \(x\). For arbitrary real \(s>0\), take an integer \(r\ge\max(2,s)\) and apply the \(L^r\)-to-\(L^s\) monotonicity. This proves (1). Expanding \(f(p)^2=1+2(f(p)-1)+(f(p)-1)^2\) and using (1) at \(s=1,2\) gives the exact prime-restricted second moment requested in 1977.

## 5. Rare excursions: a single finite offset suffices

Fix \(g\) as in Theorem 2. There exist positive numbers \(\epsilon_0,M\) such that \(g(t)=0\) whenever \(|t|\le\epsilon_0\) or \(|t|\ge M\). The continuous compactly supported \(g\) is bounded and uniformly continuous on \(\mathbb R\); put
\(\omega_g(\eta)=\sup_{|a-b|\le\eta}|g(a)-g(b)|\to0\) as \(\eta\downarrow0\).
Use a fixed integer \(D>2/\epsilon_0\) and define
\[
 S_D(n)=\sum_{d\le D}1_{n-d\in\mathbb P}/d .
\]
We compare \(f(n)-1\) to \(S_D\) at the sharper \(1/L\) probability scale, on both samples.

By (5) with \(r=2\), for each fixed \(\eta>0\),
\[
 \Pr_\bullet(|F_H-1|>\eta)\ll_\eta(\log L/L)^2=o(1/L).
\tag{20}
\]
The second moment expansion as in Section 3 applies also to the restricted offset sum \(S_H-S_D\). The cross terms are bounded by the same \(o(1/L)\), while the diagonal terms give
\[
 \mathbf E_\bullet (S_H-S_D)^2
 \le O(1/L)\sum_{d>D}\frac{(1+\log(3d))^2}{d^2}
      +o(1/L).
\tag{21}
\]
All constants can be chosen independently of fixed \(D\) because the unrestricted bound suffices for the off-diagonal and the pair upper sieve uses the fixed majorant (14). The displayed tail tends to zero with \(D\); denote it by \(B(D)\). By Markov's inequality and (20),
\[
 \Pr_\bullet(|f(n)-1-S_D|>\eta)
 \le O_\eta(B(D)/L)+o(1/L).
\tag{22}
\]

For the expectation difference of \(g(f(n)-1)\) and \(g(S_D)\), on the event in (22) use \(2\|g\|_\infty\). On its complement, for \(0<\eta<\epsilon_0/2\), both test values are zero if \(S_D\le\epsilon_0/2\); otherwise their difference is at most \(\omega_g(\eta)\). By (18) for \(r=2\), \(S_D\le S_H\) has second moment \(O(1/L)\) uniformly in fixed \(D\), so \(\Pr(S_D>\epsilon_0/2)=O_{\epsilon_0}(1/L)\). It follows that
\[
 \limsup_{X\to\infty}L\,\big|
 \mathbf E_\bullet g(f(n)-1)-\mathbf E_\bullet g(S_D)\big|
 \le C_{\epsilon_0}\omega_g(\eta)+C_{g,\eta}B(D).
\tag{23}
\]

For fixed \(D\), the probability that two or more distinct offsets \(d\le D\) are prime-valued is \(O_D(L^{-2})\) on both samples by the prime upper-bound sieve, appending shift 0 in the prime sample. When no offset occurs, \(g(S_D)=g(0)=0\); when exactly one occurs, \(g(S_D)=g(1/d)\). Boundedness therefore gives
\[
 \mathbf E_\bullet g(S_D)=\sum_{d\le D}g(1/d)
       \mathbf E_\bullet 1_{n-d\in\mathbb P}+O_{g,D}(L^{-2}).
\tag{24}
\]
For \(D>2/\epsilon_0\) every \(g(1/d)\) with \(d>D\) is zero. In (23) first take \(D\to\infty\) for fixed \(\eta\), then let \(\eta\downarrow0\). Equations (23)–(24) prove the exact local rare-event approximation with error \(o(1/L)\). Its ordinary coefficient is \(\sum_d g(1/d)\) by the PNT for the finitely many relevant offsets. For the prime sample the leading term is exactly the weighted pair count with weights \(g(1/d)\). Globalization by the same dyadic decomposition in Section 4 proves (4). The extra prime-pair limit, if assumed, involves only finitely many offsets for each test and follows immediately.

## 6. Sources and novelty scope

- [E] P. Erdős, *Problems and results on combinatorial number theory III* (1977), [actual original PDF](https://www.renyi.hu/~p_erdos/1977-27.pdf), printed p. 63 (PDF page 21). Explicit prime-restricted squared average immediately before (6). Main pointwise questions separate.
- [GY] D. A. Goldston and L. Yang, *The average number of Goldbach representations*, [arXiv:1601.06902](https://arxiv.org/pdf/1601.06902), actual Lemma 6, equation (6.4), PDF page 6. This is the RH input (6), attributed there to Saffari and Vaughan; their reference [6] is the direct proof. The Selberg integral is credited as a classical result, not our theorem.
- [LT] J. D. Lichtman and J. Teräväinen, *On the Hardy–Littlewood–Chowla conjecture on average*, Forum of Mathematics, Sigma 10 (2022), e57, [DOI 10.1017/fms.2022.54, actual publisher full text](https://www.cambridge.org/core/journals/forum-of-mathematics-sigma/article/on-the-hardylittlewoodchowla-conjecture-on-average/C19085D31D180641DCE8C6208B5061DA), Lemmas 2.3 and 2.4 (the first explicitly credits Friedlander–Iwaniec, Theorem 7.16). Their main theorem concerns hybrid Möbius–prime correlations; the sieve input used here is unconditional.
- [OAI] OpenAI, *The extended Riemann hypothesis for Dedekind zeta functions*, 11 December 2026, [primary repository](https://github.com/openai/math/tree/main/preprints/The-extended-Riemann-hypothesis-for-Dedekind-zeta-functions-December-11-2026). The reported Theorem 1.1 specializes to \(\mathbb Q\), and its text explicitly identifies this specialization with RH. We have not independently certified that proof and treat RH as a hypothesis throughout this paper. The subsequent arithmetic tensor curve December 30–31 announcement also includes a broader RH claim; we need neither the generality nor any formalization claim.
- [FC] [The current FormalConjectures #950 source](https://github.com/google-deepmind/formal-conjectures/blob/main/FormalConjectures/ErdosProblems/950.lean), variant sum_primes. Its historical integer first/second moment remarks credit Gorodetsky for the modern proof, [MathOverflow 508491](https://mathoverflow.net/questions/508491), and we do not claim priority there.

The classical hypotheses/theorems on the Selberg integral and the upper-bound sieve were used directly. No pointwise RH prime approximation on intervals shorter than the square-root scale has been assumed; the far range is an average argument, and the short range uses only an unconditional upper-bound sieve. Neither the ordinary nor the prime first-order rare-gap result uses the Hardy–Littlewood conjecture; only the optional explicit prime coefficients (3) and the explicit limiting prime rare-event measure do so. The historical question is answered conditionally on RH with stronger finite-moment and first-order statements. Current direct source searches explicitly targeting the prime-restricted moment, RH, and reciprocal prime distances found the historical question and the ordinary moment antecedents, without a matching prime-restricted theorem. A fresh direct raw WRS index (14,045 records) and AIRR catalogue (5,210 records) scan found no matching result under the source ID, historical question, reciprocal prime distances and prime-restricted moments. Independent own-repository path search at commit e2182f9cb1b00ff65c70d63d051f16e7f3121e2f found no matching result using the broad variants of these terms. Two independent cold proof audits reconstructed the conditional Selberg-integral argument, prime-restricted norm loss, shift-sieve moments, rare-event limit and dyadic normalization without a blocker. These searches delimit the claimed scope; they do not establish a priority claim for the already known ordinary integer moments.
