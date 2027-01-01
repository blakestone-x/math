import Mathlib.Data.ZMod.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import DirectedCycle
open scoped BigOperators Matrix ComplexOrder
namespace HornPatterns
noncomputable section
variable {n : ℕ} [NeZero n]
def realInner (u v : Two → ℝ) : ℝ := dotProduct u v
def oddMat (u : ZMod n → Two → ℝ) : Matrix (ZMod n×Two) (ZMod n×Two) C :=
  fun p q => (if q.1=p.1-1 then rankOne (fun j => (u (p.1-1) j:C)) p.2 q.2 else 0) +
    (if q.1=p.1+1 then rankOne (fun j => (u p.1 j:C)) p.2 q.2 else 0)
omit [NeZero n] in
theorem odd_blocks_psd (u : ZMod n → Two → ℝ) (i j : ZMod n) :
  Matrix.PosSemidef ((fun p q => oddMat u (i,p) (j,q)) : Matrix Two Two C) := by
  by_cases h1 : j=i-1 <;> by_cases h2 : j=i+1
  · simpa only [oddMat,if_pos h1,if_pos h2] using (rankOne_psd (fun j => (u (i-1) j:C))).add (rankOne_psd (fun j => (u i j:C)))
  · simpa only [oddMat,if_pos h1,if_neg h2,add_zero] using rankOne_psd (fun j => (u (i-1) j:C))
  · simpa only [oddMat,if_neg h1,if_pos h2,zero_add] using rankOne_psd (fun j => (u i j:C))
  · simpa only [oddMat,if_neg h1,if_neg h2,add_zero] using (Matrix.PosSemidef.zero : (0 : Matrix Two Two C).PosSemidef)
def prevInner (u : ZMod n → Two → ℝ) (v : ZMod n×Two → C) (i : ZMod n) : C :=
  ∑ j : Two, (u (i-1) j:C)*v (i,j)
def nextInner (u : ZMod n → Two → ℝ) (v : ZMod n×Two → C) (i : ZMod n) : C :=
  ∑ j : Two, (u i j:C)*v (i,j)
theorem odd_action (u : ZMod n → Two → ℝ) (v : ZMod n×Two → C) (i : ZMod n) (j : Two) :
  (oddMat u).mulVec v (i,j) = (u (i-1) j:C)*nextInner u v (i-1) + (u i j:C)*prevInner u v (i+1) := by
  simp [oddMat,Matrix.mulVec,dotProduct,Fintype.sum_prod_type,rankOne,Matrix.vecMulVec,add_mul,Finset.sum_add_distrib,
    nextInner,prevInner,mul_assoc]
  ring
theorem odd_negative_eigen (u : ZMod n → Two → ℝ) (c : ℝ) (hc : c < 0)
  (hnorm : ∀ i, realInner (u i) (u i)=1) (hcross : ∀ i, realInner (u (i-1)) (u i)=c) :
  Eigen _ (oddMat u) ((c-1:ℝ):C) := by
  let v : ZMod n×Two → C := fun p => ((u (p.1-1) p.2-u p.1 p.2)/(1-c):ℝ)
  have hnz : (1-c) ≠ 0 := by linarith
  have hp : ∀ i, prevInner u v i=1 := by
    intro i
    unfold prevInner
    have h1 := hnorm (i-1)
    have h2 := hcross i
    simp [realInner,dotProduct,Fin.sum_univ_two] at h1 h2
    have H : ∑ j : Two, u (i-1) j * ((u (i-1) j-u i j)/(1-c)) = 1 := by
      simp [Fin.sum_univ_two]
      field_simp [hnz]
      nlinarith
    dsimp [v]
    exact_mod_cast H
  have hn : ∀ i, nextInner u v i=-1 := by
    intro i
    unfold nextInner
    have h1 := hnorm i
    have h2 := hcross i
    simp [realInner,dotProduct,Fin.sum_univ_two] at h1 h2
    have H : ∑ j : Two, u i j * ((u (i-1) j-u i j)/(1-c)) = -1 := by
      simp [Fin.sum_univ_two]
      field_simp [hnz]
      nlinarith
    dsimp [v]
    exact_mod_cast H
  refine ⟨v,?_,?_⟩
  · intro h
    have hp0 := hp (0:ZMod n)
    rw [h] at hp0
    simp [prevInner] at hp0
  · funext p
    obtain ⟨i,j⟩ := p
    rw [odd_action,hn,hp]
    change _ = ((c-1:ℝ):C)*(((u (i-1) j-u i j)/(1-c):ℝ):C)
    push_cast
    field_simp [show (1-(c:C))≠0 by exact_mod_cast hnz]
    ring
