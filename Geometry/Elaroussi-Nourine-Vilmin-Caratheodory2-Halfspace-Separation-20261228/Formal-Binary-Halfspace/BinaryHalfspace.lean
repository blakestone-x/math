/- Actual depth-one binary convex hull and singleton-seeded halfspace separation reduction.
Elaroussi–Nourine–Vilmin MFCS 2024 Open Problem 34, abstract Caratheodory-two scope.
Closure axioms, anti-exchange, JHC, exact C2, literal SAT clauses and finite rule enumeration.
Complexity classes and standard 3SAT normalization/hardness remain mathematics; no graph convexity claim. -/
import Mathlib.Tactic
import Mathlib.Data.Set.Lattice
import Mathlib.Data.Set.Finite.Basic

namespace BinaryHalfspace

variable {P Q : Type*} (rule : P → P → Q → Prop)

def hull (S : Set (P ⊕ Q)) : Set (P ⊕ Q) :=
  S ∪ {x | ∃ u v q, x=Sum.inr q ∧ rule u v q ∧ Sum.inl u ∈ S ∧ Sum.inl v ∈ S}

theorem hull_extensive (S : Set (P ⊕ Q)) : S ⊆ hull rule S := fun _ h => Or.inl h

theorem hull_mono {S T : Set (P ⊕ Q)} (h : S ⊆ T) : hull rule S ⊆ hull rule T := by
  rintro x (hx|⟨u,v,q,rfl,hr,hu,hv⟩)
  · exact Or.inl (h hx)
  · exact Or.inr ⟨u,v,q,rfl,hr,h hu,h hv⟩

theorem hull_input_iff (S : Set (P ⊕ Q)) (u : P) :
    Sum.inl u ∈ hull rule S ↔ Sum.inl u ∈ S := by
  constructor
  · rintro (h|⟨a,b,q,hq,_,_,_⟩)
    · exact h
    · cases hq
  · exact fun h => Or.inl h

theorem hull_idempotent (S : Set (P ⊕ Q)) : hull rule (hull rule S)=hull rule S := by
  apply Set.Subset.antisymm _ (hull_extensive rule _)
  rintro x (hx|⟨u,v,q,rfl,hr,hu,hv⟩)
  · exact hx
  · exact Or.inr ⟨u,v,q,rfl,hr,(hull_input_iff rule S u).mp hu,(hull_input_iff rule S v).mp hv⟩

theorem hull_empty : hull rule ∅ = ∅ := by
  ext x; constructor
  · rintro (h|⟨u,v,q,_,_,hu,_⟩) <;> contradiction
  · intro h; contradiction

def Closed (S : Set (P ⊕ Q)) : Prop := hull rule S=S

theorem closed_iff (S : Set (P ⊕ Q)) :
    Closed rule S ↔ ∀ u v q, rule u v q → Sum.inl u ∈ S → Sum.inl v ∈ S → Sum.inr q ∈ S := by
  constructor
  · intro h u v q hr hu hv
    rw [← h]
    exact Or.inr ⟨u,v,q,rfl,hr,hu,hv⟩
  · intro h
    apply Set.Subset.antisymm _ (hull_extensive rule S)
    rintro x (hx|⟨u,v,q,rfl,hr,hu,hv⟩)
    · exact hx
    · exact h u v q hr hu hv

theorem hull_singleton (hne : ∀ u v q, rule u v q → u≠v) (x : P ⊕ Q) :
    hull rule {x}={x} := by
  apply Set.Subset.antisymm _ (hull_extensive rule _)
  rintro y (hy|⟨u,v,q,rfl,hr,hu,hv⟩)
  · exact hy
  · exfalso
    have he : (Sum.inl u : P ⊕ Q)=Sum.inl v :=
      (Set.mem_singleton_iff.mp hu).trans (Set.mem_singleton_iff.mp hv).symm
    exact hne u v q hr (Sum.inl.inj he)

