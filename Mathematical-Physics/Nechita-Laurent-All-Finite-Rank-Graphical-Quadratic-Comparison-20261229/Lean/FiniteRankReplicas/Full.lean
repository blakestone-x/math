import Mathlib.Tactic
import Mathlib.LinearAlgebra.Matrix.Trace
open scoped BigOperators
namespace CoordinateSubsetFormal
def subsets (q r : Nat) : Finset (Finset (Fin q)) := Finset.univ.powersetCard r
theorem subset_count (q r : Nat) : (subsets q r).card=q.choose r := by
 simp [subsets,Finset.card_powersetCard]
theorem containing_count {q r : Nat} (i : Fin q) (hr : 0 < r) :
 ((subsets q r).filter (fun S=>i ∈ S)).card=(q-1).choose (r-1) := by
 classical
 have he : ((subsets q r).filter (fun S=>i ∈ S)).card =
    ((Finset.univ.erase i).powersetCard (r-1)).card := by
   apply Finset.card_bij (fun S _=>S.erase i)
   · intro S hS
     obtain ⟨hS,hi⟩ := Finset.mem_filter.mp hS
     obtain ⟨hs,hcard⟩ := Finset.mem_powersetCard.mp hS
     apply Finset.mem_powersetCard.mpr
     refine ⟨?_,?_⟩
     · intro j hj
       obtain ⟨hji,hjS⟩ := Finset.mem_erase.mp hj
       exact Finset.mem_erase.mpr ⟨hji,hs hjS⟩
     · rw [Finset.card_erase_of_mem hi,hcard]
   · intro A hA B hB he
     have hAi := (Finset.mem_filter.mp hA).2
     have hBi := (Finset.mem_filter.mp hB).2
     rw [← Finset.insert_erase hAi,← Finset.insert_erase hBi,he]
   · intro T hT
     obtain ⟨hsub,hcard⟩ := Finset.mem_powersetCard.mp hT
     have hi : i∉T := fun h=> (Finset.mem_erase.mp (hsub h)).1 rfl
     refine ⟨insert i T,?_,Finset.erase_insert hi⟩
     apply Finset.mem_filter.mpr
     refine ⟨Finset.mem_powersetCard.mpr ⟨Finset.subset_univ _,?_⟩,Finset.mem_insert_self _ _⟩
     rw [Finset.card_insert_of_notMem hi,hcard]
     omega
 rw [he,Finset.card_powersetCard,Finset.card_erase_of_mem (Finset.mem_univ i)]
 simp
theorem projected_dot_sum {q r : Nat} (hr : 0 < r) (u v : Fin q → ℝ) :
 (∑ S ∈ subsets q r, ∑ i ∈ S,u i*v i)=
 ((q-1).choose (r-1):ℝ)*(∑ i,u i*v i) := by
 classical
 calc
  (∑ S ∈ subsets q r, ∑ i ∈ S,u i*v i) =
     ∑ S ∈ subsets q r, ∑ i : Fin q, if i ∈ S then u i*v i else 0 := by
      apply Finset.sum_congr rfl
      intro S _
      rw [← Finset.sum_filter]
      congr 1
      ext i
      simp
  _ = ∑ i : Fin q, ∑ S ∈ subsets q r, if i ∈ S then u i*v i else 0 := Finset.sum_comm
  _ = ∑ i : Fin q, ((q-1).choose (r-1):ℝ)*(u i*v i) := by
      apply Finset.sum_congr rfl
      intro i _
      rw [← Finset.sum_filter,Finset.sum_const,containing_count i hr]
      simp [nsmul_eq_mul]
  _ = _ := by rw [Finset.mul_sum]
