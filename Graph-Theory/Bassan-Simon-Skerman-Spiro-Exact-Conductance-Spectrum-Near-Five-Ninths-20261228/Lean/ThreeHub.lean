import Mathlib.Data.Fin.VecNotation
import Mathlib.Data.Fintype.Basic
import Mathlib.Tactic
namespace ThreeHub
set_option maxHeartbeats 3000000
set_option maxRecDepth 4096

def bit (m i : ℕ) : ℕ := (m / 2^i) % 2

def maskDeg (m : Fin 8) : ℕ := bit m.val 0 + bit m.val 1 + bit m.val 2

def hubDeg (h : Fin 8) (u : Fin 3) : ℕ :=
  ![bit h.val 0 + bit h.val 1, bit h.val 0 + bit h.val 2, bit h.val 1 + bit h.val 2] u

def valid (t : Fin 3) (b : Bool) (x y : Fin 8) : Prop :=
  (if t=0 then x=0 ∧ y=0 ∧ b=false
    else if t=1 then x≠0 ∧ x≠7 ∧ y=0 ∧ b=false
    else if b then x≠0 ∨ y≠0 else x≠0 ∧ x≠7 ∧ y≠0 ∧ y≠7)

instance (t : Fin 3) (b : Bool) (x y : Fin 8) : Decidable (valid t b x y) :=
  inferInstanceAs (Decidable (if t=0 then x=0 ∧ y=0 ∧ b=false
    else if t=1 then x≠0 ∧ x≠7 ∧ y=0 ∧ b=false
    else if b then x≠0 ∨ y≠0 else x≠0 ∧ x≠7 ∧ y≠0 ∧ y≠7))

def M0 (h x y : Fin 8) (b : Bool) : ℕ :=
  maskDeg h + maskDeg x + maskDeg y + b.toNat

def volY (x y : Fin 8) (b : Bool) (Y : Fin 4) : ℕ :=
  bit Y.val 0 * (maskDeg x + b.toNat) + bit Y.val 1 * (maskDeg y + b.toNat)

def degCore (h x y : Fin 8) (u : Fin 3) : ℕ :=
  hubDeg h u + bit x.val u.val + bit y.val u.val

def eInternal (x y : Fin 8) (b : Bool) (u : Fin 3) (Y : Fin 4) : ℕ :=
  bit Y.val 0 * bit x.val u.val + bit Y.val 1 * bit y.val u.val +
    bit Y.val 0 * bit Y.val 1 * b.toNat

def C (h x y : Fin 8) (b : Bool) (u : Fin 3) (Y : Fin 4) : ℕ :=
  degCore h x y u + volY x y b Y

def residue (g : Fin 3) (h x y : Fin 8) (b : Bool) (u : Fin 3) (Y : Fin 4) : ℕ :=
  (2*g.val+M0 h x y b+2*C h x y b u Y)%3

def A (g : Fin 3) (h x y : Fin 8) (b : Bool) (u : Fin 3) (Y : Fin 4) : ℤ :=
  3*C h x y b u Y - 9*(eInternal x y b u Y : ℤ) - M0 h x y b + residue g h x y b u Y

def key (g : Fin 3) (h x y : Fin 8) (b : Bool) (u : Fin 3) (Y : Fin 4) : ℤ :=
  3*A g h x y b u Y + residue g h x y b u Y

def allKeys (t g : Fin 3) (h x y : Fin 8) (b : Bool) : List ℤ :=
  [0,1,2].flatMap fun u : Fin 3 =>
    ([0,1,2,3].filter fun Y : Fin 4 => Y.val < 2^t.val).map fun Y => key g h x y b u Y

def actualMin (t g : Fin 3) (h x y : Fin 8) (b : Bool) : ℤ :=
  (allKeys t g h x y b).foldl min 1000

