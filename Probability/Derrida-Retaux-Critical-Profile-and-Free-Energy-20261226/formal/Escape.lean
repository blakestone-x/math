/-
  The clipped two-summand recursion in the escape lemma, in units h.
  Outside the cone 1 ≤ k ≤ R−i the auxiliary array is irrelevant.
-/
import Std

namespace Escape

def total (f : Nat → Rat) : Nat → Rat
  | 0 => 0
  | n+1 => total f n + f n

def conv (f : Nat → Rat) (k : Nat) : Rat :=
  total (fun b => f (b+1) * f (k-b)) k

def trajectory (u v : Rat) : Nat → Nat → Rat
  | 0 => fun _ => 1
  | i+1 => fun k =>
      min 8 (u * trajectory u v i (k+1) + v * conv (trajectory u v i) k)

def discount (h : Rat) (i : Nat) : Rat := 1 - 8*h*(i:Rat)

def area : Nat → Nat → Rat
  | 0, _ => 0
  | i+1, k => area i (k+1) + (k:Rat)

theorem mul_both {a b c d : Rat} (hab : a ≤ b) (hcd : c ≤ d)
    (ha : 0 ≤ a) (hc : 0 ≤ c) : a*c ≤ b*d :=
  Rat.le_trans (Rat.mul_le_mul_of_nonneg_right hab hc)
    (Rat.mul_le_mul_of_nonneg_left hcd (Rat.le_trans ha hab))

theorem conv_floor {k : Nat} {f : Nat → Rat}
    (hf : ∀ j, 0 < j → j ≤ k → 1/2 ≤ f j) :
    (k:Rat)/4 ≤ conv f k := by
  suffices h : ∀ n ≤ k, (n:Rat)/4 ≤ total (fun b => f (b+1) * f (k-b)) n from h k (by omega)
  intro n hn
  induction n with
  | zero => simp [total]; grind
  | succ n ih =>
    have ha := mul_both (hf (n+1) (by omega) hn) (hf (k-n) (by omega) (by omega))
      (by grind) (by grind)
    have hb := ih (by omega)
    rw [total]
    grind

theorem area_nn (i k : Nat) : 0 ≤ area i k := by
  induction i generalizing k with
  | zero => simp [area]
  | succ i ih =>
    rw [area]
    have hi := ih (k+1)
    have : 0 ≤ (k:Rat) := Rat.natCast_nonneg
    grind

theorem area_id (i k : Nat) :
    2 * area i k = (i:Rat)*(2*(k:Rat)+(i:Rat)-1) := by
  induction i generalizing k with
  | zero => simp [area]
  | succ i ih =>
    rw [area]
    have hi := ih (k+1)
    grind

theorem disc_range {h : Rat} {L i : Nat} (hn : 0 ≤ h) (hL : 16*h*(L:Rat) ≤ 1)
    (hi : i ≤ L) : 1/2 ≤ discount h i ∧ discount h i ≤ 1 := by
  unfold discount
  have hh := Rat.mul_le_mul_of_nonneg_left (Rat.natCast_le_natCast.mpr hi) hn
  have hx := Rat.mul_nonneg hn (Rat.natCast_nonneg (a:=i))
  grind

theorem disc_step {h u : Rat} (i : Nat) (hu : 1-8*h ≤ u)
    (hd : 0 ≤ discount h i) :
    discount h (i+1) ≤ u*discount h i := by
  have hprod := Rat.mul_le_mul_of_nonneg_right hu hd
  have hs : 0 ≤ h*h := by
    rcases @Rat.le_total 0 h with hp|hp
    · exact Rat.mul_nonneg hp hp
    · have := Rat.mul_nonneg (a:=-h) (b:=-h) (by grind) (by grind)
      grind
  have hh := Rat.mul_nonneg hs (Rat.natCast_nonneg (a:=i))
  unfold discount at *
  grind

theorem trajectory_floor {h u v : Rat} {L : Nat}
    (hn : 0 ≤ h) (hsmall : 8*h ≤ 1)
    (hL : 16*h*(L:Rat) ≤ 1)
    (hu : 1-8*h ≤ u) (hv : h/4 ≤ v)
    (i : Nat) (hi : i ≤ L) (k : Nat) (hk : 0 < k) :
    discount h i ≤ trajectory u v i k := by
  induction i generalizing k with
  | zero => simp [discount, trajectory]; grind
  | succ i ih =>
    obtain ⟨hlo,hup⟩ := disc_range hn hL (by omega : i ≤ L)
    have hk1 := ih (by omega) (k+1) (by omega)
    have hm := Rat.mul_le_mul_of_nonneg_left hk1 (by grind : 0 ≤ u)
    have hg := disc_step i hu (by grind : 0 ≤ discount h i)
    have hc : (k:Rat)/4 ≤ conv (trajectory u v i) k :=
      conv_floor (fun j hj _ => Rat.le_trans hlo (ih (by omega) j hj))
    have hx : 0 ≤ (k:Rat) := Rat.natCast_nonneg
    have hv0 := Rat.mul_nonneg (by grind : 0 ≤ v) (by grind : 0 ≤ conv (trajectory u v i) k)
    have hd := disc_range hn hL hi
    simp only [trajectory,Rat.min_def]
    split <;> grind

