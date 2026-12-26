# Higher-power discrete Hardy weights via a positive inverse kernel

**Research manuscript — December 2026**

## Abstract

We extend the criticality classification of Riesz-potential Hardy weights on the integer lattice from the fractional graph-Laplacian range $0<\sigma\le 1$ to the full subcritical spectral range $0<\sigma<d/2$. The resulting optimal weight has the sharp asymptotic coefficient $4^\sigma[\Gamma((d+2\sigma)/4)/\Gamma((d-2\sigma)/4)]^2$. We establish criticality, nonattainability and optimality at infinity, and characterize the equality cases away from the critical parameter. The proof works with a positive inverse Green kernel and its associated quadratic form, avoiding the signed off-diagonal entries of higher-power Laplacians. It yields an abstract criterion for Hardy inequalities and pointwise improvability that does not require the forward operator to be a graph Laplacian.

## 1. Source and distinction from earlier results

Philipp Hake, Matthias Keller and Felix Pogorzelski, Optimal Hardy Inequality for Fractional Laplacians on the Lattice, arXiv:2601.00902, https://arxiv.org/pdf/2601.00902, Theorems 1.1, 3.4 and 3.5, establish the criticality classification for standard lattice Laplacian Δ^σ when 0<σ≤1 (and σ<d/2). The appendix Theorem A.1 provides the all-negative-exponent Riesz kernel asymptotics used below; these asymptotics are prior. Their subsequent papers arXiv:2605.19423 and 2607.24169 develop criticality/supersolution theory for fractional graph Laplacians in σ∈(0,1] (direct primary checks Proposition 27 and Theorem 4 respectively). We claim no novelty for this common range or the underlying Riesz potential formula.

The distinct half-line question of Das and de la Fuente-Fernández, arXiv:2507.06716, σ∈(1,3/2), has already been solved by František Štampach and Jakub Waclawek, Optimal Hardy weights for the fractional discrete Dirichlet Laplacian on the half-line, arXiv:2610.31171, Theorem 1.2, via a two-term gradient ground-state factorization. We explicitly do not claim to resolve that earlier question; the present result concerns the full lattice of arbitrary dimension and all positive powers within its subcritical range. The inverse-kernel method avoids the sign problem and has a different proof mechanism. This is an extension of the range of exponents in the cited lattice results, rather than a claim that those papers expressly formulate the extension as an open problem. No first-priority assertion is made.

## 2. Statement

Use counting measure on Z^d, d≥1. Let L=Δ be the standard positive lattice Laplacian,

  Lf(x)=Σ_{|x−y|=1}(f(x)−f(y)).

For 0<σ<d/2 define A=L^σ by spectral calculus. The Riesz potential kernels G_β(x,y) for 0<β<d/2 are the pointwise finite entries of L^{-β}, equivalently

  G_β(x,y)=Γ(β)^(−1)∫_0∞ t^(β−1)(e^{-tL})(x,y)dt.

Fix α∈(σ,d/2). Define u(x)=G_α(x,0), v(x)=G_{α−σ}(x,0), W(x)=v(x)/u(x)>0. These are precisely the source's weights κ_{σ−α}/κ_{−α}. Set α0=(d+2σ)/4. Let H_σ be the Hilbert completion of finite-support functions under ||f||_{H_σ}²=⟨f,Af⟩. A Hardy weight means ⟨f,Af⟩≥ΣW|f|² on finite-support functions. Call it critical if no nonzero nonnegative pointwise increment preserves this inequality, and optimal if critical and equality is impossible for nonzero elements of H_σ, matching the substantive optimality properties of the cited lattice source. The inequality extends continuously to H_σ; evaluation is defined below.

**Theorem.** For all such d,σ,α:
1. W is a Hardy weight.
2. If α<α0, W is critical and equality is attained in H_σ by u (and only by multiples of u).
3. If α=α0, W is critical, no nonzero energy-space equality occurs, and W is optimal near infinity in the precise sense that for every finite set F and ε>0 one can find nonzero finitely supported f vanishing on F with ⟨f,Af⟩<(1+ε)ΣW|f|².
4. If α>α0, W is noncritical (some positive increment at the origin remains a Hardy weight), and no nonzero energy-space equality occurs.
5. The leading asymptotic constant of the optimal weight is

  W(x)=C_(d,σ)|x|^(−2σ)+O(|x|^(−2σ−2)),
  C_(d,σ)=4^σ [Γ((d+2σ)/4)/Γ((d−2σ)/4)]².

