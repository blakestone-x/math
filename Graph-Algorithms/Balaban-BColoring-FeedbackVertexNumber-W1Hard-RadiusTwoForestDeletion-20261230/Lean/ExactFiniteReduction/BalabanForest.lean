import Mathlib.Data.Fintype.BigOperators
import Mathlib.Data.Fintype.Sigma
import Mathlib.SetTheory.Cardinal.Finite
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Data.Finset.Card
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FinCases

namespace BalabanForest
open scoped BigOperators
open Finset
noncomputable section

variable {p m B : ℕ} (w : Fin m → ℕ)

def W := ∑ i,w i
def A := p*(W w+1)
def R := 2*p+1
def K := A (p:=p) w+R (p:=p)
def P := W w+1-B
def BL := K (p:=p) w-1-p
def IL := K (p:=p) w-3

inductive V : Type
  | bin : Fin p → V
  | ctrl : Fin p → V
  | star : V
  | bp : Fin p → Fin (P (B:=B) w) → V
  | bm : Fin p → Fin B → V
  | bl : Fin p → Fin (P (B:=B) w) → Fin (BL (p:=p) w) → V
  | sel : Fin m → V
  | it : (i : Fin m) → Fin p → Fin (w i) → V
  | il : (i : Fin m) → Fin p → Fin (w i) → Fin (IL (p:=p) w) → V
  | dummy : Fin p → V
  | cl : Fin p → Fin (A (p:=p) w) → V
  deriving DecidableEq


variable {w : Fin m→ℕ}
abbrev Vertex := V (p:=p) (B:=B) w

def anchor : Vertex (p:=p) (B:=B) (w:=w) → Prop
  | .bin _ | .ctrl _ | .star => True
  | _ => False

def link : Vertex (p:=p) (B:=B) (w:=w) → Vertex (p:=p) (B:=B) (w:=w) → Prop
  | .bp _ _, .star | .bm _ _, .star => True
  | .bp j _, .bin l | .bm j _, .bin l => j≠l
  | .bl j t _, .bp l u => j=l ∧ t=u
  | .it i _ _, .sel i' => i=i'
  | .it _ j _, .bin j' => j=j'
  | .il i j t _, .it i' j' t' => ∃ h : i=i', j=j' ∧ h ▸ t=t'
  | .il _ j _ _, .ctrl j' => j=j'
  | .dummy j, .bin j' => j=j'
  | .cl j _, .ctrl j' => j=j'
  | _,_ => False

def Adj (u v : Vertex (p:=p) (B:=B) (w:=w)) : Prop :=
  (anchor u ∧ anchor v ∧ u≠v) ∨ link u v ∨ link v u

theorem adj_symm (u v : Vertex (p:=p) (B:=B) (w:=w)) : Adj u v ↔ Adj v u := by
  unfold Adj
  constructor <;> rintro (⟨h1,h2,h3⟩|h|h)
  · exact Or.inl ⟨h2,h1,Ne.symm h3⟩
  · exact Or.inr (Or.inr h)
  · exact Or.inr (Or.inl h)
  · exact Or.inl ⟨h2,h1,Ne.symm h3⟩
  · exact Or.inr (Or.inr h)
  · exact Or.inr (Or.inl h)

theorem adj_irrefl (v : Vertex (p:=p) (B:=B) (w:=w)) : ¬Adj v v := by
  cases v <;> simp [Adj,link,anchor]

abbrev Color := Fin (K (p:=p) w)
abbrev Coloring := Vertex (p:=p) (B:=B) (w:=w) → Color (p:=p) (w:=w)
def Proper (c : Coloring (p:=p) (B:=B) (w:=w)) := ∀ u v, Adj u v → c u≠c v
def Witness (c : Coloring (p:=p) (B:=B) (w:=w)) (v : Vertex (p:=p) (B:=B) (w:=w)) :=
  ∀ q, q≠c v → ∃ u, Adj v u ∧ c u=q
def BColor (c : Coloring (p:=p) (B:=B) (w:=w)) :=
  Proper c ∧ ∀ q, ∃ v, c v=q ∧ Witness c v
def Relevant (c : Coloring (p:=p) (B:=B) (w:=w)) (q : Color (p:=p) (w:=w)) :=
  ∀ j, q≠c (.ctrl j)

theorem anchor_distinct (c : Coloring (p:=p) (B:=B) (w:=w)) (hc : Proper c)
    (u v : Vertex (p:=p) (B:=B) (w:=w)) (hu : anchor u) (hv : anchor v) (h : u≠v) :
    c u≠c v := hc u v (Or.inl ⟨hu,hv,h⟩)

