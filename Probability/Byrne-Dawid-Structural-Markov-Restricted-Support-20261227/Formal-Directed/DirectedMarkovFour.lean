import Mathlib.Data.Fintype.Pi
import Mathlib.Data.Fintype.Card
import Mathlib.Analysis.SpecialFunctions.Exp
import Mathlib.Tactic
noncomputable section
open Finset
set_option maxRecDepth 100000
set_option maxHeartbeats 0
namespace DirectedMarkovFour
abbrev V := Fin 4
abbrev S := Fin 16
abbrev D := Fin 4
abbrev R := Fin 5
abbrev Arrows := V → V → Bool
def mem (A : S) (v : V) : Bool := A.val.testBit v.val
def classOf (r : R) : D := ⟨min r.val 3,by omega⟩
def arrow (r : R) (u v : V) : Bool :=
  if r.val<2 then
    ((u==1 || u==2) && v==0) || (r.val==1 && u==0 && v==3)
  else
    ((u==0 || u==2 || u==3) && v==1) ||
      (r.val==3 && u==0 && v==3) || (r.val==4 && u==3 && v==0)

def acyclic (a : Arrows) : Prop :=
  (∀ u : V,a u u=false) ∧
  (∀ u v : V,¬(a u v=true ∧ a v u=true)) ∧
  (∀ u v w : V,¬(a u v=true ∧ a v w=true ∧ a w u=true)) ∧
  (∀ u v w x : V,¬(a u v=true ∧ a v w=true ∧ a w x=true ∧ a x u=true))
instance (a : Arrows) : Decidable (acyclic a) := by
  unfold acyclic
  exact instDecidableAnd (dp:=Fintype.decidableForallFintype)
    (dq:=instDecidableAnd (dp:=Fintype.decidableForallFintype)
      (dq:=instDecidableAnd (dp:=Fintype.decidableForallFintype) (dq:=Fintype.decidableForallFintype)))
theorem representatives_acyclic (r : R) : acyclic (arrow r) := by fin_cases r <;> decide

def ancestral (A : S) (r : R) : Prop :=
  ∀ u v : V,mem A u=false → mem A v=true → arrow r u v=false
instance (A : S) (r : R) : Decidable (ancestral A r) := Fintype.decidableForallFintype

def induced (A : S) (a : Arrows) : Arrows := fun u v=>mem A u && mem A v && a u v
def remainder (A : S) (a : Arrows) : Arrows := fun u v=>
  if mem A u && mem A v then decide (u<v) else a u v

def parentMatch (a : Arrows) (A : S) (v : V) (self : Bool) : Prop :=
  ∀ u : V,mem A u=(a u v || (self && u==v))
instance (a : Arrows) (A : S) (v : V) (self : Bool) : Decidable (parentMatch a A v self) :=
  Fintype.decidableForallFintype

/-- The source's actual d-clique coordinate of a representative. Induced
subgraphs are extended by isolated vertices, whose contribution depends
only on the fixed ancestor subset. -/
def t (a : Arrows) (A : S) : ℤ :=
  (if A=0 then 1 else 0)+
    ∑ v : V,((if parentMatch a A v true then 1 else 0)-(if parentMatch a A v false then 1 else 0))
def sameSignature (a b : Arrows) : Prop := ∀ A : S,t a A=t b A
instance (a b : Arrows) : Decidable (sameSignature a b) := Fintype.decidableForallFintype

theorem representative_signature_exact (r s : R) :
    sameSignature (arrow r) (arrow s) ↔ classOf r=classOf s := by
  fin_cases r <;> fin_cases s <;> decide

def inducedConstant (A : S) : Prop :=
  ∀ r s : R,ancestral A r → ancestral A s →
    sameSignature (induced A (arrow r)) (induced A (arrow s))
def remainderConstant (A : S) : Prop :=
  ∀ r s : R,ancestral A r → ancestral A s →
    sameSignature (remainder A (arrow r)) (remainder A (arrow s))
instance (A : S) : Decidable (inducedConstant A) := Fintype.decidableForallFintype
instance (A : S) : Decidable (remainderConstant A) := Fintype.decidableForallFintype

theorem remainder_acyclic (A : S) (r : R) (h : ancestral A r) :
    acyclic (remainder A (arrow r)) := by
  revert r
  fin_cases A <;> decide

theorem factor_invariant (A : S) (r s : R) (h : classOf r=classOf s)
    (hr : ancestral A r) (hs : ancestral A s) :
    sameSignature (induced A (arrow r)) (induced A (arrow s)) ∧
    sameSignature (remainder A (arrow r)) (remainder A (arrow s)) := by
  revert r s
  fin_cases A <;> decide

