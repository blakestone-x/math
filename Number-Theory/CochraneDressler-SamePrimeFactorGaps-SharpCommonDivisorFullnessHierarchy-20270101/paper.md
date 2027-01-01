# A sharp common-divisor hierarchy for Dressler's same-prime-factor gaps

## Conditional prime-between theorem for powerful integers and the critical obstruction

### Abstract

Dressler's conjecture asks for a prime strictly between distinct positive integers having identical sets of prime divisors. Cochrane and Dressler (1999) proved that the abc conjecture forces their gap to exceed a power of exponent arbitrarily close to \(1/2\); they explicitly observed that this does not combine with the Riemann hypothesis to settle the prime-between conjecture in general. We isolate a continuous hierarchy indexed by the common-divisor excess \(\gcd(A,C)\geq \operatorname{rad}(A)^\kappa\). Under abc, its sharp lower-gap exponent is \(\kappa/(\kappa+1)\), and uncomplicated explicit families give the matching exponent unconditionally for every real \(\kappa\geq1\), including the class of pairs of \(k\)-full integers for every integer \(k\geq1\). For every fixed \(\kappa>1\), abc and RH imply uniformly the prime-count asymptotic in these intervals; an explicit effective abc input makes the residual exceptions effectively finite. Without RH, the Baker–Harman–Pintz prime-gap theorem suffices conditional on abc whenever \(\kappa>21/19\), in particular for all pairs of powerful integers. Finally any infinite sequence of prime-free same-support intervals must, under abc and RH, concentrate on the critical scale where the gap, common radical, and greatest common divisor all have logarithmic exponent \(1/2\). These are consequences of the classical conjectural inputs and a recently reported effective abc theorem; no independent proof of those foundational inputs or resolution of the unrestricted Dressler conjecture is asserted.

## 1. Historical question and precise inputs

Let \(A<C\) be positive integers with the same prime factors. Write
\[
 r=\operatorname{rad}(A)=\operatorname{rad}(C),\qquad
 G=\gcd(A,C),\qquad D=C-A.
\]
Necessarily \(A\geq2\), \(r\mid G\mid D\), and \(r\geq2\). We call an integer \(k\)-full if every prime dividing it occurs to power at least \(k\). In particular \(2\)-full integers are powerful.

Cochrane–Dressler [1, Conjectures 1 and 2, Theorems 1–3, pp.1–2 of the author manuscript] formulate the prime-between conjecture and the gap lower bound \(D\gg_\epsilon A^{1/2-\epsilon}\), and derive the latter from abc. Their discussion expressly distinguishes the general prime-gap barrier even on RH. Their Theorem 3 addresses the exact exponent \(1/2\) for pairs with just two distinct prime divisors. Their examples discuss the sharp upper exponent using Cramér's conjecture or infinitely many Mersenne or Fermat primes. Browkin [2, Lemmas 1–3 and §4] gives the reduced-pair correspondence via primitive abc triples, and earlier effective results for the smaller exponents under particular effective abc assumptions. We use the same classical primitive-triple reduction, not a new abc mechanism.

We assume the standard abc inequality: for every \(\epsilon>0\) there is \(K_\epsilon\) such that
\[
 z\leq K_\epsilon\operatorname{rad}(xyz)^{1+\epsilon}
 \quad(x,y,z>0,\ x+y=z,\ \gcd(x,y)=1).
 \tag{1}
\]
For the effective assertion only, we additionally assume the explicit stronger form reported as Theorem A by OpenAI [3] in December 2026:
\[
 z\leq \max\{T_\epsilon,\operatorname{rad}(xyz)^{1+\epsilon}\},
 \qquad
 T_\epsilon=\operatorname{tow}_6(10^{15}(1+\lceil1/\epsilon\rceil)).
 \tag{2}
\]
Here \(\operatorname{tow}_6\) uses exactly the integer tower convention of [3]. For rational positive \(\epsilon\) this is an explicitly computable integer. We use (2) only as a conditional input; independently verifying the newly reported proof is outside this note.

For the asymptotic prime count and the explicit finite cutoff we assume the ordinary Riemann hypothesis (RH) (also reported in December 2026 as the rational-field specialization of the OpenAI Dedekind-zeta preprint [7]), and use Schoenfeld [4, Corollary 1]:
\[
 |\pi(x)-\operatorname{li}(x)|
 <\frac{\sqrt{x}\log x}{8\pi}\quad(x\geq2657).
 \tag{3}
\]
The assertion without RH uses the unconditional Baker–Harman–Pintz theorem [5]: all sufficiently large real \(x\) have a prime in \([x,x+x^{21/40}]\). These classical prime-gap inputs are separate from abc.

