import Critical
import Mathlib.Combinatorics.SimpleGraph.Clique
import Mathlib.Data.Nat.Lattice
namespace DomCrit
open Finset SimpleGraph Kind

noncomputable def gammaC {W:Type*} [DecidableEq W] (G:SimpleGraph W):ℕ :=
  sInf {n:ℕ|∃ D:Finset W,CD G D∧D.card=n}

theorem gammaC_le {W:Type*} [DecidableEq W] {G:SimpleGraph W} {D:Finset W} (h:CD G D):
    gammaC G≤D.card := Nat.sInf_le ⟨D,h,rfl⟩

theorem gammaC_attain {W:Type*} [DecidableEq W] {G:SimpleGraph W}
    (h:∃ D:Finset W,CD G D):∃ D:Finset W,CD G D∧D.card=gammaC G:=by
  obtain ⟨D,hD⟩:=h
  exact Nat.sInf_mem (s:={n:ℕ|∃ D:Finset W,CD G D∧D.card=n}) ⟨D.card,D,hD,rfl⟩

theorem base_gammaC {r:ℕ} (hr:2≤r):gammaC (base r)=3*r:=by
  obtain ⟨D,hD,hcard⟩:=base_CD_upper (by omega : 0<r)
  have hupper:=gammaC_le hD
  rw [hcard] at hupper
  obtain ⟨S,hS,hScard⟩:=gammaC_attain ⟨D,hD⟩
  have hlower:=base_CD_lower hr hS
  rw [hScard] at hlower
  exact le_antisymm hupper hlower

theorem CD_connected {W:Type*} [DecidableEq W] {G:SimpleGraph W} {D:Finset W}
    (h:CD G D):G.Connected:=by
  let hom:(G.induce (D:Set W))→g G:=⟨Subtype.val,fun he=>he⟩
  obtain ⟨u⟩:=h.1.nonempty
  rw [connected_iff_exists_forall_reachable]
  refine ⟨u.1,?_⟩
  intro v
  rcases h.2 v with hv|⟨w,hw,he⟩
  · have hh:=(h.1 u ⟨v,hv⟩).map hom
    exact hh
  · have hh: G.Reachable u.1 w := (h.1 u ⟨w,hw⟩).map hom
    exact hh.trans he.symm.reachable

def critical {W:Type*} [DecidableEq W] (G:SimpleGraph W) (k:ℕ):Prop:=
  G.Connected ∧ gammaC G=k ∧ ∀ u v:W,u≠v → ¬ G.Adj u v → gammaC (addEdge G u v)<k

theorem base_critical {r:ℕ} (hr:2≤r):critical (base r) (3*r):=by
  obtain ⟨D,hD,_⟩:=base_CD_upper (by omega : 0<r)
  refine ⟨CD_connected hD,base_gammaC hr,?_⟩
  intro u v hne hn
  obtain ⟨S,hS,hScard⟩:=every_nonedge_decreases hr u v hne hn
  exact (gammaC_le hS).trans_lt hScard

def Cset (r:ℕ):Finset (V r):=ends (fun _=>false)∪ends (fun _=>true)
def Iset (r:ℕ):Finset (V r):=arms (fun _=>false)∪arms (fun _=>true)

theorem Cset_mem {r:ℕ} {u:V r} (h:u∈Cset r):IsC u.2:=by
  rcases mem_union.mp h with h|h
  · obtain ⟨i,_,hi⟩:=mem_image.mp h
    rw [← hi]; exact C_endpoint false
  · obtain ⟨i,_,hi⟩:=mem_image.mp h
    rw [← hi]; exact C_endpoint true

theorem Iset_mem {r:ℕ} {u:V r} (h:u∈Iset r):IsI u.2:=by
  rcases mem_union.mp h with h|h
  · obtain ⟨i,_,hi⟩:=mem_image.mp h
    rw [← hi]; exact I_arm false
  · obtain ⟨i,_,hi⟩:=mem_image.mp h
    rw [← hi]; exact I_arm true

