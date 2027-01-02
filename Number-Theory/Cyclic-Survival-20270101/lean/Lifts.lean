import Walks
import Limit

/-!
# Independent lifts of prefix parities to residues modulo four

A parity word records +1 for even and -1 for odd interior positions.
At an even position the two lifts 0,2 add +1,-1 to u. At an odd
position 1,3 add +1,-1 to v. Here u=n₀−n₂ and v=n₁−n₃.
The enumeration keeps the given position order and permits either choice
independently. Each leaf is tested directly using both normalized residues.
-/

namespace MirrorLifts

open SurvivalCount MirrorRefinement

/-- Direct test on the two normalized residues. -/
def allowed (x : Int) : Bool := x % 5 == 1 || x % 5 == 2

def gate (d u v : Int) : Int :=
  if allowed (1+d+d*(u+2*v)) && allowed (1+d+u-2*v) then 1 else 0

/-- For total exponent 1 mod 4 the inverse is 3. For 3 mod 4 it is 2. -/
theorem inverses : (3 : Int)*2^1 % 5 = 1 ∧ (2 : Int)*2^3 % 5 = 1 := by decide

def site (i j : Nat) (u v : Int) : Int :=
  if u%5 = (i:Int) ∧ v%5 = (j:Int) then 1 else 0

theorem finite_gates :
    ∀ i j : Fin 5, let u : Int := i.val; let v : Int := j.val
      gate 3 u v = site 3 3 u v + site 4 1 u v + site 1 4 u v + site 2 2 u v ∧
      gate 2 u v = site 3 2 u v + site 4 0 u v + site 0 1 u v + site 1 4 u v := by
  decide +kernel

theorem residue_gates (u v : Int) :
    gate 3 u v = site 3 3 u v + site 4 1 u v + site 1 4 u v + site 2 2 u v ∧
    gate 2 u v = site 3 2 u v + site 4 0 u v + site 0 1 u v + site 1 4 u v := by
  let i : Fin 5 := ⟨(u%5).toNat, by omega⟩
  let j : Fin 5 := ⟨(v%5).toNat, by omega⟩
  have hi : (i.val : Int) = u%5 := by unfold i; simp; omega
  have hj : (j.val : Int) = v%5 := by unfold j; simp; omega
  have hg := finite_gates i j
  dsimp only at hg
  rw [hi,hj] at hg
  have h3 : (1+3+3*(u+2*v))%5 = (1+3+3*(u%5+2*(v%5)))%5 := by omega
  have h3' : (1+3+u-2*v)%5 = (1+3+u%5-2*(v%5))%5 := by omega
  have h2 : (1+2+2*(u+2*v))%5 = (1+2+2*(u%5+2*(v%5)))%5 := by omega
  have h2' : (1+2+u-2*v)%5 = (1+2+u%5-2*(v%5))%5 := by omega
  simp only [gate,allowed,site,Int.emod_emod] at hg ⊢
  simp only [h3,h3',h2,h2']
  exact hg

/-- Start at (u,v) and sum a score over all independent choices. -/
def liftSum (f : Int → Int → Int) : List Int → Int → Int → Int
  | [], u, v => f u v
  | t::ts, u, v =>
    if t = 1 then liftSum f ts (u+1) v + liftSum f ts (u-1) v
    else liftSum f ts u (v+1) + liftSum f ts u (v-1)

theorem all_choices (l : List Int) (u v : Int) :
    liftSum (fun _ _ => 1) l u v = 2^l.length := by
  induction l generalizing u v with
  | nil => rfl
  | cons t ts ih =>
    simp only [liftSum, ih, List.length_cons, Int.pow_succ]
    split <;> omega

theorem linear (f g : Int → Int → Int) (l : List Int) (u v : Int) :
    liftSum (fun x y => f x y + g x y) l u v =
    liftSum f l u v + liftSum g l u v := by
  induction l generalizing u v with
  | nil => rfl
  | cons t ts ih =>
    simp only [liftSum, ih]
    split <;> omega

