/- Triangle-path halfspaces: actual simple walks, boundary matching/cliques,
unique edge-determined residual candidate, all-seed search, and sharp tree count.
Elaroussi–Nourine–Vilmin MFCS 2024 Open Problem 34;
prior Dourado–Sampaio convexity characterization credited in manuscript.
Algorithm runtime, disconnected patch and partial-cube quotient not formalized. -/
import Mathlib.Combinatorics.SimpleGraph.Acyclic
import Mathlib.Combinatorics.SimpleGraph.Metric
import Mathlib.Combinatorics.SimpleGraph.Walk.Maps
import Mathlib.Combinatorics.SimpleGraph.Connectivity.Connected
import Mathlib.Tactic

namespace TriangleHalfspace
open SimpleGraph
variable {V : Type*} (G : SimpleGraph V)

def TrianglePath {u v : V} (p : G.Walk u v) : Prop :=
  p.IsPath ∧ ∀ i j : ℕ, i+2<j → j≤p.length → ¬ G.Adj (p.getVert i) (p.getVert j)

def TConvex (S : Set V) : Prop :=
  ∀ ⦃u v⦄ (p : G.Walk u v), u∈S → v∈S → TrianglePath G p →
    ∀ x∈p.support,x∈S

def THalfspace (S : Set V) : Prop := TConvex G S ∧ TConvex G Sᶜ

theorem shortest_no_long_chord {u v : V} (p : G.Walk u v) (hp : p.length=G.dist u v)
    (i j : ℕ) (hij : i+1<j) (hj : j≤p.length) :
    ¬ G.Adj (p.getVert i) (p.getVert j) := by
  intro he
  let q := (p.take i).append ((Walk.cons he (p.drop j)))
  have hq : q.length = i+1+(p.length-j) := by
    simp [q, min_eq_left (by omega : i≤p.length)]; omega
  have hd := G.dist_le q
  omega

theorem shortest_triangle {u v : V} (p : G.Walk u v) (hp : p.length=G.dist u v) :
    TrianglePath G p :=
  ⟨p.isPath_of_length_eq_dist hp,fun i j hij hj => shortest_no_long_chord G p hp i j (by omega) hj⟩

theorem convex_preconnected (S : Set V) (hS : TConvex G S) (hG : G.Connected) :
    (G.induce S).Preconnected := by
  intro a b
  obtain ⟨p,hp⟩ := hG.exists_walk_length_eq_dist a.1 b.1
  have hall := hS p a.property b.property (shortest_triangle G p hp)
  exact ⟨p.induce S hall⟩

def MatchingCut (S : Set V) : Prop :=
  ∀ u v w, G.Adj u v → G.Adj u w → (u∈S ↔ v∉S) → (u∈S ↔ w∉S) → v=w

def Boundary (S : Set V) (u : V) : Prop := u∈S ∧ ∃ v∉S,G.Adj u v

def BoundaryClique (S : Set V) : Prop :=
  ∀ u v, Boundary G S u → Boundary G S v → u≠v → G.Adj u v

theorem two_edge_triangle {u v w : V} (h1 : G.Adj u v) (h2 : G.Adj v w) (hne : u≠w) :
    TrianglePath G (Walk.cons h1 (Walk.cons h2 Walk.nil)) := by
  constructor
  · simp [Walk.isPath_def, G.ne_of_adj h1,G.ne_of_adj h2,hne]
  · intro i j hi hj
    simp at hj
    omega

theorem halfspace_matching (S : Set V) (hS : THalfspace G S) : MatchingCut G S := by
  classical
  intro u v w huv huw hv hw
  by_contra hne
  let p : G.Walk v w := .cons (G.symm huv) (.cons huw .nil)
  have ht := two_edge_triangle G (G.symm huv) huw hne
  by_cases hu : u∈S
  · have hv' : v∈Sᶜ := (hv.mp hu)
    have hw' : w∈Sᶜ := (hw.mp hu)
    have hh := hS.2 p hv' hw' ht u (by simp [p])
    exact hh hu
  · have hv' : v∈S := by by_contra! h; exact hu (hv.mpr h)
    have hw' : w∈S := by by_contra! h; exact hu (hw.mpr h)
    exact hu (hS.1 p hv' hw' ht u (by simp [p]))

