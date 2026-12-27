import Mathlib.Data.Finset.Card
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Tactic
open Finset
namespace KeyEight
abbrev Good := Fin 8
abbrev Agent := Fin 4
abbrev Pair := Good × Good
abbrev Assignment := Pair × Pair × Pair × Pair

def cls (g : Good) : ℕ := if g.val < 3 then 0 else if g.val < 6 then 1 else 2

def val (i : Agent) (g : Good) : ℕ :=
  (![![4,4,0,0,0,0,5,2], ![4,4,5,0,2,0,0,2],
     ![2,2,0,0,2,0,1,1], ![0,0,3,0,3,0,2,1]] : Agent → Good → ℕ) i g

def sumPair (i : Agent) (p : Pair) := val i p.1 + val i p.2
def minPair (i : Agent) (p : Pair) := min (val i p.1) (val i p.2)
def sorted (p : Pair) : Bool := p.1 < p.2 && cls p.1 != cls p.2
def apart (p q : Pair) : Bool :=
  p.1 != q.1 && p.1 != q.2 && p.2 != q.1 && p.2 != q.2

def pairs : List Pair :=
  (List.finRange 8).flatMap fun x =>
    ((List.finRange 8).map fun y => (x,y)).filter sorted

def allocs : List Assignment :=
  pairs.flatMap fun a =>
    (pairs.filter (apart a)).flatMap fun b =>
      (pairs.filter fun c => apart a c && apart b c).flatMap fun c =>
        (pairs.filter fun d => apart a d && apart b d && apart c d).map fun d =>
          (a,b,c,d)

def bundle (a : Assignment) : Agent → Pair := ![a.1,a.2.1,a.2.2.1,a.2.2.2]

def efBool (a : Assignment) : Bool :=
  (List.finRange 4).all fun i => (List.finRange 4).all fun j =>
    i == j || sumPair i (bundle a i) >= minPair i (bundle a j)

def orderBool (a : Assignment) : Bool :=
  (List.finRange 4).all fun i => (List.finRange 4).all fun j =>
    i >= j || sumPair i (bundle a i) >= sumPair i (bundle a j)

theorem pair_mem (p : Pair) : p ∈ pairs ↔ sorted p = true := by
  rcases p with ⟨x,y⟩
  simp [pairs, List.mem_flatMap, List.mem_filter, List.mem_map]

theorem alloc_mem (a b c d : Pair) :
    (a,b,c,d) ∈ allocs ↔ sorted a = true ∧ sorted b = true ∧ sorted c = true ∧ sorted d = true ∧
        apart a b = true ∧ apart a c = true ∧ apart a d = true ∧
        apart b c = true ∧ apart b d = true ∧ apart c d = true := by
  rcases a with ⟨a₁,a₂⟩; rcases b with ⟨b₁,b₂⟩; rcases c with ⟨c₁,c₂⟩; rcases d with ⟨d₁,d₂⟩
  simp [allocs, List.mem_flatMap, List.mem_filter, List.mem_map, pair_mem]
  tauto

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem allocations_count : allocs.length = 864 := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem ef_count : (allocs.filter efBool).length = 232 := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem ordered_count : (allocs.filter orderBool).length = 44 := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem both_count : (allocs.filter (fun a => efBool a && orderBool a)).length = 0 := by decide


def Feasible (A : Agent → Finset Good) : Prop :=
  (∀ i, (A i).card ≤ 2) ∧
  (∀ i x y, x ∈ A i → y ∈ A i → x ≠ y → cls x ≠ cls y) ∧
  (∀ i j, i ≠ j → Disjoint (A i) (A j)) ∧
  (univ.biUnion A = (univ : Finset Good))

def value (i : Agent) (s : Finset Good) : ℕ := ∑ g ∈ s, val i g
def EF1 (A : Agent → Finset Good) : Prop :=
  ∀ i j, i ≠ j → value i (A j) ≤ value i (A i) ∨
    ∃ g ∈ A j, value i ((A j).erase g) ≤ value i (A i)
def Ordered (A : Agent → Finset Good) : Prop :=
  ∀ i j, i < j → value i (A j) ≤ value i (A i)

theorem exact_two {A : Agent → Finset Good} (h : Feasible A) (i : Agent) :
    (A i).card = 2 := by
  have hs := Finset.card_biUnion (s := (univ : Finset Agent)) (t := A)
    (fun i _ j _ hij => h.2.2.1 i j hij)
  rw [h.2.2.2, Finset.card_univ, Fintype.card_fin] at hs
  have h0 := h.1 0
  have h1 := h.1 1
  have h2 := h.1 2
  have h3 := h.1 3
  rw [Fin.sum_univ_four] at hs
  fin_cases i
  · change (A 0).card = 2; omega
  · change (A 1).card = 2; omega
  · change (A 2).card = 2; omega
  · change (A 3).card = 2; omega

