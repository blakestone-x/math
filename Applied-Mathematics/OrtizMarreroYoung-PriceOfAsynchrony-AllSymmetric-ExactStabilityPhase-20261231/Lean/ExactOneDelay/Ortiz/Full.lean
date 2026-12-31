import Ortiz.MatrixUpper
open scoped BigOperators Matrix
namespace Ortiz
variable {ι β : Type*} [Fintype ι] [DecidableEq ι] [Fintype β] [DecidableEq β]
set_option linter.unusedSectionVars false
set_option linter.unusedSimpArgs false

noncomputable def companionC (B : ι → β) (M : Matrix ι ι ℝ)
    (p : (ι → ℂ) × (ι → ℂ)) : (ι → ℂ) × (ι → ℂ) :=
    (act (blockPart B M) p.1 + act (M-blockPart B M) p.2,p.1)

theorem form_re_im (M : Matrix ι ι ℝ) (v : ι → ℂ) :
    form M v v = (∑ i,(v i).re*(M.mulVec (fun j=>(v j).re) i))+
      ∑ i,(v i).im*(M.mulVec (fun j=>(v j).im) i) := by
  change (ip v (act M v)).re=_
  simp [ip,act,Matrix.mulVec,dotProduct,Complex.mul_re,Complex.mul_im,Complex.conj_re,
    Complex.conj_im, Finset.mul_sum,Finset.sum_add_distrib, Complex.star_def]

theorem norm_re_im (v : ι → ℂ) : nSq v =
    (∑ i,(v i).re^2)+(∑ i,(v i).im^2) := by
  simp [nSq,Complex.normSq_apply,pow_two,Finset.sum_add_distrib]

theorem complex_interval_of_real (M : Matrix ι ι ℝ) (a b : ℝ)
    (h : ∀ v : ι → ℝ, a*(∑ i,v i^2) ≤ ∑ i,v i*(M.mulVec v i) ∧
        ∑ i,v i*(M.mulVec v i) ≤ b*(∑ i,v i^2)) :
    (∀ v,a*nSq v ≤ form M v v) ∧ (∀ v,form M v v ≤ b*nSq v) := by
  constructor <;> intro v
  · rw [form_re_im,norm_re_im,mul_add]
    exact add_le_add (h (fun i=>(v i).re)).1 (h (fun i=>(v i).im)).1
  · rw [form_re_im,norm_re_im,mul_add]
    exact add_le_add (h (fun i=>(v i).re)).2 (h (fun i=>(v i).im)).2

theorem ip_act_eq_form (M : Matrix ι ι ℝ) (hM : ∀ i j,M i j=M j i) (v : ι→ℂ) :
    ip v (act M v) = (form M v v:ℂ) := by
  apply Complex.ext
  · rfl
  · simpa using ip_act_real M hM v

theorem blockPart_symm (B : ι → β) (M : Matrix ι ι ℝ) (h : ∀ i j,M i j=M j i) :
    ∀ i j, blockPart B M i j=blockPart B M j i := by
  intro i j
  unfold blockPart
  rw [h i j]
  simp [eq_comm]

theorem act_sub (A C : Matrix ι ι ℝ) (v : ι→ℂ) :
    act (A-C) v=act A v-act C v := by
  funext i
  simp [act,sub_mul,Finset.sum_sub_distrib]

theorem act_scale (M : Matrix ι ι ℝ) (z : ℂ) (v : ι→ℂ) :
    act M (fun i=>z*v i)=fun i=>z*act M v i := by
  funext i
  simp [act,Finset.mul_sum,mul_left_comm]

theorem ip_scale (v w : ι→ℂ) (z : ℂ) :
    ip v (fun i=>z*w i)=z*ip v w := by
  simp [ip,Finset.mul_sum,mul_left_comm]

theorem ip_add (v w t : ι→ℂ) : ip v (w+t)=ip v w+ip v t := by
  simp [ip,mul_add,Finset.sum_add_distrib]

theorem ip_sub (v w t : ι→ℂ) : ip v (w-t)=ip v w-ip v t := by
  simp [ip,sub_mul,mul_sub,Finset.sum_sub_distrib]

