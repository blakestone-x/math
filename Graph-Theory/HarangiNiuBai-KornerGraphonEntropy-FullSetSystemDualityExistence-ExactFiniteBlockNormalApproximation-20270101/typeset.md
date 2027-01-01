# Exact duality and the finite-block information spectrum of graphon entropy

Blake Stone — 1 January 2027

## Abstract

Harangi, Niu and Bai generalized Körner's graph entropy from finite graphs to graphons and arbitrary measurable set systems. Their 2023 paper asks whether the operational entropy always exists, whether the reciprocal-integrability hypothesis in their main theorem is necessary, and whether general random mixtures of sets confer an entropy advantage over countable mixtures. We settle these questions for every measurable set system, including infinite entropy and infinite chromatic number. The covering entropy exists for every fixed allowed error and equals both a minimum over the closed convex hull of indicator functions and an explicit antiblocking supremum. Countable mixtures achieve the same infimum as general compatible random mixtures. Finite chromatic number is necessary and sufficient for the finite-mixture infimum to be finite; no reciprocal square-integrability assumption is needed. For finite entropy the primal and dual optimizers coincide and are unique. We also give a finite-block information-spectrum sandwich yielding the exact Gaussian second-order coding law whenever the optimal information random variable has finite variance. No countable or general-mixture realization of the optimizer is required for this finite-block result. For actual graphons, however, every point of the closed hull is a compatible random mixture of independent sets. Finally, the supremum of entropy over absolutely continuous source distributions is always the logarithm of the fractional clique number, whether or not that number agrees with the countably supported fractional chromatic number.

## 1. Definitions and the exact historical questions

We use the model in Harangi–Niu–Bai [HNB], Definitions 2.3, 2.5–2.8. Let \((\Omega,\mathcal A,\pi)\) be any probability space, and let \(\mathcal I\) be any nonempty collection of its measurable sets. Every \(J\in\mathcal I\) is viewed as an allowable single-letter code class. For a positive integer \(\ell\), an allowable box is \(J_1\times\cdots\times J_\ell\) with \(J_i\in\mathcal I\). For \(0<\lambda<1\) let \(N_\ell(\lambda)\) be the least number of such boxes whose union has product probability at least \(1-\lambda\), with value \(+\infty\) if no finite cover reaches this probability.

For a measurable function \(a:\Omega\to[0,1]\), put
\[
 \phi(a)=\int_\Omega -\log a\,d\pi\in[0,+\infty].
\]
We use natural logarithms throughout. Changing the base makes the corresponding constant rescaling of every entropy and variance parameter. In particular a zero of \(a\) on a positive-measure set entails infinite entropy, but this is not the only way the integral can be infinite.

Write \(V\) for the set of finite convex combinations of indicators \(1_J\), and \(V_{\rm cnt}\) for the set of countable convex combinations. The set \(V_{\rm full}\) comprises the functions \(a(x)=\int 1_J(x)\,d\beta(J)\) for compatible probability laws on \(\mathcal I\). As in [HNB, Definition 2.6], compatibility means that \(\beta\) is a probability law on some sigma algebra on \(\mathcal I\) and the membership relation \(\{(J,x):x\in J\}\) is measurable for the completion of the product law \(\beta\otimes\pi\). Thus the integrals are understood almost everywhere. All functions below are identified modulo \(\pi\)-null sets. We use
\[
 C=\overline V^{\,L^1}=\overline V^{\,L^2},
 \qquad
 K=\left\{b:\Omega\to(0,1]\text{ measurable}:
       \int_J \frac{1}{b}\,d\pi\le1\ \ \forall J\in\mathcal I\right\}.
\tag{1}
\]
The equality of closures follows from \(0\le a\le1\), which holds for every element of either closure. The constant \(1\) lies in \(K\). Define the chromatic number \(\chi(\mathcal I)\) as the least size of a finite subfamily covering \(\Omega\) up to a null set, or \(+\infty\) if none exists.

The nonempty assumption excludes only the immediate degenerate system \(\mathcal I=\varnothing\), for which all operational and primal infima equal \(+\infty\) and the dual supremum is \(+\infty\); there is no primal minimizer in that empty system.

In the original paper [HNB], printed pp.7–8 Question 2.4 asks whether the operational entropy exists for all systems. Theorem 2.10 gives the lower and upper comparisons
\[
 \sup_{b\in K}\phi(b)\ \le\ 
 \liminf_\ell \ell^{-1}\log N_\ell(\lambda)\ \le\
 \limsup_\ell \ell^{-1}\log N_\ell(\lambda)\ \le\
 \inf_{V_{\rm full}}\phi\ \le\ \inf_{V_{\rm cnt}}\phi
 \ \le\ \inf_V\phi.
\tag{2}
\]
Theorem 2.15 (printed p.10) obtains equality under finite chromatic number and an additional \(1/a\in L^2\) hypothesis for the unique closed-hull minimizer. The authors immediately ask about removal of this reciprocal-integrability condition, formalizing it in Question 2.17. Conjecture 6.16 (printed p.25) asks for equality of the full and countable entropy infima in every system, and equality with the finite-mixture infimum when \(\chi<\infty\). Their Remark 2.16 also considers a bounded-away-from-zero full-mixture hypothesis. We will not assume any of these restrictions.

**Theorem A (universal exact entropy and duality).** For every nonempty measurable system and every \(0<\lambda<1\),
\[
 \boxed{\ \lim_{\ell\to\infty}\frac{\log N_\ell(\lambda)}{\ell}
 =\min_{a\in C}\phi(a)
 =\inf_{a\in V_{\rm cnt}}\phi(a)
 =\inf_{a\in V_{\rm full}}\phi(a)
 =\sup_{b\in K}\phi(b)=:H.\ }
\tag{3}
\]
The common value belongs to \([0,+\infty]\) and is independent of \(\lambda\). In particular the limit exists in the extended sense, including if finite coverings do not exist.

If \(H<\infty\), the minimizer \(a_*\in C\) is unique a.e., positive a.e., belongs to \(K\), and is the unique maximizing \(b\in K\). Moreover, for every \(a\in C\),
\[
 \int \frac{a}{a_*}\,d\pi\le1.
\tag{4}
\]
Thus no reciprocal moment hypothesis is required. The finite-mixture value is
\[
 \inf_{a\in V}\phi(a)=
 \begin{cases}H,&\chi(\mathcal I)<\infty;\\
 +\infty,&\chi(\mathcal I)=\infty.
 \end{cases}
\tag{5}
\]
In the finite chromatic case \(H\le\log\chi(\mathcal I)<\infty\).

The conclusions settle [HNB, Question 2.4 and Conjecture 6.16] and strengthen their Theorem 2.15 to arbitrary set systems. The finite-value answer to Question 2.17 is explicitly addressed in Section 4; the literal extended-real degeneracy is distinguished there.

