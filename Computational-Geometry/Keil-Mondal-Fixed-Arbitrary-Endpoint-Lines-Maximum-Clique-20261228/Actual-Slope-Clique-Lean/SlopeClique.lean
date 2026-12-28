import Mathlib.Data.Real.Basic
import Mathlib.Tactic
import Mathlib.Data.List.Sort
import Mathlib.Data.Finset.Sort
import Mathlib.Data.Fintype.BigOperators
open Finset Set Classical
noncomputable section
namespace SlopeClique
set_option linter.unusedSectionVars false
set_option linter.unnecessarySeqFocus false
structure Seg where
  lo : ℝ
  hi : ℝ
  m : ℝ
  b : ℝ
  ordered : lo ≤ hi
def Seg.point (s : Seg) (y : ℝ) : ℝ × ℝ := (s.m*y+s.b,y)
def Seg.lower (s : Seg) : ℝ × ℝ := s.point s.lo
def Seg.upper (s : Seg) : ℝ × ℝ := s.point s.hi
def Seg.carrier (s : Seg) : Set (ℝ × ℝ) :=
  {p | s.lo ≤ p.2 ∧ p.2 ≤ s.hi ∧ p.1 = s.m*p.2+s.b}
def Seg.f (s : Seg) (p : ℝ × ℝ) : ℝ := p.1-s.m*p.2-s.b
def Intersects (s t : Seg) : Prop := (s.carrier ∩ t.carrier).Nonempty
def Stabbed (s : Seg) (g : ℝ) : Prop := s.lo ≤ g ∧ g ≤ s.hi
def SignTest (s t : Seg) : Prop :=
  0 ≤ t.f s.lower ∧ t.f s.upper ≤ 0 ∧ s.f t.lower ≤ 0 ∧ 0 ≤ s.f t.upper
theorem intersects_symm {s t : Seg} (h : Intersects s t) : Intersects t s := by
  obtain ⟨p,hp,hq⟩ := h
  exact ⟨p,hq,hp⟩
theorem actual_pair_test {s t : Seg} {g : ℝ} (hs : Stabbed s g) (ht : Stabbed t g)
    (hm : s.m ≤ t.m) : Intersects s t ↔ SignTest s t := by
  constructor
  · rintro ⟨p,⟨hsl,hsh,hsp⟩,⟨htl,hth,htp⟩⟩
    have he : s.m*p.2+s.b = t.m*p.2+t.b := hsp.symm.trans htp
    unfold SignTest Seg.f Seg.lower Seg.upper Seg.point
    change 0 ≤ s.m*s.lo+s.b-t.m*s.lo-t.b ∧
      s.m*s.hi+s.b-t.m*s.hi-t.b ≤ 0 ∧
      t.m*t.lo+t.b-s.m*t.lo-s.b ≤ 0 ∧ 0 ≤ t.m*t.hi+t.b-s.m*t.hi-s.b
    refine ⟨?_ ,?_ ,?_ ,?_⟩
    · nlinarith [mul_nonneg (sub_nonneg.mpr hm) (sub_nonneg.mpr hsl)]
    · nlinarith [mul_nonneg (sub_nonneg.mpr hm) (sub_nonneg.mpr hsh)]
    · nlinarith [mul_nonneg (sub_nonneg.mpr hm) (sub_nonneg.mpr htl)]
    · nlinarith [mul_nonneg (sub_nonneg.mpr hm) (sub_nonneg.mpr hth)]
  · intro h
    change 0 ≤ s.m*s.lo+s.b-t.m*s.lo-t.b ∧
      s.m*s.hi+s.b-t.m*s.hi-t.b ≤ 0 ∧
      t.m*t.lo+t.b-s.m*t.lo-s.b ≤ 0 ∧ 0 ≤ t.m*t.hi+t.b-s.m*t.hi-s.b at h
    obtain ⟨h1,h2,h3,h4⟩ := h
    by_cases he : s.m = t.m
    · have hb : s.b=t.b := by rw [he] at h1 h2; linarith
      refine ⟨s.point g,⟨hs.1,hs.2,rfl⟩,⟨ht.1,ht.2,?_⟩⟩
      change s.m*g+s.b = t.m*g+t.b
      rw [he,hb]
    · have hp : 0 < t.m-s.m := sub_pos.mpr (lt_of_le_of_ne hm he)
      let z := (s.b-t.b)/(t.m-s.m)
      have hsl : s.lo ≤ z := (le_div_iff₀ hp).mpr (by linarith)
      have hsh : z ≤ s.hi := (div_le_iff₀ hp).mpr (by linarith)
      have htl : t.lo ≤ z := (le_div_iff₀ hp).mpr (by linarith)
      have hth : z ≤ t.hi := (div_le_iff₀ hp).mpr (by linarith)
      refine ⟨s.point z,⟨hsl,hsh,rfl⟩,⟨htl,hth,?_⟩⟩
      change s.m*z+s.b = t.m*z+t.b
      unfold z
      field_simp
      ring
variable {I : Type*} [DecidableEq I]
def Clique (s : I → Seg) (Q : Finset I) : Prop :=
  ∀ i ∈ Q, ∀ j ∈ Q, i ≠ j → Intersects (s i) (s j)
theorem clique_has_stabbing (s : I → Seg) (Q : Finset I) (hQ : Q.Nonempty) (hc : Clique s Q) :
    ∃ j ∈ Q, ∀ i ∈ Q, Stabbed (s i) (s j).lo := by
  obtain ⟨j,hj,hmax⟩ := Finset.exists_max_image Q (fun i => (s i).lo) hQ
  refine ⟨j,hj,?_⟩
  intro i hi
  refine ⟨hmax i hi,?_⟩
  by_cases he : i=j
  · rw [he]; exact (s j).ordered
  · obtain ⟨p,⟨_,hhi,_⟩,⟨hlj,_,_⟩⟩ := hc i hi j hj he
    exact hlj.trans hhi
theorem clique_insert (s : I → Seg) (Q : Finset I) (j : I) (hj : j ∉ Q) :
    Clique s (insert j Q) ↔ Clique s Q ∧ ∀ i ∈ Q, Intersects (s i) (s j) := by
  constructor
  · intro h
    exact ⟨fun i hi k hk hne => h i (Finset.mem_insert_of_mem hi) k (Finset.mem_insert_of_mem hk) hne,
      fun i hi => h i (Finset.mem_insert_of_mem hi) j (Finset.mem_insert_self _ _)
        (fun he => hj (he ▸ hi))⟩
  · rintro ⟨hQ,hjQ⟩ i hi k hk hne
    by_cases hij : i=j
    · subst i
      exact intersects_symm (hjQ k ((Finset.mem_insert.mp hk).resolve_left hne.symm))
    · have hiQ := (Finset.mem_insert.mp hi).resolve_left hij
      by_cases hkj : k=j
      · subst k
        exact hjQ i hiQ
      · exact hQ i hiQ k ((Finset.mem_insert.mp hk).resolve_left hkj) hne

section Interval
def hull (S : Set ℝ) : Set ℝ :=
  {t | ∃ a ∈ S, ∃ b ∈ S, a ≤ t ∧ t ≤ b}
theorem subset_hull (S : Set ℝ) : S ⊆ hull S :=
  fun x hx => ⟨x,hx,x,hx,le_rfl,le_rfl⟩
theorem hull_mono {S T : Set ℝ} (h : S ⊆ T) : hull S ⊆ hull T := by
  rintro t ⟨a,ha,b,hb,ht1,ht2⟩
  exact ⟨a,h ha,b,h hb,ht1,ht2⟩
theorem hull_empty : hull ∅ = ∅ := by
  ext x
  simp [hull]
theorem hull_idempotent (S : Set ℝ) : hull (hull S) = hull S := by
  apply Set.Subset.antisymm _ (subset_hull _)
  rintro t ⟨a,⟨u,hu,v,hv,hua,hav⟩,b,⟨u',hu',v',hv',hub,hbv⟩,hat,htb⟩
  exact ⟨u,hu,v',hv',hua.trans hat,htb.trans hbv⟩
theorem hull_union (S T : Set ℝ) : hull (hull S ∪ T) = hull (S ∪ T) := by
  apply Set.Subset.antisymm
  · have h : hull S ∪ T ⊆ hull (S ∪ T) := by
      rintro x (hx|hx)
      · exact hull_mono Set.subset_union_left hx
      · exact subset_hull _ (Or.inr hx)
    exact hull_idempotent (S∪T) ▸ hull_mono h
  · exact hull_mono (fun x hx => hx.elim (fun h => Or.inl (subset_hull _ h)) Or.inr)
theorem hull_nonneg_iff (S : Set ℝ) (a b : ℝ) :
    (∀ t ∈ hull S, 0 ≤ a*t+b) ↔ ∀ t ∈ S, 0 ≤ a*t+b := by
  constructor
  · intro h t ht; exact h t (subset_hull S ht)
  · rintro h t ⟨l,hl,u,hu,hlt,htu⟩
    by_cases ha : 0 ≤ a
    · linarith [h l hl,mul_nonneg ha (sub_nonneg.mpr hlt)]
    · have han : 0 ≤ -a := by linarith
      linarith [h u hu,mul_nonneg han (sub_nonneg.mpr htu)]
theorem hull_nonpos_iff (S : Set ℝ) (a b : ℝ) :
    (∀ t ∈ hull S, a*t+b ≤ 0) ↔ ∀ t ∈ S, a*t+b ≤ 0 := by
  have h := hull_nonneg_iff S (-a) (-b)
  have he (x : ℝ) : 0 ≤ -a*x + -b ↔ a*x+b ≤ 0 := by
    constructor <;> intro hx <;> linarith
  simpa only [he] using h
theorem finite_hull_eq (S : Finset ℝ) (hS : S.Nonempty) :
    hull (S : Set ℝ) = Set.Icc (S.min' hS) (S.max' hS) := by
  ext t
  constructor
  · rintro ⟨a,ha,b,hb,h1,h2⟩
    exact ⟨(Finset.min'_le S a ha).trans h1,h2.trans (Finset.le_max' S b hb)⟩
  · intro h
    exact ⟨S.min' hS,Finset.min'_mem _ _,S.max' hS,Finset.max'_mem _ _,h.1,h.2⟩
