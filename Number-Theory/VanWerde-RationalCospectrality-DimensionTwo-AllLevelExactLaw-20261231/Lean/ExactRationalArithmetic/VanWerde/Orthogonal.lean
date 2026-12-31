import VanWerde.Level
namespace VanWerde
open scoped Matrix

def Ref (r s : ℚ) : Matrix (Fin 2) (Fin 2) ℚ := !![r,s;s,-r]

theorem orthogonal_exact (Q : Matrix (Fin 2) (Fin 2) ℚ) :
    Qᵀ*Q=1 ↔ ∃ r s : ℚ, r^2+s^2=1 ∧ (Q=Rot r s ∨ Q=Ref r s) := by
  constructor
  · intro h
    let r := Q 0 0
    let s := Q 1 0
    let t := Q 0 1
    let u := Q 1 1
    have ha := congrArg (fun M : Matrix (Fin 2) (Fin 2) ℚ => M 0 0) h
    have hb := congrArg (fun M : Matrix (Fin 2) (Fin 2) ℚ => M 0 1) h
    have hc := congrArg (fun M : Matrix (Fin 2) (Fin 2) ℚ => M 1 1) h
    simp [Matrix.mul_apply,Fin.sum_univ_two] at ha hb hc
    change r*r+s*s=1 at ha
    change r*t+s*u=0 at hb
    change t*t+u*u=1 at hc
    let d := r*u-s*t
    have hd : d^2=1 := by
      dsimp [d]
      nlinarith [congrArg (fun x : ℚ => x*(t*t+u*u)) ha,
        congrArg (fun x : ℚ => x*(r*t+s*u)) hb]
    have ht : t= -s*d := by
      dsimp [d]
      nlinarith [congrArg (fun x : ℚ => x*t) ha,congrArg (fun x : ℚ => x*r) hb]
    have hu : u=r*d := by
      dsimp [d]
      nlinarith [congrArg (fun x : ℚ => x*u) ha,congrArg (fun x : ℚ => x*s) hb]
    have hd' : d=1 ∨ d= -1 := by
      have H : (d-1)*(d+1)=0 := by nlinarith
      rcases mul_eq_zero.mp H with H|H <;> [left;right] <;> linarith
    refine ⟨r,s,by nlinarith,?_⟩
    rcases hd' with hh|hh
    · left
      ext i j
      fin_cases i <;> fin_cases j <;> simp [Rot,r,s] 
      · simpa [hh,t] using ht
      · simpa [hh,u] using hu
    · right
      ext i j
      fin_cases i <;> fin_cases j <;> simp [Ref,r,s]
      · simpa [hh,t] using ht
      · simpa [hh,u] using hu
  · rintro ⟨r,s,h,rfl|rfl⟩
    · exact rotation_orthogonal r s h
    · ext i j
      fin_cases i <;> fin_cases j <;>
        simp [Ref,Matrix.mul_apply,Fin.sum_univ_two] <;> nlinarith

def Flip : Matrix (Fin 2) (Fin 2) ℚ := !![1,0;0,-1]

theorem ref_factor (r s : ℚ) : Ref r s=Rot r s*Flip := by
  ext i j
  fin_cases i <;> fin_cases j <;> simp [Ref,Rot,Flip,Matrix.mul_apply,Fin.sum_univ_two]

theorem flip_integral_iff (A : Matrix (Fin 2) (Fin 2) ℚ) :
    IntegralMat (Flipᵀ*A*Flip) ↔ IntegralMat A := by
  have hsign : ∀ i j, (Flipᵀ*A*Flip) i j =
      (if i= j then A i j else -A i j) := by
    intro i j
    fin_cases i <;> fin_cases j <;> simp [Flip,Matrix.mul_apply,Fin.sum_univ_two]
  constructor
  · rintro ⟨B,hB⟩
    refine ⟨fun i j => if i=j then B i j else -(B i j), ?_⟩
    intro i j
    have h := hB i j
    rw [hsign] at h
    by_cases h' : i=j <;> simp [h'] at h ⊢ <;> linarith
  · rintro ⟨B,hB⟩
    refine ⟨fun i j => if i=j then B i j else -(B i j), ?_⟩
    intro i j
    rw [hsign,hB]
    by_cases h : i=j <;> simp [h]

theorem reflection_integral_iff (A : Matrix (Fin 2) (Fin 2) ℚ) (r s : ℚ) :
    IntegralMat ((Ref r s)ᵀ*A*Ref r s) ↔ IntegralMat ((Rot r s)ᵀ*A*Rot r s) := by
  rw [ref_factor,Matrix.transpose_mul]
  simp only [Matrix.mul_assoc]
  simpa only [Matrix.mul_assoc] using flip_integral_iff ((Rot r s)ᵀ*A*Rot r s)

theorem exact_all_orthogonal (a b c : ℤ) (Q : Matrix (Fin 2) (Fin 2) ℚ) (hQ : Qᵀ*Q=1) :
    ∃ r s : ℚ, ∃ R S : ℤ,
      r^2+s^2=1 ∧ (Q=Rot r s ∨ Q=Ref r s) ∧
      r=(R:ℚ)/level r s ∧ s=(S:ℚ)/level r s ∧ level r s%2=1 ∧
      (IntegralMat (Qᵀ*Sym a b c*Q) ↔
        ((level r s:ℤ)^2 ∣ NumRe a b c R S) ∧
        ((level r s:ℤ)^2 ∣ NumIm a b c R S)) := by
  obtain ⟨r,s,hr,hrot⟩ := orthogonal_exact Q |>.mp hQ
  obtain ⟨R,S,ha,hb,hN,hodd⟩ := rational_unit_level r s hr
  refine ⟨r,s,R,S,hr,hrot,ha,hb,hodd,?_⟩
  have hlev : (level r s:ℤ)≠0 := by exact_mod_cast (Nat.ne_of_gt (level_denom r s).1)
  have hp := level_primitive r s ha hb
  have hi := actual_integrality_iff a b c R S (level r s) hN hp hlev
  have ht : IntegralMat ((Rot r s)ᵀ*Sym a b c*Rot r s) ↔
        ((level r s:ℤ)^2 ∣ NumRe a b c R S) ∧
        ((level r s:ℤ)^2 ∣ NumIm a b c R S) := by
    have H : Rot r s=Rot ((R:ℚ)/level r s) ((S:ℚ)/level r s) := congrArg₂ Rot ha hb
    rw [H]
    exact hi
  rcases hrot with rfl|rfl
  · exact ht
  · exact (reflection_integral_iff _ _ _).trans ht
end VanWerde

#print axioms VanWerde.orthogonal_exact
#print axioms VanWerde.ref_factor
#print axioms VanWerde.flip_integral_iff
#print axioms VanWerde.reflection_integral_iff
#print axioms VanWerde.exact_all_orthogonal
