import Geometry
import Mathlib.Analysis.Normed.Module.RCLike.Real
import Mathlib.Analysis.Normed.Module.WeakDual
import Mathlib.Analysis.Normed.Module.HahnBanach
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Module

open scoped Topology
open Filter
noncomputable section

namespace OrderedBalls

variable (L : Type) [TopologicalSpace L] [CompactSpace L]

/-- The signed dual unit ball with the weak-star topology. -/
abbrev DualBall :=
  { u : WeakDual ℝ C(L, ℝ) // ‖WeakDual.toStrongDual u‖ ≤ 1 }

instance dualBallCompact : CompactSpace (DualBall L) := by
  have h : IsCompact {u : WeakDual ℝ C(L, ℝ) | ‖WeakDual.toStrongDual u‖ ≤ 1} := by
    simpa [Set.preimage, mem_closedBall_zero_iff] using
      (WeakDual.isCompact_closedBall (0 : StrongDual ℝ C(L, ℝ)) 1)
  exact isCompact_iff_compactSpace.mp h

private def evalLin : C(L, ℝ) →ₗ[ℝ] C(DualBall L, ℝ) where
  toFun f := ⟨fun u => u.1 f, WeakDual.continuous_eval continuous_subtypeVal f⟩
  map_add' f g := by
    ext u
    exact map_add (WeakDual.toStrongDual u.1) f g
  map_smul' t f := by
    ext u
    exact map_smul (WeakDual.toStrongDual u.1) t f

/-- Continuous functions embed isometrically by evaluation against all
norm-one-or-smaller continuous linear functionals. -/
def evaluation [T2Space L] : C(L, ℝ) →ₗᵢ[ℝ] C(DualBall L, ℝ) where
  toLinearMap := evalLin L
  norm_map' f := by
    apply le_antisymm
    · refine ((evalLin L f).norm_le (norm_nonneg f)).mpr (fun u => ?_)
      exact ((WeakDual.toStrongDual u.1).le_opNorm f).trans
        (mul_le_of_le_one_left (norm_nonneg f) u.2)
    · obtain ⟨g, hg, hgf⟩ := exists_dual_vector'' ℝ f
      let v : DualBall L := ⟨StrongDual.toWeakDual g, hg⟩
      have h := (evalLin L f).norm_coe_le_norm v
      change ‖g f‖ ≤ _ at h
      simpa only [hgf, RCLike.ofReal_real_eq_id, id_eq, norm_norm] using h

private def scale (n : ℕ) : UnitI :=
  ⟨(n : ℝ) / (n + 2), div_nonneg (by positivity) (by positivity),
    (div_le_iff₀ (by positivity : (0:ℝ) < n + 2)).mpr (by linarith)⟩

private theorem scaleLimit : Tendsto scale atTop (𝓝 ⟨1, by simp⟩) := by
  rw [tendsto_subtype_rng]
  have h := (tendsto_const_nhds (x := (2:ℝ))).div_atTop
    (tendsto_atTop_add_const_right atTop (2:ℝ) tendsto_natCast_atTop_atTop)
  have h' := (tendsto_const_nhds (x := (1:ℝ))).sub h
  rw [sub_zero] at h'
  refine h'.congr' (Eventually.of_forall fun n => ?_)
  change (1:ℝ) - 2 / (n + 2) = n / ((n:ℝ) + 2)
  have hn : (0:ℝ) < n + 2 := by positivity
  field_simp
  ring

private theorem scaledNorm (a : DualBall L) (s : ℝ) (hs : 0 ≤ s) :
    ‖s • WeakDual.toStrongDual a.1‖ ≤ s := by
  exact (norm_smul_of_nonneg hs (WeakDual.toStrongDual a.1)).le.trans
    (mul_le_of_le_one_right hs a.2)

private def shrinkPoint (s : UnitI) (a : DualBall L) : DualBall L :=
  ⟨s.val • a.val, by
    rw [map_smul]
    exact (scaledNorm L a s.val s.property.1).trans s.property.2⟩

private theorem budget (n : ℕ) (v : WeakDual ℝ C(L, ℝ))
    (h : ‖WeakDual.toStrongDual v‖ ≤ (n:ℝ) + 2) :
    ‖WeakDual.toStrongDual (((n:ℝ) + 2)⁻¹ • v)‖ ≤ 1 := by
  have hn : (0:ℝ) < n + 2 := by positivity
  rw [map_smul]
  refine (norm_smul_of_nonneg (inv_pos.mpr hn).le (WeakDual.toStrongDual v)).le.trans ?_
  exact (inv_mul_le_iff₀ hn).mpr (by simpa using h)

private def wt (n t : ℕ) : ℝ := ((min t n : ℕ) : ℝ)

private theorem wtNonneg (n t : ℕ) : 0 ≤ wt n t :=
  Nat.cast_nonneg (min t n)

private theorem restNonneg (n t : ℕ) : 0 ≤ (n:ℝ) - wt n t :=
  sub_nonneg.mpr (Nat.cast_le.mpr (min_le_right t n))

/-- The point on the contracted segment after t of n steps. -/
private def segment (n t : ℕ) (a b : DualBall L) : DualBall L :=
  ⟨((n:ℝ) + 2)⁻¹ • (wt n t • a.1 + ((n:ℝ) - wt n t) • b.1), by
    apply budget
    rw [map_add, map_smul, map_smul]
    refine (norm_add_le (wt n t • WeakDual.toStrongDual a.1)
      (((n:ℝ) - wt n t) • WeakDual.toStrongDual b.1)).trans ?_
    linarith [scaledNorm L a _ (wtNonneg n t), scaledNorm L b _ (restNonneg n t)]⟩

/-- The negative third coefficient realizes the reversed comparison. -/
private def signedPoint (n t : ℕ) (a b c : DualBall L) : DualBall L :=
  ⟨((n:ℝ) + 2)⁻¹ • (((wt n t + 1) • a.1 + ((n:ℝ) - wt n t) • b.1) - c.1), by
    apply budget
    rw [map_sub, map_add, map_smul, map_smul]
    let u := (wt n t + 1) • WeakDual.toStrongDual a.1
    let v := ((n:ℝ) - wt n t) • WeakDual.toStrongDual b.1
    refine (norm_sub_le (u + v) (WeakDual.toStrongDual c.1)).trans
      ((add_le_add_left (norm_add_le u v) _).trans ?_)
    dsimp only [u,v]
    linarith [scaledNorm L a _ (add_nonneg (wtNonneg n t) zero_le_one),
      scaledNorm L b _ (restNonneg n t), c.2]⟩

/-- The contracted segment and signed blend on the weak-star ball. -/
def dualOps [T2Space L] : Ops (DualBall L) where
  r := shrinkPoint L
  hr := by
    exact ((continuous_subtypeVal.comp continuous_fst).smul
      (continuous_subtypeVal.comp continuous_snd)).subtype_mk _
  hr1 a := by
    apply Subtype.ext
    change (1:ℝ) • a.val = a.val
    exact one_smul ℝ _
  q := scale
  hq := scaleLimit
  z := segment L
  p := signedPoint L
  hp n t := by
    have ha : Continuous (fun x : DualBall L × DualBall L × DualBall L => x.1.val) :=
      continuous_subtypeVal.comp continuous_fst
    have hb : Continuous (fun x : DualBall L × DualBall L × DualBall L => x.2.1.val) :=
      continuous_subtypeVal.comp continuous_snd.fst
    have hc : Continuous (fun x : DualBall L × DualBall L × DualBall L => x.2.2.val) :=
      continuous_subtypeVal.comp continuous_snd.snd
    exact ((((ha.const_smul (wt n t + 1)).add
      (hb.const_smul ((n:ℝ) - wt n t))).sub hc).const_smul
        (((n:ℝ) + 2)⁻¹)).subtype_mk _
  zero n a b := by
    apply Subtype.ext
    simp only [segment, wt, shrinkPoint, scale, min_eq_left (Nat.zero_le n),
      Nat.cast_zero, zero_smul, zero_add, sub_zero, div_eq_mul_inv]
    module
  last n a b := by
    apply Subtype.ext
    simp only [segment, wt, shrinkPoint, scale, min_self, sub_self, zero_smul,
      add_zero, div_eq_mul_inv]
    module
  left n t _ a b := by
    apply Subtype.ext
    simp only [signedPoint, segment]
    module
  right n t h a b := by
    apply Subtype.ext
    simp only [signedPoint, segment, wt, min_eq_left h.le,
      min_eq_left (Nat.succ_le_of_lt h)]
    module

end OrderedBalls

#print axioms OrderedBalls.dualBallCompact
#print axioms OrderedBalls.evaluation
#print axioms OrderedBalls.dualOps