def pairSet (p : Pair) : Finset Good := {p.1,p.2}

theorem pair_sorted_exists {A : Agent → Finset Good} (h : Feasible A) (i : Agent) :
    ∃ p : Pair, sorted p = true ∧ pairSet p = A i := by
  obtain ⟨x,y,hxy,hA⟩ := Finset.card_eq_two.mp (exact_two h i)
  have hx : x ∈ A i := by simp [hA]
  have hy : y ∈ A i := by simp [hA]
  have hcls := h.2.1 i x y hx hy hxy
  rcases lt_or_gt_of_ne hxy with hlt | hgt
  · refine ⟨(x,y), ?_, hA.symm⟩
    simp [sorted,hlt,hcls]
  · refine ⟨(y,x), ?_, ?_⟩
    · simp [sorted,hgt,Ne.symm hcls]
    · simpa [pairSet, Finset.pair_comm] using hA.symm

theorem apart_of_disjoint (p q : Pair) (h : Disjoint (pairSet p) (pairSet q)) :
    apart p q = true := by
  have h' := Finset.disjoint_left.mp h
  simp [apart]
  refine ⟨⟨⟨?_,?_⟩,?_⟩,?_⟩ <;> intro hh
  · exact h' (a := p.1) (by simp [pairSet]) (by simp [pairSet,hh])
  · exact h' (a := p.1) (by simp [pairSet]) (by simp [pairSet,hh])
  · exact h' (a := p.2) (by simp [pairSet]) (by simp [pairSet,hh])
  · exact h' (a := p.2) (by simp [pairSet]) (by simp [pairSet,hh])

theorem enumerate_complete {A : Agent → Finset Good} (h : Feasible A) :
    ∃ a ∈ allocs, ∀ i, pairSet (bundle a i) = A i := by
  obtain ⟨a,ha,hA⟩ := pair_sorted_exists h 0
  obtain ⟨b,hb,hB⟩ := pair_sorted_exists h 1
  obtain ⟨c,hc,hC⟩ := pair_sorted_exists h 2
  obtain ⟨d,hd,hD⟩ := pair_sorted_exists h 3
  refine ⟨(a,b,c,d), (alloc_mem a b c d).mpr ⟨ha,hb,hc,hd,?_,?_,?_,?_,?_,?_⟩, ?_⟩
  · apply apart_of_disjoint; rw [hA,hB]; exact h.2.2.1 _ _ (by decide)
  · apply apart_of_disjoint; rw [hA,hC]; exact h.2.2.1 _ _ (by decide)
  · apply apart_of_disjoint; rw [hA,hD]; exact h.2.2.1 _ _ (by decide)
  · apply apart_of_disjoint; rw [hB,hC]; exact h.2.2.1 _ _ (by decide)
  · apply apart_of_disjoint; rw [hB,hD]; exact h.2.2.1 _ _ (by decide)
  · apply apart_of_disjoint; rw [hC,hD]; exact h.2.2.1 _ _ (by decide)
  · intro i; fin_cases i <;> assumption


theorem sorted_ne (p : Pair) (h : sorted p = true) : p.1 ≠ p.2 := by
  simp [sorted] at h
  exact ne_of_lt h.1

theorem apart_disjoint (p q : Pair) (h : apart p q = true) :
    Disjoint (pairSet p) (pairSet q) := by
  simp [apart] at h
  rcases h with ⟨⟨⟨h11,h12⟩,h21⟩,h22⟩
  apply Finset.disjoint_left.mpr
  intro g hg hq
  simp [pairSet] at hg hq
  rcases hg with rfl | rfl <;> tauto

theorem sorted_bundle (a : Assignment) (h : a ∈ allocs) (i : Agent) :
    sorted (bundle a i) = true := by
  rcases a with ⟨a,b,c,d⟩
  have hh := (alloc_mem a b c d).mp h
  rcases hh with ⟨ha,hb,hc,hd,-⟩
  fin_cases i <;> assumption

