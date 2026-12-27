/- Actual connected-egg construction, finite component deficit and doubled set pairs.
KneserFinite dependency exact, generic classical Bollobas inequality and isolated deficit
explicit hypotheses; spectral graph gap premise explicit. All actual hit/cut algebra checked,
not full EKR/Hilton-Milner/AK/Kneser spectrum or all-parameter gonality formalization. -/
import KneserFinite
import Mathlib.Combinatorics.SimpleGraph.Connectivity.Subgraph
import Mathlib.Combinatorics.SimpleGraph.Connectivity.Connected
import Mathlib.Data.Finset.Card
import Mathlib.Tactic

set_option linter.unusedSectionVars false
set_option linter.unnecessarySeqFocus false
namespace ConnectedEgg
open SimpleGraph
variable {V : Type*} [Fintype V] (G : SimpleGraph V)

theorem connected_cross_of_nontrivial_set (hG : G.Connected) (S : Set V)
    (hs : S.Nonempty) (hc : Sᶜ.Nonempty) :
    ∃ u∈S,∃ v∉S,G.Adj u v := by
  classical
  by_contra! hn
  obtain ⟨u,hu⟩ := hs
  obtain ⟨v,hv⟩ := hc
  obtain ⟨p⟩ := hG.preconnected u v
  have hwalk {x y : V} (p : G.Walk x y) (hx : x∈S) : y∈S := by
    induction p with
    | nil => exact hx
    | cons e p ih =>
      apply ih
      by_contra hy
      exact hn _ hx _ hy e
  exact hv (hwalk p hu)

theorem singleton_connected (v : V) : (G.induce ({v} : Set V)).Connected := by
  constructor
  · intro u w
    have he : u=w := Subtype.ext ((Set.mem_singleton_iff.mp u.property).trans (Set.mem_singleton_iff.mp w.property).symm)
    subst w; exact Reachable.rfl

theorem connected_finset_size (hG : G.Connected) (r : ℕ)
    (hpos : 0<r) (hle : r≤Fintype.card V) :
    ∃ S : Finset V, S.card=r ∧ (G.induce (S : Set V)).Connected := by
  classical
  induction r with
  | zero => omega
  | succ r ih =>
    by_cases h0 : r=0
    · subst r
      obtain ⟨v⟩ := hG.nonempty
      exact ⟨{v},by simp,by rw [Finset.coe_singleton]; exact singleton_connected G v⟩
    · obtain ⟨S,hS,hconn⟩ := ih (by omega) (by omega)
      have hs : (S : Set V).Nonempty := by
        obtain ⟨v,hv⟩ := Finset.card_pos.mp (by omega : 0<S.card)
        exact ⟨v,hv⟩
      have hc : ((S : Set V)ᶜ).Nonempty := by
        have hne : S ≠ Finset.univ := by
          intro he; rw [he,Finset.card_univ] at hS; omega
        by_contra h
        apply hne
        exact Finset.eq_univ_iff_forall.mpr (fun v=>by by_contra hv; exact h ⟨v,hv⟩)
      obtain ⟨u,hu,v,hv,he⟩ := connected_cross_of_nontrivial_set G hG S hs hc
      refine ⟨insert v S,?_,?_⟩
      · rw [Finset.card_insert_of_notMem hv,hS]
      · have hh := G.connected_induce_union hconn.preconnected (singleton_connected G v).preconnected hu (show v∈({v}:Set V) by simp) he
        rw [Finset.coe_insert,← Set.singleton_union,Set.union_comm]
        exact hh

def Egg (r : ℕ) (S : Finset V) : Prop := S.card=r ∧ (G.induce (S : Set V)).Connected

def Hits (r : ℕ) (D : Finset V) : Prop := ∀ S, Egg G r S → ¬ Disjoint D S

theorem component_has_egg {r : ℕ} (hr : 0<r) (S : Set V)
    [Fintype S] (hS : (G.induce S).Connected) (hsize : r≤Fintype.card S) :
    ∃ E : Finset V, Egg G r E ∧ (E : Set V)⊆S := by
  classical
  obtain ⟨T,hT,hconn⟩ := connected_finset_size (G.induce S) hS r hr hsize
  let E := T.map ⟨Subtype.val,Subtype.val_injective⟩
  have hsub : (E : Set V)⊆S := by
    intro x hx
    obtain ⟨y,_,rfl⟩ := Finset.mem_map.mp hx
    exact y.property
  let f : (G.induce S).induce (T : Set S) →g G.induce (E : Set V) :=
    ⟨fun x=>⟨x.1.1,Finset.mem_map.mpr ⟨x.1,x.property,rfl⟩⟩,fun he=>he⟩
  have hf : Function.Surjective f := by
    intro y
    obtain ⟨x,hx,he⟩ := Finset.mem_map.mp y.property
    exact ⟨⟨x,hx⟩,Subtype.ext he⟩
  exact ⟨E,⟨by simpa [E] using hT,hconn.map f hf⟩,hsub⟩


