# Uncut bounded Gibbs-stationary rotational diffusion beyond triangle: spectral-filtered channels and local semiclassical generator limit

**Post-audit status (December 26, 2026):** Two independent cold mathematical and primary-source checks passed: [geometry-audit.md](geometry-audit.md), [energy-audit.md](energy-audit.md). Frozen pre-status SHA-256 ef1d1ff1943a1308a4b0dfe6c9430f5505b4cc0aab597eb937c879188a48d87d. Historical candidate wording below describes the pre-audit state. Research priority remains provisional; no Lean or external peer review claim. See [priority review](priority-screen.md). Corrected source pinpoint from p3 Eq9 to p5 Eq18 by direct primary reread, as requested by the geometry audit. Private working paths replaced with descriptive manuscript references; no mathematical edits.

Candidate December 26 2026, companion to the explicit harmonic construction in frozen manuscript Stickler-Schrinski-Hornberger-Rotor-Anisotropic-Diffusion-NonTriangle-Explicit-Harmonic-Channels-Regularized-Gibbs-Classical-Generator-Review-20261226.md. This companion removes the hard energy cutoff from the actual quantum dynamics, but does NOT claim uniqueness/attraction to Gibbs, convergence of full quantum evolutions, or a microscopic bath derivation.

Primary Stickler–Schrinski–Hornberger arXiv:1712.05163v1 §VII p.5 Eq. (18) and immediately following open question; their diffusion triangle restriction concerns isotropic individual-particle derivation. Source's Eq1 fluctuation-dissipation coefficient Γ=βD I^-1, App D anisotropic classical tensor, and approximate thermalization within restricted model are credited. The parent gave finite harmonic multiplication channels achieving every SPD D0 and a rigorous finite-energy-cutoff thermal extension. General KMS filtered jumps and modular tanh Hamiltonian completion are established prior (Chen–Kastoryano–Gilyén arXiv:2311.09207 Lemma II.1/Cor II.1; Ding–Li–Lin arXiv:2404.05998v5 §2–3, Commun.Math.Phys.406,67 (2025)). We do not claim novelty for the general sampler recipe, explicit pure spin construction credited to parent. Here the distinct contribution is its *bounded uncut implementation on the infinite-dimensional rigid rotor*, including unbounded H commutator control, exact Gibbs stationarity, and cutoff-free norm convergence of the generator on all compact phase-space test symbols. Fresh rotor/title filtered KMS source search found no exact matching rotor theorem; provisional priority, no external acceptance.

## 1. Statement and actual infinite-dimensional quantum model

On Hspace=L²(SO(3), Haar), let H_ħ be the usual nonnegative elliptic self-adjoint free rotor kinetic Hamiltonian with body inertia I0>0, compact resolvent and principal semiclassical symbol h(R,J)=J·I(R)^−1J/2, I(R)=RI0R^T. For fixed SPD body diffusion D0, use the finite smooth real multiplication channels F_a=f_a(R) constructed explicitly in the parent from spin j extreme weights, with Σ f_a²=C_0 constant and
 Σ_a (X_i f_a)(X_k f_a)=D_ik(R), D(R)=RD0R^T,
where X_i is the spatial infinitesimal rotation vector field and bracket convention {f,J_i}=X_i f. They form a real orthogonal lab-equivariant vector. Fix β>0 and an arbitrary energy-frequency width Λ>0 independent of ħ. Define a real strictly positive Schwartz filter
 g(s)=exp(−βs/4−s²/Λ²).
It satisfies g(0)=1, g'(0)=−β/4, and g(s)/g(−s)=exp(−βs/2). This filter is in energy *difference*, not absolute energy. In particular no rotor states are discarded by a high-energy projection.

For any Schwartz filter k on R let
 T_k(A)=∫_R \hat{k}(t) e^{itH} A e^{−itH} dt
with Fourier convention k(s)=∫ \hat{k}(t)e^{its}dt (normalization included in \hat{k}). This integral is a bounded strong-vector or weak-operator integral, not assumed operator-norm continuity of conjugation: its norm ≤||\hat{k}||_1 ||A||, and matrix entries in energy basis equal k(E_i−E_j) A_ij. Put
 L_a=T_g(F_a), G=Σ_a L_a† L_a.
Let φ(u)=tanh(u)/u, including φ(0)=1, and let Ψ_β be the averaging unitary-conjugation multiplier with spectral entry multiplier φ(β(E_i−E_j)/4). Below we prove it is norm contraction. The coherent completion is defined globally by the bounded-operator formula
 C_ħ=(iβ/(4ħ)) Ψ_β([H,G]).
This is well-defined (bounded commutator below) and selfadjoint. It has energy entries (i/ħ) tanh[β(E_i−E_j)/4]G_ij.