For \(\kappa\geq1\), define
\[
 {\cal C}_\kappa=\{(A,C):2\leq A<C,\ \operatorname{rad}(A)=\operatorname{rad}(C),
 \ G\geq r^\kappa\}.
\]

## 2. Exact interpolation of the gap exponent

**Theorem 1.** Assuming (1), for every fixed real \(\kappa\geq1\) and every \(\delta>0\),
\[
 D\gg_{\kappa,\delta} C^{\kappa/(\kappa+1)-\delta}
 \quad ((A,C)\in{\cal C}_\kappa).
 \tag{4}
\]
For each real \(\kappa\geq1\), there is unconditionally an explicit infinite family of pairs in \({\cal C}_\kappa\) with
\[
 D\ll_\kappa A^{\kappa/(\kappa+1)},\qquad C/A\longrightarrow1.
 \tag{5}
\]
For integer \(k\geq1\), the family in (5) can be chosen with both endpoints \(k\)-full. Thus \(\kappa/(\kappa+1)\) is the sharp exponent in the sense of supremum of eventually uniform lower-power exponents on \({\cal C}_\kappa\), and \(k/(k+1)\) is the corresponding sharp exponent on pairs of \(k\)-full integers with identical supports. The endpoint lower bound at the exact critical exponent is not asserted by (4).

*Proof.* Divide the identity \(A+D=C\) by \(G\). Since any common divisor of \(A/G,D/G\) would divide \(C/G\), the reduced triple is coprime. Its radical is bounded by
\[
 \operatorname{rad}((A/G)(D/G)(C/G))\leq rD/G.
\]
Indeed the prime support of the first and third factors is contained in the common support, and the radical of the second is at most that factor. Applying (1) gives
\[
 C\leq K_\epsilon G(rD/G)^{1+\epsilon}
 =K_\epsilon rD^{1+\epsilon}(r/G)^\epsilon
 \leq K_\epsilon rD^{1+\epsilon}.
 \tag{6}
\]
Since \(r^\kappa\leq G\leq D\), this implies
\[
 C\leq K_\epsilon D^{1+1/\kappa+\epsilon}.
 \tag{7}
\]
Take the reciprocal exponent and then \(\epsilon>0\) sufficiently small, proving (4). All bounds are in terms of \(C\), hence also imply the weaker \(A\)-version.

For the upper example, let \(t=2^j\) with \(j\to\infty\) and put
\[
 A_0=2(t-1)^2,\quad C_0=2t(t-1),\quad
 D_0=G_0=2(t-1),\quad r=2\operatorname{rad}(t-1).
 \tag{8}
\]
The gcd identity follows by coprimality of consecutive integers; both endpoints have the same support since \(t\) is a power of two. The radical satisfies \(r\leq2(t-1)=G_0\). Given a real \(\kappa\geq1\), choose a positive power of two \(s\), allowing \(s=1\), with
\[
 [2(t-1)]^{\kappa-1}\leq s<2[2(t-1)]^{\kappa-1}.
\]
Set \(A=sA_0,C=sC_0\). Its support is still \(r\), and \(G=sG_0\geq G_0^\kappa\geq r^\kappa\). Also
\(A\asymp_\kappa t^{\kappa+1}\) and \(D\asymp_\kappa t^\kappa\), which gives (5).

For the stronger valuation condition at an integer \(k\), instead put \(s=r^{k-1}\). This adds \(k-1\) to each positive valuation of both endpoints, giving \(k\)-full numbers. Here
\[
 \frac{D}{A^{k/(k+1)}}
 =2^{1/(k+1)}
   \left(\frac{r}{t-1}\right)^{(k-1)/(k+1)}
 \leq 2^{k/(k+1)} .
 \tag{9}
\]
Conversely every \(k\)-full same-support pair has \(G\geq r^k\) and so (4) applies. Finally \(C/A=t/(t-1)\to1\) for both examples; any exponent strictly larger than the displayed critical one would contradict (5) along the explicit family. This proves the theorem.

The exponent \(1/2\) lower bound at \(\kappa=1\) up to arbitrary \(\delta>0\) is precisely the original abc consequence [1]. Unconditional square-root upper examples were also noted in a 2017 public discussion [6]; we claim no priority for that special case. The point here is the entire continuous common-divisor interpolation and corresponding integer fullness hierarchy.

