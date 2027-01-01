import Mathlib.Data.Finset.Powerset
import Mathlib.Data.Fintype.Card
import Mathlib.Data.Fintype.Sigma
import Mathlib.Data.Fintype.Pi
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.Polynomial.Eval.Defs
import Mathlib.Algebra.Polynomial.Degree.Lemmas
import Mathlib.Algebra.MvPolynomial.Basic
import Mathlib.Tactic
open scoped BigOperators
namespace TransversalRanks
variable {V : Type*} [Fintype V] [DecidableEq V]
def Trans (H : Finset (Finset V)) (T : Finset V) : Prop :=
  ∀ e∈H, ∃ v∈T, v∈e
def Minimal (H : Finset (Finset V)) (T : Finset V) : Prop :=
  Trans H T ∧ ∀ S ⊂ T, ¬Trans H S
omit [Fintype V] [DecidableEq V] in
theorem trans_mono (H : Finset (Finset V)) {S T : Finset V} (hST : S⊆T) (hS : Trans H S) : Trans H T := by
  intro e he
  obtain ⟨v,hv,hve⟩ := hS e he
  exact ⟨v,hST hv,hve⟩
omit [Fintype V] in
theorem minimal_iff_erase (H : Finset (Finset V)) (T : Finset V) :
    Minimal H T ↔ Trans H T ∧ ∀ v∈T, ¬Trans H (T.erase v) := by
  constructor
  · intro h
    exact ⟨h.1,fun v hv=>h.2 _ (Finset.erase_ssubset hv)⟩
  · rintro ⟨ht,hmin⟩
    refine ⟨ht,?_⟩
    intro S hST hS
    obtain ⟨v,hvT,hvS⟩ := Finset.exists_of_ssubset hST
    exact hmin v hvT (trans_mono H (by intro x hx; exact Finset.mem_erase.mpr ⟨fun he=>hvS (he ▸ hx),hST.1 hx⟩) hS)
noncomputable def minFamily (H : Finset (Finset V)) : Finset (Finset V) := by
  classical
  exact Finset.univ.filter (Minimal H)
omit [DecidableEq V] in
@[simp] theorem mem_minFamily (H : Finset (Finset V)) (T : Finset V) : T∈minFamily H ↔ Minimal H T := by
  classical
  simp [minFamily]
variable (r : V→ℕ)
abbrev Twin := Σ v:V,Fin (r v)
def twinEdge (e : Finset V) : Finset (Twin r) := Finset.univ.filter (fun a=>a.1∈e)
def twinHyper (H : Finset (Finset V)) : Finset (Finset (Twin r)) := H.image (twinEdge r)
def project (S : Finset (Twin r)) : Finset V := S.image Sigma.fst
omit [Fintype V] in
@[simp] theorem mem_project (S : Finset (Twin r)) (v : V) :
    v∈project r S ↔ ∃ a∈S,a.1=v := by simp [project]
@[simp] theorem mem_twinEdge (e : Finset V) (a : Twin r) : a ∈ twinEdge r e ↔ a.1∈e := by simp [twinEdge]
theorem twin_trans_iff (H : Finset (Finset V)) (S : Finset (Twin r)) :
    Trans (twinHyper r H) S ↔ Trans H (project r S) := by
  constructor
  · intro h e he
    obtain ⟨a,ha,hae⟩ := h (twinEdge r e) (Finset.mem_image.mpr ⟨e,he,rfl⟩)
    exact ⟨a.1,(mem_project r S a.1).mpr ⟨a,ha,rfl⟩,(mem_twinEdge r e a).mp hae⟩
  · intro h e he
    obtain ⟨f,hf,rfl⟩ := Finset.mem_image.mp he
    obtain ⟨v,hv,hvf⟩ := h f hf
    obtain ⟨a,ha,rfl⟩ := (mem_project r S v).mp hv
    exact ⟨a,ha,(mem_twinEdge r f a).mpr hvf⟩
