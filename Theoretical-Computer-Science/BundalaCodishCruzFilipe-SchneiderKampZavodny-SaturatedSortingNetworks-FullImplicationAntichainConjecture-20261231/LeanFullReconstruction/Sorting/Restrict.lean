import Sorting.Diamond
namespace Sorting
set_option linter.unusedSectionVars false
variable {I : Type*} [DecidableEq I]
namespace Layer
def restrict (L : Layer I) (U : Set I) (hc : closed L U) : Layer U where
  mate i := ⟨L.mate i.val,hc i.val i.property⟩
  inv i := Subtype.ext (L.inv i.val)
  low i := L.low i.val
  opposite i h := L.opposite i.val (fun he => h (Subtype.ext he))

theorem restrict_edge (L : Layer I) (U : Set I) (hc : closed L U) (a b : U) :
    (L.restrict U hc).edge a b ↔ L.edge a.val b.val := by
  unfold edge
  simp [restrict,Subtype.ext_iff]

theorem restrict_mate_val (L : Layer I) (U : Set I) (hc : closed L U) (a : U) :
    ((L.restrict U hc).mate a).val=L.mate a.val := rfl
theorem restrict_free_iff (L : Layer I) (U : Set I) (hc : closed L U) (a : U) :
    (L.restrict U hc).mate a=a ↔ L.mate a.val=a.val :=
  ⟨fun h => congrArg Subtype.val h,fun h => Subtype.ext h⟩

theorem restrict_run (L : Layer I) (U : Set I) (hc : closed L U) (b : I→Bool) (a : U) :
    (L.restrict U hc).run (fun i => b i.val) a = L.run b a.val := by
  unfold run
  simp [restrict,Subtype.ext_iff]
end Layer

theorem restrict_noRepeat (F S : Layer I) (U : Set I) (hF : closed F U) (hS : closed S U)
    (hn : noRepeat F S) : noRepeat (F.restrict U hF) (S.restrict U hS) := by
  intro i hi he
  exact hn i.val (fun h => hi (Subtype.ext h)) (congrArg Subtype.val he)

theorem restrict_output (F S : Layer I) (U : Set I) (hF : closed F U) (hS : closed S U)
    (b : I→Bool) (a : U) :
    output (F.restrict U hF) (S.restrict U hS) (fun i => b i.val) a=output F S b a.val := by
  unfold output
  have h : (F.restrict U hF).run (fun i => b i.val)=fun i => F.run b i.val := funext (F.restrict_run U hF b)
  rw [h,S.restrict_run U hS]

theorem restrict_implies (F S : Layer I) (U : Set I) (hF : closed F U) (hS : closed S U) (a b : U) :
    implies (F.restrict U hF) (S.restrict U hS) a b ↔ implies F S a.val b.val := by
  classical
  constructor
  · intro h x
    have hh := h (fun i : U => x i.val)
    simpa only [restrict_output] using hh
  · intro h x
    let y : I→Bool := fun i => if hi : i∈U then x ⟨i,hi⟩ else false
    have he : (fun i : U => y i.val)=x := by funext i; simp [y,i.property]
    have hh := h y
    rw [←restrict_output F S U hF hS y a,←restrict_output F S U hF hS y b,he] at hh
    exact hh

theorem restrict_strict (F S : Layer I) (U : Set I) (hF : closed F U) (hS : closed S U) (a b : U) :
    strict (F.restrict U hF) (S.restrict U hS) a b ↔ strict F S a.val b.val := by
  simp [strict,Subtype.ext_iff,restrict_implies]

theorem restrict_block (L : Layer I) (U : Set I) (hc : closed L U) (a b : U) :
    b∈(L.restrict U hc).block a ↔ b.val∈L.block a.val := by
  simp [Layer.mem_block,Subtype.ext_iff,Layer.restrict]

theorem restrict_aligned (F S : Layer I) (U : Set I) (hF : closed F U) (hS : closed S U) (a b : U) :
    aligned (F.restrict U hF) (S.restrict U hS) a b ↔ aligned F S a.val b.val := by
  unfold aligned
  simp only [Ne,Layer.restrict_free_iff,restrict_block,Layer.restrict_edge]
  constructor
  · rintro ⟨h₁,h₂,h⟩
    refine ⟨h₁,h₂,?_⟩
    intro x hx
    have hxU := closed_block S U hS a.property hx
    obtain ⟨y,hy,he⟩ := h ⟨x,hxU⟩ hx
    exact ⟨y.val,hy,he⟩
  · rintro ⟨h₁,h₂,h⟩
    refine ⟨h₁,h₂,?_⟩
    intro x hx
    obtain ⟨y,hy,he⟩ := h x.val hx
    exact ⟨⟨y,closed_block S U hS b.property hy⟩,hy,he⟩

