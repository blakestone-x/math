import Std
/-! Structural compact shared-parent theorem. The standard period-chain
    identity supplies the major and remainder membership hypotheses. -/
namespace RiisParentChain
abbrev Comp := Nat × Nat

theorem overlap_parent_bound
    (A B : List Comp) (z o Z O dz doo rz ro k t : Nat)
    (hk : 2 ≤ k) (hdo : 0 < doo)
    (hcZ : z=(k-1)*dz+rz) (hcO : o=(k-1)*doo+ro)
    (hXZ : Z=k*dz+rz) (hXO : O=k*doo+ro)
    (hshared : ∀ c, c∈A → c∈B → c.2=0 ∧ c.1 ≤ t)
    (hmajor : 3 ≤ k →
       ((k-2)*dz+rz,(k-2)*doo+ro)∈A ∧ ((k-2)*dz+rz,(k-2)*doo+ro)∈B)
    (hrem : 0 < rz+ro → (rz,ro)∈A ∧ (rz,ro)∈B) :
    k=2 ∧ ro=0 ∧ rz ≤ t ∧ 2*z-t ≤ Z ∧ 2*o=O := by
  have hk2 : k=2 := by
    by_cases hn : k=2
    · exact hn
    have hk3 : 3 ≤ k := by omega
    have HM := hmajor hk3
    have H := (hshared _ HM.1 HM.2).1
    have HP : 0 <(k-2)*doo := Nat.mul_pos (by omega) hdo
    change (k-2)*doo+ro=0 at H
    omega
  subst k
  have hr : ro=0 ∧ rz ≤ t := by
    by_cases H : 0 < rz+ro
    · exact hshared _ (hrem H).1 (hrem H).2
    · omega
  simp at hcZ hcO hXZ hXO
  omega

theorem disjoint_parent_bound (z o Z O t : Nat) (hz : 2*z ≤ Z) (ho : 2*o ≤ O) :
    2*z-t ≤ Z ∧ 2*o ≤ O := by omega

end RiisParentChain
#print axioms RiisParentChain.overlap_parent_bound
