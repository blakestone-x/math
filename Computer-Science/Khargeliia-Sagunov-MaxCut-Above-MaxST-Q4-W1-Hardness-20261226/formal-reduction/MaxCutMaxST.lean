import Mathlib.Data.Finset.Card
import Mathlib.Data.Finset.Powerset
import Mathlib.Data.Fintype.Basic
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.BigOperators.Group.Finset.Sigma
import Mathlib.Tactic

set_option autoImplicit false
namespace MaxCutMaxST
open scoped BigOperators

variable {V : Type*} [DecidableEq V]

def internal (E : Finset (V × V)) (S : Finset V) : Finset (V × V) :=
  E.filter (fun e => e.1 ∈ S ∧ e.2 ∈ S)

def crossing (E : Finset (V × V)) (S : Finset V) : Finset (V × V) :=
  E.filter (fun e => (e.1 ∈ S ∧ e.2 ∉ S) ∨ (e.2 ∈ S ∧ e.1 ∉ S))

def independent (E : Finset (V × V)) (S : Finset V) : Prop :=
  ∀ e ∈ E, ¬ (e.1 ∈ S ∧ e.2 ∈ S)

def gain (E : Finset (V × V)) (S : Finset V) : ℤ :=
  (S.card : ℤ) - 2 * ((internal E S).card : ℤ)

def degree (E : Finset (V × V)) (v : V) : ℤ :=
  ∑ e ∈ E, ((if e.1 = v then 1 else 0) + (if e.2 = v then 1 else 0) : ℤ)

def starWeight (E : Finset (V × V)) (v : V) : ℤ := degree E v - 1

theorem internal_empty_iff (E : Finset (V × V)) (S : Finset V) :
    internal E S = ∅ ↔ independent E S := by
  simp [internal, independent, Finset.filter_eq_empty_iff]

theorem independent_gain (E : Finset (V × V)) (S : Finset V) (h : independent E S) :
    gain E S = (S.card : ℤ) := by
  rw [gain,(internal_empty_iff E S).2 h]
  simp

theorem erase_strictly_increases_gain (E : Finset (V × V)) (S : Finset V)
    (e : V × V) (he : e ∈ E) (h1 : e.1 ∈ S) (h2 : e.2 ∈ S) :
    gain E S < gain E (S.erase e.1) := by
  have hsub : internal E (S.erase e.1) ⊆ internal E S := by
    intro p hp
    simp only [internal, Finset.mem_filter] at hp ⊢
    exact ⟨hp.1, (Finset.mem_erase.mp hp.2.1).2, (Finset.mem_erase.mp hp.2.2).2⟩
  have hss : internal E (S.erase e.1) ⊂ internal E S := by
    refine Finset.ssubset_iff_subset_ne.mpr ⟨hsub, ?_⟩
    intro heq
    have hm : e ∈ internal E S := by simp [internal,he,h1,h2]
    rw [← heq] at hm
    simp [internal] at hm
  have hi := Finset.card_lt_card hss
  have hc := Finset.card_erase_add_one h1
  unfold gain
  omega

theorem independent_at_least_gain (E : Finset (V × V)) (S : Finset V) :
    ∃ T ⊆ S, independent E T ∧ gain E S ≤ (T.card : ℤ) := by
  classical
  induction S using Finset.strongInductionOn
  rename_i S ih
  by_cases h : independent E S
  · exact ⟨S, Finset.Subset.rfl, h, le_of_eq (independent_gain E S h)⟩
  · simp only [independent, not_forall, not_not] at h
    obtain ⟨e, he, h1, h2⟩ := h
    obtain ⟨T, ht, hi, hg⟩ := ih (S.erase e.1) (Finset.erase_ssubset h1)
    exact ⟨T, ht.trans (Finset.erase_subset _ _), hi, le_trans (le_of_lt (erase_strictly_increases_gain E S e he h1 h2)) hg⟩

theorem degree_sum_identity (E : Finset (V × V)) (S : Finset V) :
    (∑ v ∈ S, degree E v) = 2 * ((internal E S).card : ℤ) + ((crossing E S).card : ℤ) := by
  classical
  unfold degree
  rw [Finset.sum_comm]
  simp only [Finset.sum_add_distrib, Finset.sum_ite_eq]
  unfold internal crossing
  rw [Finset.card_filter, Finset.card_filter]
  push_cast
  simp only [Finset.mul_sum, ← Finset.sum_add_distrib]
  apply Finset.sum_congr rfl
  intro e he
  by_cases h1 : e.1 ∈ S <;> by_cases h2 : e.2 ∈ S <;> simp [h1,h2]