theorem ctrl_injective (c : Coloring (p:=p) (B:=B) (w:=w)) (hc : Proper c) :
    Function.Injective (fun j : Fin p=>c (.ctrl j)) := by
  intro j l he
  by_contra h
  exact anchor_distinct c hc (.ctrl j) (.ctrl l) trivial trivial (by simpa using h) he

theorem relevant_item_selector (c : Coloring (p:=p) (B:=B) (w:=w)) (hc : Proper c)
    (i : Fin m) (j : Fin p) (t : Fin (w i))
    (hw : Witness c (.it i j t)) (hr : Relevant c (c (.it i j t))) :
    c (.sel i)=c (.ctrl j) := by
  obtain ⟨v,hv,hcol⟩ := hw (c (.ctrl j)) (Ne.symm (hr j))
  cases v <;> simp [Adj,link,anchor] at hv
  case bin l =>
    subst l
    exact False.elim (anchor_distinct c hc (.bin j) (.ctrl j) trivial trivial (by simp) hcol)
  case sel i' =>
    subst i'
    exact hcol
  case il i' j' t' l =>
    obtain ⟨h,hj,ht⟩ := hv
    subst i'
    subst j'
    exact False.elim (hc (.il i j t' l) (.ctrl j) (by simp [Adj,link,anchor]) hcol)

theorem witness_cover_bound {T : Type} [Fintype T] (c : Coloring (p:=p) (B:=B) (w:=w))
    (v : Vertex (p:=p) (B:=B) (w:=w)) (hw : Witness c v)
    (f : T→Vertex (p:=p) (B:=B) (w:=w)) (hf : ∀ u, Adj v u → ∃ t, f t=u) :
    K (p:=p) w≤Fintype.card T+1 := by
  let g : Option T→ Color (p:=p) (w:=w) := fun o=>match o with
    | none=>c v
    | some t=>c (f t)
  have hg : Function.Surjective g := by
    intro q
    by_cases h : q=c v
    · exact ⟨none,h.symm⟩
    · obtain ⟨u,hu,hcol⟩ := hw q h
      obtain ⟨t,ht⟩ := hf u hu
      exact ⟨some t,by simp [g,ht,hcol]⟩
  simpa [g] using Fintype.card_le_of_surjective g hg

theorem witness_two_neighbors (c : Coloring (p:=p) (B:=B) (w:=w))
    (v a b : Vertex (p:=p) (B:=B) (w:=w)) (hw : Witness c v)
    (h : ∀ u, Adj v u → u=a ∨ u=b) : K (p:=p) w≤3 := by
  let f : Bool→Vertex (p:=p) (B:=B) (w:=w) := fun t=>if t then a else b
  have h1 : ∀ u, Adj v u → ∃ t, f t=u := by
    intro u hu
    rcases h u hu with rfl|rfl
    · exact ⟨true,rfl⟩
    · exact ⟨false,rfl⟩
  simpa using witness_cover_bound c v hw f h1

theorem K_large (hp : 2≤p) : 3<K (p:=p) w := by
  unfold K R
  omega

theorem weight_le_total (i : Fin m) : w i≤W w := by
  unfold W
  exact Finset.single_le_sum (fun _ _=>Nat.zero_le _) (mem_univ i)

theorem selector_not_witness (c : Coloring (p:=p) (B:=B) (w:=w)) (hp : 2≤p)
    (i : Fin m) : ¬Witness c (.sel i) := by
  intro hw
  let f : Fin p×Fin (w i)→Vertex (p:=p) (B:=B) (w:=w) := fun a=>.it i a.1 a.2
  have hf : ∀ u, Adj (.sel i) u → ∃ a, f a=u := by
    intro u hu
    cases u <;> simp [Adj,link,anchor] at hu
    case it i' j t =>
      subst i'
      exact ⟨(j,t),rfl⟩
  have hb := witness_cover_bound c (.sel i) hw f hf
  simp only [Fintype.card_prod,Fintype.card_fin] at hb
  have hW := Nat.mul_le_mul_left p (weight_le_total (w:=w) i)
  unfold K A R at hb
  rw [Nat.mul_add, Nat.mul_one] at hb
  omega

theorem base_minus_not_witness (c : Coloring (p:=p) (B:=B) (w:=w)) (hp : 2≤p)
    (j : Fin p) (t : Fin B) : ¬Witness c (.bm j t) := by
  intro hw
  let f : Option (Fin p)→Vertex (p:=p) (B:=B) (w:=w) := fun a=>match a with
    | none=>.star
    | some l=>.bin l
  have hf : ∀ u, Adj (.bm j t) u → ∃ a, f a=u := by
    intro u hu
    cases u <;> simp [Adj,link,anchor] at hu
    case bin l => exact ⟨some l,rfl⟩
    case star => exact ⟨none,rfl⟩
  have hb := witness_cover_bound c (.bm j t) hw f hf
  simp only [Fintype.card_option,Fintype.card_fin] at hb
  unfold K A R at hb
  omega

theorem leaf_not_witness (c : Coloring (p:=p) (B:=B) (w:=w)) (hp : 2≤p) :
    (∀ j t l, ¬Witness c (.bl j t l)) ∧
    (∀ i j t l, ¬Witness c (.il i j t l)) ∧
    (∀ j, ¬Witness c (.dummy j)) ∧
    (∀ j l, ¬Witness c (.cl j l)) := by
  have hk := K_large (w:=w) hp
  refine ⟨?_,?_,?_,?_⟩
  · intro j t l hw
    apply (not_le_of_gt hk)
    apply witness_two_neighbors c (.bl j t l) (.bp j t) (.bp j t) hw
    intro v hv
    cases v <;> simp [Adj,link,anchor] at hv
    case bp j' t' => obtain ⟨h1,h2⟩ := hv; subst j'; subst t'; simp
  · intro i j t l hw
    apply (not_le_of_gt hk)
    apply witness_two_neighbors c (.il i j t l) (.it i j t) (.ctrl j) hw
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
    apply (not_le_of_gt hk)
    apply witness_two_neighbors c (.dummy j) (.bin j) (.bin j) hw
    intro v hv
    cases v <;> simp [Adj,link,anchor] at hv
    case bin j' => subst j'; simp
  · intro j l hw
    apply (not_le_of_gt hk)
    apply witness_two_neighbors c (.cl j l) (.ctrl j) (.ctrl j) hw
    intro v hv
    cases v <;> simp [Adj,link,anchor] at hv
    case ctrl j' => subst j'; simp

def pickBin (c : Coloring (p:=p) (B:=B) (w:=w)) (hp : 0<p) (i : Fin m) : Fin p :=
  if h : ∃ j, c (.sel i)=c (.ctrl j) then Classical.choose h else ⟨0,hp⟩

theorem pickBin_eq (c : Coloring (p:=p) (B:=B) (w:=w)) (hc : Proper c) (hp : 0<p)
    (i : Fin m) (j : Fin p) (hj : c (.sel i)=c (.ctrl j)) : pickBin c hp i=j := by
  unfold pickBin
  rw [dif_pos ⟨j,hj⟩]
  exact ctrl_injective c hc ((Classical.choose_spec (show ∃ l, c (.sel i)=c (.ctrl l) from ⟨j,hj⟩)).symm.trans hj)

abbrev Candidate := (Option (Fin p)) ⊕ ((Fin p × Fin (P (B:=B) w)) ⊕ (Σ i : Fin m, Fin (w i)))

def candidateVertex (c : Coloring (p:=p) (B:=B) (w:=w)) (hp : 0<p) :
    Candidate (p:=p) (B:=B) (w:=w) → Vertex (p:=p) (B:=B) (w:=w)
  | .inl none=>.star
  | .inl (some j)=>.bin j
  | .inr (.inl a)=>.bp a.1 a.2
  | .inr (.inr a)=>.it a.1 (pickBin c hp a.1) a.2

theorem relevant_candidate_cover (c : Coloring (p:=p) (B:=B) (w:=w)) (hc : Proper c)
    (hp : 2≤p) (v : Vertex (p:=p) (B:=B) (w:=w)) (hw : Witness c v)
    (hr : Relevant c (c v)) :
    ∃ a : Candidate (p:=p) (B:=B) (w:=w), candidateVertex c (by omega) a=v := by
  have hleaf := leaf_not_witness c hp
  cases v
  case bin j => exact ⟨.inl (some j),rfl⟩
  case ctrl j => exact False.elim (hr j rfl)
  case star => exact ⟨.inl none,rfl⟩
  case bp j t => exact ⟨.inr (.inl (j,t)),rfl⟩
  case bm j t => exact False.elim (base_minus_not_witness c hp j t hw)
  case bl j t l => exact False.elim (hleaf.1 j t l hw)
  case sel i => exact False.elim (selector_not_witness c hp i hw)
  case it i j t =>
    refine ⟨.inr (.inr ⟨i,t⟩),?_⟩
    change V.it i (pickBin c _ i) t=V.it i j t
    rw [pickBin_eq c hc _ i j (relevant_item_selector c hc i j t hw hr)]
  case il i j t l => exact False.elim (hleaf.2.1 i j t l hw)
  case dummy j => exact False.elim (hleaf.2.2.1 j hw)
  case cl j l => exact False.elim (hleaf.2.2.2 j l hw)

def ControlRange (c : Coloring (p:=p) (B:=B) (w:=w)) : Set (Color (p:=p) (w:=w)) :=
  Set.range (fun j : Fin p=>c (.ctrl j))

theorem relevant_card (c : Coloring (p:=p) (B:=B) (w:=w)) (hc : Proper c) :
    Nat.card {q : Color (p:=p) (w:=w) // Relevant c q}=K (p:=p) w-p := by
  classical
  let f : Fin p→Color (p:=p) (w:=w) := fun j=>c (.ctrl j)
  let e : Fin p ≃ Set.range f := Equiv.ofInjective f (ctrl_injective c hc)
  have hcard : Nat.card (Set.range f)=p := by
    rw [←Nat.card_congr e]
    simp
  have hcomp : Nat.card {q : Color (p:=p) (w:=w) // ¬q∈Set.range f}=K (p:=p) w-p := by
    rw [Nat.card_eq_fintype_card, Fintype.card_subtype_compl, Fintype.card_fin,←Nat.card_eq_fintype_card]
    exact congrArg (fun n => K (p:=p) w-n) hcard
  let ee : {q : Color (p:=p) (w:=w) // Relevant c q} ≃ {q : Color (p:=p) (w:=w) // ¬q∈Set.range f} :=
    Equiv.subtypeEquivRight (fun q=>by simp [Relevant,f,Set.mem_range,eq_comm])
  rw [Nat.card_congr ee,hcomp]

theorem candidate_card (hp : 2≤p) (hB : 1≤B) (hW : W w=p*B) :
    Fintype.card (Candidate (p:=p) (B:=B) (w:=w))=K (p:=p) w-p := by
  simp only [Candidate,Fintype.card_sum,Fintype.card_option,Fintype.card_prod,Fintype.card_fin,
    Fintype.card_sigma]
  change p+1+(p*P (B:=B) w+W w)=K (p:=p) w-p
  have h1 : B≤W w := by rw [hW]; exact Nat.le_mul_of_pos_left _ (by omega)
  unfold P K A R
  rw [Nat.mul_sub_left_distrib]
  have hh : p*B≤p*(W w+1) := Nat.mul_le_mul_left p (by omega)
  omega

theorem all_candidates_witness (c : Coloring (p:=p) (B:=B) (w:=w)) (hc : BColor c)
    (hp : 2≤p) (hB : 1≤B) (hW : W w=p*B) :
    ∀ a : Candidate (p:=p) (B:=B) (w:=w),
      Witness c (candidateVertex c (by omega) a) ∧ Relevant c (c (candidateVertex c (by omega) a)) := by
  classical
  let Q := {q : Color (p:=p) (w:=w) // Relevant c q}
  have hq (q : Q) : ∃ a : Candidate (p:=p) (B:=B) (w:=w),
      c (candidateVertex c (by omega) a)=q.val ∧ Witness c (candidateVertex c (by omega) a) := by
    obtain ⟨v,hv,hw⟩ := hc.2 q.val
    obtain ⟨a,ha⟩ := relevant_candidate_cover c hc.1 hp v hw (hv.symm ▸ q.property)
    exact ⟨a,ha ▸ hv,ha ▸ hw⟩
  let f : Q→Candidate (p:=p) (B:=B) (w:=w) := fun q=>Classical.choose (hq q)
  have hf : Function.Injective f := by
    intro q q' he
    have h1 := (Classical.choose_spec (hq q)).1
    have h2 := (Classical.choose_spec (hq q')).1
    change c (candidateVertex c (by omega) (f q))=q.val at h1
    change c (candidateVertex c (by omega) (f q'))=q'.val at h2
    apply Subtype.ext
    rw [←h1,←h2,he]
  have hcard : Fintype.card Q=Fintype.card (Candidate (p:=p) (B:=B) (w:=w)) := by
    rw [←Nat.card_eq_fintype_card,relevant_card c hc.1,candidate_card (w:=w) hp hB hW]
  let e := Fintype.equivOfCardEq hcard
  have hs : Function.Surjective f := by
    intro a
    obtain ⟨q,hq'⟩ := Finite.surjective_of_injective (e.symm.injective.comp hf) (e.symm a)
    exact ⟨q,e.symm.injective hq'⟩
  intro a
  obtain ⟨q,rfl⟩ := hs a
  have he := Classical.choose_spec (hq q)
  exact ⟨he.2,he.1.symm ▸ q.property⟩

abbrev Named (p : ℕ) := Option (Fin p ⊕ Fin p)
def namedVertex : Named p→Vertex (p:=p) (B:=B) (w:=w)
  | none=>.star
  | some (.inl j)=>.bin j
  | some (.inr j)=>.ctrl j

theorem named_injective : Function.Injective (namedVertex (p:=p) (B:=B) (w:=w)) := by
  intro a b h
  cases a with
  | none => cases b with
    | none => rfl
    | some b => cases b <;> simp [namedVertex] at h
  | some a => cases b with
    | none => cases a <;> simp [namedVertex] at h
    | some b => cases a <;> cases b <;> simp_all [namedVertex]

theorem named_anchor (a : Named p) : anchor (namedVertex (B:=B) (w:=w) a) := by
  cases a with
  | none => trivial
  | some a => cases a <;> trivial

theorem anchor_range (v : Vertex (p:=p) (B:=B) (w:=w)) (hv : anchor v) :
    ∃ a : Named p, namedVertex a=v := by
  cases v <;> simp [anchor] at hv
  case star => exact ⟨none,rfl⟩
  case bin j => exact ⟨some (.inl j),rfl⟩
  case ctrl j => exact ⟨some (.inr j),rfl⟩

def Anonymous (c : Coloring (p:=p) (B:=B) (w:=w)) (q : Color (p:=p) (w:=w)) :=
  ∀ a : Named p,q≠c (namedVertex a)

theorem anon_card (c : Coloring (p:=p) (B:=B) (w:=w)) (hc : Proper c) :
    Nat.card {q : Color (p:=p) (w:=w) // Anonymous c q}=A (p:=p) w := by
  classical
  let f : Named p→Color (p:=p) (w:=w) := fun a=>c (namedVertex a)
  have hf : Function.Injective f := by
    intro a b h
    by_contra hab
    exact anchor_distinct c hc _ _ (named_anchor a) (named_anchor b) (fun he=>hab (named_injective he)) h
  let e : Named p ≃ Set.range f := Equiv.ofInjective f hf
  have hcard : Nat.card (Set.range f)=R (p:=p) := by
    rw [←Nat.card_congr e,Nat.card_eq_fintype_card]
    simp [Named,R]
    omega
  have hcomp : Nat.card {q : Color (p:=p) (w:=w) // ¬q∈Set.range f}=A (p:=p) w := by
    rw [Nat.card_eq_fintype_card,Fintype.card_subtype_compl,Fintype.card_fin,←Nat.card_eq_fintype_card,hcard]
    unfold K
    omega
  let ee : {q : Color (p:=p) (w:=w) // Anonymous c q} ≃ {q : Color (p:=p) (w:=w) // ¬q∈Set.range f} :=
    Equiv.subtypeEquivRight (fun q=>by simp [Anonymous,f,Set.mem_range,eq_comm])
  rw [Nat.card_congr ee,hcomp]

theorem anonymous_not_anchor (c : Coloring (p:=p) (B:=B) (w:=w))
    (v : Vertex (p:=p) (B:=B) (w:=w)) (h : Anonymous c (c v)) : ¬anchor v := by
  intro hv
  obtain ⟨a,ha⟩ := anchor_range v hv
  exact h a (congrArg c ha.symm)

theorem anon_neighbor_saturation {T : Type} [Fintype T]
    (c : Coloring (p:=p) (B:=B) (w:=w)) (hc : Proper c)
    (v : Vertex (p:=p) (B:=B) (w:=w)) (hv : anchor v) (hw : Witness c v)
    (f : T→Vertex (p:=p) (B:=B) (w:=w)) (hcard : Fintype.card T=A (p:=p) w)
    (hcover : ∀ u, Adj v u → Anonymous c (c u) → ∃ t, f t=u) :
    (∀ t, Anonymous c (c (f t))) ∧ Function.Injective (fun t=>c (f t)) ∧
      (∀ q, Anonymous c q→∃ t,c (f t)=q) := by
  classical
  let Q := {q : Color (p:=p) (w:=w) // Anonymous c q}
  have hc' (q : Q) : ∃ t : T, c (f t)=q.val := by
    obtain ⟨a,ha⟩ := anchor_range v hv
    have hneq : q.val≠c v := ha ▸ q.property a
    obtain ⟨u,hu,hcol⟩ := hw q.val hneq
    obtain ⟨t,ht⟩ := hcover u hu (hcol.symm ▸ q.property)
    exact ⟨t,ht ▸ hcol⟩
  let g : Q→T := fun q=>Classical.choose (hc' q)
  have hg (q : Q) : c (f (g q))=q.val := Classical.choose_spec (hc' q)
  have hgi : Function.Injective g := by
    intro q q' he
    apply Subtype.ext
    rw [←hg q,←hg q',he]
  have hC : Fintype.card Q=Fintype.card T := by
    rw [←Nat.card_eq_fintype_card,anon_card c hc,hcard]
  let e := Fintype.equivOfCardEq hC
  have hgs : Function.Surjective g := by
    intro t
    obtain ⟨q,h⟩ := Finite.surjective_of_injective (e.symm.injective.comp hgi) (e.symm t)
    exact ⟨q,e.symm.injective h⟩
  refine ⟨?_,?_,?_⟩
  · intro t
    obtain ⟨q,rfl⟩ := hgs t
    rw [hg q]
    exact q.property
  · intro t u he
    obtain ⟨q,rfl⟩ := hgs t
    obtain ⟨q',rfl⟩ := hgs u
    change c (f (g q))=c (f (g q')) at he
    rw [hg q,hg q'] at he
    exact congrArg g (Subtype.ext he)
  · intro q hq
    exact hc' ⟨q,hq⟩

abbrev Base := (Fin p × Fin (P (B:=B) w)) ⊕ (Fin p × Fin B)
def baseVertex : Base (p:=p) (B:=B) (w:=w) → Vertex (p:=p) (B:=B) (w:=w)
  | .inl a=>.bp a.1 a.2
  | .inr a=>.bm a.1 a.2

theorem base_card (hBW : B≤W w+1) :
    Fintype.card (Base (p:=p) (B:=B) (w:=w))=A (p:=p) w := by
  simp only [Base,Fintype.card_sum,Fintype.card_prod,Fintype.card_fin]
  unfold A P
  rw [←Nat.mul_add,Nat.sub_add_cancel hBW]

theorem base_palette (c : Coloring (p:=p) (B:=B) (w:=w)) (hc : BColor c)
    (hp : 2≤p) (hB : 1≤B) (hW : W w=p*B) :
    (∀ t, Anonymous c (c (baseVertex t))) ∧ Function.Injective (fun t=>c (baseVertex t)) ∧
      (∀ q, Anonymous c q→∃ t,c (baseVertex t)=q) := by
  have hs := (all_candidates_witness c hc hp hB hW (.inl none)).1
  have hBW : B≤W w+1 := by rw [hW]; have h := Nat.le_mul_of_pos_left B (show 0<p by omega); omega
  apply anon_neighbor_saturation c hc.1 .star trivial hs baseVertex (base_card (p:=p) (w:=w) hBW)
  intro u hu ha
  have hn := anonymous_not_anchor c u ha
  cases u <;> simp [Adj,link,anchor] at hu hn
  case bp j t => exact ⟨.inl (j,t),rfl⟩
  case bm j t => exact ⟨.inr (j,t),rfl⟩

abbrev Other (j : Fin p) := {l : Fin p // l≠j}
abbrev BinOutside (j : Fin p) :=
  ((Other j × Fin (P (B:=B) w)) ⊕ (Other j × Fin B)) ⊕ Option (Σ i : Fin m, Fin (w i))

def binOutsideVertex (j : Fin p) : BinOutside (B:=B) (w:=w) j → Vertex (p:=p) (B:=B) (w:=w)
  | .inl (.inl a)=>.bp a.1.val a.2
  | .inl (.inr a)=>.bm a.1.val a.2
  | .inr none=>.dummy j
  | .inr (some a)=>.it a.1 j a.2

theorem other_card (j : Fin p) : Fintype.card (Other j)=p-1 := by
  classical
  unfold Other
  rw [Fintype.card_subtype_compl,Fintype.card_fin]
  congr 1

theorem bin_outside_card (j : Fin p) (hBW : B≤W w+1) :
    Fintype.card (BinOutside (B:=B) (w:=w) j)=A (p:=p) w := by
  simp only [BinOutside,Fintype.card_sum,Fintype.card_prod,Fintype.card_fin,Fintype.card_option,
    Fintype.card_sigma,other_card]
  change (p-1)*P (B:=B) w+(p-1)*B+(W w+1)=A (p:=p) w
  unfold P A
  rw [←Nat.mul_add,Nat.sub_add_cancel hBW]
  have h : p-1+1=p := Nat.sub_add_cancel (by have := j.isLt; omega)
  calc
    (p-1)*(W w+1)+(W w+1)=(p-1+1)*(W w+1) := by rw [Nat.add_mul,Nat.one_mul]
    _=p*(W w+1) := by rw [h]

theorem bin_palette (c : Coloring (p:=p) (B:=B) (w:=w)) (hc : BColor c)
    (hp : 2≤p) (hB : 1≤B) (hW : W w=p*B) (j : Fin p) :
    (∀ t, Anonymous c (c (binOutsideVertex j t))) ∧
      Function.Injective (fun t=>c (binOutsideVertex j t)) ∧
      (∀ q, Anonymous c q→∃ t,c (binOutsideVertex j t)=q) := by
  have hs := (all_candidates_witness c hc hp hB hW (.inl (some j))).1
  have hBW : B≤W w+1 := by rw [hW]; have h := Nat.le_mul_of_pos_left B (show 0<p by omega); omega
  apply anon_neighbor_saturation c hc.1 (.bin j) trivial hs (binOutsideVertex j) (bin_outside_card j hBW)
  intro u hu ha
  have hn := anonymous_not_anchor c u ha
  cases u <;> simp [Adj,link,anchor] at hu hn
  case bp l t => exact ⟨.inl (.inl (⟨l,hu⟩,t)),rfl⟩
  case bm l t => exact ⟨.inl (.inr (⟨l,hu⟩,t)),rfl⟩
  case it i l t => subst l; exact ⟨.inr (some ⟨i,t⟩),rfl⟩
  case dummy l => subst l; exact ⟨.inr none,rfl⟩

theorem missing_color_item (c : Coloring (p:=p) (B:=B) (w:=w)) (hc : BColor c)
    (hp : 2≤p) (hB : 1≤B) (hW : W w=p*B)
    (j : Fin p) (t : Fin B) :
    ∃ i : Fin m, ∃ u : Fin (w i), pickBin c (by omega) i=j ∧ c (.it i j u)=c (.bm j t) := by
  have hb := base_palette c hc hp hB hW
  have ha : Anonymous c (c (.bm j t)) := hb.1 (.inr (j,t))
  have hr : Relevant c (c (.bm j t)) := fun l=>ha (some (.inr l))
  obtain ⟨v,hv,hw⟩ := hc.2 (c (.bm j t))
  obtain ⟨a,ha'⟩ := relevant_candidate_cover c hc.1 hp v hw (hv.symm ▸ hr)
  rw [←ha'] at hv
  cases a with
  | inl a =>
    cases a with
    | none => exact False.elim (ha none hv.symm)
    | some l => exact False.elim (ha (some (.inl l)) hv.symm)
  | inr a => cases a with
    | inl a =>
      have he := hb.2.1 (show c (baseVertex (.inl a))=c (baseVertex (.inr (j,t))) from hv)
      cases he
    | inr a =>
      let l := pickBin c (by omega) a.1
      have hcol : c (.it a.1 l a.2)=c (.bm j t) := hv
      have hl : l=j := by
        by_contra h
        have hpal := (bin_palette c hc hp hB hW l).2.1
        have he := hpal (show c (binOutsideVertex l (.inr (some a)))=
          c (binOutsideVertex l (.inl (.inr (⟨j,Ne.symm h⟩,t)))) from hcol)
        cases he
      exact ⟨a.1,a.2,hl,hl ▸ hcol⟩

theorem bin_weight_ge (c : Coloring (p:=p) (B:=B) (w:=w)) (hc : BColor c)
    (hp : 2≤p) (hB : 1≤B) (hW : W w=p*B) (j : Fin p) :
    B≤∑ i∈univ.filter (fun i : Fin m=>pickBin c (by omega) i=j),w i := by
  classical
  let I := {i : Fin m // pickBin c (by omega) i=j}
  have h (t : Fin B) : ∃ a : Σ i : I,Fin (w i.val), c (.it a.1.val j a.2)=c (.bm j t) := by
    obtain ⟨i,u,hi,he⟩ := missing_color_item c hc hp hB hW j t
    exact ⟨⟨⟨i,hi⟩,u⟩,he⟩
  let f : Fin B→Σ i : I,Fin (w i.val) := fun t=>Classical.choose (h t)
  have hf : Function.Injective f := by
    intro t u he
    have ht := Classical.choose_spec (h t)
    have hu := Classical.choose_spec (h u)
    change c (.it (f t).1.val j (f t).2)=c (.bm j t) at ht
    change c (.it (f u).1.val j (f u).2)=c (.bm j u) at hu
    rw [he] at ht
    have hb := (base_palette c hc hp hB hW).2.1
      (show c (baseVertex (.inr (j,t)))=c (baseVertex (.inr (j,u))) from ht.symm.trans hu)
    simpa using hb
  have hb := Fintype.card_le_of_injective f hf
  simp only [Fintype.card_fin,Fintype.card_sigma] at hb
  have he : (∑ i : I,w i.val) = ∑ i∈univ.filter (fun i : Fin m=>pickBin c (by omega) i=j),w i := by
    apply Finset.sum_bij (fun (i : I) _=>i.val)
    · intro i hi; simp [i.property]
    · intro i hi u hu he; exact Subtype.ext he
    · intro i hi; simp only [mem_filter,mem_univ,true_and] at hi; exact ⟨⟨i,hi⟩,mem_univ _,rfl⟩
    · intros; rfl
  rwa [he] at hb

/-- The exact source packing soundness, for the complete literal
radius-two forest gadget and arbitrary proper b-coloring. -/
theorem exact_packing_sound (c : Coloring (p:=p) (B:=B) (w:=w)) (hc : BColor c)
    (hp : 2≤p) (hB : 1≤B) (hW : W w=p*B) :
    ∃ assign : Fin m→Fin p, ∀ j, ∑ i∈univ.filter (fun i=>assign i=j),w i=B := by
  classical
  let assign : Fin m→Fin p := pickBin c (by omega)
  have hge (j : Fin p) : B≤∑ i∈univ.filter (fun i=>assign i=j),w i :=
    bin_weight_ge c hc hp hB hW j
  have hsum : (∑ j : Fin p,∑ i∈univ.filter (fun i=>assign i=j),w i)=W w := by
    simp_rw [sum_filter]
    rw [sum_comm]
    unfold W
    apply sum_congr rfl
    intro i _
    simp
  refine ⟨assign,?_⟩
  intro j
  apply le_antisymm _ (hge j)
  by_contra! h
  have hlt : (∑ l : Fin p,B) < ∑ l : Fin p,∑ i∈univ.filter (fun i=>assign i=l),w i := by
    apply sum_lt_sum
    · intro l _
      exact hge l
    · exact ⟨j,mem_univ _,h⟩
  simp only [sum_const,card_univ,Fintype.card_fin,nsmul_eq_mul] at hlt
  rw [hsum,hW] at hlt
  exact Nat.lt_irrefl _ hlt

end
end BalabanForest
#print axioms BalabanForest.adj_symm
#print axioms BalabanForest.adj_irrefl
#print axioms BalabanForest.anchor_distinct
#print axioms BalabanForest.ctrl_injective
#print axioms BalabanForest.relevant_item_selector
#print axioms BalabanForest.witness_cover_bound
#print axioms BalabanForest.witness_two_neighbors
#print axioms BalabanForest.K_large
#print axioms BalabanForest.weight_le_total
#print axioms BalabanForest.selector_not_witness
#print axioms BalabanForest.base_minus_not_witness
#print axioms BalabanForest.leaf_not_witness
#print axioms BalabanForest.pickBin_eq
#print axioms BalabanForest.relevant_candidate_cover
#print axioms BalabanForest.relevant_card
#print axioms BalabanForest.candidate_card
#print axioms BalabanForest.all_candidates_witness
#print axioms BalabanForest.named_injective
#print axioms BalabanForest.named_anchor
#print axioms BalabanForest.anchor_range
#print axioms BalabanForest.anon_card
#print axioms BalabanForest.anonymous_not_anchor
#print axioms BalabanForest.anon_neighbor_saturation
#print axioms BalabanForest.base_card
#print axioms BalabanForest.base_palette
#print axioms BalabanForest.other_card
#print axioms BalabanForest.bin_outside_card
#print axioms BalabanForest.bin_palette
#print axioms BalabanForest.missing_color_item
#print axioms BalabanForest.bin_weight_ge
#print axioms BalabanForest.exact_packing_sound
