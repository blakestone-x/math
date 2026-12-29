import Mathlib.Combinatorics.SimpleGraph.Basic
import Mathlib.Data.Fintype.EquivFin
import Mathlib.Data.Fintype.Sum
import Mathlib.Data.Fintype.Sigma
import Mathlib.Tactic
namespace Gima
open Finset
variable (q c : ℕ)
abbrev Occ (c : ℕ) := Fin c × Fin 3
inductive Core (c : ℕ)
| root
| clause (k : Fin c)
| occ (a : Occ c)
| bundle (a : Occ c) (b : Bool)
deriving DecidableEq, Fintype

def tagCount (sign : Occ c → Bool) : Core c → ℕ
| .root => 3
| .clause _ => 4
| .occ a => if sign a then 5 else 6
| .bundle _ b => if b then 7 else 8

def dataCount (idx : Occ c → Fin q) (a : Occ c) (b : Bool) : ℕ :=
  if b then (idx a).val+1 else q-(idx a).val

inductive V (idx : Occ c → Fin q) (sign : Occ c → Bool)
| core (v : Core c)
| middle (v : Core c) (i : Fin (tagCount c sign v))
| leaf (v : Core c) (i : Fin (tagCount c sign v))
| data (a : Occ c) (b : Bool) (i : Fin (dataCount q c idx a b))
deriving DecidableEq, Fintype

variable {q c} (idx : Occ c → Fin q) (sign : Occ c → Bool)
abbrev Vert := V q c idx sign

def parent : Vert idx sign → Option (Vert idx sign)
| .core .root => none
| .core (.clause _) => some (.core .root)
| .core (.occ a) => some (.core (.clause a.1))
| .core (.bundle a _) => some (.core (.occ a))
| .middle v _ => some (.core v)
| .leaf v i => some (.middle v i)
| .data a b _ => some (.core (.bundle a b))

def coreDepth : Core c→ℕ
| .root=>0
| .clause _=>1
| .occ _=>2
| .bundle _ _=>3

def depth : Vert idx sign → ℕ
| .core v=>coreDepth v
| .middle v _=>coreDepth v+1
| .leaf v _=>coreDepth v+2
| .data ..=>4

theorem parent_depth (v w : Vert idx sign) (h:parent idx sign v=some w) :
    depth idx sign w+1=depth idx sign v := by
  cases v with
  | core x => cases x <;> simp [parent,depth,coreDepth] at h ⊢ <;> (subst w; rfl)
  | middle x i => simp [parent] at h; subst w; rfl
  | leaf x i => simp [parent] at h; subst w; rfl
  | data a b i => simp [parent] at h; subst w; rfl

theorem depth_bound (v:Vert idx sign) : depth idx sign v≤5 := by
  cases v with
  | core x => cases x <;> simp [depth,coreDepth]
  | middle x i => cases x <;> simp [depth,coreDepth]
  | leaf x i => cases x <;> simp [depth,coreDepth]
  | data a b i => simp [depth]

def adj (v w:Vert idx sign) : Prop :=
  parent idx sign v=some w ∨ parent idx sign w=some v

instance (v w:Vert idx sign) : Decidable (adj idx sign v w) := by unfold adj; infer_instance

def graph : SimpleGraph (Vert idx sign) where
  Adj := adj idx sign
  symm := fun _ _ h=>h.symm
  loopless := ⟨fun v h=>by
    obtain h|h:=h <;> have he:=parent_depth idx sign v v h <;> omega⟩

end Gima

#print axioms Gima.Occ
#print axioms Gima.Core
#print axioms Gima.tagCount
#print axioms Gima.dataCount
#print axioms Gima.V
#print axioms Gima.Vert
#print axioms Gima.parent
#print axioms Gima.coreDepth
#print axioms Gima.depth
#print axioms Gima.parent_depth
#print axioms Gima.depth_bound
#print axioms Gima.adj
#print axioms Gima.graph