No larger coefficient in a Hardy weight with the same |x|^(−2σ) asymptotic can hold even outside a fixed finite set. No claim of an exact global coefficient for the uncorrected pure power at every x, nor of uniqueness of all optimal weights. The significant extended range is σ>1, d≥3 and σ<d/2, including integral higher powers where permitted.

## 3. Riesz kernels and their semigroup composition

L on ℓ² is bounded nonnegative self-adjoint, injective because the Fourier symbol λ(θ)=4Σ sin²(θ_j/2) vanishes only at θ=0 (a null set). The heat semigroup has strictly positive matrix entries at every positive time: e^{-tL}=e^{-2dt} exp(t adjacency), and every lattice pair is joined by a path. Thus G_β>0 and symmetric. To verify finiteness and spectral correspondence, for all x the spectral diagonal ⟨δ_x,L^{-β}δ_x⟩ has the integrable multiplier λ^{-β} on the torus since 2β<d, and off-diagonal forms are finite by Cauchy–Schwarz. Tonelli on the heat integrals and the spectral identity Γ(β)^{-1}∫ t^(β−1)e^{-tλ}dt=λ^{-β} show equality of the positive heat kernel entries and spectral inverse forms. Equivalently G_β(x,y)=⟨L^{-β/2}δ_x,L^{-β/2}δ_y⟩ in ℓ².

The positive potential composition identity holds without any assumption that L^σ itself is positivity preserving:

  Σ_y G_σ(x,y)G_{α−σ}(y,0)
  = [Γ(σ)Γ(α−σ)]^{-1}
      ∫_0∞∫_0∞ t^(σ−1)s^(α−σ−1)(e^{-(t+s)L})(x,0)dt ds
  = G_α(x,0)=u(x).

Use nonnegative Tonelli, the heat semigroup law, and the beta integral at total time t+s. In particular all sums converge, and G_σ v=u. This is the key point where inverse rather than forward higher-power kernels retain positivity.

By source Theorem A.1 (with negative exponent −β), translation invariance, and finitely many remaining displacements,

  G_β(x,y) ≍ (1+|x−y|)^(2β−d)
  G_β(x,0)=c_(d,β)|x|^(2β−d)+O(|x|^(2β−d−2)),
  c_(d,β)=4^(−β)Γ(d/2−β)/(π^(d/2)Γ(β)).

Here ≍ denotes two positive bounds depending on the fixed β,d. These statements apply to every 0<β<d/2, irrespective of whether β exceeds one. Ratios give W(x)≍(1+|x|)^−2σ and v(x)≍(1+|x|)^(2α−2σ−d). At α0 the ratio of coefficients is exactly C_(d,σ) above because α0−σ=d/2−α0. In all cases W is finite and bounded.

## 4. General inverse-kernel Hilbert and capacity mechanism

The following argument applies equally to any bounded, injective, nonnegative self-adjoint operator A on counting ℓ² of a countable set, with all δ_x in domain A^{-1/2}, and a strictly positive inverse form kernel G(x,y)=⟨A^{-1/2}δ_x,A^{-1/2}δ_y⟩, provided W>0 and a positive finite function u satisfy G(Wu)=u pointwise by nonnegative summation. We use it for A=L^σ and the preceding composition identity.

Define h=√W u and K(x,y)=√W(x) G(x,y)√W(y)>0. Then Kh=h pointwise, even if h∉ℓ². For any finitely supported z,

  |Σ_{x,y} conj(z_x)K(x,y)z_y|
  ≤ 1/2 Σ_{x,y} K(x,y)[|z_x|² h_y/h_x+|z_y|² h_x/h_y]
  = ||z||²_2.

All sums are finite or converge by the row identity; nonnegative Tonelli permits extending beyond the support in the upper bound. Additionally K is positive semidefinite on finite supports as the Gram matrix of A^{-1/2}√W(x)δ_x. Thus K extends to a self-adjoint positive contraction on ℓ².

Let B initially act on finite-support z by Bz=A^{-1/2}(√W z); then ||Bz||²=⟨z,Kz⟩≤||z||² and B extends boundedly, with B*B=K. Since A is bounded injective, the map U:f↦A^{1/2}f is an isometry from finite supports with energy norm onto a dense subspace of ℓ²: A^{1/2} has dense range by injectivity and boundedness allows approximation from finite supports. Extend U unitarily from H_σ (or the general energy Hilbert completion) to ℓ². For finite-support f and z,

  ⟨Bz,Uf⟩=⟨√W z,f⟩.

