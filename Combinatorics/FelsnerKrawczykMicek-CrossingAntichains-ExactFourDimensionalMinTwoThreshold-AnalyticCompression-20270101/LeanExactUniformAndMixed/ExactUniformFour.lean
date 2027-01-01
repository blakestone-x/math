import ParityCounting
namespace Crossing
open Classical
variable {I:Type*} [Fintype I] {w:ℕ}
def mixedValid (v:I→Fin w→ℤ) (k:Fin w→ℤ) : Prop :=
  ∀ i j,i≠j→(∃ a,v j a<v i a)∧(∃ a,v i a<v j a)∧
    ¬((∃ a,v j a+k a≤v i a)∧(∃ a,v i a+k a≤v j a))
omit [Fintype I] in theorem mixedValid_to_valid4 {v:I→Fin 4→ℤ} (hv:mixedValid v (fun _=>2)) :
    valid (fun i (a:Fin 3)=>v i a.castSucc) (fun i=>v i 3) := by
  intro i j hn
  have H:=hv i j hn
  have hconv {u t:I} (H:∃ a,v t a<v u a) :
      above (fun i (a:Fin 3)=>v i a.castSucc) (fun i=>v i 3) u t := by
    obtain ⟨a,ha⟩:=H
    have Hcase:∀ a:Fin 4,a=0∨a=1∨a=2∨a=3:=by decide
    rcases Hcase a with rfl|rfl|rfl|rfl
    · exact Or.inr ⟨0,ha⟩
    · exact Or.inr ⟨1,ha⟩
    · exact Or.inr ⟨2,ha⟩
    · exact Or.inl ha
  have hbig {u t:I} (H:bigAbove (fun i (a:Fin 3)=>v i a.castSucc) (fun i=>v i 3) u t) :
      ∃ a,v t a+2≤v u a := by
    rcases H with H|⟨a,ha⟩
    · exact ⟨3,H⟩
    · exact ⟨a.castSucc,ha⟩
  exact ⟨hconv H.1,hconv H.2.1,fun ⟨h1,h2⟩=>H.2.2 ⟨hbig h1,hbig h2⟩⟩
theorem four_dimensional_upper {v:I→Fin 4→ℤ} (hv:mixedValid v (fun _=>2)) :
    Fintype.card I≤8 := valid_d3_card (mixedValid_to_valid4 hv)
def binaryProjection (i:Fin 3→Fin 2) (a:Fin 3) : ℤ := i a
def binaryHeight (i:Fin 3→Fin 2) : ℤ := -(∑ a,binaryProjection i a)
theorem binary_valid : valid binaryProjection binaryHeight := by
  intro i j hn
  have H (u t:Fin 3→Fin 2) (hne:u≠t) : above binaryProjection binaryHeight u t := by
    unfold above
    by_contra H
    push Not at H
    have Hle:∀ a,binaryProjection u a≤binaryProjection t a:=H.2
    have hex:∃ a,binaryProjection u a<binaryProjection t a:=by
      by_contra Hbad
      push Not at Hbad
      apply hne
      funext a
      apply Fin.ext
      have H1:=Hle a
      have H2:=Hbad a
      unfold binaryProjection at H1 H2
      omega
    obtain ⟨a,ha⟩:=hex
    have Hlt:∑ a,binaryProjection u a<∑ a,binaryProjection t a:=
      Finset.sum_lt_sum (fun a _=>Hle a) ⟨a,Finset.mem_univ a,ha⟩
    unfold binaryHeight at H
    have H1:=H.1; omega
  refine ⟨H i j hn,H j i hn.symm,?_⟩
  rintro ⟨H1,H2⟩
  have noBig (u t:Fin 3→Fin 2) (a:Fin 3):¬binaryProjection t a+2≤binaryProjection u a:=by
    unfold binaryProjection
    have Hu:=(u a).isLt; have Ht:=(t a).isLt; omega
  rcases H1 with H1|⟨a,ha⟩
  · rcases H2 with H2|⟨a,ha⟩
    · omega
    · exact noBig j i a ha
  · exact noBig i j a ha
def binaryVector (i:Fin 3→Fin 2) (a:Fin 4) : ℤ :=
  if h:a.val<3 then binaryProjection i ⟨a.val,h⟩ else binaryHeight i
theorem binaryVector_valid : mixedValid binaryVector (fun _=>2) := by
  intro i j hn
  have H:=binary_valid i j hn
  have hl (u:Fin 3→Fin 2):binaryVector u 3=binaryHeight u:=by simp [binaryVector]
  have hp (u:Fin 3→Fin 2) (a:Fin 3):binaryVector u a.castSucc=binaryProjection u a:=by simp [binaryVector,Fin.castSucc,a.isLt]
  have conv {u t:Fin 3→Fin 2} (H:above binaryProjection binaryHeight u t) : ∃ a,binaryVector t a<binaryVector u a:=by
    rcases H with H|⟨a,ha⟩
    · exact ⟨3,by simpa [hl] using H⟩
    · exact ⟨a.castSucc,by simpa only [hp] using ha⟩
  have bigConv {u t:Fin 3→Fin 2} (H:∃ a,binaryVector t a+2≤binaryVector u a) : bigAbove binaryProjection binaryHeight u t:=by
    obtain ⟨a,ha⟩:=H
    by_cases h:a.val<3
    · exact Or.inr ⟨⟨a.val,h⟩,by simpa [binaryVector,h] using ha⟩
    · exact Or.inl (by simpa [binaryVector,h] using ha)
  exact ⟨conv H.1,conv H.2.1,fun ⟨h1,h2⟩=>H.2.2 ⟨bigConv h1,bigConv h2⟩⟩
theorem binaryVector_card : Fintype.card (Fin 3→Fin 2)=8 := by decide
theorem exact_four_dimensional_two :
    (∀ (I:Type*) [Fintype I] (v:I→Fin 4→ℤ),mixedValid v (fun _=>2)→Fintype.card I≤8) ∧
    (∃ v:(Fin 3→Fin 2)→Fin 4→ℤ,mixedValid v (fun _=>2)∧Fintype.card (Fin 3→Fin 2)=8) := by
  exact ⟨fun _ _ _ hv=>four_dimensional_upper hv,⟨binaryVector,binaryVector_valid,binaryVector_card⟩⟩
end Crossing

#print axioms Crossing.mixedValid
#print axioms Crossing.mixedValid_to_valid4
#print axioms Crossing.four_dimensional_upper
#print axioms Crossing.binaryProjection
#print axioms Crossing.binaryHeight
#print axioms Crossing.binary_valid
#print axioms Crossing.binaryVector
#print axioms Crossing.binaryVector_valid
#print axioms Crossing.binaryVector_card
#print axioms Crossing.exact_four_dimensional_two
