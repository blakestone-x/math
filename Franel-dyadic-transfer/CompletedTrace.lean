import OddRationalBridge

/-! The actual centered finite Pascal-row transfer in completed dyadic
integers, on arbitrary dyadic-integer-valued test functions. -/
namespace WiesnerCompletedTrace
open WiesnerCompletion WiesnerReciprocalSums WiesnerScalarExp WiesnerScalarBlock WiesnerBlockIdentity
     WiesnerBlock WiesnerOddRational
set_option maxHeartbeats 1000000

abbrev ibin (N j : Nat) : Z2 := Z2.ofInt (choose (N-1) j)

def trace (N r : Nat) (f : Int→Z2) : Z2 :=
  zsum (fun j=>(-1:Z2)^j*(ibin N j)^r*f (center N j)) N

def ordinary (q r : Nat) : Z2 := zsum (fun j=>(ibin (2^q) j)^r) (2^q)

def ordinaryKernel2 (q r m : Nat) (t : Int) : Z2 :=
  (blockProduct q (fromCenter m t))^r*(1-(blockFactor q (fromCenter m t))^r)

def alternatingKernel2 (q r m : Nat) (f : Int→Z2) (t : Int) : Z2 :=
  (blockProduct q (fromCenter m t))^r*(f (2*t)+(blockFactor q (fromCenter m t))^r*f (2*t+1))

private theorem zsum_congr (f g : Nat→Z2) (n : Nat) (h : ∀ j<n,f j=g j) :
    zsum f n=zsum g n := by
  induction n with
  | zero => rfl
  | succ n ih => rw [zsum,zsum,ih (fun j hj=>h j (by omega)),h n (by omega)]

private theorem zsum_pairs (m : Nat) (f : Nat→Z2) :
    zsum f (2*m)=zsum (fun j=>f (2*j)+f (2*j+1)) m := by
  induction m with
  | zero => rfl
  | succ m ih =>
    rw [show 2*(m+1)=2*m+1+1 by omega,zsum,zsum,ih,zsum]
    change _ + f (2*m) + f (2*m+1) = _ + (f (2*m)+f (2*m+1))
    grind only

private theorem zsum_shift (n : Nat) (f : Nat→Z2) :
    zsum f (n+1)=f 0+zsum (fun j=>f (j+1)) n := by
  induction n with
  | zero => change 0+f 0=f 0+0; grind only
  | succ n ih =>
    change zsum f (n+1)+f (n+1)=f 0+(zsum (fun j=>f (j+1)) n+f (n+1))
    rw [ih]
    grind only

private theorem zsum_reflect (n : Nat) (f : Nat→Z2) :
    zsum (fun j=>f (n-1-j)) n=zsum f n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [zsum_shift,zsum]
    have hx : zsum (fun j=>f (n+1-1-(j+1))) n=zsum (fun j=>f (n-1-j)) n := by
      apply zsum_congr
      intro j hj
      congr 1
      omega
    rw [hx,ih,show n+1-1-0=n by omega]
    change f n+zsum f n=zsum f n+f n
    grind only

private theorem zsum_add (f g : Nat→Z2) (n : Nat) :
    zsum (fun j=>f j+g j) n=zsum f n+zsum g n := by
  induction n with
  | zero => change (0:Z2)=0+0; grind only
  | succ n ih =>
    change zsum (fun j=>f j+g j) n+(f n+g n)=(zsum f n+f n)+(zsum g n+g n)
    rw [ih]
    grind only

private theorem zsum_scale (a : Z2) (f : Nat→Z2) (n : Nat) :
    zsum (fun j=>a*f j) n=a*zsum f n := by
  induction n with
  | zero => change (0:Z2)=a*0; grind only
  | succ n ih =>
    change zsum (fun j=>a*f j) n+a*f n=a*(zsum f n+f n)
    rw [ih]
    grind only

private theorem sign_even (j : Nat) : (-1:Z2)^(2*j)=1 := by
  induction j with
  | zero => rfl
  | succ j ih =>
    rw [show 2*(j+1)=2*j+1+1 by omega,Lean.Grind.Semiring.pow_succ,
      Lean.Grind.Semiring.pow_succ,ih]
    grind only

private theorem sign_odd (j : Nat) : (-1:Z2)^(2*j+1)= -1 := by
  rw [Lean.Grind.Semiring.pow_succ,sign_even]
  grind only

