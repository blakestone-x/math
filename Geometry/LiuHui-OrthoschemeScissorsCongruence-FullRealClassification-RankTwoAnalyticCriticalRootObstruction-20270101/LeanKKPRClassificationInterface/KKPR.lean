import Mathlib.Data.Fin.VecNotation
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Data.Real.Basic
import Mathlib.Tactic
noncomputable section
namespace Orthoscheme
def opposite : Fin 6 → Fin 6 := ![1,0,3,2,5,4]
def kkprTable : List (ℕ × (Fin 6 → ℕ)) :=
  [(12, ![3,4,3,4,6,8]),
   (24, ![5,9,6,8,13,15]),
   (12, ![3,6,4,6,4,6]),
   (24, ![7,11,7,13,8,12]),
   (15, ![3,3,3,5,10,10]),
   (15, ![2,4,4,4,10,10]),
   (15, ![3,3,4,4,9,11]),
   (15, ![3,3,5,5,9,9]),
   (15, ![5,5,5,9,6,6]),
   (15, ![3,7,6,6,7,7]),
   (15, ![4,8,5,5,7,7]),
   (21, ![3,9,7,7,12,12]),
   (21, ![4,10,6,6,12,12]),
   (21, ![6,6,7,7,9,15]),
   (30, ![6,12,10,15,10,20]),
   (30, ![4,14,10,15,12,18]),
   (60, ![8,28,19,31,25,35]),
   (60, ![12,24,15,35,25,35]),
   (60, ![13,23,15,35,24,36]),
   (60, ![13,23,19,31,20,40]),
   (30, ![6,18,10,10,15,15]),
   (30, ![4,16,12,12,15,15]),
   (30, ![9,21,10,10,12,12]),
   (30, ![6,6,10,12,15,20]),
   (30, ![5,7,11,11,15,20]),
   (60, ![7,17,20,24,35,35]),
   (60, ![7,17,22,22,33,37]),
   (60, ![10,14,17,27,35,35]),
   (60, ![12,12,17,27,33,37]),
   (30, ![6,10,10,15,12,18]),
   (30, ![5,11,10,15,13,17]),
   (60, ![10,22,21,29,25,35]),
   (60, ![11,21,19,31,26,34]),
   (60, ![11,21,21,29,24,36]),
   (60, ![12,20,19,31,25,35]),
   (30, ![6,10,6,10,15,24]),
   (60, ![7,25,12,20,35,43]),
   (30, ![6,12,6,12,15,20]),
   (60, ![12,24,13,23,29,41]),
   (30, ![6,12,10,10,15,18]),
   (30, ![7,13,9,9,15,18]),
   (60, ![12,24,17,23,33,33]),
   (60, ![14,26,15,21,33,33]),
   (60, ![15,21,20,20,27,39]),
   (60, ![17,23,18,18,27,39]),
   (30, ![6,15,6,18,10,20]),
   (30, ![6,15,7,17,9,21]),
   (60, ![9,33,14,34,21,39]),
   (60, ![9,33,15,33,20,40]),
   (60, ![11,31,12,36,21,39]),
   (60, ![11,31,15,33,18,42]),
   (30, ![6,15,10,15,12,15]),
   (30, ![6,15,11,14,11,16]),
   (30, ![8,13,8,17,12,15]),
   (30, ![8,13,9,18,11,14]),
   (30, ![8,17,9,12,11,16]),
   (30, ![9,12,9,18,10,15]),
   (30, ![10,12,10,12,15,12]),
   (60, ![19,25,20,24,29,25])]
theorem kkprTable_count : kkprTable.length=59 := by decide
theorem kkprTable_den_positive : ∀ r ∈ kkprTable, 0<r.1 := by decide
theorem kkprTable_no_opposite_and_third :
    ∀ r ∈ kkprTable, ∀ i j : Fin 6, j≠i → j≠opposite i →
      ¬(2*r.2 i=r.1 ∧ 2*r.2 (opposite i)=r.1 ∧ 2*r.2 j=r.1) := by decide
def kkprFamilyOne (x : ℝ) : Fin 6 → ℝ := ![1/2,1/2,1-2*x,1/3,x,x]
def kkprFamilyTwo (x : ℝ) : Fin 6 → ℝ := ![5/6-x,1/6+x,2/3-x,2/3-x,x,x]
def kkprSporadic (r : ℕ × (Fin 6 → ℕ)) (i : Fin 6) : ℝ := (r.2 i : ℝ)/r.1
def kkprAllowed (v : Fin 6 → ℝ) : Prop :=
    (∃ x : ℝ, 1/6<x ∧ x<1/2 ∧ v=kkprFamilyOne x) ∨
    (∃ x : ℝ, 1/6<x ∧ x≤1/3 ∧ v=kkprFamilyTwo x) ∨
    (∃ r ∈ kkprTable, v=kkprSporadic r)
