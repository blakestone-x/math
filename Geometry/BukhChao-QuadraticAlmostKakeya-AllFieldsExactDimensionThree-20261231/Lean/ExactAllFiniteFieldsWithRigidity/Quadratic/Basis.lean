import Quadratic.Effective
open scoped BigOperators
namespace Quadratic
universe u
variable (F : Type u) [Field F]

def T (u v x : V F) : V F := x.1 • u+x.2 • v
def invT (u v x : V F) : V F := (det F x v/det F u v,det F u x/det F u v)

theorem T_invT (u v x : V F) (h : det F u v≠0) : T F u v (invT F u v x)=x := by
  apply Prod.ext <;> simp [T,invT,smul_eq_mul] <;> field_simp [h] <;> unfold det <;> ring

theorem invT_T (u v x : V F) (h : det F u v≠0) : invT F u v (T F u v x)=x := by
  apply Prod.ext <;> simp [T,invT] <;> field_simp [h] <;> unfold det <;> simp [smul_eq_mul] <;> ring

def basisEquiv (u v : V F) (h : det F u v≠0) : V F ≃ V F :=
  ⟨T F u v,invT F u v,fun x=>invT_T F u v x h,fun x=>T_invT F u v x h⟩

theorem T_add (u v x y : V F) : T F u v (x+y)=T F u v x+T F u v y := by
  apply Prod.ext <;> simp [T,smul_eq_mul] <;> ring

theorem T_smul (u v x : V F) (s : F) : T F u v (s•x)=s•T F u v x := by
  apply Prod.ext <;> simp [T,smul_eq_mul] <;> ring

theorem det_swap (u v : V F) : det F u v= -det F v u := by unfold det;ring

