# Largest-prime-factor ratios of nonproportional affine forms in prescribed arithmetic progressions

## Abstract

The modular reciprocal sector method for consecutive integers extends without further analytic input to every pair of fixed nonproportional positive-leading integer affine forms. It also gives exact arithmetic-progression equidistribution for the underlying integer and allows independent fixed reduced residue restrictions on each largest prime factor. The leading sector coefficient is universal: the slope of the second form cancels its necessary integrality congruence. The result is restricted to the logarithmic prime-factor sector strictly above the square-root scale and below exponent \(16/31\).

## 1. Statement and scope

Let \(L_1(n)=a_1n+b_1,L_2(n)=a_2n+b_2\), where \(a_1,a_2\) are positive integers, \(b_1,b_2\) are arbitrary integers, and the determinant
\[
D=a_1b_2-a_2b_1
\]
is nonzero. Let \(P(N)\) denote the largest prime factor of a positive integer \(N\ge2\). Fix integers \(m,k_1,k_2\ge1\); an arbitrary residue \(r\bmod m\); and reduced residues \(u_1\bmod k_1,u_2\bmod k_2\) (for modulus 1 all integers are in its unique residue). Fix \(0\le C<E\le1\), \(0<A<B<\infty\), \(1/2<\tau_1<\tau_2<16/31\).

**Theorem.** As \(X\to\infty\), the count of integers \(CX<n\le EX\) with both \(L_i(n)\ge2\), satisfying
\[
\begin{gathered}
n\equiv r\pmod m,\\
p=P(L_1(n)),\quad q=P(L_2(n)),\\
X^{\tau_1}<p\le X^{\tau_2},\qquad A<q/p\le B,\\
p\equiv u_1\pmod{k_1},\qquad q\equiv u_2\pmod{k_2}
\end{gathered}
\]
is
\[
\left(
\frac{(E-C)\log(B/A)(\tau_1^{-1}-\tau_2^{-1})}
 {m\varphi(k_1)\varphi(k_2)}+o(1)
\right)\frac{X}{\log X}.\tag{1}
\]
Here \(\varphi(1)=1\). All parameters and forms are fixed before the limit, and the small error may depend on them. Thus the ratio \(P(L_2(n))/P(L_1(n))\) has every nonnegative real limit point, even along any prescribed arithmetic progression of n and with the largest prime factors in arbitrary fixed reduced residue classes. The proof includes \(L_1(n)=n,L_2(n)=n+h\) for every fixed nonzero integer h. No claim is made for proportional forms, varying moduli or coefficients, or unrestricted sector counts.

The consecutive case \(a_1=a_2=1,b_1=0,b_2=1,m=k_1=k_2=1\) is the companion exact sector result removing the prime-tuples hypothesis from Kim's 2020 Theorem 3. Kim's explicit conditional statement and Barry Cipra's Bézout antecedent are credited there. Yang 2610.23280v1 Theorem 1.7 already gives one-sided near-one lower bounds of order \(X/\log X\) for consecutive integers; these are not claimed as new. Here we prove the full fixed affine pair and progression version of the exact restricted asymptotic.

## 2. Reciprocal discrepancy with a prescribed prime residue and inverse residue

We use Korolev–Changa, *New Estimate for Kloosterman Sums with Primes*, Mathematical Notes 108 (2020), 87–93, DOI 10.1134/S0001434620070081, Theorem 1, as explicitly cited and stated in the consecutive-integer companion. It holds for arbitrary integer modulus, not merely prime moduli. In particular, for every fixed \(T\ge1\), \(0<s<t<\infty\), prime \(p\to\infty\), and \(e\mid T\), \(Q=pe\), its bound in the range \(Y\asymp Q\) gives
\[
\max_{(H,Q)=1}
\left|\sum_{\substack{s p<q\le t p,\ q\text{ prime}\\(q,Q)=1}}
 e_Q(H\overline q)\right|
=O_{s,t,T,\kappa}(p^{15/16+\kappa})\tag{2}
\]
for every \(\kappa>0\), where \(e_Q(x)=\exp(2\pi i x/Q)\). This follows by subtracting the prime-power contributions of magnitude \(O(\sqrt p\log^2p)\) from the von Mangoldt sum and partial summation, as in the companion. The bound is uniform in the frequency and for the finitely many \(e\mid T\). We will use it with a small exponent \(\kappa\) that can be diminished to absorb logarithmic factors.

