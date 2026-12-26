import BISTOverlap
import BISTMajority
namespace BISTIntegrated
open Classical
noncomputable section
set_option linter.unusedSectionVars false
variable {G H : Type*} [Group G] [Group H] [Fintype G] [Fintype H]
structure StopConditions (Q : Finset (G×G)) (k : ℕ) : Prop where
  positive : 0 < k
  noMedium : ∀ D, BISTOverlap.Stopping Q D → k≤D.card → D.card≤2*k → False
  quarter : 4*k≤Fintype.card G
  tenth : Fintype.card G≤10*k

def Hit (Q : Finset (G×G)) (H : Type*) [Group H] : Prop :=
  ∀ f : G→H, BISTOverlap.Consistent Q f →
    40*(BISTMajority.violations f).card < Fintype.card G*Fintype.card G

abbrev Sol (Q : Finset (G×G)) (H : Type*) [Group H] :=
  {f : G→H // BISTOverlap.Consistent Q f}

def corrected (Q : Finset (G×G)) (hit : Hit Q H) (f : Sol Q H) : G→*H :=
  BISTMajority.correctedHom f.1 (by have hh:=hit f.1 f.2; omega)

theorem corrected_small (Q : Finset (G×G)) (k : ℕ) (c : StopConditions Q k)
    (hit : Hit Q H) (f : Sol Q H) :
    (BISTOverlap.bad f.1 (corrected Q hit f)).card < k := by
  have he := BISTMajority.discrepancy_small f.1 (hit f.1 f.2)
  change 10*(BISTOverlap.bad f.1 (corrected Q hit f)).card < Fintype.card G at he
  have hc := c.tenth
  omega

theorem corrected_outside (Q : Finset (G×G)) (k : ℕ) (c : StopConditions Q k)
    (hit : Hit Q H) (f : Sol Q H) (x : G) (hx : x∉BISTOverlap.commonBad Q k) :
    f.1 x=corrected Q hit f x := by
  have hm := BISTOverlap.disagreement_in_common_bad Q k f.1 (corrected Q hit f) f.2 (corrected_small Q k c hit f)
  by_contra he
  exact hx (hm (Finset.mem_filter.mpr ⟨Finset.mem_univ _,he⟩))

theorem hom_consistent (Q : Finset (G×G)) (h : G→*H) : BISTOverlap.Consistent Q h :=
  fun a _=>h.map_mul a.1 a.2

theorem corrected_true (Q : Finset (G×G)) (hit : Hit Q H) (h : G→*H) :
    corrected Q hit ⟨h,hom_consistent Q h⟩=h := by
  have he := BISTMajority.discrepancy_small (f:=h) (hit h (hom_consistent Q h))
  by_contra hne
  have hh := BISTOverlap.distinct_hom_disagree_half h (corrected Q hit ⟨h,hom_consistent Q h⟩) (fun he=>hne he.symm)
  change 10*(BISTOverlap.bad h (corrected Q hit ⟨h,hom_consistent Q h⟩)).card < Fintype.card G at he
  omega

theorem corrected_surjective (Q : Finset (G×G)) (hit : Hit Q H) :
    Function.Surjective (corrected Q hit) :=
  fun h=>⟨⟨h,hom_consistent Q h⟩,corrected_true Q hit h⟩

def hammingRel (Q : Finset (G×G)) (a b : Sol Q H) : Prop :=
  4*(BISTOverlap.bad a.1 b.1).card < Fintype.card G

theorem hamming_corrected_iff (Q : Finset (G×G)) (k : ℕ) (c : StopConditions Q k)
    (hit : Hit Q H) (a b : Sol Q H) :
    hammingRel Q a b ↔ corrected Q hit a=corrected Q hit b := by
  have hU := (BISTOverlap.common_bad_small Q k c.positive c.noMedium).2
  have hc := c.quarter
  exact BISTOverlap.hamming_cluster_iff a.1 b.1
    (corrected Q hit a) (corrected Q hit b) (BISTOverlap.commonBad Q k)
    (by omega) (corrected_outside Q k c hit a) (corrected_outside Q k c hit b)

def clusterSetoid (Q : Finset (G×G)) (k : ℕ) (c : StopConditions Q k) (hit : Hit Q H) :
    Setoid (Sol Q H) where
  r := hammingRel Q
  iseqv := {
    refl := fun a=>(hamming_corrected_iff Q k c hit a a).mpr rfl
    symm := fun {a b} hab=>(hamming_corrected_iff Q k c hit b a).mpr
      ((hamming_corrected_iff Q k c hit a b).mp hab).symm
    trans := fun {a b d} hab hbd=>(hamming_corrected_iff Q k c hit a d).mpr
      (((hamming_corrected_iff Q k c hit a b).mp hab).trans
        ((hamming_corrected_iff Q k c hit b d).mp hbd)) }

abbrev Clusters (Q : Finset (G×G)) (k : ℕ) (c : StopConditions Q k) (hit : Hit Q H) :=
  Quotient (clusterSetoid Q k c hit)

def clusterToHom (Q : Finset (G×G)) (k : ℕ) (c : StopConditions Q k) (hit : Hit Q H) :
   Clusters Q k c hit → G→*H :=
  Quotient.lift (corrected Q hit) (fun a b h=>(hamming_corrected_iff Q k c hit a b).mp h)

theorem clusterToHom_injective (Q : Finset (G×G)) (k : ℕ) (c : StopConditions Q k)
    (hit : Hit Q H) : Function.Injective (clusterToHom Q k c hit) := by
  intro a b
  refine Quotient.inductionOn₂ a b (fun x y he=> ?_)
  apply Quotient.sound
  exact (hamming_corrected_iff Q k c hit x y).mpr he

theorem clusterToHom_surjective (Q : Finset (G×G)) (k : ℕ) (c : StopConditions Q k)
    (hit : Hit Q H) : Function.Surjective (clusterToHom Q k c hit) := by
  intro h
  obtain ⟨f,hf⟩ := corrected_surjective Q hit h
  exact ⟨Quotient.mk _ f,hf⟩

def clusterEquivHom (Q : Finset (G×G)) (k : ℕ) (c : StopConditions Q k)
    (hit : Hit Q H) : Clusters Q k c hit ≃ (G→*H) :=
  Equiv.ofBijective (clusterToHom Q k c hit)
    ⟨clusterToHom_injective Q k c hit,clusterToHom_surjective Q k c hit⟩

theorem hom_count_reconstructed (Q : Finset (G×G)) (k : ℕ) (c : StopConditions Q k)
    (hit : Hit Q H) : Nat.card (Clusters Q k c hit)=Nat.card (G→*H) :=
  Nat.card_congr (clusterEquivHom Q k c hit)

def representative (Q : Finset (G×G)) (k : ℕ) (c : StopConditions Q k)
    (hit : Hit Q H) (a : Clusters Q k c hit) : Sol Q H := Quotient.out a

theorem corrected_representative (Q : Finset (G×G)) (k : ℕ) (c : StopConditions Q k)
    (hit : Hit Q H) (a : Clusters Q k c hit) :
    corrected Q hit (representative Q k c hit a)=clusterToHom Q k c hit a := by
  have h := Quotient.out_eq a
  exact congrArg (clusterToHom Q k c hit) h

theorem representative_image_recovered (Q : Finset (G×G)) (k : ℕ) (c : StopConditions Q k)
    (hit : Hit Q H) (a : Clusters Q k c hit) :
    Subgroup.closure (BISTOverlap.retainedRows (representative Q k c hit a).1 : Set H)=
      (clusterToHom Q k c hit a).range := by
  rw [← corrected_representative Q k c hit a]
  apply BISTOverlap.deterministic_observed_recovery
  have hh := corrected_small Q k c hit (representative Q k c hit a)
  have hc := c.quarter
  omega

theorem epi_count_reconstructed (Q : Finset (G×G)) (k : ℕ) (c : StopConditions Q k)
    (hit : Hit Q H) :
    Nat.card {a : Clusters Q k c hit //
      Subgroup.closure (BISTOverlap.retainedRows (representative Q k c hit a).1 : Set H)=⊤} =
    Nat.card {h : G→*H // Function.Surjective h} := by
  apply Nat.card_congr
  apply Equiv.subtypeEquiv (clusterEquivHom Q k c hit)
  intro a
  rw [representative_image_recovered Q k c hit a]
  exact MonoidHom.range_eq_top

section Family
variable {I : Type*} [Fintype I] [DecidableEq I]
variable (T : I→Type*) [(i : I)→Group (T i)] [(i : I)→Fintype (T i)]
variable (Q : Finset (G×G)) (k : ℕ) (c : StopConditions Q k) (hit : ∀ i,Hit Q (T i))

abbrev ClusterIndex := Σ i : I, Clusters Q k c (hit i)
abbrev ClusterTarget (a : ClusterIndex T Q k c hit) := T a.1

noncomputable instance clusterIndexFintype : Fintype (ClusterIndex T Q k c hit) :=
  Fintype.ofFinite _
noncomputable instance clusterIndexDecEq : DecidableEq (ClusterIndex T Q k c hit) := Classical.decEq _

def familyCorrected (a : ClusterIndex T Q k c hit) : G→*ClusterTarget T Q k c hit a :=
  clusterToHom Q k c (hit a.1) a.2

def familyRows (a : ClusterIndex T Q k c hit) : G→ClusterTarget T Q k c hit a :=
  (representative Q k c (hit a.1) a.2).1

def residual : Subgroup G := ⨅ i : I, ⨅ h : G→*T i,h.ker

instance residualNormal : (residual (G:=G) T).Normal := by
  constructor
  intro x hx g
  simp only [residual,Subgroup.mem_iInf,MonoidHom.mem_ker] at hx ⊢
  intro i h
  simp [map_mul,map_inv,hx i h]

theorem family_kernel_exact :
    (BISTOverlap.combinedHom (familyCorrected T Q k c hit)).ker=residual (G:=G) T := by
  classical
  rw [BISTOverlap.combined_kernel]
  ext x
  simp only [residual,Subgroup.mem_iInf,MonoidHom.mem_ker]
  constructor
  · intro h i e
    obtain ⟨a,ha⟩ := clusterToHom_surjective Q k c (hit i) e
    have hx := h ⟨i,a⟩
    change clusterToHom Q k c (hit i) a x=1 at hx
    rw [ha] at hx
    exact hx
  · intro hx a
    exact hx a.1 (familyCorrected T Q k c hit a)

theorem family_common_good (a : ClusterIndex T Q k c hit) (x : G)
    (hx : x∉BISTOverlap.commonBad Q k) :
    familyRows T Q k c hit a x=familyCorrected T Q k c hit a x := by
  unfold familyRows familyCorrected
  rw [← corrected_representative Q k c (hit a.1) a.2]
  exact corrected_outside Q k c (hit a.1) (representative Q k c (hit a.1) a.2) x hx

theorem universal_residual_recovered :
    Subgroup.closure (BISTOverlap.retainedRows (BISTOverlap.combinedRows (familyRows T Q k c hit)) :
      Set ((a : ClusterIndex T Q k c hit)→ClusterTarget T Q k c hit a)) =
      (BISTOverlap.combinedHom (familyCorrected T Q k c hit)).range := by
  rw [BISTOverlap.retainedRows_eq]
  apply BISTOverlap.combined_recovered_range _ _ (BISTOverlap.commonBad Q k)
  · have hU := (BISTOverlap.common_bad_small Q k c.positive c.noMedium).2
    have hs := c.quarter
    omega
  · exact family_common_good T Q k c hit

noncomputable def universal_residual_equiv :
    G ⧸ residual (G:=G) T ≃*
      ↥(Subgroup.closure (BISTOverlap.retainedRows (BISTOverlap.combinedRows (familyRows T Q k c hit)) :
        Set ((a : ClusterIndex T Q k c hit)→ClusterTarget T Q k c hit a))) := by
  let h := BISTOverlap.combinedHom (familyCorrected T Q k c hit)
  have he : h.ker=residual (G:=G) T := family_kernel_exact T Q k c hit
  rw [universal_residual_recovered T Q k c hit]
  exact (QuotientGroup.quotientMulEquivOfEq he.symm).trans (QuotientGroup.quotientKerEquivRange h)

end Family
end
end BISTIntegrated

#print axioms BISTIntegrated.corrected_small
#print axioms BISTIntegrated.corrected_outside
#print axioms BISTIntegrated.hom_consistent
#print axioms BISTIntegrated.corrected_true
#print axioms BISTIntegrated.corrected_surjective
#print axioms BISTIntegrated.hamming_corrected_iff
#print axioms BISTIntegrated.clusterToHom_injective
#print axioms BISTIntegrated.clusterToHom_surjective
#print axioms BISTIntegrated.clusterEquivHom
#print axioms BISTIntegrated.hom_count_reconstructed
#print axioms BISTIntegrated.corrected_representative
#print axioms BISTIntegrated.representative_image_recovered
#print axioms BISTIntegrated.epi_count_reconstructed
#print axioms BISTIntegrated.family_kernel_exact
#print axioms BISTIntegrated.family_common_good
#print axioms BISTIntegrated.universal_residual_recovered
#print axioms BISTIntegrated.universal_residual_equiv
