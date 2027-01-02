import LinearMoments
noncomputable section
namespace MeyerSign
open scoped BigOperators Classical
variable {P Q : Type*} [AddGroup P] [AddGroup Q] [Fintype P] [Fintype Q]

theorem uniform_surjective_hom_sum (f : P→+Q) (hf:Function.Surjective f) (h : Q→ℝ) :
    (∑ p:P,h (f p))=(Nat.card f.ker:ℝ)*∑ q:Q,h q := by
  classical
  have hcard (q : Q) : Fintype.card {p : P // f p=q}=Nat.card f.ker :=
    (Fintype.card_congr (f.fiberEquivKerOfSurjective hf q)).trans Nat.card_eq_fintype_card.symm
  calc
    _ = ∑ q:Q,∑ p:{p:P // f p=q},h q := by
      calc
        _ = ∑ z : Σ q:Q,{p:P // f p=q},h z.1 := Fintype.sum_equiv (Equiv.sigmaFiberEquiv f).symm _ _ (fun p=>rfl)
        _ = _ := Fintype.sum_sigma _
    _ = _ := by
      rw [Finset.mul_sum]
      apply Finset.sum_congr rfl
      intro q _
      simp [hcard q,nsmul_eq_mul]

variable (F : Type*) [Field F] [Fintype F] [CharP F 2] [Algebra (ZMod 2) F]

def codeMap : Param F→+(F→ZMod 2) where
  toFun p:=exponent F p
  map_zero':=by ext x; simp [exponent]
  map_add' p q:=by ext x; exact exponent_add F p q x

abbrev Code := (codeMap F).range

noncomputable instance codeFintype : Fintype (Code F) := Fintype.ofFinite _

def codeSurj : Param F→+Code F := (codeMap F).rangeRestrict

omit [Fintype F] [CharP F 2] in
theorem codeSurj_surjective : Function.Surjective (codeSurj F):=
  (codeMap F).rangeRestrict_surjective

def codeSign (c : Code F) (x : F) : ℝ := bitSign (c.val x)

omit [Fintype F] [CharP F 2] in
theorem codeSign_surj (p : Param F) (x : F) : codeSign F (codeSurj F p) x=sign F p x := rfl

theorem bitSign_injective : Function.Injective bitSign := by
  intro b c
  rcases zmod_two_cases b with rfl|rfl <;> rcases zmod_two_cases c with rfl|rfl <;> norm_num [bitSign_zero,bitSign_one]

omit [Fintype F] [CharP F 2] in
theorem codeSign_injective : Function.Injective (codeSign F) := by
  intro b c h
  apply Subtype.ext
  funext x
  exact bitSign_injective (congrFun h x)

omit [Fintype F] [CharP F 2] in
theorem codeSign_add (b c : Code F) (x : F) :
    codeSign F (b+c) x=codeSign F b x*codeSign F c x:=bitSign_add _ _

omit [CharP F 2] in
theorem code_card_bound : Fintype.card (Code F)≤2*(Fintype.card F)^2 := by
  have h := Fintype.card_le_of_surjective (codeSurj F) (codeSurj_surjective F)
  simpa [Param,Fintype.card_prod,ZMod.card,pow_two,mul_assoc,mul_comm,mul_left_comm] using h

omit [Fintype F] [CharP F 2] in
theorem codeSign_sq (c : Code F) (x : F) : codeSign F c x^2=1:=bitSign_sq _

theorem code_orthogonal : ProductOrthogonal (codeSign F) := by
  intro T hT hc
  have h:=uniform_surjective_hom_sum (codeSurj F) (codeSurj_surjective F) (fun c=>∏x∈T,codeSign F c x)
  simp_rw [codeSign_surj] at h
  rw [fourwise_product_zero F T hT hc] at h
  have hk : (Nat.card (codeSurj F).ker:ℝ)≠0 := by exact_mod_cast (Nat.card_pos (α:=(codeSurj F).ker)).ne'
  exact (mul_eq_zero.mp h.symm).resolve_left hk

omit [CharP F 2] in
theorem code_average_equal (h : Code F→ℝ) :
    (∑ p:Param F,h (codeSurj F p))/(Fintype.card (Param F):ℝ)=
      (∑ c:Code F,h c)/(Fintype.card (Code F):ℝ) := by
  have he:=uniform_surjective_hom_sum (codeSurj F) (codeSurj_surjective F) h
  have hc:=uniform_surjective_hom_sum (codeSurj F) (codeSurj_surjective F) (fun _=>1)
  simp only [Finset.sum_const,Finset.card_univ,nsmul_eq_mul,mul_one] at hc
  rw [he,hc]
  have hK : (Nat.card (codeSurj F).ker:ℝ)≠0 := by exact_mod_cast (Nat.card_pos (α:=(codeSurj F).ker)).ne'
  have hC : (Fintype.card (Code F):ℝ)≠0 := by exact_mod_cast Fintype.card_pos.ne'
  field_simp

theorem punctured_orthogonal {I : Type*} [Fintype I] (e : I↪F) :
    ProductOrthogonal (fun c : Code F=>fun i:I=>codeSign F c (e i)) := by
  intro T hT hc
  have h:=code_orthogonal F (T.map e) (Finset.map_nonempty.mpr hT) (by simpa)
  simpa [Finset.prod_map] using h

omit [CharP F 2] in
theorem trace_square (x : F) :
    Algebra.trace (ZMod 2) F (x^2)=Algebra.trace (ZMod 2) F x := by
  have h:=Algebra.trace_eq_of_algEquiv (FiniteField.frobeniusAlgEquivOfAlgebraic (ZMod 2) F) x
  simpa [FiniteField.coe_frobeniusAlgEquivOfAlgebraic,ZMod.card] using h

omit [CharP F 2] in
theorem trace_square_coefficient (b : F) :
    ∃ d : F,∀x,Algebra.trace (ZMod 2) F (b*x^2)=Algebra.trace (ZMod 2) F (d*x) := by
  let e:=FiniteField.frobeniusAlgEquivOfAlgebraic (ZMod 2) F
  let d:=e.symm b
  have hd:e d=b:=e.apply_symm_apply _
  have hd' : d^2=b:=by simpa [e,FiniteField.coe_frobeniusAlgEquivOfAlgebraic,ZMod.card] using hd
  refine ⟨d,?_⟩
  intro x
  rw [← hd',← mul_pow,trace_square]

omit [Fintype F] [Algebra (ZMod 2) F] in
theorem cube_translate (x t : F) :
    (x+t)^3=x^3+t*x^2+t^2*x+t^3 := by
  have h2:(2:F)=0:=CharP.cast_eq_zero F 2
  have h3:(3:F)=1:=by calc
    (3:F)=2+1:=by norm_num
    _=1:=by rw [h2,zero_add]
  ring_nf
  simp [h3]

theorem exponent_translate (p : Param F) (t : F) :
    ∃ q : Param F,∀x,exponent F p (x+t)=exponent F q x := by
  obtain ⟨d,hd⟩:=trace_square_coefficient F (p.2.1*t)
  let q:Param F:=(p.1+p.2.1*t^2+d,p.2.1,p.2.2+Algebra.trace (ZMod 2) F (p.1*t+p.2.1*t^3))
  refine ⟨q,?_⟩
  intro x
  unfold exponent
  rw [cube_translate]
  have he : p.1*(x+t)+p.2.1*(x^3+t*x^2+t^2*x+t^3)=
      ((p.1+p.2.1*t^2)*x+p.2.1*x^3)+(p.2.1*t*x^2)+(p.1*t+p.2.1*t^3):=by ring
  rw [he,map_add,map_add,hd]
  dsimp [q]
  rw [show (p.1+p.2.1*t^2+d)*x+p.2.1*x^3=(p.1+p.2.1*t^2)*x+p.2.1*x^3+d*x by ring,map_add]
  simp only [map_add]
  abel

omit [Fintype F] [CharP F 2] in
theorem exponent_scale (p : Param F) (t : F) :
    ∃ q : Param F,∀x,exponent F p (t*x)=exponent F q x := by
  refine ⟨(p.1*t,p.2.1*t^3,p.2.2),?_⟩
  intro x
  unfold exponent
  congr 1
  congr 1
  ring

theorem code_translate_closed (c : Code F) (t : F) : ∃ d : Code F,∀ x,codeSign F c (x+t)=codeSign F d x := by
  obtain ⟨p,rfl⟩:=codeSurj_surjective F c
  obtain ⟨q,hq⟩:=exponent_translate F p t
  exact ⟨codeSurj F q,fun x=>by simp [codeSign_surj,sign,hq]⟩

omit [Fintype F] [CharP F 2] in
theorem code_scale_closed (c : Code F) (t : F) : ∃ d : Code F,∀ x,codeSign F c (t*x)=codeSign F d x := by
  obtain ⟨p,rfl⟩:=codeSurj_surjective F c
  obtain ⟨q,hq⟩:=exponent_scale F p t
  exact ⟨codeSurj F q,fun x=>by simp [codeSign_surj,sign,hq]⟩

end MeyerSign

#print axioms MeyerSign.uniform_surjective_hom_sum
#print axioms MeyerSign.codeMap
#print axioms MeyerSign.Code
#print axioms MeyerSign.codeFintype
#print axioms MeyerSign.codeSurj
#print axioms MeyerSign.codeSurj_surjective
#print axioms MeyerSign.codeSign
#print axioms MeyerSign.codeSign_surj
#print axioms MeyerSign.bitSign_injective
#print axioms MeyerSign.codeSign_injective
#print axioms MeyerSign.codeSign_add
#print axioms MeyerSign.code_card_bound
#print axioms MeyerSign.codeSign_sq
#print axioms MeyerSign.code_orthogonal
#print axioms MeyerSign.code_average_equal
#print axioms MeyerSign.punctured_orthogonal
#print axioms MeyerSign.trace_square
#print axioms MeyerSign.trace_square_coefficient
#print axioms MeyerSign.cube_translate
#print axioms MeyerSign.exponent_translate
#print axioms MeyerSign.exponent_scale
#print axioms MeyerSign.code_translate_closed
#print axioms MeyerSign.code_scale_closed
