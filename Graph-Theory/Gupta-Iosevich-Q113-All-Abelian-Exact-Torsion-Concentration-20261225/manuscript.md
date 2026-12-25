# Random-label Fourier ratio on every finite abelian coordinate group: exact torsion criterion for deterministic concentration and conditional phase laws

Blake Stone, December 25, 2026. Standalone sequel to the cyclic Haar-phase and all-density delocalized-row spectral manuscripts. Candidate for independent mathematical and priority review; no external validation or novelty established.

## 1. Main statements and scope

Gupta–Iosevich, *Fourier Ratios of Graph Kernels: Energy Bounds, Optimal Labelings, and Recovery*, arXiv:2606.15475v2, Q11.3 (p.31), ask the typical Fourier ratio of a fixed graph under uniform random labeling to a cyclic group. Our cyclic Haar-phase companion answered the typical-label question for all deterministic graphs and signed symmetric zero-diagonal matrices, without row-delocalization. This sequel identifies precisely which sequences of **arbitrary finite abelian coordinate groups** retain deterministic concentration for every such kernel. Moreover, in the remaining bounded-exponent cases we identify the conditional empirical coefficient law after decomposing off a fixed finite factor. The deterministic concentration can genuinely fail, even for a graph with one edge, and therefore no universal deterministic comparator exists on all groups in this generality. This sequel is an extension of the original cyclic question, not an additional resolution of its separate minimum-over-labelings part.

Let \(H_\ell\) be a sequence of finite abelian groups with \(n_\ell=|H_\ell|\to\infty\), written additively. The index \(\ell\) may be suppressed and \(n\) denotes group size, not necessarily every positive integer. For deterministic nonzero real symmetric zero-diagonal \(n\times n\) matrix A, put
\(F=\|A\|_F\), \(P=I-J/n\), \(B=PAP\), \(v=\|B\|_F^2/F^2\).
Use a uniform random vertex labeling \(\sigma\) to \(H\), the two-dimensional unitary Fourier transform
\[
 \widehat M(\alpha,\beta)=n^{-1}\sum_{x,y\in H}M(x,y)\chi_\alpha(x)\chi_\beta(y),
 \qquad \nu_n(M)=n^{-2}\sum_{\alpha,\beta\in\widehat H}\delta_{(n/F)\widehat M(\alpha,\beta)}.
\]
Thus \(\mathrm{FR}(A^\sigma)/n=\int|z|d\nu_n(A^\sigma)\). All norms on Fourier vectors count entries. Put \(D(H)=\exp(H)\), the least positive integer annihilating every element of H. For \(d\ge2\) let \(\mu_d\) be uniform measure on the complex dth roots of unity, and \(\mu_\infty\) uniform circle measure. Denote by \(\mathcal H_d(B/F)\) the law of \(U^\top B V/F\), using independent vectors U,V with all coordinates iid \(\mu_d\). No conjugation is required (these phase laws are invariant under conjugation).

For a positive integer m write \(mH=\{mh:h\in H\}\). Consider condition
\[
 \tag{C}
 \text{For each fixed }m\ge1\text{ and each finite }M\ge2,\text{ only finitely many }\ell
 \text{ have }2\le|mH_\ell|\le M .
\]
This permits the image sizes to alternate between one and arbitrarily large values. For example cyclic groups, groups of exponent tending to infinity, and homocyclic powers \((\mathbb Z_d)^{k_\ell}\) with \(k_\ell\to\infty\) satisfy (C). Mixed finite factors such as \((\mathbb Z_2)^k\times\mathbb Z_3\) do not.

**Theorem 1 (exact deterministic-concentration classification).** The following are equivalent:
1. Condition (C).
2. For every deterministic matrix sequence A as above,
\[
 W_2(\nu_n(B^\sigma),\mathcal H_{D(H)}(B/F))\xrightarrow{p}0,\qquad
 W_1(\nu_n(A^\sigma),\mathcal H_{D(H)}(B/F))\xrightarrow{p}0.
\]
In particular
\[
 \mathrm{FR}(A^\sigma)/n-E_{\mathcal H_{D(H)}(B/F)}|Z|\to0
\]
in probability and L¹.
3. For every sequence of nonempty simple graphs, including arbitrarily sparse graphs, \(\mathrm{FR}(A^\sigma)/n\) can be centered by some deterministic real sequence to converge to zero in probability.

