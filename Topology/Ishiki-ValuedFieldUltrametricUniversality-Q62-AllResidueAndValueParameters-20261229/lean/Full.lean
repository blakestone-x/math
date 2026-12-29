import Mathlib.Tactic
import Mathlib.Data.Set.Countable

namespace LeftFiniteObstruction

def PrefixAgree (x y : ℕ → Bool) (n : ℕ) : Prop :=
  ∀ i < n, x i=y i

theorem first_disagree_exists {x y : ℕ → Bool} (h : x ≠ y) :
    ∃ n, x n ≠ y n := by
  by_contra hh
  push Not at hh
  exact h (funext hh)

noncomputable def firstDisagree (x y : ℕ → Bool) (h : x ≠ y) : ℕ := by
  classical
  exact Nat.find (first_disagree_exists h)

theorem first_disagree_ne {x y : ℕ → Bool} (h : x ≠ y) :
    x (firstDisagree x y h) ≠ y (firstDisagree x y h) := by
  classical exact Nat.find_spec (first_disagree_exists h)

theorem first_disagree_prefix {x y : ℕ → Bool} (h : x ≠ y) :
    PrefixAgree x y (firstDisagree x y h) := by
  classical
  intro i hi
  by_contra hd
  have hh := Nat.find_min' (first_disagree_exists h) hd
  change firstDisagree x y h ≤ i at hh
  omega

theorem first_disagree_characterize {x y : ℕ → Bool} (h : x ≠ y) {n : ℕ}
    (hp : PrefixAgree x y n) (hd : x n ≠ y n) : firstDisagree x y h=n := by
  classical
  have hle : firstDisagree x y h ≤ n := Nat.find_min' (first_disagree_exists h) hd
  by_contra hh
  exact first_disagree_ne h (hp _ (by omega))

theorem first_disagree_symm {x y : ℕ → Bool} (h : x ≠ y) :
    firstDisagree y x h.symm=firstDisagree x y h := by
  apply first_disagree_characterize h.symm
  · intro i hi; exact (first_disagree_prefix h i hi).symm
  · exact (first_disagree_ne h).symm

theorem first_triangle {x y z : ℕ → Bool} (hxy : x ≠ y) (hyz : y ≠ z) (hxz : x ≠ z) :
    min (firstDisagree x y hxy) (firstDisagree y z hyz) ≤ firstDisagree x z hxz := by
  by_contra h
  have hh := lt_of_not_ge h
  have ha := first_disagree_prefix hxy _ (hh.trans_le (min_le_left _ _))
  have hb := first_disagree_prefix hyz _ (hh.trans_le (min_le_right _ _))
  exact first_disagree_ne hxz (ha.trans hb)

noncomputable def binaryDist (r : ℕ → ℝ) (x y : ℕ → Bool) : ℝ := by
  classical
  exact if h : x=y then 0 else r (firstDisagree x y h)

theorem binary_diag (r : ℕ → ℝ) (x : ℕ → Bool) : binaryDist r x x=0 := by
  simp [binaryDist]

theorem binary_offdiag (r : ℕ → ℝ) {x y : ℕ → Bool} (h : x ≠ y) :
    binaryDist r x y=r (firstDisagree x y h) := by simp [binaryDist,h]

theorem binary_symm (r : ℕ → ℝ) (x y : ℕ → Bool) : binaryDist r x y=binaryDist r y x := by
  by_cases h : x=y
  · subst y; rfl
  · rw [binary_offdiag r h,binary_offdiag r (Ne.symm h),first_disagree_symm h]

theorem binary_nonnegative (r : ℕ → ℝ) (hr : ∀ i, 0 ≤ r i) (x y : ℕ → Bool) :
    0 ≤ binaryDist r x y := by
  by_cases h : x=y
  · subst y; simp [binary_diag]
  · rw [binary_offdiag r h]; exact hr _

