import Algebra
set_option maxHeartbeats 3000000
set_option maxRecDepth 4096
namespace Fenn
noncomputable section
def re3 (a b : ℝ) := a^3-3*a*b^2
def im3 (a b : ℝ) := 3*a^2*b-b^3
def re6 (a b : ℝ) := a^6-15*a^4*b^2+15*a^2*b^4-b^6
def im6 (a b : ℝ) := 6*a^5*b-20*a^3*b^3+6*a*b^5
def re12 (a b : ℝ) := a^12-66*a^10*b^2+495*a^8*b^4-924*a^6*b^6+495*a^4*b^8-66*a^2*b^10+b^12
def im12 (a b : ℝ) := 12*a^11*b-220*a^9*b^3+792*a^7*b^5-792*a^5*b^7+220*a^3*b^9-12*a*b^11
def gFrame (P Q a b : ℝ) := P*re3 a b-Q*im3 a b
def hFrame (L M a b : ℝ) := (3/2)*(L*re6 a b-M*im6 a b) + ((a^2+b^2-1)/2)*(M*re6 a b+L*im6 a b)
def kFrame (L M N T a b : ℝ) :=
  (225*(L*re6 a b-M*im6 a b)+3*(M*re6 a b+L*im6 a b)+
    99*(N*re12 a b-T*im12 a b)-(T*re12 a b+N*im12 a b))/8

def gDiff (P Q a b t : ℝ) := (gFrame P Q (1+t*a) (t*b) - gFrame P Q (-1+t*a) (t*b))/2
def gAvg (P Q a b t : ℝ) := (gFrame P Q (1+t*a) (t*b) + gFrame P Q (-1+t*a) (t*b))/2
def hDiff (L M a b t : ℝ) := (hFrame L M (1+t*a) (t*b) - hFrame L M (-1+t*a) (t*b))/2
def hAvg (L M a b t : ℝ) := (hFrame L M (1+t*a) (t*b) + hFrame L M (-1+t*a) (t*b))/2
def kDiffLocal (L M N T a b t : ℝ) := (kFrame L M N T (1+t*a) (t*b) - kFrame L M N T (-1+t*a) (t*b))/2
def kAvg (L M N T a b t : ℝ) := (kFrame L M N T (1+t*a) (t*b) + kFrame L M N T (-1+t*a) (t*b))/2

theorem gDiff_exact (P Q a b t : ℝ) : gDiff P Q a b t=P+t^2*g2 P Q a b/2 := by
  unfold gDiff gFrame g2 re3 im3
  ring

theorem gAvg_exact (P Q a b t : ℝ) : gAvg P Q a b t=t*g1 P Q a b+t^3*g3 P Q a b := by
  unfold gAvg gFrame g1 g3 re3 im3
  ring

def hDiffRem (L M a b t : ℝ) :=
  30*a^3*L+
  -90*a*b^2*L+
  9*t^2*a^5*L+
  -90*t^2*a^3*b^2*L+
  45*t^2*a*b^4*L+
  -90*a^2*b*M+
  30*b^3*M+
  -45*t^2*a^4*b*M+
  90*t^2*a^2*b^3*M+
  -9*t^2*b^5*M+
  18*a^3*M+
  -12*a*b^2*M+
  25*t^2*a^5*M+
  -110*t^2*a^3*b^2*M+
  -15*t^2*a*b^4*M+
  4*t^4*a^7*M+
  -42*t^4*a^5*b^2*M+
  14*t^4*a*b^6*M+
  33*a^2*b*L+
  90*t^2*a^4*b*L+
  -40*t^2*a^2*b^3*L+
  21*t^4*a^6*b*L+
  -35*t^4*a^4*b^3*L+
  -21*t^4*a^2*b^5*L+
  3*b^3*L+
  -10*t^2*b^5*L+
  3*t^4*b^7*L

theorem hDiff_exact (L M a b t : ℝ) : hDiff L M a b t=t*h1 L M a b+t^3*hDiffRem L M a b t := by
  unfold hDiff hFrame h1 re6 im6 hDiffRem
  ring

