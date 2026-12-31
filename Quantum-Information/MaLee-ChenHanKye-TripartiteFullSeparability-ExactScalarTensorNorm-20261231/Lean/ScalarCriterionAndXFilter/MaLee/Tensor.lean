import MaLee.PSD2
import MaLee.Quadratic
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
namespace MaLee
open Matrix Finset
noncomputable section

abbrev Tensor := Matrix (Fin 2) (Fin 4) ℝ
abbrev Mat2 := Matrix (Fin 2) (Fin 2) ℝ

@[simp] theorem fin4_mk2 (h:2<4) : (⟨2,h⟩:Fin 4)=2 := rfl
@[simp] theorem fin4_mk3 (h:3<4) : (⟨3,h⟩:Fin 4)=3 := rfl

def Q : Matrix (Fin 4) (Fin 4) ℝ := fun i j=>
  if i.val+j.val=3 then if i.val=0 ∨ i.val=3 then 1 else -1 else 0

@[simp] theorem Q00 : Q 0 0 = 0 := rfl
@[simp] theorem Q01 : Q 0 1 = 0 := rfl
@[simp] theorem Q02 : Q 0 2 = 0 := rfl
@[simp] theorem Q03 : Q 0 3 = 1 := rfl
@[simp] theorem Q10 : Q 1 0 = 0 := rfl
@[simp] theorem Q11 : Q 1 1 = 0 := rfl
@[simp] theorem Q12 : Q 1 2 = -1 := rfl
@[simp] theorem Q13 : Q 1 3 = 0 := rfl
@[simp] theorem Q20 : Q 2 0 = 0 := rfl
@[simp] theorem Q21 : Q 2 1 = -1 := rfl
@[simp] theorem Q22 : Q 2 2 = 0 := rfl
@[simp] theorem Q23 : Q 2 3 = 0 := rfl
@[simp] theorem Q30 : Q 3 0 = 1 := rfl
@[simp] theorem Q31 : Q 3 1 = 0 := rfl
@[simp] theorem Q32 : Q 3 2 = 0 := rfl
@[simp] theorem Q33 : Q 3 3 = 0 := rfl

def M (T:Tensor) (lam:ℝ):Mat2 := T*(1+lam • Q)*T.transpose

def entry0 (T:Tensor) (i j:Fin 2):ℝ :=
  T i 0*T j 0+T i 1*T j 1+T i 2*T j 2+T i 3*T j 3
def entry1 (T:Tensor) (i j:Fin 2):ℝ :=
  T i 0*T j 3-T i 1*T j 2-T i 2*T j 1+T i 3*T j 0

theorem Q_square : Q*Q=1 := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    norm_num [Matrix.mul_apply,Fin.sum_univ_four,Matrix.one_apply] <;> decide

theorem Q_quadratic (v:Fin 4→ℝ) :
    v ⬝ᵥ Q.mulVec v=2*(v 0*v 3-v 1*v 2) := by
  simp [Matrix.mulVec,dotProduct,Fin.sum_univ_four]
  ring

theorem M_entries (T:Tensor) (lam:ℝ) (i j:Fin 2) :
    M T lam i j=entry0 T i j+lam*entry1 T i j := by
  unfold M
  rw [Matrix.mul_add,Matrix.mul_smul,Matrix.mul_one,Matrix.add_mul,Matrix.smul_mul]
  simp [Matrix.mul_apply,Matrix.add_apply,Matrix.smul_apply,Matrix.transpose_apply,
    Fin.sum_univ_four,entry0,entry1,smul_eq_mul]
  ring_nf; simp

theorem M_symmetric (T:Tensor) (lam:ℝ) (i j:Fin 2) : M T lam i j=M T lam j i := by
  rw [M_entries,M_entries]
  unfold entry0 entry1
  ring

def a (T:Tensor) (lam:ℝ):ℝ := M T lam 0 0
def b (T:Tensor) (lam:ℝ):ℝ := M T lam 0 1
def c (T:Tensor) (lam:ℝ):ℝ := M T lam 1 1

