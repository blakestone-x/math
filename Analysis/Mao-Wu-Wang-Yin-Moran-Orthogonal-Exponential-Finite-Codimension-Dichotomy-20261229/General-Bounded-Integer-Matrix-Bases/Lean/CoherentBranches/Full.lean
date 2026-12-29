import Mathlib.Tactic
open Finset BigOperators
namespace MatrixGrid
variable {m : ℕ}
abbrev ZVec (m : ℕ) := Fin m → ℤ
abbrev RVec (m : ℕ) := Fin m → ℝ
abbrev ZMat (m : ℕ) := Matrix (Fin m) (Fin m) ℤ

def liftV (x : ZVec m) : RVec m := fun i => x i
def mulZ (A : ZMat m) (x : ZVec m) : ZVec m := fun i => ∑ j, A i j*x j
def mulR (A : ZMat m) (x : RVec m) : RVec m := fun i => ∑ j, (A i j:ℝ)*x j
def matBound (A : ZMat m) (C : ℝ) : Prop := ∀ i j, |(A i j:ℝ)| ≤ C
def tendsZero (x : ℕ→RVec m) : Prop :=
    ∀ δ : ℝ, 0 < δ → ∃ N : ℕ, ∀ n ≥ N, ∀ i, |x n i|<δ

theorem lift_mul (A : ZMat m) (x : ZVec m) : liftV (mulZ A x)=mulR A (liftV x) := by
  funext i
  simp [liftV,mulZ,mulR]
theorem mul_sub (A : ZMat m) (x y : RVec m) : mulR A (x-y)=mulR A x-mulR A y := by
  funext i
  simp [mulR,_root_.mul_sub,sum_sub_distrib]
theorem mul_add (A : ZMat m) (x y : RVec m) : mulR A (x+y)=mulR A x+mulR A y := by
  funext i
  simp [mulR,_root_.mul_add,sum_add_distrib]
theorem lift_sub (x y : ZVec m) : liftV (x-y)=liftV x-liftV y := by
  funext i; simp [liftV]
theorem lift_add (x y : ZVec m) : liftV (x+y)=liftV x+liftV y := by
  funext i; simp [liftV]
theorem mul_comp (A B : ZMat m) (x : RVec m) : mulR (A*B) x=mulR A (mulR B x) := by
  funext i
  unfold mulR
  simp only [Matrix.mul_apply,Int.cast_sum,Int.cast_mul,sum_mul,mul_sum]
  rw [sum_comm]
  apply sum_congr rfl
  intro j _
  apply sum_congr rfl
  intro k _
  ring

theorem matrix_error_bound (A : ZMat m) (C δ : ℝ) (hA : matBound A C)
    (hC : 0 ≤ C) (_hδ : 0 ≤ δ) (x : RVec m) (hx : ∀ j, |x j| ≤ δ) (i : Fin m) :
    |mulR A x i|≤(m:ℝ)*C*δ := by
  unfold mulR
  calc
    _ ≤ ∑ j : Fin m, |(A i j:ℝ)*x j| := abs_sum_le_sum_abs _ _
    _ ≤ ∑ _j : Fin m, C*δ := by
      apply sum_le_sum
      intro j _
      rw [abs_mul]
      exact mul_le_mul (hA i j) (hx j) (abs_nonneg _) hC
    _ = _ := by simp [mul_assoc]
theorem matrix_mul_tends_zero (A : ℕ→ZMat m) (x : ℕ→RVec m) (C : ℝ)
    (hC : 0 ≤ C) (hA : ∀ n, matBound (A n) C) (hx : tendsZero x) :
    tendsZero (fun n => mulR (A n) (x n)) := by
  intro δ hδ
  let L := (m:ℝ)*C+1
  have hL : 0 < L := by dsimp [L]; positivity
  obtain ⟨N,hN⟩ := hx (δ / L) (div_pos hδ hL)
  refine ⟨N,?_⟩
  intro n hn i
  have hh := matrix_error_bound (A n) C (δ / L) (hA n) hC (div_nonneg hδ.le hL.le)
    (x n) (fun j => (hN n hn j).le) i
  refine hh.trans_lt ?_
  rw [← mul_div_assoc]
  apply (div_lt_iff₀ hL).mpr
  dsimp [L]
  nlinarith


