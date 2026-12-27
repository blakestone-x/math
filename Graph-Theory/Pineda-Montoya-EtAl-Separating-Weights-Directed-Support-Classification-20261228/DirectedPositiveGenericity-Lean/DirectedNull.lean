import DirectedGenericity
import Mathlib.MeasureTheory.Measure.Lebesgue.Basic
import Mathlib.MeasureTheory.Constructions.Pi
import Mathlib.RingTheory.AlgebraicIndependent.Basic

noncomputable section
namespace DirectedNull
open MeasureTheory MvPolynomial
open DirectedCertificate DirectedSeparation DirectedConnectivity

theorem cons_measurePreserving (n : ℕ) :
    MeasurePreserving (fun p : (Fin n → ℝ) × ℝ => (Fin.cons p.2 p.1 : Fin (n+1) → ℝ))
      volume volume := by
  have h := (volume_preserving_piFinSuccAbove (fun _ : Fin (n+1) => ℝ) 0).symm
  have hs : MeasurePreserving (Prod.swap : (Fin n → ℝ) × ℝ → ℝ × (Fin n → ℝ))
      volume volume := Measure.measurePreserving_swap
  convert h.comp hs using 1
  · funext p
    simp [MeasurableEquiv.piFinSuccAbove_symm_apply,Fin.insertNthEquiv]

