import Equivalence
open scoped BigOperators
namespace PinwheelSize

theorem pow_bound_mul {a b x y : ℕ} (ha : a ≤ 2^x) (hb : b ≤ 2^y) :
    a*b ≤ 2^(x+y) := by rw [pow_add]; exact Nat.mul_le_mul ha hb

theorem pow_bound_add {a b x y : ℕ} (ha : a ≤ 2^x) (hb : b ≤ 2^y) :
    a+b ≤ 2^(max x y+1) := by
  have hx : (2:ℕ)^x ≤ 2^(max x y) := Nat.pow_le_pow_right (by omega) (le_max_left _ _)
  have hy : (2:ℕ)^y ≤ 2^(max x y) := Nat.pow_le_pow_right (by omega) (le_max_right _ _)
  rw [pow_succ]
  omega

theorem power_of_two_weak (B : ℕ) : B ≤ 2^B := by
  induction B with
  | zero => simp
  | succ B h =>
    rw [pow_succ]
    have hp : 0 < (2:ℕ)^B := by positivity
    omega

theorem period_product_bound {I : Type*} [Fintype I] (b : I→ℕ) (B : ℕ)
    (hb : ∀ i,b i≤2^B) :
    ∏ i,b i ≤ 2^(B*Fintype.card I) := by
  calc
    ∏ i,b i ≤ ∏ _i:I,2^B := Finset.prod_le_prod' (fun i _ => hb i)
    _ = (2^B)^(Fintype.card I) := by simp
    _ = _ := by rw [pow_mul]

theorem quantitative_frame (B n w bmax Δ L : ℕ)
    (hn : n≤2^B) (hw0 : 0<w) (hw : w≤2^B)
    (hb : bmax≤2^B) (hΔ : Δ≤2^B) (hL : L≤2^(B*n)) :
    let k := 2*B*n+6*B+20
    let T := w*2^k
    let A := 2*Δ*(n*bmax+w)
    let Ω := L*w^n+10*L+20
    let E := 4*Ω*(A+1)
    2*Δ<T ∧ 2*n*Δ*bmax<T ∧ 16*(A+1)<T ∧ n*(2*E+1)<T := by
  dsimp
  have hnB : n*bmax≤2^(B+B) := pow_bound_mul hn hb
  have hwb : w≤2^(B+B) := hw.trans (Nat.pow_le_pow_right (by omega) (by omega))
  have hsum : n*bmax+w≤2^(2*B+1) := by
    have h := pow_bound_add hnB hwb
    simpa [two_mul] using h
  have ha0 : 2*Δ ≤ 2^(1+B) := pow_bound_mul (by simp) hΔ
  have ha1 := pow_bound_mul ha0 hsum
  have ha : 2*Δ*(n*bmax+w)+1≤2^(3*B+3) := by
    have h := pow_bound_add ha1 (show 1≤(2:ℕ)^0 by simp)
    convert h using 1; congr 1; omega
  have hpow : w^n≤2^(B*n) := by rw [pow_mul]; exact Nat.pow_le_pow_left hw _
  have hLw := pow_bound_mul hL hpow
  have h10L := pow_bound_mul (show 10≤(2:ℕ)^4 by decide) hL
  have ho0 := pow_bound_add hLw h10L
  have ho1 := pow_bound_add ho0 (show 20≤(2:ℕ)^5 by decide)
  have hbn : 2*B*n=B*n+B*n := by ring
  have ho : L*w^n+10*L+20≤2^(2*B*n+6) := by
    apply ho1.trans
    apply Nat.pow_le_pow_right (by omega)
    omega
  have he0 := pow_bound_mul (show 4≤(2:ℕ)^2 by decide) ho
  have he := pow_bound_mul he0 ha
  have he2 := pow_bound_mul (show 2≤(2:ℕ)^1 by decide) he
  have he3 := pow_bound_add he2 (show 1≤(2:ℕ)^0 by simp)
  have he4 := pow_bound_mul hn he3
  have h16 := pow_bound_mul (show 16≤(2:ℕ)^4 by decide) ha
  have hd1 := pow_bound_mul (show 2≤(2:ℕ)^1 by decide) hn
  have hd2 := pow_bound_mul hd1 hΔ
  have hd3 := pow_bound_mul hd2 hb
  have hf : (2:ℕ)^(2*B*n+6*B+20) ≤ w*2^(2*B*n+6*B+20) := by
    simpa using Nat.mul_le_mul_right (2^(2*B*n+6*B+20)) (show 1≤w by omega)
  refine ⟨?_,?_,?_,?_⟩
  · exact (ha0.trans_lt (Nat.pow_lt_pow_right (by omega) (by omega))).trans_le hf
  · exact (hd3.trans_lt (Nat.pow_lt_pow_right (by omega) (by omega))).trans_le hf
  · exact (h16.trans_lt (Nat.pow_lt_pow_right (by omega) (by omega))).trans_le hf
  · exact (he4.trans_lt (Nat.pow_lt_pow_right (by omega) (by omega))).trans_le hf

