# Exact asymptotic Fourier complexity of random weighted graphs over every finite abelian coordinate group

Blake Stone. December 25, 2026. Private mathematical-review candidate; no novelty or external-review claim.

## 1. Source, contribution and statement

V. Gupta, A. Iosevich, J. Iosevich, B. Song and H. Tian, *Edge complexity of graphs*, arXiv:2607.15598v1 (July 2026), Theorem 5.1, establish the optimal linear order of the minimum Fourier ratio of an Erdős–Rényi graph G(n,p_n) with high probability when n p_n/log n→∞ and p_n is bounded away from 1. This positively answers a question of Gupta–Iosevich, *Fourier Ratios of Graph Kernels: Energy Bounds, Optimal Labelings, and Recovery*, arXiv:2606.15475v2, Question 11.3 (Erdős–Rényi portion). The same source's Question 11.9 asks about noncyclic finite abelian coordinate groups as well as infinite-volume limits; our all-group formulation and exact random limit address the former portion, not the infinite-volume question. We credit their order theorem and their convex-Lipschitz concentration+permutation-union framework. The result here is a sharper exact limit, simultaneously for every vertex labeling, allowing p_n to approach either 0 or 1 in a suitable regime. It also treats bounded weighted random graphs, and replaces cyclic coordinate groups by all finite abelian groups at once. The resulting limiting distribution depends on the fraction of order-at-most-two characters, giving an exact distinction between real and complex Fourier coordinates.

For every integer n≥2, let A_n be a real symmetric n×n random matrix with diagonal zero and independent identically distributed upper-triangular entries Y_{ij} in [0,1], 1≤i<j≤n. Their distribution may depend on n; write m_n=E Y, v_n=Var Y>0, b_n=E Y²=m_n²+v_n. Assume
\[
 \frac{n v_n}{\log n}\longrightarrow\infty. \tag{1}
\]
No independence across n is assumed; for almost-sure statements take any joint realization of the prescribed marginal arrays. Let X_n=A_n-m_n(J-I).

For a finite abelian group H of order n and a labeling σ:H→[n] (bijection), regard the matrix as a function on H² by assigning its entries at labels x,y. Let the Fourier transform have the same normalization as in the source,
\[
 \widehat{A}_{H,\sigma}(\alpha,\beta)
 =\frac1n\sum_{x,y\in H} A_n(\sigma(x),\sigma(y))
            \chi_\alpha(x)\chi_\beta(y),\quad \alpha,\beta\in\widehat H.
 \tag{2}
\]
Here χ are unit complex characters, and replacing both by conjugates has no effect on the statements. H and its dual are written additively. Norms are over the n² Fourier entries with counting measure, and \(\mathrm{FR}_{H,\sigma}(A)=\|\widehat{A}_{H,\sigma}\|_1/\|\widehat{A}_{H,\sigma}\|_2\) for nonzero A. The cyclic minimum agrees with the source's invariant.

Put
\[
 t_H=|\{\alpha\in\widehat H:2\alpha=0\}|=|H[2]|,\quad \tau_H=t_H/n .
\]
Let \(\gamma_R\) denote the law on \(\mathbb C\) of a real standard normal variable (imaginary part zero); let \(\gamma_C\) be the circular complex normal law of (Z_1+iZ_2)/sqrt(2) for independent real standard normals. Both have E|Z|²=1. Define
\[
 \gamma_H=\tau_H^2\gamma_R+(1-\tau_H^2)\gamma_C,\qquad
 c_H=\tau_H^2\sqrt{2/\pi}+(1-\tau_H^2)\frac{\sqrt\pi}2 .
 \tag{3}
\]
The corresponding magnitude law is a mixture of the standard half-normal |Z_1| and the Rayleigh law in Fourier normalization, with density 2r exp(−r²) for r≥0. In this paper W_q denotes ordinary q-Wasserstein distance on the Euclidean complex plane, not a metric on adjacency matrices.

