import Mathlib.Algebra.Order.Ring.Abs
import Mathlib.Data.Real.Basic
import Mathlib.Tactic

namespace LatticeReducedComplete
namespace Octa

def Bx (a b c : ℤ) := 2*a-b-3*c
def By (a b c : ℤ) := 3*a-2*b+c
def Bz (a b c : ℤ) := a+3*b-2*c

def Dx (a b c : ℤ) := a+7*b+11*c
def Dy (a b c : ℤ) := -11*a-b-7*c
def Dz (a b c : ℤ) := -7*a-11*b-c

def primal (a b c : ℤ) : ℤ := |Bx a b c|+|By a b c|+|Bz a b c|

def dual (a b c : ℤ) : ℤ := max |Dx a b c| (max |Dy a b c| |Dz a b c|)

theorem B_inverse (a b c : ℤ) :
    38*a = -Bx a b c+11*By a b c+7*Bz a b c ∧
    38*b = -7*Bx a b c+By a b c+11*Bz a b c ∧
    38*c = -11*Bx a b c+7*By a b c+Bz a b c := by
  unfold Bx By Bz
  constructor
  · ring
  constructor <;> ring

theorem D_inverse (a b c : ℤ) :
    38*a = -2*Dx a b c-3*Dy a b c-Dz a b c ∧
    38*b = Dx a b c+2*Dy a b c-3*Dz a b c ∧
    38*c = 3*Dx a b c-Dy a b c+2*Dz a b c := by
  unfold Dx Dy Dz
  constructor
  · ring
  constructor <;> ring

theorem B_small_coeff (a b c : ℤ) (h : primal a b c≤6) :
    -1≤a ∧ a≤1 ∧ -1≤b ∧ b≤1 ∧ -1≤c ∧ c≤1 := by
  obtain ⟨ha,hb,hc⟩ := B_inverse a b c
  have h1 := le_abs_self (Bx a b c)
  have h2 := neg_le_abs (Bx a b c)
  have h3 := le_abs_self (By a b c)
  have h4 := neg_le_abs (By a b c)
  have h5 := le_abs_self (Bz a b c)
  have h6 := neg_le_abs (Bz a b c)
  have h7 := abs_nonneg (Bx a b c)
  have h8 := abs_nonneg (By a b c)
  have h9 := abs_nonneg (Bz a b c)
  unfold primal at h
  omega

theorem D_small_coeff (a b c : ℤ) (h : dual a b c≤10) :
    -1≤a ∧ a≤1 ∧ -1≤b ∧ b≤1 ∧ -1≤c ∧ c≤1 := by
  obtain ⟨ha,hb,hc⟩ := D_inverse a b c
  have h1 := le_abs_self (Dx a b c)
  have h2 := neg_le_abs (Dx a b c)
  have h3 := le_abs_self (Dy a b c)
  have h4 := neg_le_abs (Dy a b c)
  have h5 := le_abs_self (Dz a b c)
  have h6 := neg_le_abs (Dz a b c)
  unfold dual at h
  have hx : |Dx a b c|≤10 := (le_max_left _ _).trans h
  have hy : |Dy a b c|≤10 := (le_max_left _ _).trans ((le_max_right _ _).trans h)
  have hz : |Dz a b c|≤10 := (le_max_right _ _).trans ((le_max_right _ _).trans h)
  omega

theorem primal_lower (a b c : ℤ) (hne : a≠0 ∨ b≠0 ∨ c≠0) :
    6≤primal a b c := by
  by_contra! h
  obtain ⟨ha,ha',hb,hb',hc,hc'⟩ := B_small_coeff a b c (by omega)
  interval_cases a <;> interval_cases b <;> interval_cases c <;>
    norm_num [primal,Bx,By,Bz] at *

theorem dual_lower (a b c : ℤ) (hne : a≠0 ∨ b≠0 ∨ c≠0) :
    10≤dual a b c := by
  by_contra! h
  obtain ⟨ha,ha',hb,hb',hc,hc'⟩ := D_small_coeff a b c (by omega)
  interval_cases a <;> interval_cases b <;> interval_cases c <;>
    norm_num [dual,Dx,Dy,Dz] at *

theorem primal_minimum : (∃ a b c : ℤ, (a≠0∨b≠0∨c≠0) ∧ primal a b c=6) ∧
    ∀ a b c : ℤ, a≠0∨b≠0∨c≠0 → 6≤primal a b c := by
  refine ⟨⟨1,0,0,by norm_num,by norm_num [primal,Bx,By,Bz]⟩,primal_lower⟩

theorem dual_minimum : (∃ a b c : ℤ, (a≠0∨b≠0∨c≠0) ∧ dual a b c=10) ∧
    ∀ a b c : ℤ, a≠0∨b≠0∨c≠0 → 10≤dual a b c := by
  refine ⟨⟨1,-1,0,by norm_num,by norm_num [dual,Dx,Dy,Dz]⟩,dual_lower⟩

def sign (s : Bool) (x : ℤ) : Prop := if s then 0<x else x<0

theorem all_orthants (sx sy sz : Bool) :
    ∃ a b c : ℤ, primal a b c=6 ∧ sign sx (Bx a b c) ∧
      sign sy (By a b c) ∧ sign sz (Bz a b c) := by
  cases sx <;> cases sy <;> cases sz
  · exact ⟨-1,0,0,by norm_num [primal,Bx,By,Bz,sign]⟩
  · exact ⟨0,1,0,by norm_num [primal,Bx,By,Bz,sign]⟩
  · exact ⟨0,0,1,by norm_num [primal,Bx,By,Bz,sign]⟩
  · exact ⟨1,1,1,by norm_num [primal,Bx,By,Bz,sign]⟩
  · exact ⟨-1,-1,-1,by norm_num [primal,Bx,By,Bz,sign]⟩
  · exact ⟨0,0,-1,by norm_num [primal,Bx,By,Bz,sign]⟩
  · exact ⟨0,-1,0,by norm_num [primal,Bx,By,Bz,sign]⟩
  · exact ⟨1,0,0,by norm_num [primal,Bx,By,Bz,sign]⟩

