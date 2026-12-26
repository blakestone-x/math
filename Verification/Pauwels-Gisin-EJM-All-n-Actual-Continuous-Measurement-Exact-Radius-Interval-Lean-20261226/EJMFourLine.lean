import EJMContinuousOdd
import EJMEven
import Mathlib.Data.Fin.VecNotation
open scoped BigOperators
namespace EJMFourLine
open EJMFinite EJMPhysical EJMRadius EJMPolygon EJMEven EJMContinuousOdd
noncomputable section
set_option maxHeartbeats 4000000
set_option maxRecDepth 8192
set_option linter.unusedVariables false
set_option linter.unusedSimpArgs false

def ζ : ℂ := Complex.exp (((Real.pi/6:ℝ):ℂ)*Complex.I)
theorem ζ_ne : ζ≠0 := Complex.exp_ne_zero _
theorem ζ_zpow (k : ℤ) : ζ^k=Complex.exp ((k:ℂ)*((Real.pi/6:ℝ):ℂ)*Complex.I) := by
  unfold ζ
  rw [← Complex.exp_int_mul]
  congr 1
  ring

theorem ζ_cubic : ζ^3=Complex.I := by
  rw [← zpow_natCast,ζ_zpow]
  have he : ((3:ℕ):ℤ) = 3 := rfl
  rw [he]
  push_cast
  rw [show (3:ℂ)*((Real.pi:ℂ)/6)*Complex.I=((Real.pi:ℂ)/2)*Complex.I by ring]
  exact Complex.exp_pi_div_two_mul_I

theorem ζ_twelfth : ζ^12=1 := by
  rw [show 12=3*4 by decide,pow_mul,ζ_cubic]
  norm_num [show Complex.I^4=1 by rw [show 4=2*2 by decide,pow_mul,Complex.I_sq]; norm_num]

theorem ζ_re : ζ.re=Real.sqrt 3/2 := by rw [ζ,Complex.exp_ofReal_mul_I_re,Real.cos_pi_div_six]
theorem ζ_im : ζ.im=1/2 := by rw [ζ,Complex.exp_ofReal_mul_I_im,Real.sin_pi_div_six]

theorem ζ_quartic : ζ^4=ζ^2-1 := by
  have he : ζ=((Real.sqrt 3:ℝ):ℂ)/2+Complex.I/2 := by
    apply Complex.ext <;> simp [ζ_re,ζ_im,Complex.div_re,Complex.div_im]
  have hs : (((Real.sqrt 3:ℝ):ℂ))^2=3 := by norm_cast; exact Real.sq_sqrt (by norm_num)
  have hs2 : ζ^2=(1+((Real.sqrt 3:ℝ):ℂ)*Complex.I)/2 := by
    rw [he]
    linear_combination (1/4:ℂ)*hs+(1/4:ℂ)*Complex.I_sq
  rw [show 4=2*2 by decide,pow_mul,hs2]
  linear_combination (Complex.I^2/4)*hs+(3/4:ℂ)*Complex.I_sq

abbrev Vec := Fin 4→ℤ
def powCoef : ℕ→Vec
  | 0 => ![1,0,0,0]
  | k+1 => let c:=powCoef k; ![-c 3,c 0,c 1+c 3,c 2]

def evalCoef (c : Vec) : ℂ := ∑ i : Fin 4,(c i:ℂ)*ζ^i.val

theorem evalCoef_add (a b : Vec) : evalCoef (a+b)=evalCoef a+evalCoef b := by
  simp [evalCoef,add_mul,Finset.sum_add_distrib]
theorem evalCoef_zero : evalCoef 0=0 := by simp [evalCoef]
def evalHom : Vec →+ ℂ where
  toFun := evalCoef
  map_zero' := evalCoef_zero
  map_add' := evalCoef_add

theorem powCoef_eval (k : ℕ) : evalCoef (powCoef k)=ζ^k := by
  induction k with
  | zero => simp [evalCoef,powCoef,Fin.sum_univ_succ]
  | succ k ih =>
    rw [pow_succ,← ih]
    simp only [evalCoef,powCoef,Fin.sum_univ_four,Matrix.cons_val_zero,Matrix.cons_val_succ]
    norm_num [Fin.val_natCast]
    push_cast
    linear_combination -((powCoef k 3:ℤ):ℂ)*ζ_quartic

