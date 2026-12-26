import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Data.Fin.Basic
import Mathlib.Data.Real.Basic
import Mathlib.Tactic

open scoped BigOperators
namespace SpaceyCircle
abbrev State := Fin 3
abbrev Memory := State × State × State × State × State
def cnt (i : State) (w : Memory) : ℤ :=
  (if w.1=i then 1 else 0)+(if w.2.1=i then 1 else 0)+(if w.2.2.1=i then 1 else 0)+
  (if w.2.2.2.1=i then 1 else 0)+(if w.2.2.2.2=i then 1 else 0)
def fall2 (k : ℤ) := k*(k-1)
def fall3 (k : ℤ) := k*(k-1)*(k-2)
def B (a b c : ℤ) : ℤ :=
  12*(28854*a+c-b)-1080-144*(fall3 a+a*fall2 b+a*fall2 c)+
    144*(fall2 a+fall2 b+fall2 c)
def numerator (i : State) (w : Memory) : ℤ := B (cnt i w) (cnt (i+1) w) (cnt (i+2) w)

def transition (i _j : State) (w : Memory) : ℚ := (numerator i w : ℚ)/1728000

theorem count_nonneg (i : State) (w : Memory) : 0≤cnt i w := by
  unfold cnt
  split <;> split <;> split <;> split <;> split <;> omega

theorem count_le_five (i : State) (w : Memory) : cnt i w≤5 := by
  unfold cnt
  split <;> split <;> split <;> split <;> split <;> omega

theorem count_total (i : State) (w : Memory) : cnt i w+cnt (i+1) w+cnt (i+2) w=5 := by
  have onehot (a : State) : (if a=i then (1:ℤ) else 0)+(if a=i+1 then 1 else 0)+(if a=i+2 then 1 else 0)=1 := by
    fin_cases a <;> fin_cases i <;> decide
  unfold cnt
  linarith [onehot w.1,onehot w.2.1,onehot w.2.2.1,onehot w.2.2.2.1,onehot w.2.2.2.2]

set_option maxRecDepth 4096 in
set_option maxHeartbeats 4000000 in
theorem B_lower_finite : ∀ (a b c : Fin 6), (a.val+b.val+c.val=5) →
    60≤B (a.val:ℤ) (b.val:ℤ) (c.val:ℤ) := by decide

theorem B_lower (a b c : ℤ) (ha : 0≤a) (hb : 0≤b) (hc : 0≤c) (h : a+b+c=5) :
    60≤B a b c := by
  let A : Fin 6 := ⟨a.toNat, by omega⟩
  let C : Fin 6 := ⟨c.toNat, by omega⟩
  let D : Fin 6 := ⟨b.toNat, by omega⟩
  have hs : A.val+D.val+C.val=5 := by dsimp [A,D,C]; omega
  have hh := B_lower_finite A D C hs
  simpa [A,D,C,Int.toNat_of_nonneg ha,Int.toNat_of_nonneg hb,Int.toNat_of_nonneg hc] using hh

theorem numerator_lower (i : State) (w : Memory) : 60 ≤ numerator i w := by
  apply B_lower _ _ _ (count_nonneg ..) (count_nonneg ..) (count_nonneg ..) (count_total ..)

theorem numerator_sum (w : Memory) : numerator 0 w+numerator 1 w+numerator 2 w = 1728000 := by
  have h := count_total 0 w
  change cnt 0 w+cnt 1 w+cnt 2 w=5 at h
  change B (cnt 0 w) (cnt 1 w) (cnt 2 w)+B (cnt 1 w) (cnt 2 w) (cnt 0 w)+
    B (cnt 2 w) (cnt 0 w) (cnt 1 w)=1728000
  have hz : cnt 2 w=5-cnt 0 w-cnt 1 w := by linarith
  rw [hz]
  unfold B fall2 fall3
  ring

theorem exact_minimum :
    numerator 0 (1,1,1,2,2) = 60 := by decide

theorem transition_strict (i j : State) (w : Memory) : (1:ℚ)/28800 ≤ transition i j w := by
  have h := numerator_lower i w
  unfold transition
  have h' : (60:ℚ)≤(numerator i w:ℚ) := by exact_mod_cast h
  linarith

