# Four binary inputs suffice: no finite-dimensional quantum correlation set is convex, with full local containment for d>=16

Dual independent cold mathematical audits passed; priority remains provisional. Prior-derived source resolution, not a new projection-sum or self-testing theorem.

## Source and precise claims

Donohue–Wolfe, "Identifying Nonconvexity in the Sets of Limited-Dimension Quantum Correlations", Phys. Rev. A 92 062120 (2015), DOI10.1103/PhysRevA.92.062120, https://arxiv.org/pdf/1506.01119v4, §IV printed p. 6, Conjecture 2: containment of the local polytope in the hybrid set with external shared-cardinality l and local dimension d should imply convexity. They explicitly leave open whether finite d can ever be convex in scenarios not covered by their Theorem 2, and abstract discusses scenarios that are nonconvex at all finite dimensions. Their §II Eq. (1),(5) defines finite local-dimensional quantum and hybrid correlations using density matrices and local POVMs. Their Appendix B (not Appendix A; earlier note's lettering was a typo) gives the upper bound v^m for local Carathéodory cardinality in two-party scenarios.

The assertions below in the original symmetric (2-4-2) scenario are:
1. Q_d is nonconvex for every integer d>=1, with an explicit rational midpoint witness at each d. Thus one fixed four-input binary-output Bell scenario is never convex at finite d, answering that source question affirmatively.
2. Its full local polytope is contained in Q_d for every d>=16. Therefore Conjecture 2 fails at l=1 for every d>=16, in the same fixed binary-output scenario.
3. More strongly, the hybrid sets H_{l,d}=external mixtures of at most l members of Q_d are nonconvex for every d>=1 and l in {1,2,3}. This gives quantum Carathéodory cardinality at least 4 for every d. In particular all those l fail the implication whenever d>=16.
4. Combined with the general exact shared-flag additivity in the earlier companion, any fixed finite external cardinality l fails at every finite local d in a fixed (2,4,2l+1) scenario. Full local containment holds there for d>=(2l+1)^4. This is not a claim of all l in the same binary-output scenario.

The proof uses an elementary four-projection reflection construction. Its ingredients and stronger representation/self-testing statements are known: Kruglyak–Rabanovich–Samoilenko (2002), Volčič (2024), Mančinska–Prakash–Schafhauser (2021). We make the attribution exact below. Neither nonclosure nor a new self-test is claimed.

## 1. Four projections of exact denominator d in dimension d

For each positive integer d define α_d=2−1/d. There exist four orthogonal projections P_1,...,P_4 (individually orthogonal projections, not mutually orthogonal) on C^d whose sum is α_d I_d. A self-contained reflection proof is as follows.

Given k projections R_i on H with sum β I, β>1, let H_i=range R_i and L=direct sum H_i. The map V:H→L, Vh=(R_i h)_i/sqrt(β), is an isometry since sum R_i=β I. Let K=L⊖VH and Π be the orthogonal projection to K. If J_i:H_i→L is the coordinate inclusion, T_i=Π J_i has T_i^*T_i=(1−1/β)I_{H_i}, since V^*J_i h=h/sqrt(β) for h in H_i. Therefore U_i=sqrt[β/(β−1)] T_i is an isometry into K; the projection Q_i=U_i U_i^* has rank dim H_i and sum_i Q_i=β/(β−1) I_K, by sum J_i J_i^*=I_L. Also dim K=(β−1)dim H. This holds for zero H_i and requires no nonzero-rank assumption on individual projections.

Start in dimension 1 with P_1=I and P_2=P_3=P_4=0, sum α_1=1. Given the desired tuple in dimension d, replace P_i by R_i=I−P_i: their sum is β=4−α_d=2+1/d. Apply reflection above. Then dim K=(β−1)d=d+1 and sum Q_i=β/(β−1)I=(2−1/(d+1))I. This constructs the tuple in dimension d+1. The rank recursion is r_i(d+1)=d−r_i(d), starting (1,0,0,0). All steps use finite linear-algebra operations. Moreover all resulting pair traces, and hence all behavior table entries, are rational. For distinct i,j, U_i^*U_j=(β/(β−1))J_i^*ΠJ_j=−(β/(β−1)) J_i^*VV^*J_j; explicitly J_i^*VV^*J_j=β^−1 R_i|_{H_j}, so U_i^*U_j=−(β−1)^−1 R_i|_{H_j}. Therefore Tr(Q_iQ_j)=||U_i^*U_j||_HS^2=(β−1)^−2 Tr(R_iR_j). On diagonal Tr(Q_i^2)=rank R_i is integer. Complementation before reflection gives Tr(R_iR_j)=d−rank P_i−rank P_j+Tr(P_iP_j). Starting from integer traces in dimension one and rational β=2+1/d, induction proves the assertion. In particular the midpoint of two input relabelings below has a fully rational probability table, not only rational midpoint weights.