theorem dual_x_witness (s : Bool) :
    ∃ a b c : ℤ, dual a b c=10 ∧ sign s (Dx a b c) ∧
      |Dy a b c| < |Dx a b c| ∧ |Dz a b c| < |Dx a b c| := by
  cases s
  · exact ⟨1,0,-1,by norm_num [dual,Dx,Dy,Dz,sign]⟩
  · exact ⟨-1,0,1,by norm_num [dual,Dx,Dy,Dz,sign]⟩

theorem dual_y_witness (s : Bool) :
    ∃ a b c : ℤ, dual a b c=10 ∧ sign s (Dy a b c) ∧
      |Dx a b c| < |Dy a b c| ∧ |Dz a b c| < |Dy a b c| := by
  cases s
  · exact ⟨1,-1,0,by norm_num [dual,Dx,Dy,Dz,sign]⟩
  · exact ⟨-1,1,0,by norm_num [dual,Dx,Dy,Dz,sign]⟩

theorem dual_z_witness (s : Bool) :
    ∃ a b c : ℤ, dual a b c=10 ∧ sign s (Dz a b c) ∧
      |Dx a b c| < |Dz a b c| ∧ |Dy a b c| < |Dz a b c| := by
  cases s
  · exact ⟨0,1,-1,by norm_num [dual,Dx,Dy,Dz,sign]⟩
  · exact ⟨0,-1,1,by norm_num [dual,Dx,Dy,Dz,sign]⟩


theorem dual_dot (a b c x y z : ℤ) :
    Bx a b c*Dx x y z + By a b c*Dy x y z + Bz a b c*Dz x y z =
      -38*(a*x+b*y+c*z) := by
  unfold Bx By Bz Dx Dy Dz
  ring

