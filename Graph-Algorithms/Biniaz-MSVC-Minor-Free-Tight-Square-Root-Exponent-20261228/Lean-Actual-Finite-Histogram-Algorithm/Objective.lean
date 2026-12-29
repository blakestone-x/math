import FiniteTable
import Mathlib.Data.List.Sort
import Mathlib.Data.Finset.Sort
open scoped BigOperators
namespace MSVC

def triangle (n : ℕ) : ℕ := ∑ i ∈ Finset.range n,(i+1)

theorem triangle_succ (n : ℕ) : triangle (n+1)=triangle n+n+1 := by unfold triangle; rw [Finset.sum_range_succ]; omega

def layer (l : List ℕ) (j : ℕ) : ℕ := (l.filter (fun d => j<d)).length

def histCost (l : List ℕ) (M : ℕ) : ℕ := ∑ j ∈ Finset.range M, triangle (layer l j)

def weighted : List ℕ → ℕ
  | [] => 0
  | x::xs => x+xs.sum+weighted xs

theorem layer_cons (x : ℕ) (l : List ℕ) (j : ℕ) : layer (x::l) j = layer l j + if j<x then 1 else 0 := by
  unfold layer; by_cases h : j<x <;> simp [h,Nat.add_comm]

theorem triangle_layer_cons (x : ℕ) (l : List ℕ) (j : ℕ) :
    triangle (layer (x::l) j)=triangle (layer l j)+(if j<x then layer l j+1 else 0) := by
  rw [layer_cons]; split_ifs <;> simp [triangle_succ,Nat.add_assoc]

theorem histCost_cons (x : ℕ) (l : List ℕ) (M : ℕ) :
    histCost (x::l) M = histCost l M + ∑ j ∈ Finset.range M, if j<x then layer l j+1 else 0 := by
  unfold histCost
  simp_rw [triangle_layer_cons,Finset.sum_add_distrib]

theorem layer_as_sum (l : List ℕ) (j : ℕ) : layer l j = (l.map (fun d => if j<d then 1 else 0)).sum := by
  induction l with
  | nil => rfl
  | cons x l ih => rw [layer_cons,List.map_cons,List.sum_cons,ih,Nat.add_comm]

theorem layer_sum (l : List ℕ) (M : ℕ) : ∑ j ∈ Finset.range M, layer l j = (l.map (fun d => min d M)).sum := by
  induction l with
  | nil => simp [layer]
  | cons x l ih =>
    simp_rw [layer_cons,Finset.sum_add_distrib]
    rw [ih,List.map_cons,List.sum_cons,Nat.add_comm]
    congr 1
    change ∑ j ∈ Finset.range M, (if j<x then 1 else 0) = min x M
    rw [←Finset.sum_filter,Finset.sum_const]
    simp only [nsmul_eq_mul,mul_one]
    have he : (Finset.range M).filter (fun j => j<x)=Finset.range (min x M) := by ext j; simp [and_comm]
    rw [he,Finset.card_range]
    rfl

theorem layer_sum_le (l : List ℕ) (M : ℕ) : ∑ j ∈ Finset.range M, layer l j ≤ l.sum := by
  rw [layer_sum]
  induction l with
  | nil => simp
  | cons x l ih => simp only [List.map_cons,List.sum_cons]; exact Nat.add_le_add (min_le_left _ _) ih

theorem layer_sum_eq (l : List ℕ) (M : ℕ) (h : ∀ d∈l,d≤M) : ∑ j ∈ Finset.range M, layer l j=l.sum := by
  rw [layer_sum]
  have he : l.map (fun d => min d M)=l := by
    induction l with
    | nil => rfl
    | cons d l ih =>
      rw [List.map_cons,min_eq_left (h d (by simp)),ih (fun e he => h e (List.mem_cons_of_mem _ he))]
  rw [he]

