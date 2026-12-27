import Mathlib.Data.Rat.Defs
import Mathlib.Data.Nat.Choose.Basic
import Mathlib.Data.Nat.Factorial.Basic
import Mathlib.Data.Real.Basic
import Mathlib.Tactic
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace MeanChordCritical
def J (x : ℝ) := -1/2+3*x/10+11*x^2/225
def M (x : ℝ) := -4+28*x/5-488*x^2/225
def Q (x : ℝ) := -16*x/5+64*x^2/25
def P (x : ℝ) := -2025+6480*x-7299*x^2+3384*x^3-532*x^4
def U (x : ℝ) := 1-2*x/3
def V (x : ℝ) := -2*x/3
def C (x : ℝ) := ((1-4*x+16*x^2/5)+(1-4*x/3))/4
def D (x : ℝ) := ((1-4*x+16*x^2/5)-(1-4*x/3))/4
def K0 (x : ℝ) := (U x ^2+V x ^2-1)/2
def K2 (x : ℝ) := -D x
def m3 (x : ℝ) := 3*V x/4-(V x*C x+U x*D x)/2
def alpha (x : ℝ) := 3/(2*x)
def rawJ (x : ℝ) :=
  let a:=alpha x
  a*(3/32+(C x^2+D x^2)/8-(U x^2+V x^2)/8)+
  a*(a-1)/2*(-2*V x*m3 x+K0 x^2+K2 x^2/2)+
  a*(a-1)*(a-2)/2*(2*V x^2*K0 x-V x^2*K2 x)+
  a*(a-1)*(a-2)*(a-3)*V x^4/4
def rawM (x : ℝ) :=
  let a:=alpha x
  a*(U x*V x-2*C x*D x)+
  a*(a-1)*(-V x*(2*(U x*C x+V x*D x)-U x)+2*D x*K2 x)-
  2*a*(a-1)*(a-2)*V x^2*D x
def rawQ (x : ℝ) :=
  let p:=3/x
  let a:=1-4*x/3
  let b:=1-4*x+16*x^2/5
  p/8*(b^2+a^2-2+(p-2)/2*(b-a)^2)

theorem quartic_J (x : ℝ) (hx : x≠0) : rawJ x=J x := by
  unfold rawJ J alpha m3 K0 K2 U V C D
  field_simp
  ring
theorem quartic_M (x : ℝ) (hx : x≠0) : rawM x=M x := by
  unfold rawM M alpha K2 U V C D
  field_simp
  ring
theorem quartic_Q (x : ℝ) (hx : x≠0) : rawQ x=Q x := by
  unfold rawQ Q
  field_simp
  ring
theorem determinant (x : ℝ) : 4*J x*Q x-M x^2=16/2025*P x := by
  unfold J M Q P
  ring
theorem factorization (x : ℝ) :
    P x=(19*x-15)*(2+33*(1-x)+72*(1-x)^2+28*(1-x)^3) := by unfold P; ring
theorem factor_pos (x : ℝ) (hx : x≤1) :
    0<2+33*(1-x)+72*(1-x)^2+28*(1-x)^3 := by
  have h : 0≤1-x := by linarith
  positivity
