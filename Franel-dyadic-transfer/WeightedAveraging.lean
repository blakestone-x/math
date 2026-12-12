import Std.Tactic

/-!
Finite polynomial model of the filtered two-adic averaging operator.
All divisibility predicates here are on integer coefficients.
-/
namespace WiesnerAveraging

set_option maxHeartbeats 1000000

abbrev P := List Int

def coeff (p : P) (d : Nat) : Int := p.getD d 0

@[simp] theorem coeff_nil (d : Nat) : coeff [] d = 0 := rfl
@[simp] theorem coeff_zero (a : Int) (p : P) : coeff (a::p) 0 = a := rfl
@[simp] theorem coeff_succ (a : Int) (p : P) (d : Nat) :
    coeff (a::p) (d+1) = coeff p d := rfl

def eval : P → Int → Int
  | [],_ => 0
  | a::p,x => a+x*eval p x

def add : P → P → P
  | [],q => q
  | p,[] => p
  | a::p,b::q => (a+b)::add p q

def scale (a : Int) (p : P) : P := p.map (fun c => a*c)

theorem coeff_add (p q : P) (d : Nat) :
    coeff (add p q) d = coeff p d+coeff q d := by
  induction p generalizing q d with
  | nil => simp [add]
  | cons a p ih =>
    cases q with
    | nil => simp [add]
    | cons b q =>
      cases d with
      | zero => rfl
      | succ d => exact ih q d

theorem coeff_map {f : Int→Int} (hf : f 0=0) (p : P) (d : Nat) :
    coeff (p.map f) d = f (coeff p d) := by
  induction p generalizing d with
  | nil => simp [hf]
  | cons a p ih => cases d with | zero => rfl | succ d => exact ih d

theorem coeff_scale (a : Int) (p : P) (d : Nat) :
    coeff (scale a p) d = a*coeff p d :=
  coeff_map (Int.mul_zero _) p d

theorem eval_add (p q : P) (x : Int) : eval (add p q) x = eval p x+eval q x := by
  induction p generalizing q with
  | nil => simp [add,eval]
  | cons a p ih =>
    cases q with
    | nil => simp [add,eval]
    | cons b q => simp only [add,eval,ih]; grind only

theorem eval_scale (a : Int) (p : P) (x : Int) :
    eval (scale a p) x = a*eval p x := by
  induction p with
  | nil => simp [scale,eval]
  | cons b p ih =>
    change a*b+x*eval (scale a p) x = a*(b+x*eval p x)
    rw [ih]
    grind only

theorem eval_zero (p : P) : eval p 0 = coeff p 0 := by cases p <;> simp [eval]

/-- Coefficients of the polynomial translated by an integer a. -/
def translate (a : Int) : P → P
  | [] => []
  | c::p =>
    let q := translate a p
    add [c] (add (scale a q) (0::q))

theorem eval_translate (a : Int) (p : P) (x : Int) :
    eval (translate a p) x = eval p (x+a) := by
  induction p with
  | nil => rfl
  | cons c p ih =>
    simp only [translate,eval_add,eval_scale,eval,ih]
    grind only

theorem translate_coeff_zero (a c : Int) (p : P) :
    coeff (translate a (c::p)) 0 = c+a*coeff (translate a p) 0 := by
  simp only [translate,coeff_add,coeff_scale,coeff_zero,Int.add_zero]

theorem translate_coeff_succ (a c : Int) (p : P) (d : Nat) :
    coeff (translate a (c::p)) (d+1) =
      a*coeff (translate a p) (d+1)+coeff (translate a p) d := by
  simp only [translate,coeff_add,coeff_scale,coeff_succ,coeff_nil,Int.zero_add]

/-- Every coefficient of index at least d is divisible by m. -/
def TailDiv (p : P) (d : Nat) (m : Int) : Prop := ∀ i, d≤i → m∣coeff p i

theorem tailDiv_translate (p : P) (d : Nat) (m a : Int) (h : TailDiv p d m) :
    TailDiv (translate a p) d m := by
  induction p generalizing d with
  | nil =>
    intro i _
    exact Int.dvd_zero _
  | cons c p ih =>
    cases d with
    | zero =>
      have hp : TailDiv p 0 m := fun j _ => h (j+1) (by omega)
      have ht := ih 0 hp
      intro i hi
      cases i with
      | zero =>
        rw [translate_coeff_zero]
        exact Int.dvd_add (h 0 (by omega)) (Int.dvd_trans (ht 0 (by omega)) (Int.dvd_mul_left _ _))
      | succ i =>
        rw [translate_coeff_succ]
        exact Int.dvd_add (Int.dvd_trans (ht (i+1) (by omega)) (Int.dvd_mul_left _ _)) (ht i (by omega))
    | succ d =>
      have hp : TailDiv p d m := fun j hj => h (j+1) (by omega)
      have ht := ih d hp
      intro i hi
      cases i with
      | zero => omega
      | succ i =>
        rw [translate_coeff_succ]
        exact Int.dvd_add (Int.dvd_trans (ht (i+1) (by omega)) (Int.dvd_mul_left _ _)) (ht i (by omega))

