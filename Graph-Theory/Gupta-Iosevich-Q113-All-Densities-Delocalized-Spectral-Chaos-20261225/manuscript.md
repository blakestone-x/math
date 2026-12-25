# Universal random-label Fourier law for delocalized matrices: all densities, dense graphon limits, and sparse regular graphs

Blake Stone, December 25, 2026. Standalone strengthened manuscript for independent mathematical review; supersedes the strong-L² finite-type and dense cut-limit candidate restrictions. No external review, formal verification or established novelty claim.

## 1. Main theorem, normalization and scope

Gupta and Iosevich, *Fourier Ratios of Graph Kernels: Energy Bounds, Optimal Labelings, and Recovery*, arXiv:2606.15475v2, Question 11.3 (p31), ask the typical Fourier ratio of a fixed graph under a uniformly random relabeling, and separately the typical minimum over relabelings for random graphs. Here we derive a universal explicit spectral-chaos law for random relabeling of deterministic matrices, under only a row-energy delocalization hypothesis. For simple graphs this includes **all densities with maximum degree o(number of edges)**, and all deterministic dense graphon cut limits of positive density. In particular every fixed-degree regular graph sequence, even disconnected, satisfies the normalized Gaussian empirical Fourier law and has typical cyclic random-label ratio asymptotic \((\sqrt\pi/2)n\); not the optimized minimum. The separate independent-edge all-label law of our companion has a different quantifier and is not claimed here.

Let A=A_n be any deterministic real symmetric n×n nonzero matrix with zero diagonal (entries may depend on n, signed or unbounded). Write
\[
 F_n=\|A_n\|_F>0,\qquad
 \delta_n=\max_i\|(A_n)_{i,*}\|_2/F_n,\qquad
 P_n=I-J/n,\quad B_n=P_n A_n P_n.
\]
Assume \(\delta_n\to0\). Let H_n be an arbitrary finite abelian coordinate group of order n and choose a uniformly random vertex bijection \(\sigma\) to H_n. No independence across n assumed. For every matrix M indexed by H_n use the source normalization
\[
 \widehat M(\alpha,\beta)=n^{-1}\sum_{x,y\in H_n}
       M(x,y)\chi_\alpha(x)\chi_\beta(y),\quad
 \nu_n(M)=n^{-2}\sum_{\alpha,\beta\in\widehat H_n}
                        \delta_{(n/F_n)\widehat M(\alpha,\beta)} .
\]
The denominator F_n always belongs to the original A_n, not the projected matrix B_n. Fourier norms count frequencies; unitarity gives \(\|\widehat M\|_2=\|M\|_F\). P commutes with all permutations. Let
\[
 \tau_n=|\{\alpha\in\widehat H_n:2\alpha=0\}|/n,\quad
 (\lambda_{1,n},\ldots,\lambda_{n,n})=\text{eigenvalues of }B_n/F_n .
\]
For a real normal type R take N(0,1) embedded in C, and for complex type C take \((N_1+iN_2)/\sqrt2\), real independent standard components. Define
\[
 Z_{\epsilon\eta,n}=\sum_{j=1}^n\lambda_{j,n}G_j^{(\epsilon)}H_j^{(\eta)}
       \quad(\epsilon,\eta\in\{R,C\}), \tag{1}
\]
with both families mutually independent and components standard of indicated types. Put \(\Gamma_n\) as mixture of laws RR, RC, CC with weights \(\tau_n^2,2\tau_n(1-\tau_n),(1-\tau_n)^2\). RC and CR laws agree. Every component has second absolute moment
\[
 v_n=\sum_j\lambda_{j,n}^2=\|B_n\|_F^2/F_n^2\le1.
\]

**Theorem 1 (universal spectral-law comparison).** Under the row-energy condition,
\[
 \mathcal W_2\big(\nu_n(A_n^\sigma\text{ projected by }P_n),\Gamma_n\big)\to0,\qquad
 \mathcal W_1\big(\nu_n(A_n^\sigma),\Gamma_n\big)\to0 \tag{2}
\]
in probability; the first matrix notation means \(P_n A_n^\sigma P_n=B_n^\sigma\). Consequently
\[
 \frac{\mathrm{FR}(A_n^\sigma)}n-\mathbb E_{\Gamma_n}|Z|\to0
      \quad\text{in probability and L¹}, \tag{3}
\]
where \(\mathrm{FR}=\|\widehat A\|_1/\|\widehat A\|_2\).
These hold for every sequence of groups, not a simultaneous all-labelings claim. The spectral mixture is allowed to vary arbitrarily with n, with no graphon assumption or limiting eigenvalue assumption. Uniform matrix rescaling does not affect these statements. The proofs in fact need only the weaker projected row condition \(\max_i\|(B_n)_{i,*}\|_2/F_n\to0\); the assumed original row condition is convenient and sufficient.

