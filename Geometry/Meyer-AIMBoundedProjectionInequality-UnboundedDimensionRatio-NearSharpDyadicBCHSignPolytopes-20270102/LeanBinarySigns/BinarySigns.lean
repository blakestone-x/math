import Mathlib.FieldTheory.Finite.Trace
import Mathlib.Data.ZMod.Basic
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Tactic

noncomputable section
open scoped BigOperators
namespace MeyerSign

def bitSign (b : ZMod 2) : ℝ := if b=0 then 1 else -1

theorem bitSign_zero : bitSign 0=1:=by simp [bitSign]
theorem bitSign_one : bitSign 1=-1:=by simp [bitSign]
theorem bitSign_sq (b : ZMod 2) : bitSign b^2=1 := by fin_cases b <;> norm_num [bitSign]
theorem zmod_two_cases (b : ZMod 2) : b=0 ∨ b=1 := by fin_cases b <;> first | exact Or.inl rfl | exact Or.inr rfl

theorem bitSign_add (b c : ZMod 2) : bitSign (b+c)=bitSign b*bitSign c := by
  rcases zmod_two_cases b with rfl|rfl <;> rcases zmod_two_cases c with rfl|rfl <;>
    simp [bitSign,show (1+1:ZMod 2)=0 by decide]

theorem bitSign_ne_zero (b : ZMod 2) : bitSign b≠0 := by unfold bitSign; split <;> norm_num

theorem bitSign_sum {ι : Type*} (s : Finset ι) (f : ι→ZMod 2) :
    bitSign (∑ i∈s,f i)=∏ i∈s,bitSign (f i) := by
  classical
  induction s using Finset.induction_on with
  | empty=>simp [bitSign_zero]
  | @insert i s hi ih=>rw [Finset.sum_insert hi,Finset.prod_insert hi,bitSign_add,ih]

variable (F : Type*) [Field F] [Fintype F] [CharP F 2] [Algebra (ZMod 2) F]

abbrev Param := F × F × ZMod 2

def exponent (p : Param F) (x : F) : ZMod 2 :=
    Algebra.trace (ZMod 2) F (p.1*x+p.2.1*x^3)+p.2.2

def sign (p : Param F) (x : F) : ℝ := bitSign (exponent F p x)

omit [CharP F 2] in
theorem trace_separate (x : F) (hx:x≠0) :
    ∃ a : F,Algebra.trace (ZMod 2) F (a*x)=1 := by
  have hn := (traceForm_nondegenerate (ZMod 2) F).1 x
  by_contra! h
  apply hx
  apply hn
  intro a
  rw [Algebra.traceForm_apply,mul_comm]
  have hh:=h a
  rcases zmod_two_cases (Algebra.trace (ZMod 2) F (a*x)) with htr|htr
  · exact htr
  · exact False.elim (hh htr)

omit [Fintype F] [CharP F 2] in
theorem sign_sq (p : Param F) (x : F) : sign F p x^2=1:=bitSign_sq _

omit [Fintype F] [CharP F 2] in
theorem exponent_add (p q : Param F) (x : F) :
    exponent F (p+q) x=exponent F p x+exponent F q x := by
  simp only [exponent,Prod.fst_add,Prod.snd_add,add_mul]
  rw [show (p.1*x+q.1*x)+(p.2.1*x^3+q.2.1*x^3)=
    (p.1*x+p.2.1*x^3)+(q.1*x+q.2.1*x^3) by ring,map_add]
  ring

omit [Fintype F] [CharP F 2] in
theorem sign_add (p q : Param F) (x : F) :
    sign F (p+q) x=sign F p x*sign F q x := by unfold sign; rw [exponent_add,bitSign_add]

omit [Fintype F] [CharP F 2] in
theorem sum_exponent (p : Param F) (T : Finset F) :
    (∑ x∈T,exponent F p x) =
    Algebra.trace (ZMod 2) F (p.1*(∑ x∈T,x)+p.2.1*(∑ x∈T,x^3))+
      (T.card:ZMod 2)*p.2.2 := by
  unfold exponent
  rw [Finset.sum_add_distrib,← map_sum,Finset.sum_add_distrib,← Finset.mul_sum,← Finset.mul_sum]
  simp [nsmul_eq_mul]

omit [CharP F 2] in
theorem sum_product_cancel (T : Finset F)
    (h: (T.card:ZMod 2)≠0 ∨ (∑ x∈T,x)≠0 ∨ (∑ x∈T,x^3)≠0) :
    (∑ p:Param F,∏ x∈T,sign F p x)=0 := by
  classical
  have hshift : ∃ q : Param F,(∑ x∈T,exponent F q x)=1 := by
    rcases h with h|h|h
    · refine ⟨(0,0,1),?_⟩
      rw [sum_exponent]
      have he : (T.card:ZMod 2)=1 := by
        exact (zmod_two_cases (T.card:ZMod 2)).resolve_left h
      simp [he]
    · obtain ⟨a,ha⟩:=trace_separate F _ h
      exact ⟨(a,0,0),by simpa [sum_exponent] using ha⟩
    · obtain ⟨b,hb⟩:=trace_separate F _ h
      exact ⟨(0,b,0),by simpa [sum_exponent] using hb⟩
  obtain ⟨q,hq⟩:=hshift
  have hneg (p : Param F) : (∏ x∈T,sign F (p+q) x)= -(∏ x∈T,sign F p x) := by
    simp_rw [sign_add,Finset.prod_mul_distrib]
    have hh : (∏ x∈T,sign F q x)= -1 := by
      unfold sign
      rw [← bitSign_sum,hq,bitSign_one]
    rw [hh]
    ring
  have he : (∑ p:Param F,∏ x∈T,sign F (p+q) x)=∑ p:Param F,∏ x∈T,sign F p x := by
    exact Fintype.sum_equiv (Equiv.addRight q) _ _ (fun _=>rfl)
  simp_rw [hneg,Finset.sum_neg_distrib] at he
  linarith

