# The exact normal order of the forced rough reciprocal sum in Erdős Problem 460

Blake Stone — January 2, 2027

## Abstract

For the forced rough part of the greedy coprimality reciprocal sequence in Erdős Problem 460, we prove the exact normal order \(e^{-\gamma}\log\log n\), in mean absolute deviation as well as in probability on dyadic intervals. The result sharpens the previously reported density-one lower bound of Benson (January 2026); it does not claim the first such divergence theorem. The proof is elementary apart from classical uniform rough-number upper bounds and Mertens' theorem. The new ingredient is an exact, summable covariance identity for the profinite model of the roughness events. In fact the centered small-index reciprocal sum converges in distribution and in second moment to a well-defined, generally non-independent profinite random series. The full sum also has an explicit constant-order correction to its mean, expressed using the Buchstab function. This gives an alternative to invoking spectral large sieves for the normal-order result. The original pointwise question and the pointwise proper reciprocal subsum remain open.

## 1. Statement

For positive integers \(n\ge2\), with \(P^-(1)=+\infty\), put
\[
 I_a(n)=1_{\{P^-(n-a)>a\}},\quad
 F(n)=\sum_{1\le a<n}\frac{I_a(n)}a .
\]
Here \(\gamma\) denotes Euler's constant. For real \(X\to\infty\) let \(N_X\) be a uniform integer in \([X,2X)\), let \(L=\log\log X\), and let \(A_X=\lfloor X^{1/(1000L)}\rfloor\). Define
\[
 V(a)=\prod_{p\le a}(1-1/p),\qquad
 F_A(n)=\sum_{1\le a\le A}\frac{I_a(n)}a,\qquad
 \mu_A=\sum_{1\le a\le A}\frac{V(a)}a .
\]

**Theorem 1.**
\[
 \mathbb E\left|\frac{F(N_X)}{e^{-\gamma}\log\log X}-1\right|\to0.
 \tag{1}
\]
In particular \(F(n)/(e^{-\gamma}\log\log n)\to1\) in natural density. The same rough part is forced in both standard formulations of the truncated greedy sequence.

**Theorem 2.** Let \((Z_p)_p\) be independent uniform variables in \(\mathbb Z/p\mathbb Z\). Put \(J_a=1_{\{Z_p\ne a\bmod p\ \forall p\le a\}}\). Then
\[
 Y=\sum_{a\ge1}\frac{J_a-V(a)}a
 \tag{2}
\]
converges in \(L^2\) in increasing order of \(a\), and
\[
 F_{A_X}(N_X)-\mu_{A_X}\ \Rightarrow\ Y,\qquad
 \mathbb E (F_{A_X}(N_X)-\mu_{A_X})^2\to\mathbb E Y^2 .
 \tag{3}
\]
Moreover the mean-square error on truncating (2) after \(B\ge2\) is \(O(1/B)\). No independent summand assumption is made. The centered limiting law is for the specified growing truncation, not for \(F(n)\) centered to bounded precision. Theorem 3 below determines the full sum's constant-order centering in expectation.

For either greedy version, write \(S(n)\) for its reciprocal sum over selected \(0<a<n\), and \(R(n)\) for the portion for which \(n-a\) has a prime factor at most \(a\). Then \(S(n)=F(n)+R(n)\). In particular for density one in the usual quantitative sense, \(S(n)\ge(e^{-\gamma}-o(1))\log\log n\). Also
\[
 R(n)\le\sum_{p<n}1/p,\qquad
 e^{-\gamma}-o(1)\le \frac{S(n)}{\log\log n}
 \le e^{-\gamma}+1+o(1)
 \tag{4}
\]
in natural density. These inequalities do not determine a sharp normal order for \(S\), nor prove \(R(n)\to\infty\).

## 2. Exact structural forcing and covariance

The original question has two common formulations, according to whether the greedy admissibility test includes \(a_0=0\) or only begins at \(a_1=1\). For \(a<n\) with \(P^-(n-a)>a\), any earlier selected \(a'<a\), including zero if required, has \(0<a-a'\le a\). A common prime factor of \(n-a\) and \(n-a'\) would divide \(a-a'\), hence would be at most \(a\), which is impossible. Thus every such \(a\) is selected when the greedy rule scans it, in either version. This is the forcing lemma of Chojecki and Benson, not a new observation. The positive selected differences are pairwise coprime. For every selected proper term choose one prime \(p\mid n-a\) with \(p\le a\). Chosen primes of different terms are distinct, and \(1/a\le1/p\); this proves (4) once (1) is known.