Consequently, for odd d=2k+1 the rank vector is (k+1,k,k,k), and for even d=2k it is (k−1,k,k,k); each identity follows immediately by induction. For d=1 use k=0 in the odd case. The outlier differs by exactly one from every other coordinate.

Conversely the same ranks, up to permutation, are forced for any four projections on C^d with sum α_d I. For d=1 each is 0 or I and exactly one rank one. If d>=2 apply reflection directly with β=α_d>1. K has dimension (α_d−1)d=d−1; the reflected tuple Q_i has ranks r_i and sum α_d/(α_d−1)I=(2+1/(d−1))I. Complement each Q_i in K to obtain a four-projection tuple in dimension d−1 with sum (2−1/(d−1)) I, ranks r_i'=(d−1)−r_i. The induction hypothesis forces the asserted rank vector at d. Conversely the constructive recursion already produces all permutations by relabeling; no classification of irreducible representations is needed.

## 2. Synchronous table and forced operator sum

Let Φ_d=d^{-1/2} sum_{j=1}^d e_j tensor e_j. For each i the Alice effects are P_i and I−P_i; Bob uses transposes (in the same basis). Define the binary behavior S_d, with outcome 1 for the projection, by
S_d(1,1|i,j)=Tr(P_iP_j)/d
(and the remaining three outcomes by replacing projections with complements).
This is synchronous, meaning equal inputs give equal outputs almost surely. Its one-party marginals for outcome 1 are r_i/d. Direct matrix trace yields
sum_i S_{d,A}(1|i)=α_d
and
sum_{i,j} S_d(1,1|i,j)=α_d^2.

Define F_d as the subset of synchronous finite quantum correlations obeying the single affine equality
L_d(S)=sum_{i,j} S(1,1|i,j)−2α_d sum_i S_A(1|i)+α_d^2=0.
This subset includes S_d and all its simultaneous input permutations. It also includes their convex mixtures, as finite-quantum realizability is preserved by direct sums.

For any finite quantum realization of a synchronous S, convert to a pure state ψ on equal, full Schmidt supports of dimension r at most the smaller original local dimension. This is the established purification-compression argument (Sikora–Varvitsiotis–Wei, PRL 117 060401, arXiv1507.00213v3 p2), detailed in main flag companion. Let E_i,F_i be the two POVM effects for output 1. Synchrony gives
0 = S(1,0|i,i)+S(0,1|i,i)
= ||(E_i tensor I−I tensor F_i)ψ||^2 + <ψ,((E_i−E_i^2) tensor I + I tensor(F_i−F_i^2))ψ>.
The terms are nonnegative. Full reduced support now implies both effects are projections, and the matching vector relation E_i tensor I ψ = I tensor F_i ψ holds for each i. For a synchronous correlation, both single marginals agree at each common input; the nonsignalling property assures they are independent of the other input.

Set A=sum_i E_i. For every i,j,
<ψ,(E_iE_j tensor I)ψ>=<ψ,(E_i tensor F_j)ψ>=S(1,1|i,j).
Therefore ||((A−α_d I) tensor I)ψ||^2=L_d(S) >=0. If S is in F_d, equality and full Schmidt support force A=α_d I_r; similarly sum_i F_i=α_d I_r. In particular α_d r=sum_i rank E_i is an integer. Since α_d=(2d−1)/d is in lowest terms, d divides r. This implies S_d needs local dimension at least d; its explicit construction shows equality. The same moment mechanism appears in Mančinska–Prakash–Schafhauser and Gao–Ji–Liu (see priority).

## 3. Exact bounded-dimension synchronous marginal rigidity on this face