private theorem even_power2 (q m j h : Nat) (hq : 2*m=2^q) (hj : j<m) :
    (ibin (2*m) (2*j))^(2*h+1)=(-1:Z2)^j*(ibin m j)^(2*h+1)*(blockProduct q j)^(2*h+1) := by
  have hl := linked_pow (linked_nat (choose (2*m-1) (2*j))) (2*h+1)
  have hr := linked_mul (linked_mul (linked_pow (linked_int (-1)) j)
    (linked_pow (linked_nat (choose (m-1) j)) (2*h+1))) (linked_pow (linked_U q j) (2*h+1))
  rw [Rat.intCast_neg,Z2.ofInt_neg] at hr
  have he := even_power m j h hj
  rw [hq] at he
  change Linked ((-1:Rat)^j * (choose (m-1) j : Rat)^(2*h+1)*(U (2^q) j)^(2*h+1)) _ at hr
  have hn : choose (2*m-1) (2*j)=choose (2^q-1) (2*j) := by rw [hq]
  rw [← hn] at he
  rw [he] at hl
  exact linked_unique hl hr

private theorem odd_power2 (q m j h : Nat) (hq : 2*m=2^q) (hj : j<m) :
    (ibin (2*m) (2*j+1))^(2*h+1)= -(ibin (2*m) (2*j))^(2*h+1)*(blockFactor q j)^(2*h+1) := by
  have hl := linked_pow (linked_nat (choose (2*m-1) (2*j+1))) (2*h+1)
  have hr := linked_mul (linked_neg (linked_pow (linked_nat (choose (2*m-1) (2*j))) (2*h+1)))
    (linked_pow (linked_D q j) (2*h+1))
  have he := odd_power m j h hj
  have hd : D (2*m) j=D (2^q) j := by rw [hq]
  rw [hd] at he
  rw [he] at hl
  exact linked_unique hl hr

private theorem from_center (m j : Nat) : fromCenter m (center (2*m) j)=j := by
  unfold fromCenter center
  rw [show (j:Int)-((2*m/2:Nat):Int)+(m:Int)=j by omega]
  simp

private theorem sizes (q : Nat) (hq : 2≤q) : 2^q=4*2^(q-2) ∧ 2^(q-1)=2*2^(q-2) := by
  constructor
  · calc
      2^q=2^(2+(q-2)) := by congr 1; omega
      _=4*2^(q-2) := by rw [Nat.pow_add]
  · calc
      2^(q-1)=2^(1+(q-2)) := by congr 1; omega
      _=2*2^(q-2) := by rw [Nat.pow_add]

/-- Unnormalized alternating transfer, with no restriction on the test
function except that its values are actual compatible dyadic residues. -/
theorem trace_transfer (q h : Nat) (hq : 2≤q) (f : Int→Z2) :
    trace (2^q) (2*h+1) f =
      trace (2^(q-1)) (2*h+1) (alternatingKernel2 q (2*h+1) (2^(q-2)) f) := by
  obtain ⟨h1,h2⟩ := sizes q hq
  let m := 2^(q-2)
  have hc : 2^q=2*(2*m) := by change 2^q=2*(2*2^(q-2)); omega
  change trace (2^q) (2*h+1) f =
    trace (2^(q-1)) (2*h+1) (alternatingKernel2 q (2*h+1) m f)
  rw [hc,h2]
  change trace (2*(2*m)) (2*h+1) f =
    trace (2*m) (2*h+1) (alternatingKernel2 q (2*h+1) m f)
  unfold trace
  rw [zsum_pairs]
  apply zsum_congr
  intro j hj
  simp only [sign_even,sign_odd,alternatingKernel2,from_center]
  change _ * (ibin (2*(2*m)) (2*j))^(2*h+1) * f (center (2*(2*m)) (2*j)) +
    _ * (ibin (2*(2*m)) (2*j+1))^(2*h+1) * f (center (2*(2*m)) (2*j+1)) = _
  rw [odd_power2 q (2*m) j h hc.symm hj,even_power2 q (2*m) j h hc.symm hj]
  have he : center (2*(2*m)) (2*j)=2*center (2*m) j := by unfold center; omega
  have ho : center (2*(2*m)) (2*j+1)=2*center (2*m) j+1 := by unfold center; omega
  rw [he,ho]
  grind only

/-- Exact ordinary Franel transfer in the completed residue ring. -/
theorem ordinary_transfer2 (q h : Nat) (hq : 2≤q) :
    ordinary q (2*h+1)=trace (2^(q-1)) (2*h+1) (ordinaryKernel2 q (2*h+1) (2^(q-2))) := by
  obtain ⟨h1,h2⟩ := sizes q hq
  let m := 2^(q-2)
  have hc : 2^q=2*(2*m) := by change 2^q=2*(2*2^(q-2)); omega
  unfold ordinary trace
  rw [hc,h2]
  change zsum (fun j=>(ibin (2*(2*m)) j)^(2*h+1)) (2*(2*m)) = _
  rw [zsum_pairs]
  apply zsum_congr
  intro j hj
  simp only [ordinaryKernel2,from_center]
  change (ibin (2*(2*m)) (2*j))^(2*h+1)+(ibin (2*(2*m)) (2*j+1))^(2*h+1) = _
  rw [odd_power2 q (2*m) j h hc.symm hj,even_power2 q (2*m) j h hc.symm hj]
  grind only

