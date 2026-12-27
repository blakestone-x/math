# Fixed infinite-chain counterexample to unrestricted finite-correlation entanglement-ergodic equilibration

Independently internally audited companion. Strengthens parent `Wilming-Goihl-Roth-Eisert-EntanglementErgodicity-FiniteCorrelation-Conjecture-WeakVolumeLaw-Nonresonant-DepthOne-BellPair-Counterexample-Exact-LocalVariance-Review-20261228.md` by removing volume-dependent local perturbations and scalar rescaling. Now all even finite chains are actual restrictions, modulo ground-energy identity shift, of one fixed infinite finite-range bounded interaction. Onsite strengths nonvanishing; intersite couplings positive but summable and can be extremely small. No translation-invariant, uniform lower coupling, extensive energy variance or physical implementation claim. Source Wilming–Goihl–Roth–Eisert arXiv1802.02052v3 Definition1 and §F tentative broader finite-correlation conjecture, with established product-state and boundary-small-witness statements not contradicted. Parent contains exact source/prior scope. Here crucial additional prior is Yichen Huang arXiv2104.02053v1 Appendix B Lemma7 induction, Eqs48–59 (https://arxiv.org/pdf/2104.02053), whose small new onsite/coupling construction is explicitly reused and reconstructed; we extend to nonvanishing near-constant onsite strengths via polynomial parameter avoidance while controlling tensor error along a fixed infinite chain. Not a new generic nondegenerate-gap theorem.

## 1. Statement

There is a fixed infinite open half-chain finite-range spin-1/2 interaction, strictly local uniformly bounded, whose every sufficiently large even-length restriction after ground-energy zero shift H_N has simple spectrum and nondegenerate nonzero ordered energy differences; every eigenstate satisfies weak volume-law S2≥cN on the same alternating witness, with uniform c>0. Yet for each such N a pure initial state exactly product across adjacent pairs, hence correlations zero for support sets at graph distance>1 and depth≤2 from a sitewise product, has exact nonextremal mean energy density 1/4 and a fixed single-site Pauli observable has infinite-time fluctuation variance ≥1/16 uniformly. Thus full unrestricted entanglement-ergodic Definition1 and finite-correlation initial law plus nonresonance do not imply even vanishing local fluctuation, even within restrictions of one fixed nontranslation-invariant local interaction. Additional restricted witness hypothesis of source §F explicitly fails.

## 2. Prefix extension with gap and boundary distinctness

Let K_1=(1/4)Z_1. Inductively maintain:
(a) K_n has simple eigenvalues E_i and all unordered pair sums E_i+E_j (including i=j) different for different unordered pairs with repetition, equivalently nonzero ordered gaps nondegenerate plus simple spectrum.
(b) Boundary expectations z_i=⟨v_i,Z_n v_i⟩ in normalized energy eigenvectors all pairwise distinct.
Both hold for n=1. Proposed extension
 K_{n+1}=K_n⊗I+h_{n+1}X_{n+1}+J_n(2I+Z_n)Z_{n+1}.        (1)

### 2.1 Existence somewhere (Huang Lemma7's induction)

Fix any prefix satisfying (a),(b). Let h>0 sufficiently small compared to its minimum eigenvalue spacing and minimum unequal pair-sum difference. At J=0, unperturbed product eigenvectors v_i⊗|±>_X have energies E_i±h, all simple. Equality of two unordered pair sums at J=0 requires equal unordered prefix multisets and equal sums of ± signs, by choosing h small enough; then the only nontrivial possibilities swap opposite ± signs between distinct prefix indices i,j. First-order correction to each eigenvalue under J(2+Z_n)Z_{n+1} is zero. By ordinary finite-dimensional nondegenerate perturbation theory the second-order coefficient for E_{i,±} is
  ±(2+z_i)^2/(2h) + Σ_{j≠i}|⟨v_j,Z_n v_i⟩|²/(E_i−E_j±2h).
The sum is bounded in absolute value by C/Δ (Δ prefix min gap) because sum of squared matrix elements≤1. Thus each initially coincident swapped pair sum has second-order difference 
  [(2+z_i)^2−(2+z_j)^2]/h + O(1/Δ).
All numerators nonzero, since z_i distinct in [−1,1] and square function on 2+z strictly increasing there. Choose h further small to dominate the finite set of error bounds. Then every such degeneracy splits for all sufficiently small nonzero J, and all originally unequal sums stay unequal by continuity. Condition (a) persists.
Boundary Z_{n+1} expectation in perturbed eigenvector for v_i⊗|±>_X is
  ± J(2+z_i)/h + O(J²).
Indeed first-order perturbation mixes same prefix opposite X spin with coefficient J(2+z_i)/(±2h); other prefix terms do not contribute to boundary matrix element by orthogonality of prefix eigenvectors. At positive small J, distinct i give distinct same-sign coefficients, and opposite signs cannot agree (2+z_i>0). Thus condition (b) persists. This exactly reconstructs Huang's proof for a fixed prefix, with no need to assume the prefix parameters already small.

### 2.2 Move to an arbitrary near-constant onsite interval and tiny coupling

For fixed prefix let H(h,J) denote (1), entries polynomial in h,J. Define characteristic polynomial p(x)=det(xI−H), and q(x)=Tr[Z_{n+1} adj(xI−H)]. At any simple eigenvalue λ_i, spectral projector adj(λ_i I−H)/p'(λ_i) gives boundary expectation q(λ_i)/p'(λ_i). The squared products
 G=Π_{distinct unordered pairs with repetition} (λ_i+λ_j−λ_{i'}−λ_{j'})²,
 F=Π_{i<j} [q(λ_i)p'(λ_j)−q(λ_j)p'(λ_i)]²
(where G runs once over each pair of distinct unordered pairs) are symmetric polynomials in roots with coefficients polynomial in h,J. Fundamental theorem of symmetric polynomials expresses G,F as polynomials in h,J. If G≠0, simple spectrum and condition(a); then F≠0 equivalent to condition(b). Step2.1 shows GF nonzero at some (h,J), so polynomial GF not identically zero and has zero set no open interior. Thus good parameters dense in every nonempty open rectangle. This extends Huang's small-h existence to arbitrary chosen open onsite interval, and arbitrarily small J>0.

Fix δ=10^{−4}. At step n choose h_{n+1}∈(1/4,1/4+δ2^{−n}). Exclude finitely many h at which any unperturbed energies E_i±h coincide, choosing a closed subinterval with nonempty interior, all h in it having unperturbed min energy spacing≥d_n>0 by continuity. Choose positive J_n in a sufficiently small open interval so 3J_n≤δ2^{−n} and the elementary eigenvector perturbation estimate below ensures tensor-step error≤δ2^{−3n}. Density of good parameters ensures a point (h,J) in this rectangle satisfying (a),(b). Fix one such point forever and proceed inductively. No subsequent modification of earlier couplings or fields. Thus K_n restrictions of one infinite nearest-neighbor interaction, onsite h_j≥1/4 bounded above, Σ_{j≥2}(h_j−1/4)≤δ, and Σ_{n≥1}3J_n≤δ with J_n>0 all n. A rational pair choice exists if desired because good set open dense and rational dense; explicit efficient search not claimed.

### 2.3 Uniform prefix-to-tail eigenvector control

At a given n, unperturbed simple product spectrum across subinterval for h has gap≥d_n. Perturbation norm ≤3J_n; Weyl matches eigenvalues uniquely for sufficiently small J. Diagonal expansion of perturbed normalized eigenvector in unperturbed basis bounds its norm distance (phase-aligned) to matched vector by √2(3J_n)/(d_n−3J_n), as in parent construction. Chosen ≤ε_n=δ2^{−3n}. Therefore label eigenvectors by one bit at each step and choose phases so uniformly
 ||v_{z_1...z_{n+1}}^{(n+1)}−v_{z_1...z_n}^{(n)}⊗|z_{n+1}>_X||≤ε_n.   (2)
First basis |z_1>_Z exact. This matching is bijection since simple spectrum + Weyl separated reference neighborhoods. Iterating (2), tensoring by unit vectors preserves norm distance, and triangle gives for every m<N and every bitstring
 ||v_z^{(N)}−v_{z_{le m}}^{(m)}⊗_{j=m+1}^N |z_j>_X||
 ≤Σ_{n=m}^{N−1}ε_n≤(8/7)δ2^{−3m}.                         (3)
In particular all eigenvectors are uniformly within (δ/7) of full reference product |z_1>_Z⊗_{j≥2}|z_j>_X (ε sum from n1). Important: total error from entire prefix is small but not asserted to decay with N; the tail-refinement error decays exponentially in prefix length m. This is what will ensure volume-law purity, rather than incorrectly using a fixed norm error to infer extensive entropy.

## 3. Fixed finite-depth conjugation and all-eigenstate volume law

For each even N let W_N tensor product identity on first site and Hadamard on all j≥2 (maps X basis to Z computational). Let U_N tensor product disjoint Bell transforms CNOT(H⊗I) on adjacent pairs (1,2),(3,4),.... Set B_N=U_N W_N; these unitaries are restrictions of one fixed finite-depth circuit on the infinite half-chain for all even N. Define raw physical Hamiltonian ~H_N=B_N K_N B_N†. Conjugating each local term expands support to at most four consecutive sites; its norm unchanged. Terms crossing an even boundary remain crossing (nontrivial Pauli edge on separate pair blocks); thus finite even restrictions of the infinite conjugated interaction are exactly raw ~H_N. Each bounded-range term grouped by original site gives uniformly bounded norm, as original onsite and J terms uniformly bounded. Simple/nondegenerate spectra preserved by B_N.

Let A_N consist of one site from every adjacent pair, specifically odd indices. For each N even choose m=2⌊N/4⌋, even and ∼N/2. Formula (3) says physical eigenvector B_N v_z is within ε_tail≤(8/7)δ2^{−3m} of product of B_m v_{prefix}^{(m)} and Bell states on every tail pair (because B_N factors across even prefix boundary, W maps X eigenvectors to computational). Reduced state on A_N of this approximating vector is product of some prefix reduction and exactly maximally mixed one-qubit marginals for all (N−m)/2 tail Bell pairs. Purity≤2^{−(N−m)/2}. Reduction is trace-norm contractive and difference of purities≤4ε_tail for close pure vectors. Thus
 tr(ρ_{A_N}²)≤2^{−(N−m)/2}+4(8/7)δ2^{−3m},
 S2(ρ_A)≥(log2)N/5 for all sufficiently large even N.
Uniform across all energy eigenstates, same A_N. Constant g(e)=(log2)/5 fits Definition1 Lipschitz positive at every nonextremal density. No degenerating g. 

For clarity no hidden boundary-small witness exists, which is important for not contradicting source §F restricted theorem. For any sequence of subsets A with number of boundary edges b_N=o(N), let m be an even integer asymptotic to √(N(b_N+1)), so m→∞, m=o(N), b_N=o(m); for large N choose m<N. Prefix-tail approximation (3) has reduced purity on A at least 2^{−m−b_N} before error, because any prefix subsystem state has rank≤2^m and number of split tail Bell pairs≤b_N. Perturbation purity error ≤4(8/7)δ2^{-3m}=o(2^{-m-b_N}). Thus S2(A)≤(m+b_N)log2+o(1)=o(N). Surface/volume→0 implies b_N=o(N) and so cannot witness an extensive law here. This explicitly leaves stronger source stability intact.

## 4. Exact fixed energy density and initial state finite correlation

Let E_min(K_N) be ground energy and shift H_N=B_N(K_N−E_min(K_N)I)B_N†, with no scalar scaling. This is same fixed interaction modulo physically irrelevant per-volume identity; source convention ground energy zero. Identity may be distributed over sites, each term uniformly bounded because |E_min|/N=O(1). Let D_N=(1/4) Z_1+Σ_{j≥2}h_j X_j, so ||K_N−D_N||≤Σ3J≤δ. Its ground energy −Σ h_j=−N/4+O(δ); hence G_N=N/4+E_min(K_N) satisfies |G_N|≤2δ. Max shifted energy density tends1/2.

For even N, take preconjugation pure product η_N: first site |+> in Z basis superposition, equal |0>,|1> amplitudes real; second site X-basis state
 a|+>_X+i b|−>_X,
 a=√[(1+x_N)/2], b=√[(1−x_N)/2],
 with x_N chosen shortly; sites j≥3 fixed alternating +/− X eigenstates so signs balanced. Let R_N=Σ_{j≥3}h_j s_j (s_j=±1), then |R_N|≤δ. First site's Z mean0; second site's X mean x_N and Z mean0 (relative phase i); all remaining X eigenstates have Z mean0. As product state, every interaction term (2+Z_j)Z_{j+1} has mean0 because Z_{j+1} mean0. Therefore mean ⟨η,K_N η⟩=h_2 x_N+R_N. Choose x_N=(G_N−R_N)/h_2, |x_N|≤12δ<0.1. This is valid pure qubit state and makes mean shifted H_N energy density **exactly1/4**, strictly interior for large N. No rescaling and no approximated density limit.

Physical ψ_N=B_N η_N is exactly product across neighboring pairs, since W_N onsite and U_N pairwise; depth≤3 from sitewise product (equivalently absorb W into initial product, depth≤2). Any observables with support sets at graph distance>1 share no entangled pair, so connected covariance exactly zero independent of N. This is finite correlation length in strong support-set sense. State variation in N allowed by original conjecture; fixed interaction and fixed observable do not change. Energy variance bounded (two active bits and summable perturbation), no claim with extensive variance.

## 5. Persistent infinite-time local fluctuation

Physical observable A=B_N X_1 B_N†=Z_1 (W acts identity on site1; Bell H maps X to Z and CNOT preserves control Z). This is fixed single-site observable norm1. Among four reference product bitstrings supporting η_N before conjugation, select the two with second bit + in X basis and all fixed inactive bits, differing only in first Z bit. Each reference overlap has modulus a/√2≥√(0.9/4)>0.47. Actual corresponding eigenvectors of K_N are each uniformly δ/7-close to reference full product by (3) with m=1, so squared overlaps p_i,p_j≥1/5. Matrix element of X_1 between these two is within 2δ/7 of its reference value1, hence absolute value≥0.9. Nondegenerate ordered gaps imply exact finite-N infinite-time fluctuation
 Var_t(A)=Σ_{i≠j}p_i p_j |⟨v_i,X_1 v_j⟩|²
by finite Fourier averaging (see parent, limit time first then N). Matching ordered pair and reverse alone contribute at least
 2 (1/5)^2 (0.9)^2 =0.0648 > 1/16.
Uniform for all sufficiently large even N. Thus nonvanishing local fluctuation in source's exact infinite-time sense; no finite-time uniform claim, and tiny couplings do not defeat exact nonresonance since polynomial good choice at each fixed prefix. 

## Conclusion

This fixed interaction strengthens the prior N-dependent construction: no volume-by-volume retuning of Hamiltonian coefficients except irrelevant ground identity shift, no vanishing onsite fields, actual nonzero fixed nearest-neighbor couplings before finite-depth conjugation. Necessarily our chosen coupling strengths are summably small in space, and we do not assert a genuinely homogeneous or physically generic many-body system. The source broad finite-correlation hope under literal weak volume-law Definition1 needs additional substantive hypothesis even for shallow pair-product initial states and fixed infinite interactions. Boundary-small witness excluded by quantitative proof, source established theorem unaffected. All novelty/proof scope provisional pending independent audit.