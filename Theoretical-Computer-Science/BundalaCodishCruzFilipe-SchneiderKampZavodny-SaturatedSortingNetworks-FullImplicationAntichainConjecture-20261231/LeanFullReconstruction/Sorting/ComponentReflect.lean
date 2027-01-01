import Sorting.ReflectColor
namespace Sorting
namespace Orbit
set_option linter.unusedSectionVars false
variable {I : Type*} [Fintype I] [DecidableEq I]

theorem orbit_inverse (p : Equiv.Perm I) {x y : I} (h : inOrbit p x y) : inOrbit p⁻¹ x y := by
  obtain ⟨k,hk⟩ := h
  refine ⟨-k,?_⟩
  simpa [inv_zpow] using hk

theorem unique_second_fixed (S T : Layer I) (x y : I) (hx : S.mate x=x) (hy : T.mate y=y)
    (hc : ∀ z,inOrbit (rot S T) x z) : ∀ z,T.mate z=z→z=y := by
  apply unique_first_fixed T S y x hy hx
  intro z
  rw [← rot_inv S T]
  exact orbit_inverse _ (orbit_trans (orbit_symm (hc y)) (hc z))

noncomputable def trueSet (c : I→Bool) : Finset I := Finset.univ.filter (fun i => c i=true)
noncomputable def falseSet (c : I→Bool) : Finset I := Finset.univ.filter (fun i => c i=false)
theorem true_mem (c : I→Bool) (i : I) : i∈trueSet c↔c i=true := by simp [trueSet]
theorem false_mem (c : I→Bool) (i : I) : i∈falseSet c↔c i=false := by simp [falseSet]

