# Temperature-contrast and phase-resolved spectral heat-flux bounds in reciprocal classical harmonic Langevin networks

Mathematical manuscript, 26 December 2026. Two independent internal cold mathematical audits passed; original research priority provisional. Not formally verified or externally peer reviewed. Exact frozen audit source SHA256: 292a661936c3674cffdce4a1440b1b60559050f6f2d9d84d0c56333766a269ed.

26 December 2026. Two independent cold mathematical/source audits passed. This is a theorem about a finite linear stochastic model, not a device realization, heat-diode demonstration, or new universal bound for nonlinear matter. No external acceptance, definitive novelty, or formalization claim.

## 1. Primary background and theorem

Javier Navarro, Juan Gonzalo Muga, and Marisa Pons, Heat rectification, heat fluxes, and spectral matching, Phys. Rev. E 107 (2023), 064124, DOI10.1103/PhysRevE.107.064124, arXiv:2302.13874v1, https://arxiv.org/pdf/2302.13874. Direct primary physical PDF p6 Eqs. (38)–(41) uses cross displacement spectra and the corresponding velocity auto spectra S_L,S_R, and defines the matching

    M_LR=(k/(2π)) ∫_R sqrt(S_L(ω) S_R(ω)) / |ω| dω,

which upper-bounds |J| for their two-ion harmonic Langevin system. Their p8 Eqs. (44)–(46) generalize this elementary Cauchy bound to nearest-neighbor chain edges, allowing arbitrary onsite traps. They investigate relation to rectification ratios numerically. The present result strictly improves the spectral bound within the reciprocal linear harmonic model, including arbitrary finite spring graphs and multiple classical equilibrium baths at different temperatures. No extension to their anharmonic traps via this method, no claim that Eq. (43) is exact, and no named unresolved conjecture claimed. The exact source matching, prior Fourier current formula and linear fluctuation-dissipation identity are credited.

Consider a real finite-dimensional oscillator network

    M x''(t)+Γ x'(t)+K x(t)= Σ_a η_a(t),                (1)

where M,K are real symmetric positive definite, Γ=Σ_a Γ_a, each Γ_a real symmetric positive semidefinite. Independent centered white Gaussian forces have covariances
 E η_a(t)η_b(t')^T=2 k_B T_a Γ_a δ_ab δ(t−t'),
with fixed positive temperatures T_a. Assume the deterministic first-order system is exponentially stable (e.g. Γ positive definite; more generally no undamped modes). This hypothesis ensures a unique stationary centered Gaussian process. Any temperature dependence of dissipations is held fixed at each operating point; the theorem applies separately to forward and reverse configurations. Define S(ω) the two-sided stationary spectral density matrix of velocities x', with convention E[v(t)v(0)^T]=(1/2π)∫ exp(−iωt) S(ω)dω. In particular S_{ii} are the source's velocity spectra. Write B=Re S, A=Im S entrywise: B real symmetric PSD, A real skew symmetric. Set

    T_−=min_a T_a >0, T_+=max_a T_a,
    d=(T_+−T_−)/(T_++T_−) ∈ [0,1).

**Theorem 1.** At every real ω (zero by continuity), in complex Hermitian Loewner order,

    −d B(ω) ≤ i A(ω) ≤ d B(ω).                         (2)

Consequently for any indices i,j,

    |Im S_{ij}| ≤ d sqrt(S_{ii} S_{jj}−(Re S_{ij})²)
                ≤ d sqrt(S_{ii} S_{jj}).              (3)

This holds including singular S. More generally, as a quadratic-form statement on the range of B, ||B^{-1/2} iA B^{-1/2}||_op≤d, with inverse restricted to the positive subspace. Thus there is also a bound for arbitrary real linear combinations of velocity channels, by the identical two-by-two compression argument. No reconstruction of the entire network required.

For a physical spring graph, use diagonal mass and stiffness K built from positive pair spring constants k_ij and onsite stiffnesses (adequately pinned for positive definiteness). For an edge i,j let the usual symmetrical local-energy current magnitude be |J_ij|=|k_ij E[x_j v_i]|; the orientation sign does not matter here. Define

    M_ij=(k_ij/(2π))∫_R sqrt(S_ii S_jj)/|ω| dω,
    D_ij=(k_ij/(2π))∫_R sqrt(S_ii S_jj−(Re S_ij)²)/|ω| dω.

Then

    |J_ij| ≤ d D_ij ≤ d M_ij.                         (4)

