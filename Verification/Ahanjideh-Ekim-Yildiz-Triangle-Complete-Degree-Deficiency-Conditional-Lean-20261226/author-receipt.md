# TriangleBridge exact author direct elaboration PASS

Actual source and exact combined source/checker direct stdin elaboration each EXIT0 against director fresh TriangleExtremal and TriangleStructure objects from the fresh build directory and the fresh build directory, same Lean 4.30.0rc1 and pinned packages. 21+21 reports with standard axioms only; no sorryAx. Author sandbox read-only; no claim fresh triple build or public source replay yet.

Source SHA b86b085fbc2e444ebf78b790047dadd870b9f47b045b435aecde741f5c75e4d6, 19308B; checker ae4b52294700724a816b27b6c15719ef433944fea0211f9ac94c616ff00fa203, 1853B; wrapper be75f92a57802005636f483ee7ae74c7524a1e6a0b647a79ba124e0af2e43132, 1680B. Modules TriangleExtremal TriangleStructure TriangleBridge. Nine exact dependency pins in wrapper.

Scope: exact entire graph edge-bound lemma of manuscript section 2–4, *conditional* only on explicitly typed StrongClassification V external premise, the consequence of cited Łuczak–Polcyn–Reiher strong Brandt–Thomassé Theorem 1.2 for nonbipartite maximal triangle-free graph satisfying D4, including their Grötzsch graph containment fact and elementary relabeling of Γ2,Γ3. Lean formalizes finite maximal triangle-free extension existence, nonbipartite preservation, D4 actual multiset, full weighted Vega and M8 exclusions, actual endpoint parity, pure M8 blow-up degree formula and weighted class sums to exact inverse endpoint proof, explicit induced-edge embedding (only needed forward adjacency) in all Andrásfai cyclic graphs and avoidability for k≥4, and C5 graph bound. No new axioms. StrongClassification is a named mathematical hypothesis to the theorem, not formally proved within this package. The original full matching extremal conjectures also require prior factor-critical decomposition and lower construction and are not fully formalized. No external peer review or priority claim.

