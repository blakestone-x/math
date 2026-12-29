import Mathlib.Tactic
namespace ChenThresholdFormal

def disc (k n r : ℤ) : ℤ := 24*k*n+2*k^2-3*r^2

theorem discriminant_transfer (M k n r d h s : ℤ) :
    M ∣ disc (k+M*d) (n+M*h) (r+M*s)-disc k n r := by
  refine ⟨24*(k*h+d*n+M*d*h)+4*k*d+2*M*d^2-6*r*s-3*M*s^2,?_⟩
  unfold disc
  ring

theorem projection_transfer (M k n r d h s : ℤ) :
    M ∣ disc (k+M*d) (n+M*h) (r+M*s) ↔ M ∣ disc k n r := by
  have hd := discriminant_transfer M k n r d h s
  constructor
  · intro hdiv
    have he : disc (k+M*d) (n+M*h) (r+M*s) -
        (disc (k+M*d) (n+M*h) (r+M*s)-disc k n r)=disc k n r := by ring
    exact he ▸ dvd_sub hdiv hd
  · intro hdiv
    have he : (disc (k+M*d) (n+M*h) (r+M*s)-disc k n r)+disc k n r =
        disc (k+M*d) (n+M*h) (r+M*s) := by ring
    exact he ▸ dvd_add hd hdiv

theorem variance_identity (P r s : ℚ) (h : 2+P≠0) :
    6*r^2+12*P*s^2-12*(r+P*s)^2/(2+P) =
      6*P*(r-2*s)^2/(2+P) := by
  field_simp
  ring

theorem prime7_square_exclusion (x y : ZMod 7) (hx : x=3 ∨ x=5 ∨ x=6) :
    2*x+6*y^2≠0 := by
  have h : ∀ a b : ZMod 7, (a=3 ∨ a=5 ∨ a=6) → 2*a+6*b^2≠0 := by decide
  exact h x y hx

theorem integer_square_exclusion (x y : ℤ)
    (hx : x%7=3 ∨ x%7=5 ∨ x%7=6) :
    ¬(7:ℤ) ∣ 2*x+6*y^2 := by
  intro h
  have hz : ((2*x+6*y^2 : ℤ):ZMod 7)=0 :=
    (ZMod.intCast_zmod_eq_zero_iff_dvd _ 7).mpr h
  push_cast at hz
  apply prime7_square_exclusion (x:ZMod 7) (y:ZMod 7) _ hz
  have he : ((x%7:ℤ):ZMod 7)=(x:ZMod 7)  := ZMod.intCast_mod x 7
  rcases hx with h|h|h
  · left; rw [← he,h]; rfl
  · right; left; rw [← he,h]; rfl
  · right; right; rw [← he,h]; rfl

theorem high_threshold_obstruction (P k x y : ℤ) (hP : 7∣P) (hk : k=2+P)
    (hx : x%7=3 ∨ x%7=5 ∨ x%7=6) :
    ¬ (7:ℤ)∣ k*x+6*y^2 := by
  intro hd
  have hq : 7∣ P*x := dvd_mul_of_dvd_left hP _
  have he : 2*x+6*y^2=(k*x+6*y^2)-P*x := by rw [hk]; ring
  exact integer_square_exclusion x y hx (he ▸ dvd_sub hd hq)

theorem high_threshold_prime_power (P k x y : ℤ) (hP : 7∣P) (hPn : P≠0)
    (hk : k=2+P) (hx : x%7=3 ∨ x%7=5 ∨ x%7=6) :
    ¬ (7*P)∣P*(k*x+6*y^2) := by
  intro hd
  obtain ⟨z,hz⟩ := hd
  have he : k*x+6*y^2 = 7*z := by
    apply mul_left_cancel₀ hPn
    linear_combination hz
  exact high_threshold_obstruction P k x y hP hk hx ⟨z,he⟩

section TransferSums
variable {I J R : Type*} [CommSemiring R]
open Finset

theorem finite_projected_product (A : Finset I) (B : Finset J)
    (M k d : ℤ) (n r : I→ℤ) (h s : J→ℤ) (f : I→R) (g : J→R)
    (N C : ℤ) :
    (∑ i∈A, ∑ j∈B,
      if (M∣disc (k+M*d) (n i+M*h j) (r i+M*s j)) ∧
        n i+M*h j=N ∧ r i+M*s j=C then f i*g j else 0) =
    ∑ i∈A, ∑ j∈B,
      (if M∣disc k (n i) (r i) then f i else 0)*
        (if n i+M*h j=N ∧ r i+M*s j=C then g j else 0) := by
  apply Finset.sum_congr rfl
  intro i hi
  apply Finset.sum_congr rfl
  intro j hj
  simp only [projection_transfer M k (n i) (r i) d (h j) (s j)]
  by_cases h1 : M∣disc k (n i) (r i) <;> by_cases h2 : n i+M*h j=N ∧ r i+M*s j=C <;>
    simp [h1,h2]

