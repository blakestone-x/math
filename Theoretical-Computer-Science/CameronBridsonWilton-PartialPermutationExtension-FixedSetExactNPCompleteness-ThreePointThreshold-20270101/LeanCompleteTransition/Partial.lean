import AffineGlobal
import Mathlib.Logic.Equiv.Fintype
import Mathlib.GroupTheory.Perm.Support
import Mathlib.FieldTheory.Finiteness
set_option linter.unusedSectionVars false
namespace Cameron
open Equiv Finset
variable {A:Type*} [Fintype A] [DecidableEq A]
structure PartialPerm (A:Type*) [DecidableEq A] where
  dom : Finset A
  ran : Finset A
  map : {a // a∈dom} ≃ {a // a∈ran}
namespace PartialPerm
def Extends (f:Equiv.Perm A) (p:PartialPerm A) : Prop :=
  ∀ a (ha:a∈p.dom), f a=(p.map ⟨a,ha⟩).val
noncomputable def canonical (p:PartialPerm A) : Equiv.Perm A := p.map.extendSubtype
theorem canonical_extends (p:PartialPerm A) : Extends p.canonical p :=
  fun a ha=>Equiv.extendSubtype_apply_of_mem p.map a ha
def deficit (p:PartialPerm A) : ℕ := p.domᶜ.card
theorem support_difference {p:PartialPerm A} {f g:Equiv.Perm A}
    (hf:Extends f p) (hg:Extends g p) : (g⁻¹*f).support⊆p.domᶜ := by
  intro a ha
  have H := Equiv.Perm.mem_support.mp ha
  apply Finset.mem_compl.mpr
  intro h
  exact H (by rw [Equiv.Perm.mul_apply,hf a h,←hg a h]; simp)
theorem deficit_one_unique {p:PartialPerm A} {f:Equiv.Perm A} (hf:Extends f p) (hp:p.deficit≤1) :
    f=p.canonical := by
  have H : (p.canonical⁻¹*f).support.card≤1 :=
    (Finset.card_le_card (support_difference hf (canonical_extends p))).trans hp
  have H':p.canonical⁻¹*f=1:=Equiv.Perm.card_support_le_one.mp H
  have h:=congrArg (p.canonical * ·) H'
  simpa [mul_assoc] using h
theorem missingPair_exists {p:PartialPerm A} (hp:p.deficit=2) :
    ∃ x y:A,x≠y ∧ p.domᶜ={x,y} := by
  obtain ⟨x,y,hxy,he⟩:=Finset.card_eq_two.mp hp
  exact ⟨x,y,hxy,he⟩
theorem swap_missing_extends {p:PartialPerm A} {x y:A} (h:p.domᶜ={x,y}) :
    Extends (p.canonical*Equiv.swap x y) p := by
  intro a ha
  have han : a∉p.domᶜ := by simp [ha]
  rw [h,Finset.mem_insert,Finset.mem_singleton] at han
  have he:=not_or.mp han
  rw [Equiv.Perm.mul_apply,Equiv.swap_apply_of_ne_of_ne he.1 he.2,canonical_extends p a ha]
theorem swap_eq_of_support {f:Equiv.Perm A} {x y:A} (hxy:x≠y) (h:f.support={x,y}) : f=Equiv.swap x y := by
  have hcard:f.support.card=2:=by rw [h];simp [hxy]
  obtain ⟨a,b,hab,rfl⟩:=Equiv.Perm.card_support_eq_two.mp hcard
  rw [Equiv.Perm.support_swap hab] at h
  have ha:a=x∨a=y:=by
    have H:a∈({x,y}:Finset A):=h ▸ (by simp : a∈({a,b}:Finset A))
    simpa using H
  have hb:b=x∨b=y:=by
    have H:b∈({x,y}:Finset A):=h ▸ (by simp : b∈({a,b}:Finset A))
    simpa using H
  rcases ha with rfl|rfl <;> rcases hb with rfl|rfl
  · contradiction
  · rfl
  · exact Equiv.swap_comm _ _
  · contradiction
theorem deficit_two_exact {p:PartialPerm A} {x y:A} (hxy:x≠y) (hp:p.domᶜ={x,y}) (f:Equiv.Perm A) :
    Extends f p ↔ f=p.canonical ∨ f=p.canonical*Equiv.swap x y := by
  constructor
  · intro hf
    let d:=p.canonical⁻¹*f
    have hsub:d.support⊆p.domᶜ := support_difference hf (canonical_extends p)
    by_cases he:d=1
    · left
      have H:=congrArg (p.canonical * ·) he
      simpa [d,mul_assoc] using H
    · right
      have hcard:d.support.card=2:=by
        have hle:=Finset.card_le_card hsub
        rw [hp,Finset.card_pair hxy] at hle
        exact le_antisymm hle (Equiv.Perm.two_le_card_support_of_ne_one he)
      have hsup:d.support=p.domᶜ := Finset.eq_of_subset_of_card_le hsub (by rw [hp,Finset.card_pair hxy,hcard])
      have hd : d=Equiv.swap x y := swap_eq_of_support hxy (hsup.trans hp)
      have H:=congrArg (p.canonical * ·) hd
      simpa [d,mul_assoc] using H
  · rintro (rfl|rfl)
    · exact canonical_extends p
    · exact swap_missing_extends hp
theorem deficit_two_distinct {p:PartialPerm A} {x y:A} (hxy:x≠y) :
    p.canonical≠p.canonical*Equiv.swap x y := by
  intro h
  have H:=congrArg (p.canonical⁻¹ * ·) h
  have H':(1:Equiv.Perm A)=Equiv.swap x y:=by simpa [←mul_assoc] using H
  exact swap_ne_one _ ⟨x,y,hxy,rfl⟩ H'.symm

def value (p:PartialPerm A) (a:A) : Option A := if ha:a∈p.dom then some (p.map ⟨a,ha⟩).val else none
theorem value_some_iff {p:PartialPerm A} {a b:A} : p.value a=some b ↔ ∃ h:a∈p.dom,(p.map ⟨a,h⟩).val=b := by
  unfold value
  split <;> simp_all
def CompExtends (p q r:PartialPerm A) : Prop := ∀ x y:A, (q.value x).bind p.value=some y → r.value x=some y
theorem choose_bit_injective (g t:Equiv.Perm A) (ht:t.IsSwap) :
    Function.Injective (fun b:ZMod 2=>choose g t (bit b)) := by
  intro b c h
  fin_cases b <;> fin_cases c
  · rfl
  · have he : (1:Equiv.Perm A)=t := by
      have H := congrArg (g⁻¹ * ·) h
      simpa [bit,choose,←mul_assoc] using H
    exact (swap_ne_one _ ht he.symm).elim
  · have he : t=(1:Equiv.Perm A) := by
      have H:=congrArg (g⁻¹ * ·) h
      simpa [bit,choose,←mul_assoc] using H
    exact (swap_ne_one _ ht he).elim
  · rfl
theorem exists_local_encoding (p:PartialPerm A) (hp:p.deficit≤2) (hA:∃ x y:A,x≠y) :
    ∃ t:Equiv.Perm A,t.IsSwap ∧ ∀ f:Equiv.Perm A,
      Extends f p ↔ ∃ b:ZMod 2,(p.deficit≤1 → b=0) ∧ f=choose p.canonical t (bit b) := by
  by_cases h:p.deficit≤1
  · obtain ⟨x,y,hxy⟩:=hA
    refine ⟨Equiv.swap x y,⟨x,y,hxy,rfl⟩,?_⟩
    intro f; constructor
    · intro hf
      exact ⟨0,by simp,by simpa [bit,choose] using deficit_one_unique hf h⟩
    · rintro ⟨b,hb,rfl⟩
      rw [hb h]
      simpa [bit,choose] using canonical_extends p
  · have he:p.deficit=2:=by omega
    obtain ⟨x,y,hxy,hh⟩:=missingPair_exists he
    refine ⟨Equiv.swap x y,⟨x,y,hxy,rfl⟩,?_⟩
    intro f
    rw [deficit_two_exact hxy hh]
    constructor
    · rintro (hf|hf)
      · exact ⟨0,by simp,by simpa [bit,choose] using hf⟩
      · exact ⟨1,fun hn=>False.elim (h hn),by simpa [bit,choose] using hf⟩
    · rintro ⟨b,_,rfl⟩
      fin_cases b
      · left; rfl
      · right; rfl
end PartialPerm
variable {I:Type*} [Fintype I] [DecidableEq I]
def Completion (p:I→PartialPerm A) (f:I→Equiv.Perm A) : Prop :=
  (∀ i,PartialPerm.Extends (f i) (p i)) ∧ ∀ i j k,PartialPerm.CompExtends (p i) (p j) (p k)→f i*f j=f k
def forced (p:I→PartialPerm A) : Set I := {i | (p i).deficit≤1}
def relations (p:I→PartialPerm A) : Set (I×I×I) := {r | PartialPerm.CompExtends (p r.1) (p r.2.1) (p r.2.2)}
noncomputable def completionEncode (p:I→PartialPerm A) (t:I→Equiv.Perm A)
    (ht:∀ i,(t i).IsSwap)
    (he:∀ i f,PartialPerm.Extends f (p i) ↔ ∃ b:ZMod 2,((p i).deficit≤1→b=0) ∧ f=choose (p i).canonical (t i) (bit b)) :
    {x:I→ZMod 2 // Satisfies (fun i=>(p i).canonical) t (forced p) (relations p) x} ≃ {f:I→Equiv.Perm A // Completion p f} := by
  classical
  let F : {x:I→ZMod 2 // Satisfies (fun i=>(p i).canonical) t (forced p) (relations p) x} →
      {f:I→Equiv.Perm A // Completion p f} :=
    fun x=>⟨fun i=>choose (p i).canonical (t i) (bit (x.val i)),⟨
      fun i=>(he i _).mpr ⟨x.val i,fun h=>x.property.1 i h,rfl⟩,
      fun i j k h=>x.property.2 (i,j,k) h⟩⟩
  apply Equiv.ofBijective F
  constructor
  · intro x y h
    apply Subtype.ext
    funext i
    apply PartialPerm.choose_bit_injective _ _ (ht i)
    exact congrArg (fun f=>f.val i) h
  · intro f
    have H : ∀ i,∃ b:ZMod 2,((p i).deficit≤1→b=0) ∧ f.val i=choose (p i).canonical (t i) (bit b) :=
      fun i=>(he i _).mp (f.property.1 i)
    choose x hx0 hx1 using H
    have hx : Satisfies (fun i=>(p i).canonical) t (forced p) (relations p) x := by
      refine ⟨fun i hi=>hx0 i hi,?_⟩
      intro r hr
      simp only
      rw [←hx1 r.1,←hx1 r.2.1,←hx1 r.2.2]
      exact f.property.2 _ _ _ hr
    refine ⟨⟨x,hx⟩,?_⟩
    apply Subtype.ext
    funext i
    exact (hx1 i).symm
theorem full_deficit_two_affine (p:I→PartialPerm A) (hp:∀ i,(p i).deficit≤2) (hA:∃ x y:A,x≠y) :
    ∃ t:I→Equiv.Perm A, (∀ i,(t i).IsSwap) ∧
      Nonempty ({x:I→ZMod 2 // Satisfies (fun i=>(p i).canonical) t (forced p) (relations p) x} ≃ {f:I→Equiv.Perm A // Completion p f}) := by
  classical
  choose t ht he using fun i=>PartialPerm.exists_local_encoding (p i) (hp i) hA
  exact ⟨t,ht,⟨completionEncode p t ht he⟩⟩

theorem deficit_two_count (p:I→PartialPerm A) (hp:∀ i,(p i).deficit≤2) (hA:∃ x y:A,x≠y) :
    Nat.card {f:I→Equiv.Perm A // Completion p f}=0 ∨
    ∃ d:ℕ,Nat.card {f:I→Equiv.Perm A // Completion p f}=2^d := by
  classical
  obtain ⟨t,ht,⟨e⟩⟩:=full_deficit_two_affine p hp hA
  by_cases h : Nonempty {f:I→Equiv.Perm A // Completion p f}
  · obtain ⟨f⟩:=h
    let a:=e.symm f
    let M:= solutionSubmodule (fun i=>(p i).canonical) t ht (forced p) (relations p) a.val a.property
    have E : {f:I→Equiv.Perm A // Completion p f} ≃ M :=
      e.symm.trans (solutionEquiv (fun i=>(p i).canonical) t ht (forced p) (relations p) a.val a.property)
    right
    refine ⟨Module.finrank (ZMod 2) M,?_⟩
    rw [Nat.card_congr E,Module.natCard_eq_pow_finrank (K:=ZMod 2),Nat.card_zmod]
  · left
    haveI : IsEmpty {f:I→Equiv.Perm A // Completion p f}:=not_nonempty_iff.mp h
    exact Nat.card_of_isEmpty

theorem deficit_two_count_all (p:I→PartialPerm A) (hp:∀ i,(p i).deficit≤2) :
    Nat.card {f:I→Equiv.Perm A // Completion p f}=0 ∨
    ∃ d:ℕ,Nat.card {f:I→Equiv.Perm A // Completion p f}=2^d := by
  classical
  by_cases hA:∃ x y:A,x≠y
  · exact deficit_two_count p hp hA
  · haveI : Subsingleton A := ⟨fun x y=>not_ne_iff.mp (fun h=>hA ⟨x,y,h⟩)⟩
    have h1 : Completion p (fun _=>1) := by
      refine ⟨fun i a ha=>Subsingleton.elim _ _,fun i j k hr=>by simp⟩
    haveI : Unique {f:I→Equiv.Perm A // Completion p f} :=
      ⟨⟨fun _=>1,h1⟩,fun f=>Subtype.ext (funext fun _=>Subsingleton.elim _ _)⟩
    right
    exact ⟨0,by simp⟩
end Cameron

#print axioms Cameron.PartialPerm
#print axioms Cameron.PartialPerm.Extends
#print axioms Cameron.PartialPerm.canonical
#print axioms Cameron.PartialPerm.canonical_extends
#print axioms Cameron.PartialPerm.deficit
#print axioms Cameron.PartialPerm.support_difference
#print axioms Cameron.PartialPerm.deficit_one_unique
#print axioms Cameron.PartialPerm.missingPair_exists
#print axioms Cameron.PartialPerm.swap_missing_extends
#print axioms Cameron.PartialPerm.swap_eq_of_support
#print axioms Cameron.PartialPerm.deficit_two_exact
#print axioms Cameron.PartialPerm.deficit_two_distinct
#print axioms Cameron.PartialPerm.value
#print axioms Cameron.PartialPerm.value_some_iff
#print axioms Cameron.PartialPerm.CompExtends
#print axioms Cameron.PartialPerm.choose_bit_injective
#print axioms Cameron.PartialPerm.exists_local_encoding
#print axioms Cameron.Completion
#print axioms Cameron.forced
#print axioms Cameron.relations
#print axioms Cameron.completionEncode
#print axioms Cameron.full_deficit_two_affine
#print axioms Cameron.deficit_two_count
#print axioms Cameron.deficit_two_count_all