**Theorem B (finite-block information spectrum).** In the finite-entropy case, let \(X_1,X_2,\ldots\) be independent with law \(\pi\) and write
\[
 Y_i=-\log a_*(X_i),\qquad S_\ell=\sum_{i=1}^{\ell}Y_i .
\tag{6}
\]
Let \(P_\ell(M)\) be the supremum of the product measures of unions of at most \(M\) allowable boxes, for positive integers \(M\). Then, for every \(\gamma>0\),
\[
\begin{split}
 \mathbb E[1-(1-e^{-S_\ell})^M] &\le P_\ell(M),\\
 P_\ell(M)&\le
       \Pr\{S_\ell\le\log M+\gamma\}+e^{-\gamma},\\
 P_\ell(M)&\ge
       (1-e^{-e^\gamma})\Pr\{S_\ell\le\log M-\gamma\}.
\end{split}
\tag{7}
\]
The use of a supremum does not assert that an optimum cover is attained. Every strict lower bound above the required success probability yields a finite cover.

If \(\sigma^2=\operatorname{Var}(Y_1)\in(0,\infty)\), then for every fixed \(0<\lambda<1\),
\[
 \log N_\ell(\lambda)=
 \ell H+\sigma\sqrt\ell\,\Phi^{-1}(1-\lambda)+o(\sqrt\ell),
\tag{8}
\]
where \(\Phi\) is the standard normal distribution function. If also \(\mathbb E|Y_1-H|^3<\infty\), the remainder in (8) is \(O_\lambda(\log(\ell+1))\), with constants depending on the law of \(Y_1\). If \(\sigma^2=0\), then
\[
 \log N_\ell(\lambda)=\ell H+O_\lambda(1).
\tag{9}
\]

These results apply in particular to the graphon entropy of [HNB], taking \(\mathcal I\) to be the family of independent sets, without any bound on the graphon's chromatic number. The graphon should not be confused with the different problem of Shannon entropy of a random graph sampled from a graphon.

## 2. Closed convex hull, compatible mixtures, and existence

The set \(C\) is a nonempty bounded norm-closed convex subset of the real Hilbert space \(L^2(\pi)\). It is weakly compact: a norm-closed convex set is weakly closed, and the Hilbert unit ball is weakly compact. These statements do not require separability of the probability space. If \(a_j\to a\) in \(L^2\), a subsequence converges pointwise almost everywhere. Fatou's lemma for the nonnegative function \(-\log\) on \([0,1]\) shows that \(\phi\) is norm lower semicontinuous. Its sublevel sets are convex, so \(\phi\) is also weakly lower semicontinuous. It therefore attains its minimum \(H_C\) over \(C\), allowing the value \(+\infty\).

If the minimum is finite, then any such minimizer is positive almost everywhere. It is unique because \(-\log\) is strictly convex on \((0,1]\). More explicitly, if two finite minimizers differ on a positive-measure set, strict pointwise convexity there, and the ordinary non-strict inequality elsewhere, imply a strictly smaller finite value at their arithmetic mean.

We record the closure relation
\[
 V\subseteq V_{\rm cnt}\subseteq V_{\rm full}\subseteq C.
\tag{10}
\]
The first two inclusions hold directly from the definitions; a countably supported law is compatible. For the last, let \(a(x)=\mathbb E_\beta 1_J(x)\) be a compatible mixture. Fubini's theorem gives, for every \(g\in L^2(\pi)\),
\[
 \int ga\,d\pi
 =\mathbb E_\beta\int_J g\,d\pi
 \le \sup_{J\in\mathcal I}\int_J g\,d\pi.
\tag{11}
\]
The integrand is integrable since \(\|g\|_1\le\|g\|_2\) and the membership indicator is bounded. Compatibility ensures that Fubini applies also when membership was only measurable in the completed product space, by replacing it by an integrable product-measurable version. Sections agree almost everywhere for \(\beta\)-almost every \(J\). Any failure of \(a\in C\) would contradict strict separation of a point and a closed convex set in the Hilbert space by a continuous linear functional: the right side of (11) is precisely the supremum of that functional over \(C\). This proves (10).

## 3. Countable fallback and entropy approximation

The main distinction between finite and countable mixtures is that a close \(L^1\) approximant need not be positive, and logarithmic entropy cannot be controlled just by norm distance. A countable fallback eliminates this obstruction without a finite cover assumption.

**Lemma 1.** If \(a\in C\) has \(\phi(a)<\infty\), there is \(c\in V_{\rm cnt}\) with \(\phi(c)<\infty\). Further, there are \(b_j\in V_{\rm cnt}\) with \(b_j\to a\) in \(L^1\) and \(\phi(b_j)\to\phi(a)\).

*Proof.* Since \(a>0\) a.e., choose a sequence \(v_j\in V\) with
\[
 \pi\{v_j<a/2\}\le2^{-j}.
\tag{12}
\]
To see this concretely, convergence to \(a\) in \(L^1\) implies convergence in probability. For each \(j\), choose a positive \(\delta_j\) with \(\pi(a\le\delta_j)<2^{-j-1}\), and then approximate in \(L^1\) so well that \(\pi(|v_j-a|>\delta_j/2)<2^{-j-1}\). Reducing the tolerances if needed gives (12).

Set \(T(x)=\min\{j\ge1:v_j(x)\ge a(x)/2\}\), with \(T=\infty\) when none exists. The event \(T>j\) is contained in \(\{v_j<a/2\}\), up to null sets, so \(T\) is finite a.e. and \(\mathbb E_\pi T\le1+\sum_{j\ge1}2^{-j}=2\). Define
\[
 c=\sum_{j\ge1}2^{-j}v_j\in V_{\rm cnt}.
\tag{13}
\]
Indeed, each \(v_j\) is a finite convex combination, and expanding the weighted countable union of those combinations preserves nonnegative coefficients summing to one. The term of index \(T\) supplies
\[
 c(x)\ \ge 2^{-T(x)}a(x)/2,\qquad
 -\log c(x)\ \le -\log a(x)+(T(x)+1)\log 2 .
\tag{14}
\]
The last expression is integrable, proving the first assertion.

Now fix \(0<\varepsilon<1\), take any \(u_n\in V\) tending to \(a\) almost everywhere and in \(L^1\) (a subsequence of approximations), and mix with this fallback:
\[
 b_{n,\varepsilon}=(1-\varepsilon)u_n+\varepsilon c\in V_{\rm cnt}.
\]
The functions \(-\log b_{n,\varepsilon}\) are nonnegative and bounded above by \(-\log c+\log(1/\varepsilon)\). For fixed \(\varepsilon\), dominated convergence therefore gives
\[
 \lim_{n\to\infty}\phi(b_{n,\varepsilon})
 =\phi((1-\varepsilon)a+\varepsilon c)
 \le (1-\varepsilon)\phi(a)+\varepsilon\phi(c).
\tag{15}
\]
As \(\varepsilon\downarrow0\) the right side tends to \(\phi(a)\); the opposite liminf follows from lower semicontinuity. Choosing a diagonal sequence of \(n\)'s also gives \(L^1\)-convergence to \(a\). \(\square\)