/-- Coefficients of x ↦ p(a*x). -/
def dilate (a : Int) : P → P
  | [] => []
  | c::p => c::scale a (dilate a p)

theorem eval_dilate (a : Int) (p : P) (x : Int) :
    eval (dilate a p) x = eval p (a*x) := by
  induction p with
  | nil => rfl
  | cons c p ih =>
    simp only [dilate,eval,eval_scale,ih]
    grind only

theorem coeff_dilate (a : Int) (p : P) (d : Nat) :
    coeff (dilate a p) d = a^d*coeff p d := by
  induction p generalizing d with
  | nil => simp [dilate]
  | cons c p ih =>
    cases d with
    | zero => simp [dilate]
    | succ d =>
      simp only [dilate,coeff_succ,coeff_scale,ih,Int.pow_succ]
      grind only

def weight (d : Nat) : Nat := (d+1)/2

/-- Filtration level h: coefficient d is divisible by 2^(h+ceil(d/2)). -/
def Filtered (h : Nat) (p : P) : Prop :=
    ∀ d, (2:Int)^(weight d+h) ∣ coeff p d

def Odd (p : P) : Prop := ∀ t : Int, eval p (-1-t) = -eval p t

private theorem power_dvd_power (a : Int) (i j : Nat) (h : i≤j) : a^i ∣ a^j := by
  refine ⟨a^(j-i),?_⟩
  rw [← Int.pow_add,show i+(j-i)=j by omega]

theorem filtered_tail (h : Nat) (p : P) (hp : Filtered h p) (d : Nat) :
    TailDiv p d ((2:Int)^(weight d+h)) := by
  intro i hi
  exact Int.dvd_trans (power_dvd_power _ _ _ (by unfold weight; omega)) (hp i)

theorem filtered_translate (h : Nat) (p : P) (a : Int) (hp : Filtered h p) :
    Filtered h (translate a p) := by
  intro d
  exact tailDiv_translate p d _ a (filtered_tail h p hp d) d (by omega)

theorem filtered_dilate (h : Nat) (p : P) (a : Int) (hp : Filtered h p) :
    Filtered h (dilate a p) := by
  intro d
  rw [coeff_dilate]
  exact Int.dvd_trans (hp d) (Int.dvd_mul_left _ _)

theorem filtered_add (h : Nat) (p q : P) (hp : Filtered h p) (hq : Filtered h q) :
    Filtered h (add p q) := by
  intro d
  rw [coeff_add]
  exact Int.dvd_add (hp d) (hq d)


private theorem translate_low (p : P) (hp : TailDiv p 3 4) :
    (4:Int)∣coeff (translate 1 p) 1-(coeff p 1+2*coeff p 2) ∧
    (4:Int)∣coeff (translate 1 p) 2-coeff p 2 := by
  cases p with
  | nil => simp [translate]
  | cons a p =>
    cases p with
    | nil => simp [translate,add,scale,coeff]
    | cons b p =>
      cases p with
      | nil => simp [translate,add,scale,coeff]
      | cons c p =>
        have ht : TailDiv (translate 1 p) 0 4 :=
          tailDiv_translate p 0 4 1 (by
            intro i _
            exact hp (i+1+1+1) (by omega))
        obtain ⟨u,hu⟩ := ht 0 (by omega)
        obtain ⟨v,hv⟩ := ht 1 (by omega)
        obtain ⟨w,hw⟩ := ht 2 (by omega)
        simp only [translate_coeff_succ,translate_coeff_zero,coeff_succ,coeff_zero,Int.one_mul]
        rw [hu,hv,hw]
        constructor
        · exact ⟨v+3*u,by grind only⟩
        · exact ⟨w+3*v+3*u,by grind only⟩

/-- The unnormalized polynomial g(2t)+g(2t+1). -/
def averageNumerator (p : P) : P := dilate 2 (add p (translate 1 p))

theorem numerator_eval (p : P) (t : Int) :
    eval (averageNumerator p) t = eval p (2*t)+eval p (2*t+1) := by
  simp only [averageNumerator,eval_dilate,eval_add,eval_translate]

