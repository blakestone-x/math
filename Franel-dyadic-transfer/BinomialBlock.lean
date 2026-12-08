import UniformSmallRows

/-!
Exact binomial block splitting over the rationals.
The exported theorems apply to rows of arbitrary even length.
-/
namespace WiesnerBlock

set_option maxHeartbeats 1000000

/-- The natural binomial coefficients by Pascal recursion. -/
def choose : Nat → Nat → Nat
  | 0,0 => 1
  | 0,_+1 => 0
  | _+1,0 => 1
  | n+1,k+1 => choose n k + choose n (k+1)

@[simp] theorem choose_zero (n : Nat) : choose n 0 = 1 := by cases n <;> rfl

theorem choose_one (n : Nat) : choose n 1 = n := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [choose,choose_zero,ih]; omega

theorem choose_oob (n k : Nat) (h : n < k) : choose n k = 0 := by
  induction n generalizing k with
  | zero => cases k with | zero => omega | succ k => rfl
  | succ n ih =>
    cases k with
    | zero => omega
    | succ k => simp only [choose,ih k (by omega),ih (k+1) (by omega),Nat.zero_add]

theorem choose_diag (n : Nat) : choose n n = 1 := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [choose,ih,choose_oob n (n+1) (by omega),Nat.add_zero]

theorem choose_reflect (n k : Nat) (h : k ≤ n) : choose n (n-k) = choose n k := by
  induction n generalizing k with
  | zero => have : k = 0 := by omega
            subst k
            rfl
  | succ n ih =>
    by_cases hk : k = 0
    · simp [hk,choose_diag]
    by_cases he : k = n+1
    · simp [he,choose_diag]
    obtain ⟨i,rfl⟩ : ∃ i, k = i+1 := ⟨k-1, by omega⟩
    have h1 : i+1 ≤ n := by omega
    have hi : i ≤ n := by omega
    have hh : n+1-(i+1) = (n-(i+1))+1 := by omega
    have hj : (n-(i+1))+1 = n-i := by omega
    rw [hh]
    simp only [choose]
    rw [hj,ih i hi,ih (i+1) h1]
    omega

theorem choose_adjacent (n k : Nat) :
    (k+1)*choose n (k+1) = (n-k)*choose n k := by
  induction n generalizing k with
  | zero => simp [choose]
  | succ n ih =>
    cases k with
    | zero => simp [choose_one]
    | succ k =>
      by_cases hk : k < n
      · have h1 := ih k
        have h2 := ih (k+1)
        have he : n+1-(k+1) = n-k := by omega
        have he' : (k+2)+(n-(k+1)) = (k+1)+(n-k) := by omega
        rw [he]
        simp only [choose]
        grind only
      · have h1 : n+1-(k+1) = 0 := by omega
        have h2 : choose (n+1) (k+1+1) = 0 := choose_oob _ _ (by omega)
        simp [h1,h2]

private theorem getD_zip_add (xs ys : List Nat) (h : xs.length = ys.length) (k : Nat) :
    (List.zipWith (·+·) xs ys).getD k 0 = xs.getD k 0 + ys.getD k 0 := by
  induction xs generalizing ys k with
  | nil => cases ys <;> simp_all
  | cons a xs ih =>
    cases ys with
    | nil => simp at h
    | cons b ys =>
      cases k with
      | zero => rfl
      | succ k =>
        simpa only [List.zipWith_cons_cons,List.getD_cons_succ] using
          (ih ys (by simpa using h) k)

private theorem getD_append_zero (xs : List Nat) (k : Nat) :
    (xs ++ [0]).getD k 0 = xs.getD k 0 := by
  induction xs generalizing k with
  | nil => cases k <;> rfl
  | cons a xs ih =>
    cases k with
    | zero => rfl
    | succ k => exact ih k

