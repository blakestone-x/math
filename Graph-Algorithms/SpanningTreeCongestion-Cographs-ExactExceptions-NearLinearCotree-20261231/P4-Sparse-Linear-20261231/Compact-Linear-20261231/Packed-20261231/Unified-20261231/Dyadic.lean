import Transfer
namespace Compact.Engine
open List Packed

/-- A path step is indexed by its side weight, operation and pre-division endpoints. -/
structure StepR where
  n : Nat
  join : Bool
  lo : Int
  hi : Int

def spine : Input → Int → List StepR
| .split d a b,p =>
  let l := vertices a
  let r := vertices b
  ⟨min l r,d,p,p+(l+r:Nat)-1⟩ ::
    (if l < r then spine b (if d then p+l else p) else spine a (if d then p+r else p))
| _,_ => []

abbrev Parcel := Nat × List StepR
def insertR (g : Nat) (s : List Parcel) (a : Parcel) :=
  match s with
  | [] => [a]
  | b::t => if b.1+a.1 ≤ g then (b.1+a.1,b.2++a.2)::t else a::s

def parcels (s : List StepR) : Nat → List Parcel
| 0 => s.map fun t => (t.n,[t])
| j+1 => ((parcels s j).foldl (insertR (2^(j+1))) []).reverse

def tips (j : Nat) (x : Input) (p : Int) : List (Option Int) :=
  (parcels (spine x p) j).flatMap fun (n,s) =>
    match s with
    | [] => []
    | h::_ => s.map (fun r => if 2^j < n then none else some (if r.join then h.hi else h.lo))

abbrev Advice := List Bool → Option Int
def decorate (j : Nat) : Input → Int → List (Option Int) → Advice
| .split d a b,p,ls =>
  let l := vertices a
  let r := vertices b
  let A := if d then p+r else p
  let B := if d then p+l else p
  let z := ls.head?.join
  let L := if l < r then
      match z with
      | none => decorate j a A (tips j a A)
      | some v => fun _ => some v
    else decorate j a A ls.tail
  let R := if l < r then decorate j b B ls.tail else
      match z with
      | none => decorate j b B (tips j b B)
      | some v => fun _ => some v
  fun t => match t with
    | [] => none
    | false::u => L u
    | true::u => R u
| _,_,_ => fun _ => none

def scale (j : Nat) : Int := ↑(2^j : Nat)
theorem positiveG (j : Nat) : 0 < scale j := by
  exact Int.ofNat_pos.mpr (Nat.pow_pos (by decide))

/-- Guard the packet endpoint at each vertex. Valid packet endpoints are unchanged. -/
def tariff (g : Int) (z : Advice) : Rate := fun t d =>
  (max (d-(g-1)) (min (d+(g-1)) ((z t).getD d))) / g

def rates (x : Input) (j : Nat) :=
  tariff (scale j) (decorate j x 0 (tips j x 0))

def Accurate (g : Int) (f : Rate) := ∀ t d, d-2*(g-1) ≤ g*f t d ∧ g*f t d ≤ d+(g-1)

theorem guarded_rate {g : Int} (h : 0<g) (z : Advice) : Accurate g (tariff g z) := by
  intro t d
  let v := max (d-(g-1)) (min (d+(g-1)) ((z t).getD d))
  change _ ≤ g*(v/g) ∧ g*(v/g) ≤ _
  have a := Int.ediv_mul_le v (by omega : g ≠ 0)
  have b := Int.lt_ediv_add_one_mul_self v h
  rw [Int.add_mul,Int.one_mul] at b
  rw [Int.mul_comm g]
  unfold v at *
  omega

theorem rates_ok (x : Input) (j : Nat) : Accurate (scale j) (rates x j) :=
  guarded_rate (positiveG _) _

theorem unit_rate (x : Input) : rates x 0 = identityRate := by
  funext t d
  have := rates_ok x 0 t d
  change d-2*(1-1) ≤ 1 * rates x 0 t d ∧ 1 * rates x 0 t d ≤ d+(1-1) at this
  change _ = d
  omega

def hit (x : Input) (j k : Nat) := admitRate (rates x j) k x 0 []
theorem hit_hi (x : Input) (j k P : Nat) (p : yes x P)
    (h : (P:Int)+2*(scale j-1) ≤ scale j*k) : hit x j k := by
  unfold yes at p
  rw [←exact_rate] at p
  exact transport (a:=1) (e:=scale j-1) (by decide) (positiveG j)
    (fun t d => by unfold closeBy;rw [Int.one_mul];exact (rates_ok x j t d).2)
    (by rw [Int.one_mul];exact h) x p

theorem hit_lo (x : Input) (j k P : Nat) (p : hit x j k)
    (h : scale j*k+4*(scale j-1) ≤ (P:Int)) : yes x P := by
  unfold yes
  rw [←exact_rate]
  exact transport (e:=2*(scale j-1)) (positiveG j) (b:=1) (by decide)
    (fun t d => by
      unfold closeBy
      change 1*d ≤ scale j*rates x j t d+_
      have := (rates_ok x j t d).1
      omega) (by omega) x p

theorem hit_mono (x : Input) (j k u : Nat) (le : k≤u) : hit x j k → hit x j u :=
  transport (a:=1) (b:=1) (e:=0) (by decide) (by decide)
    (f:=rates x j) (g:=rates x j) (fun _ _ => by unfold closeBy;omega) (by omega) x
end Compact.Engine
#print axioms Compact.Engine.hit_hi
#print axioms Compact.Engine.hit_lo