private theorem numerator_coeff (p : P) (d : Nat) :
    coeff (averageNumerator p) d = (2:Int)^d * coeff (add p (translate 1 p)) d :=
  coeff_dilate 2 _ d

theorem numerator_odd (p : P) (ho : Odd p) : Odd (averageNumerator p) := by
  intro t
  rw [numerator_eval,numerator_eval,
      show 2*(-1-t) = -1-(2*t+1) by grind only,
      show -1-(2*t+1)+1 = -1-2*t by grind only,ho,ho]
  grind only

private theorem translate_low_dvd (p : P) (hp : Filtered 0 p) :
    (4:Int) ∣ coeff (add p (translate 1 p)) 1 ∧
    (4:Int) ∣ coeff (add p (translate 1 p)) 2 := by
  have ht : TailDiv p 3 4 := filtered_tail 0 p hp 3
  obtain ⟨h1,h2⟩ := translate_low p ht
  obtain ⟨a,ha⟩ := hp 1
  obtain ⟨b,hb⟩ := hp 2
  change coeff p 1 = 2*a at ha
  change coeff p 2 = 2*b at hb
  obtain ⟨c,hc⟩ := h1
  obtain ⟨d,hd⟩ := h2
  simp only [coeff_add]
  constructor
  · exact ⟨a+b+c,by omega⟩
  · exact ⟨b+d,by omega⟩

/-- The integer controlling the rank-one reduction of the averaged polynomial. -/
def slope (p : P) : Int := coeff (add p (translate 1 p)) 1 / 4

theorem numerator_linear (p : P) (hp : Filtered 0 p) :
    coeff (averageNumerator p) 1 = 8*slope p := by
  rw [numerator_coeff]
  have h := Int.mul_ediv_cancel_of_dvd (translate_low_dvd p hp).1
  unfold slope
  omega

private theorem numerator_high (p : P) (hp : Filtered 0 p) (d : Nat) (hd : 2≤d) :
    (2:Int)^(weight d+3) ∣ coeff (averageNumerator p) d := by
  rw [numerator_coeff]
  by_cases h : d=2
  · subst d
    have hh := Int.mul_dvd_mul (Int.dvd_refl (4:Int)) (translate_low_dvd p hp).2
    exact hh
  · have hT := filtered_add 0 p (translate 1 p) hp (filtered_translate 0 p 1 hp) d
    have hm := Int.mul_dvd_mul (power_dvd_power 2 3 d (by omega)) hT
    rw [← Int.pow_add] at hm
    rwa [show 3+(weight d+0)=weight d+3 by omega] at hm

private theorem coeff_drop (p : P) (n d : Nat) :
    coeff (p.drop n) d = coeff p (n+d) := by
  induction n generalizing p with
  | zero => simp
  | succ n ih =>
    cases p with
    | nil => simp
    | cons a p =>
      have h : n+1+d=(n+d)+1 := by omega
      rw [h,coeff_succ,List.drop_succ_cons]
      exact ih p

private theorem eval_tail2 (p : P) (t : Int) :
    eval p t = coeff p 0 + t*coeff p 1 + t*t*eval (p.drop 2) t := by
  cases p with
  | nil => simp [eval]
  | cons a p =>
    cases p with
    | nil => simp [eval]
    | cons b p =>
      simp only [eval,coeff_zero,coeff_succ,List.drop_succ_cons,List.drop_zero]
      grind only

private theorem eval_dvd (p : P) (m t : Int) (hp : TailDiv p 0 m) :
    m ∣ eval p t := by
  induction p with
  | nil => exact Int.dvd_zero _
  | cons a p ih =>
    have h0 := hp 0 (by omega)
    have hT : TailDiv p 0 m := fun j _ => hp (j+1) (by omega)
    exact Int.dvd_add h0 (Int.dvd_trans (ih hT) (Int.dvd_mul_left _ _))

theorem numerator_constant (p : P) (hp : Filtered 0 p) (ho : Odd p) :
    ∃ z : Int, coeff (averageNumerator p) 0 = 4*slope p+8*z := by
  have hT : TailDiv ((averageNumerator p).drop 2) 0 16 := by
    intro d _
    rw [coeff_drop]
    exact Int.dvd_trans (power_dvd_power 2 4 (weight (2+d)+3) (by unfold weight; omega))
      (numerator_high p hp _ (by omega))
  obtain ⟨z,hz⟩ := eval_dvd _ 16 (-1) hT
  have he := numerator_odd p ho 0
  change eval (averageNumerator p) (-1) = -eval (averageNumerator p) 0 at he
  rw [eval_tail2 _ (-1),eval_zero,numerator_linear p hp,hz] at he
  refine ⟨-z,?_⟩
  omega

