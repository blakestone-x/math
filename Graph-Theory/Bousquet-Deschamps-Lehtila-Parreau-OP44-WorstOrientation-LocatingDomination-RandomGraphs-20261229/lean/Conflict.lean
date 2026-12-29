import Mathlib.Combinatorics.SimpleGraph.Basic
import Mathlib.Data.Fintype.Prod
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Linarith
namespace OP44
open Finset SimpleGraph
open scoped BigOperators

variable {V E:Type*} [DecidableEq E] [Fintype E]

structure Orientation (G:SimpleGraph V) where
  arc : V→V→Prop
  adj_iff : ∀ u v,G.Adj u v↔arc u v∨arc v u
  antisymm : ∀ u v,arc u v→¬arc v u

variable {G:SimpleGraph V} (D:Orientation G) [DecidableRel D.arc]
variable [DecidableRel G.Adj]

def cross (endp:E→Bool→V) (e f:E):Finset (Bool×Bool):=
  univ.filter (fun ij=>G.Adj (endp e ij.1) (endp f ij.2))

def conflict (endp:E→Bool→V) (e f:E):Prop:=e≠f∧(cross (G:=G) endp e f).card=1

def separates (endp:E→Bool→V) (s:V) (f:E):Prop:=
  (D.arc s (endp f false)∧¬D.arc s (endp f true))∨
  (D.arc s (endp f true)∧¬D.arc s (endp f false))

instance (endp:E→Bool→V) (e f:E):Decidable (conflict (G:=G) endp e f):=by unfold conflict; infer_instance
instance (endp:E→Bool→V) (s:V) (f:E):Decidable (separates D endp s f):=by unfold separates; infer_instance

omit [DecidableEq E] [Fintype E] in theorem transpose_cross (endp:E→Bool→V) (e f:E):
    (cross (G:=G) endp e f).card=(cross (G:=G) endp f e).card:=by
  classical
  apply le_antisymm
  · apply card_le_card_of_injOn Prod.swap
    · intro ij hij
      have he:=mem_filter.mp hij
      exact mem_filter.mpr ⟨mem_univ _,he.2.symm⟩
    · intro a _ b _ hab
      exact Prod.swap_injective hab
  · apply card_le_card_of_injOn Prod.swap
    · intro ij hij
      have he:=mem_filter.mp hij
      exact mem_filter.mpr ⟨mem_univ _,he.2.symm⟩
    · intro a _ b _ hab
      exact Prod.swap_injective hab

omit [DecidableEq E] [Fintype E] in theorem conflict_symm (endp:E→Bool→V) (e f:E):
    conflict (G:=G) endp e f↔conflict (G:=G) endp f e:=by
  unfold conflict
  rw [transpose_cross (G:=G) endp e f]
  exact and_congr_left (fun _=>ne_comm)

omit [DecidableEq E] [Fintype E] [DecidableRel D.arc] [DecidableRel G.Adj] in theorem separate_from_arc (endp:E→Bool→V) (s:V) (f:E) (j:Bool)
    (h:D.arc s (endp f j)) (hn:¬D.arc s (endp f (!j))):
    separates D endp s f:=by
  cases j
  · exact Or.inl ⟨h,hn⟩
  · exact Or.inr ⟨h,hn⟩

omit [DecidableEq E] [Fintype E] [DecidableRel D.arc] in theorem conflict_yields_separator (endp:E→Bool→V) {e f:E}
    (h:conflict (G:=G) endp e f):
    (∃ i:Bool,separates D endp (endp e i) f)∨(∃ j:Bool,separates D endp (endp f j) e):=by
  obtain ⟨⟨i,j⟩,he⟩:=card_eq_one.mp h.2
  have haj:G.Adj (endp e i) (endp f j):=by
    have hm:(i,j)∈cross (G:=G) endp e f:=by rw [he]; simp
    exact (mem_filter.mp hm).2
  have hn1:¬G.Adj (endp e i) (endp f (!j)):=by
    intro ha
    have hm:(i,!j)∈cross (G:=G) endp e f:=mem_filter.mpr ⟨mem_univ _,ha⟩
    rw [he] at hm
    have hj:=congrArg Prod.snd (mem_singleton.mp hm)
    cases j <;> contradiction
  have hn2:¬G.Adj (endp e (!i)) (endp f j):=by
    intro ha
    have hm:(!i,j)∈cross (G:=G) endp e f:=mem_filter.mpr ⟨mem_univ _,ha⟩
    rw [he] at hm
    have hi:=congrArg Prod.fst (mem_singleton.mp hm)
    cases i <;> contradiction
  rcases (D.adj_iff _ _).1 haj with ha|ha
  · exact Or.inl ⟨i,separate_from_arc D endp _ _ j ha (fun hh=>hn1 ((D.adj_iff _ _).2 (Or.inl hh)))⟩
  · exact Or.inr ⟨j,separate_from_arc D endp _ _ i ha (fun hh=>hn2 (((D.adj_iff _ _).2 (Or.inl hh)).symm))⟩

def ind (p:Prop) [Decidable p]:ℕ:=if p then 1 else 0

theorem ind_pos {p:Prop} [Decidable p] (h:p):ind p=1:=by simp [ind,h]

def score (endp:E→Bool→V) (e f:E):ℕ:=
  if e=f then 0 else ind (separates D endp (endp e false) f)+ind (separates D endp (endp e true) f)

omit [Fintype E] in theorem conflict_score (endp:E→Bool→V) (e f:E):
    ind (conflict (G:=G) endp e f)≤score D endp e f+score D endp f e:=by
  by_cases h:conflict (G:=G) endp e f
  · have hne:=h.1
    rw [ind_pos h,score,if_neg hne,score,if_neg (Ne.symm hne)]
    rcases conflict_yields_separator D endp h with ⟨i,hi⟩|⟨i,hi⟩ <;> cases i
    all_goals rw [ind_pos hi]; omega
  · simp [ind,h]

end OP44

#print axioms OP44.transpose_cross
#print axioms OP44.conflict_symm
#print axioms OP44.separate_from_arc
#print axioms OP44.conflict_yields_separator
#print axioms OP44.ind_pos
#print axioms OP44.conflict_score
