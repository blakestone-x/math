import Sorting.ComponentReflect
namespace Sorting
variable {I : Type*} [Fintype I] [DecidableEq I]
set_option linter.unusedSectionVars false
set_option linter.unusedSimpArgs false
set_option linter.unusedVariables false
set_option linter.unnecessarySeqFocus false

def adj (F S : Layer I) (a b : I) : Prop := strict F S a b∨strict F S b a

theorem adj_symm {F S : Layer I} {a b : I} : adj F S a b→adj F S b a := Or.symm
theorem adj_ne {F S : Layer I} {a b : I} (h : adj F S a b) : a≠b :=
  h.elim And.left (fun h => h.1.symm)

theorem adj_edgeAt (F S : Layer I) (i : I) (hi : S.mate i≠i) : adj F S i (S.mate i) := by
  have h := S.edgeAt_edge i hi
  have he : strict F S (S.edgeAt i).1 (S.edgeAt i).2 :=
    ⟨h.2.1,fun b => S.run_admissible (F.run b) _ _ h⟩
  rcases S.edgeAt_endpoints i with ⟨h₁,h₂⟩|⟨h₁,h₂⟩ <;> rw [h₁,h₂] at he
  · exact Or.inl he
  · exact Or.inr he

theorem adj_inc_exists (F S : Layer I) {a b : I} (h : adj F S a b) :
    ∃ p∈inc (strictSet F S) a,(p=(a,b)∨p=(b,a)) := by
  rcases h with h|h
  · exact ⟨(a,b),(mem_inc _ _ _).2 ⟨(mem_strictSet _ _ _).2 h,Or.inl rfl⟩,Or.inl rfl⟩
  · exact ⟨(b,a),(mem_inc _ _ _).2 ⟨(mem_strictSet _ _ _).2 h,Or.inr rfl⟩,Or.inr rfl⟩

theorem adj_three_degree (F S : Layer I) {x a b c : I} (ha : adj F S x a) (hb : adj F S x b)
    (hc : adj F S x c) (hab : a≠b) (hac : a≠c) (hbc : b≠c) : 3≤deg F S x := by
  classical
  obtain ⟨p,hp,hpa⟩ := adj_inc_exists F S ha
  obtain ⟨q,hq,hqb⟩ := adj_inc_exists F S hb
  obtain ⟨r,hr,hrc⟩ := adj_inc_exists F S hc
  have distinct (u v : I) (h : u≠v) (hu : x≠u) (hv : x≠v)
      (p q : I×I) (hp : p=(x,u)∨p=(u,x)) (hq : q=(x,v)∨q=(v,x)) : p≠q := by
    rcases hp with rfl|rfl <;> rcases hq with rfl|rfl <;> simp [h,hu,hv,hu.symm,hv.symm]
  have hpq := distinct a b hab (adj_ne ha) (adj_ne hb) p q hpa hqb
  have hpr := distinct a c hac (adj_ne ha) (adj_ne hc) p r hpa hrc
  have hqr := distinct b c hbc (adj_ne hb) (adj_ne hc) q r hqb hrc
  have hsub : ({p,q,r}:Finset (I×I))⊆inc (strictSet F S) x := by intro z hz; simp at hz; rcases hz with rfl|rfl|rfl <;> assumption
  have hh := Finset.card_le_card hsub
  rw [Finset.card_insert_of_notMem (by simp [hpq,hpr]),Finset.card_insert_of_notMem (by simp [hqr]),Finset.card_singleton] at hh
  exact hh

theorem adj_two_degree (F S : Layer I) {x a b : I} (ha : adj F S x a) (hb : adj F S x b)
    (hne : a≠b) : 2≤deg F S x := by
  classical
  obtain ⟨p,hp,hpa⟩ := adj_inc_exists F S ha
  obtain ⟨q,hq,hqb⟩ := adj_inc_exists F S hb
  have hpq : p≠q := by
    rcases hpa with rfl|rfl <;> rcases hqb with rfl|rfl <;> simp [hne,adj_ne ha,adj_ne hb,(adj_ne ha).symm,(adj_ne hb).symm]
  have hsub : ({p,q}:Finset (I×I))⊆inc (strictSet F S) x := by intro z hz; simp at hz; rcases hz with rfl|rfl <;> assumption
  have hh := Finset.card_le_card hsub
  rw [Finset.card_insert_of_notMem (by simpa using hpq),Finset.card_singleton] at hh
  exact hh

theorem leaf_unique_neighbor (F S : Layer I) {x a b : I}
    (hd : deg F S x≤1) (ha : adj F S x a) (hb : adj F S x b) : a=b := by
  by_contra h
  have := adj_two_degree F S ha hb h
  omega

theorem degree_positive_of_adj (F S : Layer I) {x a : I} (h : adj F S x a) : 0<deg F S x := by
  obtain ⟨p,hp,_⟩ := adj_inc_exists F S h
  exact Finset.card_pos.mpr ⟨p,hp⟩

theorem degree_same (F S G T : Layer I) (h : ∀ i j,strict F S i j↔strict G T i j) (i : I) :
    deg F S i=deg G T i := by
  have he : strictSet F S=strictSet G T := by ext p; rw [mem_strictSet,mem_strictSet,h]
  unfold deg; rw [he]

def diff (S T : Layer I) (x : I) : Prop := S.mate x≠T.mate x

theorem diff_closed_S (S T : Layer I) : closed S {x | diff S T x} := by
  intro x h he
  apply h
  have hh : T.mate (S.mate x)=x := he.symm.trans (S.inv x)
  have hh' := congrArg T.mate hh
  rw [T.inv] at hh'
  exact hh'

