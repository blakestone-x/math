import Mathlib.Data.Fintype.Pi
import Mathlib.Data.Fintype.Prod
import Mathlib.Data.List.Induction
import Mathlib.Data.Finset.Card
import Mathlib.Data.Real.Basic
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
open scoped BigOperators
namespace GHCoalescence
noncomputable section
set_option maxHeartbeats 2000000
set_option linter.unusedVariables false
set_option linter.unusedSectionVars false
variable {S : Type*} [Fintype S] [DecidableEq S]

abbrev Map (S : Type*) := S → S
abbrev Graph (S : Type*) := S → S → Prop
def Simple (H : Graph S) : Prop := (∀ x y,H x y→H y x) ∧ ∀ x,¬H x x
def Preserves (H : Graph S) (f : Map S) : Prop := ∀ x y,H x y→H (f x) (f y)

inductive Generated (F : Set (Map S)) : Map S → Prop
| one : Generated F id
| gen {f} : f ∈ F → Generated F f
| comp {f g} : Generated F f → Generated F g → Generated F (g ∘ f)

theorem generated_mono {F G : Set (Map S)} (h : F ⊆ G) {f : Map S} (hf : Generated F f) :
    Generated G f := by
  induction hf with
  | one => exact .one
  | gen hf => exact .gen (h hf)
  | comp _ _ ihf ihg => exact .comp ihf ihg

theorem generated_preserves {F : Set (Map S)} {H : Graph S}
    (h : ∀ f ∈ F,Preserves H f) {g : Map S} (hg : Generated F g) : Preserves H g := by
  induction hg with
  | one => exact fun _ _ h => h
  | gen hf => exact h _ hf
  | comp _ _ ihf ihg => exact fun _ _ hx => ihg _ _ (ihf _ _ hx)

def kernelGraph (F : Set (Map S)) : Graph S :=
    fun x y => ∀ f,Generated F f → f x≠f y

theorem kernel_simple (F : Set (Map S)) : Simple (kernelGraph F) := by
  constructor
  · intro x y h f hf
    exact (h f hf).symm
  · intro x h
    exact h id Generated.one rfl

theorem kernel_preserved {F : Set (Map S)} {f : Map S} (hf : Generated F f) :
    Preserves (kernelGraph F) f := by
  intro x y h g hg
  exact h (g ∘ f) (Generated.comp hf hg)

theorem graph_le_kernel {F : Set (Map S)} {H : Graph S}
    (hH : Simple H) (h : ∀ f ∈ F,Preserves H f) : ∀ x y,H x y→kernelGraph F x y := by
  intro x y hxy g hg he
  have hh := generated_preserves h hg x y hxy
  rw [he] at hh
  exact hH.2 _ hh

theorem kernel_antitone {F G : Set (Map S)} (h : F⊆G) :
    ∀ x y,kernelGraph G x y→kernelGraph F x y := by
  intro x y hh f hf
  exact hh f (generated_mono h hf)

def image (f : Map S) : Finset S := Finset.univ.image f
def rank (f : Map S) : ℕ := (image f).card
def minRankPred (F : Set (Map S)) (r : ℕ) : Prop :=
  (∃ f,Generated F f ∧ rank f=r) ∧ ∀ g,Generated F g→ r ≤ rank g

theorem minRank_exists (F : Set (Map S)) : ∃ r,minRankPred F r := by
  have he : ∃ r,∃ f,Generated F f ∧ rank f=r := ⟨rank id,id,Generated.one,rfl⟩
  classical
  refine ⟨Nat.find he,Nat.find_spec he,fun g hg => ?_⟩
  exact Nat.find_min' he ⟨g,hg,rfl⟩

