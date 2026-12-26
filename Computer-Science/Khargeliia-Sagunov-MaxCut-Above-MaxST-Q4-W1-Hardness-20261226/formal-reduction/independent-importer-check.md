# Independent local fresh object importer PASS: MaxCut-above-MaxST exact finite reduction
26 December 2026 UTC. Independently checked root actual fresh wrapper directory fresh object directory MaxCutMaxST.lean 15285B SHA445e07df57acbbc0c6a14c52d2e5b831ded62fc4a976cfe690f5fa1dc1284ab2; Check.lean 1175B SHAfe88b36427b5c4ec9ff16c1efc8311420226bc847e920e36510b89efa5714ae4. Fresh object 1050096 bytes SHA61bc15b1b84ccd049392f7cebe4ae0d34b8d0229030a9c4c7531fb7e3a1d3674; proof log1183B SHAba813649c5a2eba421edd00defcf3647c14a9f07ad44145c0d81ceaf7b0a4ce5; importer log4250B SHAd21d3a077dbe8fbaf2f8f1ccd2bbb86dcebc54361ea93c54ac9b6140760297f1. Exact match source/root expected.

Independently piped frozen exact standalone Check.lean bytes through lean -j1 --stdin, sole MaxCutMaxST module path the new root object followed by existing pinned deps. EXIT0. Twelve actual signatures and standard-only axiom reports. Formal finite source reduction includes original independent threshold equivalence via explicit join K3, joined degree min3, exact direct weighted root-cut gain identity and independent extraction, unique heavy star among all equal-card edge sets. Spanning tree vertex/edge cardinality facts, complexity class and reduction runtime not mechanized. No immutable public replay yet, pristine network dependency bootstrap untested, no external review.

Actual importer output:
```text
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
MAXCUT IMPORTER EXIT0

```

