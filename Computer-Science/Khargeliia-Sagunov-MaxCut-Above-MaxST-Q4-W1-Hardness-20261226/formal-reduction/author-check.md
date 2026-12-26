# Author direct Lean elaboration PASS: exact finite MaxCut-above-MaxST reduction

Exact Lean source 15,285B SHA445e07df57acbbc0c6a14c52d2e5b831ded62fc4a976cfe690f5fa1dc1284ab2 frozen source; Check 1175B SHAfe88b36427b5c4ec9ff16c1efc8311420226bc847e920e36510b89efa5714ae4 frozen source; wrapper1636B SHA93bb115652b50c14ed6e8238708806e31ef70de32b3cac40762ce6b99300e12c frozen source Wrapper expects MaxCutMaxST.lean, Check.lean, MAXCUT_MAXST_DEPS, LEAN_BIN; same nine dependency pins as prior packets.

Lean4.30.0-rc1 commit 714601baf118066cbf3f282361339c6d06665b2a and existing Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2, same other eight pins, populated cache. Two direct exact source elaborations EXIT0 including actual #check signatures, twelve standard-only axiom reports (propext, Classical.choice, Quot.sound). No sorry/admit/axiom. Separate Check prepared; fresh author object impossible in read-only sandbox; root independent wrapper/importer and public replay pending.

Scope matches exact source frozen source SHA2454b138279ff34730ae41f8c225025c72b1b9ba2b94150bdbe6562448103c52, deterministic finite reduction. Finite vertex type V and edge Finset(V×V) listing one chosen orientation per undirected edge; definitions also work for more general edge lists but source simple graph is a specialization. Weight uses integer degree minus one on star tagged inl and 1 on original edges tagged inr. Internal/crossing finite filters explicit, handshaking sum identity exact, gain = cardinal S−2 internal cardinal. Strict gain increase on erasing an endpoint of an induced edge, strong induction constructs independent T⊆S with |T|≥gain. Direct cut weight is actual sum over crossing edges of tagged-root graph, represented by root always on S's side (other orientation equivalent classically). Exact threshold relation direct cut ≥star weight+k iff independent set ≥k proved. Unique star max proved among all equal-card edge sets distinct from star if all joined degrees≥3, even without competitor connectivity assumptions; every spanning tree has that many edges and star is spanning tree are elementary graph facts remaining prose, no formal SimpleGraph spanning tree library invocation. Explicit H∨K3 join operation on sum vertex type, cross edges and three clique edges written literally, independent target equivalence k≥2, degree≥3 every joined vertex for nonempty original V. Joined exact direct-cut threshold iff original independent set target proved. No W[1]-hardness, NP-hardness, polynomial-time complexity, integer encoding size or optimum algorithm formalized. The finite reduction's key combinatorial/arithmetic correctness is mechanized, not meta-complexity class.