For cyclic groups τ_n≤2/n, and (3) becomes
\[
 \frac{\mathrm{FR}(A_n^\sigma)}n-
 \frac{\sqrt\pi}{2}\,\mathbb E\sqrt{\sum_j\lambda_{j,n}^2 E_j}\to0, \tag{4}
\]
where E_j iid mean-one exponential. The deterministic coefficient depends on the **entire projected spectrum**, not only a spectral norm. In particular for v_n≥0, the quantity subtracted lies between \((\pi/4)\sqrt{v_n}\) and \((\sqrt\pi/2)\sqrt{v_n}\), with zero convention if v_n=0.

**Corollary 2 (diffuse spectra, all sparse regular graphs).** If in addition \(\|B_n\|_{\rm op}/F_n\to0\) and \(v_n\to v\), then the centered empirical law converges in W₂ in probability to the mixture of real N(0,v) and circular complex N_C(0,v), with weights \(\tau_n^2\), \(1-\tau_n^2\); likewise W₁ uncentered. In cyclic groups \(\mathrm{FR}/n\to(\sqrt\pi/2)\sqrt v\). For any simple graph sequence with m_n>0 edges and maximum degree \(\Delta_n=o(\sqrt{m_n})\), these conditions hold with v=1, so FR/n→√π/2 under random cyclic labeling. Mere \(\Delta_n=o(m_n)\) suffices for Theorem1. In particular d_n-regular graphs with \(1\le d_n=o(n)\) meet the Gaussian conditions, uniformly irrespective of how constructed; no random-graph assumptions.

**Corollary 3 (dense graphon cut limits, all deterministic graphs).** Suppose instead A_n∈[0,1] entrywise, U_n their equal-interval graphons, cut distance to symmetric [0,1] graphon W tending zero, and \(b=\lim F_n^2/n^2\) exists. Put \(\rho=\int W\), \(d_W(x)=\int W(x,y)dy\), \(W_c(x,y)=W(x,y)-d_W(x)-d_W(y)+\rho\), and \(s^2=b-\|W\|_2^2\ge0\). Let \(\mu_j\) denote all nonzero real eigenvalues with multiplicity of the Hilbert–Schmidt kernel W_c. Define \(\Gamma_\tau(W,s)\) by the same RR/RC/CC mixture as above (weights \(\tau^2,2\tau(1-\tau),(1-\tau)^2\)), of laws
\[
 L_{\epsilon\eta}=\sum_j \mu_jG_j^{(\epsilon)}H_j^{(\eta)}
                         +sK_{\epsilon\eta}, \tag{5}
\]
K independent standard real if RR, circular otherwise. The series converges in L². Then without rescaling Fourier coefficients (use empirical law \(n^{-2}\sum\delta_{\widehat M(\alpha,\beta)}\)), (2) holds against \(\Gamma_{\tau_n}(W,s)\) with W₂ centered and W₁ uncentered. For b>0,
\[
 \frac{\mathrm{FR}(A_n^\sigma)}n-
 \mathbb E_{\Gamma_{\tau_n}(W,s)}|Z|/\sqrt b\to0
\]
in probability and L¹. In cyclic groups the ratio limit is
\[
 \frac{\sqrt\pi}{2\sqrt b}\mathbb E\sqrt{s^2+\sum_j\mu_j^2 E_j}. \tag{6}
\]
For simple graphs b=ρ automatic, including non-random-free cut limits, and \(s^2=\int W(1-W)\). Thus the Gaussian noise in (5) is **missing spectral energy**, not an assumption of independent edges. If b=0, the unscaled empirical law converges to δ_0; ratio requires separate finer normalization such as Theorem1. Arbitrary sampled graphon G(n,W) also satisfies the conclusion in probability, including typical conditional random relabeling of a sampled graph.

## 2. Centered-matrix estimates at arbitrary scale

For clarity omit n subscripts. Let \(r_i=\sum_j A_{ij}\), \(S=\sum_i r_i\). Since A has diagonal zero,
\[
 B_{ii}=-2r_i/n+S/n^2.
\]
Cauchy–Schwarz gives \(\sum_i r_i^2\le n F^2\), \(S^2\le n^2 F^2\); hence
\[
 \|\operatorname{diag}B\|_F^2
 \le 8n^{-2}\sum r_i^2 +2 n^{-3}S^2
 \le 10 F^2/n. \tag{7}
\]
Here diag B means diagonal matrix. P orthogonal projection, so \(\|B\|_F\le F\). For every i,
\[
 \|B_{i,*}\|_2
 \le \|A_{i,*}\|_2+\|n^{-1}\mathbf1^T A\|_2
 \le \|A_{i,*}\|_2+F/\sqrt n.
\]
The first inequality follows by subtracting mean row then right multiplication by P, which contracts Euclidean norm; second is Cauchy–Schwarz. Thus \(\eta_n:=\max_i\|B_{i,*}\|_2/F\le\delta_n+n^{-1/2}\to0\). B's row and column sums are zero exactly, including its diagonal. No entrywise bound assumed.