def starTotal [Fintype V] (E : Finset (V × V)) : ℤ :=
  ∑ v, starWeight E v

def rootCutWeight [Fintype V] (E : Finset (V × V)) (S : Finset V) : ℤ :=
  (∑ v ∈ Finset.univ \ S, starWeight E v) + ((crossing E S).card : ℤ)

theorem root_cut_gain_identity [Fintype V] (E : Finset (V × V)) (S : Finset V) :
    rootCutWeight E S - starTotal E = gain E S := by
  have h : (∑ v ∈ Finset.univ \ S, starWeight E v) + (∑ v ∈ S, starWeight E v) = ∑ v, starWeight E v := Finset.sum_sdiff (Finset.subset_univ S)
  have hs : (∑ v ∈ S, starWeight E v) = (∑ v ∈ S, degree E v) - S.card := by simp [starWeight,Finset.sum_sub_distrib]
  have hg := degree_sum_identity E S
  unfold rootCutWeight starTotal gain
  omega

theorem cut_above_star_iff_independent [Fintype V] (E : Finset (V × V)) (k : ℤ) :
    (∃ S : Finset V, rootCutWeight E S ≥ starTotal E + k) ↔
    ∃ T : Finset V, independent E T ∧ (T.card : ℤ) ≥ k := by
  constructor
  · rintro ⟨S, hs⟩
    have hg := root_cut_gain_identity E S
    obtain ⟨T, _, ht, hT⟩ := independent_at_least_gain E S
    exact ⟨T, ht, by omega⟩
  · rintro ⟨T, ht, hc⟩
    have hg := root_cut_gain_identity E T
    have hi := independent_gain E T ht
    exact ⟨T, by omega⟩

theorem unique_heavy_equal_card_max {A : Type*} [DecidableEq A]
    (R T : Finset A) (w : A → ℤ) (hc : R.card = T.card) (hne : R ≠ T)
    (hR : ∀ e ∈ R, 2 ≤ w e) (hT : ∀ e ∈ T \ R, w e = 1) :
    (∑ e ∈ T, w e) < ∑ e ∈ R, w e := by
  have hdiff := Finset.card_sdiff_eq_card_sdiff_iff.mpr hc
  have hnon : (R \ T).Nonempty := by
    by_contra hn
    have he : R \ T = ∅ := Finset.not_nonempty_iff_eq_empty.mp hn
    have hsub := Finset.sdiff_eq_empty_iff_subset.mp he
    exact hne (Finset.eq_of_subset_of_card_le hsub (le_of_eq hc.symm))
  have hpos := Finset.card_pos.mpr hnon
  have hlow : (2 : ℤ) * ((R \ T).card : ℤ) ≤ ∑ e ∈ R \ T, w e := by
    have hh := Finset.sum_le_sum (s := R \ T) (f := fun _ => (2 : ℤ)) (g := w)
      (fun e he => hR e (Finset.mem_sdiff.mp he).1)
    simpa [mul_comm] using hh
  have hhigh : (∑ e ∈ T \ R, w e) = ((T \ R).card : ℤ) := by
    calc
      (∑ e ∈ T \ R, w e) = ∑ e ∈ T \ R, (1 : ℤ) := Finset.sum_congr rfl hT
      _ = _ := by simp
  have hr : (∑ e ∈ R \ T, w e) + (∑ e ∈ R ∩ T, w e) = ∑ e ∈ R, w e := by
    have hp : R \ (R ∩ T) = R \ T := by ext e; simp
    have hh := Finset.sum_sdiff (s₁ := R ∩ T) (s₂ := R) (f := w) Finset.inter_subset_left
    rwa [hp] at hh
  have ht : (∑ e ∈ T \ R, w e) + (∑ e ∈ R ∩ T, w e) = ∑ e ∈ T, w e := by
    have hp : T \ (R ∩ T) = T \ R := by ext e; simp
    have hh := Finset.sum_sdiff (s₁ := R ∩ T) (s₂ := T) (f := w) Finset.inter_subset_right
    rwa [hp] at hh
  omega

