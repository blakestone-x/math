import TiePartition
namespace CSR.Tie
open scoped BigOperators

def eraseLabel {s : ℕ} (T : Table s) (e : Edge s) : Table s :=
  fun i b => ((T i b).1,if (i,b)=e then [] else (T i b).2)

theorem emit_erase_unused {s : ℕ} (T : Table s) (e : Edge s) (i : Fin (s+1))
    (p : List Bool) (h : e∉trace T i p) :
    emit (eraseLabel T e) i p=emit T i p := by
  induction p generalizing i with
  | nil => rfl
  | cons b p ih =>
    simp only [trace,List.mem_cons,not_or] at h
    simp [emit,eraseLabel,Ne.symm h.1,ih _ h.2]

theorem erase_dictionary_lt {s : ℕ} (T : Table s) (e : Edge s) (h : 0<(label T e).length) :
    dictionary (eraseLabel T e)<dictionary T := by
  classical
  rw [dictionary_edges,dictionary_edges]
  apply Finset.sum_lt_sum
  · intro x hx
    by_cases H : x=e <;> simp [label,eraseLabel,H]
  · exact ⟨e,Finset.mem_univ _,by simpa [label,eraseLabel] using h⟩

theorem erase_destination_same {s : ℕ} (T : Table s) (e : Edge s) :
    destinationTotal (eraseLabel T e)=destinationTotal T := by
  rfl

theorem optimal_nonempty_used {s : ℕ} (T : Table s) (p w : List Bool)
    (hopt : Optimal w T p) (e : Edge s) (he : 0<(label T e).length) :
    e∈trace T 0 p := by
  by_contra H
  have heq:=emit_erase_unused T e 0 p H
  have hcost:=hopt.2 s (eraseLabel T e) p (heq.trans hopt.1)
  have hlt:=erase_dictionary_lt T e he
  unfold cost at hcost
  rw [erase_destination_same] at hcost
  omega

theorem initial_only_trace {s : ℕ} (T : Table s) (p : List Bool)
    (h : ∀ b,(T 0 b).1=0) :
    ∀ e∈trace T 0 p,e.1=0 := by
  induction p with
  | nil => simp [trace]
  | cons b p ih =>
    simp only [trace,h,List.mem_cons]
    intro e he
    rcases he with H|H
    · subst e; rfl
    · exact ih e H

theorem first_nonloop_exists {s : ℕ} (T : Table s) (p : List Bool) (e0 e1 e2 : Edge s)
    (he0 : e0∈trace T 0 p) (he1 : e1∈trace T 0 p) (he2 : e2∈trace T 0 p)
    (h01 : e0≠e1) (h20 : e2≠e0) (h21 : e2≠e1) :
    ∃ b,(T 0 b).1≠0 := by
  by_contra! H
  have h0:=initial_only_trace T p H e0 he0
  have h1:=initial_only_trace T p H e1 he1
  have h2:=initial_only_trace T p H e2 he2
  obtain ⟨i0,b0⟩:=e0
  obtain ⟨i1,b1⟩:=e1
  obtain ⟨i2,b2⟩:=e2
  simp only at h0 h1 h2
  subst i0; subst i1; subst i2
  cases b0 <;> cases b1 <;> cases b2 <;> simp_all

theorem destination_ge_two {s : ℕ} (T : Table s) (b : Bool) (hb : (T 0 b).1≠0) :
    2≤destinationTotal T := by
  have hval : 0<(T 0 b).1.val := by
    by_contra! H
    apply hb
    apply Fin.ext
    rw [Fin.val_zero]
    omega
  have hlog : 1≤Nat.log2 ((T 0 b).1.val+1) :=
    (Nat.le_log2 (by omega)).mpr (by norm_num; omega)
  have hc : 2≤destinationCost T 0 b := by
    unfold destinationCost
    simp only [if_neg hb]
    omega
  have hsum : destinationCost T 0 false+destinationCost T 0 true≤destinationTotal T :=
    Finset.single_le_sum (fun i _=>Nat.zero_le (destinationCost T i false+destinationCost T i true))
      (Finset.mem_univ (0:Fin (s+1)))
  cases b <;> omega

theorem nonempty_pure {b : Bool} {w : List Bool} (h : pure b w) : 0<w.length :=
  List.length_pos_of_mem h.1

end CSR.Tie

#print axioms CSR.Tie.emit_erase_unused
#print axioms CSR.Tie.erase_dictionary_lt
#print axioms CSR.Tie.erase_destination_same
#print axioms CSR.Tie.optimal_nonempty_used
#print axioms CSR.Tie.initial_only_trace
#print axioms CSR.Tie.first_nonloop_exists
#print axioms CSR.Tie.destination_ge_two
#print axioms CSR.Tie.nonempty_pure
