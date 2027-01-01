import Strict
import GlobalLaw
namespace ChanPakShuffle
open scoped BigOperators
open ChanPakGap ChanPakInsertion
variable {B C:Type*} [Fintype B] [Fintype C]

theorem no_caps {M k:ℕ} (s:Fin (M+1)) (ell right:Fin k→Fin (M+1))
    (h:∀i,ell i=0 ∧ right i=Fin.last M) (v:Multiset (Fin M)):
    caps s ell right v := by
  intro i
  rw [(h i).1,(h i).2]
  have H0:(v.filter (fun j=>Fin.last M<s.succAbove j))=0 :=
    Multiset.filter_eq_nil.mpr (fun x _=>not_lt_of_ge (Fin.le_last _))
  rw [H0]
  simp [Fin.not_lt_zero]

theorem fiber_mean_equal_no_caps {M k:ℕ} (s:Fin (M+1)) (ell right:Fin k→Fin (M+1))
    (h:∀i,ell i=0 ∧ right i=Fin.last M):
    k*Fintype.card (Orders (fiberRel ell right) (M+k))=
      (M+1)*∑q:Orders (fiberRel ell right) (M+k),J s ell right q := by
  have hs:∀i,ell i≤s ∧ s≤right i:=fun i=>by rw [(h i).1,(h i).2]; exact ⟨Fin.zero_le _,Fin.le_last _⟩
  have HC:=fiber_count s ell right hs
  simp only [no_caps s ell right h,if_true,Finset.sum_const,Finset.card_univ,nsmul_eq_mul,mul_one] at HC
  have HS:=fiber_sum s ell right hs (fun x=>(x:ℚ))
  simp only [no_caps s ell right h,if_true] at HS
  have HE:=central_mean_exact (α:=Fin M) k
  rw [Fintype.card_fin] at HE
  have H:((M+1:ℚ)*∑q:Orders (fiberRel ell right) (M+k),(J s ell right q:ℚ))=
      (k:ℚ)*Fintype.card (Orders (fiberRel ell right) (M+k)):=by
    rw [HS,HC]
    exact_mod_cast HE
  exact_mod_cast H.symm

theorem normalized_no_caps (r:Sum B C→Sum B C→Prop)
    (b:Orders (rB r) (Fintype.card B)) (c:Orders (rC r) (Fintype.card C))
    (hn:∀x y,¬r (.inl x) (.inr y) ∧ ¬r (.inr y) (.inl x)):
    ∀i,lowerCap (normalizedRel r b.val c.val) i=0 ∧
      upperCap (normalizedRel r b.val c.val) i=Fin.last (Fintype.card B) := by
  intro i
  constructor
  · apply le_antisymm _ (Fin.zero_le _)
    apply (lowerCap_iff _ _ _).2
    intro j hj
    exact False.elim ((hn (b.val.symm j) (c.val.symm i)).1 hj)
  · apply le_antisymm (Fin.le_last _) _
    apply (upperCap_iff _ _ _).2
    intro j hj
    exact False.elim ((hn (b.val.symm j) (c.val.symm i)).2 hj)

theorem normalized_nontrivial_caps (r:Sum B C→Sum B C→Prop)
    (b:Orders (rB r) (Fintype.card B)) (c:Orders (rC r) (Fintype.card C))
    (hc:∃x y,r (.inl x) (.inr y)∨r (.inr y) (.inl x)):
    ∃i,lowerCap (normalizedRel r b.val c.val) i≠0∨
      upperCap (normalizedRel r b.val c.val) i≠Fin.last (Fintype.card B) := by
  obtain ⟨x,y,h|h⟩:=hc
  · refine ⟨c.val y,Or.inl ?_⟩
    intro hn
    have H:= (lowerCap_iff (normalizedRel r b.val c.val) (c.val y) 0).1 hn.le (b.val x)
    have hh:normalizedRel r b.val c.val (.inl (b.val x)) (.inr (c.val y)):=by simpa [normalizedRel,relabel] using h
    exact Nat.not_lt_zero _ (H hh)
  · refine ⟨c.val y,Or.inr ?_⟩
    intro hn
    have H:= (upperCap_iff (normalizedRel r b.val c.val) (c.val y) (Fin.last _)).1 hn.ge (b.val x)
    have hh:normalizedRel r b.val c.val (.inr (c.val y)) (.inl (b.val x)):=by simpa [normalizedRel,relabel] using h
    have HH:=H hh
    have Hx:=(b.val x).isLt
    exact (not_le_of_gt Hx) HH

