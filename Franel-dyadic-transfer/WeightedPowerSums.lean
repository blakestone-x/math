import WeightedAveraging
import UniformSmallRows

/-!
An explicit uniformly weighted discrete antiderivative for all integer powers.
This supplies the polynomial power-sum bound in the odd-denominator log kernel.
-/
namespace WiesnerPowerSums
open WiesnerAveraging

set_option linter.unusedSimpArgs false
set_option maxHeartbeats 1000000

/-- Integer falling factorial (t)_k. -/
def falling : Nat → P
  | 0 => [1]
  | k+1 => add (0::falling k) (scale (-(k:Int)) (falling k))

theorem falling_eval (k : Nat) (x : Int) :
    eval (falling (k+1)) x=(x-(k:Int))*eval (falling k) x := by
  simp only [falling,eval_add,eval_scale,eval]
  grind only

theorem falling_zero (k : Nat) : eval (falling (k+1)) 0=0 := by
  induction k with
  | zero => simp [falling,add,eval,scale]
  | succ k ih => rw [falling_eval,ih,Int.mul_zero]

/-- Exact discrete antiderivative identity, with small denominator k+1. -/
theorem falling_difference (k : Nat) (x : Int) :
    eval (falling (k+1)) (x+1)-eval (falling (k+1)) x =
      ((k:Int)+1)*eval (falling k) x := by
  induction k with
  | zero =>
    rw [falling_eval,falling_eval]
    simp [falling,eval]
    omega
  | succ k ih =>
    rw [falling_eval (k+1) (x+1),falling_eval (k+1) x,Int.natCast_add,Int.natCast_one]
    have e := falling_eval k x
    grind only

private theorem add_length (p q : P) : (add p q).length=max p.length q.length := by
  induction p generalizing q with
  | nil => simp [add]
  | cons a p ih =>
    cases q with
    | nil => simp [add]
    | cons b q =>
      simp only [add,List.length_cons,ih]
      omega

theorem falling_length (k : Nat) : (falling k).length=k+1 := by
  induction k with
  | zero => rfl
  | succ k ih =>
    simp only [falling,add_length,List.length_cons,scale,List.length_map,ih]
    omega

private theorem coeff_oob (p : P) (i : Nat) (h : p.length≤i) : coeff p i=0 := by
  simp only [coeff,List.getD_eq_getElem?_getD,List.getElem?_eq_none h,Option.getD_none]

/-- Sum over 0,...,n-1. -/
def sum (n : Nat) (f : Nat→Int) : Int :=
  Nat.rec (motive := fun _ => Int) 0 (fun i acc => acc+f i) n

def powerSum (d n : Nat) : Int := sum n (fun i => (i:Int)^d)
def fallingSum (k n : Nat) : Int := sum n (fun i => eval (falling k) (i:Int))

theorem falling_sum (k n : Nat) :
    ((k:Int)+1)*fallingSum k n=eval (falling (k+1)) (n:Int) := by
  induction n with
  | zero =>
    change ((k:Int)+1)*0=eval (falling (k+1)) 0
    rw [falling_zero,Int.mul_zero]
  | succ n ih =>
    change ((k:Int)+1)*(fallingSum k n+eval (falling k) (n:Int))=
      eval (falling (k+1)) ((n:Int)+1)
    have hh := falling_difference k (n:Int)
    grind only

abbrev Terms := List (Nat×Int)

def nextTerms : Terms → Terms
  | [] => []
  | (k,c)::p => (k+1,c)::(k,c*(k:Int))::nextTerms p

def terms : Nat → Terms
  | 0 => [(0,1)]
  | d+1 => nextTerms (terms d)

def linear : Terms → (Nat→Int) → Int
  | [],_ => 0
  | (k,c)::p,f => c*f k+linear p f

private theorem linear_add (p : Terms) (f g : Nat→Int) :
    linear p (fun k=>f k+g k)=linear p f+linear p g := by
  induction p with
  | nil => rfl
  | cons a p ih =>
    rcases a with ⟨k,c⟩
    simp only [linear,ih]
    grind only

private theorem linear_zero (p : Terms) : linear p (fun _=>0)=0 := by
  induction p with
  | nil => rfl
  | cons a p ih =>
    rcases a with ⟨k,c⟩
    simp [linear,ih]

