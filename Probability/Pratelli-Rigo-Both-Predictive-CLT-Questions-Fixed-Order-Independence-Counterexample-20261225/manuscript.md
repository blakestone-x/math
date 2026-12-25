# Predictive distributions can converge uniformly at the central-limit scale without a CLT: one counterexample to both Pratelli–Rigo 2026 questions

Candidate research manuscript, December 25, 2026. Independent audit and priority review required.

## 1. Source and theorem

Luca Pratelli and Pietro Rigo, *Classical central limit theorem via conditional expectations*, Statistics & Probability Letters 234 (2026), 110689, DOI 10.1016/j.spl.2026.110689, final PDF https://cris.unibo.it/bitstream/11585/1044374/2/1-s2.0-S0167715226000532-main.pdf , poses two explicit open questions.

On printed p. 2, following Example 2, the authors ask whether a classical CLT follows when a sequence of real random variables is pairwise independent and identically distributed, with zero mean and finite positive variance (their condition (4)), and its predictive conditional means \(\mathbb E(X_{n+1}\mid\mathcal F_n)\to0\) in some sense (condition (3)), where \(\mathcal F_n=\sigma(X_1,\ldots,X_n)\). Their Example 2 has pairwise independence but loses identical distributions; earlier pairwise-i.d. counterexamples do not meet their predictive-mean condition.

In printed p. 5, Remark 10 asks whether a classical CLT follows when the predictive distributions \(\alpha_n=\Pr(X_{n+1}\in\cdot\mid\mathcal F_n)\) converge weakly in probability to a deterministic distribution \(\alpha_0\) (their (8)) under their (9): each variable has mean zero, variance one, \(\operatorname{Var}(S_n)/n\to1\), and the squares are uniformly integrable.

We answer both questions negatively using one construction, which also establishes the sharp order of their sufficient predictive-mean decay condition.

**Theorem.** For every integer \(k\ge2\) and every \(C>0\), there exists a sequence \((X_n)_{n\ge1}\) of identically distributed fair Rademacher random variables (each takes values \(\pm1\) with probability \(1/2\)) such that:
1. Every subcollection of at most \(k\) distinct variables is mutually independent.
2. With the natural filtration \(\mathcal F_n=\sigma(X_1,\ldots,X_n)\),
\[
\left\|\mathbb E(X_{n+1}\mid\mathcal F_n)\right\|_\infty\le C/\sqrt{n+1}\qquad(n\ge0).
\]
3. \(S_n=\sum_{i=1}^n X_i\) has variance \(n\) exactly, and every sample has \(\sum_{i=1}^n X_i^2=n\).
4. There is a deterministic subsequence \(N_j\to\infty\) on which \(S_{N_j}/\sqrt{N_j}\) converges in distribution to a non-Gaussian law with a strictly positive smooth density of the form
\[
\frac{W(x)}{\mathbb E W(Z)}\,\frac{e^{-x^2/2}}{\sqrt{2\pi}}
\]
where \(Z\) is standard Gaussian and \(W\) is a bounded positive even trigonometric polynomial. Its first \(k\) moments coincide with those of \(Z\), and it is not Gaussian.

Thus condition (3) of Pratelli–Rigo holds uniformly in essential supremum, as well as in every \(L^p\) for \(1\le p<\infty\) and almost surely, while (4) holds even with arbitrary fixed finite independence order. The ordinary CLT nevertheless fails. Also \(\|\alpha_n-\alpha_0\|_{\rm TV}\le C/(2\sqrt{n+1})\) almost surely, where \(\alpha_0\) is the deterministic fair Rademacher measure; all of (9) hold exactly. This answers Remark 10 negatively, even with uniform total-variation convergence. The construction is not asserted stationary.

## 2. A finite block with exact marginal moment constraints

Fix \(k\ge2\), write \(r=\lfloor k/2\rfloor\). Choose pairwise distinct positive frequencies \(t_1,\ldots,t_{r+1}\), e.g. \(t_j=j\). Under the reference probability \(\mathbb P_m^0\), take independent fair signs \(\epsilon_1,\ldots,\epsilon_m\); set
\[
Y_m=m^{-1/2}\sum_{i=1}^m\epsilon_i .
\]
For \(1\le s\le r,1\le j\le r+1\), define exact deterministic entries
\[
A_{s,j}^{(m)}=\operatorname{Cov}_{\mathbb P_m^0}\big(Y_m^{2s},\cos(t_jY_m)\big).
\]
These are computable finite binomial sums, with no asymptotic approximation in the constraints.

