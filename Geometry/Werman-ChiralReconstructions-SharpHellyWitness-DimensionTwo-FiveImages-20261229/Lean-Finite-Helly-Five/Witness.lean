import Helly
namespace Werman2
open Finset

/- For the alternating images the positive outer label is 0, with
   mass x; the negative outer label is 3 (mass y) or 2 (mass 1-y).
   This is the literal endpoint information, not arbitrary types. -/
def typ (i : Img) : Type2 := (false,decide (i=1 ∨ i=3))

theorem endpoint_types : ∀ i : Img, i≠4 →
    endOrder i 0=0 ∧ (endOrder i 3=2 ↔ (typ i).2=true) ∧
      (endOrder i 3=3 ↔ (typ i).2=false) := by decide

theorem all_sigma_incompatible : ¬∃h : Bool, ∃x y : ℝ, inside x y ∧
    ∀i : Img, oneHanded i sigma=false ∨ pref i=h ∨
      typedExceptional (typ i) (ratio i) x y := by
  rintro ⟨h,x,y,hxy,hall⟩
  cases h
  · have h0 := hall 0
    have h1 := hall 1
    have e0 : typedExceptional (typ 0) (ratio 0) x y := by
      rcases h0 with ha|ha|ha
      · exact False.elim (by revert ha; decide)
      · exact False.elim (by revert ha; decide)
      · exact ha
    have e1 : typedExceptional (typ 1) (ratio 1) x y := by
      rcases h1 with ha|ha|ha
      · exact False.elim (by revert ha; decide)
      · exact False.elim (by revert ha; decide)
      · exact ha
    rw [exact_ratios 0 (by decide)] at e0
    rw [exact_ratios 1 (by decide)] at e1
    change exceptional (9/16) x y at e0
    change exceptional (9/16) x (1-y) at e1
    have hh := adjacent_necessary _ _ _ _ hxy.1.le e0 e1
    norm_num at hh
  · have h2 := hall 2
    have h3 := hall 3
    have e2 : typedExceptional (typ 2) (ratio 2) x y := by
      rcases h2 with ha|ha|ha
      · exact False.elim (by revert ha; decide)
      · exact False.elim (by revert ha; decide)
      · exact ha
    have e3 : typedExceptional (typ 3) (ratio 3) x y := by
      rcases h3 with ha|ha|ha
      · exact False.elim (by revert ha; decide)
      · exact False.elim (by revert ha; decide)
      · exact ha
    rw [exact_ratios 2 (by decide)] at e2
    rw [exact_ratios 3 (by decide)] at e3
    change exceptional (9/16) x y at e2
    change exceptional (9/16) x (1-y) at e3
    have hh := adjacent_necessary _ _ _ _ hxy.1.le e2 e3
    norm_num at hh

theorem typed_nonempty (t : Type2) (r : ℝ) (hr : 0<r) (hr1 : r<1) :
    ∃x y,inside x y ∧ typedExceptional t r x y := by
  obtain ⟨x,y,hxy,he⟩ := exceptional_nonempty r hr hr1
  rcases t with ⟨a,b⟩
  cases a <;> cases b
  · exact ⟨x,y,hxy,he⟩
  · refine ⟨x,1-y,?_,?_⟩
    · unfold inside at *; rcases hxy with ⟨hx,hx1,hy,hy1⟩
      exact ⟨hx,hx1,by linarith,by linarith⟩
    · simpa [typedExceptional,mass] using he
  · refine ⟨1-x,y,?_,?_⟩
    · unfold inside at *; rcases hxy with ⟨hx,hx1,hy,hy1⟩
      exact ⟨by linarith,by linarith,hy,hy1⟩
    · simpa [typedExceptional,mass] using he
  · refine ⟨1-x,1-y,?_,?_⟩
    · unfold inside at *; rcases hxy with ⟨hx,hx1,hy,hy1⟩
      exact ⟨by linarith,by linarith,by linarith,by linarith⟩
    · simpa [typedExceptional,mass] using he

def remaining (j : Img) : Img := if j=0 then 1 else if j=1 then 0 else if j=2 then 3 else 2
def allowedPref (j : Img) : Bool := decide (j=2 ∨ j=3)

theorem singleton_offender : ∀ j : Img, j≠4 → remaining j≠4 ∧
    ∀ i : Img, i≠j →
      oneHanded i sigma=false ∨ pref i=allowedPref j ∨ i=remaining j := by decide

