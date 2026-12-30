import OddEarly
import IsoPre
namespace OddSwitchGraph
open EvenSwitchGraph SwitchingWalk

def OddOrbitIso {m : ℕ} (i j : ℕ) (e : OV m ≃ OV m) : Prop :=
    ∀ u v, adjO (OddOrbit m i) u v=adjO (OddOrbit m j) (e u) (e v)

theorem odd_iso_degree {m : ℕ} (x y : OV m → Bool) (e : OV m ≃ OV m)
    (h : ∀ u v, adjO x u v=adjO y (e u) (e v)) (u : OV m) :
    degreeO x u=degreeO y (e u) := by
  unfold degreeO
  calc
    _ = ∑ v : OV m, weight (adjO y (e u) (e v)) := by
      apply Finset.sum_congr rfl
      intro v _
      rw [h]
    _ = _ := e.sum_comp (fun v => weight (adjO y (e u) v))

theorem odd_repeated_iso {m : ℕ} (x y : OV m → Bool) (e : OV m ≃ OV m)
    (h : ∀ u v, adjO x u v=adjO y (e u) (e v)) (u : OV m) :
    RepeatedO x u ↔ RepeatedO y (e u) := by
  constructor
  · rintro ⟨v,hv,hd⟩
    exact ⟨e v,fun he => hv (e.injective he),by rw [← odd_iso_degree x y e h,← odd_iso_degree x y e h,hd]⟩
  · rintro ⟨v,hv,hd⟩
    obtain ⟨w,rfl⟩ := e.surjective v
    exact ⟨w,fun he => hv (congrArg e he),by rw [odd_iso_degree x y e h,odd_iso_degree x y e h,hd]⟩

theorem odd_Q_iso {m : ℕ} (x y : OV m → Bool) (e : OV m ≃ OV m)
    (h : ∀ u v, adjO x u v=adjO y (e u) (e v)) :
    ∀ u v, QAdjO x u v=QAdjO y (e u) (e v) := by
  classical
  intro u v
  unfold QAdjO
  rw [h u v]
  congr 1 <;> apply Bool.eq_iff_iff.mpr <;> simp [odd_repeated_iso x y e h]

theorem OddOrbitIso.shift {m i j : ℕ} {e : OV m ≃ OV m} (h : OddOrbitIso i j e) (n : ℕ) :
    OddOrbitIso (i+n) (j+n) e := by
  induction n with
  | zero => simpa using h
  | succ n ih =>
    intro u v
    rw [Nat.add_succ,Nat.add_succ,OddOrbit,OddOrbit,← gaugeStep_actual,← gaugeStep_actual]
    exact odd_Q_iso _ _ e ih u v

theorem OddOrbitIso.trans {m i j k : ℕ} {e f : OV m ≃ OV m}
    (h : OddOrbitIso i j e) (h' : OddOrbitIso j k f) :
    OddOrbitIso i k (e.trans f) := by
  intro u v
  exact (h u v).trans (h' (e u) (e v))

theorem OddOrbitIso.step_power {m i q : ℕ} {e : Equiv.Perm (OV m)}
    (h : OddOrbitIso i (i+q) e) (n : ℕ) :
    OddOrbitIso i (i+q*n) (e^n) := by
  induction n with
  | zero => intro u v; simp
  | succ n ih =>
    have h' := h.shift (q*n)
    have hh : OddOrbitIso (i+q*n) (i+q*(n+1)) e := by
      convert h' using 1; ring
    have hc := ih.trans hh
    rw [pow_succ']
    exact hc

theorem odd_iso_no_early_generic {m i j t : ℕ} (htrace : ∀ a b : ℕ, a < b → (∀ u v, adjO (OddOrbit m a) u v=adjO (OddOrbit m b) u v) → t ≤ a)
    (hij : i < j) {e : OV m ≃ OV m} (h : OddOrbitIso i j e) : t ≤ i := by
  let q := j-i
  have hq : 0 < q := by dsimp [q]; omega
  have hh : OddOrbitIso i (i+q) e := by simpa only [show i+q=j by dsimp [q]; omega] using h
  obtain ⟨n,hn,he⟩ := finite_perm_power_one e
  have hp := hh.step_power n
  rw [he] at hp
  have hret : ∀ u v, adjO (OddOrbit m i) u v=adjO (OddOrbit m (i+q*n)) u v := by
    intro u v
    simpa using hp u v
  exact htrace i (i+q*n) (by have := Nat.mul_pos hq hn; omega) hret

#print axioms odd_iso_degree
#print axioms odd_repeated_iso
#print axioms odd_Q_iso
#print axioms OddOrbitIso.shift
#print axioms OddOrbitIso.trans
#print axioms OddOrbitIso.step_power
#print axioms odd_iso_no_early_generic

end OddSwitchGraph