def hAvgRem (L M a b t : ℝ) :=
  (45/2)*a^4*L+
  -135*a^2*b^2*L+
  (45/2)*b^4*L+
  (3/2)*t^2*a^6*L+
  (-45/2)*t^2*a^4*b^2*L+
  (45/2)*t^2*a^2*b^4*L+
  (-3/2)*t^2*b^6*L+
  -90*a^3*b*M+
  90*a*b^3*M+
  -9*t^2*a^5*b*M+
  30*t^2*a^3*b^3*M+
  -9*t^2*a*b^5*M+
  (55/2)*a^4*M+
  -60*a^2*b^2*M+
  (27/2)*t^2*a^6*M+
  (-195/2)*t^2*a^4*b^2*M+
  (-15/2)*t^2*a^2*b^4*M+
  75*a^3*b*L+
  -5*a*b^3*L+
  60*t^2*a^5*b*L+
  -60*t^2*a^3*b^3*L+
  -24*t^2*a*b^5*L+
  (1/2)*t^4*a^8*M+
  -7*t^4*a^6*b^2*M+
  7*t^4*a^2*b^6*M+
  3*t^4*a^7*b*L+
  -7*t^4*a^5*b^3*L+
  -7*t^4*a^3*b^5*L+
  (-15/2)*b^4*M+
  (15/2)*t^2*b^6*M+
  (-1/2)*t^4*b^8*M+
  3*t^4*a*b^7*L

theorem hAvg_exact (L M a b t : ℝ) : hAvg L M a b t=(3/2)*L+t^2*h2 L M a b/2+t^4*hAvgRem L M a b t := by
  unfold hAvg hFrame h2 re6 im6 hAvgRem
  ring

def re6DiffRem (a b t : ℝ) :=
  6*a+
  20*t^2*a^3+
  -60*t^2*a*b^2+
  6*t^4*a^5+
  -60*t^4*a^3*b^2+
  30*t^4*a*b^4
theorem re6Diff_exact (a b t : ℝ) : (re6 (1+t*a) (t*b) - re6 (-1+t*a) (t*b))/2 = 0+t^1*re6DiffRem a b t := by
  unfold re6 re6DiffRem
  ring

def re6AvgRem (a b t : ℝ) :=
  15*a^2+
  -15*b^2+
  15*t^2*a^4+
  -90*t^2*a^2*b^2+
  15*t^2*b^4+
  1*t^4*a^6+
  -15*t^4*a^4*b^2+
  15*t^4*a^2*b^4+
  -1*t^4*b^6
theorem re6Avg_exact (a b t : ℝ) : (re6 (1+t*a) (t*b) + re6 (-1+t*a) (t*b))/2 = 1+t^2*re6AvgRem a b t := by
  unfold re6 re6AvgRem
  ring

def im6DiffRem (a b t : ℝ) :=
  6*b+
  60*t^2*a^2*b+
  -20*t^2*b^3+
  30*t^4*a^4*b+
  -60*t^4*a^2*b^3+
  6*t^4*b^5
theorem im6Diff_exact (a b t : ℝ) : (im6 (1+t*a) (t*b) - im6 (-1+t*a) (t*b))/2 = 0+t^1*im6DiffRem a b t := by
  unfold im6 im6DiffRem
  ring

def im6AvgRem (a b t : ℝ) :=
  30*a*b+
  60*t^2*a^3*b+
  -60*t^2*a*b^3+
  6*t^4*a^5*b+
  -20*t^4*a^3*b^3+
  6*t^4*a*b^5
theorem im6Avg_exact (a b t : ℝ) : (im6 (1+t*a) (t*b) + im6 (-1+t*a) (t*b))/2 = 0+t^2*im6AvgRem a b t := by
  unfold im6 im6AvgRem
  ring

def re12DiffRem (a b t : ℝ) :=
  12*a+
  220*t^2*a^3+
  -660*t^2*a*b^2+
  792*t^4*a^5+
  -7920*t^4*a^3*b^2+
  3960*t^4*a*b^4+
  792*t^6*a^7+
  -16632*t^6*a^5*b^2+
  27720*t^6*a^3*b^4+
  -5544*t^6*a*b^6+
  220*t^8*a^9+
  -7920*t^8*a^7*b^2+
  27720*t^8*a^5*b^4+
  -18480*t^8*a^3*b^6+
  1980*t^8*a*b^8+
  12*t^10*a^11+
  -660*t^10*a^9*b^2+
  3960*t^10*a^7*b^4+
  -5544*t^10*a^5*b^6+
  1980*t^10*a^3*b^8+
  -132*t^10*a*b^10