theorem shift_sum_plus (f : ZMod n → ℝ) : ∑ i, f (i+1) = ∑ i, f i :=
  Fintype.sum_equiv (Equiv.addRight (1:ZMod n)) _ _ (fun _ => rfl)
theorem shift_sum_minus (f : ZMod n → ℝ) : ∑ i, f (i-1) = ∑ i, f i := by
  exact Fintype.sum_equiv (Equiv.addRight (-1:ZMod n)) _ _ (fun i => by rw [sub_eq_add_neg]; rfl)
omit [NeZero n] in
theorem odd_alternating_zero (hn : Odd n) (x : ZMod n → ℝ) (H : ∀ i, x i+x (i+1)=0) :
  ∀ i, x i=0 := by
  intro i
  have HH : ∀ k : ℕ, x (i+(k:ZMod n)) = (-1:ℝ)^k*x i := by
    intro k
    induction k with
    | zero => simp
    | succ k ih =>
      rw [Nat.cast_succ,← add_assoc]
      have h := H (i+(k:ZMod n))
      rw [ih] at h
      rw [pow_succ]
      linarith
  have h := HH n
  rw [ZMod.natCast_self,add_zero,hn.neg_one_pow] at h
  linarith
theorem odd_real_recurrence_no_large (hn : Odd n) (c r : ℝ) (hc : c < 0) (hr : 1-c ≤ r)
  (x y : ZMod n → ℝ)
  (Hx : ∀ i, r*x i = y (i-1)+c*x (i+1))
  (Hy : ∀ i, r*y i = c*y (i-1)+x (i+1)) :
  (∀ i, x i=0) ∧ ∀ i, y i=0 := by
  let X := ∑ i, (x i)^2
  let Y := ∑ i, (y i)^2
  let U := ∑ i, x i*x (i+1)
  let V := ∑ i, y i*y (i-1)
  let W := ∑ i, x i*y (i-1)
  have Hcross : ∑ i, y i*x (i+1) = W := by
    have H := shift_sum_minus (fun i => y i*x (i+1))
    simpa [W,mul_comm] using H.symm
  have hX : r*X = W+c*U := by
    dsimp [X,W,U]
    rw [Finset.mul_sum,Finset.mul_sum,← Finset.sum_add_distrib]
    apply Finset.sum_congr rfl
    intro i hi
    linear_combination x i*Hx i
  have hY : r*Y = c*V+W := by
    dsimp [Y,V]
    rw [← Hcross,Finset.mul_sum,Finset.mul_sum,← Finset.sum_add_distrib]
    apply Finset.sum_congr rfl
    intro i hi
    linear_combination y i*Hy i
  let Sx := ∑ i, (x i+x (i+1))^2
  let Sy := ∑ i, (y i+y (i-1))^2
  let Sxy := ∑ i, (x i-y (i-1))^2
  have HSx : Sx = 2*X+2*U := by
    dsimp [Sx,X,U]
    calc
      _ = ∑ i, ((x i)^2+(x (i+1))^2+2*(x i*x (i+1))) := by
        apply Finset.sum_congr rfl
        intro i hi
        ring
      _ = _ := by rw [Finset.sum_add_distrib,Finset.sum_add_distrib,← Finset.mul_sum,shift_sum_plus (fun i => (x i)^2)]; ring
  have HSy : Sy = 2*Y+2*V := by
    dsimp [Sy,Y,V]
    calc
      _ = ∑ i, ((y i)^2+(y (i-1))^2+2*(y i*y (i-1))) := by
        apply Finset.sum_congr rfl
        intro i hi
        ring
      _ = _ := by rw [Finset.sum_add_distrib,Finset.sum_add_distrib,← Finset.mul_sum,shift_sum_minus (fun i => (y i)^2)]; ring
  have HSxy : Sxy = X+Y-2*W := by
    dsimp [Sxy,X,Y,W]
    calc
      _ = ∑ i, ((x i)^2+(y (i-1))^2-2*(x i*y (i-1))) := by
        apply Finset.sum_congr rfl
        intro i hi
        ring
      _ = _ := by rw [Finset.sum_sub_distrib,Finset.sum_add_distrib,← Finset.mul_sum,shift_sum_minus (fun i => (y i)^2)]
  have Htotal : (r-(1-c))*(X+Y) + (-c/2)*(Sx+Sy) + Sxy = 0 := by
    rw [HSx,HSy,HSxy]
    linear_combination hX+hY
  have hX0 : 0 ≤ X := by dsimp [X]; positivity
  have hY0 : 0 ≤ Y := by dsimp [Y]; positivity
  have hSx : 0 ≤ Sx := by dsimp [Sx]; positivity
  have hSy : 0 ≤ Sy := by dsimp [Sy]; positivity
  have hSxy : 0 ≤ Sxy := by dsimp [Sxy]; positivity
  have hprod : 0 ≤ (r-(1-c))*(X+Y) := mul_nonneg (sub_nonneg.mpr hr) (add_nonneg hX0 hY0)
  have hprod2 : 0 ≤ (-c/2)*(Sx+Sy) := mul_nonneg (by linarith) (add_nonneg hSx hSy)
  have hSxSy : Sx+Sy=0 := by
    by_contra! hh
    have hp : 0 < (-c/2)*(Sx+Sy) := mul_pos (by linarith) (lt_of_le_of_ne (add_nonneg hSx hSy) (Ne.symm hh))
    linarith
  have hSx0 : Sx=0 := by linarith
  have hSxy0 : Sxy=0 := by linarith
  have Hxx : ∀ i, x i+x (i+1)=0 := by
    intro i
    have hh := (Finset.sum_eq_zero_iff_of_nonneg (fun j hj => sq_nonneg (x j+x (j+1)))).mp hSx0 i (Finset.mem_univ i)
    exact (eq_zero_of_pow_eq_zero hh)
  have Xzero := odd_alternating_zero hn x Hxx
  refine ⟨Xzero,?_⟩
  intro i
  have hh := (Finset.sum_eq_zero_iff_of_nonneg (fun j hj => sq_nonneg (x j-y (j-1)))).mp hSxy0 (i+1) (Finset.mem_univ _)
  have hh' : x (i+1)-y ((i+1)-1)=0 := eq_zero_of_pow_eq_zero hh
  simpa [Xzero] using hh'