omit [Fintype F] [Algebra (ZMod 2) F] in
theorem char2_add_self (x : F) : x+x=0 := by
  rw [← two_mul,show (2:F)=0 from CharP.cast_eq_zero F 2,zero_mul]

omit [Fintype F] [Algebra (ZMod 2) F] in
theorem cube_four (x y z : F) :
    x^3+y^3+z^3+(x+y+z)^3=(x+y)*(x+z)*(y+z) := by
  have h2:(2:F)=0:=CharP.cast_eq_zero F 2
  have h3:(3:F)=1:=by calc
    (3:F)=2+1:=by norm_num
    _=1:=by rw [h2,zero_add]
  have h6:(6:F)=0:=by calc
    (6:F)=2*3:=by norm_num
    _=0:=by rw [h2,zero_mul]
  ring_nf
  simp [h2,h3,h6]

omit [Fintype F] [Algebra (ZMod 2) F] in
theorem four_nonzero_syndrome (T : Finset F) (hT:T.Nonempty) (hc:T.card≤4) :
    (T.card:ZMod 2)≠0 ∨ (∑ x∈T,x)≠0 ∨ (∑ x∈T,x^3)≠0 := by
  classical
  have hpos:=Finset.card_pos.mpr hT
  interval_cases h:T.card
  · exact Or.inl (by decide)
  · obtain ⟨x,y,hxy,rfl⟩:=Finset.card_eq_two.mp h
    refine Or.inr (Or.inl ?_)
    rw [Finset.sum_insert (by simpa using hxy),Finset.sum_singleton]
    intro he
    apply hxy
    have hh:=congrArg (fun z:F=>z+y) he
    simpa [add_assoc,char2_add_self] using hh
  · exact Or.inl (by decide)
  · obtain ⟨x,y,z,w,hxy,hxz,hxw,hyz,hyw,hzw,rfl⟩:=Finset.card_eq_four.mp h
    apply Or.inr
    by_cases hs : (∑ t∈({x,y,z,w}:Finset F),t)=0
    · apply Or.inr
      have he : x+y+z+w=0 := by simpa [Finset.sum_insert,Finset.sum_singleton,hxy,hxz,hxw,hyz,hyw,hzw,add_assoc] using hs
      have hw : w=x+y+z := by
        have hh:=congrArg (fun u:F=>u+w) he
        simpa [add_assoc,char2_add_self] using hh.symm
      have hsum : (∑ t∈({x,y,z,w}:Finset F),t^3)=x^3+y^3+z^3+w^3 := by simp [Finset.sum_insert,Finset.sum_singleton,hxy,hxz,hxw,hyz,hyw,hzw,add_assoc]
      rw [hsum,hw,cube_four]
      have hsum_ne (a b : F) (h:a≠b) : a+b≠0 := by
        intro he'
        apply h
        have hh:=congrArg (fun u:F=>u+b) he'
        simpa [add_assoc,char2_add_self] using hh
      exact mul_ne_zero (mul_ne_zero (hsum_ne x y hxy) (hsum_ne x z hxz)) (hsum_ne y z hyz)
    · exact Or.inl hs

theorem fourwise_product_zero (T : Finset F) (hT:T.Nonempty) (hc:T.card≤4) :
    (∑ p:Param F,∏ x∈T,sign F p x)=0 :=
  sum_product_cancel F T (four_nonzero_syndrome F T hT hc)

end MeyerSign

#print axioms MeyerSign.bitSign
#print axioms MeyerSign.bitSign_zero
#print axioms MeyerSign.bitSign_one
#print axioms MeyerSign.bitSign_sq
#print axioms MeyerSign.zmod_two_cases
#print axioms MeyerSign.bitSign_add
#print axioms MeyerSign.bitSign_ne_zero
#print axioms MeyerSign.bitSign_sum
#print axioms MeyerSign.Param
#print axioms MeyerSign.exponent
#print axioms MeyerSign.sign
#print axioms MeyerSign.trace_separate
#print axioms MeyerSign.sign_sq
#print axioms MeyerSign.exponent_add
#print axioms MeyerSign.sign_add
#print axioms MeyerSign.sum_exponent
#print axioms MeyerSign.sum_product_cancel
#print axioms MeyerSign.char2_add_self
#print axioms MeyerSign.cube_four
#print axioms MeyerSign.four_nonzero_syndrome
#print axioms MeyerSign.fourwise_product_zero
