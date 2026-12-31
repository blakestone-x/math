import Weights.AllSubspaces
import Mathlib.RingTheory.Trace.Basic
import Mathlib.LinearAlgebra.BilinearForm.Orthogonal
open scoped BigOperators
open LinearMap
namespace Weights
set_option maxHeartbeats 2000000
noncomputable section
universe u v
variable (K : Type u) [Field K] [Fintype K] [DecidableEq K]
variable (k : Type v) [Field k] [Fintype k] [Algebra k K]
variable (r : ℕ)

def traceB : LinearMap.BilinForm k (Fin r→K) where
  toFun x := {
    toFun y := Algebra.trace k K (dot K r x y)
    map_add' := by intro y z; simp [dot,mul_add,Finset.sum_add_distrib]
    map_smul' := by
      intro c y
      change Algebra.trace k K (dot K r x (c•y))=c•Algebra.trace k K (dot K r x y)
      have he : dot K r x (c•y)=c•dot K r x y := by
        unfold dot
        simp [Algebra.smul_def,Finset.mul_sum,mul_left_comm]
      rw [he,map_smul]
  }
  map_add' := by
    intro x y
    apply LinearMap.ext
    intro z
    change Algebra.trace k K (dot K r (x+y) z)=Algebra.trace k K (dot K r x z)+Algebra.trace k K (dot K r y z)
    simp [dot,add_mul,Finset.sum_add_distrib]
  map_smul' := by
    intro c x
    apply LinearMap.ext
    intro z
    change Algebra.trace k K (dot K r (c•x) z)=c•Algebra.trace k K (dot K r x z)
    have he : dot K r (c•x) z=c•dot K r x z := by
      unfold dot
      simp [Algebra.smul_def,Finset.mul_sum,mul_assoc]
    rw [he,map_smul]

omit [Fintype K] [DecidableEq K] [Fintype k] in
theorem traceB_apply (x y : Fin r→K) : traceB K k r x y=Algebra.trace k K (dot K r x y) := rfl

omit [Fintype K] [DecidableEq K] [Fintype k] in
theorem traceB_symm (x y : Fin r→K) : traceB K k r x y=traceB K k r y x := by
  simp [traceB_apply,dot,mul_comm]

omit [Fintype K] [DecidableEq K] [Fintype k] in
omit [Fintype K] [DecidableEq K] [Fintype k] in
theorem traceB_refl : (traceB K k r).IsRefl := by
  intro x y h
  rwa [traceB_symm]

omit [DecidableEq K] in
theorem traceB_nondegenerate : (traceB K k r).Nondegenerate := by
  have htr := traceForm_nondegenerate k K
  constructor
  · intro x hx
    funext i
    apply htr.1 (x i)
    intro y
    have he := hx (Pi.single i y)
    rw [traceB_apply] at he
    change Algebra.trace k K (dot K r x (Pi.single i y))=0 at he
    have hd : dot K r x (Pi.single i y)=x i*y := by
      unfold dot
      rw [Finset.sum_eq_single i]
      · simp
      · intro b _ hb;simp [Pi.single_eq_of_ne hb]
      · simp
    rwa [hd,←Algebra.traceForm_apply] at he
  · intro y hy
    funext i
    apply htr.2 (y i)
    intro x
    have he := hy (Pi.single i x)
    rw [traceB_symm,traceB_apply] at he
    have hd : dot K r y (Pi.single i x)=y i*x := by
      unfold dot
      rw [Finset.sum_eq_single i]
      · simp
      · intro b _ hb;simp [Pi.single_eq_of_ne hb]
      · simp
    rw [hd,mul_comm,←Algebra.traceForm_apply] at he
    exact he

def traceOrth (U : Submodule k (Fin r→K)) : Submodule k (Fin r→K) :=
    (traceB K k r).orthogonal U

def dotOrth (S : Submodule K (Fin r→K)) : Submodule K (Fin r→K) :=
  ⨅ s : S, hyperplane K r s.val

omit [Fintype K] [DecidableEq K] in
theorem dotOrth_mem (S : Submodule K (Fin r→K)) (x : Fin r→K) :
    x∈dotOrth K r S ↔ ∀ s : S, dot K r s.val x=0 := by
  rw [dotOrth,Submodule.mem_iInf]
  rfl

