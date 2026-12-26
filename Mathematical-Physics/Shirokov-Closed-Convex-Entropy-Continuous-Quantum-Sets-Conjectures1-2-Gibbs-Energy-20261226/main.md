# Entropy-continuous closed convex quantum sets admit a universal Gibbs energy bound: Shirokov Conjectures 1 and 2

**Review status:** Independent internal mathematical audits passed. Original frozen source SHA256 `cee4760778ed20b6c90ca5153ab1bb8c54cc1d04d2fffb2e9d0a2d67472fa36e`. No external peer review or settled priority.

Internally audited mathematical proof, 26 December 2026. Primary M. E. Shirokov, On a conjectured property of the von Neumann entropy valid in the commutative case, arXiv:1201.1093v1 (2012), §3 pp4–5 Conjectures 1,2. The author previously established its commuting, finite convex-hull and finite-dimensional positive-map cases. We use two earlier results by the same author, explicitly credited, plus an adaptive block compression argument. Independent internal mathematical reviews passed; comprehensive priority unconfirmed.

## Theorem
Let H be a separable Hilbert space, and A a nonempty trace-norm closed convex set of density operators on H on which the von Neumann entropy S(ρ)=−Tr ρ logρ is finite and continuous. Then there exists a positive self-adjoint Hamiltonian G on H satisfying
  Tr exp(−cG)<∞ for every c>0, and sup_{ρ∈A} Tr Gρ<∞.
In fact G can be chosen so that ρ↦Tr Gρ is continuous on A. Consequently there is a faithful density operator σ on H such that D(ρ||σ) is continuous and bounded on A. Thus both precise source conjectures hold, and the full converse to the classical Gibbs energy sufficient condition is valid. No effective bounds on the rank of energy truncations are claimed.

We work in an infinite-dimensional H; finite-dimensional case G=0 is immediate. All traces of unbounded nonnegative energies mean monotone spectral truncation. Distinguish S of normalized states from e(B)=Tr η(B), η(x)=−x log x, for positive operators of trace≤1 (η(0)=0). The homogeneous extended entropy used by Shirokov is h(B)=e(B)−η(Tr B) for trace≤1. In particular 0≤h(B)≤e(B).

## 1. Exact prior tools

(i) Shirokov, Entropic characteristics of subsets of states, arXiv:quant-ph/0510073, Corollary5 (PDF p28): bounded entropy on a convex state set implies relative trace-norm compactness and inclusion in an energy ball with a Hamiltonian having finite Gibbs abscissa. For the present closed convex set with pointwise finite entropy, boundedness also follows directly: if S(ρ_j)≥2^j, then ρ=∑2^{-j}ρ_j is in A by closure (finite convex mixtures with a fixed remaining state), and concavity plus nonnegativity gives S(ρ)=∞. Hence A is compact by Cor5. Let M=max_A S<∞.

(ii) Shirokov, The output entropy of quantum channels and operations, arXiv:1002.0230, Lemma2 (PDF pp11–12): for any convex subset B of positive trace≤1 trace-class operators with bounded homogeneous entropy h, there exists a positive T of trace≤1 such that sup_{b∈B} Tr b(−log T)<∞. Moreover T can be selected to commute with every unitary U preserving B under conjugation. This is precisely the symmetry clause of the cited lemma, from uniqueness of the optimal average state. We only use it for unitaries fixing each b individually. No compactness of B or continuity of its entropy is required. The restriction to trace≤1 will be ensured by deterministic scaling.

These are prior ingredients, not new assertions. The missing argument is to build a weighted compression of A preserving both bounded entropy and the growing weights needed for all inverse temperatures.

## 2. Uniform entropy of distant compressions tends to zero

Fix an arbitrary orthonormal basis and let P_n project onto its first n vectors and Q_n=I−P_n. Compactness gives sup_A ||ρ−P_nρP_n||_1→0: each trace-class operator is approximated by these compressions, the maps are trace-norm contractions, and one finite net suffices. In particular t_n(ρ)=Tr Q_nρ→0 uniformly.

