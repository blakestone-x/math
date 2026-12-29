import Mathlib.Tactic
namespace MatchingMetric
variable {X : Type*} [DecidableEq X]

def dist (p : X → X) (δ : X → ℝ) (x y : X) : ℝ :=
  if x=y then 0 else if p x=y then δ x else 1

theorem dist_self (p : X → X) (δ : X → ℝ) (x : X) : dist p δ x x=0 := by simp [dist]

theorem dist_comm (p : X → X) (δ : X → ℝ)
    (hp : Function.Involutive p) (hδ : ∀ x,δ (p x)=δ x) (x y : X) :
    dist p δ x y=dist p δ y x := by
  by_cases hxy : x=y
  · subst y; rfl
  · have he : p x=y ↔ p y=x := by
      constructor <;> intro h <;> rw [← h,hp]
    have hyx : y≠x := fun heq => hxy heq.symm
    by_cases h : p x=y
    · have hy := he.mp h
      simp only [dist,if_neg hxy,if_neg hyx,if_pos h,if_pos hy]
      rw [← h,hδ]
    · have hy : p y≠x := fun hy => h (he.mpr hy)
      simp [dist,hxy,hyx,h,hy]

theorem dist_nonneg (p : X → X) (δ : X → ℝ) (hδ : ∀ x,0<δ x) (x y : X) :
    0≤dist p δ x y := by
  unfold dist
  split_ifs <;> linarith [hδ x]

theorem dist_le_one (p : X → X) (δ : X → ℝ) (hδ : ∀ x,δ x≤1) (x y : X) :
    dist p δ x y≤1 := by
  unfold dist
  split_ifs <;> linarith [hδ x]

theorem distinct_lower (p : X → X) (δ : X → ℝ) (x y : X) (hxy : x≠y) :
    min 1 (δ x)≤dist p δ x y := by
  unfold dist
  split_ifs <;> simp_all

