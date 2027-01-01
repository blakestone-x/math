import CRT
namespace Translation675
open Finset
noncomputable def residueCount (m:ℕ) (R:Finset (ZMod m)) (K:ℕ) : ℕ := by
  classical
  exact ((range K).filter (fun k=>((k+1:ℕ):ZMod m)∈R)).card
theorem residueCount_sum (m:ℕ) (R:Finset (ZMod m)) (K:ℕ) :
    residueCount m R K=∑ k∈range K,if ((k+1:ℕ):ZMod m)∈R then 1 else 0 := by
  classical
  exact card_filter _ _
theorem residueCount_period (m:ℕ) [NeZero m] (R:Finset (ZMod m)) : residueCount m R m=R.card := by
  classical
  let A:Finset ℕ:=(range m).filter (fun k=>((k+1:ℕ):ZMod m)∈R)
  let f:↥A≃↥R:=
    {toFun:=fun k=>⟨((k.val+1:ℕ):ZMod m),(mem_filter.mp k.prop).2⟩
     invFun:=fun z=>⟨(z.val-1).val,mem_filter.mpr ⟨mem_range.mpr (ZMod.val_lt _),by simp [Nat.cast_add]⟩⟩
     left_inv:=by
       intro k
       apply Subtype.ext
       change (((k.val+1:ℕ):ZMod m)-1).val=k.val
       rw [Nat.cast_add,Nat.cast_one,add_sub_cancel_right,ZMod.val_natCast_of_lt (mem_range.mp (mem_filter.mp k.prop).1)]
     right_inv:=by
       intro z
       apply Subtype.ext
       change (((z.val-1).val+1:ℕ):ZMod m)=z.val
       simp [Nat.cast_add]}
  change A.card=R.card
  simpa using Fintype.card_congr f
theorem residueCount_add_mul (m:ℕ) (R:Finset (ZMod m)) (q K:ℕ) :
    residueCount m R (q*m+K)=residueCount m R (q*m)+residueCount m R K := by
  classical
  simp only [residueCount_sum,sum_range_add]
  congr 1
  apply sum_congr rfl
  intro k _
  simp [Nat.cast_add,Nat.cast_mul]
theorem residueCount_mul (m:ℕ) [NeZero m] (R:Finset (ZMod m)) (q:ℕ) :
    residueCount m R (q*m)=q*R.card := by
  induction q with
  | zero=>simp [residueCount]
  | succ q ih=>
    rw [Nat.succ_mul,residueCount_add_mul m R q m,ih,residueCount_period,Nat.succ_mul]
theorem residueCount_mono (m:ℕ) (R:Finset (ZMod m)) : Monotone (residueCount m R) := by
  classical
  intro A B hab
  apply card_le_card
  exact filter_subset_filter _ (range_mono hab)
theorem residueCount_div_bounds (m:ℕ) [NeZero m] (R:Finset (ZMod m)) (K:ℕ) :
    (K/m)*R.card≤residueCount m R K ∧ residueCount m R K≤(K/m+1)*R.card := by
  have hm:0<m:=Nat.pos_of_ne_zero (NeZero.ne _)
  constructor
  · rw [←residueCount_mul]
    exact residueCount_mono m R (Nat.div_mul_le_self _ _)
  · rw [←residueCount_mul]
    exact residueCount_mono m R (Nat.lt_mul_of_div_lt (by omega : K/m<K/m+1) hm).le
theorem residueCount_rounding (m:ℕ) [NeZero m] (R:Finset (ZMod m)) (K:ℕ) :
    |(residueCount m R K:ℝ)-(K:ℝ)*R.card/m|≤R.card := by
  obtain ⟨hl,hu⟩:=residueCount_div_bounds m R K
  have hm:0<(m:ℝ):=by exact_mod_cast Nat.pos_of_ne_zero (NeZero.ne m)
  have h1:(K/m:ℕ) * m≤K:=Nat.div_mul_le_self _ _
  have h2:K<(K/m+1)*m:=Nat.lt_mul_of_div_lt (by omega : K/m<K/m+1) (by exact_mod_cast hm)
  have h1r:(K/m:ℕ)*(m:ℝ)≤K:=by exact_mod_cast h1
  have h2r:(K:ℝ)<((K/m:ℕ)+1)*(m:ℝ):=by exact_mod_cast h2
  have hq1:((K/m:ℕ):ℝ)≤(K:ℝ)/m:=(le_div_iff₀ hm).mpr h1r
  have hq2:(K:ℝ)/m≤((K/m:ℕ):ℝ)+1:=(div_le_iff₀ hm).mpr h2r.le
  have hlr:((K/m:ℕ):ℝ)*R.card≤(residueCount m R K:ℝ):=by exact_mod_cast hl
  have hur:(residueCount m R K:ℝ)≤(((K/m:ℕ):ℝ)+1)*R.card:=by exact_mod_cast hu
  have hqr1:=mul_le_mul_of_nonneg_right hq1 (Nat.cast_nonneg R.card)
  have hqr2:=mul_le_mul_of_nonneg_right hq2 (Nat.cast_nonneg R.card)
  rw [show (K:ℝ)*R.card/m=(K:ℝ)/m*R.card by ring,abs_le]
  constructor <;> nlinarith
end Translation675

#print axioms Translation675.residueCount
#print axioms Translation675.residueCount_sum
#print axioms Translation675.residueCount_period
#print axioms Translation675.residueCount_add_mul
#print axioms Translation675.residueCount_mul
#print axioms Translation675.residueCount_mono
#print axioms Translation675.residueCount_div_bounds
#print axioms Translation675.residueCount_rounding