theorem deterministic_factor (A : S) : inducedConstant A ∨ remainderConstant A := by
  fin_cases A <;> decide

theorem dclique_parallelogram (A : S) :
    t (arrow 1) A+t (arrow 2) A=t (arrow 0) A+t (arrow 3) A := by
  fin_cases A <;> decide

def rep (d : D) : R := ⟨d.val,by omega⟩
def p (d : D) : ℝ := if d=1 then 2/5 else 1/5
theorem exponential_obstruction (a : S → ℝ) (z : ℝ) :
    ¬ (∀ d : D, p d=z*Real.exp (∑ A : S,a A*(t (arrow (rep d)) A : ℝ))) := by
  intro h
  have he : (∑ A : S,a A*(t (arrow 1) A : ℝ))+(∑ A : S,a A*(t (arrow 2) A : ℝ)) =
      (∑ A : S,a A*(t (arrow 0) A : ℝ))+(∑ A : S,a A*(t (arrow 3) A : ℝ)) := by
    rw [←Finset.sum_add_distrib,←Finset.sum_add_distrib]
    apply Finset.sum_congr rfl
    intro A hA
    have hh := congrArg (fun i : ℤ=>(i : ℝ)) (dclique_parallelogram A)
    push_cast at hh
    linarith [congrArg (a A * ·) hh]
  have hp : p 1*p 2=p 0*p 3 := by
    rw [h 1,h 2,h 0,h 3]
    change z*Real.exp (∑ A : S,a A*(t (arrow 1) A : ℝ))*(z*Real.exp (∑ A : S,a A*(t (arrow 2) A : ℝ)))=
      z*Real.exp (∑ A : S,a A*(t (arrow 0) A : ℝ))*(z*Real.exp (∑ A : S,a A*(t (arrow 3) A : ℝ)))
    calc
      _ = z*z*Real.exp ((∑ A : S,a A*(t (arrow 1) A : ℝ))+(∑ A : S,a A*(t (arrow 2) A : ℝ))) := by rw [Real.exp_add]; ring
      _ = _ := by rw [he,Real.exp_add]; ring
  have h21 : (2:D)≠1 := by decide
  have h31 : (3:D)≠1 := by decide
  have h01 : (0:D)≠1 := by decide
  norm_num [p,h21,h31,h01] at hp

def skeleton (a : Arrows) (u v : V) : Bool := a u v || a v u
def collider (a : Arrows) (u v w : V) : Bool := (u != w) && a u v && a w v && !(skeleton a u w)
def sameClass (a b : Arrows) : Prop :=
  (∀ u v : V,skeleton a u v=skeleton b u v) ∧
  (∀ u v w : V,collider a u v w=collider b u v w)
instance (a b : Arrows) : Decidable (sameClass a b) :=
  instDecidableAnd (dp:=Fintype.decidableForallFintype) (dq:=Fintype.decidableForallFintype)

def pairIndex (u v : V) : Fin 6 :=
  if u.val=0 then if v.val=1 then 0 else if v.val=2 then 1 else 2
  else if u.val=1 then if v.val=2 then 3 else 4 else 5
def edgeLeft (i : Fin 6) : V :=
  if i.val<3 then 0 else if i.val<5 then 1 else 2
def edgeRight (i : Fin 6) : V :=
  if i.val=0 then 1 else if i.val=1 ∨ i.val=3 then 2 else 3

theorem pairIndex_correct (u v : V) (h : u<v) :
    edgeLeft (pairIndex u v)=u ∧ edgeRight (pairIndex u v)=v := by
  fin_cases u <;> fin_cases v <;> revert h <;> decide

def orient (d : D) (bits : Fin 6 → Bool) : Arrows := fun u v=>
  if u<v then skeleton (arrow (rep d)) u v && bits (pairIndex u v)
  else if v<u then skeleton (arrow (rep d)) u v && !(bits (pairIndex v u))
  else false

def readBits (a : Arrows) : Fin 6 → Bool := fun i=>a (edgeLeft i) (edgeRight i)

