import Mathlib.Data.List.Basic
import Mathlib.Data.Int.Basic
import Mathlib.Tactic
namespace Pak
abbrev Point:=ℤ × ℤ × ℤ
def px (p:Point):ℤ:=p.1
def py (p:Point):ℤ:=p.2.1
def pz (p:Point):ℤ:=p.2.2
inductive Step
| east | west | north | south | up | down
deriving DecidableEq
open Step
def move (p:Point) : Step→Point
| east=>(px p+1,py p,pz p)
| west=>(px p-1,py p,pz p)
| north=>(px p,py p+1,pz p)
| south=>(px p,py p-1,pz p)
| up=>(px p,py p,pz p+1)
| down=>(px p,py p,pz p-1)
def endpoint (p:Point):List Step→Point
| []=>p
| s::l=>endpoint (move p s) l
def vertices (p:Point):List Step→List Point
| []=>[p]
| s::l=>p::vertices (move p s) l
def potential (p:Point):ℤ:=px p+py p+pz p
def Positive (s:Step):Prop:=s=east ∨ s=north ∨ s=up
instance (s:Step):Decidable (Positive s):=by unfold Positive; infer_instance
def shortest (p q:Point) (l:List Step):Prop:=
  endpoint p l=q ∧ (l.length:ℤ)=|px q-px p|+|py q-py p|+|pz q-pz p|
theorem move_potential (p:Point) (s:Step):
    potential (move p s)=potential p+ (if Positive s then 1 else -1) := by
  cases s <;> simp [move,potential,Positive,px,py,pz] <;> ring
theorem potential_le (p:Point) (l:List Step):
    potential (endpoint p l)≤potential p+l.length := by
  induction l generalizing p with
  | nil=>simp [endpoint]
  | cons s l ih=>
    simp only [endpoint,List.length_cons,Nat.cast_succ]
    have h:=ih (move p s)
    rw [move_potential] at h
    split_ifs at h <;> omega
theorem equality_positive (p:Point) (l:List Step)
    (h:potential (endpoint p l)=potential p+l.length):∀ s∈l,Positive s := by
  induction l generalizing p with
  | nil=>simp
  | cons s l ih=>
    have hle:=potential_le (move p s) l
    rw [move_potential] at hle
    simp only [endpoint,List.length_cons,Nat.cast_succ] at h
    have hp:Positive s:=by
      by_contra hn
      rw [if_neg hn] at hle
      omega
    have he:potential (endpoint (move p s) l)=potential (move p s)+l.length:=by
      rw [move_potential,if_pos hp]; omega
    intro a ha
    rcases List.mem_cons.mp ha with rfl|ha
    · exact hp
    · exact ih _ he _ ha
theorem shortest_monotone (p q:Point) (l:List Step) (h:shortest p q l)
    (hx:px p≤px q) (hy:py p≤py q) (hz:pz p≤pz q):
    ∀ s∈l,Positive s := by
  apply equality_positive p l
  rw [h.1,h.2,abs_of_nonneg (sub_nonneg.mpr hx),abs_of_nonneg (sub_nonneg.mpr hy),abs_of_nonneg (sub_nonneg.mpr hz)]
  unfold potential
  ring
theorem endpoint_append (p:Point) (a b:List Step):
    endpoint p (a++b)=endpoint (endpoint p a) b := by
  induction a generalizing p with
  | nil=>rfl
  | cons s a ih=>exact ih (move p s)
theorem mem_vertices_start (p:Point) (l:List Step):p∈vertices p l := by cases l <;> simp [vertices]
theorem mem_vertices_append_iff (p:Point) (a b:List Step) (v:Point):
    v∈vertices p (a++b) ↔ v∈vertices p a ∨ v∈vertices (endpoint p a) b := by
  induction a generalizing p with
  | nil=>simp only [List.nil_append,vertices,endpoint,List.mem_singleton]; constructor
         · exact Or.inr
         · rintro (rfl|h); exact mem_vertices_start _ _; exact h
  | cons s a ih=>
    simp only [List.cons_append,vertices,endpoint,List.mem_cons,ih]
    tauto
theorem endpoint_mem (p:Point) (l:List Step):endpoint p l∈vertices p l := by
  induction l generalizing p with
  | nil=>simp [endpoint,vertices]
  | cons s l ih=>exact List.mem_cons_of_mem _ (ih _)
def countDir (s:Step) (l:List Step):ℕ:=l.count s
theorem pos_endpoint_counts (p:Point) (l:List Step) (h:∀ s∈l, Positive s):
    endpoint p l=(px p+countDir east l,py p+countDir north l,pz p+countDir up l) := by
  induction l generalizing p with
  | nil=>rcases p with ⟨x,y,z⟩; simp [endpoint,countDir,px,py,pz]
  | cons s l ih=>
    have hs:=h s (by simp)
    have htl:∀ s∈l,Positive s:=fun a ha=>h a (List.mem_cons_of_mem _ ha)
    rcases hs with rfl|rfl|rfl <;> simp [endpoint,ih _ htl,move,countDir,px,py,pz] <;> ring
theorem horizontal_positive (a b y z:ℤ) (hab:a≤b) (l:List Step)
    (h:shortest (a,y,z) (b,y,z+2) l):
    (∀ s∈l,s=east ∨ s=up) ∧ countDir up l=2 ∧ (countDir east l:ℤ)=b-a := by
  have hp:=shortest_monotone (a,y,z) (b,y,z+2) l h hab (by rfl) (by simp [pz])
  have he:=pos_endpoint_counts (a,y,z) l hp
  rw [h.1] at he
  have hx:=congrArg px he
  have hy:=congrArg py he
  have hz:=congrArg pz he
  simp [px,py,pz] at hx hy hz
  have hn:countDir north l=0:=by omega
  refine ⟨?_,by omega,by omega⟩
  intro s hs
  rcases hp s hs with h|h|h
  · exact Or.inl h
  · subst s
    have hc:0<countDir north l:=List.count_pos_iff.mpr hs
    omega
  · exact Or.inr h
end Pak

#print axioms Pak.Point
#print axioms Pak.px
#print axioms Pak.py
#print axioms Pak.pz
#print axioms Pak.Step
#print axioms Pak.move
#print axioms Pak.endpoint
#print axioms Pak.vertices
#print axioms Pak.potential
#print axioms Pak.Positive
#print axioms Pak.shortest
#print axioms Pak.move_potential
#print axioms Pak.potential_le
#print axioms Pak.equality_positive
#print axioms Pak.shortest_monotone
#print axioms Pak.endpoint_append
#print axioms Pak.mem_vertices_start
#print axioms Pak.mem_vertices_append_iff
#print axioms Pak.endpoint_mem
#print axioms Pak.countDir
#print axioms Pak.pos_endpoint_counts
#print axioms Pak.horizontal_positive