**Theorem.** For every fixed ħ>0, on the full rotor Hilbert space (no energy cutoff) the trace-class generator
 L_ħ ρ=−(i/ħ)[H+C_ħ,ρ]+(2/ħ²)Σ_a(L_a ρ L_a†−{L_a†L_a,ρ}/2)
defines a strongly continuous completely positive trace-preserving semigroup. It is lab-rotation covariant and exactly stationary on the Gibbs density ρβ=e^(−βH)/Tr e^(−βH). For each fixed compactly supported smooth phase-space test symbol a and standard semiclassical quantization A_ħ=Op_ħ(a), the Heisenberg generator (defined via the bounded extension of its form on Dom H) satisfies globally in L² operator norm
 L_ħ* A_ħ = Op_ħ({a,h}+D_ik(R) ∂_{J_i}∂_{J_k}a −β D_ik(R) ∂_{J_i}h ∂_{J_k}a)+O_{a,β,Λ}(ħ),
summation in i,k, with no energy cutoff in this actual L_ħ. Thus this is an uncut effective CP model with exact Gibbs stationarity and full every-SPD rotational classical generator, including strict triangle violations. The convergence is local in test symbols, not uniform in unbounded phase space. No claim of Gibbs uniqueness, trace-norm mixing, or semigroup convergence in a classical scaling limit.

## 2. Bounded modular jumps and completion for unbounded H

By Schwartz Fourier integrability, L_a bounded with bound independent of ħ. In energy basis [H,L_a] entries equal (E_i−E_j)g(E_i−E_j)(F_a)_ij. The Schwartz function g_1(s)=s g(s) again gives bounded T_{g_1}(F_a). To justify actual domain preservation, for a finite-energy-span vector ψ the coordinate equation
 E_i(L_a ψ)_i=(L_a Hψ+T_{g_1}(F_a)ψ)_i
shows H L_a ψ∈Hspace; finite-span graph-norm approximation and closedness of H then yield L_a Dom H⊂Dom H with [H,L_a]=T_{g_1}(F_a). Same for L_a† (using g(−s), or adjoint commutator). Hence G preserves Dom H and [H,G]=Σ([H,L_a†]L_a+L_a†[H,L_a]) bounded. This avoids an undefined unbounded Schur multiplier on arbitrary B(H).

The even function φ(u)=∫_0^1 sech²(tu) dt is positive definite with φ(0)=1: for t>0, sech²(tx) is characteristic by the nonnegative Fourier transform πξ/sinh(πξ/2) after scaling/normalization; t=0 gives constant1. Integrate the probability measures. Consequently Ψ_β is a convex average of unitary conjugations e^{isH} A e^{−isH}, with a probability measure, hence a contraction on B(H). It commutes with left and right multiplication by any bounded function of H. The anti-Hermitian commutator [H,G] is mapped to anti-Hermitian, so Cħ is Hermitian; its energy entries are as stated, including degeneracies. In particular 
 ||Cħ||≤β/(4ħ)||[H,G]||<∞.
No global O(ħ²) bound for Cħ is claimed; its localized version will be estimated below.

The Hamiltonian H+Cħ is self-adjoint on Dom H by bounded selfadjoint perturbation. Unitary evolution generates a strongly continuous trace-class isometric group, and the remaining finite Lindblad sum is bounded trace-class. By bounded perturbation/Trotter product its sum is a strongly continuous CPTP semigroup. Covariance follows because H and functional calculus conjugations commute with lab rotations, and the channels transform by the same finite real orthogonal matrix as F_a; G and Cħ then invariant.

Gibbs stationarity can be checked entrywise despite infinite dimension. Elliptic spectral counting gives Tr e^-βH finite and Hρβ trace class (e.g. x e^-βx≤Cβ e^-βx/2), so ρβ is in the generator domain. With u_i=sqrt((ρβ)_ii), ratio g(s)/g(−s)=u_i/u_j for s=E_i−E_j gives exactly L_a ρβ^(1/2)=ρβ^(1/2)L_a† as bounded operators (finite matrix entries determine operator). Thus Σ L_a ρβ L_a†=ρβ^(1/2)Gρβ^(1/2), a trace-class identity. The dissipative defect at i,j is −(u_i−u_j)^2 G_ij/ħ². The Hamiltonian Cħ contribution is ħ^-2 tanh(β(E_i−E_j)/4)(u_j²−u_i²)G_ij=+(u_i−u_j)^2G_ij/ħ², including equal energies (both zero), cancelling. H commutes with ρβ. Vanishing all matrix entries of a trace-class operator gives zero, proving stationarity.

## 3. A compact-energy auxiliary calculation, including symbolic remainder controls

