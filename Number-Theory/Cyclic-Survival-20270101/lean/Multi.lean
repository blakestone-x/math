import General

/-!
# Simultaneous modular survival

A word must pass every cut for each member of a nonempty list of moduli.
The positive term intersects all of the congruence conditions. The negative
term is governed by the least odd modulus, or any member when all are even.
-/

namespace Multi

open Rotations SurvivalCount
noncomputable section

/-- A representative for the negative term. The value on [] is unused. -/
def effective : List Nat → Nat
  | [] => 4
  | a::l => if effective l % 2 = 1 ∧ (a%2 = 0 ∨ effective l ≤ a)
      then effective l else a

theorem effective_mem {L : List Nat} (hne : L ≠ []) : effective L ∈ L := by
  induction L with
  | nil => contradiction
  | cons a l ih =>
    rw [effective]
    split
    · next h =>
      have e : l ≠ [] := by intro e; subst l; simp [effective] at h
      exact List.mem_cons.mpr (Or.inr (ih e))
    · simp

theorem least_odd {L : List Nat} {F : Nat} (hm : F ∈ L) (ho : F%2 = 1) :
    effective L % 2 = 1 ∧ effective L ≤ F := by
  induction L with
  | nil => simp at hm
  | cons a l ih =>
    rw [effective]
    rcases List.mem_cons.mp hm with h|h
    · split <;> omega
    · specialize ih h
      split <;> omega

theorem all_even {L : List Nat} (hne : L ≠ []) :
    effective L % 2 = 0 ↔ ∀ F ∈ L, F%2 = 0 := by
  refine ⟨?_, fun h => h _ (effective_mem hne)⟩
  intro h F hm
  by_cases ho : F%2 = 1
  · have := least_odd hm ho
    omega
  · omega

/-- Every raw sign word is tested at the same rotations for all moduli. -/
def count (k : Nat) (L : List Nat) : Int :=
  total k (fun l => bit (∀ F ∈ L, Assembly.survives F l))

def allowed (n : Nat) (L : List Nat) (j : Nat) : Prop :=
  ∀ F ∈ L, Positive.allowed n F j

def positive (n : Nat) (L : List Nat) : Int :=
  ((List.range n).map (fun i =>
    Positive.choose n (i+1) * bit (allowed n L (i+1)))).sum

def score (L : List Nat) (u : List Int) : Int :=
  bit (∀ F ∈ L, Assembly.cutScore F u = 1)

theorem bit_one (p : Prop) : bit p = 1 ↔ p := by
  by_cases h : p <;> simp [bit,h]

theorem to_products (L : List Nat) (l : List Int) (hl : Signed l) :
    bit (∀ F ∈ L, Assembly.survives F l) = score L (products 1 l) := by
  unfold score
  simp only [← Assembly.score_iff _ l hl,bit_one]

theorem positive_word {L : List Nat} (hne : L ≠ []) (l : List Int) (hl : Signed l) :
    score L (l++[1]) =
      bit (0 < l.count (-1) ∧ allowed l.length L (l.count (-1))) := by
  have hs : Signed (1::l) := by simpa [Signed] using hl
  unfold score
  simp only [Assembly.cutScore,bit_one]
  rw [List.count_pos_iff]
  by_cases hm : (-1:Int) ∈ l
  · simp [hm,Assembly.cuts_pos _ _ hs,Positive.positive_cuts l hl hm,allowed]
  · obtain ⟨F,hF⟩ := List.exists_mem_of_ne_nil L hne
    have hfalse : ¬ ∀ G ∈ L, False := fun h => h F hF
    simp [hm,show (-1:Int) ≠ 1 by decide,hfalse]

theorem positive_count (n : Nat) {L : List Nat} (hne : L ≠ []) :
    total n (fun l => score L (l++[1])) = positive n L := by
  let f := fun j => bit (0 < j ∧ allowed n L j)
  have eq : total n (fun l => score L (l++[1])) =
      total n (fun l => f (l.count (-1))) := by
    apply Positive.total_length
    intro l h hl
    subst n
    exact positive_word hne l hl
  rw [eq,Positive.binomial,List.range_succ_eq_map,List.map_cons,List.sum_cons,List.map_map]
  have hz : f 0 = 0 := by simp [f,bit]
  have hp : ∀ i : Nat, f (i+1) = bit (allowed n L (i+1)) := by
    intro i
    dsimp only [f]
    rw [and_iff_right (show 0 < i+1 by omega)]
  simp [hz,hp,positive,Function.comp_def]

/-- The odd-modulus strips are nested. An even modulus imposes no further
constraint at even lengths. At odd lengths every negative word fails. -/
theorem compress {L : List Nat} (hne : L ≠ []) (hmin : ∀ F ∈ L, 3 ≤ F)
    {k : Nat} {t : Nat → Int} (hs : IsSigned t) (ht : IsTwisted t k (-1)) :
    (∀ F ∈ L, Survives t k F) ↔ Survives t k (effective L) := by
  refine ⟨fun h => h _ (effective_mem hne), ?_⟩
  intro h F hF
  by_cases hk : k%2 = 1
  · exact False.elim (negative_odd_fails hs ht hk h)
  have he : k%2 = 0 := by omega
  by_cases ho : F%2 = 1
  · obtain ⟨hao,hle⟩ := least_odd hF ho
    have hlo := hmin _ (effective_mem hne)
    have hband := (negative_even_criterion hs ht he (F:=effective L)
      (by omega) (by omega)).mp h
    rw [negative_even_criterion hs ht he (by omega) (by omega)]
    intro i hi
    have := hband i hi
    omega
  · exact even_modulus hs he (by omega)

theorem negative_word {L : List Nat} (hne : L ≠ []) (hmin : ∀ F ∈ L, 3 ≤ F)
    (l : List Int) (hl : Signed l) :
    score L (l++[-1]) = bit (Assembly.negCut (effective L) 0 (1::l)) := by
  have hs : Signed (1::l) := by simpa [Signed] using hl
  have hp : 0 < (1::l).length := by simp
  unfold score
  simp only [Assembly.cutScore,bit_one]
  simp [Assembly.cuts_neg,Assembly.negCut_iff _ _ hs hp]
  exact congrArg bit (propext (compress hne hmin (Assembly.anti_signed hs)
    (Assembly.anti_twist _ hp)))

theorem sectors (n : Nat) {L : List Nat} (hne : L ≠ []) (hmin : ∀ F ∈ L, 3 ≤ F) :
    count (n+1) L = positive n L + Assembly.negative n (effective L) := by
  rw [count,show total (n+1) (fun l => bit (∀ F ∈ L, Assembly.survives F l)) =
      total (n+1) (fun l => score L (products 1 l)) from total_congr (to_products L),
    sum_products (n+1) 1 (Or.inl rfl) (score L),sum_last,positive_count n hne]
  congr 1
  exact total_congr (negative_word hne hmin)

/-- Simultaneous version of the labelled survivor formula, with the same
finite binomial correction as in the single-modulus theorem. -/
theorem survivor_formula (k : Nat) (L : List Nat) (hk : 1 ≤ k)
    (hne : L ≠ []) (hmin : ∀ F ∈ L, 3 ≤ F) :
    count k L = positive (k-1) L + Cyclic.correction k (effective L) := by
  cases k with
  | zero => omega
  | succ n =>
    rw [sectors n hne hmin,Nat.add_sub_cancel]
    have h := Cyclic.survivor_formula (n+1) (effective L) (by omega)
      (hmin _ (effective_mem hne))
    rw [Assembly.split,Nat.add_sub_cancel] at h
    omega

end
end Multi
