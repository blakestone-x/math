import Walsh.Count
namespace Walsh
/-- The exact affine map used in §6 on positive quartic solutions. -/
def quarticMap (p : ℤ) (xy : ℤ×ℤ) : ℤ×ℤ := (p*xy.2^2,p*xy.2*xy.1)
theorem quartic_on_curve {p q x y : ℤ} (h : x^2-p*y^4=-q) :
    (quarticMap p (x,y)).2^2=(quarticMap p (x,y)).1^3-p*q*(quarticMap p (x,y)).1 := by
  simp [quarticMap]
  calc
    (p*y*x)^2=p^2*y^2*x^2 := by ring
    _=p^2*y^2*(p*y^4-q) := by rw [show x^2=p*y^4-q by linarith]
    _=(p*y^2)^3-p*q*(p*y^2) := by ring
theorem quartic_map_inj {p : ℤ} (hp : 0<p) :
    Set.InjOn (quarticMap p) {xy : ℤ×ℤ | 0<xy.2} := by
  rintro ⟨x,y⟩ hy ⟨z,w⟩ hw h
  have h1 := congrArg Prod.fst h
  have h2 := congrArg Prod.snd h
  change p*y^2=p*w^2 at h1
  change p*y*x=p*w*z at h2
  have hy' : 0<y := hy
  have hw' : 0<w := hw
  have hsq : y^2=w^2 := mul_left_cancel₀ hp.ne' h1
  have he : y=w := by nlinarith [sq_nonneg (y-w)]
  subst w
  have he' : x=z := mul_left_cancel₀ (mul_pos hp hy').ne' h2
  simp [he']
/-- The exact integral short-Weierstrass coordinate change of §4. -/
def shortMap (A : ℤ) (xy : ℤ×ℤ) : ℤ×ℤ := (9*xy.1+3*A,27*xy.2)
theorem short_map_inj (A : ℤ) : Function.Injective (shortMap A) := by
  rintro ⟨x,y⟩ ⟨z,w⟩ h
  have h1 := congrArg Prod.fst h
  have h2 := congrArg Prod.snd h
  change 9*x+3*A=9*z+3*A at h1
  change 27*y=27*w at h2
  have hx : x=z := by omega
  have hy : y=w := by omega
  simp [hx,hy]
theorem short_map_equation {A B x y : ℤ} (h : y^2=x^3+A*x^2+B*x) :
    (shortMap A (x,y)).2^2 = (shortMap A (x,y)).1^3+
      27*(3*B-A^2)*(shortMap A (x,y)).1+27*(2*A^3-9*A*B) := by
  simp [shortMap]
  calc
    (27*y)^2=729*y^2 := by ring
    _=729*(x^3+A*x^2+B*x) := by rw [h]
    _=_ := by ring
end Walsh

#print axioms Walsh.quarticMap
#print axioms Walsh.quartic_on_curve
#print axioms Walsh.quartic_map_inj
#print axioms Walsh.shortMap
#print axioms Walsh.short_map_inj
#print axioms Walsh.short_map_equation
