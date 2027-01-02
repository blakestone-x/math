# Removing the odd phase-space component of mixed-exponent PPT Weyl compositions: an exact Schmidt-number bound

January 2, 2027. Companion to the odd-exponent theorem. We explicitly import a recent general Schmidt-number descent theorem and do not claim a new unrestricted PPT result.

## Abstract

For any finite abelian group G=E×H, with E a nontrivial 2-primary group of exponent h and order K, and H a nontrivial group of odd exponent e, consider arbitrary heterogeneous PPT Weyl-covariant channels in the common canonical covariance. Let m be the smallest positive integer satisfying h m≡+1 or −1 modulo e; in particular m<=(e−1)/2. We show that after h m such channels their composite Choi state has Schmidt number at most K, regardless of the order of H. More precisely the composite Choi state is a positive sum of fixed Bell projectors on the E component tensor separable Bell-diagonal states on the H component. Using the general two-PPT-map Schmidt-number descent theorem of Liu and Qiao, it follows that appending 2(K−1) further arbitrary compatible PPT maps makes the composite entanglement breaking. Thus for fixed E and fixed odd exponent e we obtain a uniform composition length h m+2(K−1) independent of the odd component's dimension or multiplicity. For one qubit tensor factor (E=Z_2) this length is e+1, and for arbitrary multiqudit odd parts of exponent three it is four. For cyclic even d=h e which is not a power of two, the bound is at most d−2. The argument relies on killing the even-sector projective multiplier by batching h/2 factors and conditioning on the resulting ordinary representation's character sectors. We make no new bound for purely even groups or unrestricted PPT channels.

## 1. Context and statement

The companion odd-exponent theorem [1] provides exact EB-composability of e−1 canonical Weyl PPT channels on any finite abelian group of odd exponent e, independently of its order. Its finite Weyl multiplier argument has a parity obstruction for even exponent: the doubled multiplier cannot generally be brought to the canonical multiplier by taking an integer number of factors. Here we separate the odd and even primary components, and trade the remaining even component for a Schmidt-number bound. This is not a claim of solving pure even exponent or arbitrary PPT maps.

Park's August 2026 paper [2], Theorem 1.1, establishes eventual EB of every PPT map and asks in Question 4.3 for a uniform bound at fixed dimension. Later in 2026, Turturean–Bao [3] and Liu–Qiao [4] reported the affirmative general bound 2(d−1), and Correia–Faisal [5] cite Henry's improvement 2d−3. Thus no priority for general fixed-dimension bounds or assertion that this older question remains open is made here. The new result below bounds the residual Schmidt number by the even factor's dimension rather than the full dimension and gives a corresponding composition bound uniform in the odd factor's multiplicity. Our final EB corollary explicitly uses Liu–Qiao's actual heterogeneous Schmidt-number descent, equation (schmidtdecay) of their current manuscript, restated precisely in Section 5.

**Theorem 1 (mixed primary decomposition).** Let E be a nontrivial finite abelian 2-group of exponent h=2^k, k>=1, and order K. Let H be a nontrivial finite abelian group of odd exponent e>=3. Let G=E×H, D=|G|, and use the canonical common Weyl covariance on C^G = C^E⊗C^H. Let
    L=h/2,
    m=min{r>=1: h r ≡ 1 or −1 (mod e)}.                 (1)
Then the following hold.

(a) For every sequence of 2mL=h m PPT Weyl-covariant channels N_i on M_D, their normalized composite Choi state, with registers reordered locally to (R_E,B_E) and (R_H,B_H), lies in the cone of sums
    sum_γ |Omega^E_γ><Omega^E_γ|⊗S^H_γ,               (2)
where each S^H_γ is positive, separable across R_H:B_H, and Bell diagonal in the canonical H Weyl basis. All summands are unnormalized and the total trace is one. In particular the full Choi state has Schmidt number at most K across R:B.