theorem nSq_pos {v : ι→ℂ} (hv : v≠0) : 0<nSq v := by
  have hi : ∃ i,v i≠0 := by
    by_contra! h
    exact hv (funext h)
  obtain ⟨i,hi⟩ := hi
  unfold nSq
  have h := Finset.single_le_sum (f:=fun i=>Complex.normSq (v i))
    (fun j _=>Complex.normSq_nonneg _) (Finset.mem_univ i)
  exact lt_of_lt_of_le (Complex.normSq_pos.mpr hi) h

theorem all_companion_eigenvalues_bounded (a b : ℝ) (ha : -1<a) (hab : a<b) (hb : b<1)
    (B : ι→β) (hcard : 2 ≤ Fintype.card β) (M : Matrix ι ι ℝ)
    (hM : ∀ i j,M i j=M j i)
    (hinterval : ∀ v : ι→ℝ,a*(∑ i,v i^2) ≤ ∑ i,v i*(M.mulVec v i) ∧
        ∑ i,v i*(M.mulVec v i) ≤ b*(∑ i,v i^2))
    (z : ℂ) (p : (ι→ℂ) × (ι→ℂ)) (hp : p≠(0,0))
    (heig : companionC B M p=((fun i=>z*p.1 i),fun i=>z*p.2 i)) :
    ‖z‖ ≤ Q a b (Fintype.card β) := by
  have hc : (2:ℝ) ≤ Fintype.card β := by exact_mod_cast hcard
  let D := blockPart B M
  let v := p.2
  have hp1 : p.1=fun i=>z*v i := congrArg Prod.snd heig
  have hv : v≠0 := by
    intro h
    apply hp
    apply Prod.ext
    · rw [hp1,h]; funext i; simp
    · exact h
  have hn := nSq_pos hv
  have ⟨hlo,hhi⟩ := complex_interval_of_real M a b hinterval
  have ⟨hal,hbl,hg1,hg2⟩ := gram_matrix B M a b hlo hhi v
  let n := nSq v
  let m := form M v v/n
  let d := form D v v/n
  have hma : a≤m := (le_div_iff₀ hn).mpr (hlo v)
  have hmb : m≤b := (div_le_iff₀ hn).mpr (hhi v)
  have hdb : d≤b := (div_le_iff₀ hn).mpr hbl
  have hg1' : m-a ≤ (Fintype.card β:ℝ)*(d-a) := by
    apply le_of_mul_le_mul_right _ hn
    dsimp [m,d,n]
    field_simp [ne_of_gt hn]
    nlinarith
  have hg2' : b-m ≤ (Fintype.card β:ℝ)*(b-d) := by
    apply le_of_mul_le_mul_right _ hn
    dsimp [m,d,n]
    field_simp [ne_of_gt hn]
    nlinarith
  have he : act D (fun i=>z*v i)+act (M-D) v = fun i=>z*(z*v i) := by
    have h := congrArg Prod.fst heig
    change act D p.1+act (M-D) p.2=fun i=>z*p.1 i at h
    rw [hp1] at h
    exact h
  have he' := congrArg (ip v) he
  rw [act_scale,act_sub,ip_add,ip_scale,ip_sub,ip_scale,ip_scale,ip_self,
    ip_act_eq_form M hM,ip_act_eq_form D (blockPart_symm B M hM)] at he'
  have hnc : (n:ℂ) ≠ 0 := by exact_mod_cast (ne_of_gt hn)
  have hroot : z*z = (m:ℂ)+(d:ℂ)*(z-1) := by
    dsimp [m,d]
    push_cast
    apply (mul_right_cancel₀ hnc)
    field_simp [hnc]
    linear_combination -he'
  exact complex_root_upper ha hab hb hc hma hmb hdb hg1' hg2' hroot
end Ortiz

#print axioms Ortiz.form_re_im
#print axioms Ortiz.norm_re_im
#print axioms Ortiz.complex_interval_of_real
#print axioms Ortiz.ip_act_eq_form
#print axioms Ortiz.blockPart_symm
#print axioms Ortiz.act_sub
#print axioms Ortiz.act_scale
#print axioms Ortiz.ip_scale
#print axioms Ortiz.ip_add
#print axioms Ortiz.ip_sub
#print axioms Ortiz.nSq_pos
#print axioms Ortiz.all_companion_eigenvalues_bounded
