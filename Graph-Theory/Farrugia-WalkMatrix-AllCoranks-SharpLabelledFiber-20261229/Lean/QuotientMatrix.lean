import NoEigen
import Kernel
namespace WalkFiber
open Finset
open scoped BigOperators

abbrev Cell (k:ℕ):=Fin k⊕Fin k

noncomputable def quotient (k:ℕ) (c:ℝ):Mat (Cell k)
  | .inl i,.inl j=>1+(if i=j then c else 0)
  | .inl i,.inr j=>if j.val ≤ i.val then 1 else 0
  | .inr i,.inl j=>if i.val ≤ j.val then 2 else 0
  | .inr _,.inr _=>0

noncomputable def extendFin {k:ℕ} (f:Fin k→ℝ) (i:ℕ):ℝ:=if h:i<k then f ⟨i,h⟩ else 0
theorem extendFin_eval {k:ℕ} (f:Fin k→ℝ) (i:Fin k):extendFin f i.val=f i:=by simp [extendFin,i.isLt]

theorem fin_total {k:ℕ} (f:Fin k→ℝ):∑ i,f i=total k (extendFin f):=by
  unfold total
  rw [←Fin.sum_univ_eq_sum_range]
  simp_rw [extendFin_eval]

theorem prefix_in_range (k i:ℕ) (f:ℕ→ℝ) (hi:i<k):
    (∑ j∈range k,if j ≤ i then f j else 0)=total (i+1) f:=by
  unfold total
  have hs:range (i+1)⊆range k:=by intro j hj; exact mem_range.mpr (by have h:=mem_range.mp hj; omega)
  have hh:(∑ j∈range (i+1),if j ≤ i then f j else 0)=∑ j∈range k,if j ≤ i then f j else 0:=by
    apply sum_subset hs
    intro j hj hn
    rw [if_neg]
    intro h
    exact hn (mem_range.mpr (by omega))
  rw [←hh]
  apply sum_congr rfl
  intro j hj
  rw [if_pos (by have h:=mem_range.mp hj; omega : j ≤ i)]

theorem quotient_pair_row (k:ℕ) (c:ℝ) (z:Cell k→ℝ) (i:Fin k):
    mulVec (quotient k c) z (.inl i)=
      total k (extendFin (fun j=>z (.inl j)))+c*z (.inl i)+
        total (i.val+1) (extendFin (fun j=>z (.inr j))):=by
  unfold mulVec
  rw [Fintype.sum_sum_type]
  simp only [quotient]
  simp_rw [add_mul,one_mul,ite_mul,zero_mul,Finset.sum_add_distrib]
  rw [Finset.sum_ite_eq,if_pos (mem_univ i),fin_total]
  have he:(∑ j:Fin k,if j.val ≤ i.val then z (.inr j) else 0)=
      total (i.val+1) (extendFin (fun j=>z (.inr j))):=by
    calc
      _=∑ j:Fin k,if j.val ≤ i.val then extendFin (fun j=>z (.inr j)) j.val else 0:=by
        apply sum_congr rfl
        intro j hj
        rw [extendFin_eval]
      _=total (i.val+1) (extendFin (fun j=>z (.inr j))):=by
        rw [Fin.sum_univ_eq_sum_range (fun j=>if j ≤ i.val then extendFin (fun a=>z (.inr a)) j else 0) k,prefix_in_range k i.val _ i.isLt]
  simpa [one_mul,he]

theorem quotient_single_row (k:ℕ) (c:ℝ) (z:Cell k→ℝ) (i:Fin k):
    mulVec (quotient k c) z (.inr i)=2*tail k (extendFin (fun j=>z (.inl j))) i.val:=by
  unfold mulVec
  rw [Fintype.sum_sum_type]
  simp only [quotient,zero_mul,Finset.sum_const_zero,add_zero,ite_mul]
  unfold tail
  rw [Finset.mul_sum]
  simp_rw [mul_ite,mul_zero]
  calc
    _=∑ j:Fin k,if i.val ≤ j.val then 2*extendFin (fun j=>z (.inl j)) j.val else 0:=by
      apply sum_congr rfl
      intro j hj
      rw [extendFin_eval]
    _=∑ j∈range k,if i.val ≤ j then 2*extendFin (fun j=>z (.inl j)) j else 0:=Fin.sum_univ_eq_sum_range (fun j=>if i.val ≤ j then 2*extendFin (fun a=>z (.inl a)) j else 0) k

theorem literal_quotient_no_eigenvector (k:ℕ) (hk:0<k) (c lam:ℝ)
    (hc:(k%2=1 ∧ c= -1)∨(k%2=0 ∧ c=0))
    (z:Cell k→ℝ) (he:∀ i,mulVec (quotient k c) z i=lam*z i)
    (horth:2*(∑ i:Fin k,z (.inl i))+(∑ i:Fin k,z (.inr i))=0):z=0:=by
  let x:=extendFin (fun j=>z (.inl j))
  let y:=extendFin (fun j=>z (.inr j))
  have h:EigenEq k c lam x y:=by
    refine ⟨?_,?_,?_⟩
    · intro i hi
      have hh:=he (Sum.inl ⟨i,hi⟩)
      rw [quotient_pair_row] at hh
      have hx:x i=z (.inl ⟨i,hi⟩):=by simp [x,extendFin,hi]
      change total k x+c*z (.inl ⟨i,hi⟩)+total (i+1) y=lam*z (.inl ⟨i,hi⟩) at hh
      rw [hx]
      linarith
    · intro i hi
      have hh:=he (Sum.inr ⟨i,hi⟩)
      rw [quotient_single_row] at hh
      have hy:y i=z (.inr ⟨i,hi⟩):=by simp [y,extendFin,hi]
      change 2*tail k x i=lam*z (.inr ⟨i,hi⟩) at hh
      rw [hy]
      exact hh.symm
    · rw [fin_total,fin_total] at horth
      exact horth
  have hz:=no_orthogonal_eigenvector k hk c lam x y hc h
  funext i
  cases i with
  | inl i=>have hh:=hz.1 i.val i.isLt; simpa [x,extendFin,i.isLt] using hh
  | inr i=>have hh:=hz.2 i.val i.isLt; simpa [y,extendFin,i.isLt] using hh

end WalkFiber

#print axioms WalkFiber.extendFin_eval
#print axioms WalkFiber.fin_total
#print axioms WalkFiber.prefix_in_range
#print axioms WalkFiber.quotient_pair_row
#print axioms WalkFiber.quotient_single_row
#print axioms WalkFiber.literal_quotient_no_eigenvector
