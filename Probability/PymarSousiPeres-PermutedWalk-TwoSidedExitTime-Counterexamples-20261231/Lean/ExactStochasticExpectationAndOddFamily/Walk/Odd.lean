import Walk.Permuted
namespace Walk
noncomputable section

def pNat (n x : ℕ) : ℕ :=
  if x=0 then 2*n-2 else if x=1 then 0 else if x=2*n-1 then 2*n
  else if x%2=0 then 2*n+1-x else 2*n-1-x

theorem pNat_bound {n x : ℕ} (hn : 3≤ n) (hx : x≤2*n) : pNat n x≤2*n := by
  unfold pNat
  split_ifs <;> omega

def oddPerm (n : ℕ) (hn : 3≤ n) (i : State n) : State n :=
  ⟨pNat n i.val,Nat.lt_succ_of_le (pNat_bound hn (by omega))⟩

theorem pNat_injective {n x y : ℕ} (hn : 3≤ n) (hx : x≤2*n) (hy : y≤2*n)
    (he : pNat n x=pNat n y) : x=y := by
  unfold pNat at he
  split_ifs at he <;> omega

theorem oddPerm_bijective (n : ℕ) (hn : 3≤ n) : Function.Bijective (oddPerm n hn) := by
  have hi : Function.Injective (oddPerm n hn) := by
    intro x y he
    apply Fin.ext
    exact pNat_injective hn (by omega) (by omega) (congrArg Fin.val he)
  exact ⟨hi,Finite.injective_iff_surjective.mp hi⟩

