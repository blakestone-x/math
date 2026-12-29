import Mathlib.Tactic
namespace SATGap
variable {I C F : Type*} [Field F] [LinearOrder F] [IsStrictOrderedRing F]
def K (L : F) := L^2+2*L-1
def literal (p m : I → F) (i : I) (b : Bool) := if b then p i else m i
def sat (clause : C → Finset (I × Bool)) (assignment : I → Bool) : Prop :=
  ∀ j, ∃ x ∈ clause j, assignment x.1 = x.2
def feasible (L R : F) (clause : C → Finset (I × Bool)) (p m : I → F) : Prop :=
  (∀ i, L ≤ p i ∧ L ≤ m i ∧ p i ≤ L*R ∧ m i ≤ L*R ∧ K L < p i+m i) ∧
  (∀ j, ∃ x ∈ clause j, literal p m x.1 x.2 + 2 < R)
def strongFeasible (L R : F) (clause : C → Finset (I × Bool)) (p m : I → F) : Prop :=
  feasible L R clause p m ∧ (∀ i, p i < K L ∧ m i < K L)

theorem extract_assignment (L R : F) (clause : C → Finset (I × Bool)) (p m : I → F)
    (h : feasible L R clause p m) (hR : R ≤ K L/2+2) :
    ∃ assignment, sat clause assignment := by
  let assignment : I → Bool := fun i => decide (p i+2<R)
  refine ⟨assignment,?_⟩
  intro j
  obtain ⟨⟨i,b⟩,hi,hb⟩ := h.2 j
  refine ⟨(i,b),hi,?_⟩
  cases b with
  | false =>
    have hm : m i+2<R := by simpa [literal] using hb
    have hp : ¬ p i+2<R := by
      intro hp
      have hk := (h.1 i).2.2.2.2
      linarith
    simp [assignment,hp]
  | true =>
    have hp : p i+2<R := by simpa [literal] using hb
    simp [assignment,hp]

theorem strict_lower [Nonempty C] (L R : F) (clause : C → Finset (I × Bool)) (p m : I → F)
    (h : feasible L R clause p m) : L+2<R := by
  obtain ⟨⟨i,b⟩,_,hb⟩ := h.2 (Classical.choice (inferInstance : Nonempty C))
  have hpm := h.1 i
  cases b <;> simp [literal] at hb <;> linarith [hpm.1,hpm.2.1]

theorem unsat_lower (L R : F) (clause : C → Finset (I × Bool)) (p m : I → F)
    (h : feasible L R clause p m) (hu : ¬ ∃ assignment, sat clause assignment) :
    K L/2+2<R := by
  by_contra! hR
  exact hu (extract_assignment L R clause p m h hR)

theorem sat_upper (L η : F) (hL : 2 ≤ L) (hη : 0<η)
    (clause : C → Finset (I × Bool)) (assignment : I → Bool) (hs : sat clause assignment) :
    ∃ p m : I → F, strongFeasible L (L+2+η) clause p m := by
  let p : I → F := fun i => if assignment i then L else L*(L+1)
  let m : I → F := fun i => if assignment i then L*(L+1) else L
  refine ⟨p,m,⟨⟨?_,?_⟩,?_⟩⟩
  · intro i
    have h1 : L ≤ L*(L+1) := by nlinarith
    have h2 : L*(L+1) ≤ L*(L+2+η) := by
      exact mul_le_mul_of_nonneg_left (by linarith) (by linarith)
    have h3 : L ≤ L*(L+2+η) := h1.trans h2
    have h4 : K L < L+L*(L+1) := by unfold K; nlinarith
    have h5 : K L < L*(L+1)+L := by linarith
    cases hi : assignment i <;> simp [p,m,hi,h1,h2,h3,h4,h5]
  · intro j
    obtain ⟨⟨i,b⟩,hi,hb⟩ := hs j
    refine ⟨(i,b),hi,?_⟩
    cases b <;> simp [literal,p,m,hb] <;> linarith
  · intro i
    have h1 : L < K L := by unfold K; nlinarith
    have h2 : L*(L+1) < K L := by unfold K; nlinarith
    cases hi : assignment i <;> simp [p,m,hi,h1,h2]