def kBound (B n : ℕ) : ℕ := 2*B*n+6*B+20

theorem polynomial_alphabet_size {I : Type*} [Fintype I] (B w : ℕ)
    (hn : Fintype.card I≤B) (hw : w≤B) :
    Fintype.card (I⊕(Fin (kBound B (Fintype.card I))×Fin w)) ≤
      B+B*(2*B*B+6*B+20) := by
  rw [Fintype.card_sum,Fintype.card_prod,Fintype.card_fin,Fintype.card_fin,kBound]
  have hk : 2*B*Fintype.card I+6*B+20≤2*B*B+6*B+20 := by
    have hh:=Nat.mul_le_mul_left (2*B) hn
    omega
  have hh := Nat.mul_le_mul hk hw
  rw [mul_comm B]
  omega

set_option maxHeartbeats 2000000 in
theorem literal_gap_bound {I : Type*} [Fintype I] (B w : ℕ) (b δ : I→ℕ)
    (hw : w≤2^B) :
    ∀ i, b i≤2^B → ∀ label : Fin (kBound B (Fintype.card I))×Fin w,
      PinwheelDyadic.minGap (w:=w) (kBound B (Fintype.card I)) (fun i=>(b i:ℤ)) (fun i=>(δ i:ℤ)) (Sum.inl i) <
        (2:ℤ)^(kBound B (Fintype.card I)+2*B+1) ∧
      PinwheelDyadic.minGap (w:=w) (kBound B (Fintype.card I)) (fun i=>(b i:ℤ)) (fun i=>(δ i:ℤ)) (Sum.inr label) <
        (2:ℤ)^(kBound B (Fintype.card I)+2*B+1) := by
  intro i hb l
  let k := kBound B (Fintype.card I)
  have hpow : (2:ℕ)^k≤2^k := le_rfl
  have hu := pow_bound_mul (pow_bound_mul hw hpow) hb
  have hl : w*2^(l.1.val+1)≤2^(B+k) := by
    apply pow_bound_mul hw
    exact Nat.pow_le_pow_right (by decide) (by have h:=l.1.isLt; change l.1.val<k at h; omega)
  have hpu : w*2^k*b i < 2^(k+2*B+1) := hu.trans_lt (Nat.pow_lt_pow_right (by omega) (by omega))
  have hpl : w*2^(l.1.val+1) < 2^(k+2*B+1) := hl.trans_lt (Nat.pow_lt_pow_right (by omega) (by omega))
  change (w:ℤ)*2^k*b i-δ i < 2^(k+2*B+1) ∧ (w:ℤ)*2^(l.1.val+1)<2^(k+2*B+1)
  have hpu' : (w:ℤ)*2^k*b i < 2^(k+2*B+1) := by exact_mod_cast hpu
  have hpl' : (w:ℤ)*2^(l.1.val+1)<2^(k+2*B+1) := by exact_mod_cast hpl
  exact ⟨(sub_le_self _ (Int.natCast_nonneg _)).trans_lt hpu',hpl'⟩

