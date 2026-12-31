import VT.Rational

open scoped BigOperators
namespace VT
noncomputable section
attribute [local instance] Classical.propDecidable

theorem rational_approx (x ε : ℝ) (hε : 0<ε) : ∃ q : ℚ, |(q : ℝ)-x|<ε := by
  obtain ⟨q,h1,h2⟩ := exists_rat_btwn (show x-ε < x+ε by linarith)
  exact ⟨q,abs_lt.mpr ⟨by linarith,by linarith⟩⟩

def Solves {J : Type*} {n : ℕ} (A : J → Fin n → ℚ) (b : J → ℚ)
    (x : Fin n → ℝ) : Prop :=
  ∀ j, ∑ i, (A j i : ℝ)*x i = (b j : ℝ)

-- Elementary Gaussian elimination, preserving arbitrary proximity to the
-- original real solution. No rank or determinant assumption is needed.
theorem rational_solution_dense {J : Type*} {n : ℕ} (A : J → Fin n → ℚ) (b : J → ℚ)
    (x : Fin n → ℝ) (hx : Solves A b x) (ε : ℝ) (hε : 0<ε) :
    ∃ y : Fin n → ℚ, Solves A b (fun i => (y i : ℝ)) ∧
      ∀ i, |(y i : ℝ)-x i|<ε := by
  induction n generalizing b ε with
  | zero =>
    refine ⟨Fin.elim0,?_,fun i => Fin.elim0 i⟩
    intro j
    simpa using hx j
  | succ n ih =>
    by_cases hz : ∀ j, A j 0=0
    · let A' (j : J) (i : Fin n) := A j i.succ
      let x' (i : Fin n) := x i.succ
      have hx' : Solves A' b x' := by
        intro j
        have H := hx j
        simpa [Fin.sum_univ_succ,hz,A',x'] using H
      obtain ⟨z,hzsol,hzclose⟩ := ih A' b x' hx' ε hε
      obtain ⟨q,hq⟩ := rational_approx (x 0) ε hε
      refine ⟨Fin.cons q z,?_,?_⟩
      · intro j
        simpa [Fin.sum_univ_succ,hz,A'] using hzsol j
      · intro i
        exact Fin.cases (by simpa using hq) (fun j => by simpa [x'] using hzclose j) i
    · push Not at hz
      obtain ⟨p,hp⟩ := hz
      let c : ℝ := (A p 0 : ℝ)
      have hc : c ≠ 0 := Rat.cast_ne_zero.mpr hp
      let A' (j : J) (i : Fin n) := A j i.succ - A j 0/A p 0 * A p i.succ
      let b' (j : J) := b j - A j 0/A p 0 * b p
      let x' (i : Fin n) := x i.succ
      have hx' : Solves A' b' x' := by
        intro j
        have h1 := hx j
        have h2 := hx p
        rw [Fin.sum_univ_succ] at h1 h2
        simp only [A',b',x',Rat.cast_sub,Rat.cast_div,Rat.cast_mul,sub_mul,
          Finset.sum_sub_distrib,mul_assoc,← Finset.mul_sum]
        have hc' : (A p 0 : ℝ) ≠ 0 := hc
        field_simp [hc'] 
        linear_combination (A p 0 : ℝ)*h1 - (A j 0 : ℝ)*h2
      let S : ℝ := ∑ i : Fin n, |(A p i.succ : ℝ)|
      have hS : 0≤S := Finset.sum_nonneg fun _ _ => abs_nonneg _
      let δ : ℝ := min ε (ε*|c|/(S+1))
      have hδ : 0<δ := lt_min hε (div_pos (mul_pos hε (abs_pos.mpr hc)) (by linarith))
      have hδε : δ≤ε := min_le_left _ _
      have hδS : δ≤ε*|c|/(S+1) := min_le_right _ _
      obtain ⟨z,hzsol,hzclose⟩ := ih A' b' x' hx' δ hδ
      let q : ℚ := (b p-∑ i : Fin n, A p i.succ*z i)/A p 0
      have hq : (q : ℝ) = ((b p : ℝ)-∑ i : Fin n, (A p i.succ : ℝ)*(z i : ℝ))/c := by
        simp [q,c,Rat.cast_div,Rat.cast_sub,Rat.cast_sum,Rat.cast_mul]
      have hx0 : x 0 = ((b p : ℝ)-∑ i : Fin n, (A p i.succ : ℝ)*x' i)/c := by
        have H := hx p
        rw [Fin.sum_univ_succ] at H
        apply (eq_div_iff hc).2
        dsimp [c,x']
        linear_combination H
      have hclose0 : |(q : ℝ)-x 0|<ε := by
        rw [hq,hx0,← sub_div]
        have heq : (b p : ℝ) - (∑ i : Fin n, (A p i.succ : ℝ)*(z i : ℝ)) -
            ((b p : ℝ) - ∑ i : Fin n, (A p i.succ : ℝ)*x' i) =
            ∑ i : Fin n, (A p i.succ : ℝ)*(x' i-(z i : ℝ)) := by
          simp only [mul_sub,Finset.sum_sub_distrib]
          ring
        rw [heq,abs_div]
        apply (div_lt_iff₀ (abs_pos.mpr hc)).2
        calc
          _ ≤ ∑ i : Fin n, |(A p i.succ : ℝ)*(x' i-(z i : ℝ))| :=
            Finset.abs_sum_le_sum_abs _ _
          _ ≤ S*δ := by
            dsimp [S]
            rw [Finset.sum_mul]
            apply Finset.sum_le_sum
            intro i _
            rw [abs_mul,abs_sub_comm]
            exact mul_le_mul_of_nonneg_left (hzclose i).le (abs_nonneg _)
          _ < ε*|c| := by
            have H := (le_div_iff₀ (show 0<S+1 by linarith)).1 hδS
            nlinarith
      refine ⟨Fin.cons q z,?_,?_⟩
      · intro j
        rw [Fin.sum_univ_succ]
        simp only [Fin.cons_zero,Fin.cons_succ]
        rw [hq]
        have H := hzsol j
        simp only [A',b',Rat.cast_sub,Rat.cast_div,Rat.cast_mul,sub_mul,
          Finset.sum_sub_distrib,mul_assoc,← Finset.mul_sum] at H
        dsimp [c] at *
        linear_combination H
      · intro i
        exact Fin.cases (by simpa using hclose0) (fun j => by simpa [x'] using (hzclose j).trans_le hδε) i


theorem small_positive {I : Type*} [Fintype I] (x : I → ℝ) :
    ∃ ε : ℝ, 0<ε ∧ ∀ i, 0<x i → ε<x i := by
  classical
  have H (S : Finset I) : ∃ ε : ℝ, 0<ε ∧ ∀ i∈S, 0<x i → ε<x i := by
    induction S using Finset.induction_on with
    | empty => exact ⟨1,by norm_num,by simp⟩
    | @insert a S ha ih =>
      obtain ⟨ε,hε,h⟩ := ih
      let δ := if 0<x a then x a/2 else 1
      have hδ : 0<δ := by dsimp [δ]; split <;> linarith
      refine ⟨min ε δ,lt_min hε hδ,?_⟩
      intro i hi hpos
      rcases Finset.mem_insert.mp hi with rfl | hi
      · exact (min_le_right ε δ).trans_lt (by simp [δ,hpos])
      · exact (min_le_left ε δ).trans_lt (h i hi hpos)
  obtain ⟨ε,hε,h⟩ := H Finset.univ
  exact ⟨ε,hε,fun i => h i (Finset.mem_univ i)⟩

theorem cast_indicator (P : Prop) [Decidable P] :
    (((if P then 1 else 0) : ℚ) : ℝ) = if P then 1 else 0 := by
  split <;> simp_all

theorem rational_nonnegative_solution {J : Type*} {n : ℕ} (A : J → Fin n → ℚ)
    (b : J → ℚ) (x : Fin n → ℝ) (hx : Solves A b x) (hn : ∀ i, 0≤x i) :
    ∃ y : Fin n → ℚ, Solves A b (fun i => (y i : ℝ)) ∧ ∀ i, 0≤y i := by
  let A' : J ⊕ Fin n → Fin n → ℚ := fun j i =>
    match j with
    | .inl j => A j i
    | .inr z => if x z=0 ∧ i=z then 1 else 0
  let b' : J ⊕ Fin n → ℚ := fun j => j.elim b (fun _ => 0)
  have hx' : Solves A' b' x := by
    intro j
    cases j with
    | inl j => exact hx j
    | inr z =>
      by_cases hz : x z=0
      · simp [A',b',hz,cast_indicator,ite_mul,Finset.sum_ite_eq']
      · simp [A',b',hz]
  obtain ⟨ε,hε,hsmall⟩ := small_positive x
  obtain ⟨y,hy,hclose⟩ := rational_solution_dense A' b' x hx' ε hε
  refine ⟨y,fun j => hy (Sum.inl j),?_⟩
  intro i
  by_cases hz : x i=0
  · have H := hy (Sum.inr i)
    have hh : (y i : ℝ)=0 := by simpa [A',b',hz,cast_indicator,ite_mul,Finset.sum_ite_eq'] using H
    exact_mod_cast hh.ge
  · have hp : 0<x i := lt_of_le_of_ne (hn i) (Ne.symm hz)
    have H := abs_lt.mp (hclose i)
    have hh : (0 : ℝ)≤(y i : ℝ) := by linarith [hsmall i hp]
    exact_mod_cast hh

def RealBalanced {V W : Type*} (G : Graph V) (H : Graph W) : Prop :=
  ∃ (m : ℕ) (F : Fin m → Hom G H) (q : Fin m → ℝ),
    (∀ i, 0≤q i) ∧ (∑ i, q i)=1 ∧
      ∀ v v' h, (∑ i, if F i v=h then q i else 0) = ∑ i, if F i v'=h then q i else 0

theorem real_rational_balanced_iff {V W : Type*} (G : Graph V) (H : Graph W) :
    RealBalanced G H ↔ RationalBalanced G H := by
  constructor
  · rintro ⟨m,F,q,hq,hs,hb⟩
    let A : Option (V × V × W) → Fin m → ℚ := fun j i =>
      match j with
      | none => 1
      | some (v,v',h) => (if F i v=h then 1 else 0)-(if F i v'=h then 1 else 0)
    let b : Option (V × V × W) → ℚ := fun j => if j.isNone then 1 else 0
    have hx : Solves A b q := by
      intro j
      cases j with
      | none => simpa [A,b] using hs
      | some z =>
        obtain ⟨v,v',h⟩ := z
        simp only [A,b,Option.isNone]
        push_cast
        simp only [sub_mul,Finset.sum_sub_distrib,cast_indicator,ite_mul,one_mul,zero_mul]
        exact sub_eq_zero.mpr (hb v v' h)
    obtain ⟨y,hy,hyn⟩ := rational_nonnegative_solution A b q hx hq
    refine ⟨m,F,y,hyn,?_,?_⟩
    · have hh : (∑ i, (y i : ℝ))=1 := by simpa [A,b] using hy none
      exact_mod_cast hh
    · intro v v' h
      have H := hy (some (v,v',h))
      simp only [A,b,Option.isNone] at H
      push_cast at H
      simp only [sub_mul,Finset.sum_sub_distrib,cast_indicator,ite_mul,one_mul,zero_mul] at H
      have hh := sub_eq_zero.mp H
      apply Rat.cast_injective (α := ℝ)
      simpa only [Rat.cast_sum,apply_ite,Rat.cast_zero] using hh
  · rintro ⟨m,F,q,hq,hs,hb⟩
    refine ⟨m,F,fun i => (q i : ℝ),fun i => by change 0≤(q i : ℝ); exact_mod_cast hq i,?_,?_⟩
    · change ∑ i, (q i : ℝ) = 1
      exact_mod_cast hs
    · intro v v' h
      have H := congrArg (fun q : ℚ => (q : ℝ)) (hb v v' h)
      simpa only [Rat.cast_sum,apply_ite,Rat.cast_zero] using H

universe u
theorem source_finite_real_criterion {V W : Type u} [Nonempty V] [Fintype W]
    (G : Graph V) (H : Graph W) :
    (∃ (K : Type u) (_ : Finite K) (J : Graph K),
      Transitive J ∧ Nonempty (Hom G J) ∧ Nonempty (Hom J H)) ↔ RealBalanced G H := by
  rw [real_rational_balanced_iff]
  exact source_finite_rational_criterion G H

end
end VT

#print axioms VT.rational_approx
#print axioms VT.rational_solution_dense
#print axioms VT.small_positive
#print axioms VT.cast_indicator
#print axioms VT.rational_nonnegative_solution
#print axioms VT.real_rational_balanced_iff
#print axioms VT.source_finite_real_criterion
