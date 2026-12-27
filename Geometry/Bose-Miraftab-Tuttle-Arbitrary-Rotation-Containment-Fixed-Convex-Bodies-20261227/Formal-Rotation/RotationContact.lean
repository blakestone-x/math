import Mathlib.Analysis.Calculus.BumpFunction.FiniteDimension
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Data.Fintype.Pi
import Mathlib.Analysis.Real.Pi.Bounds
import Mathlib.Tactic
noncomputable section
open Set Filter
open scoped Topology ContDiff
set_option maxHeartbeats 1000000
set_option linter.unusedTactic false
set_option linter.unreachableTactic false
set_option linter.unusedVariables false
set_option linter.unnecessarySeqFocus false
namespace RotationContact
def L (n : ℕ) : ℝ := (1/2)^n
def δ (n : ℕ) : ℝ := L n/(4*((2^n:ℕ):ℝ)+4)
def ε (n : ℕ) : ℝ := δ n/(10*((n:ℝ)+1))
def center (n : ℕ) (c : Fin (2^n)) : ℝ := L n+((c.val:ℝ)+1)*δ n
def angle (n : ℕ) (c : Fin (2^n)) (i : Fin n) : ℝ := center n c+((i.val:ℝ)+1)*ε n
def assignment (n : ℕ) : Fin (2^n) ≃ (Fin n→Bool) :=
  (Fintype.equivFinOfCardEq (by simp)).symm
def S0 : Set ℝ := {x | x=0 ∨ ∃ n : ℕ,0<n ∧ ∃ c : Fin (2^n),∃ i : Fin n,
    assignment n c i=true ∧ x=angle n c i}

