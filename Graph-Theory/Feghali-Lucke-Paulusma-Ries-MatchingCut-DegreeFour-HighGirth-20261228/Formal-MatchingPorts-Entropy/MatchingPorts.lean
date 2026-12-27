import Mathlib.Combinatorics.SimpleGraph.Basic
import Mathlib.Tactic
namespace MatchingPorts

def Valid {X : Type*} (G : SimpleGraph X) (c : X → Bool) : Prop :=
  ∀ v u w, G.Adj v u → G.Adj v w → c v ≠ c u → c v ≠ c w → u = w

def Immune {X : Type*} (G : SimpleGraph X) : Prop :=
  ∀ c : X → Bool, Valid G c → ∀ u v, c u = c v

def HasCut {X : Type*} (G : SimpleGraph X) : Prop :=
  ∃ c : X → Bool, Valid G c ∧ ∃ u v, c u ≠ c v

theorem immune_extension {X Y : Type*} (B : SimpleGraph X) (J : SimpleGraph Y)
    (i : X → Y) (hi : Function.Injective i)
    (hEdge : ∀ x y, B.Adj x y → J.Adj (i x) (i y))
    (hB : Immune B) (x0 : X)
    (hPort : ∀ y : Y, (∃ x, i x = y) ∨
      ∃ a b : X, a ≠ b ∧ J.Adj y (i a) ∧ J.Adj y (i b)) :
    Immune J := by
  intro c hc u v
  have hvalid : Valid B (c ∘ i) := by
    intro a b d hab had hcb hcd
    exact hi (hc (i a) (i b) (i d) (hEdge a b hab) (hEdge a d had) hcb hcd)
  have hcore (x : X) : c (i x) = c (i x0) := hB _ hvalid x x0
  have hall (y : Y) : c y = c (i x0) := by
    rcases hPort y with ⟨x,rfl⟩ | ⟨a,b,hab,ha,hb⟩
    · exact hcore x
    · by_contra hn
      have h1 : c y ≠ c (i a) := by rwa [hcore a]
      have h2 : c y ≠ c (i b) := by rwa [hcore b]
      exact hab (hi (hc y (i a) (i b) ha hb h1 h2))
  exact (hall u).trans (hall v).symm

inductive Port (C K : Type*)
  | center (c : C)
  | proxyL (c : C)
  | proxyR (c : C)
  | connectorL (k : K)
  | connectorR (k : K)
  deriving DecidableEq

variable {V W C K : Type*}
open Port

inductive PortAdj : Port C K → Port C K → Prop
  | centerL (c : C) : PortAdj (center c) (proxyL c)
  | centerR (c : C) : PortAdj (center c) (proxyR c)
  | leftCenter (c : C) : PortAdj (proxyL c) (center c)
  | rightCenter (c : C) : PortAdj (proxyR c) (center c)
  | connLR (k : K) : PortAdj (connectorL k) (connectorR k)
  | connRL (k : K) : PortAdj (connectorR k) (connectorL k)

theorem port_symm {p q : Port C K} (h : PortAdj p q) : PortAdj q p := by
  cases h
  · exact PortAdj.leftCenter _
  · exact PortAdj.rightCenter _
  · exact PortAdj.centerL _
  · exact PortAdj.centerR _
  · exact PortAdj.connRL _
  · exact PortAdj.connLR _

theorem port_irrefl (p : Port C K) : ¬ PortAdj p p := by intro h; cases h

theorem port_fork {p q r : Port C K} (hq : PortAdj p q) (hr : PortAdj p r) :
    q = r ∨ ∃ c : C, p = center c ∧
      ((q = proxyL c ∧ r = proxyR c) ∨ (q = proxyR c ∧ r = proxyL c)) := by
  cases hq <;> cases hr <;> simp