theorem all_high_projected_zero (A : Finset I) (P k : ℤ)
    (hp : 7∣P) (hpn : P≠0) (hk : k=2+P)
    (x y : I→ℤ) (f : ℤ→R)
    (hSupport : ∀ e, f e≠0 → e%7=3 ∨ e%7=5 ∨ e%7=6) :
    (∑ i∈A, if (7*P)∣P*(k*x i+6*(y i)^2) then f (x i) else 0)=0 := by
  apply Finset.sum_eq_zero
  intro i hi
  by_cases hd : (7*P)∣P*(k*x i+6*(y i)^2)
  · rw [if_pos hd]
    by_contra hn
    exact high_threshold_prime_power P k (x i) (y i) hp hpn hk (hSupport _ hn) hd
  · rw [if_neg hd]
end TransferSums

section Extract
variable {R : Type*} [Zero R]
def extract (a : ℕ) (f : ℤ→R) : ℤ→R := fun n => f (7^a*n)
omit [Zero R] in
theorem extract_add (a b : ℕ) (f : ℤ→R) :
    extract (a+b) f=extract a (extract b f) := by
  funext n
  simp only [extract,pow_add]
  congr 1
  ring

omit [Zero R] in
theorem extract_period (f : ℤ→R) (h : extract 3 f=extract 1 f) :
    ∀ a : ℕ, extract (a+3) f=extract (a+1) f := by
  intro a
  rw [extract_add,extract_add,h]

omit [Zero R] in
theorem every_odd_extract (f : ℤ→R) (h : extract 3 f=extract 1 f) (m : ℕ) :
    extract (2*m+1) f=extract 1 f := by
  induction m with
  | zero => rfl
  | succ m ih =>
    rw [show 2*(m+1)+1=2*m+3 by omega,extract_period f h,ih]

omit [Zero R] in
theorem every_even_extract (f : ℤ→R) (h : extract 3 f=extract 1 f) (m : ℕ) :
    extract (2*m+2) f=extract 2 f := by
  induction m with
  | zero => rfl
  | succ m ih =>
    rw [show 2*(m+1)+2=(2*m+1)+3 by omega,extract_period f h]
    convert ih using 1

theorem all_positive_extract_nonzero (f : ℤ→R) (h : extract 3 f=extract 1 f)
    (h1 : extract 1 f≠0) (h2 : extract 2 f≠0) :
    ∀ a : ℕ, 0<a → extract a f≠0 := by
  intro a ha
  by_cases hp : a%2=0
  · have he : a=2*(a/2-1)+2 := by omega
    rw [he,every_even_extract f h]
    exact h2
  · have he : a=2*(a/2)+1 := by omega
    rw [he,every_odd_extract f h]
    exact h1
end Extract
section Seeds

def pent (N : Nat) : List (Nat×Int) :=
  ((List.range N).flatMap (fun i =>
    let k := i+1
    let sg : Int := if k%2=1 then 1 else -1
    [(k*(3*k-1)/2,sg),(k*(3*k+1)/2,sg)])).filter (fun p=>p.1≤N)

def pent94 : List (Nat×Int) := [(1,1),(2,1),(5,-1),(7,-1),(12,1),(15,1),(22,-1),(26,-1),
  (35,1),(40,1),(51,-1),(57,-1),(70,1),(77,1),(92,-1)]
theorem pent94_exact : pent94=pent 94 := by decide
def seedP : Array Int := #[1,1,2,3,5,0,4,1,1,2,0,0,0,3,2,1,0,3,0,0,4,1,1,2,0,5,0,0,1,1,4,3,5,0,4,1,1,0,3,0,0,0,2,2,2,3,5,0,0,2,1,4,0,0,0,0,3,2,2,3,5,0,4,2,2,2,3,5,0,4,3,2,4,6,5,0,0,2,2,4,3,5,0,0,3,3,6,6,3,0,1,3,3,4,3]
def seedP2 : Array Int := #[1,2,5,3,6,1,2,5,3,6,5,3,3,6,5,1,5,0,1,4,6,2,3,5,1,5,1,5,4,3,1,0,2,6,5,0,5,4,0,3,2,5,3,6,3,0,3,1,2,2,0,0,4,1,1,0,3,4,2,2,0,6,4,4,0,1,0,5,0,0,1,2,3,5,3,2,4,1,1,3,0,0,3,3,6,6,3,0,4,5,0,1,4,6,0]
def pVal (n : Nat) : Int := seedP[n]?.getD 0
def p2Val (n : Nat) : Int := seedP2[n]?.getD 0
def source (n : Nat) : Int := if n=0 then 1 else 0
def eulerStep (a b : Nat→Int) (n : Nat) : Int :=
  (a n+(pent94.map (fun (d,sg) => if d≤n then sg*b (n-d) else 0)).sum)%7

