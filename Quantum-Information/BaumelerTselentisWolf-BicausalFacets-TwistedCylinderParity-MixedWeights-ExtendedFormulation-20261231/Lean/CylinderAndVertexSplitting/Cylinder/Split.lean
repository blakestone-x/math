import Mathlib.Tactic

namespace Cylinder
set_option linter.unusedSectionVars false
open scoped BigOperators

structure Digraph (V E : Type*) where
  tail : E → V
  head : E → V
  loopless : ∀ e, tail e ≠ head e

variable {V E : Type*} [Fintype V] [Fintype E] [DecidableEq V]

def Cross (G : Digraph V E) (U : Finset V) (e : E) : Prop :=
  G.tail e ∈ U ∧ G.head e ∉ U
instance (G : Digraph V E) (U : Finset V) (e : E) : Decidable (Cross G U e) :=
  inferInstanceAs (Decidable (_ ∧ _))

noncomputable def cut (G : Digraph V E) (w : E → ℝ) (U : Finset V) : ℝ :=
  ∑ e, if Cross G U e then w e else 0

def Proper (U : Finset V) : Prop := U.Nonempty ∧ U ≠ Finset.univ

def FullKernel (G : Digraph V E) (w : E → ℝ) (lam : ℝ) : Prop :=
  ∀ z : E → ℝ, (∀ U : Finset V, Proper U → cut G w U = lam → cut G z U = 0) →
    z = 0

def split (G : Digraph V E) (v : V) : Digraph (Option V) (Option E) where
  tail | none => none | some e => some (G.tail e)
  head | none => some v | some e => if G.head e = v then none else some (G.head e)
  loopless := by
    intro e
    cases e with
    | none => simp
    | some e =>
      simp only
      split
      · simp
      · exact fun he => G.loopless e (Option.some.inj he)

noncomputable def splitWeight (w : E → ℝ) : Option E → ℝ
  | none => 1
  | some e => w e

def lift (v : V) (U : Finset V) : Finset (Option V) :=
  if v ∈ U then insert none (U.map Function.Embedding.some) else U.map Function.Embedding.some

@[simp] theorem some_mem_lift (v x : V) (U : Finset V) :
    some x ∈ lift v U ↔ x ∈ U := by
  classical
  simp [lift]; split <;> simp

@[simp] theorem none_mem_lift (v : V) (U : Finset V) :
    none ∈ lift v U ↔ v ∈ U := by
  classical
  simp [lift]; split <;> simp_all

theorem proper_lift (v : V) (U : Finset V) (h : Proper U) :
    Proper (lift v U) := by
  classical
  constructor
  · obtain ⟨x,hx⟩ := h.1
    exact ⟨some x, by simp [hx]⟩
  · intro hu
    apply h.2
    ext x
    have hh : some x ∈ lift v U := hu ▸ Finset.mem_univ _
    simpa using (some_mem_lift v x U).mp hh

theorem cut_lift (G : Digraph V E) (v : V) (U : Finset V) (z : Option E → ℝ) :
    cut (split G v) z (lift v U) = cut G (fun e => z (some e)) U := by
  classical
  rw [cut, Fintype.sum_option]
  simp only [Cross, split, none_mem_lift, some_mem_lift, and_not_self, ↓reduceIte, zero_add]
  rw [cut]
  apply Finset.sum_congr rfl
  intro e _
  by_cases he : G.head e = v <;> simp [he, Cross]

theorem split_singleton_none (G : Digraph V E) (v : V) (z : Option E → ℝ) :
    cut (split G v) z {none} = z none := by
  classical
  rw [cut,Fintype.sum_option]
  simp [Cross,split]

theorem split_singleton_some (G : Digraph V E) (v x : V) (z : Option E → ℝ) :
    cut (split G v) z {some x} = cut G (fun e => z (some e)) {x} := by
  classical
  rw [cut,Fintype.sum_option,cut]
  simp only [Cross,split,Finset.mem_singleton, reduceCtorEq, false_and,
    ↓reduceIte,zero_add,Option.some.injEq]
  apply Finset.sum_congr rfl
  intro e _
  by_cases he : G.head e = v
  · by_cases ht : G.tail e = x
    · have hv : v ≠ x := by intro h; exact G.loopless e (ht.trans (h.symm.trans he.symm))
      simp [he,ht,hv]
    · simp [he,ht]
  · simp [he]

theorem split_kernel (G : Digraph V E) (v : V) (w : E → ℝ)
    (hf : FullKernel G w 1) :
    FullKernel (split G v) (splitWeight w) 1 := by
  classical
  intro z hz
  have hnone : z none = 0 := by
    rw [← split_singleton_none G v z]
    apply hz
    · constructor
      · exact ⟨none,by simp⟩
      · intro h
        have hh : some v ∈ ({none} : Finset (Option V)) := h ▸ Finset.mem_univ _
        simp at hh
    · simp [split_singleton_none, splitWeight]
  have hs : (fun e => z (some e)) = 0 := by
    apply hf
    intro U hp hc
    rw [← cut_lift G v U z]
    apply hz _ (proper_lift v U hp)
    rw [cut_lift]
    exact hc
  funext e
  cases e with
  | none => exact hnone
  | some e => exact congrFun hs e


def oldSide (U : Finset (Option V)) : Finset V :=
  Finset.univ.filter (fun x => some x ∈ U)

