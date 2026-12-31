import Quadratic.Pure
import Kakeya.OddSquares
open scoped BigOperators
namespace Quadratic
universe u
variable (F : Type u) [Field F] [Fintype F] [DecidableEq F]

theorem image_precomp {X Y Z : Type*} [Fintype X] [Fintype Y] [DecidableEq Z]
    (f : X→Z) (e : Y≃X) : image (fun x=>f (e x))=image f := by
  ext y
  simp only [image,Finset.mem_image,Finset.mem_univ,true_and]
  constructor
  · rintro ⟨x,h⟩; exact ⟨e x,h⟩
  · rintro ⟨x,h⟩; exact ⟨e.symm x,by rwa [e.apply_symm_apply]⟩

theorem image_postcomp_card {X Y Z : Type*} [Fintype X] [DecidableEq Y] [DecidableEq Z]
    (f : X→Y) (e : Y≃Z) : (image (fun x=>e (f x))).card=(image f).card := by
  unfold image
  change (Finset.univ.image (e ∘ f)).card=_
  rw [←Finset.image_image,Finset.card_image_of_injective _ e.injective]

theorem basis_card (Q : Quad F) (u v : V F) (h : det F u v≠0)
    (alpha beta a c : F)
    (he : ∀ x : V F,eval F Q (T F u v x)=T F u v (diagonal F alpha beta a c x)+Q.k) :
    (K F (eval F Q)).card=(K F (diagonal F alpha beta a c)).card := by
  let e : V F≃V F := basisEquiv F u v h
  let e1 : F×V F≃F×V F := Equiv.prodCongr (Equiv.refl F) e
  let e2 : F×V F≃F×V F := Equiv.prodCongr (Equiv.refl F) (e.trans (Equiv.addRight Q.k))
  have hm (p : F×V F) : out F (eval F Q) (e1 p)=e2 (out F (diagonal F alpha beta a c) p) := by
    change (p.1,p.1•T F u v p.2+eval F Q (T F u v p.2))=(p.1,T F u v (p.1•p.2+diagonal F alpha beta a c p.2)+Q.k)
    apply Prod.ext
    · rfl
    change p.1•T F u v p.2+eval F Q (T F u v p.2)=T F u v (p.1•p.2+diagonal F alpha beta a c p.2)+Q.k
    rw [he,T_add,T_smul]
    abel
  unfold K
  rw [←image_precomp (out F (eval F Q)) e1]
  simp_rw [hm]
  exact image_postcomp_card (out F (diagonal F alpha beta a c)) e2

def uni (alpha a s x : F) : F := alpha*x^2+(s+a)*x
def uniCard (alpha a s : F) : ℕ := (image (uni F alpha a s)).card

theorem diagonal_card (alpha beta a c : F) :
    (K F (diagonal F alpha beta a c)).card=∑ s : F,uniCard F alpha a s*uniCard F beta c s := by
  have he : K F (diagonal F alpha beta a c)=
      Kakeya.globalPlaneImage F (fun x=>alpha*x^2+a*x) (fun _ y=>beta*y^2+c*y) := by
    unfold K image Kakeya.globalPlaneImage
    apply congrArg (fun f : F×V F→F×V F=>Finset.univ.image f)
    funext x
    apply Prod.ext
    · rfl
    · apply Prod.ext <;> simp [out,diagonal,Kakeya.line,smul_eq_mul]
  rw [he,Kakeya.global_plane_card,Kakeya.planeSize]
  simp_rw [Kakeya.independent_plane_image,Finset.card_product]
  have hs (alpha a s : F) : Kakeya.lineImage F (fun x=>alpha*x^2+a*x) s=image (uni F alpha a s) := by
    unfold Kakeya.lineImage image
    apply congrArg (fun f : F→F=>Finset.univ.image f)
    funext x; unfold Kakeya.line uni; ring
  simp_rw [hs,uniCard]

theorem uni_linear (a s : F) :
    uniCard F 0 a s=if s= -a then 1 else Fintype.card F := by
  by_cases h : s= -a
  · have he : ∀ x,uni F 0 a s x=0 := by intro x;simp [uni,h]
    unfold uniCard image
    rw [show uni F 0 a s=(fun _=>0) from funext he]
    have hs : Finset.univ.image (fun _ : F=> (0:F))={0} := by
      ext x
      constructor
      · intro hx; obtain ⟨_,_,he⟩ := Finset.mem_image.mp hx; simp [←he]
      · intro hx; have hx' := Finset.mem_singleton.mp hx; exact Finset.mem_image.mpr ⟨0,Finset.mem_univ _,hx'.symm⟩
    simp [h,hs]
  · have h'  : s+a≠0 := by intro h0;exact h (eq_neg_of_add_eq_zero_left h0)
    have hs : image (uni F 0 a s)=Finset.univ := by
      ext x
      simp only [image,Finset.mem_image,Finset.mem_univ,true_and,iff_true]
      refine ⟨x/(s+a),?_⟩
      simp [uni]
      field_simp [h']
    simp [uniCard,hs,h]

def mulEquiv (a : F) (ha : a≠0) : F≃F :=
  ⟨fun x=>a*x,fun x=>x/a,fun x=>by field_simp [ha],fun x=>by field_simp [ha]⟩

theorem uni_odd_quad (alpha a s : F) (ha : alpha≠0) (hodd : Fintype.card F%2=1) :
    uniCard F alpha a s=Kakeya.b F := by
  have he (x : F) : uni F alpha a s x=mulEquiv F alpha ha (Kakeya.line F (Kakeya.square F) ((s+a)/alpha) x) := by
    change alpha*x^2+(s+a)*x=alpha*(((s+a)/alpha)*x+x^2)
    field_simp [ha]
    ring
  unfold uniCard
  rw [show uni F alpha a s=_ from funext he,image_postcomp_card]
  exact Kakeya.odd_square_image F _ (Kakeya.odd_two_ne_zero F hodd) hodd

theorem uni_even_quad (alpha a s : F) (ha : alpha≠0) (h2 : (2:F)=0) :
    (uniCard F alpha a s:ℚ)=(Fintype.card F:ℚ)/2*(if s= -a then 2 else 1) := by
  have he (x : F) : uni F alpha a s x=mulEquiv F alpha ha (Kakeya.squareLine F 0 ((s+a)/alpha) x) := by
    change alpha*x^2+(s+a)*x=alpha*(x^2+((s+a)/alpha+0)*x)
    field_simp [ha]
    ring
  unfold uniCard
  rw [show uni F alpha a s=_ from funext he,image_postcomp_card]
  change ((Kakeya.squareImage F 0 ((s+a)/alpha)).card:ℚ)=_
  rw [Kakeya.square_image_card_rat F 0 _ h2]
  have hh : (s+a)/alpha=0 ↔ s= -a := by rw [div_eq_zero_iff]; simp [ha]; exact add_eq_zero_iff_eq_neg
  simp [hh]

end Quadratic

#print axioms Quadratic.image_precomp
#print axioms Quadratic.image_postcomp_card
#print axioms Quadratic.basis_card
#print axioms Quadratic.uni
#print axioms Quadratic.uniCard
#print axioms Quadratic.diagonal_card
#print axioms Quadratic.uni_linear
#print axioms Quadratic.mulEquiv
#print axioms Quadratic.uni_odd_quad
#print axioms Quadratic.uni_even_quad
