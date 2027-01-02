import Std

/-! Changing residue coordinates. A terminal residue fixes the sum of the gaps.
The other positions are independent. This uses no distributional assumptions. -/
namespace Coordinates
abbrev R := Fin 4

def positions (a : R) : List R → List R
  | [] => []
  | g :: gs => (a+g) :: positions (a+g) gs

def gaps (a : R) : List R → List R
  | [] => []
  | p :: ps => (p-a) :: gaps p ps

theorem cancel : ∀ a b : R, (a+b)-a=b ∧ a+(b-a)=b := by decide

theorem to_positions (a : R) (ps : List R) : positions a (gaps a ps) = ps := by
  induction ps generalizing a with
  | nil => rfl
  | cons p ps ih => rw [gaps,positions,(cancel a p).2,ih]

theorem to_gaps (a : R) (gs : List R) : gaps a (positions a gs) = gs := by
  induction gs generalizing a with
  | nil => rfl
  | cons g gs ih => rw [positions,gaps,(cancel a g).1,ih]

def encode (i : R) : Bool × Bool := (i.val%2==1, i.val≥2)

def decode (z : Bool × Bool) : R :=
  if z.1 then (if z.2 then 3 else 1) else (if z.2 then 2 else 0)

theorem decode_encode : ∀ i : R, decode (encode i) = i := by decide
theorem encode_decode (z : Bool × Bool) : encode (decode z) = z := by
  rcases z with ⟨a,b⟩
  cases a <;> cases b <;> decide

def realize (r : R) (choices : List (Bool × Bool)) :=
  gaps 0 (choices.map decode ++ [r])

theorem fixed_last (r : R) (xs : List (Bool × Bool)) :
    positions 0 (realize r xs) = xs.map decode ++ [r] :=
  to_positions _ _

theorem recover (r : R) (xs : List (Bool × Bool)) :
    (positions 0 (realize r xs)).dropLast.map encode = xs := by
  rw [fixed_last]
  simp [List.map_map, Function.comp_def, encode_decode]

theorem onto (r : R) (gs ps : List R) (ht : positions 0 gs = ps ++ [r]) :
    realize r (ps.map encode) = gs := by
  unfold realize
  simp only [List.map_map,Function.comp_def,decode_encode,List.map_id_fun',id_eq]
  rw [← ht,to_gaps]

end Coordinates
