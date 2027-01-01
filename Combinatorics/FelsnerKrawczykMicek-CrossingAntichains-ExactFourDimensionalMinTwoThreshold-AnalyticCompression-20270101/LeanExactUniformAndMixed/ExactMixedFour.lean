import MixedDoubleCount
namespace Crossing
open Classical
variable {I:Type*} [Fintype I]
def minTwoThreshold (k:Fin 3→ℕ) : Fin 4→ℤ := Fin.cases 2 (fun a=>k a)
def minTwoVector (p:I→Fin 3→ℤ) (h:I→ℤ) (i:I) : Fin 4→ℤ := Fin.cases (h i) (p i)
omit [Fintype I] in theorem mixedPH_iff_mixedValid {p:I→Fin 3→ℤ} {h:I→ℤ} {k:Fin 3→ℕ} :
    mixedPH p h k↔mixedValid (minTwoVector p h) (minTwoThreshold k) := by
  have h1 (i j:I):above p h i j↔∃ a,minTwoVector p h j a<minTwoVector p h i a:=by
    constructor
    · rintro (H|⟨a,H⟩)
      · exact ⟨0,H⟩
      · exact ⟨a.succ,H⟩
    · rintro ⟨a,H⟩
      refine Fin.cases ?_ (fun b=>?_) a H
      · intro H; exact Or.inl H
      · intro H; exact Or.inr ⟨b,H⟩
  have h2 (i j:I):(h j+2≤h i∨∃ a,p j a+k a≤p i a)↔∃ a,minTwoVector p h j a+minTwoThreshold k a≤minTwoVector p h i a:=by
    constructor
    · rintro (H|⟨a,H⟩)
      · exact ⟨0,H⟩
      · exact ⟨a.succ,H⟩
    · rintro ⟨a,H⟩
      refine Fin.cases ?_ (fun b=>?_) a H
      · intro H; exact Or.inl H
      · intro H; exact Or.inr ⟨b,H⟩
  unfold mixedPH mixedValid
  simp_rw [h1,h2]
theorem minTwo_upper (k:Fin 3→ℕ) (hk:∀ a,2≤k a) (v:I→Fin 4→ℤ)
    (hv:mixedValid v (minTwoThreshold k)) : Fintype.card I≤∏ a,k a := by
  letI : ∀ a,NeZero (k a):=fun a=>⟨by have H:=hk a; omega⟩
  let p:=fun i (a:Fin 3)=>v i a.succ
  let h:=fun i=>v i 0
  have H:minTwoVector p h=v:=by
    funext i a
    refine Fin.cases ?_ (fun b=>?_) a
    · rfl
    · rfl
  apply mixedPH_card k hk
  rw [mixedPH_iff_mixedValid,H]
  exact hv
omit [Fintype I] in theorem rank_constant_box_mixed {p:I→Fin 3→ℤ} {k:Fin 3→ℕ} (hinj:Function.Injective p)
    (hp:∀ i a,0≤p i a∧p i a<k a) :
    mixedPH p (fun i=>-(∑ a,p i a)) k := by
  intro i j hn
  have hAbove (u t:I) (hne:u≠t):above p (fun i=>-(∑ a,p i a)) u t := by
    unfold above
    by_contra H
    push Not at H
    have hle:=H.2
    have hex:∃ a,p u a<p t a:=by
      by_contra hbad
      push Not at hbad
      exact hne (hinj (funext (fun a=>le_antisymm (hle a) (hbad a))))
    obtain ⟨a,ha⟩:=hex
    have Hlt:∑ a,p u a<∑ a,p t a:=Finset.sum_lt_sum (fun a _=>hle a) ⟨a,Finset.mem_univ a,ha⟩
    have H1:=H.1
    omega
  refine ⟨hAbove i j hn,hAbove j i hn.symm,?_⟩
  rintro ⟨H1,H2⟩
  have hno (u t:I) (a:Fin 3):¬p t a+k a≤p u a:=by
    have H1:0≤p t a:=(hp t a).1
    have H2:p u a<k a:=(hp u a).2
    omega
  rcases H1 with H1|⟨a,ha⟩
  · rcases H2 with H2|⟨a,ha⟩
    · omega
    · exact hno j i a ha
  · exact hno i j a ha
def boxProjection (k:Fin 3→ℕ) (i:∀ a:Fin 3,Fin (k a)) (a:Fin 3) : ℤ := i a
theorem mixed_box_valid (k:Fin 3→ℕ) :
    mixedValid (minTwoVector (boxProjection k) (fun i=>-(∑ a,boxProjection k i a))) (minTwoThreshold k) := by
  apply mixedPH_iff_mixedValid.mp
  apply rank_constant_box_mixed
  · intro i j H
    funext a
    apply Fin.ext
    have Ha:=congrFun H a
    unfold boxProjection at Ha
    exact_mod_cast Ha
  · intro i a
    unfold boxProjection
    exact ⟨by positivity,by exact_mod_cast (i a).isLt⟩
theorem mixed_box_card (k:Fin 3→ℕ) : Fintype.card (∀ a:Fin 3,Fin (k a))=∏ a,k a := by
  simp [Fintype.card_pi]
theorem exact_minimum_two_mixed (k:Fin 3→ℕ) (hk:∀ a,2≤k a) :
    (∀ (I:Type*) [Fintype I] (v:I→Fin 4→ℤ),mixedValid v (minTwoThreshold k)→Fintype.card I≤∏ a,k a) ∧
    (∃ v:(∀ a:Fin 3,Fin (k a))→Fin 4→ℤ,mixedValid v (minTwoThreshold k)∧Fintype.card (∀ a:Fin 3,Fin (k a))=∏ a,k a) := by
  exact ⟨fun _ _ v hv=>minTwo_upper k hk v hv,⟨_,mixed_box_valid k,mixed_box_card k⟩⟩
end Crossing

#print axioms Crossing.minTwoThreshold
#print axioms Crossing.minTwoVector
#print axioms Crossing.mixedPH_iff_mixedValid
#print axioms Crossing.minTwo_upper
#print axioms Crossing.rank_constant_box_mixed
#print axioms Crossing.boxProjection
#print axioms Crossing.mixed_box_valid
#print axioms Crossing.mixed_box_card
#print axioms Crossing.exact_minimum_two_mixed