theorem re12Diff_exact (a b t : ℝ) : (re12 (1+t*a) (t*b) - re12 (-1+t*a) (t*b))/2 = 0+t^1*re12DiffRem a b t := by
  unfold re12 re12DiffRem
  ring

def re12AvgRem (a b t : ℝ) :=
  66*a^2+
  -66*b^2+
  495*t^2*a^4+
  -2970*t^2*a^2*b^2+
  495*t^2*b^4+
  924*t^4*a^6+
  -13860*t^4*a^4*b^2+
  13860*t^4*a^2*b^4+
  -924*t^4*b^6+
  495*t^6*a^8+
  -13860*t^6*a^6*b^2+
  34650*t^6*a^4*b^4+
  -13860*t^6*a^2*b^6+
  495*t^6*b^8+
  66*t^8*a^10+
  -2970*t^8*a^8*b^2+
  13860*t^8*a^6*b^4+
  -13860*t^8*a^4*b^6+
  2970*t^8*a^2*b^8+
  -66*t^8*b^10+
  1*t^10*a^12+
  -66*t^10*a^10*b^2+
  495*t^10*a^8*b^4+
  -924*t^10*a^6*b^6+
  495*t^10*a^4*b^8+
  -66*t^10*a^2*b^10+
  1*t^10*b^12
theorem re12Avg_exact (a b t : ℝ) : (re12 (1+t*a) (t*b) + re12 (-1+t*a) (t*b))/2 = 1+t^2*re12AvgRem a b t := by
  unfold re12 re12AvgRem
  ring

def im12DiffRem (a b t : ℝ) :=
  12*b+
  660*t^2*a^2*b+
  -220*t^2*b^3+
  3960*t^4*a^4*b+
  -7920*t^4*a^2*b^3+
  792*t^4*b^5+
  5544*t^6*a^6*b+
  -27720*t^6*a^4*b^3+
  16632*t^6*a^2*b^5+
  -792*t^6*b^7+
  1980*t^8*a^8*b+
  -18480*t^8*a^6*b^3+
  27720*t^8*a^4*b^5+
  -7920*t^8*a^2*b^7+
  220*t^8*b^9+
  132*t^10*a^10*b+
  -1980*t^10*a^8*b^3+
  5544*t^10*a^6*b^5+
  -3960*t^10*a^4*b^7+
  660*t^10*a^2*b^9+
  -12*t^10*b^11
theorem im12Diff_exact (a b t : ℝ) : (im12 (1+t*a) (t*b) - im12 (-1+t*a) (t*b))/2 = 0+t^1*im12DiffRem a b t := by
  unfold im12 im12DiffRem
  ring

def im12AvgRem (a b t : ℝ) :=
  132*a*b+
  1980*t^2*a^3*b+
  -1980*t^2*a*b^3+
  5544*t^4*a^5*b+
  -18480*t^4*a^3*b^3+
  5544*t^4*a*b^5+
  3960*t^6*a^7*b+
  -27720*t^6*a^5*b^3+
  27720*t^6*a^3*b^5+
  -3960*t^6*a*b^7+
  660*t^8*a^9*b+
  -7920*t^8*a^7*b^3+
  16632*t^8*a^5*b^5+
  -7920*t^8*a^3*b^7+
  660*t^8*a*b^9+
  12*t^10*a^11*b+
  -220*t^10*a^9*b^3+
  792*t^10*a^7*b^5+
  -792*t^10*a^5*b^7+
  220*t^10*a^3*b^9+
  -12*t^10*a*b^11
theorem im12Avg_exact (a b t : ℝ) : (im12 (1+t*a) (t*b) + im12 (-1+t*a) (t*b))/2 = 0+t^2*im12AvgRem a b t := by
  unfold im12 im12AvgRem
  ring