def predicted (t g : Fin 3) (h x y : Fin 8) (b : Bool) : ℤ :=
  if t=0 then
    if maskDeg h=0 then ![0,8,4] g
    else if maskDeg h=1 then ![0,0,5] g
    else if maskDeg h=2 then ![7,3,11] g
    else ![13,9,17] g
  else if t=1 then
    if maskDeg h=2 then
      if maskDeg x=1 ∧ (∑ u : Fin 3, bit x.val u.val * hubDeg h u)=2 then ![8,4,0] g
      else if maskDeg x=2 then ![0,5,0] g else 0
    else if maskDeg h=3 then
      if maskDeg x=1 then ![0,5,0] g else ![3,11,7] g
    else 0
  else if b then
    if maskDeg h=3 ∧ (∀ u : Fin 3, bit x.val u.val + bit y.val u.val = 1) then ![5,0,0] g
    else if maskDeg h=3 ∧ x=7 ∧ y=7 then ![0,0,5] g else 0
  else if maskDeg h=3 ∧ maskDeg x=2 ∧ maskDeg y=2 then ![5,0,0] g else 0

def classify (t g : Fin 3) (h x y : Fin 8) (b : Bool) : Prop :=
  if valid t b x y then
    if predicted t g h x y b=0 then actualMin t g h x y b<3
    else actualMin t g h x y b=predicted t g h x y b
  else True

instance (t g : Fin 3) (h x y : Fin 8) (b : Bool) : Decidable (classify t g h x y b) := by
  unfold classify
  infer_instance

theorem table0 : ∀ g : Fin 3, ∀ h x y : Fin 8, ∀ b : Bool, classify 0 g h x y b := by decide

theorem table1 : ∀ g : Fin 3, ∀ h x y : Fin 8, ∀ b : Bool, classify 1 g h x y b := by decide

theorem table2 : ∀ g : Fin 3, ∀ h x y : Fin 8, ∀ b : Bool, classify 2 g h x y b := by decide


theorem table_all (t g : Fin 3) (h x y : Fin 8) (b : Bool) : classify t g h x y b := by
  fin_cases t
  · exact table0 g h x y b
  · exact table1 g h x y b
  · exact table2 g h x y b

theorem high_value_iff (t g : Fin 3) (h x y : Fin 8) (b : Bool)
    (hv : valid t b x y) :
    3 ≤ actualMin t g h x y b ↔ 3 ≤ predicted t g h x y b := by
  have ht := table_all t g h x y b
  unfold classify at ht
  rw [if_pos hv] at ht
  split at ht
  · rename_i he
    rw [he]
    omega
  · rw [ht]

def actualA (t g : Fin 3) (h x y : Fin 8) (b : Bool) : ℤ :=
  actualMin t g h x y b / 3

def actualR (t g : Fin 3) (h x y : Fin 8) (b : Bool) : ℤ :=
  actualMin t g h x y b % 3

def denomClass (t g : Fin 3) (h x y : Fin 8) (b : Bool) : ℤ :=
  (3*g.val + (M0 h x y b : ℤ) - actualR t g h x y b)%9

def family (a d : ℤ) : Prop :=
  (a=1 ∧ d=5) ∨ (a=2 ∧ d=1) ∨ (a=3 ∧ d=6) ∨ (a=4 ∧ d=2) ∨ (a=5 ∧ d=7)

instance (a d : ℤ) : Decidable (family a d) := by unfold family; infer_instance

def familyTest (t g : Fin 3) (h x y : Fin 8) (b : Bool) : Prop :=
  valid t b x y → 3 ≤ predicted t g h x y b →
    family (predicted t g h x y b / 3) ((3*g.val + (M0 h x y b : ℤ) - predicted t g h x y b % 3)%9)

instance (t g : Fin 3) (h x y : Fin 8) (b : Bool) : Decidable (familyTest t g h x y b) := by
  unfold familyTest
  infer_instance

theorem families0 : ∀ g : Fin 3, ∀ h x y : Fin 8, ∀ b : Bool, familyTest 0 g h x y b := by decide
theorem families1 : ∀ g : Fin 3, ∀ h x y : Fin 8, ∀ b : Bool, familyTest 1 g h x y b := by decide
theorem families2 : ∀ g : Fin 3, ∀ h x y : Fin 8, ∀ b : Bool, familyTest 2 g h x y b := by decide

theorem families_all (t g : Fin 3) (h x y : Fin 8) (b : Bool)
    (hv : valid t b x y) (hhigh : 3 ≤ actualMin t g h x y b) :
    family (actualA t g h x y b) (denomClass t g h x y b) := by
  have ht := table_all t g h x y b
  unfold classify at ht
  rw [if_pos hv] at ht
  split at ht
  · omega
  · have hp : 3≤predicted t g h x y b := by omega
    unfold actualA denomClass actualR
    rw [ht]
    fin_cases t
    · exact families0 g h x y b hv hp
    · exact families1 g h x y b hv hp
    · exact families2 g h x y b hv hp

