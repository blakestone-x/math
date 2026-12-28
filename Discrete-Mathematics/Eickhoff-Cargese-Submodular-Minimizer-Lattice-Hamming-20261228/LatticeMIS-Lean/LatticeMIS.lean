import Mathlib.Combinatorics.SimpleGraph.Clique
import Mathlib.Data.Finset.SymmDiff
import Mathlib.Data.Fintype.Sum
import Mathlib.Tactic
import Mathlib.Combinatorics.Hall.Finite

open scoped BigOperators symmDiff
open Finset Set
noncomputable section
namespace LatticeMIS
set_option maxHeartbeats 1000000
set_option linter.unusedSectionVars false
variable {V : Type*} [Fintype V] [DecidableEq V]
variable (G : SimpleGraph V) [DecidableRel G.Adj]

def arcCost {α : Type*} [DecidableEq α] (x y : α) (S : Finset α) : ℝ :=
  if x ∈ S ∧ y ∉ S then 1 else 0

def Submodular {α : Type*} [DecidableEq α] (f : Finset α → ℝ) : Prop :=
  ∀ S T, f (S∪T)+f (S∩T) ≤ f S+f T

def IsMin {α : Type*} (f : Finset α → ℝ) (S : Finset α) : Prop :=
  ∀ T, f S ≤ f T

theorem arcCost_nonneg {α : Type*} [DecidableEq α] (x y : α) (S : Finset α) :
    0 ≤ arcCost x y S := by
  unfold arcCost; split <;> norm_num

theorem arcCost_le_one {α : Type*} [DecidableEq α] (x y : α) (S : Finset α) :
    arcCost x y S ≤ 1 := by
  unfold arcCost; split <;> norm_num

theorem arcCost_submodular {α : Type*} [DecidableEq α] (x y : α) :
    Submodular (arcCost x y) := by
  intro S T
  by_cases hxS : x∈S <;> by_cases hyS : y∈S <;> by_cases hxT : x∈T <;>
    by_cases hyT : y∈T <;> simp [arcCost,hxS,hyS,hxT,hyT]

theorem submodular_add {α : Type*} [DecidableEq α] {f g : Finset α → ℝ}
    (hf : Submodular f) (hg : Submodular g) : Submodular fun S => f S+g S := by
  intro S T
  linarith [hf S T,hg S T]

theorem submodular_mul_nonneg {α : Type*} [DecidableEq α] {f : Finset α → ℝ}
    (hf : Submodular f) {c : ℝ} (hc : 0 ≤ c) : Submodular fun S => c*f S := by
  intro S T
  linarith [mul_le_mul_of_nonneg_left (hf S T) hc]

theorem submodular_sum {α β : Type*} [DecidableEq α] (I : Finset β)
    (f : β → Finset α → ℝ) (hf : ∀ i∈I, Submodular (f i)) :
    Submodular fun S => ∑ i∈I,f i S := by
  intro S T
  rw [← Finset.sum_add_distrib,← Finset.sum_add_distrib]
  exact Finset.sum_le_sum (fun i hi => hf i hi S T)

theorem minimizers_union_inter {α : Type*} [DecidableEq α] {f : Finset α → ℝ}
    (hf : Submodular f) {S T : Finset α} (hS : IsMin f S) (hT : IsMin f T) :
    IsMin f (S∪T) ∧ IsMin f (S∩T) := by
  have he : f S=f T := le_antisymm (hS T) (hT S)
  have h1 := hS (S∪T)
  have h2 := hS (S∩T)
  have h3 := hf S T
  constructor <;> intro U <;> linarith [hS U]

def cut (S : Finset (V ⊕ V)) : ℝ :=
  ∑ i:V, ∑ j:V, if G.Adj i j then arcCost (Sum.inl i) (Sum.inr j) S else 0

def diagonal (S : Finset (V ⊕ V)) : ℝ :=
  ∑ i:V, arcCost (Sum.inl i) (Sum.inr i) S

def perturb (ε : ℝ) (S : Finset (V ⊕ V)) : ℝ :=
  cut G S + ε*diagonal S

def baseFeasible (S : Finset (V ⊕ V)) : Prop :=
  ∀ i j, G.Adj i j → Sum.inl i ∈ S → Sum.inr j ∈ S

def diagFeasible (S : Finset (V ⊕ V)) : Prop :=
  ∀ i, Sum.inl i ∈ S → Sum.inr i ∈ S

def witness (S : Finset (V ⊕ V)) : Finset V :=
  univ.filter (fun i => Sum.inl i ∈ S ∧ Sum.inr i ∉ S)

def hamming (S T : Finset (V ⊕ V)) : ℕ := (S ∆ T).card

theorem mem_witness (S : Finset (V ⊕ V)) (i : V) :
    i ∈ witness S ↔ Sum.inl i ∈ S ∧ Sum.inr i ∉ S := by
  simp [witness]

theorem cut_nonneg (S : Finset (V ⊕ V)) : 0 ≤ cut G S :=
  sum_nonneg (fun i _ => sum_nonneg (fun j _ => by
    split
    · exact arcCost_nonneg _ _ _
    · exact le_rfl))

theorem diag_nonneg (S : Finset (V ⊕ V)) : 0 ≤ diagonal S :=
  sum_nonneg (fun _ _ => arcCost_nonneg _ _ _)

theorem cut_submodular : Submodular (cut G) := by
  apply submodular_sum
  intro i hi
  apply submodular_sum
  intro j hj
  by_cases h : G.Adj i j
  · simpa [h] using (arcCost_submodular (Sum.inl i : V⊕V) (Sum.inr j))
  · simpa [h] using (show Submodular (fun _ : Finset (V⊕V) => (0:ℝ)) from by intro _ _; norm_num)

theorem diagonal_submodular : Submodular (diagonal : Finset (V⊕V)→ℝ) :=
  submodular_sum _ _ (fun i _ => arcCost_submodular (Sum.inl i) (Sum.inr i))

theorem perturb_submodular {ε : ℝ} (hε : 0 ≤ ε) : Submodular (perturb G ε) :=
  submodular_add (cut_submodular G) (submodular_mul_nonneg diagonal_submodular hε)

theorem cut_empty : cut G (∅ : Finset (V⊕V)) = 0 := by
  simp [cut,arcCost]

theorem diagonal_empty : diagonal (∅ : Finset (V⊕V)) = 0 := by
  simp [diagonal,arcCost]

theorem cut_univ : cut G (univ : Finset (V⊕V)) = 0 := by
  simp [cut,arcCost]

theorem diagonal_univ : diagonal (univ : Finset (V⊕V)) = 0 := by
  simp [diagonal,arcCost]

theorem cut_zero_iff (S : Finset (V⊕V)) : cut G S = 0 ↔ baseFeasible G S := by
  unfold cut
  have hn (i j : V) : 0 ≤ (if G.Adj i j then arcCost (Sum.inl i) (Sum.inr j) S else 0) := by
    split
    · exact arcCost_nonneg _ _ _
    · exact le_rfl
  constructor
  · intro h i j hij hx
    have hrow := (Finset.sum_eq_zero_iff_of_nonneg (fun i _ => sum_nonneg (fun j _ => hn i j))).1 h i (mem_univ i)
    have hcell := (Finset.sum_eq_zero_iff_of_nonneg (fun j _ => hn i j)).1 hrow j (mem_univ j)
    simpa [hij,arcCost,hx] using hcell
  · intro h
    apply Finset.sum_eq_zero
    intro i hi
    apply Finset.sum_eq_zero
    intro j hj
    by_cases hij : G.Adj i j
    · by_cases hx : Sum.inl i ∈ S
      · have hy := h i j hij hx
        simp [hij,arcCost,hy]
      · simp [hij,arcCost,hx]
    · simp [hij]

theorem diagonal_zero_iff (S : Finset (V⊕V)) :
    diagonal S = 0 ↔ diagFeasible S := by
  unfold diagonal
  rw [Finset.sum_eq_zero_iff_of_nonneg (fun _ _ => arcCost_nonneg _ _ _)]
  try simp only [mem_univ,true_imp_iff]
  constructor
  · intro h i hi
    have hh := h i
    simp [arcCost,hi] at hh
    exact hh
  · intro h i
    by_cases hx : Sum.inl i∈S
    · simp [arcCost,hx,h i hx]
    · simp [arcCost,hx]

