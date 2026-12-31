import HamiltonConvert
import HamiltonSmall
open ProjectiveTiling
namespace HamiltonScreen
variable {F K:Type*} [Field F] [Field K] [Algebra K F] [Fintype F] [Fintype K]
theorem hamilton_outside_exceptions_iff {p r:ℕ} [Fact p.Prime]
    [Module (ZMod p) K] [Module (ZMod p) F] [IsScalarTower (ZMod p) K K]
    [IsScalarTower (ZMod p) K F]
    (hn : Module.finrank K F=r+2)
    (he : (Module.finrank K F,Fintype.card K)∉exceptions) :
    hasProjectiveCircuitPartition K F (r+3) ↔
      (r+3)∣((Fintype.card F-1)/(Fintype.card K-1)) := by
  constructor
  · intro h
    rw [←point_card (K:=K) (F:=F)]
    exact (partition_necessary h).1
  · intro hd
    by_cases hr:r=0
    · subst r
      rw [←point_card (K:=K) (F:=F)] at hd
      exact HamiltonSmall.dim2_partition hn hd
    by_cases hr1:r=1
    · subst r
      exact False.elim (HamiltonSmall.dim3_no_divisibility hn hd)
    have hr2:2≤r := by omega
    by_cases hn28:28≤Module.finrank K F
    · exact (dimension28_projective_iff (p:=p) hn28).mpr ⟨hd,by omega⟩
    by_cases hq:2*Module.finrank K F≤Fintype.card K
    · exact (HamiltonLarge.hamilton_large_q_iff (p:=p) hn hr2 hq).mpr hd
    let n:=r+2
    let q:=Fintype.card K
    have hn4:4≤n := by omega
    have hq2:2≤q := Fintype.one_lt_card
    have hnlt:n<28 := by omega
    have hq54:q<54 := by omega
    have hqsmall:q<2*n := by omega
    have hF : Fintype.card F=q^n := by
      change Fintype.card F=Fintype.card K^(r+2)
      rw [←hn]
      exact Module.card_eq_pow_finrank (K:=K)
    have hs := screen ⟨n,hnlt⟩ ⟨q,hq54⟩
    have hc : cover q n=true := by
      by_contra! hh
      have hfalse : cover q n=false := Bool.eq_false_of_not_eq_true hh
      have hdiv : n+1∣((Q q n-1)/(q-1)) := by
        change r+3∣((q^n-1)/(q-1))
        rwa [←hF]
      have ht : needsCertificate q n=true := by
        simp [needsCertificate,hn4,hq2,hqsmall,hdiv,hfalse]
      apply he
      rw [hn]
      exact hs.mp ht
    exact partition_of_cover (p:=p) hn hc hd
#print axioms hamilton_outside_exceptions_iff
end HamiltonScreen
