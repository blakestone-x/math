import Mathlib.Tactic
namespace CBUCycle

def sign (a : Bool) : ℤ := if a then 1 else -1

def FiveRule (a b c d e : Bool) : Prop :=
  (a = false ∧ b = false ∧ c = true ∧ d = true ∧ e = true) ∨
  (a = true ∧ b = false ∧ c = false ∧ d = true ∧ e = true) ∨
  (a = true ∧ b = true ∧ c = false ∧ d = false ∧ e = true) ∨
  (a = true ∧ b = true ∧ c = true ∧ d = false ∧ e = false) ∨
  (a = false ∧ b = true ∧ c = true ∧ d = true ∧ e = false) ∨
  (a = true ∧ b = true ∧ c = false ∧ d = false ∧ e = false) ∨
  (a = false ∧ b = true ∧ c = true ∧ d = false ∧ e = false) ∨
  (a = false ∧ b = false ∧ c = true ∧ d = true ∧ e = false) ∨
  (a = false ∧ b = false ∧ c = false ∧ d = true ∧ e = true) ∨
  (a = true ∧ b = false ∧ c = false ∧ d = false ∧ e = true)

def Allowed (a b c d : Bool) : Prop :=
  (a = false ∧ b = false ∧ c = true ∧ d = true) ∨
  (a = false ∧ b = true ∧ c = true ∧ d = true) ∨
  (a = true ∧ b = true ∧ c = true ∧ d = false) ∨
  (a = true ∧ b = true ∧ c = false ∧ d = false) ∨
  (a = true ∧ b = false ∧ c = false ∧ d = true)

def phase (a b c d : Bool) : ℕ :=
  if !a && !b && c && d then 0
  else if !a && b && c && d then 1
  else if a && b && c && !d then 2
  else if a && b && !c && !d then 3
  else if a && !b && !c && d then 4 else 5

theorem sign_not (a : Bool) : sign (!a) = - sign a := by
  cases a <;> decide

theorem five_sum (a b c d e : Bool) (h : FiveRule a b c d e) :
    sign a + sign b + sign c + sign d + sign e = 1 ∨
    sign a + sign b + sign c + sign d + sign e = -1 := by
  cases a <;> cases b <;> cases c <;> cases d <;> cases e <;>
    simp_all [FiveRule, sign]

theorem five_reverse (a b c d e : Bool) (h : FiveRule a b c d e) :
    FiveRule (!a) (!b) (!c) (!d) (!e) := by
  cases a <;> cases b <;> cases c <;> cases d <;> cases e <;>
    simp_all [FiveRule]

theorem five_positive_window (a b c d e : Bool) (h : FiveRule a b c d e)
    (hs : sign a + sign b + sign c + sign d + sign e = 1) :
    Allowed a b c d := by
  cases a <;> cases b <;> cases c <;> cases d <;> cases e <;>
    simp_all [FiveRule, Allowed, sign]

theorem phase_lt (a b c d : Bool) (h : Allowed a b c d) :
    phase a b c d < 5 := by
  cases a <;> cases b <;> cases c <;> cases d <;> simp_all [Allowed, phase]