theorem M_psd2 (T:Tensor) (lam:ℝ) (hl:-1≤lam) (hr:lam≤1) : PSD2 (a T lam) (b T lam) (c T lam) := by
  intro x y
  let r (i:Fin 4):ℝ := x*T 0 i+y*T 1 i
  have he:quadForm (a T lam) (b T lam) (c T lam) x y=
      ((1+lam)/2)*((r 0+r 3)^2+(r 1-r 2)^2)+
      ((1-lam)/2)*((r 0-r 3)^2+(r 1+r 2)^2) := by
    unfold quadForm a b c
    rw [M_entries,M_entries,M_entries]
    unfold entry0 entry1 r
    ring
  rw [he]
  exact add_nonneg (mul_nonneg (by linarith) (add_nonneg (sq_nonneg _) (sq_nonneg _)))
    (mul_nonneg (by linarith) (add_nonneg (sq_nonneg _) (sq_nonneg _)))

def sym (a b c:ℝ):Mat2 := fun i j=>if i=j then (if i=0 then a else c) else b

def PosMat2 (A:Mat2):Prop := A.transpose=A ∧ ∀ v:Fin 2→ℝ,0≤v ⬝ᵥ A.mulVec v

theorem sym_psd (a b c:ℝ) (h:PSD2 a b c) : PosMat2 (sym a b c) := by
  constructor
  · ext i j; fin_cases i <;> fin_cases j <;> norm_num [sym,Matrix.transpose_apply]
  · intro v
    have hq:=h (v 0) (v 1)
    have he:v ⬝ᵥ (sym a b c).mulVec v=quadForm a b c (v 0) (v 1) := by
      norm_num [sym,Matrix.mulVec,dotProduct,Fin.sum_univ_two,quadForm]
      ring
    rwa [he]

theorem M_eq_sym (T:Tensor) (lam:ℝ):M T lam=sym (a T lam) (b T lam) (c T lam) := by
  ext i j
  fin_cases i <;> fin_cases j <;> norm_num [sym,a,b,c]
  exact M_symmetric T lam 1 0

theorem M_psd (T:Tensor) (lam:ℝ) (hl:-1≤lam) (hr:lam≤1):PosMat2 (M T lam) := by
  rw [M_eq_sym]
  exact sym_psd _ _ _ (M_psd2 T lam hl hr)

def τ (T:Tensor) (lam:ℝ):ℝ := (M T lam).trace
def δ (T:Tensor) (lam:ℝ):ℝ := (M T lam).det
def value (T:Tensor) (lam:ℝ):ℝ := Real.sqrt (τ T lam+2*Real.sqrt (δ T lam))

theorem trace_eq (T:Tensor) (lam:ℝ) : τ T lam=a T lam+c T lam := by simp [τ,a,c,Matrix.trace_fin_two]
theorem det_eq (T:Tensor) (lam:ℝ) : δ T lam=det2 (a T lam) (b T lam) (c T lam) := by
  unfold δ det2 a b c
  rw [Matrix.det_fin_two,M_symmetric T lam 1 0]
  ring

theorem value_eq (T:Tensor) (lam:ℝ) : value T lam=rootTrace (a T lam) (b T lam) (c T lam) := by
  simp [value,rootTrace,trace_eq,det_eq]

theorem M_root_exists (T:Tensor) (lam:ℝ) (hl:-1≤lam) (hr:lam≤1) :
    ∃ B:Mat2,PosMat2 B ∧ B*B=M T lam ∧ B.trace=value T lam := by
  obtain ⟨A,B,C,hPSD,hSq,htr⟩:=psd_root_exists _ _ _ (M_psd2 T lam hl hr)
  refine ⟨sym A B C,sym_psd A B C hPSD,?_,?_⟩
  · rw [M_eq_sym]
    obtain ⟨ha,hb,hc⟩:=hSq
    ext i j
    fin_cases i <;> fin_cases j <;> norm_num [sym,Matrix.mul_apply,Fin.sum_univ_two] <;> nlinarith
  · rw [Matrix.trace_fin_two,value_eq]
    simpa [sym] using htr
theorem posmat_psd2 (B:Mat2) (h:PosMat2 B) : PSD2 (B 0 0) (B 0 1) (B 1 1) := by
  have hs:B 1 0=B 0 1 := by
    have hh:=congrFun (congrFun h.1 0) 1
    exact hh
  intro x y
  let v:Fin 2→ℝ:=fun i=>if i=0 then x else y
  have hq:=h.2 v
  have he:v ⬝ᵥ B.mulVec v=quadForm (B 0 0) (B 0 1) (B 1 1) x y := by
    norm_num [Matrix.mulVec,dotProduct,Fin.sum_univ_two,quadForm,v,hs]
    ring
  rwa [he] at hq