theorem fixed_color_count (L : Layer I) (c : I→Bool) (h : properColor L c)
    (x : I) (hx : L.mate x=x) (hu : ∀ i,L.mate i=i→i=x) :
    if c x=true then (trueSet c).card=(falseSet c).card+1
    else (falseSet c).card=(trueSet c).card+1 := by
  classical
  by_cases hl : c x=true
  · rw [if_pos hl]
    have hset : (trueSet c).erase x=(falseSet c).image L.mate := by
      ext i
      rw [Finset.mem_erase,true_mem,Finset.mem_image]
      constructor
      · rintro ⟨hi,hc⟩
        have hm : L.mate i≠i := fun he => hi (hu i he)
        exact ⟨L.mate i,(false_mem c _).2 (by rw [h i hm,hc];rfl),L.inv i⟩
      · rintro ⟨j,hj,rfl⟩
        have hj' := (false_mem c j).1 hj
        have hm : L.mate j≠j := fun he => by rw [hu j he,hl] at hj';contradiction
        refine ⟨?_,by rw [h j hm,hj'];rfl⟩
        intro he
        have he' : j=x := by have hh := congrArg L.mate he; change L.mate (L.mate j)=L.mate x at hh; rwa [L.inv,hx] at hh
        rw [he',hl] at hj'
        contradiction
    have hc := congrArg Finset.card hset
    rw [Finset.card_erase_of_mem ((true_mem c x).2 hl),Finset.card_image_of_injective _ L.inv.injective] at hc
    have hm := Finset.card_pos.mpr ⟨x,(true_mem c x).2 hl⟩
    omega
  · rw [if_neg hl]
    have hl' := Bool.eq_false_of_not_eq_true hl
    have hset : (falseSet c).erase x=(trueSet c).image L.mate := by
      ext i
      rw [Finset.mem_erase,false_mem,Finset.mem_image]
      constructor
      · rintro ⟨hi,hc⟩
        have hm : L.mate i≠i := fun he => hi (hu i he)
        exact ⟨L.mate i,(true_mem c _).2 (by rw [h i hm,hc];rfl),L.inv i⟩
      · rintro ⟨j,hj,rfl⟩
        have hj' := (true_mem c j).1 hj
        have hm : L.mate j≠j := fun he => by rw [hu j he,hl'] at hj';contradiction
        refine ⟨?_,by rw [h j hm,hj'];rfl⟩
        intro he
        have he' : j=x := by have hh := congrArg L.mate he; change L.mate (L.mate j)=L.mate x at hh; rwa [L.inv,hx] at hh
        rw [he',hl'] at hj'
        contradiction
    have hc := congrArg Finset.card hset
    rw [Finset.card_erase_of_mem ((false_mem c x).2 hl'),Finset.card_image_of_injective _ L.inv.injective] at hc
    have hm := Finset.card_pos.mpr ⟨x,(false_mem c x).2 hl'⟩
    omega

theorem path_endpoint_same_color (S T : Layer I) (c : I→Bool) (x y : I)
    (hS : properColor S c) (hT : properColor T c)
    (hx : S.mate x=x) (hy : T.mate y=y) (hc : ∀ z,inOrbit (rot S T) x z) :
    c x=c y := by
  have h₁ := fixed_color_count S c hS x hx (unique_first_fixed S T x y hx hy hc)
  have h₂ := fixed_color_count T c hT y hy (unique_second_fixed S T x y hx hy hc)
  cases hx' : c x <;> cases hy' : c y <;> simp [hx',hy'] at h₁ h₂ ⊢ <;> omega

theorem invariant_zpow (p : Equiv.Perm I) (c : I→Bool) (h : ∀ i,c (p i)=c i) (x : I) (k : ℤ) :
    c ((p^k) x)=c x := by
  induction k using Int.induction_on with
  | zero => simp
  | succ n ih =>
    rw [show (n:ℤ)+1=1+(n:ℤ) by ring,zpow_add,zpow_one,Equiv.Perm.mul_apply,h,ih]
  | pred n ih =>
    rw [show -(n:ℤ)-1 = -1+ -(n:ℤ) by ring,zpow_add,zpow_neg_one,Equiv.Perm.mul_apply]
    have hh := h (p⁻¹ ((p^(-(n:ℤ))) x))
    have he : p (p⁻¹ ((p^(-(n:ℤ))) x)) = ((p^(-(n:ℤ))) x) := p.apply_symm_apply _
    rw [he] at hh
    exact hh.symm.trans ih

theorem component_reflection (S T : Layer I) (c : I→Bool) (x : I)
    (hS : properColor S c) (hT : properColor T c)
    (hcnt : S.free.card=T.free.card)
    (hc : ∀ y,inOrbit (rot S T) x y∨inOrbit (rot S T) (S.mate x) y) :
    ∃ e : I≃I,(∀ y,e (S.mate y)=T.mate (e y)) ∧ (∀ y,e (T.mate y)=S.mate (e y)) ∧
      (∀ y,c (e y)=c y) := by
  classical
  by_cases hdis : inOrbit (rot S T) x (S.mate x)
  · have horb : ∀ y,inOrbit (rot S T) x y := fun y => (hc y).elim id (orbit_trans hdis)
    have hfree : (∃ i,S.mate i=i) ∨ (∃ i,T.mate i=i) := by
      by_contra! hn
      have hcol (i : I) : c (rot S T i)=c i := by
        rw [rot_apply,hT _ (hn.2 _),hS _ (hn.1 _)];simp
      obtain ⟨k,hk⟩ := hdis
      have he := invariant_zpow _ c hcol x k
      rw [hk,hS x (hn.1 x)] at he
      cases hc : c x <;> simp [hc] at he
    have hs : Nonempty S.free := by
      rcases hfree with ⟨i,hi⟩|⟨i,hi⟩
      · exact ⟨⟨i,(S.mem_free i).2 hi⟩⟩
      · have ht := Finset.card_pos.mpr ⟨i,(T.mem_free i).2 hi⟩
        rw [←hcnt] at ht
        exact (Finset.card_pos.mp ht).to_subtype
    obtain ⟨⟨a,ha⟩⟩ := hs
    have ht : 0<T.free.card := by rw [←hcnt];exact Finset.card_pos.mpr ⟨a,ha⟩
    obtain ⟨b,hb⟩ := Finset.card_pos.mp ht
    have hac : ∀ z,inOrbit (rot S T) a z := fun z => orbit_trans (orbit_symm (horb a)) (horb z)
    have ha' := (S.mem_free a).1 ha
    have hb' := (T.mem_free b).1 hb
    exact path_reflection_colored S T c a b hS hT ha' hb' hac (path_endpoint_same_color S T c a b hS hT ha' hb' hac)
  · exact cycle_reflection_colored S T c x hS hT hdis hc
end Orbit
end Sorting

#print axioms Sorting.Orbit.orbit_inverse
#print axioms Sorting.Orbit.unique_second_fixed
#print axioms Sorting.Orbit.trueSet
#print axioms Sorting.Orbit.falseSet
#print axioms Sorting.Orbit.true_mem
#print axioms Sorting.Orbit.false_mem
#print axioms Sorting.Orbit.fixed_color_count
#print axioms Sorting.Orbit.path_endpoint_same_color
#print axioms Sorting.Orbit.invariant_zpow
#print axioms Sorting.Orbit.component_reflection
