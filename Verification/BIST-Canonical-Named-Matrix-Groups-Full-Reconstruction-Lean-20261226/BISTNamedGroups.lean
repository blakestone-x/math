import BISTEndToEnd
import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Projective
import Mathlib.LinearAlgebra.Matrix.ProjectiveSpecialLinearGroup
open scoped MatrixGroups
namespace BISTNamedGroups
noncomputable section
attribute [local instance] Classical.propDecidable
set_option linter.unusedSectionVars false
variable {A F H : Type*} [Fintype A] [DecidableEq A] [Nonempty A] [Field F] [Group H]
theorem scalar_smul (c : F) : Matrix.scalar A c = c • (1 : Matrix A A F) := by
  ext i j
  by_cases h : i=j <;> simp [Matrix.scalar_apply,h]

theorem quotient_eq_scalar (e : H →* Matrix A A F)
    (hc : ∀ x, x ∈ Subgroup.center H ↔ ∃ c : F, c≠0 ∧ e x=c • (1 : Matrix A A F))
    (a b : H) :
    (QuotientGroup.mk' (Subgroup.center H) a = QuotientGroup.mk' (Subgroup.center H) b) ↔
      ∃ c : F, c≠0 ∧ e a = c • e b := by
  change ((a : H ⧸ Subgroup.center H) = (b : H ⧸ Subgroup.center H)) ↔ _
  rw [QuotientGroup.eq_iff_div_mem,hc]
  constructor
  · rintro ⟨c,hc0,he⟩
    refine ⟨c,hc0,?_⟩
    calc
      e a = e ((a/b)*b) := by simp
      _ = e (a/b)*e b := map_mul _ _ _
      _ = c • e b := by rw [he,Matrix.smul_mul,one_mul]
  · rintro ⟨c,hc0,he⟩
    refine ⟨c,hc0,?_⟩
    calc
      e (a/b) = e a * e b⁻¹ := by rw [div_eq_mul_inv,map_mul]
      _ = c • (e b * e b⁻¹) := by rw [he,Matrix.smul_mul]
      _ = c • (1 : Matrix A A F) := by rw [←map_mul,mul_inv_cancel,map_one]
