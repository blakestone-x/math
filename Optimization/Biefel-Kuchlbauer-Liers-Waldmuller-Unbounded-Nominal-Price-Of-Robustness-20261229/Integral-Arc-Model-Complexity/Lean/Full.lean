import Mathlib.Tactic
open Finset BigOperators
namespace IntegralAM
inductive Vertex (E T : Type)
 | source | sink | element (e : E) | gate1 (t : T) | gate2 (t : T)
 deriving DecidableEq, Fintype
inductive Arc (E T : Type) (g : ℕ)
 | sourceElement (e : E) (i : Fin (g+2))
 | aGate (t : T) | bGate (t : T) | gateGate (t : T) | cGate (t : T) | output (t : T)
 | sourceGate1 (t : T) (i : Fin g) | sourceGate2 (t : T) (i : Fin g)
 deriving DecidableEq, Fintype
variable {E T : Type} [Fintype E] [Fintype T] [DecidableEq E] [DecidableEq T]
variable (a b c : T → E) (g : ℕ)
def tail : Arc E T g → Vertex E T
 | .sourceElement _ _ | .sourceGate1 _ _ | .sourceGate2 _ _ => .source
 | .aGate t => .element (a t)
 | .bGate t => .element (b t)
 | .cGate t => .element (c t)
 | .gateGate t => .gate1 t
 | .output t => .gate2 t
def head : Arc E T g → Vertex E T
 | .sourceElement e _ => .element e
 | .sourceGate1 t _ | .aGate t | .bGate t => .gate1 t
 | .sourceGate2 t _ | .gateGate t | .cGate t => .gate2 t
 | .output _ => .sink
def incoming (v : Vertex E T) : Finset (Arc E T g) := univ.filter fun x => head g x = v
def outgoing (v : Vertex E T) : Finset (Arc E T g) := univ.filter fun x => tail a b c g x = v
def loadIn (S : Finset (Arc E T g)) (v : Vertex E T) := (S ∩ incoming g v).card
def loadOut (S : Finset (Arc E T g)) (v : Vertex E T) := (S ∩ outgoing a b c g v).card
def robust (S : Finset (Arc E T g)) : Prop :=
 ∀ v, v ≠ .source → v ≠ .sink → ∀ F : Finset (Arc E T g), F.card ≤ g+1 →
 (S ∩ outgoing a b c g v).card ≤ ((S ∩ incoming g v) \ F).card
def localRule (S : Finset (Arc E T g)) : Prop :=
 ∀ v, v ≠ .source → v ≠ .sink → loadOut a b c g S v ≤ loadIn g S v - (g+1)
theorem robust_iff_localRule (S : Finset (Arc E T g)) : robust a b c g S ↔ localRule a b c g S := by
  constructor
  · intro h v hs ht
    let I := S ∩ incoming g v
    obtain ⟨F,hsub,hcard⟩ := exists_subset_card_eq (s := I)
      (n := min (g+1) I.card) (min_le_right _ _)
    have hF : F.card ≤ g+1 := by rw [hcard]; exact min_le_left _ _
    have hh := h v hs ht F hF
    change loadOut a b c g S v ≤ (I \ F).card at hh
    rw [card_sdiff_of_subset hsub,hcard] at hh
    change loadOut a b c g S v ≤ I.card - (g+1)
    omega
  · intro h v hs ht F hF
    have hh := h v hs ht
    rw [card_sdiff]
    have hcard : (F ∩ (S ∩ incoming g v)).card ≤ F.card := card_le_card inter_subset_left
    exact hh.trans (Nat.sub_le_sub_left (hcard.trans hF) _)


def elemSupport (e : E) : Finset (Arc E T g) := univ.image (Arc.sourceElement e)
def support1 (t : T) : Finset (Arc E T g) := univ.image (Arc.sourceGate1 t)
def support2 (t : T) : Finset (Arc E T g) := univ.image (Arc.sourceGate2 t)

theorem elem_in (e : E) : incoming (T := T) g (.element e) = elemSupport g e := by
  ext x; cases x <;> simp [incoming,head,elemSupport,eq_comm]
theorem gate1_in (t : T) :
    incoming (E := E) g (.gate1 t) = insert (.aGate t) (insert (.bGate t) (support1 g t)) := by
  ext x; cases x <;> simp [incoming,head,support1,eq_comm]
theorem gate2_in (t : T) :
    incoming (E := E) g (.gate2 t) = insert (.gateGate t) (insert (.cGate t) (support2 g t)) := by
  ext x; cases x <;> simp [incoming,head,support2,eq_comm]
