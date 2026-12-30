import Mathlib.Tactic
import Mathlib.Data.Finset.Card
namespace Switching.Shape
set_option maxHeartbeats 0
variable {V : Type*} [DecidableEq V]
theorem pair_of_card_two (e : Finset V) (he : e.card=2) {u v : V} (hu : u∈e) (hv : v∈e) (hne : u≠v) :
    e={u,v} := by
  have hs : ({u,v} : Finset V)⊆e := by intro x hx; simpa using (Finset.mem_insert.mp hx).elim (fun h=>h ▸ hu) (fun h=>(Finset.mem_singleton.mp h) ▸ hv)
  exact (Finset.eq_of_subset_of_card_le hs (by rw [Finset.card_pair hne,he])).symm
theorem second_of_card_two (e : Finset V) (he : e.card=2) (v : V) (hv : v∈e) :
    ∃ w∈e,w≠v ∧ e={v,w} := by
  classical
  have h : ∃ w∈e,w≠v := by
    by_contra h
    push Not at h
    have hs : e⊆{v} := fun x hx=>Finset.mem_singleton.mpr (h x hx)
    have hh := Finset.card_le_card hs
    simp [he] at hh
  obtain ⟨w,hw,hne⟩ := h
  exact ⟨w,hw,hne,pair_of_card_two e he hv hw hne.symm⟩