theorem odd_coordinate_equations (u : ZMod n → Two → ℝ) (c : ℝ)
  (hnorm : ∀ i, realInner (u i) (u i)=1) (hcross : ∀ i, realInner (u (i-1)) (u i)=c)
  (v : ZMod n×Two → C) (r : ℝ) (H : (oddMat u).mulVec v = (r:C) • v) :
  (∀ i, (r:C)*prevInner u v i = nextInner u v (i-1)+(c:C)*prevInner u v (i+1)) ∧
  (∀ i, (r:C)*nextInner u v i = (c:C)*nextInner u v (i-1)+prevInner u v (i+1)) := by
  have HA : ∀ i j, (r:C)*v (i,j) = (u (i-1) j:C)*nextInner u v (i-1)+(u i j:C)*prevInner u v (i+1) := by
    intro i j
    have h := congrFun H (i,j)
    rw [odd_action] at h
    exact h.symm
  have HP (i : ZMod n) (w : Two → ℝ) :
      (r:C)*(∑ j : Two, (w j:C)*v (i,j)) =
      (∑ j : Two, (w j:C)*(u (i-1) j:C))*nextInner u v (i-1)+
      (∑ j : Two, (w j:C)*(u i j:C))*prevInner u v (i+1) := by
    rw [Finset.mul_sum,Finset.sum_mul,Finset.sum_mul,← Finset.sum_add_distrib]
    apply Finset.sum_congr rfl
    intro j hj
    linear_combination (w j:C)*HA i j
  constructor
  · intro i
    have h1 : ∑ j : Two, (u (i-1) j:C)*(u (i-1) j:C)=1 := by exact_mod_cast hnorm (i-1)
    have h2 : ∑ j : Two, (u (i-1) j:C)*(u i j:C)=(c:C) := by exact_mod_cast hcross i
    have h := HP i (u (i-1))
    rw [h1,h2,one_mul] at h
    exact h
  · intro i
    have h1 : ∑ j : Two, (u i j:C)*(u i j:C)=1 := by exact_mod_cast hnorm i
    have h2 : ∑ j : Two, (u i j:C)*(u (i-1) j:C)=(c:C) := by
      simp_rw [mul_comm (u i _ : C)]
      exact_mod_cast hcross i
    have h := HP i (u i)
    rw [h2,h1,one_mul] at h
    exact h