theorem orient_covers (d : D) (a : Arrows) (hsk : ∀ u v,skeleton a u v=skeleton (arrow (rep d)) u v)
    (hloop : ∀ u,a u u=false) (h2 : ∀ u v,¬(a u v=true ∧ a v u=true)) :
    orient d (readBits a)=a := by
  funext u v
  unfold orient
  split
  · rename_i h
    obtain ⟨hl,hr⟩ := pairIndex_correct u v h
    rw [← hsk u v]
    simp only [readBits,hl,hr,skeleton]
    cases a u v <;> simp
  · rename_i hn
    split
    · rename_i h
      obtain ⟨hl,hr⟩ := pairIndex_correct v u h
      rw [← hsk u v]
      simp only [readBits,hl,hr,skeleton]
      have hh := h2 u v
      cases huv : a u v <;> cases hvu : a v u <;> simp_all
    · rename_i h'
      have he : u=v := le_antisymm (le_of_not_gt h') (le_of_not_gt hn)
      subst v
      exact (hloop u).symm

theorem exact_orientation_enumeration (d : D) (bits : Fin 6 → Bool)
    (h : sameClass (orient d bits) (arrow (rep d))) :
    ∃ r : R,classOf r=d ∧ orient d bits=arrow r := by
  revert bits
  fin_cases d <;> decide

/-- Every acyclic orientation having the same skeleton and unshielded
colliders as the source class is one of the explicitly listed reps.
Class equivalence via skeleton/collider is the cited classical theorem. -/
theorem all_representatives (d : D) (a : Arrows) (h : sameClass a (arrow (rep d)))
    (ha : acyclic a) : ∃ r : R,classOf r=d ∧ a=arrow r := by
  have he := orient_covers d a h.1 ha.1 ha.2.1
  have hh : sameClass (orient d (readBits a)) (arrow (rep d)) := he.symm ▸ h
  obtain ⟨r,hr,he'⟩ := exact_orientation_enumeration d (readBits a) hh
  exact ⟨r,hr,he.symm.trans he'⟩

theorem sameSignature_trans {a b c : Arrows} (h : sameSignature a b) (h' : sameSignature b c) :
    sameSignature a c := fun A=>(h A).trans (h' A)
theorem sameSignature_refl (a : Arrows) : sameSignature a a := fun _=>rfl

/-- Every pair of source-event representatives has its cross-pieces
realized by one of those same ancestral representatives. -/
theorem meta_support (A : S) (r s : R) (hr : ancestral A r) (hs : ancestral A s) :
    ∃ q : R,ancestral A q ∧
      sameSignature (induced A (arrow q)) (induced A (arrow r)) ∧
      sameSignature (remainder A (arrow q)) (remainder A (arrow s)) := by
  rcases deterministic_factor A with hi|hj
  · exact ⟨s,hs,hi s r hs hr,sameSignature_refl _⟩
  · exact ⟨r,hr,sameSignature_refl _,hj r s hr hs⟩

def classEvent (A : S) (d : D) : Prop := ∃ r : R,classOf r=d ∧ ancestral A r
instance (A : S) (d : D) : Decidable (classEvent A d) := Fintype.decidableExistsFintype
def leftMatch (A : S) (a : Arrows) (d : D) : Prop :=
  ∃ r : R,classOf r=d ∧ ancestral A r ∧ sameSignature (induced A (arrow r)) a
def rightMatch (A : S) (b : Arrows) (d : D) : Prop :=
  ∃ r : R,classOf r=d ∧ ancestral A r ∧ sameSignature (remainder A (arrow r)) b
instance (A : S) (a : Arrows) (d : D) : Decidable (leftMatch A a d) := Fintype.decidableExistsFintype
instance (A : S) (b : Arrows) (d : D) : Decidable (rightMatch A b d) := Fintype.decidableExistsFintype

def event (A : S) : Finset D := univ.filter (classEvent A)
def leftEvent (A : S) (a : Arrows) : Finset D := (event A).filter (leftMatch A a)
def rightEvent (A : S) (b : Arrows) : Finset D := (event A).filter (rightMatch A b)
def jointEvent (A : S) (a b : Arrows) : Finset D := (leftEvent A a).filter (rightMatch A b)
def mass (w : D → ℝ) (E : Finset D) : ℝ := ∑ d∈E,w d

theorem constant_left (A : S) (a : Arrows) (h : inducedConstant A) :
    leftEvent A a=∅ ∨ leftEvent A a=event A := by
  classical
  by_cases hh : (leftEvent A a).Nonempty
  · obtain ⟨d,hd⟩ := hh
    obtain ⟨r,hr,ha,hmatch⟩ := (mem_filter.mp hd).2
    right
    ext j
    simp only [leftEvent,mem_filter]
    constructor
    · exact And.left
    · intro hj
      obtain ⟨s,he,hs⟩ := (mem_filter.mp hj).2
      exact ⟨hj,s,he,hs,sameSignature_trans (h s r hs ha) hmatch⟩
  · exact Or.inl (not_nonempty_iff_eq_empty.mp hh)

theorem constant_right (A : S) (b : Arrows) (h : remainderConstant A) :
    rightEvent A b=∅ ∨ rightEvent A b=event A := by
  classical
  by_cases hh : (rightEvent A b).Nonempty
  · obtain ⟨d,hd⟩ := hh
    obtain ⟨r,hr,ha,hmatch⟩ := (mem_filter.mp hd).2
    right
    ext j
    simp only [rightEvent,mem_filter]
    constructor
    · exact And.left
    · intro hj
      obtain ⟨s,he,hs⟩ := (mem_filter.mp hj).2
      exact ⟨hj,s,he,hs,sameSignature_trans (h s r hs ha) hmatch⟩
  · exact Or.inl (not_nonempty_iff_eq_empty.mp hh)

theorem joint_alt (A : S) (a b : Arrows) :
    jointEvent A a b=(rightEvent A b).filter (leftMatch A a) := by
  ext g
  simp [jointEvent,leftEvent,rightEvent,and_left_comm,and_comm]

/-- Actual finite conditional-independence identity on equivalence
classes, not on a uniform weighting of representatives. -/
theorem conditional_independence (w : D → ℝ) (A : S) (a b : Arrows) :
    mass w (jointEvent A a b)*mass w (event A)=mass w (leftEvent A a)*mass w (rightEvent A b) := by
  rcases deterministic_factor A with hA|hB
  · rcases constant_left A a hA with he|he
    · simp [jointEvent,he,mass]
    · simp [jointEvent,he,rightEvent,mul_comm]
  · rw [joint_alt]
    rcases constant_right A b hB with he|he
    · simp [he,mass]
    · simp [he,leftEvent]

theorem p_pos (d : D) : 0<p d := by fin_cases d <;> norm_num [p]
theorem p_sum : ∑ d : D,p d=1 := by simp [Fin.sum_univ_succ,p]; norm_num
theorem source_counterexample :
    (∀ d : D,0<p d) ∧ (∑ d : D,p d=1) ∧
    (∀ A a b,mass p (jointEvent A a b)*mass p (event A)=mass p (leftEvent A a)*mass p (rightEvent A b)) ∧
    ¬∃ (a : S→ℝ) (z : ℝ),∀ d : D,p d=z*Real.exp (∑ A : S,a A*(t (arrow (rep d)) A : ℝ)) := by
  refine ⟨p_pos,p_sum,conditional_independence p,?_⟩
  rintro ⟨a,z,h⟩
  exact exponential_obstruction a z h


theorem masks_cover_all_subsets (f : V→Bool) : ∃ A : S,∀ v : V,mem A v=f v := by
  revert f
  decide

theorem listed_representatives_correct (r : R) :
    sameClass (arrow r) (arrow (rep (classOf r))) := by fin_cases r <;> decide

theorem both_matches_same_representative (A : S) (a b : Arrows) (d : D)
    (ha : leftMatch A a d) (hb : rightMatch A b d) :
    ∃ r : R,classOf r=d ∧ ancestral A r ∧
      sameSignature (induced A (arrow r)) a ∧ sameSignature (remainder A (arrow r)) b := by
  obtain ⟨r,hr,hra,hri⟩ := ha
  obtain ⟨s,hs,hsa,hsr⟩ := hb
  exact ⟨r,hr,hra,hri,sameSignature_trans (factor_invariant A r s (hr.trans hs.symm) hra hsa).2 hsr⟩
#print axioms representatives_acyclic
#print axioms representative_signature_exact
#print axioms remainder_acyclic
#print axioms factor_invariant
#print axioms deterministic_factor
#print axioms dclique_parallelogram
#print axioms exponential_obstruction
#print axioms pairIndex_correct
#print axioms orient_covers
#print axioms exact_orientation_enumeration
#print axioms all_representatives
#print axioms sameSignature_trans
#print axioms sameSignature_refl
#print axioms meta_support
#print axioms constant_left
#print axioms constant_right
#print axioms joint_alt
#print axioms conditional_independence
#print axioms p_pos
#print axioms p_sum
#print axioms source_counterexample
#print axioms masks_cover_all_subsets
#print axioms listed_representatives_correct
#print axioms both_matches_same_representative
end DirectedMarkovFour