theorem caratheodory_two (S : Set (P ⊕ Q)) (x : P ⊕ Q) (hx : x ∈ hull rule S) :
    ∃ T : Finset (P ⊕ Q), (↑T : Set (P ⊕ Q)) ⊆ S ∧ T.card ≤ 2 ∧ x ∈ hull rule ↑T := by
  classical
  rcases hx with h|⟨u,v,q,rfl,hr,hu,hv⟩
  · exact ⟨{x},by simpa,by simp,Or.inl (by simp)⟩
  · refine ⟨{Sum.inl u,Sum.inl v},?_,?_,Or.inr ⟨u,v,q,rfl,hr,by simp,by simp⟩⟩
    · intro x hx
      simp only [Finset.coe_insert,Finset.coe_singleton,Set.mem_insert_iff,Set.mem_singleton_iff] at hx
      rcases hx with rfl|rfl <;> assumption
    · exact Finset.card_insert_le _ _ |>.trans (by simp)

theorem caratheodory_not_one (hne : ∀ u v q, rule u v q → u≠v)
    (hex : ∃ u v q, rule u v q) :
    ∃ S : Set (P ⊕ Q), ∃ x ∈ hull rule S,
      ∀ y∈S, x ∉ hull rule {y} := by
  obtain ⟨u,v,q,hr⟩ := hex
  refine ⟨{Sum.inl u,Sum.inl v},Sum.inr q,Or.inr ⟨u,v,q,rfl,hr,by simp,by simp⟩,?_⟩
  intro y hy
  rw [hull_singleton rule hne]
  rcases hy with h|h
  · simp_all
  · simp_all

theorem anti_exchange (S : Set (P ⊕ Q)) (hS : Closed rule S) {x y : P ⊕ Q}
    (hx : x∉S) (hy : y∉S) (hxy : x≠y) (h : y ∈ hull rule (insert x S)) :
    x ∉ hull rule (insert y S) := by
  rcases h with hh|⟨u,v,q,rfl,hr,hu,hv⟩
  · rcases hh with hh|hh
    · exact (hxy hh.symm).elim
    · contradiction
  · have hnew : Sum.inl u = x ∨ Sum.inl v = x := by
      by_contra! hh
      have hu' : Sum.inl u ∈ S := hu.resolve_left hh.1
      have hv' : Sum.inl v ∈ S := hv.resolve_left hh.2
      exact hy ((closed_iff rule S).mp hS u v q hr hu' hv')
    rcases hnew with he|he
    · rw [← he,hull_input_iff]
      intro hh; rcases hh with hh|hh
      · cases hh
      · exact hx (he ▸ hh)
    · rw [← he,hull_input_iff]
      intro hh; rcases hh with hh|hh
      · cases hh
      · exact hx (he ▸ hh)

theorem join_hull_commutative (A B : Set (P ⊕ Q)) (ha : A.Nonempty) (hb : B.Nonempty)
    (hA : Closed rule A) (hB : Closed rule B) :
    hull rule (A∪B) = {x | ∃ a∈A, ∃ b∈B, x ∈ hull rule {a,b}} := by
  ext x
  constructor
  · rintro (hx|⟨u,v,q,rfl,hr,hu,hv⟩)
    · rcases hx with hx|hx
      · obtain ⟨b,hb⟩ := hb
        exact ⟨x,hx,b,hb,Or.inl (by simp)⟩
      · obtain ⟨a,ha⟩ := ha
        exact ⟨a,ha,x,hx,Or.inl (by simp)⟩
    · rcases hu with hu|hu <;> rcases hv with hv|hv
      · obtain ⟨b,hb⟩ := hb
        have hx := (closed_iff rule A).mp hA u v q hr hu hv
        exact ⟨Sum.inr q,hx,b,hb,Or.inl (by simp)⟩
      · exact ⟨Sum.inl u,hu,Sum.inl v,hv,Or.inr ⟨u,v,q,rfl,hr,by simp,by simp⟩⟩
      · exact ⟨Sum.inl v,hv,Sum.inl u,hu,Or.inr ⟨u,v,q,rfl,hr,by simp,by simp⟩⟩
      · obtain ⟨a,ha⟩ := ha
        have hx := (closed_iff rule B).mp hB u v q hr hu hv
        exact ⟨a,ha,Sum.inr q,hx,Or.inl (by simp)⟩
  · rintro ⟨a,ha,b,hb,hx⟩
    apply hull_mono rule _ hx
    intro z hz
    rcases hz with rfl|rfl
    · exact Or.inl ha
    · exact Or.inr hb