theorem binary_ultra (r : ℕ → ℝ) (hr : Antitone r) (hp : ∀ i, 0 ≤ r i)
    (x y z : ℕ → Bool) :
    binaryDist r x z ≤ max (binaryDist r x y) (binaryDist r y z) := by
  by_cases hxy : x=y
  · subst y; exact le_max_right _ _
  by_cases hyz : y=z
  · subst z; exact le_max_left _ _
  by_cases hxz : x=z
  · subst z; rw [binary_diag]; exact (binary_nonnegative r hp x y).trans (le_max_left _ _)
  rw [binary_offdiag r hxy,binary_offdiag r hyz,binary_offdiag r hxz]
  have ht := hr (first_triangle hxy hyz hxz)
  rcases le_total (firstDisagree x y hxy) (firstDisagree y z hyz) with h|h
  · rw [min_eq_left h] at ht; exact ht.trans (le_max_left _ _)
  · rw [min_eq_right h] at ht; exact ht.trans (le_max_right _ _)

theorem binary_uniform (r : ℕ → ℝ) (c : ℝ) (hr : ∀ i, c < r i)
    {x y : ℕ → Bool} (h : x ≠ y) : c < binaryDist r x y := by
  rw [binary_offdiag r h]; exact hr _

/-- A uniformly separated binary Cauchy sequence is eventually constant. -/
theorem binary_cauchy_eventually_constant (r : ℕ → ℝ) (c : ℝ) (hc : 0<c)
    (hr : ∀ i, c < r i) (u : ℕ → ℕ → Bool)
    (h : ∀ ε:ℝ, 0<ε → ∃ N, ∀ m n, N≤m → N≤n → binaryDist r (u m) (u n)<ε) :
    ∃ N, ∀ m≥N, u m=u N := by
  obtain ⟨N,hN⟩ := h c hc
  refine ⟨N,fun m hm => ?_⟩
  by_contra hne
  exact (not_lt_of_ge (binary_uniform r c hr hne).le) (hN m N hm le_rfl)

variable {Y A : Type*}

