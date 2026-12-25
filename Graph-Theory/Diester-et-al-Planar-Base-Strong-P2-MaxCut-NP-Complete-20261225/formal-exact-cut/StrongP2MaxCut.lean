module
public import Mathlib.Algebra.BigOperators.Field
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Data.Fintype.Card
public import Mathlib.Data.Finset.Powerset
public import Mathlib.Tactic

@[expose] public section
namespace StrongP2MaxCut
open Finset
open scoped BigOperators

/-- Finite edge enumeration: for a simple graph, E enumerates each
unordered edge once with either choice of endpoint order. -/
def cutIndicator (a b : Bool) : ℤ := if a ≠ b then 1 else 0

def cutCount {V E : Type*} [Fintype E] (u v : E → V) (σ : V → Bool) : ℤ :=
  ∑ e, cutIndicator (σ (u e)) (σ (v e))

abbrev Spin := Fin 3
def spinValue (a : Spin) : ℤ := (a.val : ℤ)-1

/-- Clone signs of the three ternary spins. -/
def encode (s : Spin) : Fin 2 → Bool :=
  fun i => if s=2 then true else if s=0 then false else i=1

def decode (a b : Bool) : Spin :=
  if a=b then if a then 2 else 0 else 1

theorem decode_encode (s : Spin) : decode (encode s 0) (encode s 1) = s := by
  decide +revert

theorem internal_identity (a b : Bool) :
    cutIndicator a b = 1-(spinValue (decode a b))^2 := by decide +revert

theorem cross_identity (a b : Fin 2 → Bool) :
    (∑ ij : Fin 2 × Fin 2, cutIndicator (a ij.1) (b ij.2)) =
      2-2*spinValue (decode (a 0) (a 1))*spinValue (decode (b 0) (b 1)) := by
  decide +revert

/-- Actual full strong-product edge enumeration: all internal clone edges
and every one of the four cross edges per original edge. -/
abbrev ProductEdge (V E : Type*) := V ⊕ (E × (Fin 2 × Fin 2))

def prodU {V E : Type*} (u : E → V) : ProductEdge V E → V × Fin 2
  | Sum.inl x => (x,0)
  | Sum.inr (e,i,j) => (u e,i)

def prodV {V E : Type*} (v : E → V) : ProductEdge V E → V × Fin 2
  | Sum.inl x => (x,1)
  | Sum.inr (e,i,j) => (v e,j)

def productCut {V E : Type*} [Fintype V] [Fintype E]
    (u v : E → V) (σ : V × Fin 2 → Bool) : ℤ :=
  cutCount (prodU u) (prodV v) σ

def spinEnergy {V E : Type*} [Fintype V] [Fintype E]
    (u v : E → V) (s : V → Spin) : ℤ :=
  -2*(∑ e, spinValue (s (u e))*spinValue (s (v e))) -
    ∑ x, (spinValue (s x))^2

theorem full_product_spin_identity {V E : Type*} [Fintype V] [Fintype E]
    (u v : E → V) (σ : V × Fin 2 → Bool) :
    productCut u v σ = 2*(Fintype.card E : ℤ)+Fintype.card V+
      spinEnergy u v (fun x => decode (σ (x,0)) (σ (x,1))) := by
  unfold productCut cutCount spinEnergy
  rw [Fintype.sum_sum_type]
  simp only [prodU,prodV]
  rw [Fintype.sum_prod_type]
  have hcross (e : E) : (∑ ij : Fin 2 × Fin 2, cutIndicator (σ (u e,ij.1)) (σ (v e,ij.2))) =
      2-2*spinValue (decode (σ (u e,0)) (σ (u e,1)))*spinValue (decode (σ (v e,0)) (σ (v e,1))) :=
    cross_identity (fun i => σ (u e,i)) (fun i => σ (v e,i))
  simp_rw [hcross, internal_identity]
  simp [Finset.sum_sub_distrib, Finset.mul_sum, Finset.sum_mul]
  ring

