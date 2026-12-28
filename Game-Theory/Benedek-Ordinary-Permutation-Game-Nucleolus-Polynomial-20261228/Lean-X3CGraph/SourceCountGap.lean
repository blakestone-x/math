import Gap
import Mathlib.Tactic.NormNum

namespace CloneChain

-- The exact combinatorial upper bound of the X3C graph is the hypothesis hb.
-- The exceptional complete-A/no-X/h=3m NO case has value ≤ 12m−1.
theorem x3c_count_strict_gap (m a b h v : ℕ)
    (_hm : 1 ≤ m) (ha : a ≤ 3*m) (hb : b ≤ 6*m) (hh : h ≤ 9*m)
    (hn : 0 < a+b+h) (hp : ¬(a=3*m ∧ b=6*m ∧ h=9*m))
    (hv : v ≤ (if a=3*m then 3*m else 0) +
      (if b=6*m then 6*m else 0) + h + 2*min (a+b) h)
    (hexc : a=3*m → b=0 → h=3*m → v < 12*m)
    (p q r ε : ℚ)
    (hposp : 0 < p) (hposq : 0 < q) (hposr : 0 < r)
    (hε : 0 < ε) (hε1 : ε < 1)
    (hpdef : p*(3*(m:ℚ)) = 1/3+ε)
    (hqdef : q*(6*(m:ℚ)) = 2/3-ε)
    (hrdef : r*(9*(m:ℚ)) = 1)
    (hrε : r = 2*ε) :
    0 < 3*(a:ℚ)+3*(b:ℚ)+(h:ℚ) - p*(a:ℚ) - q*(b:ℚ) + r*(h:ℚ) - (v:ℚ) := by
  have ha' : (a:ℚ) ≤ 3*(m:ℚ) := by exact_mod_cast ha
  have hb' : (b:ℚ) ≤ 6*(m:ℚ) := by exact_mod_cast hb
  have hh' : (h:ℚ) ≤ 9*(m:ℚ) := by exact_mod_cast hh
  have pa := mul_le_mul_of_nonneg_left ha' hposp.le
  have qb := mul_le_mul_of_nonneg_left hb' hposq.le
  have rh : 0 ≤ r*(h:ℚ) := by positivity
  let d : ℚ := -p*(a:ℚ)-q*(b:ℚ)+r*(h:ℚ)
  have hd : -1 ≤ d := by dsimp [d]; linarith
  have hdstrict (hs : a < 3*m ∨ b < 6*m) : -1 < d := by
    rcases hs with hs | hs
    · have h' : (a:ℚ) < 3*(m:ℚ) := by exact_mod_cast hs
      have pa' := mul_lt_mul_of_pos_left h' hposp
      dsimp [d]; linarith
    · have h' : (b:ℚ) < 6*(m:ℚ) := by exact_mod_cast hs
      have qb' := mul_lt_mul_of_pos_left h' hposq
      dsimp [d]; linarith
  -- Both upper bounds use min ≤ each of its arguments.
  have hvz : v ≤ (if a=3*m then 3*m else 0) +
      (if b=6*m then 6*m else 0) + h + 2*(a+b) := by
    have hmin := min_le_left (a+b) h
    omega
  have hvh : v ≤ (if a=3*m then 3*m else 0) +
      (if b=6*m then 6*m else 0) + h + 2*h := by
    have hmin := min_le_right (a+b) h
    omega
  have hre : 3*(a:ℚ)+3*(b:ℚ)+(h:ℚ) - p*(a:ℚ) - q*(b:ℚ) + r*(h:ℚ) - (v:ℚ) = 3*(a:ℚ)+3*(b:ℚ)+(h:ℚ) + d - (v:ℚ) := by dsimp [d]; ring
  rw [hre]
  by_cases hA : a=3*m
  · by_cases hB : b=6*m
    · have hH : h+1 ≤ 9*m := by omega
      have hHq : (h:ℚ)+1 ≤ 9*(m:ℚ) := by exact_mod_cast hH
      simp [hA,hB] at hvh
      have hvq : (v:ℚ) ≤ 3*(m:ℚ)+6*(m:ℚ)+(h:ℚ)+2*(h:ℚ) := by exact_mod_cast hvh
      have ea : (a:ℚ)=3*(m:ℚ) := by exact_mod_cast hA
      have eb : (b:ℚ)=6*(m:ℚ) := by exact_mod_cast hB
      linarith
    · have hd' := hdstrict (Or.inr (by omega))
      have ea : (a:ℚ)=3*(m:ℚ) := by exact_mod_cast hA
      by_cases hbp : 0 < b
      · have hbq : (1:ℚ) ≤ b := by exact_mod_cast hbp
        simp [hA,hB] at hvz
        have hvq : (v:ℚ) ≤ 3*(m:ℚ)+(h:ℚ)+2*((a:ℚ)+(b:ℚ)) := by rw [ea]; exact_mod_cast hvz
        linarith
      · have eb : b=0 := by omega
        have ebq : (b:ℚ)=0 := by exact_mod_cast eb
        by_cases hlt : h < 3*m
        · have heq : (h:ℚ)+1 ≤ 3*(m:ℚ) := by exact_mod_cast (show h+1 ≤ 3*m by omega)
          simp [hA,hB] at hvh
          have hvq : (v:ℚ) ≤ 3*(m:ℚ)+(h:ℚ)+2*(h:ℚ) := by exact_mod_cast hvh
          linarith
        · by_cases he : h = 3*m
          · have hv' : v+1 ≤ 12*m := by have := hexc hA eb he; omega
            have hvq : (v:ℚ)+1 ≤ 12*(m:ℚ) := by exact_mod_cast hv'
            have eh : (h:ℚ)=3*(m:ℚ) := by exact_mod_cast he
            have hthird : r*(3*(m:ℚ))=1/3 := by linarith [hrdef]
            have hde : d = -ε := by dsimp [d]; rw [ea,ebq,eh]; simp; linarith
            linarith
          · have heq : 3*(m:ℚ)+1 ≤ (h:ℚ) := by exact_mod_cast (show 3*m+1 ≤ h by omega)
            have hrh := mul_le_mul_of_nonneg_left heq hposr.le
            have hthird : r*(3*(m:ℚ))=1/3 := by linarith
            have hdε : ε ≤ d := by dsimp [d]; rw [ea,ebq]; simp; nlinarith
            simp [hA,hB] at hvz
            have hvq : (v:ℚ) ≤ 3*(m:ℚ)+(h:ℚ)+2*((a:ℚ)+(b:ℚ)) := by rw [ea]; exact_mod_cast hvz
            linarith
  · by_cases hB : b=6*m
    · have hd' := hdstrict (Or.inl (by omega))
      have eb : (b:ℚ)=6*(m:ℚ) := by exact_mod_cast hB
      by_cases hap : 0 < a
      · have haq : (1:ℚ) ≤ a := by exact_mod_cast hap
        simp [hA,hB] at hvz
        have hvq : (v:ℚ) ≤ 6*(m:ℚ)+(h:ℚ)+2*((a:ℚ)+(b:ℚ)) := by rw [eb]; exact_mod_cast hvz
        linarith
      · have ea : a=0 := by omega
        have eaq : (a:ℚ)=0 := by exact_mod_cast ea
        by_cases hlt : h < 6*m
        · have heq : (h:ℚ)+1 ≤ 6*(m:ℚ) := by exact_mod_cast (show h+1 ≤ 6*m by omega)
          simp [hA,hB] at hvh
          have hvq : (v:ℚ) ≤ 6*(m:ℚ)+(h:ℚ)+2*(h:ℚ) := by exact_mod_cast hvh
          linarith
        · have heq : 6*(m:ℚ) ≤ (h:ℚ) := by exact_mod_cast (show 6*m ≤ h by omega)
          have hrh := mul_le_mul_of_nonneg_left heq hposr.le
          have htwo : r*(6*(m:ℚ))=2/3 := by linarith
          have hdε : ε ≤ d := by dsimp [d]; rw [eaq,eb]; simp; linarith
          simp [hA,hB] at hvz
          have hvq : (v:ℚ) ≤ 6*(m:ℚ)+(h:ℚ)+2*((a:ℚ)+(b:ℚ)) := by rw [eb]; exact_mod_cast hvz
          linarith
    · have hd' := hdstrict (Or.inl (by omega))
      simp [hA,hB] at hvz
      have hvq : (v:ℚ) ≤ (h:ℚ)+2*((a:ℚ)+(b:ℚ)) := by exact_mod_cast hvz
      by_cases hz : 0 < a+b
      · have hzq : (1:ℚ) ≤ (a:ℚ)+(b:ℚ) := by exact_mod_cast hz
        linarith
      · have ea : a=0 := by omega
        have eb : b=0 := by omega
        have eh : 0 < (h:ℚ) := by exact_mod_cast (show 0<h by omega)
        have hdp : 0 < d := by simp [d,ea,eb,mul_pos hposr eh]
        have eaq : (a:ℚ)=0 := by exact_mod_cast ea
        have ebq : (b:ℚ)=0 := by exact_mod_cast eb
        linarith

