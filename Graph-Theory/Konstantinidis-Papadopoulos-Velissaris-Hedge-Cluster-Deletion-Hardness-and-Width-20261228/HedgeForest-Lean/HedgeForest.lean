import Mathlib.Data.Finset.Powerset
import Mathlib.Data.Fintype.Powerset
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Data.Finset.Card
import Mathlib.Data.Finset.Image
import Mathlib.Combinatorics.SimpleGraph.Basic
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

open Finset
namespace HedgeForest
variable {k : ℕ} {U E : Type*}

abbrev Pair (k : ℕ) := {s : Finset (Fin k) // s.card = 2}

structure Input (k : ℕ) (U E : Type*) where
  color : U → Fin k
  left : E → U
  right : E → U
  color_lt : ∀ e, color (left e) < color (right e)

variable (J : Input k U E)

def pair (e : E) : Pair k :=
  ⟨{J.color (J.left e),J.color (J.right e)},by
    simp [(J.color_lt e).ne]⟩

def endpoint (e : E) (side : Bool) : U := if side then J.right e else J.left e

inductive Vertex (k : ℕ) (E : Type*)
  | core : Pair k → Bool → Vertex k E
  | leaf : E → Bool → Vertex k E
  | mate : E → Bool → Vertex k E
  deriving DecidableEq

abbrev ArmEdge (E : Type*) := E × Bool × Bool

def start (a : ArmEdge E) : Vertex k E :=
  if a.2.2 then .leaf a.1 a.2.1 else .core (pair J a.1) a.2.1

def finish (a : ArmEdge E) : Vertex k E :=
  if a.2.2 then .mate a.1 a.2.1 else .leaf a.1 a.2.1

def label (a : ArmEdge E) : E ⊕ U :=
  if a.2.2 then Sum.inr (endpoint J a.1 a.2.1) else Sum.inl a.1

theorem start_ne_finish (a : ArmEdge E) : start J a ≠ finish (k:=k) a := by
  rcases a with ⟨e,s,b⟩
  cases b <;> simp [start,finish]

/-- Explicit residual simple graph after retaining S spokes and removing H endpoint labels. -/
def keep (S : Finset E) (H : Finset U) (a : ArmEdge E) : Prop :=
  if a.2.2 then endpoint J a.1 a.2.1 ∉ H else a.1 ∈ S

def adj (S : Finset E) (H : Finset U) (u v : Vertex k E) : Prop :=
  ∃ a : ArmEdge E, keep J S H a ∧
    ((start J a = u ∧ finish a = v) ∨ (start J a = v ∧ finish a = u))

def residual (S : Finset E) (H : Finset U) : SimpleGraph (Vertex k E) where
  Adj := adj J S H
  symm := by
    intro u v
    rintro ⟨a,h,h'⟩
    exact ⟨a,h,h'.symm⟩
  loopless := by
    constructor
    intro u
    rintro ⟨a,_,h|h⟩ <;> exact start_ne_finish J a (h.1.trans h.2.symm)

/-- Clique components, expressed as absence of an induced P3. -/
def cluster (S : Finset E) (H : Finset U) : Prop :=
  ∀ u v w : Vertex k E, adj J S H u v → adj J S H v w → u ≠ w → adj J S H u w

def onePerPair (S : Finset E) : Prop :=
  ∀ e ∈ S, ∀ f ∈ S, pair J e = pair J f → e=f

def deletedEndpoints (S : Finset E) (H : Finset U) : Prop :=
  ∀ e ∈ S, J.left e ∈ H ∧ J.right e ∈ H

theorem spoke_adj (S : Finset E) (H : Finset U) (e : E) (s : Bool) (he : e ∈ S) :
    adj J S H (.core (pair J e) s) (.leaf e s) :=
  ⟨(e,s,false),by simp [keep,he],Or.inl ⟨by simp [start],by simp [finish]⟩⟩

theorem outer_adj (S : Finset E) (H : Finset U) (e : E) (s : Bool) (he : endpoint J e s ∉ H) :
    adj J S H (.leaf e s) (.mate e s) :=
  ⟨(e,s,true),by simp [keep,he],Or.inl ⟨by simp [start],by simp [finish]⟩⟩

theorem adj_symm (S : Finset E) (H : Finset U) {u v : Vertex k E} :
    adj J S H u v → adj J S H v u := fun h => (residual J S H).symm h

theorem leaf_leaf_not_adj (S : Finset E) (H : Finset U) (e f : E) (s t : Bool) :
    ¬adj J S H (.leaf e s) (.leaf f t) := by
  rintro ⟨⟨g,r,b⟩,_,h⟩
  cases b <;> simp [start,finish] at h

theorem core_mate_not_adj (S : Finset E) (H : Finset U) (p : Pair k) (e : E) (s t : Bool) :
    ¬adj J S H (.core p s) (.mate e t) := by
  rintro ⟨⟨g,r,b⟩,_,h⟩
  cases b <;> simp [start,finish] at h

theorem cluster_implies_onePerPair (S : Finset E) (H : Finset U) (h : cluster J S H) :
    onePerPair J S := by
  intro e he f hf hp
  by_contra hne
  have h1 := adj_symm J S H (spoke_adj J S H e false he)
  have h2 := spoke_adj J S H f false hf
  rw [←hp] at h2
  exact leaf_leaf_not_adj J S H e f false false
    (h _ _ _ h1 h2 (by simpa))

theorem cluster_implies_deletedEndpoints (S : Finset E) (H : Finset U) (h : cluster J S H) :
    deletedEndpoints J S H := by
  intro e he
  have hs (s : Bool) : endpoint J e s ∈ H := by
    by_contra hend
    exact core_mate_not_adj J S H (pair J e) e s s
      (h _ _ _ (spoke_adj J S H e s he) (outer_adj J S H e s hend) (by simp))
  exact ⟨by simpa [endpoint] using hs false,by simpa [endpoint] using hs true⟩

theorem adj_core_iff (S : Finset E) (H : Finset U) (p : Pair k) (s : Bool) (v : Vertex k E) :
    adj J S H (.core p s) v ↔
      ∃ e ∈ S, pair J e = p ∧ v = .leaf e s := by
  constructor
  · rintro ⟨⟨e,t,b⟩,hk,h⟩
    cases b
    · simp [start,finish,keep] at hk h
      obtain ⟨⟨hp,rfl⟩,hv⟩ := h
      exact ⟨e,hk,hp,hv.symm⟩
    · simp [start,finish] at h
  · rintro ⟨e,he,rfl,rfl⟩
    exact spoke_adj J S H e s he

theorem adj_leaf_iff (S : Finset E) (H : Finset U) (e : E) (s : Bool) (v : Vertex k E) :
    adj J S H (.leaf e s) v ↔
      (e ∈ S ∧ v = .core (pair J e) s) ∨
      (endpoint J e s ∉ H ∧ v = .mate e s) := by
  constructor
  · rintro ⟨⟨g,t,b⟩,hk,h⟩
    cases b
    · simp [start,finish,keep] at hk h
      obtain ⟨hv,⟨rfl,rfl⟩⟩ := h
      exact Or.inl ⟨hk,hv.symm⟩
    · simp [start,finish,keep] at hk h
      obtain ⟨⟨rfl,rfl⟩,hv⟩ := h
      exact Or.inr ⟨hk,hv.symm⟩
  · rintro (⟨he,rfl⟩|⟨he,rfl⟩)
    · exact adj_symm J S H (spoke_adj J S H e s he)
    · exact outer_adj J S H e s he

theorem adj_mate_iff (S : Finset E) (H : Finset U) (e : E) (s : Bool) (v : Vertex k E) :
    adj J S H (.mate e s) v ↔ endpoint J e s ∉ H ∧ v = .leaf e s := by
  constructor
  · rintro ⟨⟨g,t,b⟩,hk,h⟩
    cases b
    · simp [start,finish] at h
    · simp [start,finish,keep] at hk h
      obtain ⟨hv,⟨rfl,rfl⟩⟩ := h
      exact ⟨hk,hv.symm⟩
  · rintro ⟨he,rfl⟩
    exact adj_symm J S H (outer_adj J S H e s he)

theorem constraints_imply_matching (S : Finset E) (H : Finset U)
    (hS : onePerPair J S) (hH : deletedEndpoints J S H) :
    ∀ v u w : Vertex k E, adj J S H v u → adj J S H v w → u=w := by
  intro v u w hu hw
  cases v with
  | core p s =>
    obtain ⟨e,he,hp,rfl⟩ := (adj_core_iff J S H p s u).1 hu
    obtain ⟨f,hf,hq,rfl⟩ := (adj_core_iff J S H p s w).1 hw
    rw [hS e he f hf (hp.trans hq.symm)]
  | leaf e s =>
    obtain hu|hu := (adj_leaf_iff J S H e s u).1 hu <;>
      obtain hw|hw := (adj_leaf_iff J S H e s w).1 hw
    · exact hu.2.trans hw.2.symm
    · have h := hH e hu.1
      cases s <;> simp [endpoint] at h hw
      · exact (hw.1 h.1).elim
      · exact (hw.1 h.2).elim
    · have h := hH e hw.1
      cases s <;> simp [endpoint] at h hu
      · exact (hu.1 h.1).elim
      · exact (hu.1 h.2).elim
    · exact hu.2.trans hw.2.symm
  | mate e s =>
    exact ((adj_mate_iff J S H e s u).1 hu).2.trans
      ((adj_mate_iff J S H e s w).1 hw).2.symm

theorem cluster_iff (S : Finset E) (H : Finset U) :
    cluster J S H ↔ onePerPair J S ∧ deletedEndpoints J S H := by
  constructor
  · exact fun h => ⟨cluster_implies_onePerPair J S H h,cluster_implies_deletedEndpoints J S H h⟩
  · rintro ⟨hS,hH⟩ u v w huv hvw hn
    exact (hn (constraints_imply_matching J S H hS hH v u w (adj_symm J S H huv) hvw)).elim

variable [DecidableEq U] [DecidableEq E]

def used (S : Finset E) : Finset U := S.biUnion (fun e => {J.left e,J.right e})

def colors (S : Finset E) : Finset (Fin k) := (used J S).image J.color

omit [DecidableEq E] in
theorem left_mem_used {S : Finset E} {e : E} (he : e ∈ S) :
    J.left e ∈ used J S := mem_biUnion.2 ⟨e,he,by simp⟩

omit [DecidableEq E] in
theorem right_mem_used {S : Finset E} {e : E} (he : e ∈ S) :
    J.right e ∈ used J S := mem_biUnion.2 ⟨e,he,by simp⟩

omit [DecidableEq E] in
theorem used_subset {S : Finset E} {H : Finset U} (h : deletedEndpoints J S H) :
    used J S ⊆ H := by
  intro u hu
  obtain ⟨e,he,hu⟩ := mem_biUnion.1 hu
  simp at hu
  rcases hu with rfl|rfl
  · exact (h e he).1
  · exact (h e he).2

omit [DecidableEq E] in
theorem colors_card_le (S : Finset E) : (colors J S).card ≤ (used J S).card :=
  card_image_le

omit [DecidableEq E] in
theorem pair_mem_colors {S : Finset E} {e : E} (he : e ∈ S) :
    (pair J e).val ∈ (colors J S).powersetCard 2 := by
  refine mem_powersetCard.2 ⟨?_,(pair J e).prop⟩
  intro a ha
  change a ∈ {J.color (J.left e),J.color (J.right e)} at ha
  simp at ha
  rcases ha with rfl|rfl
  · exact mem_image.2 ⟨_,left_mem_used J he,rfl⟩
  · exact mem_image.2 ⟨_,right_mem_used J he,rfl⟩

omit [DecidableEq E] in
theorem spokes_card_le_colors_choose (S : Finset E) (h : onePerPair J S) :
    S.card ≤ (colors J S).card.choose 2 := by
  have hI : Set.InjOn (fun e => (pair J e).val) ↑S := by
    intro a ha b hb hab
    exact h a ha b hb (Subtype.ext hab)
  have hsub : S.image (fun e => (pair J e).val) ⊆ (colors J S).powersetCard 2 :=
    image_subset_iff.2 (fun _ he => pair_mem_colors J he)
  have hc := card_le_card hsub
  rwa [card_image_of_injOn hI,card_powersetCard] at hc

omit [DecidableEq E] in
theorem colors_card_le_k (S : Finset E) : (colors J S).card ≤ k := by
  simpa using card_le_univ (colors J S)

omit [DecidableEq E] in
theorem spokes_card_le (S : Finset E) (h : onePerPair J S) :
    S.card ≤ k.choose 2 :=
  (spokes_card_le_colors_choose J S h).trans (Nat.choose_le_choose 2 (colors_card_le_k J S))

theorem double_choose_add (n : ℕ) : 2*n.choose 2+n = n*n := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [Nat.choose_succ_succ]
    simp only [Nat.choose_one_right]
    nlinarith

theorem deficit_strict {k c : ℕ} (hk : 4 ≤ k) (hc : c < k) :
    k.choose 2 + c > c.choose 2 + k := by
  have h1 := double_choose_add k
  have h2 := double_choose_add c
  have hh : (0:ℤ) < ((k:ℤ)-c)*((k:ℤ)+c-3) :=
    mul_pos (by omega) (by omega)
  have h1' : 2*(k.choose 2:ℤ)+k=(k:ℤ)*k := by exact_mod_cast h1
  have h2' : 2*(c.choose 2:ℤ)+c=(c:ℤ)*c := by exact_mod_cast h2
  have ht : (k.choose 2:ℤ)+c > (c.choose 2:ℤ)+k := by nlinarith
  exact_mod_cast ht

omit [DecidableEq E] in
/-- The exact color-coverage deficit excludes every solution missing a color. -/
theorem budget_forces_all (S : Finset E) (H : Finset U) (hk : 4 ≤ k)
    (hS : onePerPair J S) (hH : deletedEndpoints J S H)
    (hbudget : k.choose 2 + H.card ≤ S.card + k) :
    (colors J S).card=k ∧ (used J S).card=k ∧ S.card=k.choose 2 := by
  let A := used J S
  let c := (colors J S).card
  have hcA : c ≤ A.card := colors_card_le J S
  have hAH : A.card ≤ H.card := card_le_card (used_subset J hH)
  have hq : S.card ≤ c.choose 2 := spokes_card_le_colors_choose J S hS
  have hck : c ≤ k := colors_card_le_k J S
  have hqk := spokes_card_le J S hS
  have hck' : c=k := by
    by_contra hne
    have h := deficit_strict hk (lt_of_le_of_ne hck hne)
    omega
  have hAk : A.card=k := by omega
  have hSk : S.card=k.choose 2 := by omega
  exact ⟨hck',hAk,hSk⟩

def fullPairs (k : ℕ) : Finset (Finset (Fin k)) :=
  (univ : Finset (Fin k)).powersetCard 2

theorem fullPairs_card (k : ℕ) : (fullPairs k).card = k.choose 2 := by
  simp [fullPairs,card_powersetCard]

omit [DecidableEq U] [DecidableEq E] in
theorem pair_mem_fullPairs (e : E) : (pair J e).val ∈ fullPairs k :=
  mem_powersetCard.2 ⟨subset_univ _,(pair J e).prop⟩

omit [DecidableEq U] [DecidableEq E] in
theorem complete_pair_image (S : Finset E) (hS : onePerPair J S)
    (hcard : S.card=k.choose 2) :
    S.image (fun e => (pair J e).val) = fullPairs k := by
  have hI : Set.InjOn (fun e => (pair J e).val) ↑S := by
    intro a ha b hb hab
    exact hS a ha b hb (Subtype.ext hab)
  apply eq_of_subset_of_card_le (image_subset_iff.2 (fun e _ => pair_mem_fullPairs J e))
  rw [card_image_of_injOn hI,hcard,fullPairs_card]

/-- A multicolored clique, using actual input cross-edge labels and one
vertex per color. The edge type may contain parallel copies; this does not
change existence of a clique. -/
def hasClique : Prop :=
  ∃ A : Finset U, A.image J.color = univ ∧
    Set.InjOn J.color ↑A ∧
    ∀ p : Pair k, ∃ e : E, pair J e=p ∧ J.left e ∈ A ∧ J.right e ∈ A

omit [DecidableEq E] in
theorem clique_from_budget (S : Finset E) (H : Finset U) (hk : 4 ≤ k)
    (hcluster : cluster J S H) (hbudget : k.choose 2 + H.card ≤ S.card + k) :
    hasClique J := by
  obtain ⟨hS,hH⟩ := (cluster_iff J S H).1 hcluster
  obtain ⟨hc,hA,hq⟩ := budget_forces_all J S H hk hS hH hbudget
  refine ⟨used J S,?_,?_,?_⟩
  · apply eq_of_subset_of_card_le (subset_univ _)
    change (univ : Finset (Fin k)).card ≤ (colors J S).card
    simp [hc]
  · apply card_image_iff.1
    change (colors J S).card = (used J S).card
    rw [hc,hA]
  · intro p
    have h : p.val ∈ fullPairs k := mem_powersetCard.2 ⟨subset_univ _,p.prop⟩
    rw [←complete_pair_image J S hS hq] at h
    obtain ⟨e,he,hep⟩ := mem_image.1 h
    exact ⟨e,Subtype.ext hep,left_mem_used J he,right_mem_used J he⟩

omit [DecidableEq U] in
theorem budget_from_clique (h : hasClique J) :
    ∃ S : Finset E, ∃ H : Finset U, cluster J S H ∧
      k.choose 2 + H.card ≤ S.card+k := by
  classical
  obtain ⟨A,hcolors,hinj,hpair⟩ := h
  let pick : Pair k → E := fun p => Classical.choose (hpair p)
  have hp (p : Pair k) : pair J (pick p)=p ∧ J.left (pick p)∈A ∧ J.right (pick p)∈A :=
    Classical.choose_spec (hpair p)
  let S : Finset E := (fullPairs k).attach.image (fun p => pick ⟨p.val,(mem_powersetCard.1 p.prop).2⟩)
  have hS : onePerPair J S := by
    intro e he f hf hef
    obtain ⟨p,_,rfl⟩ := mem_image.1 he
    obtain ⟨q,_,rfl⟩ := mem_image.1 hf
    rw [(hp _).1,(hp _).1] at hef
    have heq : p=q := Subtype.ext (congrArg (fun x : Pair k => x.val) hef)
    subst q
    rfl
  have hH : deletedEndpoints J S A := by
    intro e he
    obtain ⟨p,_,rfl⟩ := mem_image.1 he
    exact (hp _).2
  have hSc : S.card=k.choose 2 := by
    dsimp [S]
    rw [card_image_of_injective]
    · simp [fullPairs_card]
    · intro p q hpq
      have heq := congrArg (pair J) hpq
      rw [(hp _).1,(hp _).1] at heq
      exact Subtype.ext (congrArg (fun x : Pair k => x.val) heq)
  have hAc : A.card=k := by
    have hh := card_image_of_injOn hinj
    rw [hcolors] at hh
    simpa using hh.symm
  exact ⟨S,A,(cluster_iff J S A).2 ⟨hS,hH⟩,by rw [hSc,hAc]⟩

theorem forest_reduction_iff (hk : 4 ≤ k) :
    hasClique J ↔ ∃ S : Finset E, ∃ H : Finset U, cluster J S H ∧
      k.choose 2 + H.card ≤ S.card + k := by
  constructor
  · exact budget_from_clique J
  · rintro ⟨S,H,hc,hb⟩
    exact clique_from_budget J S H hk hc hb

omit [DecidableEq U] [DecidableEq E] in
/-- Each actual hedge is a matching: different arm edges assigned the same
label cannot have any common endpoint. -/
theorem matching_hedges (a b : ArmEdge E) (hne : a≠b) (hl : label J a=label J b) :
    start J a ≠ start J b ∧ finish (k:=k) a ≠ finish b ∧
      start J a ≠ finish b ∧ finish a ≠ start J b := by
  rcases a with ⟨e,s,i⟩
  rcases b with ⟨f,t,j⟩
  cases i <;> cases j <;> simp [label,start,finish] at hl ⊢
  · subst f
    have hst : s ≠ t := by intro h; subst t; exact hne rfl
    simp [hst]
  · intro he hs
    subst f
    subst t
    exact hne rfl

variable [Fintype E]

def allSpokes : Finset E := univ
def endpointLabels : Finset U := used J (allSpokes (E:=E))

def fullGraph : SimpleGraph (Vertex k E) :=
  residual J allSpokes ∅

omit [DecidableEq U] [DecidableEq E] in
theorem allPairs_card_le_edgeCount (h : ∀ p : Pair k, ∃ e, pair J e = p) :
    k.choose 2 ≤ Fintype.card E := by
  have he : (allSpokes (E:=E)).image (fun e => (pair J e).val) = fullPairs k := by
    ext p
    constructor
    · rintro hp
      obtain ⟨e,_,rfl⟩ := mem_image.1 hp
      exact pair_mem_fullPairs J e
    · intro hp
      obtain ⟨e,he⟩ := h ⟨p,(mem_powersetCard.1 hp).2⟩
      exact mem_image.2 ⟨e,mem_univ _,congrArg (fun x : Pair k => x.val) he⟩
  have hh := card_image_le (s:=allSpokes (E:=E)) (f:=fun e => (pair J e).val)
  rw [he,fullPairs_card] at hh
  simpa [allSpokes] using hh

def deletionCost (S : Finset E) (H : Finset U) : ℕ :=
  Fintype.card E-S.card+H.card

def allowedBudget (k : ℕ) (E : Type*) [Fintype E] : ℕ :=
  Fintype.card E-k.choose 2+k

omit [DecidableEq U] [DecidableEq E] in
theorem deletion_budget_iff (S : Finset E) (H : Finset U)
    (h : k.choose 2 ≤ Fintype.card E) :
    deletionCost S H ≤ allowedBudget k E ↔ k.choose 2+H.card ≤ S.card+k := by
  have hS := card_le_univ S
  unfold deletionCost allowedBudget
  omega

/-- Literal hedge-label deletion decision: H ranges only over nonempty endpoint hedges. -/
theorem actual_hedge_deletion_iff (hk : 4 ≤ k)
    (hpair : ∀ p : Pair k, ∃ e, pair J e=p) :
    hasClique J ↔ ∃ S : Finset E, ∃ H : Finset U,
      H ⊆ endpointLabels J ∧ cluster J S H ∧ deletionCost S H ≤ allowedBudget k E := by
  have hp := allPairs_card_le_edgeCount J hpair
  constructor
  · intro hc
    obtain ⟨S,H,hcl,hb⟩ := (forest_reduction_iff J hk).1 hc
    let H' := H ∩ endpointLabels J
    have hH' : H' ⊆ endpointLabels J := inter_subset_right
    obtain ⟨hS,hH⟩ := (cluster_iff J S H).1 hcl
    have hd : deletedEndpoints J S H' := by
      intro e he
      refine ⟨mem_inter.2 ⟨(hH e he).1,left_mem_used J (mem_univ e)⟩,
        mem_inter.2 ⟨(hH e he).2,right_mem_used J (mem_univ e)⟩⟩
    have hle : H'.card ≤ H.card := card_le_card inter_subset_left
    exact ⟨S,H',hH',(cluster_iff J S H').2 ⟨hS,hd⟩,
      (deletion_budget_iff S H' hp).2 (by omega)⟩
  · rintro ⟨S,H,_,hc,hb⟩
    exact (forest_reduction_iff J hk).2 ⟨S,H,hc,(deletion_budget_iff S H hp).1 hb⟩

def isCore : Vertex k E → Prop
  | .core _ _ => True
  | _ => False

omit [DecidableEq U] [DecidableEq E] [Fintype E] in
theorem noncore_neighbors_unique (S : Finset E) (H : Finset U)
    (v u w : Vertex k E) (hv : ¬isCore v) (hu : ¬isCore u) (hw : ¬isCore w)
    (h1 : adj J S H v u) (h2 : adj J S H v w) : u=w := by
  cases v with
  | core p s => exact (hv trivial).elim
  | leaf e s =>
    obtain hu'|hu' := (adj_leaf_iff J S H e s u).1 h1
    · rw [hu'.2] at hu
      exact (hu trivial).elim
    · obtain hw'|hw' := (adj_leaf_iff J S H e s w).1 h2
      · rw [hw'.2] at hw
        exact (hw trivial).elim
      · exact hu'.2.trans hw'.2.symm
  | mate e s =>
    exact ((adj_mate_iff J S H e s u).1 h1).2.trans
      ((adj_mate_iff J S H e s w).1 h2).2.symm

omit [DecidableEq U] [DecidableEq E] in
/-- Removing all centers leaves a matching, and therefore every connected
three-vertex subgraph intersects the exact center set. -/
theorem triple_meets_core (u v w : Vertex k E)
    (h1 : (fullGraph J).Adj u v) (h2 : (fullGraph J).Adj v w) (hne : u≠w) :
    isCore u ∨ isCore v ∨ isCore w := by
  by_contra! h
  exact hne (noncore_neighbors_unique J allSpokes ∅ v u w h.2.1 h.1 h.2.2
    (adj_symm J allSpokes ∅ h1) h2)

def centerFinset : Finset (Vertex k E) :=
  ((fullPairs k).attach ×ˢ (univ : Finset Bool)).image
    (fun a => Vertex.core ⟨a.1.val,(mem_powersetCard.1 a.1.prop).2⟩ a.2)

omit [DecidableEq U] [Fintype E] in
theorem mem_centerFinset (v : Vertex k E) : v ∈ centerFinset (k:=k) (E:=E) ↔ isCore v := by
  cases v with
  | core p s =>
    refine ⟨fun _ => trivial,fun _ => ?_⟩
    let q : (fullPairs k) := ⟨p.val,mem_powersetCard.2 ⟨subset_univ _,p.prop⟩⟩
    exact mem_image.2 ⟨(q,s),by simp,rfl⟩
  | leaf e s => simp [centerFinset,isCore]
  | mate e s => simp [centerFinset,isCore]

omit [DecidableEq U] [Fintype E] in
theorem center_card : (centerFinset (k:=k) (E:=E)).card = 2*k.choose 2 := by
  unfold centerFinset
  rw [card_image_of_injective]
  · simp [fullPairs_card,Nat.mul_comm]
  · intro a b h
    obtain ⟨h1,h2⟩ := Vertex.core.inj h
    exact Prod.ext (Subtype.ext (congrArg (fun x : Pair k => x.val) h1)) h2

omit [DecidableEq U] in
/-- Any finite disjoint family of connected triples has at most 2 choose(k,2)
members. A path ordering of a connected triple always exists. -/
theorem triple_packing_bound {I : Type*} [Fintype I]
    (u v w : I → Vertex k E)
    (h1 : ∀ i, (fullGraph J).Adj (u i) (v i))
    (h2 : ∀ i, (fullGraph J).Adj (v i) (w i))
    (hne : ∀ i, u i ≠ w i)
    (hdisj : ∀ i j, i≠j → Disjoint ({u i,v i,w i} : Finset (Vertex k E))
      ({u j,v j,w j} : Finset (Vertex k E))) :
    Fintype.card I ≤ 2*k.choose 2 := by
  classical
  have hex (i : I) : ∃ x ∈ ({u i,v i,w i} : Finset _), isCore x := by
    rcases triple_meets_core J _ _ _ (h1 i) (h2 i) (hne i) with h|h|h
    · exact ⟨u i,by simp,h⟩
    · exact ⟨v i,by simp,h⟩
    · exact ⟨w i,by simp,h⟩
  let pick (i : I) : Vertex k E := Classical.choose (hex i)
  have hp (i : I) : pick i ∈ ({u i,v i,w i} : Finset _) ∧ isCore (pick i) :=
    Classical.choose_spec (hex i)
  have hInj : Function.Injective pick := by
    intro i j hij
    by_contra hne
    have hi := (hp i).1
    have hj := (hp j).1
    rw [←hij] at hj
    exact (disjoint_left.1 (hdisj i j hne) hi hj)
  have hsub : (univ : Finset I).image pick ⊆ centerFinset (k:=k) (E:=E) :=
    image_subset_iff.2 (fun i _ => (mem_centerFinset (pick i)).2 (hp i).2)
  have h := card_le_card hsub
  rw [card_image_of_injective _ hInj,card_univ,center_card] at h
  exact h

omit [DecidableEq U] [DecidableEq E] [Fintype E] in
theorem edge_endpoints_injective (a b : ArmEdge E)
    (h : (start J a = start J b ∧ finish (k:=k) a = finish b) ∨
      (start J a = finish b ∧ finish a = start J b)) : a=b := by
  rcases a with ⟨e,s,i⟩
  rcases b with ⟨f,t,j⟩
  cases i <;> cases j <;> simp [start,finish] at h ⊢
  · exact h.2
  · exact h

omit [DecidableEq U] [DecidableEq E] [Fintype E] in
def componentKey : Vertex k E → Pair k × Bool
  | .core p s => (p,s)
  | .leaf e s => (pair J e,s)
  | .mate e s => (pair J e,s)

omit [DecidableEq U] [DecidableEq E] [Fintype E] in
theorem edge_same_component (S : Finset E) (H : Finset U) {u v : Vertex k E}
    (h : adj J S H u v) : componentKey J u=componentKey J v := by
  obtain ⟨⟨e,s,b⟩,_,h|h⟩ := h
  · rw [←h.1,←h.2]
    cases b <;> rfl
  · rw [←h.1,←h.2]
    cases b <;> rfl

omit [DecidableEq U] [DecidableEq E] in
/-- The exact full graph adjacency consists only of the two prescribed edge
types in every arm. Every component has the indicated central root. -/
theorem full_arm_edges (e : E) (s : Bool) :
    (fullGraph J).Adj (.core (pair J e) s) (.leaf e s) ∧
      (fullGraph J).Adj (.leaf e s) (.mate e s) :=
  ⟨spoke_adj J allSpokes ∅ e s (mem_univ e),outer_adj J allSpokes ∅ e s (notMem_empty _)⟩

omit [DecidableEq U] [DecidableEq E] [Fintype E] in
def labelRetained (S : Finset E) (H : Finset U) : E ⊕ U → Prop
  | Sum.inl e => e∈S
  | Sum.inr u => u∉H

omit [DecidableEq U] [DecidableEq E] [Fintype E] in
theorem keep_iff_labelRetained (S : Finset E) (H : Finset U) (a : ArmEdge E) :
    keep J S H a ↔ labelRetained S H (label J a) := by
  rcases a with ⟨e,s,b⟩
  cases b <;> rfl

omit [DecidableEq U] [DecidableEq E] [Fintype E] in
theorem spoke_label_nonempty (e : E) : ∃ a : ArmEdge E, label J a=Sum.inl e :=
  ⟨(e,false,false),rfl⟩

omit [DecidableEq E] in
theorem endpoint_label_nonempty (u : U) :
    u ∈ endpointLabels J ↔ ∃ a : ArmEdge E, label J a=Sum.inr u := by
  constructor
  · intro hu
    obtain ⟨e,he,hu⟩ := mem_biUnion.1 hu
    simp at hu
    rcases hu with rfl|rfl
    · exact ⟨(e,false,true),rfl⟩
    · exact ⟨(e,true,true),rfl⟩
  · rintro ⟨⟨e,s,b⟩,h⟩
    cases b
    · simp [label] at h
    · simp [label] at h
      rw [←h]
      cases s
      · exact left_mem_used J (mem_univ e)
      · exact right_mem_used J (mem_univ e)

/-- The selected hedge family is represented by the actual disjoint sum
of all spoke labels and all nonempty endpoint labels. -/
def allLabels : Finset (E ⊕ U) :=
  (allSpokes (E:=E)).disjSum (endpointLabels J)

omit [DecidableEq E] in
theorem allLabels_card : (allLabels J).card = Fintype.card E + (endpointLabels J).card := by
  simp [allLabels,allSpokes]

def deletedLabels (S : Finset E) (H : Finset U) : Finset (E ⊕ U) :=
  ((allSpokes (E:=E)) \ S).disjSum H

omit [DecidableEq U] in
theorem deletedLabels_card (S : Finset E) (H : Finset U) :
    (deletedLabels S H).card = deletionCost S H := by
  simp [deletedLabels,deletionCost,allSpokes,card_sdiff_of_subset]

def deletionAdj (D : Finset (E ⊕ U)) (u v : Vertex k E) : Prop :=
  ∃ a : ArmEdge E, label J a ∉ D ∧
    ((start J a = u ∧ finish a = v) ∨ (start J a = v ∧ finish a = u))

def deletionCluster (D : Finset (E ⊕ U)) : Prop :=
  ∀ u v w, deletionAdj J D u v → deletionAdj J D v w →
    u≠w → deletionAdj J D u w

omit [DecidableEq U] in
theorem deletionAdj_iff (S : Finset E) (H : Finset U) (u v : Vertex k E) :
    deletionAdj J (((univ : Finset E) \ S).disjSum H) u v ↔ adj J S H u v := by
  unfold deletionAdj adj
  apply exists_congr
  intro a
  rw [keep_iff_labelRetained]
  apply and_congr_left
  intro _
  rcases a with ⟨e,s,b⟩
  cases b <;> simp [label,labelRetained]

omit [DecidableEq U] in
theorem deletionCluster_iff (S : Finset E) (H : Finset U) :
    deletionCluster J (deletedLabels S H) ↔ cluster J S H := by
  simp only [deletionCluster,cluster,deletedLabels,deletionAdj_iff,allSpokes]

theorem deletedLabels_subset (S : Finset E) (H : Finset U) (hH : H ⊆ endpointLabels J) :
    deletedLabels S H ⊆ allLabels J := by
  intro a ha
  cases a with
  | inl e => simp [allLabels,allSpokes]
  | inr u =>
    have hu : u∈H := by simpa [deletedLabels] using ha
    simpa [allLabels] using hH hu

theorem arbitrary_deletion_split (D : Finset (E ⊕ U)) (hD : D ⊆ allLabels J) :
    ∃ S : Finset E, ∃ H : Finset U, H ⊆ endpointLabels J ∧ D=deletedLabels S H := by
  let S : Finset E := (allSpokes (E:=E)).filter (fun e => Sum.inl e ∉ D)
  let H : Finset U := (endpointLabels J).filter (fun u => Sum.inr u ∈ D)
  refine ⟨S,H,filter_subset _ _,?_⟩
  ext a
  cases a with
  | inl e => simp [deletedLabels,S,allSpokes]
  | inr u =>
    simp [deletedLabels,H]
    intro h
    simpa [allLabels] using hD h

/-- Full decision equivalence with deletion of actual hedge labels, including
the exact cardinal-cost bound and without a choice of a canonical deletion. -/
theorem label_set_reduction_iff (hk : 4 ≤ k)
    (hpair : ∀ p : Pair k, ∃ e, pair J e=p) :
    hasClique J ↔ ∃ D : Finset (E ⊕ U), D ⊆ allLabels J ∧
      deletionCluster J D ∧ D.card ≤ allowedBudget k E := by
  rw [actual_hedge_deletion_iff J hk hpair]
  constructor
  · rintro ⟨S,H,hH,hc,hb⟩
    exact ⟨deletedLabels S H,deletedLabels_subset J S H hH,
      (deletionCluster_iff J S H).2 hc,by rwa [deletedLabels_card]⟩
  · rintro ⟨D,hD,hc,hb⟩
    obtain ⟨S,H,hH,rfl⟩ := arbitrary_deletion_split J D hD
    exact ⟨S,H,hH,(deletionCluster_iff J S H).1 hc,by rwa [deletedLabels_card] at hb⟩

end HedgeForest
#print axioms HedgeForest.Pair
#print axioms HedgeForest.Input
#print axioms HedgeForest.pair
#print axioms HedgeForest.endpoint
#print axioms HedgeForest.Vertex
#print axioms HedgeForest.ArmEdge
#print axioms HedgeForest.start
#print axioms HedgeForest.finish
#print axioms HedgeForest.label
#print axioms HedgeForest.start_ne_finish
#print axioms HedgeForest.keep
#print axioms HedgeForest.adj
#print axioms HedgeForest.residual
#print axioms HedgeForest.cluster
#print axioms HedgeForest.onePerPair
#print axioms HedgeForest.deletedEndpoints
#print axioms HedgeForest.spoke_adj
#print axioms HedgeForest.outer_adj
#print axioms HedgeForest.adj_symm
#print axioms HedgeForest.leaf_leaf_not_adj
#print axioms HedgeForest.core_mate_not_adj
#print axioms HedgeForest.cluster_implies_onePerPair
#print axioms HedgeForest.cluster_implies_deletedEndpoints
#print axioms HedgeForest.adj_core_iff
#print axioms HedgeForest.adj_leaf_iff
#print axioms HedgeForest.adj_mate_iff
#print axioms HedgeForest.constraints_imply_matching
#print axioms HedgeForest.cluster_iff
#print axioms HedgeForest.used
#print axioms HedgeForest.colors
#print axioms HedgeForest.left_mem_used
#print axioms HedgeForest.right_mem_used
#print axioms HedgeForest.used_subset
#print axioms HedgeForest.colors_card_le
#print axioms HedgeForest.pair_mem_colors
#print axioms HedgeForest.spokes_card_le_colors_choose
#print axioms HedgeForest.colors_card_le_k
#print axioms HedgeForest.spokes_card_le
#print axioms HedgeForest.double_choose_add
#print axioms HedgeForest.deficit_strict
#print axioms HedgeForest.budget_forces_all
#print axioms HedgeForest.fullPairs
#print axioms HedgeForest.fullPairs_card
#print axioms HedgeForest.pair_mem_fullPairs
#print axioms HedgeForest.complete_pair_image
#print axioms HedgeForest.hasClique
#print axioms HedgeForest.clique_from_budget
#print axioms HedgeForest.budget_from_clique
#print axioms HedgeForest.forest_reduction_iff
#print axioms HedgeForest.matching_hedges
#print axioms HedgeForest.allSpokes
#print axioms HedgeForest.endpointLabels
#print axioms HedgeForest.fullGraph
#print axioms HedgeForest.allPairs_card_le_edgeCount
#print axioms HedgeForest.deletionCost
#print axioms HedgeForest.allowedBudget
#print axioms HedgeForest.deletion_budget_iff
#print axioms HedgeForest.actual_hedge_deletion_iff
#print axioms HedgeForest.isCore
#print axioms HedgeForest.noncore_neighbors_unique
#print axioms HedgeForest.triple_meets_core
#print axioms HedgeForest.centerFinset
#print axioms HedgeForest.mem_centerFinset
#print axioms HedgeForest.center_card
#print axioms HedgeForest.triple_packing_bound
#print axioms HedgeForest.edge_endpoints_injective
#print axioms HedgeForest.componentKey
#print axioms HedgeForest.edge_same_component
#print axioms HedgeForest.full_arm_edges
#print axioms HedgeForest.labelRetained
#print axioms HedgeForest.keep_iff_labelRetained
#print axioms HedgeForest.spoke_label_nonempty
#print axioms HedgeForest.endpoint_label_nonempty
#print axioms HedgeForest.allLabels
#print axioms HedgeForest.allLabels_card
#print axioms HedgeForest.deletedLabels
#print axioms HedgeForest.deletedLabels_card
#print axioms HedgeForest.deletionAdj
#print axioms HedgeForest.deletionCluster
#print axioms HedgeForest.deletionAdj_iff
#print axioms HedgeForest.deletionCluster_iff
#print axioms HedgeForest.deletedLabels_subset
#print axioms HedgeForest.arbitrary_deletion_split
#print axioms HedgeForest.label_set_reduction_iff
