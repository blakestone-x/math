import MatrixGrammar.AbstractCounts
namespace MatrixGrammar
set_option linter.unusedSectionVars false
variable {N T : Type*} [DecidableEq N] [DecidableEq T]

def tested (m : List (Rule N T)) : Finset N := ((requirements m).map Prod.fst).toFinset
def compatible (m : List (Rule N T)) (c : N→ℕ) : Prop :=
  ∀ p∈requirements m,(c p.1 : ℤ)=p.2

theorem source_profile_precheck (m : List (Rule N T)) (M : Mark N T) :
    aSatisfies m M ↔ ∃ c : N→ℕ,compatible m c ∧ precheck (tested m) c M.1 := by
  constructor
  · intro h
    let c := countName M.1
    exact ⟨c,h,(source_precheck_exact _ _ _).mpr (fun _ _=>rfl)⟩
  · rintro ⟨c,hc,hp⟩ p hp'
    have h : p.1∈tested m := List.mem_toFinset.mpr (List.mem_map.mpr ⟨p,hp',rfl⟩)
    rw [(source_precheck_exact _ _ _).mp hp _ h,hc p hp']

theorem source_exact_matrix_prechecked (m : List (Rule N T)) (M M' : Mark N T) :
    ARun m M M' ↔ ∃ c : N→ℕ,compatible m c ∧ precheck (tested m) c M.1 ∧ ATermRun m M M' := by
  rw [source_abstract_matrix_counts,source_profile_precheck]
  constructor
  · rintro ⟨h,⟨c,hc,hp⟩⟩; exact ⟨c,hc,hp,h⟩
  · rintro ⟨c,hc,hp,h⟩; exact ⟨h,⟨c,hc,hp⟩⟩

theorem source_matrix_chain_prechecked {k : ℕ} (Z : Fin (k+1)→Finset N)
    (hZ : ∀ i,Z i⊆Z (Fin.last k)) (m : List (Rule N T)) (hM : tested m=Z (Fin.last k))
    (M M' : Mark N T) :
    ARun m M M' ↔ ∃ c : N→ℕ,compatible m c ∧
      (∃ removed residual : Multiset (N×List T),M.1=removed+residual ∧
        (∀ x∈Z (Fin.last k),countName removed x=c x) ∧
        (∀ x∉Z (Fin.last k),countName removed x=0) ∧
        (∀ i,aggregate (Z i) residual=0)) ∧ ATermRun m M M' := by
  rw [source_exact_matrix_prechecked]
  constructor
  · rintro ⟨c,hc,hp,hr⟩
    rw [hM,source_precheck_exact] at hp
    exact ⟨c,hc,(source_chain_locked_precheck Z hZ c M.1).mpr hp,hr⟩
  · rintro ⟨c,hc,hp,hr⟩
    exact ⟨c,hc,(source_precheck_exact _ _ _).mpr (by rw [hM]; exact (source_chain_locked_precheck Z hZ c M.1).mp hp),hr⟩

theorem source_tested_exact (m : List (Rule N T)) (x : N) :
    x∈tested m ↔ ∃ r∈m,r.forbid=some (Sum.inl x) := by
  induction m with
  | nil => simp [tested,requirements]
  | cons r rs ih =>
    unfold tested at ih ⊢
    rw [List.mem_toFinset] at ih
    rw [requirements]
    simp only [List.map_append,List.map_map,List.toFinset_append,Finset.mem_union,List.mem_toFinset,
      List.mem_cons,Function.comp_def]
    have hh : x∈List.map Prod.fst (headReq r) ↔ r.forbid=some (Sum.inl x) := by
      cases he : r.forbid with
      | none => simp [headReq,he]
      | some a => cases a <;> simp [headReq,he,eq_comm]
    change (x∈List.map Prod.fst (headReq r) ∨ x∈List.map Prod.fst (requirements rs)) ↔ _
    rw [hh,ih]
    constructor
    · rintro (hr|⟨q,hq,hq'⟩)
      · exact ⟨r,Or.inl rfl,hr⟩
      · exact ⟨q,Or.inr hq,hq'⟩
    · rintro ⟨q,hq,hq'⟩
      rcases hq with rfl|hq
      · exact Or.inl hq'
      · exact Or.inr ⟨q,hq,hq'⟩

theorem aRun_append (m n : List (Rule N T)) (M M' : Mark N T) :
    ARun (m++n) M M' ↔ ∃ mid,ARun m M mid ∧ ARun n mid M' := by
  induction m generalizing M M' with
  | nil =>
    constructor
    · intro h; exact ⟨M,ARun.nil _,h⟩
    · rintro ⟨mid,h1,h2⟩; cases h1; exact h2
  | cons r rs ih =>
    constructor
    · intro h
      cases h with
      | cons hs ht =>
        obtain ⟨mid,h1,h2⟩ := (ih _ _).mp ht
        exact ⟨mid,ARun.cons hs h1,h2⟩
    · rintro ⟨mid,h1,h2⟩
      cases h1 with
      | cons hs ht => exact ARun.cons hs ((ih _ _).mpr ⟨mid,ht,h2⟩)

def precheckedMatrixRun (m : List (Rule N T)) (M M' : Mark N T) : Prop :=
  ∃ c : N→ℕ,compatible m c ∧ precheck (tested m) c M.1 ∧ ATermRun m M M'

inductive BoundaryRun : List (List (Rule N T))→Mark N T→Mark N T→Prop
  | nil (M) : BoundaryRun [] M M
  | cons {m ms M M' M''} : precheckedMatrixRun m M M'→BoundaryRun ms M' M''→BoundaryRun (m::ms) M M''

theorem source_boundary_run (plan : List (List (Rule N T))) (M M' : Mark N T) :
    ARun plan.flatten M M' ↔ BoundaryRun plan M M' := by
  induction plan generalizing M M' with
  | nil =>
    constructor
    · intro h; cases h; exact BoundaryRun.nil _
    · intro h; cases h; exact ARun.nil _
  | cons m ms ih =>
    change ARun (m++ms.flatten) M M' ↔ _
    rw [aRun_append]
    constructor
    · rintro ⟨mid,h1,h2⟩
      exact BoundaryRun.cons ((source_exact_matrix_prechecked _ _ _).mp h1) ((ih _ _).mp h2)
    · intro h
      cases h with
      | cons hs ht => exact ⟨_,(source_exact_matrix_prechecked _ _ _).mpr hs,(ih _ _).mpr ht⟩

def grammarAccepts (G : List (List (Rule N T))) (S : N) (w : List T) : Prop :=
  ∃ plan : List (List (Rule N T)),(∀ m∈plan,m∈G) ∧ Run allCheck plan.flatten [Sum.inl S] (w.map Sum.inr)

theorem source_full_boundary_abstraction (G : List (List (Rule N T))) (S : N) (w : List T) :
    grammarAccepts G S w ↔ ∃ plan : List (List (Rule N T)),(∀ m∈plan,m∈G) ∧
      BoundaryRun plan (mark [(Sum.inl S,w)]) (mark (targetDecor w)) := by
  unfold grammarAccepts
  constructor
  · rintro ⟨plan,hp,hr⟩
    exact ⟨plan,hp,(source_boundary_run _ _ _).mp ((source_target_marking_exact S _ w).mp hr)⟩
  · rintro ⟨plan,hp,hr⟩
    exact ⟨plan,hp,(source_target_marking_exact S _ w).mpr ((source_boundary_run _ _ _).mpr hr)⟩

end MatrixGrammar

#print axioms MatrixGrammar.source_profile_precheck
#print axioms MatrixGrammar.source_exact_matrix_prechecked
#print axioms MatrixGrammar.source_matrix_chain_prechecked
#print axioms MatrixGrammar.source_tested_exact
#print axioms MatrixGrammar.aRun_append
#print axioms MatrixGrammar.source_boundary_run
#print axioms MatrixGrammar.source_full_boundary_abstraction
