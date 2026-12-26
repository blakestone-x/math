import BISTIntegrated
import Mathlib.Data.Fintype.Powerset
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity

open scoped BigOperators
noncomputable section
attribute [local instance] Classical.propDecidable
set_option linter.unusedSectionVars false
namespace BISTSampling
variable {G : Type*} [Group G] [Fintype G]
noncomputable def count (p : G × G → Prop) : ℕ := by classical exact (Finset.univ.filter p).card
def single (D : Finset G) (a : G × G) : Prop :=
  (a.1 ∈ D ∧ a.2 ∉ D ∧ a.1*a.2 ∉ D) ∨
  (a.1 ∉ D ∧ a.2 ∈ D ∧ a.1*a.2 ∉ D) ∨
  (a.1 ∉ D ∧ a.2 ∉ D ∧ a.1*a.2 ∈ D)
def ind (p : Prop) : ℕ := if p then 1 else 0
theorem count_eq_sum (p : G × G → Prop) : count p = ∑ a : G × G, ind (p a) := by
  classical
  exact Finset.card_filter _ _
noncomputable def mapAB : G × G ≃ G × G where
  toFun a := (a.1, a.1*a.2)
  invFun a := (a.1, a.1⁻¹*a.2)
  left_inv a := by simp
  right_inv a := by simp
noncomputable def mapBA : G × G ≃ G × G where
  toFun a := (a.1*a.2, a.2)
  invFun a := (a.1*a.2⁻¹, a.2)
  left_inv a := by simp
  right_inv a := by simp
theorem count_equiv (e : G × G ≃ G × G) (p : G × G → Prop) : count (fun a => p (e a)) = count p := by
  classical
  unfold count
  apply Finset.card_bij' (fun a _ => e a) (fun a _ => e.symm a)
  · intro a ha
    simpa using ha
  · intro a ha
    simpa using ha
  · intro a ha
    simp
  · intro a ha
    simp
theorem count_prod (D E : Finset G) :
    count (fun a => a.1 ∈ D ∧ a.2 ∈ E) = D.card * E.card := by
  classical
  unfold count
  have he : (Finset.univ.filter (fun a : G × G => a.1 ∈ D ∧ a.2 ∈ E)) = D ×ˢ E := by
    ext a
    simp
  rw [← Finset.card_product]
  congr 1
  ext a
  simp
theorem first_count (D : Finset G) : count (fun a => a.1 ∈ D) = D.card * Fintype.card G := by
  classical
  simpa using count_prod D (Finset.univ : Finset G)
theorem second_count (D : Finset G) : count (fun a => a.2 ∈ D) = D.card * Fintype.card G := by
  classical
  simpa [Nat.mul_comm] using count_prod (Finset.univ : Finset G) D
theorem third_count (D : Finset G) : count (fun a => a.1*a.2 ∈ D) = D.card * Fintype.card G := by
  trans count (fun a => a.1 ∈ D)
  · simpa [mapBA] using count_equiv (mapBA (G:=G)) (fun a : G × G => a.1 ∈ D)
  · exact first_count _
theorem pair13_count (D : Finset G) : count (fun a => a.1 ∈ D ∧ a.1*a.2 ∈ D) = D.card * D.card := by
  trans count (fun a => a.1 ∈ D ∧ a.2 ∈ D)
  · simpa [mapAB] using count_equiv (mapAB (G:=G)) (fun a : G × G => a.1 ∈ D ∧ a.2 ∈ D)
  · exact count_prod _ _
theorem pair23_count (D : Finset G) : count (fun a => a.1*a.2 ∈ D ∧ a.2 ∈ D) = D.card * D.card := by
  trans count (fun a => a.1 ∈ D ∧ a.2 ∈ D)
  · simpa [mapBA] using count_equiv (mapBA (G:=G)) (fun a : G × G => a.1 ∈ D ∧ a.2 ∈ D)
  · exact count_prod _ _