If \(H_C=\infty\), (10) already implies that both intermediate infima equal \(+\infty\). If \(H_C<\infty\), applying Lemma 1 at the minimizer and using (10) yields
\[
 H_C=\inf_{V_{\rm cnt}}\phi=\inf_{V_{\rm full}}\phi.
\tag{16}
\]
This proves the principal equality in Conjecture 6.16.

If \(r=\chi(\mathcal I)<\infty\), the average of a covering family of \(r\) indicators is an element \(c\in V\) with \(c\ge1/r\) a.e. In the approximation (15), using this finite fallback keeps every \(b_{n,\varepsilon}\) in \(V\) and proves \(\inf_V\phi=H_C\le\log r\). This is also the elementary argument of [HNB, Lemma 4.1], which we credit. Conversely, when \(\chi=\infty\), every finite union of sets in \(\mathcal I\) misses positive measure; every element of \(V\) vanishes on such a set and has infinite entropy. This proves (5) for the value \(H_C\), before making any operational comparison.

## 4. Exact optimality without reciprocal integrability

We give the elementary one-sided differentiation argument with its limit justified even when the alleged derivative might be infinite. This explicitly removes the extra hypothesis in [HNB, Lemma 4.3].

**Lemma 2.** Let \(D\) be any convex set of measurable \([0,1]\)-valued functions. If \(a\in D\) minimizes \(\phi\) over \(D\) and \(\phi(a)<\infty\), then for every \(v\in D\),
\[
 \int_\Omega \frac{v}{a}\,d\pi\le1 .
\tag{17}
\]

*Proof.* Put \(r=v/a\), which is well-defined and finite almost everywhere. For \(0<t\le1/2\), \(a_t=(1-t)a+tv\in D\), and \(a_t\ge(1-t)a\) ensures \(\phi(a_t)<\infty\). Optimality gives
\[
 0\le\frac{\phi(a_t)-\phi(a)}t
 =\int\frac{-\log(1+t(r-1))}{t}\,d\pi .
\tag{18}
\]
The integrand is integrable for each \(t\); this is the difference of two integrable logarithms. On \(\{r<1\}\) it is nonnegative, bounded above by \(-\log(1-t)/t\le2\), and converges pointwise to \(1-r\). On \(\{r\ge1\}\) its negative is \(\log(1+t(r-1))/t\), which increases as \(t\downarrow0\) to \(r-1\). Monotonicity follows from concavity of \(t\mapsto\log(1+t(r-1))\), since the function vanishes at \(t=0\). Dominated convergence for the first part and monotone convergence for the second show from (18) that
\[
 \int_{\{r\ge1\}}(r-1)\,d\pi
 \le \int_{\{r<1\}}(1-r)\,d\pi\le1.
\]
In particular the formerly possibly infinite integral is finite. Rearranging yields \(\int r\,d\pi\le1\). \(\square\)

Taking \(D=C,\ a=a_*\) proves (4), and choosing \(v=1_J\) for every \(J\in\mathcal I\) proves \(a_*\in K\) up to a null set. Any a.e. null modifications to make \(a_*(x)>0\) everywhere do not affect \(K\).

For the source Question 2.17 (a countable mixture \(a\) minimizing over the countable hull of its constituent sets, with \(\int_{J_1}1/a>1\)), Lemma 2 gives a negative answer as long as the minimum is finite: take the vertex \(v=1_{J_1}\). This holds for arbitrary convex domains, not just vertex-packing sets. No \(L^1\) or \(L^2\) moment assumption on \(1/a\) was used.

If the source is read literally as allowing an extended-real minimum \(+\infty\), there is a vacuous affirmative example. It is worth separating this from the finite-valued question because the original text did not explicitly include finiteness in Question 2.17. Take a countable probability space partitioned into singletons \(J_j\) of masses \(p_j>0\) with infinite Shannon entropy, for example \(p_j\propto1/(j(\log j)^2)\) for \(j\ge2\) and relabel indices. For any probability weights \(q_j\), the function equal to \(q_j\) on \(J_j\) has \(\phi=\sum p_j\log(1/q_j)=+\infty\). Indeed, aggregating all indices larger than \(m\) into one tail class reduces cross entropy (since each tail weight is at most the aggregate weight); the finite Gibbs inequality then lower bounds it by the entropy of that truncated partition, which tends to infinity. Thus every mixture minimizes the extended objective. Choosing \(0<q_1<p_1\) and distributing the remaining mass positively over the other indices gives \(\int_{J_1}1/a=p_1/q_1>1\). This is purely an infinite-value degeneracy, even though the sets cover the space, and is not a counterexample to Lemma 2.

## 5. Duality including infinite entropy

We first establish weak duality directly. For any \(b\in K\), linearity shows \(\int v/b\,d\pi\le1\) for each \(v\in V\). For any \(a\in C\), take a sequence from \(V\) converging almost everywhere to \(a\). Fatou's lemma gives
\[
 \int a/b\,d\pi\le1.
\tag{19}
\]
If \(\phi(a)<\infty\), then \(a>0\) a.e., and the pointwise identity \(-\log b=-\log a+\log(a/b)\) together with \(\log u\le u-1\) and (19) implies
\[
 \phi(b)\le\phi(a)+\int(a/b-1)\,d\pi\le\phi(a).
\tag{20}
\]
The expressions on the right are integrable; the inequality also proves finiteness of \(\phi(b)\). When \(\phi(a)=\infty\), weak duality is automatic.

If \(H_C<\infty\), Lemma 2 implies \(a_*\in K\), and (20) proves equality and attainment of the dual supremum. Uniqueness of the maximizing \(b\) is equally elementary. If \(\phi(b)=\phi(a_*)<\infty\), the logarithm \(\log(a_*/b)\) is integrable and has integral zero. Equation (19) and the pointwise nonnegative function \(u-1-\log u\), whose equality locus is \(u=1\), give
\[
 0\le\int(a_*/b-1-\log(a_*/b))\,d\pi\le0.
\]
Hence \(b=a_*\) almost everywhere. The primal and dual optimizers coincide, proving the full finite-valued claim.

