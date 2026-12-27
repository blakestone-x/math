import DirectedCycleCoeff
import Mathlib.Data.List.Chain
import Mathlib.Data.List.Nodup

noncomputable section
namespace DirectedConnectivity
open DirectedCycleCoeff
set_option linter.unusedSectionVars false

theorem simple_list_of_reach {V : Type*} [DecidableEq V] {r : V → V → Prop} {a b : V}
    (h : Relation.ReflTransGen r a b) :
    ∃ l : List V, l.Nodup ∧ l.IsChain r ∧ l.head? = some a ∧ l.getLast? = some b := by
  classical
  induction h using Relation.ReflTransGen.head_induction_on with
  | refl => exact ⟨[b], by simp, by simp, by simp, by simp⟩
  | @head a c hac _ ih =>
    obtain ⟨l, hnod,hch,hh,hl⟩ := ih
    by_cases hm : a ∈ l
    · obtain ⟨i,hi,hget⟩ := List.mem_iff_getElem.mp hm
      refine ⟨l.drop i, hnod.sublist (List.drop_sublist _ _), hch.drop i, ?_, ?_⟩
      · rw [List.head?_drop, List.getElem?_eq_getElem hi,hget]
      · rw [List.getLast?_drop, if_neg (by omega),hl]
    · refine ⟨a::l, List.nodup_cons.mpr ⟨hm,hnod⟩, ?_, by simp, ?_⟩
      · apply hch.cons
        rw [hh]
        intro y hy
        have hcy : c=y := Option.some.inj (Option.mem_def.mp hy)
        exact hcy ▸ hac
      · rw [List.getLast?_cons,hl]
        rfl

variable {V E : Type*} [Fintype V] [DecidableEq V] [Fintype E] [DecidableEq E]

def step (s t : E → V) (u v : V) : Prop := ∃ e, s e = u ∧ t e = v

def strong (s t : E → V) : Prop := ∀ u v, Relation.ReflTransGen (step s t) u v

-- A simple return path plus the given arc is an embedded directed simple cycle.
theorem arc_on_cycle (s t : E → V) (hloop : ∀ e,s e ≠ t e)
    (hconn : strong s t) (a : E) :
    ∃ (n : ℕ) (e : Fin (n+2) ↪ E), Function.Injective (t ∘ e) ∧
      (∀ i,s (e i) = t (e (prev n i))) ∧ a ∈ Set.range e := by
  classical
  obtain ⟨l,hnod,hchain,hhead,hlast⟩ := simple_list_of_reach (hconn (t a) (s a))
  have hlen : 2 ≤ l.length := by
    cases l with
    | nil => simp at hhead
    | cons v vs =>
      cases vs with
      | nil =>
        simp at hhead hlast
        exact (hloop a (hlast.symm.trans hhead)).elim
      | cons w ws => simp
  let n := l.length - 2
  have hsize : l.length = n+2 := by dsimp [n]; omega
  let v : Fin (n+2) → V := fun i => l.get ⟨i.val, by omega⟩
  have hv : Function.Injective v := by
    intro i j hij
    have hh := (List.nodup_iff_injective_get.mp hnod) hij
    exact Fin.ext (congrArg (fun i : Fin l.length => i.val) hh)
  have hv0 : v 0 = t a := by
    have h : l[0]? = some (t a) := by simpa only [List.head?_eq_getElem?] using hhead
    rw [List.getElem?_eq_getElem (by omega)] at h
    exact Option.some.inj h
  have hvlast : v ⟨n+1,by omega⟩ = s a := by
    rw [List.getLast?_eq_getElem?, hsize] at hlast
    have h : n+2-1 = n+1 := by omega
    rw [h,List.getElem?_eq_getElem (by omega)] at hlast
    exact Option.some.inj hlast
  have hstep : ∀ i : Fin (n+2), i.val ≠ 0 →
      ∃ a' : E,s a' = v (prev n i) ∧ t a' = v i := by
    intro i hi
    have hh := (List.isChain_iff_getElem.mp hchain) (i.val-1) (by omega)
    have hpred : (prev n i).val = i.val-1 := by simp [prev,hi]
    have hsucc : i.val-1+1 = i.val := by omega
    simpa only [step,v,hpred,hsucc,List.get_eq_getElem] using hh
  let f : Fin (n+2) → E := fun i => if hi : i.val=0 then a else Classical.choose (hstep i hi)
  have hft : ∀ i,t (f i) = v i := by
    intro i
    dsimp [f]
    split_ifs with hi
    · have hz : i = 0 := Fin.ext hi
      rw [hz,hv0]
    · exact (Classical.choose_spec (hstep i hi)).2
  have hfs : ∀ i,s (f i) = v (prev n i) := by
    intro i
    dsimp [f]
    split_ifs with hi
    · have hz : prev n i = ⟨n+1,by omega⟩ := Fin.ext (by simp [prev,hi])
      rw [hz,hvlast]
    · exact (Classical.choose_spec (hstep i hi)).1
  have hf : Function.Injective f := by
    intro i j hij
    apply hv
    rw [← hft,← hft,hij]
  refine ⟨n,⟨f,hf⟩,?_,?_,?_⟩
  · intro i j hij
    apply hv
    exact (hft i).symm.trans (hij.trans (hft j))
  · intro i
    exact (hfs i).trans (hft (prev n i)).symm
  · exact ⟨0,by simp [f]⟩