## 3. The noncritical region has many primes

**Theorem 2.** Assume abc and RH. For every fixed \(\kappa>1\), uniformly over \({\cal C}_\kappa\) as \(C\to\infty\),
\[
 \pi(C)-\pi(A)=(1+o_\kappa(1))\int_A^C\frac{dt}{\log t}.
 \tag{10}
\]
In particular all sufficiently large pairs in \({\cal C}_\kappa\) contain a prime strictly between the endpoints. Under abc alone, with no RH input, the eventual prime-between conclusion holds for every fixed \(\kappa>21/19\), hence for all same-support powerful pairs.

*Proof.* Fix \(\kappa>1\) and a number \(\beta\) strictly between \(1/2\) and \(\kappa/(\kappa+1)\). By Theorem 1, \(D\gg_\kappa C^\beta\) (with \(\beta\) fixed as a function of \(\kappa\)). For \(A\geq2657\), (3) and monotonicity of \(\sqrt x\log x\) give
\[
 \left|\pi(C)-\pi(A)-\int_A^C\frac{dt}{\log t}\right|
 \leq \frac{\sqrt C\log C}{4\pi}.
 \tag{11}
\]
The finitely many smaller \(A\geq2\) contribute at most a fixed additive constant to (11). On the other hand the integral is at least \(D/\log C\), which makes the relative error
\(O_\kappa(C^{1/2-\beta}(\log C)^2)\), tending to zero. The integral itself tends uniformly to infinity. The count \(\pi(C)-\pi(A)\) includes the right endpoint but \(C\) cannot be prime: if prime, its only positive smaller integer with identical prime support would be a smaller positive multiple of \(C\), impossible. Thus the prime count is of the strict interval.

For the assertion without RH, \(\kappa>21/19\) is equivalent to \(\kappa/(\kappa+1)>21/40\). Take a fixed \(\beta\) strictly between these exponents. Then \(D\gg C^\beta\). Apply [5] at \(x=A+1\). If \(A\) tends to infinity, \((A+1)^{21/40}+1 < D\) for all sufficiently large \(C\), since \(A\leq C\). Consequently the entire closed interval \([A+1,A+1+(A+1)^{21/40}]\) lies strictly inside \((A,C)\) and contains a prime. For bounded \(A\), a fixed prime larger than all these \(A\) is eventually below \(C\). This proves the eventual assertion. There is no unconditional invocation of abc in this argument: [5] itself is unconditional, but the required lower gap is conditional on (1).

## 4. An explicit finite cutoff with effective abc

**Theorem 3.** Assume (2) and RH. For every rational \(\kappa>1\), there is an explicitly computable \(C_*(\kappa)\) such that every pair in \({\cal C}_\kappa\) with \(C\geq C_*(\kappa)\) has a prime strictly between its endpoints.

*Proof.* Let
\[
 \epsilon=(1-1/\kappa)/2,\qquad
 \beta=(1+1/\kappa+\epsilon)^{-1},\qquad \eta=\beta-1/2>0.
\]
The same reduction as in (6), using (2), gives
\[
 C\leq\max\{T_\epsilon G,\ rD^{1+\epsilon}(r/G)^\epsilon\}
 \leq\max\{T_\epsilon D,\ D^{1/\beta}\}.
 \tag{12}
\]
If \(C\geq T_\epsilon^{1/(1-\beta)}\), both alternatives imply \(D\geq C^\beta\): the first gives \(D\geq C/T_\epsilon\) and the threshold makes this at least \(C^\beta\); the second is immediate.

Choose an integer \(m>12/\eta^3+10\), and let \(C_*=\max\{5315,\,\lceil T_\epsilon^{1/(1-\beta)}\rceil,\,2^m\}\). All quantities are effectively computable, including the rational power of the integer tower. We verify a simple deliberately loose cutoff for (11). For \(u=\log C\geq m\log 2\geq m/2\), we have
\[
 e^{\eta u}\geq (\eta u)^3/6>u^2
\]
whenever \(u>6/\eta^3\). The choice of \(m\) ensures this last inequality. Thus \(C^\eta>(\log C)^2\) for every \(C\geq2^m\). For \(A\geq2657\), (11) and (12) yield
\[
 \pi(C)-\pi(A)\geq
 \frac{C^\beta}{\log C}-\frac{\sqrt C\log C}{4\pi}>0 .
\]
For \(A<2657\), Bertrand's postulate provides a prime strictly between \(2657\) and \(5314\), inside \((A,C)\). This proves the assertion.