In a nearest-neighbor chain with baths at endpoints only, stationarity makes every bond current equal up to fixed orientation, so |J|≤d min_edges D_ij≤d min_edges M_ij. The contrast multiplier d improves the original bound by an arbitrarily large multiplicative factor near equilibrium and gives exact zero at equal temperatures. It also reveals that even a strongly matching pair of velocity autospectra alone cannot account for a substantial flux without a sufficient bath temperature contrast. No converse lower bound, exact rectification-ratio proportionality, or maximum integrated attainability asserted.

**Sharpness scope.** The multiplier d in the pointwise spectral bounds (2),(3) is optimal already in the symmetric two-site subclass with positive masses, springs and friction (explicit example below) for any prescribed unequal positive pair T_a. This is pointwise sharpness, NOT a claim that the integrated coefficient in (4) is the exact best constant over all systems. For Γ positive definite, T_+>T_−, and k_ij>0, (4)'s last bound is in fact strict for any fixed finite network. All expressions finite by stability and high/low-frequency estimates.

## 2. Exact fluctuation-dissipation spectral algebra

Let D(ω)=K−ω² M−iωΓ, G=D^{-1}. The Fourier sign matches exp(−iωt) and differentiation -iω. Exponential stability excludes D singular for real ω: a singularity would produce nondecaying deterministic harmonic solution, and ω=0 excluded by K>0. G symmetric as a complex matrix because D^T=D. Usual stable linear-filter spectral formula gives

    S(ω)=2 k_B ω² G(ω) [Σ_a T_a Γ_a] G(ω)^*.

This follows directly by taking Fourier multipliers of (1), with white force spectral matrix 2 k_B Σ_a T_a Γ_a and differentiating x to velocity, or by using stationary stochastic convolution with the stable Green function. Define its reference at common unit temperature with identical coefficients,
    R(ω)= 2 k_B ω² G Γ G^*.
The identity
    G−G^*=G(D^*−D)G^*=2iω G Γ G^*
is exact by multiplication. Since G is symmetric, its adjoint G^* is its entrywise conjugate, and (G−G^*)/(2i) is an entrywise real symmetric matrix. Therefore R is entrywise real and PSD for every ω≠0, and at zero R=0. This real reference is precisely equilibrium reciprocity/fluctuation-dissipation, classical prior. No assumption of a diagonal loss matrix is needed.

Since T_- Γ≤Σ T_a Γ_a≤T_+ Γ, congruence gives
    T_- R ≤ S ≤ T_+ R.
Taking complex conjugates preserves Hermitian PSD order, and R real implies
    T_- R ≤ conj(S) ≤ T_+ R.
Writing κ=T_+/T_- gives transitive bounds
    S ≤ κ conj(S),   conj(S) ≤ κ S.
These are valid even if R or S singular; no matrix inversion needed. Substituting S=B+iA, conj(S)=B−iA and rearranging yields ±iA≤[(κ−1)/(κ+1)] B=dB, establishing (2). This uses only extreme bath temperatures and reciprocity. If T_+=T_- then S=conj(S) and every imaginary component vanishes exactly.

For any pair i,j, restrict PSD matrix dB−iA to the two coordinates. Nonnegative determinant requires
    d² B_ii B_jj−d² B_ij²−A_ij²≥0.
This directly gives (3), including zero diagonal cases and d=0. Restricting (2) on range of B gives the indicated operator norm; moreover if B annihilates a vector, positivity of dB±iA forces iA also annihilate it (by PSD zero quadratic form). Compression to arbitrary real channel-pair vectors yields the same Gram determinant; no rank or independence assumption about spectral variables.

## 3. Relation to actual harmonic bond current and integrability

Let q=x−E x (mean shift irrelevant) and v=q'. In a stationary state, E q_j v_j=0, E q_i v_j + E q_j v_i=0 by derivatives of position covariances. For pair potential k_ij(q_i−q_j)^2/2, the standard symmetric half-bond local energy leads to an oriented current k_ij E[(q_i−q_j)(v_i+v_j)]/2, up to orientation. The stationary identities reduce it to ±k_ij E q_j v_i. Thus the source pair flux applies to every spring. No assertion of constant edge current in an arbitrary graph; stationarity of local energies gives conservation at uncoupled-to-baths interior sites in the simple chain.

