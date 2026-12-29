import Mathlib.Tactic
import Mathlib.Algebra.Order.BigOperators.Group.Finset

open scoped BigOperators
namespace DirectedTruncation

/-- Eight directed arc families for one A={p,q}, B={v₁,v₂,v₃} stage. -/
structure Stage (R : Type*) where
  pv : Fin 3 → R
  vp : Fin 3 → R
  qv : Fin 3 → R
  vq : Fin 3 → R
  pq : R
  qp : R

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

def a (s : Stage R) (j : Fin 3) : R := s.pv j+s.vp j
def b (s : Stage R) (j : Fin 3) : R := s.qv j+s.vq j
def chord (s : Stage R) : R := s.pq+s.qp

def EqualRoutes (s : Stage R) : Prop :=
  (∀ j, s.pv j+s.vq j=s.pq) ∧
  (∀ j, s.qv j+s.vp j=s.qp) ∧
  (∀ j h, j ≠ h → s.vp j+s.pv h=s.vq j+s.qv h)

theorem ab_sum (s : Stage R) (hs : EqualRoutes s) (j : Fin 3) :
    a s j+b s j=chord s := by
  dsimp [a,b,chord]
  linarith [hs.1 j,hs.2.1 j]

theorem pair_balance (s : Stage R) (hs : EqualRoutes s) {j h : Fin 3} (hne : j ≠ h) :
    a s j+a s h=b s j+b s h := by
  dsimp [a,b]
  linarith [hs.2.2 j h hne,hs.2.2 h j (Ne.symm hne)]

theorem balance_all (s : Stage R) (hs : EqualRoutes s) (j : Fin 3) :
    a s j=b s j := by
  have h01 := pair_balance s hs (j:=0) (h:=1) (by decide)
  have h02 := pair_balance s hs (j:=0) (h:=2) (by decide)
  have h12 := pair_balance s hs (j:=1) (h:=2) (by decide)
  fin_cases j
  · change a s 0=b s 0; linarith
  · change a s 1=b s 1; linarith
  · change a s 2=b s 2; linarith

theorem doubling_stage (s : Stage R) (hs : EqualRoutes s) (j : Fin 3) :
    chord s=2*a s j := by linarith [ab_sum s hs j,balance_all s hs j]

theorem all_cross_equal (s : Stage R) (hs : EqualRoutes s) (j h : Fin 3) :
    a s j=a s h ∧ b s j=a s h := by
  have h1 := doubling_stage s hs j
  have h2 := doubling_stage s hs h
  have h3 := balance_all s hs j
  constructor <;> linarith

def Nonnegative (s : Stage R) : Prop :=
  (∀ j, 0 ≤ s.pv j) ∧ (∀ j, 0 ≤ s.vp j) ∧ (∀ j, 0 ≤ s.qv j) ∧
  (∀ j, 0 ≤ s.vq j) ∧ 0 ≤ s.pq ∧ 0 ≤ s.qp

theorem stage_zero (s : Stage R) (hs : EqualRoutes s) (hn : Nonnegative s)
    (hz : a s 0=0) :
    (∀ j, s.pv j=0 ∧ s.vp j=0 ∧ s.qv j=0 ∧ s.vq j=0) ∧ s.pq=0 ∧ s.qp=0 := by
  have hch := doubling_stage s hs 0
  refine ⟨?_,?_,?_⟩
  · intro j
    have ⟨ha,hb⟩ := all_cross_equal s hs j 0
    dsimp [a,b] at ha hb hz
    exact ⟨by linarith [hn.1 j,hn.2.1 j],
      by linarith [hn.1 j,hn.2.1 j],
      by linarith [hn.2.2.1 j,hn.2.2.2.1 j],
      by linarith [hn.2.2.1 j,hn.2.2.2.1 j]⟩
  · dsimp [chord] at hch
    linarith [hn.2.2.2.2.1,hn.2.2.2.2.2]
  · dsimp [chord] at hch
    linarith [hn.2.2.2.2.1,hn.2.2.2.2.2]

