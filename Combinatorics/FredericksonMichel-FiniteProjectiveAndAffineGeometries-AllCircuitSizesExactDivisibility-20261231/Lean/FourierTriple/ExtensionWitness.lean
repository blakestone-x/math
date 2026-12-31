import PrimeWitness
open Polynomial ProjectiveTiling
open scoped BigOperators
noncomputable section
namespace CircuitCertificate
variable {p:ℕ} [Fact p.Prime]
variable {K F:Type*} [Field K] [Field F] [Algebra K F] [Fintype K] [Fintype F]
variable [Module (ZMod p) K] [Module (ZMod p) F]
variable [IsScalarTower (ZMod p) K K] [IsScalarTower (ZMod p) K F]

omit [Fintype F] [Module (ZMod p) K] [Module (ZMod p) F] [IsScalarTower (ZMod p) K K] [IsScalarTower (ZMod p) K F] in
theorem exists_base_of_fixed (x:F) (hx:x^(Fintype.card K)=x) :
    ∃ b:K,algebraMap K F b=x := by
  classical
  let q:=Fintype.card K
  let P : F[X] := X^q-X
  have hp0:P≠0 := FiniteField.X_pow_card_sub_X_ne_zero F Fintype.one_lt_card
  let T : Finset F := Finset.univ.map ⟨algebraMap K F,(algebraMap K F).injective⟩
  let R := P.roots.toFinset
  have hsub:T⊆R := by
    intro y hy
    obtain ⟨b,_,rfl⟩ := Finset.mem_map.mp hy
    apply Multiset.mem_toFinset.mpr
    apply (mem_roots hp0).mpr
    change eval (algebraMap K F b) (X^q-X)=0
    simp [←map_pow,show q=Fintype.card K from rfl,FiniteField.pow_card]
  have hT:T.card=q := by simp [T,q]
  have hR:R.card≤q := by
    have h1 := P.card_roots hp0
    have hpdeg : P.natDegree=q := FiniteField.X_pow_card_sub_X_natDegree_eq F Fintype.one_lt_card
    rw [degree_eq_natDegree hp0,hpdeg] at h1
    exact (Multiset.toFinset_card_le _).trans (by exact_mod_cast h1)
  have heq : T=R := Finset.eq_of_subset_of_card_le hsub (hR.trans_eq hT.symm)
  have hxR:x∈R := by
    apply Multiset.mem_toFinset.mpr
    apply (mem_roots hp0).mpr
    change eval x (X^q-X)=0
    simp [hx,q]
  obtain ⟨b,_,hb⟩ := Finset.mem_map.mp (heq.symm ▸ hxR)
  exact ⟨b,hb⟩
#print axioms exists_base_of_fixed

