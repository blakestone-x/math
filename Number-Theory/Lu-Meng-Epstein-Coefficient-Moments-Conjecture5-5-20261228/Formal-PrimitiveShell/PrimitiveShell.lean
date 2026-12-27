import Mathlib.Data.Int.GCD
import Mathlib.Data.Set.Card
import Mathlib.Data.Real.Basic
import Mathlib.Data.Real.Sqrt
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.Tactic
namespace PrimitiveShell

abbrev Vec := ℤ × ℤ
def hex (z : Vec) : ℤ := z.1^2+z.1*z.2+z.2^2
def P (m : ℤ) (z : Vec) : ℤ := m^2*hex z + m*z.1^2 + z.2^2
def neg (z : Vec) : Vec := (-z.1,-z.2)
def a (m : ℤ) := m^2+m
def b (m : ℤ) := m^2
def d (m : ℤ) := m^2+1
def discr (m : ℤ) := 4*a m*d m-(b m)^2

theorem coeff_identity (m : ℤ) (z : Vec) :
    P m z = a m*z.1^2+b m*z.1*z.2+d m*z.2^2 := by
  simp [P,hex,a,b,d]
  ring

theorem primitive (m : ℤ) : Int.gcd (b m) (d m) = 1 := by
  rw [b,d]
  -- Bezout via the defining common-divisor identity.
  have h1 := Int.gcd_dvd_left (m^2) (m^2+1)
  have h2 := Int.gcd_dvd_right (m^2) (m^2+1)
  have hh : ((Int.gcd (m^2) (m^2+1)):ℤ) ∣ (1:ℤ) := by
    convert dvd_sub h2 h1 using 1; ring
  exact Nat.dvd_one.mp (Int.natCast_dvd_natCast.mp hh)

theorem discr_formula (m : ℤ) : discr m = 3*m^4+4*m^3+4*m^2+4*m := by
  simp [discr,a,b,d]
  ring

theorem discr_pos (m : ℤ) (hm : 0 < m) : 0 < discr m := by
  rw [discr_formula]
  positivity

theorem hex_elliptic (z : Vec) : z.1^2+z.2^2 ≤ 2*hex z := by
  dsimp [hex]
  nlinarith [sq_nonneg (z.1+z.2)]

theorem P_elliptic (m : ℤ) (hm : 0 ≤ m) (z : Vec) :
    m^2*(z.1^2+z.2^2) ≤ 2*P m z := by
  have h := mul_le_mul_of_nonneg_left (hex_elliptic z) (sq_nonneg m)
  have hp := mul_nonneg hm (sq_nonneg z.1)
  dsimp [P]
  nlinarith [sq_nonneg z.2]

theorem P_positive (m : ℤ) (hm : 0 < m) (z : Vec) (hz : z ≠ (0,0)) : 0 < P m z := by
  have hsum : 0 < z.1^2+z.2^2 := by
    by_contra! h
    have h1 : z.1=0 := by nlinarith [sq_nonneg z.1,sq_nonneg z.2]
    have h2 : z.2=0 := by nlinarith [sq_nonneg z.1,sq_nonneg z.2]
    exact hz (Prod.ext h1 h2)
  have hprod := mul_pos (sq_pos_of_pos hm) hsum
  have he := P_elliptic m hm.le z
  omega

theorem small_multiple (m k v : ℤ) (hm : 0 < m) (hv : -m < v ∧ v < m)
    (he : v = m*k) : v = 0 := by
  by_cases hk : k=0
  · simp [hk] at he
    exact he
  · rcases lt_or_gt_of_ne hk with hh|hh
    · have h1 : k ≤ -1 := by omega
      have h2 := mul_le_mul_of_nonneg_left h1 hm.le
      nlinarith
    · have h1 : 1 ≤ k := by omega
      have h2 := mul_le_mul_of_nonneg_left h1 hm.le
      nlinarith