/-- Stages numbered 0,…,n−1; the previous chord is the next stage's cross edge 0. -/
theorem chain_cross (s : ℕ → Stage R) {n : ℕ}
    (he : ∀ i < n, EqualRoutes (s i))
    (hg : ∀ i, i+1<n → a (s (i+1)) 0=chord (s i)) :
    ∀ i < n, a (s i) 0=(2:R)^i*a (s 0) 0 := by
  intro i
  induction i with
  | zero => intro _; simp
  | succ i ih =>
    intro hi
    rw [hg i hi, doubling_stage (s i) (he i (by omega)) 0, ih (by omega), pow_succ]
    ring

theorem chain_chord (s : ℕ → Stage R) {n i : ℕ}
    (he : ∀ i < n, EqualRoutes (s i))
    (hg : ∀ i, i+1<n → a (s (i+1)) 0=chord (s i)) (hi : i < n) :
    chord (s i)=(2:R)^(i+1)*a (s 0) 0 := by
  rw [doubling_stage (s i) (he i hi) 0, chain_cross s he hg i hi,pow_succ]
  ring

theorem bounded_integral_forces_zero (s : ℕ → Stage ℤ) {n : ℕ} (hn : 0<n)
    (he : ∀ i < n, EqualRoutes (s i))
    (hg : ∀ i, i+1<n → a (s (i+1)) 0=chord (s i))
    (hpos : ∀ i<n, Nonnegative (s i))
    (hb1 : (s (n-1)).pq ≤ 2^(n-1)-1) (hb2 : (s (n-1)).qp ≤ 2^(n-1)-1) :
    ∀ i < n, (∀ j, (s i).pv j=0 ∧ (s i).vp j=0 ∧ (s i).qv j=0 ∧ (s i).vq j=0)
      ∧ (s i).pq=0 ∧ (s i).qp=0 := by
  have hlast := chain_chord s he hg (i:=n-1) (by omega)
  have hsub : n-1+1=n := by omega
  rw [hsub] at hlast
  have hp : (0:ℤ) ≤ a (s 0) 0 := by
    dsimp [a]; linarith [(hpos 0 hn).1 0,(hpos 0 hn).2.1 0]
  have hz : a (s 0) 0=0 := by
    by_contra h
    have hh : 1 ≤ a (s 0) 0 := by omega
    have hmul := mul_le_mul_of_nonneg_left hh (by positivity : (0:ℤ) ≤ 2^n)
    have hupper : chord (s (n-1)) ≤ 2*(2:ℤ)^(n-1)-2 := by
      dsimp [chord]; linarith
    have hpow : (2:ℤ)^n = 2*(2:ℤ)^(n-1) := by
      calc
        (2:ℤ)^n = 2^(n-1+1) := congrArg (fun k : ℕ => (2:ℤ)^k) hsub.symm
        _ = _ := by rw [pow_succ]; ring
    nlinarith
  intro i hi
  apply stage_zero (s i) (he i hi) (hpos i hi)
  rw [chain_cross s he hg i hi,hz,mul_zero]

/-- Literal path-incidence accounting with arbitrary path multiplicities.
    The finite path type includes its assigned commodity. -/
theorem load_slack_identity {E P : Type*} [Fintype E] [Fintype P]
    (inc : P → E → ℤ) (flow : P → ℤ) (len : E → ℤ) (dist : P → ℤ) :
    (∑ e, (∑ p, flow p*inc p e)*len e) - (∑ p, flow p*dist p) =
      ∑ p, flow p*((∑ e, inc p e*len e)-dist p) := by
  simp only [mul_sub, Finset.sum_sub_distrib]
  congr 1
  simp only [Finset.sum_mul,Finset.mul_sum]
  rw [Finset.sum_comm]
  congr 1
  ext p
  apply Finset.sum_congr rfl
  intro e _
  ring

