import BalabanComplete

namespace BalabanDegree
open BalabanForest
open scoped BigOperators
open Finset
noncomputable section
variable {p m B : ℕ} {w : Fin m→ℕ}

def AnyWitness {q : ℕ} (c : Vertex (p:=p) (B:=B) (w:=w)→Fin q) (v : Vertex (p:=p) (B:=B) (w:=w)) :=
  ∀ a, a≠c v→∃ u, Adj v u ∧ c u=a

theorem general_cover_bound {T : Type} [Fintype T] {q : ℕ}
    (c : Vertex (p:=p) (B:=B) (w:=w)→Fin q)
    (v : Vertex (p:=p) (B:=B) (w:=w)) (hw : AnyWitness c v)
    (f : T→Vertex (p:=p) (B:=B) (w:=w)) (hf : ∀ u, Adj v u→∃ t,f t=u) :
    q≤Fintype.card T+1 := by
  let g : Option T→Fin q := fun o=>match o with
    | none=>c v
    | some t=>c (f t)
  have hg : Function.Surjective g := by
    intro a
    by_cases h : a=c v
    · exact ⟨none,h.symm⟩
    · obtain ⟨u,hu,ha⟩ := hw a h
      obtain ⟨t,ht⟩ := hf u hu
      exact ⟨some t,by simp [g,ht,ha]⟩
  simpa using Fintype.card_le_of_surjective g hg

theorem general_two_neighbor_bound {q : ℕ} (c : Vertex (p:=p) (B:=B) (w:=w)→Fin q)
    (v a b : Vertex (p:=p) (B:=B) (w:=w)) (hw : AnyWitness c v)
    (h : ∀ u, Adj v u→u=a ∨ u=b) : q≤3 := by
  let f : Bool→Vertex (p:=p) (B:=B) (w:=w) := fun t=>if t then a else b
  have hf : ∀ u, Adj v u→∃ t,f t=u := by
    intro u hu
    rcases h u hu with rfl|rfl
    · exact ⟨true,rfl⟩
    · exact ⟨false,rfl⟩
  simpa using general_cover_bound c v hw f hf

theorem base_plus_bound {q : ℕ} (c : Vertex (p:=p) (B:=B) (w:=w)→Fin q)
    (j : Fin p) (t : Fin (P (B:=B) w)) (hw : AnyWitness c (.bp j t)) : q≤K (p:=p) w := by
  let f : Option (Other j) ⊕ Fin (BL (p:=p) w) → Vertex (p:=p) (B:=B) (w:=w) := fun a=>match a with
    | .inl none=>.star
    | .inl (some l)=>.bin l.val
    | .inr l=>.bl j t l
  have hf : ∀ u, Adj (.bp j t) u→∃ a,f a=u := by
    intro u hu
    cases u <;> simp [Adj,link,anchor] at hu
    case bin l => exact ⟨.inl (some ⟨l,Ne.symm hu⟩),rfl⟩
    case star => exact ⟨.inl none,rfl⟩
    case bl l t' b => obtain ⟨rfl,rfl⟩ := hu; exact ⟨.inr b,rfl⟩
  have h := general_cover_bound c (.bp j t) hw f hf
  simp only [Fintype.card_sum,Fintype.card_option,Fintype.card_fin,other_card] at h
  have hp : 0<p := by have := j.isLt; omega
  unfold BL at h
  unfold K R at h ⊢
  omega

