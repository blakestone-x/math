import Preparation
namespace Compact.Engine
open List
abbrev HeadR := Nat × List Parcel
def headR (x : Input) (p : Int) (j : Nat) : HeadR :=
  (vertices x,parcels (spine x p) j)
def otherR (j : Nat) : Input → Int → List HeadR
| .split d a b,p =>
  let l := vertices a
  let r := vertices b
  let A := if d then p+r else p
  let B := if d then p+l else p
  if l < r then headR a A j :: (otherR j a A ++ otherR j b B)
  else headR b B j :: (otherR j b B ++ otherR j a A)
| _,_ => []

def activeR (j : Nat) (s : List HeadR) := s.filter (fun h => decide (2^j ≤ h.1))
def catalog (x : Input) (j : Nat) := activeR j (headR x 0 j :: otherR j x 0)
def nextHead (j : Nat) (h : HeadR) : HeadR :=
  (h.1,(h.2.foldl (insertR (2^(j+1))) []).reverse)
def advanceR (j : Nat) (s : List HeadR) :=
  (activeR (j+1) s).map (nextHead j)
def slots (s : List HeadR) := (s.map (fun h => h.2.length+1)).sum

theorem other_next (x : Input) (p : Int) (j : Nat) :
    (otherR j x p).map (nextHead j) = otherR (j+1) x p := by
  induction x generalizing p with
  | v | spider => rfl
  | split d a b ia ib =>
    rw [otherR,otherR]
    by_cases u : vertices a < vertices b <;>
      simp only [u,if_true,if_false,map_cons,map_append,ia,ib] <;> rfl

theorem step_index (j : Nat) (s : List HeadR) :
    advanceR j (activeR j s) = activeR (j+1) (s.map (nextHead j)) := by
  induction s with
  | nil => rfl
  | cons a s ih =>
    have eq : (nextHead j a).1=a.1 := rfl
    unfold advanceR activeR at *
    rw [filter_filter] at ih
    by_cases u : 2^j ≤ a.1
    · by_cases v : 2^(j+1) ≤ a.1 <;> simp [eq,u,v,ih]
    · have v : ¬ 2^(j+1) ≤ a.1 := by rw [Nat.pow_succ];omega
      simp [eq,u,v,ih]

theorem incremental (x : Input) (j : Nat) :
    advanceR j (catalog x j) = catalog x (j+1) := by
  unfold catalog
  rw [step_index,map_cons,other_next];rfl

theorem inner_count (j : Nat) (x : Input) (p : Int) :
    slots (activeR j (otherR j x p)) = innerSlots j x p ∧
      (vertices x < 2^j → innerSlots j x p = 0) := by
  induction x generalizing p with
  | v | spider => exact ⟨rfl,fun _ => rfl⟩
  | split d a b ia ib =>
    let A := if d then p+vertices b else p
    let B := if d then p+vertices a else p
    obtain ⟨u,hu⟩ := ia A
    obtain ⟨v,hv⟩ := ib B
    unfold A at u hu
    unfold B at v hv
    rw [otherR,innerSlots,vertices]
    unfold slots activeR at *
    by_cases m : vertices a < vertices b
    · by_cases z : 2^j ≤ vertices a
      · simp only [m,if_true,filter_cons,headR,z,decide_true,filter_append,map_cons,
          map_append,sum_cons,Sizes.sum_append,headSlots,u,v]
        exact ⟨by omega,by intro;omega⟩
      · have k := hu (by omega)
        simp only [m,if_true,filter_cons,headR,z,decide_false,Bool.false_eq_true,if_false,
          filter_append,map_append,Sizes.sum_append,u,v,k]
        exact ⟨trivial,fun h => by rw [hv (by omega)]⟩
    · by_cases z : 2^j ≤ vertices b
      · simp only [m,if_false,filter_cons,headR,z,decide_true,if_true,filter_append,map_cons,
          map_append,sum_cons,Sizes.sum_append,headSlots,u,v]
        exact ⟨by omega,by intro;omega⟩
      · have k := hv (by omega)
        simp only [m,if_false,filter_cons,headR,z,decide_false,Bool.false_eq_true,
          filter_append,map_append,Sizes.sum_append,u,v,k]
        exact ⟨trivial,fun h => by rw [hu (by omega)]⟩

theorem catalog_price (j : Nat) (x : Input) (p : 2^j ≤ vertices x) :
    slots (catalog x j) * 2^j ≤ 8*vertices x := by
  have m := (inner_count j x 0).1
  have t := prep_cost x j p
  unfold catalog slots activeR
  unfold slots activeR at m
  simp only [filter_cons,headR,p,decide_true,if_true,map_cons,sum_cons,m]
  exact t
end Compact.Engine
#print axioms Compact.Engine.incremental
#print axioms Compact.Engine.catalog_price
