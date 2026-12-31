import ArithmeticGlue
import FastScreen
open ProjectiveTiling JacobiProjective
namespace ProjectiveArithmetic
variable {F K : Type*} [Field F] [Field K] [Algebra K F] [Fintype F] [Fintype K]
theorem nonHamilton_outside_exceptions_iff {p r:ℕ} [Fact p.Prime]
    [Module (ZMod p) K] [Module (ZMod p) F] [IsScalarTower (ZMod p) K K]
    [IsScalarTower (ZMod p) K F]
    (hkn:r+3≤Module.finrank K F)
    (he:(Module.finrank K F,Fintype.card K,r+3)∉exceptions) :
    hasProjectiveCircuitPartition K F (r+3) ↔
      (r+3)∣((Fintype.card F-1)/(Fintype.card K-1)) := by
  constructor
  · intro h
    rw [←point_card (K:=K) (F:=F)]
    exact (partition_necessary h).1
  · intro hd
    by_cases hn:28≤Module.finrank K F
    · exact (dimension28_projective_iff (p:=p) hn).mpr ⟨hd,by omega⟩
    by_cases hq:2*Module.finrank K F≤Fintype.card K
    · exact partition_large_q (p:=p) hkn hq hd
    let n := Module.finrank K F
    let q := Fintype.card K
    let k := r+3
    have hn0 : 3≤n := by omega
    have hk0 : 3≤k := by omega
    have hq0 : 2≤q := Fintype.one_lt_card
    have hn28 : n<28 := by omega
    have hq54 : q<54 := by omega
    have hk28 : k<28 := by omega
    have hs := screen ⟨n,hn28⟩ ⟨q,hq54⟩ ⟨k,hk28⟩
    have hc : Fintype.card F=q^n := Module.card_eq_pow_finrank (K:=K)
    change k ∣ ((Fintype.card F-1)/(q-1)) at hd
    rw [hc] at hd
    have h : analyticCover q n k=true := by
      by_contra! hh
      have hfalse : analyticCover q n k=false := Bool.eq_false_of_not_eq_true hh
      have ht : needsCertificate q n k=true := by
        simp [needsCertificate,hn0,hk0,show k≤n by omega,hq0,show q<2*n by omega,Q,hd,hfalse]
      exact he (hs.mp ht)
    exact partition_of_analyticCover (p:=p) h (by rw [hc]; exact hd) (by omega)
#print axioms nonHamilton_outside_exceptions_iff
end ProjectiveArithmetic
