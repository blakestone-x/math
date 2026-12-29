import Counting
namespace Pak
open Step
open scoped BigOperators

def shift (dx dy dz:ℤ) (p:Point):Point:=(px p+dx,py p+dy,pz p+dz)

theorem shift_injective (dx dy dz:ℤ):Function.Injective (shift dx dy dz) := by
  intro p q h
  rcases p with ⟨x,y,z⟩; rcases q with ⟨a,b,c⟩
  simp [shift,px,py,pz] at h ⊢
  exact h

theorem shift_move (dx dy dz:ℤ) (p:Point) (s:Step):
    shift dx dy dz (move p s)=move (shift dx dy dz p) s := by
  cases s <;> simp [shift,move,px,py,pz] <;> ring

theorem shift_endpoint (dx dy dz:ℤ) (p:Point) (l:List Step):
    shift dx dy dz (endpoint p l)=endpoint (shift dx dy dz p) l := by
  induction l generalizing p with
  | nil=>rfl
  | cons s l ih=>simp only [endpoint,ih,shift_move]

theorem shift_vertices (dx dy dz:ℤ) (p:Point) (l:List Step):
    (vertices p l).map (shift dx dy dz)=vertices (shift dx dy dz p) l := by
  induction l generalizing p with
  | nil=>rfl
  | cons s l ih=>simp only [vertices,List.map_cons,ih,shift_move]

theorem shift_shortest (dx dy dz:ℤ) (p q:Point) (l:List Step):
    shortest (shift dx dy dz p) (shift dx dy dz q) l ↔ shortest p q l := by
  unfold shortest
  rw [←shift_endpoint,(shift_injective dx dy dz).eq_iff]
  simp [shift,px,py,pz]

theorem shift_disjoint (dx dy dz:ℤ) (p q:Point) (l m:List Step):
    DisjointRoutes (shift dx dy dz p) l (shift dx dy dz q) m ↔ DisjointRoutes p l q m := by
  unfold DisjointRoutes
  rw [←shift_vertices,←shift_vertices]
  constructor
  · intro h v hv hm
    exact h _ (List.mem_map.mpr ⟨v,hv,rfl⟩) (List.mem_map.mpr ⟨v,hm,rfl⟩)
  · intro h v hv hm
    obtain ⟨a,ha,rfl⟩:=List.mem_map.mp hv
    obtain ⟨b,hb,he⟩:=List.mem_map.mp hm
    have hab:=shift_injective dx dy dz he
    subst b
    exact h a ha hb

def PosPt (p:Point):Prop:=0<px p ∧ 0<py p ∧ 0<pz p

theorem positive_step_preserves (p:Point) (s:Step) (hp:PosPt p) (hs:Positive s):
    PosPt (move p s) := by
  rcases hs with rfl|rfl|rfl <;> simp [PosPt,move,px,py,pz] at hp ⊢ <;> omega

theorem positive_walk_vertices (p:Point) (l:List Step) (hp:PosPt p)
    (hl:∀ s∈l,Positive s) (q:Point) (hq:q∈vertices p l):PosPt q := by
  induction l generalizing p with
  | nil=>simp [vertices] at hq; subst q; exact hp
  | cons s l ih=>
    rcases List.mem_cons.mp hq with he|hm
    · subst q; exact hp
    · exact ih (move p s) (positive_step_preserves p s hp (hl s (by simp)))
        (fun a ha=>hl a (List.mem_cons_of_mem _ ha)) hm

variable {H V:Type*} (L:Layout H V)
theorem endpoint_monotone (p:PairId L):
    px (start L p)≤px (finish L p) ∧ py (start L p)≤py (finish L p) ∧ pz (start L p)≤pz (finish L p) := by
  cases p <;> simp [start,finish,hStart,hEnd,vStart,vEnd,hBlockStart,hBlockEnd,vBlockStart,vBlockEnd,px,py,pz]

variable [Fintype H] [DecidableEq H] [Fintype V] [DecidableEq V]

def shiftX :ℤ := (∑ p:PairId L,(px (start L p)).natAbs : ℕ)+1
def shiftY :ℤ := (∑ p:PairId L,(py (start L p)).natAbs : ℕ)+1

omit [DecidableEq H] [DecidableEq V] in theorem shiftX_pos (p:PairId L):0<px (start L p)+shiftX L := by
  have hh:(px (start L p)).natAbs≤∑ q:PairId L,(px (start L q)).natAbs :=
    Finset.single_le_sum (f:=fun q:PairId L=>(px (start L q)).natAbs) (fun i hi=>Nat.zero_le _) (Finset.mem_univ p)
  unfold shiftX
  omega
omit [DecidableEq H] [DecidableEq V] in theorem shiftY_pos (p:PairId L):0<py (start L p)+shiftY L := by
  have hh:(py (start L p)).natAbs≤∑ q:PairId L,(py (start L q)).natAbs :=
    Finset.single_le_sum (f:=fun q:PairId L=>(py (start L q)).natAbs) (fun i hi=>Nat.zero_le _) (Finset.mem_univ p)
  unfold shiftY
  omega

