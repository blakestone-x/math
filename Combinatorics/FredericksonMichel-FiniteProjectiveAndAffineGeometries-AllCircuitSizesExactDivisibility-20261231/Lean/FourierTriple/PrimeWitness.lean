import IndependenceCert
open Polynomial ProjectiveTiling
open scoped BigOperators
noncomputable section
namespace CircuitCertificate
variable {p:ℕ} [Fact p.Prime]
variable {K F:Type*} [Field K] [Field F] [Algebra K F] [Fintype K] [Fintype F]
variable [Module (ZMod p) K] [Module (ZMod p) F]
variable [IsScalarTower (ZMod p) K K] [IsScalarTower (ZMod p) K F]
theorem prime_witness_partition (P:(ZMod p)[X]) (hP:Irreducible P)
    (hK:Fintype.card K=p) (hcard:Fintype.card F=p^P.natDegree)
    (r m:ℕ) (hm:0<m) (hmd:m*(r+3)=Fintype.card F-1) (hms:(Fintype.card K-1)∣m)
    (b:Fin (r+2)→AdjoinRoot P)
    (hlin:LinearIndependent (ZMod p) b)
    (z:AdjoinRoot P) (hz:z=-(∑ i,b i)) (hz0:z≠0)
    (hlabels:Function.Injective (fun i:Fin (r+3)=>(@Fin.cons (r+2) (fun _ => AdjoinRoot P) z b i)^m)) :
    hasProjectiveCircuitPartition K F (r+3) := by
  classical
  letI := primeAlgebraK (p:=p) K
  letI := primeAlgebraF (p:=p) K F
  letI : Fact (Irreducible P) := ⟨hP⟩
  obtain ⟨e⟩ := exists_adjoinRoot_equiv (K:=K) (F:=F) P hP hcard
  letI : Fintype (ZMod p) := inferInstance
  have hsurj:Function.Surjective (algebraMap (ZMod p) K) := by
    apply (Fintype.bijective_iff_injective_and_card _).mpr ?_ |>.surjective
    exact ⟨(algebraMap (ZMod p) K).injective,by rw [ZMod.card p,hK]⟩
  have hlinF : LinearIndependent (ZMod p) (fun i=>e (b i)) := hlin.map' e.toLinearEquiv.toLinearMap e.toLinearEquiv.ker
  have hlinK : LinearIndependent K (fun i=>e (b i)) := by
    rw [Fintype.linearIndependent_iff]
    intro a ha i
    choose a' ha' using fun j=>hsurj (a j)
    have hsmul : ∀ j,(a' j) • e (b j)=a j • e (b j) := by
      intro j
      rw [←ha' j,Algebra.algebraMap_eq_smul_one,smul_assoc,one_smul]
    have hzero : ∑ j,a' j • e (b j)=0 := by simpa only [hsmul] using ha
    have hi := Fintype.linearIndependent_iff.mp hlinF a' hzero i
    rw [←ha' i,hi,map_zero]
  have hb0 : ∀ i,b i≠0 := hlin.ne_zero
  let d : Fin (r+3)→Fˣ := Fin.cons (Units.mk0 (e z) ((map_ne_zero e).mpr hz0))
    (fun i=>Units.mk0 (e (b i)) ((map_ne_zero e).mpr (hb0 i)))
  have hde : ∀ i:Fin (r+3),(d i:F)=e (@Fin.cons (r+2) (fun _ => AdjoinRoot P) z b i) := by
    intro i; refine Fin.cases rfl (fun j=>rfl) i
  have hinj:Function.Injective (fun i=>(d i:F)^m) := by
    intro i j h
    apply hlabels
    apply e.injective
    simpa only [map_pow,hde] using h
  apply partition_of_power_labels (r+3) m hm hmd hms d hinj
  intro a
  have hsum : e z=-(∑ i,e (b i)) := by rw [hz,map_neg,map_sum]
  have hsplit : (∑ i:Fin (r+3),a i • (d i:F)) = a 0 • e z+(∑ i:Fin (r+2),a i.succ • e (b i)) := by
    rw [Fin.sum_univ_succ]
    rfl
  rw [hsplit,hsum,smul_neg,Finset.smul_sum,add_comm,←sub_eq_add_neg,←Finset.sum_sub_distrib]
  simp_rw [←sub_smul]
  rw [Fintype.linearIndependent_iff] at hlinK
  constructor
  · intro hzero i l
    have H : ∀ i:Fin (r+3),a i=a 0 := by
      intro i
      refine Fin.cases rfl (fun j=> ?_) i
      exact sub_eq_zero.mp (hlinK _ hzero j)
    exact (H i).trans (H l).symm
  · intro h
    have hh : ∀ i:Fin (r+2),a i.succ=a 0 := fun i=>h i.succ 0
    simp [hh]
#print axioms prime_witness_partition
end CircuitCertificate
