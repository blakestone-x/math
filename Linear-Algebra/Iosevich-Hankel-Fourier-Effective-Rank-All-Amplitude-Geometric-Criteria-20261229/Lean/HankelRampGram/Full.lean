import Mathlib.Tactic
open Finset BigOperators
namespace HankelRamp
def ramp (u i j : ℕ) : ℕ := u+1-(i+j)
def gate (i s : ℕ) : ℕ := if i ≤ s then 1 else 0
theorem ramp_card (u i j : ℕ) :
    (range (u+1) |>.filter (fun s => i ≤ s ∧ j ≤ u-s)).card = ramp u i j := by
  have he : (range (u+1) |>.filter (fun s => i ≤ s ∧ j ≤ u-s)) =
      Ico i (u+1-j) := by
    ext s
    simp only [mem_filter,mem_range,mem_Ico]
    omega
  rw [he,Nat.card_Ico]
  unfold ramp
  omega

theorem ramp_sum (u i j : ℕ) :
    ramp u i j = ∑ s ∈ range (u+1), gate i s*gate j (u-s) := by
  unfold gate
  have he : ∀ s : ℕ, (if i ≤ s then (1:ℕ) else 0)*(if j ≤ u-s then 1 else 0) =
      if i ≤ s ∧ j ≤ u-s then 1 else 0 := by
    intro s; split_ifs <;> simp_all
  simp only [he,← card_filter]
  exact (ramp_card u i j).symm

def rankOne (N u s : ℕ) : Matrix (Fin N) (Fin N) ℝ :=
  Matrix.vecMulVec (fun i => (gate i.val s:ℝ)) (fun j => (gate j.val (u-s):ℝ))
def rampMatrix (N u : ℕ) : Matrix (Fin N) (Fin N) ℝ :=
  fun i j => ramp u i.val j.val
theorem exact_rankOne_decomp (N u : ℕ) :
    rampMatrix N u = ∑ s ∈ range (u+1), rankOne N u s := by
  ext i j
  simp only [rampMatrix,rankOne,Matrix.sum_apply,Matrix.vecMulVec,Matrix.of_apply]
  exact_mod_cast ramp_sum u i.val j.val

def secondDiff (b : ℕ → ℝ) (u : ℕ) : ℝ := b u-2*b (u+1)+b (u+2)
theorem telescoping_weighted (b : ℕ → ℝ) (v L : ℕ) :
    ∑ l ∈ range L, secondDiff b (v+l)*((l+1:ℕ):ℝ) =
      b v - ((L+1:ℕ):ℝ)*b (v+L) + (L:ℝ)*b (v+L+1) := by
  induction L with
  | zero => simp
  | succ L ih =>
    rw [sum_range_succ,ih]
    unfold secondDiff
    push_cast
    rw [show v+(L+1)=v+L+1 by omega,show v+L+1+1=v+L+2 by omega]
    ring