For \(2\le a<b\), model expectations satisfy
\[
 \mathbb E(J_aJ_b)=V(a)V(b)C_a(b-a),
\]
where for integer \(d\)
\[
 C_a(d)=2\,1_{2\mid d}\!
 \prod_{2<p\le a}\left(1-\frac1{(p-1)^2}\right)
 \prod_{\substack{2<p\le a\\p\mid d}}\left(1+\frac1{p-2}\right).
 \tag{5}
\]
Indeed each \(p\le a\) excludes two distinct residues unless \(p\mid b-a\), when only one is excluded. The case \(p=2\) forces the parity factor. Primes in \(a<p\le b\) exclude one residue. Dividing the joint product by \(V(a)V(b)\) gives precisely (5). For \(a=1\), \(J_a=1\) deterministically.

Let \(Q_a\) be the product of primes \(2<p\le a\), \(c_a=\prod_{2<p\le a}(1-1/(p-1)^2)\), and define \(g(q)=\prod_{p\mid q}(p-2)^{-1}\) on divisors of \(Q_a\), including \(g(1)=1\). Expansion gives
\[
 C_a(d)=2c_a\sum_{q\mid Q_a}g(q)1_{2q\mid d}.
\]
Its complete-period mean is 1, since for each odd p,
\[
 (1-(p-1)^{-2})(1+(p(p-2))^{-1})=1.
\]
Counting multiples of \(2q\) in an arbitrary integer interval differs from the interval length divided by \(2q\) by at most one. Therefore, uniformly over all integer intervals \((u,v]\),
\[
 \left|\sum_{u<d\le v}(C_a(d)-1)\right|
 \le 2c_a\sum_{q\mid Q_a}g(q)
 \ll\prod_{2<p\le a}(1+1/(p-2))\ll\log(2a).
 \tag{6}
\]
The last product differs from \(\prod_{p\le a}(1-1/p)^{-1}\) by a bounded factor, because the local ratios are \(1+O(p^{-2})\); Mertens' product theorem gives the asserted bound.

Write \(w_b=V(b)/b\), a nonincreasing positive sequence with \(w_b\ll1/(b\log(2b))\). Abel summation in \(b\), using (6) and monotonicity, gives for every \(a<B\)
\[
 \left|\sum_{a<b\le B}w_b(C_a(b-a)-1)\right|
 \ll \log(2a) w_{a+1}\ll 1/a. \tag{7}
\]
The same bound holds if the upper endpoint is infinity by convergence from the bounded partial sums. For \(B_2>B_1\ge2\) the variance of the centered model sum on \(B_1<a\le B_2\) is its diagonal variances plus twice the ordered covariance sum:
\[
 \begin{split}
 \mathbb E\left(\sum_{B_1<a\le B_2}(J_a-V(a))/a\right)^2
 &\le\sum_{a>B_1}a^{-2}
    +2\sum_{a>B_1}w_a\,O(1/a)\\
 &\ll 1/B_1 .
 \end{split}
 \tag{8}
\]
The upper bound uses the absolute value of the inner sum in (7), not the sum of absolute individual covariances. It is uniform in the endpoint \(B_2\). Hence the increasing partial sums in (2) form an \(L^2\)-Cauchy sequence, with centered limit and error (8). In particular the variances of all centered model partial sums are uniformly bounded. This is the central new covariance calculation.

## 3. Elementary uniform moment transfer on the growing cutoff

We give a direct Bonferroni argument rather than require a uniform fundamental lemma of sieve theory. The cutoff \(A=A_X\) eventually satisfies \(A<X\); thus all the \(I_a(n)\) are defined for \(a\le A\) throughout the dyad.

