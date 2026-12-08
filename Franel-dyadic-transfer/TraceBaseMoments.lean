import ConditionalFranelOrder

/-! Exact signed moments and a lifting lemma for all completed weighted
series on the row of length 16. -/
namespace WiesnerTraceBase
open WiesnerAveraging WiesnerCompletion WiesnerPowerSums WiesnerReciprocalSums
     WiesnerConvolution WiesnerCompletedTrace WiesnerWeightedPower WiesnerRankOne
set_option maxHeartbeats 1000000
local notation "ev" => WSeries.evaluate

def rowBin (j : Nat) : Nat := WiesnerBlock.choose 15 j

def rowT (j : Nat) : Int := (j:Int)-8

def rowZ (f : Nat→Int) (g : Int→Z2) : Z2 :=
  zsum (fun j=>Z2.ofInt ((-1:Int)^j * f (rowBin j))*g (rowT j)) 16

def moment (f : Nat→Int) (d : Nat) : Int :=
  sum 16 (fun j=>(-1:Int)^j*f (rowBin j)*rowT j^d)

def weightedMoment (f : Nat→Int) (d : Nat) : Int :=
  modulus (WiesnerAveraging.weight d)*moment f d

private theorem sum_add (n : Nat) (f g : Nat→Int) :
    sum n (fun j=>f j+g j)=sum n f+sum n g := by
  induction n with
  | zero => rfl
  | succ n ih =>
    change sum n (fun j=>f j+g j)+(f n+g n)=sum n f+f n+(sum n g+g n)
    rw [ih]
    grind only

private theorem sum_scale (n : Nat) (z : Int) (f : Nat→Int) :
    sum n (fun j=>z*f j)=z*sum n f := by
  induction n with
  | zero => change 0=z*0; simp
  | succ n ih =>
    change sum n (fun j=>z*f j)+z*f n=z*(sum n f+f n)
    rw [ih,Int.mul_add]

private theorem sum_zero (n : Nat) : sum n (fun _=>0)=0 := by
  induction n with
  | zero => rfl
  | succ n ih => change sum n (fun _=>0)+0=0; rw [ih,Int.add_zero]

private theorem sum_congr (n : Nat) {f g : Nat→Int} (hf : ∀ j<n,f j=g j) :
    sum n f=sum n g := by
  induction n with
  | zero => rfl
  | succ n ih =>
    change sum n f+f n=sum n g+g n
    rw [ih (fun j hj=>hf j (by omega)),hf n (by omega)]

private theorem sum_swap (n m : Nat) (f : Nat→Nat→Int) :
    sum n (fun j=>sum m (f j))=sum m (fun d=>sum n (fun j=>f j d)) := by
  induction n with
  | zero => exact (sum_zero m).symm
  | succ n ih =>
    change sum n (fun j=>sum m (f j))+sum m (f n)=
      sum m (fun d=>sum n (fun j=>f j d)+f n d)
    rw [sum_add,ih]

private theorem sum_shift (n : Nat) (f : Nat→Int) :
    sum (n+1) f=f 0+sum n (fun d=>f (d+1)) := by
  induction n with
  | zero => change 0+f 0=f 0+0; grind only
  | succ n ih =>
    change sum (n+1) f+f (n+1)=f 0+(sum n (fun d=>f (d+1))+f (n+1))
    rw [ih,Int.add_assoc]

private theorem truncPoly_eval (a : Nat→Int) (n : Nat) (t : Int) :
    eval (truncPoly a n) t=sum n (fun i=>a i*t^i) := by
  induction n generalizing a with
  | zero => rfl
  | succ n ih =>
    have h : truncPoly a (n+1)=a 0::truncPoly (fun i=>a (i+1)) n := by
      simp [truncPoly,List.range_succ_eq_map,List.map_map,Function.comp_def]
    rw [h,eval,ih,sum_shift,Int.pow_zero,Int.mul_one]
    congr 1
    rw [← sum_scale]
    apply sum_congr
    intro j _
    rw [Int.pow_succ]
    grind only

private theorem sum_mod (f g : Nat→Int) (n : Nat) (m : Int)
    (hf : ∀ j<n,f j%m=g j%m) : sum n f%m=sum n g%m := by
  induction n with
  | zero => rfl
  | succ n ih =>
    change (sum n f+f n)%m=(sum n g+g n)%m
    rw [Int.add_emod (sum n f),Int.add_emod (sum n g),ih (fun j hj=>hf j (by omega)),hf n (by omega)]

theorem rowZ_res (f : Nat→Int) (g : WSeries 0) (k : Nat) :
    (rowZ f (ev g)).res k=
      (sum (2*k) (fun d=>(g.coeff d).res k*moment f d)) % modulus k := by
  rw [rowZ,zsum_res]
  have he : (sum 16 (fun j=>
      (Z2.ofInt ((-1:Int)^j*f (rowBin j))*ev g (rowT j)).res k))%modulus k =
      (sum 16 (fun j=>(-1:Int)^j*f (rowBin j)*eval (WSeries.truncAt g k) (rowT j)))%modulus k := by
    apply sum_mod
    intro j hj
    change (Z2.mul (Z2.ofInt ((-1:Int)^j*f (rowBin j))) (ev g (rowT j))).res k % modulus k=_
    rw [Z2.canonical,Z2.mul_res,Z2.ofInt_res]
    change (((-1:Int)^j*f (rowBin j))%modulus k)*
      (eval (WSeries.truncAt g k) (rowT j)%modulus k)%modulus k=_
    exact (Int.mul_emod _ _ _).symm
  rw [he]
  congr 1
  have h (j : Nat) : eval (WSeries.truncAt g k) (rowT j)=
      sum (2*k) (fun d=>(g.coeff d).res k*rowT j^d) := truncPoly_eval _ _ _
  simp only [h,← sum_scale]
  rw [sum_swap 16 (2*k)]
  apply sum_congr
  intro d _
  rw [moment,← sum_scale]
  apply sum_congr
  intro j _
  grind only

