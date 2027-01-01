import PSDLower
noncomputable section
namespace MBGap
open Matrix BigOperators
def realify {ι κ:Type*} (A:Matrix ι κ ℚ):Matrix ι κ ℝ:=A.map (Rat.castHom ℝ)
theorem realify_mul {ι κ ν:Type*} [Fintype κ] (A:Matrix ι κ ℚ) (B:Matrix κ ν ℚ) :
    realify (A*B)=realify A*realify B := by unfold realify;exact Matrix.map_mul
theorem realify_transpose {ι κ:Type*} (A:Matrix ι κ ℚ) : realify Aᵀ=(realify A)ᵀ := rfl
theorem realify_entry {ι κ:Type*} (A:Matrix ι κ ℚ) (i:ι) (j:κ) : realify A i j=(A i j:ℝ) := rfl
theorem realify_support {ι:Type*} {G:ι→ι→Prop} {A:Matrix ι ι ℚ}
    (h:∀ u v,u≠v→(A u v≠0↔G u v)) : ExactSupport G (realify A) := by
  intro u v hne
  rw [realify_entry,Rat.cast_ne_zero]
  exact h u v hne
def qNum (u v:V):ℚ :=
  if u.1=v.1 then (!![-21,-72;-72,21] : Matrix (Fin 2) (Fin 2) ℚ) u.2 v.2
  else if v.1=u.1+2 then (!![48,36;-64,-48] : Matrix (Fin 2) (Fin 2) ℚ) u.2 v.2
  else if u.1=v.1+2 then (!![48,36;-64,-48] : Matrix (Fin 2) (Fin 2) ℚ) v.2 u.2
  else 0
def projectionRat : Matrix V V ℚ := fun u v=>(qNum u v+(if u=v then 125 else 0))/250
theorem projection_rat_symmetric : ∀ u v:V, projectionRat v u=projectionRat u v := by
  unfold projectionRat qNum
  decide +kernel
set_option maxRecDepth 12000 in
set_option maxHeartbeats 0 in
theorem projection_rat_idem : ∀ u v:V,(projectionRat*projectionRat) u v=projectionRat u v := by
  unfold projectionRat qNum
  simp only [Matrix.mul_apply]
  decide +kernel
theorem projection_rat_support : ∀ u v:V,u≠v→(projectionRat u v≠0↔GraphAdj u v) := by
  unfold projectionRat qNum GraphAdj Allowed Adj
  decide +kernel
def projectionFive : Matrix V V ℝ := realify projectionRat
theorem projection_five_isProj : Projection projectionFive := by
  constructor
  · have H:projectionRatᵀ=projectionRat := by ext u v;exact projection_rat_symmetric u v
    unfold projectionFive
    rw [← realify_transpose,H]
  · have H:projectionRat*projectionRat=projectionRat:=by ext u v;exact projection_rat_idem u v
    unfold projectionFive
    rw [← realify_mul,H]
theorem projection_five_support : ExactSupport GraphAdj projectionFive := realify_support projection_rat_support
theorem projection_five_rank : projectionFive.rank=5 := projection_rank_five projection_five_isProj projection_five_support
def zRow (i:Fin 5):Fin 3→ℚ:=
    (![![1,0,0],![0,1,0],![1,0,1],![-1,-1,1],![0,1,1]]:Fin 5→Fin 3→ℚ) i
def gramRows : Matrix V (Fin 3) ℚ:=fun i=>zRow i.1
def gramRat : Matrix V V ℚ:=gramRows*gramRowsᵀ
theorem gram_rat_support : ∀ u v:V,u≠v→(gramRat u v≠0↔GraphAdj u v) := by
  unfold gramRat gramRows zRow GraphAdj Allowed Adj
  simp only [Matrix.mul_apply,transpose_apply]
  decide +kernel
def gramThree: Matrix V V ℝ:=realify gramRat
theorem gram_three_psd : gramThree.PosSemidef := by
  have H:=Matrix.posSemidef_self_mul_conjTranspose (realify gramRows)
  rw [Matrix.conjTranspose_eq_transpose_of_trivial,← realify_transpose,← realify_mul] at H
  exact H
theorem gram_three_support : ExactSupport GraphAdj gramThree := realify_support gram_rat_support
theorem gram_three_rank : gramThree.rank=3 := by
  apply le_antisymm _ (psd_rank_three gram_three_psd gram_three_support)
  change (realify (gramRows*gramRowsᵀ)).rank≤3
  rw [realify_mul,realify_transpose]
  exact (Matrix.rank_mul_le_left _ _).trans (by simpa using Matrix.rank_le_card_width (realify gramRows))
end MBGap

#print axioms MBGap.realify
#print axioms MBGap.realify_mul
#print axioms MBGap.realify_transpose
#print axioms MBGap.realify_entry
#print axioms MBGap.realify_support
#print axioms MBGap.qNum
#print axioms MBGap.projectionRat
#print axioms MBGap.projection_rat_symmetric
#print axioms MBGap.projection_rat_idem
#print axioms MBGap.projection_rat_support
#print axioms MBGap.projectionFive
#print axioms MBGap.projection_five_isProj
#print axioms MBGap.projection_five_support
#print axioms MBGap.projection_five_rank
#print axioms MBGap.zRow
#print axioms MBGap.gramRows
#print axioms MBGap.gramRat
#print axioms MBGap.gram_rat_support
#print axioms MBGap.gramThree
#print axioms MBGap.gram_three_psd
#print axioms MBGap.gram_three_support
#print axioms MBGap.gram_three_rank