theorem base_min_iff (S : Finset (V⊕V)) : IsMin (cut G) S ↔ baseFeasible G S := by
  rw [← cut_zero_iff]
  constructor
  · intro h
    have hh := h ∅
    rw [cut_empty] at hh
    exact le_antisymm hh (cut_nonneg G S)
  · intro h T
    rw [h]
    exact cut_nonneg G T

theorem perturb_min_iff {ε : ℝ} (hε : 0 < ε) (S : Finset (V⊕V)) :
    IsMin (perturb G ε) S ↔ baseFeasible G S ∧ diagFeasible S := by
  rw [← cut_zero_iff,← diagonal_zero_iff]
  have hn (T : Finset (V⊕V)) : 0 ≤ perturb G ε T :=
    add_nonneg (cut_nonneg G T) (mul_nonneg hε.le (diag_nonneg T))
  constructor
  · intro h
    have hh := h ∅
    have he : perturb G ε ∅ = 0 := by simp [perturb,cut_empty,diagonal_empty]
    rw [he] at hh
    have hzero := le_antisymm hh (hn S)
    change cut G S + ε*diagonal S = 0 at hzero
    have hn1 := cut_nonneg G S
    have hn2 := mul_nonneg hε.le (diag_nonneg S)
    have hzero1 : cut G S=0 := by linarith
    have hzero2 : ε*diagonal S=0 := by linarith
    exact ⟨hzero1,(mul_eq_zero.mp hzero2).resolve_left hε.ne'⟩
  · rintro ⟨h1,h2⟩ T
    simpa [perturb,h1,h2] using hn T

theorem perturb_bound {ε : ℝ} (hε : 0 ≤ ε) (S : Finset (V⊕V)) :
    0 ≤ perturb G ε S-cut G S ∧ perturb G ε S-cut G S ≤ ε*(Fintype.card V:ℝ) := by
  have hdiag : diagonal S ≤ (Fintype.card V:ℝ) := by
    unfold diagonal
    calc
      _ ≤ ∑ _i:V,(1:ℝ) := sum_le_sum (fun _ _ => arcCost_le_one _ _ _)
      _ = _ := by simp
  unfold perturb
  constructor
  · linarith [mul_nonneg hε (diag_nonneg S)]
  · linarith [mul_le_mul_of_nonneg_left hdiag hε]

def repair (S : Finset (V⊕V)) : Finset (V⊕V) :=
  S \ (witness S).image Sum.inl

theorem repair_base {S : Finset (V⊕V)} (hS : baseFeasible G S) :
    baseFeasible G (repair S) := by
  intro i j hij hx
  have hxi : Sum.inl i ∈ S := (Finset.mem_sdiff.mp hx).1
  have hy := hS i j hij hxi
  exact Finset.mem_sdiff.mpr ⟨hy,by simp⟩

theorem repair_diag (S : Finset (V⊕V)) : diagFeasible (repair S) := by
  intro i hx
  have hs := Finset.mem_sdiff.mp hx
  apply Finset.mem_sdiff.mpr
  refine ⟨?_,by simp⟩
  by_contra hn
  exact hs.2 (Finset.mem_image.mpr ⟨i,(mem_witness S i).2 ⟨hs.1,hn⟩,rfl⟩)

theorem repair_hamming (S : Finset (V⊕V)) : hamming S (repair S) = (witness S).card := by
  unfold hamming
  have he : S ∆ repair S = (witness S).image Sum.inl := by
    ext x
    simp only [Finset.mem_symmDiff,repair,Finset.mem_sdiff]
    have hs : x∈(witness S).image Sum.inl → x∈S := by
      intro hx
      obtain ⟨i,hi,rfl⟩ := Finset.mem_image.mp hx
      exact ((mem_witness S i).1 hi).1
    tauto
  rw [he,Finset.card_image_of_injective _ Sum.inl_injective]

theorem witness_lower {S T : Finset (V⊕V)} (hT : diagFeasible T) :
    (witness S).card ≤ hamming S T := by
  let f : V→V⊕V := fun i => if Sum.inl i ∈ T then Sum.inr i else Sum.inl i
  apply Finset.card_le_card_of_injOn f
  · intro i hi
    have h := (mem_witness S i).1 hi
    change f i ∈ S ∆ T
    rw [Finset.mem_symmDiff]
    by_cases hx : Sum.inl i ∈ T
    · right
      simpa [f,hx] using ⟨hT i hx,h.2⟩
    · left
      simpa [f,hx] using h.1
  · intro i hi j hj he
    by_cases hx : Sum.inl i∈T <;> by_cases hy : Sum.inl j∈T <;>
      simp [f,hx,hy] at he <;> tauto

theorem witness_independent {S : Finset (V⊕V)} (hS : baseFeasible G S) :
    G.IsIndepSet (witness S : Set V) := by
  rw [SimpleGraph.isIndepSet_iff]
  intro i hi j hj hne hij
  have hi' := (mem_witness S i).1 hi
  have hj' := (mem_witness S j).1 hj
  exact hj'.2 (hS i j hij hi'.1)

def liftIndep (I : Finset V) : Finset (V⊕V) :=
  I.image Sum.inl ∪ (univ.filter (fun j => ∃ i∈I,G.Adj i j)).image Sum.inr

theorem lift_base (I : Finset V) : baseFeasible G (liftIndep G I) := by
  intro i j hij hi
  have hiI : i∈I := by simpa [liftIndep] using hi
  simp [liftIndep]
  exact ⟨i,hiI,hij⟩

theorem lift_witness {I : Finset V} (hI : G.IsIndepSet (I:Set V)) :
    witness (liftIndep G I) = I := by
  ext i
  rw [mem_witness]
  simp [liftIndep]
  intro hi j hj hij
  by_cases he : j=i
  · subst j
    exact G.loopless.irrefl _ hij
  · exact hI hj hi he hij

/-- Exact nearest-target witness and lower bound, actual directed-cut minimizers. -/
theorem nearest_exact {ε : ℝ} (hε : 0 < ε) {S : Finset (V⊕V)}
    (hS : IsMin (cut G) S) :
    IsMin (perturb G ε) (repair S) ∧
      hamming S (repair S) = (witness S).card ∧
      ∀ T, IsMin (perturb G ε) T → (witness S).card ≤ hamming S T := by
  refine ⟨(perturb_min_iff G hε _).2 ⟨repair_base G ((base_min_iff G _).1 hS),repair_diag S⟩,
    repair_hamming S, fun T hT => witness_lower ((perturb_min_iff G hε T).1 hT).2⟩

/-- Exact independent-set representation of the largest nearest-target distance.
The extrema are witnessed and min/max properties hold for actual submodular minimizers. -/
theorem reverse_reduction {ε : ℝ} (hε : 0 < ε) :
    (∀ S, IsMin (cut G) S → ∃ T, IsMin (perturb G ε) T ∧ hamming S T ≤ G.indepNum) ∧
    ∃ S, IsMin (cut G) S ∧ (∀ T, IsMin (perturb G ε) T → G.indepNum ≤ hamming S T) ∧
      ∃ T, IsMin (perturb G ε) T ∧ hamming S T = G.indepNum := by
  constructor
  · intro S hS
    obtain ⟨hR,hEq,_⟩ := nearest_exact G hε hS
    exact ⟨repair S,hR,hEq.trans_le
      (witness_independent G ((base_min_iff G S).1 hS)).card_le_indepNum⟩
  · obtain ⟨I,hI⟩ := G.exists_isNIndepSet_indepNum
    let S := liftIndep G I
    have hS : IsMin (cut G) S := (base_min_iff G _).2 (lift_base G I)
    have hW : witness S = I := lift_witness G hI.isIndepSet
    obtain ⟨hR,hEq,hL⟩ := nearest_exact G hε hS
    refine ⟨S,hS,?_ ,repair S,hR,?_⟩
    · intro T hT
      have h := hL T hT
      rw [hW,hI.card_eq] at h
      exact h
    · rw [hEq,hW,hI.card_eq]