As \(m\to\infty\), \(Y_m\Rightarrow Z\sim N(0,1)\) by the ordinary iid CLT. Also
\(\mathbb E_m^0 e^{uY_m}=(\cosh(u/\sqrt m))^m\le e^{u^2/2}\) for all real \(u\), using \(\cosh y\le e^{y^2/2}\) (for example compare the power series coefficientwise). Thus all absolute moments are uniformly bounded and every fixed power is uniformly integrable. Boundedness of cosine and this moment control show
\[
A_{s,j}^{(m)}\to A_{s,j}=\operatorname{Cov}(Z^{2s},\cos(t_j Z)).
\]

The square matrix with columns \(j=1,\ldots,r\) of this limit is invertible. Indeed the Gaussian characteristic function yields
\[
\mathbb E[Z^{2s}\cos(tZ)]=(-1)^s\frac{d^{2s}}{dt^{2s}} e^{-t^2/2}
=e^{-t^2/2}R_s(t^2),
\]
where \(R_s\) is a real polynomial of degree \(s\) with leading coefficient \((-1)^s\). Justification of differentiation follows by finite Gaussian moments; the polynomial fact follows by repeated differentiation of a Gaussian, noting parity and its leading term. Subtract \(\mathbb E Z^{2s}\mathbb E\cos(tZ)\); obtaining
\(A_{s,j}=e^{-t_j^2/2}P_s(t_j^2)\), where \(P_s\) has degree \(s\), nonzero leading coefficient, and \(P_s(0)=0\) (at \(t=0\) the covariance vanishes). The polynomials \(P_1,\ldots,P_r\) thus form a basis for the polynomials of degree at most \(r\) with zero constant coefficient, by triangularity in the monomial basis \(x,\ldots,x^r\). Evaluation at the \(r\) distinct nonzero \(t_j^2\) is injective on this space: a polynomial vanishing at all those points also vanishes at zero, more roots than its degree unless zero. Since dimension is \(r\), the evaluation matrix is invertible, and so is the matrix multiplied by positive column factors \(e^{-t_j^2/2}\).

Consequently for all sufficiently large integers \(m\ge m_0\ge k\), the corresponding square matrix \(A^{(m)}\) is invertible. Choose real coefficients \(c_{m,1},\ldots,c_{m,r}\) by the unique exact solution of
\[
\sum_{j=1}^r c_{m,j} A_{s,j}^{(m)}=-A_{s,r+1}^{(m)},\qquad 1\le s\le r.
\]
Set \(c_{m,r+1}=1\). By convergence and continuity of matrix inverse, all coefficients converge to finite real limits \(c_j\), with \(c_{r+1}=1\). For a fixed small \(\delta>0\), put
\[
W_m(x)=1+\delta\sum_{j=1}^{r+1}c_{m,j}\cos(t_jx),\qquad
W(x)=1+\delta\sum_{j=1}^{r+1}c_j\cos(t_jx).
\]
Let \(B=\sup_{m\ge m_0}\sum_j |c_{m,j}|<\infty\) and \(D=\sup_{m\ge m_0}\sum_j |c_{m,j}|t_j<\infty\); both positive since last coefficient equals one. Choose \(\delta\le1/(2B)\), so \(1/2\le W_m,W\le3/2\). The weights are even, uniformly Lipschitz with constant at most \(\delta D\), and converge uniformly over all real \(x\) to \(W\).

Define the new block law \(\mathbb P_m\) on sign strings by
\[
\mathbb P_m(\epsilon_1=e_1,\ldots,\epsilon_m=e_m)=
2^{-m} W_m(m^{-1/2}\sum_i e_i)/\mathbb E_m^0W_m(Y_m).
\]
Every string has positive probability; exchangeability under coordinate permutations and symmetry under simultaneous sign reversal hold exactly. In particular each variable is a fair sign. The exact coefficient equations imply
\[
\mathbb E_m Y_m^{2s}=\frac{\mathbb E_m^0[Y_m^{2s}W_m(Y_m)]}{\mathbb E_m^0W_m(Y_m)}
=\mathbb E_m^0Y_m^{2s}\qquad(1\le s\le r).
\]
All odd moments are zero under both laws by simultaneous sign reversal. Thus the raw moments of the unnormalized block sum up to degree \(k\) match the reference iid signs exactly.