abbrev Nonisolated := {v : V // ∃ w,G.Adj v w}
abbrev Isolated := {v : V // ¬ ∃ w,G.Adj v w}
abbrev EdgeComponent := {C : G.ConnectedComponent // ∃ u v : V,u∈C ∧ v∈C ∧ G.Adj u v}

theorem nonisolated_card_eq :
    Nat.card (Nonisolated G) + Nat.card (Isolated G) = Fintype.card V := by
  classical
  rw [← Nat.card_sum]
  exact (Nat.card_congr (Equiv.sumCompl (fun v : V=>∃ w,G.Adj v w))).trans Nat.card_eq_fintype_card

noncomputable def componentOf (u : Nonisolated G) : EdgeComponent G :=
  ⟨G.connectedComponentMk u.1, by
    obtain ⟨w,hw⟩ := u.2
    exact ⟨u.1,w,ConnectedComponent.connectedComponentMk_mem,
      (G.connectedComponentMk u.1).mem_supp_of_adj_mem_supp ConnectedComponent.connectedComponentMk_mem hw,hw⟩⟩

noncomputable def embedComponentFiber (u : Nonisolated G) :
    Sigma (fun C : EdgeComponent G => C.1) :=
  ⟨componentOf G u,⟨u.1,ConnectedComponent.connectedComponentMk_mem⟩⟩

theorem embedComponentFiber_injective : Function.Injective (embedComponentFiber G) := by
  intro u v h
  have h' := congrArg (fun C : Sigma (fun C : EdgeComponent G => C.1) => C.2.1) h
  exact Subtype.ext h'

theorem nonisolated_bound_if_no_egg (r : ℕ) (hr : 0<r)
    (hn : ¬ ∃ S, Egg G r S) :
    Nat.card (Nonisolated G) ≤ Nat.card (EdgeComponent G)*(r-1) := by
  classical
  letI : Fintype (Nonisolated G) := Fintype.ofFinite _
  letI : Fintype (EdgeComponent G) := Fintype.ofFinite _
  letI (C : EdgeComponent G) : Fintype C.1 := Fintype.ofFinite _
  have hsmall (C : EdgeComponent G) : Fintype.card C.1≤r-1 := by
    by_contra! hh
    have hr' : r≤Fintype.card C.1 := by omega
    obtain ⟨E,hE,_⟩ := component_has_egg G hr C.1.supp C.1.connected_toSimpleGraph hr'
    exact hn ⟨E,hE⟩
  have hi := Fintype.card_le_of_injective (embedComponentFiber G) (embedComponentFiber_injective G)
  rw [Fintype.card_sigma] at hi
  have hs : (∑ C : EdgeComponent G,Fintype.card C.1)≤Fintype.card (EdgeComponent G)*(r-1) := by
    calc
      _ ≤ ∑ _C : EdgeComponent G,(r-1) := Finset.sum_le_sum fun C _=>hsmall C
      _ = _ := by simp
  simpa only [Nat.card_eq_fintype_card] using hi.trans hs

theorem component_deficit_forces_egg (r h M : ℕ) (hr : 0<r)
    (hdef : h≤Nat.card (Nonisolated G))
    (hM : Nat.card (EdgeComponent G)≤M) (hgap : M*(r-1)<h) :
    ∃ S, Egg G r S := by
  by_contra hn
  have hh := nonisolated_bound_if_no_egg G r hr hn
  have hmul := Nat.mul_le_mul_right (r-1) hM
  omega

theorem nonisolated_lower_from_isolated_max (alpha deficit : ℕ)
    (hF : alpha<Fintype.card V) (hI : Nat.card (Isolated G)+deficit≤alpha+1) :
    deficit≤Nat.card (Nonisolated G) := by
  have hh := nonisolated_card_eq G
  omega

end ConnectedEgg

namespace KneserFinite
section DoubledPairs
variable {n k t : ℕ}
variable (F : Set (Vertex n k))

abbrev InducedKG := (KG n k t).induce F

abbrev EdgeComponent :=
  {C : (InducedKG (t := t) F).ConnectedComponent //
    ∃ u v : F, u∈C ∧ v∈C ∧ (InducedKG (t := t) F).Adj u v}

noncomputable def leftEnd (C : EdgeComponent (t := t) F) : F :=
  Classical.choose C.property

noncomputable def rightEnd (C : EdgeComponent (t := t) F) : F :=
  Classical.choose (Classical.choose_spec C.property)

theorem edgeEnds (C : EdgeComponent (t := t) F) :
    leftEnd F C ∈ C.1 ∧ rightEnd F C ∈ C.1 ∧ (InducedKG (t := t) F).Adj (leftEnd F C) (rightEnd F C) :=
  Classical.choose_spec (Classical.choose_spec C.property)

noncomputable def firstEnd (p : EdgeComponent (t := t) F × Bool) : F :=
  if p.2 then leftEnd F p.1 else rightEnd F p.1

noncomputable def secondEnd (p : EdgeComponent (t := t) F × Bool) : F :=
  if p.2 then rightEnd F p.1 else leftEnd F p.1

theorem firstEnd_mem (p : EdgeComponent (t := t) F × Bool) : firstEnd F p ∈ p.1.1 := by
  unfold firstEnd; split
  · exact (edgeEnds F p.1).1
  · exact (edgeEnds F p.1).2.1

theorem secondEnd_mem (p : EdgeComponent (t := t) F × Bool) : secondEnd F p ∈ p.1.1 := by
  unfold secondEnd; split
  · exact (edgeEnds F p.1).2.1
  · exact (edgeEnds F p.1).1

theorem end_adj (p : EdgeComponent (t := t) F × Bool) :
    (InducedKG (t := t) F).Adj (firstEnd F p) (secondEnd F p) := by
  unfold firstEnd secondEnd
  split
  · simp_all
    exact (edgeEnds F p.1).2.2
  · simp_all
    exact (InducedKG (t := t) F).symm (edgeEnds F p.1).2.2

noncomputable def pairA (p : EdgeComponent (t := t) F × Bool) : Finset (Fin n) :=
  (firstEnd F p).1.1 \ (secondEnd F p).1.1

noncomputable def pairB (p : EdgeComponent (t := t) F × Bool) : Finset (Fin n) :=
  (secondEnd F p).1.1

theorem pair_disjoint (p : EdgeComponent (t := t) F × Bool) :
    Disjoint (pairA F p) (pairB F p) := by
  apply Finset.disjoint_left.mpr
  intro x hx hy
  exact (Finset.mem_sdiff.mp hx).2 hy

theorem pair_card_bounds (p : EdgeComponent (t := t) F × Bool) :
    (pairA F p).card≤k ∧ (pairB F p).card=k := by
  exact ⟨(Finset.card_le_card Finset.sdiff_subset).trans (vertex_card (firstEnd F p).1).le,
    vertex_card (secondEnd F p).1⟩

theorem pairA_nonempty (ht : t≤k) (p : EdgeComponent (t := t) F × Bool) :
    (pairA F p).Nonempty := by
  have h' := end_adj F p
  change (KG n k t).Adj (firstEnd F p).1 (secondEnd F p).1 at h'
  have h := h'.2
  have hcard := vertex_card (firstEnd F p).1
  have he := Finset.card_inter_add_card_sdiff (firstEnd F p).1.1 (secondEnd F p).1.1
  apply Finset.card_pos.mp
  unfold pairA
  omega

theorem offdiag_intersects (ht : t≤k) (p q : EdgeComponent (t := t) F × Bool) (hpq : p≠q) :
    (pairA F p ∩ pairB F q).Nonempty := by
  classical
  by_cases hc : p.1=q.1
  · have hb : p.2≠q.2 := fun he=>hpq (Prod.ext hc he)
    have hh : firstEnd F p=secondEnd F q := by
      rcases p with ⟨c,x⟩
      rcases q with ⟨d,y⟩
      simp only at hc hb ⊢
      subst d
      cases x <;> cases y <;> simp_all [firstEnd,secondEnd]
    have hsub : pairA F p ⊆ pairB F q := by
      unfold pairA pairB
      rw [← hh]
      exact Finset.sdiff_subset
    rw [Finset.inter_eq_left.mpr hsub]
    exact pairA_nonempty F ht p
  · have hcomp : p.1.1 ≠ q.1.1 := fun he=>hc (Subtype.ext he)
    have hn : ¬ (InducedKG (t := t) F).Adj (firstEnd F p) (secondEnd F q) := by
      intro hh
      have hmem := p.1.1.mem_supp_of_adj_mem_supp (firstEnd_mem F p) hh
      exact hcomp (hmem.symm.trans (secondEnd_mem F q))
    have hcross : t≤((firstEnd F p).1.1∩(secondEnd F q).1.1).card := by
      change ¬ (KG n k t).Adj (firstEnd F p).1 (secondEnd F q).1 at hn
      rw [kg_adj_iff ht] at hn
      omega
    have hrem : ((firstEnd F p).1.1∩(secondEnd F p).1.1).card<t := (end_adj F p).2
    by_contra h0
    have hsub : (firstEnd F p).1.1∩(secondEnd F q).1.1 ⊆
        (firstEnd F p).1.1∩(secondEnd F p).1.1 := by
      intro x hx
      have hu := (Finset.mem_inter.mp hx).1
      have hv := (Finset.mem_inter.mp hx).2
      have hB : x∈(secondEnd F p).1.1 := by
        by_contra hB
        exact h0 ⟨x,Finset.mem_inter.mpr ⟨Finset.mem_sdiff.mpr ⟨hu,hB⟩,hv⟩⟩
      exact Finset.mem_inter.mpr ⟨hu,hB⟩
    have hle := Finset.card_le_card hsub
    omega


def BollobasBound (n k : ℕ) : Prop :=
  ∀ (X : Type) [Fintype X] (a b : X → Finset (Fin n)),
    (∀ x,Disjoint (a x) (b x)) →
    (∀ x,(a x).card≤k ∧ (b x).card≤k) →
    (∀ x y,x≠y → (a x∩b y).Nonempty) →
    Fintype.card X≤(2*k).choose k

theorem doubled_component_bound (ht : t≤k) (bound : BollobasBound n k) :
    2*Nat.card (EdgeComponent (t := t) F) ≤ (2*k).choose k := by
  classical
  letI : Fintype (EdgeComponent (t := t) F) := Fintype.ofFinite _
  have h := bound (EdgeComponent (t := t) F × Bool) (pairA F) (pairB F)
    (pair_disjoint F) (fun p=>⟨(pair_card_bounds F p).1,(pair_card_bounds F p).2.le⟩)
    (offdiag_intersects F ht)
  simp [Nat.card_eq_fintype_card] at *
  omega

end DoubledPairs

section Integrated
variable {n k t : ℕ} (F : Set (Vertex n k)) [Fintype F]

theorem actual_component_deficit_egg (ht : t≤k) (bound : BollobasBound n k)
    (alpha deficit r : ℕ) (hr : 0<r)
    (hF : alpha<Fintype.card F)
    (hI : Nat.card (ConnectedEgg.Isolated (InducedKG (t := t) F))+deficit≤alpha+1)
    (hgap : ((2*k).choose k / 2)*(r-1)<deficit) :
    ∃ S : Finset F, ConnectedEgg.Egg (InducedKG (t := t) F) r S := by
  have hdef := ConnectedEgg.nonisolated_lower_from_isolated_max (InducedKG (t := t) F) alpha deficit hF hI
  have hM := doubled_component_bound F ht bound
  have hh : Nat.card (ConnectedEgg.EdgeComponent (InducedKG (t := t) F)) ≤ (2*k).choose k / 2 := by
    change Nat.card (EdgeComponent (t := t) F) ≤ _
    omega
  exact ConnectedEgg.component_deficit_forces_egg _ r deficit _ hr hdef hh hgap


theorem induced_egg_lift (r : ℕ) (S : Finset F)
    (hS : ConnectedEgg.Egg (InducedKG (t := t) F) r S) :
    ∃ E : Finset (Vertex n k), ConnectedEgg.Egg (KG n k t) r E ∧ (E : Set (Vertex n k))⊆F := by
  classical
  let E := S.map ⟨Subtype.val,Subtype.val_injective⟩
  have hsub : (E : Set (Vertex n k))⊆F := by
    intro x hx
    obtain ⟨y,_,rfl⟩ := Finset.mem_map.mp hx
    exact y.property
  let f : (InducedKG (t := t) F).induce (S : Set F) →g (KG n k t).induce (E : Set (Vertex n k)) :=
    ⟨fun x=>⟨x.1.1,Finset.mem_map.mpr ⟨x.1,x.property,rfl⟩⟩,fun he=>he⟩
  have hf : Function.Surjective f := by
    intro y
    obtain ⟨x,hx,he⟩ := Finset.mem_map.mp y.property
    exact ⟨⟨x,hx⟩,Subtype.ext he⟩
  exact ⟨E,⟨by simpa [E] using hS.1,hS.2.map f hf⟩,hsub⟩

end Integrated

theorem uniform_egg_hitting_lower {n k t : ℕ} (alpha deficit r : ℕ)
    (hr : 0<r) (ht : t≤k) (bound : BollobasBound n k)
    (hgap : ((2*k).choose k / 2)*(r-1)<deficit)
    (hI : ∀ F : Set (Vertex n k), alpha<Nat.card F →
      Nat.card (ConnectedEgg.Isolated (InducedKG (t := t) F))+deficit≤alpha+1)
    (D : Finset (Vertex n k)) (hD : ConnectedEgg.Hits (KG n k t) r D) :
    (Fintype.card (Vertex n k))-alpha ≤ D.card := by
  classical
  let F : Set (Vertex n k) := (D : Set (Vertex n k))ᶜ
  letI : Fintype F := Fintype.ofFinite _
  have hcard : Nat.card F = Fintype.card (Vertex n k)-D.card := by
    have he : F=↑((Finset.univ : Finset (Vertex n k))\D) := by ext x; simp [F]
    rw [he]
    change Nat.card (↥((Finset.univ : Finset (Vertex n k))\D)) = _
    rw [Nat.card_eq_fintype_card,Fintype.card_coe,Finset.card_sdiff_of_subset (Finset.subset_univ D),Finset.card_univ]
  by_contra! hh
  have hF : alpha<Nat.card F := by omega
  obtain ⟨S,hS⟩ := actual_component_deficit_egg F ht bound alpha deficit r hr
    (by simpa only [Nat.card_eq_fintype_card] using hF) (hI F hF) hgap
  obtain ⟨E,hE,hsub⟩ := induced_egg_lift F r S hS
  apply hD E hE
  exact Finset.disjoint_left.mpr (fun x hx hx' => hsub hx' hx)

theorem uniform_egg_hitting_upper {W : Type*} [Fintype W] [DecidableEq W]
    (G : SimpleGraph W) (r : ℕ) (hr : 2≤r) (D : Finset W) (hD : Independent G D) :
    ConnectedEgg.Hits G r Dᶜ := by
  classical
  intro S hS hdis
  have hsub : S ⊆ D := by
    intro x hx
    by_contra hn
    exact Finset.disjoint_left.mp hdis (by simpa using hn) hx
  letI : Nontrivial (S : Set W) := Fintype.one_lt_card_iff_nontrivial.mp (by
    change 1<Fintype.card (↥S)
    rw [Fintype.card_coe,hS.1]; omega)
  obtain ⟨u⟩ := hS.2.nonempty
  obtain ⟨v,he⟩ := hS.2.preconnected.exists_adj_of_nontrivial u
  exact hD (hsub u.property) (hsub v.property) he

theorem uniform_egg_hitting_exact {n k t : ℕ} (alpha deficit r : ℕ)
    (hr : 2≤r) (ht : t≤k) (bound : BollobasBound n k)
    (hgap : ((2*k).choose k / 2)*(r-1)<deficit)
    (hI : ∀ F : Set (Vertex n k), alpha<Nat.card F →
      Nat.card (ConnectedEgg.Isolated (InducedKG (t := t) F))+deficit≤alpha+1)
    (I : Finset (Vertex n k)) (hIc : I.card=alpha) (hInd : Independent (KG n k t) I) :
    (∃ D : Finset (Vertex n k),ConnectedEgg.Hits (KG n k t) r D ∧ D.card=Fintype.card (Vertex n k)-alpha) ∧
    (∀ D,ConnectedEgg.Hits (KG n k t) r D → Fintype.card (Vertex n k)-alpha≤D.card) := by
  classical
  refine ⟨⟨Iᶜ,uniform_egg_hitting_upper _ _ hr I hInd,by rw [Finset.card_compl,hIc]⟩,?_⟩
  exact fun D hD=>uniform_egg_hitting_lower alpha deficit r (by omega) ht bound hgap hI D hD


namespace SpectralCut
variable {W : Type*} [Fintype W] [DecidableEq W] (G : SimpleGraph W) [DecidableRel G.Adj]

def energy (f : W → ℝ) : ℝ :=
  ∑ u, ∑ v, if G.Adj u v then (f u-f v)^2 else 0

def cutSize (S : Finset W) : ℕ :=
  ((S.product Sᶜ).filter fun p=>G.Adj p.1 p.2).card

noncomputable def centered (S : Finset W) (u : W) : ℝ :=
  (if u∈S then 1 else 0) - (S.card : ℝ)/(Fintype.card W : ℝ)

theorem centered_mean [Nonempty W] (S : Finset W) :
    ∑ u, centered S u = 0 := by
  have hn : (Fintype.card W : ℝ) ≠ 0 := by exact_mod_cast Fintype.card_ne_zero
  simp only [centered,Finset.sum_sub_distrib,Finset.sum_ite_mem,Finset.sum_const,
    Finset.card_univ,nsmul_eq_mul,mul_one,Finset.univ_inter]
  field_simp
  ring

theorem centered_variance [Nonempty W] (S : Finset W) :
    ∑ u, (centered S u)^2 = (S.card : ℝ)*(1-(S.card : ℝ)/(Fintype.card W : ℝ)) := by
  have hn : (Fintype.card W : ℝ) ≠ 0 := by exact_mod_cast Fintype.card_ne_zero
  let a : ℝ := (S.card : ℝ)/(Fintype.card W : ℝ)
  have e (u : W) : (centered S u)^2 = (if u∈S then 1 else 0) * (1-2*a) + a^2 := by
    unfold centered a
    split <;> simp_all <;> ring
  simp_rw [e,Finset.sum_add_distrib,← Finset.sum_mul]
  simp only [Finset.sum_ite_mem,Finset.sum_const,Finset.card_univ,nsmul_eq_mul,mul_one,Finset.univ_inter]
  dsimp [a]
  field_simp
  ring

theorem cutSize_real (S : Finset W) :
    (cutSize G S : ℝ) =
      ∑ u, ∑ v, if u∈S ∧ v∉S ∧ G.Adj u v then 1 else 0 := by
  classical
  unfold cutSize
  calc
    _ = ∑ p ∈ (S.product Sᶜ).filter (fun p=>G.Adj p.1 p.2), (1:ℝ) := by simp
    _ = ∑ p ∈ S.product Sᶜ, if G.Adj p.1 p.2 then 1 else 0 := Finset.sum_filter _ _
    _ = ∑ u ∈ S, ∑ v ∈ Sᶜ, if G.Adj u v then 1 else 0 := Finset.sum_product _ _ _
    _ = ∑ u ∈ S, ∑ v, if v∉S ∧ G.Adj u v then 1 else 0 := by
      apply Finset.sum_congr rfl
      intro u hu
      have he : Sᶜ = Finset.univ.filter (fun v=>v∉S) := by ext v; simp
      rw [he,Finset.sum_filter]
      apply Finset.sum_congr rfl; intro v _
      split_ifs <;> simp_all
    _ = ∑ u, ∑ v, if u∈S ∧ v∉S ∧ G.Adj u v then 1 else 0 := by
      have he : S = Finset.univ.filter (fun u=>u∈S) := by ext u; simp
      conv_lhs => rw [he]
      rw [Finset.sum_filter]
      apply Finset.sum_congr rfl; intro u _
      by_cases hu : u∈S <;> simp [hu]

theorem centered_energy (S : Finset W) : energy G (centered S) = 2*(cutSize G S : ℝ) := by
  classical
  have e (u v : W) :
      (if G.Adj u v then (centered S u-centered S v)^2 else 0) =
      (if u∈S ∧ v∉S ∧ G.Adj u v then 1 else 0) +
      (if v∈S ∧ u∉S ∧ G.Adj v u then 1 else 0) := by
    by_cases huw : G.Adj u v <;> by_cases hu : u∈S <;> by_cases hv : v∈S <;>
      simp_all [centered,G.adj_comm] 
    right; ring
  unfold energy
  simp_rw [e,Finset.sum_add_distrib]
  rw [Finset.sum_comm (f := fun u v=>if v∈S ∧ u∉S ∧ G.Adj v u then (1:ℝ) else 0)]
  rw [← cutSize_real]
  ring

theorem spectral_cut_bound [Nonempty W] (g : ℝ)
    (gap : ∀ f : W→ℝ, (∑ u,f u)=0 → 2*g*(∑ u,(f u)^2)≤energy G f)
    (S : Finset W) : g*(S.card : ℝ)*(1-(S.card : ℝ)/(Fintype.card W : ℝ)) ≤ cutSize G S := by
  have h := gap (centered S) (centered_mean S)
  rw [centered_variance,centered_energy] at h
  linarith


theorem cutSize_compl (S : Finset W) : cutSize G Sᶜ=cutSize G S := by
  have he1 := cutSize_real G S
  have he2 := cutSize_real G Sᶜ
  simp only [Finset.mem_compl,not_not] at he2
  rw [Finset.sum_comm] at he2
  have he : (∑ u,∑ v, if v∉S ∧ u∈S ∧ G.Adj v u then (1:ℝ) else 0) =
      ∑ u,∑ v, if u∈S ∧ v∉S ∧ G.Adj u v then 1 else 0 := by
    apply Finset.sum_congr rfl; intro u _
    apply Finset.sum_congr rfl; intro v _
    by_cases h : G.Adj u v <;> by_cases hu : u∈S <;> by_cases hv : v∈S <;> simp_all [G.adj_comm]
  rw [he,← he1] at he2
  exact_mod_cast he2

theorem egg_boundary_lower [Nonempty W] (g : ℝ) (hg : 0≤g)
    (gap : ∀ f : W→ℝ, (∑ u,f u)=0 → 2*g*(∑ u,(f u)^2)≤energy G f)
    (r : ℕ) (target : ℝ)
    (hthreshold : target≤g*(r:ℝ)*(1-(r:ℝ)/(Fintype.card W:ℝ)))
    (S : Finset W) (hS : r≤S.card) (hSc : r≤Sᶜ.card) :
    target≤cutSize G S := by
  have hN : 0<(Fintype.card W:ℝ) := by exact_mod_cast Fintype.card_pos
  have aux (T : Finset W) (hrT : r≤T.card) (hhalf : 2*T.card≤Fintype.card W) :
      target≤cutSize G T := by
    have hs : (r:ℝ)≤T.card := by exact_mod_cast hrT
    have hhalf' : 2*(T.card:ℝ)≤Fintype.card W := by exact_mod_cast hhalf
    have hmul : 0≤((T.card:ℝ)-r)*(1-((T.card:ℝ)+r)/(Fintype.card W:ℝ)) :=
      mul_nonneg (sub_nonneg.mpr hs) (sub_nonneg.mpr ((div_le_iff₀ hN).mpr (by linarith)))
    have he : (T.card:ℝ)*(1-(T.card:ℝ)/(Fintype.card W:ℝ)) -
        (r:ℝ)*(1-(r:ℝ)/(Fintype.card W:ℝ)) =
        ((T.card:ℝ)-r)*(1-((T.card:ℝ)+r)/(Fintype.card W:ℝ)) := by ring
    have hmon := sub_nonneg.mp (he ▸ hmul)
    have hbound := spectral_cut_bound G g gap T
    exact hthreshold.trans ((by
      have hh := mul_le_mul_of_nonneg_left hmon hg
      simpa [mul_assoc] using hh : g*(r:ℝ)*(1-(r:ℝ)/(Fintype.card W:ℝ)) ≤
        g*(T.card:ℝ)*(1-(T.card:ℝ)/(Fintype.card W:ℝ))).trans hbound)
  by_cases hh : 2*S.card≤Fintype.card W
  · exact aux S hS hh
  · have hhalf : 2*Sᶜ.card≤Fintype.card W := by
      rw [Finset.card_compl]
      omega
    simpa [cutSize_compl G S] using aux Sᶜ hSc hhalf


theorem ordinary_threshold_scalar (N d g r x h M : ℝ)
    (hN : 0<N) (hd : 0<d) (hx : 4≤x) (hM : 0≤M)
    (hg : 8*d/9≤g) (hrlower : 9*N/(8*d)≤r)
    (hrupper : r-1<9*N/(8*d))
    (hrsmall : r/N≤1/x) (hdef : 9*M*N/(8*d)<h) :
    M*(r-1)<h ∧ N*(1-1/x)≤g*r*(1-r/N) := by
  constructor
  · have hh := mul_le_mul_of_nonneg_left hrupper.le hM
    calc
      _ ≤ M*(9*N/(8*d)) := hh
      _ = 9*M*N/(8*d) := by ring
      _ < _ := hdef
  · have hr : 0≤r := (div_nonneg (by positivity) (by positivity)).trans hrlower
    have hg' : 0≤g := (by positivity : 0≤8*d/9).trans hg
    have hprod : N≤g*r := by
      calc
        _ = (8*d/9)*(9*N/(8*d)) := by field_simp
        _ ≤ g*r := mul_le_mul hg hrlower (by positivity) hg'
    have hsmall : 0≤1-1/x := by
      have hx' : 0<x := by linarith
      exact sub_nonneg.mpr ((div_le_iff₀ hx').mpr (by linarith))
    exact mul_le_mul hprod (by linarith) hsmall (mul_nonneg hg' hr)

theorem generalized_threshold_scalar (N d g r h M : ℝ)
    (hN : 0<N) (hd : 0<d) (hM : 0≤M)
    (hg : 8*d/9≤g) (hrlower : 3*N/(2*d)≤r)
    (hrupper : r-1<3*N/(2*d))
    (hrsmall : r/N≤1/4) (hdef : 3*M*N/d<h) :
    M*(r-1)<h/2 ∧ N≤g*r*(1-r/N) := by
  constructor
  · have hh := mul_le_mul_of_nonneg_left hrupper.le hM
    have he : M*(3*N/(2*d)) = (3*M*N/d)/2 := by ring
    rw [he] at hh
    linarith
  · have hr : 0≤r := (div_nonneg (by positivity) (by positivity)).trans hrlower
    have hg' : 0≤g := (by positivity : 0≤8*d/9).trans hg
    have hprod : 4*N/3≤g*r := by
      calc
        _ = (8*d/9)*(3*N/(2*d)) := by field_simp; ring
        _ ≤ g*r := mul_le_mul hg hrlower (by positivity) hg'
    calc
      N = (4*N/3)*(3/4) := by ring
      _ ≤ g*r*(1-r/N) := mul_le_mul hprod (by linarith) (by norm_num) (mul_nonneg hg' hr)

end SpectralCut
end KneserFinite

#print axioms ConnectedEgg.connected_cross_of_nontrivial_set
#print axioms ConnectedEgg.singleton_connected
#print axioms ConnectedEgg.connected_finset_size
#print axioms ConnectedEgg.Egg
#print axioms ConnectedEgg.Hits
#print axioms ConnectedEgg.component_has_egg
#print axioms ConnectedEgg.Nonisolated
#print axioms ConnectedEgg.Isolated
#print axioms ConnectedEgg.EdgeComponent
#print axioms ConnectedEgg.nonisolated_card_eq
#print axioms ConnectedEgg.componentOf
#print axioms ConnectedEgg.embedComponentFiber
#print axioms ConnectedEgg.embedComponentFiber_injective
#print axioms ConnectedEgg.nonisolated_bound_if_no_egg
#print axioms ConnectedEgg.component_deficit_forces_egg
#print axioms ConnectedEgg.nonisolated_lower_from_isolated_max
#print axioms KneserFinite.InducedKG
#print axioms KneserFinite.EdgeComponent
#print axioms KneserFinite.leftEnd
#print axioms KneserFinite.rightEnd
#print axioms KneserFinite.edgeEnds
#print axioms KneserFinite.firstEnd
#print axioms KneserFinite.secondEnd
#print axioms KneserFinite.firstEnd_mem
#print axioms KneserFinite.secondEnd_mem
#print axioms KneserFinite.end_adj
#print axioms KneserFinite.pairA
#print axioms KneserFinite.pairB
#print axioms KneserFinite.pair_disjoint
#print axioms KneserFinite.pair_card_bounds
#print axioms KneserFinite.pairA_nonempty
#print axioms KneserFinite.offdiag_intersects
#print axioms KneserFinite.BollobasBound
#print axioms KneserFinite.doubled_component_bound
#print axioms KneserFinite.actual_component_deficit_egg
#print axioms KneserFinite.induced_egg_lift
#print axioms KneserFinite.uniform_egg_hitting_lower
#print axioms KneserFinite.uniform_egg_hitting_upper
#print axioms KneserFinite.uniform_egg_hitting_exact
#print axioms KneserFinite.SpectralCut.energy
#print axioms KneserFinite.SpectralCut.cutSize
#print axioms KneserFinite.SpectralCut.centered
#print axioms KneserFinite.SpectralCut.centered_mean
#print axioms KneserFinite.SpectralCut.centered_variance
#print axioms KneserFinite.SpectralCut.cutSize_real
#print axioms KneserFinite.SpectralCut.centered_energy
#print axioms KneserFinite.SpectralCut.spectral_cut_bound
#print axioms KneserFinite.SpectralCut.cutSize_compl
#print axioms KneserFinite.SpectralCut.egg_boundary_lower
#print axioms KneserFinite.SpectralCut.ordinary_threshold_scalar
#print axioms KneserFinite.SpectralCut.generalized_threshold_scalar