theorem incoming_exists [Nonempty E] (s t : E → V) (hconn : strong s t) (v : V) :
    ∃ e : E,t e = v := by
  let a : E := Classical.choice inferInstance
  rcases Relation.ReflTransGen.cases_tail (hconn (t a) v) with hv|⟨u,_,⟨e,_,ht⟩⟩
  · exact ⟨a,hv.symm⟩
  · exact ⟨e,ht⟩

theorem strong_arcLink_connected [Nonempty E] (s t : E → V)
    (hloop : ∀ e,s e ≠ t e) (hconn : strong s t) :
    ∀ a b : E, Relation.ReflTransGen (arcLink s t) a b := by
  classical
  let rep : V → E := fun v => Classical.choose (incoming_exists s t hconn v)
  have hrep : ∀ v,t (rep v) = v := fun v => Classical.choose_spec (incoming_exists s t hconn v)
  have hs : ∀ u v, step s t u v → Relation.ReflTransGen (arcLink s t) (rep u) (rep v) := by
    intro u v h
    obtain ⟨a,ha,hb⟩ := h
    obtain ⟨n,e,he,hc,⟨i,hi⟩⟩ := arc_on_cycle s t hloop hconn a
    let f := e (prev n i)
    have hf : t f = u := by
      rw [← ha,← hi,hc]
    have h₁ : arcLink s t (rep u) f := Or.inl ((hrep u).trans hf.symm)
    have h₂ : arcLink s t f a := Or.inr ⟨n,e,he,hc,⟨prev n i,rfl⟩,⟨i,hi⟩⟩
    have h₃ : arcLink s t a (rep v) := Or.inl (hb.trans (hrep v).symm)
    exact ((Relation.ReflTransGen.single h₁).tail h₂).tail h₃
  have hr : ∀ u v, Relation.ReflTransGen (step s t) u v →
      Relation.ReflTransGen (arcLink s t) (rep u) (rep v) := by
    intro u v h
    induction h with
    | refl => exact Relation.ReflTransGen.refl
    | tail _ hstep ih => exact ih.trans (hs _ _ hstep)
  intro a b
  have ha : arcLink s t a (rep (t a)) := Or.inl (hrep _).symm
  have hb : arcLink s t (rep (t b)) b := Or.inl (hrep _)
  exact ((hr _ _ (hconn (t a) (t b))).head ha).tail hb

theorem normalized_strong_irreducible {R : Type*} [CommRing R] [IsDomain R]
    [Nonempty E] (s t : E → V) (hloop : ∀ e,s e ≠ t e)
    (hconn : strong s t) :
    Irreducible (symbolicLap (R := R) s t) :=
  normalized_connected_irreducible s t hloop (strong_arcLink_connected s t hloop hconn)

end DirectedConnectivity


#print axioms DirectedConnectivity.simple_list_of_reach
#print axioms DirectedConnectivity.arc_on_cycle
#print axioms DirectedConnectivity.incoming_exists
#print axioms DirectedConnectivity.strong_arcLink_connected
#print axioms DirectedConnectivity.normalized_strong_irreducible
