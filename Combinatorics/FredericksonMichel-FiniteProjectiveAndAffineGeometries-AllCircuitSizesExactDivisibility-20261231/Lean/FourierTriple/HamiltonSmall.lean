import SharpPartition
open ProjectiveTiling ProjectiveGlue JacobiProjective
open scoped BigOperators
noncomputable section
namespace HamiltonSmall
variable {K F:Type*} [Field K] [Field F] [Algebra K F] [Fintype K] [Fintype F]
omit [Fintype K] in theorem dim2_partition (hn:Module.finrank K F=2)
    (hd:3∣Nat.card (ProjectivePoint K F)) :
    hasProjectiveCircuitPartition K F 3 := by
  classical
  obtain ⟨χ,c,hpow,hex,htriv,hbij⟩ := quotient_character (scalarSubgroup K F) 3 (by decide) hd
  have hpoints : Function.Injective (point (K:=K) ∘ c) := by
    intro i j h
    apply hbij.1
    change point (K:=K) (c i)=point (K:=K) (c j) at h
    obtain ⟨a,ha⟩ := (point_eq_iff (K:=K) (c i) (c j)).mp h
    apply Subtype.ext
    apply Units.ext
    change χ (c i:F)=χ (c j:F)
    have htr : Units.map (algebraMap K F).toMonoidHom a ∈ (MulChar.equivToUnitHom χ).ker := htriv ⟨a,rfl⟩
    have hh : χ (algebraMap K F (a:K))=1 := congrArg Units.val htr
    rw [ha,Algebra.smul_def,map_mul,hh,one_mul]
  let b : Fin 2→F := ![(c 1:F),(c 2:F)]
  have hlin:LinearIndependent K b := by
    rw [LinearIndependent.pair_iff]
    intro s t h
    by_cases hs:s=0
    · constructor
      · exact hs
      · simp [hs] at h
        exact h
    · have ht : t≠0 := by
        intro ht
        simp [ht] at h
        exact hs h
      have he : (c 1:F) = (-t/s) • (c 2:F) := by
        have hh := eq_neg_of_add_eq_zero_left h
        calc
          _ = s⁻¹ • (s • (c 1:F)) := by rw [smul_smul,inv_mul_cancel₀ hs,one_smul]
          _ = _ := by rw [hh,←neg_smul,smul_smul]; congr 1; ring
      have hp := hpoints ((point_eq_iff (K:=K) (c 1) (c 2)).mpr ⟨Units.mk0 (-t/s) (div_ne_zero (neg_ne_zero.mpr ht) hs),he⟩)
      exact False.elim ((by decide : (1:Fin 3)≠2) hp)
  let B : Module.Basis (Fin 2) K F := Module.Basis.mk hlin (hlin.span_eq_top_of_card_eq_finrank (by simp [hn])).ge
  have hB:∀ i,B i=b i := fun i=>Module.Basis.mk_apply _ _ i
  let a : Fin 2→K := fun i=>B.repr (c 0:F) i
  have hsum : a 0 • b 0 + a 1 • b 1 = (c 0:F) := by
    simpa [Fin.sum_univ_succ,hB,a] using B.sum_repr (c 0:F)
  have ha0 : a 0≠0 := by
    intro h
    have he : (c 0:F) = a 1 • (c 2:F) := by simpa [h,b] using hsum.symm
    have ha1 : a 1≠0 := by intro hz; simp [hz] at he
    have hp := hpoints ((point_eq_iff (K:=K) (c 0) (c 2)).mpr ⟨Units.mk0 (a 1) ha1,he⟩)
    exact (by decide : (0:Fin 3)≠2) hp
  have ha1 : a 1≠0 := by
    intro h
    have he : (c 0:F) = a 0 • (c 1:F) := by simpa [h,b] using hsum.symm
    have hp := hpoints ((point_eq_iff (K:=K) (c 0) (c 1)).mpr ⟨Units.mk0 (a 0) ha0,he⟩)
    exact (by decide : (0:Fin 3)≠1) hp
  have ha : ∀ i,a i≠0 := by intro i; fin_cases i; exact ha0; exact ha1
  let u : Fin 2→Kˣ := fun i=>Units.mk0 (-a i) (neg_ne_zero.mpr (ha i))
  let v : Fin 2→F := fun i=>-a i • b i
  have hv:LinearIndependent K v := hlin.units_smul u
  have hbd : (c 0:F)=-(∑ i:Fin 2,v i) := by
    simpa [v,Fin.sum_univ_succ,neg_smul] using hsum.symm
  let d : Fin 3→Fˣ := Fin.cons (c 0) (fun i=>Units.mk0 (v i) (hv.ne_zero i))
  have hdval : ∀ i,χ (d i:F)=χ (c i:F) := by
    intro i; refine Fin.cases rfl (fun j=>?_) i
    have htr : Units.map (algebraMap K F).toMonoidHom (u j) ∈ (MulChar.equivToUnitHom χ).ker := htriv ⟨u j,rfl⟩
    have hχ : χ (algebraMap K F (-a j))=1 := congrArg Units.val htr
    change χ (v j)=χ (c j.succ:F)
    rw [show v j=algebraMap K F (-a j)*b j by simp [v,Algebra.smul_def],map_mul,hχ,one_mul]
    fin_cases j <;> rfl
  apply partition_of_character_circuit 3 χ c d htriv hbij hdval
  intro a'
  have hsplit : (∑ i:Fin 3,a' i • (d i:F)) = a' 0 • (c 0:F)+(∑ i:Fin 2,a' i.succ • v i) := by
    rw [Fin.sum_univ_succ]; rfl
  rw [hsplit,hbd,smul_neg,Finset.smul_sum,add_comm,←sub_eq_add_neg,←Finset.sum_sub_distrib]
  simp_rw [←sub_smul]
  rw [Fintype.linearIndependent_iff] at hv
  constructor
  · intro hzero i l
    have H : ∀ i:Fin 3,a' i=a' 0 := by
      intro i; refine Fin.cases rfl (fun j=> ?_) i
      exact sub_eq_zero.mp (hv _ hzero j)
    exact (H i).trans (H l).symm
  · intro h
    have hh : ∀ i:Fin 2,a' i.succ=a' 0 := fun i=>h i.succ 0
    simp [hh]
#print axioms dim2_partition

theorem dim3_no_divisibility (hn:Module.finrank K F=3) :
    ¬4∣((Fintype.card F-1)/(Fintype.card K-1)) := by
  let q := Fintype.card K
  have hq:2≤q := Fintype.one_lt_card
  have hcard:Fintype.card F=q^3 := by rw [Module.card_eq_pow_finrank (K:=K),hn]
  have he : q^3-1=(q-1)*(q^2+q+1) := by
    have h := Nat.sub_add_cancel (show 1≤q by omega)
    have hmul := congrArg (fun x:ℕ=>x*(q^2+q+1)) h
    have hq3 : 1≤q^3 := Nat.succ_le_of_lt (by positivity)
    have hsub := Nat.sub_add_cancel hq3
    nlinarith
  rw [hcard,he,mul_comm,Nat.mul_div_cancel _ (by omega : 0<q-1)]
  have hodd : (q^2+q+1)%2=1 := by
    rw [pow_two,Nat.add_mod (q*q+q) 1, Nat.add_mod (q*q) q, Nat.mul_mod q q]
    rcases Nat.mod_two_eq_zero_or_one q with h|h <;> simp [h]
  intro h
  have hdvd : 2∣q^2+q+1 := dvd_trans (by decide) h
  omega
#print axioms dim3_no_divisibility
end HamiltonSmall