Consequently B*Uf=√W f, proving the Hardy inequality and its extension to the energy completion. In particular every point evaluation of an energy limit is given by its weighted image divided by √W(x), and is continuous since W(x)>0. In lattice case the energy-space function representation is injective: alternatively evaluations equal ⟨A^{-1/2}δ_x,Uf⟩, and if all vanish then the Fourier coefficients of λ^{-σ/2} times the Fourier transform of Uf vanish. This product is L¹ by Cauchy–Schwarz since λ^{-σ/2}∈L² and Uf∈ℓ². Fourier uniqueness gives Uf=0. We do not require this injectivity for the general abstract capacity criterion.

Conversely, if a positive weight W' satisfies A≥W' as a form on finite supports, then its analogous inverse kernel K'=√W' G√W' is a positive contraction. Indeed for finite z, f the equation ⟨A^{-1/2}√W' z,A^{1/2} f⟩=⟨√W'z,f⟩ and the form bound give absolute value ≤||z|| ||A^{1/2}f||. Density of the latter vectors proves ||A^{-1/2}√W'z||≤||z||. Thus the inverse-kernel contraction condition is equivalent to the Hardy form inequality.

Define the quadratic defect Q_K(z)=⟨z,(I−K)z⟩. Its exact positive ground-state representation is

  Q_K(z)=1/2 Σ_{x,y} J(x,y) |z_x/h_x − z_y/h_y|²,
  J(x,y)=h_x K(x,y)h_y=v(x)G(x,y)v(y).

For finite z this follows by expansion and Kh=h. It also holds for every z∈ℓ²: the two square terms separately sum to ||z||², and the cross term is absolutely summable by the weighted AM-GM estimate above. This representation involves only the positive inverse kernel and remains valid even when entries of A are signed.

### Criticality via capacity

For a fixed site o, suppose finite-support z_j satisfy z_j(o)→h(o)>0 and Q_K(z_j)→0. No positive increment at o is then possible. If W'=W+t1_o were Hardy for t>0, put D(x)=√(W'(x)/W(x)), so K'=D K D. With z'=D^{-1}z one has

  0≤⟨z',(I−K')z'⟩
   =Q_K(z)−[t/(W(o)+t)]|z(o)|²,

contradicted by the sequence. If such a sequence exists at every site, no arbitrary nonzero nonnegative increment can be Hardy, because it dominates a positive one-site increment. Conversely if Q_K(z)≥c|z(o)|² for all finite z and some c>0, choose t>0 sufficiently small that t/(W(o)+t)≤c. The same identity yields K'≤I on finite z', hence A≥W'. This is an exact capacity criterion in the positive inverse-ground-state graph.

### Equality in energy norm

For any energy element f let y=Uf and x=B*y. If f is nonzero and the Hardy inequality is equality, then ||y||²=||x||²>0. Since BB* is a positive contraction, equality forces BB*y=y (by square-root of I−BB*). Hence Kx=x. Conversely an ℓ² eigenvector x with Kx=x yields y=Bx, for which B*y=x and norms agree and the energy vector f=U^{-1}y attains equality.

Because J(x,y)>0 for every pair, Q_K(x)=0 implies x/h is constant. Thus equality in energy norm is possible precisely when h∈ℓ², and in that case unique up to scalar. Indeed if h∈ℓ² then Kh=h in ℓ² by matrix row identity (approximate by increasing finite cutoffs and use bounded operator). Its energy representative has weighted values h, giving u.

## 5. Dyadic-shell estimates

For lattice points write r_x=1+|x|. Partition Z^d using A_0={0}, A_1={x:0<|x|<4}, and A_k={x:2^k≤|x|<2^(k+1)} for k≥2. Each |A_k|≍2^(dk), r_x≍2^k for x∈A_k (finite first cases absorbed); all shells are finite and nonempty. Let η=4α−d−2σ. Then

  h(x)^2=W(x)u(x)^2≍r_x^(4α−2d−2σ)=r_x^(η−d),
  Σ_{x∈A_k}h(x)^2≍2^(ηk).
  