noncomputable def representative (x : H ⧸ Subgroup.center H) : H :=
  Classical.choose (QuotientGroup.mk'_surjective (Subgroup.center H) x)
theorem representative_mk (x : H ⧸ Subgroup.center H) :
    QuotientGroup.mk' (Subgroup.center H) (representative x) = x :=
  Classical.choose_spec (QuotientGroup.mk'_surjective (Subgroup.center H) x)
noncomputable def projectiveRep (e : H→*Matrix A A F) (x : H ⧸ Subgroup.center H) : Matrix A A F :=
  e (representative x)
theorem projectiveRep_units (e : H→*Matrix A A F) (hu : ∀ x, IsUnit (e x)) (x : H ⧸ Subgroup.center H) :
    IsUnit (projectiveRep e x) := hu _
theorem projectiveRep_mul_iff (e : H→*Matrix A A F)
    (hc : ∀ x, x ∈ Subgroup.center H ↔ ∃ c : F, c≠0 ∧ e x=c • (1 : Matrix A A F))
    (x y z : H ⧸ Subgroup.center H) :
    x*y=z ↔ ∃ c : F, c≠0 ∧ projectiveRep e x * projectiveRep e y = c • projectiveRep e z := by
  have h := quotient_eq_scalar e hc (representative x * representative y) (representative z)
  rw [map_mul,representative_mk,representative_mk,representative_mk,map_mul] at h
  exact h

def glRep : GL A F →* Matrix A A F := Units.coeHom _
theorem glRep_injective : Function.Injective (glRep (A:=A) (F:=F)) := Units.val_injective
theorem glRep_units (x : GL A F) : IsUnit (glRep x) := x.isUnit
theorem gl_center (x : GL A F) :
    x ∈ Subgroup.center (GL A F) ↔ ∃ c : F, c≠0 ∧ glRep x=c • (1 : Matrix A A F) := by
  rw [Matrix.GeneralLinearGroup.mem_center_iff_val_mem_range_scalar]
  constructor
  · rintro ⟨c,hc⟩
    have he : glRep x=c • (1 : Matrix A A F) := hc.symm.trans (scalar_smul c)
    refine ⟨c,?_,he⟩
    intro hc0
    exact (glRep_units x).ne_zero (by simpa [hc0] using he)
  · rintro ⟨c,hc,he⟩
    exact ⟨c,(scalar_smul c).trans he.symm⟩

def slRep : Matrix.SpecialLinearGroup A F →* Matrix A A F :=
  (glRep (A:=A) (F:=F)).comp Matrix.SpecialLinearGroup.toGL
theorem slRep_injective : Function.Injective (slRep (A:=A) (F:=F)) :=
  glRep_injective.comp Matrix.SpecialLinearGroup.toGL_injective
theorem slRep_units (x : Matrix.SpecialLinearGroup A F) : IsUnit (slRep x) :=
  glRep_units (Matrix.SpecialLinearGroup.toGL x)
theorem slRep_val (x : Matrix.SpecialLinearGroup A F) : slRep x = (x : Matrix A A F) := rfl
theorem sl_center (x : Matrix.SpecialLinearGroup A F) :
    x ∈ Subgroup.center (Matrix.SpecialLinearGroup A F) ↔ ∃ c : F, c≠0 ∧ slRep x=c • (1 : Matrix A A F) := by
  constructor
  · intro hx
    obtain ⟨c,_,hc⟩ := Matrix.SpecialLinearGroup.mem_center_iff.mp hx
    have he : slRep x=c • (1 : Matrix A A F) := hc.symm.trans (scalar_smul c)
    refine ⟨c,?_,he⟩
    intro hc0
    exact (slRep_units x).ne_zero (by simpa [hc0] using he)
  · rintro ⟨c,hc,he⟩
    apply Subgroup.mem_center_iff.mpr
    intro y
    apply slRep_injective
    rw [map_mul,map_mul,he,Matrix.smul_mul,Matrix.mul_smul,one_mul,mul_one]

noncomputable def pglRep (x : Matrix.ProjGenLinGroup A F) : Matrix A A F :=
  projectiveRep glRep x
theorem pglRep_units (x : Matrix.ProjGenLinGroup A F) : IsUnit (pglRep x) :=
  projectiveRep_units glRep glRep_units x
theorem pglRep_mul (x y z : Matrix.ProjGenLinGroup A F) :
    x*y=z ↔ ∃ c : F, c≠0 ∧ pglRep x * pglRep y = c • pglRep z :=
  projectiveRep_mul_iff glRep gl_center x y z

noncomputable def pslRep (x : Matrix.ProjectiveSpecialLinearGroup A F) : Matrix A A F :=
  projectiveRep slRep x
theorem pslRep_units (x : Matrix.ProjectiveSpecialLinearGroup A F) : IsUnit (pslRep x) :=
  projectiveRep_units slRep slRep_units x
theorem pslRep_mul (x y z : Matrix.ProjectiveSpecialLinearGroup A F) :
    x*y=z ↔ ∃ c : F, c≠0 ∧ pslRep x * pslRep y = c • pslRep z :=
  projectiveRep_mul_iff slRep sl_center x y z

inductive Kind | GL | SL | PGL | PSL

def namedGroup (k : Kind) (A F : Type*) [Fintype A] [DecidableEq A] [Field F] : Type _ :=
  match k with
  | .GL => GL A F
  | .SL => Matrix.SpecialLinearGroup A F
  | .PGL => Matrix.ProjGenLinGroup A F
  | .PSL => Matrix.ProjectiveSpecialLinearGroup A F
instance namedGroupGroup (k : Kind) : Group (namedGroup k A F) := by
  cases k <;> unfold namedGroup <;> infer_instance
instance namedGroupFinite [Fintype F] (k : Kind) : Finite (namedGroup k A F) := by
  cases k
  · dsimp [namedGroup]; infer_instance
  · dsimp [namedGroup]; infer_instance
  · change Finite (GL A F ⧸ Subgroup.center (GL A F)); infer_instance
  · dsimp [namedGroup]; infer_instance
noncomputable instance namedGroupFintype [Fintype F] (k : Kind) : Fintype (namedGroup k A F) :=
  Fintype.ofFinite _
noncomputable def namedRep (k : Kind) : namedGroup k A F → Matrix A A F :=
  match k with
  | .GL => glRep
  | .SL => slRep
  | .PGL => pglRep
  | .PSL => pslRep
theorem namedRep_spec (k : Kind) :
    (Function.Injective (namedRep (A:=A) (F:=F) k) ∧
      ∀ x y : namedGroup k A F, namedRep k (x*y)=namedRep k x*namedRep k y) ∨
    ((∀ x : namedGroup k A F, IsUnit (namedRep k x)) ∧ ∀ x y z : namedGroup k A F, x*y=z ↔
      ∃ c : F, c≠0 ∧ namedRep k x * namedRep k y = c • namedRep k z) := by
  cases k
  · exact Or.inl ⟨glRep_injective, map_mul _⟩
  · exact Or.inl ⟨slRep_injective, map_mul _⟩
  · exact Or.inr ⟨pglRep_units,pglRep_mul⟩
  · exact Or.inr ⟨pslRep_units,pslRep_mul⟩

theorem subgroup_rep_spec (k : Kind) (S : Subgroup (namedGroup k A F)) :
    (Function.Injective (fun x : S => namedRep k x.1) ∧
      ∀ x y : S, namedRep k (x*y).1=namedRep k x.1*namedRep k y.1) ∨
    ((∀ x : S, IsUnit (namedRep k x.1)) ∧ ∀ x y z : S, x*y=z ↔
      ∃ c : F, c≠0 ∧ namedRep k x.1 * namedRep k y.1 = c • namedRep k z.1) := by
  rcases namedRep_spec (A:=A) (F:=F) k with h|h
  · exact Or.inl ⟨fun x y he => Subtype.ext (h.1 he),fun x y => h.2 x.1 y.1⟩
  · refine Or.inr ⟨fun x => h.1 x.1,fun x y z => ?_⟩
    exact Subtype.ext_iff.trans (h.2 x.1 y.1 z.1)

variable {G J : Type*} [Group G] [Fintype G] [Fintype J] [DecidableEq J]
variable (K : J→Kind) (Aidx E : J→Type*) [∀ j,Fintype (Aidx j)] [∀ j,DecidableEq (Aidx j)]
  [∀ j,Nonempty (Aidx j)] [∀ j,Field (E j)] [∀ j,Fintype (E j)]
theorem named_family_recovery (D ell : ℕ) (hN : 36 ≤ Fintype.card G)
    (hL : Fintype.card J ≤ 2^ell) (hD : ∀ j, Fintype.card (Aidx j) ≤ D) :
    ((Finset.univ.filter (fun s : Fin (2560*BISTEndToEnd.budget (Fintype.card G) D ell) → G×G =>
      ¬ BISTEndToEnd.Recovered (fun j => namedGroup (K j) (Aidx j) (E j)) s)).card : ℚ) /
    (Fintype.card (Fin (2560*BISTEndToEnd.budget (Fintype.card G) D ell) → G×G) : ℚ) ≤
      2*(1/2:ℚ)^Fintype.card G :=
  BISTEndToEnd.represented_family_recovery _ (fun j => namedRep (K j)) D ell hN hL
    (fun j => ⟨Fintype.card_pos,hD j⟩) (fun j => namedRep_spec (K j))

theorem named_subgroup_family_recovery
    (S : (j : J) → Subgroup (namedGroup (K j) (Aidx j) (E j)))
    (D ell : ℕ) (hN : 36 ≤ Fintype.card G)
    (hL : Fintype.card J ≤ 2^ell) (hD : ∀ j, Fintype.card (Aidx j) ≤ D) :
    ((Finset.univ.filter (fun s : Fin (2560*BISTEndToEnd.budget (Fintype.card G) D ell) → G×G =>
      ¬ BISTEndToEnd.Recovered (fun j => S j) s)).card : ℚ) /
    (Fintype.card (Fin (2560*BISTEndToEnd.budget (Fintype.card G) D ell) → G×G) : ℚ) ≤
      2*(1/2:ℚ)^Fintype.card G :=
  BISTEndToEnd.represented_family_recovery _ (fun j x => namedRep (K j) x.1) D ell hN hL
    (fun j => ⟨Fintype.card_pos,hD j⟩) (fun j => subgroup_rep_spec (K j) (S j))

theorem product_separates (T : J→Type*) [∀ j,Group (T j)]
    (e : G →* ((j : J)→T j)) (he : Function.Injective e) :
    ∀ g : G, g≠1 → ∃ j, ∃ f : G→*T j, f g≠1 := by
  intro g hg
  by_contra! hn
  apply hg
  apply he
  rw [map_one]
  funext j
  exact hn j ((Pi.evalMonoidHom T j).comp e)

variable [Fintype F]
theorem named_self_recovery (k : Kind) (hN : 36 ≤ Fintype.card (namedGroup k A F)) :
    ((Finset.univ.filter (fun s : Fin (2560*BISTEndToEnd.budget
        (Fintype.card (namedGroup k A F)) (Fintype.card A) 0) →
          namedGroup k A F × namedGroup k A F =>
      ¬ BISTEndToEnd.Recovered (fun _ : Unit => namedGroup k A F) s)).card : ℚ) /
    (Fintype.card (Fin (2560*BISTEndToEnd.budget (Fintype.card (namedGroup k A F))
      (Fintype.card A) 0) → namedGroup k A F × namedGroup k A F) : ℚ) ≤
      2*(1/2:ℚ)^Fintype.card (namedGroup k A F) := by
  exact named_family_recovery (G:=namedGroup k A F)
    (fun _ : Unit => k) (fun _ : Unit => A) (fun _ : Unit => F) (Fintype.card A) 0 hN
    (by simp) (fun _ => le_rfl)

theorem self_separates (k : Kind) :
    ∀ g : namedGroup k A F, g≠1 → ∃ j : Unit, ∃ f : namedGroup k A F →* (fun _ : Unit => namedGroup k A F) j, f g≠1 := by
  intro g hg
  exact ⟨(),MonoidHom.id _,hg⟩

def FaithfulOutput (T : J→Type*) [∀ j,Group (T j)] [∀ j,Fintype (T j)]
    {r : ℕ} (s : Fin (2560*r) → G×G) : Prop :=
    ∃ (c : BISTIntegrated.StopConditions (BISTSampling.sampleSet s) (BISTEndToEnd.k0 G))
      (hit : ∀ j, BISTIntegrated.Hit (BISTSampling.sampleSet s) (T j)),
      Nonempty (G ≃*
        ↥(Subgroup.closure (↑(BISTOverlap.retainedRows (BISTOverlap.combinedRows
          (BISTIntegrated.familyRows T (BISTSampling.sampleSet s) (BISTEndToEnd.k0 G) c hit))) :
          Set ((i : BISTIntegrated.ClusterIndex T (BISTSampling.sampleSet s) (BISTEndToEnd.k0 G) c hit) →
            BISTIntegrated.ClusterTarget T (BISTSampling.sampleSet s) (BISTEndToEnd.k0 G) c hit i))))

theorem recovered_product_iso (T : J→Type*) [∀ j,Group (T j)] [∀ j,Fintype (T j)]
    (e : G →* ((j : J)→T j)) (he : Function.Injective e)
    {r : ℕ} (s : Fin (2560*r) → G×G) (hs : BISTEndToEnd.Recovered T s) :
    FaithfulOutput T s :=
  BISTEndToEnd.recovered_faithful T s (product_separates T e he) hs

theorem named_self_full_iso (k : Kind) {r : ℕ}
    (s : Fin (2560*r) → namedGroup k A F × namedGroup k A F)
    (hs : BISTEndToEnd.Recovered (fun _ : Unit => namedGroup k A F) s) :
    FaithfulOutput (fun _ : Unit => namedGroup k A F) s :=
  BISTEndToEnd.recovered_faithful _ s (self_separates k) hs

theorem named_self_full_probability (k : Kind) (hN : 36 ≤ Fintype.card (namedGroup k A F)) :
    ((Finset.univ.filter (fun s : Fin (2560*BISTEndToEnd.budget
        (Fintype.card (namedGroup k A F)) (Fintype.card A) 0) →
          namedGroup k A F × namedGroup k A F =>
      ¬ FaithfulOutput (fun _ : Unit => namedGroup k A F) s)).card : ℚ) /
    (Fintype.card (Fin (2560*BISTEndToEnd.budget (Fintype.card (namedGroup k A F))
      (Fintype.card A) 0) → namedGroup k A F × namedGroup k A F) : ℚ) ≤
      2*(1/2:ℚ)^Fintype.card (namedGroup k A F) := by
  classical
  apply le_trans _ (named_self_recovery k hN)
  apply div_le_div_of_nonneg_right
  · apply Nat.cast_le.mpr
    apply Finset.card_le_card
    intro s hs
    refine Finset.mem_filter.mpr ⟨Finset.mem_univ _,fun h => ?_⟩
    exact (Finset.mem_filter.mp hs).2 (named_self_full_iso k s h)
  · positivity

theorem named_subgroup_product_full_probability
    (S : (j : J) → Subgroup (namedGroup (K j) (Aidx j) (E j)))
    (emb : G →* ((j : J)→S j)) (hemb : Function.Injective emb)
    (D ell : ℕ) (hN : 36 ≤ Fintype.card G)
    (hL : Fintype.card J ≤ 2^ell) (hD : ∀ j, Fintype.card (Aidx j) ≤ D) :
    ((Finset.univ.filter (fun s : Fin (2560*BISTEndToEnd.budget (Fintype.card G) D ell) → G×G =>
      ¬ FaithfulOutput (fun j => S j) s)).card : ℚ) /
    (Fintype.card (Fin (2560*BISTEndToEnd.budget (Fintype.card G) D ell) → G×G) : ℚ) ≤
      2*(1/2:ℚ)^Fintype.card G := by
  classical
  apply le_trans _ (named_subgroup_family_recovery K Aidx E S D ell hN hL hD)
  apply div_le_div_of_nonneg_right
  · apply Nat.cast_le.mpr
    apply Finset.card_le_card
    intro s hs
    refine Finset.mem_filter.mpr ⟨Finset.mem_univ _,fun h => ?_⟩
    exact (Finset.mem_filter.mp hs).2 (recovered_product_iso _ emb hemb s h)
  · positivity
#print axioms scalar_smul
#print axioms quotient_eq_scalar
#print axioms representative_mk
#print axioms projectiveRep_units
#print axioms projectiveRep_mul_iff
#print axioms glRep_injective
#print axioms glRep_units
#print axioms gl_center
#print axioms slRep_injective
#print axioms slRep_units
#print axioms slRep_val
#print axioms sl_center
#print axioms pglRep_units
#print axioms pglRep_mul
#print axioms pslRep_units
#print axioms pslRep_mul
#print axioms namedRep_spec
#print axioms subgroup_rep_spec
#print axioms named_family_recovery
#print axioms named_subgroup_family_recovery
#print axioms product_separates
#print axioms named_self_recovery
#print axioms self_separates
#print axioms recovered_product_iso
#print axioms named_self_full_iso
#print axioms named_self_full_probability
#print axioms named_subgroup_product_full_probability
end
end BISTNamedGroups