def builtGraph (J : SimpleGraph W) (place : Port C K → V × W)
    (hinj : Function.Injective place) : SimpleGraph (V × W) where
  Adj x y := (x.1 = y.1 ∧ J.Adj x.2 y.2) ∨
    ∃ p q, place p = x ∧ place q = y ∧ PortAdj p q
  symm := by
    intro x y h
    rcases h with ⟨h1,h2⟩ | ⟨p,q,hp,hq,hadj⟩
    · exact Or.inl ⟨h1.symm,J.symm h2⟩
    · exact Or.inr ⟨q,p,hq,hp,port_symm hadj⟩
  loopless := ⟨by
    intro x h
    rcases h with ⟨_,h⟩ | ⟨p,q,hp,hq,hadj⟩
    · exact J.irrefl h
    · have he : p = q := hinj (hp.trans hq.symm)
      subst q
      exact port_irrefl p hadj⟩

theorem internal_adj (J : SimpleGraph W) (place : Port C K → V × W)
    (hinj : Function.Injective place) (v : V) {a b : W} (h : J.Adj a b) :
    (builtGraph J place hinj).Adj (v,a) (v,b) := Or.inl ⟨rfl,h⟩

theorem external_adj (J : SimpleGraph W) (place : Port C K → V × W)
    (hinj : Function.Injective place) {p q : Port C K} (h : PortAdj p q) :
    (builtGraph J place hinj).Adj (place p) (place q) :=
  Or.inr ⟨p,q,rfl,rfl,h⟩

def Owner (place : Port C K → V × W) (p : Port C K) : V := (place p).1

def ChecksSound (G : SimpleGraph V) (place : Port C K → V × W) : Prop :=
  ∀ c : C, G.Adj (Owner place (center c)) (Owner place (proxyL c)) ∧
    G.Adj (Owner place (center c)) (Owner place (proxyR c)) ∧
    Owner place (proxyL c) ≠ Owner place (proxyR c)

def ChecksComplete (G : SimpleGraph V) (place : Port C K → V × W) : Prop :=
  ∀ v u w, G.Adj v u → G.Adj v w → u ≠ w →
    ∃ c : C, Owner place (center c) = v ∧
      ((Owner place (proxyL c) = u ∧ Owner place (proxyR c) = w) ∨
       (Owner place (proxyL c) = w ∧ Owner place (proxyR c) = u))

theorem lift_valid (G : SimpleGraph V) (J : SimpleGraph W)
    (place : Port C K → V × W) (hinj : Function.Injective place)
    (hs : ChecksSound G place) (c : V → Bool) (hc : Valid G c) :
    Valid (builtGraph J place hinj) (c ∘ Prod.fst) := by
  intro x y z hxy hxz hcy hcz
  change c x.1 ≠ c y.1 at hcy
  change c x.1 ≠ c z.1 at hcz
  rcases hxy with ⟨he,_⟩ | ⟨p,q,hp,hq,ha⟩
  · exact False.elim (hcy (congrArg c he))
  rcases hxz with ⟨he,_⟩ | ⟨p',r,hp',hr,hb⟩
  · exact False.elim (hcz (congrArg c he))
  have hpp : p = p' := hinj (hp.trans hp'.symm)
  subst p'
  rcases port_fork ha hb with h | ⟨k,hp0,⟨hq0,hr0⟩ | ⟨hq0,hr0⟩⟩
  · exact hq.symm.trans ((congrArg place h).trans hr)
  · subst p; subst q; subst r; subst x; subst y; subst z
    exact False.elim ((hs k).2.2 (hc _ _ _ (hs k).1 (hs k).2.1 hcy hcz))
  · subst p; subst q; subst r; subst x; subst y; subst z
    exact False.elim ((hs k).2.2 (hc _ _ _ (hs k).1 (hs k).2.1 hcz hcy))

theorem fiber_mono (J : SimpleGraph W) (place : Port C K → V × W)
    (hinj : Function.Injective place) (hm : Immune J)
    (c : V × W → Bool) (hc : Valid (builtGraph J place hinj) c)
    (v : V) (a b : W) : c (v,a) = c (v,b) := by
  apply hm (fun w => c (v,w)) _ a b
  intro x y z hxy hxz hcy hcz
  exact congrArg Prod.snd (hc (v,x) (v,y) (v,z)
    (internal_adj J place hinj v hxy) (internal_adj J place hinj v hxz) hcy hcz)

