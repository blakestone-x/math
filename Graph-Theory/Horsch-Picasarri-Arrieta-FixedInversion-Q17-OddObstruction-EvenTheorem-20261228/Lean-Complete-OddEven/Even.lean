import Targets
import Action

namespace FixedInversion
open Finset
open scoped BigOperators
variable {V : Type*} [Fintype V] [LinearOrder V]

def Tour.toDirected (T : Tour V) : Directed V := ⟨T.arc,T.loopless⟩

def Directed.strong (D : Directed V) (k : ℕ) :=
  ∀ S : Finset V, S.Nonempty → Sᶜ.Nonempty →
    k ≤ ∑ x ∈ S, ∑ y ∈ Sᶜ, bit (D.arc x y) ∧
    k ≤ ∑ x ∈ S, ∑ y ∈ Sᶜ, bit (D.arc y x)

theorem tour_strong_directed (T : Tour V) (k : ℕ) :
    T.toDirected.strong k ↔ T.strong k := Iff.rfl

omit [Fintype V] in
theorem tour_compatible (D T : Tour V) :
    Compatible D.toDirected T.toDirected := by
  intro x y
  by_cases h : x=y
  · subst y; simp [Tour.toDirected,D.loopless,T.loopless]
  · have hd := D.opposite x y h
    have ht := T.opposite x y h
    cases hx : D.arc x y <;> cases hy : T.arc x y <;> cases hx' : D.arc y x <;>
      cases hy' : T.arc y x <;> simp_all [Tour.toDirected]

omit [Fintype V] in
theorem tour_invert_directed (T : Tour V) (S : Finset V) :
    (T.invert S).toDirected=T.toDirected.invert S := by
  apply directed_ext
  intro x y
  by_cases h : x=y
  · subst y; simp [Tour.toDirected,Tour.invert,Directed.invert,T.loopless]
  · simp [Tour.toDirected,Tour.invert,Directed.invert,h]
    split
    · simpa using congrArg Bool.not (T.opposite x y h)
    · rfl

theorem toggleBit (a b : Bool) : (if a = !b then (0:ZMod 2) else 1) = (if a=b then 0 else 1)+1 := by
  cases a <;> cases b <;> decide

omit [Fintype V] in
theorem desired_triangle (D T : Tour V) (S : Finset V) :
    desiredFlip D.toDirected (T.invert S).toDirected =
      desiredFlip D.toDirected T.toDirected+clique S := by
  funext e
  have hne : e.val.1≠e.val.2 := ne_of_lt e.property
  simp only [desiredFlip,Tour.toDirected,Tour.invert,Pi.add_apply,clique]
  by_cases h1 : e.val.1∈S <;> by_cases h2 : e.val.2∈S <;> simp [h1,h2,ind,hne]
  exact toggleBit _ _

theorem unit_sum (a b : V) (h : a≠b) : ∑ e, unit a b e=1 := by
  by_cases hh : a<b
  · let e : Edge V := ⟨(a,b),hh⟩
    change (∑ i, unit e.val.1 e.val.2 i)=1
    simp [unit_basis,basis_sum]
  · have hh' : b<a := lt_of_le_of_ne (le_of_not_gt hh) (Ne.symm h)
    let e : Edge V := ⟨(b,a),hh'⟩
    rw [unit_symm]
    change (∑ i, unit e.val.1 e.val.2 i)=1
    simp [unit_basis,basis_sum]

omit [Fintype V] in
theorem triple_clique (a b c : V) (hab : a≠b) (hac : a≠c) (hbc : b≠c) :
    clique ({a,b,c} : Finset V) = unit a b+unit a c+unit b c := by
  funext e
  have he : e.val.1 ≠ e.val.2 := ne_of_lt e.property
  simp only [clique,unit,Pi.add_apply]
  have ha : a ∉ ({b,c} : Finset V) := by simp [hab,hac]
  have hb : b ∉ ({c} : Finset V) := by simp [hbc]
  simp_rw [ind_insert _ a _ ha,ind_insert _ b _ hb]
  simp only [ind,mem_singleton]
  have hd (x : V) : (if x=c then (1:ZMod 2) else 0)=delta c x := by simp [delta,eq_comm]
  rw [hd,hd]
  linear_combination delta_diagonal_zero he a+delta_diagonal_zero he b+delta_diagonal_zero he c

theorem triangle_parity (a b c : V) (hab : a≠b) (hac : a≠c) (hbc : b≠c) :
    ∑ e, clique ({a,b,c} : Finset V) e=1 := by
  rw [triple_clique a b c hab hac hbc]
  simp only [Pi.add_apply,sum_add_distrib,unit_sum _ _ hab,unit_sum _ _ hac,unit_sum _ _ hbc]
  decide

variable {W : Type*} [Fintype W] [DecidableEq W]

def Tour.relabel (T : Tour W) (e : V ≃ W) : Tour V where
  arc x y := T.arc (e x) (e y)
  loopless _x := T.loopless _
  opposite _x _y h := T.opposite _ _ (fun he => h (e.injective he))

