import Bridge
/-! From the periodic sign word to its exact modular survivor count. -/
namespace SurvivalCount
open Rotations
noncomputable section

def survives3 (l : List Int) : Prop :=
  (-1 : Int) ∈ l ∧ ∀ i, i < l.length → ¬ (3:Int) ∣ raw (stream l) i l.length

def survivorCount (k : Nat) : Int := total k (fun l => bit (survives3 l))

theorem score_agrees (l : List Int) (hs : Signed l) :
    bit (survives3 l) = score (products 1 l) := by
  unfold survives3 score
  rw [stream_iff_sweep l hs,products_neg l hs]
  by_cases hm : (-1:Int) ∈ l
  · have hne : products 1 l ≠ [] := by
      intro he
      have h := (products_neg l hs).mpr hm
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

theorem exact_binary_count (k : Nat) (hk : 1 ≤ k) :
    survivorCount k =
      (2^(k-1) + (-1:Int)^k)/3 - bit ((k:Int)%3 = 0) +
      (if k%2 = 0 then 2^(k/2) else 0) := by
  cases k with
  | zero => omega
  | succ n =>
    rw [show survivorCount (n+1) = total (n+1) (fun l => score (products 1 l))
          from total_congr score_agrees]
    exact count_products n

theorem seven_gaps : survivorCount 7 = 21 := by
  rw [exact_binary_count 7 (by decide)]
  simp [bit]
  <;> decide

theorem counterexample_binary :
    let e := stream [-1,-1,1,1,1,1,1]
    (∀ i, i < 7 → raw e i 7 ≠ 0) ∧ raw e 0 7 = 6 ∧ (3:Int) ∣ raw e 0 7 := by
  intro e
  constructor
  · intro i hi
    have h : i=0 ∨ i=1 ∨ i=2 ∨ i=3 ∨ i=4 ∨ i=5 ∨ i=6 := by omega
    rcases h with rfl|rfl|rfl|rfl|rfl|rfl|rfl <;> unfold e <;> decide
  · unfold e; decide

end
end SurvivalCount