Therefore h∈ℓ² exactly when η<0, i.e. α<α0. If α<α0, finite truncations z_j→h in ℓ² equal h eventually at every fixed site and Q_K(z_j)→Q_K(h)=0 by boundedness of I−K. The capacity and equality criterion in Section 4 proves claim 2.

### 5.1. Critical shell estimate and vanishing energy at η=0

At α=α0, v(x)≍r_x^(−d/2−σ), so

  J(x,y)≍r_x^(−d/2−σ) r_y^(−d/2−σ)
                           (1+|x−y|)^(2σ−d).

Set ε0=d/2−σ>0. There is a uniform constant C such that for every i,j≥0,

  Σ_{x∈A_i,y∈A_j} J(x,y) ≤ C 2^(−ε0 |i−j|).

For |i−j|≥2, assume j≥i+2. Then |x−y|≥c2^j, allowing adjustment of absolute constants for first shells. Combining J's powers and shell sizes gives
  ≤ C 2^(d/2−σ)i 2^(d/2−σ)j 2^(2σ−d)j
  = C2^(−ε0(j−i)).
For |i−j|≤1, each x∈A_i sees the y-set within radius C2^i and
  Σ_{|z|≤C2^i}(1+|z|)^(2σ−d) ≤ C'2^(2σ i).
This follows by summing dyadic annuli or the integer-point shell count ~radius^d; exponent 2σ>0. Multiply by |A_i| and by the two bounds on v near scale 2^i to get a constant independent of i. Enlarge C for |i−j|=1 and initial shells. Thus the asserted bound holds even for the diagonal where the raw power kernel is regularized by 1+distance.

For N≥1 define the finite-support cutoff φ_N(x)=(1−k/N)_+ on A_k, and z_N=hφ_N. Pointwise φ_N↑1 and |φ_N(x)−φ_N(y)|≤min(1,|i−j|/N). Moreover both vanish for i,j≥N. The representation gives

  Q_K(z_N) ≤ (C/N²) Σ_{i<N,j≥0} 2^(−ε0|i−j|)|i−j|²
            ≤ C'/N →0.

The factor for exchanging i,j is absorbed into C; the exponential weighted moment sum is bounded uniformly in i. Thus every site has zero dual capacity and W is critical. Since h∉ℓ² by the shell mass lower bound, equality in energy norm is impossible. This proves the maximality and nonattainment parts of claim 3.

### 5.2. Positive capacity above threshold

If η>0, the lower kernel estimate for all x∈A_k,y∈A_{k+1} gives

  J(x,y) ≥ c 2^[(4α−2σ−3d)k],

since both radii and their upper mutual distance are ≤C2^k and all relevant exponents are negative or constants absorbed between scales. Here two factors v have power 2α−2σ−d<0 and G has power 2σ−d<0. Therefore multiplying by the shell cardinalities gives aggregate lower comparison c'2^(ηk).

For any finite-support z put a_k=(1/|A_k|) Σ_{x∈A_k} z_x/h_x. By Jensen on each adjacent Cartesian product, the ground-state energy satisfies

  Q_K(z) ≥ c' Σ_{k≥0} 2^(ηk) |a_{k+1}−a_k|².

The adjacent-pair blocks are disjoint; symmetry cancels the factor 1/2. Since a_k=0 for large k, telescoping and Cauchy–Schwarz give

  |a_0|² ≤ [Σ_{k≥0}2^(−ηk)] [Σ_{k≥0}2^(ηk)|a_{k+1}−a_k|²].

The first factor is finite. As A_0={0}, this proves Q_K(z)≥c'' |z(0)|². The capacity criterion supplies a nonzero one-site improvement. No equality in energy norm follows from h∉ℓ². This establishes claim 4.

## 6. Optimality near infinity and asymptotic sharpness

At α0 use the cutoff z_N of Section 5.1. Let y_N=B z_N∈ℓ² and let f_N=U^{-1}y_N in the energy space. Then

  ||f_N||_{H_σ}²=⟨z_N,Kz_N⟩,
  √W f_N=K z_N,
  ||f_N||_{H_σ}²−||√W f_N||²=⟨z_N,(K−K²)z_N⟩
                        ≤ Q_K(z_N)→0.

The last inequality is the scalar inequality t−t²≤1−t for t∈[0,1], applied by the bounded self-adjoint spectral calculus of K. Because positive z_N=hφ_N↑h and Kh=h pointwise, monotone convergence in each row gives Kz_N↑h. Thus f_N(x)→u(x) at every site and ||√W f_N||²→∞ by monotone convergence since h∉ℓ².