We need separate treatment when \(H_C=\infty\) because there may be no positive, finite-entropy feasible point. For \(0<\varepsilon\le1\) minimize the regularized functional
\[
 F_\varepsilon(a)=\int -\log(a+\varepsilon)\,d\pi
 \quad\text{over }a\in C.
\]
This function is convex, Lipschitz in \(L^1\) with constant \(1/\varepsilon\), and bounded on \(C\), so by the same weak compactness argument choose a minimizer \(a_\varepsilon\). Differentiating along \((1-t)a_\varepsilon+t1_J\) is now legitimate with a bounded derivative; it gives
\[
 \int_J\frac{1}{a_\varepsilon+\varepsilon}\,d\pi
 \le\int\frac{a_\varepsilon}{a_\varepsilon+\varepsilon}\,d\pi
 =1-\varepsilon\int\frac{1}{a_\varepsilon+\varepsilon}\,d\pi .
\tag{21}
\]
Define \(b_\varepsilon=\min\{1,a_\varepsilon+\varepsilon\}\). This is admissible in the source's specified range \((0,1]\). On the set where \(a_\varepsilon+\varepsilon>1\), the increase in the reciprocal caused by this clipping is
\[
 1-\frac1{a_\varepsilon+\varepsilon}
 \le \frac{\varepsilon}{a_\varepsilon+\varepsilon},
\]
because \(a_\varepsilon\le1\). Elsewhere no increase occurs. The slack term in (21), integrated over the whole space, therefore covers the clipping increase on every \(J\). In particular \(b_\varepsilon\in K\) exactly, not merely after an asymptotic rescaling. Also
\[
 \phi(b_\varepsilon)\ge F_\varepsilon(a_\varepsilon)=:h_\varepsilon.
\tag{22}
\]

As \(\varepsilon\downarrow0\), \(h_\varepsilon\) increases to \(H_C\), in the extended sense. Here is the justification that is useful even when the limit is infinite: each \(h_\varepsilon\le H_C\). Suppose some finite real \(s<H_C\) satisfies \(h_\varepsilon\le s\) for all \(\varepsilon=1/j,\ j\ge1\). The nonempty weakly closed sublevel sets \(\{a\in C:F_{1/j}(a)\le s\}\) are nested weakly compact sets, so their intersection is nonempty. For a member \(a\) of the intersection, monotone convergence applied to \(-\log(a+1/j)+\log2\ge0\) gives \(\phi(a)\le s<H_C\), impossible. This proves the limit claim, by choosing such an \(s\) between any hypothetical finite limit and \(H_C\).

Together (20)–(22) prove
\[
 \sup_{b\in K}\phi(b)=H_C
\tag{23}
\]
even in the infinite case. In particular, in the infinite case there are bounded-away-from-zero dual functions with arbitrarily large but finite logarithmic integral. This observation will also prove the operational divergence independently of any finite-cover assumptions.

## 6. Operational covering entropy and the nonasymptotic sandwich

We give the elementary operational argument, crediting [HNB, Theorem 2.10 and its typical-set proof] for the earlier upper and lower comparison method. The new ingredients are exact universal duality, finite-block closed-hull approximation, and the matched information-spectrum bounds.

For any \(b\in K\) and box \(B=J_1\times\cdots\times J_\ell\), Tonelli's theorem gives
\[
 \int_B\prod_{i=1}^\ell\frac1{b(x_i)}\,d\pi^\ell(x)
     =\prod_{i=1}^\ell \int_{J_i}\frac1b\,d\pi\le1 .
\tag{24}
\]
All factors are finite; if some is zero the integral is zero by the iterated nonnegative integral. For a union \(U\) of at most \(M\) boxes, the corresponding integral is at most \(M\). Let \(S_\ell^{(b)}=\sum_i-\log b(X_i)\). Splitting \(U\) according to whether \(S_\ell^{(b)}\le\log M+\gamma\), we obtain
\[
 \pi^\ell(U)\le
 \Pr\{S_\ell^{(b)}\le\log M+\gamma\}+e^{-\gamma}.
\tag{25}
\]
Indeed on the complementary region in \(U\), the integrand of (24) exceeds \(M e^\gamma\), so its original probability is at most \(e^{-\gamma}\). This proves the upper half of (7) with \(b=a_*\).

For the converse, take any \(a\in C\), any sequence \(v_n\in V\) with \(\|v_n-a\|_1\to0\), and fix a positive integer \(M\). Represent \(v_n\) as a finite mixture of allowable indicators. Draw \(M\) independent random boxes, drawing each of their \(\ell\) coordinates independently from that finite distribution. A fixed \(x=(x_1,\ldots,x_\ell)\) has probability \(\prod_i v_n(x_i)\) of belonging to one random box. The expected union measure is therefore
\[
 \int\left[1-\left(1-\prod_i v_n(x_i)\right)^M\right]\,d\pi^\ell.
\tag{26}
\]
Every realization is an actual finite list of allowed boxes. Hence \(P_\ell(M)\) is at least (26). The product difference obeys
\[
 \left|\prod_i v_n(x_i)-\prod_i a(x_i)\right|
 \le \sum_i |v_n(x_i)-a(x_i)|
\]
by telescoping and the bounds \(0\le v_n,a\le1\). The function \(u\mapsto1-(1-u)^M\) is \(M\)-Lipschitz on \([0,1]\). Thus the difference of (26) from the same expression with \(a\) is at most \(M\ell\|v_n-a\|_1\to0\). No uniformity in the block length is needed for this argument: \(\ell,M\) are fixed while taking the closed-hull approximation, and the resulting supremum inequality holds exactly for every pair \((\ell,M)\).

When \(H_C<\infty\) use \(a=a_*\). The product \(\prod_i a_*(X_i)=e^{-S_\ell}\) almost surely, proving the first inequality of (7). On \(\{S_\ell\le\log M-\gamma\}\), \(M e^{-S_\ell}\ge e^\gamma\), and
\[
 1-(1-e^{-S_\ell})^M\ge1-\exp(-M e^{-S_\ell})
 \ge1-\exp(-e^\gamma).
\]
This gives the last inequality of (7). If the right side or the expectation in the first inequality strictly exceeds \(1-\lambda\), some finite-mixture approximation in (26) already exceeds \(1-\lambda\), hence some realized union does so. Equivalently this follows from the definition of a supremum with a strict margin. This handles precisely the case of a nonattained supremum.

The weak law of large numbers for the integrable \(Y_1\) gives \(S_\ell/\ell\to H_C\) in probability. In (25) with \(b=a_*\), taking \(\gamma=\ell\delta/2\), for any \(\delta>0\) all \(M\le e^{\ell(H_C-\delta)}\) have success probability tending to zero, uniformly over such \(M\) (if the upper bound leaves no integer \(M\ge1\), this assertion is vacuous). Taking \(M=\lceil e^{\ell(H_C+\delta)}\rceil,\gamma=\ell\delta/2\) in the third inequality of (7) gives success tending to one. This establishes the operational limit in (3), independently of \(\lambda\), when \(H_C<\infty\); if \(H_C=0\) the lower rate bound follows also from \(N_\ell\ge1\).