def starEdges [Fintype V] : Finset (V ⊕ (V × V)) :=
  Finset.univ.image Sum.inl

def allEdges [Fintype V] (E : Finset (V × V)) : Finset (V ⊕ (V × V)) :=
  starEdges ∪ E.image Sum.inr

def weight (E : Finset (V × V)) : V ⊕ (V × V) → ℤ
  | .inl v => starWeight E v
  | .inr _ => 1

theorem star_weight_sum [Fintype V] (E : Finset (V × V)) :
    (∑ e ∈ starEdges, weight E e) = starTotal E := by
  unfold starEdges starTotal
  rw [Finset.sum_image]
  · rfl
  · exact fun _ _ _ _ h => Sum.inl.inj h

theorem star_unique_equal_card_max [Fintype V] (E : Finset (V × V))
    (hd : ∀ v, 3 ≤ degree E v) (T : Finset (V ⊕ (V × V)))
    (hc : (starEdges (V := V)).card = T.card) (hne : starEdges ≠ T) :
    (∑ e ∈ T, weight E e) < ∑ e ∈ starEdges, weight E e := by
  apply unique_heavy_equal_card_max starEdges T (weight E) hc hne
  · intro e he
    cases e with
    | inl v =>
      have hh := hd v
      change 2 ≤ degree E v - 1
      omega
    | inr p => simp [starEdges] at he
  · intro e he
    cases e with
    | inl v => simp [starEdges] at he
    | inr p => rfl

def crossesRoot (S : Finset V) : V ⊕ (V × V) → Prop
  | .inl v => v ∉ S
  | .inr e => (e.1 ∈ S ∧ e.2 ∉ S) ∨ (e.2 ∈ S ∧ e.1 ∉ S)

noncomputable def directCutWeight [Fintype V] (E : Finset (V × V)) (S : Finset V) : ℤ := by
  classical
  exact ∑ e ∈ (allEdges E).filter (crossesRoot S), weight E e

theorem direct_cut_weight_identity [Fintype V] (E : Finset (V × V)) (S : Finset V) :
    directCutWeight E S = rootCutWeight E S := by
  classical
  unfold directCutWeight allEdges rootCutWeight
  rw [Finset.filter_union]
  have hstar : (starEdges (V := V)).filter (crossesRoot S) =
      (Finset.univ \ S).image Sum.inl := by
    ext e
    cases e <;> simp [starEdges,crossesRoot]
  have hE : (E.image (Sum.inr : (V × V) → V ⊕ (V × V))).filter (crossesRoot S) =
      (crossing E S).image Sum.inr := by
    ext e
    cases e <;> simp [crossing,crossesRoot]
  rw [hstar,hE,Finset.sum_union]
  · rw [Finset.sum_image,Finset.sum_image]
    · simp [weight]
    · exact fun _ _ _ _ h => Sum.inr.inj h
    · exact fun _ _ _ _ h => Sum.inl.inj h
  · apply Finset.disjoint_left.mpr
    intro e he he'
    cases e <;> simp at he he'

theorem exact_finite_reduction [Fintype V] (E : Finset (V × V)) (k : ℤ) :
    (∃ S : Finset V, directCutWeight E S ≥ (∑ e ∈ starEdges, weight E e) + k) ↔
    ∃ T : Finset V, independent E T ∧ (T.card : ℤ) ≥ k := by
  simp only [direct_cut_weight_identity,star_weight_sum]
  exact cut_above_star_iff_independent E k

def joinOld (E : Finset (V × V)) : Finset ((V ⊕ Fin 3) × (V ⊕ Fin 3)) :=
  E.image (fun e => (Sum.inl e.1, Sum.inl e.2))

def joinCross [Fintype V] : Finset ((V ⊕ Fin 3) × (V ⊕ Fin 3)) :=
  ((Finset.univ : Finset V).product (Finset.univ : Finset (Fin 3))).image
    (fun e => (Sum.inl e.1,Sum.inr e.2))

def joinNew : Finset ((V ⊕ Fin 3) × (V ⊕ Fin 3)) :=
  {(Sum.inr 0,Sum.inr 1),(Sum.inr 0,Sum.inr 2),(Sum.inr 1,Sum.inr 2)}

