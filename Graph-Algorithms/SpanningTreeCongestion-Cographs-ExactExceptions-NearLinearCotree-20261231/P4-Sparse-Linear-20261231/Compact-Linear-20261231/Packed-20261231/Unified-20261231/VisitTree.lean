import JumpPlan
namespace Compact.Inside
open List Engine Jump Machine

variable {b : Nat} {B : Store b}

theorem scalar_ok (T : Int) (n : Nat) (g : Worker B) (ih : Spec T n g)
    (j : Bool) (a r : Code) (h : weight T (.fork j a r) ≤ n+1) (f : Tail) (v0 : Engine.State (cost T (.fork j a r)) f) (s : State B) :
    ((scalar g T j a r f s).1=true ↔ solution T (.fork j a r) f) ∧
      Bill s (scalar g T j a r f s).2 (weight T (.fork j a r)) := by
  have m : weight T (.fork j a r) = weight T a + weight T r := by
    simp [weight,size,view,labels]
  have p : 0<weight T a := positive _
  have q : 0<weight T r := positive _
  let s' := {s with forks := s.forks+1}
  let u := gate g T j a r f s'
  obtain ⟨R,w⟩ := v0.2
  have h1 : desk (labels (view T a)) (labels (view T r)) = cost T (.fork j a r) := desk_swap _ _
  have e := gate_ok T n g ih j a r (by omega) R 0 s' f (h1.symm ▸ v0) (by rw [h1];exact w)
  have v := gate_ok T n g ih j r a (by omega) R (0+size (view T a)) u.2 f v0 w
  rw [solution,w,asBag,view,fork_routes,←e.1,←v.1,m]
  have ea : b*u.2.asks ≤ b*s.asks+2*weight T a := e.2
  have va := v.2
  unfold Bill at va ⊢
  change ((if u.1 then u else gate g T j r a f u.2).1=true ↔
    u.1=true ∨ _) ∧ (b*(if u.1 then u else gate g T j r a f u.2).2.asks ≤ _)
  cases k : u.1 <;> simp only [Bool.false_eq_true,if_true,if_false,false_or,true_or,
    iff_self,true_and,k] <;> omega

theorem leap_ok (c : Cuts) (n : Nat) (g : Worker B) (ih : Spec c.t n g)
    (t : Code) (f : Tail) (q : Engine.State (cost c.t t) f) (s : State B)
    (h : weight c.t t ≤ n+1) (a : c.l≤c.h) (k : Within c (labels (view c.t t)))
    (e : useBlock c t b) :
    ((leap g c t f s).1=true ↔ solution c.t t f) ∧
      Bill s (leap g c t f s).2 (weight c.t t) := by
  have w := shrink c t b
  simp only [useBlock,decide_eq_true_eq] at e
  let p := sampleKey c t b f
  let z := consult p s
  have r : b*z.2.asks=b*s.asks+b := by rw [show z.2.asks=s.asks+1 from rfl,Nat.mul_add,Nat.mul_one]
  have u := normalized c t b f q a k
  rw [←request p s] at u
  simp only [leap,fast_eq,←show p=sampleKey c t b f from rfl,←show z=consult p s from rfl]
  rw [u.1]
  change (_ ↔ Continue z.1.1 (solution c.t (rest c t b) (redOut c z.1.2 (cost c.t t) f (cost c.t (rest c t b))))) ∧ _
  cases d : z.1.1 with
  | found | failed => simp [Bill,Continue];omega
  | more =>
    obtain ⟨x,y⟩ := ih (rest c t b) (by omega) _ (u.2 d) z.2
    change (g (rest c t b) (redOut c z.1.2 (cost c.t t) f (cost c.t (rest c t b))) z.2).1=true ↔ _ at x
    change b*(g (rest c t b) (redOut c z.1.2 (cost c.t t) f (cost c.t (rest c t b))) z.2).2.asks ≤ _ at y
    simp only [Continue,reduceCtorEq,false_or,true_and,x,Bill,iff_self]
    exact ⟨Iff.rfl,by omega⟩

theorem solvedTree (B : Store b) (T : Int) (n : Nat) : Spec T n (visitTree B T n) := by
  induction n with
  | zero =>
    intro t h
    have : 0 < weight T t := positive _;omega
  | succ n ih =>
    intro t h f p s
    obtain ⟨R,w⟩ := p.2
    cases t with
    | slot a =>
      simp only [visitTree,solution,w,asBag,view,accepts,decide_eq_true_eq]
      have e := congrFun w a.cost
      simp only [White,cost,view,Jump.mass,constant_qty,if_pos (Int.le_refl _)] at e
      simp [e,Bill]
    | terminal d l e w' head =>
      simp only [visitTree,solution,w,asBag,view,tip_routes,uniform_needs,decide_eq_true_eq]
      have y := congrFun w l
      unfold White at y
      simp [y,Bill]
    | fork j a r =>
      rw [visitTree]
      split
      · next e =>
        obtain ⟨y,z⟩ := encloses (.fork j a r) T
        exact leap_ok (edges (.fork j a r) T) _ _ ih _ _ p s h y z e
      · exact scalar_ok _ _ _ ih _ _ _ h _ p _

end Compact.Inside
#print axioms Compact.Inside.solvedTree
