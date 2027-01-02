import FWFactors

noncomputable section
open scoped Matrix

namespace FactorWidth
open Matrix
open scoped Matrix

def RealWidthFactor (n : ℕ) : Prop :=
  ∃ Q : Matrix Row (Fin n) ℝ,Q*Qᵀ=A ℝ ∧ ∀ l,width (fun a=>Q a l)≤44

def ComplexWidthFactor (n : ℕ) : Prop :=
  ∃ Q : Matrix Row (Fin n) ℂ,Q*Qᴴ=A ℂ ∧ ∀ l,width (fun a=>Q a l)≤44

theorem real_width_exact :
    RealWidthFactor 10 ∧ ∀ n,RealWidthFactor n → 10≤n := by
  constructor
  · obtain ⟨Q,h,hw⟩ := real_factor_upper
    let e : Fin 5 × Fin 2 ≃ Fin 10 := finProdFinEquiv
    refine ⟨fun a l=>Q a (e.symm l),?_,fun l=>hw (e.symm l)⟩
    ext a b
    have hh := congrFun (congrFun h a) b
    change (∑ l : Fin 10,Q a (e.symm l)*Q b (e.symm l))=_
    change (∑ l : Fin 5 × Fin 2,Q a l*Q b l)=_ at hh
    exact (Fintype.sum_equiv e.symm _ _ (fun _=>rfl)).trans hh
  · rintro n ⟨Q,h,hw⟩
    simpa using real_factor_lower Q h hw

theorem complex_width_exact :
    ComplexWidthFactor 5 ∧ ∀ n,ComplexWidthFactor n → 5≤n := by
  refine ⟨complex_factor_upper,?_⟩
  rintro n ⟨Q,h,_⟩
  simpa using complex_factor_lower Q h

theorem exact_sharp_ratio :
    Fintype.card Row=55 ∧ (A ℝ).rank=5 ∧
      RealWidthFactor 10 ∧ (∀ n,RealWidthFactor n → 10≤n) ∧
      ComplexWidthFactor 5 ∧ (∀ n,ComplexWidthFactor n → 5≤n) :=
  ⟨by decide,real_A_rank,real_width_exact.1,real_width_exact.2,complex_width_exact.1,complex_width_exact.2⟩

end FactorWidth

#print axioms FactorWidth.RealWidthFactor
#print axioms FactorWidth.ComplexWidthFactor
#print axioms FactorWidth.real_width_exact
#print axioms FactorWidth.complex_width_exact
#print axioms FactorWidth.exact_sharp_ratio
