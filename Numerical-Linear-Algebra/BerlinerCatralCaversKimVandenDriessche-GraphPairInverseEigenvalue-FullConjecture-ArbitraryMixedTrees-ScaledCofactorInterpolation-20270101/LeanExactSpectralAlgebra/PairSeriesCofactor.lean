import PairPowerCofactor
open Matrix
open scoped BigOperators

namespace GraphPair
open PowerSeries
variable {ι : Type*} [Fintype ι] [DecidableEq ι]
theorem actual_series_cofactor_factor (q S : PowerSeries ℝ) (b : Matrix ι Unit (PowerSeries ℝ))
    (D E : Matrix ι ι (PowerSeries ℝ)) (hDE : D*E=1) (hED : E*D=1) (he : Eᵀ=E)
    (hs : scalarBlock q = scalarBlock S+bᵀ*E*b) (v : ι) (d : ℕ)
    (hD : 0 < coeff 0 D.det) (hγ : (X : PowerSeries ℝ)^d ∣ (E*b) v ())
    (hγ0 : coeff d ((E*b) v ())≠0) :
    ∃ c : PowerSeries ℝ,
      (fromBlocks (scalarBlock q) bᵀ b D).adjugate (Sum.inr v) (Sum.inr v) =
      X^(2*d)*c+(fromBlocks (scalarBlock q) bᵀ b D).det*E v v ∧ 0 < coeff 0 c :=
  cofactor_power_factor D.det _ _ _ _ d hD hγ hγ0 (root_schur_symmetric_cofactor q S b D E hDE hED he hs v)
end GraphPair

#print axioms GraphPair.actual_series_cofactor_factor