theorem table_p : (List.range 95).all (fun n=>pVal n==eulerStep source pVal n)=true := by decide
theorem table_p2 : (List.range 95).all (fun n=>p2Val n==eulerStep pVal p2Val n)=true := by decide
theorem positive_offsets : ∀ d∈pent94,0<d.1 := by
  intro d hd
  have h : pent94.all (fun x=>decide (0<x.1))=true := by decide
  exact of_decide_eq_true (List.all_eq_true.mp h d hd)

theorem euler_uniqueness (a b B : Nat→Int)
    (hb : ∀ n≤94,b n=eulerStep a b n)
    (hB : ∀ n≤94,B n=eulerStep a B n) :
    ∀ n≤94,b n=B n := by
  intro n
  induction n using Nat.strong_induction_on with
  | h n ih =>
    intro hn
    rw [hb n hn,hB n hn]
    have he : pent94.map (fun (d,sg) => if d≤n then sg*b (n-d) else 0) =
        pent94.map (fun (d,sg) => if d≤n then sg*B (n-d) else 0) := by
      apply List.map_congr_left
      rintro ⟨d,sg⟩ hd
      by_cases hdn : d≤n
      · simp only [if_pos hdn]
        have hp := positive_offsets _ hd
        rw [ih (n-d) (by omega) (by omega)]
      · simp [hdn]
    simp only [eulerStep,he]

theorem seedP_certified (b : Nat→Int) (hb : ∀ n≤94,b n=eulerStep source b n) :
    ∀ n≤94,b n=pVal n := by
  apply euler_uniqueness source b pVal hb
  intro n hn
  exact beq_iff_eq.mp (List.all_eq_true.mp table_p n (List.mem_range.mpr (by omega)))

theorem seedP2_certified (p q : Nat→Int)
    (hp : ∀ n≤94,p n=eulerStep source p n)
    (hq : ∀ n≤94,q n=eulerStep p q n) :
    ∀ n≤94,q n=p2Val n := by
  apply euler_uniqueness pVal q p2Val
  · intro n hn
    rw [hq n hn]
    unfold eulerStep
    rw [seedP_certified p hp n hn]
  · intro n hn
    exact beq_iff_eq.mp (List.all_eq_true.mp table_p2 n (List.mem_range.mpr (by omega)))

def seedCoeff (beta : Bool) (e : Int) : Int :=
  let off : Int := if beta then -2 else 4
  let j := ((e-off)/24).toNat
  if (e-off)%24≠0 ∨ e<off then 0 else
  if beta then
    (p2Val j+2*((List.range (j+1)).map (fun i =>
      if 0 < i ∧ i*i ≤ j then p2Val (j-i*i) else 0)).sum)%7
  else
    (2*((List.range (j+1)).map (fun i =>
      if i*(i+1) ≤ j then p2Val (j-i*(i+1)) else 0)).sum)%7
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem explicit_nonzero_seeds :
    seedCoeff false (7*4)≠0 ∧ seedCoeff false (49*4)≠0 ∧
      seedCoeff true (7*10)≠0 ∧ seedCoeff true (49*46)≠0 := by decide

def coeffFrom (q : Nat→Int) (beta : Bool) (e : Int) : Int :=
  let off : Int := if beta then -2 else 4
  let j := ((e-off)/24).toNat
  if (e-off)%24≠0 ∨ e<off then 0 else
  if beta then
    (q j+2*((List.range (j+1)).map (fun i =>
      if 0 < i ∧ i*i ≤ j then q (j-i*i) else 0)).sum)%7
  else
    (2*((List.range (j+1)).map (fun i =>
      if i*(i+1) ≤ j then q (j-i*(i+1)) else 0)).sum)%7

