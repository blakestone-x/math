import VanWerde.Counts
namespace VanWerde
open scoped Matrix

def GaussSquare (u v x y : ℤ) : ℤ×ℤ :=
  ((u^2-v^2)*x-2*u*v*y,2*u*v*x+(u^2-v^2)*y)

theorem odd_norm_coefficients (u v : ℤ) (h : (u^2+v^2)%2=1) :
    (u^2-v^2)%2=1 ∧ (2*u*v)%2=0 := by
  constructor
  · omega
  · rw [show 2*u*v=2*(u*v) by ring]
    omega

theorem gaussian_square_parity (u v x y : ℤ) (h : (u^2+v^2)%2=1) :
    (GaussSquare u v x y).1%2=x%2 ∧ (GaussSquare u v x y).2%2=y%2 := by
  obtain ⟨h1,h2⟩ := odd_norm_coefficients u v h
  unfold GaussSquare
  constructor
  · change ((u^2-v^2)*x-2*u*v*y)%2=x%2
    rw [Int.sub_emod,Int.mul_emod,h1,one_mul,Int.mul_emod,h2,zero_mul]
    omega
  · change (2*u*v*x+(u^2-v^2)*y)%2=y%2
    rw [Int.add_emod,Int.mul_emod,h2,zero_mul,Int.mul_emod,h1,one_mul]
    omega

theorem even_imag_lattice (u v : ℤ) (h : (u^2+v^2)%2=1) (z : ℤ×ℤ) :
    (∃ x y : ℤ, z=GaussSquare u v x y) ∧ z.2%2=0 ↔
    ∃ x y : ℤ, z=GaussSquare u v x (2*y) := by
  constructor
  · rintro ⟨⟨x,y,rfl⟩,hy⟩
    have H := (gaussian_square_parity u v x y h).2
    refine ⟨x,y/2,?_⟩
    rw [show 2*(y/2)=y by omega]
  · rintro ⟨x,y,rfl⟩
    refine ⟨⟨x,2*y,rfl⟩,?_⟩
    rw [(gaussian_square_parity u v x (2*y) h).2]
    omega

def evenBasis (u v : ℤ) : Matrix (Fin 2) (Fin 2) ℤ :=
    !![u^2-v^2,-4*u*v;2*u*v,2*(u^2-v^2)]

theorem even_basis_image (u v x y : ℤ) :
    (evenBasis u v).mulVec ![x,y] =
    ![(GaussSquare u v x (2*y)).1,(GaussSquare u v x (2*y)).2] := by
  funext i
  fin_cases i <;> simp [evenBasis,GaussSquare,Matrix.mulVec,dotProduct,Fin.sum_univ_two] <;> ring

theorem even_basis_det (u v : ℤ) : (evenBasis u v).det=2*(u^2+v^2)^2 := by
  simp [evenBasis,Matrix.det_fin_two]
  ring

theorem gaussian_square_norm (u v x y : ℤ) :
    (GaussSquare u v x y).1^2+(GaussSquare u v x y).2^2 =
      (u^2+v^2)^2*(x^2+y^2) := by
  simp [GaussSquare]
  ring

theorem gaussian_square_minimum (u v x y : ℤ) (hn : x≠0 ∨ y≠0) :
    (u^2+v^2)^2 ≤ (GaussSquare u v x y).1^2+(GaussSquare u v x y).2^2 := by
  rw [gaussian_square_norm]
  have H : 1≤x^2+y^2 := by
    rcases hn with h|h
    · have Hx : x≤ -1 ∨ 1≤x := by omega
      rcases Hx with Hx|Hx <;> nlinarith [sq_nonneg y,sq_nonneg (x-1),sq_nonneg (x+1)]
    · have Hy : y≤ -1 ∨ 1≤y := by omega
      rcases Hy with Hy|Hy <;> nlinarith [sq_nonneg x,sq_nonneg (y-1),sq_nonneg (y+1)]
  nlinarith [mul_nonneg (sq_nonneg (u^2+v^2)) (sub_nonneg.mpr H)]

end VanWerde

#print axioms VanWerde.odd_norm_coefficients
#print axioms VanWerde.gaussian_square_parity
#print axioms VanWerde.even_imag_lattice
#print axioms VanWerde.even_basis_image
#print axioms VanWerde.even_basis_det
#print axioms VanWerde.gaussian_square_norm
#print axioms VanWerde.gaussian_square_minimum