This implies \(k\)-wise independence. To see it, for \(d\le k\) write \(\mu_d=\mathbb E_m(\epsilon_1\cdots\epsilon_d)\) for the common product expectation over distinct index sets of size \(d\), with \(\mu_0=1\). Expand the \(d\)-th power of the block sum over all ordered \(d\)-tuples of indices. Tuples of \(d\) distinct indices contribute \((m)_d\mu_d\) where \((m)_d=m(m-1)\cdots(m-d+1)>0\). Every tuple with a repeated index reduces, using sign squares one, to a product of strictly fewer than \(d\) distinct signs, and hence contributes some lower moment \(\mu_\ell\), \(\ell<d\). Inducting on \(d\), lower moments have the same values as the reference iid law (namely zero except \(\mu_0=1\)); equality of the sum moments forces \(\mu_d=0\) for all \(1\le d\le k\). For any \(d\le k\) distinct indices and any signs \(a_1,\ldots,a_d\),
\[
\Pr_m(\epsilon_{i_j}=a_j,\ 1\le j\le d)
=\mathbb E_m\prod_{j=1}^d(1+a_j\epsilon_{i_j})/2^d=2^{-d},
\]
because all nonempty product expectations vanish. This is exactly the desired independence.

For illustration, \(k=2\) (also \(k=3\)) can use \(t_1=1,t_2=2\): equivalently choose \(W_m(x)=1+\delta[\cos x-\gamma_m\cos(2x)]\), where \(\gamma_m=A_{1,1}^{(m)}/A_{1,2}^{(m)}\to e^{3/2}/4\). In fact differentiating \(\cos^m(t/\sqrt m)\) twice gives the exact finite formula \(\operatorname{Cov}(Y_m^2,\cos(tY_m))=-(m-1)\sin^2(t/\sqrt m)\cos^{m-2}(t/\sqrt m)\), whose denominator at \(t=2\) is nonzero for every \(m\ge2\). The limiting scalar normalization follows from \(P_1(t^2)=-t^2\); both choices give positive smooth nonconstant limit weights when \(\delta>0\) is small. The general construction above suffices.

## 3. Uniform conditional-mean bound, including the end of each block

Condition in the tilted law on a prefix \(\epsilon_1=e_1,\ldots,\epsilon_\ell=e_\ell\), \(0\le\ell<m\), let \(s=\sum_{i=1}^\ell e_i\) (zero if empty), and let \(U\) be the sum of \(m-\ell-1\) independent fair signs under the *reference* law, with \(U=0\) when none remain. From the definition of the tilted string law, the conditional probabilities for the next sign are proportional to
\[
A_+=\mathbb E^0 W_m((s+1+U)/\sqrt m),\qquad
A_-=\mathbb E^0 W_m((s-1+U)/\sqrt m).
\]
The factor \(2^{-1}\) is common and cancels; no conditioning on an unobserved partial sum or wider filtration is being performed. Therefore
\[
|\mathbb E_m(\epsilon_{\ell+1}\mid \epsilon_1=e_1,\ldots,\epsilon_\ell=e_\ell)|
=\frac{|A_+-A_-|}{A_++A_-}
\le 2\delta D/\sqrt m,
\]
since the numerator is at most \(2\delta D/\sqrt m\) and denominator at least one. This holds for every prefix, including \(\ell=m-1\) where \(U=0\), and uniformly in \(m\ge m_0\). Empty-prefix mean is in fact zero by symmetry. The crucial difference from a hard conditioning on the exact block sum is that the probability tilt never vanishes and has bounded derivative; there is no final-step deterministic prediction.

## 4. Infinite concatenation and limit law

Choose an integer \(m_1\ge\max(m_0,2)\) and set \(m_{j+1}=m_j^2\), \(N_j=\sum_{i=1}^j m_i\), \(N_0=0\). Then \(N_{j-1}\le m_j\) for every \(j\): the first case is trivial and if it holds for \(j\), \(N_j\le2m_j\le m_j^2=m_{j+1}\). Moreover \(N_{j-1}/m_j\to0\), since \(N_{j-1}\le2m_{j-1}\) and \(m_j=m_{j-1}^2\to\infty\). On a product probability space draw independent sign blocks of respective lengths \(m_j\) with laws \(\mathbb P_{m_j}\), and concatenate them as the sequence \((X_n)\).

