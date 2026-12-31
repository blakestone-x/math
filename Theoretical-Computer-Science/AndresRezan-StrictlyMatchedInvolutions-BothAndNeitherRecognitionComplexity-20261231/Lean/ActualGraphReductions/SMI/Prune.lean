import SMI.Base
namespace SMI
variable {V : Type*}

def IsK2Pair (G : Graph V) (u v : V) : Prop :=
  G.Adj u v ∧ (∀ w,G.Adj u w → w=v) ∧ (∀ w,G.Adj v w → w=u)
def IsK2 (G : Graph V) (u : V) : Prop := ∃ v,IsK2Pair G u v

theorem pair_symm {G : Graph V} {u v : V} (h : IsK2Pair G u v) : IsK2Pair G v u :=
  ⟨G.symm _ _ h.1,h.2.2,h.2.1⟩

theorem auto_pair {G : Graph V} {f : V→V} (hf : Automorphism G f) (u v : V) :
    IsK2Pair G (f u) (f v) ↔ IsK2Pair G u v := by
  constructor
  · rintro ⟨h,hu,hv⟩
    refine ⟨(hf.2 _ _).mp h,?_,?_⟩
    · intro w hw; exact hf.1.1 (hu (f w) ((hf.2 _ _).mpr hw))
    · intro w hw; exact hf.1.1 (hv (f w) ((hf.2 _ _).mpr hw))
  · rintro ⟨h,hu,hv⟩
    refine ⟨(hf.2 _ _).mpr h,?_,?_⟩
    · intro w hw; obtain ⟨z,rfl⟩ := hf.1.2 w
      exact congrArg f (hu z ((hf.2 _ _).mp hw))
    · intro w hw; obtain ⟨z,rfl⟩ := hf.1.2 w
      exact congrArg f (hv z ((hf.2 _ _).mp hw))

theorem auto_K2 {G : Graph V} {f : V→V} (hf : Automorphism G f) (u : V) :
    IsK2 G (f u) ↔ IsK2 G u := by
  constructor
  · rintro ⟨v,hv⟩
    obtain ⟨w,rfl⟩ := hf.1.2 v
    exact ⟨w,(auto_pair hf u w).mp hv⟩
  · rintro ⟨v,hv⟩
    exact ⟨f v,(auto_pair hf u v).mpr hv⟩

theorem K2_no_cross {G : Graph V} {u v : V} (hu : ¬IsK2 G u) (hv : IsK2 G v) :
    ¬G.Adj u v := by
  intro h
  obtain ⟨w,hw⟩ := hv
  have he := hw.2.1 u (G.symm _ _ h)
  exact hu ⟨v,he ▸ pair_symm hw⟩

