import IntegerCertificate
namespace Werman4
open Matrix
open scoped BigOperators
variable {ι κ μ : Type*}

noncomputable def castMat (A : Matrix ι κ ℤ) : Matrix ι κ ℝ := fun i j => (A i j : ℝ)

theorem cast_matrix_mul [Fintype κ] (A : Matrix ι κ ℤ) (B : Matrix κ μ ℤ) :
    castMat (A*B)=castMat A*castMat B := by
  ext i j
  simp [castMat,Matrix.mul_apply,Int.cast_sum,Int.cast_mul]

theorem gale_U_scale : castMat Ugi=(1000 : ℝ)•Ug := by
  ext i j
  fin_cases i <;> fin_cases j <;> norm_num [castMat,Ugi,Ug,Matrix.smul_apply]

noncomputable def VgReal : Matrix (Fin 7) (Fin 3) ℝ := fun i j => r i*Bg i j

theorem gale_V_scale : castMat Vgi=(500000 : ℝ)•VgReal := by
  ext i j
  fin_cases i <;> fin_cases j <;> norm_num [castMat,Vgi,VgReal,Bg,r,Matrix.smul_apply,Fin.ext_iff]

theorem real_gale_annihilation :
    castMat Ui*Ug=0 ∧ castMat Vi*VgReal=0 := by
  have hU : castMat (Ui*Ugi)=0 := by
    ext i j
    simp [castMat,integer_gale_annihilation.1 i j]
  have hV : castMat (Vi*Vgi)=0 := by
    ext i j
    simp [castMat,integer_gale_annihilation.2 i j]
  rw [cast_matrix_mul,gale_U_scale,Matrix.mul_smul] at hU
  rw [cast_matrix_mul,gale_V_scale,Matrix.mul_smul] at hV
  refine ⟨?_,?_⟩
  · ext i j
    have he := congrFun (congrFun hU i) j
    norm_num [Matrix.smul_apply] at he
    exact he
  · ext i j
    have he := congrFun (congrFun hV i) j
    norm_num [Matrix.smul_apply] at he
    exact he

theorem real_radon_agreements (i : Fin 7) :
    (∀ k : Fin 7, ((Qi i k : ℝ)=0 ↔ k=i) ∧ ((RWi i k : ℝ)=0 ↔ k=i) ∧
      (0<(Qi i k : ℝ) ↔ 0<(RWi i k : ℝ)) ∧ ((Qi i k : ℝ)<0 ↔ (RWi i k : ℝ)<0)) ∧
    (∃ k : Fin 7, 0<(Qi i k : ℝ)) ∧ (∃ k : Fin 7, (Qi i k : ℝ)<0) ∧
    (∀ j : Fin 4, (castMat Ui *ᵥ fun k => (Qi i k : ℝ)) j=0 ∧
      (castMat Vi *ᵥ fun k => (RWi i k : ℝ)) j=0) := by
  obtain ⟨h1,⟨p,hp⟩,⟨q,hq⟩,hdep⟩ := integer_radon_agreements i
  refine ⟨?_,⟨p,by exact_mod_cast hp⟩,⟨q,by exact_mod_cast hq⟩,?_⟩
  · intro k
    exact_mod_cast h1 k
  · intro j
    obtain ⟨ha,hb⟩ := hdep j
    simp only [Matrix.mulVec,dotProduct] at ha hb
    simp only [Matrix.mulVec,dotProduct,castMat]
    exact ⟨by exact_mod_cast ha,by exact_mod_cast hb⟩

noncomputable def P1Real := (1/2 : ℝ)•castMat P1i
noncomputable def P2Real := (1/2 : ℝ)•castMat P2i
noncomputable def X0Real := (1/1000 : ℝ)•castMat X0i
noncomputable def rReal (j : Fin 7) : ℝ := (ri j : ℝ)/2000
noncomputable def XReal : Matrix (Fin 5) (Fin 7) ℝ := fun i j => X0Real i j/X0Real 4 j

theorem real_camera_X0 :
    (∀ i : Fin 4, ∀ j : Fin 7, (P1Real*X0Real) i j=castMat Ui i j ∧
       (P2Real*X0Real) i j=castMat Vi i j*rReal j) := by
  intro i j
  obtain ⟨h1,h2⟩ := integer_camera_certificates.1 i j
  have h1' : (castMat (P1i*X0i)) i j=2000*(castMat Ui i j) := by
    unfold castMat
    exact_mod_cast h1
  have h2' : (castMat (P2i*X0i)) i j=castMat Vi i j*(ri j : ℝ) := by
    unfold castMat
    exact_mod_cast h2
  unfold P1Real P2Real X0Real rReal
  rw [Matrix.smul_mul,Matrix.mul_smul,smul_smul,←cast_matrix_mul,
      Matrix.smul_mul,Matrix.mul_smul,smul_smul,←cast_matrix_mul]
  simp only [Matrix.smul_apply,smul_eq_mul]
  constructor
  · rw [h1']; ring
  · rw [h2']; ring

theorem real_camera_scene :
    (∀ i : Fin 4, ∀ j : Fin 7, (P1Real*XReal) i j=castMat Ui i j/X0Real 4 j ∧
       (P2Real*XReal) i j=castMat Vi i j*rReal j/X0Real 4 j) ∧
    (∀ j : Fin 7, XReal 4 j=1 ∧ 0<X0Real 4 j ∧ rReal j≠0) ∧
    0<rReal 0 ∧ rReal 6<0 := by
  refine ⟨?_,?_,?_,?_⟩
  · intro i j
    have h := real_camera_X0 i j
    constructor
    · simp only [Matrix.mul_apply,XReal]
      simp_rw [←mul_div_assoc,←Finset.sum_div]
      exact congrArg (fun t : ℝ => t/X0Real 4 j) h.1
    · simp only [Matrix.mul_apply,XReal]
      simp_rw [←mul_div_assoc,←Finset.sum_div]
      exact congrArg (fun t : ℝ => t/X0Real 4 j) h.2
  · intro j
    obtain ⟨hpos,_,_,hR⟩ := integer_camera_certificates.2.1 j
    have hp : 0<(X0i 4 j : ℝ) := by exact_mod_cast hpos
    have hn : (ri j : ℝ)≠0 := by exact_mod_cast hR
    have ht : 0<X0Real 4 j := by simp [X0Real,castMat]; positivity
    exact ⟨div_self ht.ne',ht,div_ne_zero hn (by norm_num)⟩
  · norm_num [rReal,ri]
  · change ((-2000 : ℤ) : ℝ)/2000<0
    norm_num

end Werman4

#print axioms Werman4.cast_matrix_mul
#print axioms Werman4.gale_U_scale
#print axioms Werman4.gale_V_scale
#print axioms Werman4.real_gale_annihilation
#print axioms Werman4.real_radon_agreements
#print axioms Werman4.real_camera_X0
#print axioms Werman4.real_camera_scene