theorem star_or_triangle (S : Finset (Finset V)) (hne : S.Nonempty)
    (hsize : ∀ e∈S,e.card=2)
    (hmeet : ∀ e∈S,∀ f∈S,(e∩f).Nonempty) :
    (∃ u,∀ e∈S,u∈e) ∨
    (∃ u v w : V,u≠v ∧ u≠w ∧ v≠w ∧ S={{u,v},{v,w},{u,w}}) := by
  classical
  by_cases h : ∃ u,∀ e∈S,u∈e
  · exact Or.inl h
  · right
    push Not at h
    obtain ⟨e,he⟩ := hne
    obtain ⟨u,v,huv,hev⟩ := Finset.card_eq_two.mp (hsize e he)
    subst e
    obtain ⟨f,hf,huf⟩ := h u
    have hvf : v∈f := by
      obtain ⟨x,hx⟩ := hmeet {u,v} he f hf
      obtain ⟨hx1,hx2⟩ := Finset.mem_inter.mp hx
      rcases Finset.mem_insert.mp hx1 with rfl|hx'
      · contradiction
      · have h := Finset.mem_singleton.mp hx'
        simpa [h] using hx2
    obtain ⟨w,hwf,hwv,hfw⟩ := second_of_card_two f (hsize f hf) v hvf
    have huw : u≠w := by intro hh; exact huf (hh ▸ hwf)
    subst f
    obtain ⟨g,hg,hvg⟩ := h v
    have hug : u∈g := by
      obtain ⟨x,hx⟩ := hmeet {u,v} he g hg
      obtain ⟨hx1,hx2⟩ := Finset.mem_inter.mp hx
      rcases Finset.mem_insert.mp hx1 with rfl|hx'
      · exact hx2
      · exact False.elim (hvg ((Finset.mem_singleton.mp hx') ▸ hx2))
    have hwg : w∈g := by
      obtain ⟨x,hx⟩ := hmeet {v,w} hf g hg
      obtain ⟨hx1,hx2⟩ := Finset.mem_inter.mp hx
      rcases Finset.mem_insert.mp hx1 with rfl|hx'
      · contradiction
      · exact (Finset.mem_singleton.mp hx') ▸ hx2
    have hge := pair_of_card_two g (hsize g hg) hug hwg huw
    subst g
    refine ⟨u,v,w,huv,huw,hwv.symm,?_⟩
    ext t
    constructor
    · intro ht
      by_cases htu:u∈t
      · obtain ⟨x,hx⟩ := hmeet {v,w} hf t ht
        obtain ⟨hx1,hx2⟩ := Finset.mem_inter.mp hx
        rcases Finset.mem_insert.mp hx1 with rfl|hx'
        · have heq := pair_of_card_two t (hsize t ht) htu hx2 huv
          simp [heq]
        · have h := (Finset.mem_singleton.mp hx') ▸ hx2
          have heq := pair_of_card_two t (hsize t ht) htu h huw
          simp [heq]
      · obtain ⟨x,hx⟩ := hmeet {u,v} he t ht
        obtain ⟨hx1,hx2⟩ := Finset.mem_inter.mp hx
        have htv : v∈t := by
          rcases Finset.mem_insert.mp hx1 with rfl|hx'
          · contradiction
          · exact (Finset.mem_singleton.mp hx') ▸ hx2
        obtain ⟨x,hx⟩ := hmeet {u,w} hg t ht
        obtain ⟨hx1,hx2⟩ := Finset.mem_inter.mp hx
        have htw : w∈t := by
          rcases Finset.mem_insert.mp hx1 with rfl|hx'
          · contradiction
          · exact (Finset.mem_singleton.mp hx') ▸ hx2
        have heq := pair_of_card_two t (hsize t ht) htv htw hwv.symm
        simp [heq]
    · intro ht
      simp only [Finset.mem_insert,Finset.mem_singleton] at ht
      rcases ht with rfl|rfl|rfl <;> assumption
abbrev Incident (S : Finset (Finset V)) := {v:V // ∃ e∈S,v∈e}
theorem star_transition (S : Finset (Finset V)) (hsize : ∀ e∈S,e.card=2)
    (u : V) (hu : ∀ e∈S,u∈e)
    (x y : Incident S) :
    (x.val≠y.val ∧ ({x.val,y.val} : Finset V)∈S) ↔
      (x.val=u ∧ y.val≠u) ∨ (x.val≠u ∧ y.val=u) := by
  constructor
  · rintro ⟨hne,hmem⟩
    have hh := hu _ hmem
    rcases Finset.mem_insert.mp hh with hx|hy
    · exact Or.inl ⟨hx.symm,by intro h;exact hne (hx.symm.trans h.symm)⟩
    · have hh := Finset.mem_singleton.mp hy
      exact Or.inr ⟨fun h=>hne (h.trans hh),hh.symm⟩
  · rintro (⟨hx,hy⟩|⟨hx,hy⟩)
    · refine ⟨fun he=>hy (he.symm.trans hx),?_⟩
      obtain ⟨e,he,hye⟩ := y.property
      have h := pair_of_card_two e (hsize e he) (hu e he) hye hy.symm
      rw [hx,←h]
      exact he
    · refine ⟨fun he=>hx (he.trans hy),?_⟩
      obtain ⟨e,he,hxe⟩ := x.property
      have h := pair_of_card_two e (hsize e he) hxe (hu e he) hx
      rw [hy,←h]
      exact he
def starClass {S : Finset (Finset V)} (u : V) (x : Incident S) : Option V := if x.val=u then none else some u
def starCharge {S : Finset (Finset V)} (u : V) (d : Finset V→ℚ) (x : Incident S) : ℚ :=
  if x.val=u then 0 else d {u,x.val}
theorem star_representation (S : Finset (Finset V)) (hsize : ∀ e∈S,e.card=2)
    (u : V) (hu : ∀ e∈S,u∈e) (d : Finset V→ℚ) :
    ∃ (cls : Incident S→Option V) (c : Incident S→ℚ),
      (∀ x y, (x.val≠y.val ∧ ({x.val,y.val} : Finset V)∈S) ↔ cls x≠cls y) ∧
      (∀ x y,cls x≠cls y→c x+c y=d {x.val,y.val}) := by
  refine ⟨starClass u,starCharge u d,?_,?_⟩
  · intro x y
    rw [star_transition S hsize u hu]
    by_cases hx:x.val=u <;> by_cases hy:y.val=u <;> simp [starClass,hx,hy]
  · intro x y h
    by_cases hx:x.val=u <;> by_cases hy:y.val=u <;> simp [starClass,hx,hy] at h
    · simp [starCharge,hx,hy]
    · simp [starCharge,hx,hy,Finset.pair_comm u x.val]
def triCharge (u v w : V) (d : Finset V→ℚ) (x : V) : ℚ :=
  if x=u then (d {u,v}+d {u,w}-d {v,w})/2
  else if x=v then (d {u,v}+d {v,w}-d {u,w})/2
  else (d {u,w}+d {v,w}-d {u,v})/2
theorem tri_incident (u v w : V) (x : Incident ({ {u,v},{v,w},{u,w} } : Finset (Finset V))) :
    x.val=u ∨ x.val=v ∨ x.val=w := by
  obtain ⟨e,he,hx⟩ := x.property
  simp only [Finset.mem_insert,Finset.mem_singleton] at he
  rcases he with rfl|rfl|rfl <;> simp only [Finset.mem_insert,Finset.mem_singleton] at hx <;> tauto
theorem triangle_representation (u v w : V) (huv : u≠v) (huw : u≠w) (hvw : v≠w)
    (d : Finset V→ℚ) :
    ∃ (cls : Incident ({{u,v},{v,w},{u,w}} : Finset (Finset V))→Option V)
      (c : Incident ({{u,v},{v,w},{u,w}} : Finset (Finset V))→ℚ),
      (∀ x y, (x.val≠y.val ∧ ({x.val,y.val} : Finset V)∈({{u,v},{v,w},{u,w}} : Finset (Finset V))) ↔ cls x≠cls y) ∧
      (∀ x y,cls x≠cls y→c x+c y=d {x.val,y.val}) := by
  refine ⟨fun x=>some x.val,fun x=>triCharge u v w d x.val,?_,?_⟩
  · intro x y
    simp only [ne_eq,Option.some.injEq]
    constructor
    · exact And.left
    · intro h
      refine ⟨h,?_⟩
      rcases tri_incident u v w x with hx|hx|hx <;>
      rcases tri_incident u v w y with hy|hy|hy <;>
        simp [hx,hy,Finset.pair_comm,huv,huw,hvw] at h ⊢
  · intro x y h
    change some x.val≠some y.val at h
    simp only [ne_eq,Option.some.injEq] at h
    rcases tri_incident u v w x with hx|hx|hx <;>
    rcases tri_incident u v w y with hy|hy|hy <;>
      simp [triCharge,hx,hy,huv,huw,hvw,Ne.symm huv,Ne.symm huw,Ne.symm hvw,Finset.pair_comm] at h ⊢ <;> ring
theorem shape_representation (S : Finset (Finset V)) (hne : S.Nonempty)
    (hsize : ∀ e∈S,e.card=2)
    (hmeet : ∀ e∈S,∀ f∈S,(e∩f).Nonempty)
    (d : Finset V→ℚ) (hd : ∀ e∈S,0≤d e) :
    ∃ (cls : Incident S→Option V) (c : Incident S→ℚ),
      (∀ x y, (x.val≠y.val ∧ ({x.val,y.val} : Finset V)∈S) ↔ cls x≠cls y) ∧
      (∀ x y,cls x≠cls y→c x+c y=d {x.val,y.val} ∧ 0≤c x+c y) := by
  have h : ∃ (cls : Incident S→Option V) (c : Incident S→ℚ),
      (∀ x y, (x.val≠y.val ∧ ({x.val,y.val} : Finset V)∈S) ↔ cls x≠cls y) ∧
      (∀ x y,cls x≠cls y→c x+c y=d {x.val,y.val}) := by
    rcases star_or_triangle S hne hsize hmeet with ⟨u,hu⟩|⟨u,v,w,huv,huw,hvw,rfl⟩
    · exact star_representation S hsize u hu d
    · exact triangle_representation u v w huv huw hvw d
  obtain ⟨cls,c,hcls,hc⟩ := h
  exact ⟨cls,c,hcls,fun x y h=>⟨hc x y h,by rw [hc x y h]; exact hd _ ((hcls x y).2 h).2⟩⟩
end Switching.Shape
#print axioms Switching.Shape.pair_of_card_two
#print axioms Switching.Shape.second_of_card_two
#print axioms Switching.Shape.star_or_triangle
#print axioms Switching.Shape.star_transition
#print axioms Switching.Shape.star_representation
#print axioms Switching.Shape.tri_incident
#print axioms Switching.Shape.triangle_representation
#print axioms Switching.Shape.shape_representation
