import Mathlib.Data.Fin.Rev
import Mathlib.Order.Interval.Finset.Fin
import Mathlib.Data.Fintype.Card
import Mathlib.Tactic

namespace Roommates
variable {V : Type*} {c : ℕ}

-- Zero-based rank: 0 is first choice. A simple undirected graph with strict lists,
-- each containing every rank exactly once; reciprocal endpoint rank is rev.
structure Instance (V : Type*) (c : ℕ) where
  nbr : V → Fin c → V
  back : ∀ v r,nbr (nbr v r) r.rev=v
  simple : ∀ v r,nbr v r≠v
  distinct : ∀ v,Function.Injective (nbr v)
  incomingTop : ∀ v,∃ u r : _, (r : Fin c).val=0 ∧ nbr u r=v

-- A genuine matching is represented by optional rank of its partner, with reciprocity.
def Matching (G : Instance V c) (m : V→Option (Fin c)) : Prop :=
  ∀ v r,m v=some r → m (G.nbr v r)=some r.rev

def Prefers (m : V→Option (Fin c)) (v : V) (r : Fin c) : Prop :=
  m v=none ∨ ∃ p, m v=some p ∧ r<p

def Stable (G : Instance V c) (m : V→Option (Fin c)) : Prop :=
  Matching G m ∧ ∀ v r, ¬(Prefers m v r ∧ Prefers m (G.nbr v r) r.rev)

theorem stable_perfect (G : Instance V c) (m : V→Option (Fin c)) (hs : Stable G m) :
    ∀ v,∃ r,m v=some r := by
  intro v
  cases hm : m v with
  | some r => exact ⟨r,rfl⟩
  | none =>
    obtain ⟨u,r,hr,he⟩:=G.incomingTop v
    have hneq : m u≠some r := by
      intro hh
      have hh' := hs.1 u r hh
      rw [he,hm] at hh'
      contradiction
    have hpr : Prefers m u r := by
      cases hu : m u with
      | none => exact Or.inl hu
      | some p =>
        refine Or.inr ⟨p,hu,?_⟩
        have hp : p≠r := fun h=>hneq (by rw [hu,h])
        have hp' : p.val≠r.val := fun h=>hp (Fin.ext h)
        exact Fin.lt_def.mpr (by omega)
    exact (hs.2 u r ⟨hpr,Or.inl (he ▸ hm)⟩).elim

-- All c disjoint perfect matchings partition the actual graph edges.
def DisjointFamily (G : Instance V c) (m : Fin c→V→Option (Fin c)) : Prop :=
  (∀ h,Stable G (m h)) ∧ ∀ h j v r, m h v=some r → m j v=some r → h=j

structure Coloring (G : Instance V c) where
  col : V → Fin c ≃ Fin c
  shared : ∀ v r,col v r=col (G.nbr v r) r.rev

def colorMatching {G : Instance V c} (C : Coloring G) (h : Fin c) (v : V) :
    Option (Fin c) := some ((C.col v).symm h)

theorem color_matching {G : Instance V c} (C : Coloring G) (h : Fin c) :
    Matching G (colorMatching C h) := by
  intro v r hr
  have he : (C.col v).symm h=r := Option.some.inj hr
  have hh : C.col v r=h := by rw [←he]; simp
  have hh' : C.col (G.nbr v r) r.rev=h := (C.shared v r).symm.trans hh
  unfold colorMatching
  congr 1
  apply (C.col (G.nbr v r)).injective
  simpa using hh'.symm

theorem color_disjoint {G : Instance V c} (C : Coloring G) :
    ∀ h j v r,colorMatching C h v=some r→colorMatching C j v=some r→h=j := by
  intro h j v r hh hj
  apply (C.col v).symm.injective
  exact (Option.some.inj hh).trans (Option.some.inj hj).symm

theorem family_coloring {G : Instance V c} (m : Fin c→V→Option (Fin c))
    (H : DisjointFamily G m) :
    ∃ C : Coloring G,∀ h v,colorMatching C h v=m h v := by
  classical
  let p : V→Fin c→Fin c := fun v h=>Classical.choose (stable_perfect G (m h) (H.1 h) v)
  have hp : ∀ v h,m h v=some (p v h) := fun v h=>Classical.choose_spec (stable_perfect G (m h) (H.1 h) v)
  have hinj : ∀ v,Function.Injective (p v) := by
    intro v h j he
    exact H.2 h j v (p v h) (hp v h) (he ▸ hp v j)
  let E : V→Fin c≃Fin c := fun v=>Equiv.ofBijective (p v) ((Fintype.bijective_iff_injective_and_card _).mpr ⟨hinj v,rfl⟩)
  have he : ∀ v h,E v h=p v h := fun v h=>rfl
  let col : V→Fin c≃Fin c := fun v=>(E v).symm
  have hc : ∀ v r,col v r=col (G.nbr v r) r.rev := by
    intro v r
    let h:=col v r
    have h0 : E v h=r := (E v).apply_symm_apply r
    have hm : m h v=some r := by rw [hp,←he,h0]
    have hm' := (H.1 h).1 v r hm
    have hh := Option.some.inj ((hp (G.nbr v r) h).symm.trans hm')
    have h1 : E (G.nbr v r) h=r.rev := by rw [he,hh]
    exact (((E (G.nbr v r)).symm_apply_eq).2 h1.symm).symm
  refine ⟨⟨col,hc⟩,?_⟩
  intro h v
  change some (E v h)=m h v
  rw [he,hp]

end Roommates
#print axioms Roommates.Instance
#print axioms Roommates.Matching
#print axioms Roommates.Prefers
#print axioms Roommates.Stable
#print axioms Roommates.stable_perfect
#print axioms Roommates.DisjointFamily
#print axioms Roommates.Coloring
#print axioms Roommates.colorMatching
#print axioms Roommates.color_matching
#print axioms Roommates.color_disjoint
#print axioms Roommates.family_coloring