(b) If any further 2(K−1) compatible PPT maps are composed after the channels of (a), their entire composite is EB. In particular any sequence of h m+2(K−1) PPT common-covariance Weyl channels on M_D is EB, and all its individual channel powers with these assumptions have EB index at most this bound.

The conclusion holds likewise for nonnormalized covariant CP maps that are PPT, after positive scalar normalization of any nonzero factors; zero maps give the zero EB map. The extra maps in (b) may have arbitrary compatible input/output dimensions.

Since h is coprime to e, the modular inverse h^{-1} exists. Among its nonzero residue r∈{1,...,e−1} and e−r at least one is <=(e−1)/2, proving m<=(e−1)/2. If E=Z_2 then h=K=2 and m=(e−1)/2, so the bound is e+1. If G=Z_d has d=h e even and not a power of two, then K=h and
    h m+2(h−1) <= h(e−1)/2+2h−2
                  = h(e+3)/2−2 <= d−2,
since e>=3. This is a uniform bound for this cyclic even Weyl subclass, not for all maps on M_d.

## 2. Full PPT Choi characteristic on even and odd components

We recall an elementary identity valid for any finite abelian group A, without dividing its elements by 2. Let its dual be A-hat. On C^A let
    X_h|r>=|r+h>, Z_χ|r>=χ(r)|r>.
On dual labels z=(α,l)∈A-hat×A use the uncentered V_A(z)=X_{-l} Z_α. For the odd group H we instead use the centered choice V_H(z)=D(-l,α)=α(-l/2) X_{-l} Z_α of [1], which is allowed because phases do not affect conjugation, or any Bell character operator below.

For the canonical Bell projector B_(a,β)=|Omega_(a,β)><Omega_(a,β)|, define the unnormalized probability Fourier transform f_p(z)=sum_(a,β) p(a,β) α(a)β(l). As in [1], conjugation by V_A(z) multiplies X_a Z_β by precisely α(a)β(l). Its scalar phase cancels in conjugation. Therefore
    C_A(z):=bar V_A(z)⊗V_A(z)
            = sum_(a,β) α(a)β(l) B_(a,β).             (3)
In particular C_A is an ordinary representation of the dual label group (the projective multipliers cancel), and its joint characters are distinct. This proves each covariant CP map has Bell-diagonal Choi and hence is a random Weyl map, as explained in [1]. Product G has canonical Bell basis factoring into E and H Bell bases, and its dual label group factors by Pontryagin duality. Thus we use notation z=z_E×z_H and C_G(z)=C_E(z_E)⊗C_H(z_H), up to reordering the tensor factors. A Weyl-covariant channel is specified by one probability array on the product label group, with no assumption that it factors. The normalized Choi J_i is its Bell-diagonal density. For PPT, τ_i=J_i^{Γ_R}>=0 and Tr τ_i=1.

Partial transposition on the reference is self-adjoint for the trace pairing. Thus the exact Fourier identity for the full PPT Choi is
    f_i(z_E,z_H) =
       Tr[τ_i (S_E(z_E)⊗S_H(z_H))],
    S_A(z)=V_A(z)^*⊗V_A(z).                          (4)
Here we used (bar V_A)^T=V_A^*. The same identity was the direct alternative proof in Appendix A of [1] for odd groups; no partial-transpose block reduction is needed in the hybrid setting.

