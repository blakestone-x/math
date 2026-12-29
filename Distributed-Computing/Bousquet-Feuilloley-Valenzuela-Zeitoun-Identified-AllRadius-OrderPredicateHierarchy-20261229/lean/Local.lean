import Aggregation
namespace UnaryRadius
open Finset
open scoped BigOperators

variable {n : ℕ}

noncomputable def candidates (G : SimpleGraph (Fin n)) (d : Fin n → ZMod 3) (v : Fin n) :
    Finset (Fin n) := by
  classical
  exact univ.filter (fun w => G.Adj v w ∧ d w = d v-1)

noncomputable def parent (G : SimpleGraph (Fin n)) (d : Fin n → ZMod 3) (v : Fin n) :
    Option (Fin n) := by
  classical
  exact if v.val=0 then none else
    if h : (candidates G d v).Nonempty then some ((candidates G d v).min' h) else none

theorem parent_id_root (G : SimpleGraph (Fin n)) (d : Fin n → ZMod 3) (v : Fin n)
    (h : v.val=0) : parent G d v=none := by simp [parent,h]

theorem parent_candidate (G : SimpleGraph (Fin n)) (d : Fin n → ZMod 3) {v w : Fin n}
    (h : parent G d v=some w) : G.Adj v w ∧ d w=d v-1 := by
  classical
  unfold parent at h
  split at h
  · contradiction
  · split at h
    next hh =>
      have hm := Finset.min'_mem (candidates G d v) hh
      simp only [Option.some.injEq] at h
      rw [h,candidates,mem_filter] at hm
      exact hm.2
    next => contradiction

def Accept (G : SimpleGraph (Fin n)) (a : ℕ → ZMod 2)
    (d : Fin n → ZMod 3) (q : Fin n → ZMod 2) : Prop :=
  (∀ v, q v = weight a v.val+∑ w ∈ children (parent G d) v, q w) ∧
    (∀ v, parent G d v=none → q v = if v.val=0 then 1 else 0)

theorem dense_id_soundness [NeZero n] (G : SimpleGraph (Fin n)) (a : ℕ → ZMod 2)
    (ha0 : a 0=0) (d : Fin n → ZMod 3) (q : Fin n → ZMod 2)
    (h : Accept G a d q) : a n=1 := by
  have hs := aggregation_roots (parent G d) q (fun v => weight a v.val) h.1
  rw [telescoping_fin,ha0,sub_zero] at hs
  have hr : ∑ v : Fin n, (if parent G d v=none then q v else 0) =
      ∑ v : Fin n, (if v=0 then 1 else 0) := by
    apply sum_congr rfl
    intro v _
    by_cases hv : v=0
    · subst v
      have hp := parent_id_root G d 0 (by simp)
      simp [hp,h.2 0 hp]
    · have hv' : v.val≠0 := fun h => hv (Fin.ext h)
      by_cases hp : parent G d v=none
      · simp [hp,h.2 v hp,hv,hv']
      · simp [hp,hv]
  rw [hr] at hs
  simpa using hs.symm

end UnaryRadius

#print axioms UnaryRadius.parent_id_root
#print axioms UnaryRadius.parent_candidate
#print axioms UnaryRadius.dense_id_soundness
