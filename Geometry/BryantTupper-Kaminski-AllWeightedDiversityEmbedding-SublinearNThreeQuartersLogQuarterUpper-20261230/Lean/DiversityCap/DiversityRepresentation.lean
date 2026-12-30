import DiversityHypergraph
open scoped BigOperators
noncomputable section
open Classical
namespace DiversityHypergraph
universe u
variable {V:Type u} [Fintype V] [DecidableEq V]

section Representation
open DiversityCap

structure FiniteDiversity (V:Type u) [DecidableEq V] where
  val : Finset V→ℝ
  nonneg : ∀A,0≤val A
  empty : val ∅=0
  singleton : ∀x,val {x}=0
  triangle : ∀ A B C:Finset V,C.Nonempty→val (A∪B)≤val (A∪C)+val (B∪C)

omit [Fintype V] in
theorem diversity_insert_mono (δ:FiniteDiversity V) (A:Finset V) (x:V) :
    δ.val A≤δ.val (insert x A) := by
  have hh:=δ.triangle A ∅ {x} (Finset.singleton_nonempty x)
  simp [Finset.union_comm A _,δ.singleton x] at hh
  exact hh

omit [Fintype V] in
theorem diversity_mono (δ:FiniteDiversity V) {A B:Finset V} (h:A⊆B) :
    δ.val A≤δ.val B := by
  have hgen (T:Finset V) : δ.val A≤δ.val (A∪T) := by
    induction T using Finset.induction_on with
    | empty => simp
    | @insert t T ht ih =>
      exact ih.trans (by
        simpa [Finset.union_insert] using diversity_insert_mono δ (A∪T) t)
  simpa [Finset.union_eq_right.mpr h] using hgen B

omit [Fintype V] in
theorem diversity_subadditive (δ:FiniteDiversity V) {A B:Finset V}
    (h:∃x,x∈A∧x∈B) : δ.val (A∪B)≤δ.val A+δ.val B := by
  obtain ⟨x,hx,hy⟩:=h
  have hh:=δ.triangle A B {x} (Finset.singleton_nonempty x)
  simpa [Finset.union_comm A {x},Finset.union_comm B {x},Finset.insert_eq_of_mem hx,Finset.insert_eq_of_mem hy] using hh

def spanVertices (a:V) (S:Finset (Finset V)) : Finset V :=
  insert a (S.biUnion id)

omit [Fintype V] in
theorem spanVertices_insert (a:V) (S:Finset (Finset V)) (e:Finset V) :
    spanVertices a (insert e S)=spanVertices a S∪e := by
  unfold spanVertices
  rw [Finset.biUnion_insert]
  ext x
  simp only [Finset.mem_insert,Finset.mem_union,id_eq]
  tauto

/-- The cost of every connected complete-hypergraph cover dominates the
    original diversity. Expand a maximal reachable union without reusing
    an edge; no repeated edge costs are charged. -/
