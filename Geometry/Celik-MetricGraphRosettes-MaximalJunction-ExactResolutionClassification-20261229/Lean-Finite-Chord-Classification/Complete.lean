import Half
namespace Celik
open Finset
open Tree

def interleave (e f : ℕ×ℕ) : Prop :=
  (e.1<f.1 ∧ f.1<e.2 ∧ e.2<f.2) ∨ (f.1<e.1 ∧ e.1<f.2 ∧ f.2<e.2)

def noncrossing (S : Finset (ℕ×ℕ)) : Prop :=
    ∀e∈S,∀f∈S,¬interleave e f

def bounded (a n : ℕ) (S : Finset (ℕ×ℕ)) : Prop :=
    ∀e∈S,a≤e.1 ∧ e.1+2≤e.2 ∧ e.2≤a+n+1

theorem interval_noncrossing (t : Tree Unit) (a : ℕ) :
    noncrossing (intervalEdges t a) := by
  induction t generalizing a with
  | nil => simp [noncrossing,intervalEdges]
  | node u l r ihl ihr =>
    intro e he f hf
    have heB := edge_bounds (.node u l r) a e he
    have hfB := edge_bounds (.node u l r) a f hf
    simp only [intervalEdges,mem_insert,mem_union] at he hf
    simp only [Tree.numNodes] at heB hfB
    rcases he with rfl|he|he
    · intro h
      unfold interleave at h
      rcases h with h|h <;> omega
    · rcases hf with rfl|hf|hf
      · intro h
        unfold interleave at h
        rcases h with h|h <;> omega
      · exact ihl a e he f hf
      · have hL := edge_bounds l a e he
        have hR := edge_bounds r (a+l.numNodes+1) f hf
        intro h
        rcases h with h|h <;> omega
    · rcases hf with rfl|hf|hf
      · intro h
        unfold interleave at h
        rcases h with h|h <;> omega
      · have hR := edge_bounds r (a+l.numNodes+1) e he
        have hL := edge_bounds l a f hf
        intro h
        rcases h with h|h <;> omega
      · exact ihr (a+l.numNodes+1) e he f hf

theorem insert_base_valid (a n : ℕ) (hn : 0<n) (S : Finset (ℕ×ℕ))
    (hb : bounded a n S) (hnc : noncrossing S) :
    bounded a n (insert (a,a+n+1) S) ∧ noncrossing (insert (a,a+n+1) S) := by
  have hB : bounded a n (insert (a,a+n+1) S) := by
    intro e he
    rcases mem_insert.mp he with rfl|he
    · simp; omega
    · exact hb e he
  refine ⟨hB,?_⟩
  intro e he f hf
  have heB := hB e he
  have hfB := hB f hf
  rcases mem_insert.mp he with rfl|he
  · intro h
    rcases h with h|h <;> omega
  · rcases mem_insert.mp hf with rfl|hf
    · intro h
      rcases h with h|h <;> omega
    · exact hnc e he f hf

/- Decompose a bounded noncrossing set containing its base. Select the
   largest endpoint of a proper edge incident to its left endpoint,
   with default a+1; all remaining edges lie in one half interval. -/
theorem split_family (a n : ℕ) (hn : 0<n) (S : Finset (ℕ×ℕ))
    (hb : bounded a n S) (hnc : noncrossing S) (hbase : (a,a+n+1)∈S) :
    ∃m : ℕ,a<m ∧ m<a+n+1 ∧
      let L := S.filter (fun e => e.2≤m)
      let R := S.filter (fun e => m≤e.1)
      S=insert (a,a+n+1) (L∪R) ∧ Disjoint L R ∧
      (a,a+n+1)∉L∪R ∧ bounded a (m-a-1) L ∧
      bounded m (a+n+1-m-1) R ∧ noncrossing L ∧ noncrossing R := by
  classical
  let V := insert (a+1) ((S.filter (fun e => e.1=a ∧ e.2<a+n+1)).image Prod.snd)
  have hV : V.Nonempty := ⟨a+1,mem_insert_self _ _⟩
  let m := V.max' hV
  have hmV : m∈V := max'_mem _ _
  have hmlo : a+1≤m := le_max' V _ (mem_insert_self _ _)
  have hmhi : m<a+n+1 := by
    rcases mem_insert.mp hmV with h|h
    · omega
    · obtain ⟨e,he,hval⟩ := mem_image.mp h
      have hh := (mem_filter.mp he).2.2
      omega
  have hroot : a+1<m → (a,m)∈S := by
    intro h
    rcases mem_insert.mp hmV with hh|hh
    · omega
    · obtain ⟨e,he,hm⟩ := mem_image.mp hh
      have h1 := (mem_filter.mp he).2.1
      have hEq : e=(a,m) := Prod.ext h1 hm
      rw [←hEq]
      exact (mem_filter.mp he).1
  let L := S.filter (fun e => e.2≤m)
  let R := S.filter (fun e => m≤e.1)
  have hLS : L⊆S := filter_subset _ _
  have hRS : R⊆S := filter_subset _ _
  refine ⟨m,by omega,hmhi,?_,?_,?_,?_,?_,?_,?_⟩
  · ext e
    constructor
    · intro he
      by_cases heq : e=(a,a+n+1)
      · exact mem_insert.mpr (Or.inl heq)
      · apply mem_insert_of_mem
        by_cases hL : e.2≤m
        · exact mem_union_left _ (mem_filter.mpr ⟨he,hL⟩)
        · by_cases hR : m≤e.1
          · exact mem_union_right _ (mem_filter.mpr ⟨he,hR⟩)
          · exfalso
            have heB := hb e he
            by_cases hleft : e.1=a
            · have hright : e.2<a+n+1 := by
                by_contra! hn
                apply heq
                exact Prod.ext hleft (by omega)
              have hve : e.2∈V := mem_insert_of_mem (mem_image.mpr
                ⟨e,mem_filter.mpr ⟨he,hleft,hright⟩,rfl⟩)
              have := le_max' V _ hve
              change e.2≤m at this
              omega
            · have hm : a+1<m := by omega
              exact hnc (a,m) (hroot hm) e he (Or.inl ⟨by omega,by omega,by omega⟩)
    · intro he
      rcases mem_insert.mp he with rfl|he
      · exact hbase
      · rcases mem_union.mp he with he|he
        · exact hLS he
        · exact hRS he
  · apply disjoint_left.mpr
    intro e hL hR
    have hl := (mem_filter.mp hL).2
    have hr := (mem_filter.mp hR).2
    have he := hb e (hLS hL)
    omega
  · intro h
    rcases mem_union.mp h with h|h
    · have hh := (mem_filter.mp h).2
      simp at hh
      omega
    · have hh := (mem_filter.mp h).2
      simp at hh
      omega
  · intro e he
    have hL := (mem_filter.mp he).2
    have h := hb e (hLS he)
    omega
  · intro e he
    have hR := (mem_filter.mp he).2
    have h := hb e (hRS he)
    omega
  · exact fun e he f hf => hnc e (hLS he) f (hLS hf)
  · exact fun e he f hf => hnc e (hRS he) f (hRS hf)