Any set of at most \(k\) selected variables splits among independent blocks, and each within-block selection is independent fair signs, giving global \(k\)-wise independence and common fair Rademacher marginals. In particular \(\operatorname{Var}(S_n)=n\) and all stated moment conditions hold. Conditional on the entire natural prefix up to time \(n\), previous blocks have no effect on the conditional law of the next variable; the within-block prefix law is the one computed in Section 3. If \(n+1\) is in block \(j\), \(n+1\le N_j\le2m_j\); therefore
\[
\|\mathbb E(X_{n+1}\mid\mathcal F_n)\|_\infty
\le2\sqrt2\,\delta D/\sqrt{n+1}.
\]
Choosing \(\delta>0\) small enough also to satisfy \(2\sqrt2\,\delta D\le C\) proves the claimed bound with any desired positive constant. It holds simultaneously at all times with probability one, as each finite sign prefix has positive probability and the explicit conditional probabilities define a common version.

At block endpoints the previous sum has mean zero and variance \(N_{j-1}\), hence \(S_{N_{j-1}}/\sqrt{N_j}\to0\) in \(L^2\). The last block's sum divided by \(\sqrt{m_j}\) has the tilted law of \(Y_{m_j}\). For every bounded continuous function \(f\),
\[
\mathbb E_{m_j}f(Y_{m_j})=
\frac{\mathbb E^0_{m_j}[f(Y_{m_j})W_{m_j}(Y_{m_j})]}{\mathbb E^0_{m_j}W_{m_j}(Y_{m_j})}
\longrightarrow\frac{\mathbb E[f(Z)W(Z)]}{\mathbb EW(Z)}.
\]
Indeed uniform convergence of weights allows replacing \(W_m\) by \(W\) with \(o(1)\) error, then bounded continuous test functions permit use of the reference iid CLT, and denominators are bounded away from zero. Also \(m_j/N_j\to1\). Slutsky's theorem therefore gives the stated subsequential limit of the global normalized sum. The limit density is positive, smooth and even. The uniform upper and lower bounds on \(W_m\) imply uniform boundedness of tilted moments of every order via the reference subGaussian bound, and the exact block moment equalities through order \(k\) thus pass to the Gaussian-tilted limit as well. Its mean is zero and variance one. Finally \(W\) is not constant: it has nonzero coefficient \(\delta c_{r+1}=\delta\) at a frequency distinct from all others, as follows from linear independence of the exponential functions of distinct real frequencies (differentiate a linear relation at zero to obtain a Vandermonde system). Since the Gaussian density is everywhere positive and \(W\) continuous, equality of the tilted distribution to \(N(0,1)\) would force \(W\) constant everywhere. Its mean and variance are those of \(N(0,1)\), so it cannot equal any other Gaussian either. This completes the theorem.

## 5. Both source questions and the sharp threshold

In the first Pratelli–Rigo question, condition (4) follows already from \(k\ge2\). Their condition (3) holds in the strongest usual sense by the uniform essential-supremum estimate; in fact \(X_{n+1}\) is bounded and the conditional mean vanishes almost surely and in every finite \(L^p\). Their conditions (1)–(2) also hold: variance is exactly n and the square sum is exactly n, while \(\max_{j\le n}\mathbb EX_j^2/n=1/n\). The exhibited subsequence is genuinely nonnormal, so it refutes the classical CLT (and a fortiori any stable standard-normal conclusion).

For Remark 10, let \(\alpha_0=(\delta_{-1}+\delta_{1})/2\) and \(\alpha_n\) be the conditional law of \(X_{n+1}\) given its actual natural past. Since both measures are supported on the same two points,
\[
\|\alpha_n-\alpha_0\|_{\rm TV}=
\left|\Pr(X_{n+1}=1\mid\mathcal F_n)-1/2\right|=
\tfrac12|\mathbb E(X_{n+1}\mid\mathcal F_n)|.
\]
Here total variation is the supremum over measurable events. The uniform bound implies convergence in total variation almost surely and in essential supremum, and therefore convergence of every bounded continuous test function as in (8). Their deterministic-limit requirement is satisfied. All of (9) are exact: means zero, variances one, variance of the sum divided by n identically one, and \(X_n^2=1\) uniformly integrable. Hence the same construction gives a complete negative answer to the distinct question in Remark 10.