theorem det_both_zero (u v z : V F) (hab : det F u v≠0) (hu : det F u z=0) (hv : det F v z=0) : z=0 := by
  have h := T_invT F u v z hab
  have hv' : det F z v=0 := by rw [det_swap F z v,hv,neg_zero]
  simp [invT,hv',hu,T] at h
  exact h.symm

theorem det_zero_parallel (u z : V F) (hu : u≠0) (hd : det F u z=0) : ∃ a : F,z=a•u := by
  rcases coord_nonzero F hu with h1|h2
  · refine ⟨z.1/u.1,Prod.ext ?_ ?_⟩
    · simp [smul_eq_mul,h1]
    · change z.2=(z.1/u.1)*u.2
      field_simp [h1]
      unfold det at hd
      linear_combination hd
  · refine ⟨z.2/u.2,Prod.ext ?_ ?_⟩
    · change z.1=(z.2/u.2)*u.1
      field_simp [h2]
      unfold det at hd
      linear_combination -hd
    · simp [smul_eq_mul,h2]

theorem homogeneous_basis (Q : Quad F) (u v x : V F) :
    homogeneous F Q (T F u v x)=x.1^2•homogeneous F Q u+x.2^2•homogeneous F Q v+
      (x.1*x.2)•Bform F Q u v := by
  apply Prod.ext <;> simp [homogeneous,T,Bform,smul_eq_mul] <;> ring

theorem linear_basis (Q : Quad F) (u v x : V F) :
    linear F Q (T F u v x)=x.1•linear F Q u+x.2•linear F Q v := by
  apply Prod.ext <;> simp [linear,T,smul_eq_mul] <;> ring

theorem B_symm (Q : Quad F) (u v : V F) : Bform F Q u v=Bform F Q v u := by
  apply Prod.ext <;> simp [Bform,smul_eq_mul] <;> ring

theorem B_diag (Q : Quad F) (u : V F) : Bform F Q u u=(2:F)•homogeneous F Q u := by
  apply Prod.ext <;> simp [Bform,homogeneous,smul_eq_mul] <;> ring

theorem exceptional_det (Q : Quad F) (h w : V F) (hU : U F Q h=0) (hW : W F Q h=0) :
    det F h (Bform F Q w h)=0 := by
  unfold U W det at *
  simp [Bform,smul_eq_mul] at *
  linear_combination w.1*hU+w.2*hW

theorem effective_odd (Q : Quad F) (h : V F) (h2 : (2:F)≠0) (he : effective F Q h) :
    det F h (homogeneous F Q h)=0 ∧ det F h (linear F Q h)=0 := by
  have hB := exceptional_det F Q h h he.1 he.2.1
  rw [B_diag] at hB
  have hH : det F h (homogeneous F Q h)=0 := by
    have hmul : det F h ((2:F)•homogeneous F Q h)=(2:F)*det F h (homogeneous F Q h) := by unfold det; simp [smul_eq_mul]; ring
    rw [hmul] at hB
    exact (mul_eq_zero.mp hB).resolve_left h2
  refine ⟨hH,?_⟩
  have hC := he.2.2
  unfold C det at hC
  unfold det at hH ⊢
  simp at hC
  linear_combination hC-hH

theorem effective_mixed_zero (Q : Quad F) (u v : V F) (h : det F u v≠0)
    (hu : effective F Q u) (hv : effective F Q v) : Bform F Q u v=0 := by
  apply det_both_zero F u v _ h
  · rw [B_symm F Q u v]
    exact exceptional_det F Q u v hu.1 hu.2.1
  · exact exceptional_det F Q v u hv.1 hv.2.1

def diagonal (alpha beta a c : F) (x : V F) : V F :=
  (alpha*x.1^2+a*x.1,beta*x.2^2+c*x.2)

theorem eval_diag (Q : Quad F) (u v : V F) (h : det F u v≠0)
    (hB : Bform F Q u v=0)
    (huH : det F u (homogeneous F Q u)=0) (hvH : det F v (homogeneous F Q v)=0)
    (huL : det F u (linear F Q u)=0) (hvL : det F v (linear F Q v)=0) :
    ∃ alpha beta a c : F,∀ x : V F, eval F Q (T F u v x)=T F u v (diagonal F alpha beta a c x)+Q.k := by
  have hu : u≠0 := by intro he;apply h;simp [he,det]
  have hv : v≠0 := by intro he;apply h;simp [he,det]
  obtain ⟨alpha,ha⟩ := det_zero_parallel F u _ hu huH
  obtain ⟨beta,hb⟩ := det_zero_parallel F v _ hv hvH
  obtain ⟨a,haa⟩ := det_zero_parallel F u _ hu huL
  obtain ⟨c,hcc⟩ := det_zero_parallel F v _ hv hvL
  refine ⟨alpha,beta,a,c,fun x=>?_⟩
  have he : eval F Q (T F u v x)=homogeneous F Q (T F u v x)+linear F Q (T F u v x)+Q.k := by
    unfold eval homogeneous linear; abel
  rw [he,homogeneous_basis,linear_basis,hB,ha,hb,haa,hcc]
  apply Prod.ext <;> simp [T,diagonal,smul_eq_mul] <;> ring

theorem odd_effective_diagonal (Q : Quad F) (u v : V F) (h : det F u v≠0)
    (hu : effective F Q u) (hv : effective F Q v) (h2 : (2:F)≠0) :
    ∃ alpha beta a c : F,∀ x : V F, eval F Q (T F u v x)=T F u v (diagonal F alpha beta a c x)+Q.k := by
  exact eval_diag F Q u v h (effective_mixed_zero F Q u v h hu hv) (effective_odd F Q u h2 hu).1
    (effective_odd F Q v h2 hv).1 (effective_odd F Q u h2 hu).2 (effective_odd F Q v h2 hv).2

end Quadratic

#print axioms Quadratic.T
#print axioms Quadratic.invT
#print axioms Quadratic.T_invT
#print axioms Quadratic.invT_T
#print axioms Quadratic.basisEquiv
#print axioms Quadratic.T_add
#print axioms Quadratic.T_smul
#print axioms Quadratic.det_swap
#print axioms Quadratic.det_both_zero
#print axioms Quadratic.det_zero_parallel
#print axioms Quadratic.homogeneous_basis
#print axioms Quadratic.linear_basis
#print axioms Quadratic.B_symm
#print axioms Quadratic.B_diag
#print axioms Quadratic.exceptional_det
#print axioms Quadratic.effective_odd
#print axioms Quadratic.effective_mixed_zero
#print axioms Quadratic.diagonal
#print axioms Quadratic.eval_diag
#print axioms Quadratic.odd_effective_diagonal
