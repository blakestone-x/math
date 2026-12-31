import Mathlib.Data.Finset.Card
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Data.Real.Basic
import Mathlib.LinearAlgebra.Dual.Lemmas
import Mathlib.LinearAlgebra.Pi
import Mathlib.Tactic
namespace Equistable
open Finset
open scoped BigOperators

abbrev HVertex := Fin 20
abbrev HEdge := Fin 44
def ends (e : HEdge) : HVertex × HVertex :=
  let n := e.val
  if n = 0 then (0,1)
  else if n < 13 then (Fin.ofNat 20 (2+(n-1)/4), Fin.ofNat 20 (5+(n-1)%4))
  else if n < 17 then (Fin.ofNat 20 ((n-13)/2), Fin.ofNat 20 (5+n-13))
  else if n < 28 then (Fin.ofNat 20 (9+n-17), Fin.ofNat 20 (9+(n-17+1)%11))
  else if n < 39 then (Fin.ofNat 20 (9+n-28), Fin.ofNat 20 (9+(n-28+3)%11))
  else (Fin.ofNat 20 (n-39), Fin.ofNat 20 (9+n-39))

def endpointSet (e : HEdge) : Finset HVertex := { (ends e).1, (ends e).2 }
def star (v : HVertex) : Finset HEdge := univ.filter (fun e => v ∈ endpointSet e)
def numerator (e : HEdge) : ℕ :=
  let n := e.val
  if n = 0 then 190 else if n < 13 then 99 else if n < 17 then 103
  else if n < 28 then if n = 22 ∨ n = 24 ∨ n = 26 then 102 else 98
  else if n < 39 then 100 else 4

noncomputable def weight (e : HEdge) : ℝ := (numerator e : ℝ)/400

theorem endpoints_distinct : ∀ e : HEdge, (ends e).1 ≠ (ends e).2 := by decide
theorem endpoint_injective : Function.Injective endpointSet := by decide
theorem star_two : ∀ v : HVertex, 2 ≤ (star v).card := by decide
theorem numerator_pos : ∀ e : HEdge, 0 < numerator e := by decide
theorem numerator_star : ∀ v : HVertex, ∑ e ∈ star v, numerator e = 400 := by decide

theorem weight_pos (e : HEdge) : 0 < weight e := by
  unfold weight
  exact div_pos (by exact_mod_cast numerator_pos e) (by norm_num)

theorem weight_star (v : HVertex) : ∑ e ∈ star v, weight e = 1 := by
  simp only [weight, ← sum_div]
  exact (div_eq_iff (by norm_num)).2 (by norm_num [← Nat.cast_sum,numerator_star])

def HAdj (u v : HVertex) : Prop :=
  let x := min u.val v.val
  let y := max u.val v.val
  (x=0 ∧ y=1) ∨
  (x<5 ∧ 5≤y ∧ y<9 ∧ (2≤x ∨ (x=0 ∧ y<7) ∨ (x=1 ∧ 7≤y))) ∨
  (9≤x ∧ (y-x=1 ∨ y-x=3 ∨ y-x=8 ∨ y-x=10)) ∨
  (x<5 ∧ y=x+9)

instance (u v : HVertex) : Decidable (HAdj u v) := by unfold HAdj; infer_instance

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem HAdj_iff (u v : HVertex) :
    HAdj u v ↔ u ≠ v ∧ ∃ e : HEdge, u ∈ endpointSet e ∧ v ∈ endpointSet e := by
  fin_cases u <;> revert v <;> decide

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem triangle_free : ∀ u v w : HVertex, HAdj u v → HAdj v w → ¬ HAdj w u := by decide

section Graph
variable {V : Type*} [DecidableEq V]
def Stable (adj : V → V → Prop) (T : Finset V) : Prop :=
  ∀ x ∈ T, ∀ y ∈ T, x ≠ y → ¬ adj x y
def MaxStable (adj : V → V → Prop) (T : Finset V) : Prop :=
  Stable adj T ∧ ∀ U : Finset V, Stable adj U → T ⊆ U → U = T

