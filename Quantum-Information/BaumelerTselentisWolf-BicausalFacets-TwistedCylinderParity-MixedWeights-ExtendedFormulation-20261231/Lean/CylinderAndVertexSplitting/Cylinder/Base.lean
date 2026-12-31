import Cylinder.Split

namespace Cylinder
open scoped BigOperators

def base : Digraph (Fin 4) (Fin 4 × Bool) where
  tail := Prod.fst
  head e := if e.2 then ![2,3,1,0] e.1 else ![1,0,3,2] e.1
  loopless := by
    rintro ⟨v,b⟩
    fin_cases v <;> cases b <;> decide

noncomputable def baseWeight : Fin 4 × Bool → ℝ := fun _ => 1/2

instance {V : Type*} [Fintype V] [DecidableEq V] (U : Finset V) : Decidable (Proper U) :=
  inferInstanceAs (Decidable (U.Nonempty ∧ U ≠ Finset.univ))

def crossing {V E : Type*} [Fintype E] [DecidableEq V]
    (G : Digraph V E) (U : Finset V) : Finset E :=
  Finset.univ.filter (Cross G U)

theorem cut_filter {V E : Type*} [Fintype E] [DecidableEq V]
    (G : Digraph V E) (w : E → ℝ) (U : Finset V) :
    cut G w U = ∑ e ∈ crossing G U, w e := by
  classical
  simp [cut,crossing,Finset.sum_filter]

theorem base_card (U : Finset (Fin 4)) : Proper U → 2 ≤ (crossing base U).card := by
  intro h
  fin_cases U <;> first | (exfalso; exact (by decide : ¬ Proper _) h) | decide

theorem base_singletons (v : Fin 4) : cut base baseWeight {v} = 1 := by
  rw [cut_filter]
  simp [baseWeight]
  have hc : (crossing base {v}).card = 2 := by fin_cases v <;> decide
  rw [hc]
  norm_num

theorem base_minimum (U : Finset (Fin 4)) (h : Proper U) :
    1 ≤ cut base baseWeight U := by
  rw [cut_filter]
  simp [baseWeight]
  have hc : (2 : ℝ) ≤ (crossing base U).card := by exact_mod_cast base_card U h
  linarith

theorem base_tight (U : Finset (Fin 4)) (h : (crossing base U).card = 2) :
    cut base baseWeight U = 1 := by
  rw [cut_filter]
  simp [baseWeight,h]

theorem base_kernel : FullKernel base baseWeight 1 := by
  intro z hz
  have h0 := hz {0} (by decide) (base_singletons 0)
  have h1 := hz {1} (by decide) (base_singletons 1)
  have h2 := hz {2} (by decide) (base_singletons 2)
  have h3 := hz {3} (by decide) (base_singletons 3)
  have hc0 := hz {1,2,3} (by decide) (base_tight {1,2,3} (by decide))
  have hc1 := hz {0,2,3} (by decide) (base_tight {0,2,3} (by decide))
  have hc2 := hz {0,1,3} (by decide) (base_tight {0,1,3} (by decide))
  have hc3 := hz {0,1,2} (by decide) (base_tight {0,1,2} (by decide))
  have ha := hz {0,1} (by decide) (base_tight {0,1} (by decide))
  have hb := hz {2,3} (by decide) (base_tight {2,3} (by decide))
  rw [cut_filter, show crossing base {0} = {(0,false),(0,true)} by decide] at h0
  rw [cut_filter, show crossing base {1} = {(1,false),(1,true)} by decide] at h1
  rw [cut_filter, show crossing base {2} = {(2,false),(2,true)} by decide] at h2
  rw [cut_filter, show crossing base {3} = {(3,false),(3,true)} by decide] at h3
  rw [cut_filter, show crossing base {1,2,3} = {(1,false),(3,true)} by decide] at hc0
  rw [cut_filter, show crossing base {0,2,3} = {(0,false),(2,true)} by decide] at hc1
  rw [cut_filter, show crossing base {0,1,3} = {(3,false),(0,true)} by decide] at hc2
  rw [cut_filter, show crossing base {0,1,2} = {(2,false),(1,true)} by decide] at hc3
  rw [cut_filter, show crossing base {0,1} = {(0,true),(1,true)} by decide] at ha
  rw [cut_filter, show crossing base {2,3} = {(2,true),(3,true)} by decide] at hb
  simp (disch := decide) only [Finset.sum_insert, Finset.sum_singleton] at *
  funext ⟨v,b⟩
  change z (v,b) = 0
  fin_cases v <;> cases b <;>
    first | (change z (0,false) = 0; linarith) | (change z (0,true) = 0; linarith) |
      (change z (1,false) = 0; linarith) | (change z (1,true) = 0; linarith) |
      (change z (2,false) = 0; linarith) | (change z (2,true) = 0; linarith) |
      (change z (3,false) = 0; linarith) | (change z (3,true) = 0; linarith)


