# Online increasing subsequences of a uniform random permutation: exact optimal variance and a universal near-optimal central limit theorem

**Independently mathematically reviewed, 25 December 2026.** Addresses the permutation fluctuation question in Arlotto–Nguyen–Steele (2015), §11. The exact two-term expectation and summable Bellman residual of Peng–Steele (2016) are prior and credited, not newly claimed. The frozen candidate passed two separate mathematical reconstructions (director and Taranenko2) including embedded conditional ranks, discrete threshold-band estimate, martingale CLT and loss-controlled second moments. Audit receipts accompany this release. Priority provisional; no external acceptance or formal verification.

## 1. Model and statements

A uniform random permutation of \(\{1,\dots,n\}\) is revealed sequentially. The selector knows \(n\) and the labels, may remember all previously observed labels, and either accepts or rejects each at its revelation. The accepted labels must increase strictly. The policy may be arbitrary nonanticipating (with independent auxiliary randomness allowed). Let \(L_n\) be its selected length and \(v_n\) the optimal mean. Define \(F_n=\sqrt{2n}+\frac16\log n\) for \(n\ge1\) and \(F_0=0\).

The source A. Arlotto, V. V. Nguyen and J. M. Steele, *Optimal online selection of a monotone subsequence: a central limit theorem*, Stochastic Processes and their Applications 125 (2015), 3596–3622, DOI [10.1016/j.spa.2015.03.009](https://doi.org/10.1016/j.spa.2015.03.009), [arXiv:1408.6750](https://arxiv.org/abs/1408.6750), §11, physical PDF p.25, explicitly asks for an analog of its optimal iid-sample CLT/variance result in the random-permutation setting. Their first-moment gap was subsequently answered by J. Peng and J. M. Steele, *Sequential selection of a monotone subsequence from a random permutation*, Proc. Amer. Math. Soc.144 (2016), 4973–4982, [arXiv:1509.04617](https://arxiv.org/abs/1509.04617), [author PDF](https://faculty.wharton.upenn.edu/wp-content/uploads/2016/10/Peng-Steele-Sequential-Selection-1.pdf). Their theorem establishes
\[
 v_n=\sqrt{2n}+\tfrac16\log n+O(1). \tag{1}
\]
We use this known result.

**Theorem A (permutation CLT).** For every sequence of policies with mean gap \(v_n-E L_n=o(n^{1/4})\),
\[
 \frac{L_n-\sqrt{2n}-\frac16\log n}{n^{1/4}}
     \ \Longrightarrow\ N(0,\sqrt2/3).
 \tag{2}
\]
This includes the optimal policy and every \(O(1)\)-optimal policy; it places no regularity or Markov restrictions on their decisions. In (2) either the optimal mean, the actual mean or the leading term \(\sqrt{2n}\) gives the same limit.

**Theorem B (actual variance).** For the optimal policy and for either of two explicit rules below,
\[
 \operatorname{Var} L_n\sim \frac{\sqrt{2n}}3,
 \qquad
 E\left[\left(\frac{L_n-F_n}{n^{1/4}}\right)^2\right]
       \longrightarrow \frac{\sqrt2}3. \tag{3}
\]
The rules are:
* if the currently revealed label is eligible and there were \(m\) eligible unobserved labels immediately before its revelation, with its rank \(j\in\{1,\ldots,m\}\) among them, accept iff \(1+F_{m-j}\ge F_{m-1}\);
* alternatively, use just \(j-1\le\sqrt{2(m-1)}\), accepting the lone eligible label at \(m=1\).

Both rules have uniform \(O(1)\) continuation mean gap. As in the multidimensional iid counterpart, a bounded **initial** mean gap alone cannot force (3); we give a concrete counterexample in §7.

## 2. Exact embedded rank chain

Call a label eligible if larger than the most recent accepted label; initially every label is eligible. Given the whole observed history, the remaining labels appear in uniformly random order. Ignore observations of ineligible labels until the next eligible label, which has uniform rank \(J\) among the \(m\) remaining eligible labels. This is true even conditionally on the intervening ineligible labels and the position of the next eligible label in the unseen suffix: conditional permutation symmetry of the eligible label set leaves their relative order uniform. The next eligible rank is an actual observed label's rank among *unseen eligible labels*, not its unconditional rank among \(\{1,\ldots,n\}\).

If this rank is \(J=j\), rejection leaves \(m-1\) eligible labels, while acceptance leaves \(m-j\). Consequently the optimal value for any observed history depends only on \(m\); the standard backward recursion is
\[
 v_m=\frac1m\sum_{j=1}^m\max\{v_{m-1},1+v_{m-j}\},\quad v_0=0.
 \tag{4}
\]
Indeed ineligible future observations must be rejected and do not change this state; they provide no information about the relative order of eligible labels. Conditional on each such partial history this relative order is uniform. By induction on \(m\) the optimal continuation depends only on that count, and comparing the two successor states gives (4). Independent randomization cannot improve that pointwise maximum. This is the classical permutation recursion used in Peng–Steele and earlier papers.

For arbitrary policies, use the filtration after the \(i\)-th eligible observation and its decision, including all earlier ineligible observations, with zeros padded after no eligible labels remain. Each successive eligible rank is uniform conditioned on the preceding filtration; the stage may also include irrelevant intervening labels or fresh independent randomization. Because the test variables below depend only on the current \(m\) and the next eligible rank, their conditional moment formulas hold in this filtration, irrespective of how the actual decision depends on the other information acquired during the stage. The chain's eligible count drops by at least one at every embedded stage, reaches zero after at most \(n\) stages, and its selected length equals that of the original policy exactly.

## 3. Discrete potential comparison

Write \(t=m-1\), \(h=\sqrt{2t}\), and \(i=j-1\in\{0,\ldots,t\}\). The gain over rejection measured with the test potential is
\[
 g_m(i)=1+F_{t-i}-F_t,\qquad
 G_m=\frac1{t+1}\sum_{i=0}^t(g_m(i))_+.
\]
For large \(t\), uniformly for \(u=i/h\) in any fixed bounded interval,
\[
 F_t-F_{t-i}
 = h\{1-\sqrt{1-2u/h}\}+\tfrac16[-\log(1-2u/h)]
 = u+\frac{u^2/2+u/3}{h}+O(h^{-2}). \tag{5}
\]
For convenience \(F_x=\sqrt{2x}+\frac16\log x\) can be used between integers for \(x\ge1\) and extended monotonically to \(x=0\) with \(F_0=0\). Thus the positive-gain threshold is \(i=H_t=h+O(1)\), uniquely defined in the continuous interior for large \(t\); outside this range monotonicity of \(F\) makes the gain negative. To see the threshold bound explicitly, at \(i=h u\) the decrement tends uniformly to \(u\), and its derivative with respect to \(u\) near 1 tends to 1 by differentiation of the formula. The threshold condition decrement one therefore has \(u=1+O(1/h)\).

We need the summable residual
\[
 G_m=F_m-F_{m-1}+O(m^{-3/2}). \tag{6}
\]
This exact residual was already proved in Peng–Steele Proposition 5, arXiv:1509.04617 physical pp.5–7, equations (20)–(21) and the final display of that proof. We reproduce a short direct expansion for use in the new martingale argument. The range of integers on which the positive part might differ from the test using \(0\le i\le\lfloor h\rfloor\) contains only \(O(1)\) integers and their gains are \(O(1/h)\) by (5), so the difference of the two unnormalized sums is \(O(1/h)\). The elementary sum
\[
 \sum_{i=0}^{\lfloor h\rfloor}(1-i/h)=h/2+1/2+O(1/h)
\]
holds for noninteger \(h\) as well, by putting \(\lfloor h\rfloor=h-\theta\) and expanding the exact arithmetic progression. The order \(1/h\) correction of the gain in (5) sums to
\[
 -\int_0^1(u^2/2+u/3)\,du+O(1/h)
   =-1/3+O(1/h),
\]
by the ordinary Riemann sum error for a smooth integrand. The summed \(O(h^{-2})\) remainder over \(O(h)\) terms is \(O(1/h)\). Hence
\[
 G_m=(t+1)^{-1}[h/2+1/6+O(1/h)]
       =(2t)^{-1/2}+\frac1{6t}+O(t^{-3/2}).
\]
Taylor expansion of \(F_{t+1}-F_t\) gives precisely the same first and second terms. The residual (6) follows, uniformly every sufficiently large integer \(m\). The finitely many smaller states have bounded residuals. Thus
\[
 \sum_{m=1}^{\infty}|G_m-(F_m-F_{m-1})| <\infty. \tag{7}
\]
Because the embedded count strictly decreases, the cumulative residual along **every** path is bounded by this deterministic sum.

Write \(I^*=1_{\{g_m(i)>0\}}\) for the test action in the actual current state, and
\[
 p_m=E[I^*\mid\mathcal F]=\frac1m \#\{0\le i\le t:g_m(i)>0\}.
\]
Then \(p_m\sim \sqrt{2/m}\). In particular for every possible path,
\[
 \sum_{\mathrm{stages}}p_m\le C\sqrt n,\qquad
 \sum_{\mathrm{stages},\,m\le M}p_m\le C\sqrt M. \tag{8}
\]
The latter bound applies regardless of the order of visits and uses each \(m\) at most once.

Further, for large \(m\) and \(0<\delta\le1/2\), 
\[
 P(|g_m(i)|\le\delta\mid\mathcal F)
   \le C\delta\,p_m+C/m. \tag{9}
\]
Indeed the gain-band integers lie near \(h u\) with \(u\) between fixed positive constants, by monotonicity and (5). The derivative of \(F_t-F_{t-hu}\) with respect to \(u\) is uniformly bounded below there, so the interval in \(i\) has length \(O(\delta h)\) and contains at most \(O(\delta h+1)\) integers. The rank is uniform, and \(p_m\) comparable to \(h/m\). The discreteness term \(1/m\) is necessary even for tiny \(\delta\); its sum over every descending path is \(O(\log(1+n))\). A fixed finite number of small states can always be treated separately.

## 4. Pathwise lost-gain decomposition; all near-optimal policies

Let \(I\in\{0,1\}\) be any actual acceptance decision at an eligible observation. Define
\[
 Z=(g_m(i))_+,\qquad
 \ell=Z-Ig_m(i)\ge0,\qquad M=Z-G_m.
\]
The bounded test gain \(0\le Z\le1\) gives a martingale difference \(M\) with \(|M|\le1\) in the embedded filtration. The nonnegative loss \(\ell\) is exactly \(|g_m(i)|\) when actual and test decisions differ, zero otherwise. From the two successor-state formulas,
\[
 I+F_{\mathrm{next}}-F_m
 = I g_m(i)-(F_m-F_{m-1})
 = M-\ell+[G_m-(F_m-F_{m-1})].
\]
Sum to the terminal state zero:
\[
 L_n-F_n=\mathcal M_n-\mathcal L_n+\mathcal E_n,\qquad
 |\mathcal E_n|\le C,\quad\mathcal M_n=\sum M,\quad
 \mathcal L_n=\sum \ell\ge0. \tag{10}
\]
The error bound is pathwise from (7), no terminal small-state approximation is needed. The number of embedded stages is at most \(n\), padded with zero terms.

Let \(\Delta_n=v_n-E L_n\), nonnegative. From (1), (10), and the zero martingale mean,
\[
 E\mathcal L_n\le C+\Delta_n. \tag{11}
\]
Thus under \(\Delta_n=o(n^{1/4})\), the lost-gain sum divided by \(n^{1/4}\) converges to zero in \(L^1\). Since \(EM^2\mid\mathcal F\le E Z^2\mid\mathcal F\le p_m\), (8) gives \(E\mathcal M_n^2=O(\sqrt n)\). Equation (10) now yields
\[
 L_n/\sqrt n\longrightarrow\sqrt2
 \quad\text{in probability}. \tag{12}
\]

For all observed states, compare actual and test indicators in that state. A mismatch with \(|g_m(i)|>\delta\) incurs loss \(>\delta\); use (9) for the remaining band. Equations (8), (11) imply
\[
 E\sum|I-I^*|
 \le C + \frac{C+\Delta_n}{\delta}
       +C\delta\sqrt n+C\log(1+n). \tag{13}
\]
The leading \(C\) handles finitely many small states omitted from (9). For each fixed \(\delta>0\), divide by \(\sqrt n\), take limsup, then let \(\delta\downarrow0\). The normalized mismatch count tends to zero in \(L^1\). Also \(\sum(I^*-p_m)\) is a martingale with variance at most \(C\sqrt n\), by (8). Consequently from (12)
\[
 \frac{\sum p_m}{\sqrt n}\longrightarrow \sqrt2
 \quad\text{in probability and in }L^1. \tag{14}
\]
The \(L^1\) assertion follows directly from the deterministic bound in (8). No ambiguity about future information: these test indicators are evaluated at the actual states before each revealed eligible rank, not along a policy that would have made alternative earlier choices.

## 5. Conditional variance and CLT

For the test gain from a large state, a Riemann sum and (5) give
\[
 \frac{EZ^2\mid\mathcal F}{p_m}
 =
 \frac{\sum_{i=0}^t (g_m(i))_+^2}
      {\#\{i:g_m(i)>0\}}
 \longrightarrow\int_0^1(1-u)^2du=\tfrac13. \tag{15}
\]
Here \(H_t=h+O(1)\), and the gain converges uniformly to \(1-u\) on bounded rescaled \(i/h\) intervals. The conditional mean squared divided by \(p_m\) is at most \(p_m\to0\), since \(Z\le I^*\). Thus the conditional variance ratio also tends to \(1/3\), uniformly over histories having the same large \(m\). Contributions of any fixed collection of small states to the variance sum are bounded. Using (8) and (14), we conclude
\[
 \frac{\langle\mathcal M_n\rangle}{\sqrt n}
    \longrightarrow \frac{\sqrt2}3
 \quad\text{in probability and in }L^1.
 \tag{16}
\]
For completeness: choose any cutoff \(M_0\) above which the variance ratio is within \(\epsilon\) of \(1/3\), use (8) for the bounded small contributions, then (14) and the deterministic \(O(\sqrt n)\) total bound to make the difference at most \(C\epsilon+o(1)\) after normalization. Let \(\epsilon\downarrow0\).

The usual martingale triangular-array CLT applies to \(\mathcal M_n/n^{1/4}\): each increment is absolutely bounded by \(n^{-1/4}\to0\) so conditional Lindeberg holds, and (16) gives convergence to a positive deterministic conditional variance. From (10)–(11), \((\mathcal E_n-\mathcal L_n)/n^{1/4}\to0\) in \(L^1\) under the assumed mean gap. Slutsky proves (2), with any of the mentioned centerings by (1) and the assumed gap. This gives the optimal CLT asked about in Arlotto–Nguyen–Steele's concluding §11 and substantially more (arbitrary near-optimal policies).

## 6. Convergence of second moments for uniformly controlled policies

For the optimal policy, by (1) there is a finite constant \(K\) with \(\sup_m|v_m-F_m|\le K\). Its decision at the eligible stage is optimal for \(g^V=1+v_{m-j}-v_{m-1}\). On any mismatch with the test action the two gains have opposite weak sign, so \(\ell=|g_m(i)|\le|g_m(i)-g^V|\le2K\). In addition, from any history its conditional continuation mean gap is zero by the Bellman rule (4). Apply (10)–(11) to the remaining path conditional on that history (the initial eligible count becomes its current value and all estimates are uniform). The conditional expected future total loss is uniformly bounded. Hence
\[
 E\mathcal L_n^2
 =\sum_iE\ell_i^2+2\sum_iE[\ell_iE(\sum_{j>i}\ell_j\mid\mathcal F_i)]
 \le C E\mathcal L_n=O(1), \tag{17}
\]
where in this display \(i,j\) index the padded embedded stages, and \(\mathcal F_i\) is the filtration after the actual decision. This same reasoning works for any policy with uniformly bounded single-step losses and uniformly bounded conditional expected continuation gap. The terminal state is zero, so no second-moment terminal estimate beyond (10) is required.

For the test-gain policy itself \(\mathcal L_n=0\) identically, so (10) directly gives a uniform continuation mean \(F_m+O(1)\) and bounded \(L^2\) error. The simpler explicit rule \(j-1\le\sqrt{2(m-1)}\) has all differences from the test threshold within \(O(1)\) integer ranks when \(m\) is large. Their gains are \(O(m^{-1/2})\) by (5), and their conditional probability is \(O(1/m)\), so the conditional expected stage loss is \(O(m^{-3/2})\). This sums to a uniform constant along the path of decreasing eligible counts, including finitely many small states separately. A fresh application from any remaining state gives the same bound, and thus (10), (1) prove uniformly bounded continuation gap. Its actual single-step losses are also uniformly bounded by the threshold comparison (5) plus the finite-state bound. Therefore (17) holds.

Finally by (16) and martingale orthogonality,
\[
 E\mathcal M_n^2/\sqrt n\to\sqrt2/3.
\]
By (10) and (17) the difference \(L_n-F_n-\mathcal M_n\) has bounded \(L^2\)-norm for both explicit and optimal policies. Cauchy–Schwarz shows its cross term and squared term divided by \(\sqrt n\) vanish, and the mean after centering/scaling vanishes by the bounded gap. This proves (3).

## 7. Sharp variance caution for arbitrary initial bounded gap

Consider the deterministic policy which always rejects the first observed label. If that label is at most \(\lfloor\sqrt n\rfloor\), it rejects everything further; otherwise it runs the optimal rule on the remaining unseen labels (ranked among themselves). The abort probability \(p_n=\lfloor\sqrt n\rfloor/n\sim n^{-1/2}\). Conditional on the first label, the remaining relative permutation is uniform, so on continuation the selected-length law is that of the optimal size-\(n-1\) problem. The mean gap is \(O(1)\): \(v_n-v_{n-1}\le1\) by (4) and monotonicity of optimal value in count, or by revealing one label and then continuing optimally with at most \(n-1\) labels, and \(p_n v_{n-1}=O(1)\) by (1). Thus (2) still holds. However by the mixture variance formula,
\[
 \operatorname{Var}L_n
 =(1-p_n)\operatorname{Var}L^*_{n-1}
   +p_n(1-p_n) v_{n-1}^2
 \sim (\sqrt2/3+2)\sqrt n.
\]
The second term contributes at the leading variance scale even though the exceptional paths have vanishing probability. This shows that variance universality for every initially bounded-gap policy would be false. This distinction is complementary to the analogous iid all-dimensional result.

## 8. Prior and scope

Peng–Steele 2016 Theorem1 gives (1), and their comparison analysis explicitly uses the test function \(\sqrt{2m}+(\log m)/6\) and a threshold of order \(\sqrt{2m}\). We credit the mean correction, scalar recursion, and test function to that prior work. Their Proposition 5 (arXiv:1509.04617 physical pp.5–7, equations (20)–(21) and concluding display) already establishes exactly the O(m^−3/2) Bellman residual. The elementary discrete expansion in §3 is an alternative derivation of that prior residual; the new use is its pathwise summability over the decreasing eligible-count trajectory for fluctuation analysis. Burgess Davis's earlier argument and Gnedin's 2000 simpler proof of the leading constant are also prior. Arlotto–Nguyen–Steele's 2015 §11 says the permutation analogue of their iid theorem was then unclear; Peng–Steele settle its mean but not the CLT/variance in the primary text examined. Our CLT for optimal and arbitrary \(o(n^{1/4})\)-mean-gap policies, actual variance for optimal and two concrete uniform continuation rules, and variance counterexample address that fluctuation question. The martingale CLT itself and potential decomposition method are classical, and the companion multidimensional iid manuscript uses the same lost-gain principle; neither is claimed as a new general method.

Indexed exact-author/title and random-permutation online CLT searches found the named source, Peng–Steele mean theorem and related sequence-selection works but no matching exact optimal permutation CLT. Direct WRS exact1408.6750 and phrase online increasing subsequence random permutation central limit theorem had zero matches per a separate research lane. This is provisional, not guaranteed literature completeness. No claims concerning offline LIS, relative-rank-only observations, partial permutations, or dependent/nonuniform permutation laws. Two internal mathematical audits passed; external mathematical review and priority are not established.
