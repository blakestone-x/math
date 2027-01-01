import AffineOrthogonal
namespace H80
open Classical BigOperators
noncomputable section
variable {F : Type*} [Field F]
def star {n:ℕ} (i:Fin n) : M F n := fun e=>if i∈e.val then 1 else 0
def ones {n:ℕ} : M F n := fun _=>1
def rowSum {n:ℕ} (z:M F n) (i:Fin n) : F := pairForm F n (star i) z
def totalSum {n:ℕ} (z:M F n) : F := pairForm F n ones z
theorem affinePair_sum_stars {n:ℕ} (u:Fin n→F) (eta:F) :
    affinePair u eta=(∑ i,u i • star i)+eta • ones := by
  ext e
  obtain ⟨a,b,hab,rfl⟩:=edge_rep e
  rw [affinePair_edge]
  simp only [Pi.add_apply,Finset.sum_apply,Pi.smul_apply,smul_eq_mul,ones,mul_one,star,edge,Sym2.mem_iff]
  have h : ∀ i:Fin n,u i*(if i=a∨i=b then (1:F) else 0)=(if i=a then u i else 0)+(if i=b then u i else 0) := by
    intro i
    by_cases ha:i=a <;> by_cases hb:i=b
    · exact False.elim (hab (ha.symm.trans hb))
    · simp [ha,hab]
    · simp [hb,hab.symm]
    · simp [ha,hb]
  simp_rw [h,Finset.sum_add_distrib,Finset.sum_ite_eq',Finset.mem_univ,if_true]
theorem orthogonal_star {n:ℕ} (hn:3≤n) (i:Fin n) : star i∈(pairForm F n).orthogonal (specht F n) := by
  rw [orthogonal_iff_affinePair hn]
  refine ⟨fun j=>if j=i then 1 else 0,0,?_⟩
  ext e
  obtain ⟨a,b,hab,rfl⟩:=edge_rep e
  rw [affinePair_edge]
  simp only [star,edge,Sym2.mem_iff,add_zero]
  by_cases ha:i=a <;> by_cases hb:i=b
  · exact False.elim (hab (ha.symm.trans hb))
  · subst a; simp [hab,hab.symm]
  · subst b; simp [hab,hab.symm]
  · simp [ha,hb,Ne.symm ha,Ne.symm hb]
theorem orthogonal_ones {n:ℕ} (hn:3≤n) : (ones:M F n)∈(pairForm F n).orthogonal (specht F n) := by
  rw [orthogonal_iff_affinePair hn]
  refine ⟨fun _=>0,1,?_⟩
  ext e
  obtain ⟨a,b,hab,rfl⟩:=edge_rep e
  rw [affinePair_edge]
  simp [ones]
theorem specht_constraints {n:ℕ} (hn:3≤n) (z:M F n) :
    z∈specht F n ↔ (∀ i,rowSum z i=0)∧totalSum z=0 := by
  rw [← (pairForm F n).orthogonal_orthogonal (pairForm_nondegenerate F n) (pairForm_refl F n) (specht F n)]
  constructor
  · intro h
    exact ⟨fun i=>h _ (orthogonal_star hn i),h _ (orthogonal_ones hn)⟩
  · intro ⟨hr,ht⟩ w hw
    obtain ⟨u,eta,rfl⟩:=(orthogonal_iff_affinePair hn w).mp hw
    change pairForm F n (affinePair u eta) z=0
    rw [affinePair_sum_stars]
    change ∀ i, pairForm F n (star i) z=0 at hr
    change pairForm F n ones z=0 at ht
    simp [hr,ht] 
end
end H80

#print axioms H80.star
#print axioms H80.ones
#print axioms H80.rowSum
#print axioms H80.totalSum
#print axioms H80.affinePair_sum_stars
#print axioms H80.orthogonal_star
#print axioms H80.orthogonal_ones
#print axioms H80.specht_constraints
