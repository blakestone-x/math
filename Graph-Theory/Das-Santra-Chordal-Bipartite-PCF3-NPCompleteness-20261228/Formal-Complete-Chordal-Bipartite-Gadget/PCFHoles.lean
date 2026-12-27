/- Actual induced long-cycle preservation for the nine-role PCF gadget.
Uses Mathlib cycleGraph(n+6), connectedness and degree 2, genuine induced embeddings.
Eliminate leaves, then a, y, z via nested/twin neighborhoods; project external clusters.
Integrated exact graph reduction, no complexity class or isolate processing formal claim. -/
import PCFGadget
import Mathlib.Combinatorics.SimpleGraph.Circulant
import Mathlib.Combinatorics.SimpleGraph.Connectivity.Connected
import Mathlib.Tactic

set_option linter.unusedSectionVars false
namespace PCFHoles
open SimpleGraph
variable {W : Type*} [Fintype W] (C : SimpleGraph W)

def TwoRegular : Prop :=
  ∀ v, ∃ a b, a≠b ∧ C.Adj v a ∧ C.Adj v b ∧ ∀ c,C.Adj v c → c=a ∨ c=b

theorem twoRegular_from_degree [DecidableRel C.Adj] (h : ∀ v, C.degree v=2) :
    TwoRegular C := by
  classical
  intro v
  have hc : (C.neighborFinset v).card=2 := h v
  obtain ⟨a,b,hab,he⟩ := Finset.card_eq_two.mp hc
  refine ⟨a,b,hab,?_,?_,?_⟩
  · have : a ∈ C.neighborFinset v := by rw [he]; simp
    simpa using this
  · have : b ∈ C.neighborFinset v := by rw [he]; simp
    simpa using this
  · intro c h
    have : c ∈ C.neighborFinset v := by simpa using h
    simpa [he] using this

theorem two_neighbors_exhaust (h : TwoRegular C) {v a b : W}
    (ha : C.Adj v a) (hb : C.Adj v b) (hab : a≠b) :
    ∀ c, C.Adj v c → c=a ∨ c=b := by
  obtain ⟨x,y,hxy,hx,hy,hall⟩ := h v
  intro c hc
  rcases hall a ha with h1|h1 <;> rcases hall b hb with h2|h2
  · exact (hab (h1.trans h2.symm)).elim
  · simpa [← h1,← h2] using hall c hc
  · rcases hall c hc with hh|hh
    · exact Or.inr (hh.trans h2.symm)
    · exact Or.inl (hh.trans h1.symm)
  · exact (hab (h1.trans h2.symm)).elim

theorem closed_along_walk {P : W → Prop} (h : ∀ ⦃x y⦄, C.Adj x y → P x → P y)
    {x y : W} (p : C.Walk x y) (hx : P x) : P y := by
  induction p with
  | nil => exact hx
  | cons e p ih => exact ih (h e hx)

theorem no_two_common_neighbors (h : TwoRegular C) (hconn : C.Connected)
    (hcard : 4 < Fintype.card W) {a b u v : W}
    (hab : a≠b) (huv : u≠v)
    (ha : C.Adj a u) (ha' : C.Adj a v) (hb : C.Adj b u) (hb' : C.Adj b v) : False := by
  classical
  let S : Finset W := {a,b,u,v}
  have hclosed : ∀ ⦃x y⦄, C.Adj x y → x ∈ S → y ∈ S := by
    intro x y he hx
    have hh : x=a ∨ x=b ∨ x=u ∨ x=v := by simpa [S] using hx
    rcases hh with rfl|rfl|rfl|rfl
    · rcases two_neighbors_exhaust C h ha ha' huv y he with rfl|rfl <;> simp [S]
    · rcases two_neighbors_exhaust C h hb hb' huv y he with rfl|rfl <;> simp [S]
    · rcases two_neighbors_exhaust C h (C.symm ha) (C.symm hb) hab y he with rfl|rfl <;> simp [S]
    · rcases two_neighbors_exhaust C h (C.symm ha') (C.symm hb') hab y he with rfl|rfl <;> simp [S]
  have hall : ∀ x, x∈S := by
    intro x
    obtain ⟨p⟩ := hconn.preconnected a x
    exact closed_along_walk C hclosed p (by simp [S])
  have he : S=Finset.univ := by ext x; simp [hall]
  have hc : S.card ≤ 4 := by
    dsimp [S]
    calc
      _ ≤ ({b,u,v} : Finset W).card+1 := Finset.card_insert_le _ _
      _ ≤ ({u,v} : Finset W).card+2 := by have := Finset.card_insert_le b ({u,v} : Finset W); omega
      _ ≤ 4 := by have := Finset.card_insert_le u ({v} : Finset W); simp at this; omega
  rw [he,Finset.card_univ] at hc
  omega