def ArcSimple {V E : Type*} (G : Digraph V E) : Prop :=
  Function.Injective (fun e => (G.tail e,G.head e))

theorem split_simple {V E : Type*} [DecidableEq V] (G : Digraph V E) (v : V)
    (h : ArcSimple G) : ArcSimple (split G v) := by
  intro e f he
  cases e <;> cases f
  · rfl
  · have hh := congrArg Prod.fst he
    simp [split] at hh
  · have hh := congrArg Prod.fst he
    simp [split] at hh
  · rename_i e f
    have ht : G.tail e = G.tail f := Option.some.inj (congrArg Prod.fst he)
    have hh := congrArg Prod.snd he
    change (if G.head e = v then none else some (G.head e)) =
      (if G.head f = v then none else some (G.head f)) at hh
    have hh' : G.head e = G.head f := by
      by_cases he' : G.head e = v <;> by_cases hf' : G.head f = v <;>
        simp_all
    exact congrArg some (h (Prod.ext ht hh'))

theorem base_simple : ArcSimple base := by
  intro e f h
  obtain ⟨v,b⟩ := e
  obtain ⟨w,c⟩ := f
  fin_cases v <;> fin_cases w <;> cases b <;> cases c <;> first | rfl | (exfalso; exact (by decide : _ ≠ _) h)

structure Certified (k : ℕ) where
  V : Type
  E : Type
  vF : Fintype V
  eF : Fintype E
  vD : DecidableEq V
  vertexCard : @Fintype.card V vF = 4+k
  arcCard : @Fintype.card E eF = 8+k
  anchor : V
  G : Digraph V E
  simple : ArcSimple G
  w : E → ℝ
  positive : ∀ e, 0 < w e
  minimum : ∀ U, @Proper V vF U → 1 ≤ @cut V E eF vD G w U
  singleton : ∀ x, @cut V E eF vD G w (@Singleton.singleton V (Finset V) _ x) = 1
  kernel : @FullKernel V E vF eF vD G w 1
  halfArc : E
  halfWeight : w halfArc = 1/2
  oneExists : k > 0 → ∃ e, w e = 1

noncomputable def family : (k : ℕ) → Certified k
  | 0 => {
      V := Fin 4
      E := Fin 4 × Bool
      vF := inferInstance
      eF := inferInstance
      vD := inferInstance
      vertexCard := by decide
      arcCard := by decide
      anchor := 0
      G := base
      simple := base_simple
      w := baseWeight
      positive := by intro e; norm_num [baseWeight]
      minimum := base_minimum
      singleton := base_singletons
      kernel := base_kernel
      halfArc := (0,false)
      halfWeight := rfl
      oneExists := by omega }
  | k+1 => by
      let C := family k
      letI : Fintype C.V := C.vF
      letI : Fintype C.E := C.eF
      letI : DecidableEq C.V := C.vD
      have H := source_vertex_split C.G C.anchor C.w (fun e => (C.positive e).le)
        C.minimum C.singleton C.kernel
      exact {
        V := Option C.V
        E := Option C.E
        vF := inferInstance
        eF := inferInstance
        vD := inferInstance
        vertexCard := by simp only [Fintype.card_option,C.vertexCard]; omega
        arcCard := by simp only [Fintype.card_option,C.arcCard]; omega
        anchor := none
        G := split C.G C.anchor
        simple := split_simple C.G C.anchor C.simple
        w := splitWeight C.w
        positive := by intro e; cases e with | none => norm_num [splitWeight] | some e => exact C.positive e
        minimum := H.2.1
        singleton := H.2.2.1
        kernel := H.2.2.2
        halfArc := some C.halfArc
        halfWeight := C.halfWeight
        oneExists := fun _ => ⟨none,rfl⟩ }

theorem source_mixed_family (k : ℕ) (hk : k > 0) :
    ∃ C : Certified k, ∃ e f : C.E, C.w e = 1/2 ∧ C.w f = 1 ∧ e ≠ f := by
  let C := family k
  obtain ⟨f,hf⟩ := C.oneExists hk
  exact ⟨C,C.halfArc,f,C.halfWeight,hf,by intro he; have hh := C.halfWeight; rw [he,hf] at hh; norm_num at hh⟩

end Cylinder
#print axioms Cylinder.cut_filter
#print axioms Cylinder.base_card
#print axioms Cylinder.base_singletons
#print axioms Cylinder.base_minimum
#print axioms Cylinder.base_tight
#print axioms Cylinder.base_kernel
#print axioms Cylinder.split_simple
#print axioms Cylinder.base_simple
#print axioms Cylinder.source_mixed_family
