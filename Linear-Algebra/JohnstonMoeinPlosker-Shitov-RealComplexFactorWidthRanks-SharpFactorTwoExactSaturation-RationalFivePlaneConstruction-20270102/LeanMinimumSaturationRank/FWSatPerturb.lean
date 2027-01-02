import FWSatBoundary
import Mathlib.Data.Finite.Card
import Mathlib.Logic.Equiv.Option

noncomputable section
open scoped Matrix

namespace FactorWidthSaturation
open Matrix
open scoped Matrix
variable {n J : Type*} [Fintype n] [Fintype J]

def symCoeff (x y : J→n→ℝ) (p : J×Fin 3) : Matrix n n ℝ :=
  fun a b=> ![x p.1 a*x p.1 b,y p.1 a*y p.1 b,x p.1 a*y p.1 b+y p.1 a*x p.1 b] p.2

def mixedFactor (x y : J→n→ℝ) (F : J→Fin 2→Fin 2→ℝ) : Matrix n (J×Fin 2) ℝ :=
  fun a l=>F l.1 l.2 0*x l.1 a+F l.1 l.2 1*y l.1 a

omit [Fintype n] [Fintype J] in
theorem mixed_outer (x y : J→n→ℝ) (F : J→Fin 2→Fin 2→ℝ) (j : J) (a b : n) :
    (∑ l : Fin 2,mixedFactor x y F a (j,l)*mixedFactor x y F b (j,l)) =
      (∑ l : Fin 2,F j l 0^2)*(x j a*x j b) +
      (∑ l : Fin 2,F j l 1^2)*(y j a*y j b) +
      (∑ l : Fin 2,F j l 0*F j l 1)*(x j a*y j b+y j a*x j b) := by
  simp [mixedFactor,Fin.sum_univ_two]
  ring

omit [Fintype n] in
theorem coeff_dependence_entry (x y : J→n→ℝ) (g : J×Fin 3→ℝ)
    (h : ∑ p,g p • symCoeff x y p=0) (a b : n) :
      ∑ j,(g (j,0)*(x j a*x j b)+g (j,1)*(y j a*y j b)+
        g (j,2)*(x j a*y j b+y j a*x j b))=0 := by
  have hh := congrFun (congrFun h a) b
  simp only [Matrix.sum_apply,Matrix.smul_apply,Matrix.zero_apply,smul_eq_mul] at hh
  rw [Fintype.sum_prod_type] at hh
  simp [Fin.sum_univ_three,symCoeff,add_assoc] at hh ⊢
  exact hh

omit [Fintype n] in
theorem mixed_gram_same (x y : J→n→ℝ) (g : J×Fin 3→ℝ) (t : ℝ)
    (h : ∑ p,g p • symCoeff x y p=0)
    (F : J→Fin 2→Fin 2→ℝ)
    (hF : ∀ j,(∑ l : Fin 2,F j l 0^2)=1+t*g (j,0) ∧
      (∑ l : Fin 2,F j l 1^2)=1+t*g (j,1) ∧
      (∑ l : Fin 2,F j l 0*F j l 1)=t*g (j,2)) :
    ∀ a b : n, (mixedFactor x y F*(mixedFactor x y F)ᵀ) a b =
      ∑ j,(x j a*x j b+y j a*y j b) := by
  intro a b
  change (∑ l : J×Fin 2,mixedFactor x y F a l*mixedFactor x y F b l)=_
  rw [Fintype.sum_prod_type]
  simp_rw [mixed_outer,(hF _).1,(hF _).2.1,(hF _).2.2]
  calc
    _ = ∑ j, ((x j a*x j b+y j a*y j b)+t*(g (j,0)*(x j a*x j b)+
        g (j,1)*(y j a*y j b)+g (j,2)*(x j a*y j b+y j a*x j b))) := by
      apply Finset.sum_congr rfl
      intro j _
      ring
    _ = _ := by rw [Finset.sum_add_distrib,← Finset.mul_sum,coeff_dependence_entry x y g h a b,mul_zero,add_zero]

omit [Fintype J] in
theorem mixed_width (Q : Matrix n J ℂ) (F : J→Fin 2→Fin 2→ℝ) (l : J×Fin 2) :
    FactorWidth.width (fun a=>mixedFactor (fun j a=>(Q a j).re) (fun j a=>(Q a j).im) F a l)
      ≤ FactorWidth.width (fun a=>Q a l.1) := by
  classical
  rw [FactorWidth.width_eq_support,FactorWidth.width_eq_support]
  apply Finset.card_le_card
  intro a ha
  refine Finset.mem_filter.mpr ⟨Finset.mem_univ _,?_⟩
  intro hz
  exact (Finset.mem_filter.mp ha).2 (by simp [mixedFactor,hz])