private theorem next_eval (p : Terms) (x : Int) :
    linear (nextTerms p) (fun k=>eval (falling k) x)=
      x*linear p (fun k=>eval (falling k) x) := by
  induction p with
  | nil => simp [nextTerms,linear]
  | cons a p ih =>
    rcases a with ⟨k,c⟩
    simp only [nextTerms,linear,falling_eval,ih]
    grind only

/-- A constructive Stirling decomposition; terms with the same
falling-factorial order need not be merged. -/
theorem power_eval (d : Nat) (x : Int) :
    x^d=linear (terms d) (fun k=>eval (falling k) x) := by
  induction d with
  | zero => simp [terms,linear,falling,eval]
  | succ d ih =>
    rw [terms,next_eval,← ih,Int.pow_succ,Int.mul_comm]

private theorem next_bound (p : Terms) (d : Nat)
    (h : ∀ t∈p, t.1≤d) : ∀ t∈nextTerms p, t.1≤d+1 := by
  induction p with
  | nil => simp [nextTerms]
  | cons a p ih =>
    rcases a with ⟨k,c⟩
    intro t ht
    have hk := h (k,c) (by simp)
    simp only [nextTerms,List.mem_cons] at ht
    rcases ht with rfl | rfl | ht
    · change k+1≤d+1; omega
    · change k≤d+1; omega
    · exact ih (fun t ht => h t (by simp [ht])) t ht

theorem terms_bound (d : Nat) : ∀ t∈terms d, t.1≤d := by
  induction d with
  | zero =>
    intro t ht
    simp only [terms,List.mem_cons,List.not_mem_nil,or_false] at ht
    subst t
    decide
  | succ d ih => exact next_bound _ _ ih

theorem power_sum_decomp (d n : Nat) :
    powerSum d n=linear (terms d) (fun k=>fallingSum k n) := by
  induction n with
  | zero => exact (linear_zero _).symm
  | succ n ih =>
    change powerSum d n+(n:Int)^d =
      linear (terms d) (fun k=>fallingSum k n+eval (falling k) (n:Int))
    rw [linear_add,← ih,← power_eval]

/-- A usable explicit filtration gain, tending to infinity with d. -/
def gain (d : Nat) : Nat := (d+1)/4-1

private theorem twice_le_two_pow (k : Nat) : 2*k≤2^k := by
  induction k with
  | zero => decide
  | succ k ih =>
    by_cases h : k=0
    · subst k; decide
    · rw [Nat.pow_succ]
      omega

private theorem four_le_pow_plus_four (k : Nat) : 4*k≤2^k+4 := by
  induction k with
  | zero => decide
  | succ k ih =>
    by_cases hk : 2≤k
    · have he : 4≤2^k := Nat.pow_le_pow_right (by decide : 0<2) hk
      rw [Nat.pow_succ]
      omega
    · have h : k=0 ∨ k=1 := by omega
      rcases h with rfl | rfl <;> decide

/-- If 2^ell divides a denominator no larger than d+1, the shifted
antidifference still gains gain(d) full weighted filtration steps. -/
theorem growth_budget (d ell : Nat) (he : 2^ell≤d+1) :
    ell+weight (d+1)+gain d≤d+1 := by
  have h2 := twice_le_two_pow ell
  have h4 := four_le_pow_plus_four ell
  unfold weight gain
  by_cases hk : 4≤d+1
  · omega
  · omega

private theorem pow_dvd_pow (j k : Nat) (h : j≤k) : (2:Int)^j∣(2:Int)^k := by
  refine ⟨(2:Int)^(k-j),?_⟩
  rw [← Int.pow_add,show j+(k-j)=k by omega]

private theorem filtered_scale (h : Nat) (a : Int) (p : P) (hp : Filtered h p) :
    Filtered h (scale a p) := by
  intro i
  rw [coeff_scale]
  exact Int.dvd_trans (hp i) (Int.dvd_mul_left _ _)

private theorem filtered_zero (h : Nat) : Filtered h [] := by intro i; exact Int.dvd_zero _

