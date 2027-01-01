import BPS.GroupedTensor
open scoped BigOperators
namespace BPS
variable {ι : Type*} [Fintype ι] [DecidableEq ι]

def normalizedGrouped (a b c : ι→Bool→ℝ) : Prop :=
  ∀i,(∑j,a i j)=1 ∧ (∑j,b i j)=1 ∧ (∑j,c i j)=1

omit [Fintype ι] [DecidableEq ι] in
theorem all_normalized_grouped_factors (a b c : ι→Bool→ℝ) (hn : normalizedGrouped a b c) :
    ∃! p : (ι→ℝ)×(ι→ℝ)×(ι→ℝ), ∀i j,a i j=factor (p.1 i) j ∧ b i j=factor (p.2.1 i) j ∧ c i j=factor (p.2.2 i) j := by
  classical
  let x := fun i=>a i false-a i true
  let y := fun i=>b i false-b i true
  let z := fun i=>c i false-c i true
  have h (v : Bool→ℝ) (hv : ∑ j,v j=1) (j : Bool) :
      v j=factor (v false-v true) j := by cases j <;> simp [factor] at * <;> linarith
  refine ⟨(x,y,z),?_,?_⟩
  · intro i j; exact ⟨h (a i) (hn i).1 j,h (b i) (hn i).2.1 j,h (c i) (hn i).2.2 j⟩
  · intro p hp
    apply Prod.ext
    · funext i
      have h1 := (hp i false).1
      have h2 := (hp i true).1
      unfold x
      simp [factor] at h1 h2
      linarith
    · apply Prod.ext
      · funext i
        have h1 := (hp i false).2.1
        have h2 := (hp i true).2.1
        unfold y
        simp [factor] at h1 h2
        linarith
      · funext i
        have h1 := (hp i false).2.2
        have h2 := (hp i true).2.2
        unfold z
        simp [factor] at h1 h2
        linarith

def CriticalTensors (t : ℝ) := {Q : (ι→Cell)→ℝ //
    ∃ x y z : ι→ℝ,tensorCritical t x y z ∧ ∀ c,Q c=tensorFit x y z c}

noncomputable def actualTensorEquiv (t : ℝ) :
    {p : (ι→ℝ)×(ι→ℝ)×(ι→ℝ) // tensorCritical t p.1 p.2.1 p.2.2} ≃ CriticalTensors (ι:=ι) t := by
  classical
  refine Equiv.ofBijective (fun p=>⟨tensorFit p.1.1 p.1.2.1 p.1.2.2,⟨p.1.1,p.1.2.1,p.1.2.2,p.2,fun _=>rfl⟩⟩) ⟨?_,?_⟩
  · intro a b h
    have H : ∀ c,tensorFit a.1.1 a.1.2.1 a.1.2.2 c=tensorFit b.1.1 b.1.2.1 b.1.2.2 c := by
      have h' := congrArg Subtype.val h
      exact fun c=>congrFun h' c
    have hinj := tensorFit_injective H
    exact Subtype.ext (Prod.ext hinj.1 (Prod.ext hinj.2.1 hinj.2.2))
  · intro Q
    obtain ⟨x,y,z,hc,he⟩ := Q.2
    refine ⟨⟨(x,y,z),hc⟩,?_⟩
    exact Subtype.ext (funext (fun c=>(he c).symm))

theorem exact_distinct_positive_tensor_count (t : ℝ) (ht : 1/2<t) (ht2 : t<2/3) :
    (∀ c : ι→Cell,0<tensorData t c) ∧
    (∑ c : ι→Cell,tensorData t c)=1 ∧
    Nat.card (CriticalTensors (ι:=ι) t)=3^(Fintype.card ι) ∧
    (∀ Q : CriticalTensors (ι:=ι) t,∀c,0<Q.1 c) := by
  refine ⟨fun c=>tensorData_positive (by linarith) (by linarith) c,tensorData_sum t,?_,?_⟩
  · rw [←Nat.card_congr (actualTensorEquiv (ι:=ι) t),tensor_critical_count t ht ht2]
  · intro Q c
    obtain ⟨x,y,z,hc,he⟩ := Q.2
    rw [he c]; exact tensor_critical_positive ht ht2 x y z hc c
end BPS

#print axioms BPS.all_normalized_grouped_factors
#print axioms BPS.exact_distinct_positive_tensor_count
