import Counts
namespace MIS

def Bound (E x y : ℝ) : Prop := 0≤x ∧ x≤y ∧ y≤E*x

theorem bound_zero (E : ℝ) : Bound E 0 0 := by simp [Bound]
theorem bound_one (E : ℝ) (hE : 1≤E) : Bound E 1 1 := by simpa [Bound] using hE

theorem bound_add {E x y u v : ℝ} (h1 : Bound E x y) (h2 : Bound E u v) :
    Bound E (x+u) (y+v) := by
  rcases h1 with ⟨hx,hy,hz⟩
  rcases h2 with ⟨hu,hv,hw⟩
  exact ⟨by linarith,by linarith,by linarith [mul_add E x u]⟩

theorem bound_mul {E F x y u v : ℝ} (hE : 0≤E) (_hF : 0≤F)
    (h1 : Bound E x y) (h2 : Bound F u v) :
    Bound (E*F) (x*u) (y*v) := by
  rcases h1 with ⟨hx,hy,hz⟩
  rcases h2 with ⟨hu,hv,hw⟩
  refine ⟨mul_nonneg hx hu,mul_le_mul hy hv hu (hx.trans hy),?_⟩
  calc
    _ ≤ (E*x)*(F*u) := mul_le_mul hz hw (hu.trans hv) (mul_nonneg hE hx)
    _ = _ := by ring

theorem bound_compose {E F x y z : ℝ} (hF : 0≤F)
    (h1 : Bound E x y) (h2 : Bound F y z) :
    Bound (E*F) x z := by
  rcases h1 with ⟨hx,hy,hz⟩
  rcases h2 with ⟨_,hyz,hzz⟩
  refine ⟨hx,hy.trans hyz,hzz.trans ?_⟩
  calc
    F*y ≤ F*(E*x) := mul_le_mul_of_nonneg_left hz hF
    _ = (E*F)*x := by ring

theorem bound_zero_iff {E x y : ℝ} (h : Bound E x y) : y=0 ↔ x=0 := by
  rcases h with ⟨hx,hy,hz⟩
  constructor
  · intro h; linarith
  · intro h; simp [h] at hz hy; linarith

def TripleBound (E : ℝ) (x y : Triple ℝ) : Prop :=
  Bound E x.a y.a ∧ Bound E x.b y.b ∧ Bound E x.c y.c

theorem pin_bound (E : ℝ) (p : Option Bool) (x y : Triple ℝ)
    (h : TripleBound E x y) : TripleBound E (pin p x) (pin p y) := by
  rcases h with ⟨ha,hb,hc⟩
  cases p with
  | none => exact ⟨ha,hb,hc⟩
  | some b =>
    cases b
    · exact ⟨bound_zero E,hb,hc⟩
    · exact ⟨ha,bound_zero E,bound_zero E⟩

structure Child where
  exact : Triple ℝ
  rounded : Triple ℝ
  size : ℕ

def budget (E : ℝ) (xs : List Child) : ℝ := E^((xs.map Child.size).sum)

theorem budget_nonneg (E : ℝ) (hE : 0≤E) (xs : List Child) :
    0≤budget E xs := by unfold budget; positivity

theorem budget_cons (E : ℝ) (c : Child) (xs : List Child) :
    budget E (c::xs) = E^c.size*budget E xs := by
  simp [budget,pow_add]

/- All four positive child expressions have the exact disjoint-child
   error budget, despite arbitrary degree and zero counts. -/
theorem child_products_bound (E : ℝ) (hE : 1≤E) (xs : List Child)
    (h : ∀c∈xs, TripleBound (E^c.size) c.exact c.rounded) :
    Bound (budget E xs) (abProduct (xs.map Child.exact)) (abProduct (xs.map Child.rounded)) ∧
    Bound (budget E xs) (bProduct (xs.map Child.exact)) (bProduct (xs.map Child.rounded)) ∧
    Bound (budget E xs) (bcProduct (xs.map Child.exact)) (bcProduct (xs.map Child.rounded)) ∧
    Bound (budget E xs) (firstOccupied (xs.map Child.exact)) (firstOccupied (xs.map Child.rounded)) := by
  induction xs with
  | nil =>
    simp [budget,abProduct,bProduct,bcProduct,firstOccupied,Bound]
  | cons c xs ih =>
    obtain ⟨ca,cb,cc⟩ := h c (List.mem_cons_self)
    obtain ⟨hab,hb,hbc,hfirst⟩ := ih (fun d hd => h d (List.mem_cons_of_mem c hd))
    have h1 : 0≤E^c.size := pow_nonneg (by linarith) _
    have h2 : 0≤budget E xs := budget_nonneg E (by linarith) xs
    simp only [budget_cons,List.map_cons,abProduct,bProduct,bcProduct,firstOccupied]
    exact ⟨bound_mul h1 h2 (bound_add ca cb) hab,bound_mul h1 h2 cb hb,
      bound_mul h1 h2 (bound_add cb cc) hbc,
      bound_add (bound_mul h1 h2 ca hab) (bound_mul h1 h2 cb hfirst)⟩

