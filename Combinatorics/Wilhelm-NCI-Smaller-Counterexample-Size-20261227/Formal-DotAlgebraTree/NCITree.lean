import Mathlib.Data.Finset.Card
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic

noncomputable section
open Finset Classical
open scoped BigOperators
set_option linter.unusedSectionVars false
namespace NCITree

inductive Vertex (P C L : Type*)
  | point (p : P)
  | connector (c : C)
  | line (l : L)
  | bottom
  | top
  deriving DecidableEq

inductive Generator (P C : Type*)
  | point (p : P)
  | connector (c : C)
  | bottom
  deriving DecidableEq

inductive Tree (P C : Type*)
  | leaf (g : Generator P C)
  | add (a b : Tree P C)
  | sub (a b : Tree P C)

variable {P C L : Type*} [Fintype P] [Fintype C]
  [DecidableEq P] [DecidableEq C] [DecidableEq L]

structure Incidence (P C L : Type*) where
  points : L → Finset P
  parents : C → Finset P
  lineOf : C → L

variable (I : Incidence P C L)

def leafContains : Generator P C → Vertex P C L → Prop
  | .point p, .point q => p=q
  | .point p, .connector c => p∈I.parents c
  | .point p, .line l => p∈I.points l
  | .connector c, .connector d => c=d
  | .connector c, .line l => I.lineOf c=l
  | _, .bottom => True
  | _, _ => False

def state : Tree P C → Vertex P C L → Prop
  | .leaf g, x => leafContains I g x
  | .add a b, x => state a x ∨ state b x
  | .sub a b, x => state a x ∧ ¬state b x

def legal : Tree P C → Prop
  | .leaf _ => True
  | .add a b => legal a ∧ legal b ∧ ∀ x, ¬(state I a x ∧ state I b x)
  | .sub a b => legal a ∧ legal b ∧ ∀ x, state I b x → state I a x

def ind (p : Prop) : ℤ := if p then 1 else 0

def linear (f : Generator P C → ℤ) : Tree P C → ℤ
  | .leaf g => f g
  | .add a b => linear f a + linear f b
  | .sub a b => linear f a - linear f b

def coeff (tr : Tree P C) (g : Generator P C) : ℤ :=
  linear (fun h=>ind (h=g)) tr

theorem linear_indicator (tr : Tree P C) (h : legal I tr) (x : Vertex P C L)
    (f : Generator P C → ℤ) (hf : ∀ g, f g=ind (leafContains I g x)) :
    linear f tr = ind (state I tr x) := by
  induction tr with
  | leaf g => exact hf g
  | add a b ha hb =>
    obtain ⟨h1,h2,h3⟩ := h
    simp only [linear,state,ha h1,hb h2]
    specialize h3 x
    by_cases pa : state I a x <;> by_cases pb : state I b x <;>
      simp [ind,pa,pb] at *
  | sub a b ha hb =>
    obtain ⟨h1,h2,h3⟩ := h
    simp only [linear,state,ha h1,hb h2]
    specialize h3 x
    by_cases pa : state I a x <;> by_cases pb : state I b x <;>
      simp [ind,pa,pb] at *

theorem linear_add (f g : Generator P C → ℤ) (tr : Tree P C) :
    linear (fun x=>f x+g x) tr = linear f tr + linear g tr := by
  induction tr <;> simp [linear, *] <;> ring

theorem linear_sum {A : Type*} (s : Finset A) (f : A → Generator P C → ℤ) (tr : Tree P C) :
    linear (fun x=>∑ i∈s,f i x) tr = ∑ i∈s,linear (f i) tr := by
  classical
  induction s using Finset.induction_on with
  | empty =>
    simp only [sum_empty]
    induction tr <;> simp [linear, *]
  | @insert a s ha ih =>
    simp [sum_insert,ha,linear_add,ih]

theorem point_indicator (tr : Tree P C) (h : legal I tr) (p : P) :
    coeff tr (.point p) = ind (state I tr (.point p)) := by
  apply linear_indicator I tr h _ _
  intro g
  cases g <;> simp [leafContains,ind]

theorem connector_indicator (tr : Tree P C) (h : legal I tr) (c : C) :
    coeff tr (.connector c) + ∑ p∈I.parents c, coeff tr (.point p) =
      ind (state I tr (.connector c)) := by
  simp only [coeff,←linear_sum,←linear_add]
  apply linear_indicator I tr h _ _
  intro g
  cases g with
  | point p => simp [leafContains,ind,eq_comm]
  | connector d => simp [leafContains,ind]
  | bottom => simp [leafContains,ind]

