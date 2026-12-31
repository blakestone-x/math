import SmallPrime
import ScreenedTheorem
import Case3Q4K3Witness
import Case4Q2K3Witness
import Case4Q3K4Witness
import Case4Q5K4Witness
import Case6Q2K3Witness
import Case8Q2K5Witness
import Case8Q3K8Witness
import Case9Q2K7Witness
import Case12Q2K7Witness
import Case12Q2K9Witness
import Case16Q2K15Structured
import Case16Q3K16Analytic
open ProjectiveTiling ProjectiveArithmetic
namespace CircuitCertificate
variable {F K:Type*} [Field F] [Field K] [Algebra K F] [Fintype F] [Fintype K]
theorem nonHamilton_all_iff {p r:ℕ} [Fact p.Prime]
    [Module (ZMod p) K] [Module (ZMod p) F] [IsScalarTower (ZMod p) K K] [IsScalarTower (ZMod p) K F]
    (hkn:r+3≤Module.finrank K F) : hasProjectiveCircuitPartition K F (r+3) ↔
      (r+3)∣((Fintype.card F-1)/(Fintype.card K-1)) := by
  constructor
  · intro h; rw [←point_card (K:=K) (F:=F)]; exact (partition_necessary h).1
  · intro hd
    by_cases he:(Module.finrank K F,Fintype.card K,r+3)∈exceptions
    · simp only [exceptions,List.mem_cons,Prod.mk.injEq,List.not_mem_nil,or_false] at he
      rcases he with ⟨hn,hq,hk⟩|⟨hn,hq,hk⟩|⟨hn,hq,hk⟩|⟨hn,hq,hk⟩|⟨hn,hq,hk⟩|⟨hn,hq,hk⟩|⟨hn,hq,hk⟩|⟨hn,hq,hk⟩|⟨hn,hq,hk⟩|⟨hn,hq,hk⟩|⟨hn,hq,hk⟩|⟨hn,hq,hk⟩
      · have hp : p=2 := (small_prime_of_card (K:=K) (by simp [hq])).2.2.1 hq
        subst p
        have hr:r=0 := by omega
        subst r
        have hF:Fintype.card F=64 := by rw [Module.card_eq_pow_finrank (K:=K),hq,hn]; decide
        exact Case3Q4K3.case_partition hq hF
      · have hp : p=2 := (small_prime_of_card (K:=K) (by simp [hq])).1 hq
        subst p
        have hr:r=0 := by omega
        subst r
        have hF:Fintype.card F=16 := by rw [Module.card_eq_pow_finrank (K:=K),hq,hn]; decide
        exact Case4Q2K3.case_partition hq hF
      · have hp : p=3 := (small_prime_of_card (K:=K) (by simp [hq])).2.1 hq
        subst p
        have hr:r=1 := by omega
        subst r
        have hF:Fintype.card F=81 := by rw [Module.card_eq_pow_finrank (K:=K),hq,hn]; decide
        exact Case4Q3K4.case_partition hq hF
      · have hp : p=5 := (small_prime_of_card (K:=K) (by simp [hq])).2.2.2 hq
        subst p
        have hr:r=1 := by omega
        subst r
        have hF:Fintype.card F=625 := by rw [Module.card_eq_pow_finrank (K:=K),hq,hn]; decide
        exact Case4Q5K4.case_partition hq hF
      · have hp : p=2 := (small_prime_of_card (K:=K) (by simp [hq])).1 hq
        subst p
        have hr:r=0 := by omega
        subst r
        have hF:Fintype.card F=64 := by rw [Module.card_eq_pow_finrank (K:=K),hq,hn]; decide
        exact Case6Q2K3.case_partition hq hF
      · have hp : p=2 := (small_prime_of_card (K:=K) (by simp [hq])).1 hq
        subst p
        have hr:r=2 := by omega
        subst r
        have hF:Fintype.card F=256 := by rw [Module.card_eq_pow_finrank (K:=K),hq,hn]; decide
        exact Case8Q2K5.case_partition hq hF
      · have hp : p=3 := (small_prime_of_card (K:=K) (by simp [hq])).2.1 hq
        subst p
        have hr:r=5 := by omega
        subst r
        have hF:Fintype.card F=6561 := by rw [Module.card_eq_pow_finrank (K:=K),hq,hn]; decide
        exact Case8Q3K8.case_partition hq hF
      · have hp : p=2 := (small_prime_of_card (K:=K) (by simp [hq])).1 hq
        subst p
        have hr:r=4 := by omega
        subst r
        have hF:Fintype.card F=512 := by rw [Module.card_eq_pow_finrank (K:=K),hq,hn]; decide
        exact Case9Q2K7.case_partition hq hF
      · have hp : p=2 := (small_prime_of_card (K:=K) (by simp [hq])).1 hq
        subst p
        have hr:r=4 := by omega
        subst r
        have hF:Fintype.card F=4096 := by rw [Module.card_eq_pow_finrank (K:=K),hq,hn]; decide
        exact Case12Q2K7.case_partition hq hF
      · have hp : p=2 := (small_prime_of_card (K:=K) (by simp [hq])).1 hq
        subst p
        have hr:r=6 := by omega
        subst r
        have hF:Fintype.card F=4096 := by rw [Module.card_eq_pow_finrank (K:=K),hq,hn]; decide
        exact Case12Q2K9.case_partition hq hF
      · have hp : p=2 := (small_prime_of_card (K:=K) (by simp [hq])).1 hq
        subst p
        have hr:r=12 := by omega
        subst r
        have hF:Fintype.card F=65536 := by rw [Module.card_eq_pow_finrank (K:=K),hq,hn]; decide
        exact Case16Q2K15.case_partition hq hF
      · have hp : p=3 := (small_prime_of_card (K:=K) (by simp [hq])).2.1 hq
        subst p
        have hr:r=13 := by omega
        subst r
        have hF:Fintype.card F=43046721 := by rw [Module.card_eq_pow_finrank (K:=K),hq,hn]; decide
        exact Case16Q3K16.case_partition_analytic hq hF
    · exact (nonHamilton_outside_exceptions_iff (p:=p) hkn he).mpr hd
#print axioms nonHamilton_all_iff
end CircuitCertificate
