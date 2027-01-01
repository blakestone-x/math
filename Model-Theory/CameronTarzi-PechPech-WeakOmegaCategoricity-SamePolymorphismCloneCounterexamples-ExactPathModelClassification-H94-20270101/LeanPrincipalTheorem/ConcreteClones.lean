import PrincipalTheorem
namespace H94
open Classical FirstOrder
noncomputable section
theorem realize_sentence_bridge {X:Type*} (A:RelGraph X) (φ:PathLanguage.Sentence) :
    realizeGraph A φ (fun i=>Fin.elim0 i) ↔ @Language.Sentence.Realize PathLanguage X (pathStructure A) φ := by
  unfold realizeGraph Language.Sentence.Realize Language.Formula.Realize
  have h1 : (Empty.elim : Empty→X)=default := Subsingleton.elim _ _
  have h2 : ((fun i:Fin 0=>Fin.elim0 i) : Fin 0→X)=default := Subsingleton.elim _ _
  rw [h1,h2]
theorem theoryEq_iff_mathlib {X Y:Type*} (A:RelGraph X) (B:RelGraph Y) :
    TheoryEq A B ↔ @Language.ElementarilyEquivalent PathLanguage X Y (pathStructure A) (pathStructure B) := by
  constructor
  · intro h
    unfold Language.ElementarilyEquivalent
    ext φ
    exact (realize_sentence_bridge A φ).symm.trans ((h φ).trans (realize_sentence_bridge B φ))
  · intro h φ
    exact (realize_sentence_bridge A φ).trans ((Set.ext_iff.mp h φ).trans (realize_sentence_bridge B φ).symm)
theorem B_B0_same_completeTheory :
    @Language.ElementarilyEquivalent PathLanguage (Domain true) (Domain false) (pathStructure B) (pathStructure B0) :=
  (theoryEq_iff_mathlib B B0).mp B_B0_elementarily_equivalent
theorem unary_poly_iff {X:Type*} (A:RelGraph X) (f:X→X) :
    Poly A 1 (fun xs=>f (xs 0)) ↔ IsHom A A f := by
  constructor
  · intro h
    refine ⟨?_,?_⟩
    · intro x y he
      exact h.1 (fun _=>x) (fun _=>y) (fun _=>he)
    · intro x hx
      exact h.2 (fun _=>x) (fun _=>hx)
  · intro h
    exact ⟨fun x y he=>h.1 _ _ (he 0),fun x hx=>h.2 _ (hx 0)⟩
theorem same_endomorphism_monoid :
    {f:Domain true→Domain true | IsHom B B f}={f:Domain true→Domain true | IsHom C C f} := by
  ext f
  exact (unary_poly_iff B f).symm.trans ((B_C_poly_eq (by decide :0<1) (fun xs=>f (xs 0))).trans (unary_poly_iff C f))
def IsAuto {X:Type*} (A:RelGraph X) (f:Equiv.Perm X) : Prop := IsHom A A f ∧ IsHom A A f.symm
theorem same_automorphism_group :
    {f:Equiv.Perm (Domain true)|IsAuto B f}={f:Equiv.Perm (Domain true)|IsAuto C f} := by
  ext f
  change (IsHom B B f ∧ IsHom B B f.symm) ↔ (IsHom C C f ∧ IsHom C C f.symm)
  have h1 := Set.ext_iff.mp same_endomorphism_monoid (f:Domain true→Domain true)
  have h2 := Set.ext_iff.mp same_endomorphism_monoid (f.symm:Domain true→Domain true)
  exact and_congr h1 h2
theorem domain_infinite (t:Bool) : Infinite (Domain t) := by
  apply Infinite.of_injective (fun c:ℕ=>finiteVertex (t:=t) 0 c 0)
  intro a b h
  have H:=congrArg component h
  exact congrArg Prod.snd (Option.some.inj H)
def AutoBinaryInvariant {X:Type*} (A:RelGraph X) (P:X→X→Prop) : Prop :=
  ∀ f:Equiv.Perm X,IsAuto A f→∀ x y,P x y→P (f x) (f y)
theorem auto_invariant_of_end_invariant {X:Type*} {A:RelGraph X} {P:X→X→Prop}
    (h:BinaryInvariant A P) : AutoBinaryInvariant A P :=
  fun f hf x y hxy=>h f hf.1 x y hxy
theorem C_class_infinite_auto_binary_invariants {X:Type*} {A:RelGraph X} (h:HomEquiv A C) :
    ¬Finite {P:X→X→Prop // AutoBinaryInvariant A P} := by
  intro hf
  have H:Function.Injective (fun p:{P:X→X→Prop // BinaryInvariant A P} =>
    (⟨p.val,auto_invariant_of_end_invariant p.property⟩:{P:X→X→Prop // AutoBinaryInvariant A P})) :=
    fun _ _ hp=>Subtype.ext (congrArg (fun q:{P:X→X→Prop // AutoBinaryInvariant A P}=>q.val) hp)
  exact C_class_infinite_binary_invariants h (Finite.of_injective _ H)
end
end H94

#print axioms H94.realize_sentence_bridge
#print axioms H94.theoryEq_iff_mathlib
#print axioms H94.B_B0_same_completeTheory
#print axioms H94.unary_poly_iff
#print axioms H94.same_endomorphism_monoid
#print axioms H94.IsAuto
#print axioms H94.same_automorphism_group
#print axioms H94.domain_infinite
#print axioms H94.AutoBinaryInvariant
#print axioms H94.auto_invariant_of_end_invariant
#print axioms H94.C_class_infinite_auto_binary_invariants