theorem feasible_of_mem (a : Assignment) (h : a ∈ allocs) :
    Feasible (fun i => pairSet (bundle a i)) := by
  have hcard (i : Agent) : (pairSet (bundle a i)).card = 2 := by
    have hn := sorted_ne _ (sorted_bundle a h i)
    exact Finset.card_eq_two.mpr ⟨_,_,hn,rfl⟩
  have hd (i j : Agent) (hij : i ≠ j) :
      Disjoint (pairSet (bundle a i)) (pairSet (bundle a j)) := by
    rcases a with ⟨a,b,c,d⟩
    obtain ⟨_,_,_,_,hab,hac,had,hbc,hbd,hcd⟩ := (alloc_mem a b c d).mp h
    have ab := apart_disjoint a b hab
    have ac := apart_disjoint a c hac
    have ad := apart_disjoint a d had
    have bc := apart_disjoint b c hbc
    have bd := apart_disjoint b d hbd
    have cd := apart_disjoint c d hcd
    fin_cases i <;> fin_cases j <;> first | contradiction | assumption | exact Disjoint.symm (by assumption)
  refine ⟨fun i => (hcard i).le, ?_, hd, ?_⟩
  · intro i x y hx hy hne
    have hs := sorted_bundle a h i
    have hcl : cls (bundle a i).1 ≠ cls (bundle a i).2 := by
      simp [sorted] at hs
      exact hs.2
    simp [pairSet] at hx hy
    rcases hx with rfl|rfl <;> rcases hy with rfl|rfl
    · contradiction
    · exact hcl
    · exact Ne.symm hcl
    · contradiction
  · apply Finset.eq_univ_of_card
    rw [Finset.card_biUnion (fun i _ j _ hij => hd i j hij)]
    simp [hcard]

theorem pair_value (i : Agent) (p : Pair) (h : p.1 ≠ p.2) :
    value i (pairSet p) = sumPair i p := by
  simp [value,pairSet,sumPair,h]