theorem choose_ratio {q r : Nat} (hr : 0 < r) (hrq : r ≤ q) :
 ((q-1).choose (r-1):ℝ)/(q.choose r:ℝ)=(r:ℝ)/q := by
 have h := Nat.choose_mul (n:=q) (k:=r) (s:=1) (show 1 ≤ r by omega)
 simp only [Nat.choose_one_right] at h
 have hcast : (q.choose r:ℝ)*r=q*((q-1).choose (r-1):ℝ) := by exact_mod_cast h
 have hq : 0 < q := lt_of_lt_of_le hr hrq
 have hcount : (0:ℝ) < q.choose r := by exact_mod_cast Nat.choose_pos hrq
 apply (div_eq_div_iff (ne_of_gt hcount) (by exact_mod_cast (Nat.ne_of_gt hq))).mpr
 nlinarith
theorem exact_subset_isotropy {q r : Nat} (hr : 0 < r) (hrq : r ≤ q) (u v : Fin q → ℝ) :
 (∑ S ∈ subsets q r, ∑ i ∈ S,u i*v i)/(subsets q r).card =
 (r:ℝ)/q*(∑ i,u i*v i) := by
 rw [projected_dot_sum hr,subset_count]
 calc
  _ = (((q-1).choose (r-1):ℝ)/(q.choose r:ℝ))*(∑ i,u i*v i) := by ring
  _ = _ := by rw [choose_ratio hr hrq]
end CoordinateSubsetFormal

open scoped BigOperators
namespace ReplicaMomentFormal
noncomputable def dot {r : Nat} (u v : Fin r → ℝ) : ℝ := ∑ l,u l*v l
noncomputable def avg {N k r : Nat} (w : Fin N → Fin k → Fin r → ℝ) (i : Fin N) (l : Fin r) : ℝ :=
 (∑ a : Fin k,w i a l)/(k:ℝ)
noncomputable def expect {Ω : Type*} [Fintype Ω] (p f : Ω → ℝ) : ℝ := ∑ ω,p ω*f ω
theorem avg_dot {N k r : Nat} (w : Fin N → Fin k → Fin r → ℝ) (i j : Fin N) :
 dot (avg w i) (avg w j)=
 (∑ a : Fin k,∑ b : Fin k,dot (w i a) (w j b))/(k:ℝ)^2 := by
 unfold dot avg
 have h (l : Fin r) : (∑ a : Fin k,w i a l)*(∑ b : Fin k,w j b l)=
     ∑ a : Fin k,∑ b : Fin k,w i a l*w j b l := by
   rw [Finset.sum_mul]
   simp_rw [Finset.mul_sum]
 calc
  (∑ l : Fin r, ((∑ a : Fin k,w i a l)/(k:ℝ))*((∑ b : Fin k,w j b l)/(k:ℝ))) =
     (∑ l : Fin r,∑ a : Fin k,∑ b : Fin k,w i a l*w j b l)/(k:ℝ)^2 := by
       rw [Finset.sum_div]
       apply Finset.sum_congr rfl
       intro l _
       rw [← h l]
       ring
  _ = _ := by
   congr 1
   rw [Finset.sum_comm]
   apply Finset.sum_congr rfl
   intro a _
   rw [Finset.sum_comm]
theorem expected_avg_dot {Ω : Type*} [Fintype Ω] (p : Ω → ℝ)
 {N k r : Nat} (w : Ω → Fin N → Fin k → Fin r → ℝ) (i j : Fin N) :
 expect p (fun ω=>dot (avg (w ω) i) (avg (w ω) j)) =
 (∑ a : Fin k,∑ b : Fin k,expect p (fun ω=>dot (w ω i a) (w ω j b)))/(k:ℝ)^2 := by
 unfold expect
 simp_rw [avg_dot,← mul_div_assoc]
 rw [← Finset.sum_div]
 congr 1
 simp_rw [Finset.mul_sum]
 rw [Finset.sum_comm]
 apply Finset.sum_congr rfl
 intro a _
 rw [Finset.sum_comm]