@[simp] theorem oldSide_mem (U : Finset (Option V)) (x : V) :
    x ∈ oldSide U ↔ some x ∈ U := by simp [oldSide]

theorem minimum_split (G : Digraph V E) (v : V) (w : E → ℝ)
    (hn : ∀ e, 0 ≤ w e) (hm : ∀ U, Proper U → 1 ≤ cut G w U)
    (hs : ∀ x, cut G w {x} = 1) :
    ∀ U, Proper U → 1 ≤ cut (split G v) (splitWeight w) U := by
  classical
  intro U hp
  let T := oldSide U
  by_cases hsame : none ∈ U ↔ some v ∈ U
  · have heq : lift v T = U := by
      ext a
      cases a with
      | none => exact (none_mem_lift v T).trans ((oldSide_mem U v).trans hsame.symm)
      | some x => simp [T]
    have ht : Proper T := by
      constructor
      · obtain ⟨a,ha⟩ := hp.1
        cases a with
        | none => exact ⟨v,by simpa [T] using hsame.mp ha⟩
        | some x => exact ⟨x,by simpa [T] using ha⟩
      · intro h
        apply hp.2
        ext a
        cases a with
        | none => simp only [Finset.mem_univ, iff_true]; exact hsame.mpr ((oldSide_mem U v).mp (show v ∈ T from h ▸ Finset.mem_univ _))
        | some x => simp only [Finset.mem_univ, iff_true]; exact (oldSide_mem U x).mp (show x ∈ T from h ▸ Finset.mem_univ _)
    rw [← heq, cut_lift]
    exact hm T ht
  · by_cases hnone : none ∈ U
    · have hv : some v ∉ U := fun h => hsame (iff_of_true hnone h)
      rw [cut,Fintype.sum_option]
      simp only [Cross,split,hnone,hv,not_false_eq_true,and_self,↓reduceIte,splitWeight]
      have hnn : 0 ≤ ∑ e : E, if (some (G.tail e) ∈ U ∧
          (if G.head e = v then none else some (G.head e)) ∉ U) then w e else 0 := by
        exact Finset.sum_nonneg (fun e _ => by split_ifs <;> first | exact hn e | exact le_rfl)
      linarith
    · have hv : some v ∈ U := by
        by_contra hh
        exact hsame (iff_of_false hnone hh)
      let R := T.erase v
      by_cases hr : R.Nonempty
      · have hpR : Proper R := ⟨hr, fun h => by
          have hh : v ∈ R := h ▸ Finset.mem_univ _
          simp [R] at hh⟩
        have hcompare : cut G w R ≤ cut (split G v) (splitWeight w) U := by
          rw [cut,cut,Fintype.sum_option]
          simp only [Cross,split,hnone,false_and,↓reduceIte,zero_add,splitWeight]
          apply Finset.sum_le_sum
          intro e _
          by_cases he : Cross G R e
          · have ht : some (G.tail e) ∈ U := by
              have hh := (Finset.mem_erase.mp he.1).2
              exact (oldSide_mem U _).mp hh
            have hh : (if G.head e = v then none else some (G.head e)) ∉ U := by
              by_cases hx : G.head e = v
              · simp [hx,hnone]
              · simp only [hx,↓reduceIte]
                intro h
                exact he.2 (Finset.mem_erase.mpr ⟨hx,(oldSide_mem U _).mpr h⟩)
            simp [he.1,he.2,ht,hh]
          · have hzero : ¬(G.tail e ∈ R ∧ G.head e ∉ R) := he
            simp only [hzero,↓reduceIte]
            split_ifs <;> first | exact hn e | exact le_rfl
        exact (hm R hpR).trans hcompare
      · have hu : U = {some v} := by
          ext a
          cases a with
          | none => simp [hnone]
          | some x =>
            simp only [Finset.mem_singleton,Option.some.injEq]
            constructor
            · intro h
              by_contra hx
              exact hr ⟨x,Finset.mem_erase.mpr ⟨hx,(oldSide_mem U _).mpr h⟩⟩
            · rintro rfl; exact hv
        rw [hu,split_singleton_some]
        exact (hs v).ge

theorem source_vertex_split (G : Digraph V E) (v : V) (w : E → ℝ)
    (hn : ∀ e, 0 ≤ w e) (hm : ∀ U, Proper U → 1 ≤ cut G w U)
    (hs : ∀ x, cut G w {x} = 1) (hf : FullKernel G w 1) :
    (∀ e, 0 ≤ splitWeight w e) ∧
    (∀ U, Proper U → 1 ≤ cut (split G v) (splitWeight w) U) ∧
    (∀ x, cut (split G v) (splitWeight w) {x} = 1) ∧
    FullKernel (split G v) (splitWeight w) 1 := by
  refine ⟨?_, minimum_split G v w hn hm hs, ?_, split_kernel G v w hf⟩
  · intro e; cases e <;> simp [splitWeight,hn]
  · intro x
    cases x with
    | none => simp [split_singleton_none, splitWeight]
    | some x => rw [split_singleton_some]; exact hs x

end Cylinder
#print axioms Cylinder.some_mem_lift
#print axioms Cylinder.none_mem_lift
#print axioms Cylinder.proper_lift
#print axioms Cylinder.cut_lift
#print axioms Cylinder.split_singleton_none
#print axioms Cylinder.split_singleton_some
#print axioms Cylinder.split_kernel
#print axioms Cylinder.oldSide_mem
#print axioms Cylinder.minimum_split
#print axioms Cylinder.source_vertex_split
