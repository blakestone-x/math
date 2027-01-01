import BPS.GroupClass
import BPS.Binary
open scoped BigOperators
namespace BPS
variable {ι : Type*} [Fintype ι] [DecidableEq ι]

noncomputable def groupObjective (t : ℝ) (x y z : ι→ℝ) :=
    (∏ i,N (x i) (y i) (z i))-2*(∏ i,H t (x i) (y i) (z i))

omit [DecidableEq ι] in
theorem groupObjective_perm_xy (t : ℝ) (x y z : ι→ℝ) : groupObjective t x y z=groupObjective t y x z := by
  unfold groupObjective
  have h1 : (∏i,N (x i) (y i) (z i))=∏i,N (y i) (x i) (z i) := Finset.prod_congr rfl (by intro i _; unfold N; ring)
  have h2 : (∏i,H t (x i) (y i) (z i))=∏i,H t (y i) (x i) (z i) := Finset.prod_congr rfl (by intro i _; unfold H; ring)
  rw [h1,h2]
omit [DecidableEq ι] in
theorem groupObjective_perm_xz (t : ℝ) (x y z : ι→ℝ) : groupObjective t x y z=groupObjective t z y x := by
  unfold groupObjective
  have h1 : (∏i,N (x i) (y i) (z i))=∏i,N (z i) (y i) (x i) := Finset.prod_congr rfl (by intro i _; unfold N; ring)
  have h2 : (∏i,H t (x i) (y i) (z i))=∏i,H t (z i) (y i) (x i) := Finset.prod_congr rfl (by intro i _; unfold H; ring)
  rw [h1,h2]

theorem local_product_update (t : ℝ) (x y z : ι→ℝ) (i : ι) (u : ℝ) :
    groupObjective t (Function.update x i u) y z =
      (∏j∈Finset.univ.erase i,N (x j) (y j) (z j))*N u (y i) (z i)-
      2*((∏j∈Finset.univ.erase i,H t (x j) (y j) (z j))*H t u (y i) (z i)) := by
  unfold groupObjective
  have hN : (∏ j∈Finset.univ.erase i,N ((Function.update x i u) j) (y j) (z j)) =
    ∏ j∈Finset.univ.erase i,N (x j) (y j) (z j) := by
    apply Finset.prod_congr rfl
    intro j hj; rw [Function.update_of_ne (Finset.mem_erase.mp hj).1]
  have hH : (∏ j∈Finset.univ.erase i,H t ((Function.update x i u) j) (y j) (z j)) =
    ∏ j∈Finset.univ.erase i,H t (x j) (y j) (z j) := by
    apply Finset.prod_congr rfl
    intro j hj; rw [Function.update_of_ne (Finset.mem_erase.mp hj).1]
  rw [←Finset.prod_erase_mul _ _ (Finset.mem_univ i),←Finset.prod_erase_mul _ _ (Finset.mem_univ i)]
  rw [hN,hH,Function.update_self]

theorem effective_div {t : ℝ} (x y z : ι→ℝ) (i : ι) :
    effective t x y z i =
      t*(∏ j∈Finset.univ.erase i,H t (x j) (y j) (z j))/
        (∏ j∈Finset.univ.erase i,N (x j) (y j) (z j)) := by
  unfold effective
  rw [Finset.prod_div_distrib,mul_div_assoc]