theorem ramp_expansion (b : ℕ → ℝ) (N v : ℕ)
    (hb : ∀ j ≥ N,b j=0) :
    b v = ∑ u ∈ range N, secondDiff b u*(ramp u v 0:ℝ) := by
  by_cases hv : v ≤ N
  · have hL := telescoping_weighted b v (N-v)
    rw [Nat.add_sub_of_le hv,hb N le_rfl,hb (N+1) (by omega),mul_zero,mul_zero,sub_zero,add_zero] at hL
    have hsplit : (∑ u ∈ range N, secondDiff b u*(ramp u v 0:ℝ)) =
      (∑ u ∈ range v,secondDiff b u*(ramp u v 0:ℝ)) +
      ∑ l ∈ range (N-v),secondDiff b (v+l)*(ramp (v+l) v 0:ℝ) := by
      conv_lhs => rw [← Nat.add_sub_of_le hv,sum_range_add]
    rw [hsplit]
    have hz : ∑ u ∈ range v,secondDiff b u*(ramp u v 0:ℝ)=0 := by
      apply sum_eq_zero
      intro u hu
      have hr : ramp u v 0=0 := by unfold ramp; have := mem_range.mp hu; omega
      simp [hr]
    rw [hz,zero_add,← hL]
    apply sum_congr rfl
    intro l _
    have hr : ramp (v+l) v 0=l+1 := by unfold ramp; omega
    rw [hr]
  · have hv' : N ≤ v := by omega
    rw [hb v hv']
    symm
    apply sum_eq_zero
    intro u hu
    have hr : ramp u v 0=0 := by unfold ramp; have := mem_range.mp hu; omega
    simp [hr]
def hankel (N : ℕ) (b : ℕ → ℝ) : Matrix (Fin N) (Fin N) ℝ := fun i j => b (i.val+j.val)
theorem exact_hankel_ramps (N L : ℕ) (b : ℕ → ℝ) (hb : ∀ j ≥ L,b j=0) :
    hankel N b = ∑ u ∈ range L, secondDiff b u • rampMatrix N u := by
  ext i j
  simp only [hankel,Matrix.sum_apply,Matrix.smul_apply,smul_eq_mul,rampMatrix]
  have h := ramp_expansion b L (i.val+j.val) hb
  simpa [ramp] using h


theorem indicator_sq_count (N s : ℕ) :
    (∑ i : Fin N, (gate i.val s:ℝ)^2) ≤ (s+1:ℕ) := by
  have he : ∀ i : Fin N, (gate i.val s:ℝ)^2 = if i.val ≤ s then 1 else 0 := by
    intro i; unfold gate; split_ifs <;> simp_all
  simp only [he]
  rw [sum_boole]
  let T : Finset (Fin N) := univ.filter fun i => i.val ≤ s
  have hsub : T.image Fin.val ⊆ range (s+1) := by
    intro j hj
    obtain ⟨i,hi,rfl⟩ := mem_image.mp hj
    exact mem_range.mpr (by have := (mem_filter.mp hi).2; omega)
  have hc := card_le_card hsub
  rw [card_image_of_injective _ Fin.val_injective,card_range] at hc
  exact_mod_cast hc

noncomputable def rankOneCost (N u s : ℕ) : ℝ :=
    Real.sqrt (∑ i : Fin N, (gate i.val s:ℝ)^2) *
    Real.sqrt (∑ i : Fin N, (gate i.val (u-s):ℝ)^2)
theorem rankOneCost_le (N u s : ℕ) (hs : s ≤ u) :
    rankOneCost N u s ≤ (u+2:ℕ) := by
  have h1 := Real.sqrt_le_sqrt (indicator_sq_count N s)
  have h2 := Real.sqrt_le_sqrt (indicator_sq_count N (u-s))
  unfold rankOneCost
  refine (mul_le_mul h1 h2 (Real.sqrt_nonneg _) (Real.sqrt_nonneg _)).trans ?_
  rw [← Real.sqrt_mul (by positivity : 0 ≤ ((s+1:ℕ):ℝ))]
  have hA : (((s+1:ℕ):ℝ)*((u-s+1:ℕ):ℝ)) ≤ ((u+2:ℕ):ℝ)^2 := by
    have he : ((s+1:ℕ):ℝ)+((u-s+1:ℕ):ℝ)=((u+2:ℕ):ℝ) := by
      exact_mod_cast (show s+1+(u-s+1)=u+2 by omega)
    have hn1 : 0 ≤ ((s+1:ℕ):ℝ) := by positivity
    have hn2 : 0 ≤ ((u-s+1:ℕ):ℝ) := by positivity
    nlinarith [sq_nonneg (((s+1:ℕ):ℝ)-((u-s+1:ℕ):ℝ))]
  exact (Real.sqrt_le_sqrt hA).trans_eq (Real.sqrt_sq (by positivity))
theorem rampCost_le (N u : ℕ) :
    ∑ s ∈ range (u+1), rankOneCost N u s ≤ ((u+2:ℕ):ℝ)^2 := by
  have h := sum_le_sum (s := range (u+1)) (fun s hs => rankOneCost_le N u s (by have := mem_range.mp hs; omega))
  rw [sum_const,card_range,nsmul_eq_mul] at h
  push_cast at h ⊢
  nlinarith
section Gram
variable {I : Type} [Fintype I] [DecidableEq I]
def quadratic (C : Matrix I I ℝ) (a : I → ℝ) : ℝ := ∑ i, ∑ j, C i j*a i*a j

omit [DecidableEq I] in
theorem symmetric_rows_bound (C : Matrix I I ℝ) (a : I → ℝ) (R : ℝ)
    (hC : ∀ i j, 0 ≤ C i j) (hs : ∀ i j, C i j=C j i)
    (hR : ∀ i, ∑ j,C i j ≤ R) :
    quadratic C a ≤ R*∑ i, (a i)^2 := by
  have hpoint : ∀ i j : I, C i j*a i*a j ≤ C i j*((a i)^2+(a j)^2)/2 := by
    intro i j
    have h := mul_le_mul_of_nonneg_left (show 2*a i*a j≤(a i)^2+(a j)^2 by nlinarith [sq_nonneg (a i-a j)]) (hC i j)
    linarith
  have h := sum_le_sum (s := (univ : Finset I)) (fun i _ =>
    sum_le_sum (s := (univ : Finset I)) (fun j _ => hpoint i j))
  simp only [← sum_div] at h
  have he : (∑ i : I, ∑ j : I, C i j*((a i)^2+(a j)^2)) =
      2*∑ i : I, (∑ j : I,C i j)*(a i)^2 := by
    simp only [mul_add,sum_add_distrib,← sum_mul]
    have hswap : (∑ i : I, ∑ j : I,C i j*(a j)^2) =
      ∑ i : I, (∑ j : I,C i j)*(a i)^2 := by
      rw [sum_comm]
      apply sum_congr rfl; intro i _
      rw [sum_mul]
      apply sum_congr rfl; intro j _
      rw [hs j i]
    rw [hswap]
    ring
  rw [he] at h
  have hh := sum_le_sum (s := (univ : Finset I)) (fun i _ =>
    mul_le_mul_of_nonneg_right (hR i) (sq_nonneg (a i)))
  rw [← mul_sum] at hh
  unfold quadratic
  linarith

omit [DecidableEq I] in
theorem absolute_gram_error (C : Matrix I I ℝ) (a : I → ℝ) (R : ℝ)
    (hC : ∀ i j, 0 ≤ C i j) (hs : ∀ i j, C i j=C j i)
    (hR : ∀ i, ∑ j,C i j ≤ R)
    (d : I → I → ℝ) (hd : ∀ i j, |d i j| ≤ C i j*|a i| * |a j|) :
    |∑ i, ∑ j,d i j| ≤ R*∑ i,(a i)^2 := by
  have ht : |∑ i : I,∑ j : I,d i j| ≤ quadratic C (fun i => |a i|) := by
    unfold quadratic
    apply (abs_sum_le_sum_abs _ _).trans
    apply sum_le_sum
    intro i _
    exact (abs_sum_le_sum_abs _ _).trans (sum_le_sum (fun j _ => hd i j))
  have hh := symmetric_rows_bound C (fun i => |a i|) R hC hs hR
  simp only [sq_abs] at hh
  exact ht.trans hh

theorem uniform_relative_error (R b q : ℝ) (hR : 0 ≤ R) (hR1 : R ≤ 1/4)
    (hb : 1-2*R ≤ b) (hb1 : b ≤ 1) (hq : |q| ≤ R) :
    |b/Real.sqrt (1+q)-1| ≤ 6*R := by
  have hq' := abs_le.mp hq
  let s := Real.sqrt (1+q)
  have hs0 : 0 ≤ s := Real.sqrt_nonneg _
  have hs2 : s^2 = 1+q := Real.sq_sqrt (by linarith [hq'.1])
  have hs : 1/2 ≤ s := by nlinarith [hq'.1]
  have hspos : 0 < s := by linarith
  have hsq : |s-1| ≤ R := by
    rw [abs_le]
    constructor
    · nlinarith [hq'.1]
    · nlinarith [hq'.2]
  have hb' : |b-1| ≤ 2*R := abs_le.mpr ⟨by linarith,by linarith⟩
  have hdiff : |b-s| ≤ 3*R := by
    calc
      _ = |(b-1)+(1-s)| := by congr 1; ring
      _ ≤ |b-1|+|1-s| := abs_add_le _ _
      _ ≤ _ := by rw [abs_sub_comm 1 s]; linarith
  change |b/s-1| ≤ 6*R
  have he : b/s-1 = (b-s)/s := by field_simp
  rw [he,abs_div,abs_of_pos hspos]
  apply (div_le_iff₀ hspos).mpr
  have hh := mul_le_mul_of_nonneg_left hs (by linarith : 0 ≤ 6*R)
  linarith


noncomputable def colOff (B : Matrix I I ℂ) (i : I) : ℝ := ∑ j ∈ (univ : Finset I).erase i, ‖B j i‖^2
theorem polar_diagonal_weighted_loss (B : Matrix I I ℂ) (a : I → ℂ)
    (hcol : ∀ i, ∑ j : I, ‖B j i‖^2=1) :
    (∑ i, ‖a i‖)-2*(∑ i, ‖a i‖*colOff B i) ≤
      ∑ j, ‖∑ i, a i*(B j i)^2‖ := by
  have hrow (j : I) : ‖a j‖*‖B j j‖^2 -
      (∑ i ∈ (univ : Finset I).erase j, ‖a i‖*‖B j i‖^2) ≤
      ‖∑ i, a i*(B j i)^2‖ := by
    let rest : ℂ := ∑ i ∈ (univ : Finset I).erase j, a i*(B j i)^2
    have hsplit : rest+a j*(B j j)^2 = ∑ i, a i*(B j i)^2 := sum_erase_add _ _ (mem_univ j)
    have h := norm_sub_le (∑ i, a i*(B j i)^2) rest
    rw [← hsplit,add_sub_cancel_left] at h
    have hr := norm_sum_le ((univ : Finset I).erase j) (fun i => a i*(B j i)^2)
    simp only [norm_mul,norm_pow] at h hr
    rw [hsplit] at h
    change ‖rest‖ ≤ _ at hr
    linarith
  have hs := sum_le_sum (s := (univ : Finset I)) (fun j _ => hrow j)
  rw [sum_sub_distrib] at hs
  have hdiag (i : I) : ‖B i i‖^2 = 1-colOff B i := by
    have h := sum_erase_add (univ : Finset I) (fun j => ‖B j i‖^2) (mem_univ i)
    rw [hcol] at h
    unfold colOff
    linarith
  have hoff : (∑ j : I, ∑ i ∈ (univ : Finset I).erase j, ‖a i‖*‖B j i‖^2) =
      ∑ i, ‖a i‖*colOff B i := by
    unfold colOff
    simp only [mul_sum]
    have he (j : I) : (univ : Finset I).erase j = univ.filter fun i => i ≠ j := by ext i; simp
    simp only [he,sum_filter]
    rw [sum_comm]
    apply sum_congr rfl
    intro i _
    apply sum_congr rfl
    intro j _
    by_cases hij : i=j <;> simp [hij,Ne.symm]
  simp only [hdiag,mul_sub,mul_one,sum_sub_distrib,hoff] at hs
  linarith
theorem sqrt_scalar_loss (lam : ℝ) (hlam : 0 ≤ lam) :
    (Real.sqrt lam-1)^2≤(lam-1)^2 := by
  have hs := Real.sq_sqrt hlam
  have h0 := Real.sqrt_nonneg lam
  have he : lam-1=(Real.sqrt lam-1)*(Real.sqrt lam+1) := by nlinarith
  calc
    _ ≤ (Real.sqrt lam-1)^2*(Real.sqrt lam+1)^2 := by
      have hh : 1 ≤ (Real.sqrt lam+1)^2 := by nlinarith
      nlinarith [mul_le_mul_of_nonneg_left hh (sq_nonneg (Real.sqrt lam-1))]
    _ = _ := by rw [he]; ring
omit [DecidableEq I] in
theorem spectral_diagonal_loss (lam w : I → ℝ)
    (hlam : ∀ i, 0 ≤ lam i) (hw : ∀ i,0 ≤ w i) :
    (∑ i,w i*(Real.sqrt (lam i)-1)^2) ≤ ∑ i,w i*(lam i-1)^2 := by
  apply sum_le_sum
  intro i _
  exact mul_le_mul_of_nonneg_left (sqrt_scalar_loss _ (hlam i)) (hw i)
end Gram

section Dirichlet
noncomputable def dirichlet (N : ℕ) (θ : ℝ) : ℂ :=
    ∑ j ∈ range N, Complex.exp (Complex.I*(θ:ℂ))^j
theorem dirichlet_norm (N : ℕ) (θ : ℝ) (hθ : Real.sin (θ/2) ≠ 0) :
    ‖dirichlet N θ‖ = |Real.sin ((N:ℝ)*θ/2)| / |Real.sin (θ/2)| := by
  have he : Complex.exp (Complex.I*(θ:ℂ)) ≠ 1 := by
    intro h
    have hh := Complex.norm_exp_I_mul_ofReal_sub_one θ
    rw [h,sub_self,norm_zero] at hh
    rw [Real.norm_eq_abs] at hh
    have hz := abs_eq_zero.mp hh.symm
    exact hθ (by linarith)
  rw [dirichlet,geom_sum_eq he,norm_div,← Complex.exp_nat_mul]
  have hmul : (N:ℂ)*(Complex.I*(θ:ℂ)) = Complex.I*((N:ℝ)*θ:ℝ) := by push_cast; ring
  rw [hmul,Complex.norm_exp_I_mul_ofReal_sub_one,Complex.norm_exp_I_mul_ofReal_sub_one]
  simp only [Real.norm_eq_abs,abs_mul,abs_of_pos (by norm_num : (0:ℝ)<2)]
  have hn : |Real.sin (θ/2)| ≠ 0 := abs_ne_zero.mpr hθ
  field_simp

theorem sine_parity_even (x : ℝ) (s : ℕ) (hs : Even s) :
    |Real.sin ((s:ℝ)*Real.pi/2+x)| = |Real.sin x| := by
  obtain ⟨k,hk⟩ := hs
  rw [hk]
  have he : ((↑(k+k):ℝ)*Real.pi/2+x)=x+(k:ℝ)*Real.pi := by push_cast; ring
  rw [he,Real.sin_add_nat_mul_pi,abs_mul,abs_pow,abs_neg,abs_one,one_pow,one_mul]
theorem sine_parity_odd (x : ℝ) (s : ℕ) (hs : Odd s) :
    |Real.sin ((s:ℝ)*Real.pi/2+x)| = |Real.cos x| := by
  obtain ⟨k,hk⟩ := hs
  rw [hk]
  have he : ((↑(2*k+1):ℝ)*Real.pi/2+x)=(x+Real.pi/2)+(k:ℝ)*Real.pi := by push_cast; ring
  rw [he,Real.sin_add_nat_mul_pi,Real.sin_add_pi_div_two,abs_mul,abs_pow,abs_neg,abs_one,one_pow,one_mul]
theorem exact_dirichlet_parity (N s : ℕ) (hN : 1 < N) (hs : 0 < s) (hsN : s < N) :
    let x := Real.pi*(s:ℝ)/(2*(2*(N:ℝ)-1))
    ‖dirichlet N (4*x)‖/(N:ℝ) =
      if Even s then 1/(2*(N:ℝ)*Real.cos x) else 1/(2*(N:ℝ)*Real.sin x) := by
  dsimp only
  let x := Real.pi*(s:ℝ)/(2*(2*(N:ℝ)-1))
  change ‖dirichlet N (4*x)‖/(N:ℝ) = if Even s then 1/(2*(N:ℝ)*Real.cos x) else 1/(2*(N:ℝ)*Real.sin x)
  have hNr : 1 < (N:ℝ) := by exact_mod_cast hN
  have hsr : 0 < (s:ℝ) := by exact_mod_cast hs
  have hsNr : (s:ℝ)<N := by exact_mod_cast hsN
  have hden : 0 < 2*(2*(N:ℝ)-1) := by linarith
  have hx : 0 < x := div_pos (mul_pos Real.pi_pos hsr) hden
  have hx2 : x < Real.pi/2 := by
    dsimp [x]
    apply (div_lt_iff₀ hden).mpr
    nlinarith [Real.pi_pos]
  have hsin : 0 < Real.sin x := Real.sin_pos_of_pos_of_lt_pi hx (by linarith [Real.pi_pos])
  have hcos : 0 < Real.cos x := Real.cos_pos_of_mem_Ioo ⟨by linarith [Real.pi_pos],hx2⟩
  have hθ : Real.sin (4*x/2) ≠ 0 := by
    rw [show 4*x/2=2*x by ring,Real.sin_two_mul]
    positivity
  have hangle : (N:ℝ)*(4*x)/2=(s:ℝ)*Real.pi/2+x := by
    have hh : x*(2*(2*(N:ℝ)-1))=Real.pi*(s:ℝ) := div_mul_cancel₀ _ hden.ne'
    nlinarith [hh]
  rw [dirichlet_norm N _ hθ,hangle,show 4*x/2=2*x by ring,Real.sin_two_mul]
  rw [abs_of_pos (by positivity : 0 < 2*Real.sin x*Real.cos x)]
  split_ifs with he
  · rw [sine_parity_even x s he,abs_of_pos hsin]
    field_simp [hsin.ne',hcos.ne',show (N:ℝ) ≠ 0 by linarith]
  · have ho : Odd s := Nat.not_even_iff_odd.mp he
    rw [sine_parity_odd x s ho,abs_of_pos hcos]
    field_simp [hsin.ne',hcos.ne',show (N:ℝ) ≠ 0 by linarith]
end Dirichlet
end HankelRamp
#print axioms HankelRamp.ramp_card
#print axioms HankelRamp.ramp_sum
#print axioms HankelRamp.exact_rankOne_decomp
#print axioms HankelRamp.telescoping_weighted
#print axioms HankelRamp.ramp_expansion
#print axioms HankelRamp.exact_hankel_ramps
#print axioms HankelRamp.indicator_sq_count
#print axioms HankelRamp.rankOneCost_le
#print axioms HankelRamp.rampCost_le
#print axioms HankelRamp.symmetric_rows_bound
#print axioms HankelRamp.absolute_gram_error
#print axioms HankelRamp.uniform_relative_error
#print axioms HankelRamp.polar_diagonal_weighted_loss
#print axioms HankelRamp.sqrt_scalar_loss
#print axioms HankelRamp.spectral_diagonal_loss
#print axioms HankelRamp.dirichlet_norm
#print axioms HankelRamp.sine_parity_even
#print axioms HankelRamp.sine_parity_odd
#print axioms HankelRamp.exact_dirichlet_parity