For rational \(\kappa>1\), the class membership \(G\geq r^\kappa\) is decidable by integer powers, and a finite test over all \(2\leq A<C<C_*\), using exact factorization and primality decisions, would resolve the prime-between statement for this particular class given (2) and RH. This is a finite algorithm, not a practically executable cutoff or completed finite verification. Its astronomical size is a consequence of the reported explicit abc input, and no claim concerning the unresolved finite test is made.

## 5. The critical obstruction

**Theorem 4.** Assume abc and RH. Suppose \((A_i,C_i)\) is any sequence of same-support pairs with \(C_i\to\infty\) for which \((A_i,C_i)\) has no prime. Then
\[
 \frac{\log r_i}{\log C_i}\to\frac12,\qquad
 \frac{\log G_i}{\log C_i}\to\frac12,\qquad
 \frac{\log D_i}{\log C_i}\to\frac12.
 \tag{13}
\]
In particular \(G_i/r_i=C_i^{o(1)}\), \(D_i/r_i=C_i^{o(1)}\), and \(A_i/C_i\to1\).

*Proof.* First \(A_i\to\infty\), since a fixed sufficiently large prime would eventually be in each interval with bounded \(A_i\). The right endpoint is composite, as already noted, so \(\pi(C_i)-\pi(A_i)=0\). By (11) and the lower bound for the logarithmic integral,
\[
 D_i\leq \frac{1}{4\pi}\sqrt{C_i}(\log C_i)^2
 \tag{14}
\]
for sufficiently large \(i\). Cramér's stronger classical conditional prime-gap estimate would also suffice, but we need only (14). Therefore the upper limit of each logarithmic exponent in (13) is at most \(1/2\), using \(r_i\leq G_i\leq D_i\).

For any fixed \(\epsilon>0\), (6) and (14) imply
\[
 r_i\geq \frac{C_i}{K_\epsilon D_i^{1+\epsilon}}
 \gg_\epsilon C_i^{(1-\epsilon)/2}(\log C_i)^{-2(1+\epsilon)}.
\]
Taking the lower limit of its logarithmic exponent and then \(\epsilon\downarrow0\) proves the lower limit \(1/2\). The ordering of the three variables proves all of (13), and subtracting limiting logarithms gives the ratio statements. Finally (14) gives \(D_i/C_i\to0\), which proves \(A_i/C_i\to1\).

Thus any hypothetical infinite sequence of Dressler counterexamples must lie in the critical overlap regime, not in any fixed positive-power excess of common divisor over radical. This quantitative obstruction is not a proof that critical counterexamples exist or do not exist. In particular the unrestricted Dressler conjecture, the exact exponent-\(1/2\) endpoint lower constant, and Cochrane–Dressler's questions concerning small fixed multipliers are not settled here.

## 6. Effective shrinking-critical exclusion

The fixed-\(\kappa\) conclusion admits an explicit moving threshold if the effective estimate (2) is used. This is a quantitative refinement of the critical-scale conclusion, not an exclusion of the whole critical regime.

**Corollary 5.** Assume (2) and RH. For large \(C\), put
\[
 J(C)=\left\lfloor \frac{\log_2^{(6)}(C^{1/4})}{10^{15}}\right\rfloor,\qquad
 \epsilon_C=\frac1{J(C)-1},
\]
where \(\log_2^{(6)}\) means six successive base-two logarithms, and restrict to \(C\) for which these are defined and \(J(C)\geq2\). Every sufficiently large same-support pair with no prime strictly between its endpoints satisfies
\[
 \frac{G}{r}\leq
 C^{\epsilon_C/(2(1+\epsilon_C))}
 \left(\frac{(\log C)^2}{4\pi}\right)^{(2+\epsilon_C)/(1+\epsilon_C)}.
 \tag{15}
\]
In particular every pair exceeding this explicit common-divisor excess has a prime between its endpoints, for all sufficiently large \(C\). The exponent on the right tends to zero at the inverse six-fold-logarithm scale, up to absolute constants.