omit [Fintype n] in
theorem gram_remove_zero_column {m : Type*} [Fintype m] [DecidableEq m] (R : Matrix n m ℝ) (l : m)
    (hz : ∀ a,R a l=0) :
    let R' : Matrix n {i : m // i≠l} ℝ := fun a i=>R a i.val
    R'*R'ᵀ=R*Rᵀ := by
  classical
  ext a b
  change (∑ i : {i : m // i≠l},R a i.val*R b i.val)=∑ i : m,R a i*R b i
  rw [← Finset.sum_subtype (Finset.univ.filter (fun i : m=>i≠l)) (by simp) (fun i=>R a i*R b i),Finset.sum_filter]
  apply Finset.sum_congr rfl
  intro i _
  by_cases hi:i=l
  · subst i; simp [hz]
  · simp [hi]

theorem card_remove_one {m : Type*} [Fintype m] [DecidableEq m] (l : m) :
    Fintype.card {i : m // i≠l}+1=Fintype.card m := by
  classical
  have hh := Fintype.card_congr (Equiv.optionSubtypeNe l)
  simpa [Fintype.card_option] using hh

theorem dependence_shortens (Q : Matrix n J ℂ) (A : Matrix n n ℝ) (k : ℕ)
    (hQ : Q*Qᴴ=A.map Complex.ofReal)
    (hw : ∀ l,FactorWidth.width (fun a=>Q a l)≤k)
    (hd : ¬LinearIndependent ℝ (symCoeff (fun j a=>(Q a j).re) (fun j a=>(Q a j).im))) :
    ∃ r : ℕ, r+1=2*Fintype.card J ∧ ∃ R : Matrix n (Fin r) ℝ,R*Rᵀ=A ∧
      ∀ l,FactorWidth.width (fun a=>R a l)≤k := by
  classical
  obtain ⟨g,hg,p,hp⟩ := Fintype.not_linearIndependent_iff.mp hd
  obtain ⟨j,k'⟩ := p
  have hn : ∃ j, g (j,0)≠0∨g (j,1)≠0∨g (j,2)≠0 := by
    refine ⟨j,?_⟩
    fin_cases k' <;> tauto
  obtain ⟨j0,t,F,ht,hzero,hF⟩ := finite_two_column_perturbation
    (fun j=>g (j,0)) (fun j=>g (j,1)) (fun j=>g (j,2)) hn
  let R := mixedFactor (fun j a=>(Q a j).re) (fun j a=>(Q a j).im) F
  have hR : R*Rᵀ=A := by
    ext a b
    have hh := congrArg Complex.re (congrFun (congrFun hQ a) b)
    change (∑ j : J,Q a j*star (Q b j)).re = A a b at hh
    simp only [Complex.re_sum,Complex.mul_re,Complex.star_def,Complex.conj_re,Complex.conj_im,mul_neg,sub_neg_eq_add] at hh
    exact (mixed_gram_same _ _ g t hg F hF a b).trans hh
  have hRzero (a : n) : R a (j0,1)=0 := by
    change F j0 1 0*(Q a j0).re + F j0 1 1*(Q a j0).im=0
    rw [hzero]; simp
  let L := {l : J×Fin 2 // l≠(j0,1)}
  let e : L ≃ Fin (Fintype.card L) := Fintype.equivFin L
  let R' : Matrix n (Fin (Fintype.card L)) ℝ := fun a l=>R a (e.symm l).val
  refine ⟨Fintype.card L,?_,R',?_,?_⟩
  · have hh := card_remove_one (j0,(1:Fin 2))
    simpa [L,mul_comm] using hh
  · let Rsmall : Matrix n L ℝ := fun a i=>R a i.val
    have hh : Rsmall*Rsmallᵀ=R*Rᵀ := gram_remove_zero_column R (j0,(1:Fin 2)) hRzero
    ext a b
    change (∑ l : Fin (Fintype.card L), R a (e.symm l).val*R b (e.symm l).val)=_
    calc
      _ = ∑ l : L,R a l.val*R b l.val := Fintype.sum_equiv e.symm _ _ (fun _=>rfl)
      _ = A a b := by rw [← hR]; exact congrFun (congrFun hh a) b
  · intro l
    exact (mixed_width Q F (e.symm l).val).trans (hw (e.symm l).val.1)

theorem saturation_independence (Q : Matrix n J ℂ) (A : Matrix n n ℝ) (k : ℕ)
    (hQ : Q*Qᴴ=A.map Complex.ofReal)
    (hw : ∀ l,FactorWidth.width (fun a=>Q a l)≤k)
    (minimal : ∀ r (R : Matrix n (Fin r) ℝ), R*Rᵀ=A →
      (∀ l,FactorWidth.width (fun a=>R a l)≤k) → 2*Fintype.card J≤r) :
    LinearIndependent ℝ (symCoeff (fun j a=>(Q a j).re) (fun j a=>(Q a j).im)) := by
  classical
  by_contra h
  obtain ⟨r,hr,R,hR,hwR⟩ := dependence_shortens Q A k hQ hw h
  have hh := minimal r R hR hwR
  omega

end FactorWidthSaturation

#print axioms FactorWidthSaturation.symCoeff
#print axioms FactorWidthSaturation.mixedFactor
#print axioms FactorWidthSaturation.mixed_outer
#print axioms FactorWidthSaturation.coeff_dependence_entry
#print axioms FactorWidthSaturation.mixed_gram_same
#print axioms FactorWidthSaturation.mixed_width
#print axioms FactorWidthSaturation.gram_remove_zero_column
#print axioms FactorWidthSaturation.card_remove_one
#print axioms FactorWidthSaturation.dependence_shortens
#print axioms FactorWidthSaturation.saturation_independence
