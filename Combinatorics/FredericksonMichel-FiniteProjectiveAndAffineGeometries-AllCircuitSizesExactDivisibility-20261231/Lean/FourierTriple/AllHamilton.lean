import AllNonHamilton
import HamiltonCovered
import SixImpossible
import EightPrime
import Case4Q2K5Witness
import Case4Q3K5Witness
import Case4Q4K5Witness
import Case6Q2K7Witness
import Case6Q3K7Witness
import Case6Q4K7Compact
import Case6Q5K7Witness
import Case8Q8K9Compact
import Case10Q2K11Compact
import Case10Q3K11Compact
import Case10Q4K11Compact
import Case10Q5K11Compact
import Case12Q2K13Compact
import Case12Q3K13Compact
import Case16Q2K17Compact
import Case18Q2K19Compact
import Case22Q2K23Compact
open ProjectiveTiling
namespace CircuitCertificate
variable {F K:Type*} [Field F] [Field K] [Algebra K F] [Fintype F] [Fintype K]
theorem hamilton_all_iff {p r:ℕ} [Fact p.Prime]
    [Module (ZMod p) K] [Module (ZMod p) F] [IsScalarTower (ZMod p) K K] [IsScalarTower (ZMod p) K F]
    (hn:Module.finrank K F=r+2) : hasProjectiveCircuitPartition K F (r+3) ↔
      (r+3)∣((Fintype.card F-1)/(Fintype.card K-1)) := by
  constructor
  · intro h; rw [←point_card (K:=K) (F:=F)]; exact (partition_necessary h).1
  · intro hd
    by_cases he:(Module.finrank K F,Fintype.card K)∈HamiltonScreen.exceptions
    · simp only [HamiltonScreen.exceptions,List.mem_cons,Prod.mk.injEq,List.not_mem_nil,or_false] at he
      rcases he with ⟨hnq,hq⟩|⟨hnq,hq⟩|⟨hnq,hq⟩|⟨hnq,hq⟩|⟨hnq,hq⟩|⟨hnq,hq⟩|⟨hnq,hq⟩|⟨hnq,hq⟩|⟨hnq,hq⟩|⟨hnq,hq⟩|⟨hnq,hq⟩|⟨hnq,hq⟩|⟨hnq,hq⟩|⟨hnq,hq⟩|⟨hnq,hq⟩|⟨hnq,hq⟩|⟨hnq,hq⟩|⟨hnq,hq⟩
      · have hp:p=2 := (small_prime_of_card (K:=K) (by simp [hq])).1 hq
        subst p
        have hr:r=2:=by omega
        subst r
        have hF:Fintype.card F=16 := by rw [Module.card_eq_pow_finrank (K:=K),hq,hnq]; decide
        exact Case4Q2K5.case_partition hq hF
      · have hp:p=3 := (small_prime_of_card (K:=K) (by simp [hq])).2.1 hq
        subst p
        have hr:r=2:=by omega
        subst r
        have hF:Fintype.card F=81 := by rw [Module.card_eq_pow_finrank (K:=K),hq,hnq]; decide
        exact Case4Q3K5.case_partition hq hF
      · have hp:p=2 := (small_prime_of_card (K:=K) (by simp [hq])).2.2.1 hq
        subst p
        have hr:r=2:=by omega
        subst r
        have hF:Fintype.card F=256 := by rw [Module.card_eq_pow_finrank (K:=K),hq,hnq]; decide
        exact Case4Q4K5.case_partition hq hF
      · have hp:p=2 := (small_prime_of_card (K:=K) (by simp [hq])).1 hq
        subst p
        have hr:r=4:=by omega
        subst r
        have hF:Fintype.card F=64 := by rw [Module.card_eq_pow_finrank (K:=K),hq,hnq]; decide
        exact Case6Q2K7.case_partition hq hF
      · have hp:p=3 := (small_prime_of_card (K:=K) (by simp [hq])).2.1 hq
        subst p
        have hr:r=4:=by omega
        subst r
        have hF:Fintype.card F=729 := by rw [Module.card_eq_pow_finrank (K:=K),hq,hnq]; decide
        exact Case6Q3K7.case_partition hq hF
      · have hp:p=2 := (small_prime_of_card (K:=K) (by simp [hq])).2.2.1 hq
        subst p
        have hr:r=4:=by omega
        subst r
        have hF:Fintype.card F=4096 := by rw [Module.card_eq_pow_finrank (K:=K),hq,hnq]; decide
        exact Case6Q4K7.case_partition hq hF
      · have hp:p=5 := (small_prime_of_card (K:=K) (by simp [hq])).2.2.2 hq
        subst p
        have hr:r=4:=by omega
        subst r
        have hF:Fintype.card F=15625 := by rw [Module.card_eq_pow_finrank (K:=K),hq,hnq]; decide
        exact Case6Q5K7.case_partition hq hF
      · exact False.elim ((card_ne_six (p:=p) (K:=K)) hq)
      · have hp:p=2 := (prime_of_card_eight hq)
        subst p
        have hr:r=6:=by omega
        subst r
        have hF:Fintype.card F=16777216 := by rw [Module.card_eq_pow_finrank (K:=K),hq,hnq]; decide
        exact Case8Q8K9.case_partition hq hF
      · have hp:p=2 := (small_prime_of_card (K:=K) (by simp [hq])).1 hq
        subst p
        have hr:r=8:=by omega
        subst r
        have hF:Fintype.card F=1024 := by rw [Module.card_eq_pow_finrank (K:=K),hq,hnq]; decide
        exact Case10Q2K11.case_partition hq hF
      · have hp:p=3 := (small_prime_of_card (K:=K) (by simp [hq])).2.1 hq
        subst p
        have hr:r=8:=by omega
        subst r
        have hF:Fintype.card F=59049 := by rw [Module.card_eq_pow_finrank (K:=K),hq,hnq]; decide
        exact Case10Q3K11.case_partition hq hF
      · have hp:p=2 := (small_prime_of_card (K:=K) (by simp [hq])).2.2.1 hq
        subst p
        have hr:r=8:=by omega
        subst r
        have hF:Fintype.card F=1048576 := by rw [Module.card_eq_pow_finrank (K:=K),hq,hnq]; decide
        exact Case10Q4K11.case_partition hq hF
      · have hp:p=5 := (small_prime_of_card (K:=K) (by simp [hq])).2.2.2 hq
        subst p
        have hr:r=8:=by omega
        subst r
        have hF:Fintype.card F=9765625 := by rw [Module.card_eq_pow_finrank (K:=K),hq,hnq]; decide
        exact Case10Q5K11.case_partition hq hF
      · have hp:p=2 := (small_prime_of_card (K:=K) (by simp [hq])).1 hq
        subst p
        have hr:r=10:=by omega
        subst r
        have hF:Fintype.card F=4096 := by rw [Module.card_eq_pow_finrank (K:=K),hq,hnq]; decide
        exact Case12Q2K13.case_partition hq hF
      · have hp:p=3 := (small_prime_of_card (K:=K) (by simp [hq])).2.1 hq
        subst p
        have hr:r=10:=by omega
        subst r
        have hF:Fintype.card F=531441 := by rw [Module.card_eq_pow_finrank (K:=K),hq,hnq]; decide
        exact Case12Q3K13.case_partition hq hF
      · have hp:p=2 := (small_prime_of_card (K:=K) (by simp [hq])).1 hq
        subst p
        have hr:r=14:=by omega
        subst r
        have hF:Fintype.card F=65536 := by rw [Module.card_eq_pow_finrank (K:=K),hq,hnq]; decide
        exact Case16Q2K17.case_partition hq hF
      · have hp:p=2 := (small_prime_of_card (K:=K) (by simp [hq])).1 hq
        subst p
        have hr:r=16:=by omega
        subst r
        have hF:Fintype.card F=262144 := by rw [Module.card_eq_pow_finrank (K:=K),hq,hnq]; decide
        exact Case18Q2K19.case_partition hq hF
      · have hp:p=2 := (small_prime_of_card (K:=K) (by simp [hq])).1 hq
        subst p
        have hr:r=20:=by omega
        subst r
        have hF:Fintype.card F=4194304 := by rw [Module.card_eq_pow_finrank (K:=K),hq,hnq]; decide
        exact Case22Q2K23.case_partition hq hF
    · exact (HamiltonScreen.hamilton_outside_exceptions_iff (p:=p) hn he).mpr hd
#print axioms hamilton_all_iff
theorem projective_all_iff {p r:ℕ} [Fact p.Prime]
    [Module (ZMod p) K] [Module (ZMod p) F] [IsScalarTower (ZMod p) K K] [IsScalarTower (ZMod p) K F] :
    hasProjectiveCircuitPartition K F (r+3) ↔
      (r+3)∣((Fintype.card F-1)/(Fintype.card K-1)) ∧ r+2≤Module.finrank K F := by
  constructor
  · intro h; rw [←point_card (K:=K) (F:=F)]; exact partition_necessary h
  · rintro ⟨hd,hr⟩
    by_cases hkn:r+3≤Module.finrank K F
    · exact (nonHamilton_all_iff (p:=p) hkn).mpr hd
    · have hn:Module.finrank K F=r+2:=by omega
      exact (hamilton_all_iff (p:=p) hn).mpr hd
#print axioms projective_all_iff
end CircuitCertificate
