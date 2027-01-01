import Power
namespace CSR.Tie
open scoped BigOperators

abbrev Edge (s : ℕ) := Fin (s+1) × Bool
def label {s : ℕ} (T : Table s) (e : Edge s) := (T e.1 e.2).2
def trace {s : ℕ} (T : Table s) (i : Fin (s+1)) : List Bool → List (Edge s)
  | [] => []
  | b::p => (i,b)::trace T (T i b).1 p

theorem trace_length {s : ℕ} (T : Table s) (i : Fin (s+1)) (p : List Bool) :
    (trace T i p).length=p.length := by
  induction p generalizing i with
  | nil => rfl
  | cons b p ih => simp [trace,ih]

theorem emit_trace {s : ℕ} (T : Table s) (i : Fin (s+1)) (p : List Bool) :
    emit T i p=(trace T i p).flatMap (label T) := by
  induction p generalizing i with
  | nil => rfl
  | cons b p ih => simp [trace,emit,label,ih]

def zeros (w : List Bool) := w.count false
def ones (w : List Bool) := w.count true

theorem counts_length (w : List Bool) : zeros w+ones w=w.length := by
  induction w with
  | nil => rfl
  | cons b w ih => cases b <;> simp [zeros,ones] at ih ⊢ <;> omega

theorem flatMap_count {α : Type*} (l : List α) (f : α → List Bool) (b : Bool) :
    (l.flatMap f).count b=(l.map (fun a=>(f a).count b)).sum := by
  induction l with
  | nil => rfl
  | cons a l ih => simp [List.count_append,ih]

def monotoneWord (w : List Bool) : Prop := w.Pairwise (fun a b => a=true → b=true)

theorem repeat_monotone (m : ℕ) (b : Bool) : monotoneWord (List.replicate m b) := by
  induction m with
  | zero => simp [monotoneWord]
  | succ m ih =>
    simp only [monotoneWord,List.replicate_succ,List.pairwise_cons] at *
    refine ⟨?_,ih⟩
    intro x hx hb
    have hx' : x=b := List.eq_of_mem_replicate hx
    simpa [hx'] using hb

theorem two_run_monotone (a b : ℕ) :
    monotoneWord (List.replicate a false++List.replicate b true) := by
  unfold monotoneWord
  rw [List.pairwise_append]
  refine ⟨repeat_monotone a false,repeat_monotone b true,?_⟩
  intro x hx y hy h
  have hx' : x=false := List.eq_of_mem_replicate hx
  simp [hx'] at h

def mixed (w : List Bool) : Prop := false∈w ∧ true∈w
instance (w : List Bool) : Decidable (mixed w) := inferInstanceAs (Decidable (_∧_))

theorem no_mixed_of_no_false (w : List Bool) (h : false∉w) : ¬mixed w := fun H=>h H.1

theorem mixed_tail_no_false {α : Type*} (f : α → List Bool) (a : α) (l : List α)
    (hm : mixed (f a)) (hs : monotoneWord ((a::l).flatMap f)) :
    false∉l.flatMap f := by
  unfold monotoneWord at hs
  simp only [List.flatMap_cons,List.pairwise_append] at hs
  intro h
  have H:=hs.2.2 true hm.2 false h rfl
  contradiction

theorem mixed_sum_bound {α : Type*} (f : α → List Bool) (l : List α) (E : ℕ)
    (hs : monotoneWord (l.flatMap f))
    (hb : ∀ a∈l,mixed (f a) → (f a).length≤E) :
    (l.map (fun a=>if mixed (f a) then (f a).length else 0)).sum≤E := by
  induction l with
  | nil => simp
  | cons a l ih =>
    have hs' : monotoneWord (l.flatMap f) := by
      unfold monotoneWord at hs
      simp only [List.flatMap_cons,List.pairwise_append] at hs
      exact hs.2.1
    by_cases hm : mixed (f a)
    · have hnf:=mixed_tail_no_false f a l hm hs
      have hz : (l.map (fun a=>if mixed (f a) then (f a).length else 0)).sum=0 := by
        apply List.sum_eq_zero
        intro x hx
        obtain ⟨a,ha,rfl⟩:=List.mem_map.mp hx
        have hna : ¬mixed (f a) := by
          intro H
          exact hnf (List.mem_flatMap.mpr ⟨a,ha,H.1⟩)
        simp [hna]
      simp [hm,hz,hb a (by simp) hm]
    · simp only [List.map_cons,List.sum_cons,if_neg hm,zero_add]
      exact ih hs' (fun x hx=>hb x (by simp [hx]))

end CSR.Tie

#print axioms CSR.Tie.trace_length
#print axioms CSR.Tie.emit_trace
#print axioms CSR.Tie.counts_length
#print axioms CSR.Tie.flatMap_count
#print axioms CSR.Tie.repeat_monotone
#print axioms CSR.Tie.two_run_monotone
#print axioms CSR.Tie.no_mixed_of_no_false
#print axioms CSR.Tie.mixed_tail_no_false
#print axioms CSR.Tie.mixed_sum_bound
