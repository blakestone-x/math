import Mathlib.Data.Nat.Basic
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Tactic

namespace BC
open scoped BigOperators

/-- Population count of the ordinary finite binary expansion. -/
def pop (n : ℕ) : ℕ :=
  if h : n=0 then 0 else n%2 + pop (n/2)
termination_by n
decreasing_by exact Nat.div_lt_self (by omega) (by decide)

theorem pop_zero : pop 0=0 := by rw [pop]; simp

theorem pop_even (n : ℕ) : pop (2*n)=pop n := by
  by_cases hn : n=0
  · subst n; simp [pop_zero]
  · rw [pop,dif_neg (by omega : 2*n≠0)]
    rw [show 2*n%2=0 by omega,show 2*n/2=n by omega,zero_add]

theorem pop_odd (n : ℕ) : pop (2*n+1)=pop n+1 := by
  rw [pop,dif_neg (by omega : 2*n+1≠0)]
  rw [show (2*n+1)%2=1 by omega,show (2*n+1)/2=n by omega,add_comm]

/-- Binary edge-isoperimetric numerical profile. -/
def E (r : ℕ) : ℕ := ∑ j ∈ Finset.range r, pop j

theorem E_zero : E 0=0 := by simp [E]
theorem E_succ (r : ℕ) : E (r+1)=E r+pop r := by
  simp only [E,Finset.sum_range_succ]

theorem E_even (r : ℕ) : E (2*r)=2*E r+r := by
  induction r with
  | zero => simp [E_zero]
  | succ r ih =>
    rw [show 2*(r+1)=2*r+1+1 by omega,E_succ,E_succ,pop_odd,pop_even,ih,E_succ]
    omega

theorem E_odd (r : ℕ) : E (2*r+1)=E r+E (r+1)+r := by
  rw [E_succ,E_even,pop_even,E_succ]
  omega

/-- Strong superadditivity, precisely the cross-matching numerical inequality.
The proof is independent of the classical cube isoperimetric theorem. -/
theorem E_min_add (a b : ℕ) : E a+E b+min a b≤E (a+b) := by
  have hmain : ∀ s, ∀ a b, a+b=s → E a+E b+min a b≤E (a+b) := by
    intro s
    induction s using Nat.strong_induction_on with
    | h s ih =>
      intro a b hs
      by_cases ha0 : a=0
      · subst a; simp [E_zero]
      by_cases hb0 : b=0
      · subst b; simp [E_zero]
      by_cases ha : a%2=0
      · obtain ⟨x,rfl⟩ : ∃ x, a=2*x := ⟨a/2,by omega⟩
        by_cases hb : b%2=0
        · obtain ⟨y,rfl⟩ : ∃ y, b=2*y := ⟨b/2,by omega⟩
          have hh := ih (x+y) (by omega) x y rfl
          rw [show 2*x+2*y=2*(x+y) by omega,E_even,E_even,E_even]
          simp only [Nat.min_def] at hh ⊢
          split_ifs at hh ⊢ <;> omega
        · obtain ⟨y,rfl⟩ : ∃ y, b=2*y+1 := ⟨b/2,by omega⟩
          have h1 := ih (x+y) (by omega) x y rfl
          have h2 := ih (x+(y+1)) (by omega) x (y+1) rfl
          rw [show x+(y+1)=x+y+1 by omega] at h2
          rw [show 2*x+(2*y+1)=2*(x+y)+1 by omega,E_even,E_odd,E_odd]
          simp only [Nat.min_def] at h1 h2 ⊢
          split_ifs at h1 h2 ⊢ <;> omega
      · obtain ⟨x,rfl⟩ : ∃ x, a=2*x+1 := ⟨a/2,by omega⟩
        by_cases hb : b%2=0
        · obtain ⟨y,rfl⟩ : ∃ y, b=2*y := ⟨b/2,by omega⟩
          have h1 := ih (x+y) (by omega) x y rfl
          have h2 := ih ((x+1)+y) (by omega) (x+1) y rfl
          rw [show x+1+y=x+y+1 by omega] at h2
          rw [show 2*x+1+2*y=2*(x+y)+1 by omega,E_odd,E_even,E_odd]
          simp only [Nat.min_def] at h1 h2 ⊢
          split_ifs at h1 h2 ⊢ <;> omega
        · obtain ⟨y,rfl⟩ : ∃ y, b=2*y+1 := ⟨b/2,by omega⟩
          have h1 := ih (x+(y+1)) (by omega) x (y+1) rfl
          rw [show x+(y+1)=x+y+1 by omega] at h1
          have h2 := ih ((x+1)+y) (by omega) (x+1) y rfl
          rw [show x+1+y=x+y+1 by omega] at h2
          rw [show 2*x+1+(2*y+1)=2*(x+y+1) by omega,E_odd,E_odd,E_even]
          simp only [Nat.min_def] at h1 h2 ⊢
          split_ifs at h1 h2 ⊢ <;> omega
  exact hmain (a+b) a b rfl

