import Base
namespace PendantBootstrap
variable {W V U : Type*}

noncomputable def leafGlue (f : W → V) (z : W) (h : U) (b : V×U) : W → V×U := by
  classical
  exact fun w => if w=z then b else (f w,h)

theorem leafGlue_inj {F : SimpleGraph W} {K : SimpleGraph V} {f : W → V}
    {z : W} {h : U} {b : V×U} (hf : PartialEmbed F K (fun w => w=z) f)
    (hb : b.2≠h) : Function.Injective (leafGlue f z h b) := by
  classical
  intro i j he
  by_cases hi : i=z <;> by_cases hj : j=z
  · exact hi.trans hj.symm
  · have h2 := congrArg Prod.snd he
    simp [leafGlue,hi,hj] at h2
    exact (hb h2).elim
  · have h2 := congrArg Prod.snd he
    simp [leafGlue,hi,hj] at h2
    exact (hb h2.symm).elim
  · have h1 := congrArg Prod.fst he
    simp [leafGlue,hi,hj] at h1
    exact hf.inj _ _ hi hj h1

theorem leafGlue_edges {F : SimpleGraph W} {K : SimpleGraph V} {H : SimpleGraph U}
    {u x z : W} {f : W → V} {h : U} {b : V×U}
    (hm : Motif F u x z) (hf : PartialEmbed F K (fun w => w=z) f)
    (ha : (Product K H).Adj (f x,h) b) :
    ∀ i j, F.Adj i j → (Product K H).Adj (leafGlue f z h b i) (leafGlue f z h b j) := by
  classical
  intro i j hij
  by_cases hi : i=z
  · subst i
    have hj := (hm.leaf j).mp hij
    subst j
    simpa [leafGlue,hm.xz] using (Product K H).symm ha
  by_cases hj : j=z
  · subst j
    have hi' := (hm.leaf i).mp (F.symm hij)
    subst i
    simpa [leafGlue,hm.xz] using ha
  · have hK := hf.adj i j hi hj hij
    exact (by simp [leafGlue,hi,hj,Product,hK])

theorem leafGlue_others_active {F : SimpleGraph W} {K : SimpleGraph V} {u x z : W}
    {f : W → V} {h : U} {b : V×U} {A : (V×U) → (V×U) → Prop}
    (hm : Motif F u x z) (hf : PartialEmbed F K (fun w => w=z) f) (hfull : LayerFull K A h) :
    ∀ i j, F.Adj i j → ¬((i=x ∧ j=z) ∨ (i=z ∧ j=x)) →
      A (leafGlue f z h b i) (leafGlue f z h b j) := by
  classical
  intro i j hij hnot
  have hi : i≠z := by
    intro hi
    subst i
    exact hnot (Or.inr ⟨rfl,(hm.leaf j).mp hij⟩)
  have hj : j≠z := by
    intro hj
    subst j
    exact hnot (Or.inl ⟨(hm.leaf i).mp (F.symm hij),rfl⟩)
  simpa [leafGlue,hi,hj] using hfull _ _ (hf.adj i j hi hj hij)

theorem fill_layer_stars {F : SimpleGraph W} {K : SimpleGraph V} {H : SimpleGraph U}
    {u x z : W} {A : (V×U) → (V×U) → Prop} {h : U}
    (hm : Motif F u x z) (hc : Closed F (Product K H) A)
    (hanchor : ∀ a : V, ∃ f : W → V, PartialEmbed F K (fun w => w=z) f ∧ f x=a)
    (hfull : LayerFull K A h) : LayerStars K H A h := by
  classical
  intro a b hab
  by_cases hb : b.2=h
  · rcases b with ⟨c,k⟩
    change k=h at hb
    subst k
    rcases hab with hab|hab
    · exact hfull _ _ hab.2
    · exact (H.loopless.irrefl _ hab.2).elim
  · obtain ⟨f,hf,he⟩ := hanchor a
    have htarget : (Product K H).Adj (f x,h) b := by rwa [he]
    have h := hc (leafGlue f z h b) (leafGlue_inj hf hb) (leafGlue_edges hm hf htarget)
      x z ((hm.support z).mpr (Or.inr rfl)) (leafGlue_others_active hm hf hfull)
    simpa [leafGlue,hm.xz,he] using h

end PendantBootstrap

#print axioms PendantBootstrap.leafGlue_inj
#print axioms PendantBootstrap.leafGlue_edges
#print axioms PendantBootstrap.leafGlue_others_active
#print axioms PendantBootstrap.fill_layer_stars