theorem split_digits (m : ℤ) (hm : 0 < m) (z w : Vec)
    (hzx : z.1^2 < m) (hzy : z.2^2 < m)
    (hwx : w.1^2 < m) (hwy : w.2^2 < m)
    (he : P m z = P m w) :
    z.1^2=w.1^2 ∧ z.2^2=w.2^2 ∧ z.1*z.2=w.1*w.2 := by
  have hlast : z.2^2-w.2^2 = 0 := by
    apply small_multiple m (-(m*(hex z-hex w)+(z.1^2-w.1^2))) _ hm
      ⟨by nlinarith [sq_nonneg z.2],by nlinarith [sq_nonneg w.2]⟩
    dsimp [P] at he
    nlinarith
  have hmid_eq : m*(m*(hex z-hex w)+(z.1^2-w.1^2))=0 := by
    dsimp [P] at he
    nlinarith
  have hmid := (mul_eq_zero.mp hmid_eq).resolve_left hm.ne'
  have hfirst : z.1^2-w.1^2=0 := by
    apply small_multiple m (-(hex z-hex w)) _ hm
      ⟨by nlinarith [sq_nonneg z.1],by nlinarith [sq_nonneg w.1]⟩
    nlinarith
  have hhex : hex z-hex w=0 := by
    have hm' : m*(hex z-hex w)=0 := by linarith
    exact (mul_eq_zero.mp hm').resolve_left hm.ne'
  refine ⟨sub_eq_zero.mp hfirst,sub_eq_zero.mp hlast,?_⟩
  dsimp [hex] at hhex
  nlinarith

theorem equal_squares_prod (z w : Vec) (h1 : z.1^2=w.1^2)
    (h2 : z.2^2=w.2^2) (h3 : z.1*z.2=w.1*w.2) : w=z ∨ w=neg z := by
  have h1' : (w.1-z.1)*(w.1+z.1)=0 := by nlinarith
  have h2' : (w.2-z.2)*(w.2+z.2)=0 := by nlinarith
  rcases mul_eq_zero.mp h1' with hx|hx <;> rcases mul_eq_zero.mp h2' with hy|hy
  · exact Or.inl (Prod.ext (sub_eq_zero.mp hx) (sub_eq_zero.mp hy))
  · have he1 := sub_eq_zero.mp hx
    have he2 : w.2 = -z.2 := by linarith
    rw [he1,he2] at h3
    have hmul : z.1*z.2=0 := by nlinarith
    rcases mul_eq_zero.mp hmul with hzero|hzero
    · right
      exact Prod.ext (by dsimp [neg]; omega) he2
    · left
      exact Prod.ext he1 (by omega)
  · have he1 : w.1 = -z.1 := by linarith
    have he2 := sub_eq_zero.mp hy
    rw [he1,he2] at h3
    have hmul : z.1*z.2=0 := by nlinarith
    rcases mul_eq_zero.mp hmul with hzero|hzero
    · left
      exact Prod.ext (by omega) he2
    · right
      exact Prod.ext he1 (by dsimp [neg]; omega)
  · right
    exact Prod.ext (by dsimp [neg]; omega) (by dsimp [neg]; omega)

theorem low_coord (m : ℤ) (hm : 0 < m) (z : Vec) (h : 2*P m z < m^3) :
    z.1^2 < m ∧ z.2^2 < m := by
  have he := P_elliptic m hm.le z
  have hmul : m^2*(z.1^2+z.2^2) < m^2*m := by nlinarith
  have hsum : z.1^2+z.2^2 < m := by
    by_contra! hh
    have hh' := mul_le_mul_of_nonneg_left hh (sq_nonneg m)
    omega
  constructor <;> nlinarith [sq_nonneg z.1,sq_nonneg z.2]

theorem P_neg (m : ℤ) (z : Vec) : P m (neg z)=P m z := by
  dsimp [P,hex,neg]
  ring

theorem low_shell (m : ℤ) (hm : 0 < m) (z : Vec) (h : 2*P m z < m^3) :
    {w : Vec | P m w=P m z} = {z,neg z} := by
  ext w
  simp only [Set.mem_setOf_eq,Set.mem_insert_iff,Set.mem_singleton_iff]
  constructor
  · intro he
    have hz := low_coord m hm z h
    have hw := low_coord m hm w (by rw [he]; exact h)
    have hsplit := split_digits m hm z w hz.1 hz.2 hw.1 hw.2 he.symm
    exact equal_squares_prod z w hsplit.1 hsplit.2.1 hsplit.2.2
  · rintro (rfl|rfl)
    · rfl
    · exact P_neg m z

theorem neg_ne (z : Vec) (hz : z ≠ (0,0)) : z ≠ neg z := by
  intro he
  have h1 := congrArg Prod.fst he
  have h2 := congrArg Prod.snd he
  dsimp [neg] at h1 h2
  exact hz (Prod.ext (by omega) (by omega))

theorem low_multiplicity (m : ℤ) (hm : 0 < m) (z : Vec) (hz : z ≠ (0,0))
    (h : 2*P m z < m^3) : {w : Vec | P m w=P m z}.ncard=2 := by
  rw [low_shell m hm z h,Set.ncard_pair (neg_ne z hz)]

theorem norm_embedding (m : ℤ) (z : Vec) :
    (2*a m*z.1+b m*z.2)^2 + discr m*z.2^2 = 4*a m*P m z := by
  rw [coeff_identity]
  dsimp [discr]
  ring

def embed (m : ℤ) (z : Vec) : Vec := (2*a m*z.1+b m*z.2,z.2)

theorem embed_injective (m : ℤ) (hm : 0 < m) : Function.Injective (embed m) := by
  intro z w he
  have hy := congrArg Prod.snd he
  change z.2=w.2 at hy
  have hx := congrArg Prod.fst he
  change 2*a m*z.1+b m*z.2=2*a m*w.1+b m*w.2 at hx
  rw [hy] at hx
  have ha : a m>0 := by dsimp [a]; positivity
  have hh : (2*a m)*(z.1-w.1)=0 := by nlinarith
  have hne : 2*a m ≠ 0 := by positivity
  exact Prod.ext (sub_eq_zero.mp ((mul_eq_zero.mp hh).resolve_left hne)) hy

noncomputable def matrix (m : ℤ) : Matrix (Fin 2) (Fin 2) ℝ :=
  !![(a m:ℝ),(b m:ℝ)/2; (b m:ℝ)/2,(d m:ℝ)]

theorem matrix_det (m : ℤ) : (matrix m).det = (discr m:ℝ)/4 := by
  rw [matrix,Matrix.det_fin_two]
  simp [discr]
  ring

theorem matrix_det_pos (m : ℤ) (hm : 0 < m) : 0 < (matrix m).det := by
  rw [matrix_det]
  have hd : (0:ℝ) < (discr m:ℝ) := by exact_mod_cast discr_pos m hm
  positivity

noncomputable def factor (m : ℤ) (c : ℝ) := c/Real.sqrt (matrix m).det

theorem factor_pos (m : ℤ) (hm : 0 < m) (c : ℝ) (hc : 0<c) : 0 < factor m c := by
  exact div_pos hc (Real.sqrt_pos.2 (matrix_det_pos m hm))

theorem scaled_det (m : ℤ) (hm : 0 < m) (c : ℝ) :
    (factor m c • matrix m).det = c^2 := by
  rw [Matrix.det_smul]
  norm_num [Fintype.card_fin]
  have hd := matrix_det_pos m hm
  have hs : Real.sqrt (matrix m).det ≠ 0 := (Real.sqrt_pos.2 hd).ne'
  rw [factor,div_pow,Real.sq_sqrt hd.le]
  field_simp

noncomputable def q (m : ℤ) (c : ℝ) (z : Vec) := factor m c * (P m z:ℝ)

theorem normalized_low_multiplicity (m : ℤ) (hm : 0<m) (c : ℝ) (hc : 0<c)
    (z : Vec) (hz : z ≠ (0,0))
    (h : 2*q m c z < factor m c*(m:ℝ)^3) :
    {w : Vec | q m c w=q m c z}.ncard=2 := by
  have hf := factor_pos m hm c hc
  have he : {w : Vec | q m c w=q m c z} = {w : Vec | P m w=P m z} := by
    ext w
    simp only [Set.mem_setOf_eq,q]
    constructor
    · intro hh
      have hmul : factor m c*((P m w:ℝ)-(P m z:ℝ))=0 := by nlinarith
      have hh' := sub_eq_zero.mp ((mul_eq_zero.mp hmul).resolve_left hf.ne')
      exact_mod_cast hh'
    · intro hh
      rw [hh]
  rw [he]
  apply low_multiplicity m hm z hz
  dsimp [q] at h
  have hh : factor m c*(2*(P m z:ℝ)) < factor m c*(m:ℝ)^3 := by nlinarith
  have hreal : 2*(P m z:ℝ) < (m:ℝ)^3 := by
    by_contra! hbad
    have hs := mul_le_mul_of_nonneg_left hbad hf.le
    linarith
  exact_mod_cast hreal

