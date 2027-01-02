import Std

/-! Exact enumeration at modulus three. The coordinates are the prefix products
1, t₁, ..., tₖ₋₁ followed by the terminal sign q. At each cut sum the suffix
plus q times the prefix through the cut. -/

namespace SurvivalCount

open Classical
noncomputable section

def bit (p : Prop) : Int := if p then 1 else 0

def total : Nat → (List Int → Int) → Int
  | 0, f => f []
  | n+1, f => total n (fun l => f (1 :: l)) + total n (fun l => f (-1 :: l))

def Signed (l : List Int) := ∀ b ∈ l, b = 1 ∨ b = -1

theorem total_congr {n : Nat} {f g : List Int → Int}
    (h : ∀ l, Signed l → f l = g l) : total n f = total n g := by
  induction n generalizing f g with
  | zero => exact h [] (by simp [Signed])
  | succ n ih =>
    rw [total,total]
    congr 1
    · apply ih; intro l hl; apply h; simpa [Signed] using hl
    · apply ih; intro l hl; apply h; simpa [Signed] using hl

theorem total_add (n : Nat) (f g : List Int → Int) :
    total n (fun l => f l + g l) = total n f + total n g := by
  induction n generalizing f g with
  | zero => rfl
  | succ n ih => simp only [total,ih]; omega

theorem total_zero (n : Nat) : total n (fun _ => 0) = 0 := by
  induction n with
  | zero => rfl
  | succ n ih => simp [total,ih]

def sweep (q a : Int) : List Int → Prop
  | [] => True
  | b :: l => (b + l.sum + q*(a+b)) % 3 ≠ 0 ∧ sweep q (a+b) l

/-! ## Product +1 -/

def plus (l : List Int) := (-1 : Int) ∈ l ∧ sweep 1 0 (1 :: l)

theorem sweep_pos (a : Int) (l : List Int) :
    sweep 1 a l ↔ ∀ b ∈ l, (a+l.sum+b)%3 ≠ 0 := by
  induction l generalizing a with
  | nil => simp [sweep]
  | cons b l ih =>
    simp only [sweep,ih,List.sum_cons,List.forall_mem_cons,Int.one_mul]
    simp only [Int.add_assoc,Int.add_left_comm,Int.add_comm]

theorem plus_iff (l : List Int) (hl : Signed l) :
    plus l ↔ (-1 : Int) ∈ l ∧ (1+l.sum)%3=0 := by
  unfold plus
  rw [sweep_pos]
  simp only [List.forall_mem_cons,List.sum_cons,Int.zero_add]
  constructor
  · rintro ⟨hm,h1,h⟩
    specialize h (-1) hm
    exact ⟨hm, by omega⟩
  · rintro ⟨hm,hs⟩
    refine ⟨hm,by omega,?_⟩
    intro b hb
    rcases hl _ hb with h|h <;> omega

def R (n : Nat) (a : Int) := total n (fun l => bit ((a+l.sum)%3=0))

theorem Rstep (n : Nat) (a : Int) : R (n+1) a = R n (a+1) + R n (a-1) := by
  simp [R,total,Int.sub_eq_add_neg,Int.add_assoc]

theorem Rmod (n : Nat) (a b : Int) (h : a%3=b%3) : R n a = R n b := by
  apply total_congr
  intro l _
  have he : (a+l.sum)%3=(b+l.sum)%3 := by omega
  rw [he]

theorem Rtriple (n : Nat) :
    R n 1 = R n (-1) ∧ R n 0 + 2*R n 1 = 2^n := by
  induction n with
  | zero => simp [R,total,bit]
  | succ n ih =>
    have hh := Rmod n 2 (-1) (by decide)
    have hk := Rmod n (-2) 1 (by decide)
    rw [Int.pow_succ]
    simp only [Rstep]; simp +arith
    omega

theorem Rclosed (n : Nat) :
    3 * R n 1 = 2^n + (-1 : Int)^(n+1) := by
  induction n with
  | zero => simp [R,total,bit]
  | succ n ih =>
    have h := Rtriple n
    have k := Rmod n 2 (-1) (by decide)
    rw [Rstep,Int.pow_succ,Int.pow_succ (-1) (n+1)]
    simp +arith
    omega


theorem constant_count (n : Nat) (a : Int) :
    total n (fun l => bit ((-1 : Int) ∉ l ∧ (a+l.sum)%3=0)) =
    bit ((a+(n:Int))%3=0) := by
  induction n generalizing a with
  | zero => simp [total]
  | succ n ih =>
    rw [total]
    simp only [List.mem_cons, List.sum_cons, show (-1:Int) ≠ 1 by decide,
      false_or, true_or, not_true_eq_false, false_and]
    have hz : bit False = 0 := by simp [bit]
    rw [hz,total_zero, Int.add_zero]
    simp only [← Int.add_assoc]
    rw [ih]
    have h : a+1+(n:Int)=a+((n+1:Nat):Int) := by omega
    rw [h]

