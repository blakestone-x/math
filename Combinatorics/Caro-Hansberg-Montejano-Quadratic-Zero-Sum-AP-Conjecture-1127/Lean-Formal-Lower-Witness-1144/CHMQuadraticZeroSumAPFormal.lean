import Mathlib
/-! Formalization of the periodic construction in
Caro-Hansberg-Montejano quadratic zero-sum AP review 1127.
Prior periodic/good-shift method: A. Sun, arXiv:1907.06623.
Priority credit: He Zixuan, "A uniform quadratic threshold for zero-sum
arithmetic subsequences", WRS-P008712-v1 (2026-12-13),
https://worldresearchstate.com/research/papers/WRS-P008712/v/1/
(DOI 10.5281/zenodo.25145335), already established the same quadratic
order using a period-k 2-adic cyclic-coset construction. The present
period-(k+1) interval/gcd construction is an independent alternative,
not a first resolution of the conjecture. All arithmetic is exact. -/
open Finset
open scoped BigOperators
namespace CHMQuadratic
set_option maxHeartbeats 3000000

def residue (a u d i:Nat):Nat:=(u+i*d)%a
def indicator (a A u d i:Nat):Nat:=if residue a u d i < A then 1 else 0
def negCount (a A u d m:Nat):Nat:=∑ i∈range m,indicator a A u d i
def val (r s a A j:Nat):Int:=if j%a<A then -(r:Int) else (s:Int)

/-- Exact common divisibility obstruction: no coprimality assumption on the alphabet. -/
theorem gcd_bound (r s k l g C:Nat)
    (hr:0<r) (hs:0<s) (hl:(r+s)*l=s*k)
    (ha:g∣k+1) (hc:g∣C) (hC:C=l∨C=l+1):g ≤ max r s:=by
  have Hsk:g∣s*(k+1):=Nat.dvd_mul_left_of_dvd ha s
  rcases hC with E|E
  · rw [E] at hc
    have T:g∣s*k:=by rw [←hl];exact Nat.dvd_mul_left_of_dvd hc (r+s)
    have G:=Nat.dvd_sub Hsk T
    have Eq:s*(k+1)-s*k=s:=by rw [Nat.mul_succ,Nat.add_sub_cancel_left]
    rw [Eq] at G
    exact (Nat.le_of_dvd hs G).trans (le_max_right _ _)
  · rw [E] at hc
    have T:g∣(r+s)*(l+1):=Nat.dvd_mul_left_of_dvd hc (r+s)
    have Eq:(r+s)*(l+1)=s*(k+1)+r:=by rw [Nat.mul_succ,hl,Nat.mul_succ];omega
    rw [Eq] at T
    have G:=Nat.dvd_sub T Hsk
    rw [Nat.add_sub_cancel_left] at G
    exact (Nat.le_of_dvd hr G).trans (le_max_left _ _)