theorem odd_no_large_real_eigen (hn : Odd n) (u : ZMod n → Two → ℝ) (c r : ℝ) (hc : c < 0)
  (hr : 1-c≤r) (hnorm : ∀ i, realInner (u i) (u i)=1)
  (hcross : ∀ i, realInner (u (i-1)) (u i)=c) :
  ¬ Eigen _ (oddMat u) (r:C) := by
  rintro ⟨v,hv,H⟩
  obtain ⟨Hx,Hy⟩ := odd_coordinate_equations u c hnorm hcross v r H
  let x := prevInner u v
  let y := nextInner u v
  have hReX : ∀ i, r*(x i).re = (y (i-1)).re+c*(x (i+1)).re := by
    intro i
    simpa [x,y,Complex.mul_re] using congrArg Complex.re (Hx i)
  have hReY : ∀ i, r*(y i).re = c*(y (i-1)).re+(x (i+1)).re := by
    intro i
    simpa [x,y,Complex.mul_re] using congrArg Complex.re (Hy i)
  have hImX : ∀ i, r*(x i).im = (y (i-1)).im+c*(x (i+1)).im := by
    intro i
    simpa [x,y,Complex.mul_im] using congrArg Complex.im (Hx i)
  have hImY : ∀ i, r*(y i).im = c*(y (i-1)).im+(x (i+1)).im := by
    intro i
    simpa [x,y,Complex.mul_im] using congrArg Complex.im (Hy i)
  obtain ⟨hxr,hyr⟩ := odd_real_recurrence_no_large hn c r hc hr (fun i => (x i).re) (fun i => (y i).re) hReX hReY
  obtain ⟨hxi,hyi⟩ := odd_real_recurrence_no_large hn c r hc hr (fun i => (x i).im) (fun i => (y i).im) hImX hImY
  have hx0 : ∀ i, x i = 0 := fun i => Complex.ext (hxr i) (hxi i)
  have hy0 : ∀ i, y i = 0 := fun i => Complex.ext (hyr i) (hyi i)
  have hr0 : (r:C) ≠ 0 := by exact_mod_cast (show r≠0 by linarith)
  apply hv
  funext p
  obtain ⟨i,j⟩ := p
  have h := congrFun H (i,j)
  rw [odd_action] at h
  change (u (i-1) j:C)*y (i-1)+(u i j:C)*x (i+1) = (r:C)*v (i,j) at h
  rw [hx0,hy0,mul_zero,mul_zero,add_zero] at h
  exact (mul_eq_zero.mp h.symm).resolve_left hr0
