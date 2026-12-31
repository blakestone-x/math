import QRAC.Cube
namespace QRAC
set_option linter.unusedSectionVars false
noncomputable section
open Finset
variable {ι R:Type*} [Fintype ι] [DecidableEq ι] [Ring R] [Algebra ℝ R]

def S (B:ι→R) (y:Word ι) : R := ∑ i,eps y i • B i

def slack (B:ι→R) : R := ∑ i,((1:R)-B i*B i)

def K (ι:Type*) [Fintype ι] [DecidableEq ι] : ℝ := Fintype.card (Word ι)

theorem K_pos (ι:Type*) [Fintype ι] [DecidableEq ι] : 0<K ι := by unfold K; rw [card_words]; positivity

theorem sum_S (B:ι→R) : ∑ y:Word ι,S B y=0 := by
  unfold S
  rw [Finset.sum_comm]
  simp [←Finset.sum_smul,sum_eps]

theorem sum_eps_S (B:ι→R) (j:ι) :
    ∑ y:Word ι,eps y j • S B y = K ι • B j := by
  unfold S
  simp only [Finset.smul_sum,smul_smul]
  rw [Finset.sum_comm]
  simp only [←Finset.sum_smul,sum_eps_two]
  rw [Finset.sum_eq_single j]
  · simp [K]
  · intro i _ hi; simp [Ne.symm hi]
  · simp

theorem S_square (B:ι→R) (y:Word ι) :
    S B y*S B y=∑ i,∑ j,(eps y i*eps y j) • (B i*B j) := by
  unfold S
  rw [Finset.sum_mul]
  apply Finset.sum_congr rfl
  intro i _
  rw [Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro j _
  rw [smul_mul_assoc,mul_smul_comm,smul_smul]

theorem sum_S_square (B:ι→R) :
    ∑ y:Word ι,S B y*S B y = K ι • ∑ i,B i*B i := by
  simp only [S_square]
  rw [Finset.sum_comm]
  rw [Finset.smul_sum]
  apply Finset.sum_congr rfl
  intro i _
  rw [Finset.sum_comm]
  simp only [←Finset.sum_smul,sum_eps_two]
  rw [Finset.sum_eq_single i]
  · simp [K]
  · intro j _ hj; simp [Ne.symm hj]
  · simp

theorem sum_eps_square (B:ι→R) (j:ι) :
    ∑ y:Word ι,eps y j • (S B y*S B y)=0 := by
  simp only [S_square,Finset.smul_sum,smul_smul]
  rw [Finset.sum_comm]
  apply Finset.sum_eq_zero
  intro i _
  rw [Finset.sum_comm]
  apply Finset.sum_eq_zero
  intro k _
  rw [←Finset.sum_smul]
  simp only [←mul_assoc,sum_eps_three,zero_smul]

def raw (B:ι→R) (t:ℝ) (y:Word ι) : R :=
    (1+t • S B y)*(1+t • S B y)+t^2 • slack B

theorem raw_expand (B:ι→R) (t:ℝ) (y:Word ι) :
    raw B t y = 1+(2*t) • S B y+t^2 • (S B y*S B y)+t^2 • slack B := by
  unfold raw
  rw [add_mul,mul_add,mul_add,one_mul,mul_one,one_mul,smul_mul_assoc,mul_smul_comm,
    smul_smul,← sq]
  have ht : (2*t) • S B y=t • S B y+t • S B y := by rw [←add_smul]; congr 1; ring
  rw [ht]
  abel

theorem sum_raw (B:ι→R) (t:ℝ) :
    ∑ y:Word ι,raw B t y = (K ι*(1+(Fintype.card ι:ℝ)*t^2)) • (1:R) := by
  simp only [raw_expand,Finset.sum_add_distrib,←Finset.smul_sum,sum_S,
    smul_zero,add_zero,sum_S_square,Finset.sum_const]
  rw [← Nat.cast_smul_eq_nsmul ℝ,← Nat.cast_smul_eq_nsmul ℝ]
  change (K ι) • (1:R) + t^2 • (K ι • ∑ i,B i*B i) + t^2 • (K ι • slack B)=_
  rw [smul_smul,smul_smul,add_assoc,← smul_add]
  have hs : ∑ i,B i*B i + slack B = (Fintype.card ι:ℝ) • (1:R) := by
    unfold slack
    rw [Finset.sum_sub_distrib,add_sub_cancel,Finset.sum_const,← Nat.cast_smul_eq_nsmul ℝ]
    simp
  rw [hs,smul_smul,←add_smul]
  congr 1
  ring

theorem sum_eps_raw (B:ι→R) (t:ℝ) (j:ι) :
    ∑ y:Word ι,eps y j • raw B t y = (2*t*K ι) • B j := by
  have h (y:Word ι) : eps y j • raw B t y =
      eps y j • (1:R) + (2*t) • (eps y j • S B y) +
        t^2 • (eps y j • (S B y*S B y)) + t^2 • (eps y j • slack B) := by
    simp only [raw_expand,smul_add,smul_smul]
    rw [mul_comm (eps y j) (2*t),mul_comm (eps y j) (t^2)]
  simp only [h,Finset.sum_add_distrib]
  rw [←Finset.sum_smul,sum_eps,zero_smul,←Finset.smul_sum,sum_eps_S,
    ←Finset.smul_sum,sum_eps_square,smul_zero,←Finset.smul_sum,←Finset.sum_smul,
    sum_eps,zero_smul,smul_zero,zero_add,add_zero,add_zero,smul_smul]

def denom (ι:Type*) [Fintype ι] [DecidableEq ι] (t:ℝ) : ℝ :=
  K ι*(1+(Fintype.card ι:ℝ)*t^2)

theorem denom_pos (t:ℝ) : 0<denom ι t := by unfold denom; positivity [K_pos ι]

def effect (B:ι→R) (t:ℝ) (y:Word ι) : R := (denom ι t)⁻¹ • raw B t y

theorem sum_effect (B:ι→R) (t:ℝ) : ∑ y:Word ι,effect B t y=(1:R) := by
  unfold effect
  rw [←Finset.smul_sum,sum_raw,←denom,smul_smul,inv_mul_cancel₀ (denom_pos (ι:=ι) t).ne',one_smul]

theorem sum_eps_effect (B:ι→R) (t:ℝ) (j:ι) :
    ∑ y:Word ι,eps y j • effect B t y =
      (2*t/(1+(Fintype.card ι:ℝ)*t^2)) • B j := by
  unfold effect
  simp_rw [smul_smul,mul_comm (eps _ _) (denom ι t)⁻¹,←smul_smul]
  rw [←Finset.smul_sum,sum_eps_raw,smul_smul]
  congr 1
  unfold denom
  have hK:= (K_pos ι).ne'
  have h : 0<(1+(Fintype.card ι:ℝ)*t^2) := by positivity
  field_simp

end
end QRAC

#print axioms QRAC.K_pos
#print axioms QRAC.sum_S
#print axioms QRAC.sum_eps_S
#print axioms QRAC.S_square
#print axioms QRAC.sum_S_square
#print axioms QRAC.sum_eps_square
#print axioms QRAC.raw_expand
#print axioms QRAC.sum_raw
#print axioms QRAC.sum_eps_raw
#print axioms QRAC.denom_pos
#print axioms QRAC.sum_effect
#print axioms QRAC.sum_eps_effect
