import SPR.Tail
namespace SPR
open Complex
open scoped BigOperators ComplexConjugate

theorem source_centered_from_zero_barycenter (S : Set V) {n : ℕ} (x : Fin n→V)
    (c : Fin n→ℝ) (hx : ∀ i,x i∈S) (hc : ∑ i,c i=1)
    (hzero : ∑ i,c i • x i=0) : centered S := by
  intro v hv
  have he : ∑ i,c i • (v-x i)=v := by
    calc
      _ = ∑ i,(c i • v-c i • x i) := Finset.sum_congr rfl (fun i _=>smul_sub (c i) v (x i))
      _ = (∑ i,c i) • v-∑ i,c i • x i := by rw [Finset.sum_sub_distrib]; exact congrArg (fun y : V=>y-∑ i,c i • x i) (Finset.sum_smul (f:=c) (s:=Finset.univ) (x:=v)).symm
      _ = v := by rw [hc,hzero]; exact (sub_zero _).trans (one_smul ℝ v)
  rw [←he]
  exact Submodule.sum_mem _ (fun i _=>(Submodule.span ℝ (diffs S)).smul_mem _ (Submodule.subset_span ⟨v,hv,x i,hx i,rfl⟩))

theorem source_two_head_opposite (z : Fin 2→V) (S : Fin 2→Set ℂ)
    (hne : ∀ i,∃ x∈S i,x≠0)
    (hquad : ∀ i,quad (z i)≠0)
    (ho : ∀ i j,i≠j→herm (z i) (z j)=0)
    (hcone : ∀ x : Fin 2→ℂ,(∀ i,x i∈S i)→quad (headSum z x)=0) :
    quad (z 0)*quad (z 1)<0 := by
  classical
  choose x hx hx0 using hne
  have hh := hcone x hx
  rw [quad_headSum _ _ ho,Fin.sum_univ_two] at hh
  have hpos (i : Fin 2) : 0<normSq (x i) :=
    lt_of_le_of_ne (normSq_nonneg _) (Ne.symm (mt normSq_eq_zero.mp (hx0 i)))
  by_cases h : 0<quad (z 0)
  · have h1 : quad (z 1)<0 := by
      by_contra! hn
      have hh0 := mul_pos (hpos 0) h
      have hh1 := mul_nonneg (hpos 1).le hn
      linarith
    exact mul_neg_of_pos_of_neg h h1
  · have h0 : quad (z 0)<0 := lt_of_le_of_ne (le_of_not_gt h) (hquad 0)
    have h1 : 0<quad (z 1) := by
      by_contra! hn
      have hh0 := mul_neg_of_pos_of_neg (hpos 0) h0
      have hh1 := mul_nonpos_of_nonneg_of_nonpos (hpos 1).le hn
      linarith
    exact mul_neg_of_neg_of_pos h0 h1

end SPR

#print axioms SPR.source_centered_from_zero_barycenter
#print axioms SPR.source_two_head_opposite
