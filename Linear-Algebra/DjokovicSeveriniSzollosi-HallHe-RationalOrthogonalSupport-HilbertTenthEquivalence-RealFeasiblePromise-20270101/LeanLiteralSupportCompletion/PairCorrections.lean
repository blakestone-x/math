import RationalSquares
open scoped BigOperators
open Finset Matrix
namespace RationalSupport
noncomputable section
set_option linter.unusedSectionVars false
variable {K:Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]
inductive Kind | orthogonal | nonorthogonal | free
  deriving DecidableEq
def Kind.rows : Kind→ℕ
  | .orthogonal => 0
  | .nonorthogonal => 1
  | .free => 2
abbrev OrderedPair (m:ℕ) := {p:Fin m×Fin m // p.1<p.2}
abbrev PairRow (m:ℕ) (kind:OrderedPair m→Kind) := Σ p:OrderedPair m, Fin (kind p).rows
abbrev Row (m:ℕ) (kind:OrderedPair m→Kind) := Fin 3 ⊕ (PairRow m kind ⊕ (Fin m × Fin 4))
def namedIndex {m:ℕ} (kind:OrderedPair m→Kind) (i:Fin m) : Row m kind := Sum.inr (Sum.inr (i,0))
def namedSupport {m:ℕ} (kind:OrderedPair m→Kind) (r:Row m kind) (i:Fin m) : Prop :=
  match r with
  | .inl _=>True
  | .inr (.inl p)=> i=p.1.val.1 ∨ i=p.1.val.2
  | .inr (.inr p)=>i=p.1
def Selective {m:ℕ} (kind:OrderedPair m→Kind) (v:Fin m→Fin 3→K) : Prop :=
  (∀ i j,v i j≠0) ∧
  (∀ p,kind p=.orthogonal→dot (v p.val.1) (v p.val.2)=0) ∧
  (∀ p,kind p=.nonorthogonal→dot (v p.val.1) (v p.val.2)≠0)
def auxA (c:K):K := if c= -1 then 2 else 1
theorem auxA_ne_zero (c:K):auxA c≠0 := by unfold auxA; split_ifs <;> norm_num
theorem auxSecond_ne_zero (c:K): -c-auxA c≠0 := by
  unfold auxA
  split_ifs with h
  · rw [h]; norm_num
  · intro H; exact h (by linarith)
def correction {m:ℕ} (kind:OrderedPair m→Kind) (v:Fin m→Fin 3→K)
    (p:PairRow m kind) (i:Fin m):K :=
  if i=p.1.val.1 then 1
  else if i=p.1.val.2 then
    let c := dot (v p.1.val.1) (v p.1.val.2)
    if kind p.1=.nonorthogonal then -c
    else if p.2.val=0 then auxA c else -c-auxA c
  else 0
theorem correction_support {m:ℕ} (kind:OrderedPair m→Kind) (v:Fin m→Fin 3→K)
    (hv:Selective kind v) (p:PairRow m kind) (i:Fin m) :
    correction kind v p i≠0↔i=p.1.val.1∨i=p.1.val.2 := by
  unfold correction
  split_ifs with h1 h2 h3 h4
  · simp [h1]
  · simp [h2,hv.2.2 _ h3]
  · simp [h2,auxA_ne_zero]
  · simp [h2,auxSecond_ne_zero]
  · simp [h1,h2]
theorem correction_own_pair {m:ℕ} (kind:OrderedPair m→Kind) (v:Fin m→Fin 3→K)
    (hv:Selective kind v) (p:OrderedPair m) :
    (∑ k:Fin (kind p).rows, correction kind v ⟨p,k⟩ p.val.1 *
      correction kind v ⟨p,k⟩ p.val.2) = -dot (v p.val.1) (v p.val.2) := by
  have hne := p.property.ne
  simp [correction,hne.symm]
  rw [Fin.sum_univ_eq_sum_range (fun k:ℕ=>if k=0 then auxA (dot (v p.val.1) (v p.val.2)) else
    -dot (v p.val.1) (v p.val.2)-auxA (dot (v p.val.1) (v p.val.2)))]
  cases hk:kind p with
  | orthogonal =>
    simp [Kind.rows,hv.2.1 p hk]
  | nonorthogonal =>
    simp [Kind.rows]
  | free =>
    simp [Kind.rows,sum_range_succ]
theorem correction_other_pair {m:ℕ} (kind:OrderedPair m→Kind) (v:Fin m→Fin 3→K)
    (hv:Selective kind v) (p q:OrderedPair m) (hpq:p≠q) :
    ∀ k:Fin (kind q).rows, correction kind v ⟨q,k⟩ p.val.1 *
      correction kind v ⟨q,k⟩ p.val.2=0 := by
  intro k
  by_contra! H
  have ha := (correction_support kind v hv ⟨q,k⟩ p.val.1).1 (left_ne_zero_of_mul H)
  have hb := (correction_support kind v hv ⟨q,k⟩ p.val.2).1 (right_ne_zero_of_mul H)
  change p.val.1=q.val.1 ∨ p.val.1=q.val.2 at ha
  change p.val.2=q.val.1 ∨ p.val.2=q.val.2 at hb
  have hp := p.property
  have hq := q.property
  apply hpq
  apply Subtype.ext
  apply Prod.ext <;> rcases ha with ha|ha <;> rcases hb with hb|hb <;> omega
theorem pair_correction_sum {m:ℕ} (kind:OrderedPair m→Kind) (v:Fin m→Fin 3→K)
    (hv:Selective kind v) (p:OrderedPair m) :
    (∑ k:PairRow m kind, correction kind v k p.val.1*correction kind v k p.val.2)=
      -dot (v p.val.1) (v p.val.2) := by
  classical
  rw [Fintype.sum_sigma]
  rw [Finset.sum_eq_single p]
  · exact correction_own_pair kind v hv p
  · intro q hq hne
    apply sum_eq_zero
    intro k hk
    exact correction_other_pair kind v hv p q hne.symm k
  · simp
def rawNamed {m:ℕ} (kind:OrderedPair m→Kind) (v:Fin m→Fin 3→K) (i:Fin m) : Row m kind→K
  | .inl j=>v i j
  | .inr (.inl p)=>correction kind v p i
  | .inr (.inr _)=>0
theorem rawNamed_orthogonal {m:ℕ} (kind:OrderedPair m→Kind) (v:Fin m→Fin 3→K)
    (hv:Selective kind v) (i j:Fin m) (hne:i≠j) :
    dot (rawNamed kind v i) (rawNamed kind v j)=0 := by
  rcases lt_or_gt_of_ne hne with hij|hij
  · let p : OrderedPair m := ⟨(i,j),hij⟩
    unfold dot dotProduct
    simp only [Fintype.sum_sum_type,rawNamed,zero_mul,sum_const_zero,add_zero]
    have H := pair_correction_sum kind v hv p
    change (∑ k:PairRow m kind,correction kind v k i * correction kind v k j) = _ at H
    rw [H]
    exact add_neg_cancel _
  · unfold dot
    rw [dotProduct_comm]
    -- use the ordered-pair identity directly
    let p : OrderedPair m := ⟨(j,i),hij⟩
    unfold dotProduct
    simp only [Fintype.sum_sum_type,rawNamed,zero_mul,sum_const_zero,add_zero]
    have H := pair_correction_sum kind v hv p
    change (∑ k:PairRow m kind,correction kind v k j * correction kind v k i) = _ at H
    rw [H]
    exact add_neg_cancel _
end
end RationalSupport

#print axioms RationalSupport.Kind
#print axioms RationalSupport.Kind.rows
#print axioms RationalSupport.OrderedPair
#print axioms RationalSupport.PairRow
#print axioms RationalSupport.Row
#print axioms RationalSupport.namedIndex
#print axioms RationalSupport.namedSupport
#print axioms RationalSupport.Selective
#print axioms RationalSupport.auxA
#print axioms RationalSupport.auxA_ne_zero
#print axioms RationalSupport.auxSecond_ne_zero
#print axioms RationalSupport.correction
#print axioms RationalSupport.correction_support
#print axioms RationalSupport.correction_own_pair
#print axioms RationalSupport.correction_other_pair
#print axioms RationalSupport.pair_correction_sum
#print axioms RationalSupport.rawNamed
#print axioms RationalSupport.rawNamed_orthogonal