theorem universal_upper (L η : F) (hL : 2 ≤ L) (hη : 0<η) (hη1 : η<1)
    (clause : C → Finset (I × Bool)) (hcl : ∀ j, (clause j).Nonempty) :
    ∃ p m : I → F, strongFeasible L (K L/2+2+η) clause p m := by
  let p : I → F := fun _ => K L/2+η/2
  have hK : 0<K L := by unfold K; nlinarith
  have hL' : 0<L := by linarith
  have hcap : K L/2+η/2 ≤ L*(K L/2+2+η) := by
    nlinarith [mul_nonneg (show 0≤L-1 by linarith) (show 0≤K L/2+η/2 by positivity)]
  refine ⟨p,p,⟨⟨?_,?_⟩,?_⟩⟩
  · intro i
    simp only [p]
    refine ⟨?_,?_,hcap,hcap,?_⟩ <;> unfold K <;> nlinarith
  · intro j
    obtain ⟨⟨i,b⟩,hi⟩ := hcl j
    refine ⟨(i,b),hi,?_⟩
    cases b <;> simp [literal,p] <;> linarith
  · intro i
    simp [p,K]
    nlinarith

theorem ratio_gap (L : F) (hL : 2≤L) :
    L/2 ≤ (K L/2+2)/(L+2) := by
  apply (le_div_iff₀ (by linarith : 0<L+2)).mpr
  unfold K
  nlinarith

def feasibleRatios (L : F) (clause : C → Finset (I × Bool)) : Set F :=
  {R | ∃ p m, feasible L R clause p m}

def strongRatios (L : F) (clause : C → Finset (I × Bool)) : Set F :=
  {R | ∃ p m, strongFeasible L R clause p m}

open Classical in
theorem exact_infima [Nonempty C] (L : F) (hL : 2 ≤ L)
    (clause : C → Finset (I × Bool)) (hcl : ∀ j, (clause j).Nonempty) :
    let a := if ∃ assignment, sat clause assignment then L+2 else K L/2+2
    IsGLB (feasibleRatios L clause) a ∧
      IsGLB (strongRatios L clause) a ∧ a ∉ feasibleRatios L clause := by
  classical
  let a := if ∃ assignment, sat clause assignment then L+2 else K L/2+2
  change IsGLB (feasibleRatios L clause) a ∧ IsGLB (strongRatios L clause) a ∧
    a ∉ feasibleRatios L clause
  have lower : ∀ R ∈ feasibleRatios L clause, a<R := by
    rintro R ⟨p,m,h⟩
    by_cases hs : ∃ assignment, sat clause assignment
    · simpa [a,hs] using strict_lower L R clause p m h
    · simpa [a,hs] using unsat_lower L R clause p m h hs
  have upper : ∀ η : F, 0<η → η<1 → a+η ∈ strongRatios L clause := by
    intro η hη hη1
    by_cases hs : ∃ assignment, sat clause assignment
    · obtain ⟨v,hv⟩ := hs
      have ha : a=L+2 := if_pos ⟨v,hv⟩
      rw [ha]
      exact sat_upper L η hL hη clause v hv
    · have ha : a=K L/2+2 := if_neg hs
      rw [ha]
      exact universal_upper L η hL hη hη1 clause hcl
  have incl : strongRatios L clause ⊆ feasibleRatios L clause := by
    rintro R ⟨p,m,h⟩
    exact ⟨p,m,h.1⟩
  have glbStrong : IsGLB (strongRatios L clause) a := by
    refine ⟨fun R hR => (lower R (incl hR)).le, ?_⟩
    intro b hb
    by_contra! hab
    let η := min ((b-a)/2) (1/2)
    have hη : 0<η := by dsimp [η]; exact lt_min (by linarith) (by norm_num)
    have hη1 : η<1 := by dsimp [η]; exact (min_le_right _ _).trans_lt (by norm_num)
    have hle : η≤(b-a)/2 := min_le_left _ _
    have h := hb (upper η hη hη1)
    linarith
  refine ⟨⟨fun R hR => (lower R hR).le, ?_⟩,glbStrong,?_⟩
  · intro b hb
    exact glbStrong.2 (fun R hR => hb (incl hR))
  · intro h
    exact (lt_irrefl a) (lower a h)