theorem project_valid (G : SimpleGraph V) (J : SimpleGraph W)
    (place : Port C K → V × W) (hinj : Function.Injective place)
    (hm : Immune J) (hcomplete : ChecksComplete G place)
    (w0 : W) (c : V × W → Bool) (hc : Valid (builtGraph J place hinj) c) :
    Valid G (fun v => c (v,w0)) := by
  intro v u w hvu hvw hcu hcw
  by_contra hn
  obtain ⟨k,hv,⟨hu,hw⟩ | ⟨hw,hu⟩⟩ := hcomplete v u w hvu hvw hn <;>
    have hp (p : Port C K) : c (place p) = c (Owner place p,w0) := by
      exact fiber_mono J place hinj hm c hc (place p).1 (place p).2 w0
  · have h1 : c (place (center k)) ≠ c (place (proxyL k)) := by rwa [hp,hp,hv,hu]
    have h2 : c (place (center k)) ≠ c (place (proxyR k)) := by rwa [hp,hp,hv,hw]
    have he := hc _ _ _ (external_adj J place hinj (PortAdj.centerL k))
      (external_adj J place hinj (PortAdj.centerR k)) h1 h2
    have hh := hinj he
    cases hh
  · have h1 : c (place (center k)) ≠ c (place (proxyL k)) := by rwa [hp,hp,hv,hw]
    have h2 : c (place (center k)) ≠ c (place (proxyR k)) := by rwa [hp,hp,hv,hu]
    have he := hc _ _ _ (external_adj J place hinj (PortAdj.centerL k))
      (external_adj J place hinj (PortAdj.centerR k)) h1 h2
    have hh := hinj he
    cases hh

theorem matching_cut_equiv (G : SimpleGraph V) (J : SimpleGraph W)
    (place : Port C K → V × W) (hinj : Function.Injective place)
    (hm : Immune J) (hs : ChecksSound G place) (hcomplete : ChecksComplete G place)
    (w0 : W) : HasCut (builtGraph J place hinj) ↔ HasCut G := by
  constructor
  · rintro ⟨c,hc,x,y,hne⟩
    refine ⟨fun v => c (v,w0),project_valid G J place hinj hm hcomplete w0 c hc,x.1,y.1,?_⟩
    have hx := fiber_mono J place hinj hm c hc x.1 x.2 w0
    have hy := fiber_mono J place hinj hm c hc y.1 y.2 w0
    exact fun he => hne (hx.trans (he.trans hy.symm))
  · rintro ⟨c,hc,x,y,hne⟩
    exact ⟨c ∘ Prod.fst,lift_valid G J place hinj hs c hc,(x,w0),(y,w0),hne⟩

theorem built_bipartite (J : SimpleGraph W) (place : Port C K → V × W)
    (hinj : Function.Injective place) (side : W → Bool)
    (hJ : ∀ a b, J.Adj a b → side a ≠ side b)
    (hL : ∀ k : C, side (place (center k)).2 ≠ side (place (proxyL k)).2)
    (hR : ∀ k : C, side (place (center k)).2 ≠ side (place (proxyR k)).2)
    (hK : ∀ k : K, side (place (connectorL k)).2 ≠ side (place (connectorR k)).2) :
    ∀ x y, (builtGraph J place hinj).Adj x y → side x.2 ≠ side y.2 := by
  intro x y h
  rcases h with ⟨_,h⟩ | ⟨p,q,rfl,rfl,hadj⟩
  · exact hJ _ _ h
  · cases hadj
    · exact hL _
    · exact hR _
    · exact Ne.symm (hL _)
    · exact Ne.symm (hR _)
    · exact hK _
    · exact Ne.symm (hK _)

def portNeighbors [DecidableEq C] [DecidableEq K] : Port C K → Finset (Port C K)
  | center c => {proxyL c,proxyR c}
  | proxyL c => {center c}
  | proxyR c => {center c}
  | connectorL k => {connectorR k}
  | connectorR k => {connectorL k}

theorem portNeighbors_contains [DecidableEq C] [DecidableEq K]
    {p q : Port C K} (h : PortAdj p q) : q ∈ portNeighbors p := by
  cases h <;> simp [portNeighbors]