def kDiffLocalRem (L M N T a b t : ℝ) :=
    (225*(L*re6DiffRem a b t-M*im6DiffRem a b t)+3*(M*re6DiffRem a b t+L*im6DiffRem a b t)+
     99*(N*re12DiffRem a b t-T*im12DiffRem a b t)-(T*re12DiffRem a b t+N*im12DiffRem a b t))/8
theorem kDiffLocal_exact (L M N T a b t : ℝ) : kDiffLocal L M N T a b t=0+t^1*kDiffLocalRem L M N T a b t := by
  unfold kDiffLocal kFrame kDiffLocalRem 
  have h1 := re6Diff_exact a b t
  have h2 := im6Diff_exact a b t
  have h3 := re12Diff_exact a b t
  have h4 := im12Diff_exact a b t
  linear_combination ((225*L+3*M)/8)*h1+((-225*M+3*L)/8)*h2+((99*N-T)/8)*h3+((-99*T-N)/8)*h4

def kAvgRem (L M N T a b t : ℝ) :=
    (225*(L*re6AvgRem a b t-M*im6AvgRem a b t)+3*(M*re6AvgRem a b t+L*im6AvgRem a b t)+
     99*(N*re12AvgRem a b t-T*im12AvgRem a b t)-(T*re12AvgRem a b t+N*im12AvgRem a b t))/8
theorem kAvg_exact (L M N T a b t : ℝ) : kAvg L M N T a b t=kCircle L M N T+t^2*kAvgRem L M N T a b t := by
  unfold kAvg kFrame kAvgRem kCircle
  have h1 := re6Avg_exact a b t
  have h2 := im6Avg_exact a b t
  have h3 := re12Avg_exact a b t
  have h4 := im12Avg_exact a b t
  linear_combination ((225*L+3*M)/8)*h1+((-225*M+3*L)/8)*h2+((99*N-T)/8)*h3+((-99*T-N)/8)*h4

open Topology
variable {Z : Type*} [TopologicalSpace Z]
@[fun_prop] theorem continuous_hDiffRem {L M a b t : Z→ℝ} (hL : Continuous L) (hM : Continuous M) (ha : Continuous a) (hb : Continuous b) (ht : Continuous t) :
    Continuous (fun z => hDiffRem (L z) (M z) (a z) (b z) (t z)) := by
  unfold hDiffRem
  fun_prop

@[fun_prop] theorem continuous_hAvgRem {L M a b t : Z→ℝ} (hL : Continuous L) (hM : Continuous M) (ha : Continuous a) (hb : Continuous b) (ht : Continuous t) :
    Continuous (fun z => hAvgRem (L z) (M z) (a z) (b z) (t z)) := by
  unfold hAvgRem
  fun_prop

@[fun_prop] theorem continuous_re6DiffRem {a b t : Z→ℝ} (ha : Continuous a) (hb : Continuous b) (ht : Continuous t) :
    Continuous (fun z => re6DiffRem (a z) (b z) (t z)) := by
  unfold re6DiffRem
  fun_prop

@[fun_prop] theorem continuous_im6DiffRem {a b t : Z→ℝ} (ha : Continuous a) (hb : Continuous b) (ht : Continuous t) :
    Continuous (fun z => im6DiffRem (a z) (b z) (t z)) := by
  unfold im6DiffRem
  fun_prop

@[fun_prop] theorem continuous_re6AvgRem {a b t : Z→ℝ} (ha : Continuous a) (hb : Continuous b) (ht : Continuous t) :
    Continuous (fun z => re6AvgRem (a z) (b z) (t z)) := by
  unfold re6AvgRem
  fun_prop

@[fun_prop] theorem continuous_im6AvgRem {a b t : Z→ℝ} (ha : Continuous a) (hb : Continuous b) (ht : Continuous t) :
    Continuous (fun z => im6AvgRem (a z) (b z) (t z)) := by
  unfold im6AvgRem
  fun_prop

@[fun_prop] theorem continuous_re12DiffRem {a b t : Z→ℝ} (ha : Continuous a) (hb : Continuous b) (ht : Continuous t) :
    Continuous (fun z => re12DiffRem (a z) (b z) (t z)) := by
  unfold re12DiffRem
  fun_prop