theorem no_nested_neighbor_vertices {X : Type*} (G : SimpleGraph X) (f : W ↪ X)
    (hadj : ∀ a b, C.Adj a b ↔ G.Adj (f a) (f b))
    (h : TwoRegular C) (hconn : C.Connected) (hcard : 4 < Fintype.card W)
    {a b : W} (hab : a≠b)
    (hnest : ∀ c, G.Adj (f a) (f c) → G.Adj (f b) (f c)) : False := by
  obtain ⟨u,v,huv,hu,hv,_⟩ := h a
  exact no_two_common_neighbors C h hconn hcard hab huv hu hv
    ((hadj b u).mpr (hnest u ((hadj a u).mp hu)))
    ((hadj b v).mpr (hnest v ((hadj a v).mp hv)))

theorem cycle_twoRegular (n : ℕ) : TwoRegular (cycleGraph (n+6)) := by
  apply twoRegular_from_degree
  intro v
  exact cycleGraph_degree_three_le (n := n+3)


open PCFGadget
open Role
variable {V : Type*} (H : SimpleGraph V)
variable (f : W ↪ V × Role)
variable (hadj : ∀ a b, C.Adj a b ↔ (gadget H).Adj (f a) (f b))
variable (h : TwoRegular C) (hconn : C.Connected) (hcard : 4 < Fintype.card W)

theorem leaf_neighbors {v u : V} {r k : Role}
    (hr : r=lx ∨ r=la ∨ r=ly) (he : (gadget H).Adj (v,r) (u,k)) :
    v=u ∧ ((r=lx ∧ k=x) ∨ (r=la ∧ k=a) ∨ (r=ly ∧ k=y)) := by
  rcases hr with rfl|rfl|rfl <;> cases k <;> simp_all [gadget,localEdge,external]

include H C hadj h in
theorem no_leaf_in_hole (w : W) :
    (f w).2 ≠ lx ∧ (f w).2 ≠ la ∧ (f w).2 ≠ ly := by
  have hn : ¬ ((f w).2=lx ∨ (f w).2=la ∨ (f w).2=ly) := by
    intro hr
    obtain ⟨p,q,hpq,hp,hq,_⟩ := h w
    have ep := leaf_neighbors H hr ((hadj w p).mp hp)
    have eq := leaf_neighbors H hr ((hadj w q).mp hq)
    have he : f p=f q := by
      apply Prod.ext (ep.1.symm.trans eq.1)
      rcases ep.2 with ⟨h1,h2⟩|⟨h1,h2⟩|⟨h1,h2⟩ <;>
      rcases eq.2 with ⟨h3,h4⟩|⟨h3,h4⟩|⟨h3,h4⟩ <;> simp_all
    exact hpq (f.injective he)
  exact ⟨fun e=>hn (Or.inl e),fun e=>hn (Or.inr (Or.inl e)),fun e=>hn (Or.inr (Or.inr e))⟩

theorem a_neighbors {v u : V} {k : Role} (hk : k≠la)
    (he : (gadget H).Adj (v,a) (u,k)) : v=u ∧ (k=y ∨ k=z) := by
  cases k <;> simp_all [gadget,localEdge,external]

theorem y_nested_z {v u : V} {k : Role} (hk : k≠ly)
    (he : (gadget H).Adj (v,y) (u,k)) : (gadget H).Adj (v,z) (u,k) := by
  cases k <;> simp_all [gadget,localEdge,external]