theorem digit_range_finite (bits : Y → ℕ → Bool) (digits : Y → ℕ → A)
    (h : ∀ y z n, PrefixAgree (bits y) (bits z) (n+1) → digits y n=digits z n)
    (n : ℕ) : (Set.range fun y => digits y n).Finite := by
  classical
  let B := {a : A // a ∈ Set.range (fun y => digits y n)}
  let rep : B → Y := fun a => Classical.choose a.property
  have hrep (a : B) : digits (rep a) n=a.val := Classical.choose_spec a.property
  let f : B → Fin (n+1) → Bool := fun a i => bits (rep a) i
  have hf : Function.Injective f := by
    intro a b hab
    apply Subtype.ext
    rw [← hrep a,← hrep b]
    apply h _ _ n
    intro i hi
    exact congrFun hab ⟨i,hi⟩
  exact Set.finite_coe_iff.mp (Finite.of_injective f hf)

theorem digit_injective (bits : Y → ℕ → Bool) (digits : Y → ℕ → A)
    (hb : Function.Injective bits)
    (hd : ∀ y z n, PrefixAgree (bits y) (bits z) n →
      bits y n≠bits z n → digits y n≠digits z n) :
    Function.Injective digits := by
  intro y z h
  by_contra hne
  have hbits : bits y ≠ bits z := fun hh => hne (hb hh)
  have hh := hd y z (firstDisagree _ _ hbits) (first_disagree_prefix hbits) (first_disagree_ne hbits)
  exact hh (congrFun h _)

theorem finite_support_slice (zero : A) (digits : Y → ℕ → A)
    (hf : Function.Injective digits) (hfinite : ∀ n, (Set.range fun y => digits y n).Finite)
    (N : ℕ) : {y : Y | ∀ n≥N, digits y n=zero}.Finite := by
  classical
  let S : Set Y := {y : Y | ∀ n≥N, digits y n=zero}
  let B (i : Fin N) := {a : A // a ∈ Set.range (fun y => digits y i)}
  letI (i : Fin N) : Finite (B i) := (hfinite i).to_subtype
  let f : S → (i : Fin N) → B i := fun y i => ⟨digits y.val i,⟨y.val,rfl⟩⟩
  have hinj : Function.Injective f := by
    intro y z h
    apply Subtype.ext
    apply hf
    funext n
    by_cases hn : n<N
    · exact congrArg Subtype.val (congrFun h ⟨n,hn⟩)
    · exact (y.property n (by omega)).trans (z.property n (by omega)).symm
  exact Set.finite_coe_iff.mp (Finite.of_injective f hinj)

theorem finite_support_countable (zero : A) (digits : Y → ℕ → A)
    (hf : Function.Injective digits) (hfinite : ∀ n, (Set.range fun y => digits y n).Finite)
    (hs : ∀ y, {n : ℕ | digits y n ≠ zero}.Finite) : Countable Y := by
  classical
  let S (N : ℕ) : Set Y := {y | ∀ n≥N, digits y n=zero}
  have hu : (⋃ N, S N)=Set.univ := by
    ext y
    simp only [Set.mem_iUnion, Set.mem_univ, iff_true]
    obtain ⟨M,hM⟩ := (hs y).exists_le
    refine ⟨M+1,fun n hn => ?_⟩
    by_contra hne
    have hh := hM n hne
    omega
  apply Set.countable_univ_iff.mp
  rw [← hu]
  exact Set.countable_iUnion fun N => (finite_support_slice zero digits hf hfinite N).countable

/-- Abstract binary obstruction, exactly the two prefix transfer conditions
    and the left-finite support property from the valued-field proof. -/
theorem binary_obstruction (zero : A) (bits : Y → ℕ → Bool) (digits : Y → ℕ → A)
    (hb : Function.Injective bits)
    (hprefix : ∀ y z n, PrefixAgree (bits y) (bits z) (n+1) → digits y n=digits z n)
    (hfirst : ∀ y z n, PrefixAgree (bits y) (bits z) n →
      bits y n≠bits z n → digits y n≠digits z n)
    (hs : ∀ y, {n : ℕ | digits y n ≠ zero}.Finite) : Countable Y :=
  finite_support_countable zero digits (digit_injective bits digits hb hfirst)
    (digit_range_finite bits digits hprefix) hs

/-- Actual valuation-coordinate transfer: a first-disagreement valuation
    forces the digits below it to agree and those at it to differ. -/
theorem valuation_obstruction (zero : A) (bits : Y → ℕ → Bool)
    (D : Y → ℝ → A) (v : Y → Y → ℝ) (g : ℕ → ℝ) (M : ℝ)
    (hb : Function.Injective bits) (hg : StrictMono g) (hbound : ∀ n, g n ≤ M)
    (hv : ∀ y z (hy : y≠z), v y z=g (firstDisagree (bits y) (bits z) (fun h => hy (hb h))))
    (hdBelow : ∀ y z t, y≠z → t<v y z → D y t=D z t)
    (hdAt : ∀ y z, y≠z → D y (v y z)≠D z (v y z))
    (hleft : ∀ y, {t : ℝ | t≤M ∧ D y t≠zero}.Finite) : Countable Y := by
  classical
  let digits : Y → ℕ → A := fun y n => D y (g n)
  apply binary_obstruction zero bits digits hb
  · intro y z n hp
    by_cases hy : y=z
    · subst z; rfl
    have hne : bits y ≠ bits z := fun h => hy (hb h)
    have hfd : n < firstDisagree (bits y) (bits z) hne := by
      by_contra h
      exact first_disagree_ne hne (hp _ (by omega))
    apply hdBelow y z _ hy
    rw [hv y z hy]
    exact hg hfd
  · intro y z n hp hn
    have hy : y≠z := fun h => hn (congrArg (fun y => bits y n) h)
    have hne : bits y ≠ bits z := fun h => hy (hb h)
    have hfd := first_disagree_characterize hne hp hn
    have hvn : v y z=g n := by rw [hv y z hy,hfd]
    have hh := hdAt y z hy
    rw [hvn] at hh
    exact hh
  · intro y
    apply Set.Finite.of_injOn (f:=g) (t:={t : ℝ | t≤M ∧ D y t≠zero})
    · intro n hn
      exact ⟨hbound n,hn⟩
    · exact hg.injective.injOn
    · exact hleft y

/-- Direct Cantor diagonal, so the full binary source cannot be countable. -/
theorem binary_not_countable : ¬ Countable (ℕ → Bool) := by
  intro hc
  letI := hc
  obtain ⟨f,hf⟩ := Countable.exists_injective_nat (ℕ → Bool)
  classical
  let inv : ℕ → ℕ → Bool := fun n =>
    if h : ∃ x, f x=n then Classical.choose h else fun _ => false
  have hinv (x : ℕ → Bool) : inv (f x)=x := by
    unfold inv
    rw [dif_pos ⟨x,rfl⟩]
    exact hf (Classical.choose_spec (show ∃ y, f y=f x from ⟨x,rfl⟩))
  let z : ℕ → Bool := fun n => !(inv n n)
  have hh := congrFun (hinv z) (f z)
  change inv (f z) (f z)= !(inv (f z) (f z)) at hh
  cases hz : inv (f z) (f z) <;> simp [hz] at hh

/-- Isometry into the valued-field digit model cannot hold on an uncountable
    source subset. The strictly antitone value-to-radius map covers η^{-g}. -/
theorem no_uncountable_isometry (zero : A) (bits : Y → ℕ → Bool)
    (D : Y → ℝ → A) (v : Y → Y → ℝ) (g : ℕ → ℝ) (M : ℝ)
    (rad : ℝ → ℝ) (hrad : StrictAnti rad)
    (hb : Function.Injective bits) (hg : StrictMono g) (hbound : ∀ n, g n ≤ M)
    (hiso : ∀ y z, y≠z → rad (v y z)=binaryDist (fun n => rad (g n)) (bits y) (bits z))
    (hdBelow : ∀ y z t, y≠z → t<v y z → D y t=D z t)
    (hdAt : ∀ y z, y≠z → D y (v y z)≠D z (v y z))
    (hleft : ∀ y, {t : ℝ | t≤M ∧ D y t≠zero}.Finite)
    (huncountable : ¬ Countable Y) : False := by
  apply huncountable
  apply valuation_obstruction zero bits D v g M hb hg hbound ?_ hdBelow hdAt hleft
  intro y z hy
  have hne : bits y ≠ bits z := fun h => hy (hb h)
  have hh := hiso y z hy
  rw [binary_offdiag _ hne] at hh
  exact hrad.injective hh

theorem no_full_binary_isometry (zero : A)
    (D : (ℕ → Bool) → ℝ → A) (v : (ℕ → Bool) → (ℕ → Bool) → ℝ)
    (g : ℕ → ℝ) (M : ℝ) (rad : ℝ → ℝ) (hrad : StrictAnti rad)
    (hg : StrictMono g) (hbound : ∀ n, g n ≤ M)
    (hiso : ∀ y z, y≠z → rad (v y z)=binaryDist (fun n => rad (g n)) y z)
    (hdBelow : ∀ y z t, y≠z → t<v y z → D y t=D z t)
    (hdAt : ∀ y z, y≠z → D y (v y z)≠D z (v y z))
    (hleft : ∀ y, {t : ℝ | t≤M ∧ D y t≠zero}.Finite) : False :=
  no_uncountable_isometry zero id D v g M rad hrad Function.injective_id hg hbound
    hiso hdBelow hdAt hleft binary_not_countable

#print axioms first_disagree_exists
#print axioms first_disagree_ne
#print axioms first_disagree_prefix
#print axioms first_disagree_characterize
#print axioms first_disagree_symm
#print axioms first_triangle
#print axioms binary_diag
#print axioms binary_offdiag
#print axioms binary_symm
#print axioms binary_nonnegative
#print axioms binary_ultra
#print axioms binary_uniform
#print axioms binary_cauchy_eventually_constant
#print axioms digit_range_finite
#print axioms digit_injective
#print axioms finite_support_slice
#print axioms finite_support_countable
#print axioms binary_obstruction
#print axioms valuation_obstruction
#print axioms binary_not_countable
#print axioms no_uncountable_isometry
#print axioms no_full_binary_isometry
end LeftFiniteObstruction
