import Search
namespace PivotSupport
variable {A B : Type*} [LinearOrder A] [LinearOrder B] [Fintype A] [Fintype B]

def TraceStates (x : Assignment A B) : List (Move A B)→List (Assignment A B)
  | [] => [x]
  | m::l => x::TraceStates (applyMove x m) l

omit [LinearOrder B] [Fintype A] [Fintype B] in
theorem trace_length (x : Assignment A B) (l : List (Move A B)) :
    (TraceStates x l).length=l.length+1 := by
  induction l generalizing x with
  | nil => rfl
  | cons m l ih => simp [TraceStates,ih]

omit [LinearOrder B] [Fintype A] [Fintype B] in
theorem trace_monotone (F : Assignment A B → ℚ) (ok : Assignment A B → Move A B → Prop)
    (hstrict : ∀ x m, ok x m → F x < F (applyMove x m)) (x : Assignment A B)
    (l : List (Move A B)) (h : LegalPath ok x l) :
    ∀ y∈TraceStates x l,F x ≤ F y := by
  induction l generalizing x with
  | nil =>
    intro y hy
    simp [TraceStates] at hy
    subst y
    exact le_rfl
  | cons m l ih =>
    intro y hy
    rcases List.mem_cons.mp hy with he|he
    · subst y; exact le_rfl
    · exact (hstrict x m h.1).le.trans (ih _ h.2 y he)

omit [LinearOrder B] [Fintype A] [Fintype B] in
theorem trace_nodup (F : Assignment A B → ℚ) (ok : Assignment A B → Move A B → Prop)
    (hstrict : ∀ x m, ok x m → F x < F (applyMove x m)) (x : Assignment A B)
    (l : List (Move A B)) (h : LegalPath ok x l) :
    (TraceStates x l).Nodup := by
  induction l generalizing x with
  | nil => simp [TraceStates]
  | cons m l ih =>
    rw [TraceStates,List.nodup_cons]
    refine ⟨?_,ih _ h.2⟩
    intro he
    have hle := trace_monotone F ok hstrict (applyMove x m) l h.2 x he
    exact (not_lt_of_ge hle) (hstrict x m h.1)

omit [LinearOrder B] in
theorem strict_path_length_bound (F : Assignment A B → ℚ) (ok : Assignment A B → Move A B → Prop)
    (hstrict : ∀ x m, ok x m → F x < F (applyMove x m)) (x : Assignment A B)
    (l : List (Move A B)) (h : LegalPath ok x l) :
    l.length+1 ≤ Fintype.card (Assignment A B) := by
  classical
  have hh := Finset.card_le_univ (TraceStates x l).toFinset
  rwa [List.toFinset_card_of_nodup (trace_nodup F ok hstrict x l h),trace_length] at hh

variable [LinearOrder (Assignment A B)] [LinearOrder (Move A B)]

/-- Test increasing depths from start until fuel is exhausted, or a path is
    found. The caller supplies a universal finite-state bound, not ell. -/
def SearchUpTo (N : A → Finset A) (D : ℕ)
    (ok : Assignment A B → Move A B → Prop) (decOK : ∀ x m, Decidable (ok x m))
    (x : Assignment A B) : ℕ→ℕ→Option (ℕ×List (Move A B))
  | _,0 => none
  | start,fuel+1 =>
    match PivotTest N D ok decOK x start with
    | some l => some (start,l)
    | none => SearchUpTo N D ok decOK x (start+1) fuel

theorem boundedSearch_sound (N : A → Finset A) (D : ℕ)
    (ok : Assignment A B → Move A B → Prop) (decOK : ∀ x m, Decidable (ok x m))
    (x : Assignment A B) (start fuel d : ℕ) (l : List (Move A B))
    (h : SearchUpTo N D ok decOK x start fuel=some (d,l)) :
    start ≤ d ∧ d < start+fuel ∧ PivotTest N D ok decOK x d=some l ∧
      ∀ j, start ≤ j → j < d → PivotTest N D ok decOK x j=none := by
  induction fuel generalizing start with
  | zero => cases h
  | succ fuel ih =>
    rw [SearchUpTo] at h
    cases htest : PivotTest N D ok decOK x start with
    | none =>
      rw [htest] at h
      obtain ⟨hlo,hhi,hret,hprev⟩ := ih (start+1) h
      refine ⟨by omega,by omega,hret,?_⟩
      intro j hj hj'
      by_cases hsame : j=start
      · rwa [hsame]
      · exact hprev j (by omega) hj'
    | some r =>
      rw [htest] at h
      injection h with he
      have hd := congrArg Prod.fst he
      have hr := congrArg Prod.snd he
      dsimp only at hd hr
      subst d; subst l
      exact ⟨le_rfl,by omega,htest,by intro j hj hj'; omega⟩