theorem plus_count (n : Nat) :
    total n (fun l => bit (plus l)) =
      (2^n + (-1:Int)^(n+1))/3 - bit ((((n+1:Nat):Int))%3 = 0) := by
  have h : total n (fun l => bit (plus l)) +
      total n (fun l => bit ((-1:Int) ∉ l ∧ (1+l.sum)%3=0)) = R n 1 := by
    rw [← total_add]
    apply total_congr
    intro l hl
    rw [plus_iff l hl]
    by_cases hc : (-1:Int) ∈ l <;> simp [bit,hc]
  rw [constant_count] at h
  have e : (1:Int)+n = ((n+1:Nat):Int) := by omega
  rw [e] at h
  have := Rclosed n
  omega

/-! ## Product -1. A three-state path with specified final residue. -/

def walk (x y : Int) : List Int → Prop
  | [] => x%3 = y%3
  | b::l => (x-b)%3 ≠ 0 ∧ walk (x-2*b) y l

theorem walk_sweep (x y a : Int) (l : List Int) (hx : x%3=(l.sum-a)%3) :
    walk x y l ↔ sweep (-1) a l ∧ (x-2*l.sum)%3 = y%3 := by
  induction l generalizing x a with
  | nil => simp [walk,sweep]
  | cons b l ih =>
    simp only [List.sum_cons] at hx
    rw [walk,ih (x-2*b) (a+b) (by omega),sweep,List.sum_cons]
    simp only [Int.neg_mul,Int.one_mul]
    have he : (x-b)%3 = (b + l.sum + -(a+b))%3 := by omega
    rw [he, Int.mul_add, ← Int.sub_sub, and_assoc]

def paths (n : Nat) (x y : Int) := total n (fun l => bit (walk x y l))

