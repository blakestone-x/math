import Mitchell.Upper
import Mathlib.Data.Nat.Choose.Bounds
import Mathlib.Analysis.SpecialFunctions.Log.Basic
namespace Mitchell
noncomputable section

theorem factorT_pos (P : Params) (a : ℕ) : 0<factorT P a := by
  induction a with
  | zero => simp [factorT]
  | succ a ih =>
    cases a with
    | zero => simp [factorT]
    | succ a => change 0<factorT P (a+2); rw [factorT_step P (a+2) (by omega)]; exact Nat.mul_pos (show 0<P.t (a+2) by have := (P.ht (a+2)).1; omega) ih

theorem factorT_mono (P : Params) {a b : ℕ} (h : a≤b) : factorT P a≤factorT P b := by
  induction b,h using Nat.le_induction with
  | base => rfl
  | succ b hb ih =>
    apply ih.trans
    cases b with
    | zero => simp [factorT]
    | succ b =>
      change factorT P (b+1)≤factorT P (b+2)
      rw [factorT_step P (b+2) (by omega)]
      exact Nat.le_mul_of_pos_left _ (show 0<P.t (b+2) by have := (P.ht (b+2)).1; omega)

theorem high_card (P : Params) (m : ℕ) :
    (high P m).card=P.S.card^(factorT P P.r*m.choose P.r) :=
  count_formula P m P.r (by have := P.hr; omega) (by rfl)

theorem high_mono_step (P : Params) (m : ℕ) : (high P m).card≤(high P (m+1)).card := by
  unfold high
  rw [count_level_step P m P.r P.hr (by rfl)]
  have h : 0<(words P m (P.r-1)).card := Finset.card_pos.mpr (words_nonempty P m _)
  exact Nat.le_mul_of_pos_right _ (pow_pos h _)

theorem d_card_step (P : Params) (m : ℕ) :
    (words P (m+1) (P.r+1)).card=(high P m).card := by
  rw [words,rule_d,Finset.singleton_biUnion,expand_card _ _ (words_length P m)]
  simp [List.map_replicate,List.prod_replicate,words_zero,high]

theorem d_card_le (P : Params) (m : ℕ) :
    (words P m (P.r+1)).card≤(high P m).card := by
  cases m with
  | zero => simp [words,high]
  | succ m => rw [d_card_step]; exact high_mono_step P m

def errExponent (P : Params) (m : ℕ) : ℕ := factorT P P.r*(m+1)^(P.r-1)
def lowBound (P : Params) (m : ℕ) : ℕ := P.r*P.S.card^(errExponent P m)

theorem low_card_le (P : Params) (m : ℕ) :
    (low P m).card≤lowBound P m := by
  apply Finset.card_biUnion_le.trans
  have h : ∀ a∈Finset.range P.r, (words P m a).card≤P.S.card^(errExponent P m) := by
    intro a ha
    have har := Finset.mem_range.mp ha
    by_cases ha0 : a=0
    · subst a; rw [words_zero,Finset.card_singleton]
      exact Nat.one_le_pow _ _ (by have := P.hs; omega)
    · rw [count_formula P m a (by omega) (by omega)]
      apply Nat.pow_le_pow_right (by have := P.hs; omega)
      unfold errExponent
      apply Nat.mul_le_mul (factorT_mono P (by omega))
      calc
        m.choose a ≤ m^a := Nat.choose_le_pow m a
        _ ≤ (m+1)^a := Nat.pow_le_pow_left (by omega) _
        _ ≤ (m+1)^(P.r-1) := Nat.pow_le_pow_right (by omega) (by omega)
  apply (Finset.sum_le_sum h).trans
  simp [lowBound]

