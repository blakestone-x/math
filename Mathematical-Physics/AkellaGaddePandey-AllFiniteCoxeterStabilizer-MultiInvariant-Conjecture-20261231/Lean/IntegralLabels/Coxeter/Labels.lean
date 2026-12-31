import Mathlib.Tactic
import Mathlib.GroupTheory.Index
import Mathlib.Data.Fintype.Card
import Mathlib.Algebra.BigOperators.Group.Finset.Basic

open scoped BigOperators
namespace CoxeterLabels

variable {W I : Type*} [Group W] [Fintype W] [Fintype I] [DecidableEq I]

-- Classical finite Coxeter ingredients, stated explicitly.
structure Data (W I : Type*) [Group W] [Fintype I] [DecidableEq I] where
  s : I → W
  len : W → ℕ
  parabolic : Finset I → Subgroup W
  involution : ∀ i, s i * s i = 1
  unitStep : ∀ w i, len (w*s i)+1 = len w ∨ len (w*s i) = len w+1
  member : ∀ {T i}, i ∈ T → s i ∈ parabolic T
  top : ∀ w x,
    w⁻¹*x ∈ parabolic (Finset.univ.filter fun i => len (w*s i) < len w) →
    x = w ∨ len x < len w

namespace Data
noncomputable section
attribute [local instance] Classical.propDecidable
set_option linter.unusedSectionVars false
variable (C : Data W I)

def desc (w : W) : Finset I :=
  Finset.univ.filter fun i => C.len (w*C.s i) < C.len w

theorem mem_desc (w : W) (i : I) : i ∈ C.desc w ↔ C.len (w*C.s i) < C.len w := by
  simp [desc]

def support (w x : W) : Prop := w⁻¹*x ∈ C.parabolic (C.desc w)

theorem support_self (w : W) : C.support w w := by
  simp [support]

theorem support_top {w x : W} (h : C.support w x) :
    x = w ∨ C.len x < C.len w := C.top w x h

theorem support_shift {w x : W} {i : I} (hi : i ∈ C.desc w) :
    C.support w (x*C.s i) ↔ C.support w x := by
  have hs := C.member hi
  change w⁻¹*(x*C.s i) ∈ C.parabolic (C.desc w) ↔ _
  rw [← mul_assoc]
  constructor
  · intro h
    have hh := (C.parabolic (C.desc w)).mul_mem h hs
    simpa [mul_assoc,C.involution i] using hh
  · intro h
    exact (C.parabolic (C.desc w)).mul_mem h hs

theorem ascent {w : W} {i : I} (h : i ∉ C.desc w) : C.len w < C.len (w*C.s i) := by
  have hn : ¬ C.len (w*C.s i) < C.len w := fun ht => h ((C.mem_desc w i).2 ht)
  rcases C.unitStep w i with a | a <;> omega

noncomputable def rank (w : W) : ℕ := Finset.univ.sup C.len - C.len w

theorem rank_lt {x w : W} (h : C.len x < C.len w) : C.rank w < C.rank x := by
  have hmax : C.len w ≤ Finset.univ.sup C.len :=
    Finset.le_sup (f := C.len) (Finset.mem_univ w)
  simp only [rank]
  omega

noncomputable def expand {L : Type*} [AddCommGroup L] (c : W → L) (x : W) : L := by
  classical
  exact ∑ w : W, if C.support w x then c w else 0

theorem expand_injective {L : Type*} [AddCommGroup L] :
    Function.Injective (C.expand (L := L)) := by
  classical
  intro c d h
  funext x
  have H (n : ℕ) : ∀ x : W, C.rank x = n → c x = d x := by
    induction n using Nat.strong_induction_on with
    | h n ih =>
      intro x hx
      have hrest : ∑ w ∈ Finset.univ.erase x, (if C.support w x then c w else 0) =
          ∑ w ∈ Finset.univ.erase x, (if C.support w x then d w else 0) := by
        apply Finset.sum_congr rfl
        intro w hw
        by_cases hs : C.support w x
        · have hne := (Finset.mem_erase.mp hw).1
          have hlt := (C.support_top hs).resolve_left (Ne.symm hne)
          have hr := C.rank_lt hlt
          simp only [if_pos hs]
          exact ih (C.rank w) (by omega) w rfl
        · simp [hs]
      have he := congrFun h x
      simp only [expand] at he
      rw [← Finset.sum_erase_add _ _ (Finset.mem_univ x),
          ← Finset.sum_erase_add _ _ (Finset.mem_univ x),hrest,
          if_pos (C.support_self x),if_pos (C.support_self x)] at he
      exact add_left_cancel he
  exact H _ x rfl

noncomputable def expansionEquiv {L : Type*} [AddCommGroup L] [Finite L] :
    (W → L) ≃ (W → L) :=
  Equiv.ofBijective C.expand ⟨C.expand_injective,(Finite.injective_iff_surjective).1 C.expand_injective⟩

variable {L : Type*} [AddCommGroup L] {A : I → Type*} [∀ i, AddCommGroup (A i)]
variable (p : ∀ i, L →+ A i)

def Compatible (v : W → L) : Prop :=
  ∀ x i, p i (v x) = p i (v (x*C.s i))

def CoeffOk (c : W → L) : Prop :=
  ∀ w i, i ∉ C.desc w → p i (c w) = 0

