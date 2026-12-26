import OnnGraver
import Mathlib.Data.Real.Archimedean
open scoped BigOperators
namespace OnnGraver
noncomputable section
set_option maxHeartbeats 1000000

/-- The original source also permits real multipliers if their endpoints are
integer. Conformal minimality alone rules out any nonintegral multiplier. -/
theorem real_multiplier_integral {m n : ℕ} {A : Mat m n} {g v : Vec n}
    (hg : Graver A g) (a : ℝ) (hv : ∀ i,(v i:ℝ)=a*(g i:ℝ)) :
    ∃ k : ℤ,a=k := by
  let k := ⌊a⌋
  let r := a-(k:ℝ)
  let f := v-k • g
  have hr0 : 0≤r := sub_nonneg.mpr (Int.floor_le a)
  have hr1 : r<1 := by
    have hh := Int.lt_floor_add_one a
    unfold r k
    linarith
  have hf : ∀ i,(f i:ℝ)=r*(g i:ℝ) := by
    intro i
    change ((v i-k*g i:ℤ):ℝ)=r*(g i:ℝ)
    push_cast
    rw [hv i]
    unfold r
    ring
  have hker : Kernel A f := by
    unfold Kernel
    funext j
    have he : (dot (A j) f:ℝ)=r*(dot (A j) g:ℝ) := by
      unfold dot
      push_cast
      rw [Finset.mul_sum]
      apply Finset.sum_congr rfl
      intro i hi
      rw [hf i]
      ring
    have hzero : dot (A j) g=0 := congrFun hg.1 j
    rw [hzero,Int.cast_zero,mul_zero] at he
    exact_mod_cast he
  have hconf : conformal g f := by
    intro i
    have hh := hf i
    by_cases hs : 0≤g i
    · left
      have h1 : (0:ℝ)≤g i := by exact_mod_cast hs
      have h2 := mul_nonneg hr0 h1
      have h3 := mul_le_mul_of_nonneg_right hr1.le h1
      rw [← hh] at h2 h3
      exact ⟨by exact_mod_cast h2,by exact_mod_cast (show (f i:ℝ)≤g i by simpa using h3)⟩
    · right
      have h1 : (g i:ℝ)≤0 := by exact_mod_cast (le_of_not_ge hs)
      have h2 := mul_nonpos_of_nonneg_of_nonpos hr0 h1
      have h3 := mul_le_mul_of_nonpos_right hr1.le h1
      rw [← hh] at h2 h3
      exact ⟨by exact_mod_cast (show (g i:ℝ)≤f i by simpa using h3),by exact_mod_cast h2⟩
  have hzero : r=0 := by
    by_contra! hr
    have hpos : 0<r := lt_of_le_of_ne hr0 (Ne.symm hr)
    obtain ⟨i,hi⟩ : ∃ i,g i≠0 := by
      by_contra! hh
      exact hg.2.1 (funext hh)
    have hig : (g i:ℝ)≠0 := by exact_mod_cast hi
    have hf0 : f≠0 := by
      intro he
      have hh := hf i
      rw [he] at hh
      simp only [Pi.zero_apply,Int.cast_zero] at hh
      exact (mul_ne_zero hr hig) hh.symm
    have he := hg.2.2 f hker hconf hf0
    have hh := hf i
    rw [he] at hh
    have hh' : (1-r)*(g i:ℝ)=0 := by nlinarith
    exact (mul_ne_zero (by linarith) hig) hh'
  exact ⟨k,by unfold r at hzero; linarith⟩

theorem maxStep_real_spec {m n : ℕ} {A : Mat m n} {b : Vec m} {l u x g y : Vec n}
    (hx : feasible A b l u x) (hg : Graver A g) (hy : feasible A b l u y)
    (a : ℝ) (ha : 0≤a) (hy' : ∀ i,(y i:ℝ)=x i+a*(g i:ℝ)) :
    a≤(maxStep l u x g hg.2.1:ℝ) := by
  obtain ⟨k,hk⟩ := real_multiplier_integral (v:=y-x) hg a (by
    intro i
    change ((y i-x i:ℤ):ℝ)=_
    push_cast
    rw [hy' i]
    ring)
  have hk0 : 0≤k := by rw [hk] at ha; exact_mod_cast ha
  have he : (k.toNat:ℤ)=k := Int.toNat_of_nonneg hk0
  have hy'' : y=x+(k.toNat:ℤ) • g := by
    funext i
    have hh := hy' i
    rw [hk] at hh
    change y i=x i +(k.toNat:ℤ)*g i
    rw [he]
    exact_mod_cast hh
  rw [hy''] at hy
  have hle := (maxStep_spec hx hg.1 hg.2.1 k.toNat).mp hy
  have hle' : (k.toNat:ℝ)≤(maxStep l u x g hg.2.1:ℝ) := by exact_mod_cast hle
  rw [hk,← he]
  exact_mod_cast hle

def RealMaximalGraverStep {m n : ℕ} (A : Mat m n) (b : Vec m) (l u w x y : Vec n) : Prop :=
  ∃ g : Vec n,∃ k : ℕ,Graver A g ∧ 0<k ∧ y=x+(k:ℤ) • g ∧
    feasible A b l u y ∧
    (∀ a : ℝ,0≤a→∀ z : Vec n, feasible A b l u z →
      (∀ i,(z i:ℝ)=x i + a*(g i:ℝ)) → a≤k) ∧ dot w x<dot w y

theorem integer_step_real_maximal {m n : ℕ} {A : Mat m n} {b : Vec m} {l u w x y : Vec n}
    (hx : feasible A b l u x) (h : MaximalGraverStep A b l u w x y) :
    RealMaximalGraverStep A b l u w x y := by
  obtain ⟨g,k,hg,hk,he,hy,hm,hgain⟩ := h
  refine ⟨g,k,hg,hk,he,hy,?_,hgain⟩
  intro a ha z hz hz'
  have hreal := maxStep_real_spec hx hg hz a ha hz'
  have hkm := hm (maxStep l u x g hg.2.1) ((maxStep_spec hx hg.1 hg.2.1 _).mpr le_rfl)
  exact hreal.trans (by exact_mod_cast hkm)

theorem complete_real_maximal_walk {m n : ℕ} {A : Mat m n} {b : Vec m} {l u w xstar : Vec n}
    (hs : Optimal A b l u w xstar) (x : {x : Vec n // feasible A b l u x})
    (hn : 0<n) (k : ℕ) (hk : (gap w xstar x.val).toNat < 2^k) :
    (∀ t,0<gap w xstar (walk hs x t).val →
      RealMaximalGraverStep A b l u w (walk hs x t).val (walk hs x (t+1)).val) ∧
    Optimal A b l u w (walk hs x (2*n*k)).val :=
  ⟨fun t hg => integer_step_real_maximal (walk hs x t).property (walk_step hs x t hg),
    finite_walk_to_optimum hs x hn k hk⟩

end
end OnnGraver


#print axioms OnnGraver.real_multiplier_integral
#print axioms OnnGraver.maxStep_real_spec
#print axioms OnnGraver.integer_step_real_maximal
#print axioms OnnGraver.complete_real_maximal_walk