def shift (i : Nat) (u : Int) : Nat := (((i:Int)-u)%5).toNat

theorem forward_shift (i : Nat) (u : Int) :
    shift i (u+1) = (shift i u + 4)%5 := by unfold shift; omega

theorem backward_shift (i : Nat) (u : Int) :
    shift i (u-1) = (shift i u + 1)%5 := by unfold shift; omega

/-- A prescribed pair of target residues has a product count, independently
of the order in which the even and odd positions occur. -/
theorem single_site (l : List Int) (hl : Signed l) (u v : Int)
    (i j : Nat) (hi : i < 5) (hj : j < 5) :
    liftSum (site i j) l u v =
    L (l.count 1) (shift i u) * L (l.count (-1)) (shift j v) := by
  induction l generalizing u v with
  | nil =>
    have hu : (shift i u)%5 = 0 ↔ u%5 = i := by unfold shift; omega
    have hv : (shift j v)%5 = 0 ↔ v%5 = j := by unfold shift; omega
    simp only [liftSum, site, List.count_nil, L, hu, hv]
    split <;> split <;> split <;> simp_all
  | cons t ts ih =>
    have ht : Signed ts := fun x hx => hl x (by simp [hx])
    rcases hl t (by simp) with rfl|rfl
    · simp only [liftSum, if_true, ih ht, List.count_cons_self,
        List.count_cons_of_ne (by decide : (1:Int) ≠ -1), L, forward_shift,
        backward_shift, Int.add_mul]
    · simp only [liftSum, if_neg (by decide : (-1:Int) ≠ 1), ih ht, List.count_cons_self,
        List.count_cons_of_ne (by decide : (-1:Int) ≠ 1), L, forward_shift,
        backward_shift, Int.mul_add]

theorem site_count (l : List Int) (hl : Signed l)
    (i j : Nat) (hi : i < 5) (hj : j < 5) :
    liftSum (site i j) l 0 0 = L (l.count 1) i * L (l.count (-1)) j := by
  rw [single_site l hl _ _ i j hi hj,
    show shift i 0 = i by unfold shift; omega,
    show shift j 0 = j by unfold shift; omega]

/-- The two per-list scores, written with the even and odd counts free. -/
def score1 (p q : Nat) : Int :=
  L p 3 * L q 3 + L p 4 * L q 1 + L p 1 * L q 4 + L p 2 * L q 2

def score3 (p q : Nat) : Int :=
  L p 3 * L q 2 + L p 4 * L q 0 + L p 0 * L q 1 + L p 1 * L q 4

theorem list_scores (l : List Int) (hl : Signed l) :
    liftSum (gate 3) l 0 0 = score1 (l.count 1) (l.count (-1)) ∧
    liftSum (gate 2) l 0 0 = score3 (l.count 1) (l.count (-1)) := by
  have h1 : gate 3 = fun u v =>
      site 3 3 u v + site 4 1 u v + site 1 4 u v + site 2 2 u v :=
    funext fun u => funext fun v => (residue_gates u v).1
  have h3 : gate 2 = fun u v =>
      site 3 2 u v + site 4 0 u v + site 0 1 u v + site 1 4 u v :=
    funext fun u => funext fun v => (residue_gates u v).2
  rw [h1,h3]
  simp only [linear, score1, score3]
  simp only [site_count l hl 3 3 (by decide) (by decide),
    site_count l hl 4 1 (by decide) (by decide), site_count l hl 1 4 (by decide) (by decide),
    site_count l hl 2 2 (by decide) (by decide), site_count l hl 3 2 (by decide) (by decide),
    site_count l hl 4 0 (by decide) (by decide), site_count l hl 0 1 (by decide) (by decide),
    and_self]

noncomputable section

