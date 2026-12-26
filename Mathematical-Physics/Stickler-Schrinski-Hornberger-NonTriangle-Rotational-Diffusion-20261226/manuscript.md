# Completely positive rotational diffusion beyond the triangle restriction: explicit finite harmonic channels and a regularized thermal extension

**Editorial source pinpoint correction (December 26, 2026):** The open question about extending the diffusion tensor appears in §VII, p.5 after Eq. (18), not p.3 Eq. (9). The actual asymmetric-top Lindblad generator is Eq. (13), with diffusion tensor Eq. (14). Verified directly from arXiv:1712.05163v1; mathematical arguments unchanged.

**Post-audit status (December 26, 2026):** Two independent cold mathematical and primary-source audits passed: [formal-audit.md](formal-audit.md), [independent-audit.md](independent-audit.md). Frozen pre-status SHA-256 c8d0f48c044556acd194a8be268583a589d93dae5d643af4a99dbd017120ded6. The historical candidate wording below describes pre-audit state; internal audit is complete. Priority remains provisional; neither Lean formalization nor human peer review is claimed. See [priority review](priority-screen.md). 

Candidate, 26 December 2026. No microscopic bath derivation, uncut semigroup convergence, experiment, or device claim.

## Source and prior scope

Stickler, Schrinski and Hornberger, "Rotational friction and diffusion of quantum rotors", arXiv:1712.05163, https://arxiv.org/pdf/1712.05163, printed p5 Eq(18) and immediately following paragraph explicitly ask how to extend their quantum model beyond the eigenvalue inequalities D_i+D_j≥D_k that result from isotropic point-particle diffusion. The master equation (13) uses degree-one orientation axes as multiplication factors and leading momentum-dependent terms; Eq(1) prescribes classical friction Γ=βD(R)I(R)^−1. Source notes anisotropic individual-particle diffusion admits general classical tensors and asks for a quantum extension. We address an abstract effective CP generator, not quantization of those particular microscopic anisotropic particle collisions. Source already has rotational Fokker–Planck and approximate thermalization within its restricted model.

Direct earlier source arXiv:1712.05596 already develops pure angular momentum diffusion with orientation functions of degrees one and two; no novelty of orientation localization or angular momentum diffusion as such. General equivariant isometric embedding of compact homogeneous manifolds is classical (Moore–Schlafly, "On equivariant isometric embeddings", DOI10.1007/BF01159954); no novelty of abstract positive-metric realization. The explicit spin construction below provides finite closed weights for all positive tensors, sharp axial harmonic cutoff and rank boundary specifically for smooth multiplication channels. General exact quantum Gibbs-sampler KMS correction is also established prior: Chen–Kastoryano–Gilyén arXiv:2311.09207, Lemma II.1/Corollary II.1; Ding–Li–Lin arXiv:2404.05998v5 §2–3, Commun.Math.Phys.406,67 (2025), DOI10.1007/s00220-025-05235-3. The modular jump and tanh coherent correction below are applications of this known recipe, with correct credit, not claimed new Gibbs-sampling theory. Distinct candidate is its explicit rotor realization beyond triangle, exact local diffusion moment tensor, cutoff thermal extension, and norm symbol-generator limit with correct fluctuation–dissipation tensor. Exact original source IDs had no match on live repository prior to work; ordinary prior search provisional, no first-priority claim.

## 1. Explicit realization of every SPD body tensor

Let R∈SO(3), body inertia I0>0, spatial inertia I(R)=RI0R^T. Let D0 real symmetric positive definite, eigenbasis e_i, eigenvalues d_i>0. Set D(R)=RD0R^T. On real finite-dimensional spin-j irreducible orthogonal representation V_j of SO(3), j integer≥2, take v_z the unit real spherical harmonic proportional to Re((x+iy)^j), i.e. superposition of m=±j weights. Denote the Lie algebra generators T_i, with T_i skew real. Its derivative Gram is diag(j/2,j/2,j²). To see this, complexification gives dimensionless Hermitian angular momentum J_i with J_z weights ±j; J_z²=j² and Casimir J²=j(j+1). Quadratic products J_iJ_k can change magnetic weight by at most 2, so ±j offdiagonal contributions vanish (2j≥4). On each extreme weight J_x²=J_y²=j/2, symmetrized offdiagonals zero by the angular momentum ladder identities. Rotating the real vector to each axis produces unit v_i with Gram j/2 Id+(j²−j/2)e_i e_i^T.

