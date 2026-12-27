import DirectedCertificate
import Mathlib.Analysis.Complex.Polynomial.Basic
import Mathlib.RingTheory.MvPolynomial.Homogeneous
import Mathlib.Topology.Algebra.MvPolynomial
import Mathlib.Order.Interval.Set.Infinite
import Mathlib.Topology.MetricSpace.Pseudo.Pi

noncomputable section
namespace DirectedGenericity
open MvPolynomial

theorem exists_eval_box_fin {R : Type*} [CommRing R] [IsDomain R]
    {N : ℕ} (p : MvPolynomial (Fin N) R) (hp : p ≠ 0)
    (S : Fin N → Set R) (hS : ∀ i, (S i).Infinite) :
    ∃ x : Fin N → R, (∀ i, x i ∈ S i) ∧ eval x p ≠ 0 := by
  induction N with
  | zero =>
    refine ⟨0,fun i => Fin.elim0 i,?_⟩
    intro hz
    apply hp
    ext d
    simpa only [Subsingleton.elim d 0, eval_zero, coeff_zero] using hz
  | succ N IH =>
    obtain ⟨i,hi⟩ : ∃ i : ℕ, (MvPolynomial.finSuccEquiv R N p).coeff i ≠ 0 := by
      contrapose! hp
      exact (MvPolynomial.finSuccEquiv _ _).injective (Polynomial.ext (by simpa using hp))
    obtain ⟨r,hr,hrp⟩ := IH ((MvPolynomial.finSuccEquiv R N p).coeff i) hi
      (fun j => S j.succ) (fun j => hS j.succ)
    let q : Polynomial R := Polynomial.map (eval r) (MvPolynomial.finSuccEquiv R N p)
    have hq : q ≠ 0 := by
      intro h0
      apply hrp
      have hh := congrArg (fun z : Polynomial R => z.coeff i) h0
      simpa [q,Polynomial.coeff_map] using hh
    have hx : ∃ a ∈ S 0, q.eval a ≠ 0 := by
      by_contra! h
      apply (hS 0) ((Polynomial.finite_setOf_isRoot hq).subset ?_)
      intro a ha
      exact h a ha
    obtain ⟨a,ha,haq⟩ := hx
    refine ⟨Fin.cons a r,?_,?_⟩
    · intro j
      refine Fin.cases ?_ (fun k => ?_) j
      · simpa using ha
      · simpa using hr k
    rw [eval_eq_eval_mv_eval']
    exact haq

theorem exists_eval_box {R E : Type*} [CommRing R] [IsDomain R] [Fintype E]
    (p : MvPolynomial E R) (hp : p ≠ 0)
    (S : E → Set R) (hS : ∀ i, (S i).Infinite) :
    ∃ x : E → R, (∀ i, x i ∈ S i) ∧ eval x p ≠ 0 := by
  let e := Fintype.equivFin E
  let q := rename e p
  have hq : q ≠ 0 := by
    intro h
    apply hp
    exact (rename_injective e e.injective) (by simpa [q] using h)
  obtain ⟨x,hx,hxp⟩ := exists_eval_box_fin q hq (fun i => S (e.symm i))
    (fun i => hS (e.symm i))
  refine ⟨x ∘ e,fun i => by simpa using hx (e i),?_⟩
  simpa only [q,eval_rename] using hxp


theorem real_open_dense {E : Type*} [Fintype E]
    (p : MvPolynomial E ℝ) (hp : p ≠ 0) :
    IsOpen {x : E → ℝ | eval x p ≠ 0} ∧ Dense {x : E → ℝ | eval x p ≠ 0} := by
  constructor
  · exact isOpen_ne_fun (MvPolynomial.continuous_eval p) continuous_const
  · rw [Metric.dense_iff]
    intro x r hr
    obtain ⟨y,hy,hp'⟩ := exists_eval_box p hp (fun e => Set.Ioo (x e-r) (x e+r))
      (fun e => Set.Ioo_infinite (by linarith))
    refine ⟨y,?_,hp'⟩
    rw [Metric.mem_ball,dist_pi_lt_iff hr]
    intro e
    have hh := hy e
    rw [Real.dist_eq,abs_lt]
    exact ⟨by linarith [hh.1],by linarith [hh.2]⟩

theorem real_box_integer {E : Type*} [Fintype E]
    (p : MvPolynomial E ℤ) (hp : p ≠ 0) (lo hi : E → ℝ)
    (h : ∀ e, lo e < hi e) :
    ∃ w : E → ℝ, (∀ e, lo e < w e ∧ w e < hi e) ∧
      MvPolynomial.eval₂Hom (Int.castRingHom ℝ) w p ≠ 0 := by
  let q := MvPolynomial.map (Int.castRingHom ℝ) p
  have hq : q ≠ 0 := fun hz => hp ((MvPolynomial.map_injective _
    (Int.cast_injective (α:=ℝ))) (by simpa [q] using hz))
  obtain ⟨w,hw,hwp⟩ := exists_eval_box q hq (fun e => Set.Ioo (lo e) (hi e))
    (fun e => Set.Ioo_infinite (h e))
  refine ⟨w,hw,?_⟩
  simpa [q,MvPolynomial.eval_map] using hwp


section Source
open DirectedCertificate DirectedSeparation DirectedConnectivity
variable {E : Type*} [Fintype E] [DecidableEq E] [Nonempty E] {n : ℕ}

theorem real_separating_open_dense (s t : E → Fin (n+1))
    (hloop : ∀ e, s e ≠ t e) (hs : strong s t) :
    IsOpen {w : E → ℝ | Separating (DirectedCycleCoeff.L s t (fun e => (w e : ℂ)))} ∧
      Dense {w : E → ℝ | Separating (DirectedCycleCoeff.L s t (fun e => (w e : ℂ)))} := by
  let p := certificatePoly s t
  have hp : p ≠ 0 := (certificatePoly_ne_zero_iff_strong s t hloop).mpr hs
  let q := MvPolynomial.map (Int.castRingHom ℝ) p
  have hq : q ≠ 0 := fun hz => hp ((MvPolynomial.map_injective _
    (Int.cast_injective (α:=ℝ))) (by simpa [q] using hz))
  have he : {w : E → ℝ | Separating (DirectedCycleCoeff.L s t (fun e => (w e : ℂ)))} =
      {w : E → ℝ | eval w q ≠ 0} := by
    ext w
    simp only [Set.mem_setOf_eq]
    dsimp only [q]
    rw [MvPolynomial.eval_map]
    exact (eval_certificatePoly_iff_extension (algebraMap ℝ ℂ) s t w).symm
  rw [he]
  exact real_open_dense q hq

theorem real_separating_in_every_box (s t : E → Fin (n+1))
    (hloop : ∀ e, s e ≠ t e) (hs : strong s t)
    (lo hi : E → ℝ) (h : ∀ e, lo e < hi e) :
    ∃ w : E → ℝ, (∀ e, lo e < w e ∧ w e < hi e) ∧
      Separating (DirectedCycleCoeff.L s t (fun e => (w e : ℂ))) := by
  obtain ⟨w,hw,hp⟩ := real_box_integer (certificatePoly s t)
    ((certificatePoly_ne_zero_iff_strong s t hloop).mpr hs) lo hi h
  exact ⟨w,hw,(eval_certificatePoly_iff_extension (algebraMap ℝ ℂ) s t w).mp hp⟩

theorem positive_separating_iff_strong (s t : E → Fin (n+1))
    (hloop : ∀ e, s e ≠ t e) :
    (∃ w : E → ℝ, (∀ e, 0 < w e) ∧
      Separating (DirectedCycleCoeff.L s t (fun e => (w e : ℂ)))) ↔ strong s t := by
  constructor
  · rintro ⟨w,_,hw⟩
    by_contra hn
    exact nonstrong_not_separating s t hn _ hw
  · intro hs
    obtain ⟨w,hw,hsep⟩ := real_separating_in_every_box s t hloop hs
      (fun _ => 0) (fun _ => 1) (fun _ => zero_lt_one)
    exact ⟨w,fun e => (hw e).1,hsep⟩
end Source

end DirectedGenericity

#print axioms DirectedGenericity.exists_eval_box_fin
#print axioms DirectedGenericity.exists_eval_box
#print axioms DirectedGenericity.real_open_dense
#print axioms DirectedGenericity.real_box_integer
#print axioms DirectedGenericity.real_separating_open_dense
#print axioms DirectedGenericity.real_separating_in_every_box
#print axioms DirectedGenericity.positive_separating_iff_strong