theorem zero_shift (x : ℕ→RVec m) (hx : tendsZero x) : tendsZero (fun n => x (n+1)) := by
  intro δ hδ
  obtain ⟨N,hN⟩ := hx δ hδ
  exact ⟨N,fun n hn i => hN (n+1) (by omega) i⟩
theorem zero_sub (x y : ℕ→RVec m) (hx : tendsZero x) (hy : tendsZero y) :
    tendsZero (fun n => x n-y n) := by
  intro δ hδ
  obtain ⟨N,hN⟩ := hx (δ / 2) (by linarith)
  obtain ⟨M,hM⟩ := hy (δ / 2) (by linarith)
  refine ⟨max N M,?_⟩
  intro n hn i
  have h1 := hN n ((le_max_left _ _).trans hn) i
  have h2 := hM n ((le_max_right _ _).trans hn) i
  change |x n i-y n i| < δ
  exact (abs_sub_le _ _ _ : |x n i-y n i| ≤ |x n i-0|+|0-y n i|).trans_lt (by
    rw [sub_zero,_root_.zero_sub,abs_neg]; linarith)

theorem integer_zero_eventually (z : ℕ→ZVec m) (h : tendsZero (fun n => liftV (z n))) :
    ∃ N, ∀ n ≥ N, z n=0 := by
  obtain ⟨N,hN⟩ := h 1 (by norm_num)
  refine ⟨N,?_⟩
  intro n hn
  funext i
  have hh := hN n hn i
  change |(z n i:ℝ)| < 1 at hh
  have h1 : -1 < (z n i:ℝ) := (abs_lt.mp hh).1
  have h2 : (z n i:ℝ) < 1 := (abs_lt.mp hh).2
  have h1' : (-1:ℤ) < z n i := by exact_mod_cast h1
  have h2' : z n i < (1:ℤ) := by exact_mod_cast h2
  change z n i=0
  omega

theorem coherence_real (B R : ZMat m) (s t : ZVec m) (x y : RVec m) (z : ZVec m)
    (hinj : Function.Injective (mulR B))
    (hx : mulR B x=liftV s) (hy : mulR (B*R) y=liftV t)
    (hres : t-s=mulZ B z) :
    mulR R y-x=liftV z := by
  apply hinj
  rw [mul_sub,← mul_comp,hy,hx,← lift_sub,hres,lift_mul]

theorem shifted_near_integer (R : ℕ→ZMat m) (t h : ℕ→RVec m) (z q : ℕ→ZVec m)
    (C : ℝ) (hC : 0 ≤ C) (hR : ∀ n,matBound (R n) C)
    (hnear : tendsZero (fun n => t n-h n))
    (hcoh : ∀ n, mulR (R n) (t (n+1))-t n=liftV (z n))
    (hgrid : ∀ n, mulR (R n) (h (n+1))=liftV (q n)) :
    tendsZero (fun n => t n-liftV (q n-z n)) := by
  have hNear := matrix_mul_tends_zero R (fun n => t (n+1)-h (n+1)) C hC hR (zero_shift _ hnear)
  have he : ∀ n, mulR (R n) (t (n+1)-h (n+1)) = t n-liftV (q n-z n) := by
    intro n
    rw [mul_sub,hgrid,lift_sub]
    have hh := hcoh n
    funext i
    have hhi := congrFun hh i
    simp only [Pi.sub_apply] at hhi ⊢
    linarith
  simpa only [he] using hNear