theorem M_root_trace (T:Tensor) (lam:ℝ) (B:Mat2) (hp:PosMat2 B) (hs:B*B=M T lam) :
    B.trace=value T lam := by
  have hsym:B 1 0=B 0 1 := by
    have hh:=congrFun (congrFun hp.1 0) 1
    exact hh
  have h00:=congrFun (congrFun hs 0) 0
  have h01:=congrFun (congrFun hs 0) 1
  have h11:=congrFun (congrFun hs 1) 1
  simp only [Matrix.mul_apply,Fin.sum_univ_two,hsym] at h00 h01 h11
  have hSquare:SquareOf (a T lam) (b T lam) (c T lam) (B 0 0) (B 0 1) (B 1 1) := by
    unfold SquareOf a b c
    refine ⟨?_,h01,?_⟩ <;> nlinarith
  rw [Matrix.trace_fin_two,value_eq,root_trace_of_square _ _ _ _ _ _ (posmat_psd2 B hp) hSquare]


def t0 (T:Tensor):ℝ := entry0 T 0 0+entry0 T 1 1
def t1 (T:Tensor):ℝ := entry1 T 0 0+entry1 T 1 1
def d0 (T:Tensor):ℝ := entry0 T 0 0*entry0 T 1 1-(entry0 T 0 1)^2
def d1 (T:Tensor):ℝ := entry0 T 0 0*entry1 T 1 1+entry1 T 0 0*entry0 T 1 1-
  2*entry0 T 0 1*entry1 T 0 1
def d2 (T:Tensor):ℝ := entry1 T 0 0*entry1 T 1 1-(entry1 T 0 1)^2

theorem τ_linear (T:Tensor) (lam:ℝ) : τ T lam=t0 T+t1 T*lam := by
  rw [trace_eq]; unfold a c t0 t1; rw [M_entries,M_entries]; ring

theorem δ_quadratic (T:Tensor) (lam:ℝ) : δ T lam=pol (d2 T) (d1 T) (d0 T) lam := by
  rw [det_eq]; unfold det2 a b c
  rw [M_entries,M_entries,M_entries]
  unfold pol d0 d1 d2
  ring

def q2 (T:Tensor) (_g:ℝ):ℝ := (t1 T)^2-4*d2 T
def q1 (T:Tensor) (g:ℝ):ℝ := -2*(g^2-t0 T)*t1 T-4*d1 T
def q0 (T:Tensor) (g:ℝ):ℝ := (g^2-t0 T)^2-4*d0 T

theorem q_exact (T:Tensor) (g lam:ℝ) :
    (g^2-τ T lam)^2-4*δ T lam=pol (q2 T g) (q1 T g) (q0 T g) lam := by
  rw [τ_linear,δ_quadratic]
  unfold q2 q1 q0 pol
  ring

theorem source_finite_quadratic (T:Tensor) (g:ℝ) (hg:0≤g) :
    (∀ lam:ℝ,-1≤lam→lam≤1→value T lam≤g) ↔
      τ T (-1)≤g^2 ∧ τ T 1≤g^2 ∧ FiniteTest (q2 T g) (q1 T g) (q0 T g) := by
  have hpoint (lam:ℝ) (hl:-1≤lam) (hr:lam≤1):
      value T lam≤g ↔ τ T lam≤g^2 ∧ 0≤pol (q2 T g) (q1 T g) (q0 T g) lam := by
    rw [value_eq,pointwise_test _ _ _ g hg (M_psd2 T lam hl hr),←trace_eq,←det_eq,q_exact]
  constructor
  · intro h
    refine ⟨(hpoint (-1) (by norm_num) (by norm_num)).mp (h (-1) (by norm_num) (by norm_num)) |>.1,
      (hpoint 1 (by norm_num) (by norm_num)).mp (h 1 (by norm_num) (by norm_num)) |>.1,?_⟩
    apply (quadratic_finite_iff _ _ _).mp
    intro lam hl hr
    exact ((hpoint lam hl hr).mp (h lam hl hr)).2
  · rintro ⟨hl,hr,hq⟩ lam hl' hr'
    apply (hpoint lam hl' hr').mpr
    refine ⟨?_,(quadratic_finite_iff _ _ _).mpr hq lam hl' hr'⟩
    rw [τ_linear] at hl hr ⊢
    apply (affine_endpoint_iff _ _ _).mpr
    · exact ⟨by linarith,by linarith⟩
    · exact hl'
    · exact hr'

