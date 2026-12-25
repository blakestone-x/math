# A universal Haar-phase law for randomly relabeled cyclic graph kernels, without any row-delocalization hypothesis

Blake Stone, December 25, 2026. Candidate manuscript for independent mathematical and priority review. This extends the cyclic part of the companion delocalized-row spectral law through a different comparison target. Neither an all-labeling nor an optimized-labeling result is claimed.

## 1. Statement

Gupta and Iosevich, *Fourier Ratios of Graph Kernels: Energy Bounds, Optimal Labelings, and Recovery*, arXiv:2606.15475v2, Question 11.3 (p.31), ask for the typical Fourier ratio under a uniform random labeling of a fixed graph, and separately for the minimum over labelings of random graphs. We address the first part for **every sequence of graphs on increasing numbers of vertices**, including graphs with bounded edge count or very large hubs and arbitrary mixtures of dense and sparse structure. More generally, the theorem applies to arbitrary signed real weighted symmetric zero-diagonal matrices with no entry or row-energy restriction. The answer is an asymptotic deterministic entrywise Haar functional, rather than the unrestricted Gaussian spectral comparator. The functional is an explicitly specified finite-dimensional integral against independent unit-circle phases and is invariant under permutations of vertices. It may vary with n.

Let A=A_n be a deterministic nonzero real symmetric n×n matrix with zero diagonal. Define
\[
 F=\|A\|_F,\quad P=I-J/n,\quad B=PAP,\quad v=\|B\|_F^2/F^2\le1.
\]
For a uniform random bijection \(\sigma\) of vertices to \(\mathbb Z_n\), use the original source Fourier normalization
\[
 \widehat M(a,b)=n^{-1}\sum_{x,y\in\mathbb Z_n} M(x,y)e^{2\pi i(ax+by)/n},\quad
 \nu_n(M)=n^{-2}\sum_{a,b}\delta_{(n/F)\widehat M(a,b)}.
\]
Here \(F\) always belongs to the original \(A\). Fourier norms are counting norms, so the two-dimensional transform is unitary and \(\|\widehat M\|_2=\|M\|_F\). Define \(\mathsf H_n\) to be the law of the complex variable
\[
 Z_n=F^{-1}\sum_{i,j}B_{ij}U_i V_j,
\]
where \(U_i,V_j\) are all independently uniform on the complex unit circle. In particular the two phase families are independent and no conjugation occurs; inserting a conjugate on V gives the same law.

**Theorem 1.** For every such matrix sequence and cyclic labeling, as \(n\to\infty\),
\[
 W_2(\nu_n(B^\sigma),\mathsf H_n)\to0,\qquad
 W_1(\nu_n(A^\sigma),\mathsf H_n)\to0
\]
in probability. Consequently, with \(\mathrm{FR}(A^\sigma)=\|\widehat {A^\sigma}\|_1/F\),
\[
 \frac{\mathrm{FR}(A^\sigma)}n-\mathbb E|Z_n|\to0
\]
in probability and L¹. The normalized deterministic target satisfies
\[
 \frac12\sqrt v\le\mathbb E|Z_n|\le\sqrt v,\qquad
 \mathbb E|Z_n|^2=v,\quad \mathbb E|Z_n|^4\le4v^2.
\]
The lower bound is a convenient elementary bound, not a proposed sharp universal constant. Neither \(v\) nor \(\mathsf H_n\) need converge. If the targets do converge in W₂, the corresponding empirical laws converge to that limit as stated. If \(v_n\) is bounded below, the typical ratio is of linear order in n. If \(v_n\to0\), the ratio divided by n tends to zero; this does not assert a smaller-scale equivalent.

The companion all-density manuscript *Universal random-label Fourier law for delocalized matrices: all densities, dense graphon limits, and sparse regular graphs*, December 25, 2026, Thm.1, gives a Gaussian spectral-chaos target under \(\max_i\|B_{i,*}\|_2/F\to0\), valid for all finite abelian groups. The present result removes that condition for cyclic groups but does not replace it with a claim about arbitrary groups. For example a fixed prime exponent character takes only finitely many phase values, so the full product unit-circle approximation below would be false for such groups. The cyclic proof uses control of all bounded integer frequency relations, not just second-order covariance. Thus it remains valid even for highly localized rows and can distinguish examples where a Gaussian replacement fails.

## 2. Permutation comparison at Frobenius scale (credited companion lemma)

For completeness we recall the companion proof's perturbation and matching lemmas, with precise conditions and scale. These are not new contributions of the present companion.