def Gadj (e f : HEdge) : Prop := Disjoint (endpointSet e) (endpointSet f)

theorem Gadj_loopless (e : HEdge) : ¬ Gadj e e := by
  intro h
  exact (disjoint_left.mp h) (by simp [endpointSet] : (ends e).1 ∈ endpointSet e)
    (by simp [endpointSet])

theorem Gadj_symm (e f : HEdge) : Gadj e f ↔ Gadj f e := disjoint_comm

theorem star_stable (v : HVertex) : Stable Gadj (star v) := by
  intro e he f hf _ hn
  exact disjoint_left.mp hn (mem_filter.mp he).2 (mem_filter.mp hf).2

theorem endpointSet_card (e : HEdge) : (endpointSet e).card = 2 := by
  simp [endpointSet, endpoints_distinct e]

theorem endpoints_of_two (e : HEdge) (v w : HVertex)
    (hv : v ∈ endpointSet e) (hw : w ∈ endpointSet e) (hne : v ≠ w) :
    endpointSet e = {v,w} := by
  apply eq_of_subset_of_card_le
  · intro x hx
    have hs : {v,w} ⊆ endpointSet e := insert_subset hv (singleton_subset_iff.mpr hw)
    by_contra hnot
    have hi : insert x {v,w} ⊆ endpointSet e := insert_subset hx hs
    have hc := card_le_card hi
    rw [card_insert_of_notMem hnot, card_pair hne, endpointSet_card] at hc
    omega
  · simp [endpointSet_card,hne]

theorem star_contains_pair (e f : HEdge) (hne : e ≠ f) (h : ¬ Gadj e f) :
    ∃ v a b : HVertex, v ≠ a ∧ v ≠ b ∧ a ≠ b ∧
      endpointSet e = {v,a} ∧ endpointSet f = {v,b} := by
  obtain ⟨v,hve,hvf⟩ := not_disjoint_iff.mp h
  have he : ∃ a ∈ endpointSet e, v ≠ a := by
    by_contra! hn
    have hh : endpointSet e ⊆ {v} := by
      intro a ha
      simpa [eq_comm] using hn a ha
    have hc := card_le_card hh
    simp [endpointSet_card] at hc
  have hf : ∃ b ∈ endpointSet f, v ≠ b := by
    by_contra! hn
    have hh : endpointSet f ⊆ {v} := by
      intro b hb
      simpa [eq_comm] using hn b hb
    have hc := card_le_card hh
    simp [endpointSet_card] at hc
  obtain ⟨a,ha,hva⟩ := he
  obtain ⟨b,hb,hvb⟩ := hf
  have heq := endpoints_of_two e v a hve ha hva
  have hfq := endpoints_of_two f v b hvf hb hvb
  refine ⟨v,a,b,hva,hvb,?_,heq,hfq⟩
  rintro rfl
  exact hne (endpoint_injective (heq.trans hfq.symm))

theorem stable_in_star (T : Finset HEdge) (hT : Stable Gadj T) :
    ∃ v, T ⊆ star v := by
  by_cases hempty : T.Nonempty
  · obtain ⟨e,he⟩ := hempty
    by_cases hf : ∃ f ∈ T, e ≠ f
    · obtain ⟨f,hf,hnef⟩ := hf
      obtain ⟨v,a,b,hva,hvb,hab,heq,hfq⟩ := star_contains_pair e f hnef (hT e he f hf hnef)
      refine ⟨v, ?_⟩
      intro g hg
      apply mem_filter.mpr
      refine ⟨mem_univ _, ?_⟩
      by_contra hn
      have hge : g ≠ e := by rintro rfl; simp [heq] at hn
      have hgf : g ≠ f := by rintro rfl; simp [hfq] at hn
      obtain ⟨u,hu,hue⟩ := not_disjoint_iff.mp (hT g hg e he hge)
      obtain ⟨w,hw,hwf⟩ := not_disjoint_iff.mp (hT g hg f hf hgf)
      have hua : u = a := by simpa [heq, show u ≠ v from fun h => hn (h ▸ hu)] using hue
      have hwb : w = b := by simpa [hfq, show w ≠ v from fun h => hn (h ▸ hw)] using hwf
      subst u; subst w
      have h1 : HAdj v a := (HAdj_iff v a).mpr ⟨hva,e,by simp [heq],by simp [heq]⟩
      have h2 : HAdj a b := (HAdj_iff a b).mpr ⟨hab,g,hu,hw⟩
      have h3 : HAdj b v := (HAdj_iff b v).mpr ⟨hvb.symm,f,by simp [hfq],by simp [hfq]⟩
      exact triangle_free v a b h1 h2 h3
    · push Not at hf
      refine ⟨(ends e).1, ?_⟩
      intro g hg
      have h : e = g := hf g hg
      subst g
      simp [star,endpointSet]
  · exact ⟨0, by simp [not_nonempty_iff_eq_empty.mp hempty]⟩