/-- Private triangle and leaf vertices, and four actual edges per source edge. -/
abbrev GadgetVertex (V E : Type*) := V ⊕ (E × Bool)
abbrev GadgetEdge (E : Type*) := E × Fin 4

def original {V E : Type*} (x : V) : GadgetVertex V E := Sum.inl x
def triangle {V E : Type*} (e : E) : GadgetVertex V E := Sum.inr (e,false)
def leaf {V E : Type*} (e : E) : GadgetVertex V E := Sum.inr (e,true)

def gadgetU {V E : Type*} (u v : E → V) (k : GadgetEdge E) : GadgetVertex V E :=
  if k.2 = 0 then original (u k.1)
  else if k.2 = 1 then original (u k.1)
  else if k.2=2 then original (v k.1)
  else triangle k.1

def gadgetV {V E : Type*} (v : E → V) (k : GadgetEdge E) : GadgetVertex V E :=
  if k.2=0 then original (v k.1)
  else if k.2=1 then triangle k.1
  else if k.2=2 then triangle k.1
  else leaf k.1

/-- Exact private contribution including private vertex penalties. -/
def privateEnergy (a b w x : Spin) : ℤ :=
  -2*spinValue a*spinValue b
  -2*(spinValue a+spinValue b)*spinValue w
  -2*spinValue w*spinValue x
  -(spinValue w)^2-(spinValue x)^2

def edgeReward (a b : Spin) : ℤ := if a=1 ∧ b=1 then 0 else 2

theorem private_upper (a b w x : Spin) : privateEnergy a b w x ≤ edgeReward a b := by
  decide +revert

theorem private_attains (a b : Spin) : ∃ w x, privateEnergy a b w x = edgeReward a b := by
  decide +revert

theorem penalty_active (a : Spin) : (spinValue a)^2 = if a=1 then 0 else 1 := by
  decide +revert

theorem gadget_energy_identity {V E : Type*} [Fintype V] [Fintype E]
    (u v : E → V) (s : GadgetVertex V E → Spin) :
    spinEnergy (gadgetU u v) (gadgetV v) s =
      (∑ e, privateEnergy (s (original (u e))) (s (original (v e)))
        (s (triangle e)) (s (leaf e))) - ∑ x : V, (spinValue (s (original x)))^2 := by
  unfold spinEnergy
  rw [Fintype.sum_prod_type, Fintype.sum_sum_type, Fintype.sum_prod_type]
  simp only [gadgetU,gadgetV,Fin.sum_univ_succ]
  simp only [privateEnergy, original,triangle,leaf]
  simp +decide
  simp only [Finset.sum_add_distrib,Finset.sum_sub_distrib,Finset.sum_neg_distrib,
    ← Finset.mul_sum]
  ring_nf
  simp only [Finset.sum_add_distrib, ← Finset.sum_mul]
  ring

def covered {V E : Type*} [DecidableEq V] [Fintype E]
    (u v : E → V) (U : Finset V) : Finset E :=
  Finset.univ.filter (fun e => u e∈U ∨ v e∈U)

def IsCover {V E : Type*} (u v : E → V) (U : Finset V) : Prop :=
  ∀ e, u e∈U ∨ v e∈U

theorem active_reward {V E : Type*} [Fintype V] [Fintype E] [DecidableEq V]
    (u v : E → V) (s : GadgetVertex V E → Spin) :
    let U := Finset.univ.filter (fun x : V => s (original x)≠1)
    (∑ e, edgeReward (s (original (u e))) (s (original (v e)))) =
      2*(covered u v U).card := by
  classical
  dsimp
  rw [covered,Finset.card_eq_sum_ones, Nat.cast_sum, Finset.mul_sum, Finset.sum_filter]
  apply Finset.sum_congr rfl
  intro e _
  by_cases ha : s (original (u e))=1 <;> by_cases hb : s (original (v e))=1 <;>
    simp [edgeReward,ha,hb]

