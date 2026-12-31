import Zeiner.Euclidean
import Zeiner.Family
namespace Zeiner
noncomputable section
open Classical
open scoped Matrix

noncomputable def signMatrix (e : Sign) : Mat4 := Matrix.diagonal (fun i=>sgn (e i))

theorem signMatrix_injective : Function.Injective signMatrix := by
  intro e f h
  funext i
  have H := congrArg (fun M : Mat4=>M i i) h
  change Matrix.diagonal (fun i=>sgn (e i)) i i=Matrix.diagonal (fun i=>sgn (f i)) i i at H
  rw [Matrix.diagonal_apply_eq,Matrix.diagonal_apply_eq] at H
  cases he : e i <;> cases hf : f i <;> simp [sgn,he,hf] at H ⊢ <;> norm_num at H

noncomputable def gammaIsometries (m : ℕ) : Finset Mat4 := by
  classical
  exact ((Finset.univ : Finset Sign).filter fun e=>idx e=m).image signMatrix

theorem gammaIsometries_exact (m : ℕ) (R : Mat4) :
    R∈gammaIsometries m ↔ Rᵀ*R=1 ∧ 0<m ∧ (gammaCSL R).relIndex Gamma=m := by
  classical
  change R∈((Finset.univ : Finset Sign).filter fun e=>idx e=m).image signMatrix ↔ _
  simp only [Finset.mem_image,Finset.mem_filter,Finset.mem_univ,true_and]
  constructor
  · rintro ⟨e,he,rfl⟩
    have H := (euclidean_coincidence_exact (signMatrix e)).2 ⟨e,rfl⟩
    have hE : (gammaCSL (signMatrix e)).relIndex Gamma=m := (euclidean_sign_index e).trans ((idx_eq_actual e).symm.trans he)
    exact ⟨H.1,by rw [← hE]; exact H.2,hE⟩
  · rintro ⟨hR,hm,hI⟩
    obtain ⟨e,rfl⟩ := (euclidean_coincidence_exact R).1 ⟨hR,by rwa [hI]⟩
    exact ⟨e,(idx_eq_actual e).trans ((euclidean_sign_index e).symm.trans hI),rfl⟩

theorem gammaIsometries_card (m : ℕ) : (gammaIsometries m).card=fullCount m := by
  classical
  unfold gammaIsometries fullCount
  exact Finset.card_image_of_injective _ signMatrix_injective

noncomputable def gammaSites (m : ℕ) : Finset (AddSubgroup R4) := by
  classical
  exact (gammaIsometries m).image gammaCSL

theorem gammaSites_exact (m : ℕ) (H : AddSubgroup R4) :
    H∈gammaSites m ↔ ∃ R∈gammaIsometries m,H=gammaCSL R := by
  classical
  simp only [gammaSites,Finset.mem_image]
  constructor
  · rintro ⟨R,h,rfl⟩
    exact ⟨R,h,rfl⟩
  · rintro ⟨R,h,rfl⟩
    exact ⟨R,h,rfl⟩

theorem gammaSites_transfer (m : ℕ) :
    gammaSites m=(sites m).image (fun H=>(H.map intReal).map (matHom D)) := by
  classical
  ext H
  unfold gammaSites gammaIsometries sites
  simp only [Finset.mem_image,Finset.mem_filter,Finset.mem_univ,true_and]
  constructor
  · rintro ⟨R,⟨e,he,rfl⟩,rfl⟩
    exact ⟨CSL e,⟨e,he,rfl⟩,(euclidean_sign_intersection e).symm⟩
  · rintro ⟨S,⟨e,he,rfl⟩,rfl⟩
    exact ⟨signMatrix e,⟨e,he,rfl⟩,euclidean_sign_intersection e⟩

theorem gammaSites_card (m : ℕ) : (gammaSites m).card=f m := by
  classical
  rw [gammaSites_transfer]
  unfold f
  apply Finset.card_image_of_injective
  intro H K h
  exact (AddSubgroup.map_injective intReal_injective) ((AddSubgroup.map_injective D_injective) h)

noncomputable def actualF (m : ℕ) := (gammaSites m).card
noncomputable def actualFIso (m : ℕ) := (gammaIsometries m).card/(gammaIsometries 1).card

theorem actualFIso_eq (m : ℕ) : actualFIso m=normalCount m := by
  rw [actualFIso,gammaIsometries_card,gammaIsometries_card,normalization_exact m,full_counts.1]
  omega

theorem Euclidean_counterexample :
    (∀ m n : ℕ,Nat.Coprime m n→actualF (m*n)=actualF m*actualF n) ∧
    actualF 3=1 ∧ actualF 5=1 ∧ actualF 15=1 ∧
    actualFIso 3=1 ∧ actualFIso 5=1 ∧ actualFIso 15=5 ∧
    Nat.Coprime 3 5 ∧ actualFIso (3*5)≠actualFIso 3*actualFIso 5 := by
  simp only [actualF,gammaSites_card,actualFIso_eq]
  refine ⟨f_multiplicative,?_,?_,?_,normal_counts.2.1,normal_counts.2.2.1,normal_counts.2.2.2,by decide,by decide⟩
  all_goals rw [f_exact]; decide

end
end Zeiner

#print axioms Zeiner.signMatrix_injective
#print axioms Zeiner.gammaIsometries_exact
#print axioms Zeiner.gammaIsometries_card
#print axioms Zeiner.gammaSites_exact
#print axioms Zeiner.gammaSites_transfer
#print axioms Zeiner.gammaSites_card
#print axioms Zeiner.actualFIso_eq
#print axioms Zeiner.Euclidean_counterexample