/-- A single falling factorial antiderivative with an odd denominator cleared. -/
theorem single_weighted (d k : Nat) (hk : k≤d) :
    ∃ o : Nat, o%2=1 ∧ ∃ p : P, Filtered (gain d) p ∧
      ∀ n : Nat, eval p (n:Int)=
        (o:Int)*(2:Int)^(d+1)*fallingSum k n := by
  obtain ⟨ell,o,ho,he⟩ := WiesnerSmallRows.odd_part (k+1) (by omega)
  have hp : 2^ell≤d+1 := by
    have hpos : 1≤o := by omega
    have hm := Nat.mul_le_mul_left (2^ell) hpos
    simp only [Nat.mul_one,←he] at hm
    omega
  have hb := growth_budget d ell hp
  have hL : ell≤d+1 := by omega
  let fac : Int := (2:Int)^(d+1-ell)
  let p : P := scale fac (falling (k+1))
  refine ⟨o,ho,p,?_,?_⟩
  · intro i
    change (2:Int)^(weight i+gain d) ∣ coeff (scale fac (falling (k+1))) i
    rw [coeff_scale]
    by_cases hi : i≤k+1
    · have hW : weight i≤weight (d+1) := by unfold weight; omega
      exact Int.dvd_trans (pow_dvd_pow _ _ (by omega))
        (Int.dvd_mul_right fac (coeff (falling (k+1)) i))
    · rw [coeff_oob _ _ (by rw [falling_length]; omega),Int.mul_zero]
      exact Int.dvd_zero _
  · intro n
    change eval (scale fac (falling (k+1))) (n:Int)=_
    rw [eval_scale,← falling_sum]
    have hEq := congrArg (fun a : Nat => (a:Int)) he
    simp only [Int.natCast_add,Int.natCast_one,Int.natCast_mul,Int.natCast_pow] at hEq
    change (k:Int)+1=(2:Int)^ell*(o:Int) at hEq
    have hPow : (2:Int)^(d+1-ell)*(2:Int)^ell=(2:Int)^(d+1) := by
      rw [← Int.pow_add,show (d+1-ell)+ell=d+1 by omega]
    unfold fac
    rw [hEq]
    grind only

private theorem combine_weighted (d : Nat) (p : Terms) (hp : ∀ t∈p,t.1≤d) :
    ∃ o : Nat, o%2=1 ∧ ∃ q : P, Filtered (gain d) q ∧
      ∀ n : Nat, eval q (n:Int)= (o:Int)*(2:Int)^(d+1)*
        linear p (fun k=>fallingSum k n) := by
  induction p with
  | nil => exact ⟨1,by decide,[],filtered_zero _,fun n=>by simp [eval,linear]⟩
  | cons a p ih =>
    rcases a with ⟨k,c⟩
    have hk := hp (k,c) (by simp)
    obtain ⟨o,ho,q,hq,he⟩ := single_weighted d k hk
    obtain ⟨u,hu,r,hr,hf⟩ := ih (fun t ht => hp t (by simp [ht]))
    refine ⟨o*u,?_,add (scale ((u:Int)*c) q) (scale (o:Int) r),?_,?_⟩
    · rw [Nat.mul_mod,ho,hu]
    · exact filtered_add _ _ _ (filtered_scale _ _ _ hq) (filtered_scale _ _ _ hr)
    · intro n
      simp only [eval_add,eval_scale,he n,hf n,linear,Int.natCast_mul]
      grind only

/-- The weighted antiderivative of the dyadic monomial 2^d t^d.
More precisely, the integer polynomial representing
2^(d+1) times the power sum after clearing an odd denominator belongs
to filtration gain(d). It is valid at every natural endpoint. -/
theorem weighted_dyadic_power_sum (d : Nat) :
    ∃ o : Nat, o%2=1 ∧ ∃ p : P, Filtered (gain d) p ∧
      ∀ n : Nat, eval p (n:Int)=(o:Int)*(2:Int)^(d+1)*powerSum d n := by
  obtain ⟨o,ho,p,hp,he⟩ := combine_weighted d (terms d) (terms_bound d)
  exact ⟨o,ho,p,hp,fun n => (he n).trans (by rw [← power_sum_decomp])⟩

/-- Integer translates preserve the same weighted estimate, including the
centering shift used by a dyadic parent row. -/
theorem weighted_centered_power_sum (d c : Nat) :
    ∃ o : Nat, o%2=1 ∧ ∃ p : P, Filtered (gain d) p ∧
      ∀ n : Nat, eval p (n:Int)=(o:Int)*(2:Int)^(d+1)*powerSum d (n+c) := by
  obtain ⟨o,ho,p,hp,he⟩ := weighted_dyadic_power_sum d
  refine ⟨o,ho,translate (c:Int) p,filtered_translate _ _ _ hp,?_⟩
  intro n
  rw [eval_translate,← Int.natCast_add,he]

#print axioms falling_sum
#print axioms growth_budget
#print axioms weighted_dyadic_power_sum
#print axioms weighted_centered_power_sum

end WiesnerPowerSums
