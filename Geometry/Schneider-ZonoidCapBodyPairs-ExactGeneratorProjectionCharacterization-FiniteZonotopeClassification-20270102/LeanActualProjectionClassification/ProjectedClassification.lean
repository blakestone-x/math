import ZonotopeSet
noncomputable section
namespace ZCap
open Set Submodule
open scoped BigOperators Classical
variable {E W : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup W] [NormedSpace ℝ W]
variable {ι κ : Type*} [Fintype ι] [Fintype κ]

theorem all_projection_eq_iff (a : ι→E) (b : κ→E) (w : ι→ℝ) (s : κ→ℝ)
    (hw:∀j,0≤w j) (hs:∀k,0≤s k) (p : ι→(E→ₗ[ℝ]W))
    (hp:∀i,LinearMap.ker (p i)=line (a i)) :
    (∀i,p i '' zonotope a w=p i '' zonotope b s) ↔
      ∀i (f : Module.Dual ℝ E),f (a i)=0→supportSum a w f=supportSum b s f := by
  constructor
  · intro h i
    exact (projection_equality_iff a b w s hw hs (a i) (p i) (hp i)).mp (h i)
  · intro h i
    exact (projection_equality_iff a b w s hw hs (a i) (p i) (hp i)).mpr (h i)

theorem finite_projection_system (a : ι→E) (b : κ→E) (p : ι→(E→ₗ[ℝ]W))
    (hp:∀i,LinearMap.ker (p i)=line (a i)) :
    ∃ g : ι→ι⊕κ→Module.Dual ℝ E,
      (∀i j,g i j (a i)=0) ∧
      (∀i j,Sum.elim a b j∉line (a i)→g i j (Sum.elim a b j)=1) ∧
      ∀ w s,(∀j,0≤w j)→(∀k,0≤s k)→
      ((∀i,p i '' zonotope a w=p i '' zonotope b s) ↔
        ∀i j,planeCoeff a w (plane (a i) (Sum.elim a b j)) (g i j)=
          planeCoeff b s (plane (a i) (Sum.elim a b j)) (g i j)) := by
  obtain ⟨g,hga,hgv,hg⟩:=finite_all_equator_system a b
  exact ⟨g,hga,hgv,fun w s hw hs=>(all_projection_eq_iff a b w s hw hs p hp).trans (hg w s)⟩

theorem odd_zonotope_rigidity (a : ι→E) (b : κ→E) (w : ι→ℝ) (s : κ→ℝ)
    (hw:∀j,0≤w j) (hs:∀k,0≤s k) (p : ι→(E→ₗ[ℝ]W))
    (hp:∀i,LinearMap.ker (p i)=line (a i))
    (h3:NoThree a) (hm:3≤Fintype.card ι) (ho:Odd (Fintype.card ι))
    (he:∀i,p i '' zonotope a w=p i '' zonotope b s) :
    zonotope a w=zonotope b s := by
  exact (zonotope_eq_iff_support a b w s hw hs).mpr
    (odd_rigidity_exact a b w s hs h3 hm ho ((all_projection_eq_iff a b w s hw hs p hp).mp he))

theorem noFour_zonotope_rigidity (a : ι→E) (b : κ→E) (w : ι→ℝ) (s : κ→ℝ)
    (hw:∀j,0≤w j) (hs:∀k,0≤s k) (p : ι→(E→ₗ[ℝ]W))
    (hp:∀i,LinearMap.ker (p i)=line (a i))
    (h4:NoFour a) (hm:4≤Fintype.card ι)
    (he:∀i,p i '' zonotope a w=p i '' zonotope b s) :
    zonotope a w=zonotope b s := by
  exact (zonotope_eq_iff_support a b w s hw hs).mpr
    (noFour_rigidity_exact a b w s hs h4 hm ((all_projection_eq_iff a b w s hw hs p hp).mp he))

theorem four_zonotope_classification (a : Fin 4→E) (ha:a 0+a 1+a 2+a 3=0) (h3:NoThree a)
    (t : Fin 4→ℝ) (b : κ→E) (s : κ→ℝ) (ht:∀j,0≤t j) (hs:∀k,0≤s k)
    (p : Fin 4→(E→ₗ[ℝ]W)) (hp:∀i,LinearMap.ker (p i)=line (a i)) :
    (∀i,p i '' zonotope a t=p i '' zonotope b s) ↔
      ∃ c : ℝ,0≤c ∧ (∀ j,c≤t j) ∧
        zonotope b s=zonotope (fourMixed a) (Sum.elim (fun j=>t j-c) (fun _=>c)) := by
  rw [all_projection_eq_iff a b t s ht hs p hp,four_full_classification_exact a ha h3 t b s hs]
  constructor
  · rintro ⟨c,hc,ht',he⟩
    refine ⟨c,hc,ht',?_⟩
    apply (zonotope_eq_iff_support _ _ _ _ hs (fun j=>?_)).mpr he
    cases j with
    | inl j=>exact sub_nonneg.mpr (ht' j)
    | inr j=>exact hc
  · rintro ⟨c,hc,ht',he⟩
    refine ⟨c,hc,ht',?_⟩
    apply (zonotope_eq_iff_support _ _ _ _ hs (fun j=>?_)).mp he
    cases j with
    | inl j=>exact sub_nonneg.mpr (ht' j)
    | inr j=>exact hc

end ZCap

#print axioms ZCap.all_projection_eq_iff
#print axioms ZCap.finite_projection_system
#print axioms ZCap.odd_zonotope_rigidity
#print axioms ZCap.noFour_zonotope_rigidity
#print axioms ZCap.four_zonotope_classification