def triangleA (t g : Fin 3) : ℤ :=
  ![4,3,5] ⟨(t.val+g.val)%3, Nat.mod_lt _ (by decide)⟩

def extremizer (t : Fin 3) (h : Fin 8) : Prop := t=0 ∧ h=7
instance (t : Fin 3) (h : Fin 8) : Decidable (extremizer t h) := by unfold extremizer; infer_instance

def extremumTest (t g : Fin 3) (h x y : Fin 8) (b : Bool) : Prop :=
  valid t b x y → 3 ≤ predicted t g h x y b →
    if extremizer t h then predicted t g h x y b/3=triangleA t g
    else predicted t g h x y b/3<triangleA t g

instance (t g : Fin 3) (h x y : Fin 8) (b : Bool) : Decidable (extremumTest t g h x y b) := by
  unfold extremumTest
  infer_instance

theorem extrema0 : ∀ g : Fin 3, ∀ h x y : Fin 8, ∀ b : Bool, extremumTest 0 g h x y b := by decide
theorem extrema1 : ∀ g : Fin 3, ∀ h x y : Fin 8, ∀ b : Bool, extremumTest 1 g h x y b := by decide
theorem extrema2 : ∀ g : Fin 3, ∀ h x y : Fin 8, ∀ b : Bool, extremumTest 2 g h x y b := by decide

theorem extrema_all (t g : Fin 3) (h x y : Fin 8) (b : Bool)
    (hv : valid t b x y) (hhigh : 3 ≤ actualMin t g h x y b) :
    if extremizer t h then actualA t g h x y b=triangleA t g
    else actualA t g h x y b<triangleA t g := by
  have ht := table_all t g h x y b
  unfold classify at ht
  rw [if_pos hv] at ht
  split at ht
  · omega
  · have hp : 3≤predicted t g h x y b := by omega
    unfold actualA
    rw [ht]
    fin_cases t
    · exact extrema0 g h x y b hv hp
    · exact extrema1 g h x y b hv hp
    · exact extrema2 g h x y b hv hp

theorem five_realized :
    family (actualA 0 2 0 0 0 false) (denomClass 0 2 0 0 0 false) ∧
    (actualA 0 2 0 0 0 false,denomClass 0 2 0 0 0 false)=(1,5) ∧
    (actualA 0 1 0 0 0 false,denomClass 0 1 0 0 0 false)=(2,1) ∧
    (actualA 0 2 3 0 0 false,denomClass 0 2 3 0 0 false)=(3,6) ∧
    (actualA 0 0 7 0 0 false,denomClass 0 0 7 0 0 false)=(4,2) ∧
    (actualA 0 2 7 0 0 false,denomClass 0 2 7 0 0 false)=(5,7) := by decide


theorem floor_cut_algebra (g M c e j r : ℤ)
    (hj : 3*j+r=2*g+M-c) :
    9*(g+c+j-2*e)-5*(g+c+3*j)=2*(3*c-9*e-M+r) ∧
    g+c+3*j=3*g+M-r := by omega

theorem strict_cut_equiv (g M c e j r : ℤ)
    (hj : 3*j+r=2*g+M-c) :
    5*(g+c+3*j)<9*(g+c+j-2*e) ↔ 1≤3*c-9*e-M+r := by omega

theorem edge_number_bound (a b A0 A1 A2 r0 r1 r2 : ℤ)
    (ha : a≤3) (_hb : 0≤b)
    (hA0 : 1≤A0) (hA1 : 1≤A1) (hA2 : 1≤A2)
    (hr0 : r0≤2) (hr1 : r1≤2) (hr2 : r2≤2)
    (heq : A0+A1+A2=3*a-12*b+r0+r1+r2) :
    b≤1 ∧ (b=1→a=3 ∧ A0=1 ∧ A1=1 ∧ A2=1 ∧ r0=2 ∧ r1=2 ∧ r2=2) := by omega