For any one or two indices \(a,b\le A\), the joint roughness event is that \(n\) avoids a specified set \(\mathcal R_p\) of residues modulo each prime \(p\le A\); if neither index tests \(p\), it excludes no residue. Put \(\nu_p=|\mathcal R_p|\in\{0,1,2\}\). For the independent model \(Z_p\), the joint probability is \(\prod_p(1-\nu_p/p)\); for \(n=N_X\), the finite inclusion-exclusion terms have exactly the same main terms. For a subset \(D\) of \(j\) primes, the simultaneous excluded-residue event is a union of \(\prod_{p\in D}\nu_p\) classes modulo \(\prod_{p\in D}p\). Counting in the integer dyad of size \(M_X=X+O(1)\) gives absolute error at most \(\prod_{p\in D}\nu_p/M_X\). This statement holds also for modulus larger than the dyad, and for \(\nu_p=p\). If the same index is repeated, use its single event.

Set \(H=\log\log X\). Let \(r\) be the largest even integer at most \(100H\). The order-\(r\) and order-\((r+1)\) Bonferroni sums sandwich the exact probability, both in the model and in the arithmetic dyad. Their model difference is
\[
 \sum_{|D|=r+1}\prod_{p\in D}\frac{\nu_p}{p}
 \le \frac{(\sum_p\nu_p/p)^{r+1}}{(r+1)!}.
\]
By the prime reciprocal Mertens estimate, \(\sum_p\nu_p/p\le2\log\log A+O(1)\le3H\) for large \(X\). Since \(r+1\ge99H\) eventually, Stirling's elementary inequality \(k!\ge(k/e)^k\) bounds the last display by \((3e/99)^{99H}\le(\log X)^{-200}\). On the arithmetic side the aggregate rounding error in either low-order sum is bounded by
\[
 M_X^{-1}\sum_{j\le r+1} \binom{\pi(A)}j 2^j
 \le M_X^{-1}(r+2)(2A)^{r+1}\ll X^{-4/5}.
\]
Indeed \(\log A\le\log X/(1000H)\), so \((r+1)\log(2A)\le(0.101+o(1))\log X\). Both bounds are uniform in the index choices. Thus for a single or pair of indices at most \(A\),
\[
 |\Pr_X(I_a=1)-\Pr(J_a=1)|+
 |\Pr_X(I_aI_b=1)-\Pr(J_aJ_b=1)|
 \ll (\log X)^{-100}. \tag{9}
\]
The separate terms are understood with their respective index choices. This uses no lower bound on the joint model probability and is harmless even for parity-obstructed pairs.

Multiply single-index errors by \(1/a\), pair errors by \(1/(ab)\), and sum. Since \(\sum_{a\le A}1/a\ll\log X\), the resulting uniform mean and second-moment errors are \(o(1)\) for any interval of indices inside \([1,A]\). The centered errors using deterministic \(V(a)\) are also \(o(1)\): expansion adds at most twice the same single-event weighted error multiplied by \(\sum_{a\le A}V(a)/a\le O(\log X)\). Thus uniformly over \(2\le B<A\),
\[
 \mathbb E_X\left(\sum_{B<a\le A}(I_a(N_X)-V(a))/a\right)^2
 \ll 1/B+o(1). \tag{10}
\]
The same argument transfers the whole centered partial sum's second moment with an \(o(1)\) error.

For fixed \(B\), the joint vector \((I_a(N_X))_{a\le B}\) depends only on \(N_X\bmod\prod_{p\le B}p\). Its law converges in total variation to the exact CRT model \((J_a)_{a\le B}\) because the modulus is fixed as \(X\to\infty\). To prove weak convergence in (3), take any bounded Lipschitz test function. The expectation error on replacing either long sum by its fixed-\(B\) sum is at most its Lipschitz constant times the square root of (8) or (10). First send \(X\to\infty\), then \(B\to\infty\). This proves the stated convergence in distribution. The second moment assertion follows directly from the uniform pair transfer and \(L^2\) convergence of the model. The centered arithmetic expectations tend to zero as well.

## 4. The full normal order

Mertens' product theorem yields \(V(a)\sim e^{-\gamma}/\log a\). By integral comparison and summation with the asymptotic relative error (no rate needed),
\[
 \mu_A=e^{-\gamma}\log\log A+o(\log\log A).
\]
Our specified cutoff satisfies \(\log\log A=\log\log X-\log(1000\log\log X)+o(1)\sim\log\log X\). Equation (9), the bounded model variance and Cauchy–Schwarz give
\[
 \mathbb E_X|F_A(N_X)-\mu_A|\ll1.
 \tag{11}
\]

