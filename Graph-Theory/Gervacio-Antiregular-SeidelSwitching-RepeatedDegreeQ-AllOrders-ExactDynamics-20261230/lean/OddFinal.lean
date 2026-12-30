import OddLarge
import OddDynamics
import OddIso
namespace OddSwitchGraph
open EvenSwitchGraph SwitchingWalk

def oddT (m : ℕ) : ℕ :=
  if m ≤ 15 then smallT m else m.sqrt+oddExtra m.sqrt (m-m.sqrt*m.sqrt)

def oddP (m : ℕ) : ℕ := if m ≤ 15 then smallP m else 1

theorem odd_exact (m : ℕ) (hm : 0 < m) :
    0 < oddP m ∧ OddOrbit m (oddT m+oddP m)=OddOrbit m (oddT m) ∧
    ∀ i j : ℕ, i < j → (∀ u v, adjO (OddOrbit m i) u v=adjO (OddOrbit m j) u v) →
      oddT m ≤ i ∧ oddP m∣j-i := by
  unfold oddT oddP
  by_cases hs : m ≤ 15
  · simp only [if_pos hs]
    exact odd_small_exact m (by omega) hs
  · simp only [if_neg hs]
    obtain ⟨hk,hk1,hr⟩ := sqrt_parameters m hm
    have hk' : 4 ≤ m.sqrt := by
      have hb := Nat.lt_succ_sqrt m
      by_contra h
      have hc : m.sqrt.succ ≤ 4 := by omega
      nlinarith
    have hh := odd_large_exact m m.sqrt (m-m.sqrt*m.sqrt) hk' hk1 hr
    exact ⟨by decide,hh.1,fun i j hij he => ⟨hh.2 i j hij he,one_dvd _⟩⟩

theorem odd_iso_no_early {m i j : ℕ} (hm : 0 < m) (hij : i < j) {e : OV m ≃ OV m}
    (h : OddOrbitIso i j e) : oddT m ≤ i :=
  odd_iso_no_early_generic (fun a b hab he => ((odd_exact m hm).2.2 a b hab he).1) hij h

theorem odd_m2_iso : ∃ e : OV 2 ≃ OV 2, OddOrbitIso 2 1 e := by
  let a : OV 2 := some (⟨1,by decide⟩,false)
  refine ⟨Equiv.swap a none,?_⟩
  have h1 : OddOrbit 2 2=decode 2 (true,[(true,true),(true,false)]) := by
    have h := odd_small_trace 2 2 (by decide) (by decide) (by decide)
    rw [oddComp_eq] at h
    have hh := congrArg (decode 2) h
    rw [decode_encode] at hh
    exact hh
  have h2 : OddOrbit 2 1=decode 2 (true,[(false,false),(true,true)]) := by
    have h := odd_small_trace 2 1 (by decide) (by decide) (by decide)
    rw [oddComp_eq] at h
    have hh := congrArg (decode 2) h
    rw [decode_encode] at hh
    exact hh
  intro u v
  rw [h1,h2]
  fin_cases u <;> fin_cases v <;> decide

theorem odd_iso_exact (m : ℕ) (hm : 0 < m) :
    (∃ e : OV m ≃ OV m, OddOrbitIso (oddT m+1) (oddT m) e) ∧
    ∀ i j : ℕ, i < j → (∃ e : OV m ≃ OV m, OddOrbitIso i j e) → oddT m ≤ i := by
  constructor
  · by_cases h : m=2
    · subst m
      exact odd_m2_iso
    · have hp : oddP m=1 := by simp [oddP,smallP,h]
      refine ⟨Equiv.refl _,?_⟩
      intro u v
      have hh := (odd_exact m hm).2.1
      rw [hp] at hh
      simp only [Equiv.refl_apply,hh]
  · intro i j hij hex
    obtain ⟨e,he⟩ := hex
    exact odd_iso_no_early hm hij he

theorem odd_canonical_repeat_iff (m i j : ℕ) :
    (∀ u v, canonicalX (OddOrbit m i) u v=canonicalX (OddOrbit m j) u v) ↔
    (∀ u v, adjO (OddOrbit m i) u v=adjO (OddOrbit m j) u v) := by
  constructor
  · intro h u v
    have hh := h (labelOEquiv m u) (labelOEquiv m v)
    simpa [canonicalX] using hh
  · intro h u v
    exact h ((labelOEquiv m).symm u) ((labelOEquiv m).symm v)

theorem actual_odd_labelled_classification (m : ℕ) (hm : 0 < m) :
    0 < oddP m ∧ (∀ u v, canonicalX (OddOrbit m (oddT m+oddP m)) u v=canonicalX (OddOrbit m (oddT m)) u v) ∧
    ∀ i j : ℕ, i < j → (∀ u v, canonicalX (OddOrbit m i) u v=canonicalX (OddOrbit m j) u v) →
      oddT m ≤ i ∧ oddP m∣j-i := by
  have hh := odd_exact m hm
  refine ⟨hh.1,?_ ,?_⟩
  · intro u v; rw [hh.2.1]
  · intro i j hij he
    exact hh.2.2 i j hij ((odd_canonical_repeat_iff m i j).1 he)

theorem odd_canonical_iso_iff (m i j : ℕ) :
    (∃ e : Fin (2*m+1) ≃ Fin (2*m+1), ∀ u v, canonicalX (OddOrbit m i) u v=
      canonicalX (OddOrbit m j) (e u) (e v)) ↔
      ∃ e : OV m ≃ OV m, OddOrbitIso i j e := by
  constructor
  · rintro ⟨e,he⟩
    refine ⟨(labelOEquiv m).trans (e.trans (labelOEquiv m).symm),?_⟩
    intro u v
    have hh := he (labelOEquiv m u) (labelOEquiv m v)
    simpa [canonicalX] using hh
  · rintro ⟨e,he⟩
    refine ⟨(labelOEquiv m).symm.trans (e.trans (labelOEquiv m)),?_⟩
    intro u v
    have hh := he ((labelOEquiv m).symm u) ((labelOEquiv m).symm v)
    simpa [canonicalX] using hh

theorem actual_odd_iso_classification (m : ℕ) (hm : 0 < m) :
    (∃ e : Fin (2*m+1) ≃ Fin (2*m+1), ∀ u v,
      canonicalX (OddOrbit m (oddT m+1)) u v=canonicalX (OddOrbit m (oddT m)) (e u) (e v)) ∧
    ∀ i j : ℕ, i < j →
      (∃ e : Fin (2*m+1) ≃ Fin (2*m+1), ∀ u v,
        canonicalX (OddOrbit m i) u v=canonicalX (OddOrbit m j) (e u) (e v)) → oddT m ≤ i := by
  have hh := odd_iso_exact m hm
  exact ⟨(odd_canonical_iso_iff m _ _).2 hh.1,
    fun i j hij he => hh.2 i j hij ((odd_canonical_iso_iff m i j).1 he)⟩

theorem odd_singleton_fixed (n : ℕ) (u v : Fin (2*0+1)) :
    canonicalX (OddOrbit 0 n) u v=false := by
  have he : u=v := Fin.ext (by have hu := u.isLt; have hv := v.isLt; omega)
  subst v
  exact adjO_diag _ _

#print axioms odd_exact
#print axioms odd_iso_no_early
#print axioms odd_m2_iso
#print axioms odd_iso_exact
#print axioms odd_canonical_repeat_iff
#print axioms actual_odd_labelled_classification
#print axioms odd_canonical_iso_iff
#print axioms actual_odd_iso_classification
#print axioms odd_singleton_fixed

end OddSwitchGraph