Choose a finite-support approximating energy vector g_N with ||g_N−f_N||_{H_σ}≤1/N, possible by completion definition. Its weighted norm error is ≤1/N, and every finite coordinate converges to u(x). Consequently ||√W g_N||→∞ and ||g_N||_{H_σ}/||√W g_N||→1, by the corresponding ratio for f_N and triangle inequality. For any fixed finite F set tilde g_N=g_N−g_N1_F. Because g_N values on F converge finitely to u|F, the removed vector has uniformly bounded energy norm (A bounded, finite ℓ² norm), and uniformly bounded weighted norm. Thus numerator and denominator norms remain divergent and their ratio still tends to one. tilde g_N is finitely supported, vanishes on F, and is nonzero for sufficiently large N; squaring gives the claimed near-infinity test for any ε>0. This proof uses no positive forward higher-power form.

The asymptotic constant computed in Section 3 and near-infinity optimality imply it cannot be increased: any hypothetical weight asymptotic to C'|x|^(−2σ), C'>C, would dominate (1+ε)W outside a finite ball for some ε>0 and violate those test functions. This proves claim 5.

## 7. Additional remarks and limitations

The mechanism is abstract: one can apply the inverse-kernel capacity equivalence in Section 4 to any bounded injective nonnegative self-adjoint operator with positive inverse form entries and a positive exact kernel relation, even when its forward kernel is signed. A heat kernel with positivity plus Riesz semigroup provides such relations for all positive powers within the Green-finite range. The dyadic dimensional estimates prove the full lattice result for arbitrary higher powers; they do not assume that L^σ generates a positivity-preserving semigroup. For α=α0 this supplies all substantive optimality properties used by the cited sources. We do not claim characterization of every conceivable harmonic function for the signed operator, nor Landis unique continuation extensions.

A more general metric graph theorem follows under comparable Riesz bounds G_β(x,y)≍(1+dist(x,y))^(κβ−D) for relevant β, uniform upper ball growth |B(x,R)|≤CR^D, and lower shell masses ≍2^(Dk) around a root (and 0<β<D/κ for the needed Riesz exponents). Replace d by D and 2σ by κσ in Section 5, and get the corresponding criticality threshold (D/κ+σ)/2. This is a conditional reduction, not a claim that arbitrary graphs have such Green estimates. No new specific graph classes outside the standard lattice are asserted. Its substance for the lattice is fully addressed above.

## 8. References and verification

[1] P. Hake, M. Keller, F. Pogorzelski, Optimal Hardy Inequality for Fractional Laplacians on the Lattice, arXiv:2601.00902 (2026), in particular Theorems 3.2–3.5 and Appendix Theorem A.1. https://arxiv.org/abs/2601.00902.

[2] P. Hake, M. Keller, F. Pogorzelski, Positive Criticality and Optimal Hardy Inequality for Fractional Laplacians, arXiv:2605.19423 (2026). https://arxiv.org/abs/2605.19423.

[3] P. Hake, M. Keller, F. Pogorzelski, Supersolution Construction and Optimal Hardy Inequality for Fractional Laplacians, arXiv:2607.24169 (2026). https://arxiv.org/abs/2607.24169.

[4] U. Das, R. de la Fuente-Fernández, An optimal fractional Hardy inequality on the discrete half-line, Calculus of Variations and Partial Differential Equations 65 (2026), article 46. https://doi.org/10.1007/s00526-025-03217-w. Updated preprint https://arxiv.org/abs/2507.06716.

[5] F. Štampach, J. Waclawek, Optimal Hardy weights for the fractional discrete Dirichlet Laplacian on the half-line, arXiv:2610.31171 (2026). https://arxiv.org/abs/2610.31171. Theorem 1.2 resolves the higher-exponent half-line problem and is not claimed here.

The mathematical argument has undergone independent internal review but not formal verification or external peer review. Conventional literature searches on December 26, 2026 established the overlapping lower-order lattice results and the higher-order half-line theorem, but did not establish priority for the full higher-power lattice classification. The contribution claimed is the extended lattice range and the positive inverse-kernel proof; priority is subject to further review. No global uncorrected pure-power inequality at every lattice site, arbitrary graph kernel bounds, or signed-operator Landis theorem is claimed.
