import Pivot
namespace WalkFiber
open Finset
open scoped BigOperators
variable {V I J:Type*} [Fintype V] [Fintype I] [DecidableEq I]

def KernelSpans (Q:V→I→ℝ) (X:V→J→ℝ):Prop:=
  ∀ z:V→ℝ,(∀ j,∑ v,z v*X v j=0)→∃ c:I→ℝ,∀ v,z v=∑ i,Q v i*c i
def Orthogonal (Q:V→I→ℝ) (X:V→J→ℝ):Prop:=
  ∀ i j,∑ v,Q v i*X v j=0
def Annihilates (D:Mat V) (X:V→J→ℝ):Prop:=
  ∀ v j,∑ w,D v w*X w j=0

omit [DecidableEq I] in theorem perturb_annihilates (Q:V→I→ℝ) (X:V→J→ℝ) (h:Orthogonal Q X) (B:Mat I):
    Annihilates (perturb Q B) X:=by
  intro v j
  unfold perturb
  simp_rw [Finset.sum_mul]
  rw [Finset.sum_comm]
  apply Finset.sum_eq_zero
  intro i hi
  rw [Finset.sum_comm]
  apply Finset.sum_eq_zero
  intro k hk
  have he: (∑ w:V,Q v i*B i k*Q w k*X w j)=(Q v i*B i k)*(∑ w:V,Q w k*X w j):=by
    rw [Finset.mul_sum]
    apply sum_congr rfl
    intro w hw; ring
  rw [he,h k j,mul_zero]

omit [Fintype V] in theorem column_coeff_pivot (Q:V→I→ℝ) (p:I→V) (h:Pivot Q p)
    (z:V→ℝ) (c:I→ℝ) (hc:∀ v,z v=∑ i,Q v i*c i) (i:I):
    c i=z (p i):=by
  unfold Pivot at h
  rw [hc]
  simp [h]

theorem symmetric_kernel_factor (Q:V→I→ℝ) (p:I→V) (X:V→J→ℝ)
    (hp:Pivot Q p) (hspan:KernelSpans Q X) (D:Mat V)
    (hsym:∀ v w,D v w=D w v) (hann:Annihilates D X):
    ∀ v w,D v w=perturb Q (fun i j=>D (p i) (p j)) v w:=by
  classical
  have hcol (w:V):∃ c:I→ℝ,∀ v,D v w=∑ i,Q v i*c i:=by
    apply hspan (fun v=>D v w)
    intro j
    have hh:=hann w j
    convert hh using 1
    apply sum_congr rfl
    intro v hv
    rw [hsym v w]
  have hform (w v:V):D v w=∑ i,Q v i*D (p i) w:=by
    obtain ⟨c,hc⟩:=hcol w
    rw [hc]
    apply sum_congr rfl
    intro i hi
    rw [←column_coeff_pivot Q p hp (fun v=>D v w) c hc i]
  intro v w
  rw [hform w v]
  unfold perturb
  apply sum_congr rfl
  intro i hi
  rw [hsym (p i) w,hform (p i) w,Finset.mul_sum]
  apply sum_congr rfl
  intro j hj
  rw [hsym (p j) (p i)]
  ring

theorem difference_is_perturbation (Q:V→I→ℝ) (p:I→V) (X:V→J→ℝ)
    (hp:Pivot Q p) (hspan:KernelSpans Q X) (A A0:Mat V)
    (hA:∀ v w,A v w=A w v) (hA0:∀ v w,A0 v w=A0 w v)
    (hact:∀ v j,∑ w,A v w*X w j=∑ w,A0 v w*X w j):
    A=candidate Q p A0 (fun i j=>A (p i) (p j)):=by
  have hsym:∀ v w,A v w-A0 v w=A w v-A0 w v:=by intro v w; rw [hA v w,hA0 v w]
  have hann:Annihilates (fun v w=>A v w-A0 v w) X:=by
    intro v j
    simp only [sub_mul,Finset.sum_sub_distrib,hact,sub_self]
  have h:=symmetric_kernel_factor Q p X hp hspan (fun v w=>A v w-A0 v w) hsym hann
  funext v w
  unfold candidate
  linarith [h v w]

noncomputable def mulVec (A:Mat V) (x:V→ℝ) (v:V):ℝ:=∑ w,A v w*x w
noncomputable def walk (A:Mat V) (x:V→ℝ):ℕ→V→ℝ
  | 0=>x
  | n+1=>mulVec A (walk A x n)

theorem walk_step (A:Mat V) (x:V→ℝ) (n:ℕ):walk A x (n+1)=mulVec A (walk A x n):=rfl

def SameWalk (A B:Mat V) (x:V→ℝ) (n:ℕ):Prop:=∀ j<n,walk A x j=walk B x j

theorem sameWalk_action (A B:Mat V) (x:V→ℝ) (n r:ℕ) (hr:r<n) (h:SameWalk A B x n):
    ∀ v:V,∀ j:Fin r,∑ w,A v w*walk A x j.val w=∑ w,B v w*walk A x j.val w:=by
  intro v j
  have h0:=h j.val (j.isLt.trans hr)
  have h1:=h (j.val+1) (by omega)
  rw [walk_step,walk_step,←h0] at h1
  exact congrFun h1 v

theorem actual_walk_pivot_reconstruction (Q:V→I→ℝ) (p:I→V) (A A':Mat V) (x:V→ℝ)
    (n r:ℕ) (hr:r<n) (hp:Pivot Q p)
    (hspan:KernelSpans Q (fun v (j:Fin r)=>walk A x j.val v))
    (hA:Simple A) (hA':Simple A') (hW:SameWalk A A' x n):
    A'=candidate Q p A (fun i j=>A' (p i) (p j)):=by
  apply difference_is_perturbation Q p (fun v (j:Fin r)=>walk A x j.val v) hp hspan A' A hA'.2.1 hA.2.1
  intro v j
  exact (sameWalk_action A A' x n r hr hW v j).symm

end WalkFiber

#print axioms WalkFiber.perturb_annihilates
#print axioms WalkFiber.column_coeff_pivot
#print axioms WalkFiber.symmetric_kernel_factor
#print axioms WalkFiber.difference_is_perturbation
#print axioms WalkFiber.walk_step
#print axioms WalkFiber.sameWalk_action
#print axioms WalkFiber.actual_walk_pivot_reconstruction