theorem reverse_zero {ε : ℝ} (hε : 0 < ε) {T : Finset (V⊕V)}
    (hT : IsMin (perturb G ε) T) :
    IsMin (cut G) T ∧ hamming T T = 0 := by
  exact ⟨(base_min_iff G T).2 ((perturb_min_iff G hε T).1 hT).1,by simp [hamming]⟩

end LatticeMIS

namespace FiniteLattice
set_option linter.unusedSectionVars false
variable {α : Type*} [Fintype α] [DecidableEq α]

def InterClosed (L : Finset (Finset α)) : Prop :=
  ∀ S∈L, ∀ T∈L, S∩T∈L

def UnionClosed (L : Finset (Finset α)) : Prop :=
  ∀ S∈L, ∀ T∈L, S∪T∈L

def allInter (L : Finset (Finset α)) : Finset α :=
  univ.filter (fun i => ∀ S∈L,i∈S)

def forcedOut (L : Finset (Finset α)) : Finset α :=
  univ.filter (fun i => ∀ S∈L,i∉S)

def consequence (L : Finset (Finset α)) (i : α) : Finset α :=
  allInter (L.filter (fun S => i∈S))

def implies (L : Finset (Finset α)) (i j : α) : Prop :=
  ∀ S∈L, i∈S → j∈S

def canExtend (L : Finset (Finset α)) (P Q : Finset α) : Prop :=
  ∃ S∈L, P⊆S ∧ Disjoint Q S

def extendBits (L : Finset (Finset α)) (P : Finset α) : Finset α :=
  allInter L ∪ P.biUnion (consequence L)

theorem mem_allInter {L : Finset (Finset α)} {i : α} :
    i∈allInter L ↔ ∀ S∈L,i∈S := by
  simp [allInter]

theorem mem_forcedOut {L : Finset (Finset α)} {i : α} :
    i∈forcedOut L ↔ ∀ S∈L,i∉S := by
  simp [forcedOut]

theorem mem_consequence {L : Finset (Finset α)} {i j : α} :
    j∈consequence L i ↔ implies L i j := by
  simp [consequence,mem_allInter,implies]

theorem allInter_insert (K : Finset (Finset α)) (S : Finset α) :
    allInter (insert S K) = S∩allInter K := by
  ext i
  simp [mem_allInter]

theorem allInter_mem {L K : Finset (Finset α)} (hL : InterClosed L)
    (hK : K⊆L) (hne : K.Nonempty) :
    allInter K∈L := by
  induction K using Finset.induction_on with
  | empty => simp at hne
  | @insert S K hS ih =>
    have hSL : S∈L := hK (mem_insert_self _ _)
    rw [allInter_insert]
    by_cases hKne : K.Nonempty
    · exact hL S hSL (allInter K) (ih (fun T hT => hK (mem_insert_of_mem hT)) hKne)
    · rw [Finset.not_nonempty_iff_eq_empty.mp hKne]
      have hEq : allInter (∅ : Finset (Finset α)) = Finset.univ := by simp [allInter]
      rw [hEq,Finset.inter_univ]
      exact hSL

theorem consequence_mem {L : Finset (Finset α)} (hL : InterClosed L)
    {i : α} (hi : i ∉ forcedOut L) : consequence L i ∈ L := by
  unfold consequence
  apply allInter_mem hL (filter_subset _ _)
  by_contra! h
  apply hi
  rw [mem_forcedOut]
  intro S hS hiS
  have hh : S∈L.filter (fun T => i∈T) := mem_filter.mpr ⟨hS,hiS⟩
  rw [h] at hh
  simp at hh

theorem self_mem_consequence (L : Finset (Finset α)) (i : α) :
    i∈consequence L i := by simp [mem_consequence,implies]

theorem extendBits_mem {L : Finset (Finset α)} {P : Finset α}
    (hne : L.Nonempty) (hi : InterClosed L) (hu : UnionClosed L)
    (hP : Disjoint P (forcedOut L)) : extendBits L P∈L := by
  have hA : allInter L∈L := allInter_mem hi subset_rfl hne
  induction P using Finset.induction_on with
  | empty => simpa [extendBits] using hA
  | @insert i P hiP ih =>
    have hnot : i ∉ forcedOut L := fun hi' =>
      Finset.disjoint_left.mp hP (mem_insert_self _ _) hi'
    have hD : Disjoint P (forcedOut L) :=
      Finset.disjoint_left.mpr (fun j hj hjo => Finset.disjoint_left.mp hP (mem_insert_of_mem hj) hjo)
    have heq : extendBits L (insert i P) = extendBits L P ∪ consequence L i := by
      ext j
      simp [extendBits]
      exact or_congr Iff.rfl or_comm
    rw [heq]
    exact hu _ (ih hD) _ (consequence_mem hi hnot)

theorem extendBits_contains (L : Finset (Finset α)) (P : Finset α) :
    P⊆extendBits L P := by
  intro i hi
  exact mem_union_right _ (mem_biUnion.mpr ⟨i,hi,self_mem_consequence L i⟩)

theorem partial_extension_iff {L : Finset (Finset α)} (hne : L.Nonempty)
    (hi : InterClosed L) (hu : UnionClosed L) (P Q : Finset α) :
    canExtend L P Q ↔
      Disjoint P Q ∧ Disjoint P (forcedOut L) ∧ Disjoint Q (allInter L) ∧
      (∀ i∈P, ∀ j∈Q, ¬implies L i j) := by
  constructor
  · rintro ⟨S,hS,hPS,hQS⟩
    refine ⟨?_,?_,?_,?_⟩
    · exact Finset.disjoint_left.mpr (fun i hi hQi => Finset.disjoint_left.mp hQS hQi (hPS hi))
    · exact Finset.disjoint_left.mpr (fun i hi hF => (mem_forcedOut.mp hF S hS) (hPS hi))
    · exact Finset.disjoint_left.mpr (fun i hi hA => Finset.disjoint_left.mp hQS hi (mem_allInter.mp hA S hS))
    · intro i hi j hj himp
      exact Finset.disjoint_left.mp hQS hj (himp S hS (hPS hi))
  · rintro ⟨hPQ,hPF,hQA,himp⟩
    refine ⟨extendBits L P,extendBits_mem hne hi hu hPF,extendBits_contains L P,?_⟩
    apply Finset.disjoint_left.mpr
    intro j hj hExt
    rw [extendBits,Finset.mem_union,Finset.mem_biUnion] at hExt
    rcases hExt with hA|⟨i,hi',hc⟩
    · exact Finset.disjoint_left.mp hQA hj hA
    · exact himp i hi' j hj (mem_consequence.mp hc)

theorem full_representation {L : Finset (Finset α)} (hne : L.Nonempty)
    (hi : InterClosed L) (hu : UnionClosed L) (S : Finset α) :
    S∈L ↔ allInter L⊆S ∧ Disjoint S (forcedOut L) ∧
      (∀ i∈S, ∀ j, implies L i j → j∈S) := by
  constructor
  · intro hS
    refine ⟨fun i hi => mem_allInter.mp hi S hS,?_,?_⟩
    · exact Finset.disjoint_left.mpr (fun i hi hF => (mem_forcedOut.mp hF S hS) hi)
    · exact fun i hi j himp => himp S hS hi
  · rintro ⟨hA,hF,hImp⟩
    have he : extendBits L S=S := by
      apply le_antisymm _ (extendBits_contains L S)
      intro j hj
      rw [extendBits,Finset.mem_union,Finset.mem_biUnion] at hj
      rcases hj with hj | ⟨i,hi',hc⟩
      · exact hA hj
      · exact hImp i hi' j (mem_consequence.mp hc)
    exact he ▸ extendBits_mem hne hi hu hF