/- Every bounded noncrossing interval family has at most n chords.
   Equality forces complete recursive triangulation; this is the converse
   to the actual intervalEdges construction, not merely a grammar count. -/
theorem complete_interval (n a : ℕ) (S : Finset (ℕ×ℕ))
    (hb : bounded a n S) (hnc : noncrossing S) :
    S.card≤n ∧ (S.card=n → ∃t : Tree Unit,t.numNodes=n ∧ intervalEdges t a=S) := by
  induction n using Nat.strong_induction_on generalizing a S with
  | h n ih =>
    by_cases hn : n=0
    · subst n
      have hS : S=∅ := by
        apply eq_empty_iff_forall_notMem.mpr
        intro e he
        have h := hb e he
        omega
      rw [hS]
      exact ⟨by simp,fun _ => ⟨.nil,rfl,rfl⟩⟩
    · let S' := insert (a,a+n+1) S
      have hv := insert_base_valid a n (by omega) S hb hnc
      obtain ⟨m,hmlo,hmhi,hdecomp,hdis,hbn,hL,hR,hLn,hRn⟩ :=
        split_family a n (by omega) S' hv.1 hv.2 (mem_insert_self _ _)
      let L := S'.filter (fun e => e.2≤m)
      let R := S'.filter (fun e => m≤e.1)
      let nl := m-a-1
      let nr := a+n+1-m-1
      have hsum : nl+nr+1=n := by dsimp [nl,nr]; omega
      have hm : a+nl+1=m := by dsimp [nl]; omega
      have hn' : a+nl+nr+2=a+n+1 := by omega
      have hl := ih nl (by omega) a L hL hLn
      have hr := ih nr (by omega) m R hR hRn
      have hc : S'.card=L.card+R.card+1 := by
        rw [hdecomp,card_insert_of_notMem hbn,card_union_of_disjoint hdis]
      have hS' : S'.card≤n := by omega
      have hSS : S⊆S' := subset_insert _ _
      have hSc := card_le_card hSS
      refine ⟨by omega,?_⟩
      intro hEq
      have hSame : S=S' := eq_of_subset_of_card_le hSS (by omega)
      have hLcard : L.card=nl := by omega
      have hRcard : R.card=nr := by omega
      obtain ⟨l,hlSize,hlEdges⟩ := hl.2 hLcard
      obtain ⟨r,hrSize,hrEdges⟩ := hr.2 hRcard
      refine ⟨.node () l r,by simp [hlSize,hrSize,hsum],?_⟩
      rw [hSame,hdecomp,intervalEdges,hlSize,hrSize]
      -- The recursive chord sets use the exact same starting endpoints.
      rw [hn',hm,hlEdges,hrEdges]

theorem halfPatterns_exact (n a : ℕ) (S : Finset (ℕ×ℕ)) :
    S∈halfPatterns n a ↔ bounded a n S ∧ noncrossing S ∧ S.card=n := by
  constructor
  · intro h
    obtain ⟨t,ht,he⟩ := mem_map.mp h
    have ht' := mem_treesOfNumNodesEq.mp ht
    change intervalEdges t a=S at he
    rw [←he,←ht']
    exact ⟨edge_bounds t a,interval_noncrossing t a,edge_count t a⟩
  · rintro ⟨hb,hnc,hc⟩
    obtain ⟨t,ht,he⟩ := (complete_interval n a S hb hnc).2 hc
    exact mem_map.mpr ⟨t,mem_treesOfNumNodesEq.mpr ht,he⟩

end Celik

#print axioms Celik.interval_noncrossing
#print axioms Celik.insert_base_valid
#print axioms Celik.split_family
#print axioms Celik.complete_interval
#print axioms Celik.halfPatterns_exact