theorem active_penalty {V E : Type*} [Fintype V] [DecidableEq V]
    (s : GadgetVertex V E → Spin) :
    (∑ x : V, (spinValue (s (original x)))^2) =
      (Finset.univ.filter (fun x : V => s (original x)≠1)).card := by
  classical
  rw [Finset.card_eq_sum_ones, Nat.cast_sum, Finset.sum_filter]
  apply Finset.sum_congr rfl
  intro x _
  rw [penalty_active]
  by_cases h : s (original x)=1 <;> simp [h]

/-- Extend any active set by one endpoint of each uncovered edge. The
result is a cover and costs at most one new vertex per uncovered edge. -/
theorem cover_extension {V E : Type*} [Fintype V] [Fintype E] [DecidableEq V]
    (u v : E → V) (U : Finset V) :
    ∃ C : Finset V, IsCover u v C ∧ C.card ≤ U.card + (Fintype.card E-(covered u v U).card) := by
  classical
  let D : Finset E := Finset.univ \ covered u v U
  let C : Finset V := U ∪ D.image u
  refine ⟨C,?_,?_⟩
  · intro e
    by_cases h : u e∈U ∨ v e∈U
    · rcases h with h|h
      · exact Or.inl (Finset.mem_union_left _ h)
      · exact Or.inr (Finset.mem_union_left _ h)
    · have he : e∈D := by simp [D,covered,h]
      exact Or.inl (Finset.mem_union_right _ (Finset.mem_image.mpr ⟨e,he,rfl⟩))
  · calc
      C.card ≤ U.card+(D.image u).card := Finset.card_union_le _ _
      _ ≤ U.card+D.card := Nat.add_le_add_left (Finset.card_image_le) _
      _ = _ := by simp [D,Finset.card_sdiff]

theorem active_objective_upper {V E : Type*} [Fintype V] [Fintype E] [DecidableEq V]
    (u v : E → V) (C : Finset V) (hmin : ∀ D, IsCover u v D → C.card≤D.card)
    (U : Finset V) :
    2*(covered u v U).card - (U.card : ℤ) ≤
      2*(Fintype.card E : ℤ)-C.card := by
  obtain ⟨D,hD,hcard⟩ := cover_extension u v U
  have h := (hmin D hD).trans hcard
  have he := Finset.card_le_univ (covered u v U)
  omega

theorem gadget_energy_upper {V E : Type*} [Fintype V] [Fintype E] [DecidableEq V]
    (u v : E → V) (C : Finset V) (hmin : ∀ D, IsCover u v D → C.card≤D.card)
    (s : GadgetVertex V E → Spin) :
    spinEnergy (gadgetU u v) (gadgetV v) s ≤ 2*(Fintype.card E : ℤ)-C.card := by
  rw [gadget_energy_identity]
  have hsum : (∑ e, privateEnergy (s (original (u e))) (s (original (v e)))
      (s (triangle e)) (s (leaf e))) ≤
      ∑ e, edgeReward (s (original (u e))) (s (original (v e))) :=
    Finset.sum_le_sum (fun e _ => private_upper _ _ _ _)
  rw [active_reward,active_penalty] at *
  linarith [active_objective_upper u v C hmin (Finset.univ.filter (fun x : V => s (original x)≠1))]

theorem gadget_energy_attains {V E : Type*} [Fintype V] [Fintype E] [DecidableEq V]
    (u v : E → V) (C : Finset V) (hc : IsCover u v C) :
    ∃ s : GadgetVertex V E → Spin,
      spinEnergy (gadgetU u v) (gadgetV v) s=2*(Fintype.card E : ℤ)-C.card := by
  classical
  let s₀ : V → Spin := fun x => if x∈C then 2 else 1
  have hh (e : E) : ∃ w x, privateEnergy (s₀ (u e)) (s₀ (v e)) w x = 2 := by
    obtain ⟨w,x,h⟩ := private_attains (s₀ (u e)) (s₀ (v e))
    refine ⟨w,x,h.trans ?_⟩
    rcases hc e with he|he
    · simp [edgeReward,s₀,he]
    · simp [edgeReward,s₀,he]
  choose w x hx using hh
  let s : GadgetVertex V E → Spin := Sum.elim s₀ (fun p => if p.2 then x p.1 else w p.1)
  refine ⟨s,?_⟩
  rw [gadget_energy_identity]
  have hlocal (e : E) :
      privateEnergy (s (original (u e))) (s (original (v e))) (s (triangle e)) (s (leaf e))=2 := by
    simpa [s,original,triangle,leaf] using hx e
  simp_rw [hlocal]
  have hset : (Finset.univ.filter (fun y : V => s (original y)≠1))=C := by
    ext y
    by_cases hy : y∈C <;> simp [s,s₀,original,hy]
  rw [active_penalty,hset]
  simp
  ring

