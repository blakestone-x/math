/- Exact generalized Kneser KG(11,5,3) source Corollary 4.6 counterexample core.
Actual k-subset finite graph, 462 vertices, every degree281, independent family31;
explicit effective chip-firing certificate with degree431 for all target vertices.
Gonality definition bridge and AK exact alpha, source correction scope remain prose. -/
import Mathlib.Combinatorics.SimpleGraph.Finite
import Mathlib.Data.Finset.Powerset
import Mathlib.Logic.Equiv.Fintype
import Mathlib.Tactic

set_option maxRecDepth 10000
set_option maxHeartbeats 4000000
set_option linter.unnecessarySimpa false
namespace KneserFinite
open scoped BigOperators

def vertexSet (n k : ℕ) : Finset (Finset (Fin n)) :=
  (Finset.univ : Finset (Fin n)).powersetCard k

abbrev Vertex (n k : ℕ) := {s // s ∈ vertexSet n k}

theorem vertex_card {n k : ℕ} (A : Vertex n k) : A.1.card=k :=
  (Finset.mem_powersetCard.mp A.2).2

def KG (n k t : ℕ) : SimpleGraph (Vertex n k) where
  Adj A B := A≠B ∧ (A.1∩B.1).card<t
  symm := by intro A B h; exact ⟨Ne.symm h.1,by simpa [Finset.inter_comm] using h.2⟩
  loopless := ⟨by intro A h; exact h.1 rfl⟩

instance (n k t : ℕ) : DecidableRel (KG n k t).Adj :=
  fun A B => inferInstanceAs (Decidable (A≠B ∧ (A.1∩B.1).card<t))

theorem kg_adj_iff {n k t : ℕ} (ht : t≤k) (A B : Vertex n k) :
    (KG n k t).Adj A B ↔ (A.1∩B.1).card<t := by
  constructor
  · exact fun h => h.2
  · intro h
    refine ⟨?_,h⟩
    rintro rfl
    simpa [vertex_card,not_lt_of_ge ht] using h

theorem num_vertices (n k : ℕ) : Fintype.card (Vertex n k) = n.choose k := by
  rw [Fintype.card_coe]
  simp [vertexSet]

def U : Vertex 11 5 :=
  ⟨{0,1,2,3,4},Finset.mem_powersetCard.mpr ⟨Finset.subset_univ _,by decide⟩⟩

def bigFamily : Finset (Finset (Fin 11)) :=
  (vertexSet 11 5).filter fun A => 4≤(A∩U.1).card

def fixedNeighbors : Finset (Finset (Fin 11)) :=
  (vertexSet 11 5).filter fun A => (A∩U.1).card<3

theorem fixedNeighbors_card : fixedNeighbors.card=281 := by decide

theorem bigFamily_card : bigFamily.card=31 := by decide

theorem bigFamily_independent {A B : Vertex 11 5}
    (hA : A.1∈bigFamily) (hB : B.1∈bigFamily) : ¬ (KG 11 5 3).Adj A B := by
  have ha := (Finset.mem_filter.mp hA).2
  have hb := (Finset.mem_filter.mp hB).2
  have hsum := Finset.card_inter_add_card_union (A.1∩U.1) (B.1∩U.1)
  have hu : ((A.1∩U.1)∪(B.1∩U.1)).card≤U.1.card :=
    Finset.card_le_card (Finset.union_subset Finset.inter_subset_right Finset.inter_subset_right)
  have hi : ((A.1∩U.1)∩(B.1∩U.1)).card≤(A.1∩B.1).card := by
    apply Finset.card_le_card
    intro x hx
    simp only [Finset.mem_inter] at hx ⊢
    exact ⟨hx.1.1,hx.2.1⟩
  have hU := vertex_card U
  intro h
  have hh := h.2
  omega

def mapVertex {n k : ℕ} (e : Equiv.Perm (Fin n)) (A : Vertex n k) : Vertex n k :=
  ⟨A.1.map e.toEmbedding,Finset.mem_powersetCard.mpr ⟨Finset.subset_univ _,by simp [vertex_card]⟩⟩

def vertexEquiv {n k : ℕ} (e : Equiv.Perm (Fin n)) : Vertex n k ≃ Vertex n k where
  toFun := mapVertex e
  invFun := mapVertex e.symm
  left_inv := by intro A; apply Subtype.ext; simp [mapVertex,Finset.map_map]
  right_inv := by intro A; apply Subtype.ext; simp [mapVertex,Finset.map_map]

theorem mapVertex_adj {n k t : ℕ} (e : Equiv.Perm (Fin n)) (A B : Vertex n k) :
    (KG n k t).Adj (mapVertex e A) (mapVertex e B) ↔ (KG n k t).Adj A B := by
  change (mapVertex e A ≠ mapVertex e B ∧ ((A.1.map e.toEmbedding) ∩ (B.1.map e.toEmbedding)).card<t) ↔ (A≠B ∧ (A.1∩B.1).card<t)
  rw [← Finset.map_inter,Finset.card_map]
  have hi : mapVertex e A ≠ mapVertex e B ↔ A≠B := (vertexEquiv e).injective.ne_iff
  exact and_congr_left' hi

theorem vertex_transitive {n k : ℕ} (A B : Vertex n k) :
    ∃ e : Equiv.Perm (Fin n), mapVertex e A=B := by
  obtain ⟨e,he⟩ := Equiv.Perm.exists_map_finset_eq A.1 B.1 ((vertex_card A).trans (vertex_card B).symm)
  exact ⟨e,Subtype.ext he⟩



theorem U_degree : (KG 11 5 3).degree U=281 := by
  rw [← fixedNeighbors_card,SimpleGraph.degree,← Fintype.card_coe,← Fintype.card_coe]
  apply Fintype.card_congr
  refine ⟨fun A=>⟨A.1.1,Finset.mem_filter.mpr ⟨A.1.2,?_⟩⟩,
    fun A=>⟨⟨A.1,(Finset.mem_filter.mp A.2).1⟩,?_⟩,?_,?_⟩
  · have ha := (SimpleGraph.mem_neighborFinset _ _ _).mp A.2
    simpa [Finset.inter_comm] using (kg_adj_iff (by decide : 3≤5) U A.1).mp ha
  · apply (SimpleGraph.mem_neighborFinset _ _ _).mpr
    apply (kg_adj_iff (by decide : 3≤5) U _).mpr
    simpa [Finset.inter_comm] using (Finset.mem_filter.mp A.2).2
  · intro A; rfl
  · intro A; rfl

theorem degree_mapVertex {n k t : ℕ} (e : Equiv.Perm (Fin n)) (A : Vertex n k) :
    (KG n k t).degree (mapVertex e A) = (KG n k t).degree A := by
  rw [SimpleGraph.degree,SimpleGraph.degree,← Fintype.card_coe,← Fintype.card_coe]
  apply Fintype.card_congr
  let E := vertexEquiv (k := k) e
  refine ⟨fun B => ⟨E.symm B.1,?_⟩,fun B => ⟨E B.1,?_⟩,?_,?_⟩
  · apply (SimpleGraph.mem_neighborFinset _ _ _).mpr
    apply (mapVertex_adj e A (E.symm B.1)).mp
    change (KG n k t).Adj (E A) (E (E.symm B.1))
    simpa only [Equiv.apply_symm_apply] using (SimpleGraph.mem_neighborFinset _ _ _).mp B.2
  · exact (SimpleGraph.mem_neighborFinset _ _ _).mpr
      ((mapVertex_adj e A B.1).mpr ((SimpleGraph.mem_neighborFinset _ _ _).mp B.2))
  · intro B; exact Subtype.ext (E.apply_symm_apply B.1)
  · intro B; exact Subtype.ext (E.symm_apply_apply B.1)

theorem all_degree_281 (A : Vertex 11 5) : (KG 11 5 3).degree A=281 := by
  obtain ⟨e,he⟩ := vertex_transitive A U
  have hd := degree_mapVertex (t := 3) e A
  rw [he,U_degree] at hd
  exact hd.symm

def familyVertices : Finset (Vertex 11 5) :=
  Finset.univ.filter fun A => A.1∈bigFamily

theorem familyVertices_card : familyVertices.card=31 := by
  rw [← bigFamily_card,← Fintype.card_coe,← Fintype.card_coe]
  apply Fintype.card_congr
  refine ⟨fun A=>⟨A.1.1,(Finset.mem_filter.mp A.2).2⟩,
    fun A=>⟨⟨A.1,(Finset.mem_filter.mp A.2).1⟩,Finset.mem_filter.mpr ⟨Finset.mem_univ _,A.2⟩⟩,
    fun _=>rfl,fun _=>rfl⟩

section ChipFiring
variable {W : Type*} [Fintype W] [DecidableEq W] (G : SimpleGraph W) [DecidableRel G.Adj]

def Independent (D : Finset W) : Prop := ∀ ⦃u v⦄, u∈D → v∈D → ¬G.Adj u v

def complementChips (D : Finset W) (u : W) : ℤ := if u∈D then 0 else 1

def fireExcept (v u : W) : ℤ := if u=v then 0 else 1

def fire (D f : W → ℤ) (u : W) : ℤ :=
  D u - (G.degree u : ℤ)*f u + ∑ w ∈ G.neighborFinset u, f w

theorem fireExcept_sum (u v : W) :
    (∑ w ∈ G.neighborFinset u, fireExcept v w) =
    (G.degree u : ℤ) - (if G.Adj u v then 1 else 0) := by
  classical
  have h (w : W) : fireExcept v w = (1 : ℤ) - if w=v then 1 else 0 := by
    unfold fireExcept; split <;> simp_all
  simp_rw [h]
  rw [Finset.sum_sub_distrib]
  simp only [Finset.sum_const,nsmul_eq_mul,mul_one,Finset.sum_ite_eq',SimpleGraph.mem_neighborFinset,SimpleGraph.card_neighborFinset_eq_degree]

theorem fireExcept_target (D : W → ℤ) (v : W) :
    fire G D (fireExcept v) v = D v + G.degree v := by
  rw [fire,fireExcept_sum]
  simp [fireExcept]

theorem fireExcept_other (D : W → ℤ) {u v : W} (hne : u≠v) :
    fire G D (fireExcept v) u = D u - (if G.Adj u v then 1 else 0) := by
  rw [fire,fireExcept_sum]
  simp [fireExcept,hne]

theorem independent_complement_effective (D : Finset W) (hD : Independent G D)
    (v : W) (hv : v∈D) (hdeg : 0<G.degree v) :
    (∀ u,0≤fire G (complementChips D) (fireExcept v) u) ∧
      1≤fire G (complementChips D) (fireExcept v) v := by
  have h1 : 1≤fire G (complementChips D) (fireExcept v) v := by
    rw [fireExcept_target]
    simp [complementChips,hv]
    exact_mod_cast hdeg
  refine ⟨?_,h1⟩
  intro u
  by_cases he : u=v
  · rw [he]; omega
  · rw [fireExcept_other G _ he]
    by_cases h : G.Adj u v
    · have hn : u∉D := fun hu => hD hu hv h
      simp [complementChips,hn,h]
    · by_cases hu : u∈D <;> simp [complementChips,hu,h]

theorem complementChips_degree (D : Finset W) :
    (∑ u,complementChips D u) = (Fintype.card W : ℤ)-D.card := by
  have h (u : W) : complementChips D u = (1 : ℤ) - if u∈D then 1 else 0 := by
    unfold complementChips; split <;> simp_all
  simp_rw [h,Finset.sum_sub_distrib]
  simp [Finset.sum_ite_mem]

def RankOneCertificate (D : W → ℤ) : Prop :=
  (∀ u,0≤D u) ∧ ∀ v, ∃ f : W → ℤ, (∀ u,0≤fire G D f u) ∧ 1≤fire G D f v

theorem independent_complement_rank_one (D : Finset W) (hD : Independent G D)
    (hdeg : ∀ v,0<G.degree v) : RankOneCertificate G (complementChips D) := by
  constructor
  · intro u; unfold complementChips; split <;> norm_num
  · intro v
    by_cases hv : v∈D
    · exact ⟨fireExcept v,independent_complement_effective G D hD v hv (hdeg v)⟩
    · refine ⟨fun _=>0,?_,?_⟩
      · intro u; simp [fire]; unfold complementChips; split <;> norm_num
      · simp [fire,complementChips,hv]

end ChipFiring

theorem actual_431_certificate :
    Fintype.card (Vertex 11 5)=462 ∧
    (∀ v : Vertex 11 5,(KG 11 5 3).degree v=281) ∧
    (∃ D : Vertex 11 5 → ℤ,(∑ u,D u)=431 ∧ RankOneCertificate (KG 11 5 3) D) := by
  refine ⟨by rw [num_vertices]; decide,all_degree_281,complementChips familyVertices,?_,?_⟩
  · rw [complementChips_degree,num_vertices,familyVertices_card]; decide
  · apply independent_complement_rank_one
    · intro u v hu hv
      exact bigFamily_independent (Finset.mem_filter.mp hu).2 (Finset.mem_filter.mp hv).2
    · intro v; rw [all_degree_281]; decide

end KneserFinite

#print axioms KneserFinite.vertexSet
#print axioms KneserFinite.Vertex
#print axioms KneserFinite.vertex_card
#print axioms KneserFinite.KG
#print axioms KneserFinite.kg_adj_iff
#print axioms KneserFinite.num_vertices
#print axioms KneserFinite.U
#print axioms KneserFinite.bigFamily
#print axioms KneserFinite.fixedNeighbors
#print axioms KneserFinite.fixedNeighbors_card
#print axioms KneserFinite.bigFamily_card
#print axioms KneserFinite.bigFamily_independent
#print axioms KneserFinite.mapVertex
#print axioms KneserFinite.vertexEquiv
#print axioms KneserFinite.mapVertex_adj
#print axioms KneserFinite.vertex_transitive
#print axioms KneserFinite.U_degree
#print axioms KneserFinite.degree_mapVertex
#print axioms KneserFinite.all_degree_281
#print axioms KneserFinite.familyVertices
#print axioms KneserFinite.familyVertices_card
#print axioms KneserFinite.Independent
#print axioms KneserFinite.complementChips
#print axioms KneserFinite.fireExcept
#print axioms KneserFinite.fire
#print axioms KneserFinite.fireExcept_sum
#print axioms KneserFinite.fireExcept_target
#print axioms KneserFinite.fireExcept_other
#print axioms KneserFinite.independent_complement_effective
#print axioms KneserFinite.complementChips_degree
#print axioms KneserFinite.RankOneCertificate
#print axioms KneserFinite.independent_complement_rank_one
#print axioms KneserFinite.actual_431_certificate