def Valid (col : P ⊕ Q → Bool) : Prop :=
  ∀ u v q, rule u v q → col (Sum.inl u)=col (Sum.inl v) → col (Sum.inr q)=col (Sum.inl u)

def Halfspace (H : Set (P ⊕ Q)) : Prop := Closed rule H ∧ Closed rule Hᶜ

theorem valid_iff_halfspace (col : P ⊕ Q → Bool) :
    Valid rule col ↔ Halfspace rule {x | col x=true} := by
  unfold Valid Halfspace
  rw [closed_iff,closed_iff]
  constructor
  · intro h
    constructor
    · intro u v q hr hu hv
      exact (h u v q hr (hu.trans hv.symm)).trans hu
    · intro u v q hr hu hv
      change col (Sum.inl u) ≠ true at hu
      change col (Sum.inl v) ≠ true at hv
      change col (Sum.inr q) ≠ true
      have he : col (Sum.inl u)=col (Sum.inl v) := by
        cases h1 : col (Sum.inl u) <;> cases h2 : col (Sum.inl v) <;> simp_all
      rw [h u v q hr he]
      exact hu
  · rintro ⟨h1,h0⟩ u v q hr he
    cases hu : col (Sum.inl u)
    · have hq := h0 u v q hr (by simp [hu]) (by simp [← he,hu])
      change col (Sum.inr q) ≠ true at hq
      cases hq' : col (Sum.inr q) <;> simp_all
    · exact h1 u v q hr hu (he.symm.trans hu)

theorem separation_iff_valid (a b : P ⊕ Q) :
    (∃ H : Set (P ⊕ Q), Halfspace rule H ∧ a∈H ∧ b∉H) ↔
    ∃ col : P ⊕ Q → Bool, Valid rule col ∧ col a=true ∧ col b=false := by
  classical
  constructor
  · rintro ⟨H,hH,ha,hb⟩
    let col : P ⊕ Q → Bool := fun x => decide (x∈H)
    have he : {x | col x=true}=H := by ext x; simp [col]
    refine ⟨col,?_,by simp [col,ha],by simp [col,hb]⟩
    apply (valid_iff_halfspace rule col).mpr
    rwa [he]
  · rintro ⟨col,hcol,ha,hb⟩
    exact ⟨{x | col x=true},(valid_iff_halfspace rule col).mp hcol,ha,by simp [hb]⟩


section SAT
variable {I J : Type*}
inductive Anchor
| t1 | t2 | f1 | f2
deriving DecidableEq,Fintype
open Anchor

abbrev Input (I : Type*) := Anchor ⊕ (I × Bool)
abbrev Sink (J : Type*) := Bool ⊕ J

def literal (i : I × Bool) : Input I := Sum.inr i
def negate (i : I × Bool) : I × Bool := (i.1,!i.2)

structure Clause (I : Type*) where
  l1 : I × Bool
  l2 : I × Bool
  l3 : I × Bool

def evalLit (val : I → Bool) (l : I × Bool) : Bool :=
  if l.2 then val l.1 else !(val l.1)

def Sat (form : J → Clause I) (val : I → Bool) : Prop :=
  ∀ j, evalLit val (form j).l1=true ∨ evalLit val (form j).l2=true ∨ evalLit val (form j).l3=true

