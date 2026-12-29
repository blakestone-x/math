import Mathlib.Tactic

namespace HyperbolicCrossFormal

def rank (p : ℕ × ℕ) : ℕ := (p.1+p.2)^2+p.1

theorem degree_lt_rank_lt (p q : ℕ × ℕ) (h : p.1+p.2 < q.1+q.2) :
    rank p < rank q := by
  unfold rank
  have hsq := Nat.pow_le_pow_left (Nat.succ_le_of_lt h) 2
  have hsmall : (p.1+p.2)^2+p.1 < (p.1+p.2+1)^2 := by nlinarith
  exact hsmall.trans_le (hsq.trans (Nat.le_add_right _ _))

theorem rank_lt_iff (p q : ℕ × ℕ) :
    rank p < rank q ↔ p.1+p.2 < q.1+q.2 ∨
      (p.1+p.2 = q.1+q.2 ∧ p.1 < q.1) := by
  rcases lt_trichotomy (p.1+p.2) (q.1+q.2) with h|h|h
  · simp [h,degree_lt_rank_lt p q h]
  · unfold rank
    rw [h]
    simp
  · have hn := degree_lt_rank_lt q p h
    have hne : p.1+p.2 ≠ q.1+q.2 := ne_of_gt h
    simp [not_lt_of_ge h.le, hne,not_lt_of_ge hn.le]

theorem rank_injective : Function.Injective rank := by
  intro p q h
  have h1 : ¬ rank p < rank q := by omega
  have h2 : ¬ rank q < rank p := by omega
  rw [rank_lt_iff] at h1 h2
  push Not at h1 h2
  have hd : p.1+p.2 = q.1+q.2 := by omega
  have hp : p.1=q.1 := by have h3 := h1.2 hd; have h4 := h2.2 hd.symm; omega
  exact Prod.ext hp (by omega)

def plus (p q : ℕ × ℕ) : ℕ × ℕ := (p.1+q.1,p.2+q.2)

theorem rank_shift_lt (p q a : ℕ × ℕ) (h : rank p < rank q) :
    rank (plus p a) < rank (plus q a) := by
  rw [rank_lt_iff] at h ⊢
  unfold plus
  dsimp
  omega

variable {K : Type*} [Field K] {E : Type*} [AddCommGroup E] [Module K E]

def vector (U V : Module.End K E) (x : E) (p : ℕ × ℕ) : E :=
  (U^p.1 * V^p.2) x

def earlier (p : ℕ × ℕ) : Set (ℕ × ℕ) := {q | rank q < rank p}

def retained (U V : Module.End K E) (x : E) (p : ℕ × ℕ) : Prop :=
  vector U V x p ∉ Submodule.span K (vector U V x '' earlier p)

theorem shift_vector (U V : Module.End K E) (hUV : Commute U V)
    (x : E) (p a : ℕ × ℕ) :
    (U^a.1 * V^a.2) (vector U V x p) = vector U V x (plus p a) := by
  change ((U^a.1 * V^a.2) * (U^p.1 * V^p.2)) x = (U^(p.1+a.1) * V^(p.2+a.2)) x
  apply congrArg (fun T : Module.End K E => T x)
  rw [mul_assoc,
    ←mul_assoc (V^a.2) (U^p.1) (V^p.2),
    (hUV.symm.pow_pow a.2 p.1).eq,
    mul_assoc (U^p.1) (V^a.2) (V^p.2),
    ←mul_assoc, ←pow_add, ←pow_add, add_comm a.1 p.1, add_comm a.2 p.2]

theorem nonretained_shift (U V : Module.End K E) (hUV : Commute U V)
    (x : E) (p a : ℕ × ℕ) (h : ¬ retained U V x p) :
    ¬ retained U V x (plus p a) := by
  classical
  unfold retained at h ⊢
  push Not at h ⊢
  have hm : (U^a.1 * V^a.2) (vector U V x p) ∈
      Submodule.map (U^a.1 * V^a.2) (Submodule.span K (vector U V x '' earlier p)) :=
    Submodule.mem_map.mpr ⟨_,h,rfl⟩
  rw [shift_vector U V hUV, Submodule.map_span] at hm
  apply Submodule.span_mono _ hm
  rintro z ⟨w,⟨q,hq,rfl⟩,rfl⟩
  exact ⟨plus q a,rank_shift_lt q p a hq,(shift_vector U V hUV x q a).symm⟩

