import FrobeniusFactors


namespace GraphicCarry
open MvPolynomial Classical
variable {ι R:Type*} [Finite ι] [CommSemiring R]
noncomputable def mono (d:ι→ℕ) (a:R) : MvPolynomial ι R :=
  monomial (Finsupp.equivFunOnFinite.symm d) a
theorem mono_mul (a b:ι→ℕ) (x y:R) :
    mono a x*mono b y=mono (a+b) (x*y) := by
  classical
  unfold mono
  rw [monomial_mul]
  have h : Finsupp.equivFunOnFinite.symm a + Finsupp.equivFunOnFinite.symm b=Finsupp.equivFunOnFinite.symm (a+b):=by
    ext i
    simp [Finsupp.coe_add]
  rw [h]
theorem mono_coeff (a b:ι→ℕ) (x:R) :
    coeff (Finsupp.equivFunOnFinite.symm b) (mono a x)=if a=b then x else 0 := by
  classical
  unfold mono
  rw [coeff_monomial]
  simp
def expansions : List (List ((ι→ℕ)×R)) → List (List (ι→ℕ)×R)
  | [] => [([],1)]
  | A::As => A.flatMap fun a=> (expansions As).map fun b=>(a.1::b.1,a.2*b.2)
noncomputable def expansionPoly (p:ℕ) (As:List (List ((ι→ℕ)×R))) : MvPolynomial ι R :=
  ((expansions As).map fun a=>mono (vectorValue p a.1) a.2).sum
theorem coefficient_is_expansion_sum (p:ℕ) (As:List (List ((ι→ℕ)×R))) (zs:List (ι→ℕ)) :
    coeff (Finsupp.equivFunOnFinite.symm (vectorValue p zs)) (expansionPoly p As) =
      ((expansions As).map fun a=>if vectorValue p a.1=vectorValue p zs then a.2 else 0).sum := by
  classical
  unfold expansionPoly
  -- coefficient linearity over arbitrary finite lists
  induction expansions As with
  | nil=>simp
  | cons e es ih=>simp only [List.map_cons,List.sum_cons,coeff_add,mono_coeff,ih]
omit [Finite ι] in theorem expansion_length {As:List (List ((ι→ℕ)×R))} {b:List (ι→ℕ)×R}
    (hb:b∈expansions As) : b.1.length=As.length := by
  induction As generalizing b with
  | nil=>simp [expansions] at hb; subst b; rfl
  | cons A As ih=>
    simp only [expansions,List.mem_flatMap,List.mem_map] at hb
    obtain ⟨a,ha,c,hc,rfl⟩:=hb
    simp [ih hc]
omit [Finite ι] in theorem expansion_digits_bound {q p:ℕ} {As:List (List ((ι→ℕ)×R))}
    (H:∀ A∈As,∀ a∈A,∀ i,a.1 i≤q*(p-1)) {b:List (ι→ℕ)×R} (hb:b∈expansions As) :
    ∀ e∈b.1,∀ i,e i≤q*(p-1) := by
  induction As generalizing b with
  | nil=>simp [expansions] at hb; subst b; simp
  | cons A As ih=>
    simp only [expansions,List.mem_flatMap,List.mem_map] at hb
    obtain ⟨a,ha,c,hc,rfl⟩:=hb
    intro e he i
    rcases List.mem_cons.mp he with rfl|he
    · exact H A (by simp) a ha i
    · exact ih (fun A' hA'=>H A' (by simp [hA'])) hc e he i
theorem coefficient_is_bounded_path_sum {p q:ℕ} (hp:2≤p) (As:List (List ((ι→ℕ)×R)))
    (hA:∀ A∈As,∀ a∈A,∀ i,a.1 i≤q*(p-1)) (zs:List (ι→ℕ))
    (hlen:As.length=zs.length) (hz:∀ z∈zs,∀ i,z i<p) :
    coeff (Finsupp.equivFunOnFinite.symm (vectorValue p zs)) (expansionPoly p As) =
      ((expansions As).map fun a=>if boundedPath p q a.1 zs then a.2 else 0).sum := by
  classical
  rw [coefficient_is_expansion_sum]
  congr 1
  apply List.map_congr_left
  intro a ha
  rw [boundedPath_iff hp ((expansion_length ha).trans hlen) (expansion_digits_bound hA ha) hz]
end GraphicCarry

#print axioms GraphicCarry.mono
#print axioms GraphicCarry.mono_mul
#print axioms GraphicCarry.mono_coeff
#print axioms GraphicCarry.expansions
#print axioms GraphicCarry.expansionPoly
#print axioms GraphicCarry.coefficient_is_expansion_sum
#print axioms GraphicCarry.expansion_length
#print axioms GraphicCarry.expansion_digits_bound
#print axioms GraphicCarry.coefficient_is_bounded_path_sum
