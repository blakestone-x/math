
import Mathlib.Data.Fintype.Pi
import Mathlib.SetTheory.Cardinal.Finite
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Data.Fintype.EquivFin
import Mathlib.Data.Fintype.Sigma
import Mathlib.Logic.Equiv.Fin.Rotate
import Mathlib.Data.Fintype.Prod
import Mathlib.Data.Fintype.Sum
import Mathlib.Data.Fintype.Card
import Mathlib.Data.List.Count
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.NormNum

import Gadget
noncomputable section

namespace PositiveEuler
variable {R C : Type*} [DecidableEq C]

-- General cyclic occurrence system. Each column has at most one original-row occurrence.
inductive CoreV (R C : Type*) where
  | orig : R → Bool → CoreV R C
  | chain : C → CoreV R C
  | right : C → CoreV R C
  | extraA : CoreV R C
  | extraB : CoreV R C
  deriving DecidableEq

structure CoreSpec (R C : Type*) where
  slot : R × Fin 4 ↪ C
  slotInv : C → Option (R × Fin 4)
  slot_iff : ∀ c r j, slotInv c = some (r,j) ↔ slot (r,j) = c
  next : Equiv.Perm C
  next_ne : ∀ c, next c ≠ c
  refR : C
  refT : C
  refs_ne : refR ≠ refT
  refR_dummy : slotInv refR = none
  refT_dummy : slotInv refT = none

variable (S : CoreSpec R C)
open CoreV

def rowPos (S : CoreSpec R C) (r : R) : List (CoreV R C) :=
  [.right (S.slot (r,0)),.right (S.slot (r,1))]

def rowNeg (S : CoreSpec R C) (r : R) : List (CoreV R C) :=
  [.right (S.slot (r,2)),.right (S.slot (r,3))]

def coreOut (S : CoreSpec R C) : CoreV R C → List (CoreV R C)
  | .orig r b => if b then rowNeg S r else rowPos S r
  | .chain c => [.right c]
  | .right c =>
      .chain (S.next.symm c) ::
      (match S.slotInv c with
       | some (r,j) => [.orig r (decide (j.val < 2))]
       | none => if c = S.refR then [.right S.refT]
         else if c = S.refT then [.extraA] else [])
  | .extraA => [.extraB]
  | .extraB => [.right S.refR]

def coreIn (S : CoreSpec R C) : CoreV R C → List (CoreV R C)
  | .orig r b => if b then rowPos S r else rowNeg S r
  | .chain c => [.right (S.next c)]
  | .right c =>
      .chain c ::
      (match S.slotInv c with
       | some (r,j) => [.orig r (!decide (j.val < 2))]
       | none => if c = S.refR then [.extraB]
         else if c = S.refT then [.right S.refR] else [])
  | .extraA => [.right S.refT]
  | .extraB => [.extraA]

omit [DecidableEq C] in
theorem slot_not_refR (r : R) (j : Fin 4) : S.slot (r,j) ≠ S.refR := by
  intro h
  have hh := (S.slot_iff S.refR r j).mpr h
  rw [S.refR_dummy] at hh
  contradiction

omit [DecidableEq C] in
theorem slot_not_refT (r : R) (j : Fin 4) : S.slot (r,j) ≠ S.refT := by
  intro h
  have hh := (S.slot_iff S.refT r j).mpr h
  rw [S.refT_dummy] at hh
  contradiction

omit [DecidableEq C] in
theorem slotInv_slot (r : R) (j : Fin 4) : S.slotInv (S.slot (r,j)) = some (r,j) :=
  (S.slot_iff _ _ _).mpr rfl

theorem out_right_slot (r : R) (j : Fin 4) :
    coreOut S (.right (S.slot (r,j))) =
      [.chain (S.next.symm (S.slot (r,j))),.orig r (decide (j.val < 2))] := by
  simp [coreOut,slotInv_slot]

theorem in_right_slot (r : R) (j : Fin 4) :
    coreIn S (.right (S.slot (r,j))) =
      [.chain (S.slot (r,j)),.orig r (!decide (j.val < 2))] := by
  simp [coreIn,slotInv_slot]

def coreFeasible (S : CoreSpec R C) (z : CoreV R C → Bool) : Prop :=
  ∀ v, localOK (coreOut S) (coreIn S) z v

def coreData (S : CoreSpec R C) (z : CoreV R C → Bool) : Prop :=
  (∀ c, z (.right (S.next c)) = z (.right c) ∧ z (.chain c) = !z (.right c)) ∧
  (∀ r, z (.orig r true) = z (.orig r false)) ∧
  (∀ r, localOK (coreOut S) (coreIn S) z (.orig r false)) ∧
  z (.extraA) = z (.right S.refR) ∧ z (.extraB) = z (.right S.refT) ∧
    z (.right S.refR) ≠ z (.right S.refT)

theorem chain_data (z : CoreV R C → Bool) (h : coreFeasible S z) (c : C) :
    z (.right (S.next c)) = z (.right c) ∧ z (.chain c) = !z (.right c) := by
  have hh := (local_one_iff z (.chain c) (.right c) (.right (S.next c))).mp (h (.chain c))
  constructor
  · exact hh.2.trans hh.1.symm
  · cases hc : z (.chain c) <;> cases hr : z (.right c) <;> simp [hc,hr] at hh ⊢

theorem reference_data (z : CoreV R C → Bool) (h : coreFeasible S z) :
    z (.extraA) = z (.right S.refR) ∧ z (.extraB) = z (.right S.refT) ∧
    z (.right S.refR) ≠ z (.right S.refT) := by
  have ha := (local_one_iff z .extraA .extraB (.right S.refT)).mp (h .extraA)
  have hb := (local_one_iff z .extraB (.right S.refR) .extraA).mp (h .extraB)
  have ha' : z .extraA = z (.right S.refR) := hb.2.trans hb.1.symm
  have hb' : z .extraB = z (.right S.refT) := ha.1.trans ha.2.symm
  refine ⟨ha',hb',?_⟩
  rw [←ha',←hb',ha.1]
  cases z .extraA <;> decide

omit [DecidableEq C] in
theorem chain_crossings (z : CoreV R C → Bool)
    (h : ∀ c, z (.right (S.next c)) = z (.right c) ∧ z (.chain c) = !z (.right c)) (c : C) :
    crossing z (.right c) [.chain (S.next.symm c)] = 1 ∧
      crossing z (.right c) [.chain c] = 1 := by
  have hn := (h (S.next.symm c)).1
  rw [Equiv.apply_symm_apply] at hn
  rw [crossing_one,crossing_one,(h _).2,(h _).2,← hn]
  cases z (.right c) <;> decide

