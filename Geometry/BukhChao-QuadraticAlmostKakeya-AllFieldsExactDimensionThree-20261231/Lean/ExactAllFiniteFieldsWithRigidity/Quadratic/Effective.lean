import Quadratic.Polar
open scoped BigOperators
namespace Quadratic
universe u
variable (F : Type u) [Field F] [Fintype F] [DecidableEq F]

def U (Q : Quad F) (h : V F) : F := det F h ((2*h.1) • Q.a+h.2 • Q.c)
def W (Q : Quad F) (h : V F) : F := det F h (h.1 • Q.c+(2*h.2) • Q.b)
def C (Q : Quad F) (h : V F) : F := det F h (homogeneous F Q h+linear F Q h)
def effective (Q : Quad F) (h : V F) : Prop := U F Q h=0 ∧ W F Q h=0 ∧ C F Q h=0
instance effectiveDec (Q : Quad F) (h : V F) : Decidable (effective F Q h) := inferInstanceAs (Decidable (_∧_∧_))

omit [Fintype F] [DecidableEq F] in
theorem det_polar_linear (Q : Quad F) (w h : V F) :
    det F h (eval F Q (w+h)-eval F Q w)=U F Q h*w.1+W F Q h*w.2+C F Q h := by
  rw [polar_identity]
  simp [det,Bform,U,W,C,smul_eq_mul]
  ring

theorem non_effective_count (Q : Quad F) (h : V F) (hh : h≠0) (he : ¬ effective F Q h) :
    ∑ w : V F,slopeCount F (eval F Q) w h≤Fintype.card F := by
  simp_rw [slope_count_nonzero F (eval F Q) _ h hh,det_polar_linear]
  by_cases hU : U F Q h=0
  · by_cases hW : W F Q h=0
    · have hC : C F Q h≠0 := fun hc=>he ⟨hU,hW,hc⟩
      simp [hU,hW,hC]
    · have h (w : V F) : U F Q h*w.1+W F Q h*w.2+C F Q h=0 ↔
        U F Q h*w.1+W F Q h*w.2= -C F Q h := by
          constructor <;> intro hh <;> linear_combination hh
      simp_rw [h]
      exact (affine_count F _ _ _ (Or.inr hW)).le
  · have h (w : V F) : U F Q h*w.1+W F Q h*w.2+C F Q h=0 ↔
      U F Q h*w.1+W F Q h*w.2= -C F Q h := by
        constructor <;> intro hh <;> linear_combination hh
    simp_rw [h]
    exact (affine_count F _ _ _ (Or.inl hU)).le

omit [Fintype F] [DecidableEq F] in
theorem effective_zero (Q : Quad F) : effective F Q 0 := by simp [effective,U,W,C,det]

theorem effective_count_bound (Q : Quad F)
    (hcol : ∀ u v : V F,effective F Q u→effective F Q v→det F u v=0) :
    (∑ h : V F,if effective F Q h then 1 else 0)≤Fintype.card F := by
  by_cases hex : ∃ c : V F,c≠0 ∧ effective F Q c
  · obtain ⟨c,hc,he⟩ := hex
    calc _≤∑ h : V F,if det F h c=0 then 1 else 0 := Finset.sum_le_sum (fun h _=>by
          by_cases hh : effective F Q h
          · simp [hh,hcol h c hh he]
          · simp [hh])
      _=_:=det_zero_count F c hc
  · have he (h : V F) : effective F Q h ↔ h=0 := by
      constructor
      · intro hh
        by_contra hn
        exact hex ⟨h,hn,hh⟩
      · rintro rfl; exact effective_zero F Q
    simp_rw [he]
    simp; exact Fintype.card_pos

theorem effective_collision_bound (Q : Quad F)
    (hcol : ∀ u v : V F,effective F Q u→effective F Q v→det F u v=0) :
    ∑ h : V F,∑ w : V F,slopeCount F (eval F Q) w h≤3*(Fintype.card F)^3-2*(Fintype.card F)^2 := by
  let q := Fintype.card F
  have hq : 1≤q := Fintype.card_pos
  have hq2 : q≤q^2 := by nlinarith
  have hq3 : q^2≤q^3 := by nlinarith
  have hpoint (v : V F) : (∑ w : V F,slopeCount F (eval F Q) w v)≤
      q+(if effective F Q v then q^2-q else 0)+(if v=0 then q^3-q^2 else 0) := by
    by_cases hv : v=0
    · subst v
      rw [zero_count]
      simp [effective_zero,q]
      omega
    · by_cases hd : effective F Q v
      · rw [if_pos hd,if_neg hv,add_zero]
        have hh := arbitrary_nonzero_count F (eval F Q) v hv
        change _≤q^2 at hh
        omega
      · rw [if_neg hd,if_neg hv,add_zero,add_zero]
        exact non_effective_count F Q v hv hd
  have he := Finset.sum_le_sum (fun h (_:h∈Finset.univ)=>hpoint h)
  have hsum1 : (∑ h : V F,if effective F Q h then q^2-q else 0)≤(q^2-q)*q := by
    calc _=∑ h : V F,(q^2-q)*(if effective F Q h then 1 else 0) := by
          apply Finset.sum_congr rfl;intro h _;split_ifs <;> simp
      _≤_:=by rw [←Finset.mul_sum]; exact Nat.mul_le_mul_left _ (effective_count_bound F Q hcol)
  have hsum2 : (∑ h : V F,if h=0 then q^3-q^2 else 0)=q^3-q^2 := by simp
  rw [Finset.sum_add_distrib,Finset.sum_add_distrib,hsum2] at he
  simp only [Finset.sum_const,Finset.card_univ,Fintype.card_prod,nsmul_eq_mul] at he
  change _≤3*q^3-2*q^2
  change _≤q*q*q+_+(q^3-q^2) at he
  have heq : q*q*q+(q^2-q)*q+(q^3-q^2)=3*q^3-2*q^2 := by
    rw [Nat.sub_mul,show q^2*q=q^3 by ring,show q*q=q^2 by ring,show q^2*q=q^3 by ring]
    omega
  omega

end Quadratic

#print axioms Quadratic.U
#print axioms Quadratic.W
#print axioms Quadratic.C
#print axioms Quadratic.effective
#print axioms Quadratic.effectiveDec
#print axioms Quadratic.det_polar_linear
#print axioms Quadratic.non_effective_count
#print axioms Quadratic.effective_zero
#print axioms Quadratic.effective_count_bound
#print axioms Quadratic.effective_collision_bound
