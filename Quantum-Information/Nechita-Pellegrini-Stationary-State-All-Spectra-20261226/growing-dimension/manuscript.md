# Simultaneous-dimension semicircle limit for the asymptotic induced ensemble

Companion to the fixed-system-dimensional stationary fluctuation theorem for Nechita–Pellegrini's asymptotic induced ensemble, arXiv:0902.2634 §4 and Collins–Nechita arXiv:1509.04689 Question 9.5. We treat a genuinely different growing-system regime, with uniformity over environment spectra, not a separate named-problem count. Independent internal mathematical audits passed; publication priority and external review remain provisional.

## 1. Statement

Let d,k→∞ in any deterministic joint sequence, B=diag(b) any deterministic k-dimensional density matrix, U Haar on U(dk), and
    
    Φ(X)=Tr_k U(X⊗B)U*, F=Φ(I_d/d)−I_d/d.

Put a=||B−I_k/k||_2 and s=a/√k; along indices with a>0 set

    Z_F=d F/s.

If b is uniform, F and the invariant-state displacement are identically zero, so we do not divide by s there. For any sequence with a>0, however small, the empirical eigenvalue distribution of Z_F converges in probability in 2-Wasserstein distance to the standard variance-one semicircle law. In fact every normalized trace moment converges in L² to the corresponding semicircle moment, without any relative dimension-rate assumptions. The result holds for all environment spectra including rank-one and arbitrarily near-uniform.

For the stationary state ρ of the same once-drawn channel (not fresh draws each iteration), put Z_Y=d(ρ−I_d/d)/s. If additionally

    d ||B||_2²/k → 0,                                          (1)

then its empirical eigenvalue distribution also converges in probability in 2-Wasserstein distance to the standard semicircle law. This includes k/d→∞ for arbitrary spectra, hence in particular the simpler regime k/d²→∞; for highly diffuse spectra the sufficient condition (1) is substantially weaker. Under (1) we also have in probability

    d(Trρ²−1/d)/s² → 1,
    (log d−S(ρ))/s² → 1/2.                                    (2)

We do not assert stationary convergence of every higher trace moment, operator-norm edge convergence, or arbitrary aspect ratios without (1). The source uniqueness theorem and existing Haar integration/concentration tools are credited.

## 2. Uniform mixed trace moments for the one-step matrix

Write D=(B−I_k/k)/a. Then D is Hermitian diagonal, TrD=0, TrD²=1. Thus |TrD^j|≤1 for each integer j≥2, by Schatten monotonicity or eigenvalues. Let C=(I_d/d)⊗D, so Tr C^j=d^(1−j)TrD^j, in particular Tr C=0. We have

    Z_F=d√k Tr_k( U C U*).

