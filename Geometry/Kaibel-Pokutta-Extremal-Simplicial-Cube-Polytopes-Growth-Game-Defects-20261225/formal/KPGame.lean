import Mathlib.Analysis.MeanInequalities

open Finset
open scoped BigOperators
namespace KPSplit
noncomputable section
variable {d : ℕ}

def argmax (u : Fin d → ℝ) : Finset (Fin d) := by
  classical exact univ.filter (fun i => ∀ k, u k ≤ u i)

def argmin (u : Fin d → ℝ) : Finset (Fin d) := by
  classical exact univ.filter (fun i => ∀ k, u i ≤ u k)

def support (v : Fin d → ℝ) : Finset (Fin d) := by
  classical exact univ.filter (fun i => v i ≠ 0)

def payoff (M : Fin d → Fin d → ℝ) (u : Fin d → ℝ) (j : Fin d) : ℝ :=
  ∑ i, M i j * u i

def columnNormalized (M : Fin d → Fin d → ℝ) : Prop :=
  ∀ j, ∑ i, M i j = 1

def prob (v : Fin d → ℝ) : Prop := (∀ i, 0 ≤ v i) ∧ ∑ i, v i = 1

def nondegenerate (M : Fin d → Fin d → ℝ) : Prop :=
  ∀ v, prob v → (argmax (payoff M v)).card ≤ (support v).card

def mixedBound (M : Fin d → Fin d → ℝ) : Prop :=
  ∀ u : Fin d → ℝ, (∑ i, u i) = 0 → u ≠ 0 →
    (argmax u).card + (argmin (payoff M u)).card ≤ d

@[simp] theorem mem_argmax {u : Fin d → ℝ} {i : Fin d} :
  i ∈ argmax u ↔ ∀ k, u k ≤ u i := by classical simp [argmax]

@[simp] theorem mem_argmin {u : Fin d → ℝ} {i : Fin d} :
  i ∈ argmin u ↔ ∀ k, u i ≤ u k := by classical simp [argmin]

@[simp] theorem mem_support {v : Fin d → ℝ} {i : Fin d} :
  i ∈ support v ↔ v i ≠ 0 := by classical simp [support]

theorem payoff_affine (M : Fin d → Fin d → ℝ) (hM : columnNormalized M)
    (a b : ℝ) (v : Fin d → ℝ) (j : Fin d) :
    payoff M (fun i => a - b * v i) j = a - b * payoff M v j := by
  unfold payoff
  calc
    (∑ i : Fin d, M i j * (a - b * v i)) =
        ∑ i : Fin d, (M i j * a - b * (M i j * v i)) := by
          apply sum_congr rfl; intro i hi; ring
    _ = (∑ i : Fin d, M i j) * a - b * (∑ i : Fin d, M i j * v i) := by
      rw [sum_sub_distrib, sum_mul, mul_sum]
    _ = _ := by rw [hM j, one_mul]

theorem extrema_affine (M : Fin d → Fin d → ℝ) (hM : columnNormalized M)
    (a b : ℝ) (hb : 0 < b) (v : Fin d → ℝ) :
    argmin (payoff M (fun i => a - b * v i)) = argmax (payoff M v) := by
  ext j
  simp only [mem_argmin, mem_argmax, payoff_affine M hM]
  constructor
  · intro h k
    have hh := h k
    exact (mul_le_mul_left hb).mp (by linarith)
  · intro h k
    have hh := (mul_le_mul_left hb).mpr (h k)
    linarith

