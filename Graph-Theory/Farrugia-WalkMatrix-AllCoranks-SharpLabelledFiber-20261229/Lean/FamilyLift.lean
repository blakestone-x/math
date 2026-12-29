import QuotientMatrix
import FiberWalk
namespace WalkFiber
open Finset
open scoped BigOperators
abbrev Vertex (k:ℕ):=(Fin k×Bool)⊕Fin k

noncomputable def chosenFlag (k:ℕ):ℝ:=if k%2=0 then 1 else 0
abbrev matchBit (b:Bool) (s t:Bool):Prop := (Bool.xor s t)=b
noncomputable def familyAdj (k:ℕ) (b:Fin k→Fin k→Bool):Mat (Vertex k)
  | .inl (i,s),.inl (j,t)=>if i=j then (if s=t then 0 else chosenFlag k) else if matchBit (b i j) s t then 1 else 0
  | .inl (i,_),.inr j=>if j.val ≤ i.val then 1 else 0
  | .inr i,.inl (j,_)=>if i.val ≤ j.val then 1 else 0
  | .inr _,.inr _=>0

def cell (k:ℕ):Vertex k→Cell k
  | .inl (i,_)=>.inl i
  | .inr j=>.inr j
def lift (k:ℕ) (z:Cell k→ℝ) (v:Vertex k):ℝ:=z (cell k v)

theorem family_simple (k:ℕ) (b:Fin k→Fin k→Bool) (hb:∀ i j,b i j=b j i):Simple (familyAdj k b):=by
  refine ⟨?_,?_,?_⟩
  · intro v
    cases v with
    | inl v=>obtain ⟨i,s⟩:=v; simp [familyAdj]
    | inr j=>rfl
  · intro v w
    cases v <;> cases w
    · rename_i v w
      obtain ⟨i,s⟩:=v
      obtain ⟨j,t⟩:=w
      by_cases h:i=j
      · subst j
        by_cases he:s=t
        · subst t; rfl
        · simp [familyAdj,he,Ne.symm he]
      · simp [familyAdj,h,Ne.symm h,hb i j,matchBit,Bool.xor_comm]
    · rfl
    · rfl
    · rfl
  · intro v w
    cases v <;> cases w
    · rename_i v w
      obtain ⟨i,s⟩:=v
      obtain ⟨j,t⟩:=w
      by_cases h:i=j
      · subst j
        by_cases he:s=t
        · subst t; exact Or.inl (by simp [familyAdj])
        · simp [familyAdj,he,chosenFlag]
          omega
      · simp [familyAdj,h]
        by_cases he:matchBit (b i j) s t <;> simp [he]
    · rename_i v j
      obtain ⟨i,s⟩:=v
      by_cases h:j.val ≤ i.val <;> simp [familyAdj,h]
    · rename_i i v
      obtain ⟨j,s⟩:=v
      by_cases h:i.val ≤ j.val <;> simp [familyAdj,h]
    · exact Or.inl rfl

theorem pair_cell_total (k:ℕ) (b:Fin k→Fin k→Bool) (i j:Fin k) (s:Bool):
    (∑ t:Bool,familyAdj k b (.inl (i,s)) (.inl (j,t)))=
      1+(if i=j then chosenFlag k-1 else 0):=by
  by_cases h:i=j
  · subst j
    cases s <;> simp [familyAdj]
  · cases hb:b i j <;> cases s <;> simp [familyAdj,h,hb,matchBit]


theorem equitable_lift (k:ℕ) (b:Fin k→Fin k→Bool) (z:Cell k→ℝ):
    mulVec (familyAdj k b) (lift k z)=lift k (mulVec (quotient k (chosenFlag k-1)) z):=by
  funext v
  cases v with
  | inl p=>
    obtain ⟨i,s⟩:=p
    unfold mulVec lift
    simp only [cell,Fintype.sum_sum_type,Fintype.sum_prod_type]
    congr 1
    · apply sum_congr rfl
      intro j hj
      rw [←Finset.sum_mul,pair_cell_total]
      rfl
  | inr i=>
    unfold mulVec lift
    simp only [cell,Fintype.sum_sum_type,Fintype.sum_prod_type]
    congr 1
    · apply sum_congr rfl
      intro j hj
      simp [familyAdj,quotient]

theorem common_walk (k:ℕ) (b:Fin k→Fin k→Bool) (n:ℕ):
    walk (familyAdj k b) (fun _=>1) n=
      lift k (walk (quotient k (chosenFlag k-1)) (fun _=>1) n):=by
  induction n with
  | zero=>rfl
  | succ n ih=>rw [walk_step,walk_step,ih,equitable_lift]

theorem all_matching_choices_same_walk (k:ℕ) (b b':Fin k→Fin k→Bool) (n:ℕ):
    SameWalk (familyAdj k b) (familyAdj k b') (fun _=>1) n:=by
  intro j hj
  rw [common_walk,common_walk]

theorem different_matching_choices (k:ℕ) (b b':Fin k→Fin k→Bool)
    (i j:Fin k) (hij:i≠j) (h:b i j≠b' i j):familyAdj k b≠familyAdj k b':=by
  intro he
  have hh:=congrFun (congrFun he (.inl (i,false))) (.inl (j,false))
  simp only [familyAdj,hij,if_false,matchBit] at hh
  cases h1:b i j <;> cases h2:b' i j <;> simp_all

end WalkFiber

#print axioms WalkFiber.family_simple
#print axioms WalkFiber.pair_cell_total
#print axioms WalkFiber.equitable_lift
#print axioms WalkFiber.common_walk
#print axioms WalkFiber.all_matching_choices_same_walk
#print axioms WalkFiber.different_matching_choices
