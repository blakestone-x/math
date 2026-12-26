import BISTVCNet
import BISTMatrixVC
import BISTSampling

open scoped BigOperators
namespace BISTEndToEnd
noncomputable section
attribute [local instance] Classical.propDecidable
set_option linter.unusedSectionVars false
variable {G H : Type*} [Group G] [Group H] [Fintype G] [Fintype H]
def rangeFamily : Finset (Finset (G × G)) := Finset.univ.image (BISTMajority.violations (G:=G) (H:=H))
theorem mem_violations (f : G→H) (a : G×G) :
    a ∈ BISTMajority.violations f ↔ f (a.1*a.2) ≠ f a.1 * f a.2 := by
  simp [BISTMajority.violations]
theorem shatter_witness (S : Finset (G×G)) (h : (rangeFamily (G:=G) (H:=H)).Shatters S)
    (T : Finset S) :
    ∃ f : G→H, ∀ a : S, a ∈ T ↔ f (a.1.1*a.1.2) ≠ f a.1.1 * f a.1.2 := by
  classical
  let U := T.image Subtype.val
  have hU : U ⊆ S := by
    intro a ha
    obtain ⟨b,hb,rfl⟩ := Finset.mem_image.mp ha
    exact b.2
  obtain ⟨R,hR,hSR⟩ := h hU
  obtain ⟨f,_,rfl⟩ := Finset.mem_image.mp hR
  refine ⟨f,fun a => ?_⟩
  rw [← mem_violations]
  constructor
  · intro ha
    have hu : a.1 ∈ U := Finset.mem_image.mpr ⟨a,ha,rfl⟩
    rw [←hSR] at hu
    exact (Finset.mem_inter.mp hu).2
  · intro ha
    have hu : a.1 ∈ S ∩ BISTMajority.violations f := Finset.mem_inter.mpr ⟨a.2,ha⟩
    rw [hSR] at hu
    obtain ⟨b,hb,he⟩ := Finset.mem_image.mp hu
    exact (Subtype.ext he) ▸ hb

variable {F A : Type*} [Field F] [Fintype A] [DecidableEq A]
def assignment (e : H → Matrix A A F) (f : G→H) : BISTMatrixVC.Var G A → F :=
  fun v => e (f v.1) v.2.1 v.2.2
theorem mat_assignment (e : H → Matrix A A F) (f : G→H) (g : G) :
    BISTMatrixVC.mat (assignment e f) g = e (f g) := rfl
theorem gl_range_vc (e : H → Matrix A A F) (he : Function.Injective e)
    (hmul : ∀ x y, e (x*y) = e x * e y) (hA : 0 < Fintype.card A) :
    (rangeFamily (G:=G) (H:=H)).vcDim ≤ 6*(Fintype.card G * Fintype.card A^2) := by
  classical
  apply Finset.sup_le
  intro S hS
  let q : S → G×G×G := fun a => (a.1.1,a.1.2,a.1.1*a.1.2)
  have hs : ∀ T : Finset S, ∃ z ∈ (Set.univ : Set (BISTMatrixVC.Var G A → F)), ∀ a : S,
      a ∈ T ↔ BISTMatrixVC.mat z (q a).1 * BISTMatrixVC.mat z (q a).2.1 ≠ BISTMatrixVC.mat z (q a).2.2 := by
    intro T
    obtain ⟨f,hf⟩ := shatter_witness (H:=H) S (Finset.mem_shatterer.mp hS) T
    refine ⟨assignment e f,Set.mem_univ _,fun a => ?_⟩
    simp only [q,mat_assignment,←hmul]
    exact (hf a).trans (not_congr (eq_comm.trans he.eq_iff.symm))
  have h := BISTMatrixVC.gl_vc q Set.univ Fintype.card_pos hA hs
  rw [Fintype.card_coe] at h
  exact h.le

