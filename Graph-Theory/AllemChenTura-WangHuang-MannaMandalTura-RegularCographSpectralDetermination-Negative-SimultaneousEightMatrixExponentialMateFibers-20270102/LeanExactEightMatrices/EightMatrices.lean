import Mathlib.Combinatorics.SimpleGraph.LapMatrix
import Mathlib.Combinatorics.SimpleGraph.Metric
import Mathlib.Data.Matrix.Block
import Mathlib.LinearAlgebra.Matrix.Charpoly.Basic
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Push
import Mathlib.Tactic.ByContra
open scoped Matrix
namespace JointEight
variable {V : Type*} [DecidableEq V]
def P4Free (G : SimpleGraph V) : Prop :=
  ∀ a b c d : V, a ≠ c → b ≠ d →
    G.Adj a b → G.Adj b c → G.Adj c d →
    ¬G.Adj a c → ¬G.Adj a d → ¬G.Adj b d → False
def Near (G : SimpleGraph V) (x y : V) : Prop :=
  x = y ∨ G.Adj x y ∨ ∃ z, G.Adj x z ∧ G.Adj z y
theorem near_step (G : SimpleGraph V) (hG : P4Free G) (x y w : V)
    (hn : Near G x y) (he : G.Adj y w) : Near G x w := by
  rcases hn with rfl | hxy | ⟨z,hxz,hzy⟩
  · exact Or.inr (Or.inl he)
  · exact Or.inr (Or.inr ⟨y,hxy,he⟩)
  · by_cases hxw : x = w
    · exact Or.inl hxw
    by_cases hxwa : G.Adj x w
    · exact Or.inr (Or.inl hxwa)
    by_cases hxy : x = y
    · subst y
      contradiction
    by_cases hxya : G.Adj x y
    · exact Or.inr (Or.inr ⟨y,hxya,he⟩)
    by_cases hzwa : G.Adj z w
    · exact Or.inr (Or.inr ⟨z,hxz,hzwa⟩)
    have hzw : z ≠ w := fun e => hxwa (e ▸ hxz)
    exact False.elim (hG x z y w hxy hzw hxz hzy he hxya hxwa hzwa)
theorem reachable_near (G : SimpleGraph V) (hG : P4Free G) (x y : V)
    (h : G.Reachable x y) : Near G x y := by
  rw [SimpleGraph.reachable_iff_reflTransGen] at h
  induction h with
  | refl => exact Or.inl rfl
  | tail _ he ih => exact near_step G hG _ _ _ ih he
theorem nonedge_common (G : SimpleGraph V) (hG : P4Free G) (hc : G.Connected)
    (x y : V) (hne : x ≠ y) (hn : ¬G.Adj x y) : (G.commonNeighbors x y).Nonempty := by
  rcases reachable_near G hG x y (hc.preconnected _ _) with rfl | ha | ⟨z,hxz,hzy⟩
  · contradiction
  · contradiction
  · exact ⟨z,hxz,hzy.symm⟩
theorem dist_nonedge (G : SimpleGraph V) (hG : P4Free G) (hc : G.Connected)
    (x y : V) (hne : x ≠ y) (hn : ¬G.Adj x y) : G.dist x y = 2 := by
  unfold SimpleGraph.dist
  rw [SimpleGraph.edist_eq_two_iff.mpr ⟨hne,hn,nonedge_common G hG hc x y hne hn⟩]
  decide
def J : Matrix V V ℚ := Matrix.vecMulVec (fun _ => 1) (fun _ => 1)
noncomputable def D (G : SimpleGraph V) : Matrix V V ℚ := fun i j => G.dist i j
theorem dist_affine (G : SimpleGraph V) [DecidableRel G.Adj]
    (hG : P4Free G) (hc : G.Connected) : D G = (2:ℚ) • (J - 1) - G.adjMatrix ℚ := by
  ext i j
  by_cases h : i = j
  · subst j
    simp [D,J,Matrix.vecMulVec_apply,SimpleGraph.adjMatrix_apply]
  · by_cases ha : G.Adj i j
    · norm_num [D,J,Matrix.vecMulVec_apply,SimpleGraph.adjMatrix_apply,h,ha,
        SimpleGraph.dist_eq_one_iff_adj.mpr ha]
    · simp [D,J,Matrix.vecMulVec_apply,SimpleGraph.adjMatrix_apply,h,ha,
        dist_nonedge G hG hc i j h ha]
