import Nilpotent



namespace SP71
open Matrix Finset
variable {I R : Type*} [Fintype I] [DecidableEq I] [CommRing R]
def reversal (r:I→I) : Matrix I I R := fun i j=>if r i=j then 1 else 0
theorem reversal_mul (r:I→I) (M:Matrix I I R) (i j:I) :
    ((reversal r:Matrix I I R)*M) i j=M (r i) j := by
  simp [Matrix.mul_apply,reversal]
theorem mul_reversal (r:I→I) (hr:Function.Involutive r) (M:Matrix I I R) (i j:I) :
    (M*(reversal r:Matrix I I R)) i j=M i (r j) := by
  have h : ∀ k, r k=j ↔ k=r j := fun k=>⟨fun e=>by rw [←e,hr],fun e=>by rw [e,hr]⟩
  simp [Matrix.mul_apply,reversal,h]
theorem reversal_square (r:I→I) (hr:Function.Involutive r) :
    (reversal r:Matrix I I R)*reversal r=1 := by
  ext i j
  rw [reversal_mul]
  simp [reversal,hr i,Matrix.one_apply]
theorem reversal_persymmetric (r:I→I) (hr:Function.Involutive r) (J:Matrix I I R)
    (h:∀ i j, J i j=J (r j) (r i)) : J*reversal r=reversal r*J.transpose := by
  ext i j
  rw [mul_reversal r hr, reversal_mul,Matrix.transpose_apply]
  simpa [hr j] using h i (r j)
def paired (r:I→I) (U V:Matrix I I R) : Matrix I I R := U*reversal r*V.transpose
theorem paired_entry (r:I→I) (hr:Function.Involutive r) (U V:Matrix I I R) (i j:I) :
    paired r U V i j=∑ k,U i (r k)*V j k := by
  rw [paired,Matrix.mul_apply]
  apply Finset.sum_congr rfl
  intro k _
  rw [mul_reversal r hr,Matrix.transpose_apply]
theorem paired_intertwines (r:I→I) (hr:Function.Involutive r) (A B U V J:Matrix I I R)
    (hA:A*U=U*J) (hB:B.transpose*V=V*J)
    (hJ:∀ i j,J i j=J (r j) (r i)) :
    A*paired r U V=paired r U V*B := by
  have hb : V.transpose*B=J.transpose*V.transpose := by
    have h:=congrArg Matrix.transpose hB
    simpa [Matrix.transpose_mul] using h
  simp only [paired]
  calc
    A*(U*reversal r*V.transpose)=(A*U)*reversal r*V.transpose := by noncomm_ring
    _=U*(J*reversal r)*V.transpose := by rw [hA]; noncomm_ring
    _=U*(reversal r*J.transpose)*V.transpose := by rw [reversal_persymmetric r hr J hJ]
    _=U*reversal r*(J.transpose*V.transpose) := by noncomm_ring
    _=U*reversal r*(V.transpose*B) := by rw [hb]
    _=U*reversal r*V.transpose*B := by noncomm_ring
theorem paired_det_nonzero [IsDomain R] (r:I→I) (hr:Function.Involutive r)
    (U V:Matrix I I R) (hU:U.det≠0) (hV:V.det≠0) :
    (paired r U V).det≠0 := by
  have hP : (reversal r:Matrix I I R).det≠0 := by
    intro h
    have hh:=congrArg Matrix.det (reversal_square (R:=R) r hr)
    simp [Matrix.det_mul,h] at hh
  simp [paired,Matrix.det_mul,Matrix.det_transpose,hU,hV,hP]
end SP71

#print axioms SP71.reversal
#print axioms SP71.reversal_mul
#print axioms SP71.mul_reversal
#print axioms SP71.reversal_square
#print axioms SP71.reversal_persymmetric
#print axioms SP71.paired
#print axioms SP71.paired_entry
#print axioms SP71.paired_intertwines
#print axioms SP71.paired_det_nonzero