theorem replica_second_moment {Ω : Type*} [Fintype Ω] (p : Ω → ℝ)
 {N k r : Nat} (hk : 0 < k) (w : Ω → Fin N → Fin k → Fin r → ℝ) (G : Fin N → Fin N → ℝ)
 (ρ : ℝ) (hdiag : ∀ i,G i i=1)
 (h : ∀ i j a b, expect p (fun ω=>dot (w ω i a) (w ω j b)) =
     if i=j ∧ a=b then 1 else ρ*G i j) (i j : Fin N) :
 expect p (fun ω=>dot (avg (w ω) i) (avg (w ω) j)) =
 ρ*G i j + if i=j then (1-ρ)/(k:ℝ) else 0 := by
 classical
 rw [expected_avg_dot]
 have he (a b : Fin k) : expect p (fun ω=>dot (w ω i a) (w ω j b)) =
   ρ*G i j+(if i=j ∧ a=b then 1-ρ else 0) := by
   rw [h]
   by_cases hh : i=j ∧ a=b
   · obtain ⟨hij,hab⟩ := hh
     subst j
     subst b
     simp [hdiag]
   · simp [hh]
 simp_rw [he,Finset.sum_add_distrib]
 have hk' : (k:ℝ)≠0 := by exact_mod_cast (Nat.ne_of_gt hk)
 by_cases hij : i=j
 · subst j
   simp only [true_and,hdiag,mul_one]
   simp [Finset.sum_const,nsmul_eq_mul]
   field_simp
 · simp [hij,Finset.sum_const,nsmul_eq_mul]
   field_simp
end ReplicaMomentFormal

open Matrix
open scoped Matrix
namespace ReplicaProjectionFormal
variable {N q : Nat}
noncomputable def projection (U : Matrix (Fin N) (Fin q) ℝ) (c : ℝ) :
 Matrix (Fin N) (Fin N) ℝ := c⁻¹ • (U*Uᵀ)
noncomputable def covariance (U : Matrix (Fin N) (Fin q) ℝ) (rho e : ℝ) :
 Matrix (Fin N) (Fin N) ℝ := rho • (U*Uᵀ)+e • 1
theorem projection_fixes (U : Matrix (Fin N) (Fin q) ℝ) (c : ℝ) (hc : c ≠ 0)
 (hU : Uᵀ*U=c • (1:Matrix (Fin q) (Fin q) ℝ)) :
 projection U c*U=U := by
 unfold projection
 rw [Matrix.smul_mul,Matrix.mul_assoc,hU,Matrix.mul_smul,Matrix.mul_one,smul_smul,inv_mul_cancel₀ hc,one_smul]
theorem projection_idempotent (U : Matrix (Fin N) (Fin q) ℝ) (c : ℝ) (hc : c ≠ 0)
 (hU : Uᵀ*U=c • (1:Matrix (Fin q) (Fin q) ℝ)) :
 projection U c*projection U c=projection U c := by
 conv_lhs => arg 2; unfold projection
 rw [Matrix.mul_smul,← Matrix.mul_assoc,projection_fixes U c hc hU]
 rfl
theorem projection_trace (U : Matrix (Fin N) (Fin q) ℝ) (c : ℝ) (hc : c ≠ 0)
 (hU : Uᵀ*U=c • (1:Matrix (Fin q) (Fin q) ℝ)) :
 (projection U c).trace=q := by
 unfold projection
 rw [Matrix.trace_smul,Matrix.trace_mul_comm,hU,Matrix.trace_smul,Matrix.trace_one]
 simp [smul_eq_mul]
 field_simp
theorem transformed_covariance (U : Matrix (Fin N) (Fin q) ℝ) (c rho e : ℝ)
 (hc : c ≠ 0) (hU : Uᵀ*U=c • (1:Matrix (Fin q) (Fin q) ℝ)) :
 c⁻¹^2 • (Uᵀ*covariance U rho e*U) = (rho+e/c) • (1:Matrix (Fin q) (Fin q) ℝ) := by
 unfold covariance
 rw [Matrix.mul_add,Matrix.add_mul,Matrix.mul_smul,Matrix.mul_smul,Matrix.smul_mul,Matrix.smul_mul]
 have he : Uᵀ*(U*Uᵀ)*U=(Uᵀ*U)*(Uᵀ*U) := by simp [Matrix.mul_assoc]
 rw [he,Matrix.mul_one,hU,Matrix.smul_mul,Matrix.mul_smul,Matrix.one_mul]
 simp only [smul_add,smul_smul]
 rw [← add_smul]
 congr 1
 field_simp