variable [Fintype V]
theorem universal_iff (G : SimpleGraph V) [DecidableRel G.Adj] (v : V) :
    G.degree v = Fintype.card V - 1 ↔ ∀ w, w ≠ v → G.Adj v w := by
  have hh : Gᶜ.IsIsolated v ↔ ∀ w, w ≠ v → G.Adj v w := by
    simp only [SimpleGraph.IsIsolated,SimpleGraph.compl_adj]
    constructor
    · intro h w hw
      by_contra hn
      exact h w ⟨hw.symm,hn⟩
    · intro h w hw
      exact hw.2 (h w hw.1.symm)
  rw [←hh, ←SimpleGraph.degree_eq_zero,SimpleGraph.degree_compl]
  have hb := G.degree_lt_card_verts v
  omega
noncomputable def ecc (G : SimpleGraph V) (i : V) : Nat :=
  Finset.univ.sup (G.dist i)
omit [Fintype V] in
theorem dist_le_two (G : SimpleGraph V) (hG : P4Free G) (hc : G.Connected) (i j : V) :
    G.dist i j ≤ 2 := by
  by_cases he : i = j
  · subst j; simp
  · by_cases ha : G.Adj i j
    · rw [SimpleGraph.dist_eq_one_iff_adj.mpr ha]; decide
    · rw [dist_nonedge G hG hc i j he ha]
theorem ecc_eq (G : SimpleGraph V) [DecidableRel G.Adj] [Nontrivial V]
    (hG : P4Free G) (hc : G.Connected) (i : V) :
    ecc G i = if G.degree i = Fintype.card V - 1 then 1 else 2 := by
  unfold ecc
  by_cases h : G.degree i = Fintype.card V - 1
  · rw [if_pos h]
    have huv := (universal_iff G i).mp h
    apply le_antisymm
    · apply Finset.sup_le
      intro j hj
      by_cases he : j = i
      · subst j; simp
      · rw [SimpleGraph.dist_eq_one_iff_adj.mpr (huv j he)]
    · obtain ⟨j,hj⟩ := exists_ne i
      have hle : G.dist i j ≤ Finset.univ.sup (G.dist i) := Finset.le_sup (Finset.mem_univ j)
      simpa [SimpleGraph.dist_eq_one_iff_adj.mpr (huv j hj)] using hle
  · rw [if_neg h]
    apply le_antisymm
    · exact Finset.sup_le fun j _ => dist_le_two G hG hc i j
    · have hnu := mt (universal_iff G i).mpr h
      push Not at hnu
      obtain ⟨j,hj,hn⟩ := hnu
      have hle : G.dist i j ≤ Finset.univ.sup (G.dist i) := Finset.le_sup (Finset.mem_univ j)
      simpa [dist_nonedge G hG hc i j hj.symm hn] using hle
def P1 (G : SimpleGraph V) [DecidableRel G.Adj] : Matrix V V ℚ :=
  Matrix.diagonal (fun i => if G.degree i = Fintype.card V - 1 then 1 else 0)
def P2 (G : SimpleGraph V) [DecidableRel G.Adj] : Matrix V V ℚ := 1 - P1 G
theorem P2_diag (G : SimpleGraph V) [DecidableRel G.Adj] :
    P2 G = Matrix.diagonal (fun i => if G.degree i = Fintype.card V - 1 then 0 else 1) := by
  ext i j
  by_cases h : i = j
  · subst j
    by_cases hd : G.degree i = Fintype.card V - 1 <;> simp [P2,P1,hd]
  · simp [P2,P1,h]
noncomputable def E (G : SimpleGraph V) : Matrix V V ℚ := fun i j =>
  if G.dist i j = min (ecc G i) (ecc G j) then G.dist i j else 0
