import DMP.Source
namespace DMP
open Finset

def multiW (A B j:ℕ):ℚ := (((A+B)*j-1).choose (B*j):ℚ)

theorem multiW_pos (A B j:ℕ) (hA:1≤A) (hj:1≤j) : 0<multiW A B j := by
  have h : 1≤A*j:=Nat.mul_pos (by omega) (by omega)
  unfold multiW
  exact_mod_cast Nat.choose_pos (by rw [Nat.add_mul]; omega : B*j≤(A+B)*j-1)

theorem half_central (j:ℕ) (hj:1≤j) :
    2*(2*j-1).choose j=(2*j).choose j := by
  have h := Nat.choose_mul_succ_eq (2*j-1) j
  rw [show 2*j-1+1=2*j by omega, show 2*j-j=j by omega] at h
  have h' : j*(2*(2*j-1).choose j) = j*(2*j).choose j := by nlinarith
  exact Nat.eq_of_mul_eq_mul_left (by omega) h'

theorem multiW_growth (A B j:ℕ) (hA:1≤A) (hB:1≤B) (hj:1≤j) :
    3*multiW A B j≤multiW A B (j+1) := by
  by_cases h2:A+B=2
  · have ha:A=1:=by omega
    have hb:B=1:=by omega
    subst A;subst B
    have h1:=half_central j hj
    have h2:=half_central (j+1) (by omega)
    have h3:=central_growth j hj
    unfold multiW
    norm_num only [Nat.reduceAdd,one_mul]
    exact_mod_cast (show 3*(2*j-1).choose j ≤ (2*(j+1)-1).choose (j+1) by omega)
  · have h:=choose_mul_le_add ((A+B)*j-1) (A+B) (B*j) B
    have hp:0<(A+B)*j:=Nat.mul_pos (by omega) (by omega)
    rw [show (A+B)*j-1+(A+B)=(A+B)*(j+1)-1 by rw [Nat.mul_succ];omega,←Nat.mul_succ] at h
    have h':=Nat.mul_le_mul_left (((A+B)*j-1).choose (B*j)) (choose_three (A+B) B (by omega) hB (by omega))
    unfold multiW
    exact_mod_cast (calc
      3*((A+B)*j-1).choose (B*j) = ((A+B)*j-1).choose (B*j)*3 := Nat.mul_comm _ _
      _ ≤ ((A+B)*j-1).choose (B*j)*(A+B).choose B := h'
      _ ≤ ((A+B)*(j+1)-1).choose (B*(j+1)) := h)

theorem multi_parameters (N k:ℕ) (hn:0<N) (hk:0<k) :
    let g:=N.gcd k
    0<g ∧ 1≤N/g ∧ 1≤k/g := by
  have hg:0<N.gcd k:=Nat.gcd_pos_of_pos_left k hn
  exact ⟨hg,div_pos_of_dvd N _ hn hg (Nat.gcd_dvd_left _ _),
    div_pos_of_dvd k _ hk hg (Nat.gcd_dvd_right _ _)⟩

def multiSum (N k a:ℕ):ℚ :=
  ∑ d∈divs (N.gcd k),ram d a*(((N+k)/d-1).choose (k/d):ℚ)

theorem multiSum_eq_spectrum (N k a:ℕ) (hn:0<N) (hk:0<k) :
    multiSum N k a=spectrum (N.gcd k) (multiW (N/(N.gcd k)) (k/(N.gcd k))) (fun _=>1) a := by
  let g:=N.gcd k
  have hg:0<g:=(multi_parameters N k hn hk).1
  have hN:g∣N:=Nat.gcd_dvd_left _ _
  have hK:g∣k:=Nat.gcd_dvd_right _ _
  have hsum : (N+k)/g=N/g+k/g := by
    apply Nat.div_eq_of_eq_mul_left hg
    rw [Nat.add_mul,Nat.div_mul_cancel hN,Nat.div_mul_cancel hK]
  unfold multiSum spectrum
  apply Finset.sum_congr rfl
  intro d hd
  have hm:=(mem_divs g d hg).1 hd
  rw [divisor_quotient (N+k) g d hg hm.1 (dvd_add hN hK) hm.2,
      divisor_quotient k g d hg hm.1 hK hm.2,hsum]
  simp [multiW,g]