If \(H_C=\infty\), for any finite \(R>0\) equation (22) supplies a \(b=b_\varepsilon\in K\) with \(\phi(b)>R+1\) and \(-\log b\) bounded above by \(\log(1/\varepsilon)\) (take \(\varepsilon<1\)). Apply (25) with \(\gamma=\ell/2\) and \(M\le e^{\ell R}\). The weak law now gives success tending to zero uniformly over every such \(M\). Thus \(\liminf \ell^{-1}\log N_\ell(\lambda)\ge R\) for every \(R\), including when \(N_\ell(\lambda)=\infty\) on some lengths. This proves divergence to infinity and completes every equality in (3).

## 7. Gaussian correction and degenerate variance

Suppose \(H<\infty\) and \(0<\sigma^2=\operatorname{Var}(Y_1)<\infty\). Set \(z_\lambda=\Phi^{-1}(1-\lambda)\). By the classical independent identically distributed central limit theorem,
\[
 \frac{S_\ell-\ell H}{\sigma\sqrt\ell}\ \Rightarrow\ N(0,1).
\tag{27}
\]
For a fixed \(\delta>0\), let \(M_\ell^+\) be the ceiling of \(\exp(\ell H+\sigma\sqrt\ell(z_\lambda+\delta))\); \(H>0\) here because \(Y_1\ge0\) and has positive variance. The rounding error in the logarithm is \(o(1)\). Taking \(\gamma=\ell^{1/4}\) in the third inequality of (7) yields a lower limit at least \(\Phi(z_\lambda+\delta)>1-\lambda\). An actual cover thus exists with this \(M_\ell^+\) for all sufficiently large \(\ell\). For any \(M\) with \(\log M\le \ell H+\sigma\sqrt\ell(z_\lambda-\delta)\), the second inequality of (7) with the same \(\gamma\) gives an upper limit at most \(\Phi(z_\lambda-\delta)<1-\lambda\), uniformly over these \(M\). Combining and letting \(\delta\downarrow0\) proves (8).

For the asserted error bound when the third centered absolute moment is finite, the Berry–Esseen theorem gives an error at most \(C/\sqrt\ell\) in the distribution function in (27), uniformly in its argument. Take
\[
 \gamma_\ell=2\log(\ell+1),\qquad
 M_\ell^+=\left\lceil
  \exp(\ell H+\sigma\sqrt\ell z_\lambda+4\log(\ell+1))
  \right\rceil .
\]
The threshold \(\log M_\ell^+-\gamma_\ell\) is above \(\ell H+\sigma\sqrt\ell z_\lambda\) by at least \(2\log(\ell+1)\). Its standardized displacement is \(2\log(\ell+1)/(\sigma\sqrt\ell)\). The increase in \(\Phi\) is at least a fixed positive constant times this displacement for all large \(\ell\), because the Gaussian density at the fixed finite \(z_\lambda\) is positive. It dominates the \(C/\sqrt\ell\) Berry–Esseen error. The multiplicative failure correction \(\exp(-e^{\gamma_\ell})=\exp(-(\ell+1)^2)\) is still smaller. Hence the lower success bound is strictly above \(1-\lambda\) for large \(\ell\), proving the desired upper bound on \(\log N_\ell\). For the opposite direction, if \(\log M\le\ell H+\sigma\sqrt\ell z_\lambda-4\log(\ell+1)\), then the threshold \(\log M+\gamma_\ell\) is at least \(2\log(\ell+1)\) below the central quantile. The analogous decrease in \(\Phi\) dominates both the Berry–Esseen error and \(e^{-\gamma_\ell}=(\ell+1)^{-2}\); the upper success bound is strictly below \(1-\lambda\). This proves the stated \(O(\log(\ell+1))\) remainder, with no lattice assumption.

If \(\sigma^2=0\), then \(Y_i=H\) a.s. By (24) using \(b=a_*\), every box has original probability at most \(e^{-\ell H}\). Thus \(M\ge(1-\lambda)e^{\ell H}\) is necessary. Conversely, choose any fixed \(c>\log(1/\lambda)\); the first inequality of (7) applied to \(M=\lceil c e^{\ell H}\rceil\) gives
\[
 P_\ell(M)\ge1-(1-e^{-\ell H})^M
 \ge1-e^{-c}>1-\lambda.
\]
There is an actual cover. Since \(e^{\ell H}\ge1\), the upper logarithmic overhead is at most \(\log(c+1)\), while the lower is \(\log(1-\lambda)\). This proves (9), also at \(H=0\).

## 8. Exact compatible-mixture closure for graphons

The source also asks in Question 2.9 how the three mixture spaces and their closures are related. For arbitrary measurable systems we proved the general chain (10), and all three mixture spaces have closure \(C\) since they contain \(V\). The inclusions themselves can be strict. We now determine the strongest of these spaces exactly for graphons, with the source's precise compatibility requirement rather than just a formal barycenter.

**Theorem C.** Let \(W:\Omega^2\to[0,1]\) be a symmetric measurable graphon on any probability space, and let \(\mathcal I(W)\) consist of the measurable sets \(J\) on whose square \(W=0\) almost everywhere with respect to the product measure, as in [HNB, Definition 1.2]. Then
\[
 \boxed{V_{\rm full}(\mathcal I(W),\pi)
 =\overline{V(\mathcal I(W))}^{\,L^1}=C.}
\tag{28}
\]
In particular the closed-hull entropy optimizer of Theorem A, when finite, is realized by a compatible random independent set. This need not hold for countable mixtures.

*Proof.* One inclusion is (10). For the other, fix \(a\in C\), choose finite mixtures \(v_j\to a\) in \(L^2\), and let \(\mathcal A_0\subseteq\mathcal A\) be the sigma algebra generated by all the independent sets appearing among these countably many finite mixtures. The Hilbert space \(E=L^2(\Omega,\mathcal A_0,\pi)\) is separable, since the countable algebra generated by these sets is dense in measure in \(\mathcal A_0\), and its rational simple functions are norm dense. It is a closed subspace of \(L^2(\Omega,\mathcal A,\pi)\) (conditional expectation onto \(\mathcal A_0\) is the orthogonal projection, or use almost-everywhere subsequences). Thus \(a\in E\).

Consider the set
\[
 F=\left\{f\in E:0\le f\le1\ {\rm a.e.},\
    \int_{\Omega^2} W(x,y)f(x)f(y)\,d\pi(x)d\pi(y)=0\right\}.
\tag{29}
\]
It is weakly compact and weakly metrizable. To check compactness rigorously, the \([0,1]\) condition is norm-closed convex and hence weakly closed and bounded. The quadratic form in (29) is continuous for the weak topology on this bounded set: approximate \(W\) in \(L^2(\pi\otimes\pi)\) by finite linear combinations of products of indicators of measurable sets in the original space. These are dense because rectangles generate the product sigma algebra. Each associated quadratic integral is a sum of products of continuous linear functionals on \(E\), and the uniform approximation error is at most \(\|W-W_{\rm approx}\|_2\|f\|_2^2\). This establishes the claimed continuity and closedness. Weak metrizability of the bounded subset follows from separability of the Hilbert space. In particular, weak limits of independent-set indicators are supported on independent sets, a familiar graphon fact; see Hladký–Rocha [HR, Corollary 5], which proves a stronger version allowing varying graphons converging in cut norm.

