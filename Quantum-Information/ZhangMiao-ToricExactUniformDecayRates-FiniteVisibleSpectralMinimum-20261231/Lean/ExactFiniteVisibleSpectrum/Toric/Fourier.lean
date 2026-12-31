import Toric.Seam
import Mathlib.Data.ZMod.Basic

namespace Toric
open scoped BigOperators
set_option linter.unusedSectionVars false
set_option linter.unnecessarySeqFocus false
variable {n : ℕ}

abbrev State (n : ℕ) := Vert n → ZMod 2

def zbit (b : Bool) : ZMod 2 := if b then 1 else 0

def sign (z : ZMod 2) : ℝ := if z=0 then 1 else -1

theorem sign_mul (a b : ZMod 2) : sign (a+b) = sign a*sign b := by
  fin_cases a <;> fin_cases b
  · change sign ((0:ZMod 2)+0) = sign 0*sign 0
    norm_num [sign]
  · change sign ((0:ZMod 2)+1) = sign 0*sign 1
    norm_num [sign]
  · change sign ((1:ZMod 2)+0) = sign 1*sign 0
    norm_num [sign]
  · change sign ((1:ZMod 2)+1) = sign 1*sign 1
    rw [show (1:ZMod 2)+1=0 by decide]
    norm_num [sign]

theorem sign_zbit (b : Bool) : sign (zbit b) = if b then -1 else 1 := by
  cases b <;> norm_num [sign,zbit]

theorem zbit_xor (a b : Bool) : zbit (Bool.xor a b) = zbit a+zbit b := by
  cases a <;> cases b <;> decide

def delta (v : Vert n) : State n := fun w => if w=v then 1 else 0

def toggle (s : State n) (e : Edge n) : State n := s+delta (tail e)+delta (head e)

def pair (T : Vert n → Bool) (s : State n) : ZMod 2 := ∑ v,zbit (T v)*s v

def Fourier (T : Vert n → Bool) (s : State n) : ℝ := sign (pair T s)

theorem pair_add (T : Vert n → Bool) (s t : State n) :
    pair T (s+t) = pair T s+pair T t := by
  simp [pair,mul_add,Finset.sum_add_distrib]

theorem pair_delta (T : Vert n → Bool) (v : Vert n) :
    pair T (delta v) = zbit (T v) := by
  simp [pair,delta,mul_ite]

theorem Fourier_zero (T : Vert n → Bool) : Fourier T 0=1 := by
  simp [Fourier,pair,sign]

theorem Fourier_toggle (T : Vert n → Bool) (s : State n) (e : Edge n) :
    Fourier T (toggle s e) =
      Fourier T s * sign (zbit (Bool.xor (T (tail e)) (T (head e)))) := by
  rw [Fourier,toggle,pair_add,pair_add,pair_delta,pair_delta,zbit_xor,add_assoc,sign_mul,Fourier]

theorem sign_negative (h v : Bool) (T : Vert n → Bool) (e : Edge n) :
    sign (zbit (seam h v e))*sign (zbit (Bool.xor (T (tail e)) (T (head e)))) =
      if negative h v T e then -1 else 1 := by
  rw [← sign_mul,← zbit_xor,← negative,sign_zbit]

def equalQ (a : ℝ) (h v : Bool) (f : State n → ℝ) (s : State n) : ℝ :=
  ∑ e : Edge n,a*(sign (zbit (seam h v e))*f (toggle s e)-f s)

theorem source_fourier_eigen (a : ℝ) (h v : Bool) (T : Vert n → Bool) (s : State n) :
    -equalQ a h v (Fourier T) s = (2*a*negCount h v T)*Fourier T s := by
  unfold equalQ negCount
  push_cast
  rw [Finset.mul_sum,Finset.sum_mul,← Finset.sum_neg_distrib]
  apply Finset.sum_congr rfl
  intro e _
  rw [Fourier_toggle]
  have he : sign (zbit (seam h v e)) * (Fourier T s *
      sign (zbit (Bool.xor (T (tail e)) (T (head e))))) =
      Fourier T s * (sign (zbit (seam h v e))*sign (zbit (Bool.xor (T (tail e)) (T (head e))))) := by ring
  rw [he,sign_negative]
  cases hN : negative h v T e <;> simp <;> ring