theorem finite_extrema_test (S : Finset ℝ) (hS : S.Nonempty) (a b : ℝ) :
    (∀ t ∈ hull (S : Set ℝ), 0 ≤ a*t+b) ↔
      0 ≤ a*S.min' hS+b ∧ 0 ≤ a*S.max' hS+b := by
  rw [finite_hull_eq S hS]
  have hle : S.min' hS ≤ S.max' hS :=
    Finset.min'_le _ _ (Finset.max'_mem _ _)
  constructor
  · intro h
    exact ⟨h _ ⟨le_rfl,hle⟩,h _ ⟨hle,le_rfl⟩⟩
  · rintro ⟨hl,hr⟩ t ⟨htl,htr⟩
    by_cases ha : 0 ≤ a
    · linarith [mul_nonneg ha (sub_nonneg.mpr htl)]
    · have han : 0 ≤ -a := by linarith
      linarith [mul_nonneg han (sub_nonneg.mpr htr)]
end Interval

structure AffLine where
  ox : ℝ
  oy : ℝ
  dx : ℝ
  dy : ℝ
def AffLine.point (L : AffLine) (u : ℝ) : ℝ × ℝ :=
  (L.ox+u*L.dx,L.oy+u*L.dy)
def lineSlope (s : Seg) (L : AffLine) : ℝ := L.dx-s.m*L.dy
def lineOffset (s : Seg) (L : AffLine) : ℝ := L.ox-s.m*L.oy-s.b
theorem f_onLine (s : Seg) (L : AffLine) (u : ℝ) :
    s.f (L.point u) = lineSlope s L*u+lineOffset s L := by
  unfold Seg.f AffLine.point lineSlope lineOffset
  ring
variable {H : Type*} [DecidableEq H]
variable (s : I → Seg) (L : H → AffLine)
structure Endpoints where
  lowerH : I → H
  upperH : I → H
  lowerT : I → ℝ
  upperT : I → ℝ
  lower_eq : ∀ i, (L (lowerH i)).point (lowerT i) = (s i).lower
  upper_eq : ∀ i, (L (upperH i)).point (upperT i) = (s i).upper
variable (p : Endpoints s L)
def lowerValues (Q : Finset I) (h : H) : Set ℝ :=
  {u | ∃ i ∈ Q, p.lowerH i = h ∧ p.lowerT i = u}
def upperValues (Q : Finset I) (h : H) : Set ℝ :=
  {u | ∃ i ∈ Q, p.upperH i = h ∧ p.upperT i = u}
@[ext] structure State (H : Type*) where
  A : H → Set ℝ
  B : H → Set ℝ
  C : H → Set ℝ
  D : H → Set ℝ
def state (Q : Finset I) : State H :=
  { A := fun h => hull (lowerValues s L p Q h)
    B := fun h => hull (upperValues s L p Q h)
    C := fun h => {t | ∀ i ∈ Q, (s i).f ((L h).point t) ≤ 0}
    D := fun h => {t | ∀ i ∈ Q, 0 ≤ (s i).f ((L h).point t)} }
def admissible (st : State H) (j : I) : Prop :=
  (∀ h t, t ∈ st.A h → 0 ≤ (s j).f ((L h).point t)) ∧
  (∀ h t, t ∈ st.B h → (s j).f ((L h).point t) ≤ 0) ∧
  p.lowerT j ∈ st.C (p.lowerH j) ∧ p.upperT j ∈ st.D (p.upperH j)