theorem matchingCut_compl (S : Set V) : MatchingCut G S ↔ MatchingCut G Sᶜ := by
  classical
  unfold MatchingCut
  constructor <;> intro h u v w ha hb h1 h2 <;> apply h u v w ha hb <;> simp only [Set.mem_compl_iff] at * <;> tauto

theorem boundary_clique_compl_iff (S : Set V) : BoundaryClique G Sᶜᶜ ↔ BoundaryClique G S := by simp


theorem induced_shortest_triangle (S : Set V) {u v : S} (p : (G.induce S).Walk u v)
    (hp : p.length=(G.induce S).dist u v) :
    TrianglePath G (p.map ((Embedding.induce S : G.induce S ↪g G).toHom)) := by
  refine ⟨Walk.map_isPath_of_injective Subtype.val_injective (p.isPath_of_length_eq_dist hp),?_⟩
  intro i j hij hj he
  simp only [Walk.length_map] at hj
  simp only [Walk.getVert_map] at he
  exact shortest_no_long_chord (G.induce S) p hp i j (by omega) hj he

theorem halfspace_boundary_clique (S : Set V) (hS : THalfspace G S) (hG : G.Connected) :
    BoundaryClique G S := by
  classical
  rintro u v ⟨hu,x,hx,hux⟩ ⟨hv,y,hy,hvy⟩ hne
  by_contra hn
  let R : Set V := Sᶜ ∪ {u,v}
  let u' : R := ⟨u,Or.inr (by simp)⟩
  let v' : R := ⟨v,Or.inr (by simp)⟩
  let x' : R := ⟨x,Or.inl hx⟩
  let y' : R := ⟨y,Or.inl hy⟩
  have hr : (G.induce Sᶜ).Reachable ⟨x,hx⟩ ⟨y,hy⟩ :=
    convex_preconnected G Sᶜ hS.2 hG _ _
  have hsub : Sᶜ ⊆ R := Set.subset_union_left
  have hm : (G.induce R).Reachable x' y' := hr.map (G.induceHomOfLE hsub).toHom
  have he1 : (G.induce R).Adj u' x' := hux
  have he2 : (G.induce R).Adj y' v' := G.symm hvy
  have hreach := he1.reachable.trans (hm.trans he2.reachable)
  obtain ⟨p,hp⟩ := hreach.exists_walk_length_eq_dist
  have hne' : u' ≠ v' := fun h => hne (congrArg Subtype.val h)
  have hna : ¬ (G.induce R).Adj u' v' := hn
  have hlen : 1 < p.length := by rw [hp]; exact hreach.one_lt_dist_of_ne_of_not_adj hne' hna
  have hpath := p.isPath_of_length_eq_dist hp
  have h1u : p.getVert 1 ≠ u' := by
    intro he
    have h := hpath.getVert_injOn (show 1≤p.length by omega) (show 0≤p.length by omega)
      (by simpa using he)
    omega
  have h1v : p.getVert 1 ≠ v' := by
    intro he
    have h := hpath.getVert_injOn (show 1≤p.length by omega) (show p.length≤p.length by rfl)
      (by simpa using he)
    omega
  have hinside : (p.getVert 1).1 ∈ S := hS.1 _ hu hv (induced_shortest_triangle G R p hp) _
    (by simpa only [Walk.getVert_map] using (p.map ((Embedding.induce R : G.induce R ↪g G).toHom)).getVert_mem_support 1)
  have hm1 := (p.getVert 1).property
  rcases hm1 with h|h
  · exact h hinside
  · rcases h with h|h
    · exact h1u (Subtype.ext h)
    · exact h1v (Subtype.ext h)

theorem halfspace_boundary_cliques (S : Set V) (hS : THalfspace G S) (hG : G.Connected) :
    BoundaryClique G S ∧ BoundaryClique G Sᶜ := by
  refine ⟨halfspace_boundary_clique G S hS hG,?_⟩
  apply halfspace_boundary_clique G Sᶜ _ hG
  exact ⟨hS.2,by simpa using hS.1⟩