theorem row_pair_data (z : CoreV R C → Bool) (h : coreFeasible S z) (r : R) :
    z (.orig r true) = z (.orig r false) := by
  let c := S.slot (r,0)
  have hh := h (.right c)
  have hc := chain_crossings S z (chain_data S z h) c
  unfold localOK at hh
  rw [out_right_slot,in_right_slot] at hh
  change crossing z (.right c) [.chain (S.next.symm c),.orig r true] =
      crossing z (.right c) [.chain c,.orig r false] ∧ _ at hh
  rw [crossing_one,crossing_one] at hc
  simp only [crossing_cons,crossing_nil,hc.1,hc.2] at hh
  have he : (if z (.orig r true) = z (.right c) then 0 else 1 : ℕ) =
      (if z (.orig r false) = z (.right c) then 0 else 1) := by omega
  exact bit_equal_from_crossing he

theorem coreFeasible_data_forward (z : CoreV R C → Bool) (h : coreFeasible S z) : coreData S z :=
  ⟨chain_data S z h,row_pair_data S z h,fun r => h (.orig r false),reference_data S z h⟩

theorem coreData_feasible (z : CoreV R C → Bool) (h : coreData S z) :
    coreFeasible S z := by
  obtain ⟨hc,ho,hr,ha,hb,hd⟩ := h
  intro v
  cases v with
  | orig r b =>
    cases b
    · exact hr r
    · have h := hr r
      unfold localOK at h ⊢
      simp only [coreOut,coreIn,if_true] at h ⊢
      -- The vertex color determines crossing counts.
      have crossEq (L : List (CoreV R C)) :
          crossing z (.orig r true) L = crossing z (.orig r false) L := by
        simp [crossing,ho r]
      rw [crossEq,crossEq]
      exact ⟨h.1.symm,h.1 ▸ h.2⟩
  | chain c =>
    apply (local_one_iff z (.chain c) (.right c) (.right (S.next c))).mpr
    rw [(hc c).1,(hc c).2]
    simp
  | extraA =>
    apply (local_one_iff z .extraA .extraB (.right S.refT)).mpr
    rw [ha,hb]
    cases hR : z (.right S.refR) <;> cases hT : z (.right S.refT) <;> simp_all
  | extraB =>
    apply (local_one_iff z .extraB (.right S.refR) .extraA).mpr
    rw [ha,hb]
    cases hR : z (.right S.refR) <;> cases hT : z (.right S.refT) <;> simp_all
  | right c =>
    have hh := chain_crossings S z hc c
    unfold localOK
    rw [crossing_one,crossing_one] at hh
    simp only [coreOut,coreIn,crossing_cons,hh.1,hh.2]
    cases hslot : S.slotInv c with
    | some rj =>
      obtain ⟨r,j⟩ := rj
      simp only [crossing_one]
      cases hi : decide (j.val < 2) <;> simp [ho r]
    | none =>
      by_cases hR : c = S.refR
      · subst c
        simp [crossing_one,hb]
      · by_cases hT : c = S.refT
        · subst c
          simp [S.refs_ne.symm,crossing_one,ha]
        · simp [hR,hT,crossing_nil]

theorem coreFeasible_iff_data (z : CoreV R C → Bool) : coreFeasible S z ↔ coreData S z :=
  ⟨coreFeasible_data_forward S z,coreData_feasible S z⟩

end PositiveEuler
#print axioms PositiveEuler.slot_not_refR
#print axioms PositiveEuler.slot_not_refT
#print axioms PositiveEuler.slotInv_slot
#print axioms PositiveEuler.out_right_slot
#print axioms PositiveEuler.in_right_slot
#print axioms PositiveEuler.chain_data
#print axioms PositiveEuler.reference_data
#print axioms PositiveEuler.chain_crossings
#print axioms PositiveEuler.row_pair_data
#print axioms PositiveEuler.coreFeasible_data_forward
#print axioms PositiveEuler.coreData_feasible
#print axioms PositiveEuler.coreFeasible_iff_data


namespace PositiveEuler
variable {R C : Type*} [DecidableEq C] (S : CoreSpec R C)
open CoreV

omit [DecidableEq C] in
theorem slotInv_none_not_slot {c : C} (h : S.slotInv c = none) (r : R) (j : Fin 4) :
    S.slot (r,j) ≠ c := by
  intro hc
  have hh := (S.slot_iff c r j).mpr hc
  rw [h] at hh
  contradiction

