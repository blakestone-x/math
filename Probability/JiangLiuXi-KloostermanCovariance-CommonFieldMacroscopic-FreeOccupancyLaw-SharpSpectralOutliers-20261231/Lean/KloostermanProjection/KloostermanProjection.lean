import Mathlib.Tactic
import Mathlib.Algebra.Group.AddChar
import Mathlib.Analysis.Complex.Basic
import Mathlib.LinearAlgebra.Matrix.NonsingularInverse
open scoped BigOperators ComplexConjugate
namespace KloostermanProjection
noncomputable section
variable {F:Type*} [Field F] [Fintype F] [DecidableEq F]
variable {R:Type*} [Field R]
def nz (F:Type*) [Zero F] [Fintype F] [DecidableEq F] : Finset F := Finset.univ.erase 0
omit [Fintype F] [DecidableEq F] in
theorem shift_nontrivial (ψ:AddChar F R) (hψ:ψ≠0) (t:F) (ht:t≠0) :
    ψ.mulShift t≠0 := by
  intro he
  apply hψ
  ext x
  have hh:=DFunLike.congr_fun he (t⁻¹*x)
  simpa [mul_assoc,ht] using hh
theorem shift_sum (ψ:AddChar F R) (hψ:ψ≠0) (t:F) :
    ∑ b:F,ψ (t*b) = if t=0 then (Fintype.card F:R) else 0 := by
  classical
  change ∑ b:F,(ψ.mulShift t) b = _
  rw [AddChar.sum_eq_ite]
  by_cases ht:t=0
  · subst t
    have hh:ψ.mulShift 0=0:=by ext b;simp
    simp [hh]
  · simp [ht,shift_nontrivial ψ hψ t ht]
theorem shift_sum_nz (ψ:AddChar F R) (hψ:ψ≠0) (t:F) :
    ∑ w∈nz F,ψ (t*w) = (if t=0 then (Fintype.card F:R) else 0)-1 := by
  have hh:=Finset.sum_erase_add (Finset.univ:Finset F) (fun w=>ψ (t*w)) (Finset.mem_univ 0)
  simp only [mul_zero,AddChar.map_zero_eq_one] at hh
  rw [shift_sum ψ hψ] at hh
  unfold nz
  linear_combination hh
def raw (ψ:AddChar F R) (a:F) : R := ∑ w∈nz F,ψ (w⁻¹+a*w)
def original (ψ:AddChar F R) (a:F) : R := ∑ u∈nz F,ψ (u+a*u⁻¹)
theorem raw_original (ψ:AddChar F R) (a:F) : raw ψ a=original ψ a := by
  classical
  unfold raw original nz
  apply Finset.sum_bij (fun w _=>w⁻¹)
  · intro w hw
    simp only [Finset.mem_erase,Finset.mem_univ,and_true] at hw ⊢
    exact inv_ne_zero hw
  · intro w _ z _ he
    simpa using congrArg Inv.inv he
  · intro u hu
    simp only [Finset.mem_erase,Finset.mem_univ,and_true] at hu
    exact ⟨u⁻¹,by simp [hu],inv_inv _⟩
  · intro w _;simp
theorem raw_zero (ψ:AddChar F R) (hψ:ψ≠0) : raw ψ 0= -1 := by
  rw [raw_original]
  have h:=shift_sum_nz ψ hψ (1:F)
  simpa [original] using h
theorem raw_row_sum (ψ:AddChar F R) (hψ:ψ≠0) (a:F) :
    ∑ b:F,raw ψ (a+b)=0 := by
  unfold raw
  rw [Finset.sum_comm]
  apply Finset.sum_eq_zero
  intro w hw
  have hne:w≠0:=by simpa [nz] using hw
  calc
    _=∑ b:F,ψ (w⁻¹+a*w)*ψ (w*b):=by
      apply Finset.sum_congr rfl
      intro b _
      rw [←AddChar.map_add_eq_mul]
      congr 1
      ring
    _=ψ (w⁻¹+a*w)*(∑ b:F,ψ (w*b)):=by rw [Finset.mul_sum]
    _=0:=by rw [shift_sum ψ hψ];simp [hne]