theorem branch_integer_representative (B R : ℕ→ZMat m) (s z : ℕ→ZVec m)
    (t : ℕ→RVec m) (k : ℕ→ZVec m) (C : ℝ)
    (hC : 0 ≤ C) (hR : ∀ n,matBound (R n) C)
    (hB : ∀ n,B (n+1)=B n*R n)
    (hinj : ∀ n,Function.Injective (mulR (B n)))
    (ht : ∀ n,mulR (B n) (t n)=liftV (s n))
    (hres : ∀ n,s (n+1)-s n=mulZ (B n) (z n))
    (hnear : tendsZero (fun n => t n-liftV (k n))) :
    ∃ (N : ℕ) (lam : ZVec m), ∀ n ≥ N, s n-mulZ (B n) (k n)=lam := by
  let e : ℕ→RVec m := fun n => t n-liftV (k n)
  let d : ℕ→ZVec m := fun n => z n-mulZ (R n) (k (n+1))+k n
  let lam : ℕ→ZVec m := fun n => s n-mulZ (B n) (k n)
  have hcoh (n : ℕ) : mulR (R n) (t (n+1))-t n=liftV (z n) := by
    apply coherence_real (B n) (R n) (s n) (s (n+1)) (t n) (t (n+1)) (z n) (hinj n) (ht n) _ (hres n)
    rw [← hB]; exact ht (n+1)
  have hd (n : ℕ) : liftV (d n)=mulR (R n) (e (n+1))-e n := by
    dsimp [d,e]
    rw [lift_add,lift_sub,lift_mul,mul_sub]
    have hh := hcoh n
    funext i
    have hhi := congrFun hh i
    simp only [Pi.sub_apply,Pi.add_apply] at hhi ⊢
    linarith
  have hz : tendsZero (fun n => liftV (d n)) := by
    have h := zero_sub _ _ (matrix_mul_tends_zero R (fun n => e (n+1)) C hC hR (zero_shift e hnear)) hnear
    simpa only [hd] using h
  obtain ⟨N,hN⟩ := integer_zero_eventually d hz
  have hinjLift : Function.Injective (liftV (m := m)) := by
    intro x y he
    funext i
    have hh := congrFun he i
    change (x i:ℝ)=(y i:ℝ) at hh
    exact_mod_cast hh
  have hstep : ∀ n ≥ N, lam (n+1)=lam n := by
    intro n hn
    have hde := hN n hn
    have hh : liftV (lam (n+1))-liftV (lam n)=mulR (B n) (liftV (d n)) := by
      dsimp [lam,d]
      rw [lift_sub,lift_sub,lift_mul,lift_mul,hB,mul_comp,lift_add,lift_sub,lift_mul,mul_add,mul_sub]
      have he := congrArg liftV (hres n)
      rw [lift_sub,lift_mul] at he
      funext i
      have hei := congrFun he i
      simp only [Pi.sub_apply,Pi.add_apply] at hei ⊢
      linarith
    have hz' : mulR (B n) (liftV (d n))=0 := by
      rw [hde]
      funext i; simp [mulR,liftV]
    rw [hz'] at hh
    exact hinjLift (sub_eq_zero.mp hh)
  refine ⟨N,lam N,?_⟩
  intro n hn
  change lam n=lam N
  induction n,hn using Nat.le_induction with
  | base => rfl
  | succ n hn ih => rw [hstep n hn,ih]

theorem lift_injective : Function.Injective (liftV (m := m)) := by
  intro x y h
  funext i
  have hh := congrFun h i
  change (x i:ℝ)=(y i:ℝ) at hh
  exact_mod_cast hh
theorem mulZ_comp (A B : ZMat m) (x : ZVec m) :
    mulZ (A*B) x=mulZ A (mulZ B x) := by
  apply lift_injective
  rw [lift_mul,lift_mul,lift_mul,mul_comp]
theorem mulZ_sub (A : ZMat m) (x y : ZVec m) :
    mulZ A (x-y)=mulZ A x-mulZ A y := by
  apply lift_injective
  rw [lift_mul,lift_sub,lift_sub,lift_mul,lift_mul,mul_sub]
def represents (B : ZMat m) (s lam : ZVec m) : Prop := ∃ k, s-lam=mulZ B k
theorem previous_represents (B R : ZMat m) (s t lam z : ZVec m)
    (hres : t-s=mulZ B z) (h : represents (B*R) t lam) :
    represents B s lam := by
  obtain ⟨k,hk⟩ := h
  refine ⟨mulZ R k-z,?_⟩
  rw [mulZ_sub,← mulZ_comp,← hk,← hres]
  funext i
  simp only [Pi.sub_apply]
  ring
theorem all_prefixes (B R : ℕ→ZMat m) (s z : ℕ→ZVec m) (lam : ZVec m)
    (hB : ∀ n,B (n+1)=B n*R n) (hres : ∀ n,s (n+1)-s n=mulZ (B n) (z n))
    (N : ℕ) (hN : ∀ n ≥ N,represents (B n) (s n) lam) :
    ∀ n,represents (B n) (s n) lam := by
  intro n
  by_cases hn : N ≤ n
  · exact hN n hn
  · have hh : ∀ L, represents (B (n+L)) (s (n+L)) lam → represents (B n) (s n) lam := by
      intro L
      induction L with
      | zero => simp
      | succ L ih =>
          intro h
          apply ih
          apply previous_represents (B (n+L)) (R (n+L)) (s (n+L)) (s (n+L+1)) lam (z (n+L))
            (hres (n+L))
          rw [← hB]
          exact h
    exact hh (N-n) (hN (n+(N-n)) (by omega))

theorem shifted_branch_all_prefixes (B R : ℕ→ZMat m) (s z q : ℕ→ZVec m)
    (t h : ℕ→RVec m) (C : ℝ)
    (hC : 0 ≤ C) (hR : ∀ n,matBound (R n) C)
    (hB : ∀ n,B (n+1)=B n*R n)
    (hinj : ∀ n,Function.Injective (mulR (B n)))
    (ht : ∀ n,mulR (B n) (t n)=liftV (s n))
    (hres : ∀ n,s (n+1)-s n=mulZ (B n) (z n))
    (hnear : tendsZero (fun n => t n-h n))
    (hgrid : ∀ n,mulR (R n) (h (n+1))=liftV (q n)) :
    ∃ (N : ℕ) (lam : ZVec m),
      (∀ n ≥ N,s n-mulZ (B n) (q n-z n)=lam) ∧
      (∀ n,represents (B n) (s n) lam) := by
  have hc : ∀ n,mulR (R n) (t (n+1))-t n=liftV (z n) := by
    intro n
    apply coherence_real (B n) (R n) (s n) (s (n+1)) (t n) (t (n+1)) (z n) (hinj n) (ht n) _ (hres n)
    rw [← hB]; exact ht (n+1)
  have hk := shifted_near_integer R t h z q C hC hR hnear hc hgrid
  obtain ⟨N,lam,hN⟩ := branch_integer_representative B R s z t (fun n=>q n-z n) C hC hR hB hinj ht hres hk
  refine ⟨N,lam,hN,all_prefixes B R s z lam hB hres N ?_⟩
  intro n hn
  refine ⟨q n-z n,?_⟩
  have he := hN n hn
  funext i
  have hei := congrFun he i
  simp only [Pi.sub_apply] at hei ⊢
  linarith

section Mask
open scoped ComplexConjugate
def dot (x : RVec m) (d : ZVec m) : ℝ := ∑ i,x i*(d i:ℝ)
noncomputable def char (x : RVec m) (d : ZVec m) : ℂ :=
    Complex.exp (Complex.I*(2*Real.pi*dot x d:ℝ))
theorem char_nonzero (x : RVec m) (d : ZVec m) : char x d ≠ 0 := Complex.exp_ne_zero _
theorem char_unit (x : RVec m) (d : ZVec m) : ‖char x d‖=1 := by
  simp [char,Complex.norm_exp,Complex.mul_re]
theorem char_add (x y : RVec m) (d : ZVec m) :
    char (x+y) d=char x d*char y d := by
  unfold char dot
  simp only [Pi.add_apply,add_mul,sum_add_distrib]
  rw [show Complex.I*(2*Real.pi*(∑ i : Fin m,x i*(d i:ℝ)+∑ i : Fin m,y i*(d i:ℝ)):ℝ) =
    Complex.I*(2*Real.pi*(∑ i : Fin m,x i*(d i:ℝ)):ℝ)+
    Complex.I*(2*Real.pi*(∑ i : Fin m,y i*(d i:ℝ)):ℝ) by push_cast; ring,Complex.exp_add]

noncomputable def mask (D : Finset (ZVec m)) (x : RVec m) : ℂ := ∑ d ∈ D,char x d
def annihilator (D : Finset (ZVec m)) (h : RVec m) : Prop :=
    ∃ c : ℂ, ∀ d ∈ D, char h d=c
def grid (R : ZMat m) (x : RVec m) : Prop := ∃ z : ZVec m,mulR R x=liftV z

theorem mask_shift (D : Finset (ZVec m)) (x h : RVec m) (hh : annihilator D h) :
    ∃ c : ℂ, mask D (x+h)=c*mask D x := by
  obtain ⟨c,hc⟩ := hh
  refine ⟨c,?_⟩
  unfold mask
  rw [mul_sum]
  apply sum_congr rfl
  intro d hd
  rw [char_add,hc d hd,mul_comm]
theorem grid_difference (R : ZMat m) (x y : RVec m) (hx : grid R x) (hy : grid R y) :
    grid R (x-y) := by
  obtain ⟨a,ha⟩ := hx
  obtain ⟨b,hb⟩ := hy
  exact ⟨a-b,by rw [mul_sub,ha,hb,lift_sub]⟩
theorem annihilator_grid (D : Finset (ZVec m)) (R : ZMat m) (x : RVec m)
    (hx : mask D x=0) (hz : ∀ y,mask D y=0→grid R y) :
    ∀ h, annihilator D h → grid R h := by
  intro h hh
  obtain ⟨c,hc⟩ := mask_shift D x h hh
  have hzero : mask D (x+h)=0 := by rw [hc,hx,mul_zero]
  have hg := grid_difference R (x+h) x (hz _ hzero) (hz _ hx)
  have he : x+h-x=h := by abel
  rwa [he] at hg

theorem norm_mask_if_annihilator (D : Finset (ZVec m)) (h : RVec m)
    (hD : D.Nonempty) (hh : annihilator D h) :
    ‖mask D h‖=D.card := by
  obtain ⟨c,hc⟩ := hh
  obtain ⟨d,hd⟩ := hD
  have hnorm : ‖c‖=1 := by rw [← hc d hd,char_unit]
  have he : mask D h=∑ _d ∈ D,c := by
    unfold mask; exact sum_congr rfl hc
  rw [he,sum_const,nsmul_eq_mul,norm_mul,hnorm,mul_one]
  simp

theorem unit_sum_alignment {J : Type} (S : Finset J) (u : J→ℂ)
    (hS : S.Nonempty) (hu : ∀ j∈S,‖u j‖=1)
    (hmax : ‖∑ j ∈ S,u j‖=S.card) :
    ∃ c : ℂ, ∀ j∈S,u j=c := by
  let z : ℂ := ∑ j ∈ S,u j
  let n : ℝ := S.card
  have hn : 0 < n := by
    change 0 < (S.card:ℝ)
    exact_mod_cast hS.card_pos
  let c : ℂ := z/(n:ℂ)
  have hc : ‖c‖=1 := by
    rw [show c=z/(n:ℂ) from rfl,norm_div,Complex.norm_real,Real.norm_eq_abs,abs_of_pos hn]
    change ‖z‖=n at hmax
    rw [hmax,div_self hn.ne']
  have hdot (i : J) (hi : i∈S) : (u i*conj c).re  ≤ 1 := by
    calc
      _ ≤ ‖u i*conj c‖ := Complex.re_le_norm _
      _ = 1 := by rw [norm_mul,hu i hi,Complex.norm_conj,hc,mul_one]
  have hsum : ∑ i ∈ S,(u i*conj c).re = n := by
    rw [← Complex.re_sum,← sum_mul]
    change (z*conj c).re=n
    have hz : z=(n:ℂ)*c := by
      dsimp [c]
      rw [mul_comm,div_mul_cancel₀ _ (Complex.ofReal_ne_zero.mpr hn.ne')]
    rw [hz,mul_assoc,Complex.mul_conj,Complex.normSq_eq_norm_sq,hc]
    simp
  have he : ∀ i∈S,(u i*conj c).re=1 := by
    intro i hi
    by_contra hh
    have hlt : (u i*conj c).re  < 1 := lt_of_le_of_ne (hdot i hi) hh
    have hs := sum_lt_sum (fun j hj => hdot j hj) ⟨i,hi,hlt⟩
    rw [hsum,sum_const,nsmul_eq_mul,mul_one] at hs
    exact lt_irrefl _ hs
  refine ⟨c,?_⟩
  intro j hj
  have hh := Complex.normSq_sub (u j) c
  rw [Complex.normSq_eq_norm_sq,Complex.normSq_eq_norm_sq,Complex.normSq_eq_norm_sq,hu j hj,hc,he j hj] at hh
  have hz : ‖u j-c‖=0 := by nlinarith [norm_nonneg (u j-c)]
  exact sub_eq_zero.mp (norm_eq_zero.mp hz)
theorem norm_mask_iff_annihilator (D : Finset (ZVec m)) (h : RVec m) (hD : D.Nonempty) :
    ‖mask D h‖=D.card ↔ annihilator D h := by
  constructor
  · intro hh
    exact unit_sum_alignment D (char h) hD (fun d _=>char_unit h d) hh
  · exact norm_mask_if_annihilator D h hD

theorem branch_from_mask_alignment (B R : ℕ→ZMat m) (s z : ℕ→ZVec m)
    (t h : ℕ→RVec m) (D : ℕ→Finset (ZVec m)) (C : ℝ)
    (hC : 0 ≤ C) (hR : ∀ n,matBound (R n) C)
    (hB : ∀ n,B (n+1)=B n*R n)
    (hinj : ∀ n,Function.Injective (mulR (B n)))
    (ht : ∀ n,mulR (B n) (t n)=liftV (s n))
    (hres : ∀ n,s (n+1)-s n=mulZ (B n) (z n))
    (hnear : tendsZero (fun n => t n-h n))
    (hD : ∀ n,(D n).Nonempty)
    (hzero : ∀ n,∃ x,mask (D n) x=0)
    (hzerosGrid : ∀ n x,mask (D n) x=0→grid (R n) x)
    (halign : ∀ n,‖mask (D n) (h (n+1))‖=(D n).card) :
    ∃ lam : ZVec m, ∀ n,represents (B n) (s n) lam := by
  have hg : ∀ n,∃ q : ZVec m,mulR (R n) (h (n+1))=liftV q := by
    intro n
    obtain ⟨x,hx⟩ := hzero n
    exact annihilator_grid (D n) (R n) x hx (hzerosGrid n) _ ((norm_mask_iff_annihilator _ _ (hD n)).mp (halign n))
  choose q hq using hg
  obtain ⟨N,lam,_,hrep⟩ := shifted_branch_all_prefixes B R s z q t h C hC hR hB hinj ht hres hnear hq
  exact ⟨lam,hrep⟩
end Mask
end MatrixGrid
#print axioms MatrixGrid.lift_mul
#print axioms MatrixGrid.mul_sub
#print axioms MatrixGrid.mul_add
#print axioms MatrixGrid.lift_sub
#print axioms MatrixGrid.lift_add
#print axioms MatrixGrid.mul_comp
#print axioms MatrixGrid.matrix_error_bound
#print axioms MatrixGrid.matrix_mul_tends_zero
#print axioms MatrixGrid.zero_shift
#print axioms MatrixGrid.zero_sub
#print axioms MatrixGrid.integer_zero_eventually
#print axioms MatrixGrid.coherence_real
#print axioms MatrixGrid.shifted_near_integer
#print axioms MatrixGrid.branch_integer_representative
#print axioms MatrixGrid.lift_injective
#print axioms MatrixGrid.mulZ_comp
#print axioms MatrixGrid.mulZ_sub
#print axioms MatrixGrid.previous_represents
#print axioms MatrixGrid.all_prefixes
#print axioms MatrixGrid.shifted_branch_all_prefixes
#print axioms MatrixGrid.char_nonzero
#print axioms MatrixGrid.char_unit
#print axioms MatrixGrid.char_add
#print axioms MatrixGrid.mask_shift
#print axioms MatrixGrid.grid_difference
#print axioms MatrixGrid.annihilator_grid
#print axioms MatrixGrid.norm_mask_if_annihilator
#print axioms MatrixGrid.unit_sum_alignment
#print axioms MatrixGrid.norm_mask_iff_annihilator
#print axioms MatrixGrid.branch_from_mask_alignment