theorem orbit_injective_le (a u d i j:Nat) (ha:0<a)
    (hij:i≤j) (hj:j<a/Nat.gcd a d)
    (he:residue a u d i=residue a u d j):i=j:=by
  let g:=Nat.gcd a d
  have hg:0<g:=Nat.gcd_pos_of_pos_left d ha
  have hga:g∣a:=Nat.gcd_dvd_left a d
  have hgd:g∣d:=Nat.gcd_dvd_right a d
  have E: u+i*d ≡ u+j*d [MOD a]:=he
  have E':i*d ≡ j*d [MOD a]:=Nat.ModEq.add_left_cancel' u E
  have F:a∣j*d-i*d:=(Nat.modEq_iff_dvd' (Nat.mul_le_mul_right d hij)).mp E'
  rw [←Nat.sub_mul] at F
  have T:g*(a/g)∣g*((j-i)*(d/g)):=by
    rw [Nat.mul_div_cancel' hga]
    have K:g*((j-i)*(d/g))=(j-i)*d:=by
      rw [show g*((j-i)*(d/g))=(j-i)*(g*(d/g)) by ring,Nat.mul_div_cancel' hgd]
    rwa [K]
  have V:a/g∣(j-i)*(d/g):=Nat.dvd_of_mul_dvd_mul_left hg T
  have Hcop:Nat.Coprime (a/g) (d/g):=Nat.gcd_div_gcd_div_gcd_of_pos_left ha
  have W:a/g∣j-i:=Hcop.dvd_of_dvd_mul_right V
  by_contra hne
  have Hpos:0<j-i:=by omega
  have X:=Nat.le_of_dvd Hpos W
  change j<a/g at hj
  omega

theorem orbit_injective (a u d:Nat) (ha:0<a) (i j:Nat)
    (hi:i<a/Nat.gcd a d) (hj:j<a/Nat.gcd a d)
    (he:residue a u d i=residue a u d j):i=j:=by
  rcases le_total i j with H|H
  · exact orbit_injective_le a u d i j ha H hj he
  · exact (orbit_injective_le a u d j i ha H hi he.symm).symm

theorem orbit_mod_gcd (a u d i:Nat):
    residue a u d i%Nat.gcd a d=u%Nat.gcd a d:=by
  unfold residue
  rw [Nat.mod_mod_of_dvd _ (Nat.gcd_dvd_left a d)]
  have H:=Nat.mod_eq_zero_of_dvd (Nat.gcd_dvd_right a d)
  rw [Nat.add_mod,Nat.mul_mod,H,Nat.mul_zero,Nat.zero_mod,Nat.add_zero,Nat.mod_mod]

theorem orbit_card_bound (a A u d:Nat) (ha:0<a) (hA:0<A):
    ((range (a/Nat.gcd a d)).filter (fun i=>residue a u d i<A)).card≤
      (A-1)/(Nat.gcd a d)+1:=by
  let g:=Nat.gcd a d
  let P:Finset Nat:=(range (a/g)).filter (fun i=>residue a u d i<A)
  change P.card≤(A-1)/g+1
  rw [←Finset.card_range ((A-1)/g+1)]
  apply Finset.card_le_card_of_injOn (fun i=>residue a u d i/g) (t:=range ((A-1)/g+1))
  · intro i hi
    have h:= (mem_filter.mp hi).2
    exact mem_range.mpr (Nat.lt_succ_of_le (Nat.div_le_div_right (by omega)))
  · intro i hi j hj E
    change residue a u d i/g=residue a u d j/g at E
    have HI:=mem_filter.mp hi
    have HJ:=mem_filter.mp hj
    have he:residue a u d i%g=residue a u d j%g:=
      (orbit_mod_gcd a u d i).trans (orbit_mod_gcd a u d j).symm
    have Hres:residue a u d i=residue a u d j:=by
      calc
        _ = g*(residue a u d i/g)+residue a u d i%g:=(Nat.div_add_mod _ _).symm
        _ = g*(residue a u d j/g)+residue a u d j%g:=by rw [E,he]
        _ = _ := Nat.div_add_mod _ _
    exact orbit_injective a u d ha i j (mem_range.mp HI.1) (mem_range.mp HJ.1) Hres

theorem negCount_card (a A u d m:Nat):
    negCount a A u d m=((range m).filter (fun i=>residue a u d i<A)).card:=by
  unfold negCount indicator
  rw [←Finset.sum_filter]
  simp

theorem residue_period_blocks (a u d q i:Nat):
    residue a u d (q*(a/Nat.gcd a d)+i)=residue a u d i:=by
  let g:=Nat.gcd a d
  have hga:g∣a:=Nat.gcd_dvd_left a d
  have hgd:g∣d:=Nat.gcd_dvd_right a d
  have E:(a/g)*d=a*(d/g):=by
    calc
      (a/g)*d=(a/g)*(g*(d/g)):=by rw [Nat.mul_div_cancel' hgd]
      _=(g*(a/g))*(d/g):=by ring
      _=a*(d/g):=by rw [Nat.mul_div_cancel' hga]
  unfold residue
  change (u+(q*(a/g)+i)*d)%a=(u+i*d)%a
  rw [show u+(q*(a/g)+i)*d=(u+i*d)+q*((a/g)*d) by ring,E]
  rw [show q*(a*(d/g))=a*(q*(d/g)) by ring,Nat.add_mul_mod_self_left]

theorem sum_blocks_nat (F:Nat→Nat) (p q:Nat) (H:∀ b i,F (b*p+i)=F i):
    (∑ i∈range (q*p),F i)=q*(∑ i∈range p,F i):=by
  induction q with
  | zero=>simp
  | succ q ih=>
    rw [Nat.succ_mul,Finset.sum_range_add,ih]
    simp_rw [H]
    ring

theorem full_count_div_and_bound (a A u d:Nat) (ha:0<a) (hA:0<A):
    Nat.gcd a d∣negCount a A u d a ∧
      negCount a A u d a≤A+Nat.gcd a d-1:=by
  let g:=Nat.gcd a d
  let p:=a/g
  have hga:g∣a:=Nat.gcd_dvd_left a d
  have hg:0<g:=Nat.gcd_pos_of_pos_left d ha
  have Eq:negCount a A u d a=g*negCount a A u d p:=by
    have E:g*p=a:=Nat.mul_div_cancel' hga
    calc
      negCount a A u d a=negCount a A u d (g*p):=by rw [E]
      _=g*negCount a A u d p:=by
        unfold negCount
        apply sum_blocks_nat
        intro b i
        unfold indicator
        rw [residue_period_blocks]
  constructor
  · rw [Eq];exact Nat.dvd_mul_right _ _
  · have H:=orbit_card_bound a A u d ha hA
    rw [←negCount_card] at H
    change negCount a A u d p≤(A-1)/g+1 at H
    rw [Eq]
    have P:=Nat.mul_le_mul_left g H
    have Q:g*((A-1)/g)≤A-1:=Nat.mul_div_le _ _
    rw [Nat.mul_add,Nat.mul_one] at P
    omega

theorem sum_val_ap (r s a A u d m:Nat):
    (∑ i∈range m,val r s a A (u+i*d))=
      (s:Int)*m-((r:Int)+s)*(negCount a A u d m):=by
  have H (i:Nat):val r s a A (u+i*d)=(s:Int)-((r:Int)+s)*(indicator a A u d i:Int):=by
    unfold val indicator residue
    split <;> simp [*] <;> ring
  simp_rw [H,Finset.sum_sub_distrib,←Finset.mul_sum]
  unfold negCount
  push_cast
  simp [nsmul_eq_mul] <;> ring

/-- Actual unrestricted periodic AP avoidance, not merely a residue bound. -/
theorem no_zero_sum_ap (r s k l:Nat) (hr:0<r) (hs:0<s) (hk:0<k)
    (hl:(r+s)*l=s*k) (hA:0<l-max r s) (u d:Nat):
    (∑ i∈range k,val r s (k+1) (l-max r s) (u+i*d))≠0:=by
  intro H
  let a:=k+1
  let A:=l-max r s
  let g:=Nat.gcd a d
  let C:=negCount a A u d a
  have E:=sum_val_ap r s a A u d k
  change (∑ i∈range k,val r s a A (u+i*d))=0 at H
  rw [H] at E
  have K:(r+s)*negCount a A u d k=s*k:=by
    exact_mod_cast (show ((r:Int)+(s:Int))*(negCount a A u d k:Int)=(s:Int)*(k:Int) by linarith)
  have Hk:negCount a A u d k=l:=Nat.eq_of_mul_eq_mul_left (by omega) (K.trans hl.symm)
  have HC:C=l∨C=l+1:=by
    unfold C a negCount
    rw [sum_range_succ]
    change negCount a A u d k+indicator a A u d k=l∨negCount a A u d k+indicator a A u d k=l+1
    rw [Hk]
    unfold indicator;split <;> simp
  have R:=full_count_div_and_bound a A u d (by dsimp [a];omega) hA
  have hg:g ≤ max r s:=gcd_bound r s k l g C hr hs hl (Nat.gcd_dvd_left a d) R.1 HC
  have Kbound:C≤A+g-1:=R.2
  dsimp [A] at Kbound
  omega

/-- On a canonical period prefix, the number of negatives is exactly the
    smaller of the prefix length and A. -/
theorem canonical_prefix_count (a A m:Nat) (hm:m≤a):
    negCount a A 0 1 m=min m A:=by
  rw [negCount_card]
  have E:(range m).filter (fun i=>residue a 0 1 i<A)=range (min m A):=by
    ext i
    simp only [mem_filter,mem_range,lt_min_iff]
    constructor
    · rintro ⟨hi,h⟩
      refine ⟨hi,?_⟩
      simpa [residue,Nat.mod_eq_of_lt (hi.trans_le hm)] using h
    · rintro ⟨hi,h⟩
      refine ⟨hi,?_⟩
      simpa [residue,Nat.mod_eq_of_lt (hi.trans_le hm)] using h
  rw [E,card_range]

theorem canonical_period_offset (a A q i:Nat):
    indicator a A 0 1 (q*a+i)=indicator a A 0 1 i:=by
  unfold indicator residue
  simp [Nat.add_comm]

theorem canonical_complete_and_tail_count (a A q b:Nat) (hA:A≤a) (hb:b≤A):
    negCount a A 0 1 (q*a+b)=q*A+b:=by
  have H:negCount a A 0 1 (q*a)=q*A:=by
    unfold negCount
    rw [sum_blocks_nat (indicator a A 0 1) a q (canonical_period_offset a A)]
    change q*negCount a A 0 1 a=q*A
    rw [canonical_prefix_count a A a le_rfl,min_eq_right hA]
  unfold negCount
  rw [sum_range_add]
  simp_rw [canonical_period_offset a A]
  change negCount a A 0 1 (q*a)+negCount a A 0 1 b=q*A+b
  rw [H,canonical_prefix_count a A b (hb.trans hA),min_eq_left hb]

/-- Explicit balanced witness: actual alphabet, actual sum, every AP
    of length k avoided, and the exact announced witness length. -/
theorem balanced_zero_sum_ap_avoiding
    (r s k l:Nat) (hr:0<r) (hs:0<s) (hk:0<k)
    (hl:(r+s)*l=s*k)
    (hA:s+(r+s)*max r s≤l-max r s):
    let A:=l-max r s
    let S:=s+(r+s)*max r s
    let n:=(r*(k+1)+S)*(A/S)
    0<n ∧ ∃ f:Nat→Int, (∀ j<n,f j=-(r:Int)∨f j=(s:Int)) ∧
      (∑ j∈range n,f j)=0 ∧
      ∀ u d:Nat,0<d→u+(k-1)*d<n→
        (∑ i∈range k,f (u+i*d))≠0 := by
  let t:=max r s
  let A:=l-t
  let S:=s+(r+s)*t
  let H:=A/S
  let a:=k+1
  let n:=(r*a+S)*H
  change 0<n ∧ ∃ f:Nat→Int, (∀ j<n,f j=-(r:Int)∨f j=(s:Int)) ∧
      (∑ j∈range n,f j)=0 ∧
      ∀ u d:Nat,0<d→u+(k-1)*d<n→(∑ i∈range k,f (u+i*d))≠0
  have hS:0<S:=by dsimp [S];omega
  have hAS:S≤A:=hA
  have hApos:0<A:=hS.trans_le hAS
  have ht:t≤l:=by dsimp [A] at hApos;omega
  have Hl:A+t=l:=Nat.sub_add_cancel ht
  have Hpos:0<H:=by
    change 0<A/S
    exact (Nat.le_div_iff_mul_le hS).2 (by simpa using hAS)
  have Htail:S*H≤A:=Nat.mul_div_le _ _
  have Hal:l≤k:=by
    have E:s*l≤(r+s)*l:=Nat.mul_le_mul_right l (by omega)
    rw [hl] at E
    exact Nat.le_of_mul_le_mul_left E hs
  have HAa:A≤a:=by dsimp [A,a];omega
  have hEq:s*a=(r+s)*A+S:=by
    dsimp [a,S]
    rw [Nat.mul_succ,←hl,←Hl]
    ring
  have hn:n=(r*H)*a+S*H:=by dsimp [n];ring
  refine ⟨by dsimp [n];positivity,⟨val r s a A,?_,?_,?_⟩⟩
  · intro j _;unfold val;split <;> simp
  · have E:=sum_val_ap r s a A 0 1 n
    simp only [Nat.mul_one,zero_add] at E
    rw [E,hn,canonical_complete_and_tail_count a A (r*H) (S*H) HAa Htail]
    push_cast
    have hEqI:(s:Int)*a=((r:Int)+s)*A+S:=by exact_mod_cast hEq
    linear_combination (r:Int)*(H:Int)*hEqI
  · intro u d _ _
    exact no_zero_sum_ap r s k l hr hs hk hl hApos u d

end CHMQuadratic
#print axioms CHMQuadratic.gcd_bound
#print axioms CHMQuadratic.no_zero_sum_ap
#print axioms CHMQuadratic.balanced_zero_sum_ap_avoiding