theorem dist_triangle (p : X → X) (δ : X → ℝ)
    (hp : Function.Involutive p) (hpos : ∀ x,0<δ x) (hle : ∀ x,δ x≤1)
    (x y z : X) : dist p δ x z≤dist p δ x y+dist p δ y z := by
  by_cases hxy : x=y
  · subst y; simp [dist_self]
  by_cases hyz : y=z
  · subst z; simp [dist_self]
  by_cases hxz : x=z
  · subst z; simp [dist_self,add_nonneg (dist_nonneg p δ hpos x y) (dist_nonneg p δ hpos y x)]
  have hno : ¬ (p x=y ∧ p y=z) := by
    rintro ⟨h1,h2⟩
    exact hxz (by rw [← h2,← h1,hp])
  by_cases hx : p x=y
  · have hy : p y≠z := fun he => hno ⟨hx,he⟩
    have hzy : dist p δ y z=1 := by simp [dist,hyz,hy]
    rw [hzy]
    linarith [dist_le_one p δ hle x z,dist_nonneg p δ hpos x y]
  · have hxy' : dist p δ x y=1 := by simp [dist,hxy,hx]
    rw [hxy']
    linarith [dist_le_one p δ hle x z,dist_nonneg p δ hpos y z]

theorem cauchy_eventually_constant (p : X → X) (δ : X → ℝ)
    (hpos : ∀ x,0<δ x) (hδ : ∀ x,δ (p x)=δ x)
    (u : ℕ → X)
    (hc : ∀ ε>0, ∃ N, ∀ m≥N,∀ n≥N,dist p δ (u m) (u n)<ε) :
    ∃ a N,∀ n≥N,u n=a := by
  obtain ⟨N,hN⟩ := hc 1 (by norm_num)
  let x := u N
  have tail : ∀ n≥N, u n=x ∨ u n=p x := by
    intro n hn
    have h := hN N le_rfl n hn
    by_cases h1 : u n=x
    · exact Or.inl h1
    · right
      change dist p δ x (u n)<1 at h
      unfold dist at h
      split_ifs at h with h2 h3
      · exact (h1 h2.symm).elim
      · exact h3.symm
      · linarith
  obtain ⟨M,hM⟩ := hc (min 1 (δ x)) (lt_min (by norm_num) (hpos x))
  let t := max M N
  refine ⟨u t,t,?_⟩
  intro n hn
  by_contra hne
  have hh := hM n (le_trans (le_max_left _ _) hn) t (le_max_left _ _)
  have hl := distinct_lower p δ (u n) (u t) hne
  have he : δ (u n)=δ x := by
    rcases tail n (le_trans (le_max_right _ _) hn) with he|he
    · rw [he]
    · rw [he,hδ]
  rw [he] at hl
  linarith

variable {B C : Type*} [DecidableEq C]
noncomputable def hybrid (R : B → B → Prop) (p : C → C) (δ : C → ℝ) :
    B⊕C → B⊕C → ℝ := by
  classical
  exact fun x y => match x,y with
    | .inl b,.inl c => if R b c then 0 else 1
    | .inr b,.inr c => dist p δ b c
    | _,_ => 1

inductive CostChain {Y : Type*} (e : Y → Y → ℝ) : Y → Y → ℝ → Prop
  | nil (x : Y) : CostChain e x x 0
  | cons {x y z : Y} {t : ℝ} : CostChain e y z t → CostChain e x z (e x y+t)

theorem chain_nonneg {Y : Type*} (e : Y → Y → ℝ) (he : ∀ x y,0≤e x y)
    {x y : Y} {t : ℝ} (h : CostChain e x y t) : 0≤t := by
  induction h with
  | nil => norm_num
  | cons _ ih => exact add_nonneg (he _ _) ih

theorem hybrid_nonneg (R : B → B → Prop) (p : C → C) (δ : C → ℝ)
    (hδ : ∀ x,0<δ x) (x y : B⊕C) : 0≤hybrid R p δ x y := by
  classical
  cases x <;> cases y <;> simp [hybrid,dist_nonneg p δ hδ]
  split_ifs <;> norm_num

theorem hybrid_short_chain (R : B → B → Prop) (p : C → C) (δ : C → ℝ)
    (hδ : ∀ x,0<δ x) {x z : B⊕C} {t : ℝ}
    (h : CostChain (hybrid R p δ) x z t) :
    t<1 → ∀ b, x=Sum.inl b → ∃ c, z=Sum.inl c ∧ Relation.ReflTransGen R b c := by
  classical
  induction h with
  | nil x =>
    intro ht b hx
    exact ⟨b,hx,Relation.ReflTransGen.refl⟩
  | @cons x y z t h ih =>
    intro ht b hx
    subst x
    have ht0 := chain_nonneg _ (hybrid_nonneg R p δ hδ) h
    cases y with
    | inr c => simp [hybrid] at ht; linarith
    | inl c =>
      have hr : R b c := by
        by_contra hnr
        simp [hybrid,hnr] at ht
        linarith
      have ht' : t<1 := by simpa [hybrid,hr] using ht
      obtain ⟨a,ha,hca⟩ := ih ht' c rfl
      exact ⟨a,ha,(Relation.ReflTransGen.single hr).trans hca⟩

theorem relation_zero_chain (R : B → B → Prop) (p : C → C) (δ : C → ℝ)
    {b c : B} (h : Relation.ReflTransGen R b c) :
    CostChain (hybrid R p δ) (Sum.inl b) (Sum.inl c) 0 := by
  classical
  induction h using Relation.ReflTransGen.head_induction_on with
  | refl => exact CostChain.nil _
  | @head a b' hab _ ih =>
    have h' := CostChain.cons (x:=Sum.inl a) ih
    simpa [hybrid,hab] using h'

theorem base_chain_exact (R : B → B → Prop) (p : C → C) (δ : C → ℝ)
    (hδ : ∀ x,0<δ x) (b c : B) :
    (∃ t<1,CostChain (hybrid R p δ) (Sum.inl b) (Sum.inl c) t) ↔
      Relation.ReflTransGen R b c := by
  constructor
  · rintro ⟨t,ht,h⟩
    obtain ⟨a,ha,hr⟩ := hybrid_short_chain R p δ hδ h ht b rfl
    simpa using (Sum.inl.inj ha) ▸ hr
  · intro h
    exact ⟨0,by norm_num,relation_zero_chain R p δ h⟩

open Classical in
theorem base_chain_infimum (R : B → B → Prop) (p : C → C) (δ : C → ℝ)
    (hδ : ∀ x,0<δ x) (b c : B) :
    IsGLB {t : ℝ | CostChain (hybrid R p δ) (Sum.inl b) (Sum.inl c) t}
      (if Relation.ReflTransGen R b c then 0 else 1) := by
  by_cases hr : Relation.ReflTransGen R b c
  · rw [if_pos hr]
    refine ⟨fun t ht => chain_nonneg _ (hybrid_nonneg R p δ hδ) ht,?_⟩
    intro k hk
    exact hk (relation_zero_chain R p δ hr)
  · rw [if_neg hr]
    refine ⟨?_,?_⟩
    · intro t ht
      by_contra! hlt
      exact hr ((base_chain_exact R p δ hδ b c).mp ⟨t,hlt,ht⟩)
    · intro k hk
      have hnr : ¬ R b c := fun h => hr (Relation.ReflTransGen.single h)
      have h : CostChain (hybrid R p δ) (Sum.inl b) (Sum.inl c) 1 := by
        have hh := CostChain.cons (e:=hybrid R p δ) (x:=Sum.inl b) (CostChain.nil (Sum.inl c))
        simpa [hybrid,hnr] using hh
      exact hk h

end MatchingMetric
#print axioms MatchingMetric.dist_self
#print axioms MatchingMetric.dist_comm
#print axioms MatchingMetric.dist_nonneg
#print axioms MatchingMetric.dist_le_one
#print axioms MatchingMetric.distinct_lower
#print axioms MatchingMetric.dist_triangle
#print axioms MatchingMetric.cauchy_eventually_constant
#print axioms MatchingMetric.chain_nonneg
#print axioms MatchingMetric.hybrid_nonneg
#print axioms MatchingMetric.hybrid_short_chain
#print axioms MatchingMetric.relation_zero_chain
#print axioms MatchingMetric.base_chain_exact
#print axioms MatchingMetric.base_chain_infimum