For any fixed total degree m and any permutation γ of {1,...,m} with r cycles, write L_γ(Z)=∏_{cycles c of γ} [Tr(Z^{|c|})/d]. Standard unitary Weingarten integration yields the exact identity
    
    E L_γ(Z_F)
      = d^(m−r) k^(m/2) ∑_{σ,τ∈S_m}
        d^(#(γσ)) k^(#σ) Tr_τ(C) Wg_(dk)(σ^-1τ),             (3)

where Tr_τ(C)=∏_{cycles c of τ}Tr(C^{|c|}). To verify the powers directly, expand the traces with output indices (i_l,e_l),(i_{γ(l)},e_l). Each is an entry of U C U*. The column indices are summed against diagonal eigenvalues of C. Haar integration over the m factors U and m conjugates identifies first indices by σ, so i_l=i_{γσ(l)} and e_l=e_{σ(l)}. This gives d^(#γσ) k^(#σ). The column-index identifications by τ give the displayed trace product. The prefactor from normalizations and scaling is d^(m−r) k^(m/2). The unitary coefficient is the standard inverse permutation Gram matrix entry. Replacing both permutation conventions by inverses has the same sum, and the subsequent leading geodesic pairing argument is unchanged.

For fixed m and any sufficiently large N, the uniform bounds Wg_N(π)=O_m(N^(-m−|π|)) and Wg_N(id)∼N^-m hold, where |π|=m−#π. See Collins–Śniady arXiv:math-ph/0402073 and the proof via normalized inverse Gram matrix in the companion fixed-d theorem. The constants depend only on m, not on d,k or D. Terms with a singleton cycle of τ vanish. Others obey
    
    Tr_τ(C) = d^(#τ−m) ∏_{cycles c of τ} Tr(D^{|c|}),

with bounded last product, and #τ≤m/2. Thus the term of (3) has absolute value bounded by a constant times d^A k^B with

    A=#(γσ)+#τ−m−r−|σ^-1τ|,
    B=#σ−m/2−|σ^-1τ|.

Both exponents are nonpositive. Indeed the transposition metric triangle inequality gives
#(γσ)+#σ≤m+r and |#σ−#τ|≤|σ^-1τ|. Thus

    A≤#τ−#σ−|σ^-1τ|≤0,
    B≤#τ−m/2≤0.

Because d and k both diverge, only terms with A=B=0 can survive. Equality in both bounds first forces #τ=m/2 (and m even) and

    #σ−#τ=|σ^-1τ|, #τ−#σ=|σ^-1τ|,

so σ=τ, a fixed-point-free involution pairing the m indices. It also forces #(γσ)+#σ=m+r. Equivalently σ lies on a transposition geodesic between the identity and γ^-1. By the usual geodesic/noncrossing-partition characterization in S_m (Nica–Speicher; also Collins–Nechita survey Lemma 3.7), this means the pairs lie within individual cycles of γ and form a noncrossing matching in the cyclic order of each cycle. One can see this by the minimal-transposition splitting characterization: along a shortest factorization of γ^-1 no transposition joins different target cycles, since such a join would later need a split and increase length; inside each cycle, equality corresponds exactly to cyclic noncrossing blocks. The cited lemma gives the full equivalence, including reverse sufficiency.

For every such pairing, the remaining product of D moments equals (TrD²)^(m/2)=1, and the leading inverse Gram coefficient tends to 1 after multiplying by N^m. Therefore the limit of (3) is the product of Catalan numbers C_(ℓ/2) over cycles of length ℓ, with value zero if any cycle has odd length. This proves simultaneously the limit of a single normalized trace moment (γ has one cycle) and its square (γ has two cycles of the same specified length). The result is uniform in D, since all nonleading terms have powers bounded as above and |TrD^j|≤1, and there are only finitely many permutations at any fixed m.

The limit values are the moments of the variance-one semicircle, density (2π)^−1√(4−x²) on [-2,2]. Since trace moments of Hermitian matrices are real, equality of second moment limits to squares of means gives L² convergence for each fixed moment. To infer convergence of measures, from every subsequence choose a further subsequence along which all positive integer normalized trace moments converge almost surely simultaneously (diagonal extraction from convergence in probability). The deterministic method of moments for the compactly supported, moment-determinate semicircle law implies weak convergence there; second moments also converge, hence 2-Wasserstein convergence. This subsequence characterization proves convergence in probability in Wasserstein-2 in the original sequence.

## 3. Small traceless channel in growing dimension

Let H_0 be the real Hilbert space of traceless Hermitian d×d matrices with Hilbert–Schmidt norm, dimension q=d²−1, and T=Φ|H_0. Since Φ is trace preserving, T maps this space to itself.

An elementary estimate suffices for k/d²→∞: in any orthonormal real H_0 basis E_i, the Haar second moment gives exactly

    E |Tr(E_i Φ(E_j))|² = k ||B||_2² / (d² k²−1).

This follows directly from the m=2 Weingarten formula (or Schur orthogonality on traceless matrices) because both E_i⊗I_k and E_j⊗B are traceless. Summing q² entries gives E||T||_(HS-superoperator)²=O(d²||B||_2²/k), so ||T||_(2→2) tends to zero in probability whenever that quantity tends to zero.

We sharpen this to (1) using established concentration of Haar measure: for an L-Lipschitz real function f on U(N) with the Hilbert–Schmidt distance, P(|f−Ef|>u)≤2 exp(−c N u²/L²) with universal c>0. See E. S. Meckes, *The Random Matrix Theory of the Classical Compact Groups* (Cambridge 2019), Theorem 5.17, or her lecture notes *Concentration of Measure and the Compact Classical Matrix Groups*. One may apply the version for SU(N) alone as our functions are invariant under a global phase of U; the Haar pushforward of a uniform phase times Haar SU(N) is Haar U(N).

For any unit A,X∈H_0, put f_(A,X)(U)=Tr[(A⊗I_k)U(X⊗B)U*]. It is real, has zero mean by Haar twirling, and is Lipschitz with constant at most 2||B||_2. Indeed expand the difference of the two conjugates into (U−V)C U*+V C(U*−V*) with C=X⊗B, apply Hilbert–Schmidt Cauchy–Schwarz by cyclicity to put (U−V) as one factor, and bound the other factor by ||A⊗I||_op ||C||_2≤||B||_2. There are 1/4-nets N_A,N_X of the real unit sphere of H_0 of sizes ≤9^q each, by the usual Euclidean packing argument. For a bilinear form with operator norm ||T||, approximating arbitrary unit A,X by net points incurs total difference ≤(1/4+1/4)||T|| (replace one argument at a time). Therefore

    ||T||_(2→2) ≤ 2 max_(A∈N_A,X∈N_X)|f_(A,X)(U)|,

and Haar concentration plus union bound gives

    P(||T||_(2→2)>u) ≤ 2 exp(2q log 9 − c' d k u²/||B||_2²)

for a universal c'>0 (and all u>0; trivial bound by 1 permitted). Taking u a sufficiently large fixed constant times ||B||_2 √(d/k) gives an exponentially small bound in d², proving ||T||_(2→2)=O_P(||B||_2 √(d/k)). Thus T tends to zero in probability under (1). No gap or independence between T and F presumed.

## 4. Stationary transfer and scalar limits

For d,k≥2, the stationary state in the asymptotic induced ensemble exists uniquely almost surely by source Nechita–Pellegrini Theorem 4.4 (arXiv:0902.2634). Source proof chooses a nonzero b_j and two distinct environment Kraus blocks, allowing zero entries of b. On the high-probability event ||T||_(2→2)≤1/2, uniqueness and existence also follow from the contraction equation on Hermitian density differences in Hilbert–Schmidt norm. Indeed the CPTP channel preserves the compact complete state space, and the differences contract. Write Y=ρ−I/d; then Y=F+TY and
    
    ||Y−F||_2 ≤2||T||_(2→2)||F||_2.

By §2, (1/d)Tr Z_F²→1 in probability, equivalently √d ||F||_2/s→1. Hence

    (1/√d)||Z_Y−Z_F||_2
       = √d ||Y−F||_2/s ≤2||T||_(2→2) √d ||F||_2/s → 0

in probability under (1) (no assertion is needed on the vanishing-probability complement of the contraction event). By the Hoffman–Wielandt inequality the Wasserstein-2 distance between the empirical eigenvalue measures of Z_Y and Z_F is at most the left side, proving the claimed stationary semicircle limit with second moments. The exact purity identity then gives

    d(Trρ²−1/d)/s² = d||Y||_2²/s² = (1/d)Tr Z_Y² → 1.

To control entropy, we need all eigenvalue displacements small compared with 1/d. The preceding second moment estimate gives d||Y||_op≤d||Y||_2=O_P(s√d), and s√d≤||B||_2 √(d/k)→0 by (1). Therefore on an event with probability approaching one all eigenvalues of ρ are of the form (1+x_j)/d with |x_j|≤1/2 and max_j|x_j|→0 in probability; Σ x_j=0. Then

    log d−S(ρ)=d^-1 Σ_j(1+x_j)log(1+x_j)
               = (1/(2d))Σ x_j² + O(max_j|x_j|⋅d^-1 Σ x_j²).

The coefficient in O is absolute by Taylor on [-1/2,1/2]. Since x_j=d(λ_j−1/d), divide by s² and use the purity result. This proves entropy limit 1/2 in probability. We do not infer expectations here, because fixed-d inverse moment constants in the companion are not uniform in d.

## 5. Prior scope

Source model and broad statistics question are unchanged. Earlier ordinary induced-state asymptotics, partial trace concentration for unitarily invariant matrices and random channel expansion estimates are important adjacent results; the proof uses fixed-degree Weingarten calculus and standard Haar concentration, not novel methods in themselves. In particular searches retrieved Pawela's thesis on first-order concentration of normalized partial traces around their scalar means under norm and dimension-ratio hypotheses, and literature on scalar partial traces of random matrices, which do not give the centered empirical semicircle in §2 for arbitrary varying B, or the stationary transfer theorem proved here. Conventional title and source-ID searches on 26 Dec 2026 found original source, random repeated interactions and random quantum channel literature, but no exact stationary theorem of this scope. Specialist archives not checked, comprehensive priority and external peer review not claimed. The main source broad finite-dimensional statistics question is not fully resolved.

References:
- I. Nechita and C. Pellegrini, Random repeated quantum interactions and random invariant states, arXiv:0902.2634, §4 and Thm 4.4.
- B. Collins and I. Nechita, Random matrix techniques in quantum information theory, arXiv:1509.04689 §3.2, Lemma 3.7, Q9.5.
- B. Collins, P. Śniady, Integration with respect to the Haar measure on unitary, orthogonal and symplectic group, CMP 264 (2006), arXiv:math-ph/0402073.
- E. S. Meckes, The Random Matrix Theory of the Classical Compact Groups, Cambridge 2019, Thm 5.17; https://case.edu/artsci/math/esmeckes/Haar_book.pdf .
- A. Nica and R. Speicher, Lectures on the Combinatorics of Free Probability, Cambridge 2006.