import CHMQuadraticZeroSumAPFormal
/-! Exact divisibility and quantitative lower witness for the alternative
period-(k+1) interval/gcd construction. The quadratic-order result was
already published by He Zixuan, WRS-P008712-v1 (2026-12-13),
https://worldresearchstate.com/research/papers/WRS-P008712/v/1/
(DOI 10.5281/zenodo.25145335), with a different construction. -/
open Finset
open scoped BigOperators
namespace CHMQuadratic
set_option maxHeartbeats 1000000
/-- Original divisibility formulation and exact published witness length. -/
theorem divisible_balanced_zero_sum_ap_avoiding
    (r s k:Nat) (hr:0<r) (hs:0<s) (hk:0<k)
    (hd:r+s∣k)
    (hA:s+(r+s)*max r s≤s*k/(r+s)-max r s):
    let l:=s*k/(r+s)
    let A:=l-max r s
    let S:=s+(r+s)*max r s
    let n:=(r*(k+1)+S)*(A/S)
    0<n ∧ ∃ f:Nat→Int, (∀ j<n,f j=-(r:Int)∨f j=(s:Int)) ∧
      (∑ j∈range n,f j)=0 ∧
      ∀ u d:Nat,0<d→u+(k-1)*d<n→
        (∑ i∈range k,f (u+i*d))≠0 := by
  have H:r+s∣s*k:=Nat.dvd_mul_left_of_dvd hd s
  exact balanced_zero_sum_ap_avoiding r s k (s*k/(r+s)) hr hs hk (Nat.mul_div_cancel' H) hA

/-- A fully quantitative polynomial lower witness. The explicit constant is
    half the manuscript's asymptotic leading coefficient, sufficient to
    certify a uniform positive quadratic lower order for fixed r,s. -/
theorem divisible_quadratic_lower_witness
    (r s k:Nat) (hr:0<r) (hs:0<s) (hk:0<k) (hd:r+s∣k)
    (hlarge:2*(r+s)*(max r s+(s+(r+s)*max r s))≤k):
    let l:=s*k/(r+s)
    let A:=l-max r s
    let S:=s+(r+s)*max r s
    let n:=(r*(k+1)+S)*(A/S)
    r*s*k*k≤2*(r+s)*S*n ∧ 0<n ∧
    ∃ f:Nat→Int, (∀ j<n,f j=-(r:Int)∨f j=(s:Int)) ∧
      (∑ j∈range n,f j)=0 ∧
      ∀ u d:Nat,0<d→u+(k-1)*d<n→
        (∑ i∈range k,f (u+i*d))≠0 := by
  let l:=s*k/(r+s)
  let t:=max r s
  let A:=l-t
  let S:=s+(r+s)*t
  let H:=A/S
  let n:=(r*(k+1)+S)*H
  change r*s*k*k≤2*(r+s)*S*n ∧ 0<n ∧
    ∃ f:Nat→Int, (∀ j<n,f j=-(r:Int)∨f j=(s:Int)) ∧
      (∑ j∈range n,f j)=0 ∧
      ∀ u d:Nat,0<d→u+(k-1)*d<n→
        (∑ i∈range k,f (u+i*d))≠0
  have hS:0<S:=by dsimp [S];omega
  have hl:(r+s)*l=s*k:=Nat.mul_div_cancel' (Nat.dvd_mul_left_of_dvd hd s)
  have Hsk:k≤s*k:=by
    have E:=Nat.mul_le_mul_right k (show 1≤s by omega)
    simpa using E
  have E:(r+s)*(2*(t+S))≤(r+s)*l:=by
    rw [hl,show (r+s)*(2*(t+S))=2*(r+s)*(t+S) by ring]
    exact (show 2*(r+s)*(t+S)≤k from hlarge).trans Hsk
  have L:2*(t+S)≤l:=Nat.le_of_mul_le_mul_left E (by omega)
  have hA:S≤A:=by dsimp [A];omega
  have Hdiv:S*H+A%S=A:=Nat.div_add_mod A S
  have Hrem:A%S<S:=Nat.mod_lt _ hS
  have Hlb:l≤2*(S*H):=by
    change S*H+(l-t)%S=l-t at Hdiv
    change (l-t)%S<S at Hrem
    omega
  have Hn:r*k*H≤n:=by
    dsimp [n]
    apply Nat.mul_le_mul_right
    rw [Nat.mul_succ]
    omega
  have P:=Nat.mul_le_mul_left (r*k) Hlb
  have Q:=Nat.mul_le_mul_left (r+s) P
  have R:=Nat.mul_le_mul_left (2*(r+s)*S) Hn
  refine ⟨?_,balanced_zero_sum_ap_avoiding r s k l hr hs hk hl hA⟩
  calc
    r*s*k*k=(r+s)*(r*k*l):=by
      rw [show (r+s)*(r*k*l)=r*k*((r+s)*l) by ring,hl]
      ring
    _≤(r+s)*(r*k*(2*(S*H))):=Q
    _=2*(r+s)*S*(r*k*H):=by ring
    _≤2*(r+s)*S*n:=R
end CHMQuadratic
#print axioms CHMQuadratic.divisible_balanced_zero_sum_ap_avoiding
#print axioms CHMQuadratic.divisible_quadratic_lower_witness