It remains to control the deleted tail in mean. We use the standard uniform upper bound for rough numbers
\[
 \Phi(Y,z):=\#\{1\le m\le Y:P^-(m)>z\}\ll \frac Y{\log z},
 \quad 2\le z\le Y .
 \tag{12}
\]
For completeness, the usual upper-bound sieve yields this for \(2\le z\le\sqrt Y\); when \(z>\sqrt Y\), only \(1\) and primes can occur, and the elementary prime counting upper bound gives (12) since \(\log z\le\log Y\). This is the classical bound, not a short-interval rough-number asymptotic. A direct modern reference is Fan, *Numerically explicit estimates for the distribution of rough numbers*, arXiv:2306.03347, whose uniform de Bruijn formula, with bounded Buchstab function, also gives (12); only (12) is required.

For a fixed \(A<a<2X\), the count of dyadic \(n>a\) with \(P^-(n-a)>a\) is bounded by \(\Phi(2X,a)\), simply by the injection \(n\mapsto n-a\). Thus the nonnegative omitted part satisfies
\[
 \begin{split}
 \mathbb E_X[F(N_X)-F_A(N_X)]
 &\ll \sum_{A<a<2X}\frac1{a\log a}\\
 &\ll \log\log(2X)-\log\log A+1\\
 &\ll \log\log\log X+1=o(\log\log X).
 \end{split}
 \tag{13}
\]
Combining (11), (13), and the asymptotic of \(\mu_A\) proves (1). On the dyad, \(\log\log n=\log\log X+O(1/\log X)\) uniformly, so (1) is equivalent to its version with the random denominator \(\log\log N_X\).

For any fixed \(\epsilon>0\), Markov's inequality gives exceptional probability \(o(1)\) on every dyad. To convert to natural density, partition \([1,T]\) into backwards dyads \([T/2^{j+1},T/2^j)\). For any fixed integer \(J\), the first \(J\) exceptional proportions tend to zero as \(T\to\infty\), and the remaining interval is of length \(T2^{-J}+O(1)\). Then let \(J\to\infty\). This proves natural-density convergence, and, by the standard diagonal selection of tolerances tending to zero, the density-one formulation with an \(o(1)\) relative error. The proper bound in Section 2 and Mertens' reciprocal estimate prove (4).

Note that the full omitted tail in (13) need not have bounded expectation; the assertion about centered fluctuations is deliberately restricted to \(A_X\). No claim of a bounded-centered full sum or an all-\(n\) pointwise lower bound follows from this proof.


## 5. Exact second-order mean

The full, untruncated sum also has a finite constant-order centering in expectation. This is a statement about the mean only; it is not a transfer of the centered fluctuation law to the full sum.

**Theorem 3.** Let \(\omega\) denote Buchstab's function, equal to \(1/u\) on \(1\le u\le2\), and satisfying \((u\omega(u))'=\omega(u-1)\) for \(u>2\). Define the convergent constants
\[
 C_M=\lim_{B\to\infty}\left(\sum_{a\le B}\frac{V(a)}a
                         -e^{-\gamma}\log\log B\right),\qquad
 C_\omega=\int_1^\infty \frac{\omega(u)-e^{-\gamma}}u\,du .
\]
Then
\[
 \mathbb E_X F(N_X)=e^{-\gamma}\log\log X+C_M+C_\omega+o(1).
 \tag{14}
\]

Indeed the standard quantitative Mertens product estimate \(V(a)=e^{-\gamma}/\log a+O(1/(\log a)^2)\) for \(a\ge2\), and the summable error between \(\sum_{2\le a\le B}1/(a\log a)\) and \(\int_2^B dx/(x\log x)\), give existence of \(C_M\). The classical convergence \(\omega(u)=e^{-\gamma}+O(u^{-u/2})\), explicitly stated with its reference to Tenenbaum, Corollary III.6.5, in Fan arXiv:2306.03347v6, printed p.2, gives absolute convergence of \(C_\omega\). We only need this classical convergence and the elementary globally bounded Lipschitz constant of \(\omega\) on \([1,\infty)\): it is bounded there, and the displayed differential equation and formula on \([1,2]\) bound its derivative on each successive interval. Continuity joins the intervals.

