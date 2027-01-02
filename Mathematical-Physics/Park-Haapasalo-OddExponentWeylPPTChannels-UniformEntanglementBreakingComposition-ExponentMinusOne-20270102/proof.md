# Uniform entanglement-breaking composition for PPT Weyl channels of arbitrary odd exponent

January 2, 2027. An exponent-uniform heterogeneous composition theorem for canonical odd-exponent Weyl covariance; no unrestricted PPT-power claim.

## Abstract

Let G be any nontrivial finite abelian group of odd exponent e, let H=ell²(G), and take the canonical Weyl covariance with labels in G × G-hat. Every composition of e−1 positive-partial-transpose (PPT) Weyl-covariant channels is entanglement breaking, even when all factors are different. The same assertion holds for nonnormalized PPT Weyl-covariant completely positive maps. This gives a bound by the group exponent rather than the local dimension, and in particular gives a dimension-independent bound for any fixed odd exponent. In the cyclic case G=Z_d with odd d the bound is d−1. For G=(Z_p)^n and any fixed odd prime p, it is p−1 independently of the number n of qudits. In particular arbitrary two PPT channels in the canonical multi-qutrit Weyl class compose to an entanglement-breaking channel in every local dimension 3^n. The proof transforms each PPT noise Fourier function into a characteristic function for a Weyl multiplier of twice the canonical strength, uses both conjugate multiplier signs, and groups e−1 factors into two blocks whose multipliers are the canonical sign and its inverse. The resulting noise distribution is exactly the Bell diagonal of a product density operator, hence separable after Weyl twirling. The restriction to common canonical odd-exponent Weyl covariance is essential to the proof. We do not assert an unrestricted bound for all PPT maps of a fixed local dimension, nor that e−1 is optimal outside the exponent-three class.

## 1. Prior scope and exact statement

Park [1], Theorem 1.1, established finiteness of the entanglement-breaking index for every PPT map. In the August 17 2026 version v2, Question 4.3 in Section 4 expressly asks whether for each d>=4 there exists a finite number n(d) such that every PPT map on M_d has its n(d)-th power entanglement breaking. The quantifier is uniform over maps at that fixed dimension, not just eventual entanglement breaking for one map at a time. Subsequent work has reported affirmative general dimension-dependent bounds: the actual Liu–Qiao manuscript [7], equation (indexbound), establishes the claimed uniform bound 2(d−1), including heterogeneous compositions; Turturean–Bao [8] independently report the same bound. Correia–Faisal [3], introduction, further report Henry's 2d−3 bound [9]. We therefore make no claim of a first dimension-dependent bound or that Park's older question is still unresolved. Park's Definition 5.2 also formulates EB-composability for heterogeneous tuples of mapping cones. The present paper gives an exponent-dependent bound within a concrete Weyl symmetry class, independent of local dimension for fixed exponent, including tensor-Weyl phase spaces of fixed odd exponent and unbounded local dimension. Uniformity across all PPT maps in all dimensions is neither asserted here nor true.

The old PPT-squared claim in full generality is false, as recent OpenAI Math Release [2] and subsequent work established. Correia and Faisal [3] exhibit arbitrary long non-EB PPT powers in increasing dimensions, hence no absolute uniform bound over unrestricted dimensions. The general key-breaking theorem for two PPT channels (recent [4]) is not an EB statement and does not imply the result below. Dimension two and dimension three have long-standing affirmative PPT-squared results, credited to Chen, Yang, Tang and to the Christandl–Müller-Hermes–Wolf work as explicitly summarized in Park [1], Section 5. Our exponent-three conclusion includes higher local dimensions 3^n in the canonical multi-qutrit Weyl class, not the unrestricted class in those dimensions.

The background of Weyl covariance and its characteristic-function methods is classical: see Watrous [5], Section 4.1, and Haapasalo [6], Sections 4–5, on covariant compatibility and finite Weyl phase spaces. We use a self-contained finite representation calculation; we do not claim a new general theory of Weyl positivity, a new finite Stone–von Neumann theorem, or a priority claim for the product-state Bell twirling criterion. Recent magic-simplex work gives the underlying Bell geometry, and the present proof is about repeated composition and exponent arithmetic, not a general separability algorithm.