theorem total_scale (n : Nat) (f : List Int → Int) (a : Int) :
    total n (fun l => f l * a) = total n f * a := by
  induction n generalizing f with
  | zero => rfl
  | succ n ih =>
    rw [total,total,Int.add_mul,ih (fun l => f (1::l)),ih (fun l => f (-1::l))]

/-- Enumerate each interior parity list once. After imposing the cyclic test,
sum a score at every independent lift. For example f = gate 3 and gate 2 use
the normalized mirror test in classes 1 and 3 respectively. -/
def count (h : Nat) (f : Int → Int → Int) : Int :=
  total (2*h-1) (fun l => bit (Strip.test 3 0 (1::l)) * liftSum f l 0 0)

/-- Weight the two walk multiplicities by their per-list scores. -/
theorem aggregate {h : Nat} (hh : 0 < h) (f : Int → Int → Int) (s : Nat → Nat → Int)
    (hs : ∀ l, Signed l → liftSum f l 0 0 = s (l.count 1) (l.count (-1))) :
    count h f = 2^(h-1) * (s h (h-1) + s (h-1) h) := by
  have split : count h f =
      Walks.count h h (h-1) * s h (h-1) + Walks.count h (h-1) h * s (h-1) h := by
    unfold count Walks.count
    rw [← total_scale, ← total_scale, ← total_add]
    apply Strip.total_congr_length
    intro l hl hlen
    rw [hs l hl]
    by_cases ht : Strip.test 3 0 (1::l)
    · have hne : h ≠ h-1 := by omega
      rcases Walks.possible_counts hh hl hlen ht with ⟨a,b⟩|⟨a,b⟩ <;>
        simp [bit, ht, a, b, hne, Ne.symm hne]
    · simp [bit, ht]
  rw [split, (Walks.two_counts hh).1, (Walks.two_counts hh).2, Int.mul_add]

/-- Without the mirror test, both classes have the stated denominator. -/
theorem survivor_count {h : Nat} (hh : 0 < h) :
    count h (fun _ _ => 1) = denominator h := by
  have hs : ∀ l, Signed l → liftSum (fun _ _ => 1) l 0 0 =
      2^(l.count 1 + l.count (-1)) := by
    intro l hl
    rw [all_choices, (Walks.signed_counts hl).1]
  rw [aggregate hh _ (fun p q => 2^(p+q)) hs,
    show h-1+h = h+(h-1) by omega]
  unfold denominator
  rw [show 3*h-1 = (h-1) + ((h+(h-1))+1) by omega, Int.pow_add (2:Int) (h-1), Int.pow_succ]
  rw [show (2:Int)^(h+(h-1)) * 2 = 2^(h+(h-1)) + 2^(h+(h-1)) by omega]

/-- Direct enumeration of residue-tested lifts gives both walk formulas. -/
theorem formulas {h : Nat} (hh : 0 < h) :
    count h (gate 3) = Q1 h ∧ count h (gate 2) = Q3 h := by
  rw [aggregate hh _ score1 (fun l hl => (list_scores l hl).1),
      aggregate hh _ score3 (fun l hl => (list_scores l hl).2)]
  unfold score1 score3 Q1 Q3 pair
  constructor <;> congr 1 <;> omega

theorem lifted_reversal {h : Nat} (hh : 0 < h) :
    (count h (gate 3) < count h (gate 2) ↔ 2*h+1 < 37 ∨ h % 2 = 1) ∧
    (count h (gate 2) < count h (gate 3) ↔ 37 ≤ 2*h+1 ∧ h % 2 = 0) := by
  rw [(formulas hh).1, (formulas hh).2]
  exact weight_37_reversal h hh

theorem lifted_limit (k h : Nat) (hh : 20*k+1 ≤ h) :
    Within k h (count h (gate 3)) ∧ Within k h (count h (gate 2)) := by
  have hpos : 0 < h := by omega
  rw [(formulas hpos).1, (formulas hpos).2]
  exact joint_limit k h hh

end
end MirrorLifts