theorem minimum_cover_exists {V E : Type*} [Fintype V] [DecidableEq V]
    (u v : E → V) :
    ∃ C : Finset V, IsCover u v C ∧ ∀ D, IsCover u v D → C.card≤D.card := by
  classical
  let S : Finset (Finset V) := (Finset.univ : Finset V).powerset.filter (IsCover u v)
  have hS : S.Nonempty := ⟨Finset.univ,by simp [S,IsCover]⟩
  obtain ⟨C,hC,hmin⟩ := S.exists_min_image Finset.card hS
  refine ⟨C,(Finset.mem_filter.mp hC).2,?_⟩
  intro D hD
  exact hmin D (by simp [S,hD])

/-- Complete exact strong-P₂ cut optimum for a minimum source cover. -/
theorem exact_product_cut_for_minimum_cover {V E : Type*}
    [Fintype V] [Fintype E] [DecidableEq V]
    (u v : E → V) (C : Finset V) (hC : IsCover u v C)
    (hmin : ∀ D, IsCover u v D → C.card≤D.card) :
    (∀ σ : GadgetVertex V E × Fin 2 → Bool,
      productCut (gadgetU u v) (gadgetV v) σ ≤
        12*(Fintype.card E : ℤ)+Fintype.card V-C.card) ∧
    (∃ σ : GadgetVertex V E × Fin 2 → Bool,
      productCut (gadgetU u v) (gadgetV v) σ =
        12*(Fintype.card E : ℤ)+Fintype.card V-C.card) := by
  constructor
  · intro σ
    rw [full_product_spin_identity]
    have h := gadget_energy_upper u v C hmin
      (fun x => decode (σ (x,0)) (σ (x,1)))
    simp [GadgetVertex,GadgetEdge] at *
    linarith
  · obtain ⟨s,hs⟩ := gadget_energy_attains u v C hC
    refine ⟨fun p => encode (s p.1) p.2,?_⟩
    rw [full_product_spin_identity]
    simp_rw [decode_encode]
    rw [hs]
    simp [GadgetVertex,GadgetEdge]
    ring

theorem triangle_leaf_cut_upper (a b w x : Bool) :
    cutIndicator a b + cutIndicator a w + cutIndicator b w + cutIndicator w x ≤ 3 := by
  decide +revert

theorem ordinary_gadget_cut_identity {V E : Type*} [Fintype E]
    (u v : E → V) (σ : GadgetVertex V E → Bool) :
    cutCount (gadgetU u v) (gadgetV v) σ =
      ∑ e, (cutIndicator (σ (original (u e))) (σ (original (v e))) +
        cutIndicator (σ (original (u e))) (σ (triangle e)) +
        cutIndicator (σ (original (v e))) (σ (triangle e)) +
        cutIndicator (σ (triangle e)) (σ (leaf e))) := by
  unfold cutCount
  rw [Fintype.sum_prod_type]
  apply Finset.sum_congr rfl
  intro e _
  simp [Fin.sum_univ_succ,gadgetU,gadgetV] <;> (try simp +decide) <;> ring

