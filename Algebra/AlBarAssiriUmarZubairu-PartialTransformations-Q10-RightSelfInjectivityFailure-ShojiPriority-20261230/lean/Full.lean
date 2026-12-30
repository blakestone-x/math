import Mathlib.Tactic

namespace PartialSelfInjective
universe u v
variable {X : Type u}

abbrev PM (X : Type u) := X → Option X

def zero : PM X := fun _ => none

def one : PM X := some

def mul (f g : PM X) : PM X := fun x => (f x).bind g

theorem mul_assoc (f g h : PM X) : mul (mul f g) h = mul f (mul g h) := by
  funext x
  simp [mul,Option.bind_assoc]

theorem one_mul (f : PM X) : mul one f = f := by
  funext x
  rfl

theorem mul_one (f : PM X) : mul f one = f := by
  funext x
  unfold mul one
  cases f x <;> rfl

theorem zero_mul (f : PM X) : mul zero f = zero := rfl

theorem mul_zero (f : PM X) : mul f zero = zero := by
  funext x
  unfold mul zero
  cases f x <;> rfl

theorem mul_some_iff (f g : PM X) (x a : X) :
    mul f g x = some a ↔ ∃ b, f x = some b ∧ g b = some a := by
  unfold mul
  cases f x <;> simp

theorem option_eq_of_some_iff (a b : Option X)
    (h : ∀ z, a = some z ↔ b = some z) : a = b := by
  cases a with
  | none =>
    cases b with
    | none => rfl
    | some z => have hn := (h z).mpr rfl; contradiction
  | some z => exact ((h z).mp rfl).symm ▸ rfl

def RankOne (f : PM X) : Prop :=
  ∀ x y a b, f x = some a → f y = some b → a = b

theorem rankOne_mul {f : PM X} (hf : RankOne f) (g : PM X) : RankOne (mul f g) := by
  intro x y a b hx hy
  obtain ⟨i,hi,ha⟩ := (mul_some_iff _ _ _ _).mp hx
  obtain ⟨j,hj,hb⟩ := (mul_some_iff _ _ _ _).mp hy
  have h := hf x y i j hi hj
  subst j
  exact Option.some.inj (ha.symm.trans hb)

def PairValue (f : PM X) (a : X) : Prop :=
  ∃ u v : X, u ≠ v ∧ f u = some a ∧ f v = some a

noncomputable def pairOutput (f : PM X) : Option X := by
  classical
  exact if h : ∃ a, PairValue f a then some (Classical.choose h) else none