private theorem sign_reflect (m j : Nat) (hj : j<2*m) :
    (-1:Z2)^(2*m-1-j)= -(-1:Z2)^j := by
  have hh : (-1:Z2)^(2*m-1-j)*(-1:Z2)^j= -1 := by
    change Z2.mul (zpow _ _) (zpow _ _) = _
    rw [← zpow_add,show 2*m-1-j+j=2*(m-1)+1 by omega]
    exact sign_odd _
  have hs : (-1:Z2)^j*(-1:Z2)^j=1 := by
    change Z2.mul (zpow _ _) (zpow _ _) = _
    rw [← zpow_add,show j+j=2*j by omega]
    exact sign_even _
  have he := congrArg (fun x : Z2 => x*(-1:Z2)^j) hh
  grind only

theorem trace_reflect (m r : Nat) (f : Int→Z2) :
    trace (2*m) r (fun t=>f (-1-t)) = -trace (2*m) r f := by
  unfold trace
  rw [← zsum_reflect (2*m) (fun j=>(-1:Z2)^j*(ibin (2*m) j)^r*
    f (-1-center (2*m) j))]
  have ha : (-trace (2*m) r f : Z2)=(-1:Z2)*trace (2*m) r f := by grind only
  change _ = -trace (2*m) r f
  rw [ha,trace,← zsum_scale]
  apply zsum_congr
  intro j hj
  rw [sign_reflect m j hj]
  have hc : -1-center (2*m) (2*m-1-j)=center (2*m) j := by unfold center; omega
  rw [hc]
  have he : ibin (2*m) (2*m-1-j)=ibin (2*m) j := by
    unfold ibin
    rw [choose_reflect (2*m-1) j (by omega)]
  rw [he]
  grind only

theorem trace_add (N r : Nat) (f g : Int→Z2) :
    trace N r (fun t=>f t+g t)=trace N r f+trace N r g := by
  rw [trace,trace,trace,← zsum_add]
  apply zsum_congr
  intro j _
  grind only

theorem trace_scale (N r : Nat) (a : Z2) (f : Int→Z2) :
    trace N r (fun t=>a*f t)=a*trace N r f := by
  rw [trace,trace,← zsum_scale]
  apply zsum_congr
  intro j _
  grind only

theorem trace_sub (N r : Nat) (f g : Int→Z2) :
    trace N r (fun t=>f t-g t)=trace N r f-trace N r g := by
  have hh : (fun t=>f t-g t)=(fun t=>f t+(-1:Z2)*g t) := by
    funext t
    grind only
  rw [hh,trace_add,trace_scale]
  grind only

private theorem linked_sum (f : Nat→Rat) (g : Nat→Z2) (n : Nat)
    (hg : ∀ j<n, Linked (f j) (g j)) :
    Linked (WiesnerBlock.sum n f) (zsum g n) := by
  induction n with
  | zero => exact linked_int 0
  | succ n ih =>
    change Linked (WiesnerBlock.sum n f+f n) (zsum g n+g n)
    exact linked_add (ih (fun j hj=>hg j (by omega))) (hg n (by omega))

/-- The ordinary row sum is the image of the same natural Franel number
used in the already verified small-row theorem. -/
theorem ordinary_eq_franel (q r : Nat) :
    ordinary q r=Z2.ofInt (WiesnerSmallRows.franel q r) := by
  have he : Linked (powerSum (2^q) r) (ordinary q r) :=
    linked_sum _ _ _ (fun j _=>linked_pow (linked_nat (choose (2^q-1) j)) r)
  rw [powerSum_eq_franel] at he
  exact linked_unique he (linked_nat _)

/-- Any pointwise odd projection divided by a specified factor gives the
corresponding normalized finite trace identity. This is exact cancellation,
not division by a nonunit in Q. -/
theorem trace_normalize (m r : Nat) (a : Z2) (f g : Int→Z2)
    (hg : ∀ t, (2:Z2)*(a*g t)=f t-f (-1-t)) :
    a*trace (2*m) r g=trace (2*m) r f := by
  apply Z2.mul_power_cancel 1
  change (2:Z2)*(a*trace (2*m) r g)=(2:Z2)*trace (2*m) r f
  rw [← trace_scale,← trace_scale]
  have he : (fun t=>(2:Z2)*(a*g t))=(fun t=>f t-f (-1-t)) := funext hg
  rw [he,trace_sub,trace_reflect]
  grind only

#print axioms trace_transfer
#print axioms ordinary_transfer2
#print axioms ordinary_eq_franel
#print axioms trace_normalize

end WiesnerCompletedTrace