theorem ζ_zpow_mod (k : ℤ) : ζ^k=ζ^((k%12).toNat) := by
  have hn : 0≤k%12 := Int.emod_nonneg _ (by omega)
  conv_lhs => rw [← Int.emod_add_mul_ediv k 12,zpow_add₀ ζ_ne,zpow_mul]
  have he : ζ^(12:ℤ)=1 := by exact_mod_cast ζ_twelfth
  rw [he,one_zpow,mul_one,← Int.toNat_of_nonneg hn,zpow_natCast,Int.toNat_natCast]

def maskBE (z : Q 4) : ℕ := ∑ i,(z i).val*2^(3-i.val)
def ftab (z : Q 4) : ℤ := ([0,0,0,3,0,0,1,0,0,0,0,2,0,1,3,3]:List ℤ).getD (maskBE z) 0
def gtab (z : Q 4) : ℤ := ([0,2,-2,7,0,2,3,0,-2,4,0,8,6,9,11,9]:List ℤ).getD (maskBE z) 0

def slope (z : Q 4) : ℤ := 3*ftab z-gtab z
def freq (r : Row 4) (z : Q 4) : ℤ := slope (z+r.a)-slope z
def expo (r : Row 4) (z : Q 4) : ℤ :=
  3*r.k+6*((dot r.b (z+r.a)).val:ℤ)+gtab (z+r.a)-gtab z

def rowSign (j : Fin 4) (axis : Axis) : ℤ :=
  match axis with
  | Axis.X => 1
  | Axis.Z => if j=0 then -1 else 1
  | Axis.Y => if j=0 ∨ j=2 then -1 else 1

def wanted (k : ℤ) : Vec := if k=-6 then ![-1,0,0,0] else
  if k=-2 then ![0,0,2,0] else if k=2 then ![2,0,-2,0] else if k=6 then ![-1,0,0,0] else 0

def coeffVec (j : Fin 4) (axis : Axis) (k : ℤ) : Vec :=
  let r := row 4 (by decide) j axis
  ∑ z : Q 4, if freq r z=k then powCoef ((expo r z)%12).toNat else 0

theorem freq_range (j : Fin 4) (axis : Axis) (z : Q 4) :
    -20≤freq (row 4 (by decide) j axis) z ∧ freq (row 4 (by decide) j axis) z≤20 := by
  fin_cases j <;> cases axis <;> revert z <;> decide +kernel

theorem coeff_exact (j : Fin 4) (axis : Axis) (k : Fin 41) :
    coeffVec j axis ((k.val:ℤ)-20)=rowSign j axis • wanted ((k.val:ℤ)-20) := by
  fin_cases j <;> cases axis <;> revert k <;> decide +kernel

def sexp (t : ℝ) (k : ℤ) : ℂ := Complex.exp ((k:ℂ)*((Real.pi/6*t:ℝ):ℂ)*Complex.I)

theorem sexp_add (t : ℝ) (a b : ℤ) : sexp t (a+b)=sexp t a*sexp t b := by
  unfold sexp
  rw [← Complex.exp_add]
  congr 1
  push_cast
  ring

theorem sexp_conj (t : ℝ) (k : ℤ) : (starRingEnd ℂ) (sexp t k)=sexp t (-k) := by
  unfold sexp
  rw [← Complex.exp_conj]
  congr 1
  simp only [map_mul,map_intCast,Complex.conj_ofReal,Complex.conj_I,Int.cast_neg]
  ring

theorem ζ_conj_zpow (k : ℤ) : (starRingEnd ℂ) (ζ^k)=ζ^(-k) := by
  rw [ζ_zpow,ζ_zpow,← Complex.exp_conj]
  congr 1
  simp only [map_mul,map_intCast,Complex.conj_ofReal,Complex.conj_I,Int.cast_neg]
  ring

theorem ζ_six : ζ^6=-1 := by
  rw [show 6=3*2 by decide,pow_mul,ζ_cubic,Complex.I_sq]