**Theorem 1.** Under (1), almost surely, simultaneously over all abelian coordinate groups of order n and all vertex labelings,
\[
 \sup_{|H|=n,\sigma}
 W_2\left(\frac1{n^2}\sum_{\alpha,\beta}
       \delta_{\widehat X_{H,\sigma}(\alpha,\beta)/\sqrt{v_n}},
       \gamma_H\right)\longrightarrow0 . \tag{4}
\]
For the uncentered A in place of X the same holds in W_1 (not generally W_2).
Moreover, A_n is eventually nonzero almost surely, and
\[
 \sup_{|H|=n,\sigma}
 \left|\frac{\mathrm{FR}_{H,\sigma}(A_n)}
 {n\sqrt{v_n/b_n}}-c_H\right|\longrightarrow0
 \quad\text{almost surely}. \tag{5}
\]
The supremum may be taken over one representative of each isomorphism type, equivalently all finite abelian coordinate groups because isomorphisms merely permute coordinates and characters.

**Corollary 2.** For G(n,p_n) with n p_n(1−p_n)/log n→∞, the minimum, maximum and every individual cyclic labeling Fourier ratio satisfy
\[
 \frac{\mathrm{FR}_{\min}(G(n,p_n))}{n\sqrt{1-p_n}},
 \quad \frac{\mathrm{FR}_{\max}(G(n,p_n))}{n\sqrt{1-p_n}}
 \ \longrightarrow\ \frac{\sqrt\pi}2
 \quad\text{almost surely}, \tag{6}
\]
and the convergence is uniform over labelings. The normalized centered complex Fourier empirical law converges to \(\gamma_C\) in W_2, uniformly over labelings; the uncentered one in W_1. In particular even the optimal labeling cannot improve the leading constant in this random regime. The condition covers the original Theorem 5.1's entire range, and also many nearly complete graphs.

If one permits all finite abelian coordinate groups, write n=2^k m with m odd. Then the minimum of \(\mathrm{FR}_{H,\sigma}(A_n)/(n\sqrt{v_n/b_n})\) over H and σ differs by o(1) almost surely from
\[
 \frac1{m^2}\sqrt{2/\pi}+
 \left(1-\frac1{m^2}\right)\frac{\sqrt\pi}2 . \tag{7}
\]
The leading optimal constant for powers of two is thus \(\sqrt{2/\pi}\), attained asymptotically using elementary abelian 2-groups, rather than \(\sqrt\pi/2\) for cyclic coordinates. For odd n both approaches have the same limiting constant. Formula (7) holds without an assumption that the odd part m has a limit. This statement concerns optimizing the invariant over coordinate group types, not graph Cayley-host embeddings.

## 2. Exact frequency covariance and uniform one-frequency CLT

Fix n, H and σ. The normalized centered coefficient at α,β is
\[
 U_{\alpha,\beta}=\frac{\widehat X(\alpha,\beta)}{\sqrt v}
   =\sum_{\{x,y\}\subset H,\ x\ne y} a_{xy}
           \frac{Y_{\sigma(x),\sigma(y)}-m}{\sqrt v},
 \qquad
 a_{xy}=\frac{\chi_\alpha(x)\chi_\beta(y)
                +\chi_\alpha(y)\chi_\beta(x)}n .
\]
The sum is over unordered pairs once, each variable independent and centered with variance 1. Thus E U=0 and \(|a_{xy}|≤2/n\). Orthogonality \(\sum_{x\in H}\chi_\lambda(x)=n\,1_{\lambda=0}\) gives the exact covariance and pseudocovariance
\[
 \begin{split}
 {\mathbb E}|U_{\alpha,\beta}|^2
  &= 1+1_{\alpha=\beta}-2/n,\\
 {\mathbb E}U_{\alpha,\beta}^2
  &=1_{2\alpha=0,\ 2\beta=0}
     +1_{\alpha+\beta=0}
     -\frac2n1_{2(\alpha+\beta)=0}.
 \end{split} \tag{8}
\]
To see the first formula, expanding squares and converting the cross-term from unordered to ordered distinct pairs yields
\[
 n^{-2}\{n(n-1)+\sum_{x\ne y}
       \chi_{\alpha-\beta}(x)\overline{\chi_{\alpha-\beta}(y)}\}
 =1-2/n+1_{\alpha=\beta}.
\]
For the second formula, expanding a_{xy}² gives
\[
 n^{-2}\left\{\sum_{x\ne y}\chi_{2\alpha}(x)\chi_{2\beta}(y)
      +\sum_{x\ne y}\chi_{\alpha+\beta}(x)\chi_{\alpha+\beta}(y)\right\}.
\]
The unrestricted ordered sums respectively equal
\(n^2 1_{2\alpha=0,2\beta=0}\) and
\(n^2 1_{\alpha+\beta=0}\); both omitted diagonal sums equal
\(n 1_{2(\alpha+\beta)=0}\), proving (8).
In particular the exceptional set \(\{\alpha=\beta\text{ or }\alpha=-\beta\}\) has at most 2n ordered pairs, and all second moments, exceptional or not, are at most 2. No exceptional-frequency smallness claim on a realized matrix is needed.

