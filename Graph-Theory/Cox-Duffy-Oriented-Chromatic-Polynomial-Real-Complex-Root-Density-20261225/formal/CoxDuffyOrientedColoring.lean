import Mathlib.Analysis.MeanInequalities
import Mathlib.Analysis.Calculus.MeanValue
import Mathlib.Analysis.SpecialFunctions.Log.Deriv

open Finset
open scoped BigOperators
namespace CoxDuffy
noncomputable section

inductive V (m n : ℕ)
  | a | b | c | d | u (i : Fin m) | w (j : Fin n)
  deriving DecidableEq, Fintype

inductive Arc {m n : ℕ} : V m n → V m n → Prop
  | ab : Arc .a .b
  | bc : Arc .b .c
  | cd : Arc .c .d
  | ud (i : Fin m) : Arc (.u i) .d
  | wa (j : Fin n) : Arc (.w j) .a
  | wd (j : Fin n) : Arc (.w j) .d

variable {m n : ℕ} {α : Type*}
def valid (f : V m n → α) : Prop :=
  (∀ x y, Arc x y → f x ≠ f y) ∧
  (∀ x y p q, Arc x y → Arc p q → f x = f q → f y ≠ f p)

def palette (f : V m n → α) : Prop :=
  f .a ≠ f .b ∧ f .a ≠ f .c ∧ f .b ≠ f .c ∧
  f .d ≠ f .b ∧ f .d ≠ f .c ∧
  (∀ i, f (.u i) ≠ f .d ∧ (f .d = f .a → f (.u i) ≠ f .b)) ∧
  (∀ j, f (.w j) ≠ f .a ∧ f (.w j) ≠ f .d ∧ f (.w j) ≠ f .b)

set_option grind.warning false in
/-- Exact oriented coloring condition, including all pairs of attached arcs. -/
theorem valid_iff (f : V m n → α) : valid f ↔ palette f := by
  constructor
  · rintro ⟨h1,h2⟩
    refine ⟨h1 _ _ Arc.ab,?_,h1 _ _ Arc.bc,?_,(h1 _ _ Arc.cd).symm,?_,?_⟩
    · intro h
      exact h2 _ _ _ _ Arc.ab Arc.bc h rfl
    · intro h
      exact h2 _ _ _ _ Arc.bc Arc.cd h.symm rfl
    · intro i
      refine ⟨h1 _ _ (Arc.ud i),?_⟩
      intro h ha
      exact h2 _ _ _ _ Arc.ab (Arc.ud i) h.symm ha.symm
    · intro j
      refine ⟨h1 _ _ (Arc.wa j),h1 _ _ (Arc.wd j),?_⟩
      intro h
      exact h2 _ _ _ _ (Arc.wa j) Arc.ab h rfl
  · rintro ⟨hab,hac,hbc,hdb,hdc,hu,hw⟩
    constructor
    · intro x y h
      cases h with
      | ab => exact hab
      | bc => exact hbc
      | cd => exact hdc.symm
      | ud i => exact (hu i).1
      | wa j => exact (hw j).1
      | wd j => exact (hw j).2.1
    · intro x y p q h1 h2 he he'
      cases h1 <;> cases h2 <;> grind


