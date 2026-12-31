import Mathlib.Tactic
import Mathlib.GroupTheory.Perm.Basic
import Mathlib.Data.Fintype.Card
import Mathlib.Logic.Relation

open Relation
namespace VT
universe u v w

structure Graph (V : Type u) where
  Adj : V → V → Prop
  symm : ∀ {x y}, Adj x y → Adj y x
  loopless : ∀ x, ¬ Adj x x

structure Hom {V : Type u} {W : Type v} (G : Graph V) (H : Graph W) where
  toFun : V → W
  preserve : ∀ {x y}, G.Adj x y → H.Adj (toFun x) (toFun y)

instance {V W : Type*} {G : Graph V} {H : Graph W} : CoeFun (Hom G H) (fun _ => V → W) :=
  ⟨Hom.toFun⟩

def Aut {V : Type u} (G : Graph V) : Type u :=
  {e : Equiv.Perm V // ∀ x y, G.Adj (e x) (e y) ↔ G.Adj x y}

def Transitive {V : Type u} (G : Graph V) : Prop :=
  ∀ x y, ∃ a : Aut G, a.val x = y

def Connected {V : Type u} (G : Graph V) : Prop :=
  ∀ x y, ReflTransGen G.Adj x y

noncomputable def frequency {Ω : Type u} (f : Ω → V) (x : V) : ℕ := Nat.card {i : Ω // f i = x}

theorem frequency_perm {Ω V : Type*} (f : Ω → V) (p : Equiv.Perm Ω) (x : V) :
    frequency (fun i => f (p i)) x = frequency f x := by
  apply Nat.card_congr
  exact {
    toFun := fun i => ⟨p i.val,i.property⟩
    invFun := fun i => ⟨p.symm i.val,by simpa using i.property⟩
    left_inv := fun i => Subtype.ext (p.symm_apply_apply i.val)
    right_inv := fun i => Subtype.ext (p.apply_symm_apply i.val) }

noncomputable def fiberPerm {Ω V : Type*} [Finite Ω] (f g : Ω → V)
    (h : ∀ x, frequency f x = frequency g x) : Equiv.Perm Ω := by
  classical
  let E (x : V) : {i : Ω // f i=x} ≃ {i : Ω // g i=x} := by
    letI : Fintype {i : Ω // f i=x} := Fintype.ofFinite _
    letI : Fintype {i : Ω // g i=x} := Fintype.ofFinite _
    apply Fintype.equivOfCardEq
    simpa only [frequency,Nat.card_eq_fintype_card] using h x
  exact (Equiv.sigmaFiberEquiv f).symm.trans ((Equiv.sigmaCongrRight E).trans (Equiv.sigmaFiberEquiv g))

theorem fiberPerm_spec {Ω V : Type*} [Finite Ω] (f g : Ω → V)
    (h : ∀ x, frequency f x = frequency g x) (i : Ω) :
    g (fiberPerm f g h i) = f i := by
  classical
  unfold fiberPerm
  dsimp [Equiv.sigmaFiberEquiv,Equiv.sigmaCongrRight]
  exact (Subtype.property (p := fun j : Ω => g j = f i) _)

def Balanced {V : Type u} {W : Type v} (G : Graph V) (H : Graph W) : Prop :=
  ∃ (D : ℕ), 0<D ∧ ∃ F : Fin D → Hom G H,
    ∀ v v' h, frequency (fun i => F i v) h = frequency (fun i => F i v') h

theorem autComp {V : Type u} {G : Graph V} (a b : Aut G) : ∀ x y,
    G.Adj ((a.val.trans b.val) x) ((a.val.trans b.val) y) ↔ G.Adj x y := by
  intro x y
  exact (b.property _ _).trans (a.property _ _)

def autInverse {V : Type u} {G : Graph V} (a : Aut G) : Aut G :=
  ⟨a.val.symm,fun x y => by
    have H := a.property (a.val.symm x) (a.val.symm y)
    simpa using H.symm⟩

def autRight {V : Type u} {G : Graph V} (a : Aut G) : Equiv.Perm (Aut G) where
  toFun b := ⟨a.val.trans b.val,autComp a b⟩
  invFun b := ⟨(autInverse a).val.trans b.val,autComp (autInverse a) b⟩
  left_inv b := by apply Subtype.ext; ext x; simp [autInverse]
  right_inv b := by apply Subtype.ext; ext x; simp [autInverse]

theorem frequency_aut {V W K : Type*} {G : Graph V} {H : Graph W} {J : Graph K}
    (a : Hom G J) (b : Hom J H) (ht : Transitive J) (v v' : V) (h : W) :
    frequency (fun γ : Aut J => b (γ.val (a v))) h =
      frequency (fun γ : Aut J => b (γ.val (a v'))) h := by
  obtain ⟨α,hα⟩ := ht (a v) (a v')
  have H := frequency_perm (fun γ : Aut J => b (γ.val (a v))) (autRight α) h
  have he : (fun i : Aut J => b ((autRight α i).val (a v))) =
      (fun γ : Aut J => b (γ.val (a v'))) := by
    funext i
    change b (i.val (α.val (a v))) = b (i.val (a v'))
    rw [hα]
  rw [he] at H
  exact H.symm

theorem frequency_reindex {Ω Ω' V : Type*} (e : Ω ≃ Ω') (f : Ω' → V) (x : V) :
    frequency (fun i => f (e i)) x = frequency f x := by
  apply Nat.card_congr
  exact {
    toFun := fun i => ⟨e i.val,i.property⟩
    invFun := fun i => ⟨e.symm i.val,by simpa using i.property⟩
    left_inv := fun i => Subtype.ext (e.symm_apply_apply i.val)
    right_inv := fun i => Subtype.ext (e.apply_symm_apply i.val) }

theorem finite_transitive_balanced {V W K : Type*} [Finite K] {G : Graph V} {H : Graph W}
    {J : Graph K} (a : Hom G J) (b : Hom J H) (ht : Transitive J) : Balanced G H := by
  classical
  letI : Fintype K := Fintype.ofFinite K
  letI : Fintype (Aut J) := by unfold Aut; infer_instance
  let D := Fintype.card (Aut J)
  let e : Fin D ≃ Aut J := (Fintype.equivFin (Aut J)).symm
  have hd : 0<D := by
    have : Nonempty (Aut J) := ⟨⟨Equiv.refl _,fun _ _ => Iff.rfl⟩⟩
    exact Fintype.card_pos
  let F (i : Fin D) : Hom G H :=
    ⟨fun v => b ((e i).val (a v)),fun hadj => b.preserve ((e i).property _ _ |>.2 (a.preserve hadj))⟩
  refine ⟨D,hd,F,?_⟩
  intro v v' h
  change frequency (fun i => b ((e i).val (a v))) h =
    frequency (fun i => b ((e i).val (a v'))) h
  rw [frequency_reindex e (fun γ : Aut J => b (γ.val (a v))) h,
      frequency_reindex e (fun γ : Aut J => b (γ.val (a v'))) h]
  exact frequency_aut a b ht v v' h

end VT

#print axioms VT.frequency_perm
#print axioms VT.fiberPerm_spec
#print axioms VT.autComp
#print axioms VT.frequency_aut
#print axioms VT.frequency_reindex
#print axioms VT.finite_transitive_balanced