theorem fixed_decision [Nonempty C] (clause : C → Finset (I × Bool)) :
    (∃ R ≤ (5:F), R ∈ feasibleRatios 2 clause) ↔ ∃ assignment, sat clause assignment := by
  constructor
  · rintro ⟨R,hR,p,m,h⟩
    exact extract_assignment 2 R clause p m h (by norm_num [K]; linarith)
  · rintro ⟨v,hv⟩
    refine ⟨9/2,by norm_num,?_⟩
    obtain ⟨p,m,h⟩ := sat_upper (2:F) (1/2) (by norm_num) (by norm_num) clause v hv
    exact ⟨p,m,by norm_num at h; exact h.1⟩

theorem forward_true (a : ℕ → Bool) (h : ∀ i, a i = true → a (i+1) = true)
    (i : ℕ) (hi : a i = true) (r : ℕ) : a (i+r) = true := by
  induction r with
  | zero => simpa using hi
  | succ r ih => exact h (i+r) ih

theorem cycle_constant (n : ℕ) (hn : 0<n) (a : ℕ → Bool)
    (period : ∀ i, a (i+n) = a i)
    (implies : ∀ i, a i = true → a (i+1) = true) :
    ∀ i j, a i = a j := by
  have periodMul : ∀ j r, a (j+r*n) = a j := by
    intro j r
    induction r with
    | zero => simp
    | succ r ih => rw [Nat.succ_mul, ← Nat.add_assoc, period, ih]
  have alltrue : ∀ i, a i = true → ∀ j, a j = true := by
    intro i hi j
    have hle : i ≤ j+i*n := by nlinarith
    have he := forward_true a implies i hi (j+i*n-i)
    rwa [Nat.add_sub_of_le hle,periodMul] at he
  intro i j
  cases hi : a i <;> cases hj : a j
  · rfl
  · exact hi.symm.trans (alltrue j hj i)
  · exact (alltrue i hi j).symm.trans hj
  · rfl

theorem finite_cycle_constant (n : ℕ) (hn : 0<n) (a : Fin n → Bool)
    (imp : ∀ i : Fin n, a i = true → a ⟨(i.val+1)%n,Nat.mod_lt _ hn⟩ = true) :
    ∀ i j, a i = a j := by
  let b : ℕ → Bool := fun i => a ⟨i%n,Nat.mod_lt _ hn⟩
  have hperiod : ∀ i, b (i+n) = b i := by
    intro i
    simp [b]
  have himp : ∀ i, b i = true → b (i+1) = true := by
    intro i hi
    have h := imp ⟨i%n,Nat.mod_lt _ hn⟩ hi
    simpa [b,Nat.mod_add_mod] using h
  intro i j
  have h := cycle_constant n hn b hperiod himp i.val j.val
  simpa [b,Nat.mod_eq_of_lt i.isLt,Nat.mod_eq_of_lt j.isLt] using h

end SATGap
#print axioms SATGap.extract_assignment
#print axioms SATGap.strict_lower
#print axioms SATGap.unsat_lower
#print axioms SATGap.sat_upper
#print axioms SATGap.universal_upper
#print axioms SATGap.ratio_gap
#print axioms SATGap.exact_infima
#print axioms SATGap.fixed_decision
#print axioms SATGap.forward_true
#print axioms SATGap.cycle_constant
#print axioms SATGap.finite_cycle_constant
