import Sentences
namespace H94
open Classical FirstOrder
noncomputable section
theorem forest_uniqueOut (t mark:Bool) : UniqueOut (forest t mark) := by
  intro x y z h h'
  have H:edge x y:=h
  have H':edge x z:=h'
  exact vertex_inj (H.1.symm.trans H'.1) (H.2.trans H'.2.symm)
theorem forest_uniqueIn (t mark:Bool) : UniqueIn (forest t mark) := by
  intro x y z h h'
  have H:edge y x:=h
  have H':edge z x:=h'
  exact vertex_inj (H.1.trans H'.1.symm) (by linarith [H.2,H'.2])
theorem forest_acyclic (t mark:Bool) : Acyclic (forest t mark) := by
  intro n hn x h
  have H:coord x=coord x+n:=(walk_edge_component h).2
  omega
theorem C_markedExists : MarkedExists C := ⟨zvertex 0,rfl,rfl⟩
theorem C_markedSuccessor : MarkedSuccessor C := by
  intro x hx
  exact ⟨zvertex (coord x+1),⟨rfl,rfl⟩,⟨hx.2,rfl⟩⟩
theorem C_markedPredecessor : MarkedPredecessor C := by
  intro x hx
  exact ⟨zvertex (coord x-1),⟨rfl,rfl⟩,⟨hx.2.symm,by change coord x=coord x-1+1; ring⟩⟩
theorem C_theory_models_hom_equiv {X:Type*} (A:RelGraph X) (h:TheoryEq C A) :
    HomEquiv A ZPlus := by
  apply marked_acyclic_hom_equiv
  · exact (realize_uniqueOut A).mp ((h uniqueOutSentence).mp ((realize_uniqueOut C).mpr (forest_uniqueOut true true)))
  · exact (realize_uniqueIn A).mp ((h uniqueInSentence).mp ((realize_uniqueIn C).mpr (forest_uniqueIn true true)))
  · intro n hn
    exact (realize_acyclic A n).mp ((h (acyclicSentence n)).mp ((realize_acyclic C n).mpr (forest_acyclic true true n hn)))
  · exact (realize_markedExists A).mp ((h markedExistsSentence).mp ((realize_markedExists C).mpr C_markedExists))
  · exact (realize_markedSuccessor A).mp ((h markedSuccessorSentence).mp ((realize_markedSuccessor C).mpr C_markedSuccessor))
  · exact (realize_markedPredecessor A).mp ((h markedPredecessorSentence).mp ((realize_markedPredecessor C).mpr C_markedPredecessor))

theorem hom_comp {X Y Z:Type*} {A:RelGraph X} {B:RelGraph Y} {D:RelGraph Z}
    {f:X→Y} {g:Y→Z} (hf:IsHom A B f) (hg:IsHom B D g) : IsHom A D (g∘f) :=
  ⟨fun _ _ h=>hg.1 _ _ (hf.1 _ _ h),fun _ h=>hg.2 _ (hf.2 _ h)⟩