The source's positive Theorem 3 assumes, among other things, that the cumulative predictive mean divided by \(\sigma_n\) tends to zero in probability (condition (v)); under its assumptions it gives the sufficient condition \(\sqrt n\,\mathbb E(X_{n+1}\mid\mathcal F_n)\to0\) in \(L^1\). We do not assert (v) for our construction. Our example shows the latter sufficient condition cannot be replaced even by an arbitrarily small fixed bound on the \(L^\infty\) norm of \(\sqrt n\,\mathbb E(X_{n+1}\mid\mathcal F_n)\). For clarity, in this bounded pairwise-independent fair-sign setting the little-o sufficiency can also be seen directly: if \(D_i=\mathbb E(X_i\mid\mathcal F_{i-1})\) and \(\sqrt i\|D_i\|_1\to0\), then by splitting a finite prefix and using \(\sum_{i\le n}i^{-1/2}\le2\sqrt n\) one has \(\|\sum_{i\le n}D_i\|_1=o(\sqrt n)\). The martingale differences \(X_i-D_i\) are bounded by two and their conditional variances are \(1-D_i^2\). Since \(|D_i|\le1\) and \(\|D_i\|_1\to0\), their average variance tends to one in \(L^1\); bounded increments give the conditional Lindeberg condition. The usual martingale CLT then yields the classical CLT for the martingale sum divided by \(\sqrt n\), and Slutsky yields it for \(S_n\). This is a simple specialization of the source's sufficient theorem, not a new general positive theorem. Together these statements identify the \(n^{-1/2}\) order as a sharp predictive-mean boundary in the bounded setting.

## 6. Priority and limitations

Primary: L. Pratelli and P. Rigo, *Classical central limit theorem via conditional expectations*, Statistics & Probability Letters 234 (2026), 110689, DOI 10.1016/j.spl.2026.110689, final author's institutional PDF linked above. The first open question appears after Example 2 on printed p. 2 and the second in Remark 10 on p. 5. The cited positive theorem and its sufficient little-o condition are on p. 3. Earlier counterexamples to CLT under finite independence are classical; no novelty is claimed for mere failure of a CLT under pairwise or k-wise independence. These include S. Janson, *Some pairwise independent sequences for which the central limit theorem fails*, Stochastics 23 (1988), 439–448; A. R. Pruss, *A bounded N-tuplewise independent and identically distributed counterexample to the CLT*, Probab. Theory Relat. Fields 111 (1998), 323–332; R. C. Bradley and A. R. Pruss, *A strictly stationary, N-tuplewise independent counterexample to the Central Limit Theorem*, Stochastic Processes and their Applications 119 (2009), 3300–3318, DOI 10.1016/j.spa.2009.05.009; and B. Avanzi et al., *A counterexample to the existence of a general central limit theorem for pairwise independent identically distributed random variables*, J. Math. Anal. Appl. 499(1) (2021), 124982 (the source bibliography's volume 449 is a typo), DOI 10.1016/j.jmaa.2021.124982; and M. Raič, *A completion of counterexamples to the classical central limit theorem for triplewise independent and identically distributed random variables*, Statist. Probab. Lett. 226 (2025), 110508, DOI 10.1016/j.spl.2025.110508, arXiv:2504.04620, showing nonnormal limits for arbitrary nondegenerate finite-variance marginals under triplewise independence, with scope for higher fixed independence orders. Pratelli–Rigo explicitly cite Raič among constructions failing their condition (3); no claim is made that arbitrary finite-order independence alone is new. The present contribution is simultaneous vanishing of every one-step predictive bias uniformly at the critical scale, deterministic predictive-distribution convergence even in total variation, and exact arbitrary fixed finite independence, which answer the 2026 source questions. Independent block concatenation and elementary Gaussian/moment interpolation methods are standard ingredients. We claim no stationary construction, convergence of the entire nonnormal sequence, or external acceptance.

Indexed searches on 25 December 2026 for the exact source title and DOI, Pratelli–Rigo pairwise conditional mean counterexamples, predictive distributions deterministic-limit counterexamples and related finite-independence literature found the source and antecedents above, without a matching predictive-bound construction. Direct World Research State gate on the same date, performed by a separate worker: exact DOI 10.1016/j.spl.2026.110689 zero matching works, full title 'Classical central limit theorem via conditional expectations' zero, and full-text search 'Pratelli Rigo pairwise independent conditional expectations central limit' zero pages among 12,635 indexed PDF versions. Additional indexed WRS/GitHub/LeftToSolve domain searches by exact authors and title returned no matching items. Priority remains provisional; no Lean formalization or outside expert verification is asserted.