theorem transformed_trace (U : Matrix (Fin N) (Fin q) ℝ) (rho e : ℝ)
 (hN : 0 < N) (hq : 0 < q)
 (hU : Uᵀ*U=((N:ℝ)/q) • (1:Matrix (Fin q) (Fin q) ℝ)) :
 ((q:ℝ)/N)^2*((Uᵀ*covariance U rho e*U).trace)=(q:ℝ)*rho+(q:ℝ)^2*e/N := by
 have hc : ((N:ℝ)/q)≠0 := by positivity
 have he := transformed_covariance U ((N:ℝ)/q) rho e hc hU
 have ht := congrArg Matrix.trace he
 rw [Matrix.trace_smul,Matrix.trace_smul,Matrix.trace_one] at ht
 simp only [smul_eq_mul,Fintype.card_fin] at ht
 rw [inv_div] at ht
 rw [ht]
 have hN' : (N:ℝ)≠0 := by positivity
 have hq' : (q:ℝ)≠0 := by positivity
 field_simp
theorem residual_covariance (U : Matrix (Fin N) (Fin q) ℝ) (c rho e : ℝ)
 (hc : c ≠ 0) (hU : Uᵀ*U=c • (1:Matrix (Fin q) (Fin q) ℝ)) :
 (1-projection U c)*covariance U rho e*(1-projection U c)=e • (1-projection U c) := by
 have hfix := projection_fixes U c hc hU
 have hzero : (1-projection U c)*U=0 := by rw [Matrix.sub_mul,Matrix.one_mul,hfix,sub_self]
 have hid := projection_idempotent U c hc hU
 have hres : (1-projection U c)*(1-projection U c)=1-projection U c := by
   rw [Matrix.sub_mul,Matrix.one_mul,Matrix.mul_sub,Matrix.mul_one,hid,sub_self,sub_zero]
 unfold covariance
 rw [Matrix.mul_add,Matrix.mul_smul,Matrix.mul_smul,← Matrix.mul_assoc (1-projection U c) U Uᵀ,
     hzero,Matrix.zero_mul,smul_zero,zero_add,Matrix.mul_one,Matrix.smul_mul,hres]
theorem residual_trace (U : Matrix (Fin N) (Fin q) ℝ) (c rho e : ℝ)
 (hc : c ≠ 0) (hU : Uᵀ*U=c • (1:Matrix (Fin q) (Fin q) ℝ)) :
 ((1-projection U c)*covariance U rho e*(1-projection U c)).trace=e*((N:ℝ)-q) := by
 rw [residual_covariance U c rho e hc hU,Matrix.trace_smul,Matrix.trace_sub,Matrix.trace_one,projection_trace U c hc hU]
 simp [smul_eq_mul]
noncomputable def frobSq {m n : Nat} (A : Matrix (Fin m) (Fin n) ℝ) : ℝ :=
 ∑ i,∑ j,(A i j)^2
theorem trace_gram {m n : Nat} (A : Matrix (Fin m) (Fin n) ℝ) :
 (A*Aᵀ).trace=frobSq A := by
 simp [Matrix.trace,Matrix.mul_apply,Matrix.transpose_apply,frobSq,pow_two]
theorem finite_covariance_push {Ω : Type*} [Fintype Ω] {m n r : Nat}
 (p : Ω → ℝ) (L : Matrix (Fin m) (Fin n) ℝ) (A : Ω → Matrix (Fin n) (Fin r) ℝ) :
 (∑ ω,p ω • ((L*A ω)*(L*A ω)ᵀ)) =
 L*(∑ ω,p ω • (A ω*(A ω)ᵀ))*Lᵀ := by
 rw [Matrix.mul_sum,Matrix.sum_mul]
 apply Finset.sum_congr rfl
 intro ω _
 simp [Matrix.transpose_mul,Matrix.mul_smul,Matrix.smul_mul,Matrix.mul_assoc]