def EvenState (n : ℕ) := {s : State n // ∑ v,s v=0}

theorem toggle_even (s : EvenState n) (e : Edge n) : ∑ v,toggle s.val e v=0 := by
  simp only [toggle,Pi.add_apply,Finset.sum_add_distrib,s.property,delta]
  simp
  decide

def evenToggle (s : EvenState n) (e : Edge n) : EvenState n := ⟨toggle s.val e,toggle_even s e⟩

def evenQ (a : ℝ) (h v : Bool) (f : EvenState n → ℝ) (s : EvenState n) : ℝ :=
  ∑ e : Edge n,a*(sign (zbit (seam h v e))*f (evenToggle s e)-f s)

theorem source_even_fourier_eigen (a : ℝ) (h v : Bool) (T : Vert n → Bool) (s : EvenState n) :
    -evenQ a h v (fun s => Fourier T s.val) s = (2*a*negCount h v T)*Fourier T s.val :=
  source_fourier_eigen a h v T s.val

theorem source_equal_rate_min (a : ℝ) (ha : 0<a) (h v : Bool) :
    (∀ T : Vert n → Bool,2*a*((n+2)*(bit h+bit v):ℕ) ≤ 2*a*negCount h v T) ∧
      (∃ T : Vert n → Bool,2*a*((n+2)*(bit h+bit v):ℕ) = 2*a*negCount h v T) := by
  constructor
  · intro T
    exact mul_le_mul_of_nonneg_left (by exact_mod_cast source_seam_lower h v T) (by positivity)
  · exact ⟨fun _ => false,by rw [source_seam_attain]⟩


def flipLabel (T : Vert n → Bool) (v : Vert n) : Vert n → Bool :=
  fun w => if w=v then !T w else T w

theorem flipLabel_flip (T : Vert n → Bool) (v : Vert n) :
    flipLabel (flipLabel T v) v = T := by
  funext w; by_cases h : w=v <;> simp [flipLabel,h]

def flipEquiv (v : Vert n) : Equiv.Perm (Vert n → Bool) where
  toFun T := flipLabel T v
  invFun T := flipLabel T v
  left_inv := fun T => flipLabel_flip T v
  right_inv := fun T => flipLabel_flip T v

theorem zbit_not (b : Bool) : zbit (!b) = zbit b + 1 := by cases b <;> decide

theorem pair_flipLabel (T : Vert n → Bool) (v : Vert n) (s : State n) :
    pair (flipLabel T v) s = pair T s+s v := by
  have he (w : Vert n) : zbit (flipLabel T v w) =
      zbit (T w)+(if w=v then 1 else 0) := by
    by_cases h : w=v
    · simp [flipLabel,h,zbit_not]
    · simp [flipLabel,h]
  simp [pair,he,add_mul,Finset.sum_add_distrib,ite_mul]

theorem Fourier_flipLabel (T : Vert n → Bool) (v : Vert n) (s : State n) :
    Fourier (flipLabel T v) s = Fourier T s*sign (s v) := by
  simp [Fourier,pair_flipLabel,sign_mul]

theorem sign_square (a : ZMod 2) : sign a * sign a=1 := by
  by_cases h : a=0 <;> simp [sign,h]

theorem sign_opposite (a b : ZMod 2) (h : a≠b) : sign a*sign b = -1 := by
  fin_cases a <;> fin_cases b
  · exact False.elim (h rfl)
  · change sign 0*sign 1 = _; norm_num [sign]
  · change sign 1*sign 0 = _; norm_num [sign]
  · exact False.elim (h rfl)

theorem Fourier_orthogonal (s t : State n) :
    ∑ T : Vert n → Bool,Fourier T s*Fourier T t =
      if s=t then Fintype.card (Vert n → Bool) else 0 := by
  classical
  by_cases h : s=t
  · subst t
    simp [Fourier,sign_square]
  · have h' : ∃ v,s v≠t v := by
      by_contra hn
      push Not at hn
      exact h (funext hn)
    obtain ⟨v,hv⟩ := h'
    have he : (∑ T : Vert n → Bool,Fourier T s*Fourier T t) =
        ∑ T : Vert n → Bool,Fourier (flipEquiv v T) s*Fourier (flipEquiv v T) t := by
      exact Fintype.sum_equiv (flipEquiv v).symm _ _ (by simp)
    have hterm (T : Vert n → Bool) :
        Fourier (flipEquiv v T) s*Fourier (flipEquiv v T) t = -(Fourier T s*Fourier T t) := by
      change Fourier (flipLabel T v) s*Fourier (flipLabel T v) t = _
      rw [Fourier_flipLabel,Fourier_flipLabel]
      calc
        _ = Fourier T s*Fourier T t*(sign (s v)*sign (t v)) := by ring
        _ = _ := by rw [sign_opposite _ _ hv]; ring
    simp_rw [hterm,Finset.sum_neg_distrib] at he
    rw [if_neg h]
    norm_num
    linarith

noncomputable def FourierCoeff (f : State n → ℝ) (T : Vert n → Bool) : ℝ :=
  (∑ t,f t*Fourier T t)/(Fintype.card (Vert n → Bool):ℝ)

theorem source_fourier_inversion (f : State n → ℝ) (s : State n) :
    (∑ T : Vert n → Bool,FourierCoeff f T*Fourier T s) = f s := by
  classical
  let N : ℝ := Fintype.card (Vert n → Bool)
  have hN : N≠0 := by dsimp [N]; exact_mod_cast Fintype.card_ne_zero
  unfold FourierCoeff
  simp only [div_eq_mul_inv]
  calc
    _ = (∑ T : Vert n → Bool,∑ t : State n, f t*(Fourier T t*Fourier T s))*N⁻¹ := by
      rw [Finset.sum_mul]
      apply Finset.sum_congr rfl
      intro T _
      rw [Finset.sum_mul,Finset.sum_mul,Finset.sum_mul]
      apply Finset.sum_congr rfl
      intro t _
      ring
    _ = _ := by
      rw [Finset.sum_comm]
      simp_rw [← Finset.mul_sum,Fourier_orthogonal]
      simp [N]

theorem source_even_fourier_span (f : EvenState n → ℝ) :
    ∃ c : (Vert n → Bool) → ℝ, ∀ s : EvenState n, f s = ∑ T,c T*Fourier T s.val := by
  classical
  let f' : State n → ℝ := fun s => if h : ∑ v,s v=0 then f ⟨s,h⟩ else 0
  refine ⟨FourierCoeff f',fun s => ?_⟩
  rw [source_fourier_inversion]
  simp [f',s.property]


noncomputable instance evenStateFintype (n : ℕ) : Fintype (EvenState n) := by
  haveI : Finite (EvenState n) := inferInstanceAs (Finite {s : State n // ∑ v,s v=0})
  exact Fintype.ofFinite _

def zeroEven (n : ℕ) : EvenState n := ⟨0,by simp⟩

theorem toggle_involutive (s : State n) (e : Edge n) : toggle (toggle s e) e = s := by
  funext w
  simp only [toggle,Pi.add_apply]
  have h (x : ZMod 2) : x+x=0 := by fin_cases x <;> decide
  calc
    _ = s w+(delta (tail e) w+delta (tail e) w)+(delta (head e) w+delta (head e) w) := by abel
    _ = _ := by simp [h]

theorem evenToggle_involutive (s : EvenState n) (e : Edge n) : evenToggle (evenToggle s e) e = s :=
  Subtype.ext (toggle_involutive s.val e)

def togglePerm (e : Edge n) : Equiv.Perm (EvenState n) where
  toFun s := evenToggle s e
  invFun s := evenToggle s e
  left_inv s := evenToggle_involutive s e
  right_inv s := evenToggle_involutive s e

theorem toggle_inner (e : Edge n) (f g : EvenState n → ℝ) :
    ∑ s,f s*g (evenToggle s e) = ∑ s,f (evenToggle s e)*g s := by
  apply Fintype.sum_equiv (togglePerm e)
  intro s
  simp [togglePerm,evenToggle_involutive]

theorem equalQ_symmetric (a : ℝ) (h v : Bool) (f g : EvenState n → ℝ) :
    ∑ s,f s*evenQ a h v g s = ∑ s,evenQ a h v f s*g s := by
  unfold evenQ
  simp only [Finset.mul_sum,Finset.sum_mul]
  rw [Finset.sum_comm,Finset.sum_comm (f := fun s : EvenState n => fun e : Edge n =>
      a*(sign (zbit (seam h v e))*f (evenToggle s e)-f s)*g s)]
  apply Finset.sum_congr rfl
  intro e _
  calc
    _ = a*sign (zbit (seam h v e))*(∑ s,f s*g (evenToggle s e)) -
        a*(∑ s,f s*g s) := by
      rw [Finset.mul_sum,Finset.mul_sum,← Finset.sum_sub_distrib]
      apply Finset.sum_congr rfl
      intro s _
      ring
    _ = _ := by
      rw [toggle_inner,Finset.mul_sum,Finset.mul_sum,← Finset.sum_sub_distrib]
      apply Finset.sum_congr rfl
      intro s _
      ring

def Eigenfunction (a : ℝ) (h v : Bool) (lam : ℝ) (f : EvenState n → ℝ) : Prop :=
  ∀ s,-evenQ a h v f s = lam*f s

def Visible (a : ℝ) (h v : Bool) (lam : ℝ) : Prop :=
  ∃ f : EvenState n → ℝ, Eigenfunction a h v lam f ∧ f (zeroEven n)≠0

theorem eigen_orthogonal (a : ℝ) (h v : Bool) (lam lam' : ℝ)
    (f g : EvenState n → ℝ) (hf : Eigenfunction a h v lam f)
    (hg : Eigenfunction a h v lam' g) (hne : lam≠lam') :
    ∑ s,f s*g s=0 := by
  have hsym := equalQ_symmetric a h v f g
  have hf' (s) : evenQ a h v f s = -(lam*f s) := neg_eq_iff_eq_neg.mp (hf s)
  have hg' (s) : evenQ a h v g s = -(lam'*g s) := neg_eq_iff_eq_neg.mp (hg s)
  simp only [hf',hg',mul_neg,neg_mul,Finset.sum_neg_distrib] at hsym
  have he : lam'*(∑ s,f s*g s) = lam*(∑ s,f s*g s) := by
    rw [Finset.mul_sum,Finset.mul_sum]
    have h1 : (∑ s,f s*(lam'*g s)) = ∑ s,lam'*(f s*g s) := by
      apply Finset.sum_congr rfl; intro s _; ring
    have h2 : (∑ s,lam*f s*g s) = ∑ s,lam*(f s*g s) := by
      apply Finset.sum_congr rfl; intro s _; ring
    rw [h1,h2] at hsym
    linarith
  by_contra hn
  exact hne (mul_right_cancel₀ hn he.symm)

theorem source_equal_rate_spectrum (a : ℝ) (h v : Bool) (lam : ℝ)
    (f : EvenState n → ℝ) (hf : Eigenfunction a h v lam f) (hn : f≠0) :
    ∃ T : Vert n → Bool, lam=2*a*negCount h v T := by
  classical
  by_contra hnone
  push Not at hnone
  have horth (T : Vert n → Bool) : ∑ s : EvenState n,f s*Fourier T s.val=0 :=
    eigen_orthogonal a h v lam _ f (fun s => Fourier T s.val) hf
      (source_even_fourier_eigen a h v T) (hnone T)
  obtain ⟨c,hc⟩ := source_even_fourier_span f
  have hsum : ∑ s : EvenState n,f s*f s=0 := by
    calc
      _ = ∑ s : EvenState n,f s*(∑ T,c T*Fourier T s.val) := by
        apply Finset.sum_congr rfl; intro s _; rw [← hc]
      _ = ∑ T,c T*(∑ s : EvenState n,f s*Fourier T s.val) := by
        simp only [Finset.mul_sum]
        rw [Finset.sum_comm]
        apply Finset.sum_congr rfl; intro T _
        apply Finset.sum_congr rfl; intro s _
        ring
      _ = 0 := by simp [horth]
  have hzero : ∀ s : EvenState n,f s=0 := by
    intro s
    have h1 : f s*f s ≤ ∑ t : EvenState n,f t*f t :=
      Finset.single_le_sum (f := fun t => f t*f t) (fun t _ => mul_self_nonneg _) (Finset.mem_univ s)
    rw [hsum] at h1
    nlinarith [sq_nonneg (f s)]
  exact hn (funext hzero)

theorem source_equal_rate_visible_iff (a : ℝ) (h v : Bool) (lam : ℝ) :
    Visible (n := n) a h v lam ↔ ∃ T : Vert n → Bool,lam=2*a*negCount h v T := by
  constructor
  · rintro ⟨f,hf,hn⟩
    exact source_equal_rate_spectrum a h v lam f hf (fun he => hn (by rw [he]; rfl))
  · rintro ⟨T,rfl⟩
    exact ⟨fun s => Fourier T s.val,source_even_fourier_eigen a h v T,
      by change Fourier T 0≠0; rw [Fourier_zero]; norm_num⟩

theorem source_exact_visible_rate (a : ℝ) (ha : 0<a) (h v : Bool) :
    Visible (n := n) a h v (2*a*((n+2)*(bit h+bit v):ℕ)) ∧
    ∀ lam,Visible (n := n) a h v lam → 2*a*((n+2)*(bit h+bit v):ℕ)≤lam := by
  obtain ⟨hlo,T,hT⟩ := source_equal_rate_min (n := n) a ha h v
  exact ⟨(source_equal_rate_visible_iff _ _ _ _).mpr ⟨T,hT⟩,
    fun lam hl => by obtain ⟨T',rfl⟩ := (source_equal_rate_visible_iff _ _ _ _).mp hl; exact hlo T'⟩

theorem source_uniform_equal_rate (a : ℝ) (ha : 0<a) :
    (∀ n : ℕ,∀ h v : Bool, h=true ∨ v=true → ∀ lam,
      Visible (n := n) a h v lam → 4*a≤lam) ∧
    Visible (n := 0) a true false (4*a) := by
  constructor
  · intro n h v ht lam hl
    have hmin := (source_exact_visible_rate (n := n) a ha h v).2 lam hl
    have h1 : 2≤(n+2)*(bit h+bit v) := by
      cases h <;> cases v <;> simp [bit] at ht ⊢
    have hm := mul_le_mul_of_nonneg_left (show (2:ℝ)≤((n+2)*(bit h+bit v):ℕ) by exact_mod_cast h1)
      (show 0≤2*a by positivity)
    linarith
  · have h := (source_exact_visible_rate (n := 0) a ha true false).1
    norm_num [bit] at h ⊢
    convert h using 1 <;> ring


#print axioms Toric.sign_mul
#print axioms Toric.sign_zbit
#print axioms Toric.zbit_xor
#print axioms Toric.pair_add
#print axioms Toric.pair_delta
#print axioms Toric.Fourier_zero
#print axioms Toric.Fourier_toggle
#print axioms Toric.sign_negative
#print axioms Toric.source_fourier_eigen
#print axioms Toric.toggle_even
#print axioms Toric.source_even_fourier_eigen
#print axioms Toric.source_equal_rate_min
#print axioms Toric.flipLabel_flip
#print axioms Toric.zbit_not
#print axioms Toric.pair_flipLabel
#print axioms Toric.Fourier_flipLabel
#print axioms Toric.sign_square
#print axioms Toric.sign_opposite
#print axioms Toric.Fourier_orthogonal
#print axioms Toric.source_fourier_inversion
#print axioms Toric.source_even_fourier_span
#print axioms Toric.toggle_involutive
#print axioms Toric.evenToggle_involutive
#print axioms Toric.toggle_inner
#print axioms Toric.equalQ_symmetric
#print axioms Toric.eigen_orthogonal
#print axioms Toric.source_equal_rate_spectrum
#print axioms Toric.source_equal_rate_visible_iff
#print axioms Toric.source_exact_visible_rate
#print axioms Toric.source_uniform_equal_rate

end Toric
