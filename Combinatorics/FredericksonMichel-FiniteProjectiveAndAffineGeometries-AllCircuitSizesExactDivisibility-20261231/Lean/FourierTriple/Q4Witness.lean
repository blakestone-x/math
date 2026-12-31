import LabelCert
open Polynomial ProjectiveTiling
open scoped BigOperators
noncomputable section
namespace CircuitCertificate
variable {K F:Type*} [Field K] [Field F] [Algebra K F] [Fintype K] [Fintype F]
variable [Module (ZMod 2) K] [Module (ZMod 2) F]
variable [IsScalarTower (ZMod 2) K K] [IsScalarTower (ZMod 2) K F]
local instance : Fact (Nat.Prime 2) := ⟨by decide⟩
theorem q4_witness_partition (P:(ZMod 2)[X]) (hP:Irreducible P)
    (hK:Fintype.card K=4) (hcard:Fintype.card F=2^P.natDegree)
    (m:ℕ) (hm:0<m) (hmd:m*3=Fintype.card F-1) (hms:(Fintype.card K-1)∣m)
    (b:Fin 2→AdjoinRoot P) (hb0:∀ i,b i≠0)
    (hratio:(b 0)^4*b 1≠b 0*(b 1)^4)
    (z:AdjoinRoot P) (hz:z=-(∑ i,b i)) (hz0:z≠0)
    (hlabels:Function.Injective (fun i:Fin 3=>(@Fin.cons 2 (fun _=>AdjoinRoot P) z b i)^m)) :
    hasProjectiveCircuitPartition K F 3 := by
  classical
  letI := primeAlgebraK (p:=2) K
  letI := primeAlgebraF (p:=2) K F
  letI : Fact (Irreducible P) := ⟨hP⟩
  obtain ⟨e⟩ := exists_adjoinRoot_equiv (K:=K) (F:=F) P hP hcard
  have hratioF : (e (b 0))^4 * e (b 1)≠e (b 0)*(e (b 1))^4 := by
    intro h
    apply hratio
    apply e.injective
    simpa only [map_mul,map_pow] using h
  have hpow : ∀ a:K, (algebraMap K F a)^4=algebraMap K F a := by
    intro a
    rw [←map_pow,←hK,FiniteField.pow_card]
  have hlinK : LinearIndependent K (fun i=>e (b i)) := by
    rw [Fintype.linearIndependent_iff]
    intro a ha i
    have hsum : (algebraMap K F (a 0))*e (b 0)+(algebraMap K F (a 1))*e (b 1)=0 := by
      simpa [Fin.sum_univ_succ,Algebra.smul_def] using ha
    have ha0:a 0=0 := by
      by_contra hn
      have hA : algebraMap K F (a 0)≠0 := by simpa using (algebraMap K F).injective.ne hn
      have heq : algebraMap K F (a 0)*e (b 0)=-(algebraMap K F (a 1)*e (b 1)) := eq_neg_of_add_eq_zero_left hsum
      have hneg : -(1:F)=1 := by
        have hh := congrArg (algebraMap (ZMod 2) F) (show (1:ZMod 2)+1=0 by decide)
        have h2 : (1:F)+1=0 := by simpa only [map_add,map_one,map_zero] using hh
        exact eq_neg_of_add_eq_zero_left h2 |>.symm
      rw [show -(algebraMap K F (a 1)*e (b 1))=algebraMap K F (a 1)*e (b 1) by
        rw [←neg_one_mul, hneg,one_mul]] at heq
      have hp := congrArg (fun x:F=>x^4) heq
      simp only [mul_pow,hpow] at hp
      apply hratioF
      apply mul_left_cancel₀ hA
      calc
        _ = (algebraMap K F (a 0)*(e (b 0))^4)*e (b 1) := by ring
        _ = (algebraMap K F (a 1)*(e (b 1))^4)*e (b 1) := by rw [hp]
        _ = (e (b 1))^4*(algebraMap K F (a 1)*e (b 1)) := by ring
        _ = _ := by rw [←heq]; ring
    have ha1:a 1=0 := by
      rw [ha0,map_zero,zero_mul,zero_add,mul_eq_zero] at hsum
      rcases hsum with h|h
      · exact (algebraMap K F).injective (h.trans (map_zero (algebraMap K F)).symm)
      · exact False.elim ((map_ne_zero e).mpr (hb0 1) h)
    fin_cases i
    · exact ha0
    · exact ha1
  let d : Fin 3→Fˣ := Fin.cons (Units.mk0 (e z) ((map_ne_zero e).mpr hz0))
    (fun i=>Units.mk0 (e (b i)) ((map_ne_zero e).mpr (hb0 i)))
  have hde : ∀ i:Fin 3,(d i:F)=e (Fin.cons (α:=fun _=>AdjoinRoot P) z b i) := by
    intro i; refine Fin.cases rfl (fun j=>rfl) i
  have hinj:Function.Injective (fun i=>(d i:F)^m) := by
    intro i j h
    apply hlabels
    apply e.injective
    simpa only [map_pow,hde] using h
  apply partition_of_power_labels 3 m hm hmd hms d hinj
  intro a
  have hsum : e z=-(∑ i,e (b i)) := by rw [hz,map_neg,map_sum]
  have hsplit : (∑ i:Fin 3,a i • (d i:F)) = a 0 • e z+(∑ i:Fin 2,a i.succ • e (b i)) := by
    rw [Fin.sum_univ_succ]
    rfl
  rw [hsplit,hsum,smul_neg,Finset.smul_sum,add_comm,←sub_eq_add_neg,←Finset.sum_sub_distrib]
  simp_rw [←sub_smul]
  rw [Fintype.linearIndependent_iff] at hlinK
  constructor
  · intro hzero i l
    have H : ∀ i:Fin 3,a i=a 0 := by
      intro i
      refine Fin.cases rfl (fun j=> ?_) i
      exact sub_eq_zero.mp (hlinK _ hzero j)
    exact (H i).trans (H l).symm
  · intro h
    have hh : ∀ i:Fin 2,a i.succ=a 0 := fun i=>h i.succ 0
    simp [hh]
#print axioms q4_witness_partition
end CircuitCertificate