theorem positive_integer_slack {P : Type*} [Fintype P] (Q : ℤ)
    (flow gap : P → ℤ) (hQ : 0 ≤ Q)
    (hf : ∀ p, Q ≤ flow p) (hg : ∀ p, 0 ≤ gap p)
    (hn : ∃ p, gap p ≠ 0) :
    Q ≤ ∑ p, flow p*gap p := by
  classical
  obtain ⟨p,hp⟩ := hn
  have h1 : 1 ≤ gap p := by have := hg p; omega
  have h2 : Q ≤ flow p*gap p := by
    have h := mul_le_mul_of_nonneg_left h1 (hQ.trans (hf p))
    linarith [hf p]
  exact h2.trans (Finset.single_le_sum (f:=fun p => flow p*gap p)
    (fun p _ => mul_nonneg (hQ.trans (hf p)) (hg p)) (Finset.mem_univ p))

theorem small_capacity_shrink {P : Type*} [Fintype P] (Q : ℤ)
    (flow gap : P → ℤ) (hQ : 0 ≤ Q) (hf : ∀ p, Q ≤ flow p)
    (hg : ∀ p, 0 ≤ gap p) (hn : ∃ p, gap p ≠ 0)
    (edgeLen : ℤ) (hL : edgeLen ≤ Q-1) :
    1 ≤ (∑ p, flow p*gap p)-edgeLen := by
  linarith [positive_integer_slack Q flow gap hQ hf hg hn]

theorem exact_witness_shrink {P : Type*} [Fintype P] (flow gap : P → ℤ)
    (hzero : ∀ p, gap p=0) (T : ℤ) (hT : 0<T) :
    (∑ p, flow p*gap p)-T < 0 := by simp [hzero,hT]

/-- The potential of a finite directed walk telescopes exactly. -/
theorem potential_telescope {V : Type*} (b : V → V → ℝ) (φ : V → ℝ)
    (x : ℕ → V) (m : ℕ) :
    (∑ l ∈ Finset.range m, (b (x l) (x (l+1))+φ (x (l+1))-φ (x l))) =
    (∑ l ∈ Finset.range m, b (x l) (x (l+1)))+φ (x m)-φ (x 0) := by
  induction m with
  | zero => simp
  | succ m ih => rw [Finset.sum_range_succ,Finset.sum_range_succ,ih]; ring

theorem potential_comparison {V : Type*} (b : V → V → ℝ) (φ : V → ℝ)
    (x y : ℕ → V) (m n : ℕ) (hstart : x 0=y 0) (hend : x m=y n) :
    (∑ l ∈ Finset.range m, (b (x l) (x (l+1))+φ (x (l+1))-φ (x l))) ≤
      (∑ l ∈ Finset.range n, (b (y l) (y (l+1))+φ (y (l+1))-φ (y l))) ↔
    (∑ l ∈ Finset.range m, b (x l) (x (l+1))) ≤
      (∑ l ∈ Finset.range n, b (y l) (y (l+1))) := by
  rw [potential_telescope, potential_telescope,hstart,hend]
  constructor <;> intro h <;> linarith

/-- The concrete stage length witness uses integral 0/1 directed cross lengths
    in stage zero, symmetric powers of two thereafter. -/
def witness (i : ℕ) : Stage ℤ :=
  if i=0 then ⟨fun _ => 1,fun _ => 0,fun _ => 1,fun _ => 0,1,1⟩
  else ⟨fun _ => 2^(i-1),fun _ => 2^(i-1),fun _ => 2^(i-1),fun _ => 2^(i-1),2^i,2^i⟩

theorem witness_routes (i : ℕ) : EqualRoutes (witness i) := by
  by_cases h : i=0
  · subst i; simp [witness,EqualRoutes]
  · have he : i-1+1=i := by omega
    have hpow : (2:ℤ)^i=2^(i-1)*2 := by
      calc
        (2:ℤ)^i=2^(i-1+1) := congrArg (fun k : ℕ => (2:ℤ)^k) he.symm
        _ = _ := pow_succ _ _
    simp [witness,h,EqualRoutes,hpow,two_mul,mul_comm]

theorem witness_nonnegative (i : ℕ) : Nonnegative (witness i) := by
  by_cases h : i=0
  · subst i; simp [witness,Nonnegative]
  · simp [witness,h,Nonnegative]

theorem witness_input (i : ℕ) :
    a (witness (i+1)) 0=chord (witness i) := by
  by_cases h : i=0
  · subst i; norm_num [witness,a,chord]
  · simp [witness,h,a,chord]