@[fun_prop] theorem continuous_im12DiffRem {a b t : Z→ℝ} (ha : Continuous a) (hb : Continuous b) (ht : Continuous t) :
    Continuous (fun z => im12DiffRem (a z) (b z) (t z)) := by
  unfold im12DiffRem
  fun_prop

@[fun_prop] theorem continuous_re12AvgRem {a b t : Z→ℝ} (ha : Continuous a) (hb : Continuous b) (ht : Continuous t) :
    Continuous (fun z => re12AvgRem (a z) (b z) (t z)) := by
  unfold re12AvgRem
  fun_prop

@[fun_prop] theorem continuous_im12AvgRem {a b t : Z→ℝ} (ha : Continuous a) (hb : Continuous b) (ht : Continuous t) :
    Continuous (fun z => im12AvgRem (a z) (b z) (t z)) := by
  unfold im12AvgRem
  fun_prop

@[fun_prop] theorem continuous_kDiffLocalRem {L M N T a b t : Z→ℝ} (hL : Continuous L) (hM : Continuous M) (hN : Continuous N) (hT : Continuous T) (ha : Continuous a) (hb : Continuous b) (ht : Continuous t) :
    Continuous (fun z => kDiffLocalRem (L z) (M z) (N z) (T z) (a z) (b z) (t z)) := by
  unfold kDiffLocalRem
  fun_prop

@[fun_prop] theorem continuous_kAvgRem {L M N T a b t : Z→ℝ} (hL : Continuous L) (hM : Continuous M) (hN : Continuous N) (hT : Continuous T) (ha : Continuous a) (hb : Continuous b) (ht : Continuous t) :
    Continuous (fun z => kAvgRem (L z) (M z) (N z) (T z) (a z) (b z) (t z)) := by
  unfold kAvgRem
  fun_prop


end
end Fenn

#print axioms Fenn.re3
#print axioms Fenn.im3
#print axioms Fenn.re6
#print axioms Fenn.im6
#print axioms Fenn.re12
#print axioms Fenn.im12
#print axioms Fenn.gFrame
#print axioms Fenn.hFrame
#print axioms Fenn.kFrame
#print axioms Fenn.gDiff
#print axioms Fenn.gAvg
#print axioms Fenn.hDiff
#print axioms Fenn.hAvg
#print axioms Fenn.kDiffLocal
#print axioms Fenn.kAvg
#print axioms Fenn.gDiff_exact
#print axioms Fenn.gAvg_exact
#print axioms Fenn.hDiffRem
#print axioms Fenn.hDiff_exact
#print axioms Fenn.hAvgRem
#print axioms Fenn.hAvg_exact
#print axioms Fenn.re6DiffRem
#print axioms Fenn.re6Diff_exact
#print axioms Fenn.re6AvgRem
#print axioms Fenn.re6Avg_exact
#print axioms Fenn.im6DiffRem
#print axioms Fenn.im6Diff_exact
#print axioms Fenn.im6AvgRem
#print axioms Fenn.im6Avg_exact
#print axioms Fenn.re12DiffRem
#print axioms Fenn.re12Diff_exact
#print axioms Fenn.re12AvgRem
#print axioms Fenn.re12Avg_exact
#print axioms Fenn.im12DiffRem
#print axioms Fenn.im12Diff_exact
#print axioms Fenn.im12AvgRem
#print axioms Fenn.im12Avg_exact
#print axioms Fenn.kDiffLocalRem
#print axioms Fenn.kDiffLocal_exact
#print axioms Fenn.kAvgRem
#print axioms Fenn.kAvg_exact
#print axioms Fenn.continuous_hDiffRem
#print axioms Fenn.continuous_hAvgRem
#print axioms Fenn.continuous_re6DiffRem
#print axioms Fenn.continuous_im6DiffRem
#print axioms Fenn.continuous_re6AvgRem
#print axioms Fenn.continuous_im6AvgRem
#print axioms Fenn.continuous_re12DiffRem
#print axioms Fenn.continuous_im12DiffRem
#print axioms Fenn.continuous_re12AvgRem
#print axioms Fenn.continuous_im12AvgRem
#print axioms Fenn.continuous_kDiffLocalRem
#print axioms Fenn.continuous_kAvgRem
