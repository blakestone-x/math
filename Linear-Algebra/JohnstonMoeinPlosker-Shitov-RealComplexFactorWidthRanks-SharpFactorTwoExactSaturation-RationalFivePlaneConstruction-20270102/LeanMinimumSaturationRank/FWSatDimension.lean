import FWSatPerturb
import Mathlib.LinearAlgebra.Dimension.Free
import Mathlib.LinearAlgebra.Dimension.Constructions

noncomputable section
open scoped Matrix

namespace FactorWidthSaturation
open Matrix
open scoped Matrix
open Module

abbrev Upper (r : ℕ) := {p : Fin r×Fin r // p.1≤p.2}

def upperEquiv (r : ℕ) : Upper r ≃ (Σ i : Fin r, Fin (i.val+1)) where
  toFun p := ⟨p.val.2,⟨p.val.1.val,by have h := p.property; omega⟩⟩
  invFun p := ⟨(⟨p.2.val,by have h := p.2.isLt; have h' := p.1.isLt; omega⟩,p.1),by change p.2.val≤p.1.val; omega⟩
  left_inv p := by apply Subtype.ext; apply Prod.ext <;> apply Fin.ext <;> rfl
  right_inv p := by cases p; rfl

theorem two_mul_upper_card (r : ℕ) : 2*Fintype.card (Upper r)=r*(r+1) := by
  classical
  rw [Fintype.card_congr (upperEquiv r),Fintype.card_sigma]
  simp only [Fintype.card_fin]
  induction r with
  | zero => simp
  | succ r ih =>
    rw [Fin.sum_univ_castSucc]
    simp only [Fin.val_castSucc,Fin.val_last]
    rw [Nat.mul_add,ih]
    ring

theorem upper_card (r : ℕ) : Fintype.card (Upper r)=r*(r+1)/2 := by
  have h := two_mul_upper_card r
  omega

variable {n J : Type*} [Fintype n] [Fintype J]

omit [Fintype n] [Fintype J] in
theorem symCoeff_symmetric (x y : J→n→ℝ) (p : J×Fin 3) (a b : n) :
    symCoeff x y p a b=symCoeff x y p b a := by
  obtain ⟨j,k⟩ := p
  fin_cases k <;> simp [symCoeff] <;> ring

omit [Fintype n] [Fintype J] in
theorem symCoeff_lift {r : ℕ} (P : Matrix n (Fin r) ℝ)
    (x y : J→n→ℝ) (u v : J→Fin r→ℝ)
    (hx : ∀ j,P*ᵥ u j=x j) (hy : ∀ j,P*ᵥ v j=y j) (p : J×Fin 3) :
    symCoeff x y p=P*symCoeff u v p*Pᵀ := by
  obtain ⟨j,k⟩ := p
  fin_cases k
  · change Matrix.vecMulVec (x j) (x j)=P*Matrix.vecMulVec (u j) (u j)*Pᵀ
    rw [Matrix.mul_vecMulVec,Matrix.vecMulVec_mul,Matrix.vecMul_transpose,hx]
  · change Matrix.vecMulVec (y j) (y j)=P*Matrix.vecMulVec (v j) (v j)*Pᵀ
    rw [Matrix.mul_vecMulVec,Matrix.vecMulVec_mul,Matrix.vecMul_transpose,hy]
  · change Matrix.vecMulVec (x j) (y j)+Matrix.vecMulVec (y j) (x j)=
      P*(Matrix.vecMulVec (u j) (v j)+Matrix.vecMulVec (v j) (u j))*Pᵀ
    simp only [Matrix.mul_add,Matrix.add_mul,Matrix.mul_vecMulVec,Matrix.vecMulVec_mul,Matrix.vecMul_transpose,hx,hy]

omit [Fintype n] in
theorem coeff_upper_bound {r : ℕ} (P : Matrix n (Fin r) ℝ)
    (x y : J→n→ℝ) (u v : J→Fin r→ℝ)
    (hx : ∀ j,P*ᵥ u j=x j) (hy : ∀ j,P*ᵥ v j=y j)
    (hind : LinearIndependent ℝ (symCoeff x y)) :
    Fintype.card J*3≤r*(r+1)/2 := by
  classical
  let f : J×Fin 3→Upper r→ℝ := fun p a=>symCoeff u v p a.val.1 a.val.2
  have hf : LinearIndependent ℝ f := by
    apply Fintype.linearIndependent_iff.mpr
    intro g hg p
    have hmat : ∑ p,g p • symCoeff u v p=0 := by
      ext a b
      by_cases hab:a≤b
      · have hh := congrFun hg ⟨(a,b),hab⟩
        simpa [f,Matrix.sum_apply,Matrix.smul_apply,Matrix.zero_apply] using hh
      · have hh := congrFun hg ⟨(b,a),le_of_not_ge hab⟩
        simp only [Matrix.sum_apply,Matrix.smul_apply,Matrix.zero_apply]
        simp_rw [symCoeff_symmetric u v _ a b]
        simpa [f] using hh
    apply Fintype.linearIndependent_iff.mp hind g _ p
    have he (j : J×Fin 3) : g j • symCoeff x y j = P*(g j • symCoeff u v j)*Pᵀ := by
      rw [symCoeff_lift P x y u v hx hy,Matrix.mul_smul,Matrix.smul_mul]
    simp_rw [he]
    rw [← Matrix.sum_mul,← Matrix.mul_sum,hmat,Matrix.mul_zero,Matrix.zero_mul]
  have hc := hf.fintype_card_le_finrank
  simpa [Module.finrank_pi,upper_card,Fintype.card_fin] using hc

theorem basis_coordinates (E : Submodule ℝ (n→ℝ)) (x y : J→n→ℝ)
    (hx : ∀ j,x j∈E) (hy : ∀ j,y j∈E)
    (hind : LinearIndependent ℝ (symCoeff x y)) :
    Fintype.card J*3≤(finrank ℝ E)*(finrank ℝ E+1)/2 := by
  classical
  let b := Module.finBasis ℝ E
  let P : Matrix n (Fin (finrank ℝ E)) ℝ := fun a i=>(b i).val a
  let u : J→Fin (finrank ℝ E)→ℝ := fun j=>b.equivFun ⟨x j,hx j⟩
  let v : J→Fin (finrank ℝ E)→ℝ := fun j=>b.equivFun ⟨y j,hy j⟩
  have hrep (z : E) : P*ᵥ b.equivFun z=z.val := by
    funext a
    have hh := congrArg (fun w : E=>w.val a) (b.sum_equivFun z)
    change (∑ i,P a i*b.equivFun z i)=z.val a
    simp only [Submodule.coe_sum,Submodule.coe_smul,Finset.sum_apply,Pi.smul_apply,smul_eq_mul] at hh
    simpa only [P,mul_comm] using hh
  exact coeff_upper_bound P x y u v (fun j=>hrep ⟨x j,hx j⟩) (fun j=>hrep ⟨y j,hy j⟩) hind

end FactorWidthSaturation

#print axioms FactorWidthSaturation.Upper
#print axioms FactorWidthSaturation.upperEquiv
#print axioms FactorWidthSaturation.two_mul_upper_card
#print axioms FactorWidthSaturation.upper_card
#print axioms FactorWidthSaturation.symCoeff_symmetric
#print axioms FactorWidthSaturation.symCoeff_lift
#print axioms FactorWidthSaturation.coeff_upper_bound
#print axioms FactorWidthSaturation.basis_coordinates