theorem phase_sign (x : ℝ) (hx : x≤1) :
    (P x<0 ↔ x<15/19) ∧ (P x=0 ↔ x=15/19) ∧ (0<P x ↔ 15/19<x) := by
  rw [factorization]
  have h := factor_pos x hx
  constructor
  · constructor
    · intro hh
      by_contra! hn
      have h' : 0≤19*x-15 := by linarith
      exact (not_lt_of_ge (mul_nonneg h' h.le)) hh
    · intro hh
      exact mul_neg_of_neg_of_pos (by linarith) h
  constructor
  · rw [mul_eq_zero]
    constructor
    · rintro (hh|hh)
      · linarith
      · linarith
    · intro hh
      left
      linarith
  · constructor
    · intro hh
      have := (mul_pos_iff_of_pos_right h).mp hh
      linarith
    · intro hh
      exact mul_pos (by linarith) h
theorem Q_negative {x : ℝ} (h0 : 0<x) (h1 : x≤1) : Q x<0 := by
  have he : Q x=-(16*x*(5-4*x))/25 := by unfold Q; ring
  rw [he]
  have h : 0<16*x*(5-4*x) := mul_pos (by positivity) (by linarith)
  linarith
theorem completed_square (x a b : ℝ) (hq : Q x≠0) :
    J x*a^2+M x*a*b+Q x*b^2 =
    Q x*(b+M x*a/(2*Q x))^2 + (J x-M x^2/(4*Q x))*a^2 := by
  field_simp
  ring
theorem optimized_quartic_sign {x : ℝ} (h0 : 0<x) (h1 : x≤1) :
    (0<J x-M x^2/(4*Q x) ↔ x<15/19) ∧
    (J x-M x^2/(4*Q x)=0 ↔ x=15/19) ∧
    (J x-M x^2/(4*Q x)<0 ↔ 15/19<x) := by
  have hq := Q_negative h0 h1
  have hqn : Q x≠0 := hq.ne
  have he : 4*Q x*(J x-M x^2/(4*Q x))=16/2025*P x := by
    rw [←determinant]
    field_simp [hqn]
  obtain ⟨hneg,hzero,hpos⟩ := phase_sign x h1
  let y := J x-M x^2/(4*Q x)
  change 4*Q x*y=16/2025*P x at he
  change (0<y ↔ x<15/19) ∧ (y=0 ↔ x=15/19) ∧ (y<0 ↔ 15/19<x)
  have hn : 4*Q x<0 := by linarith
  constructor
  · rw [←hneg]
    constructor
    · intro hy
      have hh := mul_neg_of_neg_of_pos hn hy
      linarith
    · intro hp
      by_contra! hy
      have hh := mul_nonneg_of_nonpos_of_nonpos hn.le hy
      linarith
  constructor
  · rw [←hzero]
    constructor
    · intro hy
      rw [hy,mul_zero] at he
      linarith
    · intro hp
      rw [hp,mul_zero] at he
      exact (mul_eq_zero.mp he).resolve_left hn.ne
  · rw [←hpos]
    constructor
    · intro hy
      have hh := mul_pos_of_neg_of_neg hn hy
      linarith
    · intro hp
      by_contra! hy
      have hh := mul_nonpos_of_nonpos_of_nonneg hn.le hy
      linarith
theorem negative_definite {x a b : ℝ} (h0 : 15/19<x) (h1 : x≤1) (hne : a≠0 ∨ b≠0) :
    J x*a^2+M x*a*b+Q x*b^2<0 := by
  have hx : 0<x := by linarith
  have hq := Q_negative hx h1
  have hj := (optimized_quartic_sign hx h1).2.2.mpr h0
  rw [completed_square x a b hq.ne]
  by_cases ha : a=0
  · have hb : b≠0 := hne.resolve_left (not_not_intro ha)
    simp [ha]
    exact mul_neg_of_neg_of_pos hq (sq_pos_of_ne_zero hb)
  · have hleft := mul_nonpos_of_nonpos_of_nonneg hq.le (sq_nonneg (b+M x*a/(2*Q x)))
    have hright := mul_neg_of_neg_of_pos hj (sq_pos_of_ne_zero ha)
    linarith
theorem quartic_positive_witness {x : ℝ} (hx : 0<x) (h : x<15/19) :
    0<J x+M x*(-M x/(2*Q x))+Q x*(-M x/(2*Q x))^2 := by
  have h1 : x≤1 := by linarith
  have hq := Q_negative hx h1
  have hp := (optimized_quartic_sign hx h1).1.mpr h
  have he' : J x+M x*(-M x/(2*Q x))+Q x*(-M x/(2*Q x))^2=J x-M x^2/(4*Q x) := by
    field_simp
    ring
  rwa [he']
theorem endpoint_quartic : -M (15/19)/(2*Q (15/19))=(-1/2:ℝ) ∧
    J (15/19)-M (15/19)^2/(4*Q (15/19))=0 := by norm_num [J,M,Q]


/- Exact truncated Fourier ring, row d indexed by mode 2q-d, 0≤q≤d.
Representing parity-supported polynomials avoids any floating point. -/
abbrev CQ := ℚ × ℚ
abbrev Poly := List (List CQ)
def zeroC : CQ := (0,0)
def plusC (a b : CQ) : CQ := (a.1+b.1,a.2+b.2)
def timesC (a b : CQ) : CQ := (a.1*b.1-a.2*b.2,a.1*b.2+a.2*b.1)
def scaleC (s : ℚ) (a : CQ) : CQ := (s*a.1,s*a.2)
def conjC (a : CQ) : CQ := (a.1,-a.2)
def coeff (A : Poly) (d q : ℕ) : CQ := (A[d]?.getD [])[q]?.getD zeroC
def generate (f : ℕ → ℕ → CQ) : Poly :=
  (List.range 7).map (fun d=>(List.range (d+1)).map (f d))
def zeroP : Poly := generate (fun _ _=>zeroC)
def oneP : Poly := generate (fun d q=>if d=0 ∧ q=0 then (1,0) else zeroC)
def plusP (A B : Poly) : Poly := generate (fun d q=>plusC (coeff A d q) (coeff B d q))
def scaleP (s : ℚ) (A : Poly) : Poly := generate (fun d q=>scaleC s (coeff A d q))
def conjP (A : Poly) : Poly := generate (fun d q=>conjC (coeff A d (d-q)))
def rowProduct (A B : Poly) (d q a : ℕ) : CQ :=
  ((List.range (a+1)).map (fun j=>
    if j≤q ∧ q-j≤d-a then timesC (coeff A a j) (coeff B (d-a) (q-j)) else zeroC)).foldl plusC zeroC
def convCoeff (A B : Poly) (d q : ℕ) : CQ :=
  ((List.range (d+1)).map (rowProduct A B d q)).foldl plusC zeroC
def mulP (A B : Poly) : Poly := generate (convCoeff A B)
def powP (A : Poly) : ℕ → Poly
  | 0 => oneP
  | n+1 => mulP (powP A n) A

theorem generate_coeff (f : ℕ → ℕ → CQ) (d q : ℕ) (hd : d≤6) (hq : q≤d) :
    coeff (generate f) d q=f d q := by
  unfold coeff generate
  simp [show d<7 by omega,show q<d+1 by omega]
theorem multiplication_recurrence (A B : Poly) (d q : ℕ) (hd : d≤6) (hq : q≤d) :
    coeff (mulP A B) d q=convCoeff A B d q := generate_coeff _ _ _ hd hq
theorem conjugation_recurrence (A : Poly) (d q : ℕ) (hd : d≤6) (hq : q≤d) :
    coeff (conjP A) d q=conjC (coeff A d (d-q)) := generate_coeff _ _ _ hd hq

def kOf (n : ℤ) : ℕ := if n<0 then (-n-1).toNat else n.toNat
def multiplier (n : ℤ) : ℚ :=
  let k:=kOf n
  ((List.range (k+1)).map (fun j=>
    (-1:ℚ)^j*(Nat.choose (2*k+1) (2*j+1):ℚ)*(1-15/19)^(k-j)*(15/19)^j)).foldl (·+·) 0 / (2*k+1)
-- The Fourier index is the signed integer 2q-d, not truncated natural subtraction.
def H (A : Poly) : Poly := generate (fun d q=>scaleC (multiplier (2*(q:ℤ)-(d:ℤ))) (coeff A d q))
def ih : Poly := generate (fun d q=>
  if d=1 then (0,1/2)
  else if d=2 ∧ q=0 then (1/4,0)
  else if d=2 ∧ q=2 then (-1/4,0)
  else if d=3 ∧ (q=0 ∨ q=3) then (0,-1/6)
  else zeroC)
def expFourier (A : Poly) : Poly :=
  ((List.range 7).map (fun j=>scaleP (1/(Nat.factorial j:ℚ)) (H (powP A j)))).foldl plusP zeroP

def binomAlpha : ℕ → ℚ
  | 0=>1
  | n+1=>binomAlpha n*(19/10-(n:ℚ))/(n+1:ℕ)
def W : Poly := let z:=expFourier ih; plusP (mulP z (conjP z)) (scaleP (-1) oneP)
def total : Poly := ((List.range 7).map (fun j=>scaleP (binomAlpha j) (powP W j))).foldl plusP zeroP
def constant (A : Poly) (d : ℕ) : CQ := if d%2=0 then coeff A d (d/2) else zeroC


def ihCert : Poly := [
  [(0,0)],
  [(0,(1/2)), (0,(1/2))],
  [((1/4),0), (0,0), ((-1/4),0)],
  [(0,(-1/6)), (0,0), (0,0), (0,(-1/6))],
  [(0,0), (0,0), (0,0), (0,0), (0,0)],
  [(0,0), (0,0), (0,0), (0,0), (0,0), (0,0)],
  [(0,0), (0,0), (0,0), (0,0), (0,0), (0,0), (0,0)]
]
def expCert0 : Poly := [
  [(1,0)],
  [(0,0), (0,0)],
  [(0,0), (0,0), (0,0)],
  [(0,0), (0,0), (0,0), (0,0)],
  [(0,0), (0,0), (0,0), (0,0), (0,0)],
  [(0,0), (0,0), (0,0), (0,0), (0,0), (0,0)],
  [(0,0), (0,0), (0,0), (0,0), (0,0), (0,0), (0,0)]
]
def expCert1 : Poly := [
  [(0,0)],
  [(0,(1/2)), (0,(1/2))],
  [((1/4),0), (0,0), ((-1/4),0)],
  [(0,(-1/6)), (0,0), (0,0), (0,(-1/6))],
  [(0,0), (0,0), (0,0), (0,0), (0,0)],
  [(0,0), (0,0), (0,0), (0,0), (0,0), (0,0)],
  [(0,0), (0,0), (0,0), (0,0), (0,0), (0,0), (0,0)]
]
def expCert2 : Poly := [
  [(0,0)],
  [(0,0), (0,0)],
  [((-1/4),0), ((-1/2),0), ((-1/4),0)],
  [(0,(1/4)), (0,(1/4)), (0,(-1/4)), (0,(-1/4))],
  [((11/48),0), ((1/6),0), ((-1/8),0), ((1/6),0), ((11/48),0)],
  [(0,(-1/12)), (0,0), (0,(1/12)), (0,(-1/12)), (0,0), (0,(1/12))],
  [((-1/36),0), (0,0), (0,0), ((-1/18),0), (0,0), (0,0), ((-1/36),0)]
]
def expCert3 : Poly := [
  [(0,0)],
  [(0,0), (0,0)],
  [(0,0), (0,0), (0,0)],
  [(0,(-1/8)), (0,(-3/8)), (0,(-3/8)), (0,(-1/8))],
  [((-3/16),0), ((-3/8),0), (0,0), ((3/8),0), ((3/16),0)],
  [(0,(7/32)), (0,(11/32)), (0,(-1/16)), (0,(-1/16)), (0,(11/32)), (0,(7/32))],
  [((9/64),0), ((1/8),0), ((-11/64),0), (0,0), ((11/64),0), ((-1/8),0), ((-9/64),0)]
]
def expCert4 : Poly := [
  [(0,0)],
  [(0,0), (0,0)],
  [(0,0), (0,0), (0,0)],
  [(0,0), (0,0), (0,0), (0,0)],
  [((1/16),0), ((1/4),0), ((3/8),0), ((1/4),0), ((1/16),0)],
  [(0,(-1/8)), (0,(-3/8)), (0,(-1/4)), (0,(1/4)), (0,(3/8)), (0,(1/8))],
  [((-17/96),0), ((-7/16),0), ((-5/32),0), ((5/24),0), ((-5/32),0), ((-7/16),0), ((-17/96),0)]
]
def expCert5 : Poly := [
  [(0,0)],
  [(0,0), (0,0)],
  [(0,0), (0,0), (0,0)],
  [(0,0), (0,0), (0,0), (0,0)],
  [(0,0), (0,0), (0,0), (0,0), (0,0)],
  [(0,(1/32)), (0,(5/32)), (0,(5/16)), (0,(5/16)), (0,(5/32)), (0,(1/32))],
  [((5/64),0), ((5/16),0), ((25/64),0), (0,0), ((-25/64),0), ((-5/16),0), ((-5/64),0)]
]
def expCert6 : Poly := [
  [(0,0)],
  [(0,0), (0,0)],
  [(0,0), (0,0), (0,0)],
  [(0,0), (0,0), (0,0), (0,0)],
  [(0,0), (0,0), (0,0), (0,0), (0,0)],
  [(0,0), (0,0), (0,0), (0,0), (0,0), (0,0)],
  [((-1/64),0), ((-3/32),0), ((-15/64),0), ((-5/16),0), ((-15/64),0), ((-3/32),0), ((-1/64),0)]
]
def zCert : Poly := [
  [(1,0)],
  [(0,(1/2)), (0,(-1/38))],
  [((-1/152),0), ((-1/4),0), ((177/2888),0)],
  [(0,(59/5776)), (0,(1/16)), (0,(3/304)), (0,(-37865/768208))],
  [((83303/6145664),0), ((-1/608),0), ((-3/64),0), ((-295/11552),0), ((-6679/877952),0)],
  [(0,(86827/166810880)), (0,(-649/92416)), (0,(3/128)), (0,(5/2432)), (0,(7573/646912)), (0,(-151020977/34863473920))],
  [((-60690673/418361687040),0), ((98449/122913280),0), ((33/19456),0), ((-5/256),0), ((-59/19456),0), ((714653/333621760),0), ((-36767525761/9394121518080),0)]
]
def wCert : Poly := [
  [(0,0)],
  [(0,(10/19)), (0,(-10/19))],
  [((15/361),0), ((-90/361),0), ((15/361),0)],
  [(0,(4320/48013)), (0,(-530/6859)), (0,(530/6859)), (0,(-4320/48013))],
  [((-930/48013),0), ((-28430/912247),0), ((4500/130321),0), ((-28430/912247),0), ((-930/48013),0)],
  [(0,(325460/190659623)), (0,(-44790/912247)), (0,(-190370/17332693)), (0,(190370/17332693)), (0,(44790/912247)), (0,(-325460/190659623))],
  [((-276022490/47092926881),0), ((17952810/3622532837),0), ((-5205/17332693),0), ((25664850/2305248169),0), ((-5205/17332693),0), ((17952810/3622532837),0), ((-276022490/47092926881),0)]
]
def wPowCert0 : Poly := [
  [(1,0)],
  [(0,0), (0,0)],
  [(0,0), (0,0), (0,0)],
  [(0,0), (0,0), (0,0), (0,0)],
  [(0,0), (0,0), (0,0), (0,0), (0,0)],
  [(0,0), (0,0), (0,0), (0,0), (0,0), (0,0)],
  [(0,0), (0,0), (0,0), (0,0), (0,0), (0,0), (0,0)]
]
def wPowCert1 : Poly := [
  [(0,0)],
  [(0,(10/19)), (0,(-10/19))],
  [((15/361),0), ((-90/361),0), ((15/361),0)],
  [(0,(4320/48013)), (0,(-530/6859)), (0,(530/6859)), (0,(-4320/48013))],
  [((-930/48013),0), ((-28430/912247),0), ((4500/130321),0), ((-28430/912247),0), ((-930/48013),0)],
  [(0,(325460/190659623)), (0,(-44790/912247)), (0,(-190370/17332693)), (0,(190370/17332693)), (0,(44790/912247)), (0,(-325460/190659623))],
  [((-276022490/47092926881),0), ((17952810/3622532837),0), ((-5205/17332693),0), ((25664850/2305248169),0), ((-5205/17332693),0), ((17952810/3622532837),0), ((-276022490/47092926881),0)]
]
def wPowCert2 : Poly := [
  [(0,0)],
  [(0,0), (0,0)],
  [((-100/361),0), ((200/361),0), ((-100/361),0)],
  [(0,(300/6859)), (0,(-2100/6859)), (0,(2100/6859)), (0,(-300/6859))],
  [((-84825/912247),0), ((141700/912247),0), ((-12650/130321),0), ((141700/912247),0), ((-84825/912247),0)],
  [(0,(-223800/17332693)), (0,(-1104100/17332693)), (0,(2107300/17332693)), (0,(-2107300/17332693)), (0,(1104100/17332693)), (0,(223800/17332693))],
  [((-291668500/25357729859),0), ((269707300/3622532837),0), ((-14226000/329321167),0), ((-40081200/2305248169),0), ((-14226000/329321167),0), ((269707300/3622532837),0), ((-291668500/25357729859),0)]
]
def wPowCert3 : Poly := [
  [(0,0)],
  [(0,0), (0,0)],
  [(0,0), (0,0), (0,0)],
  [(0,(-1000/6859)), (0,(3000/6859)), (0,(-3000/6859)), (0,(1000/6859))],
  [((-4500/130321),0), ((36000/130321),0), ((-63000/130321),0), ((36000/130321),0), ((-4500/130321),0)],
  [(0,(-1248750/17332693)), (0,(3090750/17332693)), (0,(-2272500/17332693)), (0,(2272500/17332693)), (0,(-3090750/17332693)), (0,(1248750/17332693))],
  [((1436625/329321167),0), ((28056750/329321167),0), ((-72512625/329321167),0), ((84526500/329321167),0), ((-72512625/329321167),0), ((28056750/329321167),0), ((1436625/329321167),0)]
]
def wPowCert4 : Poly := [
  [(0,0)],
  [(0,0), (0,0)],
  [(0,0), (0,0), (0,0)],
  [(0,0), (0,0), (0,0), (0,0)],
  [((10000/130321),0), ((-40000/130321),0), ((60000/130321),0), ((-40000/130321),0), ((10000/130321),0)],
  [(0,(-60000/2476099)), (0,(540000/2476099)), (0,(-1320000/2476099)), (0,(1320000/2476099)), (0,(-540000/2476099)), (0,(60000/2476099))],
  [((16335000/329321167),0), ((-53450000/329321167),0), ((51665000/329321167),0), ((-29100000/329321167),0), ((51665000/329321167),0), ((-53450000/329321167),0), ((16335000/329321167),0)]
]
def wPowCert5 : Poly := [
  [(0,0)],
  [(0,0), (0,0)],
  [(0,0), (0,0), (0,0)],
  [(0,0), (0,0), (0,0), (0,0)],
  [(0,0), (0,0), (0,0), (0,0), (0,0)],
  [(0,(100000/2476099)), (0,(-500000/2476099)), (0,(1000000/2476099)), (0,(-1000000/2476099)), (0,(500000/2476099)), (0,(-100000/2476099))],
  [((750000/47045881),0), ((-7500000/47045881),0), ((23250000/47045881),0), ((-33000000/47045881),0), ((23250000/47045881),0), ((-7500000/47045881),0), ((750000/47045881),0)]
]
def wPowCert6 : Poly := [
  [(0,0)],
  [(0,0), (0,0)],
  [(0,0), (0,0), (0,0)],
  [(0,0), (0,0), (0,0), (0,0)],
  [(0,0), (0,0), (0,0), (0,0), (0,0)],
  [(0,0), (0,0), (0,0), (0,0), (0,0), (0,0)],
  [((-1000000/47045881),0), ((6000000/47045881),0), ((-15000000/47045881),0), ((20000000/47045881),0), ((-15000000/47045881),0), ((6000000/47045881),0), ((-1000000/47045881),0)]
]
def totalCert : Poly := [
  [(1,0)],
  [(0,1), (0,-1)],
  [((-3/19),0), (0,0), ((-3/19),0)],
  [(0,(537/2527)), (0,(-8/19)), (0,(8/19)), (0,(-537/2527))],
  [((-5508/48013),0), ((160/2527),0), (0,0), ((160/2527),0), ((-5508/48013),0)],
  [(0,(-304352/50173585)), (0,(-1032/6859)), (0,(3904/48013)), (0,(-3904/48013)), (0,(1032/6859)), (0,(304352/50173585))],
  [((-1803958342/86750128465),0), ((3517908/50173585),0), ((-29346/912247),0), ((8376/6385729),0), ((-29346/912247),0), ((3517908/50173585),0), ((-1803958342/86750128465),0)]
]
theorem ih_checked : ih=ihCert := by decide +kernel
theorem exp_power_0 : powP ih 0=expCert0 := by
  decide +kernel
theorem exp_power_1 : powP ih 1=expCert1 := by
  rw [powP,exp_power_0,ih_checked]
  decide +kernel
theorem exp_power_2 : powP ih 2=expCert2 := by
  rw [powP,exp_power_1,ih_checked]
  decide +kernel
theorem exp_power_3 : powP ih 3=expCert3 := by
  rw [powP,exp_power_2,ih_checked]
  decide +kernel
theorem exp_power_4 : powP ih 4=expCert4 := by
  rw [powP,exp_power_3,ih_checked]
  decide +kernel
theorem exp_power_5 : powP ih 5=expCert5 := by
  rw [powP,exp_power_4,ih_checked]
  decide +kernel
theorem exp_power_6 : powP ih 6=expCert6 := by
  rw [powP,exp_power_5,ih_checked]
  decide +kernel
theorem exp_checked : expFourier ih=zCert := by
  simp only [expFourier,show List.range 7=[0,1,2,3,4,5,6] from rfl,List.map_cons,List.map_nil,List.foldl_cons,List.foldl_nil,exp_power_0,exp_power_1,exp_power_2,exp_power_3,exp_power_4,exp_power_5,exp_power_6]
  decide +kernel
theorem w_checked : W=wCert := by
  unfold W
  rw [exp_checked]
  decide +kernel
theorem w_power_0 : powP W 0=wPowCert0 := by
  decide +kernel
theorem w_power_1 : powP W 1=wPowCert1 := by
  rw [powP,w_power_0,w_checked]
  decide +kernel
theorem w_power_2 : powP W 2=wPowCert2 := by
  rw [powP,w_power_1,w_checked]
  decide +kernel
theorem w_power_3 : powP W 3=wPowCert3 := by
  rw [powP,w_power_2,w_checked]
  decide +kernel
theorem w_power_4 : powP W 4=wPowCert4 := by
  rw [powP,w_power_3,w_checked]
  decide +kernel
theorem w_power_5 : powP W 5=wPowCert5 := by
  rw [powP,w_power_4,w_checked]
  decide +kernel
theorem w_power_6 : powP W 6=wPowCert6 := by
  rw [powP,w_power_5,w_checked]
  decide +kernel
theorem total_checked : total=totalCert := by
  simp only [total,show List.range 7=[0,1,2,3,4,5,6] from rfl,List.map_cons,List.map_nil,List.foldl_cons,List.foldl_nil,w_power_0,w_power_1,w_power_2,w_power_3,w_power_4,w_power_5,w_power_6]
  decide +kernel
theorem sixth_order_coefficients : (List.range 7).map (constant total)=
    [(1,0),(0,0),(0,0),(0,0),(0,0),(0,0),(8376/6385729,0)] := by
  rw [total_checked]
  decide +kernel

theorem sixth_order_positive : 0<(constant total 6).1 := by
  rw [total_checked]
  decide +kernel
#print axioms quartic_J
#print axioms quartic_M
#print axioms quartic_Q
#print axioms determinant
#print axioms factorization
#print axioms factor_pos
#print axioms phase_sign
#print axioms Q_negative
#print axioms completed_square
#print axioms optimized_quartic_sign
#print axioms negative_definite
#print axioms quartic_positive_witness
#print axioms endpoint_quartic
#print axioms generate_coeff
#print axioms multiplication_recurrence
#print axioms conjugation_recurrence
#print axioms ih_checked
#print axioms exp_power_0
#print axioms exp_power_1
#print axioms exp_power_2
#print axioms exp_power_3
#print axioms exp_power_4
#print axioms exp_power_5
#print axioms exp_power_6
#print axioms exp_checked
#print axioms w_checked
#print axioms w_power_0
#print axioms w_power_1
#print axioms w_power_2
#print axioms w_power_3
#print axioms w_power_4
#print axioms w_power_5
#print axioms w_power_6
#print axioms total_checked
#print axioms sixth_order_coefficients
#print axioms sixth_order_positive
end MeanChordCritical

