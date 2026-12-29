import Visits
open scoped BigOperators
namespace PinwheelGap
variable {I : Type*} [Fintype I] [DecidableEq I] {w k : ℕ}

omit [Fintype I] in
theorem step_at_visit (word : ℤ→Labels I w k) (P : ℕ) (hP : 0<P) (hp : Function.Periodic word (P:ℤ))
    (T : ℕ) (b : I→ℕ) (i : I) (a : ℤ) (ha : word a=Sum.inl i) (j : ℕ) :
    let v:=visit word P hP hp (Sum.inl i) a ha
    (deviationAt word P hP hp T b (residue P hP (v j)):ℤ)=|v (j+1)-v j-(T:ℤ)*b i| := by
  dsimp
  let v:=visit word P hP hp (Sum.inl i) a ha
  let r := (residue P hP (v j)).val
  have hri : word r=Sum.inl i := by rw [show (r:ℤ)=v j%(P:ℤ) from residue_cast P hP (v j),word_mod word P hp]; exact visit_label _ _ _ _ _ _ _ _
  have hmod : (r:ℤ)%(P:ℤ)=v j%(P:ℤ) := by rw [show (r:ℤ)=v j%(P:ℤ) from residue_cast P hP (v j),Int.emod_emod]
  have hg := gap_mod word P hP hp (Sum.inl i) r (v j) hri (visit_label _ _ _ _ _ _ _ _) hmod
  have he : v (j+1)-v j=(gap word P hP hp (Sum.inl i) r:ℤ) := by
    change visit word P hP hp (Sum.inl i) a ha (j+1)-visit word P hP hp (Sum.inl i) a ha j=_
    rw [visit_succ,←hg]; ring
  change (((actualAt word P hP hp r-nominalAt word T b r)+(nominalAt word T b r-actualAt word P hP hp r):ℕ):ℤ)=|v (j+1)-v j-(T:ℤ)*b i|
  rw [he]
  simp [actualAt,nominalAt,hri]
  by_cases h : gap word P hP hp (Sum.inl i) r≤T*b i
  · rw [Nat.sub_eq_zero_of_le h,Int.natCast_zero,zero_add,Int.ofNat_sub h]
    have hh : (gap word P hP hp (Sum.inl i) r:ℤ)≤(T:ℤ)*b i := by exact_mod_cast h
    rw [abs_of_nonpos (by linarith)]
    push_cast; ring
  · have hh : T*b i≤gap word P hP hp (Sum.inl i) r := by omega
    rw [Nat.sub_eq_zero_of_le hh,Int.natCast_zero,add_zero,Int.ofNat_sub hh]
    have hh' : (T:ℤ)*b i≤(gap word P hP hp (Sum.inl i) r:ℤ) := by exact_mod_cast hh
    rw [abs_of_nonneg (by linarith)]
    push_cast; ring

omit [Fintype I] in
theorem window_visit_deviation (word : ℤ→Labels I w k) (P : ℕ) (hP : 0<P) (hp : Function.Periodic word (P:ℤ)) [NeZero P]
    (T : ℕ) (b : I→ℕ) (i : I) (a : ℤ) (ha : word a=Sum.inl i) (m W E : ℕ) (s : Fin P)
    (ha0 : (s.val:ℤ)≤a) (hlast : visit word P hP hp (Sum.inl i) a ha m<(s.val:ℤ)+W)
    (hgood : Pinwheel.windowDev (deviationAt word P hP hp T b) W s≤E) :
    ∑ j∈Finset.range m,|visit word P hP hp (Sum.inl i) a ha (j+1)-visit word P hP hp (Sum.inl i) a ha j-(T:ℤ)*b i|≤(E:ℤ) := by
  let v:=visit word P hP hp (Sum.inl i) a ha
  let f : ℕ→ℕ := fun j=>(v j-(s.val:ℤ)).toNat
  have hv := visits_strict word P hP hp (Sum.inl i) a ha
  have hf0 : ∀ j, (s.val:ℤ)≤v j := fun j=>ha0.trans (by have h := hv.monotone (Nat.zero_le j); rw [visit_zero] at h; exact h)
  have hf : ∀ j, (f j:ℤ)=v j-(s.val:ℤ) := fun j=>Int.toNat_of_nonneg (by have hh:=hf0 j; omega)
  have hinj : (Finset.range m : Set ℕ).InjOn f := by
    intro j _ l _ he
    apply hv.injective
    have h := congrArg (fun t:ℕ=>(t:ℤ)) he
    change (f j:ℤ)=(f l:ℤ) at h
    rw [hf,hf] at h
    change v j=v l
    linarith
  have hmap : (Finset.range m).image f⊆Finset.range W := by
    intro l hl
    obtain ⟨j,hj,rfl⟩ := Finset.mem_image.mp hl
    have hj' := Finset.mem_range.mp hj
    have hh := hv.monotone (Nat.le_of_lt hj')
    have hcast := hf j
    change v j≤v m at hh
    change v m < (s.val:ℤ)+W at hlast
    exact Finset.mem_range.mpr (by omega)
  have hdev : ∀ j, |v (j+1)-v j-(T:ℤ)*b i|=(deviationAt word P hP hp T b (Pinwheel.stepSlot s (f j)):ℤ) := by
    intro j
    have he : residue P hP (v j)=Pinwheel.stepSlot s (f j) := by
      calc
        _ = residue P hP ((s.val:ℤ)+f j) := by congr 1; have hh:=hf j; omega
        _ = _ := by rw [residue_step,residue_id]
    rw [←he]
    exact (step_at_visit word P hP hp T b i a ha j).symm
  change ∑ j∈Finset.range m,|v (j+1)-v j-(T:ℤ)*b i|≤E
  simp_rw [hdev]
  rw [←Nat.cast_sum]
  have hsum : ∑ j∈Finset.range m,deviationAt word P hP hp T b (Pinwheel.stepSlot s (f j)) ≤ Pinwheel.windowDev (deviationAt word P hP hp T b) W s := by
    calc
      _ = ∑ j∈(Finset.range m).image f,deviationAt word P hP hp T b (Pinwheel.stepSlot s j) := (Finset.sum_image hinj).symm
      _ ≤ _ := Finset.sum_le_sum_of_subset hmap
  exact_mod_cast hsum.trans hgood
end PinwheelGap

#print axioms PinwheelGap.step_at_visit
#print axioms PinwheelGap.window_visit_deviation
