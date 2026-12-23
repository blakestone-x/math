import Counterexample

/-! Two additional laws of the counterexample group. -/
namespace Packing

def comm {L : Type} [Group L] (x y : L) := x * y * x⁻¹ * y⁻¹

private def rot (x : H) := (show Fin 12 from x).val ∈ ([0,6,8] : List ℕ)
private def tr (x : A) := (show Fin 12 from x).val < 4
private instance (x : H) : Decidable (rot x) := by unfold rot; infer_instance
private instance (x : A) : Decidable (tr x) := by unfold tr; infer_instance

private theorem hcomm (x y u v : H) :
    comm x y * comm u v = comm u v * comm x y := by
  have a : ∀ x y : H, rot (comm x y) := by decide +kernel
  have b : ∀ x y : H, rot x → rot y → x*y = y*x := by decide +kernel
  exact b _ _ (a _ _) (a _ _)

private theorem acomm (x y u v : A) :
    comm x y * comm u v = comm u v * comm x y := by
  have a : ∀ x y : A, tr (comm x y) := by decide +kernel
  have b : ∀ x y : A, tr x → tr y → x*y = y*x := by decide +kernel
  exact b _ _ (a _ _) (a _ _)

theorem metabelian (x y u v : G) :
    comm x y * comm u v = comm u v * comm x y := by
  exact Prod.ext (hcomm x.1 y.1 u.1 v.1)
    (Prod.ext (acomm x.2.1 y.2.1 u.2.1 v.2.1)
      (mul_comm (comm x.2.2 y.2.2) (comm u.2.2 v.2.2)))

private theorem sixthH : ∀ a : H, a ^ 6 = 1 := by decide +kernel
private theorem sixthA : ∀ a : A, a ^ 6 = 1 := by decide +kernel
private theorem sixthC (a : Multiplicative (ZMod 3)) : a ^ 6 = 1 := by
  have h : ∀ b : Fin 3, (Multiplicative.ofAdd (show ZMod 3 from b)) ^ 6 = 1 := by decide +kernel
  exact h a.toAdd

theorem sixth (x : G) : x ^ 6 = 1 := by
  rcases x with ⟨h,a,c⟩
  exact Prod.ext (sixthH h) (Prod.ext (sixthA a) (sixthC c))

theorem order_six_element : ∃ x : G, ∀ i : Fin 6, i.val ≠ 0 → x ^ i.val ≠ 1 := by
  exact ⟨pt 7 0 0, by decide +kernel⟩

#print axioms order_six_element
#print axioms metabelian
#print axioms sixth
end Packing