/-- Exact pairwise consistency of arbitrarily many partial bit prescriptions
guarantees a joint lattice member, using the actual closure characterization. -/
theorem pairwise_extend {κ : Type*} [DecidableEq κ] {L : Finset (Finset α)}
    (hne : L.Nonempty) (hi : InterClosed L) (hu : UnionClosed L)
    (I : Finset κ) (P Q : κ→Finset α)
    (hSingle : ∀ i∈I, canExtend L (P i) (Q i))
    (hPair : ∀ i∈I, ∀ j∈I, i≠j → canExtend L (P i∪P j) (Q i∪Q j)) :
    canExtend L (I.biUnion P) (I.biUnion Q) := by
  rw [partial_extension_iff hne hi hu]
  have hs (i : κ) (hi' : i∈I) := (partial_extension_iff hne hi hu _ _).1 (hSingle i hi')
  have hp (i : κ) (hi' : i∈I) (j : κ) (hj : j∈I) (hij : i≠j) :=
    (partial_extension_iff hne hi hu _ _).1 (hPair i hi' j hj hij)
  refine ⟨?_,?_,?_,?_⟩
  · apply Finset.disjoint_left.mpr
    intro x hx hx'
    obtain ⟨i,hi',hP⟩ := mem_biUnion.mp hx
    obtain ⟨j,hj,hQ⟩ := mem_biUnion.mp hx'
    by_cases hij : i=j
    · subst j
      exact Finset.disjoint_left.mp (hs i hi').1 hP hQ
    · exact Finset.disjoint_left.mp (hp i hi' j hj hij).1
        (mem_union_left _ hP) (mem_union_right _ hQ)
  · apply Finset.disjoint_left.mpr
    intro x hx hF
    obtain ⟨i,hi',hP⟩ := mem_biUnion.mp hx
    exact Finset.disjoint_left.mp (hs i hi').2.1 hP hF
  · apply Finset.disjoint_left.mpr
    intro x hx hA
    obtain ⟨i,hi',hQ⟩ := mem_biUnion.mp hx
    exact Finset.disjoint_left.mp (hs i hi').2.2.1 hQ hA
  · intro x hx y hy himp
    obtain ⟨i,hi',hP⟩ := mem_biUnion.mp hx
    obtain ⟨j,hj,hQ⟩ := mem_biUnion.mp hy
    by_cases hij : i=j
    · subst j
      exact (hs i hi').2.2.2 x hP y hQ himp
    · exact (hp i hi' j hj hij).2.2.2 x (mem_union_left _ hP) y (mem_union_right _ hQ) himp

/-- The minimizer family of any finite-valued real submodular function is
an actual finite union/intersection-closed nonempty lattice. -/
def minimizerFamily (f : Finset α → ℝ) : Finset (Finset α) := by
  classical
  exact univ.filter (LatticeMIS.IsMin f)

theorem minimizerFamily_mem (f : Finset α → ℝ) (S : Finset α) :
    S∈minimizerFamily f ↔ LatticeMIS.IsMin f S := by
  classical
  simp [minimizerFamily]

theorem minimizerFamily_closed {f : Finset α → ℝ} (hf : LatticeMIS.Submodular f) :
    InterClosed (minimizerFamily f) ∧ UnionClosed (minimizerFamily f) := by
  constructor <;> intro S hS T hT
  · exact (minimizerFamily_mem f _).2
      (LatticeMIS.minimizers_union_inter hf ((minimizerFamily_mem f _).1 hS)
        ((minimizerFamily_mem f _).1 hT)).2
  · exact (minimizerFamily_mem f _).2
      (LatticeMIS.minimizers_union_inter hf ((minimizerFamily_mem f _).1 hS)
        ((minimizerFamily_mem f _).1 hT)).1

end FiniteLattice



namespace BipartiteCover
set_option linter.unusedSectionVars false
variable {L R : Type*} [Fintype L] [DecidableEq L] [DecidableEq R]

def neighbors (t : L→Finset R) (A : Finset L) : Finset R := A.biUnion t

def IsCover (t : L→Finset R) (C : Finset L) (D : Finset R) : Prop :=
  ∀ i j, j∈t i → i∈C ∨ j∈D

def deficiency (t : L→Finset R) : ℕ :=
  (Finset.univ : Finset (Finset L)).sup (fun A => A.card-(neighbors t A).card)

theorem deficiency_bound (t : L→Finset R) (A : Finset L) :
    A.card ≤ (neighbors t A).card+deficiency t := by
  have h : A.card-(neighbors t A).card ≤ deficiency t :=
    Finset.le_sup (f := fun A => A.card-(neighbors t A).card) (mem_univ A)
  omega

theorem deficiency_attained (t : L→Finset R) :
    ∃ A : Finset L, A.card=(neighbors t A).card+deficiency t := by
  classical
  by_cases h : deficiency t=0
  · exact ⟨∅,by simp [neighbors,h]⟩
  · obtain ⟨A,_,he⟩ := Finset.exists_mem_eq_sup
      (Finset.univ : Finset (Finset L)) (by exact ⟨∅,mem_univ _⟩)
      (fun A => A.card-(neighbors t A).card)
    change deficiency t = A.card-(neighbors t A).card at he
    exact ⟨A,by omega⟩

theorem matching_cover_lower {t : L→Finset R} {J : Finset L}
    (f : J→R) (hf : Function.Injective f) (hmem : ∀ i:J,f i∈t i.val)
    {C : Finset L} {D : Finset R} (hcover : IsCover t C D) :
    J.card ≤ C.card+D.card := by
  classical
  let g (i : J) : C ⊕ D := if hi : i.val∈C then Sum.inl ⟨i.val,hi⟩ else
    Sum.inr ⟨f i,(hcover i.val (f i) (hmem i)).resolve_left hi⟩
  have hg : Function.Injective g := by
    intro i j he
    by_cases hi : i.val∈C <;> by_cases hj : j.val∈C <;> simp [g,hi,hj] at he
    · exact he
    · exact hf he
  simpa using Fintype.card_le_of_injective g hg

/-- Actual finite König bipartite matching/cover equality, derived using
Hall's marriage theorem with dummy vertices and exact deficiency. -/
theorem konig (t : L→Finset R) :
    ∃ (J : Finset L) (f : J→R) (C : Finset L) (D : Finset R),
      Function.Injective f ∧ (∀ i:J,f i∈t i.val) ∧ IsCover t C D ∧
      J.card=C.card+D.card ∧
      (∀ C' D', IsCover t C' D' → C.card+D.card ≤ C'.card+D'.card) := by
  classical
  let d := deficiency t
  let dummy : Finset (Fin d) := Finset.univ
  let extN (i:L) : Finset (R⊕ Fin d) :=
    (t i).image Sum.inl ∪ dummy.image Sum.inr
  have hHall (A : Finset L) : A.card ≤ (A.biUnion extN).card := by
    by_cases hA : A.Nonempty
    · have he : A.biUnion extN =
          (neighbors t A).image Sum.inl ∪ dummy.image Sum.inr := by
        ext x
        rcases x with x|x
        · simp [extN,neighbors]
        · simpa [extN,neighbors,dummy] using hA
      have hdis : Disjoint ((neighbors t A).image (Sum.inl : R→R⊕Fin d))
          (dummy.image Sum.inr) := by
        apply Finset.disjoint_left.mpr
        intro x hx hy
        obtain ⟨i,hi,rfl⟩ := Finset.mem_image.mp hx
        obtain ⟨j,hj,heq⟩ := Finset.mem_image.mp hy
        cases heq
      rw [he,Finset.card_union_of_disjoint hdis,
        Finset.card_image_of_injective _ Sum.inl_injective,
        Finset.card_image_of_injective _ Sum.inr_injective]
      change A.card ≤ (neighbors t A).card+dummy.card
      simpa [dummy,d] using deficiency_bound t A
    · rw [Finset.not_nonempty_iff_eq_empty.mp hA]
      simp
  obtain ⟨F,hF,hFt⟩ := (Finset.all_card_le_biUnion_card_iff_existsInjective' extN).1 hHall
  let J := (Finset.univ : Finset L).filter (fun i => ∃ j : R, F i=Sum.inl j)
  let K := (Finset.univ : Finset L) \ J
  have hJ (i : J) : ∃ j:R,F i.val=Sum.inl j := (mem_filter.mp i.property).2
  let f : J→R := fun i => Classical.choose (hJ i)
  have hf (i : J) : F i.val=Sum.inl (f i) := Classical.choose_spec (hJ i)
  have hfInj : Function.Injective f := by
    intro i j he
    apply Subtype.ext
    apply hF
    rw [hf,hf,he]
  have hfmem (i:J) : f i∈t i.val := by
    have h := hFt i.val
    rw [hf] at h
    simpa [extN] using h
  have hK (i : K) : ∃ j:Fin d,F i.val=Sum.inr j := by
    cases h : F i.val with
    | inl v =>
      exact False.elim ((Finset.mem_sdiff.mp i.property).2 (mem_filter.mpr ⟨mem_univ _,v,h⟩))
    | inr v => exact ⟨v,rfl⟩
  let fd : K→Fin d := fun i => Classical.choose (hK i)
  have hfd (i:K) : F i.val=Sum.inr (fd i) := Classical.choose_spec (hK i)
  have hfdInj : Function.Injective fd := by
    intro i j he
    apply Subtype.ext
    apply hF
    rw [hfd,hfd,he]
  have hKcard : K.card≤d := by simpa using Fintype.card_le_of_injective fd hfdInj
  have hJK : J.card+K.card=Fintype.card L := by
    rw [show K.card=(Fintype.card L)-J.card by
      dsimp [K]
      rw [Finset.card_sdiff_of_subset (Finset.subset_univ J),Finset.card_univ]]
    have hJle := Finset.card_le_univ J
    omega
  have hJlower : Fintype.card L≤J.card+d := by omega
  obtain ⟨A,hA⟩ := deficiency_attained t
  let C := (Finset.univ : Finset L) \ A
  let D := neighbors t A
  have hcover : IsCover t C D := by
    intro i j ht
    by_cases hi : i∈A
    · right; exact mem_biUnion.mpr ⟨i,hi,ht⟩
    · left; simp [C,hi]
  have hCD : C.card+D.card+d=Fintype.card L := by
    have hA' : A.card=D.card+d := hA
    rw [show C.card=Fintype.card L-A.card by
      dsimp [C]
      rw [Finset.card_sdiff_of_subset (Finset.subset_univ A),Finset.card_univ]]
    have hb := Finset.card_le_univ A
    omega
  have hJupper := matching_cover_lower f hfInj hfmem hcover
  have hEq : J.card=C.card+D.card := by omega
  exact ⟨J,f,C,D,hfInj,hfmem,hcover,hEq,fun C' D' hC' =>
    hEq ▸ matching_cover_lower f hfInj hfmem hC'⟩

end BipartiteCover


namespace LatticeWitness
open FiniteLattice
variable {α : Type*} [Fintype α] [DecidableEq α]
set_option linter.unusedSectionVars false

def hamming (S T : Finset α) : ℕ := (S∆T).card

def mandatory (L : Finset (Finset α)) (S : Finset α) : Finset α :=
  (allInter L \ S) ∪ (forcedOut L ∩ S)

def FreeCover (L : Finset (Finset α)) (S F : Finset α) : Prop :=
  mandatory L S ⊆ F ∧
    ∀ i∈S, ∀ j∉S, implies L i j → i∈F ∨ j∈F

theorem freeCover_extend_iff {L : Finset (Finset α)} (hne : L.Nonempty)
    (hi : InterClosed L) (hu : UnionClosed L) (S F : Finset α) :
    FreeCover L S F ↔ canExtend L (S \ F) ((Finset.univ \ S) \ F) := by
  rw [partial_extension_iff hne hi hu]
  constructor
  · rintro ⟨hM,hC⟩
    refine ⟨?_,?_,?_,?_⟩
    · exact Finset.disjoint_left.mpr (fun i hi' hj =>
        (Finset.mem_sdiff.mp (Finset.mem_sdiff.mp hj).1).2 (Finset.mem_sdiff.mp hi').1)
    · apply Finset.disjoint_left.mpr
      intro i hi' hfo
      exact (Finset.mem_sdiff.mp hi').2 (hM (mem_union_right _ (mem_inter.mpr ⟨hfo,(mem_sdiff.mp hi').1⟩)))
    · apply Finset.disjoint_left.mpr
      intro j hj hA
      exact (Finset.mem_sdiff.mp hj).2 (hM (mem_union_left _
        (mem_sdiff.mpr ⟨hA,(mem_sdiff.mp (mem_sdiff.mp hj).1).2⟩)))
    · intro i hi' j hj himp
      rcases hC i (mem_sdiff.mp hi').1 j (mem_sdiff.mp (mem_sdiff.mp hj).1).2 himp with hf|hf
      · exact (mem_sdiff.mp hi').2 hf
      · exact (mem_sdiff.mp hj).2 hf
  · rintro ⟨hdis,hP,hQ,hI⟩
    refine ⟨?_,?_⟩
    · intro i hi'
      by_contra hF
      rcases Finset.mem_union.mp hi' with hA|hB
      · exact Finset.disjoint_left.mp hQ (mem_sdiff.mpr
          ⟨mem_sdiff.mpr ⟨mem_univ _,(mem_sdiff.mp hA).2⟩,hF⟩) (mem_sdiff.mp hA).1
      · exact Finset.disjoint_left.mp hP (mem_sdiff.mpr ⟨(mem_inter.mp hB).2,hF⟩)
          (mem_inter.mp hB).1
    · intro i hi' j hj himp
      by_contra! hF
      exact hI i (mem_sdiff.mpr ⟨hi',hF.1⟩) j
        (mem_sdiff.mpr ⟨mem_sdiff.mpr ⟨mem_univ _,hj⟩,hF.2⟩) himp

theorem freeCover_from_target {L : Finset (Finset α)} (hne : L.Nonempty)
    (hi : InterClosed L) (hu : UnionClosed L) (S : Finset α) {T : Finset α}
    (hT : T∈L) : FreeCover L S (S∆T) := by
  apply (freeCover_extend_iff hne hi hu S _).2
  refine ⟨T,hT,?_,?_⟩
  · intro i hi'
    by_contra hn
    exact (mem_sdiff.mp hi').2 (Finset.mem_symmDiff.mpr (Or.inl ⟨(mem_sdiff.mp hi').1,hn⟩))
  · apply Finset.disjoint_left.mpr
    intro j hj hTj
    exact (mem_sdiff.mp hj).2 (Finset.mem_symmDiff.mpr (Or.inr
      ⟨hTj,(mem_sdiff.mp (mem_sdiff.mp hj).1).2⟩))

theorem target_from_freeCover {L : Finset (Finset α)} (hne : L.Nonempty)
    (hi : InterClosed L) (hu : UnionClosed L) {S F : Finset α} (hF : FreeCover L S F) :
    ∃ T∈L, S∆T⊆F := by
  obtain ⟨T,hT,hP,hQ⟩ := (freeCover_extend_iff hne hi hu S F).1 hF
  refine ⟨T,hT,?_⟩
  intro i hi'
  by_contra hn
  rcases Finset.mem_symmDiff.mp hi' with ⟨hS,hT'⟩|⟨hT',hS⟩
  · exact hT' (hP (mem_sdiff.mpr ⟨hS,hn⟩))
  · exact Finset.disjoint_left.mp hQ (mem_sdiff.mpr ⟨mem_sdiff.mpr ⟨mem_univ _,hS⟩,hn⟩) hT'

theorem nearest_via_freeCover {L : Finset (Finset α)} (hne : L.Nonempty)
    (hi : InterClosed L) (hu : UnionClosed L) (S : Finset α) (n : ℕ) :
    (∃ T∈L, hamming S T ≤ n) ↔ ∃ F, FreeCover L S F ∧ F.card≤n := by
  constructor
  · rintro ⟨T,hT,hn⟩
    exact ⟨S∆T,freeCover_from_target hne hi hu S hT,hn⟩
  · rintro ⟨F,hF,hn⟩
    obtain ⟨T,hT,hsub⟩ := target_from_freeCover hne hi hu hF
    exact ⟨T,hT,(Finset.card_le_card hsub).trans hn⟩

end LatticeWitness


namespace LatticeWitness
open FiniteLattice
variable {α : Type*} [Fintype α] [DecidableEq α]

set_option linter.unusedSectionVars false

abbrev WitnessType (α : Type*) := α ⊕ (α ⊕ (α×α))

def positiveBits : WitnessType α→Finset α
  | Sum.inl _ => ∅
  | Sum.inr (Sum.inl i) => {i}
  | Sum.inr (Sum.inr (i,_)) => {i}

def negativeBits : WitnessType α→Finset α
  | Sum.inl i => {i}
  | Sum.inr (Sum.inl _) => ∅
  | Sum.inr (Sum.inr (_,j)) => {j}

def coordinates (w : WitnessType α) : Finset α := positiveBits w ∪ negativeBits w

def valid (L : Finset (Finset α)) : WitnessType α→Prop
  | Sum.inl i => i∈allInter L
  | Sum.inr (Sum.inl i) => i∈forcedOut L
  | Sum.inr (Sum.inr (i,j)) => i≠j ∧ implies L i j

def fits (S : Finset α) (w : WitnessType α) : Prop :=
  positiveBits w ⊆ S ∧ Disjoint (negativeBits w) S

def packing (L : Finset (Finset α)) (S : Finset α) (W : Finset (WitnessType α)) : Prop :=
  (∀ w∈W, valid L w ∧ fits S w) ∧
  (∀ w∈W, ∀ v∈W, w≠v → Disjoint (coordinates w) (coordinates v))

theorem valid_not_fits {L : Finset (Finset α)} {T : Finset α} (hT : T∈L)
    {w : WitnessType α} (hw : valid L w) : ¬ fits T w := by
  rcases w with i|i|⟨i,j⟩
  · intro h
    exact Finset.disjoint_left.mp h.2 (mem_singleton_self i) (mem_allInter.mp hw T hT)
  · intro h
    exact mem_forcedOut.mp hw T hT (h.1 (mem_singleton_self i))
  · intro h
    exact Finset.disjoint_left.mp h.2 (mem_singleton_self j)
      (hw.2 T hT (h.1 (mem_singleton_self i)))

theorem mismatch_of_witness {L : Finset (Finset α)} {S T : Finset α} (hT : T∈L)
    {w : WitnessType α} (hw : valid L w) (hS : fits S w) :
    ∃ i∈coordinates w,i∈S∆T := by
  by_contra! h
  apply valid_not_fits hT hw
  refine ⟨?_,?_⟩
  · intro i hi
    by_contra hn
    exact h i (mem_union_left _ hi) (mem_symmDiff.mpr (Or.inl ⟨hS.1 hi,hn⟩))
  · apply Finset.disjoint_left.mpr
    intro i hi hTi
    exact h i (mem_union_right _ hi) (mem_symmDiff.mpr
      (Or.inr ⟨hTi,fun hSi => Finset.disjoint_left.mp hS.2 hi hSi⟩))

theorem packing_lower {L : Finset (Finset α)} {S T : Finset α}
    {W : Finset (WitnessType α)} (hT : T∈L) (hW : packing L S W) :
    W.card≤hamming S T := by
  classical
  have hex (w:W) := mismatch_of_witness hT (hW.1 w.val w.property).1 (hW.1 w.val w.property).2
  let f (w:W) : (S∆T : Finset α) :=
    ⟨Classical.choose (hex w),(Classical.choose_spec (hex w)).2⟩
  have hf : Function.Injective f := by
    intro w v he
    by_contra hn
    have hne : w.val≠v.val := fun hh => hn (Subtype.ext hh)
    have hw := (Classical.choose_spec (hex w)).1
    have hv := (Classical.choose_spec (hex v)).1
    have hEq : (f w).val = (f v).val := congrArg Subtype.val he
    change Classical.choose (hex w) = Classical.choose (hex v) at hEq
    exact Finset.disjoint_left.mp (hW.2 w.val w.property v.val v.property hne) hw (hEq.symm ▸ hv)
  unfold hamming
  simpa using Fintype.card_le_of_injective f hf

def singleWitness (S : Finset α) (i : α) : WitnessType α :=
  if i∈S then Sum.inr (Sum.inl i) else Sum.inl i

theorem singleWitness_coords (S : Finset α) (i : α) :
    coordinates (singleWitness S i) = {i} := by
  by_cases h : i∈S <;> simp [singleWitness,h,coordinates,positiveBits,negativeBits]

theorem singleWitness_inj (S : Finset α) : Function.Injective (singleWitness S) := by
  intro i j he
  have h := congrArg coordinates he
  rw [singleWitness_coords,singleWitness_coords] at h
  simpa using h

theorem singleWitness_valid_fit {L : Finset (Finset α)} {S : Finset α} {i : α}
    (hi : i∈mandatory L S) :
    valid L (singleWitness S i) ∧ fits S (singleWitness S i) := by
  by_cases h : i∈S
  · have hf : i∈forcedOut L := by
      rcases Finset.mem_union.mp hi with ha|hb
      · exact ((mem_sdiff.mp ha).2 h).elim
      · exact (mem_inter.mp hb).1
    simp [singleWitness,h,valid,fits,positiveBits,negativeBits,hf]
  · have ha : i∈allInter L := by
      rcases Finset.mem_union.mp hi with ha|hb
      · exact (mem_sdiff.mp ha).1
      · exact (h (mem_inter.mp hb).2).elim
    simp [singleWitness,h,valid,fits,positiveBits,negativeBits,ha]

def correctPos (L : Finset (Finset α)) (S : Finset α) : Finset α :=
  S \ mandatory L S

def correctNeg (L : Finset (Finset α)) (S : Finset α) : Finset α :=
  (Finset.univ \ S) \ mandatory L S

def conflictNeighbors (L : Finset (Finset α)) (S : Finset α)
    (i : correctPos L S) : Finset (correctNeg L S) := by
  classical
  exact univ.filter (fun j => implies L i.val j.val)

theorem conflict_mem {L : Finset (Finset α)} {S : Finset α}
    (i : correctPos L S) (j : correctNeg L S) :
    j∈conflictNeighbors L S i ↔ implies L i.val j.val := by
  classical
  simp [conflictNeighbors]

/-- Fixed S has a disjoint family of one- or two-coordinate contradiction
witnesses attaining its nearest distance to the target lattice. -/
theorem nearest_packing {L : Finset (Finset α)} (hne : L.Nonempty)
    (hi : InterClosed L) (hu : UnionClosed L) (S : Finset α) :
    ∃ W : Finset (WitnessType α), packing L S W ∧
      (∃ T∈L, hamming S T = W.card) ∧
      (∀ T∈L, W.card≤hamming S T) := by
  classical
  let F := mandatory L S
  let P := correctPos L S
  let Q := correctNeg L S
  obtain ⟨J,f,C,D,hfinj,hfmem,hcover,hEq,hmin⟩ :=
    BipartiteCover.konig (conflictNeighbors L S)
  let pw (i : J) : WitnessType α := Sum.inr (Sum.inr (i.val.val,(f i).val))
  let U := F.image (singleWitness S)
  let M := (Finset.univ : Finset J).image pw
  let W := U ∪ M
  have hPwInj : Function.Injective pw := by
    intro i j he
    simp [pw] at he
    exact he.1
  have hPwValid (i:J) : valid L (pw i) ∧ fits S (pw i) := by
    have hI : i.val.val∈S := (Finset.mem_sdiff.mp i.val.property).1
    have hN : (f i).val∉S := (Finset.mem_sdiff.mp (Finset.mem_sdiff.mp (f i).property).1).2
    have hImp := (conflict_mem i.val (f i)).1 (hfmem i)
    have hne' : i.val.val≠(f i).val := fun h => hN (h ▸ hI)
    simp [pw,valid,fits,positiveBits,negativeBits,hI,hN,hImp,hne']
  have hPwCoords (i:J) : coordinates (pw i) = {i.val.val,(f i).val} := by
    simp [coordinates,pw,positiveBits,negativeBits]
  have hDis : Disjoint U M := by
    apply Finset.disjoint_left.mpr
    intro w hw hm
    obtain ⟨i,hi',rfl⟩ := Finset.mem_image.mp hw
    obtain ⟨j,_,he⟩ := Finset.mem_image.mp hm
    by_cases h : i∈S <;> simp [singleWitness,h,pw] at he
  have hWcard : W.card = F.card+J.card := by
    rw [show W=U∪M from rfl,Finset.card_union_of_disjoint hDis]
    change (F.image (singleWitness S)).card + ((Finset.univ : Finset J).image pw).card = _
    rw [Finset.card_image_of_injective _ (singleWitness_inj S),
      Finset.card_image_of_injective _ hPwInj,Finset.card_univ,Fintype.card_coe]
  have hW : packing L S W := by
    constructor
    · intro w hw
      rcases Finset.mem_union.mp hw with hw|hw
      · obtain ⟨i,hi',rfl⟩ := Finset.mem_image.mp hw
        exact singleWitness_valid_fit hi'
      · obtain ⟨i,_,rfl⟩ := Finset.mem_image.mp hw
        exact hPwValid i
    · intro w hw v hv hne'
      rcases Finset.mem_union.mp hw with hw|hw <;> rcases Finset.mem_union.mp hv with hv|hv
      · obtain ⟨i,hi',rfl⟩ := Finset.mem_image.mp hw
        obtain ⟨j,hj',rfl⟩ := Finset.mem_image.mp hv
        rw [singleWitness_coords,singleWitness_coords]
        have h : i≠j := fun h => hne' (congrArg (singleWitness S) h)
        simpa using h
      · obtain ⟨i,hi',rfl⟩ := Finset.mem_image.mp hw
        obtain ⟨j,_,rfl⟩ := Finset.mem_image.mp hv
        rw [singleWitness_coords,hPwCoords]
        have h1 : j.val.val∉F := (mem_sdiff.mp j.val.property).2
        have h2 : (f j).val∉F := (mem_sdiff.mp (f j).property).2
        simp only [Finset.disjoint_singleton_left,Finset.mem_insert,Finset.mem_singleton,not_or]
        exact ⟨fun e => h1 (e ▸ hi'),fun e => h2 (e ▸ hi')⟩
      · obtain ⟨i,_,rfl⟩ := Finset.mem_image.mp hw
        obtain ⟨j,hj',rfl⟩ := Finset.mem_image.mp hv
        rw [hPwCoords,singleWitness_coords]
        have h1 : i.val.val∉F := (mem_sdiff.mp i.val.property).2
        have h2 : (f i).val∉F := (mem_sdiff.mp (f i).property).2
        simp only [Finset.disjoint_singleton_right,Finset.mem_insert,Finset.mem_singleton,not_or]
        exact ⟨fun e => h1 (e.symm ▸ hj'),fun e => h2 (e.symm ▸ hj')⟩
      · obtain ⟨i,_,rfl⟩ := Finset.mem_image.mp hw
        obtain ⟨j,_,rfl⟩ := Finset.mem_image.mp hv
        rw [hPwCoords,hPwCoords]
        have hneI : i≠j := fun h => hne' (congrArg pw h)
        have h1 : i.val.val≠j.val.val := fun h => hneI (Subtype.ext (Subtype.ext h))
        have h2 : (f i).val≠(f j).val := fun h => hneI (hfinj (Subtype.ext h))
        have h3 : i.val.val≠(f j).val := fun h => (mem_sdiff.mp (mem_sdiff.mp (f j).property).1).2
          (h ▸ (mem_sdiff.mp i.val.property).1)
        have h4 : (f i).val≠j.val.val := fun h => (mem_sdiff.mp (mem_sdiff.mp (f i).property).1).2
          (h.symm ▸ (mem_sdiff.mp j.val.property).1)
        apply Finset.disjoint_left.mpr
        intro x hx hy
        simp only [Finset.mem_insert,Finset.mem_singleton] at hx hy
        rcases hx with h|h <;> rcases hy with h'|h'
        · exact h1 (h.symm.trans h')
        · exact h3 (h.symm.trans h')
        · exact h4 (h.symm.trans h')
        · exact h2 (h.symm.trans h')
  let F' := F ∪ C.image Subtype.val ∪ D.image Subtype.val
  have hFcover : FreeCover L S F' := by
    refine ⟨fun x hx => mem_union_left _ (mem_union_left _ hx),?_⟩
    intro i hi' j hj himp
    by_cases hFi : i∈F
    · exact Or.inl (mem_union_left _ (mem_union_left _ hFi))
    by_cases hFj : j∈F
    · exact Or.inr (mem_union_left _ (mem_union_left _ hFj))
    have iP : i∈P := mem_sdiff.mpr ⟨hi',hFi⟩
    have jQ : j∈Q := mem_sdiff.mpr ⟨mem_sdiff.mpr ⟨mem_univ _,hj⟩,hFj⟩
    rcases hcover ⟨i,iP⟩ ⟨j,jQ⟩ ((conflict_mem _ _).2 himp) with hC|hD
    · exact Or.inl (mem_union_left _ (mem_union_right _ (mem_image.mpr ⟨_,hC,rfl⟩)))
    · exact Or.inr (mem_union_right _ (mem_image.mpr ⟨_,hD,rfl⟩))
  have hFcard : F'.card≤W.card := by
    rw [hWcard,hEq]
    unfold F'
    have hh := Finset.card_union_le (F ∪ C.image Subtype.val) (D.image Subtype.val)
    have hh' := Finset.card_union_le F (C.image Subtype.val)
    rw [Finset.card_image_of_injective D Subtype.val_injective] at hh
    rw [Finset.card_image_of_injective C Subtype.val_injective] at hh'
    omega
  obtain ⟨T,hT,hsub⟩ := target_from_freeCover hne hi hu hFcover
  refine ⟨W,hW,⟨T,hT,?_⟩,fun U hU => packing_lower hU hW⟩
  exact le_antisymm ((Finset.card_le_card hsub).trans hFcard) (packing_lower hT hW)

end LatticeWitness


namespace LatticeWitness
open FiniteLattice
variable {α : Type*} [Fintype α] [DecidableEq α]
set_option linter.unusedSectionVars false

abbrev Candidate (L L' : Finset (Finset α)) :=
  {w : WitnessType α // valid L' w ∧ canExtend L (positiveBits w) (negativeBits w)}

def witnessGraph (L L' : Finset (Finset α)) : SimpleGraph (Candidate L L') where
  Adj w v := w ≠ v ∧ (¬Disjoint (coordinates w.val) (coordinates v.val) ∨
    ¬canExtend L (positiveBits w.val ∪ positiveBits v.val)
      (negativeBits w.val ∪ negativeBits v.val))
  symm := by
    intro w v h
    refine ⟨Ne.symm h.1,?_⟩
    rcases h.2 with h|h
    · exact Or.inl (fun hd => h hd.symm)
    · exact Or.inr (fun hh => h (by simpa only [Finset.union_comm] using hh))
  loopless := ⟨fun w h => h.1 rfl⟩

theorem witness_set_realization {L L' : Finset (Finset α)} (hne : L.Nonempty)
    (hi : InterClosed L) (hu : UnionClosed L) (J : Finset (Candidate L L'))
    (hJ : (witnessGraph L L').IsIndepSet J) :
    ∃ S∈L, ∀ T∈L', J.card≤hamming S T := by
  classical
  have hPair (i) (hi' : i∈J) (j) (hj : j∈J) (hne' : i≠j) :
      Disjoint (coordinates i.val) (coordinates j.val) ∧
      canExtend L (positiveBits i.val ∪ positiveBits j.val)
        (negativeBits i.val ∪ negativeBits j.val) := by
    have hn := hJ hi' hj hne'
    change ¬ (i≠j ∧ (¬Disjoint (coordinates i.val) (coordinates j.val) ∨
      ¬canExtend L (positiveBits i.val ∪ positiveBits j.val)
        (negativeBits i.val ∪ negativeBits j.val))) at hn
    tauto
  obtain ⟨S,hS,hP,hQ⟩ := pairwise_extend hne hi hu J
    (fun w => positiveBits w.val) (fun w => negativeBits w.val)
    (fun w _ => w.property.2) (fun i hi' j hj hn => (hPair i hi' j hj hn).2)
  let W : Finset (WitnessType α) := J.image Subtype.val
  have hcard : W.card=J.card := Finset.card_image_of_injective _ Subtype.val_injective
  have hW : packing L' S W := by
    constructor
    · intro w hw
      obtain ⟨i,hi',rfl⟩ := Finset.mem_image.mp hw
      refine ⟨i.property.1,?_,?_⟩
      · intro x hx
        exact hP (mem_biUnion.mpr ⟨i,hi',hx⟩)
      · apply Finset.disjoint_left.mpr
        intro x hx hx'
        exact Finset.disjoint_left.mp hQ (mem_biUnion.mpr ⟨i,hi',hx⟩) hx'
    · intro w hw v hv hn
      obtain ⟨i,hi',rfl⟩ := Finset.mem_image.mp hw
      obtain ⟨j,hj,rfl⟩ := Finset.mem_image.mp hv
      exact (hPair i hi' j hj (fun he => hn (congrArg Subtype.val he))).1
  refine ⟨S,hS,fun T hT => ?_⟩
  rw [← hcard]
  exact packing_lower hT hW

theorem nearest_witness_set {L L' : Finset (Finset α)} (hne' : L'.Nonempty)
    (hi' : InterClosed L') (hu' : UnionClosed L') {S : Finset α} (hS : S∈L) :
    ∃ J : Finset (Candidate L L'), (witnessGraph L L').IsIndepSet J ∧
      (∃ T∈L', hamming S T = J.card) ∧ (∀ T∈L', J.card≤hamming S T) := by
  classical
  obtain ⟨W,hW,heq,hlower⟩ := nearest_packing hne' hi' hu' S
  let f (w:W) : Candidate L L' :=
    ⟨w.val,(hW.1 w.val w.property).1,⟨S,hS,(hW.1 w.val w.property).2⟩⟩
  let J := (Finset.univ : Finset W).image f
  have hinj : Function.Injective f := fun i j he => Subtype.ext (congrArg (fun x : Candidate L L' => x.val) he)
  have hc : J.card=W.card := by
    change ((Finset.univ : Finset W).image f).card=_
    rw [Finset.card_image_of_injective _ hinj,Finset.card_univ,Fintype.card_coe]
  refine ⟨J,?_,?_,?_⟩
  · intro i hi j hj hn ha
    obtain ⟨w,_,rfl⟩ := Finset.mem_image.mp hi
    obtain ⟨v,_,rfl⟩ := Finset.mem_image.mp hj
    have hne : w.val≠v.val := fun e => hn (congrArg f (Subtype.ext e))
    rcases ha.2 with h|h
    · exact h (hW.2 w.val w.property v.val v.property hne)
    · apply h
      refine ⟨S,hS,?_,?_⟩
      · exact union_subset (hW.1 w.val w.property).2.1 (hW.1 v.val v.property).2.1
      · exact Finset.disjoint_union_left.mpr
          ⟨(hW.1 w.val w.property).2.2,(hW.1 v.val v.property).2.2⟩
  · simpa only [hc] using heq
  · simpa only [hc] using hlower

/-- The exact directed Hausdorff threshold equals the independence-number
threshold of the actual unary/pair contradiction witness graph. -/
theorem directedHausdorff_iff_independent {L L' : Finset (Finset α)}
    (hne : L.Nonempty) (hi : InterClosed L) (hu : UnionClosed L)
    (hne' : L'.Nonempty) (hi' : InterClosed L') (hu' : UnionClosed L') (n : ℕ) :
    (∃ S∈L, ∀ T∈L', n≤hamming S T) ↔
    ∃ J : Finset (Candidate L L'), (witnessGraph L L').IsIndepSet J ∧ n≤J.card := by
  classical
  constructor
  · rintro ⟨S,hS,hS'⟩
    obtain ⟨J,hJ,⟨T,hT,he⟩,_⟩ := nearest_witness_set hne' hi' hu' hS
    exact ⟨J,hJ,he ▸ hS' T hT⟩
  · rintro ⟨J,hJ,hcard⟩
    obtain ⟨S,hS,hbound⟩ := witness_set_realization hne hi hu J hJ
    exact ⟨S,hS,fun T hT => hcard.trans (hbound T hT)⟩

end LatticeWitness

#print axioms LatticeMIS.arcCost_nonneg
#print axioms LatticeMIS.arcCost_le_one
#print axioms LatticeMIS.arcCost_submodular
#print axioms LatticeMIS.submodular_add
#print axioms LatticeMIS.submodular_mul_nonneg
#print axioms LatticeMIS.submodular_sum
#print axioms LatticeMIS.minimizers_union_inter
#print axioms LatticeMIS.mem_witness
#print axioms LatticeMIS.cut_nonneg
#print axioms LatticeMIS.diag_nonneg
#print axioms LatticeMIS.cut_submodular
#print axioms LatticeMIS.diagonal_submodular
#print axioms LatticeMIS.perturb_submodular
#print axioms LatticeMIS.cut_empty
#print axioms LatticeMIS.diagonal_empty
#print axioms LatticeMIS.cut_univ
#print axioms LatticeMIS.diagonal_univ
#print axioms LatticeMIS.cut_zero_iff
#print axioms LatticeMIS.diagonal_zero_iff
#print axioms LatticeMIS.base_min_iff
#print axioms LatticeMIS.perturb_min_iff
#print axioms LatticeMIS.perturb_bound
#print axioms LatticeMIS.repair_base
#print axioms LatticeMIS.repair_diag
#print axioms LatticeMIS.repair_hamming
#print axioms LatticeMIS.witness_lower
#print axioms LatticeMIS.witness_independent
#print axioms LatticeMIS.lift_base
#print axioms LatticeMIS.lift_witness
#print axioms LatticeMIS.nearest_exact
#print axioms LatticeMIS.reverse_reduction
#print axioms LatticeMIS.reverse_zero
#print axioms FiniteLattice.mem_allInter
#print axioms FiniteLattice.mem_forcedOut
#print axioms FiniteLattice.mem_consequence
#print axioms FiniteLattice.allInter_insert
#print axioms FiniteLattice.allInter_mem
#print axioms FiniteLattice.consequence_mem
#print axioms FiniteLattice.self_mem_consequence
#print axioms FiniteLattice.extendBits_mem
#print axioms FiniteLattice.extendBits_contains
#print axioms FiniteLattice.partial_extension_iff
#print axioms FiniteLattice.full_representation
#print axioms FiniteLattice.pairwise_extend
#print axioms FiniteLattice.minimizerFamily_mem
#print axioms FiniteLattice.minimizerFamily_closed
#print axioms BipartiteCover.deficiency_bound
#print axioms BipartiteCover.deficiency_attained
#print axioms BipartiteCover.matching_cover_lower
#print axioms BipartiteCover.konig
#print axioms LatticeWitness.freeCover_extend_iff
#print axioms LatticeWitness.freeCover_from_target
#print axioms LatticeWitness.target_from_freeCover
#print axioms LatticeWitness.nearest_via_freeCover
#print axioms LatticeWitness.valid_not_fits
#print axioms LatticeWitness.mismatch_of_witness
#print axioms LatticeWitness.packing_lower
#print axioms LatticeWitness.singleWitness_coords
#print axioms LatticeWitness.singleWitness_inj
#print axioms LatticeWitness.singleWitness_valid_fit
#print axioms LatticeWitness.conflict_mem
#print axioms LatticeWitness.nearest_packing
#print axioms LatticeWitness.witness_set_realization
#print axioms LatticeWitness.nearest_witness_set
#print axioms LatticeWitness.directedHausdorff_iff_independent