Choose j≥2 large enough that d_i>tr(D0)/(2(j+1)) for every i. Let

 w_i=[d_i−tr(D0)/(2(j+1))]/[j²−j/2] >0.

Their sum is tr(D0)/(j(j+1)), and weighted sum of three Gram tensors equals D0. Define a real vector-valued smooth orientation map
 f(R)=⊕_{i=1}^3 sqrt(w_i) U_j(R)v_i,
 with finitely many scalar components f_a and constant norm squared C=Σw_i. The left-equivariance f(SR)=U(S)f(R) is by direct sum of orthogonal representations. Write X_i f(R)=d/dt|_0 f(exp(t E_i)R), spatial rotation about lab axis. By left-equivariance and differentiation at R in body coordinates R^T e_i, the gradient Gram is exactly
 Σ_a (X_i f_a)(X_k f_a)=D_{ik}(R).
 In particular choosing e.g. D0=diag(1,1,5) produces a strict violation of the source triangle condition with fully CP channels.

With bounded real multiplication F_a on L²(SO(3),Haar), define pure dissipator (Schrödinger)
 Qρ=(2/ħ²)Σ_a(F_a ρ F_a−{F_a²,ρ}/2).
 It is bounded for every ħ>0, completely positive trace-preserving semigroup generator. On smooth rotor vectors [J_i,F_a]=−iħ X_i f_a, with J_i=−iħ X_i. The Heisenberg double commutator Q* A=−ħ^−2Σ[F_a,[F_a,A]] then gives exactly Q*J_i=0, Q* (J_iJ_k)=2D_{ik}(R) on the common smooth core (symmetrized moments likewise). This is an exact pure orientation diffusion law, not just leading-order formal moments. Multiplication by F preserves the smooth core. Equivariance makes the dissipator invariant under all lab rotations.

## 2. Sharp boundary within smooth orientation multiplication class

Suppose a finite smooth real orientation map realizes RD0R^T as its spatial derivative Gram. If D0 has rank one, two independent body invariant fields annihilate every component everywhere, since sums of squares vanish in their null directions. Their bracket is a nonzero multiple of the remaining body axis. Lie brackets also annihilate all components, so all derivatives vanish; connected SO(3) gives constant maps, contradiction. Rank zero is constant.

For rank two let e3 span kernel. The identity d/dt f(R exp(tE3))=0 means f is right-invariant under rotations about e3. Its pullback Gram therefore is invariant by right translation exp(tE3), whereas its constant-body tensor under right translation rotates by Ad(exp(−tE3)); thus transverse 2×2 Gram must be scalar. Conversely f(R)=sqrt(d) R e3 has Gram d(I−Re3e3^T R^T), attaining every such tensor. This is an exact existence classification: D0=0, isotropic positive rank-two plane, or SPD. It excludes rank-one and unequal rank-two only in this smooth multiplication-gradient construction, NOT all GKSL models.

Axial SPD D0=(d,d,rd), r≥1, exact minimal highest integer spin degree in the equivariant finite-channel class is ceil(r/2). Indeed in any direct sum of spins j≤J, at identity every equivariant map is determined by one vector v; axial derivative squared ≤Σ_j j²||v_j||² ≤J/(J+1) Σ_j j(j+1)||v_j||²=J/(J+1) tr D0. Therefore r/(r+2)≤J/(J+1), so r≤2J. For 1≤r≤2 use ordinary degree-one maps sqrt(w_i)R e_i with w_i=(d_j+d_k−d_i)/2≥0. For J≥2 and 2<r≤2J use scalar multiple of axial extreme spin-J Gram (J/2,J/2,J²) to achieve axial rd and add rank-two transverse (d−rd/(2J),d−rd/(2J),0), obtainable degree one as above. This proves sharp finite harmonic requirement without claiming optimal number of scalar channels.

## 3. Regularized exact Gibbs-invariant CP thermal generator

