import EOP.Thin

open scoped BigOperators
namespace EOP
attribute [local instance] Classical.propDecidable
variable {V W : Type*} [Fintype V] [Fintype W]

theorem source_rooted_formula (G : Graph V) (H : Graph W) (r : W) :
    let a := A H r
    let b := B H r
    let c := rho H-a
    let d := D H r-a
    rho (rootedProduct G H r) = Fintype.card V*a+
      (if b<a then c*alpha G else
        if c=0 then rho G else
          if c=1 then (if d=0 then alpha G else sigma G)
          else Wc G c) := by
  dsimp only
  have ⟨hBA,hAC,hBD,hDC⟩ := local_inequalities H r
  rw [exact_rooted_profile]
  by_cases h : B H r<A H r
  · simp only [h,if_pos]
    exact profile_case_AgtB G _ _ _ _ h hAC hDC
  · have he : B H r=A H r := by omega
    have hdA : A H r≤D H r := by omega
    simp only [h]
    rw [he]
    by_cases hc0 : rho H-A H r=0
    · have hC : rho H=A H r := by omega
      have hD : D H r=A H r := by omega
      simp [hC,hD,profile_case_zero]
    · by_cases hc1 : rho H-A H r=1
      · have hC : rho H=A H r+1 := by omega
        by_cases hd0 : D H r-A H r=0
        · have hD : D H r=A H r := by omega
          simp [hC,hD,profile_case_one_zero]
        · have hD : D H r=A H r+1 := by omega
          simp [hC,hD,profile_case_one_one]
      · have hc : 2≤rho H-A H r := by omega
        have hC : rho H=A H r+(rho H-A H r) := by omega
        have hD : D H r=rho H := large_root_gain H r (by omega)
        simp only [hc0,hc1]
        rw [hD]
        have hp := profile_case_large G (A H r) (rho H-A H r) hc
        have hh : A H r+(rho H-A H r)=rho H := hC.symm
        rwa [hh] at hp

end EOP

#print axioms EOP.source_rooted_formula