theorem gate1_out (t : T) : outgoing a b c g (.gate1 t) = {.gateGate t} := by
  ext x; cases x <;> simp [outgoing,tail]
theorem gate2_out (t : T) : outgoing a b c g (.gate2 t) = {.output t} := by
  ext x; cases x <;> simp [outgoing,tail]
theorem sink_in : incoming (E := E) (T := T) g .sink = univ.image Arc.output := by
  ext x; cases x <;> simp [incoming,head]
theorem elem_in_card (e : E) : (incoming (T := T) g (.element e)).card = g+2 := by
  rw [elem_in,elemSupport,card_image_of_injective]
  · simp
  · intro x y h; cases h; rfl
theorem gate1_in_card (t : T) : (incoming (E := E) g (.gate1 t)).card = g+2 := by
  rw [gate1_in,card_insert_of_notMem,card_insert_of_notMem,support1,card_image_of_injective]
  · simp
  · intro x y h; cases h; rfl
  · simp [support1]
  · simp [support1]
theorem gate2_in_card (t : T) : (incoming (E := E) g (.gate2 t)).card = g+2 := by
  rw [gate2_in,card_insert_of_notMem,card_insert_of_notMem,support2,card_image_of_injective]
  · simp
  · intro x y h; cases h; rfl
  · simp [support2]
  · simp [support2]

theorem local_output_bound (S : Finset (Arc E T g)) (h : localRule a b c g S)
    (v : Vertex E T) (hs : v ≠ .source) (ht : v ≠ .sink)
    (hc : (incoming g v).card = g+2) : loadOut a b c g S v ≤ 1 := by
  have hi : loadIn g S v ≤ g+2 := by
    unfold loadIn; rw [← hc]; exact card_le_card inter_subset_right
  have hh := h v hs ht
  omega