theorem pascal_length (n : Nat) : (WiesnerSmallRows.pascal n).length = n+1 := by
  induction n with
  | zero => rfl
  | succ n ih => simp [WiesnerSmallRows.pascal,ih,Nat.add_comm]

/-- The coefficients agree with the Pascal list used in the small-row Lean proof. -/
theorem choose_eq_pascal (n k : Nat) : choose n k = (WiesnerSmallRows.pascal n).getD k 0 := by
  induction n generalizing k with
  | zero => cases k <;> rfl
  | succ n ih =>
    rw [WiesnerSmallRows.pascal,getD_zip_add _ _ (by simp [Nat.add_comm]),getD_append_zero]
    cases k with
    | zero =>
      simpa only [choose_zero,List.getD_cons_zero,Nat.zero_add] using ih 0
    | succ k => simp only [choose,List.getD_cons_succ,ih]

private theorem cancel_rat_right {a b c : Rat} (hc : c ≠ 0) (h : a*c=b*c) : a=b := by
  have hh := congrArg (fun t : Rat => t*c⁻¹) h
  simpa only [Rat.mul_assoc,Rat.mul_inv_cancel _ hc,Rat.mul_one] using hh

private theorem div_rescale (a b c : Rat) (hc : c ≠ 0) :
    (c*a)/(c*b) = a/b := by
  simp only [Rat.div_def,Rat.inv_mul_rev]
  have h := Rat.mul_inv_cancel c hc
  grind only

private theorem neg_pow_even (j : Nat) : (-1 : Rat)^(2*j)=1 := by
  induction j with
  | zero => simp
  | succ j ih =>
    rw [Nat.mul_succ,Rat.pow_succ,Rat.pow_succ,ih]
    grind only

private theorem neg_pow_odd (j : Nat) : (-1 : Rat)^(2*j+1)= -1 := by
  rw [Rat.pow_succ,neg_pow_even,Rat.one_mul]

private theorem rat_mul_pow (a b : Rat) (r : Nat) : (a*b)^r = a^r*b^r := by
  induction r with
  | zero => simp
  | succ r ih => simp only [Rat.pow_succ,ih]; grind only

/-- The successive factors in the row N-1, stripped of alternating signs. -/
def falling (N : Nat) : Nat → Rat
  | 0 => 1
  | k+1 => falling N k * (1 - (N : Rat)/((k+1 : Nat) : Rat))

/-- The product of just the first j odd-denominator factors of the row N-1. -/
def U (N : Nat) : Nat → Rat
  | 0 => 1
  | j+1 => U N j * (1 - (N : Rat)/((2*j+1 : Nat) : Rat))

def D (N j : Nat) : Rat := 1 - (N : Rat)/((2*j+1 : Nat) : Rat)