private theorem numerator_divisible (p : P) (hp : Filtered 0 p) (ho : Odd p) :
    TailDiv (averageNumerator p) 0 4 := by
  intro d _
  by_cases h0 : d=0
  · subst d
    obtain ⟨z,hz⟩ := numerator_constant p hp ho
    exact ⟨slope p + 2*z,by omega⟩
  by_cases h1 : d=1
  · subst d
    rw [numerator_linear p hp]
    exact ⟨2*slope p,by omega⟩
  exact Int.dvd_trans (power_dvd_power 2 2 (weight d+3) (by omega))
    (numerator_high p hp d (by omega))

def divide (m : Int) (p : P) : P := p.map (fun a => a/m)

theorem coeff_divide (m : Int) (p : P) (d : Nat) :
    coeff (divide m p) d = coeff p d / m := by
  exact coeff_map (f := fun x : Int => x/m) (Int.zero_ediv _) p d

private theorem eval_divide (p : P) (m t : Int) (hp : TailDiv p 0 m) :
    m*eval (divide m p) t = eval p t := by
  induction p with
  | nil => simp [eval,divide]
  | cons a p ih =>
    have he := Int.mul_ediv_cancel_of_dvd (hp 0 (by omega))
    change m*(a/m)=a at he
    have ht : TailDiv p 0 m := fun j _ => hp (j+1) (by omega)
    have h := ih ht
    change m*(a/m+t*eval (divide m p) t)=a+t*eval p t
    grind only

/-- The normalized averaging polynomial, admissible on filtered odd inputs. -/
def average (p : P) : P := divide 4 (averageNumerator p)

theorem average_eval (p : P) (hp : Filtered 0 p) (ho : Odd p) (t : Int) :
    4*eval (average p) t = eval p (2*t)+eval p (2*t+1) := by
  rw [← numerator_eval]
  exact eval_divide _ _ _ (numerator_divisible p hp ho)

theorem average_odd (p : P) (hp : Filtered 0 p) (ho : Odd p) : Odd (average p) := by
  intro t
  have h1 := eval_divide (averageNumerator p) 4 t (numerator_divisible p hp ho)
  have h2 := eval_divide (averageNumerator p) 4 (-1-t) (numerator_divisible p hp ho)
  rw [numerator_odd p ho t,← h1] at h2
  change 4*eval (average p) (-1-t) = -(4*eval (average p) t) at h2
  omega

def line (a : Int) : P := [a,2*a]

theorem line_filtered (a : Int) : Filtered 0 (line a) := by
  intro d
  cases d with
  | zero => exact Int.one_dvd _
  | succ d =>
    cases d with
    | zero => exact Int.dvd_mul_right _ _
    | succ d => exact Int.dvd_zero _

theorem line_odd (a : Int) : Odd (line a) := by
  intro t
  simp only [line,eval]
  grind only

theorem average_linear (p : P) (hp : Filtered 0 p) :
    coeff (average p) 1 = 2*slope p := by
  unfold average
  rw [coeff_divide,numerator_linear p hp]
  omega

/-- Rank-one reduction: modulo one more filtration level the image is
    slope(p) multiplied by the fixed odd linear polynomial 1+2t. -/
theorem average_rank_one (p : P) (hp : Filtered 0 p) (ho : Odd p) (d : Nat) :
    (2:Int)^(weight d+1) ∣ coeff (average p) d - coeff (line (slope p)) d := by
  by_cases h0 : d=0
  · subst d
    obtain ⟨z,hz⟩ := numerator_constant p hp ho
    unfold average
    rw [coeff_divide,hz]
    change (2:Int)∣(4*slope p+8*z)/4-slope p
    exact ⟨z,by omega⟩
  by_cases h1 : d=1
  · subst d
    rw [average_linear p hp]
    change (2:Int)^(weight 1+1) ∣ 2*slope p-2*slope p
    simp
  have hd : 2≤d := by omega
  have hz : coeff (line (slope p)) d=0 := by
    obtain ⟨j,rfl⟩ : ∃ j, d=j+1+1 := ⟨d-2,by omega⟩
    rfl
  rw [hz,Int.sub_zero]
  unfold average
  rw [coeff_divide]
  apply Int.dvd_ediv_of_mul_dvd
  have he : (2:Int)^(weight d+3) = (2:Int)^(weight d+1)*4 := by
    rw [show weight d+3=(weight d+1)+2 by omega,Int.pow_add]
    rfl
  rw [Int.mul_comm 4 _,← he]
  exact numerator_high p hp d hd