The finite mixtures \(v_j\) are barycenters of finitely supported probability laws \(\nu_j\) on the weakly compact metric space \(F\). Probabilities on a compact metric space form a weakly sequentially compact family, so pass to a subsequence converging weakly to a Borel probability law \(\nu\). For every \(g\in E\), weak continuity of \(f\mapsto\langle f,g\rangle\) on \(F\) gives
\[
 \int_F\langle f,g\rangle\,d\nu(f)
 =\lim_j\langle v_j,g\rangle=\langle a,g\rangle .
\tag{30}
\]

We give the joint-measurability construction explicitly. Whenever \(D\subset E\) is a Borel subset for either its norm topology or the weak topology of a bounded weakly metrizable subset, its \(L^2\) classes admit a jointly measurable representative \(R(f,x)\) on \(D\times\Omega\) as follows. Choose once and for all a countable norm-dense family \((u_i)\) of measurable representative functions of \(E\). For each \(m\), select the least \(i=i_m(f)\) with \(\|u_i-f\|_2<2^{-m}\). This selection is Borel for the norm topology and also for the weak topology on a bounded subset, since norm-closed balls are weakly closed and norm-open balls are countable unions of such closed balls (with slightly smaller radii). The function \(u_{i_m(f)}(x)\) is jointly measurable by the countable choice. Define \(R(f,x)\) as its pointwise limit where this exists as a finite real number, and as zero elsewhere. For every fixed \(f\), choose any measurable representative of its class, and use Markov's inequality:
\[
 \sum_{m\ge1}\pi\{|u_{i_m(f)}-f|>2^{-m/2}\}
 \le\sum_{m\ge1}2^{-m}<\infty .
\]
The Borel–Cantelli lemma proves almost-everywhere convergence to that representative for every fixed \(f\). Thus the jointly measurable \(R\) represents every class. In the present applications we clamp it to \([0,1]\) where appropriate, preserving the represented class. All these representatives are \(\mathcal A_0\)-measurable in \(x\).

For \((f,t)\in F\times(0,1)\), with law \(\nu\otimes{\rm Leb}\), take the measurable level set \(J(f,t)=\{x:R(f,x)>t\}\), using the clamped representative. This set is independent: the integral of \(W\) over its square is bounded by \(t^{-2}\int W f\otimes f=0\). Its indicator class
\[
 L(f,t)=[1_{J(f,t)}]\in E
\]
is a Borel function of \((f,t)\) for the norm topology of \(E\). Indeed the squared distance of \(L(f,t)\) to every fixed representative \(u_i\) is a measurable integrated function, by joint measurability and Tonelli, and the balls about the countable dense family generate the norm Borel sigma algebra. Let
\[
 D=\{[1_J]\in E : J\text{ is a measurable independent set}\}.
\]
This is norm closed: an \(L^2\) limit of indicators is an indicator (use an almost-everywhere convergent subsequence), and the quadratic integral of \(W\) is norm continuous on the bounded family. Thus \(D\) is a closed separable metric space. The law of \(L(f,t)\) is a Borel probability law \(\theta\) on \(D\). By integration in \(t\), for each \(g\in E\),
\[
 \int_D\langle h,g\rangle\,d\theta(h)
 =\int_F\int_0^1\int_\Omega 1_{\{R(f,x)>t\}}g(x)\,d\pi(x)\,dt\,d\nu(f)
 =\int_F\langle f,g\rangle\,d\nu(f)
 =\langle a,g\rangle .
\tag{31}
\]
All integrals exist by \(|1_{\{R>t\}}g|\le|g|\in L^1\).

It remains to ensure that this law is compatible on the **actual collection of sets** in the source, not just a law on equivalence classes. Apply the representative construction again on \(D\) with its norm Borel sigma algebra and replace each representative \(R(h,x)\) by \(1_{\{R(h,x)>1/2\}}\). This yields a jointly measurable indicator representative for every \(h\in D\). Let \(J_h\) be the actual set it indicates. Since every \(J_h\) has the same indicator class as \(h\), it is an independent set by the almost-everywhere definition. The map \(h\mapsto J_h\) is injective as a map into actual sets: equal actual sets have equal indicator classes. Write \(\mathcal I_0=\{J_h:h\in D\}\subseteq\mathcal I(W)\).

Transport the Borel sigma algebra of \(D\) to \(\mathcal I_0\) under this bijection and transport the measure \(\theta\) to a probability on \(\mathcal I_0\). Extend to a sigma algebra on all of \(\mathcal I(W)\) by allowing arbitrary subsets of \(\mathcal I(W)\setminus\mathcal I_0\) along with the transported measurable subsets of \(\mathcal I_0\), and give the entire complement measure zero. On \(\mathcal I_0\times\Omega\) actual membership is jointly measurable by construction; its extension by zero to the full product is product-measurable. The difference between that extension and actual membership on \(\mathcal I(W)\times\Omega\) lies in the measurable product-null slab \((\mathcal I(W)\setminus\mathcal I_0)\times\Omega\). It is therefore measurable for the completed product law, precisely as required by [HNB, Definition 2.6]. Hence the transported probability law is compatible. Its measurable marginal membership function lies in \(E\) (use joint measurability with \(\mathcal A_0\)) and (31) says its inner product with every \(g\in E\) equals that of \(a\). Therefore this marginal is \(a\) a.e., proving \(a\in V_{\rm full}\). \(\square\)

Thus every closed-hull point has an actual compatible independent-set mixture for graphons, with no assumption on the graphon or separability of its original probability space. It is important here that [HNB, Definition 1.2] uses an almost-everywhere independence condition and [HNB, Definition 2.6] uses the completion of the product measure. We have used both exactly; the construction would not prove the same assertion for an arbitrary system of sets whose membership may fail to be invariant under null changes.

For illustration that \(V_{\rm cnt}\) can still be strictly smaller even for graphons, take a disjoint union of the finite shift graphs \(G_m\) for unbounded \(m\ge3\), where the vertices of \(G_m\) are ordered pairs \((i,j)\) with \(1\le i<j\le m\), and the edges are between \((i,j)\) and \((j,k)\) for \(i<j<k\). Give each vertex positive measure, for instance take a graphon on \([0,1]\) by allocating a positive interval to each vertex with all intervals disjoint and total length one. Graphon edges are exactly the complete blocks corresponding to shift-graph edges. A product random choice for each \(m\) of a uniformly random subset \(A_m\subseteq[m]\) gives the independent set of all pairs \((i,j)\) with \(i\in A_m,\ j\notin A_m\); no two consecutive pairs can both satisfy this condition. Every vertex is included with probability \(1/4\). These choices give an actual jointly measurable random independent set, since only countably many vertex intervals are involved. Alternatively, its marginal \(1/4\) lies in \(C\) by finite approximations, and (28) applies.