theorem pairOutput_iff {f : PM X} (hf : RankOne f) (a : X) :
    pairOutput f = some a ↔ PairValue f a := by
  classical
  unfold pairOutput
  split
  · rename_i h
    constructor
    · intro he
      have hh := Classical.choose_spec h
      rw [Option.some.inj he] at hh
      exact hh
    · rintro ⟨u,v,huv,hu,hv⟩
      obtain ⟨i,j,hij,hi,hj⟩ := Classical.choose_spec h
      exact congrArg some (hf i u _ _ hi hu)
  · rename_i h
    constructor
    · intro h'
      contradiction
    · intro h'
      exact (h ⟨a,h'⟩).elim

noncomputable def obstruction (p : X) (f : PM X) : PM X := by
  classical
  exact fun x => if x = p then pairOutput f else none

theorem obstruction_iff (p x a : X) {f : PM X} (hf : RankOne f) :
    obstruction p f x = some a ↔ x = p ∧ PairValue f a := by
  classical
  unfold obstruction
  by_cases h : x = p <;> simp [h,pairOutput_iff hf]

theorem pair_mul_iff {f : PM X} (hf : RankOne f) (g : PM X) (a : X) :
    PairValue (mul f g) a ↔ ∃ b, PairValue f b ∧ g b = some a := by
  constructor
  · rintro ⟨u,v,huv,hu,hv⟩
    obtain ⟨i,hi,ha⟩ := (mul_some_iff _ _ _ _).mp hu
    obtain ⟨j,hj,hb⟩ := (mul_some_iff _ _ _ _).mp hv
    have h := hf u v _ _ hi hj
    subst j
    exact ⟨i,⟨u,v,huv,hi,hj⟩,ha⟩
  · rintro ⟨b,⟨u,v,huv,hu,hv⟩,hg⟩
    exact ⟨u,v,huv,(mul_some_iff _ _ _ _).mpr ⟨b,hu,hg⟩,
      (mul_some_iff _ _ _ _).mpr ⟨b,hv,hg⟩⟩

theorem obstruction_right (p : X) {f : PM X} (hf : RankOne f) (g : PM X) :
    obstruction p (mul f g) = mul (obstruction p f) g := by
  funext x
  apply option_eq_of_some_iff
  intro a
  rw [obstruction_iff p x a (rankOne_mul hf g),pair_mul_iff hf,mul_some_iff]
  simp only [obstruction_iff p x _ hf]
  aesop

noncomputable def single (u a : X) : PM X := by
  classical
  exact fun x => if x = u then some a else none

theorem single_iff (u a x b : X) : single u a x = some b ↔ x = u ∧ a = b := by
  classical
  unfold single
  by_cases h : x = u <;> simp [h]

theorem single_rankOne (u a : X) : RankOne (single u a) := by
  intro x y b c hx hy
  exact ((single_iff _ _ _ _).mp hx).2.symm.trans ((single_iff _ _ _ _).mp hy).2

theorem single_obstruction (p u a : X) : obstruction p (single u a) = zero := by
  funext x
  apply option_eq_of_some_iff
  intro b
  rw [obstruction_iff p x b (single_rankOne _ _)]
  simp only [zero,reduceCtorEq,iff_false]
  rintro ⟨_,i,j,hij,hi,hj⟩
  exact hij (((single_iff _ _ _ _).mp hi).1.trans ((single_iff _ _ _ _).mp hj).1.symm)

def constant (a : X) : PM X := fun _ => some a

theorem constant_rankOne (a : X) : RankOne (constant a) := by
  intro x y b c hx hy
  exact (Option.some.inj hx).symm.trans (Option.some.inj hy)

theorem constant_obstruction_some {u v : X} (huv : u ≠ v) (p a : X) :
    obstruction p (constant a) p = some a :=
  (obstruction_iff p p a (constant_rankOne a)).mpr ⟨rfl,u,v,huv,rfl,rfl⟩

theorem nonextension {u v : X} (huv : u ≠ v) :
    ¬ ∃ F : PM X → PM X, (∀ f g, F (mul f g) = mul (F f) g) ∧
      (∀ f, RankOne f → F f = obstruction u f) := by
  rintro ⟨F,hR,hExt⟩
  let beta := F one
  have hLeft (f : PM X) : F f = mul beta f := by
    calc F f = F (mul one f) := congrArg F (one_mul f).symm
      _ = mul beta f := hR _ _
  have hb : beta = zero := by
    funext x
    cases h : beta x with
    | none => rfl
    | some y =>
      have he := hExt (single y u) (single_rankOne y u)
      rw [hLeft,single_obstruction] at he
      have hsome : mul beta (single y u) x = some u :=
        (mul_some_iff _ _ _ _).mpr ⟨y,h,(single_iff _ _ _ _).mpr ⟨rfl,rfl⟩⟩
      rw [he] at hsome
      contradiction
  have he := hExt (constant u) (constant_rankOne u)
  rw [hLeft,hb,zero_mul] at he
  have hsome := constant_obstruction_some huv u u
  rw [← he] at hsome
  contradiction


/-- Right action associativity; deliberately no unit-action hypothesis. -/
def RightAssoc {B : Type v} (act : B → PM X → B) : Prop :=
  ∀ b f g, act (act b f) g = act b (mul f g)

def Stable {B : Type v} (act : B → PM X → B) (A : Set B) : Prop :=
  ∀ b ∈ A, ∀ f, act b f ∈ A

def SubEquivariant {B : Type v} (act : B → PM X → B) {A : Set B}
    (hA : Stable act A) (h : A → PM X) : Prop :=
  ∀ a : A, ∀ f : PM X, h ⟨act a.val f,hA a.val a.property f⟩ = mul (h a) f

def Equivariant {B : Type v} (act : B → PM X → B) (H : B → PM X) : Prop :=
  ∀ b f, H (act b f) = mul (H b) f

theorem small_map_classification [Subsingleton X] (f : PM X) : f = zero ∨ f = one := by
  classical
  by_cases h : ∃ x, ∃ a, f x = some a
  · obtain ⟨x,a,ha⟩ := h
    right
    funext y
    rw [Subsingleton.elim y x,ha,Subsingleton.elim a x]
    rfl
  · left
    funext x
    cases he : f x with
    | none => rfl
    | some a => exact (h ⟨x,a,he⟩).elim

theorem small_extension [Subsingleton X] {B : Type v} (act : B → PM X → B)
    (ha : RightAssoc act) (A : Set B) (hA : Stable act A)
    (h : A → PM X) (hh : SubEquivariant act hA h) :
    ∃ H : B → PM X, Equivariant act H ∧ ∀ a : A, H a.val = h a := by
  classical
  let H (b : B) : PM X := if hmem : act b one ∈ A then h ⟨act b one,hmem⟩ else zero
  have hOne (b : B) : H (act b one) = H b := by
    have he : act (act b one) one = act b one := by rw [ha,mul_one]
    unfold H
    simp [he]
  have hZero (b : B) : H (act b zero) = zero := by
    have he : act (act b zero) one = act b zero := by rw [ha,mul_one]
    have hz : act (act b zero) zero = act b zero := by rw [ha,zero_mul]
    unfold H
    split
    · rename_i hm
      have hm' : act b zero ∈ A := he ▸ hm
      have hEq := hh ⟨act b zero,hm'⟩ zero
      change h ⟨act (act b zero) zero,_⟩ = mul (h ⟨act b zero,_⟩) zero at hEq
      rw [mul_zero] at hEq
      have heq : (⟨act (act b zero) one,hm⟩ : A) = ⟨act (act b zero) zero,hA _ hm' _⟩ :=
        Subtype.ext (he.trans hz.symm)
      exact congrArg h heq |>.trans hEq
    · rfl
  refine ⟨H,?_,?_⟩
  · intro b f
    rcases small_map_classification f with h|h
    · rw [h,hZero,mul_zero]
    · rw [h,hOne,mul_one]
  · intro a
    have hm := hA a.val a.property one
    unfold H
    rw [dif_pos hm,hh,mul_one]

/-- Injection property against all subacts of all carriers in universe u. -/
def RightSelfInjective (X : Type u) : Prop :=
  ∀ (B : Type u) (act : B → PM X → B), RightAssoc act →
    ∀ (A : Set B) (hA : Stable act A) (h : A → PM X), SubEquivariant act hA h →
      ∃ H : B → PM X, Equivariant act H ∧ ∀ a : A, H a.val = h a

theorem not_injective_of_pair {u v : X} (huv : u ≠ v) : ¬ RightSelfInjective X := by
  intro h
  let I : Set (PM X) := {f | RankOne f}
  have hI : Stable mul I := by intro f hf g; exact rankOne_mul hf g
  let F (f : I) := obstruction u f.val
  have hF : SubEquivariant mul hI F := by
    intro f g
    exact obstruction_right u f.property g
  obtain ⟨H,hH,hExt⟩ := h (PM X) mul mul_assoc I hI F hF
  exact nonextension huv ⟨H,hH,fun f hf => hExt ⟨f,hf⟩⟩

theorem right_self_injective_iff : RightSelfInjective X ↔ Subsingleton X := by
  constructor
  · intro h
    constructor
    intro u v
    by_contra huv
    exact not_injective_of_pair huv h
  · intro h
    letI := h
    intro B act ha A hA f hf
    exact small_extension act ha A hA f hf


/-- The inclusion formulation also extends along arbitrary injective equivariant maps. -/
theorem small_embedding_extension [Subsingleton X] {B : Type v} {C : Type*}
    (actB : B → PM X → B) (actC : C → PM X → C) (ha : RightAssoc actB)
    (embed : C → B) (he : Function.Injective embed)
    (heq : ∀ c f, embed (actC c f) = actB (embed c) f)
    (h : C → PM X) (hh : Equivariant actC h) :
    ∃ H : B → PM X, Equivariant actB H ∧ ∀ c : C, H (embed c) = h c := by
  classical
  let A : Set B := Set.range embed
  have hA : Stable actB A := by
    intro b hb f
    obtain ⟨c,rfl⟩ := hb
    exact ⟨actC c f,heq c f⟩
  let h' : A → PM X := fun a => h (Classical.choose a.property)
  have h'embed (c : C) (hc : embed c ∈ A) : h' ⟨embed c,hc⟩ = h c := by
    unfold h'
    congr 1
    exact he (Classical.choose_spec hc)
  have hh' : SubEquivariant actB hA h' := by
    intro a f
    obtain ⟨c,hc⟩ := a.property
    have hae : a = ⟨embed c,⟨c,rfl⟩⟩ := Subtype.ext hc.symm
    subst a
    have hstep : (⟨actB (embed c) f,hA _ ⟨c,rfl⟩ f⟩ : A) =
        ⟨embed (actC c f),⟨actC c f,rfl⟩⟩ := Subtype.ext (heq c f).symm
    rw [hstep,h'embed,h'embed,hh]
  obtain ⟨H,hH,hExt⟩ := small_extension actB ha A hA h' hh'
  refine ⟨H,hH,fun c => ?_⟩
  exact (hExt ⟨embed c,⟨c,rfl⟩⟩).trans (h'embed c ⟨c,rfl⟩)

end PartialSelfInjective
#print axioms PartialSelfInjective.mul_assoc
#print axioms PartialSelfInjective.one_mul
#print axioms PartialSelfInjective.mul_one
#print axioms PartialSelfInjective.zero_mul
#print axioms PartialSelfInjective.mul_zero
#print axioms PartialSelfInjective.mul_some_iff
#print axioms PartialSelfInjective.option_eq_of_some_iff
#print axioms PartialSelfInjective.rankOne_mul
#print axioms PartialSelfInjective.pairOutput_iff
#print axioms PartialSelfInjective.obstruction_iff
#print axioms PartialSelfInjective.pair_mul_iff
#print axioms PartialSelfInjective.obstruction_right
#print axioms PartialSelfInjective.single_iff
#print axioms PartialSelfInjective.single_rankOne
#print axioms PartialSelfInjective.single_obstruction
#print axioms PartialSelfInjective.constant_rankOne
#print axioms PartialSelfInjective.constant_obstruction_some
#print axioms PartialSelfInjective.nonextension
#print axioms PartialSelfInjective.small_map_classification
#print axioms PartialSelfInjective.small_extension
#print axioms PartialSelfInjective.not_injective_of_pair
#print axioms PartialSelfInjective.right_self_injective_iff
#print axioms PartialSelfInjective.small_embedding_extension
