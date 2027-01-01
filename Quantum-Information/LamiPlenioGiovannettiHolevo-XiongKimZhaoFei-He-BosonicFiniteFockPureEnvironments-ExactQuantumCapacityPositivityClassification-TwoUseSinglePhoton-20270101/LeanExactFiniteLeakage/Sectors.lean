import Normalization
namespace BosonicTwoUse
theorem occ0_sector (i:PairOccupation) : photonNumber i=0↔∃ j:Fin 1,occ0 j=i := by
  rcases i with ⟨i,j⟩
  fin_cases i <;> fin_cases j <;> decide
theorem occ1_sector (i:PairOccupation) : photonNumber i=1↔∃ j:Fin 2,occ1 j=i := by
  rcases i with ⟨i,j⟩
  fin_cases i <;> fin_cases j <;> decide
theorem occ2_sector (i:PairOccupation) : photonNumber i=2↔∃ j:Fin 3,occ2 j=i := by
  rcases i with ⟨i,j⟩
  fin_cases i <;> fin_cases j <;> decide
theorem occ3_sector (i:PairOccupation) : photonNumber i=3↔∃ j:Fin 2,occ3 j=i := by
  rcases i with ⟨i,j⟩
  fin_cases i <;> fin_cases j <;> decide
theorem occ0_injective : Function.Injective occ0 := by unfold Function.Injective; decide
theorem occ1_injective : Function.Injective occ1 := by unfold Function.Injective; decide
theorem occ2_injective : Function.Injective occ2 := by unfold Function.Injective; decide
theorem occ3_injective : Function.Injective occ3 := by unfold Function.Injective; decide
theorem G_sector_complete (t r a b s:ℝ) (i j:PairOccupation) (h:G t r a b s i j≠0) :
    (∃ p q,(i=occ0 p)∧(j=occ3 q)) ∨
    (∃ p q,(i=occ1 p)∧(j=occ2 q)) ∨
    (∃ p q,(i=occ2 p)∧(j=occ1 q)) ∨
    (∃ p q,(i=occ3 p)∧(j=occ0 q)) := by
  have htotal:photonNumber i+photonNumber j=3:=by by_contra hh; exact h (G_total t r a b s i j hh)
  have hcases : (photonNumber i=0∧photonNumber j=3)∨
      (photonNumber i=1∧photonNumber j=2)∨
      (photonNumber i=2∧photonNumber j=1)∨
      (photonNumber i=3∧photonNumber j=0):=by omega
  rcases hcases with ⟨h1,h2⟩|⟨h1,h2⟩|⟨h1,h2⟩|⟨h1,h2⟩
  · obtain ⟨p,hp⟩:=(occ0_sector i).mp h1; obtain ⟨q,hq⟩:=(occ3_sector j).mp h2
    exact Or.inl ⟨p,q,hp.symm,hq.symm⟩
  · obtain ⟨p,hp⟩:=(occ1_sector i).mp h1; obtain ⟨q,hq⟩:=(occ2_sector j).mp h2
    exact Or.inr (Or.inl ⟨p,q,hp.symm,hq.symm⟩)
  · obtain ⟨p,hp⟩:=(occ2_sector i).mp h1; obtain ⟨q,hq⟩:=(occ1_sector j).mp h2
    exact Or.inr (Or.inr (Or.inl ⟨p,q,hp.symm,hq.symm⟩))
  · obtain ⟨p,hp⟩:=(occ3_sector i).mp h1; obtain ⟨q,hq⟩:=(occ0_sector j).mp h2
    exact Or.inr (Or.inr (Or.inr ⟨p,q,hp.symm,hq.symm⟩))
end BosonicTwoUse

#print axioms BosonicTwoUse.occ0_sector
#print axioms BosonicTwoUse.occ1_sector
#print axioms BosonicTwoUse.occ2_sector
#print axioms BosonicTwoUse.occ3_sector
#print axioms BosonicTwoUse.occ0_injective
#print axioms BosonicTwoUse.occ1_injective
#print axioms BosonicTwoUse.occ2_injective
#print axioms BosonicTwoUse.occ3_injective
#print axioms BosonicTwoUse.G_sector_complete