theorem ecc_affine (G : SimpleGraph V) [DecidableRel G.Adj] [Nontrivial V]
    (hG : P4Free G) (hc : G.Connected) :
    E G = P1 G*(J-1)*P1 G + P1 G*J*P2 G + P2 G*J*P1 G +
      (2:ℚ) • (P2 G*(J-1-G.adjMatrix ℚ)*P2 G) := by
  rw [P2_diag]
  ext i j
  by_cases he : i = j
  · subst j
    by_cases hi : G.degree i = Fintype.card V - 1 <;>
      simp [E,ecc_eq G hG hc,P1,J,Matrix.vecMulVec_apply,
        Matrix.diagonal_mul,Matrix.mul_diagonal,SimpleGraph.adjMatrix_apply,hi]
  · by_cases ha : G.Adj i j
    · by_cases hi : G.degree i = Fintype.card V - 1 <;>
        by_cases hj : G.degree j = Fintype.card V - 1 <;>
        norm_num [E,ecc_eq G hG hc,P1,J,Matrix.vecMulVec_apply,Matrix.diagonal_mul,
          Matrix.mul_diagonal,SimpleGraph.adjMatrix_apply,he,hi,hj,ha,
          SimpleGraph.dist_eq_one_iff_adj.mpr ha]
    · have hi : G.degree i ≠ Fintype.card V - 1 := fun h =>
        ha ((universal_iff G i).mp h j (Ne.symm he))
      have hj : G.degree j ≠ Fintype.card V - 1 := fun h =>
        ha (((universal_iff G j).mp h i he).symm)
      norm_num [E,ecc_eq G hG hc,P1,J,Matrix.vecMulVec_apply,Matrix.diagonal_mul,
          Matrix.mul_diagonal,SimpleGraph.adjMatrix_apply,he,hi,hj,ha,
          dist_nonedge G hG hc i j he ha]