theorem orig_right_agree (r : R) (b : Bool) (c : C) :
    right c ∈ coreOut S (orig r b) ↔ orig r b ∈ coreIn S (right c) := by
  classical
  cases h : S.slotInv c with
  | none =>
    have h0 := slotInv_none_not_slot S h r 0
    have h1 := slotInv_none_not_slot S h r 1
    have h2 := slotInv_none_not_slot S h r 2
    have h3 := slotInv_none_not_slot S h r 3
    cases b <;> by_cases hR : c=S.refR <;> by_cases hT : c=S.refT <;>
      simp [coreOut,coreIn,rowPos,rowNeg,h,hR,hT,h0.symm,h1.symm,h2.symm,h3.symm,S.refR_dummy,S.refT_dummy,S.refs_ne.symm,Ne.symm (slot_not_refR S r 0),Ne.symm (slot_not_refR S r 1),Ne.symm (slot_not_refR S r 2),Ne.symm (slot_not_refR S r 3),Ne.symm (slot_not_refT S r 0),Ne.symm (slot_not_refT S r 1),Ne.symm (slot_not_refT S r 2),Ne.symm (slot_not_refT S r 3)]
  | some v =>
    obtain ⟨r',j⟩ := v
    have hc := (S.slot_iff c r' j).mp h
    subst c
    fin_cases j <;> cases b <;>
      simp [coreOut,coreIn,rowPos,rowNeg,slotInv_slot,S.slot.injective.eq_iff,eq_comm]

theorem right_orig_agree (c : C) (r : R) (b : Bool) :
    orig r b ∈ coreOut S (right c) ↔ right c ∈ coreIn S (orig r b) := by
  classical
  cases h : S.slotInv c with
  | none =>
    have h0 := slotInv_none_not_slot S h r 0
    have h1 := slotInv_none_not_slot S h r 1
    have h2 := slotInv_none_not_slot S h r 2
    have h3 := slotInv_none_not_slot S h r 3
    cases b <;> by_cases hR : c=S.refR <;> by_cases hT : c=S.refT <;>
      simp [coreOut,coreIn,rowPos,rowNeg,h,hR,hT,h0.symm,h1.symm,h2.symm,h3.symm,S.refR_dummy,S.refT_dummy,S.refs_ne.symm,Ne.symm (slot_not_refR S r 0),Ne.symm (slot_not_refR S r 1),Ne.symm (slot_not_refR S r 2),Ne.symm (slot_not_refR S r 3),Ne.symm (slot_not_refT S r 0),Ne.symm (slot_not_refT S r 1),Ne.symm (slot_not_refT S r 2),Ne.symm (slot_not_refT S r 3)]
  | some v =>
    obtain ⟨r',j⟩ := v
    have hc := (S.slot_iff c r' j).mp h
    subst c
    fin_cases j <;> cases b <;>
      simp [coreOut,coreIn,rowPos,rowNeg,slotInv_slot,S.slot.injective.eq_iff,eq_comm]

theorem right_right_out (c d : C) :
    right d ∈ coreOut S (right c) ↔ c=S.refR ∧ d=S.refT := by
  by_cases hR : c=S.refR
  · subst c
    simp [coreOut,S.refR_dummy]
  · cases hs : S.slotInv c with
    | none => by_cases ht : c=S.refT <;> simp [coreOut,hs,hR,ht,S.refT_dummy,S.refs_ne.symm]
    | some p => obtain ⟨r,j⟩ := p; simp [coreOut,hs,hR]

theorem right_right_in (c d : C) :
    right c ∈ coreIn S (right d) ↔ c=S.refR ∧ d=S.refT := by
  by_cases hT : d=S.refT
  · subst d
    simp [coreIn,S.refT_dummy,S.refs_ne.symm]
  · cases hs : S.slotInv d with
    | none => by_cases hr : d=S.refR <;> simp [coreIn,hs,hr,hT,S.refR_dummy,S.refs_ne]
    | some p => obtain ⟨r,j⟩ := p; simp [coreIn,hs,hT]

set_option linter.unusedSimpArgs false in
theorem core_agree (u v : CoreV R C) : v ∈ coreOut S u ↔ u ∈ coreIn S v := by
  classical
  cases u <;> cases v
  all_goals first
    | exact orig_right_agree S _ _ _
    | exact right_orig_agree S _ _ _
    | rw [right_right_out,right_right_in]
    | simp [coreOut,coreIn,rowPos,rowNeg]
  case chain.right a b =>
    cases hs : S.slotInv b with
    | none => by_cases hR : b=S.refR <;> by_cases hT : b=S.refT <;>
        simp [hs,hR,hT,S.refR_dummy,S.refT_dummy,S.refs_ne,S.refs_ne.symm,eq_comm]
    | some p => obtain ⟨r,j⟩ := p; simp [hs,eq_comm]
  case right.chain a b =>
    cases hs : S.slotInv a with
    | none => by_cases hR : a=S.refR <;> by_cases hT : a=S.refT <;>
        simp [hs,hR,hT,S.refR_dummy,S.refT_dummy,S.refs_ne,S.refs_ne.symm,Equiv.eq_symm_apply,eq_comm]
    | some p => obtain ⟨r,j⟩ := p; simp [hs,Equiv.eq_symm_apply,eq_comm]
  case right.extraA a =>
    by_cases ht : a=S.refT
    · subst a; simp [S.refT_dummy,S.refs_ne.symm]
    · cases hs : S.slotInv a with
      | none => by_cases hr : a=S.refR <;> simp [hs,hr,ht,S.refR_dummy,S.refs_ne]
      | some p => obtain ⟨r,j⟩ := p; simp [hs,ht]
  case right.extraB a =>
    cases hs : S.slotInv a with
    | none => by_cases hr : a=S.refR <;> by_cases ht : a=S.refT <;>
        simp [hs,hr,ht,S.refR_dummy,S.refT_dummy,S.refs_ne,S.refs_ne.symm]
    | some p => obtain ⟨r,j⟩ := p; simp [hs]
  case extraA.right a =>
    cases hs : S.slotInv a with
    | none => by_cases hr : a=S.refR <;> by_cases ht : a=S.refT <;>
        simp [hs,hr,ht,S.refR_dummy,S.refT_dummy,S.refs_ne,S.refs_ne.symm]
    | some p => obtain ⟨r,j⟩ := p; simp [hs]
  case extraB.right a =>
    by_cases hr : a=S.refR
    · subst a; simp [S.refR_dummy]
    · cases hs : S.slotInv a with
      | none => by_cases ht : a=S.refT <;> simp [hs,hr,ht,S.refT_dummy,S.refs_ne.symm]
      | some p => obtain ⟨r,j⟩ := p; simp [hs,hr]

  all_goals split <;> (try split) <;> simp

end PositiveEuler
#print axioms PositiveEuler.slotInv_none_not_slot
#print axioms PositiveEuler.orig_right_agree
#print axioms PositiveEuler.right_orig_agree
#print axioms PositiveEuler.right_right_out
#print axioms PositiveEuler.right_right_in
#print axioms PositiveEuler.core_agree

namespace PositiveEuler
variable {R C : Type*} [DecidableEq C] (S : CoreSpec R C)
open CoreV

omit [DecidableEq C] in
theorem rowPos_nodup (r : R) : (rowPos S r).Nodup := by
  simp [rowPos,S.slot.injective.eq_iff]

omit [DecidableEq C] in
theorem rowNeg_nodup (r : R) : (rowNeg S r).Nodup := by
  simp [rowNeg,S.slot.injective.eq_iff]

set_option linter.unusedSimpArgs false in
theorem core_out_nodup (v : CoreV R C) : (coreOut S v).Nodup := by
  cases v with
  | orig r b =>
    cases b
    · exact rowPos_nodup S r
    · exact rowNeg_nodup S r
  | chain c => simp [coreOut]
  | right c =>
    cases hs : S.slotInv c with
    | some p => obtain ⟨r,j⟩ := p; simp [coreOut,hs]
    | none => by_cases hr : c=S.refR <;> by_cases ht : c=S.refT <;>
        simp [coreOut,hs,hr,ht,S.refR_dummy,S.refT_dummy,S.refs_ne,S.refs_ne.symm]
  | extraA => simp [coreOut]
  | extraB => simp [coreOut]

set_option linter.unusedSimpArgs false in
theorem core_in_nodup (v : CoreV R C) : (coreIn S v).Nodup := by
  cases v with
  | orig r b =>
    cases b
    · exact rowNeg_nodup S r
    · exact rowPos_nodup S r
  | chain c => simp [coreIn]
  | right c =>
    cases hs : S.slotInv c with
    | some p => obtain ⟨r,j⟩ := p; simp [coreIn,hs]
    | none => by_cases hr : c=S.refR <;> by_cases ht : c=S.refT <;>
        simp [coreIn,hs,hr,ht,S.refR_dummy,S.refT_dummy,S.refs_ne,S.refs_ne.symm]
  | extraA => simp [coreIn]
  | extraB => simp [coreIn]

theorem core_noLoop (v : CoreV R C) : v ∉ coreOut S v := by
  cases v with
  | orig r b => cases b <;> simp [coreOut,rowPos,rowNeg]
  | chain c => simp [coreOut]
  | right c =>
    rw [right_right_out]
    rintro ⟨hr,ht⟩
    exact S.refs_ne (hr.symm.trans ht)
  | extraA => simp [coreOut]
  | extraB => simp [coreOut]

-- Directed simplicity: membership in incoming and outgoing lists is disjoint.
omit [DecidableEq C] in
theorem nextInv_ne (c : C) : S.next.symm c ≠ c := by
  intro h
  have hh := congrArg S.next h
  rw [Equiv.apply_symm_apply] at hh
  exact S.next_ne c hh.symm

set_option linter.unusedSimpArgs false in
theorem core_in_out_disjoint (u v : CoreV R C) :
    v ∈ coreOut S u → v ∉ coreIn S u := by
  classical
  cases u with
  | orig r b =>
    cases v <;> cases b <;> simp [coreOut,coreIn,rowPos,rowNeg]
    all_goals rintro (h|h) <;> rw [h] <;> simp [S.slot.injective.eq_iff]
  | chain c =>
    cases v
    all_goals try simp [coreOut,coreIn]
    case right d =>
      intro h
      rw [h]
      exact (S.next_ne c).symm
  | right c =>
    cases hs : S.slotInv c with
    | some p =>
      obtain ⟨r,j⟩ := p
      cases v
      all_goals try simp [coreOut,coreIn,hs]
      case orig r' b =>
        fin_cases j <;> cases b <;> simp_all
      case chain d =>
        intro h
        rw [h]
        exact nextInv_ne S c
    | none =>
      by_cases hr : c=S.refR
      · subst c
        cases v <;> simp [coreOut,coreIn,S.refR_dummy]
        intro h
        rw [h]
        exact nextInv_ne S _
      · by_cases ht : c=S.refT
        · subst c
          cases v <;> simp [coreOut,coreIn,S.refT_dummy,S.refs_ne.symm]
          intro h
          rw [h]
          exact nextInv_ne S _
        · cases v <;> simp [coreOut,coreIn,hs,hr,ht]
          intro h
          rw [h]
          exact nextInv_ne S _
  | extraA => cases v <;> simp [coreOut,coreIn]
  | extraB => cases v <;> simp [coreOut,coreIn]

def coreGraph : Digraph (CoreV R C) where
  out := coreOut S
  inn := coreIn S
  agree := core_agree S
  outNodup := core_out_nodup S
  inNodup := core_in_nodup S
  noLoop := core_noLoop S
  noOpposite := fun u v h hh => core_in_out_disjoint S u v h ((core_agree S v u).mp hh)

set_option linter.unusedSimpArgs false in
theorem core_degrees (v : CoreV R C) :
    ((coreGraph S).out v).length = ((coreGraph S).inn v).length ∧
    1 ≤ ((coreGraph S).out v).length ∧ ((coreGraph S).out v).length ≤ 2 := by
  cases v with
  | orig r b => cases b <;> simp [coreGraph,coreOut,coreIn,rowPos,rowNeg]
  | chain c => simp [coreGraph,coreOut,coreIn]
  | right c =>
    cases hs : S.slotInv c with
    | some p => obtain ⟨r,j⟩ := p; simp [coreGraph,coreOut,coreIn,hs]
    | none =>
      by_cases hr : c=S.refR <;> by_cases ht : c=S.refT <;>
        simp [coreGraph,coreOut,coreIn,hs,hr,ht,S.refR_dummy,S.refT_dummy,S.refs_ne,S.refs_ne.symm]
  | extraA => simp [coreGraph,coreOut,coreIn]
  | extraB => simp [coreGraph,coreOut,coreIn]

end PositiveEuler
#print axioms PositiveEuler.rowPos_nodup
#print axioms PositiveEuler.rowNeg_nodup
#print axioms PositiveEuler.core_out_nodup
#print axioms PositiveEuler.core_in_nodup
#print axioms PositiveEuler.core_noLoop
#print axioms PositiveEuler.core_in_out_disjoint
#print axioms PositiveEuler.core_degrees

#print axioms PositiveEuler.nextInv_ne

namespace PositiveEuler
variable {R B : Type*} [Fintype R] [DecidableEq B]

abbrev Occurrence (var : R → Fin 4 → B) (b : B) :=
  {o : R × Fin 4 // var o.1 o.2 = b}
noncomputable instance occFintype (var : R → Fin 4 → B) (b : B) :
    Fintype (Occurrence var b) := Fintype.ofFinite _

abbrev Column (var : R → Fin 4 → B) := Σ b : B, Fin (Fintype.card (Occurrence var b) + 2)

def slotFn (var : R → Fin 4 → B) (o : R × Fin 4) : Column var :=
  ⟨var o.1 o.2, ⟨(Fintype.equivFin (Occurrence var (var o.1 o.2)) ⟨o,rfl⟩).val + 1, by
    have h := (Fintype.equivFin (Occurrence var (var o.1 o.2)) ⟨o,rfl⟩).isLt
    omega⟩⟩

def slotEmb (var : R → Fin 4 → B) : R × Fin 4 ↪ Column var where
  toFun := slotFn var
  inj' := by
    intro x y h
    have hb : var x.1 x.2 = var y.1 y.2 := congrArg Sigma.fst h
    have hv : (slotFn var x).2.val = (slotFn var y).2.val :=
      congrArg (fun c : Column var => c.2.val) h
    -- Extract equality of occurrence indices after transporting the common bit.
    generalize hx : var x.1 x.2 = b at *
    have hy : var y.1 y.2 = b := hb.symm
    have hx' : (slotFn var x).2.val =
        (Fintype.equivFin (Occurrence var b) ⟨x,hx⟩).val+1 := by
      unfold slotFn
      cases hx
      rfl
    have hy' : (slotFn var y).2.val =
        (Fintype.equivFin (Occurrence var b) ⟨y,hy⟩).val+1 := by
      unfold slotFn
      cases hy
      rfl
    rw [hx',hy'] at hv
    have he : Fintype.equivFin (Occurrence var b) ⟨x,hx⟩ =
        Fintype.equivFin (Occurrence var b) ⟨y,hy⟩ := Fin.ext (by omega)
    exact congrArg Subtype.val ((Fintype.equivFin _).injective he)

def dummy (var : R → Fin 4 → B) (b : B) : Column var := ⟨b,0⟩

omit [DecidableEq B] in
theorem slot_ne_dummy (var : R → Fin 4 → B) (o : R × Fin 4) (b : B) :
    slotEmb var o ≠ dummy var b := by
  intro h
  have hh := congrArg (fun c : Column var => c.2.val) h
  change _ + 1 = 0 at hh
  omega

def slotLookup (var : R → Fin 4 → B) (c : Column var) : Option (R × Fin 4) :=
  by
    classical
    exact if h : ∃ o, slotEmb var o = c then some (Classical.choose h) else none

theorem slotLookup_iff (var : R → Fin 4 → B) (c : Column var) (o : R × Fin 4) :
    slotLookup var c = some o ↔ slotEmb var o = c := by
  classical
  unfold slotLookup
  split
  next h =>
    constructor
    · intro hh
      have he := Option.some.inj hh
      rw [← he]
      exact Classical.choose_spec h
    · intro hh
      exact congrArg some ((slotEmb var).injective ((Classical.choose_spec h).trans hh.symm))
  next h =>
    simp
    intro hh
    exact h ⟨o,hh⟩

theorem slotLookup_dummy (var : R → Fin 4 → B) (b : B) :
    slotLookup var (dummy var b) = none := by
  classical
  unfold slotLookup
  split
  next h => obtain ⟨o,ho⟩ := h; exact False.elim (slot_ne_dummy var o b ho)
  next => rfl

def colNext (var : R → Fin 4 → B) : Equiv.Perm (Column var) :=
  Equiv.sigmaCongrRight fun b => finRotate (Fintype.card (Occurrence var b) + 2)

omit [DecidableEq B] in
theorem colNext_ne (var : R → Fin 4 → B) (c : Column var) : colNext var c ≠ c := by
  obtain ⟨b,i⟩ := c
  intro h
  have hh : (finRotate _ i).val = i.val := congrArg (fun c : Column var => c.2.val) h
  rw [coe_finRotate] at hh
  split at hh
  · rename_i hi
    rw [hi] at hh
    simp at hh
  · omega

def occurrenceSpec (var : R → Fin 4 → B) (r t : B) (hrt : r ≠ t) : CoreSpec R (Column var) where
  slot := slotEmb var
  slotInv := slotLookup var
  slot_iff := fun c r j => slotLookup_iff var c (r,j)
  next := colNext var
  next_ne := colNext_ne var
  refR := dummy var r
  refT := dummy var t
  refs_ne := fun h => hrt (congrArg Sigma.fst h)
  refR_dummy := slotLookup_dummy var r
  refT_dummy := slotLookup_dummy var t

theorem constant_on_cycle {n : ℕ} (g : Fin (n+2) → Bool)
    (h : ∀ i, g (finRotate _ i) = g i) (i : Fin (n+2)) : g i = g 0 := by
  have hi : (finRotate (n+2))^[i.val] 0 = i := by
    rw [← finCycle_eq_finRotate_iterate (k := i)]
    simp [finCycle]
  rw [← hi]
  generalize i.val = m
  induction m with
  | zero => rfl
  | succ m ih => rw [Function.iterate_succ_apply',h,ih]

theorem right_constant (var : R → Fin 4 → B) (r t : B) (hrt : r ≠ t)
    (z : CoreV R (Column var) → Bool) (hc : ∀ c, z (.right ((occurrenceSpec var r t hrt).next c)) = z (.right c))
    (c : Column var) : z (.right c) = z (.right (dummy var c.1)) := by
  obtain ⟨b,i⟩ := c
  exact constant_on_cycle (fun j => z (.right ⟨b,j⟩)) (fun j => hc ⟨b,j⟩) i

end PositiveEuler
#print axioms PositiveEuler.slotEmb
#print axioms PositiveEuler.slot_ne_dummy
#print axioms PositiveEuler.slotLookup_iff
#print axioms PositiveEuler.slotLookup_dummy
#print axioms PositiveEuler.colNext_ne
#print axioms PositiveEuler.constant_on_cycle
#print axioms PositiveEuler.right_constant

namespace PositiveEuler
variable {R B : Type*} [Fintype R] [DecidableEq B]
variable (var : R → Fin 4 → B) (r t : B) (hrt : r ≠ t)

def rowEquation (a : B → Bool) (j : R) : Prop :=
  bits (a (var j 0)) + bits (a (var j 1)) =
    bits (a (var j 2)) + bits (a (var j 3))

def allowedRow (a : B → Bool) (j : R) (b : Bool) : Prop :=
  a (var j 0) ≠ b ∨ a (var j 1) ≠ b

abbrev Assignment :=
  {a : B → Bool // a r = false ∧ a t = true ∧ ∀ j, rowEquation var a j}

abbrev Choice (a : Assignment var r t) :=
  {b : R → Bool // ∀ j, allowedRow var a.val j (b j)}

def liftCoreColor (a : B → Bool) (b : R → Bool) : CoreV R (Column var) → Bool
  | .orig j _ => b j
  | .chain c => !a c.1
  | .right c => a c.1
  | .extraA => a r
  | .extraB => a t

theorem liftCoreColor_feasible (a : Assignment var r t) (b : Choice var r t a) :
    coreFeasible (occurrenceSpec var r t hrt) (liftCoreColor var r t a.val b.val) := by
  apply (coreFeasible_iff_data _ _).mpr
  refine ⟨?_,?_,?_,?_,?_,?_⟩
  · intro c
    cases c
    simp [liftCoreColor,occurrenceSpec,colNext,Equiv.sigmaCongrRight]
  · intro j; rfl
  · intro j
    exact (local_two_iff (liftCoreColor var r t a.val b.val) (.orig j false)
      (.right (slotEmb var (j,0))) (.right (slotEmb var (j,1)))
      (.right (slotEmb var (j,2))) (.right (slotEmb var (j,3)))).mpr
      ⟨a.property.2.2 j,b.property j⟩
  · rfl
  · rfl
  · change a.val r ≠ a.val t
    rw [a.property.1,a.property.2.1]
    decide

abbrev PinnedCore :=
  {z : CoreV R (Column var) → Bool // coreFeasible (occurrenceSpec var r t hrt) z ∧
    z (.right (dummy var r)) = false}

def readCoreAssignment (z : PinnedCore var r t hrt) : Assignment var r t := by
  let a : B → Bool := fun b => z.val (.right (dummy var b))
  have hd := (coreFeasible_iff_data _ _).mp z.property.1
  have ht : a t = true := by
    have hh := hd.2.2.2.2.2
    change a r ≠ a t at hh
    cases h : a t
    · exact False.elim (hh (z.property.2.trans h.symm))
    · rfl
  have heq (j : R) : rowEquation var a j := by
    have hh := hd.2.2.1 j
    have hlocal := (local_two_iff z.val (.orig j false)
      (.right (slotEmb var (j,0))) (.right (slotEmb var (j,1)))
      (.right (slotEmb var (j,2))) (.right (slotEmb var (j,3)))).mp hh
    have hc := right_constant var r t hrt z.val (fun c => (hd.1 c).1)
    have h0 := hc (slotEmb var (j,0))
    have h1 := hc (slotEmb var (j,1))
    have h2 := hc (slotEmb var (j,2))
    have h3 := hc (slotEmb var (j,3))
    rw [h0,h1,h2,h3] at hlocal
    exact hlocal.1
  exact ⟨a,z.property.2,ht,heq⟩

def readCoreChoice (z : PinnedCore var r t hrt) : Choice var r t (readCoreAssignment var r t hrt z) := by
  refine ⟨fun j => z.val (.orig j false),?_⟩
  intro j
  have hd := (coreFeasible_iff_data _ _).mp z.property.1
  have hh := hd.2.2.1 j
  have hlocal := (local_two_iff z.val (.orig j false)
    (.right (slotEmb var (j,0))) (.right (slotEmb var (j,1)))
    (.right (slotEmb var (j,2))) (.right (slotEmb var (j,3)))).mp hh
  have hc := right_constant var r t hrt z.val (fun c => (hd.1 c).1)
  rw [hc (slotEmb var (j,0)),hc (slotEmb var (j,1))] at hlocal
  exact hlocal.2

def pinnedCoreEquiv : PinnedCore var r t hrt ≃ (Σ a : Assignment var r t, Choice var r t a) where
  toFun z := ⟨readCoreAssignment var r t hrt z,readCoreChoice var r t hrt z⟩
  invFun p := ⟨liftCoreColor var r t p.1.val p.2.val,
    liftCoreColor_feasible var r t hrt p.1 p.2,p.1.property.1⟩
  left_inv z := by
    have hd := (coreFeasible_iff_data _ _).mp z.property.1
    have hc := right_constant var r t hrt z.val (fun c => (hd.1 c).1)
    apply Subtype.ext
    funext v
    cases v with
    | orig j b =>
      cases b
      · rfl
      · exact (hd.2.1 j).symm
    | chain c =>
      change (!z.val (.right (dummy var c.1))) = z.val (.chain c)
      rw [← hc c,(hd.1 c).2]
    | right c =>
      exact (hc c).symm
    | extraA => exact hd.2.2.2.1.symm
    | extraB => exact hd.2.2.2.2.1.symm
  right_inv p := by
    obtain ⟨a,b⟩ := p
    rfl

end PositiveEuler
#print axioms PositiveEuler.liftCoreColor_feasible
#print axioms PositiveEuler.pinnedCoreEquiv

namespace PositiveEuler
variable {R B : Type*} [Fintype R] (var : R → Fin 4 → B) (r t : B)
abbrev MixedRows (a : B → Bool) :=
  {j : R // a (var j 0) ≠ a (var j 1)}

def choiceEquiv (a : Assignment var r t) :
    Choice var r t a ≃ (MixedRows var a.val → Bool) := by
  classical
  refine {
    toFun := fun b j => b.val j.val
    invFun := fun c => ⟨fun j => if h : a.val (var j 0) ≠ a.val (var j 1) then c ⟨j,h⟩
      else !a.val (var j 0),?_⟩
    left_inv := ?_
    right_inv := ?_ }
  · intro j
    unfold allowedRow
    dsimp
    split
    next h =>
      by_cases hh : a.val (var j 0) = c ⟨j,h⟩
      · right; exact fun h' => h (hh.trans h'.symm)
      · exact Or.inl hh
    next h =>
      left
      cases a.val (var j 0) <;> decide
  · intro b
    apply Subtype.ext
    funext j
    dsimp
    split
    · rfl
    next h =>
      have he := b.property j
      unfold allowedRow at he
      have h' : a.val (var j 0) = a.val (var j 1) := not_ne_iff.mp h
      rw [←h'] at he
      have hne := he.elim id id
      cases h0 : a.val (var j 0) <;> cases hb : b.val j <;> simp [h0,hb] at hne ⊢
  · intro c
    funext j
    simp [j.property]

theorem choice_card (a : Assignment var r t) :
    Nat.card (Choice var r t a) = 2 ^ Nat.card (MixedRows var a.val) := by
  classical
  letI : Fintype (MixedRows var a.val) := Fintype.ofFinite _
  rw [Nat.card_congr (choiceEquiv var r t a),Nat.card_eq_fintype_card,Nat.card_eq_fintype_card,Fintype.card_pi]
  simp

theorem pinned_core_count [Fintype B] [DecidableEq B] (hrt : r ≠ t)
    (q : ℕ) (h : ∀ a : Assignment var r t, Nat.card (MixedRows var a.val) = q) :
    Nat.card (PinnedCore var r t hrt) = 2 ^ q * Nat.card (Assignment var r t) := by
  classical
  letI : Fintype (Assignment var r t) := Fintype.ofFinite _
  letI : ∀ a : Assignment var r t, Fintype (Choice var r t a) := fun _ => Fintype.ofFinite _
  rw [Nat.card_congr (pinnedCoreEquiv var r t hrt),Nat.card_eq_fintype_card,Fintype.card_sigma]
  simp_rw [← Nat.card_eq_fintype_card,choice_card var r t,h]
  simp [Nat.card_eq_fintype_card,mul_comm]

end PositiveEuler
#print axioms PositiveEuler.choiceEquiv
#print axioms PositiveEuler.choice_card
#print axioms PositiveEuler.pinned_core_count

namespace PositiveEuler
variable {X Y : Type*}
abbrev SatBit (X Y : Type*) := Bool ⊕ ((X × Bool) ⊕ (Y × Fin 3))
abbrev SatRow (X Y : Type*) := X ⊕ (Y × Fin 3 × Bool)
def refRBit : SatBit X Y := .inl false
def refTBit : SatBit X Y := .inl true
def varBit (x : X) : SatBit X Y := .inr (.inl (x,false))
def complementBit (x : X) : SatBit X Y := .inr (.inl (x,true))
def auxBit (y : Y) (k : Fin 3) : SatBit X Y := .inr (.inr (y,k))

def four (a b c d : α) (i : Fin 4) : α :=
  match i.val with
  | 0 => a
  | 1 => b
  | 2 => c
  | _ => d

def satSystem (clauses : Y → Fin 3 → X) : SatRow X Y → Fin 4 → SatBit X Y
  | .inl x => four (varBit x) (complementBit x) refTBit refRBit
  | .inr (y,k,false) => four (varBit (clauses y (k+1))) (varBit (clauses y (k+2)))
      (auxBit y k) refRBit
  | .inr (y,k,true) => four (auxBit y k) (varBit (clauses y k)) refTBit refRBit

def ExactOne (clauses : Y → Fin 3 → X) (a : X → Bool) : Prop :=
  ∀ y, bits (a (clauses y 0)) + bits (a (clauses y 1)) + bits (a (clauses y 2)) = 1

abbrev SatSolutions (clauses : Y → Fin 3 → X) := {a : X → Bool // ExactOne clauses a}

def satAssignment (clauses : Y → Fin 3 → X) (a : X → Bool) : SatBit X Y → Bool
  | .inl b => b
  | .inr (.inl (x,false)) => a x
  | .inr (.inl (x,true)) => !a x
  | .inr (.inr (y,k)) => !a (clauses y k)

theorem bits_not (b : Bool) : bits (!b) = 1 - bits b := by cases b <;> decide

theorem satAssignment_ok (clauses : Y → Fin 3 → X) (a : SatSolutions clauses) :
    ∀ j, rowEquation (satSystem clauses) (satAssignment clauses a.val) j := by
  intro j
  cases j with
  | inl x =>
    change bits (a.val x) + bits (!a.val x) = bits true + bits false
    cases a.val x <;> decide
  | inr p =>
    obtain ⟨y,k,b⟩ := p
    have h : bits (a.val (clauses y 0)) + bits (a.val (clauses y 1)) + bits (a.val (clauses y 2)) = 1 := a.property y
    cases b
    · change bits (a.val (clauses y (k+1))) + bits (a.val (clauses y (k+2))) =
        bits (!a.val (clauses y k)) + bits false
      rw [bits_not]
      fin_cases k
      · change bits (a.val (clauses y 1)) + bits (a.val (clauses y 2)) =
          1 - bits (a.val (clauses y 0)) + bits false
        change _ = _ + 0
        omega
      · change bits (a.val (clauses y 2)) + bits (a.val (clauses y 0)) =
          1 - bits (a.val (clauses y 1)) + bits false
        change _ = _ + 0
        omega
      · change bits (a.val (clauses y 0)) + bits (a.val (clauses y 1)) =
          1 - bits (a.val (clauses y 2)) + bits false
        change _ = _ + 0
        omega
    · change bits (!a.val (clauses y k)) + bits (a.val (clauses y k)) =
        bits true + bits false
      cases a.val (clauses y k) <;> decide

def SatAssignments (clauses : Y → Fin 3 → X) :=
  Assignment (satSystem clauses) refRBit refTBit

theorem satAssignment_read (clauses : Y → Fin 3 → X) (a : SatAssignments clauses) :
    ExactOne clauses (fun x => a.val (varBit x)) := by
  intro y
  have h₁ := a.property.2.2 (.inr (y,0,false))
  have h₂ := a.property.2.2 (.inr (y,0,true))
  change bits (a.val (varBit (clauses y 1))) + bits (a.val (varBit (clauses y 2))) =
    bits (a.val (auxBit y 0)) + bits (a.val refRBit) at h₁
  change bits (a.val (auxBit y 0)) + bits (a.val (varBit (clauses y 0))) =
    bits (a.val refTBit) + bits (a.val refRBit) at h₂
  rw [a.property.1] at h₁ h₂
  rw [a.property.2.1] at h₂
  simp [bits] at h₁ h₂ ⊢
  omega

theorem bit_sum_one (a b : Bool) (h : bits a + bits b = 1) : a = !b := by
  cases a <;> cases b <;> simp_all [bits]

theorem satAssignment_unique (clauses : Y → Fin 3 → X) (a : SatAssignments clauses) :
    satAssignment clauses (fun x => a.val (varBit x)) = a.val := by
  funext v
  rcases v with b|(⟨x,b⟩|⟨y,k⟩)
  · cases b
    · exact a.property.1.symm
    · exact a.property.2.1.symm
  · cases b
    · rfl
    · have hh := a.property.2.2 (.inl x)
      change bits (a.val (varBit x)) + bits (a.val (complementBit x)) =
        bits (a.val refTBit) + bits (a.val refRBit) at hh
      rw [a.property.1,a.property.2.1] at hh
      exact (bit_sum_one (a.val (complementBit x)) (a.val (varBit x)) (by simpa [bits,Nat.add_comm] using hh)).symm
  · have hh := a.property.2.2 (.inr (y,k,true))
    change bits (a.val (auxBit y k)) + bits (a.val (varBit (clauses y k))) =
      bits (a.val refTBit) + bits (a.val refRBit) at hh
    rw [a.property.1,a.property.2.1] at hh
    exact (bit_sum_one _ _ (by simpa [bits] using hh)).symm

def satAssignmentEquiv (clauses : Y → Fin 3 → X) :
    SatAssignments clauses ≃ SatSolutions clauses where
  toFun a := ⟨fun x => a.val (varBit x),satAssignment_read clauses a⟩
  invFun a := ⟨satAssignment clauses a.val,rfl,rfl,satAssignment_ok clauses a⟩
  left_inv a := Subtype.ext (satAssignment_unique clauses a)
  right_inv _ := rfl

end PositiveEuler
#print axioms PositiveEuler.bits_not
#print axioms PositiveEuler.satAssignment_ok
#print axioms PositiveEuler.satAssignment_read
#print axioms PositiveEuler.bit_sum_one
#print axioms PositiveEuler.satAssignment_unique
#print axioms PositiveEuler.satAssignmentEquiv

namespace PositiveEuler
variable {X Y : Type*}

def localMixed (f : Fin 3 → Bool) (p : Fin 3 × Bool) : Prop :=
  if p.2 then True else f (p.1+1) ≠ f (p.1+2)

instance localMixedDecidable (f : Fin 3 → Bool) (p : Fin 3 × Bool) : Decidable (localMixed f p) := by
  unfold localMixed
  infer_instance

theorem localMixed_card (f : Fin 3 → Bool) (h : bits (f 0) + bits (f 1) + bits (f 2) = 1) :
    Nat.card {p : Fin 3 × Bool // localMixed f p} = 5 := by
  cases h0 : f 0 <;> cases h1 : f 1 <;> cases h2 : f 2 <;> simp [bits,h0,h1,h2] at h
  all_goals
    first
    | have hf : f = (fun k => k == 2) := by
        funext k
        fin_cases k <;> simp [h0,h1,h2]
      rw [hf,Nat.card_eq_fintype_card]; decide
    | have hf : f = (fun k => k == 1) := by
        funext k
        fin_cases k <;> simp [h0,h1,h2]
      rw [hf,Nat.card_eq_fintype_card]; decide
    | have hf : f = (fun k => k == 0) := by
        funext k
        fin_cases k <;> simp [h0,h1,h2]
      rw [hf,Nat.card_eq_fintype_card]; decide

def localMixedEquiv (clauses : Y → Fin 3 → X) (a : SatSolutions clauses) :
    MixedRows (satSystem clauses) (satAssignment clauses a.val) ≃
      X ⊕ (Σ y : Y, {p : Fin 3 × Bool // localMixed (fun k => a.val (clauses y k)) p}) := by
  refine {
    toFun := ?_
    invFun := ?_
    left_inv := ?_
    right_inv := ?_ }
  · rintro ⟨j,hj⟩
    rcases j with x|⟨y,k,b⟩
    · exact .inl x
    · refine .inr ⟨y,⟨(k,b),?_⟩⟩
      cases b
      · exact hj
      · trivial
  · intro v
    rcases v with x|⟨y,⟨⟨k,b⟩,hp⟩⟩
    · refine ⟨.inl x,?_⟩
      change a.val x ≠ !a.val x
      cases a.val x <;> decide
    · refine ⟨.inr (y,k,b),?_⟩
      cases b
      · exact hp
      · change (!a.val (clauses y k)) ≠ a.val (clauses y k)
        cases a.val (clauses y k) <;> decide
  · rintro ⟨j,hj⟩
    apply Subtype.ext
    cases j <;> rfl
  · intro v
    cases v
    · rfl
    · rename_i p
      rcases p with ⟨y,⟨⟨k,b⟩,hp⟩⟩
      rfl

theorem sat_mixed_count [Fintype X] [Fintype Y] (clauses : Y → Fin 3 → X)
    (a : SatAssignments clauses) :
    Nat.card (MixedRows (satSystem clauses) a.val) = Fintype.card X + 5 * Fintype.card Y := by
  classical
  let b := satAssignmentEquiv clauses a
  have hb : satAssignment clauses b.val = a.val := satAssignment_unique clauses a
  rw [← hb,Nat.card_congr (localMixedEquiv clauses b)]
  letI : ∀ y : Y, Fintype {p : Fin 3 × Bool // localMixed (fun k => b.val (clauses y k)) p} :=
    fun _ => Fintype.ofFinite _
  rw [Nat.card_eq_fintype_card,Fintype.card_sum,Fintype.card_sigma]
  have hh : ∀ y : Y, Fintype.card {p : Fin 3 × Bool // localMixed (fun k => b.val (clauses y k)) p} = 5 := by
    intro y
    rw [← Nat.card_eq_fintype_card]
    exact localMixed_card _ (b.property y)
  simp_rw [hh]
  simp [Nat.mul_comm]

theorem sat_exact_pinned_count [Fintype X] [Fintype Y] [DecidableEq X] [DecidableEq Y]
    (clauses : Y → Fin 3 → X) :
    Nat.card (PinnedCore (satSystem clauses) refRBit refTBit (by intro hh; simp [refRBit,refTBit] at hh)) =
      2 ^ (Fintype.card X + 5 * Fintype.card Y) * Nat.card (SatSolutions clauses) := by
  rw [pinned_core_count _ _ _ _ _ (sat_mixed_count clauses)]
  change 2 ^ (Fintype.card X + 5 * Fintype.card Y) * Nat.card (SatAssignments clauses) = _
  rw [Nat.card_congr (satAssignmentEquiv clauses)]

end PositiveEuler
#print axioms PositiveEuler.localMixed_card
#print axioms PositiveEuler.localMixedEquiv
#print axioms PositiveEuler.sat_mixed_count
#print axioms PositiveEuler.sat_exact_pinned_count

namespace PositiveEuler

def coreVEquiv (R C : Type*) : CoreV R C ≃ (R × Bool) ⊕ (C ⊕ (C ⊕ Bool)) where
  toFun
    | .orig r b => .inl (r,b)
    | .chain c => .inr (.inl c)
    | .right c => .inr (.inr (.inl c))
    | .extraA => .inr (.inr (.inr false))
    | .extraB => .inr (.inr (.inr true))
  invFun
    | .inl (r,b) => .orig r b
    | .inr (.inl c) => .chain c
    | .inr (.inr (.inl c)) => .right c
    | .inr (.inr (.inr false)) => .extraA
    | .inr (.inr (.inr true)) => .extraB
  left_inv x := by cases x <;> rfl
  right_inv x := by
    rcases x with ⟨r,b⟩|(c|(c|b))
    all_goals first | rfl | cases b <;> rfl

noncomputable instance coreVFintype {R C : Type*} [Fintype R] [Fintype C] : Fintype (CoreV R C) :=
  Fintype.ofEquiv _ (coreVEquiv R C).symm

variable {X Y : Type*} [Fintype X] [Fintype Y] [DecidableEq X] [DecidableEq Y]

def satGraph (clauses : Y → Fin 3 → X) :
    Digraph (CoreV (SatRow X Y) (Column (satSystem clauses))) :=
  coreGraph (occurrenceSpec (satSystem clauses) refRBit refTBit
    (by intro hh; simp [refRBit,refTBit] at hh))

def satRoot (clauses : Y → Fin 3 → X) : CoreV (SatRow X Y) (Column (satSystem clauses)) :=
  .right (dummy (satSystem clauses) refRBit)

theorem sat_graph_degree (clauses : Y → Fin 3 → X) (v : CoreV (SatRow X Y) (Column (satSystem clauses))) :
    ((satGraph clauses).out v).length = ((satGraph clauses).inn v).length ∧
    1 ≤ ((satGraph clauses).out v).length ∧ ((satGraph clauses).out v).length ≤ 2 :=
  core_degrees _ v

theorem sat_graph_exact_count (clauses : Y → Fin 3 → X) :
    Nat.card {z : CoreV (SatRow X Y) (Column (satSystem clauses)) → Bool //
      feasible (satGraph clauses) z ∧ z (satRoot clauses)=false} =
      2 ^ (Fintype.card X + 5 * Fintype.card Y) * Nat.card (SatSolutions clauses) :=
  sat_exact_pinned_count clauses

theorem sat_graph_iff (clauses : Y → Fin 3 → X) :
    (∃ z, feasible (satGraph clauses) z ∧ z (satRoot clauses)=false) ↔
      ∃ a, ExactOne clauses a := by
  classical
  have h := sat_graph_exact_count clauses
  have hz : Nat.card {z : CoreV (SatRow X Y) (Column (satSystem clauses)) → Bool //
      feasible (satGraph clauses) z ∧ z (satRoot clauses)=false} ≠ 0 ↔
      ∃ z, feasible (satGraph clauses) z ∧ z (satRoot clauses)=false := by
    rw [Nat.card_ne_zero]
    constructor
    · rintro ⟨⟨z,hz⟩,_⟩
      exact ⟨z,hz⟩
    · rintro ⟨z,hz⟩
      exact ⟨⟨⟨z,hz⟩⟩,inferInstance⟩
  have hsat : Nat.card (SatSolutions clauses) ≠ 0 ↔ ∃ a, ExactOne clauses a := by
    rw [Nat.card_ne_zero]
    constructor
    · rintro ⟨⟨a,ha⟩,_⟩
      exact ⟨a,ha⟩
    · rintro ⟨a,ha⟩
      exact ⟨⟨⟨a,ha⟩⟩,inferInstance⟩
  rw [← hz,← hsat,h,Nat.mul_ne_zero_iff]
  simp

end PositiveEuler
#print axioms PositiveEuler.sat_graph_degree
#print axioms PositiveEuler.sat_graph_exact_count
#print axioms PositiveEuler.sat_graph_iff
