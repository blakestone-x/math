import Mathlib.GroupTheory.Perm.Sign
import Mathlib.Data.Finset.Max
import Mathlib.Tactic
namespace SoukupCancel
open scoped BigOperators
open Equiv

abbrev Perm (n:ℕ) := Equiv.Perm (Fin (2*n))

def left {n:ℕ} (k:Fin n) : Fin (2*n) := ⟨2*k.val,by omega⟩
def right {n:ℕ} (k:Fin n) : Fin (2*n) := ⟨2*k.val+1,by omega⟩

theorem left_ne_right {n:ℕ} (k:Fin n):left k≠right k := by
  intro h
  have H:=congrArg Fin.val h
  change 2*k.val=2*k.val+1 at H
  omega

def blockSwap {n:ℕ} (k:Fin n) : Perm n := swap (left k) (right k)

def valid {n:ℕ} (r:Fin (2*n)→Fin (2*n)→Prop) (π:Perm n):Prop :=
  ∀i j,r (π i) (π j)→i<j

def bad {n:ℕ} (r:Fin (2*n)→Fin (2*n)→Prop) (π:Perm n) (k:Fin n):Prop :=
  ¬r (π (left k)) (π (right k)) ∧ ¬r (π (right k)) (π (left k))

theorem swap_inversion {n:ℕ} (k:Fin n) (i j:Fin (2*n))
    (H:blockSwap k i<blockSwap k j) (h:¬i<j) :
    i=right k ∧ j=left k := by
  unfold blockSwap at H
  by_cases hi:i=left k
  · subst i
    rw [swap_apply_left] at H
    by_cases hj:j=left k
    · subst j; rw [swap_apply_left] at H; exact False.elim (lt_irrefl _ H)
    · by_cases hj':j=right k
      · subst j; rw [swap_apply_right] at H; exact False.elim (h (by change 2*k.val<2*k.val+1; omega))
      · rw [swap_apply_of_ne_of_ne hj hj'] at H
        change 2*k.val+1<j.val at H
        change ¬2*k.val<j.val at h
        omega
  · by_cases hi':i=right k
    · subst i
      rw [swap_apply_right] at H
      by_cases hj:j=left k
      · exact ⟨rfl,hj⟩
      · by_cases hj':j=right k
        · subst j; rw [swap_apply_right] at H; exact False.elim (lt_irrefl _ H)
        · rw [swap_apply_of_ne_of_ne hj hj'] at H
          change 2*k.val<j.val at H
          change ¬2*k.val+1<j.val at h
          have hval:j.val≠2*k.val+1:=fun he=>hj' (Fin.ext he)
          omega
    · rw [swap_apply_of_ne_of_ne hi hi'] at H
      by_cases hj:j=left k
      · subst j
        rw [swap_apply_left] at H
        change i.val<2*k.val+1 at H
        change ¬i.val<2*k.val at h
        have hval:i.val≠2*k.val:=fun he=>hi (Fin.ext he)
        omega
      · by_cases hj':j=right k
        · subst j
          rw [swap_apply_right] at H
          change i.val<2*k.val at H
          change ¬i.val<2*k.val+1 at h
          omega
        · rw [swap_apply_of_ne_of_ne hj hj'] at H
          exact False.elim (h H)

theorem flip_valid {n:ℕ} (r:Fin (2*n)→Fin (2*n)→Prop) (π:Perm n) (k:Fin n)
    (hv:valid r π) (hb:bad r π k) : valid r (π*blockSwap k) := by
  intro i j H
  simp only [Equiv.Perm.mul_apply] at H
  have HH:=hv _ _ H
  by_contra h
  obtain ⟨rfl,rfl⟩:=swap_inversion k i j HH h
  unfold blockSwap at H
  rw [swap_apply_right,swap_apply_left] at H
  exact hb.1 H

theorem flip_bad_invariant {n:ℕ} (r:Fin (2*n)→Fin (2*n)→Prop) (π:Perm n) (k j:Fin n) :
    bad r (π*blockSwap k) j↔bad r π j := by
  unfold bad blockSwap
  simp only [Equiv.Perm.mul_apply]
  by_cases h:j=k
  · subst j; rw [swap_apply_left,swap_apply_right]; exact and_comm
  · have h1:left j≠left k:=by intro he; apply h; exact Fin.ext (by have H:=congrArg Fin.val he; change 2*j.val=2*k.val at H; omega)
    have h2:left j≠right k:=by intro he; have H:=congrArg Fin.val he; change 2*j.val=2*k.val+1 at H; omega
    have h3:right j≠left k:=by intro he; have H:=congrArg Fin.val he; change 2*j.val+1=2*k.val at H; omega
    have h4:right j≠right k:=by intro he; apply h; exact Fin.ext (by have H:=congrArg Fin.val he; change 2*j.val+1=2*k.val+1 at H; omega)
    rw [swap_apply_of_ne_of_ne h1 h2,swap_apply_of_ne_of_ne h3 h4]

noncomputable def badSet {n:ℕ} (r:Fin (2*n)→Fin (2*n)→Prop) (π:Perm n):Finset (Fin n) := by
  classical
  exact Finset.univ.filter (bad r π)

theorem mem_badSet {n:ℕ} (r:Fin (2*n)→Fin (2*n)→Prop) (π:Perm n) (k:Fin n) :
    k∈badSet r π↔bad r π k := by
  classical
  simp [badSet]

theorem badSet_flip {n:ℕ} (r:Fin (2*n)→Fin (2*n)→Prop) (π:Perm n) (k:Fin n) :
    badSet r (π*blockSwap k)=badSet r π := by
  ext j
  rw [mem_badSet,mem_badSet,flip_bad_invariant]

noncomputable def signInt {n:ℕ} (π:Perm n):ℤ := (Equiv.Perm.sign π:ℤ)

theorem sign_flip {n:ℕ} (π:Perm n) (k:Fin n) :
    signInt (π*blockSwap k) = -signInt π := by
  unfold signInt blockSwap
  rw [Equiv.Perm.sign_mul,Equiv.Perm.sign_swap (left_ne_right k)]
  simp

noncomputable def badValid {n:ℕ} (r:Fin (2*n)→Fin (2*n)→Prop):Finset (Perm n) := by
  classical
  exact Finset.univ.filter (fun π=>valid r π ∧ (badSet r π).Nonempty)

noncomputable def firstFlip {n:ℕ} (r:Fin (2*n)→Fin (2*n)→Prop) (π:Perm n)
    (hπ:π∈badValid r):Perm n := by
  classical
  exact π*blockSwap ((badSet r π).min' ((Finset.mem_filter.mp hπ).2.2))

theorem firstFlip_mem {n:ℕ} (r:Fin (2*n)→Fin (2*n)→Prop) (π:Perm n)
    (hπ:π∈badValid r):firstFlip r π hπ∈badValid r := by
  classical
  have H:valid r π ∧ (badSet r π).Nonempty := (Finset.mem_filter.mp hπ).2
  have hb:bad r π ((badSet r π).min' H.2):=(mem_badSet r π _).1 (Finset.min'_mem _ _)
  unfold firstFlip badValid
  apply Finset.mem_filter.mpr
  exact ⟨Finset.mem_univ _,flip_valid r π _ H.1 hb,by rw [badSet_flip]; exact H.2⟩

theorem firstFlip_twice {n:ℕ} (r:Fin (2*n)→Fin (2*n)→Prop) (π:Perm n) (hπ:π∈badValid r) :
    firstFlip r (firstFlip r π hπ) (firstFlip_mem r π hπ)=π := by
  classical
  unfold firstFlip
  have H:=badSet_flip r π ((badSet r π).min' ((Finset.mem_filter.mp hπ).2.2))
  have he:(badSet r (π*blockSwap ((badSet r π).min' ((Finset.mem_filter.mp hπ).2.2)))).min'
      ((Finset.mem_filter.mp (firstFlip_mem r π hπ)).2.2)=
      (badSet r π).min' ((Finset.mem_filter.mp hπ).2.2) := by
    apply (Finset.min'_eq_iff _ _ _).2
    rw [H]
    exact ⟨Finset.min'_mem _ _,fun j hj=>Finset.min'_le _ _ hj⟩
  rw [he,mul_assoc]
  unfold blockSwap
  rw [Equiv.swap_mul_self,mul_one]

theorem bad_signed_sum_zero {n:ℕ} (r:Fin (2*n)→Fin (2*n)→Prop) :
    ∑π∈badValid r,signInt π=0 := by
  classical
  apply Finset.sum_involution (firstFlip r)
  · intro π hπ
    unfold firstFlip
    rw [sign_flip,add_neg_cancel]
  · intro π hπ hn he
    have H:signInt (firstFlip r π hπ)= -signInt π:=by unfold firstFlip; exact sign_flip _ _
    rw [he] at H
    apply hn; omega
  · exact firstFlip_twice r


noncomputable def validSet {n:ℕ} (r:Fin (2*n)→Fin (2*n)→Prop):Finset (Perm n) := by
  classical
  exact Finset.univ.filter (valid r)

noncomputable def survivorSet {n:ℕ} (r:Fin (2*n)→Fin (2*n)→Prop):Finset (Perm n) := by
  classical
  exact Finset.univ.filter (fun π=>valid r π ∧ ∀k,¬bad r π k)

theorem valid_partition {n:ℕ} (r:Fin (2*n)→Fin (2*n)→Prop) :
    badValid r⊆validSet r ∧ validSet r\badValid r=survivorSet r := by
  classical
  constructor
  · intro π hp
    exact Finset.mem_filter.mpr ⟨Finset.mem_univ _,(Finset.mem_filter.mp hp).2.1⟩
  · ext π
    simp [validSet,badValid,survivorSet,Finset.Nonempty,mem_badSet]
    tauto

theorem signed_domino_cancellation {n:ℕ} (r:Fin (2*n)→Fin (2*n)→Prop) :
    (∑π∈validSet r,signInt π)=∑π∈survivorSet r,signInt π := by
  classical
  obtain ⟨hsub,hgood⟩:=valid_partition r
  rw [←Finset.sum_sdiff hsub,hgood,bad_signed_sum_zero,add_zero]

end SoukupCancel

#print axioms SoukupCancel.left_ne_right
#print axioms SoukupCancel.swap_inversion
#print axioms SoukupCancel.flip_valid
#print axioms SoukupCancel.flip_bad_invariant
#print axioms SoukupCancel.mem_badSet
#print axioms SoukupCancel.badSet_flip
#print axioms SoukupCancel.sign_flip
#print axioms SoukupCancel.firstFlip_mem
#print axioms SoukupCancel.firstFlip_twice
#print axioms SoukupCancel.bad_signed_sum_zero

#print axioms SoukupCancel.valid_partition
#print axioms SoukupCancel.signed_domino_cancellation
