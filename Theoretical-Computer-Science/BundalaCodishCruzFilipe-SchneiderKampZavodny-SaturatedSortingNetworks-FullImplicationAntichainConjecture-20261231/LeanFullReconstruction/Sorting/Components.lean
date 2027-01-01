import Sorting.Ambiguity
namespace Sorting
namespace Orbit
set_option linter.unusedSectionVars false
variable {I : Type*} [DecidableEq I]
def component (S T : Layer I) (x : I) : Set I :=
  {y | inOrbit (rot S T) x y ∨ inOrbit (rot S T) (S.mate x) y}

theorem component_refl (S T : Layer I) (x : I) : x∈component S T x := Or.inl (orbit_refl _ _)
theorem component_symm (S T : Layer I) {x y : I} (h : y∈component S T x) : x∈component S T y := by
  rcases h with h|h
  · exact Or.inl (orbit_symm h)
  · have hh := orbit_flip S T h
    rw [S.inv] at hh
    exact Or.inr (orbit_symm hh)
theorem component_trans (S T : Layer I) {x y z : I} (h : y∈component S T x) (h' : z∈component S T y) :
    z∈component S T x := by
  rcases h with h|h <;> rcases h' with h'|h'
  · exact Or.inl (orbit_trans h h')
  · exact Or.inr (orbit_trans (orbit_flip S T h) h')
  · exact Or.inr (orbit_trans h h')
  · have hh := orbit_flip S T h
    rw [S.inv] at hh
    exact Or.inl (orbit_trans hh h')

theorem component_eq (S T : Layer I) {x y : I} (h : y∈component S T x) : component S T y=component S T x := by
  ext z
  exact ⟨component_trans S T h,component_trans S T (component_symm S T h)⟩

theorem component_closed_S (S T : Layer I) (x : I) : closed S (component S T x) := by
  intro i hi
  rcases hi with hi|hi
  · exact Or.inr (orbit_flip S T hi)
  · have hh := orbit_flip S T hi; rw [S.inv] at hh
    exact Or.inl hh

theorem component_closed_T (S T : Layer I) (x : I) : closed T (component S T x) := by
  intro i hi
  have hh := component_closed_S S T x i hi
  rw [T_rot S T]
  have h' : inOrbit (rot S T) (S.mate i) (rot S T (S.mate i)) := ⟨1,by simp⟩
  exact component_trans S T hh (Or.inl h')

theorem closed_zpow (S T : Layer I) (U : Set I) (hS : closed S U) (hT : closed T U)
    {x : I} (hx : x∈U) (k : ℤ) : ((rot S T)^k) x∈U := by
  induction k using Int.induction_on with
  | zero => simpa
  | succ n ih =>
    rw [show (n:ℤ)+1=1+(n:ℤ) by ring,zpow_add,zpow_one,Equiv.Perm.mul_apply,rot_apply]
    exact hT _ (hS _ ih)
  | pred n ih =>
    rw [show -(n:ℤ)-1 = -1+ -(n:ℤ) by ring,zpow_add,zpow_neg_one,Equiv.Perm.mul_apply,rot_inv,rot_apply]
    exact hS _ (hT _ ih)

theorem component_subset_closed (S T : Layer I) (U : Set I) (hS : closed S U) (hT : closed T U)
    {x : I} (hx : x∈U) : component S T x⊆U := by
  rintro y (⟨k,rfl⟩|⟨k,rfl⟩)
  · exact closed_zpow S T U hS hT hx k
  · exact closed_zpow S T U hS hT (hS x hx) k

theorem restrict_zpow (S T : Layer I) (U : Set I) (hS : closed S U) (hT : closed T U)
    (x : U) (k : ℤ) : (((rot (S.restrict U hS) (T.restrict U hT))^k) x).val=((rot S T)^k) x.val := by
  induction k using Int.induction_on with
  | zero => simp
  | succ n ih =>
    rw [show (n:ℤ)+1=1+(n:ℤ) by ring,zpow_add,zpow_one,Equiv.Perm.mul_apply,
      zpow_add,zpow_one,Equiv.Perm.mul_apply,rot_apply,rot_apply]
    change T.mate (S.mate (((rot (S.restrict U hS) (T.restrict U hT))^(n:ℤ)) x).val)=_
    rw [ih]
  | pred n ih =>
    rw [show -(n:ℤ)-1 = -1+ -(n:ℤ) by ring,zpow_add,zpow_neg_one,Equiv.Perm.mul_apply,rot_inv,rot_apply,
      zpow_add,zpow_neg_one,Equiv.Perm.mul_apply,rot_inv,rot_apply]
    change S.mate (T.mate (((rot (S.restrict U hS) (T.restrict U hT))^(-(n:ℤ))) x).val)=_
    rw [ih]

theorem component_restrict_covered (S T : Layer I) (x : I) :
    ∀ y : component S T x,
    inOrbit (rot (S.restrict _ (component_closed_S S T x)) (T.restrict _ (component_closed_T S T x)))
      ⟨x,component_refl S T x⟩ y ∨
    inOrbit (rot (S.restrict _ (component_closed_S S T x)) (T.restrict _ (component_closed_T S T x)))
      ((S.restrict _ (component_closed_S S T x)).mate ⟨x,component_refl S T x⟩) y := by
  intro y
  rcases y.property with ⟨k,h⟩|⟨k,h⟩
  · exact Or.inl ⟨k,Subtype.ext ((restrict_zpow S T _ _ _ _ k).trans h)⟩
  · exact Or.inr ⟨k,Subtype.ext ((restrict_zpow S T _ _ _ _ k).trans h)⟩
end Orbit
end Sorting

#print axioms Sorting.Orbit.component
#print axioms Sorting.Orbit.component_refl
#print axioms Sorting.Orbit.component_symm
#print axioms Sorting.Orbit.component_trans
#print axioms Sorting.Orbit.component_eq
#print axioms Sorting.Orbit.component_closed_S
#print axioms Sorting.Orbit.component_closed_T
#print axioms Sorting.Orbit.closed_zpow
#print axioms Sorting.Orbit.component_subset_closed
#print axioms Sorting.Orbit.restrict_zpow
#print axioms Sorting.Orbit.component_restrict_covered
