import Sharp.Sentinel
namespace Sharp
variable {b m : ℕ} {Q : Type*}
abbrev Mask := Bool × Bool × Bool × Bool × Bool
def category (x p : Fin b) : Mask :=
  (decide (x=p), decide (x.val=p.val+1), decide (p.val=x.val+1),
    decide (x.val=0 ∧ p.val+1=b), decide (x.val+1=b ∧ p.val=0))
structure Control (Q : Type*) where
  stage : ℕ
  state : Q
abbrev Ctrl (m : ℕ) (Q : Type*) := Fin m → Control Q
def coherent (m : ℕ) (s : ℕ) (q : Q) : Ctrl m Q := fun _ => ⟨s,q⟩
-- Stages are shifted by one: dummy=0, terminal=1, initial=m+1.
def scanTerm (δ : Fin m → Q → Mask → Q) (xs ps : Fin m → Fin b) (β : Mask)
    (u v : Ctrl m Q) : Prop :=
  ∀ i : Fin m, ∃ j : Fin m, 2 ≤ (u i).stage ∧ (u i).stage ≤ m+1 ∧
    j.val = m+1-(u i).stage ∧
    (v i).stage + 1 = (u i).stage ∧
    (v i).state = δ j (u i).state β ∧ (i=j → category (xs i) (ps i) = β)
def scanEdge (δ : Fin m → Q → Mask → Q) (xs ps : Fin m → Fin b) (u v : Ctrl m Q) : Prop :=
  ∃ β : Mask, scanTerm δ xs ps β u v
def terminalEdge (validQ : Q → Prop) (dummy : Q) (u v : Ctrl m Q) : Prop :=
  ∀ i, (u i).stage=1 ∧ validQ (u i).state ∧ v i = ⟨0,dummy⟩
def validatorEdge (δ : Fin m → Q → Mask → Q) (xs ps : Fin m → Fin b)
    (validQ : Q → Prop) (dummy : Q) (u v : Ctrl m Q) : Prop :=
  scanEdge δ xs ps u v ∨ terminalEdge validQ dummy u v
theorem scan_decreases (δ : Fin m → Q → Mask → Q) (xs ps : Fin m → Fin b) (u v : Ctrl m Q)
    (h : scanEdge δ xs ps u v) (i : Fin m) : (v i).stage < (u i).stage := by
  obtain ⟨β,hβ⟩ := h
  obtain ⟨j,hs,ht,hj,hv,hq,hc⟩ := hβ i
  omega
theorem validator_decreases (δ : Fin m → Q → Mask → Q) (xs ps : Fin m → Fin b)
    (validQ : Q → Prop) (dummy : Q) (u v : Ctrl m Q)
    (h : validatorEdge δ xs ps validQ dummy u v) (i : Fin m) : (v i).stage < (u i).stage := by
  rcases h with hs | ht
  · exact scan_decreases δ xs ps u v hs i
  · obtain ⟨h1,hq,hv⟩ := ht i
    rw [hv,h1]; exact Nat.zero_lt_one
theorem scan_coherent_exact (δ : Fin m → Q → Mask → Q) (xs ps : Fin m → Fin b)
    (s : ℕ) (q : Q) (hs : 2 ≤ s) (ht : s ≤ m+1) (v : Ctrl m Q) :
    scanEdge δ xs ps (coherent m s q) v ↔
      v = coherent m (s-1) (δ ⟨m+1-s,by omega⟩ q (category (xs ⟨m+1-s,by omega⟩) (ps ⟨m+1-s,by omega⟩))) := by
  let j : Fin m := ⟨m+1-s,by omega⟩
  constructor
  · rintro ⟨β,hβ⟩
    obtain ⟨j',h1,h2,hj,hv,hq,hc⟩ := hβ j
    have he : j'=j := Fin.ext hj
    have hβ' := hc he.symm
    funext i
    obtain ⟨k,_,_,hk,hs',hq',_⟩ := hβ i
    have hk' : k=j := Fin.ext hk
    have hh : (v i).stage = s-1 := by exact Nat.eq_sub_of_add_eq hs'
    have hstate : (v i).state = δ j q (category (xs j) (ps j)) := by
      simpa [hk',← hβ'] using hq'
    change v i = ⟨s-1,δ j q (category (xs j) (ps j))⟩
    cases heq : v i with
    | mk a b =>
      rw [heq] at hh hstate
      simp only at hh hstate
      rw [hh,hstate]
  · rintro rfl
    refine ⟨category (xs j) (ps j),fun i => ⟨j,hs,ht,rfl,by dsimp [coherent]; omega,rfl,?_⟩⟩
    intro hi
    rw [hi]
theorem terminal_coherent_exact (hm : 0<m) (validQ : Q→Prop) (dummy q : Q) (v : Ctrl m Q) :
    terminalEdge validQ dummy (coherent m 1 q) v ↔ validQ q ∧ v=coherent m 0 dummy := by
  constructor
  · intro h
    refine ⟨(h ⟨0,hm⟩).2.1,funext (fun i => (h i).2.2)⟩
  · rintro ⟨hq,rfl⟩
    intro i; exact ⟨rfl,hq,rfl⟩
theorem terminal_no_scan (hm : 0<m) (δ : Fin m → Q → Mask → Q) (xs ps : Fin m → Fin b)
    (q : Q) (v : Ctrl m Q) : ¬ scanEdge δ xs ps (coherent m 1 q) v := by
  rintro ⟨β,hβ⟩
  have hh := (hβ ⟨0,hm⟩)
  obtain ⟨_,hs,_,_,_,_,_⟩ := hh
  simp [coherent] at hs
theorem positive_no_terminal (hm : 0<m) (validQ : Q→Prop) (dummy q : Q) (s : ℕ)
    (hs : s≠1) (v : Ctrl m Q) : ¬ terminalEdge validQ dummy (coherent m s q) v := by
  intro h
  exact hs ((h ⟨0,hm⟩).1)
theorem dummy_no_edge (hm : 0<m) (δ : Fin m → Q → Mask → Q) (xs ps : Fin m → Fin b)
    (validQ : Q→Prop) (dummy : Q) (v : Ctrl m Q) :
    ¬ validatorEdge δ xs ps validQ dummy (coherent m 0 dummy) v := by
  intro h
  have hh := validator_decreases δ xs ps validQ dummy _ _ h ⟨0,hm⟩
  exact Nat.not_lt_zero _ hh
end Sharp

#print axioms Sharp.Mask
#print axioms Sharp.category
#print axioms Sharp.Control
#print axioms Sharp.Ctrl
#print axioms Sharp.coherent
#print axioms Sharp.scanTerm
#print axioms Sharp.scanEdge
#print axioms Sharp.terminalEdge
#print axioms Sharp.validatorEdge
#print axioms Sharp.scan_decreases
#print axioms Sharp.validator_decreases
#print axioms Sharp.scan_coherent_exact
#print axioms Sharp.terminal_coherent_exact
#print axioms Sharp.terminal_no_scan
#print axioms Sharp.positive_no_terminal
#print axioms Sharp.dummy_no_edge
