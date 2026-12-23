import Costs
import Diameter
import Mathlib.Analysis.Real.Sqrt

/-! A single fixed frame and a single arithmetic progression of H
suffice for all large degrees, for each coefficient below 99/1024. -/
namespace Twin
set_option maxHeartbeats 1600000

private theorem chooseK (a b : ℕ) (ha : 1024*a < 99*b) :
    ∃ K : ℕ, 1 ≤ K ∧ 1024*a*(16*K+9)^9 < 99*b*(16*K)^9 := by
  obtain ⟨v,hv⟩ := powerError 9 8
  let K := 1024*a*v+1
  have p : 1024*a*v < 16*K := by unfold K;omega
  refine ⟨K,by unfold K;omega,?_⟩
  calc
    _ ≤ 1024*a*((16*K)^9+v*(16*K)^8) := Nat.mul_le_mul_left _ (hv _ (by omega))
    _ = 1024*a*(16*K)^9+1024*a*v*(16*K)^8 := by ring
    _ < 1024*a*(16*K)^9+16*K*(16*K)^8 := Nat.add_lt_add_left
      (Nat.mul_lt_mul_of_pos_right p (Nat.pow_pos (by omega))) _
    _ = (1024*a+1)*(16*K)^9 := by ring
    _ ≤ _ := Nat.mul_le_mul_right _ ha

def volume (K x Q : ℕ) := 198*K^2*(16*K)^7*x^6*Q^3

private theorem ratio {K x Q a b : ℕ} (hx : 0 < x) (hq : 0 < Q)
    (ha : 1024*a*(16*K+9)^9 < 99*b*(16*K)^9) :
    a*(2*budget (16*K) x Q+1)^3 < b*volume K x Q := by
  have h : 2*budget (16*K) x Q+1 ≤ 2*(16*K+9)^3*x^2*Q := by
    have h₁ : 2*(16*K+8)^3+1 ≤ 2*(16*K+9)^3 := by
      have : (16*K+8)^3 < (16*K+9)^3 := Nat.pow_lt_pow_left (by omega) (by decide)
      omega
    have h₂ := Nat.mul_le_mul_right Q (Nat.mul_le_mul_right (x^2) h₁)
    rw [add_mul,add_mul,one_mul] at h₂
    have : 0 < x^2*Q := by positivity
    unfold budget
    rw [← mul_assoc,← mul_assoc]
    omega
  have up : 8*a*(16*K+9)^9 < b*(198*K^2*(16*K)^7) := by
    have e : 99*b*(16*K)^9 = 128*(b*(198*K^2*(16*K)^7)) := by ring
    rw [e,show 1024*a*(16*K+9)^9=128*(8*a*(16*K+9)^9) by ring] at ha
    exact Nat.lt_of_mul_lt_mul_left ha
  calc
    _ ≤ a*(2*(16*K+9)^3*x^2*Q)^3 := Nat.mul_le_mul_left _ (Nat.pow_le_pow_left h _)
    _ = 8*a*(16*K+9)^9*(x^6*Q^3) := by
      rw [mul_pow, mul_pow,mul_pow, ← pow_mul, ← pow_mul]
      ring
    _ < b*(198*K^2*(16*K)^7)*(x^6*Q^3) :=
      Nat.mul_lt_mul_of_pos_right up (by positivity)
    _ = _ := by unfold volume;ring

private theorem cover (B A M P T a b : ℕ) (hB : 0 < B) (hA : 0 < A)
    (hM : 0 < M) (hP : 0 < P) (gap : a*(B+1)^3 < b*A) :
    ∃ D₀ : ℕ, ∀ D ≥ D₀, ∃ n H : ℕ, H=M+P*(1+M*n) ∧ T ≤ H ∧
      B*H+1 < D ∧ (D+1)^2 < A*H^3 ∧ a*D^3 < b*(A*H^3) := by
  let base := B*(M+P)+2
  let step := B*(P*M)
  let L := T+step+2+(B+2)^2
  have h : 0 < step := by unfold step;positivity
  refine ⟨base+step*L,fun D hD => ?_⟩
  let n := (D-base)/step
  let H := M+P*(1+M*n)
  have big : L ≤ n := (Nat.le_div_iff_mul_le h).mpr (by rw [mul_comm];omega)
  have hn : n ≤ H := by
    have j : n ≤ M*n := Nat.le_mul_of_pos_left _ hM
    have i : 1+M*n ≤ P*(1+M*n) := Nat.le_mul_of_pos_left _ hP
    unfold H;omega
  unfold L at big
  have l : step*n ≤ D-base := Nat.mul_div_le _ _
  have u : D-base < step*(n+1) := Nat.lt_mul_div_succ _ h
  rw [mul_add,mul_one] at u
  have eq : B*H+2=base+step*n := by unfold H base step;ring
  have upper : D ≤ (B+1)*H := by rw [add_mul,one_mul];omega
  have hp : 0 < H := by omega
  refine ⟨n,H,rfl,by omega,by omega,?_,?_⟩
  · calc
      _ ≤ ((B+2)*H)^2 := Nat.pow_le_pow_left
        (by rw [add_mul,one_mul] at upper;rw [add_mul];omega) _
      _ = (B+2)^2*H^2 := mul_pow _ _ _
      _ < H*H^2 := Nat.mul_lt_mul_of_pos_right (by omega) (Nat.pow_pos hp)
      _ = H^3 := by ring
      _ ≤ _ := Nat.le_mul_of_pos_left _ hA
  · calc
      _ ≤ a*((B+1)*H)^3 := Nat.mul_le_mul_left _ (Nat.pow_le_pow_left upper _)
      _ = a*(B+1)^3*H^3 := by rw [mul_pow,mul_assoc]
      _ < b*A*H^3 := Nat.mul_lt_mul_of_pos_right gap (Nat.pow_pos hp)
      _ = _ := mul_assoc _ _ _

