import Suleimanova
import Mathlib.Analysis.Fourier.ZMod
import Mathlib.Analysis.Matrix.Order
import Mathlib.Tactic

noncomputable section
open scoped BigOperators
namespace SuleimanovaFourier
open ZMod Complex

variable {m : ℕ} [NeZero m]

def fc (k j : ZMod m) : ℝ := (stdAddChar (k*j)).re
def fs (k j : ZMod m) : ℝ := (stdAddChar (k*j)).im

theorem char_sum (t : ZMod m) :
    (∑ j : ZMod m, stdAddChar (t*j)) = if t=0 then (m:ℂ) else 0 := by
  split_ifs with h
  · simp [h,ZMod.card]
  · exact AddChar.sum_eq_zero_of_ne_one (ZMod.isPrimitive_stdAddChar m h)

theorem fc_sum (t : ZMod m) :
    (∑ j, fc t j) = if t=0 then (m:ℝ) else 0 := by
  have h := congrArg Complex.re (char_sum t)
  simp only [Complex.re_sum] at h
  split_ifs at h ⊢ <;> simpa [fc] using h

theorem fs_sum (t : ZMod m) : (∑ j, fs t j)=0 := by
  have h := congrArg Complex.im (char_sum t)
  simp only [Complex.im_sum] at h
  split_ifs at h <;> simpa [fs] using h

theorem fc_zero (j : ZMod m) : fc 0 j=1 := by simp [fc]
theorem fs_zero (j : ZMod m) : fs 0 j=0 := by simp [fs]

theorem char_neg (t : ZMod m) : stdAddChar (-t) = star (stdAddChar t) := by
  rw [stdAddChar_apply,stdAddChar_apply,AddChar.map_neg_eq_inv,Circle.coe_inv_eq_conj]
  rfl

theorem fc_neg (k j : ZMod m) : fc (-k) j=fc k j := by
  simp [fc,neg_mul,char_neg]

theorem fs_neg (k j : ZMod m) : fs (-k) j= -fs k j := by
  simp [fs,neg_mul,char_neg]

theorem fc_sq_add_fs_sq (k j : ZMod m) : (fc k j)^2+(fs k j)^2=1 := by
  have h := Circle.normSq_coe (ZMod.toCircle (k*j))
  rw [← stdAddChar_apply,Complex.normSq_apply] at h
  dsimp [fc,fs]
  simpa [pow_two] using h

theorem fc_add (k l j : ZMod m) :
    fc (k+l) j=fc k j*fc l j-fs k j*fs l j := by
  simp [fc,fs,add_mul,AddChar.map_add_eq_mul,Complex.mul_re]

theorem fs_add (k l j : ZMod m) :
    fs (k+l) j=fc k j*fs l j+fs k j*fc l j := by
  simp [fc,fs,add_mul,AddChar.map_add_eq_mul,Complex.mul_im]

theorem fc_sub (k l j : ZMod m) :
    fc (k-l) j=fc k j*fc l j+fs k j*fs l j := by
  rw [sub_eq_add_neg,fc_add,fc_neg,fs_neg]
  ring

theorem fs_sub (k l j : ZMod m) :
    fs (k-l) j= -fc k j*fs l j+fs k j*fc l j := by
  rw [sub_eq_add_neg,fs_add,fc_neg,fs_neg]
  ring

theorem fc_fc (k l : ZMod m) :
    (∑ j, fc k j * fc l j)=
      ((if k+l=0 then (m:ℝ) else 0)+(if k-l=0 then (m:ℝ) else 0))/2 := by
  have he (j : ZMod m) : fc k j*fc l j=(fc (k+l) j+fc (k-l) j)/2 := by
    rw [fc_add,fc_sub]
    ring
  simp_rw [he]
  rw [← Finset.sum_div,Finset.sum_add_distrib,fc_sum,fc_sum]

theorem fs_fs (k l : ZMod m) :
    (∑ j, fs k j*fs l j)=
      ((if k-l=0 then (m:ℝ) else 0)-(if k+l=0 then (m:ℝ) else 0))/2 := by
  have he (j : ZMod m) : fs k j*fs l j=(fc (k-l) j-fc (k+l) j)/2 := by
    rw [fc_add,fc_sub]
    ring
  simp_rw [he]
  rw [← Finset.sum_div,Finset.sum_sub_distrib,fc_sum,fc_sum]

theorem fc_fs (k l : ZMod m) : (∑ j, fc k j*fs l j)=0 := by
  have he (j : ZMod m) : fc k j*fs l j=(fs (k+l) j-fs (k-l) j)/2 := by
    rw [fs_add,fs_sub]
    ring
  simp_rw [he]
  rw [← Finset.sum_div,Finset.sum_sub_distrib,fs_sum,fs_sum]
  simp

def cosCol (k : ZMod m) : ZMod m → ℝ :=
  fun j => Real.sqrt ((if k+k=0 then 1 else 2)/(m:ℝ))*fc k j

def sinCol (k : ZMod m) : ZMod m → ℝ :=
  fun j => Real.sqrt (2/(m:ℝ))*fs k j

theorem mpos : (0:ℝ)<m := by exact_mod_cast (NeZero.pos m)