### Lemma 1 (scaled permutation perturbation)

Let u,v deterministic complex lists length n, \(|v_x|\le D\), π uniform permutation independent of the lists. Then
\[
 \mathbb E_\pi\left|F^{-1}\sum_{i,j} B_{ij}u_{\pi(i)}v_{\pi(j)}\right|^2
       \le C D^2 n^{-1}\sum_x|u_x|^2 \tag{8}
\]
with universal C, for B=PAP as above. Same if the small list u is the second factor by symmetry. No centering or independence of u,v needed.

Proof. Diagonal term bounded by Cauchy–Schwarz deterministically:
\[
 F^{-1}\Big|\sum_i B_{ii}u_{\pi(i)}v_{\pi(i)}\Big|
 \le F^{-1}\|\operatorname{diag}B\|_F D\sqrt{\sum_x|u_x|^2}
 \le\sqrt{10}D\sqrt{n^{-1}\sum|u_x|^2}.
\]
For offdiagonal let Cmat=B−diag B; its row sums \(q_i=-B_{ii}\) and by symmetry same column sums. Put \(D_2=\sum Cmat_{ij}²\le F²\), \(R_2=\sum q_i²=\|\operatorname{diag}B\|_F²\le10F²/n\), and \(Q=\sum q_i\), so \(Q²\le nR_2\le10F²\). Expand modulus squared of unnormalized offdiagonal sum and group index quadruples i≠j,k≠l by equality pattern. The permutation expectation of \(u_{\pi(i)}v_{\pi(j)}\overline{u_{\pi(k)}v_{\pi(l)}}\) depends only on pattern and is bounded in modulus by \(D² n^{-1}\sum|u|²\) via Cauchy–Schwarz on the two u factors (including when i=k).

The **signed** coefficient sum \(\sum Cmat_{ij}Cmat_{kl}\) in each of seven patterns is:
- same ordered pair: D₂;
- reversed ordered pair: D₂ by symmetry;
- exactly one shared index (four distinct patterns): R₂−D₂ each, by rewriting as Σ_i Σ_{j,l≠i,j≠l} Cmat_ij Cmat_il after symmetry;
- all four distinct: \(Q²-2D_2-4(R_2-D_2)=Q²+2D_2-4R_2\), because total sum over all ordered pairs of offdiagonal entries is Q².

If a pattern is absent at n<4 its coefficient sum is zero, and these identities still hold because sums interpreted literally over empty index sets; alternatively only n≥4 needed asymptotically. Each absolute signed sum O(F²). Multiply by the bounded permutation expectation, divide F², sum seven patterns. Combine diagonal with offdiagonal via |a+b|²≤2|a|²+2|b|². This proves (8) at arbitrary scale. The row-sum and diagonal bounds are essential; taking absolute values of matrix products before grouping would not yield this bound.

### Lemma 2 (permutation-to-iid matching)

Let q_1,…,q_n in a fixed bounded compact subset of a fixed finite-dimensional Euclidean space (e.g. unit complex phase tuples), diameter D_0. Generate iid q'_1,…,q'_n from empirical measure \(n^{-1}\sum\delta_{q_i}\). Choose a measurable minimum-cost matching \(\theta\) between lists (finite permutation search with fixed tie-break). Then
\[
 \mathbb E n^{-1}\sum_i \|q_i-q'_{\theta(i)}\|^2\to0
\]
uniformly over q lists. Indeed fix any δ>0 partition compact space into K finitely many Borel cells of diam≤δ. Match inside each cell as far as possible then arbitrary unmatched; original cell counts m_a, iid counts M_a binomial marginals, expected mismatch fraction \((2n)^{-1}\sum \mathbb E |M_a-m_a|\le K/(2\sqrt n)\). So expected least cost ≤δ²+D_0²K/(2√n). Take n→∞ then δ→0. No continuity of empirical measures beyond compactness required.

