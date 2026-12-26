# TriangleExtremal independent fresh-object importer PASS

Director prepared an actual fresh module and object in the fresh replay directory I separately compared exact frozen source and exact checker bytes via cmp, verified SHA256, then directly ran the frozen checker from stdin against that actual fresh object and the pinned Mathlib dependency objects. Exit 0; 33 imported declarations with standard axiom subsets only (propext, Classical.choice, Quot.sound). No sorryAx. Director source and standalone checker separately passed 33+33 reports. This is local fresh-object verification with pinned dependencies, not a fresh Mathlib bootstrap or public source replay.

Object SHA256 afe372491d2fae8ca72ab577711f0855ea316309c0549884c085136b37c8af15; proof log 09b8bee841844d20e42967db20423af0a616e8493eb4abfe72ff5a062d9ebd0c; checker log 92fb0059f2fe0946f6d90de1d3b876cfbd538fa62bd9d8eba0cf1877c16c24e7. Source SHA 26d91020eb743fb443d150dfe549db4ce88feb0654a7aba98872aad00a0f7dc5 (23267 bytes); checker c19ade2f3bef510c59bd2d454f0eeb12a93314e27100aa9b1322defaf6e8af52 (2393 bytes).

Scope: actual C5 blow-up graph edge bound, M8 endpoint implication with explicit saturation algebra hypotheses, actual exact finite list knapsack including attaining list. No full conjecture formalization; D4, weighted structure exclusions, factor-critical decomposition and lower construction are outside this object.