No convergence of the deterministic comparator itself is asserted. It may depend on n, the kernel and the group. In statement 3 the centering is not restricted to a proposed functional. Failure of (C) destroys even that much weaker claim for the particular sequence consisting of one edge plus isolated vertices.

The universal **circle** comparator \(\mathcal H_\infty(B/F)\), rather than the exponent-dependent root comparator, works for every matrix sequence if and only if
\[
 \tag{I}
 |mH_\ell|\to\infty \quad\text{for each fixed }m\ge1 .
\]
Equivalently \(D(H_\ell)\to\infty\). There is no need to exclude composite orders.

**Theorem 2 (conditional phase comparison for all groups).** Every subsequence of finite abelian groups of increasing size has a further subsequence of either of these types:

(a) Exponent tends to infinity; Theorem 1 holds on this subsequence, including the circle comparator case.

(b) There are isomorphisms \(H_\ell\cong K\times G_\ell\), where K is a fixed finite abelian group, \(D(G_\ell)=d\ge2\) is fixed, \(|G_\ell|\to\infty\), and \(|mG_\ell|\to\infty\) for every integer m not divisible by d. Choose such isomorphisms deterministically. Let \(k_i\in K\) be the K-coordinate of the random label at vertex i. The vector \(\boldsymbol k\) is a uniform balanced partition of the vertices into |K| labeled classes of size \(N=|G_\ell|\). Define \(Q_{\boldsymbol k}\) as the orthogonal projection onto functions constant in each class and \(P_{\boldsymbol k}=I-Q_{\boldsymbol k}\). Set \(C_{\boldsymbol k}=P_{\boldsymbol k}AP_{\boldsymbol k}\).

For each fixed \(\boldsymbol k\) define a random-phase target \(\mathcal R_{\boldsymbol k}\) as follows: independently choose \(\kappa,\lambda\) uniformly from \(\widehat K\), and independently choose iid \(\mu_d\) phase vectors U,V. Take the law conditional just on \(\boldsymbol k\) of
\[
 \tag{1}
 F^{-1}\sum_{i,j}(C_{\boldsymbol k})_{ij}\,\chi_\kappa(k_i)\chi_\lambda(k_j)\,U_i V_j.
\]
Then along the subsequence in (b),
\[
 \tag{2}
 W_2(\nu_n(B^\sigma),\mathcal R_{\boldsymbol k})\to0,\qquad
 W_1(\nu_n(A^\sigma),\mathcal R_{\boldsymbol k})\to0
\]
in probability, and consequently \(\mathrm{FR}(A^\sigma)/n-\int|z|d\mathcal R_{\boldsymbol k}\to0\) in probability and L¹. No matrix row condition. In (1) C may also be replaced by B at a vanishing W₂ error in probability over the balanced partition.

These comparison statements characterize the asymptotic coefficient law on subsequences without asserting that the random target has a single limiting distribution for an arbitrary matrix sequence. They exhibit explicitly the residual randomness when finite exceptional factors persist. The group decomposition need not be unique; any fixed choice of a decomposition satisfying (b) is valid. If K is trivial, (1) is deterministic and reduces to the root-of-unity law in Theorem 1.

All results use the original F, not a projected norm. Statements about typical ratio are additive on the FR/n scale, not relative when the limiting normalized energy vanishes.

## 2. Arithmetic of random characters

We recall elementary finite abelian duality: \(|\widehat H|=|H|\); multiplication by m on \(H\) and on \(\widehat H\) have equal image sizes, since the dual is isomorphic to H (by the cyclic-factor decomposition). For iid uniform \(\alpha_1,\ldots,\alpha_r\in\widehat H\), put \(\rho_\alpha\) equal to the empirical phase measure of
\((\chi_{\alpha_1}(x),\ldots,\chi_{\alpha_r}(x))\) for x uniform in H.
For every integer vector h, character orthogonality gives
\[
 \tag{3}
 \int z_1^{h_1}\cdots z_r^{h_r}d\rho_\alpha
 ={\bf1}_{\sum_jh_j\alpha_j=0}.
\]
For any coordinate \(h_j\ne0\), conditioning on all other characters, the probability of this relation is either zero or \(|h_j\widehat H|^{-1}=|h_jH|^{-1}\); this is the uniform fiber size of multiplication by \(h_j\). If a coefficient is not divisible by the exponent, its image contains at least two elements.

