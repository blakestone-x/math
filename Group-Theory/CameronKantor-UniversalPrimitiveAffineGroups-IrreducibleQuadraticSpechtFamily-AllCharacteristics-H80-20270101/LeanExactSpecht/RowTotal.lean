import Constraints
namespace H80
open Classical BigOperators
noncomputable section
variable {F : Type*} [Field F]
theorem rowSum_coeff {n:ℕ} (z:M F n) (i:Fin n) :
    rowSum z i=∑ j,coeff z i j := by
  unfold rowSum
  rw [pairForm_apply]
  simp only [star,ite_mul,one_mul,zero_mul]
  rw [← Finset.sum_filter]
  have H: ∑ j∈Finset.univ.erase i,coeff z i j = ∑ j,coeff z i j := by
    have H:=Finset.sum_erase_add Finset.univ (coeff z i) (Finset.mem_univ i)
    rw [show coeff z i i=0 by simp [coeff],add_zero] at H
    exact H
  rw [← H]
  symm
  apply Finset.sum_bij (fun j hj=>edge i j (Finset.ne_of_mem_erase hj).symm)
  · intro j hj
    simp [edge,Sym2.mem_iff]
  · intro j hj k hk h
    have he:= (edge_eq i j i k _ _).mp h
    rcases he with ⟨_,hh⟩|⟨h1,h2⟩
    · exact hh
    · exact False.elim ((Finset.ne_of_mem_erase hj) h2)
  · intro e he
    obtain ⟨i',j',h,rfl⟩:=edge_rep e
    simp [edge,Sym2.mem_iff] at he
    rcases he with rfl|rfl
    · exact ⟨j',Finset.mem_erase.mpr ⟨h.symm,Finset.mem_univ _⟩,rfl⟩
    · exact ⟨i',Finset.mem_erase.mpr ⟨h,Finset.mem_univ _⟩,edge_symm _ _ _⟩
  · intro j hj
    exact coeff_ne z i j (Finset.ne_of_mem_erase hj).symm

theorem row_affine {n:ℕ} (hn:2≤n) (u:Fin n→F) (eta:F) (i:Fin n) :
    rowSum (affinePair u eta) i=((n:F)-2)*u i+(∑ j,u j)+((n:F)-1)*eta := by
  rw [rowSum_coeff]
  have H:=Finset.sum_erase_add Finset.univ (coeff (affinePair u eta) i) (Finset.mem_univ i)
  have hzero:coeff (affinePair u eta) i i=0 := by simp [coeff]
  rw [hzero,add_zero] at H
  rw [← H]
  have hs : ∑ j∈Finset.univ.erase i,coeff (affinePair u eta) i j =
      ∑ j∈Finset.univ.erase i,(u i+u j+eta) := by
    apply Finset.sum_congr rfl
    intro j hj
    exact affinePair_coeff _ _ (Finset.ne_of_mem_erase hj).symm
  rw [hs,Finset.sum_add_distrib,Finset.sum_add_distrib,Finset.sum_const,Finset.sum_const,
    Finset.card_erase_of_mem (Finset.mem_univ i),Finset.card_univ,Fintype.card_fin,nsmul_eq_mul,nsmul_eq_mul]
  have hu := Finset.sum_erase_add Finset.univ u (Finset.mem_univ i)
  have hc : ((n-1:ℕ):F)=(n:F)-1 := by rw [Nat.cast_sub (by omega)]; norm_num
  rw [hc]
  linear_combination hu

theorem total_affine {n:ℕ} (hn:2≤n) (u:Fin n→F) (eta:F) :
    totalSum (affinePair u eta)=((n:F)-1)*(∑ j,u j)+(n.choose 2:F)*eta := by
  have hstar : ∀ i:Fin n, pairForm F n ones (star i) = (n:F)-1 := by
    intro i
    rw [pairForm_symm]
    change rowSum (ones:M F n) i=_
    have H:(ones:M F n)=affinePair (fun _=>0) 1 := by
      ext e
      obtain ⟨a,b,hab,rfl⟩:=edge_rep e
      rw [affinePair_edge]
      simp [ones]
    rw [H,row_affine hn]
    simp
  have hcount : Fintype.card (Edge n)=n.choose 2 := by
    unfold Edge
    have h:=Sym2.card_subtype_not_diag (α:=Fin n)
    rw [Fintype.card_fin] at h
    convert h using 1
  unfold totalSum
  rw [affinePair_sum_stars]
  simp only [map_add,map_sum,map_smul,smul_eq_mul,hstar,pairForm_apply,ones,mul_one,Finset.sum_const,
    Finset.card_univ,hcount,nsmul_eq_mul]
  rw [← Finset.sum_mul]
  ring
end
end H80

#print axioms H80.rowSum_coeff
#print axioms H80.row_affine
#print axioms H80.total_affine