theorem falling_choose (N k : Nat) (h : k<N) :
    falling N k = (-1:Rat)^k * (choose (N-1) k : Rat) := by
  induction k with
  | zero => simp [falling]
  | succ k ih =>
    have h' : k<N := by omega
    have hd : (((k+1 : Nat) : Rat)) ≠ 0 := by
      intro hd
      have he := Rat.natCast_eq_zero_iff.mp hd
      omega
    apply cancel_rat_right hd
    have hk := congrArg (fun n : Nat => (n : Rat)) (choose_adjacent (N-1) k)
    simp only [Rat.natCast_mul] at hk
    have he : (N-1-k)+(k+1) = N := by omega
    have he' := congrArg (fun n : Nat => (n : Rat)) he
    simp only [Rat.natCast_add] at he'
    rw [falling,ih h',Rat.pow_succ]
    have hdiv : ((N : Rat)/((k+1 : Nat) : Rat))*((k+1 : Nat) : Rat) = N :=
      Rat.div_mul_cancel hd
    grind only

theorem falling_even (M j : Nat) :
    falling (2*M) (2*j) = falling M j * U (2*M) j := by
  induction j with
  | zero => simp [falling,U]
  | succ j ih =>
    rw [Nat.mul_succ,falling,falling,ih,falling,U]
    have htwo : (2 : Rat) ≠ 0 := by decide
    have h : ((2*j+2 : Nat) : Rat) = 2*((j+1 : Nat) : Rat) := by
      simp only [Rat.natCast_add,Rat.natCast_mul,Rat.natCast_ofNat]
      grind only
    have he : (2*j+1+1 : Nat) = 2*j+2 := by omega
    rw [he,h,Rat.natCast_mul]
    simp only [Rat.natCast_ofNat]
    rw [div_rescale _ _ _ htwo]
    grind only

/-- Even binomial entries in the doubled row. -/
theorem even_entry (M j : Nat) (hj : j < M) :
    (choose (2*M-1) (2*j) : Rat) =
    (-1:Rat)^j * (choose (M-1) j : Rat) * U (2*M) j := by
  have h := falling_even M j
  rw [falling_choose (2*M) (2*j) (by omega),falling_choose M j hj,
      neg_pow_even,Rat.one_mul] at h
  exact h

/-- The following odd binomial entry in the doubled row. -/
theorem odd_entry (M j : Nat) (hj : j < M) :
    (choose (2*M-1) (2*j+1) : Rat) =
    -(choose (2*M-1) (2*j) : Rat) * D (2*M) j := by
  have h : falling (2*M) (2*j+1) = falling (2*M) (2*j) * D (2*M) j := rfl
  rw [falling_choose (2*M) (2*j+1) (by omega),
      falling_choose (2*M) (2*j) (by omega),
      neg_pow_even,neg_pow_odd,Rat.one_mul] at h
  grind only


private theorem rat_pow_mul (a : Rat) (m n : Nat) : a^(m*n) = (a^m)^n := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [Nat.mul_succ,Lean.Grind.Semiring.pow_add,ih,Rat.pow_succ]

private theorem sign_pow_odd (j h : Nat) :
    ((-1:Rat)^j)^(2*h+1) = (-1:Rat)^j := by
  have h2 : ((-1:Rat)^j)^2 = 1 := by
    rw [← rat_pow_mul,Nat.mul_comm,neg_pow_even]
  rw [Rat.pow_succ,rat_pow_mul,h2]
  have ho (n : Nat) : (1:Rat)^n = 1 := by
    induction n with
    | zero => rfl
    | succ n ih => rw [Rat.pow_succ,ih,Rat.mul_one]
  rw [ho,Rat.one_mul]

theorem even_power (M j h : Nat) (hj : j<M) :
    (choose (2*M-1) (2*j) : Rat)^(2*h+1) =
    (-1:Rat)^j * (choose (M-1) j : Rat)^(2*h+1) * (U (2*M) j)^(2*h+1) := by
  rw [even_entry M j hj,rat_mul_pow,rat_mul_pow,sign_pow_odd]

theorem odd_power (M j h : Nat) (hj : j<M) :
    (choose (2*M-1) (2*j+1) : Rat)^(2*h+1) =
    -(choose (2*M-1) (2*j) : Rat)^(2*h+1) * (D (2*M) j)^(2*h+1) := by
  rw [odd_entry M j hj,rat_mul_pow]
  have he : -(choose (2*M-1) (2*j) : Rat) =
      (-1:Rat) * (choose (2*M-1) (2*j) : Rat) := by grind only
  rw [he,rat_mul_pow,neg_pow_odd]
  grind only

/-- Finite rational sum over indices 0 through n-1. -/
def sum (n : Nat) (f : Nat → Rat) : Rat :=
  Nat.rec (motive := fun _ => Rat) 0 (fun j acc => acc+f j) n

theorem sum_congr (n : Nat) {f g : Nat→Rat} (h : ∀ j<n, f j=g j) :
    sum n f = sum n g := by
  induction n with
  | zero => rfl
  | succ n ih =>
    change sum n f+f n=sum n g+g n
    rw [show sum n f=sum n g from ih (fun j hj => h j (by omega)),h n (by omega)]

theorem sum_pairs (M : Nat) (f : Nat → Rat) :
    sum (2*M) f = sum M (fun j => f (2*j)+f (2*j+1)) := by
  induction M with
  | zero => rfl
  | succ M ih =>
    rw [Nat.mul_succ]
    change (sum (2*M) f + f (2*M)) + f (2*M+1) =
      sum M (fun j => f (2*j)+f (2*j+1)) + (f (2*M)+f (2*M+1))
    rw [ih,Rat.add_assoc]

theorem sum_shift (n : Nat) (f : Nat → Rat) :
    sum (n+1) f = f 0 + sum n (fun j => f (j+1)) := by
  induction n with
  | zero => change 0+f 0=f 0+0; grind only
  | succ n ih =>
    change sum (n+1) f + f (n+1) =
      f 0 + (sum n (fun j => f (j+1))+f (n+1))
    rw [ih,Rat.add_assoc]

theorem sum_reflect (n : Nat) (f : Nat → Rat) :
    sum n (fun j => f (n-1-j)) = sum n f := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [sum_shift]
    have he : (fun j => f (n+1-1-(j+1))) = (fun j => f (n-1-j)) := by
      funext j
      congr 1
      omega
    rw [he,ih]
    change f (n+1-1-0)+sum n f = sum n f+f n
    have hn : n+1-1-0=n := by omega
    rw [hn,Rat.add_comm]

private theorem sum_scale (n : Nat) (a : Rat) (f : Nat → Rat) :
    sum n (fun j => a*f j) = a*sum n f := by
  induction n with
  | zero => change 0=a*0; grind only
  | succ n ih =>
    change sum n (fun j => a*f j)+a*f n = a*(sum n f+f n)
    rw [ih]
    grind only

private theorem sum_sub (n : Nat) (f g : Nat → Rat) :
    sum n (fun j => f j-g j) = sum n f - sum n g := by
  induction n with
  | zero => change 0=0-0; grind only
  | succ n ih =>
    change sum n (fun j => f j-g j)+(f n-g n) =
      (sum n f+f n)-(sum n g+g n)
    rw [ih]
    grind only

/-- Ordinary power sum for the binomial row N-1. -/
def powerSum (N r : Nat) : Rat := sum N (fun j => (choose (N-1) j : Rat)^r)

/-- Alternating trace with an arbitrary uncentered rational test function. -/
def rawAlt (N r : Nat) (f : Nat → Rat) : Rat :=
  sum N (fun j => (-1:Rat)^j * (choose (N-1) j : Rat)^r * f j)

/-- Exact ordinary trace rewritten as an alternating trace on half as many indices. -/
theorem ordinary_transfer (M h : Nat) :
    powerSum (2*M) (2*h+1) =
      rawAlt M (2*h+1) (fun j => (U (2*M) j)^(2*h+1)*(1-(D (2*M) j)^(2*h+1))) := by
  unfold powerSum rawAlt
  rw [sum_pairs]
  apply sum_congr
  intro j hj
  rw [odd_power M j h hj,even_power M j h hj]
  grind only

/-- Exact uncentered alternating transfer, retaining an arbitrary test function. -/
theorem raw_transfer (M h : Nat) (f : Nat → Rat) :
    rawAlt (2*M) (2*h+1) f =
      rawAlt M (2*h+1) (fun j =>
        (U (2*M) j)^(2*h+1)*(f (2*j)+(D (2*M) j)^(2*h+1)*f (2*j+1))) := by
  unfold rawAlt
  rw [sum_pairs]
  apply sum_congr
  intro j hj
  rw [neg_pow_even,neg_pow_odd,odd_power M j h hj,even_power M j h hj]
  grind only

private def listSumRat : List Rat → Rat
  | [] => 0
  | a::l => a+listSumRat l

private theorem sum_list (l : List Nat) (f : Nat→Rat) :
    sum l.length (fun j => f (l.getD j 0)) = listSumRat (l.map f) := by
  induction l with
  | nil => rfl
  | cons a l ih =>
    change sum (l.length+1) (fun j => f ((a::l).getD j 0)) =
      f a+listSumRat (l.map f)
    rw [sum_shift]
    simp only [List.getD_cons_zero,List.getD_cons_succ,ih]

private theorem listSum_cast_power (l : List Nat) (r : Nat) :
    listSumRat (l.map (fun (a:Nat) => (a:Rat)^r)) = (((l.map (·^r)).sum : Nat) : Rat) := by
  induction l with
  | nil => rfl
  | cons a l ih =>
    simp only [List.map_cons,listSumRat,List.sum_cons,Rat.natCast_add,Rat.natCast_pow,ih]

/-- The generic ordinary sum is exactly the Pascal-list Franel sum used earlier. -/
theorem powerSum_eq_franel (q r : Nat) :
    powerSum (2^q) r = (WiesnerSmallRows.franel q r : Rat) := by
  have ht := Nat.two_pow_pos q
  have hl : (WiesnerSmallRows.pascal (2^q-1)).length = 2^q := by
    rw [pascal_length]; omega
  unfold powerSum WiesnerSmallRows.franel WiesnerSmallRows.full
  simp only [choose_eq_pascal]
  have hh := sum_list (WiesnerSmallRows.pascal (2^q-1)) (fun (a:Nat) => (a:Rat)^r)
  rw [hl] at hh
  exact hh.trans (listSum_cast_power _ _)


/-- The centered integer coordinate on a row whose length is N. -/
def center (N j : Nat) : Int := (j:Int)-((N/2:Nat):Int)

/-- The alternating trace tested at a centered integer coordinate. -/
def centered (N r : Nat) (f : Int→Rat) : Rat :=
  rawAlt N r (fun j => f (center N j))

def fromCenter (m : Nat) (t : Int) : Nat := (t+(m:Int)).toNat

private theorem from_center (m j : Nat) : fromCenter m (center (2*m) j) = j := by
  unfold fromCenter center
  have hh : (j:Int) - ((2*m/2:Nat):Int) + (m:Int) = (j:Int) := by omega
  rw [hh]
  simp

private theorem center_even (m j : Nat) :
    center (4*m) (2*j) = 2*center (2*m) j := by unfold center; omega

private theorem center_odd (m j : Nat) :
    center (4*m) (2*j+1) = 2*center (2*m) j+1 := by unfold center; omega

/-- Ordinary transfer kernel evaluated at a centered parent coordinate.
    The truncation in fromCenter is immaterial at all summation points. -/
def ordinaryKernel (m r : Nat) (t : Int) : Rat :=
  (U (4*m) (fromCenter m t))^r * (1-(D (4*m) (fromCenter m t))^r)

/-- Alternating transfer kernel evaluated at a centered parent coordinate. -/
def alternatingKernel (m r : Nat) (f : Int→Rat) (t : Int) : Rat :=
  (U (4*m) (fromCenter m t))^r *
    (f (2*t)+(D (4*m) (fromCenter m t))^r*f (2*t+1))

theorem centered_ordinary_transfer (m h : Nat) :
    powerSum (4*m) (2*h+1) = centered (2*m) (2*h+1) (ordinaryKernel m (2*h+1)) := by
  have hh := ordinary_transfer (2*m) h
  rw [show 2*(2*m)=4*m by omega] at hh
  rw [hh]
  unfold centered rawAlt
  apply sum_congr
  intro j _
  simp only [ordinaryKernel,from_center]

theorem centered_alternating_transfer (m h : Nat) (f : Int→Rat) :
    centered (4*m) (2*h+1) f =
      centered (2*m) (2*h+1) (alternatingKernel m (2*h+1) f) := by
  unfold centered
  have hh := raw_transfer (2*m) h (fun j => f (center (4*m) j))
  rw [show 2*(2*m)=4*m by omega] at hh
  rw [hh]
  unfold rawAlt
  apply sum_congr
  intro j _
  simp only [alternatingKernel,from_center,center_even,center_odd]

private theorem sign_reflect (m j : Nat) (hj : j < 2*m) :
    (-1:Rat)^(2*m-1-j) = -(-1:Rat)^j := by
  have hprod : (-1:Rat)^(2*m-1-j)*(-1:Rat)^j = -1 := by
    rw [← Lean.Grind.Semiring.pow_add,show 2*m-1-j+j=2*(m-1)+1 by omega,neg_pow_odd]
  have hsq : (-1:Rat)^j * (-1:Rat)^j = 1 := by
    rw [← Lean.Grind.Semiring.pow_add,show j+j=2*j by omega,neg_pow_even]
  grind only

private theorem center_reflect (m j : Nat) (hj : j < 2*m) :
    center (2*m) (2*m-1-j) = -1-center (2*m) j := by
  unfold center
  omega

/-- The actual alternating binomial trace changes sign under center reflection. -/
theorem centered_reflection (m r : Nat) (f : Int→Rat) :
    centered (2*m) r (fun t => f (-1-t)) = -centered (2*m) r f := by
  unfold centered rawAlt
  have hr := sum_reflect (2*m) (fun j =>
    (-1:Rat)^j * (choose (2*m-1) j : Rat)^r * f (-1-center (2*m) j))
  rw [← hr]
  have hs := sum_scale (2*m) (-1:Rat) (fun j =>
    (-1:Rat)^j * (choose (2*m-1) j : Rat)^r * f (center (2*m) j))
  have he :
      -(sum (2*m) (fun j => (-1:Rat)^j * (choose (2*m-1) j : Rat)^r * f (center (2*m) j))) =
      sum (2*m) (fun j => (-1:Rat)*((-1:Rat)^j * (choose (2*m-1) j : Rat)^r * f (center (2*m) j))) := by
    rw [hs]
    grind only
  rw [he]
  apply sum_congr
  intro j hj
  have hbound : j≤2*m-1 := by omega
  rw [center_reflect m j hj,sign_reflect m j hj,choose_reflect _ _ hbound]
  have hz : (-1 : Int)-(-1-center (2*m) j)=center (2*m) j := by omega
  rw [hz]
  grind only

/-- Projection onto odd functions for the reflection t ↦ -1-t. -/
def project (f : Int→Rat) (t : Int) : Rat := (f t-f (-1-t))/2

theorem centered_scale (N r : Nat) (a : Rat) (f : Int→Rat) :
    centered N r (fun t => a*f t) = a*centered N r f := by
  unfold centered rawAlt
  rw [← sum_scale]
  apply sum_congr
  intro j _
  grind only

theorem centered_sub (N r : Nat) (f g : Int→Rat) :
    centered N r (fun t => f t-g t) = centered N r f - centered N r g := by
  unfold centered rawAlt
  rw [← sum_sub]
  apply sum_congr
  intro j _
  grind only

/-- Odd projection leaves the value of the actual trace unchanged. -/
theorem centered_project (m r : Nat) (f : Int→Rat) :
    centered (2*m) r (project f) = centered (2*m) r f := by
  have hp : project f = (fun t => ((1:Rat)/2)*(f t-f (-1-t))) := by
    funext t
    simp only [project,Rat.div_def]
    grind only
  rw [hp,centered_scale,centered_sub,centered_reflection]
  have hd : ((1:Rat)/2)*2=1 := Rat.div_mul_cancel (by decide)
  grind only

/-- The manuscript's normalized L-kernel: odd projection followed by division by four. -/
def normalizedL (m r : Nat) (f : Int→Rat) (t : Int) : Rat :=
  project (alternatingKernel m r f) t / 4

/-- The manuscript's normalized G-kernel: odd projection followed by division by the child length. -/
def normalizedG (m r : Nat) (t : Int) : Rat :=
  project (ordinaryKernel m r) t / (4*(m:Rat))

private theorem centered_div (m r : Nat) (f : Int→Rat) (a : Rat) (ha : a ≠ 0) :
    a * centered (2*m) r (fun t => f t/a) = centered (2*m) r f := by
  rw [← centered_scale]
  congr 1
  funext t
  have hd := Rat.div_mul_cancel (a := f t) ha
  grind only

/-- Dyadic block recursion for the normalized L operator, on the exact finite trace. -/
theorem normalized_alternating_transfer (m h : Nat) (f : Int→Rat) :
    centered (4*m) (2*h+1) f =
      4 * centered (2*m) (2*h+1) (normalizedL m (2*h+1) f) := by
  rw [centered_alternating_transfer]
  rw [← centered_project m (2*h+1) (alternatingKernel m (2*h+1) f)]
  exact (centered_div m (2*h+1) _ 4 (by decide)).symm

/-- Dyadic block recursion for the normalized G operator, on the exact finite trace. -/
theorem normalized_ordinary_transfer (m h : Nat) (hm : 0<m) :
    powerSum (4*m) (2*h+1) =
      (4*(m:Rat)) * centered (2*m) (2*h+1) (normalizedG m (2*h+1)) := by
  rw [centered_ordinary_transfer]
  rw [← centered_project m (2*h+1) (ordinaryKernel m (2*h+1))]
  apply Eq.symm
  apply centered_div
  intro hh
  have he : ((4*m:Nat):Rat)=0 := by simpa only [Rat.natCast_mul,Rat.natCast_ofNat] using hh
  have hf := Rat.natCast_eq_zero_iff.mp he
  omega

#print axioms choose_eq_pascal
#print axioms powerSum_eq_franel
#print axioms centered_project
#print axioms normalized_alternating_transfer
#print axioms normalized_ordinary_transfer


private theorem dyadic_sizes (q : Nat) (hq : 2≤q) :
    2^q=4*2^(q-2) ∧ 2^(q-1)=2*2^(q-2) := by
  constructor
  · calc
      2^q = 2^(2+(q-2)) := by congr 1; omega
      _ = 4*2^(q-2) := by rw [Nat.pow_add]
  · calc
      2^(q-1) = 2^(1+(q-2)) := by congr 1; omega
      _ = 2*2^(q-2) := by rw [Nat.pow_add]

/-- The centered L transfer on the actual q- and (q-1)-rows. -/
theorem dyadic_alternating_transfer (q h : Nat) (hq : 2≤q) (f : Int→Rat) :
    centered (2^q) (2*h+1) f =
      4 * centered (2^(q-1)) (2*h+1) (normalizedL (2^(q-2)) (2*h+1) f) := by
  obtain ⟨h1,h2⟩ := dyadic_sizes q hq
  rw [h1,h2]
  exact normalized_alternating_transfer _ h f

/-- The actual natural Franel sum from UniformSmallRows satisfies the G transfer at every q≥2. -/
theorem dyadic_franel_transfer (q h : Nat) (hq : 2≤q) :
    (WiesnerSmallRows.franel q (2*h+1) : Rat) =
      ((2^q:Nat):Rat) * centered (2^(q-1)) (2*h+1) (normalizedG (2^(q-2)) (2*h+1)) := by
  obtain ⟨h1,h2⟩ := dyadic_sizes q hq
  rw [← powerSum_eq_franel,h1,h2,Rat.natCast_mul,Rat.natCast_ofNat]
  exact normalized_ordinary_transfer _ h (Nat.two_pow_pos _)

#print axioms dyadic_alternating_transfer
#print axioms dyadic_franel_transfer

end WiesnerBlock
