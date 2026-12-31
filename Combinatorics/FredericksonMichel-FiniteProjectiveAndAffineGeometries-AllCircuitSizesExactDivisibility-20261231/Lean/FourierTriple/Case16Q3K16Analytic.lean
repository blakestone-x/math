import SharpPartition
open ProjectiveTiling
namespace Case16Q3K16
local instance : Fact (Nat.Prime 3) := ⟨by decide⟩
theorem case_partition_analytic {K F:Type*} [Field K] [Field F] [Algebra K F]
    [Fintype K] [Fintype F] [Module (ZMod 3) K] [Module (ZMod 3) F]
    [IsScalarTower (ZMod 3) K K] [IsScalarTower (ZMod 3) K F]
    (hK:Fintype.card K=3) (hF:Fintype.card F=43046721) :
    hasProjectiveCircuitPartition K F 16 := by
  have hn : Module.finrank K F=16 := by
    have h := Module.card_eq_pow_finrank (K:=K) (V:=F)
    rw [hK,hF] at h
    have he : 3^16 = (3:ℕ)^Module.finrank K F := by exact h
    exact (Nat.pow_right_injective (by decide : 1<3) he).symm
  have hs : Real.sqrt (43046721:ℝ)=6561 := by norm_num
  apply sharp_rank_projective_partition (p:=3) (r:=13)
  · rw [point_card,hK,hF]; decide
  · rw [hn]; decide
  · rw [hF]; decide
  · rw [hK,hF]; norm_num [hs]
  · rw [hK,hF]; norm_num [hs]
#print axioms case_partition_analytic
end Case16Q3K16
