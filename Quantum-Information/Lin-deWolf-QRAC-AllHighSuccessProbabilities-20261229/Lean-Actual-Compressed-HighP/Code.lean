import Blocks
namespace QRAC
open Matrix
open scoped MatrixOrder ComplexOrder BigOperators
variable {n m I : Type*} [Fintype n] [Fintype m] [DecidableEq n] [DecidableEq m] [Fintype I] [DecidableEq I]

abbrev Word (I : Type*) := I→Bool

structure Code (n I : Type*) [Fintype n] [DecidableEq n] where
  state : Word I→Density n
  bitPOVM : I→POVM n Bool

noncomputable def bitError (C : Code n I) (x : Word I) (i : I) : ℝ :=
  eventError (C.bitPOVM i) (C.state x) (fun b=>b≠x i)

def SeparateSuccess (C : Code n I) (p : ℝ) : Prop :=
  ∀ x i, bitError C x i≤1-p

noncomputable def wordError (C : Code n I) (Q : POVM n (Word I)) (x : Word I) (i : I) : ℝ :=
  eventError Q (C.state x) (fun y=>y i≠x i)

def Obstruction (C : Code n I) (q : ℝ) : Prop :=
  ∀ Q : POVM n (Word I),∃ x i,q≤wordError C Q x i

noncomputable def mixCode (A : Code n I) (B : Code m I) (w : ℝ) (hw : 0≤w) (hw1 : w≤1) : Code (n⊕m) I where
  state x := mixDensity (A.state x) (B.state x) w hw hw1
  bitPOVM i := blockPOVM (A.bitPOVM i) (B.bitPOVM i)

omit [Fintype I] [DecidableEq I] in theorem mix_separate (A : Code n I) (B : Code m I) (w : ℝ) (hw : 0≤w) (hw1 : w≤1)
    (p₀ p₁ : ℝ) (hA : SeparateSuccess A p₀) (hB : SeparateSuccess B p₁) :
    SeparateSuccess (mixCode A B w hw hw1) (w*p₀+(1-w)*p₁) := by
  intro x i
  unfold bitError mixCode
  dsimp
  rw [block_event_error]
  have ha := mul_le_mul_of_nonneg_left (hA x i) hw
  have hb := mul_le_mul_of_nonneg_left (hB x i) (sub_nonneg.mpr hw1)
  unfold bitError at ha hb
  linarith

theorem mix_obstruction (A : Code n I) (B : Code m I) (w : ℝ) (hw : 0≤w) (hw1 : w≤1)
    (q : ℝ) (hA : Obstruction A q) : Obstruction (mixCode A B w hw hw1) (w*q) := by
  intro Q
  obtain ⟨x,i,he⟩:=hA (leftPOVM Q)
  refine ⟨x,i,?_⟩
  unfold wordError mixCode at *
  dsimp
  rw [mix_event_error]
  have ha:=mul_le_mul_of_nonneg_left he hw
  have hb:=mul_nonneg (sub_nonneg.mpr hw1)
    (eventError_nonneg (rightPOVM Q) (B.state x) (fun y=>y i≠x i))
  linarith

theorem strict_refutation_of_mixture (A : Code n I) (B : Code m I) (p q p₁ : ℝ)
    (hp : 3/4<p) (hp₁ : p<p₁) (hA : SeparateSuccess A (3/4)) (hB : SeparateSuccess B p₁)
    (hOb : Obstruction A q) (hGap : (p₁-p)/(p₁-3/4)*q>2*p*(1-p)) :
    ∃ C : Code (n⊕m) I,SeparateSuccess C p ∧
      ∀ Q : POVM (n⊕m) (Word I),∃ x i,wordError C Q x i>2*p*(1-p) := by
  let w:=(p₁-p)/(p₁-3/4)
  have hw : 0≤w := div_nonneg (by linarith) (by linarith)
  have hw1 : w≤1 := (div_le_one (by linarith : 0<p₁-3/4)).2 (by linarith)
  have hwd : w*(p₁-3/4)=p₁-p := div_mul_cancel₀ _ (by linarith)
  have he : w*(3/4)+(1-w)*p₁=p := by
    calc
      _ = p₁-w*(p₁-3/4) := by ring
      _ = p := by rw [hwd]; ring
  let C:=mixCode A B w hw hw1
  refine ⟨C,?_,?_⟩
  · have hh:=mix_separate A B w hw hw1 (3/4) p₁ hA hB
    rwa [he] at hh
  · intro Q
    obtain ⟨x,i,hi⟩:=mix_obstruction A B w hw hw1 q hOb Q
    exact ⟨x,i,hGap.trans_le hi⟩

end QRAC

#print axioms QRAC.Word
#print axioms QRAC.Code
#print axioms QRAC.bitError
#print axioms QRAC.SeparateSuccess
#print axioms QRAC.wordError
#print axioms QRAC.Obstruction
#print axioms QRAC.mixCode
#print axioms QRAC.mix_separate
#print axioms QRAC.mix_obstruction
#print axioms QRAC.strict_refutation_of_mixture