theorem walk_mod (x x' y y' : Int) (l : List Int)
    (hx : x%3=x'%3) (hy : y%3=y'%3) : walk x y l ↔ walk x' y' l := by
  induction l generalizing x x' with
  | nil => simp [walk,hx,hy]
  | cons b l ih =>
    rw [walk,walk,ih (x-2*b) (x'-2*b) (by omega)]
    have he : (x-b)%3 = (x'-b)%3 := by omega
    rw [he]

theorem paths_mod (n : Nat) (x x' y y' : Int)
    (hx : x%3=x'%3) (hy : y%3=y'%3) : paths n x y = paths n x' y' := by
  apply total_congr
  intro l _
  rw [walk_mod x x' y y' l hx hy]


theorem path_step (n : Nat) (x y : Int) :
    paths (n+1) x y =
      (if (x-1)%3 ≠ 0 then paths n (x-2) y else 0) +
      (if (x+1)%3 ≠ 0 then paths n (x+2) y else 0) := by
  unfold paths
  rw [total]
  have hneg : x-2*(-1) = x+2 := by omega
  have hb : x-(-1) = x+1 := by omega
  simp only [walk,hneg,hb,Int.mul_one]
  have hz : bit False = 0 := by simp [bit]
  split <;> split <;> simp_all only [not_not, ne_eq, not_true_eq_false, false_and,
    total_zero,Int.add_zero,Int.zero_add] <;> simp_all

theorem path_zero (n : Nat) (y : Int) :
    paths (n+1) 0 y = paths n 1 y + paths n (-1) y := by
  rw [path_step,if_pos (by decide),if_pos (by decide),
      paths_mod n (0-2) 1 y y (by decide) rfl,
      paths_mod n (0+2) (-1) y y (by decide) rfl]

theorem path_pos (n : Nat) (y : Int) :
    paths (n+1) 1 y = paths n 0 y := by
  rw [path_step,if_neg (by decide),if_pos (by decide),Int.zero_add]
  exact paths_mod _ _ _ _ _ (by decide) rfl

theorem path_neg (n : Nat) (y : Int) :
    paths (n+1) (-1) y = paths n 0 y := by
  rw [path_step,if_pos (by decide),if_neg (by decide),Int.add_zero]
  exact paths_mod _ _ _ _ _ (by decide) rfl

theorem path_two (n : Nat) (y : Int) :
    paths (n+2) 0 y = 2 * paths n 0 y := by
  rw [path_zero,path_pos,path_neg]; omega

theorem walk_end (x y : Int) (l : List Int) (h : walk x y l) :
    (x-2*l.sum)%3 = y%3 := by
  induction l generalizing x with
  | nil => simpa [walk] using h
  | cons b l ih =>
    rw [walk] at h
    rw [List.sum_cons,Int.mul_add,← Int.sub_sub]
    exact ih _ h.2

theorem walk_iff (x : Int) (l : List Int) :
    walk x (-x) l ↔ l.sum%3=x%3 ∧ sweep (-1) 0 l := by
  by_cases hx : x%3=l.sum%3
  · rw [walk_sweep x (-x) 0 l (by omega)]
    have h : (x-2*l.sum)%3=(-x)%3 := by omega
    simp [h,hx]
  · constructor
    · intro h
      have he := walk_end _ _ _ h
      exfalso; omega
    · intro h; exact False.elim (hx h.1.symm)

theorem split_neg (l : List Int) :
    bit (sweep (-1) 0 (1::l)) =
      bit (walk 1 0 l) + bit (walk 0 1 l) := by
  have h0 := walk_iff 0 (1::l)
  have h2 := walk_iff (-1) (1::l)
  rw [walk,walk_mod _ 1 _ 0 l (by decide) (by decide)] at h0
  rw [walk,walk_mod _ 0 _ 1 l (by decide) (by decide)] at h2
  have h1 : sweep (-1) 0 (1::l) → (1+l.sum)%3 ≠ 1 := by
    intro h
    rw [sweep] at h
    omega
  have hc : (1+l.sum)%3 = 0 ∨ (1+l.sum)%3 = 1 ∨ (1+l.sum)%3 = 2 := by omega
  simp [List.sum_cons] at h0 h2
  rw [h0,h2]
  rcases hc with h|h|h
  · simp [h,bit]
  · have hh : ¬sweep (-1) 0 (1::l) := fun hs => h1 hs h
    simp [hh,bit]
  · simp [h,bit]


def products (a : Int) : List Int → List Int
  | [] => []
  | b :: l => (a*b) :: products (a*b) l


def minusTotal (n : Nat) : Int := total n (fun l => bit (sweep (-1) 0 (1::l)))

theorem minus_paths (n : Nat) : minusTotal n = paths n 1 0 + paths n 0 1 := by
  unfold minusTotal paths
  rw [← total_add]
  apply total_congr
  exact fun l _ => split_neg l

theorem minus_pair (n : Nat) : minusTotal (n+2) = 2*minusTotal n := by
  rw [minus_paths,minus_paths,path_two,path_pos]
  cases n with
  | zero => rw [path_zero]; simp [paths,total,walk,bit]
  | succ n => rw [path_two,path_pos]; omega

theorem minus_count (n : Nat) :
    minusTotal n = if (n+1)%2 = 0 then 2^((n+1)/2) else 0 := by
  match n with
  | 0 => rw [minus_paths]; simp [paths,total,walk,bit]
  | 1 => rw [minus_paths,path_pos,path_zero]; simp [paths,total,walk,bit]
  | n+2 =>
    rw [minus_pair,minus_count n,
      show (n+2+1)%2 = (n+1)%2 by omega,
      show (n+2+1)/2 = (n+1)/2 + 1 by omega, Int.pow_succ]
    split <;> omega

/-! ## Changing variables from gap signs to cumulative signs -/

theorem sum_products (n : Nat) (a : Int) (ha : a = 1 ∨ a = -1) (f : List Int → Int) :
    total n (fun l => f (products a l)) = total n f := by
  induction n generalizing a f with
  | zero => rfl
  | succ n ih =>
    rw [total,total]
    simp only [products]
    rw [ih (a*1) (by rcases ha with h|h <;> simp [h])
           (fun l => f (a*1::l)),
        ih (a*(-1)) (by rcases ha with h|h <;> simp [h])
           (fun l => f (a*(-1)::l))]
    rcases ha with h|h <;> simp [h,Int.add_comm]

theorem sum_last (n : Nat) (f : List Int → Int) :
    total (n+1) f = total n (fun l => f (l++[1])) +
      total n (fun l => f (l++[-1])) := by
  induction n generalizing f with
  | zero => rfl
  | succ n ih =>
    rw [total,ih,ih]
    simp only [List.cons_append,total]
    omega

def score (u : List Int) : Int :=
  bit ((-1:Int) ∈ u ∧ sweep (u.getLastD 1) 0 (1::u.dropLast))

theorem score_last (l : List Int) (q : Int) : score (l++[q]) =
    bit (((-1:Int) ∈ l ∨ -1=q) ∧ sweep q 0 (1::l)) := by
  simp [score]

def formula (k : Nat) : Int :=
  (2^(k-1) + (-1:Int)^k)/3 - bit ((k:Int)%3 = 0) +
    (if k%2 = 0 then 2^(k/2) else 0)

theorem count_products (n : Nat) :
    total (n+1) (fun l => score (products 1 l)) = formula (n+1) := by
  rw [sum_products (n+1) 1 (Or.inl rfl) score,sum_last]
  simp only [score_last,show (-1:Int) ≠ 1 by decide,or_false,or_true,true_and]
  change total n (fun l => bit (plus l)) + minusTotal n = _
  rw [plus_count,minus_count]
  rfl

theorem products_neg (l : List Int) (h : Signed l) :
    (-1 : Int) ∈ products 1 l ↔ (-1 : Int) ∈ l := by
  induction l with
  | nil => simp [products]
  | cons b l ih =>
    have t : Signed l := fun x hx => h x (by simp [hx])
    rcases h b (by simp) with rfl|rfl <;> simp [products,ih t]

end
end SurvivalCount