def PrunedVertex (G : Graph V) := {v : V // ¬IsK2 G v}
def prune (G : Graph V) : Graph (PrunedVertex G) where
  Adj u v := G.Adj u.val v.val
  symm u v := G.symm u.val v.val
  loopless u := G.loopless u.val

theorem prune_no_K2 (G : Graph V) (u : PrunedVertex G) : ¬IsK2 (prune G) u := by
  rintro ⟨v,hv⟩
  apply u.property
  refine ⟨v.val,hv.1,?_,?_⟩
  · intro w hw
    have hn : ¬IsK2 G w := fun h=>K2_no_cross u.property h hw
    exact congrArg Subtype.val (hv.2.1 ⟨w,hn⟩ hw)
  · intro w hw
    have hn : ¬IsK2 G w := fun h=>K2_no_cross v.property h hw
    exact congrArg Subtype.val (hv.2.2 ⟨w,hn⟩ hw)

noncomputable def mate (G : Graph V) (u : V) (h : IsK2 G u) : V := Classical.choose h
theorem mate_pair (G : Graph V) (u : V) (h : IsK2 G u) : IsK2Pair G u (mate G u h) :=
  Classical.choose_spec h
theorem mate_K2 (G : Graph V) (u : V) (h : IsK2 G u) : IsK2 G (mate G u h) :=
  ⟨u,pair_symm (mate_pair G u h)⟩
theorem mate_ne (G : Graph V) (u : V) (h : IsK2 G u) : mate G u h≠u := by
  intro he
  have hh := (mate_pair G u h).1
  rw [he] at hh
  exact G.loopless u hh
theorem mate_mate (G : Graph V) (u : V) (h : IsK2 G u) :
    mate G (mate G u h) (mate_K2 G u h)=u :=
  (mate_pair G u h).2.2 _ (mate_pair G (mate G u h) (mate_K2 G u h)).1

noncomputable def extendPrune (G : Graph V) (f : PrunedVertex G→PrunedVertex G) (u : V) : V := by
  classical
  exact if h : IsK2 G u then mate G u h else (f ⟨u,h⟩).val

theorem source_prune_equiv (G : Graph V) : MI (prune G) ↔ MI G := by
  classical
  constructor
  · rintro ⟨f,hf⟩
    let g := extendPrune G f
    have hg1 (u : V) (h : IsK2 G u) : g u=mate G u h := by simp [g,extendPrune,h]
    have hg0 (u : V) (h : ¬IsK2 G u) : g u=(f ⟨u,h⟩).val := by simp [g,extendPrune,h]
    have hp (u : V) : IsK2 G (g u) ↔ IsK2 G u := by
      by_cases h : IsK2 G u
      · rw [hg1 u h]; simp [h,mate_K2]
      · rw [hg0 u h]; simp [h,(f ⟨u,h⟩).property]
    refine ⟨g,⟨?_,?_,?_,?_⟩⟩
    · intro u
      by_cases h : IsK2 G u
      · rw [hg1 u h,hg1 _ (mate_K2 G u h),mate_mate]
      · have hh : ¬IsK2 G (g u) := fun he=>h ((hp u).mp he)
        rw [hg0 (g u) hh]
        have he : (⟨g u,hh⟩ : PrunedVertex G)=f ⟨u,h⟩ := Subtype.ext (hg0 u h)
        rw [he]
        exact congrArg Subtype.val (hf.1 ⟨u,h⟩)
    · intro u v
      by_cases hu : IsK2 G u <;> by_cases hv : IsK2 G v
      · rw [hg1 u hu,hg1 v hv]
        constructor
        · intro h
          have he := (mate_pair G u hu).2.2 _ h
          rw [←he]
          exact (mate_pair G v hv).1 |> G.symm _ _
        · intro h
          have he := (mate_pair G u hu).2.1 _ h
          have h2 := (mate_pair G v hv).2.1 u (G.symm _ _ h)
          rw [←he,←h2]
          exact G.symm _ _ h
      · have h1 := K2_no_cross hv hu
        have h2 := K2_no_cross (fun he=>hv ((hp v).mp he)) ((hp u).mpr hu)
        exact ⟨fun h=>False.elim (h2 (G.symm _ _ h)),fun h=>False.elim (h1 (G.symm _ _ h))⟩
      · have h1 := K2_no_cross hu hv
        have h2 := K2_no_cross (fun he=>hu ((hp u).mp he)) ((hp v).mpr hv)
        exact ⟨fun h=>False.elim (h2 h),fun h=>False.elim (h1 h)⟩
      · rw [hg0 u hu,hg0 v hv]
        exact hf.2.1 ⟨u,hu⟩ ⟨v,hv⟩
    · intro u hu
      by_cases h : IsK2 G u
      · rw [hg1 u h]; exact (mate_pair G u h).1
      · rw [hg0 u h]
        exact hf.2.2.1 ⟨u,h⟩ (fun he=>hu ((hg0 u h).trans (congrArg Subtype.val he)))
    · intro u v hu hv huv
      have hnu : ¬IsK2 G u := fun h=>mate_ne G u h ((hg1 u h).symm.trans hu)
      have hnv : ¬IsK2 G v := fun h=>mate_ne G v h ((hg1 v h).symm.trans hv)
      exact hf.2.2.2 ⟨u,hnu⟩ ⟨v,hnv⟩
        (Subtype.ext ((hg0 u hnu).symm.trans hu))
        (Subtype.ext ((hg0 v hnv).symm.trans hv)) (fun he=>huv (congrArg Subtype.val he))
  · rintro ⟨f,hf⟩
    let g : PrunedVertex G→PrunedVertex G := fun u=>⟨f u.val,fun h=>u.property ((auto_K2 (matched_auto hf) _).mp h)⟩
    refine ⟨g,⟨?_,?_,?_,?_⟩⟩
    · intro u; exact Subtype.ext (hf.1 u.val)
    · intro u v; exact hf.2.1 u.val v.val
    · intro u h; exact hf.2.2.1 u.val (fun he=>h (Subtype.ext he))
    · intro u v hu hv hne
      exact hf.2.2.2 u.val v.val (congrArg Subtype.val hu) (congrArg Subtype.val hv) (fun he=>hne (Subtype.ext he))

theorem sum_K2_only_right {G : Graph V} (hn : ∀ u,¬IsK2 G u) (u : V⊕Bool) :
    IsK2 (sumGraph G K2) u ↔ ∃ b : Bool,u=.inr b := by
  constructor
  · intro hu
    cases u with
    | inl u =>
      exfalso
      obtain ⟨v,hv⟩ := hu
      cases v with
      | inl v => exact hn u ⟨v,hv.1,fun w hw=>Sum.inl.inj (hv.2.1 (.inl w) hw),fun w hw=>Sum.inl.inj (hv.2.2 (.inl w) hw)⟩
      | inr b => exact hv.1
    | inr b => exact ⟨b,rfl⟩
  · rintro ⟨b,rfl⟩
    refine ⟨.inr (!b),?_,?_,?_⟩
    · change b≠!b; cases b <;> decide
    · intro w hw; cases w with
      | inl w => exact False.elim hw
      | inr w => cases b <;> cases w <;> simp [sumGraph,K2] at hw ⊢
    · intro w hw; cases w with
      | inl w => exact False.elim hw
      | inr w => cases b <;> cases w <;> simp [sumGraph,K2] at hw ⊢

theorem source_unique_K2_obstruction (G : Graph V) (hn : ∀ u,¬IsK2 G u) :
    ¬MI (complement (sumGraph G K2)) := by
  rintro ⟨f,hf⟩
  have ha := complement_auto (matched_auto hf)
  have hright (b : Bool) : ∃ c : Bool,f (.inr b)=.inr c :=
    (sum_K2_only_right hn _).mp ((auto_K2 ha _).mpr ((sum_K2_only_right hn _).mpr ⟨b,rfl⟩))
  have hfix (b : Bool) : f (.inr b)=.inr b := by
    obtain ⟨c,hc⟩ := hright b
    by_cases he : c=b
    · simpa [he] using hc
    · have hm := hf.2.2.1 (.inr b) (by simp [hc,he])
      have hh : (complement (sumGraph G K2)).Adj (.inr b) (.inr c) := hc ▸ hm
      exact False.elim (hh.2 (Ne.symm he))
  have hcl := hf.2.2.2 (.inr false) (.inr true) (hfix false) (hfix true) (by simp)
  exact hcl.2 (by change false≠true; decide)

theorem source_neither_reduction (G : Graph V) :
    (¬MI (sumGraph (prune G) K2) ∧ ¬MI (complement (sumGraph (prune G) K2))) ↔ ¬MI G := by
  have h := source_unique_K2_obstruction (prune G) (prune_no_K2 G)
  have he : MI (sumGraph (prune G) K2) ↔ MI G := by
    rw [source_sum_mi]
    constructor
    · rintro (⟨h,_⟩|⟨⟨f,h,_⟩,_⟩)
      · exact (source_prune_equiv G).mp h
      · exact (source_prune_equiv G).mp ⟨f,h⟩
    · intro h; exact Or.inl ⟨(source_prune_equiv G).mpr h,K2_ff⟩
  tauto


#print axioms SMI.pair_symm
#print axioms SMI.auto_pair
#print axioms SMI.auto_K2
#print axioms SMI.K2_no_cross
#print axioms SMI.prune_no_K2
#print axioms SMI.mate_pair
#print axioms SMI.mate_K2
#print axioms SMI.mate_ne
#print axioms SMI.mate_mate
#print axioms SMI.source_prune_equiv
#print axioms SMI.sum_K2_only_right
#print axioms SMI.source_unique_K2_obstruction
#print axioms SMI.source_neither_reduction

end SMI
