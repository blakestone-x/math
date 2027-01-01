import PartialTrace
open Matrix BigOperators Complex
namespace OwnChoi
noncomputable section
theorem linear_term_vanishes (a b : ℝ) (h : ∀ s : ℝ,a*s≤b*s^2) : a=0 := by
  by_contra hne
  have habs : 0 < |b|+1 := by positivity
  have h' := h (a/(|b|+1))
  have hx : 0<a^2 := sq_pos_of_ne_zero hne
  have he : a*(a/(|b|+1))=a^2/(|b|+1) := by ring
  have he2 : b*(a/(|b|+1))^2=(b*a^2)/(|b|+1)^2 := by rw [div_pow,mul_div_assoc]
  rw [he,he2] at h'
  have h'' := (le_div_iff₀ (by positivity : 0<(|b|+1)^2)).mp h'
  have he3 : a^2/(|b|+1)*(|b|+1)^2=a^2*(|b|+1) := by field_simp
  rw [he3] at h''
  rw [mul_comm b] at h''
  have hh : |b|+1 ≤ b := le_of_mul_le_mul_left h'' hx
  linarith [le_abs_self b]
variable {ι κ : Type*} [Fintype ι] [Fintype κ] [DecidableEq ι] [DecidableEq κ]
def linearFilter (L : Matrix (ι×κ) (ι×κ) ℂ) (s : ℝ) : Matrix (ι×κ) (ι×κ) ℂ :=
    1+(s:ℂ) • L
theorem filter_trace_quadratic (K P M L : Matrix (ι×κ) (ι×κ) ℂ)
    (hPK : P*K = -M) (hKP : K*P = -M) (s : ℝ) :
    -(P*linearFilter L s*K*linearFilter L s).trace.re =
      M.trace.re+2*s*(L*M).trace.re - s^2*(P*L*K*L).trace.re := by
  have he : P * linearFilter L s * K * linearFilter L s =
      P*K+(s:ℂ) • (P*L*K)+(s:ℂ) • (P*K*L)+((s:ℂ)^2) • (P*L*K*L) := by
    simp only [linearFilter,Matrix.mul_add,Matrix.add_mul,Matrix.mul_one,Matrix.mul_smul,Matrix.smul_mul,smul_add,smul_smul,pow_two]
    abel
  have h1 : (P*L*K).trace=-(L*M).trace := by
    rw [Matrix.trace_mul_cycle, hKP,Matrix.neg_mul,Matrix.trace_neg,Matrix.trace_mul_comm]
  have h2 : (P*K*L).trace=-(L*M).trace := by
    rw [hPK,Matrix.neg_mul,Matrix.trace_neg,Matrix.trace_mul_comm]
  rw [he,Matrix.trace_add,Matrix.trace_add,Matrix.trace_add,Matrix.trace_smul,Matrix.trace_smul,Matrix.trace_smul,h1,h2,hPK,Matrix.trace_neg]
  simp only [smul_eq_mul,Complex.add_re,Complex.neg_re,Complex.mul_re,Complex.ofReal_re,Complex.ofReal_im,zero_mul,sub_zero,pow_two]
  norm_num
  ring
theorem negative_marginal_from_filter_bound [Nonempty ι]
    (K P M : Matrix (ι×κ) (ι×κ) ℂ)
    (hM : M.IsHermitian) (hPK : P*K = -M) (hKP : K*P = -M)
    (hfilter : ∀ H : Matrix ι ι ℂ,H.IsHermitian → H.trace=0 →
      ∀ s : ℝ,
      -(P*linearFilter (liftLeft H) s*K*linearFilter (liftLeft H) s).trace.re ≤
       M.trace.re*(1+s^2*(H*H).trace.re/(Fintype.card ι:ℝ))) :
    partialTrace M = (M.trace/(Fintype.card ι:ℂ)) • (1 : Matrix ι ι ℂ) := by
  rw [←trace_partialTrace M]
  apply trace_pairing_scalar _ (partialTrace_hermitian M hM)
  intro H hH ht
  have hz : ∀ s : ℝ, (2*(liftLeft H*M).trace.re)*s ≤
      (M.trace.re*(H*H).trace.re/(Fintype.card ι:ℝ)+(P*liftLeft H*K*liftLeft H).trace.re)*s^2 := by
    intro s
    have h := hfilter H hH ht s
    rw [filter_trace_quadratic K P M (liftLeft H) hPK hKP] at h
    linarith [show M.trace.re*(1+s^2*(H*H).trace.re/(Fintype.card ι:ℝ)) =
       M.trace.re+(M.trace.re*(H*H).trace.re/(Fintype.card ι:ℝ))*s^2 by ring]
  have h := linear_term_vanishes _ _ hz
  rw [trace_liftLeft_mul] at h
  linarith
