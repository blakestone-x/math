import Std
namespace RiisDirectCFFilter
set_option maxHeartbeats 1000000

/-- Integer form of the CF filter. The error `m*(Q*AF-P*D)`
    is bounded by `M*natAbs(Q*AF-P*D)`, and the original forbidden gap
    forces the transformed difference into the narrow strip. -/
theorem near_filter (D Q P AF M g a b m k : Int)
    (hQ:0<Q) (hM:0≤M) (hm:-M≤m ∧ m≤M)
    (H:-g<m*AF+a-b-k*D ∧ m*AF+a-b-k*D<g) :
    let h:=k*Q-m*P
    let e:=Q*AF-P*D
    let B:=Q*g+M*(e.natAbs:Int)
    (-B < Q*(a-b)-h*D ∧ Q*(a-b)-h*D < B) := by
  dsimp
  let e:=Q*AF-P*D
  have he:-(e.natAbs:Int)≤e ∧ e≤(e.natAbs:Int):=by omega
  have hem:-(M*(e.natAbs:Int))≤m*e ∧ m*e≤M*(e.natAbs:Int):=by
    by_cases Em:0≤m
    · have h1:=Int.mul_le_mul_of_nonneg_left he.1 Em
      have h2:=Int.mul_le_mul_of_nonneg_left he.2 Em
      have h3:=Int.mul_le_mul_of_nonneg_right hm.2 (show 0≤(e.natAbs:Int) by omega)
      rw [Int.mul_neg] at h1
      omega
    · have hn:0≤-m:=by omega
      have h1:=Int.mul_le_mul_of_nonneg_left he.1 hn
      have h2:=Int.mul_le_mul_of_nonneg_left he.2 hn
      have h3:=Int.mul_le_mul_of_nonneg_right (show -m≤M by omega) (show 0≤(e.natAbs:Int) by omega)
      simp only [Int.mul_neg,Int.neg_mul,Int.neg_neg] at h1 h2 h3
      omega
  have L:=Int.mul_lt_mul_of_pos_left H.1 hQ
  have U:=Int.mul_lt_mul_of_pos_left H.2 hQ
  rw [Int.mul_neg] at L
  have Eq:Q*(m*AF+a-b-k*D)=Q*(a-b)-(k*Q-m*P)*D+m*e:=by
    unfold e
    simp only [Int.mul_sub,Int.mul_add,Int.sub_mul,Int.mul_assoc]
    rw [Int.mul_left_comm Q m AF,Int.mul_left_comm Q k D]
    omega
  rw [Eq] at L U
  unfold e at hem L U
  omega

/-- Any signed m in [-M,M], with Q>2M, is either its usual nonnegative
    residue or that residue minus Q. -/
theorem signed_representative (Q M m:Int) (hQ:2*M<Q) (hM:0≤M)
    (hm:-M≤m ∧ m≤M):m=m%Q ∨ m=m%Q-Q:=by
  have hqp:0<Q:=by omega
  by_cases E:0≤m
  · left
    exact (Int.emod_eq_of_lt E (by omega)).symm
  · right
    have T:0≤m+Q ∧ m+Q<Q:=by omega
    have F:(m+Q)%Q=m+Q:=Int.emod_eq_of_lt T.1 T.2
    rw [Int.add_emod_self] at F
    omega

/-- Exact modular inverse, expressed by a witnessed integer identity instead
    of trusting a computed inverse or a gcd algorithm. -/
theorem inverse_residue (Q P U T k m h:Int) (hQ:1<Q)
    (HI:P*U=1+T*Q) (HH:h=k*Q-m*P) : m%Q=(-h*U)%Q:=by
  have Eq:-h*U=m+(m*T-k*U)*Q:=by
    rw [HH,Int.neg_sub,Int.sub_mul,Int.mul_assoc,HI,Int.mul_add,Int.mul_one,Int.sub_mul]
    rw [Int.mul_assoc,Int.mul_assoc,Int.mul_comm Q U]
    rw [←Int.mul_assoc k U Q,←Int.mul_assoc m T Q]
    omega
  rw [Eq,Int.add_mul_emod_self]

#print axioms near_filter
#print axioms signed_representative
#print axioms inverse_residue
/-- If a multiple of D comes within B<D, it is the floor or successor
    quotient. No integer multiple has been omitted. -/