theorem trajectory_bound {h u v : Rat} {L : Nat}
    (hn : 0 ≤ h) (hsmall : 8*h ≤ 1)
    (hL : 16*h*(L:Rat) ≤ 1)
    (hu : 1-8*h ≤ u) (hv : h/4 ≤ v)
    (i : Nat) (hi : i ≤ L) (k : Nat) (hk : 0 < k) :
    min (8 * discount h i) (discount h i * (h/16) * area i k)
        ≤ trajectory u v i k := by
  induction i generalizing k with
  | zero =>
    rw [trajectory,area,discount,Rat.min_def]
    split <;> grind
  | succ i ih =>
    obtain ⟨hlo,_⟩ := disc_range hn hL (by omega : i ≤ L)
    obtain ⟨hnew,hup⟩ := disc_range hn hL hi
    have hk1 := ih (by omega) (k+1) (by omega)
    have hm := Rat.mul_le_mul_of_nonneg_left hk1 (by grind : 0 ≤ u)
    have hg := disc_step i hu (by grind : 0 ≤ discount h i)
    have hc : (k:Rat)/4 ≤ conv (trajectory u v i) k :=
      conv_floor (fun j hj _ => Rat.le_trans hlo
        (trajectory_floor hn hsmall hL hu hv i (by omega) j hj))
    have hx : 0 ≤ (k:Rat) := Rat.natCast_nonneg
    have hb := mul_both hv hc (by grind) (by grind)
    have hak := Rat.mul_nonneg hn hx
    have hah := Rat.mul_nonneg hn (area_nn i (k+1))
    have hh1 := Rat.mul_le_mul_of_nonneg_right hg hah
    have hh2 := Rat.mul_le_mul_of_nonneg_right hup hak
    simp only [trajectory,area]
    rw [Rat.min_def] at hm
    rw [Rat.min_def,Rat.min_def]
    split at hm <;> split <;> split <;> grind

/-- For every positive site in the cone, L iterations more than compensate
    for the truncation and quadruple the tilted floor. -/
theorem halving {h u v : Rat} {L : Nat}
    (hn : 0 ≤ h) (hsmall : 8*h ≤ 1)
    (hL : 16*h*(L:Rat) ≤ 1)
    (hbig : 256 ≤ h*(L:Rat)*(L:Rat))
    (hu : 1-8*h ≤ u) (hv : h/4 ≤ v)
    (k : Nat) (hk : 0 < k) :
    4 ≤ trajectory u v L k := by
  have ha := trajectory_bound hn hsmall hL hu hv L (by omega) k hk
  have hd := (disc_range hn hL (Nat.le_refl L)).1
  have hnL : 0 ≤ (L:Rat) := Rat.natCast_nonneg
  have hnk : (1:Rat) ≤ (k:Rat) := by
    have hx := Rat.natCast_le_natCast.mpr (show 1 ≤ k by omega)
    simpa using hx
  have hnkL := Rat.mul_le_mul_of_nonneg_left hnk hnL
  have harea : (L:Rat)*(L:Rat) ≤ 2*area L k := by rw [area_id]; grind
  have hm := Rat.mul_le_mul_of_nonneg_left harea hn
  have hg : 128 ≤ h * area L k := by grind
  have hg2 := mul_both hd hg (by grind) (by grind)
  rw [Rat.min_def] at ha
  split at ha <;> grind

theorem bernoulli {q : Rat} (hq : 0 ≤ q) (hq1 : q ≤ 1) (n : Nat) :
    1-(n:Rat)*q ≤ (1-q)^n := by
  induction n with
  | zero => rw [Rat.pow_zero]; grind
  | succ n ih =>
    have h1 := Rat.mul_le_mul_of_nonneg_right ih (by grind : 0 ≤ 1-q)
    have h2 := Rat.mul_nonneg (Rat.natCast_nonneg (a:=n)) (Rat.mul_nonneg hq hq)
    rw [Rat.pow_succ]
    grind