Let H_ħ be the usual elliptic free rigid-rotor kinetic Hamiltonian, nonnegative self-adjoint on L²(SO(3)), obtained from body generators and I0^-1 with symmetric ordering. It has compact resolvent, invariant under lab rotations, semiclassical principal symbol h(R,J)=J·I(R)^−1J/2. Fix β>0 and a real smooth compactly supported energy cutoff χ_E(s)=χ(s/E), identically one for 0≤s≤E and supported in (−E,2E), with E>0 fixed. Functional calculus χ_E(H) is finite rank. Define for each component

 L_a=e^(−βH/4) χ_E(H) F_a χ_E(H) e^(βH/4),
 G=Σ L_a† L_a,
 C_ħ=(i/ħ) tanh((β/4)ad_H)G.

Ad_H in the last formula is a finite spectral matrix multiplier, so C_ħ bounded, self-adjoint (real odd multiplier sends a Hermitian matrix to anti-Hermitian). The e^(βH/4) factor is only on the finite cutoff support, not an unbounded operator applied globally. Set
 L_ħ ρ=−(i/ħ)[H+C_ħ,ρ]+(2/ħ²)Σ_a(L_a ρ L_a†−{L_a†L_a,ρ}/2).

This defines a strongly continuous CPTP semigroup on trace class: unitary H generator perturbed by bounded Hamiltonian and bounded GKSL terms, e.g. Trotter product. Finite rank jump blocks and correction commute with left group action in the sum because f transforms by real orthogonal representations and H,χ are invariant. Thus rotation covariant. At fixed β,H the Gibbs density ρβ=e^(−βH)/Tr e^(−βH) is well-defined trace-class by elliptic spectral counting. It is exactly stationary for every cutoff and ħ. Indeed L_a ρβ^(1/2)=ρβ^(1/2)L_a†, since χ_E commutes with H. Hence transitions Σ L_a ρβ L_a†=ρβ^(1/2) G ρβ^(1/2). In energy eigenbasis E_i, writing u_i=sqrt(ρβ,ii), the dissipative defect is −ħ^−2(u_i−u_j)^2 G_ij. The extra Hamiltonian term is ħ^−2 tanh[β(E_i−E_j)/4](u_j²−u_i²)G_ij=+ħ^−2(u_i−u_j)^2 G_ij, since tanh ratio=(u_j−u_i)/(u_j+u_i). Cancellation exact including degeneracy and zero entries. H commutes with ρβ.

This is precisely the established quantum KMS sampler correction recipe applied to our explicit finite rotor channels and cutoff. It proves exact Gibbs stationarity, NOT uniqueness or convergence to Gibbs at this fixed hard cutoff: the high-energy complement is invariant under free H and has no jumps. No artificial reset or uncut assertion is included.

## 4. Strong local semiclassical generator convergence

Use standard semiclassical pseudodifferential calculus on compact manifold SO(3), e.g. Zworski, Semiclassical Analysis, functional calculus Thm14.9 and composition/commutator estimates. On cotangent bundle use lab angular momentum coordinates J_i, Poisson convention {q,p}=1 and {f(R),J_i}=X_i f. Let a be a smooth compact phase-space symbol and Op_ħ(a) any fixed standard semiclassical quantization. Choose cutoff E so χ_E(h)=1 on an open neighborhood of support a. Then as ħ→0,

 L_ħ* Op_ħ(a)=Op_ħ({a,h}+Σ_ik D_ik(R) ∂_{J_i}∂_{J_k}a −β Σ_ik D_ik(R) ∂_{J_i}h ∂_{J_k}a)+O_{a,E,β}(ħ)

in L² operator norm. The D block is positive and realizes precisely the classical rotational Klein–Kramers fluctuation-dissipation tensor in source Eq1. The proof follows.

All compact energy factors are order −∞ in semiclassical symbol calculus with uniform full expansions, since H elliptic and χ smooth compact. To expand L, replace exponentials e^± by smooth compact functions equal to those exponentials on a neighborhood of support χ. Let A_a=χ_E(H)F_aχ_E(H), selfadjoint. Exact identity
 L_a−A_a=χ_E(H)e^−[F_a,e^+]χ_E(H)
 where e^−,e^+ denote the chosen compact spectral functions; e^-e^+=1 on support χ. First-order commutator gives
 L_a=A_a+iħ K_a+ħ² R_a,
 K_a selfadjoint compact-symbol operator with principal k_a=(β/4)χ_E(h)²{f_a,h}, and R_a uniformly bounded compact-symbol family. Selfadjoint quantization of the real k_a can be chosen; any error from that choice is absorbed into R_a. All equalities with symbolic remainders are in full symbol calculus, not operator-norm-only (necessary for later commutators).

