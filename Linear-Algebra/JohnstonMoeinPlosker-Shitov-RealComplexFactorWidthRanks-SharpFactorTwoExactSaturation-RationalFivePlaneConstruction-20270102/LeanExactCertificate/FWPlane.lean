import FWCertificate

noncomputable section

namespace FactorWidth
open Matrix
open scoped Matrix

def P (j : Fin 5) : Matrix (Fin 5) (Fin 2) ℤ := fun a k => ![X a j,Y a j] k
def qScale (j : Fin 5) : ℤ := ![37500,5400000,1435500,1440000,3240000] j

def dualZ (j : Fin 5) : Matrix (Fin 2) (Fin 5) ℤ :=
![!![3,0,0,0,0;0,0,0,0,4],
!![0,432,0,0,0;-2500,-405,0,0,0],
!![-135,0,180,0,0;400,0,-108,0,0],
!![-625,480,0,0,0;0,192,0,0,0],
!![1875,1060,0,0,0;0,-576,0,0,0]] j

def residualZ (j : Fin 5) : Matrix (Fin 5) (Fin 3) ℤ :=
![!![0,0,0;37500,0,0;0,37500,0;0,0,37500;0,0,0],
!![0,0,0;0,0,0;900,0,0;0,30000,0;0,0,540],
!![0,0,0;1435500,0,0;0,0,0;0,4500,0;0,0,900],
!![0,0,0;0,0,0;60,0,0;0,8000,0;0,0,768],
!![0,0,0;0,0,0;960,0,0;0,24000,0;0,0,16]] j

theorem projection_identity_Z (j : Fin 5) :
    P j * dualZ j + residualZ j * B j = qScale j • (1 : Matrix (Fin 5) (Fin 5) ℤ) := by
  ext a b
  revert j a b
  decide

theorem dual_identity_Z (j : Fin 5) :
    dualZ j * P j = qScale j • (1 : Matrix (Fin 2) (Fin 2) ℤ) := by
  ext a b
  revert j a b
  decide

abbrev Row := Fin 5 × Fin 11
def WZ : Matrix Row (Fin 5) ℤ := fun r a =>
  B r.1 0 a + (r.2.val:ℤ)*B r.1 1 a + (r.2.val:ℤ)^2*B r.1 2 a

def sel : Fin 5 → Row := ![(0,0),(0,1),(0,2),(1,0),(1,1)]

def invMinorZ : Matrix (Fin 5) (Fin 5) ℤ :=
!![165420,-240000,60000,20,0;
250000,0,0,0,0;
-375000,500000,-125000,0,0;
125000,-250000,125000,0,0;
-327546,316500,-80250,-51,25]

def LZ : Matrix (Fin 5) Row ℤ := fun a r =>
  ∑ i : Fin 5, if sel i=r then invMinorZ a i else 0

theorem left_inverse_Z : LZ * WZ = (250000:ℤ) • (1 : Matrix (Fin 5) (Fin 5) ℤ) := by
  ext a b
  revert a b
  decide

def WK (K : Type*) [Ring K] : Matrix Row (Fin 5) K := WZ.map (Int.castRingHom K)
def BK (K : Type*) [Ring K] (j : Fin 5) : Matrix (Fin 3) (Fin 5) K := (B j).map (Int.castRingHom K)
def PK (K : Type*) [Ring K] (j : Fin 5) : Matrix (Fin 5) (Fin 2) K := (P j).map (Int.castRingHom K)
def XK (K : Type*) [Ring K] : Matrix (Fin 5) (Fin 5) K := X.map (Int.castRingHom K)
def YK (K : Type*) [Ring K] : Matrix (Fin 5) (Fin 5) K := Y.map (Int.castRingHom K)

def dualK (K : Type*) [Field K] (j : Fin 5) : Matrix (Fin 2) (Fin 5) K :=
  (qScale j:K)⁻¹ • (dualZ j).map (Int.castRingHom K)
def residualK (K : Type*) [Field K] (j : Fin 5) : Matrix (Fin 5) (Fin 3) K :=
  (qScale j:K)⁻¹ • (residualZ j).map (Int.castRingHom K)
def LK (K : Type*) [Field K] : Matrix (Fin 5) Row K :=
  (250000:K)⁻¹ • LZ.map (Int.castRingHom K)

theorem qScale_nonzero (j : Fin 5) : qScale j≠0 := by revert j; decide