theorem average_filtered (p : P) (hp : Filtered 0 p) (ho : Odd p) :
    Filtered 0 (average p) := by
  intro d
  have h1 := line_filtered (slope p) d
  have h2 := Int.dvd_trans (power_dvd_power 2 (weight d+0) (weight d+1) (by omega))
    (average_rank_one p hp ho d)
  have h := Int.dvd_add h1 h2
  rwa [show coeff (line (slope p)) d +
    (coeff (average p) d-coeff (line (slope p)) d)=coeff (average p) d by grind only] at h


def difference (p q : P) : P := add p (scale (-1) q)

theorem coeff_difference (p q : P) (d : Nat) :
    coeff (difference p q) d = coeff p d-coeff q d := by
  rw [difference,coeff_add,coeff_scale]
  grind only

theorem eval_difference (p q : P) (t : Int) :
    eval (difference p q) t = eval p t-eval q t := by
  rw [difference,eval_add,eval_scale]
  grind only

theorem filtered_difference (h : Nat) (p q : P) (hp : Filtered h p) (hq : Filtered h q) :
    Filtered h (difference p q) := by
  intro d
  rw [coeff_difference]
  exact Int.dvd_sub (hp d) (hq d)

theorem odd_difference (p q : P) (hp : Odd p) (hq : Odd q) : Odd (difference p q) := by
  intro t
  rw [eval_difference,eval_difference,hp,hq]
  grind only

theorem filtered_mono (h k : Nat) (hk : h≤k) (p : P) (hp : Filtered k p) :
    Filtered h p := by
  intro d
  exact Int.dvd_trans (power_dvd_power _ _ _ (by omega)) (hp d)

theorem divide_filtered (h k : Nat) (p : P) (hp : Filtered (h+k) p) :
    Filtered k (divide ((2:Int)^h) p) := by
  intro d
  rw [coeff_divide]
  apply Int.dvd_ediv_of_mul_dvd
  rw [← Int.pow_add,show h+(weight d+k)=weight d+(h+k) by omega]
  exact hp d

theorem filtered_all (h : Nat) (p : P) (hp : Filtered h p) :
    TailDiv p 0 ((2:Int)^h) := by
  intro d _
  exact Int.dvd_trans (power_dvd_power _ _ _ (by omega)) (hp d)

theorem scale_divide (m : Int) (p : P) (hp : TailDiv p 0 m) :
    scale m (divide m p) = p := by
  induction p with
  | nil => rfl
  | cons a p ih =>
    have h0 := Int.mul_ediv_cancel_of_dvd (hp 0 (by omega))
    change m*(a/m)=a at h0
    have h1 : TailDiv p 0 m := fun j _ => hp (j+1) (by omega)
    change (m*(a/m))::scale m (divide m p)=a::p
    rw [h0,ih h1]

theorem odd_divide (m : Int) (p : P) (hm : m ≠ 0) (hd : TailDiv p 0 m) (ho : Odd p) :
    Odd (divide m p) := by
  intro t
  apply Int.eq_of_mul_eq_mul_left hm
  have h1 := eval_divide p m (-1-t) hd
  have h2 := eval_divide p m t hd
  rw [ho] at h1
  grind only

/-- The polynomial g(-1-t), before taking the odd part. -/
def reflect (p : P) : P := dilate (-1) (translate (-1) p)

theorem eval_reflect (p : P) (t : Int) : eval (reflect p) t = eval p (-1-t) := by
  rw [reflect,eval_dilate,eval_translate]
  congr 1
  grind only

theorem filtered_reflect (h : Nat) (p : P) (hp : Filtered h p) : Filtered h (reflect p) :=
  filtered_dilate h _ _ (filtered_translate h p _ hp)

/-- Twice the odd projection is integral and preserves the weighted filtration. -/
def oddNumerator (p : P) : P := difference p (reflect p)

theorem oddNumerator_eval (p : P) (t : Int) :
    eval (oddNumerator p) t = eval p t-eval p (-1-t) := by
  rw [oddNumerator,eval_difference,eval_reflect]

theorem oddNumerator_odd (p : P) : Odd (oddNumerator p) := by
  intro t
  rw [oddNumerator_eval,oddNumerator_eval,show (-1:Int)-(-1-t)=t by omega]
  grind only

theorem oddNumerator_filtered (h : Nat) (p : P) (hp : Filtered h p) :
    Filtered h (oddNumerator p) :=
  filtered_difference h _ _ hp (filtered_reflect h p hp)

def oddProjection (p : P) : P := divide 2 (oddNumerator p)

/-- Division by two loses at most one filtration step, with exact integer
    evaluation when one step of divisibility is available at input. -/
