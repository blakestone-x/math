import Core
import Attachment

noncomputable section

namespace PositiveEuler
variable {R C : Type*} [DecidableEq C] (S : CoreSpec R C)
open CoreV

def Reach {V : Type*} (D : Digraph V) :=
  Relation.ReflTransGen (fun u v => v ∈ D.out u)

theorem reach_two {V : Type*} (D : Digraph V) (u v w : V)
    (h1 : v ∈ D.out u) (h2 : w ∈ D.out v) : Reach D u w :=
  (Relation.ReflTransGen.single h1).tail h2

theorem next_right_reach (c : C) :
    Reach (coreGraph S) (.right (S.next c)) (.right c) := by
  apply reach_two (coreGraph S) _ (.chain c)
  · simp [coreGraph,coreOut]
  · simp [coreGraph,coreOut]

theorem iterate_right_reach (c : C) (n : ℕ) :
    Reach (coreGraph S) (.right ((S.next)^[n] c)) (.right c) := by
  induction n with
  | zero => exact Relation.ReflTransGen.refl
  | succ n ih =>
    rw [Function.iterate_succ_apply']
    exact (next_right_reach S ((S.next)^[n] c)).trans ih

theorem row_to_slot (r : R) (j : Fin 4) :
    Reach (coreGraph S) (.orig r (decide (2 ≤ j.val))) (.right (S.slot (r,j))) := by
  apply Relation.ReflTransGen.single
  fin_cases j <;> simp [coreGraph,coreOut,rowPos,rowNeg]

theorem slot_to_row (r : R) (j : Fin 4) :
    Reach (coreGraph S) (.right (S.slot (r,j))) (.orig r (decide (j.val < 2))) := by
  apply Relation.ReflTransGen.single
  rw [show (coreGraph S).out (.right (S.slot (r,j))) = coreOut S (.right (S.slot (r,j))) from rfl,
    out_right_slot]
  simp

theorem row_slot_pair (r : R) (i j : Fin 4) :
    Reach (coreGraph S) (.right (S.slot (r,i))) (.right (S.slot (r,j))) := by
  fin_cases i <;> fin_cases j
  · exact Relation.ReflTransGen.refl
  · exact ((slot_to_row S r 0).trans (row_to_slot S r 2)).trans ((slot_to_row S r 2).trans (row_to_slot S r 1))
  · exact (slot_to_row S r 0).trans (row_to_slot S r 2)
  · exact (slot_to_row S r 0).trans (row_to_slot S r 3)
  · exact ((slot_to_row S r 1).trans (row_to_slot S r 2)).trans ((slot_to_row S r 2).trans (row_to_slot S r 0))
  · exact Relation.ReflTransGen.refl
  · exact (slot_to_row S r 1).trans (row_to_slot S r 2)
  · exact (slot_to_row S r 1).trans (row_to_slot S r 3)
  · exact (slot_to_row S r 2).trans (row_to_slot S r 0)
  · exact (slot_to_row S r 2).trans (row_to_slot S r 1)
  · exact Relation.ReflTransGen.refl
  · exact ((slot_to_row S r 2).trans (row_to_slot S r 0)).trans ((slot_to_row S r 0).trans (row_to_slot S r 3))
  · exact (slot_to_row S r 3).trans (row_to_slot S r 0)
  · exact (slot_to_row S r 3).trans (row_to_slot S r 1)
  · exact ((slot_to_row S r 3).trans (row_to_slot S r 0)).trans ((slot_to_row S r 0).trans (row_to_slot S r 2))
  · exact Relation.ReflTransGen.refl

end PositiveEuler
#print axioms PositiveEuler.reach_two
#print axioms PositiveEuler.next_right_reach
#print axioms PositiveEuler.iterate_right_reach
#print axioms PositiveEuler.row_to_slot
#print axioms PositiveEuler.slot_to_row
#print axioms PositiveEuler.row_slot_pair

namespace PositiveEuler
variable {R B : Type*} [Fintype R] [DecidableEq B]
variable (var : R → Fin 4 → B) (r t : B) (hrt : r ≠ t)
abbrev occurrenceGraph := coreGraph (occurrenceSpec var r t hrt)

omit [DecidableEq B] in
theorem colNext_iterate (b : B) (j : Fin (Fintype.card (Occurrence var b)+2)) (n : ℕ) :
    (colNext var)^[n] ⟨b,j⟩ = ⟨b,(finRotate _)^[n] j⟩ := by
  induction n with
  | zero => rfl
  | succ n ih => rw [Function.iterate_succ_apply',Function.iterate_succ_apply',ih]; rfl

theorem same_bit_reach (b : B) (i j : Fin (Fintype.card (Occurrence var b)+2)) :
    Reach (occurrenceGraph var r t hrt) (.right ⟨b,i⟩) (.right ⟨b,j⟩) := by
  let k := i-j
  have h := iterate_right_reach (occurrenceSpec var r t hrt) ⟨b,j⟩ k.val
  change Reach (occurrenceGraph var r t hrt) (.right ((colNext var)^[k.val] ⟨b,j⟩)) (.right ⟨b,j⟩) at h
  rw [colNext_iterate,← finCycle_eq_finRotate_iterate (k:=k)] at h
  have hh : finCycle k j = i := by simp [k,finCycle]
  rw [hh] at h
  exact h

theorem bit_dummies_reach
    (hocc : ∀ b : B, ∃ q : R, ∃ j : Fin 4, var q j=b)
    (href : ∀ q : R, ∃ j : Fin 4, var q j=r) (b : B) :
    Reach (occurrenceGraph var r t hrt) (.right (dummy var b)) (.right (dummy var r)) ∧
    Reach (occurrenceGraph var r t hrt) (.right (dummy var r)) (.right (dummy var b)) := by
  obtain ⟨q,i,hi⟩ := hocc b
  obtain ⟨j,hj⟩ := href q
  have h1 : Reach (occurrenceGraph var r t hrt) (.right (dummy var b)) (.right (slotEmb var (q,i))) := by
    subst b
    exact same_bit_reach var r t hrt _ 0 (slotEmb var (q,i)).2
  have h2 : Reach (occurrenceGraph var r t hrt) (.right (slotEmb var (q,i))) (.right (dummy var b)) := by
    subst b
    exact same_bit_reach var r t hrt _ (slotEmb var (q,i)).2 0
  have h3 : Reach (occurrenceGraph var r t hrt) (.right (slotEmb var (q,j))) (.right (dummy var r)) := by
    have hh := same_bit_reach var r t hrt (var q j) (slotEmb var (q,j)).2 0
    change Reach (occurrenceGraph var r t hrt) (.right (slotEmb var (q,j))) (.right (dummy var (var q j))) at hh
    rw [hj] at hh
    exact hh
  have h4 : Reach (occurrenceGraph var r t hrt) (.right (dummy var r)) (.right (slotEmb var (q,j))) := by
    have hh := same_bit_reach var r t hrt (var q j) 0 (slotEmb var (q,j)).2
    change Reach (occurrenceGraph var r t hrt) (.right (dummy var (var q j))) (.right (slotEmb var (q,j))) at hh
    rw [hj] at hh
    exact hh
  exact ⟨h1.trans ((row_slot_pair (occurrenceSpec var r t hrt) q i j).trans h3),
    h4.trans ((row_slot_pair (occurrenceSpec var r t hrt) q j i).trans h2)⟩

theorem all_right_reach_ref
    (hocc : ∀ b : B, ∃ q : R, ∃ j : Fin 4, var q j=b)
    (href : ∀ q : R, ∃ j : Fin 4, var q j=r) (c : Column var) :
    Reach (occurrenceGraph var r t hrt) (.right c) (.right (dummy var r)) ∧
    Reach (occurrenceGraph var r t hrt) (.right (dummy var r)) (.right c) := by
  obtain ⟨b,i⟩ := c
  have hh := bit_dummies_reach var r t hrt hocc href b
  exact ⟨(same_bit_reach var r t hrt b i 0).trans hh.1,
    hh.2.trans (same_bit_reach var r t hrt b 0 i)⟩

theorem occurrence_graph_strong
    (hocc : ∀ b : B, ∃ q : R, ∃ j : Fin 4, var q j=b)
    (href : ∀ q : R, ∃ j : Fin 4, var q j=r) :
    ∀ u v, Reach (occurrenceGraph var r t hrt) u v := by
  let S := occurrenceSpec var r t hrt
  let root : CoreV R (Column var) := CoreV.right (dummy var r)
  have reachRef (v : CoreV R (Column var)) :
      Reach (occurrenceGraph var r t hrt) v root ∧ Reach (occurrenceGraph var r t hrt) root v := by
    cases v with
    | right c => exact all_right_reach_ref var r t hrt hocc href c
    | chain c =>
      have he1 : Reach (occurrenceGraph var r t hrt) (.chain c) (.right c) :=
        Relation.ReflTransGen.single (by simp [occurrenceGraph,coreGraph,coreOut])
      have he2 : Reach (occurrenceGraph var r t hrt) (.right (S.next c)) (.chain c) :=
        Relation.ReflTransGen.single (by simp [occurrenceGraph,coreGraph,coreOut,S])
      exact ⟨he1.trans (all_right_reach_ref var r t hrt hocc href c).1,
        (all_right_reach_ref var r t hrt hocc href (S.next c)).2.trans he2⟩
    | orig q b =>
      cases b
      · exact ⟨(row_to_slot S q 0).trans (all_right_reach_ref var r t hrt hocc href (S.slot (q,0))).1,
          (all_right_reach_ref var r t hrt hocc href (S.slot (q,2))).2.trans (slot_to_row S q 2)⟩
      · exact ⟨(row_to_slot S q 2).trans (all_right_reach_ref var r t hrt hocc href (S.slot (q,2))).1,
          (all_right_reach_ref var r t hrt hocc href (S.slot (q,0))).2.trans (slot_to_row S q 0)⟩
    | extraA =>
      have ha : Reach (occurrenceGraph var r t hrt) .extraA .extraB :=
        Relation.ReflTransGen.single (by simp [occurrenceGraph,coreGraph,coreOut])
      have hb : Reach (occurrenceGraph var r t hrt) .extraB root :=
        Relation.ReflTransGen.single (by simp [occurrenceGraph,coreGraph,coreOut,occurrenceSpec,root])
      have hc : Reach (occurrenceGraph var r t hrt) root (.right (dummy var t)) :=
        Relation.ReflTransGen.single (by simp [occurrenceGraph,coreGraph,coreOut,occurrenceSpec,root,slotLookup_dummy])
      have hd : Reach (occurrenceGraph var r t hrt) (.right (dummy var t)) .extraA :=
        Relation.ReflTransGen.single (by
          have hs := slotLookup_dummy var t
          change slotLookup var ⟨t,0⟩ = none at hs
          simp [occurrenceGraph,coreGraph,coreOut,occurrenceSpec,hs,dummy,hrt.symm])
      exact ⟨ha.trans hb,hc.trans hd⟩
    | extraB =>
      have ha : Reach (occurrenceGraph var r t hrt) .extraA .extraB :=
        Relation.ReflTransGen.single (by simp [occurrenceGraph,coreGraph,coreOut])
      have hb : Reach (occurrenceGraph var r t hrt) .extraB root :=
        Relation.ReflTransGen.single (by simp [occurrenceGraph,coreGraph,coreOut,occurrenceSpec,root])
      have hc : Reach (occurrenceGraph var r t hrt) root (.right (dummy var t)) :=
        Relation.ReflTransGen.single (by simp [occurrenceGraph,coreGraph,coreOut,occurrenceSpec,root,slotLookup_dummy])
      have hd : Reach (occurrenceGraph var r t hrt) (.right (dummy var t)) .extraA :=
        Relation.ReflTransGen.single (by
          have hs := slotLookup_dummy var t
          change slotLookup var ⟨t,0⟩ = none at hs
          simp [occurrenceGraph,coreGraph,coreOut,occurrenceSpec,hs,dummy,hrt.symm])
      exact ⟨hb,(hc.trans hd).trans ha⟩
  intro u v
  exact (reachRef u).1.trans (reachRef v).2

end PositiveEuler
#print axioms PositiveEuler.colNext_iterate
#print axioms PositiveEuler.same_bit_reach
#print axioms PositiveEuler.bit_dummies_reach
#print axioms PositiveEuler.all_right_reach_ref
#print axioms PositiveEuler.occurrence_graph_strong

namespace PositiveEuler
variable {X Y : Type*} [Fintype X] [Fintype Y] [DecidableEq X] [DecidableEq Y]

omit [Fintype X] [Fintype Y] [DecidableEq X] [DecidableEq Y] in
theorem sat_occurs [Nonempty X] (clauses : Y → Fin 3 → X) (b : SatBit X Y) :
    ∃ q : SatRow X Y, ∃ j : Fin 4, satSystem clauses q j=b := by
  rcases b with b|(⟨x,b⟩|⟨y,k⟩)
  · let x : X := Classical.choice inferInstance
    cases b
    · exact ⟨.inl x,3,rfl⟩
    · exact ⟨.inl x,2,rfl⟩
  · cases b
    · exact ⟨.inl x,0,rfl⟩
    · exact ⟨.inl x,1,rfl⟩
  · exact ⟨.inr (y,k,false),2,rfl⟩

omit [Fintype X] [Fintype Y] [DecidableEq X] [DecidableEq Y] in
theorem sat_has_ref (clauses : Y → Fin 3 → X) (q : SatRow X Y) :
    ∃ j : Fin 4, satSystem clauses q j=refRBit := by
  use 3
  rcases q with x|⟨y,k,b⟩
  · rfl
  · cases b <;> rfl

theorem sat_graph_strong [Nonempty X] (clauses : Y → Fin 3 → X) :
    ∀ u v, Reach (satGraph clauses) u v :=
  occurrence_graph_strong (satSystem clauses) refRBit refTBit _
    (sat_occurs clauses) (sat_has_ref clauses)

end PositiveEuler
#print axioms PositiveEuler.sat_occurs
#print axioms PositiveEuler.sat_has_ref
#print axioms PositiveEuler.sat_graph_strong
namespace PositiveEuler

theorem gadget_arc (i j : Fin 12) (h : j ∈ gadget.out i) : Reach gadget i j :=
  Relation.ReflTransGen.single h

theorem gadget_to_root (i : Fin 12) : Reach gadget i 11 := by
  fin_cases i
  · exact (((gadget_arc 0 1 (by decide))).trans (gadget_arc 1 3 (by decide))).trans (gadget_arc 3 11 (by decide))
  · exact ((gadget_arc 1 3 (by decide))).trans (gadget_arc 3 11 (by decide))
  · exact ((gadget_arc 2 3 (by decide))).trans (gadget_arc 3 11 (by decide))
  · exact (gadget_arc 3 11 (by decide))
  · exact (((gadget_arc 4 1 (by decide))).trans (gadget_arc 1 3 (by decide))).trans (gadget_arc 3 11 (by decide))
  · exact ((((gadget_arc 5 10 (by decide))).trans (gadget_arc 10 2 (by decide))).trans (gadget_arc 2 3 (by decide))).trans (gadget_arc 3 11 (by decide))
  · exact ((((((gadget_arc 6 8 (by decide))).trans (gadget_arc 8 5 (by decide))).trans (gadget_arc 5 10 (by decide))).trans (gadget_arc 10 2 (by decide))).trans (gadget_arc 2 3 (by decide))).trans (gadget_arc 3 11 (by decide))
  · exact ((((((gadget_arc 7 8 (by decide))).trans (gadget_arc 8 5 (by decide))).trans (gadget_arc 5 10 (by decide))).trans (gadget_arc 10 2 (by decide))).trans (gadget_arc 2 3 (by decide))).trans (gadget_arc 3 11 (by decide))
  · exact (((((gadget_arc 8 5 (by decide))).trans (gadget_arc 5 10 (by decide))).trans (gadget_arc 10 2 (by decide))).trans (gadget_arc 2 3 (by decide))).trans (gadget_arc 3 11 (by decide))
  · exact (((((gadget_arc 9 5 (by decide))).trans (gadget_arc 5 10 (by decide))).trans (gadget_arc 10 2 (by decide))).trans (gadget_arc 2 3 (by decide))).trans (gadget_arc 3 11 (by decide))
  · exact (((gadget_arc 10 2 (by decide))).trans (gadget_arc 2 3 (by decide))).trans (gadget_arc 3 11 (by decide))
  · exact Relation.ReflTransGen.refl

theorem gadget_from_root (i : Fin 12) : Reach gadget 11 i := by
  fin_cases i
  · exact ((gadget_arc 11 4 (by decide))).trans (gadget_arc 4 0 (by decide))
  · exact ((gadget_arc 11 4 (by decide))).trans (gadget_arc 4 1 (by decide))
  · exact (((gadget_arc 11 4 (by decide))).trans (gadget_arc 4 1 (by decide))).trans (gadget_arc 1 2 (by decide))
  · exact (((gadget_arc 11 4 (by decide))).trans (gadget_arc 4 1 (by decide))).trans (gadget_arc 1 3 (by decide))
  · exact (gadget_arc 11 4 (by decide))
  · exact ((((((gadget_arc 11 4 (by decide))).trans (gadget_arc 4 0 (by decide))).trans (gadget_arc 0 10 (by decide))).trans (gadget_arc 10 7 (by decide))).trans (gadget_arc 7 8 (by decide))).trans (gadget_arc 8 5 (by decide))
  · exact ((((((gadget_arc 11 4 (by decide))).trans (gadget_arc 4 0 (by decide))).trans (gadget_arc 0 10 (by decide))).trans (gadget_arc 10 7 (by decide))).trans (gadget_arc 7 9 (by decide))).trans (gadget_arc 9 6 (by decide))
  · exact ((((gadget_arc 11 4 (by decide))).trans (gadget_arc 4 0 (by decide))).trans (gadget_arc 0 10 (by decide))).trans (gadget_arc 10 7 (by decide))
  · exact (((((gadget_arc 11 4 (by decide))).trans (gadget_arc 4 0 (by decide))).trans (gadget_arc 0 10 (by decide))).trans (gadget_arc 10 7 (by decide))).trans (gadget_arc 7 8 (by decide))
  · exact (((((gadget_arc 11 4 (by decide))).trans (gadget_arc 4 0 (by decide))).trans (gadget_arc 0 10 (by decide))).trans (gadget_arc 10 7 (by decide))).trans (gadget_arc 7 9 (by decide))
  · exact (((gadget_arc 11 4 (by decide))).trans (gadget_arc 4 0 (by decide))).trans (gadget_arc 0 10 (by decide))
  · exact Relation.ReflTransGen.refl

variable {V : Type*} (D : Digraph V)

theorem reach_map {U W : Type*} (A : Digraph U) (B : Digraph W) (f : U → W)
    (h : ∀ u v, v ∈ A.out u → f v ∈ B.out (f u))
    {u v : U} (hp : Reach A u v) : Reach B (f u) (f v) := by
  induction hp with
  | refl => exact Relation.ReflTransGen.refl
  | tail hab hbc ih => exact ih.tail (h _ _ hbc)

theorem old_reach {u v : V} (h : Reach D u v) :
    Reach (attachedGraph D) (.inl u) (.inl v) :=
  reach_map D (attachedGraph D) Sum.inl (fun _ _ hh => (old_old_out D _ _).mpr hh) h

theorem gadget_embed_arc (l : Low D) (i j : Fin 12) (h : j ∈ gadget.out i) :
    gadgetEmbed D l j ∈ (attachedGraph D).out (gadgetEmbed D l i) := by
  by_cases hi : i.val < 11
  · let k : Fin 11 := ⟨i.val,hi⟩
    have he : i = k.castSucc := Fin.ext rfl
    rw [he] at h ⊢
    rw [gadgetEmbed_private]
    change gadgetEmbed D l j ∈ (gadget.out k.castSucc).map (gadgetEmbed D l)
    exact List.mem_map_of_mem h
  · have he : i=11 := Fin.ext (by omega)
    subst i
    rw [gadgetEmbed_root]
    by_cases hj : j.val < 11
    · let k : Fin 11 := ⟨j.val,hj⟩
      have he : j=k.castSucc := Fin.ext rfl
      rw [he] at h ⊢
      rw [gadgetEmbed_private]
      exact (old_private_out D l.val l k).mpr ⟨rfl,h⟩
    · have he : j=11 := Fin.ext (by omega)
      subst j
      exact False.elim (gadget.noLoop 11 h)

theorem gadget_reach_map (l : Low D) {i j : Fin 12} (h : Reach gadget i j) :
    Reach (attachedGraph D) (gadgetEmbed D l i) (gadgetEmbed D l j) :=
  reach_map gadget (attachedGraph D) (gadgetEmbed D l) (gadget_embed_arc D l) h

def baseVertex : AttachedV D → V
  | .inl v => v
  | .inr (l,_) => l.val

theorem attached_to_base (v : AttachedV D) :
    Reach (attachedGraph D) v (.inl (baseVertex D v)) := by
  rcases v with v|⟨l,i⟩
  · exact Relation.ReflTransGen.refl
  · simpa [gadgetEmbed_private,gadgetEmbed_root,baseVertex] using
      gadget_reach_map D l (gadget_to_root i.castSucc)

theorem attached_from_base (v : AttachedV D) :
    Reach (attachedGraph D) (.inl (baseVertex D v)) v := by
  rcases v with v|⟨l,i⟩
  · exact Relation.ReflTransGen.refl
  · simpa [gadgetEmbed_private,gadgetEmbed_root,baseVertex] using
      gadget_reach_map D l (gadget_from_root i.castSucc)

theorem attached_strong (h : ∀ u v, Reach D u v) :
    ∀ u v, Reach (attachedGraph D) u v := by
  intro u v
  exact (attached_to_base D u).trans ((old_reach D (h (baseVertex D u) (baseVertex D v))).trans
    (attached_from_base D v))

end PositiveEuler
#print axioms PositiveEuler.gadget_arc
#print axioms PositiveEuler.gadget_to_root
#print axioms PositiveEuler.gadget_from_root
#print axioms PositiveEuler.reach_map
#print axioms PositiveEuler.old_reach
#print axioms PositiveEuler.gadget_embed_arc
#print axioms PositiveEuler.gadget_reach_map
#print axioms PositiveEuler.attached_to_base
#print axioms PositiveEuler.attached_from_base
#print axioms PositiveEuler.attached_strong

namespace PositiveEuler
variable {X Y : Type*} [Fintype X] [Fintype Y] [DecidableEq X] [DecidableEq Y]

abbrev RegularSatV (clauses : Y → Fin 3 → X) := AttachedV (satGraph clauses)
def regularSatGraph (clauses : Y → Fin 3 → X) : Digraph (RegularSatV clauses) :=
  attachedGraph (satGraph clauses)
def regularSatRoot (clauses : Y → Fin 3 → X) : RegularSatV clauses :=
  .inl (satRoot clauses)

theorem regular_sat_finite (clauses : Y → Fin 3 → X) : Finite (RegularSatV clauses) :=
  inferInstance

theorem regular_sat_degree (clauses : Y → Fin 3 → X) (v : RegularSatV clauses) :
    ((regularSatGraph clauses).out v).length = 2 ∧
    ((regularSatGraph clauses).inn v).length = 2 :=
  attached_two_regular (satGraph clauses) (sat_graph_degree clauses) v

theorem regular_sat_strong [Nonempty X] (clauses : Y → Fin 3 → X) :
    ∀ u v, Reach (regularSatGraph clauses) u v :=
  attached_strong (satGraph clauses) (sat_graph_strong clauses)

theorem regular_sat_unordered_count (clauses : Y → Fin 3 → X) :
    Nat.card (Quotient (unorderedPartitionSetoid (regularSatGraph clauses))) =
      2 ^ (Fintype.card X + 5*Fintype.card Y) * Nat.card (SatSolutions clauses) := by
  rw [unordered_count (regularSatGraph clauses) (regularSatRoot clauses)]
  change Nat.card {z : AttachedV (satGraph clauses) → Bool //
    feasible (attachedGraph (satGraph clauses)) z ∧ z (.inl (satRoot clauses))=false} = _
  rw [attached_graph_pinned_count,sat_graph_exact_count]

theorem regular_sat_exists (clauses : Y → Fin 3 → X) :
    (∃ z, feasible (regularSatGraph clauses) z) ↔ ∃ a, ExactOne clauses a := by
  constructor
  · rintro ⟨z,hz⟩
    let p := normalizeColor (regularSatGraph clauses) (regularSatRoot clauses) ⟨z,hz⟩
    have hp := attachedFeasible_restrict (satGraph clauses) p.val p.property.1
    exact (sat_graph_iff clauses).mp ⟨restrictColor (satGraph clauses) p.val,hp,p.property.2⟩
  · intro h
    obtain ⟨z,hz,_⟩ := (sat_graph_iff clauses).mpr h
    exact ⟨extendColor (satGraph clauses) z,feasible_extend (satGraph clauses) z hz⟩

theorem regular_sat_complete [Nonempty X] (clauses : Y → Fin 3 → X) :
    (∀ v, ((regularSatGraph clauses).out v).length=2 ∧ ((regularSatGraph clauses).inn v).length=2) ∧
    (∀ u v, Reach (regularSatGraph clauses) u v) ∧
    ((∃ z, feasible (regularSatGraph clauses) z) ↔ ∃ a, ExactOne clauses a) ∧
    Nat.card (Quotient (unorderedPartitionSetoid (regularSatGraph clauses))) =
      2 ^ (Fintype.card X + 5*Fintype.card Y) * Nat.card (SatSolutions clauses) :=
  ⟨regular_sat_degree clauses,regular_sat_strong clauses,regular_sat_exists clauses,
    regular_sat_unordered_count clauses⟩

end PositiveEuler
#print axioms PositiveEuler.regular_sat_finite
#print axioms PositiveEuler.regular_sat_degree
#print axioms PositiveEuler.regular_sat_strong
#print axioms PositiveEuler.regular_sat_unordered_count
#print axioms PositiveEuler.regular_sat_exists
#print axioms PositiveEuler.regular_sat_complete

namespace PositiveEuler
open scoped BigOperators
open Finset

theorem column_card {R B : Type*} [Fintype R] [Fintype B] [DecidableEq B]
    (var : R → Fin 4 → B) :
    Fintype.card (Column var) = 4*Fintype.card R + 2*Fintype.card B := by
  classical
  let f : R × Fin 4 → B := fun o => var o.1 o.2
  have hc : ∑ b : B, Fintype.card (Occurrence var b) = 4*Fintype.card R := by
    have h := Fintype.card_congr (Equiv.sigmaFiberEquiv f)
    rw [Fintype.card_sigma,Fintype.card_prod,Fintype.card_fin] at h
    simpa [f,Nat.mul_comm] using h
  rw [Fintype.card_sigma]
  simp only [Fintype.card_fin, sum_add_distrib,hc]
  simp [Nat.mul_comm]

theorem core_vertex_card {R C : Type*} [Fintype R] [Fintype C] :
    Fintype.card (CoreV R C) = 2*Fintype.card R + 2*Fintype.card C + 2 := by
  have h := Fintype.card_congr (coreVEquiv R C)
  simp at h
  omega

variable {X Y : Type*} [Fintype X] [Fintype Y] [DecidableEq X] [DecidableEq Y]

theorem sat_graph_vertex_card (clauses : Y → Fin 3 → X) :
    Fintype.card (CoreV (SatRow X Y) (Column (satSystem clauses))) =
      18*Fintype.card X + 72*Fintype.card Y + 10 := by
  rw [core_vertex_card,column_card]
  unfold SatRow SatBit
  simp
  omega

theorem attached_vertex_bound {V : Type*} [Fintype V] (D : Digraph V) :
    Nat.card (AttachedV D) ≤ 12*Fintype.card V := by
  classical
  letI : Fintype (Low D) := Fintype.ofFinite _
  have h := Fintype.card_le_of_injective (fun l : Low D => l.val) Subtype.val_injective
  rw [Nat.card_eq_fintype_card,Fintype.card_sum,Fintype.card_prod,Fintype.card_fin]
  omega

theorem regular_sat_vertex_bound (clauses : Y → Fin 3 → X) :
    Nat.card (RegularSatV clauses) ≤ 12*(18*Fintype.card X + 72*Fintype.card Y + 10) := by
  have h := attached_vertex_bound (satGraph clauses)
  rw [sat_graph_vertex_card] at h
  exact h

end PositiveEuler
#print axioms PositiveEuler.column_card
#print axioms PositiveEuler.core_vertex_card
#print axioms PositiveEuler.sat_graph_vertex_card
#print axioms PositiveEuler.attached_vertex_bound
#print axioms PositiveEuler.regular_sat_vertex_bound