theorem item_bound {q : ℕ} (c : Vertex (p:=p) (B:=B) (w:=w)→Fin q)
    (i : Fin m) (j : Fin p) (t : Fin (w i)) (hw : AnyWitness c (.it i j t)) : q≤K (p:=p) w := by
  let f : Bool ⊕ Fin (IL (p:=p) w) → Vertex (p:=p) (B:=B) (w:=w) := fun a=>match a with
    | .inl false=>.sel i
    | .inl true=>.bin j
    | .inr l=>.il i j t l
  have hf : ∀ u, Adj (.it i j t) u→∃ a,f a=u := by
    intro u hu
    cases u <;> simp [Adj,link,anchor] at hu
    case bin l => subst l; exact ⟨.inl true,rfl⟩
    case sel i' => subst i'; exact ⟨.inl false,rfl⟩
    case il i' j' t' l =>
      obtain ⟨h1,h2,h3⟩ := hu
      subst i'; subst j'; simp at h3; subst t'
      exact ⟨.inr l,rfl⟩
  have h := general_cover_bound c (.it i j t) hw f hf
  simp only [Fintype.card_sum,Fintype.card_bool,Fintype.card_fin] at h
  have hp : 0<p := by have := j.isLt; omega
  unfold IL at h
  unfold K R at h ⊢
  omega
theorem selector_bound {q : ℕ} (c : Vertex (p:=p) (B:=B) (w:=w)→Fin q) (hp : 2≤p)
    (i : Fin m) : AnyWitness c (.sel i) → q≤K (p:=p) w := by
  intro hw
  let f : Fin p×Fin (w i)→Vertex (p:=p) (B:=B) (w:=w) := fun a=>.it i a.1 a.2
  have hf : ∀ u, Adj (.sel i) u → ∃ a, f a=u := by
    intro u hu
    cases u <;> simp [Adj,link,anchor] at hu
    case it i' j t =>
      subst i'
      exact ⟨(j,t),rfl⟩
  have hb := general_cover_bound c (.sel i) hw f hf
  simp only [Fintype.card_prod,Fintype.card_fin] at hb
  have hW := Nat.mul_le_mul_left p (weight_le_total (w:=w) i)
  unfold K A R at ⊢
  rw [Nat.mul_add, Nat.mul_one]
  omega

theorem base_minus_bound {q : ℕ} (c : Vertex (p:=p) (B:=B) (w:=w)→Fin q) (hp : 2≤p)
    (j : Fin p) (t : Fin B) : AnyWitness c (.bm j t) → q≤K (p:=p) w := by
  intro hw
  let f : Option (Fin p)→Vertex (p:=p) (B:=B) (w:=w) := fun a=>match a with
    | none=>.star
    | some l=>.bin l
  have hf : ∀ u, Adj (.bm j t) u → ∃ a, f a=u := by
    intro u hu
    cases u <;> simp [Adj,link,anchor] at hu
    case bin l => exact ⟨some l,rfl⟩
    case star => exact ⟨none,rfl⟩
  have hb := general_cover_bound c (.bm j t) hw f hf
  simp only [Fintype.card_option,Fintype.card_fin] at hb
  unfold K A R at ⊢
  omega

theorem leaf_bound {q : ℕ} (c : Vertex (p:=p) (B:=B) (w:=w)→Fin q) (_hp : 2≤p) :
    (∀ j t l, AnyWitness c (.bl j t l)→q≤3) ∧
    (∀ i j t l, AnyWitness c (.il i j t l)→q≤3) ∧
    (∀ j, AnyWitness c (.dummy j)→q≤3) ∧
    (∀ j l, AnyWitness c (.cl j l)→q≤3) := by
  refine ⟨?_,?_,?_,?_⟩
  · intro j t l hw
    apply general_two_neighbor_bound c (.bl j t l) (.bp j t) (.bp j t) hw
    intro v hv
    cases v <;> simp [Adj,link,anchor] at hv
    case bp j' t' => obtain ⟨h1,h2⟩ := hv; subst j'; subst t'; simp
  · intro i j t l hw
    apply general_two_neighbor_bound c (.il i j t l) (.it i j t) (.ctrl j) hw
    intro v hv
    cases v <;> simp [Adj,link,anchor] at hv
    case ctrl j' => subst j'; simp
    case it i' j' t' =>
      obtain ⟨hij,hjj,htt⟩ := hv
      subst i'
      subst j'
      subst t'
      simp
  · intro j hw
    apply general_two_neighbor_bound c (.dummy j) (.bin j) (.bin j) hw
    intro v hv
    cases v <;> simp [Adj,link,anchor] at hv
    case bin j' => subst j'; simp
  · intro j l hw
    apply general_two_neighbor_bound c (.cl j l) (.ctrl j) (.ctrl j) hw
    intro v hv
    cases v <;> simp [Adj,link,anchor] at hv
    case ctrl j' => subst j'; simp