/-- Adding the next high bit adds exactly one to the population count. -/
theorem pop_pow_add (n j : ℕ) (hj : j<2^n) :
    pop (2^n+j)=1+pop j := by
  induction n generalizing j with
  | zero =>
    have hj' : j=0 := by simpa using hj
    subst j
    simp [pop_zero,show pop 1=1 by simpa [pop_zero] using pop_odd 0]
  | succ n ih =>
    have hpow : 2^(n+1)=2*2^n := by rw [pow_succ]; ring
    by_cases h : j%2=0
    · obtain ⟨k,rfl⟩ : ∃ k, j=2*k := ⟨j/2,by omega⟩
      have hk : k<2^n := by rw [hpow] at hj; omega
      rw [hpow,show 2*2^n+2*k=2*(2^n+k) by ring,pop_even,pop_even,ih k hk]
    · obtain ⟨k,rfl⟩ : ∃ k, j=2*k+1 := ⟨j/2,by omega⟩
      have hk : k<2^n := by rw [hpow] at hj; omega
      rw [hpow,show 2*2^n+(2*k+1)=2*(2^n+k)+1 by ring,pop_odd,pop_odd,ih k hk]
      omega

theorem E_pow_add (n a : ℕ) (ha : a≤2^n) :
    E (2^n+a)=E (2^n)+E a+a := by
  induction a with
  | zero => simp [E_zero]
  | succ a ih =>
    rw [Nat.add_succ,E_succ,ih (by omega),pop_pow_add n a (by omega),E_succ]
    omega

theorem E_pow_succ (n : ℕ) : E (2^(n+1))=2*E (2^n)+2^n := by
  rw [show 2^(n+1)=2^n+2^n by rw [pow_succ]; ring,E_pow_add n (2^n) le_rfl]
  omega

theorem E_pow_double (n : ℕ) : 2*E (2^n)=n*2^n := by
  induction n with
  | zero => simp [E,pop_zero]
  | succ n ih =>
    rw [E_pow_succ,pow_succ]
    calc
      2*(2*E (2^n)+2^n) = 2*(2*E (2^n))+2*2^n := by ring
      _ = _ := by rw [ih]; ring

/-- Bitwise complement on exactly n binary digits. -/
theorem pop_complement (n j : ℕ) (hj : j<2^n) :
    pop (2^n-1-j)+pop j=n := by
  induction n generalizing j with
  | zero =>
    have he : j=0 := by simpa using hj
    subst j; simp [pop_zero]
  | succ n ih =>
    have hpow : 2^(n+1)=2*2^n := by rw [pow_succ]; ring
    by_cases h : j%2=0
    · obtain ⟨k,rfl⟩ : ∃ k, j=2*k := ⟨j/2,by omega⟩
      have hk : k<2^n := by rw [hpow] at hj; omega
      rw [hpow,show 2*2^n-1-2*k=2*(2^n-1-k)+1 by omega,pop_odd,pop_even]
      have := ih k hk
      omega
    · obtain ⟨k,rfl⟩ : ∃ k, j=2*k+1 := ⟨j/2,by omega⟩
      have hk : k<2^n := by rw [hpow] at hj; omega
      rw [hpow,show 2*2^n-1-(2*k+1)=2*(2^n-1-k) by omega,pop_even,pop_odd]
      have := ih k hk
      omega

theorem E_complement (n r : ℕ) (hr : r≤2^n) :
    E (2^n-r)+n*r=E (2^n)+E r := by
  induction r with
  | zero => simp [E_zero]
  | succ r ih =>
    have h := ih (by omega)
    have hp := pop_complement n r (by omega)
    have hs : 2^n-r=2^n-(r+1)+1 := by omega
    rw [hs,E_succ] at h
    have hc : 2^n-(r+1)=2^n-1-r := by omega
    rw [hc] at h
    rw [E_succ,Nat.mul_succ,hc]
    omega

#print axioms BC.pop_zero
#print axioms BC.pop_even
#print axioms BC.pop_odd
#print axioms BC.E_zero
#print axioms BC.E_succ
#print axioms BC.E_even
#print axioms BC.E_odd
#print axioms BC.E_min_add
#print axioms BC.pop_pow_add
#print axioms BC.E_pow_add
#print axioms BC.E_pow_succ
#print axioms BC.E_pow_double
#print axioms BC.pop_complement
#print axioms BC.E_complement

end BC