def shiftedStart (p:PairId L):Point:=shift (shiftX L) (shiftY L) 3 (start L p)
def shiftedFinish (p:PairId L):Point:=shift (shiftX L) (shiftY L) 3 (finish L p)

omit [DecidableEq H] [DecidableEq V] in theorem shifted_start_positive (p:PairId L):PosPt (shiftedStart L p) := by
  exact ⟨shiftX_pos L p,shiftY_pos L p,by have h:=(endpoints_five_levels L p).1; change 0<pz (start L p)+3; omega⟩

omit [DecidableEq H] [DecidableEq V] in theorem shifted_endpoint_monotone (p:PairId L):
    px (shiftedStart L p)≤px (shiftedFinish L p) ∧ py (shiftedStart L p)≤py (shiftedFinish L p) ∧
      pz (shiftedStart L p)≤pz (shiftedFinish L p) := by
  simpa [shiftedStart,shiftedFinish,shift,px,py,pz] using endpoint_monotone L p

omit [DecidableEq H] [DecidableEq V] in theorem shifted_all_terminals_distinct : Function.Injective
    (fun p:PairId L × Bool=>if p.2 then shiftedFinish L p.1 else shiftedStart L p.1) := by
  intro p q h
  apply all_terminals_distinct L
  apply shift_injective (shiftX L) (shiftY L) 3
  cases p with
  | mk p b =>
    cases q with
    | mk q b' =>
      cases b <;> cases b' <;> simpa [terminal,shiftedStart,shiftedFinish] using h

omit [DecidableEq H] [DecidableEq V] in theorem shifted_five_levels (p:PairId L):
    1≤pz (shiftedStart L p) ∧ pz (shiftedStart L p)≤5 ∧ 1≤pz (shiftedFinish L p) ∧ pz (shiftedFinish L p)≤5 := by
  have h:=endpoints_five_levels L p
  change 1≤pz (start L p)+3 ∧ pz (start L p)+3≤5 ∧ 1≤pz (finish L p)+3 ∧ pz (finish L p)+3≤5
  omega

def PositiveCollection (c:PairId L→List Step):Prop:=
  (∀ p,shortest (shiftedStart L p) (shiftedFinish L p) (c p) ∧
    ∀ q∈vertices (shiftedStart L p) (c p),PosPt q) ∧
    ∀ p q,p≠q→DisjointRoutes (shiftedStart L p) (c p) (shiftedStart L q) (c q)

omit [DecidableEq H] [DecidableEq V] in theorem positive_collection_iff (c:PairId L→List Step):
    PositiveCollection L c ↔ ValidCollection L c := by
  constructor
  · intro h
    exact ⟨fun p=>(shift_shortest _ _ _ _ _ _).1 (h.1 p).1,
      fun p q hpq=>(shift_disjoint _ _ _ _ _ _ _).1 (h.2 p q hpq)⟩
  · intro h
    constructor
    · intro p
      have hshort:shortest (shiftedStart L p) (shiftedFinish L p) (c p):=(shift_shortest _ _ _ _ _ _).2 (h.1 p)
      obtain ⟨hx,hy,hz⟩:=shifted_endpoint_monotone L p
      exact ⟨hshort,positive_walk_vertices _ _ (shifted_start_positive L p) (shortest_monotone _ _ _ hshort hx hy hz)⟩
    · intro p q hpq
      exact (shift_disjoint _ _ _ _ _ _ _).2 (h.2 p q hpq)

def positiveCountEquiv :
    {S:Finset (H⊕V)//IndependentSet L S} ≃ {c:PairId L→List Step//PositiveCollection L c} :=
  (actualCountEquiv L).trans (Equiv.subtypeEquivRight (fun c=>(positive_collection_iff L c).symm))

theorem positiveCountEquality :
    Nat.card {S:Finset (H⊕V)//IndependentSet L S}=
      Nat.card {c:PairId L→List Step//PositiveCollection L c} := Nat.card_congr (positiveCountEquiv L)

end Pak

#print axioms Pak.shift
#print axioms Pak.shift_injective
#print axioms Pak.shift_move
#print axioms Pak.shift_endpoint
#print axioms Pak.shift_vertices
#print axioms Pak.shift_shortest
#print axioms Pak.shift_disjoint
#print axioms Pak.PosPt
#print axioms Pak.positive_step_preserves
#print axioms Pak.positive_walk_vertices
#print axioms Pak.endpoint_monotone
#print axioms Pak.shiftX
#print axioms Pak.shiftY
#print axioms Pak.shiftX_pos
#print axioms Pak.shiftY_pos
#print axioms Pak.shiftedStart
#print axioms Pak.shiftedFinish
#print axioms Pak.shifted_start_positive
#print axioms Pak.shifted_endpoint_monotone
#print axioms Pak.shifted_all_terminals_distinct
#print axioms Pak.shifted_five_levels
#print axioms Pak.PositiveCollection
#print axioms Pak.positive_collection_iff
#print axioms Pak.positiveCountEquiv
#print axioms Pak.positiveCountEquality