**Theorem 1 (exponent-uniform heterogeneous composition).** Let G be a finite abelian group, written additively, of odd exponent e>=3. Set D=|G| and H=C^G. For j=1,...,e−1 let N_j:M_D→M_D be completely positive maps that are also completely copositive and are covariant under the canonical Weyl conjugations of G × G-hat. Then N_(e−1)∘...∘N_1 is entanglement breaking. In particular each such PPT channel has EB index at most e−1, and this bound is uniform over all maps in the class. If there are more than e−1 factors, all satisfying the same assumptions, the composition is likewise EB.

Corollaries:
(i) Every product of d−1 PPT cyclic Weyl channels in odd local dimension d is EB.
(ii) For the tensor-Weyl covariance of n identical odd-prime qudits (G=(Z_p)^n), every product of p−1 PPT channels is EB, independent of n. One need not assume that any of these channels is a tensor product of single-qudit channels: arbitrary correlations in their Weyl noise labels are permitted.
(iii) In particular any two PPT canonically tensor-Weyl-covariant channels of n qutrits are EB-composable. This is a restricted, unbounded-dimension PPT-squared theorem.

Here the exponent of G is the smallest positive e such that e g=0 for all g∈G. The exponent of its dual is the same, because its characters separate points. The trivial group corresponds to a one-dimensional algebra and is automatically EB; the stated nontrivial odd case has e>=3. No assertion about even exponent is included.

## 2. Weyl operators, noise, and Bell Fourier characters

For h∈G and χ∈G-hat, define unitaries on H by
    X_h|r> = |r+h>,       Z_χ|r> = χ(r)|r>.
Then
    Z_χ X_h = χ(h) X_h Z_χ.

Because the group has odd exponent, doubling is invertible; h/2 denotes the unique element whose double is h. The centered Weyl operator is
    D(h,χ) = χ(h/2) X_h Z_χ.                         (1)