omit [DecidableEq K] in
theorem trace_dot_orth (S : Submodule K (Fin r→K)) :
    traceOrth K k r (S.restrictScalars k)=(dotOrth K r S).restrictScalars k := by
  ext x
  change x∈(traceB K k r).orthogonal (S.restrictScalars k) ↔ x∈dotOrth K r S
  rw [LinearMap.BilinForm.mem_orthogonal_iff,dotOrth_mem]
  change (∀ s, s∈S → Algebra.trace k K (dot K r s x)=0) ↔ _
  constructor
  · intro h s
    apply (traceForm_nondegenerate k K).1 (dot K r s.val x)
    intro a
    have ht := h (a•s.val) (S.smul_mem a s.property)
    have he : dot K r (a•s.val) x=dot K r s.val x*a := by
      unfold dot
      simp [smul_eq_mul,Finset.mul_sum,mul_left_comm,mul_comm]
    rw [he,←Algebra.traceForm_apply] at ht
    exact ht
  · intro h s hs
    have he := h ⟨s,hs⟩
    change dot K r s x=0 at he
    rw [he,map_zero]

omit [DecidableEq K] in
theorem traceOrth_twice (U : Submodule k (Fin r→K)) :
    traceOrth K k r (traceOrth K k r U)=U :=
  LinearMap.BilinForm.orthogonal_orthogonal (traceB_nondegenerate K k r) (traceB_refl K k r) U

omit [DecidableEq K] in
theorem traceOrth_finrank (U : Submodule k (Fin r→K)) :
    Module.finrank k (traceOrth K k r U)=Module.finrank k (Fin r→K)-Module.finrank k U :=
  LinearMap.BilinForm.finrank_orthogonal (traceB_nondegenerate K k r) U

omit [Fintype K] [DecidableEq K] [Fintype k] in
theorem traceOrth_sup (U W : Submodule k (Fin r→K)) :
    traceOrth K k r (U⊔W)=traceOrth K k r U ⊓ traceOrth K k r W := by
  ext x
  simp only [traceOrth,LinearMap.BilinForm.mem_orthogonal_iff,LinearMap.BilinForm.IsOrtho,Submodule.mem_inf]
  constructor
  · intro h
    exact ⟨fun u hu=>h u (Submodule.mem_sup_left hu),fun w hw=>h w (Submodule.mem_sup_right hw)⟩
  · rintro ⟨hU,hW⟩ y hy
    rw [Submodule.mem_sup] at hy
    obtain ⟨u,hu,w,hw,rfl⟩ := hy
    rw [map_add,LinearMap.add_apply,hU u hu,hW w hw,zero_add]

omit [DecidableEq K] in
theorem dimension_transfer (U : Submodule k (Fin r→K)) (S : Submodule K (Fin r→K)) :
    subWeight K k r U S+Module.finrank k (Fin r→K)=
      Module.finrank k U+Module.finrank k (S.restrictScalars k)+
      subWeight K k r (traceOrth K k r U) (dotOrth K r S) := by
  have h := Submodule.finrank_sup_add_finrank_inf_eq U (S.restrictScalars k)
  have hd := traceOrth_finrank K k r (U⊔S.restrictScalars k)
  rw [traceOrth_sup,trace_dot_orth] at hd
  unfold subWeight
  have hle := Submodule.finrank_le (U⊔S.restrictScalars k)
  omega

omit [Fintype K] [DecidableEq K] in
theorem dotOrth_line (p : Fin r→K) : dotOrth K r (pointLine K r p)=hyperplane K r p := by
  ext x
  rw [dotOrth_mem]
  change (∀ s : pointLine K r p, dot K r s.val x=0) ↔ dot K r p x=0
  constructor
  · intro h
    exact h ⟨p,Submodule.subset_span (Set.mem_singleton p)⟩
  · intro h s
    obtain ⟨a,ha⟩ := Submodule.mem_span_singleton.mp s.property
    rw [←ha]
    unfold dot at *
    simp [smul_eq_mul,mul_assoc,←Finset.mul_sum,h]

omit [Fintype K] [DecidableEq K] [Fintype k] in
theorem pointLine_rank (p : Fin r→K) (hp : p≠0) :
    Module.finrank k ((pointLine K r p).restrictScalars k)=Module.finrank k K := by
  change Module.finrank k (pointLine K r p)=Module.finrank k K
  rw [←Module.finrank_mul_finrank k K (pointLine K r p)]
  rw [pointLine,finrank_span_singleton hp,mul_one]

omit [Fintype K] [DecidableEq K] in
theorem hyperplane_zero : hyperplane K r 0=⊤ := by
  ext x
  simp [hyperplane,dotLinear,dot]