theorem retained_downward (U V : Module.End K E) (hUV : Commute U V)
    (x : E) (p q : ℕ × ℕ) (h1 : q.1 ≤ p.1) (h2 : q.2 ≤ p.2)
    (hp : retained U V x p) : retained U V x q := by
  by_contra hn
  have hh := nonretained_shift U V hUV x q (p.1-q.1,p.2-q.2) hn
  have he : plus q (p.1-q.1,p.2-q.2)=p := by
    apply Prod.ext <;> simp [plus] <;> omega
  rw [he] at hh
  exact hh hp

theorem finite_retained_independent (U V : Module.End K E) (x : E)
    (S : Finset (ℕ × ℕ)) (h : ∀ p ∈ S, retained U V x p) :
    LinearIndepOn K (vector U V x) (↑S : Set (ℕ × ℕ)) := by
  classical
  revert h
  refine Finset.strongInductionOn (p := fun S => (∀ p ∈ S, retained U V x p) →
    LinearIndepOn K (vector U V x) (↑S : Set (ℕ × ℕ))) S ?_
  intro S ih h
  by_cases hs : S.Nonempty
  · obtain ⟨p,hp,hmax⟩ := Finset.exists_mem_eq_sup' hs rank
    have hi := ih (S.erase p) (Finset.erase_ssubset hp)
      (fun q hq => h q (Finset.mem_of_mem_erase hq))
    have hsub : (vector U V x '' (↑(S.erase p) : Set (ℕ × ℕ))) ⊆
        vector U V x '' earlier p := by
      rintro z ⟨q,hq,rfl⟩
      have hh : q ∈ S.erase p := hq
      have hne := (Finset.mem_erase.mp hh).1
      have hle := Finset.le_sup' rank (Finset.mem_of_mem_erase hh)
      rw [hmax] at hle
      exact ⟨q,lt_of_le_of_ne hle (fun he => hne (rank_injective he)),rfl⟩
    have hn : vector U V x p ∉ Submodule.span K (vector U V x '' ↑(S.erase p)) :=
      fun hm => h p hp (Submodule.span_mono hsub hm)
    have hi' := hi.insert hn
    rw [←Finset.coe_insert,Finset.insert_erase hp] at hi'
    exact hi'
  · rw [Finset.not_nonempty_iff_eq_empty.mp hs]
    simpa only [Finset.coe_empty] using linearIndepOn_empty K (vector U V x)

theorem retained_cross [Module.Finite K E] (U V : Module.End K E) (hUV : Commute U V)
    (x : E) (p : ℕ × ℕ) (hp : retained U V x p) :
    (p.1+1)*(p.2+1) ≤ Module.finrank K E := by
  let S := Finset.range (p.1+1) ×ˢ Finset.range (p.2+1)
  have hi := finite_retained_independent U V x S (fun q hq => by
    have h := Finset.mem_product.mp hq
    exact retained_downward U V hUV x p q
      (by have hh := Finset.mem_range.mp h.1; omega)
      (by have hh := Finset.mem_range.mp h.2; omega) hp)
  have hcard := hi.fintype_card_le_finrank
  simpa [S,Finset.card_product] using hcard

def crossSet (N : ℕ) : Set (ℕ × ℕ) := {p | (p.1+1)*(p.2+1) ≤ N}

theorem cross_spans [Module.Finite K E]
    (U V : Module.End K E) (hUV : Commute U V) (x : E) :
    Submodule.span K (vector U V x '' crossSet (Module.finrank K E)) =
      Submodule.span K (Set.range (vector U V x)) := by
  apply le_antisymm
  · apply Submodule.span_mono
    rintro z ⟨p,hp,rfl⟩
    exact ⟨p,rfl⟩
  · apply Submodule.span_le.mpr
    rintro z ⟨p,rfl⟩
    induction p using (measure rank).wf.induction with
    | h p ih =>
      by_cases hp : retained U V x p
      · exact Submodule.subset_span ⟨p,retained_cross U V hUV x p hp,rfl⟩
      · have hm : vector U V x p ∈ Submodule.span K (vector U V x '' earlier p) := by
          unfold retained at hp
          exact Classical.not_not.mp hp
        apply (Submodule.span_le.mpr ?_) hm
        rintro z ⟨q,hq,rfl⟩
        exact ih q hq