If (I) holds, for each fixed cutoff L, the probability of any nonzero integer relation \(0<\max |h_j|\le L\) tends to zero, by a finite union bound in (3). Taking a deterministic slowly increasing cutoff \(L_n\to\infty\) by a diagonal choice yields good tuples of fraction \(1-o(1)\) with no such relation and \(L_n\ge2\) eventually. Every such phase measure tends to product circle measure uniformly weakly and in W₂: every fixed nonconstant torus monomial vanishes eventually on a good tuple, trigonometric polynomials are uniformly dense in continuous functions, and the torus is compact. Uniformity follows by contradiction along a sequence of good tuples. Also \(\mu_{D(H)}^{\otimes r}\) tends W₂ to the product circle measure when \(D(H)\to\infty\) by the equally spaced phase mesh. Thus one may use either comparator on good tuples.

If \(D(H)=d\) is fixed and \(|mH|\to\infty\) for every m not divisible by d, use all nonzero vectors h in \((\mathbb Z_d)^r\) (choose representatives 0,…,d−1). Each of the finitely many nontrivial relations occurs with probability o(1). Good tuples have **exact** uniform product phase law \(\mu_d^{\otimes r}\), by Fourier inversion on \((\mathbb Z_d)^r\). No prime assumption is needed. The absence of relation includes trivial frequencies and sums of distinct selected frequencies; self-inverse coordinates are allowed and indeed required in exponent two.

We verify the equivalence in (I). If exp(H)=D, every element order divides D and an element of order D exists (cyclic decomposition). Hence \(|mH|\ge D/\gcd(D,m)\ge D/m\). Conversely if all images grow, D cannot be bounded along a subsequence: pass to constant D=d and dH={0} there. Thus (I) is exactly exponent divergence.

Under (C), every subsequence has a further subsequence either satisfying (I) or of fixed exponent \(d\ge2\). In the latter case for every \(m\not\equiv0\bmod d\), \(|mH|\ge2\) at every index, so (C) implies \(|mH|\to\infty\). We have therefore proved that under (C), on every subsequence after a further subsequence, for any fixed r=2,4, all but o(1) frequency tuples have phase measure uniformly W₂-close to \(\mu_{D(H)}^{\otimes r}\). Moreover each selected coordinate has mean zero and each product of distinct selected coordinates has mean zero exactly, by (3). These latter properties also follow in the fixed exponent case since the law is exactly product \(\mu_d\).

## 3. Block-centered comparison lemmas

The cyclic companion and the earlier delocalized-row theorem contain the Frobenius-scale permutation perturbation and empirical-to-iid matching lemmas. Here we give the extension to conditioning on an arbitrary **fixed finite number of equal-size labeled vertex blocks**, so that the group conclusion can handle a persistent finite direct factor.

Fix a balanced partition \(\mathcal P\) into k labeled blocks of size N, n=kN. The number k is bounded independently of n; in applications it is fixed. Write \(P_\mathcal P\) for the orthogonal projection off block-constant functions, and \(C=P_\mathcal P A P_\mathcal P\). Write \(C_{ab}\) for its N×N block from classes a,b. For every a,b its row and column sums vanish, since \(P_\mathcal P\) is block diagonal with each block \(I-J/N\). Orthogonal compression yields
\(\|C_{ab}\|_F\le\|A_{ab}\|_F\), also \(\|C\|_F\le F\).
Each diagonal block \(A_{aa}\) is symmetric zero-diagonal. Thus the diagonal estimate from the companion applied within this block reads
\[
 \tag{4}
 \sum_{i\in a}C_{ii}^2\le10\|A_{aa}\|_F^2/N,\qquad
 \sum_i C_{ii}^2\le10F^2/N.
\]
This uses the row-sum formula \(C_{ii}=-2r_i^{(a)}/N+S^{(a)}/N^2\) since \(A_{ii}=0\); Cauchy on each block gives the inequality.

Let \(\pi_a\) be independent uniform permutations of the N positions in each class. For deterministic lists \(u^{(a)},v^{(b)}\) with \(\max|v^{(b)}|\le L\), we claim uniformly that
\[
 \tag{5}
 E\left|\sum_{i\in a,j\in b} C_{ij}u^{(a)}_{\pi_a(i)}v^{(b)}_{\pi_b(j)}/F\right|^2
 \le c L^2\,\frac{\|A_{ab}\|_F^2}{F^2}\left(N^{-1}\sum_{x}|u_x^{(a)}|^2\right)
\]
for a universal c. Same with the small list in the second coordinate. Here \(\pi_a(i)\) is written using any deterministic enumeration of its class.