theorem portNeighbors_card [DecidableEq C] [DecidableEq K] (p : Port C K) :
    (portNeighbors p).card ≤ 2 := by
  cases p <;> simp [portNeighbors]

noncomputable def neighbors {X : Type*} [Fintype X] (G : SimpleGraph X) (x : X) : Finset X := by
  classical
  exact Finset.univ.filter (G.Adj x)

theorem mem_neighbors {X : Type*} [Fintype X] (G : SimpleGraph X) (x y : X) :
    y ∈ neighbors G x ↔ G.Adj x y := by
  classical
  simp [neighbors]

theorem degree_le_four [Fintype V] [Fintype W] (J : SimpleGraph W)
    (place : Port C K → V × W) (hinj : Function.Injective place)
    (hJ : ∀ w, (neighbors J w).card ≤ 4)
    (hPort : ∀ p, (neighbors J (place p).2).card ≤ 2)
    (x : V × W) : (neighbors (builtGraph J place hinj) x).card ≤ 4 := by
  classical
  let I := (neighbors J x.2).image (fun w => (x.1,w))
  have hI : I.card = (neighbors J x.2).card := Finset.card_image_of_injective _ (fun _ _ h => congrArg Prod.snd h)
  by_cases hP : ∃ p, place p = x
  · obtain ⟨p,hp⟩ := hP
    let E := (portNeighbors p).image place
    have hE : E.card ≤ 2 := (Finset.card_image_le).trans (portNeighbors_card p)
    have hsub : neighbors (builtGraph J place hinj) x ⊆ I ∪ E := by
      intro y hy
      rcases (mem_neighbors _ _ _).mp hy with ⟨he,ha⟩ | ⟨p',q,hp',hq,hadj⟩
      · apply Finset.mem_union_left
        exact Finset.mem_image.mpr ⟨y.2,(mem_neighbors _ _ _).mpr ha,Prod.ext he rfl⟩
      · have he : p' = p := hinj (hp'.trans hp.symm)
        subst p'
        exact Finset.mem_union_right _ (Finset.mem_image.mpr ⟨q,portNeighbors_contains hadj,hq⟩)
    have hI2 : I.card ≤ 2 := by rw [hI,←hp]; exact hPort p
    have := (Finset.card_le_card hsub).trans (Finset.card_union_le I E)
    omega
  · have hsub : neighbors (builtGraph J place hinj) x ⊆ I := by
      intro y hy
      rcases (mem_neighbors _ _ _).mp hy with ⟨he,ha⟩ | ⟨p,q,hp,hq,ha⟩
      · exact Finset.mem_image.mpr ⟨y.2,(mem_neighbors _ _ _).mpr ha,Prod.ext he rfl⟩
      · exact False.elim (hP ⟨p,hp⟩)
    exact (Finset.card_le_card hsub).trans (hI.trans_le (hJ x.2))


end MatchingPorts

#print axioms MatchingPorts.Valid
#print axioms MatchingPorts.Immune
#print axioms MatchingPorts.HasCut
#print axioms MatchingPorts.immune_extension
#print axioms MatchingPorts.Port
#print axioms MatchingPorts.PortAdj
#print axioms MatchingPorts.port_symm
#print axioms MatchingPorts.port_irrefl
#print axioms MatchingPorts.port_fork
#print axioms MatchingPorts.builtGraph
#print axioms MatchingPorts.internal_adj
#print axioms MatchingPorts.external_adj
#print axioms MatchingPorts.Owner
#print axioms MatchingPorts.ChecksSound
#print axioms MatchingPorts.ChecksComplete
#print axioms MatchingPorts.lift_valid
#print axioms MatchingPorts.fiber_mono
#print axioms MatchingPorts.project_valid
#print axioms MatchingPorts.matching_cut_equiv
#print axioms MatchingPorts.built_bipartite
#print axioms MatchingPorts.portNeighbors
#print axioms MatchingPorts.portNeighbors_contains
#print axioms MatchingPorts.portNeighbors_card
#print axioms MatchingPorts.neighbors
#print axioms MatchingPorts.mem_neighbors
#print axioms MatchingPorts.degree_le_four