theorem pgl_range_vc (e : H → Matrix A A F) (hu : ∀ x, IsUnit (e x))
    (he : ∀ x y z : H, x*y=z ↔ ∃ c : F, c≠0 ∧ e x * e y = c • e z)
    (hA : 0 < Fintype.card A) :
    (rangeFamily (G:=G) (H:=H)).vcDim ≤ 6*(Fintype.card G * Fintype.card A^2) := by
  classical
  apply Finset.sup_le
  intro S hS
  let q : S → G×G×G := fun a => (a.1.1,a.1.2,a.1.1*a.1.2)
  let X : Set (BISTMatrixVC.Var G A → F) := {z | ∀ g, IsUnit (BISTMatrixVC.mat z g)}
  have hs : ∀ T : Finset S, ∃ z ∈ X, ∀ a : S,
      a ∈ T ↔ ¬∃ c : F, c≠0 ∧ BISTMatrixVC.mat z (q a).1 * BISTMatrixVC.mat z (q a).2.1 = c • BISTMatrixVC.mat z (q a).2.2 := by
    intro T
    obtain ⟨f,hf⟩ := shatter_witness (H:=H) S (Finset.mem_shatterer.mp hS) T
    refine ⟨assignment e f,?_,fun a => ?_⟩
    · intro g; simpa only [mat_assignment] using hu (f g)
    · simp only [q,mat_assignment,←he]
      exact (hf a).trans (not_congr eq_comm)
  have h := BISTMatrixVC.pgl_vc_units q X Fintype.card_pos hA (fun _ hz => hz) hs
  rw [Fintype.card_coe] at h
  exact h.le

theorem generic_bad_mem {Ω I : Type*} [Fintype Ω] [DecidableEq Ω] [Fintype I] [DecidableEq I]
    (F : Finset (Finset Ω)) (s : I→Ω) :
    s ∈ BISTVCNet.bad F ↔ ∃ R ∈ F, Fintype.card Ω ≤ 40*R.card ∧ ∀ i, s i ∉ R := by
  simp only [BISTVCNet.bad, Finset.mem_filter, Finset.mem_univ, true_and]
theorem bad_hit_iff {m : ℕ} (s : Fin m → G×G) :
    s ∈ BISTVCNet.bad (rangeFamily (G:=G) (H:=H)) ↔ ¬ BISTIntegrated.Hit (BISTSampling.sampleSet s) H := by
  classical
  constructor
  · intro hs h
    obtain ⟨R,hR,hsize,hmiss⟩ := (generic_bad_mem _ s).mp hs
    obtain ⟨f,_,rfl⟩ := Finset.mem_image.mp hR
    have hc : BISTOverlap.Consistent (BISTSampling.sampleSet s) f := by
      intro a ha
      obtain ⟨i,_,rfl⟩ := Finset.mem_image.mp ha
      have hn := hmiss i
      rwa [mem_violations,not_not] at hn
    have hh := h f hc
    rw [Fintype.card_prod] at hsize
    omega
  · intro h
    apply (generic_bad_mem _ s).mpr
    unfold BISTIntegrated.Hit at h
    push Not at h
    obtain ⟨f,hc,hsize⟩ := h
    refine ⟨BISTMajority.violations f,Finset.mem_image.mpr ⟨f,Finset.mem_univ _,rfl⟩,?_,?_⟩
    · rw [Fintype.card_prod]
      exact hsize
    · intro i hi
      apply (mem_violations f (s i)).mp hi
      exact hc _ (Finset.mem_image.mpr ⟨i,Finset.mem_univ _,rfl⟩)

theorem hit_failure_fraction (r : ℕ) (hr : 0<r) (hv : (rangeFamily (G:=G) (H:=H)).vcDim≤r) :
    ((Finset.univ.filter fun s : Fin (2560*r) → G×G =>
      ¬BISTIntegrated.Hit (BISTSampling.sampleSet s) H).card : ℚ) /
      (Fintype.card (Fin (2560*r) → G×G) : ℚ) ≤ (1/2:ℚ)^r := by
  have he : (Finset.univ.filter fun s : Fin (2560*r) → G×G =>
      ¬BISTIntegrated.Hit (BISTSampling.sampleSet s) H) =
      BISTVCNet.bad (rangeFamily (G:=G) (H:=H)) := by
    ext s
    simp only [Finset.mem_filter,Finset.mem_univ,true_and]
    exact (bad_hit_iff (H:=H) s).symm
  rw [he]
  exact BISTVCNet.epsilon_net_fraction _ r hr hv (by simp) Fintype.card_pos

variable {J : Type*} [Fintype J] [DecidableEq J]
variable (T : J → Type*) [∀ j, Group (T j)] [∀ j, Fintype (T j)]

def k0 (G : Type*) [Fintype G] : ℕ := (Fintype.card G+9)/10
def stoppedBad (r : ℕ) : Finset (Fin (2560*r) → G×G) :=
  Finset.univ.filter fun s => ¬ BISTIntegrated.StopConditions (BISTSampling.sampleSet s) (k0 G)