theorem exact_ordinary_gadget_cut {V E : Type*} [Fintype E] (u v : E → V) :
    (∀ σ : GadgetVertex V E → Bool,
      cutCount (gadgetU u v) (gadgetV v) σ≤3*(Fintype.card E : ℤ)) ∧
    (∃ σ : GadgetVertex V E → Bool,
      cutCount (gadgetU u v) (gadgetV v) σ=3*(Fintype.card E : ℤ)) := by
  constructor
  · intro σ
    rw [ordinary_gadget_cut_identity]
    calc
      _ ≤ ∑ _ : E, (3:ℤ) := Finset.sum_le_sum (fun e _ => triangle_leaf_cut_upper _ _ _ _)
      _ = _ := by simp [mul_comm]
  · let σ : GadgetVertex V E → Bool := Sum.elim (fun _ => false) (fun p => !p.2)
    refine ⟨σ,?_⟩
    rw [ordinary_gadget_cut_identity]
    simp [σ,original,triangle,leaf,cutIndicator,mul_comm]

/-- Both exact optima in the source theorem, with an actual minimum vertex
cover and actual maximizing cuts in the explicitly enumerated full graphs. -/
theorem exact_reduction {V E : Type*} [Fintype V] [Fintype E] [DecidableEq V]
    (u v : E → V) :
    ∃ C : Finset V, IsCover u v C ∧ (∀ D, IsCover u v D → C.card≤D.card) ∧
    (∀ σ : GadgetVertex V E → Bool,
      cutCount (gadgetU u v) (gadgetV v) σ≤3*(Fintype.card E : ℤ)) ∧
    (∃ σ : GadgetVertex V E → Bool,
      cutCount (gadgetU u v) (gadgetV v) σ=3*(Fintype.card E : ℤ)) ∧
    (∀ σ : GadgetVertex V E × Fin 2 → Bool,
      productCut (gadgetU u v) (gadgetV v) σ ≤
        12*(Fintype.card E : ℤ)+Fintype.card V-C.card) ∧
    (∃ σ : GadgetVertex V E × Fin 2 → Bool,
      productCut (gadgetU u v) (gadgetV v) σ =
        12*(Fintype.card E : ℤ)+Fintype.card V-C.card) := by
  obtain ⟨C,hC,hmin⟩ := minimum_cover_exists u v
  obtain ⟨h₁,h₂⟩ := exact_ordinary_gadget_cut u v
  obtain ⟨h₃,h₄⟩ := exact_product_cut_for_minimum_cover u v C hC hmin
  exact ⟨C,hC,hmin,h₁,h₂,h₃,h₄⟩

/-- An edge enumeration of a simple undirected graph contains no loop
and no duplicate unordered edge. -/
def EdgeSimple {V E : Type*} (u v : E → V) : Prop :=
  (∀ e, u e≠v e) ∧
  ∀ e f, ((u e=u f ∧ v e=v f) ∨ (u e=v f ∧ v e=u f)) → e=f

theorem gadget_edge_simple {V E : Type*} (u v : E → V) (h : EdgeSimple u v) :
    EdgeSimple (gadgetU u v) (gadgetV v) := by
  constructor
  · rintro ⟨e,i⟩
    fin_cases i <;> simp [gadgetU,gadgetV,original,triangle,leaf] <;> try exact h.1 e
  · rintro ⟨e,i⟩ ⟨f,j⟩ he
    fin_cases i <;> fin_cases j <;>
      simp [gadgetU,gadgetV,original,triangle,leaf] at he ⊢ <;> try simp +decide at he ⊢
    all_goals try exact (h.2 e f he)
    all_goals first | exact he.2 | exact he | (rcases he with ⟨hh,rfl⟩; exact h.1 e hh) | (rcases he with ⟨hh,rfl⟩; exact h.1 e hh.symm)