We first prove the local classical symbol for an auxiliary finite-energy cut *filtered* jump, used only in the proof. Let χ(H) be a real smooth compactly supported spectral cutoff equal1 on a sufficiently large compact energy range (including a neighborhood of supp a). Set B_a=χ(H)F_aχ(H), selfadjoint compact-symbol operator; L_a^χ=T_g(B_a)=χ(H)L_aχ(H). Derivation using standard semiclassical functional calculus for elliptic H and composition on compact manifold (Zworski, Semiclassical Analysis, Thm14.9 and composition/commutator estimates). χ(H) has a uniform full symbol expansion supported microlocally in compact energy; order −∞. Its principal symbol χ(h). For every fixed k, repeated commutators ad_H^k B_a=O(ħ^k) compact-symbol family, uniformly. They are also actually supported on the finite cutoff spectral subspace, because χ commutes with H.

Key expansion with an operator norm error strong enough to divide by ħ²:
 L_a^χ=B_a+g'(0)[H,B_a]+(g''(0)/2)[H,[H,B_a]]+O(ħ³).
Indeed expand t↦e^{itH}B_a e^{−itH} to degree2, exact integral remainder bounded by |t|³ ||ad_H³B_a||/6 because the finite cutoff support allows bounded H there and unitary conjugation preserves the norm. Integrate against Schwartz Fourier kernel with finite third absolute moment. Coefficients are correct by differentiating g(s)=∫ \hat{g}(t)e^{its}dt at s=0. Define exactly K_a=(iβ/(4ħ))[H,B_a], Hermitian compact-symbol uniformly, and R_a=(g''(0)/(2ħ²))[H,[H,B_a]], compact-symbol uniformly. Then
 L_a^χ=B_a+iħ K_a+ħ² R_a+O(ħ³),
all operators/cutoff remainder supported on same finite spectral subspace. The explicit K,R have full symbolic calculus (not mere norm). Principal k_a=(β/4)χ(h)^2{f_a,h}, since {h,χ(h)}=0. Products and commutators with Op(a) can therefore be expanded with usual one-more-ħ errors; raw O(ħ³) remainder suffices in bounded products after ħ^-2 division.

Write G^χ=Σ L_a^χ† L_a^χ. Exact double commutator identity
 Σ B_a²=C_0 χ(H)^4−(1/2)χ(H) Σ[F_a,[F_a,χ(H)^2]]χ(H)
follows by expanding the double commutator and ΣF_a²=C_0I. The correction is order ħ² in the full compact-symbol calculus, since each commutator with smooth multiplication gives one ħ. Cross iħ[B_a,K_a] similarly order ħ². Expanding through the displayed R_a terms yields
 G^χ=C_0 χ(H)^4+ħ² R_2+O(ħ³)
with R_2 uniform compact-symbol operator supported on the finite cutoff subspace (the precise decomposition of the exact double-commutator term by ħ² is allowed since its full symbol estimate is O(ħ²)). The remaining raw O(ħ³) term is again spectrally supported there. Consequently [H,G^χ]=O(ħ³) in operator norm: leading term commutes, compact-symbol [H,R_2]=O(ħ), and H is uniformly bounded on the support of the raw error. The compact coherent completion C^χ=(iβ/(4ħ)) Ψ_β([H,G^χ]) is therefore O(ħ²) in operator norm.

For A_ħ=Op(a), the exact Heisenberg dissipator identity in the auxiliary calculation is
 D^χ* A_ħ=ħ^-2 Σ[(L_a^χ)†[A_ħ,L_a^χ]+[(L_a^χ)†,A_ħ]L_a^χ].
The B_a-only term is −ħ^-2[B_a,[B_a,A_ħ]], principal double Poisson bracket {χ²f_a,{χ²f_a,a}}. On supp a the cutoff is identically1 on a neighborhood, so after summation this is D_ik ∂Ji∂Jk a, because f_a only orientation and {f_a,J_i}=X_i f_a. All derivative terms outside supp a vanish. Cross terms from iħK have principal 2(k_a{a,f_a}−f_a{a,k_a}) on the same neighborhood. Explicitly the two commutator products have cross numerator
 iħ(B_a[A_ħ,K_a]+[A_ħ,K_a]B_a−K_a[A_ħ,B_a]−[A_ħ,B_a]K_a);
 replace both commutators by iħ times their Poisson brackets to get stated sign. On the cutoff interior Σ f_a k_a=β/8{Σ f_a²,h}=0, so sum cross equals 4Σ k_a{a,f_a}=βΣ{f_a,h}{a,f_a}=−β D_ik ∂Ji h ∂Jk a. Terms involving ħ²R_a have an extra commutator or multiply a commutator O(ħ), giving O(ħ³) in numerator. The raw O(ħ³) errors bounded with A_ħ already suffice. Thus exactly the desired local norm classical dissipative symbol +O(ħ). C^χ contributes O(ħ) after division by ħ; free H contributes {a,h}+O(ħ), bounded commutator as usual.