Independent importer output:
```
TriangleC5.sum5 (f : Fin 5 → ℤ) : ∑ i, f i = f 0 + f 1 + f 2 + f 3 + f 4
TriangleC5.t_sum (a : Fin 5 → ℤ) (d : ℤ) : ∑ i, TriangleC5.t a d i = 5 * d - 2 * TriangleC5.n a
TriangleC5.class_relation (a : Fin 5 → ℤ) (d : ℤ) (i : Fin 5) :
  a i =
    TriangleC5.M a d - TriangleC5.t a d (TriangleC5.prev i) - TriangleC5.t a d i - TriangleC5.t a d (TriangleC5.next i)
TriangleC5.deficiency_total (a b : Fin 5 → ℤ) (d : ℤ) : TriangleC5.D a b d = d * TriangleC5.n a - 2 * ∑ i, b i
TriangleC5.δ_nonnegative (a b : Fin 5 → ℤ) (d : ℤ) (hdeg : ∀ (i : Fin 5), b (TriangleC5.prev i) + b i ≤ d * a i)
  (i : Fin 5) : 0 ≤ TriangleC5.δ a b d i
TriangleC5.δ_weighted (a b : Fin 5 → ℤ) (d : ℤ) (ha : ∀ (i : Fin 5), 1 ≤ a i)
  (hcap : ∀ (i : Fin 5), b i ≤ a i * a (TriangleC5.next i))
  (hdeg : ∀ (i : Fin 5), b (TriangleC5.prev i) + b i ≤ d * a i) (i : Fin 5) :
  a i * max 0 (TriangleC5.t a d i) ≤ TriangleC5.δ a b d i
TriangleC5.class_ge_M_sub_P (a : Fin 5 → ℤ) (d : ℤ) (i : Fin 5) : TriangleC5.M a d - TriangleC5.P a d ≤ a i
TriangleC5.D_ge_pos (a b : Fin 5 → ℤ) (d : ℤ) (ha : ∀ (i : Fin 5), 1 ≤ a i)
  (hcap : ∀ (i : Fin 5), b i ≤ a i * a (TriangleC5.next i))
  (hdeg : ∀ (i : Fin 5), b (TriangleC5.prev i) + b i ≤ d * a i) (hP : 0 < TriangleC5.P a d) :
  TriangleC5.M a d - 1 ≤ TriangleC5.D a b d
TriangleC5.deletion_endpoint (M r0 r1 r2 r3 r4 m0 m1 m2 m3 m4 δ0 δ1 δ2 δ3 δ4 : ℤ) (hM : 1 ≤ M) (hr0 : 0 ≤ r0)
  (hr1 : 0 ≤ r1) (hr2 : 0 ≤ r2) (hr3 : 0 ≤ r3) (hr4 : 0 ≤ r4)
  (hs : r0 + r1 + r2 + r3 + r4 = 1 ∨ r0 + r1 + r2 + r3 + r4 = 3) (hm0 : 0 ≤ m0) (hm1 : 0 ≤ m1) (hm2 : 0 ≤ m2)
  (hm3 : 0 ≤ m3) (hm4 : 0 ≤ m4) (hd0 : 0 ≤ δ0) (hd1 : 0 ≤ δ1) (hd2 : 0 ≤ δ2) (hd3 : 0 ≤ δ3) (hd4 : 0 ≤ δ4)
  (he0 : δ0 = m4 + m0 - (M + r4 + r0 + r1) * r0) (he1 : δ1 = m0 + m1 - (M + r0 + r1 + r2) * r1)
  (he2 : δ2 = m1 + m2 - (M + r1 + r2 + r3) * r2) (he3 : δ3 = m2 + m3 - (M + r2 + r3 + r4) * r3)
  (he4 : δ4 = m3 + m4 - (M + r3 + r4 + r0) * r4) : M ≤ δ0 + δ1 + δ2 + δ3 + δ4
TriangleC5.D_ge_zeroP (a b : Fin 5 → ℤ) (d : ℤ) (hM : 1 ≤ TriangleC5.M a d)
  (hcap : ∀ (i : Fin 5), b i ≤ a i * a (TriangleC5.next i))
  (hdeg : ∀ (i : Fin 5), b (TriangleC5.prev i) + b i ≤ d * a i) (hP : TriangleC5.P a d = 0)
  (hT : -3 ≤ 5 * d - 2 * TriangleC5.n a) (hEven : d % 2 = 0 → 2 ≤ 5 * d - 2 * TriangleC5.n a) :
  TriangleC5.M a d ≤ TriangleC5.D a b d
TriangleC5.C5_deficiency (a b : Fin 5 → ℤ) (d : ℤ) (ha : ∀ (i : Fin 5), 1 ≤ a i) (hM : 1 ≤ TriangleC5.M a d)
  (hcap : ∀ (i : Fin 5), b i ≤ a i * a (TriangleC5.next i))
  (hdeg : ∀ (i : Fin 5), b (TriangleC5.prev i) + b i ≤ d * a i) (hT : -3 ≤ 5 * d - 2 * TriangleC5.n a)
  (hEven : d % 2 = 0 → 2 ≤ 5 * d - 2 * TriangleC5.n a) : 3 * d - TriangleC5.n a - 1 ≤ TriangleC5.D a b d
TriangleC5.C5_edge_bound (a b : Fin 5 → ℤ) (d : ℤ) (ha : ∀ (i : Fin 5), 1 ≤ a i)
  (hcap : ∀ (i : Fin 5), b i ≤ a i * a (TriangleC5.next i))
  (hdeg : ∀ (i : Fin 5), b (TriangleC5.prev i) + b i ≤ d * a i) (hd : 7 ≤ d)
  (hnhi : if d % 2 = 0 then TriangleC5.n a ≤ 2 * (5 * d / 4) - 1 else TriangleC5.n a ≤ 2 * (5 * (d + 1) / 4) - 1)
  (hn : 2 * d + 3 ≤ TriangleC5.n a) (hi : ℤ) (horder : TriangleC5.n a = 2 * hi + 1) : ∑ j, b j ≤ d * hi + hi - d + 1
TriangleC5.sum_parts.{u_1} {V : Type u_1} [Fintype V] [DecidableEq V] (cl : V → Fin 5) :
  ∑ i, (TriangleC5.part cl i).card = Fintype.card V
TriangleC5.n_sizes.{u_1} {V : Type u_1} [Fintype V] [DecidableEq V] (cl : V → Fin 5) :
  TriangleC5.n (TriangleC5.sizes cl) = ↑(Fintype.card V)
TriangleC5.arc_cap.{u_1} {V : Type u_1} [Fintype V] [DecidableEq V] (G : SimpleGraph V) [DecidableRel G.Adj]
  (cl : V → Fin 5) (i j : Fin 5) :
  (TriangleC5.arc G cl i j).card ≤ (TriangleC5.part cl i).card * (TriangleC5.part cl j).card
TriangleC5.arc_swap.{u_1} {V : Type u_1} [Fintype V] [DecidableEq V] (G : SimpleGraph V) [DecidableRel G.Adj]
  (cl : V → Fin 5) (i j : Fin 5) : (TriangleC5.arc G cl i j).card = (TriangleC5.arc G cl j i).card
TriangleC5.arc_sum.{u_1} {V : Type u_1} [Fintype V] [DecidableEq V] (G : SimpleGraph V) [DecidableRel G.Adj]
  (cl : V → Fin 5) (i j : Fin 5) :
  (TriangleC5.arc G cl i j).card = ∑ v ∈ TriangleC5.part cl i, (G.neighborFinset v ∩ TriangleC5.part cl j).card
TriangleC5.neighbor_partition.{u_1} {V : Type u_1} [Fintype V] [DecidableEq V] (G : SimpleGraph V) [DecidableRel G.Adj]
  (cl : V → Fin 5) (hcl : ∀ (u v : V), G.Adj u v → cl v = TriangleC5.prev (cl u) ∨ cl v = TriangleC5.next (cl u))
  (v : V) (i : Fin 5) (hv : v ∈ TriangleC5.part cl i) :
  (G.neighborFinset v ∩ TriangleC5.part cl (TriangleC5.prev i)).card +
      (G.neighborFinset v ∩ TriangleC5.part cl (TriangleC5.next i)).card =
    G.degree v
TriangleC5.class_degree_sum.{u_1} {V : Type u_1} [Fintype V] [DecidableEq V] (G : SimpleGraph V) [DecidableRel G.Adj]
  (cl : V → Fin 5) (hcl : ∀ (u v : V), G.Adj u v → cl v = TriangleC5.prev (cl u) ∨ cl v = TriangleC5.next (cl u))
  (i : Fin 5) :
  (TriangleC5.arc G cl (TriangleC5.prev i) i).card + (TriangleC5.arc G cl i (TriangleC5.next i)).card =
    ∑ v ∈ TriangleC5.part cl i, G.degree v
TriangleC5.sum_arcs_edges.{u_1} {V : Type u_1} [Fintype V] [DecidableEq V] (G : SimpleGraph V) [DecidableRel G.Adj]
  (cl : V → Fin 5) (hcl : ∀ (u v : V), G.Adj u v → cl v = TriangleC5.prev (cl u) ∨ cl v = TriangleC5.next (cl u)) :
  ∑ i, (TriangleC5.arc G cl i (TriangleC5.next i)).card = G.edgeFinset.card
TriangleC5.graph_C5_edge_bound.{u_1} {V : Type u_1} [Fintype V] [DecidableEq V] (G : SimpleGraph V) [DecidableRel G.Adj]
  (cl : V → Fin 5) (hcl : ∀ (u v : V), G.Adj u v → cl v = TriangleC5.prev (cl u) ∨ cl v = TriangleC5.next (cl u))
  (hsurj : Function.Surjective cl) (d i : ℕ) (hdeg : ∀ (v : V), G.degree v ≤ d) (hd : 7 ≤ d)
  (horder : Fintype.card V = 2 * i + 1) (hn : 2 * d + 3 ≤ Fintype.card V)
  (hnhi :
    if d % 2 = 0 then ↑(Fintype.card V) ≤ 2 * (5 * ↑d / 4) - 1 else ↑(Fintype.card V) ≤ 2 * (5 * (↑d + 1) / 4) - 1) :
  ↑G.edgeFinset.card ≤ ↑d * ↑i + ↑i - ↑d + 1
TriangleM8.sum8 (f : Fin 8 → ℤ) : ∑ i, f i = f 0 + f 1 + f 2 + f 3 + f 4 + f 5 + f 6 + f 7
TriangleM8.inverse_lower (A δ : Fin 8 → ℤ) (d D : ℤ) (hδ : ∀ (i : Fin 8), 0 ≤ δ i) (hs : ∑ i, δ i = D)
  (he : ∀ (i : Fin 8), A (TriangleM8.prev i) + A (TriangleM8.next i) + A (TriangleM8.opp i) = d - δ i) (i : Fin 8) :
  d - 2 * D ≤ 3 * A i
TriangleM8.endpoint_impossible (A δ : Fin 8 → ℤ) (d n D : ℤ) (hδ : ∀ (i : Fin 8), 0 ≤ δ i) (hs : ∑ i, δ i = D)
  (hw : ∑ i, A i * δ i = D)
  (he : ∀ (i : Fin 8), A (TriangleM8.prev i) + A (TriangleM8.next i) + A (TriangleM8.opp i) = d - δ i)
  (hT : 5 * d - 2 * n = -3) (hD : D = 8 * d - 3 * n) (hDpos : 0 < D) : False
TriangleKnapsack.superadd (d Z R a b : ℕ) (hd : 1 ≤ d) (hZ : d ≤ Z) (hR : Z - d + 1 ≤ R) :
  TriangleKnapsack.F d Z R a + TriangleKnapsack.F d Z R b ≤ TriangleKnapsack.F d Z R (a + b)
TriangleKnapsack.F_mono (d Z R a b : ℕ) (hd : 1 ≤ d) (hZ : d ≤ Z) (hR : Z - d + 1 ≤ R) (hab : a ≤ b) :
  TriangleKnapsack.F d Z R a ≤ TriangleKnapsack.F d Z R b
TriangleKnapsack.item_exact (d Z R j : ℕ) (hd : 1 ≤ d) (hj : d ≤ j) (hjZ : j ≤ Z) :
  TriangleKnapsack.profit d Z R j = TriangleKnapsack.F d Z R j
TriangleKnapsack.list_bound (d Z R : ℕ) (L : List ℕ) (hd : 1 ≤ d) (hZ : d ≤ Z) (hR : Z - d + 1 ≤ R)
  (hL : ∀ j ∈ L, d ≤ j ∧ j ≤ Z) : (List.map (TriangleKnapsack.profit d Z R) L).sum ≤ TriangleKnapsack.F d Z R L.sum
TriangleKnapsack.feasible_bound (d Z R m : ℕ) (L : List ℕ) (hd : 1 ≤ d) (hZ : d ≤ Z) (hR : Z - d + 1 ≤ R)
  (hL : ∀ j ∈ L, d ≤ j ∧ j ≤ Z) (hcap : L.sum ≤ m) :
  (List.map (TriangleKnapsack.profit d Z R) L).sum ≤ TriangleKnapsack.F d Z R m
TriangleKnapsack.optimal_valid (d Z m : ℕ) (hd : 1 ≤ d) (hZ : d ≤ Z) (j : ℕ) :
  j ∈ TriangleKnapsack.optimalItems d Z m → d ≤ j ∧ j ≤ Z
TriangleKnapsack.optimal_capacity (d Z m : ℕ) : (TriangleKnapsack.optimalItems d Z m).sum ≤ m
TriangleKnapsack.optimal_profit (d Z R m : ℕ) (hd : 1 ≤ d) (hZ : d ≤ Z) :
  (List.map (TriangleKnapsack.profit d Z R) (TriangleKnapsack.optimalItems d Z m)).sum = TriangleKnapsack.F d Z R m
TriangleKnapsack.knapsack_exact (d Z R m : ℕ) (hd : 1 ≤ d) (hZ : d ≤ Z) (hR : Z - d + 1 ≤ R) :
  (∀ (L : List ℕ),
      (∀ j ∈ L, d ≤ j ∧ j ≤ Z) →
        L.sum ≤ m → (List.map (TriangleKnapsack.profit d Z R) L).sum ≤ TriangleKnapsack.F d Z R m) ∧
    ∃ L,
      (∀ j ∈ L, d ≤ j ∧ j ≤ Z) ∧
        L.sum ≤ m ∧ (List.map (TriangleKnapsack.profit d Z R) L).sum = TriangleKnapsack.F d Z R m
'TriangleC5.sum5' depends on axioms: [propext, Classical.choice, Quot.sound]
'TriangleC5.t_sum' depends on axioms: [propext, Classical.choice, Quot.sound]
'TriangleC5.class_relation' depends on axioms: [propext, Classical.choice, Quot.sound]
'TriangleC5.deficiency_total' depends on axioms: [propext, Classical.choice, Quot.sound]
'TriangleC5.δ_nonnegative' depends on axioms: [propext, Classical.choice, Quot.sound]
'TriangleC5.δ_weighted' depends on axioms: [propext, Classical.choice, Quot.sound]
'TriangleC5.class_ge_M_sub_P' depends on axioms: [propext, Classical.choice, Quot.sound]
'TriangleC5.D_ge_pos' depends on axioms: [propext, Classical.choice, Quot.sound]
'TriangleC5.deletion_endpoint' depends on axioms: [propext, Quot.sound]
'TriangleC5.D_ge_zeroP' depends on axioms: [propext, Classical.choice, Quot.sound]
'TriangleC5.C5_deficiency' depends on axioms: [propext, Classical.choice, Quot.sound]
'TriangleC5.C5_edge_bound' depends on axioms: [propext, Classical.choice, Quot.sound]
'TriangleC5.sum_parts' depends on axioms: [propext, Classical.choice, Quot.sound]
'TriangleC5.n_sizes' depends on axioms: [propext, Classical.choice, Quot.sound]
'TriangleC5.arc_cap' depends on axioms: [propext, Classical.choice, Quot.sound]
'TriangleC5.arc_swap' depends on axioms: [propext, Classical.choice, Quot.sound]
'TriangleC5.arc_sum' depends on axioms: [propext, Classical.choice, Quot.sound]
'TriangleC5.neighbor_partition' depends on axioms: [propext, Classical.choice, Quot.sound]
'TriangleC5.class_degree_sum' depends on axioms: [propext, Classical.choice, Quot.sound]
'TriangleC5.sum_arcs_edges' depends on axioms: [propext, Classical.choice, Quot.sound]
'TriangleC5.graph_C5_edge_bound' depends on axioms: [propext, Classical.choice, Quot.sound]
'TriangleM8.sum8' depends on axioms: [propext, Classical.choice, Quot.sound]
'TriangleM8.inverse_lower' depends on axioms: [propext, Classical.choice, Quot.sound]
'TriangleM8.endpoint_impossible' depends on axioms: [propext, Classical.choice, Quot.sound]
'TriangleKnapsack.superadd' depends on axioms: [propext, Classical.choice, Quot.sound]
'TriangleKnapsack.F_mono' depends on axioms: [propext, Classical.choice, Quot.sound]
'TriangleKnapsack.item_exact' depends on axioms: [propext, Quot.sound]
'TriangleKnapsack.list_bound' depends on axioms: [propext, Classical.choice, Quot.sound]
'TriangleKnapsack.feasible_bound' depends on axioms: [propext, Classical.choice, Quot.sound]
'TriangleKnapsack.optimal_valid' depends on axioms: [propext, Quot.sound]
'TriangleKnapsack.optimal_capacity' depends on axioms: [propext]
'TriangleKnapsack.optimal_profit' depends on axioms: [propext, Quot.sound]
'TriangleKnapsack.knapsack_exact' depends on axioms: [propext, Classical.choice, Quot.sound]
INDEPENDENT_IMPORT_EXIT0

```
