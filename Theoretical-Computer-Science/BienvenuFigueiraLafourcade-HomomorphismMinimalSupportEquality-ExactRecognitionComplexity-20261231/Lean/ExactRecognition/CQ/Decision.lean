import CQ.Search
namespace CQ
open Finset
set_option linter.unusedSectionVars false
noncomputable section
variable {R V C:Type*} [DecidableEq R] [Fintype V] [DecidableEq V] [DecidableEq C]

def candidatePairs (q:Query R V C) (P:Finset C):Finset ((V→C)×(V→C)) :=
  let H:=assignments (V:=V) (P∪queryConstants q)
  H×ˢH

theorem candidates_card (q:Query R V C) (P:Finset C) (hP:Disjoint P (queryConstants q))
    (hc:P.card=2*Fintype.card V) :
    (candidatePairs q P).card≤((queryConstants q).card+2*Fintype.card V)^(2*Fintype.card V) := by
  unfold candidatePairs
  dsimp
  let H:=assignments (V:=V) (P∪queryConstants q)
  have h2:H.card≤((queryConstants q).card+2*Fintype.card V)^Fintype.card V := by
    have hh:=assignments_card (V:=V) (P∪queryConstants q)
    rw [Finset.card_union_of_disjoint hP,hc,add_comm] at hh
    exact hh
  change (H×ˢH).card≤_
  rw [Finset.card_product]
  calc
    _ ≤ ((queryConstants q).card+2*Fintype.card V)^Fintype.card V *
       ((queryConstants q).card+2*Fintype.card V)^Fintype.card V := Nat.mul_le_mul h2 h2
    _ = _ := by rw [←Nat.pow_add]; congr 1; omega

theorem candidate_L_bound (q:Query R V C) (arity:R→ℕ)
    (ha:∀ a∈q,a.2.length=arity a.1) (hA:Anchored q)
    (P:Finset C) (hP:Disjoint P (queryConstants q)) (hc:P.card=2*Fintype.card V) :
    (candidatePairs q P).card≤((queryConstants q).card+2*L q arity)^(2*L q arity) := by
  have hv:Fintype.card V≤L q arity :=
    le_trans (anchor_variable_bound q hA) (sum_lengths_bound q arity ha)
  apply le_trans (candidates_card q P hP hc)
  have hbase:(queryConstants q).card+2*Fintype.card V≤(queryConstants q).card+2*L q arity:=by omega
  apply le_trans (Nat.pow_le_pow_left hbase _)
  by_cases h0:(queryConstants q).card+2*L q arity=0
  · have hl:L q arity=0:=by omega
    have hn:Fintype.card V=0:=by omega
    rw [hl,hn]
  · exact Nat.pow_le_pow_right (by omega) (by omega)

def freshNat (A:Finset ℕ) (n:ℕ):Finset ℕ :=
  Finset.Ico (A.sup id+1) (A.sup id+1+n)

theorem freshNat_card (A:Finset ℕ) (n:ℕ) : (freshNat A n).card=n := by
  rw [freshNat,Nat.card_Ico]; omega

theorem freshNat_disjoint (A:Finset ℕ) (n:ℕ) : Disjoint (freshNat A n) A := by
  apply Finset.disjoint_left.mpr
  intro a hp ha
  have hlt: A.sup id+1≤a:=(Finset.mem_Ico.mp hp).1
  have hle:a≤A.sup id:=Finset.le_sup (f:=id) ha
  omega

/-- The finite exact decision used by the manuscript's FPT proof.
    The numerical bound counts the whole candidate-pair space after
    the anchor guard, not only successful certificates. -/
theorem source_recognition_nat (q:Query R V ℕ) (arity:R→ℕ)
    (ha:∀ a∈q,a.2.length=arity a.1) (ho:Occurs q) :
    let P:=freshNat (queryConstants q) (2*Fintype.card V)
    (Property q ↔ Anchored q ∧ certificates q P=∅) ∧
      (Anchored q→(candidatePairs q P).card≤
        ((queryConstants q).card+2*L q arity)^(2*L q arity)) := by
  dsimp
  let P:=freshNat (queryConstants q) (2*Fintype.card V)
  have hc:P.card=2*Fintype.card V:=freshNat_card _ _
  have hd:Disjoint P (queryConstants q):=freshNat_disjoint _ _
  have he:=source_finite_search q ho P hd (by rw [hc])
  refine ⟨⟨fun h=>⟨source_anchor q 0 1 (by decide) ((certificate_iff q ho).mp h),he.mp h⟩,
    fun h=>he.mpr h.2⟩,?_⟩
  intro hA
  exact candidate_L_bound q arity ha hA P hd hc

end
end CQ

#print axioms CQ.candidates_card
#print axioms CQ.candidate_L_bound
#print axioms CQ.freshNat_card
#print axioms CQ.freshNat_disjoint
#print axioms CQ.source_recognition_nat