theorem minRank_unique {F : Set (Map S)} {r t : ℕ}
    (hr : minRankPred F r) (ht : minRankPred F t) : r=t := by
  obtain ⟨f,hf,he⟩ := hr.1
  obtain ⟨g,hg,hg'⟩ := ht.1
  exact le_antisymm (hg' ▸ hr.2 g hg) (he ▸ ht.2 f hf)

def minRank (F : Set (Map S)) : ℕ := Classical.choose (minRank_exists F)
theorem minRank_spec (F : Set (Map S)) : minRankPred F (minRank F) :=
    Classical.choose_spec (minRank_exists F)

theorem image_comp (f g : Map S) : image (g ∘ f)=(image f).image g := by
  unfold image
  rw [Finset.image_image]

theorem image_le_rank (f g : Map S) : rank (g ∘ f)≤rank f := by
  unfold rank
  rw [image_comp]
  exact Finset.card_image_le

def Clique (H : Graph S) (T : Finset S) : Prop := ∀ x ∈ T,∀ y ∈ T, x≠y→H x y

theorem minRank_image_clique {F : Set (Map S)} {f : Map S}
    (hf : Generated F f) (hm : rank f=minRank F) :
    Clique (kernelGraph F) (image f) := by
  intro x hx y hy hne g hg he
  have hni : ¬Set.InjOn g (image f : Set S) := fun hh => hne (hh hx hy he)
  have hlt : ((image f).image g).card < (image f).card := by
    apply lt_of_le_of_ne Finset.card_image_le
    exact fun h => hni (Finset.card_image_iff.mp h)
  have hmin := (minRank_spec F).2 (g ∘ f) (Generated.comp hf hg)
  unfold rank at hmin hm
  rw [image_comp,← hm] at hmin
  omega

theorem clique_le_rank {F : Set (Map S)} {f : Map S} (hf : Generated F f)
    {T : Finset S} (hT : Clique (kernelGraph F) T) : T.card≤rank f := by
  have hi : Set.InjOn f (T : Set S) := by
    intro x hx y hy he
    by_contra hne
    exact hT x hx y hy hne f hf he
  have hsub : T.image f⊆image f := Finset.image_subset_image (Finset.subset_univ T)
  rw [← Finset.card_image_iff.mpr hi]
  exact Finset.card_le_card hsub

theorem minRank_clique (F : Set (Map S)) :
    (∃ T : Finset S,Clique (kernelGraph F) T ∧ T.card=minRank F) ∧
    ∀ T : Finset S,Clique (kernelGraph F) T→T.card≤minRank F := by
  obtain ⟨f,hf,hm⟩ := (minRank_spec F).1
  exact ⟨⟨image f,minRank_image_clique hf hm,hm⟩,
    fun T hT => hm ▸ clique_le_rank hf hT⟩

theorem minRank_mono {F G : Set (Map S)} (h : F⊆G) : minRank G ≤ minRank F := by
  obtain ⟨f,hf,hm⟩ := (minRank_spec F).1
  rw [← hm]
  exact (minRank_spec G).2 f (generated_mono h hf)

theorem same_kernel_same_rank {F G : Set (Map S)}
    (h : kernelGraph F=kernelGraph G) : minRank F=minRank G := by
  obtain ⟨T,hT,hcard⟩ := (minRank_clique F).1
  obtain ⟨U,hU,hcard'⟩ := (minRank_clique G).1
  rw [h] at hT
  rw [← h] at hU
  exact le_antisymm (hcard ▸ (minRank_clique G).2 T hT) (hcard' ▸ (minRank_clique F).2 U hU)

abbrev Law (S : Type*) := Map S → ℝ
abbrev Matrix (S : Type*) := S → S → ℝ

def support (μ : Law S) : Set (Map S) := {f | 0 < μ f}

def Consistent (P : Matrix S) (μ : Law S) : Prop :=
  (∀ f,0≤μ f) ∧ (∑ f,μ f)=1 ∧
    ∀ i j, (∑ f,if f i=j then μ f else 0)=P i j

def Respects (H : Graph S) (μ : Law S) : Prop :=
  ∀ f∈support μ,Preserves H f

def Feasible (P : Matrix S) (H : Graph S) : Prop :=
  Simple H ∧ ∃ μ,Consistent P μ ∧ Respects H μ

def available (P : Matrix S) (H : Graph S) : Set (Map S) :=
  {f | ∃ μ,Consistent P μ ∧ Respects H μ ∧ f∈support μ}

theorem available_preserves {P : Matrix S} {H : Graph S} {f : Map S}
    (hf : f∈available P H) : Preserves H f := by
  obtain ⟨μ,hμ,hr,hf⟩ := hf
  exact hr f hf

theorem support_subset_available {P : Matrix S} {H : Graph S} {μ : Law S}
    (hμ : Consistent P μ) (hr : Respects H μ) : support μ⊆available P H :=
  fun _ hf => ⟨μ,hμ,hr,hf⟩

theorem support_nonempty {P : Matrix S} {μ : Law S}
    (hμ : Consistent P μ) : (support μ).Nonempty := by
  classical
  by_contra! h
  have hz : ∀ f,μ f=0 := by
    intro f
    apply le_antisymm _ (hμ.1 f)
    by_contra! hp
    have hh : f∈support μ := hp
    rw [h] at hh
    exact hh
  have hh := hμ.2.1
  simp [hz] at hh

def availableFin (P : Matrix S) (H : Graph S) : Finset (Map S) :=
  by classical exact Finset.univ.filter (fun f => f∈available P H)

theorem mem_availableFin {P : Matrix S} {H : Graph S} {f : Map S} :
    f∈availableFin P H ↔ f∈available P H := by classical simp [availableFin]

theorem available_nonempty {P : Matrix S} {H : Graph S} (h : Feasible P H) :
    (availableFin P H).Nonempty := by
  obtain ⟨μ,hμ,hr⟩ := h.2
  obtain ⟨f,hf⟩ := support_nonempty hμ
  exact ⟨f,mem_availableFin.mpr ⟨μ,hμ,hr,hf⟩⟩

/-- The LP maximum-positive support of all feasible distributions is itself
realizable by averaging one witness law for each available map. -/
theorem maximal_support {P : Matrix S} {H : Graph S} (h : Feasible P H) :
    ∃ μ,Consistent P μ ∧ Respects H μ ∧ support μ=available P H := by
  classical
  let T := availableFin P H
  have hn : 0<T.card := Finset.card_pos.mpr (available_nonempty h)
  have hw : ∀ f∈T,∃ μ,Consistent P μ ∧ Respects H μ ∧ f∈support μ :=
    fun f hf => mem_availableFin.mp hf
  let witness : T → Law S := fun f => Classical.choose (hw f.val f.property)
  have hs : ∀ f : T,Consistent P (witness f) ∧ Respects H (witness f) ∧ f.val∈support (witness f) :=
    fun f => Classical.choose_spec (hw f.val f.property)
  have hc : (0:ℝ)<Fintype.card T := by simpa using (show (0:ℝ)<T.card by exact_mod_cast hn)
  let μ : Law S := fun g => (∑ f : T,witness f g)/(Fintype.card T:ℝ)
  have hμ0 : ∀ g,0≤μ g := fun g => div_nonneg (Finset.sum_nonneg (fun f _ => (hs f).1.1 g)) hc.le
  have hm : Consistent P μ := by
    refine ⟨hμ0,?_,?_⟩
    · unfold μ
      simp only [div_eq_mul_inv,← Finset.sum_mul]
      rw [Finset.sum_comm]
      simp_rw [(fun f : T => (hs f).1.2.1)]
      simp
      field_simp [show (T.card:ℝ) ≠ 0 by positivity]
    · intro i j
      unfold μ
      have he : (∑ f : Map S,if f i=j then (∑ a : T,witness a f)/(Fintype.card T:ℝ) else 0)=
          (∑ f : Map S,∑ a : T,if f i=j then witness a f else 0)/(Fintype.card T:ℝ) := by
        simp only [div_eq_mul_inv, Finset.sum_mul]
        apply Finset.sum_congr rfl
        intro f _
        by_cases hf : f i=j <;> simp [hf]
      rw [he,Finset.sum_comm]
      simp_rw [(fun f : T => (hs f).1.2.2 i j)]
      simp
      field_simp [show (T.card:ℝ) ≠ 0 by positivity]
  have hsubset : support μ⊆available P H := by
    intro g hg
    by_contra! hng
    have he : ∀ f : T,witness f g=0 := by
      intro f
      apply le_antisymm _ ((hs f).1.1 g)
      by_contra! hp
      exact hng ⟨witness f,(hs f).1,(hs f).2.1,hp⟩
    change 0<μ g at hg
    simp [μ,he] at hg
  have hsup : available P H⊆support μ := by
    intro g hg
    let f : T := ⟨g,mem_availableFin.mpr hg⟩
    have hp : 0<witness f g := (hs f).2.2
    have hh : witness f g≤∑ f' : T,witness f' g :=
      Finset.single_le_sum (fun f' _ => (hs f').1.1 g) (Finset.mem_univ f)
    exact div_pos (hp.trans_le hh) hc
  exact ⟨μ,hm,fun f hf => available_preserves (hsubset hf),Set.Subset.antisymm hsubset hsup⟩

def closure (P : Matrix S) (H : Graph S) : Graph S := kernelGraph (available P H)

theorem closure_extensive {P : Matrix S} {H : Graph S} (h : Feasible P H) :
    ∀ x y,H x y→closure P H x y := graph_le_kernel h.1 (fun _ hf => available_preserves hf)

theorem closure_feasible {P : Matrix S} {H : Graph S} (h : Feasible P H) :
    Feasible P (closure P H) := by
  obtain ⟨μ,hμ,hr,he⟩ := maximal_support h
  refine ⟨kernel_simple _,μ,hμ,?_⟩
  intro f hf
  rw [he] at hf
  exact kernel_preserved (Generated.gen hf)

theorem closure_idempotent {P : Matrix S} {H : Graph S} (h : Feasible P H) :
    closure P (closure P H)=closure P H := by
  obtain ⟨μ,hμ,hr,he⟩ := maximal_support h
  have hresp : Respects (closure P H) μ := by
    intro f hf
    rw [he] at hf
    exact kernel_preserved (Generated.gen hf)
  have hs : available P H⊆available P (closure P H) := by
    rw [← he]
    exact support_subset_available hμ hresp
  funext x y
  exact propext ⟨kernel_antitone hs x y,closure_extensive (closure_feasible h) x y⟩

theorem support_kernel_fixed {P : Matrix S} {μ : Law S} (hμ : Consistent P μ) :
    Feasible P (kernelGraph (support μ)) ∧
      closure P (kernelGraph (support μ))=kernelGraph (support μ) := by
  have hr : Respects (kernelGraph (support μ)) μ := fun _ hf => kernel_preserved (Generated.gen hf)
  have hf : Feasible P (kernelGraph (support μ)) := ⟨kernel_simple _,μ,hμ,hr⟩
  refine ⟨hf,?_⟩
  funext x y
  exact propext ⟨kernel_antitone (support_subset_available hμ hr) x y,closure_extensive hf x y⟩

def attainableRank (P : Matrix S) (r : ℕ) : Prop :=
  ∃ μ,Consistent P μ ∧ minRank (support μ)=r

/-- Full exact finite rank spectrum equals the ranks of maximal feasible
LP supports, and the clique sizes of feasible fixed graphs. -/
theorem rank_spectrum (P : Matrix S) (r : ℕ) :
    attainableRank P r ↔ ∃ H,Feasible P H ∧ minRank (available P H)=r := by
  constructor
  · rintro ⟨μ,hμ,hm⟩
    obtain ⟨hf,he⟩ := support_kernel_fixed hμ
    refine ⟨kernelGraph (support μ),hf,?_⟩
    exact (same_kernel_same_rank he).trans hm
  · rintro ⟨H,hH,hm⟩
    obtain ⟨μ,hμ,hr,he⟩ := maximal_support hH
    exact ⟨μ,hμ,he ▸ hm⟩

theorem fixed_graph_clique_spectrum (P : Matrix S) (r : ℕ) :
    attainableRank P r ↔ ∃ H,Feasible P H ∧ closure P H=H ∧
      (∃ T : Finset S,Clique H T ∧ T.card=r) ∧
      ∀ T : Finset S,Clique H T→T.card≤r := by
  constructor
  · rintro ⟨μ,hμ,hm⟩
    obtain ⟨hf,he⟩ := support_kernel_fixed hμ
    refine ⟨kernelGraph (support μ),hf,he,?_⟩
    simpa [hm] using minRank_clique (support μ)
  · rintro ⟨H,hf,he,⟨T,hT,ht⟩,hall⟩
    apply (rank_spectrum P r).mpr
    refine ⟨H,hf,?_⟩
    obtain ⟨U,hU,hu⟩ := (minRank_clique (available P H)).1
    have hH : kernelGraph (available P H)=H := he
    rw [hH] at hU
    have hle := hall U hU
    rw [← hH] at hT
    have hge := (minRank_clique (available P H)).2 T hT
    omega

def Colorable (H : Graph S) (k : ℕ) : Prop :=
  ∃ c : S → Fin k,∀ x y,H x y→c x≠c y

theorem minRank_colorable (F : Set (Map S)) : Colorable (kernelGraph F) (minRank F) := by
  classical
  obtain ⟨f,hf,hm⟩ := (minRank_spec F).1
  have hc : Fintype.card (image f) = minRank F := by simpa [rank] using hm
  let e : (image f) ≃ Fin (minRank F) := Fintype.equivFinOfCardEq hc
  let c : S → Fin (minRank F) := fun x => e ⟨f x,Finset.mem_image.mpr ⟨x,Finset.mem_univ _,rfl⟩⟩
  refine ⟨c,fun x y h he => ?_⟩
  have hh := e.injective he
  exact h f hf (congrArg Subtype.val hh)

theorem clique_le_colors {H : Graph S} {T : Finset S} (hT : Clique H T)
    {k : ℕ} (hc : Colorable H k) : T.card≤k := by
  obtain ⟨c,hc⟩ := hc
  have hi : Set.InjOn c (T : Set S) := by
    intro x hx y hy he
    by_contra hne
    exact hc x y (hT x hx y hy hne) he
  have hcard := Finset.card_le_univ (T.image c)
  rw [Finset.card_image_iff.mpr hi] at *
  simpa using hcard

theorem minRank_color_chromatic (F : Set (Map S)) (k : ℕ) :
    Colorable (kernelGraph F) k → minRank F≤k := by
  intro hc
  obtain ⟨T,hT,he⟩ := (minRank_clique F).1
  rw [← he]
  exact clique_le_colors hT hc

def applyWord (w : List (Map S)) : Map S := w.foldr (fun f g => g ∘ f) id

theorem word_append (a b : List (Map S)) : applyWord (a++b)=applyWord b ∘ applyWord a := by
  induction a with
  | nil => rfl
  | cons f a ih =>
    simp only [List.cons_append,applyWord,List.foldr_cons] at *
    rw [ih]
    rfl

theorem word_generated (F : Set (Map S)) (w : List (Map S)) (hw : ∀ f∈w,f∈F) :
    Generated F (applyWord w) := by
  induction w with
  | nil => exact Generated.one
  | cons f w ih =>
    change Generated F (applyWord w ∘ f)
    exact Generated.comp (Generated.gen (hw f (List.mem_cons_self ..)))
      (ih (fun g hg => hw g (List.mem_cons_of_mem f hg)))

theorem generated_word {F : Set (Map S)} {f : Map S} (hf : Generated F f) :
    ∃ w : List (Map S),(∀ g∈w,g∈F) ∧ applyWord w=f := by
  induction hf with
  | one => exact ⟨[],by simp,rfl⟩
  | gen hf => exact ⟨[_],by simpa using hf,rfl⟩
  | comp _ _ ihf ihg =>
    obtain ⟨a,ha,he⟩ := ihf
    obtain ⟨b,hb,he'⟩ := ihg
    exact ⟨a++b,fun q hq => (List.mem_append.mp hq).elim (ha q) (hb q),by rw [word_append,he,he']⟩


theorem mergeable_pair_compression {F : Set (Map S)} {f : Map S}
    (hf : Generated F f) (h : minRank F < rank f) :
    ∃ x∈image f,∃ y∈image f,x≠y ∧
      ∃ w : List (Map S),(∀ g∈w,g∈F) ∧ applyWord w x=applyWord w y ∧
        rank (applyWord w ∘ f)<rank f := by
  have hn : ¬Clique (kernelGraph F) (image f) := by
    intro hc
    exact (not_le_of_gt h) ((minRank_clique F).2 (image f) hc)
  classical
  unfold Clique at hn
  push Not at hn
  obtain ⟨x,hx,y,hy,hne,hn⟩ := hn
  unfold kernelGraph at hn
  push Not at hn
  obtain ⟨g,hg,he⟩ := hn
  obtain ⟨w,hw,hew⟩ := generated_word hg
  refine ⟨x,hx,y,hy,hne,w,hw,hew ▸ he,?_⟩
  have hni : ¬Set.InjOn g (image f : Set S) := fun hh => hne (hh hx hy he)
  rw [hew,rank,image_comp]
  exact lt_of_le_of_ne Finset.card_image_le (fun h => hni (Finset.card_image_iff.mp h))

def pairReach (F : Set (Map S)) (x y : S) (t : ℕ) : Finset (S×S) := by classical
  exact Finset.univ.filter (fun q => ∃ w : List (Map S),
    (∀ f∈w,f∈F) ∧ w.length≤t ∧ (applyWord w x,applyWord w y)=q)

theorem mem_pairReach {F : Set (Map S)} {x y : S} {t : ℕ} {q : S×S} :
    q∈pairReach F x y t ↔ ∃ w : List (Map S),
      (∀ f∈w,f∈F) ∧ w.length≤t ∧ (applyWord w x,applyWord w y)=q := by classical
  simp [pairReach]

theorem pairReach_mono (F : Set (Map S)) (x y : S) {a b : ℕ} (hab : a≤b) :
    pairReach F x y a⊆pairReach F x y b := by
  intro q hq
  obtain ⟨w,hw,ha,he⟩ := mem_pairReach.mp hq
  exact mem_pairReach.mpr ⟨w,hw,ha.trans hab,he⟩

theorem pairReach_step {F : Set (Map S)} {x y : S} {t : ℕ} {q : S×S}
    (hq : q∈pairReach F x y t) {f : Map S} (hf : f∈F) :
    (f q.1,f q.2)∈pairReach F x y (t+1) := by
  obtain ⟨w,hw,hl,he⟩ := mem_pairReach.mp hq
  refine mem_pairReach.mpr ⟨w++[f],fun g hg => ?_,by simpa using Nat.succ_le_succ hl,?_⟩
  · rcases List.mem_append.mp hg with h|h
    · exact hw g h
    · simp at h
      simpa [h] using hf
  · rw [word_append]
    change (f (applyWord w x), f (applyWord w y))=_
    rw [← he]

theorem pairReach_stable_all {F : Set (Map S)} {x y : S} {t : ℕ}
    (he : pairReach F x y t=pairReach F x y (t+1))
    (w : List (Map S)) (hw : ∀ f∈w,f∈F) :
    (applyWord w x,applyWord w y)∈pairReach F x y t := by
  induction w using List.reverseRecOn with
  | nil => exact mem_pairReach.mpr ⟨[],by simp,by simp,rfl⟩
  | append_singleton w f ih =>
    have hh := ih (fun g hg => hw g (List.mem_append_left _ hg))
    have hf := hw f (List.mem_append_right _ (List.mem_cons_self ..))
    have hstep := pairReach_step hh hf
    rw [← he] at hstep
    rw [word_append]
    exact hstep

theorem pairReach_card_growth (F : Set (Map S)) (x y : S) :
    ∃ t ≤ Fintype.card (S×S),pairReach F x y t=pairReach F x y (t+1) := by
  classical
  by_contra! hn
  have hg : ∀ t≤Fintype.card (S×S), (pairReach F x y t).card≥t+1 := by
    intro t ht
    induction t with
    | zero =>
      apply Finset.card_pos.mpr
      exact ⟨(x,y),mem_pairReach.mpr ⟨[],by simp,by simp,rfl⟩⟩
    | succ t ih =>
      have h1 := ih (by omega)
      have hsub := pairReach_mono F x y (Nat.le_succ t)
      have hlt := Finset.card_lt_card (Finset.ssubset_iff_subset_ne.mpr ⟨hsub,hn t (by omega)⟩)
      simp only [Nat.succ_eq_add_one] at hlt ⊢
      omega
  have hh := hg (Fintype.card (S×S)) le_rfl
  have hmax := Finset.card_le_univ (pairReach F x y (Fintype.card (S×S)))
  omega

theorem pair_word_shortening (F : Set (Map S)) (x y : S) (w : List (Map S)) (hw : ∀ f∈w,f∈F) :
    ∃ v : List (Map S),(∀ f∈v,f∈F) ∧ v.length≤Fintype.card (S×S) ∧
      applyWord v x=applyWord w x ∧ applyWord v y=applyWord w y := by
  obtain ⟨t,ht,he⟩ := pairReach_card_growth F x y
  obtain ⟨v,hv,hl,hpair⟩ := mem_pairReach.mp (pairReach_stable_all he w hw)
  exact ⟨v,hv,hl.trans ht,congrArg Prod.fst hpair,congrArg Prod.snd hpair⟩

theorem short_pair_compression {F : Set (Map S)} {f : Map S}
    (hf : Generated F f) (h : minRank F < rank f) :
    ∃ w : List (Map S),(∀ g∈w,g∈F) ∧ w.length≤Fintype.card (S×S) ∧
      rank (applyWord w ∘ f)<rank f := by
  obtain ⟨x,hx,y,hy,hne,w,hw,he,_⟩ := mergeable_pair_compression hf h
  obtain ⟨v,hv,hl,hx',hy'⟩ := pair_word_shortening F x y w hw
  have hni : ¬Set.InjOn (applyWord v) (image f : Set S) := fun hh => hne (hh hx hy (hx'.trans (he.trans hy'.symm)))
  refine ⟨v,hv,hl,?_⟩
  rw [rank,image_comp]
  exact lt_of_le_of_ne Finset.card_image_le (fun h => hni (Finset.card_image_iff.mp h))

/-- Polynomial generator-word witness, using ordered pair states (a factor
two looser than the source's unordered pair count). -/
theorem minRank_short_word (F : Set (Map S)) :
    ∃ w : List (Map S),(∀ g∈w,g∈F) ∧ rank (applyWord w)=minRank F ∧
      w.length≤(Fintype.card S-minRank F)*Fintype.card (S×S) := by
  have hgen : ∀ r,∀ f : Map S,Generated F f → rank f=r →
      ∃ w : List (Map S),(∀ g∈w,g∈F) ∧ rank (applyWord w ∘ f)=minRank F ∧
        w.length≤(r-minRank F)*Fintype.card (S×S) := by
    intro r
    induction r using Nat.strong_induction_on with
    | h r ih =>
      intro f hf hfr
      by_cases he : rank f=minRank F
      · exact ⟨[],by simp,by simpa [applyWord],by simp⟩
      · have hlt : minRank F<rank f := lt_of_le_of_ne ((minRank_spec F).2 f hf) (Ne.symm he)
        obtain ⟨w,hw,hl,hsmall⟩ := short_pair_compression hf hlt
        let g := applyWord w ∘ f
        have hg : Generated F g := Generated.comp hf (word_generated F w hw)
        have hgr : rank g<r := by unfold g; omega
        obtain ⟨v,hv,hvr,hvl⟩ := ih (rank g) hgr g hg rfl
        have hmin := (minRank_spec F).2 g hg
        have hbudget : (rank g-minRank F)+1≤r-minRank F := by omega
        have hm := Nat.mul_le_mul_right (Fintype.card (S×S)) hbudget
        rw [Nat.add_mul,one_mul] at hm
        refine ⟨w++v,fun a ha => (List.mem_append.mp ha).elim (hw a) (hv a),?_,?_⟩
        · rw [word_append,Function.comp_assoc]
          exact hvr
        · simp only [List.length_append]
          omega
  have hr : rank (id : Map S)=Fintype.card S := by simp [rank,image]
  obtain ⟨w,hw,hm,hl⟩ := hgen _ id Generated.one hr
  exact ⟨w,hw,hm,hl⟩

end
end GHCoalescence


#print axioms GHCoalescence.generated_mono
#print axioms GHCoalescence.generated_preserves
#print axioms GHCoalescence.kernel_simple
#print axioms GHCoalescence.kernel_preserved
#print axioms GHCoalescence.graph_le_kernel
#print axioms GHCoalescence.kernel_antitone
#print axioms GHCoalescence.minRank_exists
#print axioms GHCoalescence.minRank_unique
#print axioms GHCoalescence.minRank_spec
#print axioms GHCoalescence.image_comp
#print axioms GHCoalescence.image_le_rank
#print axioms GHCoalescence.minRank_image_clique
#print axioms GHCoalescence.clique_le_rank
#print axioms GHCoalescence.minRank_clique
#print axioms GHCoalescence.minRank_mono
#print axioms GHCoalescence.same_kernel_same_rank
#print axioms GHCoalescence.available_preserves
#print axioms GHCoalescence.support_subset_available
#print axioms GHCoalescence.support_nonempty
#print axioms GHCoalescence.mem_availableFin
#print axioms GHCoalescence.available_nonempty
#print axioms GHCoalescence.maximal_support
#print axioms GHCoalescence.closure_extensive
#print axioms GHCoalescence.closure_feasible
#print axioms GHCoalescence.closure_idempotent
#print axioms GHCoalescence.support_kernel_fixed
#print axioms GHCoalescence.rank_spectrum
#print axioms GHCoalescence.fixed_graph_clique_spectrum
#print axioms GHCoalescence.minRank_colorable
#print axioms GHCoalescence.clique_le_colors
#print axioms GHCoalescence.minRank_color_chromatic
#print axioms GHCoalescence.word_append
#print axioms GHCoalescence.word_generated
#print axioms GHCoalescence.generated_word
#print axioms GHCoalescence.mergeable_pair_compression
#print axioms GHCoalescence.mem_pairReach
#print axioms GHCoalescence.pairReach_mono
#print axioms GHCoalescence.pairReach_step
#print axioms GHCoalescence.pairReach_stable_all
#print axioms GHCoalescence.pairReach_card_growth
#print axioms GHCoalescence.pair_word_shortening
#print axioms GHCoalescence.short_pair_compression
#print axioms GHCoalescence.minRank_short_word