When a=b, this is exactly the single-block permutation perturbation of the cyclic companion with denominator \(\|A_{aa}\|_F\), multiplied by that block norm squared divided by F²; if the block norm is zero its contribution is zero. To recall that proof, discard diagonal with deterministic Cauchy using (4), and let D be offdiagonal part, q its row sums \(q_i=-C_{ii}\). In the squared sum over ordered pairs of distinct indices, the signed sums for the seven equality patterns are \(\|D\|^2,\|D\|^2,\|q\|^2-\|D\|^2\) (four patterns), and \((\sum q)^2+2\|D\|^2-4\|q\|^2\) (all disjoint). Each is O(\(\|A_{aa}\|_F^2\)), since \(N\|q\|^2\le10\|A_{aa}\|^2\). The permutation expectation is constant on each pattern and in modulus at most \(L^2\) times average \(|u|^2\), by Cauchy. Group signed sums before taking absolute values. This proves (5) for a=b, including small N with empty patterns.

For a≠b, the two permutations are independent. Expand squared modulus; let D₂=\(\|C_{ab}\|_F²\). The four signed coefficient sums for identifying or not identifying row indices i,i', and column indices j,j', respectively are \(D_2,-D_2,-D_2,D_2\) (both equal, row only, column only, neither). Indeed the row-only sum equals \(\sum_i(\sum_j C_{ij})^2-D_2=-D_2\), similarly column-only; subtracting from total zero yields the neither case. Permutation expectations depend only on these equality patterns because each class is permuted independently; as above each is bounded by \(L^2\) times average \(|u|²\). The sum of absolute signed coefficients is \(4D_2\le4\|A_{ab}\|_F^2\), giving (5). The transpose handles a small second list.

Now choose any fixed-dimensional deterministic unit phase-vector list \(q_x\in\mathbb T^r\), x=1,…,N. Permute the same list independently in each class. Compare in each class to an iid sample of N rows with law \(\rho=N^{-1}\sum_x\delta_{q_x}\). Independently generate samples and least-squared-distance matchings in each class; then assign each matched pair by its independent class permutation. The iid array across ALL vertices has exactly the independent law \(\rho\), unconditionally, since conditionally on each sample the matching permutation composed with the class permutation is uniform, and samples/permutations are independent over classes. The expected average squared matching cost per class is o(1) uniformly in the list: partition the compact torus into K_0 fixed cells of diameter ε and match as many within each as possible; expected unmatched fraction ≤K_0/(2√N) from binomial counting. Therefore expected cost ≤ε²+4rK_0/(2√N), then ε→0. Here K_0 has no relation to the finite group K.

Fix any unit deterministic scalar \(s_a,t_b\) for each class (in application character evaluations on K). In the normalized bilinear expression with class-modulated coordinate lists (multiply coordinate a_0 values by s_a on class a, coordinate b_0 values by t_b on class b), each block perturbation bound (5) applies conditionally on matched lists, by splitting product difference into small first list times bounded second, and bounded first times small second. The unit constants do not change the squared bound. Summing all k² block terms, Cauchy gives total squared error at most k² times the sum of block squared errors. Since \(\sum_{a,b}\|A_{ab}\|_F²/F²=1\), its expectation is o(1) uniformly in A and the balanced partition for bounded k. The same holds for any fixed finite family of bilinear outputs (sum squared errors), with possibly different class modulation per output.

Thus the conditional blockwise permutation can be replaced by iid phase rows uniformly in arbitrary A at the original Frobenius scale. We stress that (5) is a comparison in mean square after randomized assignment, not deterministic operator-norm control.

## 4. Iid phase rows to product root or circle rows

We spell out the second comparison, in particular why no row-delocalization is used. For r=2 or 4 suppose the phase measure \(\rho\) on \(\mathbb T^r\) is W₂-close to product phase measure \(\mu_d^{\otimes r}\) where \(2\le d\le\infty\) may vary. Suppose all its coordinates have mean zero and all products of distinct coordinates have mean zero. Couple independent rows \(\xi_i\sim\rho,\zeta_i\sim\mu_d^{\otimes r}\) with per-row distance squared expectation \(e_n=o(1)\), independently over vertices. The conditions apply to good tuples in §2. Let each chosen coefficient pair use distinct components a,b. Let \(s_i,t_i\) be arbitrary deterministic unit complex modulations, possibly different for components, and use the normalized matrix \(M_{ij}=C_{ij}s_i t_j/F\). Its squared Frobenius norm ≤1 and its diagonal squared norm ≤10/N by (4).