theorem multiSum_iff (N k a b:ℕ) (hn:0<N) (hk:0<k) :
    multiSum N k a=multiSum N k b ↔ a.gcd (N.gcd k)=b.gcd (N.gcd k) := by
  have h:=multi_parameters N k hn hk
  rw [multiSum_eq_spectrum N k a hn hk,multiSum_eq_spectrum N k b hn hk]
  exact spectrum_iff _ h.1 a b _ _
    (fun j hj=>multiW_pos _ _ j h.2.1 hj)
    (fun j hj=>multiW_growth _ _ j h.2.1 h.2.2 hj) (by simp)

theorem multiSum_order (N k a b d0:ℕ) (hn:0<N) (hk:0<k)
    (hd:Diff (N.gcd k) a b d0) (hm:∀ e<d0,¬Diff (N.gcd k) a b e) :
    (bit d0 a-bit d0 b=1 ∧ multiSum N k b<multiSum N k a) ∨
    (bit d0 a-bit d0 b= -1 ∧ multiSum N k a<multiSum N k b) := by
  have h:=multi_parameters N k hn hk
  rw [multiSum_eq_spectrum N k a hn hk,multiSum_eq_spectrum N k b hn hk]
  simpa using spectrum_order _ _ _ _ h.1 hd hm (multiW (N/(N.gcd k)) (k/(N.gcd k))) (fun _=>1)
    (fun j hj=>multiW_pos _ _ j h.2.1 hj)
    (fun j hj=>multiW_growth _ _ j h.2.1 h.2.2 hj) (by simp)

def necklaceSum (N k a:ℕ):ℚ :=
  ∑ d∈divs (N.gcd k),ram d a*((N/d).choose (k/d):ℚ)

theorem necklaceSum_eq_spectrum (N k a:ℕ) (hk:0<k) (hkn:k<N) :
    necklaceSum N k a=spectrum (N.gcd k) (binomW (N/(N.gcd k)) (k/(N.gcd k))) (fun _=>1) a := by
  have hg:0<N.gcd k:=(gcd_parameters N k hk hkn).1
  unfold necklaceSum spectrum
  apply Finset.sum_congr rfl
  intro d hd
  have hm:=(mem_divs _ _ hg).1 hd
  rw [divisor_quotient N (N.gcd k) d hg hm.1 (Nat.gcd_dvd_left _ _) hm.2,
      divisor_quotient k (N.gcd k) d hg hm.1 (Nat.gcd_dvd_right _ _) hm.2]
  simp [binomW]

theorem necklaceSum_iff (N k a b:ℕ) (hk:0<k) (hkn:k<N) :
    necklaceSum N k a=necklaceSum N k b ↔ a.gcd (N.gcd k)=b.gcd (N.gcd k) := by
  have h:=gcd_parameters N k hk hkn
  rw [necklaceSum_eq_spectrum N k a hk hkn,necklaceSum_eq_spectrum N k b hk hkn]
  exact spectrum_iff _ h.1 a b _ _ (fun j _=>binomW_pos _ _ j h.2.2.1.le)
    (fun j hj=>binomW_growth _ _ j h.2.1 h.2.2.1 hj) (by simp)

theorem necklaceSum_order (N k a b d0:ℕ) (hk:0<k) (hkn:k<N)
    (hd:Diff (N.gcd k) a b d0) (hm:∀ e<d0,¬Diff (N.gcd k) a b e) :
    (bit d0 a-bit d0 b=1 ∧ necklaceSum N k b<necklaceSum N k a) ∨
    (bit d0 a-bit d0 b= -1 ∧ necklaceSum N k a<necklaceSum N k b) := by
  have h:=gcd_parameters N k hk hkn
  rw [necklaceSum_eq_spectrum N k a hk hkn,necklaceSum_eq_spectrum N k b hk hkn]
  simpa using spectrum_order _ _ _ _ h.1 hd hm (binomW (N/(N.gcd k)) (k/(N.gcd k))) (fun _=>1)
    (fun j _=>binomW_pos _ _ j h.2.2.1.le)
    (fun j hj=>binomW_growth _ _ j h.2.1 h.2.2.1 hj) (by simp)

end DMP

#print axioms DMP.multiW_pos
#print axioms DMP.half_central
#print axioms DMP.multiW_growth
#print axioms DMP.multi_parameters
#print axioms DMP.multiSum_eq_spectrum
#print axioms DMP.multiSum_iff
#print axioms DMP.multiSum_order
#print axioms DMP.necklaceSum_eq_spectrum
#print axioms DMP.necklaceSum_iff
#print axioms DMP.necklaceSum_order