Let S_x(ω) be position spectral matrix. Then S(ω)=ω² S_x(ω). With our Fourier sign, E v_i q_j=(1/2π)∫ (−iω)(S_x)_{ij} dω. This integral is real; its amount is (1/2π)∫ Im S_{ij}(ω)/ω dω, using S_x(−ω)=conj S_x(ω). Signs may change with current orientation or convention but absolute value bound is exactly source Eq. (40). By triangle inequality and (3) we obtain (4). No extra factors of 2 from one-sided convention: all integrals two-sided over R as in source Eq. (41); if positive-frequency only is used all current/matching factors consistently double.

Because G=K^{-1}+O(ω) near zero and G=O(ω^{-2}) at infinity, S=O(ω²) near 0 and O(ω^{-2}) at infinity, componentwise in operator norm. Exponential stability ensures no real poles on intermediate region. Hence sqrt-auto integrand /|ω| is O(|ω|) near 0 and O(|ω|^{-3}) at infinity, so every matching integral absolutely converges. The phase-resolved one is dominated by it. Constant-in-time equilibrium fluctuations have no nonzero current; this bound captures that unlike M alone.

If Γ>0 (positive definite) then R/ω²→2 k_B K^{-1} Γ K^{-1}>0 as ω→0, and S/ω²→2 k_B K^{-1}(Σ T_a Γ_a)K^{-1}>0 real. Thus for any distinct pair i,j, |Im Sij|/sqrt(Sii Sjj) tends to zero at ω→0, while the denominator is positive on a punctured interval. For d>0 this implies strict inequality after integrating the pointwise upper bound, so |J_ij|<d M_ij for k_ij>0 in every such fixed system. This does not preclude supremum approached by varying systems; we do not determine integrated sharpness.

## 4. Exact attainable pointwise two-site example

Use two equal masses m>0, positive equal onsite stiffness k0>0, pair coupling k>0, independent end bath frictions γ>0 on each node. K=[[k0+k,−k],[−k,k0+k]], M=m I, Γ=γ I. Frequencies ω0=sqrt((k0+k)/m)>0. Choose γ=k/ω0 (strictly positive). Then at ω0,
    D(ω0)=k [[−i,−1],[−1,−i]],
    G(ω0)=(1/(2k)) [[i,−1],[−1,i]].
All model assumptions hold (M,K,Γ positive, linear damping stable). Use bath T1=T_+, T2=T_- and Σ T_a Γ_a=γ diag(T_+,T_-). Compute by explicit multiplication:
    S(ω0)=c [[T_++T_-, −i(T_+−T_−)],
              [i(T_+−T_−), T_++T_-]],
where c=2 k_B ω0² γ/(4k²)>0. Thus Re S12=0, S11=S22=c(T_++T_-), |Im S12|=c(T_+−T_−)=d sqrt(S11 S22). This is equality in determinant bound and operator norm. Since fixed physical parameters can be chosen for any prescribed T1,T2 and arbitrary m,k,k0 within positive mathematical class, no smaller universal pointwise coefficient than d is valid. This is an exact algebraic resonance check under abstract harmonic/Langevin parameters, not a prescription for ion laser realizability or measured hardware. Equal temperatures give trivial zero d. Positive temperatures mean δ<1; zero-temperature singular bath limit not taken here (trivial general δ→1 bound may be recovered by continuity if desired).

## 5. Scope, prior and interpretation

Actual source Eq. (41) and its generalization Eq. (46) directly verified, plus published DOI10.1103/PhysRevE.107.064124. Authors' upper bound is classical Cauchy-based and applies also to onsite anharmonic, whereas improvement here materially requires linear reciprocity, passive fluctuation-dissipation reservoirs and fixed operating-point dissipation. The present argument complements, not refutes, their result. It gives a uniform temperature-corrected spectral bound and saturability for a physical mathematical subclass at one frequency; no claims about arbitrary nonlinear transport, magnetic/gyroscopic or nonreciprocal couplings, driven time-periodic systems, quantum reservoirs, macroscopic frameworks, integrated optimum, or experimental validation. It does not establish a rectification ratio bound, since M and coefficients differ between biases. In this sense it identifies a necessary quantitative condition for spectral overlap to be an informative flux proxy, especially near equilibrium.

Standard linear stochastic spectral formulas, equilibrium FDT, PSD congruence, and oscillator current formulas are longstanding prior, not claimed as findings. Exact search of source ID 2302.13874 in current repo before work found no result. Targeted conventional source title, same authors and phrases spectral matching plus temperature contrast, imaginary coherence and harmonic Langevin heat current found source and earlier qualitative overlap studies, no exact contrast multiplier with pointwise sharpness found in available primary results. Direct specialty catalogs coverage incomplete; novelty provisional. No external edits or contacts.