theorem coefficients_agree (q : Nat→Int) (h : ∀ j≤94,q j=p2Val j)
    (beta : Bool) (e : Int) (hcut : ((e-(if beta then -2 else 4))/24).toNat≤94) :
    coeffFrom q beta e=seedCoeff beta e := by
  let off : Int := if beta then -2 else 4
  let j := ((e-off)/24).toNat
  have hj : j≤94 := hcut
  unfold coeffFrom seedCoeff
  change (if (e-off)%24≠0 ∨ e<off then 0 else
    if beta then (q j+2*((List.range (j+1)).map (fun i =>
      if 0 < i ∧ i*i≤j then q (j-i*i) else 0)).sum)%7
    else (2*((List.range (j+1)).map (fun i =>
      if i*(i+1)≤j then q (j-i*(i+1)) else 0)).sum)%7) = _
  by_cases hb : (e-off)%24≠0 ∨ e<off
  · simp only [if_pos hb,off]
  · rw [if_neg hb]
    have hm : ((e-(if beta then -2 else 4))%24≠0 ∨ e<(if beta then -2 else 4)) = False := by
      exact eq_false hb
    simp only [hm,if_false]
    change (if beta then (q j+2*((List.range (j+1)).map (fun i =>
      if 0 < i ∧ i*i≤j then q (j-i*i) else 0)).sum)%7
      else (2*((List.range (j+1)).map (fun i =>
      if i*(i+1)≤j then q (j-i*(i+1)) else 0)).sum)%7) =
      (if beta then (p2Val j+2*((List.range (j+1)).map (fun i =>
      if 0 < i ∧ i*i≤j then p2Val (j-i*i) else 0)).sum)%7
      else (2*((List.range (j+1)).map (fun i =>
      if i*(i+1)≤j then p2Val (j-i*(i+1)) else 0)).sum)%7)
    have he1 : (List.range (j+1)).map (fun i=>if 0 < i ∧ i*i≤j then q (j-i*i) else 0) =
        (List.range (j+1)).map (fun i=>if 0 < i ∧ i*i≤j then p2Val (j-i*i) else 0) := by
      apply List.map_congr_left
      intro i hi
      rw [h _ (le_trans (Nat.sub_le _ _) hj)]
    have he2 : (List.range (j+1)).map (fun i=>if i*(i+1)≤j then q (j-i*(i+1)) else 0) =
        (List.range (j+1)).map (fun i=>if i*(i+1)≤j then p2Val (j-i*(i+1)) else 0) := by
      apply List.map_congr_left
      intro i hi
      rw [h _ (le_trans (Nat.sub_le _ _) hj)]
    rw [he1,he2,h j hj]

theorem actual_seed_nonzero (p q : Nat→Int)
    (hp : ∀ n≤94,p n=eulerStep source p n)
    (hq : ∀ n≤94,q n=eulerStep p q n) :
    coeffFrom q false (7*4)≠0 ∧ coeffFrom q false (49*4)≠0 ∧
      coeffFrom q true (7*10)≠0 ∧ coeffFrom q true (49*46)≠0 := by
  have h := seedP2_certified p q hp hq
  rw [coefficients_agree q h false (7*4) (by decide),coefficients_agree q h false (49*4) (by decide),
    coefficients_agree q h true (7*10) (by decide),coefficients_agree q h true (49*46) (by decide)]
  exact explicit_nonzero_seeds

theorem lower_extractions_nonzero (p q : Nat→Int)
    (hp : ∀ n≤94,p n=eulerStep source p n)
    (hq : ∀ n≤94,q n=eulerStep p q n) (beta : Bool)
    (hcycle : extract 3 (coeffFrom q beta)=extract 1 (coeffFrom q beta)) :
    ∀ a : Nat, 0<a → extract a (coeffFrom q beta)≠0 := by
  have hs := actual_seed_nonzero p q hp hq
  apply all_positive_extract_nonzero _ hcycle
  · intro h
    cases beta
    · have hz := congrFun h 4
      exact hs.1 hz
    · have hz := congrFun h 10
      exact hs.2.2.1 hz
  · intro h
    cases beta
    · have hz := congrFun h 4
      exact hs.2.1 hz
    · have hz := congrFun h 46
      exact hs.2.2.2 hz

end Seeds
end ChenThresholdFormal
#print axioms ChenThresholdFormal.discriminant_transfer
#print axioms ChenThresholdFormal.projection_transfer
#print axioms ChenThresholdFormal.variance_identity
#print axioms ChenThresholdFormal.prime7_square_exclusion
#print axioms ChenThresholdFormal.integer_square_exclusion
#print axioms ChenThresholdFormal.high_threshold_obstruction
#print axioms ChenThresholdFormal.high_threshold_prime_power
#print axioms ChenThresholdFormal.finite_projected_product
#print axioms ChenThresholdFormal.all_high_projected_zero
#print axioms ChenThresholdFormal.extract_add
#print axioms ChenThresholdFormal.extract_period
#print axioms ChenThresholdFormal.every_odd_extract
#print axioms ChenThresholdFormal.every_even_extract
#print axioms ChenThresholdFormal.all_positive_extract_nonzero
#print axioms ChenThresholdFormal.pent94_exact
#print axioms ChenThresholdFormal.table_p
#print axioms ChenThresholdFormal.table_p2
#print axioms ChenThresholdFormal.positive_offsets
#print axioms ChenThresholdFormal.euler_uniqueness
#print axioms ChenThresholdFormal.seedP_certified
#print axioms ChenThresholdFormal.seedP2_certified
#print axioms ChenThresholdFormal.explicit_nonzero_seeds
#print axioms ChenThresholdFormal.coefficients_agree
#print axioms ChenThresholdFormal.actual_seed_nonzero
#print axioms ChenThresholdFormal.lower_extractions_nonzero