include H C f hadj h hconn hcard in
theorem no_a_in_hole (w : W) : (f w).2 ≠ a := by
  intro hw
  obtain ⟨p,q,hpq,hp,hq,_⟩ := h w
  have ep : (f w).1=(f p).1 ∧ ((f p).2=y ∨ (f p).2=z) := by
    apply a_neighbors H (no_leaf_in_hole C H f hadj h p).2.1
    have hh := (hadj w p).mp hp
    change (gadget H).Adj ((f w).1,(f w).2) ((f p).1,(f p).2) at hh
    rwa [hw] at hh
  have eq : (f w).1=(f q).1 ∧ ((f q).2=y ∨ (f q).2=z) := by
    apply a_neighbors H (no_leaf_in_hole C H f hadj h q).2.1
    have hh := (hadj w q).mp hq
    change (gadget H).Adj ((f w).1,(f w).2) ((f q).1,(f q).2) at hh
    rwa [hw] at hh
  have hsame : (f p).1=(f q).1 := ep.1.symm.trans eq.1
  have hdiff : (f p).2≠(f q).2 := fun he => hpq (f.injective (Prod.ext hsame he))
  rcases ep.2 with hy|hz <;> rcases eq.2 with hy'|hz'
  · exact hdiff (hy.trans hy'.symm)
  · apply no_nested_neighbor_vertices C (gadget H) f hadj h hconn hcard hpq
    intro c hc
    have hh : (gadget H).Adj ((f p).1,y) ((f c).1,(f c).2) := by
      change (gadget H).Adj ((f p).1,(f p).2) ((f c).1,(f c).2) at hc
      rwa [hy] at hc
    have he := y_nested_z H (no_leaf_in_hole C H f hadj h c).2.2 hh
    change (gadget H).Adj ((f q).1,(f q).2) ((f c).1,(f c).2)
    rw [hz']
    simpa [hsame] using he
  · apply no_nested_neighbor_vertices C (gadget H) f hadj h hconn hcard hpq.symm
    intro c hc
    have hh : (gadget H).Adj ((f q).1,y) ((f c).1,(f c).2) := by
      change (gadget H).Adj ((f q).1,(f q).2) ((f c).1,(f c).2) at hc
      rwa [hy'] at hc
    have he := y_nested_z H (no_leaf_in_hole C H f hadj h c).2.2 hh
    change (gadget H).Adj ((f p).1,(f p).2) ((f c).1,(f c).2)
    rw [hz]
    simpa [← hsame] using he
  · exact hdiff (hz.trans hz'.symm)

theorem y_neighbors {v u : V} {k : Role} (ha : k≠a) (hl : k≠ly)
    (he : (gadget H).Adj (v,y) (u,k)) : v=u ∧ (k=b ∨ k=b') := by
  cases k <;> simp_all [gadget,localEdge,external]

include H C f hadj h hconn hcard in
theorem no_y_in_hole (w : W) : (f w).2 ≠ y := by
  intro hw
  obtain ⟨p,q,hpq,hp,hq,_⟩ := h w
  have ep : (f w).1=(f p).1 ∧ ((f p).2=b ∨ (f p).2=b') := by
    apply y_neighbors H (no_a_in_hole C H f hadj h hconn hcard p)
      (no_leaf_in_hole C H f hadj h p).2.2
    have hh := (hadj w p).mp hp
    change (gadget H).Adj ((f w).1,(f w).2) ((f p).1,(f p).2) at hh
    rwa [hw] at hh
  have eq : (f w).1=(f q).1 ∧ ((f q).2=b ∨ (f q).2=b') := by
    apply y_neighbors H (no_a_in_hole C H f hadj h hconn hcard q)
      (no_leaf_in_hole C H f hadj h q).2.2
    have hh := (hadj w q).mp hq
    change (gadget H).Adj ((f w).1,(f w).2) ((f q).1,(f q).2) at hh
    rwa [hw] at hh
  have hsame : (f p).1=(f q).1 := ep.1.symm.trans eq.1
  have hdiff : (f p).2≠(f q).2 := fun he => hpq (f.injective (Prod.ext hsame he))
  rcases ep.2 with hb|hb <;> rcases eq.2 with hb'|hb'
  · exact hdiff (hb.trans hb'.symm)
  · apply no_nested_neighbor_vertices C (gadget H) f hadj h hconn hcard hpq
    intro c hc
    change (gadget H).Adj ((f p).1,(f p).2) (f c) at hc
    rw [hb] at hc
    have hh := (baseline_neighborhood H (f p).1 (f c)).mp hc
    change (gadget H).Adj ((f q).1,(f q).2) (f c)
    rwa [hsame,← hb'] at hh
  · apply no_nested_neighbor_vertices C (gadget H) f hadj h hconn hcard hpq
    intro c hc
    change (gadget H).Adj ((f p).1,(f p).2) (f c) at hc
    rw [hb] at hc
    have hh := (baseline_neighborhood H (f p).1 (f c)).mpr hc
    change (gadget H).Adj ((f q).1,(f q).2) (f c)
    rwa [hsame,← hb'] at hh
  · exact hdiff (hb.trans hb'.symm)

theorem z_neighbors {v u : V} {k : Role} (ha : k≠a)
    (he : (gadget H).Adj (v,z) (u,k)) : v=u ∧ external k := by
  cases k <;> simp_all [gadget,localEdge,external]

theorem external_nested_restricted {v u : V} {r k t : Role}
    (hr : external r) (hk : external k) (ht : external t ∨ t=z)
    (he : (gadget H).Adj (v,r) (u,t)) : (gadget H).Adj (v,k) (u,t) := by
  have hr' : r=b ∨ r=b' ∨ r=x := by cases r <;> simp_all [external]
  have hk' : k=b ∨ k=b' ∨ k=x := by cases k <;> simp_all [external]
  rcases hr' with rfl|rfl|rfl <;> rcases hk' with rfl|rfl|rfl <;>
    cases t <;> simp_all [gadget,localEdge,external]

include H C f hadj h hconn hcard in
theorem external_or_z_in_hole (w : W) : external (f w).2 ∨ (f w).2=z := by
  have h1 := no_leaf_in_hole C H f hadj h w
  have h2 := no_a_in_hole C H f hadj h hconn hcard w
  have h3 := no_y_in_hole C H f hadj h hconn hcard w
  generalize he : (f w).2 = r at *
  cases r <;> simp_all [external]

include H C f hadj h hconn hcard in
theorem no_z_in_hole (w : W) : (f w).2 ≠ z := by
  intro hw
  obtain ⟨p,q,hpq,hp,hq,_⟩ := h w
  have ep : (f w).1=(f p).1 ∧ external (f p).2 := by
    apply z_neighbors H (no_a_in_hole C H f hadj h hconn hcard p)
    have hh := (hadj w p).mp hp
    change (gadget H).Adj ((f w).1,(f w).2) ((f p).1,(f p).2) at hh
    rwa [hw] at hh
  have eq : (f w).1=(f q).1 ∧ external (f q).2 := by
    apply z_neighbors H (no_a_in_hole C H f hadj h hconn hcard q)
    have hh := (hadj w q).mp hq
    change (gadget H).Adj ((f w).1,(f w).2) ((f q).1,(f q).2) at hh
    rwa [hw] at hh
  have hsame := ep.1.symm.trans eq.1
  apply no_nested_neighbor_vertices C (gadget H) f hadj h hconn hcard hpq
  intro c hc
  have hh := external_nested_restricted H ep.2 eq.2 (external_or_z_in_hole C H f hadj h hconn hcard c) hc
  change (gadget H).Adj ((f p).1,(f q).2) (f c) at hh
  change (gadget H).Adj ((f q).1,(f q).2) (f c)
  rwa [hsame] at hh

include H C f hadj h hconn hcard in
theorem external_in_hole (w : W) : external (f w).2 :=
  (external_or_z_in_hole C H f hadj h hconn hcard w).resolve_right
    (no_z_in_hole C H f hadj h hconn hcard w)

include H C f hadj h hconn hcard in
theorem projected_injective : Function.Injective (fun w => (f w).1) := by
  intro p q he
  by_contra hpq
  apply no_nested_neighbor_vertices C (gadget H) f hadj h hconn hcard hpq
  intro c hc
  have hh := external_nested_restricted H (external_in_hole C H f hadj h hconn hcard p)
    (external_in_hole C H f hadj h hconn hcard q)
    (Or.inl (external_in_hole C H f hadj h hconn hcard c)) hc
  change (gadget H).Adj ((f p).1,(f q).2) (f c) at hh
  change (gadget H).Adj ((f q).1,(f q).2) (f c)
  change (f p).1=(f q).1 at he
  rwa [he] at hh

theorem external_adj_iff {v u : V} {r k : Role} (hr : external r) (hk : external k) :
    (gadget H).Adj (v,r) (u,k) ↔ H.Adj v u := by
  have hr' : r=b ∨ r=b' ∨ r=x := by cases r <;> simp_all [external]
  have hk' : k=b ∨ k=b' ∨ k=x := by cases k <;> simp_all [external]
  rcases hr' with rfl|rfl|rfl <;> rcases hk' with rfl|rfl|rfl <;>
    simp [gadget,external,localEdge]

include H C f hadj h hconn hcard in
theorem project_induced_hole :
    ∃ g : W ↪ V, ∀ a b, C.Adj a b ↔ H.Adj (g a) (g b) := by
  refine ⟨⟨fun w => (f w).1, projected_injective C H f hadj h hconn hcard⟩,?_⟩
  intro a b
  exact (hadj a b).trans (external_adj_iff H
    (external_in_hole C H f hadj h hconn hcard a)
    (external_in_hole C H f hadj h hconn hcard b))

def NoLongInducedCycle {X : Type*} (G : SimpleGraph X) : Prop :=
  ∀ n (f : Fin (n+6) ↪ X), ¬ ∀ a b, (cycleGraph (n+6)).Adj a b ↔ G.Adj (f a) (f b)

theorem gadget_preserves_no_long_induced_cycle (hH : NoLongInducedCycle H) :
    NoLongInducedCycle (gadget H) := by
  intro n f hf
  have hc : (cycleGraph (n+6)).Connected := cycleGraph_connected (n := n+5)
  have hcard : 4 < Fintype.card (Fin (n+6)) := by simp
  obtain ⟨g,hg⟩ := project_induced_hole (cycleGraph (n+6)) H f hf (cycle_twoRegular n) hc hcard
  exact hH n g hg


theorem complete_chordal_bipartite_gadget_reduction (hH : NoLongInducedCycle H)
    (hno : ∀ v,∃ u,H.Adj v u) (side : V → Bool)
    (hside : ∀ ⦃v u⦄, H.Adj v u → side v ≠ side u) :
    NoLongInducedCycle (gadget H) ∧
    (∃ bside : V × Role → Bool, ∀ ⦃v u⦄, (gadget H).Adj v u → bside v ≠ bside u) ∧
    ((∃ col : V × Role → Fin 3, PCF (gadget H) col) ↔ ∃ D : V → Prop, ED H D) ∧
    PCF (gadget H) (color4 side) ∧
    (Nonempty V → ¬ ∃ col : V × Role → Fin 2, PCF (gadget H) col) := by
  refine ⟨gadget_preserves_no_long_induced_cycle H hH,gadget_bipartite H side hside,
    pcf_three_iff_ed H hno side hside,universal_pcf4 H side hside,?_⟩
  intro hn
  letI : Nonempty V := hn
  rintro ⟨col,hc⟩
  exact no_pcf_two H col hc

end PCFHoles

#print axioms PCFHoles.TwoRegular
#print axioms PCFHoles.twoRegular_from_degree
#print axioms PCFHoles.two_neighbors_exhaust
#print axioms PCFHoles.closed_along_walk
#print axioms PCFHoles.no_two_common_neighbors
#print axioms PCFHoles.no_nested_neighbor_vertices
#print axioms PCFHoles.cycle_twoRegular
#print axioms PCFHoles.leaf_neighbors
#print axioms PCFHoles.no_leaf_in_hole
#print axioms PCFHoles.a_neighbors
#print axioms PCFHoles.y_nested_z
#print axioms PCFHoles.no_a_in_hole
#print axioms PCFHoles.y_neighbors
#print axioms PCFHoles.no_y_in_hole
#print axioms PCFHoles.z_neighbors
#print axioms PCFHoles.external_nested_restricted
#print axioms PCFHoles.external_or_z_in_hole
#print axioms PCFHoles.no_z_in_hole
#print axioms PCFHoles.external_in_hole
#print axioms PCFHoles.projected_injective
#print axioms PCFHoles.external_adj_iff
#print axioms PCFHoles.project_induced_hole
#print axioms PCFHoles.NoLongInducedCycle
#print axioms PCFHoles.gadget_preserves_no_long_induced_cycle
#print axioms PCFHoles.complete_chordal_bipartite_gadget_reduction
