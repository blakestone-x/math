import Counting.Block
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Data.Nat.Choose.Sum
import Mathlib.Algebra.Ring.GeomSum
namespace A202062.Counting

theorem rank_filter (l : Word) (hl : l.Pairwise (·<·)) (i : ℕ) (hi : i<l.length) :
    (l.filter (fun x => decide (x≤l[i]))).length=i+1 := by
  induction l generalizing i with
  | nil => simp at hi
  | cons a l ih =>
    have ⟨ha,hl'⟩ := List.pairwise_cons.mp hl
    cases i with
    | zero => simpa using ha
    | succ i =>
      have hi' : i<l.length := by simpa using hi
      have hlt := ha _ (List.getElem_mem hi')
      simp only [List.getElem_cons_succ,List.filter_cons]
      split
      · simp only [List.length_cons]; exact congrArg (·+1) (ih hl' i hi')
      · rename_i h; exact (h (decide_eq_true hlt.le)).elim

theorem filter_partition_length (l : Word) (b : ℕ) :
    (l.filter (fun x => decide (x≤b))).length+
      (l.filter (fun x => decide (b<x))).length=l.length := by
  induction l with
  | nil => simp
  | cons a l ih =>
    by_cases h : a≤b
    · simp [h,show ¬b<a by omega]; omega
    · simp [h,show b<a by omega]; omega

def anchor (u : Word) (i : Fin (legalBelow u).length) : ℕ := (legalBelow u)[i.val]

def larger (u : Word) (i : Fin (legalBelow u).length) : Word :=
  (legalBelow u).filter (fun x => decide (anchor u i<x))

def descentWords (u : Word) (i : Fin (legalBelow u).length) (r : ℕ) : List Word :=
  ((larger u i).sublistsLen r).map (fun tail => (anchor u i::tail)++u)

theorem larger_length (u : Word) (i : Fin (legalBelow u).length) :
    (larger u i).length=(legalBelow u).length-(i.val+1) := by
  have h := filter_partition_length (legalBelow u) (anchor u i)
  have hr := rank_filter (legalBelow u) (legal_sorted u) i.val i.isLt
  change ((legalBelow u).filter fun x => decide (x≤anchor u i)).length=i.val+1 at hr
  unfold larger
  omega

theorem anchor_mem (u : Word) (i : Fin (legalBelow u).length) :
    anchor u i∈legalBelow u := List.getElem_mem i.isLt

theorem anchor_tail_sublist (u : Word) (i : Fin (legalBelow u).length) {tail : Word}
    (h : List.Sublist tail (larger u i)) : List.Sublist (anchor u i::tail) (legalBelow u) := by
  have hsorted : tail.Pairwise (·<·) :=
    List.Pairwise.sublist h (List.Pairwise.filter _ (legal_sorted u))
  have hmem : ∀ b∈tail, b∈legalBelow u ∧ anchor u i<b := by
    intro b hb
    have hh := List.mem_filter.mp (h.subset hb)
    exact ⟨hh.1,decide_eq_true_eq.mp hh.2⟩
  refine sorted_subset_sublist (List.pairwise_cons.mpr ⟨fun b hb => (hmem b hb).2,hsorted⟩) (legal_sorted u) ?_
  intro b hb
  rcases List.mem_cons.mp hb with rfl|hb
  · exact anchor_mem u i
  · exact (hmem b hb).1

theorem descentWords_iff (a : ℕ) (w : Word) (i : Fin (legalBelow (a::w)).length)
    (r : ℕ) (v : Word) (hv : Valid (a::w)) (hp : Primitive (a::w)) (hh : a=peak (a::w)) :
    v∈descentWords (a::w) i r ↔
      ∃ ds : Word, v=ds++a::w ∧ DescentBlock (a::w) ds ∧ ds.length=r+1 ∧
        (legalBelow v).length=i.val+1 := by
  constructor
  · intro h
    rcases List.mem_map.mp h with ⟨tail,ht,rfl⟩
    have ht' := List.mem_sublistsLen.mp ht
    let b := anchor (a::w) i
    have hs := anchor_tail_sublist (a::w) i ht'.1
    have hblock := (descentBlock_iff_sublist a w (b::tail) hv hp hh).mpr hs
    refine ⟨b::tail,rfl,hblock,by simp [ht'.2],?_⟩
    rw [legal_desc_filter (a::w) b tail hblock.1]
    exact rank_filter _ (legal_sorted _) i.val i.isLt
  · rintro ⟨ds,rfl,hblock,hlen,hrank⟩
    cases ds with
    | nil => simp at hlen
    | cons b ds =>
      have hs := (descentBlock_iff_sublist a w (b::ds) hv hp hh).mp hblock
      have hb : b∈legalBelow (a::w) := hs.subset (by simp)
      rcases List.mem_iff_getElem.mp hb with ⟨j,hj,hbj⟩
      have hRank := rank_filter _ (legal_sorted (a::w)) j hj
      rw [legal_desc_filter (a::w) b ds hblock.1] at hrank
      have hr' : ((legalBelow (a::w)).filter fun x => decide (x≤b)).length=j+1 := by
        simpa only [hbj] using hRank
      have hji : j=i.val := by omega
      have hba : b=anchor (a::w) i := by subst j; exact hbj.symm
      have hpair := List.Pairwise.sublist hs (legal_sorted (a::w))
      have hds : List.Sublist ds (larger (a::w) i) := by
        apply sorted_subset_sublist (List.pairwise_cons.mp hpair).2 (List.Pairwise.filter _ (legal_sorted _))
        intro c hc
        apply List.mem_filter.mpr
        refine ⟨hs.subset (by simp [hc]),?_⟩
        rw [← hba]
        exact decide_eq_true ((List.pairwise_cons.mp hpair).1 c hc)
      exact List.mem_map.mpr ⟨ds,List.mem_sublistsLen.mpr ⟨hds,by simp at hlen; omega⟩,by rw [hba]⟩

theorem descentWords_nodup (u : Word) (i : Fin (legalBelow u).length) (r : ℕ) :
    (descentWords u i r).Nodup := by
  unfold descentWords
  apply (List.nodup_map_iff ?_).mpr
    (List.nodup_sublistsLen _ ((List.Pairwise.filter _ (legal_sorted u)).nodup))
  intro p q he
  have he' : (anchor u i::p)++u=(anchor u i::q)++u := he
  simpa using he'

theorem descentWords_count (u : Word) (i : Fin (legalBelow u).length) (r : ℕ) :
    (descentWords u i r).length=((legalBelow u).length-(i.val+1)).choose r := by
  rw [descentWords,List.length_map,List.length_sublistsLen,larger_length]

open scoped BigOperators

theorem descent_weight (u : Word) (i : Fin (legalBelow u).length) (x : ℝ) :
    ∑ r ∈ Finset.range ((legalBelow u).length-(i.val+1)+1),
      ((descentWords u i r).length:ℝ)*x^(r+2) =
      x^2*(1+x)^((legalBelow u).length-(i.val+1)) := by
  let D := (legalBelow u).length-(i.val+1)
  have h : ∑ r ∈ Finset.range (D+1), ((descentWords u i r).length:ℝ)*x^(r+2) =
      x^2*∑ r ∈ Finset.range (D+1), (D.choose r:ℝ)*x^r := by
    rw [Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro r hr
    rw [descentWords_count,show (legalBelow u).length-(i.val+1)=D by rfl,pow_add]
    ring
  rw [h]
  congr 1
  rw [add_comm 1 x,add_pow]
  apply Finset.sum_congr rfl
  intro r hr
  simp; ring

end A202062.Counting

#print axioms A202062.Counting.rank_filter
#print axioms A202062.Counting.filter_partition_length
#print axioms A202062.Counting.larger_length
#print axioms A202062.Counting.anchor_mem
#print axioms A202062.Counting.anchor_tail_sublist
#print axioms A202062.Counting.descentWords_iff
#print axioms A202062.Counting.descentWords_nodup
#print axioms A202062.Counting.descentWords_count
#print axioms A202062.Counting.descent_weight