theorem stars_not_contained : ∀ v w : HVertex, star v ⊆ star w → v = w := by decide

theorem maxStable_iff (T : Finset HEdge) : MaxStable Gadj T ↔ ∃ v, T = star v := by
  constructor
  · rintro ⟨hT,hm⟩
    obtain ⟨v,hv⟩ := stable_in_star T hT
    exact ⟨v,(hm _ (star_stable v) hv).symm⟩
  · rintro ⟨v,rfl⟩
    refine ⟨star_stable v, ?_⟩
    intro U hu hv
    obtain ⟨w,hw⟩ := stable_in_star U hu
    have h := stars_not_contained v w (hv.trans hw)
    subst w
    exact le_antisymm hw hv

end Graph

def Normal {V : Type*} [DecidableEq V] (adj : V → V → Prop) (w : V → ℝ) : Prop :=
  ∀ T, MaxStable adj T → ∑ v ∈ T, w v = 1

def EquistableGraph {V : Type*} [DecidableEq V] (adj : V → V → Prop) : Prop :=
  ∃ w : V → ℝ, (∀ v, 0 ≤ w v) ∧ ∀ T, (∑ v ∈ T, w v = 1) ↔ MaxStable adj T

def StrongEquistable {V : Type*} [DecidableEq V] (adj : V → V → Prop) : Prop :=
  ∀ T : Finset V, T.Nonempty → ¬ MaxStable adj T → ∀ gamma : ℝ, gamma ≤ 1 →
    ∃ w : V → ℝ, (∀ v, 0 < w v) ∧ Normal adj w ∧ (∑ v ∈ T, w v) ≠ gamma

theorem normal_iff_stars (w : HEdge → ℝ) :
    Normal Gadj w ↔ ∀ v, ∑ e ∈ star v, w e = 1 := by
  constructor
  · intro h v
    exact h _ (maxStable_iff _ |>.mpr ⟨v,rfl⟩)
  · intro h T hT
    obtain ⟨v,rfl⟩ := (maxStable_iff T).mp hT
    exact h v

theorem explicit_positive_normal : (∀ e, 0 < weight e) ∧ Normal Gadj weight :=
  ⟨weight_pos, normal_iff_stars _ |>.mpr weight_star⟩

abbrev TwinVertex := HEdge ⊕ Unit

def project : TwinVertex → HEdge := Sum.elim id (fun _ => 0)

def G2adj (x y : TwinVertex) : Prop :=
  Gadj (project x) (project y) ∨ (project x = project y ∧ x ≠ y)

theorem G2_loopless (x : TwinVertex) : ¬ G2adj x x := by
  simp [G2adj, Gadj_loopless]

theorem G2_symm (x y : TwinVertex) : G2adj x y ↔ G2adj y x := by
  simp [G2adj,Gadj_symm,eq_comm]

theorem twins_adjacent : G2adj (Sum.inl 0) (Sum.inr ()) := by
  exact Or.inr ⟨rfl,by simp⟩

