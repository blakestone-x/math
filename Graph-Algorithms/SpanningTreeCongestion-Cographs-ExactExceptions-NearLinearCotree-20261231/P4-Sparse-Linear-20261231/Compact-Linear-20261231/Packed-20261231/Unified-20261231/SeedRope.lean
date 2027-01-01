import RopeTower
namespace Compact.Ropes
open Compact.Engine List

structure Maker where
  n : Nat
  emit : Int → Row → List Cell × Row
  visits : Nat

def seed : Input → Maker
| .split d a b =>
  let A := seed a
  let B := seed b
  ⟨A.n+B.n, fun p s =>
    let t : StepR := ⟨min A.n B.n,d,p,p+(A.n+B.n:Nat)-1⟩
    let l := if d then p+B.n else p
    let r := if d then p+A.n else p
    let (small,big,u,v) := if A.n<B.n then (A,B,l,r) else (B,A,r,l)
    let h := big.emit v s
    let a := small.emit u h.2
    ((t.n,.step t)::h.1,(small.n,a.1)::a.2), A.visits+B.visits+1⟩
| t => let m := Jump.make t
       ⟨m.n,fun _ s => ([],s),m.records⟩

theorem seed_ok (x : Input) :
    (seed x).n = vertices x ∧ (seed x).visits+1 ≤ 2*vertices x ∧
    ∀ p s, let q := (seed x).emit p s
           q.1.map unpack = parcels (spine x p) 0 ∧
           reveal q.2 = otherR 0 x p ++ reveal s := by
  induction x with
  | v => simp [seed,Jump.make,vertices,otherR,spine,parcels]
  | spider d e i a =>
    obtain ⟨u,k,_⟩ := Jump.make_ok (.spider d e i a)
    simp [seed,u,k,otherR,spine,parcels]
  | split d a b ia ib =>
    obtain ⟨na,va,ha⟩ := ia
    obtain ⟨nb,vb,hb⟩ := ib
    simp only [seed,na,nb,vertices]
    refine ⟨trivial,by omega,?_⟩
    intro p s
    have eq (t : Head) (r : Row) : reveal (t::r) = expose t::reveal r := rfl
    have cons (z : StepR) (t : List StepR) :
        parcels (z::t) 0=(z.n,[z])::parcels t 0 := rfl
    by_cases h : vertices a<vertices b <;>
      simp only [h,if_true,if_false,na,nb,map_cons,eq,expose,unpack,flat,otherR,spine,cons,
        (ha _ _).1,(ha _ _).2,(hb _ _).1,(hb _ _).2,headR,cons_append,append_assoc] <;> exact ⟨trivial,trivial⟩

def initial (x : Input) : Row :=
  let a := seed x
  let s := a.emit 0 []
  (a.n,s.1)::s.2

theorem raw_heads (x : Input) (p : Int) :
    ∀ h ∈ otherR 0 x p, 1 ≤ h.1 := by
  induction x generalizing p with
  | v | spider => simp [otherR]
  | split d a b ia ib =>
    intro h m
    rw [otherR] at m
    split at m
    · rcases mem_cons.mp m with rfl|v
      · exact order_pos _
      rcases mem_append.mp v with v|v
      · exact ia _ _ v
      · exact ib _ _ v
    · rcases mem_cons.mp m with rfl|v
      · exact order_pos _
      rcases mem_append.mp v with v|v
      · exact ib _ _ v
      · exact ia _ _ v

theorem initial_ok (x : Input) : reveal (initial x) = catalog x 0 := by
  obtain ⟨n,_,k⟩ := seed_ok x
  have e : ∀ (t : Head) r, reveal (t::r) = expose t::reveal r := fun _ _ => rfl
  unfold initial catalog activeR
  simp only [e,expose,n,(k 0 []).1,(k 0 []).2,show reveal []=[] from rfl,append_nil]
  symm;apply filter_eq_self.mpr
  intro t m
  rw [decide_eq_true_eq,Nat.pow_zero]
  rcases mem_cons.mp m with rfl|m
  · exact order_pos _
  · exact raw_heads _ _ _ m

def produce (x : Input) :=
  let m := seed x
  let s := m.emit 0 []
  let z := levels ((m.n,s.1)::s.2) (Packed.rank m.n)
  (z.1,2*m.visits+z.2)

theorem producer (x : Input) :
    (produce x).1.map reveal = tower x (firstLevel x) ∧ (produce x).2 ≤ 36*vertices x := by
  have t := levels_ok x _ (initial_ok x) (firstLevel x)
  have p : 2^firstLevel x ≤ vertices x := Nat.log2_self_le (Nat.ne_of_gt (order_pos x))
  have u := tower_cost x _ p
  have a := Nat.le_of_mul_le_mul_left (Nat.le_trans (Nat.le_add_right _ _) u)
    (Nat.pow_pos (by decide))
  obtain ⟨n,b,_⟩ := seed_ok x
  unfold produce
  simp only [show Packed.rank (seed x).n = firstLevel x from congrArg Packed.rank n]
  exact ⟨t.1,Nat.le_trans (Nat.add_le_add (Nat.mul_le_mul_left 2 (Nat.le_of_succ_le b))
    (Nat.le_trans (Nat.le_trans (Nat.le_add_right _ _) t.2) (Nat.mul_le_mul_left 2 a))) (by omega)⟩
end Compact.Ropes
#print axioms Compact.Ropes.producer
