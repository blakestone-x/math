import Products
namespace PendantBootstrap
variable {W V Q : Type*}

def Outside (u v w : W) : Prop := w≠u ∧ w≠v

structure Allocation (F : SimpleGraph W) (J : SimpleGraph Q) (u v : W) (q0 : Q) (l : W → Bool×Q) : Prop where
  neighbor : ∀ w, Outside u v w → J.Adj q0 (l w).2
  sameBlock : ∀ i j, Outside u v i → Outside u v j → F.Adj i j → l i=l j
  sideU : ∀ w, Outside u v w → F.Adj u w → (l w).1=false
  sideV : ∀ w, Outside u v w → F.Adj v w → (l w).1=true
  uniqueAnchor : ∀ w w', Outside u v w → Outside u v w' →
    (F.Adj u w ∨ F.Adj v w) → (F.Adj u w' ∨ F.Adj v w') → l w=l w' → w=w'

structure BlockMap (F : SimpleGraph W) (K : SimpleGraph V) (u v : W)
    (l : W → Bool×Q) (a : V) (f : W → V) : Prop where
  inj : ∀ i j, Outside u v i → Outside u v j → l i=l j → f i=f j → i=j
  adj : ∀ i j, Outside u v i → Outside u v j → F.Adj i j → K.Adj (f i) (f j)
  anchor : ∀ w, Outside u v w → (F.Adj u w ∨ F.Adj v w) → f w=a

theorem build_block_map {F : SimpleGraph W} {K : SimpleGraph V} {J : SimpleGraph Q} {u v : W}
    {q0 : Q} {l : W → Bool×Q}
    (hl : Allocation F J u v q0 l) (ht : TransitiveGraph K)
    (g : W → V) (hi : Function.Injective g) (ha : ∀ i j, F.Adj i j → K.Adj (g i) (g j)) (a : V) :
    ∃ f : W → V, BlockMap F K u v l a f := by
  classical
  have he : ∀ p : Bool×Q, ∃ e : K ≃g K,
      ∀ w, Outside u v w → (F.Adj u w ∨ F.Adj v w) → l w=p → e (g w)=a := by
    intro p
    by_cases hp : ∃ w, Outside u v w ∧ (F.Adj u w ∨ F.Adj v w) ∧ l w=p
    · obtain ⟨w,hw,ha,hlw⟩ := hp
      obtain ⟨e,hE⟩ := ht (g w) a
      refine ⟨e,?_⟩
      intro w' hw' ha' hlw'
      have heq := hl.uniqueAnchor w w' hw hw' ha ha' (hlw.trans hlw'.symm)
      simpa [←heq] using hE
    · refine ⟨RelIso.refl _,?_⟩
      intro w hw ha hlw
      exact (hp ⟨w,hw,ha,hlw⟩).elim
  choose e hE using he
  let f : W → V := fun w => e (l w) (g w)
  refine ⟨f,⟨?_,?_,?_⟩⟩
  · intro i j _ _ heq hfi
    unfold f at hfi
    rw [heq] at hfi
    exact hi ((e (l j)).injective hfi)
  · intro i j hi' hj' hij
    unfold f
    rw [hl.sameBlock i j hi' hj' hij]
    exact (e (l j)).map_rel_iff.mpr (ha i j hij)
  · intro w hw hA
    exact hE (l w) w hw hA rfl

end PendantBootstrap

#print axioms PendantBootstrap.build_block_map