The uniform numerical de Bruijn estimate of Fan, actual v6 Corollary 1.2, states unconditionally for all \(Y\ge z\ge2\),
\[
 |\Phi(Y,z)-Y\mu_z(v)|\le
 4.434084\,Y(\log z)^{-3/4}
 \exp\!\left(-\sqrt{\log z/6.315}\right),\quad
 v=\log Y/\log z,\quad
 \mu_z(v)=\int_1^v z^{t-v}\omega(t)\,dt .
 \tag{15}
\]
This is precisely the model using the same convention \(P^-(1)=+\infty\); both endpoints in the formula are included. The uniformity \(Y\ge z\) is crucial and is enforced below.

Fix \(0<\epsilon<1/2\), and put \(A=A_X\), \(B=\lfloor X^{1-\epsilon}\rfloor\). For \(A<a\le B\) and all large \(X\), both \(Y_1=X-a\) and \(Y_2=2X-a\) are at least \(X/2>a\). Counting over integers in the real dyad \([X,2X)\) gives the difference \(\Phi(Y_2,a)-\Phi(Y_1,a)\) up to an absolute error at most two, which accounts for strict versus weak endpoints. The possible value \(n-a=1\) is counted by the same function; it cannot occur on this middle range for large \(X\).

The change of variables \(s=(v-t)\log a\) gives
\[
 (\log a)\mu_a(v)=\int_0^{(v-1)\log a} e^{-s}
                                 \omega(v-s/\log a)\,ds
  =\omega(v)+O\big((\log a)^{-1}+a/Y\big).
\]
The error follows from the global Lipschitz bound and the discarded exponential integral. Also \(\log Y/\log a=\log X/\log a+O(1/\log a)\) for either \(Y_j\). In our middle range \(a/Y_j\le2X^{-\epsilon}\). Multiplying (15) by \(\log a/Y_j\), its error is at most
\[
 E(A)=4.434084\sup_{z\ge A}(\log z)^{1/4}
                         \exp(-\sqrt{\log z/6.315}) .
\]
This is \(o(1/\log\log X)\) at the specified \(A\), because \(\log A\sim\log X/(1000\log\log X)\). Subtracting the two estimates and dividing by the dyad length \(M_X=X+O(1)\), using \(Y_2-Y_1=X\), proves uniformly on this range
\[
 \mathbb E_X I_a(N_X)
 =\frac{\omega(\log X/\log a)}{\log a}
  + O\!\left(\frac{(\log A)^{-1}+2X^{-\epsilon}+E(A)}
                       {\log a}+X^{-1}\right).
 \tag{16}
\]
All constants may depend on fixed \(\epsilon\). In particular the weighted sum of the errors \(1/a\) times (16) is \(o(1)\): even the full sum \(\sum_{A<a\le2X}1/(a\log a)\) is \(O(1+\log\log\log X)\), and the \(X^{-1}\) remainder has sum \(O(\log X/X)\).

The Lipschitz bound on \(\omega\) also allows elementary sum-to-integral replacement for the middle main term:
\[
 \sum_{A<a\le B}\frac{\omega(\log X/\log a)}{a\log a}
 =\int_A^B \frac{\omega(\log X/\log t)}{t\log t}\,dt+o(1)
 =\int_{\log X/\log B}^{\log X/\log A}\frac{\omega(u)}u\,du+o(1).
\]
For the first equality, on each unit interval the absolute variation is bounded by a constant times the integral of \(t^{-2}((\log t)^{-1}+\log X/(\log t)^3)\); the total beyond \(A\) tends to zero. This bound follows directly from the product and Lipschitz rules, and does not assume smoothness at the integer junctions of \(\omega\). Write \(u_A=\log X/\log A\to\infty\), \(u_B=\log X/\log B\to1/(1-\epsilon)\).