variable [Fintype I]

noncomputable def diamondFin (S : Layer I) (i j : I) : Finset I := {i,S.mate i,j,S.mate j}
theorem mem_diamondFin (S : Layer I) (i j a : I) :
    a∈diamondFin S i j ↔ a∈diamond S i j := by
  simp [diamondFin,diamond,Layer.mem_block,or_assoc]
theorem diamond_cast (S : Layer I) (i j : I) : (↑(diamondFin S i j):Set I)=diamond S i j := by
  ext a; exact mem_diamondFin S i j a

theorem diamond_card (F S : Layer I) (hn : noRepeat F S) {i j : I} (ha : aligned F S i j) :
    (diamondFin S i j).card=4 := by
  have hd := S.block_disjoint (aligned_disjoint F S hn ha)
  have hcross (x y : I) (hx : x∈S.block i) (hy : y∈S.block j) : x≠y :=
    fun h => Set.disjoint_left.mp hd hx (h.symm ▸ hy)
  have h₁ := hcross i j ((S.mem_block i i).2 (Or.inl rfl)) ((S.mem_block j j).2 (Or.inl rfl))
  have h₂ := hcross i (S.mate j) ((S.mem_block i i).2 (Or.inl rfl)) ((S.mem_block j _).2 (Or.inr rfl))
  have h₃ := hcross (S.mate i) j ((S.mem_block i _).2 (Or.inr rfl)) ((S.mem_block j j).2 (Or.inl rfl))
  have h₄ := hcross (S.mate i) (S.mate j) ((S.mem_block i _).2 (Or.inr rfl)) ((S.mem_block j _).2 (Or.inr rfl))
  unfold diamondFin
  rw [Finset.card_insert_of_notMem (by simp [Ne.symm ha.1,h₁,h₂]),
    Finset.card_insert_of_notMem (by simp [h₃,h₄]),
    Finset.card_insert_of_notMem (by simp [Ne.symm ha.2.1]),Finset.card_singleton]

theorem restrict_free_card_le (L : Layer I) (U : Finset I) (hc : closed L (↑U:Set I)) :
    (L.restrict (↑U:Set I) hc).free.card≤L.free.card := by
  classical
  let e : (↑U:Set I) ↪ I := ⟨Subtype.val,Subtype.val_injective⟩
  have hsub : (L.restrict (↑U:Set I) hc).free.map e⊆L.free := by
    intro i hi
    obtain ⟨a,ha,rfl⟩ := Finset.mem_map.mp hi
    exact (L.mem_free a.val).2 ((L.restrict_free_iff (↑U:Set I) hc a).1 (((L.restrict (↑U:Set I) hc).mem_free a).1 ha))
  simpa using Finset.card_le_card hsub

theorem restrict_free_card_eq (L : Layer I) (U : Finset I) (hc : closed L (↑U:Set I))
    (h : ∀ i,L.mate i=i→i∈U) : (L.restrict (↑U:Set I) hc).free.card=L.free.card := by
  classical
  let e : (↑U:Set I) ↪ I := ⟨Subtype.val,Subtype.val_injective⟩
  have he : (L.restrict (↑U:Set I) hc).free.map e=L.free := by
    ext i
    rw [Finset.mem_map,L.mem_free]
    constructor
    · rintro ⟨a,ha,rfl⟩
      exact (L.restrict_free_iff (↑U:Set I) hc a).1 (((L.restrict (↑U:Set I) hc).mem_free a).1 ha)
    · intro hi
      exact ⟨⟨i,h i hi⟩,((L.restrict (↑U:Set I) hc).mem_free _).2 ((L.restrict_free_iff (↑U:Set I) hc _).2 hi),rfl⟩
  have hh := congrArg Finset.card he
  simpa using hh
end Sorting

#print axioms Sorting.Layer.restrict
#print axioms Sorting.Layer.restrict_edge
#print axioms Sorting.Layer.restrict_mate_val
#print axioms Sorting.Layer.restrict_free_iff
#print axioms Sorting.Layer.restrict_run
#print axioms Sorting.restrict_noRepeat
#print axioms Sorting.restrict_output
#print axioms Sorting.restrict_implies
#print axioms Sorting.restrict_strict
#print axioms Sorting.restrict_block
#print axioms Sorting.restrict_aligned
#print axioms Sorting.diamondFin
#print axioms Sorting.mem_diamondFin
#print axioms Sorting.diamond_cast
#print axioms Sorting.diamond_card
#print axioms Sorting.restrict_free_card_le
#print axioms Sorting.restrict_free_card_eq
