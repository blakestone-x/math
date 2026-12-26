import Mathlib
open Matrix BigOperators
set_option linter.unusedVariables false
namespace LotkaVolterraCert
def u : Fin 3 → ℚ := ![8,1/4,16]
def v : Fin 3 → ℚ := ![8,1/128,4]
def l : Matrix (Fin 3) (Fin 3) ℚ :=
  !![-1/64,0,1/64; 1/64,-64,0; 0,64,-1/64]
def b : ℚ := 999/1000
def c : ℚ := 999/1000
def mu : ℚ := 5/2
def mv : ℚ := 20
def p : Fin 3 → ℚ := ![2041976/128000,20352999/128000,2244488/128000]
def q : Fin 3 → ℚ := ![2066976/128000,122912968/128000,2277952/128000]
def fieldU (x y : Fin 3 → ℚ) (i : Fin 3) : ℚ :=
  mu*(∑ j, l i j*x j)+x i*(p i-x i-c*y i)
def fieldV (x y : Fin 3 → ℚ) (i : Fin 3) : ℚ :=
  mv*(∑ j, l i j*y j)+y i*(q i-b*x i-y i)
theorem equilibrium : (∀ i, fieldU u v i=0) ∧ (∀ i, fieldV u v i=0) := by
  constructor <;> intro i <;> fin_cases i <;>
    norm_num [fieldU,fieldV,u,v,l,b,c,mu,mv,p,q,Fin.sum_univ_succ]
theorem admissible : 0 < b ∧ 0 < c ∧ b*c<1 ∧ 0 < mu ∧ 0 < mv ∧
    (∀ i, 0 < u i ∧ 0 < v i ∧ 0 < p i ∧ 0 < q i) ∧
    (∀ j, ∑ i, l i j=0) ∧
    (∀ i j, i≠j → 0 ≤ l i j) := by
  refine ⟨by norm_num [b],by norm_num [c],by norm_num [b,c],
    by norm_num [mu],by norm_num [mv],?_,?_,?_⟩
  · intro i
    fin_cases i <;> norm_num [u,v,p,q]
  · intro j
    fin_cases j <;> norm_num [l,Fin.sum_univ_succ]
  · intro i j h
    fin_cases i <;> fin_cases j <;> norm_num [l] at *
def A : Matrix (Fin 6) (Fin 6) ℚ :=
  !![1034000,0,-10000,-1022976,0,0;
    -160000,192000,0,0,-999,0;
    0,-320000,2368000,0,0,-511488;
    -1022976,0,0,1044000,0,-20000;
    0,-31968,0,-40960000,40961000,0;
    0,0,-2045952,0,-320000,832000]
def idx (i:Fin 6) : Fin 3 := ⟨i.val % 3,Nat.mod_lt _ (by decide)⟩
def dscale (i:Fin 6) : ℚ := if i.val<3 then u (idx i) else -v (idx i)
def jac (i j:Fin 6) : ℚ :=
  if i.val<3 then
    if j.val<3 then
      mu*l (idx i) (idx j) +
        if idx i=idx j then p (idx i)-2*u (idx i)-c*v (idx i) else 0
    else if idx i=idx j then -c*u (idx i) else 0
  else
    if j.val<3 then if idx i=idx j then -b*v (idx i) else 0
    else mv*l (idx i) (idx j)+
        if idx i=idx j then q (idx i)-b*u (idx i)-2*v (idx i) else 0
theorem scaled_ratio_matrix : A = fun i j => -128000 * jac i j * dscale j / dscale i := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    norm_num [A,jac,dscale,idx,u,v,l,p,q,b,c,mu,mv]
theorem irreducible_cycle : 0 < l 1 0 ∧ 0 < l 2 1 ∧ 0 < l 0 2 ∧
    l 0 1=0 ∧ l 1 2=0 ∧ l 2 0=0 := by
  change (0:ℚ)<1/64 ∧ (0:ℚ)<64 ∧ (0:ℚ)<1/64 ∧ (0:ℚ)=0 ∧ (0:ℚ)=0 ∧ (0:ℚ)=0
  norm_num
def detRec : (n:ℕ) → Matrix (Fin n) (Fin n) ℚ → ℚ
  | 0,_ => 1
  | n+1,M => ∑ j : Fin (n+1), if M 0 j=0 then 0 else (-1:ℚ)^(j:ℕ) * M 0 j * detRec n (M.submatrix Fin.succ j.succAbove)
theorem detRec_eq_det (n:ℕ) (M:Matrix (Fin n) (Fin n) ℚ) : detRec n M=M.det := by
  induction n with
  | zero => simp [detRec]
  | succ n ih =>
    rw [detRec,Matrix.det_succ_row_zero]
    simp_rw [ih]
    apply Finset.sum_congr rfl
    intro j _
    split <;> simp_all
def AA (i j : Fin 6) : ℚ :=
  ((#[#[1034000,0,-10000,-1022976,0,0],
    #[-160000,192000,0,0,-999,0],
    #[0,-320000,2368000,0,0,-511488],
    #[-1022976,0,0,1044000,0,-20000],
    #[0,-31968,0,-40960000,40961000,0],
    #[0,0,-2045952,0,-320000,832000]] : Array (Array ℚ))[i.val]!)[j.val]!
theorem A_eq_AA : A=AA := by
  ext i j
  fin_cases i <;> fin_cases j <;> rfl
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem det_A : A.det = -3186566092306798099584476703096832 := by
  rw [← detRec_eq_det,A_eq_AA]
  decide +kernel

def negJac : Matrix (Fin 6) (Fin 6) ℚ := fun i j => -jac i j
theorem det_A_relation : A.det = (128000:ℚ)^6 * negJac.det := by
  have hA : A = (128000:ℚ) • (Matrix.diagonal (fun i => (dscale i)⁻¹) * negJac * Matrix.diagonal dscale) := by
    rw [scaled_ratio_matrix]
    ext i j
    simp [Matrix.diagonal_mul, Matrix.mul_diagonal, negJac, div_eq_mul_inv]
    ring
  rw [hA,Matrix.det_smul,Matrix.det_mul,Matrix.det_mul,Matrix.det_diagonal,Matrix.det_diagonal]
  norm_num [Fintype.card_fin,Fin.prod_univ_succ,dscale,idx,u,v]
  <;> ring
theorem actual_det_negative : negJac.det < 0 := by
  have hh := det_A_relation
  rw [det_A] at hh
  nlinarith

end LotkaVolterraCert
#print axioms LotkaVolterraCert.equilibrium
#print axioms LotkaVolterraCert.admissible
#print axioms LotkaVolterraCert.det_A

#print axioms LotkaVolterraCert.scaled_ratio_matrix
#print axioms LotkaVolterraCert.irreducible_cycle

#print axioms LotkaVolterraCert.det_A_relation
#print axioms LotkaVolterraCert.actual_det_negative