theorem coeffs {h : Rat} (hn : 0 ≤ h) (hsmall : 16*h ≤ 1)
    {a : Nat} (ha : 1 ≤ a) :
    1-8*h ≤ (1-8*h/(a:Rat))^a ∧
    h/4 ≤ (a:Rat)/2 * (1-8*h/(a:Rat))^(a-1) * h := by
  have ha1 : (1:Rat) ≤ (a:Rat) := by simpa using Rat.natCast_le_natCast.mpr ha
  have hap : (0:Rat) < (a:Rat) := by grind
  have han : (a:Rat) ≠ 0 := by grind
  have hq := Rat.div_mul_cancel (a:=8*h) han
  have hq0 : 0 ≤ 8*h/(a:Rat) := by
    apply Rat.le_of_mul_le_mul_right _ hap
    grind
  have hq1 : 8*h/(a:Rat) ≤ 1 := by
    apply Rat.le_of_mul_le_mul_right _ hap
    grind
  have h1 := bernoulli hq0 hq1 a
  have h2 := bernoulli hq0 hq1 (a-1)
  have hsub := Rat.mul_le_mul_of_nonneg_right
    (Rat.natCast_le_natCast.mpr (show a-1 ≤ a by omega)) hq0
  have h22 : 1/2 ≤ (1-8*h/(a:Rat))^(a-1) := by grind
  have h23 := mul_both ha1 h22 (by grind) (by grind)
  have h24 := Rat.mul_le_mul_of_nonneg_right h23 hn
  grind

/-- Exact constants from the dyadic comparison in the manuscript.
    R=2L, h=2048/R², p=1−8h/a, where a=m−1.
    v includes the normalization by h of the quadratic term. -/
theorem exact_halving {L a k : Nat} (hL : 8192 ≤ L) (ha : 1 ≤ a)
    (hk : 0 < k) (_hkL : k ≤ L) :
    let h := 2048 / ((2*(L:Rat))^2)
    let p := 1-8*h/(a:Rat)
    4 ≤ trajectory (p^a) ((a:Rat)/2 * p^(a-1) * h) L k := by
  intro h p
  have hL0 : (0:Rat) < (L:Rat) := Rat.natCast_pos.mpr (by omega)
  have hL1 : (8192:Rat) ≤ (L:Rat) := by
    simpa using Rat.natCast_le_natCast.mpr hL
  have hLp : 0 < (2*(L:Rat))^2 := by
    have hpos := Rat.mul_lt_mul_of_pos_right hL0 hL0
    grind
  have hval : h * (2*(L:Rat))^2 = 2048 := Rat.div_mul_cancel (a:=2048) (b:=(2*(L:Rat))^2) (Rat.ne_of_gt hLp)
  have hx : 0 ≤ h := by apply Rat.le_of_mul_le_mul_right _ hLp; grind
  have hprod := Rat.mul_le_mul_of_nonneg_left hL1 hx
  have h16 : 16*h*(L:Rat) ≤ 1 := by
    apply Rat.le_of_mul_le_mul_right _ hL0
    grind
  have hsmall : 16*h ≤ 1 := by grind
  have hbig : 256 ≤ h*(L:Rat)*(L:Rat) := by grind
  have hc := coeffs hx hsmall ha
  exact halving hx (by grind) h16 hbig hc.1 hc.2 k hk

/-- The auxiliary tilted array with zero weights outside the shrinking
    positive support, divided by h. -/
def clipped (R : Nat) (u v : Rat) : Nat → Nat → Rat
  | 0 => fun k => if 0 < k ∧ k ≤ R then 1 else 0
  | i+1 => fun k => if 0 < k ∧ k+(i+1) ≤ R then
      min 8 (u * clipped R u v i (k+1) + v * conv (clipped R u v i) k)
    else 0

theorem conv_eq {k : Nat} {f g : Nat → Rat}
    (hf : ∀ j, 0 < j → j ≤ k → f j = g j) :
    conv f k = conv g k := by
  suffices h : ∀ n ≤ k,
      total (fun b => f (b+1) * f (k-b)) n = total (fun b => g (b+1) * g (k-b)) n
      from h k (by omega)
  intro n hn
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [total]
    rw [ih (by omega), hf (n+1) (by omega) hn, hf (k-n) (by omega) (by omega)]

theorem cone_eq (R : Nat) (u v : Rat) {k i : Nat}
    (hk : 0 < k) (hR : k+i ≤ R) :
    clipped R u v i k = trajectory u v i k := by
  induction i generalizing k with
  | zero => simp [clipped,trajectory,hk,show k ≤ R by omega]
  | succ i ih =>
    have hconv : conv (clipped R u v i) k = conv (trajectory u v i) k :=
      conv_eq (fun j hj hjk => ih hj (by omega))
    simp only [clipped,trajectory,ite_eq_left (And.intro hk hR)]
    rw [hconv, ih (by omega : 0 < k+1) (by omega)]

theorem clipped_halving {L a k : Nat} (hL : 8192 ≤ L) (ha : 1 ≤ a)
    (hk : 0 < k) (hkL : k ≤ L) :
    let h := 2048 / ((2*(L:Rat))^2)
    let p := 1-8*h/(a:Rat)
    4 ≤ clipped (2*L) (p^a) ((a:Rat)/2 * p^(a-1) * h) L k := by
  intro h p
  rw [cone_eq (2*L) _ _ hk (by omega)]
  exact exact_halving hL ha hk hkL

#print axioms trajectory_bound
#print axioms halving
#print axioms exact_halving
#print axioms clipped_halving

end Escape