theorem bad_number_bound (a t A0 A1 A2 r0 r1 r2 : ℤ)
    (ha : a≤3) (_ht : 0≤t)
    (hA0 : 1≤A0) (hA1 : 1≤A1) (hA2 : 1≤A2)
    (hr0 : r0≤2) (hr1 : r1≤2) (hr2 : r2≤2)
    (heq : A0+A1+A2=3*a-6*t+r0+r1+r2) :
    2*t≤a+1 ∧ t≤2 ∧ (t=2→a=3 ∧ A0=1 ∧ A1=1 ∧ A2=1 ∧ r0=2 ∧ r1=2 ∧ r2=2) := by omega

theorem residue_dominance (m A A' r r' : ℝ)
    (hA : 1≤A) (hA' : A+1≤A') (_hr : 0≤r) (hr' : 0≤r')
    (hrmax : r≤2) (hrmax' : r'≤2) (hm : 2*(A+1)<m) :
    A/(m-r)<A'/(m-r') := by
  have hm0 : 0<m-r := by linarith
  have hm1 : 0<m-r' := by linarith
  apply (div_lt_div_iff₀ hm0 hm1).2
  have h1 := mul_nonneg (show 0≤A'-A-1 by linarith) hm0.le
  have h2 := mul_nonneg (show 0≤A+1 by linarith) (show 0≤2-r by linarith)
  have h3 := mul_nonneg (show 0≤A by linarith) hr'
  nlinarith

theorem fixedN_dominance (N a b x y : ℝ)
    (hN : 100≤N) (ha : 1≤a) (ha' : a≤5) (hb : a+1≤b)
    (hx : -20≤x) (hy : y≤20) (hy' : -20≤y) :
    a/(3*N+x)<b/(3*N+y) := by
  have hX : 0<3*N+x := by linarith
  have hY : 0<3*N+y := by linarith
  apply (div_lt_div_iff₀ hX hY).2
  have h1 := mul_nonneg (show 0≤b-a-1 by linarith) hX.le
  have h2 := mul_nonneg (show 0≤a+1 by linarith) (show 0≤x+20 by linarith)
  have h3 := mul_nonneg (show 0≤a by linarith) (show 0≤20-y by linarith)
  nlinarith


theorem fold_min_le_seed (l : List ℤ) (z : ℤ) : l.foldl min z ≤ z := by
  induction l generalizing z with
  | nil => simp
  | cons a l ih => exact (ih (min z a)).trans (min_le_left _ _)

theorem fold_min_le_mem (l : List ℤ) (z w : ℤ) (hw : w ∈ l) :
    l.foldl min z ≤ w := by
  induction l generalizing z with
  | nil => simp at hw
  | cons a l ih =>
    rcases List.mem_cons.mp hw with rfl|hm
    · exact (fold_min_le_seed l (min z w)).trans (min_le_right _ _)
    · exact ih _ hm

theorem lower_le_fold_min (l : List ℤ) (z w : ℤ) (hz : w≤z)
    (hl : ∀ a∈l, w≤a) : w≤l.foldl min z := by
  induction l generalizing z with
  | nil => exact hz
  | cons a l ih =>
    apply ih (min z a)
    · exact le_min hz (hl a (by simp))
    · intro b hb
      exact hl b (by simp [hb])

theorem fold_min_mem_or_seed (l : List ℤ) (z : ℤ) :
    l.foldl min z=z ∨ l.foldl min z ∈ l := by
  induction l generalizing z with
  | nil => simp
  | cons a l ih =>
    change l.foldl min (min z a)=z ∨ l.foldl min (min z a)∈a::l
    rcases ih (min z a) with he|hm
    · rw [he]
      by_cases h : z≤a
      · exact Or.inl (min_eq_left h)
      · exact Or.inr (by rw [min_eq_right (le_of_not_ge h)]; simp)
    · exact Or.inr (by simp [hm])

theorem high_iff_all_keys (t g : Fin 3) (h x y : Fin 8) (b : Bool) :
    3 ≤ actualMin t g h x y b ↔ ∀ z∈allKeys t g h x y b, 3≤z := by
  unfold actualMin
  constructor
  · intro h z hz
    exact h.trans (fold_min_le_mem _ _ _ hz)
  · intro hh
    exact lower_le_fold_min _ _ _ (by norm_num) hh

theorem key_positive_iff (g : Fin 3) (h x y : Fin 8) (b : Bool)
    (u : Fin 3) (Y : Fin 4) :
    3≤key g h x y b u Y ↔ 1≤A g h x y b u Y := by
  unfold key
  have hr : residue g h x y b u Y < 3 := by
    unfold residue
    exact Nat.mod_lt _ (by decide)
  omega


def coreAdj (h x y : Fin 8) (b : Bool) (i j : Fin 5) : Bool :=
  let p := min i.val j.val
  let q := max i.val j.val
  if p=q then false
  else if q=1 then bit h.val 0=1
  else if q=2 then bit h.val (p+1)=1
  else if q=3 then bit x.val p=1
  else if p=3 then b
  else bit y.val p=1

theorem core_symm (h x y : Fin 8) (b : Bool) (i j : Fin 5) :
    coreAdj h x y b i j=coreAdj h x y b j i := by simp [coreAdj,min_comm,max_comm]

theorem core_irrefl (h x y : Fin 8) (b : Bool) (i : Fin 5) :
    coreAdj h x y b i i=false := by simp [coreAdj]

def vertices : List (Fin 5) := [0,1,2,3,4]

def degree (h x y : Fin 8) (b : Bool) (i : Fin 5) : ℕ :=
  (vertices.filter fun j => coreAdj h x y b i j).length

def edgesInside (h x y : Fin 8) (b : Bool) (S : Fin 5 → Bool) : ℕ :=
  (vertices.flatMap fun i => vertices.filter fun j =>
    i.val<j.val && S i && S j && coreAdj h x y b i j).length

def Yset (Y : Fin 4) (i : Fin 5) : Bool := i.val≥3 && bit Y.val (i.val-3)=1

def UYset (u : Fin 3) (Y : Fin 4) (i : Fin 5) : Bool :=
  i.val=u.val || Yset Y i

def volume (h x y : Fin 8) (b : Bool) (S : Fin 5 → Bool) : ℕ :=
  ((vertices.filter S).map fun i => degree h x y b i).sum

theorem bit_indicator (m i : ℕ) : (if bit m i=1 then 1 else 0) = bit m i := by
  unfold bit
  have h := Nat.mod_lt (m/2^i) (by decide : 0<2)
  split <;> omega

theorem graph_M0 (h x y : Fin 8) (b : Bool) :
    edgesInside h x y b (fun _=>true)=M0 h x y b := by
  simp only [edgesInside,vertices,List.flatMap_cons,List.flatMap_nil,List.length_append,
    ← List.countP_eq_length_filter,List.countP_cons,List.countP_nil]
  norm_num [coreAdj,M0,maskDeg,Fin.ext_iff,bit_indicator]
  cases b <;> simp <;> omega

theorem graph_hub_degree (h x y : Fin 8) (b : Bool) (u : Fin 3) :
    degree h x y b ⟨u.val, by omega⟩=degCore h x y u := by
  fin_cases u <;>
    simp only [degree,vertices,← List.countP_eq_length_filter,List.countP_cons,List.countP_nil] <;>
    norm_num [coreAdj,degCore,hubDeg,bit_indicator,Fin.ext_iff] <;> omega

theorem graph_X_degree (h x y : Fin 8) (b : Bool) :
    degree h x y b 3=maskDeg x+b.toNat := by
  simp only [degree,vertices,← List.countP_eq_length_filter,List.countP_cons,List.countP_nil]
  norm_num [coreAdj,maskDeg,bit_indicator,Fin.ext_iff]
  cases b <;> simp <;> omega

theorem graph_Y_degree (h x y : Fin 8) (b : Bool) :
    degree h x y b 4=maskDeg y+b.toNat := by
  simp only [degree,vertices,← List.countP_eq_length_filter,List.countP_cons,List.countP_nil]
  norm_num [coreAdj,maskDeg,bit_indicator,Fin.ext_iff]
  cases b <;> simp <;> omega

theorem graph_Y_volume (h x y : Fin 8) (b : Bool) (Y : Fin 4) :
    volume h x y b (Yset Y)=volY x y b Y := by
  fin_cases Y <;> norm_num [volume,vertices,Yset,volY,bit,graph_X_degree,graph_Y_degree]

theorem graph_UY_volume (h x y : Fin 8) (b : Bool) (u : Fin 3) (Y : Fin 4) :
    volume h x y b (UYset u Y)=C h x y b u Y := by
  fin_cases u <;> fin_cases Y <;>
    norm_num [volume,vertices,UYset,Yset,C,volY,bit,graph_X_degree,graph_Y_degree,
      show degree h x y b 0=degCore h x y 0 from graph_hub_degree h x y b 0,
      show degree h x y b 1=degCore h x y 1 from graph_hub_degree h x y b 1,
      show degree h x y b 2=degCore h x y 2 from graph_hub_degree h x y b 2] <;> rfl

theorem mod_two_indicator (m : ℕ) : (if m%2=1 then 1 else 0)=m%2 := by
  split <;> omega

theorem graph_UY_edges (h x y : Fin 8) (b : Bool) (u : Fin 3) (Y : Fin 4) :
    edgesInside h x y b (UYset u Y)=eInternal x y b u Y := by
  fin_cases u <;> fin_cases Y <;>
    simp only [edgesInside,vertices,List.flatMap_cons,List.flatMap_nil,List.length_append,
      ← List.countP_eq_length_filter,List.countP_cons,List.countP_nil] <;>
    norm_num [coreAdj,UYset,Yset,eInternal,bit,Fin.ext_iff] <;>
    cases b <;> simp [mod_two_indicator,Nat.add_comm]


theorem floor_beats_ceil_r1 (m c : ℝ) (hm : 2<m) (hc : 0≤c) :
    c/(m-1)≤(c+1)/(m-2) := by
  apply (div_le_div_iff₀ (by linarith) (by linarith)).2
  nlinarith

theorem floor_beats_ceil_r2 (m c : ℝ) (hm : 2<m) (hc : c≤m-2) :
    c/(m-2)≤(c+1)/(m-1) := by
  apply (div_le_div_iff₀ (by linarith) (by linarith)).2
  nlinarith

theorem below_half_monotone (g C e j k : ℝ) (hjk : j≤k)
    (hvolj : 0<g+C+3*j) (hvolk : 0<g+C+3*k)
    (hdec : 3*e≤g+C) :
    (g+C+k-2*e)/(g+C+3*k)≤(g+C+j-2*e)/(g+C+3*j) := by
  apply (div_le_div_iff₀ hvolk hvolj).2
  nlinarith [mul_nonneg (sub_nonneg.mpr hjk) (show 0≤g+C-3*e by linarith)]

theorem above_half_monotone (m g C e j k : ℝ) (hjk : j≤k)
    (hj : 0≤g+C+j-2*e)
    (hdj : 0<2*m-(g+C+3*j)) (hdk : 0<2*m-(g+C+3*k)) :
    (g+C+j-2*e)/(2*m-(g+C+3*j))≤(g+C+k-2*e)/(2*m-(g+C+3*k)) := by
  apply (div_le_div_iff₀ hdj hdk).2
  have h1 := mul_nonneg (sub_nonneg.mpr hjk) hdj.le
  have h2 := mul_nonneg hj (sub_nonneg.mpr hjk)
  nlinarith


theorem key_mem (t g : Fin 3) (h x y : Fin 8) (b : Bool) (u : Fin 3) (Y : Fin 4)
    (hy : Y.val < 2^t.val) : key g h x y b u Y ∈ allKeys t g h x y b := by
  unfold allKeys
  apply List.mem_flatMap.mpr
  refine ⟨u,?_,?_⟩
  · fin_cases u <;> simp
  · apply List.mem_map.mpr
    refine ⟨Y,?_,rfl⟩
    apply List.mem_filter.mpr
    refine ⟨?_,by simpa using hy⟩
    fin_cases Y <;> simp

theorem key0_small : ∀ g : Fin 3, ∀ h x y : Fin 8, ∀ b : Bool,
    key g h x y b 0 0<1000 := by decide

theorem minimum_attained (t g : Fin 3) (h x y : Fin 8) (b : Bool) :
    actualMin t g h x y b ∈ allKeys t g h x y b := by
  have hm : key g h x y b 0 0 ∈ allKeys t g h x y b :=
    key_mem t g h x y b 0 0 (by positivity)
  have hlt : actualMin t g h x y b < 1000 :=
    (fold_min_le_mem _ _ _ hm).trans_lt (key0_small g h x y b)
  rcases fold_min_mem_or_seed (allKeys t g h x y b) 1000 with he|he
  · change actualMin t g h x y b=1000 at he
    omega
  · exact he

theorem high_all_cuts (t g : Fin 3) (h x y : Fin 8) (b : Bool) :
    3≤actualMin t g h x y b ↔
      ∀ u : Fin 3, ∀ Y : Fin 4, Y.val<2^t.val → 1≤A g h x y b u Y := by
  rw [high_iff_all_keys]
  constructor
  · intro hh u Y hY
    exact (key_positive_iff g h x y b u Y).mp (hh _ (key_mem t g h x y b u Y hY))
  · intro hh z hz
    unfold allKeys at hz
    obtain ⟨u,_,hu⟩ := List.mem_flatMap.mp hz
    obtain ⟨Y,hY,hz⟩ := List.mem_map.mp hu
    rw [← hz]
    exact (key_positive_iff g h x y b u Y).mpr (hh u Y (by simpa using (List.mem_filter.mp hY).2))


theorem residue_actual (G : ℕ) (g : Fin 3) (hg : G%3=g.val)
    (h x y : Fin 8) (b : Bool) (u : Fin 3) (Y : Fin 4) :
    (2*(G:ℤ)+M0 h x y b-(C h x y b u Y : ℤ))%3 =
      residue g h x y b u Y := by
  unfold residue
  omega

theorem actual_floor_cut (G : ℕ) (g : Fin 3) (hg : G%3=g.val)
    (h x y : Fin 8) (b : Bool) (u : Fin 3) (Y : Fin 4) :
    let m : ℤ := 3*(G:ℤ)+M0 h x y b
    let j : ℤ := (2*(G:ℤ)+M0 h x y b-(C h x y b u Y : ℤ))/3
    let v : ℤ := G+C h x y b u Y+3*j
    let cross : ℤ := G+C h x y b u Y+j-2*(eInternal x y b u Y : ℤ)
    v=m-(residue g h x y b u Y : ℤ) ∧ 9*cross-5*v=2*A g h x y b u Y := by
  dsimp
  have hr := residue_actual G g hg h x y b u Y
  unfold A
  omega

end ThreeHub

#print axioms ThreeHub.table0
#print axioms ThreeHub.table1
#print axioms ThreeHub.table2
#print axioms ThreeHub.table_all
#print axioms ThreeHub.high_value_iff
#print axioms ThreeHub.families0
#print axioms ThreeHub.families1
#print axioms ThreeHub.families2
#print axioms ThreeHub.families_all
#print axioms ThreeHub.extrema0
#print axioms ThreeHub.extrema1
#print axioms ThreeHub.extrema2
#print axioms ThreeHub.extrema_all
#print axioms ThreeHub.five_realized
#print axioms ThreeHub.floor_cut_algebra
#print axioms ThreeHub.strict_cut_equiv
#print axioms ThreeHub.edge_number_bound
#print axioms ThreeHub.bad_number_bound
#print axioms ThreeHub.residue_dominance
#print axioms ThreeHub.fixedN_dominance
#print axioms ThreeHub.fold_min_le_seed
#print axioms ThreeHub.fold_min_le_mem
#print axioms ThreeHub.lower_le_fold_min
#print axioms ThreeHub.fold_min_mem_or_seed
#print axioms ThreeHub.high_iff_all_keys
#print axioms ThreeHub.key_positive_iff
#print axioms ThreeHub.core_symm
#print axioms ThreeHub.core_irrefl
#print axioms ThreeHub.bit_indicator
#print axioms ThreeHub.graph_M0
#print axioms ThreeHub.graph_hub_degree
#print axioms ThreeHub.graph_X_degree
#print axioms ThreeHub.graph_Y_degree
#print axioms ThreeHub.graph_Y_volume
#print axioms ThreeHub.graph_UY_volume
#print axioms ThreeHub.mod_two_indicator
#print axioms ThreeHub.graph_UY_edges
#print axioms ThreeHub.floor_beats_ceil_r1
#print axioms ThreeHub.floor_beats_ceil_r2
#print axioms ThreeHub.below_half_monotone
#print axioms ThreeHub.above_half_monotone
#print axioms ThreeHub.key_mem
#print axioms ThreeHub.key0_small
#print axioms ThreeHub.minimum_attained
#print axioms ThreeHub.high_all_cuts
#print axioms ThreeHub.residue_actual
#print axioms ThreeHub.actual_floor_cut