theorem witness_chord (i : ℕ) : (witness i).pq=2^i ∧ (witness i).qp=2^i := by
  by_cases h : i=0
  · subst i; norm_num [witness]
  · simp [witness,h]

theorem witness_bound {i n : ℕ} (hi : i<n) :
    let s := witness i
    (∀ j, s.pv j ≤ (2:ℤ)^(n-1) ∧ s.vp j ≤ 2^(n-1) ∧ s.qv j ≤ 2^(n-1) ∧ s.vq j ≤ 2^(n-1)) ∧
      s.pq ≤ 2^(n-1) ∧ s.qp ≤ 2^(n-1) := by
  intro s
  have hp : (2:ℤ)^i ≤ 2^(n-1) := pow_le_pow_right₀ (by norm_num) (by omega)
  have hp' : (2:ℤ)^(i-1) ≤ 2^(n-1) := pow_le_pow_right₀ (by norm_num) (by omega)
  have h1 : (1:ℤ) ≤ 2^(n-1) := by
    exact one_le_pow₀ (by norm_num)
  by_cases h : i=0
  · subst i; simp [s,witness,h1,show (0:ℤ) ≤ 2^(n-1) by positivity]
  · simp [s,witness,h,hp,hp']

/-- A stage's designated-route lengths and their commodity's declared shortest lengths. -/
structure StageDistances where
  pq : ℤ
  qp : ℤ
  vv : Fin 3 → Fin 3 → ℤ

def AllSelectedShortest (s : Stage ℤ) (d : StageDistances) : Prop :=
  s.pq=d.pq ∧ s.qp=d.qp ∧
  (∀ j, s.pv j+s.vq j=d.pq ∧ s.qv j+s.vp j=d.qp) ∧
  (∀ j h, j ≠ h → s.vp j+s.pv h=d.vv j h ∧ s.vq j+s.qv h=d.vv j h)

theorem shortest_forces_equal (s : Stage ℤ) (d : StageDistances)
    (hs : AllSelectedShortest s d) : EqualRoutes s := by
  refine ⟨fun j => (hs.2.2.1 j).1.trans hs.1.symm,
    fun j => (hs.2.2.1 j).2.trans hs.2.1.symm,?_⟩
  intro j h hne
  exact (hs.2.2.2 j h hne).1.trans (hs.2.2.2 j h hne).2.symm

theorem nonzero_short_path_failure (s : ℕ → Stage ℤ) (d : ℕ → StageDistances)
    {n : ℕ} (hn : 0<n)
    (hg : ∀ i, i+1<n → a (s (i+1)) 0=chord (s i))
    (hpos : ∀ i<n, Nonnegative (s i))
    (hb1 : (s (n-1)).pq ≤ 2^(n-1)-1) (hb2 : (s (n-1)).qp ≤ 2^(n-1)-1)
    (hne : ¬ ∀ i < n, (∀ j, (s i).pv j=0 ∧ (s i).vp j=0 ∧ (s i).qv j=0 ∧ (s i).vq j=0)
      ∧ (s i).pq=0 ∧ (s i).qp=0) :
    ∃ i<n, ¬ AllSelectedShortest (s i) (d i) := by
  by_contra h
  push Not at h
  apply hne
  exact bounded_integral_forces_zero s hn (fun i hi => shortest_forces_equal (s i) (d i) (h i hi))
    hg hpos hb1 hb2

#print axioms ab_sum
#print axioms pair_balance
#print axioms balance_all
#print axioms doubling_stage
#print axioms all_cross_equal
#print axioms stage_zero
#print axioms chain_cross
#print axioms chain_chord
#print axioms bounded_integral_forces_zero
#print axioms load_slack_identity
#print axioms positive_integer_slack
#print axioms small_capacity_shrink
#print axioms exact_witness_shrink
#print axioms potential_telescope
#print axioms potential_comparison
#print axioms witness_routes
#print axioms witness_nonnegative
#print axioms witness_input
#print axioms witness_chord
#print axioms witness_bound
#print axioms shortest_forces_equal
#print axioms nonzero_short_path_failure
end DirectedTruncation