theorem literal_all_gaps_bound {I : Type*} [Fintype I] [Nonempty I] (B w : ℕ) (b δ : I→ℕ)
    (hw0 : 0<w) (hw : w≤2^B) (hb : ∀ i,b i≤2^B) :
    ∀ a : I ⊕ (Fin (kBound B (Fintype.card I))×Fin w),
      PinwheelDyadic.minGap (w:=w) (kBound B (Fintype.card I)) (fun i=>(b i:ℤ)) (fun i=>(δ i:ℤ)) a <
        (2:ℤ)^(kBound B (Fintype.card I)+2*B+1) := by
  intro a
  cases a with
  | inl i =>
    let l : Fin (kBound B (Fintype.card I))×Fin w := ⟨⟨0,by unfold kBound; omega⟩,⟨0,hw0⟩⟩
    exact (literal_gap_bound B w b δ hw i (hb i) l).1
  | inr l =>
    let i : I := Classical.choice inferInstance
    exact (literal_gap_bound B w b δ hw i (hb i) l).2

theorem frame_toNat (w k : ℕ) : (PinwheelDyadic.frame w k).toNat=w*2^k := by
  unfold PinwheelDyadic.frame
  change ((w:ℤ)*(↑(2:ℕ):ℤ)^k).toNat=w*2^k
  rw [←Int.natCast_pow,←Int.natCast_mul,Int.toNat_natCast]

theorem explicit_polynomial_choice {I : Type*} [Fintype I] [DecidableEq I] (B w : ℕ)
    (b δ : I→ℕ) (Δ bmax L : ℕ) (hn : Fintype.card I≤B) (hw : w≤B) (hw0 : 0<w)
    (hb : ∀ i,1≤b i) (hbmax : ∀ i,b i≤bmax) (hδΔ : ∀ i,δ i≤Δ)
    (hL : 0<L) (hbL : bmax≤L) (hdiv : ∀ i,b i∣L)
    (hbB : bmax≤2^B) (hΔB : Δ≤2^B) (hLB : L≤2^(B*Fintype.card I))
    (hsat : ∑ i,(1:ℚ)/(b i:ℚ)=(w:ℚ)) :
    let k := kBound B (Fintype.card I)
    (∃ p : I→ℤ,∃ R : ℤ→I→Fin w→Prop,PinwheelDaily.PerpetualProfile b δ p R) ↔
      ∃ word : ℕ→PinwheelGap.Labels I w k, ∀ n m : ℕ,n<m→word n=word m→
        PinwheelDyadic.minGap (w:=w) k (fun i=>(b i:ℤ)) (fun i=>(δ i:ℤ)) (word n)≤(m:ℤ)-n := by
  dsimp only
  let k := kBound B (Fintype.card I)
  have hn2 := hn.trans (power_of_two_weak B)
  have hw2 := hw.trans (power_of_two_weak B)
  have h := quantitative_frame B (Fintype.card I) w bmax Δ L hn2 hw0 hw2 hbB hΔB hLB
  change 2*Δ<w*2^k ∧ 2*Fintype.card I*Δ*bmax<w*2^k ∧
    16*(2*Δ*(Fintype.card I*bmax+w)+1)<w*2^k ∧
    Fintype.card I*(2*(4*(L*w^Fintype.card I+10*L+20)*(2*Δ*(Fintype.card I*bmax+w)+1))+1)<w*2^k at h
  have hf := frame_toNat w k
  apply PinwheelDaily.exact_covering_equivalence hw0 b δ Δ bmax L hb hbmax hδΔ hL hbL hdiv ?_ hsat ?_ ?_ ?_
  · change (2:ℤ)*Δ<(w:ℤ)*2^k
    exact_mod_cast h.1
  · change (2:ℤ)*Fintype.card I*Δ*bmax<(w:ℤ)*2^k
    exact_mod_cast h.2.1
  · rw [hf]
    exact h.2.2.1
  · rw [hf]
    exact h.2.2.2

end PinwheelSize
#print axioms PinwheelSize.pow_bound_mul
#print axioms PinwheelSize.pow_bound_add
#print axioms PinwheelSize.power_of_two_weak
#print axioms PinwheelSize.period_product_bound
#print axioms PinwheelSize.quantitative_frame
#print axioms PinwheelSize.kBound
#print axioms PinwheelSize.polynomial_alphabet_size
#print axioms PinwheelSize.literal_gap_bound
#print axioms PinwheelSize.literal_all_gaps_bound
#print axioms PinwheelSize.explicit_polynomial_choice
#print axioms PinwheelSize.frame_toNat
