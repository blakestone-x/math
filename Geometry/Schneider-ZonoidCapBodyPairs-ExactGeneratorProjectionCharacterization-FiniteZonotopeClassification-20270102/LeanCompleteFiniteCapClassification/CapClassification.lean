import CapSufficiency
noncomputable section
namespace ZCap
open Set Submodule
open scoped BigOperators Classical
variable {E W : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup W] [NormedSpace ℝ W]
variable {ι κ : Type*} [Fintype ι] [Fintype κ]

theorem cap_zonotope_equator_iff (a : ι→E) (b : κ→E) (w : ι→ℝ) (s : κ→ℝ)
    (hw:∀j,0<w j) (hs:∀k,0≤s k) (hanz:∀j,a j≠0)
    (ha:Submodule.span ℝ (Set.range a)=⊤) (hd:2≤Module.finrank ℝ E) :
    IsCapBody (zonotope a w) (zonotope b s) ↔
      ∀i (f : Module.Dual ℝ E),f (a i)=0→supportSum a w f=supportSum b s f :=
  ⟨cap_zonotope_equator_necessary a b w s hw hs hanz,
    cap_zonotope_equator_sufficient a b w s (fun j=>(hw j).le) hs ha hd⟩

theorem cap_zonotope_projection_iff (a : ι→E) (b : κ→E) (w : ι→ℝ) (s : κ→ℝ)
    (hw:∀j,0<w j) (hs:∀k,0≤s k) (hanz:∀j,a j≠0)
    (ha:Submodule.span ℝ (Set.range a)=⊤) (hd:2≤Module.finrank ℝ E)
    (p : ι→(E→ₗ[ℝ]W)) (hp:∀i,LinearMap.ker (p i)=line (a i)) :
    IsCapBody (zonotope a w) (zonotope b s) ↔
      ∀i,p i '' zonotope a w=p i '' zonotope b s :=
  (cap_zonotope_equator_iff a b w s hw hs hanz ha hd).trans
    (all_projection_eq_iff a b w s (fun j=>(hw j).le) hs p hp).symm

theorem cap_zonotope_finite_system (a : ι→E) (b : κ→E) (hanz:∀j,a j≠0)
    (ha:Submodule.span ℝ (Set.range a)=⊤) (hd:2≤Module.finrank ℝ E) :
    ∃ g : ι→ι⊕κ→Module.Dual ℝ E,
      (∀i j,g i j (a i)=0) ∧
      (∀i j,Sum.elim a b j∉line (a i)→g i j (Sum.elim a b j)=1) ∧
      ∀ w s,(∀j,0<w j)→(∀k,0≤s k)→
        (IsCapBody (zonotope a w) (zonotope b s) ↔
        ∀i j,planeCoeff a w (plane (a i) (Sum.elim a b j)) (g i j)=
          planeCoeff b s (plane (a i) (Sum.elim a b j)) (g i j)) := by
  obtain ⟨g,hga,hgv,hg⟩:=finite_all_equator_system a b
  exact ⟨g,hga,hgv,fun w s hw hs=>(cap_zonotope_equator_iff a b w s hw hs hanz ha hd).trans (hg w s)⟩

theorem four_cap_zonotope_classification (a : Fin 4→E) (ha0:a 0+a 1+a 2+a 3=0) (h3:NoThree a)
    (hanz:∀j,a j≠0) (ha:Submodule.span ℝ (Set.range a)=⊤) (hd:2≤Module.finrank ℝ E)
    (t : Fin 4→ℝ) (b : κ→E) (s : κ→ℝ) (ht:∀j,0<t j) (hs:∀k,0≤s k) :
    IsCapBody (zonotope a t) (zonotope b s) ↔
      ∃ c : ℝ,0≤c ∧ (∀ j,c≤t j) ∧
        zonotope b s=zonotope (fourMixed a) (Sum.elim (fun j=>t j-c) (fun _=>c)) := by
  rw [cap_zonotope_equator_iff a b t s ht hs hanz ha hd,four_full_classification_exact a ha0 h3 t b s hs]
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

theorem odd_cap_zonotope_rigidity (a : ι→E) (b : κ→E) (w : ι→ℝ) (s : κ→ℝ)
    (hw:∀j,0<w j) (hs:∀k,0≤s k) (hanz:∀j,a j≠0)
    (h3:NoThree a) (hm:3≤Fintype.card ι) (ho:Odd (Fintype.card ι))
    (hcap:IsCapBody (zonotope a w) (zonotope b s)) :
    zonotope a w=zonotope b s :=
  (zonotope_eq_iff_support a b w s (fun j=>(hw j).le) hs).mpr
    (odd_rigidity_exact a b w s hs h3 hm ho (cap_zonotope_equator_necessary a b w s hw hs hanz hcap))

theorem noFour_cap_zonotope_rigidity (a : ι→E) (b : κ→E) (w : ι→ℝ) (s : κ→ℝ)
    (hw:∀j,0<w j) (hs:∀k,0≤s k) (hanz:∀j,a j≠0)
    (h4:NoFour a) (hm:4≤Fintype.card ι)
    (hcap:IsCapBody (zonotope a w) (zonotope b s)) :
    zonotope a w=zonotope b s :=
  (zonotope_eq_iff_support a b w s (fun j=>(hw j).le) hs).mpr
    (noFour_rigidity_exact a b w s hs h4 hm (cap_zonotope_equator_necessary a b w s hw hs hanz hcap))

end ZCap

#print axioms ZCap.cap_zonotope_equator_iff
#print axioms ZCap.cap_zonotope_projection_iff
#print axioms ZCap.cap_zonotope_finite_system
#print axioms ZCap.four_cap_zonotope_classification
#print axioms ZCap.odd_cap_zonotope_rigidity
#print axioms ZCap.noFour_cap_zonotope_rigidity