We claim e(P_nρP_n)→S(ρ) uniformly on A. Extend its eigenvalue list by zero; write λ_i(B) for decreasing eigenvalues. By min-max, λ_i(P_nρP_n)≤λ_i(ρ)≤1/i. For i≥3 the function η is nonnegative and increasing on [0,1/i], so η(λ_i(P_nρP_n))≤η(λ_i(ρ)). The finite sums S_m(ρ)=∑_{i=1}^m η(λ_i(ρ)) are continuous on A by operator-norm Lipschitz continuity of individual eigenvalues (Weyl min-max), increase to S(ρ), and their tails tend uniformly to zero by Dini's theorem. On the finite first m indices the uniform compression norm convergence and uniform continuity of η on [0,1] give the corresponding uniform eigenvalue entropy convergence. This proves the claim without requiring monotonicity of the entire compressed entropy.

For any state ρ, the binary pinching P_nρP_n+Q_nρQ_n has entropy at most S(ρ)+h₂(t_n), where h₂(t)=η(t)+η(1−t). To see this, use the isometry Vψ=P_nψ⊗|0>+Q_nψ⊗|1>. Its joint state has entropy S(ρ); the extra qubit has diagonal state (1−t_n,t_n), since Tr P_nρQ_n=0. The Araki–Lieb inequality (or entropy subadditivity on a purification) bounds the entropy of the first marginal by S(ρ)+h₂(t_n). These quantities are finite by the same inequality. Since the two blocks are orthogonal, this yields exactly
  0≤e(Q_nρQ_n)≤S(ρ)−e(P_nρP_n)+h₂(t_n(ρ)).
Thus both sup_A e(Q_nρQ_n) and sup_A Tr Q_nρ tend to zero.

For any finite-rank projection R≤Q_n, once the common tail trace is uniformly≤1/e, min-max compression and monotonicity of η on [0,1/e] give
  e(RρR)≤e(Q_nρQ_n), Tr Rρ≤Tr Q_nρ.
This is the essential uniform block bound. It holds regardless of noncommutativity of the original states; the blocks themselves need not be scalars or share an eigenbasis.

## 3. Weighted block diagonal compression and bounded entropy

Choose increasing integers n_j→∞, j≥1, with n_j≥n_{j−1}+1, so that for every j≥1
  sup_A Tr Q_{n_j}ρ ≤ 2^{−(j+2)}/(j+1)^2,
  sup_A e(Q_{n_j}ρQ_{n_j}) ≤ 2^{−(j+2)}/(j+1)^2.
Put R_1=P_{n_1} and R_j=P_{n_j}−P_{n_{j−1}} for j≥2. These are mutually orthogonal nonzero finite-rank projections with sum I. Then for every j≥2,
  sup_A [Tr R_jρ], sup_A [e(R_jρR_j)] ≤2^{−(j+1)}/j².
The trace and entropy of R_1ρR_1 are uniformly bounded (trace≤1; dimension n_1 finite).

Define the block-diagonal positive operator
  B(ρ)= ⊕_{j≥1} j R_jρR_j.
The series converges in trace class uniformly on A, since for j≥2 the weighted trace is bounded by 2^{−(j+1)}/j. Its trace is bounded by 1+∑_{j≥2}2^{−(j+1)}/j<2. Let b(ρ)=B(ρ)/2, so Tr b≤1. The image Bset={b(ρ):ρ∈A} is convex by linearity, even compact by uniform convergence of finite continuous sums (not needed for the prior lemma).

For each j≥2 and every eigenvalue x of R_jρR_j, (j/2)x≤1, and
  η((j/2)x)=(j/2)η(x)−(j/2)x log(j/2)≤(j/2)η(x).
For j=1 the analogous identity gives bounded e(R_1ρR_1/2) since the original finite rank block is bounded. Therefore
  e(b(ρ)) = ∑_{j≥1} e((j/2)R_jρR_j) ≤ C_1+∑_{j≥2}(j/2)2^{−(j+1)}/j² <∞
uniformly. Equality is the spectral decomposition of a nonnegative trace≤1 block diagonal operator, with nonnegative summands. Hence homogeneous extended entropy h(b)≤e(b) is uniformly bounded.

## 4. Symmetric optimal average energy, kernel handling, and growing boost

