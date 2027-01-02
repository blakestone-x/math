import Rotations
import Count

/-!
# Linking the prefix list calculation to the cyclic words

The sweep records the prefix sum just before each cut. The theorem
raw_iff_sweep relates its modulus-three check to all actual rotations.
-/

namespace Rotations

open SurvivalCount

variable {t e : Nat → Int} {k : Nat} {q : Int}

theorem window_append (t : Nat → Int) (i n m : Nat) :
    window t i (n+m) = window t i n + window t (i+n) m := by
  induction n generalizing i with
  | zero => simp [window]
  | succ n ih =>
    rw [show n+1+m = n+m+1 by omega, window, window, ih, show i+1+n = i+(n+1) by omega]
    omega

theorem window_shift (ht : IsTwisted t k q) (i n : Nat) :
    window t (i+k) n = q * window t i n := by
  induction n generalizing i with
  | zero => simp [window]
  | succ n ih =>
    rw [window, window, ht, show i+k+1 = i+1+k by omega, ih, Int.mul_add]

theorem list_sum_window (t : Nat → Int) (i n : Nat) :
    ((List.range' i n).map t).sum = window t i n := by
  induction n generalizing i with
  | zero => simp [window]
  | succ n ih =>
    rw [List.range'_succ, List.map_cons, List.sum_cons, ih, window]

theorem cut_formula (ht : IsTwisted t k q) (i n : Nat) (h : i+(n+1)=k) :
    W t k i = t i + ((List.range' (i+1) n).map t).sum + q * (window t 0 i + t i) := by
  rw [W, show k+1 = n+1+(i+1) by omega, window_append, h,
    ← Nat.zero_add k, window_shift ht, window_right t 0 i, Nat.zero_add,
    window, list_sum_window]

theorem sweep_range (ht : IsTwisted t k q) (i n : Nat) (h : i+n=k) :
    sweep q (window t 0 i) ((List.range' i n).map t) ↔
      ∀ j, i ≤ j → j < k → ¬ (3 : Int) ∣ W t k j := by
  induction n generalizing i with
  | zero =>
    rw [List.range'_zero, List.map_nil, sweep]
    exact ⟨fun _ j lo hi => by omega, fun _ => trivial⟩
  | succ n ih =>
    have ha : window t 0 (i+1) = window t 0 i + t i := by
      rw [window_right, Nat.zero_add]
    rw [List.range'_succ, List.map_cons, sweep, ← cut_formula ht i n h, ← ha,
      ih (i+1) (by omega)]
    simp only [Ne, ← Int.dvd_iff_emod_eq_zero]
    constructor
    · rintro ⟨h0, h1⟩ j lo hi
      by_cases eq : i = j
      · subst j; exact h0
      · exact h1 j (by omega) hi
    · intro all
      exact ⟨all i (by omega) (by omega), fun j lo hi => all j (by omega) hi⟩

theorem sweep_iff_survives (hs : IsSigned t) (ht : IsTwisted t k q) :
    sweep q 0 ((List.range k).map t) ↔ Survives t k 3 := by
  rw [survives_iff hs, List.range_eq_range']
  simpa [window] using sweep_range ht 0 k (Nat.zero_add k)

theorem raw_iff_sweep (he : IsSigned e) (hp : Periodic e k) :
    (∀ i, i < k → ¬ (3 : Int) ∣ raw e i k) ↔
      sweep (pref e k) 0 ((List.range k).map (pref e)) := by
  rw [raw_survives he, sweep_iff_survives (pref_signed he) (pref_twist hp)]


/-! ## From a finite list to periodic signs and their prefix list -/

/-- Repeat a list as a stream. The empty list gives the constant +1 stream. -/
def stream (l : List Int) (i : Nat) : Int := (l[i % l.length]?).getD 1

theorem stream_signed {l : List Int} (hl : SurvivalCount.Signed l) : IsSigned (stream l) := by
  intro i
  unfold stream
  by_cases h : i % l.length < l.length
  · rw [List.getElem?_eq_getElem h, Option.getD_some]
    exact hl _ (List.getElem_mem h)
  · rw [List.getElem?_eq_none (by omega : l.length ≤ i % l.length)]
    exact Or.inl rfl

theorem stream_periodic (l : List Int) : Periodic (stream l) l.length := by
  intro i
  simp only [stream, Nat.add_mod_right]

theorem stream_entry (l : List Int) (i : Nat) (hi : i < l.length) : stream l i = l[i] := by
  rw [stream, Nat.mod_eq_of_lt hi, List.getElem?_eq_getElem hi, Option.getD_some]

theorem stream_range (l : List Int) : (List.range l.length).map (stream l) = l := by
  apply List.ext_getElem (by simp)
  intro i hi hi'
  rw [List.getElem_map, List.getElem_range, stream_entry l i hi']

theorem products_segment (e : Nat → Int) (i n : Nat) :
    SurvivalCount.products (pref e i) ((List.range' i n).map e) =
      (List.range' (i+1) n).map (pref e) := by
  induction n generalizing i with
  | zero => simp [SurvivalCount.products]
  | succ n ih =>
    rw [List.range'_succ, List.range'_succ, List.map_cons, List.map_cons,
      SurvivalCount.products, show pref e i * e i = pref e (i+1) by rfl, ih]

theorem stream_products (l : List Int) :
    1 :: SurvivalCount.products 1 l =
      ((List.range l.length).map (pref (stream l))) ++ [pref (stream l) l.length] := by
  have h := products_segment (stream l) 0 l.length
  rw [← List.range_eq_range', stream_range, pref] at h
  rw [h, show [pref (stream l) l.length] = [l.length].map (pref (stream l)) by rfl,
      ← List.map_append, ← List.range_succ, List.range_eq_range', List.range'_succ,
      List.map_cons, pref]

theorem stream_iff_sweep (l : List Int) (hl : SurvivalCount.Signed l) :
    (∀ i, i < l.length → ¬ (3 : Int) ∣ raw (stream l) i l.length) ↔
      sweep (pref (stream l) l.length) 0 ((List.range l.length).map (pref (stream l))) :=
  raw_iff_sweep (stream_signed hl) (stream_periodic l)

end Rotations