inductive SATRule (form : J → Clause I) : Input I → Input I → Sink J → Prop
| anchor1 (s : Bool) : SATRule form (Sum.inl t1) (Sum.inl f1) (Sum.inl s)
| anchor2 (s : Bool) : SATRule form (Sum.inl t1) (Sum.inl f2) (Sum.inl s)
| anchor3 (s : Bool) : SATRule form (Sum.inl t2) (Sum.inl f1) (Sum.inl s)
| pos : SATRule form (Sum.inl t1) (Sum.inl t2) (Sum.inl true)
| neg : SATRule form (Sum.inl f1) (Sum.inl f2) (Sum.inl false)
| varRule (i : I) (s : Bool) : SATRule form (literal (i,true)) (literal (i,false)) (Sum.inl s)
| clause1 (j : J) : SATRule form (literal (form j).l1) (literal (form j).l2) (Sum.inr j)
| clause2 (j : J) : SATRule form (literal (negate (form j).l3)) (Sum.inl t1) (Sum.inr j)

theorem SATRule_distinct (form : J → Clause I)
    (h : ∀ j,(form j).l1.1 ≠ (form j).l2.1) :
    ∀ u v q,SATRule form u v q → u≠v := by
  intro u v q hr
  cases hr <;> simp [literal,negate]
  exact fun he => h _ (congrArg Prod.fst he)

def seedTrue : Input I ⊕ Sink J := Sum.inr (Sum.inl true)
def seedFalse : Input I ⊕ Sink J := Sum.inr (Sum.inl false)

theorem seed_distinct : (seedTrue : Input I ⊕ Sink J) ≠ seedFalse := by
  simp [seedTrue,seedFalse]

theorem SATRule_nonempty (form : J → Clause I) : ∃ u v q,SATRule form u v q :=
  ⟨_,_,_,.pos⟩

theorem opposite_pair (form : J → Clause I) (col : Input I ⊕ Sink J → Bool)
    (hv : Valid (SATRule form) col) (ht : col seedTrue=true) (hf : col seedFalse=false)
    (u v : Input I) (h1 : SATRule form u v (Sum.inl true))
    (h0 : SATRule form u v (Sum.inl false)) : col (Sum.inl u) ≠ col (Sum.inl v) := by
  intro he
  have h1' := hv u v _ h1 he
  have h0' := hv u v _ h0 he
  change col seedTrue = _ at h1'
  change col seedFalse = _ at h0'
  exact Bool.noConfusion ((ht.symm.trans h1').trans (h0'.symm.trans hf))

theorem anchor_colors (form : J → Clause I) (col : Input I ⊕ Sink J → Bool)
    (hv : Valid (SATRule form) col) (ht : col seedTrue=true) (hf : col seedFalse=false) :
    col (Sum.inl (Sum.inl t1))=true ∧ col (Sum.inl (Sum.inl t2))=true ∧
    col (Sum.inl (Sum.inl f1))=false ∧ col (Sum.inl (Sum.inl f2))=false := by
  have h1 := opposite_pair form col hv ht hf _ _ (.anchor1 true) (.anchor1 false)
  have h2 := opposite_pair form col hv ht hf _ _ (.anchor2 true) (.anchor2 false)
  have h3 := opposite_pair form col hv ht hf _ _ (.anchor3 true) (.anchor3 false)
  have he1 : col (Sum.inl (Sum.inl t1)) = col (Sum.inl (Sum.inl t2)) := by
    cases e1 : col (Sum.inl (Sum.inl t1)) <;> cases e2 : col (Sum.inl (Sum.inl t2)) <;>
      cases e3 : col (Sum.inl (Sum.inl f1)) <;> simp_all
  have he2 : col (Sum.inl (Sum.inl f1)) = col (Sum.inl (Sum.inl f2)) := by
    cases e1 : col (Sum.inl (Sum.inl t1)) <;> cases e2 : col (Sum.inl (Sum.inl f1)) <;>
      cases e3 : col (Sum.inl (Sum.inl f2)) <;> simp_all
  have hp := hv _ _ _ SATRule.pos he1
  have hn := hv _ _ _ SATRule.neg he2
  change col seedTrue = _ at hp
  change col seedFalse = _ at hn
  exact ⟨hp.symm.trans ht,he1.symm.trans (hp.symm.trans ht),hn.symm.trans hf,he2.symm.trans (hn.symm.trans hf)⟩