The summed decay operator has stronger cancellation
 G=C χ_E(H)^4+ħ² R
 with R uniformly compact-symbol. To verify, Σ A_a²=χ Σ F_a χ² F_a χ, and double commutator identity Σ F_a χ² F_a=C χ²−(1/2)Σ[F_a,[F_a,χ²]]. Each double commutator is O(ħ²) in symbol calculus. Cross iħ[A_a,K_a] is also O(ħ²). Later terms from expansion are order ħ². Consequently [H,G]=O(ħ³) in operator norm, since H commutes with χ^4 and commutator of semiclassical differential H with compact-symbol R is O(ħ). The correction C_ħ is O(ħ²): indeed tanh(u)/u=∫_0^1 sech²(tu)dt is a characteristic function of a probability distribution. The elementary Fourier transform of sech² x is π ξ/sinh(π ξ/2), with nonnegative density under standard inverse Fourier convention; at t=0 point mass; scaling/mixing gives the claim. Therefore the matrix multiplier (tanh((β/4)ad_H)/((β/4)ad_H)) is operator-norm contraction by averaging unitary conjugations. Applying it to [H,G] shows ||C_ħ||≤β/(4ħ)||[H,G]||=O(ħ²). Its contribution to L_ħ* Op(a) is O(ħ).

Now for a single component the exact Heisenberg dissipator is ħ^-2(L†[Op(a),L]+[L†,Op(a)]L). The A_a-only term is −ħ^-2[A_a,[A_a,Op(a)]]; principal symbol {χ² f_a,{χ² f_a,a}}. On the neighborhood of supp a this reduces to {f_a,{f_a,a}}, and vanishes outside supp a. Because f depends only on R, vertical J differentiations give ∑ D_ik ∂_{J_i}∂_{J_k}a after summing. First-order iħK_a cross terms have principal 2(k_a{a,f_a}−f_a{a,k_a}) on the same neighborhood. This follows by expanding both exact commutator products: [Op(a),A_a]∼iħ{a,f_a}, [Op(a),iħK_a]∼−ħ²{a,k_a} and adjoint analogues; product corrections beyond first order give O(ħ³) numerator. Terms containing ħ²R_a have either a commutator O(ħ) or combine with existing commutator O(ħ), hence O(ħ³) numerator. With χ=1 on neighborhood, Σ f_a k_a=(β/8){Σ f_a²,h}=0, so cross sum equals 4Σ k_a{a,f_a}=β Σ {f_a,h}{a,f_a}=−β D∂_J h·∂_J a. Hamiltonian contribution i[H,Op(a)]/ħ has principal {a,h}. All remainder operators in full semiclassical calculus uniformly bounded after division, O(ħ). Compact symbol support allows this argument globally on the manifold and excludes cutoff derivative terms in the limiting symbol. In J lab coordinates, orientation-dependent friction tensor is exactly β D I(R)^−1. There is no extra vertical Ito drift, since D depends only on R.

The operator norm generator convergence holds for each compact test symbol at sufficiently large fixed cutoff (or iterated limit in E). It is not a claim of simultaneous cutoff removal, Wigner law evolution convergence for arbitrary initial states, or microscopic derivation. For high-energy initial states outside the cutoff even ergodicity is false. These limitations are important and deliberate.

## 5. Candidate scope

The triangle restriction is not inherent to CP pure rotational diffusion. Explicit harmonic channels realize all positive definite body tensors, with sharp lower rank classification within multiplication-gradient channel maps and sharp harmonic-degree threshold for axial anisotropy. Combined with the prior-established modular KMS construction they give bounded finite-cutoff thermal perturbations covariant under lab rotations, exactly Gibbs stationary, and converging locally in norm-symbol generator to the desired full positive-definite classical rotational friction/diffusion law. The source's microscopic anisotropic-particle derivation question remains outside this theorem. Internal candidate pending independent mathematical and priority review. No external release or claims.