theorem rational (a b : ℕ) (ha : 1024*a < 99*b) :
    ∃ D₀ : ℕ, ∀ D ≥ D₀, ∃ N : ℕ, a*D^3 < b*N ∧ ExactThree N D := by
  obtain ⟨K,hK,gap⟩ := chooseK a b ha
  obtain ⟨x,w,p,t,q,j,L,R,Q,M,nw,φ,F,g,even,lo⟩ := frame K hK
  have hq := F.qpos
  have hx : 0 < x := by have := F.xpos;omega
  have pp := F.prime.pos
  have pt := F.prime'.pos
  let k := 16*K
  obtain ⟨D₀,h₀⟩ := cover (2*budget k x Q) (volume K x Q) M (p*t)
    (threshold k x Q M) a b (by unfold budget;positivity) (by unfold volume;positivity)
    F.mpos (Nat.mul_pos pp pt) (ratio hx hq gap)
  refine ⟨D₀,fun D hD => ?_⟩
  obtain ⟨n,H,e,hH,hc,big,hN⟩ := h₀ D hD
  obtain ⟨r,s,Y⟩ := F.progression e
  obtain ⟨basis,order_le⟩ := F.build g hH Y
  have o : volume K x Q*H^3 ≤ order w R H q r p j s t := by
    calc
      _ = (198*K^2*x^2*(k*Q*H))*((k*Q*(k*x*H*(k*x)))*(k*Q*(k*x*H*(k*x)))) := by
        unfold volume k;ring
      _ ≤ _ := (Nat.mul_le_mul_right _ (Nat.mul_le_mul_right _ lo)).trans order_le
  have ev : order w R H q r p j s t % 2 = 0 := Nat.mod_eq_zero_of_dvd
    (dvd_mul_of_dvd_left (dvd_mul_of_dvd_left (Nat.dvd_of_mod_eq_zero even) _) _)
  exact ⟨_,hN.trans_le (Nat.mul_le_mul_left _ o),exact_graph basis ev hc (big.trans_le o)⟩

theorem cubic (c : ℝ) (hc : c < 99/1024) :
    ∃ D₀ : ℕ, ∀ D ≥ D₀, ∃ N : ℕ, c * (D : ℝ)^3 < (N : ℝ) ∧ ExactThree N D := by
  let t := max c 0
  have h₀ : 0 ≤ t := le_max_right _ _
  have lt : t < 99/1024 := max_lt hc (by norm_num)
  let e := 99/1024 - t
  have pe : 0 < e := sub_pos.mpr lt
  obtain ⟨b,hb⟩ := exists_nat_gt (1/e)
  have pb : 0 < (b:ℝ) := lt_trans (by positivity) hb
  have he := (div_lt_iff₀ pe).mp hb
  let a := ⌊t*(b:ℝ)⌋₊+1
  have up : (a:ℝ) ≤ t*(b:ℝ)+1 := by
    unfold a
    rw [Nat.cast_add,Nat.cast_one]
    exact add_le_add_left (Nat.floor_le (mul_nonneg h₀ pb.le)) _
  have down : t*(b:ℝ) < (a:ℝ) := by
    unfold a
    rw [Nat.cast_add,Nat.cast_one]
    exact Nat.lt_floor_add_one _
  have ha : 1024*(a:ℝ) < 99*b := by unfold e at he;nlinarith
  obtain ⟨D₀,g⟩ := rational a b (by exact_mod_cast ha)
  refine ⟨D₀,fun D hd => ?_⟩
  obtain ⟨N,hN,graph⟩ := g D hd
  refine ⟨N,?_,graph⟩
  apply lt_of_mul_lt_mul_left _ pb.le
  calc
    _ = c*b*(D:ℝ)^3 := by ring
    _ ≤ (a:ℝ)*D^3 := mul_le_mul_of_nonneg_right
      ((mul_le_mul_of_nonneg_right (le_max_left _ _) pb.le).trans down.le) (by positivity)
    _ < b*(N:ℝ) := by exact_mod_cast hN

theorem comparison : (Real.sqrt 3-1)/8 < (99:ℝ)/1024 := by
  nlinarith [Real.sq_sqrt (show (0:ℝ) ≤ 3 by norm_num),Real.sqrt_nonneg 3]

#print axioms rational
#print axioms cubic
#print axioms comparison
end Twin