abbrev Avoid1 {k : ℕ} (a : Fin k) := {x : Fin k // x ≠ a}
abbrev Avoid2 {k : ℕ} (a b : Fin k) := {x : Fin k // x ≠ a ∧ x ≠ b}
abbrev Avoid3 {k : ℕ} (a b c : Fin k) := {x : Fin k // x ≠ a ∧ x ≠ b ∧ x ≠ c}

theorem card_avoid1 {k : ℕ} (a : Fin k) : Fintype.card (Avoid1 a) = k-1 := by
  classical
  rw [Fintype.card_subtype]
  have he : (univ.filter (fun x : Fin k => x≠a)) = ({a}:Finset (Fin k))ᶜ := by
    ext x; simp
  rw [he,card_compl,Fintype.card_fin,card_singleton]

theorem card_avoid2 {k : ℕ} {a b : Fin k} (hab : a ≠ b) : Fintype.card (Avoid2 a b) = k-2 := by
  classical
  rw [Fintype.card_subtype]
  have he : (univ.filter (fun x : Fin k => x≠a ∧ x≠b)) = ({a,b}:Finset (Fin k))ᶜ := by
    ext x; simp
  rw [he,card_compl,Fintype.card_fin,card_insert_of_not_mem (by simp [hab]),card_singleton]

theorem card_avoid3 {k : ℕ} {a b c : Fin k} (hab : a ≠ b) (hac : a ≠ c) (hbc : b ≠ c) :
    Fintype.card (Avoid3 a b c) = k-3 := by
  classical
  rw [Fintype.card_subtype]
  have he : (univ.filter (fun x : Fin k => x≠a ∧ x≠b ∧ x≠c)) = ({a,b,c}:Finset (Fin k))ᶜ := by
    ext x; simp
  rw [he,card_compl,Fintype.card_fin,card_insert_of_not_mem (by simp [hab,hac]),
    card_insert_of_not_mem (by simp [hbc]),card_singleton]

abbrev Base (k : ℕ) := Σ a : Fin k, Σ b : Avoid1 a, Avoid2 a b.val

def A {k : ℕ} (b : Base k) : Fin k := b.1
def B {k : ℕ} (b : Base k) : Fin k := b.2.1.val
def Cc {k : ℕ} (b : Base k) : Fin k := b.2.2.val

theorem base_ab {k : ℕ} (b : Base k) : A b ≠ B b := b.2.1.property.symm
theorem base_ac {k : ℕ} (b : Base k) : A b ≠ Cc b := b.2.2.property.1.symm
theorem base_bc {k : ℕ} (b : Base k) : B b ≠ Cc b := b.2.2.property.2.symm

theorem card_base (k : ℕ) : Fintype.card (Base k) = k*(k-1)*(k-2) := by
  classical
  rw [Fintype.card_sigma]
  calc
    (∑ a : Fin k, Fintype.card (Σ b : Avoid1 a, Avoid2 a b.val)) =
      ∑ a : Fin k, (k-1)*(k-2) := by
        apply sum_congr rfl
        intro a ha
        rw [Fintype.card_sigma]
        calc
          (∑ b : Avoid1 a, Fintype.card (Avoid2 a b.val)) =
            ∑ _b : Avoid1 a, (k-2) := by
              apply sum_congr rfl
              intro b hb
              exact card_avoid2 b.property.symm
          _ = _ := by simp [sum_const,card_avoid1]
    _ = _ := by simp [sum_const,Nat.mul_assoc]

abbrev EqAttach (m n : ℕ) {k : ℕ} (b : Base k) :=
  (Fin m → Avoid2 (A b) (B b)) × (Fin n → Avoid2 (A b) (B b))

abbrev NewAttach (m n : ℕ) {k : ℕ} (b : Base k) :=
  Σ d : Avoid3 (A b) (B b) (Cc b),
    (Fin m → Avoid1 d.val) × (Fin n → Avoid3 (A b) d.val (B b))

abbrev Codes (m n k : ℕ) := Σ b : Base k, EqAttach m n b ⊕ NewAttach m n b

theorem card_eq_attach (m n : ℕ) {k : ℕ} (b : Base k) :
    Fintype.card (EqAttach m n b) = (k-2)^(m+n) := by
  rw [Fintype.card_prod,Fintype.card_fun,Fintype.card_fun,Fintype.card_fin,Fintype.card_fin,
    card_avoid2 (base_ab b),pow_add]

theorem card_new_attach (m n : ℕ) {k : ℕ} (b : Base k) :
    Fintype.card (NewAttach m n b) = (k-3)*(k-1)^m*(k-3)^n := by
  classical
  rw [Fintype.card_sigma]
  calc
    (∑ d : Avoid3 (A b) (B b) (Cc b),
      Fintype.card ((Fin m → Avoid1 d.val) × (Fin n → Avoid3 (A b) d.val (B b)))) =
      ∑ _d : Avoid3 (A b) (B b) (Cc b), (k-1)^m*(k-3)^n := by
        apply sum_congr rfl
        intro d hd
        rw [Fintype.card_prod,Fintype.card_fun,Fintype.card_fun,Fintype.card_fin,Fintype.card_fin,
          card_avoid1,card_avoid3 d.property.1.symm (base_ab b) d.property.2.1]
    _ = _ := by rw [sum_const,card_univ,card_avoid3 (base_ab b) (base_ac b) (base_bc b)]; simp [Nat.mul_assoc]

theorem card_codes (m n k : ℕ) :
    Fintype.card (Codes m n k) =
      k*(k-1)*(k-2)*((k-2)^(m+n)+(k-3)*(k-1)^m*(k-3)^n) := by
  classical
  rw [Fintype.card_sigma]
  calc
    (∑ b : Base k, Fintype.card (EqAttach m n b ⊕ NewAttach m n b)) =
      ∑ _b : Base k, ((k-2)^(m+n)+(k-3)*(k-1)^m*(k-3)^n) := by
        apply sum_congr rfl
        intro b hb
        rw [Fintype.card_sum,card_eq_attach,card_new_attach]
    _ = _ := by rw [sum_const,card_univ,card_base]; simp


def decode {m n k : ℕ} (t : Codes m n k) : V m n → Fin k
  | .a => A t.1
  | .b => B t.1
  | .c => Cc t.1
  | .d => match t.2 with | .inl _ => A t.1 | .inr v => v.1.val
  | .u i => match t.2 with | .inl v => (v.1 i).val | .inr v => (v.2.1 i).val
  | .w j => match t.2 with | .inl v => (v.2 j).val | .inr v => (v.2.2 j).val

theorem decode_valid {m n k : ℕ} (t : Codes m n k) : valid (decode t) := by
  apply (valid_iff _).mpr
  rcases t with ⟨b,e|e⟩
  · refine ⟨base_ab b,base_ac b,base_bc b,base_ab b,base_ac b,?_,?_⟩
    · intro i
      exact ⟨(e.1 i).property.1,fun _ => (e.1 i).property.2⟩
    · intro j
      exact ⟨(e.2 j).property.1,(e.2 j).property.1,(e.2 j).property.2⟩
  · refine ⟨base_ab b,base_ac b,base_bc b,e.1.property.2.1,e.1.property.2.2,?_,?_⟩
    · intro i
      exact ⟨(e.2.1 i).property,fun h => (e.1.property.1 h).elim⟩
    · intro j
      exact (e.2.2 j).property

def extractBase {m n k : ℕ} (f : V m n → Fin k) (h : palette f) : Base k :=
  ⟨f .a,⟨f .b,h.1.symm⟩,⟨f .c,h.2.1.symm,h.2.2.1.symm⟩⟩

def encode {m n k : ℕ} (f : V m n → Fin k) (h : palette f) : Codes m n k :=
  ⟨extractBase f h, if hd : f .d = f .a then .inl (
      fun i => ⟨f (.u i), by have hh := h.2.2.2.2.2.1 i; exact ⟨fun he => hh.1 (he.trans hd.symm),hh.2 hd⟩⟩,
      fun j => ⟨f (.w j), (h.2.2.2.2.2.2 j).1, (h.2.2.2.2.2.2 j).2.2⟩)
    else .inr ⟨⟨f .d,hd,h.2.2.2.1,h.2.2.2.2.1⟩,
      fun i => ⟨f (.u i),(h.2.2.2.2.2.1 i).1⟩,
      fun j => ⟨f (.w j),(h.2.2.2.2.2.2 j).1,(h.2.2.2.2.2.2 j).2⟩⟩⟩

theorem decode_encode {m n k : ℕ} (f : V m n → Fin k) (h : palette f) :
    decode (encode f h) = f := by
  funext v
  cases v <;> by_cases hd : f .d=f .a <;> simp [encode,decode,extractBase,A,B,Cc,hd]

theorem encode_decode {m n k : ℕ} (t : Codes m n k) :
    encode (decode t) ((valid_iff _).mp (decode_valid t)) = t := by
  rcases t with ⟨⟨a,⟨b,c⟩⟩,E|N⟩
  · simp [encode,decode,extractBase,A,B,Cc]
  · rcases N with ⟨d,u,w⟩
    have he : d.val ≠ a := d.property.1
    simp [encode,decode,extractBase,A,B,Cc,he]

/-- Bijection between the actual oriented k-colorings and the two counted branches. -/
def coloringEquiv (m n k : ℕ) : {f : V m n → Fin k // valid f} ≃ Codes m n k where
  toFun f := encode f.val ((valid_iff _).mp f.property)
  invFun t := ⟨decode t,decode_valid t⟩
  left_inv _ := Subtype.ext (decode_encode _ _)
  right_inv t := encode_decode t

noncomputable instance coloringFintype (m n k : ℕ) : Fintype {f : V m n → Fin k // valid f} := by
  classical infer_instance

theorem actual_coloring_count (m n k : ℕ) :
    Fintype.card {f : V m n → Fin k // valid f} =
      k*(k-1)*(k-2)*((k-2)^(m+n)+(k-3)*(k-1)^m*(k-3)^n) := by
  classical
  rw [Fintype.card_congr (coloringEquiv m n k),card_codes]


section Universal
variable {β γ : Type*}

def good (R : β → β → Prop) (f : β → γ) : Prop :=
  (∀ x y, R x y → f x ≠ f y) ∧
  (∀ x y p q, R x y → R p q → f x = f q → f y ≠ f p)

def sourceArc (R : β → β → Prop) : Option β → Option β → Prop
  | none, some _ => True
  | some x, some y => R x y
  | _, _ => False

theorem good_map_iff {δ : Type*} (R : β → β → Prop) (f : β → γ)
    (g : γ → δ) (hg : Function.Injective g) :
    good R (g∘f) ↔ good R f := by
  constructor
  · rintro ⟨ha,hb⟩
    refine ⟨?_,?_⟩
    · intro x y h he
      exact ha x y h (congrArg g he)
    · intro x y p q h1 h2 he he'
      exact hb x y p q h1 h2 (congrArg g he) (congrArg g he')
  · rintro ⟨ha,hb⟩
    refine ⟨?_,?_⟩
    · intro x y h he
      exact ha x y h (hg he)
    · intro x y p q h1 h2 he he'
      exact hb x y p q h1 h2 (hg he) (hg he')

theorem source_good_iff (R : β → β → Prop) (f : Option β → γ) :
    good (sourceArc R) f ↔
      (∀ x, f (some x) ≠ f none) ∧ good R (fun x => f (some x)) := by
  constructor
  · rintro ⟨ha,hb⟩
    exact ⟨fun x => (ha none (some x) trivial).symm,
      fun x y h => ha (some x) (some y) h,
      fun x y p q h1 h2 => hb (some x) (some y) (some p) (some q) h1 h2⟩
  · rintro ⟨hs,ha,hb⟩
    constructor
    · intro x y h
      cases x <;> cases y
      · exact False.elim h
      · exact (hs _).symm
      · exact False.elim h
      · exact ha _ _ h
    · intro x y p q hxy hpq he he'
      cases x <;> cases y <;> cases p <;> cases q <;>
        simp only [sourceArc] at hxy hpq <;> try contradiction
      all_goals first
        | exact hs _ he
        | exact hs _ he.symm
        | exact hs _ he'
        | exact hs _ he'.symm
        | exact hb _ _ _ _ hxy hpq he he'

noncomputable instance goodFintype [Fintype β] [Fintype γ] [DecidableEq β] (R : β → β → Prop) :
    Fintype {f : β → γ // good R f} := by classical infer_instance

def sourceCodes (R : β → β → Prop) (k : ℕ) :=
  Σ a : Fin (k+1), {f : β → Avoid1 a // good R f}

noncomputable instance sourceCodesFintype [Fintype β] [DecidableEq β] (R : β → β → Prop) (k : ℕ) :
    Fintype (sourceCodes R k) := by classical unfold sourceCodes; infer_instance

def sourceEquiv (R : β → β → Prop) (k : ℕ) :
    {f : Option β → Fin (k+1) // good (sourceArc R) f} ≃ sourceCodes R k where
  toFun f :=
    let h := (source_good_iff R f.val).mp f.property
    ⟨f.val none,⟨fun x => ⟨f.val (some x),h.1 x⟩,
      (good_map_iff R _ Subtype.val Subtype.val_injective).mp h.2⟩⟩
  invFun t := ⟨(fun x => match x with | none => t.1 | some y => (t.2.val y).val),
    (source_good_iff R _).mpr ⟨fun x => (t.2.val x).property,
      (good_map_iff R _ Subtype.val Subtype.val_injective).mpr t.2.property⟩⟩
  left_inv f := by
    apply Subtype.ext
    funext x
    cases x <;> rfl
  right_inv t := by
    rcases t with ⟨a,⟨f,hf⟩⟩
    simp

def colorRelabel (R : β → β → Prop) (e : γ ≃ α) :
    {f : β → γ // good R f} ≃ {f : β → α // good R f} where
  toFun f := ⟨e∘f.val,(good_map_iff R f.val e e.injective).mpr f.property⟩
  invFun f := ⟨e.symm∘f.val,(good_map_iff R f.val e.symm e.symm.injective).mpr f.property⟩
  left_inv _ := by apply Subtype.ext; funext x; simp
  right_inv _ := by apply Subtype.ext; funext x; simp

theorem universal_source_count [Fintype β] [DecidableEq β] (R : β → β → Prop) (k : ℕ) :
    Fintype.card {f : Option β → Fin (k+1) // good (sourceArc R) f} =
      (k+1)*Fintype.card {f : β → Fin k // good R f} := by
  classical
  rw [Fintype.card_congr (sourceEquiv R k)]
  change Fintype.card (Σ a : Fin (k+1), {f : β → Avoid1 a // good R f}) = _
  rw [Fintype.card_sigma]
  calc
    (∑ a : Fin (k+1), Fintype.card {f : β → Avoid1 a // good R f}) =
      ∑ _a : Fin (k+1), Fintype.card {f : β → Fin k // good R f} := by
        apply sum_congr rfl
        intro a ha
        have he : Fintype.card (Avoid1 a)=Fintype.card (Fin k) := by rw [card_avoid1,Fintype.card_fin]; omega
        exact Fintype.card_congr (colorRelabel R (Fintype.equivOfCardEq he))
    _ = _ := by simp

end Universal

def value {R : Type*} [CommRing R] (m n : ℕ) (x : R) : R :=
  x*(x-1)*(x-2)*((x-2)^(m+n)+(x-3)*(x-1)^m*(x-3)^n)

theorem value_matches (m n k : ℕ) (hk : 4≤k) :
    value m n (k:ℝ) = (Fintype.card {f : V m n → Fin k // valid f}:ℝ) := by
  rw [actual_coloring_count]
  simp [value,Nat.cast_sub (by omega : 1≤k),Nat.cast_sub (by omega : 2≤k),Nat.cast_sub (by omega : 3≤k)]

def shiftedValue (m n j : ℕ) (x : ℝ) : ℝ :=
  (∏ i ∈ range j, (x-(i:ℝ))) * value m n (x-j)

theorem sixteen_root : ∃ x : ℝ, 1 < x ∧ x < 11/10 ∧ shiftedValue 8 0 4 x = 0 := by
  let g : ℝ → ℝ := fun x => (x+1)^8 - (x+2)*x^8
  have h1 : 0 < g (39/10) := by norm_num [g]
  have h2 : g 4 < 0 := by norm_num [g]
  have hcont : Continuous g := by unfold g; fun_prop
  have hz : (0:ℝ) ∈ Set.Icc (g 4) (g (39/10)) := ⟨h2.le,h1.le⟩
  obtain ⟨y,hy,he⟩ := intermediate_value_Icc' (show (39/10:ℝ)≤4 by norm_num) hcont.continuousOn hz
  have hylo : (39/10:ℝ)<y := by
    by_contra! h
    have hh := le_antisymm h hy.1
    rw [← hh] at h1
    linarith
  have hyhi : y<4 := by
    by_contra! h
    have hh := le_antisymm hy.2 h
    rw [← hh] at h2
    linarith
  refine ⟨5-y,by linarith,by linarith,?_⟩
  unfold shiftedValue
  have hh : value 8 0 ((5-y)-4) = (1-y)*(-y)*(-1-y)*g y := by
    unfold value g
    ring
  norm_num only [Nat.cast_ofNat]
  rw [hh,he,mul_zero,mul_zero]


open Polynomial

def gadgetPolynomial (m n : ℕ) : Polynomial ℝ := value m n X

def sourcePolynomial (m n j : ℕ) : Polynomial ℝ :=
  (∏ i ∈ range j, (X-C (i:ℝ))) * (gadgetPolynomial m n).comp (X-C (j:ℝ))

theorem gadget_eval (m n : ℕ) (x : ℝ) :
    (gadgetPolynomial m n).eval x = value m n x := by
  unfold gadgetPolynomial value
  simp

theorem source_eval (m n j : ℕ) (x : ℝ) :
    (sourcePolynomial m n j).eval x = shiftedValue m n j x := by
  unfold sourcePolynomial shiftedValue
  simp [Polynomial.eval_prod,Polynomial.eval_comp,gadget_eval]

abbrev S4 := Option (Option (Option (Option (V 8 0))))

def R4 : S4 → S4 → Prop := sourceArc (sourceArc (sourceArc (sourceArc Arc)))

theorem sixteen_vertices : Fintype.card S4 = 16 := by
  simp only [S4,Fintype.card_option]
  decide

theorem four_source_count (k : ℕ) :
    Fintype.card {f : S4 → Fin (k+4) // good R4 f} =
      (k+4)*(k+3)*(k+2)*(k+1)*
        (k*(k-1)*(k-2)*((k-2)^8+(k-3)*(k-1)^8)) := by
  unfold S4 R4
  rw [show k+4=(k+3)+1 by omega, universal_source_count]
  rw [show k+3=(k+2)+1 by omega, universal_source_count]
  rw [show k+2=(k+1)+1 by omega, universal_source_count]
  rw [universal_source_count]
  change (k+4)*((k+3)*((k+2)*((k+1)*Fintype.card {f : V 8 0 → Fin k // valid f})))=_
  rw [actual_coloring_count]
  simp [Nat.mul_assoc]

theorem sixteen_poly_count (k : ℕ) (hk : 4≤k) :
    (sourcePolynomial 8 0 4).eval ((k+4:ℕ):ℝ) =
      (Fintype.card {f : S4 → Fin (k+4) // good R4 f}:ℝ) := by
  rw [source_eval,four_source_count]
  unfold shiftedValue value
  simp only [show ((k+4:ℕ):ℝ)=(k:ℝ)+4 by push_cast; ring]
  simp only [Finset.prod_range_succ,Finset.prod_range_zero,Nat.cast_mul,Nat.cast_add,Nat.cast_pow,
    Nat.cast_sub (by omega : 1≤k),Nat.cast_sub (by omega : 2≤k),Nat.cast_sub (by omega : 3≤k),
    Nat.cast_ofNat,Nat.cast_one,Nat.cast_zero,pow_zero,add_zero,mul_one,one_mul]
  ring

theorem sixteen_actual_polynomial_root :
    (∀ k : ℕ, 4≤k → (sourcePolynomial 8 0 4).eval ((k+4:ℕ):ℝ) =
      (Fintype.card {f : S4 → Fin (k+4) // good R4 f}:ℝ)) ∧
    ∃ x : ℝ, 1<x ∧ x<11/10 ∧ x<32/27 ∧ (sourcePolynomial 8 0 4).eval x=0 := by
  refine ⟨sixteen_poly_count,?_⟩
  obtain ⟨x,h1,h2,hx⟩ := sixteen_root
  refine ⟨x,h1,h2,by linarith,?_⟩
  rw [source_eval,hx]


/-- A ranking certificate for directed acyclicity, including every added vertex. -/
def rank {m n : ℕ} : V m n → ℕ
  | .a => 1 | .b => 2 | .c => 3 | .d => 4 | .u _ => 0 | .w _ => 0

theorem arc_rank {m n : ℕ} {x y : V m n} (h : Arc x y) : rank x < rank y := by
  cases h <;> simp [rank]

def sourceRank {β : Type*} (r : β → ℕ) : Option β → ℕ
  | none => 0
  | some x => r x+1

theorem source_rank {β : Type*} {R : β → β → Prop} (r : β → ℕ)
    (h : ∀ x y, R x y → r x<r y) :
    ∀ x y, sourceArc R x y → sourceRank r x < sourceRank r y := by
  intro x y hx
  cases x <;> cases y <;> simp [sourceArc,sourceRank] at hx ⊢
  exact h _ _ hx

theorem rank_four : ∃ r : S4 → ℕ, ∀ x y, R4 x y → r x<r y :=
  ⟨sourceRank (sourceRank (sourceRank (sourceRank rank))),
    source_rank _ (source_rank _ (source_rank _ (source_rank _ (fun _ _ h => arc_rank h))))⟩

theorem avoids_real {z : ℂ} (hz : z.im ≠ 0) (a : ℝ) : z-(a:ℂ) ≠ 0 := by
  intro h
  have hh := congrArg Complex.im h
  simpa using hz (by simpa [Complex.sub_im] using hh)

theorem dist_one_two {z : ℂ} (hz : z.re<3/2) : ‖z-1‖ < ‖z-2‖ := by
  apply (sq_lt_sq₀ (norm_nonneg _) (norm_nonneg _)).mp
  rw [Complex.sq_norm,Complex.sq_norm]
  norm_num [Complex.normSq_apply,Complex.sub_re,Complex.sub_im]
  nlinarith

theorem dist_two_three {z : ℂ} (hz : z.re<3/2) : ‖z-2‖ < ‖z-3‖ := by
  apply (sq_lt_sq₀ (norm_nonneg _) (norm_nonneg _)).mp
  rw [Complex.sq_norm,Complex.sq_norm]
  norm_num [Complex.normSq_apply,Complex.sub_re,Complex.sub_im]
  nlinarith

theorem dist_two_one_right {z : ℂ} (hz : 5/2<z.re) : ‖z-2‖ < ‖z-1‖ := by
  apply (sq_lt_sq₀ (norm_nonneg _) (norm_nonneg _)).mp
  rw [Complex.sq_norm,Complex.sq_norm]
  norm_num [Complex.normSq_apply,Complex.sub_re,Complex.sub_im]
  nlinarith

theorem dist_three_two_right {z : ℂ} (hz : 5/2<z.re) : ‖z-3‖ < ‖z-2‖ := by
  apply (sq_lt_sq₀ (norm_nonneg _) (norm_nonneg _)).mp
  rw [Complex.sq_norm,Complex.sq_norm]
  norm_num [Complex.normSq_apply,Complex.sub_re,Complex.sub_im]
  nlinarith

theorem opposite_log_moduli_left (z : ℂ) (hi : z.im≠0) (hz : z.re<3/2) :
    0<Real.log ‖(z-2)/(z-1)‖ ∧ Real.log ‖(z-2)/(z-3)‖<0 := by
  have h1 : 0<‖z-1‖ := norm_pos_iff.mpr (by simpa using avoids_real hi 1)
  have h2 : 0<‖z-2‖ := norm_pos_iff.mpr (by simpa using avoids_real hi 2)
  have h3 : 0<‖z-3‖ := norm_pos_iff.mpr (by simpa using avoids_real hi 3)
  rw [norm_div,norm_div]
  refine ⟨Real.log_pos ((one_lt_div h1).mpr (dist_one_two hz)),?_⟩
  exact Real.log_neg (div_pos h2 h3) ((div_lt_one h3).mpr (dist_two_three hz))

theorem opposite_log_moduli_right (z : ℂ) (hi : z.im≠0) (hz : 5/2<z.re) :
    Real.log ‖(z-2)/(z-1)‖<0 ∧ 0<Real.log ‖(z-2)/(z-3)‖ := by
  have h1 : 0<‖z-1‖ := norm_pos_iff.mpr (by simpa using avoids_real hi 1)
  have h2 : 0<‖z-2‖ := norm_pos_iff.mpr (by simpa using avoids_real hi 2)
  have h3 : 0<‖z-3‖ := norm_pos_iff.mpr (by simpa using avoids_real hi 3)
  rw [norm_div,norm_div]
  exact ⟨Real.log_neg (div_pos h2 h1) ((div_lt_one h1).mpr (dist_two_one_right hz)),
    Real.log_pos ((one_lt_div h3).mpr (dist_three_two_right hz))⟩

theorem derivative_nonzero (z : ℂ) (hi : z.im≠0) (t : ℝ) :
    (1/(z-2))*(1/(z-1)-(t:ℂ)/(z-3)) ≠ 0 := by
  have h1 : z-1≠0 := by simpa using avoids_real hi 1
  have h2 : z-2≠0 := by simpa using avoids_real hi 2
  have h3 : z-3≠0 := by simpa using avoids_real hi 3
  intro he
  have he' := (mul_eq_zero.mp he).resolve_left (div_ne_zero one_ne_zero h2)
  have hc : z-3 = (t:ℂ)*(z-1) := by
    have hh := (div_eq_div_iff h1 h3).mp (sub_eq_zero.mp he')
    simpa using hh
  have hIm := congrArg Complex.im hc
  have hRe := congrArg Complex.re hc
  norm_num [Complex.sub_im,Complex.mul_im,Complex.sub_re,Complex.mul_re] at hIm hRe
  have ht : t=1 := by
    have hh : (t-1)*z.im=0 := by linarith
    exact sub_eq_zero.mp ((mul_eq_zero.mp hh).resolve_right hi)
  rw [ht] at hRe
  linarith

end
end CoxDuffy