def cyclic (U V : Module.End K E) (x : E) : Submodule K E :=
  Submodule.span K (Set.range (vector U V x))

theorem retained_cyclic_cross [Module.Finite K E]
    (U V : Module.End K E) (hUV : Commute U V)
    (x : E) (p : ℕ × ℕ) (hp : retained U V x p) :
    (p.1+1)*(p.2+1) ≤ Module.finrank K (cyclic U V x) := by
  let S := Finset.range (p.1+1) ×ˢ Finset.range (p.2+1)
  have hi := finite_retained_independent U V x S (fun q hq => by
    have h := Finset.mem_product.mp hq
    exact retained_downward U V hUV x p q
      (by have hh := Finset.mem_range.mp h.1; omega)
      (by have hh := Finset.mem_range.mp h.2; omega) hp)
  let f : (↑S : Set (ℕ × ℕ)) → cyclic U V x := fun q =>
    ⟨vector U V x q, Submodule.subset_span ⟨q,rfl⟩⟩
  have hf : LinearIndependent K f := LinearIndependent.of_comp (cyclic U V x).subtype hi
  have hcard := hf.fintype_card_le_finrank
  simpa [S,Finset.card_product] using hcard

theorem cyclic_cross_spans [Module.Finite K E]
    (U V : Module.End K E) (hUV : Commute U V) (x : E) :
    Submodule.span K (vector U V x '' crossSet (Module.finrank K (cyclic U V x))) =
      cyclic U V x := by
  unfold cyclic
  apply le_antisymm
  · apply Submodule.span_mono
    rintro z ⟨p,hp,rfl⟩
    exact ⟨p,rfl⟩
  · apply Submodule.span_le.mpr
    rintro z ⟨p,rfl⟩
    induction p using (measure rank).wf.induction with
    | h p ih =>
      by_cases hp : retained U V x p
      · exact Submodule.subset_span ⟨p,retained_cyclic_cross U V hUV x p hp,rfl⟩
      · have hm : vector U V x p ∈ Submodule.span K (vector U V x '' earlier p) := by
          unfold retained at hp
          exact Classical.not_not.mp hp
        apply (Submodule.span_le.mpr ?_) hm
        rintro z ⟨q,hq,rfl⟩
        exact ih q hq

theorem cross_sensor_zero [Module.Finite K E]
    {Y : Type*} [AddCommGroup Y] [Module K Y]
    (U V : Module.End K E) (hUV : Commute U V) (x : E)
    (C : E →ₗ[K] Y)
    (N : ℕ) (hN : Module.finrank K E ≤ N)
    (h : ∀ p ∈ crossSet N, C (vector U V x p) = 0) :
    ∀ p, C (vector U V x p) = 0 := by
  have hm : Submodule.span K (vector U V x '' crossSet (Module.finrank K E)) ≤ C.ker := by
    apply Submodule.span_le.mpr
    rintro z ⟨p,hp,rfl⟩
    exact LinearMap.mem_ker.mpr (h p (hp.trans hN))
  rw [cross_spans U V hUV x] at hm
  intro p
  exact LinearMap.mem_ker.mp (hm (Submodule.subset_span ⟨p,rfl⟩))

#print axioms retained_cyclic_cross
#print axioms cyclic_cross_spans
#print axioms cross_sensor_zero
#print axioms degree_lt_rank_lt
#print axioms rank_lt_iff
#print axioms rank_injective
#print axioms rank_shift_lt
#print axioms shift_vector
#print axioms nonretained_shift
#print axioms retained_downward
#print axioms finite_retained_independent
#print axioms retained_cross
#print axioms cross_spans
end HyperbolicCrossFormal