-- Literal denominators and numerators from the weighted width-two manuscript.
def sourceDen (m : ℕ) : ℚ := 108*(m:ℚ)*(m:ℚ)
def sourceP (m : ℕ) : ℚ := (12*(m:ℚ)+2)/sourceDen m
def sourceQ (m : ℕ) : ℚ := (12*(m:ℚ)-1)/sourceDen m
def sourceR (m : ℕ) : ℚ := (12*(m:ℚ))/sourceDen m

def sourceSlack (m a b h v : ℕ) : ℚ :=
  3*(a:ℚ)+3*(b:ℚ)+(h:ℚ)-sourceP m*(a:ℚ)-sourceQ m*(b:ℚ)+sourceR m*(h:ℚ)-(v:ℚ)

theorem literal_source_gap (m a b h v : ℕ)
    (hm : 1 ≤ m) (ha : a ≤ 3*m) (hb : b ≤ 6*m) (hh : h ≤ 9*m)
    (hn : 0 < a+b+h) (hp : ¬(a=3*m ∧ b=6*m ∧ h=9*m))
    (hv : v ≤ (if a=3*m then 3*m else 0) +
      (if b=6*m then 6*m else 0) + h + 2*min (a+b) h)
    (hexc : a=3*m → b=0 → h=3*m → v < 12*m) :
    1 / sourceDen m ≤ sourceSlack m a b h v := by
  have hmq : (1:ℚ) ≤ m := by exact_mod_cast hm
  have hmpos : (0:ℚ)<m := by linarith
  have hD : 0 < sourceDen m := by unfold sourceDen; exact mul_pos (mul_pos (by norm_num) hmpos) hmpos
  let ε : ℚ := 1/(18*(m:ℚ))
  have he : 0 < ε := by dsimp [ε]; exact div_pos (by norm_num) (mul_pos (by norm_num) hmpos)
  have he1 : ε < 1 := by
    dsimp [ε]
    apply (div_lt_iff₀ (by positivity)).mpr
    linarith
  have hP : 0 < sourceP m := by unfold sourceP; exact div_pos (by linarith) hD
  have hQ : 0 < sourceQ m := by
    unfold sourceQ
    exact div_pos (by linarith) hD
  have hR : 0 < sourceR m := by unfold sourceR; exact div_pos (by linarith) hD
  have hpdef : sourceP m*(3*(m:ℚ)) = 1/3+ε := by
    dsimp [sourceP,sourceDen,ε]
    field_simp
    ring
  have hqdef : sourceQ m*(6*(m:ℚ)) = 2/3-ε := by
    dsimp [sourceQ,sourceDen,ε]
    field_simp
    ring
  have hrdef : sourceR m*(9*(m:ℚ)) = 1 := by
    dsimp [sourceR,sourceDen]
    field_simp; norm_num
  have hrε : sourceR m = 2*ε := by
    dsimp [sourceR,sourceDen,ε]
    field_simp
    ring
  have hsl : 0 < sourceSlack m a b h v :=
    x3c_count_strict_gap m a b h v hm ha hb hh hn hp hv hexc
      (sourceP m) (sourceQ m) (sourceR m) ε hP hQ hR he he1 hpdef hqdef hrdef hrε
  let Z : ℤ := 108*(m:ℤ)*(m:ℤ)*(3*(a:ℤ)+3*(b:ℤ)+(h:ℤ)-(v:ℤ)) -
      (12*(m:ℤ)+2)*(a:ℤ) - (12*(m:ℤ)-1)*(b:ℤ) + 12*(m:ℤ)*(h:ℤ)
  have hZ : (Z:ℚ) = sourceDen m * sourceSlack m a b h v := by
    dsimp [Z,sourceDen,sourceSlack,sourceP,sourceQ,sourceR]
    push_cast
    field_simp
    ring
  have hzq : 0 < (Z:ℚ) := by rw [hZ]; exact mul_pos hD hsl
  have hz : 0 < Z := by exact_mod_cast hzq
  have hz1 : (1:ℤ) ≤ Z := by omega
  have hz1q : (1:ℚ) ≤ Z := by exact_mod_cast hz1
  rw [hZ] at hz1q
  exact (div_le_iff₀ hD).mpr (by linarith)

end CloneChain

#print axioms CloneChain.x3c_count_strict_gap
#print axioms CloneChain.sourceDen
#print axioms CloneChain.sourceP
#print axioms CloneChain.sourceQ
#print axioms CloneChain.sourceR
#print axioms CloneChain.sourceSlack
#print axioms CloneChain.literal_source_gap
