-- Actual finite all-start deterministic Wheeler graph gap laminarity, linear state bound,
-- exact distinct-word matrix count and shared integer Cayley-Hamilton recurrence.
-- Source algorithmic arithmetic complexity and prior art remain prose.
import Mathlib.Data.Fin.SuccPred
import Mathlib.Data.Finset.Max
import Mathlib.Data.Fintype.Powerset
import Mathlib.Data.List.TakeDrop
import Mathlib.LinearAlgebra.Matrix.Charpoly.Coeff
import Lean.Elab.Tactic.Omega
open scoped BigOperators Matrix
noncomputable section
namespace WheelerGap

variable {V A : Type*} [Fintype V] [LinearOrder V] [LinearOrder A]

def Incoming (E : V → A → V → Prop) (v : V) : Prop := ∃ u a, E u a v

structure Wheeler (E : V → A → V → Prop) : Prop where
  source_first : ∀ x y, ¬Incoming E x → Incoming E y → x < y
  label_order : ∀ {u u' v v' a a'}, E u a v → E u' a' v' → a<a' → v<v'
  monotone : ∀ {u u' v v' a}, E u a v → E u' a v' → u<u' → v≤v'
  deterministic : ∀ {u v v' a}, E u a v → E u a v' → v=v'

def Interval (I : Finset V) : Prop :=
  ∀ x∈I, ∀ y∈I, ∀ z, x≤z → z≤y → z∈I

def image (E : V → A → V → Prop) (I : Finset V) (a : A) : Finset V := by
  classical
  exact Finset.univ.filter fun v => ∃ u∈I, E u a v

omit [LinearOrder V] [LinearOrder A] in theorem mem_image (E : V → A → V → Prop) (I : Finset V) (a : A) (v : V) :
    v∈image E I a ↔ ∃ u∈I, E u a v := by
  classical
  simp [image]

omit [LinearOrder V] [LinearOrder A] in theorem image_mono (E : V → A → V → Prop) (a : A) {I J : Finset V} (h : I⊆J) :
    image E I a ⊆ image E J a := by
  intro v hv
  obtain ⟨u,hu,he⟩ := (mem_image E I a v).mp hv
  exact (mem_image E J a v).mpr ⟨u,h hu,he⟩

omit [Fintype V] in theorem Wheeler.same_target_label {E : V → A → V → Prop} (h : Wheeler E)
    {u u' v a a'} (he : E u a v) (he' : E u' a' v) : a=a' := by
  rcases lt_trichotomy a a' with hl|heq|hr
  · exact False.elim ((lt_irrefl v) (h.label_order he he' hl))
  · exact heq
  · exact False.elim ((lt_irrefl v) (h.label_order he' he hr))

omit [Fintype V] in theorem Wheeler.le_source_le_target {E : V → A → V → Prop} (h : Wheeler E)
    {u u' v v' a} (he : E u a v) (he' : E u' a v') (hu : u≤u') : v≤v' := by
  rcases lt_or_eq_of_le hu with hu | hEq
  · exact h.monotone he he' hu
  · subst u'; exact (h.deterministic he he').le

omit [Fintype V] in theorem Wheeler.strict_reverse {E : V → A → V → Prop} (h : Wheeler E)
    {u u' v v' a} (he : E u a v) (he' : E u' a v') (hv : v<v') : u<u' := by
  by_contra! hn
  exact (not_le_of_gt hv) (h.le_source_le_target he' he hn)

theorem Wheeler.image_interval {E : V → A → V → Prop} (h : Wheeler E)
    (I : Finset V) (hI : Interval I) (a : A) : Interval (image E I a) := by
  intro x hx y hy z hxz hzy
  rcases lt_or_eq_of_le hxz with hxz|rfl
  · rcases lt_or_eq_of_le hzy with hzy|rfl
    · obtain ⟨u,hu,he⟩ := (mem_image E I a x).mp hx
      obtain ⟨u',hu',he'⟩ := (mem_image E I a y).mp hy
      have hin : Incoming E z := by
        by_contra hz
        exact (not_lt_of_ge hxz.le) (h.source_first z x hz ⟨u,a,he⟩)
      obtain ⟨w,b,hw⟩ := hin
      have hba : b=a := by
        rcases lt_trichotomy b a with hb|hb|hb
        · exact False.elim ((not_lt_of_ge hxz.le) (h.label_order hw he hb))
        · exact hb
        · exact False.elim ((not_lt_of_ge hzy.le) (h.label_order he' hw hb))
      subst b
      have hlu := h.strict_reverse he hw hxz
      have hru := h.strict_reverse hw he' hzy
      exact (mem_image E I a z).mpr ⟨w,hI u hu u' hu' w hlu.le hru.le,hw⟩
    · exact hy
  · exact hx

/-- Words here are read in reverse (colex) order: cons appends the final chronological label.
Every word is allowed to start from every vertex. -/
def reach (E : V → A → V → Prop) : List A → Finset V
  | [] => Finset.univ
  | a::w => image E (reach E w) a

theorem Wheeler.reach_interval {E : V → A → V → Prop} (h : Wheeler E) (w : List A) :
    Interval (reach E w) := by
  induction w with
  | nil => intro x hx y hy z h1 h2; exact Finset.mem_univ z
  | cons a w ih => exact h.image_interval _ ih _

omit [LinearOrder V] [LinearOrder A] in theorem reach_append_subset (E : V → A → V → Prop) (u w : List A) :
    reach E (u++w) ⊆ reach E u := by
  induction u with
  | nil => exact Finset.subset_univ _
  | cons a u ih => exact image_mono E a ih

def Before (I J : Finset V) : Prop := ∀ x∈I, ∀ y∈J, x≤y

theorem Wheeler.image_before_different {E : V → A → V → Prop} (h : Wheeler E)
    (I J : Finset V) {a b : A} (hab : a<b) :
    Before (image E I a) (image E J b) := by
  intro x hx y hy
  obtain ⟨u,hu,he⟩ := (mem_image E I a x).mp hx
  obtain ⟨v,hv,he'⟩ := (mem_image E J b y).mp hy
  exact (h.label_order he he' hab).le

theorem Wheeler.image_before_same {E : V → A → V → Prop} (h : Wheeler E)
    (I J : Finset V) (a : A) (hIJ : Before I J) :
    Before (image E I a) (image E J a) := by
  intro x hx y hy
  obtain ⟨u,hu,he⟩ := (mem_image E I a x).mp hx
  obtain ⟨v,hv,he'⟩ := (mem_image E J a y).mp hy
  exact h.le_source_le_target he he' (hIJ _ hu _ hv)

theorem Wheeler.equal_length_ordered {E : V → A → V → Prop} (h : Wheeler E)
    (u v : List A) (hlen : u.length=v.length) (hne : u≠v) :
    Before (reach E u) (reach E v) ∨ Before (reach E v) (reach E u) := by
  induction u generalizing v with
  | nil => cases v <;> simp_all
  | cons a u ih =>
    cases v with
    | nil => simp at hlen
    | cons b v =>
      rcases lt_trichotomy a b with hab | hab | hab
      · exact Or.inl (h.image_before_different _ _ hab)
      · subst b
        have hl : u.length=v.length := by simpa using hlen
        have hn : u≠v := by intro hh; subst v; exact hne rfl
        rcases ih v hl hn with h'|h'
        · exact Or.inl (h.image_before_same _ _ _ h')
        · exact Or.inr (h.image_before_same _ _ _ h')
      · exact Or.inr (h.image_before_different _ _ hab)

omit [Fintype V] in theorem Before.inter_subsingleton {I J : Finset V} (h : Before I J) :
    ∀ x∈I∩J, ∀ y∈I∩J, x=y := by
  intro x hx y hy
  exact le_antisymm (h x (Finset.mem_inter.mp hx).1 y (Finset.mem_inter.mp hy).2)
    (h y (Finset.mem_inter.mp hy).1 x (Finset.mem_inter.mp hx).2)

theorem Wheeler.equal_length_inter_subsingleton {E : V → A → V → Prop} (h : Wheeler E)
    (u v : List A) (hlen : u.length=v.length) (hne : u≠v) :
    ∀ x∈reach E u∩reach E v, ∀ y∈reach E u∩reach E v, x=y := by
  rcases h.equal_length_ordered u v hlen hne with hh|hh
  · exact hh.inter_subsingleton
  · rw [Finset.inter_comm]
    exact hh.inter_subsingleton

section Gaps

def gaps {n : ℕ} (I : Finset (Fin (n+1))) : Finset (Fin n) :=
  Finset.univ.filter (fun g : Fin n => g.castSucc∈I ∧ g.succ∈I)

theorem mem_gaps {n : ℕ} (I : Finset (Fin (n+1))) (g : Fin n) :
    g∈gaps I ↔ g.castSucc∈I ∧ g.succ∈I := by simp [gaps]

theorem gaps_mono {n : ℕ} {I J : Finset (Fin (n+1))} (h : I⊆J) : gaps I⊆gaps J := by
  intro g hg
  obtain ⟨h₁,h₂⟩ := (mem_gaps I g).mp hg
  exact (mem_gaps J g).mpr ⟨h h₁,h h₂⟩

theorem gaps_interval {n : ℕ} {I : Finset (Fin (n+1))} (h : Interval I) :
    Interval (gaps I) := by
  intro x hx y hy z hxz hzy
  obtain ⟨hx1,hx2⟩ := (mem_gaps I x).mp hx
  obtain ⟨hy1,hy2⟩ := (mem_gaps I y).mp hy
  refine (mem_gaps I z).mpr ⟨?_,?_⟩
  · exact h _ hx1 _ hy1 _ (Fin.castSucc_le_castSucc_iff.mpr hxz) (Fin.castSucc_le_castSucc_iff.mpr hzy)
  · exact h _ hx2 _ hy2 _ (Fin.succ_le_succ_iff.mpr hxz) (Fin.succ_le_succ_iff.mpr hzy)

theorem gaps_disjoint_of_inter_subsingleton {n : ℕ} {I J : Finset (Fin (n+1))}
    (h : ∀ x∈I∩J, ∀ y∈I∩J, x=y) : Disjoint (gaps I) (gaps J) := by
  rw [Finset.disjoint_left]
  intro g hg hg'
  obtain ⟨h₁,h₂⟩ := (mem_gaps I g).mp hg
  obtain ⟨h₃,h₄⟩ := (mem_gaps J g).mp hg'
  have hh := h g.castSucc (Finset.mem_inter.mpr ⟨h₁,h₃⟩) g.succ (Finset.mem_inter.mpr ⟨h₂,h₄⟩)
  have he := congrArg Fin.val hh
  simp at he

def LaminarPair {γ : Type*} [DecidableEq γ] (I J : Finset γ) : Prop :=
  Disjoint I J ∨ I⊆J ∨ J⊆I

theorem LaminarPair.symm {γ : Type*} [DecidableEq γ] {I J : Finset γ} (h : LaminarPair I J) :
    LaminarPair J I := by
  rcases h with hh|hh|hh
  · exact Or.inl hh.symm
  · exact Or.inr (Or.inr hh)
  · exact Or.inr (Or.inl hh)

theorem Wheeler.reach_gap_laminar {n : ℕ} {E : Fin (n+1) → A → Fin (n+1) → Prop}
    (h : Wheeler E) (u v : List A) : LaminarPair (gaps (reach E u)) (gaps (reach E v)) := by
  have main : ∀ (u v : List A), u.length≤v.length →
      LaminarPair (gaps (reach E u)) (gaps (reach E v)) := by
    intro u v hl
    let z := v.take u.length
    have hz : z.length=u.length := by simp [z, min_eq_left hl]
    have hsub : reach E v⊆reach E z := by
      have hh := reach_append_subset E z (v.drop u.length)
      rw [show z++v.drop u.length=v by simp [z]] at hh
      exact hh
    by_cases he : u=z
    · rw [←he] at hsub
      exact Or.inr (Or.inr (gaps_mono hsub))
    · have hd := gaps_disjoint_of_inter_subsingleton (h.equal_length_inter_subsingleton u z hz.symm he)
      exact Or.inl (hd.mono_right (gaps_mono hsub))
  rcases le_total u.length v.length with hl|hl
  · exact main u v hl
  · exact (main v u hl).symm

theorem exists_other_of_card_gt_one {γ : Type*} [DecidableEq γ] (I : Finset γ)
    (h : 1<I.card) (x : γ) : ∃ y∈I, y≠x := by
  obtain ⟨a,ha,b,hb,hab⟩ := Finset.one_lt_card.mp h
  by_cases he : a=x
  · exact ⟨b,hb,by intro hb'; exact hab (he.trans hb'.symm)⟩
  · exact ⟨a,ha,he⟩

theorem covered_by_gap {n : ℕ} (I : Finset (Fin (n+1))) (hI : Interval I)
    (hcard : 1<I.card) (x : Fin (n+1)) (hx : x∈I) :
    ∃ g∈gaps I, x=g.castSucc ∨ x=g.succ := by
  obtain ⟨y,hy,hne⟩ := exists_other_of_card_gt_one I hcard x
  rcases lt_or_gt_of_ne hne with hyx|hxy
  · let g : Fin n := ⟨x.val-1, by omega⟩
    have he : g.succ=x := by ext; simp [g]; omega
    refine ⟨g,(mem_gaps I g).mpr ⟨?_,he.symm ▸ hx⟩,Or.inr he.symm⟩
    exact hI _ hy _ hx _ (by change y.val≤x.val-1; omega) (by change x.val-1≤x.val; omega)
  · let g : Fin n := ⟨x.val,by omega⟩
    have he : g.castSucc=x := by ext; rfl
    refine ⟨g,(mem_gaps I g).mpr ⟨he.symm ▸ hx,?_⟩,Or.inl he.symm⟩
    exact hI _ hx _ hy _ (by change x.val≤x.val+1; omega) (by change x.val+1≤y.val; omega)

theorem gaps_nonempty {n : ℕ} (I : Finset (Fin (n+1))) (hI : Interval I)
    (hcard : 1<I.card) : (gaps I).Nonempty := by
  have hne : I.Nonempty := Finset.card_pos.mp (by omega)
  obtain ⟨x,hx⟩ := hne
  obtain ⟨g,hg,_⟩ := covered_by_gap I hI hcard x hx
  exact ⟨g,hg⟩

theorem gaps_injective_nontrivial {n : ℕ} (I J : Finset (Fin (n+1)))
    (hI : Interval I) (hJ : Interval J) (hcI : 1<I.card) (hcJ : 1<J.card)
    (he : gaps I=gaps J) : I=J := by
  apply Finset.Subset.antisymm
  · intro x hx
    obtain ⟨g,hg,hxg⟩ := covered_by_gap I hI hcI x hx
    rw [he] at hg
    obtain ⟨hg1,hg2⟩ := (mem_gaps J g).mp hg
    rcases hxg with rfl|rfl
    · exact hg1
    · exact hg2
  · intro x hx
    obtain ⟨g,hg,hxg⟩ := covered_by_gap J hJ hcJ x hx
    rw [←he] at hg
    obtain ⟨hg1,hg2⟩ := (mem_gaps I g).mp hg
    rcases hxg with rfl|rfl
    · exact hg1
    · exact hg2

end Gaps

section LaminarIntervals

def LaminarIntervals {q : ℕ} (F : Finset (Finset (Fin (q+1)))) : Prop :=
  (∀ I∈F, I.Nonempty ∧ Interval I) ∧ (∀ I∈F, ∀ J∈F, LaminarPair I J)

theorem singleton_interval {q : ℕ} (x : Fin (q+1)) : Interval ({x} : Finset (Fin (q+1))) := by
  intro a ha b hb z haz hzb
  simp only [Finset.mem_singleton] at ha hb ⊢
  subst a b
  exact le_antisymm hzb haz

theorem exists_private_gap {q : ℕ} (F : Finset (Finset (Fin (q+1)))) (hF : LaminarIntervals F)
    (I : Finset (Fin (q+1))) (hI : I∈F) (hc : 1<I.card) :
    ∃ g∈gaps I, ∀ J∈F, J⊂I → g∉gaps J := by
  classical
  have hne := (hF.1 I hI).1
  have hconv := (hF.1 I hI).2
  let l := I.min' hne
  have hl : l∈I := Finset.min'_mem I hne
  have hsingle : ({l}:Finset (Fin (q+1))) ⊂ I := by
    apply Finset.ssubset_iff_subset_ne.mpr
    refine ⟨Finset.singleton_subset_iff.mpr hl,?_⟩
    intro he
    rw [←he,Finset.card_singleton] at hc
    omega
  let C := insert ({l}:Finset (Fin (q+1))) (F.filter (fun J => J⊂I ∧ l∈J))
  have hC : C.Nonempty := ⟨{l},Finset.mem_insert_self _ _⟩
  obtain ⟨J,hJ,hmax⟩ := Finset.exists_max_image C Finset.card hC
  have hJinfo : J⊂I ∧ l∈J ∧ Interval J ∧ (J={l} ∨ J∈F) := by
    rcases Finset.mem_insert.mp hJ with he|he
    · subst J
      exact ⟨hsingle,Finset.mem_singleton_self _,singleton_interval l,Or.inl rfl⟩
    · obtain ⟨hFJ,hprop⟩ := Finset.mem_filter.mp he
      exact ⟨hprop.1,hprop.2,(hF.1 J hFJ).2,Or.inr hFJ⟩
  have hJne : J.Nonempty := ⟨l,hJinfo.2.1⟩
  let r := J.max' hJne
  let R := I.max' hne
  have hr : r∈J := Finset.max'_mem J hJne
  have hrI := hJinfo.1.1 hr
  have hlt : r<R := by
    have hle : r≤R := Finset.le_max' I r hrI
    by_contra! h
    have he : r=R := le_antisymm hle h
    have hsub : I⊆J := by
      intro x hx
      have hlx : l≤x := Finset.min'_le I x hx
      have hxR : x≤R := Finset.le_max' I x hx
      exact hJinfo.2.2.1 l hJinfo.2.1 r hr x hlx (he.symm ▸ hxR)
    exact (Finset.ssubset_iff_subset_ne.mp hJinfo.1).2 (Finset.Subset.antisymm hJinfo.1.1 hsub)
  let g : Fin q := ⟨r.val,by omega⟩
  have hr_eq : g.castSucc=r := by ext; rfl
  have hgr : r<g.succ := by change r.val<r.val+1; omega
  have hgR : g.succ≤R := by change r.val+1≤R.val; omega
  have hgI : g∈gaps I := (mem_gaps I g).mpr ⟨hr_eq.symm ▸ hrI,hconv r hrI R (Finset.max'_mem I hne) _ hgr.le hgR⟩
  refine ⟨g,hgI,?_⟩
  intro K hK hKproper hgK
  obtain ⟨hk1,hk2⟩ := (mem_gaps K g).mp hgK
  rw [hr_eq] at hk1
  have hsub : J⊆K := by
    rcases hJinfo.2.2.2 with he | hJF
    · rw [he]
      rw [he,Finset.mem_singleton] at hr
      exact Finset.singleton_subset_iff.mpr (hr ▸ hk1)
    · rcases hF.2 J hJF K hK with hdis | hsub | hsub
      · exact False.elim (Finset.disjoint_left.mp hdis hr hk1)
      · exact hsub
      · have hh := hsub hk2
        exact False.elim (not_le_of_gt hgr (Finset.le_max' J _ hh))
  have hKL : l∈K := hsub hJinfo.2.1
  have hKC : K∈C := Finset.mem_insert_of_mem (Finset.mem_filter.mpr ⟨hK,hKproper,hKL⟩)
  have hcard : J.card<K.card := by
    apply Finset.card_lt_card
    apply Finset.ssubset_iff_subset_ne.mpr
    refine ⟨hsub,?_⟩
    intro he
    rw [←he] at hk2
    exact not_le_of_gt hgr (Finset.le_max' J _ hk2)
  exact (not_lt_of_ge (hmax K hKC)) hcard

theorem laminar_interval_card {q : ℕ} (F : Finset (Finset (Fin (q+1)))) (hF : LaminarIntervals F) :
    F.card ≤ 2*q+1 := by
  classical
  let T := F.filter (fun I => 1<I.card)
  let S := F.filter (fun I => I.card=1)
  have hpart : F=S∪T := by
    ext I
    constructor
    · intro hI
      have hpos : 0<I.card := Finset.card_pos.mpr (hF.1 I hI).1
      by_cases h : I.card=1
      · exact Finset.mem_union_left _ (Finset.mem_filter.mpr ⟨hI,h⟩)
      · exact Finset.mem_union_right _ (Finset.mem_filter.mpr ⟨hI,by omega⟩)
    · intro h
      rcases Finset.mem_union.mp h with h|h <;> exact (Finset.mem_filter.mp h).1
  have hdis : Disjoint S T := by
    rw [Finset.disjoint_left]
    intro I hS hT
    have hh := (Finset.mem_filter.mp hS).2
    have hh' := (Finset.mem_filter.mp hT).2
    omega
  have hS : S.card≤q+1 := by
    have hsub : S⊆(Finset.univ : Finset (Fin (q+1))).image (fun x => ({x}:Finset (Fin (q+1)))) := by
      intro I hI
      obtain ⟨x,hx⟩ := Finset.card_eq_one.mp (Finset.mem_filter.mp hI).2
      exact Finset.mem_image.mpr ⟨x,Finset.mem_univ _,hx.symm⟩
    exact (Finset.card_le_card hsub).trans (by simpa using Finset.card_image_le (s:=(Finset.univ : Finset (Fin (q+1)))) (f:=fun x => ({x}:Finset (Fin (q+1)))))
  have hex (I : T) := exists_private_gap F hF I.val (Finset.mem_filter.mp I.prop).1 (Finset.mem_filter.mp I.prop).2
  let f : T → Fin q := fun I => Classical.choose (hex I)
  have hf (I : T) := Classical.choose_spec (hex I)
  have hinj : Function.Injective f := by
    intro I J he
    have hI : I.val∈F := (Finset.mem_filter.mp I.prop).1
    have hJ : J.val∈F := (Finset.mem_filter.mp J.prop).1
    have hgI : f I∈gaps I.val := (hf I).1
    have hgJ : f J∈gaps J.val := (hf J).1
    have h1 := (mem_gaps I.val (f I)).mp hgI
    have h2 := (mem_gaps J.val (f J)).mp hgJ
    rw [he] at h1 hgI
    apply Subtype.ext
    rcases hF.2 I.val hI J.val hJ with hd|hsub|hsub
    · exact False.elim (Finset.disjoint_left.mp hd h1.1 h2.1)
    · by_contra hn
      have hp : I.val⊂J.val := Finset.ssubset_iff_subset_ne.mpr ⟨hsub,hn⟩
      exact (hf J).2 I.val hI hp hgI
    · by_contra hn
      have hp : J.val⊂I.val := Finset.ssubset_iff_subset_ne.mpr ⟨hsub,Ne.symm hn⟩
      rw [←he] at hgJ
      exact (hf I).2 J.val hJ hp hgJ
  have hT : T.card≤q := by
    simpa using Fintype.card_le_of_injective f hinj
  rw [hpart,Finset.card_union_of_disjoint hdis]
  omega

end LaminarIntervals

section States

def reachStates (E : V → A → V → Prop) : Finset (Finset V) := by
  classical
  exact Finset.univ.filter fun I => I.Nonempty ∧ ∃ w : List A, reach E w=I

omit [LinearOrder V] [LinearOrder A] in theorem mem_reachStates (E : V → A → V → Prop) (I : Finset V) :
    I∈reachStates E ↔ I.Nonempty ∧ ∃ w : List A, reach E w=I := by
  classical
  simp [reachStates]

theorem Wheeler.reachStates_interval {E : V → A → V → Prop} (h : Wheeler E)
    (I : Finset V) (hI : I∈reachStates E) : Interval I := by
  obtain ⟨_,w,rfl⟩ := (mem_reachStates E I).mp hI
  exact h.reach_interval w

theorem Wheeler.reachStates_bound {q : ℕ} {E : Fin (q+2) → A → Fin (q+2) → Prop}
    (h : Wheeler E) : (reachStates E).card≤3*q+3 := by
  classical
  let F := reachStates E
  let T := F.filter (fun I => 1<I.card)
  let S := F.filter (fun I => I.card=1)
  have hpart : F=S∪T := by
    ext I
    constructor
    · intro hI
      have hpos : 0<I.card := Finset.card_pos.mpr ((mem_reachStates E I).mp hI).1
      by_cases he : I.card=1
      · exact Finset.mem_union_left _ (Finset.mem_filter.mpr ⟨hI,he⟩)
      · exact Finset.mem_union_right _ (Finset.mem_filter.mpr ⟨hI,by omega⟩)
    · intro hI
      rcases Finset.mem_union.mp hI with hI|hI <;> exact (Finset.mem_filter.mp hI).1
  have hdis : Disjoint S T := by
    rw [Finset.disjoint_left]
    intro I hi hj
    have he := (Finset.mem_filter.mp hi).2
    have hl := (Finset.mem_filter.mp hj).2
    omega
  have hS : S.card≤q+2 := by
    have hsub : S⊆(Finset.univ : Finset (Fin (q+2))).image (fun x => ({x}:Finset (Fin (q+2)))) := by
      intro I hI
      obtain ⟨x,hx⟩ := Finset.card_eq_one.mp (Finset.mem_filter.mp hI).2
      exact Finset.mem_image.mpr ⟨x,Finset.mem_univ _,hx.symm⟩
    exact (Finset.card_le_card hsub).trans
      (by simpa using Finset.card_image_le (s:=(Finset.univ : Finset (Fin (q+2)))) (f:=fun x => ({x}:Finset (Fin (q+2)))))
  let G := T.image (gaps (n:=q+1))
  have hG : LaminarIntervals G := by
    constructor
    · intro I hI
      obtain ⟨J,hJ,rfl⟩ := Finset.mem_image.mp hI
      have hj := Finset.mem_filter.mp hJ
      exact ⟨gaps_nonempty J (h.reachStates_interval J hj.1) hj.2,
        gaps_interval (h.reachStates_interval J hj.1)⟩
    · intro I hI J hJ
      obtain ⟨U,hU,rfl⟩ := Finset.mem_image.mp hI
      obtain ⟨V',hV,rfl⟩ := Finset.mem_image.mp hJ
      obtain ⟨_,u,rfl⟩ := (mem_reachStates E U).mp (Finset.mem_filter.mp hU).1
      obtain ⟨_,v,rfl⟩ := (mem_reachStates E V').mp (Finset.mem_filter.mp hV).1
      exact h.reach_gap_laminar u v
  have hinj : Set.InjOn (gaps (n:=q+1)) T := by
    intro I hI J hJ he
    have hi := Finset.mem_filter.mp hI
    have hj := Finset.mem_filter.mp hJ
    exact gaps_injective_nontrivial I J (h.reachStates_interval I hi.1) (h.reachStates_interval J hj.1) hi.2 hj.2 he
  have hcard : G.card=T.card := Finset.card_image_of_injOn hinj
  have hT : T.card≤2*q+1 := by rw [←hcard]; exact laminar_interval_card G hG
  change F.card≤3*q+3
  rw [hpart,Finset.card_union_of_disjoint hdis]
  omega

omit [LinearOrder A] in theorem reachStates_one_vertex (E : Fin 1 → A → Fin 1 → Prop) :
    (reachStates E).card=1 := by
  have h : reachStates E = ({Finset.univ}:Finset (Finset (Fin 1))) := by
    ext I
    constructor
    · intro hI
      obtain ⟨hne,_⟩ := (mem_reachStates E I).mp hI
      obtain ⟨x,hx⟩ := hne
      rw [Finset.mem_singleton]
      apply Finset.eq_univ_of_forall
      intro y
      have he : y=x := Subsingleton.elim _ _
      simpa [he] using hx
    · intro hI
      rw [Finset.mem_singleton] at hI
      subst I
      exact (mem_reachStates E _).mpr ⟨Finset.univ_nonempty,[],rfl⟩
  rw [h,Finset.card_singleton]

end States

section Determinization

abbrev ReachState (E : V → A → V → Prop) := {I : Finset V // I∈reachStates E}

def initial (E : V → A → V → Prop) [Nonempty V] : ReachState E :=
  ⟨Finset.univ,(mem_reachStates E _).mpr ⟨Finset.univ_nonempty,[],rfl⟩⟩

def nextState (E : V → A → V → Prop) (s : ReachState E) (a : A) : Option (ReachState E) := by
  classical
  exact if hs : (image E s.val a).Nonempty then
    some ⟨image E s.val a,(mem_reachStates E _).mpr ⟨hs,by
      obtain ⟨_,w,hw⟩ := (mem_reachStates E s.val).mp s.prop
      exact ⟨a::w,by simp [reach,hw]⟩⟩⟩ else none

omit [LinearOrder V] [LinearOrder A] in theorem nextState_value (E : V → A → V → Prop) (s : ReachState E) (a : A) :
    (nextState E s a).map Subtype.val =
      if (image E s.val a).Nonempty then some (image E s.val a) else none := by
  classical
  unfold nextState
  split_ifs <;> rfl

omit [LinearOrder V] [LinearOrder A] in theorem image_empty (E : V → A → V → Prop) (a : A) : image E ∅ a=∅ := by
  ext v
  simp [mem_image]

end Determinization

section WordCounting

variable {Q Γ : Type*} [Fintype Q] [DecidableEq Q] [Fintype Γ] [DecidableEq Γ]

def run (δ : Q → Γ → Option Q) (q : Q) : List Γ → Option Q
  | [] => some q
  | a::w => (δ q a).bind (fun t => run δ t w)

omit [Fintype Q] [DecidableEq Q] [Fintype Γ] [DecidableEq Γ] in theorem run_append (δ : Q → Γ → Option Q) (q : Q) (u v : List Γ) :
    run δ q (u++v)=(run δ q u).bind (fun t => run δ t v) := by
  induction u generalizing q with
  | nil => rfl
  | cons a u ih =>
    simp only [List.cons_append,run]
    cases h : δ q a with
    | none => rfl
    | some t => simpa [h] using ih t

def words : ℕ → Finset (List Γ)
  | 0 => {[]}
  | k+1 => (Finset.univ ×ˢ words k).image (fun u : Γ × List Γ => u.1::u.2)

theorem mem_words (k : ℕ) (w : List Γ) : w∈words k ↔ w.length=k := by
  induction k generalizing w with
  | zero => simp [words]
  | succ k ih =>
    cases w with
    | nil => simp [words]
    | cons a w => simp [words, ih]

def finalValue (f : Q → ℕ) : Option Q → ℕ
  | none => 0
  | some q => f q

def wordCount (δ : Q → Γ → Option Q) (f : Q → ℕ) (q : Q) (k : ℕ) : ℕ :=
  ∑ w ∈ words k, finalValue f (run δ q w)

def weightedAdj (δ : Q → Γ → Option Q) : Matrix Q Q ℕ :=
  fun q t => (Finset.univ.filter (fun a : Γ => δ q a=some t)).card

omit [Fintype Q] [DecidableEq Q] in theorem wordCount_zero (δ : Q → Γ → Option Q) (f : Q → ℕ) (q : Q) :
    wordCount δ f q 0=f q := by simp [wordCount,words,run,finalValue]

omit [Fintype Q] [DecidableEq Q] in theorem wordCount_succ (δ : Q → Γ → Option Q) (f : Q → ℕ) (q : Q) (k : ℕ) :
    wordCount δ f q (k+1)=
      ∑ a : Γ, match δ q a with
        | none => 0
        | some t => wordCount δ f t k := by
  classical
  unfold wordCount
  rw [words,Finset.sum_image]
  · rw [Finset.sum_product]
    apply Finset.sum_congr rfl
    intro a ha
    cases h : δ q a <;> simp [run,h,finalValue]
  · intro x hx y hy he
    have hh := List.cons.inj he
    exact Prod.ext hh.1 hh.2

omit [DecidableEq Γ] in theorem weightedAdj_step (δ : Q → Γ → Option Q) (g : Q → ℕ) (q : Q) :
    (∑ a : Γ, finalValue g (δ q a)) = ∑ t : Q, weightedAdj δ q t*g t := by
  classical
  have h (a : Γ) : finalValue g (δ q a) =
      ∑ t : Q, if δ q a=some t then g t else 0 := by
    cases he : δ q a with
    | none => simp [finalValue]
    | some t => simp [finalValue,Finset.sum_ite_eq]
  simp_rw [h]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro t ht
  rw [← Finset.sum_filter]
  simp [weightedAdj,Finset.sum_const]

theorem wordCount_matrix_power (δ : Q → Γ → Option Q) (f : Q → ℕ) (k : ℕ) :
    (fun q => wordCount δ f q k) = (weightedAdj δ)^k *ᵥ f := by
  induction k with
  | zero => funext q; rw [wordCount_zero,pow_zero,Matrix.one_mulVec]
  | succ k ih =>
    funext q
    rw [wordCount_succ]
    change (∑ a : Γ, finalValue (fun t => wordCount δ f t k) (δ q a)) =
      ((weightedAdj δ)^(k+1) *ᵥ f) q
    rw [weightedAdj_step]
    simp_rw [show ∀ t, wordCount δ f t k = ((weightedAdj δ)^k *ᵥ f) t by intro t; exact congrFun ih t]
    rw [pow_succ',← Matrix.mulVec_mulVec]
    rfl

end WordCounting

section AllStartCounting

omit [LinearOrder V] [LinearOrder A] in theorem run_reversed_reach (E : V → A → V → Prop) [Nonempty V] (w : List A) :
    (run (nextState E) (initial E) w.reverse).map Subtype.val =
      if (reach E w).Nonempty then some (reach E w) else none := by
  classical
  induction w with
  | nil => simp [run,reach,initial]
  | cons a w ih =>
    rw [List.reverse_cons,run_append]
    cases hr : run (nextState E) (initial E) w.reverse with
    | none =>
      rw [hr] at ih
      have hn : ¬(reach E w).Nonempty := by
        intro hn
        rw [if_pos hn] at ih
        simp at ih
      have he : reach E w=∅ := Finset.not_nonempty_iff_eq_empty.mp hn
      simp [reach,he,image_empty]
    | some s =>
      rw [hr] at ih
      have hn : (reach E w).Nonempty := by
        by_contra hn
        rw [if_neg hn] at ih
        simp at ih
      have hs : s.val=reach E w := by
        rw [if_pos hn] at ih
        exact Option.some.inj ih
      change ((run (nextState E) s [a]).map Subtype.val) = _
      rw [run]
      have hh : (nextState E s a).bind (fun t => run (nextState E) t []) = nextState E s a := by
        cases nextState E s a <;> rfl
      rw [hh,nextState_value,hs]
      rfl

omit [LinearOrder V] [LinearOrder A] in theorem run_weighted_reach (E : V → A → V → Prop) [Nonempty V]
    (f : Finset V → ℕ) (h0 : f ∅=0) (w : List A) :
    finalValue (fun s : ReachState E => f s.val) (run (nextState E) (initial E) w) =
      f (reach E w.reverse) := by
  classical
  have h := run_reversed_reach E w.reverse
  rw [List.reverse_reverse] at h
  cases hr : run (nextState E) (initial E) w with
  | none =>
    rw [hr] at h
    have hn : ¬(reach E w.reverse).Nonempty := by
      intro hn
      rw [if_pos hn] at h
      simp at h
    rw [Finset.not_nonempty_iff_eq_empty.mp hn,h0]
    rfl
  | some s =>
    rw [hr] at h
    have hn : (reach E w.reverse).Nonempty := by
      by_contra hn
      rw [if_neg hn] at h
      simp at h
    rw [if_pos hn] at h
    exact congrArg f (Option.some.inj h)

variable [Fintype A]

def weightedKmers (E : V → A → V → Prop) (f : Finset V → ℕ) (k : ℕ) : ℕ :=
  ∑ w ∈ words k, f (reach E w.reverse)

theorem weightedKmers_matrix (E : V → A → V → Prop) [Nonempty V]
    (f : Finset V → ℕ) (h0 : f ∅=0) (k : ℕ) :
    weightedKmers E f k =
      (((weightedAdj (nextState E))^k) *ᵥ (fun s : ReachState E => f s.val)) (initial E) := by
  rw [← wordCount_matrix_power]
  unfold weightedKmers wordCount
  apply Finset.sum_congr rfl
  intro w hw
  exact (run_weighted_reach E f h0 w).symm

def kmerCount (E : V → A → V → Prop) (k : ℕ) : ℕ :=
  weightedKmers E (fun I => if I.Nonempty then 1 else 0) k

theorem kmerCount_matrix (E : V → A → V → Prop) [Nonempty V] (k : ℕ) :
    kmerCount E k =
      (((weightedAdj (nextState E))^k) *ᵥ (fun _ : ReachState E => 1)) (initial E) := by
  unfold kmerCount
  rw [weightedKmers_matrix E _ (by simp) k]
  congr 2
  funext s
  exact if_pos ((mem_reachStates E s.val).mp s.prop).1

end AllStartCounting

section EdgeCounts

def definedSources (E : V → A → V → Prop) (I : Finset V) (a : A) : Finset V := by
  classical
  exact I.filter (fun u => ∃ v, E u a v)

omit [LinearOrder A] [LinearOrder V] in theorem mem_definedSources (E : V → A → V → Prop)
    (I : Finset V) (a : A) (u : V) :
    u∈definedSources E I a ↔ u∈I ∧ ∃ v, E u a v := by
  classical
  simp [definedSources]

theorem Wheeler.image_minmax {E : V → A → V → Prop} (h : Wheeler E)
    (I : Finset V) (hI : Interval I) (a : A) (hs : (definedSources E I a).Nonempty) :
    ∃ x y, E ((definedSources E I a).min' hs) a x ∧
      E ((definedSources E I a).max' hs) a y ∧
      image E I a = Finset.univ.filter (fun z => x≤z ∧ z≤y) := by
  classical
  let D := definedSources E I a
  let u := D.min' hs
  let v := D.max' hs
  obtain ⟨hu, x,hx⟩ := (mem_definedSources E I a u).mp (Finset.min'_mem D hs)
  obtain ⟨hv, y,hy⟩ := (mem_definedSources E I a v).mp (Finset.max'_mem D hs)
  refine ⟨x,y,hx,hy,?_⟩
  ext z
  simp only [Finset.mem_filter, Finset.mem_univ, true_and]
  constructor
  · intro hz
    obtain ⟨w,hw,he⟩ := (mem_image E I a z).mp hz
    have hwD : w∈D := (mem_definedSources E I a w).mpr ⟨hw,z,he⟩
    exact ⟨h.le_source_le_target hx he (Finset.min'_le D _ hwD),
      h.le_source_le_target he hy (Finset.le_max' D _ hwD)⟩
  · rintro ⟨hlo,hhi⟩
    exact h.image_interval I hI a x ((mem_image E I a x).mpr ⟨u,hu,hx⟩)
      y ((mem_image E I a y).mpr ⟨v,hv,hy⟩) z hlo hhi

variable [Fintype A]

def usedLabels (E : V → A → V → Prop) : Finset A := by
  classical
  exact Finset.univ.filter fun a => ∃ v u, E u a v

omit [LinearOrder V] [LinearOrder A] in theorem mem_usedLabels (E : V → A → V → Prop) (a : A) :
    a∈usedLabels E ↔ ∃ v u, E u a v := by
  classical
  simp [usedLabels]

theorem Wheeler.usedLabels_card {E : V → A → V → Prop} (h : Wheeler E) :
    (usedLabels E).card≤Fintype.card V := by
  classical
  have hex (a : usedLabels E) := (mem_usedLabels E a.val).mp a.prop
  let f : usedLabels E → V := fun a => Classical.choose (hex a)
  have hf (a : usedLabels E) := Classical.choose_spec (hex a)
  have hinj : Function.Injective f := by
    intro a b he
    obtain ⟨u,hu⟩ := hf a
    obtain ⟨v,hv⟩ := hf b
    change f a=f b at he
    change E u a.val (f a) at hu
    change E v b.val (f b) at hv
    rw [←he] at hv
    exact Subtype.ext (h.same_target_label hu hv)
  simpa using Fintype.card_le_of_injective f hinj

end EdgeCounts

section SourceBounds

theorem Wheeler.reachStates_general_bound {n : ℕ} (hn : 2≤n)
    {E : Fin n → A → Fin n → Prop} (h : Wheeler E) :
    (reachStates E).card≤3*n-3 := by
  obtain ⟨q,hq⟩ : ∃ q : ℕ, n=q+2 := ⟨n-2,by omega⟩
  subst n
  have hh := h.reachStates_bound
  omega

theorem Wheeler.DFA_state_card {n : ℕ} (hn : 2≤n) {E : Fin n → A → Fin n → Prop}
    (h : Wheeler E) : Fintype.card (ReachState E)≤3*n-3 := by
  simpa using h.reachStates_general_bound hn

variable [Fintype A]

omit [LinearOrder V] in theorem kmerCount_card (E : V → A → V → Prop) (k : ℕ) :
    kmerCount E k = ((words k).filter (fun w => (reach E w.reverse).Nonempty)).card := by
  classical
  simp [kmerCount,weightedKmers]

def kmerCountEndsIn (E : V → A → V → Prop) (T : Finset V) (k : ℕ) : ℕ :=
  weightedKmers E (fun I => if (I∩T).Nonempty then 1 else 0) k

theorem kmerCountEndsIn_card (E : V → A → V → Prop) (T : Finset V) (k : ℕ) :
    kmerCountEndsIn E T k =
      ((words k).filter (fun w => (reach E w.reverse∩T).Nonempty)).card := by
  classical
  simp [kmerCountEndsIn,weightedKmers]

theorem kmerCountEndsIn_matrix (E : V → A → V → Prop) [Nonempty V]
    (T : Finset V) (k : ℕ) :
    kmerCountEndsIn E T k =
      (((weightedAdj (nextState E))^k) *ᵥ
        (fun s : ReachState E => if (s.val∩T).Nonempty then 1 else 0)) (initial E) := by
  exact weightedKmers_matrix E _ (by simp) k

end SourceBounds

section IntegerRecurrence

variable {Q : Type*} [Fintype Q] [DecidableEq Q]

def matrixSequence (B : Matrix Q Q ℤ) (f : Q → ℤ) (q : Q) (k : ℕ) : ℤ :=
  (B^k *ᵥ f) q

def evaluateMatrix (f : Q → ℤ) (q : Q) : Matrix Q Q ℤ →ₗ[ℤ] ℤ where
  toFun B := (B *ᵥ f) q
  map_add' B D := by rw [Matrix.add_mulVec,Pi.add_apply]
  map_smul' z B := by rw [Matrix.smul_mulVec,Pi.smul_apply]; rfl

theorem matrixSequence_recurrence (B : Matrix Q Q ℤ) (f : Q → ℤ) (q : Q) (k : ℕ) :
    ∑ i ∈ Finset.range (Fintype.card Q+1), B.charpoly.coeff i * matrixSequence B f q (k+i) = 0 := by
  have hh := Matrix.aeval_self_charpoly B
  rw [Polynomial.aeval_eq_sum_range, Matrix.charpoly_natDegree_eq_dim] at hh
  have he : (∑ i ∈ Finset.range (Fintype.card Q+1), B.charpoly.coeff i • B^(k+i)) = 0 := by
    calc
      _ = B^k*(∑ i ∈ Finset.range (Fintype.card Q+1), B.charpoly.coeff i • B^i) := by
        rw [Matrix.mul_sum]
        apply Finset.sum_congr rfl
        intro i hi
        rw [Matrix.mul_smul, pow_add]
      _ = 0 := by rw [hh,mul_zero]
  have hseq := congrArg (evaluateMatrix f q) he
  simp only [map_sum,map_smul,map_zero,evaluateMatrix,LinearMap.coe_mk,AddHom.coe_mk,
    smul_eq_mul] at hseq
  exact hseq

variable {Γ : Type*} [Fintype Γ] [DecidableEq Γ]

def integerWeightedAdj (δ : Q → Γ → Option Q) : Matrix Q Q ℤ :=
  (weightedAdj δ).map (Nat.castRingHom ℤ)

theorem wordCount_int_matrix (δ : Q → Γ → Option Q) (f : Q → ℕ) (q : Q) (k : ℕ) :
    (wordCount δ f q k:ℤ)=matrixSequence (integerWeightedAdj δ) (fun t => (f t:ℤ)) q k := by
  have he := congrFun (wordCount_matrix_power δ f k) q
  rw [he]
  unfold matrixSequence integerWeightedAdj
  rw [← Matrix.map_pow]
  exact RingHom.map_mulVec (Nat.castRingHom ℤ) ((weightedAdj δ)^k) f q

theorem wordCount_integer_recurrence (δ : Q → Γ → Option Q) (f : Q → ℕ) (q : Q) (k : ℕ) :
    ∑ i ∈ Finset.range (Fintype.card Q+1),
      (integerWeightedAdj δ).charpoly.coeff i * (wordCount δ f q (k+i):ℤ) = 0 := by
  simp_rw [wordCount_int_matrix]
  exact matrixSequence_recurrence _ _ _ _

end IntegerRecurrence

section SourceRecurrence

variable [Fintype A] [Nonempty V]

theorem weightedKmers_integer_recurrence (E : V → A → V → Prop)
    (f : Finset V → ℕ) (h0 : f ∅=0) (k : ℕ) :
    ∑ i ∈ Finset.range (Fintype.card (ReachState E)+1),
      (integerWeightedAdj (nextState E)).charpoly.coeff i * (weightedKmers E f (k+i):ℤ) = 0 := by
  have he (j : ℕ) : weightedKmers E f j =
      wordCount (nextState E) (fun s : ReachState E => f s.val) (initial E) j := by
    rw [weightedKmers_matrix E f h0, ← wordCount_matrix_power]
  simp_rw [he]
  exact wordCount_integer_recurrence _ _ _ _

theorem kmerCount_integer_recurrence (E : V → A → V → Prop) (k : ℕ) :
    ∑ i ∈ Finset.range (Fintype.card (ReachState E)+1),
      (integerWeightedAdj (nextState E)).charpoly.coeff i * (kmerCount E (k+i):ℤ) = 0 :=
  weightedKmers_integer_recurrence E _ (by simp) k

omit [LinearOrder A] [Nonempty V] in theorem recurrence_degree (E : V → A → V → Prop) :
    (integerWeightedAdj (nextState E)).charpoly.natDegree = Fintype.card (ReachState E) :=
  Matrix.charpoly_natDegree_eq_dim _

omit [LinearOrder A] [Nonempty V] in theorem recurrence_monic (E : V → A → V → Prop) :
    (integerWeightedAdj (nextState E)).charpoly.Monic := Matrix.charpoly_monic _

omit [Nonempty V] in theorem Wheeler.recurrence_degree_bound {n : ℕ} (hn : 2≤n)
    {E : Fin n → A → Fin n → Prop} (h : Wheeler E) :
    (integerWeightedAdj (nextState E)).charpoly.natDegree≤3*n-3 := by
  rw [recurrence_degree]
  exact h.DFA_state_card hn

end SourceRecurrence

end WheelerGap

#print axioms WheelerGap.Incoming
#print axioms WheelerGap.Wheeler
#print axioms WheelerGap.Interval
#print axioms WheelerGap.image
#print axioms WheelerGap.mem_image
#print axioms WheelerGap.image_mono
#print axioms WheelerGap.Wheeler.same_target_label
#print axioms WheelerGap.Wheeler.le_source_le_target
#print axioms WheelerGap.Wheeler.strict_reverse
#print axioms WheelerGap.Wheeler.image_interval
#print axioms WheelerGap.reach
#print axioms WheelerGap.Wheeler.reach_interval
#print axioms WheelerGap.reach_append_subset
#print axioms WheelerGap.Before
#print axioms WheelerGap.Wheeler.image_before_different
#print axioms WheelerGap.Wheeler.image_before_same
#print axioms WheelerGap.Wheeler.equal_length_ordered
#print axioms WheelerGap.Before.inter_subsingleton
#print axioms WheelerGap.Wheeler.equal_length_inter_subsingleton
#print axioms WheelerGap.gaps
#print axioms WheelerGap.mem_gaps
#print axioms WheelerGap.gaps_mono
#print axioms WheelerGap.gaps_interval
#print axioms WheelerGap.gaps_disjoint_of_inter_subsingleton
#print axioms WheelerGap.LaminarPair
#print axioms WheelerGap.LaminarPair.symm
#print axioms WheelerGap.Wheeler.reach_gap_laminar
#print axioms WheelerGap.exists_other_of_card_gt_one
#print axioms WheelerGap.covered_by_gap
#print axioms WheelerGap.gaps_nonempty
#print axioms WheelerGap.gaps_injective_nontrivial
#print axioms WheelerGap.LaminarIntervals
#print axioms WheelerGap.singleton_interval
#print axioms WheelerGap.exists_private_gap
#print axioms WheelerGap.laminar_interval_card
#print axioms WheelerGap.reachStates
#print axioms WheelerGap.mem_reachStates
#print axioms WheelerGap.Wheeler.reachStates_interval
#print axioms WheelerGap.Wheeler.reachStates_bound
#print axioms WheelerGap.reachStates_one_vertex
#print axioms WheelerGap.ReachState
#print axioms WheelerGap.initial
#print axioms WheelerGap.nextState
#print axioms WheelerGap.nextState_value
#print axioms WheelerGap.image_empty
#print axioms WheelerGap.run
#print axioms WheelerGap.run_append
#print axioms WheelerGap.words
#print axioms WheelerGap.mem_words
#print axioms WheelerGap.finalValue
#print axioms WheelerGap.wordCount
#print axioms WheelerGap.weightedAdj
#print axioms WheelerGap.wordCount_zero
#print axioms WheelerGap.wordCount_succ
#print axioms WheelerGap.weightedAdj_step
#print axioms WheelerGap.wordCount_matrix_power
#print axioms WheelerGap.run_reversed_reach
#print axioms WheelerGap.run_weighted_reach
#print axioms WheelerGap.weightedKmers
#print axioms WheelerGap.weightedKmers_matrix
#print axioms WheelerGap.kmerCount
#print axioms WheelerGap.kmerCount_matrix
#print axioms WheelerGap.definedSources
#print axioms WheelerGap.mem_definedSources
#print axioms WheelerGap.Wheeler.image_minmax
#print axioms WheelerGap.usedLabels
#print axioms WheelerGap.mem_usedLabels
#print axioms WheelerGap.Wheeler.usedLabels_card
#print axioms WheelerGap.Wheeler.reachStates_general_bound
#print axioms WheelerGap.Wheeler.DFA_state_card
#print axioms WheelerGap.kmerCount_card
#print axioms WheelerGap.kmerCountEndsIn
#print axioms WheelerGap.kmerCountEndsIn_card
#print axioms WheelerGap.kmerCountEndsIn_matrix
#print axioms WheelerGap.matrixSequence
#print axioms WheelerGap.evaluateMatrix
#print axioms WheelerGap.matrixSequence_recurrence
#print axioms WheelerGap.integerWeightedAdj
#print axioms WheelerGap.wordCount_int_matrix
#print axioms WheelerGap.wordCount_integer_recurrence
#print axioms WheelerGap.weightedKmers_integer_recurrence
#print axioms WheelerGap.kmerCount_integer_recurrence
#print axioms WheelerGap.recurrence_degree
#print axioms WheelerGap.recurrence_monic
#print axioms WheelerGap.Wheeler.recurrence_degree_bound