def orthoschemeAngles (A C D : ℝ) : Fin 6 → ℝ := ![A,C,1/2,1/2,D,1/2]
def oppositeEquivalent (v w : Fin 6 → ℝ) : Prop :=
    ∃ σ : Equiv.Perm (Fin 6), (∀ i, σ (opposite i)=opposite (σ i)) ∧ ∀ i, v i=w (σ i)
theorem three_right_distinct {σ : Equiv.Perm (Fin 6)} :
    σ 2≠σ 3 ∧ σ 2≠σ 5 ∧ σ 3≠σ 5 := by
  exact ⟨fun h => (by decide : (2:Fin 6)≠3) (σ.injective h),
    fun h => (by decide : (2:Fin 6)≠5) (σ.injective h),
    fun h => (by decide : (3:Fin 6)≠5) (σ.injective h)⟩
theorem three_in_two_impossible {i j k : Fin 6}
    (hij : i≠j) (hik : i≠k) (hjk : j≠k)
    (hi : i=0 ∨ i=1) (hj : j=0 ∨ j=1) (hk : k=0 ∨ k=1) : False := by aesop
theorem kkpr_one_right_indices {x : ℝ} (_hx : 1/6<x) (hx' : x<1/2)
    (hne : x≠1/4) {i : Fin 6} (h : kkprFamilyOne x i=1/2) :
    i=0 ∨ i=1 := by
  fin_cases i
  · exact Or.inl rfl
  · exact Or.inr rfl
  · change 1-2*x=1/2 at h
    exact False.elim (hne (by linarith))
  · change (1/3:ℝ)=1/2 at h
    norm_num at h
  · change x=1/2 at h; linarith
  · change x=1/2 at h; linarith
theorem kkpr_two_right_indices {x : ℝ} (hx : 1/6<x) (hx' : x≤1/3)
    {i : Fin 6} (h : kkprFamilyTwo x i=1/2) :
    i=0 ∨ i=1 := by
  fin_cases i <;> simp [kkprFamilyTwo] at h ⊢ <;> linarith
theorem kkpr_first_family_parameter {A C D x : ℝ} (hx : 1/6<x) (hx' : x<1/2)
    (h : oppositeEquivalent (orthoschemeAngles A C D) (kkprFamilyOne x)) : x=1/4 := by
  obtain ⟨σ,hopp,hσ⟩ := h
  by_contra hn
  obtain ⟨h1,h2,h3⟩ := three_right_distinct (σ:=σ)
  have h4 : kkprFamilyOne x (σ 2)=1/2 := (hσ 2).symm
  have h5 : kkprFamilyOne x (σ 3)=1/2 := (hσ 3).symm
  have h6 : kkprFamilyOne x (σ 5)=1/2 := (hσ 5).symm
  exact three_in_two_impossible h1 h2 h3 (kkpr_one_right_indices hx hx' hn h4)
    (kkpr_one_right_indices hx hx' hn h5) (kkpr_one_right_indices hx hx' hn h6)
theorem kkpr_second_family_impossible {A C D x : ℝ} (hx : 1/6<x) (hx' : x≤1/3)
    (h : oppositeEquivalent (orthoschemeAngles A C D) (kkprFamilyTwo x)) : False := by
  obtain ⟨σ,hopp,hσ⟩ := h
  obtain ⟨h1,h2,h3⟩ := three_right_distinct (σ:=σ)
  have h4 : kkprFamilyTwo x (σ 2)=1/2 := (hσ 2).symm
  have h5 : kkprFamilyTwo x (σ 3)=1/2 := (hσ 3).symm
  have h6 : kkprFamilyTwo x (σ 5)=1/2 := (hσ 5).symm
  exact three_in_two_impossible h1 h2 h3 (kkpr_two_right_indices hx hx' h4)
    (kkpr_two_right_indices hx hx' h5) (kkpr_two_right_indices hx hx' h6)
theorem kkpr_sporadic_impossible {A C D : ℝ} {r : ℕ × (Fin 6 → ℕ)}
    (hr : r∈kkprTable) (h : oppositeEquivalent (orthoschemeAngles A C D) (kkprSporadic r)) : False := by
  obtain ⟨σ,hopp,hσ⟩ := h
  have hop : σ 3=opposite (σ 2) := hopp 2
  have h1 : kkprSporadic r (σ 2)=1/2 := (hσ 2).symm
  have h2 : kkprSporadic r (opposite (σ 2))=1/2 := by rw [← hop]; exact (hσ 3).symm
  have h3 : kkprSporadic r (σ 5)=1/2 := (hσ 5).symm
  have hden := kkprTable_den_positive r hr
  have hden' : (r.1:ℝ)≠0 := by exact_mod_cast hden.ne'
  have hconvert (i : Fin 6) (h : kkprSporadic r i=1/2) : 2*r.2 i=r.1 := by
    unfold kkprSporadic at h
    apply (div_eq_iff hden').mp at h
    have hh : (2:ℝ)*(r.2 i:ℝ)=r.1 := by linarith
    exact_mod_cast hh
  apply kkprTable_no_opposite_and_third r hr (σ 2) (σ 5)
  · exact fun he => (by decide : (5:Fin 6)≠2) (σ.injective he)
  · rw [← hop]; exact fun he => (by decide : (5:Fin 6)≠3) (σ.injective he)
  · exact ⟨hconvert _ h1,hconvert _ h2,hconvert _ h3⟩
theorem kkpr_fourth_angles {A C D : ℝ}
    (hA : A<1/2) (hC : C<1/2) (hD : D<1/2)
    (h : oppositeEquivalent (orthoschemeAngles A C D) (kkprFamilyOne (1/4))) :
    A=1/4 ∧ C=1/4 ∧ D=1/3 := by
  obtain ⟨σ,hopp,hσ⟩ := h
  have hD' : D=kkprFamilyOne (1/4) (σ 4) := hσ 4
  have h5 : kkprFamilyOne (1/4) (opposite (σ 4))=1/2 := by rw [← hopp 4]; exact (hσ 5).symm
  have hs4 : σ 4=3 := by
    generalize he : σ 4=i at hD' h5 ⊢
    fin_cases i
    · change D=(1/2:ℝ) at hD'; linarith
    · change D=(1/2:ℝ) at hD'; linarith
    · change D=1-2*(1/4:ℝ) at hD'; norm_num at hD'; linarith
    · rfl
    · change (1/4:ℝ)=1/2 at h5; norm_num at h5
    · change (1/4:ℝ)=1/2 at h5; norm_num at h5
  have hD'' : D=1/3 := by rw [hD',hs4]; rfl
  have hs0 : σ 0≠3 := fun he => (by decide : (0:Fin 6)≠4) (σ.injective (he.trans hs4.symm))
  have hs1 : σ 1≠3 := fun he => (by decide : (1:Fin 6)≠4) (σ.injective (he.trans hs4.symm))
  have hA' : A=kkprFamilyOne (1/4) (σ 0) := hσ 0
  have hC' : C=kkprFamilyOne (1/4) (σ 1) := hσ 1
  constructor
  · generalize he : σ 0=i at hA' hs0
    fin_cases i
    · change A=1/2 at hA'; linarith
    · change A=1/2 at hA'; linarith
    · change A=1-2*(1/4:ℝ) at hA'; norm_num at hA'; linarith
    · exact False.elim (hs0 rfl)
    · exact hA'
    · exact hA'
  constructor
  · generalize he : σ 1=i at hC' hs1
    fin_cases i
    · change C=1/2 at hC'; linarith
    · change C=1/2 at hC'; linarith
    · change C=1-2*(1/4:ℝ) at hC'; norm_num at hC'; linarith
    · exact False.elim (hs1 rfl)
    · exact hC'
    · exact hC'
  · exact hD''
theorem kkpr_orthoscheme_classification {A C D : ℝ}
    (hA : A<1/2) (hC : C<1/2) (hD : D<1/2)
    (h : ∃ v, kkprAllowed v ∧ oppositeEquivalent (orthoschemeAngles A C D) v) :
    A=1/4 ∧ C=1/4 ∧ D=1/3 := by
  obtain ⟨v,hv,he⟩ := h
  rcases hv with ⟨x,hx,hx',rfl⟩|⟨x,hx,hx',rfl⟩|⟨r,hr,rfl⟩
  · have hparam := kkpr_first_family_parameter hx hx' he
    rw [hparam] at he
    exact kkpr_fourth_angles hA hC hD he
  · exact False.elim (kkpr_second_family_impossible hx hx' he)
  · exact False.elim (kkpr_sporadic_impossible hr he)
end Orthoscheme

#print axioms Orthoscheme.opposite
#print axioms Orthoscheme.kkprTable
#print axioms Orthoscheme.kkprTable_count
#print axioms Orthoscheme.kkprTable_den_positive
#print axioms Orthoscheme.kkprTable_no_opposite_and_third
#print axioms Orthoscheme.kkprFamilyOne
#print axioms Orthoscheme.kkprFamilyTwo
#print axioms Orthoscheme.kkprSporadic
#print axioms Orthoscheme.kkprAllowed
#print axioms Orthoscheme.orthoschemeAngles
#print axioms Orthoscheme.oppositeEquivalent
#print axioms Orthoscheme.three_right_distinct
#print axioms Orthoscheme.three_in_two_impossible
#print axioms Orthoscheme.kkpr_one_right_indices
#print axioms Orthoscheme.kkpr_two_right_indices
#print axioms Orthoscheme.kkpr_first_family_parameter
#print axioms Orthoscheme.kkpr_second_family_impossible
#print axioms Orthoscheme.kkpr_sporadic_impossible
#print axioms Orthoscheme.kkpr_fourth_angles
#print axioms Orthoscheme.kkpr_orthoscheme_classification