Distinct-component diagonal products in either array have mean zero, so the normalized diagonal contributions have L² norm at most \(\sqrt{10/N}\) by independence across vertices. Off diagonal, split difference of \(\xi_i^a\xi_j^b\) and \(\zeta_i^a\zeta_j^b\) as difference in one coordinate times bounded other, twice. For a term \(\sum_{i\ne j}M_{ij}u_iv_j\), both factors are centered in each row, independent across rows, with small \(E|u_i|²\le e_n\) and \(|v_i|\le1\). Squared expectation terms with a vertex occurring only once vanish; identical pairs contribute at most \(e_n\sum|M_{ij}|²\le e_n\), reverse pairs at most \(e_n\sum |M_{ij}M_{ji}|\le e_n\), by Cauchy on each row and on coefficient entries. There are no other surviving patterns. The same holds with small factor in second coordinate. Thus the joint L² comparison error tends to zero, uniformly in C, partition and modulations. For product row law \(\mu_d^{\otimes r}\), forms using disjoint pairs of components are independent even if modulations differ.

Combining §3 and §4 proves BL test comparisons for each good pair and good quadruple, to explicitly described independent target bilinear forms. All estimates uniform in normalized A and partition; no Gaussian replacement or row influence condition occurs. When phase law is exactly product roots, §4 comparison is immediate with \(e_n=0\).

## 5. Empirical law with finite factor

First consider a subsequence \(H_\ell=K\times G_\ell\) as in Theorem2(b), with k=|K| fixed. The uniform labeling induces uniform balanced class assignment \(\boldsymbol k\) and, conditionally on it, independent uniform permutations of G labels within each class. This is exact counting: every balanced assignment admits \((N!)^k\) labelings and independent bijections have precisely this many outcomes.

For a pair of frequencies \((\kappa,\alpha),(\lambda,\beta)\) where κ,λ are K characters and α,β G characters, normalized Fourier coefficient of \(C_{\boldsymbol k}^\sigma\) equals
\[
 F^{-1}\sum_{i,j}(C_{\boldsymbol k})_{ij}\chi_\kappa(k_i)\chi_\lambda(k_j)\,
             \chi_\alpha(g_i)\chi_\beta(g_j)
\]
where \(g_i\) is G label. Choose r=2 G frequencies. By §2 the good fraction is \(1-o(1)\), and good tuples have exactly product \(\mu_d^{\otimes2}\) phase law. Lemmas of §3–4 therefore compare conditional expected bounded Lipschitz tests of the coefficient to the target with those fixed K flags in (1), uniformly over flags and partitions. Similarly for two pairs, their combined r=4 G frequencies are good except o(1) fraction; the joint comparison yields independent comparator forms for fixed K flags. K flags may repeat, but do not create dependencies between disjoint iid phase families. Averaging equally over ALL K flags and G pairs reproduces \(\int f\,d\mathcal R_{\boldsymbol k}\); the bad fraction in G tuples bounds all bad contributions since K flags arbitrary. Conditional two-pair product tests compare to the product of conditional target expectations and after summing give vanishing conditional variance.

In detail, if \(T_n=\int f\,d\nu_n(C_{\boldsymbol k}^\sigma)\), then
\[
 \sup_{\boldsymbol k,A}\left|E[T_n\mid\boldsymbol k]-\int f\,d\mathcal R_{\boldsymbol k}\right|\to0,\qquad
 \sup_{\boldsymbol k,A}\operatorname{Var}(T_n\mid\boldsymbol k)\to0.
\]
Hence \(T_n-\int f\,d\mathcal R_{\boldsymbol k}\to0\) in probability without assuming the random target converges.

