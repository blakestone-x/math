import Mathlib.Tactic
namespace CQ
set_option linter.unusedSectionVars false
open Finset
noncomputable section
variable {R V C:Type*} [DecidableEq R] [Fintype V] [DecidableEq V] [DecidableEq C]
abbrev Atom (R V C:Type*) := R × List (V ⊕ C)
abbrev Fact (R C:Type*) := R × List C
abbrev Query (R V C:Type*) := Finset (Atom R V C)
abbrev DB (R C:Type*) := Finset (Fact R C)

def term (h:V→C) : V ⊕ C→C := Sum.elim h id

def ground (h:V→C) (a:Atom R V C) : Fact R C := (a.1,a.2.map (term h))

def im (q:Query R V C) (h:V→C): DB R C := q.image (ground h)

def Occurs (q:Query R V C):Prop := ∀ x:V,∃ a∈q,Sum.inl x∈a.2

def supports (q:Query R V C) (D:DB R C):Prop := ∃ h:V→C,im q h⊆D

def minimal (q:Query R V C) (S:DB R C):Prop :=
  supports q S ∧ ∀ T⊂S,¬supports q T

def active (D:DB R C):Finset C := D.biUnion (fun a=>a.2.toFinset)

def maps (D:DB R C):Finset (V→C) :=
  (univ:Finset (V→active D)).image (fun h x=>(h x).val)

def homs (q:Query R V C) (D:DB R C):Finset (V→C) :=
  (maps (V:=V) D).filter (fun h=>im q h⊆D)

def minSupports (q:Query R V C) (D:DB R C):Finset (DB R C) := by
  classical
  exact D.powerset.filter (minimal q)

theorem mem_active (q:Query R V C) (h:V→C) (D:DB R C)
    (ho:Occurs q) (hh:im q h⊆D) (x:V) : h x∈active D := by
  obtain ⟨a,ha,hx⟩:=ho x
  have hD:ground h a∈D:=hh (Finset.mem_image_of_mem _ ha)
  apply Finset.mem_biUnion.mpr
  refine ⟨ground h a,hD,?_⟩
  simp [ground]
  exact Or.inl ⟨x,hx,rfl⟩

theorem mem_homs (q:Query R V C) (D:DB R C) (ho:Occurs q) (h:V→C) :
    h∈homs q D ↔ im q h⊆D := by
  unfold homs
  constructor
  · exact fun hm=>(Finset.mem_filter.mp hm).2
  · intro hh
    refine Finset.mem_filter.mpr ⟨?_,hh⟩
    unfold maps
    let f:V→active D:=fun x=>⟨h x,mem_active q h D ho hh x⟩
    exact Finset.mem_image.mpr ⟨f,Finset.mem_univ f,rfl⟩

@[simp] theorem mem_minSupports (q:Query R V C) (D S:DB R C) :
    S∈minSupports q D ↔ S⊆D ∧ minimal q S := by
  classical
  simp [minSupports]

theorem image_support (q:Query R V C) (h:V→C) : supports q (im q h) := ⟨h,Finset.Subset.rfl⟩

theorem support_mono (q:Query R V C) {D E:DB R C} (h: D⊆E) :
    supports q D→supports q E := by
  rintro ⟨f,hf⟩; exact ⟨f,hf.trans h⟩

theorem minimal_image (q:Query R V C) (S:DB R C) (hS:minimal q S) :
    ∃ h:V→C,im q h=S := by
  obtain ⟨⟨h,hh⟩,hmin⟩:=hS
  refine ⟨h,?_⟩
  by_contra hn
  exact hmin (im q h) (Finset.ssubset_iff_subset_ne.mpr ⟨hh,hn⟩) (image_support q h)

def goodHoms (q:Query R V C) (D:DB R C):Finset (V→C) :=
  (homs q D).filter (fun h=>im q h∈minSupports q D)

