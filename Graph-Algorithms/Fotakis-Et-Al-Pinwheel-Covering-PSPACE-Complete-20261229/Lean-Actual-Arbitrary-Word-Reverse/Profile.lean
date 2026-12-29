import WindowVisits
namespace PinwheelGap
variable {I : Type*} [Fintype I] [DecidableEq I] {w k : ℕ}

def dayVisit (word : ℤ→Labels I w k) (T γ : ℤ) (i : I) (t u : ℤ) : Prop := word u=Sum.inl i ∧ Pinwheel.day T γ u=t

theorem day_iff (T γ u t : ℤ) (hT : 0<T) : Pinwheel.day T γ u=t ↔ γ+t*T≤u ∧ u<γ+(t+1)*T := by
  unfold Pinwheel.day
  constructor
  · intro h
    have h1 := Int.ediv_mul_le (u-γ) (ne_of_gt hT)
    have h2 := (Int.ediv_lt_iff_lt_mul hT).mp (show (u-γ)/T<t+1 by omega)
    rw [h] at h1; constructor <;> linarith
  · rintro ⟨h1,h2⟩
    have h3 := (Int.le_ediv_iff_mul_le hT).mpr (show t*T≤u-γ by linarith)
    have h4 := (Int.ediv_lt_iff_lt_mul hT).mpr (show u-γ<(t+1)*T by linarith)
    omega

omit [Fintype I] [DecidableEq I] in
theorem actual_profile (word : ℤ→Labels I w k) (P : ℕ) (hP : 0<P) (hp : Function.Periodic word (P:ℤ)) (i : I)
    (a : ℤ) (ha : word a=Sum.inl i) (T γ b : ℤ) (hT : 0<T) (hb : 0<b) (m : ℕ)
    (hday : ∀ j≤m,Pinwheel.day T γ (visit word P hP hp (Sum.inl i) a ha j)=Pinwheel.day T γ a+(j:ℤ)*b)
    (t : ℤ) (hlo : Pinwheel.day T γ a<t) (hhi : t<Pinwheel.day T γ (visit word P hP hp (Sum.inl i) a ha m)) :
    (Pinwheel.due (Pinwheel.day T γ a) b t ↔ ∃ u,dayVisit word T γ i t u) ∧
    (∀ u v,dayVisit word T γ i t u→dayVisit word T γ i t v→u=v) := by
  let v:=visit word P hP hp (Sum.inl i) a ha
  change t<Pinwheel.day T γ (v m) at hhi
  have hv := visits_strict word P hP hp (Sum.inl i) a ha
  have hm0 := Pinwheel.day_mono T γ hT
  have hget : ∀ u,dayVisit word T γ i t u→∃ j≤m,v j=u := by
    intro u hu
    have hua : a≤u := by by_contra! hh; have hh' := hm0 (le_of_lt hh); rw [hu.2] at hh'; omega
    have huz : u≤v m := by by_contra! hh; have hh' := hm0 (le_of_lt hh); rw [hu.2] at hh'; omega
    obtain ⟨j,hj⟩ := visits_complete word P hP hp (Sum.inl i) a ha u hu.1 hua
    change v j=u at hj
    refine ⟨j,?_,hj⟩
    by_contra! hh
    have hh' := hv hh
    change v m<v j at hh'
    omega
  have hh := Pinwheel.retained_profile v T γ b m hb (by simpa [v,visit_zero] using hday) t
    (by rw [show v 0=a from visit_zero _ _ _ _ _ _ _]; exact le_of_lt hlo) (le_of_lt hhi)
  constructor
  · constructor
    · intro hd
      obtain ⟨j,hj,_⟩ := hh.mp hd
      exact ⟨v j,visit_label _ _ _ _ _ _ _ _,hj.2⟩
    · rintro ⟨u,hu⟩
      obtain ⟨j,hj,he⟩ := hget u hu
      have hm := hday j hj
      change Pinwheel.day T γ (v j)=_ at hm
      rw [he] at hm
      have hd : Pinwheel.due (Pinwheel.day T γ a) b t := (Pinwheel.due_between _ _ _ m hb (le_of_lt hlo) (by have hh:=hday m le_rfl; change Pinwheel.day T γ (v m)=_ at hh; omega)).mpr ⟨j,hj,hu.2.symm.trans hm⟩
      exact hd
  · intro u z hu hz
    obtain ⟨j,hj,he⟩ := hget u hu
    obtain ⟨l,hl,he'⟩ := hget z hz
    have hh1 := hday j hj; have hh2 := hday l hl
    change Pinwheel.day T γ (v j)=_ at hh1
    change Pinwheel.day T γ (v l)=_ at hh2
    rw [he,hu.2] at hh1; rw [he',hz.2] at hh2
    have hjeq := Pinwheel.due_unique (Pinwheel.day T γ a) b hb (hh1.symm.trans hh2)
    exact he.symm.trans (by rw [hjeq]; exact he')
end PinwheelGap

#print axioms PinwheelGap.dayVisit
#print axioms PinwheelGap.day_iff
#print axioms PinwheelGap.actual_profile