theorem matching_clique_convex (S : Set V) (hm : MatchingCut G S) (hc : BoundaryClique G S) :
    TConvex G S := by
  classical
  intro u v p hu hv ht x hx
  by_contra hx'
  obtain ⟨i,hi,hil⟩ := Walk.mem_support_iff_exists_getVert.mp hx
  have hex : ∃ j : ℕ, j≤p.length ∧ p.getVert j∉S := ⟨i,hil,hi ▸ hx'⟩
  let j := Nat.find hex
  have hj : j≤p.length ∧ p.getVert j∉S := Nat.find_spec hex
  have hjpos : 0<j := by
    by_contra! hh
    have he : j=0 := by omega
    exact hj.2 (by simpa [he] using hu)
  have hbefore : p.getVert (j-1)∈S := by
    by_contra hn
    have hh := Nat.find_min' hex ⟨show j-1≤p.length by omega,hn⟩
    omega
  have hreturn : ∃ k : ℕ, j<k ∧ k≤p.length ∧ p.getVert k∈S := by
    refine ⟨p.length,?_,le_rfl,by simpa using hv⟩
    by_contra! hh
    have he : j=p.length := by omega
    exact hj.2 (by simpa [he] using hv)
  let k := Nat.find hreturn
  have hk : j<k ∧ k≤p.length ∧ p.getVert k∈S := Nat.find_spec hreturn
  have hkbefore : p.getVert (k-1)∉S := by
    by_cases he : k-1=j
    · simpa [he] using hj.2
    · intro hs
      have hh := Nat.find_min' hreturn ⟨show j<k-1 by omega,show k-1≤p.length by omega,hs⟩
      omega
  have he1 : G.Adj (p.getVert (j-1)) (p.getVert j) := by
    have hh := p.adj_getVert_succ (show j-1<p.length by omega)
    rwa [show j-1+1=j by omega] at hh
  have he2 : G.Adj (p.getVert (k-1)) (p.getVert k) := by
    have hh := p.adj_getVert_succ (show k-1<p.length by omega)
    rwa [show k-1+1=k by omega] at hh
  have hgap : j+1<k := by
    by_contra! hh
    have he : k-1=j := by omega
    have he2' : G.Adj (p.getVert j) (p.getVert k) := by simpa [he] using he2
    have heq := hm (p.getVert j) (p.getVert (j-1)) (p.getVert k) (G.symm he1) he2'
      (by tauto) (by tauto)
    have hiq := ht.1.getVert_injOn (show j-1≤p.length by omega) (show k≤p.length from hk.2.1) heq
    omega
  have hb1 : Boundary G S (p.getVert (j-1)) := ⟨hbefore,p.getVert j,hj.2,he1⟩
  have hb2 : Boundary G S (p.getVert k) := ⟨hk.2.2,p.getVert (k-1),hkbefore,G.symm he2⟩
  have hne : p.getVert (j-1)≠p.getVert k := by
    intro he
    have hh := ht.1.getVert_injOn (show j-1≤p.length by omega) (show k≤p.length from hk.2.1) he
    omega
  exact ht.2 (j-1) k (by omega) hk.2.1 (hc _ _ hb1 hb2 hne)