theorem ζ_I (k : ℤ) : Complex.I^k=ζ^(3*k) := by
  rw [zpow_mul]
  have h : ζ^(3:ℤ)=Complex.I := by exact_mod_cast ζ_cubic
  rw [h]

theorem ζ_char {n : ℕ} (b z : Q n) :
    (char b z:ℂ)=ζ^(6*((dot b z).val:ℤ)) := by
  have h : ∀ x : ZMod 2,x=0 ∨ x=1 := by decide +kernel
  rcases h (dot b z) with hz|hz
  · simp [char,hz]
  · have he : (1:ZMod 2).val=1 := by decide
    simp [char,hz,he]
    exact ζ_six.symm

def lineAmp (t : ℝ) (z : Q 4) : ℂ := ζ^(gtab z)*sexp t (slope z)

theorem lineAmp_flat (t : ℝ) : Flat (lineAmp t) := by
  intro z
  unfold mass lineAmp
  rw [map_mul,ζ_conj_zpow,sexp_conj]
  calc
    _ = ((ζ^(-gtab z)*ζ^(gtab z))*(sexp t (-slope z)*sexp t (slope z))).re := by congr 1; ring
    _ = _ := by rw [← zpow_add₀ ζ_ne,neg_add_cancel,zpow_zero,← sexp_add,neg_add_cancel]; simp [sexp]

theorem lineAmp_continuous (z : Q 4) : Continuous (fun t : ℝ => lineAmp t z) := by
  unfold lineAmp sexp
  fun_prop

theorem line_term (r : Row 4) (t : ℝ) (z : Q 4) :
    (starRingEnd ℂ) (lineAmp t z)*P r (lineAmp t) z =
      ζ^(expo r z)*sexp t (freq r z) := by
  unfold P scalar X Z lineAmp
  rw [map_mul,ζ_conj_zpow,sexp_conj,ζ_I,ζ_char]
  calc
    _ = (ζ^(-gtab z)*ζ^(3*r.k)*ζ^(6*((dot r.b (z+r.a)).val:ℤ))*ζ^(gtab (z+r.a)))*
      (sexp t (-slope z)*sexp t (slope (z+r.a))) := by ring
    _ = _ := by
      rw [← zpow_add₀ ζ_ne,← zpow_add₀ ζ_ne,← zpow_add₀ ζ_ne,← sexp_add]
      unfold expo freq
      rw [show -gtab z+3*r.k+6*((dot r.b (z+r.a)).val:ℤ)+gtab (z+r.a) =
        3*r.k+6*((dot r.b (z+r.a)).val:ℤ)+gtab (z+r.a)-gtab z by ring,
        show -slope z+slope (z+r.a)=slope (z+r.a)-slope z by ring]

theorem coeff_exact_int (j : Fin 4) (axis : Axis) (k : ℤ) (hk : k∈Finset.Icc (-20:ℤ) 20) :
    coeffVec j axis k=rowSign j axis • wanted k := by
  have hk' := Finset.mem_Icc.mp hk
  let i : Fin 41 := ⟨(k+20).toNat,by omega⟩
  have he : (i.val:ℤ)-20=k := by dsimp [i]; omega
  simpa only [he] using coeff_exact j axis i

