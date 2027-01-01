import Mathlib.Data.Fintype.Prod
import Mathlib.Data.Fintype.Card
import Mathlib.Tactic
namespace HNAE

def cutEdge (a b:Bool):ℕ:=if a=b then 0 else 1
def pathCut (a b x y:Bool):ℕ:=cutEdge a x+cutEdge x y+cutEdge y b
def pathMax (a b:Bool):ℕ:=if a=b then 2 else 3

theorem path_upper (a b x y:Bool) : pathCut a b x y≤pathMax a b := by
  cases a <;> cases b <;> cases x <;> cases y <;> decide

theorem path_attainers (a b:Bool) :
    Fintype.card {z:Bool×Bool // pathCut a b z.1 z.2=pathMax a b}=if a=b then 3 else 1 := by
  cases a <;> cases b <;> decide

def clauseMax (a b c:Bool):ℕ:=pathMax a b+pathMax a c+pathMax b c
def nae (a b c:Bool):Prop:=¬(a=b ∧ b=c)
instance (a b c:Bool):Decidable (nae a b c):=inferInstanceAs (Decidable (¬(a=b ∧ b=c)))

theorem clause_eight (a b c:Bool) : clauseMax a b c≤8 ∧ (clauseMax a b c=8↔nae a b c) := by
  cases a <;> cases b <;> cases c <;> decide

theorem clause_attainers (a b c:Bool) :
    Fintype.card {z:(Bool×Bool)×(Bool×Bool)×(Bool×Bool) //
      pathCut a b z.1.1 z.1.2+pathCut a c z.2.1.1 z.2.1.2+pathCut b c z.2.2.1 z.2.2.2=8}
      =if nae a b c then 3 else 0 := by
  cases a <;> cases b <;> cases c <;> decide

end HNAE

#print axioms HNAE.path_upper
#print axioms HNAE.path_attainers
#print axioms HNAE.clause_eight
#print axioms HNAE.clause_attainers
