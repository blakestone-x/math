import TieTrace
namespace CSR.Tie
open scoped BigOperators

def pure (b : Bool) (w : List Bool) : Prop := b∈w ∧ (!b)∉w
instance (b : Bool) (w : List Bool) : Decidable (pure b w) := inferInstanceAs (Decidable (_∧_))

def pureLen (b : Bool) (w : List Bool) := if pure b w then w.length else 0
def pureStep (b : Bool) (w : List Bool) : ℕ := if pure b w then 1 else 0
def mixedBits (b : Bool) (w : List Bool) := if mixed w then w.count b else 0

theorem pure_count (b : Bool) (w : List Bool) (hp : pure b w) :
    w.count b=w.length := by
  have hc:=counts_length w
  cases b
  · have h : w.count true=0 := List.count_eq_zero_of_not_mem hp.2
    unfold zeros ones at hc
    omega
  · have h : w.count false=0 := List.count_eq_zero_of_not_mem hp.2
    unfold zeros ones at hc
    omega

theorem count_partition (b : Bool) (w : List Bool) :
    w.count b=pureLen b w+mixedBits b w := by
  by_cases hp : pure b w
  · have hn : ¬mixed w := by
      intro h
      cases b
      · exact hp.2 h.2
      · exact hp.2 h.1
    simp [pureLen,mixedBits,hp,hn,pure_count b w hp]
  · by_cases hm : mixed w
    · simp [pureLen,mixedBits,hp,hm]
    · have hn : b∉w := by
        intro h
        apply hp
        refine ⟨h,?_⟩
        intro h'
        apply hm
        cases b
        · exact ⟨h,h'⟩
        · exact ⟨h',h⟩
      simp [pureLen,mixedBits,hp,hm,List.count_eq_zero_of_not_mem hn]

theorem mixedBits_total (w : List Bool) :
    mixedBits false w+mixedBits true w=(if mixed w then w.length else 0) := by
  have hc:=counts_length w
  unfold zeros ones at hc
  by_cases h : mixed w <;> simp [mixedBits,h,hc]

theorem pureStep_total_le (w : List Bool) :
    pureStep false w+pureStep true w≤1 := by
  by_cases h0 : pure false w <;> by_cases h1 : pure true w <;> simp [pureStep,h0,h1]
  exact False.elim (h0.2 h1.1)

theorem sum_map_le_of_mem {α : Type*} (l : List α) (f g : α→ℕ)
    (h : ∀ a∈l,f a≤g a) : (l.map f).sum≤(l.map g).sum := by
  induction l with
  | nil => simp
  | cons a l ih =>
    simp only [List.map_cons,List.sum_cons]
    exact Nat.add_le_add (h a (by simp)) (ih (fun x hx=>h x (by simp [hx])))

theorem sum_map_add' {α : Type*} (l : List α) (f g : α→ℕ) :
    (l.map (fun a=>f a+g a)).sum=(l.map f).sum+(l.map g).sum := by
  induction l with
  | nil => simp
  | cons a l ih => simp [ih]; omega

theorem sum_map_mul' {α : Type*} (l : List α) (f : α→ℕ) (a : ℕ) :
    (l.map (fun x=>a*f x)).sum=a*(l.map f).sum := by
  induction l with
  | nil => simp
  | cons x l ih => simp [ih,Nat.mul_add]

theorem sum_map_one' {α : Type*} (l : List α) : (l.map (fun _=>1:α→ℕ)).sum=l.length := by
  induction l with
  | nil => simp
  | cons a l ih => simp [Nat.add_comm]

theorem count_partition_sum {α : Type*} (f : α→List Bool) (l : List α) (b : Bool) :
    (l.flatMap f).count b=(l.map (fun a=>pureLen b (f a))).sum+
                            (l.map (fun a=>mixedBits b (f a))).sum := by
  rw [flatMap_count]
  simp_rw [count_partition b]
  exact sum_map_add' _ _ _

theorem pure_steps_sum {α : Type*} (f : α→List Bool) (l : List α) :
    (l.map (fun a=>pureStep false (f a))).sum+(l.map (fun a=>pureStep true (f a))).sum≤l.length := by
  rw [←sum_map_add',←sum_map_one']
  exact sum_map_le_of_mem _ _ _ (fun a _=>pureStep_total_le _)