theorem pointwise (D : Finset G) (a : G × G) :
    ind (a.1 ∈ D) + ind (a.2 ∈ D) +
    ind (a.1*a.2 ∈ D) ≤
    ind (single D a) +
      2 * (ind (a.1 ∈ D ∧ a.2 ∈ D) +
        ind (a.1 ∈ D ∧ a.1*a.2 ∈ D) +
        ind (a.1*a.2 ∈ D ∧ a.2 ∈ D)) := by
  classical
  by_cases h1 : a.1 ∈ D <;> by_cases h2 : a.2 ∈ D <;> by_cases h3 : a.1*a.2 ∈ D <;>
    simp [ind,single,h1,h2,h3]
theorem single_lower (D : Finset G) :
    3*D.card*Fintype.card G ≤ count (single D) + 6*D.card*D.card := by
  classical
  have h := Finset.sum_le_sum (s := (Finset.univ : Finset (G × G))) (fun a _ => pointwise D a)
  simp only [Finset.sum_add_distrib, ← Finset.mul_sum, ← count_eq_sum] at h
  rw [first_count,second_count,third_count,count_prod,pair13_count,pair23_count] at h
  nlinarith
theorem single_band (D : Finset G) (h1 : Fintype.card G ≤ 10*D.card)
    (h2 : 4*D.card ≤ Fintype.card G) :
    3*Fintype.card G*Fintype.card G ≤ 20*count (single D) := by
  have h := single_lower D
  have hA := Nat.mul_le_mul_left (3*D.card) h2
  have hB := Nat.mul_le_mul_right (3*Fintype.card G) h1
  nlinarith

def sampleSet {m : ℕ} (s : Fin m → G × G) : Finset (G × G) := Finset.univ.image s
theorem stopping_iff {m : ℕ} (s : Fin m → G × G) (D : Finset G) :
    BISTOverlap.Stopping (sampleSet s) D ↔ ∀ i, ¬ single D (s i) := by
  classical
  constructor
  · intro h i
    have ha : s i ∈ sampleSet s := Finset.mem_image.mpr ⟨i,Finset.mem_univ _,rfl⟩
    specialize h (s i) ha
    unfold single
    tauto
  · intro h a ha
    obtain ⟨i,_,rfl⟩ := Finset.mem_image.mp ha
    specialize h i
    unfold single at h
    tauto

noncomputable def stopSamples (m : ℕ) (D : Finset G) : Finset (Fin m → G × G) :=
  Finset.univ.filter fun s => BISTOverlap.Stopping (sampleSet s) D