Write \(r_i=\sum_j A_{ij}\), \(S=\sum_i r_i\). Since A has zero diagonal,
\[
 B_{ii}=-2r_i/n+S/n^2,\quad
 \|\operatorname{diag} B\|_F^2\le 8n^{-2}\sum_i r_i^2+2n^{-3}S^2\le10F^2/n.
\]
Indeed \(\sum r_i^2\le n F^2,\ S^2\le n^2 F^2\). B is symmetric with zero row and column sums and \(\|B\|_F\le F\).

**Lemma 2 (companion).** For deterministic complex lists u,v indexed by n positions with \(\max|v|\le D\), independent uniform permutation \(\pi\), and universal constant C,
\[
 \mathbb E_\pi\left|F^{-1}\sum_{i,j} B_{ij}u_{\pi(i)}v_{\pi(j)}\right|^2
 \le C D^2\,n^{-1}\sum_x |u_x|^2.
\]
The same holds with the small list in the second coordinate.

The diagonal contribution obeys \(\sqrt{10}D(n^{-1}\sum|u|^2)^{1/2}\) deterministically in modulus. Off the diagonal set \(C_0=B-\operatorname{diag}B\), \(q_i=\sum_j(C_0)_{ij}=-B_{ii}\), \(D_2=\|C_0\|_F^2\le F^2\), \(R_2=\sum q_i^2\le10F^2/n\), \(Q=\sum q_i\) with \(Q^2\le nR_2\). Expand squared modulus and classify the ordered pairs of distinct indices \((i,j),(k,l)\). The signed coefficient sums of \(C_{0,ij}C_{0,kl}\) are \(D_2\) each for identical and reversed pairs, \(R_2-D_2\) each for the four possible patterns having exactly one common index, and \(Q^2+2D_2-4R_2\) for all-four-distinct. The latter follows subtracting all six other cases from total \(Q^2\). Thus all are O(F²), including the case n<4 of empty patterns. Permutation expectation of the product of the corresponding two u factors and two bounded v factors is constant on each pattern and in absolute value bounded by \(D^2n^{-1}\sum|u_x|^2\), by Cauchy–Schwarz even when u indices coincide. Summing signed patterns, dividing by F², and combining the diagonal proves the result. No entrywise bound and no independent-row or centering assumption on u,v is needed.

**Lemma 3 (companion).** For every fixed finite r, choose a deterministic list \(q_1,\ldots,q_n\) in the compact torus \(\mathbb T^r=(\{z:|z|=1\})^r\). The joint laws (one or any fixed number of coordinate pairs)
\[
 F^{-1}\sum B_{ij} q_{\pi(i)}^a q_{\pi(j)}^b,\qquad
 F^{-1}\sum B_{ij} \xi_i^a \xi_j^b
\]
can be coupled with squared mean vector distance o(1) uniformly in the deterministic list and A, where the \(\xi_i\) are iid with distribution \(n^{-1}\sum_x\delta_{q_x}\).