theorem near_quotient (D B x h:Int) (hD:0<D) (hB:B<D)
    (H:-B<x-h*D ∧ x-h*D<B):h=x/D ∨ h=x/D+1:=by
  let q:=x/D
  have e:=Int.emod_add_ediv x D
  have r0:=Int.emod_nonneg x (b:=D) (by omega)
  have rD:=Int.emod_lt_of_pos x hD
  rw [Int.mul_comm D] at e
  change x%D+q*D=x at e
  change h=q ∨ h=q+1
  by_cases K:h=q ∨ h=q+1
  · exact K
  have Hq : h≤q-1 ∨ q+2≤h:=by omega
  rcases Hq with E|E
  · have F:=Int.mul_le_mul_of_nonneg_right E (show 0≤D by omega)
    rw [Int.sub_mul,Int.one_mul] at F
    omega
  · have F:=Int.mul_le_mul_of_nonneg_right E (show 0≤D by omega)
    rw [Int.add_mul] at F
    omega

def bound (D Q P AF M g:Int):Int:=Q*g+M*((Q*AF-P*D).natAbs:Int)
def checkedM (D AF M g a b m:Int):Bool:=
  if decide (m< -M ∨ M<m ∨ m=0 ∧ a=b) then true
  else decide (g≤min ((m*AF+a-b)%D) (D-(m*AF+a-b)%D))
def checkedH (D Q U AF M g a b h:Int):Bool:=
  let m:=(-h*U)%Q
  checkedM D AF M g a b m && checkedM D AF M g a b (m-Q)
def checkedPair (D Q P U AF M g a b:Int):Bool:=
  let x:=Q*(a-b)
  let q:=x/D
  checkedH D Q U AF M g a b q && checkedH D Q U AF M g a b (q+1)

theorem checkedM_sound (D AF M g a b m:Int) (hm:-M≤m ∧ m≤M)
    (hne:m≠0 ∨ a≠b) (H:checkedM D AF M g a b m=true):
    g≤min ((m*AF+a-b)%D) (D-(m*AF+a-b)%D):=by
  unfold checkedM at H
  split at H
  · rename_i E
    have F:=of_decide_eq_true E
    rcases hne with E|E <;> omega
  · exact of_decide_eq_true H

/-- If a forbidden circular gap exists for this pair, its exact quotient
    and inverse select one of just four checked signed shifts. -/
theorem checkedPair_sound (D Q P U T AF M g a b m:Int)
    (hD:0<D) (hM:0≤M) (hQ:2*M<Q) (hQ1:1<Q)
    (hB:bound D Q P AF M g<D) (HI:P*U=1+T*Q)
    (hm:-M≤m ∧ m≤M) (hne:m≠0 ∨ a≠b)
    (C:checkedPair D Q P U AF M g a b=true):
    g≤min ((m*AF+a-b)%D) (D-(m*AF+a-b)%D):=by
  by_cases K:g≤min ((m*AF+a-b)%D) (D-(m*AF+a-b)%D)
  · exact K
  exfalso
  let x:=m*AF+a-b
  let r:=x%D
  let k:=x/D
  have hr:0≤r ∧ r<D:=⟨Int.emod_nonneg _ (b:=D) (by omega),Int.emod_lt_of_pos _ hD⟩
  have E:=Int.emod_add_ediv x D
  rw [Int.mul_comm D] at E
  change r+k*D=x at E
  have K':r<g ∨ D-r<g:=by change ¬g≤min r (D-r) at K;omega
  have Hk:∃ j:Int,-g<x-j*D ∧ x-j*D<g:=by
    rcases K' with K'|K'
    · exact ⟨k,by omega,by omega⟩
    · refine ⟨k+1,?_,?_⟩ <;> rw [Int.add_mul,Int.one_mul] <;> omega
  obtain ⟨j,Hj⟩:=Hk
  have F:=near_filter D Q P AF M g a b m j (by omega) hM hm Hj
  let h:=j*Q-m*P
  have Hnear:-bound D Q P AF M g<Q*(a-b)-h*D ∧ Q*(a-b)-h*D<bound D Q P AF M g:=F
  have Hh:=near_quotient D (bound D Q P AF M g) (Q*(a-b)) h hD hB Hnear
  have Hres:=inverse_residue Q P U T j m h hQ1 HI rfl
  have Hrep:=signed_representative Q M m hQ hM hm
  have CH:checkedH D Q U AF M g a b h=true:=by
    unfold checkedPair at C
    simp only [Bool.and_eq_true] at C
    rcases Hh with E|E
    · rw [E];exact C.1
    · rw [E];exact C.2
  unfold checkedH at CH
  simp only [Bool.and_eq_true] at CH
  have HC:checkedM D AF M g a b m=true:=by
    rcases Hrep with E|E
    · rw [E,Hres];exact CH.1
    · rw [E,Hres];exact CH.2
  exact K (checkedM_sound D AF M g a b m hm hne HC)

#print axioms near_quotient
#print axioms checkedPair_sound
end RiisDirectCFFilter