theorem odd_projection_loss (h : Nat) (p : P) (hp : Filtered (h+1) p) :
    Filtered h (oddProjection p) ∧ Odd (oddProjection p) ∧
    ∀ t, 2*eval (oddProjection p) t = eval p t-eval p (-1-t) := by
  have hN := oddNumerator_filtered (h+1) p hp
  have hQ : Filtered (1+h) (oddNumerator p) := by simpa only [Nat.add_comm] using hN
  have h2 : TailDiv (oddNumerator p) 0 2 := filtered_all 1 _ (filtered_mono 1 (h+1) (by omega) _ hN)
  refine ⟨divide_filtered 1 h _ hQ,
    odd_divide 2 _ (by decide) h2 (oddNumerator_odd p),?_⟩
  intro t
  rw [← oddNumerator_eval]
  exact eval_divide _ 2 _ h2

private theorem translate_scaled (c a : Int) (p : P) (d : Nat) :
    coeff (translate c (scale a p)) d = a*coeff (translate c p) d := by
  induction p generalizing d with
  | nil => simp [scale,translate]
  | cons b p ih =>
    change coeff (translate c ((a*b)::scale a p)) d = _
    cases d with
    | zero =>
      rw [translate_coeff_zero,translate_coeff_zero,ih]
      grind only
    | succ d =>
      rw [translate_coeff_succ,translate_coeff_succ,ih,ih]
      grind only

private theorem numerator_scaled (a : Int) (p : P) (d : Nat) :
    coeff (averageNumerator (scale a p)) d = a*coeff (averageNumerator p) d := by
  simp only [numerator_coeff,coeff_add,coeff_scale,translate_scaled]
  grind only

private theorem div4_scaled {x : Int} (h : (4:Int)∣x) (a : Int) :
    (a*x)/4 = a*(x/4) := by
  obtain ⟨b,hb⟩ := h
  rw [hb,show a*(4*b)=4*(a*b) by grind only,
    Int.mul_ediv_cancel_left _ (by decide),Int.mul_ediv_cancel_left _ (by decide)]

theorem slope_scaled (a : Int) (p : P) (hp : Filtered 0 p) :
    slope (scale a p) = a*slope p := by
  unfold slope
  have hr : coeff (add (scale a p) (translate 1 (scale a p))) 1 =
      a*coeff (add p (translate 1 p)) 1 := by
    simp only [coeff_add,coeff_scale,translate_scaled]
    grind only
  rw [hr,div4_scaled (translate_low_dvd p hp).1]

theorem average_scaled (a : Int) (p : P) (hp : Filtered 0 p) (ho : Odd p) (d : Nat) :
    coeff (average (scale a p)) d = a*coeff (average p) d := by
  simp only [average,coeff_divide,numerator_scaled]
  exact div4_scaled (numerator_divisible p hp ho d (by omega)) a

private theorem line_scaled (a b : Int) (d : Nat) :
    coeff (line (a*b)) d = a*coeff (line b) d := by
  cases d with
  | zero => rfl
  | succ d =>
    cases d with
    | zero =>
      change 2*(a*b)=a*(2*b)
      grind only
    | succ d => change 0 = a*0; grind only

/-- At every filtration level, averaging preserves the weighted odd space and
    improves the remainder after subtracting the fixed linear term by one step. -/
theorem average_filtered_rank_one (h : Nat) (p : P) (hp : Filtered h p) (ho : Odd p) :
    Filtered h (average p) ∧ Odd (average p) ∧
    (2:Int)^h ∣ slope p ∧ Filtered (h+1) (difference (average p) (line (slope p))) := by
  let a : Int := 2^h
  let q := divide a p
  have hD : TailDiv p 0 a := filtered_all h p hp
  have hA : a ≠ 0 := Int.ne_of_gt (Int.pow_pos (show (0:Int)<2 by decide))
  have hScale : scale a q=p := scale_divide a p hD
  have hq : Filtered 0 q := divide_filtered h 0 p hp
  have hqo : Odd q := odd_divide a p hA hD ho
  have hs : slope p=a*slope q := by rw [← hScale]; exact slope_scaled a q hq
  have hc (d : Nat) : coeff (average p) d=a*coeff (average q) d := by
    rw [← hScale]
    exact average_scaled a q hq hqo d
  refine ⟨?_,average_odd p (filtered_mono 0 h (by omega) p hp) ho,⟨_,hs⟩,?_⟩
  · intro d
    rw [hc]
    have hm := Int.mul_dvd_mul (Int.dvd_refl a) (average_filtered q hq hqo d)
    unfold a at hm
    rwa [← Int.pow_add,show h+(weight d+0)=weight d+h by omega] at hm
  · intro d
    rw [coeff_difference,hc,hs,line_scaled,← Int.mul_sub]
    have hm := Int.mul_dvd_mul (Int.dvd_refl a) (average_rank_one q hq hqo d)
    unfold a at hm
    rwa [← Int.pow_add,show h+(weight d+1)=weight d+(h+1) by omega] at hm