theorem phase_step (a b c d e : Bool) (h : Allowed a b c d)
    (h' : Allowed b c d e) : phase b c d e = (phase a b c d + 1) % 5 := by
  cases a <;> cases b <;> cases c <;> cases d <;> cases e <;>
    simp_all [Allowed, phase]

def seqPhase (s : ℕ → Bool) (i : ℕ) : ℕ :=
  phase (s i) (s (i+1)) (s (i+2)) (s (i+3))

theorem seq_phase_step (s : ℕ → Bool)
    (h : ∀ i, Allowed (s i) (s (i+1)) (s (i+2)) (s (i+3))) (i : ℕ) :
    seqPhase s (i+1) = (seqPhase s i + 1) % 5 := by
  exact phase_step _ _ _ _ _ (h i) (h (i+1))

theorem seq_phase_formula (s : ℕ → Bool)
    (h : ∀ i, Allowed (s i) (s (i+1)) (s (i+2)) (s (i+3))) (i : ℕ) :
    seqPhase s i = (seqPhase s 0 + i) % 5 := by
  induction i with
  | zero =>
    have hh := phase_lt _ _ _ _ (h 0)
    change seqPhase s 0 < 5 at hh
    simp [Nat.mod_eq_of_lt hh]
  | succ i ih =>
    rw [seq_phase_step s h i, ih]
    omega

theorem period_five_dvd (n : ℕ) (s : ℕ → Bool)
    (h : ∀ i, Allowed (s i) (s (i+1)) (s (i+2)) (s (i+3)))
    (hp : ∀ i, s (i+n) = s i) : 5 ∣ n := by
  have hn : seqPhase s n = seqPhase s 0 := by
    unfold seqPhase
    have h0 := hp 0
    have h1 := hp 1
    have h2 := hp 2
    have h3 := hp 3
    simp only [Nat.zero_add] at h0
    rw [h0, Nat.add_comm n 1, h1, Nat.add_comm n 2, h2, Nat.add_comm n 3, h3]
  have h2 := seq_phase_formula s h n
  have hh := phase_lt _ _ _ _ (h 0)
  change seqPhase s 0 < 5 at hh
  omega

def conserved (s t : ℕ → Bool) (i : ℕ) : ℤ :=
  sign (s i) + sign (s (i+1)) + sign (s (i+2)) + sign (s (i+3)) - sign (t i)

def FourCycle (s t : ℕ → Bool) (i : ℕ) : Prop :=
  sign (s i) + sign (t (i+1)) - sign (s (i+4)) - sign (t i) = 0

theorem conservation_step (s t : ℕ → Bool) (i : ℕ) (h : FourCycle s t i) :
    conserved s t (i+1) = conserved s t i := by
  unfold FourCycle at h
  unfold conserved
  change sign (s (i+1)) + sign (s (i+2)) + sign (s (i+3)) +
    sign (s (i+4)) - sign (t (i+1)) = _
  linarith

theorem conserve_all (s t : ℕ → Bool) (h : ∀ i, FourCycle s t i) (i : ℕ) :
    conserved s t i = conserved s t 0 := by
  induction i with
  | zero => rfl
  | succ i ih => exact (conservation_step s t i (h i)).trans ih

theorem cycle_obstruction (n : ℕ) (s t : ℕ → Bool)
    (hp : ∀ i, s (i+n) = s i)
    (h4 : ∀ i, FourCycle s t i)
    (h5 : ∀ i, FiveRule (s i) (s (i+1)) (s (i+2)) (s (i+3)) (!(t i))) :
    5 ∣ n := by
  have hsum : conserved s t 0 = 1 ∨ conserved s t 0 = -1 := by
    have hh := five_sum _ _ _ _ _ (h5 0)
    simpa [sign_not, conserved, sub_eq_add_neg] using hh
  rcases hsum with hpos | hneg
  · apply period_five_dvd n s _ hp
    intro i
    apply five_positive_window _ _ _ _ _ (h5 i)
    have hh := (conserve_all s t h4 i).trans hpos
    simpa [sign_not, conserved, sub_eq_add_neg] using hh
  · apply period_five_dvd n (fun i => !(s i)) _ (fun i => by simp only [hp i])
    intro i
    apply five_positive_window _ _ _ _ _ (five_reverse _ _ _ _ _ (h5 i))
    have hh := (conserve_all s t h4 i).trans hneg
    simp only [sign_not]
    unfold conserved at hh
    linarith

def Step (a b : Bool) (x y : ℝ) : Prop :=
  if a = b then (if a then x < y else y < x) else x = y

theorem four_labels (a b c d : Bool) (x y z w : ℝ)
    (h₁ : Step a b x y) (h₂ : Step b c y z)
    (h₃ : Step c d z w) (h₄ : Step d a w x) :
    sign a + sign b + sign c + sign d = 0 := by
  cases a <;> cases b <;> cases c <;> cases d <;>
    simp_all [Step, sign] <;> linarith

theorem five_labels (a b c d e : Bool) (v w x y z : ℝ)
    (h₁ : Step a b v w) (h₂ : Step b c w x)
    (h₃ : Step c d x y) (h₄ : Step d e y z) (h₅ : Step e a z v) :
    FiveRule a b c d e := by
  cases a <;> cases b <;> cases c <;> cases d <;> cases e <;>
    simp_all [Step, FiveRule] <;> linarith

def Arc (L R : ℕ → ℝ) (u v : ℕ) (a : Bool) (x : ℝ) : Prop :=
  if a then x = R u ∧ x = L v else x = L u ∧ x = R v

theorem arc_reverse (L R : ℕ → ℝ) (u v : ℕ) (a : Bool) (x : ℝ)
    (h : Arc L R u v a x) : Arc L R v u (!a) x := by
  cases a <;> simp [Arc] at h ⊢ <;> exact ⟨h.2, h.1⟩

theorem arc_step (L R : ℕ → ℝ) (u v w : ℕ) (a b : Bool) (x y : ℝ)
    (hL : L v < R v) (hx : Arc L R u v a x) (hy : Arc L R v w b y) :
    Step a b x y := by
  cases a <;> cases b <;> simp_all [Arc, Step] <;> linarith

theorem interval_cycle_obstruction (n : ℕ) (L R : ℕ → ℝ)
    (s t : ℕ → Bool) (x y : ℕ → ℝ)
    (hL : ∀ i, L i < R i) (hp : ∀ i, s (i+n) = s i)
    (hx : ∀ i, Arc L R i (i+1) (s i) (x i))
    (hy : ∀ i, Arc L R i (i+4) (t i) (y i)) :
    5 ∣ n := by
  apply cycle_obstruction n s t hp
  · intro i
    have h₁ := arc_step L R i (i+1) (i+5) (s i) (t (i+1)) (x i) (y (i+1)) (hL _) (hx i) (hy (i+1))
    have h₂ := arc_step L R (i+1) (i+5) (i+4) (t (i+1)) (!(s (i+4))) (y (i+1)) (x (i+4)) (hL _) (hy (i+1)) (arc_reverse _ _ _ _ _ _ (hx (i+4)))
    have h₃ := arc_step L R (i+5) (i+4) i (!(s (i+4))) (!(t i)) (x (i+4)) (y i) (hL _) (arc_reverse _ _ _ _ _ _ (hx (i+4))) (arc_reverse _ _ _ _ _ _ (hy i))
    have h₄ := arc_step L R (i+4) i (i+1) (!(t i)) (s i) (y i) (x i) (hL _) (arc_reverse _ _ _ _ _ _ (hy i)) (hx i)
    have hh := four_labels _ _ _ _ _ _ _ _ h₁ h₂ h₃ h₄
    simpa [FourCycle, sign_not, sub_eq_add_neg] using hh
  · intro i
    exact five_labels _ _ _ _ _ _ _ _ _ _
      (arc_step _ _ _ _ _ _ _ _ _ (hL _) (hx i) (hx (i+1)))
      (arc_step _ _ _ _ _ _ _ _ _ (hL _) (hx (i+1)) (hx (i+2)))
      (arc_step _ _ _ _ _ _ _ _ _ (hL _) (hx (i+2)) (hx (i+3)))
      (arc_step _ _ _ _ _ _ _ _ _ (hL _) (hx (i+3)) (arc_reverse _ _ _ _ _ _ (hy i)))
      (arc_step _ _ _ _ _ _ _ _ _ (hL _) (arc_reverse _ _ _ _ _ _ (hy i)) (hx i))

def Touch (L R : ℕ → ℝ) (u v : ℕ) : Prop :=
  R u = L v ∨ L u = R v

noncomputable def forward (L R : ℕ → ℝ) (u v : ℕ) : Bool :=
  if R u = L v then true else false

noncomputable def label (L R : ℕ → ℝ) (u v : ℕ) : ℝ :=
  if forward L R u v then R u else L u

theorem touch_arc (L R : ℕ → ℝ) (u v : ℕ) (h : Touch L R u v) :
    Arc L R u v (forward L R u v) (label L R u v) := by
  by_cases hh : R u = L v
  · simp [Arc, forward, label, hh]
  · rcases h with he | he
    · contradiction
    · simp [Arc, forward, label, hh, he]

theorem periodic_touch_obstruction (n : ℕ) (L R : ℕ → ℝ)
    (hL : ∀ i, L i < R i)
    (hLp : ∀ i, L (i+n) = L i) (hRp : ∀ i, R (i+n) = R i)
    (h1 : ∀ i, Touch L R i (i+1)) (h4 : ∀ i, Touch L R i (i+4)) :
    5 ∣ n := by
  apply interval_cycle_obstruction n L R (fun i => forward L R i (i+1))
    (fun i => forward L R i (i+4)) (fun i => label L R i (i+1))
    (fun i => label L R i (i+4)) hL
  · intro i
    simp only [forward, hRp, show i+n+1 = i+1+n by omega, hLp]
  · intro i
    exact touch_arc _ _ _ _ (h1 i)
  · intro i
    exact touch_arc _ _ _ _ (h4 i)

def CircularIntervals (p q : ℕ) (L R : ℕ → ℝ) : Prop :=
  (∀ i, L i < R i) ∧
  (∀ i, L (i+p) = L i) ∧ (∀ i, R (i+p) = R i) ∧
  (∀ i d, q ≤ d → d ≤ p-q → Touch L R i (i+d))

theorem witness_gap (r : ℕ) (L R : ℕ → ℝ) (h : CircularIntervals (5*r+3) (2*r+1) L R) :
    False := by
  rcases h with ⟨hL,hLp,hRp,hT⟩
  let p := 5*r+3
  let q := 2*r+1
  let L' := fun i => L (q*i)
  let R' := fun i => R (q*i)
  have hL' : ∀ i, L' i < R' i := fun i => hL _
  have ppL : ∀ i k, L (i+k*p) = L i := by
    intro i k
    induction k with
    | zero => simp
    | succ k ih =>
      rw [Nat.succ_mul, ← Nat.add_assoc, hLp, ih]
  have ppR : ∀ i k, R (i+k*p) = R i := by
    intro i k
    induction k with
    | zero => simp
    | succ k ih =>
      rw [Nat.succ_mul, ← Nat.add_assoc, hRp, ih]
  have h1' : ∀ i, Touch L' R' i (i+1) := by
    intro i
    have h := hT (q*i) q (by dsimp [q]; omega) (by dsimp [p,q]; omega)
    simpa [Touch, L', R', Nat.mul_add] using h
  have h4' : ∀ i, Touch L' R' i (i+4) := by
    intro i
    have h := hT (q*i) (p-q-1) (by dsimp [p,q]; omega) (by dsimp [p,q]; omega)
    have he : q * (i+4) = q*i + (p-q-1) + p := by
      rw [Nat.mul_add]
      dsimp [p,q]
      omega
    change R (q*i) = L (q*(i+4)) ∨ L (q*i) = R (q*(i+4))
    rw [he, hLp, hRp]
    exact h
  have hd := periodic_touch_obstruction p L' R' hL'
    (fun i => by dsimp [L']; rw [Nat.mul_add, ppL])
    (fun i => by dsimp [R']; rw [Nat.mul_add, ppR]) h1' h4'
  dsimp [p] at hd
  omega

theorem quotient_lift_distance (p q A B i d : ℕ)
    (hA : 0 < A) (hBP : q*A ≤ p*B) (hB : B ≤ d) (hd : d ≤ A-B)
    (hqp : q ≤ p) (hBA : B ≤ A) :
    q ≤ p*(i+d)/A - p*i/A ∧ p*(i+d)/A - p*i/A ≤ p-q := by
  have hlow : q*A ≤ p*d := hBP.trans (Nat.mul_le_mul_left p hB)
  have hhigh : p*d ≤ (p-q)*A := by
    have hh := Nat.mul_le_mul_left p hd
    rw [Nat.mul_sub] at hh
    rw [Nat.sub_mul]
    have hpb := Nat.mul_le_mul_left p hBA
    have hqa := Nat.mul_le_mul_right A hqp
    omega
  have h1 : p*i + q*A ≤ p*(i+d) := by
    rw [Nat.mul_add]
    omega
  have h2 : p*(i+d) ≤ p*i+(p-q)*A := by
    rw [Nat.mul_add]
    omega
  have hl := Nat.div_le_div_right (c := A) h1
  have hu := Nat.div_le_div_right (c := A) h2
  rw [Nat.add_mul_div_right _ _ hA] at hl hu
  omega

theorem circular_pullback (p q A B : ℕ) (L R : ℕ → ℝ)
    (hA : 0 < A) (hBA : B ≤ A) (hqp : q ≤ p) (hBP : q*A ≤ p*B)
    (h : CircularIntervals p q L R) :
    CircularIntervals A B (fun i => L (p*i/A)) (fun i => R (p*i/A)) := by
  rcases h with ⟨hL,hLp,hRp,hT⟩
  refine ⟨fun i => hL _, ?_, ?_, ?_⟩
  · intro i
    change L (p*(i+A)/A) = L (p*i/A)
    rw [Nat.mul_add, Nat.add_mul_div_right _ _ hA, hLp]
  · intro i
    change R (p*(i+A)/A) = R (p*i/A)
    rw [Nat.mul_add, Nat.add_mul_div_right _ _ hA, hRp]
  · intro i d hd1 hd2
    have hh := quotient_lift_distance p q A B i d hA hBP hd1 hd2 hqp hBA
    have hmono : p*i/A ≤ p*(i+d)/A := by
      apply Nat.div_le_div_right
      exact Nat.mul_le_mul_left _ (Nat.le_add_right _ _)
    have ht := hT (p*i/A) (p*(i+d)/A-p*i/A) hh.1 hh.2
    have he : p*i/A+(p*(i+d)/A-p*i/A) = p*(i+d)/A := by omega
    simpa only [Touch, he] using ht

theorem circular_intervals_above_cutoff (p q : ℕ) (L R : ℕ → ℝ)
    (hq : 0 < q) (hp : 5*q < 2*p) :
    ¬ CircularIntervals p q L R := by
  intro h
  have hh : q*(5*q+3) ≤ p*(2*q+1) := by
    have hgap : 1 ≤ 2*p-5*q := by omega
    have hmul := Nat.mul_le_mul_left q hgap
    rw [Nat.mul_sub] at hmul
    have hle : q + q*(5*q) ≤ q*(2*p) := by
      have h0 : q*(5*q) ≤ q*(2*p) := Nat.mul_le_mul_left q (by omega)
      omega
    nlinarith
  have he := circular_pullback p q (5*q+3) (2*q+1) L R (by omega) (by omega) (by omega) hh h
  exact witness_gap q _ _ he

noncomputable def baseL (i : ℕ) : ℝ :=
  if i%5 = 0 then 2 else if i%5 = 1 then 1 else if i%5 = 2 then 1
  else if i%5 = 3 then 3/2 else 0

noncomputable def baseR (i : ℕ) : ℝ :=
  if i%5 = 0 then 3 else if i%5 = 1 then 3/2 else if i%5 = 2 then 2
  else if i%5 = 3 then 2 else 1

theorem base_interval : CircularIntervals 5 2 baseL baseR := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · intro i
    unfold baseL baseR
    have hi : i % 5 = 0 ∨ i % 5 = 1 ∨ i % 5 = 2 ∨ i % 5 = 3 ∨ i % 5 = 4 := by omega
    rcases hi with h|h|h|h|h <;> norm_num [h]
  · intro i
    have h : (i+5)%5 = i%5 := by omega
    simp [baseL,h]
  · intro i
    have h : (i+5)%5 = i%5 := by omega
    simp [baseR,h]
  · intro i d hd1 hd2
    have hi : i % 5 = 0 ∨ i % 5 = 1 ∨ i % 5 = 2 ∨ i % 5 = 3 ∨ i % 5 = 4 := by omega
    have hd : d = 2 ∨ d = 3 := by omega
    have helper : (i+d)%5 = (i%5+d)%5 := by omega
    rcases hi with h|h|h|h|h <;> rcases hd with rfl|rfl <;>
      norm_num [Touch,baseL,baseR,helper,h]

theorem circular_intervals_exact (p q : ℕ) (hq : 0 < q) (hp : 2*q ≤ p) :
    (∃ L R, CircularIntervals p q L R) ↔ 2*p ≤ 5*q := by
  constructor
  · rintro ⟨L,R,h⟩
    by_contra hc
    exact circular_intervals_above_cutoff p q L R hq (by omega) h
  · intro h
    exact ⟨_, _, circular_pullback 5 2 p q baseL baseR (by omega) (by omega)
      (by omega) (by omega) base_interval⟩

theorem witness_ratio (r : ℕ) :
    ((5*r+3 : ℕ) : ℝ) / (2*r+1 : ℕ) = 5/2 + 1/(4*r+2 : ℕ) := by
  push_cast
  have h : (0 : ℝ) < 2*(r:ℝ)+1 := by positivity
  have h' : (0 : ℝ) < 4*(r:ℝ)+2 := by positivity
  field_simp
  ring

def res (p : ℕ) (hp : 0 < p) (i : ℕ) : Fin p := ⟨i%p, Nat.mod_lt _ hp⟩

def CircularAdj (p q : ℕ) (i j : Fin p) : Prop :=
  ∃ d : ℕ, q ≤ d ∧ d ≤ p-q ∧ j.val = (i.val+d)%p

def FiniteCircular (p q : ℕ) (L R : Fin p → ℝ) : Prop :=
  (∀ i, L i < R i) ∧
  ∀ i j, CircularAdj p q i j → R i = L j ∨ L i = R j

theorem finite_periodic (p q : ℕ) (hp : 0 < p) (L R : Fin p → ℝ)
    (h : FiniteCircular p q L R) :
    CircularIntervals p q (fun i => L (res p hp i)) (fun i => R (res p hp i)) := by
  have hres : ∀ i, res p hp (i+p) = res p hp i := by
    intro i
    apply Fin.ext
    simp [res]
  refine ⟨fun i => h.1 _, fun i => by simp only [hres], fun i => by simp only [hres], ?_⟩
  intro i d hd1 hd2
  apply h.2
  exact ⟨d,hd1,hd2,by simp [res]⟩

theorem periodic_mod (p : ℕ) (f : ℕ → ℝ)
    (h : ∀ i, f (i+p) = f i) (i : ℕ) : f i = f (i%p) := by
  have hh : ∀ j k, f (j+k*p) = f j := by
    intro j k
    induction k with
    | zero => simp
    | succ k ih => rw [Nat.succ_mul, ← Nat.add_assoc, h, ih]
  calc
    f i = f (i%p+(i/p)*p) := by
      congr 1
      rw [Nat.mul_comm (i/p) p, Nat.mod_add_div]
    _ = f (i%p) := hh _ _

theorem periodic_finite (p q : ℕ) (L R : ℕ → ℝ)
    (h : CircularIntervals p q L R) :
    FiniteCircular p q (fun i => L i.val) (fun i => R i.val) := by
  rcases h with ⟨hL,hLp,hRp,hT⟩
  refine ⟨fun i => hL _, ?_⟩
  intro i j hj
  rcases hj with ⟨d,hd1,hd2,he⟩
  have hh := hT i.val d hd1 hd2
  unfold Touch at hh
  rw [periodic_mod p L hLp (i.val+d), periodic_mod p R hRp (i.val+d), ← he] at hh
  exact hh

theorem finite_circular_exact (p q : ℕ) (hq : 0 < q) (hp : 2*q ≤ p) :
    (∃ L R, FiniteCircular p q L R) ↔ 2*p ≤ 5*q := by
  have hp' : 0 < p := by omega
  constructor
  · rintro ⟨L,R,h⟩
    exact (circular_intervals_exact p q hq hp).1 ⟨_,_,finite_periodic p q hp' L R h⟩
  · intro h
    obtain ⟨L,R,hh⟩ := (circular_intervals_exact p q hq hp).2 h
    exact ⟨_,_,periodic_finite p q L R hh⟩

theorem witnesses_arbitrarily_close (c : ℝ) (hc : 5/2 < c) :
    ∃ r : ℕ, 1 ≤ r ∧ ((5*r+3 : ℕ):ℝ)/(2*r+1 : ℕ) < c := by
  obtain ⟨n,hn⟩ := exists_nat_gt (1/(c-5/2))
  refine ⟨n+1,by omega,?_⟩
  rw [witness_ratio]
  push_cast
  have hh : 0 < c-5/2 := by linarith
  have hden : (0:ℝ) < 4*((n:ℝ)+1)+2 := by positivity
  have ht : 1/(4*((n:ℝ)+1)+2) < c-5/2 := by
    apply (div_lt_iff₀ hden).2
    have hmul := (div_lt_iff₀ hh).1 hn
    have hn0 : 0 ≤ (n:ℝ) := by positivity
    nlinarith
  linarith

def FiniteCirculant (n : ℕ) (L R : Fin n → ℝ) : Prop :=
  (∀ i, L i < R i) ∧
  ∀ i j, (j.val = (i.val+1)%n ∨ j.val = (i.val+4)%n) →
    R i = L j ∨ L i = R j

theorem circulant_finite_necessary (n : ℕ) (hn : 0 < n) (L R : Fin n → ℝ)
    (h : FiniteCirculant n L R) : 5 ∣ n := by
  let L' := fun i => L (res n hn i)
  let R' := fun i => R (res n hn i)
  have hres : ∀ i, res n hn (i+n) = res n hn i := by
    intro i
    apply Fin.ext
    simp [res]
  apply periodic_touch_obstruction n L' R' (fun i => h.1 _)
    (fun i => by simp [L',hres]) (fun i => by simp [R',hres])
  · intro i
    apply h.2
    left
    simp [res]
  · intro i
    apply h.2
    right
    simp [res]

noncomputable def lineL (i : ℕ) : ℝ :=
  if i%5 = 0 then 2 else if i%5 = 1 then 1 else if i%5 = 2 then 0
  else if i%5 = 3 then 1 else 3/2

noncomputable def lineR (i : ℕ) : ℝ :=
  if i%5 = 0 then 3 else if i%5 = 1 then 2 else if i%5 = 2 then 1
  else if i%5 = 3 then 3/2 else 2

theorem line_positive (i : ℕ) : lineL i < lineR i := by
  have hi : i%5=0 ∨ i%5=1 ∨ i%5=2 ∨ i%5=3 ∨ i%5=4 := by omega
  rcases hi with h|h|h|h|h <;> norm_num [lineL,lineR,h]

theorem line_touch (i d : ℕ) (hd : d=1 ∨ d=4) : Touch lineL lineR i (i+d) := by
  have hi : i%5=0 ∨ i%5=1 ∨ i%5=2 ∨ i%5=3 ∨ i%5=4 := by omega
  have he : (i+d)%5 = (i%5+d)%5 := by omega
  rcases hi with h|h|h|h|h <;> rcases hd with rfl|rfl <;>
    norm_num [Touch,lineL,lineR,he,h]

theorem circulant_finite_sufficient (n : ℕ) (hn : 5 ∣ n) :
    ∃ L R, FiniteCirculant n L R := by
  refine ⟨fun i => lineL i.val, fun i => lineR i.val, fun i => line_positive _, ?_⟩
  intro i j hj
  have hmod : ∀ k, (k%n)%5 = k%5 := fun k => Nat.mod_mod_of_dvd k hn
  rcases hj with he|he
  · have h := line_touch i.val 1 (Or.inl rfl)
    unfold Touch at h
    have hv : j.val%5 = (i.val+1)%5 := by rw [he,hmod]
    simpa [lineL,lineR,hv] using h
  · have h := line_touch i.val 4 (Or.inr rfl)
    unfold Touch at h
    have hv : j.val%5 = (i.val+4)%5 := by rw [he,hmod]
    simpa [lineL,lineR,hv] using h

theorem circulant_finite_exact (n : ℕ) (hn : 0 < n) :
    (∃ L R, FiniteCirculant n L R) ↔ 5 ∣ n := by
  constructor
  · rintro ⟨L,R,h⟩
    exact circulant_finite_necessary n hn L R h
  · exact circulant_finite_sufficient n

end CBUCycle

#print axioms CBUCycle.sign_not
#print axioms CBUCycle.five_sum
#print axioms CBUCycle.five_reverse
#print axioms CBUCycle.five_positive_window
#print axioms CBUCycle.phase_lt
#print axioms CBUCycle.phase_step
#print axioms CBUCycle.seq_phase_step
#print axioms CBUCycle.seq_phase_formula
#print axioms CBUCycle.period_five_dvd
#print axioms CBUCycle.conservation_step
#print axioms CBUCycle.conserve_all
#print axioms CBUCycle.cycle_obstruction
#print axioms CBUCycle.four_labels
#print axioms CBUCycle.five_labels
#print axioms CBUCycle.arc_reverse
#print axioms CBUCycle.arc_step
#print axioms CBUCycle.interval_cycle_obstruction
#print axioms CBUCycle.touch_arc
#print axioms CBUCycle.periodic_touch_obstruction
#print axioms CBUCycle.witness_gap
#print axioms CBUCycle.quotient_lift_distance
#print axioms CBUCycle.circular_pullback
#print axioms CBUCycle.circular_intervals_above_cutoff
#print axioms CBUCycle.base_interval
#print axioms CBUCycle.circular_intervals_exact
#print axioms CBUCycle.witness_ratio
#print axioms CBUCycle.finite_periodic
#print axioms CBUCycle.periodic_mod
#print axioms CBUCycle.periodic_finite
#print axioms CBUCycle.finite_circular_exact
#print axioms CBUCycle.witnesses_arbitrarily_close
#print axioms CBUCycle.circulant_finite_necessary
#print axioms CBUCycle.line_positive
#print axioms CBUCycle.line_touch
#print axioms CBUCycle.circulant_finite_sufficient
#print axioms CBUCycle.circulant_finite_exact
