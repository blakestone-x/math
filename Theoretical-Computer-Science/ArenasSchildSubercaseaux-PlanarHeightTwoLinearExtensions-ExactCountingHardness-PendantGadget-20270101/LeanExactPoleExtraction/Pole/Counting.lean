import Pole.Prefix
import Mathlib.Logic.Equiv.Set
namespace Pole
noncomputable section
open Classical Finset
variable {n h : ℕ}
def base (n h : ℕ) : Finset (Fin n) := Finset.univ.filter fun i=>i.val<h
theorem prefix_eq_iff (σ : Equiv.Perm (Fin n)) (h : ℕ) (A : Finset (Fin n)) :
    pref σ h=A ↔ ∀ i,i∈base n h ↔ σ i∈A := by
  constructor
  · intro he i
    rw [←he,mem_prefix]
    simp [base]
  · intro he
    ext i
    rw [mem_prefix,←σ.apply_symm_apply i,←he]
    simp [base]
/-- Restriction on the two complementary parts and gluing by sumCompl. -/
def preservingEquiv {α : Type*} (s t : Set α) :
    {e : Equiv.Perm α // ∀ x,x∈s ↔ e x∈t} ≃ ((s ≃ t) × ((sᶜ : Set α) ≃ (tᶜ : Set α))) where
  toFun e := ⟨e.val.subtypeEquiv e.property,e.val.subtypeEquiv (fun x=>not_congr (e.property x))⟩
  invFun pair := ⟨(Equiv.Set.sumCompl s).symm.trans ((pair.1.sumCongr pair.2).trans (Equiv.Set.sumCompl t)),by
    intro x
    by_cases hx : x∈s
    · simp [hx,Equiv.Set.sumCompl_symm_apply_of_mem hx]
    · simp [hx,Equiv.Set.sumCompl_symm_apply_of_notMem hx]
      exact (pair.2 ⟨x,hx⟩).property⟩
  left_inv e := by
    apply Subtype.ext
    ext x
    by_cases hx : x∈s
    · simp [Equiv.Set.sumCompl_symm_apply_of_mem hx]
    · simp [Equiv.Set.sumCompl_symm_apply_of_notMem hx]
  right_inv pair := by
    apply Prod.ext
    · ext x
      simp [Equiv.Set.sumCompl_symm_apply_of_mem x.property]
    · ext x
      simp [Equiv.Set.sumCompl_symm_apply_of_notMem x.property]
theorem prefix_fiber_card (A : Finset (Fin n)) (ha : A.card=h) (hn : h≤n) :
    Fintype.card {σ : Equiv.Perm (Fin n) // pref σ h=A}=h.factorial*(n-h).factorial := by
  classical
  let s : Set (Fin n) := (base n h : Set (Fin n))
  let t : Set (Fin n) := (A : Set (Fin n))
  let e : {σ : Equiv.Perm (Fin n) // pref σ h=A} ≃ ((s ≃ t) × ((sᶜ : Set (Fin n)) ≃ (tᶜ : Set (Fin n)))) :=
    (Equiv.subtypeEquivRight fun σ=>prefix_eq_iff σ h A).trans (preservingEquiv s t)
  have hs : Fintype.card s=h := by
    change Fintype.card (base n h)=h
    rw [Fintype.card_coe,base,Fin.card_filter_val_lt,min_eq_right hn]
  have ht : Fintype.card t=h := by change Fintype.card A=h; rwa [Fintype.card_coe]
  have hsc : Fintype.card (sᶜ : Set (Fin n))=n-h := by
    change Fintype.card {x : Fin n // ¬x∈s}=n-h
    rw [Fintype.card_subtype_compl,hs,Fintype.card_fin]
  have htc : Fintype.card (tᶜ : Set (Fin n))=n-h := by
    change Fintype.card {x : Fin n // ¬x∈t}=n-h
    rw [Fintype.card_subtype_compl,ht,Fintype.card_fin]
  let e0 : s ≃ t := Fintype.equivOfCardEq (hs.trans ht.symm)
  let e1 : (sᶜ : Set (Fin n)) ≃ (tᶜ : Set (Fin n)) := Fintype.equivOfCardEq (hsc.trans htc.symm)
  rw [Fintype.card_congr e,Fintype.card_prod,Fintype.card_equiv e0,Fintype.card_equiv e1,hs,hsc]
variable {U : Type*} [Fintype U]
def covers (S : Fin n→Finset U) (h : ℕ) := {A : Finset (Fin n) // exactCover S A h}
def goodPerms (S : Fin n→Finset U) (h : ℕ) := {σ : Equiv.Perm (Fin n) // exactCover S (pref σ h) h}
instance (S : Fin n→Finset U) (h : ℕ) : Fintype (covers S h) := by unfold covers; exact Fintype.ofFinite _
instance (S : Fin n→Finset U) (h : ℕ) : Fintype (goodPerms S h) := by unfold goodPerms; exact Fintype.ofFinite _
def coverFiberEquiv (S : Fin n→Finset U) (h : ℕ) :
    goodPerms S h ≃ Σ A : covers S h,{σ : Equiv.Perm (Fin n) // pref σ h=A.val} where
  toFun σ := ⟨⟨pref σ.val h,σ.property⟩,⟨σ.val,rfl⟩⟩
  invFun p := ⟨p.2.val,by rw [p.2.property]; exact p.1.property⟩
  left_inv σ := by cases σ; rfl
  right_inv p := by
    rcases p with ⟨⟨A,hA⟩,⟨σ,hσ⟩⟩
    dsimp at hσ
    subst A
    rfl

theorem good_perm_count (S : Fin n→Finset U) (hn : h≤n) :
    Fintype.card (goodPerms S h)=Fintype.card (covers S h)*(h.factorial*(n-h).factorial) := by
  rw [Fintype.card_congr (coverFiberEquiv S h),Fintype.card_sigma]
  calc
    _ = ∑ _ : covers S h,(h.factorial*(n-h).factorial) := Finset.sum_congr rfl (fun A _=>prefix_fiber_card A.val A.property.1 hn)
    _ = _ := by simp
end
end Pole

#print axioms Pole.base
#print axioms Pole.prefix_eq_iff
#print axioms Pole.preservingEquiv
#print axioms Pole.prefix_fiber_card
#print axioms Pole.covers
#print axioms Pole.goodPerms
#print axioms Pole.coverFiberEquiv
#print axioms Pole.good_perm_count
#print axioms Pole.instFintypeCovers
#print axioms Pole.instFintypeGoodPerms