theorem finite_expected_norm_push {Ω : Type*} [Fintype Ω] {m n r : Nat}
 (p : Ω → ℝ) (L : Matrix (Fin m) (Fin n) ℝ) (A : Ω → Matrix (Fin n) (Fin r) ℝ) :
 (∑ ω,p ω * frobSq (L*A ω)) =
 (L*(∑ ω,p ω • (A ω*(A ω)ᵀ))*Lᵀ).trace := by
 have h := congrArg Matrix.trace (finite_covariance_push p L A)
 simpa only [Matrix.trace_sum,Matrix.trace_smul,smul_eq_mul,trace_gram] using h
theorem projection_symmetric (U : Matrix (Fin N) (Fin q) ℝ) (c : ℝ) :
 (projection U c)ᵀ=projection U c := by
 simp [projection,Matrix.transpose_smul,Matrix.transpose_mul]
theorem expected_residual_exact {Ω : Type*} [Fintype Ω] {r : Nat}
 (p : Ω → ℝ) (A : Ω → Matrix (Fin N) (Fin r) ℝ) (U : Matrix (Fin N) (Fin q) ℝ) (c rho e : ℝ)
 (hc : c ≠ 0) (hU : Uᵀ*U=c • (1:Matrix (Fin q) (Fin q) ℝ))
 (hCov : (∑ ω,p ω • (A ω*(A ω)ᵀ))=covariance U rho e) :
 (∑ ω,p ω*frobSq ((1-projection U c)*A ω))=e*((N:ℝ)-q) := by
 rw [finite_expected_norm_push,hCov,Matrix.transpose_sub,Matrix.transpose_one,projection_symmetric]
 exact residual_trace U c rho e hc hU
theorem expected_projected_exact {Ω : Type*} [Fintype Ω] {r : Nat}
 (p : Ω → ℝ) (A : Ω → Matrix (Fin N) (Fin r) ℝ) (U : Matrix (Fin N) (Fin q) ℝ) (rho e : ℝ)
 (hN : 0 < N) (hq : 0 < q)
 (hU : Uᵀ*U=((N:ℝ)/q) • (1:Matrix (Fin q) (Fin q) ℝ))
 (hCov : (∑ ω,p ω • (A ω*(A ω)ᵀ))=covariance U rho e) :
 (∑ ω,p ω*frobSq ((((q:ℝ)/N) • Uᵀ)*A ω))=(q:ℝ)*rho+(q:ℝ)^2*e/N := by
 rw [finite_expected_norm_push,hCov,Matrix.transpose_smul,Matrix.transpose_transpose,Matrix.smul_mul,Matrix.smul_mul,Matrix.mul_smul,smul_smul,Matrix.trace_smul]
 simp only [smul_eq_mul]
 rw [← pow_two]
 exact transformed_trace U rho e hN hq hU
end ReplicaProjectionFormal

namespace ReplicaFullFormal
open scoped Matrix
open CoordinateSubsetFormal ReplicaMomentFormal ReplicaProjectionFormal
noncomputable def avgMatrix {Ω : Type*} {N k r : Nat} (w : Ω → Fin N → Fin k → Fin r → ℝ) (ω : Ω) :
 Matrix (Fin N) (Fin r) ℝ := fun i l=>avg (w ω) i l