theorem matching_cliques_halfspace (S : Set V) (hm : MatchingCut G S)
    (hc : BoundaryClique G S) (hc' : BoundaryClique G Sᶜ) : THalfspace G S :=
  ⟨matching_clique_convex G S hm hc,
    matching_clique_convex G Sᶜ ((matchingCut_compl G S).mp hm) hc'⟩

theorem halfspace_iff_boundary (S : Set V) (hG : G.Connected) :
    THalfspace G S ↔ MatchingCut G S ∧ BoundaryClique G S ∧ BoundaryClique G Sᶜ := by
  constructor
  · intro hS
    exact ⟨halfspace_matching G S hS,halfspace_boundary_cliques G S hS hG⟩
  · rintro ⟨hm,hc,hc'⟩
    exact matching_cliques_halfspace G S hm hc hc'


def Cross (S : Set V) (u v : V) : Prop := G.Adj u v ∧ (u∈S ↔ v∉S)

def forcedSide (a b : V) : Set V := {x | (x=a ∨ G.Adj a x) ∧ x≠b}

def forcedCut (a b u v : V) : Prop :=
  G.Adj u v ∧ ((u∈forcedSide G a b ∧ v∈forcedSide G b a) ∨
    (v∈forcedSide G a b ∧ u∈forcedSide G b a))

theorem forcedSide_subset (S : Set V) (hm : MatchingCut G S) {a b : V}
    (ha : a∈S) (hb : b∉S) (he : G.Adj a b) : forcedSide G a b ⊆ S := by
  classical
  rintro x ⟨hx,hxb⟩
  rcases hx with rfl|hx
  · exact ha
  · by_contra h
    have heq := hm a x b hx he (by tauto) (by tauto)
    exact hxb heq

theorem boundary_subset_forced (S : Set V) (hc : BoundaryClique G S) {a b : V}
    (ha : a∈S) (hb : b∉S) (he : G.Adj a b) :
    ∀ u, Boundary G S u → u∈forcedSide G a b := by
  classical
  intro u hu
  refine ⟨?_,fun h => hb (h ▸ hu.1)⟩
  by_cases h : u=a
  · exact Or.inl h
  · exact Or.inr (hc a u ⟨ha,b,hb,he⟩ hu (Ne.symm h))

theorem crossing_forced (S : Set V) (hm : MatchingCut G S)
    (hc : BoundaryClique G S) (hc' : BoundaryClique G Sᶜ)
    {a b : V} (ha : a∈S) (hb : b∉S) (he : G.Adj a b) :
    ∀ u v, Cross G S u v ↔ forcedCut G a b u v := by
  classical
  have hp := forcedSide_subset G S hm ha hb he
  have hq : forcedSide G b a ⊆ Sᶜ := forcedSide_subset G Sᶜ
    ((matchingCut_compl G S).mp hm) hb (by simpa using ha) (G.symm he)
  have hp' := boundary_subset_forced G S hc ha hb he
  have hq' := boundary_subset_forced G Sᶜ hc' hb (by simpa using ha) (G.symm he)
  intro u v
  constructor
  · rintro ⟨huv,hcut⟩
    refine ⟨huv,?_⟩
    by_cases hu : u∈S
    · have hv := hcut.mp hu
      exact Or.inl ⟨hp' u ⟨hu,v,hv,huv⟩,hq' v ⟨hv,u,by simpa using hu,G.symm huv⟩⟩
    · have hv : v∈S := by tauto
      exact Or.inr ⟨hp' v ⟨hv,u,hu,G.symm huv⟩,hq' u ⟨hu,v,by simpa using hv,huv⟩⟩
  · rintro ⟨huv,hc'⟩
    refine ⟨huv,?_⟩
    rcases hc' with ⟨hu,hv⟩|⟨hv,hu⟩
    · have ha := hp hu
      have hb := hq hv
      exact ⟨fun _ => hb,fun _ => ha⟩
    · have ha := hp hv
      have hb := hq hu
      change u∉S at hb
      tauto

theorem cut_agreement_along_walk (S T : Set V)
    (he : ∀ u v, Cross G S u v ↔ Cross G T u v)
    {u v : V} (p : G.Walk u v) (hu : u∈S ↔ u∈T) :
    v∈S ↔ v∈T := by
  classical
  induction p with
  | nil => exact hu
  | @cons x y z h p ih =>
    apply ih
    have hh := he x y
    simp only [Cross,h,true_and] at hh
    tauto

theorem unique_oriented_halfspace (S T : Set V) (hG : G.Connected)
    (hS : THalfspace G S) (hT : THalfspace G T) {a b : V}
    (haS : a∈S) (hbS : b∉S) (haT : a∈T) (hbT : b∉T) (he : G.Adj a b) :
    S=T := by
  obtain ⟨h1,h2,h3⟩ := (halfspace_iff_boundary G S hG).mp hS
  obtain ⟨h1',h2',h3'⟩ := (halfspace_iff_boundary G T hG).mp hT
  have hf := crossing_forced G S h1 h2 h3 haS hbS he
  have hf' := crossing_forced G T h1' h2' h3' haT hbT he
  have heq : ∀ u v,Cross G S u v ↔ Cross G T u v :=
    fun u v => (hf u v).trans (hf' u v).symm
  ext x
  obtain ⟨p⟩ := hG.preconnected a x
  exact cut_agreement_along_walk G S T heq p ⟨fun _ => haT,fun _=>haS⟩

theorem complement_halfspace (S : Set V) (h : THalfspace G S) : THalfspace G Sᶜ :=
  ⟨h.2,by simpa using h.1⟩

theorem unique_unordered_halfspace (S T : Set V) (hG : G.Connected)
    (hS : THalfspace G S) (hT : THalfspace G T) {a b : V}
    (ha : Cross G S a b) (hb : Cross G T a b) : S=T ∨ S=Tᶜ := by
  classical
  by_cases hs : a∈S <;> by_cases ht : a∈T
  · exact Or.inl (unique_oriented_halfspace G S T hG hS hT hs (ha.2.mp hs) ht (hb.2.mp ht) ha.1)
  · have ht' : b∈T := by have hh := hb.2; tauto
    exact Or.inr (unique_oriented_halfspace G S Tᶜ hG hS (complement_halfspace G T hT)
      hs (ha.2.mp hs) ht (by simpa using ht') ha.1)
  · have hs' : b∈S := by have hh := ha.2; tauto
    have he := unique_oriented_halfspace G Sᶜ T hG (complement_halfspace G S hS) hT
      hs (by simpa using hs') ht (hb.2.mp ht) ha.1
    exact Or.inr (by rw [← he]; simp)
  · have hs' : b∈S := by have hh := ha.2; tauto
    have ht' : b∈T := by have hh := hb.2; tauto
    exact Or.inl (unique_oriented_halfspace G S T hG hS hT hs' hs ht' ht (G.symm ha.1))


def residual (a b : V) : SimpleGraph V where
  Adj u v := G.Adj u v ∧ ¬ forcedCut G a b u v
  symm := by
    intro u v h
    refine ⟨G.symm h.1,?_⟩
    intro hc
    exact h.2 ⟨G.symm hc.1,hc.2.symm⟩
  loopless := ⟨by intro u h; exact G.irrefl h.1⟩

theorem walk_stays {R : SimpleGraph V} (S : Set V)
    (hc : ∀ ⦃u v⦄, R.Adj u v → (u∈S ↔ v∈S))
    {u v : V} (p : R.Walk u v) (hu : u∈S) : v∈S := by
  induction p with
  | nil => exact hu
  | cons h p ih => exact ih ((hc h).mp hu)

theorem valid_halfspace_residual_component (S : Set V) (hG : G.Connected)
    (hS : THalfspace G S) {a b : V} (ha : a∈S) (hb : b∉S) (he : G.Adj a b) :
    S = {x | (residual G a b).Reachable a x} := by
  classical
  obtain ⟨hm,hc,hc'⟩ := (halfspace_iff_boundary G S hG).mp hS
  have hcut := crossing_forced G S hm hc hc' ha hb he
  have hlocal : ∀ ⦃u v⦄, (residual G a b).Adj u v → (u∈S ↔ v∈S) := by
    intro u v h
    have hn : ¬ (u∈S ↔ v∉S) := by
      intro hh
      exact h.2 ((hcut u v).mp ⟨h.1,hh⟩)
    tauto
  let f : G.induce S →g residual G a b :=
    ⟨Subtype.val, by
      intro u v h
      refine ⟨h,?_⟩
      intro hc
      have hy := ((hcut u.1 v.1).mpr hc).2.mp u.property
      exact hy v.property⟩
  ext x
  constructor
  · intro hx
    have hh := convex_preconnected G S hS.1 hG ⟨a,ha⟩ ⟨x,hx⟩
    exact hh.map f
  · rintro ⟨p⟩
    exact walk_stays S hlocal p ha


def candidate (a b : V) : Set V := {x | (residual G a b).Reachable a x}

theorem forcedSide_residual_reachable {a b : V} (he : G.Adj a b)
    (hdis : Disjoint (forcedSide G a b) (forcedSide G b a)) :
    forcedSide G a b ⊆ candidate G a b := by
  classical
  intro x hx
  have ha : a∈forcedSide G a b := ⟨Or.inl rfl,G.ne_of_adj he⟩
  rcases hx.1 with rfl|hax
  · exact Reachable.rfl
  · have hnot : ¬ forcedCut G a b a x := by
      rintro ⟨_,h|h⟩
      · exact Set.disjoint_left.mp hdis hx h.2
      · exact Set.disjoint_left.mp hdis ha h.2
    exact Adj.reachable (show (residual G a b).Adj a x from ⟨hax,hnot⟩)

theorem residual_symm_ab (a b : V) : residual G a b = residual G b a := by
  ext u v
  change (G.Adj u v ∧ ¬ forcedCut G a b u v) ↔
    (G.Adj u v ∧ ¬ forcedCut G b a u v)
  unfold forcedCut
  tauto

theorem candidate_forced_cut_exact {a b : V} (he : G.Adj a b)
    (hdis : Disjoint (forcedSide G a b) (forcedSide G b a))
    (hsep : ¬ (residual G a b).Reachable a b) :
    ∀ u v,Cross G (candidate G a b) u v ↔ forcedCut G a b u v := by
  classical
  have hp := forcedSide_residual_reachable G he hdis
  have hq' := forcedSide_residual_reachable G (G.symm he) hdis.symm
  have hq : forcedSide G b a ⊆ (candidate G a b)ᶜ := by
    intro x hx hax
    have hbx := hq' hx
    change (residual G b a).Reachable b x at hbx
    rw [← residual_symm_ab G a b] at hbx
    exact hsep (hax.trans hbx.symm)
  intro u v
  constructor
  · rintro ⟨heuv,hcross⟩
    by_contra hn
    have hres : (residual G a b).Adj u v := ⟨heuv,hn⟩
    have heq : u∈candidate G a b ↔ v∈candidate G a b := by
      exact ⟨fun hu => hu.trans hres.reachable,fun hv => hv.trans hres.reachable.symm⟩
    tauto
  · rintro ⟨heuv,h|h⟩
    · exact ⟨heuv,fun _=>hq h.2,fun _=>hp h.1⟩
    · have hu := hq h.2
      have hv := hp h.1
      change u∉candidate G a b at hu
      exact ⟨heuv,by tauto⟩

theorem halfspace_candidate_exact {a b : V} (he : G.Adj a b) (hG : G.Connected) :
    (∃ S : Set V,THalfspace G S ∧ a∈S ∧ b∉S) ↔
    Disjoint (forcedSide G a b) (forcedSide G b a) ∧
      ¬ (residual G a b).Reachable a b ∧ MatchingCut G (candidate G a b) ∧
      BoundaryClique G (candidate G a b) ∧ BoundaryClique G (candidate G a b)ᶜ := by
  constructor
  · rintro ⟨S,hS,ha,hb⟩
    obtain ⟨hm,hc,hc'⟩ := (halfspace_iff_boundary G S hG).mp hS
    have hp := forcedSide_subset G S hm ha hb he
    have hq := forcedSide_subset G Sᶜ ((matchingCut_compl G S).mp hm) hb (by simpa using ha) (G.symm he)
    have heq := valid_halfspace_residual_component G S hG hS ha hb he
    change S=candidate G a b at heq
    exact ⟨Set.disjoint_left.mpr (fun x hx hy => hq hy (hp hx)),
      fun h => hb (heq ▸ h),by simpa [← heq] using hm,
      by simpa [← heq] using hc,by simpa [← heq] using hc'⟩
  · rintro ⟨_,hsep,hm,hc,hc'⟩
    exact ⟨candidate G a b,matching_cliques_halfspace G _ hm hc hc',Reachable.rfl,hsep⟩


theorem connected_cross_exists (S : Set V) (hconn : G.Connected)
    (ha : S.Nonempty) (hb : Sᶜ.Nonempty) :
    ∃ a b, Cross G S a b := by
  classical
  by_contra! h
  have he : ∀ ⦃u v⦄, G.Adj u v → (u∈S ↔ v∈S) := by
    intro u v huv
    have hn : ¬ (u∈S ↔ v∉S) := fun hh => h u v ⟨huv,hh⟩
    tauto
  obtain ⟨a,ha⟩ := ha
  obtain ⟨b,hb⟩ := hb
  obtain ⟨p⟩ := hconn.preconnected a b
  exact hb (walk_stays S he p ha)

theorem cross_symm (S : Set V) {a b : V} (h : Cross G S a b) : Cross G S b a := by
  classical
  refine ⟨G.symm h.1,?_⟩
  have hh := h.2
  tauto

theorem halfspace_family_card_bound [Fintype V] {I : Type*} [Fintype I]
    (S : I → Set V) (hG : G.Connected) (hS : ∀ i,THalfspace G (S i))
    (hne : ∀ i,(S i).Nonempty ∧ (S i)ᶜ.Nonempty)
    (hdist : ∀ i j,S i=S j ∨ S i=(S j)ᶜ → i=j) :
    Fintype.card I+1 ≤ Fintype.card V := by
  classical
  obtain ⟨T,hTG,hT⟩ := hG.exists_isTree_le
  have hex (i : I) := connected_cross_exists T (S i) hT.connected (hne i).1 (hne i).2
  choose a b hab using hex
  let f : I → T.edgeSet := fun i => ⟨s(a i,b i),hab i |>.1⟩
  have hf : Function.Injective f := by
    intro i j he
    have hh := Sym2.eq_iff.mp (congrArg Subtype.val he)
    have hci : Cross G (S i) (a i) (b i) := ⟨hTG (hab i).1,(hab i).2⟩
    have hcj : Cross G (S j) (a j) (b j) := ⟨hTG (hab j).1,(hab j).2⟩
    rcases hh with ⟨h1,h2⟩|⟨h1,h2⟩
    · rw [← h1,← h2] at hcj
      exact hdist i j (unique_unordered_halfspace G _ _ hG (hS i) (hS j) hci hcj)
    · have hcj' := cross_symm G _ hcj
      rw [← h2,← h1] at hcj'
      exact hdist i j (unique_unordered_halfspace G _ _ hG (hS i) (hS j) hci hcj')
  have hcard := Nat.card_le_card_of_injective f hf
  have htree := (isTree_iff_connected_and_card.mp hT).2
  have hcI : Nat.card I=Fintype.card I := Nat.card_eq_fintype_card
  have hcV : Nat.card V=Fintype.card V := Nat.card_eq_fintype_card
  omega


theorem bridge_halfspace {a b : V} (hbr : G.IsBridge s(a,b)) :
    ∃ S : Set V, THalfspace G S ∧ a∈S ∧ b∉S ∧
      ∀ u v,Cross G S u v ↔ (u=a ∧ v=b) ∨ (u=b ∧ v=a) := by
  classical
  let R := G.deleteEdges {s(a,b)}
  let S : Set V := {x | R.Reachable a x}
  have ha : a∈S := Reachable.rfl
  have hb : b∉S := hbr.2
  have heq : ∀ u v,Cross G S u v ↔ (u=a ∧ v=b) ∨ (u=b ∧ v=a) := by
    intro u v
    constructor
    · rintro ⟨huv,hcross⟩
      apply Sym2.eq_iff.mp
      by_contra hn
      have he : R.Adj u v := by
        exact deleteEdges_adj.mpr ⟨huv,by simpa using hn⟩
      have hh : u∈S ↔ v∈S := ⟨fun hu=>hu.trans he.reachable,fun hv=>hv.trans he.reachable.symm⟩
      tauto
    · intro hh
      rcases hh with ⟨rfl,rfl⟩|⟨rfl,rfl⟩
      · exact ⟨hbr.1,by tauto⟩
      · exact cross_symm G S ⟨hbr.1,by tauto⟩
  have hm : MatchingCut G S := by
    intro u v w huv huw h1 h2
    have h := (heq u v).mp ⟨huv,h1⟩
    have h' := (heq u w).mp ⟨huw,h2⟩
    have hab := G.ne_of_adj hbr.1
    rcases h with ⟨rfl,rfl⟩|⟨rfl,rfl⟩ <;> rcases h' with ⟨h1,h2⟩|⟨h1,h2⟩ <;> simp_all
  have hp : ∀ u,Boundary G S u → u=a := by
    rintro u ⟨hu,v,hv,he⟩
    rcases (heq u v).mp ⟨he,by tauto⟩ with ⟨h1,h2⟩|⟨h1,h2⟩
    · exact h1
    · exact (hb (h1 ▸ hu)).elim
  have hq : ∀ u,Boundary G Sᶜ u → u=b := by
    rintro u ⟨hu,v,hv,he⟩
    have hu' : u∉S := hu
    have hv' : v∈S := by simpa using hv
    rcases (heq u v).mp ⟨he,by tauto⟩ with ⟨h1,h2⟩|⟨h1,h2⟩
    · exact (hu' (h1 ▸ ha)).elim
    · exact h1
  have hc : BoundaryClique G S := by
    intro u v hu hv hne
    exact (hne ((hp u hu).trans (hp v hv).symm)).elim
  have hc' : BoundaryClique G Sᶜ := by
    intro u v hu hv hne
    exact (hne ((hq u hu).trans (hq v hv).symm)).elim
  exact ⟨S,matching_cliques_halfspace G S hm hc hc',ha,hb,heq⟩

theorem tree_edge_halfspace (hT : G.IsTree) {a b : V} (he : G.Adj a b) :
    ∃ S : Set V, THalfspace G S ∧ a∈S ∧ b∉S ∧
      ∀ u v,Cross G S u v ↔ (u=a ∧ v=b) ∨ (u=b ∧ v=a) :=
  bridge_halfspace G (isAcyclic_iff_forall_adj_isBridge.mp hT.isAcyclic he)


theorem all_seeded_halfspace_search (A B : Set V) (ha : A.Nonempty) (hb : B.Nonempty)
    (hG : G.Connected) :
    (∃ S : Set V, THalfspace G S ∧ A⊆S ∧ B⊆Sᶜ) ↔
    ∃ a b, G.Adj a b ∧
      Disjoint (forcedSide G a b) (forcedSide G b a) ∧
      ¬ (residual G a b).Reachable a b ∧ MatchingCut G (candidate G a b) ∧
      BoundaryClique G (candidate G a b) ∧ BoundaryClique G (candidate G a b)ᶜ ∧
      A⊆candidate G a b ∧ B⊆(candidate G a b)ᶜ := by
  classical
  constructor
  · rintro ⟨S,hS,hA,hB⟩
    have hSa := ha.mono hA
    have hSb := hb.mono hB
    obtain ⟨a,b,hcross⟩ := connected_cross_exists G S hG hSa hSb
    have hor : ∃ a b, G.Adj a b ∧ a∈S ∧ b∉S := by
      by_cases h : a∈S
      · exact ⟨a,b,hcross.1,h,hcross.2.mp h⟩
      · have hb : b∈S := by have hh := hcross.2; tauto
        exact ⟨b,a,G.symm hcross.1,hb,h⟩
    obtain ⟨a,b,he,ha,hb⟩ := hor
    have heq := valid_halfspace_residual_component G S hG hS ha hb he
    change S=candidate G a b at heq
    obtain ⟨hd,hs,hm,hc,hc'⟩ := (halfspace_candidate_exact G he hG).mp ⟨S,hS,ha,hb⟩
    exact ⟨a,b,he,hd,hs,hm,hc,hc',heq ▸ hA,heq ▸ hB⟩
  · rintro ⟨a,b,he,hd,hs,hm,hc,hc',hA,hB⟩
    exact ⟨candidate G a b,matching_cliques_halfspace G _ hm hc hc',hA,hB⟩

end TriangleHalfspace

#print axioms TriangleHalfspace.TrianglePath
#print axioms TriangleHalfspace.TConvex
#print axioms TriangleHalfspace.THalfspace
#print axioms TriangleHalfspace.shortest_no_long_chord
#print axioms TriangleHalfspace.shortest_triangle
#print axioms TriangleHalfspace.convex_preconnected
#print axioms TriangleHalfspace.MatchingCut
#print axioms TriangleHalfspace.Boundary
#print axioms TriangleHalfspace.BoundaryClique
#print axioms TriangleHalfspace.two_edge_triangle
#print axioms TriangleHalfspace.halfspace_matching
#print axioms TriangleHalfspace.matchingCut_compl
#print axioms TriangleHalfspace.boundary_clique_compl_iff
#print axioms TriangleHalfspace.induced_shortest_triangle
#print axioms TriangleHalfspace.halfspace_boundary_clique
#print axioms TriangleHalfspace.halfspace_boundary_cliques
#print axioms TriangleHalfspace.matching_clique_convex
#print axioms TriangleHalfspace.matching_cliques_halfspace
#print axioms TriangleHalfspace.halfspace_iff_boundary
#print axioms TriangleHalfspace.Cross
#print axioms TriangleHalfspace.forcedSide
#print axioms TriangleHalfspace.forcedCut
#print axioms TriangleHalfspace.forcedSide_subset
#print axioms TriangleHalfspace.boundary_subset_forced
#print axioms TriangleHalfspace.crossing_forced
#print axioms TriangleHalfspace.cut_agreement_along_walk
#print axioms TriangleHalfspace.unique_oriented_halfspace
#print axioms TriangleHalfspace.complement_halfspace
#print axioms TriangleHalfspace.unique_unordered_halfspace
#print axioms TriangleHalfspace.residual
#print axioms TriangleHalfspace.walk_stays
#print axioms TriangleHalfspace.valid_halfspace_residual_component
#print axioms TriangleHalfspace.candidate
#print axioms TriangleHalfspace.forcedSide_residual_reachable
#print axioms TriangleHalfspace.residual_symm_ab
#print axioms TriangleHalfspace.candidate_forced_cut_exact
#print axioms TriangleHalfspace.halfspace_candidate_exact
#print axioms TriangleHalfspace.connected_cross_exists
#print axioms TriangleHalfspace.cross_symm
#print axioms TriangleHalfspace.halfspace_family_card_bound
#print axioms TriangleHalfspace.bridge_halfspace
#print axioms TriangleHalfspace.tree_edge_halfspace
#print axioms TriangleHalfspace.all_seeded_halfspace_search