theorem diff_closed_T (S T : Layer I) : closed T {x | diff S T x} := by
  intro x h he
  apply h
  have hh : S.mate (T.mate x)=x := he.trans (T.inv x)
  have hh' := congrArg S.mate hh
  rw [S.inv] at hh'
  exact hh'.symm

theorem diff_low_degree_edges (F S G T : Layer I) (hnF : noRepeat F S) (haF : noAligned F S)
    (hnG : noRepeat G T) (haG : noAligned G T)
    (h : ∀ i j,strict F S i j↔strict G T i j) {x y : I} (hx : diff S T x)
    (hd : deg F S x≤2) (he : adj F S x y) : y=S.mate x∨y=T.mate x := by
  have hdegree := degree_same F S G T h x
  have ht : T.mate x≠x→adj F S x (T.mate x) := by intro hh; have h' := adj_edgeAt G T x hh; exact h'.elim (fun h' => Or.inl ((h _ _).2 h')) (fun h' => Or.inr ((h _ _).2 h'))
  by_cases hs : S.mate x=x
  · have ht' : T.mate x≠x := fun h => hx (hs.trans h.symm)
    have hh := unmatched_degree_le_one F S hnF haF x hs
    exact Or.inr (leaf_unique_neighbor F S hh he (ht ht'))
  · by_cases ht' : T.mate x=x
    · have hh := unmatched_degree_le_one G T hnG haG x ht'
      rw [←hdegree] at hh
      exact Or.inl (leaf_unique_neighbor F S hh he (adj_edgeAt F S x hs))
    · by_contra! hn
      have hh := adj_three_degree F S (adj_edgeAt F S x hs) (ht ht') he hx hn.1.symm hn.2.symm
      omega

theorem degree_three_partners (F S G T : Layer I) (hnF : noRepeat F S) (haF : noAligned F S)
    (hnG : noRepeat G T) (haG : noAligned G T)
    (h : ∀ i j,strict F S i j↔strict G T i j) {x : I} (hx : diff S T x)
    (hd : 3≤deg F S x) :
    S.mate x≠x ∧ T.mate x≠x ∧ deg F S (S.mate x)=1 ∧ deg F S (T.mate x)=1 := by
  have hdegree := degree_same F S G T h x
  have hs : S.mate x≠x := fun he => by have hh := unmatched_degree_le_one F S hnF haF x he;omega
  have ht : T.mate x≠x := fun he => by have hh := unmatched_degree_le_one G T hnG haG x he;omega
  have h₁ := block_degree_sum_le_four F S hnF haF x hs
  have h₂ := block_degree_sum_le_four G T hnG haG x ht
  rw [←hdegree,←degree_same F S G T h (T.mate x)] at h₂
  have hp := degree_positive_of_adj F S (adj_symm (adj_edgeAt F S x hs))
  have hq := degree_positive_of_adj G T (adj_symm (adj_edgeAt G T x ht))
  rw [←degree_same F S G T h (T.mate x)] at hq
  exact ⟨hs,ht,by omega,by omega⟩

theorem degree_three_leaf_fixed_other (F S G T : Layer I) (hnF : noRepeat F S) (haF : noAligned F S)
    (hnG : noRepeat G T) (haG : noAligned G T) (h : ∀ i j,strict F S i j↔strict G T i j)
    {x : I} (hx : diff S T x) (hd : 3≤deg F S x) :
    T.mate (S.mate x)=S.mate x ∧ S.mate (T.mate x)=T.mate x := by
  obtain ⟨hs,ht,hds,hdt⟩ := degree_three_partners F S G T hnF haF hnG haG h hx hd
  constructor
  · by_contra! hn
    have h' := adj_edgeAt G T (S.mate x) hn
    have he : adj F S (S.mate x) (T.mate (S.mate x)) := h'.elim (fun h' => Or.inl ((h _ _).2 h')) (fun h' => Or.inr ((h _ _).2 h'))
    have hh := leaf_unique_neighbor F S (by omega : deg F S (S.mate x)≤1) he (adj_symm (adj_edgeAt F S x hs))
    exact hx ((T.inv.injective (by rw [hh,T.inv])).symm)
  · by_contra! hn
    have h' := adj_edgeAt G T x ht
    have hh' : adj F S x (T.mate x) := h'.elim (fun h' => Or.inl ((h _ _).2 h')) (fun h' => Or.inr ((h _ _).2 h'))
    have hh := leaf_unique_neighbor F S (by omega : deg F S (T.mate x)≤1) (adj_edgeAt F S (T.mate x) hn) (adj_symm hh')
    have he := congrArg S.mate hh
    rw [S.inv] at he
    exact hx he.symm
end Sorting

#print axioms Sorting.adj
#print axioms Sorting.adj_symm
#print axioms Sorting.adj_ne
#print axioms Sorting.adj_edgeAt
#print axioms Sorting.adj_inc_exists
#print axioms Sorting.adj_three_degree
#print axioms Sorting.adj_two_degree
#print axioms Sorting.leaf_unique_neighbor
#print axioms Sorting.degree_positive_of_adj
#print axioms Sorting.degree_same
#print axioms Sorting.diff
#print axioms Sorting.diff_closed_S
#print axioms Sorting.diff_closed_T
#print axioms Sorting.diff_low_degree_edges
#print axioms Sorting.degree_three_partners
#print axioms Sorting.degree_three_leaf_fixed_other