Suppose S belongs to F_d and Q_d. In the preceding realization r<=d and d|r, hence r=d. The projections E_i are irreducible as a family: any nonzero common invariant subspace W is automatically reducing (since E_i selfadjoint). Their restrictions to W are projections with sum α_d I_W and therefore d divides dim W, forcing W to be all C^d. Equivalently there is no nontrivial common reducing subspace.

The reduced density of Alice commutes with every E_i: in Schmidt bases write ψ with positive diagonal coefficient matrix M, so E_i M=M F_i^T. Taking adjoints also gives M E_i= F_i^T M, because F_i^T is Hermitian, and hence E_i M^2=M^2 E_i. The reduced density is M^2. Every spectral subspace of this positive matrix reduces all E_i. Irreducibility forces M^2 to be scalar, and trace normalization gives M^2=I_d/d.

Consequently all four marginals S_A(1|i) equal rank(E_i)/d. By §1, their vector is one of four possibilities, which are the permutations of
v_d=((k+1)/d,k/d,k/d,k/d) for odd d=2k+1,
or v_d=((k−1)/d,k/d,k/d,k/d) for even d=2k.
All four are attained by S_d with appropriate simultaneous input permutations. They form the vertices of a nondegenerate three-simplex in affine hyperplane sum of entries α_d; specifically each is a fixed constant vector plus ± e_i/d. Any convex combination of a proper subset cannot have the barycenter of all four.

No inference about higher dimensional realizations is made; in fact appropriately mixing these correlations can be realized in larger dimensions by block sums, consistent with the model.

## 4. All dimensions nonconvex in the binary scenario

Choose two distinct vertices above, e.g. the standard tuple's S_d and S_d' obtained by swapping inputs 1 and 2 at both labs. These belong to Q_d. Their midpoint T is synchronous and L_d(T)=0 by linearity. Yet its first marginal is the midpoint of adjacent multiples of 1/d: its numerator is k±1/2, not an integer. This violates the just-proved marginal rigidity if T were in Q_d. Thus T not in Q_d. All weights rational (1/2); no irrational coefficients or approximations required. This works even d=1, with two distinct deterministic behaviors.

For d>=16, all local behaviors of the (2,4,2) scenario can be realized with local dimension at most 16. To see this directly, express a local behavior as mixture of deterministic Alice responses (the 16 possible binary strings of length four) and Bob's arbitrary stochastic response conditional on that string, aggregating all underlying boxes with the same Alice string. Any classical-valid Alice stochastic response also can be replaced by independent deterministic-string sampling at fixed hidden variable, then aggregated; this is equivalent to convex hull of deterministic product boxes. Use a shared classical register of the 16 labels encoded as shared diagonal density operator, Alice's deterministic effects, and Bob's diagonal effects with conditional stochastic response values. The dimension 16 construction is precisely source Appendix B bound. Hence L∞ subset Q_d for all d>=16 although Q_d is never convex. Full Conjecture 2 disproof in one fixed four-input binary-output Bell scenario, and the paper's qualitative question of whether such a scenario exists has an affirmative answer.

## 5. Three finite hybrid cardinalities in same scenario

The source hybrid H_{l,d} consists of convex combinations of at most l boxes in Q_d. If a synchronous correlation T in F_d is such a combination, every positive-weight component must be synchronous, because each mismatch probability is nonnegative and their weighted sum vanishes. Section 2 gives L_d>=0 on every synchronous quantum correlation, so affinity and equality L_d(T)=0 force each component into F_d. Every such component in Q_d therefore has one of the four possible marginal vectors of §3. The equally weighted mixture of the four permuted S_d strategies lies in conv(Q_d) but cannot be an element of H_{l,d} for l<4, because its marginal vector is the simplex barycenter and necessarily uses all four vertices with weights 1/4. Thus H_{1,d}, H_{2,d}, H_{3,d} are nonconvex for every d≥1. For d>=16 each contains all local correlations. The source's quantum Carathéodory cardinality is at least four for every d in this fixed scenario. No upper bound/equality is asserted.

## 6. Every prescribed finite shared classical budget, all finite d

