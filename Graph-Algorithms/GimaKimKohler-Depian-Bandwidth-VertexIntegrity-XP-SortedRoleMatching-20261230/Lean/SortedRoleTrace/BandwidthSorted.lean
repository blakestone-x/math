import Mathlib.Tactic
import Mathlib.Data.Finset.Sort

namespace BandwidthSorted

open scoped BigOperators

section Rank

variable {X : Type*} [LinearOrder X]

def countPrefix (s : Finset X) (t : X) : ℕ := (s.filter (·≤t)).card

def rank {N : ℕ} (s : Finset X) (h : s.card=N) : Fin N→X := s.orderEmbOfFin h

theorem rank_strict {N : ℕ} (s : Finset X) (h : s.card=N) : StrictMono (rank s h) :=
  (s.orderEmbOfFin h).strictMono

theorem rank_mem {N : ℕ} (s : Finset X) (h : s.card=N) (i : Fin N) : rank s h i∈s :=
  s.orderEmbOfFin_mem h i

theorem rank_surj {N : ℕ} (s : Finset X) (h : s.card=N) (x : X) (hx : x∈s) :
    ∃ i : Fin N,rank s h i=x := by
  obtain ⟨i,hi⟩ := (s.orderIsoOfFin h).surjective ⟨x,hx⟩
  exact ⟨i,congrArg Subtype.val hi⟩

theorem rank_prefix {N : ℕ} (s : Finset X) (h : s.card=N) (t : X) :
    countPrefix s t=(Finset.univ.filter (fun i : Fin N=>rank s h i≤t)).card := by
  classical
  have he : s.filter (·≤t)=(Finset.univ.filter (fun i : Fin N=>rank s h i≤t)).image (rank s h) := by
    ext x
    constructor
    · intro hx
      obtain ⟨hm,ht⟩ := Finset.mem_filter.mp hx
      obtain ⟨i,hi⟩ := rank_surj s h x hm
      exact Finset.mem_image.mpr ⟨i,Finset.mem_filter.mpr ⟨Finset.mem_univ _,hi.symm ▸ ht⟩,hi⟩
    · intro hx
      obtain ⟨i,hi,rfl⟩ := Finset.mem_image.mp hx
      exact Finset.mem_filter.mpr ⟨rank_mem s h i,(Finset.mem_filter.mp hi).2⟩
  unfold countPrefix
  rw [he,Finset.card_image_of_injective _ (rank_strict s h).injective]