theorem twin_same_neighbors (e : HEdge) (he : e ≠ 0) :
    G2adj (Sum.inl 0) (Sum.inl e) ↔ G2adj (Sum.inr ()) (Sum.inl e) := by
  simp [G2adj,project,he.symm]

theorem stable_project (T : Finset TwinVertex) (hT : Stable G2adj T) :
    Stable Gadj (T.image project) := by
  intro x hx y hy hxy h
  obtain ⟨a,ha,rfl⟩ := mem_image.mp hx
  obtain ⟨b,hb,rfl⟩ := mem_image.mp hy
  exact hT a ha b hb (fun h => hxy (congrArg project h)) (Or.inl h)

theorem stable_project_inj (T : Finset TwinVertex) (hT : Stable G2adj T) :
    Set.InjOn project (T : Set TwinVertex) := by
  intro a ha b hb he
  by_contra hn
  exact hT a ha b hb hn (Or.inr ⟨he,hn⟩)

theorem stable_of_project (T : Finset TwinVertex) (hT : Stable Gadj (T.image project))
    (hinj : Set.InjOn project (T : Set TwinVertex)) : Stable G2adj T := by
  intro a ha b hb hn h
  rcases h with h | ⟨he,_⟩
  · exact hT _ (mem_image.mpr ⟨a,ha,rfl⟩) _ (mem_image.mpr ⟨b,hb,rfl⟩)
      (fun he => hn (hinj ha hb he)) h
  · exact hn (hinj ha hb he)

theorem max_of_project (T : Finset TwinVertex) (hT : MaxStable Gadj (T.image project))
    (hinj : Set.InjOn project (T : Set TwinVertex)) : MaxStable G2adj T := by
  refine ⟨stable_of_project T hT.1 hinj, ?_⟩
  intro U hU hsub
  have he := hT.2 (U.image project) (stable_project U hU) (image_subset_image hsub)
  apply le_antisymm ?_ hsub
  intro x hx
  have hmem : project x ∈ T.image project := by rw [← he]; exact mem_image.mpr ⟨x,hx,rfl⟩
  obtain ⟨y,hy,heq⟩ := mem_image.mp hmem
  have hxy := stable_project_inj U hU (hsub hy) hx heq
  simpa [hxy] using hy

def liftLeft (T : Finset HEdge) : Finset TwinVertex := T.map ⟨Sum.inl, Sum.inl_injective⟩
def liftRight (T : Finset HEdge) : Finset TwinVertex :=
  if 0 ∈ T then insert (Sum.inr ()) (liftLeft (T.erase 0)) else liftLeft T

theorem liftLeft_project (T : Finset HEdge) : (liftLeft T).image project = T := by
  ext e
  simp [liftLeft,project]

theorem liftLeft_inj (T : Finset HEdge) : Set.InjOn project (liftLeft T : Set TwinVertex) := by
  intro a ha b hb h
  obtain ⟨x,hx,rfl⟩ := mem_map.mp ha
  obtain ⟨y,hy,rfl⟩ := mem_map.mp hb
  simpa [project] using h

theorem liftRight_project (T : Finset HEdge) : (liftRight T).image project = T := by
  by_cases h : 0 ∈ T
  · rw [liftRight,if_pos h,image_insert,liftLeft_project]
    exact insert_erase h
  · simp [liftRight,h,liftLeft_project]

theorem liftRight_inj (T : Finset HEdge) : Set.InjOn project (liftRight T : Set TwinVertex) := by
  by_cases h : 0 ∈ T
  · intro a ha b hb he
    simp only [liftRight,h,if_true,mem_coe,mem_insert] at ha hb
    rcases ha with rfl | ha <;> rcases hb with rfl | hb
    · rfl
    · obtain ⟨x,hx,rfl⟩ := mem_map.mp hb
      have hx0 := (mem_erase.mp hx).1
      exact False.elim (hx0 he.symm)
    · obtain ⟨x,hx,rfl⟩ := mem_map.mp ha
      exact False.elim ((mem_erase.mp hx).1 he)
    · exact liftLeft_inj _ ha hb he
  · simpa [liftRight,h] using liftLeft_inj T