omit [DecidableEq ι] in
theorem liftLeft_mul (H G : Matrix ι ι ℂ) : liftLeft H*liftLeft G = (liftLeft (H*G) : Matrix (ι×κ) (ι×κ) ℂ) := by
  unfold liftLeft
  rw [←Matrix.mul_kronecker_mul,Matrix.one_mul]
theorem filter_normalization [Nonempty ι] (J : Matrix (ι×κ) (ι×κ) ℂ) (H : Matrix ι ι ℂ)
    (hJ : J.trace=1) (hmarg : partialTrace J=(1/(Fintype.card ι:ℂ)) • (1 : Matrix ι ι ℂ))
    (ht : H.trace=0) (s : ℝ) :
    (linearFilter (liftLeft H) s*J*linearFilter (liftLeft H) s).trace.re =
      1+s^2*(H*H).trace.re/(Fintype.card ι:ℝ) := by
  let L := (liftLeft H : Matrix (ι×κ) (ι×κ) ℂ)
  let F := linearFilter L s
  have he : (F*J*F).trace=(F*F*J).trace := Matrix.trace_mul_cycle _ _ _
  have hF : F*F = 1 + (2*(s:ℂ)) • L + ((s:ℂ)^2) • (L*L) := by
    simp only [F,linearFilter,Matrix.mul_add,Matrix.add_mul,Matrix.mul_one,Matrix.one_mul,Matrix.mul_smul,Matrix.smul_mul,smul_add,smul_smul,pow_two]
    module
  have hz : (L*J).trace=0 := by
    dsimp [L]
    rw [trace_liftLeft_mul,hmarg,Matrix.mul_smul,Matrix.mul_one,Matrix.trace_smul,ht,smul_zero]
  have hL : (L*L*J).trace=(1/(Fintype.card ι:ℂ))*(H*H).trace := by
    dsimp [L]
    rw [liftLeft_mul,trace_liftLeft_mul,hmarg,Matrix.mul_smul,Matrix.mul_one,Matrix.trace_smul,smul_eq_mul]
  rw [he,hF,Matrix.add_mul,Matrix.add_mul,Matrix.one_mul,Matrix.smul_mul,Matrix.smul_mul,Matrix.trace_add,Matrix.trace_add,Matrix.trace_smul,Matrix.trace_smul,hJ,hz,hL]
  simp only [smul_eq_mul,mul_zero,add_zero,Complex.add_re,Complex.one_re,pow_two,Complex.mul_re,Complex.ofReal_re,Complex.ofReal_im,sub_zero]
  have hcard : (Fintype.card ι:ℝ)≠0 := by exact_mod_cast (Fintype.card_ne_zero : Fintype.card ι≠0)
  norm_num [Complex.div_re,Complex.div_im,Complex.normSq_ofNat,Complex.normSq_natCast]
  field_simp
end
end OwnChoi

#print axioms OwnChoi.linear_term_vanishes
#print axioms OwnChoi.linearFilter
#print axioms OwnChoi.filter_trace_quadratic
#print axioms OwnChoi.negative_marginal_from_filter_bound
#print axioms OwnChoi.liftLeft_mul
#print axioms OwnChoi.filter_normalization
