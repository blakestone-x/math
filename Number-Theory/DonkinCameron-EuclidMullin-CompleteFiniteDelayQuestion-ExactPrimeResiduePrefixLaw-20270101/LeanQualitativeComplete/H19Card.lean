import H19CRT
import Mathlib.SetTheory.Cardinal.Finite
import Mathlib.Data.Fintype.Card
import Mathlib.Algebra.BigOperators.Field
namespace DonkinCameron
open Finset
def AllowedResidues (q:ℕ→ℕ) (L T:ℕ) :=
  {a:Fin (primorial T) // ∀ ℓ:{ℓ // ℓ∈smallPrimes T}, LocalAllowed q L ℓ.val (a.val:ZMod ℓ.val)}
def ReducedResidues (T:ℕ) :=
  {a:Fin (primorial T) // ∀ ℓ:{ℓ // ℓ∈smallPrimes T}, (a.val:ZMod ℓ.val)≠0}
def LocalSet (q:ℕ→ℕ) (L ℓ:ℕ) := {r:ZMod ℓ // LocalAllowed q L ℓ r}
def NonzeroSet (ℓ:ℕ) := {r:ZMod ℓ // r≠0}
noncomputable def allowedCRTEquiv (q:ℕ→ℕ) (L T:ℕ) :
    AllowedResidues q L T ≃ (∀ ℓ:{ℓ // ℓ∈smallPrimes T},LocalSet q L ℓ.val) where
  toFun a ℓ:=⟨(a.val.val:ZMod ℓ.val),a.property ℓ⟩
  invFun r:=⟨(crtEquiv T).symm (fun ℓ=>(r ℓ).val),by
    intro ℓ
    have H:=congrFun ((crtEquiv T).apply_symm_apply (fun ℓ=>(r ℓ).val)) ℓ
    change (((crtEquiv T).symm (fun ℓ=>(r ℓ).val)).val:ZMod ℓ.val)=(r ℓ).val at H
    rw [H]
    exact (r ℓ).property⟩
  left_inv a:=by apply Subtype.ext;exact (crtEquiv T).symm_apply_apply a.val
  right_inv r:=by
    funext ℓ
    apply Subtype.ext
    exact congrFun ((crtEquiv T).apply_symm_apply (fun ℓ=>(r ℓ).val)) ℓ
noncomputable def reducedCRTEquiv (T:ℕ) :
    ReducedResidues T ≃ (∀ ℓ:{ℓ // ℓ∈smallPrimes T},NonzeroSet ℓ.val) where
  toFun a ℓ:=⟨(a.val.val:ZMod ℓ.val),a.property ℓ⟩
  invFun r:=⟨(crtEquiv T).symm (fun ℓ=>(r ℓ).val),by
    intro ℓ
    have H:=congrFun ((crtEquiv T).apply_symm_apply (fun ℓ=>(r ℓ).val)) ℓ
    change (((crtEquiv T).symm (fun ℓ=>(r ℓ).val)).val:ZMod ℓ.val)=(r ℓ).val at H
    rw [H]
    exact (r ℓ).property⟩
  left_inv a:=by apply Subtype.ext;exact (crtEquiv T).symm_apply_apply a.val
  right_inv r:=by
    funext ℓ
    apply Subtype.ext
    exact congrFun ((crtEquiv T).apply_symm_apply (fun ℓ=>(r ℓ).val)) ℓ
theorem allowed_card (q:ℕ→ℕ) (L T:ℕ) :
    Nat.card (AllowedResidues q L T)=∏ ℓ:{ℓ // ℓ∈smallPrimes T},Nat.card (LocalSet q L ℓ.val) := by
  rw [Nat.card_congr (allowedCRTEquiv q L T),Nat.card_pi]
theorem nonzero_card {ℓ:ℕ} (hℓ:ℓ.Prime) : Nat.card (NonzeroSet ℓ)=ℓ-1 := by
  letI : NeZero ℓ:=⟨hℓ.ne_zero⟩
  classical
  unfold NonzeroSet
  rw [Nat.card_eq_fintype_card,Fintype.card_subtype_compl (fun x:ZMod ℓ=>x=0),ZMod.card,Fintype.card_subtype_eq]
theorem reduced_card (T:ℕ) :
    Nat.card (ReducedResidues T)=∏ ℓ:{ℓ // ℓ∈smallPrimes T},(ℓ.val-1) := by
  rw [Nat.card_congr (reducedCRTEquiv T),Nat.card_pi]
  have H : ∀ ℓ:{ℓ // ℓ∈smallPrimes T},Nat.card (NonzeroSet ℓ.val)=ℓ.val-1 :=
    fun ℓ=>nonzero_card (mem_smallPrimes.mp ℓ.property).1
  simp only [H]
theorem exact_cylinder_fraction (q:ℕ→ℕ) (L T:ℕ) :
    (Nat.card (AllowedResidues q L T):ℚ)/(Nat.card (ReducedResidues T):ℚ)=
    ∏ ℓ:{ℓ // ℓ∈smallPrimes T},(Nat.card (LocalSet q L ℓ.val):ℚ)/(ℓ.val-1:ℕ) := by
  rw [allowed_card,reduced_card]
  push_cast
  rw [Finset.prod_div_distrib]
theorem allowed_nonempty_of_coordinates {q:ℕ→ℕ} {L T:ℕ}
    (h:∀ ℓ,ℓ.Prime→ℓ≤T→∃ r:ZMod ℓ,LocalAllowed q L ℓ r) :
    Nonempty (AllowedResidues q L T) := by
  classical
  have H : ∀ ℓ:{ℓ // ℓ∈smallPrimes T},Nonempty (LocalSet q L ℓ.val) := fun ℓ=>
    let ⟨r,hr⟩:=h ℓ.val (mem_smallPrimes.mp ℓ.property).1 (mem_smallPrimes.mp ℓ.property).2
    ⟨⟨r,hr⟩⟩
  exact ⟨(allowedCRTEquiv q L T).symm (fun ℓ=>Classical.choice (H ℓ))⟩

theorem reduced_nonempty (T:ℕ) : Nonempty (ReducedResidues T) := by
  have H : ∀ ℓ:{ℓ // ℓ∈smallPrimes T},Nonempty (NonzeroSet ℓ.val) := by
    intro ℓ
    letI:Fact (Nat.Prime ℓ.val):=⟨(mem_smallPrimes.mp ℓ.property).1⟩
    exact ⟨⟨1,one_ne_zero⟩⟩
  exact ⟨(reducedCRTEquiv T).symm fun ℓ=>Classical.choice (H ℓ)⟩
theorem exact_cylinder_positive {q:ℕ→ℕ} {L T:ℕ}
    (h:∀ ℓ,ℓ.Prime→ℓ≤T→∃ r:ZMod ℓ,LocalAllowed q L ℓ r) :
    0< (Nat.card (AllowedResidues q L T):ℚ)/(Nat.card (ReducedResidues T):ℚ) := by
  letI : Nonempty (AllowedResidues q L T):=allowed_nonempty_of_coordinates h
  letI : Nonempty (ReducedResidues T):=reduced_nonempty T
  letI : Finite (AllowedResidues q L T):=by unfold AllowedResidues; infer_instance
  letI : Finite (ReducedResidues T):=by unfold ReducedResidues; infer_instance
  have hA:0<Nat.card (AllowedResidues q L T):=Nat.card_pos
  have hR:0<Nat.card (ReducedResidues T):=Nat.card_pos
  exact div_pos (by exact_mod_cast hA) (by exact_mod_cast hR)
theorem each_allowed_residue_unbounded {q:ℕ→ℕ} {L T:ℕ}
    (hq:∀ i<L,Nat.Prime (q i)∧q i≤T) (a:AllowedResidues q L T) (N:ℕ) :
    ∃ P>max T N,Nat.Prime P∧P%primorial T=a.val.val∧∀ i<L,selected P i=q i := by
  have hc:=crt_coprime (T:=T) (a:=a.val.val) (fun ℓ hℓ=>(a.property ⟨ℓ,hℓ⟩).1)
  obtain ⟨P,hPgt,hP,hPmod⟩:=Nat.forall_exists_prime_gt_and_modEq (max T N) (primorial_pos T).ne' hc
  refine ⟨P,hPgt,hP,?_,(actual_prefix_iff hP (lt_of_le_of_lt (le_max_left _ _) hPgt) hq).mpr ?_⟩
  · change P%primorial T=a.val.val%primorial T at hPmod
    rwa [Nat.mod_eq_of_lt a.val.isLt] at hPmod
  · intro ℓ hp hℓ
    have hm:ℓ∈smallPrimes T:=mem_smallPrimes.mpr ⟨hp,hℓ⟩
    have Hmod:=hPmod.of_dvd ((prime_dvd_primorial_iff hp).mpr hm)
    rw [←ZMod.natCast_eq_natCast_iff] at Hmod
    rw [Hmod]
    exact a.property ⟨ℓ,hm⟩
end DonkinCameron


#print axioms DonkinCameron.AllowedResidues
#print axioms DonkinCameron.ReducedResidues
#print axioms DonkinCameron.LocalSet
#print axioms DonkinCameron.NonzeroSet
#print axioms DonkinCameron.allowedCRTEquiv
#print axioms DonkinCameron.reducedCRTEquiv
#print axioms DonkinCameron.allowed_card
#print axioms DonkinCameron.nonzero_card
#print axioms DonkinCameron.reduced_card
#print axioms DonkinCameron.exact_cylinder_fraction
#print axioms DonkinCameron.allowed_nonempty_of_coordinates
#print axioms DonkinCameron.reduced_nonempty
#print axioms DonkinCameron.exact_cylinder_positive
#print axioms DonkinCameron.each_allowed_residue_unbounded