We compute the multipliers carefully. For E (arbitrary finite abelian 2-group) with the uncentered convention the V_E cocycle on z=(α,l), z'=(α',l') is c(z,z')=α(−l'). Since the labels form an abelian group,
    V_E(z)^* V_E(z')^*
       = (V_E(z') V_E(z))^*
       = overline{c(z',z)} V_E(z z')^*.
Consequently S_E has the multiplier
    b(z,z') = c(z,z')/c(z',z)
             = α'(l)/α(l'),                         (5)
the commutator bicharacter. It is alternating and all its values have order dividing h, the exponent of E. This calculation does not require a centered even Weyl convention, which would be problematic because doubling is not invertible.

For H we use the exact centered representation V_H as in [1], multiplier
    κ(z,z')=α'(l/2)/α(l'/2).
The inverse-label map preserves this multiplier by bilinearity. Since V_H(z)^*=V_H(-z), S_H multiplier is κ². Also S_H(-z)=S_H(z)^*, and all κ values are e-th roots of unity. Thus the odd component of (4) carries precisely the doubled multiplier used in [1]; the even component is a distinct projective representation with multiplier b.

The Fourier function of a composition is the pointwise product of those of the factors: random Weyl probability arrays convolve, with multiplication phases disappearing in conjugation. This is true for the full product-label covariance and for heterogeneous factors.

## 3. Batching out the even multiplier and conditioning on its character

Take any batch of L=h/2 consecutive PPT Weyl channels. Tensor their normalized PPT Choi densities τ_i and regroup the even and odd quantum registers to obtain a density τ on
    (C^E⊗C^E)^{⊗L} ⊗ (C^H⊗C^H)^{⊗L}.
Its batch Fourier function, product of the L factors by (4), is
    F(z_E,z_H)=Tr[τ (S_E(z_E)^{⊗L}⊗S_H(z_H)^{⊗L})].   (6)

For z_E=(α,l), define the real phase
    η(z_E)=α(l)^L ∈ {+1,−1}.                         (7)
The square is one because 2L=h. The key exact coboundary identity is
    η(z z')/[η(z)η(z')]
      = α(l')^L α'(l)^L = b(z,z')^L.                 (8)
For the last equality note α(l')^{-L}=α(l')^L since its square is one. Therefore
    T_E(z)=η(z) S_E(z)^{⊗L}                         (9)
is an ordinary unitary representation: multiplying two values yields η(z)η(z') b(z,z')^L S_E(zz')^{⊗L}=η(zz') S_E(zz')^{⊗L}=T_E(zz'). It is normalized since η(identity)=1.

Because T_E is a finite abelian ordinary representation, simultaneous diagonalization gives a decomposition
    T_E(z_E)=sum_λ λ(z_E) Π_λ,                     (10)
where λ ranges over the characters of E-hat×E (equivalently E×E-hat), Π_λ are mutually orthogonal projections summing to identity, and zero projections are allowed. For each λ form the positive subnormalized operator on the odd batch registers
    A_λ = Tr_even[(Π_λ⊗I) τ (Π_λ⊗I)].             (11)
Then A_λ>=0 and sum_λ Tr A_λ=1. For every odd label z_H, the term with T_E's character projection in (6) is computed by A_λ: this follows from orthogonality of Π_λ, cyclicity of the trace, and the fact that S_H acts on the other tensor factor. There is no assumption that τ factors between odd and even registers, and cross terms between different Π_λ do not contribute.

Combining (6),(9),(10),(11), using η^{-1}=η, gives the exact batch decomposition
    F(z_E,z_H)
       = η(z_E) sum_λ λ(z_E) g_λ(z_H),
    g_λ(z_H)=Tr[A_λ S_H(z_H)^{⊗L}].                 (12)
The operator representation in g_λ has multiplier κ^{2L}=κ^h and satisfies the adjoint identity S_H(-z_H)^{⊗L}=(S_H(z_H)^{⊗L})^*. Hence g_λ(-z_H)=overline{g_λ(z_H)} for each λ separately by Hermiticity of A_λ, even though it is generally not a classical probability characteristic by itself. The same argument as Lemma 1 of [1] shows that replacing the odd representation by the conjugate of its inverted-label version, and A_λ by bar A_λ, preserves exactly g_λ and turns the multiplier into κ^{-h}. In particular each subnormalized characteristic in (12) is available for either sign of the multiplier h. Its normalization is g_λ(0)=Tr A_λ, and if this is zero the positive operator is zero. No positive assertion about a signed probability array has been made: positivity is exactly that of the conditional quantum operator (11).

This character-sector conditioning is performed separately for every batch. It avoids conditioning the entire eventual composition on one global projection that could entangle the two odd multiplier blocks. The individual batch states are independent tensor factors before conditioning, so subsequent fixed-sector products use product positive operators, as required for the separability certificate.

## 4. Combining batches: explicit separable odd component

Take 2m batches, each of L original PPT Weyl channels. Write their batch Fourier functions in the form (12), with batch-dependent A and g. Their product is
    f_q(z_E,z_H) =
      η(z_E)^{2m}
      sum_{λ_1,...,λ_(2m)}
          [product_i λ_i(z_E)] [product_i g_(i,λ_i)(z_H)].
Since η=±1, the outer factor equals 1 exactly. No uncontrolled phase remains on the even component.

Fix a character tuple. If any g_(i,λ_i)(0)=0 its contribution is identically zero. Otherwise consider its two groups of m odd characteristics. Let ε∈{1,−1} satisfy h m≡ε mod e, guaranteed by (1). In the first group choose multiplier κ^{ε h} for each individual characteristic using the two signs available after (12). The product representation's multiplier is κ^{ε h m}=κ because ε h m≡1 mod e and every κ value is an e-th root of unity. In the second group use the opposite sign, yielding κ^{-ε h m}=κ^{-1}. The expectation in each tensor representation is exactly the product of the corresponding g's, since conditional A operators for different batches are tensored.

By the canonical multiplicity Lemma 2 of [1] for H, the first product is the characteristic z_H↦Tr[σ V_H(z_H)] for a positive operator σ on C^H, and the second is z_H↦Tr[ρ bar V_H(z_H)] for a positive operator ρ on C^H. Their trace product is precisely the product of the 2m conditional trace weights; one may normalize each nonzero operator to invoke the lemma and then multiply back. By the Bell character identity (3) on H and local Weyl twirling, their product characteristic is the Fourier transform of a nonnegative probability-weight array a_H on H×H-hat, namely the Bell diagonal of ρ⊗σ. The associated unnormalized Bell-diagonal Choi operator S_tuple^H is positive and separable across R_H:B_H. The trace of this operator is Trρ Trσ.

On the even component, product_i λ_i is one ordinary character of E-hat×E. Characters of this dual label group are exactly indexed by E noise labels γ=(a,β) via (α,l)↦α(a)β(l). Hence this product is the Fourier transform of the point mass at one such γ. The fixed tuple term in the total Fourier function is therefore the Fourier transform of the product of that point mass on E label space and the nonnegative odd Bell array a_H. Fourier inversion on the whole finite label group yields precisely its Choi contribution B^E_γ⊗S_tuple^H. Summing over all tuples gives the claimed decomposition (2), collecting terms with the same even character if desired. Normalization follows either from f_q(0)=1 or from the product of the sums of conditional trace weights, each equal to 1.

Every unnormalized separable positive operator S_tuple^H is a positive sum of projectors onto pure product vectors on R_H:B_H (e.g. refine spectral decompositions of its product density terms). Each tensor with |Omega_γ^E> then has Schmidt rank exactly K across (R_E,R_H):(B_E,B_H), if the product vector is nonzero, by multiplying the K nonzero Schmidt terms of the even Bell vector by that product vector. Consequently the full Choi sum has Schmidt number <=K. This proves Theorem 1(a) for all heterogeneous sequences of h m=2mL factors. The condition is stronger than the numerical Schmidt-number bound itself: the odd component is explicitly separable conditional on a fixed even Bell label.

## 5. EB completion via an imported general descent theorem

We use the actual theorem from Liu–Qiao [4], in its current manuscript equation (schmidtdecay) (corollary on Schmidt decay): for any 2ℓ compatible PPT maps Φ_j:M_{d_(j−1)}→M_{d_j}, with H_(2ℓ)=Φ_(2ℓ)∘...∘Φ_1, and any positive bipartite input Z,
    SN[(id⊗H_(2ℓ))(Z)] <= max{SN(Z)−ℓ,1}
whenever the output is nonzero; zero outputs are separable. The paper derives it from its exact 2-entanglement-breaking result for two PPT maps and the Christandl–Müller-Hermes–Wolf Schmidt-number argument. It explicitly allows varying compatible dimensions and does not require trace preservation. This is an imported result, not newly proved here. The intermediate Schmidt-number theorem of Section 4 is unconditional using only finite Weyl representation identities; the final EB corollary uses this recent general descent theorem as stated.

Apply it with Z equal to the normalized Choi operator of the composite of the h m original Weyl channels. Additional postcomposition of channels acts on the output half of this Choi operator, with no rescaling ambiguity except an irrelevant overall positive scalar for non-TP maps. Since SN(Z)<=K by Theorem 1(a), taking ℓ=K−1 makes the output Schmidt number one, i.e. separable (or zero). Thus any further 2(K−1) compatible PPT maps make the whole composite EB. This proves Theorem 1(b).

For the special case K=2, one may alternatively directly import Park [2], Theorem 5.5, which asserts PPT∘DSP_2∘PPT ⊆ EB and contains the Schmidt-number-two Choi class SP_2 within its middle cone. The two extra arbitrary PPT maps can be placed one on each side of the central composite in that formulation. If all maps are common Weyl-covariant they commute and order can be permuted, but the Liu–Qiao postcomposition argument above does not need this assumption and is the formulation used for arbitrary additional maps.

## 6. Scope and small explicit cases

If E=Z_2 and H=(Z_3)^n, then h=K=2, e=3 and m=1. Two arbitrary heterogeneous PPT channels in this full correlated qubit–multi-qutrit tensor-Weyl class yield a Choi state with Schmidt number <=2, and two further arbitrary PPT maps make it EB. The total bound four is independent of n. This does not assert that two channels already suffice in this mixed class.

For cyclic d=6, the general result gives length 4; for d=12 it gives length 10 (h=4,e=3,m=1); for d=10 it gives length 6 (h=2,e=5,m=2). More generally the exact m in (1) depends on the modular inverse of h mod e. The even primary group's size K rather than its exponent alone enters the final Schmidt-number descent bound. For example groups E=(Z_2)^r and H=(Z_3)^n yield length 2+2(2^r−1)=2^{r+1}, uniform in n for each fixed r but not uniform in r. We make no assertion for unbounded two-primary multiplicity at fixed total even exponent. For purely odd groups use [1], and for purely even groups this manuscript supplies no new bound.

This is a composition theorem for the common canonical Weyl covariance on the starting coordinates. Arbitrary correlated noise within this full phase group is allowed. In particular the individual maps need not factor as maps on E and H or as local maps on qudits. No noncanonical interleaving that destroys common covariance is assumed. After the first h m factors, arbitrary further compatible PPT maps are allowed by the imported general Schmidt-number theorem.

## References

[1] Uniform entanglement-breaking composition for PPT Weyl channels of arbitrary odd exponent, companion proof January 2 2027, immutable publication https://github.com/blakestone-x/math/blob/8bebfd7196070d7988cf5e5c4f462fa69ff9f726/Mathematical-Physics/Park-Haapasalo-OddExponentWeylPPTChannels-UniformEntanglementBreakingComposition-ExponentMinusOne-20270102/proof.md. Exact centered odd Weyl representation, canonical multiplicity lemma and Bell product-state certificate. Here we use that methodology only on H.
[2] S.-J. Park, Every PPT channel has finite entanglement breaking index, arXiv:2608.13551v2, https://arxiv.org/html/2608.13551v2, Theorem 1.1, Question 4.3, Definition 5.2, Theorem 5.5.
[3] D. Turturean and N. Bao, Entanglement Breaking after 2(d−1) PPT Maps (2026), https://github.com/physical-superintelligence/oqp-batch-2026, result ppt-composition-bound.
[4] A.-X. Liu and C.-F. Qiao, A Qubit Forbids Entanglement Swapping between PPT Links (2026), actual manuscript https://github.com/GLiuax/ppt-composition-conjecture/blob/main/A%20Qubit%20Forbids%20Entanglement%20Swapping%20between%20PPT%20Links.tex, equations (schmidtdecay), (rectangularindex), (indexbound). The general pair Schmidt descent and varying-dimension bound are imported from this source.
[5] T. Correia and I. Faisal, Disproving the PPT^k Conjecture for Every k: No Fixed Power Breaks Entanglement for All PPT Channels, arXiv:2612.27195v1, https://arxiv.org/html/2612.27195v1, December 16 2026. The introduction reports the later fixed-dimension bounds including Henry DOI10.5281/zenodo.24917014. Their unrestricted growing-dimension counterexamples do not contradict the hybrid class with fixed E and e.
[6] R. Fulsche and N. Galke, Quantum Harmonic Analysis on Locally Compact Abelian Groups, Journal of Fourier Analysis and Applications 31, article 13 (2025), https://doi.org/10.1007/s00041-024-10140-9. General Heisenberg multiplier, Fourier and Bochner methodology; not claimed as new.



## Exact diagnostic

The companion static script Park-LiuQiao-HybridWeylPPTChannels-ExactSchmidtDecompositionDiagnostic.py (2,851 bytes) checks the constructive reduced-state decomposition for cyclic E of exponent 2 or 4 and cyclic odd constituent H of exponent 3 or 5. For these E, eta(z_E)=(-1)^{alpha l}, whose inverse finite Fourier transform is supported on four two-torsion noise shifts with weights (1/2,1/2,1/2,-1/2). The script computes the exact signed batch coefficient arrays from that transform, groups them by even character labels, reconstructs each odd density by finite Fourier inversion and proves all these matrices positive definite in the test using exact diagonal-dominance bounds on cyclotomic coefficients. Then it explicitly constructs the Bell-diagonal decomposition (2) and verifies every complete output entry against direct heterogeneous convolution, with rational coefficient arithmetic modulo the prime cyclotomic polynomial. Input channels are strictly PPT rational mixtures of uniform noise and distinct Bell-label point masses: for local dimension D, the uniform Choi partial transpose is I/D², and the point-mass Bell partial transpose has norm 1/D, so the chosen weight 1/(10D+10)<1/(D+1) certifies positivity of each input. The executed tests passed 8 positive conditional matrices and 36 Bell equalities for E=Z_2,H=Z_3; 32 and 144 for E=Z_4,H=Z_3; and 8 and 100 for E=Z_2,H=Z_5 (the last tests multiple batches per sign). These exact data are illustrative and not used to replace any step of the general proof.

## Final scoped audit receipt

The director, prior and discovery each independently reconstructed the mathematical core (20,646 bytes) and reported HARD: precise even commutator/coboundary, separate positive odd characterization per batch, sign inversion and phase cancellation, full Fourier decomposition with even Bell factors and odd separability, Schmidt-number consequence, and imported exact compatible-map pair descent. The direct prior gate at 07:20 UTC checked WRS 14,045 and AIRR 5,360 records and returned zero relevant hybrid Weyl/Schmidt-number/odd-exponent/2-primary composition matches. Current focused sources include the explicitly credited general dimension bounds and the exact odd parent only; no hybrid multiplier batching bound matching this result surfaced. The own repository full tree gate at immutable main 8bebfd7196070d7988cf5e5c4f462fa69ff9f726 was clear of MixedExponentWeyl/OddComponentSchmidtNumber/Hybrid-Weyl-PPT exact aliases. No new purely even or unrestricted PPT assertion. The residual Schmidt-number theorem does not rely on the general imported Liu–Qiao result; the final EB postcomposition length uses that recent theorem as explicitly stated.