theorem partial_derivative_x (t : ℝ) (x y z : ι→ℝ) (i : ι) :
    HasDerivAt (fun u=>groupObjective t (Function.update x i u) y z)
      (2*(∏j∈Finset.univ.erase i,N (x j) (y j) (z j))*
          (x i*q (y i)*q (z i)-effective t x y z i*(y i+z i))) (x i) := by
  let A := ∏j∈Finset.univ.erase i,N (x j) (y j) (z j)
  let B := ∏j∈Finset.univ.erase i,H t (x j) (y j) (z j)
  have hA : 0<A := Finset.prod_pos (by intro j _; exact N_pos _ _ _)
  have he : (fun u=>groupObjective t (Function.update x i u) y z)=fun u=>A*N u (y i) (z i)-2*(B*H t u (y i) (z i)) :=
    funext (local_product_update t x y z i)
  rw [he]
  have ht : effective t x y z i=t*B/A := effective_div _ _ _ _
  rw [ht]
  change HasDerivAt (fun u=>A*N u (y i) (z i)-2*(B*H t u (y i) (z i))) (2*A*(x i*q (y i)*q (z i)-t*B/A*(y i+z i))) (x i)
  unfold N H q
  convert (((((hasDerivAt_id' (x i)).pow 2).const_add 1).mul_const (1+(y i)^2)).mul_const (1+(z i)^2)).const_mul A |>.sub
    ((((((hasDerivAt_id' (x i)).mul_const (y i)).add ((hasDerivAt_id' (x i)).mul_const (z i))).add_const (y i*z i)).const_mul t).const_add 1 |>.const_mul B |>.const_mul 2) using 1 ;
    field_simp [hA.ne'] ; ring

def groupCritical (t : ℝ) (x y z : ι→ℝ) : Prop :=
  ∀ i,deriv (fun u=>groupObjective t (Function.update x i u) y z) (x i)=0 ∧
    deriv (fun u=>groupObjective t x (Function.update y i u) z) (y i)=0 ∧
    deriv (fun u=>groupObjective t x y (Function.update z i u)) (z i)=0

theorem effective_perm_xy (t : ℝ) (x y z : ι→ℝ) (i : ι) : effective t x y z i=effective t y x z i := by
  unfold effective; congr 1
  apply Finset.prod_congr rfl; intro j _; unfold H N; ring
theorem effective_perm_xz (t : ℝ) (x y z : ι→ℝ) (i : ι) : effective t x y z i=effective t z y x i := by
  unfold effective; congr 1
  apply Finset.prod_congr rfl; intro j _; unfold H N; ring

theorem group_critical_iff (t : ℝ) (x y z : ι→ℝ) : groupCritical t x y z ↔ groupStationary t x y z := by
  have hx (a b c : ι→ℝ) (i : ι) :
    deriv (fun u=>groupObjective t (Function.update a i u) b c) (a i)=0 ↔
      a i*q (b i)*q (c i)=effective t a b c i*(b i+c i) := by
    rw [(partial_derivative_x t a b c i).deriv]
    have hA : 0<(∏j∈Finset.univ.erase i,N (a j) (b j) (c j)) := Finset.prod_pos (by intro j _; exact N_pos _ _ _)
    constructor
    · intro h; exact sub_eq_zero.mp ((mul_eq_zero.mp h).resolve_left (mul_pos (by norm_num) hA).ne')
    · intro h; rw [h,sub_self,mul_zero]
  have hy (i : ι) : (fun u=>groupObjective t x (Function.update y i u) z)=fun u=>groupObjective t (Function.update y i u) x z := funext (fun _=>groupObjective_perm_xy _ _ _ _)
  have hz (i : ι) : (fun u=>groupObjective t x y (Function.update z i u))=fun u=>groupObjective t (Function.update z i u) y x := funext (fun _=>groupObjective_perm_xz _ _ _ _)
  unfold groupCritical groupStationary tripleStationary
  constructor
  · intro h i
    have hI := h i
    rw [hy,hz] at hI
    have h1 := (hx x y z i).1 hI.1
    have h2 := (hx y x z i).1 hI.2.1
    have h3 := (hx z y x i).1 hI.2.2
    rw [←effective_perm_xy] at h2
    rw [←effective_perm_xz] at h3
    exact ⟨h1,h2,by convert h3 using 1 <;> ring⟩
  · intro h i
    have hI := h i
    rw [hy,hz]
    refine ⟨(hx x y z i).2 hI.1,(hx y x z i).2 ?_,(hx z y x i).2 ?_⟩
    · rw [←effective_perm_xy]; exact hI.2.1
    · rw [←effective_perm_xz]; convert hI.2.2 using 1 <;> ring

end BPS

#print axioms BPS.groupObjective_perm_xy
#print axioms BPS.groupObjective_perm_xz
#print axioms BPS.local_product_update
#print axioms BPS.effective_div
#print axioms BPS.partial_derivative_x
#print axioms BPS.effective_perm_xy
#print axioms BPS.effective_perm_xz
#print axioms BPS.group_critical_iff