theorem actual_matrix_covariance {Ω : Type*} [Fintype Ω] (p : Ω → ℝ)
 {N q k r : Nat} (hk : 0 < k) (w : Ω → Fin N → Fin k → Fin r → ℝ)
 (U : Matrix (Fin N) (Fin q) ℝ) (ρ : ℝ)
 (hdiag : ∀ i,(U*Uᵀ) i i=1)
 (h : ∀ i j a b, expect p (fun ω=>dot (w ω i a) (w ω j b)) =
  if i=j ∧ a=b then 1 else ρ*(U*Uᵀ) i j) :
 (∑ ω,p ω • (avgMatrix w ω*(avgMatrix w ω)ᵀ)) =
 covariance U ρ ((1-ρ)/(k:ℝ)) := by
 ext i j
 have he := replica_second_moment p hk w (U*Uᵀ) ρ hdiag h i j
 simp only [Matrix.sum_apply,Matrix.smul_apply,smul_eq_mul,covariance,Matrix.add_apply]
 simp only [Matrix.mul_apply,Matrix.transpose_apply,avgMatrix]
 change ∑ ω,p ω*(∑ l,avg (w ω) i l*avg (w ω) j l) =
    ρ*(U*Uᵀ) i j + ((1-ρ)/(k:ℝ))*(1:Matrix (Fin N) (Fin N) ℝ) i j
 by_cases hij : i=j
 · subst j
   simpa [expect,dot,Matrix.one_apply] using he
 · simpa [expect,dot,Matrix.one_apply,hij] using he
theorem all_replica_norm_moments {Ω : Type*} [Fintype Ω] (p : Ω → ℝ)
 {N q k r : Nat} (hN : 0 < N) (hq : 0 < q) (hk : 0 < k)
 (w : Ω → Fin N → Fin k → Fin r → ℝ) (U : Matrix (Fin N) (Fin q) ℝ) (ρ : ℝ)
 (hdiag : ∀ i,(U*Uᵀ) i i=1)
 (hU : Uᵀ*U=((N:ℝ)/q) • (1:Matrix (Fin q) (Fin q) ℝ))
 (h : ∀ i j a b, expect p (fun ω=>dot (w ω i a) (w ω j b)) =
  if i=j ∧ a=b then 1 else ρ*(U*Uᵀ) i j) :
 (∑ ω,p ω*frobSq ((((q:ℝ)/N) • Uᵀ)*avgMatrix w ω)) =
 (q:ℝ)*ρ+(q:ℝ)^2*((1-ρ)/(k:ℝ))/N ∧
 (∑ ω,p ω*frobSq ((1-projection U ((N:ℝ)/q))*avgMatrix w ω)) =
 ((1-ρ)/(k:ℝ))*((N:ℝ)-q) := by
 have hCov := actual_matrix_covariance p hk w U ρ hdiag h
 exact ⟨expected_projected_exact p (avgMatrix w) U ρ ((1-ρ)/(k:ℝ)) hN hq hU hCov,
   expected_residual_exact p (avgMatrix w) U ((N:ℝ)/q) ρ ((1-ρ)/(k:ℝ)) (by positivity) hU hCov⟩
end ReplicaFullFormal
#print axioms CoordinateSubsetFormal.subset_count
#print axioms CoordinateSubsetFormal.containing_count
#print axioms CoordinateSubsetFormal.projected_dot_sum
#print axioms CoordinateSubsetFormal.choose_ratio
#print axioms CoordinateSubsetFormal.exact_subset_isotropy
#print axioms ReplicaMomentFormal.avg_dot
#print axioms ReplicaMomentFormal.expected_avg_dot
#print axioms ReplicaMomentFormal.replica_second_moment
#print axioms ReplicaProjectionFormal.projection_fixes
#print axioms ReplicaProjectionFormal.projection_idempotent
#print axioms ReplicaProjectionFormal.projection_trace
#print axioms ReplicaProjectionFormal.transformed_covariance
#print axioms ReplicaProjectionFormal.transformed_trace
#print axioms ReplicaProjectionFormal.residual_covariance
#print axioms ReplicaProjectionFormal.residual_trace
#print axioms ReplicaProjectionFormal.trace_gram
#print axioms ReplicaProjectionFormal.finite_covariance_push
#print axioms ReplicaProjectionFormal.finite_expected_norm_push
#print axioms ReplicaProjectionFormal.projection_symmetric
#print axioms ReplicaProjectionFormal.expected_residual_exact
#print axioms ReplicaProjectionFormal.expected_projected_exact
#print axioms ReplicaFullFormal.actual_matrix_covariance
#print axioms ReplicaFullFormal.all_replica_norm_moments