theorem local_count_bound (E : ℝ) (hE : 1≤E) (xs : List Child)
    (h : ∀c∈xs,TripleBound (E^c.size) c.exact c.rounded) (p : Option Bool) :
    TripleBound (budget E xs)
      (pin p (localCount (xs.map Child.exact)))
      (pin p (localCount (xs.map Child.rounded))) := by
  obtain ⟨_,hb,hbc,hfirst⟩ := child_products_bound E hE xs h
  exact pin_bound _ _ _ _ ⟨hbc,hfirst,hb⟩

/- One upward rounding at the parent after exact dyadic evaluation
   increases the exponent by one actual vertex. -/
theorem rounded_parent_budget (E : ℝ) (hE : 1≤E) (xs : List Child)
    (h : ∀c∈xs,TripleBound (E^c.size) c.exact c.rounded)
    (p : Option Bool) (out : Triple ℝ)
    (hr : TripleBound E (pin p (localCount (xs.map Child.rounded))) out) :
    TripleBound (E^((xs.map Child.size).sum+1))
      (pin p (localCount (xs.map Child.exact))) out := by
  obtain ⟨ha,hb,hc⟩ := local_count_bound E hE xs h p
  obtain ⟨ra,rb,rc⟩ := hr
  rw [pow_succ]
  exact ⟨bound_compose (by linarith) ha ra,bound_compose (by linarith) hb rb,
    bound_compose (by linarith) hc rc⟩

theorem cdf_error {E a b A B : ℝ} (hE : 1≤E) (hb : 0<b)
    (ha : Bound E a A) (hden : Bound E b B)
    (hle : a≤b) (hLE : A≤B) :
    |A/B-a/b|≤E-1 := by
  obtain ⟨ha0,ha1,ha2⟩ := ha
  obtain ⟨_,hb1,hb2⟩ := hden
  have hbB : 0<B := hb.trans_le hb1
  have haA : 0≤A := ha0.trans ha1
  have hq : a/b≤1 := (div_le_one hb).2 hle
  have hQ : A/B≤1 := (div_le_one hbB).2 hLE
  have hu : A/B≤E*(a/b) := calc
    _ ≤ A/b := div_le_div_of_nonneg_left haA hb hb1
    _ ≤ _ := by rw [←mul_div_assoc]; exact div_le_div_of_nonneg_right ha2 hb.le
  have hl : a/b≤E*(A/B) := by
    have hc : a*B≤(E*A)*b := calc
      _ ≤ a*(E*b) := mul_le_mul_of_nonneg_left hb2 ha0
      _ ≤ A*(E*b) := mul_le_mul_of_nonneg_right ha1 (by positivity)
      _ = _ := by ring
    rw [←mul_div_assoc]
    exact (div_le_div_iff₀ hb hbB).2 hc
  apply abs_le.mpr
  constructor
  · have hh := mul_le_mul_of_nonneg_left hQ (show 0≤E-1 by linarith)
    linarith
  · have hh := mul_le_mul_of_nonneg_left hq (show 0≤E-1 by linarith)
    linarith

theorem pow_times_one_sub (δ : ℝ) (hδ : 0≤δ) (n : ℕ)
    (hn : (n:ℝ)*δ≤1) : (1+δ)^n*(1-(n:ℝ)*δ)≤1 := by
  induction n with
  | zero => simp
  | succ n ih =>
    have hn' : (n:ℝ)*δ≤1 := by push_cast at hn; nlinarith
    have h1 := ih hn'
    have h2 : (1+δ)*(1-((n+1:ℕ):ℝ)*δ)≤1-(n:ℝ)*δ := by
      push_cast
      nlinarith [mul_nonneg (show 0≤(n:ℝ)+1 by positivity) (sq_nonneg δ)]
    rw [pow_succ,mul_assoc]
    exact (mul_le_mul_of_nonneg_left h2 (by positivity)).trans h1

theorem accumulated_error (δ : ℝ) (hδ : 0≤δ) (n : ℕ)
    (hn : (n:ℝ)*δ≤1/2) : (1+δ)^n-1≤2*n*δ := by
  have h0 : 0≤(n:ℝ)*δ := by positivity
  have h1 := pow_times_one_sub δ hδ n (by linarith)
  have hpos : 0<1-(n:ℝ)*δ := by linarith
  have h2 : (1+δ)^n≤1/(1-(n:ℝ)*δ) := (le_div_iff₀ hpos).2 h1
  have h3 : 1/(1-(n:ℝ)*δ)≤1+2*(n:ℝ)*δ := by
    apply (div_le_iff₀ hpos).2
    nlinarith [mul_nonneg h0 (show 0≤1-2*(n:ℝ)*δ by linarith)]
  linarith

end MIS

#print axioms MIS.bound_zero
#print axioms MIS.bound_one
#print axioms MIS.bound_add
#print axioms MIS.bound_mul
#print axioms MIS.bound_compose
#print axioms MIS.bound_zero_iff
#print axioms MIS.pin_bound
#print axioms MIS.budget_nonneg
#print axioms MIS.budget_cons
#print axioms MIS.child_products_bound
#print axioms MIS.local_count_bound
#print axioms MIS.rounded_parent_budget
#print axioms MIS.cdf_error
#print axioms MIS.pow_times_one_sub
#print axioms MIS.accumulated_error