Exact author output:
```
'TriangleBridge.representative' depends on axioms: [propext, Classical.choice, Quot.sound]
'TriangleBridge.m8_adj_neighbors' depends on axioms: [propext, Classical.choice, Quot.sound]
'TriangleBridge.full_m8_degree' depends on axioms: [propext, Classical.choice, Quot.sound]
'TriangleBridge.class_sum' depends on axioms: [propext, Classical.choice, Quot.sound]
'TriangleBridge.m8_blowup_excluded' depends on axioms: [propext, Classical.choice, Quot.sound]
'TriangleBridge.andrasPos_bound' depends on axioms: [propext, Classical.choice, Quot.sound]
'TriangleBridge.andrasPos_injective' depends on axioms: [propext, Classical.choice, Quot.sound]
'TriangleBridge.andrasPos_edge' depends on axioms: [propext, Classical.choice, Quot.sound]
'TriangleBridge.rotate_bound' depends on axioms: [propext, Quot.sound]
'TriangleBridge.rotate_injective' depends on axioms: [propext, Quot.sound]
'TriangleBridge.rotate_edge' depends on axioms: [propext, Classical.choice, Quot.sound]
'TriangleBridge.rotatedPos_injective' depends on axioms: [propext, Classical.choice, Quot.sound]
'TriangleBridge.rotatedPos_edge' depends on axioms: [propext, Classical.choice, Quot.sound]
'TriangleBridge.rotatedPos_avoids' depends on axioms: [propext, Classical.choice, Quot.sound]
'TriangleBridge.andrasM8' depends on axioms: [propext, Classical.choice, Quot.sound]
'TriangleBridge.andrasM8Avoidance' depends on axioms: [propext, Classical.choice, Quot.sound]
'TriangleBridge.counterexampleDeficiency' depends on axioms: [propext, Classical.choice, Quot.sound]
'TriangleBridge.m8_endpoint_data' depends on axioms: [propext, Classical.choice, Quot.sound]
'TriangleBridge.edge_bound_from_classification' depends on axioms: [propext, Classical.choice, Quot.sound]
'TriangleBridge.maximal_triangleFree_extension' depends on axioms: [propext, Classical.choice, Quot.sound]
'TriangleBridge.nonbipartite_edge_bound' depends on axioms: [propext, Classical.choice, Quot.sound]
TriangleBridge.representative.{u_1} {V : Type u_1} [Fintype V] [DecidableEq V] (cl : V → Fin 8)
  (hs : Function.Surjective cl) (v : V) : ∃ e, (∀ (i : Fin 8), cl (e i) = i) ∧ v ∈ Set.range ⇑e
TriangleBridge.m8_adj_neighbors (i j : Fin 8) :
  TriangleStructure.m8Adj i j = true ↔ j = TriangleM8.prev i ∨ j = TriangleM8.next i ∨ j = TriangleM8.opp i
TriangleBridge.full_m8_degree.{u_1} {V : Type u_1} [Fintype V] [DecidableEq V] (H : SimpleGraph V) [DecidableRel H.Adj]
  (cl : V → Fin 8) (h : ∀ (v w : V), H.Adj v w ↔ TriangleStructure.m8Adj (cl v) (cl w) = true) (v : V) :
  ↑(H.degree v) =
    TriangleBridge.size8 cl (TriangleM8.prev (cl v)) + TriangleBridge.size8 cl (TriangleM8.next (cl v)) +
      TriangleBridge.size8 cl (TriangleM8.opp (cl v))
TriangleBridge.class_sum.{u_1} {V : Type u_1} [Fintype V] [DecidableEq V] (cl : V → Fin 8) (f : Fin 8 → ℤ) :
  ∑ i, TriangleBridge.size8 cl i * f i = ∑ v, f (cl v)
TriangleBridge.m8_blowup_excluded.{u_1} {V : Type u_1} [Fintype V] [DecidableEq V] (G H : SimpleGraph V)
  [DecidableRel G.Adj] [DecidableRel H.Adj] (hle : G ≤ H) (cl : V → Fin 8) (hs : Function.Surjective cl)
  (h : ∀ (v w : V), H.Adj v w ↔ TriangleStructure.m8Adj (cl v) (cl w) = true) (hf : H.CliqueFree 3) (d : ℕ)
  (hdeg : ∀ (v : V), G.degree v ≤ d) (heq : 8 * d = 3 * Fintype.card V + TriangleStructure.deficiency G d)
  (hT : 5 * ↑d - 2 * ↑(Fintype.card V) = -3) (hDpos : 0 < TriangleStructure.deficiency G d) : False
TriangleBridge.andrasPos_bound (k : ℕ) (hk : 3 ≤ k) (i : Fin 8) : TriangleBridge.andrasPos k i < 3 * k - 1
TriangleBridge.andrasPos_injective (k : ℕ) (hk : 3 ≤ k) : Function.Injective (TriangleBridge.andrasPos k)
TriangleBridge.andrasPos_edge (k : ℕ) (hk : 3 ≤ k) (i j : Fin 8) (h : TriangleStructure.m8Adj i j = true) :
  TriangleBridge.andrasAdjacent k (TriangleBridge.andrasPos k i) (TriangleBridge.andrasPos k j)
TriangleBridge.rotate_bound (q t a : ℕ) (ht : t < q) (ha : a < q) : TriangleBridge.rotate q t a < q
TriangleBridge.rotate_injective (q t a b : ℕ) (ht : t < q) (ha : a < q) (hb : b < q)
  (h : TriangleBridge.rotate q t a = TriangleBridge.rotate q t b) : a = b
TriangleBridge.rotate_edge (k t a b : ℕ) (hk : 3 ≤ k) (ht : t < 3 * k - 1) (ha : a < 3 * k - 1) (hb : b < 3 * k - 1)
  (h : TriangleBridge.andrasAdjacent k a b) :
  TriangleBridge.andrasAdjacent k (TriangleBridge.rotate (3 * k - 1) t a) (TriangleBridge.rotate (3 * k - 1) t b)
TriangleBridge.rotatedPos_injective (k t : ℕ) (hk : 3 ≤ k) (ht : t < 3 * k - 1) :
  Function.Injective (TriangleBridge.rotatedPos k t hk ht)
TriangleBridge.rotatedPos_edge (k t : ℕ) (hk : 3 ≤ k) (ht : t < 3 * k - 1) (i j : Fin 8)
  (h : TriangleStructure.m8Adj i j = true) :
  TriangleBridge.andrasAdjacent k ↑(TriangleBridge.rotatedPos k t hk ht i) ↑(TriangleBridge.rotatedPos k t hk ht j)
TriangleBridge.rotatedPos_avoids (k : ℕ) (hk : 4 ≤ k) (r : Fin (3 * k - 1)) :
  ∃ t, ∃ (ht : t < 3 * k - 1), ∀ (i : Fin 8), TriangleBridge.rotatedPos k t ⋯ ht i ≠ r
TriangleBridge.andrasM8.{u_1} {V : Type u_1} [Fintype V] [DecidableEq V] (H : SimpleGraph V) (k : ℕ) (hk : 3 ≤ k)
  (cl : V → Fin (3 * k - 1)) (hs : Function.Surjective cl)
  (he : ∀ (x y : V), TriangleBridge.andrasAdjacent k ↑(cl x) ↑(cl y) → H.Adj x y) :
  ∃ e, ∀ (i j : Fin 8), TriangleStructure.m8Adj i j = true → H.Adj (e i) (e j)
TriangleBridge.andrasM8Avoidance.{u_1} {V : Type u_1} [Fintype V] [DecidableEq V] (H : SimpleGraph V) (k : ℕ)
  (hk : 4 ≤ k) (cl : V → Fin (3 * k - 1)) (hs : Function.Surjective cl)
  (he : ∀ (x y : V), TriangleBridge.andrasAdjacent k ↑(cl x) ↑(cl y) → H.Adj x y) (v : V) :
  ∃ e, v ∉ Set.range ⇑e ∧ ∀ (i j : Fin 8), TriangleStructure.m8Adj i j = true → H.Adj (e i) (e j)
TriangleBridge.counterexampleDeficiency.{u_1} {V : Type u_1} [Fintype V] [DecidableEq V] (G : SimpleGraph V)
  [DecidableRel G.Adj] (d i : ℕ) (hdeg : ∀ (v : V), G.degree v ≤ d) (horder : Fintype.card V = 2 * i + 1)
  (hnlo : 2 * d + 3 ≤ Fintype.card V) (hbad : d * i + i - d + 1 < G.edgeFinset.card) :
  TriangleStructure.deficiency G d + Fintype.card V + 3 ≤ 3 * d
TriangleBridge.m8_endpoint_data.{u_1} {V : Type u_1} [Fintype V] [DecidableEq V] (d i D : ℕ) (hd : 7 ≤ d)
  (hn : Fintype.card V = 2 * i + 1)
  (hhi : if d % 2 = 0 then ↑(Fintype.card V) ≤ 2 * (5 * ↑d / 4) - 1 else ↑(Fintype.card V) ≤ 2 * (5 * (↑d + 1) / 4) - 1)
  (hD : D + Fintype.card V + 3 ≤ 3 * d) (hM : 8 * d ≤ 3 * Fintype.card V + D) :
  8 * d = 3 * Fintype.card V + D ∧ 5 * ↑d - 2 * ↑(Fintype.card V) = -3 ∧ 0 < D
TriangleBridge.edge_bound_from_classification.{u_1} {V : Type u_1} [Fintype V] [DecidableEq V] (G H : SimpleGraph V)
  [DecidableRel G.Adj] [DecidableRel H.Adj] (hle : G ≤ H) (hf : H.CliqueFree 3)
  (hclass : TriangleBridge.D4 H → TriangleBridge.StructuralCases H) (d i : ℕ) (hdeg : ∀ (v : V), G.degree v ≤ d)
  (hd : 7 ≤ d) (horder : Fintype.card V = 2 * i + 1) (hnlo : 2 * d + 3 ≤ Fintype.card V)
  (hhi :
    if d % 2 = 0 then ↑(Fintype.card V) ≤ 2 * (5 * ↑d / 4) - 1 else ↑(Fintype.card V) ≤ 2 * (5 * (↑d + 1) / 4) - 1) :
  G.edgeFinset.card ≤ d * i + i - d + 1
TriangleBridge.maximal_triangleFree_extension.{u_1} {V : Type u_1} [Fintype V] [DecidableEq V] (G : SimpleGraph V)
  [DecidableRel G.Adj] (hf : G.CliqueFree 3) : ∃ H, G ≤ H ∧ Maximal (fun H => H.CliqueFree 3) H
TriangleBridge.nonbipartite_edge_bound.{u_1} {V : Type u_1} [Fintype V] [DecidableEq V] (G : SimpleGraph V)
  [DecidableRel G.Adj] (hclass : TriangleBridge.StrongClassification V) (hf : G.CliqueFree 3)
  (hnb : TriangleBridge.Nonbipartite G) (d i : ℕ) (hdeg : ∀ (v : V), G.degree v ≤ d) (hd : 7 ≤ d)
  (horder : Fintype.card V = 2 * i + 1) (hnlo : 2 * d + 3 ≤ Fintype.card V)
  (hhi :
    if d % 2 = 0 then ↑(Fintype.card V) ≤ 2 * (5 * ↑d / 4) - 1 else ↑(Fintype.card V) ≤ 2 * (5 * (↑d + 1) / 4) - 1) :
  G.edgeFinset.card ≤ d * i + i - d + 1
'TriangleBridge.representative' depends on axioms: [propext, Classical.choice, Quot.sound]
'TriangleBridge.m8_adj_neighbors' depends on axioms: [propext, Classical.choice, Quot.sound]
'TriangleBridge.full_m8_degree' depends on axioms: [propext, Classical.choice, Quot.sound]
'TriangleBridge.class_sum' depends on axioms: [propext, Classical.choice, Quot.sound]
'TriangleBridge.m8_blowup_excluded' depends on axioms: [propext, Classical.choice, Quot.sound]
'TriangleBridge.andrasPos_bound' depends on axioms: [propext, Classical.choice, Quot.sound]
'TriangleBridge.andrasPos_injective' depends on axioms: [propext, Classical.choice, Quot.sound]
'TriangleBridge.andrasPos_edge' depends on axioms: [propext, Classical.choice, Quot.sound]
'TriangleBridge.rotate_bound' depends on axioms: [propext, Quot.sound]
'TriangleBridge.rotate_injective' depends on axioms: [propext, Quot.sound]
'TriangleBridge.rotate_edge' depends on axioms: [propext, Classical.choice, Quot.sound]
'TriangleBridge.rotatedPos_injective' depends on axioms: [propext, Classical.choice, Quot.sound]
'TriangleBridge.rotatedPos_edge' depends on axioms: [propext, Classical.choice, Quot.sound]
'TriangleBridge.rotatedPos_avoids' depends on axioms: [propext, Classical.choice, Quot.sound]
'TriangleBridge.andrasM8' depends on axioms: [propext, Classical.choice, Quot.sound]
'TriangleBridge.andrasM8Avoidance' depends on axioms: [propext, Classical.choice, Quot.sound]
'TriangleBridge.counterexampleDeficiency' depends on axioms: [propext, Classical.choice, Quot.sound]
'TriangleBridge.m8_endpoint_data' depends on axioms: [propext, Classical.choice, Quot.sound]
'TriangleBridge.edge_bound_from_classification' depends on axioms: [propext, Classical.choice, Quot.sound]
'TriangleBridge.maximal_triangleFree_extension' depends on axioms: [propext, Classical.choice, Quot.sound]
'TriangleBridge.nonbipartite_edge_bound' depends on axioms: [propext, Classical.choice, Quot.sound]

```
