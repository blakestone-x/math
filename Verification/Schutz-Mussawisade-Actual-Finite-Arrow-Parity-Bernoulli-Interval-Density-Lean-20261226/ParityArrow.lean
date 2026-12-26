import Mathlib.Data.ZMod.Basic
import Mathlib.Data.Fintype.Pi
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic

open scoped BigOperators
namespace ParityArrow

variable {V : Type*} [DecidableEq V] [Fintype V]

abbrev Config (V : Type*) := V → ZMod 2

structure Arrow (V : Type*) where
  src : V
  dst : V
  ne : src ≠ dst

def particle (e : Arrow V) (x : Config V) (i : V) : ZMod 2 :=
  if i=e.src then 0 else if i=e.dst then x i+x e.src else x i

def mark (e : Arrow V) (m : Config V) (i : V) : ZMod 2 :=
  if i=e.src then m e.dst else m i

def pair (m x : Config V) : ZMod 2 :=
  ∑ i, m i*x i

theorem arrow_dual (e : Arrow V) (m x : Config V) :
    pair m (particle e x) = pair (mark e m) x := by
  classical
  have hp (i : V) : particle e x i =
      x i-(if i=e.src then x e.src else 0)+(if i=e.dst then x e.src else 0) := by
    by_cases hs : i=e.src
    · subst i
      simp [particle, e.ne]
    · by_cases hd : i=e.dst <;> simp [particle, hs, hd, e.ne.symm]
  have hm (i : V) : mark e m i =
      m i+(if i=e.src then m e.dst-m e.src else 0) := by
    by_cases hs : i=e.src <;> simp [mark, hs]
  unfold pair
  simp_rw [hp, hm, mul_add, mul_sub, add_mul, mul_ite, ite_mul,
    mul_zero, zero_mul, Finset.sum_add_distrib, Finset.sum_sub_distrib]
  simp
  ring

def particles (es : List (Arrow V)) (x : Config V) : Config V :=
  match es with
  | [] => x
  | e::rest => particles rest (particle e x)

def marks (es : List (Arrow V)) (m : Config V) : Config V :=
  match es with
  | [] => m
  | e::rest => mark e (marks rest m)

theorem path_dual (es : List (Arrow V)) (m x : Config V) :
    pair m (particles es x) = pair (marks es m) x := by
  induction es generalizing x with
  | nil => rfl
  | cons e rest ih => simp only [particles, marks, ih, arrow_dual]

def singletonMark (a : V) (i : V) : ZMod 2 := if i=a then 1 else 0

theorem singleton_pair (a : V) (x : Config V) :
    pair (singletonMark a) x = x a := by simp [pair, singletonMark, ite_mul]

noncomputable def sign (x : ZMod 2) : ℝ := if x=0 then 1 else -1

noncomputable def occupy (x : ZMod 2) : ℝ := if x=0 then 0 else 1

theorem sign_add (x y : ZMod 2) : sign (x+y)=sign x*sign y := by
  have hx : x=0 ∨ x=1 := by fin_cases x <;> first | exact Or.inl rfl | exact Or.inr rfl
  have hy : y=0 ∨ y=1 := by fin_cases y <;> first | exact Or.inl rfl | exact Or.inr rfl
  rcases hx with rfl | rfl <;> rcases hy with rfl | rfl
  · simp [sign]
  · simp [sign]
  · simp [sign]
  · rw [show (1:ZMod 2)+1=0 by rfl]
    simp [sign]

theorem sign_occupy (x : ZMod 2) : sign x = 1-2*occupy x := by
  by_cases h : x=0 <;> norm_num [sign, occupy, h]

theorem sign_sum {I : Type*} (s : Finset I) (f : I → ZMod 2) :
    sign (∑ i ∈ s, f i) = ∏ i ∈ s, sign (f i) := by
  classical
  induction s using Finset.induction_on with
  | empty => simp [sign]
  | insert i s hi ih => simp [Finset.sum_insert hi, Finset.prod_insert hi, sign_add, ih]

noncomputable def bernoulliWeight (p : V → ℝ) (x : Config V) : ℝ :=
  ∏ i, if x i=0 then 1-p i else p i

theorem bernoulli_total (p : V → ℝ) : ∑ x : Config V, bernoulliWeight p x = 1 := by
  classical
  unfold bernoulliWeight
  rw [← Fintype.prod_sum (fun (i : V) (a : ZMod 2) => if a=0 then 1-p i else p i)]
  apply Finset.prod_eq_one
  intro i _
  change (∑ a : ZMod 2, if a=0 then 1-p i else p i)=1
  change (∑ a : Fin 2, if a=0 then 1-p i else p i)=1
  simp [Fin.sum_univ_succ]