To prove this, take iid list \(q'_1,\ldots,q'_n\) from that empirical distribution. Partition the compact torus into K fixed measurable sets of diameter ≤ε, match entries of the original and sampled lists in each cell as far as possible, then arbitrarily match leftovers. If the cell counts are \(k_a,N_a\), marginal binomial variance gives expected mismatch fraction \((2n)^{-1}\sum_a\mathbb E|k_a-N_a|\le K/(2\sqrt n)\). Hence an optimal matching \(\theta\), chosen measurably by finite tie-break, has expected mean square matching cost at most \(\varepsilon^2+4rK/(2\sqrt n)\). It tends uniformly to zero, first n→∞ then ε→0. Independently sample uniform \(\pi\) and assign matched rows together as \(q_{\pi(i)},q'_{\theta(\pi(i))}\); the second array has iid joint law unconditionally since \(\theta\circ\pi\) is conditionally uniform given the sampled list. Conditional on matched lists the perturbation lemma applies to each of the two difference times bounded-factor terms in the bilinear form. The summed L² difference tends to zero even for arbitrary localized B. Fixed finite families follow by summing squared errors. This proves the lemma.

## 3. Generic cyclic frequency tuples approximate independent circle coordinates

The preceding comparison does not claim the coordinates within an iid row are independent. Here cyclic structure supplies such an approximation in every fixed dimension.

Fix r≥2 and consider all ordered r-tuples of independent uniform frequencies \(a_1,\ldots,a_r\in\mathbb Z_n\). Set
\[
 q_x=(e^{2\pi i a_1x/n},\ldots,e^{2\pi i a_rx/n}),\quad
 \rho_{\bf a}=n^{-1}\sum_{x=0}^{n-1}\delta_{q_x}.
\]
For any integer vector \(h=(h_1,\ldots,h_r)\), its torus Fourier coefficient is
\[
 \int z_1^{h_1}\cdots z_r^{h_r}\,d\rho_{\bf a}
 ={\bf1}_{\sum_l h_la_l=0\pmod n}.
\]
For nonzero h with \(\|h\|_\infty\le L\), condition on all frequencies except one with \(h_j\ne0\). The linear congruence for \(a_j\) has either no solution or exactly \(\gcd(|h_j|,n)\le L\) solutions. Its probability is at most L/n. The union bound over all such h gives
\[
 \Pr\{\text{a nonzero relation with }\|h\|_\infty\le L\}
 \le (2L+1)^r L/n.
\]
Take \(L_n=\max(2,\lfloor n^{1/(2(r+1))}\rfloor)\). Call a tuple good if no relation of this size occurs. The bad fraction tends to zero; importantly this holds for every n, not only prime n. Good tuples exclude zero frequencies, equal or opposite distinct frequencies, and self-inverse frequencies.

Let \(\rho_\star\) be product Haar circle measure in r dimensions. Then
\[
 \sup_{{\bf a}\text{ good}} W_2(\rho_{\bf a},\rho_\star)\to0
\]
for the ordinary Euclidean metric on the compact embedded torus. To see this, on any sequence of good tuples every fixed nonconstant monomial Fourier coefficient is eventually zero, precisely its Haar value. Trigonometric polynomials are uniformly dense in continuous functions by Stone–Weierstrass, so weak convergence follows. Compactness upgrades this to W₂ convergence since squared distance from any fixed point is bounded continuous. Failure of the displayed uniform result would produce a counterexample subsequence of good tuples, contradicting the argument. Empty good sets at small n are immaterial.

Thus we can independently couple each iid row \(\xi_i\sim\rho_{\bf a}\) from Lemma3 with \(\zeta_i\sim\rho_\star\) at expected squared Euclidean distance at most \(e_n\to0\), uniformly over good tuples. Compactness gives an optimal coupling, or choose a coupling within \(1/n\) of the infimum, and take independent copies across vertices. Every single coordinate has mean zero in both row distributions because no character is trivial. Every product of two different coordinates has mean zero for \(\rho_{\bf a}\) because their sum character is nontrivial, and also for \(\rho_\star\). These exact zero means are needed below; bounded matching error alone would not control arbitrary localized matrices without them.

## 4. Bilinear forms with independent rows and the Haar comparator

For any distinct coordinate pair \(a,b\) (here a,b denote component indices) compare the normalized bilinear form in iid \(\xi_i\) to the \(\zeta_i\) version. First discard diagonal contributions. Indeed \(\xi_i^a\xi_i^b\) are iid centered of modulus one; similarly the Haar coordinates. Therefore each diagonal sum divided by F has squared expectation at most \(\|\operatorname{diag}B\|_F^2/F^2\le10/n\).

Off diagonal split
\[
 \xi_i^a\xi_j^b-\zeta_i^a\zeta_j^b
 =(\xi_i^a-\zeta_i^a)\xi_j^b+\zeta_i^a(\xi_j^b-\zeta_j^b).
\]
For the first term write \(u_i=\xi_i^a-\zeta_i^a,\ v_i=\xi_i^b\); the row pairs \((u_i,v_i)\) are independent across i, have both marginals centered, \(E|u_i|^2\le e_n,\ |v_i|=1\); within a row they may be dependent. In the squared expectation of \(\sum_{i\ne j}B_{ij}u_i v_j/F\), a vertex occurring once induces a centered factor independent of the rest, so only identical and reversed ordered pairs survive. Identical pairs contribute at most \(e_n\sum_{i\ne j}|B_{ij}|^2/F^2\le e_n\). Reversed pairs contain products such as \(E[u_i\overline v_i]E[v_j\overline u_j]\), each bounded by \(e_n\) in absolute product by Cauchy–Schwarz. Their absolute sum is at most \(e_n\), using symmetry or \(2|B_{ij}B_{ji}|\le B_{ij}^2+B_{ji}^2\). The second term has the small difference in the second coordinate and the same reasoning. Thus the L² difference off diagonal is at most \(8e_n\) as a squared bound. Combining both discarded diagonals gives squared difference O(e_n+n^-1), uniform in B and in good tuples. There is no sum of row influences; this direct second moment argument replaces the Gaussian Lindeberg step.

Using Lemma3 followed by this comparison, a Fourier coefficient corresponding to a good frequency pair approaches in bounded-Lipschitz tests the law of \(F^{-1}\sum B_{ij}\zeta_i^1\zeta_j^2\), which is exactly \(\mathsf H_n\). For two Fourier coefficients with good combined quadruple (r=4), the same argument applied jointly compares their laws to the two forms using component pairs (1,2) and (3,4). Under joint product Haar rows these forms are **independent** and both have law \(\mathsf H_n\); this is independence of comparator variables and not a claim of original Fourier independence. Uniform test errors tend to zero for both pairs and quadruples since the coupling squared errors tend to zero. The discarded bad fractions are o(1) by the cyclic congruence estimate.

## 5. Empirical law and ratio

By comparison for r=2, for any fixed bounded Lipschitz real test f on C,
\[
 \mathbb E\int f\,d\nu_n(B^\sigma)-\int f\,d\mathsf H_n\to0.
\]
The r=4 comparison with product test \(f(z)f(w)\) and exact comparator independence gives vanishing variance of the empirical integral: on good quadruples expectations differ from target product by uniform o(1), and bad quadruples are a vanishing fraction with bounded tests. In particular
\[
 \int f\,d\nu_n(B^\sigma)-\int f\,d\mathsf H_n\to0
\]
in probability for each test separately.

Parseval gives the exact empirical second moment \(\int|z|^2d\nu_n(B^\sigma)=v\) for each permutation. The target second moment also equals \(v\): expanding \(E|Z_n|²\), independence of U and V and their centered independent coordinates forces the two coefficient index pairs equal.

For the fourth moment, for any deterministic coefficients \(c_j\), the uniform circle sum obeys
\[
 E|\sum_j c_j V_j|^4
 =2(\sum_j|c_j|^2)^2-\sum_j|c_j|^4
 \le2(\sum_j|c_j|^2)^2.
\]
This is the exact expansion into the two possible equal-index matchings with the all-equal term counted once. Conditional on U let \(c_j=\sum_i B_{ij}U_i/F\). Each has fourth moment at most \(2(\sum_i|B_{ij}|²/F²)^2\). Cauchy–Schwarz for all cross terms therefore yields
\[
 E|Z_n|^4\le2E(\sum_j|c_j|²)^2
 \le2(\sum_j\sqrt{E|c_j|^4})^2\le4v^2.
\]
Consequently targets are relatively compact in W₂ (tightness and uniform integrability of second moments). Along any subsequence choose target W₂-convergent further subsequence, to some H. Then extract a further subsequence with simultaneous a.s. convergence of the empirical integrals in a countable bounded-Lipschitz convergence-determining family, by standard summable-error diagonal selection from convergence in probability. Empirical measures converge weakly to H there, and their second moments equal the converging target second moments, so their W₂ distances to H tend to zero. Triangle inequality and the subsequence criterion prove the claimed W₂ comparison in probability on the original sequence. This reasoning is necessary for varying targets; no hidden fixed limit or uniform empirical fourth-moment assumption is used.

The uncentered coefficients differ only on the at most 2n−1 frequencies along the two coordinate axes: \(A-B=QA+AQ-QAQ\) with \(Q=J/n\), and multiplication by Q selects the constant Fourier direction. Orthogonal projection \(M\mapsto PMP\) in matrix Hilbert space gives \(\|A-B\|_F\le F\). Couple corresponding empirical atoms to get
\[
 W_1(\nu_n(A^\sigma),\nu_n(B^\sigma))
 \le\|\widehat{A^\sigma-B^\sigma}\|_1/(nF)
 \le\sqrt{2/n}.
\]
Combining with W₂ (stronger than W₁) proves the uncentered W₁ statement. In general uncentered W₂ need not converge to the target because the discarded axes may carry macroscopic squared energy.

Finally
\[
 \int|z|\,d\nu_n(A^\sigma)=\|\widehat {A^\sigma}\|_1/(nF)=\mathrm{FR}(A^\sigma)/n.
\]
The absolute-value function is 1-Lipschitz. Both it and \(E|Z_n|\) as mean values of corresponding probability laws are bounded by one, by exact second moment ≤1. Thus convergence in probability implies L¹. Cauchy gives upper \(E|Z_n|\le\sqrt v\); Hölder interpolation
\(\|Z_n\|_2\le\|Z_n\|_1^{1/3}\|Z_n\|_4^{2/3}\)
and the fourth bound give \(E|Z_n|\ge\sqrt v/2\) for v>0. The case v=0 is identically zero.

## 6. A localized example where spectral Gaussianization is impossible

For each n take a graph consisting of one fixed edge plus n−2 isolated vertices. Then F=√2, \(B=PAP\), and \(\|A-B\|_F^2\le 2\|AQ\|_F^2=4/n\), by the orthogonal P,Q decomposition; in particular \(F^{-1}\|A-B\|_F\to0\). The Haar forms with A and B differ in L² by their normalized Frobenius difference, by the same second moment identity as above. The fixed two-endpoint Haar law is
\[
 Z=(U_1V_2+U_2V_1)/\sqrt2,
\]
a sum of two independent uniform circle phases divided by √2. Its mean absolute value is \(2\sqrt2/\pi\), since the ratio phase has uniform angle and \( |1+e^{it}|=2|\cos(t/2)|\). Thus
\(\mathrm{FR}(A_n^\sigma)/n\to2\sqrt2/\pi\).
The projected spectrum, by the vanishing Frobenius perturbation, has two nonvanishing normalized eigenvalues converging to \(\pm1/\sqrt2\) and remaining squared energy tending to zero. Any proposed unrestricted extension of the Gaussian spectral law would here instead have CC target \((G_1H_1-G_2H_2)/\sqrt2\). Its mean absolute value equals
\[
 (\sqrt\pi/2) E\sqrt{(E_1+E_2)/2}
 =3\pi/(8\sqrt2)
\]
because \(E_1+E_2\sim\mathrm{Gamma}(2,1)\), \(E\sqrt{E_1+E_2}=\Gamma(5/2)=3\sqrt\pi/4\). These constants are unequal: equality would require \(\pi^2=32/3\), whereas \(\pi^2<10<32/3\). Thus not merely the full shape but even the ratio coefficient differs. The Haar target has bounded support in this example while the Gaussian target does not. The companion spectral theorem correctly excludes such localized rows.

For any fixed finite nonempty graph H embedded among n vertices with the rest isolated, the same argument gives its exact asymptotic ratio coefficient as the integral \(E|U^\top A_H V|/\|A_H\|_F\), independent of n. Indeed \(\|A-B\|_F^2\le (2/n)\sum_i r_i²=O_H(n^{-1})\). Unlike an asymptotic spectral formula for delocalized matrices, this finite integral retains the matrix entries and their vertex incidence structure.

## 7. Relation to previous results and priority scope

Primary source Gupta–Iosevich arXiv:2606.15475v2 §11 Q11.3. The same paper discusses random cycle labelings and the importance of Fourier compressibility; this theorem addresses the typical ratio for arbitrary fixed graphs and does not determine optimized labels or establish the separate compressed-sensing recovery theorem. Prior Gupta et al. arXiv:2607.15598 Thm5.1 handles random-graph minimum linear order under assumptions; arXiv:2610.31807 §7 concerns collision dimension, and arXiv:2610.36276 concerns optimization for complete multipartite graphs. The companion Stone manuscript cited in §1–2 established permutation-to-iid matching and scaled perturbation lemmas, and Gaussian spectral-chaos target for delocalized rows at all finite abelian groups. The present new mechanism is the cyclic generic-frequency torus convergence using all finite-order integer relations and subsequent direct iid row coupling without low influence. Classical character orthogonality, Haar density, Steinhaus fourth-moment expansion and Wasserstein compactness are standard. No new general equidistribution or transport principle is claimed.

Direct WRS gate Dec25 2026 in title/abstract index 12,447 papers / 12,637 versions: “Fourier ratio Haar phases random relabeling” zero matches; fulltext 12,635 versions / 94,357 pages: “random relabeling Fourier Haar bilinear” zero, “Gupta Iosevich independent phases random labeling” zero. Earlier direct gate for exact source and general random relabeling was clear. Indexed queries “Fourier ratio random labeling graph independent phases Haar”, “Fourier ratio Steinhaus relabeling graph”, and “Fourier Ratios of Graph Kernels random relabeling arbitrary graph” returned original source family and adjacent Fourier-ratio work, no exact matching Haar-phase law located. Priority remains provisional; no human review or Lean formalization. This is a complementary extension of the same research direction, not a separate count of the original named question.