def targetBad (r : ℕ) (j : J) : Finset (Fin (2560*r) → G×G) :=
  Finset.univ.filter fun s => ¬ BISTIntegrated.Hit (BISTSampling.sampleSet s) (T j)
def allBad (r : ℕ) : Finset (Fin (2560*r) → G×G) :=
  stoppedBad (G:=G) r ∪ (Finset.univ : Finset J).biUnion (targetBad (G:=G) T r)

theorem allBad_iff (r : ℕ) (s : Fin (2560*r) → G×G) :
    s ∉ allBad (G:=G) T r ↔ BISTIntegrated.StopConditions (BISTSampling.sampleSet s) (k0 G) ∧
      ∀ j, BISTIntegrated.Hit (BISTSampling.sampleSet s) (T j) := by
  simp [allBad,stoppedBad,targetBad]

theorem allBad_fraction (r : ℕ) (hN : 36 ≤ Fintype.card G) (hr : Fintype.card G ≤ r)
    (hv : ∀ j, (rangeFamily (G:=G) (H:=T j)).vcDim ≤ r) :
    ((allBad (G:=G) T r).card : ℚ) / (Fintype.card (Fin (2560*r) → G×G) : ℚ) ≤
      (1/2:ℚ)^Fintype.card G + (Fintype.card J : ℚ)*(1/2:ℚ)^r := by
  classical
  let C : ℚ := Fintype.card (Fin (2560*r) → G×G)
  have hC : 0 < C := by dsimp [C]; exact_mod_cast (Fintype.card_pos (α:=Fin (2560*r) → G×G))
  have hstop : ((stoppedBad (G:=G) r).card : ℚ) / C ≤ (1/2:ℚ)^Fintype.card G :=
    BISTSampling.stop_failure_all_large _ hN (by omega)
  have hhit : ∀ j, ((targetBad (G:=G) T r j).card : ℚ) / C ≤ (1/2:ℚ)^r :=
    fun j => hit_failure_fraction (H:=T j) r (by omega) (hv j)
  have hU : (allBad (G:=G) T r).card ≤
      (stoppedBad (G:=G) r).card + ∑ j, (targetBad (G:=G) T r j).card :=
    (Finset.card_union_le _ _).trans (Nat.add_le_add_left Finset.card_biUnion_le _)
  have hCast : ((allBad (G:=G) T r).card : ℚ) ≤
      ((stoppedBad (G:=G) r).card : ℚ) + ∑ j, ((targetBad (G:=G) T r j).card : ℚ) := by
    exact_mod_cast hU
  change ((allBad (G:=G) T r).card : ℚ) / C ≤ _
  calc
    _ ≤ (((stoppedBad (G:=G) r).card : ℚ) + ∑ j, ((targetBad (G:=G) T r j).card : ℚ)) / C :=
      div_le_div_of_nonneg_right hCast hC.le
    _ = ((stoppedBad (G:=G) r).card : ℚ) / C + ∑ j, ((targetBad (G:=G) T r j).card : ℚ) / C := by
      rw [add_div,Finset.sum_div]
    _ ≤ (1/2:ℚ)^Fintype.card G + ∑ _j : J, (1/2:ℚ)^r :=
      add_le_add hstop (Finset.sum_le_sum fun j _ => hhit j)
    _ = _ := by simp