def joinEdges [Fintype V] (E : Finset (V × V)) : Finset ((V ⊕ Fin 3) × (V ⊕ Fin 3)) :=
  joinOld E ∪ joinCross ∪ joinNew

theorem cross_mem_join [Fintype V] (E : Finset (V × V)) (v : V) (i : Fin 3) :
    (Sum.inl v, Sum.inr i) ∈ joinEdges E := by
  apply Finset.mem_union_left
  apply Finset.mem_union_right
  exact Finset.mem_image.mpr ⟨(v,i), by simp, rfl⟩

theorem new_mem_join [Fintype V] (E : Finset (V × V)) (i j : Fin 3) (hij : i < j) :
    (Sum.inr i, Sum.inr j) ∈ joinEdges E := by
  apply Finset.mem_union_right
  fin_cases i <;> fin_cases j <;> simp_all [joinNew]

theorem old_mem_join [Fintype V] (E : Finset (V × V)) {e : V × V} (he : e∈E) :
    (Sum.inl e.1, Sum.inl e.2) ∈ joinEdges E := by
  apply Finset.mem_union_left
  apply Finset.mem_union_left
  exact Finset.mem_image.mpr ⟨e,he,rfl⟩

theorem join_independent_no_new [Fintype V] (E : Finset (V × V))
    (T : Finset (V ⊕ Fin 3)) (hi : independent (joinEdges E) T)
    (hc : 2 ≤ T.card) (i : Fin 3) : Sum.inr i ∉ T := by
  intro ht
  have hsub : T ⊆ ({Sum.inr i} : Finset (V ⊕ Fin 3)) := by
    intro z hz
    cases z with
    | inl v => exact False.elim (hi _ (cross_mem_join E v i) ⟨hz,ht⟩)
    | inr j =>
      by_cases hj : j=i
      · simpa using hj
      · rcases lt_or_gt_of_ne hj with hh | hh
        · exact False.elim (hi _ (new_mem_join E j i hh) ⟨hz,ht⟩)
        · exact False.elim (hi _ (new_mem_join E i j hh) ⟨ht,hz⟩)
  have h := Finset.card_le_card hsub
  simp at h
  omega

theorem join_independent_iff [Fintype V] (E : Finset (V × V)) (k : ℤ) (hk : 2 ≤ k) :
    (∃ T : Finset (V ⊕ Fin 3), independent (joinEdges E) T ∧ (T.card : ℤ) ≥ k) ↔
    ∃ S : Finset V, independent E S ∧ (S.card : ℤ) ≥ k := by
  classical
  constructor
  · rintro ⟨T,hi,hc⟩
    let S : Finset V := Finset.univ.filter (fun v => Sum.inl v ∈ T)
    have hno : ∀ i, Sum.inr i ∉ T := join_independent_no_new E T hi (by omega)
    have hmem : ∀ v, v∈S ↔ Sum.inl v∈T := by intro v; simp [S]
    have heq : S.image (Sum.inl : V → V ⊕ Fin 3) = T := by
      ext z
      cases z with
      | inl v => simpa using hmem v
      | inr i => simp [hno]
    have hcard : S.card = T.card := by
      rw [← heq, Finset.card_image_of_injective S Sum.inl_injective]
    refine ⟨S, ?_, by omega⟩
    intro e he h
    exact hi _ (old_mem_join E he) ⟨(hmem e.1).1 h.1,(hmem e.2).1 h.2⟩
  · rintro ⟨S,hi,hc⟩
    let T := S.image (Sum.inl : V → V ⊕ Fin 3)
    have hcard : T.card = S.card := Finset.card_image_of_injective S Sum.inl_injective
    refine ⟨T, ?_, by omega⟩
    intro e he ⟨h1,h2⟩
    obtain ⟨v,hv,hv1⟩ := Finset.mem_image.mp h1
    obtain ⟨w,hw,hw2⟩ := Finset.mem_image.mp h2
    have heq : e=(Sum.inl v,Sum.inl w) := Prod.ext hv1.symm hw2.symm
    rw [heq] at he
    simp [joinEdges,joinOld,joinCross,joinNew] at he
    exact hi (v,w) he ⟨hv,hw⟩