theorem projection_identity_K {K : Type*} [Field K] [CharZero K] (j : Fin 5) :
    PK K j * dualK K j + residualK K j * BK K j = 1 := by
  have h : PK K j * (dualZ j).map (Int.castRingHom K) + (residualZ j).map (Int.castRingHom K)*BK K j = (qScale j:K) • 1 := by
    ext a b
    have hh := congrFun (congrFun (projection_identity_Z j) a) b
    simp only [Matrix.add_apply,Matrix.mul_apply,Matrix.smul_apply,Matrix.one_apply] at hh ⊢
    simp only [PK,BK,Matrix.map_apply]
    change (∑ c : Fin 2,(P j a c:K)*(dualZ j c b:K))+(∑ c : Fin 3,(residualZ j a c:K)*(B j c b:K)) =
      (qScale j:K) * ite (a=b) 1 0
    by_cases hab:a=b
    · simp [hab] at hh ⊢
      exact_mod_cast hh
    · simp [hab] at hh ⊢
      exact_mod_cast hh
  unfold dualK residualK
  rw [Matrix.mul_smul,Matrix.smul_mul,← smul_add,h,smul_smul,inv_mul_cancel₀,one_smul]
  exact_mod_cast qScale_nonzero j

theorem left_inverse_K {K : Type*} [Field K] [CharZero K] :
    LK K * WK K = 1 := by
  have h : LZ.map (Int.castRingHom K)*WK K = (250000:K) • 1 := by
    ext a b
    have hh := congrFun (congrFun left_inverse_Z a) b
    simp only [Matrix.mul_apply,Matrix.smul_apply,Matrix.one_apply] at hh ⊢
    change (∑ c : Row,(LZ a c:K)*(WZ c b:K))=(250000:K)*ite (a=b) 1 0
    by_cases hab:a=b
    · simp [hab] at hh ⊢
      exact_mod_cast hh
    · simp [hab] at hh ⊢
      exact_mod_cast hh
  rw [LK,Matrix.smul_mul,h,smul_smul,inv_mul_cancel₀,one_smul]
  norm_num

theorem annihilators_K {K : Type*} [Field K] [CharZero K] (j : Fin 5) :
    BK K j * PK K j = 0 := by
  ext a b
  fin_cases b
  · change (∑ i : Fin 5,(B j a i:K)*(X i j:K))=0
    exact_mod_cast annihilateX j a
  · change (∑ i : Fin 5,(B j a i:K)*(Y i j:K))=0
    exact_mod_cast annihilateY j a

theorem plane_iff {K : Type*} [Field K] [CharZero K] (j : Fin 5) (z : Fin 5 → K) :
    BK K j *ᵥ z = 0 ↔ ∃ u : Fin 2 → K, PK K j *ᵥ u=z := by
  constructor
  · intro hz
    refine ⟨dualK K j *ᵥ z,?_⟩
    rw [Matrix.mulVec_mulVec]
    have hh := congrArg (fun N : Matrix (Fin 5) (Fin 5) K=>N*ᵥz) (projection_identity_K (K:=K) j)
    change (PK K j * dualK K j + residualK K j * BK K j) *ᵥ z = 1 *ᵥ z at hh
    rw [Matrix.add_mulVec,← Matrix.mulVec_mulVec (M:=residualK K j),hz,Matrix.mulVec_zero,add_zero,Matrix.one_mulVec] at hh
    exact hh
  · rintro ⟨u,rfl⟩
    rw [Matrix.mulVec_mulVec,annihilators_K,Matrix.zero_mulVec]

end FactorWidth

#print axioms FactorWidth.P
#print axioms FactorWidth.qScale
#print axioms FactorWidth.dualZ
#print axioms FactorWidth.residualZ
#print axioms FactorWidth.projection_identity_Z
#print axioms FactorWidth.dual_identity_Z
#print axioms FactorWidth.Row
#print axioms FactorWidth.WZ
#print axioms FactorWidth.sel
#print axioms FactorWidth.invMinorZ
#print axioms FactorWidth.LZ
#print axioms FactorWidth.left_inverse_Z
#print axioms FactorWidth.WK
#print axioms FactorWidth.BK
#print axioms FactorWidth.PK
#print axioms FactorWidth.XK
#print axioms FactorWidth.YK
#print axioms FactorWidth.dualK
#print axioms FactorWidth.residualK
#print axioms FactorWidth.LK
#print axioms FactorWidth.qScale_nonzero
#print axioms FactorWidth.projection_identity_K
#print axioms FactorWidth.left_inverse_K
#print axioms FactorWidth.annihilators_K
#print axioms FactorWidth.plane_iff
