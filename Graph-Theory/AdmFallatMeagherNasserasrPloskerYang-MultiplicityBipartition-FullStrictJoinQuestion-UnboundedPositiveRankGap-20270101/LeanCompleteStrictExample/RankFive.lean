import Base
noncomputable section
namespace MBGap
open Matrix BigOperators
abbrev M2:=Matrix (Fin 2) (Fin 2) ℝ
def det2 (X:M2):ℝ:=X 0 0*X 1 1-X 1 0*X 0 1
def eigLine (B X:M2):ℝ:=(B*X) 0 0/X 0 0
theorem mul2 (A B:M2) (i j:Fin 2) : (A*B) i j=A i 0*B 0 j+A i 1*B 1 j := by
  rw [Matrix.mul_apply,Fin.sum_univ_two]
theorem orth_det_zero {X Y:M2} (h:Xᵀ*Y=0) (hy:Y 0 0≠0) : det2 X=0 := by
  have h0:=congrFun (congrFun h 0) 0
  have h1:=congrFun (congrFun h 1) 0
  simp only [mul2,transpose_apply,zero_apply] at h0 h1
  have H:det2 X*Y 0 0=0 := by unfold det2;linear_combination X 1 1*h0-X 1 0*h1
  exact (mul_eq_zero.mp H).resolve_right hy
theorem block_det_zero {P:Matrix V V ℝ} (h:Projection P) (hs:ExactSupport GraphAdj P) {u v:Fin 5}
    (ha:Adj u v) : det2 (block P u v)=0 := by
  rcases ha with rfl|rfl
  · exact orth_det_zero (block_pair_zero h hs u) (block_entry_ne hs (right_adj u) 0 0)
  · have H:=congrArg Matrix.transpose (block_pair_zero h hs u)
    rw [transpose_mul,transpose_transpose,transpose_zero] at H
    exact orth_det_zero H (block_entry_ne hs (left_adj u) 0 0)
theorem eig_first_column {B X D:M2} (h:B*X+X*D=X) (hdet:det2 X=0) (hx:X 0 0≠0) :
    (B*X) 0 0=eigLine B X*X 0 0 ∧ (B*X) 1 0=eigLine B X*X 1 0 := by
  have h0 := congrFun (congrFun h 0) 0
  have h1 := congrFun (congrFun h 1) 0
  simp only [add_apply,mul2] at h0 h1
  have H : X 0 0*(B*X) 1 0-X 1 0*(B*X) 0 0=0 := by
    unfold det2 at hdet
    rw [mul2,mul2]
    linear_combination X 0 0*h1-X 1 0*h0-D 1 0*hdet
  unfold eigLine
  constructor
  · field_simp [hx]
  · field_simp [hx]
    linarith