theorem eval_zsmul (r : ℤ) (c : Vec) : evalCoef (r • c)=(r:ℂ)*evalCoef c := by
  unfold evalCoef
  rw [Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro i hi
  simp [zsmul_eq_mul]
  ring

theorem grouped_line_sum (j : Fin 4) (axis : Axis) (t : ℝ) :
    ∑ z : Q 4,(starRingEnd ℂ) (lineAmp t z)*P (row 4 (by decide) j axis) (lineAmp t) z =
      (rowSign j axis:ℂ)*(∑ k ∈ Finset.Icc (-20:ℤ) 20,evalCoef (wanted k)*sexp t k) := by
  let r := row 4 (by decide) j axis
  simp_rw [line_term]
  have hf := Finset.sum_fiberwise_of_maps_to (s:=(Finset.univ:Finset (Q 4))) (t:=Finset.Icc (-20:ℤ) 20)
      (g:=freq r) (fun z _ => Finset.mem_Icc.mpr (freq_range j axis z)) (fun z => ζ^(expo r z)*sexp t (freq r z))
  rw [← hf,Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro k hk
  have he : (∑ z ∈ Finset.univ.filter (fun z : Q 4 => freq r z=k),ζ^(expo r z)*sexp t (freq r z)) =
      ∑ z ∈ Finset.univ.filter (fun z : Q 4 => freq r z=k),ζ^(expo r z)*sexp t k := by
    apply Finset.sum_congr rfl
    intro z hz
    rw [(Finset.mem_filter.mp hz).2]
  rw [he,← Finset.sum_mul]
  have hg : (∑ z ∈ Finset.univ.filter (fun z : Q 4 => freq r z=k),ζ^(expo r z))=evalCoef (coeffVec j axis k) := by
    unfold coeffVec
    change _ = evalHom (∑ z : Q 4,if freq r z=k then powCoef ((expo r z)%12).toNat else 0)
    rw [map_sum,Finset.sum_filter]
    apply Finset.sum_congr rfl
    intro z hz
    by_cases h : freq r z=k
    · rw [if_pos h,if_pos h]
      change _=evalCoef _
      rw [powCoef_eval,ζ_zpow_mod]
    · rw [if_neg h,if_neg h,map_zero]
  rw [hg,coeff_exact_int j axis k hk,eval_zsmul]
  ring

theorem wanted_sum (t : ℝ) :
    ∑ k ∈ Finset.Icc (-20:ℤ) 20,evalCoef (wanted k)*sexp t k =
      -sexp t (-6)+2*ζ^2*sexp t (-2)+(2-2*ζ^2)*sexp t 2-sexp t 6 := by
  let K : Finset ℤ := {-6,-2,2,6}
  have hs : K⊆Finset.Icc (-20:ℤ) 20 := by decide +kernel
  rw [← Finset.sum_subset hs]
  · norm_num [K,wanted,evalCoef,Fin.sum_univ_four]
    norm_num [show (![-1,0,0,0] : Vec) 2=0 by decide,show (![-1,0,0,0] : Vec) 3=0 by decide,
      show (![0,0,2,0] : Vec) 2=2 by decide,show (![0,0,2,0] : Vec) 3=0 by decide,
      show (![2,0,-2,0] : Vec) 2=-2 by decide,show (![2,0,-2,0] : Vec) 3=0 by decide]
    ring
  · intro k hk hnot
    have he : ¬k=-6 ∧ ¬k=-2 ∧ ¬k=2 ∧ ¬k=6 := by simpa [K] using hnot
    simp [wanted,he.1,he.2.1,he.2.2.1,he.2.2.2,evalCoef_zero]

theorem ζ_neg_two : 1-ζ^2=ζ^(-2:ℤ) := by
  have hh := ζ_quartic
  have hn := ζ_ne
  rw [zpow_neg]
  field_simp
  linear_combination -hh

theorem sexp_re (t : ℝ) (k : ℤ) : (sexp t k).re=Real.cos ((k:ℝ)*(Real.pi/6*t)) := by
  unfold sexp
  rw [show (k:ℂ)*((Real.pi/6*t:ℝ):ℂ)*Complex.I=(((k:ℝ)*(Real.pi/6*t):ℝ):ℂ)*Complex.I by push_cast; ring]
  exact Complex.exp_ofReal_mul_I_re _

theorem ζ_sexp_re (t : ℝ) (a b : ℤ) :
    (ζ^a*sexp t b).re=Real.cos ((a:ℝ)*(Real.pi/6)+(b:ℝ)*(Real.pi/6*t)) := by
  rw [ζ_zpow]
  unfold sexp
  rw [← Complex.exp_add]
  have he : (a:ℂ)*((Real.pi/6:ℝ):ℂ)*Complex.I+(b:ℂ)*((Real.pi/6*t:ℝ):ℂ)*Complex.I =
      (((a:ℝ)*(Real.pi/6)+(b:ℝ)*(Real.pi/6*t):ℝ):ℂ)*Complex.I := by push_cast; ring
  rw [he,Complex.exp_ofReal_mul_I_re]

def radius4 (t : ℝ) : ℝ := (4*Real.cos (Real.pi*(1-t)/3)-2*Real.cos (Real.pi*t))/16

theorem wanted_real (t : ℝ) :
    (∑ k ∈ Finset.Icc (-20:ℤ) 20,evalCoef (wanted k)*sexp t k).re=16*radius4 t := by
  rw [wanted_sum]
  have hz : 2-2*ζ^2=2*ζ^(-2:ℤ) := by rw [← ζ_neg_two]; ring
  rw [hz]
  have h1 : (-sexp t (-6)+2*ζ^2*sexp t (-2)+2*ζ^(-2:ℤ)*sexp t 2-sexp t 6) =
      -sexp t (-6)+2*(ζ^(2:ℤ)*sexp t (-2))+2*(ζ^(-2:ℤ)*sexp t 2)-sexp t 6 := by norm_cast; ring
  rw [h1]
  simp only [Complex.add_re,Complex.sub_re,Complex.neg_re]
  have ht : ∀ z : ℂ, ((2:ℂ)*z).re=2*z.re := by intro z; simp [Complex.mul_re]
  rw [ht,ht,ζ_sexp_re,ζ_sexp_re,sexp_re,sexp_re]
  push_cast
  have hA : (2:ℝ)*(Real.pi/6)+(-2:ℝ)*(Real.pi/6*t)=Real.pi*(1-t)/3 := by ring
  have hB : (-2:ℝ)*(Real.pi/6)+(2:ℝ)*(Real.pi/6*t)= -(Real.pi*(1-t)/3) := by ring
  have hC : (-6:ℝ)*(Real.pi/6*t)= -(Real.pi*t) := by ring
  have hD : (6:ℝ)*(Real.pi/6*t)=Real.pi*t := by ring
  rw [hA,hB,hC,hD,Real.cos_neg,Real.cos_neg]
  unfold radius4
  ring

theorem four_line_expectation (t : ℝ) (j : Fin 4) (axis : Axis) :
    (inner (U (by decide : 2≤4) (lineAmp t)) (physical j axis (U (by decide : 2≤4) (lineAmp t)))).re =
      (rowSign j axis:ℝ)*radius4 t := by
  let r := row 4 (by decide) j axis
  have hp : physical j axis (U (by decide : 2≤4) (lineAmp t))=
      U (by decide : 2≤4) (P r (lineAmp t)) := by
    rw [← physical_pullback (by decide : 2≤4) j axis,U_Udag]
  rw [hp,U_inner]
  unfold inner
  rw [card_cube]
  change ((∑ z : Q 4,(starRingEnd ℂ) (lineAmp t z)*P (row 4 (by decide) j axis) (lineAmp t) z)/((16:ℝ):ℂ)).re=_
  rw [grouped_line_sum,Complex.div_ofReal_re,Complex.mul_re,Complex.intCast_re,Complex.intCast_im,zero_mul,sub_zero,wanted_real]
  ring

theorem rowSign_abs (j : Fin 4) (axis : Axis) : |(rowSign j axis:ℝ)|=1 := by
  have h : rowSign j axis=1 ∨ rowSign j axis=(-1) := by
    fin_cases j <;> cases axis <;> decide +kernel
  rcases h with h|h <;> rw [h] <;> norm_num

theorem radius4_zero : radius4 0=0 := by
  unfold radius4
  simp [Real.cos_pi_div_three]
  norm_num

theorem radius4_one : radius4 1=coeff 2 := by
  unfold radius4
  rw [coeff_2]
  simp [Real.cos_pi]
  norm_num

theorem radius4_continuous : Continuous radius4 := by unfold radius4; fun_prop

theorem radius4_monotone : MonotoneOn radius4 (Set.Icc (0:ℝ) 1) := by
  intro s hs t ht hst
  have hp := Real.pi_pos
  have hsA : Real.pi*(1-s)/3∈Set.Icc (0:ℝ) Real.pi := ⟨div_nonneg (mul_nonneg hp.le (by linarith [hs.2])) (by norm_num),by nlinarith [hs.1,hs.2]⟩
  have htA : Real.pi*(1-t)/3∈Set.Icc (0:ℝ) Real.pi := ⟨div_nonneg (mul_nonneg hp.le (by linarith [ht.2])) (by norm_num),by nlinarith [ht.1,ht.2]⟩
  have hsB : Real.pi*s∈Set.Icc (0:ℝ) Real.pi := ⟨mul_nonneg hp.le hs.1,by nlinarith [hs.1,hs.2]⟩
  have htB : Real.pi*t∈Set.Icc (0:ℝ) Real.pi := ⟨mul_nonneg hp.le ht.1,by nlinarith [ht.1,ht.2]⟩
  have hA := Real.strictAntiOn_cos.antitoneOn htA hsA (by nlinarith : Real.pi*(1-t)/3≤Real.pi*(1-s)/3)
  have hB := Real.strictAntiOn_cos.antitoneOn hsB htB (by nlinarith : Real.pi*s≤Real.pi*t)
  unfold radius4
  linarith

theorem radius4_mem (t : ℝ) (ht : t∈Set.Icc (0:ℝ) 1) : radius4 t∈Set.Icc 0 (coeff 2) := by
  constructor
  · rw [← radius4_zero]
    exact radius4_monotone (by simp) ht ht.1
  · rw [← radius4_one]
    exact radius4_monotone ht (by simp) ht.2

theorem four_line_abs (t : ℝ) (ht : t∈Set.Icc (0:ℝ) 1) (j : Fin 4) (axis : Axis) :
    |(inner (U (by decide : 2≤4) (lineAmp t)) (physical j axis (U (by decide : 2≤4) (lineAmp t)))).re|=radius4 t := by
  rw [four_line_expectation,abs_mul,rowSign_abs,one_mul,abs_of_nonneg (radius4_mem t ht).1]

theorem four_line_full_interval : ∀ r∈Set.Icc (0:ℝ) (coeff 2), ∃ t∈Set.Icc (0:ℝ) 1,radius4 t=r := by
  intro r hr
  have hi := intermediate_value_Icc (by norm_num : (0:ℝ)≤1) radius4_continuous.continuousOn
  rw [radius4_zero,radius4_one] at hi
  exact hi hr

end
end EJMFourLine

#print axioms EJMFourLine.ζ_ne
#print axioms EJMFourLine.ζ_zpow
#print axioms EJMFourLine.ζ_cubic
#print axioms EJMFourLine.ζ_twelfth
#print axioms EJMFourLine.ζ_re
#print axioms EJMFourLine.ζ_im
#print axioms EJMFourLine.ζ_quartic
#print axioms EJMFourLine.evalCoef_add
#print axioms EJMFourLine.evalCoef_zero
#print axioms EJMFourLine.powCoef_eval
#print axioms EJMFourLine.ζ_zpow_mod
#print axioms EJMFourLine.freq_range
#print axioms EJMFourLine.coeff_exact
#print axioms EJMFourLine.sexp_add
#print axioms EJMFourLine.sexp_conj
#print axioms EJMFourLine.ζ_conj_zpow
#print axioms EJMFourLine.ζ_six
#print axioms EJMFourLine.ζ_I
#print axioms EJMFourLine.ζ_char
#print axioms EJMFourLine.lineAmp_flat
#print axioms EJMFourLine.lineAmp_continuous
#print axioms EJMFourLine.line_term
#print axioms EJMFourLine.coeff_exact_int
#print axioms EJMFourLine.eval_zsmul
#print axioms EJMFourLine.grouped_line_sum
#print axioms EJMFourLine.wanted_sum
#print axioms EJMFourLine.ζ_neg_two
#print axioms EJMFourLine.sexp_re
#print axioms EJMFourLine.ζ_sexp_re
#print axioms EJMFourLine.wanted_real
#print axioms EJMFourLine.four_line_expectation
#print axioms EJMFourLine.rowSign_abs
#print axioms EJMFourLine.radius4_zero
#print axioms EJMFourLine.radius4_one
#print axioms EJMFourLine.radius4_continuous
#print axioms EJMFourLine.radius4_monotone
#print axioms EJMFourLine.radius4_mem
#print axioms EJMFourLine.four_line_abs
#print axioms EJMFourLine.four_line_full_interval