theorem good_image_eq (q:Query R V C) (D:DB R C) (ho:Occurs q) :
    (goodHoms q D).image (im q)=minSupports q D := by
  ext S
  constructor
  · intro h
    obtain ⟨f,hf,rfl⟩:=Finset.mem_image.mp h
    exact (Finset.mem_filter.mp hf).2
  · intro hS
    have hs:=(mem_minSupports q D S).mp hS
    obtain ⟨f,hf⟩:=minimal_image q S hs.2
    refine Finset.mem_image.mpr ⟨f,Finset.mem_filter.mpr ⟨?_,by simpa [hf] using hS⟩,hf⟩
    exact (mem_homs q D ho f).mpr (by rw [hf]; exact hs.1)

theorem count_iff (q:Query R V C) (D:DB R C) (ho:Occurs q) :
    (homs q D).card=(minSupports q D).card ↔
      (∀ h∈homs q D,im q h∈minSupports q D) ∧
      Set.InjOn (im q) (↑(homs q D):Set (V→C)) := by
  let H:=homs q D
  let G:=goodHoms q D
  have hg:G⊆H:=Finset.filter_subset _ _
  have hi:G.image (im q)=minSupports q D:=good_image_eq q D ho
  have h1:=Finset.card_le_card hg
  have h2:=Finset.card_image_le (s:=G) (f:=im q)
  rw [hi] at h2
  constructor
  · intro he
    change H.card=(minSupports q D).card at he
    have heG:G=H:=Finset.eq_of_subset_of_card_le hg (by omega)
    have hh : ∀ h∈H, im q h∈minSupports q D := by
      intro h hh
      rw [←heG] at hh
      exact (Finset.mem_filter.mp hh).2
    refine ⟨hh,?_⟩
    rw [heG] at hi
    apply Finset.card_image_iff.mp
    rw [hi,he]
  · rintro ⟨hgood,hinj⟩
    have heG:G=H:=Finset.Subset.antisymm hg (fun h hh=>Finset.mem_filter.mpr ⟨hh,hgood h hh⟩)
    rw [heG] at hi
    rw [←hi,Finset.card_image_of_injOn hinj]

def Property (q:Query R V C):Prop :=
  ∀ D:DB R C,(homs q D).card=(minSupports q D).card

def ComparableFree (q:Query R V C):Prop :=
  ∀ h g:V→C,im q h⊆im q g→h=g

theorem certificate_iff (q:Query R V C) (ho:Occurs q) : Property q ↔ ComparableFree q := by
  constructor
  · intro hprop h g hle
    let D:=im q g
    have hh:h∈homs q D:=(mem_homs q D ho h).mpr hle
    have hg:g∈homs q D:=(mem_homs q D ho g).mpr Finset.Subset.rfl
    have hc:=(count_iff q D ho).mp (hprop D)
    have hmin:=((mem_minSupports q D (im q g)).mp (hc.1 g hg)).2
    have he:im q h=im q g := by
      by_contra he
      exact hmin.2 _ (Finset.ssubset_iff_subset_ne.mpr ⟨hle,he⟩) (image_support q h)
    exact hc.2 hh hg he
  · intro hf D
    apply (count_iff q D ho).mpr
    constructor
    · intro h hh
      apply (mem_minSupports q D _).mpr
      refine ⟨(mem_homs q D ho h).mp hh,image_support q h,?_⟩
      intro T hT hS
      obtain ⟨g,hg⟩:=hS
      have hsub:im q g⊆im q h:=hg.trans hT.1
      have he:=hf g h hsub
      subst g
      exact (Finset.ssubset_iff_subset_ne.mp hT).2 (Finset.Subset.antisymm hT.1 hg)
    · intro h _ g _ he
      exact hf h g (he ▸ Finset.Subset.rfl)

theorem failure_iff (q:Query R V C) (ho:Occurs q) :
    ¬Property q ↔ ∃ h g:V→C,h≠g ∧ im q h⊆im q g := by
  classical
  rw [certificate_iff q ho]
  unfold ComparableFree
  push Not
  tauto

end
end CQ

#print axioms CQ.mem_active
#print axioms CQ.mem_homs
#print axioms CQ.mem_minSupports
#print axioms CQ.image_support
#print axioms CQ.support_mono
#print axioms CQ.minimal_image
#print axioms CQ.good_image_eq
#print axioms CQ.count_iff
#print axioms CQ.certificate_iff
#print axioms CQ.failure_iff