theorem bernoulli_sign (p : V → ℝ) (m : Config V) :
    ∑ x : Config V, bernoulliWeight p x * sign (pair m x) =
      ∏ i, if m i=0 then 1 else 1-2*p i := by
  classical
  simp only [bernoulliWeight, pair, sign_sum, ← Finset.prod_mul_distrib]
  rw [← Fintype.prod_sum (fun (i : V) (a : ZMod 2) => (if a=0 then 1-p i else p i)*sign (m i*a))]
  apply Finset.prod_congr rfl
  intro i _
  change (∑ a : ZMod 2, (if a=0 then 1-p i else p i)*sign (m i*a)) =
      if m i=0 then 1 else 1-2*p i
  have h : m i=0 ∨ m i=1 := by
    generalize m i = b; fin_cases b <;> first | exact Or.inl rfl | exact Or.inr rfl
  rcases h with h | h
  · rw [h]
    simp [sign]
    change (∑ a : Fin 2, if a=0 then 1-p i else p i)=1
    simp [Fin.sum_univ_succ]
  · rw [h]
    simp only [one_mul, sign, show (1:ZMod 2) ≠ 0 by decide, if_false]
    change (∑ a : Fin 2, (if a=0 then 1-p i else p i)*(if a=0 then 1 else -1))=1-2*p i
    simp [Fin.sum_univ_succ]
    ring