def extract (col : Input I ⊕ Sink J → Bool) (i : I) : Bool := col (Sum.inl (literal (i,true)))

theorem literal_colors (form : J → Clause I) (col : Input I ⊕ Sink J → Bool)
    (hv : Valid (SATRule form) col) (ht : col seedTrue=true) (hf : col seedFalse=false)
    (l : I × Bool) : col (Sum.inl (literal l)) = evalLit (extract col) l := by
  rcases l with ⟨i,b⟩
  cases b
  · have h := opposite_pair form col hv ht hf _ _ (.varRule i true) (.varRule i false)
    change col (Sum.inl (literal (i,false))) = !(col (Sum.inl (literal (i,true))))
    cases h1 : col (Sum.inl (literal (i,true))) <;> cases h2 : col (Sum.inl (literal (i,false))) <;> simp_all
  · rfl

theorem eval_negate (val : I → Bool) (l : I × Bool) :
    evalLit val (negate l) = !evalLit val l := by
  rcases l with ⟨i,b⟩; cases b <;> simp [evalLit,negate]

theorem valid_implies_sat (form : J → Clause I) (col : Input I ⊕ Sink J → Bool)
    (hv : Valid (SATRule form) col) (ht : col seedTrue=true) (hf : col seedFalse=false) :
    Sat form (extract col) := by
  intro j
  by_contra! hs
  have ha := (anchor_colors form col hv ht hf).1
  have h1 := literal_colors form col hv ht hf (form j).l1
  have h2 := literal_colors form col hv ht hf (form j).l2
  have h3 := literal_colors form col hv ht hf (negate (form j).l3)
  rw [eval_negate] at h3
  have e1 : col (Sum.inl (literal (form j).l1))=false := by rw [h1]; simpa using hs.1
  have e2 : col (Sum.inl (literal (form j).l2))=false := by rw [h2]; simpa using hs.2.1
  have e3 : col (Sum.inl (literal (negate (form j).l3)))=true := by rw [h3]; simpa using hs.2.2
  have hq1 := hv _ _ _ (.clause1 j) (e1.trans e2.symm)
  have hq2 := hv _ _ _ (.clause2 j) (e3.trans ha.symm)
  exact Bool.noConfusion (e1.symm.trans (hq1.symm.trans (hq2.trans e3)))

def anchorVal : Anchor → Bool
| t1 | t2 => true
| f1 | f2 => false

def clauseVal (val : I → Bool) (c : Clause I) : Bool :=
  if evalLit val c.l1=false ∧ evalLit val c.l2=false then false else true

def encode (form : J → Clause I) (val : I → Bool) : Input I ⊕ Sink J → Bool
| Sum.inl (Sum.inl a) => anchorVal a
| Sum.inl (Sum.inr l) => evalLit val l
| Sum.inr (Sum.inl b) => b
| Sum.inr (Sum.inr j) => clauseVal val (form j)

theorem clause_val_valid (val : I → Bool) (c : Clause I)
    (hs : evalLit val c.l1=true ∨ evalLit val c.l2=true ∨ evalLit val c.l3=true) :
    (evalLit val c.l1=evalLit val c.l2 → clauseVal val c=evalLit val c.l1) ∧
    (evalLit val (negate c.l3)=true → clauseVal val c=evalLit val (negate c.l3)) := by
  rw [eval_negate]
  cases h1 : evalLit val c.l1 <;> cases h2 : evalLit val c.l2 <;>
    cases h3 : evalLit val c.l3 <;> simp_all [clauseVal]