theorem transition_normalized (j : State) (w : Memory) : ∑ i : State, transition i j w = 1 := by
  rw [Fin.sum_univ_three]
  unfold transition
  have h := numerator_sum w
  have h' : (numerator 0 w:ℚ)+(numerator 1 w:ℚ)+(numerator 2 w:ℚ)=1728000 := by exact_mod_cast h
  change (numerator 0 w:ℚ)/1728000+(numerator 1 w:ℚ)/1728000+(numerator 2 w:ℚ)/1728000 = 1
  linarith [h']
noncomputable section
def total (x : State→ℝ) := x 0+x 1+x 2
def sqsum (x : State→ℝ) := x 0^2+x 1^2+x 2^2
def frozenNum (i : State) (x : State→ℝ) : ℝ :=
  ∑ a : State, ∑ b : State, ∑ c : State, ∑ d : State, ∑ e : State,
    (numerator i (a,b,c,d,e):ℝ)*x a*x b*x c*x d*x e

def tailNum (i a b c : State) (x : State→ℝ) : ℝ :=
    ∑ d : State, ∑ e : State, (numerator i (a,b,c,d,e):ℝ)*x d*x e
theorem frozenNum_tail (i : State) (x : State→ℝ) :
    frozenNum i x = ∑ a : State, ∑ b : State, ∑ c : State,
      x a*x b*x c*tailNum i a b c x := by
  unfold frozenNum tailNum
  apply Finset.sum_congr rfl
  intro a _
  apply Finset.sum_congr rfl
  intro b _
  apply Finset.sum_congr rfl
  intro c _
  simp only [Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro d _
  apply Finset.sum_congr rfl
  intro e _
  ring

theorem tail_0000 (x : State→ℝ) : tailNum 0 0 0 0 x = 1037064*x 1*x 1+2075328*x 1*x 2+1037112*x 2*x 2+1724400*x 0*x 0+2764344*x 0*x 1+2764392*x 0*x 2 := by
  simp only [tailNum,Fin.sum_univ_three]
  rw [show numerator 0 (0,0,0,0,0) = 1724400 by decide]
  rw [show numerator 0 (0,0,0,0,1) = 1382172 by decide]
  rw [show numerator 0 (0,0,0,0,2) = 1382196 by decide]
  rw [show numerator 0 (0,0,0,1,0) = 1382172 by decide]
  rw [show numerator 0 (0,0,0,1,1) = 1037064 by decide]
  rw [show numerator 0 (0,0,0,1,2) = 1037664 by decide]
  rw [show numerator 0 (0,0,0,2,0) = 1382196 by decide]
  rw [show numerator 0 (0,0,0,2,1) = 1037664 by decide]
  rw [show numerator 0 (0,0,0,2,2) = 1037112 by decide]
  push_cast
  ring

theorem tail_0001 (x : State→ℝ) : tailNum 0 0 0 1 x = 690804*x 1*x 1+1382808*x 1*x 2+691428*x 2*x 2+1382172*x 0*x 0+2074128*x 0*x 1+2075328*x 0*x 2 := by
  simp only [tailNum,Fin.sum_univ_three]
  rw [show numerator 0 (0,0,1,0,0) = 1382172 by decide]
  rw [show numerator 0 (0,0,1,0,1) = 1037064 by decide]
  rw [show numerator 0 (0,0,1,0,2) = 1037664 by decide]
  rw [show numerator 0 (0,0,1,1,0) = 1037064 by decide]
  rw [show numerator 0 (0,0,1,1,1) = 690804 by decide]
  rw [show numerator 0 (0,0,1,1,2) = 691404 by decide]
  rw [show numerator 0 (0,0,1,2,0) = 1037664 by decide]
  rw [show numerator 0 (0,0,1,2,1) = 691404 by decide]
  rw [show numerator 0 (0,0,1,2,2) = 691428 by decide]
  push_cast
  ring

theorem tail_0002 (x : State→ℝ) : tailNum 0 0 0 2 x = 691404*x 1*x 1+1382856*x 1*x 2+690876*x 2*x 2+1382196*x 0*x 0+2075328*x 0*x 1+2074224*x 0*x 2 := by
  simp only [tailNum,Fin.sum_univ_three]
  rw [show numerator 0 (0,0,2,0,0) = 1382196 by decide]
  rw [show numerator 0 (0,0,2,0,1) = 1037664 by decide]
  rw [show numerator 0 (0,0,2,0,2) = 1037112 by decide]
  rw [show numerator 0 (0,0,2,1,0) = 1037664 by decide]
  rw [show numerator 0 (0,0,2,1,1) = 691404 by decide]
  rw [show numerator 0 (0,0,2,1,2) = 691428 by decide]
  rw [show numerator 0 (0,0,2,2,0) = 1037112 by decide]
  rw [show numerator 0 (0,0,2,2,1) = 691428 by decide]
  rw [show numerator 0 (0,0,2,2,2) = 690876 by decide]
  push_cast
  ring

theorem tail_0010 (x : State→ℝ) : tailNum 0 0 1 0 x = 690804*x 1*x 1+1382808*x 1*x 2+691428*x 2*x 2+1382172*x 0*x 0+2074128*x 0*x 1+2075328*x 0*x 2 := by
  simp only [tailNum,Fin.sum_univ_three]
  rw [show numerator 0 (0,1,0,0,0) = 1382172 by decide]
  rw [show numerator 0 (0,1,0,0,1) = 1037064 by decide]
  rw [show numerator 0 (0,1,0,0,2) = 1037664 by decide]
  rw [show numerator 0 (0,1,0,1,0) = 1037064 by decide]
  rw [show numerator 0 (0,1,0,1,1) = 690804 by decide]
  rw [show numerator 0 (0,1,0,1,2) = 691404 by decide]
  rw [show numerator 0 (0,1,0,2,0) = 1037664 by decide]
  rw [show numerator 0 (0,1,0,2,1) = 691404 by decide]
  rw [show numerator 0 (0,1,0,2,2) = 691428 by decide]
  push_cast
  ring

theorem tail_0011 (x : State→ℝ) : tailNum 0 0 1 1 x = 345120*x 1*x 1+690288*x 1*x 2+345168*x 2*x 2+1037064*x 0*x 0+1381608*x 0*x 1+1382808*x 0*x 2 := by
  simp only [tailNum,Fin.sum_univ_three]
  rw [show numerator 0 (0,1,1,0,0) = 1037064 by decide]
  rw [show numerator 0 (0,1,1,0,1) = 690804 by decide]
  rw [show numerator 0 (0,1,1,0,2) = 691404 by decide]
  rw [show numerator 0 (0,1,1,1,0) = 690804 by decide]
  rw [show numerator 0 (0,1,1,1,1) = 345120 by decide]
  rw [show numerator 0 (0,1,1,1,2) = 345144 by decide]
  rw [show numerator 0 (0,1,1,2,0) = 691404 by decide]
  rw [show numerator 0 (0,1,1,2,1) = 345144 by decide]
  rw [show numerator 0 (0,1,1,2,2) = 345168 by decide]
  push_cast
  ring

theorem tail_0012 (x : State→ℝ) : tailNum 0 0 1 2 x = 345144*x 1*x 1+690336*x 1*x 2+345192*x 2*x 2+1037664*x 0*x 0+1382808*x 0*x 1+1382856*x 0*x 2 := by
  simp only [tailNum,Fin.sum_univ_three]
  rw [show numerator 0 (0,1,2,0,0) = 1037664 by decide]
  rw [show numerator 0 (0,1,2,0,1) = 691404 by decide]
  rw [show numerator 0 (0,1,2,0,2) = 691428 by decide]
  rw [show numerator 0 (0,1,2,1,0) = 691404 by decide]
  rw [show numerator 0 (0,1,2,1,1) = 345144 by decide]
  rw [show numerator 0 (0,1,2,1,2) = 345168 by decide]
  rw [show numerator 0 (0,1,2,2,0) = 691428 by decide]
  rw [show numerator 0 (0,1,2,2,1) = 345168 by decide]
  rw [show numerator 0 (0,1,2,2,2) = 345192 by decide]
  push_cast
  ring

theorem tail_0020 (x : State→ℝ) : tailNum 0 0 2 0 x = 691404*x 1*x 1+1382856*x 1*x 2+690876*x 2*x 2+1382196*x 0*x 0+2075328*x 0*x 1+2074224*x 0*x 2 := by
  simp only [tailNum,Fin.sum_univ_three]
  rw [show numerator 0 (0,2,0,0,0) = 1382196 by decide]
  rw [show numerator 0 (0,2,0,0,1) = 1037664 by decide]
  rw [show numerator 0 (0,2,0,0,2) = 1037112 by decide]
  rw [show numerator 0 (0,2,0,1,0) = 1037664 by decide]
  rw [show numerator 0 (0,2,0,1,1) = 691404 by decide]
  rw [show numerator 0 (0,2,0,1,2) = 691428 by decide]
  rw [show numerator 0 (0,2,0,2,0) = 1037112 by decide]
  rw [show numerator 0 (0,2,0,2,1) = 691428 by decide]
  rw [show numerator 0 (0,2,0,2,2) = 690876 by decide]
  push_cast
  ring

theorem tail_0021 (x : State→ℝ) : tailNum 0 0 2 1 x = 345144*x 1*x 1+690336*x 1*x 2+345192*x 2*x 2+1037664*x 0*x 0+1382808*x 0*x 1+1382856*x 0*x 2 := by
  simp only [tailNum,Fin.sum_univ_three]
  rw [show numerator 0 (0,2,1,0,0) = 1037664 by decide]
  rw [show numerator 0 (0,2,1,0,1) = 691404 by decide]
  rw [show numerator 0 (0,2,1,0,2) = 691428 by decide]
  rw [show numerator 0 (0,2,1,1,0) = 691404 by decide]
  rw [show numerator 0 (0,2,1,1,1) = 345144 by decide]
  rw [show numerator 0 (0,2,1,1,2) = 345168 by decide]
  rw [show numerator 0 (0,2,1,2,0) = 691428 by decide]
  rw [show numerator 0 (0,2,1,2,1) = 345168 by decide]
  rw [show numerator 0 (0,2,1,2,2) = 345192 by decide]
  push_cast
  ring

theorem tail_0022 (x : State→ℝ) : tailNum 0 0 2 2 x = 345168*x 1*x 1+690384*x 1*x 2+345216*x 2*x 2+1037112*x 0*x 0+1382856*x 0*x 1+1381752*x 0*x 2 := by
  simp only [tailNum,Fin.sum_univ_three]
  rw [show numerator 0 (0,2,2,0,0) = 1037112 by decide]
  rw [show numerator 0 (0,2,2,0,1) = 691428 by decide]
  rw [show numerator 0 (0,2,2,0,2) = 690876 by decide]
  rw [show numerator 0 (0,2,2,1,0) = 691428 by decide]
  rw [show numerator 0 (0,2,2,1,1) = 345168 by decide]
  rw [show numerator 0 (0,2,2,1,2) = 345192 by decide]
  rw [show numerator 0 (0,2,2,2,0) = 690876 by decide]
  rw [show numerator 0 (0,2,2,2,1) = 345192 by decide]
  rw [show numerator 0 (0,2,2,2,2) = 345216 by decide]
  push_cast
  ring

theorem tail_0100 (x : State→ℝ) : tailNum 0 1 0 0 x = 690804*x 1*x 1+1382808*x 1*x 2+691428*x 2*x 2+1382172*x 0*x 0+2074128*x 0*x 1+2075328*x 0*x 2 := by
  simp only [tailNum,Fin.sum_univ_three]
  rw [show numerator 0 (1,0,0,0,0) = 1382172 by decide]
  rw [show numerator 0 (1,0,0,0,1) = 1037064 by decide]
  rw [show numerator 0 (1,0,0,0,2) = 1037664 by decide]
  rw [show numerator 0 (1,0,0,1,0) = 1037064 by decide]
  rw [show numerator 0 (1,0,0,1,1) = 690804 by decide]
  rw [show numerator 0 (1,0,0,1,2) = 691404 by decide]
  rw [show numerator 0 (1,0,0,2,0) = 1037664 by decide]
  rw [show numerator 0 (1,0,0,2,1) = 691404 by decide]
  rw [show numerator 0 (1,0,0,2,2) = 691428 by decide]
  push_cast
  ring

theorem tail_0101 (x : State→ℝ) : tailNum 0 1 0 1 x = 345120*x 1*x 1+690288*x 1*x 2+345168*x 2*x 2+1037064*x 0*x 0+1381608*x 0*x 1+1382808*x 0*x 2 := by
  simp only [tailNum,Fin.sum_univ_three]
  rw [show numerator 0 (1,0,1,0,0) = 1037064 by decide]
  rw [show numerator 0 (1,0,1,0,1) = 690804 by decide]
  rw [show numerator 0 (1,0,1,0,2) = 691404 by decide]
  rw [show numerator 0 (1,0,1,1,0) = 690804 by decide]
  rw [show numerator 0 (1,0,1,1,1) = 345120 by decide]
  rw [show numerator 0 (1,0,1,1,2) = 345144 by decide]
  rw [show numerator 0 (1,0,1,2,0) = 691404 by decide]
  rw [show numerator 0 (1,0,1,2,1) = 345144 by decide]
  rw [show numerator 0 (1,0,1,2,2) = 345168 by decide]
  push_cast
  ring

theorem tail_0102 (x : State→ℝ) : tailNum 0 1 0 2 x = 345144*x 1*x 1+690336*x 1*x 2+345192*x 2*x 2+1037664*x 0*x 0+1382808*x 0*x 1+1382856*x 0*x 2 := by
  simp only [tailNum,Fin.sum_univ_three]
  rw [show numerator 0 (1,0,2,0,0) = 1037664 by decide]
  rw [show numerator 0 (1,0,2,0,1) = 691404 by decide]
  rw [show numerator 0 (1,0,2,0,2) = 691428 by decide]
  rw [show numerator 0 (1,0,2,1,0) = 691404 by decide]
  rw [show numerator 0 (1,0,2,1,1) = 345144 by decide]
  rw [show numerator 0 (1,0,2,1,2) = 345168 by decide]
  rw [show numerator 0 (1,0,2,2,0) = 691428 by decide]
  rw [show numerator 0 (1,0,2,2,1) = 345168 by decide]
  rw [show numerator 0 (1,0,2,2,2) = 345192 by decide]
  push_cast
  ring

theorem tail_0110 (x : State→ℝ) : tailNum 0 1 1 0 x = 345120*x 1*x 1+690288*x 1*x 2+345168*x 2*x 2+1037064*x 0*x 0+1381608*x 0*x 1+1382808*x 0*x 2 := by
  simp only [tailNum,Fin.sum_univ_three]
  rw [show numerator 0 (1,1,0,0,0) = 1037064 by decide]
  rw [show numerator 0 (1,1,0,0,1) = 690804 by decide]
  rw [show numerator 0 (1,1,0,0,2) = 691404 by decide]
  rw [show numerator 0 (1,1,0,1,0) = 690804 by decide]
  rw [show numerator 0 (1,1,0,1,1) = 345120 by decide]
  rw [show numerator 0 (1,1,0,1,2) = 345144 by decide]
  rw [show numerator 0 (1,1,0,2,0) = 691404 by decide]
  rw [show numerator 0 (1,1,0,2,1) = 345144 by decide]
  rw [show numerator 0 (1,1,0,2,2) = 345168 by decide]
  push_cast
  ring

theorem tail_0111 (x : State→ℝ) : tailNum 0 1 1 1 x = 1740*x 1*x 1+1224*x 1*x 2+60*x 2*x 2+690804*x 0*x 0+690240*x 0*x 1+690288*x 0*x 2 := by
  simp only [tailNum,Fin.sum_univ_three]
  rw [show numerator 0 (1,1,1,0,0) = 690804 by decide]
  rw [show numerator 0 (1,1,1,0,1) = 345120 by decide]
  rw [show numerator 0 (1,1,1,0,2) = 345144 by decide]
  rw [show numerator 0 (1,1,1,1,0) = 345120 by decide]
  rw [show numerator 0 (1,1,1,1,1) = 1740 by decide]
  rw [show numerator 0 (1,1,1,1,2) = 612 by decide]
  rw [show numerator 0 (1,1,1,2,0) = 345144 by decide]
  rw [show numerator 0 (1,1,1,2,1) = 612 by decide]
  rw [show numerator 0 (1,1,1,2,2) = 60 by decide]
  push_cast
  ring

theorem tail_0112 (x : State→ℝ) : tailNum 0 1 1 2 x = 612*x 1*x 1+120*x 1*x 2+84*x 2*x 2+691404*x 0*x 0+690288*x 0*x 1+690336*x 0*x 2 := by
  simp only [tailNum,Fin.sum_univ_three]
  rw [show numerator 0 (1,1,2,0,0) = 691404 by decide]
  rw [show numerator 0 (1,1,2,0,1) = 345144 by decide]
  rw [show numerator 0 (1,1,2,0,2) = 345168 by decide]
  rw [show numerator 0 (1,1,2,1,0) = 345144 by decide]
  rw [show numerator 0 (1,1,2,1,1) = 612 by decide]
  rw [show numerator 0 (1,1,2,1,2) = 60 by decide]
  rw [show numerator 0 (1,1,2,2,0) = 345168 by decide]
  rw [show numerator 0 (1,1,2,2,1) = 60 by decide]
  rw [show numerator 0 (1,1,2,2,2) = 84 by decide]
  push_cast
  ring

theorem tail_0120 (x : State→ℝ) : tailNum 0 1 2 0 x = 345144*x 1*x 1+690336*x 1*x 2+345192*x 2*x 2+1037664*x 0*x 0+1382808*x 0*x 1+1382856*x 0*x 2 := by
  simp only [tailNum,Fin.sum_univ_three]
  rw [show numerator 0 (1,2,0,0,0) = 1037664 by decide]
  rw [show numerator 0 (1,2,0,0,1) = 691404 by decide]
  rw [show numerator 0 (1,2,0,0,2) = 691428 by decide]
  rw [show numerator 0 (1,2,0,1,0) = 691404 by decide]
  rw [show numerator 0 (1,2,0,1,1) = 345144 by decide]
  rw [show numerator 0 (1,2,0,1,2) = 345168 by decide]
  rw [show numerator 0 (1,2,0,2,0) = 691428 by decide]
  rw [show numerator 0 (1,2,0,2,1) = 345168 by decide]
  rw [show numerator 0 (1,2,0,2,2) = 345192 by decide]
  push_cast
  ring

theorem tail_0121 (x : State→ℝ) : tailNum 0 1 2 1 x = 612*x 1*x 1+120*x 1*x 2+84*x 2*x 2+691404*x 0*x 0+690288*x 0*x 1+690336*x 0*x 2 := by
  simp only [tailNum,Fin.sum_univ_three]
  rw [show numerator 0 (1,2,1,0,0) = 691404 by decide]
  rw [show numerator 0 (1,2,1,0,1) = 345144 by decide]
  rw [show numerator 0 (1,2,1,0,2) = 345168 by decide]
  rw [show numerator 0 (1,2,1,1,0) = 345144 by decide]
  rw [show numerator 0 (1,2,1,1,1) = 612 by decide]
  rw [show numerator 0 (1,2,1,1,2) = 60 by decide]
  rw [show numerator 0 (1,2,1,2,0) = 345168 by decide]
  rw [show numerator 0 (1,2,1,2,1) = 60 by decide]
  rw [show numerator 0 (1,2,1,2,2) = 84 by decide]
  push_cast
  ring

theorem tail_0122 (x : State→ℝ) : tailNum 0 1 2 2 x = 60*x 1*x 1+168*x 1*x 2+684*x 2*x 2+691428*x 0*x 0+690336*x 0*x 1+690384*x 0*x 2 := by
  simp only [tailNum,Fin.sum_univ_three]
  rw [show numerator 0 (1,2,2,0,0) = 691428 by decide]
  rw [show numerator 0 (1,2,2,0,1) = 345168 by decide]
  rw [show numerator 0 (1,2,2,0,2) = 345192 by decide]
  rw [show numerator 0 (1,2,2,1,0) = 345168 by decide]
  rw [show numerator 0 (1,2,2,1,1) = 60 by decide]
  rw [show numerator 0 (1,2,2,1,2) = 84 by decide]
  rw [show numerator 0 (1,2,2,2,0) = 345192 by decide]
  rw [show numerator 0 (1,2,2,2,1) = 84 by decide]
  rw [show numerator 0 (1,2,2,2,2) = 684 by decide]
  push_cast
  ring

theorem tail_0200 (x : State→ℝ) : tailNum 0 2 0 0 x = 691404*x 1*x 1+1382856*x 1*x 2+690876*x 2*x 2+1382196*x 0*x 0+2075328*x 0*x 1+2074224*x 0*x 2 := by
  simp only [tailNum,Fin.sum_univ_three]
  rw [show numerator 0 (2,0,0,0,0) = 1382196 by decide]
  rw [show numerator 0 (2,0,0,0,1) = 1037664 by decide]
  rw [show numerator 0 (2,0,0,0,2) = 1037112 by decide]
  rw [show numerator 0 (2,0,0,1,0) = 1037664 by decide]
  rw [show numerator 0 (2,0,0,1,1) = 691404 by decide]
  rw [show numerator 0 (2,0,0,1,2) = 691428 by decide]
  rw [show numerator 0 (2,0,0,2,0) = 1037112 by decide]
  rw [show numerator 0 (2,0,0,2,1) = 691428 by decide]
  rw [show numerator 0 (2,0,0,2,2) = 690876 by decide]
  push_cast
  ring

theorem tail_0201 (x : State→ℝ) : tailNum 0 2 0 1 x = 345144*x 1*x 1+690336*x 1*x 2+345192*x 2*x 2+1037664*x 0*x 0+1382808*x 0*x 1+1382856*x 0*x 2 := by
  simp only [tailNum,Fin.sum_univ_three]
  rw [show numerator 0 (2,0,1,0,0) = 1037664 by decide]
  rw [show numerator 0 (2,0,1,0,1) = 691404 by decide]
  rw [show numerator 0 (2,0,1,0,2) = 691428 by decide]
  rw [show numerator 0 (2,0,1,1,0) = 691404 by decide]
  rw [show numerator 0 (2,0,1,1,1) = 345144 by decide]
  rw [show numerator 0 (2,0,1,1,2) = 345168 by decide]
  rw [show numerator 0 (2,0,1,2,0) = 691428 by decide]
  rw [show numerator 0 (2,0,1,2,1) = 345168 by decide]
  rw [show numerator 0 (2,0,1,2,2) = 345192 by decide]
  push_cast
  ring

theorem tail_0202 (x : State→ℝ) : tailNum 0 2 0 2 x = 345168*x 1*x 1+690384*x 1*x 2+345216*x 2*x 2+1037112*x 0*x 0+1382856*x 0*x 1+1381752*x 0*x 2 := by
  simp only [tailNum,Fin.sum_univ_three]
  rw [show numerator 0 (2,0,2,0,0) = 1037112 by decide]
  rw [show numerator 0 (2,0,2,0,1) = 691428 by decide]
  rw [show numerator 0 (2,0,2,0,2) = 690876 by decide]
  rw [show numerator 0 (2,0,2,1,0) = 691428 by decide]
  rw [show numerator 0 (2,0,2,1,1) = 345168 by decide]
  rw [show numerator 0 (2,0,2,1,2) = 345192 by decide]
  rw [show numerator 0 (2,0,2,2,0) = 690876 by decide]
  rw [show numerator 0 (2,0,2,2,1) = 345192 by decide]
  rw [show numerator 0 (2,0,2,2,2) = 345216 by decide]
  push_cast
  ring

theorem tail_0210 (x : State→ℝ) : tailNum 0 2 1 0 x = 345144*x 1*x 1+690336*x 1*x 2+345192*x 2*x 2+1037664*x 0*x 0+1382808*x 0*x 1+1382856*x 0*x 2 := by
  simp only [tailNum,Fin.sum_univ_three]
  rw [show numerator 0 (2,1,0,0,0) = 1037664 by decide]
  rw [show numerator 0 (2,1,0,0,1) = 691404 by decide]
  rw [show numerator 0 (2,1,0,0,2) = 691428 by decide]
  rw [show numerator 0 (2,1,0,1,0) = 691404 by decide]
  rw [show numerator 0 (2,1,0,1,1) = 345144 by decide]
  rw [show numerator 0 (2,1,0,1,2) = 345168 by decide]
  rw [show numerator 0 (2,1,0,2,0) = 691428 by decide]
  rw [show numerator 0 (2,1,0,2,1) = 345168 by decide]
  rw [show numerator 0 (2,1,0,2,2) = 345192 by decide]
  push_cast
  ring

theorem tail_0211 (x : State→ℝ) : tailNum 0 2 1 1 x = 612*x 1*x 1+120*x 1*x 2+84*x 2*x 2+691404*x 0*x 0+690288*x 0*x 1+690336*x 0*x 2 := by
  simp only [tailNum,Fin.sum_univ_three]
  rw [show numerator 0 (2,1,1,0,0) = 691404 by decide]
  rw [show numerator 0 (2,1,1,0,1) = 345144 by decide]
  rw [show numerator 0 (2,1,1,0,2) = 345168 by decide]
  rw [show numerator 0 (2,1,1,1,0) = 345144 by decide]
  rw [show numerator 0 (2,1,1,1,1) = 612 by decide]
  rw [show numerator 0 (2,1,1,1,2) = 60 by decide]
  rw [show numerator 0 (2,1,1,2,0) = 345168 by decide]
  rw [show numerator 0 (2,1,1,2,1) = 60 by decide]
  rw [show numerator 0 (2,1,1,2,2) = 84 by decide]
  push_cast
  ring

theorem tail_0212 (x : State→ℝ) : tailNum 0 2 1 2 x = 60*x 1*x 1+168*x 1*x 2+684*x 2*x 2+691428*x 0*x 0+690336*x 0*x 1+690384*x 0*x 2 := by
  simp only [tailNum,Fin.sum_univ_three]
  rw [show numerator 0 (2,1,2,0,0) = 691428 by decide]
  rw [show numerator 0 (2,1,2,0,1) = 345168 by decide]
  rw [show numerator 0 (2,1,2,0,2) = 345192 by decide]
  rw [show numerator 0 (2,1,2,1,0) = 345168 by decide]
  rw [show numerator 0 (2,1,2,1,1) = 60 by decide]
  rw [show numerator 0 (2,1,2,1,2) = 84 by decide]
  rw [show numerator 0 (2,1,2,2,0) = 345192 by decide]
  rw [show numerator 0 (2,1,2,2,1) = 84 by decide]
  rw [show numerator 0 (2,1,2,2,2) = 684 by decide]
  push_cast
  ring

theorem tail_0220 (x : State→ℝ) : tailNum 0 2 2 0 x = 345168*x 1*x 1+690384*x 1*x 2+345216*x 2*x 2+1037112*x 0*x 0+1382856*x 0*x 1+1381752*x 0*x 2 := by
  simp only [tailNum,Fin.sum_univ_three]
  rw [show numerator 0 (2,2,0,0,0) = 1037112 by decide]
  rw [show numerator 0 (2,2,0,0,1) = 691428 by decide]
  rw [show numerator 0 (2,2,0,0,2) = 690876 by decide]
  rw [show numerator 0 (2,2,0,1,0) = 691428 by decide]
  rw [show numerator 0 (2,2,0,1,1) = 345168 by decide]
  rw [show numerator 0 (2,2,0,1,2) = 345192 by decide]
  rw [show numerator 0 (2,2,0,2,0) = 690876 by decide]
  rw [show numerator 0 (2,2,0,2,1) = 345192 by decide]
  rw [show numerator 0 (2,2,0,2,2) = 345216 by decide]
  push_cast
  ring

theorem tail_0221 (x : State→ℝ) : tailNum 0 2 2 1 x = 60*x 1*x 1+168*x 1*x 2+684*x 2*x 2+691428*x 0*x 0+690336*x 0*x 1+690384*x 0*x 2 := by
  simp only [tailNum,Fin.sum_univ_three]
  rw [show numerator 0 (2,2,1,0,0) = 691428 by decide]
  rw [show numerator 0 (2,2,1,0,1) = 345168 by decide]
  rw [show numerator 0 (2,2,1,0,2) = 345192 by decide]
  rw [show numerator 0 (2,2,1,1,0) = 345168 by decide]
  rw [show numerator 0 (2,2,1,1,1) = 60 by decide]
  rw [show numerator 0 (2,2,1,1,2) = 84 by decide]
  rw [show numerator 0 (2,2,1,2,0) = 345192 by decide]
  rw [show numerator 0 (2,2,1,2,1) = 84 by decide]
  rw [show numerator 0 (2,2,1,2,2) = 684 by decide]
  push_cast
  ring

theorem tail_0222 (x : State→ℝ) : tailNum 0 2 2 2 x = 84*x 1*x 1+1368*x 1*x 2+1860*x 2*x 2+690876*x 0*x 0+690384*x 0*x 1+690432*x 0*x 2 := by
  simp only [tailNum,Fin.sum_univ_three]
  rw [show numerator 0 (2,2,2,0,0) = 690876 by decide]
  rw [show numerator 0 (2,2,2,0,1) = 345192 by decide]
  rw [show numerator 0 (2,2,2,0,2) = 345216 by decide]
  rw [show numerator 0 (2,2,2,1,0) = 345192 by decide]
  rw [show numerator 0 (2,2,2,1,1) = 84 by decide]
  rw [show numerator 0 (2,2,2,1,2) = 684 by decide]
  rw [show numerator 0 (2,2,2,2,0) = 345216 by decide]
  rw [show numerator 0 (2,2,2,2,1) = 684 by decide]
  rw [show numerator 0 (2,2,2,2,2) = 1860 by decide]
  push_cast
  ring

theorem tail_1000 (x : State→ℝ) : tailNum 1 0 0 0 x = 690876*x 1*x 1+690384*x 1*x 2+84*x 2*x 2+1860*x 0*x 0+690432*x 0*x 1+1368*x 0*x 2 := by
  simp only [tailNum,Fin.sum_univ_three]
  rw [show numerator 1 (0,0,0,0,0) = 1860 by decide]
  rw [show numerator 1 (0,0,0,0,1) = 345216 by decide]
  rw [show numerator 1 (0,0,0,0,2) = 684 by decide]
  rw [show numerator 1 (0,0,0,1,0) = 345216 by decide]
  rw [show numerator 1 (0,0,0,1,1) = 690876 by decide]
  rw [show numerator 1 (0,0,0,1,2) = 345192 by decide]
  rw [show numerator 1 (0,0,0,2,0) = 684 by decide]
  rw [show numerator 1 (0,0,0,2,1) = 345192 by decide]
  rw [show numerator 1 (0,0,0,2,2) = 84 by decide]
  push_cast
  ring

theorem tail_1001 (x : State→ℝ) : tailNum 1 0 0 1 x = 1037112*x 1*x 1+1382856*x 1*x 2+345168*x 2*x 2+345216*x 0*x 0+1381752*x 0*x 1+690384*x 0*x 2 := by
  simp only [tailNum,Fin.sum_univ_three]
  rw [show numerator 1 (0,0,1,0,0) = 345216 by decide]
  rw [show numerator 1 (0,0,1,0,1) = 690876 by decide]
  rw [show numerator 1 (0,0,1,0,2) = 345192 by decide]
  rw [show numerator 1 (0,0,1,1,0) = 690876 by decide]
  rw [show numerator 1 (0,0,1,1,1) = 1037112 by decide]
  rw [show numerator 1 (0,0,1,1,2) = 691428 by decide]
  rw [show numerator 1 (0,0,1,2,0) = 345192 by decide]
  rw [show numerator 1 (0,0,1,2,1) = 691428 by decide]
  rw [show numerator 1 (0,0,1,2,2) = 345168 by decide]
  push_cast
  ring

theorem tail_1002 (x : State→ℝ) : tailNum 1 0 0 2 x = 691428*x 1*x 1+690336*x 1*x 2+60*x 2*x 2+684*x 0*x 0+690384*x 0*x 1+168*x 0*x 2 := by
  simp only [tailNum,Fin.sum_univ_three]
  rw [show numerator 1 (0,0,2,0,0) = 684 by decide]
  rw [show numerator 1 (0,0,2,0,1) = 345192 by decide]
  rw [show numerator 1 (0,0,2,0,2) = 84 by decide]
  rw [show numerator 1 (0,0,2,1,0) = 345192 by decide]
  rw [show numerator 1 (0,0,2,1,1) = 691428 by decide]
  rw [show numerator 1 (0,0,2,1,2) = 345168 by decide]
  rw [show numerator 1 (0,0,2,2,0) = 84 by decide]
  rw [show numerator 1 (0,0,2,2,1) = 345168 by decide]
  rw [show numerator 1 (0,0,2,2,2) = 60 by decide]
  push_cast
  ring

theorem tail_1010 (x : State→ℝ) : tailNum 1 0 1 0 x = 1037112*x 1*x 1+1382856*x 1*x 2+345168*x 2*x 2+345216*x 0*x 0+1381752*x 0*x 1+690384*x 0*x 2 := by
  simp only [tailNum,Fin.sum_univ_three]
  rw [show numerator 1 (0,1,0,0,0) = 345216 by decide]
  rw [show numerator 1 (0,1,0,0,1) = 690876 by decide]
  rw [show numerator 1 (0,1,0,0,2) = 345192 by decide]
  rw [show numerator 1 (0,1,0,1,0) = 690876 by decide]
  rw [show numerator 1 (0,1,0,1,1) = 1037112 by decide]
  rw [show numerator 1 (0,1,0,1,2) = 691428 by decide]
  rw [show numerator 1 (0,1,0,2,0) = 345192 by decide]
  rw [show numerator 1 (0,1,0,2,1) = 691428 by decide]
  rw [show numerator 1 (0,1,0,2,2) = 345168 by decide]
  push_cast
  ring

theorem tail_1011 (x : State→ℝ) : tailNum 1 0 1 1 x = 1382196*x 1*x 1+2075328*x 1*x 2+691404*x 2*x 2+690876*x 0*x 0+2074224*x 0*x 1+1382856*x 0*x 2 := by
  simp only [tailNum,Fin.sum_univ_three]
  rw [show numerator 1 (0,1,1,0,0) = 690876 by decide]
  rw [show numerator 1 (0,1,1,0,1) = 1037112 by decide]
  rw [show numerator 1 (0,1,1,0,2) = 691428 by decide]
  rw [show numerator 1 (0,1,1,1,0) = 1037112 by decide]
  rw [show numerator 1 (0,1,1,1,1) = 1382196 by decide]
  rw [show numerator 1 (0,1,1,1,2) = 1037664 by decide]
  rw [show numerator 1 (0,1,1,2,0) = 691428 by decide]
  rw [show numerator 1 (0,1,1,2,1) = 1037664 by decide]
  rw [show numerator 1 (0,1,1,2,2) = 691404 by decide]
  push_cast
  ring

theorem tail_1012 (x : State→ℝ) : tailNum 1 0 1 2 x = 1037664*x 1*x 1+1382808*x 1*x 2+345144*x 2*x 2+345192*x 0*x 0+1382856*x 0*x 1+690336*x 0*x 2 := by
  simp only [tailNum,Fin.sum_univ_three]
  rw [show numerator 1 (0,1,2,0,0) = 345192 by decide]
  rw [show numerator 1 (0,1,2,0,1) = 691428 by decide]
  rw [show numerator 1 (0,1,2,0,2) = 345168 by decide]
  rw [show numerator 1 (0,1,2,1,0) = 691428 by decide]
  rw [show numerator 1 (0,1,2,1,1) = 1037664 by decide]
  rw [show numerator 1 (0,1,2,1,2) = 691404 by decide]
  rw [show numerator 1 (0,1,2,2,0) = 345168 by decide]
  rw [show numerator 1 (0,1,2,2,1) = 691404 by decide]
  rw [show numerator 1 (0,1,2,2,2) = 345144 by decide]
  push_cast
  ring

theorem tail_1020 (x : State→ℝ) : tailNum 1 0 2 0 x = 691428*x 1*x 1+690336*x 1*x 2+60*x 2*x 2+684*x 0*x 0+690384*x 0*x 1+168*x 0*x 2 := by
  simp only [tailNum,Fin.sum_univ_three]
  rw [show numerator 1 (0,2,0,0,0) = 684 by decide]
  rw [show numerator 1 (0,2,0,0,1) = 345192 by decide]
  rw [show numerator 1 (0,2,0,0,2) = 84 by decide]
  rw [show numerator 1 (0,2,0,1,0) = 345192 by decide]
  rw [show numerator 1 (0,2,0,1,1) = 691428 by decide]
  rw [show numerator 1 (0,2,0,1,2) = 345168 by decide]
  rw [show numerator 1 (0,2,0,2,0) = 84 by decide]
  rw [show numerator 1 (0,2,0,2,1) = 345168 by decide]
  rw [show numerator 1 (0,2,0,2,2) = 60 by decide]
  push_cast
  ring

theorem tail_1021 (x : State→ℝ) : tailNum 1 0 2 1 x = 1037664*x 1*x 1+1382808*x 1*x 2+345144*x 2*x 2+345192*x 0*x 0+1382856*x 0*x 1+690336*x 0*x 2 := by
  simp only [tailNum,Fin.sum_univ_three]
  rw [show numerator 1 (0,2,1,0,0) = 345192 by decide]
  rw [show numerator 1 (0,2,1,0,1) = 691428 by decide]
  rw [show numerator 1 (0,2,1,0,2) = 345168 by decide]
  rw [show numerator 1 (0,2,1,1,0) = 691428 by decide]
  rw [show numerator 1 (0,2,1,1,1) = 1037664 by decide]
  rw [show numerator 1 (0,2,1,1,2) = 691404 by decide]
  rw [show numerator 1 (0,2,1,2,0) = 345168 by decide]
  rw [show numerator 1 (0,2,1,2,1) = 691404 by decide]
  rw [show numerator 1 (0,2,1,2,2) = 345144 by decide]
  push_cast
  ring

theorem tail_1022 (x : State→ℝ) : tailNum 1 0 2 2 x = 691404*x 1*x 1+690288*x 1*x 2+612*x 2*x 2+84*x 0*x 0+690336*x 0*x 1+120*x 0*x 2 := by
  simp only [tailNum,Fin.sum_univ_three]
  rw [show numerator 1 (0,2,2,0,0) = 84 by decide]
  rw [show numerator 1 (0,2,2,0,1) = 345168 by decide]
  rw [show numerator 1 (0,2,2,0,2) = 60 by decide]
  rw [show numerator 1 (0,2,2,1,0) = 345168 by decide]
  rw [show numerator 1 (0,2,2,1,1) = 691404 by decide]
  rw [show numerator 1 (0,2,2,1,2) = 345144 by decide]
  rw [show numerator 1 (0,2,2,2,0) = 60 by decide]
  rw [show numerator 1 (0,2,2,2,1) = 345144 by decide]
  rw [show numerator 1 (0,2,2,2,2) = 612 by decide]
  push_cast
  ring

theorem tail_1100 (x : State→ℝ) : tailNum 1 1 0 0 x = 1037112*x 1*x 1+1382856*x 1*x 2+345168*x 2*x 2+345216*x 0*x 0+1381752*x 0*x 1+690384*x 0*x 2 := by
  simp only [tailNum,Fin.sum_univ_three]
  rw [show numerator 1 (1,0,0,0,0) = 345216 by decide]
  rw [show numerator 1 (1,0,0,0,1) = 690876 by decide]
  rw [show numerator 1 (1,0,0,0,2) = 345192 by decide]
  rw [show numerator 1 (1,0,0,1,0) = 690876 by decide]
  rw [show numerator 1 (1,0,0,1,1) = 1037112 by decide]
  rw [show numerator 1 (1,0,0,1,2) = 691428 by decide]
  rw [show numerator 1 (1,0,0,2,0) = 345192 by decide]
  rw [show numerator 1 (1,0,0,2,1) = 691428 by decide]
  rw [show numerator 1 (1,0,0,2,2) = 345168 by decide]
  push_cast
  ring

theorem tail_1101 (x : State→ℝ) : tailNum 1 1 0 1 x = 1382196*x 1*x 1+2075328*x 1*x 2+691404*x 2*x 2+690876*x 0*x 0+2074224*x 0*x 1+1382856*x 0*x 2 := by
  simp only [tailNum,Fin.sum_univ_three]
  rw [show numerator 1 (1,0,1,0,0) = 690876 by decide]
  rw [show numerator 1 (1,0,1,0,1) = 1037112 by decide]
  rw [show numerator 1 (1,0,1,0,2) = 691428 by decide]
  rw [show numerator 1 (1,0,1,1,0) = 1037112 by decide]
  rw [show numerator 1 (1,0,1,1,1) = 1382196 by decide]
  rw [show numerator 1 (1,0,1,1,2) = 1037664 by decide]
  rw [show numerator 1 (1,0,1,2,0) = 691428 by decide]
  rw [show numerator 1 (1,0,1,2,1) = 1037664 by decide]
  rw [show numerator 1 (1,0,1,2,2) = 691404 by decide]
  push_cast
  ring

theorem tail_1102 (x : State→ℝ) : tailNum 1 1 0 2 x = 1037664*x 1*x 1+1382808*x 1*x 2+345144*x 2*x 2+345192*x 0*x 0+1382856*x 0*x 1+690336*x 0*x 2 := by
  simp only [tailNum,Fin.sum_univ_three]
  rw [show numerator 1 (1,0,2,0,0) = 345192 by decide]
  rw [show numerator 1 (1,0,2,0,1) = 691428 by decide]
  rw [show numerator 1 (1,0,2,0,2) = 345168 by decide]
  rw [show numerator 1 (1,0,2,1,0) = 691428 by decide]
  rw [show numerator 1 (1,0,2,1,1) = 1037664 by decide]
  rw [show numerator 1 (1,0,2,1,2) = 691404 by decide]
  rw [show numerator 1 (1,0,2,2,0) = 345168 by decide]
  rw [show numerator 1 (1,0,2,2,1) = 691404 by decide]
  rw [show numerator 1 (1,0,2,2,2) = 345144 by decide]
  push_cast
  ring

theorem tail_1110 (x : State→ℝ) : tailNum 1 1 1 0 x = 1382196*x 1*x 1+2075328*x 1*x 2+691404*x 2*x 2+690876*x 0*x 0+2074224*x 0*x 1+1382856*x 0*x 2 := by
  simp only [tailNum,Fin.sum_univ_three]
  rw [show numerator 1 (1,1,0,0,0) = 690876 by decide]
  rw [show numerator 1 (1,1,0,0,1) = 1037112 by decide]
  rw [show numerator 1 (1,1,0,0,2) = 691428 by decide]
  rw [show numerator 1 (1,1,0,1,0) = 1037112 by decide]
  rw [show numerator 1 (1,1,0,1,1) = 1382196 by decide]
  rw [show numerator 1 (1,1,0,1,2) = 1037664 by decide]
  rw [show numerator 1 (1,1,0,2,0) = 691428 by decide]
  rw [show numerator 1 (1,1,0,2,1) = 1037664 by decide]
  rw [show numerator 1 (1,1,0,2,2) = 691404 by decide]
  push_cast
  ring

theorem tail_1111 (x : State→ℝ) : tailNum 1 1 1 1 x = 1724400*x 1*x 1+2764344*x 1*x 2+1037064*x 2*x 2+1037112*x 0*x 0+2764392*x 0*x 1+2075328*x 0*x 2 := by
  simp only [tailNum,Fin.sum_univ_three]
  rw [show numerator 1 (1,1,1,0,0) = 1037112 by decide]
  rw [show numerator 1 (1,1,1,0,1) = 1382196 by decide]
  rw [show numerator 1 (1,1,1,0,2) = 1037664 by decide]
  rw [show numerator 1 (1,1,1,1,0) = 1382196 by decide]
  rw [show numerator 1 (1,1,1,1,1) = 1724400 by decide]
  rw [show numerator 1 (1,1,1,1,2) = 1382172 by decide]
  rw [show numerator 1 (1,1,1,2,0) = 1037664 by decide]
  rw [show numerator 1 (1,1,1,2,1) = 1382172 by decide]
  rw [show numerator 1 (1,1,1,2,2) = 1037064 by decide]
  push_cast
  ring

theorem tail_1112 (x : State→ℝ) : tailNum 1 1 1 2 x = 1382172*x 1*x 1+2074128*x 1*x 2+690804*x 2*x 2+691428*x 0*x 0+2075328*x 0*x 1+1382808*x 0*x 2 := by
  simp only [tailNum,Fin.sum_univ_three]
  rw [show numerator 1 (1,1,2,0,0) = 691428 by decide]
  rw [show numerator 1 (1,1,2,0,1) = 1037664 by decide]
  rw [show numerator 1 (1,1,2,0,2) = 691404 by decide]
  rw [show numerator 1 (1,1,2,1,0) = 1037664 by decide]
  rw [show numerator 1 (1,1,2,1,1) = 1382172 by decide]
  rw [show numerator 1 (1,1,2,1,2) = 1037064 by decide]
  rw [show numerator 1 (1,1,2,2,0) = 691404 by decide]
  rw [show numerator 1 (1,1,2,2,1) = 1037064 by decide]
  rw [show numerator 1 (1,1,2,2,2) = 690804 by decide]
  push_cast
  ring

theorem tail_1120 (x : State→ℝ) : tailNum 1 1 2 0 x = 1037664*x 1*x 1+1382808*x 1*x 2+345144*x 2*x 2+345192*x 0*x 0+1382856*x 0*x 1+690336*x 0*x 2 := by
  simp only [tailNum,Fin.sum_univ_three]
  rw [show numerator 1 (1,2,0,0,0) = 345192 by decide]
  rw [show numerator 1 (1,2,0,0,1) = 691428 by decide]
  rw [show numerator 1 (1,2,0,0,2) = 345168 by decide]
  rw [show numerator 1 (1,2,0,1,0) = 691428 by decide]
  rw [show numerator 1 (1,2,0,1,1) = 1037664 by decide]
  rw [show numerator 1 (1,2,0,1,2) = 691404 by decide]
  rw [show numerator 1 (1,2,0,2,0) = 345168 by decide]
  rw [show numerator 1 (1,2,0,2,1) = 691404 by decide]
  rw [show numerator 1 (1,2,0,2,2) = 345144 by decide]
  push_cast
  ring

theorem tail_1121 (x : State→ℝ) : tailNum 1 1 2 1 x = 1382172*x 1*x 1+2074128*x 1*x 2+690804*x 2*x 2+691428*x 0*x 0+2075328*x 0*x 1+1382808*x 0*x 2 := by
  simp only [tailNum,Fin.sum_univ_three]
  rw [show numerator 1 (1,2,1,0,0) = 691428 by decide]
  rw [show numerator 1 (1,2,1,0,1) = 1037664 by decide]
  rw [show numerator 1 (1,2,1,0,2) = 691404 by decide]
  rw [show numerator 1 (1,2,1,1,0) = 1037664 by decide]
  rw [show numerator 1 (1,2,1,1,1) = 1382172 by decide]
  rw [show numerator 1 (1,2,1,1,2) = 1037064 by decide]
  rw [show numerator 1 (1,2,1,2,0) = 691404 by decide]
  rw [show numerator 1 (1,2,1,2,1) = 1037064 by decide]
  rw [show numerator 1 (1,2,1,2,2) = 690804 by decide]
  push_cast
  ring

theorem tail_1122 (x : State→ℝ) : tailNum 1 1 2 2 x = 1037064*x 1*x 1+1381608*x 1*x 2+345120*x 2*x 2+345168*x 0*x 0+1382808*x 0*x 1+690288*x 0*x 2 := by
  simp only [tailNum,Fin.sum_univ_three]
  rw [show numerator 1 (1,2,2,0,0) = 345168 by decide]
  rw [show numerator 1 (1,2,2,0,1) = 691404 by decide]
  rw [show numerator 1 (1,2,2,0,2) = 345144 by decide]
  rw [show numerator 1 (1,2,2,1,0) = 691404 by decide]
  rw [show numerator 1 (1,2,2,1,1) = 1037064 by decide]
  rw [show numerator 1 (1,2,2,1,2) = 690804 by decide]
  rw [show numerator 1 (1,2,2,2,0) = 345144 by decide]
  rw [show numerator 1 (1,2,2,2,1) = 690804 by decide]
  rw [show numerator 1 (1,2,2,2,2) = 345120 by decide]
  push_cast
  ring

theorem tail_1200 (x : State→ℝ) : tailNum 1 2 0 0 x = 691428*x 1*x 1+690336*x 1*x 2+60*x 2*x 2+684*x 0*x 0+690384*x 0*x 1+168*x 0*x 2 := by
  simp only [tailNum,Fin.sum_univ_three]
  rw [show numerator 1 (2,0,0,0,0) = 684 by decide]
  rw [show numerator 1 (2,0,0,0,1) = 345192 by decide]
  rw [show numerator 1 (2,0,0,0,2) = 84 by decide]
  rw [show numerator 1 (2,0,0,1,0) = 345192 by decide]
  rw [show numerator 1 (2,0,0,1,1) = 691428 by decide]
  rw [show numerator 1 (2,0,0,1,2) = 345168 by decide]
  rw [show numerator 1 (2,0,0,2,0) = 84 by decide]
  rw [show numerator 1 (2,0,0,2,1) = 345168 by decide]
  rw [show numerator 1 (2,0,0,2,2) = 60 by decide]
  push_cast
  ring

theorem tail_1201 (x : State→ℝ) : tailNum 1 2 0 1 x = 1037664*x 1*x 1+1382808*x 1*x 2+345144*x 2*x 2+345192*x 0*x 0+1382856*x 0*x 1+690336*x 0*x 2 := by
  simp only [tailNum,Fin.sum_univ_three]
  rw [show numerator 1 (2,0,1,0,0) = 345192 by decide]
  rw [show numerator 1 (2,0,1,0,1) = 691428 by decide]
  rw [show numerator 1 (2,0,1,0,2) = 345168 by decide]
  rw [show numerator 1 (2,0,1,1,0) = 691428 by decide]
  rw [show numerator 1 (2,0,1,1,1) = 1037664 by decide]
  rw [show numerator 1 (2,0,1,1,2) = 691404 by decide]
  rw [show numerator 1 (2,0,1,2,0) = 345168 by decide]
  rw [show numerator 1 (2,0,1,2,1) = 691404 by decide]
  rw [show numerator 1 (2,0,1,2,2) = 345144 by decide]
  push_cast
  ring

theorem tail_1202 (x : State→ℝ) : tailNum 1 2 0 2 x = 691404*x 1*x 1+690288*x 1*x 2+612*x 2*x 2+84*x 0*x 0+690336*x 0*x 1+120*x 0*x 2 := by
  simp only [tailNum,Fin.sum_univ_three]
  rw [show numerator 1 (2,0,2,0,0) = 84 by decide]
  rw [show numerator 1 (2,0,2,0,1) = 345168 by decide]
  rw [show numerator 1 (2,0,2,0,2) = 60 by decide]
  rw [show numerator 1 (2,0,2,1,0) = 345168 by decide]
  rw [show numerator 1 (2,0,2,1,1) = 691404 by decide]
  rw [show numerator 1 (2,0,2,1,2) = 345144 by decide]
  rw [show numerator 1 (2,0,2,2,0) = 60 by decide]
  rw [show numerator 1 (2,0,2,2,1) = 345144 by decide]
  rw [show numerator 1 (2,0,2,2,2) = 612 by decide]
  push_cast
  ring

theorem tail_1210 (x : State→ℝ) : tailNum 1 2 1 0 x = 1037664*x 1*x 1+1382808*x 1*x 2+345144*x 2*x 2+345192*x 0*x 0+1382856*x 0*x 1+690336*x 0*x 2 := by
  simp only [tailNum,Fin.sum_univ_three]
  rw [show numerator 1 (2,1,0,0,0) = 345192 by decide]
  rw [show numerator 1 (2,1,0,0,1) = 691428 by decide]
  rw [show numerator 1 (2,1,0,0,2) = 345168 by decide]
  rw [show numerator 1 (2,1,0,1,0) = 691428 by decide]
  rw [show numerator 1 (2,1,0,1,1) = 1037664 by decide]
  rw [show numerator 1 (2,1,0,1,2) = 691404 by decide]
  rw [show numerator 1 (2,1,0,2,0) = 345168 by decide]
  rw [show numerator 1 (2,1,0,2,1) = 691404 by decide]
  rw [show numerator 1 (2,1,0,2,2) = 345144 by decide]
  push_cast
  ring

theorem tail_1211 (x : State→ℝ) : tailNum 1 2 1 1 x = 1382172*x 1*x 1+2074128*x 1*x 2+690804*x 2*x 2+691428*x 0*x 0+2075328*x 0*x 1+1382808*x 0*x 2 := by
  simp only [tailNum,Fin.sum_univ_three]
  rw [show numerator 1 (2,1,1,0,0) = 691428 by decide]
  rw [show numerator 1 (2,1,1,0,1) = 1037664 by decide]
  rw [show numerator 1 (2,1,1,0,2) = 691404 by decide]
  rw [show numerator 1 (2,1,1,1,0) = 1037664 by decide]
  rw [show numerator 1 (2,1,1,1,1) = 1382172 by decide]
  rw [show numerator 1 (2,1,1,1,2) = 1037064 by decide]
  rw [show numerator 1 (2,1,1,2,0) = 691404 by decide]
  rw [show numerator 1 (2,1,1,2,1) = 1037064 by decide]
  rw [show numerator 1 (2,1,1,2,2) = 690804 by decide]
  push_cast
  ring

theorem tail_1212 (x : State→ℝ) : tailNum 1 2 1 2 x = 1037064*x 1*x 1+1381608*x 1*x 2+345120*x 2*x 2+345168*x 0*x 0+1382808*x 0*x 1+690288*x 0*x 2 := by
  simp only [tailNum,Fin.sum_univ_three]
  rw [show numerator 1 (2,1,2,0,0) = 345168 by decide]
  rw [show numerator 1 (2,1,2,0,1) = 691404 by decide]
  rw [show numerator 1 (2,1,2,0,2) = 345144 by decide]
  rw [show numerator 1 (2,1,2,1,0) = 691404 by decide]
  rw [show numerator 1 (2,1,2,1,1) = 1037064 by decide]
  rw [show numerator 1 (2,1,2,1,2) = 690804 by decide]
  rw [show numerator 1 (2,1,2,2,0) = 345144 by decide]
  rw [show numerator 1 (2,1,2,2,1) = 690804 by decide]
  rw [show numerator 1 (2,1,2,2,2) = 345120 by decide]
  push_cast
  ring

theorem tail_1220 (x : State→ℝ) : tailNum 1 2 2 0 x = 691404*x 1*x 1+690288*x 1*x 2+612*x 2*x 2+84*x 0*x 0+690336*x 0*x 1+120*x 0*x 2 := by
  simp only [tailNum,Fin.sum_univ_three]
  rw [show numerator 1 (2,2,0,0,0) = 84 by decide]
  rw [show numerator 1 (2,2,0,0,1) = 345168 by decide]
  rw [show numerator 1 (2,2,0,0,2) = 60 by decide]
  rw [show numerator 1 (2,2,0,1,0) = 345168 by decide]
  rw [show numerator 1 (2,2,0,1,1) = 691404 by decide]
  rw [show numerator 1 (2,2,0,1,2) = 345144 by decide]
  rw [show numerator 1 (2,2,0,2,0) = 60 by decide]
  rw [show numerator 1 (2,2,0,2,1) = 345144 by decide]
  rw [show numerator 1 (2,2,0,2,2) = 612 by decide]
  push_cast
  ring

theorem tail_1221 (x : State→ℝ) : tailNum 1 2 2 1 x = 1037064*x 1*x 1+1381608*x 1*x 2+345120*x 2*x 2+345168*x 0*x 0+1382808*x 0*x 1+690288*x 0*x 2 := by
  simp only [tailNum,Fin.sum_univ_three]
  rw [show numerator 1 (2,2,1,0,0) = 345168 by decide]
  rw [show numerator 1 (2,2,1,0,1) = 691404 by decide]
  rw [show numerator 1 (2,2,1,0,2) = 345144 by decide]
  rw [show numerator 1 (2,2,1,1,0) = 691404 by decide]
  rw [show numerator 1 (2,2,1,1,1) = 1037064 by decide]
  rw [show numerator 1 (2,2,1,1,2) = 690804 by decide]
  rw [show numerator 1 (2,2,1,2,0) = 345144 by decide]
  rw [show numerator 1 (2,2,1,2,1) = 690804 by decide]
  rw [show numerator 1 (2,2,1,2,2) = 345120 by decide]
  push_cast
  ring

theorem tail_1222 (x : State→ℝ) : tailNum 1 2 2 2 x = 690804*x 1*x 1+690240*x 1*x 2+1740*x 2*x 2+60*x 0*x 0+690288*x 0*x 1+1224*x 0*x 2 := by
  simp only [tailNum,Fin.sum_univ_three]
  rw [show numerator 1 (2,2,2,0,0) = 60 by decide]
  rw [show numerator 1 (2,2,2,0,1) = 345144 by decide]
  rw [show numerator 1 (2,2,2,0,2) = 612 by decide]
  rw [show numerator 1 (2,2,2,1,0) = 345144 by decide]
  rw [show numerator 1 (2,2,2,1,1) = 690804 by decide]
  rw [show numerator 1 (2,2,2,1,2) = 345120 by decide]
  rw [show numerator 1 (2,2,2,2,0) = 612 by decide]
  rw [show numerator 1 (2,2,2,2,1) = 345120 by decide]
  rw [show numerator 1 (2,2,2,2,2) = 1740 by decide]
  push_cast
  ring

theorem tail_2000 (x : State→ℝ) : tailNum 2 0 0 0 x = 60*x 1*x 1+690288*x 1*x 2+690804*x 2*x 2+1740*x 0*x 0+1224*x 0*x 1+690240*x 0*x 2 := by
  simp only [tailNum,Fin.sum_univ_three]
  rw [show numerator 2 (0,0,0,0,0) = 1740 by decide]
  rw [show numerator 2 (0,0,0,0,1) = 612 by decide]
  rw [show numerator 2 (0,0,0,0,2) = 345120 by decide]
  rw [show numerator 2 (0,0,0,1,0) = 612 by decide]
  rw [show numerator 2 (0,0,0,1,1) = 60 by decide]
  rw [show numerator 2 (0,0,0,1,2) = 345144 by decide]
  rw [show numerator 2 (0,0,0,2,0) = 345120 by decide]
  rw [show numerator 2 (0,0,0,2,1) = 345144 by decide]
  rw [show numerator 2 (0,0,0,2,2) = 690804 by decide]
  push_cast
  ring

theorem tail_2001 (x : State→ℝ) : tailNum 2 0 0 1 x = 84*x 1*x 1+690336*x 1*x 2+691404*x 2*x 2+612*x 0*x 0+120*x 0*x 1+690288*x 0*x 2 := by
  simp only [tailNum,Fin.sum_univ_three]
  rw [show numerator 2 (0,0,1,0,0) = 612 by decide]
  rw [show numerator 2 (0,0,1,0,1) = 60 by decide]
  rw [show numerator 2 (0,0,1,0,2) = 345144 by decide]
  rw [show numerator 2 (0,0,1,1,0) = 60 by decide]
  rw [show numerator 2 (0,0,1,1,1) = 84 by decide]
  rw [show numerator 2 (0,0,1,1,2) = 345168 by decide]
  rw [show numerator 2 (0,0,1,2,0) = 345144 by decide]
  rw [show numerator 2 (0,0,1,2,1) = 345168 by decide]
  rw [show numerator 2 (0,0,1,2,2) = 691404 by decide]
  push_cast
  ring

theorem tail_2002 (x : State→ℝ) : tailNum 2 0 0 2 x = 345168*x 1*x 1+1382808*x 1*x 2+1037064*x 2*x 2+345120*x 0*x 0+690288*x 0*x 1+1381608*x 0*x 2 := by
  simp only [tailNum,Fin.sum_univ_three]
  rw [show numerator 2 (0,0,2,0,0) = 345120 by decide]
  rw [show numerator 2 (0,0,2,0,1) = 345144 by decide]
  rw [show numerator 2 (0,0,2,0,2) = 690804 by decide]
  rw [show numerator 2 (0,0,2,1,0) = 345144 by decide]
  rw [show numerator 2 (0,0,2,1,1) = 345168 by decide]
  rw [show numerator 2 (0,0,2,1,2) = 691404 by decide]
  rw [show numerator 2 (0,0,2,2,0) = 690804 by decide]
  rw [show numerator 2 (0,0,2,2,1) = 691404 by decide]
  rw [show numerator 2 (0,0,2,2,2) = 1037064 by decide]
  push_cast
  ring

theorem tail_2010 (x : State→ℝ) : tailNum 2 0 1 0 x = 84*x 1*x 1+690336*x 1*x 2+691404*x 2*x 2+612*x 0*x 0+120*x 0*x 1+690288*x 0*x 2 := by
  simp only [tailNum,Fin.sum_univ_three]
  rw [show numerator 2 (0,1,0,0,0) = 612 by decide]
  rw [show numerator 2 (0,1,0,0,1) = 60 by decide]
  rw [show numerator 2 (0,1,0,0,2) = 345144 by decide]
  rw [show numerator 2 (0,1,0,1,0) = 60 by decide]
  rw [show numerator 2 (0,1,0,1,1) = 84 by decide]
  rw [show numerator 2 (0,1,0,1,2) = 345168 by decide]
  rw [show numerator 2 (0,1,0,2,0) = 345144 by decide]
  rw [show numerator 2 (0,1,0,2,1) = 345168 by decide]
  rw [show numerator 2 (0,1,0,2,2) = 691404 by decide]
  push_cast
  ring

theorem tail_2011 (x : State→ℝ) : tailNum 2 0 1 1 x = 684*x 1*x 1+690384*x 1*x 2+691428*x 2*x 2+60*x 0*x 0+168*x 0*x 1+690336*x 0*x 2 := by
  simp only [tailNum,Fin.sum_univ_three]
  rw [show numerator 2 (0,1,1,0,0) = 60 by decide]
  rw [show numerator 2 (0,1,1,0,1) = 84 by decide]
  rw [show numerator 2 (0,1,1,0,2) = 345168 by decide]
  rw [show numerator 2 (0,1,1,1,0) = 84 by decide]
  rw [show numerator 2 (0,1,1,1,1) = 684 by decide]
  rw [show numerator 2 (0,1,1,1,2) = 345192 by decide]
  rw [show numerator 2 (0,1,1,2,0) = 345168 by decide]
  rw [show numerator 2 (0,1,1,2,1) = 345192 by decide]
  rw [show numerator 2 (0,1,1,2,2) = 691428 by decide]
  push_cast
  ring

theorem tail_2012 (x : State→ℝ) : tailNum 2 0 1 2 x = 345192*x 1*x 1+1382856*x 1*x 2+1037664*x 2*x 2+345144*x 0*x 0+690336*x 0*x 1+1382808*x 0*x 2 := by
  simp only [tailNum,Fin.sum_univ_three]
  rw [show numerator 2 (0,1,2,0,0) = 345144 by decide]
  rw [show numerator 2 (0,1,2,0,1) = 345168 by decide]
  rw [show numerator 2 (0,1,2,0,2) = 691404 by decide]
  rw [show numerator 2 (0,1,2,1,0) = 345168 by decide]
  rw [show numerator 2 (0,1,2,1,1) = 345192 by decide]
  rw [show numerator 2 (0,1,2,1,2) = 691428 by decide]
  rw [show numerator 2 (0,1,2,2,0) = 691404 by decide]
  rw [show numerator 2 (0,1,2,2,1) = 691428 by decide]
  rw [show numerator 2 (0,1,2,2,2) = 1037664 by decide]
  push_cast
  ring

theorem tail_2020 (x : State→ℝ) : tailNum 2 0 2 0 x = 345168*x 1*x 1+1382808*x 1*x 2+1037064*x 2*x 2+345120*x 0*x 0+690288*x 0*x 1+1381608*x 0*x 2 := by
  simp only [tailNum,Fin.sum_univ_three]
  rw [show numerator 2 (0,2,0,0,0) = 345120 by decide]
  rw [show numerator 2 (0,2,0,0,1) = 345144 by decide]
  rw [show numerator 2 (0,2,0,0,2) = 690804 by decide]
  rw [show numerator 2 (0,2,0,1,0) = 345144 by decide]
  rw [show numerator 2 (0,2,0,1,1) = 345168 by decide]
  rw [show numerator 2 (0,2,0,1,2) = 691404 by decide]
  rw [show numerator 2 (0,2,0,2,0) = 690804 by decide]
  rw [show numerator 2 (0,2,0,2,1) = 691404 by decide]
  rw [show numerator 2 (0,2,0,2,2) = 1037064 by decide]
  push_cast
  ring

theorem tail_2021 (x : State→ℝ) : tailNum 2 0 2 1 x = 345192*x 1*x 1+1382856*x 1*x 2+1037664*x 2*x 2+345144*x 0*x 0+690336*x 0*x 1+1382808*x 0*x 2 := by
  simp only [tailNum,Fin.sum_univ_three]
  rw [show numerator 2 (0,2,1,0,0) = 345144 by decide]
  rw [show numerator 2 (0,2,1,0,1) = 345168 by decide]
  rw [show numerator 2 (0,2,1,0,2) = 691404 by decide]
  rw [show numerator 2 (0,2,1,1,0) = 345168 by decide]
  rw [show numerator 2 (0,2,1,1,1) = 345192 by decide]
  rw [show numerator 2 (0,2,1,1,2) = 691428 by decide]
  rw [show numerator 2 (0,2,1,2,0) = 691404 by decide]
  rw [show numerator 2 (0,2,1,2,1) = 691428 by decide]
  rw [show numerator 2 (0,2,1,2,2) = 1037664 by decide]
  push_cast
  ring

theorem tail_2022 (x : State→ℝ) : tailNum 2 0 2 2 x = 691428*x 1*x 1+2075328*x 1*x 2+1382172*x 2*x 2+690804*x 0*x 0+1382808*x 0*x 1+2074128*x 0*x 2 := by
  simp only [tailNum,Fin.sum_univ_three]
  rw [show numerator 2 (0,2,2,0,0) = 690804 by decide]
  rw [show numerator 2 (0,2,2,0,1) = 691404 by decide]
  rw [show numerator 2 (0,2,2,0,2) = 1037064 by decide]
  rw [show numerator 2 (0,2,2,1,0) = 691404 by decide]
  rw [show numerator 2 (0,2,2,1,1) = 691428 by decide]
  rw [show numerator 2 (0,2,2,1,2) = 1037664 by decide]
  rw [show numerator 2 (0,2,2,2,0) = 1037064 by decide]
  rw [show numerator 2 (0,2,2,2,1) = 1037664 by decide]
  rw [show numerator 2 (0,2,2,2,2) = 1382172 by decide]
  push_cast
  ring

theorem tail_2100 (x : State→ℝ) : tailNum 2 1 0 0 x = 84*x 1*x 1+690336*x 1*x 2+691404*x 2*x 2+612*x 0*x 0+120*x 0*x 1+690288*x 0*x 2 := by
  simp only [tailNum,Fin.sum_univ_three]
  rw [show numerator 2 (1,0,0,0,0) = 612 by decide]
  rw [show numerator 2 (1,0,0,0,1) = 60 by decide]
  rw [show numerator 2 (1,0,0,0,2) = 345144 by decide]
  rw [show numerator 2 (1,0,0,1,0) = 60 by decide]
  rw [show numerator 2 (1,0,0,1,1) = 84 by decide]
  rw [show numerator 2 (1,0,0,1,2) = 345168 by decide]
  rw [show numerator 2 (1,0,0,2,0) = 345144 by decide]
  rw [show numerator 2 (1,0,0,2,1) = 345168 by decide]
  rw [show numerator 2 (1,0,0,2,2) = 691404 by decide]
  push_cast
  ring

theorem tail_2101 (x : State→ℝ) : tailNum 2 1 0 1 x = 684*x 1*x 1+690384*x 1*x 2+691428*x 2*x 2+60*x 0*x 0+168*x 0*x 1+690336*x 0*x 2 := by
  simp only [tailNum,Fin.sum_univ_three]
  rw [show numerator 2 (1,0,1,0,0) = 60 by decide]
  rw [show numerator 2 (1,0,1,0,1) = 84 by decide]
  rw [show numerator 2 (1,0,1,0,2) = 345168 by decide]
  rw [show numerator 2 (1,0,1,1,0) = 84 by decide]
  rw [show numerator 2 (1,0,1,1,1) = 684 by decide]
  rw [show numerator 2 (1,0,1,1,2) = 345192 by decide]
  rw [show numerator 2 (1,0,1,2,0) = 345168 by decide]
  rw [show numerator 2 (1,0,1,2,1) = 345192 by decide]
  rw [show numerator 2 (1,0,1,2,2) = 691428 by decide]
  push_cast
  ring

theorem tail_2102 (x : State→ℝ) : tailNum 2 1 0 2 x = 345192*x 1*x 1+1382856*x 1*x 2+1037664*x 2*x 2+345144*x 0*x 0+690336*x 0*x 1+1382808*x 0*x 2 := by
  simp only [tailNum,Fin.sum_univ_three]
  rw [show numerator 2 (1,0,2,0,0) = 345144 by decide]
  rw [show numerator 2 (1,0,2,0,1) = 345168 by decide]
  rw [show numerator 2 (1,0,2,0,2) = 691404 by decide]
  rw [show numerator 2 (1,0,2,1,0) = 345168 by decide]
  rw [show numerator 2 (1,0,2,1,1) = 345192 by decide]
  rw [show numerator 2 (1,0,2,1,2) = 691428 by decide]
  rw [show numerator 2 (1,0,2,2,0) = 691404 by decide]
  rw [show numerator 2 (1,0,2,2,1) = 691428 by decide]
  rw [show numerator 2 (1,0,2,2,2) = 1037664 by decide]
  push_cast
  ring

theorem tail_2110 (x : State→ℝ) : tailNum 2 1 1 0 x = 684*x 1*x 1+690384*x 1*x 2+691428*x 2*x 2+60*x 0*x 0+168*x 0*x 1+690336*x 0*x 2 := by
  simp only [tailNum,Fin.sum_univ_three]
  rw [show numerator 2 (1,1,0,0,0) = 60 by decide]
  rw [show numerator 2 (1,1,0,0,1) = 84 by decide]
  rw [show numerator 2 (1,1,0,0,2) = 345168 by decide]
  rw [show numerator 2 (1,1,0,1,0) = 84 by decide]
  rw [show numerator 2 (1,1,0,1,1) = 684 by decide]
  rw [show numerator 2 (1,1,0,1,2) = 345192 by decide]
  rw [show numerator 2 (1,1,0,2,0) = 345168 by decide]
  rw [show numerator 2 (1,1,0,2,1) = 345192 by decide]
  rw [show numerator 2 (1,1,0,2,2) = 691428 by decide]
  push_cast
  ring

theorem tail_2111 (x : State→ℝ) : tailNum 2 1 1 1 x = 1860*x 1*x 1+690432*x 1*x 2+690876*x 2*x 2+84*x 0*x 0+1368*x 0*x 1+690384*x 0*x 2 := by
  simp only [tailNum,Fin.sum_univ_three]
  rw [show numerator 2 (1,1,1,0,0) = 84 by decide]
  rw [show numerator 2 (1,1,1,0,1) = 684 by decide]
  rw [show numerator 2 (1,1,1,0,2) = 345192 by decide]
  rw [show numerator 2 (1,1,1,1,0) = 684 by decide]
  rw [show numerator 2 (1,1,1,1,1) = 1860 by decide]
  rw [show numerator 2 (1,1,1,1,2) = 345216 by decide]
  rw [show numerator 2 (1,1,1,2,0) = 345192 by decide]
  rw [show numerator 2 (1,1,1,2,1) = 345216 by decide]
  rw [show numerator 2 (1,1,1,2,2) = 690876 by decide]
  push_cast
  ring

theorem tail_2112 (x : State→ℝ) : tailNum 2 1 1 2 x = 345216*x 1*x 1+1381752*x 1*x 2+1037112*x 2*x 2+345168*x 0*x 0+690384*x 0*x 1+1382856*x 0*x 2 := by
  simp only [tailNum,Fin.sum_univ_three]
  rw [show numerator 2 (1,1,2,0,0) = 345168 by decide]
  rw [show numerator 2 (1,1,2,0,1) = 345192 by decide]
  rw [show numerator 2 (1,1,2,0,2) = 691428 by decide]
  rw [show numerator 2 (1,1,2,1,0) = 345192 by decide]
  rw [show numerator 2 (1,1,2,1,1) = 345216 by decide]
  rw [show numerator 2 (1,1,2,1,2) = 690876 by decide]
  rw [show numerator 2 (1,1,2,2,0) = 691428 by decide]
  rw [show numerator 2 (1,1,2,2,1) = 690876 by decide]
  rw [show numerator 2 (1,1,2,2,2) = 1037112 by decide]
  push_cast
  ring

theorem tail_2120 (x : State→ℝ) : tailNum 2 1 2 0 x = 345192*x 1*x 1+1382856*x 1*x 2+1037664*x 2*x 2+345144*x 0*x 0+690336*x 0*x 1+1382808*x 0*x 2 := by
  simp only [tailNum,Fin.sum_univ_three]
  rw [show numerator 2 (1,2,0,0,0) = 345144 by decide]
  rw [show numerator 2 (1,2,0,0,1) = 345168 by decide]
  rw [show numerator 2 (1,2,0,0,2) = 691404 by decide]
  rw [show numerator 2 (1,2,0,1,0) = 345168 by decide]
  rw [show numerator 2 (1,2,0,1,1) = 345192 by decide]
  rw [show numerator 2 (1,2,0,1,2) = 691428 by decide]
  rw [show numerator 2 (1,2,0,2,0) = 691404 by decide]
  rw [show numerator 2 (1,2,0,2,1) = 691428 by decide]
  rw [show numerator 2 (1,2,0,2,2) = 1037664 by decide]
  push_cast
  ring

theorem tail_2121 (x : State→ℝ) : tailNum 2 1 2 1 x = 345216*x 1*x 1+1381752*x 1*x 2+1037112*x 2*x 2+345168*x 0*x 0+690384*x 0*x 1+1382856*x 0*x 2 := by
  simp only [tailNum,Fin.sum_univ_three]
  rw [show numerator 2 (1,2,1,0,0) = 345168 by decide]
  rw [show numerator 2 (1,2,1,0,1) = 345192 by decide]
  rw [show numerator 2 (1,2,1,0,2) = 691428 by decide]
  rw [show numerator 2 (1,2,1,1,0) = 345192 by decide]
  rw [show numerator 2 (1,2,1,1,1) = 345216 by decide]
  rw [show numerator 2 (1,2,1,1,2) = 690876 by decide]
  rw [show numerator 2 (1,2,1,2,0) = 691428 by decide]
  rw [show numerator 2 (1,2,1,2,1) = 690876 by decide]
  rw [show numerator 2 (1,2,1,2,2) = 1037112 by decide]
  push_cast
  ring

theorem tail_2122 (x : State→ℝ) : tailNum 2 1 2 2 x = 690876*x 1*x 1+2074224*x 1*x 2+1382196*x 2*x 2+691404*x 0*x 0+1382856*x 0*x 1+2075328*x 0*x 2 := by
  simp only [tailNum,Fin.sum_univ_three]
  rw [show numerator 2 (1,2,2,0,0) = 691404 by decide]
  rw [show numerator 2 (1,2,2,0,1) = 691428 by decide]
  rw [show numerator 2 (1,2,2,0,2) = 1037664 by decide]
  rw [show numerator 2 (1,2,2,1,0) = 691428 by decide]
  rw [show numerator 2 (1,2,2,1,1) = 690876 by decide]
  rw [show numerator 2 (1,2,2,1,2) = 1037112 by decide]
  rw [show numerator 2 (1,2,2,2,0) = 1037664 by decide]
  rw [show numerator 2 (1,2,2,2,1) = 1037112 by decide]
  rw [show numerator 2 (1,2,2,2,2) = 1382196 by decide]
  push_cast
  ring

theorem tail_2200 (x : State→ℝ) : tailNum 2 2 0 0 x = 345168*x 1*x 1+1382808*x 1*x 2+1037064*x 2*x 2+345120*x 0*x 0+690288*x 0*x 1+1381608*x 0*x 2 := by
  simp only [tailNum,Fin.sum_univ_three]
  rw [show numerator 2 (2,0,0,0,0) = 345120 by decide]
  rw [show numerator 2 (2,0,0,0,1) = 345144 by decide]
  rw [show numerator 2 (2,0,0,0,2) = 690804 by decide]
  rw [show numerator 2 (2,0,0,1,0) = 345144 by decide]
  rw [show numerator 2 (2,0,0,1,1) = 345168 by decide]
  rw [show numerator 2 (2,0,0,1,2) = 691404 by decide]
  rw [show numerator 2 (2,0,0,2,0) = 690804 by decide]
  rw [show numerator 2 (2,0,0,2,1) = 691404 by decide]
  rw [show numerator 2 (2,0,0,2,2) = 1037064 by decide]
  push_cast
  ring

theorem tail_2201 (x : State→ℝ) : tailNum 2 2 0 1 x = 345192*x 1*x 1+1382856*x 1*x 2+1037664*x 2*x 2+345144*x 0*x 0+690336*x 0*x 1+1382808*x 0*x 2 := by
  simp only [tailNum,Fin.sum_univ_three]
  rw [show numerator 2 (2,0,1,0,0) = 345144 by decide]
  rw [show numerator 2 (2,0,1,0,1) = 345168 by decide]
  rw [show numerator 2 (2,0,1,0,2) = 691404 by decide]
  rw [show numerator 2 (2,0,1,1,0) = 345168 by decide]
  rw [show numerator 2 (2,0,1,1,1) = 345192 by decide]
  rw [show numerator 2 (2,0,1,1,2) = 691428 by decide]
  rw [show numerator 2 (2,0,1,2,0) = 691404 by decide]
  rw [show numerator 2 (2,0,1,2,1) = 691428 by decide]
  rw [show numerator 2 (2,0,1,2,2) = 1037664 by decide]
  push_cast
  ring

theorem tail_2202 (x : State→ℝ) : tailNum 2 2 0 2 x = 691428*x 1*x 1+2075328*x 1*x 2+1382172*x 2*x 2+690804*x 0*x 0+1382808*x 0*x 1+2074128*x 0*x 2 := by
  simp only [tailNum,Fin.sum_univ_three]
  rw [show numerator 2 (2,0,2,0,0) = 690804 by decide]
  rw [show numerator 2 (2,0,2,0,1) = 691404 by decide]
  rw [show numerator 2 (2,0,2,0,2) = 1037064 by decide]
  rw [show numerator 2 (2,0,2,1,0) = 691404 by decide]
  rw [show numerator 2 (2,0,2,1,1) = 691428 by decide]
  rw [show numerator 2 (2,0,2,1,2) = 1037664 by decide]
  rw [show numerator 2 (2,0,2,2,0) = 1037064 by decide]
  rw [show numerator 2 (2,0,2,2,1) = 1037664 by decide]
  rw [show numerator 2 (2,0,2,2,2) = 1382172 by decide]
  push_cast
  ring

theorem tail_2210 (x : State→ℝ) : tailNum 2 2 1 0 x = 345192*x 1*x 1+1382856*x 1*x 2+1037664*x 2*x 2+345144*x 0*x 0+690336*x 0*x 1+1382808*x 0*x 2 := by
  simp only [tailNum,Fin.sum_univ_three]
  rw [show numerator 2 (2,1,0,0,0) = 345144 by decide]
  rw [show numerator 2 (2,1,0,0,1) = 345168 by decide]
  rw [show numerator 2 (2,1,0,0,2) = 691404 by decide]
  rw [show numerator 2 (2,1,0,1,0) = 345168 by decide]
  rw [show numerator 2 (2,1,0,1,1) = 345192 by decide]
  rw [show numerator 2 (2,1,0,1,2) = 691428 by decide]
  rw [show numerator 2 (2,1,0,2,0) = 691404 by decide]
  rw [show numerator 2 (2,1,0,2,1) = 691428 by decide]
  rw [show numerator 2 (2,1,0,2,2) = 1037664 by decide]
  push_cast
  ring

theorem tail_2211 (x : State→ℝ) : tailNum 2 2 1 1 x = 345216*x 1*x 1+1381752*x 1*x 2+1037112*x 2*x 2+345168*x 0*x 0+690384*x 0*x 1+1382856*x 0*x 2 := by
  simp only [tailNum,Fin.sum_univ_three]
  rw [show numerator 2 (2,1,1,0,0) = 345168 by decide]
  rw [show numerator 2 (2,1,1,0,1) = 345192 by decide]
  rw [show numerator 2 (2,1,1,0,2) = 691428 by decide]
  rw [show numerator 2 (2,1,1,1,0) = 345192 by decide]
  rw [show numerator 2 (2,1,1,1,1) = 345216 by decide]
  rw [show numerator 2 (2,1,1,1,2) = 690876 by decide]
  rw [show numerator 2 (2,1,1,2,0) = 691428 by decide]
  rw [show numerator 2 (2,1,1,2,1) = 690876 by decide]
  rw [show numerator 2 (2,1,1,2,2) = 1037112 by decide]
  push_cast
  ring

theorem tail_2212 (x : State→ℝ) : tailNum 2 2 1 2 x = 690876*x 1*x 1+2074224*x 1*x 2+1382196*x 2*x 2+691404*x 0*x 0+1382856*x 0*x 1+2075328*x 0*x 2 := by
  simp only [tailNum,Fin.sum_univ_three]
  rw [show numerator 2 (2,1,2,0,0) = 691404 by decide]
  rw [show numerator 2 (2,1,2,0,1) = 691428 by decide]
  rw [show numerator 2 (2,1,2,0,2) = 1037664 by decide]
  rw [show numerator 2 (2,1,2,1,0) = 691428 by decide]
  rw [show numerator 2 (2,1,2,1,1) = 690876 by decide]
  rw [show numerator 2 (2,1,2,1,2) = 1037112 by decide]
  rw [show numerator 2 (2,1,2,2,0) = 1037664 by decide]
  rw [show numerator 2 (2,1,2,2,1) = 1037112 by decide]
  rw [show numerator 2 (2,1,2,2,2) = 1382196 by decide]
  push_cast
  ring

theorem tail_2220 (x : State→ℝ) : tailNum 2 2 2 0 x = 691428*x 1*x 1+2075328*x 1*x 2+1382172*x 2*x 2+690804*x 0*x 0+1382808*x 0*x 1+2074128*x 0*x 2 := by
  simp only [tailNum,Fin.sum_univ_three]
  rw [show numerator 2 (2,2,0,0,0) = 690804 by decide]
  rw [show numerator 2 (2,2,0,0,1) = 691404 by decide]
  rw [show numerator 2 (2,2,0,0,2) = 1037064 by decide]
  rw [show numerator 2 (2,2,0,1,0) = 691404 by decide]
  rw [show numerator 2 (2,2,0,1,1) = 691428 by decide]
  rw [show numerator 2 (2,2,0,1,2) = 1037664 by decide]
  rw [show numerator 2 (2,2,0,2,0) = 1037064 by decide]
  rw [show numerator 2 (2,2,0,2,1) = 1037664 by decide]
  rw [show numerator 2 (2,2,0,2,2) = 1382172 by decide]
  push_cast
  ring

theorem tail_2221 (x : State→ℝ) : tailNum 2 2 2 1 x = 690876*x 1*x 1+2074224*x 1*x 2+1382196*x 2*x 2+691404*x 0*x 0+1382856*x 0*x 1+2075328*x 0*x 2 := by
  simp only [tailNum,Fin.sum_univ_three]
  rw [show numerator 2 (2,2,1,0,0) = 691404 by decide]
  rw [show numerator 2 (2,2,1,0,1) = 691428 by decide]
  rw [show numerator 2 (2,2,1,0,2) = 1037664 by decide]
  rw [show numerator 2 (2,2,1,1,0) = 691428 by decide]
  rw [show numerator 2 (2,2,1,1,1) = 690876 by decide]
  rw [show numerator 2 (2,2,1,1,2) = 1037112 by decide]
  rw [show numerator 2 (2,2,1,2,0) = 1037664 by decide]
  rw [show numerator 2 (2,2,1,2,1) = 1037112 by decide]
  rw [show numerator 2 (2,2,1,2,2) = 1382196 by decide]
  push_cast
  ring

theorem tail_2222 (x : State→ℝ) : tailNum 2 2 2 2 x = 1037112*x 1*x 1+2764392*x 1*x 2+1724400*x 2*x 2+1037064*x 0*x 0+2075328*x 0*x 1+2764344*x 0*x 2 := by
  simp only [tailNum,Fin.sum_univ_three]
  rw [show numerator 2 (2,2,2,0,0) = 1037064 by decide]
  rw [show numerator 2 (2,2,2,0,1) = 1037664 by decide]
  rw [show numerator 2 (2,2,2,0,2) = 1382172 by decide]
  rw [show numerator 2 (2,2,2,1,0) = 1037664 by decide]
  rw [show numerator 2 (2,2,2,1,1) = 1037112 by decide]
  rw [show numerator 2 (2,2,2,1,2) = 1382196 by decide]
  rw [show numerator 2 (2,2,2,2,0) = 1382172 by decide]
  rw [show numerator 2 (2,2,2,2,1) = 1382196 by decide]
  rw [show numerator 2 (2,2,2,2,2) = 1724400 by decide]
  push_cast
  ring

set_option maxHeartbeats 8000000 in
set_option maxRecDepth 4096 in
theorem frozen_homogeneous (i : State) (x : State→ℝ) :
    frozenNum i x =
      60*(28854*x i*(total x)^4 - 18*(total x)^5 -
        144*x i*sqsum x*(total x)^2+48*sqsum x*(total x)^3+
        (x (i+2)-x (i+1))*(total x)^4) := by
  rw [frozenNum_tail]
  rcases ((show ∀ i : State, i=0 ∨ i=1 ∨ i=2 by decide) i) with rfl|rfl|rfl
  · simp only [Fin.sum_univ_three,total,sqsum,tail_0000,tail_0001,tail_0002,tail_0010,tail_0011,tail_0012,tail_0020,tail_0021,tail_0022,tail_0100,tail_0101,tail_0102,tail_0110,tail_0111,tail_0112,tail_0120,tail_0121,tail_0122,tail_0200,tail_0201,tail_0202,tail_0210,tail_0211,tail_0212,tail_0220,tail_0221,tail_0222]
    change _ = 60*(28854*x 0*(x 0+x 1+x 2)^4 - 18*(x 0+x 1+x 2)^5 -144*x 0*(x 0^2+x 1^2+x 2^2)*(x 0+x 1+x 2)^2+48*(x 0^2+x 1^2+x 2^2)*(x 0+x 1+x 2)^3+(x 2-x 1)*(x 0+x 1+x 2)^4)
    ring
  · simp only [Fin.sum_univ_three,total,sqsum,tail_1000,tail_1001,tail_1002,tail_1010,tail_1011,tail_1012,tail_1020,tail_1021,tail_1022,tail_1100,tail_1101,tail_1102,tail_1110,tail_1111,tail_1112,tail_1120,tail_1121,tail_1122,tail_1200,tail_1201,tail_1202,tail_1210,tail_1211,tail_1212,tail_1220,tail_1221,tail_1222]
    change _ = 60*(28854*x 1*(x 0+x 1+x 2)^4 - 18*(x 0+x 1+x 2)^5 -144*x 1*(x 0^2+x 1^2+x 2^2)*(x 0+x 1+x 2)^2+48*(x 0^2+x 1^2+x 2^2)*(x 0+x 1+x 2)^3+(x 0-x 2)*(x 0+x 1+x 2)^4)
    ring
  · simp only [Fin.sum_univ_three,total,sqsum,tail_2000,tail_2001,tail_2002,tail_2010,tail_2011,tail_2012,tail_2020,tail_2021,tail_2022,tail_2100,tail_2101,tail_2102,tail_2110,tail_2111,tail_2112,tail_2120,tail_2121,tail_2122,tail_2200,tail_2201,tail_2202,tail_2210,tail_2211,tail_2212,tail_2220,tail_2221,tail_2222]
    change _ = 60*(28854*x 2*(x 0+x 1+x 2)^4 - 18*(x 0+x 1+x 2)^5 -144*x 2*(x 0^2+x 1^2+x 2^2)*(x 0+x 1+x 2)^2+48*(x 0^2+x 1^2+x 2^2)*(x 0+x 1+x 2)^3+(x 1-x 0)*(x 0+x 1+x 2)^4)
    ring

def q (i : State) (x : State→ℝ) : ℝ := frozenNum i x/1728000

theorem q_formula (i : State) (x : State→ℝ) (hx : total x=1) :
    28800*q i x = 28854*x i-18-144*x i*sqsum x+48*sqsum x+x (i+2)-x (i+1) := by
  rw [q,frozen_homogeneous,hx]
  ring

def frozen (i j : State) (x : State→ℝ) : ℝ :=
  ∑ a : State, ∑ b : State, ∑ c : State, ∑ d : State, ∑ e : State,
    (transition i j (a,b,c,d,e):ℝ)*x a*x b*x c*x d*x e

theorem frozen_eq_q (i j : State) (x : State→ℝ) : frozen i j x=q i x := by
  unfold frozen q frozenNum
  simp only [Finset.sum_div]
  apply Finset.sum_congr rfl
  intro a _
  apply Finset.sum_congr rfl
  intro b _
  apply Finset.sum_congr rfl
  intro c _
  apply Finset.sum_congr rfl
  intro d _
  apply Finset.sum_congr rfl
  intro e _
  simp [transition, Rat.cast_div, Rat.cast_intCast]
  ring

def centered (x : State→ℝ) (i : State) := x i-1/3
def radiusSq (x : State→ℝ) := sqsum (centered x)
def J (y : State→ℝ) (i : State) := y (i+2)-y (i+1)
def field (x : State→ℝ) (i : State) :=
  (1/24-radiusSq x)*centered x i+(1/144)*J (centered x) i

theorem radiusSq_eq (x : State→ℝ) (hx : total x=1) :
    radiusSq x=sqsum x-1/3 := by
  unfold radiusSq sqsum centered total at *
  linarith [show ((x 0-1/3)^2+(x 1-1/3)^2+(x 2-1/3)^2)- (x 0^2+x 1^2+x 2^2)=
      (-2/3)*(x 0+x 1+x 2)+1/3 by ring]

theorem actual_mean_field (i j : State) (x : State→ℝ) (hx : total x=1) :
    frozen i j x-x i=field x i/200 := by
  rw [frozen_eq_q]
  have h := q_formula i x hx
  unfold field J centered
  rw [radiusSq_eq x hx]
  linarith [show ((1/24-(sqsum x-1/3))*(x i-1/3)+(1/144)*(x (i+2)-1/3-(x (i+1)-1/3)))/200 =
    ((54*x i-18-144*x i*sqsum x+48*sqsum x+x (i+2)-x (i+1))/28800) by ring]

theorem J_skew (y : State→ℝ) :
    y 0*J y 0+y 1*J y 1+y 2*J y 2=0 := by
  change y 0*(y 2-y 1)+y 1*(y 0-y 2)+y 2*(y 1-y 0)=0
  ring

theorem J_square_tangent (y : State→ℝ) (hy : total y=0) (i : State) :
    J (J y) i=-3*y i := by
  rcases ((show ∀ i : State, i=0 ∨ i=1 ∨ i=2 by decide) i) with rfl|rfl|rfl
  · change (y 1-y 0)-(y 0-y 2) = _
    unfold total at hy; linarith
  · change (y 2-y 1)-(y 1-y 0) = _
    unfold total at hy; linarith
  · change (y 0-y 2)-(y 2-y 1) = _
    unfold total at hy; linarith

theorem centered_tangent (x : State→ℝ) (hx : total x=1) :
    total (centered x)=0 := by unfold total centered at *; linarith

theorem radial_field (x : State→ℝ) :
    centered x 0*field x 0+centered x 1*field x 1+centered x 2*field x 2 =
      (1/24-radiusSq x)*radiusSq x := by
  have h := J_skew (centered x)
  unfold field
  change _ = (1/24-radiusSq x)*sqsum (centered x)
  unfold sqsum
  linear_combination (1/144)*h

theorem actual_radial_mean_field (x : State→ℝ) (j : State) (hx : total x=1) :
    2*(centered x 0*(frozen 0 j x-x 0)+centered x 1*(frozen 1 j x-x 1)+
        centered x 2*(frozen 2 j x-x 2)) =
      (1/100)*(1/24-radiusSq x)*radiusSq x := by
  rw [actual_mean_field 0 j x hx, actual_mean_field 1 j x hx,actual_mean_field 2 j x hx]
  linear_combination (1/100)*radial_field x

theorem equilibrium_unique (x : State→ℝ) (hx : total x=1) (j : State) :
    (∀ i, frozen i j x=x i) ↔ (∀ i, x i=1/3) := by
  constructor
  · intro h
    have hf (i : State) : field x i=0 := by
      have he := actual_mean_field i j x hx
      rw [h i,sub_self] at he
      linarith
    have hr := radial_field x
    rw [hf 0,hf 1,hf 2] at hr
    simp at hr
    have hR : radiusSq x=0 := by
      rcases hr with ha|ha
      · have hj (i : State) : J (centered x) i=0 := by
          have hfi := hf i
          unfold field at hfi
          have ha' : 1/24-radiusSq x=0 := by simpa using ha
          rw [ha',zero_mul,zero_add] at hfi
          linarith
        have y0 (i : State) : centered x i=0 := by
          have hsq := J_square_tangent (centered x) (centered_tangent x hx) i
          change J (centered x) (i+2)-J (centered x) (i+1) = -3*centered x i at hsq
          rw [hj,hj] at hsq
          linarith
        unfold radiusSq sqsum
        rw [y0,y0,y0]; ring
      · exact ha
    have h0 : centered x 0=0 := by
      unfold radiusSq sqsum at hR
      nlinarith [sq_nonneg (centered x 1),sq_nonneg (centered x 2)]
    have h1 : centered x 1=0 := by
      unfold radiusSq sqsum at hR
      nlinarith [sq_nonneg (centered x 0),sq_nonneg (centered x 2)]
    have h2 : centered x 2=0 := by
      unfold radiusSq sqsum at hR
      nlinarith [sq_nonneg (centered x 0),sq_nonneg (centered x 1)]
    intro i
    rcases ((show ∀ i : State, i=0 ∨ i=1 ∨ i=2 by decide) i) with rfl|rfl|rfl <;> simp [centered] at h0 h1 h2 <;> linarith
  · intro h i
    have hcenter (i : State) : centered x i=0 := by simp [centered,h i]
    have hF : field x i=0 := by simp [field,J,hcenter]
    have he := actual_mean_field i j x hx
    rw [hF,zero_div] at he
    linarith

theorem frozen_normalized (x : State→ℝ) (hx : total x=1) (j : State) :
    ∑ i : State, frozen i j x=1 := by
  rw [Fin.sum_univ_three]
  have h0:=actual_mean_field 0 j x hx
  have h1:=actual_mean_field 1 j x hx
  have h2:=actual_mean_field 2 j x hx
  change x 0+x 1+x 2=1 at hx
  have ht : centered x 0+centered x 1+centered x 2=0 := centered_tangent x (by exact hx)
  have hsum : field x 0+field x 1+field x 2=0 := by
    unfold field
    change (1/24-radiusSq x)*centered x 0+1/144*(centered x 2-centered x 1)+
      ((1/24-radiusSq x)*centered x 1+1/144*(centered x 0-centered x 2))+
      ((1/24-radiusSq x)*centered x 2+1/144*(centered x 1-centered x 0))=0
    linear_combination (1/24-radiusSq x)*ht
  linarith

theorem frozen_strict (x : State→ℝ) (hx : total x=1) (hn : ∀ i,0≤x i)
    (i j : State) : (1:ℝ)/28800≤frozen i j x := by
  have hp (w : Memory) : (1:ℝ)/28800≤(transition i j w:ℝ) := by
    have h := (Rat.cast_le (K := ℝ)).mpr (transition_strict i j w)
    simpa only [Rat.cast_div,Rat.cast_one,Rat.cast_ofNat] using h
  have hh : (∑ a : State, ∑ b : State, ∑ c : State, ∑ d : State, ∑ e : State,
    ((1:ℝ)/28800)*x a*x b*x c*x d*x e)≤frozen i j x := by
    unfold frozen
    apply Finset.sum_le_sum
    intro a _
    apply Finset.sum_le_sum
    intro b _
    apply Finset.sum_le_sum
    intro c _
    apply Finset.sum_le_sum
    intro d _
    apply Finset.sum_le_sum
    intro e _
    exact mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_right
      (mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_right
        (mul_le_mul_of_nonneg_right (hp (a,b,c,d,e)) (hn a)) (hn b)) (hn c)) (hn d)) (hn e)
  have hsum : (∑ a : State, ∑ b : State, ∑ c : State, ∑ d : State, ∑ e : State,
    ((1:ℝ)/28800)*x a*x b*x c*x d*x e)=(1:ℝ)/28800 := by
    simp only [← Finset.sum_mul,← Finset.mul_sum,Fin.sum_univ_three]
    have hs : (x 0+x 1+x 2)^5=1 := by change x 0+x 1+x 2=1 at hx; rw [hx]; norm_num
    linear_combination hs/28800
  rw [hsum] at hh
  exact hh


theorem frozen_stationary_unique (x y : State→ℝ) (hy : total y=1) :
    (∀ i, (∑ j : State, frozen i j x*y j)=y i) ↔ ∀ i, y i=q i x := by
  have hsum : (∑ j : State, y j)=1 := by simpa [Fin.sum_univ_three,total] using hy
  have h (i : State) : (∑ j : State, frozen i j x*y j)=q i x := by
    simp only [frozen_eq_q,←Finset.mul_sum,hsum,mul_one]
  constructor
  · intro he i
    exact (he i).symm.trans (h i)
  · intro he i
    exact (h i).trans (he i).symm

theorem actual_Z_eigenvector_unique (x : State→ℝ) (hx : total x=1) :
    (∀ i, (∑ j : State, frozen i j x*x j)=x i) ↔ ∀ i, x i=1/3 := by
  rw [frozen_stationary_unique x x hx,←equilibrium_unique x hx 0]
  simp only [frozen_eq_q]
  exact ⟨fun h i=>(h i).symm,fun h i=>(h i).symm⟩

end
end SpaceyCircle
#print axioms SpaceyCircle.count_nonneg
#print axioms SpaceyCircle.count_le_five
#print axioms SpaceyCircle.count_total
#print axioms SpaceyCircle.B_lower_finite
#print axioms SpaceyCircle.B_lower
#print axioms SpaceyCircle.numerator_lower
#print axioms SpaceyCircle.numerator_sum
#print axioms SpaceyCircle.exact_minimum
#print axioms SpaceyCircle.transition_strict
#print axioms SpaceyCircle.transition_normalized
#print axioms SpaceyCircle.frozenNum_tail
#print axioms SpaceyCircle.tail_0000
#print axioms SpaceyCircle.tail_0001
#print axioms SpaceyCircle.tail_0002
#print axioms SpaceyCircle.tail_0010
#print axioms SpaceyCircle.tail_0011
#print axioms SpaceyCircle.tail_0012
#print axioms SpaceyCircle.tail_0020
#print axioms SpaceyCircle.tail_0021
#print axioms SpaceyCircle.tail_0022
#print axioms SpaceyCircle.tail_0100
#print axioms SpaceyCircle.tail_0101
#print axioms SpaceyCircle.tail_0102
#print axioms SpaceyCircle.tail_0110
#print axioms SpaceyCircle.tail_0111
#print axioms SpaceyCircle.tail_0112
#print axioms SpaceyCircle.tail_0120
#print axioms SpaceyCircle.tail_0121
#print axioms SpaceyCircle.tail_0122
#print axioms SpaceyCircle.tail_0200
#print axioms SpaceyCircle.tail_0201
#print axioms SpaceyCircle.tail_0202
#print axioms SpaceyCircle.tail_0210
#print axioms SpaceyCircle.tail_0211
#print axioms SpaceyCircle.tail_0212
#print axioms SpaceyCircle.tail_0220
#print axioms SpaceyCircle.tail_0221
#print axioms SpaceyCircle.tail_0222
#print axioms SpaceyCircle.tail_1000
#print axioms SpaceyCircle.tail_1001
#print axioms SpaceyCircle.tail_1002
#print axioms SpaceyCircle.tail_1010
#print axioms SpaceyCircle.tail_1011
#print axioms SpaceyCircle.tail_1012
#print axioms SpaceyCircle.tail_1020
#print axioms SpaceyCircle.tail_1021
#print axioms SpaceyCircle.tail_1022
#print axioms SpaceyCircle.tail_1100
#print axioms SpaceyCircle.tail_1101
#print axioms SpaceyCircle.tail_1102
#print axioms SpaceyCircle.tail_1110
#print axioms SpaceyCircle.tail_1111
#print axioms SpaceyCircle.tail_1112
#print axioms SpaceyCircle.tail_1120
#print axioms SpaceyCircle.tail_1121
#print axioms SpaceyCircle.tail_1122
#print axioms SpaceyCircle.tail_1200
#print axioms SpaceyCircle.tail_1201
#print axioms SpaceyCircle.tail_1202
#print axioms SpaceyCircle.tail_1210
#print axioms SpaceyCircle.tail_1211
#print axioms SpaceyCircle.tail_1212
#print axioms SpaceyCircle.tail_1220
#print axioms SpaceyCircle.tail_1221
#print axioms SpaceyCircle.tail_1222
#print axioms SpaceyCircle.tail_2000
#print axioms SpaceyCircle.tail_2001
#print axioms SpaceyCircle.tail_2002
#print axioms SpaceyCircle.tail_2010
#print axioms SpaceyCircle.tail_2011
#print axioms SpaceyCircle.tail_2012
#print axioms SpaceyCircle.tail_2020
#print axioms SpaceyCircle.tail_2021
#print axioms SpaceyCircle.tail_2022
#print axioms SpaceyCircle.tail_2100
#print axioms SpaceyCircle.tail_2101
#print axioms SpaceyCircle.tail_2102
#print axioms SpaceyCircle.tail_2110
#print axioms SpaceyCircle.tail_2111
#print axioms SpaceyCircle.tail_2112
#print axioms SpaceyCircle.tail_2120
#print axioms SpaceyCircle.tail_2121
#print axioms SpaceyCircle.tail_2122
#print axioms SpaceyCircle.tail_2200
#print axioms SpaceyCircle.tail_2201
#print axioms SpaceyCircle.tail_2202
#print axioms SpaceyCircle.tail_2210
#print axioms SpaceyCircle.tail_2211
#print axioms SpaceyCircle.tail_2212
#print axioms SpaceyCircle.tail_2220
#print axioms SpaceyCircle.tail_2221
#print axioms SpaceyCircle.tail_2222
#print axioms SpaceyCircle.frozen_homogeneous
#print axioms SpaceyCircle.q_formula
#print axioms SpaceyCircle.frozen_eq_q
#print axioms SpaceyCircle.radiusSq_eq
#print axioms SpaceyCircle.actual_mean_field
#print axioms SpaceyCircle.J_skew
#print axioms SpaceyCircle.J_square_tangent
#print axioms SpaceyCircle.centered_tangent
#print axioms SpaceyCircle.radial_field
#print axioms SpaceyCircle.actual_radial_mean_field
#print axioms SpaceyCircle.equilibrium_unique
#print axioms SpaceyCircle.frozen_normalized
#print axioms SpaceyCircle.frozen_strict
#print axioms SpaceyCircle.frozen_stationary_unique
#print axioms SpaceyCircle.actual_Z_eigenvector_unique