Both conditional target and empirical second moments equal \(w=\|C_{\boldsymbol k}\|_F²/F²\le1\) exactly, by Parseval and independence/centering of U,V (unit modulations). For all d≥2 or infinity, uniform phase sum satisfies
\(E|\sum c_i U_i|^4\le3(\sum|c_i|²)^2\).
Indeed expanding four factors, indices occurring only once vanish by mean zero, and the remaining terms are all-four-equal or partitions into two pairs; the latter have at most three patterns whose contributions bounded by coefficient modulus sums squared (also when d=2). Counting all-equal once yields stated bound; more explicitly, for each pair partition sum over distinct indices at most \(\sum_{i\ne j}|c_i|²|c_j|²\), and all-equal contribution \(\sum|c_i|^4\). By conditioning on U and Cauchy on the fourth moments of all linear coefficients of V, as in the cyclic companion,
\[
 E|U^\top M V|^4\le9\|M\|_F^4.
\]
Thus all conditional targets, also the K flag mixture, have fourth moment ≤9.

We detail the random varying target argument. Uniform fourth bound gives relative compactness in W₂ of the entire set of possible target measures, since tails of second moments uniformly vanish and probability tightness holds. For any subsequence, from convergence in probability of empirical-integral differences for a countable bounded Lipschitz convergence-determining family, choose another subsequence with these differences all converging to zero almost surely (summable error choices). On this event, any further subsequence has one subsubsequence of target measures W₂-convergent by uniform compactness; the empirical measures then converge weakly to the same limit and have matching second moments, hence converge W₂ too. This is a pathwise subsequence criterion; since every subsequence has an a.s. further comparison subsequence, it proves
\[
 \tag{6}
 W_2(\nu_n(C_{\boldsymbol k}^\sigma),\mathcal R_{\boldsymbol k})\to0
\]
in probability. No uniform empirical fourth moment is needed. This also works for deterministic targets.

We transfer C to B. Put \(Q_\mathcal P'=Q_\mathcal P-J/n\), an orthogonal projection onto the block-constant contrasts orthogonal to the global constant, rank k−1. The compression \(C=P_\mathcal P B P_\mathcal P\) because \(P_\mathcal P P=P_\mathcal P\). The orthogonal block decomposition relative to \(P_\mathcal P\) and \(Q_\mathcal P'\) on the globally centered subspace yields
\[
 \|B-C\|_F²\le2\|B Q_\mathcal P'\|_F².
\]
Indeed the left is the sum of two offdiagonal block squares plus the Q'Q' block square; symmetry gives equal offdiagonal squares. By permutation symmetry of the uniform balanced assignment, the mean projection \(E Q_\mathcal P'\) commutes with every vertex permutation, hence has constant diagonal and constant offdiagonal entries (all ordered distinct indices equivalent). It annihilates the constant vector, is therefore a scalar multiple of P, and its trace k−1 gives
\[
 E Q_\mathcal P'=\frac{k-1}{n-1}P.
\]
Using \(B=BP\), \(E\|B Q_\mathcal P'\|_F²=\operatorname{tr}(B^\top B E Q_\mathcal P')=(k-1)\|B\|_F²/(n-1)\). Thus
\[
 \tag{7}
 E_\mathcal P\|B-C\|_F²/F²\le2(k-1)/(n-1)\to0.
\]
Pair corresponding Fourier atoms: by Parseval
\(W_2(\nu_n(B^\sigma),\nu_n(C^\sigma))\le\|B-C\|_F/F\to0\) in probability. Pair the corresponding phase variables with C replaced by B using same K flags and U,V; exactly their squared L² distance is \(\|B-C\|_F²/F²\), because unit modulations do not affect second moment under independent centered phase families. Hence the conditional target can use either compressed C or global B in (1), as claimed.

For the uncentered law A, B differs only on pairs where at least one frequency is trivial (group arbitrary), and \(\|A-B\|_F\le F\); thus axis bound \(W_1(\nu_n(A^\sigma),\nu_n(B^\sigma))\le\sqrt{2/n}\) as in cyclic companion. Combined with (6)–(7) proves (2). Absolute value is 1-Lipschitz and both mean values ≤1 by second moment, so normalized FR comparison holds in probability and L¹. The block projection was used only to justify the conditional matching; its energy loss beyond the global projection vanishes in probability even for arbitrarily localized matrices.

## 6. Proof of deterministic sufficiency and subgroup decomposition

