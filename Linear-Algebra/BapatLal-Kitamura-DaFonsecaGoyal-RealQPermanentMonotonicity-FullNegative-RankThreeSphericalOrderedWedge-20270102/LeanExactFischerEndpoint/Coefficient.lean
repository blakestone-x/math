import FiberCount
import Mathlib.Algebra.BigOperators.Ring.Finset
open scoped BigOperators
namespace BapatFischer
variable {I J B : Type*} [Fintype I] [Fintype J] [Fintype B] [DecidableEq I] [DecidableEq J] [DecidableEq B]
noncomputable def assignWeight (v : I→B→ℝ) (f : I→B) : ℝ := ∏ i,v i (f i)
noncomputable def pairPermanent (v : I→B→ℝ) (w : J→B→ℝ) : ℝ :=
  ∑ e : I≃J,∏ i,∑ a : B,v i a*w (e i) a
noncomputable def fischerExpanded (v : I→B→ℝ) (w : J→B→ℝ) : ℝ :=
  ∑ f : I→B,∑ g : J→B,(matchingWeight f g:ℝ)*assignWeight v f*assignWeight w g
omit [DecidableEq J] [DecidableEq B] in theorem prod_dot_expand (v : I→B→ℝ) (w : J→B→ℝ) (e : I≃J) :
  (∏ i,∑ a : B,v i a*w (e i) a)=
    ∑ f : I→B,assignWeight v f*assignWeight w (f∘e.symm) := by
  classical
  rw [Finset.prod_univ_sum (fun _ : I => (Finset.univ : Finset B))]
  simp only [Fintype.piFinset_univ]
  apply Finset.sum_congr rfl
  intro f hf
  unfold assignWeight
  rw [Finset.prod_mul_distrib]
  congr 1
  exact Fintype.prod_equiv e _ _ (fun i=>by simp)
omit [Fintype I] [Fintype J] [Fintype B] [DecidableEq I] [DecidableEq J] [DecidableEq B] in theorem matching_iff_comp (f : I→B) (g : J→B) (e : I≃J) :
  (∀ i,f i=g (e i))↔g=(f∘e.symm) := by
  constructor
  · intro h
    funext j
    simpa [Function.comp_def] using (h (e.symm j)).symm
  · rintro rfl
    intro i
    simp
theorem sum_matching_weight (f : I→B) (w : J→B→ℝ) :
  (∑ e : I≃J,assignWeight w (f∘e.symm))=
    ∑ g : J→B,(matchingWeight f g:ℝ)*assignWeight w g := by
  classical
  calc
    _ = ∑ e : I≃J,∑ g : J→B,if (∀ i,f i=g (e i)) then assignWeight w g else 0 := by
      apply Finset.sum_congr rfl
      intro e he
      simp_rw [matching_iff_comp]
      simp
    _ = ∑ g : J→B,∑ e : I≃J,if (∀ i,f i=g (e i)) then assignWeight w g else 0 := Finset.sum_comm
    _ = _ := by
      apply Finset.sum_congr rfl
      intro g hg
      rw [←Finset.sum_filter]
      simp [card_matching_filter]