For \(a\le A\), equation (9) transfers the mean with \(o(1)\) error, giving
\[
 \mathbb E_X F_A(N_X)
       =e^{-\gamma}\log\log A+C_M+o(1).
\]
For the omitted far range \(B<a<2X\), apply (12) exactly as in (13). This includes \(a\ge X\), dyadic endpoints with \(n-a=1\), and any \(n\le a\) which is simply discarded. The resulting positive contribution is bounded by
\[
 O\!\left(\sum_{B<a<2X}\frac1{a\log a}\right)
 =O\!\left(-\log(1-\epsilon)+o(1)\right).
\]
The absolute constant here is independent of \(\epsilon\), by the uniform bound (12). Combining the middle term and the small-index term, and using \(\log\log A=\log\log X-\log u_A\), shows that the difference between \(\mathbb E_X F(N_X)-e^{-\gamma}\log\log X\) and \(C_M+C_\omega\) has limiting absolute upper bound \(O(-\log(1-\epsilon))\): subtracting \(e^{-\gamma}\) from the middle integrand leaves the convergent \(C_\omega\) except for the tails at \(u>u_A\) and \(1\le u<u_B\), while the integral of the constant loses precisely \(e^{-\gamma}\log u_B\). The latter two low-end errors are \(O(-\log(1-\epsilon))\) by boundedness of \(\omega\). Finally send \(\epsilon\downarrow0\). This proves (14).

## 6. Exact source and prior scope

The two historical formulations are in P. Erdős, *Problems and results on combinatorial number theory* (1977), printed p.64, Eq. (9), [actual primary](https://www.renyi.hu/~p_erdos/1977-27.pdf), and P. Erdős–R. L. Graham, *Old and new problems and results in combinatorial number theory* (1980), printed pp.91–92, [actual primary](https://mathweb.ucsd.edu/~ronspubs/80_11_number_theory.pdf). Both statements were directly inspected. Modern problem number 460: https://www.erdosproblems.com/460 . The problem concerns the truncated reciprocal sum and two complementary subsums. Its unrestricted version is trivial because every \(a=n+p\) with prime \(p>n\) is admissible.

P. Chojecki, *Erdős Problem #460: a trivial divergence and a nontrivial truncated lower bound*, January 13, 2026, version 2, https://www.ulam.ai/research/erdos-460-v2.pdf . The forced rough identity and mean and subsequence assertions are credited. The printed proof of the mean lower bound restricts to \(a\in[N^{1/3},N^{1/2}]\); the reciprocal-log weight sum on that interval is bounded, so that particular range alone cannot give the displayed logarithmic-log lower bound. This issue is also documented by the Grand Challenge catalogue https://grandchallenge.ai/MATH-PROGRAMME/erdos/problems/0460/ . The present proof independently supplies the stronger exact mean and normal-order result. We do not claim discovery of that source's printed issue.

S. H. Benson, *Greedy Coprimality Sequences: A Density-One Divergence Theorem via Spectral Sieve Methods*, January 2026, actual primary manuscript https://erdos460paper.lovable.app/erdos460_SHB_011526final.pdf . Theorem 1.5 (printed p.3) and §4 establish a logarithmic-log density-one lower bound with a positive constant, through a reported spectral-sieve covariance argument on polynomial dyadic scales; this density-one divergence antecedent is explicitly credited. Our results are the exact leading constant, the explicit second-order full mean, the stronger mean-absolute-deviation convergence, and the centered \(L^2\) profinite model and growing-cutoff limit, derived by explicit summable covariance and elementary Bonferroni transfer. We make no first density-one claim, and need not assume that manuscript's spectral estimates.

The classical arithmetic inputs are the two Mertens estimates and the standard rough-number upper bound (12). The elementary identities, covariance cancellation, and Bonferroni transfer are supplied above. No deep sieve estimate, unproved uniform correlation principle, or prime-tuple conjecture is required. The original pointwise divergence and the proper-subsums divergence remain unresolved here.

Prior screen: latest live WRS (14,045 titles/records) and AIRR (5,303 records), January 2, 2027 at 01:31 UTC, exact greedy coprimality/rough reciprocal/#460 aliases yielded no duplicate. Actual Chojecki and Benson PDFs were directly inspected; the Grand Challenge entry was retrieved, and both prior scopes are incorporated. Exact current own-tree pin 9e683caa (as relayed by director) had no matching Number-Theory/460/GreedyCoprime/RoughReciprocal entry. Independent discovery and combinatorics cold reviews reconstructed the full 21,118-byte mathematical version including the second-order mean, with no gaps found. The subsequent changes are source-link and receipt only. Director independently reconstructed the complete proof, including grouped covariance, uniform Bonferroni transfer and the exact second-order mean, with no gap found. Final frozen source; no unrestricted pointwise or full centered fluctuation claim.