theorem extension_witness_partition (P:(ZMod p)[X]) (hP:Irreducible P)
    (s:ℕ) (hs:0<s) (hK:Fintype.card K=p^s) (hcard:Fintype.card F=p^P.natDegree)
    (r m:ℕ) (hm:0<m) (hmd:m*(r+3)=Fintype.card F-1) (hms:(Fintype.card K-1)∣m)
    (b:Fin (r+2)→AdjoinRoot P) (hb0:∀ i,b i≠0)
    (β:AdjoinRoot P) (hβ:β^(Fintype.card K)=β)
    (hprod:LinearIndependent (ZMod p) (fun ij:Fin (r+2)×Fin s=>b ij.1*β^(ij.2:ℕ)))
    (z:AdjoinRoot P) (hz:z=-(∑ i,b i)) (hz0:z≠0)
    (hlabels:Function.Injective (fun i:Fin (r+3)=>(@Fin.cons (r+2) (fun _=>AdjoinRoot P) z b i)^m)) :
    hasProjectiveCircuitPartition K F (r+3) := by
  classical
  letI := primeAlgebraK (p:=p) K
  letI := primeAlgebraF (p:=p) K F
  letI : Fact (Irreducible P) := ⟨hP⟩
  obtain ⟨e⟩ := exists_adjoinRoot_equiv (K:=K) (F:=F) P hP hcard
  have hβF : (e β)^(Fintype.card K)=e β := by rw [←map_pow,hβ]
  obtain ⟨γ,hγ⟩ := exists_base_of_fixed (K:=K) (e β) hβF
  have hscalar : ∀ c:ZMod p,∀ x:F,c•x=algebraMap K F (c • (1:K))*x := by
    intro c x
    rw [←Algebra.smul_def,smul_assoc,one_smul]
  have hmap : ∀ c:ZMod p,∀ x:K,algebraMap K F (c•x)=c•algebraMap K F x := by
    intro c x
    rw [←one_mul x,←smul_mul_assoc,map_mul,hscalar,one_mul]
  have hprodF : LinearIndependent (ZMod p) (fun ij:Fin (r+2)×Fin s=>e (b ij.1)*(e β)^(ij.2:ℕ)) := by
    convert hprod.map' e.toLinearEquiv.toLinearMap e.toLinearEquiv.ker using 1
    ext ij
    change e (b ij.1)*(e β)^(ij.2:ℕ)=e (b ij.1*β^(ij.2:ℕ))
    rw [map_mul,map_pow]
  have hbK : LinearIndependent (ZMod p) (fun j:Fin s=>γ^(j:ℕ)) := by
    rw [Fintype.linearIndependent_iff]
    intro a ha j
    have hF := congrArg (algebraMap K F) ha
    simp only [map_sum,map_zero,hmap,map_pow,hγ] at hF
    have hsF : ∑ j,a j • (e (b 0)*(e β)^(j:ℕ))=0 := by
      simp_rw [mul_comm (e (b 0)),←smul_mul_assoc,←Finset.sum_mul,hF,zero_mul]
    have hli := hprodF.comp (fun j:Fin s => ((0:Fin (r+2)),j)) (fun i j h=>congrArg Prod.snd h)
    exact Fintype.linearIndependent_iff.mp hli a hsF j
  have hdim : Module.finrank (ZMod p) K=s := by
    have h := Module.card_eq_pow_finrank (K:=ZMod p) (V:=K)
    rw [ZMod.card p,hK] at h
    exact (Nat.pow_right_injective (Fact.out : p.Prime).one_lt h).symm
  letI : Nonempty (Fin s) := ⟨⟨0,hs⟩⟩
  let C : Module.Basis (Fin s) (ZMod p) K := Module.Basis.mk hbK
    (hbK.span_eq_top_of_card_eq_finrank (by simp [hdim])).ge
  have hC : ∀ i,C i=γ^(i:ℕ) := fun i=>Module.Basis.mk_apply _ _ i
  have hlinK : LinearIndependent K (fun i=>e (b i)) := by
    rw [Fintype.linearIndependent_iff]
    intro a ha i
    let coeff : Fin (r+2)→Fin s→ZMod p := fun i j=>C.repr (a i) j
    have hsumK : ∀ i,(∑ j,coeff i j • γ^(j:ℕ))=a i := by
      intro i
      simpa only [hC,coeff] using C.sum_repr (a i)
    have hsumF : ∑ ij:Fin (r+2)×Fin s,coeff ij.1 ij.2 • (e (b ij.1)*(e β)^(ij.2:ℕ))=0 := by
      rw [Fintype.sum_prod_type]
      simp_rw [mul_comm (e (b _)),←smul_mul_assoc,←Finset.sum_mul]
      have hsum : ∀ i,(∑ j,coeff i j • (e β)^(j:ℕ)) * e (b i)=a i • e (b i) := by
        intro i
        rw [Algebra.smul_def, ←hsumK i, map_sum]
        simp only [hmap,map_pow,hγ]
      simpa only [hsum] using ha
    have hzero : ∀ j,coeff i j=0 := fun j=>Fintype.linearIndependent_iff.mp hprodF _ hsumF (i,j)
    rw [←hsumK i]
    simp [hzero]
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
#print axioms extension_witness_partition
end CircuitCertificate
