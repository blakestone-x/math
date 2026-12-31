import Hol.Main
import Mathlib.Algebra.Module.ZMod
import Mathlib.LinearAlgebra.Dual.Lemmas
import Mathlib.GroupTheory.Perm.Cycle.Type
namespace HolGeneral
set_option linter.unnecessarySeqFocus false
open HolReal
variable {A : Type*} [AddCommGroup A]

def doubles (A : Type*) [AddCommGroup A] : AddSubgroup A := (nsmulAddMonoidHom 2).range

theorem mem_doubles (a : A) : a∈doubles A ↔ ∃ b : A,2•b=a := Iff.rfl

theorem separates_mod_two (z : A) (hz : z∉doubles A) :
    ∃ f : A→+ZMod 2, f z=1 := by
  let D := doubles A
  let q : A→+(A⧸D) := QuotientAddGroup.mk' D
  letI : Module (ZMod 2) (A⧸D) :=
    QuotientAddGroup.zmodModule (fun x=> (mem_doubles _).2 ⟨x,rfl⟩)
  have hn : q z≠0 := by
    intro h
    apply hz
    have hker : z∈q.ker := h
    change z∈(QuotientAddGroup.mk' D).ker at hker
    rwa [QuotientAddGroup.ker_mk'] at hker
  obtain ⟨l,hl⟩:=Module.Projective.exists_dual_eq_one (ZMod 2) hn
  exact ⟨l.toAddMonoidHom.comp q,hl⟩

def sectionTwo (z : A) (hz : (2:ℕ)•z=0) : ZMod 2→+A where
  toFun t := if t=0 then 0 else z
  map_zero' := by simp
  map_add' x y := by
    rcases zmodTwo_cases x with hx|hx <;> rcases zmodTwo_cases y with hy|hy <;>
      simp [hx,hy,show (1+1:ZMod 2)=0 by decide] <;> simpa [two_nsmul] using hz.symm

theorem sectionTwo_one (z : A) (hz : (2:ℕ)•z=0) : sectionTwo z hz 1=z := by
  simp [sectionTwo]

theorem section_retract (z : A) (hz : (2:ℕ)•z=0) (f : A→+ZMod 2) (hf : f z=1) :
    ∀ t, f (sectionTwo z hz t)=t := by
  intro t
  rcases zmodTwo_cases t with h|h
  · simp [h]
  · simp [h,sectionTwo_one,hf]

def splitTwo (z : A) (hz : (2:ℕ)•z=0) (f : A→+ZMod 2) (hf : f z=1) :
    ZMod 2 × f.ker ≃+ A where
  toFun t := sectionTwo z hz t.1+t.2
  invFun a := (f a,⟨a-sectionTwo z hz (f a),by
    change f (a-sectionTwo z hz (f a))=0
    rw [map_sub,section_retract z hz f hf,sub_self]⟩)
  left_inv t := by
    apply Prod.ext
    · simp only [map_add,section_retract z hz f hf]
      rw [show f t.2=0 from t.2.property,add_zero]
    · apply Subtype.ext
      change sectionTwo z hz t.1+(t.2:A)-sectionTwo z hz (f (sectionTwo z hz t.1+t.2))=t.2
      rw [map_add,section_retract z hz f hf,show f t.2=0 from t.2.property,add_zero]
      abel
  right_inv a := by simp
  map_add' u v := by simp; abel

theorem splitTwo_at_one (z : A) (hz : (2:ℕ)•z=0) (f : A→+ZMod 2) (hf : f z=1) :
    splitTwo z hz f hf (1,0)=z := by simp [splitTwo,sectionTwo_one]

end HolGeneral

#print axioms HolGeneral.doubles
#print axioms HolGeneral.mem_doubles
#print axioms HolGeneral.separates_mod_two
#print axioms HolGeneral.sectionTwo
#print axioms HolGeneral.sectionTwo_one
#print axioms HolGeneral.section_retract
#print axioms HolGeneral.splitTwo
#print axioms HolGeneral.splitTwo_at_one