## 4. Localizing the actual uncut generator without modifying it

We show that using the auxiliary cutoff in §3 incurs errors O(ħ^N) for arbitrarily large N on the uncut generator evaluated at A_ħ. This is the crucial difference from merely proving a separate cut generator.

Fix nested smooth compact spectral cutoffs χ_0,χ_1,χ_2 with χ_0=1 on a neighborhood of the energy values h(supp a), and χ_{j+1}=1 on a neighborhood of supp χ_j; all energy ranges fixed independent of ħ. Use χ=χ_2 for auxiliary jumps. Write χ_j for χ_j(H). Semiclassical functional calculus with disjoint microsupports gives
 A_ħ=χ_0 A_ħ χ_0+O(ħ^∞),
 (1−χ_{j+1})F_a χ_j=O(ħ^∞),   χ_j F_a(1−χ_{j+1})=O(ħ^∞)      (1)
in operator norm, for j=0,1. Here O(ħ^∞) means for each N the norm ≤C_N ħ^N. To justify (1) with a noncompact 1−χ factor, write it as identity minus compact spectral cutoff; product with the other compact factor has full expansion vanishing to every order where symbols have disjoint supports, by the separation neighborhood, while elsewhere compact cutoff microsupport absent. Standard smoothing remainders have O(ħ^∞) global operator norm on compact manifold. For A_ħ, use left and right cutoff equality in same separated-microsupport sense.

Because T_k commutes with left/right bounded spectral multipliers and has norm ≤||\hat{k}||_1, (1) remains valid replacing F_a by X=L_a, L_a†, [H,L_a], or [H,L_a†], with k=g, g(−s), s g(s), or s g(−s) respectively (all Schwartz, F_a selfadjoint). In particular these X are globally uniformly bounded, and, for j=0,1, replacing X by X^χ=χ_2 X χ_2 changes products Xχ_j or χ_j X by O(ħ^∞), since (1−χ_2)χ_j=0 exactly and the corresponding off-diagonal matrix element is O(ħ^∞). For j=0 also insert χ_1 between X and χ_0 at O(ħ^∞) cost. Exact [H,L_a^χ]=χ_2[H,L_a]χ_2 by Dom H preservation above. 

For product X Y χ_0 of any two of these operators, first insert χ_1 immediately after X using Yχ_0=χ_1 Yχ_0+O(ħ^∞). Replace Xχ_1 and Yχ_0 by their cutoff versions, using bounded norms to carry all errors through. This proves X Y χ_0=(X^χ Y^χ)χ_0+O(ħ^∞), and by adjoints the left version. In particular
 (G−G^χ)χ_0=O(ħ^∞), [H,G−G^χ]χ_0=O(ħ^∞),
and left versions, by finite product sums and exact commutator expansions; the commutator estimate did not follow from a bare norm small error by multiplying unbounded H, but from the separately bounded filtered commutator operators. 

Likewise Ψ_β commutes with left/right χ_0, so
 (C_ħ−C^χ)χ_0=(iβ/(4ħ)) Ψ_β([H,G−G^χ]χ_0)=O(ħ^∞)
and left version. This uses global contraction and no cutoff assumptions on the averaging times. By the first approximation of A_ħ in (1), and global norm ||Cħ||=O(ħ^-1) from §2, it follows [Cħ,A_ħ]−[C^χ,A_ħ]=O(ħ^∞). The uncut dissipative terms similarly equal their auxiliary cut versions on A_ħ up to O(ħ^∞): write L† A_ħ L≈L† χ_0 A_ħ χ_0 L, use localized jump replacement on both sides, and anticommutator uses localized G replacement. All errors remain O(ħ^∞) after the prefactors ħ^-1 and ħ^-2. The free H term is identical in both models (do not multiply an arbitrary raw O(ħ^∞) error by H). Hence §3 gives exactly the claimed local norm limit for the actual uncut generator.

## 5. Limits and contribution

Unlike the hard energy cutoff parent construction, this defines actual dynamics on full L²(SO(3)), with bounded jumps whose spectral filter is nonzero at every finite energy difference, exact Gibbs invariant and no forced high-energy complement. It still does *not* establish thermal attraction: channel algebra and noncompact-energy mixing must be examined separately, and we make no such assertion. No perturbative microscopic collision master equation or hardware demonstration. Norm generator convergence only for compact phase-space tests, not global uniform approximation or finite-time classical convergence of arbitrary states. The classical law is the actual full positive-definite tensor Γ=βDI(R)^−1, including all source triangle violations; prior KMS filter construction and modular completion explicitly credited. Distinct rigorous unbounded-domain and local-symbol bridge is the contribution pending independent audit.