theorem fischer_expanded_pairing (v : I→B→ℝ) (w : J→B→ℝ) :
  pairPermanent v w=fischerExpanded v w := by
  unfold pairPermanent fischerExpanded
  simp_rw [prod_dot_expand]
  rw [Finset.sum_comm]
  simp_rw [←Finset.mul_sum,sum_matching_weight,Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro f hf
  apply Finset.sum_congr rfl
  intro g hg
  ring
def countCode (N : ℕ) (hN : Fintype.card I≤N) (f : I→B) (a : B) : Fin (N+1) :=
  ⟨fiberCount f a, lt_of_le_of_lt ((Fintype.card_le_of_injective Subtype.val Subtype.val_injective).trans hN) (Nat.lt_succ_self _)⟩
omit [Fintype B] [DecidableEq I] [DecidableEq J] in theorem countCode_eq_iff (N : ℕ) (hI : Fintype.card I≤N) (hJ : Fintype.card J≤N) (f : I→B) (g : J→B) :
  countCode N hI f=countCode N hJ g ↔ ∀ a,fiberCount f a=fiberCount g a := by
  constructor
  · intro H a
    exact congrArg Fin.val (congrFun H a)
  · intro H
    funext a
    exact Fin.ext (H a)
noncomputable def factorialCode {N : ℕ} (c : B→Fin (N+1)) : ℕ := ∏ a,(c a).val.factorial
noncomputable def coefficient (N : ℕ) (hN : Fintype.card I≤N) (v : I→B→ℝ) (c : B→Fin (N+1)) : ℝ :=
  ∑ f : I→B,if countCode N hN f=c then assignWeight v f else 0
noncomputable def fischerCoefficientInner (N : ℕ) (hI : Fintype.card I≤N) (hJ : Fintype.card J≤N)
    (v : I→B→ℝ) (w : J→B→ℝ) : ℝ :=
  ∑ c : B→Fin (N+1),(factorialCode c:ℝ)*coefficient N hI v c*coefficient N hJ w c
omit [DecidableEq I] [DecidableEq J] in
theorem coefficient_pair_weight (N : ℕ) (hI : Fintype.card I≤N) (hJ : Fintype.card J≤N)
    (v : I→B→ℝ) (w : J→B→ℝ) (f : I→B) (g : J→B) :
  (∑ c : B→Fin (N+1),(factorialCode c:ℝ)*(if countCode N hI f=c then assignWeight v f else 0)*
    (if countCode N hJ g=c then assignWeight w g else 0))=
    (matchingWeight f g:ℝ)*assignWeight v f*assignWeight w g := by
  classical
  by_cases h : countCode N hI f=countCode N hJ g
  · rw [Finset.sum_eq_single (countCode N hI f)]
    · have he := (countCode_eq_iff N hI hJ f g).mp h
      simp [h.symm,matchingWeight,he,factorialCode,countCode]
    · intro c hc hne
      simp [Ne.symm hne]
    · simp
  · have H : ¬∀ a,fiberCount f a=fiberCount g a := fun he=>h ((countCode_eq_iff N hI hJ f g).mpr he)
    simp only [matchingWeight,if_neg H,Nat.cast_zero,zero_mul]
    apply Finset.sum_eq_zero
    intro c hc
    by_cases he : countCode N hI f=c
    · have hne : countCode N hJ g≠c := fun hg=>h (he.trans hg.symm)
      simp [he,hne]
    · simp [he]
theorem fischer_coefficient_pairing (N : ℕ) (hI : Fintype.card I≤N) (hJ : Fintype.card J≤N)
    (v : I→B→ℝ) (w : J→B→ℝ) :
  fischerCoefficientInner N hI hJ v w=pairPermanent v w := by
  unfold fischerCoefficientInner coefficient
  rw [fischer_expanded_pairing]
  calc
    _ = ∑ c : B→Fin (N+1),∑ f : I→B,∑ g : J→B,
          (factorialCode c:ℝ)*(if countCode N hI f=c then assignWeight v f else 0)*
            (if countCode N hJ g=c then assignWeight w g else 0) := by
          simp only [Finset.mul_sum,Finset.sum_mul]
          apply Finset.sum_congr rfl
          intro c hc
          exact Finset.sum_comm
    _ = ∑ f : I→B,∑ g : J→B,∑ c : B→Fin (N+1),
          (factorialCode c:ℝ)*(if countCode N hI f=c then assignWeight v f else 0)*
            (if countCode N hJ g=c then assignWeight w g else 0) := by
          rw [Finset.sum_comm]
          exact Finset.sum_congr rfl (fun f _=>Finset.sum_comm)
    _ = _ := by
      unfold fischerExpanded
      simp_rw [coefficient_pair_weight]
omit [DecidableEq I] in theorem sum_fiber_count (f : I→B) : ∑ a : B,fiberCount f a=Fintype.card I := by
  have H := Fintype.card_congr (Equiv.sigmaFiberEquiv f)
  simpa [Fintype.card_sigma,fiberCount] using H
theorem coefficient_zero_wrong_degree (N : ℕ) (hI : Fintype.card I≤N) (v : I→B→ℝ) (c : B→Fin (N+1))
    (h : (∑ a : B,(c a).val)≠Fintype.card I) : coefficient N hI v c=0 := by
  unfold coefficient
  apply Finset.sum_eq_zero
  intro f hf
  have hne : countCode N hI f≠c := by
    intro he
    apply h
    rw [←he]
    exact sum_fiber_count f
  simp [hne]
end BapatFischer

#print axioms BapatFischer.assignWeight
#print axioms BapatFischer.pairPermanent
#print axioms BapatFischer.fischerExpanded
#print axioms BapatFischer.prod_dot_expand
#print axioms BapatFischer.matching_iff_comp
#print axioms BapatFischer.sum_matching_weight
#print axioms BapatFischer.fischer_expanded_pairing
#print axioms BapatFischer.countCode
#print axioms BapatFischer.countCode_eq_iff
#print axioms BapatFischer.factorialCode
#print axioms BapatFischer.coefficient
#print axioms BapatFischer.fischerCoefficientInner
#print axioms BapatFischer.coefficient_pair_weight
#print axioms BapatFischer.fischer_coefficient_pairing
#print axioms BapatFischer.sum_fiber_count
#print axioms BapatFischer.coefficient_zero_wrong_degree
