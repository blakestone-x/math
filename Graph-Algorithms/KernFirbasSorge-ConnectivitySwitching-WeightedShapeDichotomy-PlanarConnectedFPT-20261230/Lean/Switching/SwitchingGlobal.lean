import SwitchingLocal
namespace Switching
set_option maxHeartbeats 0
set_option maxRecDepth 10000
universe u
structure Net (V J : Type u) where
  loc : J→V
  rev : J→J
  rev_inv : Function.Involutive rev
  rev_sep : ∀ i, loc (rev i)≠loc i
  Class : V→Type u
  cls : ∀ v, {i // loc i=v} → Class v
  n : V→Nat
namespace Net
open Vtx
variable {V J : Type u} (D : Net V J)
abbrev Inc (v : V) := {i:J // D.loc i=v}
abbrev LocalV (v : V) := Vtx (D.Inc v) (D.Class v) (D.n v)
abbrev GlobalV := Σ v:V,D.LocalV v
def extPort (i : J) : D.GlobalV := ⟨D.loc i,P ⟨i,rfl⟩⟩
def portId : D.GlobalV → Option J
| ⟨_,P i⟩ => some i.val
| _ => none
theorem portId_ext (i : J) : D.portId (D.extPort i)=some i := rfl
theorem extPort_inj : Function.Injective D.extPort := by
  intro i j h
  exact Option.some.inj (congrArg D.portId h)
theorem eq_extPort {v : V} {p : D.LocalV v} {i : J} (h : (⟨v,p⟩ : D.GlobalV)=D.extPort i) :
    ∃ j : D.Inc v,j.val=i ∧ p=P j := by
  have hv := congrArg Sigma.fst h
  change v=D.loc i at hv
  subst v
  have hp : p=P ⟨i,rfl⟩ := eq_of_heq (Sigma.mk.inj_iff.mp h).2
  exact ⟨⟨i,rfl⟩,rfl,hp⟩
theorem extPort_local (v : V) (i : D.Inc v) : D.extPort i.val=⟨v,P i⟩ := by
  obtain ⟨i,rfl⟩ := i
  rfl
def InternalAdj (x y : D.GlobalV) : Prop :=
  ∃ (v : V) (p q : D.LocalV v), x=⟨v,p⟩ ∧ y=⟨v,q⟩ ∧ Adj (D.cls v) p q
def ExternalAdj (x y : D.GlobalV) : Prop :=
  ∃ i : J, x=D.extPort i ∧ y=D.extPort (D.rev i)
def GlobalAdj (x y : D.GlobalV) : Prop := D.InternalAdj x y ∨ D.ExternalAdj x y
def Selected (F : Finset J) (v : V) (p : D.LocalV v) : Prop :=
  ∃ i : D.Inc v, i.val∈F ∧ p=P i
def Symmetric (F : Finset J) : Prop := ∀ i∈F,D.rev i∈F
structure GlobalMatching (F : Finset J) where
  mate : D.GlobalV→D.GlobalV
  invol : Function.Involutive mate
  valid : ∀ x,D.GlobalAdj x (mate x)
  external_iff : ∀ i,mate (D.extPort i)=D.extPort (D.rev i) ↔ i∈F
namespace GlobalMatching
variable {D} {F : Finset J} (M : D.GlobalMatching F)
include M in
theorem selected_symmetric : D.Symmetric F := by
  intro i hi
  have h := M.invol (D.extPort i)
  rw [(M.external_iff i).2 hi] at h
  apply (M.external_iff (D.rev i)).1
  rw [D.rev_inv]
  exact h
theorem selected_mate {v : V} {p : D.LocalV v} (h : D.Selected F v p) :
    ∃ i : D.Inc v, i.val∈F ∧ p=P i ∧ M.mate ⟨v,p⟩=D.extPort (D.rev i.val) := by
  obtain ⟨i,hi,rfl⟩ := h
  exact ⟨i,hi,rfl,by rw [←D.extPort_local]; exact (M.external_iff _).2 hi⟩
theorem nonselected_internal {v : V} {p : D.LocalV v} (h : ¬D.Selected F v p) :
    ∃ q : D.LocalV v, M.mate ⟨v,p⟩=⟨v,q⟩ ∧ Adj (D.cls v) p q := by
  rcases M.valid ⟨v,p⟩ with ⟨r,a,b,he,hf,ha⟩|⟨i,he,hf⟩
  · have hv := congrArg Sigma.fst he
    change v=r at hv
    subst r
    have he' : p=a := eq_of_heq (Sigma.mk.inj_iff.mp he).2
    subst a
    exact ⟨b,hf,ha⟩
  · obtain ⟨j,hj,hp⟩ := D.eq_extPort he
    have hmem : i∈F := (M.external_iff i).1 (by rw [←he]; exact hf)
    exact False.elim (h ⟨j,hj ▸ hmem,hp⟩)
theorem nonselected_closed {v : V} {p q : D.LocalV v}
    (h : ¬D.Selected F v p) (he : M.mate ⟨v,p⟩=⟨v,q⟩) :
    ¬D.Selected F v q := by
  intro hq
  obtain ⟨i,hi,hqi,hm⟩ := M.selected_mate hq
  have hh := M.invol ⟨v,p⟩
  rw [he,hm] at hh
  obtain ⟨j,hj,hp⟩ := D.eq_extPort hh.symm
  exact h ⟨j,hj ▸ M.selected_symmetric i.val hi,hp⟩
open Classical in
noncomputable def patch (v : V) (p : D.LocalV v) : D.LocalV v :=
  if h : D.Selected F v p then p else Classical.choose (M.nonselected_internal h)
theorem patch_selected {v : V} {p : D.LocalV v} (h : D.Selected F v p) :
    M.patch v p=p := by
  classical
  simp [patch,h]
theorem patch_internal {v : V} {p : D.LocalV v} (h : ¬D.Selected F v p) :
    M.mate ⟨v,p⟩=⟨v,M.patch v p⟩ ∧ Adj (D.cls v) p (M.patch v p) := by
  classical
  unfold patch
  rw [dif_neg h]
  exact Classical.choose_spec (M.nonselected_internal h)
theorem patch_invol (v : V) : Function.Involutive (M.patch v) := by
  intro p
  classical
  by_cases h : D.Selected F v p
  · rw [M.patch_selected h,M.patch_selected h]
  · have he := (M.patch_internal h).1
    have hq := M.nonselected_closed h he
    have hf := (M.patch_internal hq).1
    have hh := M.invol ⟨v,p⟩
    rw [he,hf] at hh
    exact eq_of_heq (Sigma.mk.inj_iff.mp hh).2
variable [Fintype J] [DecidableEq V]
noncomputable def localX (v : V) : Finset (D.Inc v) := by
  classical
  exact Finset.univ.filter (fun i => i.val∈F)
theorem mem_localX (v : V) (i : D.Inc v) : i∈localX (D:=D) (F:=F) v ↔ i.val∈F := by
  classical
  simp [localX]
omit [Fintype J] [DecidableEq V] in
theorem selected_P (v : V) (i : D.Inc v) : D.Selected F v (P i) ↔ i.val∈F := by
  constructor
  · rintro ⟨j,hj,h⟩
    exact (Vtx.P.inj h) ▸ hj
  · intro hi
    exact ⟨i,hi,rfl⟩
noncomputable def localMatching (v : V) : LocalMatching (D.cls v) (localX (D:=D) (F:=F) v) (D.n v) where
  mate := M.patch v
  invol := M.patch_invol v
  fixed := by
    intro i
    rw [mem_localX]
    constructor
    · intro he
      classical
      by_contra h
      have hn : ¬D.Selected F v (P i) := fun hsel=>h ((selected_P v i).1 hsel)
      have hh := (M.patch_internal hn).2
      rw [he] at hh
      exact hh
    · intro hi
      exact M.patch_selected ((selected_P v i).2 hi)
  valid := by
    intro p
    classical
    by_cases h : D.Selected F v p
    · obtain ⟨i,hi,hp⟩ := h
      exact Or.inr ⟨i,(mem_localX v i).2 hi,hp,M.patch_selected ⟨i,hi,hp⟩⟩
    · exact Or.inl (M.patch_internal h).2
end GlobalMatching
section Assembly
variable {D : Net V J} {F : Finset J} [Fintype J] [DecidableEq V]
variable (M : ∀ v, LocalMatching (D.cls v) (GlobalMatching.localX (D:=D) (F:=F) v) (D.n v))
open Classical in
noncomputable def assembled : D.GlobalV→D.GlobalV
| ⟨v,p⟩ => if h : D.Selected F v p then D.extPort (D.rev (Classical.choose h).val)
            else ⟨v,(M v).mate p⟩
theorem assembled_P (v : V) (i : D.Inc v) (hi : i.val∈F) :
    assembled M ⟨v,P i⟩=D.extPort (D.rev i.val) := by
  classical
  have he : D.Selected F v (P i) := (GlobalMatching.selected_P v i).2 hi
  simp only [assembled,dif_pos he]
  have hchoose := (Classical.choose_spec he).2
  have h : Classical.choose he=i := (Vtx.P.inj hchoose).symm
  rw [h]
theorem assembled_port (i : J) (hi : i∈F) :
    assembled M (D.extPort i)=D.extPort (D.rev i) :=
  assembled_P M (D.loc i) ⟨i,rfl⟩ hi
theorem assembled_internal (v : V) (p : D.LocalV v) (h : ¬D.Selected F v p) :
    assembled M ⟨v,p⟩=⟨v,(M v).mate p⟩ := by
  classical
  simp [assembled,h]
theorem local_nonselected_closed (v : V) (p : D.LocalV v) (h : ¬D.Selected F v p) :
    ¬D.Selected F v ((M v).mate p) := by
  rintro ⟨i,hi,hp⟩
  have hh := (M v).invol p
  rw [hp,((M v).fixed i).2 ((GlobalMatching.mem_localX v i).2 hi)] at hh
  exact h ⟨i,hi,hh.symm⟩
theorem assembled_invol (hs : D.Symmetric F) : Function.Involutive (assembled M) := by
  rintro ⟨v,p⟩
  classical
  by_cases h : D.Selected F v p
  · obtain ⟨i,hi,rfl⟩ := h
    rw [assembled_P M v i hi,assembled_port M _ (hs _ hi),D.rev_inv,D.extPort_local]
  · rw [assembled_internal M v p h,assembled_internal M v _ (local_nonselected_closed M v p h),(M v).invol]
theorem assembled_valid (x : D.GlobalV) : D.GlobalAdj x (assembled M x) := by
  obtain ⟨v,p⟩ := x
  classical
  by_cases h : D.Selected F v p
  · obtain ⟨i,hi,rfl⟩ := h
    right
    exact ⟨i.val,(D.extPort_local v i).symm,assembled_P M v i hi⟩
  · left
    have he := assembled_internal M v p h
    rcases (M v).valid p with hv|⟨i,hi,hp,hm⟩
    · exact ⟨v,p,(M v).mate p,rfl,he,hv⟩
    · exact False.elim (h ⟨i,(GlobalMatching.mem_localX v i).1 hi,hp⟩)
theorem assembled_external_iff (i : J) :
    assembled M (D.extPort i)=D.extPort (D.rev i) ↔ i∈F := by
  constructor
  · intro h
    classical
    by_contra hi
    let p : D.LocalV (D.loc i) := P ⟨i,rfl⟩
    have hn : ¬D.Selected F (D.loc i) p := fun he=>hi ((GlobalMatching.selected_P (D.loc i) ⟨i,rfl⟩).1 he)
    change assembled M ⟨D.loc i,p⟩=D.extPort (D.rev i) at h
    rw [assembled_internal M _ _ hn] at h
    have hh := congrArg Sigma.fst h
    exact D.rev_sep i hh.symm
  · exact assembled_port M i
noncomputable def assembledMatching (hs : D.Symmetric F) : D.GlobalMatching F :=
  ⟨assembled M,assembled_invol M hs,assembled_valid M,assembled_external_iff M⟩
end Assembly
section Exact
variable {D : Net V J} {F : Finset J} [Fintype J] [DecidableEq V]
theorem global_iff :
    Nonempty (D.GlobalMatching F) ↔
      D.Symmetric F ∧ ∀ v,Nonempty (LocalMatching (D.cls v)
        (GlobalMatching.localX (D:=D) (F:=F) v) (D.n v)) := by
  constructor
  · rintro ⟨M⟩
    exact ⟨M.selected_symmetric,fun v=>⟨M.localMatching v⟩⟩
  · rintro ⟨hs,h⟩
    exact ⟨assembledMatching (fun v=>Classical.choice (h v)) hs⟩
theorem terminal_local (v : V) (hv : D.n v=1) :
    Nonempty (LocalMatching (D.cls v) (GlobalMatching.localX (D:=D) (F:=F) v) (D.n v)) ↔
      (GlobalMatching.localX (D:=D) (F:=F) v).card=1 := by
  rw [hv]
  exact terminal_iff _ _
theorem nonterminal_local (v : V) (hv : D.n v=2) :
    Nonempty (LocalMatching (D.cls v) (GlobalMatching.localX (D:=D) (F:=F) v) (D.n v)) ↔
    (GlobalMatching.localX (D:=D) (F:=F) v).card=0 ∨
      ((GlobalMatching.localX (D:=D) (F:=F) v).card=2 ∧
       Set.InjOn (D.cls v) (↑(GlobalMatching.localX (D:=D) (F:=F) v) : Set (D.Inc v))) := by
  rw [hv]
  exact nonterminal_iff _ _
theorem global_pattern_iff (a b : V) (hn : ∀ v,D.n v=if v=a∨v=b then 1 else 2) :
    Nonempty (D.GlobalMatching F) ↔ D.Symmetric F ∧ ∀ v,
      if v=a∨v=b then (GlobalMatching.localX (D:=D) (F:=F) v).card=1
      else (GlobalMatching.localX (D:=D) (F:=F) v).card=0 ∨
        ((GlobalMatching.localX (D:=D) (F:=F) v).card=2 ∧
         Set.InjOn (D.cls v) (↑(GlobalMatching.localX (D:=D) (F:=F) v) : Set (D.Inc v))) := by
  rw [global_iff]
  apply and_congr_right
  intro _
  apply forall_congr'
  intro v
  by_cases h:v=a∨v=b
  · rw [if_pos h]
    exact terminal_local v (by rw [hn,if_pos h])
  · rw [if_neg h]
    exact nonterminal_local v (by rw [hn,if_neg h])
end Exact
end Net
end Switching
#print axioms Switching.Net.portId_ext
#print axioms Switching.Net.extPort_inj
#print axioms Switching.Net.eq_extPort
#print axioms Switching.Net.extPort_local
#print axioms Switching.Net.GlobalMatching.selected_symmetric
#print axioms Switching.Net.GlobalMatching.selected_mate
#print axioms Switching.Net.GlobalMatching.nonselected_internal
#print axioms Switching.Net.GlobalMatching.nonselected_closed
#print axioms Switching.Net.GlobalMatching.patch_selected
#print axioms Switching.Net.GlobalMatching.patch_internal
#print axioms Switching.Net.GlobalMatching.patch_invol
#print axioms Switching.Net.GlobalMatching.mem_localX
#print axioms Switching.Net.GlobalMatching.selected_P
#print axioms Switching.Net.assembled_P
#print axioms Switching.Net.assembled_port
#print axioms Switching.Net.assembled_internal
#print axioms Switching.Net.local_nonselected_closed
#print axioms Switching.Net.assembled_invol
#print axioms Switching.Net.assembled_valid
#print axioms Switching.Net.assembled_external_iff
#print axioms Switching.Net.global_iff
#print axioms Switching.Net.terminal_local
#print axioms Switching.Net.nonterminal_local
#print axioms Switching.Net.global_pattern_iff