theorem sat_implies_valid (form : J → Clause I) (val : I → Bool) (hs : Sat form val) :
    Valid (SATRule form) (encode form val) := by
  intro u v q hr
  cases hr with
  | anchor1 | anchor2 | anchor3 => simp [encode,anchorVal]
  | pos | neg => simp [encode,anchorVal]
  | varRule i s => cases h : val i <;> simp [encode,literal,evalLit,h]
  | clause1 j => exact (clause_val_valid val (form j) (hs j)).1
  | clause2 j => exact (clause_val_valid val (form j) (hs j)).2

theorem exact_sat_halfspace_iff (form : J → Clause I) :
    (∃ H : Set (Input I ⊕ Sink J), Halfspace (SATRule form) H ∧ seedTrue ∈ H ∧ seedFalse ∉ H) ↔
    ∃ val : I → Bool, Sat form val := by
  rw [separation_iff_valid]
  constructor
  · rintro ⟨col,hv,ht,hf⟩
    exact ⟨extract col,valid_implies_sat form col hv ht hf⟩
  · rintro ⟨val,hs⟩
    exact ⟨encode form val,sat_implies_valid form val hs,rfl,rfl⟩


section FiniteRepresentation
variable [Fintype I] [Fintype J]
abbrev RuleTriple (I J : Type*) := Input I × Input I × Sink J

def anchors : List (RuleTriple I J) :=
  [(Sum.inl t1,Sum.inl f1,Sum.inl true),(Sum.inl t1,Sum.inl f1,Sum.inl false),
   (Sum.inl t1,Sum.inl f2,Sum.inl true),(Sum.inl t1,Sum.inl f2,Sum.inl false),
   (Sum.inl t2,Sum.inl f1,Sum.inl true),(Sum.inl t2,Sum.inl f1,Sum.inl false),
   (Sum.inl t1,Sum.inl t2,Sum.inl true),(Sum.inl f1,Sum.inl f2,Sum.inl false)]

def vars (i : I) : List (RuleTriple I J) :=
  [(literal (i,true),literal (i,false),Sum.inl true),(literal (i,true),literal (i,false),Sum.inl false)]

def clauseRules (form : J → Clause I) (j : J) : List (RuleTriple I J) :=
  [(literal (form j).l1,literal (form j).l2,Sum.inr j),
    (literal (negate (form j).l3),Sum.inl t1,Sum.inr j)]

noncomputable def ruleList (form : J → Clause I) : List (RuleTriple I J) :=
  anchors ++ (Finset.univ : Finset I).toList.flatMap vars ++
    (Finset.univ : Finset J).toList.flatMap (clauseRules form)