theorem pNat_even {n x : ℕ} (hn : 3≤ n) (hx : 0< x) (hpar : x%2=0) :
    pNat n x=2*n+1-x := by
  have h1 : x≠1 := by omega
  have he : x≠2*n-1 := by omega
  simp [pNat,hx.ne',h1,he,hpar]

theorem pNat_odd_inner {n x : ℕ} (_hn : 3≤ n) (hx : 1< x) (hx' : x<2*n-1) (hpar : x%2=1) :
    pNat n x=2*n-1-x := by
  have h0 : x≠0 := by omega
  have h1 : x≠1 := by omega
  have he : x≠2*n-1 := by omega
  simp [pNat,h0,h1,he,hpar]

def oddTime (n i : ℕ) : ℝ :=
  if i=0∨i=2*n then 0
  else if i%2=1 then
    let j : ℝ := if i≤ n then (n:ℝ)-i else (i:ℝ)-n-1
    (n:ℝ)*(n+1)-j*(j+1)+(n-1)
  else if i=2*n-2 then (n:ℝ)-1
  else
    let j : ℝ := if i≤ n-1 then (n:ℝ)-1-i else (i:ℝ)-n
    ((n:ℝ)-2)*(n-1)-j*(j+1)

theorem oddTime_zero (n : ℕ) : oddTime n 0=0 := by simp [oddTime]

theorem oddTime_end (n : ℕ) : oddTime n (2*n)=0 := by simp [oddTime]

theorem oddTime_entry {n : ℕ} (hn : 3≤ n) : oddTime n (2*n-2)=(n:ℝ)-1 := by
  have h0 : 2*n-2≠0 := by omega
  have he : 2*n-2≠2*n := by omega
  have hp : (2*n-2)%2=0 := by omega
  simp [oddTime,h0,he,hp]

theorem oddTime_odd_low {n i : ℕ} (_hn : 3≤ n) (hi : 0< i) (hpar : i%2=1) (hle : i≤ n) :
    oddTime n i=(n:ℝ)*(n+1)-((n:ℝ)-i)*(n-i+1)+(n-1) := by
  have he : i≠2*n := by omega
  simp [oddTime,hi.ne',he,hpar,hle]

theorem oddTime_odd_high {n i : ℕ} (hi : n< i) (_hi' : i<2*n) (hpar : i%2=1) :
    oddTime n i=(n:ℝ)*(n+1)-((i:ℝ)-n-1)*(i-n)+(n-1) := by
  have he : i≠2*n := by omega
  have h0 : i≠0 := by omega
  have hn : ¬i≤ n := by omega
  simp [oddTime,h0,he,hpar,hn]

theorem oddTime_even_low {n i : ℕ} (hn : 3≤ n) (hi : 0< i) (hpar : i%2=0) (hle : i≤ n-1) :
    oddTime n i=((n:ℝ)-2)*(n-1)-((n:ℝ)-1-i)*(n-i) := by
  have he : i≠2*n := by omega
  have he' : i≠2*n-2 := by omega
  rw [oddTime,if_neg (by omega),if_neg (by omega),if_neg he',if_pos hle]
  ring

theorem oddTime_even_high {n i : ℕ} (hi : n-1< i) (hi' : i<2*n-2) (hpar : i%2=0) :
    oddTime n i=((n:ℝ)-2)*(n-1)-((i:ℝ)-n)*(i-n+1) := by
  have he : i≠2*n := by omega
  have h0 : i≠0 := by omega
  have he' : i≠2*n-2 := by omega
  have hn : ¬i≤ n-1 := by omega
  simp [oddTime,h0,he,he',hpar,hn]

theorem oddTime_eq_odd {n i : ℕ} (hn : 3≤ n) (hnp : n%2=1) (hi : 0< i) (hi' : i<2*n) (hp : i%2=1) :
    oddTime n i=1+(oddTime n (pNat n (i-1))+oddTime n (pNat n (i+1)))/2 := by
  by_cases h1 : i=1
  · subst i
    rw [show 1-1=0 by decide,pNat_even hn (show 0<1+1 by decide) (by decide)]
    rw [show pNat n 0=2*n-2 by simp [pNat]]
    rw [oddTime_entry hn,oddTime_odd_low hn (by decide) (by decide) (by omega),
      oddTime_odd_high (by omega) (by omega) (by omega)]
    push_cast [Nat.cast_sub (show 2≤2*n+1 by omega),Nat.cast_sub (show 1≤2*n by omega)]
    ring
  have hleft := pNat_even hn (show 0< i-1 by omega) (show (i-1)%2=0 by omega)
  have hright := pNat_even hn (show 0< i+1 by omega) (show (i+1)%2=0 by omega)
  rw [hleft,hright]
  by_cases hmid : i=n
  · subst i
    rw [oddTime_odd_low hn hi hp (le_refl _),
      oddTime_odd_high (by omega) (by omega) (by omega),
      oddTime_odd_low hn (by omega) (by omega) (by omega)]
    push_cast [Nat.cast_sub (show 1≤ n by omega),Nat.cast_sub (show n-1≤2*n+1 by omega),Nat.cast_sub (show n+1≤2*n+1 by omega),Nat.cast_sub (show n≤2*n by omega)]
    ring
  by_cases hlo : i< n
  · rw [oddTime_odd_low hn hi hp hlo.le,
      oddTime_odd_high (by omega) (by omega) (by omega),
      oddTime_odd_high (by omega) (by omega) (by omega)]
    push_cast [Nat.cast_sub (show 1≤ i by omega),Nat.cast_sub (show i-1≤2*n+1 by omega),Nat.cast_sub (show i+1≤2*n+1 by omega),Nat.cast_sub (show i≤2*n by omega)]
    ring
  · rw [oddTime_odd_high (by omega) hi' hp,
      oddTime_odd_low hn (by omega) (by omega) (by omega),
      oddTime_odd_low hn (by omega) (by omega) (by omega)]
    push_cast [Nat.cast_sub (show 1≤ i by omega),Nat.cast_sub (show i-1≤2*n+1 by omega),Nat.cast_sub (show i+1≤2*n+1 by omega),Nat.cast_sub (show i≤2*n by omega)]
    ring

theorem oddTime_eq_even {n i : ℕ} (hn : 3≤ n) (hnp : n%2=1) (hi : 0< i) (hi' : i<2*n) (hp : i%2=0) :
    oddTime n i=1+(oddTime n (pNat n (i-1))+oddTime n (pNat n (i+1)))/2 := by
  by_cases he : i=2*n-2
  · subst i
    rw [pNat_odd_inner hn (by omega) (by omega) (by omega)]
    have hright : 2*n-2+1=2*n-1 := by omega
    rw [hright]
    have hlast : pNat n (2*n-1)=2*n := by
      have h0 : 2*n-1≠0 := by omega
      have h1 : 2*n-1≠1 := by omega
      simp [pNat,h0,h1]
    rw [hlast,oddTime_end,oddTime_entry hn,
      oddTime_even_low hn (by omega) (by omega) (by omega)]
    have hx : 2*n-1-(2*n-2-1)=2 := by omega
    rw [hx]
    ring
  by_cases h2 : i=2
  · subst i
    by_cases hn3 : n=3
    · subst n
      norm_num [oddTime,pNat]
    have hn5 : 5≤ n := by omega
    have hfirst : pNat n (2-1)=0 := by
      have h0 : 2-1≠0 := by decide
      simp [pNat,h0]
    rw [hfirst,oddTime_zero,pNat_odd_inner hn (by decide) (by omega) (by decide),
      oddTime_even_low hn (by decide) (by decide) (by omega),
      oddTime_even_high (by omega) (by omega) (by omega)]
    push_cast [Nat.cast_sub (show 1≤2*n by omega),Nat.cast_sub (show 2+1≤2*n-1 by omega)]
    ring
  have hl := pNat_odd_inner hn (show 1< i-1 by omega) (show i-1<2*n-1 by omega) (show (i-1)%2=1 by omega)
  have hr := pNat_odd_inner hn (show 1< i+1 by omega) (show i+1<2*n-1 by omega) (show (i+1)%2=1 by omega)
  rw [hl,hr]
  by_cases hm : i=n-1
  · subst i
    rw [oddTime_even_low hn hi hp (le_refl _),
      oddTime_even_high (by omega) (by omega) (by omega),
      oddTime_even_low hn (by omega) (by omega) (by omega)]
    push_cast [Nat.cast_sub (show 1≤ n by omega),Nat.cast_sub (show 1≤ n-1 by omega),Nat.cast_sub (show 1≤2*n by omega),
      Nat.cast_sub (show n-1-1≤2*n-1 by omega),Nat.cast_sub (show n-1+1≤2*n-1 by omega)]
    ring
  by_cases hlo : i< n-1
  · rw [oddTime_even_low hn hi hp hlo.le,
      oddTime_even_high (by omega) (by omega) (by omega),
      oddTime_even_high (by omega) (by omega) (by omega)]
    push_cast [Nat.cast_sub (show 1≤ i by omega),Nat.cast_sub (show 1≤2*n by omega),
      Nat.cast_sub (show i-1≤2*n-1 by omega),Nat.cast_sub (show i+1≤2*n-1 by omega)]
    ring
  · rw [oddTime_even_high (by omega) (by omega) hp,
      oddTime_even_low hn (by omega) (by omega) (by omega),
      oddTime_even_low hn (by omega) (by omega) (by omega)]
    push_cast [Nat.cast_sub (show 1≤ i by omega),Nat.cast_sub (show 1≤2*n by omega),
      Nat.cast_sub (show i-1≤2*n-1 by omega),Nat.cast_sub (show i+1≤2*n-1 by omega)]
    ring

theorem oddTime_dirichlet (n : ℕ) (hn : 3≤ n) (hnp : n%2=1) :
    Dirichlet (permuted n (oddPerm n hn)) (fun i=>oddTime n i.val) := by
  apply permuted_dirichlet
  · intro i hi
    rcases hi with h|h
    · rw [h,oddTime_zero]
    · rw [h,oddTime_end]
  · intro i hi hi'
    simp only [oddPerm,leftIndex,rightIndex,Fin.val_mk]
    rw [Nat.min_eq_left (by omega)]
    by_cases hp : i.val%2=0
    · exact oddTime_eq_even hn hnp hi hi' hp
    · exact oddTime_eq_odd hn hnp hi hi' (by omega)

theorem oddTime_nonnegative (n : ℕ) (hn : 3≤ n) (hnp : n%2=1) (i : State n) :
    0≤oddTime n i.val := by
  have hnR : (3:ℝ)≤ n := by exact_mod_cast hn
  have hi : i.val≤2*n := by omega
  have hiR : (i.val:ℝ)≤2*(n:ℝ) := by exact_mod_cast hi
  unfold oddTime
  split_ifs with he ho hm he' helo
  · norm_num
  · have h : (i.val:ℝ)≤ n := by exact_mod_cast hm
    have h0 : 0≤(i.val:ℝ) := by positivity
    have hh : ((n:ℝ)-i.val)*((n:ℝ)-i.val+1)≤(n:ℝ)*(n+1) := by
      exact mul_le_mul (by linarith) (by linarith) (by linarith) (by linarith)
    linarith
  · have h : (n:ℝ)≤ i.val := by exact_mod_cast (show n≤ i.val by omega)
    have hh : ((i.val:ℝ)-n-1)*((i.val:ℝ)-n-1+1)≤(n:ℝ)*(n+1) := by
      exact mul_le_mul (by linarith) (by linarith) (by linarith) (by linarith)
    linarith
  · linarith
  · have hc : (i.val:ℝ)+1≤n := by exact_mod_cast (show i.val+1≤ n by omega)
    have h : (i.val:ℝ)≤(n:ℝ)-1 := by linarith
    have h2 : (2:ℝ)≤ i.val := by exact_mod_cast (show 2≤ i.val by omega)
    have hh : ((n:ℝ)-1-i.val)*((n:ℝ)-1-i.val+1)≤((n:ℝ)-2)*(n-1) :=
      mul_le_mul (by linarith) (by linarith) (by linarith) (by linarith)
    linarith
  · have hlo : (n:ℝ)≤ i.val := by exact_mod_cast (show n≤ i.val by omega)
    have hhi : (i.val:ℝ)+2≤2*(n:ℝ) := by exact_mod_cast (show i.val+2≤2*n by omega)
    have hh : ((i.val:ℝ)-n)*((i.val:ℝ)-n+1)≤((n:ℝ)-2)*(n-1) :=
      mul_le_mul (by linarith) (by linarith) (by linarith) (by linarith)
    linarith

theorem odd_family_expectation (n : ℕ) (hn : 3≤ n) (hnp : n%2=1) :
    expectation (permuted n (oddPerm n hn)) (middle n)=(n:ℝ)^2+2*n-1 := by
  rw [(finite_expectation_certificate _ (oddTime_dirichlet n hn hnp) (oddTime_nonnegative n hn hnp) _).2]
  unfold middle
  rw [oddTime_odd_low hn (by omega) hnp (le_refl _)]
  ring

theorem odd_family_counterexample (n : ℕ) (hn : 3≤ n) (hnp : n%2=1) :
    ∃ p : State n→State n,Function.Bijective p ∧
      expectation (permuted n p) (middle n)=(n:ℝ)^2+2*n-1 ∧
      expectation (permuted n id) (middle n)<expectation (permuted n p) (middle n) := by
  refine ⟨oddPerm n hn,oddPerm_bijective n hn,odd_family_expectation n hn hnp,?_⟩
  rw [identity_expectation,odd_family_expectation n hn hnp]
  have h : (3:ℝ)≤ n := by exact_mod_cast hn
  linarith

end
end Walk

#print axioms Walk.pNat
#print axioms Walk.pNat_bound
#print axioms Walk.oddPerm
#print axioms Walk.pNat_injective
#print axioms Walk.oddPerm_bijective
#print axioms Walk.pNat_even
#print axioms Walk.pNat_odd_inner
#print axioms Walk.oddTime
#print axioms Walk.oddTime_zero
#print axioms Walk.oddTime_end
#print axioms Walk.oddTime_entry
#print axioms Walk.oddTime_odd_low
#print axioms Walk.oddTime_odd_high
#print axioms Walk.oddTime_even_low
#print axioms Walk.oddTime_even_high
#print axioms Walk.oddTime_eq_odd
#print axioms Walk.oddTime_eq_even
#print axioms Walk.oddTime_dirichlet
#print axioms Walk.oddTime_nonnegative
#print axioms Walk.odd_family_expectation
#print axioms Walk.odd_family_counterexample