theorem liftLeft_max (T : Finset HEdge) (h : MaxStable Gadj T) :
    MaxStable G2adj (liftLeft T) :=
  max_of_project _ (by simpa [liftLeft_project] using h) (liftLeft_inj T)

theorem liftRight_max (T : Finset HEdge) (h : MaxStable Gadj T) :
    MaxStable G2adj (liftRight T) :=
  max_of_project _ (by simpa [liftRight_project] using h) (liftRight_inj T)

theorem twin_normal (w : TwinVertex → ℝ) (h : Normal G2adj w) :
    w (Sum.inl 0) = w (Sum.inr ()) ∧ Normal Gadj (fun e => w (Sum.inl e)) := by
  have he : 0 ∈ star 0 := by decide
  have hmax := (maxStable_iff (star 0)).mpr ⟨0,rfl⟩
  have h1 := h _ (liftLeft_max _ hmax)
  have h2 := h _ (liftRight_max _ hmax)
  have hh : liftLeft (star 0) = insert (Sum.inl 0) (liftLeft ((star 0).erase 0)) := by
    unfold liftLeft
    ext e
    cases e with
    | inl x => by_cases hx : x = 0 <;> simp [hx,he]
    | inr x => simp
  have hn1 : Sum.inl 0 ∉ liftLeft ((star 0).erase 0) := by simp [liftLeft]
  have hn2 : Sum.inr () ∉ liftLeft ((star 0).erase 0) := by simp [liftLeft]
  rw [hh,sum_insert hn1] at h1
  simp only [liftRight,he,if_true,sum_insert hn2] at h2
  refine ⟨by linarith, ?_⟩
  intro T hT
  simpa [liftLeft] using h _ (liftLeft_max T hT)

theorem sum_star_potential (p : HVertex → ℝ) (w : HEdge → ℝ) :
    (∑ v, p v * (∑ e ∈ star v, w e)) =
      ∑ e, (p (ends e).1 + p (ends e).2) * w e := by
  simp only [star,sum_filter,mul_sum,mul_ite,mul_zero]
  rw [sum_comm]
  apply sum_congr rfl
  intro e he
  rw [← sum_filter, ← sum_mul]
  have hh : univ.filter (fun v => v ∈ endpointSet e) = endpointSet e := by ext v; simp
  rw [hh]
  simp [endpointSet,endpoints_distinct e]

def attachments : Finset HEdge := univ.filter (fun e => 39 ≤ e.val)
def signPot (v : HVertex) : ℤ :=
  if v.val < 5 then 1 else if v.val < 9 then -1 else 0

theorem signPot_sum : ∑ v, signPot v = 1 := by decide
theorem signPot_edge (e : HEdge) :
    signPot (ends e).1 + signPot (ends e).2 =
      (if e = 0 then 2 else if e ∈ attachments then 1 else 0) := by revert e; decide