theorem max_support_complement {v : Fin d → ℝ} (hv : ∀ i, 0 ≤ v i)
    (hz : ∃ i, v i = 0) (a b : ℝ) (hb : 0 < b) :
    (argmax (fun i => a - b * v i)).card + (support v).card = d := by
  classical
  have hmax : argmax (fun i => a - b * v i) =
      univ.filter (fun i => ¬ v i ≠ 0) := by
    ext i
    simp only [mem_argmax, mem_filter, mem_univ, true_and, not_not]
    constructor
    · intro h
      obtain ⟨j,hj⟩ := hz
      have h' := h j
      rw [hj, mul_zero, sub_zero] at h'
      have hp := mul_nonneg hb.le (hv i)
      have he : b * v i = 0 := by linarith
      exact (mul_eq_zero.mp he).resolve_left hb.ne'
    · intro h j
      rw [h, mul_zero, sub_zero]
      exact sub_le_self _ (mul_nonneg hb.le (hv j))
  rw [hmax, support]
  have h := filter_card_add_filter_neg_card_eq_card (s := (univ : Finset (Fin d))) (fun i => v i ≠ 0)
  simpa [Nat.add_comm] using h

theorem exists_normalized {u : Fin d → ℝ} (hd : 0 < d)
    (hu : ∑ i, u i = 0) (hne : u ≠ 0) :
    ∃ (a b : ℝ) (v : Fin d → ℝ), 0 < b ∧ prob v ∧
      (∃ i, v i = 0) ∧ u = fun i => a - b * v i := by
  classical
  haveI : Nonempty (Fin d) := ⟨⟨0,hd⟩⟩
  obtain ⟨j, hj, hmax⟩ := exists_max_image univ u univ_nonempty
  let a := u j
  let w : Fin d → ℝ := fun i => a - u i
  let b := ∑ i, w i
  have hw : ∀ i, 0 ≤ w i := fun i => sub_nonneg.mpr (hmax i (mem_univ i))
  have hwpos : ∃ i, 0 < w i := by
    by_contra! hh
    have he : ∀ i, w i = 0 := fun i => le_antisymm (hh i) (hw i)
    have hconst : ∀ i, u i = a := fun i => by have h := he i; dsimp [w] at h; linarith
    have hs : (d : ℝ) * a = 0 := by
      calc
        (d : ℝ) * a = ∑ _i : Fin d, a := by simp [sum_const, nsmul_eq_mul]
        _ = ∑ i, u i := by apply sum_congr rfl; intro i hi; exact (hconst i).symm
        _ = 0 := hu
    have ha := (mul_eq_zero.mp hs).resolve_left (by exact_mod_cast hd.ne')
    apply hne
    funext i
    simp [hconst i, ha]
  have hb : 0 < b := sum_pos' (fun i hi => hw i) (by obtain ⟨i,hi⟩ := hwpos; exact ⟨i,mem_univ i,hi⟩)
  let v : Fin d → ℝ := fun i => w i / b
  have hv : prob v := by
    constructor
    · intro i; exact div_nonneg (hw i) hb.le
    · change (∑ i, w i / b) = 1
      rw [← sum_div]
      exact div_self hb.ne'
  refine ⟨a,b,v,hb,hv,⟨j,?_⟩,?_⟩
  · simp [v,w,a]
  · funext i
    dsimp [v,w]
    field_simp

theorem mixedBound_iff (M : Fin d → Fin d → ℝ) (hd : 0 < d)
    (hM : columnNormalized M) : mixedBound M ↔ nondegenerate M := by
  classical
  constructor
  · intro h v hv
    by_cases hz : ∃ i, v i = 0
    · let a := 1 / (d : ℝ)
      let u : Fin d → ℝ := fun i => a - v i
      have hd' : (d : ℝ) ≠ 0 := by exact_mod_cast hd.ne'
      have ha : a ≠ 0 := div_ne_zero one_ne_zero hd'
      have hu : (∑ i, u i) = 0 := by
        simp only [u, sum_sub_distrib, hv.2, sum_const, card_univ, Fintype.card_fin, nsmul_eq_mul]
        dsimp [a]
        field_simp
      have hne : u ≠ 0 := by
        intro hzero
        obtain ⟨i,hi⟩ := hz
        have hh := congrFun hzero i
        simp [u,hi] at hh
        exact ha hh
      have hc := h u hu hne
      have he : u = fun i => a - (1:ℝ) * v i := by funext i; simp [u]
      rw [he, extrema_affine M hM a 1 (by norm_num) v] at hc
      have hs := max_support_complement hv.1 hz a 1 (by norm_num)
      omega
    · have hs : support v = univ := by
        ext i; simp [not_exists.mp hz i]
      rw [hs]
      exact card_le_univ _
  · intro h u hu hne
    obtain ⟨a,b,v,hb,hv,hz,he⟩ := exists_normalized hd hu hne
    have hc := h v hv
    have hs := max_support_complement hv.1 hz a b hb
    rw [he, extrema_affine M hM a b hb v]
    omega

/-- Exact functional values on the two labeled layers. -/
def values (M : Fin d → Fin d → ℝ) (u : Fin d → ℝ) (t : ℝ) : Fin d ⊕ Fin d → ℝ :=
  Sum.elim (fun i => u i - t) (fun j => -payoff M u j + t)

def exposed (M : Fin d → Fin d → ℝ) (u : Fin d → ℝ) (t : ℝ) : Finset (Fin d ⊕ Fin d) := by
  classical exact univ.filter (fun i => ∀ k, values M u t k ≤ values M u t i)

@[simp] theorem mem_exposed {M : Fin d → Fin d → ℝ} {u : Fin d → ℝ}
    {t : ℝ} {i : Fin d ⊕ Fin d} :
    i ∈ exposed M u t ↔ ∀ k, values M u t k ≤ values M u t i := by
  classical simp [exposed]

def proper (M : Fin d → Fin d → ℝ) (u : Fin d → ℝ) (t : ℝ) : Prop :=
  exposed M u t ≠ univ

theorem mixed_exposure (M : Fin d → Fin d → ℝ) (u : Fin d → ℝ) (t : ℝ)
    {i j : Fin d} (hi : Sum.inl i ∈ exposed M u t) (hj : Sum.inr j ∈ exposed M u t) :
    exposed M u t = (argmax u).disjSum (argmin (payoff M u)) := by
  have hi' := mem_exposed.mp hi
  have hj' := mem_exposed.mp hj
  have he : u i - t = -payoff M u j + t := by
    apply le_antisymm
    · exact hj' (Sum.inl i)
    · exact hi' (Sum.inr j)
  ext k
  cases k with
  | inl a =>
    rw [inl_mem_disjSum, mem_exposed, mem_argmax]
    constructor
    · intro h b
      have h' := h (Sum.inl b)
      dsimp [values] at h'
      linarith
    · intro h b
      cases b with
      | inl b => dsimp [values]; linarith [h b]
      | inr b =>
        have h' := hj' (Sum.inr b)
        dsimp [values] at h' ⊢
        linarith [h i]
  | inr a =>
    rw [inr_mem_disjSum, mem_exposed, mem_argmin]
    constructor
    · intro h b
      have h' := h (Sum.inr b)
      dsimp [values] at h'
      linarith
    · intro h b
      cases b with
      | inl b =>
        have h' := hi' (Sum.inl b)
        dsimp [values] at h' ⊢
        linarith [h j]
      | inr b => dsimp [values]; linarith [h b]

theorem exists_mixed_exposure (M : Fin d → Fin d → ℝ) (hd : 0 < d) (u : Fin d → ℝ) :
    ∃ t, (∃ i, Sum.inl i ∈ exposed M u t) ∧ (∃ j, Sum.inr j ∈ exposed M u t) := by
  classical
  haveI : Nonempty (Fin d) := ⟨⟨0,hd⟩⟩
  obtain ⟨i,hi,him⟩ := exists_max_image univ u univ_nonempty
  obtain ⟨j,hj,hjm⟩ := exists_min_image univ (payoff M u) univ_nonempty
  let t := (u i + payoff M u j) / 2
  refine ⟨t,⟨i,mem_exposed.mpr ?_⟩,⟨j,mem_exposed.mpr ?_⟩⟩
  · intro k
    cases k with
    | inl k => dsimp [values]; linarith [him k (mem_univ k)]
    | inr k => dsimp [values,t]; linarith [hjm k (mem_univ k)]
  · intro k
    cases k with
    | inl k => dsimp [values,t]; linarith [him k (mem_univ k)]
    | inr k => dsimp [values]; linarith [hjm k (mem_univ k)]

theorem nonzero_proper (M : Fin d → Fin d → ℝ) {u : Fin d → ℝ} (hd : 0 < d)
    (hu : ∑ i, u i = 0) (hne : u ≠ 0) (t : ℝ) : proper M u t := by
  classical
  intro h
  let j : Fin d := ⟨0,hd⟩
  have hconst : ∀ i, u i = u j := by
    intro i
    have hi : Sum.inl i ∈ exposed M u t := by rw [h]; exact mem_univ _
    have hj : Sum.inl j ∈ exposed M u t := by rw [h]; exact mem_univ _
    have h1 := mem_exposed.mp hi (Sum.inl j)
    have h2 := mem_exposed.mp hj (Sum.inl i)
    dsimp [values] at h1 h2
    linarith
  have hz : (d : ℝ) * u j = 0 := by
    calc
      (d : ℝ) * u j = ∑ _i : Fin d, u j := by simp [sum_const,nsmul_eq_mul]
      _ = ∑ i, u i := by apply sum_congr rfl; intro i hi; exact (hconst i).symm
      _ = 0 := hu
  have hj := (mul_eq_zero.mp hz).resolve_left (by exact_mod_cast hd.ne')
  apply hne
  funext i
  simp [hconst i,hj]

theorem proper_mixed_nonzero (M : Fin d → Fin d → ℝ) {u : Fin d → ℝ} {t : ℝ}
    (hp : proper M u t) {i j : Fin d}
    (hi : Sum.inl i ∈ exposed M u t) (hj : Sum.inr j ∈ exposed M u t) : u ≠ 0 := by
  classical
  intro he
  subst u
  have heq : t = 0 := by
    have h1 := mem_exposed.mp hi (Sum.inr j)
    have h2 := mem_exposed.mp hj (Sum.inl i)
    simp [values,payoff] at h1 h2
    linarith
  apply hp
  ext k
  simp only [mem_exposed,mem_univ, iff_true]
  intro l
  cases k <;> cases l <;> simp [values,payoff,heq]

theorem one_layer_card (M : Fin d → Fin d → ℝ) (u : Fin d → ℝ) (t : ℝ)
    (h : ¬(∃ i, Sum.inl i ∈ exposed M u t) ∨ ¬(∃ j, Sum.inr j ∈ exposed M u t)) :
    (exposed M u t).card ≤ d := by
  classical
  rcases h with hleft | hright
  · have hs : exposed M u t ⊆ (∅ : Finset (Fin d)).disjSum (univ : Finset (Fin d)) := by
      intro k hk; cases k with
      | inl i => exact False.elim (hleft ⟨i,hk⟩)
      | inr j => simp
    simpa using card_le_card hs
  · have hs : exposed M u t ⊆ (univ : Finset (Fin d)).disjSum (∅ : Finset (Fin d)) := by
      intro k hk; cases k with
      | inl i => simp
      | inr j => exact False.elim (hright ⟨j,hk⟩)
    simpa using card_le_card hs

/-- Exact finite-supporting-functional formulation of the game criterion.
The geometric realization and affine independence of the layers are separate. -/
theorem all_proper_exposure_iff (M : Fin d → Fin d → ℝ) (hd : 0 < d)
    (hM : columnNormalized M) :
    (∀ (u : Fin d → ℝ) (t : ℝ), (∑ i, u i) = 0 → proper M u t →
      (exposed M u t).card ≤ d) ↔ nondegenerate M := by
  rw [← mixedBound_iff M hd hM]
  constructor
  · intro h u hu hne
    obtain ⟨t,⟨i,hi⟩,⟨j,hj⟩⟩ := exists_mixed_exposure M hd u
    have hh := h u t hu (nonzero_proper M hd hu hne t)
    rwa [mixed_exposure M u t hi hj, card_disjSum] at hh
  · intro h u t hu hp
    by_cases hl : ∃ i, Sum.inl i ∈ exposed M u t
    · by_cases hr : ∃ j, Sum.inr j ∈ exposed M u t
      · obtain ⟨i,hi⟩ := hl
        obtain ⟨j,hj⟩ := hr
        rw [mixed_exposure M u t hi hj, card_disjSum]
        exact h u hu (proper_mixed_nonzero M hp hi hj)
      · exact one_layer_card M u t (Or.inr hr)
    · exact one_layer_card M u t (Or.inl hl)

end
end KPSplit

namespace KPFreeSum
open Finset
noncomputable section
variable {d e : ℕ}
abbrev Input (d e : ℕ) := (Fin (d+1) → ℝ) × (Fin (e+1) → ℝ)
abbrev Output (d e : ℕ) := (Fin (d+1) → ℝ) × (Fin e → ℝ) × ℝ

def embed (z : Input d e) : Output d e :=
  (fun i => z.1 i + z.2 0, fun j => z.1 0 + z.2 j.succ, z.1 0 - z.2 0)

def recover (z : Output d e) : Input d e :=
  (fun i => z.1 i - (z.1 0 - z.2.2) / 2,
    Fin.cases ((z.1 0 - z.2.2) / 2) (fun j => z.2.1 j - (z.1 0 + z.2.2) / 2))

theorem recover_embed (z : Input d e) : recover (embed z) = z := by
  apply Prod.ext
  · funext i; simp [recover,embed]
  · funext i; refine Fin.cases ?_ (fun j => ?_) i
    · simp [recover,embed]
    · simp [recover,embed]

theorem embed_recover (z : Output d e) : embed (recover z) = z := by
  apply Prod.ext
  · funext i; simp [recover,embed]
  · apply Prod.ext
    · funext j; simp [recover,embed]; ring
    · simp [recover,embed]; ring

theorem embed_injective : Function.Injective (embed (d:=d) (e:=e)) :=
  Function.LeftInverse.injective recover_embed

theorem embed_add (x y : Input d e) : embed (x+y) = embed x + embed y := by
  apply Prod.ext
  · funext i; simp [embed]; ring
  · apply Prod.ext
    · funext j; simp [embed]; ring
    · simp [embed]; ring

theorem embed_neg (x : Input d e) : embed (-x) = -embed x := by
  apply Prod.ext
  · funext i; simp [embed]; ring
  · apply Prod.ext
    · funext j; simp [embed]; ring
    · simp [embed]; ring

theorem antipode_iff (x y : Input d e) : embed x = -embed y ↔ x = -y := by
  rw [← embed_neg]
  exact embed_injective.eq_iff

def signs {n : ℕ} (x : Fin n → ℝ) : Prop := ∀ i, x i = 1 ∨ x i = -1
def outputSigns (z : Output d e) : Prop :=
  signs z.1 ∧ signs z.2.1 ∧ (z.2.2 = 1 ∨ z.2.2 = -1)

theorem left_signs (x : Fin (d+1) → ℝ) (hx : signs x) :
    outputSigns (embed ((x,0) : Input d e)) := by
  exact ⟨by simpa [outputSigns, signs,embed] using hx,
    fun j => by simpa [embed] using hx 0, by simpa [embed] using hx 0⟩

theorem right_signs (y : Fin (e+1) → ℝ) (hy : signs y) :
    outputSigns (embed ((0,y) : Input d e)) := by
  refine ⟨fun i => by simpa [embed] using hy 0,
    fun j => by simpa [embed] using hy j.succ,?_⟩
  rcases hy 0 with h|h <;> simp [embed,h]

theorem no_cross_antipode (x : Fin (d+1) → ℝ) (hx : signs x) (y : Fin (e+1) → ℝ) :
    embed ((x,0) : Input d e) ≠ -embed ((0,y) : Input d e) := by
  intro h
  have h' := (antipode_iff _ _).mp h
  have h0 := congrFun (congrArg Prod.fst h') 0
  rcases hx 0 with hh|hh <;> simp [hh] at h0

end
end KPFreeSum
