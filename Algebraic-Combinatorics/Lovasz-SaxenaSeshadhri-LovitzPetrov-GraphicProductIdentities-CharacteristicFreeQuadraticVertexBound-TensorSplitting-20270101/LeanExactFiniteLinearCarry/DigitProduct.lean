import WeightedExpansions
namespace GraphicCarry
open MvPolynomial Classical
variable {ι R:Type*} [Finite ι] [CommSemiring R]
def stretch (p l:ℕ) (e:ι→ℕ) : ι→ℕ := fun i=>p^l*e i
omit [Finite ι] in theorem stretch_value_cons (p l:ℕ) (e:ι→ℕ) (es:List (ι→ℕ)) :
    stretch p l (vectorValue p (e::es))=stretch p l e+stretch p (l+1) (vectorValue p es) := by
  funext i
  simp [stretch,vectorValue,atCoord,value,pow_succ]
  ring
theorem sum_map_flatMap {A B S:Type*} [AddMonoid S] (L:List A) (f:A→List B) (g:B→S) :
    ((L.flatMap f).map g).sum=(L.map fun a=>((f a).map g).sum).sum := by
  induction L with
  | nil=>rfl
  | cons a L ih=>simp [List.flatMap_cons,List.map_append,List.sum_append,ih]
theorem sum_map_left_mul {A S:Type*} [Semiring S] (L:List A) (f:A→S) (x:S) :
    (L.map fun a=>x*f a).sum=x*(L.map f).sum := by
  induction L with
  | nil=>simp
  | cons a L ih=>simp [ih,mul_add]
theorem sum_map_right_mul {A S:Type*} [Semiring S] (L:List A) (f:A→S) (x:S) :
    (L.map fun a=>f a*x).sum=(L.map f).sum*x := by
  induction L with
  | nil=>simp
  | cons a L ih=>simp [ih,add_mul]
noncomputable def expandedAt (p l:ℕ) (As:List (List ((ι→ℕ)×R))) : MvPolynomial ι R :=
  ((expansions As).map fun a=>mono (stretch p l (vectorValue p a.1)) a.2).sum
noncomputable def localAt (p l:ℕ) (A:List ((ι→ℕ)×R)) : MvPolynomial ι R :=
  (A.map fun a=>mono (stretch p l a.1) a.2).sum
noncomputable def productAt (p:ℕ) : ℕ→List (List ((ι→ℕ)×R))→MvPolynomial ι R
  | _,[]=>1
  | l,A::As=>localAt p l A*productAt p (l+1) As
theorem expandedAt_eq_product (p l:ℕ) (As:List (List ((ι→ℕ)×R))) :
    expandedAt p l As=productAt p l As := by
  induction As generalizing l with
  | nil=>
    have h : stretch p l (vectorValue p ([]:List (ι→ℕ)))=0:=by funext i; simp [stretch,vectorValue,atCoord,value]
    have hz:Finsupp.equivFunOnFinite.symm (0:ι→ℕ)=0:=by ext i; rfl
    simp [expandedAt,expansions,h,productAt,mono,hz]
  | cons A As ih=>
    unfold expandedAt
    rw [expansions,sum_map_flatMap]
    simp only [List.map_map,Function.comp_def,stretch_value_cons,←mono_mul]
    simp_rw [sum_map_left_mul]
    change (A.map fun a=>mono (stretch p l a.1) a.2*expandedAt p (l+1) As).sum=_
    rw [sum_map_right_mul,ih]
    rfl
theorem expansionPoly_eq_product (p:ℕ) (As:List (List ((ι→ℕ)×R))) :
    expansionPoly p As=productAt p 0 As := by
  rw [←expandedAt_eq_product]
  have h (e:ι→ℕ) : stretch p 0 e=e:=by funext i; simp [stretch]
  simp [expansionPoly,expandedAt,h]
theorem actual_product_coefficient_carry {p q:ℕ} (hp:2≤p) (As:List (List ((ι→ℕ)×R)))
    (hA:∀ A∈As,∀ a∈A,∀ i,a.1 i≤q*(p-1)) (zs:List (ι→ℕ))
    (hlen:As.length=zs.length) (hz:∀ z∈zs,∀ i,z i<p) :
    coeff (Finsupp.equivFunOnFinite.symm (vectorValue p zs)) (productAt p 0 As) =
      ((expansions As).map fun a=>if boundedPath p q a.1 zs then a.2 else 0).sum := by
  rw [←expansionPoly_eq_product,coefficient_is_bounded_path_sum hp As hA zs hlen hz]
end GraphicCarry

#print axioms GraphicCarry.stretch
#print axioms GraphicCarry.stretch_value_cons
#print axioms GraphicCarry.sum_map_flatMap
#print axioms GraphicCarry.sum_map_left_mul
#print axioms GraphicCarry.sum_map_right_mul
#print axioms GraphicCarry.expandedAt
#print axioms GraphicCarry.localAt
#print axioms GraphicCarry.productAt
#print axioms GraphicCarry.expandedAt_eq_product
#print axioms GraphicCarry.expansionPoly_eq_product
#print axioms GraphicCarry.actual_product_coefficient_carry