theorem obstruction_equation (w : HEdge → ℝ) (h : Normal Gadj w) :
    2*w 0 + ∑ e ∈ attachments, w e = 1 := by
  have hh := sum_star_potential (fun v => (signPot v : ℝ)) w
  simp only [(normal_iff_stars w).mp h,mul_one] at hh
  have hsum : ∑ v, (signPot v : ℝ) = 1 := by exact_mod_cast signPot_sum
  rw [hsum] at hh
  have he (e : HEdge) : (signPot (ends e).1 : ℝ) + (signPot (ends e).2 : ℝ) =
      (if e = 0 then 2 else if e ∈ attachments then 1 else 0) := by
    have h := signPot_edge e
    split_ifs at h ⊢ <;> exact_mod_cast h
  simp_rw [he] at hh
  have he0 : (0 : HEdge) ∉ attachments := by decide
  have he' (e : HEdge) : (if e = 0 then 2 else if e ∈ attachments then 1 else 0 : ℝ) =
      (if e = 0 then 2 else 0) + (if e ∈ attachments then 1 else 0) := by
    by_cases h : e = 0
    · subst e; simp [he0]
    · simp [h]
  simp_rw [he',add_mul, sum_add_distrib, ite_mul, zero_mul, one_mul] at hh
  rw [sum_ite_eq',if_pos (mem_univ _), ← sum_filter] at hh
  simpa [attachments] using hh.symm

def forbidden : Finset TwinVertex := insert (Sum.inr ()) (insert (Sum.inl 0) (liftLeft attachments))

theorem forbidden_card : forbidden.card = 7 := by decide
theorem forbidden_not_stable : ¬ Stable G2adj forbidden := by
  intro h
  exact h (Sum.inl 0) (by simp [forbidden]) (Sum.inr ()) (by simp [forbidden]) (by simp)
    twins_adjacent

theorem forbidden_weight (w : TwinVertex → ℝ) (h : Normal G2adj w) :
    ∑ x ∈ forbidden, w x = 1 := by
  obtain ⟨h0,hw⟩ := twin_normal w h
  have he := obstruction_equation _ hw
  have hn : Sum.inl (0 : HEdge) ∉ liftLeft attachments := by decide
  have hn' : Sum.inr () ∉ insert (Sum.inl (0 : HEdge)) (liftLeft attachments) := by decide
  rw [forbidden,sum_insert hn',sum_insert hn,h0.symm]
  simp only [liftLeft,sum_map,Function.Embedding.coeFn_mk] at *
  linarith

theorem substituted_not_equistable : ¬ EquistableGraph G2adj := by
  rintro ⟨w,hw,h⟩
  have hn : Normal G2adj w := fun T hT => (h T).mpr hT
  exact forbidden_not_stable ((h forbidden).mp (forbidden_weight w hn)).1

theorem explicit_sizes : Fintype.card HVertex = 20 ∧ Fintype.card HEdge = 44 ∧
    Fintype.card TwinVertex = 45 := by simp

end Equistable

#print axioms Equistable.endpoints_distinct
#print axioms Equistable.endpoint_injective
#print axioms Equistable.star_two
#print axioms Equistable.numerator_pos
#print axioms Equistable.numerator_star
#print axioms Equistable.weight_pos
#print axioms Equistable.weight_star
#print axioms Equistable.HAdj_iff
#print axioms Equistable.triangle_free
#print axioms Equistable.Gadj_loopless
#print axioms Equistable.Gadj_symm
#print axioms Equistable.star_stable
#print axioms Equistable.endpointSet_card
#print axioms Equistable.endpoints_of_two
#print axioms Equistable.star_contains_pair
#print axioms Equistable.stable_in_star
#print axioms Equistable.stars_not_contained
#print axioms Equistable.maxStable_iff
#print axioms Equistable.normal_iff_stars
#print axioms Equistable.explicit_positive_normal
#print axioms Equistable.G2_loopless
#print axioms Equistable.G2_symm
#print axioms Equistable.twins_adjacent
#print axioms Equistable.twin_same_neighbors
#print axioms Equistable.stable_project
#print axioms Equistable.stable_project_inj
#print axioms Equistable.stable_of_project
#print axioms Equistable.max_of_project
#print axioms Equistable.liftLeft_project
#print axioms Equistable.liftLeft_inj
#print axioms Equistable.liftRight_project
#print axioms Equistable.liftRight_inj
#print axioms Equistable.liftLeft_max
#print axioms Equistable.liftRight_max
#print axioms Equistable.twin_normal
#print axioms Equistable.sum_star_potential
#print axioms Equistable.signPot_sum
#print axioms Equistable.signPot_edge
#print axioms Equistable.obstruction_equation
#print axioms Equistable.forbidden_card
#print axioms Equistable.forbidden_not_stable
#print axioms Equistable.forbidden_weight
#print axioms Equistable.substituted_not_equistable
#print axioms Equistable.explicit_sizes
