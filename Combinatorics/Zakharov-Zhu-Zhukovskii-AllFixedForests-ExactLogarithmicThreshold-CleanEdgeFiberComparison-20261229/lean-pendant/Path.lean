import Leaf
namespace PendantBootstrap
variable {W V U : Type*}

noncomputable def pathGlue (f : W → V) (x z : W) (h : U) (a b : V×U) : W → V×U := by
  classical
  exact fun w => if w=x then a else if w=z then b else (f w,h)

theorem pathGlue_x (f : W → V) (x z : W) (h : U) (a b : V×U) :
    pathGlue f x z h a b x=a := by
  classical
  simp [pathGlue]

theorem pathGlue_z (f : W → V) {x z : W} (hxz : x≠z) (h : U) (a b : V×U) :
    pathGlue f x z h a b z=b := by
  classical
  simp [pathGlue,Ne.symm hxz]

theorem pathGlue_other (f : W → V) {x z w : W} (hw : ¬(w=x ∨ w=z))
    (h : U) (a b : V×U) : pathGlue f x z h a b w=(f w,h) := by
  classical
  simp [pathGlue,(not_or.mp hw).1,(not_or.mp hw).2]

theorem pathGlue_inj {F : SimpleGraph W} {K : SimpleGraph V} {f : W → V}
    {x z : W} {h : U} {a b : V×U}
    (hf : PartialEmbed F K (fun w => w=x ∨ w=z) f) (hxz : x≠z)
    (ha : a.2≠h) (hb : b.2≠h) (hab : a≠b) :
    Function.Injective (pathGlue f x z h a b) := by
  classical
  have casesW (w : W) : w=x ∨ w=z ∨ ¬(w=x ∨ w=z) := by tauto
  intro i j he
  rcases casesW i with hi|hi|hi <;> rcases casesW j with hj|hj|hj
  · exact hi.trans hj.symm
  · subst i; subst j
    rw [pathGlue_x,pathGlue_z f hxz h a b] at he
    exact (hab he).elim
  · subst i
    rw [pathGlue_x,pathGlue_other f hj h a b] at he
    exact (ha (congrArg Prod.snd he)).elim
  · subst i; subst j
    rw [pathGlue_z f hxz h a b,pathGlue_x] at he
    exact (hab he.symm).elim
  · exact hi.trans hj.symm
  · subst i
    rw [pathGlue_z f hxz h a b,pathGlue_other f hj h a b] at he
    exact (hb (congrArg Prod.snd he)).elim
  · subst j
    rw [pathGlue_other f hi h a b,pathGlue_x] at he
    exact (ha (congrArg Prod.snd he.symm)).elim
  · subst j
    rw [pathGlue_other f hi h a b,pathGlue_z f hxz h a b] at he
    exact (hb (congrArg Prod.snd he.symm)).elim
  · rw [pathGlue_other f hi h a b,pathGlue_other f hj h a b] at he
    exact hf.inj _ _ hi hj (congrArg Prod.fst he)

theorem pendant_edges {F : SimpleGraph W} {u x z i j : W} (hm : Motif F u x z)
    (hij : F.Adj i j) :
    (i=x ∧ j=z) ∨ (i=z ∧ j=x) ∨ (i=u ∧ j=x) ∨ (i=x ∧ j=u) ∨
      (¬(i=x ∨ i=z) ∧ ¬(j=x ∨ j=z)) := by
  classical
  by_cases hi : i=z
  · subst i
    exact Or.inr (Or.inl ⟨rfl,(hm.leaf j).mp hij⟩)
  by_cases hj : j=z
  · subst j
    exact Or.inl ⟨(hm.leaf i).mp (F.symm hij),rfl⟩
  by_cases hi' : i=x
  · subst i
    rcases (hm.support j).mp hij with hj'|hj'
    · exact Or.inr (Or.inr (Or.inr (Or.inl ⟨rfl,hj'⟩)))
    · exact (hj hj').elim
  by_cases hj' : j=x
  · subst j
    rcases (hm.support i).mp (F.symm hij) with hi''|hi''
    · exact Or.inr (Or.inr (Or.inl ⟨hi'',rfl⟩))
    · exact (hi hi'').elim
  exact Or.inr (Or.inr (Or.inr (Or.inr ⟨fun h => h.elim hi' hi,fun h => h.elim hj' hj⟩)))

theorem pathGlue_edges {F : SimpleGraph W} {K : SimpleGraph V} {H : SimpleGraph U}
    {u x z : W} {f : W → V} {h : U} {a b : V×U}
    (hm : Motif F u x z) (hf : PartialEmbed F K (fun w => w=x ∨ w=z) f)
    (ha : (Product K H).Adj (f u,h) a) (hab : (Product K H).Adj a b) :
    ∀ i j, F.Adj i j → (Product K H).Adj (pathGlue f x z h a b i) (pathGlue f x z h a b j) := by
  intro i j hij
  have hu : ¬(u=x ∨ u=z) := fun h => h.elim hm.ux hm.uz
  rcases pendant_edges hm hij with ⟨rfl,rfl⟩|⟨rfl,rfl⟩|⟨rfl,rfl⟩|⟨rfl,rfl⟩|⟨hi,hj⟩
  · rwa [pathGlue_x,pathGlue_z f hm.xz h a b]
  · rw [pathGlue_z f hm.xz h a b,pathGlue_x]
    exact (Product K H).symm hab
  · rwa [pathGlue_other f hu h a b,pathGlue_x]
  · rw [pathGlue_x,pathGlue_other f hu h a b]
    exact (Product K H).symm ha
  · rw [pathGlue_other f hi h a b,pathGlue_other f hj h a b]
    exact Or.inl ⟨rfl,hf.adj _ _ hi hj hij⟩

theorem pathGlue_others_active {F : SimpleGraph W} {K : SimpleGraph V}
    {u x z : W} {f : W → V} {h : U} {a b : V×U} {A : (V×U) → (V×U) → Prop}
    (hm : Motif F u x z) (hf : PartialEmbed F K (fun w => w=x ∨ w=z) f)
    (hsym : Symmetric A) (ha : A (f u,h) a) (hfull : LayerFull K A h) :
    ∀ i j, F.Adj i j → ¬((i=x ∧ j=z) ∨ (i=z ∧ j=x)) →
      A (pathGlue f x z h a b i) (pathGlue f x z h a b j) := by
  intro i j hij hnot
  have hu : ¬(u=x ∨ u=z) := fun h => h.elim hm.ux hm.uz
  rcases pendant_edges hm hij with ⟨rfl,rfl⟩|⟨rfl,rfl⟩|⟨rfl,rfl⟩|⟨rfl,rfl⟩|⟨hi,hj⟩
  · exact (hnot (Or.inl ⟨rfl,rfl⟩)).elim
  · exact (hnot (Or.inr ⟨rfl,rfl⟩)).elim
  · rwa [pathGlue_other f hu h a b,pathGlue_x]
  · rw [pathGlue_x,pathGlue_other f hu h a b]
    exact hsym ha
  · rw [pathGlue_other f hi h a b,pathGlue_other f hj h a b]
    exact hfull _ _ (hf.adj _ _ hi hj hij)

end PendantBootstrap

#print axioms PendantBootstrap.pathGlue_x
#print axioms PendantBootstrap.pathGlue_z
#print axioms PendantBootstrap.pathGlue_other
#print axioms PendantBootstrap.pathGlue_inj
#print axioms PendantBootstrap.pendant_edges
#print axioms PendantBootstrap.pathGlue_edges
#print axioms PendantBootstrap.pathGlue_others_active