theorem pure_length_bound {α : Type*} (f : α→List Bool) (l : List α) (b : Bool) (m : ℕ)
    (h : ∀a∈l,pure b (f a) → (f a).length≤m) :
    (l.map (fun a=>pureLen b (f a))).sum≤m*(l.map (fun a=>pureStep b (f a))).sum := by
  rw [←sum_map_mul']
  apply sum_map_le_of_mem
  intro a ha
  by_cases hp : pure b (f a)
  · simpa [pureLen,pureStep,hp] using h a ha hp
  · simp [pureLen,pureStep,hp]

theorem mixed_bits_sum_bound {α : Type*} (f : α→List Bool) (l : List α) (E : ℕ)
    (hs : monotoneWord (l.flatMap f)) (hb : ∀a∈l,mixed (f a) → (f a).length≤E) :
    (l.map (fun a=>mixedBits false (f a))).sum+
      (l.map (fun a=>mixedBits true (f a))).sum≤E := by
  rw [←sum_map_add']
  simp_rw [mixedBits_total]
  exact mixed_sum_bound f l E hs hb

theorem dictionary_edges {s : ℕ} (T : Table s) :
    dictionary T=∑ e : Edge s,(label T e).length := by
  unfold dictionary
  rw [Fintype.sum_prod_type]
  simp [label,add_comm]

theorem edge_length_le {s : ℕ} (T : Table s) (e : Edge s) :
    (label T e).length≤dictionary T := output_le_dictionary T e.1 e.2

theorem distinct_pure {s : ℕ} (T : Table s) (e0 e1 : Edge s)
    (h0 : pure false (label T e0)) (h1 : pure true (label T e1)) : e0≠e1 := by
  intro H
  subst e1
  exact h0.2 h1.1

theorem sum_pair_edges {s : ℕ} (T : Table s) (e0 e1 : Edge s) (hne : e0≠e1) :
    (label T e0).length+(label T e1).length≤dictionary T := by
  classical
  rw [dictionary_edges]
  have h := Finset.sum_le_sum_of_subset_of_nonneg
    (show {e0,e1}⊆(Finset.univ : Finset (Edge s)) by simp)
    (fun e _ _ => Nat.zero_le (label T e).length)
  simpa [Finset.sum_insert,hne] using h

theorem third_edge_le_remainder {s : ℕ} (T : Table s) (e0 e1 e : Edge s)
    (h01 : e0≠e1) (h0 : e≠e0) (h1 : e≠e1) :
    (label T e).length≤dictionary T-((label T e0).length+(label T e1).length) := by
  classical
  have h := Finset.sum_le_sum_of_subset_of_nonneg
    (show {e,e0,e1}⊆(Finset.univ : Finset (Edge s)) by simp)
    (fun e _ _ => Nat.zero_le (label T e).length)
  rw [←dictionary_edges] at h
  have H : (label T e).length+((label T e0).length+(label T e1).length)≤dictionary T := by
    simpa [Finset.sum_insert,h01,h0,h1] using h
  omega

end CSR.Tie

#print axioms CSR.Tie.pure_count
#print axioms CSR.Tie.count_partition
#print axioms CSR.Tie.mixedBits_total
#print axioms CSR.Tie.pureStep_total_le
#print axioms CSR.Tie.sum_map_le_of_mem
#print axioms CSR.Tie.sum_map_add'
#print axioms CSR.Tie.sum_map_mul'
#print axioms CSR.Tie.sum_map_one'
#print axioms CSR.Tie.count_partition_sum
#print axioms CSR.Tie.pure_steps_sum
#print axioms CSR.Tie.pure_length_bound
#print axioms CSR.Tie.mixed_bits_sum_bound
#print axioms CSR.Tie.dictionary_edges
#print axioms CSR.Tie.edge_length_le
#print axioms CSR.Tie.distinct_pure
#print axioms CSR.Tie.sum_pair_edges
#print axioms CSR.Tie.third_edge_le_remainder