theorem boundedSearch_complete (N : A → Finset A) (D : ℕ)
    (ok : Assignment A B → Move A B → Prop) (decOK : ∀ x m, Decidable (ok x m))
    (x : Assignment A B) (start fuel j : ℕ) (hj : start ≤ j ∧ j < start+fuel)
    (h : ∃ l,PivotTest N D ok decOK x j=some l) :
    ∃ d l,SearchUpTo N D ok decOK x start fuel=some (d,l) := by
  induction fuel generalizing start with
  | zero => omega
  | succ fuel ih =>
    rw [SearchUpTo]
    cases htest : PivotTest N D ok decOK x start with
    | some l => exact ⟨start,l,rfl⟩
    | none =>
      have hne : j≠start := by
        intro he
        subst j
        obtain ⟨l,hl⟩ := h
        rw [htest] at hl
        cases hl
      exact ih (start+1) ⟨by omega,by omega⟩

/-- End-to-end effective bounded-interaction nearest pivot algorithm:
    the finite state's cardinality is an a priori bound on the number of
    increasing states, not a parameter supplied by the caller. -/
theorem executable_nearest_pivot (N : A → Finset A) (hN : SymmetricN N) (D : ℕ)
    (hD : ∀ a,(N a).card ≤ D) (dom : A → Finset B) (F : Assignment A B → ℚ)
    (hlocal : FeasibleDependency dom N F) (decOK : ∀ x m, Decidable (Improving dom F x m))
    (x : Assignment A B) (hx : Feasible dom x) :
    ∃ ell l,
      SearchUpTo N D (Improving dom F) decOK x 0 (Fintype.card (Assignment A B)+1)=some (ell,l) ∧
      l.length=ell ∧ LegalPath (Improving dom F) x l ∧
      LocalOptimum (Improving dom F) (endState x l) ∧
      (∀ r : List (Move A B), LegalPath (Improving dom F) x r →
        LocalOptimum (Improving dom F) (endState x r) → ell ≤ r.length) ∧
      (Supports N (InitialRoots (Improving dom F) x) ell).length ≤ Nat.choose ((2*D+2)*ell) ell := by
  obtain ⟨l,hl,hopt⟩ := finite_reachable_optimum (Improving dom F) F (fun x m h => h.2.2) x
  have hb := strict_path_length_bound F (Improving dom F) (fun x m h => h.2.2) x l hl
  have hs := (pivotTest_exact N hN D hD dom F hlocal decOK x hx l.length).2 ⟨l,le_rfl,hl,hopt⟩
  obtain ⟨ell,r,hr⟩ := boundedSearch_complete N D (Improving dom F) decOK x 0
    (Fintype.card (Assignment A B)+1) l.length (by omega) hs
  obtain ⟨hlo,hhi,hret,hprev⟩ := boundedSearch_sound N D (Improving dom F) decOK x 0
    (Fintype.card (Assignment A B)+1) ell r hr
  obtain ⟨hlen,hlegal,ho⟩ := pivotTest_sound N D (Improving dom F) decOK x ell r hret
  have hmin : ∀ w : List (Move A B), LegalPath (Improving dom F) x w →
      LocalOptimum (Improving dom F) (endState x w) → ell ≤ w.length := by
    intro w hw hwo
    by_contra hn
    have ht := (pivotTest_exact N hN D hD dom F hlocal decOK x hx w.length).2 ⟨w,le_rfl,hw,hwo⟩
    obtain ⟨z,hz⟩ := ht
    rw [hprev w.length (by omega) (by omega)] at hz
    cases hz
  refine ⟨ell,r,hr,by have := hmin r hlegal ho; omega,hlegal,ho,hmin,?_⟩
  have ht := (feasible_layer_test_exact N hN D hD dom F hlocal x hx ell).2 ⟨r,hlen,hlegal,ho⟩
  exact supports_binomial N _ D ell hD ht.1

#print axioms trace_length
#print axioms trace_monotone
#print axioms trace_nodup
#print axioms strict_path_length_bound
#print axioms boundedSearch_sound
#print axioms boundedSearch_complete
#print axioms executable_nearest_pivot

end PivotSupport
