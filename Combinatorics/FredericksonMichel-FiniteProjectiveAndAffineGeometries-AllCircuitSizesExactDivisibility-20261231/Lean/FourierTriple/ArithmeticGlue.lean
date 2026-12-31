import Conversion
open ProjectiveTiling JacobiProjective
namespace ProjectiveArithmetic
variable {F K : Type*} [Field F] [Field K] [Algebra K F] [Fintype F] [Fintype K]
variable {r:ℕ}

theorem partition_of_analyticCover {p:ℕ} [Fact p.Prime]
    [Module (ZMod p) K] [Module (ZMod p) F] [IsScalarTower (ZMod p) K K]
    [IsScalarTower (ZMod p) K F]
    (h : analyticCover (Fintype.card K) (Module.finrank K F) (r+3)=true)
    (hd : (r+3)∣((Fintype.card F-1)/(Fintype.card K-1)))
    (hr : r+2≤Module.finrank K F) : hasProjectiveCircuitPartition K F (r+3) := by
  have hh := analyticCover_real _ _ _ (by omega) h
  have hc : (Fintype.card F:ℝ)=(Fintype.card K:ℝ)^(Module.finrank K F) := by
    exact_mod_cast (Module.card_eq_pow_finrank (K:=K) (V:=F))
  rw [←hc,show r+3-2=r+1 by omega] at hh
  rcases hh with h1|h2
  · exact (high_rank_projective_iff (p:=p) h1).mpr ⟨hd,hr⟩
  · exact (jacobi_projective_iff (p:=p) h2).mpr ⟨hd,hr⟩
#print axioms partition_of_analyticCover

theorem partition_large_q {p:ℕ} [Fact p.Prime]
    [Module (ZMod p) K] [Module (ZMod p) F] [IsScalarTower (ZMod p) K K]
    [IsScalarTower (ZMod p) K F]
    (hkn : r+3≤Module.finrank K F)
    (hq : 2*Module.finrank K F≤Fintype.card K)
    (hd : (r+3)∣((Fintype.card F-1)/(Fintype.card K-1))) :
    hasProjectiveCircuitPartition K F (r+3) := by
  have h := large_q_threshold (Fintype.card K) (Module.finrank K F) (r+3)
    (by omega) (by omega) hkn hq
  dsimp at h
  have hc : (Fintype.card F:ℝ)=(Fintype.card K:ℝ)^(Module.finrank K F) := by
    exact_mod_cast (Module.card_eq_pow_finrank (K:=K) (V:=F))
  rw [←hc,show r+3-2=r+1 by omega] at h
  exact (jacobi_projective_iff (p:=p) (Or.inl h)).mpr ⟨hd,by omega⟩
#print axioms partition_large_q
end ProjectiveArithmetic