Use the exact shared-flag dimension additivity proved in main companion [paper.md](paper.md) (15193B). For l>=1 fixed, arrange l disjoint binary output blocks and one singleton star block on each side, four inputs. Each binary-flag embedding of S_d has exact dimension d, and the all-star deterministic behavior has dimension 1. Their equally weighted (l+1)-component perfectly shared flag mixture has minimum dimension exactly ld+1. Every H_{l,d} behavior can be implemented internally with dimension at most ld by direct sum of its at most l strategies. Thus the flag mixture is not in H_{l,d} despite lying in its convex hull. This holds for every d>=1. The full local polytope is already contained in Q_d whenever d>=(2l+1)^4: encode all (2l+1)^4 possible deterministic Alice response vectors as above. Here the scenario depends only on l, not d.

## 7. Exact priority and scope

- Four-projection scalar sum constructions/classification are established prior: S. A. Kruglyak, V. I. Rabanovich, Yu. S. Samoilenko, On Sums of Projections, Funktsional. Anal. i Prilozhen. 36 (2002), no. 3 pp20–35, DOI10.4213/faa201, official MathNet https://www.mathnet.ru/eng/faa201 ; English translation DOI10.1023/A:1020193804109. Their later exposition "When is a sum of projections equal to a scalar operator?", J Nonlinear Math Phys 11 Suppl1 (2004), pp92–103, DOI10.2991/jnmp.2004.11.s1.12, §2.2 linear and hyperbolic reflections, gives the two functors explicitly. Search index excerpts confirm construction; direct publisher PDF was inaccessible in this tool, mathematical proof above self-contained.
- Jurij Volčič, "Constant-sized self-tests for maximally entangled states and single projective measurements", Quantum 8, 1292 (2024), DOI10.22331/q-2024-03-21-1292, https://quantum-journal.org/papers/q-2024-03-21-1292/; author PDF https://jvolcic.neocities.org/const_sized_self_tests_23nov23.pdf, Remark 3.4 records rational traces and rank patterns; p17 Corollary 5.4 directly proves every maximally entangled dimension self-tested with four binary measurements per party, explicitly uses universal algebra of four projections summing to 2−1/d, with exactly four inequivalent irreducible representations (M_d(C) tensor C^4). This is substantially stronger than just existence of a table of exact dimension d. His earlier Mančinska–Prakash–Schafhauser arXiv2103.01729 gives odd-dimension robust constant-size self-tests, with alternative scalar 2−2/d. We emphatically do not claim new scalar sum, rank classification, or self-test results.
- Very recent primary Minbo Gao, Zhengfeng Ji, Chenghua Liu, "Quantum Behaviors Are Not Semialgebraic", arXiv:2609.18865v1 (Sep16 2026), https://arxiv.org/pdf/2609.18865. It proves nonsemialgebraicity of C_q, closure and commuting-operator models in precisely (2,4,2), via scalar sum α_m=2−2/m. Their Lemma S6 and Cor S14 additionally give exactly the moment-to-scalar implication, denominator lower bound and same proof for mixed/shared-randomness strategies. Their Cor S15 identifies the synchronous semialgebraicity threshold. Their theorem is about unrestricted-dimensional sets; neither Conjecture 2 nor bounded-dimension convexity is mentioned (direct PDF find "Donohue" no match, "convex" did not reveal such a result). The fixed-dimension nonconvexity argument above uses further reduced-state trace rigidity and two unequal marginal ranks. It follows from prior representation facts, with all those credited. There is no new nonsemialgebraicity claim.
- Prior nonclosure Dykema–Paulsen–Prakash 1709.05032 Thm4.2 and Slofstra are used only in the first companion; this stronger all-d argument does not need nonclosure. Standard synchronous C*-algebra/tracial representation and prior purification compression are likewise credited.
- Exact source arXiv1506.01119 code query previously returned only Dec26 CHSH Conj1 program, which excludes Conj2. Conventional exact searches for Donohue–Wolfe Conjecture2, author/title+nonconvexity, four inputs/binary/all dimensions, Volčič+Donohue, and indexed specialist archives found no exact directly stated disproof. Full direct specialty catalog status remains provisional. Do not claim first solution without further gate. This is a transparent prior-derived connection to the 2015 named question, with fully exact finite-dimensional witness in every prescribed dimension.
- This is mathematical exact probability-table realizability only. No robustness against noise, experimental result or hardware inference; no unconditional statement about minimal Bell-scenario size; no all-l fixed-binary-scenario claim; no new nonclosure/semialgebraicity/self-testing theorem.