def Conj (U A B : Matrix V V ℚ) : Prop := Uᵀ * A * U = B
theorem conj_I {U : Matrix V V ℚ} (h : Uᵀ*U=1) : Conj U 1 1 := by simpa [Conj]
omit [DecidableEq V] in
theorem conj_add {U A B C D' : Matrix V V ℚ} (h1 : Conj U A B) (h2 : Conj U C D') :
    Conj U (A+C) (B+D') := by
  unfold Conj at *
  simp [Matrix.mul_add,Matrix.add_mul,h1,h2]
omit [DecidableEq V] in
theorem conj_sub {U A B C D' : Matrix V V ℚ} (h1 : Conj U A B) (h2 : Conj U C D') :
    Conj U (A-C) (B-D') := by
  unfold Conj at *
  simp [Matrix.mul_sub,Matrix.sub_mul,h1,h2]
theorem conj_smul {U A B : Matrix V V ℚ} (c : ℚ) (h : Conj U A B) :
    Conj U (c • A) (c • B) := by simp [Conj] at h ⊢; rw [h]
theorem conj_mul {U A B C D' : Matrix V V ℚ} (ho : Uᵀ*U=1)
    (h1 : Conj U A B) (h2 : Conj U C D') : Conj U (A*C) (B*D') := by
  have hh : U*Uᵀ=1 := mul_eq_one_comm.mp ho
  unfold Conj at *
  rw [←h1,←h2]
  calc
    Uᵀ * (A*C) * U = Uᵀ * A * (U*Uᵀ) * C * U := by rw [hh]; simp [mul_assoc]
    _ = (Uᵀ*A*U)*(Uᵀ*C*U) := by simp [mul_assoc]
theorem conj_J {U : Matrix V V ℚ} (ho : Uᵀ*U=1)
    (hones : U *ᵥ (fun _ : V => 1) = (fun _ => 1)) : Conj U J J := by
  have ht : Uᵀ *ᵥ (fun _ : V => (1:ℚ)) = (fun _ => 1) := by
    conv_lhs => rw [←hones]
    rw [Matrix.mulVec_mulVec,ho,Matrix.one_mulVec]
  have hv : (fun _ : V => (1:ℚ)) ᵥ* U = (fun _ => 1) := by
    funext i
    simpa [Matrix.vecMul,Matrix.mulVec,dotProduct] using congrFun ht i
  unfold J Conj
  rw [Matrix.mul_vecMulVec,ht,Matrix.vecMulVec_mul,hv]
theorem conj_diag_function {U : Matrix V V ℚ} {d e : V → ℚ} (f : ℚ → ℚ)
    (ho : Uᵀ*U=1) (hd : Conj U (Matrix.diagonal d) (Matrix.diagonal e)) :
    Conj U (Matrix.diagonal (f ∘ d)) (Matrix.diagonal (f ∘ e)) := by
  have hh : U * Uᵀ = 1 := mul_eq_one_comm.mp ho
  unfold Conj at hd ⊢
  have hcom : Matrix.diagonal d * U = U * Matrix.diagonal e := by
    rw [←hd,←mul_assoc,←mul_assoc,hh,one_mul]
  have hcom' : Matrix.diagonal (f ∘ d) * U = U * Matrix.diagonal (f ∘ e) := by
    ext i j
    have he := congrArg (fun M : Matrix V V ℚ => M i j) hcom
    simp only [Matrix.diagonal_mul,Matrix.mul_diagonal] at he ⊢
    by_cases hz : U i j = 0
    · simp [hz]
    · have eqd : d i = e j := mul_right_cancel₀ hz (he.trans (mul_comm _ _))
      simp [eqd,mul_comm]
  rw [mul_assoc,hcom',←mul_assoc,ho,one_mul]
theorem conj_P1 {U : Matrix V V ℚ} {G H : SimpleGraph V} [DecidableRel G.Adj] [DecidableRel H.Adj]
    (ho : Uᵀ*U=1) (hd : Conj U (G.degMatrix ℚ) (H.degMatrix ℚ)) :
    Conj U (P1 G) (P1 H) := by
  let f : ℚ → ℚ := fun q => if q = ((Fintype.card V - 1 : Nat):ℚ) then 1 else 0
  have h := conj_diag_function f ho hd
  simpa [P1,f,Function.comp_def] using h
def Q (G : SimpleGraph V) [DecidableRel G.Adj] : Matrix V V ℚ := G.degMatrix ℚ + G.adjMatrix ℚ
def S (G : SimpleGraph V) [DecidableRel G.Adj] : Matrix V V ℚ := J - 1 - (2:ℚ) • G.adjMatrix ℚ
noncomputable def T (G : SimpleGraph V) : Matrix V V ℚ :=
  Matrix.diagonal (fun i => ∑ j, D G i j)
noncomputable def DL (G : SimpleGraph V) : Matrix V V ℚ := T G - D G
noncomputable def DQ (G : SimpleGraph V) : Matrix V V ℚ := T G + D G
theorem T_affine (G : SimpleGraph V) [DecidableRel G.Adj]
    (hG : P4Free G) (hc : G.Connected) :
    T G = (2*((Fintype.card V:ℚ)-1)) • (1 : Matrix V V ℚ) - G.degMatrix ℚ := by
  have hs (i : V) : (∑ j, D G i j) = 2*((Fintype.card V:ℚ)-1) - G.degree i := by
    rw [dist_affine G hG hc]
    simp [Matrix.sub_apply,Matrix.smul_apply,smul_eq_mul,Finset.sum_sub_distrib,←Finset.mul_sum,
      J,Matrix.vecMulVec_apply,Matrix.one_apply,SimpleGraph.adjMatrix_apply]
    rw [←G.card_neighborFinset_eq_degree, G.neighborFinset_eq_filter]
  ext i j
  by_cases he : i=j
  · subst j; simp [T,hs,SimpleGraph.degMatrix]
  · simp [T,SimpleGraph.degMatrix,he]
theorem simultaneous_eight {U : Matrix V V ℚ} {G H : SimpleGraph V}
    [DecidableRel G.Adj] [DecidableRel H.Adj] [Nontrivial V]
    (hG : P4Free G) (hH : P4Free H) (hcG : G.Connected) (hcH : H.Connected)
    (ho : Uᵀ*U=1) (hones : U *ᵥ (fun _ : V => 1) = (fun _ => 1))
    (ha : Conj U (G.adjMatrix ℚ) (H.adjMatrix ℚ)) (hb : Conj U (G.degMatrix ℚ) (H.degMatrix ℚ)) :
    Conj U (G.adjMatrix ℚ) (H.adjMatrix ℚ) ∧
    Conj U (G.lapMatrix ℚ) (H.lapMatrix ℚ) ∧
    Conj U (Q G) (Q H) ∧ Conj U (D G) (D H) ∧ Conj U (E G) (E H) ∧
    Conj U (S G) (S H) ∧ Conj U (DL G) (DL H) ∧ Conj U (DQ G) (DQ H) := by
  have hi := conj_I ho
  have hj := conj_J ho hones
  have hd : Conj U (D G) (D H) := by
    rw [dist_affine G hG hcG,dist_affine H hH hcH]
    exact conj_sub (conj_smul 2 (conj_sub hj hi)) ha
  have ht : Conj U (T G) (T H) := by
    rw [T_affine G hG hcG,T_affine H hH hcH]
    exact conj_sub (conj_smul _ hi) hb
  have hp := conj_P1 ho hb
  have hq : Conj U (P2 G) (P2 H) := conj_sub hi hp
  have he : Conj U (E G) (E H) := by
    rw [ecc_affine G hG hcG,ecc_affine H hH hcH]
    exact conj_add (conj_add (conj_add (conj_mul ho (conj_mul ho hp (conj_sub hj hi)) hp)
      (conj_mul ho (conj_mul ho hp hj) hq)) (conj_mul ho (conj_mul ho hq hj) hp))
        (conj_smul 2 (conj_mul ho (conj_mul ho hq (conj_sub (conj_sub hj hi) ha)) hq))
  exact ⟨ha,conj_sub hb ha,conj_add hb ha,hd,he,conj_sub (conj_sub hj hi) (conj_smul 2 ha),
    conj_sub ht hd,conj_add ht hd⟩
theorem conj_charpoly {U A B : Matrix V V ℚ} (ho : Uᵀ * U = 1) (h : Conj U A B) :
    A.charpoly = B.charpoly := by
  have hh : U * Uᵀ = 1 := mul_eq_one_comm.mp ho
  rw [←h, Matrix.charpoly_mul_comm, ←mul_assoc, hh,one_mul]
theorem spectral_eight {U : Matrix V V ℚ} {G H : SimpleGraph V}
    [DecidableRel G.Adj] [DecidableRel H.Adj] [Nontrivial V]
    (hG : P4Free G) (hH : P4Free H) (hcG : G.Connected) (hcH : H.Connected)
    (ho : Uᵀ*U=1) (hones : U *ᵥ (fun _ : V => 1) = (fun _ => 1))
    (ha : Conj U (G.adjMatrix ℚ) (H.adjMatrix ℚ)) (hb : Conj U (G.degMatrix ℚ) (H.degMatrix ℚ)) :
    (G.adjMatrix ℚ).charpoly = (H.adjMatrix ℚ).charpoly ∧
    (G.lapMatrix ℚ).charpoly = (H.lapMatrix ℚ).charpoly ∧
    (Q G).charpoly = (Q H).charpoly ∧ (D G).charpoly = (D H).charpoly ∧
    (E G).charpoly = (E H).charpoly ∧ (S G).charpoly = (S H).charpoly ∧
    (DL G).charpoly = (DL H).charpoly ∧ (DQ G).charpoly = (DQ H).charpoly := by
  obtain ⟨h1,h2,h3,h4,h5,h6,h7,h8⟩ := simultaneous_eight hG hH hcG hcH ho hones ha hb
  exact ⟨conj_charpoly ho h1,conj_charpoly ho h2,conj_charpoly ho h3,conj_charpoly ho h4,
    conj_charpoly ho h5,conj_charpoly ho h6,conj_charpoly ho h7,conj_charpoly ho h8⟩
end JointEight
#print axioms JointEight.near_step
#print axioms JointEight.reachable_near
#print axioms JointEight.nonedge_common
#print axioms JointEight.dist_nonedge
#print axioms JointEight.dist_affine
#print axioms JointEight.universal_iff
#print axioms JointEight.dist_le_two
#print axioms JointEight.ecc_eq
#print axioms JointEight.P2_diag
#print axioms JointEight.ecc_affine
#print axioms JointEight.conj_I
#print axioms JointEight.conj_add
#print axioms JointEight.conj_sub
#print axioms JointEight.conj_smul
#print axioms JointEight.conj_mul
#print axioms JointEight.conj_J
#print axioms JointEight.conj_diag_function
#print axioms JointEight.conj_P1
#print axioms JointEight.T_affine
#print axioms JointEight.simultaneous_eight
#print axioms JointEight.conj_charpoly
#print axioms JointEight.spectral_eight
