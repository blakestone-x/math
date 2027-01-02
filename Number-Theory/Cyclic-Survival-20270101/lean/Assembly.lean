import Positive
import Main

/-!
# Splitting the cyclic count at an arbitrary integer modulus

The raw periodic signs are changed bijectively to the list of their prefix
products. The final product specifies which of the two cut tests to use.
-/
namespace Assembly
open SurvivalCount Rotations
noncomputable section

def survives (F : Int) (l : List Int) : Prop :=
  (-1 : Int) ∈ l ∧ ∀ i, i < l.length → ¬ F ∣ raw (stream l) i l.length

def count (k : Nat) (F : Int) : Int := total k (fun l => bit (survives F l))

def negCut (F a : Int) : List Int → Prop
  | [] => True
  | b::l => ¬ F ∣ (l.sum - a) ∧ negCut F (a+b) l

def negative (n : Nat) (F : Int) : Int :=
  total n (fun l => bit (negCut F 0 (1::l)))

/-- The test for final product q and running prefix sum a. -/
def cuts (F q a : Int) : List Int → Prop
  | [] => True
  | b::l => ¬ F ∣ (b + l.sum + q*(a+b)) ∧ cuts F q (a+b) l

variable {t : Nat → Int} {k : Nat} {q : Int}

theorem cuts_range (F : Int) (ht : IsTwisted t k q) (i n : Nat) (h : i+n=k) :
    cuts F q (window t 0 i) ((List.range' i n).map t) ↔
      ∀ j, i ≤ j → j < k → ¬ F ∣ W t k j := by
  induction n generalizing i with
  | zero =>
    rw [List.range'_zero, List.map_nil, cuts]
    exact ⟨fun _ j lo hi => by omega, fun _ => trivial⟩
  | succ n ih =>
    have ha : window t 0 (i+1) = window t 0 i + t i := by
      rw [window_right, Nat.zero_add]
    rw [List.range'_succ, List.map_cons, cuts, ← cut_formula ht i n h, ← ha,
      ih (i+1) (by omega)]
    constructor
    · rintro ⟨h0, h1⟩ j lo hi
      by_cases eq : i = j
      · subst j; exact h0
      · exact h1 j (by omega) hi
    · intro all
      exact ⟨all i (by omega) (by omega), fun j lo hi => all j (by omega) hi⟩

theorem cuts_iff (F : Int) (hs : IsSigned t) (ht : IsTwisted t k q) :
    cuts F q 0 ((List.range k).map t) ↔ Survives t k F := by
  rw [survives_iff hs,List.range_eq_range']
  simpa [window] using cuts_range F ht 0 k (Nat.zero_add k)

theorem cuts_pos (F : Int) (l : List Int) (hl : Signed l) :
    cuts F 1 0 l ↔ Survives (stream l) l.length F := by
  have ht : IsTwisted (stream l) l.length 1 := by
    intro i
    rw [Int.one_mul]
    exact stream_periodic l i
  rw [← cuts_iff F (stream_signed hl) ht,stream_range]

theorem cuts_neg (F a : Int) (l : List Int) : cuts F (-1) a l ↔ negCut F a l := by
  induction l generalizing a with
  | nil => rfl
  | cons b l ih =>
    rw [cuts,negCut,ih,Int.neg_one_mul,show b + l.sum + -(a+b) = l.sum - a by omega]

def cutScore (F : Int) (u : List Int) : Int :=
  bit ((-1 : Int) ∈ u ∧ cuts F (u.getLastD 1) 0 (1::u.dropLast))

theorem score_iff (F : Int) (l : List Int) (hl : Signed l) :
    bit (survives F l) = cutScore F (products 1 l) := by
  unfold survives cutScore
  rw [raw_survives (stream_signed hl),
    ← cuts_iff F (pref_signed (stream_signed hl)) (pref_twist (stream_periodic l)),
    products_neg l hl]
  by_cases hm : (-1 : Int) ∈ l
  · have hne : products 1 l ≠ [] := by
      intro he
      have h := (products_neg l hl).mpr hm
      simp [he] at h
    have h := stream_products l
    have hlast := congrArg (fun v : List Int => v.getLastD 1) h
    have hdrop := congrArg List.dropLast h
    cases he : products 1 l with
    | nil => contradiction
    | cons b t =>
      rw [he] at hlast hdrop
      simp at hlast hdrop
      simp [hlast,hdrop,hm]
  · simp [hm]

/-- The signed count for k=n+1 from the raw cuts, including the mixed-word restriction. -/
theorem split (n : Nat) (F : Int) :
    count (n+1) F = Positive.formula n F + negative n F := by
  rw [count,show total (n+1) (fun l => bit (survives F l)) =
          total (n+1) (fun l => cutScore F (products 1 l)) from total_congr (score_iff F),
      sum_products (n+1) 1 (Or.inl rfl) (cutScore F),sum_last,← Positive.count]
  congr 1
  · unfold Positive.survivors
    apply Positive.total_length
    intro l h hl
    subst n
    simp [cutScore,show (-1:Int) ≠ 1 by decide,cuts_pos F (1::l) (by simpa [Signed] using hl)]
  · unfold negative
    apply total_congr
    intro l _
    simp [cutScore,cuts_neg]

/-! ## Negative-product sector via the antiperiodic extension -/

def anti (l : List Int) (i : Nat) : Int :=
  if (i/l.length)%2 = 0 then stream l i else -stream l i

theorem anti_signed {l : List Int} (hl : Signed l) : IsSigned (anti l) := by
  intro i
  have hs := stream_signed hl i
  unfold anti
  split <;> omega

theorem anti_twist (l : List Int) (h : 0 < l.length) :
    IsTwisted (anti l) l.length (-1) := by
  intro i
  rw [anti,anti,Nat.add_div_right i h,stream_periodic l i,Int.neg_one_mul]
  split <;> split <;> omega

theorem anti_range (l : List Int) : (List.range l.length).map (anti l) = l := by
  apply List.ext_getElem (by simp)
  intro i hi hi'
  rw [List.getElem_map,List.getElem_range,anti,Nat.div_eq_of_lt hi',if_pos (by decide),
    stream_entry l i hi']

theorem negCut_iff (F : Int) (l : List Int) (hl : Signed l) (hp : 0 < l.length) :
    negCut F 0 l ↔ Survives (anti l) l.length F := by
  rw [← cuts_neg,← cuts_iff F (anti_signed hl) (anti_twist l hp),anti_range]

theorem total_one (n : Nat) : total n (fun _ => 1) = 2^n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [total,ih,Int.pow_succ,Int.mul_comm,Int.two_mul]

theorem negative_odd (n : Nat) (F : Int) (hn : (n+1)%2 = 1) :
    negative n F = 0 := by
  unfold negative
  conv => rhs; rw [← total_zero n]
  apply Positive.total_length
  intro l h hl
  have hs : Signed (1::l) := by simpa [Signed] using hl
  have hp : 0 < (1::l).length := by simp
  have hodd : (1::l).length%2 = 1 := by simpa [h] using hn
  rw [negCut_iff F _ hs hp]
  exact if_neg (negative_odd_fails (anti_signed hs) (anti_twist _ hp) hodd)

theorem negative_even (n : Nat) (F : Int) (hn : (n+1)%2 = 0) (hf : F%2 = 0) :
    negative n F = 2^n := by
  unfold negative
  rw [← total_one n]
  apply Positive.total_length
  intro l h hl
  have hs : Signed (1::l) := by simpa [Signed] using hl
  have heven : (1::l).length%2 = 0 := by simpa [h] using hn
  rw [negCut_iff F _ hs (by simp)]
  exact if_pos (even_modulus (anti_signed hs) heven hf)

theorem odd_count (n : Nat) (F : Int) (hn : (n+1)%2 = 1) :
    count (n+1) F = Positive.formula n F := by
  rw [split,negative_odd n F hn,Int.add_zero]

theorem even_count (n : Nat) (F : Int) (hn : (n+1)%2 = 0) (hf : F%2 = 0) :
    count (n+1) F = Positive.formula n F + 2^n := by
  rw [split,negative_even n F hn hf]

theorem nonconstant_count (k : Nat) :
    total k (fun l => bit ((-1:Int) ∈ l)) = 2^k-1 := by
  induction k with
  | zero => simp [total,bit]
  | succ k ih =>
    rw [total]
    simp only [List.mem_cons,show (-1:Int) ≠ 1 by decide,false_or,true_or]
    rw [ih,show bit True = 1 by simp [bit],total_one,Int.pow_succ]
    omega

/-- Even modulus and even length allow every word except the excluded all-plus word. -/
theorem all_even_count (k : Nat) (F : Int) (hk : k%2 = 0) (hf : F%2 = 0) :
    count k F = 2^k - 1 := by
  rw [count,← nonconstant_count]
  apply Positive.total_length
  intro l h hl
  subst k
  have hr : ∀ i, i < l.length → ¬ F ∣ raw (stream l) i l.length :=
    (raw_survives (stream_signed hl)).mpr (even_modulus (pref_signed (stream_signed hl)) hk hf)
  rw [survives,and_iff_left hr]
end
end Assembly