theorem homEquiv_symm {X Y:Type*} {A:RelGraph X} {B:RelGraph Y} (h:HomEquiv A B) : HomEquiv B A := ⟨h.2,h.1⟩
theorem homEquiv_trans {X Y Z:Type*} {A:RelGraph X} {B:RelGraph Y} {D:RelGraph Z}
    (h:HomEquiv A B) (h':HomEquiv B D) : HomEquiv A D := by
  obtain ⟨⟨f,hf⟩,⟨g,hg⟩⟩:=h
  obtain ⟨⟨p,hp⟩,⟨q,hq⟩⟩:=h'
  exact ⟨⟨p∘f,hom_comp hf hp⟩,⟨g∘q,hom_comp hq hg⟩⟩
def WeakOmegaCategorical {X:Type} (A:RelGraph X) : Prop :=
  ∀ (Y Z:Type) [Countable Y] [Countable Z] (B:RelGraph Y) (D:RelGraph Z),
    TheoryEq A B→TheoryEq A D→HomEquiv B D
theorem C_weakly_omega_categorical : WeakOmegaCategorical C := by
  intro Y Z hy hz B D hB hD
  exact homEquiv_trans (C_theory_models_hom_equiv B hB) (homEquiv_symm (C_theory_models_hom_equiv D hD))

instance domain_countable (t:Bool) : Countable (Domain t) := by infer_instance
theorem B_not_weakly_omega_categorical : ¬WeakOmegaCategorical B := by
  intro h
  have H:=h (Domain true) (Domain false) B B0 (fun _=>Iff.rfl) B_B0_elementarily_equivalent
  exact no_B_to_B0 H.1

def UnaryInvariant {X:Type*} (A:RelGraph X) (P:X→Prop) : Prop :=
  ∀ f:X→X,IsHom A A f→∀ x,P x→P (f x)
def BinaryInvariant {X:Type*} (A:RelGraph X) (P:X→X→Prop) : Prop :=
  ∀ f:X→X,IsHom A A f→∀ x y,P x y→P (f x) (f y)
theorem starts_invariant {X:Type*} (A:RelGraph X) (n:ℕ) : UnaryInvariant A (startsWalk A n) :=
  fun _ hf _ h=>startsWalk_hom hf h
theorem walk_invariant {X:Type*} (A:RelGraph X) (n:ℕ) : BinaryInvariant A (WalkLen A n) :=
  fun _ hf _ _ h=>walk_hom hf h
theorem forests_infinite_unary_invariants (t mark:Bool) :
    ¬Finite {P:Domain t→Prop // UnaryInvariant (forest t mark) P} := by
  intro hf
  have H:Function.Injective (fun n:ℕ=> (⟨startsWalk (forest t mark) n,starts_invariant (forest t mark) n⟩ :
    {P:Domain t→Prop // UnaryInvariant (forest t mark) P})) :=
    fun _ _ h=>startsWalk_pairwise_distinct t mark (congrArg Subtype.val h)
  letI : Finite ℕ := Finite.of_injective _ H
  exact not_finite ℕ
theorem C_class_infinite_binary_invariants {X:Type*} {A:RelGraph X} (h:HomEquiv A C) :
    ¬Finite {P:X→X→Prop // BinaryInvariant A P} := by
  intro hf
  have hZ := homEquiv_trans h C_hom_ZPlus
  have H:Function.Injective (fun n:ℕ=> (⟨WalkLen A n,walk_invariant A n⟩ :
    {P:X→X→Prop // BinaryInvariant A P})) :=
    fun _ _ h=>infinite_binary_walk_invariants hZ (congrArg Subtype.val h)
  letI : Finite ℕ := Finite.of_injective _ H
  exact not_finite ℕ
theorem C_class_not_finite {X:Type*} {A:RelGraph X} (h:HomEquiv A C) : ¬Finite X :=
  hom_equiv_not_finite (homEquiv_trans h C_hom_ZPlus)
theorem same_clone_opposite_theories :
    (∀ k:ℕ,0<k→∀ f:(Fin k→Domain true)→Domain true,Poly B k f↔Poly C k f) ∧
    ¬WeakOmegaCategorical B ∧ WeakOmegaCategorical C :=
  ⟨fun _ hk f=>B_C_poly_eq hk f,B_not_weakly_omega_categorical,C_weakly_omega_categorical⟩
end
end H94

#print axioms H94.forest_uniqueOut
#print axioms H94.forest_uniqueIn
#print axioms H94.forest_acyclic
#print axioms H94.C_markedExists
#print axioms H94.C_markedSuccessor
#print axioms H94.C_markedPredecessor
#print axioms H94.C_theory_models_hom_equiv
#print axioms H94.hom_comp
#print axioms H94.homEquiv_symm
#print axioms H94.homEquiv_trans
#print axioms H94.WeakOmegaCategorical
#print axioms H94.C_weakly_omega_categorical
#print axioms H94.domain_countable
#print axioms H94.B_not_weakly_omega_categorical
#print axioms H94.UnaryInvariant
#print axioms H94.BinaryInvariant
#print axioms H94.starts_invariant
#print axioms H94.walk_invariant
#print axioms H94.forests_infinite_unary_invariants
#print axioms H94.C_class_infinite_binary_invariants
#print axioms H94.C_class_not_finite
#print axioms H94.same_clone_opposite_theories
