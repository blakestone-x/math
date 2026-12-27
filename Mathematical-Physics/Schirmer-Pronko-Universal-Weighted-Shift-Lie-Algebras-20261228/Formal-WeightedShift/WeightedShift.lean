import Mathlib.Data.Matrix.Basic
import Mathlib.Data.Matrix.Mul
import Mathlib.Tactic
set_option linter.unusedSimpArgs false
set_option linter.unusedVariables false
open Matrix
open scoped BigOperators
namespace WeightedShift
variable {d : ℕ}
def E (a : Fin d → ℝ) : Matrix (Fin d) (Fin d) ℝ :=
  fun i j => if i.val = j.val+1 then a j else 0
def F (a : Fin d → ℝ) : Matrix (Fin d) (Fin d) ℝ := (E a)ᵀ
def J (d : ℕ) : Matrix (Fin d) (Fin d) ℝ :=
  fun i j => if j = i.rev then (-1 : ℝ)^i.val else 0
theorem J_mul_apply (A : Matrix (Fin d) (Fin d) ℝ) (i j : Fin d) :
    (J d * A) i j = (-1 : ℝ)^i.val * A i.rev j := by
  simp [Matrix.mul_apply,J,Finset.sum_ite_eq']
theorem mul_J_apply (A : Matrix (Fin d) (Fin d) ℝ) (i j : Fin d) :
    (A * J d) i j = A i j.rev * (-1 : ℝ)^j.rev.val := by
  simp only [Matrix.mul_apply,J]
  have h (k : Fin d) : j = k.rev ↔ k = j.rev := by
    constructor <;> intro hh <;> rw [hh] <;> simp
  simp_rw [h]
  simp [Finset.sum_ite_eq']
theorem rev_val (i : Fin d) : i.rev.val = d - 1 - i.val := by
  simp [Fin.rev]; omega
theorem E_form (a : Fin d → ℝ)
    (hs : ∀ i j : Fin d, i.val+j.val+2=d → a i=a j) :
    (E a)ᵀ * J d + J d * E a = 0 := by
  ext i j
  rw [Matrix.add_apply,mul_J_apply,J_mul_apply]
  simp only [Matrix.transpose_apply,E,Matrix.zero_apply]
  have he : i.rev.val = j.val + 1 ↔ j.rev.val = i.val + 1 := by
    rw [rev_val,rev_val]
    omega
  by_cases h : i.rev.val = j.val+1
  · rw [if_pos h,if_pos (he.mp h)]
    have hsym : a i = a j := hs i j (by rw [rev_val] at h; omega)
    rw [hsym, he.mp h, pow_succ]
    ring
  · rw [if_neg h,if_neg (fun hh => h (he.mpr hh))]
    ring
theorem F_form (a : Fin d → ℝ)
    (hs : ∀ i j : Fin d, i.val+j.val+2=d → a i=a j) :
    (F a)ᵀ * J d + J d * F a = 0 := by
  ext i j
  rw [Matrix.add_apply,mul_J_apply,J_mul_apply]
  simp only [F,Matrix.transpose_transpose,Matrix.transpose_apply,E,Matrix.zero_apply]
  have he : j.val = i.rev.val + 1 ↔ i.val = j.rev.val + 1 := by
    rw [rev_val,rev_val]
    omega
  by_cases h : j.val = i.rev.val+1
  · rw [if_pos h,if_pos (he.mp h)]
    have hsym : a j.rev = a i.rev := hs _ _ (by rw [rev_val,rev_val] at *; omega)
    rw [hsym, he.mp h, pow_succ]
    ring
  · rw [if_neg h,if_neg (fun hh => h (he.mpr hh))]
    ring
theorem J_transpose (d : ℕ) :
    (J d)ᵀ = (-1 : ℝ)^(d-1) • J d := by
  ext i j
  simp only [Matrix.transpose_apply,J,Matrix.smul_apply,smul_eq_mul]
  have he : i = j.rev ↔ j = i.rev := by
    constructor <;> intro hh <;> rw [hh] <;> simp
  by_cases h : j = i.rev
  · rw [if_pos (he.mpr h), if_pos h]
    subst j
    have hh : (d-1) = i.val + i.rev.val := by rw [rev_val]; omega
    rw [hh,pow_add]
    have hs : (-1:ℝ)^i.val * (-1:ℝ)^i.val = 1 := by
      rw [← mul_pow]
      norm_num
    symm
    calc
      _ = (-1:ℝ)^i.rev.val * ((-1:ℝ)^i.val * (-1:ℝ)^i.val) := by ring
      _ = _ := by rw [hs,mul_one]
  · rw [if_neg (fun hh => h (he.mp hh)),if_neg h]
    ring
theorem J_square (d : ℕ) :
    J d * J d = (-1 : ℝ)^(d-1) • (1 : Matrix (Fin d) (Fin d) ℝ) := by
  ext i j
  rw [J_mul_apply]
  simp only [J,Fin.rev_rev,Matrix.smul_apply,smul_eq_mul,Matrix.one_apply]
  by_cases h : i=j
  · subst j
    simp only [if_true]
    rw [← pow_add,mul_one]
    have hh : i.val + i.rev.val = d-1 := by rw [rev_val]; omega
    rw [hh]
  · rw [if_neg (Ne.symm h),if_neg h]
    ring
def skew (J : Matrix (Fin d) (Fin d) ℝ) (A : Matrix (Fin d) (Fin d) ℝ) : Prop :=
  Aᵀ * J + J * A = 0
def comm (A B : Matrix (Fin d) (Fin d) ℝ) := A * B - B * A
theorem skew_comm (K A B : Matrix (Fin d) (Fin d) ℝ) (ha : skew K A) (hb : skew K B) :
    skew K (comm A B) := by
  unfold skew at *
  unfold comm
  rw [Matrix.transpose_sub,Matrix.transpose_mul,Matrix.transpose_mul,sub_mul,mul_sub]
  have ha' : Aᵀ * K = -(K*A) := eq_neg_of_add_eq_zero_left ha
  have hb' : Bᵀ * K = -(K*B) := eq_neg_of_add_eq_zero_left hb
  have hba : Bᵀ * Aᵀ * K = K * (B*A) := by
    rw [mul_assoc,ha',mul_neg,← mul_assoc,hb',neg_mul,neg_neg,mul_assoc]
  have hab : Aᵀ * Bᵀ * K = K * (A*B) := by
    rw [mul_assoc,hb',mul_neg,← mul_assoc,ha',neg_mul,neg_neg,mul_assoc]
  rw [hba,hab]
  noncomm_ring

def before (a : Fin d → ℝ) (i : Fin d) : ℝ :=
  if h : 0 < i.val then (a ⟨i.val-1,by omega⟩)^2 else 0
def after (a : Fin d → ℝ) (i : Fin d) : ℝ :=
  if i.val+1 < d then (a i)^2 else 0
def hDiag (a : Fin d → ℝ) (i : Fin d) : ℝ := before a i - after a i
theorem EF_diagonal (a : Fin d → ℝ) : E a * F a = Matrix.diagonal (before a) := by
  ext i j
  simp only [Matrix.mul_apply,F,Matrix.transpose_apply,E,Matrix.diagonal_apply]
  by_cases hij : i=j
  · subst j
    rw [if_pos rfl]
    unfold before
    by_cases hi : 0 < i.val
    · rw [dif_pos hi]
      let p : Fin d := ⟨i.val-1,by omega⟩
      rw [Finset.sum_eq_single p]
      · have hp : i.val = p.val+1 := by dsimp [p]; omega
        rw [if_pos hp]
        change a p * a p = a p ^ 2
        ring
      · intro k hk hne
        have hneq : ¬ i.val = k.val+1 := by
          intro hh; apply hne; apply Fin.ext; dsimp [p]; omega
        simp [hneq]
      · simp
    · rw [dif_neg hi]
      apply Finset.sum_eq_zero
      intro k hk
      have hh : ¬ i.val = k.val+1 := by omega
      simp [hh]
  · rw [if_neg hij]
    apply Finset.sum_eq_zero
    intro k hk
    by_cases hi : i.val=k.val+1
    · have hj : ¬ j.val=k.val+1 := by intro hh; exact hij (Fin.ext (by omega))
      simp [hj]
    · simp [hi]
theorem FE_diagonal (a : Fin d → ℝ) : F a * E a = Matrix.diagonal (after a) := by
  ext i j
  simp only [Matrix.mul_apply,F,Matrix.transpose_apply,E,Matrix.diagonal_apply]
  by_cases hij : i=j
  · subst j
    rw [if_pos rfl]
    unfold after
    by_cases hi : i.val+1 < d
    · rw [if_pos hi]
      let p : Fin d := ⟨i.val+1,hi⟩
      rw [Finset.sum_eq_single p]
      · simp [p,pow_two]
      · intro k hk hne
        have hneq : ¬ k.val = i.val+1 := by
          intro hh; exact hne (Fin.ext hh)
        simp [hneq]
      · simp
    · rw [if_neg hi]
      apply Finset.sum_eq_zero
      intro k hk
      have hh : ¬ k.val = i.val+1 := by omega
      simp [hh]
  · rw [if_neg hij]
    apply Finset.sum_eq_zero
    intro k hk
    by_cases hi : k.val=i.val+1
    · have hj : ¬ k.val=j.val+1 := by intro hh; exact hij (Fin.ext (by omega))
      simp [hj]
    · simp [hi]
theorem comm_EF (a : Fin d → ℝ) : comm (E a) (F a) = Matrix.diagonal (hDiag a) := by
  unfold comm
  rw [EF_diagonal,FE_diagonal]
  ext i j
  simp [Matrix.diagonal_apply,hDiag]
  split_ifs <;> simp_all
theorem diagonal_comm_apply (z : Fin d → ℝ) (A : Matrix (Fin d) (Fin d) ℝ) (i j : Fin d) :
    comm (Matrix.diagonal z) A i j = (z i-z j)*A i j := by
  simp [comm,Matrix.diagonal_mul,Matrix.mul_diagonal]
  ring
theorem iterated_comm_apply (a : Fin d → ℝ) (i j : Fin d) :
    comm (comm (E a) (F a)) (E a) i j = (hDiag a i-hDiag a j)*E a i j := by
  rw [comm_EF,diagonal_comm_apply]
theorem grading_E (a : Fin d → ℝ) (c : ℝ) :
    comm (Matrix.diagonal (fun i : Fin d => (i.val : ℝ)-c)) (E a) = E a := by
  ext i j
  rw [diagonal_comm_apply]
  unfold E
  split_ifs with hh
  · have h : (i.val : ℝ) = (j.val : ℝ)+1 := by exact_mod_cast hh
    rw [h]
    ring
  · ring

theorem scalar_forces_adjacent (a : Fin (d+1) → ℝ) (lam : ℝ)
    (hp : ∀ i : Fin d, a i.castSucc ≠ 0)
    (h : comm (comm (E a) (F a)) (E a) = lam • E a) (i : Fin d) :
    hDiag a i.succ-hDiag a i.castSucc = lam := by
  have hh := congrFun (congrFun h i.succ) i.castSucc
  rw [iterated_comm_apply] at hh
  simp only [Matrix.smul_apply,smul_eq_mul,E,Fin.val_succ,Fin.val_castSucc,if_true] at hh
  exact (mul_right_cancel₀ (hp i) hh)
theorem scalar_diag_progression (a : Fin (d+1) → ℝ) (lam : ℝ)
    (hp : ∀ i : Fin d, a i.castSucc ≠ 0)
    (h : comm (comm (E a) (F a)) (E a) = lam • E a) (i : Fin (d+1)) :
    hDiag a i = hDiag a 0 + lam * i.val := by
  induction i using Fin.induction with
  | zero => simp
  | succ i ih =>
    have hh := scalar_forces_adjacent a lam hp h i
    rw [ih] at hh
    simp only [Fin.val_succ,Fin.val_castSucc,Nat.cast_add,Nat.cast_one] at hh ⊢
    linarith
theorem no_scalar_ad_comm (n : ℕ) (a : Fin (n+3) → ℝ)
    (hp : ∀ i : Fin (n+2), a i.castSucc ≠ 0)
    (hstrong : 2*(a 0)^2 < (a 1)^2) :
    ¬ ∃ lam : ℝ, comm (comm (E a) (F a)) (E a) = lam • E a := by
  rintro ⟨lam,h⟩
  have hfirst := scalar_forces_adjacent (d:=n+2) a lam hp h (0 : Fin (n+2))
  have h0 : hDiag a 0 = -(a 0)^2 := by
    simp [hDiag,before,after]
  have h1 : hDiag a 1 = (a 0)^2-(a 1)^2 := by
    unfold hDiag before after
    simp
  have hh : (0 : Fin (n+2)).succ = (1 : Fin (n+3)) := by ext; simp
  have hh0 : (0 : Fin (n+2)).castSucc = (0 : Fin (n+3)) := by ext; simp
  rw [hh,hh0,h0,h1] at hfirst
  have hlam : lam < 0 := by linarith
  let last : Fin (n+3) := Fin.last (n+2)
  have hend := scalar_diag_progression (d:=n+2) a lam hp h last
  have hlast : 0 ≤ hDiag a last := by
    unfold hDiag before after
    dsimp [last]
    rw [if_neg (by simp)]
    simpa only [sub_zero] using sq_nonneg (a ⟨n+1,by omega⟩)
  rw [h0] at hend
  have hn : 0 < (last.val : ℝ) := by dsimp [last]; positivity
  have hneg := mul_neg_of_neg_of_pos hlam hn
  nlinarith [sq_nonneg (a 0)]

-- Zero-based simple-root edge square weights, normalized in the short odd-dimension root.
def rootB (d r k : ℤ) : ℝ :=
  if k=r ∨ k+r+2=d then (if d=2*r+3 then 2 else 1) else 0
def cartan (d r s : ℤ) : ℝ :=
  if r=s then 2
  else if r+1=s then (if d=2*s+2 then -2 else -1)
  else if s+1=r then (if d=2*r+3 then -2 else -1) else 0
theorem rootB_symm (d r k : ℤ) :
    rootB d r (d-2-k) = rootB d r k := by
  unfold rootB
  have h : d-2-k=r ∨ d-2-k+r+2=d ↔ k=r ∨ k+r+2=d := by omega
  simp only [h]
theorem rootB_c_left (d r s : ℤ) (hr : 0 ≤ r) (hrs : 2*r+2 ≤ d)
    (hs : 0 ≤ s) (hss : 2*s+2 ≤ d) :
    2*rootB d r s-rootB d r (s-1)-rootB d r (s+1) = cartan d r s := by
  unfold rootB cartan
  split_ifs <;> norm_num <;> exfalso <;> omega
theorem rootB_c_reflected (d r s k : ℤ) (hr : 0 ≤ r) (hrs : 2*r+2 ≤ d)
    (hs : 0 ≤ s) (hss : 2*s+2 ≤ d) (hk : k=s ∨ k+s+2=d) :
    2*rootB d r k-rootB d r (k-1)-rootB d r (k+1) = cartan d r s := by
  rcases hk with rfl | hk
  · exact rootB_c_left d r k hr hrs hs hss
  · have h : k=d-2-s := by omega
    rw [h,rootB_symm]
    have h1 : d-2-s-1 = d-2-(s+1) := by ring
    have h2 : d-2-s+1 = d-2-(s-1) := by ring
    rw [h1,h2,rootB_symm,rootB_symm]
    have hh := rootB_c_left d r s hr hrs hs hss
    linarith
noncomputable def rootWeight (d : ℕ) (r : ℤ) (k : Fin d) : ℝ := Real.sqrt (rootB d r k.val)
theorem rootB_nonneg (d r k : ℤ) : 0 ≤ rootB d r k := by
  unfold rootB
  split_ifs <;> norm_num
theorem rootWeight_sq (d : ℕ) (r : ℤ) (k : Fin d) : (rootWeight d r k)^2 = rootB d r k.val := by
  unfold rootWeight
  exact Real.sq_sqrt (rootB_nonneg _ _ _)
theorem rootDiag (d : ℕ) (r : ℤ) (hr : 0 ≤ r) (hra : 2*r+2 ≤ d) (i : Fin d) :
    hDiag (rootWeight d r) i = rootB d r ((i.val:ℤ)-1) - rootB d r i.val := by
  unfold hDiag before after
  have hb : (if h : 0 < i.val then (rootWeight d r ⟨i.val-1,by omega⟩)^2 else 0) =
      rootB d r ((i.val:ℤ)-1) := by
    split_ifs with h
    · rw [rootWeight_sq]
      congr 1
      simp only [Nat.cast_sub (show 1 ≤ i.val by omega),Nat.cast_one]
    · unfold rootB
      rw [if_neg (show ¬ ((i.val:ℤ)-1=r ∨ (i.val:ℤ)-1+r+2=d) by omega)]
  have ha : (if i.val+1 < d then (rootWeight d r i)^2 else 0) = rootB d r i.val := by
    split_ifs with h
    · exact rootWeight_sq _ _ _
    · unfold rootB
      rw [if_neg (show ¬ ((i.val:ℤ)=r ∨ (i.val:ℤ)+r+2=d) by omega)]
  rw [hb,ha]
theorem actual_cartan_comm (d : ℕ) (r s : ℤ) (hr : 0 ≤ r) (hra : 2*r+2 ≤ d)
    (hs : 0 ≤ s) (hsa : 2*s+2 ≤ d) :
    comm (comm (E (rootWeight d r)) (F (rootWeight d r))) (E (rootWeight d s)) =
      cartan d r s • E (rootWeight d s) := by
  rw [comm_EF]
  ext i j
  rw [diagonal_comm_apply]
  simp only [Matrix.smul_apply,smul_eq_mul,E]
  by_cases hij : i.val=j.val+1
  · rw [if_pos hij]
    by_cases hk : (j.val:ℤ)=s ∨ (j.val:ℤ)+s+2=d
    · rw [rootDiag _ _ hr hra,rootDiag _ _ hr hra]
      have hh : (i.val:ℤ)=(j.val:ℤ)+1 := by exact_mod_cast hij
      rw [hh]
      have hc := rootB_c_reflected d r s j.val hr hra hs hsa hk
      have he : rootB d r ((j.val:ℤ)+1-1)=rootB d r j.val := by congr 1; ring
      rw [he]
      have hcc : rootB d r j.val-rootB d r ((j.val:ℤ)+1)-
          (rootB d r ((j.val:ℤ)-1)-rootB d r j.val)=cartan d r s := by linarith
      rw [hcc]
    · have hz : rootWeight d s j=0 := by
        unfold rootWeight rootB
        rw [if_neg hk,Real.sqrt_zero]
      rw [hz,mul_zero,mul_zero]
  · rw [if_neg hij]
    ring

noncomputable def spinCoeff (d r : ℤ) : ℝ :=
  ((r+1 : ℤ) : ℝ) * ((d-r-1 : ℤ) : ℝ) / (if d=2*r+3 then 4 else 2)
noncomputable def spinEdge (d k : ℤ) : ℝ :=
  ((k+1 : ℤ) : ℝ) * ((d-k-1 : ℤ) : ℝ) / 2
theorem coeff_rootB (d r k : ℤ) (h : k=r ∨ k+r+2=d) :
    spinCoeff d r * rootB d r k = spinEdge d k := by
  unfold spinCoeff rootB spinEdge
  rw [if_pos h]
  rcases h with rfl | hk
  · split_ifs <;> ring
  · have hh : k=d-r-2 := by omega
    rw [hh]
    push_cast
    split_ifs <;> ring
theorem spinEdge_sum (d n : ℕ) (hd : d=2*n ∨ d=2*n+1) (k : ℤ)
    (hk0 : -1 ≤ k) (hkd : k ≤ (d:ℤ)-1) :
    (∑ r : Fin n, spinCoeff d r.val * rootB d r.val k) = spinEdge d k := by
  by_cases hk : 0 ≤ k ∧ k+2≤d
  · let p := min k ((d:ℤ)-2-k)
    have hp0 : 0 ≤ p := by dsimp [p]; omega
    have hpn : p < n := by dsimp [p]; omega
    let r0 : Fin n := ⟨p.toNat,by omega⟩
    have hr0 : (r0.val:ℤ)=p := Int.toNat_of_nonneg hp0
    have hgood : k=(r0.val:ℤ) ∨ k+(r0.val:ℤ)+2=d := by rw [hr0]; dsimp [p]; omega
    rw [Finset.sum_eq_single r0]
    · exact coeff_rootB _ _ _ hgood
    · intro r hr hne
      have hbad : ¬ (k=(r.val:ℤ) ∨ k+(r.val:ℤ)+2=d) := by
        intro hh
        apply hne
        apply Fin.ext
        have h1 : (r.val:ℤ)=p := by
          dsimp [p]
          omega
        omega
      unfold rootB
      rw [if_neg hbad,mul_zero]
    · simp
  · have hb : k=-1 ∨ k=(d:ℤ)-1 := by omega
    have he : spinEdge d k=0 := by rcases hb with h | h <;> rw [h] <;> simp [spinEdge]
    rw [he]
    apply Finset.sum_eq_zero
    intro r hr
    have hbad : ¬ (k=(r.val:ℤ) ∨ k+(r.val:ℤ)+2=d) := by omega
    unfold rootB
    rw [if_neg hbad,mul_zero]
theorem actual_spin_decomposition (d n : ℕ) (hd : d=2*n ∨ d=2*n+1) :
    (∑ r : Fin n, spinCoeff d r.val • comm (E (rootWeight d r.val)) (F (rootWeight d r.val))) =
      Matrix.diagonal (fun i : Fin d => (i.val:ℝ)-((d:ℝ)-1)/2) := by
  ext i j
  simp only [Matrix.sum_apply,Matrix.smul_apply,smul_eq_mul,comm_EF,Matrix.diagonal_apply]
  by_cases hij : i=j
  · subst j
    simp only [if_true]
    have hdiag (r : Fin n) : hDiag (rootWeight d r.val) i =
        rootB d r.val ((i.val:ℤ)-1)-rootB d r.val i.val :=
      rootDiag _ _ (by omega) (by omega) _
    simp_rw [hdiag,mul_sub,Finset.sum_sub_distrib]
    rw [spinEdge_sum d n hd _ (by omega) (by omega),spinEdge_sum d n hd _ (by omega) (by omega)]
    unfold spinEdge
    push_cast
    ring
  · simp [hij]
end WeightedShift

#print axioms WeightedShift.E
#print axioms WeightedShift.F
#print axioms WeightedShift.J
#print axioms WeightedShift.J_mul_apply
#print axioms WeightedShift.mul_J_apply
#print axioms WeightedShift.rev_val
#print axioms WeightedShift.E_form
#print axioms WeightedShift.F_form
#print axioms WeightedShift.J_transpose
#print axioms WeightedShift.J_square
#print axioms WeightedShift.skew
#print axioms WeightedShift.comm
#print axioms WeightedShift.skew_comm
#print axioms WeightedShift.before
#print axioms WeightedShift.after
#print axioms WeightedShift.hDiag
#print axioms WeightedShift.EF_diagonal
#print axioms WeightedShift.FE_diagonal
#print axioms WeightedShift.comm_EF
#print axioms WeightedShift.diagonal_comm_apply
#print axioms WeightedShift.iterated_comm_apply
#print axioms WeightedShift.grading_E
#print axioms WeightedShift.scalar_forces_adjacent
#print axioms WeightedShift.scalar_diag_progression
#print axioms WeightedShift.no_scalar_ad_comm
#print axioms WeightedShift.rootB
#print axioms WeightedShift.cartan
#print axioms WeightedShift.rootB_symm
#print axioms WeightedShift.rootB_c_left
#print axioms WeightedShift.rootB_c_reflected
#print axioms WeightedShift.rootWeight
#print axioms WeightedShift.rootB_nonneg
#print axioms WeightedShift.rootWeight_sq
#print axioms WeightedShift.rootDiag
#print axioms WeightedShift.actual_cartan_comm
#print axioms WeightedShift.spinCoeff
#print axioms WeightedShift.spinEdge
#print axioms WeightedShift.coeff_rootB
#print axioms WeightedShift.spinEdge_sum
#print axioms WeightedShift.actual_spin_decomposition
