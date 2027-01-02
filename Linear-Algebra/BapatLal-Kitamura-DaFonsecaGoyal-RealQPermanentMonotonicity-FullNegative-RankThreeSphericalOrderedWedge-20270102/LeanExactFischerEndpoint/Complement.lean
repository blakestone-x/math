import Coefficient
import Contraction
open scoped BigOperators
namespace BapatFischer
open BapatWedge
variable {I : Type*} [Fintype I] [LinearOrder I]
abbrev Rest (p : I×I) := {i : I // i≠p.1 ∧ i≠p.2}
abbrev PairMatch (p q : I×I) := {e : Equiv.Perm I // e p.1=q.1 ∧ e p.2=q.2}
def splitPair (p : I×I) (hp : p.1≠p.2) : I≃(Fin 2 ⊕ Rest p) where
  toFun x := if h1 : x=p.1 then Sum.inl 0 else if h2 : x=p.2 then Sum.inl 1 else Sum.inr ⟨x,h1,h2⟩
  invFun x := Sum.elim (fun k=>if k=0 then p.1 else p.2) Subtype.val x
  left_inv x := by
    by_cases h1 : x=p.1 <;> by_cases h2 : x=p.2 <;> simp [h1,h2,Ne.symm hp]
  right_inv x := by
    rcases x with k|⟨x,hx⟩
    · fin_cases k <;> simp [Ne.symm hp]
    · simp [hx.1,hx.2]
def restrictPair (p q : I×I) (m : PairMatch p q) : Rest p≃Rest q :=
  m.1.subtypeEquiv (fun x=>by
    have h1 := m.2.1
    have h2 := m.2.2
    constructor
    · rintro ⟨hx1,hx2⟩
      exact ⟨fun h=>hx1 (m.1.injective (h.trans h1.symm)),fun h=>hx2 (m.1.injective (h.trans h2.symm))⟩
    · rintro ⟨hx1,hx2⟩
      exact ⟨fun h=>hx1 ((congrArg m.1 h).trans h1),fun h=>hx2 ((congrArg m.1 h).trans h2)⟩)
def extendPair (p q : I×I) (hp : p.1≠p.2) (hq : q.1≠q.2) (e : Rest p≃Rest q) :
  PairMatch p q := by
  let E := (splitPair p hp).trans ((Equiv.sumCongr (Equiv.refl (Fin 2)) e).trans (splitPair q hq).symm)
  refine ⟨E,?_,?_⟩
  · simp [E,splitPair]
  · simp [E,splitPair,Ne.symm hp]
def pairMatchEquiv (p q : I×I) (hp : p.1≠p.2) (hq : q.1≠q.2) :
  PairMatch p q≃(Rest p≃Rest q) where
  toFun := restrictPair p q
  invFun := extendPair p q hp hq
  left_inv m := by
    apply Subtype.ext
    apply Equiv.ext
    intro x
    by_cases h1 : x=p.1
    · subst x
      simpa [extendPair,splitPair] using m.2.1.symm
    · by_cases h2 : x=p.2
      · subst x
        simpa [extendPair,splitPair,h1] using m.2.2.symm
      · simp [extendPair,splitPair,h1,h2,restrictPair]
  right_inv e := by
    apply Equiv.ext
    rintro ⟨x,hx⟩
    apply Subtype.ext
    simp [restrictPair,extendPair,splitPair,hx.1,hx.2]
noncomputable def completionSum (H : Matrix I I ℝ) (p q : I×I) : ℝ :=
  ∑ e : Equiv.Perm I,if e p.1=q.1 ∧ e p.2=q.2 then completionProduct H p.1 p.2 e else 0
theorem completion_sum_restrict (H : Matrix I I ℝ) (p q : I×I) (hp : p.1≠p.2) (hq : q.1≠q.2) :
  completionSum H p q=∑ e : Rest p≃Rest q,∏ u : Rest p,H u.1 (e u).1 := by
  classical
  unfold completionSum
  rw [←Finset.sum_filter]
  rw [Finset.sum_subtype _ (fun e=>show e ∈ Finset.univ.filter (fun e : Equiv.Perm I=>e p.1=q.1 ∧ e p.2=q.2) ↔ e p.1=q.1 ∧ e p.2=q.2 from by simp)]
  apply Fintype.sum_equiv (pairMatchEquiv p q hp hq)
  intro m
  unfold completionProduct
  rw [Finset.prod_subtype _ (fun u=>show u ∈ (Finset.univ.erase p.1).erase p.2 ↔ u≠p.1 ∧ u≠p.2 from by simp [and_comm])]
  rfl
variable {B : Type*} [Fintype B] [LinearOrder B]
omit [LinearOrder B] in
theorem complement_gram_permanent (v : I→B→ℝ) (p q : I×I) (hp : p.1≠p.2) (hq : q.1≠q.2) :
  completionSum (gram v) p q=pairPermanent (fun u : Rest p=>v u.1) (fun u : Rest q=>v u.1) := by
  rw [completion_sum_restrict _ p q hp hq]
  rfl
noncomputable def wedgePairScalar (v : I→B→ℝ) (p q : I×I) : ℝ :=
  ∑ ab∈(orderedPairs : Finset (B×B)),wedgeComp (v p.1) (v p.2) ab.1 ab.2*
    wedgeComp (v q.1) (v q.2) ab.1 ab.2
theorem gram_wedge_grouped (v : I→B→ℝ) :
  gramWedgeSum v=∑ p∈(orderedPairs : Finset (I×I)),∑ q∈(orderedPairs : Finset (I×I)),
    wedgePairScalar v p q*pairPermanent (fun u : Rest p=>v u.1) (fun u : Rest q=>v u.1) := by
  classical
  unfold gramWedgeSum
  apply Finset.sum_congr rfl
  intro p hp
  have hpne : p.1≠p.2 := (Finset.mem_filter.mp hp).2.ne
  calc
    _ = ∑ q∈(orderedPairs : Finset (I×I)),∑ e : Equiv.Perm I,
        if e p.1=q.1 ∧ e p.2=q.2 then wedgePairScalar v p q*completionProduct (gram v) p.1 p.2 e else 0 := by
      rw [Finset.sum_comm]
      apply Finset.sum_congr rfl
      intro e he
      by_cases H : e p.1<e p.2
      · let q := (e p.1,e p.2)
        have hq : q∈(orderedPairs : Finset (I×I)) := by simp [orderedPairs,q,H]
        rw [Finset.sum_eq_single q]
        · simp [q,H,wedgePairScalar]
        · intro r hr hne
          have hh : ¬(e p.1=r.1 ∧ e p.2=r.2) := fun ⟨h1,h2⟩=>hne (Prod.ext h1.symm h2.symm)
          simp [hh]
        · exact fun h=>False.elim (h hq)
      · rw [if_neg H]
        symm
        apply Finset.sum_eq_zero
        intro q hq
        have hh : ¬(e p.1=q.1 ∧ e p.2=q.2) := by
          rintro ⟨h1,h2⟩
          apply H
          rw [h1,h2]
          exact (Finset.mem_filter.mp hq).2
        simp [hh]
    _ = ∑ q∈(orderedPairs : Finset (I×I)),wedgePairScalar v p q*completionSum (gram v) p q := by
      apply Finset.sum_congr rfl
      intro q hq
      unfold completionSum
      rw [Finset.mul_sum]
      apply Finset.sum_congr rfl
      intro e he
      by_cases H : e p.1=q.1 ∧ e p.2=q.2 <;> simp [H]
    _ = _ := by
      apply Finset.sum_congr rfl
      intro q hq
      rw [complement_gram_permanent v p q hpne (Finset.mem_filter.mp hq).2.ne]
end BapatFischer

#print axioms BapatFischer.Rest
#print axioms BapatFischer.PairMatch
#print axioms BapatFischer.splitPair
#print axioms BapatFischer.restrictPair
#print axioms BapatFischer.extendPair
#print axioms BapatFischer.pairMatchEquiv
#print axioms BapatFischer.completionSum
#print axioms BapatFischer.completion_sum_restrict
#print axioms BapatFischer.complement_gram_permanent
#print axioms BapatFischer.wedgePairScalar
#print axioms BapatFischer.gram_wedge_grouped