#print axioms odd_projection_loss
#print axioms average_eval
#print axioms average_filtered_rank_one


/-- Evaluated formal derivative with multiplier offset, at x = 1. -/
def momentAtOne (k : Nat) : P → Int
  | [] => 0
  | c::p => (k:Int)*c + momentAtOne (k+1) p

private theorem moment_shift (k : Nat) (p : P) :
    momentAtOne (k+1) p = eval p 1 + momentAtOne k p := by
  induction p generalizing k with
  | nil => rfl
  | cons c p ih =>
    simp only [momentAtOne,eval,Int.natCast_add]
    rw [ih (k+1)]
    grind only

private theorem translate_first_moment (p : P) :
    coeff (translate 1 p) 1 = momentAtOne 0 p := by
  induction p with
  | nil => rfl
  | cons c p ih =>
    rw [translate_coeff_succ,ih,← eval_zero,eval_translate]
    simp only [momentAtOne,Int.natCast_zero,Int.zero_mul,Int.zero_add,Int.one_mul]
    rw [moment_shift]
    grind only

/-- The scalar in the rank-one reduction is (g'(0)+g'(1))/4. -/
theorem slope_formula (p : P) :
    slope p = (coeff p 1+momentAtOne 0 p)/4 := by
  rw [slope,coeff_add,translate_first_moment]

/-- The linear odd section is fixed, at the level of exact integer polynomials. -/
theorem average_fixes_line (a : Int) : average (line a) = line a := by
  simp only [average,averageNumerator,line,translate,add,dilate,scale,divide,List.map_nil,List.map_cons]
  have h1 : (a+(a+(1*(2*a)+0)))/4 = a := by omega
  have h2 : 2*(2*a+(1*0+2*a))/4 = 2*a := by omega
  simp only [Int.mul_zero,Int.add_zero,Int.zero_add,Int.one_mul] at h1 h2 ⊢
  rw [h1,h2]

/-- Uniform coefficientwise congruence between polynomials, including zero padding. -/
def SameMod (m : Int) (p q : P) : Prop :=
  ∀ d, m ∣ coeff p d - coeff q d

private theorem dvd_times_left {m x : Int} (a : Int) (h : m∣x) : m∣a*x :=
  Int.dvd_trans h (Int.dvd_mul_left _ _)

theorem translate_sameMod (m a : Int) (p q : P) (h : SameMod m p q) :
    SameMod m (translate a p) (translate a q) := by
  induction p generalizing q with
  | nil =>
    have hQ : TailDiv q 0 m := by
      intro d _
      have hh := h d
      simpa only [coeff_nil,Int.zero_sub,Int.dvd_neg] using hh
    intro d
    simp only [translate,coeff_nil,Int.zero_sub,Int.dvd_neg]
    exact tailDiv_translate q 0 m a hQ d (by omega)
  | cons c p ih =>
    cases q with
    | nil =>
      have hP : TailDiv (c::p) 0 m := by
        intro d _
        have hh := h d
        simpa only [coeff_nil,Int.sub_zero] using hh
      intro d
      simp only [show translate a ([]:P)=[] from rfl,coeff_nil,Int.sub_zero]
      exact tailDiv_translate (c::p) 0 m a hP d (by omega)
    | cons b q =>
      have ht : SameMod m p q := fun d => h (d+1)
      have hi := ih q ht
      intro d
      cases d with
      | zero =>
        rw [translate_coeff_zero,translate_coeff_zero]
        have hc : m∣c-b := h 0
        have hw := Int.dvd_add hc (dvd_times_left a (hi 0))
        rwa [show c-b+a*(coeff (translate a p) 0-coeff (translate a q) 0) =
          c+a*coeff (translate a p) 0-(b+a*coeff (translate a q) 0) by grind only] at hw
      | succ d =>
        rw [translate_coeff_succ,translate_coeff_succ]
        have hw := Int.dvd_add (dvd_times_left a (hi (d+1))) (hi d)
        rwa [show a*(coeff (translate a p) (d+1)-coeff (translate a q) (d+1))+
          (coeff (translate a p) d-coeff (translate a q) d) =
          a*coeff (translate a p) (d+1)+coeff (translate a p) d-
          (a*coeff (translate a q) (d+1)+coeff (translate a q) d) by grind only] at hw