But the graphon's chromatic number is infinite. If a finite collection of \(r\) independent sets covers the graphon up to null sets, each vertex interval has some positive-measure intersection with one of them. Assigning such an index as the color of the vertex is a proper \(r\)-coloring of each \(G_m\), since a single independent set cannot meet both intervals of an edge in positive measure. In a proper \(r\)-coloring of \(G_m\), the outgoing color sets \(S_i=\{\operatorname{color}(i,j):j>i\}\), including \(S_m=\varnothing\), are pairwise distinct: for \(i<j\), the color of \((i,j)\) lies in \(S_i\) and cannot lie in \(S_j\) because of the edges to \((j,k)\). Hence \(m\le2^r\), impossible for all \(m\). No countable mixture can be bounded away from zero in this graphon: if its tail mass after finitely many terms is less than a fixed positive essential lower bound, the finite initial subfamily must cover up to null sets, a contradiction. This is the elementary finite-coverage argument also used in [HNB, Proposition 2.12]. Therefore \(1/4\in V_{\rm full}\setminus V_{\rm cnt}\).

For a general measurable system, the further inclusion \(V_{\rm full}\subseteq C\) may be strict. Give \(\Omega=\mathbb N\) positive atom masses summing to one, and let \(\mathcal I\) be the collection of finite subsets. The indicators of \(\{1,\ldots,n\}\) tend to the constant \(1\) in \(L^1\), so \(1\in C\). If a compatible random finite set had marginal \(1\), then each integer, an atom of positive measure, would belong to it with probability one. Countable intersection implies that the set contains all integers with probability one, impossible for finite sets. For rigorous measurability of these point-membership events, compatibility on the product with a positive-measure atom gives measurability in the completed marginal law at that atom, and we may complete the law before taking the countable intersection. Finally \(V\subsetneq V_{\rm cnt}\) is already witnessed by the countable system of singletons with all positive atom masses: a mixture allocating positive weight to every singleton is not finitely supported. These examples explain why the precise closed-hull formulation of (3) is useful for arbitrary systems. Theorem C resolves the graphon case of the source mixture-space relationship; it does not posit an unsupported equality of the spaces for completely arbitrary systems.

## 9. Exact maximum over source laws and the fractional clique number

The paragraph after [HNB, Theorem 5.5, printed p.18] explicitly asks to understand the supremum of graphon or set-system entropy over all source distributions absolutely continuous with respect to a given base measure, in the case where the fractional clique number is less than the (countably supported) fractional chromatic number. We settle this too.

Fix a base probability measure \(\mu\) on \((\Omega,\mathcal A)\), and the same nonempty measurable set system \(\mathcal I\). For the following formulas closures are taken with respect to \(\mu\) unless otherwise indicated. Define the fractional clique number in its intended standard sense:
\[
 \omega=\sup\{\nu(\Omega):\nu\ll\mu,\ \nu\text{ a finite nonnegative measure},
                             \ \nu(J)\le1\ \forall J\in\mathcal I\}.
\tag{32}
\]
Equivalently \(\nu=g\,\mu\) with \(g\in L^1(\mu)\) nonnegative and the indicated integral constraints. This fixed definition is important: [HNB, printed Definition 5.2] contains two obvious range/normalization slips (it prints \(g:\Omega\to[0,1]\), and the equivalent formulation calls \(\nu\) a probability measure). Either literal restriction would make \(\omega=1\) for every probability space, contradicting the finite-graph consistency and their own argument normalizing a measure of mass \(t\) in Proposition 5.4. The standard nonnegative, unnormalized finite-measure definition is the one used in [HR, Section 5 and Proposition 27]; it is the only interpretation consistent with the source comparison question. Under (32), \(1\le\omega\le+\infty\), since \(\mu\) is feasible.

**Theorem D.** With the convention \(1/\infty=0\),
\[
 \boxed{\quad
 \sup_{\substack{\pi\ll\mu\\ \pi(\Omega)=1}}H(\mathcal I,\pi)
 =\log\omega,\qquad
 \max\{t\in[0,1]:\exists a\in C(\mu),\ a\ge t\ {\rm a.e.}\}
 =\frac1\omega. \quad}
\tag{33}
\]
In particular, for graphons the right hand equality in (33) and Theorem C show that \(\omega\) is the exact minimum mass of a scaled compatible random-independent-set law whose inclusion-weight function is everywhere at least one a.e., with the extended convention \(+\infty\) if no finite-mass law works. This is a continuous-distribution relaxation, not the source's countably supported fractional chromatic number. The entropy supremum in (33) uses the intended fractional clique number regardless of any gap to that countable chromatic number.

*Proof of the entropy supremum.* For any feasible finite measure \(\nu\) of positive mass \(s\), set \(\pi=\nu/s\). If \(s\ge1\), then the constant \(b=1/s\) belongs to \(K(\mathcal I,\pi)\) and has \(\phi_\pi(b)=\log s\). Thus the entropy is at least \(\log s\) by Theorem A, giving the lower bound \(\log\omega\) after taking the supremum (if \(\omega=1\), the lower bound zero is automatic). This is exactly the prior argument of [HNB, Proposition 5.4], which we credit.

Conversely, if \(\omega<\infty\), for any \(\pi\ll\mu\) and \(b\in K(\mathcal I,\pi)\) the finite measure \(d\nu_T=\min\{1/b,T\}\,d\pi\) satisfies \(\nu_T(J)\le\int_J 1/b\,d\pi\le1\) for every \(J\). It is absolutely continuous with respect to \(\mu\), so (32) implies \(\int\min\{1/b,T\}\,d\pi\le\omega\). Taking \(T\to\infty\) by monotone convergence proves \(\int1/b\,d\pi\le\omega\), including the case in which the reciprocal was not known integrable a priori. Jensen's inequality for \(\log\) then gives
\[
 \phi_\pi(b)=\int\log(1/b)\,d\pi\le
                \log\int(1/b)\,d\pi\le\log\omega .
\tag{34}
\]
Theorem A identifies \(H\) with the dual supremum and therefore proves the upper bound. For \(\omega=\infty\) only the lower bound is needed to establish the extended equality.

*Proof of the maximal uniform coverage.* Put \(t_*=\sup\{t:a\ge t\ {\rm a.e.}\text{ for some }a\in C(\mu)\}\). The supremum is attained: for an increasing sequence of feasible \(t\)'s tending to \(t_*\), the nonempty nested constraints \(C(\mu)\cap\{a\ge t\}\) are weakly compact (the order inequality is a norm-closed convex constraint). Their intersection supplies a feasible \(a\) at \(t_*\). This includes \(t_*=0\), since \(C\) is nonempty and all its functions nonnegative.