def lineConnectors (l : L) : Finset C := univ.filter (fun c=>I.lineOf c=l)

theorem line_indicator (tr : Tree P C) (h : legal I tr) (l : L) :
    (∑ p∈I.points l, coeff tr (.point p))+
    (∑ c∈lineConnectors I l, coeff tr (.connector c)) =
      ind (state I tr (.line l)) := by
  simp only [coeff,←linear_sum,←linear_add]
  apply linear_indicator I tr h _ _
  intro g
  cases g <;> simp [leafContains,ind,lineConnectors,eq_comm]

def projection (tr : Tree P C) : Finset P :=
  univ.filter (fun p=>state I tr (.point p))

theorem trace_blocked (tr : Tree P C) (h : legal I tr) (l : L) (marks : Finset P)
    (hparents : ∀ c∈lineConnectors I l, I.parents c ⊆ marks)
    (hdis : Disjoint (projection I tr) marks) :
    ((projection I tr) ∩ I.points l).card ≤ 1 := by
  classical
  have hp (p : P) (hm : p∈marks) : coeff tr (.point p)=0 := by
    rw [point_indicator I tr h]
    have hn : ¬state I tr (.point p) := by
      intro hs
      exact Finset.disjoint_left.mp hdis (by simp [projection,hs]) hm
    simp [ind,hn]
  have hc (c : C) (hm : c∈lineConnectors I l) : 0 ≤ coeff tr (.connector c) := by
    have he := connector_indicator I tr h c
    have hz : (∑ p∈I.parents c,coeff tr (.point p))=0 :=
      sum_eq_zero (fun p hp'=>hp p (hparents c hm hp'))
    rw [hz,add_zero] at he
    rw [he]
    simp only [ind]
    split <;> omega
  have hline := line_indicator I tr h l
  have hnon : 0 ≤ ∑ c∈lineConnectors I l, coeff tr (.connector c) := sum_nonneg hc
  have he : (∑ p∈I.points l, coeff tr (.point p)) =
      (((projection I tr) ∩ I.points l).card:ℤ) := by
    simp only [point_indicator I tr h,ind]
    rw [←sum_filter]
    have e : (I.points l).filter (fun p=>state I tr (.point p)) =
      projection I tr ∩ I.points l := by
      ext p; simp [projection,and_comm]
    rw [e]
    simp
  rw [he] at hline
  have hle : ind (state I tr (.line l)) ≤ 1 := by
    unfold ind; split <;> omega
  omega

theorem projection_leaf (g : Generator P C) : (projection I (.leaf g)).card ≤ 1 := by
  classical
  cases g with
  | point p =>
    have he : projection I (.leaf (.point p)) = {p} := by
      ext q; simp [projection,state,leafContains,eq_comm]
    rw [he,card_singleton]
  | connector c => simp [projection,state,leafContains]
  | bottom => simp [projection,state,leafContains]

theorem projection_add (a b : Tree P C) :
    projection I (.add a b) = projection I a ∪ projection I b := by
  classical
  ext p; simp [projection,state]

theorem projection_sub (a b : Tree P C) :
    projection I (.sub a b) = projection I a \ projection I b := by
  classical
  ext p; simp [projection,state]

/-- Full binary expression tree cannot cross the forbidden medium band:
the signed indicator lemma supplies admissibility at EVERY legal node. -/
theorem no_large_legal_tree (marks : L → Finset P) (b : ℕ) (hb : 2 ≤ b)
    (hparents : ∀ l, ∀ c∈lineConnectors I l,I.parents c⊆marks l)
    (hforbid : ∀ T : Finset P, b≤T.card → T.card≤2*b-2 →
      ∃ l : L, Disjoint T (marks l) ∧ 2≤(T∩I.points l).card) :
    ∀ tr : Tree P C, legal I tr → (projection I tr).card < b := by
  classical
  have noBand (tr : Tree P C) (h : legal I tr) :
      b≤(projection I tr).card → (projection I tr).card≤2*b-2 → False := by
    intro hlo hhi
    obtain ⟨l,hd,ht⟩ := hforbid (projection I tr) hlo hhi
    have hh := trace_blocked I tr h l (marks l) (hparents l) hd
    omega
  intro tr h
  induction tr with
  | leaf g => have := projection_leaf I g; omega
  | add a d ha hd =>
    obtain ⟨h1,h2,h3⟩ := h
    have ha' := ha h1
    have hd' := hd h2
    have hhi : (projection I (.add a d)).card ≤ 2*b-2 := by
      rw [projection_add]
      have := card_union_le (projection I a) (projection I d)
      omega
    by_contra! hlo
    exact noBand (.add a d) ⟨h1,h2,h3⟩ hlo hhi
  | sub a d ha hd =>
    have ha' := ha h.1
    rw [projection_sub]
    exact lt_of_le_of_lt (card_le_card sdiff_subset) ha'