theorem local_trace {B X Y D E:M2}
    (hx:X 0 0≠0) (hy:Y 0 0≠0) (hXX:det2 X=0) (hYY:det2 Y=0)
    (horth:Xᵀ*Y=0) (hX:B*X+X*D=X) (hY:B*Y+Y*E=Y) :
    B.trace=eigLine B X+eigLine B Y := by
  obtain ⟨ha0,ha1⟩:=eig_first_column hX hXX hx
  obtain ⟨hb0,hb1⟩:=eig_first_column hY hYY hy
  rw [mul2] at ha0 ha1 hb0 hb1
  have H:=congrFun (congrFun horth 0) 0
  simp only [mul2,transpose_apply,zero_apply] at H
  let d:=X 0 0*Y 1 0-X 1 0*Y 0 0
  have hd:d≠0:=by
    intro hd
    have H':((X 0 0)^2+(X 1 0)^2)*Y 0 0=0:=by
      dsimp [d] at hd
      linear_combination X 0 0*H-X 1 0*hd
    have hp:0<(X 0 0)^2+(X 1 0)^2:=by positivity
    exact hy ((mul_eq_zero.mp H').resolve_left hp.ne')
  have HH:(B 0 0+B 1 1-eigLine B X-eigLine B Y)*d=0:=by
    dsimp [d]
    linear_combination Y 1 0*ha0-Y 0 0*ha1-X 1 0*hb0+X 0 0*hb1
  have H':B 0 0+B 1 1-eigLine B X-eigLine B Y=0:=(mul_eq_zero.mp HH).resolve_right hd
  rw [Matrix.trace,Fin.sum_univ_two,Matrix.diag_apply,Matrix.diag_apply]
  linarith
def edgeEig (P:Matrix V V ℝ) (u v:Fin 5):ℝ:=eigLine (block P u u) (block P u v)
theorem local_trace_eq {P:Matrix V V ℝ} (h:Projection P) (hs:ExactSupport GraphAdj P) (u:Fin 5) :
    (block P u u).trace=edgeEig P u (u+2)+edgeEig P u (u+3) :=
  local_trace (block_entry_ne hs (left_adj u) 0 0) (block_entry_ne hs (right_adj u) 0 0)
    (block_det_zero h hs (left_adj u)) (block_det_zero h hs (right_adj u))
    (block_pair_zero h hs u) (block_edge_eq h hs (left_adj u)) (block_edge_eq h hs (right_adj u))
theorem edge_eig_sum {P:Matrix V V ℝ} (h:Projection P) (hs:ExactSupport GraphAdj P) {u v:Fin 5}
    (ha:Adj u v) : edgeEig P u v+edgeEig P v u=1 := by
  have H:=congrFun (congrFun (block_edge_eq h hs ha) 0) 0
  simp only [Matrix.add_apply] at H
  have H' : (block P v v*block P v u) 0 0=(block P u v*block P v v) 0 0 := by
    calc
      (block P v v*block P v u) 0 0=((block P u v*block P v v)ᵀ) 0 0 := by rw [transpose_mul,block_transpose h v v,block_transpose h u v]
      _=(block P u v*block P v v) 0 0 := rfl
  have H'' : block P v u 0 0=block P u v 0 0:=by rw [← block_transpose h u v];rfl
  unfold edgeEig eigLine
  rw [H',H'',← add_div,H,div_self (block_entry_ne hs ha 0 0)]
theorem projection_trace_five {P:Matrix V V ℝ} (h:Projection P) (hs:ExactSupport GraphAdj P) :
    P.trace=5 := by
  have H : P.trace=∑ u:Fin 5,(block P u u).trace := by
    simp [Matrix.trace,block,Fintype.sum_prod_type]
  rw [H]
  simp_rw [local_trace_eq h hs]
  rw [Fin.sum_univ_succ,Fin.sum_univ_succ,Fin.sum_univ_succ,Fin.sum_univ_succ,Fin.sum_univ_succ,Fin.sum_univ_zero]
  change (edgeEig P 0 2+edgeEig P 0 3)+((edgeEig P 1 3+edgeEig P 1 4)+
    ((edgeEig P 2 4+edgeEig P 2 0)+((edgeEig P 3 0+edgeEig P 3 1)+((edgeEig P 4 1+edgeEig P 4 2)+0))))=5
  have H0:=edge_eig_sum h hs (left_adj 0)
  have H1:=edge_eig_sum h hs (left_adj 1)
  have H2:=edge_eig_sum h hs (left_adj 2)
  have H3:=edge_eig_sum h hs (left_adj 3)
  have H4:=edge_eig_sum h hs (left_adj 4)
  change edgeEig P 0 2+edgeEig P 2 0=1 at H0
  change edgeEig P 1 3+edgeEig P 3 1=1 at H1
  change edgeEig P 2 4+edgeEig P 4 2=1 at H2
  change edgeEig P 3 0+edgeEig P 0 3=1 at H3
  change edgeEig P 4 1+edgeEig P 1 4=1 at H4
  linarith
theorem projection_rank_five {P:Matrix V V ℝ} (h:Projection P) (hs:ExactSupport GraphAdj P) :
    P.rank=5 := by
  exact_mod_cast ((matrix_rank_eq_trace h.idem).trans (projection_trace_five h hs))
end MBGap

#print axioms MBGap.M2
#print axioms MBGap.det2
#print axioms MBGap.eigLine
#print axioms MBGap.mul2
#print axioms MBGap.orth_det_zero
#print axioms MBGap.block_det_zero
#print axioms MBGap.eig_first_column
#print axioms MBGap.local_trace
#print axioms MBGap.edgeEig
#print axioms MBGap.local_trace_eq
#print axioms MBGap.edge_eig_sum
#print axioms MBGap.projection_trace_five
#print axioms MBGap.projection_rank_five