theorem selected_out_saturates (S : Finset (Arc E T g)) (h : localRule a b c g S)
    (v : Vertex E T) (hs : v ≠ .source) (ht : v ≠ .sink)
    (hc : (incoming g v).card = g+2)
    (x : Arc E T g) (hx : x ∈ S) (hout : tail a b c g x = v) :
    incoming g v ⊆ S := by
  have hmem : x ∈ S ∩ outgoing a b c g v := by simp [outgoing,hx,hout]
  have hp : 0 < loadOut a b c g S v := card_pos.mpr ⟨x,hmem⟩
  have hh := h v hs ht
  have hi : g+2 ≤ loadIn g S v := by omega
  have he : S ∩ incoming g v = incoming g v := eq_of_subset_of_card_le inter_subset_right (by
    rw [hc]; exact hi)
  intro y hy
  have hy' : y ∈ S ∩ incoming g v := he.symm ▸ hy
  exact (mem_inter.mp hy').1

theorem output_requires_tuple (S : Finset (Arc E T g)) (h : localRule a b c g S)
    (t : T) (ht : Arc.output t ∈ S) :
    Arc.aGate t ∈ S ∧ Arc.bGate t ∈ S ∧ Arc.cGate t ∈ S := by
  have h2 := selected_out_saturates a b c g S h (.gate2 t)
    (by simp) (by simp) (gate2_in_card g t) (.output t) ht rfl
  have hG : Arc.gateGate t ∈ S := h2 (by simp [incoming,head])
  have h1 := selected_out_saturates a b c g S h (.gate1 t)
    (by simp) (by simp) (gate1_in_card g t) (.gateGate t) hG rfl
  exact ⟨h1 (by simp [incoming,head]),h1 (by simp [incoming,head]),h2 (by simp [incoming,head])⟩

def usedTuples (S : Finset (Arc E T g)) : Finset T := univ.filter fun t => Arc.output t ∈ S
def tupleElems (t : T) : Finset E := {a t,b t,c t}
theorem output_matching (S : Finset (Arc E T g)) (h : localRule a b c g S) :
    ∀ t ∈ usedTuples g S, ∀ u ∈ usedTuples g S, t ≠ u →
      Disjoint (tupleElems a b c t) (tupleElems a b c u) := by
  classical
  intro t ht u hu hne
  apply disjoint_left.mpr
  intro e he hf
  have getArc : ∀ j ∈ usedTuples g S, ∀ z ∈ tupleElems a b c j,
     ∃ x ∈ S, tail a b c g x = .element z ∧
       (x = .aGate j ∨ x = .bGate j ∨ x = .cGate j) := by
    intro j hj z hz
    have ho : Arc.output j ∈ S := (mem_filter.mp hj).2
    obtain ⟨ha,hb,hc⟩ := output_requires_tuple a b c g S h j ho
    simp only [tupleElems,mem_insert,mem_singleton] at hz
    rcases hz with rfl | rfl | rfl
    · exact ⟨.aGate j,ha,rfl,Or.inl rfl⟩
    · exact ⟨.bGate j,hb,rfl,Or.inr (Or.inl rfl)⟩
    · exact ⟨.cGate j,hc,rfl,Or.inr (Or.inr rfl)⟩
  obtain ⟨x,hx,hxt,hxtag⟩ := getArc t ht e he
  obtain ⟨y,hy,hyt,hytag⟩ := getArc u hu e hf
  have hxy : x ≠ y := by
    rcases hxtag with rfl | rfl | rfl <;> rcases hytag with rfl | rfl | rfl <;> simp [hne]
  have hsub : {x,y} ⊆ S ∩ outgoing a b c g (.element e) := by
    intro z hz
    simp only [mem_insert,mem_singleton] at hz
    rcases hz with rfl | rfl
    · simp [hx,outgoing,hxt]
    · simp [hy,outgoing,hyt]
  have hh := card_le_card hsub
  simp [hxy] at hh
  have hb := local_output_bound a b c g S h (.element e) (by simp) (by simp) (elem_in_card g e)
  unfold loadOut at hb
  omega
theorem sink_load_tuples (S : Finset (Arc E T g)) :
    loadIn g S .sink = (usedTuples g S).card := by
  have he : S ∩ incoming g .sink = (usedTuples g S).image Arc.output := by
    ext x; cases x <;> simp [incoming,head,usedTuples]
  unfold loadIn
  rw [he,card_image_of_injective]
  intro x y h; cases h; rfl

noncomputable def matchingArcs (M : Finset T) : Finset (Arc E T g) := by
  classical
  exact univ.filter fun x => match x with
   | .sourceElement e _ => ∃ t ∈ M, e ∈ tupleElems a b c t
   | .aGate t | .bGate t | .gateGate t | .cGate t | .output t
   | .sourceGate1 t _ | .sourceGate2 t _ => t ∈ M

theorem matching_gate1_full (M : Finset T) (t : T) (ht : t ∈ M) :
    incoming g (.gate1 t) ⊆ matchingArcs a b c g M := by
  intro x hx
  cases x <;> simp [incoming,head,matchingArcs] at hx ⊢ <;> simpa [hx] using ht

theorem matching_gate2_full (M : Finset T) (t : T) (ht : t ∈ M) :
    incoming g (.gate2 t) ⊆ matchingArcs a b c g M := by
  intro x hx
  cases x <;> simp [incoming,head,matchingArcs] at hx ⊢ <;> simpa [hx] using ht
theorem matching_element_full (M : Finset T) (e : E)
    (he : ∃ t ∈ M, e ∈ tupleElems a b c t) :
    incoming g (.element e) ⊆ matchingArcs a b c g M := by
  intro x hx
  cases x <;> simp [incoming,head,matchingArcs] at hx ⊢
  simpa [hx] using he
theorem matching_elem_out_class (M : Finset T) (e : E) (x : Arc E T g)
    (hx : x ∈ matchingArcs a b c g M ∩ outgoing a b c g (.element e)) :
    ∃ t ∈ M, e ∈ tupleElems a b c t ∧
      (x = .aGate t ∨ x = .bGate t ∨ x = .cGate t) := by
  cases x <;> simp [matchingArcs,outgoing,tail] at hx
  · rename_i t
    exact ⟨t,hx.1,by simp [tupleElems,← hx.2],by simp⟩
  · rename_i t
    exact ⟨t,hx.1,by simp [tupleElems,← hx.2],by simp⟩
  · rename_i t
    exact ⟨t,hx.1,by simp [tupleElems,← hx.2],by simp⟩
theorem matching_elem_out_bound (M : Finset T)
    (hm : ∀ t ∈ M, ∀ u ∈ M, t ≠ u →
      Disjoint (tupleElems a b c t) (tupleElems a b c u))
    (hcoords : ∀ t, a t ≠ b t ∧ a t ≠ c t ∧ b t ≠ c t)
    (e : E) : loadOut a b c g (matchingArcs a b c g M) (.element e) ≤ 1 := by
  unfold loadOut
  rw [card_le_one]
  intro x hx y hy
  obtain ⟨t,ht,het,hx'⟩ := matching_elem_out_class a b c g M e x hx
  obtain ⟨u,hu,heu,hy'⟩ := matching_elem_out_class a b c g M e y hy
  have heq : t = u := by
    by_contra hne
    exact disjoint_left.mp (hm t ht u hu hne) het heu
  subst u
  have xt := (mem_filter.mp (mem_inter.mp hx).2).2
  have yt := (mem_filter.mp (mem_inter.mp hy).2).2
  obtain ⟨hab,hac,hbc⟩ := hcoords t
  rcases hx' with rfl | rfl | rfl <;> rcases hy' with rfl | rfl | rfl <;>
    simp [tail] at xt yt ⊢ <;> aesop
theorem matching_local (M : Finset T)
    (hm : ∀ t ∈ M, ∀ u ∈ M, t ≠ u →
      Disjoint (tupleElems a b c t) (tupleElems a b c u))
    (hcoords : ∀ t, a t ≠ b t ∧ a t ≠ c t ∧ b t ≠ c t) :
    localRule a b c g (matchingArcs a b c g M) := by
  intro v hs ht
  let S := matchingArcs a b c g M
  change loadOut a b c g S v ≤ loadIn g S v - (g+1)
  by_cases hzero : loadOut a b c g S v = 0
  · rw [hzero]; exact Nat.zero_le _
  have hpos : 0 < loadOut a b c g S v := by omega
  obtain ⟨x,hx⟩ := card_pos.mp hpos
  have hfull : incoming g v ⊆ S := by
    cases v with
    | source => exact False.elim (hs rfl)
    | sink => exact False.elim (ht rfl)
    | element e =>
        obtain ⟨t,ht',he,_⟩ := matching_elem_out_class a b c g M e x hx
        exact matching_element_full a b c g M e ⟨t,ht',he⟩
    | gate1 t =>
        have hx' : x = .gateGate t := by
          have h := (mem_inter.mp hx).2
          rw [gate1_out] at h
          exact mem_singleton.mp h
        rw [hx'] at hx
        have hm' : t ∈ M := by simpa [S,matchingArcs] using (mem_inter.mp hx).1
        exact matching_gate1_full a b c g M t hm'
    | gate2 t =>
        have hx' : x = .output t := by
          have h := (mem_inter.mp hx).2
          rw [gate2_out] at h
          exact mem_singleton.mp h
        rw [hx'] at hx
        have hm' : t ∈ M := by simpa [S,matchingArcs] using (mem_inter.mp hx).1
        exact matching_gate2_full a b c g M t hm'
  have hcard : loadIn g S v = g+2 := by
    unfold loadIn
    rw [inter_eq_right.mpr hfull]
    cases v with
    | source => exact False.elim (hs rfl)
    | sink => exact False.elim (ht rfl)
    | element e => exact elem_in_card g e
    | gate1 t => exact gate1_in_card g t
    | gate2 t => exact gate2_in_card g t
  have hout : loadOut a b c g S v ≤ 1 := by
    cases v with
    | source => exact False.elim (hs rfl)
    | sink => exact False.elim (ht rfl)
    | element e => exact matching_elem_out_bound a b c g M hm hcoords e
    | gate1 t =>
      unfold loadOut
      rw [gate1_out]
      exact (card_le_card inter_subset_right).trans (by simp)
    | gate2 t =>
      unfold loadOut
      rw [gate2_out]
      exact (card_le_card inter_subset_right).trans (by simp)
  omega
theorem matching_used (M : Finset T) : usedTuples g (matchingArcs a b c g M) = M := by
  ext t
  simp [usedTuples,matchingArcs]
theorem matching_robust (M : Finset T)
    (hm : ∀ t ∈ M, ∀ u ∈ M, t ≠ u →
      Disjoint (tupleElems a b c t) (tupleElems a b c u))
    (hcoords : ∀ t, a t ≠ b t ∧ a t ≠ c t ∧ b t ≠ c t) :
    robust a b c g (matchingArcs a b c g M) ∧
      loadIn g (matchingArcs a b c g M) .sink = M.card := by
  refine ⟨(robust_iff_localRule a b c g _).mpr (matching_local a b c g M hm hcoords),?_⟩
  rw [sink_load_tuples,matching_used]

def vertexRank : Vertex E T → ℕ
 | .source => 0 | .element _ => 1 | .gate1 _ => 2 | .gate2 _ => 3 | .sink => 4
omit [Fintype E] [Fintype T] [DecidableEq E] [DecidableEq T] in
theorem acyclic_rank (x : Arc E T g) : vertexRank (tail a b c g x) < vertexRank (head g x) := by
  cases x <;> simp [vertexRank,tail,head]
omit [Fintype E] [Fintype T] [DecidableEq E] [DecidableEq T] in
theorem source_sink_conventions (x : Arc E T g) :
    head g x ≠ .source ∧ tail a b c g x ≠ .sink := by
  cases x <;> simp [head,tail]

def guarantee (S : Finset (Arc E T g)) (R : ℕ) : Prop :=
  ∀ F : Finset (Arc E T g), F.card ≤ g+1 →
    R ≤ ((S ∩ incoming g .sink) \ F).card
theorem guarantee_iff (S : Finset (Arc E T g)) (R : ℕ) :
    guarantee g S R ↔ R ≤ loadIn g S .sink - (g+1) := by
  constructor
  · intro h
    let I := S ∩ incoming g .sink
    obtain ⟨F,hsub,hcard⟩ := exists_subset_card_eq (s := I)
      (n := min (g+1) I.card) (min_le_right _ _)
    have hF : F.card ≤ g+1 := by rw [hcard]; exact min_le_left _ _
    have hh := h F hF
    change R ≤ (I \ F).card at hh
    rw [card_sdiff_of_subset hsub,hcard] at hh
    change R ≤ I.card - (g+1)
    omega
  · intro h F hF
    rw [card_sdiff]
    have hcard : (F ∩ (S ∩ incoming g .sink)).card ≤ F.card := card_le_card inter_subset_left
    exact h.trans (Nat.sub_le_sub_left (hcard.trans hF) _)
def IsMatching (M : Finset T) : Prop :=
    ∀ t ∈ M, ∀ u ∈ M, t ≠ u →
      Disjoint (tupleElems a b c t) (tupleElems a b c u)
theorem exact_decision (R : ℕ)
    (hcoords : ∀ t, a t ≠ b t ∧ a t ≠ c t ∧ b t ≠ c t) :
    (∃ S : Finset (Arc E T g), robust a b c g S ∧ guarantee g S R) ↔
    (∃ M : Finset T, IsMatching a b c M ∧ R ≤ M.card - (g+1)) := by
  constructor
  · rintro ⟨S,hS,hR⟩
    refine ⟨usedTuples g S, output_matching a b c g S ((robust_iff_localRule a b c g S).mp hS),?_⟩
    rw [← sink_load_tuples]
    exact (guarantee_iff g S R).mp hR
  · rintro ⟨M,hM,hR⟩
    obtain ⟨hrob,hcard⟩ := matching_robust a b c g M hM hcoords
    refine ⟨matchingArcs a b c g M,hrob,(guarantee_iff g _ R).mpr ?_⟩
    rwa [hcard]
theorem positive_decision
    (hcoords : ∀ t, a t ≠ b t ∧ a t ≠ c t ∧ b t ≠ c t) :
    (∃ S : Finset (Arc E T g), robust a b c g S ∧ guarantee g S 1) ↔
    (∃ M : Finset T, IsMatching a b c M ∧ g+2 ≤ M.card) := by
  rw [exact_decision a b c g 1 hcoords]
  constructor <;> rintro ⟨M,hM,h⟩ <;> exact ⟨M,hM,by omega⟩
end IntegralAM
#print axioms IntegralAM.robust_iff_localRule
#print axioms IntegralAM.elem_in
#print axioms IntegralAM.gate1_in
#print axioms IntegralAM.gate2_in
#print axioms IntegralAM.gate1_out
#print axioms IntegralAM.gate2_out
#print axioms IntegralAM.sink_in
#print axioms IntegralAM.elem_in_card
#print axioms IntegralAM.gate1_in_card
#print axioms IntegralAM.gate2_in_card
#print axioms IntegralAM.local_output_bound
#print axioms IntegralAM.selected_out_saturates
#print axioms IntegralAM.output_requires_tuple
#print axioms IntegralAM.output_matching
#print axioms IntegralAM.sink_load_tuples
#print axioms IntegralAM.matching_gate1_full
#print axioms IntegralAM.matching_gate2_full
#print axioms IntegralAM.matching_element_full
#print axioms IntegralAM.matching_elem_out_class
#print axioms IntegralAM.matching_elem_out_bound
#print axioms IntegralAM.matching_local
#print axioms IntegralAM.matching_used
#print axioms IntegralAM.matching_robust
#print axioms IntegralAM.acyclic_rank
#print axioms IntegralAM.source_sink_conventions
#print axioms IntegralAM.guarantee_iff
#print axioms IntegralAM.exact_decision
#print axioms IntegralAM.positive_decision