def orbit (z : Vec) (i : Fin 6) : Vec :=
  match i.val with
  | 0 => z
  | 1 => (-z.2,z.1+z.2)
  | 2 => (-z.1-z.2,z.1)
  | 3 => (-z.1,-z.2)
  | 4 => (z.2,-z.1-z.2)
  | _ => (z.1+z.2,-z.1)

theorem orbit_equal_hex (z : Vec) (i : Fin 6) : hex (orbit z i) = hex z := by
  fin_cases i <;> simp [orbit,hex] <;> ring

theorem orbit_injective (z : Vec) (hz : z ≠ (0,0)) : Function.Injective (orbit z) := by
  intro i j h
  have h1 := congrArg Prod.fst h
  have h2 := congrArg Prod.snd h
  fin_cases i <;> fin_cases j <;> simp [orbit] at h1 h2 ⊢ <;>
    exact hz (Prod.ext (by omega) (by omega))

theorem hex_multiplicity_six (z : Vec) (hz : z ≠ (0,0)) :
    ∃ F : Finset Vec, F.card=6 ∧ ∀ w ∈ F, hex w=hex z := by
  let F := Finset.univ.image (orbit z)
  refine ⟨F,?_,?_⟩
  · rw [show F.card = (Finset.univ : Finset (Fin 6)).card from
      Finset.card_image_of_injective _ (orbit_injective z hz)]
    simp
  · intro w hw
    obtain ⟨i,_,rfl⟩ := Finset.mem_image.mp hw
    exact orbit_equal_hex z i