theorem path_density_identity (es : List (Arrow V)) (a : V) (p : V → ℝ) :
    2*(∑ x : Config V, bernoulliWeight p x * occupy (particles es x a)) =
      1 - ∏ i, if marks es (singletonMark a) i = 0 then 1 else 1-2*p i := by
  classical
  have h := bernoulli_sign p (marks es (singletonMark a))
  simp_rw [← path_dual, singleton_pair, sign_occupy, mul_sub, mul_one,
    Finset.sum_sub_distrib] at h
  rw [bernoulli_total] at h
  have hh : ∑ x : Config V, bernoulliWeight p x * (2*occupy (particles es x a)) =
      2 * ∑ x : Config V, bernoulliWeight p x * occupy (particles es x a) := by
    rw [Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro x _
    ring
  rw [hh] at h
  linarith

def intervalMark {n : ℕ} (a b : ℕ) (i : Fin n) : ZMod 2 :=
  if a ≤ i.val ∧ i.val < b then 1 else 0

theorem right_interval_nat (a b s i : ℕ) (hab : a < b) :
    (if i=s then (if a ≤ s+1 ∧ s+1 < b then (1:ZMod 2) else 0)
      else if a ≤ i ∧ i < b then 1 else 0) =
    (if s+1=a then (if a-1 ≤ i ∧ i < b then 1 else 0)
      else if s+1=b then (if a ≤ i ∧ i < b-1 then 1 else 0)
      else if a ≤ i ∧ i < b then 1 else 0) := by
  split_ifs <;> try rfl
  all_goals
    exfalso
    omega

theorem left_interval_nat (a b d i : ℕ) (hab : a < b) :
    (if i=d+1 then (if a ≤ d ∧ d < b then (1:ZMod 2) else 0)
      else if a ≤ i ∧ i < b then 1 else 0) =
    (if d+1=a then (if a+1 ≤ i ∧ i < b then 1 else 0)
      else if d+1=b then (if a ≤ i ∧ i < b+1 then 1 else 0)
      else if a ≤ i ∧ i < b then 1 else 0) := by
  split_ifs <;> try rfl
  all_goals
    exfalso
    omega

theorem right_arrow_interval {n a b : ℕ} (e : Arrow (Fin n)) (hab : a < b)
    (he : e.dst.val=e.src.val+1) :
    mark e (intervalMark a b) =
      if e.dst.val=a then intervalMark (a-1) b
      else if e.dst.val=b then intervalMark a (b-1)
      else intervalMark a b := by
  funext i
  simpa only [mark, intervalMark, ite_apply, Fin.ext_iff, he] using
    right_interval_nat a b e.src.val i.val hab

theorem left_arrow_interval {n a b : ℕ} (e : Arrow (Fin n)) (hab : a < b)
    (he : e.src.val=e.dst.val+1) :
    mark e (intervalMark a b) =
      if e.src.val=a then intervalMark (a+1) b
      else if e.src.val=b then intervalMark a (b+1)
      else intervalMark a b := by
  funext i
  simpa only [mark, intervalMark, ite_apply, Fin.ext_iff, he] using
    left_interval_nat a b e.dst.val i.val hab

omit [Fintype V] in
theorem empty_mark_stays_empty (e : Arrow V) : mark e (fun _ => 0) = fun _ => 0 := by
  funext i
  simp [mark]

omit [Fintype V] in
theorem marks_empty (es : List (Arrow V)) : marks es (fun _ => 0) = fun _ => 0 := by
  induction es with
  | nil => rfl
  | cons e rest ih => simp [marks, ih, empty_mark_stays_empty]

theorem homogeneous_density (es : List (Arrow V)) (a : V) (p : ℝ) :
    2*(∑ x : Config V, bernoulliWeight (fun _ => p) x * occupy (particles es x a)) =
      1-(1-2*p)^((Finset.univ.filter
        (fun i : V => marks es (singletonMark a) i ≠ 0)).card) := by
  rw [path_density_identity]
  congr 1
  have h : (∏ i : V, if marks es (singletonMark a) i = 0 then 1 else 1-2*p) =
      ∏ i ∈ Finset.univ.filter (fun i : V => marks es (singletonMark a) i ≠ 0), (1-2*p) := by
    rw [Finset.prod_filter]
    apply Finset.prod_congr rfl
    intro i _
    by_cases h : marks es (singletonMark a) i=0 <;> simp [h]
  rw [h, Finset.prod_const]

theorem interval_empty {n : ℕ} (a : ℕ) :
    intervalMark (n:=n) a a = fun _ => 0 := by
  funext i
  simp only [intervalMark, if_neg (by omega : ¬(a ≤ i.val ∧ i.val < a))]

theorem singleton_is_interval {n : ℕ} (a : Fin n) :
    singletonMark a = intervalMark a.val (a.val+1) := by
  funext i
  simp only [singletonMark, intervalMark, Fin.ext_iff]
  have h : i.val = a.val ↔ a.val ≤ i.val ∧ i.val < a.val+1 := by omega
  simp only [h]

theorem marks_preserve_interval {n : ℕ} (es : List (Arrow (Fin n)))
    (hadj : ∀ e ∈ es, e.dst.val=e.src.val+1 ∨ e.src.val=e.dst.val+1)
    {a b : ℕ} (hab : a ≤ b) (hbn : b ≤ n) :
    ∃ c d : ℕ, c ≤ d ∧ d ≤ n ∧ marks es (intervalMark a b) = intervalMark c d := by
  induction es with
  | nil => exact ⟨a,b,hab,hbn,rfl⟩
  | cons e es ih =>
    have htail : ∀ f ∈ es, f.dst.val=f.src.val+1 ∨ f.src.val=f.dst.val+1 :=
      fun f hf => hadj f (List.mem_cons_of_mem e hf)
    obtain ⟨c,d,hcd,hdn,heq⟩ := ih htail
    have he := hadj e (List.mem_cons_self)
    simp only [marks, heq]
    by_cases hsame : c=d
    · subst d
      refine ⟨c,c,le_rfl,hdn,?_⟩
      rw [interval_empty, empty_mark_stays_empty]
    · have hlt : c<d := by omega
      rcases he with hright | hleft
      · rw [right_arrow_interval e hlt hright]
        by_cases h1 : e.dst.val=c
        · rw [if_pos h1]
          exact ⟨c-1,d,by omega,hdn,rfl⟩
        · rw [if_neg h1]
          by_cases h2 : e.dst.val=d
          · rw [if_pos h2]
            exact ⟨c,d-1,by omega,by omega,rfl⟩
          · rw [if_neg h2]
            exact ⟨c,d,hcd,hdn,rfl⟩
      · rw [left_arrow_interval e hlt hleft]
        by_cases h1 : e.src.val=c
        · rw [if_pos h1]
          exact ⟨c+1,d,by omega,hdn,rfl⟩
        · rw [if_neg h1]
          by_cases h2 : e.src.val=d
          · rw [if_pos h2]
            exact ⟨c,d+1,by omega,by have := e.src.isLt; omega,rfl⟩
          · rw [if_neg h2]
            exact ⟨c,d,hcd,hdn,rfl⟩

theorem interval_mark_card {n a b : ℕ} (hab : a ≤ b) (hbn : b ≤ n) :
    ((Finset.univ : Finset (Fin n)).filter (fun i => intervalMark a b i ≠ 0)).card = b-a := by
  classical
  have hm (i : Fin n) : intervalMark a b i ≠ 0 ↔ a ≤ i.val ∧ i.val < b := by
    by_cases h : a ≤ i.val ∧ i.val < b <;> simp [intervalMark,h]
  symm
  rw [← Finset.card_range (b-a)]
  apply Finset.card_bij (fun k hk => (⟨a+k,by have := Finset.mem_range.mp hk; omega⟩ : Fin n))
  · intro k hk
    have hg := Finset.mem_range.mp hk
    exact Finset.mem_filter.mpr ⟨Finset.mem_univ _, (hm _).mpr (by dsimp; omega)⟩
  · intro k hk l hl hkl
    have hh := congrArg Fin.val hkl
    dsimp at hh
    omega
  · intro i hi
    have hI := (hm i).mp (Finset.mem_filter.mp hi).2
    refine ⟨i.val-a,Finset.mem_range.mpr (by omega),?_⟩
    apply Fin.ext
    dsimp
    omega

/-- Exact occupancy identity for any deterministic nearest-neighbor graphical history
and homogeneous Bernoulli initial configuration. The reversed dual interval
may be empty; its surviving length determines the density. -/
theorem finite_line_density {n : ℕ} (es : List (Arrow (Fin n))) (a : Fin n) (p : ℝ)
    (hadj : ∀ e ∈ es, e.dst.val=e.src.val+1 ∨ e.src.val=e.dst.val+1) :
    ∃ c d : ℕ, c ≤ d ∧ d ≤ n ∧
      marks es (singletonMark a) = intervalMark c d ∧
      2*(∑ x : Config (Fin n), bernoulliWeight (fun _ => p) x * occupy (particles es x a)) =
        1-(1-2*p)^(d-c) := by
  have hh : a.val+1 ≤ n := by have := a.isLt; omega
  obtain ⟨c,d,hcd,hdn,heq⟩ := marks_preserve_interval es hadj
    (a:=a.val) (b:=a.val+1) (by omega) hh
  have hdual : marks es (singletonMark a) = intervalMark c d := by
    rw [singleton_is_interval, heq]
  refine ⟨c,d,hcd,hdn,hdual,?_⟩
  rw [homogeneous_density, hdual, interval_mark_card hcd hdn]

omit [DecidableEq V] in
theorem bernoulliWeight_nonnegative (p : V → ℝ) (x : Config V)
    (h0 : ∀ i, 0 ≤ p i) (h1 : ∀ i, p i ≤ 1) :
    0 ≤ bernoulliWeight p x := by
  unfold bernoulliWeight
  apply Finset.prod_nonneg
  intro i _
  split_ifs
  · exact sub_nonneg.mpr (h1 i)
  · exact h0 i

theorem half_density_survival (es : List (Arrow V)) (a : V) :
    2*(∑ x : Config V, bernoulliWeight (fun _ => (1/2:ℝ)) x * occupy (particles es x a)) =
      if (Finset.univ.filter (fun i : V => marks es (singletonMark a) i ≠ 0)).card=0 then 0 else 1 := by
  rw [homogeneous_density]
  have hzero : (1:ℝ)-2*(1/2)=0 := by norm_num
  rw [hzero]
  split_ifs with h
  · simp [h]
  · simp [zero_pow h]

theorem path_density_mixture {Ω : Type*} [Fintype Ω]
    (history : Ω → List (Arrow V)) (weights : Ω → ℝ) (hw : ∑ ω, weights ω=1)
    (a : V) (p : V → ℝ) :
    2*(∑ ω, weights ω * (∑ x : Config V, bernoulliWeight p x *
      occupy (particles (history ω) x a))) =
    1-(∑ ω, weights ω * (∏ i, if marks (history ω) (singletonMark a) i=0 then 1 else 1-2*p i)) := by
  classical
  have hsum :
      2*(∑ ω, weights ω * (∑ x : Config V, bernoulliWeight p x *
        occupy (particles (history ω) x a))) =
      ∑ ω, weights ω * (2*(∑ x : Config V, bernoulliWeight p x *
        occupy (particles (history ω) x a))) := by
    rw [Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro ω _
    ring
  rw [hsum]
  simp_rw [path_density_identity, mul_sub, mul_one, Finset.sum_sub_distrib, hw]

end ParityArrow




#print axioms ParityArrow.arrow_dual
#print axioms ParityArrow.path_dual
#print axioms ParityArrow.singleton_pair
#print axioms ParityArrow.sign_add
#print axioms ParityArrow.sign_occupy
#print axioms ParityArrow.sign_sum
#print axioms ParityArrow.bernoulli_total
#print axioms ParityArrow.bernoulli_sign
#print axioms ParityArrow.path_density_identity
#print axioms ParityArrow.right_interval_nat
#print axioms ParityArrow.left_interval_nat
#print axioms ParityArrow.right_arrow_interval
#print axioms ParityArrow.left_arrow_interval
#print axioms ParityArrow.empty_mark_stays_empty
#print axioms ParityArrow.marks_empty
#print axioms ParityArrow.homogeneous_density
#print axioms ParityArrow.interval_empty
#print axioms ParityArrow.singleton_is_interval
#print axioms ParityArrow.marks_preserve_interval
#print axioms ParityArrow.interval_mark_card
#print axioms ParityArrow.finite_line_density
#print axioms ParityArrow.bernoulliWeight_nonnegative
#print axioms ParityArrow.half_density_survival
#print axioms ParityArrow.path_density_mixture