For any feasible \(a\ge t\) and nonnegative \(g=d\nu/d\mu\) as in (32), one has \(\int a g\,d\mu\le1\). Indeed every finite mixture satisfies the inequality, and Fatou along an almost-everywhere convergent sequence of mixtures approaching \(a\) preserves it. Hence \(t\int g\,d\mu\le1\). Taking the supremum of allowable clique weights gives \(t_*\le1/\omega\), including \(\omega=\infty\) and \(t_*=0\).

Here is a direct separation argument for the converse, avoiding any claim about an \(L^\infty\) dual. If \(t>t_*\) is finite and positive, the convex continuous functional
\[
 a\longmapsto \int(t-a)_+^2\,d\mu
\]
attains a positive minimum over \(C(\mu)\) by weak lower semicontinuity and compactness. Write \(a_t\) for a minimizer and \(g=(t-a_t)_+\), a nonnegative bounded function that is not zero a.e. Differentiating the squared positive-part integrand along any segment from \(a_t\) to \(a\in C(\mu)\) is justified by its continuously differentiable scalar form and uniform boundedness of \(a,a_t\). Optimality gives \(\int ga\,d\mu\le\int ga_t\,d\mu\). Thus
\[
 m:=\sup_{J\in\mathcal I}\int_Jg\,d\mu
   =\sup_{a\in C(\mu)}\int ag\,d\mu
   \le t\int g\,d\mu-\int g^2\,d\mu
   <t\int g\,d\mu .
\tag{35}
\]
If \(m>0\), the density \(g/m\) is feasible in (32), so \(\omega\ge\int g/m>1/t\). If \(m=0\), all nonnegative scalar multiples of \(g\) are feasible, so \(\omega=\infty\). This proves \(1/\omega\le t\) for every \(t>t_*\), hence \(1/\omega\le t_*\). Equation (33) follows.

The graphon law interpretation now follows from (28): if \(0<1/\omega=t_*\), there is \(a\in V_{\rm full}\) with \(a\ge1/\omega\); scaling its compatible probability law by \(\omega\) supplies the stated finite weight. Conversely any positive mass \(s\) compatible finite law normalizes to a probability giving marginal at least \(1/s\), and (33) forces \(s\ge\omega\). If \(\omega=\infty\), the same reasoning rules out every finite-mass law. \(\square\)

One can additionally identify exactly when the maximum entropy is attained at a finite value. If \(1\le\omega<\infty\), there is a maximizing probability \(\pi\ll\mu\) in (33) if and only if the supremum in (32) is attained. For the forward implication, the entropy minimizer \(a_*\) for this \(\pi\) is a dual maximizer by Theorem A. Equality in (34) shows \(\int 1/a_*\,d\pi=\omega\), and \(d\nu=d\pi/a_*\) is feasible with this maximal mass. Strict concavity of \(\log\) in (34) also gives \(a_*=1/\omega\) \(\pi\)-a.e. For the reverse implication take \(\pi=\nu/\omega\) for a maximal measure and use the preceding constant-dual bound and (33). These statements include \(\omega=1\), for which \(\mu\) itself is maximal. If \(\omega=\infty\), a measure of infinite entropy actually exists: for every \(j\ge1\) choose \(\pi_j\ll\mu\) with entropy at least \(2^{2j}\) by (33), and put \(\pi=\sum_{j\ge1}2^{-j}\pi_j\). For every \(a\in C(\pi)\), a sequence of finite mixtures converging to \(a\) in \(L^1(\pi)\) also converges in \(L^1(\pi_j)\), since \(\pi_j\le2^j\pi\); hence \(a\in C(\pi_j)\) under the natural a.e. identifications. Tonelli and (3) give \(\phi_\pi(a)=\sum_j2^{-j}\phi_{\pi_j}(a)\ge\sum_j2^j=\infty\). Theorem A yields \(H(\mathcal I,\pi)=\infty\).

## 10. Attribution and exact scope

[HNB] Viktor Harangi, Xueyan Niu and Bo Bai, *Generalizing Körner's graph entropy to graphons*, European Journal of Combinatorics 114 (2023), 103779, DOI [10.1016/j.ejc.2023.103779](https://doi.org/10.1016/j.ejc.2023.103779), [arXiv:2208.14899v3](https://arxiv.org/abs/2208.14899), [author/institutional open PDF](https://real.mtak.hu/175329/1/Graphon_Entropy.pdf). The exact definitions and numbered statements used above are from their paper; in particular [HNB, Question 2.4, Theorems 2.10 and 2.15, Question 2.17, Lemmas 4.1–4.3, and Conjecture 6.16]. Direct consulted PDF printed pp. 2, 7–10, 13–18, 25. The actual graphon independent-set definition and completed-product compatibility were used verbatim in scope; the two range/normalization slips on printed p.17 were also checked against the rendered page.

The finite-graph entropy formula and antiblocking method originate with the classical work:

[K] János Körner, *Coding of an information source having ambiguous alphabet and the entropy of graphs*, Transactions of the 6th Prague Conference on Information Theory (1973), 411–425.

[HR] Jan Hladký and Israel Rocha, *Independent sets, cliques, and colorings in graphons*, European Journal of Combinatorics 88 (2020), 103108, [arXiv:1712.07367](https://arxiv.org/abs/1712.07367). Corollary 5 gives the weak-limit support fact; Section 5 and Proposition 27 establish the nonnegative-density fractional clique definition and consistency with finite graphs. We use the weak-topology graphon facts with direct proofs above; the new statement is the exact compatible random-set realization satisfying [HNB, Definition 2.6], not the first definition of the weakly closed independence-set polyton.

[CKLMS] Imre Csiszár, János Körner, László Lovász, Katalin Marton and Gábor Simonyi, *Entropy splitting for antiblocking corners and perfect graphs*, Combinatorica 10 (1990), 27–40.

We make no first claim about finite-graph entropy, random-box coding, typical-sequence inequalities, convex minimization on finite antiblocking corners, the usual i.i.d. central limit theorem or the Berry–Esseen bound. The new scope is the removal of all restrictions from the measurable set-system theorem, its countable mixture equality, the elementary reciprocal optimality argument, the exact finite-block sandwich even when a closed-hull optimizer is not itself a mixture, the graphon compatible-mixture closedness theorem, and the exact supremum over source laws including the strict fractional clique/chromatic gap case. The finite-third-moment correction uses the classical Berry–Esseen theorem and is not a claim about a sharper third-order term.

Current targeted searches of the source title, authors, exact conjecture/question numbers, graphon entropy, and countable/full vertex packing yielded the 2023 paper and adjacent different graphon and graph-entropy topics, with no matching complete result. Raw WRS/AIRR and fresh full own-tree searches found no exact match. Nearby graphon sampling, regularity and dynamics results are distinct. Three independent internal cold reviews checked the complete proof, including Sections 8–9. No external acceptance or formal proof is claimed.