Consider generic pairs outside that exceptional set. If both characters have order at most two, they are real-valued ±1, so U is real and has variance 1−2/n, tending to one. Otherwise the complex variance tends to one and the pseudocovariance is either 0 or −2/n. Writing U=Re U+i Im U gives
\[
 E(\Re U)^2=\tfrac12(E|U|^2+\Re E U^2),\quad
 E(\Im U)^2=\tfrac12(E|U|^2-\Re E U^2),\quad
 E(\Re U\,\Im U)=\tfrac12\Im E U^2.
\]
The real-imaginary covariance matrix tends to I_2/2 in the non-real case. All individual summands in this two-dimensional vector have Euclidean norm at most \(2/(n\sqrt{v})\), deterministically, since the upper entries lie in [0,1]. By (1) this tends to zero; indeed n²v→∞ suffices here. The multivariate Lindeberg–Feller central limit theorem (or scalar Cramér–Wold Lindeberg theorem) now proves convergence to \(\gamma_R\) in the both-real case, or \(\gamma_C\) in the other case. For a direction of zero limiting variance in the real case, convergence to zero follows directly by its variance, so no nondegeneracy assumption is required.

This CLT is **uniform over all generic pairs of the indicated type, all H and σ** in the following exact sense. For any fixed continuous function f:\(\mathbb C\to\mathbb R\) satisfying \(|f(z)|≤C(1+|z|)\), expectations converge uniformly to the appropriate limit expectation. Otherwise choose a violating sequence of frequency pairs/groups/labelings (possibly along a subsequence of n), for which the same deterministic summand bound and covariance limits apply. Lindeberg–Feller gives weak convergence along that sequence, while the uniform second-moment bound \(E|U|²≤2\) gives uniform integrability of f and hence convergence of expectations, contradiction. In particular f=|z| is allowed. This argument does not require any independence between Fourier coefficients.

Among all ordered pairs, exactly \(t_H²\) pairs have both characters real, including at most 2n exceptional pairs. Averaging the uniform expectations and bounding exceptional contributions by \(C(1+\sqrt2)\) therefore gives
\[
 \sup_{|H|=n,\sigma}
 \left| E\left[\frac1{n²}\sum_{\alpha,\beta}f(U_{\alpha,\beta})\right]
       -\int f\,d\gamma_H\right|\to0 . \tag{9}
\]
In particular this computes the exact mean absolute coefficient, not just its order.

## 3. Uniform concentration over all vertex arrangements and abelian groups

We use the standard convex-Lipschitz concentration inequality for independent variables supported in [0,1], as in Gupta et al. Theorem 5.3 (their reference Wainwright, *High-Dimensional Statistics*, Theorem 3.24). In a universal-constant form, if g is convex and L-Lipschitz in Euclidean distance on the vector of independent input variables, then
\[
 \mathbb P(|g-Eg|>u)\le C_0\exp(-c_0 u²/L²)
 \tag{10}
\]
for all u>0, with absolute constants. The expectation-centered formulation is exactly the one used by the source; any constant-factor variant also suffices.