theorem frustrated_odd_cycle_fails (hn : Odd n) (u : ZMod n → Two → ℝ) (c : ℝ) (hc : c < 0)
  (hnorm : ∀ i, realInner (u i) (u i)=1)
  (hcross : ∀ i, realInner (u (i-1)) (u i)=c) : ¬ Perron _ (oddMat u) := by
  rintro ⟨r,hr,hE,Hmax⟩
  have hneg := odd_negative_eigen u c hc hnorm hcross
  have Hbound := Hmax _ hneg
  rw [Complex.norm_real,Real.norm_eq_abs,abs_of_neg (by linarith : c-1<0)] at Hbound
  exact odd_no_large_real_eigen hn u c r hc (by linarith) hnorm hcross hE
theorem rankOne_conj_entry (v : Two → C) (j l : Two) :
  star (rankOne v l j) = rankOne v j l := by
  simp [rankOne,Matrix.vecMulVec,mul_comm]
omit [NeZero n] in
theorem oddMat_hermitian (u : ZMod n → Two → ℝ) : (oddMat u).IsHermitian := by
  change (oddMat u)ᴴ = oddMat u
  ext p q
  obtain ⟨i,j⟩ := p
  obtain ⟨k,l⟩ := q
  have H1 : k=i-1 ↔ i=k+1 := by constructor <;> intro h <;> rw [h] <;> ring
  have H2 : k=i+1 ↔ i=k-1 := by constructor <;> intro h <;> rw [h] <;> ring
  by_cases h1 : k=i-1 <;> by_cases h2 : k=i+1
  · have h1' := H1.mp h1
    have h2' := H2.mp h2
    simp only [oddMat,Matrix.conjTranspose_apply,if_pos h1,if_pos h2,if_pos h1',if_pos h2',
      star_add,rankOne_conj_entry]
    rw [← h2',← h1]
    abel
  · have h1' := H1.mp h1
    have h2' : i≠k-1 := fun h => h2 (H2.mpr h)
    simp only [oddMat,Matrix.conjTranspose_apply,if_pos h1,if_neg h2,if_pos h1',if_neg h2',
      zero_add,add_zero,rankOne_conj_entry]
    rw [← h1]
  · have h1' : i≠k+1 := fun h => h1 (H1.mpr h)
    have h2' := H2.mp h2
    simp only [oddMat,Matrix.conjTranspose_apply,if_neg h1,if_pos h2,if_neg h1',if_pos h2',
      zero_add,add_zero,rankOne_conj_entry]
    rw [← h2']
  · have h1' : i≠k+1 := fun h => h1 (H1.mpr h)
    have h2' : i≠k-1 := fun h => h2 (H2.mpr h)
    simp [oddMat,Matrix.conjTranspose_apply,h1,h2,h1',h2']
def angle (n : ℕ) : ℝ := Real.pi-Real.pi/n
def trigVec (i : ZMod n) : Two → ℝ :=
  ![Real.cos ((i.val:ℝ)*angle n),Real.sin ((i.val:ℝ)*angle n)]
theorem trig_norm (i : ZMod n) : realInner (trigVec i) (trigVec i)=1 := by
  simpa [realInner,trigVec,dotProduct,Fin.sum_univ_two,pow_two,add_comm] using Real.sin_sq_add_cos_sq ((i.val:ℝ)*angle n)
omit [NeZero n] in
theorem angle_cos_neg (hn : 3≤n) : Real.cos (angle n)<0 := by
  have hnc : (2:ℝ)<n := by exact_mod_cast (show 2<n by omega)
  have hdiv : Real.pi/(n:ℝ)<Real.pi/2 := div_lt_div_of_pos_left Real.pi_pos (by norm_num) hnc
  have htheta : Real.pi/2<angle n := by unfold angle; linarith
  have htheta' : angle n≤Real.pi := by unfold angle; have := div_nonneg Real.pi_pos.le (Nat.cast_nonneg n); linarith
  have h := Real.cos_lt_cos_of_nonneg_of_le_pi (show 0≤Real.pi/2 by positivity) htheta' htheta
  simpa using h
theorem trig_cross (hn : 3≤n) (ho : Odd n) (i : ZMod n) :
  realInner (trigVec (i-1)) (trigVec i) = Real.cos (angle n) := by
  simp only [realInner,trigVec,dotProduct,Fin.sum_univ_two,Matrix.cons_val_zero,Matrix.cons_val_one]
  rw [← Real.cos_sub]
  have H := successor_val hn (i-1)
  rw [sub_add_cancel] at H
  by_cases ht : (i-1).val+1<n
  · rw [if_pos ht] at H
    rw [H,Nat.cast_add,Nat.cast_one]
    rw [show ((↑(i-1).val:ℝ)*angle n-(↑(i-1).val+1)*angle n) = -angle n by ring,Real.cos_neg]
  · rw [if_neg ht] at H
    have he : (i-1).val+1=n := by have := ZMod.val_lt (i-1); omega
    obtain ⟨k,hk⟩ := ho
    have hnc : (n:ℝ)≠0 := by exact_mod_cast (show n≠0 by omega)
    have Hn : (n:ℝ)*angle n = (k:ℝ)*(2*Real.pi) := by
      unfold angle
      field_simp [hnc]
      have hh : (n:ℝ)=2*(k:ℝ)+1 := by exact_mod_cast hk
      rw [hh]
      ring
    have hv : (((i-1).val:ℕ):ℝ) = (n:ℝ)-1 := by
      rw [show (i-1).val=n-1 by omega,Nat.cast_sub (by omega : 1≤n),Nat.cast_one]
    rw [H,Nat.cast_zero,zero_mul,sub_zero,hv,sub_mul,one_mul,Hn,Real.cos_nat_mul_two_pi_sub]
theorem actual_odd_cycle_counterexample (hn : 3≤n) (ho : Odd n) :
  (oddMat (trigVec (n:=n))).IsHermitian ∧
    (∀ i j : ZMod n, Matrix.PosSemidef ((fun p q => oddMat trigVec (i,p) (j,q)) : Matrix Two Two C)) ∧
    ¬ Perron _ (oddMat (trigVec (n:=n))) :=
  ⟨oddMat_hermitian _,odd_blocks_psd _,frustrated_odd_cycle_fails ho trigVec _ (angle_cos_neg hn) trig_norm (trig_cross hn ho)⟩
end
end HornPatterns



#print axioms HornPatterns.realInner
#print axioms HornPatterns.oddMat
#print axioms HornPatterns.odd_blocks_psd
#print axioms HornPatterns.prevInner
#print axioms HornPatterns.nextInner
#print axioms HornPatterns.odd_action
#print axioms HornPatterns.odd_negative_eigen
#print axioms HornPatterns.shift_sum_plus
#print axioms HornPatterns.shift_sum_minus
#print axioms HornPatterns.odd_alternating_zero
#print axioms HornPatterns.odd_real_recurrence_no_large
#print axioms HornPatterns.odd_coordinate_equations
#print axioms HornPatterns.odd_no_large_real_eigen
#print axioms HornPatterns.frustrated_odd_cycle_fails
#print axioms HornPatterns.rankOne_conj_entry
#print axioms HornPatterns.oddMat_hermitian
#print axioms HornPatterns.angle
#print axioms HornPatterns.trigVec
#print axioms HornPatterns.trig_norm
#print axioms HornPatterns.angle_cos_neg
#print axioms HornPatterns.trig_cross
#print axioms HornPatterns.actual_odd_cycle_counterexample
