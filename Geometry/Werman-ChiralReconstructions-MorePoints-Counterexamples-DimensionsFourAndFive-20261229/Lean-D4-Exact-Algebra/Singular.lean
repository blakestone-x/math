import Pencil
namespace Werman4
open Matrix

theorem determinant_pencil (alpha beta : ℝ) :
    det (alpha•F0+beta•H) =
      beta*(5948985580825*alpha^2-3098379056996936092304460968460*alpha*beta+
       1173766122720627050952339096504268659359205414740*beta^2) := by
  rw [det_fin_three]
  norm_num [F0,H,Matrix.add_apply,Matrix.smul_apply]
  ring

theorem discriminant_negative :
  (-3098379056996936092304460968460 : ℝ)^2 -
    4*5948985580825*1173766122720627050952339096504268659359205414740 =
      -18330918176466288029544500625408039802620674988114494550670400 := by norm_num

theorem singular_pencil_only (alpha beta : ℝ) (h : det (alpha•F0+beta•H)=0) :
    beta=0 := by
  rw [determinant_pencil] at h
  rcases mul_eq_zero.mp h with h|h
  · exact h
  · by_contra hb
    have hsq : 0 < beta^2 := sq_pos_of_ne_zero hb
    have hi :
      4*(5948985580825 : ℝ)*
        (5948985580825*alpha^2-3098379056996936092304460968460*alpha*beta+
       1173766122720627050952339096504268659359205414740*beta^2) =
      (2*5948985580825*alpha-3098379056996936092304460968460*beta)^2+
       18330918176466288029544500625408039802620674988114494550670400*beta^2 := by ring
    rw [h,mul_zero] at hi
    have hpos : 0 < (18330918176466288029544500625408039802620674988114494550670400 : ℝ)*beta^2 :=
      mul_pos (by norm_num) hsq
    have hs := sq_nonneg (2*5948985580825*alpha-3098379056996936092304460968460*beta)
    linarith

theorem singular_equation_unique (F : Matrix (Fin 3) (Fin 3) ℝ)
    (he : Equations F) (hd : F.det=0) : ∃ alpha : ℝ, F=alpha•F0 := by
  obtain ⟨alpha,beta,h⟩ := equation_pencil F he
  rw [h] at hd
  have hb := singular_pencil_only alpha beta hd
  exact ⟨alpha,by simpa [hb] using h⟩

noncomputable def l (i : Fin 7) (j : Fin 2) : ℝ := Ug i ⟨j.val,by omega⟩
noncomputable def r (i : Fin 7) : ℝ := if i=0 ∨ i=1 then 501/500 else if i=6 then -1 else 1

theorem no_positive_diagonal (T : Matrix (Fin 2) (Fin 2) ℝ) (d : Fin 7 → ℝ)
    (hd : ∀ i, 0<d i) (he : ∀ i, T *ᵥ l i = (d i/r i) • l i) : False := by
  have h00 := congrFun (he 0) 0
  have h10 := congrFun (he 1) 0
  have h60 := congrFun (he 6) 0
  norm_num [Matrix.mulVec,dotProduct,Fin.sum_univ_two,l,Ug,r,Pi.smul_apply] at h00 h10 h60
  have hk : ¬((6 : Fin 7)=0 ∨ (6 : Fin 7)=1) := by decide
  rw [if_neg hk] at h60
  have hp := hd 0
  have hn := hd 6
  linarith

end Werman4

#print axioms Werman4.determinant_pencil
#print axioms Werman4.discriminant_negative
#print axioms Werman4.singular_pencil_only
#print axioms Werman4.singular_equation_unique
#print axioms Werman4.no_positive_diagonal