theorem dilate_sameMod (m a : Int) (p q : P) (h : SameMod m p q) :
    SameMod m (dilate a p) (dilate a q) := by
  intro d
  rw [coeff_dilate,coeff_dilate,← Int.mul_sub]
  exact dvd_times_left _ (h d)

theorem add_sameMod (m : Int) (p p' q q' : P) (h : SameMod m p p') (h' : SameMod m q q') :
    SameMod m (add p q) (add p' q') := by
  intro d
  rw [coeff_add,coeff_add]
  have he : coeff p d+coeff q d-(coeff p' d+coeff q' d) =
      (coeff p d-coeff p' d)+(coeff q d-coeff q' d) := by grind only
  rw [he]
  exact Int.dvd_add (h d) (h' d)

theorem numerator_sameMod (m : Int) (p q : P) (h : SameMod m p q) :
    SameMod m (averageNumerator p) (averageNumerator q) :=
  dilate_sameMod m 2 _ _ (add_sameMod m _ _ _ _ h (translate_sameMod m 1 _ _ h))

theorem eval_sameMod (m t : Int) (p q : P) (h : SameMod m p q) :
    m∣eval p t-eval q t := by
  induction p generalizing q with
  | nil =>
    have ht : TailDiv q 0 m := by
      intro i _
      have hh := h i
      simpa only [coeff_nil,Int.zero_sub,Int.dvd_neg] using hh
    simpa only [eval,Int.zero_sub,Int.dvd_neg] using eval_dvd q m t ht
  | cons a p ih =>
    cases q with
    | nil =>
      have ht : TailDiv (a::p) 0 m := by
        intro i _
        have hh := h i
        simpa only [coeff_nil,Int.sub_zero] using hh
      simpa only [eval,Int.sub_zero] using eval_dvd (a::p) m t ht
    | cons b q =>
      simp only [eval]
      have h0 : m∣a-b := h 0
      have h1 := ih q (fun d => h (d+1))
      have hx := Int.dvd_add h0 (dvd_times_left t h1)
      rwa [show a-b+t*(eval p t-eval q t)=a+t*eval p t-(b+t*eval q t) by grind only] at hx

/-- Polynomial truncations of an arbitrary infinite coefficient sequence. -/
def truncPoly (a : Nat→Int) (n : Nat) : P := (List.range n).map a

theorem coeff_truncPoly (a : Nat→Int) (n d : Nat) :
    coeff (truncPoly a n) d = if d<n then a d else 0 := by
  unfold coeff truncPoly
  rw [List.getD_eq_getElem?_getD,List.getElem?_map]
  split
  · rename_i hd
    rw [List.getElem?_range hd]
    rfl
  · rename_i hd
    have he : (List.range n)[d]?=none := List.getElem?_eq_none (by simpa using hd)
    rw [he]
    rfl

theorem truncPoly_sameMod (h : Nat) (a : Nat→Int)
    (ha : ∀ d, (2:Int)^(weight d+h)∣a d) (n N : Nat) (hn : n≤N) :
    SameMod ((2:Int)^(weight n+h)) (truncPoly a N) (truncPoly a n) := by
  intro d
  rw [coeff_truncPoly,coeff_truncPoly]
  by_cases hd : d<n
  · rw [if_pos (by omega),if_pos hd,Int.sub_self]
    exact Int.dvd_zero _
  rw [if_neg hd,Int.sub_zero]
  by_cases he : d<N
  · rw [if_pos he]
    exact Int.dvd_trans (power_dvd_power _ _ _ (by unfold weight; omega)) (ha d)
  · rw [if_neg he]
    exact Int.dvd_zero _

/-- Arbitrary weighted coefficient sequences admit compatible finite-prefix
approximations: translation, the averaging numerator and each fixed integer
evaluation inherit the uniform precision of the discarded tail. -/
theorem truncPoly_cauchy (h : Nat) (a : Nat→Int)
    (ha : ∀ d, (2:Int)^(weight d+h)∣a d) (n N : Nat) (hn : n≤N) (c t : Int) :
    SameMod ((2:Int)^(weight n+h)) (translate c (truncPoly a N)) (translate c (truncPoly a n)) ∧
    SameMod ((2:Int)^(weight n+h)) (averageNumerator (truncPoly a N)) (averageNumerator (truncPoly a n)) ∧
    (2:Int)^(weight n+h)∣eval (truncPoly a N) t - eval (truncPoly a n) t := by
  have hr := truncPoly_sameMod h a ha n N hn
  exact ⟨translate_sameMod _ c _ _ hr,numerator_sameMod _ _ _ hr,eval_sameMod _ t _ _ hr⟩

#print axioms slope_formula
#print axioms average_fixes_line
#print axioms truncPoly_cauchy

end WiesnerAveraging