theorem hist_increment (x : ℕ) (l : List ℕ) (M : ℕ) (h : x≤M) :
    (∑ j ∈ Finset.range M, if j<x then layer l j+1 else 0)=x+∑ j ∈ Finset.range x,layer l j := by
  rw [←Finset.sum_filter]
  have he : (Finset.range M).filter (fun j => j<x)=Finset.range x := by
    ext j; simp only [Finset.mem_filter,Finset.mem_range]; omega
  rw [he,Finset.sum_add_distrib]
  simp [Nat.add_comm]

theorem hist_lower (l : List ℕ) (M : ℕ) (h : ∀ d∈l,d≤M) : histCost l M≤weighted l := by
  induction l with
  | nil => simp [histCost,layer,triangle,weighted]
  | cons x l ih =>
    have hx := h x (by simp)
    have hl : ∀ d∈l,d≤M := fun d hd => h d (List.mem_cons_of_mem _ hd)
    rw [histCost_cons,hist_increment x l M hx,weighted]
    have hh := layer_sum_le l x
    have hi := ih hl
    omega

theorem hist_sorted (l : List ℕ) (M : ℕ) (h : ∀ d∈l,d≤M) (hs : l.Pairwise (· ≥ ·)) : histCost l M=weighted l := by
  induction l with
  | nil => simp [histCost,layer,triangle,weighted]
  | cons x l ih =>
    have hx := h x (by simp)
    have hl : ∀ d∈l,d≤M := fun d hd => h d (List.mem_cons_of_mem _ hd)
    obtain ⟨hhead,htail⟩ := List.pairwise_cons.mp hs
    rw [histCost_cons,hist_increment x l M hx,weighted,layer_sum_eq l x hhead,ih hl htail]
    omega

theorem hist_perm {l m : List ℕ} (h : l.Perm m) (M : ℕ) : histCost l M=histCost m M := by
  unfold histCost
  apply Finset.sum_congr rfl
  intro j _
  unfold layer
  rw [(h.filter _).length_eq]

-- Every histogram has a decreasing sorted sequence attaining the sharp objective; every ordering is at least it.
theorem sorted_histogram_min (l : List ℕ) (M : ℕ) (h : ∀ d∈l,d≤M) :
    ∃ s : List ℕ, s.Perm l ∧ s.Pairwise (· ≥ ·) ∧ weighted s=histCost l M ∧
      ∀ t : List ℕ,t.Perm l → histCost l M≤weighted t := by
  let s := l.mergeSort (fun a b => a≥b)
  have hp : s.Perm l := List.mergeSort_perm _ _
  have hs : s.Pairwise (· ≥ ·) := by
    have hh : List.Pairwise (fun a b : ℕ => decide (a≥b)=true) s := by
      apply List.pairwise_mergeSort (fun a b c => ?_) (fun a b => ?_) l
      · simp only [decide_eq_true_eq]; exact fun hab hbc => Nat.le_trans hbc hab
      · simp only [Bool.or_eq_true,decide_eq_true_eq]; exact Nat.le_total _ _
    simpa using hh
  have hsb : ∀ d∈s,d≤M := fun d hd => h d (hp.mem_iff.mp hd)
  refine ⟨s,hp,hs,(hist_sorted s M hsb hs).symm.trans (hist_perm hp M),?_⟩
  intro t ht
  rw [←hist_perm ht M]
  exact hist_lower t M (fun d hd=>h d (ht.mem_iff.mp hd))
end MSVC

#print axioms MSVC.triangle
#print axioms MSVC.triangle_succ
#print axioms MSVC.layer
#print axioms MSVC.histCost
#print axioms MSVC.weighted
#print axioms MSVC.layer_cons
#print axioms MSVC.triangle_layer_cons
#print axioms MSVC.histCost_cons
#print axioms MSVC.layer_as_sum
#print axioms MSVC.layer_sum
#print axioms MSVC.layer_sum_le
#print axioms MSVC.layer_sum_eq
#print axioms MSVC.hist_increment
#print axioms MSVC.hist_lower
#print axioms MSVC.hist_sorted
#print axioms MSVC.hist_perm
#print axioms MSVC.sorted_histogram_min