theorem L_pos (n : ℕ) : 0<L n := by unfold L; positivity
theorem δ_pos (n : ℕ) : 0<δ n := by unfold δ; have := L_pos n; positivity
theorem ε_pos (n : ℕ) : 0<ε n := by unfold ε; have := δ_pos n; positivity
theorem angle_window (n : ℕ) (c : Fin (2^n)) (i : Fin n) :
    center n c < angle n c i ∧ angle n c i < center n c+δ n/2 := by
  have he := ε_pos n
  have hd := δ_pos n
  unfold angle
  constructor
  · have h : 0<((i.val:ℝ)+1)*ε n := by positivity
    linarith
  · have hi : (i.val:ℝ)+1≤n := by exact_mod_cast i.isLt
    have h := mul_le_mul_of_nonneg_right hi he.le
    have hh : (n:ℝ)*ε n < δ n/2 := by
      unfold ε
      have hden : 0<10*((n:ℝ)+1) := by positivity
      have he' : (n:ℝ)*(δ n/(10*((n:ℝ)+1)))=((n:ℝ)*δ n)/(10*((n:ℝ)+1)) := by ring
      rw [he']
      apply (div_lt_iff₀ hden).2
      nlinarith
    linarith

theorem angle_block (n : ℕ) (c : Fin (2^n)) (i : Fin n) :
    L n<angle n c i ∧ angle n c i<5*L n/4 := by
  have hd := δ_pos n
  obtain ⟨h1,h2⟩ := angle_window n c i
  unfold center at *
  have hc : (c.val:ℝ)+1≤((2^n:ℕ):ℝ) := by exact_mod_cast c.isLt
  have hh := mul_le_mul_of_nonneg_right hc hd.le
  have hid : ((2^n:ℕ):ℝ)*δ n+δ n/2<L n/4 := by
    unfold δ
    have hden : 0<4*((2^n:ℕ):ℝ)+4 := by positivity
    rw [div_div]
    have hL := L_pos n
    field_simp [hden.ne']
    nlinarith
  constructor
  · have h : 0<((c.val:ℝ)+1)*δ n := by positivity
    linarith
  · linarith

theorem L_half_bound {n m : ℕ} (h : n<m) : L m≤L n/2 := by
  unfold L
  have hh : (1/2:ℝ)^m≤(1/2:ℝ)^(n+1) := pow_le_pow_of_le_one (by norm_num) (by norm_num) (by omega)
  rw [pow_succ] at hh
  linarith

theorem angle_level_unique {n m : ℕ} (c : Fin (2^n)) (i : Fin n) (d : Fin (2^m)) (j : Fin m)
    (h : angle n c i=angle m d j) : n=m := by
  by_contra hn
  obtain ⟨h1,h2⟩ := angle_block n c i
  obtain ⟨h3,h4⟩ := angle_block m d j
  rcases lt_or_gt_of_ne hn with hnm|hmn
  · have hh := L_half_bound hnm
    linarith [L_pos n]
  · have hh := L_half_bound hmn
    linarith [L_pos m]

theorem window_unique {n : ℕ} (c d : Fin (2^n)) (i j : Fin n) (h : angle n c i=angle n d j) : c=d := by
  by_contra hne
  obtain ⟨h1,h2⟩ := angle_window n c i
  obtain ⟨h3,h4⟩ := angle_window n d j
  have hd := δ_pos n
  unfold center at *
  rcases lt_or_gt_of_ne hne with hh|hh
  · have hh' : (c.val:ℝ)+1≤d.val := by exact_mod_cast hh
    have hm := mul_le_mul_of_nonneg_right hh' hd.le
    nlinarith
  · have hh' : (d.val:ℝ)+1≤c.val := by exact_mod_cast hh
    have hm := mul_le_mul_of_nonneg_right hh' hd.le
    nlinarith

theorem index_unique {n : ℕ} (c : Fin (2^n)) (i j : Fin n) (h : angle n c i=angle n c j) : i=j := by
  unfold angle at h
  have he := ε_pos n
  have hh : (i.val:ℝ)=(j.val:ℝ) := by
    have hh' : ((i.val:ℝ)+1)*ε n=((j.val:ℝ)+1)*ε n := by linarith
    have := mul_right_cancel₀ he.ne' hh'
    linarith
  exact Fin.ext (by exact_mod_cast hh)

/-- The one fixed contact set has exactly the requested bit at every
coded location, including exclusion of all other levels and windows. -/
theorem exact_contact_bit {n : ℕ} (hn : 0<n) (c : Fin (2^n)) (i : Fin n) :
    angle n c i∈S0 ↔ assignment n c i=true := by
  constructor
  · intro h
    rcases h with h|⟨m,hm,d,j,hbit,he⟩
    · have hh := (angle_block n c i).1
      linarith [L_pos n]
    · have hnm := angle_level_unique c i d j he
      subst m
      have hcd := window_unique c d i j he
      subst d
      have hij := index_unique c i j he
      subst j
      exact hbit
  · intro h
    exact Or.inr ⟨n,hn,c,i,h,rfl⟩

theorem assignment_surjective (n : ℕ) (b : Fin n→Bool) :
    ∃ c : Fin (2^n),∀ i,assignment n c i=b i := by
  exact ⟨(assignment n).symm b,fun i=>congrFun ((assignment n).apply_symm_apply b) i⟩

theorem S0_bounds {x : ℝ} (hx : x∈S0) : 0≤x ∧ x≤5/8 := by
  rcases hx with rfl|⟨n,hn,c,i,_,rfl⟩
  · norm_num
  · obtain ⟨h1,h2⟩ := angle_block n c i
    have h : L n≤1/2 := by
      unfold L
      have hh : (1/2:ℝ)^n≤(1/2:ℝ)^1 := pow_le_pow_of_le_one (by norm_num) (by norm_num) (by omega)
      simpa using hh
    exact ⟨by linarith [L_pos n],by linarith⟩

def FiniteInitial (N : ℕ) : Set ℝ :=
  {0} ∪ ⋃ n : Fin N, ⋃ c : Fin (2^n.val), ⋃ i : Fin n.val, {angle n.val c i}
theorem finite_initial (N : ℕ) : (FiniteInitial N).Finite := by
  unfold FiniteInitial
  exact (finite_singleton _).union (finite_iUnion (fun n=>finite_iUnion (fun c=>finite_iUnion (fun i=>finite_singleton _))))
/-- The selected contact points before level N form a finite set. -/
def SelectedInitial (N : ℕ) : Set ℝ := S0∩FiniteInitial N
theorem selected_finite (N : ℕ) : (SelectedInitial N).Finite :=
  (finite_initial N).subset (inter_subset_right)

theorem contact_closed : IsClosed S0 := by
  apply isClosed_of_closure_subset
  intro x hx
  by_contra hxc
  have hx0 : x≠0 := fun h=>hxc (Or.inl h)
  have hxp : 0 < |x| := abs_pos.mpr hx0
  have ht := tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num : (0:ℝ)≤1/2) (by norm_num : (1/2:ℝ)<1)
  have hev : ∀ᶠ n : ℕ in atTop, L n < |x|/4 := by
    unfold L
    exact ht.eventually (gt_mem_nhds (by linarith))
  obtain ⟨N,hN⟩ := eventually_atTop.1 hev
  have hclosed := (selected_finite N).isClosed
  have hnot : x∉SelectedInitial N := fun hh=>hxc hh.1
  have hn : (SelectedInitial N)ᶜ∈𝓝 x := hclosed.isOpen_compl.mem_nhds hnot
  have hball : Metric.ball x (|x|/4)∈𝓝 x := Metric.ball_mem_nhds x (by linarith)
  have hmem := mem_closure_iff_nhds.1 hx
    ((SelectedInitial N)ᶜ∩Metric.ball x (|x|/4)) (inter_mem hn hball)
  obtain ⟨y,hy,hyS⟩ := hmem
  have hnot' : y∉SelectedInitial N := hy.1
  have hy0 : |y-x| < |x|/4 := by simpa [Metric.mem_ball,Real.dist_eq] using hy.2
  rcases hyS with h0|⟨n,hn',c,i,hbit,he⟩
  · subst y
    rw [zero_sub,abs_neg] at hy0
    linarith
  · by_cases hsmall : n<N
    · apply hnot'
      refine ⟨Or.inr ⟨n,hn',c,i,hbit,he⟩,Or.inr ?_⟩
      exact mem_iUnion.mpr ⟨⟨n,hsmall⟩,mem_iUnion.mpr ⟨c,mem_iUnion.mpr ⟨i,he⟩⟩⟩
    · have hLn := hN n (by omega)
      obtain ⟨h1,h2⟩ := angle_block n c i
      have hypos : 0≤y := by rw [he]; linarith [L_pos n]
      have hybound : |y| < 5*|x|/16 := by rw [abs_of_nonneg hypos,he]; linarith
      have hh : |x|≤|y-x|+|y| := by
        have he' : x=y-(y-x) := by ring
        calc
          _=|y-(y-x)| := congrArg abs he'
          _≤|y|+|y-x| := abs_sub _ _
          _=_ := by ring
      linarith


abbrev Point := ℝ×ℝ
def direction (t : ℝ) : Point := (Real.cos t,Real.sin t)
def normSq (v : Point) : ℝ := v.1^2+v.2^2
def scale (r : ℝ) (v : Point) : Point := (r*v.1,r*v.2)
def rot (α : ℝ) (v : Point) : Point :=
  (Real.cos α*v.1-Real.sin α*v.2,Real.sin α*v.1+Real.cos α*v.2)
def Contact : Set Point := direction '' S0 ∪ (fun p : Point=>-p) '' (direction '' S0)

theorem S0_compact : IsCompact S0 :=
  isCompact_Icc.of_isClosed_subset contact_closed (fun _ h=>S0_bounds h)
theorem contact_compact : IsCompact Contact := by
  have hc : IsCompact (direction '' S0) := S0_compact.image (by unfold direction; fun_prop)
  exact hc.union (hc.image (by fun_prop))
theorem contact_symmetric (v : Point) : -v∈Contact ↔ v∈Contact := by
  constructor
  · rintro (h|⟨p,hp,he⟩)
    · exact Or.inr ⟨-v,h,neg_neg v⟩
    · have hpv : p=v := by simpa using congrArg Neg.neg he
      exact Or.inl (hpv ▸ hp)
  · rintro (h|⟨p,hp,rfl⟩)
    · exact Or.inr ⟨v,h,rfl⟩
    · rw [neg_neg]; exact Or.inl hp

theorem direction_norm (t : ℝ) : normSq (direction t)=1 := by
  unfold normSq direction
  dsimp
  exact Real.cos_sq_add_sin_sq t

theorem direction_injective_small {x y : ℝ} (hx : x∈Icc 0 (5/8:ℝ)) (hy : y∈Icc 0 (5/8:ℝ))
    (h : direction x=direction y) : x=y := by
  have hh : Real.cos x=Real.cos y := congrArg Prod.fst h
  have hx' : x∈Icc 0 Real.pi := ⟨hx.1,by linarith [hx.2,Real.pi_gt_three]⟩
  have hy' : y∈Icc 0 Real.pi := ⟨hy.1,by linarith [hy.2,Real.pi_gt_three]⟩
  exact (Real.strictAntiOn_cos).injOn hx' hy' hh

theorem direction_cos_positive {x : ℝ} (hx : x∈Icc 0 (5/8:ℝ)) : 0<(direction x).1 := by
  change 0<Real.cos x
  exact Real.cos_pos_of_mem_Ioo ⟨by linarith [hx.1,Real.pi_gt_three],by linarith [hx.2,Real.pi_gt_three]⟩

theorem angle_bounds {n : ℕ} (hn : 0<n) (c : Fin (2^n)) (i : Fin n) :
    angle n c i∈Icc 0 (5/8:ℝ) := by
  obtain ⟨h1,h2⟩ := angle_block n c i
  have h : L n≤1/2 := by
    unfold L
    have hh : (1/2:ℝ)^n≤(1/2:ℝ)^1 := pow_le_pow_of_le_one (by norm_num) (by norm_num) (by omega)
    simpa using hh
  exact ⟨by linarith [L_pos n],by linarith⟩

theorem exact_direction_bit {n : ℕ} (hn : 0<n) (c : Fin (2^n)) (i : Fin n) :
    direction (angle n c i)∈Contact ↔ assignment n c i=true := by
  constructor
  · intro h
    rcases h with ⟨x,hx,he⟩|⟨p,⟨x,hx,hp⟩,he⟩
    · have hx' : x∈Icc 0 (5/8:ℝ) := S0_bounds hx
      have he' := direction_injective_small hx' (angle_bounds hn c i) he
      rw [he'] at hx
      exact (exact_contact_bit hn c i).1 hx
    · subst p
      have h1 := direction_cos_positive (S0_bounds hx)
      have h2 := direction_cos_positive (angle_bounds hn c i)
      have hh := congrArg Prod.fst he
      simp at hh
      linarith
  · intro h
    exact Or.inl ⟨angle n c i,(exact_contact_bit hn c i).2 h,rfl⟩

/-- One single global smooth nonnegative even deficit with exactly the
countably coded contact directions; obtained using the library smooth
support theorem for open sets of a finite-dimensional real vector space. -/
theorem smooth_contact_realization :
    ∃ φ : Point→ℝ,ContDiff ℝ ∞ φ ∧ (∀ v,0≤φ v ∧ φ v≤1) ∧
      (∀ v,φ (-v)=φ v) ∧ (∀ v,φ v=0 ↔ v∈Contact) := by
  obtain ⟨f,hf,hfd,hfr⟩ := contact_compact.isClosed.isOpen_compl.exists_contDiff_support_eq (n:=⊤)
  let φ : Point→ℝ := fun v=>(f v+f (-v))/2
  have hfr' : ∀ v,0≤f v ∧ f v≤1 := fun v=>hfr ⟨v,rfl⟩
  have hzero : ∀ v,f v=0 ↔ v∈Contact := by
    intro v
    have hh : v∈Function.support f ↔ v∈Contactᶜ := by rw [hf]
    simpa [Function.mem_support] using not_congr hh
  refine ⟨φ,?_,?_,?_,?_⟩
  · unfold φ
    exact ((hfd.add (hfd.comp contDiff_neg)).div_const 2)
  · intro v
    unfold φ
    constructor <;> linarith [(hfr' v).1,(hfr' v).2,(hfr' (-v)).1,(hfr' (-v)).2]
  · intro v
    unfold φ
    rw [neg_neg,add_comm]
  · intro v
    unfold φ
    constructor
    · intro h
      apply (hzero v).1
      linarith [(hfr' v).1,(hfr' (-v)).1]
    · intro h
      have h1 := (hzero v).2 h
      have h2 := (hzero (-v)).2 ((contact_symmetric v).2 h)
      rw [h1,h2]
      norm_num

def radial (φ : Point→ℝ) (η θ : ℝ) : ℝ := 1-η*φ (direction θ)
theorem radial_smooth (φ : Point→ℝ) (hφ : ContDiff ℝ ∞ φ) (η : ℝ) :
    ContDiff ℝ ∞ (radial φ η) := by
  have hd : ContDiff ℝ ∞ direction := by unfold direction; fun_prop
  unfold radial
  exact contDiff_const.sub (contDiff_const.mul (hφ.comp hd))
theorem direction_add_pi (x : ℝ) : direction (x+Real.pi)=-direction x := by
  unfold direction
  apply Prod.ext <;> simp
theorem radial_periodic (φ : Point→ℝ) (hφ : ∀ v,φ (-v)=φ v) (η : ℝ) :
    Function.Periodic (radial φ η) Real.pi := by
  intro x
  unfold radial
  rw [direction_add_pi,hφ]

def body (φ : Point→ℝ) (η : ℝ) : Set Point :=
  {p | ∃ v : Point,∃ ρ : ℝ,normSq v=1 ∧ 0≤ρ ∧ ρ≤1-η*φ v ∧ p=scale ρ v}

theorem normSq_scale (ρ : ℝ) (v : Point) : normSq (scale ρ v)=ρ^2*normSq v := by
  unfold normSq scale; dsimp; ring
theorem body_contact {φ : Point→ℝ} {η : ℝ} (hη : 0<η)
    (hnon : ∀ v,0≤φ v) (hzero : ∀ v,φ v=0 ↔ v∈Contact)
    (w : Point) (hw : normSq w=1) :
    w∈body φ η ↔ w∈Contact := by
  constructor
  · rintro ⟨v,ρ,hv,hρ,hbound,he⟩
    have hρ1 : ρ≤1 := by nlinarith [mul_nonneg hη.le (hnon v)]
    have he' := hw
    rw [he,normSq_scale,hv,mul_one] at he'
    have hρeq : ρ=1 := by nlinarith
    rw [hρeq] at he hbound
    have hv0 : φ v=0 := by nlinarith [mul_nonneg hη.le (hnon v)]
    have hh : w=v := by simpa [scale] using he
    rw [hh]
    exact (hzero v).1 hv0
  · intro h
    exact ⟨w,1,hw,by norm_num,by rw [(hzero w).2 h]; norm_num,by simp [scale]⟩

theorem body_in_disk {φ : Point→ℝ} {η : ℝ} (hη : 0≤η) (hnon : ∀ v,0≤φ v) :
    body φ η⊆{w | normSq w≤1} := by
  rintro w ⟨v,ρ,hv,hρ,hbound,rfl⟩
  change normSq (scale ρ v)≤1
  rw [normSq_scale,hv,mul_one]
  have hρ1 : ρ≤1 := by nlinarith [mul_nonneg hη (hnon v)]
  nlinarith
theorem body_symmetric (φ : Point→ℝ) (η : ℝ) (hφ : ∀ v,φ (-v)=φ v) :
    ∀ w∈body φ η,-w∈body φ η := by
  rintro w ⟨v,ρ,hv,hρ,hbound,rfl⟩
  refine ⟨-v,ρ,?_,hρ,?_,?_⟩
  · unfold normSq at *
    simpa using hv
  · rwa [hφ]
  · unfold scale; apply Prod.ext <;> simp

theorem rotation_direction (α θ : ℝ) : rot α (direction θ)=direction (α+θ) := by
  unfold rot direction
  apply Prod.ext <;> simp [Real.cos_add,Real.sin_add] <;> ring
theorem rotation_inverse (α : ℝ) (v : Point) : rot (-α) (rot α v)=v := by
  have hc := Real.cos_sq_add_sin_sq α
  unfold rot
  simp
  apply Prod.ext <;> dsimp <;> nlinarith [congrArg (v.1*·) hc,congrArg (v.2*·) hc]

def sample (n : ℕ) (i : Fin n) : Point := direction (((i.val:ℝ)+1)*ε n)
def Samples (n : ℕ) : Set Point := Set.range (sample n)
def rotated (K : Set Point) (α : ℝ) : Set Point := rot α '' K

theorem rotation_membership (K : Set Point) (α : ℝ) (w : Point) :
    w∈rotated K (-α) ↔ rot α w∈K := by
  constructor
  · rintro ⟨v,hv,rfl⟩
    have h := rotation_inverse (-α) v
    rw [neg_neg] at h
    rwa [h]
  · intro h
    exact ⟨rot α w,h,rotation_inverse α w⟩

theorem samples_injective {n : ℕ} (hn : 0<n) : Function.Injective (sample n) := by
  intro i j he
  let c : Fin (2^n) := ⟨0,by positivity⟩
  have hb (i : Fin n) : ((i.val:ℝ)+1)*ε n∈Icc 0 (5/8:ℝ) := by
    obtain ⟨h1,h2⟩ := angle_bounds hn c i
    have hc : 0<center n c := by unfold center; positivity [L_pos n,δ_pos n]
    unfold angle at h2
    exact ⟨by positivity [ε_pos n],by linarith⟩
  have hh := direction_injective_small (hb i) (hb j) he
  have he' : ((i.val:ℝ)+1)*ε n=((j.val:ℝ)+1)*ε n := hh
  have h := mul_right_cancel₀ (ε_pos n).ne' he'
  exact Fin.ext (by exact_mod_cast (show (i.val:ℝ)=j.val by linarith))

theorem shatter_bits {φ : Point→ℝ} {η : ℝ} (hη : 0<η)
    (hnon : ∀ v,0≤φ v) (hzero : ∀ v,φ v=0 ↔ v∈Contact)
    {n : ℕ} (hn : 0<n) (b : Fin n→Bool) :
    ∃ α : ℝ,∀ i : Fin n,sample n i∈rotated (body φ η) α ↔ b i=true := by
  obtain ⟨c,hc⟩ := assignment_surjective n b
  refine ⟨-center n c,fun i=>?_⟩
  rw [rotation_membership]
  have he : rot (center n c) (sample n i)=direction (angle n c i) := by
    unfold sample angle
    rw [rotation_direction]
  rw [he,body_contact hη hnon hzero _ (direction_norm _),exact_direction_bit hn c i,hc]

theorem all_subsets_shattered {φ : Point→ℝ} {η : ℝ} (hη : 0<η)
    (hnon : ∀ v,0≤φ v) (hzero : ∀ v,φ v=0 ↔ v∈Contact)
    {n : ℕ} (hn : 0<n) (A : Set Point) (hA : A⊆Samples n) :
    ∃ α : ℝ, Samples n∩rotated (body φ η) α=A := by
  classical
  let b : Fin n→Bool := fun i=>decide (sample n i∈A)
  obtain ⟨α,hα⟩ := shatter_bits hη hnon hzero hn b
  refine ⟨α,?_⟩
  ext w
  constructor
  · rintro ⟨⟨i,rfl⟩,hi⟩
    have h := (hα i).1 hi
    simpa [b] using h
  · intro hw
    obtain ⟨i,rfl⟩ := hA hw
    exact ⟨⟨i,rfl⟩,(hα i).2 (by simp [b,hw])⟩


theorem body_inner_disk {φ : Point→ℝ} {η : ℝ} (hη : 0≤η) (hη1 : η<1)
    (hφ : ∀ v,φ v≤1) :
    {w | normSq w≤(1-η)^2}⊆body φ η := by
  intro w hw
  let ρ:=Real.sqrt (normSq w)
  have hρ : 0≤ρ := Real.sqrt_nonneg _
  have hnorm : 0≤normSq w := by unfold normSq; positivity
  have he : ρ^2=normSq w := Real.sq_sqrt hnorm
  have hρ1 : ρ≤1-η := by
    change normSq w≤(1-η)^2 at hw
    nlinarith
  by_cases hρ0 : ρ=0
  · have hn : normSq w=0 := by rw [hρ0] at he; linarith
    have hw0 : w=(0,0) := by
      unfold normSq at hn
      exact Prod.ext (by nlinarith [sq_nonneg w.2]) (by nlinarith [sq_nonneg w.1])
    refine ⟨direction 0,0,direction_norm 0,le_rfl,?_,?_⟩
    · nlinarith [mul_le_mul_of_nonneg_left (hφ (direction 0)) hη]
    · rw [hw0]; simp [scale]
  · let v := scale (1/ρ) w
    have hv : normSq v=1 := by
      unfold v
      rw [normSq_scale,←he]
      field_simp
    refine ⟨v,ρ,hv,hρ,?_,?_⟩
    · exact hρ1.trans (by nlinarith [mul_le_mul_of_nonneg_left (hφ v) hη])
    · unfold v scale
      apply Prod.ext <;> dsimp <;> field_simp

theorem rotation_norm (α : ℝ) (v : Point) : normSq (rot α v)=normSq v := by
  have h := Real.cos_sq_add_sin_sq α
  unfold normSq rot
  dsimp
  nlinarith [congrArg (v.1^2*·) h,congrArg (v.2^2*·) h]
theorem rotated_in_disk (K : Set Point) (α : ℝ) (hK : K⊆{v | normSq v≤1}) :
    rotated K α⊆{v | normSq v≤1} := by
  rintro w ⟨v,hv,rfl⟩
  change normSq (rot α v)≤1
  rw [rotation_norm]
  exact hK hv

theorem unit_contact_frontier (K : Set Point) (hK : K⊆{v | normSq v≤1})
    (w : Point) (hw : normSq w=1) (hmem : w∈K) : w∈frontier K := by
  change w∈closure K \ interior K
  refine ⟨subset_closure hmem,?_⟩
  intro hinter
  let f := fun s : ℝ=>scale s w
  have hf : Continuous f := by unfold f scale; fun_prop
  have h1 : (1:ℝ)∈f⁻¹' interior K := by
    change scale 1 w∈interior K
    simpa [scale] using hinter
  have hopen : IsOpen (f⁻¹' interior K) := isOpen_interior.preimage hf
  obtain ⟨r,hr,hball⟩ := Metric.isOpen_iff.mp hopen 1 h1
  have hs : (1+r/2:ℝ)∈Metric.ball 1 r := by
    rw [Metric.mem_ball,Real.dist_eq]
    rw [abs_of_nonneg (by linarith)]
    linarith
  have hin := hK (interior_subset (hball hs))
  change normSq (scale (1+r/2) w)≤1 at hin
  rw [normSq_scale,hw,mul_one] at hin
  nlinarith

theorem samples_norm (n : ℕ) (i : Fin n) : normSq (sample n i)=1 := direction_norm _
theorem samples_card {n : ℕ} (hn : 0<n) :
    Nat.card (Samples n) = n := by
  classical
  have h : Nat.card (Samples n)=Nat.card (Fin n) :=
    Nat.card_congr (Equiv.ofInjective (sample n) (samples_injective hn)).symm
  simpa using h

/-- Actual simultaneous shattering by rotations of one fixed centrally
symmetric radial body, including all selected contacts on its frontier. -/
theorem actual_rotation_shattering {φ : Point→ℝ} {η : ℝ}
    (hη : 0<η) (hnon : ∀ v,0≤φ v) (hzero : ∀ v,φ v=0 ↔ v∈Contact)
    (n : ℕ) (hn : 0<n) (A : Set Point) (hA : A⊆Samples n) :
    ∃ α : ℝ,Samples n∩rotated (body φ η) α=A ∧ A⊆frontier (rotated (body φ η) α) := by
  obtain ⟨α,hα⟩ := all_subsets_shattered hη hnon hzero hn A hA
  refine ⟨α,hα,?_⟩
  intro w hw
  have h := hw
  rw [←hα] at h
  obtain ⟨⟨i,rfl⟩,hmem⟩ := h
  exact unit_contact_frontier _ (rotated_in_disk _ _ (body_in_disk hη.le hnon)) _ (samples_norm n i) hmem

def curvatureNumerator (r : ℝ→ℝ) (θ : ℝ) : ℝ :=
  (r θ)^2+2*(deriv r θ)^2-r θ*deriv (deriv r) θ
theorem positive_curvature_numerator (r : ℝ→ℝ) (θ : ℝ)
    (hr0 : 9/10≤r θ) (hr1 : r θ≤1) (hd : |deriv (deriv r) θ|≤1/10) :
    7/10≤curvatureNumerator r θ := by
  have hd' := (abs_le.mp hd).2
  have hmul := mul_le_mul_of_nonneg_left hd' (show 0≤r θ by linarith)
  unfold curvatureNumerator
  nlinarith [sq_nonneg (deriv r θ)]

/-- The actual radial graph can be made smooth, periodic and uniformly
small in its first two derivatives on one full angular circuit. -/
theorem radial_small_C2 (φ : Point→ℝ) (hφ : ContDiff ℝ ∞ φ) (hf : ∀ v,0≤φ v ∧ φ v≤1)
    (τ : ℝ) (hτ : 0<τ) :
    ∃ η : ℝ,0<η ∧ η<min τ (1/10) ∧
      (∀ θ∈Icc 0 (2*Real.pi),9/10≤radial φ η θ ∧ radial φ η θ≤1 ∧
        |deriv (radial φ η) θ|<τ ∧ |deriv (deriv (radial φ η)) θ|<min τ (1/10)) := by
  let ψ : ℝ→ℝ := fun x=>φ (direction x)
  have hψ : ContDiff ℝ ∞ ψ := hφ.comp (by unfold direction; fun_prop)
  have hψ' := (contDiff_infty_iff_deriv.mp hψ).2
  have hψ'' := (contDiff_infty_iff_deriv.mp hψ').2
  have h1 : BddAbove ((fun x=>|deriv ψ x|) '' Icc 0 (2*Real.pi)) :=
    isCompact_Icc.bddAbove_image (hψ'.continuous.abs.continuousOn)
  have h2 : BddAbove ((fun x=>|deriv (deriv ψ) x|) '' Icc 0 (2*Real.pi)) :=
    isCompact_Icc.bddAbove_image (hψ''.continuous.abs.continuousOn)
  obtain ⟨B1,hB1⟩ := h1
  obtain ⟨B2,hB2⟩ := h2
  let B:=max 1 (max B1 B2)
  have hB : 1≤B := le_max_left _ _
  have hB' : 0<B := by linarith
  have hb1 : B1≤B := (le_max_left _ _).trans (le_max_right _ _)
  have hb2 : B2≤B := (le_max_right _ _).trans (le_max_right _ _)
  let η := min τ (1/10)/(2*B)
  have hmin : 0<min τ (1/10) := lt_min hτ (by norm_num)
  have hη : 0<η := by unfold η; positivity
  have hη' : η<min τ (1/10) := by
    unfold η
    apply (div_lt_iff₀ (by positivity)).2
    nlinarith [mul_pos hmin (show 0<2*B-1 by linarith)]
  have hηB : η*B=min τ (1/10)/2 := by unfold η; field_simp
  refine ⟨η,hη,hη',?_⟩
  intro θ hθ
  have hc1 : |deriv ψ θ|≤B := (hB1 ⟨θ,hθ,rfl⟩).trans hb1
  have hc2 : |deriv (deriv ψ) θ|≤B := (hB2 ⟨θ,hθ,rfl⟩).trans hb2
  have hηsmall : η<1/10 := hη'.trans_le (min_le_right _ _)
  have he1 : deriv (radial φ η) = fun x=>-η*deriv ψ x := by
    funext x
    have h := (hasDerivAt_const x (1:ℝ)).sub ((hψ.differentiable (by simp) x).hasDerivAt.const_mul η)
    have hd : HasDerivAt (radial φ η) (-η*deriv ψ x) x := by
      convert h using 1 <;> ring
    exact hd.deriv
  have he2 : deriv (deriv (radial φ η)) θ=-η*deriv (deriv ψ) θ := by
    rw [he1]
    exact ((hψ'.differentiable (by simp) θ).hasDerivAt.const_mul (-η)).deriv
  refine ⟨?_,?_,?_,?_⟩
  · unfold radial
    nlinarith [mul_le_mul_of_nonneg_left (hf (direction θ)).2 hη.le]
  · unfold radial
    nlinarith [mul_nonneg hη.le (hf (direction θ)).1]
  · rw [he1,abs_mul,abs_neg,abs_of_pos hη]
    have hh := mul_le_mul_of_nonneg_left hc1 hη.le
    have hm := min_le_left τ (1/10:ℝ)
    linarith
  · rw [he2,abs_mul,abs_neg,abs_of_pos hη]
    have hh := mul_le_mul_of_nonneg_left hc2 hη.le
    linarith

def curve (r : ℝ→ℝ) (θ : ℝ) : Point := scale (r θ) (direction θ)
def velocity (r : ℝ→ℝ) (θ : ℝ) : Point :=
  (deriv r θ*Real.cos θ-r θ*Real.sin θ,
   deriv r θ*Real.sin θ+r θ*Real.cos θ)
def acceleration (r : ℝ→ℝ) (θ : ℝ) : Point :=
  ((deriv (deriv r) θ-r θ)*Real.cos θ-2*deriv r θ*Real.sin θ,
   (deriv (deriv r) θ-r θ)*Real.sin θ+2*deriv r θ*Real.cos θ)
def det (v w : Point) : ℝ := v.1*w.2-v.2*w.1

theorem curve_actual_derivatives (r : ℝ→ℝ) (hr : ContDiff ℝ ∞ r) (θ : ℝ) :
    deriv (fun t=>(curve r t).1) θ=(velocity r θ).1 ∧
    deriv (fun t=>(curve r t).2) θ=(velocity r θ).2 := by
  have hd := (hr.differentiable (by simp) θ).hasDerivAt
  unfold curve velocity scale direction
  exact ⟨by simpa [sub_eq_add_neg,mul_neg] using (hd.mul (Real.hasDerivAt_cos θ)).deriv,
    (hd.mul (Real.hasDerivAt_sin θ)).deriv⟩

theorem velocity_actual_derivatives (r : ℝ→ℝ) (hr : ContDiff ℝ ∞ r) (θ : ℝ) :
    deriv (fun t=>(velocity r t).1) θ=(acceleration r θ).1 ∧
    deriv (fun t=>(velocity r t).2) θ=(acceleration r θ).2 := by
  have hd := (hr.differentiable (by simp) θ).hasDerivAt
  have hrd := (contDiff_infty_iff_deriv.mp hr).2
  have hd2 := (hrd.differentiable (by simp) θ).hasDerivAt
  have h1 := ((hd2.mul (Real.hasDerivAt_cos θ)).sub (hd.mul (Real.hasDerivAt_sin θ))).deriv
  have h2 := ((hd2.mul (Real.hasDerivAt_sin θ)).add (hd.mul (Real.hasDerivAt_cos θ))).deriv
  unfold velocity acceleration
  constructor
  · convert h1 using 1 <;> ring
  · convert h2 using 1 <;> ring

theorem speed_squared (r : ℝ→ℝ) (θ : ℝ) :
    normSq (velocity r θ)=(r θ)^2+(deriv r θ)^2 := by
  unfold normSq velocity
  dsimp
  have h := Real.cos_sq_add_sin_sq θ
  nlinarith [congrArg ((r θ)^2*·) h,congrArg ((deriv r θ)^2*·) h]

theorem determinant_curvature (r : ℝ→ℝ) (θ : ℝ) :
    det (velocity r θ) (acceleration r θ)=curvatureNumerator r θ := by
  unfold det velocity acceleration curvatureNumerator
  dsimp
  have h := Real.cos_sq_add_sin_sq θ
  nlinarith [congrArg ((r θ)^2*·) h,congrArg ((deriv r θ)^2*·) h,
    congrArg (r θ*deriv (deriv r) θ*·) h]

def curvature (r : ℝ→ℝ) (θ : ℝ) : ℝ :=
  det (velocity r θ) (acceleration r θ)/(normSq (velocity r θ))^(3/2:ℝ)
theorem curvature_positive_uniform (r : ℝ→ℝ) (θ : ℝ)
    (hr0 : 9/10≤r θ) (hr1 : r θ≤1)
    (hd1 : |deriv r θ|≤1/10) (hd2 : |deriv (deriv r) θ|≤1/10) :
    (7/10)/((101/100:ℝ)^(3/2:ℝ))≤curvature r θ := by
  have hnum := positive_curvature_numerator r θ hr0 hr1 hd2
  have hh : 0<normSq (velocity r θ) := by
    rw [speed_squared]
    nlinarith [sq_nonneg (deriv r θ)]
  have hden : normSq (velocity r θ)≤101/100 := by
    rw [speed_squared]
    have h1 : (r θ)^2≤1 := by nlinarith
    have h2 : (deriv r θ)^2≤1/100 := by
      obtain ⟨h2,h3⟩ := abs_le.mp hd1
      nlinarith [mul_nonneg (show 0≤1/10-deriv r θ by linarith) (show 0≤1/10+deriv r θ by linarith)]
    linarith
  unfold curvature
  rw [determinant_curvature]
  calc
    _≤(7/10)/((normSq (velocity r θ))^(3/2:ℝ)) :=
      div_le_div_of_nonneg_left (by norm_num) (Real.rpow_pos_of_pos hh _) (Real.rpow_le_rpow hh.le hden (by norm_num))
    _≤_ := div_le_div_of_nonneg_right hnum (Real.rpow_nonneg hh.le _)

/-- One fixed smooth centrally symmetric radial body with exact rotation
shattering, arbitrarily small radius and first/second derivative deficit,
and explicitly uniformly positive signed curvature on a full circuit.
The planar convexity implication from the simple regular positively
curved radial boundary is the separate classical geometric step. -/
theorem smooth_rotation_shattering (τ : ℝ) (hτ : 0<τ) :
    ∃ (φ : Point→ℝ) (η : ℝ),0<η ∧ η<min τ (1/10) ∧ ContDiff ℝ ∞ (radial φ η) ∧
      Function.Periodic (radial φ η) Real.pi ∧
      (∀ w∈body φ η,-w∈body φ η) ∧
      ({w | normSq w≤(1-η)^2}⊆body φ η) ∧
      body φ η⊆{w|normSq w≤1} ∧
      (∀ θ∈Icc 0 (2*Real.pi), (7/10)/((101/100:ℝ)^(3/2:ℝ))≤curvature (radial φ η) θ) ∧
      (∀ n : ℕ,0<n → Nat.card (Samples n)=n ∧
        ∀ A⊆Samples n,∃ α : ℝ,Samples n∩rotated (body φ η) α=A ∧
          A⊆frontier (rotated (body φ η) α)) := by
  obtain ⟨φ,hφ,hfr,hsym,hzero⟩ := smooth_contact_realization
  obtain ⟨η,hη,hη',hsmall⟩ := radial_small_C2 φ hφ hfr (min τ (1/10)) (lt_min hτ (by norm_num))
  have hη'' : η<min τ (1/10) := hη'.trans_le (min_le_left _ _)
  have hη1 : η<1 := by linarith [hη''.trans_le (min_le_right τ (1/10))]
  refine ⟨φ,η,hη,hη'',radial_smooth φ hφ η,radial_periodic φ hsym η,body_symmetric φ η hsym,
    body_inner_disk hη.le hη1 (fun v=>(hfr v).2),body_in_disk hη.le (fun v=>(hfr v).1),?_,?_⟩
  · intro θ hθ
    obtain ⟨hr0,hr1,hd1,hd2⟩ := hsmall θ hθ
    exact curvature_positive_uniform _ _ hr0 hr1 (hd1.le.trans (min_le_right _ _)) (hd2.le.trans (min_le_right _ _))
  · intro n hn
    exact ⟨samples_card hn,fun A hA=>actual_rotation_shattering hη (fun v=>(hfr v).1) hzero n hn A hA⟩
#print axioms L_pos
#print axioms angle_window
#print axioms angle_block
#print axioms L_half_bound
#print axioms angle_level_unique
#print axioms window_unique
#print axioms index_unique
#print axioms exact_contact_bit
#print axioms assignment_surjective
#print axioms S0_bounds
#print axioms finite_initial
#print axioms selected_finite
#print axioms contact_closed
#print axioms S0_compact
#print axioms contact_compact
#print axioms contact_symmetric
#print axioms direction_norm
#print axioms direction_injective_small
#print axioms direction_cos_positive
#print axioms angle_bounds
#print axioms exact_direction_bit
#print axioms smooth_contact_realization
#print axioms radial_smooth
#print axioms direction_add_pi
#print axioms radial_periodic
#print axioms normSq_scale
#print axioms body_contact
#print axioms body_in_disk
#print axioms body_symmetric
#print axioms rotation_direction
#print axioms rotation_inverse
#print axioms rotation_membership
#print axioms samples_injective
#print axioms shatter_bits
#print axioms all_subsets_shattered
#print axioms body_inner_disk
#print axioms rotation_norm
#print axioms rotated_in_disk
#print axioms unit_contact_frontier
#print axioms samples_norm
#print axioms samples_card
#print axioms actual_rotation_shattering
#print axioms positive_curvature_numerator
#print axioms radial_small_C2
#print axioms curve_actual_derivatives
#print axioms velocity_actual_derivatives
#print axioms speed_squared
#print axioms determinant_curvature
#print axioms curvature_positive_uniform
#print axioms smooth_rotation_shattering
end RotationContact