Apply prior Lemma2 to Bset. Since each block phase flip U_j=I−2R_j fixes all b(ρ), the selected positive trace-class operator T commutes with every R_j. Thus T=⊕T_j where T_j=R_jTR_j. It may have kernel. Finite cross energy implies ker T is orthogonal to the support of each b(ρ): in the eigenbasis of the compact T an atom of b on ker T would yield infinite expectation −logT. In each finite block, positivity of R_jρR_j therefore makes it vanish on ker T_j. For every eigenvector of T_j of positive eigenvalue, keep that eigenvalue divided by 2. On a countable orthonormal basis of the kernel assign strictly positive numbers with sum≤1/2 (e.g. 2^{−i−1} for i≥1). This defines a faithful block-diagonal positive compact trace-class T' of trace≤1. It remains a contraction, and
  sup_ρ Tr b(ρ)(−log T') ≤ sup_ρ Tr b(ρ)(−log T) + (log 2) sup_ρ Tr b(ρ) <∞.
Indeed all kernel terms of b vanish, and on its supported eigenvectors the logarithm only increases by log2. Let K=−log T'≥0 and K_j its bounded finite-dimensional block restrictions. Then Tr exp(−K)=Tr T'≤1 and
  sup_ρ ∑_j (j/2) Tr K_j R_jρR_j = C <∞.
Define
  G=⊕_{j≥1} sqrt(j) K_j.
Each finite block is positive self-adjoint; the countable direct sum as a diagonal real nonnegative operator is positive self-adjoint on its standard square-summable graph domain, densely defined by finite block support. For every c>0, take J so c sqrt(j)≥1 for j≥J. The first J−1 blocks have finite rank and all remaining block traces satisfy Tr exp(−c sqrt(j)K_j)≤Tr exp(−K_j), so Tr exp(−cG)<∞. Meanwhile
  Tr Gρ = ∑ sqrt(j) Tr K_j R_jρR_j ≤2C,
and the sum from j≥J is at most 2C/sqrt(J), uniformly over A. Finite block energy sums are bounded linear trace functionals and continuous; therefore ρ↦Tr Gρ is continuous on A by uniform convergence. This proves Conj1 and its advertised stronger continuous energy assertion.

Set σ=e^(−G)/Z where Z=Tr e^(−G)∈(0,∞). This is a faithful trace-one density operator. The infinite-dimensional relative entropy formula is valid here because S(ρ)<∞ and Tr Gρ<∞ separately (both nonnegative quantities finite); equivalently evaluate via the spectral log operator:
  D(ρ||σ)=−S(ρ)+Tr Gρ+log Z.
All terms are finite and continuous on A, hence bounded by compactness. This proves Conj2 directly. Source Proposition1 and cited Proposition4 establish equivalence with existence of an orthonormal basis with continuous diagonal Shannon entropy; our G eigenbasis also gives that directly via its Gibbs energy upper bound and the known energy criterion. The converse entropy-continuity inclusion from Gibbs hypothesis all c is classical and credited, not re-proved.

## 5. Source scope and priority
Exact source arXiv:1201.1093 §3: Conj1 is inclusion of arbitrary closed convex entropy-continuous quantum-state set in an energy ball K_{H,h} for g(H)=0; Conj2 is existence of σ making relative entropy continuous and bounded. The title and both equivalent formulations are exact. Earlier Prop2 treats commuting sets, finite convex hull and finite-dimensional positive-map image only. Our weighted finite-block output combines the same author's classical weight argument and his earlier symmetry lemma into a general proof; the block-tail bound is the noncommutative bridge. Standard Araki–Lieb, eigenvalue min-max, Dini and entropy identities credited. Source IDs and author exact query in current GitHub default-branch result zero for 1201.1093, unrelated Shirokov references only. Conventional direct searches surfaced source and later continuity-bound works, including Shirokov 2410.02686 (optimal continuity inequality for prescribed energy), 2026 semicontinuity article DOI10.4213/sm10371e, but no matching converse. Prior source quant-ph/0510073 Cor5 and arXiv1002.0230 Lem2 checked directly; the latter includes exact required block-unitary symmetry. Further expert and prior gates needed; no claim first solution or accepted proof at this stage. 
