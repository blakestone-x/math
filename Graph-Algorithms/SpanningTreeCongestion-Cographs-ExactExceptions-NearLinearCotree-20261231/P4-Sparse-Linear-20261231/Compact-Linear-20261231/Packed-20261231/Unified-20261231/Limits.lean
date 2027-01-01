import Indexed
namespace Compact.Engine
open List Packed
theorem clique_hits (n : Nat) (f : Rate) (T p : Int) (q i : Nat) (u : Tail) :
    (evaluate q T (quoted f T (complete n) p) i u).hits.length = n+1 := by
  induction n generalizing f p u i with
  | zero => simp [complete,quoted,evaluate,test]
  | succ n ih =>
    rw [complete,quoted,branch]
    have h : size (quoted (sub f false) T .v (if true = true then p+vertices (complete n) else p)) ≤
        size (quoted (sub f true) T (complete n) (if true=true then p+vertices .v else p)) :=
      positive _
    rw [if_pos h,evaluate]
    simp only [mergeLog,gate,pass,Bool.true_or,if_true,length_append,ih]
    rw [quoted,evaluate]
    simp [test];omega

theorem full_hits (n j k : Nat) :
    (probeR (complete n) j k).hits.length = n+1 := by
  let x := complete n
  let t := quoted (rates x j) k x 0
  have h := accounting t j (portionR x j) (widthQ x) k 0 (size t) _
    (quote_order _ _ _ _) (thin_quote (rates_ok x j) _ _ _) (root_state _) (Nat.le_refl _)
  exact (congrArg length h.1).trans (clique_hits n _ _ _ _ _ _)

def hitVolume (s : Runs) := weightR (fun _ z => z.hits.length) s
theorem report_volume (n : Nat) (s : Runs) (h : GoodRun (complete n) s) :
    s.length*(n+1) ≤ hitVolume s := by
  induction s with
  | nil => simp [hitVolume,weightR]
  | cons a s ih =>
    have e := h a (by simp)
    have u := ih (fun p m => h p (mem_cons_of_mem _ m))
    have r : n+1 ≤ (a.2.trace.map (fun p => p.2.hits.length)).sum := by
      have z : n+1 ∈ a.2.trace.map (fun p => p.2.hits.length) := mem_map.mpr
        ⟨_,e.last,full_hits n a.1 a.2.limit⟩
      obtain ⟨l,k,eq⟩ := append_of_mem z
      rw [eq,Sizes.sum_append,sum_cons];omega
    rw [length_cons,Nat.succ_mul]
    simp only [hitVolume,weightR,map_cons,sum_cons] at u ⊢;omega

theorem clique_obstruction (n : Nat) :
    bitsR (complete n)*(n+1) ≤ hitVolume (runAll (complete n)).rows := by
  have ok : ConnectedRoot (complete n) := by cases n <;> trivial
  obtain ⟨_,_,_,a,b,_⟩ := indexed_schedule _ ok
  have len (j : Nat) : (levelsR j).length = j+1 := by
    induction j with
    | zero => rfl
    | succ j ih => rw [levelsR,length_cons,ih]
  have c := congrArg length b
  rw [length_map,len] at c
  have k := report_volume n _ a
  rw [c] at k
  exact k

end Compact.Engine
#print axioms Compact.Engine.clique_obstruction