Actual output:
```text
'MaxCutMaxST.join_independent_iff' depends on axioms: [propext, Classical.choice, Quot.sound]
'MaxCutMaxST.join_degree_ge_three' depends on axioms: [propext, Classical.choice, Quot.sound]
'MaxCutMaxST.joined_exact_finite_reduction' depends on axioms: [propext, Classical.choice, Quot.sound]
'MaxCutMaxST.unique_heavy_equal_card_max' depends on axioms: [propext, Classical.choice, Quot.sound]
'MaxCutMaxST.star_unique_equal_card_max' depends on axioms: [propext, Classical.choice, Quot.sound]
'MaxCutMaxST.direct_cut_weight_identity' depends on axioms: [propext, Classical.choice, Quot.sound]
'MaxCutMaxST.exact_finite_reduction' depends on axioms: [propext, Classical.choice, Quot.sound]
'MaxCutMaxST.degree_sum_identity' depends on axioms: [propext, Classical.choice, Quot.sound]
'MaxCutMaxST.root_cut_gain_identity' depends on axioms: [propext, Classical.choice, Quot.sound]
'MaxCutMaxST.erase_strictly_increases_gain' depends on axioms: [propext, Classical.choice, Quot.sound]
'MaxCutMaxST.independent_at_least_gain' depends on axioms: [propext, Classical.choice, Quot.sound]
'MaxCutMaxST.cut_above_star_iff_independent' depends on axioms: [propext, Classical.choice, Quot.sound]
MaxCutMaxST.join_independent_iff.{u_1} {V : Type u_1} [DecidableEq V] [Fintype V] (E : Finset (V × V)) (k : ℤ)
  (hk : 2 ≤ k) :
  (∃ T, MaxCutMaxST.independent (MaxCutMaxST.joinEdges E) T ∧ ↑T.card ≥ k) ↔
    ∃ S, MaxCutMaxST.independent E S ∧ ↑S.card ≥ k
MaxCutMaxST.join_degree_ge_three.{u_1} {V : Type u_1} [DecidableEq V] [Fintype V] [Nonempty V] (E : Finset (V × V))
  (v : V ⊕ Fin 3) : 3 ≤ MaxCutMaxST.degree (MaxCutMaxST.joinEdges E) v
MaxCutMaxST.joined_exact_finite_reduction.{u_1} {V : Type u_1} [DecidableEq V] [Fintype V] (E : Finset (V × V)) (k : ℤ)
  (hk : 2 ≤ k) :
  (∃ S,
      MaxCutMaxST.directCutWeight (MaxCutMaxST.joinEdges E) S ≥
        ∑ e ∈ MaxCutMaxST.starEdges, MaxCutMaxST.weight (MaxCutMaxST.joinEdges E) e + k) ↔
    ∃ T, MaxCutMaxST.independent E T ∧ ↑T.card ≥ k
MaxCutMaxST.unique_heavy_equal_card_max.{u_2} {A : Type u_2} [DecidableEq A] (R T : Finset A) (w : A → ℤ)
  (hc : R.card = T.card) (hne : R ≠ T) (hR : ∀ e ∈ R, 2 ≤ w e) (hT : ∀ e ∈ T \ R, w e = 1) : ∑ e ∈ T, w e < ∑ e ∈ R, w e
MaxCutMaxST.star_unique_equal_card_max.{u_1} {V : Type u_1} [DecidableEq V] [Fintype V] (E : Finset (V × V))
  (hd : ∀ (v : V), 3 ≤ MaxCutMaxST.degree E v) (T : Finset (V ⊕ V × V)) (hc : MaxCutMaxST.starEdges.card = T.card)
  (hne : MaxCutMaxST.starEdges ≠ T) :
  ∑ e ∈ T, MaxCutMaxST.weight E e < ∑ e ∈ MaxCutMaxST.starEdges, MaxCutMaxST.weight E e
MaxCutMaxST.direct_cut_weight_identity.{u_1} {V : Type u_1} [DecidableEq V] [Fintype V] (E : Finset (V × V))
  (S : Finset V) : MaxCutMaxST.directCutWeight E S = MaxCutMaxST.rootCutWeight E S
MaxCutMaxST.exact_finite_reduction.{u_1} {V : Type u_1} [DecidableEq V] [Fintype V] (E : Finset (V × V)) (k : ℤ) :
  (∃ S, MaxCutMaxST.directCutWeight E S ≥ ∑ e ∈ MaxCutMaxST.starEdges, MaxCutMaxST.weight E e + k) ↔
    ∃ T, MaxCutMaxST.independent E T ∧ ↑T.card ≥ k
MaxCutMaxST.degree_sum_identity.{u_1} {V : Type u_1} [DecidableEq V] (E : Finset (V × V)) (S : Finset V) :
  ∑ v ∈ S, MaxCutMaxST.degree E v = 2 * ↑(MaxCutMaxST.internal E S).card + ↑(MaxCutMaxST.crossing E S).card
MaxCutMaxST.root_cut_gain_identity.{u_1} {V : Type u_1} [DecidableEq V] [Fintype V] (E : Finset (V × V))
  (S : Finset V) : MaxCutMaxST.rootCutWeight E S - MaxCutMaxST.starTotal E = MaxCutMaxST.gain E S
MaxCutMaxST.erase_strictly_increases_gain.{u_1} {V : Type u_1} [DecidableEq V] (E : Finset (V × V)) (S : Finset V)
  (e : V × V) (he : e ∈ E) (h1 : e.1 ∈ S) (h2 : e.2 ∈ S) : MaxCutMaxST.gain E S < MaxCutMaxST.gain E (S.erase e.1)
MaxCutMaxST.independent_at_least_gain.{u_1} {V : Type u_1} [DecidableEq V] (E : Finset (V × V)) (S : Finset V) :
  ∃ T ⊆ S, MaxCutMaxST.independent E T ∧ MaxCutMaxST.gain E S ≤ ↑T.card
MaxCutMaxST.cut_above_star_iff_independent.{u_1} {V : Type u_1} [DecidableEq V] [Fintype V] (E : Finset (V × V))
  (k : ℤ) :
  (∃ S, MaxCutMaxST.rootCutWeight E S ≥ MaxCutMaxST.starTotal E + k) ↔ ∃ T, MaxCutMaxST.independent E T ∧ ↑T.card ≥ k

```
