import MaximalClique
namespace TuzaCyclic
variable {S T:Type*}
abbrev Endpoint (S:Type*):=S×Bool
def formalTail (a:S) : Endpoint S := (a,false)
def formalHead (a:S) : Endpoint S := (a,true)
def endpointStep (order:T→Fin 3→S) (x y:Endpoint S) : Prop :=
  ∃ v i,x=formalHead (order v i)∧y=formalTail (order v (i+1))
def endpointSetoid (order:T→Fin 3→S) : Setoid (Endpoint S) where
  r:=Relation.EqvGen (endpointStep order)
  iseqv:=Relation.EqvGen.is_equivalence _
abbrev CanonicalVertex (order:T→Fin 3→S) := Quotient (endpointSetoid order)
def canonicalArc (order:T→Fin 3→S) (a:S) : Arc (CanonicalVertex order) :=
  (Quotient.mk _ (formalTail a),Quotient.mk _ (formalHead a))
theorem canonical_head_tail (order:T→Fin 3→S) (v:T) (i:Fin 3) :
    (canonicalArc order (order v i)).2=(canonicalArc order (order v (i+1))).1 :=
  Quotient.sound (Relation.EqvGen.rel _ _ ⟨v,i,rfl,rfl⟩)
variable {V:Type*}
def endpointMap (host:S→Arc V) (e:Endpoint S) : V :=
  if e.2 then (host e.1).2 else (host e.1).1
theorem endpointMap_respects (order:T→Fin 3→S) (host:S→Arc V)
    (h:∀ v i,(host (order v i)).2=(host (order v (i+1))).1)
    {x y:Endpoint S} (he:Relation.EqvGen (endpointStep order) x y) :
    endpointMap host x=endpointMap host y := by
  induction he with
  | rel x y he=>
    obtain ⟨v,i,rfl,rfl⟩:=he
    exact h v i
  | refl=>rfl
  | symm _ _ _ ih=>exact ih.symm
  | trans _ _ _ _ _ ih₁ ih₂=>exact ih₁.trans ih₂
def vertexMap (order:T→Fin 3→S) (host:S→Arc V)
    (h:∀ v i,(host (order v i)).2=(host (order v (i+1))).1) :
    CanonicalVertex order→V :=
  Quotient.lift (endpointMap host) (fun _ _ he=>endpointMap_respects order host h he)
def mapArc (f:V→T) (e:Arc V) : Arc T := (f e.1,f e.2)
theorem map_canonical_arc (order:T→Fin 3→S) (host:S→Arc V)
    (h:∀ v i,(host (order v i)).2=(host (order v (i+1))).1) (a:S) :
    mapArc (vertexMap order host h) (canonicalArc order a)=host a := by
  rfl
theorem canonical_arc_injective (order:T→Fin 3→S) (host:S→Arc V)
    (h:∀ v i,(host (order v i)).2=(host (order v (i+1))).1) (hi:Function.Injective host) :
    Function.Injective (canonicalArc order) := by
  intro a b e
  apply hi
  rw [←map_canonical_arc order host h a,←map_canonical_arc order host h b,e]
theorem canonical_arc_loopless (order:T→Fin 3→S) (host:S→Arc V)
    (h:∀ v i,(host (order v i)).2=(host (order v (i+1))).1)
    (hn:∀ a,(host a).1≠(host a).2) (a:S) :
    (canonicalArc order a).1≠(canonicalArc order a).2 := by
  intro e
  have hh:=congrArg (vertexMap order host h) e
  exact hn a hh
theorem canonical_no_opposites (order:T→Fin 3→S) (host:S→Arc V)
    (h:∀ v i,(host (order v i)).2=(host (order v (i+1))).1)
    (ho:∀ a b,host a≠(host b).swap) (a b:S) :
    canonicalArc order a≠(canonicalArc order b).swap := by
  intro e
  apply ho a b
  have hh:=congrArg (mapArc (vertexMap order host h)) e
  rw [map_canonical_arc order host h a] at hh
  exact hh.trans (congrArg Prod.swap (map_canonical_arc order host h b))
end TuzaCyclic

#print axioms TuzaCyclic.Endpoint
#print axioms TuzaCyclic.formalTail
#print axioms TuzaCyclic.formalHead
#print axioms TuzaCyclic.endpointStep
#print axioms TuzaCyclic.endpointSetoid
#print axioms TuzaCyclic.CanonicalVertex
#print axioms TuzaCyclic.canonicalArc
#print axioms TuzaCyclic.canonical_head_tail
#print axioms TuzaCyclic.endpointMap
#print axioms TuzaCyclic.endpointMap_respects
#print axioms TuzaCyclic.vertexMap
#print axioms TuzaCyclic.mapArc
#print axioms TuzaCyclic.map_canonical_arc
#print axioms TuzaCyclic.canonical_arc_injective
#print axioms TuzaCyclic.canonical_arc_loopless
#print axioms TuzaCyclic.canonical_no_opposites