For condition (C), on every subsequence choose a further subsequence from §2 with either D→∞ or fixed d with \(|mH|\to\infty\) for every nonmultiple of d. Use §3–5 with single block k=1 (P_\mathcal P=P), and good phase tuples from §2. When D→∞ use \(\mu_{D(H)}\) or circle from §4; when D=d use exact product \(\mu_d\). The same BL, W₂ and W₁ argument gives deterministic comparisons along that subsubsequence. The subsequence criterion proves these comparisons in probability on the entire sequence, with exponent-dependent deterministic comparator. In particular the centering sequence is the mean absolute comparator, proving statement 3 of Theorem1.

Now take an arbitrary group subsequence. If exponents are unbounded, choose a further subsequence D→∞, satisfying (I), so Theorem2(a) follows. Otherwise choose a constant exponent D≥2 on a further subsequence. By the elementary finite abelian group classification each group is a direct sum of cyclic prime-power factors with prime powers dividing D. For finitely many possible prime powers, choose successively further subsequences where each multiplicity is either a fixed finite value or tends to infinity. Let K be direct product of all fixed-multiplicity factors (including trivial when none) and \(G_\ell\) all diverging-multiplicity factors. Since group size tends to infinity, at least one multiplicity diverges. Exponent d of \(G_\ell\) is fixed eventually, namely least common multiple of these prime powers, and d≥2. If m is not divisible by d, then some such prime power \(p^a\) does not divide m, and its individual m-image has ≥2 elements; taking diverging numbers of that cyclic factor makes \(|mG_\ell|\to\infty\). This is precisely Theorem2(b). Finite discarded initial indices irrelevant. No claim that K or d can be chosen uniformly across all original subsequences is needed.

## 7. Necessity and exact counterexamples

Take the sequence of simple graphs each with just one edge with endpoints labeled x,y, plus all other vertices isolated. Write \(t=x-y\ne0\), uniform on \(H\setminus\{0\}\) because (x,y) is uniform ordered distinct pair. For two characters α,β the absolute normalized coefficient before averaging is
\[
 \frac1{\sqrt2}\left|\chi_\alpha(x)\chi_\beta(y)+
                    \chi_\alpha(y)\chi_\beta(x)\right|
 =\frac1{\sqrt2}|1+\chi_{\alpha-\beta}(t)|.
\]
The difference \(\alpha-\beta\) of independent uniform characters is uniform, and evaluation at t of order q maps the dual onto all qth roots with equal fibers. To verify onto, the annihilator of the cyclic subgroup generated by t has index q (by finite abelian duality, or character extension from a subgroup); equivalently use cyclic-factor coordinates whose evaluation images generate roots of least common multiple q. Thus for this graph
\[
 \tag{8}
 \mathrm{FR}(A^\sigma)/n=\sqrt2\,a_q,\qquad
 a_q=\frac1q\sum_{j=0}^{q-1}|\cos(\pi j/q)|.
\]
This is exact for every finite group and every labeling. The elementary trig progression sums give
\[
 \tag{9}
 a_q=
 \begin{cases}q^{-1}\cot(\pi/(2q)),&q\text{ even},\\
 q^{-1}\csc(\pi/(2q)),&q\text{ odd}.
 \end{cases}
\]
For q=2r, the sum is \(1+2\sum_{j=1}^{r-1}\cos(\pi j/q)\), a symmetric Dirichlet sum whose value is \(\sin((r-1/2)\pi/q)/\sin(\pi/(2q))=\cot(\pi/(2q))\). For q=2r+1 it is \(1+2\sum_{j=1}^{r}\cos(\pi j/q)=\sin((r+1/2)\pi/q)/\sin(\pi/(2q))=\csc(\pi/(2q))\). These include q=1 as a harmless formal extension. Even-q values lie strictly below \(2/\pi\) and increase strictly with q, because \(a_q=(2/\pi)x\cot x\) for \(x=\pi/(2q)\) and \(x\cot x<1\) with derivative \((\sin x\cos x-x)/\sin^2x<0\). Odd-q values lie strictly above \(2/\pi\) and decrease strictly with q: \(a_q=(2/\pi)x/\sin x\) whose derivative \((\sin x-x\cos x)/\sin^2x>0\) on \(0<x\le\pi/2\). Both numerator sign inequalities follow by differentiating from zero. Therefore all the values indexed by different positive integer orders are distinct.

