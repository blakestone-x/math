
import Mathlib.Data.Fintype.Pi
import Mathlib.SetTheory.Cardinal.Finite
import Mathlib.Data.List.Nodup
import Mathlib.Data.Fintype.Prod
import Mathlib.Data.Fintype.Sum
import Mathlib.Data.Fintype.Card
import Mathlib.Data.List.Count
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.NormNum

import Gadget
noncomputable section

namespace PositiveEuler
variable {V : Type*} (D : Digraph V)
abbrev Low := {v : V // (D.out v).length = 1}
abbrev AttachedV := V ⊕ (Low D × Fin 11)

def gadgetEmbed (l : Low D) (i : Fin 12) : AttachedV D :=
  if h : i.val < 11 then .inr (l,⟨i.val,h⟩) else .inl l.val

theorem gadgetEmbed_root (l : Low D) : gadgetEmbed D l 11 = .inl l.val := by
  simp [gadgetEmbed]

theorem gadgetEmbed_private (l : Low D) (i : Fin 11) :
    gadgetEmbed D l i.castSucc = .inr (l,i) := by
  simp [gadgetEmbed,i.isLt]

theorem gadgetEmbed_injective (l : Low D) : Function.Injective (gadgetEmbed D l) := by
  intro i j h
  unfold gadgetEmbed at h
  split at h <;> split at h
  · simp at h
    exact Fin.ext h
  · contradiction
  · contradiction
  · rename_i hi hj
    apply Fin.ext
    omega

def attachedOut : AttachedV D → List (AttachedV D)
  | .inl v => (D.out v).map Sum.inl ++
      (if h : (D.out v).length=1 then (gadget.out 11).map (gadgetEmbed D ⟨v,h⟩) else [])
  | .inr (l,i) => (gadget.out i.castSucc).map (gadgetEmbed D l)

def attachedIn : AttachedV D → List (AttachedV D)
  | .inl v => (D.inn v).map Sum.inl ++
      (if h : (D.out v).length=1 then (gadget.inn 11).map (gadgetEmbed D ⟨v,h⟩) else [])
  | .inr (l,i) => (gadget.inn i.castSucc).map (gadgetEmbed D l)

theorem crossing_map {U W : Type*} (f : U → W) (z : W → Bool) (u : U) (L : List U) :
    crossing z (f u) (L.map f) = crossing (z ∘ f) u L := by
  induction L with
  | nil => rfl
  | cons a L ih => simp [crossing_cons,ih,Function.comp_apply]

def attachedFeasible (z : AttachedV D → Bool) : Prop :=
  ∀ v, localOK (attachedOut D) (attachedIn D) z v

def restrictColor (z : AttachedV D → Bool) : V → Bool := fun v => z (.inl v)

def extendColor (z : V → Bool) : AttachedV D → Bool
  | .inl v => z v
  | .inr (l,i) => gadgetColor (z l.val) i.castSucc

theorem restrict_extend (z : V → Bool) : restrictColor D (extendColor D z) = z := rfl

theorem extend_private (z : V → Bool) (l : Low D) :
    extendColor D z ∘ gadgetEmbed D l = gadgetColor (z l.val) := by
  funext i
  by_cases hi : i.val < 11
  · simp [gadgetEmbed,hi,extendColor,Function.comp_apply]
  · have h : i = 11 := Fin.ext (by omega)
    subst i
    simp [gadgetEmbed_root,extendColor,gadgetColor_root]

theorem private_local (z : AttachedV D → Bool) (l : Low D) (i : Fin 11) :
    localOK (attachedOut D) (attachedIn D) z (.inr (l,i)) ↔
      localOK gadget.out gadget.inn (z ∘ gadgetEmbed D l) i.castSucc := by
  unfold localOK
  change crossing z (.inr (l,i)) ((gadget.out i.castSucc).map (gadgetEmbed D l)) =
    crossing z (.inr (l,i)) ((gadget.inn i.castSucc).map (gadgetEmbed D l)) ∧
    0 < crossing z (.inr (l,i)) ((gadget.out i.castSucc).map (gadgetEmbed D l)) ↔ _
  simp only [← gadgetEmbed_private D l i, crossing_map]

theorem private_forced (z : AttachedV D → Bool) (h : attachedFeasible D z) (l : Low D) :
    z ∘ gadgetEmbed D l = gadgetColor (z (.inl l.val)) := by
  have hh : ∀ v ≠ (11:Fin 12), localOK gadget.out gadget.inn (z ∘ gadgetEmbed D l) v := by
    intro v hv
    have hlt : v.val < 11 := by
      have hle := v.isLt
      by_contra! hn
      exact hv (Fin.ext (by omega))
    let i : Fin 11 := ⟨v.val,hlt⟩
    exact (private_local D z l i).mp (h (.inr (l,i)))
  have huniq := gadget_nonroot_unique (z ∘ gadgetEmbed D l) hh
  simpa [Function.comp_apply,gadgetEmbed_root] using huniq

theorem root_local_equiv (z : AttachedV D → Bool) (v : V)
    (h : ∀ l : Low D, z ∘ gadgetEmbed D l = gadgetColor (z (.inl l.val))) :
    localOK (attachedOut D) (attachedIn D) z (.inl v) ↔
      localOK D.out D.inn (restrictColor D z) v := by
  unfold localOK
  by_cases hv : (D.out v).length = 1
  · simp only [attachedOut,attachedIn,dif_pos hv,crossing_append]
    have hh := gadgetColor_root_no_crossing (z (.inl v))
    have heo : crossing z (.inl v) ((gadget.out 11).map (gadgetEmbed D ⟨v,hv⟩)) = 0 := by
      rw [← gadgetEmbed_root D ⟨v,hv⟩,crossing_map,h ⟨v,hv⟩]
      exact hh.1
    have hei : crossing z (.inl v) ((gadget.inn 11).map (gadgetEmbed D ⟨v,hv⟩)) = 0 := by
      rw [← gadgetEmbed_root D ⟨v,hv⟩,crossing_map,h ⟨v,hv⟩]
      exact hh.2
    rw [heo,hei,Nat.add_zero,Nat.add_zero,crossing_map,crossing_map]
    rfl
  · simp only [attachedOut,attachedIn,dif_neg hv,List.append_nil,crossing_map]
    rfl

theorem attachedFeasible_restrict (z : AttachedV D → Bool) (h : attachedFeasible D z) :
    feasible D (restrictColor D z) :=
  fun v => (root_local_equiv D z v (private_forced D z h)).mp (h (.inl v))

theorem feasible_extend (z : V → Bool) (h : feasible D z) :
    attachedFeasible D (extendColor D z) := by
  intro v
  rcases v with v|⟨l,i⟩
  · apply (root_local_equiv _ _ _ (extend_private D z)).mpr
    exact h v
  · apply (private_local D (extendColor D z) l i).mpr
    rw [extend_private]
    apply gadgetColor_nonroot
    intro hh
    have hv := congrArg Fin.val hh
    change i.val = 11 at hv
    have hi := i.isLt
    omega

theorem feasible_restrict_extend (z : AttachedV D → Bool) (h : attachedFeasible D z) :
    extendColor D (restrictColor D z) = z := by
  funext v
  rcases v with v|⟨l,i⟩
  · rfl
  · have hh := congrFun (private_forced D z h l) i.castSucc
    rw [Function.comp_apply,gadgetEmbed_private] at hh
    exact hh.symm

def attachedFeasibleEquiv :
    {z : AttachedV D → Bool // attachedFeasible D z} ≃ {z : V → Bool // feasible D z} where
  toFun z := ⟨restrictColor D z.val,attachedFeasible_restrict D z.val z.property⟩
  invFun z := ⟨extendColor D z.val,feasible_extend D z.val z.property⟩
  left_inv z := Subtype.ext (feasible_restrict_extend D z.val z.property)
  right_inv _ := rfl

theorem attached_pinned_count (root : V) :
    Nat.card {z : AttachedV D → Bool // attachedFeasible D z ∧ z (.inl root)=false} =
      Nat.card {z : V → Bool // feasible D z ∧ z root=false} := by
  apply Nat.card_congr
  refine {
    toFun := fun z => ⟨restrictColor D z.val,attachedFeasible_restrict D z.val z.property.1,z.property.2⟩
    invFun := fun z => ⟨extendColor D z.val,feasible_extend D z.val z.property.1,z.property.2⟩
    left_inv := fun z => Subtype.ext (feasible_restrict_extend D z.val z.property.1)
    right_inv := fun _ => rfl }

end PositiveEuler
#print axioms PositiveEuler.gadgetEmbed_root
#print axioms PositiveEuler.gadgetEmbed_private
#print axioms PositiveEuler.gadgetEmbed_injective
#print axioms PositiveEuler.crossing_map
#print axioms PositiveEuler.restrict_extend
#print axioms PositiveEuler.extend_private
#print axioms PositiveEuler.private_local
#print axioms PositiveEuler.private_forced
#print axioms PositiveEuler.root_local_equiv
#print axioms PositiveEuler.attachedFeasible_restrict
#print axioms PositiveEuler.feasible_extend
#print axioms PositiveEuler.feasible_restrict_extend
#print axioms PositiveEuler.attachedFeasibleEquiv
#print axioms PositiveEuler.attached_pinned_count

namespace PositiveEuler
variable {V : Type*} (D : Digraph V)

theorem gadgetEmbed_eq_old (l : Low D) (i : Fin 12) (v : V) :
    gadgetEmbed D l i = .inl v ↔ i=11 ∧ l.val=v := by
  unfold gadgetEmbed
  split
  next h =>
    simp
    intro hi _
    have hh := congrArg Fin.val hi
    omega
  next h =>
    have hi : i=11 := Fin.ext (by omega)
    simp [hi]

theorem gadgetEmbed_eq_private (l l' : Low D) (i : Fin 12) (j : Fin 11) :
    gadgetEmbed D l i = .inr (l',j) ↔ l=l' ∧ i=j.castSucc := by
  unfold gadgetEmbed
  split
  next h =>
    simp only [Sum.inr.injEq,Prod.mk.injEq]
    constructor
    · rintro ⟨hl,hj⟩
      exact ⟨hl,Fin.ext (congrArg (fun i : Fin 11 => i.val) hj)⟩
    · rintro ⟨hl,hj⟩
      exact ⟨hl,Fin.ext (congrArg (fun i : Fin 12 => i.val) hj)⟩
  next h =>
    simp
    intro _ hi
    have hh := congrArg Fin.val hi
    change i.val = j.val at hh
    have hj := j.isLt
    omega

theorem private_mem_map (l l' : Low D) (j : Fin 11) (L : List (Fin 12)) :
    Sum.inr (l',j) ∈ L.map (gadgetEmbed D l) ↔ l=l' ∧ j.castSucc ∈ L := by
  rw [List.mem_map]
  constructor
  · rintro ⟨i,hi,hh⟩
    obtain ⟨hl,he⟩ := (gadgetEmbed_eq_private D l l' i j).mp hh
    exact ⟨hl,he ▸ hi⟩
  · rintro ⟨hl,hj⟩
    exact ⟨j.castSucc,hj,(gadgetEmbed_eq_private D l l' _ _).mpr ⟨hl,rfl⟩⟩

theorem old_mem_map (l : Low D) (v : V) (L : List (Fin 12)) :
    Sum.inl v ∈ L.map (gadgetEmbed D l) ↔ l.val=v ∧ (11:Fin 12) ∈ L := by
  rw [List.mem_map]
  constructor
  · rintro ⟨i,hi,hh⟩
    obtain ⟨he,hl⟩ := (gadgetEmbed_eq_old D l i v).mp hh
    exact ⟨hl,he ▸ hi⟩
  · rintro ⟨hl,hj⟩
    exact ⟨11,hj,(gadgetEmbed_eq_old D l _ _).mpr ⟨rfl,hl⟩⟩

theorem old_old_out (u v : V) : Sum.inl v ∈ attachedOut D (.inl u) ↔ v ∈ D.out u := by
  unfold attachedOut
  rw [List.mem_append]
  split
  next h =>
    rw [old_mem_map]
    have hh : (11:Fin 12) ∉ gadget.out 11 := gadget.noLoop 11
    simp [hh]
  next => simp

theorem old_old_in (u v : V) : Sum.inl v ∈ attachedIn D (.inl u) ↔ v ∈ D.inn u := by
  unfold attachedIn
  rw [List.mem_append]
  split
  next h =>
    rw [old_mem_map]
    have hh : (11:Fin 12) ∉ gadget.inn 11 := by
      exact fun hh => gadget.noLoop 11 ((gadget.agree 11 11).mpr hh)
    simp [hh]
  next => simp

theorem old_private_out (u : V) (l : Low D) (j : Fin 11) :
    Sum.inr (l,j) ∈ attachedOut D (.inl u) ↔ l.val=u ∧ j.castSucc ∈ gadget.out 11 := by
  unfold attachedOut
  rw [List.mem_append]
  split
  next h =>
    rw [private_mem_map]
    simp [List.mem_map]
    intro _
    constructor
    · intro he
      exact (congrArg Subtype.val he).symm
    · intro he
      exact Subtype.ext he.symm
  next h =>
    simp
    intro he _
    apply h
    rw [← he]
    exact l.property

theorem old_private_in (u : V) (l : Low D) (j : Fin 11) :
    Sum.inr (l,j) ∈ attachedIn D (.inl u) ↔ l.val=u ∧ j.castSucc ∈ gadget.inn 11 := by
  unfold attachedIn
  rw [List.mem_append]
  split
  next h =>
    rw [private_mem_map]
    simp [List.mem_map]
    intro _
    constructor
    · intro he
      exact (congrArg Subtype.val he).symm
    · intro he
      exact Subtype.ext he.symm
  next h =>
    simp
    intro he _
    apply h
    rw [← he]
    exact l.property

theorem attached_agree (u v : AttachedV D) :
    v ∈ attachedOut D u ↔ u ∈ attachedIn D v := by
  rcases u with u|⟨l,i⟩ <;> rcases v with v|⟨l',j⟩
  · rw [old_old_out,old_old_in,D.agree]
  · rw [old_private_out,attachedIn,old_mem_map,gadget.agree]
  · rw [attachedOut,old_mem_map,old_private_in,gadget.agree]
  · rw [attachedOut,attachedIn,private_mem_map,private_mem_map,gadget.agree]
    exact and_congr_left (fun _ => eq_comm)

theorem attached_noLoop (v : AttachedV D) : v ∉ attachedOut D v := by
  rcases v with v|⟨l,i⟩
  · rw [old_old_out]; exact D.noLoop v
  · rw [attachedOut,private_mem_map]
    exact fun h => gadget.noLoop _ h.2

theorem attached_noOpposite (u v : AttachedV D) :
    v ∈ attachedOut D u → u ∉ attachedOut D v := by
  rcases u with u|⟨l,i⟩ <;> rcases v with v|⟨l',j⟩
  · rw [old_old_out,old_old_out]
    exact D.noOpposite u v
  · rw [old_private_out,attachedOut,old_mem_map]
    exact fun h hh => gadget.noOpposite _ _ h.2 hh.2
  · rw [old_private_out,attachedOut,old_mem_map]
    exact fun h hh => gadget.noOpposite _ _ h.2 hh.2
  · rw [attachedOut,attachedOut,private_mem_map,private_mem_map]
    exact fun h hh => gadget.noOpposite _ _ h.2 hh.2

end PositiveEuler
#print axioms PositiveEuler.gadgetEmbed_eq_old
#print axioms PositiveEuler.gadgetEmbed_eq_private
#print axioms PositiveEuler.private_mem_map
#print axioms PositiveEuler.old_mem_map
#print axioms PositiveEuler.old_old_out
#print axioms PositiveEuler.old_old_in
#print axioms PositiveEuler.old_private_out
#print axioms PositiveEuler.old_private_in
#print axioms PositiveEuler.attached_agree
#print axioms PositiveEuler.attached_noLoop
#print axioms PositiveEuler.attached_noOpposite

namespace PositiveEuler
variable {V : Type*} (D : Digraph V)

theorem gadget_root_out_map (l : Low D) :
    (gadget.out (11:Fin 12)).map (gadgetEmbed D l) = [Sum.inr (l,(4:Fin 11))] := rfl
theorem gadget_root_in_map (l : Low D) :
    (gadget.inn (11:Fin 12)).map (gadgetEmbed D l) = [Sum.inr (l,(3:Fin 11))] := rfl

theorem attached_out_nodup (v : AttachedV D) : (attachedOut D v).Nodup := by
  rcases v with v|⟨l,i⟩
  · simp only [attachedOut]
    split
    next h =>
      rw [gadget_root_out_map]
      apply List.Nodup.append ((List.nodup_map_iff Sum.inl_injective).mpr (D.outNodup v))
      · simp
      · simp [List.mem_map]
    next => simpa using (List.nodup_map_iff Sum.inl_injective).mpr (D.outNodup v)
  · exact (List.nodup_map_iff (gadgetEmbed_injective D l)).mpr (gadget.outNodup i.castSucc)

theorem attached_in_nodup (v : AttachedV D) : (attachedIn D v).Nodup := by
  rcases v with v|⟨l,i⟩
  · simp only [attachedIn]
    split
    next h =>
      rw [gadget_root_in_map]
      apply List.Nodup.append ((List.nodup_map_iff Sum.inl_injective).mpr (D.inNodup v))
      · simp
      · simp [List.mem_map]
    next => simpa using (List.nodup_map_iff Sum.inl_injective).mpr (D.inNodup v)
  · exact (List.nodup_map_iff (gadgetEmbed_injective D l)).mpr (gadget.inNodup i.castSucc)

def attachedGraph : Digraph (AttachedV D) where
  out := attachedOut D
  inn := attachedIn D
  agree := attached_agree D
  outNodup := attached_out_nodup D
  inNodup := attached_in_nodup D
  noLoop := attached_noLoop D
  noOpposite := attached_noOpposite D

theorem attached_two_regular
    (h : ∀ v, (D.out v).length = (D.inn v).length ∧
       1 ≤ (D.out v).length ∧ (D.out v).length ≤ 2) (v : AttachedV D) :
    ((attachedGraph D).out v).length=2 ∧ ((attachedGraph D).inn v).length=2 := by
  rcases v with v|⟨l,i⟩
  · have hh := h v
    change (attachedOut D (.inl v)).length = 2 ∧ (attachedIn D (.inl v)).length = 2
    by_cases hv : (D.out v).length=1
    · simp only [attachedOut,attachedIn,dif_pos hv,List.length_append,List.length_map]
      rw [← hh.1,hv]
      decide
    · simp [attachedOut,attachedIn,hv]
      omega
  · change (attachedOut D (.inr (l,i))).length = 2 ∧ (attachedIn D (.inr (l,i))).length = 2
    simp only [attachedOut,attachedIn,List.length_map]
    have hg := gadget_degrees i.castSucc
    have hi : i.castSucc ≠ (11:Fin 12) := by
      intro h
      have hh := congrArg Fin.val h
      change i.val = 11 at hh
      have hk := i.isLt
      omega
    simpa [hi] using hg

theorem attached_graph_pinned_count (root : V) :
    Nat.card {z : AttachedV D → Bool // feasible (attachedGraph D) z ∧ z (.inl root)=false} =
      Nat.card {z : V → Bool // feasible D z ∧ z root=false} := attached_pinned_count D root

end PositiveEuler
#print axioms PositiveEuler.gadget_root_out_map
#print axioms PositiveEuler.gadget_root_in_map
#print axioms PositiveEuler.attached_out_nodup
#print axioms PositiveEuler.attached_in_nodup
#print axioms PositiveEuler.attached_two_regular
#print axioms PositiveEuler.attached_graph_pinned_count

namespace PositiveEuler
variable {V : Type*} (D : Digraph V)

def negColor (z : V → Bool) : V → Bool := fun v => !z v

theorem negColor_involutive : Function.Involutive (@negColor V) := by
  intro z; funext v; simp [negColor]

theorem crossing_negColor (z : V → Bool) (v : V) (L : List V) :
    crossing (negColor z) v L = crossing z v L := by
  induction L with
  | nil => rfl
  | cons u L ih =>
    rw [crossing_cons,crossing_cons,ih]
    cases hu : z u <;> cases hv : z v <;> simp [negColor,hu,hv]

theorem feasible_negColor (z : V → Bool) (h : feasible D z) :
    feasible D (negColor z) := by
  intro v
  unfold localOK
  simp only [crossing_negColor]
  exact h v

abbrev Color := {z : V → Bool // feasible D z}

def negFeasible (z : Color D) : Color D := ⟨negColor z.val,feasible_negColor D z.val z.property⟩

theorem negFeasible_involutive : Function.Involutive (negFeasible D) :=
  fun z => Subtype.ext (negColor_involutive z.val)

def unorderedPartitionSetoid : Setoid (Color D) where
  r z w := z=w ∨ negFeasible D z = w
  iseqv := {
    refl := fun _ => Or.inl rfl
    symm := by
      intro z w h
      rcases h with h|h
      · exact Or.inl h.symm
      · exact Or.inr (h ▸ negFeasible_involutive D z)
    trans := by
      intro z w u h₁ h₂
      rcases h₁ with h|h
      · exact h ▸ h₂
      rcases h₂ with h'|h'
      · exact Or.inr (h.trans h')
      · exact Or.inl ((negFeasible_involutive D z).symm.trans ((congrArg (negFeasible D) h).trans h')) }

abbrev PinnedColor (root : V) := {z : V → Bool // feasible D z ∧ z root=false}

def normalizeColor (root : V) (z : Color D) : PinnedColor D root :=
  if h : z.val root then ⟨negColor z.val,feasible_negColor D z.val z.property,by simp [negColor,h]⟩
  else ⟨z.val,z.property,by cases he : z.val root <;> simp_all⟩

theorem normalize_neg (root : V) (z : Color D) :
    normalizeColor D root (negFeasible D z) = normalizeColor D root z := by
  apply Subtype.ext
  by_cases h : z.val root = true
  · have hn : negColor z.val root ≠ true := by simp [negColor,h]
    simp [normalizeColor,h,hn,negFeasible]
  · have hh : z.val root = false := by cases hr : z.val root <;> simp_all
    have hn : negColor z.val root = true := by simp [negColor,hh]
    simp [normalizeColor,h,hn,negFeasible]
    exact negColor_involutive z.val

def unorderedPinnedEquiv (root : V) : Quotient (unorderedPartitionSetoid D) ≃ PinnedColor D root where
  toFun := Quotient.lift (normalizeColor D root) (by
    intro z w h
    rcases h with h|h
    · rw [h]
    · rw [←h,normalize_neg])
  invFun z := Quotient.mk _ ⟨z.val,z.property.1⟩
  left_inv q := by
    induction q using Quotient.inductionOn with
    | _ z =>
      change Quotient.mk (unorderedPartitionSetoid D) ⟨(normalizeColor D root z).val,_⟩ =
        Quotient.mk _ z
      apply Quotient.sound
      change _ = z ∨ negFeasible D _ = z
      cases h : z.val root
      · left; apply Subtype.ext; simp [normalizeColor,h]
      · right; apply Subtype.ext; simp [normalizeColor,h,negFeasible]
        exact negColor_involutive z.val
  right_inv z := by
    apply Subtype.ext
    simp [normalizeColor,z.property.2]

theorem unordered_count (root : V) :
    Nat.card (Quotient (unorderedPartitionSetoid D)) = Nat.card (PinnedColor D root) :=
  Nat.card_congr (unorderedPinnedEquiv D root)

end PositiveEuler
#print axioms PositiveEuler.negColor_involutive
#print axioms PositiveEuler.crossing_negColor
#print axioms PositiveEuler.feasible_negColor
#print axioms PositiveEuler.negFeasible_involutive
#print axioms PositiveEuler.unorderedPinnedEquiv
#print axioms PositiveEuler.unordered_count
