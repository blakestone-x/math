import Slice
namespace PendantBootstrap
variable {W V U Q : Type*}

theorem slice_outside_active {K : SimpleGraph V} {H : SimpleGraph U} {J : SimpleGraph Q}
    {u v w : W} {q0 : Q} {l : W → Bool×Q} {f : W → V} {a : V} {s t : U}
    {A : ((V×U)×Q) → ((V×U)×Q) → Prop}
    (hw : Outside u v w) (hstars : LayerStars (Product K H) J A (l w).2)
    {b : (V×U)×Q}
    (ha : (Product (Product K H) J).Adj (sliceMap u v a s t q0 l f w) b) :
    A (sliceMap u v a s t q0 l f w) b := by
  rw [slice_outside hw] at ha ⊢
  exact hstars _ _ ha

theorem slice_other_edges_active {F : SimpleGraph W} {K : SimpleGraph V} {H : SimpleGraph U} {J : SimpleGraph Q}
    {u v : W} {q0 : Q} {l : W → Bool×Q} {f : W → V} {a : V} {s t : U}
    {A : ((V×U)×Q) → ((V×U)×Q) → Prop}
    (huv : u≠v) (hst : H.Adj s t) (hl : Allocation F J u v q0 l) (hf : BlockMap F K u v l a f)
    (hsym : Symmetric A)
    (hstars : ∀ w, Outside u v w → LayerStars (Product K H) J A (l w).2) :
    ∀ i j, F.Adj i j → ¬((i=u ∧ j=v) ∨ (i=v ∧ j=u)) →
      A (sliceMap u v a s t q0 l f i) (sliceMap u v a s t q0 l f j) := by
  intro i j hij hn
  have ha := slice_edges huv hst hl hf i j hij
  rcases root_edge_cases (u:=u) (v:=v) hij with ⟨rfl,rfl⟩|⟨rfl,rfl⟩|⟨rfl,hj⟩|⟨hi,rfl⟩|⟨rfl,hj⟩|⟨hi,rfl⟩|⟨hi,hj⟩
  · exact (hn (Or.inl ⟨rfl,rfl⟩)).elim
  · exact (hn (Or.inr ⟨rfl,rfl⟩)).elim
  · exact hsym (slice_outside_active hj (hstars _ hj) ((Product (Product K H) J).symm ha))
  · exact slice_outside_active hi (hstars _ hi) ha
  · exact hsym (slice_outside_active hj (hstars _ hj) ((Product (Product K H) J).symm ha))
  · exact slice_outside_active hi (hstars _ hi) ha
  · exact slice_outside_active hi (hstars _ hi) ha

theorem clean_slice_activate {F : SimpleGraph W} {K : SimpleGraph V} {H : SimpleGraph U} {J : SimpleGraph Q}
    {u v : W} {q0 : Q} {l : W → Bool×Q} {a : V} {s t : U}
    {A : ((V×U)×Q) → ((V×U)×Q) → Prop}
    (huv : F.Adj u v) (hst : H.Adj s t) (hl : Allocation F J u v q0 l)
    (ht : TransitiveGraph K) (g : W → V) (hi : Function.Injective g)
    (ha : ∀ i j, F.Adj i j → K.Adj (g i) (g j))
    (hsym : Symmetric A) (hc : Closed F (Product (Product K H) J) A)
    (hstars : ∀ w, Outside u v w → LayerStars (Product K H) J A (l w).2) :
    A ((a,s),q0) ((a,t),q0) := by
  obtain ⟨f,hf⟩ := build_block_map hl ht g hi ha a
  have h := hc (sliceMap u v a s t q0 l f) (slice_inj huv.ne hst.ne hl hf)
    (slice_edges huv.ne hst hl hf) u v huv
    (slice_other_edges_active huv.ne hst hl hf hsym hstars)
  rwa [slice_u,slice_v huv.ne] at h

theorem clean_slice_single_copy {F : SimpleGraph W} {K : SimpleGraph V} {H : SimpleGraph U} {J : SimpleGraph Q}
    {u v : W} {q0 : Q} {l : W → Bool×Q} {a : V} {s t : U}
    {A : ((V×U)×Q) → ((V×U)×Q) → Prop}
    (huv : F.Adj u v) (hst : H.Adj s t) (hl : Allocation F J u v q0 l)
    (ht : TransitiveGraph K) (g : W → V) (hi : Function.Injective g)
    (ha : ∀ i j, F.Adj i j → K.Adj (g i) (g j))
    (hsym : Symmetric A)
    (hstars : ∀ w, Outside u v w → LayerStars (Product K H) J A (l w).2) :
    ∃ map : W → (V×U)×Q, Function.Injective map ∧ map u=((a,s),q0) ∧ map v=((a,t),q0) ∧
      (∀ i j, F.Adj i j → (Product (Product K H) J).Adj (map i) (map j)) ∧
      (∀ i j, F.Adj i j → ¬((i=u ∧ j=v) ∨ (i=v ∧ j=u)) → A (map i) (map j)) := by
  obtain ⟨f,hf⟩ := build_block_map hl ht g hi ha a
  exact ⟨sliceMap u v a s t q0 l f,slice_inj huv.ne hst.ne hl hf,slice_u ..,slice_v huv.ne ..,
    slice_edges huv.ne hst hl hf,slice_other_edges_active huv.ne hst hl hf hsym hstars⟩

end PendantBootstrap

#print axioms PendantBootstrap.slice_outside_active
#print axioms PendantBootstrap.slice_other_edges_active
#print axioms PendantBootstrap.clean_slice_activate
#print axioms PendantBootstrap.clean_slice_single_copy
