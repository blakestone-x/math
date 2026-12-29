import QuotientSpan
namespace WalkFiber
open Finset
open scoped BigOperators
noncomputable def pairBasis (k:ℕ) (v:Vertex k) (i:Fin k):ℝ:=
  match v with
  | .inl (j,s)=>if j=i then (if s then -1 else 1) else 0
  | .inr _=>0
def pairPivot (k:ℕ) (i:Fin k):Vertex k:=.inl (i,false)

theorem pair_basis_pivot (k:ℕ):Pivot (pairBasis k) (pairPivot k):=by
  intro i j
  simp [pairBasis,pairPivot]

theorem pair_basis_disjoint (k:ℕ):DisjointRows (pairBasis k):=by
  intro v i j hij
  cases v with
  | inl a=>
    obtain ⟨a,s⟩:=a
    by_cases h:a=i
    · subst a;right;simp [pairBasis,hij]
    · left;simp [pairBasis,h]
  | inr a=>exact Or.inl rfl

theorem pair_basis_signed (k:ℕ):SignedRows (pairBasis k):=by
  intro v i
  cases v with
  | inl a=>
    obtain ⟨j,s⟩:=a
    by_cases h:j=i
    · subst j;cases s <;> simp [pairBasis]
    · simp [pairBasis,h]
  | inr j=>exact Or.inl rfl

theorem family_walk_spans (k:ℕ) (hk:0<k) (b:Fin k→Fin k→Bool) (n:ℕ):
    WalkSpans (familyAdj k b) (fun _=>1) n (2*k):=by
  intro j hj
  obtain ⟨c,hc⟩:=actual_quotient_span k hk
    (walk (quotient k (chosenFlag k-1)) (fun _=>1) j)
  refine ⟨c,?_⟩
  intro v
  simp_rw [common_walk]
  exact hc (cell k v)

theorem pair_basis_orthogonal (k:ℕ) (b:Fin k→Fin k→Bool):
    Orthogonal (pairBasis k) (fun v (j:Fin (2*k))=>walk (familyAdj k b) (fun _=>1) j.val v):=by
  intro i j
  simp_rw [common_walk]
  rw [Fintype.sum_sum_type]
  simp only [Fintype.sum_prod_type,pairBasis,lift,cell,zero_mul,Finset.sum_const_zero,add_zero]
  apply sum_eq_zero
  intro a ha
  by_cases h:a=i
  · subst a; simp
  · simp [h]

theorem orthogonal_to_cells (k:ℕ) (hk:0<k) (b:Fin k→Fin k→Bool) (z:Vertex k→ℝ)
    (h:∀ j:Fin (2*k),∑ v,z v*walk (familyAdj k b) (fun _=>1) j.val v=0)
    (f:Cell k→ℝ):
    ∑ v,z v*lift k f v=0:=by
  obtain ⟨c,hc⟩:=actual_quotient_span k hk f
  have hl (v:Vertex k):lift k f v=∑ j:Fin (2*k),c j*walk (familyAdj k b) (fun _=>1) j.val v:=by
    simp_rw [common_walk]
    exact hc (cell k v)
  simp_rw [hl,mul_sum]
  rw [Finset.sum_comm]
  apply sum_eq_zero
  intro j hj
  have he:(∑ v:Vertex k,z v*(c j*walk (familyAdj k b) (fun _=>1) j.val v))=
      c j*(∑ v:Vertex k,z v*walk (familyAdj k b) (fun _=>1) j.val v):=by
    rw [mul_sum]
    apply sum_congr rfl
    intro v hv
    ring
  rw [he,h j,mul_zero]

theorem pair_kernel_spans (k:ℕ) (hk:0<k) (b:Fin k→Fin k→Bool):
    KernelSpans (pairBasis k) (fun v (j:Fin (2*k))=>walk (familyAdj k b) (fun _=>1) j.val v):=by
  intro z hz
  have hcell:=orthogonal_to_cells k hk b z hz
  have hsingle (j:Fin k):z (.inr j)=0:=by
    have hh:=hcell (fun c=>if c=Sum.inr j then 1 else 0)
    rw [Fintype.sum_sum_type] at hh
    simp [lift,cell,mul_ite,Finset.sum_ite_eq'] at hh
    exact hh
  have hpair (i:Fin k):z (.inl (i,false))+z (.inl (i,true))=0:=by
    have hh:=hcell (fun c=>if c=Sum.inl i then 1 else 0)
    rw [Fintype.sum_sum_type] at hh
    simp [lift,cell,mul_ite,Fintype.sum_prod_type,Finset.sum_add_distrib,Finset.sum_ite_eq'] at hh
    linarith
  refine ⟨fun i=>z (.inl (i,false)),?_⟩
  intro v
  cases v with
  | inr j=>simp [pairBasis,hsingle j]
  | inl a=>
    obtain ⟨i,s⟩:=a
    cases s
    · simp [pairBasis,Finset.sum_ite_eq]
    · simp [pairBasis,Finset.sum_ite_eq]
      linarith [hpair i]

theorem family_checkerboard (k:ℕ) (b:Fin k→Fin k→Bool):
    Checkerboard (pairBasis k) (pairPivot k) (familyAdj k b):=by
  intro v w i j hij hi hj
  cases v with
  | inr a=>exact False.elim (hi rfl)
  | inl v=>
    cases w with
    | inr a=>exact False.elim (hj rfl)
    | inl w=>
      obtain ⟨a,s⟩:=v; obtain ⟨d,t⟩:=w
      have hai:a=i:=by by_contra h; exact hi (by simp [pairBasis,h])
      have hdj:d=j:=by by_contra h; exact hj (by simp [pairBasis,h])
      subst a; subst d
      cases hs:s <;> cases ht:t <;> cases hb:b i j <;> norm_num [pairBasis,pairPivot,familyAdj,hij,matchBit,hb]

theorem actual_family_fiber (k:ℕ) (hk:0<k) (b:Fin k→Fin k→Bool) (hb:∀ i j,b i j=b j i):
    ∃ F:Finset (Mat (Vertex k)),
      (∀ A',A'∈F↔Simple A' ∧ SameWalk (familyAdj k b) A' (fun _=>1) (3*k)) ∧
      F.card=2^k.choose 2:=by
  let A:=familyAdj k b
  let Q:=pairBasis k
  let p:=pairPivot k
  have hA:Simple A:=family_simple k b hb
  have hp:Pivot Q p:=pair_basis_pivot k
  have hspan:=pair_kernel_spans k hk b
  have horth:=pair_basis_orthogonal k b
  have hs:=family_walk_spans k hk b (3*k)
  refine ⟨candidateFiber Q p A,?_ ,?_⟩
  · intro A'
    exact actual_fiber_iff Q p A A' (fun _=>1) (3*k) (2*k) (by omega) hp hA hspan horth hs
  · have he: (candidateFiber Q p A).card=2^(Fintype.card (Fin k)).choose 2:=
      (card_eq_iff_saturated Q p hp A).2 (checkerboard_saturates Q p A hA (pair_basis_disjoint k) (pair_basis_signed k) (family_checkerboard k b))
    simpa using he

end WalkFiber

#print axioms WalkFiber.pair_basis_pivot
#print axioms WalkFiber.pair_basis_disjoint
#print axioms WalkFiber.pair_basis_signed
#print axioms WalkFiber.family_walk_spans
#print axioms WalkFiber.pair_basis_orthogonal
#print axioms WalkFiber.orthogonal_to_cells
#print axioms WalkFiber.pair_kernel_spans
#print axioms WalkFiber.family_checkerboard
#print axioms WalkFiber.actual_family_fiber
