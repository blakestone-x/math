import Equivalence
import Mathlib.Combinatorics.SimpleGraph.Finite
import Mathlib.Data.Fintype.Option
namespace PrismNT
variable {V : Type*}

theorem bipolar_distinct {G : SimpleGraph V} {A : V → V → Prop} {s t : V}
    (ho : Orientation G A) (hb : Bipolar A s t) (hn : ∃ y, G.Adj s y) : s ≠ t := by
  intro h
  subst t
  obtain ⟨y,hy⟩ := hn
  rcases (ho.1 _ _).mp hy with h1|h2
  · exact hb.2.1 y h1
  · exact hb.1 y h2

theorem relaxed_prism_distinct_equiv [Finite V] (G : SimpleGraph V)
    (hn : ∀ x, ∃ y, G.Adj x y) :
    (∃ s t, s ≠ t ∧ HasBipolar G s t) ↔
      ∃ s t, s ≠ t ∧ HasBipolar (prism G) s t := by
  constructor
  · rintro ⟨s,t,_,h⟩
    refine ⟨(s,false),(t,true),by simp,(designated_prism_equiv G s t).mp h⟩
  · rintro ⟨s,t,_,R,ho,hg,hb⟩
    have hb' := lower_bipolar ho hg hb
    have ho' := layer_orientation ho s.2
    exact ⟨s.1,t.1,bipolar_distinct ho' hb' (hn s.1),
      layer R s.2,ho',layer_good hg _,hb'⟩

noncomputable def neighborEquiv (G : SimpleGraph V) (x : V) (i : Bool) :
    (prism G).neighborSet (x,i) ≃ Option (G.neighborSet x) := by
  classical
  refine {
    toFun := fun z => if h : z.val.2 = i then some ⟨z.val.1,?_⟩ else none
    invFun := fun y => match y with
      | none => ⟨(x,!i),vertical_edge (G:=G) x i⟩
      | some y => ⟨(y.val,i),horizontal_edge y.property i⟩
    left_inv := ?_
    right_inv := ?_ }
  · rcases z.property with hz|hz
    · exact (hz.2 h.symm).elim
    · exact hz.2
  · rintro ⟨⟨y,j⟩,hy⟩
    dsimp
    by_cases hj : j = i
    · subst j
      simp
    · rw [dif_neg hj]
      apply Subtype.ext
      have he : i ≠ j := Ne.symm hj
      rcases hy with hz|hz
      · have hyx := hz.1
        have hij : j = !i := by cases j <;> cases i <;> simp_all
        exact Prod.ext hyx hij.symm
      · exact (he hz.1).elim
  · intro y
    cases y with
    | none => cases i <;> simp
    | some y => simp

theorem prism_degree [Fintype V] (G : SimpleGraph V)
    [DecidableRel G.Adj] [DecidableRel (prism G).Adj] (x : V) (i : Bool) :
    (prism G).degree (x,i) = G.degree x+1 := by
  rw [← SimpleGraph.card_neighborSet_eq_degree,← SimpleGraph.card_neighborSet_eq_degree]
  rw [Fintype.card_congr (neighborEquiv G x i),Fintype.card_option]

theorem prism_regular [Fintype V] (G : SimpleGraph V)
    [DecidableRel G.Adj] [DecidableRel (prism G).Adj] {k : ℕ}
    (h : ∀ x, G.degree x = k) : ∀ z, (prism G).degree z = k+1 := by
  rintro ⟨x,i⟩
  rw [prism_degree,h x]

end PrismNT

#print axioms PrismNT.bipolar_distinct
#print axioms PrismNT.relaxed_prism_distinct_equiv
#print axioms PrismNT.prism_degree
#print axioms PrismNT.prism_regular
