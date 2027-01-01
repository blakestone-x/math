import MWS.Bundle
namespace MWS
noncomputable section
open Classical Finset
variable {F : Type*} [Field F] [Fintype F] {s : ℕ}
theorem wt_lift_new (c : Mult F s) (u : Vec F s) : wt (lifted c) (Fin.snoc u 1)=(Fintype.card F-1)*len c := by
  unfold wt
  rw [sum_snoc]
  simp only [lifted,Fin.init_snoc,dot_snoc,one_mul]
  rw [Finset.sum_comm]
  simp only [add_eq_zero_iff_eq_neg]
  have hh : ∀ v : Vec F s,(∑ a : F,if dot u v= -a then 0 else c v)=(Fintype.card F-1)*c v := by
    intro v
    have he : ∀ a : F,(dot u v= -a)↔a= -dot u v := by intro a; constructor <;> intro h <;> rw [h,neg_neg]
    simp_rw [he,sum_except]
    simp
    rw [Nat.sub_mul,one_mul]
  simp_rw [hh,←Finset.mul_sum,len]

theorem wt_digit_new (b : Fin s→F→ℕ) (u : Vec F s) :
    wt (digitPart b) (Fin.snoc u 1)=∑ j,((∑ a,b j a)-b j (-u j)) := by
  unfold wt
  rw [sum_snoc]
  simp only [digitPart,Fin.init_snoc,Fin.snoc_last,dot_snoc,one_mul]
  have hh : ∀ a : F,(∑ v : Vec F s,if dot u v+a=0 then 0 else compensation (fun j=>b j a) v)=
      ∑ j,if u j+a=0 then 0 else b j a := by
    intro a
    unfold compensation
    have he : ∀ v : Vec F s,(if dot u v+a=0 then 0 else ∑ j,if v=basis j then b j a else 0)=
        ∑ j,if dot u v+a=0 then 0 else if v=basis j then b j a else 0 := by
      intro v; split_ifs <;> simp
    simp_rw [he]
    rw [Finset.sum_comm]
    apply Finset.sum_congr rfl
    intro j _
    have he' : ∀ v : Vec F s,(if dot u v+a=0 then 0 else if v=basis j then b j a else 0)=
        if v=basis j then (if u j+a=0 then 0 else b j a) else 0 := by
      intro v; by_cases h : v=basis j
      · subst v; simp [dot_basis]
      · simp [h]
    simp [he']
  simp_rw [hh]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro j _
  have he : ∀ a : F,(u j+a=0)↔a= -u j := by intro a; rw [add_comm,add_eq_zero_iff_eq_neg]
  simp_rw [he,sum_except]

theorem extend_new_weight (c : Mult F s) (C : Fin s→ℕ) (b : Fin s→F→ℕ) (L : ℕ)
    (hb : ∀ j,∑ a,b j a=Fintype.card F*C j) (u : Vec F s) :
    wt (extend c C b L) (Fin.snoc u 1)+∑ j,b j (-u j)=
      (Fintype.card F-1)*len (remove c C)+Fintype.card F*(∑ j,C j)+L := by
  unfold extend
  rw [wt_add,wt_add,wt_lift_new,wt_digit_new,wt_anchor,if_neg one_ne_zero]
  have he : (∑ j,((∑ a,b j a)-b j (-u j)))+∑ j,b j (-u j)=∑ j,∑ a,b j a := by
    rw [←Finset.sum_add_distrib]
    exact Finset.sum_congr rfl (fun j _=>Nat.sub_add_cancel (Finset.single_le_sum (fun _ _=>Nat.zero_le _) (Finset.mem_univ _)))
  have htotal : (∑ j,∑ a,b j a)=Fintype.card F*(∑ j,C j) := by simp_rw [hb,←Finset.mul_sum]
  rw [htotal] at he
  omega
end
end MWS

#print axioms MWS.wt_lift_new
#print axioms MWS.wt_digit_new
#print axioms MWS.extend_new_weight