theorem diversity_cover_lower (δ:FiniteDiversity V) (A:Finset V) (F:Finset (Finset V))
    (h:Cover id F A) : δ.val A≤cost δ.val F := by
  by_cases hA:A=∅
  · rw [hA,δ.empty]
    exact cost_nonneg _ δ.nonneg _
  · obtain ⟨a,ha⟩:=Finset.nonempty_iff_ne_empty.2 hA
    let Good:Finset (Finset (Finset V)):=
      Finset.univ.filter fun S=>S⊆F ∧ δ.val (spanVertices a S)≤cost δ.val S
    have hne:Good.Nonempty:=by
      refine ⟨∅,Finset.mem_filter.2 ⟨Finset.mem_univ _,Finset.empty_subset _,?_⟩⟩
      simp [spanVertices,cost,δ.singleton]
    obtain ⟨S,hS,hmax⟩:=Finset.exists_max_image Good (fun S=>(spanVertices a S).card) hne
    have hsub:S⊆F:=(Finset.mem_filter.1 hS).2.1
    have hb:δ.val (spanVertices a S)≤cost δ.val S:=(Finset.mem_filter.1 hS).2.2
    have hclosed:∀ e∈F,∀ x∈spanVertices a S,∀ y∈e,x∈e→y∈spanVertices a S:=by
      intro e he x hx y hy hxe
      by_contra hny
      have hne:e∉S:=by
        intro hh
        exact hny (Finset.mem_insert_of_mem (Finset.mem_biUnion.2 ⟨e,hh,hy⟩))
      have hnew:insert e S∈Good:=by
        refine Finset.mem_filter.2 ⟨Finset.mem_univ _,Finset.insert_subset he hsub,?_⟩
        rw [spanVertices_insert,cost,Finset.sum_insert hne]
        have hh:=diversity_subadditive δ ⟨x,hx,hxe⟩
        unfold cost at hb
        linarith
      have hs:spanVertices a S⊂spanVertices a (insert e S):=by
        rw [spanVertices_insert]
        apply Finset.ssubset_iff_subset_ne.mpr
        refine ⟨Finset.subset_union_left,?_⟩
        intro hh
        exact hny (hh ▸ Finset.mem_union_right _ hy)
      have hlt:=Finset.card_lt_card hs
      have hle:=hmax (insert e S) hnew
      omega
    have hr:∀ b,Reach id F a b→b∈spanVertices a S:=by
      intro b hh
      induction hh with
      | refl => exact Finset.mem_insert_self _ _
      | step _ e he hv hz ih => exact hclosed e he _ ih _ hz hv
    have hAs:A⊆spanVertices a S:=fun b hb=>hr _ (h _ ha _ hb)
    exact (diversity_mono δ hAs).trans (hb.trans (Finset.sum_le_sum_of_subset_of_nonneg hsub (fun e _ _=>δ.nonneg e)))

omit [Fintype V] [DecidableEq V] in
theorem diversity_complete_cover (A:Finset V) : Cover (id:Finset V→Finset V) {A} A := by
  intro a ha b hb
  exact .step (.refl _) A (Finset.mem_singleton_self _) ha hb

/-- Direct full finite-diversity version of the weighted transfer. -/
theorem finite_diversity_transfer (δ:FiniteDiversity V) (D:ℝ) (hD:0<D)
    (hn:0<Fintype.card V) (hU:UnweightedInput.{u,u} (Fintype.card V) D) :
    ∃ W:(V→Bool)→ℝ,(∀c,0≤W c) ∧
      ∀ A:Finset V, δ.val A≤cutSum W id A ∧
        cutSum W id A≤32*capFactor*Real.sqrt ((Fintype.card V:ℝ)*D)*δ.val A := by
  have hconn:∀ x y:V,Reach (id:Finset V→Finset V) Finset.univ x y:=by
    intro x y
    exact .step (.refl _) Finset.univ (Finset.mem_univ _) (Finset.mem_univ _) (Finset.mem_univ _)
  obtain ⟨W,hW,hlo,hhi⟩:=weighted_transfer D hD hn hU (id:Finset V→Finset V) δ.val δ.nonneg hconn
  refine ⟨W,hW,fun A=>⟨?_,?_⟩⟩
  · obtain ⟨F,hF,hcost⟩:=hlo A
    exact (diversity_cover_lower δ A F hF).trans hcost
  · have h:=hhi A {A} (diversity_complete_cover A)
    simpa [cost] using h

end Representation

end DiversityHypergraph

#print axioms DiversityHypergraph.diversity_insert_mono
#print axioms DiversityHypergraph.diversity_mono
#print axioms DiversityHypergraph.diversity_subadditive
#print axioms DiversityHypergraph.spanVertices_insert
#print axioms DiversityHypergraph.diversity_cover_lower
#print axioms DiversityHypergraph.diversity_complete_cover
#print axioms DiversityHypergraph.finite_diversity_transfer