theorem lower_endpoint_test (Q : Finset I) (j : I) :
    (∀ h t, t ∈ (state s L p Q).A h → 0 ≤ (s j).f ((L h).point t)) ↔
      ∀ i ∈ Q, 0 ≤ (s j).f (s i).lower := by
  constructor
  · intro h i hi
    have hp : p.lowerT i ∈ lowerValues s L p Q (p.lowerH i) := ⟨i,hi,rfl,rfl⟩
    rw [← p.lower_eq i]
    exact h _ _ (subset_hull _ hp)
  · intro h h' t ht
    rw [f_onLine]
    apply (hull_nonneg_iff (lowerValues s L p Q h') (lineSlope (s j) (L h'))
      (lineOffset (s j) (L h'))).mpr _ t ht
    rintro u ⟨i,hi,he,rfl⟩
    rw [← f_onLine,← he,p.lower_eq]
    exact h i hi
theorem upper_endpoint_test (Q : Finset I) (j : I) :
    (∀ h t, t ∈ (state s L p Q).B h → (s j).f ((L h).point t) ≤ 0) ↔
      ∀ i ∈ Q, (s j).f (s i).upper ≤ 0 := by
  constructor
  · intro h i hi
    have hp : p.upperT i ∈ upperValues s L p Q (p.upperH i) := ⟨i,hi,rfl,rfl⟩
    rw [← p.upper_eq i]
    exact h _ _ (subset_hull _ hp)
  · intro h h' t ht
    rw [f_onLine]
    apply (hull_nonpos_iff (upperValues s L p Q h') (lineSlope (s j) (L h'))
      (lineOffset (s j) (L h'))).mpr _ t ht
    rintro u ⟨i,hi,he,rfl⟩
    rw [← f_onLine,← he,p.upper_eq]
    exact h i hi
theorem admissible_iff_sign (Q : Finset I) (j : I) :
    admissible s L p (state s L p Q) j ↔ ∀ i ∈ Q, SignTest (s i) (s j) := by
  unfold admissible
  rw [lower_endpoint_test,upper_endpoint_test]
  change (∀ i ∈ Q, 0 ≤ (s j).f (s i).lower) ∧
    (∀ i ∈ Q, (s j).f (s i).upper ≤ 0) ∧
    (∀ i ∈ Q, (s i).f ((L (p.lowerH j)).point (p.lowerT j)) ≤ 0) ∧
    (∀ i ∈ Q, 0 ≤ (s i).f ((L (p.upperH j)).point (p.upperT j))) ↔ _
  rw [p.lower_eq,p.upper_eq]
  constructor
  · rintro ⟨h1,h2,h3,h4⟩ i hi
    exact ⟨h1 i hi,h2 i hi,h3 i hi,h4 i hi⟩
  · intro h
    exact ⟨fun i hi => (h i hi).1,fun i hi => (h i hi).2.1,
      fun i hi => (h i hi).2.2.1,fun i hi => (h i hi).2.2.2⟩
theorem admissible_iff_intersects (Q : Finset I) (j : I) (g : ℝ)
    (hQ : ∀ i ∈ Q, Stabbed (s i) g) (hj : Stabbed (s j) g)
    (hm : ∀ i ∈ Q, (s i).m ≤ (s j).m) :
    admissible s L p (state s L p Q) j ↔ ∀ i ∈ Q, Intersects (s i) (s j) := by
  rw [admissible_iff_sign]
  constructor <;> intro h i hi
  · exact (actual_pair_test (hQ i hi) hj (hm i hi)).mpr (h i hi)
  · exact (actual_pair_test (hQ i hi) hj (hm i hi)).mp (h i hi)
def update (st : State H) (j : I) : State H :=
  { A := fun h => hull (st.A h ∪ {t | p.lowerH j = h ∧ p.lowerT j = t})
    B := fun h => hull (st.B h ∪ {t | p.upperH j = h ∧ p.upperT j = t})
    C := fun h => st.C h ∩ {t | (s j).f ((L h).point t) ≤ 0}
    D := fun h => st.D h ∩ {t | 0 ≤ (s j).f ((L h).point t)} }
theorem state_update_exact (Q : Finset I) (j : I) :
    update s L p (state s L p Q) j = state s L p (insert j Q) := by
  have hA (h : H) : lowerValues s L p (insert j Q) h =
      lowerValues s L p Q h ∪ {t | p.lowerH j = h ∧ p.lowerT j = t} := by
    ext t
    simp only [lowerValues,Set.mem_setOf_eq,Finset.mem_insert,Set.mem_union]
    constructor
    · rintro ⟨i,hi,he,ht⟩
      exact hi.elim (fun hij => Or.inr (hij ▸ ⟨he,ht⟩)) (fun hiQ => Or.inl ⟨i,hiQ,he,ht⟩)
    · rintro (⟨i,hi,he,ht⟩|⟨he,ht⟩)
      · exact ⟨i,Or.inr hi,he,ht⟩
      · exact ⟨j,Or.inl rfl,he,ht⟩
  have hB (h : H) : upperValues s L p (insert j Q) h =
      upperValues s L p Q h ∪ {t | p.upperH j = h ∧ p.upperT j = t} := by
    ext t
    simp only [upperValues,Set.mem_setOf_eq,Finset.mem_insert,Set.mem_union]
    constructor
    · rintro ⟨i,hi,he,ht⟩
      exact hi.elim (fun hij => Or.inr (hij ▸ ⟨he,ht⟩)) (fun hiQ => Or.inl ⟨i,hiQ,he,ht⟩)
    · rintro (⟨i,hi,he,ht⟩|⟨he,ht⟩)
      · exact ⟨i,Or.inr hi,he,ht⟩
      · exact ⟨j,Or.inl rfl,he,ht⟩
  apply State.ext
  · funext h; simp only [update,state,hA,hull_union]
  · funext h; simp only [update,state,hB,hull_union]
  · funext h
    ext t
    simp [update,state,and_comm]
  · funext h
    ext t
    simp [update,state,and_comm]
theorem state_empty :
    state s L p (∅ : Finset I) = ⟨fun _ => ∅,fun _ => ∅,fun _ => Set.univ,fun _ => Set.univ⟩ := by
  apply State.ext
  · funext h
    have he : lowerValues s L p ∅ h = ∅ := by ext t; simp [lowerValues]
    simp [state,he,hull_empty]
  · funext h
    have he : upperValues s L p ∅ h = ∅ := by ext t; simp [upperValues]
    simp [state,he,hull_empty]
  · funext h; ext t; simp [state]
  · funext h; ext t; simp [state]
theorem state_future_equivalence (Q R : Finset I) (j : I) (g : ℝ)
    (h : state s L p Q = state s L p R)
    (hQ : ∀ i ∈ Q, Stabbed (s i) g) (hR : ∀ i ∈ R, Stabbed (s i) g)
    (hj : Stabbed (s j) g) (hmQ : ∀ i ∈ Q, (s i).m ≤ (s j).m)
    (hmR : ∀ i ∈ R, (s i).m ≤ (s j).m) :
    (∀ i ∈ Q, Intersects (s i) (s j)) ↔ ∀ i ∈ R, Intersects (s i) (s j) := by
  rw [← admissible_iff_intersects s L p Q j g hQ hj hmQ,
    ← admissible_iff_intersects s L p R j g hR hj hmR,h]

section DP
variable (w : I → ℝ)
abbrev Record := State H × ℝ
def total (Q : Finset I) : ℝ := ∑ i ∈ Q, w i
def includeRecord (j : I) (r : Record (H:=H)) : Record (H:=H) :=
  (update s L p r.1 j,r.2+w j)
def transitions (Pool : Finset (Record (H:=H))) (j : I) : Finset (Record (H:=H)) :=
  Pool ∪ (Pool.filter (fun r => admissible s L p r.1 j)).image (includeRecord s L p w j)
def prune (Pool : Finset (Record (H:=H))) : Finset (Record (H:=H)) :=
  Pool.filter (fun r => ∀ r' ∈ Pool, r'.1 = r.1 → r'.2 ≤ r.2)
def Sound (S : Finset I) (Pool : Finset (Record (H:=H))) : Prop :=
  ∀ r ∈ Pool, ∃ Q : Finset I, Q ⊆ S ∧ Clique s Q ∧ state s L p Q = r.1 ∧ total w Q = r.2
def Complete (S : Finset I) (Pool : Finset (Record (H:=H))) : Prop :=
  ∀ Q : Finset I, Q ⊆ S → Clique s Q →
    ∃ r ∈ Pool, state s L p Q = r.1 ∧ total w Q ≤ r.2
def Invariant (S : Finset I) (Pool : Finset (Record (H:=H))) : Prop :=
  Sound s L p w S Pool ∧ Complete s L p w S Pool
theorem clique_subset (Q R : Finset I) (hsub : Q ⊆ R) (hR : Clique s R) : Clique s Q :=
  fun i hi j hj hne => hR i (hsub hi) j (hsub hj) hne
theorem prune_dominates (Pool : Finset (Record (H:=H))) {r : Record (H:=H)} (hr : r ∈ Pool) :
    ∃ x ∈ prune Pool, x.1 = r.1 ∧ r.2 ≤ x.2 := by
  classical
  let sub := Pool.filter (fun x => x.1 = r.1)
  have hs : r ∈ sub := Finset.mem_filter.mpr ⟨hr,rfl⟩
  obtain ⟨x,hx,hmax⟩ := Finset.exists_max_image sub (fun x => x.2) ⟨r,hs⟩
  obtain ⟨hPool,hstate⟩ := Finset.mem_filter.mp hx
  refine ⟨x,Finset.mem_filter.mpr ⟨hPool,?_⟩,hstate,hmax r hs⟩
  intro x' hx' he
  exact hmax x' (Finset.mem_filter.mpr ⟨hx',he.trans hstate⟩)
theorem prune_invariant (S : Finset I) (Pool : Finset (Record (H:=H)))
    (h : Invariant s L p w S Pool) : Invariant s L p w S (prune Pool) := by
  refine ⟨?_ ,?_⟩
  · intro r hr
    exact h.1 r (Finset.mem_filter.mp hr).1
  · intro Q hQS hClique
    obtain ⟨r,hr,hstate,hw⟩ := h.2 Q hQS hClique
    obtain ⟨x,hx,he,hle⟩ := prune_dominates Pool hr
    exact ⟨x,hx,hstate.trans he.symm,hw.trans hle⟩
theorem transition_sound (S : Finset I) (Pool : Finset (Record (H:=H))) (j : I) (g : ℝ)
    (h : Sound s L p w S Pool) (hj : j ∉ S)
    (hstab : ∀ i ∈ S, Stabbed (s i) g) (hjstab : Stabbed (s j) g)
    (hm : ∀ i ∈ S, (s i).m ≤ (s j).m) :
    Sound s L p w (insert j S) (transitions s L p w Pool j) := by
  classical
  intro r hr
  rcases Finset.mem_union.mp hr with hskip|hinc
  · obtain ⟨Q,hQS,hc,hst,hw⟩ := h r hskip
    exact ⟨Q,fun i hi => Finset.mem_insert_of_mem (hQS hi),hc,hst,hw⟩
  · obtain ⟨x,hx,rfl⟩ := Finset.mem_image.mp hinc
    obtain ⟨hxPool,hxAdm⟩ := Finset.mem_filter.mp hx
    obtain ⟨Q,hQS,hc,hst,hw⟩ := h x hxPool
    have hjQ : j ∉ Q := fun h => hj (hQS h)
    have hAdm : admissible s L p (state s L p Q) j := hst.symm ▸ hxAdm
    have hI := (admissible_iff_intersects s L p Q j g
      (fun i hi => hstab i (hQS hi)) hjstab (fun i hi => hm i (hQS hi))).mp hAdm
    refine ⟨insert j Q,?_ ,(clique_insert s Q j hjQ).mpr ⟨hc,hI⟩,?_ ,?_⟩
    · intro i hi
      exact (Finset.mem_insert.mp hi).elim (fun he => he ▸ Finset.mem_insert_self _ _)
        (fun h => Finset.mem_insert_of_mem (hQS h))
    · rw [← state_update_exact,hst]
      rfl
    · unfold includeRecord total
      rw [Finset.sum_insert hjQ]
      change w j + ∑ i ∈ Q, w i = x.2 + w j
      unfold total at hw
      rw [hw]
      ring
theorem transition_complete (S : Finset I) (Pool : Finset (Record (H:=H))) (j : I) (g : ℝ)
    (h : Complete s L p w S Pool) (_hj : j ∉ S)
    (hstab : ∀ i ∈ S, Stabbed (s i) g) (hjstab : Stabbed (s j) g)
    (hm : ∀ i ∈ S, (s i).m ≤ (s j).m) :
    Complete s L p w (insert j S) (transitions s L p w Pool j) := by
  classical
  intro Q hQS hc
  by_cases hjQ : j ∈ Q
  · let R := Q.erase j
    have hRS : R ⊆ S := by
      intro i hi
      obtain ⟨hne,hiQ⟩ := Finset.mem_erase.mp hi
      exact (Finset.mem_insert.mp (hQS hiQ)).resolve_left hne
    have hRj : j ∉ R := Finset.notMem_erase _ _
    have heq : insert j R = Q := Finset.insert_erase hjQ
    have hRc : Clique s R := clique_subset s R Q (Finset.erase_subset _ _) hc
    have hI : ∀ i ∈ R, Intersects (s i) (s j) :=
      ((clique_insert s R j hRj).mp (heq.symm ▸ hc)).2
    obtain ⟨x,hx,hst,hw⟩ := h R hRS hRc
    have hAdm := (admissible_iff_intersects s L p R j g
      (fun i hi => hstab i (hRS hi)) hjstab (fun i hi => hm i (hRS hi))).mpr hI
    have hxAdm : admissible s L p x.1 j := hst ▸ hAdm
    refine ⟨includeRecord s L p w j x,Finset.mem_union_right _ (Finset.mem_image.mpr
      ⟨x,Finset.mem_filter.mpr ⟨hx,hxAdm⟩,rfl⟩),?_ ,?_⟩
    · rw [← heq,← state_update_exact,hst]
      rfl
    · rw [← heq]
      unfold total includeRecord
      rw [Finset.sum_insert hRj]
      unfold total at hw
      linarith
  · have hQsub : Q ⊆ S := fun i hi => (Finset.mem_insert.mp (hQS hi)).resolve_left
      (fun he => hjQ (he ▸ hi))
    obtain ⟨x,hx,hst,hw⟩ := h Q hQsub hc
    exact ⟨x,Finset.mem_union_left _ hx,hst,hw⟩
theorem step_invariant (S : Finset I) (Pool : Finset (Record (H:=H))) (j : I) (g : ℝ)
    (h : Invariant s L p w S Pool) (hj : j ∉ S)
    (hstab : ∀ i ∈ S, Stabbed (s i) g) (hjstab : Stabbed (s j) g)
    (hm : ∀ i ∈ S, (s i).m ≤ (s j).m) :
    Invariant s L p w (insert j S) (prune (transitions s L p w Pool j)) :=
  prune_invariant s L p w _ _ ⟨transition_sound s L p w S Pool j g h.1 hj hstab hjstab hm,
    transition_complete s L p w S Pool j g h.2 hj hstab hjstab hm⟩
def initial : Finset (Record (H:=H)) := {(state s L p ∅,0)}
theorem initial_invariant : Invariant s L p w ∅ (initial s L p) := by
  classical
  constructor
  · intro r hr
    have he : r = (state s L p ∅,0) := Finset.mem_singleton.mp hr
    subst r
    exact ⟨∅,Finset.empty_subset _,fun _i hi => (Finset.notMem_empty _i hi).elim,rfl,by simp [total]⟩
  · intro Q hQ hc
    have he : Q=∅ := Finset.subset_empty.mp hQ
    subst Q
    exact ⟨(state s L p ∅,0),Finset.mem_singleton_self _,rfl,by simp [total]⟩
theorem final_optimum (S : Finset I) (Pool : Finset (Record (H:=H)))
    (h : Invariant s L p w S Pool) :
    ∃ r ∈ Pool, ∃ Q : Finset I, Q ⊆ S ∧ Clique s Q ∧ total w Q = r.2 ∧
      ∀ R : Finset I, R ⊆ S → Clique s R → total w R ≤ total w Q := by
  have hc : Clique s (∅ : Finset I) := fun i hi => (Finset.notMem_empty i hi).elim
  obtain ⟨x,hx,_,_⟩ := h.2 ∅ (Finset.empty_subset _) hc
  obtain ⟨r,hr,hmax⟩ := Finset.exists_max_image Pool (fun r => r.2) ⟨x,hx⟩
  obtain ⟨Q,hQS,hQ,_,hw⟩ := h.1 r hr
  refine ⟨r,hr,Q,hQS,hQ,hw,?_⟩
  intro R hRS hR
  obtain ⟨u,hu,_,hle⟩ := h.2 R hRS hR
  rw [hw]
  exact hle.trans (hmax u hu)

def run (l : List I) : Finset (Record (H:=H)) :=
  l.foldl (fun pool j => prune (transitions s L p w pool j)) (initial s L p)
theorem run_append_single (l : List I) (j : I) :
    run s L p w (l++[j]) = prune (transitions s L p w (run s L p w l) j) := by
  unfold run
  rw [List.foldl_append]
  rfl
theorem run_correct (l : List I) (g : ℝ) (hnd : l.Nodup)
    (hm : l.Pairwise (fun i j => (s i).m ≤ (s j).m))
    (hstab : ∀ i ∈ l, Stabbed (s i) g) :
    Invariant s L p w l.toFinset (run s L p w l) := by
  induction l using List.reverseRecOn with
  | nil =>
    simpa [run] using initial_invariant s L p w
  | append_singleton l j ih =>
    obtain ⟨hnd',_,hne⟩ := List.nodup_append.mp hnd
    obtain ⟨hm',_,hmj⟩ := List.pairwise_append.mp hm
    have hj : j ∉ l.toFinset := by
      intro hj
      exact hne j (List.mem_toFinset.mp hj) j (by simp) rfl
    have hjstab := hstab j (by simp)
    have hstab' : ∀ i ∈ l, Stabbed (s i) g := fun i hi => hstab i (List.mem_append_left _ hi)
    have hs := ih hnd' hm' hstab'
    have ht := step_invariant s L p w l.toFinset (run s L p w l) j g hs hj
      (fun i hi => hstab' i (List.mem_toFinset.mp hi)) hjstab
      (fun i hi => hmj i (List.mem_toFinset.mp hi) j (by simp))
    rw [run_append_single,List.toFinset_append]
    simpa [Finset.union_comm] using ht
def sortedSegments (S : Finset I) : List I :=
  S.toList.mergeSort (fun i j => decide ((s i).m ≤ (s j).m))
theorem sorted_mem (S : Finset I) (i : I) : i ∈ sortedSegments s S ↔ i ∈ S := by
  simp [sortedSegments,List.mem_mergeSort]
theorem sorted_correct (S : Finset I) (g : ℝ) (hstab : ∀ i ∈ S, Stabbed (s i) g) :
    Invariant s L p w S (run s L p w (sortedSegments s S)) := by
  have hn : (sortedSegments s S).Nodup :=
    (List.mergeSort_perm _ _).nodup_iff.mpr (Finset.nodup_toList S)
  have hm : (sortedSegments s S).Pairwise (fun i j => (s i).m ≤ (s j).m) := by
    have h := List.pairwise_mergeSort (le := fun i j : I => decide ((s i).m ≤ (s j).m))
      (fun i j k hij hjk => decide_eq_true ((of_decide_eq_true hij).trans (of_decide_eq_true hjk)))
      (fun i j => by simp; exact le_total _ _) S.toList
    simpa [sortedSegments] using h
  have hs : ∀ i ∈ sortedSegments s S, Stabbed (s i) g :=
    fun i hi => hstab i ((sorted_mem s S i).mp hi)
  have h := run_correct s L p w _ g hn hm hs
  have he : (sortedSegments s S).toFinset = S := by
    ext i
    rw [List.mem_toFinset,sorted_mem]
  rwa [he] at h
def stabbedSubset (S : Finset I) (g : ℝ) : Finset I :=
  S.filter (fun i => Stabbed (s i) g)
def atLevel (S : Finset I) (g : ℝ) : Finset (Record (H:=H)) :=
  run s L p w (sortedSegments s (stabbedSubset s S g))
theorem atLevel_invariant (S : Finset I) (g : ℝ) :
    Invariant s L p w (stabbedSubset s S g) (atLevel s L p w S g) :=
  sorted_correct s L p w _ g (fun _i hi => (Finset.mem_filter.mp hi).2)
def globalPool (S : Finset I) : Finset (Record (H:=H)) :=
  initial s L p ∪ (S.image (fun i => (s i).lo)).biUnion (atLevel s L p w S)
theorem global_invariant (S : Finset I) :
    Invariant s L p w S (globalPool s L p w S) := by
  classical
  constructor
  · intro r hr
    rcases Finset.mem_union.mp hr with hi|hg
    · obtain ⟨Q,hQ,hc,hst,hw⟩ := (initial_invariant s L p w).1 r hi
      exact ⟨Q,fun _i hi => (Finset.notMem_empty _i (hQ hi)).elim,hc,hst,hw⟩
    · obtain ⟨g,_,hrg⟩ := Finset.mem_biUnion.mp hg
      obtain ⟨Q,hQ,hc,hst,hw⟩ := (atLevel_invariant s L p w S g).1 r hrg
      exact ⟨Q,fun i hi => (Finset.mem_filter.mp (hQ hi)).1,hc,hst,hw⟩
  · intro Q hQS hc
    by_cases hne : Q.Nonempty
    · obtain ⟨j,hj,hstab⟩ := clique_has_stabbing s Q hne hc
      let g := (s j).lo
      have hsub : Q ⊆ stabbedSubset s S g := fun i hi =>
        Finset.mem_filter.mpr ⟨hQS hi,hstab i hi⟩
      obtain ⟨r,hr,hst,hw⟩ := (atLevel_invariant s L p w S g).2 Q hsub hc
      exact ⟨r,Finset.mem_union_right _ (Finset.mem_biUnion.mpr
        ⟨g,Finset.mem_image.mpr ⟨j,hQS hj,rfl⟩,hr⟩),hst,hw⟩
    · have he : Q=∅ := Finset.not_nonempty_iff_eq_empty.mp hne
      subst Q
      obtain ⟨r,hr,hst,hw⟩ := (initial_invariant s L p w).2 ∅ (Finset.empty_subset _) hc
      exact ⟨r,Finset.mem_union_left _ hr,hst,hw⟩
theorem exact_global_optimum (S : Finset I) :
    ∃ r ∈ globalPool s L p w S, ∃ Q : Finset I, Q ⊆ S ∧ Clique s Q ∧ total w Q = r.2 ∧
      ∀ R : Finset I, R ⊆ S → Clique s R → total w R ≤ total w Q :=
  final_optimum s L p w S _ (global_invariant s L p w S)
end DP

section Codes
def bounds (R : Finset ℝ) : Finset (Option ℝ) :=
  insert none (R.image some)
def decode (l u : Option ℝ) : Set ℝ :=
  {t | (l.elim True (fun x => x ≤ t)) ∧ (u.elim True (fun x => t ≤ x))}
def intervals (R : Finset ℝ) : Finset (Set ℝ) :=
  insert ∅ (((bounds R).product (bounds R)).image (fun p => decode p.1 p.2))
theorem none_mem_bounds (R : Finset ℝ) : none ∈ bounds R := by simp [bounds]
theorem some_mem_bounds (R : Finset ℝ) (x : ℝ) : some x ∈ bounds R ↔ x ∈ R := by simp [bounds]
theorem decode_mem_intervals (R : Finset ℝ) {l u : Option ℝ} (hl : l ∈ bounds R)
    (hu : u ∈ bounds R) : decode l u ∈ intervals R := by
  exact Finset.mem_insert_of_mem (Finset.mem_image.mpr
    ⟨(l,u),Finset.mem_product.mpr ⟨hl,hu⟩,rfl⟩)
theorem empty_mem_intervals (R : Finset ℝ) : ∅ ∈ intervals R := by simp [intervals]
theorem univ_mem_intervals (R : Finset ℝ) : Set.univ ∈ intervals R := by
  have h := decode_mem_intervals R (none_mem_bounds R) (none_mem_bounds R)
  simpa [decode] using h
def maxLower : Option ℝ → Option ℝ → Option ℝ
  | none,b => b
  | some a,none => some a
  | some a,some b => some (max a b)
def minUpper : Option ℝ → Option ℝ → Option ℝ
  | none,b => b
  | some a,none => some a
  | some a,some b => some (min a b)
theorem maxLower_mem (R : Finset ℝ) {a b : Option ℝ} (ha : a ∈ bounds R) (hb : b ∈ bounds R) :
    maxLower a b ∈ bounds R := by
  cases a <;> cases b <;> simp only [maxLower] <;> try assumption
  next a b =>
    by_cases h : a ≤ b <;> simp [max_def,h,ha,hb]
theorem minUpper_mem (R : Finset ℝ) {a b : Option ℝ} (ha : a ∈ bounds R) (hb : b ∈ bounds R) :
    minUpper a b ∈ bounds R := by
  cases a <;> cases b <;> simp only [minUpper] <;> try assumption
  next a b =>
    by_cases h : a ≤ b <;> simp [min_def,h,ha,hb]
theorem decode_inter (a b c d : Option ℝ) :
    decode a b ∩ decode c d = decode (maxLower a c) (minUpper b d) := by
  ext t
  cases a <;> cases b <;> cases c <;> cases d <;>
    simp only [decode,maxLower,minUpper,Set.mem_inter_iff,Set.mem_setOf_eq,Option.elim_none,
      Option.elim_some,max_le_iff,le_min_iff] <;> tauto
theorem intervals_inter (R : Finset ℝ) {S T : Set ℝ} (hS : S ∈ intervals R)
    (hT : T ∈ intervals R) : S∩T ∈ intervals R := by
  rcases Finset.mem_insert.mp hS with rfl | hS
  · simpa using empty_mem_intervals R
  rcases Finset.mem_insert.mp hT with rfl | hT
  · simpa using empty_mem_intervals R
  obtain ⟨⟨a,b⟩,hab,rfl⟩ := Finset.mem_image.mp hS
  obtain ⟨⟨c,d⟩,hcd,rfl⟩ := Finset.mem_image.mp hT
  obtain ⟨ha,hb⟩ := Finset.mem_product.mp hab
  obtain ⟨hc,hd⟩ := Finset.mem_product.mp hcd
  rw [decode_inter]
  exact decode_mem_intervals R (maxLower_mem R ha hc) (minUpper_mem R hb hd)
theorem halfspace_interval (R : Finset ℝ) (a b : ℝ)
    (hroot : a ≠ 0 → -b/a ∈ R) : {t : ℝ | a*t+b ≤ 0} ∈ intervals R := by
  by_cases ha : a=0
  · by_cases hb : b≤0
    · have he : {t : ℝ | a*t+b ≤ 0} = Set.univ := by ext t; simp [ha,hb]
      rw [he]
      exact univ_mem_intervals R
    · have he : {t : ℝ | a*t+b ≤ 0} = ∅ := by ext t; simp [ha,hb]
      rw [he]
      exact empty_mem_intervals R
  · have hr := (some_mem_bounds R (-b/a)).mpr (hroot ha)
    by_cases hp : 0<a
    · have he : {t : ℝ | a*t+b≤0} = decode none (some (-b/a)) := by
        ext t
        simp only [Set.mem_setOf_eq,decode,Option.elim_none,Option.elim_some,true_and]
        rw [le_div_iff₀ hp]
        constructor <;> intro h <;> linarith
      rw [he]
      exact decode_mem_intervals R (none_mem_bounds R) hr
    · have hn : a<0 := lt_of_le_of_ne (le_of_not_gt hp) ha
      have he : {t : ℝ | a*t+b≤0} = decode (some (-b/a)) none := by
        ext t
        simp only [Set.mem_setOf_eq,decode,Option.elim_none,Option.elim_some,and_true]
        rw [div_le_iff_of_neg hn]
        constructor <;> intro h <;> linarith
      rw [he]
      exact decode_mem_intervals R hr (none_mem_bounds R)
theorem halfspaces_interval (R : Finset ℝ) (Q : Finset I) (a b : I → ℝ)
    (hr : ∀ i ∈ Q, a i ≠ 0 → -b i/a i ∈ R) :
    {t : ℝ | ∀ i ∈ Q, a i*t+b i ≤ 0} ∈ intervals R := by
  induction Q using Finset.induction_on with
  | empty => simpa using univ_mem_intervals R
  | @insert i Q hi ih =>
    have h1 := ih (fun j hj => hr j (Finset.mem_insert_of_mem hj))
    have h2 := halfspace_interval R (a i) (b i) (hr i (Finset.mem_insert_self _ _))
    have he : {t : ℝ | ∀ j ∈ insert i Q, a j*t+b j ≤ 0} =
      {t : ℝ | a i*t+b i≤0} ∩ {t : ℝ | ∀ j ∈ Q, a j*t+b j≤0} := by ext t; simp
    rw [he]
    exact intervals_inter R h2 h1
theorem hull_interval_of_subset (Q R : Finset ℝ) (hQR : Q ⊆ R) :
    hull (Q : Set ℝ) ∈ intervals R := by
  by_cases hQ : Q.Nonempty
  · rw [finite_hull_eq Q hQ]
    have he : Set.Icc (Q.min' hQ) (Q.max' hQ) = decode (some (Q.min' hQ)) (some (Q.max' hQ)) := rfl
    rw [he]
    exact decode_mem_intervals R ((some_mem_bounds R _).mpr (hQR (Finset.min'_mem _ _)))
      ((some_mem_bounds R _).mpr (hQR (Finset.max'_mem _ _)))
  · have h0 := Finset.not_nonempty_iff_eq_empty.mp hQ
    subst Q
    simpa [hull_empty] using empty_mem_intervals R
theorem bounds_card_le (R : Finset ℝ) : (bounds R).card ≤ R.card+1 := by
  unfold bounds
  exact (Finset.card_insert_le _ _).trans (Nat.add_le_add_right Finset.card_image_le 1)
theorem intervals_card_le (R : Finset ℝ) :
    (intervals R).card ≤ (R.card+3)^2 := by
  have h1 : (intervals R).card ≤ ((bounds R).product (bounds R)).card+1 :=
    (Finset.card_insert_le _ _).trans (Nat.add_le_add_right Finset.card_image_le 1)
  have hprod : ((bounds R).product (bounds R)).card = (bounds R).card*(bounds R).card :=
    Finset.card_product _ _
  rw [hprod] at h1
  have h2 := bounds_card_le R
  have h3 : (bounds R).card*(bounds R).card ≤ (R.card+1)*(R.card+1) :=
    Nat.mul_le_mul h2 h2
  nlinarith

def endpointCandidates (chooseH : I → H) (chooseT : I → ℝ)
    (S : Finset I) (h : H) : Finset ℝ :=
  (S.filter (fun i => chooseH i=h)).image chooseT
def rootCandidates (S : Finset I) (h : H) : Finset ℝ :=
  (S.filter (fun i => lineSlope (s i) (L h) ≠ 0)).image
    (fun i => -lineOffset (s i) (L h)/lineSlope (s i) (L h))
theorem endpointCandidates_card (chooseH : I → H) (chooseT : I → ℝ)
    (S : Finset I) (h : H) : (endpointCandidates chooseH chooseT S h).card ≤ S.card :=
  Finset.card_image_le.trans (Finset.card_filter_le _ _)
theorem rootCandidates_card (S : Finset I) (h : H) : (rootCandidates s L S h).card ≤ S.card :=
  Finset.card_image_le.trans (Finset.card_filter_le _ _)
theorem endpoints_mono (chooseH : I → H) (chooseT : I → ℝ) (Q S : Finset I)
    (hQS : Q ⊆ S) (h : H) :
    endpointCandidates chooseH chooseT Q h ⊆ endpointCandidates chooseH chooseT S h := by
  intro u hu
  obtain ⟨i,hi,rfl⟩ := Finset.mem_image.mp hu
  exact Finset.mem_image.mpr ⟨i,Finset.mem_filter.mpr ⟨hQS (Finset.mem_filter.mp hi).1,
    (Finset.mem_filter.mp hi).2⟩,rfl⟩
theorem lowerValues_as_finset (Q : Finset I) (h : H) :
    lowerValues s L p Q h = (endpointCandidates p.lowerH p.lowerT Q h : Set ℝ) := by
  ext u
  simp [lowerValues,endpointCandidates,and_assoc]
theorem upperValues_as_finset (Q : Finset I) (h : H) :
    upperValues s L p Q h = (endpointCandidates p.upperH p.upperT Q h : Set ℝ) := by
  ext u
  simp [upperValues,endpointCandidates,and_assoc]
theorem state_A_mem (Q S : Finset I) (hQS : Q ⊆ S) (h : H) :
    (state s L p Q).A h ∈ intervals (endpointCandidates p.lowerH p.lowerT S h) := by
  change hull (lowerValues s L p Q h) ∈ _
  rw [lowerValues_as_finset]
  exact hull_interval_of_subset _ _ (endpoints_mono _ _ Q S hQS h)
theorem state_B_mem (Q S : Finset I) (hQS : Q ⊆ S) (h : H) :
    (state s L p Q).B h ∈ intervals (endpointCandidates p.upperH p.upperT S h) := by
  change hull (upperValues s L p Q h) ∈ _
  rw [upperValues_as_finset]
  exact hull_interval_of_subset _ _ (endpoints_mono _ _ Q S hQS h)
theorem root_mem (Q S : Finset I) (hQS : Q ⊆ S) (h : H) (i : I) (hi : i ∈ Q)
    (ha : lineSlope (s i) (L h) ≠ 0) :
    -lineOffset (s i) (L h)/lineSlope (s i) (L h) ∈ rootCandidates s L S h :=
  Finset.mem_image.mpr ⟨i,Finset.mem_filter.mpr ⟨hQS hi,ha⟩,rfl⟩
theorem state_C_mem (Q S : Finset I) (hQS : Q ⊆ S) (h : H) :
    (state s L p Q).C h ∈ intervals (rootCandidates s L S h) := by
  change {t : ℝ | ∀ i ∈ Q, (s i).f ((L h).point t) ≤ 0} ∈ _
  simp_rw [f_onLine]
  exact halfspaces_interval _ Q _ _ (root_mem s L Q S hQS h)
theorem state_D_mem (Q S : Finset I) (hQS : Q ⊆ S) (h : H) :
    (state s L p Q).D h ∈ intervals (rootCandidates s L S h) := by
  change {t : ℝ | ∀ i ∈ Q, 0 ≤ (s i).f ((L h).point t)} ∈ _
  simp_rw [f_onLine]
  have he : {t : ℝ | ∀ i ∈ Q, 0 ≤ lineSlope (s i) (L h)*t+lineOffset (s i) (L h)} =
    {t : ℝ | ∀ i ∈ Q, -lineSlope (s i) (L h)*t + -lineOffset (s i) (L h) ≤ 0} := by
      ext t
      simp only [Set.mem_setOf_eq]
      constructor <;> intro h' i hi <;> have hh := h' i hi <;> linarith
  rw [he]
  apply halfspaces_interval
  intro i hi ha
  have hn : lineSlope (s i) (L h) ≠ 0 := fun h => ha (by rw [h]; simp)
  have hr := root_mem s L Q S hQS h i hi hn
  rw [neg_neg,div_neg,← neg_div]
  exact hr
abbrev FieldIndex (H : Type*) := Bool × Bool × H
def encoded (x : State H) (i : FieldIndex H) : Set ℝ :=
  if i.1 then (if i.2.1 then x.A i.2.2 else x.B i.2.2)
  else (if i.2.1 then x.C i.2.2 else x.D i.2.2)
theorem encoded_injective : Function.Injective (encoded : State H → FieldIndex H → Set ℝ) := by
  intro x y h
  apply State.ext
  · funext i; have he := congrFun h (true,true,i); simpa [encoded] using he
  · funext i; have he := congrFun h (true,false,i); simpa [encoded] using he
  · funext i; have he := congrFun h (false,true,i); simpa [encoded] using he
  · funext i; have he := congrFun h (false,false,i); simpa [encoded] using he
def fieldCandidates (S : Finset I) (i : FieldIndex H) : Finset (Set ℝ) :=
  if i.1 then
    (if i.2.1 then intervals (endpointCandidates p.lowerH p.lowerT S i.2.2)
      else intervals (endpointCandidates p.upperH p.upperT S i.2.2))
  else intervals (rootCandidates s L S i.2.2)
theorem fieldCandidates_count (S : Finset I) (i : FieldIndex H) :
    (fieldCandidates s L p S i).card ≤ (S.card+3)^2 := by
  rcases i with ⟨a,b,h⟩
  have hA := intervals_card_le (endpointCandidates p.lowerH p.lowerT S h)
  have hB := intervals_card_le (endpointCandidates p.upperH p.upperT S h)
  have hC := intervals_card_le (rootCandidates s L S h)
  have hAc := endpointCandidates_card p.lowerH p.lowerT S h
  have hBc := endpointCandidates_card p.upperH p.upperT S h
  have hCc := rootCandidates_card s L S h
  cases a <;> cases b <;> simp [fieldCandidates]
  · exact hC.trans (Nat.pow_le_pow_left (by omega) 2)
  · exact hC.trans (Nat.pow_le_pow_left (by omega) 2)
  · exact hB.trans (Nat.pow_le_pow_left (by omega) 2)
  · exact hA.trans (Nat.pow_le_pow_left (by omega) 2)
theorem encoded_state_mem (Q S : Finset I) (hQS : Q ⊆ S) (i : FieldIndex H) :
    encoded (state s L p Q) i ∈ fieldCandidates s L p S i := by
  rcases i with ⟨a,b,h⟩
  cases a <;> cases b <;> simp [encoded,fieldCandidates]
  · exact state_D_mem s L p Q S hQS h
  · exact state_C_mem s L p Q S hQS h
  · exact state_B_mem s L p Q S hQS h
  · exact state_A_mem s L p Q S hQS h
def layerStates (S : Finset I) : Finset (State H) := S.powerset.image (state s L p)
theorem layer_state_count [Fintype H] (S : Finset I) :
    (layerStates s L p S).card ≤ (S.card+3)^(8*Fintype.card H) := by
  classical
  have hs : (layerStates s L p S).image encoded ⊆ Fintype.piFinset (fieldCandidates s L p S) := by
    intro x hx
    obtain ⟨st,hst,rfl⟩ := Finset.mem_image.mp hx
    obtain ⟨Q,hQ,rfl⟩ := Finset.mem_image.mp hst
    exact Fintype.mem_piFinset.mpr (fun i => encoded_state_mem s L p Q S
      (Finset.mem_powerset.mp hQ) i)
  have hc := Finset.card_le_card hs
  rw [Finset.card_image_of_injective _ encoded_injective,Fintype.card_piFinset] at hc
  apply hc.trans
  calc
    _ ≤ ∏ i : FieldIndex H, (S.card+3)^2 :=
      Finset.prod_le_prod' (fun i _ => fieldCandidates_count s L p S i)
    _ = _ := by
      rw [Finset.prod_const,Finset.card_univ]
      change ((S.card+3)^2)^Fintype.card (Bool × Bool × H) = _
      rw [Fintype.card_prod,Fintype.card_prod,Fintype.card_bool,← pow_mul]
      congr 1
      ring
end Codes

section Count
variable (w : I → ℝ)
theorem prune_state_injective (Pool : Finset (Record (H:=H))) :
    Set.InjOn Prod.fst (↑(prune Pool) : Set (Record (H:=H))) := by
  intro x hx y hy he
  have hX := Finset.mem_filter.mp hx
  have hY := Finset.mem_filter.mp hy
  exact Prod.ext he (le_antisymm (hY.2 x hX.1 he) (hX.2 y hY.1 he.symm))
theorem run_state_injective (l : List I) :
    Set.InjOn Prod.fst (↑(run s L p w l) : Set (Record (H:=H))) := by
  induction l using List.reverseRecOn with
  | nil =>
    intro x hx y hy _
    have hx' := Finset.mem_singleton.mp hx
    have hy' := Finset.mem_singleton.mp hy
    exact hx'.trans hy'.symm
  | append_singleton l j ih =>
    rw [run_append_single]
    exact prune_state_injective _
theorem sound_state_subset (S : Finset I) (Pool : Finset (Record (H:=H)))
    (h : Sound s L p w S Pool) :
    Pool.image Prod.fst ⊆ layerStates s L p S := by
  intro st hst
  obtain ⟨x,hx,rfl⟩ := Finset.mem_image.mp hst
  obtain ⟨Q,hQ,_,he,_⟩ := h x hx
  exact Finset.mem_image.mpr ⟨Q,Finset.mem_powerset.mpr hQ,he⟩
theorem run_record_count [Fintype H] (l : List I) (g : ℝ) (hnd : l.Nodup)
    (hm : l.Pairwise (fun i j => (s i).m ≤ (s j).m))
    (hstab : ∀ i ∈ l, Stabbed (s i) g) :
    (run s L p w l).card ≤ (l.toFinset.card+3)^(8*Fintype.card H) := by
  have h := run_correct s L p w l g hnd hm hstab
  have hc := Finset.card_le_card (sound_state_subset s L p w _ _ h.1)
  rw [Finset.card_image_of_injOn (run_state_injective s L p w l)] at hc
  exact hc.trans (layer_state_count s L p l.toFinset)
end Count

section Raw
structure RawSeg where
  a : ℝ × ℝ
  b : ℝ × ℝ
def RawSeg.point (r : RawSeg) (t : ℝ) : ℝ × ℝ :=
  ((1-t)*r.a.1+t*r.b.1,(1-t)*r.a.2+t*r.b.2)
def RawSeg.carrier (r : RawSeg) : Set (ℝ × ℝ) :=
  {x | ∃ t : ℝ, 0 ≤ t ∧ t ≤ 1 ∧ r.point t=x}
def RawIntersects (r r' : RawSeg) : Prop := (r.carrier ∩ r'.carrier).Nonempty
def RawClique (r : I → RawSeg) (Q : Finset I) : Prop :=
  ∀ i ∈ Q, ∀ j ∈ Q, i≠j → RawIntersects (r i) (r j)
def shear (c : ℝ) (p : ℝ × ℝ) : ℝ × ℝ := (p.1,p.2+c*p.1)
theorem shear_injective (c : ℝ) : Function.Injective (shear c) := by
  intro p q h
  have h1 := congrArg Prod.fst h
  change p.1=q.1 at h1
  have h2 : p.2+c*p.1=q.2+c*q.1 := congrArg Prod.snd h
  rw [h1] at h2
  exact Prod.ext h1 (by linarith)
def shearRaw (c : ℝ) (r : RawSeg) : RawSeg := ⟨shear c r.a,shear c r.b⟩
theorem shear_raw_point (c : ℝ) (r : RawSeg) (t : ℝ) :
    (shearRaw c r).point t = shear c (r.point t) := by
  apply Prod.ext <;> simp [shearRaw,RawSeg.point,shear] <;> ring
theorem shear_intersection (c : ℝ) (r r' : RawSeg) :
    RawIntersects (shearRaw c r) (shearRaw c r') ↔ RawIntersects r r' := by
  constructor
  · rintro ⟨x,⟨t,ht0,ht1,ht⟩,⟨u,hu0,hu1,hu⟩⟩
    rw [shear_raw_point] at ht hu
    have he := shear_injective c (ht.trans hu.symm)
    exact ⟨r.point t,⟨t,ht0,ht1,rfl⟩,⟨u,hu0,hu1,he.symm⟩⟩
  · rintro ⟨x,⟨t,ht0,ht1,ht⟩,⟨u,hu0,hu1,hu⟩⟩
    exact ⟨shear c x,⟨t,ht0,ht1,by rw [shear_raw_point,ht]⟩,
      ⟨u,hu0,hu1,by rw [shear_raw_point,hu]⟩⟩
def badShears (r : RawSeg) (n : ℕ) : Finset ℕ :=
  (Finset.range (n+1)).filter (fun t => (shear (t:ℝ) r.a).2 = (shear (t:ℝ) r.b).2)
theorem badShears_card (r : RawSeg) (hr : r.a≠r.b) (n : ℕ) :
    (badShears r n).card ≤ 1 := by
  apply Finset.card_le_one_iff.mpr
  intro t u ht hu
  have ht' := (Finset.mem_filter.mp ht).2
  have hu' := (Finset.mem_filter.mp hu).2
  change r.a.2+(t:ℝ)*r.a.1 = r.b.2+(t:ℝ)*r.b.1 at ht'
  change r.a.2+(u:ℝ)*r.a.1 = r.b.2+(u:ℝ)*r.b.1 at hu'
  have hx : r.a.1 ≠ r.b.1 := by
    intro he
    exact hr (Prod.ext he (by rw [he] at ht'; linarith))
  have he : ((t:ℝ)-(u:ℝ))*(r.a.1-r.b.1)=0 := by nlinarith
  have htu := (mul_eq_zero.mp he).resolve_right (sub_ne_zero.mpr hx)
  exact Nat.cast_injective (sub_eq_zero.mp htu)
theorem good_integer_shear (r : I → RawSeg) (S : Finset I) (hr : ∀ i∈S,(r i).a≠(r i).b) :
    ∃ t : ℕ, t ≤ S.card ∧ ∀ i ∈ S, (shear (t:ℝ) (r i).a).2 ≠ (shear (t:ℝ) (r i).b).2 := by
  let B := S.biUnion (fun i => badShears (r i) S.card)
  have hB : B.card ≤ S.card := by
    calc
      _ ≤ ∑ i ∈ S, (badShears (r i) S.card).card := Finset.card_biUnion_le
      _ ≤ ∑ _ ∈ S, 1 := Finset.sum_le_sum (fun i hi => badShears_card (r i) (hr i hi) _)
      _ = _ := by simp
  have hne : (Finset.range (S.card+1) \ B).Nonempty := by
    by_contra hn
    have he := Finset.not_nonempty_iff_eq_empty.mp hn
    have hsub := Finset.sdiff_eq_empty_iff_subset.mp he
    have hc := Finset.card_le_card hsub
    rw [Finset.card_range] at hc
    omega
  obtain ⟨t,ht⟩ := hne
  refine ⟨t,by have h := Finset.mem_range.mp (Finset.mem_sdiff.mp ht).1; omega,?_⟩
  intro i hi hbad
  exact (Finset.mem_sdiff.mp ht).2 (Finset.mem_biUnion.mpr
    ⟨i,hi,Finset.mem_filter.mpr ⟨(Finset.mem_sdiff.mp ht).1,hbad⟩⟩)
def normalized (r : RawSeg) : Seg :=
  { lo := min r.a.2 r.b.2
    hi := max r.a.2 r.b.2
    m := (r.b.1-r.a.1)/(r.b.2-r.a.2)
    b := r.a.1-((r.b.1-r.a.1)/(r.b.2-r.a.2))*r.a.2
    ordered := (min_le_left _ _).trans (le_max_left _ _) }
theorem normalized_a (r : RawSeg) : (normalized r).point r.a.2 = r.a := by
  apply Prod.ext
  · simp [normalized,Seg.point]
  · rfl
theorem normalized_b (r : RawSeg) (h : r.a.2≠r.b.2) :
    (normalized r).point r.b.2 = r.b := by
  apply Prod.ext
  · change (r.b.1-r.a.1)/(r.b.2-r.a.2)*r.b.2 +
      (r.a.1-(r.b.1-r.a.1)/(r.b.2-r.a.2)*r.a.2) = r.b.1
    field_simp [sub_ne_zero.mpr h.symm]
    ring
  · rfl
theorem normalized_lower (r : RawSeg) (h : r.a.2≠r.b.2) :
    (normalized r).lower = if r.a.2 ≤ r.b.2 then r.a else r.b := by
  unfold Seg.lower
  by_cases he : r.a.2 ≤ r.b.2
  · rw [if_pos he]
    change (normalized r).point (min r.a.2 r.b.2) = _
    rw [min_eq_left he,normalized_a]
  · rw [if_neg he]
    change (normalized r).point (min r.a.2 r.b.2) = _
    rw [min_eq_right (le_of_not_ge he),normalized_b r h]
theorem normalized_upper (r : RawSeg) (h : r.a.2≠r.b.2) :
    (normalized r).upper = if r.a.2 ≤ r.b.2 then r.b else r.a := by
  unfold Seg.upper
  by_cases he : r.a.2 ≤ r.b.2
  · rw [if_pos he]
    change (normalized r).point (max r.a.2 r.b.2) = _
    rw [max_eq_right he,normalized_b r h]
  · rw [if_neg he]
    change (normalized r).point (max r.a.2 r.b.2) = _
    rw [max_eq_left (le_of_not_ge he),normalized_a]
theorem normalized_carrier (r : RawSeg) (h : r.a.2≠r.b.2) :
    (normalized r).carrier = r.carrier := by
  let s := normalized r
  have ha : s.m*r.a.2+s.b=r.a.1 := congrArg Prod.fst (normalized_a r)
  have hb : s.m*r.b.2+s.b=r.b.1 := congrArg Prod.fst (normalized_b r h)
  ext x
  constructor
  · rintro ⟨hxlo,hxhi,hx⟩
    change min r.a.2 r.b.2 ≤ x.2 at hxlo
    change x.2 ≤ max r.a.2 r.b.2 at hxhi
    let t := (x.2-r.a.2)/(r.b.2-r.a.2)
    have ht : 0 ≤ t ∧ t ≤ 1 := by
      by_cases he : r.a.2 ≤ r.b.2
      · have hp : 0 < r.b.2-r.a.2 := sub_pos.mpr (lt_of_le_of_ne he h)
        rw [min_eq_left he] at hxlo
        rw [max_eq_right he] at hxhi
        exact ⟨div_nonneg (by linarith) hp.le,(div_le_iff₀ hp).mpr (by linarith)⟩
      · have hn : r.b.2-r.a.2 < 0 := sub_neg.mpr (lt_of_not_ge he)
        rw [min_eq_right (le_of_not_ge he)] at hxlo
        rw [max_eq_left (le_of_not_ge he)] at hxhi
        exact ⟨div_nonneg_of_nonpos (by linarith) hn.le,
          (div_le_iff_of_neg hn).mpr (by linarith)⟩
    refine ⟨t,ht.1,ht.2,?_⟩
    have hy : (1-t)*r.a.2+t*r.b.2=x.2 := by
      unfold t
      field_simp [sub_ne_zero.mpr h.symm]
      ring
    apply Prod.ext
    · change (1-t)*r.a.1+t*r.b.1=x.1
      change x.1=s.m*x.2+s.b at hx
      rw [← ha,← hb,hx,← hy]
      ring
    · exact hy
  · rintro ⟨t,ht0,ht1,rfl⟩
    refine ⟨?_ ,?_ ,?_⟩
    · change min r.a.2 r.b.2 ≤ (1-t)*r.a.2+t*r.b.2
      have ha' := min_le_left r.a.2 r.b.2
      have hb' := min_le_right r.a.2 r.b.2
      nlinarith [mul_le_mul_of_nonneg_left ha' (by linarith : 0≤1-t),
        mul_le_mul_of_nonneg_left hb' ht0]
    · change (1-t)*r.a.2+t*r.b.2 ≤ max r.a.2 r.b.2
      nlinarith [mul_le_mul_of_nonneg_left (le_max_left r.a.2 r.b.2) (by linarith : 0≤1-t),
        mul_le_mul_of_nonneg_left (le_max_right r.a.2 r.b.2) ht0]
    · change (1-t)*r.a.1+t*r.b.1=s.m*((1-t)*r.a.2+t*r.b.2)+s.b
      rw [← ha,← hb]
      ring
theorem normalized_intersects (r r' : RawSeg) (h : r.a.2≠r.b.2) (h' : r'.a.2≠r'.b.2) :
    Intersects (normalized r) (normalized r') ↔ RawIntersects r r' := by
  unfold Intersects RawIntersects
  rw [normalized_carrier r h,normalized_carrier r' h']

def shearLine (c : ℝ) (L : AffLine) : AffLine :=
  ⟨L.ox,L.oy+c*L.ox,L.dx,L.dy+c*L.dx⟩
theorem shear_line_point (c : ℝ) (L : AffLine) (t : ℝ) :
    (shearLine c L).point t = shear c (L.point t) := by
  apply Prod.ext <;> simp [shearLine,AffLine.point,shear] <;> ring
variable (r : I → RawSeg) (Ls : H → AffLine)
structure RawEndpoints where
  aH : I → H
  bH : I → H
  aT : I → ℝ
  bT : I → ℝ
  a_eq : ∀ i, (Ls (aH i)).point (aT i) = (r i).a
  b_eq : ∀ i, (Ls (bH i)).point (bT i) = (r i).b
def normSegs (c : ℝ) : I → Seg := fun i => normalized (shearRaw c (r i))
def normLines (c : ℝ) : H → AffLine := fun h => shearLine c (Ls h)
def normalizeEndpoints (rp : RawEndpoints r Ls) (c : ℝ)
    (h : ∀ i, (shear c (r i).a).2 ≠ (shear c (r i).b).2) :
    Endpoints (normSegs r c) (normLines Ls c) where
  lowerH i := if (shear c (r i).a).2 ≤ (shear c (r i).b).2 then rp.aH i else rp.bH i
  upperH i := if (shear c (r i).a).2 ≤ (shear c (r i).b).2 then rp.bH i else rp.aH i
  lowerT i := if (shear c (r i).a).2 ≤ (shear c (r i).b).2 then rp.aT i else rp.bT i
  upperT i := if (shear c (r i).a).2 ≤ (shear c (r i).b).2 then rp.bT i else rp.aT i
  lower_eq i := by
    rw [normSegs,normalized_lower _ (h i)]
    change (shearLine c (Ls (if (shear c (r i).a).2 ≤ (shear c (r i).b).2
      then rp.aH i else rp.bH i))).point
      (if (shear c (r i).a).2 ≤ (shear c (r i).b).2 then rp.aT i else rp.bT i) =
      if (shear c (r i).a).2 ≤ (shear c (r i).b).2 then shear c (r i).a else shear c (r i).b
    split
    next he => simp only [shear_line_point,rp.a_eq]
    next he => simp only [shear_line_point,rp.b_eq]
  upper_eq i := by
    rw [normSegs,normalized_upper _ (h i)]
    change (shearLine c (Ls (if (shear c (r i).a).2 ≤ (shear c (r i).b).2
      then rp.bH i else rp.aH i))).point
      (if (shear c (r i).a).2 ≤ (shear c (r i).b).2 then rp.bT i else rp.aT i) =
      if (shear c (r i).a).2 ≤ (shear c (r i).b).2 then shear c (r i).b else shear c (r i).a
    split
    next he => simp only [shear_line_point,rp.b_eq]
    next he => simp only [shear_line_point,rp.a_eq]
theorem norm_clique_equiv (c : ℝ)
    (h : ∀ i, (shear c (r i).a).2 ≠ (shear c (r i).b).2) (Q : Finset I) :
    Clique (normSegs r c) Q ↔ RawClique r Q := by
  constructor <;> intro hQ i hi j hj hne
  · exact (shear_intersection c _ _).mp
      ((normalized_intersects _ _ (h i) (h j)).mp (hQ i hi j hj hne))
  · exact (normalized_intersects _ _ (h i) (h j)).mpr
      ((shear_intersection c _ _).mpr (hQ i hi j hj hne))
theorem raw_nonpoint_optimum [Fintype I] (rp : RawEndpoints r Ls) (w : I → ℝ)
    (hr : ∀ i, (r i).a ≠ (r i).b) :
    ∃ t : ℕ, t ≤ Fintype.card I ∧
      ∃ hGood : ∀ i, (shear (t:ℝ) (r i).a).2 ≠ (shear (t:ℝ) (r i).b).2,
      ∃ rec ∈ globalPool (normSegs r (t:ℝ)) (normLines Ls (t:ℝ))
        (normalizeEndpoints r Ls rp (t:ℝ) hGood) w Finset.univ,
      ∃ Q : Finset I, RawClique r Q ∧ total w Q=rec.2 ∧
        ∀ R : Finset I, RawClique r R → total w R ≤ total w Q := by
  obtain ⟨t,ht,hh⟩ := good_integer_shear r Finset.univ (fun i _ => hr i)
  have hGood : ∀ i, (shear (t:ℝ) (r i).a).2 ≠ (shear (t:ℝ) (r i).b).2 :=
    fun i => hh i (Finset.mem_univ _)
  obtain ⟨rec,hrec,Q,_,hQ,hW,hmax⟩ := exact_global_optimum (normSegs r (t:ℝ)) (normLines Ls (t:ℝ))
    (normalizeEndpoints r Ls rp (t:ℝ) hGood) w Finset.univ
  exact ⟨t,by simpa using ht,hGood,rec,hrec,Q,(norm_clique_equiv r _ hGood Q).mp hQ,hW,
    fun R hR => hmax R (Finset.subset_univ _) ((norm_clique_equiv r _ hGood R).mpr hR)⟩
theorem raw_point_carrier (r : RawSeg) (h : r.a=r.b) :
    r.carrier = {r.a} := by
  ext x
  constructor
  · rintro ⟨t,_,_,rfl⟩
    apply Set.mem_singleton_iff.mpr
    apply Prod.ext <;> simp [RawSeg.point,h] <;> ring
  · rintro hx
    have he := Set.mem_singleton_iff.mp hx
    subst x
    exact ⟨0,by norm_num,by norm_num,by simp [RawSeg.point]⟩
def pointScan (S : Finset I) (i : I) : Finset I :=
  S.filter (fun j => (r i).a ∈ (r j).carrier)
theorem pointScan_clique (S : Finset I) (i : I) : RawClique r (pointScan r S i) := by
  intro j hj k hk _
  exact ⟨(r i).a,(Finset.mem_filter.mp hj).2,(Finset.mem_filter.mp hk).2⟩
theorem pointScan_maximal (S Q : Finset I) (i : I) (w : I → ℝ)
    (hi : i ∈ Q) (hp : (r i).a=(r i).b) (hQS : Q ⊆ S) (hQ : RawClique r Q)
    (hw : ∀ j∈S,0≤w j) :
    Q ⊆ pointScan r S i ∧ total w Q ≤ total w (pointScan r S i) := by
  have hsub : Q ⊆ pointScan r S i := by
    intro j hj
    refine Finset.mem_filter.mpr ⟨hQS hj,?_⟩
    by_cases he : i=j
    · subst j
      rw [raw_point_carrier _ hp]
      exact Set.mem_singleton _
    · obtain ⟨x,hx,hxj⟩ := hQ i hi j hj he
      rw [raw_point_carrier _ hp] at hx
      simpa using (Set.mem_singleton_iff.mp hx) ▸ hxj
  exact ⟨hsub,Finset.sum_le_sum_of_subset_of_nonneg hsub
    (fun j hj _ => hw j (Finset.mem_filter.mp hj).1)⟩

abbrev Nonpoint := {i : I // (r i).a≠(r i).b}
def restrictedRaw (r : I → RawSeg) : Nonpoint r → RawSeg := fun i => r i.val
def restrictedEndpoint (rp : RawEndpoints r Ls) : RawEndpoints (restrictedRaw r) Ls where
  aH i := rp.aH i.val
  bH i := rp.bH i.val
  aT i := rp.aT i.val
  bT i := rp.bT i.val
  a_eq i := rp.a_eq i.val
  b_eq i := rp.b_eq i.val
theorem nonpoint_image_clique (Q : Finset (Nonpoint r)) :
    RawClique (restrictedRaw r) Q → RawClique r (Q.image Subtype.val) := by
  intro h i hi j hj hne
  obtain ⟨i',hi',rfl⟩ := Finset.mem_image.mp hi
  obtain ⟨j',hj',rfl⟩ := Finset.mem_image.mp hj
  exact h i' hi' j' hj' (fun he => hne (congrArg Subtype.val he))
theorem nonpoint_image_weight (w : I → ℝ) (Q : Finset (Nonpoint r)) :
    total w (Q.image Subtype.val) = total (fun i : Nonpoint r => w i.val) Q := by
  unfold total
  rw [Finset.sum_image (fun x _ y _ h => Subtype.ext h)]
theorem actual_nonpoint_subproblem [Fintype I] (rp : RawEndpoints r Ls) (w : I → ℝ) :
    ∃ Q : Finset I, RawClique r Q ∧ (∀ i ∈ Q,(r i).a≠(r i).b) ∧
      ∀ R : Finset I, RawClique r R → (∀ i∈R,(r i).a≠(r i).b) → total w R ≤ total w Q := by
  classical
  obtain ⟨t,ht,hGood,rec,hrec,Q,hQ,hwt,hmax⟩ :=
    raw_nonpoint_optimum (restrictedRaw r) Ls (restrictedEndpoint r Ls rp)
      (fun i : Nonpoint r => w i.val) (fun i => i.property)
  refine ⟨Q.image Subtype.val,nonpoint_image_clique r Q hQ,?_ ,?_⟩
  · intro i hi
    obtain ⟨j,_,rfl⟩ := Finset.mem_image.mp hi
    exact j.property
  · intro R hR hnp
    let R' : Finset (Nonpoint r) := Finset.univ.filter (fun i => i.val ∈ R)
    have hR' : R'.image Subtype.val = R := by
      ext i
      constructor
      · rintro hi
        obtain ⟨j,hj,rfl⟩ := Finset.mem_image.mp hi
        exact (Finset.mem_filter.mp hj).2
      · intro hi
        exact Finset.mem_image.mpr ⟨⟨i,hnp i hi⟩,Finset.mem_filter.mpr
          ⟨Finset.mem_univ _,hi⟩,rfl⟩
    have hRc : RawClique (restrictedRaw r) R' := by
      intro i hi j hj hne
      exact hR i.val (Finset.mem_filter.mp hi).2 j.val (Finset.mem_filter.mp hj).2
        (fun he => hne (Subtype.ext he))
    rw [← hR',nonpoint_image_weight r w R',nonpoint_image_weight r w Q]
    exact hmax R' hRc
def pointCandidates [Fintype I] : Finset (Finset I) :=
  (Finset.univ.filter (fun i : I => (r i).a=(r i).b)).image (pointScan r Finset.univ)
theorem general_raw_optimum [Fintype I] (rp : RawEndpoints r Ls) (w : I → ℝ) (hw : ∀ i, 0≤w i) :
    ∃ Q₀ : Finset I, RawClique r Q₀ ∧ (∀ i ∈ Q₀, (r i).a≠(r i).b) ∧
      (∀ R : Finset I, RawClique r R → (∀ i∈R,(r i).a≠(r i).b) → total w R ≤ total w Q₀) ∧
      ∃ Q ∈ insert Q₀ (pointCandidates r), RawClique r Q ∧
        (∀ R : Finset I, RawClique r R → total w R ≤ total w Q) := by
  classical
  obtain ⟨Q₀,hQ₀,hNP,hmax⟩ := actual_nonpoint_subproblem r Ls rp w
  obtain ⟨Q,hQ,hM⟩ := Finset.exists_max_image (insert Q₀ (pointCandidates r))
    (total w) ⟨Q₀,Finset.mem_insert_self _ _⟩
  refine ⟨Q₀,hQ₀,hNP,hmax,Q,hQ,?_ ,?_⟩
  · rcases Finset.mem_insert.mp hQ with rfl | hQ'
    · exact hQ₀
    · obtain ⟨i,_,rfl⟩ := Finset.mem_image.mp hQ'
      exact pointScan_clique r _ i
  · intro R hR
    by_cases h : ∀ i∈R,(r i).a≠(r i).b
    · exact (hmax R hR h).trans (hM Q₀ (Finset.mem_insert_self _ _))
    · push Not at h
      obtain ⟨i,hi,hp⟩ := h
      have hS := pointScan_maximal r Finset.univ R i w hi hp (Finset.subset_univ _) hR (fun i _ => hw i)
      have hcan : pointScan r Finset.univ i ∈ pointCandidates r :=
        Finset.mem_image.mpr ⟨i,Finset.mem_filter.mpr ⟨Finset.mem_univ _,hp⟩,rfl⟩
      exact hS.2.trans (hM _ (Finset.mem_insert_of_mem hcan))
end Raw
end SlopeClique

#print axioms SlopeClique.intersects_symm
#print axioms SlopeClique.actual_pair_test
#print axioms SlopeClique.clique_has_stabbing
#print axioms SlopeClique.clique_insert
#print axioms SlopeClique.subset_hull
#print axioms SlopeClique.hull_mono
#print axioms SlopeClique.hull_empty
#print axioms SlopeClique.hull_idempotent
#print axioms SlopeClique.hull_union
#print axioms SlopeClique.hull_nonneg_iff
#print axioms SlopeClique.hull_nonpos_iff
#print axioms SlopeClique.finite_hull_eq
#print axioms SlopeClique.finite_extrema_test
#print axioms SlopeClique.f_onLine
#print axioms SlopeClique.lower_endpoint_test
#print axioms SlopeClique.upper_endpoint_test
#print axioms SlopeClique.admissible_iff_sign
#print axioms SlopeClique.admissible_iff_intersects
#print axioms SlopeClique.state_update_exact
#print axioms SlopeClique.state_empty
#print axioms SlopeClique.state_future_equivalence
#print axioms SlopeClique.clique_subset
#print axioms SlopeClique.prune_dominates
#print axioms SlopeClique.prune_invariant
#print axioms SlopeClique.transition_sound
#print axioms SlopeClique.transition_complete
#print axioms SlopeClique.step_invariant
#print axioms SlopeClique.initial_invariant
#print axioms SlopeClique.final_optimum
#print axioms SlopeClique.run_append_single
#print axioms SlopeClique.run_correct
#print axioms SlopeClique.sorted_mem
#print axioms SlopeClique.sorted_correct
#print axioms SlopeClique.atLevel_invariant
#print axioms SlopeClique.global_invariant
#print axioms SlopeClique.exact_global_optimum
#print axioms SlopeClique.none_mem_bounds
#print axioms SlopeClique.some_mem_bounds
#print axioms SlopeClique.decode_mem_intervals
#print axioms SlopeClique.empty_mem_intervals
#print axioms SlopeClique.univ_mem_intervals
#print axioms SlopeClique.maxLower_mem
#print axioms SlopeClique.minUpper_mem
#print axioms SlopeClique.decode_inter
#print axioms SlopeClique.intervals_inter
#print axioms SlopeClique.halfspace_interval
#print axioms SlopeClique.halfspaces_interval
#print axioms SlopeClique.hull_interval_of_subset
#print axioms SlopeClique.bounds_card_le
#print axioms SlopeClique.intervals_card_le
#print axioms SlopeClique.endpointCandidates_card
#print axioms SlopeClique.rootCandidates_card
#print axioms SlopeClique.endpoints_mono
#print axioms SlopeClique.lowerValues_as_finset
#print axioms SlopeClique.upperValues_as_finset
#print axioms SlopeClique.state_A_mem
#print axioms SlopeClique.state_B_mem
#print axioms SlopeClique.root_mem
#print axioms SlopeClique.state_C_mem
#print axioms SlopeClique.state_D_mem
#print axioms SlopeClique.encoded_injective
#print axioms SlopeClique.fieldCandidates_count
#print axioms SlopeClique.encoded_state_mem
#print axioms SlopeClique.layer_state_count
#print axioms SlopeClique.prune_state_injective
#print axioms SlopeClique.run_state_injective
#print axioms SlopeClique.sound_state_subset
#print axioms SlopeClique.run_record_count
#print axioms SlopeClique.shear_injective
#print axioms SlopeClique.shear_raw_point
#print axioms SlopeClique.shear_intersection
#print axioms SlopeClique.badShears_card
#print axioms SlopeClique.good_integer_shear
#print axioms SlopeClique.normalized_a
#print axioms SlopeClique.normalized_b
#print axioms SlopeClique.normalized_lower
#print axioms SlopeClique.normalized_upper
#print axioms SlopeClique.normalized_carrier
#print axioms SlopeClique.normalized_intersects
#print axioms SlopeClique.shear_line_point
#print axioms SlopeClique.norm_clique_equiv
#print axioms SlopeClique.raw_nonpoint_optimum
#print axioms SlopeClique.raw_point_carrier
#print axioms SlopeClique.pointScan_clique
#print axioms SlopeClique.pointScan_maximal
#print axioms SlopeClique.nonpoint_image_clique
#print axioms SlopeClique.nonpoint_image_weight
#print axioms SlopeClique.actual_nonpoint_subproblem
#print axioms SlopeClique.general_raw_optimum