Now independently draw a uniform permutation π and assign to vertices coupled arrays \(q_{\pi(i)}\) and \(q'_{\theta(\pi(i))}\). First is exactly uniform random permuted deterministic list. Second is exactly iid in distribution: conditional on full iid list, θ fixed and θ∘π uniform, and unconditional permutation of iid list preserves iid joint law. Conditional on matched lists, π independent, (8) applies. For any two list coordinates (complex modulus≤D),
\[
 F^{-1}\sum_{i,j} B_{ij}\big(q_{\pi(i)}^a q_{\pi(j)}^b
               -q'_{\theta\pi(i)}{}^a q'_{\theta\pi(j)}{}^b\big)
\]
tends to zero in L², uniformly over A and q lists under given compact bound. Split product difference into small first difference times bounded second, and bounded first times small second, apply (8) or its transpose and average matching cost. This holds jointly for any fixed number of bilinear outputs by summing squared differences. The matching permutation itself may depend arbitrarily on iid list but π independent ensures the comparison; no approximation asserting original permuted entries are independent.

## 3. Gaussian replacement at arbitrary scale

Choose r fixed nontrivial characters \(\alpha_1,\ldots,\alpha_r\) of H_n such that \(\alpha_i\neq\pm\alpha_j\) for i≠j; call such a tuple generic. We only need r=2 for one pair and r=4 for two coefficient pairs with disjoint components. Each phase list \(q_x=(\chi_{\alpha_1}(x),\ldots,\chi_{\alpha_r}(x))\in\mathbb C^r\) lies in compact fixed set. Normalized projected Fourier coefficient at α_a,α_b is \(F^{-1}\sum B_{ij}q_{\pi(i)}^a q_{\pi(j)}^b\) exactly. By Lemma2 its joint law, for one or two pairs, differs in bounded-Lipschitz tests by o(1) uniformly over generic frequency choices and groups from same bilinear form with iid row vectors \(\xi_i\) drawn from empirical phase law.

By exact character orthogonality, iid row coordinates have mean0, ordinary covariance \(\mathbb E \xi_i^a\overline{\xi_i^b}=\delta_{ab}\), and pseudocovariance \(\mathbb E \xi_i^a \xi_i^b=1_{\alpha_a=-\alpha_b}\). Distinct generic components have both cross terms zero. A self-inverse character is real, with pseudocov1; all other characters pseudocov0. Therefore full 2r-dimensional real mean and covariance exactly match a row vector ζ_i of independent standard R or C components of corresponding flags, real coordinates with imag0. ζ_i iid across i. Within a phase row coordinates need not be independent. All real fourth moments uniformly bounded.

Remove diagonal terms \(F^{-1}\sum_i B_{ii}\xi_i^a\xi_i^b\) for each generic pair a≠b. They have mean0 by pseudocovariance and, across independent rows, squared absolute expectation ≤C ∑ B_{ii}²/F²≤10C/n by (7). Same Gaussian diagonals. The vector of all offdiagonal outputs (one or two complex values treated as real pairs) is multilinear in each row separately. Replace one row at a time with Gaussian. For a fixed bounded smooth test f on output Euclidean space with first three derivatives bounded, condition on other rows, mixture of iid phase/Gaussian rows. Output is \(R_i+L_i w\), affine in remaining independent row real vector w, with R_i determined by others and L_i a real matrix linear in other rows. Its entries are fixed finite linear sums of independent centered other-row components with coefficients B_ij/F or B_ji/F. Since B symmetric and row square sums arbitrary, set \(h_i=\|B_{i,*}\|_2/F\). For scalar such linear sum, fourth moment ≤C h_i^4: expansion has only all-four-same or two-pair terms (independent centered rows), each bounded by uniform row component fourth moments or second moments times coefficient products. If more than one component of a row enters a scalar summand, use the uniform finite-dimensional row moment bound and Cauchy on its fixed finite coefficients, giving same estimate. Finite-dimensional norm comparison yields \(\mathbb E\|L_i\|^3\le C h_i^3\). Independent w has bounded third moment, hence \(\mathbb E\|L_i w\|^3\le C h_i^3\).

Conditional Taylor expansion of f at R_i to second order matches constant, linear and quadratic terms exactly under w=ξ_i and w=ζ_i, since mean and covariance identical. Remainder expected bound ≤\(C_f h_i^3\). Summing replacements,
\[
 \text{test error}\le C_f\sum_i h_i^3
         \le C_f(\max_i h_i)\sum_i h_i^2
         \le C_f\eta_n\to0, \tag{9}
\]
because ∑ h_i²=∥B∥_F²/F²≤1. Diagonal removal contributes o(1) for Lipschitz tests. General bounded Lipschitz tests approximated uniformly by fixed-radius smooth mollification on finite-dimensional output, at error O(radius×Lipschitz) with bounded derivatives; take n→∞ then radius→0. Consequently the joint law of projected normalized Fourier coefficients on any generic pair/quadruple has same bounded-Lipschitz statistics, uniformly over such frequency choices, as Gaussian bilinear forms
\[
 F^{-1}\sum_{i,j}B_{ij}\zeta_i^a\zeta_j^b .
\]
All estimates use only η_n→0 and diagonal bound (7), not density or bounded entries. This is the precise row-influence criterion.

Since B real symmetric, diagonalize by real orthogonal matrix. Independent standard real or circular vectors invariant under real orthogonal transformation, preserving coordinate independence and independence of disjoint vectors. Thus each Gaussian bilinear form has law (1) exactly. Two such pairs from a generic quadruple use disjoint Gaussian component families and are independent exactly. No claim original Fourier coefficients independent.

## 4. Empirical W₂ with varying spectral targets

A generic pair fails only for trivial character or equal/inverse characters, O(n) of all n² pairs. A generic quadruple fails only for at least one trivial or one of six equal/inverse relations, O(n³) of n⁴ quadruples. These uniform counts include groups of exponent2, since each character still has only one inverse (itself). Among all ordered pairs the real/complex flags have exact counts \(t_n²,2t_n(n-t_n),(n-t_n)²\) for t_n=nτ_n; negligible exceptional pairs don't affect bounded test averages.

For any fixed bounded Lipschitz \(f:\mathbb C\to\mathbb R\), §3 shows uniformly over generic pairs that expected f of actual normalized coefficient differs by o(1) from expected f of its spectral law (1). Summing with flags and bounding exceptional pair contributions gives
\[
 \mathbb E\int f\,d\nu_n(B^\sigma)-\int f\,d\Gamma_n\to0.
\]
For two pairs from generic quadruple, use bounded Lipschitz product \(f(z_1)f(z_2)\) and §3 joint comparison, with exact independence of target Gaussian pairs. Together with one-pair comparisons, their covariance is uniformly o(1). Exceptional quadruples have bounded covariance and fraction O(1/n). Therefore \(\operatorname{Var}(\int f\,d\nu_n(B^\sigma))\to0\). This gives bounded-Lipschitz empirical comparison in probability with varying targets, even if they have no single limit.

We justify W₂ carefully; matching second moments alone is not sufficient for arbitrary varying targets if they are not uniformly integrable. Here by Parseval the empirical second absolute moment equals \(\|B\|_F²/F²=v_n\) exactly, as does Γ_n. The target fourth moments are uniformly bounded. Indeed independent mean-zero product terms \(T_j=G_jH_j\) have variance one, fourth absolute moment≤9 (each real normal fourth3, circular fourth2, product max9). For independent real scalar centered sums, expansion yields fourth moment ≤C(∑ λ_j²)², using the same pairing argument as §3. Apply to real and imaginary parts and \(|z|^4\le2[(\Re z)^4+(\Im z)^4]\). Thus all three target laws, hence Γ_n, have fourth moment ≤C uniformly, since ∑ λ_j²≤1. This gives tightness plus uniform integrability of target second moments, so every target subsequence has a further subsequence weakly convergent by Prokhorov, hence W₂-convergent to finite-second-moment ν. Along that subsequence empirical second moments exactly match target moments→∫|z|²dν. From probability convergence for countably many bounded Lipschitz determining tests choose a further subsequence with a.s. convergence of all those integrals (diagonal selection with summable error probabilities). Empirical measures converge weakly there to ν, then W₂ by second moment convergence. Triangle with target proves W₂ convergence in probability on original sequence by subsequence characterization. This establishes first half of (2) without imposing a spectral subsequence or a uniform empirical fourth moment.

Uncentered axes difference: A−PAP is the orthogonal complement projection of A in matrix Hilbert space, so \(\|A-PAP\|_F\le F\). Its Fourier transform supported on at most 2n−1 pairs with one trivial character, since multiplication by Q=J/n selects only constant Fourier direction. Thus pairing corresponding coefficients gives
\[
 \mathcal W_1(\nu_n(A^\sigma),\nu_n(B^\sigma))
 \le \frac{\|\widehat{A^\sigma-B^\sigma}\|_1}{nF}
 \le \frac{\sqrt{2n}\,F}{nF}=\sqrt{2/n}.
\]
No assumption on mean entry or density. W₁ convergence follows from projected W₂. Uncentered W₂ generally false due nontrivial squared energy on the axes.

Finally,
\[
 \int |z|\,d\nu_n(A^\sigma)=\frac{\|\widehat{A^\sigma}\|_1}{nF}
                          =\mathrm{FR}(A^\sigma)/n.
\]
Absolute value Lipschitz, so (3) follows; both terms bounded by1 by Cauchy–Schwarz (target second moment≤1). Probability convergence then implies L¹ convergence. This proves Theorem1.

For cyclic H, τ≤2/n, replacing RR/RC by CC changes mean absolute target by o(1) uniformly (each mean≤1). Conditional on first circular Gaussian sequence, \(Z_{CC,n}\) circular normal with variance ∑ λ²|G_j|², and iid \(|G_j|²\) exponential of mean1. Thus (4). Pointwise concavity of sqrt applied to weights λ²/v_n yields lower \((\pi/4)\sqrt{v_n}\) for mean absolute coefficient, since \(\mathbb E\sqrt{E_j}=\sqrt\pi/2\); Jensen upper \((\sqrt\pi/2)\sqrt{v_n}\). v_n=0 trivially zero. Similarly RR lower 2/π√v_n, upper √(2/π)√v_n; RC lower 1/√2√v_n, upper √π/2√v_n by conditioning on real Gaussian first. These bounds and exact functional hold at each n for spectral target; finite graph ratio statement asymptotic.

## 5. Spectral diffuse limit and sparse graphs

For an independent normal-product variable T=G^{(\epsilon)}H^{(\eta)}, mean0, variance \(E|T|²=1\), finite third absolute moment, and pseudocovariance1 if RR and0 otherwise (circular by rotating any complex factor). Every fixed real linear functional on C applied to T is centered scalar with variance v_0 and finite third absolute moment. For a real coefficient a, |a|≤1, Taylor gives difference between its characteristic function at t and \(e^{-t² v_0 a²/2}\) bounded by \(C_t|a|³\); exponential Taylor remainder O(a⁴) absorbed. For sums independent with coefficients a_j, telescoping products (factor moduli≤1) gives error
\[
 C_t\sum |a_j|^3\le C_t(\max|a_j|)\sum a_j². \tag{10}
\]
So if λ_n maximal modulus→0 and ∑ λ²→v, each type law tends to N_R(0,v) or circular N_C(0,v) according to flags. Uniform fourth moment bound of §4 makes this W₂ convergence. For changing τ_n couple identical flags, so mixture target compares in W₂ to weighted real/circular Gaussian mixture with same flags. Using Theorem1 gives Corollary2, and for cyclic groups FR/n→√π/2√v.

For simple graphs with m>0 edges, F²=2m and \(\max_i\|A_{i,*}\|²=\Delta\); so \(\Delta=o(m)\) guarantees δ→0. If \(\Delta=o(\sqrt m)\), then \(\|B\|_{\rm op}\le\|A\|_{\rm op}\le\Delta\) (symmetric adjacency row sums max Δ; e.g. operator bound by max row and column absolute sum). Hence λ maximal modulus≤Δ/√(2m)→0. Centering energy: decompose along P and Q orthogonal projectors. \(\|A-PAP\|_F²\le2\|AQ\|_F²=2n^{-1}\sum_i d_i²\le 4m\Delta/n\). Thus \(1-v_n\le2\Delta/n\to0\), as m≤n²/2 implies Δ=o(n). If d-regular with \(1\le d=o(n)\), \(\Delta/\sqrt m=\sqrt{2d/n}\to0\). This includes disconnected families, all fixed degrees≥1, slowly growing degrees, no random graph or expansion condition whatsoever. It completes the sparse case for typical random labeling under stated hypothesis. It does not give minimum over all labelings: e.g. cycles can be circulant with much smaller minimum.

## 6. Dense graphon cut limits and missing second-moment energy

We include a proof for all deterministic cut limits, not merely random-free.

Let U_n after measure-preserving relabeling approach W in cut norm. Use standard graphon cut norm \(\|K\|_\square=\sup_{S,T}|\int_{S\times T}K|\). Bounded cut convergence implies weak L² convergence: finite linear sums of indicators of measurable rectangles test to zero against U_n−W, those sums dense in L², and differences uniformly bounded in L², so every fixed L² test converges. Thus \(b=\lim\int U_n²\ge\int W²\) by lower semicontinuity of L² norm. Degree functions converge in L² because \(\sup_S|\int_S(d_{U_n}-d_W)|\le\|U_n-W\|_\square\), hence L¹ difference≤2 cut by positive/negative sets, then L² square≤L¹ difference since abs≤1. Also \(\rho_n=\int U_n\to\rho\). Therefore \(s²=b-\|W\|²\ge0\) and
\[
 \|P A_nP\|_F²/n²=\|U_{n,c}\|²
 =\|U_n\|²-2\int d_{U_n}²+\rho_n²
 \longrightarrow V=\|W_c\|²+s². \tag{11}
\]

Cut→operator norm. For real L²-unit f,g and bounded kernel K with |K|≤1, truncate f,g at absolute M by setting outside values to zero. Their L¹ tails≤1/M and truncated L¹ norms≤1. Thus \(|\langle f,T_Kg\rangle|\le2/M+4M²\|K\|_\square\), since bounded signed truncations integrate positive/negative level set indicators over [0,M] and four cut terms bound the resulting rectangle integrals. Take M large then cut small. Apply K=U_n−W. Centering kernels is orthogonal compression of operator off constant function, contracting operator norm. Thus \(\|T_{U_{n,c}}-T_{W_c}\|_{\rm op}\to0\). Empirical graphon operator on the orthonormal normalized indicator basis of its n equal-measure (possibly relabeled) vertex atoms is A_n/n; its centered operator corresponds exactly to B_n/n, zero on orthogonal complement. For selfadjoint compact operators positive eigenvalues sorted decreasing, negative sorted increasing, each zero-padded, min-max principle gives individual convergence of eigenvalues B_n/n to those of W_c, and tail eigenvalue maxima after retaining top k positive and negative bounded in limsup by (k+1)st absolute target entries, tending zero as k→∞. No ℓ² convergence of spectra assumed; missing mass in (11) survives.

If b>0, then δ_n≤√n/F_n→0, so Theorem1 applies. Normalized coefficient law \(\Gamma_n\) uses eigenvalues B_n/F_n; multiply by F_n/n→√b to get Gaussian spectral sum with eigenvalues B_n/n. For each fixed flag pair retain top k of each sign. Their product sum converges to finite retained chaos with eigenvalues μ_j. Independent remaining product tail has variance tending \(V-\sum_{\rm retained}\mu_j²\) by (11). Approximate scalar characteristic functions of tail by Gaussians via (10) (if finite-n max not ≤1, take k sufficiently large; all spectral coefficients bounded by1 anyway since ∥A∥F/n≤1). Limsup error ≤C_t bounded total energy ×max absolute (k+1)st target entries. Now let k→∞: retained chaos converges in L², remaining variance→s², error→0. Independence of retained and tail, scalar characteristic projections yield exactly law (5) with independent Gaussian noise. Fourth moments uniformly bounded by scaled version of §4, so convergence in W₂ for each flag pair. Coupling same mixture flags (and τ varying) gives W₂ between rescaled Γ_n and \(\Gamma_{\tau_n}(W,s)\)→0. Combined with rescaled empirical convergence proves both law claims of Corollary3. If b=0, ∥A∥F/n→0 makes unscaled empirical second moment→0 for A and PAP directly, and W²=0 by lower semicontinuity, no ratio assertion in this case. Formula (6) from conditioning on first circular family extends to infinite sums: conditional squared coefficient sum finite a.s. because expectation finite, so independent Gaussian sum conditional L² convergent with variance as stated. The additional independent noise contributes constant s².

For simple graph \(U_n^2=U_n\), hence b=ρ, \(s²=\int W(1-W)\). Every 0<ρ<1 gives \(V>0\): if V=0 then both s² and W_c vanish, so W indicator a.e. and W(x,y)=d(x)+d(y)−ρ. If d(X) nonconstant, its support has two distinct points u<v; support of independent sum contains 2u,u+v,2v by positive neighborhood probabilities and independence. This contradicts W(X,Y) having support contained in {0,1}. Thus d constant and W constant indicator, impossible 0<ρ<1. Consequently random-label cyclic Fourier ratio is asymptotic to a strictly positive linear constant for every such dense simple graph limit. Sharp numerator bounds \((\pi/4)\sqrt V,(\sqrt\pi/2)\sqrt V\) as in §4 hold also with noise: use weights s²/V for deterministic 1 plus μ²/V for exponential factors, all sum1; pointwise concavity lower and expected Jensen upper. Countable weights valid by Jensen for a probability measure on countable indices and sums finite a.s. Lower attained rank1 no noise, upper pure noise.

Examples. Complete bipartite graph with part proportions p,1−p has b=2p(1−p), single centered eigenvalue −2p(1−p), no noise; typical cyclic FR/n→\((\pi/(2\sqrt2))\sqrt{p(1-p)}\). Balanced gives π/(4√2). For even n the source parity labeling of balanced complete bipartite graph is circulant with exactly two equal-modulus Fourier coefficients n/2, ratio √2. Energy/nuclear norm ≤entrywise ℓ1 under any labeling (sum rank-one single-entry norms and unitary invariance) gives minimum √2. Thus random to minimum ratio asymptotic (π/8)n, sharp separation beyond simple graph width intuitions; parity labeling and energy mechanism prior, exact typical constant candidate. For constant graphon W≡p, centered kernel zero, simple graphs s²=p(1−p); FR/n→√π/2√(1−p) even for deterministic input cut→p.

For sampled G(n,W) we give direct cut-limit argument. Approximate W in L¹ by symmetric finite-step S. Couple using same iid latent points and same independent uniform pair variables; expected normalized L¹ adjacency disagreement ≤∥W−S∥₁. For step S reorder latent type blocks; type proportions converge to fixed cell masses by LLN, and conditional mean matrix graphon converges in L¹ to S (after placing types in intervals; difference of boundaries bounded by finite sum of proportion discrepancies; diagonal deletion O(1/n)). Conditional centered upper edge noise independent bounded. For any fixed vertex subsets I,J, sum over I×J has independent upper summands with coefficients at most2; Hoeffding gives tail≤2exp(−cε² n²) at threshold ε n². Cut supremum for equal-interval step adjacency equals max over vertex subsets: bilinear function of subset fractional memberships in [0,1]^n, maximum/minimum attained at coordinate cube vertices successively. Union over ≤4^n options gives uniform small cut noise. Thus G(n,S) cut→S in probability; coupled mismatch Markov and approximation S→W imply G(n,W) cut→W in probability. Edge density→ρ by cut norm. Deterministic theorem then yields annealed label convergence: if expected conditional labeling failure probability did not tend zero, pick subsequence and deterministic witness realized graphs with cut distance→0 (choose deterministic δ_n→0 good cut event of probability→1) yet conditional labeling failure probability bounded below. Contradicts deterministic cut theorem along this subsequence. Conditional failure probabilities thus tend zero in probability over graph sampling by Markov. No almost-sure statement across n or all labels.

## 7. Prior, independent test notes, limitations

Direct source arXiv:2606.15475v2 §11 Q11.3 verified. Prior Gupta et al arXiv:2607.15598v1 Thm5.1 gives linear-order ER minimum under variance/log assumptions. This does not give deterministic typical labeling law; minimum sparse regular remains outside present scope. Gupta et al arXiv:2610.31807v1 §7 Prop7.6 gives density baseline for collision dimension under uniform random labeling of dense graph sequences, which differs from ℓ1 Fourier-ratio law. ArXiv:2610.36276v1 concerns optimizing complete bipartite/multipartite graphs, including exact label families, not general random-label law. Classical Fourier empirical normality (Bercu–Bryc, ECP12 (2007), DOI10.1214/ECP.v12-1273), combinatorial CLT (Hoeffding/Bolthausen/Chen–Fang), graphon spectral convergence, and Lindeberg low-influence invariance principles are prior. Specifically Chatterjee arXiv:math/0508519, Ann. Probab.34(6) 2006 DOI10.1214/009117906000000575; Mossel–O'Donnell–Oleszkiewicz arXiv:math/0503503, Ann. Math.171 2010 DOI10.4007/annals.2010.171.295. We give a self-contained application of independent-row replacement with exact covariance and error (9); novelty candidate is the random-permutation matching bound at Frobenius scale and its combination with finite-group phases, spectral-chaos and empirical ratio. No new general invariance principle claimed.

Broad indexed searches December25 2026 for Gupta–Iosevich graphon Fourier random labeling, Gaussian chaos, random regular, and Fourier-coefficient relabeling returned source family and classical permutation/invariance literature; no matching universal deterministic row-energy spectral law found. Direct WRS full-text index 12,635 versions same date: "gupta iosevich fourier random relabeling", "fourier ratio graphon", "fourier graphon bilinear gaussian", "random labeling fourier graphon" zero pages; "fourier ratio gaussian chaos" two unrelated versions (ESPRIT and Kac spheres). Internal GitHub source ID exact query zero at checked initial revision, same-day companion iid-all-labeling and finite-type manuscripts distinct. Priority provisional. Additional targeted indexed searches on Dec25 2026 for Fourier ratio random labeling regular graph sparse Gaussian, Gupta–Iosevich random relabeling sparse graph Gaussian, and random permutation graph adjacency Fourier coefficients sparse graph bilinear phase produced graph signal eigenbasis methods, sparse random matrix spectral eigenvalue laws, and random graph distribution Fourier coefficients (different transforms), with no matching entrywise two-dimensional adjacency Fourier-ratio theorem. Independent prior review still required before publication.

Supporting exact checker from v2 permutation comparison: check-overlap.py, 2147 bytes SHA c62dfabbb6d4fa16df28a279a2c9770e04d2935beaebfe721f1c79da0bdcfded. Exact integer centered random matrices n=2,…,6; verifies the signed overlap identities of Lemma1 (diagonal remains, offdiag row sums bounded), 174 patterns, 30 cases, 5232 exhaustive permutations using exact Gaussian integer arithmetic. Finite-type separate checker tested 2,394 covariance/pseudocovariance and 9,600 conditional noise identities in integral cyclotomic rings; theorem here generalizes without finite-type assumption. These tests support but don't replace the proof.

**Limitations:** row delocalization assumption in Theorem1 is substantive; graphs with a vertex carrying a positive fraction of total squared adjacency energy need not follow this Gaussian spectral replacement, and no result claimed there unless the weaker projected row condition happens to hold. Sparse Gaussian corollary stronger Δ condition (or direct diffuse spectrum and centered energy conditions) is not asserted merely from Δ=o(m); spectral mixture handles residual large eigenvalues. Dense cut result includes all deterministic simple graphons at positive limiting density, but not min over labelings. No all-label independence, no a.s. across n, no finite-n optimized labeling except credited balanced complete bipartite case, no human acceptance, no Lean verification. Supersedes v1 and v2 as stronger single research program; not counted as multiple independent solutions.