theorem p_upper_clean (P : Params) (m : ℕ) :
    p P (P.k^m) ≤ 6*(P.k^m)*(high P m).card*(lowBound P m)^2 := by
  let L := P.k^m
  let H := (high P m).card
  let B := lowBound P m
  have hL : 1≤L := pow_pos (show 0<P.k by have := P.hk; omega) m
  have hH : 1≤H := Finset.card_pos.mpr (words_nonempty P m P.r)
  have hB : 1≤B := by
    unfold B lowBound; exact Nat.mul_pos (by have := P.hr; omega) (pow_pos (by have := P.hs; omega) _)
  have hLow : (low P m).card≤B := low_card_le P m
  have hd : (words P m (P.r+1)).card≤H := d_card_le P m
  have hp := p_upper_raw P m
  change p P L ≤ 6*L*H*B^2
  have hp' : p P L≤B+H+H+L*(B^2+2*B*H) := by
    apply hp.trans; gcongr
  have hprod : B≤L*H*B^2 := by
    calc
      B ≤ B^2 := by nlinarith
      _ ≤ L*H*B^2 := Nat.le_mul_of_pos_left _ (Nat.mul_pos hL hH)
  have hHprod : H≤L*H*B^2 := by
    calc
      H ≤ L*H := Nat.le_mul_of_pos_left _ hL
      _ ≤ L*H*B^2 := Nat.le_mul_of_pos_right _ (pow_pos hB _)
  have hBsq : L*B^2≤L*H*B^2 := by
    gcongr
    exact Nat.le_mul_of_pos_right _ hH
  have hBH : L*(2*B*H)≤2*(L*H*B^2) := by
    have hh : B≤B^2 := by nlinarith
    calc
      L*(2*B*H) = 2*(L*H*B) := by ring
      _ ≤ 2*(L*H*B^2) := by gcongr
  rw [Nat.mul_add] at hp'
  have hgoal : 6*L*H*B^2=6*(L*H*B^2) := by ring
  rw [hgoal]
  omega

theorem p_scale_log_sandwich (P : Params) (m : ℕ) :
    (factorT P P.r*m.choose P.r:ℝ)*Real.log P.S.card ≤ Real.log (p P (P.k^m)) ∧
    Real.log (p P (P.k^m)) ≤
      (factorT P P.r*m.choose P.r:ℝ)*Real.log P.S.card+
      Real.log 6+(m:ℝ)*Real.log P.k+2*Real.log P.r+
      2*(errExponent P m:ℝ)*Real.log P.S.card := by
  have hS : (0:ℝ)<P.S.card := by exact_mod_cast (show 0<P.S.card by have := P.hs; omega)
  have hk : (0:ℝ)<P.k := by exact_mod_cast (show 0<P.k by have := P.hk; omega)
  have hr : (0:ℝ)<P.r := by exact_mod_cast (show 0<P.r by have := P.hr; omega)
  have hlo := p_lower P m
  have hu := p_upper_clean P m
  rw [high_card,lowBound] at hu
  have hloR : (P.S.card:ℝ)^(factorT P P.r*m.choose P.r) ≤ (p P (P.k^m):ℝ) := by exact_mod_cast hlo
  have huR : (p P (P.k^m):ℝ) ≤ 6*(P.k:ℝ)^m*(P.S.card:ℝ)^(factorT P P.r*m.choose P.r)*
      ((P.r:ℝ)*(P.S.card:ℝ)^(errExponent P m))^2 := by exact_mod_cast hu
  have hp : (0:ℝ)<p P (P.k^m) := (pow_pos hS _).trans_le hloR
  have hlog1 := Real.log_le_log (pow_pos hS _) hloR
  rw [Real.log_pow] at hlog1
  have hlog2 := Real.log_le_log hp huR
  rw [Real.log_mul (by positivity) (by positivity),
    Real.log_mul (by positivity) (by positivity),
    Real.log_mul (by positivity) (by positivity),
    Real.log_pow,Real.log_pow,Real.log_pow,
    Real.log_mul hr.ne' (by positivity),Real.log_pow] at hlog2
  push_cast at hlog1 hlog2
  constructor <;> nlinarith

end
end Mitchell

#print axioms Mitchell.factorT_pos
#print axioms Mitchell.factorT_mono
#print axioms Mitchell.high_card
#print axioms Mitchell.high_mono_step
#print axioms Mitchell.d_card_step
#print axioms Mitchell.d_card_le
#print axioms Mitchell.low_card_le
#print axioms Mitchell.p_upper_clean
#print axioms Mitchell.p_scale_log_sandwich