theorem EF1_pair (A : Agent → Finset Good) (a : Assignment)
    (ha : ∀ i, pairSet (bundle a i) = A i)
    (hn : ∀ i, (bundle a i).1 ≠ (bundle a i).2)
    (hef : EF1 A) (i j : Agent) (hij : i ≠ j) :
    minPair i (bundle a j) ≤ sumPair i (bundle a i) := by
  have hv (j : Agent) : value i (A j) = sumPair i (bundle a j) := by
    rw [← ha j, pair_value i _ (hn j)]
  rcases hef i j hij with hh | ⟨g,hg,hh⟩
  · rw [hv i, hv j] at hh
    exact le_trans (le_trans (min_le_left _ _) (Nat.le_add_right _ _)) hh
  · rw [← ha j] at hg hh
    rw [hv i] at hh
    rcases Finset.mem_insert.mp hg with he|he
    · subst g
      have he' : (pairSet (bundle a j)).erase (bundle a j).1 = {(bundle a j).2} := by
        simp [pairSet, hn j]
      rw [he', value, Finset.sum_singleton] at hh
      exact le_trans (min_le_right _ _) hh
    · have he' : g = (bundle a j).2 := by simpa using he
      subst g
      have he'' : (pairSet (bundle a j)).erase (bundle a j).2 = {(bundle a j).1} := by
        rw [pairSet, Finset.pair_comm]
        simp [Ne.symm (hn j)]
      rw [he'', value, Finset.sum_singleton] at hh
      exact le_trans (min_le_left _ _) hh


theorem ef_bool_semantics (a : Assignment) (ha : a ∈ allocs) :
    efBool a = true ↔ EF1 (fun i => pairSet (bundle a i)) := by
  have hn (i : Agent) := sorted_ne _ (sorted_bundle a ha i)
  constructor
  · intro h i j hij
    simp only [efBool, List.all_eq_true, List.mem_finRange, true_implies, Bool.or_eq_true,
      beq_iff_eq, decide_eq_true_eq] at h
    have hh := (h i j).resolve_left hij
    right
    by_cases hle : val i (bundle a j).1 ≤ val i (bundle a j).2
    · refine ⟨(bundle a j).2, by simp [pairSet], ?_⟩
      rw [pair_value i _ (hn i)]
      have he : (pairSet (bundle a j)).erase (bundle a j).2 = {(bundle a j).1} := by
        rw [pairSet, Finset.pair_comm]
        simp [Ne.symm (hn j)]
      rw [he, value, Finset.sum_singleton]
      simpa [minPair, min_eq_left hle] using hh
    · refine ⟨(bundle a j).1, by simp [pairSet], ?_⟩
      rw [pair_value i _ (hn i)]
      have he : (pairSet (bundle a j)).erase (bundle a j).1 = {(bundle a j).2} := by
        simp [pairSet, hn j]
      rw [he, value, Finset.sum_singleton]
      simpa [minPair, min_eq_right (le_of_not_ge hle)] using hh
  · intro h
    simp only [efBool, List.all_eq_true, List.mem_finRange, true_implies, Bool.or_eq_true,
      beq_iff_eq, decide_eq_true_eq]
    intro i j
    by_cases hij : i = j
    · exact Or.inl hij
    · exact Or.inr (EF1_pair _ a (fun _ => rfl) hn h i j hij)

theorem order_bool_semantics (a : Assignment) (ha : a ∈ allocs) :
    orderBool a = true ↔ Ordered (fun i => pairSet (bundle a i)) := by
  have hn (i : Agent) := sorted_ne _ (sorted_bundle a ha i)
  simp only [orderBool, List.all_eq_true, List.mem_finRange, true_implies, Bool.or_eq_true,
    decide_eq_true_eq, Ordered]
  constructor
  · intro h i j hij
    rw [pair_value i _ (hn j), pair_value i _ (hn i)]
    exact (h i j).resolve_left (not_le_of_gt hij)
  · intro h i j
    by_cases hij : i < j
    · right
      have hh := h i j hij
      rw [pair_value i _ (hn j), pair_value i _ (hn i)] at hh
      exact hh
    · exact Or.inl (le_of_not_gt hij)

def exampleEF1 : Assignment := ((0,3),(1,5),(2,6),(4,7))

theorem example_mem : exampleEF1 ∈ allocs := by
  apply (alloc_mem (0,3) (1,5) (2,6) (4,7)).mpr
  decide

theorem actual_ordinary_ef1_exists : ∃ A : Agent → Finset Good, Feasible A ∧ EF1 A := by
  refine ⟨fun i => pairSet (bundle exampleEF1 i), feasible_of_mem exampleEF1 example_mem,
    (ef_bool_semantics exampleEF1 example_mem).mp ?_⟩
  decide

theorem actual_no_both : ¬ ∃ A : Agent → Finset Good, Feasible A ∧ EF1 A ∧ Ordered A := by
  rintro ⟨A,h,hef,hord⟩
  obtain ⟨a,ha,hA⟩ := enumerate_complete h
  have hn (i : Agent) : (bundle a i).1 ≠ (bundle a i).2 := by
    intro hh
    have hc := exact_two h i
    rw [← hA i] at hc
    simp [pairSet,hh] at hc
  have hE : efBool a = true := by
    simp only [efBool, List.all_eq_true, List.mem_finRange, true_implies, Bool.or_eq_true,
      beq_iff_eq, decide_eq_true_eq]
    intro i j
    by_cases hij : i = j
    · exact Or.inl hij
    · exact Or.inr (EF1_pair A a hA hn hef i j hij)
  have hO : orderBool a = true := by
    simp only [orderBool, List.all_eq_true, List.mem_finRange, true_implies, Bool.or_eq_true,
      decide_eq_true_eq]
    intro i j
    by_cases hij : i < j
    · right
      have hh := hord i j hij
      rw [← hA i, ← hA j, pair_value _ _ (hn i), pair_value _ _ (hn j)] at hh
      exact hh
    · exact Or.inl (le_of_not_gt hij)
  have hm : a ∈ allocs.filter (fun a => efBool a && orderBool a) := by
    simp [ha,hE,hO]
  have hpos := List.length_pos_of_mem hm
  rw [both_count] at hpos
  omega

end KeyEight
#print axioms KeyEight.cls
#print axioms KeyEight.val
#print axioms KeyEight.sumPair
#print axioms KeyEight.minPair
#print axioms KeyEight.sorted
#print axioms KeyEight.apart
#print axioms KeyEight.pairs
#print axioms KeyEight.allocs
#print axioms KeyEight.bundle
#print axioms KeyEight.efBool
#print axioms KeyEight.orderBool
#print axioms KeyEight.pair_mem
#print axioms KeyEight.alloc_mem
#print axioms KeyEight.allocations_count
#print axioms KeyEight.ef_count
#print axioms KeyEight.ordered_count
#print axioms KeyEight.both_count
#print axioms KeyEight.Feasible
#print axioms KeyEight.value
#print axioms KeyEight.EF1
#print axioms KeyEight.Ordered
#print axioms KeyEight.exact_two
#print axioms KeyEight.pairSet
#print axioms KeyEight.pair_sorted_exists
#print axioms KeyEight.apart_of_disjoint
#print axioms KeyEight.enumerate_complete
#print axioms KeyEight.sorted_ne
#print axioms KeyEight.apart_disjoint
#print axioms KeyEight.sorted_bundle
#print axioms KeyEight.feasible_of_mem
#print axioms KeyEight.pair_value
#print axioms KeyEight.EF1_pair
#print axioms KeyEight.ef_bool_semantics
#print axioms KeyEight.order_bool_semantics
#print axioms KeyEight.exampleEF1
#print axioms KeyEight.example_mem
#print axioms KeyEight.actual_ordinary_ef1_exists
#print axioms KeyEight.actual_no_both