This phase gives
    D(h,χ)^* = D(-h,χ^{-1}),
    D(h,χ)D(h',χ') =
       [χ(h'/2)/χ'(h/2)] D(h+h',χχ').                (2)
These follow directly by moving Z_χ past X_h'. All characteristic values and multiplier phases are e-th roots of unity.

For noise labels (a,β)∈G×G-hat let W_(a,β)=X_a Z_β (uncentered; scalar phases do not affect conjugation). The canonical Bell basis on H_R⊗H_B is
    |Omega_(a,β)> = D^{-1/2} sum_r β(r)|r>|r+a>
                   = (I⊗W_(a,β))|Omega_0>.          (3)
It is orthonormal by character orthogonality and is complete, having D² elements.

Use dual labels z=(α,l)∈G-hat×G, with product z z'=(αα',l+l') and inverse -z=(α^{-1},-l). We use the unnormalized finite Fourier transform of a probability array p on noise labels,
    f_p(z) = sum_(a,β) p(a,β) α(a) β(l).             (4)
There is no 1/D or 1/D² prefactor; f_p(0)=1.

Put
    V(z)=D(-l,α),
    κ(z,z')=α'(l/2)/α(l'/2).                         (5)
By (2),
    V(z)V(z')=κ(z,z') V(z z').
The complex conjugate representation bar V has the inverse multiplier κ^{-1} and all values of κ are e-th roots of unity. Also κ(-z,-z')=κ(z,z') by bilinearity.

A key relation is the exact operator identity
    sum_(a,β) α(a) β(l)
         |Omega_(a,β)><Omega_(a,β)|
       = bar V(z)⊗V(z).                             (6)
To verify it, conjugation by D(-l,α) of W_(a,β) gives α(a)β(l) W_(a,β), using the Weyl commutator. Since bar V⊗V fixes the maximally entangled vector |Omega_0>, its action on each Bell vector (3) multiplies that vector by precisely the character α(a)β(l). The Bell basis is complete, proving (6). In particular these characters are all distinct as functions of z.

A Weyl-covariant CP map has a Choi operator invariant under conjugation by bar V(z)⊗V(z) for every z, and conversely; this is the standard Choi covariance identity, or follows by applying the map on the second half of |Omega_0><Omega_0| and using the invariance of |Omega_0>. Equation (6) and distinctness of the characters force its Choi operator to be diagonal in the Bell basis. CP means the diagonal is nonnegative. The reference marginal of each Bell projector is I/D, so for a CPTP map the coefficients sum to one. Thus every Weyl-covariant channel is precisely a random Weyl channel
    N_p(A)=sum_(a,β) p(a,β) W_(a,β) A W_(a,β)^*.    (7)
For a nonzero CP Weyl-covariant map with no TP assumption, these nonnegative diagonal coefficients have a strictly positive sum. Dividing the map by that sum makes it a channel, and restores the normalization by scalar multiplication at the end. The zero map is EB already. PPT status and EB status are unaffected by multiplying by any positive scalar. This proves it suffices to treat channels in Theorem 1.

For random Weyl channels, composing multiplies the Weyl labels, up to scalar phases in W that disappear under conjugation. Thus their probability arrays convolve in the abelian label group, and their Fourier transforms multiply:
    f_(p*q)(z)=f_p(z) f_q(z).                         (8)
This works for arbitrary different channels and all label correlations.

We will also use the following exact sufficient criterion for Bell separability. If σ,ρ are density operators on H and an array q has
    f_q(z)=Tr[ρ bar V(z)] Tr[σ V(z)]                  (9)
for every z, then J_q is separable. Indeed let q'(a,β) be the diagonal of the product density operator ρ⊗σ in basis (3). By (6),
    f_(q')(z)=Tr[(ρ⊗σ)(bar V(z)⊗V(z))]
             =Tr[ρ bar V(z)]Tr[σ V(z)].
Finite Fourier inversion yields q=q'. Twirling ρ⊗σ by the local unitaries bar V(z)⊗V(z), averaging uniformly over z, deletes precisely all off-diagonal Bell matrix entries by the same distinctness of characters from (6). It preserves separability. The result is exactly J_q. Thus (9) gives a constructive measure-and-prepare (EB) characterization sufficient for our theorem. No generic arbitrary q is assumed to satisfy (9).

## 3. PPT is positivity for doubled multiplier

Let J_p denote the normalized Choi state of (7). Its transpose on the reference register preserves the sum s of the two computational coordinates. On the subspace with basis vectors |r>|s−r>, r∈G, its matrix block is D^{-1} P_s, where
    P_s(r,r') = sum_β p(s−r−r',β) β(r'−r).            (10)
For clarity, the untransposed Bell matrix term has row |u>|u+a>, column |v>|v+a> and coefficient β(u−v)/D. Reference transposition makes its row |v>|u+a> and column |u>|v+a>. Setting v=r, u=r', a=s−r−r' gives exactly (10). The block decomposition therefore accounts for all D² dimensions.

Since doubling is invertible, reindex r→r+s/2 and r'→r'+s/2. This identifies every P_s with P_0 by a permutation unitary; the phase β(r'−r) is unchanged. Also
    Tr P_0 = sum_r sum_β p(−2r,β) =1
by bijectivity of r↦−2r. Consequently J_p is PPT if and only if
    P=P_0 >=0,       Tr P=1.                         (11)
Thus a PPT noise distribution gives a genuine density operator on H, irrespective of the support or rank of p.

Now define a unitary projective representation on the Fourier label group by
    R_+(z)=D(l,α^{-2}).                               (12)
The notation α^{-2} is the pointwise negative square character. Its multiplier, by (2), is κ(z,z')²:
    α^{-2}(l'/2) / (α'^{-2}(l/2))
      = α'(l)/α(l') = κ(z,z')².                     (13)

**Lemma 1.** For every PPT Weyl channel (7), its Fourier function is exactly
    f_p(z)=Tr[P R_+(z)],                             (14)
and is also a characteristic function of a representation with multiplier κ^{-2}:
    f_p(z)=Tr[bar P R_-(z)],
    R_-(z)=overline{R_+(-z)}.                         (15)

Proof. Using (10) at s=0 and the definition of X_l Z_(α^{-2}),
    Tr[P X_l Z_(α^{-2})]
      = sum_r P(r,r+l) α(r)^{-2}
      = sum_(r,β) p(−2r−l,β) β(l) α(r)^{-2}.
Substitute a=−2r−l. Then α(r)^{-2}=α(a+l), and the last expression is α(l) f_p(z) by (4). The centered phase in R_+(z) is α^{-2}(l/2)=α(l)^{-1}, which cancels the extra factor exactly. This establishes (14).

Since p is real, f_p(-z)=overline{f_p(z)}. Taking complex conjugates of the trace formula at -z gives
    Tr[bar P overline{R_+(-z)}]=overline{f_p(-z)}=f_p(z).
The entrywise conjugate bar P of a Hermitian PSD density operator is itself a PSD density operator. Bilinearity of the multiplier implies κ(-z,-z')=κ(z,z'), so conjugation of the representation at inverted labels gives the multiplier overline{κ²}=κ^{-2}, not κ². This proves (15). QED.

The key feature is availability of both multiplier signs for the *same* real-probability Fourier function, with no change to p and no complex conjugation error in the final convolution.

## 4. Canonical multiplier representation reduction

**Lemma 2 (finite Heisenberg multiplicity).** Let K be a nonzero finite-dimensional complex Hilbert space and let S(z) be a unitary projective representation of the Fourier label group with multiplier exactly κ from (5), normalized by S(0)=I. Then S is unitarily equivalent to V(z)⊗I_L for a finite multiplicity Hilbert space L. If its multiplier is κ^{-1}, it is unitarily equivalent to bar V(z)⊗I_L. In particular an expectation Tr[τ S(z)] for any density τ on K equals Tr[σ V(z)] in the first case, or Tr[ρ bar V(z)] in the second, for some density on H.

Proof. This is the elementary finite form of the usual unique irreducible representation of the canonical Weyl commutation relations, with no field assumption on G. For multiplier κ define
    A(α)=S(α,0),     B(l)=S(1,l).
Each is an ordinary unitary representation of its finite abelian subgroup because κ is trivial on that subgroup. The multiplication rule gives
    A(α) B(l)=α(-l) B(l) A(α).                       (16)
Indeed the two products have κ values α(-l/2) and α(l/2), whose ratio is α(-l).

The commuting family A can be simultaneously diagonalized. Each joint eigenspace is indexed by a character of G-hat; finite Pontryagin duality says these characters are exactly α↦α(r) for r∈G. Call this eigenspace K_r. From (16), B(l) maps K_r unitarily onto K_(r−l). Because G acts transitively on itself by subtraction, all K_r are nonzero and have the same dimension whenever K is nonzero. More explicitly some K_r is nonzero from diagonalization, and applying B(r) gives K_0 nonzero and all the others. Let L=K_0. Define the unitary T:H⊗L→K by
    T(|r>⊗u)=B(-r)u.
These images are orthogonal different eigenspaces, cover K and preserve norms. On this coordinate system A(α) acts as Z_α⊗I and B(l) as X_{-l}⊗I, since B is an ordinary representation. Every S(α,l) is determined by A(α)B(l) and the scalar multiplier κ between (α,0) and (1,l). The same relation with the same multiplier holds for V(α,l) and its factors Z_α and X_{-l}. Hence
    T^* S(z) T = V(z)⊗I_L.
This proves the first assertion. For the inverse multiplier take entrywise conjugates of all S(z) relative to any fixed basis; this changes κ^{-1} to κ, so the first assertion gives the inverse-multiplier equivalence after conjugating back. Finally transport τ by T and take partial trace over L; the resulting operator on H is positive with trace one and has exactly the required expectation. QED.

This proof explicitly uses the full finite dual group of G, so it applies to arbitrary finite abelian G and not merely vector spaces over fields or cyclic prime dimensions. It also identifies the representation with the exact cocycle (not just one with the same commutator), which avoids any unresolved scalar rephasing of f.

## 5. Proof of the exponent-minus-one bound

Let e be odd, and m=(e−1)/2. Take any 2m PPT Weyl-covariant channels, normalized as in Section 2, with probability arrays p_1,...,p_(2m). For each p_i let P_i be the density in (11). Split the factors into two blocks of m channels.

On the first block use the inverse-doubled representation R_-(z) from (15) on each copy. The tensor product
    S_1(z)=R_-(z)⊗...⊗R_-(z)     (m factors)
has multiplier κ(z,z')^{-2m}=κ^{-(e−1)}=κ, because every value of κ is an e-th root of unity. Its expectation under the density bar P_1⊗...⊗bar P_m is exactly
    g_1(z)=product_(i=1)^m f_(p_i)(z).
By Lemma 2 there is a density σ on H with
    g_1(z)=Tr[σ V(z)].

On the second block use the doubled representation R_+(z) from (12) on each copy. The tensor product
    S_2(z)=R_+(z)⊗...⊗R_+(z)     (m factors)
has multiplier κ^{2m}=κ^{e−1}=κ^{-1}. Its expectation under the product density P_(m+1)⊗...⊗P_(2m) equals
    g_2(z)=product_(i=m+1)^(2m) f_(p_i)(z).
By the inverse-multiplier part of Lemma 2 there is a density ρ on H with
    g_2(z)=Tr[ρ bar V(z)].

The composite channel's probability array q is the convolution of the 2m arrays, so by (8),
    f_q(z)=g_1(z)g_2(z)=Tr[ρ bar V(z)]Tr[σ V(z)].
This is exactly (9), so J_q is the Weyl twirl of a product density operator and is separable. Therefore the composite channel is EB. Positive scalar multiples and zero maps were already handled in Section 2. EB maps remain EB upon either preceding or following with CP maps; this follows directly from the separability-preserving action of local CP maps on the Choi criterion or from their measure-and-prepare form. It gives the assertion for more than e−1 factors. The cyclic and tensor-Weyl corollaries follow by taking G of the indicated exponent. QED.

The construction yields an explicit separability decomposition: form the two tensor product density operators from the doubled-PPT blocks, build the unitary T of Lemma 2 by diagonalizing the modulation representation and propagating bases by translations, reduce to σ and ρ by a partial trace, and average their tensor product over the D² local Weyl unitaries. This is a finite constructive proof; no asymptotic mixing estimate or interiority of the separable cone is required. The argument works exactly at rank-deficient PPT boundary points.

## 6. Interpretation and limitations

The key factor is the exponent, not the local dimension. For a cyclic odd-dimensional Weyl system one obtains index<=d−1, while for fixed prime p and arbitrary number n of p-level systems with full tensor-Weyl covariance one obtains index<=p−1 independent of p^n. These are genuinely heterogeneous products: the Weyl noise may be correlated across all n internal subsystems within each factor and may differ across factors. One common canonical phase-space basis is required; no assertion is made for arbitrary intervening basis changes that destroy this common covariance.

The argument uses the invertibility of doubling in (10)–(14) and the congruences ±2m=±(e−1) mod e. In even exponent neither step gives the same proof, and we do not conclude a bound there. Even with odd exponent, this proof does not establish that two factors always suffice when e>3. Park's older fixed-dimension Question 4.3 has subsequent claimed general answers as credited in Section 1; the present theorem instead gives the stronger fixed-exponent uniformity for the stated symmetry class. It is not a claim about PPT channels with arbitrary Choi matrices in dimension 3^n or any other dimension.

The known qutrit PPT-squared theorem holds without Weyl symmetry on M_3; our e=3 specialization recovers only its Weyl-symmetric restriction at n=1. The significance of that specialization here is extension to arbitrarily many qutrit internal systems, still with full tensor-Weyl covariance. Moreover the exponent-three bound is sharp in every dimension 3^n. Indeed take the strictly PPT but non-EB rank-five qutrit Weyl channel of the exact cross-support theorem [10], tensor it with n−1 qutrit uniform-line dephasing channels (for n=1 take just the first channel). The product is PPT and belongs to the common tensor-Weyl class. It is not EB, since separability of its Choi tensor product would imply separability of the first Choi marginal, contrary to [10]. Theorem 1 gives its index at most two, so its index is exactly two. This sharpness does not assert that the exponent-minus-one bound is optimal for any exponent >3.

For comparison, one could obtain dimension-dependent uniform mixing estimates in the odd-prime cyclic case by controlling Fourier marginals near affine-line distributions, but such estimates are unnecessary for Theorem 1 and would be weaker than the exact exponent bound. The representation argument bypasses any need to prove convergence rates or to assume strict positivity.

## References

[1] S.-J. Park, Every PPT channel has finite entanglement breaking index, arXiv:2608.13551v2, August 17 2026, https://arxiv.org/html/2608.13551v2. Actual Question 4.3 and Definition 5.2; exact uniform-index question and heterogeneous composition terminology, plus discussion of established dimension-three cases.
[2] OpenAI Math Release (September 27 2026), Entanglement with zero distillable secret key in local dimension ten, Theorems 1.2–1.3 (counterexamples to unrestricted PPT-squared). See the AIM problem 206 source comparison, https://github.com/MColbrook/AIM/blob/main/problems/206-ppt-squared.md. Not a first unrestricted counterexample claim.
[3] Correia and Faisal, Disproving the PPT^k Conjecture for Every k: No Fixed Power Breaks Entanglement for All PPT Channels, arXiv:2612.27195v1 (December 16 2026), https://arxiv.org/abs/2612.27195. Increasing-dimension heterogeneous distinctions; not a counterexample to fixed odd-exponent Weyl result.
[4] S. Das, S. Bäuml, K. Horodecki, The composition of any two PPT channels is key breaking, arXiv:2612.02372v1, https://arxiv.org/abs/2612.02372, December 2026. Key-breaking theorem is explicitly different from EB.
[5] J. Watrous, The Theory of Quantum Information (2018), Section 4.1, Weyl-covariant maps; https://cs.uwaterloo.ca/~watrous/TQI/TQI.double.pdf.
[6] E. Haapasalo, Compatibility of covariant quantum channels with emphasis on Weyl symmetry, arXiv:1901.06113v1, Sections 4–5, https://arxiv.org/html/1901.06113v1. Finite Weyl covariance/positive-kernel methodology. No novelty claim for underlying finite Weyl representation identities.

[7] A.-X. Liu and C.-F. Qiao, A Qubit Forbids Entanglement Swapping between PPT Links (2026), actual manuscript equation (indexbound), https://github.com/GLiuax/ppt-composition-conjecture/blob/main/A%20Qubit%20Forbids%20Entanglement%20Swapping%20between%20PPT%20Links.tex (current version, earlier snapshot September 19 2026). Their general bound 2(d−1) uses Schmidt-number reduction and is not an exponent bound.
[8] D. Turturean and N. Bao, Entanglement Breaking after 2(d−1) PPT Maps (2026), https://github.com/physical-superintelligence/oqp-batch-2026 (result ppt-composition-bound).
[9] K. Henry, Uniform 2d−3 entanglement-breaking bounds for PPT compositions, Riccati spectral factorization, exact grid-state and bent-Bell PPT² certificates, and structural obstructions (2026), DOI https://doi.org/10.5281/zenodo.24917014. This bound is reported in the actual Correia–Faisal [3] introduction; not imported as a theorem here.
[10] Coordinate-cross Weyl channels: exact all-dimensional PPT, antidegradability and separability classification; minimum-rank qutrit structure and a PPT SWITCH with zero private capacity, January 2 2027, immutable repository proof https://github.com/blakestone-x/math/blob/fb13df05fef8f48f79c2be5d0bc9270ed4f34416/Mathematical-Physics/Haapasalo-Eriksson-QutritWeylCross-ExactAntidegradabilityClassification-PPTNonAntidegradable-SWITCHPrivateZero-20270102/proof.md, Theorems 2 and 4. Used only for the sharpness example.
[11] R. Fulsche and N. Galke, Quantum Harmonic Analysis on Locally Compact Abelian Groups, Journal of Fourier Analysis and Applications 31, article 13 (2025), https://doi.org/10.1007/s00041-024-10140-9, Sections 2, 6 and especially Theorem 6.29 (operator Bochner theorem for twisted positive definite functions). This is direct methodological antecedent for Heisenberg multipliers and Weyl characteristic functions, not an assertion of novelty for those tools. The proof above is finite and self-contained.

## Appendix A. Two explicit equivalent coordinate verifications

The multiplier proof above admits two short checks that avoid relying on any external representation theorem.

First, the doubled-multiplier characteristic can also be read directly from the full normalized PPT Choi state, without reducing its size to the block P. Equation (6) gives f_p(z)=Tr[J_p (bar V(z)⊗V(z))]. Partial transposition is self-adjoint for the trace pairing, so
    f_p(z)=Tr[J_p^{Γ_R} (V(z)^*⊗V(z))].
By (1)–(2), V(z)^*=V(-z), whose multiplier is κ(-z,-z')=κ(z,z'). Thus V(z)^*⊗V(z) is a projective representation of multiplier κ² (the map z↦V(z)^* is a representation with this original multiplier on the inverted labels, not an assertion about adjoints of arbitrary nonabelian representations). The density J_p^{Γ_R} is positive and normalized by PPT. The inverse-conjugate argument of Lemma 1 gives multiplier κ^{-2} again. This verifies the crucial doubling independently of the smaller block formula (10)–(14). In particular both proofs give the same Fourier function exactly, with no new scalar phases.

Second, for the particular m=(e−1)/2 tensor products from Section 5, the multiplicity reductions of Lemma 2 can be implemented by simple coordinate permutations, with explicit reduced states. On m copies of H, write r_1,...,r_m for the computational coordinates. For S_2=R_+^{⊗m} use
    t=2 sum_i r_i,     u_i=r_i−r_m (1<=i<m).
This is a bijection, since 2m≡−1 mod e. Concretely r_m=−t+2 sum_{i<m}u_i and r_i=u_i+r_m. The action of R_+(z)=D(l,α^{-2}) on one coordinate r is shift by +l with phase α(−2r−l). Thus on these m coordinates t shifts by 2m l=−l and all u_i remain fixed. The total phase is
    α(−2 sum_i r_i − m l)=α(−t+l/2),
since m=−1/2 as an endomorphism of G. This is precisely the action of bar V(z)=overline{D(−l,α)} on |t>, tensor identity on u. Therefore the density ρ in Section 5 can explicitly be formed by permuting P_(m+1)⊗...⊗P_(2m) in these coordinates and tracing out all u_i.

For S_1=R_-^{⊗m}, use t=−2 sum_i r_i and the same u_i. The inverse is r_m=t+2 sum_{i<m}u_i. Here R_-(z)=overline{D(−l,α^2)} shifts by −l with phase α(−2r+l). Again t shifts by 2m l=−l, u_i remain fixed, and the phase is α(t+m l)=α(t−l/2), precisely the action of V(z). Permuting bar P_1⊗...⊗bar P_m by this second coordinate permutation and tracing out u gives σ. This explicit construction proves the special representation reductions used by the main theorem directly for any finite abelian odd-exponent group.

The companion exact diagnostic Park-Haapasalo-OddExponentWeylPPTChannels-ExactDiagnostic.py (3,843 bytes) checks these coordinate shifts, inverses and phase equalities by integer modular arithmetic on seven cyclic and product groups: Z3, Z5, Z7, Z9, Z3×Z3, Z3×Z5, Z9×Z3. It also constructs the two reduced density matrices for heterogeneous rational inputs and verifies every Bell diagonal of their product against the full convolution, using exact rational arithmetic in the relevant cyclotomic ring, for Z3, Z5 and Z3×Z3 (respectively 9,25,81 exact equalities). In those tests each input p is a uniform mixture with a different point mass at weight 1/(2D+2). Its PPT block is positive because the associated phase-point matrix is a Hermitian unitary, while the uniform contribution is I/D and dominates that perturbation. The complete execution passed. The diagnostic illustrates the explicit certificate; the proof above covers all probability arrays, boundary points and finite odd-exponent groups.

## Final verification receipt

Prior and discovery independently reconstructed the complete original 21,459-byte proof and reported HARD; the director independently reconstructed the integrated 25,061-byte mathematical proof including Appendix A and likewise reported HARD. Prior independently reconstructed the Appendix A shortcut and coordinate permutation phases. The exact static diagnostic passed all seven modular group cases and the full 115 cyclotomic Bell-product identities. Direct current primary Park arXiv2608.13551v2 Question 4.3 and Definition 5.2, Liu–Qiao actual manuscript equation (indexbound), Correia–Faisal introduction, Das–Bäuml–Horodecki key-breaking theorem, Haapasalo finite covariance and Fulsche–Galke operator-Bochner theorem were checked. The former general fixed-dimension question is explicitly credited as having subsequent claimed general bounds, so no novelty is asserted for that achievement. Fresh live 07:14 UTC WRS 14,045 and AIRR 5,359 exact expanded Weyl/Pauli/PPT/group-exponent/heterogeneous-composition gate found no matching theorem; exact narrow current searches found only the above general and structurally adjacent prior. Own canonical repository gate at fb13df05fef8f48f79c2be5d0bc9270ed4f34416 found no matching Weyl PPT composition/exponent/index proof. Mathematical content is frozen; final changes concern current prior attribution, the pinned sharpness example, and this receipt. Exact novelty scope: arbitrary finite abelian odd exponent e; any heterogeneous product of e−1 canonical Weyl PPT maps is EB; in particular fixed odd prime exponent gives a uniform bound independent of n in dimension p^n, and it is sharp at exponent three.