Let \(T\) be fixed, \(p\nmid T\) sufficiently large, and let \(b\bmod T\) be a reduced residue. Let
\[
\mathcal Q_b=\{q:\ q\text{ prime},\ sp<q\le tp,\ q\ne p,\ q\equiv b\bmod T\}.
\]
For any nonzero \(H\bmod p\),
\[
\left|\sum_{q\in\mathcal Q_b}e_p(H\overline q)\right|
=O_{s,t,T,\kappa}(p^{15/16+\kappa}).\tag{3}
\]
For \(T=1\) this is (2). For \(T>1\), all primes in \((sp,tp]\) exceed the prime divisors of T for large p. On units modulo T, \(q\equiv b\bmod T\) iff its inverse modulo T equals \(b^{-1}\bmod T\). Expand that indicator as
\[
\frac1T\sum_{j=0}^{T-1} e_T(-jb^{-1})e_T(j\overline q).
\]
Multiplying by \(e_p(H\overline q)\) and letting \(\overline q\) denote the inverse modulo \(pT\) in the product gives the exponential \(e_{pT}((HT+jp)\overline q)\). Since \(p\nmid HT\), the integer \(g=\gcd(HT+jp,pT)\) divides T. The character reduces exactly to \(e_{pe}(H'\overline q)\) for \(e=T/g\) and \(H'=(HT+jp)/g\), now coprime to \(pe\). Reduction of the inverse modulo the divisor \(pe\) is legitimate because q is coprime to \(pT\). Conversely the prime sum over units modulo \(pe\) in this interval has the same primes as over units modulo \(pT\), since all primes exceed the divisors of T and \(q=p\) is omitted in both. Equation (2), followed by averaging the finitely many j terms of absolute coefficient \(1/T\), proves (3).

Fix also \(M\ge1\), \(p\nmid M\), and any residue \(v_0\bmod M\). There is no coprimality requirement on this residue. For a unit \(H_0\bmod p\) let \(v(q)\in\{1,\dots,p-1\}\) be the least positive representative of \(H_0\overline q\bmod p\). For any interval \(I\subset[0,1]\) with arbitrary endpoints,
\[
\#\{q\in\mathcal Q_b: v(q)/p\in I,\ v(q)\equiv v_0\bmod M\}
=\frac{|I|}{M}\#\mathcal Q_b+O_{s,t,T,M,\kappa}(p^{15/16+\kappa}).\tag{4}
\]
Uniformity includes \(H_0\), which may depend on p, and \(v_0\). To prove it, expand the indicator of
\[
J=\{j\in\{0,\ldots,p-1\}:j/p\in I,\ j\equiv v_0\bmod M\}
\]
in additive Fourier series modulo p. It has \(|J|=p|I|/M+O(1)\), with a universal rounding constant. The nonzero Fourier coefficients are geometric sums with ratio \(e_p(-hM)\); their absolute values are bounded by
\[
\frac{1}{p|\sin(\pi h M/p)|}
 \ll\frac1{\min(j_h,p-j_h)},\qquad j_h\equiv hM\pmod p,\ 1\le j_h\le p-1.
\]
As h runs through \(1,\dots,p-1\), \(j_h\) permutes these residues, so the absolute sum is \(O(\log p)\). Zero frequency gives \((|J|/p)\#\mathcal Q_b\), and (3) bounds each nonzero moment with frequency \(hH_0\ne0\bmod p\). Choose its error exponent smaller than \(\kappa\) and absorb the logarithm. This proves (4). The possible residue 0 in J is harmless because \(v(q)\ne0\). Finally, by the fixed-modulus prime number theorem in arithmetic progressions,
\[
\#\mathcal Q_b=(t-s)\frac{p}{\varphi(T)\log p}(1+o(1)),\tag{5}
\]
uniformly over the finitely many reduced residues b.

## 3. Exact affine arithmetic parametrization

For every large X, the primes in the desired sector exceed all fixed absolute coefficients and prime divisors of \(a_1a_2m k_1k_2D\). Also \(p,q\gg X^{\tau_1}\), so
\[
p^2>a_1EX+|b_1|,\quad q^2>a_2EX+|b_2|,\quad
pq>a_2EX+|b_2|.\tag{6}
\]
We may always omit \(q=p\). In fact if p divides both forms then it divides \(a_1L_2(n)-a_2L_1(n)=D\), impossible for large p.

For any ordered primes \(p,q\ne p\) in the sector, with their desired residue restrictions, put
\[
H_0\equiv a_1^{-1}D\bmod p,\qquad v\equiv H_0q^{-1}\bmod p,\quad 1\le v<p.
\]
The inverses and nonzero representative exist for large p since \(p\nmid a_1Dq\). Define
\[
n=\frac{qv-b_2}{a_2}.\tag{7}
\]
The congruence
\[
qv\equiv a_2r+b_2\pmod{a_2m}\tag{8}
\]
is equivalent to n being an integer with \(n\equiv r\bmod m\), including arbitrary non-reduced r. In addition \(n\in(CX,EX]\) is precisely the condition
\[
(a_2CX+b_2)/(pq)<v/p\le(a_2EX+b_2)/(pq).\tag{9}
\]
A possible negative lower endpoint when \(C=0,b_2<0\) is harmless: intersect the interval with \([0,1]\). Upper endpoints are positive and uniformly tend to zero by (6).

For primes meeting (8) and (9), the integer n from (7) is at least \((q-|b_2|)/a_2\to\infty\), because \(v\ge1\). Both affine forms are therefore positive and at least 2. Also \(a_1qv\equiv D\bmod p\), hence
\[
a_2L_1(n)=a_1qv-D\equiv0\bmod p.
\]
Since \(p\nmid a_2\), p divides \(L_1(n)\). Equation (6) gives \(L_1(n)<p^2\), \(L_2(n)=qv<q^2\), whence their largest prime factors are exactly p and q. This proves sufficiency.

Conversely, a counted n admits \(v=L_2(n)/q\) with \(1\le v<p\) by (6), so \(a_1qv-D=a_2L_1(n)\) forces v to be the very representative above. All congruences and bounds are necessary. The map (7) between counted n and ordered prime pairs meeting (8),(9) is bijective, because p and q are uniquely recovered as their largest prime factors. This remains true even when one or both affine forms have nontrivial fixed content. The determinant hypothesis rules out p=q at the scales in use.

## 4. Counting each ratio bin

Set \(M=a_2m\), \(T=\operatorname{lcm}(M,k_2)\). As all fixed moduli are avoided by these primes, split q into its reduced residue \(b\bmod T\), retaining just the residues compatible with \(b\equiv u_2\bmod{k_2}\). There are exactly \(\varphi(T)/\varphi(k_2)\) such b. Indeed reduction from units modulo T onto units modulo \(k_2\) is surjective, by the prime-power decomposition: lift a unit at every prime dividing \(k_2\) to the larger power, and choose arbitrary units at all other primes dividing T. Therefore all fibers of this finite-group homomorphism have the same size. On each chosen b, condition (8) is precisely
\[
v\equiv b^{-1}(a_2r+b_2)\pmod M.\tag{10}
\]
No restrictions on the arithmetic gcd of \(a_2r+b_2\) are needed for (4).

Now choose any fixed finite partition of \([A,B]\) into bins \((s,t]\). In each bin \(sp<q\le tp\), bracket the interval (9) from below and above by intervals independent of q. The endpoints involving \(b_2\) may be negative if \(C=0\); to avoid any sign issue use the exact lower numerator \(U_0=\max(0,a_2CX+b_2)\) and upper numerator \(U_1=a_2EX+b_2>0\). Replacing the lower numerator by \(U_0\) makes no difference for \(v>0\). The sufficient interval is \((U_0/(sp^2),U_1/(tp^2)]\) made empty if reversed, and the necessary interval is \((U_0/(tp^2),U_1/(sp^2)]\). Their lengths satisfy
\[
|I^-|=\frac{a_2X}{p^2}[E/t-C/s]_++O_{s,t,b_2}(p^{-2}),\qquad
|I^+|=\frac{a_2X}{p^2}(E/s-C/t)+O_{s,t,b_2}(p^{-2}).\tag{11}
\]
All endpoints are in \([0,1]\) for large X by (6). The estimates follow from the 1-Lipschitz positive part and \(U_0=a_2CX+O_{b_2}(1)\), \(U_1=a_2EX+O_{b_2}(1)\).

For each p, apply (4) on all allowable residues b with (10) and these two interval bounds; then apply (5). The sum over b contributes the factor
\[
\frac{\varphi(T)/\varphi(k_2)}{M\varphi(T)}
=\frac{1}{a_2m\varphi(k_2)}.
\]
In combination with the \(a_2\) in (11), the lower and upper bin main terms, respectively, become
\[
\frac{(t-s)X}{m\varphi(k_2)p\log p}[E/t-C/s]_+,
\qquad
\frac{(t-s)X}{m\varphi(k_2)p\log p}(E/s-C/t).\tag{12}
\]
The errors per p are \(o(X/(p\log p))+O(1/(p\log p)+p^{15/16+\kappa})\). The small error is uniform as \(p\to\infty\) for the fixed finite bin and residue families. There is no loss from prescribing a p residue, because the reciprocal bound is uniform in all primes p and all nonzero frequencies, including the coefficient \(H_0\) varying with p.

Sum over \(p\equiv u_1\bmod{k_1}\) in \((X^{\tau_1},X^{\tau_2}]\). The fixed-modulus prime number theorem, by the same partial summation as in the consecutive result, gives
\[
\sum_{\substack{X^{\tau_1}<p\le X^{\tau_2}\\ p\equiv u_1\bmod{k_1}}}
 \frac{1}{p\log p}
=\frac{\tau_1^{-1}-\tau_2^{-1}+o(1)}
{\varphi(k_1)\log X}.
\]
With \(\kappa>0\) chosen so \(\tau_2(31/16+\kappa)<1\), the reciprocal error summed even over all primes \(p\le X^{\tau_2}\) is \(O(X^{\tau_2(31/16+\kappa)})=o(X/\log X)\). All remaining errors are \(o(X/\log X)\). The lower and upper sums in (12), after division by \(X/\log X\), therefore yield a bracket with the common prefactor \((\tau_1^{-1}-\tau_2^{-1})/[m\varphi(k_1)\varphi(k_2)]\) times sums
\[
\sum_{(s,t]}(t-s)[E/t-C/s]_+,\qquad
\sum_{(s,t]}(t-s)(E/s-C/t).
\]
Refining the finite partition after taking \(X\to\infty\), both tend to \((E-C)\log(B/A)\), as in the consecutive theorem. This proves (1).

For every fixed ratio interval the leading coefficient in (1) is positive, even after all of the imposed congruence restrictions. Choosing such intervals tending to any specified positive real, to zero, or to infinity and taking a diagonal sequence of sufficiently large X with \(C=1/2,E=1\) gives the asserted full limit-point result along the progression and with both prime residues fixed. The forms' positivity near finitely many small n is irrelevant.

## References and exact attribution

- M. A. Korolev and M. E. Changa, New Estimate for Kloosterman Sums with Primes, Mathematical Notes 108 (2020), 87–93, Theorem 1, DOI 10.1134/S0001434620070081; Russian original DOI 10.4213/mzm12693. The arbitrary-modulus reciprocal theorem and earlier reciprocal prime-sum techniques are fully credited.
- S. Kim, Two Remarks on the Largest Prime Factors of n and n+1, Journal of Integer Sequences 23 (2020), Article 20.10.1, Theorem 3 (prime-tuples conditional), https://cs.uwaterloo.ca/journals/JIS/VOL23/Kim/kim22.pdf.
- Z. Yang, Note on the largest prime factors of consecutive integers, arXiv:2610.23280v1, Theorem 1.7 and Section 5, https://arxiv.org/abs/2610.23280. Already near-one order \(X/\log X\) on both sides; below-square-root method, not the exact sector asymptotic.
- Companion: Consecutive largest prime factors: unconditional density of the ratio set and an exact logarithmic-sector asymptotic. Its main proof and source priority gate are separate from the present extension.

This companion contributes the exact affine-pair progression count and its joint residue constraints, not a new exponential-sum estimate, prime number theorem, or unrestricted ratio distribution. Fixed modulus and fixed form hypotheses are essential to the proof as given. In the proportional case the determinant may vanish and the large prime factors can coincide identically (e.g. equal forms), so the extension must exclude it. Independent cold proof and source checks requested.