theorem rowZ_from_moments (f : Nat→Int) (g : WSeries 0) (k : Nat)
    (hf : ∀ d<2*k, modulus k∣weightedMoment f d) :
    (rowZ f (ev g)).res k=0 := by
  rw [rowZ_res]
  have H (n : Nat) (hn : n≤2*k) :
      modulus k∣sum n (fun d=>(g.coeff d).res k*moment f d) := by
    induction n with
    | zero => exact Int.dvd_zero _
    | succ n ih =>
      change modulus k∣sum n (fun d=>(g.coeff d).res k*moment f d)+
        (g.coeff n).res k*moment f n
      apply Int.dvd_add (ih (by omega))
      obtain ⟨z,hz⟩ := WSeries.representative_dvd g k n
      rw [Nat.add_zero] at hz
      rw [hz,show modulus (WiesnerAveraging.weight n)*z*moment f n=z*weightedMoment f n by
        unfold weightedMoment; grind only]
      exact Int.dvd_trans (hf n (by omega)) (Int.dvd_mul_left _ _)
  exact Int.emod_eq_zero_of_dvd (H _ (by omega))

def jetTerm (i a : Nat) : Int :=
  let x := (WiesnerSmallRows.coord a:Int)
  (a:Int)*(if i=0 then 8*x else if i=1 then 32*x^2 else if i=2 then 256*x^3 else 1024*x^4)

private theorem certificates :
    ((List.range 18).all (fun d=>decide (
      weightedMoment (fun a=>(a:Int)) d % 256 = 0 ∧
      weightedMoment (jetTerm 0) d % 256 = 0 ∧
      weightedMoment (jetTerm 1) d % 256 = 0 ∧
      weightedMoment (jetTerm 2) d % 256 = 0 ∧
      weightedMoment (jetTerm 3) d % 256 = 0)))=true := by
  decide

theorem base_moment_zero (d : Nat) (hd : d<16) :
    modulus 8∣weightedMoment (fun a=>(a:Int)) d := by
  have he := of_decide_eq_true (List.all_eq_true.mp certificates d (List.mem_range.mpr (by omega : d<18)))
  exact Int.dvd_iff_emod_eq_zero.mpr he.1

theorem jet_moment_zero (i d : Nat) (hi : i<4) (hd : d<16) :
    modulus 8∣weightedMoment (jetTerm i) d := by
  have he := of_decide_eq_true (List.all_eq_true.mp certificates d (List.mem_range.mpr (by omega : d<18)))
  have hb : i=0 ∨ i=1 ∨ i=2 ∨ i=3 := by omega
  rcases hb with rfl|rfl|rfl|rfl
  · exact Int.dvd_iff_emod_eq_zero.mpr he.2.1
  · exact Int.dvd_iff_emod_eq_zero.mpr he.2.2.1
  · exact Int.dvd_iff_emod_eq_zero.mpr he.2.2.2.1
  · exact Int.dvd_iff_emod_eq_zero.mpr he.2.2.2.2

theorem rowZ_line_res (f : Nat→Int) :
    (rowZ f (ev line)).res 9=(moment f 0+2*moment f 1)%512 := by
  have h (j : Nat) :
      Z2.ofInt ((-1:Int)^j*f (rowBin j))*ev line (rowT j)=
      Z2.ofInt ((-1:Int)^j*f (rowBin j)*(1+2*rowT j)) := by
    rw [evaluate_line]
    exact Z2.mul_ofInt _ _
  have zsum_int (n : Nat) (f : Nat→Int) : zsum (fun j=>Z2.ofInt (f j)) n=Z2.ofInt (sum n f) := by
    induction n with
    | zero => rfl
    | succ n ih => rw [zsum,ih,ofInt_add]; rfl
  unfold rowZ
  simp only [h,zsum_int,Z2.ofInt_res]
  congr 1
  have H : sum 16 (fun j=>(-1:Int)^j*f (rowBin j)*(1+2*rowT j))=
      sum 16 (fun j=>(-1:Int)^j*f (rowBin j))+
      2*sum 16 (fun j=>(-1:Int)^j*f (rowBin j)*rowT j) := by
    rw [← sum_scale,← sum_add]
    apply sum_congr
    intro j _
    grind only
  simpa only [moment,Int.pow_succ,Int.pow_zero,Int.one_mul,Int.mul_one] using H

/-- On 1+2t, the linear jet has exactly the target residue and the higher
jets vanish at the required precision. -/
theorem line_certificates :
    [(rowZ (jetTerm 0) (ev line)).res 9,(rowZ (jetTerm 1) (ev line)).res 9,
     (rowZ (jetTerm 2) (ev line)).res 9,(rowZ (jetTerm 3) (ev line)).res 9] =
    [256,0,0,0] := by
  simp only [rowZ_line_res]
  decide

#print axioms rowZ_from_moments
#print axioms jet_moment_zero
#print axioms line_certificates

end WiesnerTraceBase