theorem degree_ge_three_of_edges (E : Finset (V × V)) (v : V)
    (a b c : V × V) (ha : a∈E) (hb : b∈E) (hc : c∈E)
    (hab : a≠b) (hac : a≠c) (hbc : b≠c)
    (hva : a.1=v ∨ a.2=v) (hvb : b.1=v ∨ b.2=v) (hvc : c.1=v ∨ c.2=v) :
    3 ≤ degree E v := by
  classical
  let S : Finset (V × V) := {a,b,c}
  let g : V × V → ℤ := fun e => (if e.1=v then 1 else 0)+(if e.2=v then 1 else 0)
  have hsub : S⊆E := by intro e he; simp [S] at he; rcases he with h|h|h <;> subst e <;> assumption
  have hs := Finset.sum_le_sum_of_subset_of_nonneg hsub (f := g) (by intro e _ _; simp [g]; split <;> split <;> omega)
  have hm : ∑ e ∈ S,g e = g a + g b + g c := by simp [S,hab,hac,hbc,add_assoc]
  rw [hm] at hs
  have hl : ∀ e : V × V, e.1=v ∨ e.2=v → 1 ≤ g e := by
    intro e h
    rcases h with h|h <;> simp [g,h] <;> split <;> omega
  have h1 := hl a hva
  have h2 := hl b hvb
  have h3 := hl c hvc
  change 3 ≤ ∑ e ∈ E,g e
  omega

theorem join_degree_ge_three [Fintype V] [Nonempty V] (E : Finset (V × V))
    (v : V ⊕ Fin 3) : 3 ≤ degree (joinEdges E) v := by
  classical
  cases v with
  | inl w =>
    exact degree_ge_three_of_edges _ _ (Sum.inl w, Sum.inr 0) (Sum.inl w, Sum.inr 1)
      (Sum.inl w, Sum.inr 2) (cross_mem_join E w 0) (cross_mem_join E w 1)
      (cross_mem_join E w 2) (by simp) (by simp) (by simp)
      (Or.inl rfl) (Or.inl rfl) (Or.inl rfl)
  | inr i =>
    let w : V := Classical.choice inferInstance
    fin_cases i
    · exact degree_ge_three_of_edges _ _ (Sum.inl w,Sum.inr 0) (Sum.inr 0,Sum.inr 1) (Sum.inr 0,Sum.inr 2)
        (cross_mem_join E w 0) (new_mem_join E 0 1 (by decide)) (new_mem_join E 0 2 (by decide))
        (by simp) (by simp) (by simp) (Or.inr rfl) (Or.inl rfl) (Or.inl rfl)
    · exact degree_ge_three_of_edges _ _ (Sum.inl w,Sum.inr 1) (Sum.inr 0,Sum.inr 1) (Sum.inr 1,Sum.inr 2)
        (cross_mem_join E w 1) (new_mem_join E 0 1 (by decide)) (new_mem_join E 1 2 (by decide))
        (by simp) (by simp) (by simp) (Or.inr rfl) (Or.inr rfl) (Or.inl rfl)
    · exact degree_ge_three_of_edges _ _ (Sum.inl w,Sum.inr 2) (Sum.inr 0,Sum.inr 2) (Sum.inr 1,Sum.inr 2)
        (cross_mem_join E w 2) (new_mem_join E 0 2 (by decide)) (new_mem_join E 1 2 (by decide))
        (by simp) (by simp) (by simp) (Or.inr rfl) (Or.inr rfl) (Or.inr rfl)

theorem joined_exact_finite_reduction [Fintype V] (E : Finset (V × V)) (k : ℤ) (hk : 2 ≤ k) :
    (∃ S : Finset (V ⊕ Fin 3),
      directCutWeight (joinEdges E) S ≥ (∑ e ∈ starEdges, weight (joinEdges E) e) + k) ↔
    ∃ T : Finset V, independent E T ∧ (T.card : ℤ) ≥ k := by
  rw [exact_finite_reduction]
  exact join_independent_iff E k hk

#print axioms join_independent_iff
#print axioms join_degree_ge_three
#print axioms joined_exact_finite_reduction
#print axioms unique_heavy_equal_card_max
#print axioms star_unique_equal_card_max
#print axioms direct_cut_weight_identity
#print axioms exact_finite_reduction
#print axioms degree_sum_identity
#print axioms root_cut_gain_identity
#print axioms erase_strictly_increases_gain
#print axioms independent_at_least_gain
#print axioms cut_above_star_iff_independent
end MaxCutMaxST
