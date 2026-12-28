import Mathlib.Combinatorics.Matroid.IndepAxioms
import Mathlib.Combinatorics.Matroid.Rank.ENat
import Mathlib.Combinatorics.Pigeonhole
import Mathlib.Data.Nat.Choose.Bounds
import Mathlib.Data.ZMod.Basic
import Mathlib.Tactic

open Set
open scoped BigOperators
namespace WelshBases

variable {E I : Type*} [Finite E]

def BlockBase (blocks : I → Set E) (r : ℕ) (A : Set E) : Prop :=
  A.ncard=r ∧ ∀ i, ¬ blocks i ⊆ A

def DisjointBlocks (blocks : I → Set E) : Prop :=
  ∀ i j, i≠j → Disjoint (blocks i) (blocks j)

theorem swap_card (A : Set E) (a z : E) (ha : a∈A) (hz : z∉A) :
    (insert z (A\{a})).ncard=A.ncard := by
  rw [ncard_insert_of_notMem (fun h => hz h.1), ncard_diff_singleton_add_one ha]

theorem blocked_choice (blocks : I → Set E) (r : ℕ) (A B : Set E)
    (hA : BlockBase blocks r A) (hB : BlockBase blocks r B) (a : E) (ha : a∈A\B)
    (z : E) (hz : z∈B\A) (h : ¬BlockBase blocks r (insert z (A\{a}))) :
    ∃ i w, blocks i ⊆ insert z (A\{a}) ∧ z∈blocks i ∧ w∈blocks i ∧ w∈(A\B)\{a} := by
  have hcard := (swap_card A a z ha.1 hz.2).trans hA.1
  have h' : ¬ ∀ i, ¬blocks i ⊆ insert z (A\{a}) := fun h' => h ⟨hcard,h'⟩
  obtain ⟨i,hi⟩ := not_forall.mp h'
  have hi' : blocks i ⊆ insert z (A\{a}) := not_not.mp hi
  have hzB : z∈blocks i := by
    by_contra hz'
    apply hA.2 i
    intro w hw
    rcases hi' hw with he|he
    · exact (hz' (he ▸ hw)).elim
    · exact he.1
  have hw : ∃ w, w∈blocks i ∧ w∉B := by
    by_contra h
    push Not at h
    exact hB.2 i h
  obtain ⟨w,hw,hwB⟩ := hw
  have hw' := hi' hw
  rcases hw' with he|he
  · exact (hwB (he ▸ hz.1)).elim
  · exact ⟨i,w,hi',hzB,hw,⟨⟨he.1,hwB⟩,he.2⟩⟩

theorem block_exchange (blocks : I → Set E) (r : ℕ) (hd : DisjointBlocks blocks) :
    Matroid.ExchangeProperty (BlockBase blocks r) := by
  intro A B hA hB a ha
  by_contra hn
  push Not at hn
  have hchoice : ∀ z : ↥(B\A), ∃ i w, blocks i ⊆ insert z.val (A\{a}) ∧
      z.val∈blocks i ∧ w∈blocks i ∧ w∈(A\B)\{a} := fun z =>
    blocked_choice blocks r A B hA hB a ha z.val z.property (hn _ z.property)
  choose idx w hsub hz hw hwm using hchoice
  let f : ↥(B\A) → ↥((A\B)\{a}) := fun z => ⟨w z,hwm z⟩
  have hf : Function.Injective f := by
    intro z z' hz'
    have he : w z = w z' := congrArg Subtype.val hz'
    have heI : idx z = idx z' := by
      by_contra hh
      exact (Set.disjoint_left.mp (hd _ _ hh) (hw z) (he.symm ▸ hw z')).elim
    have hmem : z'.val∈blocks (idx z) := heI.symm ▸ hz z'
    have hmem' := hsub z hmem
    rcases hmem' with he'|he'
    · exact Subtype.ext he'.symm
    · exact (z'.property.2 he'.1).elim
  have hle := Nat.card_le_card_of_injective f hf
  rw [Nat.card_coe_set_eq,Nat.card_coe_set_eq] at hle
  have he : (A\B).ncard=(B\A).ncard :=
    (ncard_eq_ncard_iff_ncard_diff_eq_ncard_diff).1 (hA.1.trans hB.1.symm)
  have hlt := ncard_diff_singleton_lt_of_mem ha
  omega

noncomputable def blockMatroid (blocks : I → Set E) (r : ℕ) (hd : DisjointBlocks blocks)
    (hne : ∃ A, BlockBase blocks r A) : Matroid E :=
  Matroid.ofIsBaseOfFinite Set.finite_univ (BlockBase blocks r) hne (block_exchange blocks r hd)
    (fun _ _ => subset_univ _)

theorem block_matroid_bases (blocks : I → Set E) (r : ℕ) (hd : DisjointBlocks blocks)
    (hne : ∃ A, BlockBase blocks r A) (A : Set E) :
    (blockMatroid blocks r hd hne).IsBase A ↔ BlockBase blocks r A := Iff.rfl

def FreeBase (P : Set E → Prop) (A : Set E) : Prop :=
  P A ∧ ∀ a∈A, ∀ z∉A, P (insert z (A\{a}))

def Stable (D : Set (Set E)) : Prop :=
  ∀ A∈D, ∀ a∈A, ∀ z∉A, insert z (A\{a}) ∉ D

def Trimmed (P : Set E → Prop) (D : Set (Set E)) (A : Set E) : Prop :=
  P A ∧ A∉D

theorem free_from_two_missed (blocks : I → Set E) (r : ℕ) (A : Set E)
    (hc : A.ncard=r) (hmiss : ∀ i, ∃ x y, x∈blocks i ∧ y∈blocks i ∧ x∉A ∧ y∉A ∧ x≠y) :
    FreeBase (BlockBase blocks r) A := by
  refine ⟨⟨hc,?_⟩,?_⟩
  · intro i hi
    obtain ⟨x,y,hx,hy,hxa,hya,hxy⟩ := hmiss i
    exact hxa (hi hx)
  · intro a ha z hz
    refine ⟨(swap_card A a z ha hz).trans hc,?_⟩
    intro i hi
    obtain ⟨x,y,hx,hy,hxa,hya,hxy⟩ := hmiss i
    have hx' := hi hx
    have hy' := hi hy
    rcases hx' with hx'|hx' <;> rcases hy' with hy'|hy'
    · exact hxy (hx'.trans hy'.symm)
    · exact hya hy'.1
    · exact hxa hx'.1
    · exact hxa hx'.1

omit [Finite E] in
theorem trim_exchange (P : Set E → Prop) (D : Set (Set E))
    (hP : Matroid.ExchangeProperty P) (hf : ∀ A∈D, FreeBase P A) (hs : Stable D) :
    Matroid.ExchangeProperty (Trimmed P D) := by
  intro A B hA hB a ha
  obtain ⟨z,hz,hU⟩ := hP A B hA.1 hB.1 a ha
  by_cases hD : insert z (A\{a})∈D
  · let U := insert z (A\{a})
    have hW : ∃ w∈B\A, w≠z := by
      by_contra hn
      push Not at hn
      have hBsub : B⊆U := by
        intro w hw
        by_cases hwa : w∈A
        · exact Or.inr ⟨hwa,fun he => ha.2 (he ▸ hw)⟩
        · exact Or.inl (hn w ⟨hw,hwa⟩)
      have he : B=U := hP.antichain hB.1 hU hBsub
      exact hB.2 (he.symm ▸ hD)
    obtain ⟨w,hw,hwz⟩ := hW
    have hwu : w∉U := by
      rintro (he|he)
      · exact hwz he
      · exact hw.2 he.1
    have hzu : z∈U := mem_insert _ _
    have he : insert w (U\{z})=insert w (A\{a}) := by
      ext k
      simp [U]
      constructor <;> intro ht <;> aesop
    have hh := (hf U hD).2 z hzu w hwu
    have hnot := hs U hD z hzu w hwu
    rw [he] at hh hnot
    exact ⟨w,hw,hh,hnot⟩
  · exact ⟨z,hz,hU,hD⟩

noncomputable def tightenedMatroid (P : Set E → Prop) (D : Set (Set E))
    (hP : Matroid.ExchangeProperty P) (hf : ∀ A∈D, FreeBase P A) (hs : Stable D)
    (hne : ∃ A, Trimmed P D A) : Matroid E :=
  Matroid.ofIsBaseOfFinite Set.finite_univ (Trimmed P D) hne (trim_exchange P D hP hf hs)
    (fun _ _ => subset_univ _)

theorem tightened_bases (P : Set E → Prop) (D : Set (Set E))
    (hP : Matroid.ExchangeProperty P) (hf : ∀ A∈D, FreeBase P A) (hs : Stable D)
    (hne : ∃ A, Trimmed P D A) (A : Set E) :
    (tightenedMatroid P D hP hf hs hne).IsBase A ↔ Trimmed P D A := Iff.rfl

theorem trim_count (P : Set E → Prop) (D : Set (Set E)) (hf : ∀ A∈D, FreeBase P A) :
    {A | Trimmed P D A}.ncard = {A | P A}.ncard - D.ncard := by
  change ({A | P A}\D).ncard = _
  exact ncard_diff (fun A hA => (hf A hA).1)

section Coloring

noncomputable def modColor (n : ℕ) [NeZero n] (A : Set (Fin n)) : ZMod n :=
  ∑ i ∈ A.toFinite.toFinset, (ZMod.finEquiv n) i

theorem modColor_insert (n : ℕ) [NeZero n] (A : Set (Fin n)) (z : Fin n) (hz : z∉A) :
    modColor n (insert z A) = (ZMod.finEquiv n) z + modColor n A := by
  classical
  have he : (insert z A).toFinite.toFinset = insert z A.toFinite.toFinset := by ext x; simp
  unfold modColor
  rw [he,Finset.sum_insert (by simpa using hz)]

theorem modColor_swap (n : ℕ) [NeZero n] (A : Set (Fin n)) (a z : Fin n)
    (ha : a∈A) (hz : z∉A) : modColor n (insert z (A\{a})) ≠ modColor n A := by
  intro he
  have h1 : modColor n A=(ZMod.finEquiv n) a+modColor n (A\{a}) := by
    have hh := modColor_insert n (A\{a}) a (by simp)
    rwa [Set.insert_diff_singleton, Set.insert_eq_of_mem ha] at hh
  rw [modColor_insert n _ z (fun h => hz h.1),h1] at he
  have hh := add_right_cancel he
  exact hz ((ZMod.finEquiv n).injective hh ▸ ha)

theorem monochromatic_stable (n : ℕ) [NeZero n] (D : Set (Set (Fin n))) (c : ZMod n)
    (h : ∀ A∈D, modColor n A=c) : Stable D := by
  intro A hA a ha z hz hnew
  exact modColor_swap n A a z ha hz ((h _ hnew).trans (h _ hA).symm)

theorem choose_stable_free (n d : ℕ) [NeZero n] (P : Set (Fin n) → Prop)
    (hcard : n*d ≤ {A | FreeBase P A}.ncard) :
    ∃ D : Set (Set (Fin n)), D.ncard=d ∧ Stable D ∧ ∀ A∈D, FreeBase P A := by
  classical
  let F : Finset (Set (Fin n)) := {A | FreeBase P A}.toFinite.toFinset
  have hF : F.card={A | FreeBase P A}.ncard := (ncard_eq_toFinset_card _ _).symm
  have hh : (Finset.univ : Finset (ZMod n)).card*d ≤ F.card := by
    rw [Finset.card_univ,ZMod.card,hF]
    exact hcard
  obtain ⟨c,_,hc⟩ := Finset.exists_le_card_fiber_of_mul_le_card_of_maps_to
    (f := modColor n) (s := F) (t := Finset.univ) (fun _ _ => Finset.mem_univ _)
    Finset.univ_nonempty hh
  obtain ⟨D,hD,hDc⟩ := Finset.exists_subset_card_eq hc
  refine ⟨(D:Set (Set (Fin n))),by simpa using hDc, ?_, ?_⟩
  · apply monochromatic_stable n _ c
    intro A hA
    exact (Finset.mem_filter.mp (hD hA)).2
  · intro A hA
    have hh := (Finset.mem_filter.mp (hD hA)).1
    simpa [F] using hh

theorem trim_exact_realization (n r d b : ℕ) [NeZero n] (P : Set (Fin n) → Prop)
    (hP : Matroid.ExchangeProperty P) (hr : ∀ A, P A → A.ncard=r)
    (hc : {A | P A}.ncard=b+d) (hb : 0<b)
    (hf : n*d ≤ {A | FreeBase P A}.ncard) :
    ∃ M : Matroid (Fin n), M.E=Set.univ ∧ M.eRank=r ∧ {A | M.IsBase A}.ncard=b := by
  obtain ⟨D,hD,hs,hfree⟩ := choose_stable_free n d P hf
  have ht := trim_count P D hfree
  rw [hc,hD] at ht
  have hcount : {A | Trimmed P D A}.ncard=b := by omega
  have hne : ∃ A, Trimmed P D A := by
    have h : 0<{A | Trimmed P D A}.ncard := by omega
    exact (Set.ncard_pos (Set.toFinite _)).mp h
  let M := tightenedMatroid P D hP hfree hs hne
  refine ⟨M,rfl, ?_, ?_⟩
  · obtain ⟨A,hA⟩ := hne
    have hM : M.IsBase A := hA
    rw [← hM.encard_eq_eRank, ← A.toFinite.cast_ncard_eq, hr A hA.1]
  · exact hcount

theorem disjoint_block_exact_realization (n r d b : ℕ) [NeZero n]
    (blocks : I → Set (Fin n)) (hd : DisjointBlocks blocks)
    (hc : {A | BlockBase blocks r A}.ncard=b+d) (hb : 0<b)
    (hf : n*d ≤ {A : Set (Fin n) | A.ncard=r ∧ ∀ i, ∃ x y, x∈blocks i ∧ y∈blocks i ∧ x∉A ∧ y∉A ∧ x≠y}.ncard) :
    ∃ M : Matroid (Fin n), M.E=Set.univ ∧ M.eRank=r ∧ {A | M.IsBase A}.ncard=b := by
  apply trim_exact_realization n r d b (BlockBase blocks r) (block_exchange blocks r hd)
    (fun _ h => h.1) hc hb
  apply hf.trans
  apply ncard_le_ncard _ (Set.toFinite _)
  intro A hA
  exact free_from_two_missed blocks r A hA.1 hA.2

end Coloring

section Greedy

def lengthCount (T k : ℕ) (len : ℕ→ℕ) : ℕ :=
  ((Finset.range T).filter (fun i => len i=k)).card

theorem trace_sum (T : ℕ) (rem delta : ℕ→ℝ)
    (hstep : ∀ i<T, delta i=rem i-rem (i+1)) :
    ∑ i ∈ Finset.range T, delta i = rem 0-rem T := by
  induction T with
  | zero => simp
  | succ T ih =>
    rw [Finset.sum_range_succ,ih (fun i hi => hstep i (by omega)),hstep T (by omega)]
    ring

theorem trace_tail (T m : ℕ) (hm : m≤T) (rem delta : ℕ→ℝ)
    (hstep : ∀ i<T, delta i=rem i-rem (i+1)) :
    ∑ i ∈ Finset.Ico m T, delta i = rem m-rem T := by
  rw [Finset.sum_Ico_eq_sub _ hm, trace_sum T rem delta hstep,
    trace_sum m rem delta (fun i hi => hstep i (by omega))]
  ring

theorem trace_monotone (T : ℕ) (rem delta : ℕ→ℝ)
    (hstep : ∀ i<T, delta i=rem i-rem (i+1)) (hdelta : ∀ i<T, 0≤delta i) :
    ∀ i≤T, rem i≤rem 0 := by
  intro i hi
  have hh := trace_sum i rem delta (fun j hj => hstep j (by omega))
  have hsum : 0≤∑ j ∈ Finset.range i, delta j := Finset.sum_nonneg fun j hj => hdelta j (by
    have := Finset.mem_range.mp hj
    omega)
  linarith

theorem trace_count_budget (T k : ℕ) (len : ℕ→ℕ) (rem delta : ℕ→ℝ) (q budget : ℝ)
    (hb : 0≤budget) (hr : 0≤rem T)
    (hstep : ∀ i<T, delta i=rem i-rem (i+1)) (hdelta : ∀ i<T, 0≤delta i)
    (hmin : ∀ i<T, len i=k → q≤delta i)
    (hfirst : ∀ i<T, len i=k → rem i≤budget) :
    (lengthCount T k len:ℝ)*q≤budget := by
  classical
  let F := (Finset.range T).filter (fun i => len i=k)
  change (F.card:ℝ)*q≤budget
  by_cases hF : F.Nonempty
  · let m := F.min' hF
    have hm : m∈F := Finset.min'_mem _ _
    have hmT : m<T := Finset.mem_range.mp ((Finset.mem_filter.mp hm).1)
    have hmk := (Finset.mem_filter.mp hm).2
    have hsub : F ⊆ Finset.Ico m T := by
      intro i hi
      exact Finset.mem_Ico.mpr ⟨Finset.min'_le F _ hi, Finset.mem_range.mp (Finset.mem_filter.mp hi).1⟩
    have hl : (F.card:ℝ)*q ≤ ∑ i∈F, delta i := by
      calc
        _ = ∑ _i∈F, q := by simp [nsmul_eq_mul]
        _ ≤ _ := Finset.sum_le_sum fun i hi => hmin i (Finset.mem_range.mp (Finset.mem_filter.mp hi).1) (Finset.mem_filter.mp hi).2
    have hu : ∑ i∈F, delta i ≤ ∑ i∈Finset.Ico m T, delta i := by
      apply Finset.sum_le_sum_of_subset_of_nonneg hsub
      intro i hi _
      exact hdelta i (Finset.mem_Ico.mp hi).2
    rw [trace_tail T m (by omega) rem delta hstep] at hu
    linarith [hfirst m hmT hmk]
  · rw [Finset.not_nonempty_iff_eq_empty.mp hF]
    simp [hb]

theorem greedy_count_two (T : ℕ) (len : ℕ→ℕ) (rem delta : ℕ→ℝ) (C x : ℝ)
    (hC : 0<C) (hx : 0<x) (hr : 0≤rem T) (h0 : rem 0≤C*x)
    (hstep : ∀ i<T, delta i=rem i-rem (i+1)) (hdelta : ∀ i<T, 0≤delta i)
    (hmin : ∀ i<T, len i=2 → C*x^2/4≤delta i) :
    (lengthCount T 2 len:ℝ) ≤ 4/x := by
  have h := trace_count_budget T 2 len rem delta (C*x^2/4) (C*x)
    (by positivity) hr hstep hdelta hmin
    (fun i hi _ => (trace_monotone T rem delta hstep hdelta i (by omega)).trans h0)
  apply (le_div_iff₀ hx).2
  have hh : 0 < C*x := mul_pos hC hx
  by_contra! hbad
  have hprod := mul_lt_mul_of_pos_right hbad hh
  nlinarith

theorem greedy_count_higher (T k : ℕ) (len : ℕ→ℕ) (rem delta : ℕ→ℝ)
    (C x p q : ℝ) (hC : 0<C) (hx : 0<x) (hp : 0<p) (hq : 0≤q)
    (hr : 0≤rem T) (hstep : ∀ i<T, delta i=rem i-rem (i+1))
    (hdelta : ∀ i<T, 0≤delta i)
    (hmin : ∀ i<T, len i=k → C*p/2≤delta i)
    (hfirst : ∀ i<T, len i=k → rem i≤C*q) (hratio : q*x≤2*p) :
    (lengthCount T k len:ℝ) ≤ 4/x := by
  have h := trace_count_budget T k len rem delta (C*p/2) (C*q)
    (by positivity) hr hstep hdelta hmin hfirst
  apply (le_div_iff₀ hx).2
  have hh : 0<C*p := mul_pos hC hp
  by_contra! hbad
  have hprod := mul_lt_mul_of_pos_right hbad hh
  have hmul := mul_le_mul_of_nonneg_right hratio hC.le
  have hm := mul_le_mul_of_nonneg_right h hx.le
  nlinarith

theorem capacity_from_counts (T L : ℕ) (len : ℕ→ℕ) (x : ℝ)
    (hx : 0<x) (hlen : ∀ i<T, len i≤L)
    (hcount : ∀ k≤L, (lengthCount T k len:ℝ)≤4/x) :
    (∑ i∈Finset.range T, (len i:ℝ)) ≤ (2/x)*L*(L+1) := by
  classical
  have he := Finset.sum_fiberwise_of_maps_to' (s:=Finset.range T) (t:=Finset.range (L+1))
    (g:=len) (fun i hi => Finset.mem_range.mpr (by have := hlen i (Finset.mem_range.mp hi); omega))
    (fun k => (k:ℝ))
  rw [← he]
  have hsum : (∑ k∈Finset.range (L+1), ∑ i∈(Finset.range T).filter (fun i => len i=k), (k:ℝ)) ≤
      ∑ k∈Finset.range (L+1), (4/x)*(k:ℝ) := by
    apply Finset.sum_le_sum
    intro k hk
    simp only [Finset.sum_const,nsmul_eq_mul]
    exact mul_le_mul_of_nonneg_right (hcount k (by have := Finset.mem_range.mp hk; omega)) (by positivity)
  apply hsum.trans
  rw [← Finset.mul_sum]
  have hnat := Finset.sum_range_id_mul_two (L+1)
  rw [Nat.add_sub_cancel] at hnat
  have hreal : (∑ k∈Finset.range (L+1), (k:ℝ))*2=(L+1)*L := by
    have hcast := congrArg (fun m : ℕ => (m:ℝ)) hnat
    push_cast at hcast
    exact hcast
  rw [show ∑ k∈Finset.range (L+1), (k:ℝ) = (L+1)*L/2 by linarith]
  field_simp
  ring_nf
  rfl

theorem capacity_half (T L n r : ℕ) (len : ℕ→ℕ) (hn : 0<n) (hr : 0<r)
    (hlen : ∀ i<T, len i≤L) (hcount : ∀ k≤L, (lengthCount T k len:ℝ)≤4/((r:ℝ)/n))
    (hcap : 2*(L:ℝ)*(L+1)/r < 1/2) :
    (∑ i∈Finset.range T, (len i:ℝ)) < n/2 := by
  have hnr : (0:ℝ)<n := by exact_mod_cast hn
  have hrr : (0:ℝ)<r := by exact_mod_cast hr
  have hh := capacity_from_counts T L len ((r:ℝ)/n) (by positivity) hlen hcount
  apply lt_of_le_of_lt hh
  have he : (2/((r:ℝ)/n))*L*(L+1) = n*(2*(L:ℝ)*(L+1)/r) := by
    field_simp
  rw [he]
  nlinarith [mul_lt_mul_of_pos_left hcap hnr]

end Greedy
section FiniteReduction

theorem downward_reduce (Attain : ℕ→ℕ→ℕ→Prop) (M : ℕ) (hM : 0<M)
    (hShell : ∀ r k b, M≤r+k → 1≤b → Nat.choose (r+k-1) (min r k)≤b →
      b≤Nat.choose (r+k) r → Attain r k b)
    (hLoop : ∀ r k b, Attain r k b → Attain r (k+1) b)
    (hColoop : ∀ r k b, Attain r k b → Attain (r+1) k b)
    (r k b : ℕ) (hb : 1≤b) (hmax : b≤Nat.choose (r+k) r) :
    Attain r k b ∨ b≤2^M := by
  induction hn : r+k using Nat.strong_induction_on generalizing r k with
  | h N ih =>
    by_cases hN : M≤r+k
    · by_cases hs : Nat.choose (r+k-1) (min r k)≤b
      · exact Or.inl (hShell r k b hN hb hs hmax)
      · by_cases hle : r≤k
        · have hk : 0<k := by omega
          have hdec : r+(k-1)<N := by omega
          have hchoose : b≤Nat.choose (r+(k-1)) r := by
            rw [min_eq_left hle] at hs
            have he : r+k-1=r+(k-1) := by omega
            rw [he] at hs
            omega
          have h := ih (r+(k-1)) hdec r (k-1) hchoose rfl
          rcases h with h|h
          · have h' := hLoop r (k-1) b h
            exact Or.inl (by simpa [Nat.sub_add_cancel (by omega : 1≤k)] using h')
          · exact Or.inr h
        · have hr : 0<r := by omega
          have hdec : (r-1)+k<N := by omega
          have hchoose : b≤Nat.choose ((r-1)+k) (r-1) := by
            rw [min_eq_right (by omega : k≤r)] at hs
            have he : r+k-1=(r-1)+k := by omega
            rw [he, ← Nat.choose_symm_of_eq_add (show (r-1)+k=(r-1)+k by rfl)] at hs
            omega
          have h := ih ((r-1)+k) hdec (r-1) k hchoose rfl
          rcases h with h|h
          · have h' := hColoop (r-1) k b h
            exact Or.inl (by simpa [Nat.sub_add_cancel (by omega : 1≤r)] using h')
          · exact Or.inr h
    · right
      exact hmax.trans ((Nat.choose_le_two_pow _ _).trans (Nat.pow_le_pow_right (by decide) (by omega)))

theorem eventual_from_shell (Attain : ℕ→ℕ→ℕ→Prop) (M : ℕ) (hM : 0<M)
    (hShell : ∀ r k b, M≤r+k → 1≤b → Nat.choose (r+k-1) (min r k)≤b →
      b≤Nat.choose (r+k) r → Attain r k b)
    (hLoop : ∀ r k b, Attain r k b → Attain r (k+1) b)
    (hColoop : ∀ r k b, Attain r k b → Attain (r+1) k b)
    (hSmall : ∀ r k b, 1≤b → b≤Nat.choose (r+k) r → b≤max r k+1 → Attain r k b)
    (r k b : ℕ) (hLarge : 2^(M+1)≤r+k) (hb : 1≤b)
    (hmax : b≤Nat.choose (r+k) r) : Attain r k b := by
  rcases downward_reduce Attain M hM hShell hLoop hColoop r k b hb hmax with h|h
  · exact h
  · apply hSmall r k b hb hmax
    rw [pow_succ] at hLarge
    omega

end FiniteReduction

section SmallConstruction

def OneChoice (C U : Set E) (A : Set E) : Prop := ∃ u∈U, A=insert u C

omit [Finite E] in
theorem oneChoice_exchange (C U : Set E) (hCU : Disjoint C U) :
    Matroid.ExchangeProperty (OneChoice C U) := by
  rintro A B ⟨u,hu,rfl⟩ ⟨v,hv,rfl⟩ a ha
  have hau : a=u := by
    rcases ha.1 with h|h
    · exact h
    · exact (ha.2 (Or.inr h)).elim
  subst a
  have huv : u≠v := fun h => ha.2 (Or.inl h)
  have huC : u∉C := fun h => Set.disjoint_left.mp hCU h hu
  have hvC : v∉C := fun h => Set.disjoint_left.mp hCU h hv
  refine ⟨v,⟨Or.inl rfl,?_⟩,v,hv,?_⟩
  · rintro (h|h)
    · exact huv h.symm
    · exact hvC h
  · congr 1
    ext a
    simp [huC]

omit [Finite E] in
theorem oneChoice_count (C U : Set E) (hCU : Disjoint C U) :
    {A | OneChoice C U A}.ncard=U.ncard := by
  have he : {A | OneChoice C U A} = (fun u => insert u C) '' U := by
    ext A
    simp [OneChoice, eq_comm]
  rw [he]
  apply Set.InjOn.ncard_image
  intro u hu v hv he
  change insert u C = insert v C at he
  have hh : u∈insert v C := by rw [← he]; exact mem_insert _ _
  rcases hh with h|h
  · exact h
  · exact (Set.disjoint_left.mp hCU h hu).elim

theorem oneChoice_realization (C U : Set E) (hCU : Disjoint C U) (hU : U.Nonempty) :
    ∃ M : Matroid E, M.E=Set.univ ∧ M.eRank=C.ncard+1 ∧ {A | M.IsBase A}.ncard=U.ncard := by
  obtain ⟨u,hu⟩ := hU
  have hn : ∃ A, OneChoice C U A := ⟨insert u C,u,hu,rfl⟩
  let M := Matroid.ofIsBaseOfFinite Set.finite_univ (OneChoice C U) hn
    (oneChoice_exchange C U hCU) (fun _ _ => subset_univ _)
  refine ⟨M,rfl,?_,oneChoice_count C U hCU⟩
  have hB : M.IsBase (insert u C) := ⟨u,hu,rfl⟩
  have huc : u∉C := fun h => Set.disjoint_left.mp hCU h hu
  rw [← hB.encard_eq_eRank, encard_insert_of_notMem huc, ← C.toFinite.cast_ncard_eq]

theorem oneChoice_on_fin (r k b : ℕ) (hr : 0<r) (hb : 0<b) (hk : b≤k+1) :
    ∃ M : Matroid (Fin (r+k)), M.E=Set.univ ∧ M.eRank=r ∧ {A | M.IsBase A}.ncard=b := by
  let f : Fin (r-1) → Fin (r+k) := fun i => ⟨i.val,by have := i.isLt; omega⟩
  let g : Fin b → Fin (r+k) := fun i => ⟨r-1+i.val,by have := i.isLt; omega⟩
  let C := Set.range f
  let U := Set.range g
  have hf : Function.Injective f := by
    intro i j he
    apply Fin.ext
    exact congrArg (fun x : Fin (r+k) => x.val) he
  have hg : Function.Injective g := by
    intro i j he
    apply Fin.ext
    have hh := congrArg Fin.val he
    change r-1+i.val=r-1+j.val at hh
    omega
  have hCU : Disjoint C U := by
    rw [Set.disjoint_left]
    rintro x ⟨i,rfl⟩ ⟨j,hj⟩
    have hh := congrArg Fin.val hj
    change r-1+j.val=i.val at hh
    have hi := i.isLt
    omega
  have hU : U.Nonempty := ⟨g ⟨0,hb⟩,⟨_,rfl⟩⟩
  obtain ⟨M,hE,hRank,hCount⟩ := oneChoice_realization C U hCU hU
  have hC : C.ncard=r-1 := by
    rw [ncard_range_of_injective hf]
    simp
  have hUcard : U.ncard=b := by
    rw [ncard_range_of_injective hg]
    simp
  refine ⟨M,hE,?_,hCount.trans hUcard⟩
  rw [hRank,hC]
  exact_mod_cast Nat.sub_add_cancel (by omega : 1≤r)

end SmallConstruction
end WelshBases

#print axioms WelshBases.swap_card
#print axioms WelshBases.blocked_choice
#print axioms WelshBases.block_exchange
#print axioms WelshBases.block_matroid_bases
#print axioms WelshBases.free_from_two_missed
#print axioms WelshBases.trim_exchange
#print axioms WelshBases.tightened_bases
#print axioms WelshBases.trim_count
#print axioms WelshBases.modColor_insert
#print axioms WelshBases.modColor_swap
#print axioms WelshBases.monochromatic_stable
#print axioms WelshBases.choose_stable_free
#print axioms WelshBases.trim_exact_realization
#print axioms WelshBases.disjoint_block_exact_realization
#print axioms WelshBases.trace_sum
#print axioms WelshBases.trace_tail
#print axioms WelshBases.trace_monotone
#print axioms WelshBases.trace_count_budget
#print axioms WelshBases.greedy_count_two
#print axioms WelshBases.greedy_count_higher
#print axioms WelshBases.capacity_from_counts
#print axioms WelshBases.capacity_half
#print axioms WelshBases.downward_reduce
#print axioms WelshBases.eventual_from_shell
#print axioms WelshBases.oneChoice_exchange
#print axioms WelshBases.oneChoice_count
#print axioms WelshBases.oneChoice_realization
#print axioms WelshBases.oneChoice_on_fin