theorem stopSamples_card (m : ℕ) (D : Finset G) :
    (stopSamples m D).card = (Fintype.card G * Fintype.card G - count (single D))^m := by
  classical
  let T := {a : G × G // ¬ single D a}
  let e : (stopSamples m D) ≃ (Fin m → T) :=
    { toFun := fun s i => ⟨s.1 i, (stopping_iff s.1 D).mp (Finset.mem_filter.mp s.2).2 i⟩
      invFun := fun s => ⟨fun i => (s i).1, Finset.mem_filter.mpr ⟨Finset.mem_univ _, (stopping_iff _ D).mpr (fun i => (s i).2)⟩⟩
      left_inv := by intro s; apply Subtype.ext; funext i; rfl
      right_inv := by intro s; funext i; rfl }
  have hc := Fintype.card_congr e
  rw [Fintype.card_coe, Fintype.card_fun, Fintype.card_fin] at hc
  have ht : Fintype.card T = Fintype.card G * Fintype.card G - count (single D) := by
    rw [Fintype.card_subtype_compl, Fintype.card_prod, Fintype.card_subtype]
    rfl
  rwa [ht] at hc

noncomputable def mediumSets (k : ℕ) : Finset (Finset G) :=
  Finset.univ.filter fun D => k ≤ D.card ∧ D.card ≤ 2*k
noncomputable def badSamples (m k : ℕ) : Finset (Fin m → G × G) :=
  (mediumSets (G:=G) k).biUnion (stopSamples m)
theorem bad_iff {m k : ℕ} (s : Fin m → G × G) :
    s ∈ badSamples m k ↔ ∃ D : Finset G, BISTOverlap.Stopping (sampleSet s) D ∧ k ≤ D.card ∧ D.card ≤ 2*k := by
  classical
  simp [badSamples,mediumSets,stopSamples, and_comm]
theorem bad_count (m k : ℕ) (hlo : 8*k ≤ Fintype.card G) (hhi : Fintype.card G ≤ 10*k) :
    20^m * (badSamples (G:=G) m k).card ≤
      2^Fintype.card G * (17 * (Fintype.card G * Fintype.card G))^m := by
  classical
  have hband : ∀ D ∈ mediumSets (G:=G) k,
    20^m * (stopSamples m D).card ≤ (17 * (Fintype.card G * Fintype.card G))^m := by
    intro D hD
    have hd := (Finset.mem_filter.mp hD).2
    have h := single_band D (by omega) (by omega)
    rw [Nat.mul_assoc] at h
    have hu : count (single D) ≤ Fintype.card G * Fintype.card G := by
      unfold count
      simpa [Fintype.card_prod] using Finset.card_filter_le (s := (Finset.univ : Finset (G × G))) (single D)
    rw [stopSamples_card, ← mul_pow]
    apply Nat.pow_le_pow_left
    omega
  calc
    _ ≤ 20^m * ∑ D ∈ mediumSets (G:=G) k, (stopSamples m D).card :=
      Nat.mul_le_mul_left _ Finset.card_biUnion_le
    _ = ∑ D ∈ mediumSets (G:=G) k, 20^m * (stopSamples m D).card := Finset.mul_sum _ _ _
    _ ≤ ∑ _D ∈ mediumSets (G:=G) k, (17*(Fintype.card G*Fintype.card G))^m :=
      Finset.sum_le_sum hband
    _ = (mediumSets (G:=G) k).card * (17*(Fintype.card G*Fintype.card G))^m := by simp
    _ ≤ _ := Nat.mul_le_mul_right _ (by
      have h := Finset.card_le_univ (mediumSets (G:=G) k)
      simpa [Fintype.card_finset] using h)

theorem good_stop_conditions {m k : ℕ} (s : Fin m → G × G)
    (hk : 0 < k) (hlo : 8*k ≤ Fintype.card G) (hhi : Fintype.card G ≤ 10*k)
    (hs : s ∉ badSamples m k) : BISTIntegrated.StopConditions (sampleSet s) k := by
  refine ⟨hk, ?_, by omega, hhi⟩
  intro D hd h1 h2
  exact hs ((bad_iff s).mpr ⟨D,hd,h1,h2⟩)

theorem bad_fraction (m k : ℕ) (hlo : 8*k ≤ Fintype.card G) (hhi : Fintype.card G ≤ 10*k) :
    ((badSamples (G:=G) m k).card : ℚ) / ((Fintype.card G * Fintype.card G : ℕ) : ℚ)^m ≤
      2^Fintype.card G * (17/20 : ℚ)^m := by
  let C : ℚ := (Fintype.card G * Fintype.card G : ℕ)
  have hC : 0 < C := by
    dsimp [C]
    exact_mod_cast (Nat.mul_pos (Fintype.card_pos (α:=G)) Fintype.card_pos)
  have hc : (20:ℚ)^m * ((badSamples (G:=G) m k).card : ℚ) ≤
      2^Fintype.card G * (17*C)^m := by
    dsimp [C]
    exact_mod_cast bad_count (G:=G) m k hlo hhi
  change ((badSamples (G:=G) m k).card : ℚ) / C^m ≤ _
  calc
    _ = (20^m * ((badSamples (G:=G) m k).card : ℚ)) / (20*C)^m := by
      rw [mul_pow]
      field_simp
    _ ≤ (2^Fintype.card G * (17*C)^m) / (20*C)^m :=
      div_le_div_of_nonneg_right hc (by positivity)
    _ = _ := by
      rw [mul_pow,mul_pow,div_pow]
      field_simp
theorem bad_fraction_exponential (m k : ℕ) (hlo : 8*k ≤ Fintype.card G)
    (hhi : Fintype.card G ≤ 10*k) (hm : 10*Fintype.card G ≤ m) :
    ((badSamples (G:=G) m k).card : ℚ) / ((Fintype.card G * Fintype.card G : ℕ) : ℚ)^m ≤
      (1/2 : ℚ)^Fintype.card G := by
  have h := bad_fraction (G:=G) m k hlo hhi
  have hp : (17/20 : ℚ)^m ≤ (17/20 : ℚ)^(10*Fintype.card G) := by
    rcases eq_or_lt_of_le hm with he|hlt
    · rw [← he]
    · exact (pow_lt_pow_right_of_lt_one₀ (by norm_num) (by norm_num) hlt).le
  calc
    _ ≤ _ := h
    _ ≤ 2^Fintype.card G * (17/20:ℚ)^(10*Fintype.card G) :=
      mul_le_mul_of_nonneg_left hp (by positivity)
    _ = (2*(17/20:ℚ)^10)^Fintype.card G := by rw [pow_mul,mul_pow]
    _ ≤ _ := pow_le_pow_left₀ (by positivity) (by norm_num) _

theorem stop_failure_iff {m k : ℕ} (s : Fin m → G × G) (hk : 0 < k)
    (hlo : 8*k ≤ Fintype.card G) (hhi : Fintype.card G ≤ 10*k) :
    s ∈ badSamples m k ↔ ¬ BISTIntegrated.StopConditions (sampleSet s) k := by
  constructor
  · intro hs hc
    obtain ⟨D,hd,h1,h2⟩ := (bad_iff s).mp hs
    exact hc.noMedium D hd h1 h2
  · intro hs
    by_contra hn
    exact hs (good_stop_conditions s hk hlo hhi hn)
theorem stop_failure_exponential (m k : ℕ) (hk : 0 < k) (hlo : 8*k ≤ Fintype.card G)
    (hhi : Fintype.card G ≤ 10*k) (hm : 10*Fintype.card G ≤ m) :
    ((Finset.univ.filter (fun s : Fin m → G × G => ¬ BISTIntegrated.StopConditions (sampleSet s) k)).card : ℚ) /
      (Fintype.card (Fin m → G × G) : ℚ) ≤ (1/2 : ℚ)^Fintype.card G := by
  have he : (Finset.univ.filter (fun s : Fin m → G × G => ¬ BISTIntegrated.StopConditions (sampleSet s) k)) =
      badSamples m k := by
    ext s
    simp only [Finset.mem_filter, Finset.mem_univ, true_and]
    exact (stop_failure_iff s hk hlo hhi).symm
  rw [he,Fintype.card_fun,Fintype.card_fin,Fintype.card_prod,Nat.cast_pow]
  exact bad_fraction_exponential m k hlo hhi hm

theorem stop_failure_all_large (m : ℕ) (hN : 36 ≤ Fintype.card G) (hm : 10*Fintype.card G ≤ m) :
    ((Finset.univ.filter (fun s : Fin m → G × G =>
      ¬ BISTIntegrated.StopConditions (sampleSet s) ((Fintype.card G+9)/10))).card : ℚ) /
      (Fintype.card (Fin m → G × G) : ℚ) ≤ (1/2 : ℚ)^Fintype.card G :=
  stop_failure_exponential m _ (by omega) (by omega) (by omega) hm
#print axioms count_equiv
#print axioms count_prod
#print axioms first_count
#print axioms second_count
#print axioms third_count
#print axioms pair13_count
#print axioms pair23_count
#print axioms pointwise
#print axioms single_lower
#print axioms single_band
#print axioms stopping_iff
#print axioms stopSamples_card
#print axioms bad_iff
#print axioms bad_count
#print axioms good_stop_conditions
#print axioms bad_fraction
#print axioms bad_fraction_exponential
#print axioms stop_failure_iff
#print axioms stop_failure_exponential
#print axioms stop_failure_all_large
end BISTSampling