theorem discr_bounds (m : ℤ) (hm : 1≤m) : m^4 ≤ discr m ∧ discr m ≤ 16*m^4 := by
  rw [discr_formula]
  have hm0 : 0≤m := by omega
  have h1 : m ≤ m^2 := by nlinarith [mul_nonneg hm0 (show 0≤m-1 by omega)]
  have h2 : m^2 ≤ m^3 := by nlinarith [mul_nonneg (sq_nonneg m) (show 0≤m-1 by omega)]
  have h3 : m^3 ≤ m^4 := by nlinarith [mul_nonneg (show 0≤m^3 by positivity) (show 0≤m-1 by omega)]
  constructor <;> nlinarith [show 0≤m^3 by positivity,show 0≤m^4 by positivity,sq_nonneg m]

theorem sqrt_det_bounds (m : ℤ) (hm : 1≤m) :
    (m:ℝ)^2/2 ≤ Real.sqrt (matrix m).det ∧
      Real.sqrt (matrix m).det ≤ 2*(m:ℝ)^2 := by
  have hd := matrix_det_pos m (by omega)
  have hs := Real.sq_sqrt hd.le
  have hnn := Real.sqrt_nonneg (matrix m).det
  have hh := discr_bounds m hm
  have hlo : (m:ℝ)^4 ≤ (discr m:ℝ) := by exact_mod_cast hh.1
  have hup : (discr m:ℝ) ≤ 16*(m:ℝ)^4 := by exact_mod_cast hh.2
  have he : Real.sqrt (matrix m).det ^ 2 = (discr m:ℝ)/4 := hs.trans (matrix_det m)
  constructor
  · by_contra! hbad
    have hsq := sq_lt_sq' (show -((m:ℝ)^2/2) < Real.sqrt (matrix m).det by
      have hm' : (0:ℝ)<m := by exact_mod_cast (show 0<m by omega)
      nlinarith [sq_pos_of_pos hm']) hbad
    nlinarith
  · by_contra! hbad
    have hsq := sq_lt_sq' (show -Real.sqrt (matrix m).det < 2*(m:ℝ)^2 by
      have hm' : (0:ℝ)<m := by exact_mod_cast (show 0<m by omega)
      nlinarith [sq_pos_of_pos hm']) hbad
    nlinarith

theorem factor_bounds (m : ℤ) (hm : 1≤m) (c : ℝ) (hc : 0<c) :
    c/(2*(m:ℝ)^2) ≤ factor m c ∧ factor m c ≤ 2*c/(m:ℝ)^2 := by
  have h := sqrt_det_bounds m hm
  have hs := Real.sqrt_pos.2 (matrix_det_pos m (by omega))
  have hm' : (0:ℝ) < m := by exact_mod_cast (show 0<m by omega)
  have hm2 : 0 < (m:ℝ)^2 := by positivity
  constructor
  · unfold factor
    apply div_le_div_of_nonneg_left hc.le hs h.2
  · unfold factor
    have h' := div_le_div_of_nonneg_left hc.le (show 0 < (m:ℝ)^2/2 by positivity) h.1
    calc
      c / Real.sqrt (matrix m).det ≤ c/((m:ℝ)^2/2) := h'
      _ = 2*c/(m:ℝ)^2 := by ring

theorem fixed_covolume_low_multiplicity (m : ℤ) (hm : 1≤m) (c : ℝ) (hc : 0<c)
    (z : Vec) (hz : z ≠ (0,0)) (h : q m c z < c*(m:ℝ)/4) :
    {w : Vec | q m c w=q m c z}.ncard=2 := by
  have hm0 : 0<m := by omega
  apply normalized_low_multiplicity m hm0 c hc z hz
  have hF := (factor_bounds m hm c hc).1
  have hm' : (0:ℝ)<m := by exact_mod_cast hm0
  have hh := mul_le_mul_of_nonneg_right hF (show 0≤(m:ℝ)^3 by positivity)
  have he : c/(2*(m:ℝ)^2)*(m:ℝ)^3 = c*(m:ℝ)/2 := by field_simp
  rw [he] at hh
  linarith

theorem P_upper (m : ℤ) (hm : 1≤m) (z : Vec) :
    2*P m z ≤ 5*m^2*(z.1^2+z.2^2) := by
  have h1 : 2*hex z ≤ 3*(z.1^2+z.2^2) := by
    dsimp [hex]
    nlinarith [sq_nonneg (z.1-z.2)]
  have hm2 : m ≤ m^2 := by nlinarith [mul_nonneg (show 0≤m by omega) (show 0≤m-1 by omega)]
  have hm3 : 1 ≤ m^2 := by nlinarith
  have h2 := mul_le_mul_of_nonneg_left h1 (sq_nonneg m)
  have h3 := mul_le_mul_of_nonneg_right hm2 (sq_nonneg z.1)
  have h4 := mul_le_mul_of_nonneg_right hm3 (sq_nonneg z.2)
  dsimp [P]
  nlinarith

theorem normalized_elliptic (m : ℤ) (hm : 1≤m) (c : ℝ) (hc : 0<c) (z : Vec) :
    c/4*((z.1:ℝ)^2+(z.2:ℝ)^2) ≤ q m c z ∧
      q m c z ≤ 5*c*((z.1:ℝ)^2+(z.2:ℝ)^2) := by
  have hm0 : 0<m := by omega
  have hm' : (0:ℝ)<m := by exact_mod_cast hm0
  have hm2 : (0:ℝ)<(m:ℝ)^2 := by positivity
  have hf := factor_pos m hm0 c hc
  have hb := factor_bounds m hm c hc
  let n := (z.1:ℝ)^2+(z.2:ℝ)^2
  have hn : 0≤n := by dsimp [n]; positivity
  have he : (m:ℝ)^2*n ≤ 2*(P m z:ℝ) := by
    dsimp [n]
    exact_mod_cast P_elliptic m hm0.le z
  have hup : 2*(P m z:ℝ) ≤ 5*(m:ℝ)^2*n := by
    dsimp [n]
    exact_mod_cast P_upper m hm z
  have hp : (0:ℝ) ≤ P m z := by nlinarith [mul_nonneg hm2.le hn]
  constructor
  · calc
      c/4*n = (c/(2*(m:ℝ)^2))*((m:ℝ)^2*n/2) := by field_simp; ring
      _ ≤ factor m c*((m:ℝ)^2*n/2) :=
        mul_le_mul_of_nonneg_right hb.1 (by positivity)
      _ ≤ factor m c*(P m z:ℝ) := mul_le_mul_of_nonneg_left (by linarith) hf.le
      _ = q m c z := rfl
  · calc
      q m c z = factor m c*(P m z:ℝ) := rfl
      _ ≤ (2*c/(m:ℝ)^2)*(P m z:ℝ) := mul_le_mul_of_nonneg_right hb.2 hp
      _ ≤ (2*c/(m:ℝ)^2)*(5*(m:ℝ)^2*n/2) :=
        mul_le_mul_of_nonneg_left (by linarith) (by positivity)
      _ = 5*c*n := by field_simp

end PrimitiveShell

#print axioms PrimitiveShell.Vec
#print axioms PrimitiveShell.hex
#print axioms PrimitiveShell.P
#print axioms PrimitiveShell.neg
#print axioms PrimitiveShell.a
#print axioms PrimitiveShell.b
#print axioms PrimitiveShell.d
#print axioms PrimitiveShell.discr
#print axioms PrimitiveShell.coeff_identity
#print axioms PrimitiveShell.primitive
#print axioms PrimitiveShell.discr_formula
#print axioms PrimitiveShell.discr_pos
#print axioms PrimitiveShell.hex_elliptic
#print axioms PrimitiveShell.P_elliptic
#print axioms PrimitiveShell.P_positive
#print axioms PrimitiveShell.small_multiple
#print axioms PrimitiveShell.split_digits
#print axioms PrimitiveShell.equal_squares_prod
#print axioms PrimitiveShell.low_coord
#print axioms PrimitiveShell.P_neg
#print axioms PrimitiveShell.low_shell
#print axioms PrimitiveShell.neg_ne
#print axioms PrimitiveShell.low_multiplicity
#print axioms PrimitiveShell.norm_embedding
#print axioms PrimitiveShell.embed
#print axioms PrimitiveShell.embed_injective
#print axioms PrimitiveShell.matrix
#print axioms PrimitiveShell.matrix_det
#print axioms PrimitiveShell.matrix_det_pos
#print axioms PrimitiveShell.factor
#print axioms PrimitiveShell.factor_pos
#print axioms PrimitiveShell.scaled_det
#print axioms PrimitiveShell.q
#print axioms PrimitiveShell.normalized_low_multiplicity
#print axioms PrimitiveShell.orbit
#print axioms PrimitiveShell.orbit_equal_hex
#print axioms PrimitiveShell.orbit_injective
#print axioms PrimitiveShell.hex_multiplicity_six
#print axioms PrimitiveShell.discr_bounds
#print axioms PrimitiveShell.sqrt_det_bounds
#print axioms PrimitiveShell.factor_bounds
#print axioms PrimitiveShell.fixed_covolume_low_multiplicity
#print axioms PrimitiveShell.P_upper
#print axioms PrimitiveShell.normalized_elliptic