theorem no_winning_dot_algebra_tree (marks : L → Finset P) (b : ℕ)
    (hb : 2≤b) (hP : b≤Fintype.card P)
    (hparents : ∀ l, ∀ c∈lineConnectors I l,I.parents c⊆marks l)
    (hforbid : ∀ T : Finset P, b≤T.card → T.card≤2*b-2 →
      ∃ l : L, Disjoint T (marks l) ∧ 2≤(T∩I.points l).card) :
    ¬∃ tr : Tree P C, legal I tr ∧ ∀ p : P, state I tr (.point p) := by
  classical
  rintro ⟨tr,htr,hpoint⟩
  have h := no_large_legal_tree I marks b hb hparents hforbid tr htr
  have he : projection I tr = univ := by ext p; simp [projection,hpoint]
  rw [he,card_univ] at h
  omega

-- Concrete 11-mark block family used in the compressed p=53 lattice.
namespace Compressed

def triples : Finset (Finset (Fin 11)) :=
  {{0,1,2},{3,4,5},{6,7,8}}

def pairs : Finset (Finset (Fin 11)) :=
  (univ : Finset (Fin 11 × Fin 11)).filter (fun ij=>ij.1 < ij.2) |>.image
    (fun ij=>{ij.1,ij.2})

def remaining : Finset (Finset (Fin 11)) :=
  pairs.filter (fun s=>¬s⊆({0,1,2}:Finset (Fin 11)) ∧ ¬s⊆({3,4,5}:Finset (Fin 11)) ∧ ¬s⊆({6,7,8}:Finset (Fin 11)))

def blocks : Finset (Finset (Fin 11)) := triples ∪ remaining

set_option maxRecDepth 100000 in
set_option maxHeartbeats 1000000 in
theorem blocks_counts : triples.card=3 ∧ pairs.card=55 ∧ remaining.card=46 ∧ blocks.card=49 := by
  decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 1000000 in
theorem pair_covered_once : ∀ p q : Fin 11, p≠q →
    (blocks.filter (fun s=>p∈s ∧ q∈s)).card=1 := by
  decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 1000000 in
theorem every_mark_covered : ∀ p : Fin 11, ∃ s∈blocks,p∈s := by
  decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 1000000 in
theorem block_mobius_sum : (∑ s∈blocks, ((s.card:ℤ)-1))=52 := by
  decide

theorem distinct_blocks_at_most_one (s t : Finset (Fin 11))
    (hs : s∈blocks) (ht : t∈blocks) (hne : s≠t) : (s∩t).card≤1 := by
  by_contra! hh
  obtain ⟨p,hp,q,hq,hneq⟩ := one_lt_card.mp (by omega : 1 < (s∩t).card)
  have hf := pair_covered_once p q hneq
  have hs' : s∈blocks.filter (fun v=>p∈v ∧ q∈v) := mem_filter.mpr ⟨hs,(mem_inter.mp hp).1,(mem_inter.mp hq).1⟩
  have ht' : t∈blocks.filter (fun v=>p∈v ∧ q∈v) := mem_filter.mpr ⟨ht,(mem_inter.mp hp).2,(mem_inter.mp hq).2⟩
  have := one_lt_card.mpr ⟨s,hs',t,ht',hne⟩
  omega

theorem compressed_total : 2+53^2+(53^2+53)*(blocks.card+1)=145911 := by
  rw [blocks_counts.2.2.2]
  decide

end Compressed
#print axioms linear_indicator
#print axioms linear_add
#print axioms linear_sum
#print axioms point_indicator
#print axioms connector_indicator
#print axioms line_indicator
#print axioms trace_blocked
#print axioms projection_leaf
#print axioms projection_add
#print axioms projection_sub
#print axioms no_large_legal_tree
#print axioms no_winning_dot_algebra_tree
#print axioms Compressed.blocks_counts
#print axioms Compressed.pair_covered_once
#print axioms Compressed.every_mark_covered
#print axioms Compressed.block_mobius_sum
#print axioms Compressed.distinct_blocks_at_most_one
#print axioms Compressed.compressed_total

end NCITree