theorem prefix_iff_rank {N : ℕ} (s t : Finset X) (hs : s.card=N) (ht : t.card=N) :
    (∀ z,countPrefix t z≤countPrefix s z) ↔ ∀ i : Fin N,rank s hs i≤rank t ht i := by
  classical
  constructor
  · intro h i
    by_contra! hlt
    let z := rank t ht i
    let A := Finset.univ.filter (fun j : Fin N=>rank s hs j≤z)
    let B := Finset.univ.filter (fun j : Fin N=>rank t ht j≤z)
    have hab : A⊆B := by
      intro j hj
      have hj' := (Finset.mem_filter.mp hj).2
      have hji : j < i := by
        by_contra! hle
        exact (not_le_of_gt hlt) ((rank_strict s hs).monotone hle |>.trans hj')
      exact Finset.mem_filter.mpr ⟨Finset.mem_univ _,(rank_strict t ht).monotone hji.le⟩
    have hnot : i∉A := by
      intro hi
      exact (not_le_of_gt hlt) (Finset.mem_filter.mp hi).2
    have hmem : i∈B := Finset.mem_filter.mpr ⟨Finset.mem_univ _,le_rfl⟩
    have hproper : A⊂B := Finset.ssubset_iff_subset_ne.mpr ⟨hab,fun he=>hnot (he.symm ▸ hmem)⟩
    have hcard := Finset.card_lt_card hproper
    have hz := h z
    rw [rank_prefix t ht,rank_prefix s hs] at hz
    exact (not_lt_of_ge hz) hcard
  · intro h z
    rw [rank_prefix t ht,rank_prefix s hs]
    apply Finset.card_le_card
    intro i hi
    exact Finset.mem_filter.mpr ⟨Finset.mem_univ _,(h i).trans (Finset.mem_filter.mp hi).2⟩

theorem prefix_image {N : ℕ} (f : Fin N→X) (hf : Function.Injective f) (t : X) :
    countPrefix (Finset.univ.image f) t=(Finset.univ.filter (fun i=>f i≤t)).card := by
  classical
  have he : (Finset.univ.image f).filter (·≤t)=(Finset.univ.filter (fun i=>f i≤t)).image f := by
    ext x
    simp only [Finset.mem_filter,Finset.mem_image,Finset.mem_univ,true_and]
    constructor
    · rintro ⟨⟨i,rfl⟩,hi⟩; exact ⟨i,hi,rfl⟩
    · rintro ⟨i,hi,rfl⟩; exact ⟨⟨i,rfl⟩,hi⟩
  unfold countPrefix
  rw [he,Finset.card_image_of_injective _ hf]

theorem matching_prefix {N : ℕ} (f g : Fin N→X) (hf : Function.Injective f) (hg : Function.Injective g)
    (h : ∀ i,f i≤g i) (t : X) :
    countPrefix (Finset.univ.image g) t≤countPrefix (Finset.univ.image f) t := by
  rw [prefix_image f hf,prefix_image g hg]
  apply Finset.card_le_card
  intro i hi
  exact Finset.mem_filter.mpr ⟨Finset.mem_univ _,(h i).trans (Finset.mem_filter.mp hi).2⟩

theorem rank_le_of_prefix {N M : ℕ} (s t : Finset X) (hs : s.card=N) (ht : t.card=M)
    (hNM : N=M) (h : ∀ z,countPrefix t z≤countPrefix s z)
    (i : Fin N) (j : Fin M) (hij : i.val=j.val) :
    rank s hs i≤rank t ht j := by
  cases hNM
  have he : i=j := Fin.ext hij
  subst j
  exact (prefix_iff_rank s t hs ht).mp h i

theorem prefix_zero_iff (s : Finset X) (t : X) :
    countPrefix s t=0 ↔ ∀ x∈s,t<x := by
  unfold countPrefix
  rw [Finset.card_eq_zero]
  constructor
  · intro h x hx
    by_contra! hn
    have he : x∈s.filter (·≤t) := Finset.mem_filter.mpr ⟨hx,hn⟩
    rw [h] at he
    exact Finset.notMem_empty _ he
  · intro h
    apply Finset.eq_empty_iff_forall_notMem.mpr
    intro x hx
    exact (not_le_of_gt (h x (Finset.mem_filter.mp hx).1)) (Finset.mem_filter.mp hx).2

theorem prefix_full_iff (s : Finset X) (t : X) :
    countPrefix s t=s.card ↔ ∀ x∈s,x≤t := by
  unfold countPrefix
  constructor
  · intro h x hx
    have he := Finset.eq_of_subset_of_card_le (Finset.filter_subset _ _) h.ge
    have hm : x∈s.filter (·≤t) := he.symm ▸ hx
    exact (Finset.mem_filter.mp hm).2
  · intro h
    rw [Finset.filter_eq_self.mpr h]

theorem matching_prefix_eq_card {N M : ℕ} (f : Fin N→X) (g : Fin M→X)
    (hf : Function.Injective f) (hg : Function.Injective g) (hNM : N=M)
    (h : ∀ i j,i.val=j.val→f i≤g j) (t : X) :
    countPrefix (Finset.univ.image g) t≤countPrefix (Finset.univ.image f) t := by
  cases hNM
  exact matching_prefix f g hf hg (fun i=>h i i rfl) t

end Rank

section Bucket

def Span (b i j x y : ℕ) : Prop :=
  i * b + x ≤ j * b + y + b ∧ j * b + y ≤ i * b + x + b

def BucketRule (i j x y : ℕ) : Prop :=
  i = j ∨ (i + 1 = j ∧ y ≤ x) ∨ (j + 1 = i ∧ x ≤ y)

theorem span_iff_bucket (b i j x y : ℕ) (hx : x<b) (hy : y<b) :
    Span b i j x y ↔ BucketRule i j x y := by
  unfold Span BucketRule
  constructor
  · intro h
    by_cases he : i=j
    · exact Or.inl he
    · by_cases hlt : i < j
      · have hj : i + 1 = j := by
          by_contra! hn
          have hle : i + 2 ≤ j := by omega
          have hh := Nat.mul_le_mul_right b hle
          simp only [Nat.add_mul] at hh
          omega
        refine Or.inr (Or.inl ⟨hj,?_⟩)
        rw [←hj,Nat.add_mul,one_mul] at h
        omega
      · have hj : j + 1 = i := by
          by_contra! hn
          have hle : j + 2 ≤ i := by omega
          have hh := Nat.mul_le_mul_right b hle
          simp only [Nat.add_mul] at hh
          omega
        refine Or.inr (Or.inr ⟨hj,?_⟩)
        rw [←hj,Nat.add_mul,one_mul] at h
        omega
  · rintro (rfl|⟨rfl,h⟩|⟨h',h⟩)
    · omega
    · rw [Nat.add_mul,one_mul]
      omega
    · rw [←h',Nat.add_mul,one_mul]
      omega

theorem span_same_bucket (b i x y : ℕ) (hx:x<b) (hy:y<b) : Span b i i x y :=
  (span_iff_bucket b i i x y hx hy).mpr (Or.inl rfl)

theorem span_adjacent (b i x y : ℕ) (hx:x<b) (hy:y<b) :
    Span b i (i+1) x y ↔ y≤x := by
  rw [span_iff_bucket b i (i+1) x y hx hy]
  unfold BucketRule
  constructor <;> intro h <;> omega

theorem span_symm (b i j x y : ℕ) : Span b i j x y ↔ Span b j i y x := and_comm

theorem span_reverse_adjacent (b i x y : ℕ) (hx : x<b) (hy : y<b) :
    Span b (i+1) i x y ↔ x≤y :=
  (span_symm b (i+1) i x y).trans (span_adjacent b i y x hy hx)

end Bucket

section Plan

variable {S R : Type*} {q b : ℕ}
variable (cap : Fin q→ℕ) (N : R→ℕ) (β : R→Fin q)

abbrev Slot (q b : ℕ) (cap : Fin q→ℕ) := {z : Fin q×Fin b // z.2.val<cap z.1}

abbrev Vertex (S : Type*) (N : R→ℕ) := S ⊕ (Σ r,Fin (N r))

structure Plan (named : S→Slot q b cap) where
  offsets : R→Finset (Fin b)
  card : ∀ r,(offsets r).card=N r
  valid : ∀ r t,t∈offsets r→t.val<cap (β r)
  namedInj : Function.Injective named
  noNamed : ∀ s r,(named s).val.1=β r→(named s).val.2∉offsets r
  noOverlap : ∀ r r',r≠r'→β r=β r'→Disjoint (offsets r) (offsets r')
  covers : ∀ z : Slot q b cap,(∃ s,named s=z) ∨ ∃ r,β r=z.val.1 ∧ z.val.2∈offsets r

namespace Plan

variable {cap N β} {named : S→Slot q b cap} (P : Plan cap N β named)

def rolePlace (r : R) (i : Fin (N r)) : Slot q b cap :=
  ⟨(β r,rank (P.offsets r) (P.card r) i),P.valid _ _ (rank_mem _ _ _)⟩

def layoutMap : Vertex S N→Slot q b cap
  | Sum.inl s => named s
  | Sum.inr ⟨r,i⟩ => P.rolePlace r i

theorem layoutMap_injective : Function.Injective P.layoutMap := by
  classical
  intro x y h
  cases x with
  | inl s =>
    cases y with
    | inl t => exact congrArg Sum.inl (P.namedInj h)
    | inr z =>
      obtain ⟨r,i⟩ := z
      have hb := congrArg (fun z : Slot q b cap=>z.val.1) h
      have ht := congrArg (fun z : Slot q b cap=>z.val.2) h
      change (named s).val.1=β r at hb
      change (named s).val.2=rank (P.offsets r) (P.card r) i at ht
      exact (P.noNamed s r hb (ht.symm ▸ rank_mem _ _ _)).elim
  | inr z =>
    obtain ⟨r,i⟩ := z
    cases y with
    | inl s =>
      have hb := congrArg (fun z : Slot q b cap=>z.val.1) h.symm
      have ht := congrArg (fun z : Slot q b cap=>z.val.2) h.symm
      change (named s).val.1=β r at hb
      change (named s).val.2=rank (P.offsets r) (P.card r) i at ht
      exact (P.noNamed s r hb (ht.symm ▸ rank_mem _ _ _)).elim
    | inr w =>
      obtain ⟨r',i'⟩ := w
      have hb := congrArg (fun z : Slot q b cap=>z.val.1) h
      have ht := congrArg (fun z : Slot q b cap=>z.val.2) h
      change β r=β r' at hb
      change rank (P.offsets r) (P.card r) i=rank (P.offsets r') (P.card r') i' at ht
      by_cases he : r=r'
      · subst r'
        have hi := (rank_strict (P.offsets r) (P.card r)).injective ht
        subst i'
        rfl
      · exact ((Finset.disjoint_left.mp (P.noOverlap r r' he hb)) (rank_mem _ _ _) (ht.symm ▸ rank_mem _ _ _)).elim

theorem layoutMap_surjective : Function.Surjective P.layoutMap := by
  intro z
  rcases P.covers z with ⟨s,hs⟩|⟨r,hβ,hr⟩
  · exact ⟨Sum.inl s,hs⟩
  · obtain ⟨i,hi⟩ := rank_surj (P.offsets r) (P.card r) z.val.2 hr
    refine ⟨Sum.inr ⟨r,i⟩,Subtype.ext (Prod.ext hβ hi)⟩

noncomputable def layout : Vertex S N ≃ Slot q b cap :=
  Equiv.ofBijective P.layoutMap ⟨P.layoutMap_injective,P.layoutMap_surjective⟩

theorem layout_named (s : S) : P.layout (Sum.inl s)=named s := rfl

theorem layout_role (r : R) (i : Fin (N r)) :
    P.layout (Sum.inr ⟨r,i⟩)=P.rolePlace r i := rfl

def SlotSpan (z w : Slot q b cap) : Prop :=
  Span b z.val.1.val w.val.1.val z.val.2.val w.val.2.val

def Near (x y : Fin q) : Prop := x.val=y.val ∨ x.val+1=y.val ∨ y.val+1=x.val

def RoleOK (r s : R) : Prop :=
  Near (β r) (β s) ∧
  ((β r).val+1=(β s).val→∀ t,countPrefix (P.offsets r) t≤countPrefix (P.offsets s) t) ∧
  ((β s).val+1=(β r).val→∀ t,countPrefix (P.offsets s) t≤countPrefix (P.offsets r) t)

def CrossOK (s : S) (r : R) : Prop :=
  Near (named s).val.1 (β r) ∧
  ((named s).val.1.val+1=(β r).val→countPrefix (P.offsets r) (named s).val.2=N r) ∧
  ((β r).val+1=(named s).val.1.val→∀ t : Fin b,t<(named s).val.2→countPrefix (P.offsets r) t=0)

theorem roleOK_span (r s : R) (hN : N r=N s) (hOK : P.RoleOK r s)
    (i : Fin (N r)) (j : Fin (N s)) (hij : i.val=j.val) :
    SlotSpan (P.rolePlace r i) (P.rolePlace s j) := by
  obtain ⟨hne,hlo,hhi⟩ := hOK
  unfold SlotSpan
  change Span b (β r).val (β s).val (rank (P.offsets r) (P.card r) i).val (rank (P.offsets s) (P.card s) j).val
  apply (span_iff_bucket _ _ _ _ _ (Fin.isLt _) (Fin.isLt _)).mpr
  rcases hne with he|he|he
  · exact Or.inl he
  · exact Or.inr (Or.inl ⟨he,rank_le_of_prefix _ _ _ _ hN.symm (hlo he) j i hij.symm⟩)
  · exact Or.inr (Or.inr ⟨he,rank_le_of_prefix _ _ _ _ hN (hhi he) i j hij⟩)

theorem crossOK_span (s : S) (r : R) (hOK : P.CrossOK s r) (i : Fin (N r)) :
    SlotSpan (named s) (P.rolePlace r i) := by
  obtain ⟨hne,hlo,hhi⟩ := hOK
  unfold SlotSpan
  change Span b (named s).val.1.val (β r).val (named s).val.2.val (rank (P.offsets r) (P.card r) i).val
  apply (span_iff_bucket _ _ _ _ _ (Fin.isLt _) (Fin.isLt _)).mpr
  let t := rank (P.offsets r) (P.card r) i
  have ht : t∈P.offsets r := rank_mem _ _ _
  rcases hne with he|he|he
  · exact Or.inl he
  · refine Or.inr (Or.inl ⟨he,?_⟩)
    have hh := hlo he
    rw [←P.card r] at hh
    exact (prefix_full_iff _ _).mp hh t ht
  · refine Or.inr (Or.inr ⟨he,?_⟩)
    change (named s).val.2≤t
    by_contra! hn
    exact (lt_irrefl t) ((prefix_zero_iff _ _).mp (hhi he t hn) t ht)

def EdgeLayoutOK (layout : Vertex S N→Slot q b cap)
    (ER : R→R→Prop) (ES : S→S→Prop) (EC : S→R→Prop) : Prop :=
  (∀ r s,ER r s→∀ (i : Fin (N r)) (j : Fin (N s)),i.val=j.val→
      SlotSpan (layout (Sum.inr ⟨r,i⟩)) (layout (Sum.inr ⟨s,j⟩))) ∧
  (∀ s t,ES s t→SlotSpan (layout (Sum.inl s)) (layout (Sum.inl t))) ∧
  (∀ s r,EC s r→∀ i : Fin (N r),SlotSpan (layout (Sum.inl s)) (layout (Sum.inr ⟨r,i⟩)))

theorem simultaneous_layout (ER : R→R→Prop) (ES : S→S→Prop) (EC : S→R→Prop)
    (hN : ∀ r s,ER r s→N r=N s)
    (hR : ∀ r s,ER r s→P.RoleOK r s)
    (hS : ∀ s t,ES s t→SlotSpan (named s) (named t))
    (hC : ∀ s r,EC s r→P.CrossOK s r) :
    EdgeLayoutOK P.layout ER ES EC := by
  refine ⟨?_,?_,?_⟩
  · intro r s h i j hij
    rw [layout_role,layout_role]
    exact P.roleOK_span r s (hN r s h) (hR r s h) i j hij
  · intro s t h
    rw [layout_named,layout_named]
    exact hS s t h
  · intro s r h i
    rw [layout_named,layout_role]
    exact P.crossOK_span s r (hC s r h) i

def FixesBuckets (e : Vertex S N ≃ Slot q b cap) : Prop :=
  (∀ s,e (Sum.inl s)=named s) ∧
  (∀ r i,(e (Sum.inr ⟨r,i⟩)).val.1=β r)

def offsetOf (e : Vertex S N ≃ Slot q b cap) (r : R) (i : Fin (N r)) : Fin b :=
  (e (Sum.inr ⟨r,i⟩)).val.2

theorem offsetOf_injective (e : Vertex S N ≃ Slot q b cap) (he : FixesBuckets (β:=β) (named:=named) e)
    (r : R) : Function.Injective (offsetOf e r) := by
  intro i j h
  have hs : e (Sum.inr ⟨r,i⟩)=e (Sum.inr ⟨r,j⟩) := Subtype.ext (Prod.ext ((he.2 r i).trans (he.2 r j).symm) h)
  have hh := Sum.inr.inj (e.injective hs)
  exact eq_of_heq (Sigma.mk.inj_iff.mp hh).2

def fromLayout (e : Vertex S N ≃ Slot q b cap)
    (he : FixesBuckets (β:=β) (named:=named) e) : Plan cap N β named where
  offsets r := Finset.univ.image (offsetOf e r)
  card r := by rw [Finset.card_image_of_injective _ (offsetOf_injective e he r),Finset.card_univ,Fintype.card_fin]
  valid r t ht := by
    obtain ⟨i,hi,rfl⟩ := Finset.mem_image.mp ht
    convert (e (Sum.inr ⟨r,i⟩)).property using 1
    rw [he.2]
  namedInj := by
    intro s t h
    have hh : e (Sum.inl s)=e (Sum.inl t) := (he.1 s).trans (h.trans (he.1 t).symm)
    exact Sum.inl.inj (e.injective hh)
  noNamed s r hb ht := by
    obtain ⟨i,hi,hit⟩ := Finset.mem_image.mp ht
    have hh : e (Sum.inl s)=e (Sum.inr ⟨r,i⟩) := by
      rw [he.1 s]
      exact Subtype.ext (Prod.ext (hb.trans (he.2 r i).symm) hit.symm)
    have hbad := e.injective hh
    cases hbad
  noOverlap r r' hneq hb := by
    apply Finset.disjoint_left.mpr
    intro t ht ht'
    obtain ⟨i,hi,hfi⟩ := Finset.mem_image.mp ht
    obtain ⟨i',hi',hfi'⟩ := Finset.mem_image.mp ht'
    have hh : e (Sum.inr ⟨r,i⟩)=e (Sum.inr ⟨r',i'⟩) :=
      Subtype.ext (Prod.ext ((he.2 r i).trans (hb.trans (he.2 r' i').symm)) (hfi.trans hfi'.symm))
    exact hneq (congrArg Sigma.fst (Sum.inr.inj (e.injective hh)))
  covers z := by
    obtain ⟨v,rfl⟩ := e.surjective z
    cases v with
    | inl s => exact Or.inl ⟨s,(he.1 s).symm⟩
    | inr v =>
      obtain ⟨r,i⟩ := v
      exact Or.inr ⟨r,(he.2 r i).symm,Finset.mem_image.mpr ⟨i,Finset.mem_univ _,rfl⟩⟩

theorem sorted_layout_fixes : FixesBuckets (β:=β) (named:=named) P.layout := by
  exact ⟨P.layout_named,fun r i=>rfl⟩

theorem fromLayout_roleOK (e : Vertex S N ≃ Slot q b cap)
    (he : FixesBuckets (β:=β) (named:=named) e) (r s : R) (hN : N r=N s)
    (hnear : Near (β r) (β s))
    (hspan : ∀ (i : Fin (N r)) (j : Fin (N s)),i.val=j.val→
      SlotSpan (e (Sum.inr ⟨r,i⟩)) (e (Sum.inr ⟨s,j⟩))) :
    (fromLayout e he).RoleOK r s := by
  refine ⟨hnear,?_,?_⟩
  · intro hadj t
    change countPrefix (Finset.univ.image (offsetOf e r)) t≤countPrefix (Finset.univ.image (offsetOf e s)) t
    apply matching_prefix_eq_card _ _ (offsetOf_injective e he s) (offsetOf_injective e he r) hN.symm
    intro j i hij
    have hh := hspan i j hij.symm
    unfold SlotSpan at hh
    rw [he.2 r i,he.2 s j,←hadj] at hh
    exact (span_adjacent b _ _ _ (Fin.isLt _) (Fin.isLt _)).mp hh
  · intro hadj t
    change countPrefix (Finset.univ.image (offsetOf e s)) t≤countPrefix (Finset.univ.image (offsetOf e r)) t
    apply matching_prefix_eq_card _ _ (offsetOf_injective e he r) (offsetOf_injective e he s) hN
    intro i j hij
    have hh := hspan i j hij
    unfold SlotSpan at hh
    rw [he.2 r i,he.2 s j,←hadj] at hh
    exact (span_reverse_adjacent b _ _ _ (Fin.isLt _) (Fin.isLt _)).mp hh

theorem fromLayout_crossOK (e : Vertex S N ≃ Slot q b cap)
    (he : FixesBuckets (β:=β) (named:=named) e) (s : S) (r : R)
    (hnear : Near (named s).val.1 (β r))
    (hspan : ∀ i : Fin (N r),SlotSpan (e (Sum.inl s)) (e (Sum.inr ⟨r,i⟩))) :
    (fromLayout e he).CrossOK s r := by
  refine ⟨hnear,?_,?_⟩
  · intro hadj
    rw [←(fromLayout e he).card r,prefix_full_iff]
    intro t ht
    change t∈Finset.univ.image (offsetOf e r) at ht
    obtain ⟨i,hi,rfl⟩ := Finset.mem_image.mp ht
    have hh := hspan i
    unfold SlotSpan at hh
    rw [he.1 s,he.2 r i,←hadj] at hh
    exact (span_adjacent b _ _ _ (Fin.isLt _) (Fin.isLt _)).mp hh
  · intro hadj t ht
    apply (prefix_zero_iff _ _).mpr
    intro x hx
    change x∈Finset.univ.image (offsetOf e r) at hx
    obtain ⟨i,hi,rfl⟩ := Finset.mem_image.mp hx
    have hh := hspan i
    unfold SlotSpan at hh
    rw [he.1 s,he.2 r i,←hadj] at hh
    have hh' := (span_reverse_adjacent b _ _ _ (Fin.isLt _) (Fin.isLt _)).mp hh
    exact lt_of_lt_of_le ht hh'

theorem fixed_bucket_layout_iff_prefix_plan
    (ER : R→R→Prop) (ES : S→S→Prop) (EC : S→R→Prop)
    (hN : ∀ r s,ER r s→N r=N s)
    (hNearR : ∀ r s,ER r s→Near (β r) (β s))
    (hNearC : ∀ s r,EC s r→Near (named s).val.1 (β r)) :
    (∃ e : Vertex S N ≃ Slot q b cap,FixesBuckets (β:=β) (named:=named) e ∧ EdgeLayoutOK e ER ES EC) ↔
      ∃ P : Plan cap N β named,
        (∀ r s,ER r s→P.RoleOK r s) ∧
        (∀ s t,ES s t→SlotSpan (named s) (named t)) ∧
        (∀ s r,EC s r→P.CrossOK s r) := by
  constructor
  · rintro ⟨e,he,hspan⟩
    refine ⟨fromLayout e he,?_,?_,?_⟩
    · intro r s h
      exact fromLayout_roleOK e he r s (hN r s h) (hNearR r s h) (hspan.1 r s h)
    · intro s t h
      have hh := hspan.2.1 s t h
      rwa [he.1 s,he.1 t] at hh
    · intro s r h
      exact fromLayout_crossOK e he s r (hNearC s r h) (hspan.2.2 s r h)
  · rintro ⟨P,hR,hS,hC⟩
    exact ⟨P.layout,P.sorted_layout_fixes,P.simultaneous_layout ER ES EC hN hR hS hC⟩

end Plan

end Plan

section StandardSlots
open Plan

def standardCap (q b L : ℕ) (i : Fin q) : ℕ := if i.val+1=q then L else b

def slotPosition {q b : ℕ} {cap : Fin q→ℕ} (z : Slot q b cap) : ℕ :=
  z.val.1.val*b+z.val.2.val

theorem slotPos_div {q b : ℕ} {cap : Fin q→ℕ} (hb : 0<b) (z : Slot q b cap) :
    slotPosition z / b=z.val.1.val := by
  unfold slotPosition
  rw [mul_comm z.val.1.val b,Nat.mul_add_div hb,Nat.div_eq_of_lt z.val.2.isLt,add_zero]

theorem slotPos_mod {q b : ℕ} {cap : Fin q→ℕ} (z : Slot q b cap) :
    slotPosition z % b=z.val.2.val := by
  unfold slotPosition
  rw [mul_comm z.val.1.val b,Nat.mul_add_mod,Nat.mod_eq_of_lt z.val.2.isLt]

theorem slotPos_injective {q b : ℕ} {cap : Fin q→ℕ} (hb : 0<b) :
    Function.Injective (slotPosition (q:=q) (b:=b) (cap:=cap)) := by
  intro z w h
  apply Subtype.ext
  apply Prod.ext
  · apply Fin.ext
    exact (slotPos_div hb z).symm.trans ((congrArg (·/b) h).trans (slotPos_div hb w))
  · apply Fin.ext
    exact (slotPos_mod z).symm.trans ((congrArg (·%b) h).trans (slotPos_mod w))

theorem standard_pos_lt {q b L : ℕ} (hq : 0<q)
    (z : Slot q b (standardCap q b L)) : slotPosition z<(q-1)*b+L := by
  unfold slotPosition
  have hi := z.val.1.isLt
  by_cases h : z.val.1.val+1=q
  · have hh : z.val.1.val=q-1 := by omega
    have hz := z.property
    simp [standardCap,h] at hz
    rw [hh]
    omega
  · have hle : z.val.1.val+1≤q-1 := by omega
    have hh := Nat.mul_le_mul_right b hle
    rw [Nat.add_mul,one_mul] at hh
    have ht := z.val.2.isLt
    omega

def standardToFin {q b L : ℕ} (hq : 0<q)
    (z : Slot q b (standardCap q b L)) : Fin ((q-1)*b+L) :=
  ⟨slotPosition z,standard_pos_lt hq z⟩

theorem standardToFin_bijective {q b L : ℕ} (hq : 0<q) (hb : 0<b) (hL : L≤b) :
    Function.Bijective (standardToFin (q:=q) (b:=b) (L:=L) hq) := by
  constructor
  · intro x y h
    apply slotPos_injective hb
    exact congrArg Fin.val h
  · intro k
    have hn : (q-1)*b+L≤q*b := by
      have he : q=(q-1)+1 := by omega
      conv_rhs => rw [he,Nat.add_mul,one_mul]
      omega
    let i : Fin q := ⟨k.val/b,(Nat.div_lt_iff_lt_mul hb).mpr (k.isLt.trans_le hn)⟩
    let t : Fin b := ⟨k.val%b,Nat.mod_lt _ hb⟩
    have hsum : i.val*b+t.val=k.val := by
      change (k.val/b)*b+k.val%b=k.val
      rw [mul_comm (k.val/b) b,Nat.div_add_mod]
    have hvalid : t.val<standardCap q b L i := by
      unfold standardCap
      split
      · rename_i hi
        have hi' : i.val=q-1 := by omega
        rw [hi'] at hsum
        have hk := k.isLt
        omega
      · exact t.isLt
    exact ⟨⟨(i,t),hvalid⟩,Fin.ext hsum⟩

noncomputable def standardSlotEquiv {q b L : ℕ} (hq : 0<q) (hb : 0<b) (hL : L≤b) :
    Slot q b (standardCap q b L) ≃ Fin ((q-1)*b+L) :=
  Equiv.ofBijective (standardToFin hq) (standardToFin_bijective hq hb hL)

theorem slot_span_positions {q b : ℕ} {cap : Fin q→ℕ} (z w : Slot q b cap) :
    SlotSpan z w ↔ slotPosition z≤slotPosition w+b ∧ slotPosition w≤slotPosition z+b := Iff.rfl

end StandardSlots

section PrefixTrace

def before {b : ℕ} (s : Finset (Fin b)) (t : ℕ) : ℕ :=
  (s.filter (fun x=>x.val<t)).card

theorem before_zero {b : ℕ} (s : Finset (Fin b)) : before s 0=0 := by simp [before]

theorem before_end {b : ℕ} (s : Finset (Fin b)) : before s b=s.card := by
  unfold before
  rw [Finset.filter_eq_self.mpr (fun x _=>x.isLt)]

theorem before_step {b : ℕ} (s : Finset (Fin b)) (t : Fin b) :
    before s (t.val+1)=before s t.val+(if t∈s then 1 else 0) := by
  unfold before
  by_cases ht : t∈s
  · have he : s.filter (fun x=>x.val<t.val+1)=insert t (s.filter (fun x=>x.val<t.val)) := by
      ext x
      simp only [Finset.mem_filter,Finset.mem_insert]
      constructor
      · rintro ⟨hx,hlt⟩
        by_cases he : x=t
        · exact Or.inl he
        · right
          refine ⟨hx,?_⟩
          have hne : x.val≠t.val := fun h=>he (Fin.ext h)
          omega
      · rintro (rfl|⟨hx,hlt⟩)
        · exact ⟨ht,by omega⟩
        · exact ⟨hx,by omega⟩
    rw [he,Finset.card_insert_of_notMem,if_pos ht]
    simp
  · have he : s.filter (fun x=>x.val<t.val+1)=s.filter (fun x=>x.val<t.val) := by
      ext x
      simp only [Finset.mem_filter]
      constructor
      · rintro ⟨hx,hlt⟩
        refine ⟨hx,?_⟩
        have hne : x.val≠t.val := fun h=>ht (Fin.ext h ▸ hx)
        omega
      · rintro ⟨hx,hlt⟩
        exact ⟨hx,by omega⟩
    rw [he,if_neg ht,add_zero]

theorem before_prefix {b : ℕ} (s : Finset (Fin b)) (t : Fin b) :
    before s (t.val+1)=countPrefix s t := by
  unfold before countPrefix
  congr 1
  ext x
  simp only [Finset.mem_filter,Fin.le_def]
  constructor <;> rintro ⟨h₁,h₂⟩ <;> exact ⟨h₁,by omega⟩

variable {S R : Type*} {q b : ℕ} {cap : Fin q→ℕ} {N : R→ℕ} {β : R→Fin q}
variable {named : S→Slot q b cap} (P : Plan cap N β named)

def traceCount (t : ℕ) (r : R) : ℕ := before (P.offsets r) t

theorem trace_initial (r : R) : traceCount P 0 r=0 := before_zero _

theorem trace_final (r : R) : traceCount P b r=N r := (before_end _).trans (P.card r)

theorem trace_step (t : Fin b) (r : R) :
    traceCount P (t.val+1) r=traceCount P t.val r+(if t∈P.offsets r then 1 else 0) :=
  before_step _ _

theorem trace_unique (c : ℕ→R→ℕ) (h0 : ∀ r,c 0 r=0)
    (hs : ∀ (t : Fin b) r,c (t.val+1) r=c t.val r+(if t∈P.offsets r then 1 else 0)) :
    ∀ t≤b,∀ r,c t r=traceCount P t r := by
  intro t
  induction t with
  | zero => intro ht r; rw [h0,trace_initial]
  | succ t ih =>
    intro ht r
    let j : Fin b := ⟨t,by omega⟩
    have hh := hs j r
    change c (t+1) r=c t r+(if j∈P.offsets r then 1 else 0) at hh
    rw [hh,ih (by omega),←trace_step P j r]

end PrefixTrace

section DP
open Plan

variable {S R : Type*} [DecidableEq R] {q b : ℕ} {cap : Fin q→ℕ} {N : R→ℕ} {β : R→Fin q}
variable {named : S→Slot q b cap}

structure DPTrace (cap : Fin q→ℕ) (N : R→ℕ) (β : R→Fin q)
    (named : S→Slot q b cap) where
  pick : Fin b→Fin q→Option R
  count : ℕ→R→ℕ
  namedInj : Function.Injective named
  pickValid : ∀ t k r,pick t k=some r→β r=k ∧ t.val<cap k ∧
    ∀ s,(named s).val.1=k→(named s).val.2≠t
  fills : ∀ z : Slot q b cap,(∃ s,named s=z) ∨ ∃ r,pick z.val.2 z.val.1=some r
  initial : ∀ r,count 0 r=0
  step : ∀ (t : Fin b) r,count (t.val+1) r=count t.val r+(if pick t (β r)=some r then 1 else 0)
  final : ∀ r,count b r=N r

namespace DPTrace

variable (T : DPTrace cap N β named)

noncomputable def offsets (r : R) : Finset (Fin b) := by
  classical
  exact Finset.univ.filter (fun t=>T.pick t (β r)=some r)

theorem mem_offsets (r : R) (t : Fin b) : t∈T.offsets r ↔ T.pick t (β r)=some r := by
  classical
  simp [offsets]

theorem count_offsets : ∀ t≤b,∀ r,T.count t r=before (T.offsets r) t := by
  intro t
  induction t with
  | zero => intro ht r; rw [T.initial,before_zero]
  | succ t ih =>
    intro ht r
    let j : Fin b := ⟨t,by omega⟩
    have hh := T.step j r
    change T.count (t+1) r=T.count t r+_ at hh
    rw [hh,ih (by omega),before_step (T.offsets r) j]
    simp only [T.mem_offsets]
    rfl
    
noncomputable def toPlan : Plan cap N β named where
  offsets := T.offsets
  card r := by rw [←before_end,←T.count_offsets b le_rfl,T.final]
  valid r t ht := (T.pickValid t (β r) r ((T.mem_offsets r t).mp ht)).2.1
  namedInj := T.namedInj
  noNamed s r hb ht := ((T.pickValid _ _ _ ((T.mem_offsets r _).mp ht)).2.2 s hb) rfl
  noOverlap r r' hneq hb := by
    apply Finset.disjoint_left.mpr
    intro t ht ht'
    have h₁ := (T.mem_offsets r t).mp ht
    have h₂ := (T.mem_offsets r' t).mp ht'
    rw [←hb,h₁] at h₂
    exact hneq (Option.some.inj h₂)
  covers z := by
    rcases T.fills z with h|⟨r,hr⟩
    · exact Or.inl h
    · have hβ := (T.pickValid _ _ _ hr).1
      exact Or.inr ⟨r,hβ,(T.mem_offsets r _).mpr (hβ.symm ▸ hr)⟩

theorem count_prefix (t : Fin b) (r : R) :
    T.count (t.val+1) r=countPrefix (T.toPlan.offsets r) t :=
  (T.count_offsets _ (by omega) r).trans (before_prefix _ _)

end DPTrace

namespace DPTrace

variable (P : Plan cap N β named)

noncomputable def pickPlan (t : Fin b) (k : Fin q) : Option R := by
  classical
  exact if h : ∃ r,β r=k ∧ t∈P.offsets r then some (Classical.choose h) else none

theorem pickPlan_iff (t : Fin b) (k : Fin q) (r : R) :
    pickPlan P t k=some r ↔ β r=k ∧ t∈P.offsets r := by
  classical
  unfold pickPlan
  split
  · rename_i h
    have hh := Classical.choose_spec h
    constructor
    · intro he
      have he' := Option.some.inj he
      exact he' ▸ hh
    · intro hr
      congr 1
      by_contra hn
      exact (Finset.disjoint_left.mp (P.noOverlap _ _ hn (hh.1.trans hr.1.symm))) hh.2 hr.2
  · rename_i h
    constructor
    · intro he
      cases he
    · intro hr
      exact (h ⟨r,hr⟩).elim

noncomputable def fromPlan : DPTrace cap N β named where
  pick := pickPlan P
  count := traceCount P
  namedInj := P.namedInj
  pickValid t k r hr := by
    obtain ⟨hb,ht⟩ := (pickPlan_iff P t k r).mp hr
    refine ⟨hb,hb ▸ P.valid r t ht,?_⟩
    intro s hs he
    exact P.noNamed s r (hs.trans hb.symm) (he.symm ▸ ht)
  fills z := by
    rcases P.covers z with h|⟨r,hβ,ht⟩
    · exact Or.inl h
    · exact Or.inr ⟨r,(pickPlan_iff P _ _ _).mpr ⟨hβ,ht⟩⟩
  initial := trace_initial P
  step t r := by rw [trace_step]; simp [pickPlan_iff]
  final := trace_final P

theorem fromPlan_count (t : Fin b) (r : R) :
    (fromPlan P).count (t.val+1) r=countPrefix (P.offsets r) t := before_prefix _ _

def Checks (T : DPTrace cap N β named) (ER : R→R→Prop) (ES : S→S→Prop) (EC : S→R→Prop) : Prop :=
  (∀ r s,ER r s→
    ((β r).val+1=(β s).val→∀ t : Fin b,T.count (t.val+1) r≤T.count (t.val+1) s) ∧
    ((β s).val+1=(β r).val→∀ t : Fin b,T.count (t.val+1) s≤T.count (t.val+1) r)) ∧
  (∀ s t,ES s t→SlotSpan (named s) (named t)) ∧
  (∀ s r,EC s r→
    ((named s).val.1.val+1=(β r).val→∀ t : Fin b,(named s).val.2≤t→T.count (t.val+1) r=N r) ∧
    ((β r).val+1=(named s).val.1.val→∀ t : Fin b,t<(named s).val.2→T.count (t.val+1) r=0))

theorem toPlan_checks (T : DPTrace cap N β named)
    (ER : R→R→Prop) (ES : S→S→Prop) (EC : S→R→Prop)
    (hNearR : ∀ r s,ER r s→Near (β r) (β s))
    (hNearC : ∀ s r,EC s r→Near (named s).val.1 (β r))
    (h : Checks T ER ES EC) :
    (∀ r s,ER r s→T.toPlan.RoleOK r s) ∧
    (∀ s t,ES s t→SlotSpan (named s) (named t)) ∧
    (∀ s r,EC s r→T.toPlan.CrossOK s r) := by
  refine ⟨?_,h.2.1,?_⟩
  · intro r s he
    refine ⟨hNearR r s he,?_,?_⟩
    · intro ha t
      rw [←T.count_prefix,←T.count_prefix]
      exact (h.1 r s he).1 ha t
    · intro ha t
      rw [←T.count_prefix,←T.count_prefix]
      exact (h.1 r s he).2 ha t
  · intro s r he
    refine ⟨hNearC s r he,?_,?_⟩
    · intro ha
      rw [←T.count_prefix]
      exact (h.2.2 s r he).1 ha (named s).val.2 le_rfl
    · intro ha t ht
      rw [←T.count_prefix]
      exact (h.2.2 s r he).2 ha t ht

theorem fromPlan_checks (ER : R→R→Prop) (ES : S→S→Prop) (EC : S→R→Prop)
    (hR : ∀ r s,ER r s→P.RoleOK r s)
    (hS : ∀ s t,ES s t→SlotSpan (named s) (named t))
    (hC : ∀ s r,EC s r→P.CrossOK s r) :
    Checks (fromPlan P) ER ES EC := by
  refine ⟨?_,hS,?_⟩
  · intro r s he
    refine ⟨?_,?_⟩
    · intro ha t
      rw [fromPlan_count,fromPlan_count]
      exact (hR r s he).2.1 ha t
    · intro ha t
      rw [fromPlan_count,fromPlan_count]
      exact (hR r s he).2.2 ha t
  · intro s r he
    refine ⟨?_,?_⟩
    · intro ha t ht
      rw [fromPlan_count,←P.card r,prefix_full_iff]
      intro x hx
      have hh := (hC s r he).2.1 ha
      rw [←P.card r,prefix_full_iff] at hh
      exact (hh x hx).trans ht
    · intro ha t ht
      rw [fromPlan_count]
      exact (hC s r he).2.2 ha t ht

theorem fixed_bucket_layout_iff_accepted_trace
    (ER : R→R→Prop) (ES : S→S→Prop) (EC : S→R→Prop)
    (hN : ∀ r s,ER r s→N r=N s)
    (hNearR : ∀ r s,ER r s→Near (β r) (β s))
    (hNearC : ∀ s r,EC s r→Near (named s).val.1 (β r)) :
    (∃ e : Vertex S N ≃ Slot q b cap,FixesBuckets (β:=β) (named:=named) e ∧ EdgeLayoutOK e ER ES EC) ↔
      ∃ T : DPTrace cap N β named,Checks T ER ES EC := by
  rw [fixed_bucket_layout_iff_prefix_plan ER ES EC hN hNearR hNearC]
  constructor
  · rintro ⟨P,hR,hS,hC⟩
    exact ⟨fromPlan P,fromPlan_checks P ER ES EC hR hS hC⟩
  · rintro ⟨T,hT⟩
    exact ⟨T.toPlan,toPlan_checks T ER ES EC hNearR hNearC hT⟩

theorem count_bounded (T : DPTrace cap N β named) (t : ℕ) (ht : t≤b) (r : R) :
    T.count t r≤N r := by
  rw [T.count_offsets t ht,←T.toPlan.card r]
  exact Finset.card_le_card (Finset.filter_subset _ _)

end DPTrace

end DP

end BandwidthSorted

#print axioms BandwidthSorted.rank_strict
#print axioms BandwidthSorted.rank_mem
#print axioms BandwidthSorted.rank_surj
#print axioms BandwidthSorted.rank_prefix
#print axioms BandwidthSorted.prefix_iff_rank
#print axioms BandwidthSorted.prefix_image
#print axioms BandwidthSorted.matching_prefix
#print axioms BandwidthSorted.rank_le_of_prefix
#print axioms BandwidthSorted.prefix_zero_iff
#print axioms BandwidthSorted.prefix_full_iff
#print axioms BandwidthSorted.matching_prefix_eq_card
#print axioms BandwidthSorted.span_iff_bucket
#print axioms BandwidthSorted.span_same_bucket
#print axioms BandwidthSorted.span_adjacent
#print axioms BandwidthSorted.span_symm
#print axioms BandwidthSorted.span_reverse_adjacent
#print axioms BandwidthSorted.Plan.layoutMap_injective
#print axioms BandwidthSorted.Plan.layoutMap_surjective
#print axioms BandwidthSorted.Plan.layout_named
#print axioms BandwidthSorted.Plan.layout_role
#print axioms BandwidthSorted.Plan.roleOK_span
#print axioms BandwidthSorted.Plan.crossOK_span
#print axioms BandwidthSorted.Plan.simultaneous_layout
#print axioms BandwidthSorted.Plan.offsetOf_injective
#print axioms BandwidthSorted.Plan.sorted_layout_fixes
#print axioms BandwidthSorted.Plan.fromLayout_roleOK
#print axioms BandwidthSorted.Plan.fromLayout_crossOK
#print axioms BandwidthSorted.Plan.fixed_bucket_layout_iff_prefix_plan
#print axioms BandwidthSorted.slotPos_div
#print axioms BandwidthSorted.slotPos_mod
#print axioms BandwidthSorted.slotPos_injective
#print axioms BandwidthSorted.standard_pos_lt
#print axioms BandwidthSorted.standardToFin_bijective
#print axioms BandwidthSorted.slot_span_positions
#print axioms BandwidthSorted.before_zero
#print axioms BandwidthSorted.before_end
#print axioms BandwidthSorted.before_step
#print axioms BandwidthSorted.before_prefix
#print axioms BandwidthSorted.trace_initial
#print axioms BandwidthSorted.trace_final
#print axioms BandwidthSorted.trace_step
#print axioms BandwidthSorted.trace_unique
#print axioms BandwidthSorted.DPTrace.mem_offsets
#print axioms BandwidthSorted.DPTrace.count_offsets
#print axioms BandwidthSorted.DPTrace.count_prefix
#print axioms BandwidthSorted.DPTrace.pickPlan_iff
#print axioms BandwidthSorted.DPTrace.fromPlan_count
#print axioms BandwidthSorted.DPTrace.toPlan_checks
#print axioms BandwidthSorted.DPTrace.fromPlan_checks
#print axioms BandwidthSorted.DPTrace.fixed_bucket_layout_iff_accepted_trace
#print axioms BandwidthSorted.DPTrace.count_bounded