def phase (a a' h w:F) : F := w⁻¹+(h-w)⁻¹+(a-a')*w+a'*h
def poleSum (ψ:AddChar F R) (a a' h:F) : R :=
    ∑ w∈(nz F).erase h,ψ (phase a a' h w)
theorem inner_product_sum (ψ:AddChar F R) (hψ:ψ≠0) (a a' h w v:F) :
    ∑ b:F,ψ (w⁻¹+(a+b)*w)*ψ (v⁻¹+(a'+b)*v)*ψ (-h*b) =
      ψ (w⁻¹+v⁻¹+a*w+a'*v)*(if w+v-h=0 then (Fintype.card F:R) else 0) := by
  calc
    _=∑ b:F,ψ (w⁻¹+v⁻¹+a*w+a'*v)*ψ ((w+v-h)*b):=by
      apply Finset.sum_congr rfl
      intro b _
      rw [←AddChar.map_add_eq_mul,←AddChar.map_add_eq_mul,←AddChar.map_add_eq_mul]
      congr 1
      ring
    _=_:=by rw [←Finset.mul_sum,shift_sum ψ hψ]
theorem filter_second (ψ:AddChar F R) (a a' h w:F) :
    (∑ v∈nz F,ψ (w⁻¹+v⁻¹+a*w+a'*v)*(if w+v-h=0 then (Fintype.card F:R) else 0)) =
      if w=h then 0 else (Fintype.card F:R)*ψ (phase a a' h w) := by
  classical
  by_cases hw:w=h
  · subst w
    rw [if_pos rfl]
    apply Finset.sum_eq_zero
    intro v hv
    have hne:v≠0:=by simpa [nz] using hv
    simp [hne]
  · rw [if_neg hw]
    rw [Finset.sum_eq_single (h-w)]
    · have he:w+(h-w)-h=0:=by ring
      rw [if_pos he]
      unfold phase
      rw [mul_comm]
      congr 2
      ring
    · intro v hv hne
      have he:w+v-h≠0:=by intro hh;apply hne;linear_combination hh
      simp [he]
    · intro hn
      exfalso
      apply hn
      simp [nz,sub_ne_zero.mpr (Ne.symm hw)]
theorem two_product_fourier (ψ:AddChar F R) (hψ:ψ≠0) (a a' h:F) :
    ∑ b:F,raw ψ (a+b)*raw ψ (a'+b)*ψ (-h*b) =
      (Fintype.card F:R)*poleSum ψ a a' h := by
  unfold raw
  calc
    _=∑ b:F,∑ w∈nz F,∑ v∈nz F,
        ψ (w⁻¹+(a+b)*w)*ψ (v⁻¹+(a'+b)*v)*ψ (-h*b):=by
      apply Finset.sum_congr rfl
      intro b _
      simp only [Finset.sum_mul,Finset.mul_sum]
      rw [Finset.sum_comm]
    _=∑ w∈nz F,∑ v∈nz F,∑ b:F,
        ψ (w⁻¹+(a+b)*w)*ψ (v⁻¹+(a'+b)*v)*ψ (-h*b):=by
      rw [Finset.sum_comm]
      apply Finset.sum_congr rfl
      intro w _
      rw [Finset.sum_comm]
    _=∑ w∈nz F, (if w=h then 0 else (Fintype.card F:R)*ψ (phase a a' h w)):=by
      apply Finset.sum_congr rfl
      intro w _
      simp only [inner_product_sum ψ hψ]
      exact filter_second ψ a a' h w
    _=_:=by
      unfold poleSum
      rw [Finset.mul_sum]
      have he:(nz F).erase h=(nz F).filter (fun w=>w≠h):=by
        ext w;simp [and_comm]
      rw [he,Finset.sum_filter]
      apply Finset.sum_congr rfl
      intro w _
      by_cases hh:w=h <;> simp [hh]
theorem pole_zero (ψ:AddChar F R) (hψ:ψ≠0) (a a':F) :
    poleSum ψ a a' 0=(if a=a' then (Fintype.card F:R) else 0)-1 := by
  unfold poleSum
  have he:(nz F).erase 0=nz F:=Finset.erase_eq_of_notMem (by simp [nz])
  rw [he]
  calc
    _=∑ w∈nz F,ψ ((a-a')*w):=by
      apply Finset.sum_congr rfl
      intro w _
      congr 1
      simp [phase]
    _=_:=by rw [shift_sum_nz ψ hψ];simp [sub_eq_zero]
theorem raw_two_products (ψ:AddChar F R) (hψ:ψ≠0) (a a':F) :
    ∑ b:F,raw ψ (a+b)*raw ψ (a'+b)=
      (Fintype.card F:R)*((if a=a' then (Fintype.card F:R) else 0)-1) := by
  have h:=two_product_fourier ψ hψ a a' 0
  rw [pole_zero ψ hψ] at h
  simpa using h
variable [CharZero R]
def U (ψ:AddChar F R) : Matrix F F R := fun a b=> raw ψ (a+b)/(Fintype.card F:R)
def J : Matrix F F R := fun _ _=>1/(Fintype.card F:R)
def W (ψ:AddChar F R) : Matrix F F R := U ψ+J
omit [DecidableEq F] in
theorem q_ne_zero : (Fintype.card F:R)≠0 := Nat.cast_ne_zero.2 Fintype.card_ne_zero
omit [CharZero R] in
theorem U_symm (ψ:AddChar F R) : (U ψ).transpose=U ψ := by ext i j;simp [U,add_comm]
omit [CharZero R] in
theorem U_rows (ψ:AddChar F R) (hψ:ψ≠0) (a:F) : ∑ b:F,U ψ a b=0 := by
  unfold U
  rw [←Finset.sum_div,raw_row_sum ψ hψ,zero_div]
omit [DecidableEq F] in
theorem J_rows (a:F) : ∑ b:F,(J:Matrix F F R) a b=1 := by
  simp [J,q_ne_zero (F:=F) (R:=R)]
theorem U_gram (ψ:AddChar F R) (hψ:ψ≠0) :
    U ψ*(U ψ).transpose=1-J := by
  ext a c
  rw [Matrix.mul_apply,Matrix.sub_apply,Matrix.one_apply]
  simp only [U,Matrix.transpose_apply,J]
  calc
    _=(∑ b:F,raw ψ (a+b)*raw ψ (c+b))/((Fintype.card F:R)^2):=by
      rw [Finset.sum_div]
      apply Finset.sum_congr rfl
      intro b _
      rw [div_mul_div_comm,pow_two]
    _=_:=by
      rw [raw_two_products ψ hψ]
      by_cases he:a=c <;> simp [he] <;> field_simp [q_ne_zero (F:=F) (R:=R)]
theorem W_orthogonal (ψ:AddChar F R) (hψ:ψ≠0) :
    W ψ*(W ψ).transpose=1 := by
  ext a c
  rw [Matrix.mul_apply,Matrix.one_apply]
  simp only [W,Matrix.add_apply,Matrix.transpose_apply]
  have hu:∑ b:F,U ψ a b*U ψ c b=(if a=c then 1 else 0)-(1/(Fintype.card F:R)):=by
    have hh:=congrFun (congrFun (U_gram ψ hψ) a) c
    simpa [Matrix.mul_apply,Matrix.transpose_apply,Matrix.one_apply,J] using hh
  calc
    _=∑ b:F,(U ψ a b*U ψ c b+U ψ a b*(1/(Fintype.card F:R))+
        (1/(Fintype.card F:R))*U ψ c b+(1/(Fintype.card F:R))^2):=by
      apply Finset.sum_congr rfl
      intro b _
      simp only [J]
      ring
    _=_:=by
      simp only [Finset.sum_add_distrib,←Finset.sum_mul,←Finset.mul_sum,U_rows ψ hψ,
        zero_mul,mul_zero,add_zero,Finset.sum_const,Finset.card_univ,nsmul_eq_mul,hu]
      field_simp [q_ne_zero (F:=F) (R:=R)]
      ring
omit [DecidableEq F] in
theorem char_norm (ψ:AddChar F ℂ) (x:F) : ‖ψ x‖=1 := by
  have hp:ψ x^addOrderOf x=1:=by rw [←AddChar.map_nsmul_eq_pow,addOrderOf_nsmul_eq_zero,AddChar.map_zero_eq_one]
  have hn:‖ψ x‖^addOrderOf x=1:=by simpa only [norm_pow,norm_one] using congrArg norm hp
  have hpos:addOrderOf x≠0:=Nat.ne_of_gt (addOrderOf_pos x)
  rcases lt_trichotomy ‖ψ x‖ 1 with h|h|h
  · have hh:=pow_lt_pow_left₀ h (norm_nonneg _) hpos
    rw [hn,one_pow] at hh
    exact (lt_irrefl _ hh).elim
  · exact h
  · have hh:=pow_lt_pow_left₀ h (by norm_num) hpos
    rw [hn,one_pow] at hh
    exact (lt_irrefl _ hh).elim
omit [DecidableEq F] in
theorem char_conj (ψ:AddChar F ℂ) (x:F) :
    conj (ψ x)=ψ (-x) := by
  rw [AddChar.map_neg_eq_inv,Complex.inv_def,Complex.normSq_eq_norm_sq,char_norm]
  norm_num
theorem raw_conj (ψ:AddChar F ℂ) (a:F) : conj (raw ψ a)=raw ψ a := by
  unfold raw
  rw [map_sum]
  apply Finset.sum_bij (fun w _=> -w)
  · intro w hw
    simpa [nz] using hw
  · intro x _ y _ he
    exact neg_injective he
  · intro w hw
    exact ⟨-w,by simpa [nz] using hw,neg_neg _⟩
  · intro w _
    rw [char_conj]
    congr 1
    simp
    ring
theorem raw_real (ψ:AddChar F ℂ) (a:F) : (↑(raw ψ a).re:ℂ)=raw ψ a :=
  Complex.conj_eq_iff_re.mp (raw_conj ψ a)
def Kreal (ψ:AddChar F ℂ) (a:F) : ℝ :=
    (raw ψ a).re/Real.sqrt (Fintype.card F)
def Ureal (ψ:AddChar F ℂ) : Matrix F F ℝ :=
    fun a b=>Kreal ψ (a+b)/Real.sqrt (Fintype.card F)
def Wreal (ψ:AddChar F ℂ) : Matrix F F ℝ := Ureal ψ+J
theorem Ureal_entry (ψ:AddChar F ℂ) (a b:F) :
    (Ureal ψ a b:ℂ)=U ψ a b := by
  have hq:(Fintype.card F:ℝ)≠0:=q_ne_zero (F:=F) (R:=ℝ)
  have hs:Real.sqrt (Fintype.card F)≠0:=Real.sqrt_ne_zero'.2 (lt_of_le_of_ne (Nat.cast_nonneg _) hq.symm)
  have hsq:(Real.sqrt (Fintype.card F))^2=(Fintype.card F:ℝ):=Real.sq_sqrt (Nat.cast_nonneg _)
  unfold Ureal Kreal U
  change (↑((raw ψ (a+b)).re / Real.sqrt (Fintype.card F) / Real.sqrt (Fintype.card F)):ℂ)=_
  rw [div_div,←pow_two,hsq,Complex.ofReal_div,raw_real]
  norm_cast
theorem Wreal_entry (ψ:AddChar F ℂ) (a b:F) :
    (Wreal ψ a b:ℂ)=W ψ a b := by
  simp only [Wreal,W,Matrix.add_apply,Complex.ofReal_add,Ureal_entry,J,Complex.ofReal_div,
    Complex.ofReal_one,Complex.ofReal_natCast]
theorem Wreal_orthogonal (ψ:AddChar F ℂ) (hψ:ψ≠0) :
    Wreal ψ*(Wreal ψ).transpose=1 := by
  ext a b
  apply Complex.ofReal_injective
  rw [Matrix.mul_apply,Matrix.one_apply,Complex.ofReal_sum]
  simp only [Complex.ofReal_mul,Matrix.transpose_apply,Wreal_entry]
  have h:=congrFun (congrFun (W_orthogonal ψ hψ) a) b
  rw [Matrix.mul_apply,Matrix.one_apply] at h
  by_cases he:a=b <;> simpa [he,Matrix.transpose_apply] using h
omit [CharZero R] in
theorem W_symm (ψ:AddChar F R) : (W ψ).transpose=W ψ := by
  ext a b
  simp [W,U,J,add_comm]
theorem Wreal_symm (ψ:AddChar F ℂ) : (Wreal ψ).transpose=Wreal ψ := by
  ext a b
  apply Complex.ofReal_injective
  simp only [Matrix.transpose_apply,Wreal_entry]
  have hh:=congrFun (congrFun (W_symm ψ) a) b
  simpa [Matrix.transpose_apply] using hh
def columnMask (S:Finset F) : Matrix F F ℝ := Matrix.diagonal fun a=>if a∈S then 1 else 0
def projection (ψ:AddChar F ℂ) (S:Finset F) : Matrix F F ℝ :=
    Wreal ψ * columnMask S * (Wreal ψ).transpose
omit [Field F] in
theorem mask_idempotent (S:Finset F) : columnMask S*columnMask S=columnMask S := by
  unfold columnMask
  rw [Matrix.diagonal_mul_diagonal]
  congr 1
  funext a
  by_cases h:a∈S <;> simp [h]
theorem projection_idempotent (ψ:AddChar F ℂ) (hψ:ψ≠0) (S:Finset F) :
    projection ψ S*projection ψ S=projection ψ S := by
  have hw:=Wreal_orthogonal ψ hψ
  have hs:=Wreal_symm ψ
  have hwt:(Wreal ψ).transpose*Wreal ψ=1:=by rw [hs]; simpa only [hs] using hw
  unfold projection
  calc
    _=Wreal ψ*columnMask S*((Wreal ψ).transpose*Wreal ψ)*columnMask S*(Wreal ψ).transpose:=by
      noncomm_ring
    _=_:=by
      rw [hwt,mul_one,Matrix.mul_assoc (Wreal ψ),mask_idempotent]
theorem projection_symmetric (ψ:AddChar F ℂ) (S:Finset F) :
    (projection ψ S).transpose=projection ψ S := by
  unfold projection columnMask
  simp [Matrix.transpose_mul,Matrix.mul_assoc]
def hat (ψ:AddChar F R) (S:Finset F) (h:F) : R := ∑ x∈S,ψ (h*x)
omit [CharZero R] in
theorem fourier_sum_pair (ψ:AddChar F R) (hψ:ψ≠0) (x y:F) :
    ∑ h:F,ψ (h*x)*ψ (-h*y)=if x=y then (Fintype.card F:R) else 0 := by
  calc
    _=∑ h:F,ψ ((x-y)*h):=by
      apply Finset.sum_congr rfl
      intro h _
      rw [←AddChar.map_add_eq_mul]
      congr 1
      ring
    _=_:=by rw [shift_sum ψ hψ];simp [sub_eq_zero]
theorem fourier_completion (ψ:AddChar F R) (hψ:ψ≠0) (S:Finset F) (g:F→R) :
    ∑ h:F,hat ψ S h*(∑ y:F,g y*ψ (-h*y)) =
      (Fintype.card F:R)*(∑ x∈S,g x) := by
  classical
  calc
    _=∑ h:F,∑ x∈S,∑ y:F,g y*(ψ (h*x)*ψ (-h*y)):=by
      apply Finset.sum_congr rfl
      intro h _
      unfold hat
      rw [Finset.sum_mul]
      apply Finset.sum_congr rfl
      intro x _
      rw [Finset.mul_sum]
      apply Finset.sum_congr rfl
      intro y _
      ring
    _=∑ x∈S,∑ y:F,∑ h:F,g y*(ψ (h*x)*ψ (-h*y)):=by
      rw [Finset.sum_comm]
      exact Finset.sum_congr rfl (fun x _=>Finset.sum_comm)
    _=∑ x∈S,∑ y:F,g y*(if x=y then (Fintype.card F:R) else 0):=by
      apply Finset.sum_congr rfl
      intro x _
      apply Finset.sum_congr rfl
      intro y _
      rw [←Finset.mul_sum,fourier_sum_pair ψ hψ]
    _=_:=by
      rw [Finset.mul_sum]
      apply Finset.sum_congr rfl
      intro x _
      rw [Finset.sum_eq_single x]
      · simp [mul_comm]
      · intro y _ hy
        simp [Ne.symm hy]
      · simp
theorem completed_two_products (ψ:AddChar F R) (hψ:ψ≠0) (S:Finset F) (a a':F) :
    ∑ x∈S,raw ψ (a+x)*raw ψ (a'+x)=∑ h:F,hat ψ S h*poleSum ψ a a' h := by
  have hh:=fourier_completion ψ hψ S (fun x=>raw ψ (a+x)*raw ψ (a'+x))
  simp only [two_product_fourier ψ hψ] at hh
  have hl:(∑ h:F,hat ψ S h*((Fintype.card F:R)*poleSum ψ a a' h))=
      (Fintype.card F:R)*(∑ h:F,hat ψ S h*poleSum ψ a a' h):=by
    rw [Finset.mul_sum]
    exact Finset.sum_congr rfl (fun h _=>by ring)
  rw [hl] at hh
  exact (mul_left_cancel₀ (q_ne_zero (F:=F) (R:=R)) hh).symm
theorem completed_error (ψ:AddChar F R) (hψ:ψ≠0) (S:Finset F) (a a':F) :
    (∑ x∈S,raw ψ (a+x)*raw ψ (a'+x))-
      (S.card:R)*((if a=a' then (Fintype.card F:R) else 0)-1)=
        ∑ h∈nz F,hat ψ S h*poleSum ψ a a' h := by
  rw [completed_two_products ψ hψ]
  have hh:=Finset.sum_erase_add Finset.univ (fun h=>hat ψ S h*poleSum ψ a a' h) (Finset.mem_univ 0)
  have hz:hat ψ S 0=(S.card:R):=by simp [hat]
  simp only [] at hh
  rw [hz,pole_zero ψ hψ] at hh
  unfold nz
  linear_combination -hh
theorem completed_error_norm (ψ:AddChar F ℂ) (hψ:ψ≠0) (S:Finset F) (a a':F) (B:ℝ)
    (hB:∀ h≠0,‖poleSum ψ a a' h‖≤B) :
    ‖(∑ x∈S,raw ψ (a+x)*raw ψ (a'+x))-
        (S.card:ℂ)*((if a=a' then (Fintype.card F:ℂ) else 0)-1)‖ ≤
      B*(∑ h∈nz F,‖hat ψ S h‖) := by
  rw [completed_error ψ hψ]
  calc
    _≤∑ h∈nz F,‖hat ψ S h*poleSum ψ a a' h‖:=norm_sum_le _ _
    _≤∑ h∈nz F,B*‖hat ψ S h‖:=by
      apply Finset.sum_le_sum
      intro h hh
      rw [norm_mul,mul_comm B]
      exact mul_le_mul_of_nonneg_left (hB h (by simpa [nz] using hh)) (norm_nonneg _)
    _=_:=by rw [Finset.mul_sum]
theorem projection_entry (ψ:AddChar F ℂ) (S:Finset F) (a c:F) :
    projection ψ S a c=∑ b∈S,Wreal ψ a b*Wreal ψ c b := by
  unfold projection columnMask
  rw [Matrix.mul_apply]
  simp only [Matrix.mul_diagonal,Matrix.transpose_apply]
  calc
    _=∑ b:F,if b∈S then Wreal ψ a b*Wreal ψ c b else 0:=by
      apply Finset.sum_congr rfl
      intro b _
      by_cases hb:b∈S <;> simp [hb]
    _=_:=by rw [←Finset.sum_filter];congr 1;ext b;simp
theorem W_entry (ψ:AddChar F R) (a b:F) :
    W ψ a b=(raw ψ (a+b)+1)/(Fintype.card F:R) := by
  simp only [W,Matrix.add_apply,U,J]
  ring
theorem exact_centered_projection (ψ:AddChar F ℂ) (hψ:ψ≠0) (S:Finset F) (a c:F) :
    (↑(projection ψ S a c):ℂ)-(S.card:ℂ)/(Fintype.card F:ℂ)*(if a=c then 1 else 0) =
      ((∑ h∈nz F,hat ψ S h*poleSum ψ a c h)+
        (∑ b∈S,raw ψ (a+b))+(∑ b∈S,raw ψ (c+b)))/((Fintype.card F:ℂ)^2) := by
  rw [projection_entry,Complex.ofReal_sum]
  simp only [Complex.ofReal_mul,Wreal_entry,W_entry]
  have he:(∑ b∈S,(raw ψ (a+b)+1)/(Fintype.card F:ℂ)*((raw ψ (c+b)+1)/(Fintype.card F:ℂ))) =
      ((∑ b∈S,raw ψ (a+b)*raw ψ (c+b))+(∑ b∈S,raw ψ (a+b))+
        (∑ b∈S,raw ψ (c+b))+(S.card:ℂ))/((Fintype.card F:ℂ)^2):=by
    calc
      _=∑ b∈S,(raw ψ (a+b)*raw ψ (c+b)+raw ψ (a+b)+raw ψ (c+b)+1)/((Fintype.card F:ℂ)^2):=by
        apply Finset.sum_congr rfl
        intro b _
        rw [div_mul_div_comm,pow_two]
        congr 1
        ring
      _=_:=by
        rw [←Finset.sum_div]
        simp [Finset.sum_add_distrib]
  rw [he]
  have hh:=completed_error ψ hψ S a c
  have hd:(if a=c then (Fintype.card F:ℂ) else 0)=(Fintype.card F:ℂ)*(if a=c then 1 else 0):=by
    split_ifs <;> simp
  rw [hd] at hh
  field_simp [q_ne_zero (F:=F) (R:=ℂ)]
  linear_combination hh
theorem centered_projection_bound (ψ:AddChar F ℂ) (hψ:ψ≠0) (S:Finset F) (a c:F) (A B:ℝ)
    (hA:∀ x,‖raw ψ x‖≤A) (hB:∀ h≠0,‖poleSum ψ a c h‖≤B) :
    ‖(↑(projection ψ S a c):ℂ)-(S.card:ℂ)/(Fintype.card F:ℂ)*(if a=c then 1 else 0)‖≤
      (B*(∑ h∈nz F,‖hat ψ S h‖)+2*(S.card:ℝ)*A)/((Fintype.card F:ℝ)^2) := by
  rw [exact_centered_projection ψ hψ,norm_div,norm_pow,Complex.norm_natCast]
  apply div_le_div_of_nonneg_right _ (sq_nonneg _)
  have hp:‖∑ h∈nz F,hat ψ S h*poleSum ψ a c h‖≤B*(∑ h∈nz F,‖hat ψ S h‖):=by
    rw [←completed_error ψ hψ]
    exact completed_error_norm ψ hψ S a c B hB
  have hl:∀ i:F,‖∑ b∈S,raw ψ (i+b)‖≤(S.card:ℝ)*A:=by
    intro i
    calc
      _≤∑ b∈S,‖raw ψ (i+b)‖:=norm_sum_le _ _
      _≤∑ _b∈S,A:=Finset.sum_le_sum (fun b _=>hA (i+b))
      _=_:=by simp
  have h1:=norm_add_le (∑ h∈nz F,hat ψ S h*poleSum ψ a c h) (∑ b∈S,raw ψ (a+b))
  have h2:=norm_add_le ((∑ h∈nz F,hat ψ S h*poleSum ψ a c h)+(∑ b∈S,raw ψ (a+b)))
    (∑ b∈S,raw ψ (c+b))
  linarith [hl a,hl c]
def wiener (ψ:AddChar F ℂ) (S:Finset F) : ℝ :=
    (∑ h:F,‖hat ψ S h‖)/(Fintype.card F:ℝ)
theorem wiener_projection_bound (ψ:AddChar F ℂ) (hψ:ψ≠0) (S:Finset F) (a c:F) (C:ℝ)
    (hC:0≤C) (hA:∀ x,‖raw ψ x‖≤2*Real.sqrt (Fintype.card F))
    (hB:∀ h≠0,‖poleSum ψ a c h‖≤C*Real.sqrt (Fintype.card F)) :
    ‖(↑(projection ψ S a c):ℂ)-(S.card:ℂ)/(Fintype.card F:ℂ)*(if a=c then 1 else 0)‖≤
      (C*wiener ψ S+4)/Real.sqrt (Fintype.card F) := by
  have hq:(0:ℝ)<(Fintype.card F:ℝ):=Nat.cast_pos.2 Fintype.card_pos
  have hs:0<Real.sqrt (Fintype.card F):=Real.sqrt_pos.2 hq
  have hsq:(Real.sqrt (Fintype.card F))^2=(Fintype.card F:ℝ):=Real.sq_sqrt hq.le
  have hN:(S.card:ℝ)≤(Fintype.card F:ℝ):=by exact_mod_cast Finset.card_le_univ S
  have hsum:(∑ h∈nz F,‖hat ψ S h‖)≤∑ h:F,‖hat ψ S h‖:=by
    apply Finset.sum_le_sum_of_subset_of_nonneg (Finset.subset_univ _)
    intros;exact norm_nonneg _
  calc
    _≤((C*Real.sqrt (Fintype.card F))*(∑ h∈nz F,‖hat ψ S h‖)+2*(S.card:ℝ)*(2*Real.sqrt (Fintype.card F)))/((Fintype.card F:ℝ)^2):=
      centered_projection_bound ψ hψ S a c _ _ hA hB
    _≤((C*Real.sqrt (Fintype.card F))*(∑ h:F,‖hat ψ S h‖)+2*(Fintype.card F:ℝ)*(2*Real.sqrt (Fintype.card F)))/((Fintype.card F:ℝ)^2):=by
      apply div_le_div_of_nonneg_right _ (sq_nonneg _)
      gcongr
    _=_:=by
      unfold wiener
      rw [←hsq,Real.sqrt_sq hs.le]
      field_simp [hs.ne']
      ring
end
end KloostermanProjection
#print axioms KloostermanProjection.shift_nontrivial
#print axioms KloostermanProjection.shift_sum
#print axioms KloostermanProjection.shift_sum_nz
#print axioms KloostermanProjection.raw_original
#print axioms KloostermanProjection.raw_zero
#print axioms KloostermanProjection.raw_row_sum
#print axioms KloostermanProjection.inner_product_sum
#print axioms KloostermanProjection.filter_second
#print axioms KloostermanProjection.two_product_fourier
#print axioms KloostermanProjection.pole_zero
#print axioms KloostermanProjection.raw_two_products
#print axioms KloostermanProjection.q_ne_zero
#print axioms KloostermanProjection.U_symm
#print axioms KloostermanProjection.U_rows
#print axioms KloostermanProjection.J_rows
#print axioms KloostermanProjection.U_gram
#print axioms KloostermanProjection.W_orthogonal
#print axioms KloostermanProjection.char_norm
#print axioms KloostermanProjection.char_conj
#print axioms KloostermanProjection.raw_conj
#print axioms KloostermanProjection.raw_real
#print axioms KloostermanProjection.Ureal_entry
#print axioms KloostermanProjection.Wreal_entry
#print axioms KloostermanProjection.Wreal_orthogonal
#print axioms KloostermanProjection.W_symm
#print axioms KloostermanProjection.Wreal_symm
#print axioms KloostermanProjection.mask_idempotent
#print axioms KloostermanProjection.projection_idempotent
#print axioms KloostermanProjection.projection_symmetric
#print axioms KloostermanProjection.fourier_sum_pair
#print axioms KloostermanProjection.fourier_completion
#print axioms KloostermanProjection.completed_two_products
#print axioms KloostermanProjection.completed_error
#print axioms KloostermanProjection.completed_error_norm
#print axioms KloostermanProjection.projection_entry
#print axioms KloostermanProjection.W_entry
#print axioms KloostermanProjection.exact_centered_projection
#print axioms KloostermanProjection.centered_projection_bound
#print axioms KloostermanProjection.wiener_projection_bound