theorem Cset_card (r:ℕ):(Cset r).card=2*r:=by
  have hd:Disjoint (ends (r:=r) (fun _=>false)) (ends (fun _=>true)):=by
    rw [Finset.disjoint_left]
    intro u hu hv
    obtain ⟨i,_,hi⟩:=mem_image.mp hu
    obtain ⟨j,_,hj⟩:=mem_image.mp hv
    have he:=congrArg Prod.snd (hi.trans hj.symm)
    exact endpoint_flip_ne true he
  unfold Cset
  rw [card_union_of_disjoint hd,ends_card,ends_card]
  omega

theorem Iset_card (r:ℕ):(Iset r).card=2*r:=by
  have hd:Disjoint (arms (r:=r) (fun _=>false)) (arms (fun _=>true)):=by
    rw [Finset.disjoint_left]
    intro u hu hv
    obtain ⟨i,_,hi⟩:=mem_image.mp hu
    obtain ⟨j,_,hj⟩:=mem_image.mp hv
    have he:=congrArg Prod.snd (hi.trans hj.symm)
    exact arm_flip_ne true he
  unfold Iset
  rw [card_union_of_disjoint hd,arms_card,arms_card]
  omega

theorem Cset_clique (r:ℕ):(base r).IsClique (Cset r:Set (V r)):=by
  intro u hu v hv hne
  exact base_clique (Cset_mem hu) (Cset_mem hv) hne

theorem Iset_indep (r:ℕ):(base r).IsIndepSet (Iset r:Set (V r)):=by
  intro u hu v hv _
  exact base_I_indep (Iset_mem hu) (Iset_mem hv)

theorem cardinal_kind:Fintype.card Kind=5:=by decide
theorem cardinal_vertices (r:ℕ):Fintype.card (V r)=5*r:=by
  rw [Fintype.card_prod,Fintype.card_fin,cardinal_kind]
  omega

theorem independence_clique_lower (r:ℕ):4*r≤(base r).indepNum+(base r).cliqueNum:=by
  have hC:(Cset r).card≤(base r).cliqueNum:=(Cset_clique r).card_le_cliqueNum
  have hI:(Iset r).card≤(base r).indepNum:=(Iset_indep r).card_le_indepNum
  rw [Cset_card] at hC
  rw [Iset_card] at hI
  omega

theorem unbounded_gap (r:ℕ) (hr:4≤r):
    Fintype.card (V r)-gammaC (base r)/2+1+(r/2-1)≤(base r).indepNum+(base r).cliqueNum:=by
  rw [cardinal_vertices,base_gammaC (by omega)]
  have h:=independence_clique_lower r
  omega

theorem full_counterexample (r:ℕ) (hr:4≤r):
    critical (base r) (3*r)∧Fintype.card (V r)=5*r∧
      Fintype.card (V r)-gammaC (base r)/2+1<(base r).indepNum+(base r).cliqueNum:=by
  refine ⟨base_critical (by omega),cardinal_vertices r,?_⟩
  have h:=unbounded_gap r hr
  omega

end DomCrit

#print axioms DomCrit.gammaC_le
#print axioms DomCrit.gammaC_attain
#print axioms DomCrit.base_gammaC
#print axioms DomCrit.CD_connected
#print axioms DomCrit.base_critical
#print axioms DomCrit.Cset_mem
#print axioms DomCrit.Iset_mem
#print axioms DomCrit.Cset_card
#print axioms DomCrit.Iset_card
#print axioms DomCrit.Cset_clique
#print axioms DomCrit.Iset_indep
#print axioms DomCrit.cardinal_kind
#print axioms DomCrit.cardinal_vertices
#print axioms DomCrit.independence_clique_lower
#print axioms DomCrit.unbounded_gap
#print axioms DomCrit.full_counterexample
