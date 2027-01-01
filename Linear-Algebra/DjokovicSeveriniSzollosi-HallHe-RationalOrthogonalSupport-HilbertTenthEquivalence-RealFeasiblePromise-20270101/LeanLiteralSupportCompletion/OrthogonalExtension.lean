import DenseRotations
import Mathlib.LinearAlgebra.Matrix.NonsingularInverse
open scoped BigOperators
open Finset Matrix
namespace RationalSupport
noncomputable section
set_option linter.unusedSectionVars false
variable {K I:Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K] [Fintype I] [DecidableEq I]
def reflect (w x:I→K) : I→K := x-(2*dot x w/dot w w)•w
theorem reflect_dot (w:I→K) (hw:w≠0) : OrthoMap (reflect w) := by
  intro x y
  have hn := (dot_self_zero w).not.2 hw
  unfold reflect dot
  simp only [sub_dotProduct,dotProduct_sub,smul_dotProduct,dotProduct_smul,smul_eq_mul]
  rw [dotProduct_comm w y]
  unfold dot at hn
  field_simp
  ring
theorem reflect_involutive (w:I→K) (hw:w≠0) : Function.Involutive (reflect w) := by
  intro x
  have hn := (dot_self_zero w).not.2 hw
  have h : dot (reflect w x) w = -dot x w := by
    unfold reflect dot
    simp only [sub_dotProduct,smul_dotProduct,smul_eq_mul]
    unfold dot at hn
    field_simp
    ring
  unfold reflect at ⊢
  have he : dot (x - (2*dot x w/dot w w)•w) w=-dot x w := h
  rw [he]
  funext i
  simp only [Pi.sub_apply,Pi.smul_apply,smul_eq_mul]
  ring
theorem reflect_fixed (w x:I→K) (h:dot x w=0) : reflect w x=x := by simp [reflect,h]
theorem dot_e_e (i j:I) : dot (e i:I→K) (e j)=if i=j then 1 else 0 := by
  rw [dot_e_right]
  by_cases H:i=j
  · subst j; simp [e]
  · simp [e,H,Ne.symm H]
theorem unit_to_axis (v:I→K) (i:I) (hv:dot v v=1) :
    ∃ f:(I→K)→I→K, OrthoMap f ∧ Function.Involutive f ∧ f v=e i ∧
      ∀ j, j≠i → dot v (e j)=0 → f (e j)=e j := by
  by_cases H:v=e i
  · exact ⟨id,fun _ _=>rfl,fun _=>rfl,H,fun _ _ _=>rfl⟩
  · let w := v-e i
    have hw : w≠0 := sub_ne_zero.2 H
    have hww : dot w w=2*(1-v i) := by
      dsimp [w]
      unfold dot at *
      simp only [sub_dotProduct,dotProduct_sub]
      rw [hv,dotProduct_comm (e i) v,show v ⬝ᵥ e i=v i from dot_e_right v i,
        show (e i:I→K) ⬝ᵥ e i=1 by simpa using (dot_e_e (K:=K) i i)]
      ring
    have hvw : dot v w=1-v i := by
      dsimp[w]
      unfold dot at *
      rw [dotProduct_sub,hv,show v ⬝ᵥ e i=v i from dot_e_right v i]
    have hn : dot w w≠0 := (dot_self_zero w).not.2 hw
    have he : 2*dot v w/dot w w=1 := by rw [hvw,←hww,div_self hn]
    refine ⟨reflect w,reflect_dot w hw,reflect_involutive w hw,?_,?_⟩
    · simp [reflect,he,w]
    · intro j hj hvj
      apply reflect_fixed
      dsimp [w]
      unfold dot at *
      rw [dotProduct_sub,dotProduct_comm (e j) v,hvj,show (e j:I→K) ⬝ᵥ e i=0 by simpa [hj] using (dot_e_e (K:=K) j i)]
      ring
def NamedOrthonormal (S:Finset I) (v:I→I→K) : Prop :=
  ∀ i∈S,∀ j∈S,dot (v i) (v j)=if i=j then 1 else 0
theorem align_named (S:Finset I) (v:I→I→K) (hv:NamedOrthonormal S v) :
    ∃ f g:(I→K)→I→K, OrthoMap f ∧ OrthoMap g ∧
      Function.LeftInverse g f ∧ Function.RightInverse g f ∧
      ∀ i∈S,f (v i)=e i := by
  classical
  induction S using Finset.induction_on with
  | empty =>
    exact ⟨id,id,fun _ _=>rfl,fun _ _=>rfl,fun _=>rfl,fun _=>rfl,by simp⟩
  | @insert i S hi ih =>
    have hvS : NamedOrthonormal S v := fun a ha b hb=>hv a (mem_insert_of_mem ha) b (mem_insert_of_mem hb)
    obtain ⟨f,g,hf,hg,hgf,hfg,haxis⟩ := ih hvS
    have hu : dot (f (v i)) (f (v i))=1 := by rw [hf]; simpa using hv i (mem_insert_self _ _) i (mem_insert_self _ _)
    obtain ⟨r,hr,hrr,hri,hfix⟩ := unit_to_axis (f (v i)) i hu
    refine ⟨r∘f,g∘r,?_,?_,?_,?_,?_⟩
    · intro x y; exact (hr (f x) (f y)).trans (hf x y)
    · intro x y; exact (hg (r x) (r y)).trans (hr x y)
    · intro x; change g (r (r (f x)))=x; rw [hrr,hgf]
    · intro x; change r (f (g (r x)))=x; rw [hfg,hrr]
    · intro j hj
      rcases mem_insert.1 hj with H|H
      · subst j; exact hri
      · change r (f (v j))=e j
        rw [haxis j H]
        apply hfix j (by intro he; exact hi (he ▸ H))
        rw [←haxis j H,hf]
        have hne : i≠j := by intro he; exact hi (he.symm ▸ H)
        simpa [hne] using hv i (mem_insert_self _ _) j (mem_insert_of_mem H)
theorem extend_orthonormal (S:Finset I) (v:I→I→K) (hv:NamedOrthonormal S v) :
    ∃ B:I→I→K, NamedOrthonormal univ B ∧ ∀ i∈S,B i=v i := by
  obtain ⟨f,g,hf,hg,hgf,hfg,haxis⟩ := align_named S v hv
  refine ⟨fun i=>g (e i),?_,?_⟩
  · intro i hi j hj
    rw [hg,dot_e_e]
  · intro i hi
    change g (e i)=v i
    rw [←haxis i hi,hgf]
end
end RationalSupport

#print axioms RationalSupport.reflect
#print axioms RationalSupport.reflect_dot
#print axioms RationalSupport.reflect_involutive
#print axioms RationalSupport.reflect_fixed
#print axioms RationalSupport.dot_e_e
#print axioms RationalSupport.unit_to_axis
#print axioms RationalSupport.NamedOrthonormal
#print axioms RationalSupport.align_named
#print axioms RationalSupport.extend_orthonormal