theorem zero_volume_fin {N : ℕ} (p : MvPolynomial (Fin N) ℝ) (hp : p ≠ 0) :
    volume {x : Fin N → ℝ | eval x p=0} = 0 := by
  induction N with
  | zero =>
    have h : {x : Fin 0 → ℝ | eval x p=0} = ∅ := by
      ext x
      simp only [Set.mem_setOf_eq,Set.mem_empty_iff_false,iff_false]
      intro hz
      apply hp
      ext d
      have hx : x=0 := Subsingleton.elim _ _
      rw [hx] at hz
      simpa only [Subsingleton.elim d 0, eval_zero, coeff_zero] using hz
    rw [h,measure_empty]
  | succ N IH =>
    obtain ⟨i,hi⟩ : ∃ i : ℕ, (MvPolynomial.finSuccEquiv ℝ N p).coeff i ≠ 0 := by
      contrapose! hp
      exact (MvPolynomial.finSuccEquiv _ _).injective (Polynomial.ext (by simpa using hp))
    let q := (MvPolynomial.finSuccEquiv ℝ N p).coeff i
    have hq : ∀ᵐ x : Fin N → ℝ ∂volume, eval x q ≠ 0 := by
      rw [ae_iff]
      simpa [q] using IH q hi
    let Z := {x : Fin (N+1) → ℝ | eval x p=0}
    have hZ : MeasurableSet Z := isClosed_eq (MvPolynomial.continuous_eval p)
      continuous_const |>.measurableSet
    let F : (Fin N → ℝ) × ℝ → Fin (N+1) → ℝ := fun r => Fin.cons r.2 r.1
    have hF : MeasurePreserving F volume volume := cons_measurePreserving N
    change volume Z = 0
    rw [← hF.measure_preimage hZ.nullMeasurableSet, Measure.volume_eq_prod]
    apply (Measure.measure_prod_null (hF.measurable hZ)).mpr
    filter_upwards [hq] with x hx
    let g : Polynomial ℝ := Polynomial.map (eval x) (MvPolynomial.finSuccEquiv ℝ N p)
    have hg : g ≠ 0 := by
      intro h
      apply hx
      have he := congrArg (fun z : Polynomial ℝ => z.coeff i) h
      simpa [g,q,Polynomial.coeff_map] using he
    have he : Prod.mk x ⁻¹' (F ⁻¹' Z) = {y | Polynomial.IsRoot g y} := by
      ext y
      simp [F,Z,Polynomial.IsRoot.def,g,eval_eq_eval_mv_eval']
    rw [he]
    exact (Polynomial.finite_setOf_isRoot hg).measure_zero volume


theorem zero_volume {E : Type*} [Fintype E] (p : MvPolynomial E ℝ) (hp : p ≠ 0) :
    volume {x : E → ℝ | eval x p=0} = 0 := by
  let e := Fintype.equivFin E
  let q := rename e p
  have hq : q ≠ 0 := by
    intro h
    apply hp
    exact rename_injective e e.injective (by simpa [q] using h)
  let Z := {x : E → ℝ | eval x p=0}
  have hZ : MeasurableSet Z := isClosed_eq (MvPolynomial.continuous_eval p)
      continuous_const |>.measurableSet
  let F : (Fin (Fintype.card E) → ℝ) → E → ℝ := fun x => x ∘ e
  have hF : MeasurePreserving F volume volume := by
    convert volume_measurePreserving_piCongrLeft (fun _ : E => ℝ) e.symm using 1
    funext x i
    simpa [F] using (MeasurableEquiv.piCongrLeft_apply_apply e.symm (β:=fun _ : E => ℝ) x (e i)).symm
  change volume Z = 0
  rw [← hF.measure_preimage hZ.nullMeasurableSet]
  have he : F ⁻¹' Z = {x | eval x q=0} := by
    ext x
    simp [q,F,Z,eval_rename]
  rw [he]
  exact zero_volume_fin q hq

theorem real_separating_ae {E : Type*} [Fintype E] [DecidableEq E] [Nonempty E] {n : ℕ}
    (s t : E → Fin (n+1)) (hloop : ∀ e, s e ≠ t e) (hs : strong s t) :
    ∀ᵐ w : E → ℝ ∂volume, Separating (DirectedCycleCoeff.L s t (fun e => (w e : ℂ))) := by
  let p := certificatePoly s t
  have hp : p ≠ 0 := (certificatePoly_ne_zero_iff_strong s t hloop).mpr hs
  let q := MvPolynomial.map (Int.castRingHom ℝ) p
  have hq : q ≠ 0 := fun hz => hp ((MvPolynomial.map_injective _
    (Int.cast_injective (α:=ℝ))) (by simpa [q] using hz))
  have he : ∀ w : E → ℝ, eval w q ≠ 0 ↔ Separating (DirectedCycleCoeff.L s t (fun e => (w e : ℂ))) := by
    intro w
    dsimp only [q]
    rw [MvPolynomial.eval_map]
    exact eval_certificatePoly_iff_extension (algebraMap ℝ ℂ) s t w
  have h := zero_volume q hq
  rw [ae_iff]
  have hZ : {w : E → ℝ | ¬Separating (DirectedCycleCoeff.L s t (fun e => (w e : ℂ)))} =
      {w | eval w q=0} := by
    ext w
    simp [← he]
  rw [hZ]
  exact h

theorem algebraicIndependent_separating {E : Type*} [Fintype E] [DecidableEq E] [Nonempty E] {n : ℕ}
    (s t : E → Fin (n+1)) (hloop : ∀ e, s e ≠ t e) (hs : strong s t)
    (w : E → ℝ) (hw : AlgebraicIndependent ℚ w) :
    Separating (DirectedCycleCoeff.L s t (fun e => (w e : ℂ))) := by
  let p := certificatePoly s t
  have hp : p ≠ 0 := (certificatePoly_ne_zero_iff_strong s t hloop).mpr hs
  let q := MvPolynomial.map (Int.castRingHom ℚ) p
  have hq : q ≠ 0 := fun hz => hp ((MvPolynomial.map_injective _
    (Int.cast_injective (α:=ℚ))) (by simpa [q] using hz))
  have ha : (MvPolynomial.aeval w : MvPolynomial E ℚ →ₐ[ℚ] ℝ) q ≠ 0 := by
    exact (algebraicIndependent_iff_injective_aeval.mp hw).ne_iff.mpr hq
  have he : (MvPolynomial.aeval w : MvPolynomial E ℚ →ₐ[ℚ] ℝ) q =
      MvPolynomial.eval₂Hom (Int.castRingHom ℝ) w p := by
    change MvPolynomial.eval₂Hom (algebraMap ℚ ℝ) w q = _
    dsimp only [q]
    rw [MvPolynomial.eval₂Hom_map_hom]
    congr 1

  rw [he] at ha
  exact (eval_certificatePoly_iff_extension (algebraMap ℝ ℂ) s t w).mp ha

end DirectedNull

#print axioms DirectedNull.cons_measurePreserving
#print axioms DirectedNull.zero_volume_fin
#print axioms DirectedNull.zero_volume
#print axioms DirectedNull.real_separating_ae
#print axioms DirectedNull.algebraicIndependent_separating