If (C) fails, there exist fixed m and bound M with \(2\le |mH|\le M\) along an infinite subsequence. Every element t has order dividing \(m\,\operatorname{ord}(mt)\) (if \((mt)\) has order r then rm t=0), so \(q=\operatorname{ord}(t)\le mM\). On that subsequence
\[
 \Pr(mt=0)=\frac{|H|/|mH|-1}{|H|-1},\qquad
 \Pr(mt\ne0)=\frac{|H|-|H|/|mH|}{|H|-1}.
\]
These are respectively ≥\(1/(2M)\) eventually, and ≥1/2. The event \(mt=0\) means \(q\mid m\); on its complement \(q\nmid m\). These two nonempty order sets lie within a finite common range \(2,\ldots,mM\), so by (9) their coefficient sets have a strictly positive distance \(\eta\) (depending only on m,M). For any deterministic real c_n, at least one of the two sets has no point within \(\eta/3\) of c_n (otherwise two cross-set points would be within \(2\eta/3\)). Consequently
\[
 \liminf \Pr\{|\mathrm{FR}(A^\sigma)/n-c_n|\ge\eta/3\}\ge1/(2M)
\]
on that subsequence. This proves failure of statement 3, and hence of 2 as well since mean comparison would imply 3. Together with §6 this completes Theorem1.

For a concrete counterexample take \(H=(\mathbb Z_2)^k\times\mathbb Z_3\), k→∞. A uniform nonzero t has asymptotic probability 1/3 of order2, and 2/3 of order6 (the zero elementary-component exception has probability tending zero). Formula (8) gives limiting law with probabilities 1/3 and 2/3 at
\[
 \frac1{\sqrt2},\qquad \frac{\sqrt2(2+\sqrt3)}6,
\]
respectively. These constants differ strictly. This phenomenon is caused by a persistent finite exceptional factor rather than finite-frequency diagonal axes.

Finally necessity for the **circle** phase comparator if (I) fails: choose a subsequence with exponent bounded by some finite D_0. The order q in (8) is then ≤D_0, and all finite q values \(\sqrt2 a_q\) are unequal to the circle value \(2\sqrt2/\pi\), with a positive minimum distance for q=2,…,D_0 by (9). For the one-edge graph \(\|A-B\|_F²\le4/n\); hence the circle comparator means converge to \(2\sqrt2/\pi\) (coupled A and B forms differ in L² by normalized Frobenius difference). Thus circle comparator mean—and hence proposed empirical law—fails to approximate the original ratio uniformly in probability on that subsequence. Sufficiency was proved in §2, §6. This also shows that even groups satisfying (C) of bounded exponent need genuine discrete phase laws, not just a continuous-circle replacement.

## 8. Priority and limitations

Primary historical question: Gupta–Iosevich arXiv:2606.15475v2 Q11.3 cyclic group typical random labeling. Prior relevant source-family results: Gupta et al arXiv:2607.15598 Thm5.1 random-graph minimum linear order; arXiv:2610.31807 §7 collision dimension; arXiv:2610.36276 optimization for complete bipartite/multipartite families. They do not state the group-sequence torsion classification presented here. The all-density delocalized-row spectral-law companion remains valid for arbitrary abelian groups under its row condition; our counterexample has highly localized rows and does not contradict it. The earlier cyclic Haar companion proof supplies the single-block signed permutation-matching lemma, product phase coupling and empirical moment upgrade, now extended by block-conditioning and group arithmetic. Classical finite abelian group structure and duality, compact torus Fourier inversion, and fourth-moment bounds are credited as standard.

Supplemental direct WRS screen Dec25 2026: title/abstract index 12,447 papers / 12,637 versions, “Fourier ratio finite abelian torsion random labeling” 0; fulltext 12,635 versions / 94,357 pages, “Fourier ratio random labeling torsion” 0, “Gupta Iosevich Fourier ratio root unity random labeling” 0. Earlier same-day direct source and cyclic Haar searches also zero. Indexed queries “Fourier ratio finite abelian random labeling localized graph,” “Fourier ratio graph single edge random labeling order,” “random labelling Fourier graph finite abelian groups torsion phase concentration” returned standard abelian Fourier material and adjacent work, no matching classification located. Priority provisional.

No all-label result, no minimum or optimized random-graph ratio claim, no limit of the random conditional target for all arbitrary kernels without additional kernel hypotheses, no universal deterministic centering when (C) fails, no nonabelian extension. Only comparison on the stated asymptotic normalization scale. This extends the same original research program rather than counting another original open question. No human review, no Lean verification.
