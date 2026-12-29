import Stages
namespace PendantBootstrap
variable {W V U : Type*}

theorem partial_from_deleted_embedding {F : SimpleGraph W} {K : SimpleGraph V}
    {x z : W} (hxz : x≠z) (f : {w : W // w≠z} → V)
    (hi : Function.Injective f)
    (ha : ∀ a b, F.Adj a.val b.val → K.Adj (f a) (f b)) :
    ∃ g : W → V, PartialEmbed F K (fun w => w=z) g := by
  classical
  let g : W → V := fun w => if h : w≠z then f ⟨w,h⟩ else f ⟨x,hxz⟩
  refine ⟨g,⟨?_,?_⟩⟩
  · intro i j hi' hj' he
    have he' : f ⟨i,hi'⟩=f ⟨j,hj'⟩ := by simpa [g,hi',hj'] using he
    exact congrArg Subtype.val (hi he')
  · intro i j hi' hj' he
    simpa [g,hi',hj'] using ha ⟨i,hi'⟩ ⟨j,hj'⟩ he

theorem transitive_product {K : SimpleGraph V} {H : SimpleGraph U}
    (hK : TransitiveGraph K) (hH : TransitiveGraph H) : TransitiveGraph (Product K H) := by
  rintro ⟨a,b⟩ ⟨c,d⟩
  obtain ⟨e,he⟩ := hK a c
  obtain ⟨f,hf⟩ := hH b d
  let iso : Product K H ≃g Product K H := {
    toEquiv := e.toEquiv.prodCongr f.toEquiv
    map_rel_iff' := by
      rintro ⟨u,v⟩ ⟨u',v'⟩
      change ((f v=f v' ∧ K.Adj (e u) (e u')) ∨ (e u=e u' ∧ H.Adj (f v) (f v'))) ↔
        ((v=v' ∧ K.Adj u u') ∨ (u=u' ∧ H.Adj v v'))
      rw [e.map_rel_iff,f.map_rel_iff,e.injective.eq_iff,f.injective.eq_iff] }
  exact ⟨iso,Prod.ext he hf⟩

theorem product_reachable_left {K : SimpleGraph V} {H : SimpleGraph U} {a b : V}
    (h : K.Reachable a b) (j : U) : (Product K H).Reachable (a,j) (b,j) := by
  rw [K.reachable_iff_reflTransGen] at h
  induction h with
  | refl => exact SimpleGraph.Reachable.refl _
  | tail _ h ih => exact ih.trans (SimpleGraph.Adj.reachable (G:=Product K H) (Or.inl ⟨rfl,h⟩))

theorem product_reachable_right {K : SimpleGraph V} {H : SimpleGraph U} {a b : U}
    (h : H.Reachable a b) (j : V) : (Product K H).Reachable (j,a) (j,b) := by
  rw [H.reachable_iff_reflTransGen] at h
  induction h with
  | refl => exact SimpleGraph.Reachable.refl _
  | tail _ h ih => exact ih.trans (SimpleGraph.Adj.reachable (G:=Product K H) (Or.inr ⟨rfl,h⟩))

theorem connected_product {K : SimpleGraph V} {H : SimpleGraph U}
    (hK : K.Connected) (hH : H.Connected) : (Product K H).Connected := by
  rw [SimpleGraph.connected_iff]
  constructor
  · rintro ⟨a,b⟩ ⟨c,d⟩
    exact (product_reachable_left (H:=H) (hK a c) b).trans
      (product_reachable_right (K:=K) (hH b d) c)
  · obtain ⟨a⟩ := hK.nonempty
    obtain ⟨b⟩ := hH.nonempty
    exact ⟨(a,b)⟩

theorem deleted_embedding_percolates_finite [Fintype W] [Fintype V] [Fintype U]
    {F : SimpleGraph W} {K : SimpleGraph V} {H : SimpleGraph U}
    {u x z : W} {A : (V×U) → (V×U) → Prop} {h₀ : U}
    (hm : Motif F u x z) (hK : TransitiveGraph K) (hH : H.Connected)
    (f : {w : W // w≠z} → V) (hi : Function.Injective f)
    (ha : ∀ a b, F.Adj a.val b.val → K.Adj (f a) (f b))
    (hfull : LayerFull K A h₀) :
    ∃ n, ∀ a b, (Product K H).Adj a b → Stage F (Product K H) A n a b :=
  pendant_bootstrap_finite_rounds hm hK hH (partial_from_deleted_embedding hm.xz f hi ha) hfull

end PendantBootstrap

#print axioms PendantBootstrap.partial_from_deleted_embedding
#print axioms PendantBootstrap.transitive_product
#print axioms PendantBootstrap.product_reachable_left
#print axioms PendantBootstrap.product_reachable_right
#print axioms PendantBootstrap.connected_product
#print axioms PendantBootstrap.deleted_embedding_percolates_finite