def Recovered {r : ℕ} (s : Fin (2560*r) → G×G) : Prop :=
    ∃ (c : BISTIntegrated.StopConditions (BISTSampling.sampleSet s) (k0 G))
      (hit : ∀ j, BISTIntegrated.Hit (BISTSampling.sampleSet s) (T j)),
      (∀ j, Nat.card (BISTIntegrated.Clusters (BISTSampling.sampleSet s) (k0 G) c (hit j)) =
          Nat.card (G →* T j)) ∧
      (∀ j, Nat.card {a : BISTIntegrated.Clusters (BISTSampling.sampleSet s) (k0 G) c (hit j) //
          Subgroup.closure (BISTOverlap.retainedRows (BISTIntegrated.representative _ _ c (hit j) a).1 : Set (T j)) = ⊤} =
          Nat.card {h : G→*T j // Function.Surjective h}) ∧
      Nonempty (G ⧸ BISTIntegrated.residual T ≃*
        ↥(Subgroup.closure (↑(BISTOverlap.retainedRows (BISTOverlap.combinedRows
          (BISTIntegrated.familyRows T (BISTSampling.sampleSet s) (k0 G) c hit))) :
          Set ((i : BISTIntegrated.ClusterIndex T (BISTSampling.sampleSet s) (k0 G) c hit) →
            BISTIntegrated.ClusterTarget T (BISTSampling.sampleSet s) (k0 G) c hit i))))

theorem on_good_samples (r : ℕ) (s : Fin (2560*r) → G×G)
    (hs : s ∉ allBad (G:=G) T r) : Recovered T s := by
  obtain ⟨c,hit⟩ := (allBad_iff T r s).mp hs
  exact ⟨c,hit,fun j => BISTIntegrated.hom_count_reconstructed _ _ c (hit j),
    fun j => BISTIntegrated.epi_count_reconstructed _ _ c (hit j),
    ⟨BISTIntegrated.universal_residual_equiv T _ _ c hit⟩⟩

theorem recovered_iff {r : ℕ} (s : Fin (2560*r) → G×G) :
    Recovered T s ↔ s ∉ allBad (G:=G) T r := by
  constructor
  · rintro ⟨c,hit,h⟩
    exact (allBad_iff T r s).mpr ⟨c,hit⟩
  · exact on_good_samples T r s

def budget (n D ell : ℕ) : ℕ := 6*n*D^2+n+ell

theorem represented_family_failure
    {E Aidx : J → Type*} [∀ j, Field (E j)] [∀ j, Fintype (Aidx j)] [∀ j, DecidableEq (Aidx j)]
    (e : (j : J) → T j → Matrix (Aidx j) (Aidx j) (E j)) (D ell : ℕ)
    (hN : 36 ≤ Fintype.card G) (hL : Fintype.card J ≤ 2^ell)
    (hD : ∀ j, 0 < Fintype.card (Aidx j) ∧ Fintype.card (Aidx j) ≤ D)
    (hrepr : ∀ j, (Function.Injective (e j) ∧ ∀ x y, e j (x*y)=e j x*e j y) ∨
      ((∀ x, IsUnit (e j x)) ∧ ∀ x y z : T j, x*y=z ↔
          ∃ c : E j, c≠0 ∧ e j x*e j y=c • e j z)) :
    ((allBad (G:=G) T (budget (Fintype.card G) D ell)).card : ℚ) /
      (Fintype.card (Fin (2560*budget (Fintype.card G) D ell) → G×G) : ℚ) ≤
      2*(1/2:ℚ)^Fintype.card G := by
  let n := Fintype.card G
  let r := budget n D ell
  have hr : n ≤ r := by unfold r budget; omega
  have hr2 : n+ell≤r := by unfold r budget; omega
  have hv : ∀ j, (rangeFamily (G:=G) (H:=T j)).vcDim≤r := by
    intro j
    have hb : (rangeFamily (G:=G) (H:=T j)).vcDim≤6*(n*Fintype.card (Aidx j)^2) := by
      rcases hrepr j with h|h
      · exact gl_range_vc (e j) h.1 h.2 (hD j).1
      · exact pgl_range_vc (e j) h.1 h.2 (hD j).1
    have hh := Nat.mul_le_mul_left (6*n) (Nat.pow_le_pow_left (hD j).2 2)
    unfold r budget
    nlinarith only [hb,hh]
  have h := allBad_fraction (G:=G) T r hN hr hv
  have hL' : (Fintype.card J : ℚ) ≤ 2^ell := by exact_mod_cast hL
  have hp : (1/2:ℚ)^r ≤ (1/2:ℚ)^(n+ell) := by
    rcases eq_or_lt_of_le hr2 with he|hlt
    · rw [←he]
    · exact (pow_lt_pow_right_of_lt_one₀ (by norm_num) (by norm_num) hlt).le
  have hh : (Fintype.card J : ℚ) * (1/2:ℚ)^r ≤ (1/2:ℚ)^n := by
    calc
      _ ≤ (2:ℚ)^ell * (1/2:ℚ)^(n+ell) := mul_le_mul hL' hp (by positivity) (by positivity)
      _ = (1/2:ℚ)^n := by
        rw [pow_add]
        rw [mul_left_comm,← mul_pow]
        norm_num
  exact h.trans (by nlinarith only [hh])

theorem represented_family_recovery
    {E Aidx : J → Type*} [∀ j, Field (E j)] [∀ j, Fintype (Aidx j)] [∀ j, DecidableEq (Aidx j)]
    (e : (j : J) → T j → Matrix (Aidx j) (Aidx j) (E j)) (D ell : ℕ)
    (hN : 36 ≤ Fintype.card G) (hL : Fintype.card J ≤ 2^ell)
    (hD : ∀ j, 0 < Fintype.card (Aidx j) ∧ Fintype.card (Aidx j) ≤ D)
    (hrepr : ∀ j, (Function.Injective (e j) ∧ ∀ x y, e j (x*y)=e j x*e j y) ∨
      ((∀ x, IsUnit (e j x)) ∧ ∀ x y z : T j, x*y=z ↔
          ∃ c : E j, c≠0 ∧ e j x*e j y=c • e j z)) :
    ((Finset.univ.filter (fun s : Fin (2560*budget (Fintype.card G) D ell) → G×G =>
       ¬ Recovered T s)).card : ℚ) /
      (Fintype.card (Fin (2560*budget (Fintype.card G) D ell) → G×G) : ℚ) ≤
      2*(1/2:ℚ)^Fintype.card G := by
  classical
  have he : (Finset.univ.filter (fun s : Fin (2560*budget (Fintype.card G) D ell) → G×G =>
       ¬ Recovered T s)) = allBad (G:=G) T (budget (Fintype.card G) D ell) := by
    ext s
    simp [recovered_iff]
  rw [he]
  exact represented_family_failure T e D ell hN hL hD hrepr

theorem residual_trivial (hsep : ∀ g : G, g ≠ 1 → ∃ j, ∃ f : G→*T j, f g ≠ 1) :
    BISTIntegrated.residual T = (⊥ : Subgroup G) := by
  ext g
  simp only [BISTIntegrated.residual,Subgroup.mem_iInf,MonoidHom.mem_ker,Subgroup.mem_bot]
  constructor
  · intro hg
    by_contra hn
    obtain ⟨j,f,hf⟩ := hsep g hn
    exact hf (hg j f)
  · intro hg j f
    simp [hg]
noncomputable def quotient_faithful (hsep : ∀ g : G, g ≠ 1 → ∃ j, ∃ f : G→*T j, f g ≠ 1) :
    G ≃* G ⧸ BISTIntegrated.residual T := by
  have he : BISTIntegrated.residual T = (⊥ : Subgroup G) := residual_trivial T hsep
  exact (QuotientGroup.quotientBot (G:=G)).symm.trans (QuotientGroup.quotientMulEquivOfEq he.symm)
theorem recovered_faithful {r : ℕ} (s : Fin (2560*r) → G×G)
    (hsep : ∀ g : G, g ≠ 1 → ∃ j, ∃ f : G→*T j, f g ≠ 1)
    (hs : Recovered T s) :
    ∃ (c : BISTIntegrated.StopConditions (BISTSampling.sampleSet s) (k0 G))
      (hit : ∀ j, BISTIntegrated.Hit (BISTSampling.sampleSet s) (T j)),
      Nonempty (G ≃*
        ↥(Subgroup.closure (↑(BISTOverlap.retainedRows (BISTOverlap.combinedRows
          (BISTIntegrated.familyRows T (BISTSampling.sampleSet s) (k0 G) c hit))) :
          Set ((i : BISTIntegrated.ClusterIndex T (BISTSampling.sampleSet s) (k0 G) c hit) →
            BISTIntegrated.ClusterTarget T (BISTSampling.sampleSet s) (k0 G) c hit i)))) := by
  obtain ⟨c,hit,_,_,⟨he⟩⟩ := hs
  exact ⟨c,hit,⟨(quotient_faithful T hsep).trans he⟩⟩
#print axioms mem_violations
#print axioms shatter_witness
#print axioms mat_assignment
#print axioms gl_range_vc
#print axioms pgl_range_vc
#print axioms generic_bad_mem
#print axioms bad_hit_iff
#print axioms hit_failure_fraction
#print axioms allBad_iff
#print axioms allBad_fraction
#print axioms on_good_samples
#print axioms recovered_iff
#print axioms represented_family_failure
#print axioms represented_family_recovery
#print axioms residual_trivial
#print axioms quotient_faithful
#print axioms recovered_faithful
end
end BISTEndToEnd