def OnePer (S : Finset (Twin r)) : Prop := Set.InjOn Sigma.fst (↑S : Set (Twin r))
omit [Fintype V] in
theorem project_erase_eq (S : Finset (Twin r)) (a b : Twin r) (_ha : a∈S) (hb : b∈S) (hab : a≠b) (hf : a.1=b.1) :
    project r (S.erase a)=project r S := by
  ext v
  constructor
  · intro hv; obtain ⟨c,hc,rfl⟩ := (mem_project r _ _).mp hv
    exact (mem_project r S c.1).mpr ⟨c,(Finset.mem_erase.mp hc).2,rfl⟩
  · intro hv; obtain ⟨c,hc,hcv⟩ := (mem_project r S v).mp hv
    by_cases hca : c=a
    · subst c
      exact (mem_project r _ v).mpr ⟨b,Finset.mem_erase.mpr ⟨hab.symm,hb⟩,hf.symm.trans hcv⟩
    · exact (mem_project r _ v).mpr ⟨c,Finset.mem_erase.mpr ⟨hca,hc⟩,hcv⟩
theorem minimal_onePer (H : Finset (Finset V)) (S : Finset (Twin r)) (hS : Minimal (twinHyper r H) S) :
    OnePer r S := by
  intro a ha b hb hf
  by_contra hn
  have hE := project_erase_eq r S a b ha hb hn hf
  have ht := (twin_trans_iff r H S).mp hS.1
  have hdel : Trans (twinHyper r H) (S.erase a) := (twin_trans_iff r H _).mpr (hE ▸ ht)
  exact ((minimal_iff_erase _ _).mp hS).2 a ha hdel
omit [Fintype V] in
theorem project_erase_onePer (S : Finset (Twin r)) (hS : OnePer r S) (a : Twin r) (ha : a∈S) :
    project r (S.erase a)=(project r S).erase a.1 := by
  ext v
  constructor
  · intro hv
    obtain ⟨b,hb,hbv⟩ := (mem_project r _ _).mp hv
    obtain ⟨hba,hbS⟩ := Finset.mem_erase.mp hb
    refine Finset.mem_erase.mpr ⟨?_,(mem_project r S v).mpr ⟨b,hbS,hbv⟩⟩
    intro h
    exact hba (hS hbS ha (hbv.trans h))
  · intro hv
    obtain ⟨hva,hvS⟩ := Finset.mem_erase.mp hv
    obtain ⟨b,hb,hbv⟩ := (mem_project r S v).mp hvS
    exact (mem_project r _ _).mpr ⟨b,Finset.mem_erase.mpr ⟨fun h=>hva (hbv.symm.trans (congrArg Sigma.fst h)),hb⟩,hbv⟩
theorem minimal_twin_iff (H : Finset (Finset V)) (S : Finset (Twin r)) :
    Minimal (twinHyper r H) S ↔ OnePer r S ∧ Minimal H (project r S) := by
  constructor
  · intro hS
    have ho:=minimal_onePer r H S hS
    refine ⟨ho,(minimal_iff_erase _ _).mpr ⟨(twin_trans_iff r H S).mp hS.1,?_⟩⟩
    intro v hv hdel
    obtain ⟨a,ha,hav⟩ := (mem_project r S v).mp hv
    subst v
    rw [← project_erase_onePer r S ho a ha] at hdel
    exact ((minimal_iff_erase _ _).mp hS).2 a ha ((twin_trans_iff r H _).mpr hdel)
  · rintro ⟨ho,hM⟩
    refine (minimal_iff_erase _ _).mpr ⟨(twin_trans_iff r H _).mpr hM.1,?_⟩
    intro a ha hdel
    have h := (twin_trans_iff r H _).mp hdel
    rw [project_erase_onePer r S ho a ha] at h
    exact ((minimal_iff_erase _ _).mp hM).2 a.1 ((mem_project r S a.1).mpr ⟨a,ha,rfl⟩) h
end TransversalRanks
#print axioms TransversalRanks.Trans
#print axioms TransversalRanks.Minimal
#print axioms TransversalRanks.trans_mono
#print axioms TransversalRanks.minimal_iff_erase
#print axioms TransversalRanks.minFamily
#print axioms TransversalRanks.mem_minFamily
#print axioms TransversalRanks.Twin
#print axioms TransversalRanks.twinEdge
#print axioms TransversalRanks.twinHyper
#print axioms TransversalRanks.project
#print axioms TransversalRanks.mem_project
#print axioms TransversalRanks.mem_twinEdge
#print axioms TransversalRanks.twin_trans_iff
#print axioms TransversalRanks.OnePer
#print axioms TransversalRanks.project_erase_eq
#print axioms TransversalRanks.minimal_onePer
#print axioms TransversalRanks.project_erase_onePer
#print axioms TransversalRanks.minimal_twin_iff