theorem source_psd_root_finite_test (T:Tensor) (g:ℝ) (hg:0≤g) :
    (∀ lam:ℝ,-1≤lam→lam≤1→∃ B:Mat2,PosMat2 B ∧ B*B=M T lam ∧ B.trace≤g) ↔
      τ T (-1)≤g^2 ∧ τ T 1≤g^2 ∧ FiniteTest (q2 T g) (q1 T g) (q0 T g) := by
  rw [←source_finite_quadratic T g hg]
  constructor
  · intro h lam hl hr
    obtain ⟨B,hB,hs,htr⟩:=h lam hl hr
    rwa [M_root_trace T lam B hB hs] at htr
  · intro h lam hl hr
    obtain ⟨B,hB,hs,htr⟩:=M_root_exists T lam hl hr
    exact ⟨B,hB,hs,by rw [htr]; exact h lam hl hr⟩

def interiorExample : Tensor := fun i j=>
  if (i.val=0 ∧ (j.val=0 ∨ j.val=3)) ∨ (i.val=1 ∧ (j.val=1 ∨ j.val=2))
  then 2/5 else 0

@[simp] theorem interior00:interiorExample 0 0 = 2/5 := rfl
@[simp] theorem interior01:interiorExample 0 1 = 0 := rfl
@[simp] theorem interior02:interiorExample 0 2 = 0 := rfl
@[simp] theorem interior03:interiorExample 0 3 = 2/5 := rfl
@[simp] theorem interior10:interiorExample 1 0 = 0 := rfl
@[simp] theorem interior11:interiorExample 1 1 = 2/5 := rfl
@[simp] theorem interior12:interiorExample 1 2 = 2/5 := rfl
@[simp] theorem interior13:interiorExample 1 3 = 0 := rfl

theorem example_trace (lam:ℝ) : τ interiorExample lam=16/25 := by
  rw [τ_linear]
  norm_num [t0,t1,entry0,entry1]

theorem example_det (lam:ℝ) : δ interiorExample lam=(64/625)*(1-lam^2) := by
  rw [δ_quadratic]
  norm_num [d0,d1,d2,entry0,entry1,pol]
  ring

theorem source_interior_necessary :
    value interiorExample (-1)=4/5 ∧ value interiorExample 1=4/5 ∧
      1<value interiorExample 0 := by
  unfold value
  simp only [example_trace,example_det]
  norm_num
  apply (lt_div_iff₀ (by norm_num : (0:ℝ)<5)).mpr
  norm_num
  exact (Real.lt_sqrt (by norm_num : (0:ℝ)≤5)).mpr (by norm_num)

end
end MaLee

#print axioms MaLee.fin4_mk2
#print axioms MaLee.fin4_mk3
#print axioms MaLee.Q00
#print axioms MaLee.Q01
#print axioms MaLee.Q02
#print axioms MaLee.Q03
#print axioms MaLee.Q10
#print axioms MaLee.Q11
#print axioms MaLee.Q12
#print axioms MaLee.Q13
#print axioms MaLee.Q20
#print axioms MaLee.Q21
#print axioms MaLee.Q22
#print axioms MaLee.Q23
#print axioms MaLee.Q30
#print axioms MaLee.Q31
#print axioms MaLee.Q32
#print axioms MaLee.Q33
#print axioms MaLee.Q_square
#print axioms MaLee.Q_quadratic
#print axioms MaLee.M_entries
#print axioms MaLee.M_symmetric
#print axioms MaLee.M_psd2
#print axioms MaLee.sym_psd
#print axioms MaLee.M_eq_sym
#print axioms MaLee.M_psd
#print axioms MaLee.trace_eq
#print axioms MaLee.det_eq
#print axioms MaLee.value_eq
#print axioms MaLee.M_root_exists
#print axioms MaLee.posmat_psd2
#print axioms MaLee.M_root_trace
#print axioms MaLee.τ_linear
#print axioms MaLee.δ_quadratic
#print axioms MaLee.q_exact
#print axioms MaLee.source_finite_quadratic
#print axioms MaLee.source_psd_root_finite_test
#print axioms MaLee.interior00
#print axioms MaLee.interior01
#print axioms MaLee.interior02
#print axioms MaLee.interior03
#print axioms MaLee.interior10
#print axioms MaLee.interior11
#print axioms MaLee.interior12
#print axioms MaLee.interior13
#print axioms MaLee.example_trace
#print axioms MaLee.example_det
#print axioms MaLee.source_interior_necessary