theorem relabel_strong (T : Tour W) (e : V ≃ W) (k : ℕ) (h : T.strong k) :
    (T.relabel e).strong k := by
  classical
  intro S hS hSc
  let A := S.image e
  have hA : A.Nonempty := hS.image e
  have he : (Sᶜ).image e=Aᶜ := by
    ext y
    simp only [mem_image,mem_compl,A]
    constructor
    · rintro ⟨x,hx,rfl⟩ ⟨z,hz,he⟩
      exact hx (e.injective he ▸ hz)
    · intro hy
      refine ⟨e.symm y,?_,e.apply_symm_apply y⟩
      intro hx
      exact hy ⟨e.symm y,hx,e.apply_symm_apply y⟩
  have hAc : Aᶜ.Nonempty := by rw [←he]; exact hSc.image e
  have hh := h A hA hAc
  unfold Tour.cutOut Tour.cutIn at hh ⊢
  rw [←he] at hh
  simpa [A,Tour.relabel,sum_image (fun _ _ _ _ h => e.injective h)] using hh

omit [Fintype V] [Fintype W] in
theorem relabel_invert (T : Tour W) (e : V ≃ W) (S : Finset V) :
    (T.relabel e).invert S = (T.invert (S.image e)).relabel e := by
  have he : ∀ x y, ((T.relabel e).invert S).arc x y=((T.invert (S.image e)).relabel e).arc x y := by
    intro x y
    simp [Tour.invert,Tour.relabel]
  cases h1 : (T.relabel e).invert S
  cases h2 : (T.invert (S.image e)).relabel e
  rw [h1,h2] at he
  congr
  funext x y
  exact he x y

theorem both_target_tours (k : ℕ) (hk : 1≤k) (hn : 2*k+1≤Fintype.card V) :
    ∃ (T : Tour V) (a b c : V), a≠b ∧ a≠c ∧ b≠c ∧ T.strong k ∧ (T.invert {a,b,c}).strong k := by
  classical
  let m := Fintype.card V-(2*k+1)
  let e : V ≃ (Fin (2*k+1) ⊕ Fin m) := Fintype.equivOfCardEq (by simp [m]; omega)
  let T := (attach k m (cyclic k)).relabel e
  let a := e.symm (Sum.inl (triA k))
  let b := e.symm (Sum.inl (triB k))
  let c := e.symm (Sum.inl (triC k hk))
  obtain ⟨hab,hac,hbc⟩ := tri_distinct k hk
  have h1 : a≠b := by intro h; exact hab (Sum.inl.inj (e.symm.injective h))
  have h2 : a≠c := by intro h; exact hac (Sum.inl.inj (e.symm.injective h))
  have h3 : b≠c := by intro h; exact hbc (Sum.inl.inj (e.symm.injective h))
  refine ⟨T,a,b,c,h1,h2,h3,relabel_strong _ e k (attach_strong k m _ (cyclic_strong k)),?_⟩
  unfold T
  rw [relabel_invert]
  have hset : ({a,b,c}:Finset V).image e = fullTri k m hk := by
    simp [a,b,c,fullTri,triSet]
  rw [hset,attach_flip]
  exact relabel_strong _ e k (attach_strong k m _ (flipped_strong k hk))

theorem even_tournament (D : Tour V) (p k : ℕ) (hp : 2≤p) (hpe : p%2=0)
    (hn : p+2≤Fintype.card V) (hk : 1≤k) (hnk : 2*k+1≤Fintype.card V) :
    ∃ L : List (Finset V), (∀ S ∈ L, S.card=p) ∧ (D.toDirected.execute L).strong k := by
  obtain ⟨T,a,b,c,hab,hac,hbc,hT,hT'⟩ := both_target_tours k hk hnk
  let S : Finset V := {a,b,c}
  let T' := T.invert S
  by_cases h : ∑ e, desiredFlip D.toDirected T.toDirected e=0
  · obtain ⟨L,hL,he⟩ := even_target_reachable D.toDirected T.toDirected p hp hpe hn (tour_compatible D T) h
    exact ⟨L,hL,he ▸ hT⟩
  · have h1 : ∑ e, desiredFlip D.toDirected T.toDirected e=1 := by
      generalize (∑ e, desiredFlip D.toDirected T.toDirected e)=z at h ⊢
      fin_cases z
      · exact (h rfl).elim
      · rfl
    have hpar : ∑ e, desiredFlip D.toDirected T'.toDirected e=0 := by
      unfold T'
      rw [desired_triangle]
      simp only [Pi.add_apply,sum_add_distrib,h1,S,triangle_parity a b c hab hac hbc]
      decide
    obtain ⟨L,hL,he⟩ := even_target_reachable D.toDirected T'.toDirected p hp hpe hn (tour_compatible D T') hpar
    exact ⟨L,hL,he ▸ hT'⟩

#print axioms Tour.toDirected
#print axioms Directed.strong
#print axioms tour_strong_directed
#print axioms tour_compatible
#print axioms tour_invert_directed
#print axioms toggleBit
#print axioms desired_triangle
#print axioms unit_sum
#print axioms triple_clique
#print axioms triangle_parity
#print axioms Tour.relabel
#print axioms relabel_strong
#print axioms relabel_invert
#print axioms both_target_tours
#print axioms even_tournament

end FixedInversion