theorem crosspolytope_support_unique (a b c x y z : ℝ) (ha : 0<a)
    (hb : |b|<a) (hc : |c|<a) (hp : |x|+|y|+|z|≤1) :
    a*x+b*y+c*z≤a ∧
    (a*x+b*y+c*z=a ↔ x=1 ∧ y=0 ∧ z=0) := by
  have hax : a*x≤a*|x| := mul_le_mul_of_nonneg_left (le_abs_self _) ha.le
  have hby : b*y≤ |b| * |y| := by
    rw [← abs_mul]
    exact le_abs_self _
  have hcz : c*z≤ |c| * |z| := by
    rw [← abs_mul]
    exact le_abs_self _
  have hby' : |b| * |y|≤a*|y| := mul_le_mul_of_nonneg_right hb.le (abs_nonneg _)
  have hcz' : |c| * |z|≤a*|z| := mul_le_mul_of_nonneg_right hc.le (abs_nonneg _)
  have hsum := mul_le_mul_of_nonneg_left hp ha.le
  constructor
  · nlinarith
  constructor
  · intro he
    have hy : y=0 := by
      by_contra hn
      have hpos : 0 < |y| := abs_pos.mpr hn
      have := mul_lt_mul_of_pos_right hb hpos
      nlinarith
    have hz : z=0 := by
      by_contra hn
      have hpos : 0 < |z| := abs_pos.mpr hn
      have := mul_lt_mul_of_pos_right hc hpos
      nlinarith
    subst y z
    simp at he
    exact ⟨(mul_eq_left₀ ha.ne').mp he, rfl, rfl⟩
  · rintro ⟨rfl,rfl,rfl⟩
    ring


def Dual3 (x y z : ℝ) : Prop :=
  ∀ a b c : ℤ, ∃ n:ℤ,
    (Bx a b c:ℝ)*x+(By a b c:ℝ)*y+(Bz a b c:ℝ)*z=n

theorem dual3_iff (x y z : ℝ) :
    Dual3 x y z ↔ ∃ a b c : ℤ,
      x=-(Dx a b c:ℝ)/38 ∧ y=-(Dy a b c:ℝ)/38 ∧ z=-(Dz a b c:ℝ)/38 := by
  constructor
  · intro h
    obtain ⟨a,ha⟩ := h 1 0 0
    obtain ⟨b,hb⟩ := h 0 1 0
    obtain ⟨c,hc⟩ := h 0 0 1
    norm_num [Bx,By,Bz] at ha hb hc
    refine ⟨a,b,c,?_⟩
    unfold Dx Dy Dz
    push_cast
    exact ⟨by linarith,by linarith,by linarith⟩
  · rintro ⟨a,b,c,rfl,rfl,rfl⟩ A B C
    refine ⟨A*a+B*b+C*c,?_⟩
    have h : (Bx A B C:ℝ)*(Dx a b c:ℝ) +
        (By A B C:ℝ)*(Dy a b c:ℝ) +
        (Bz A B C:ℝ)*(Dz a b c:ℝ) = -38*((A*a+B*b+C*c:ℤ):ℝ) := by
      exact_mod_cast dual_dot A B C a b c
    linarith [show (Bx A B C:ℝ)*(-(Dx a b c:ℝ)/38) +
      (By A B C:ℝ)*(-(Dy a b c:ℝ)/38) +
      (Bz A B C:ℝ)*(-(Dz a b c:ℝ)/38) =
        -((Bx A B C:ℝ)*(Dx a b c:ℝ)+(By A B C:ℝ)*(Dy a b c:ℝ)+
          (Bz A B C:ℝ)*(Dz a b c:ℝ))/38 by ring]

theorem dual3_real_lower (x y z : ℝ) (h : Dual3 x y z)
    (hn : x≠0∨y≠0∨z≠0) : 10/38≤max |x| (max |y| |z|) := by
  obtain ⟨a,b,c,rfl,rfl,rfl⟩ := (dual3_iff _ _ _).mp h
  have hn' : a≠0∨b≠0∨c≠0 := by
    by_contra! hc'
    obtain ⟨rfl,rfl,rfl⟩ := hc'
    norm_num [Dx,Dy,Dz] at hn
  have he := dual_lower a b c hn'
  have heR : (10:ℝ)≤(dual a b c:ℝ) := by exact_mod_cast he
  unfold dual at heR
  push_cast at heR
  simp only [abs_div, abs_neg, abs_of_nonneg (by norm_num : (0:ℝ)≤38)]
  rcases le_max_iff.mp heR with h1|h23
  · exact le_max_iff.mpr (Or.inl (by linarith))
  · rcases le_max_iff.mp h23 with h2|h3
    · exact le_max_iff.mpr (Or.inr (le_max_iff.mpr (Or.inl (by linarith))))
    · exact le_max_iff.mpr (Or.inr (le_max_iff.mpr (Or.inr (by linarith))))

end Octa


namespace DFour
open scoped BigOperators
abbrev I := Fin 4

def D4 (x : I→ℤ) : Prop := Even (∑ i, x i)

def gaugeLE (x : I→ℤ) (r : ℤ) : Prop :=
  ∀ i j : I, i≠j→|x i|+|x j|≤r

theorem primal_lower (x : I→ℤ) (hx : D4 x) (hne : ∃ i, x i≠0) :
    ∃ i j : I, i≠j ∧ 2≤ |x i|+|x j| := by
  obtain ⟨i,hi⟩ := hne
  by_cases h : ∃ j : I, j≠i ∧ x j≠0
  · obtain ⟨j,hji,hj⟩ := h
    have h1 : 0 < |x i| := abs_pos.mpr hi
    have h2 : 0 < |x j| := abs_pos.mpr hj
    exact ⟨i,j,hji.symm,by omega⟩
  · push Not at h
    have hs : ∑ k, x k=x i := by
      apply Finset.sum_eq_single i
      · intro j hj hji
        exact h j hji
      · simp
    unfold D4 at hx
    rw [hs] at hx
    obtain ⟨m,hm⟩ := hx
    have h2 : 2≤ |x i| := by
      have hp := le_abs_self (x i)
      have hn := neg_le_abs (x i)
      omega
    let j : I := i+1
    have hji : j≠i := by
      dsimp [j]
      fin_cases i <;> decide
    exact ⟨i,j,hji.symm,by have := abs_nonneg (x j); omega⟩

def signedPair (i j : I) (a b : ℤ) : I→ℤ :=
  fun k=>if k=i then a else if k=j then b else 0


def single (i : I) (a : ℤ) : I→ℤ := fun k=>if k=i then a else 0

theorem signedPair_eq_add (i j : I) (hij : i≠j) (a b : ℤ) (k : I) :
    signedPair i j a b k=single i a k+single j b k := by
  by_cases hi : k=i
  · subst k; simp [signedPair,single,hij]
  · simp [signedPair,single,hi]

theorem single_sum (i : I) (a : ℤ) : ∑ k, single i a k=a := by
  simp [single]

theorem signedPair_sum (i j : I) (hij : i≠j) (a b : ℤ) :
    ∑ k, signedPair i j a b k=a+b := by
  simp_rw [signedPair_eq_add i j hij]
  rw [Finset.sum_add_distrib,single_sum,single_sum]

theorem signedPair_d4 (i j : I) (hij : i≠j) (a b : ℤ)
    (ha : |a|=1) (hb : |b|=1) :
    D4 (signedPair i j a b) := by
  unfold D4
  rw [signedPair_sum i j hij]
  have ha' : a=1∨a=-1 := by
    by_cases hh : 0≤a
    · rw [abs_of_nonneg hh] at ha; omega
    · rw [abs_of_neg (by omega)] at ha; omega
  have hb' : b=1∨b=-1 := by
    by_cases hh : 0≤b
    · rw [abs_of_nonneg hh] at hb; omega
    · rw [abs_of_neg (by omega)] at hb; omega
  rcases ha' with ha'|ha' <;> rcases hb' with hb'|hb' <;> subst a <;> subst b <;> decide

theorem signedPair_gauge (i j : I) (a b : ℤ) (ha : |a|=1) (hb : |b|=1) :
    gaugeLE (signedPair i j a b) 2 := by
  have h : ∀ k:I, |signedPair i j a b k|≤1 := by
    intro k
    unfold signedPair
    split_ifs <;> simp [ha,hb]
  intro k l hkl
  have := h k
  have := h l
  omega

def IntDot (x : I→ℤ) (y : I→ℝ) : ℝ := ∑ i, (x i : ℝ)*y i

def Dual (y : I→ℝ) : Prop :=
    ∀ x : I→ℤ, D4 x → ∃ n:ℤ, IntDot x y=n

theorem IntDot_single (i : I) (a : ℤ) (y : I→ℝ) :
    IntDot (single i a) y=(a : ℝ)*y i := by
  unfold IntDot single
  simp [ite_mul,apply_ite Int.cast]

theorem IntDot_pair (i j : I) (hij : i≠j) (a b : ℤ) (y : I→ℝ) :
    IntDot (signedPair i j a b) y = (a : ℝ)*y i+(b : ℝ)*y j := by
  unfold IntDot
  simp_rw [signedPair_eq_add i j hij,Int.cast_add,add_mul]
  rw [Finset.sum_add_distrib]
  exact congrArg₂ (·+·) (IntDot_single i a y) (IntDot_single j b y)

theorem dual_twice_integral (y : I→ℝ) (hy : Dual y) :
    ∀ i : I, ∃ z:ℤ, 2*y i=z := by
  intro i
  have he : D4 (single i 2) := by unfold D4; rw [single_sum]; decide
  obtain ⟨z,hz⟩ := hy (single i 2) he
  rw [IntDot_single] at hz
  exact ⟨z,by exact_mod_cast hz⟩

theorem dual_difference_integral (y : I→ℝ) (hy : Dual y) :
    ∀ i j : I, ∃ z:ℤ, y i-y j=z := by
  intro i j
  by_cases hij : i=j
  · subst j; exact ⟨0,by simp⟩
  · have he := signedPair_d4 i j hij 1 (-1) (by norm_num) (by norm_num)
    obtain ⟨z,hz⟩ := hy (signedPair i j 1 (-1)) he
    rw [IntDot_pair i j hij] at hz
    exact ⟨z,by push_cast at hz; linarith⟩

def SameParity (z : I→ℤ) : Prop := ∀ i j, z i % 2=z j % 2

theorem dual_iff_doubled_parity (y : I→ℝ) :
    Dual y ↔ ∃ z : I→ℤ, SameParity z ∧ ∀ i, 2*y i=(z i:ℝ) := by
  constructor
  · intro hy
    choose z hz using dual_twice_integral y hy
    refine ⟨z,?_,hz⟩
    intro i j
    obtain ⟨m,hm⟩ := dual_difference_integral y hy i j
    have he : (z i:ℝ)-(z j:ℝ)=2*(m:ℝ) := by linarith [hz i,hz j]
    have he' : z i-z j=2*m := by exact_mod_cast he
    omega
  · rintro ⟨z,hz,hzy⟩ x hx
    let r : ℤ := z 0 % 2
    let w : I→ℤ := fun i => z i / 2
    have hrepr : ∀ i, z i=2*w i+r := by
      intro i
      have he := hz i 0
      dsimp [w,r]
      omega
    obtain ⟨m,hm⟩ := hx
    refine ⟨(∑ i, x i*w i)+r*m,?_⟩
    unfold IntDot
    have hsum : (∑ i, (x i:ℝ)) = 2*(m:ℝ) := by
      exact_mod_cast (show (∑ i,x i)=2*m by omega)
    have he : ∀ i : I, y i=(w i:ℝ)+(r:ℝ)/2 := by
      intro i
      have hh : (z i:ℝ)=2*(w i:ℝ)+(r:ℝ) := by exact_mod_cast hrepr i
      linarith [hzy i]
    simp_rw [he,mul_add]
    rw [Finset.sum_add_distrib,← Finset.sum_mul,hsum]
    push_cast
    ring


def Cell (x : I→ℝ) : Prop :=
  ∀ i j : I, i≠j → |x i|+|x j|≤1

def coord (i : I) (s : ℝ) : I→ℝ := fun k=>if k=i then s else 0

noncomputable def halfVert (s : I→ℝ) : I→ℝ := fun k=>s k/2

def dot (x y : I→ℝ) : ℝ := ∑ k,x k*y k

theorem coordinate_cell (i : I) (s : ℝ) (hs : |s|=1) : Cell (coord i s) := by
  intro j k hjk
  unfold coord
  split_ifs <;> simp_all

theorem half_cell (s : I→ℝ) (hs : ∀ i, |s i|=1) : Cell (halfVert s) := by
  intro i j hij
  simp [halfVert,abs_div,hs]
  norm_num

theorem dot_coordinate (i : I) (s : ℝ) (x : I→ℝ) :
    dot (coord i s) x=s*x i := by
  simp [dot,coord,ite_mul]

theorem dot_half (s x : I→ℝ) :
    dot (halfVert s) x=(∑ i,s i*x i)/2 := by
  unfold dot halfVert
  simp_rw [div_mul_eq_mul_div]
  rw [Finset.sum_div]

theorem cell_coord_bound (x : I→ℝ) (hx : Cell x) (i : I) : |x i|≤1 := by
  let j : I := i+1
  have hij : i≠j := by dsimp [j]; fin_cases i <;> decide
  linarith [hx i j hij,abs_nonneg (x j)]

theorem coord_support_unique (i : I) (s : ℝ) (hs : |s|=1)
    (x : I→ℝ) (hx : Cell x) :
    dot (coord i s) x≤1 ∧ (dot (coord i s) x=1 ↔ x=coord i s) := by
  rw [dot_coordinate]
  have hp : s*x i≤ |x i| := by
    calc
      _ ≤ |s*x i| := le_abs_self _
      _ = _ := by rw [abs_mul,hs,one_mul]
  have hb := cell_coord_bound x hx i
  refine ⟨hp.trans hb,?_⟩
  constructor
  · intro he
    have hxi : x i=s := by
      by_cases hn : 0≤s
      · rw [abs_of_nonneg hn] at hs
        rw [hs] at he
        linarith
      · rw [abs_of_neg (by linarith)] at hs
        have hsm : s=-1 := by linarith
        rw [hsm] at he
        linarith
    have ha : |x i|=1 := by rw [hxi,hs]
    ext j
    by_cases hj : j=i
    · subst j; simp [coord,hxi]
    · have hj' := hx i j (Ne.symm hj)
      rw [ha] at hj'
      have hzero : x j=0 := abs_eq_zero.mp (by linarith [abs_nonneg (x j)])
      simp [coord,hj,hzero]
  · intro he
    subst x
    have hss : s*s=1 := by
      rw [← abs_mul_abs_self s,hs]
      norm_num
    simpa [coord] using hss

theorem signed_mul_le_abs (s x : ℝ) (hs : |s|=1) :
    s*x≤ |x| := by
  calc
    _ ≤ |s*x| := le_abs_self _
    _ = _ := by rw [abs_mul,hs,one_mul]

theorem half_support_unique (s : I→ℝ) (hs : ∀ i, |s i|=1)
    (x : I→ℝ) (hx : Cell x) :
    dot (halfVert s) x≤1 ∧ (dot (halfVert s) x=1 ↔ x=halfVert s) := by
  rw [dot_half,Fin.sum_univ_four]
  let u : I→ℝ := fun i=>s i*x i
  have hp : ∀ i j : I, i≠j→u i+u j≤1 := by
    intro i j hij
    exact (add_le_add (signed_mul_le_abs _ _ (hs i))
      (signed_mul_le_abs _ _ (hs j))).trans (hx i j hij)
  have h01 := hp 0 1 (by decide)
  have h02 := hp 0 2 (by decide)
  have h03 := hp 0 3 (by decide)
  have h12 := hp 1 2 (by decide)
  have h13 := hp 1 3 (by decide)
  have h23 := hp 2 3 (by decide)
  change (u 0+u 1+u 2+u 3)/2≤1 ∧ ((u 0+u 1+u 2+u 3)/2=1 ↔ x=halfVert s)
  refine ⟨by linarith,?_⟩
  constructor
  · intro he
    have hu : ∀ i:I,u i=1/2 := by
      intro i
      fin_cases i
      · change u 0=1/2; linarith
      · change u 1=1/2; linarith
      · change u 2=1/2; linarith
      · change u 3=1/2; linarith
    ext i
    have hui := hu i
    dsimp [u] at hui
    unfold halfVert
    by_cases hn : 0≤s i
    · have he := hs i
      rw [abs_of_nonneg hn] at he
      rw [he] at hui ⊢
      linarith
    · have he := hs i
      rw [abs_of_neg (by linarith)] at he
      have hm : s i=-1 := by linarith
      rw [hm] at hui ⊢
      linarith
  · intro he
    subst x
    have hu : ∀ i:I,u i=1/2 := by
      intro i
      have hss : s i*s i=1 := by
        rw [← abs_mul_abs_self (s i),hs i]
        norm_num
      dsimp [u,halfVert]
      linarith [show s i*(s i/2)=(s i*s i)/2 by ring]
    rw [hu 0,hu 1,hu 2,hu 3]
    norm_num


theorem coordinate_dual (i : I) (s : ℝ) (hs : |s|=1) : Dual (coord i s) := by
  by_cases hn : 0≤s
  · rw [abs_of_nonneg hn] at hs
    subst s
    apply (dual_iff_doubled_parity _).mpr
    refine ⟨single i 2,?_,?_⟩
    · intro j k
      simp [single]
      split_ifs <;> norm_num
    · intro j
      simp [single,coord]
  · rw [abs_of_neg (by linarith)] at hs
    have he : s=-1 := by linarith
    subst s
    apply (dual_iff_doubled_parity _).mpr
    refine ⟨single i (-2),?_,?_⟩
    · intro j k
      simp [single]
      split_ifs <;> norm_num
    · intro j
      simp [single,coord]

theorem half_dual (s : I→ℝ) (hs : ∀ i, |s i|=1) : Dual (halfVert s) := by
  classical
  let z : I→ℤ := fun i=>if 0≤s i then 1 else -1
  have he : ∀ i:I, (z i:ℝ)=s i := by
    intro i
    have hh := hs i
    by_cases h : 0≤s i
    · rw [abs_of_nonneg h] at hh
      simp [z,hh]
    · rw [abs_of_neg (by linarith)] at hh
      have hh' : s i=-1 := by linarith
      simp [z,hh']
  refine (dual_iff_doubled_parity _).mpr ⟨z,?_,?_⟩
  · intro i j
    dsimp [z]
    split_ifs <;> norm_num
  · intro i
    rw [he]
    simp [halfVert]
    ring

theorem dual_support_lower (y : I→ℝ) (hy : Dual y) (hne : ∃ i,y i≠0) :
    ∃ x:I→ℝ, Cell x ∧ 1≤dot y x := by
  classical
  obtain ⟨z,hpar,hzy⟩ := (dual_iff_doubled_parity _).mp hy
  obtain ⟨i,hi⟩ := hne
  have hiz : z i≠0 := by
    intro he
    have hh:=hzy i
    rw [he] at hh
    push_cast at hh
    exact hi (by linarith)
  by_cases he : z 0 % 2=0
  · have hzi : z i % 2=0 := (hpar i 0).trans he
    have hz2 : 2≤ |z i| := by
      have h1 := le_abs_self (z i)
      have h2 := neg_le_abs (z i)
      omega
    have hy1 : 1≤ |y i| := by
      have hh : ((|z i|:ℤ):ℝ)=2*|y i| := by
        rw [Int.cast_abs,← hzy i,abs_mul,abs_of_nonneg (by norm_num : (0:ℝ)≤2)]
      have hzR : (2:ℝ)≤((|z i|:ℤ):ℝ) := by exact_mod_cast hz2
      linarith
    let s : ℝ := if 0≤y i then 1 else -1
    have hs : |s|=1 := by dsimp [s]; split_ifs <;> norm_num
    refine ⟨coord i s,coordinate_cell i s hs,?_⟩
    have hdot : dot y (coord i s)=s*y i := by
      unfold dot coord
      simp [mul_ite,mul_comm]
    rw [hdot]
    have hs' : s*y i=|y i| := by
      dsimp [s]
      split_ifs with hp
      · simp [abs_of_nonneg hp]
      · simp [abs_of_neg (by linarith : y i<0)]
    rwa [hs']
  · have hz1 : ∀ j:I, 1≤ |z j| := by
      intro j
      have hp := hpar j 0
      have hn : z j≠0 := by
        intro h
        rw [h] at hp
        omega
      have hpos := abs_pos.mpr hn
      omega
    have hyh : ∀ j:I, 1/2≤ |y j| := by
      intro j
      have hh : ((|z j|:ℤ):ℝ)=2*|y j| := by
        rw [Int.cast_abs,← hzy j,abs_mul,abs_of_nonneg (by norm_num : (0:ℝ)≤2)]
      have hzR : (1:ℝ)≤((|z j|:ℤ):ℝ) := by exact_mod_cast hz1 j
      linarith
    let s : I→ℝ := fun i => if 0≤y i then 1 else -1
    have hs : ∀ i:I, |s i|=1 := by intro j; dsimp [s]; split_ifs <;> norm_num
    refine ⟨halfVert s,half_cell s hs,?_⟩
    have hsy : ∀ j:I, s j*y j=|y j| := by
      intro j
      dsimp [s]
      split_ifs with hp
      · simp [abs_of_nonneg hp]
      · simp [abs_of_neg (by linarith : y j<0)]
    have hcomm : dot y (halfVert s)=dot (halfVert s) y := by
      unfold dot
      apply Finset.sum_congr rfl
      intro j hj
      ring
    rw [hcomm,dot_half]
    simp_rw [hsy]
    rw [Fin.sum_univ_four]
    linarith [hyh 0,hyh 1,hyh 2,hyh 3]

theorem coordinate_shortest_exposes (i : I) (s : ℝ) (hs : |s|=1) :
    Dual (coord i s) ∧ Cell (coord i s) ∧
      ∀ x, Cell x→dot (coord i s) x≤1 ∧ (dot (coord i s) x=1 ↔ x=coord i s) :=
  ⟨coordinate_dual i s hs,coordinate_cell i s hs,coord_support_unique i s hs⟩

theorem half_shortest_exposes (s : I→ℝ) (hs : ∀ i, |s i|=1) :
    Dual (halfVert s) ∧ Cell (halfVert s) ∧
      ∀ x, Cell x→dot (halfVert s) x≤1 ∧ (dot (halfVert s) x=1 ↔ x=halfVert s) :=
  ⟨half_dual s hs,half_cell s hs,half_support_unique s hs⟩


theorem signedPair_abs (i j : I) (a b : ℤ) (ha : |a|=1) (hb : |b|=1) (k : I) :
    |signedPair i j a b k| = if k=i∨k=j then 1 else 0 := by
  unfold signedPair
  by_cases hi : k=i
  · simp [hi,ha]
  · by_cases hj : k=j
    · have hji : j≠i := fun h=>hi (hj.trans h)
      simp [hj,hji,hb]
    · simp [hi,hj]

noncomputable def facetPoint (i j : I) (a b : ℤ) : I→ℝ :=
  fun k=>(signedPair i j a b k : ℝ)/2

theorem facet_point_certificate (i j : I) (hij : i≠j) (a b : ℤ)
    (ha : |a|=1) (hb : |b|=1) :
    D4 (signedPair i j a b) ∧ gaugeLE (signedPair i j a b) 2 ∧
    Cell (facetPoint i j a b) ∧
    (a:ℝ)*facetPoint i j a b i+(b:ℝ)*facetPoint i j a b j=1 ∧
    ∀ k l : I, k≠l → ¬((k=i ∧ l=j)∨(k=j ∧ l=i)) →
      |facetPoint i j a b k|+|facetPoint i j a b l|<1 := by
  have habs : ∀ k : I, |facetPoint i j a b k| = if k=i∨k=j then 1/2 else 0 := by
    intro k
    unfold facetPoint
    rw [abs_div,abs_of_nonneg (by norm_num : (0:ℝ)≤2), ← Int.cast_abs,signedPair_abs i j a b ha hb]
    split_ifs <;> norm_num
  have hcell : Cell (facetPoint i j a b) := by
    intro k l hkl
    rw [habs,habs]
    split_ifs <;> norm_num
  have ha2 : (a:ℝ)*(a:ℝ)=1 := by
    have h : |(a:ℝ)|=1 := by exact_mod_cast ha
    rw [← abs_mul_abs_self (a:ℝ),h]
    norm_num
  have hb2 : (b:ℝ)*(b:ℝ)=1 := by
    have h : |(b:ℝ)|=1 := by exact_mod_cast hb
    rw [← abs_mul_abs_self (b:ℝ),h]
    norm_num
  refine ⟨signedPair_d4 i j hij a b ha hb,signedPair_gauge i j a b ha hb,hcell,?_,?_⟩
  · simp [facetPoint,signedPair,Ne.symm hij]
    linarith [show (a:ℝ)*((a:ℝ)/2)=((a:ℝ)*(a:ℝ))/2 by ring,
      show (b:ℝ)*((b:ℝ)/2)=((b:ℝ)*(b:ℝ))/2 by ring]
  · intro k l hkl hpair
    rw [habs,habs]
    split_ifs with hk hl
    · exfalso
      rcases hk with rfl|rfl <;> rcases hl with rfl|rfl <;> tauto
    all_goals norm_num

def Extreme (x : I→ℝ) : Prop := Cell x ∧
  ∀ y z:I→ℝ, Cell y→Cell z→∀ t:ℝ, 0<t→t<1→
    (∀ i,x i=t*y i+(1-t)*z i)→y=z

theorem halfbox_cell (x : I→ℝ) (hx : ∀ i,|x i|≤1/2) : Cell x := by
  intro i j hij
  linarith [hx i,hx j]

theorem extreme_halfbox (x : I→ℝ) (hx : Extreme x)
    (hb : ∀ i,|x i|≤1/2) : ∃ s:I→ℝ, (∀ i,|s i|=1) ∧ x=halfVert s := by
  have he : ∀ i,|x i|=1/2 := by
    intro i
    by_contra hne
    have hlt : |x i|<1/2 := lt_of_le_of_ne (hb i) hne
    let δ := (1/2-|x i|)/2
    have hδ : 0<δ := by dsimp [δ]; linarith
    let y : I→ℝ := fun j=>if j=i then x j+δ else x j
    let z : I→ℝ := fun j=>if j=i then x j-δ else x j
    have hy : ∀ j, |y j|≤1/2 := by
      intro j
      by_cases hji : j=i
      · subst j
        simp only [y,if_true]
        have htriangle := abs_add_le (x i) δ
        rw [abs_of_pos hδ] at htriangle
        dsimp [δ] at htriangle
        linarith
      · simpa [y,hji] using hb j
    have hz : ∀ j, |z j|≤1/2 := by
      intro j
      by_cases hji : j=i
      · subst j
        simp only [z,if_true]
        have htriangle := abs_add_le (x i) (-δ)
        rw [abs_neg,abs_of_pos hδ] at htriangle
        have htr : |x i-δ|≤ |x i|+δ := by simpa [sub_eq_add_neg] using htriangle
        dsimp [δ] at htr
        linarith
      · simpa [z,hji] using hb j
    have hmix : ∀ j,x j=(1/2:ℝ)*y j+(1-1/2)*z j := by
      intro j
      by_cases hj : j=i <;> simp [y,z,hj] <;> ring
    have hEq := hx.2 y z (halfbox_cell y hy) (halfbox_cell z hz) (1/2) (by norm_num) (by norm_num) hmix
    have hi := congrFun hEq i
    simp [y,z] at hi
    linarith
  refine ⟨fun i=>2*x i,?_,?_⟩
  · intro i
    rw [abs_mul,abs_of_nonneg (by norm_num : (0:ℝ)≤2),he]
    norm_num
  · ext i
    simp [halfVert]


theorem extreme_outside_halfbox (x : I→ℝ) (hx : Extreme x)
    (i : I) (hi : 1/2< |x i|) : ∃ s:ℝ, |s|=1 ∧ x=coord i s := by
  classical
  let a := |x i|
  let s : ℝ := if 0≤x i then 1 else -1
  have hs : |s|=1 := by dsimp [s]; split_ifs <;> norm_num
  have hsa : x i=s*a := by
    dsimp [s,a]
    split_ifs with h
    · simp [abs_of_nonneg h]
    · simp [abs_of_neg (by linarith : x i<0)]
  have ha : a≤1 := cell_coord_bound x hx.1 i
  by_cases he : a=1
  · refine ⟨s,hs,?_⟩
    ext j
    by_cases hji : j=i
    · subst j
      simp [coord,hsa,he]
    · have hh := hx.1 i j (Ne.symm hji)
      change a+|x j|≤1 at hh
      have hz : x j=0 := abs_eq_zero.mp (by linarith [abs_nonneg (x j)])
      simp [coord,hji,hz]
  · have hlt : a<1 := lt_of_le_of_ne ha he
    let t := 2*a-1
    let y : I→ℝ := fun j=>if j=i then s/2 else x j/(2*(1-a))
    have hden : 0<2*(1-a) := by linarith
    have ht : 0<t := by dsimp [t,a]; linarith
    have ht1 : t<1 := by dsimp [t]; linarith
    have hy : ∀ j, |y j|≤1/2 := by
      intro j
      by_cases hji : j=i
      · subst j
        simp [y,abs_div,hs]
      · simp only [y,hji,if_false,abs_div,abs_of_pos hden]
        apply (div_le_iff₀ hden).2
        have hh := hx.1 i j (Ne.symm hji)
        change a+|x j|≤1 at hh
        linarith
    have hmix : ∀ j,x j=t*coord i s j+(1-t)*y j := by
      intro j
      by_cases hji : j=i
      · subst j
        simp [y,coord,hsa,t]
        ring
      · simp [coord,y,hji,t]
        field_simp [show 1-a≠0 by linarith]
        ring
    have hEq := hx.2 (coord i s) y (coordinate_cell i s hs)
      (halfbox_cell y hy) t ht ht1 hmix
    have hEq' := congrFun hEq i
    simp [coord,y] at hEq'
    have hz : s=0 := by linarith
    rw [hz,abs_zero] at hs
    norm_num at hs

theorem extreme_classification_forward (x : I→ℝ) (hx : Extreme x) :
    (∃ i s, |s|=1 ∧ x=coord i s) ∨
    (∃ s:I→ℝ, (∀ i,|s i|=1) ∧ x=halfVert s) := by
  by_cases hb : ∀ i, |x i|≤1/2
  · exact Or.inr (extreme_halfbox x hx hb)
  · push Not at hb
    obtain ⟨i,hi⟩ := hb
    obtain ⟨s,hs,he⟩ := extreme_outside_halfbox x hx i hi
    exact Or.inl ⟨i,s,hs,he⟩

theorem exposed_extreme (x u : I→ℝ) (hx : Cell x)
    (h : ∀ y,Cell y→dot u y≤1 ∧(dot u y=1↔y=x)) : Extreme x := by
  refine ⟨hx,?_⟩
  intro y z hy hz t ht ht1 hmix
  have he : dot u x = t*dot u y+(1-t)*dot u z := by
    unfold dot
    simp_rw [hmix,mul_add]
    have hrew : ∀ i, u i*(t*y i)=t*(u i*y i) := fun i=>by ring
    have hrew' : ∀ i,u i*((1-t)*z i)=(1-t)*(u i*z i) := fun i=>by ring
    simp_rw [hrew,hrew']
    rw [Finset.sum_add_distrib,← Finset.mul_sum,← Finset.mul_sum]
  have hux := (h x hx).2.mpr rfl
  have huy := (h y hy).1
  have huz := (h z hz).1
  have hey : dot u y=1 := by
    by_contra hne
    have hh := mul_lt_mul_of_pos_left (lt_of_le_of_ne huy hne) ht
    have hh' := mul_le_mul_of_nonneg_left huz (by linarith : 0≤1-t)
    nlinarith
  have hez : dot u z=1 := by
    by_contra hne
    have hh := mul_lt_mul_of_pos_left (lt_of_le_of_ne huz hne) (by linarith : 0<1-t)
    have hh' := mul_le_mul_of_nonneg_left huy ht.le
    nlinarith
  exact ((h y hy).2.mp hey).trans ((h z hz).2.mp hez).symm

theorem extreme_classification (x : I→ℝ) :
    Extreme x ↔ (∃ i s, |s|=1 ∧ x=coord i s) ∨
    (∃ s:I→ℝ, (∀ i,|s i|=1) ∧ x=halfVert s) := by
  constructor
  · exact extreme_classification_forward x
  · rintro (⟨i,s,hs,rfl⟩|⟨s,hs,rfl⟩)
    · exact exposed_extreme _ _ (coordinate_cell i s hs) (coord_support_unique i s hs)
    · exact exposed_extreme _ _ (half_cell s hs) (half_support_unique s hs)

theorem every_extreme_shortest_exposed (x : I→ℝ) (hx : Extreme x) :
    ∃ u:I→ℝ, Dual u ∧ ∀ y, Cell y→dot u y≤1 ∧ (dot u y=1↔y=x) := by
  rcases extreme_classification_forward x hx with ⟨i,s,hs,rfl⟩|⟨s,hs,rfl⟩
  · exact ⟨coord i s,coordinate_dual i s hs,coord_support_unique i s hs⟩
  · exact ⟨halfVert s,half_dual s hs,half_support_unique s hs⟩

end DFour





end LatticeReducedComplete

#print axioms LatticeReducedComplete.Octa.B_inverse
#print axioms LatticeReducedComplete.Octa.D_inverse
#print axioms LatticeReducedComplete.Octa.B_small_coeff
#print axioms LatticeReducedComplete.Octa.D_small_coeff
#print axioms LatticeReducedComplete.Octa.primal_lower
#print axioms LatticeReducedComplete.Octa.dual_lower
#print axioms LatticeReducedComplete.Octa.primal_minimum
#print axioms LatticeReducedComplete.Octa.dual_minimum
#print axioms LatticeReducedComplete.Octa.all_orthants
#print axioms LatticeReducedComplete.Octa.dual_x_witness
#print axioms LatticeReducedComplete.Octa.dual_y_witness
#print axioms LatticeReducedComplete.Octa.dual_z_witness
#print axioms LatticeReducedComplete.Octa.dual_dot
#print axioms LatticeReducedComplete.Octa.crosspolytope_support_unique
#print axioms LatticeReducedComplete.Octa.dual3_iff
#print axioms LatticeReducedComplete.Octa.dual3_real_lower
#print axioms LatticeReducedComplete.DFour.primal_lower
#print axioms LatticeReducedComplete.DFour.signedPair_eq_add
#print axioms LatticeReducedComplete.DFour.single_sum
#print axioms LatticeReducedComplete.DFour.signedPair_sum
#print axioms LatticeReducedComplete.DFour.signedPair_d4
#print axioms LatticeReducedComplete.DFour.signedPair_gauge
#print axioms LatticeReducedComplete.DFour.IntDot_single
#print axioms LatticeReducedComplete.DFour.IntDot_pair
#print axioms LatticeReducedComplete.DFour.dual_twice_integral
#print axioms LatticeReducedComplete.DFour.dual_difference_integral
#print axioms LatticeReducedComplete.DFour.dual_iff_doubled_parity
#print axioms LatticeReducedComplete.DFour.coordinate_cell
#print axioms LatticeReducedComplete.DFour.half_cell
#print axioms LatticeReducedComplete.DFour.dot_coordinate
#print axioms LatticeReducedComplete.DFour.dot_half
#print axioms LatticeReducedComplete.DFour.cell_coord_bound
#print axioms LatticeReducedComplete.DFour.coord_support_unique
#print axioms LatticeReducedComplete.DFour.signed_mul_le_abs
#print axioms LatticeReducedComplete.DFour.half_support_unique
#print axioms LatticeReducedComplete.DFour.coordinate_dual
#print axioms LatticeReducedComplete.DFour.half_dual
#print axioms LatticeReducedComplete.DFour.dual_support_lower
#print axioms LatticeReducedComplete.DFour.coordinate_shortest_exposes
#print axioms LatticeReducedComplete.DFour.half_shortest_exposes
#print axioms LatticeReducedComplete.DFour.signedPair_abs
#print axioms LatticeReducedComplete.DFour.facet_point_certificate
#print axioms LatticeReducedComplete.DFour.halfbox_cell
#print axioms LatticeReducedComplete.DFour.extreme_halfbox
#print axioms LatticeReducedComplete.DFour.extreme_outside_halfbox
#print axioms LatticeReducedComplete.DFour.extreme_classification_forward
#print axioms LatticeReducedComplete.DFour.exposed_extreme
#print axioms LatticeReducedComplete.DFour.extreme_classification
#print axioms LatticeReducedComplete.DFour.every_extreme_shortest_exposed