theorem omit_alternating_feasible (j : Img) (hj : j≠4) :
    ∃h : Bool,∃x y : ℝ, inside x y ∧
      ∀ i : Img, i≠j → oneHanded i sigma=false ∨ pref i=h ∨
        typedExceptional (typ i) (ratio i) x y := by
  obtain ⟨ht,hcase⟩ := singleton_offender j hj
  have hratio := exact_ratios (remaining j) ht
  obtain ⟨x,y,hxy,he⟩ := typed_nonempty (typ (remaining j)) (ratio (remaining j))
    (by rw [hratio]; norm_num) (by rw [hratio]; norm_num)
  refine ⟨allowedPref j,x,y,hxy,?_⟩
  intro i hi
  rcases hcase i hi with h|h|h
  · exact Or.inl h
  · exact Or.inr (Or.inl h)
  · exact Or.inr (Or.inr (h ▸ he))

/- The source criterion for this finite witness, with the geometric
   theorem (source Proposition 15) deliberately outside Lean.
   Necessity for the complete family follows from unique common sigma;
   sufficiency on subfamilies is certified by sigma or a common
   partition for which all images are two-handed. -/
def sigmaFeasible (S : Finset Img) : Prop :=
    ∃h : Bool, ∃x y : ℝ, inside x y ∧
      ∀i∈S,oneHanded i sigma=false ∨ pref i=h ∨
        typedExceptional (typ i) (ratio i) x y

def feasibleCertificate (S : Finset Img) : Prop :=
    (common S sigma ∧ sigmaFeasible S) ∨
    (∃p : Part, common S p ∧ ∀i∈S,oneHanded i p=false)

theorem certificate_mono {S T : Finset Img} (hST : S⊆T) :
    feasibleCertificate T → feasibleCertificate S := by
  rintro (⟨hC,hF⟩|⟨p,hC,hP⟩)
  · left; constructor
    · exact fun i hi => hC i (hST hi)
    · obtain ⟨h,x,y,hxy,he⟩ := hF
      exact ⟨h,x,y,hxy,fun i hi => he i (hST hi)⟩
  · exact Or.inr ⟨p,fun i hi => hC i (hST hi),fun i hi => hP i (hST hi)⟩

theorem full_no_certificate : ¬feasibleCertificate (univ : Finset Img) := by
  rintro (⟨_,hF⟩|⟨p,hC,hP⟩)
  · obtain ⟨h,x,y,hxy,he⟩ := hF
    exact all_sigma_incompatible ⟨h,x,y,hxy,fun i => he i (mem_univ i)⟩
  · have hp := (all_common_unique p).1 hC
    subst p
    have hh := hP 0 (mem_univ 0)
    have ht := (sigma_handed 0).2 (by decide)
    rw [ht] at hh
    contradiction

theorem proper_certificate (S : Finset Img) (hcard : S.card≤4) :
    feasibleCertificate S := by
  classical
  have he : ∃j : Img,j∉S := by
    by_contra! h
    have hU : S=univ := eq_univ_of_forall h
    rw [hU] at hcard
    norm_num at hcard
  obtain ⟨j,hj⟩ := he
  apply certificate_mono (T:=univ.erase j)
  · intro i hi
    exact mem_erase.mpr ⟨fun he => hj (he ▸ hi),mem_univ i⟩
  · by_cases h4 : j=4
    · subst j
      right
      exact ⟨tau,four_common_tau,fun i hi => tau_two_handed i (mem_erase.mp hi).1⟩
    · left
      constructor
      · intro i hi
        exact all_common_sigma i (mem_univ i)
      · obtain ⟨h,x,y,hxy,he⟩ := omit_alternating_feasible j h4
        exact ⟨h,x,y,hxy,fun i hi => he i (mem_erase.mp hi).1⟩

theorem actual_five_image_certificate :
    common univ sigma ∧ (∀p,common univ p → p=sigma) ∧
    ¬feasibleCertificate (univ : Finset Img) ∧
    ∀S : Finset Img,S.card≤4 → feasibleCertificate S :=
  ⟨all_common_sigma,fun p hp => (all_common_unique p).1 hp,full_no_certificate,proper_certificate⟩

end Werman2

#print axioms Werman2.endpoint_types
#print axioms Werman2.all_sigma_incompatible
#print axioms Werman2.typed_nonempty
#print axioms Werman2.singleton_offender
#print axioms Werman2.omit_alternating_feasible
#print axioms Werman2.certificate_mono
#print axioms Werman2.full_no_certificate
#print axioms Werman2.proper_certificate
#print axioms Werman2.actual_five_image_certificate