/-- The strong-product enumeration preserves lack of loops and uniqueness
of edges, including all four clone edges. -/
theorem product_edge_simple {V E : Type*} (u v : E → V) (h : EdgeSimple u v) :
    EdgeSimple (prodU u) (prodV v) := by
  constructor
  · rintro (x | ⟨e,i,j⟩)
    · simp [prodU,prodV]
    · simp [prodU,prodV,h.1 e]
  · intro a b he
    cases a with
    | inl x =>
      cases b with
      | inl y => simpa [prodU,prodV] using he
      | inr q =>
        rcases q with ⟨e,i,j⟩
        simp [prodU,prodV] at he
        rcases he with ⟨⟨h1,_⟩,⟨h2,_⟩⟩ | ⟨⟨h1,_⟩,⟨h2,_⟩⟩
        · exact False.elim (h.1 e (h1.symm.trans h2))
        · exact False.elim (h.1 e (h2.symm.trans h1))
    | inr p =>
      rcases p with ⟨e,i,j⟩
      cases b with
      | inl y =>
        simp [prodU,prodV] at he
        rcases he with ⟨⟨h1,_⟩,⟨h2,_⟩⟩ | ⟨⟨h1,_⟩,⟨h2,_⟩⟩
        · exact False.elim (h.1 e (h1.trans h2.symm))
        · exact False.elim (h.1 e (h1.trans h2.symm))
      | inr q =>
        rcases q with ⟨f,k,l⟩
        simp [prodU,prodV] at he
        rcases he with ⟨⟨h1,hi⟩,⟨h2,hj⟩⟩ | ⟨⟨h1,hi⟩,⟨h2,hj⟩⟩
        · have hef := h.2 e f (Or.inl ⟨h1,h2⟩)
          simp [hef,hi,hj]
        · have hef := h.2 e f (Or.inr ⟨h1,h2⟩)
          subst f
          exact False.elim (h.1 e h1)

def enumeratedAdj {V E : Type*} (u v : E → V) (x y : V) : Prop :=
  ∃ e, (u e=x ∧ v e=y) ∨ (u e=y ∧ v e=x)

/-- Literal adjacency of the full strong product, not a selected subgraph. -/
theorem product_adjacency_exact {V E : Type*} (u v : E → V)
    (x y : V) (i j : Fin 2) :
    enumeratedAdj (prodU u) (prodV v) (x,i) (y,j) ↔
      (x=y ∧ i≠j) ∨ enumeratedAdj u v x y := by
  constructor
  · rintro ⟨(z|⟨e,k,l⟩),he⟩
    · simp [prodU,prodV] at he
      rcases he with ⟨⟨h1,h2⟩,⟨h3,h4⟩⟩ | ⟨⟨h1,h2⟩,⟨h3,h4⟩⟩
      · exact Or.inl ⟨h1.symm.trans h3, by rw [← h2, ← h4]; decide⟩
      · exact Or.inl ⟨h3.symm.trans h1, by rw [← h4, ← h2]; decide⟩
    · simp [prodU,prodV] at he
      rcases he with ⟨⟨h1,_⟩,⟨h2,_⟩⟩ | ⟨⟨h1,_⟩,⟨h2,_⟩⟩
      · exact Or.inr ⟨e,Or.inl ⟨h1,h2⟩⟩
      · exact Or.inr ⟨e,Or.inr ⟨h1,h2⟩⟩
  · rintro (⟨rfl,hij⟩ | ⟨e,he⟩)
    · refine ⟨Sum.inl x,?_⟩
      fin_cases i <;> fin_cases j <;> simp [prodU,prodV] at hij ⊢
    · rcases he with ⟨h1,h2⟩ | ⟨h1,h2⟩
      · exact ⟨Sum.inr (e,i,j),Or.inl ⟨by simp [prodU,h1],by simp [prodV,h2]⟩⟩
      · exact ⟨Sum.inr (e,j,i),Or.inr ⟨by simp [prodU,h1],by simp [prodV,h2]⟩⟩

#print axioms full_product_spin_identity
#print axioms private_upper
#print axioms private_attains
#print axioms gadget_energy_identity
#print axioms cover_extension
#print axioms gadget_energy_upper
#print axioms gadget_energy_attains
#print axioms exact_product_cut_for_minimum_cover
#print axioms exact_ordinary_gadget_cut
#print axioms exact_reduction
#print axioms gadget_edge_simple
#print axioms product_edge_simple
#print axioms product_adjacency_exact
end StrongP2MaxCut