theorem projection_expand (c : W → L) (x : W) (i : I) :
    p i (C.expand c x) = (∑ w : W, if C.support w x then p i (c w) else 0) := by
  classical
  simp only [expand,map_sum]
  apply Finset.sum_congr rfl
  intro w _
  split <;> simp

theorem coeff_compatible {c : W → L} (h : C.CoeffOk p c) :
    C.Compatible p (C.expand c) := by
  classical
  intro x i
  rw [C.projection_expand p,C.projection_expand p]
  apply Finset.sum_congr rfl
  intro w _
  by_cases hi : i ∈ C.desc w
  · rw [C.support_shift hi]
  · simp [h w i hi]

theorem compatible_coeff {c : W → L} (h : C.Compatible p (C.expand c)) :
    C.CoeffOk p c := by
  classical
  have H (n : ℕ) : ∀ x : W, C.rank x = n → ∀ i, i ∉ C.desc x → p i (c x) = 0 := by
    induction n using Nat.strong_induction_on with
    | h n ih =>
      intro x hx i hi
      let y := x*C.s i
      have hxy : C.len x < C.len y := C.ascent hi
      have hyn : ¬ C.support x y := by
        intro hs
        rcases C.support_top hs with e | e
        · rw [e] at hxy; omega
        · omega
      have he := h x i
      change p i (C.expand c x) = p i (C.expand c y) at he
      rw [C.projection_expand p,C.projection_expand p] at he
      have hrest : ∑ w ∈ Finset.univ.erase x, (if C.support w x then p i (c w) else 0) =
          ∑ w ∈ Finset.univ.erase x, (if C.support w y then p i (c w) else 0) := by
        apply Finset.sum_congr rfl
        intro w hw
        by_cases hd : i ∈ C.desc w
        · rw [show C.support w y ↔ C.support w x from C.support_shift hd]
        · by_cases hs : C.support w x
          · have hne := (Finset.mem_erase.mp hw).1
            have hlt := (C.support_top hs).resolve_left (Ne.symm hne)
            have hr := C.rank_lt hlt
            simp [ih (C.rank w) (by omega) w rfl i hd]
          · by_cases ht : C.support w y
            · have hlt : C.len x < C.len w := by
                rcases C.support_top ht with e | e
                · simpa [← e] using hxy
                · omega
              have hr := C.rank_lt hlt
              simp [ih (C.rank w) (by omega) w rfl i hd]
            · simp [hs,ht]
      rw [← Finset.sum_erase_add _ _ (Finset.mem_univ x),
          ← Finset.sum_erase_add _ _ (Finset.mem_univ x),hrest,
          if_pos (C.support_self x),if_neg hyn] at he
      exact add_left_cancel he
  intro x i hi
  exact H _ x rfl i hi

theorem compatibility_iff (c : W → L) :
    C.Compatible p (C.expand c) ↔ C.CoeffOk p c :=
  ⟨C.compatible_coeff p,C.coeff_compatible p⟩

def Supported (T : Finset I) : Type _ :=
  {c : L // ∀ i, i ∉ T → p i c = 0}

noncomputable def compatibleEquiv [Finite L] :
    ({v : W → L // C.Compatible p v}) ≃ ((w : W) → Supported p (C.desc w)) where
  toFun v w :=
    ⟨C.expansionEquiv.symm v.val w,
      C.compatible_coeff p (by rw [show C.expand (C.expansionEquiv.symm v.val) = v.val from C.expansionEquiv.apply_symm_apply _]; exact v.property) w⟩
  invFun c :=
    ⟨C.expand (fun w => (c w).val),C.coeff_compatible p (fun w => (c w).property)⟩
  left_inv v := by
    apply Subtype.ext
    exact C.expansionEquiv.apply_symm_apply v.val
  right_inv c := by
    funext w
    apply Subtype.ext
    exact congrFun (C.expansionEquiv.symm_apply_apply (fun w => (c w).val)) w

theorem compatible_card [Fintype L] :
    Nat.card {v : W → L // C.Compatible p v} =
      ∏ w : W, Nat.card (Supported p (C.desc w)) := by
  classical
  letI : Fintype {v : W → L // C.Compatible p v} := Fintype.ofFinite _
  letI (w : W) : Finite (Supported p (C.desc w)) := by unfold Supported; infer_instance
  letI (w : W) : Fintype (Supported p (C.desc w)) := Fintype.ofFinite _
  rw [Nat.card_congr (C.compatibleEquiv p),Nat.card_eq_fintype_card,Fintype.card_pi]
  simp only [Nat.card_eq_fintype_card]

end
end Data
end CoxeterLabels

#print axioms CoxeterLabels.Data.mem_desc
#print axioms CoxeterLabels.Data.support_self
#print axioms CoxeterLabels.Data.support_top
#print axioms CoxeterLabels.Data.support_shift
#print axioms CoxeterLabels.Data.ascent
#print axioms CoxeterLabels.Data.rank_lt
#print axioms CoxeterLabels.Data.expand_injective
#print axioms CoxeterLabels.Data.projection_expand
#print axioms CoxeterLabels.Data.coeff_compatible
#print axioms CoxeterLabels.Data.compatible_coeff
#print axioms CoxeterLabels.Data.compatibility_iff
#print axioms CoxeterLabels.Data.compatible_card