theorem global_mean_equal_no_cross (D:B→Prop) (r:Sum B C→Sum B C→Prop)
    (hord:∀x y,D x → ¬D y → r (.inl x) (.inl y))
    (hn:∀x y,¬r (.inl x) (.inr y) ∧ ¬r (.inr y) (.inl x)):
    Fintype.card C*Fintype.card (Orders r (Fintype.card B+Fintype.card C))=
      (Fintype.card B+1)*∑q:Orders r (Fintype.card B+Fintype.card C),globalJ D r q := by
  have H: (Fintype.card C:ℚ)*(Fintype.card (Orders r (Fintype.card B+Fintype.card C)):ℚ)=
      (Fintype.card B+1:ℚ)*∑q:Orders r (Fintype.card B+Fintype.card C),(globalJ D r q:ℚ):=by
    rw [global_count_sum D r hord,global_moment_sum D r hord (fun x=>(x:ℚ))]
    simp_rw [Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro b _
    apply Finset.sum_congr rfl
    intro c _
    rw [←Finset.mul_sum]
    exact_mod_cast fiber_mean_equal_no_caps (boundaryRank D b.val) _ _ (normalized_no_caps r b c hn)
  exact_mod_cast H

theorem global_mean_strict_cross (D:B→Prop) (r:Sum B C→Sum B C→Prop)
    (hM:0<Fintype.card B)
    (hord:∀x y,D x → ¬D y → r (.inl x) (.inl y))
    (hcL:∀x y,r (.inl x) (.inr y)→D x)
    (hcU:∀x y,r (.inr y) (.inl x)→¬D x)
    (hb:Nonempty (Orders (rB r) (Fintype.card B))) (hc:Nonempty (Orders (rC r) (Fintype.card C)))
    (hx:∃x y,r (.inl x) (.inr y)∨r (.inr y) (.inl x)):
    Fintype.card C*Fintype.card (Orders r (Fintype.card B+Fintype.card C))<
      (Fintype.card B+1)*∑q:Orders r (Fintype.card B+Fintype.card C),globalJ D r q := by
  classical
  have H: (Fintype.card C:ℚ)*(Fintype.card (Orders r (Fintype.card B+Fintype.card C)):ℚ)<
      (Fintype.card B+1:ℚ)*∑q:Orders r (Fintype.card B+Fintype.card C),(globalJ D r q:ℚ):=by
    rw [global_count_sum D r hord,global_moment_sum D r hord (fun x=>(x:ℚ))]
    simp_rw [Finset.mul_sum]
    apply Finset.sum_lt_sum_of_nonempty (Finset.univ_nonempty_iff.mpr hb)
    intro b _
    apply Finset.sum_lt_sum_of_nonempty (Finset.univ_nonempty_iff.mpr hc)
    intro c _
    rw [←Finset.mul_sum]
    exact_mod_cast fiber_mean_strict hM _ _ _ (normalized_caps D r b c hord hcL hcU) (normalized_nontrivial_caps r b c hx)
  exact_mod_cast H

theorem global_lower_equality_iff (D:B→Prop) (r:Sum B C→Sum B C→Prop)
    (hM:0<Fintype.card B)
    (hord:∀x y,D x → ¬D y → r (.inl x) (.inl y))
    (hcL:∀x y,r (.inl x) (.inr y)→D x)
    (hcU:∀x y,r (.inr y) (.inl x)→¬D x)
    (hb:Nonempty (Orders (rB r) (Fintype.card B))) (hc:Nonempty (Orders (rC r) (Fintype.card C))):
    Fintype.card C*Fintype.card (Orders r (Fintype.card B+Fintype.card C))=
      (Fintype.card B+1)*∑q:Orders r (Fintype.card B+Fintype.card C),globalJ D r q ↔
      ∀x y,¬r (.inl x) (.inr y) ∧ ¬r (.inr y) (.inl x) := by
  constructor
  · intro h
    by_contra hneg
    push Not at hneg
    obtain ⟨x,y,H⟩:=hneg
    have hc':∃x y,r (.inl x) (.inr y)∨r (.inr y) (.inl x):=by
      refine ⟨x,y,?_⟩
      by_cases hr:r (.inl x) (.inr y)
      · exact Or.inl hr
      · exact Or.inr (H hr)
    exact (global_mean_strict_cross D r hM hord hcL hcU hb hc hc').ne h
  · exact global_mean_equal_no_cross D r hord

end ChanPakShuffle
#print axioms ChanPakShuffle.no_caps
#print axioms ChanPakShuffle.fiber_mean_equal_no_caps
#print axioms ChanPakShuffle.normalized_no_caps
#print axioms ChanPakShuffle.normalized_nontrivial_caps
#print axioms ChanPakShuffle.global_mean_equal_no_cross
#print axioms ChanPakShuffle.global_mean_strict_cross
#print axioms ChanPakShuffle.global_lower_equality_iff