theorem cosCol_norm (k : ZMod m) : ∑ j, (cosCol k j)^2=1 := by
  simp only [cosCol,mul_pow,← Finset.mul_sum]
  rw [Real.sq_sqrt (by split_ifs <;> positivity)]
  simp_rw [pow_two]
  rw [fc_fc,sub_self,if_pos rfl]
  split_ifs <;> field_simp [(mpos (m:=m)).ne'] <;> ring

theorem sinCol_norm (k : ZMod m) (h : k+k≠0) : ∑ j, (sinCol k j)^2=1 := by
  simp only [sinCol,mul_pow,← Finset.mul_sum]
  rw [Real.sq_sqrt (by positivity)]
  simp_rw [pow_two]
  rw [fs_fs,sub_self,if_pos rfl,if_neg h]
  field_simp [(mpos (m:=m)).ne']
  ring

theorem cosCol_orth (k l : ZMod m) (h1 : k+l≠0) (h2 : k-l≠0) :
    (∑ j, cosCol k j*cosCol l j)=0 := by
  have he (j : ZMod m) : cosCol k j*cosCol l j =
      (Real.sqrt ((if k+k=0 then 1 else 2)/(m:ℝ))*Real.sqrt ((if l+l=0 then 1 else 2)/(m:ℝ)))*
        (fc k j*fc l j) := by simp [cosCol]; ring
  simp_rw [he]
  rw [← Finset.mul_sum,fc_fc,if_neg h1,if_neg h2]
  norm_num

theorem sinCol_orth (k l : ZMod m) (h1 : k+l≠0) (h2 : k-l≠0) :
    (∑ j, sinCol k j*sinCol l j)=0 := by
  have he (j : ZMod m) : sinCol k j*sinCol l j =
      (Real.sqrt (2/(m:ℝ))*Real.sqrt (2/(m:ℝ)))*(fs k j*fs l j) := by simp [sinCol]; ring
  simp_rw [he]
  rw [← Finset.mul_sum,fs_fs,if_neg h1,if_neg h2]
  norm_num

theorem cos_sin_orth (k l : ZMod m) : (∑ j, cosCol k j*sinCol l j)=0 := by
  have he (j : ZMod m) : cosCol k j*sinCol l j =
      (Real.sqrt ((if k+k=0 then 1 else 2)/(m:ℝ))*Real.sqrt (2/(m:ℝ)))*(fc k j*fs l j) := by
    simp [cosCol,sinCol]
    ring
  simp_rw [he]
  rw [← Finset.mul_sum,fc_fs,mul_zero]

theorem cosCol_constant (j : ZMod m) : cosCol 0 j=Real.sqrt (1/(m:ℝ)) := by
  simp [cosCol,fc_zero]

theorem cosCol_flat (k : ZMod m) (hk : k+k=0) (j : ZMod m) :
    (cosCol k j)^2=1/(m:ℝ) := by
  have he : -k=k := by
    calc -k = -k+(k+k) := by rw [hk,add_zero]
         _ = k := by abel
  have hs := fs_neg k j
  rw [he] at hs
  have hz : fs k j=0 := by linarith
  have hc := fc_sq_add_fs_sq k j
  rw [hz] at hc
  rw [cosCol,if_pos hk,mul_pow,Real.sq_sqrt (by positivity)]
  have hc' : (fc k j)^2=1 := by linarith
  rw [hc',mul_one]

abbrev Idx (r e : ℕ) := Fin (e+1) ⊕ (Fin r ⊕ Fin r)

def pairFreq (k : Fin r) : ZMod m := ((k.val+1:ℕ):ZMod m)
def singleFreq (r : ℕ) (i : Fin (e+1)) : ZMod m := ((i.val*(r+1):ℕ):ZMod m)

def col (r e : ℕ) : Idx r e → ZMod m → ℝ
  | Sum.inl i => cosCol (singleFreq r i)
  | Sum.inr (Sum.inl k) => cosCol (pairFreq k)
  | Sum.inr (Sum.inr k) => sinCol (pairFreq k)

omit [NeZero m] in
theorem natCast_ne_zero_of_bounds (t : ℕ) (ht : 0<t) (htm : t<m) :
    (t:ZMod m)≠0 := by
  intro h
  have he := congrArg ZMod.val h
  rw [ZMod.val_natCast_of_lt htm,ZMod.val_zero] at he
  omega

omit [NeZero m] in
theorem natCast_sub_ne_zero (a b : ℕ) (ha : a<m) (hb : b<m) (h : a≠b) :
    (a:ZMod m)-(b:ZMod m)≠0 := by
  intro hz
  have he := congrArg ZMod.val (sub_eq_zero.mp hz)
  rw [ZMod.val_natCast_of_lt ha,ZMod.val_natCast_of_lt hb] at he
  exact h he

omit [NeZero m] in
theorem pair_sum_ne_zero (r e : ℕ) (hm : m=2*r+1+e) (k l : Fin r) :
    pairFreq (m:=m) k+pairFreq l≠0 := by
  rw [pairFreq,pairFreq,← Nat.cast_add]
  apply natCast_ne_zero_of_bounds
  · omega
  · omega

omit [NeZero m] in
theorem pair_sub_ne_zero (r e : ℕ) (hm : m=2*r+1+e) (k l : Fin r) (h : k≠l) :
    pairFreq (m:=m) k-pairFreq l≠0 := by
  rw [pairFreq,pairFreq]
  apply natCast_sub_ne_zero
  · omega
  · omega
  · intro he
    apply h
    apply Fin.ext
    omega

omit [NeZero m] in
theorem single_self_zero (r e : ℕ) (hm : m=2*r+1+e) (he : e≤1) (i : Fin (e+1)) :
    singleFreq (m:=m) r i+singleFreq r i=0 := by
  have hi : i.val=0 ∨ i.val=1 := by omega
  rcases hi with hi|hi
  · simp [singleFreq,hi]
  · have he1 : e=1 := by omega
    have hsum : i.val*(r+1)+i.val*(r+1)=m := by simp [hi,hm,he1]; omega
    simp only [singleFreq,← Nat.cast_add,hsum,ZMod.natCast_self]

omit [NeZero m] in
theorem single_pair_sum_ne_zero (r e : ℕ) (hm : m=2*r+1+e) (he : e≤1)
    (i : Fin (e+1)) (k : Fin r) :
    singleFreq (m:=m) r i+pairFreq k≠0 := by
  rw [singleFreq,pairFreq,← Nat.cast_add]
  apply natCast_ne_zero_of_bounds
  · omega
  · have hi : i.val=0 ∨ i.val=1 := by omega
    rcases hi with hi|hi
    · simp [hi]; omega
    · have he1 : e=1 := by omega
      simp [hi,he1] at *
      omega

omit [NeZero m] in
theorem single_pair_sub_ne_zero (r e : ℕ) (hm : m=2*r+1+e) (he : e≤1)
    (i : Fin (e+1)) (k : Fin r) :
    singleFreq (m:=m) r i-pairFreq k≠0 := by
  rw [singleFreq,pairFreq]
  apply natCast_sub_ne_zero
  · have hi : i.val=0 ∨ i.val=1 := by omega
    rcases hi with hi|hi <;> (simp [hi]; omega)
  · omega
  · have hi : i.val=0 ∨ i.val=1 := by omega
    rcases hi with hi|hi
    · simp [hi]
    · simp [hi]; omega

omit [NeZero m] in
theorem single_sum_ne_zero (r e : ℕ) (hm : m=2*r+1+e) (he : e≤1)
    (i j : Fin (e+1)) (h : i≠j) :
    singleFreq (m:=m) r i+singleFreq r j≠0 := by
  have hij : i.val≠j.val := fun h' => h (Fin.ext h')
  have hi : i.val=0 ∨ i.val=1 := by omega
  have hj : j.val=0 ∨ j.val=1 := by omega
  rw [singleFreq,singleFreq,← Nat.cast_add]
  apply natCast_ne_zero_of_bounds <;> rcases hi with hi|hi <;> rcases hj with hj|hj <;>
    simp [hi,hj] at * <;> omega

omit [NeZero m] in
theorem single_sub_ne_zero (r e : ℕ) (hm : m=2*r+1+e) (he : e≤1)
    (i j : Fin (e+1)) (h : i≠j) :
    singleFreq (m:=m) r i-singleFreq r j≠0 := by
  have hij : i.val≠j.val := fun h' => h (Fin.ext h')
  have hi : i.val=0 ∨ i.val=1 := by omega
  have hj : j.val=0 ∨ j.val=1 := by omega
  rw [singleFreq,singleFreq]
  apply natCast_sub_ne_zero <;> rcases hi with hi|hi <;> rcases hj with hj|hj <;>
    simp [hi,hj] at * <;> omega

theorem col_norm (r e : ℕ) (hm : m=2*r+1+e) (i : Idx r e) :
    (∑ j, (col (m:=m) r e i j)^2)=1 := by
  rcases i with i|(i|i)
  · exact cosCol_norm _
  · exact cosCol_norm _
  · exact sinCol_norm _ (pair_sum_ne_zero r e hm i i)

theorem col_orth (r e : ℕ) (hm : m=2*r+1+e) (he : e≤1) (i j : Idx r e)
    (h : i≠j) : (∑ t, col (m:=m) r e i t*col r e j t)=0 := by
  rcases i with i|(i|i) <;> rcases j with j|(j|j)
  · exact cosCol_orth _ _ (single_sum_ne_zero r e hm he i j (by aesop))
      (single_sub_ne_zero r e hm he i j (by aesop))
  · exact cosCol_orth _ _ (single_pair_sum_ne_zero r e hm he i j)
      (single_pair_sub_ne_zero r e hm he i j)
  · exact cos_sin_orth _ _
  · change (∑ t, cosCol (pairFreq i) t*cosCol (singleFreq r j) t)=0
    simp_rw [mul_comm (cosCol (pairFreq (m:=m) i) _)]
    exact cosCol_orth _ _ (single_pair_sum_ne_zero r e hm he j i)
      (single_pair_sub_ne_zero r e hm he j i)
  · exact cosCol_orth _ _ (pair_sum_ne_zero r e hm i j) (pair_sub_ne_zero r e hm i j (by aesop))
  · exact cos_sin_orth _ _
  · change (∑ t, sinCol (pairFreq i) t*cosCol (singleFreq r j) t)=0
    simp_rw [mul_comm (sinCol (pairFreq (m:=m) i) _)]
    exact cos_sin_orth _ _
  · change (∑ t, sinCol (pairFreq i) t*cosCol (pairFreq j) t)=0
    simp_rw [mul_comm (sinCol (pairFreq (m:=m) i) _)]
    exact cos_sin_orth _ _
  · exact sinCol_orth _ _ (pair_sum_ne_zero r e hm i j) (pair_sub_ne_zero r e hm i j (by aesop))

section Matrix
open Matrix

def F (r e : ℕ) : Matrix (ZMod m) (Idx r e) ℝ := fun j k => col r e k j

omit [NeZero m] in
theorem idx_card (r e : ℕ) (hm : m=2*r+1+e) :
    Fintype.card (Idx r e)=m := by
  simp [Idx]
  omega

theorem F_gram (r e : ℕ) (hm : m=2*r+1+e) (he : e≤1) :
    (F (m:=m) r e)ᵀ * F (m:=m) r e=1 := by
  ext i j
  simp only [Matrix.mul_apply,Matrix.transpose_apply,F,Matrix.one_apply]
  by_cases hij : i=j
  · subst j
    rw [if_pos rfl]
    simp_rw [← pow_two]
    exact col_norm r e hm i
  · rw [if_neg hij]
    exact col_orth r e hm he i j hij

theorem F_row_gram (r e : ℕ) (hm : m=2*r+1+e) (he : e≤1) :
    (F (m:=m) r e)* (F (m:=m) r e)ᵀ=1 := by
  have hc : Fintype.card (Idx r e)=Fintype.card (ZMod m) := by rw [idx_card r e hm,ZMod.card]
  exact (Matrix.mul_eq_one_comm_of_card_eq (Idx r e) (ZMod m) ℝ (A:=(F (m:=m) r e)ᵀ) (B:=F r e) hc).mp (F_gram r e hm he)

def C (w : Idx r e → ℝ) : Matrix (ZMod m) (ZMod m) ℝ :=
  F r e * Matrix.diagonal w * (F r e)ᵀ

theorem C_psd (w : Idx r e → ℝ) (hw : ∀ i, 0≤w i) : (C (m:=m) w).PosSemidef := by
  have h := Matrix.PosSemidef.diagonal (d:=w) (show 0≤w from hw)
  have h' := h.conjTranspose_mul_mul_same ((F (m:=m) r e)ᵀ)
  simpa [C] using h'

theorem C_charpoly (r e : ℕ) (hm : m=2*r+1+e) (he : e≤1) (w : Idx r e → ℝ) :
    (C (m:=m) w).charpoly=∏ i, (Polynomial.X-Polynomial.C (w i)) := by
  unfold C
  have hc : Fintype.card (Idx r e) = Fintype.card (ZMod m) := by rw [idx_card r e hm,ZMod.card]
  rw [Matrix.charpoly_mul_comm_of_le _ _ hc.le,hc,Nat.sub_self,pow_zero,one_mul,
    ← Matrix.mul_assoc,F_gram r e hm he,one_mul,Matrix.charpoly_diagonal]

theorem C_eigen (r e : ℕ) (hm : m=2*r+1+e) (he : e≤1) (w : Idx r e → ℝ) (i : Idx r e) :
    C (m:=m) w *ᵥ col r e i = w i • col r e i := by
  have h : C (m:=m) w * F r e = F r e * Matrix.diagonal w := by
    rw [C,Matrix.mul_assoc (F r e * Matrix.diagonal w),F_gram r e hm he,Matrix.mul_one]
  funext j
  have hj := congrArg (fun M : Matrix (ZMod m) (Idx r e) ℝ => M j i) h
  change (C (m:=m) w * F (m:=m) r e) j i = (F (m:=m) r e * Matrix.diagonal w) j i at hj
  rw [Matrix.mul_diagonal] at hj
  simpa only [Matrix.mul_apply,Matrix.mulVec,dotProduct,F,Pi.smul_apply,smul_eq_mul,mul_comm] using hj

def constIndex (r e : ℕ) : Idx r e := Sum.inl ⟨0,by omega⟩

theorem const_col (r e : ℕ) : col (m:=m) r e (constIndex r e) =
    fun _ => Real.sqrt (1/(m:ℝ)) := by
  funext j
  simp [col,constIndex,singleFreq,cosCol_constant]

theorem C_kernel (r e : ℕ) (hm : m=2*r+1+e) (he : e≤1) (w : Idx r e → ℝ)
    (h0 : w (constIndex r e)=0) :
    C (m:=m) w *ᵥ (fun _ => (1:ℝ))=0 := by
  have hc := C_eigen r e hm he w (constIndex r e)
  rw [h0,zero_smul,const_col] at hc
  have h : (fun _ : ZMod m => Real.sqrt (1/(m:ℝ))) =
      Real.sqrt (1/(m:ℝ)) • (fun _ => (1:ℝ)) := by funext j; simp
  rw [h,Matrix.mulVec_smul] at hc
  have hp : 0<Real.sqrt (1/(m:ℝ)) := Real.sqrt_pos.2 (div_pos one_pos (mpos (m:=m)))
  exact (smul_eq_zero.mp hc).resolve_left hp.ne'

theorem C_diag (w : Idx r e → ℝ) (j : ZMod m) :
    C w j j = ∑ i, w i*(col r e i j)^2 := by
  rw [C,Matrix.mul_apply]
  simp only [Matrix.mul_diagonal,Matrix.transpose_apply,F,pow_two]
  apply Finset.sum_congr rfl
  intro i hi
  ring

theorem pairCol_sq (r e : ℕ) (hm : m=2*r+1+e) (k : Fin r) (j : ZMod m) :
    (cosCol (pairFreq k) j)^2 = 2/(m:ℝ)*(fc (pairFreq k) j)^2 ∧
    (sinCol (pairFreq k) j)^2 = 2/(m:ℝ)*(fs (pairFreq k) j)^2 := by
  simp only [cosCol,sinCol,pair_sum_ne_zero r e hm k k,if_false,mul_pow]
  rw [Real.sq_sqrt (by positivity : 0≤2/(m:ℝ))]
  exact ⟨rfl,rfl⟩

theorem pair_col_deviation (r e : ℕ) (hm : m=2*r+1+e) (k : Fin r) (j : ZMod m)
    (a b : ℝ) (hab : b≤a) :
    |a*(cosCol (pairFreq k) j)^2+b*(sinCol (pairFreq k) j)^2-(a+b)/(m:ℝ)| ≤
      (a-b)/(m:ℝ) := by
  obtain ⟨hc,hs⟩ := pairCol_sq r e hm k j
  rw [hc,hs]
  have h := fc_sq_add_fs_sq (pairFreq k) j
  have h' : (fs (pairFreq k) j)^2=1-(fc (pairFreq k) j)^2 := by linarith
  rw [h']
  have he : a*(2/(m:ℝ)*(fc (pairFreq k) j)^2)+b*(2/(m:ℝ)*(1-(fc (pairFreq k) j)^2))-
      (a+b)/(m:ℝ) = ((a-b)/(m:ℝ))*(2*(fc (pairFreq k) j)^2-1) := by ring
  rw [he,abs_mul,abs_of_nonneg (div_nonneg (sub_nonneg.mpr hab) (by positivity))]
  have hbound : |2*(fc (pairFreq k) j)^2-1|≤1 := by
    apply abs_le.mpr
    constructor <;> nlinarith [sq_nonneg (fc (pairFreq k) j),sq_nonneg (fs (pairFreq k) j)]
  calc
    _ ≤ (a-b)/(m:ℝ)*1 := mul_le_mul_of_nonneg_left hbound (div_nonneg (sub_nonneg.mpr hab) (by positivity))
    _ = _ := mul_one _

def pairGap (w : Idx r e → ℝ) : ℝ :=
  ∑ k : Fin r, (w (Sum.inr (Sum.inl k))-w (Sum.inr (Sum.inr k)))

theorem C_diagonal_deviation (r e : ℕ) (hm : m=2*r+1+e) (he : e≤1)
    (w : Idx r e → ℝ) (horder : ∀ k : Fin r, w (Sum.inr (Sum.inr k))≤w (Sum.inr (Sum.inl k)))
    (j : ZMod m) :
    |C w j j-(∑ i,w i)/(m:ℝ)|≤pairGap w/(m:ℝ) := by
  rw [C_diag]
  simp only [Fintype.sum_sum_type,col]
  have hflat (i : Fin (e+1)) :
      (cosCol (singleFreq r i) j)^2=1/(m:ℝ) :=
    cosCol_flat _ (single_self_zero r e hm he i) j
  simp_rw [hflat]
  rw [← Finset.sum_mul,← Finset.sum_add_distrib]
  have hsum : (∑ x : Fin (e+1), w (Sum.inl x))*(1/(m:ℝ))+
      (∑ x : Fin r, (w (Sum.inr (Sum.inl x))*(cosCol (pairFreq x) j)^2 +
        w (Sum.inr (Sum.inr x))*(sinCol (pairFreq x) j)^2))-
      ((∑ x : Fin (e+1), w (Sum.inl x))+
        ((∑ x : Fin r, w (Sum.inr (Sum.inl x)))+
        (∑ x : Fin r, w (Sum.inr (Sum.inr x)))))/(m:ℝ) =
      ∑ x : Fin r, (w (Sum.inr (Sum.inl x))*(cosCol (pairFreq x) j)^2 +
        w (Sum.inr (Sum.inr x))*(sinCol (pairFreq x) j)^2-
        (w (Sum.inr (Sum.inl x))+w (Sum.inr (Sum.inr x)))/(m:ℝ)) := by
    rw [Finset.sum_sub_distrib,← Finset.sum_div]
    simp only [Finset.sum_add_distrib]
    ring
  rw [hsum]
  calc
    _ ≤ ∑ x : Fin r, |w (Sum.inr (Sum.inl x))*(cosCol (pairFreq x) j)^2+
        w (Sum.inr (Sum.inr x))*(sinCol (pairFreq x) j)^2-
        (w (Sum.inr (Sum.inl x))+w (Sum.inr (Sum.inr x)))/(m:ℝ)| :=
      Finset.abs_sum_le_sum_abs _ _
    _ ≤ ∑ x : Fin r, (w (Sum.inr (Sum.inl x))-w (Sum.inr (Sum.inr x)))/(m:ℝ) :=
      Finset.sum_le_sum fun x _ => pair_col_deviation r e hm x j _ _ (horder x)
    _ = _ := by rw [pairGap,← Finset.sum_div]

theorem C_trace (r e : ℕ) (hm : m=2*r+1+e) (w : Idx r e → ℝ) :
    (∑ j : ZMod m, C w j j)=∑ i,w i := by
  simp_rw [C_diag]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro i hi
  rw [← Finset.mul_sum,col_norm r e hm i,mul_one]

theorem actual_fourier_psd_spectral (r e : ℕ) (hm : m=2*r+1+e) (he : e≤1) (w : Idx r e → ℝ)
    (hw : ∀ i, 0≤w i) (h0 : w (constIndex r e)=0)
    (horder : ∀ k : Fin r, w (Sum.inr (Sum.inr k))≤w (Sum.inr (Sum.inl k))) :
    (C (m:=m) w).PosSemidef ∧
    (C (m:=m) w).charpoly=∏ i,(Polynomial.X-Polynomial.C (w i)) ∧
    C (m:=m) w *ᵥ (fun _ => (1:ℝ))=0 ∧
    ∀ j : ZMod m, |C w j j-(∑ i,w i)/(m:ℝ)|≤pairGap w/(m:ℝ) := by
  exact ⟨C_psd w hw,C_charpoly r e hm he w,C_kernel r e hm he w h0,
    C_diagonal_deviation r e hm he w horder⟩

def HornContract (m : ℕ) [NeZero m] : Prop :=
  ∀ x b : ZMod m → ℝ, Suleimanova.majorized x b →
    ∃ U : Matrix (ZMod m) (ZMod m) ℝ, Uᵀ*U=1 ∧
      ∀ i, (U * Matrix.diagonal b * Uᵀ) i i=x i

def complementaryDiagonal (w : Idx r e → ℝ) (b : ZMod m → ℝ) (j : ZMod m) : ℝ :=
  ((∑ i,w i)+(∑ i,b i))/(m:ℝ)-C w j j

theorem complement_majorized (r e : ℕ) (hm : m=2*r+1+e) (he : e≤1)
    (w : Idx r e → ℝ) (b : ZMod m → ℝ) (u v : ZMod m)
    (hmax : ∀ i, b i≤b u) (hmin : ∀ i, b v≤b i)
    (horder : ∀ k : Fin r, w (Sum.inr (Sum.inr k))≤w (Sum.inr (Sum.inl k)))
    (hgap : pairGap w≤b u-b v) :
    Suleimanova.majorized (complementaryDiagonal w b) b := by
  apply Suleimanova.near_mean_majorization _ b u v hmax hmin
  · simp only [complementaryDiagonal,Finset.sum_sub_distrib,Finset.sum_const,nsmul_eq_mul,Finset.card_univ,
      ZMod.card,C_trace r e hm w]
    field_simp [(mpos (m:=m)).ne']
    ring
  · intro i
    rw [ZMod.card]
    have hx := C_diagonal_deviation r e hm he w horder i
    have h1 : complementaryDiagonal w b i-(∑ j,b j)/(m:ℝ) =
        -(C w i i-(∑ j,w j)/(m:ℝ)) := by unfold complementaryDiagonal; ring
    rw [h1,abs_neg]
    exact hx.trans (div_le_div_of_nonneg_right hgap (mpos (m:=m)).le)

theorem conditional_even_fourier_horn (r e : ℕ) (hm : m=2*r+1+e) (he : e≤1)
    (horn : HornContract m) (w : Idx r e → ℝ) (b : ZMod m → ℝ) (u v : ZMod m)
    (hmax : ∀ i, b i≤b u) (hmin : ∀ i, b v≤b i)
    (hw : ∀ i, 0≤w i) (hb : ∀ i, 0≤b i) (h0 : w (constIndex r e)=0)
    (horder : ∀ k : Fin r, w (Sum.inr (Sum.inr k))≤w (Sum.inr (Sum.inl k)))
    (hgap : pairGap w≤b u-b v) (hS : (∑ i,w i)+(∑ i,b i)≤1) :
    ∃ B : Matrix (ZMod m ⊕ ZMod m) (ZMod m ⊕ ZMod m) ℝ,
      B.PosSemidef ∧ B *ᵥ (fun _ => (1:ℝ))=0 ∧
      (∀ j, B j j=((∑ i,w i)+(∑ i,b i))/(2*(m:ℝ))) ∧
      B.charpoly=(∏ i,(Polynomial.X-Polynomial.C (w i)))*(∏ i,(Polynomial.X-Polynomial.C (b i))) ∧
      Suleimanova.fromCenteredPSD B ∈ doublyStochastic ℝ (ZMod m ⊕ ZMod m) ∧
      (Suleimanova.fromCenteredPSD B).IsHermitian := by
  obtain ⟨U,hU,hUd⟩ := horn (complementaryDiagonal w b) b
    (complement_majorized r e hm he w b u v hmax hmin horder hgap)
  let D := U * Matrix.diagonal b * Uᵀ
  have hD : D.PosSemidef := by
    have h := (Matrix.PosSemidef.diagonal (d:=b) (show 0≤b from hb)).conjTranspose_mul_mul_same Uᵀ
    simpa [D] using h
  have hDc : D.charpoly = ∏ i,(Polynomial.X-Polynomial.C (b i)) := by
    dsimp only [D]
    rw [Matrix.charpoly_mul_comm,← Matrix.mul_assoc,hU,one_mul,Matrix.charpoly_diagonal]
  let S := (∑ i,w i)+(∑ i,b i)
  have hcd : ∀ j, C (m:=m) w j j+D j j=S/(m:ℝ) := by
    intro j
    change C w j j+(U * Matrix.diagonal b * Uᵀ) j j=S/(m:ℝ)
    rw [hUd j,complementaryDiagonal]
    dsimp [S]
    ring
  let B := Suleimanova.evenMix (C (m:=m) w) D
  have hB := Suleimanova.evenMix_psd _ _ (C_psd w hw) hD
  have hBk := Suleimanova.evenMix_kernel _ D (C_kernel r e hm he w h0)
  have hBs : Suleimanova.fromCenteredPSD B ∈ doublyStochastic ℝ (ZMod m ⊕ ZMod m) := by
    apply Suleimanova.evenMix_stochastic _ _ (C_psd w hw) hD (C_kernel r e hm he w h0) (S/(m:ℝ)) _ hcd
    rw [ZMod.card]
    exact div_le_div_of_nonneg_right hS (mpos (m:=m)).le
  refine ⟨B,hB,hBk,?_,?_,hBs,Suleimanova.fromCenteredPSD_symm _ hB⟩
  · intro j
    dsimp only [B]
    rw [Suleimanova.evenMix_diagonal _ _ _ hcd]
    dsimp [S]
    ring
  · dsimp only [B]
    rw [Suleimanova.evenMix_charpoly,C_charpoly r e hm he,hDc]

def bigQ (r e : ℕ) (U : Matrix (ZMod m) (ZMod m) ℝ) :
    Matrix (ZMod m ⊕ ZMod m) (Idx r e ⊕ ZMod m) ℝ :=
  Matrix.fromBlocks (F r e) U (F r e) (-U)

theorem bigQ_gram (r e : ℕ) (hm : m=2*r+1+e) (he : e≤1)
    (U : Matrix (ZMod m) (ZMod m) ℝ) (hU : Uᵀ*U=1) :
    (bigQ r e U)ᵀ*bigQ r e U=(2:ℝ) • 1 := by
  rw [bigQ,Matrix.fromBlocks_transpose,Matrix.fromBlocks_multiply,← Matrix.fromBlocks_one,
    Matrix.fromBlocks_smul]
  simp [Matrix.transpose_neg,F_gram r e hm he,hU,two_smul]

theorem bigQ_const (r e : ℕ) (U : Matrix (ZMod m) (ZMod m) ℝ)
    (j : ZMod m ⊕ ZMod m) :
    bigQ r e U j (Sum.inl (constIndex r e))=Real.sqrt (1/(m:ℝ)) := by
  cases j <;> simp [bigQ,F,const_col]

def coeff (w : Idx r e → ℝ) (b : ZMod m → ℝ) : Idx r e ⊕ ZMod m → ℝ :=
  Sum.elim w b

def boost (w : Idx r e → ℝ) (b : ZMod m → ℝ) : Idx r e ⊕ ZMod m → ℝ :=
  fun i => (if i=Sum.inl (constIndex r e) then 1 else 0)-coeff w b i

theorem bigQ_weighted (r e : ℕ) (U : Matrix (ZMod m) (ZMod m) ℝ)
    (w : Idx r e → ℝ) (b : ZMod m → ℝ) :
    Suleimanova.evenMix (C w) (U * Matrix.diagonal b * Uᵀ) =
      (1/2:ℝ) • (bigQ r e U * Matrix.diagonal (coeff w b) * (bigQ r e U)ᵀ) := by
  rw [Suleimanova.evenMix]
  simp [bigQ,coeff,← Matrix.fromBlocks_diagonal,Matrix.fromBlocks_transpose,
    Matrix.fromBlocks_multiply,C,sub_eq_add_neg]

theorem bigQ_ones (r e : ℕ) (U : Matrix (ZMod m) (ZMod m) ℝ) :
    (1/2:ℝ) • (bigQ r e U *
      Matrix.diagonal (Pi.single (Sum.inl (constIndex r e)) (1:ℝ)) * (bigQ r e U)ᵀ) =
      (Matrix.of (fun _ _ : ZMod m ⊕ ZMod m => (1:ℝ)/(Fintype.card (ZMod m ⊕ ZMod m) : ℝ))) := by
  apply Matrix.ext
  intro i j
  change (1/2:ℝ)*(((bigQ r e U * Matrix.diagonal (Pi.single (Sum.inl (constIndex r e)) (1:ℝ)) * (bigQ r e U)ᵀ) : Matrix (ZMod m ⊕ ZMod m) (ZMod m ⊕ ZMod m) ℝ) i j) = 1/(Fintype.card (ZMod m ⊕ ZMod m) : ℝ)
  simp only [Matrix.mul_apply,Matrix.transpose_apply]
  have h (k : Idx r e ⊕ ZMod m) :
      (∑ x, bigQ r e U i x * Matrix.diagonal (Pi.single (Sum.inl (constIndex r e)) (1:ℝ)) x k) =
      bigQ r e U i k * (Pi.single (Sum.inl (constIndex r e)) (1:ℝ) : Idx r e ⊕ ZMod m → ℝ) k := by
    exact Matrix.mul_diagonal _ _ _ _
  simp_rw [h]
  rw [show (∑ x, (bigQ r e U i x * (Pi.single (Sum.inl (constIndex r e)) (1:ℝ) : Idx r e ⊕ ZMod m → ℝ) x)*
      bigQ r e U j x) = bigQ r e U i (Sum.inl (constIndex r e))*bigQ r e U j (Sum.inl (constIndex r e)) from by
    classical
    simp [Pi.single_apply,ite_mul,mul_ite]]
  rw [bigQ_const,bigQ_const,← pow_two,Real.sq_sqrt (by positivity)]
  simp [Fintype.card_sum,ZMod.card]
  ring

theorem A_as_diagonal (r e : ℕ) (U : Matrix (ZMod m) (ZMod m) ℝ)
    (w : Idx r e → ℝ) (b : ZMod m → ℝ) :
    Suleimanova.fromCenteredPSD (Suleimanova.evenMix (C w) (U * Matrix.diagonal b * Uᵀ)) =
      (1/2:ℝ) • (bigQ r e U * Matrix.diagonal (boost w b) * (bigQ r e U)ᵀ) := by
  have hd : Matrix.diagonal (boost w b) =
      Matrix.diagonal (Pi.single (Sum.inl (constIndex r e)) (1:ℝ)) -
        Matrix.diagonal (coeff w b) := by
    have he : boost w b = Pi.single (Sum.inl (constIndex r e)) (1:ℝ) - coeff w b := by
      funext i
      simp [boost,Pi.single_apply]
    rw [he]
    exact (Matrix.diagonal_sub (Pi.single (Sum.inl (constIndex r e)) (1:ℝ)) (coeff w b)).symm
  rw [hd,Matrix.mul_sub,Matrix.sub_mul,smul_sub,bigQ_ones r e U,← bigQ_weighted r e U w b]
  rfl

theorem A_charpoly (r e : ℕ) (hm : m=2*r+1+e) (he : e≤1)
    (U : Matrix (ZMod m) (ZMod m) ℝ) (hU : Uᵀ*U=1)
    (w : Idx r e → ℝ) (b : ZMod m → ℝ) :
    (Suleimanova.fromCenteredPSD (Suleimanova.evenMix (C w) (U * Matrix.diagonal b * Uᵀ))).charpoly =
      ∏ i,(Polynomial.X-Polynomial.C (boost w b i)) := by
  have hc : Fintype.card (Idx r e ⊕ ZMod m)=Fintype.card (ZMod m ⊕ ZMod m) := by
    simp [Fintype.card_sum,idx_card r e hm,ZMod.card]
  rw [A_as_diagonal,← Matrix.smul_mul,Matrix.charpoly_mul_comm_of_le _ _ hc.le,hc,Nat.sub_self,pow_zero,one_mul,
    Matrix.mul_smul,← Matrix.mul_assoc,bigQ_gram r e hm he U hU,Matrix.smul_mul,smul_smul]
  norm_num [Matrix.charpoly_diagonal]

omit [NeZero m] in
theorem boost_at_constant (w : Idx r e → ℝ) (b : ZMod m → ℝ) (h0 : w (constIndex r e)=0) :
    boost w b (Sum.inl (constIndex r e))=1 := by
  simp [boost,coeff,h0]

omit [NeZero m] in
theorem boost_elsewhere (w : Idx r e → ℝ) (b : ZMod m → ℝ) (i : Idx r e ⊕ ZMod m)
    (hi : i≠Sum.inl (constIndex r e)) : boost w b i= -coeff w b i := by
  simp [boost,hi]

theorem conditional_even_spectrum (r e : ℕ) (hm : m=2*r+1+e) (he : e≤1)
    (horn : HornContract m) (w : Idx r e → ℝ) (b : ZMod m → ℝ) (u v : ZMod m)
    (hmax : ∀ i, b i≤b u) (hmin : ∀ i, b v≤b i)
    (hw : ∀ i, 0≤w i) (hb : ∀ i, 0≤b i) (h0 : w (constIndex r e)=0)
    (horder : ∀ k : Fin r, w (Sum.inr (Sum.inr k))≤w (Sum.inr (Sum.inl k)))
    (hgap : pairGap w≤b u-b v) (hS : (∑ i,w i)+(∑ i,b i)≤1) :
    ∃ A : Matrix (ZMod m ⊕ ZMod m) (ZMod m ⊕ ZMod m) ℝ,
      A.IsHermitian ∧ A ∈ doublyStochastic ℝ (ZMod m ⊕ ZMod m) ∧
      A.charpoly=∏ i,(Polynomial.X-Polynomial.C (boost w b i)) ∧
      (((∑ i,w i)+(∑ i,b i))<1 → ∀ i j, 0<A i j) := by
  obtain ⟨U,hU,hUd⟩ := horn (complementaryDiagonal w b) b
    (complement_majorized r e hm he w b u v hmax hmin horder hgap)
  let D := U * Matrix.diagonal b * Uᵀ
  have hD : D.PosSemidef := by
    have h := (Matrix.PosSemidef.diagonal (d:=b) (show 0≤b from hb)).conjTranspose_mul_mul_same Uᵀ
    simpa [D] using h
  let S := (∑ i,w i)+(∑ i,b i)
  have hcd : ∀ j, C (m:=m) w j j+D j j=S/(m:ℝ) := by
    intro j
    change C w j j+(U * Matrix.diagonal b * Uᵀ) j j=S/(m:ℝ)
    rw [hUd j,complementaryDiagonal]
    dsimp [S]
    ring
  let B := Suleimanova.evenMix (C (m:=m) w) D
  have hB := Suleimanova.evenMix_psd _ _ (C_psd w hw) hD
  have hBs : Suleimanova.fromCenteredPSD B ∈ doublyStochastic ℝ (ZMod m ⊕ ZMod m) := by
    apply Suleimanova.evenMix_stochastic _ _ (C_psd w hw) hD (C_kernel r e hm he w h0) (S/(m:ℝ)) _ hcd
    rw [ZMod.card]
    exact div_le_div_of_nonneg_right hS (mpos (m:=m)).le
  refine ⟨Suleimanova.fromCenteredPSD B,Suleimanova.fromCenteredPSD_symm _ hB,hBs,?_,?_⟩
  · exact A_charpoly r e hm he U hU w b
  · intro hs
    apply Suleimanova.fromCenteredPSD_positive _ hB
    intro j
    rw [Suleimanova.evenMix_diagonal _ _ _ hcd,Fintype.card_sum,ZMod.card,Nat.cast_add]
    have hp : S/(m:ℝ)<1/(m:ℝ) := div_lt_div_of_pos_right hs (mpos (m:=m))
    have h1 : (1:ℝ)/((m:ℝ)+m)=(1/(m:ℝ))/2 := by ring
    rw [h1]
    linarith

end Matrix
end SuleimanovaFourier

#print axioms SuleimanovaFourier.char_sum
#print axioms SuleimanovaFourier.fc_sum
#print axioms SuleimanovaFourier.fs_sum
#print axioms SuleimanovaFourier.fc_zero
#print axioms SuleimanovaFourier.fs_zero
#print axioms SuleimanovaFourier.char_neg
#print axioms SuleimanovaFourier.fc_neg
#print axioms SuleimanovaFourier.fs_neg
#print axioms SuleimanovaFourier.fc_sq_add_fs_sq
#print axioms SuleimanovaFourier.fc_add
#print axioms SuleimanovaFourier.fs_add
#print axioms SuleimanovaFourier.fc_sub
#print axioms SuleimanovaFourier.fs_sub
#print axioms SuleimanovaFourier.fc_fc
#print axioms SuleimanovaFourier.fs_fs
#print axioms SuleimanovaFourier.fc_fs
#print axioms SuleimanovaFourier.mpos
#print axioms SuleimanovaFourier.cosCol_norm
#print axioms SuleimanovaFourier.sinCol_norm
#print axioms SuleimanovaFourier.cosCol_orth
#print axioms SuleimanovaFourier.sinCol_orth
#print axioms SuleimanovaFourier.cos_sin_orth
#print axioms SuleimanovaFourier.cosCol_constant
#print axioms SuleimanovaFourier.cosCol_flat
#print axioms SuleimanovaFourier.natCast_ne_zero_of_bounds
#print axioms SuleimanovaFourier.natCast_sub_ne_zero
#print axioms SuleimanovaFourier.pair_sum_ne_zero
#print axioms SuleimanovaFourier.pair_sub_ne_zero
#print axioms SuleimanovaFourier.single_self_zero
#print axioms SuleimanovaFourier.single_pair_sum_ne_zero
#print axioms SuleimanovaFourier.single_pair_sub_ne_zero
#print axioms SuleimanovaFourier.single_sum_ne_zero
#print axioms SuleimanovaFourier.single_sub_ne_zero
#print axioms SuleimanovaFourier.col_norm
#print axioms SuleimanovaFourier.col_orth
#print axioms SuleimanovaFourier.idx_card
#print axioms SuleimanovaFourier.F_gram
#print axioms SuleimanovaFourier.F_row_gram
#print axioms SuleimanovaFourier.C_psd
#print axioms SuleimanovaFourier.C_charpoly
#print axioms SuleimanovaFourier.C_eigen
#print axioms SuleimanovaFourier.const_col
#print axioms SuleimanovaFourier.C_kernel
#print axioms SuleimanovaFourier.C_diag
#print axioms SuleimanovaFourier.pairCol_sq
#print axioms SuleimanovaFourier.pair_col_deviation
#print axioms SuleimanovaFourier.C_diagonal_deviation
#print axioms SuleimanovaFourier.C_trace
#print axioms SuleimanovaFourier.actual_fourier_psd_spectral
#print axioms SuleimanovaFourier.complement_majorized
#print axioms SuleimanovaFourier.conditional_even_fourier_horn
#print axioms SuleimanovaFourier.bigQ_gram
#print axioms SuleimanovaFourier.bigQ_const
#print axioms SuleimanovaFourier.bigQ_weighted
#print axioms SuleimanovaFourier.bigQ_ones
#print axioms SuleimanovaFourier.A_as_diagonal
#print axioms SuleimanovaFourier.A_charpoly
#print axioms SuleimanovaFourier.boost_at_constant
#print axioms SuleimanovaFourier.boost_elsewhere
#print axioms SuleimanovaFourier.conditional_even_spectrum