theorem maxrank_all_subspace_weights (U W : Submodule k (Fin r→K))
    (hU : Module.finrank k U+Module.finrank k K=Module.finrank k (Fin r→K))
    (hW : Module.finrank k W+Module.finrank k K=Module.finrank k (Fin r→K))
    (hpts : ∀ p : Fin r→K, p≠0 → (0<subWeight K k r U (pointLine K r p) ↔ 0<subWeight K k r W (pointLine K r p))) :
    ∀ S : Submodule K (Fin r→K), subWeight K k r U S=subWeight K k r W S := by
  have hA : Module.finrank k (traceOrth K k r U)=Module.finrank k K := by
    rw [traceOrth_finrank];omega
  have hB : Module.finrank k (traceOrth K k r W)=Module.finrank k K := by
    rw [traceOrth_finrank];omega
  have hinc (v : Fin r→K) : 0<subWeight K k r (traceOrth K k r U) (hyperplane K r v) ↔
      0<subWeight K k r (traceOrth K k r W) (hyperplane K r v) := by
    by_cases hv : v=0
    · subst v
      rw [hyperplane_zero]
      unfold subWeight
      rw [Submodule.restrictScalars_top,inf_top_eq,inf_top_eq,hA,hB]
    have hu := dimension_transfer K k r U (pointLine K r v)
    have hw := dimension_transfer K k r W (pointLine K r v)
    rw [pointLine_rank K k r v hv,dotOrth_line] at hu hw
    have hue : subWeight K k r U (pointLine K r v)=subWeight K k r (traceOrth K k r U) (hyperplane K r v) := by omega
    have hwe : subWeight K k r W (pointLine K r v)=subWeight K k r (traceOrth K k r W) (hyperplane K r v) := by omega
    rw [←hue,←hwe]
    exact hpts v hv
  have hd := all_subspace_weights_equal K k r _ _ hA hB hinc
  intro S
  have hu := dimension_transfer K k r U S
  have hw := dimension_transfer K k r W S
  have he := hd (dotOrth K r S)
  omega

omit [DecidableEq K] [Fintype k] in
theorem rank_formula (hr : 0<r) (U : Submodule k (Fin r→K)) :
    Module.finrank k U=(r-1)*Module.finrank k K ↔
      Module.finrank k U+Module.finrank k K=Module.finrank k (Fin r→K) := by
  rw [Module.finrank_pi_fintype]
  simp only [Finset.sum_const,Finset.card_univ,Fintype.card_fin,nsmul_eq_mul]
  change Module.finrank k U=(r-1)*Module.finrank k K ↔ Module.finrank k U+Module.finrank k K=r*Module.finrank k K
  have he : (r-1)*Module.finrank k K+Module.finrank k K=r*Module.finrank k K := by
    calc
      _ = ((r-1)+1)*Module.finrank k K := by rw [Nat.add_mul,one_mul]
      _ = _ := by rw [Nat.sub_add_cancel (show 1≤r by omega)]
  rw [←he]
  omega

theorem maxrank_point_set_iff (hr : 0<r) (U W : Submodule k (Fin r→K))
    (hU : Module.finrank k U=(r-1)*Module.finrank k K)
    (hW : Module.finrank k W=(r-1)*Module.finrank k K) :
    (∀ p : Fin r→K, p≠0 → (0<subWeight K k r U (pointLine K r p) ↔ 0<subWeight K k r W (pointLine K r p))) ↔
    (∀ S : Submodule K (Fin r→K), subWeight K k r U S=subWeight K k r W S) := by
  constructor
  · exact maxrank_all_subspace_weights K k r U W ((rank_formula K k r hr U).mp hU) ((rank_formula K k r hr W).mp hW)
  · intro h p _
    rw [h (pointLine K r p)]

end
end Weights

#print axioms Weights.traceB
#print axioms Weights.traceB_apply
#print axioms Weights.traceB_symm
#print axioms Weights.traceB_refl
#print axioms Weights.traceB_nondegenerate
#print axioms Weights.traceOrth
#print axioms Weights.dotOrth
#print axioms Weights.dotOrth_mem
#print axioms Weights.trace_dot_orth
#print axioms Weights.traceOrth_twice
#print axioms Weights.traceOrth_finrank
#print axioms Weights.traceOrth_sup
#print axioms Weights.dimension_transfer
#print axioms Weights.dotOrth_line
#print axioms Weights.pointLine_rank
#print axioms Weights.hyperplane_zero
#print axioms Weights.maxrank_all_subspace_weights
#print axioms Weights.rank_formula
#print axioms Weights.maxrank_point_set_iff
