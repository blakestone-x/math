import Essential
/-! A finite test including the necessary odd-sum contribution. -/
namespace Descent
open Finset Lewis
set_option maxHeartbeats 1200000

def Certificate (ε : ℝ) : Prop :=
  ∃ (w r : ℕ) (_ : NeZero w) (S : Finset (ZMod (2*w))),
    (∀ a ∈ S, -a ∈ S) ∧ (∀ z, ∃ x ∈ S, ∃ y ∈ S, x+y=z) ∧
    3*S.card+1 ≤ r^2 ∧
    (Real.sqrt 2-1+ε)*((S.card:ℝ)+4*r)^2 < 2*(w:ℝ) ∧
    (ε*(S.card:ℝ))^2 < 16*((missing S).card:ℝ)

theorem finite_test (ε : ℝ) (hε : 0 < ε) :
    Ordinary (Real.sqrt 2-1+ε) ↔ Certificate ε := by
  let c := Real.sqrt 2-1+ε
  have hc : 0 < c := by unfold c;linarith [rootBounds.1]
  constructor
  · intro h
    obtain ⟨u,hu,L,g⟩ := witnesses ε hε h
    change c < u at hu
    obtain ⟨K,hK⟩ := exists_nat_gt (100*c/(u-c))
    let x := L+K+5
    have xp : 5 ≤ x := by unfold x;omega
    have d : L ≤ x^2 := by
      have : L ≤ x := by unfold x;omega
      nlinarith
    obtain ⟨w,hw,T,lo,no,sym,sz,rep,_,rich⟩ := g _ d
    have sc : (insert 0 T).card = x^2+1 := (card_insert_of_notMem no).trans (by rw [sz])
    refine ⟨w,2*x,hw,insert 0 T,?_,rep,?_,?_,?_⟩
    · intro y hy
      rcases mem_insert.mp hy with rfl|hh
      · exact mem_insert.mpr (.inl neg_zero)
      exact mem_insert_of_mem (sym _ hh)
    · rw [sc];nlinarith
    · rw [sc]
      push_cast at lo ⊢
      have p : (5:ℝ) ≤ x := by exact_mod_cast xp
      have z := (div_lt_iff₀ (sub_pos.mpr hu)).mp
        (hK.trans_le (show (K:ℝ) ≤ x by exact_mod_cast (by unfold x;omega : K ≤ x)))
      have x₃ : (0:ℝ) < (x:ℝ)^3 := by
        have : (0:ℝ)<x := by linarith
        positivity
      calc
        _ ≤ c*((x:ℝ)^2+9*x)^2 := mul_le_mul_of_nonneg_left
          (pow_le_pow_left₀ (by positivity) (by linarith) _) hc.le
        _ ≤ c*(((x:ℝ)^2)^2+100*x^3) := by
          apply mul_le_mul_of_nonneg_left _ hc.le
          nlinarith [mul_le_mul_of_nonneg_right p (sq_nonneg (x:ℝ))]
        _ < u*((x:ℝ)^2)^2 := by nlinarith [mul_lt_mul_of_pos_right z x₃]
        _ ≤ u*((x:ℝ)^2+1)^2 := mul_le_mul_of_nonneg_left
          (pow_le_pow_left₀ (by positivity) (by linarith) _) (hc.trans hu).le
        _ < _ := lo
    · rw [sc,Nat.cast_add,Nat.cast_one]
      exact rich
  · rintro ⟨w,r,hw,S,sym,rep,res,lt,_⟩
    have hr : 0 < r := Nat.pos_of_ne_zero (by intro e;rw [e] at res;norm_num at res)
    let b : ℝ := ((S.card:ℝ)+4*r)^2
    have pb : 0 < b := by unfold b;positivity
    have g : c < ((↑(2*w:ℕ)):ℝ)/b := (lt_div_iff₀ pb).mpr (by
      rw [Nat.cast_mul,Nat.cast_ofNat];exact lt)
    obtain ⟨u,hu,gl⟩ := exists_between g
    have pu := hc.trans hu
    obtain ⟨L,f⟩ := lift pu hr S ∅ le_rfl (by rw [card_empty,zero_add];exact res)
      sym (fun z _ => rep z) ((lt_div_iff₀ pb).mp gl)
    refine ⟨u,hu,L,fun D hD => ?_⟩
    obtain ⟨N,_,a,g'⟩ := f D hD
    exact ⟨N,lt_of_le_of_lt (mul_le_mul_of_nonneg_left
      (pow_le_pow_left₀ (Nat.cast_nonneg D) (by linarith) _) pu.le) a,g'⟩

#print axioms finite_test
end Descent