*Proof.* By the tower convention \(\operatorname{tow}_0(t)=t\), \(\operatorname{tow}_{j+1}(t)=2^{\operatorname{tow}_j(t)}\) in [3], the definition of \(J\) guarantees
\[
 T_{\epsilon_C}=\operatorname{tow}_6(10^{15}J(C))\leq C^{1/4}.
\]
Indeed \(1+\lceil1/\epsilon_C\rceil=J(C)\). As in Theorem 4, a sufficiently large prime-free pair has \(A\geq2657\) (otherwise a fixed prime from Bertrand's postulate lies between them), and hence (14) holds. In particular the first maximum alternative in (2) after reducing the triple is impossible: it would give
\[
 C\leq T_{\epsilon_C}G\leq C^{1/4}D
 \leq C^{3/4}(\log C)^2/(4\pi)<C
\]
for all sufficiently large \(C\). Set \(q=G/r\geq1\). By the other alternative and \(r=G/q\leq D/q\),
\[
 C\leq rD^{1+\epsilon_C}q^{-\epsilon_C}
 \leq D^{2+\epsilon_C}q^{-(1+\epsilon_C)} .
\]
Insert (14) and take the \((1+\epsilon_C)\)-th root to obtain (15). The asymptotic order of \(\epsilon_C\) follows from the definition of \(J\), since six-fold base-two logarithms of \(C^{1/4}\) and \(C\) are asymptotically equivalent. This proves the corollary. It remains entirely conditional on the two stated inputs and supplies only an explicit moving exclusion outside the critical scale.

## References and attribution

[1] T. Cochrane and R. E. Dressler, *Gaps between integers with the same prime factors*, Mathematics of Computation 68 (1999), DOI 10.1090/S0025-5718-99-01024-8. Original author manuscript: https://www.math.k-state.edu/~cochrane/research/gaps.pdf . The classical abc reduction (Theorem 1), exact two-prime case, and stated RH barrier are direct antecedents.

[2] J. Browkin, *A consequence of an effective form of the abc-conjecture*, Colloquium Mathematicum 82 (1999), 79–84, DOI 10.4064/cm-82-1-79-84. Primary text https://matwbn.icm.edu.pl/ksiazki/cm/cm82/cm8216.pdf . Lemmas 1–3 give the scalar dilation and primitive-triple correspondence, and the paper establishes an explicit two-exception bound at exponent \(0.4\) under its weak effective abc input. The present note does not replace or improve that finite exception computation.

[3] OpenAI, *The abc conjecture*, reported December 11, 2026, Theorem A. Immutable primary PDF: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-abc-conjecture-December-11-2026/paper.pdf . The effective estimate is used conditionally, not independently certified here.

[4] L. Schoenfeld, *Sharper bounds for the Chebyshev functions theta(x) and psi(x). II*, Mathematics of Computation 30 (1976), 337–360, Corollary 1, DOI 10.1090/S0025-5718-1976-0457374-X. https://www.ams.org/journals/mcom/1976-30-134/S0025-5718-1976-0457374-X/S0025-5718-1976-0457374-X.pdf .

[5] R. C. Baker, G. Harman, and J. Pintz, *The difference between consecutive primes, II*, Proceedings of the London Mathematical Society 83 (2001), 532–562, DOI 10.1112/plms/83.3.532. https://www.cs.umd.edu/~gasarch/BLOGPAPERS/BakerHarmanPintz.pdf . Their final lower bound on the prime count gives the exponent \(21/40\).

[6] MathOverflow discussion, *A conjecture regarding prime numbers*, 2017, https://mathoverflow.net/questions/287011/a-conjecture-regarding-prime-numbers/287039 . Contains an unconditional analogous square-root-scale construction and discusses the incompatibility of the available abc and RH gap exponents at the critical boundary; informal antecedent, not used for a theorem.

[7] OpenAI, *The extended Riemann hypothesis for Dedekind zeta functions*, reported December 11, 2026, https://github.com/openai/math/tree/main/preprints/The-extended-Riemann-hypothesis-for-Dedekind-zeta-functions-December-11-2026 . This note assumes ordinary RH separately and does not assess the reported proof.

### Scope and priority

The original source [1] and classical effective refinement [2] already contain the essential primitive-triple argument and scaling operation. The contribution presented here is their explicit sharp interpolation by common-divisor power, the matching unconditional families for the entire fullness hierarchy, the eventual strict prime-between and prime-count consequences for the noncritical region, the computable finite residual bound under the reported effective estimate, and the quantitative necessary critical scale for any infinite counterexample sequence, including the moving effective exclusion. The arguments are elementary combinations of these credited inputs. No first claim about abc itself, its general Dressler consequence, the two-prime case, or the original prime-gap theorems is made. A broad historical and rolling recent search, the author's own repository, and the raw WRS and AIRR public title/abstract corpora found no identical parameterized hierarchy; this is a provisional scoped literature finding, not a priority guarantee.