Fix a convex Lipschitz function f:\(\mathbb C\simeq\mathbb R²\to\mathbb R\) with Lipschitz constant L_f. Let \(\Phi_{H,\sigma}=(1/n²)\sum f(U_{\alpha,\beta})\) as a function of the \(n(n-1)/2\) independent real variables Y. Each U is affine in these variables, so Φ is convex. For two input vectors ξ,ξ', by the entrywise Lipschitz property, Cauchy–Schwarz over n² frequencies, unitarity of the two-dimensional Fourier transform, and two copies of each off-diagonal difference,
\[
 \begin{split}
 |\Phi(\xi)-\Phi(\xi')|
 &\le\frac{L_f}{n²\sqrt v}\sum_{\alpha,\beta}
       |\widehat A(\xi-\xi')(\alpha,\beta)|\\
 &\le\frac{L_f}{n\sqrt v}\|\widehat A(\xi-\xi')\|_F
 =\frac{\sqrt2 L_f}{n\sqrt v}\|\xi-\xi'\|_2 .
 \end{split}\tag{11}
\]
The centered constant cancels. Consequently the fixed H,σ probability in (10) is at most \(C_0\exp(-c u² n² v/L_f²)\). If f is constant there is no deviation, so L_f=0 causes no issue.

There are at most \(n^{1+\lfloor\log_2 n\rfloor}\) isomorphism types of finite abelian group of order n: each is described by a list of cyclic invariant factors (each ≥2 and ≤n) of length at most \(\lfloor\log_2 n\rfloor\). It suffices to count all lists, giving this coarse bound. For any type H there are n! labelings. Therefore summing the individual failure probabilities gives, for each fixed u>0 and fixed nonconstant convex Lipschitz f,
\[
 \begin{split}
 \mathbb P\left(\sup_{|H|=n,\sigma}
       \left|\Phi_{H,\sigma}-E\Phi_{H,\sigma}\right|>u\right)
 &\le C_0\exp\{n\log n+O((\log n)^2)
                     -c u² n² v/L_f²\}.
 \end{split}\tag{12}
\]
Condition (1) makes the exponent ≤−n log n eventually for fixed u,f, hence summable over n. By Borel–Cantelli applied at all positive rational u, and (9), almost surely
\[
 \sup_{|H|=n,\sigma}\left|\Phi_{H,\sigma}-\int f\,d\gamma_H\right|\to0
 \tag{13}
\]
for each fixed convex Lipschitz f. A countable family of such f may be used simultaneously by intersection of full-measure events. No independence across n is used. This concentration is for dependent Fourier outputs as functions of independent input variables, not an assumption that all n² frequencies are independent.

## 4. From convex test functions to the complete complex empirical law

We now prove (4), not merely a coefficientwise CLT or convergence of the first moment. Write
\(\nu_{n,H,\sigma}=n^{-2}\sum\delta_{U_{\alpha,\beta}}\). By exact Parseval,
\[
 \int |z|²\,d\nu_{n,H,\sigma}=\frac{2}{n²v}
   \sum_{i<j}(Y_{ij}-m)² .
 \tag{14}
\]
The right side does not depend on H or σ and has expectation (n−1)/n. The independent summands lie in [0,1], with individual variance at most their mean v, because a variable in [0,1] has second moment no larger than its first. Bernstein's inequality implies that for each ε>0 the event that (14) differs from its expectation by more than ε has probability at most 2 exp(−c_ε n² v). These probabilities are summable by (1); rational ε+Borel–Cantelli give a.s. convergence to 1. In particular the random measures in (14) have uniformly bounded second moments eventually.

For a countable set of directions take every \(u=(u_1,u_2)\in\mathbb Q²\) and every \(q\in\mathbb Q\), and set \(f_{u,q}(z)=(u_1\Re z+u_2\Im z-q)_+\). These are convex Lipschitz, and (13) holds simultaneously for the entire countable family on the probability-one event just established. All their integrals are well-defined and continuous under weak convergence along sequences with bounded second moments, by the same tail uniform integrability argument used in §2.

On this event, suppose (4) fails. Then there is a subsequence n and H_n,σ_n such that the displayed W_2 distance is bounded below by some positive value. By compactness of [0,1] pass to a further subsequence with \(\tau_{H_n}²\to\theta\). The target measures \(\gamma_{H_n}\) converge in W_2 to \(\gamma_\theta=\theta\gamma_R+(1-\theta)\gamma_C\): for instance couple the mixtures by the same uniform random selector and two independent Gaussian samples; discrepancy occurs only when selectors yield different types, probability tending to zero, and expected squared discrepancy on that event is bounded. The empirical measures are tight by (14); choose a weakly convergent subsequence with limit ν. Its second moment is at most 1 by Fatou/Portmanteau.

For every rational u,q, weak convergence with uniform integrability and (13) give
\[
 \int f_{u,q}\,d\nu=\int f_{u,q}\,d\gamma_\theta .
\]
For a fixed rational direction, both hinge integrals are 1-Lipschitz in the threshold q, extending equality to all real thresholds. For any integrable real variable T, the function \(q\mapsto E(T-q)_+\) has right derivative \(-\mathbb P(T>q)\) by dominated difference quotients, so it determines its distribution. Thus the scalar projections of ν and γθ are the same for every rational direction. Equality for all real directions follows, for example, from continuity of characteristic functions in their vector argument and density of rational directions. Characteristic function uniqueness (equivalently Cramér–Wold) yields \(\nu=\gamma_\theta\). Since its second moment is exactly 1 and (14) converges to 1, the standard characterization of W_2 convergence by weak convergence plus convergence of second moments gives \(W_2(\nu_{n,H_n,\sigma_n},\gamma_\theta)\to0\). Triangle inequality with the target mixture contradicts the selected subsequence. This proves the full uniform convergence (4). It is a distributional statement on complex Fourier coefficients with their phases retained, not just magnitudes.

The radius map z↦|z| is 1-Lipschitz, so its push-forwards converge uniformly in W_2 as well. In particular first moments converge uniformly, giving \(\|\widehat X_{H,\sigma}\|_1/(n²\sqrt v)-c_H\to0\). The first moments in (3) follow directly by integrating the normal density and \(\int_0^\infty2r² e^{-r²}dr=\sqrt\pi/2\).

For the uncentered coefficients note that the Fourier transform of \(m(J-I)\) has n m at the (0,0) entry from J and −m on the inversion permutation of characters from I. Thus its \(\ell^1\) norm is exactly \(2m(n-1)\) (the common entry cancels by m); in particular ≤2mn. The empirical measures of corresponding uncentered and centered coefficients can be coupled entry by entry, giving W_1 distance≤ \(2m/(n\sqrt v)\to0\) uniformly in H,σ, by (1) and m≤1. Triangle inequality proves the asserted complete W_1 law, including the mean absolute value. The W_2 assertion should not be transferred to the uncentered array in general because the zero-frequency mean carries appreciable second-moment mass.

## 5. Fourier ratio and optimal group

Exact Parseval also gives
\[
 \|\widehat A_{H,\sigma}\|_2²=2\sum_{i<j}Y_{ij}²,
\]
independent of H,σ. These independent squares lie in [0,1] with mean b and variance≤b. Applying the same Bernstein estimate using b≥v shows
\[
 \frac{\|\widehat A_{H,\sigma}\|_2}{n\sqrt b}\longrightarrow 1
 \quad\text{a.s.}
\]
uniformly in H,σ. In particular A is eventually nonzero almost surely, and denominator issues on finitely many n do not affect the conclusion. Together with the uncentered empirical first moment, the exact decomposition
\[
 \frac{\mathrm{FR}_{H,\sigma}(A)}{n\sqrt{v/b}}
   = \frac{\|\widehat A_{H,\sigma}\|_1/(n²\sqrt v)}
            {\|\widehat A_{H,\sigma}\|_2/(n\sqrt b)}
\]
proves (5); c_H is bounded uniformly and the denominator converges to 1.

For Bernoulli(p), b=p, v=p(1−p), so the scaling is exactly n sqrt(1−p). The cyclic group has t_H=1 if n odd, 2 if n even, hence τ_H²→0. Formula (6) follows immediately. All labels have the exact leading asymptotic; the previous linear-order result is recovered and sharpened. This is valid even when p→0 or p→1 as permitted by (1). Graphs with n min(p,1−p) comparable to or smaller than log n are not covered here.

Finally the real Gaussian first absolute moment \(\sqrt{2/\pi}\) is strictly smaller than the complex one \(\sqrt\pi/2\) (equivalently 8<π²). Thus c_H decreases as τ_H² increases. In a finite abelian group of order n=2^k m with m odd, the subgroup H[2] has order at most 2^k, since it is a subgroup of the 2-Sylow subgroup of order 2^k. Equality is achieved by \(H=(\mathbb Z/2\mathbb Z)^k\times\mathbb Z/m\mathbb Z\). Also the dual has the same character count by the finite abelian classification (each even cyclic factor contributes two solutions to 2α=0, each odd factor one). Therefore the smallest c_H is precisely (7). Since the error bound is uniform, minimization over all types and labelings preserves this deterministic leading constant. No assertion that a particular type or labeling exactly minimizes the finite-n random objective is made.

## 6. Prior art and limits of the contribution
- Gupta–Iosevich–Iosevich–Song–Tian arXiv:2607.15598v1 §5 Thm5.1 (and Thm5.3 for concentration), https://arxiv.org/pdf/2607.15598, exact order Θ(n) in the stated random regime. Their concentration apparatus, including union over n! labelings, is prior and explicitly reused; the one-frequency Gaussian law gives the exact constant and, via the convex tests, a full empirical law. They do not give the coefficient or all abelian group optimization in Theorem 5.1.
- Gupta–Iosevich arXiv:2606.15475v2 §2, §11, https://arxiv.org/pdf/2606.15475, origin of the cyclic Fourier complexity invariant and random-graph question. Same counting normalization.
- Classical Fourier-transform CLT and periodogram Gaussian/exponential limits are prior, not a contribution. Particularly B. Bercu and W. Bryc, *Asymptotic results for empirical measures of weighted sums of independent random variables*, Electron. Commun. Probab. 12 (2007), 184–199, DOI10.1214/ECP.v12-1273, arXiv:math/0607687, Theorem1.1 and its empirical-periodogram corollary give a.s. normal empirical laws for small approximately orthogonal weight arrays, including periodogram limits. The present dependence on symmetric matrix entries, triangular variance regime, simultaneous adversarial vertex-label and abelian-group optimization, and real/circular mixture are the scope of the new candidate rather than fixed-coordinate empirical Fourier normality.
- Gupta–Iosevich arXiv:2609.23842 establishes weighted hardness/symmetry, not this random weighted limit. The source's weak-product equality question is already refuted by TruReturing, https://the-omega-institute.github.io/trureturing-mdbook/Blueprint/D5/S3/Combinatorics/Graph/EdgeComplexityWeakProductRefutation.html; we do not claim that result or address deterministic equality classification.
- Current indexed literature checks (Dec25, 2026) exact terms for random graph Fourier ratio asymptotic constant, Rayleigh law, arbitrary abelian group Fourier ratio, source IDs and authors found above close papers but no exact uniform coefficient. Internal public repo code search of 2607.15598, 2606.15475 returned zero matching files. Separate direct WRS registry scope check (12,447 works/12,635 indexed PDF versions): exact source IDs 2607.15598 and 2606.15475 both zero matching works, full-text query `Gupta Iosevich edge complexity Rayleigh` zero matching pages. Provisional prior screen only. An independent numerical formula check evaluated both exact covariance expressions (8) on all 1,087 ordered character pairs across nine cyclic/product abelian groups, using complex roots and direct upper-triangular coefficient sums (tolerance 10^-11); all passed, not a proof substitute. A fixed-label Gaussian coefficient limit alone is familiar and cannot support a novelty claim.
- No conclusion on the sharp sparse threshold, general dependent/inhomogeneous edges apart from the fixed-edge and regular extensions in Section 7, unbounded entries, finite-n exact labels, connectivity, fixed-degree random regular graphs, or universal deterministic graph structure. No Lean verification or human expert review claimed. All weak/Wasserstein statements are for empirical **Fourier coefficients**, not eigenvalues of random matrices or spectral-radius distributions.


## 7. Uniform fixed-edge-count and random regular graph extension

A conditional-law argument transfers the same complete uniform empirical and exact ratio conclusions to two dependent-edge models. This is a further answer to the random regular portion of Gupta–Iosevich Question 11.3, in the growing-degree regime. Source order proof for G(n,p) alone did not address this dependent model.

**Theorem 3.** For integers \(0<M_n<\binom n2\), let \(G_n\) have the uniform labeled simple graph law with exactly \(M_n\) edges, and put \(p_n=M_n/\binom n2\), \(v_n=p_n(1-p_n)\). Alternatively, for integers \(0<d_n<n-1\) with \(nd_n\) even, let \(G_n\) have the uniform labeled simple \(d_n\)-regular graph law, and put \(p_n=d_n/(n-1)\), \(v_n=p_n(1-p_n)\), \(M_n=nd_n/2\). Assume condition (1) along the sequence under consideration. Then Theorem 1 and Corollary 2 hold for these graphs with \(m_n=b_n=p_n\); they hold on any joint realization of their marginal laws, simultaneously in all labelings and all finite abelian coordinate groups. In the regular case the hypothesis is equivalent, up to bounded factors tending to one, to \(d_n(n-1-d_n)/[(n-1)\log n]\to\infty\), equivalently \(\min(d_n,n-1-d_n)/\log n\to\infty\).

Proof. For clarity, first take Erdős–Rényi G(n,p) with p=M/K, K=\(\binom n2\) and M integer. Write T for the number of edges, a binomial(K,p) variable. The value M is a mode: successive-mass ratios are
\[
 \frac{\mathbb P(T=k+1)}{\mathbb P(T=k)}
  =\frac{K-k}{k+1}\frac{p}{1-p},
\]
decreasing in k, greater than 1 at k=M−1 (ratio (K−M+1)/(K−M)), less than 1 at k=M (ratio M/(M+1)). Since T has K+1 possible values, \(\mathbb P(T=M)\ge1/(K+1)\). Conditional on this event, the graph is exactly uniform with M edges. Thus the exponentially small uniform-deviation probability in (12) increases by at most a factor K+1 under this conditioning.

For the random regular case, we need similarly a quantitative conditioning probability. Let \(N(\mathbf e)\) denote the number of labeled graphs with exact degree vector \(\mathbf e=(e_1,\ldots,e_n)\). The classical degree-balancing count inequality says that for a fixed sum of the coordinates the count N is maximized at balanced degree vectors (coordinates differing by at most one). This is explicitly Lemma 8 of M. Isaev, T. Makai, B. D. McKay, P. Prałat, J. Tan, M. Zhukovskii, *Canonical Labelling of Random Regular Graphs*, ICALP 2026, DOI10.4230/LIPIcs.ICALP.2026.114, arXiv:2602.17567. We credit it and give a short self-contained argument for the exact comparison needed.

Suppose \(e_i\ge e_j+2\). Define the balanced step \(\mathbf e'\) by reducing coordinate i by one and increasing j by one. Form fibers of all graphs realizing either vector by fixing the entire graph on vertices outside \(\{i,j\}\) and the presence or absence z∈{0,1} of the edge ij. For every outside vertex u the prescribed remaining degree deficit (its target degree minus its degree in the fixed graph) is identical for the two vectors. If any deficit is outside {0,1,2}, this fiber has no realizations of either type. The vertices with deficit 0 have neither i- nor j-edge, with deficit 2 have both, and with deficit 1 have exactly one. Let C be the number with deficit 2 and E the number with deficit 1. For the original vector the number of exclusive vertices assigned to i must be \(a=e_i-C-z\); the number assigned to j is \(b=e_j-C-z\). If \(a+b\ne E\) or either a or b is negative, the original fiber is empty. Otherwise there are exactly \(\binom E a\) realizations of the original vector. Since a−b=e_i−e_j≥2, we have a≥1 and b≥0; the new assignment counts a−1,b+1 are feasible. The new fiber has size \(\binom E{a-1}\ge\binom E a\), since their ratio is a/(b+1)≥1. The inequality also holds for an empty original fiber. Summing over all fixed graphs and z proves \(N(\mathbf e')\ge N(\mathbf e)\). The balancing step strictly decreases sum of coordinate squares (difference −2(e_i−e_j)+2≤−2) and preserves total degree sum. Repetition terminates at a vector differing by at most one. If \(\sum e_i=nd\), d integer, that vector is exactly (d,...,d). Thus the regular degree vector maximizes the number of realizations among all vectors with nd/2 edges; since some labeled graphs with that edge count exist, the regular count is positive. This also shows existence under the parity and range conditions without appealing to enumerative asymptotics.

The total number of labeled graphs with M=nd/2 edges is the sum over their degree vectors, and there are at most n^n vectors with each coordinate a number in {0,...,n−1}. The maximum count is attained at (d,...,d), so under uniform G(n,M) the regular degree event has probability ≥n^{-n}. Combining with the exact binomial mode estimate gives
\[
 \mathbb P_{G(n,p)}(\text{every vertex has degree }d)
 \ge \frac{n^{-n}}{K+1}. \tag{17}
\]
Conditional on this event, the graph has the desired uniform labeled regular graph law, since every graph in the event has exactly M edges and hence equal Bernoulli probability. No approximate independence of regular graph edges is asserted.

Under either conditioning, for each fixed rational-direction hinge test f and each fixed ε>0, the failure probability that the uniform empirical test differs from the unconditional expectation by >ε is multiplied by at most \((K+1)n^n\). From (12) its conditional bound is at most
\[
 C_0\exp\{2n\log n+O((\log n)^2)-c\varepsilon² n²v/L_f²\}. \tag{18}
\]
By (1), this remains summable, indeed ≤exp(−n log n) eventually. The unconditional expectation comparison (9) is deterministic and still the reference for the concentration event; there is no need to identify a conditional mean. Intersect full-probability Borel–Cantelli events for the countable rational hinge family exactly as in Section 4. In these conditioned models the centered Frobenius moment is deterministic, because
\[
 \sum_{i<j}(A_{ij}-p)^2
 = M(1-p)^2+(K-M)p²=K p(1-p)=Kv.
\]
Thus (14) equals (n−1)/n exactly. The denominator for the uncentered graph likewise has square \(2M=n(n-1)p\). All remaining proof steps (W_2 subsequence argument with projections, uncentered W_1 coupling, and arithmetic group minimization) are deterministic operations on the coefficients and apply verbatim. This proves the theorem. In particular almost sure convergence holds irrespective of dependencies between different n, not just convergence in probability. ∎

For fixed d or bounded complement degree, this argument does not cover the regime: its condition (1) fails and its concentration estimate cannot pay the labeling and conditioning costs. We do not settle the original random-regular question in that range. The current exact coefficient goes beyond the ER order theorem and covers every genuinely growing high-degree regular and fixed-density regime with the displayed logarithmic separation.

Prior scope for this extension: identified direct recent works on regular-graph canonical labeling and the exact balanced-degree count (credited above). The related Gupta–Ferguson–Iosevich–Iosevich–Tian–Song arXiv:2610.31807v1 studies regular graph constructions and collision dimension under random labeling, but not the above uniform exact coefficient or regular empirical law. Indexed Dec25, 2026 queries for "Fourier ratio" "random regular graph" exact graph labeling and "edge complexity" "random regular" Fourier ratio asymptotic returned these neighboring papers and the source; no exact regular coefficient found. Direct WRS gate for this extension is requested; prior provisional.

## References
1. V. Gupta, A. Iosevich, J. Iosevich, B. Song, H. Tian, *Edge complexity of graphs*, arXiv:2607.15598v1, 2026.
2. V. Gupta, A. Iosevich, *Fourier Ratios of Graph Kernels: Energy Bounds, Optimal Labelings, and Recovery*, arXiv:2606.15475v2, 2026.
3. M. J. Wainwright, *High-Dimensional Statistics: A Non-Asymptotic Viewpoint*, Cambridge University Press, 2019, Theorem 3.24.
4. B. Bercu and W. Bryc, *Asymptotic results for empirical measures of weighted sums of independent random variables*, Electron. Commun. Probab.12 (2007),184–199, DOI10.1214/ECP.v12-1273.
5. V. Gupta, A. Iosevich, *Edge complexity of weighted graphs: involutory symmetries and NP-hardness*, arXiv:2609.23842, 2026.