theorem all_outside_bound {q : ℕ} (c : Vertex (p:=p) (B:=B) (w:=w)→Fin q)
    (hp : 2≤p) (v : Vertex (p:=p) (B:=B) (w:=w)) (hv : ¬anchor v)
    (hw : AnyWitness c v) : q≤K (p:=p) w := by
  have hleaf := leaf_bound c hp
  have hk := (K_large (w:=w) hp).le
  cases v <;> simp [anchor] at hv
  case bp j t => exact base_plus_bound c j t hw
  case bm j t => exact base_minus_bound c hp j t hw
  case bl j t l => exact (hleaf.1 j t l hw).trans hk
  case sel i => exact selector_bound c hp i hw
  case it i j t => exact item_bound c i j t hw
  case il i j t l => exact (hleaf.2.1 i j t l hw).trans hk
  case dummy j => exact (hleaf.2.2.1 j hw).trans hk
  case cl j l => exact (hleaf.2.2.2 j l hw).trans hk

theorem no_higher_bcolor {q : ℕ} (c : Vertex (p:=p) (B:=B) (w:=w)→Fin q)
    (hp : 2≤p) (hq : K (p:=p) w<q) (hc : ∀ a, ∃ v, c v=a ∧ AnyWitness c v) : False := by
  have h (a : Fin q) : ∃ n : Named p,c (namedVertex n)=a := by
    obtain ⟨v,hv,hw⟩ := hc a
    have ha : anchor v := by
      by_contra h
      exact (not_le_of_gt hq) (all_outside_bound c hp v h hw)
    obtain ⟨n,rfl⟩ := anchor_range v ha
    exact ⟨n,hv⟩
  have hcard := Fintype.card_le_of_surjective (fun n : Named p=>c (namedVertex n)) h
  simp [Named] at hcard
  unfold K R at hq
  omega

theorem at_least_packing_iff (hp : 2≤p) (hB : 1≤B) (hW : W w=p*B) :
    (∃ q : ℕ, K (p:=p) w≤q ∧
      ∃ c : Vertex (p:=p) (B:=B) (w:=w)→Fin q,
        (∀ u v,Adj u v→c u≠c v) ∧ ∀ a,∃ v,c v=a ∧ AnyWitness c v) ↔
      ∃ f : Fin m→Fin p,∀ j,∑ i∈univ.filter (fun i=>f i=j),w i=B := by
  constructor
  · rintro ⟨q,hq,c,hp',hw⟩
    have he : q=K (p:=p) w := by
      by_contra h
      exact no_higher_bcolor c hp (by omega) hw
    subst q
    exact exact_packing_sound c ⟨hp',hw⟩ hp hB hW
  · intro h
    obtain ⟨c,hc⟩ := (BalabanComplete.exact_packing_iff (w:=w) hp hB hW).mpr h
    exact ⟨_,le_rfl,c,hc.1,hc.2⟩

end
end BalabanDegree
#print axioms BalabanDegree.general_cover_bound
#print axioms BalabanDegree.general_two_neighbor_bound
#print axioms BalabanDegree.base_plus_bound
#print axioms BalabanDegree.item_bound
#print axioms BalabanDegree.selector_bound
#print axioms BalabanDegree.base_minus_bound
#print axioms BalabanDegree.leaf_bound
#print axioms BalabanDegree.all_outside_bound
#print axioms BalabanDegree.no_higher_bcolor
#print axioms BalabanDegree.at_least_packing_iff