theorem ruleList_length (form : J → Clause I) :
    (ruleList form).length = 8+2*Fintype.card I+2*Fintype.card J := by
  have h (l : List I) : (l.flatMap (vars (J := J))).length=2*l.length := by
    induction l with
    | nil => simp
    | cons i l ih => simp [vars,ih]; omega
  have h' (l : List J) : (l.flatMap (clauseRules form)).length=2*l.length := by
    induction l with
    | nil => simp
    | cons j l ih => simp [clauseRules,ih]; omega
  simp [ruleList,anchors,h,h']; omega

theorem ruleList_exact (form : J → Clause I) (u v : Input I) (q : Sink J) :
    (u,v,q) ∈ ruleList form ↔ SATRule form u v q := by
  classical
  constructor
  · intro h
    simp only [ruleList,List.mem_append,List.mem_flatMap,Finset.mem_toList,Finset.mem_univ,true_and] at h
    rcases h with (h|⟨i,hi⟩)|⟨j,hj⟩
    · simp [anchors] at h
      rcases h with h|h|h|h|h|h|h|h <;> rcases h with ⟨rfl,rfl,rfl⟩
      · exact .anchor1 true
      · exact .anchor1 false
      · exact .anchor2 true
      · exact .anchor2 false
      · exact .anchor3 true
      · exact .anchor3 false
      · exact .pos
      · exact .neg
    · simp [vars] at hi
      rcases hi with hi|hi <;> rcases hi with ⟨rfl,rfl,rfl⟩
      · exact .varRule i true
      · exact .varRule i false
    · simp [clauseRules] at hj
      rcases hj with hj|hj <;> rcases hj with ⟨rfl,rfl,rfl⟩
      · exact .clause1 j
      · exact .clause2 j
  · intro h
    cases h <;> simp [ruleList,anchors,vars,clauseRules]
    all_goals grind

theorem ground_card :
    Fintype.card (Input I ⊕ Sink J) = 6+2*Fintype.card I+Fintype.card J := by
  have ha : Fintype.card Anchor=4 := by decide
  simp [Input,Sink,Fintype.card_sum,Fintype.card_prod,ha]; omega

end FiniteRepresentation
end SAT
end BinaryHalfspace

#print axioms BinaryHalfspace.hull
#print axioms BinaryHalfspace.hull_extensive
#print axioms BinaryHalfspace.hull_mono
#print axioms BinaryHalfspace.hull_input_iff
#print axioms BinaryHalfspace.hull_idempotent
#print axioms BinaryHalfspace.hull_empty
#print axioms BinaryHalfspace.Closed
#print axioms BinaryHalfspace.closed_iff
#print axioms BinaryHalfspace.hull_singleton
#print axioms BinaryHalfspace.caratheodory_two
#print axioms BinaryHalfspace.caratheodory_not_one
#print axioms BinaryHalfspace.anti_exchange
#print axioms BinaryHalfspace.join_hull_commutative
#print axioms BinaryHalfspace.Valid
#print axioms BinaryHalfspace.Halfspace
#print axioms BinaryHalfspace.valid_iff_halfspace
#print axioms BinaryHalfspace.separation_iff_valid
#print axioms BinaryHalfspace.Anchor
#print axioms BinaryHalfspace.Input
#print axioms BinaryHalfspace.Sink
#print axioms BinaryHalfspace.literal
#print axioms BinaryHalfspace.negate
#print axioms BinaryHalfspace.Clause
#print axioms BinaryHalfspace.evalLit
#print axioms BinaryHalfspace.Sat
#print axioms BinaryHalfspace.SATRule
#print axioms BinaryHalfspace.SATRule_distinct
#print axioms BinaryHalfspace.seedTrue
#print axioms BinaryHalfspace.seedFalse
#print axioms BinaryHalfspace.seed_distinct
#print axioms BinaryHalfspace.SATRule_nonempty
#print axioms BinaryHalfspace.opposite_pair
#print axioms BinaryHalfspace.anchor_colors
#print axioms BinaryHalfspace.extract
#print axioms BinaryHalfspace.literal_colors
#print axioms BinaryHalfspace.eval_negate
#print axioms BinaryHalfspace.valid_implies_sat
#print axioms BinaryHalfspace.anchorVal
#print axioms BinaryHalfspace.clauseVal
#print axioms BinaryHalfspace.encode
#print axioms BinaryHalfspace.clause_val_valid
#print axioms BinaryHalfspace.sat_implies_valid
#print axioms BinaryHalfspace.exact_sat_halfspace_iff
#print axioms BinaryHalfspace.RuleTriple
#print axioms BinaryHalfspace.anchors
#print axioms BinaryHalfspace.vars
#print axioms BinaryHalfspace.clauseRules
#print axioms BinaryHalfspace.ruleList
#print axioms BinaryHalfspace.ruleList_length
#print axioms BinaryHalfspace.ruleList_exact
#print axioms BinaryHalfspace.ground_card
