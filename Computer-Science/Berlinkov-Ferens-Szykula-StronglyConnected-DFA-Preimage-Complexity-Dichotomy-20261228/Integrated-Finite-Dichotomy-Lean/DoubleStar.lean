import Mathlib.Tactic
import Mathlib.Data.Fintype.Card
import Mathlib.Data.ZMod.Basic

noncomputable section
namespace DoubleStar

variable {A B Alphabet : Type*}

def Run {Q Γ : Type*} (step : Γ→Q→Q) : List Γ→Q→Q
  | [],q => q
  | a::w,q => Run step w (step a q)

@[simp] theorem run_nil {Q Γ : Type*} (step : Γ→Q→Q) (q : Q) : Run step [] q=q := rfl
@[simp] theorem run_cons {Q Γ : Type*} (step : Γ→Q→Q) (a : Γ) (w : List Γ) (q : Q) :
    Run step (a::w) q=Run step w (step a q) := rfl

theorem run_append {Q Γ : Type*} (step : Γ→Q→Q) (u v : List Γ) (q : Q) :
    Run step (u++v) q=Run step v (Run step u q) := by
  induction u generalizing q with
  | nil => rfl
  | cons a u ih => exact ih _

def Edge (a₀ : A) (b₀ : B) := {p : A×B // p.1=a₀ ∨ p.2=b₀}
abbrev Letter (Alphabet : Type*) (a₀ : A) (b₀ : B) := Alphabet ⊕ (Edge a₀ b₀ × Bool)

def Guard (a₀ : A) (b₀ : B) : A⊕B→A⊕B→Prop
  | Sum.inl a,Sum.inr b | Sum.inr b,Sum.inl a => a=a₀ ∨ b=b₀
  | _,_ => False

def Cross : A⊕B→A⊕B→Prop
  | Sum.inl _,Sum.inr _ | Sum.inr _,Sum.inl _ => True
  | _,_ => False

def Step (a₀ : A) (b₀ : B) (δ : Alphabet→A→A) : Letter Alphabet a₀ b₀→A⊕B→A⊕B
  | Sum.inl c,Sum.inl a => Sum.inl (δ c a)
  | Sum.inl _,Sum.inr b => Sum.inr b
  | Sum.inr (e,false),Sum.inl _ => Sum.inl e.1.1
  | Sum.inr (e,false),Sum.inr _ => Sum.inr e.1.2
  | Sum.inr (e,true),Sum.inl _ => Sum.inr e.1.2
  | Sum.inr (e,true),Sum.inr _ => Sum.inl e.1.1

theorem guard_cross (a₀ : A) (b₀ : B) (p q : A⊕B) : Guard a₀ b₀ p q→Cross p q := by
  cases p <;> cases q <;> simp [Guard,Cross]

theorem cross_distinct (p q : A⊕B) (h : Cross p q) : p≠q := by
  cases p <;> cases q <;> simp [Cross] at h ⊢

theorem step_preserves_cross (a₀ : A) (b₀ : B) (δ : Alphabet→A→A) (c : Letter Alphabet a₀ b₀)
    (p q : A⊕B) (h : Cross p q) : Cross (Step a₀ b₀ δ c p) (Step a₀ b₀ δ c q) := by
  cases c with
  | inl c => cases p <;> cases q <;> simp [Cross,Step] at h ⊢
  | inr e => rcases e with ⟨e,tag⟩; cases tag <;> cases p <;> cases q <;> simp [Cross,Step] at h ⊢

theorem step_preserves_guard (a₀ : A) (b₀ : B) (δ : Alphabet→A→A) (hs : ∀ c, δ c a₀=a₀)
    (c : Letter Alphabet a₀ b₀) (p q : A⊕B) (h : Guard a₀ b₀ p q) :
    Guard a₀ b₀ (Step a₀ b₀ δ c p) (Step a₀ b₀ δ c q) := by
  cases c with
  | inl c =>
    cases p <;> cases q <;> simp [Guard,Step] at h ⊢
    all_goals rcases h with h|h
    all_goals simp [h,hs]
  | inr e =>
    rcases e with ⟨e,tag⟩
    cases tag <;> cases p <;> cases q <;> simp [Guard,Step] at h ⊢
    all_goals exact e.property

theorem run_preserves_cross (a₀ : A) (b₀ : B) (δ : Alphabet→A→A) (w : List (Letter Alphabet a₀ b₀))
    (p q : A⊕B) (h : Cross p q) :
    Cross (Run (Step a₀ b₀ δ) w p) (Run (Step a₀ b₀ δ) w q) := by
  induction w generalizing p q with
  | nil => exact h
  | cons c w ih => exact ih _ _ (step_preserves_cross a₀ b₀ δ c p q h)

theorem run_preserves_guard (a₀ : A) (b₀ : B) (δ : Alphabet→A→A) (hs : ∀ c, δ c a₀=a₀)
    (w : List (Letter Alphabet a₀ b₀)) (p q : A⊕B) (h : Guard a₀ b₀ p q) :
    Guard a₀ b₀ (Run (Step a₀ b₀ δ) w p) (Run (Step a₀ b₀ δ) w q) := by
  induction w generalizing p q with
  | nil => exact h
  | cons c w ih => exact ih _ _ (step_preserves_guard a₀ b₀ δ hs c p q h)

theorem ordinary_run_left (a₀ : A) (b₀ : B) (δ : Alphabet→A→A) (w : List Alphabet) (a : A) :
    Run (Step a₀ b₀ δ) (w.map Sum.inl) (Sum.inl a)=Sum.inl (Run δ w a) := by
  induction w generalizing a with
  | nil => rfl
  | cons c w ih => exact ih _

theorem ordinary_run_right (a₀ : A) (b₀ : B) (δ : Alphabet→A→A) (w : List Alphabet) (b : B) :
    Run (Step a₀ b₀ δ) (w.map Sum.inl) (Sum.inr b)=Sum.inr b := by
  induction w with
  | nil => rfl
  | cons c w ih => exact ih

def Collapse (a₀ : A) (b₀ : B) (δ : Alphabet→A→A) (w : List (Letter Alphabet a₀ b₀)) : Prop :=
  ∃ p q, Guard a₀ b₀ p q ∧
    (∀ a, Run (Step a₀ b₀ δ) w (Sum.inl a)=p) ∧
    (∀ b, Run (Step a₀ b₀ δ) w (Sum.inr b)=q)

theorem word_dichotomy (a₀ : A) (b₀ : B) (δ : Alphabet→A→A) (hs : ∀ c, δ c a₀=a₀)
    (w : List (Letter Alphabet a₀ b₀)) :
    (∃ u : List Alphabet, w=u.map Sum.inl) ∨ Collapse a₀ b₀ δ w := by
  induction w with
  | nil => exact Or.inl ⟨[],rfl⟩
  | cons c w ih =>
    cases c with
    | inl c =>
      rcases ih with ⟨u,rfl⟩|⟨p,q,hg,hp,hq⟩
      · exact Or.inl ⟨c::u,rfl⟩
      · exact Or.inr ⟨p,q,hg,fun a=>hp (δ c a),fun b=>hq b⟩
    | inr e =>
      rcases e with ⟨e,tag⟩
      cases tag
      · exact Or.inr ⟨Run (Step a₀ b₀ δ) w (Sum.inl e.1.1),
          Run (Step a₀ b₀ δ) w (Sum.inr e.1.2),
          run_preserves_guard a₀ b₀ δ hs w _ _ e.property,fun _=>rfl,fun _=>rfl⟩
      · exact Or.inr ⟨Run (Step a₀ b₀ δ) w (Sum.inr e.1.2),
          Run (Step a₀ b₀ δ) w (Sum.inl e.1.1),
          run_preserves_guard a₀ b₀ δ hs w _ _ e.property,fun _=>rfl,fun _=>rfl⟩

theorem special_collapse (a₀ : A) (b₀ : B) (δ : Alphabet→A→A) (hs : ∀ c, δ c a₀=a₀)
    (w : List (Letter Alphabet a₀ b₀)) (h : ∃ e : Edge a₀ b₀ × Bool, Sum.inr e∈w) :
    Collapse a₀ b₀ δ w := by
  rcases word_dichotomy a₀ b₀ δ hs w with ⟨u,rfl⟩|hc
  · obtain ⟨e,he⟩ := h
    simp at he
  · exact hc

theorem one_letter_strong_connectivity (a₀ : A) (b₀ : B) (δ : Alphabet→A→A) (p q : A⊕B) :
    ∃ c : Letter Alphabet a₀ b₀, Step a₀ b₀ δ c p=q := by
  cases p <;> cases q
  case inl.inl a b => exact ⟨Sum.inr (⟨(b,b₀),Or.inr rfl⟩,false),rfl⟩
  case inl.inr a b => exact ⟨Sum.inr (⟨(a₀,b),Or.inl rfl⟩,true),rfl⟩
  case inr.inl a b => exact ⟨Sum.inr (⟨(b,b₀),Or.inr rfl⟩,true),rfl⟩
  case inr.inr a b => exact ⟨Sum.inr (⟨(a₀,b),Or.inl rfl⟩,false),rfl⟩

theorem strong_connectivity (a₀ : A) (b₀ : B) (δ : Alphabet→A→A) (p q : A⊕B) :
    ∃ w : List (Letter Alphabet a₀ b₀), Run (Step a₀ b₀ δ) w p=q := by
  obtain ⟨c,hc⟩ := one_letter_strong_connectivity a₀ b₀ δ p q
  exact ⟨[c],hc⟩

def Mark (F_A : A→Prop) (F_B : B→Prop) : A⊕B→Prop
  | Sum.inl a => F_A a
  | Sum.inr b => F_B b

def PreCount {Q : Type*} (F : Q→Prop) (f : Q→Q) : ℕ :=
  Nat.card {q : Q // F (f q)}

def preimageSumEquiv {P : A→Prop} {Q : B→Prop} :
    {v : A⊕B // Mark P Q v} ≃ ({a // P a} ⊕ {b // Q b}) where
  toFun
    | ⟨Sum.inl a,h⟩ => Sum.inl ⟨a,h⟩
    | ⟨Sum.inr b,h⟩ => Sum.inr ⟨b,h⟩
  invFun
    | Sum.inl a => ⟨Sum.inl a.1,a.2⟩
    | Sum.inr b => ⟨Sum.inr b.1,b.2⟩
  left_inv := by rintro ⟨a,h⟩; cases a <;> rfl
  right_inv := by rintro (a|b) <;> rfl

theorem mark_card [Finite A] [Finite B] (F_A : A→Prop) (F_B : B→Prop) :
    Nat.card {q : A⊕B // Mark F_A F_B q}=Nat.card {a // F_A a}+Nat.card {b // F_B b} := by
  rw [Nat.card_congr preimageSumEquiv,Nat.card_sum]

theorem ordinary_precount [Finite A] [Finite B] (a₀ : A) (b₀ : B) (δ : Alphabet→A→A)
    (F_A : A→Prop) (F_B : B→Prop) (w : List Alphabet) :
    PreCount (Mark F_A F_B) (Run (Step a₀ b₀ δ) (w.map Sum.inl)) =
    PreCount F_A (Run δ w)+Nat.card {b // F_B b} := by
  let e : {q : A⊕B // Mark F_A F_B (Run (Step a₀ b₀ δ) (w.map Sum.inl) q)} ≃
      {q : A⊕B // Mark (fun a=>F_A (Run δ w a)) F_B q} :=
    Equiv.subtypeEquiv (Equiv.refl _) (by
      intro q
      cases q
      · rw [ordinary_run_left]; rfl
      · rw [ordinary_run_right]; rfl)
  unfold PreCount
  rw [Nat.card_congr e,mark_card]

theorem guard_hits_mark (a₀ : A) (b₀ : B) (F_A : A→Prop) (F_B : B→Prop)
    (hA : F_A a₀) (hB : F_B b₀) (p q : A⊕B) (h : Guard a₀ b₀ p q) :
    Mark F_A F_B p ∨ Mark F_A F_B q := by
  cases p <;> cases q <;> simp [Guard,Mark] at h ⊢
  all_goals rcases h with rfl|rfl
  all_goals tauto

theorem collapsed_precount [Finite A] [Finite B] (a₀ : A) (b₀ : B) (δ : Alphabet→A→A)
    (F_A : A→Prop) (F_B : B→Prop) (hA : F_A a₀) (hB : F_B b₀)
    (k : ℕ) (hkA : k≤Nat.card A) (hkB : k≤Nat.card B) (w : List (Letter Alphabet a₀ b₀))
    (h : Collapse a₀ b₀ δ w) :
    k≤PreCount (Mark F_A F_B) (Run (Step a₀ b₀ δ) w) := by
  obtain ⟨p,q,hg,hp,hq⟩ := h
  rcases guard_hits_mark a₀ b₀ F_A F_B hA hB p q hg with hfp|hfq
  · let f : A→{v : A⊕B // Mark F_A F_B (Run (Step a₀ b₀ δ) w v)} :=
      fun a => ⟨Sum.inl a,by rw [hp a]; exact hfp⟩
    exact hkA.trans (Nat.card_le_card_of_injective f (fun a b hab=>Sum.inl.inj (congrArg Subtype.val hab)))
  · let f : B→{v : A⊕B // Mark F_A F_B (Run (Step a₀ b₀ δ) w v)} :=
      fun b => ⟨Sum.inr b,by rw [hq b]; exact hfq⟩
    exact hkB.trans (Nat.card_le_card_of_injective f (fun a b hab=>Sum.inr.inj (congrArg Subtype.val hab)))

theorem special_word_not_shrink [Finite A] [Finite B] (a₀ : A) (b₀ : B) (δ : Alphabet→A→A)
    (hs : ∀ c, δ c a₀=a₀) (F_A : A→Prop) (F_B : B→Prop)
    (hA : F_A a₀) (hB : F_B b₀) (k : ℕ) (hkA : k≤Nat.card A) (hkB : k≤Nat.card B)
    (w : List (Letter Alphabet a₀ b₀)) (hw : ∃ e : Edge a₀ b₀×Bool, Sum.inr e∈w) :
    k≤PreCount (Mark F_A F_B) (Run (Step a₀ b₀ δ) w) :=
  collapsed_precount a₀ b₀ δ F_A F_B hA hB k hkA hkB w (special_collapse a₀ b₀ δ hs w hw)

theorem guard_reduction [Finite A] [Finite B] (a₀ : A) (b₀ : B) (δ : Alphabet→A→A)
    (hs : ∀ c, δ c a₀=a₀) (F_A : A→Prop) (F_B : B→Prop)
    (hA : F_A a₀) (hB : F_B b₀) (k : ℕ) (hkA : k≤Nat.card A) (hkB : k≤Nat.card B)
    (_hcardA : Nat.card {a // F_A a}=2) (hcardB : Nat.card {b // F_B b}=k-2)
    (hk : 2≤k) :
    (∃ w : List Alphabet, PreCount F_A (Run δ w)<2) ↔
    (∃ w : List (Letter Alphabet a₀ b₀), PreCount (Mark F_A F_B) (Run (Step a₀ b₀ δ) w)<k) := by
  constructor
  · rintro ⟨w,hw⟩
    refine ⟨w.map Sum.inl,?_⟩
    rw [ordinary_precount,hcardB]
    omega
  · rintro ⟨w,hw⟩
    rcases word_dichotomy a₀ b₀ δ hs w with ⟨u,rfl⟩|hc
    · refine ⟨u,?_⟩
      rw [ordinary_precount,hcardB] at hw
      omega
    · have hn := collapsed_precount a₀ b₀ δ F_A F_B hA hB k hkA hkB w hc
      omega

theorem target_exact_card [Finite A] [Finite B] (F_A : A→Prop) (F_B : B→Prop) (k : ℕ)
    (hcardA : Nat.card {a // F_A a}=2) (hcardB : Nat.card {b // F_B b}=k-2) (hk : 2≤k) :
    Nat.card {v // Mark F_A F_B v}=k := by
  rw [mark_card,hcardA,hcardB]
  omega

theorem no_reset_word (a₀ : A) (b₀ : B) (δ : Alphabet→A→A) (w : List (Letter Alphabet a₀ b₀)) :
    Run (Step a₀ b₀ δ) w (Sum.inl a₀)≠Run (Step a₀ b₀ δ) w (Sum.inr b₀) :=
  cross_distinct _ _ (run_preserves_cross a₀ b₀ δ w _ _ trivial)

section BinaryLayer

variable {Q : Type*}
variable (m : ℕ) [NeZero m]

def BinaryStep (δ : ZMod m→Q→Q) : Bool→Q×ZMod m→Q×ZMod m
  | false,(q,i) => (δ i q,i)
  | true,(q,i) => (q,i+1)

def Rot : List Bool→ZMod m
  | [] => 0
  | false::w => Rot w
  | true::w => 1+Rot w

def Decode : List Bool→ZMod m→List (ZMod m)
  | [],_ => []
  | false::w,i => i::Decode w i
  | true::w,i => Decode w (i+1)

omit [NeZero m] in
theorem binary_run_formula (δ : ZMod m→Q→Q) (w : List Bool) (q : Q) (i : ZMod m) :
    Run (BinaryStep m δ) w (q,i)=(Run δ (Decode m w i) q,i+Rot m w) := by
  induction w generalizing q i with
  | nil => simp [Decode,Rot]
  | cons c w ih =>
    cases c
    · simpa [BinaryStep,Decode,Rot] using ih (δ i q) i
    · simp only [Run,BinaryStep,Decode,Rot,ih,add_assoc]

def LayerMark (F : Q→Prop) : Q×ZMod m→Prop := fun z => F z.1 ∧ z.2=0

omit [NeZero m] in
theorem binary_preimage_iff (δ : ZMod m→Q→Q) (w : List Bool) (F : Q→Prop)
    (q : Q) (i : ZMod m) :
    LayerMark m F (Run (BinaryStep m δ) w (q,i)) ↔
    F (Run δ (Decode m w i) q) ∧ i= -Rot m w := by
  rw [binary_run_formula]
  simp [LayerMark,eq_neg_iff_add_eq_zero]

def binaryPreimageEquiv (δ : ZMod m→Q→Q) (w : List Bool) (F : Q→Prop) :
    {z : Q×ZMod m // LayerMark m F (Run (BinaryStep m δ) w z)} ≃
    {q : Q // F (Run δ (Decode m w (-Rot m w)) q)} where
  toFun z :=
    ⟨z.1.1,by
      obtain ⟨h,he⟩ := (binary_preimage_iff m δ w F z.1.1 z.1.2).mp z.2
      rwa [he] at h⟩
  invFun q :=
    ⟨(q.1,-Rot m w),(binary_preimage_iff m δ w F q.1 (-Rot m w)).mpr ⟨q.2,rfl⟩⟩
  left_inv z := by
    obtain ⟨_,he⟩ := (binary_preimage_iff m δ w F z.1.1 z.1.2).mp z.2
    exact Subtype.ext (Prod.ext rfl he.symm)
  right_inv q := rfl

omit [NeZero m] in
theorem binary_precount (δ : ZMod m→Q→Q) (w : List Bool) (F : Q→Prop) :
    PreCount (LayerMark m F) (Run (BinaryStep m δ) w)=
    PreCount F (Run δ (Decode m w (-Rot m w))) :=
  Nat.card_congr (binaryPreimageEquiv m δ w F)

def layerMarkEquiv (F : Q→Prop) : {z : Q×ZMod m // LayerMark m F z} ≃ {q : Q // F q} where
  toFun z := ⟨z.1.1,z.2.1⟩
  invFun q := ⟨(q.1,0),⟨q.2,rfl⟩⟩
  left_inv z := Subtype.ext (Prod.ext rfl z.2.2.symm)
  right_inv _ := rfl

omit [NeZero m] in
theorem layer_mark_card (F : Q→Prop) :
    Nat.card {z : Q×ZMod m // LayerMark m F z}=Nat.card {q : Q // F q} :=
  Nat.card_congr (layerMarkEquiv m F)

omit [NeZero m] in
theorem rotate_run (δ : ZMod m→Q→Q) (n : ℕ) (q : Q) (i : ZMod m) :
    Run (BinaryStep m δ) (List.replicate n true) (q,i)=(q,i+(n:ZMod m)) := by
  induction n generalizing i with
  | zero => simp
  | succ n ih =>
    rw [List.replicate_succ,run_cons]
    change Run (BinaryStep m δ) (List.replicate n true) (q,i+1)=_
    rw [ih,Nat.cast_succ]
    congr 1
    ring

def EncodeLetter (i : ZMod m) : List Bool :=
  List.replicate i.val true++[false]++List.replicate (m-i.val) true

def Encode : List (ZMod m)→List Bool
  | [] => []
  | i::w => EncodeLetter m i ++ Encode w

theorem encode_letter_run (δ : ZMod m→Q→Q) (i : ZMod m) (q : Q) :
    Run (BinaryStep m δ) (EncodeLetter m i) (q,0)=(δ i q,0) := by
  unfold EncodeLetter
  simp [run_append,rotate_run,BinaryStep,Nat.cast_sub (ZMod.val_lt i).le]

theorem encode_run (δ : ZMod m→Q→Q) (w : List (ZMod m)) (q : Q) :
    Run (BinaryStep m δ) (Encode m w) (q,0)=(Run δ w q,0) := by
  induction w generalizing q with
  | nil => rfl
  | cons i w ih =>
    rw [Encode,run_append,encode_letter_run,ih]
    rfl

theorem encode_zero_rot (δ : ZMod m→Q→Q) (w : List (ZMod m)) (q : Q) :
    Rot m (Encode m w)=0 := by
  have h := congrArg Prod.snd (encode_run m δ w q)
  rw [binary_run_formula] at h
  simpa using h

theorem encoded_precount (δ : ZMod m→Q→Q) (w : List (ZMod m)) (F : Q→Prop) :
    PreCount (LayerMark m F) (Run (BinaryStep m δ) (Encode m w))=PreCount F (Run δ w) := by
  let e : {z : Q×ZMod m // LayerMark m F (Run (BinaryStep m δ) (Encode m w) z)} ≃
      {q : Q // F (Run δ w q)} :=
    { toFun := fun z=>⟨z.1.1,by
        have hr := encode_zero_rot m δ w z.1.1
        have h := (binary_preimage_iff m δ (Encode m w) F z.1.1 z.1.2).mp z.2
        have he := h.2
        rw [hr,neg_zero] at he
        have hh := z.2
        change LayerMark m F (Run (BinaryStep m δ) (Encode m w) (z.1.1,z.1.2)) at hh
        rw [he,encode_run] at hh
        exact hh.1⟩
      invFun := fun q=>⟨(q.1,0),by rw [encode_run]; exact ⟨q.2,rfl⟩⟩
      left_inv := by
        intro z
        have he := ((binary_preimage_iff m δ (Encode m w) F z.1.1 z.1.2).mp z.2).2
        rw [encode_zero_rot m δ w z.1.1,neg_zero] at he
        exact Subtype.ext (Prod.ext rfl he.symm)
      right_inv := fun _=>rfl }
  exact Nat.card_congr e

theorem binary_reduction (δ : ZMod m→Q→Q) (F : Q→Prop) (k : ℕ) :
    (∃ w : List (ZMod m), PreCount F (Run δ w)<k) ↔
    (∃ w : List Bool, PreCount (LayerMark m F) (Run (BinaryStep m δ) w)<k) := by
  constructor
  · rintro ⟨w,hw⟩
    exact ⟨Encode m w,by rwa [encoded_precount]⟩
  · rintro ⟨w,hw⟩
    exact ⟨Decode m w (-Rot m w),by rwa [binary_precount] at hw⟩

theorem binary_strong_connectivity (δ : ZMod m→Q→Q)
    (hsc : ∀ p q, ∃ w : List (ZMod m), Run δ w p=q) (p q : Q×ZMod m) :
    ∃ w : List Bool, Run (BinaryStep m δ) w p=q := by
  obtain ⟨p,i⟩ := p
  obtain ⟨q,j⟩ := q
  obtain ⟨w,hw⟩ := hsc p q
  refine ⟨List.replicate (-i).val true++Encode m w++List.replicate j.val true,?_⟩
  simp [run_append,rotate_run,encode_run,hw]
end BinaryLayer
section Relabel
variable {Q Γ Γ' : Type*}

def RelabelStep (δ : Γ→Q→Q) (e : Γ ≃ Γ') : Γ'→Q→Q := fun a=>δ (e.symm a)

theorem relabel_run (δ : Γ→Q→Q) (e : Γ ≃ Γ') (w : List Γ') (q : Q) :
    Run (RelabelStep δ e) w q=Run δ (w.map e.symm) q := by
  induction w generalizing q with
  | nil => rfl
  | cons a w ih => exact ih _

theorem relabel_run_forward (δ : Γ→Q→Q) (e : Γ ≃ Γ') (w : List Γ) (q : Q) :
    Run (RelabelStep δ e) (w.map e) q=Run δ w q := by
  rw [relabel_run,List.map_map]
  simp

theorem relabel_shrink (δ : Γ→Q→Q) (e : Γ ≃ Γ') (F : Q→Prop) (k : ℕ) :
    (∃ w : List Γ, PreCount F (Run δ w)<k) ↔
    (∃ w : List Γ', PreCount F (Run (RelabelStep δ e) w)<k) := by
  constructor
  · rintro ⟨w,hw⟩
    refine ⟨w.map e,?_⟩
    convert hw using 2
    funext q
    exact relabel_run_forward δ e w q
  · rintro ⟨w,hw⟩
    refine ⟨w.map e.symm,?_⟩
    convert hw using 2
    funext q
    exact (relabel_run δ e w q).symm

theorem relabel_sc (δ : Γ→Q→Q) (e : Γ ≃ Γ')
    (hsc : ∀ p q, ∃ w : List Γ, Run δ w p=q) (p q : Q) :
    ∃ w : List Γ', Run (RelabelStep δ e) w p=q := by
  obtain ⟨w,hw⟩ := hsc p q
  exact ⟨w.map e,(relabel_run_forward δ e w p).trans hw⟩

theorem finite_alphabet_binary_exists [Finite Γ] [Nonempty Γ] (δ : Γ→Q→Q)
    (F : Q→Prop) (k : ℕ) (hsc : ∀ p q, ∃ w : List Γ, Run δ w p=q) :
    ∃ m : ℕ, 0<m ∧ ∃ δ' : Bool→Q×ZMod m→Q×ZMod m,
      (∀ p q, ∃ w : List Bool, Run δ' w p=q) ∧
      Nat.card {z : Q×ZMod m // LayerMark m F z}=Nat.card {q : Q // F q} ∧
      ((∃ w : List Γ, PreCount F (Run δ w)<k) ↔
        (∃ w : List Bool, PreCount (LayerMark m F) (Run δ' w)<k)) := by
  letI : Fintype Γ := Fintype.ofFinite Γ
  let m := Fintype.card Γ
  have hm : 0<m := Fintype.card_pos
  letI : NeZero m := ⟨by omega⟩
  let e : Γ ≃ ZMod m := (Fintype.equivFin Γ).trans (ZMod.finEquiv m).toEquiv
  let δ' := RelabelStep δ e
  exact ⟨m,hm,BinaryStep m δ',binary_strong_connectivity m δ' (relabel_sc δ e hsc),
    layer_mark_card m F,(relabel_shrink δ e F k).trans (binary_reduction m δ' F k)⟩
end Relabel

section Canonical
variable (k : ℕ)

def GuardSideMark (b : Fin k) : Prop := b.val<k-2

def canonicalSideEquiv : {b : Fin k // GuardSideMark k b} ≃ Fin (k-2) where
  toFun b := ⟨b.1.val,b.2⟩
  invFun b := ⟨⟨b.val,b.isLt.trans_le (Nat.sub_le _ _)⟩,b.isLt⟩
  left_inv _ := rfl
  right_inv _ := rfl

theorem canonicalSideCard : Nat.card {b : Fin k // GuardSideMark k b}=k-2 := by
  rw [Nat.card_congr (canonicalSideEquiv k)]
  simp

theorem canonical_guard_binary_reduction [Finite A] [Finite Alphabet] (hk : 3≤k)
    (a₀ : A) (δ : Alphabet→A→A) (hs : ∀ c, δ c a₀=a₀)
    (F_A : A→Prop) (hA : F_A a₀) (hcardA : Nat.card {a // F_A a}=2)
    (hkA : k≤Nat.card A) :
    ∃ m : ℕ, 0<m ∧ ∃ δ' : Bool→(A⊕Fin k)×ZMod m→(A⊕Fin k)×ZMod m,
      (∀ p q, ∃ w : List Bool, Run δ' w p=q) ∧
      Nat.card {z : (A⊕Fin k)×ZMod m // LayerMark m (Mark F_A (GuardSideMark k)) z}=k ∧
      ((∃ w : List Alphabet, PreCount F_A (Run δ w)<2) ↔
        (∃ w : List Bool, PreCount (LayerMark m (Mark F_A (GuardSideMark k))) (Run δ' w)<k)) := by
  let b₀ : Fin k := ⟨0,by omega⟩
  have hB : GuardSideMark k b₀ := by change 0<k-2; omega
  have hkB : k≤Nat.card (Fin k) := by simp
  letI : Finite (Edge a₀ b₀) := by unfold Edge; infer_instance
  letI : Nonempty (Letter Alphabet a₀ b₀) := ⟨Sum.inr (⟨(a₀,b₀),Or.inl rfl⟩,false)⟩
  obtain ⟨m,hm,δ',hsc,hcard,he⟩ := finite_alphabet_binary_exists (Step a₀ b₀ δ)
    (Mark F_A (GuardSideMark k)) k (strong_connectivity a₀ b₀ δ)
  refine ⟨m,hm,δ',hsc,?_,?_⟩
  · rw [hcard,target_exact_card F_A (GuardSideMark k) k hcardA (canonicalSideCard k) (by omega)]
  · exact (guard_reduction a₀ b₀ δ hs F_A (GuardSideMark k) hA hB k hkA hkB hcardA
      (canonicalSideCard k) (by omega)).trans he
end Canonical
section Extension
variable {Q Γ : Type*} [Finite Q]

theorem preCount_compl (F : Q→Prop) (f : Q→Q) :
    PreCount F f+PreCount (fun q=>¬F q) f=Nat.card Q := by
  classical
  unfold PreCount
  rw [←Nat.card_sum]
  exact Nat.card_congr (Equiv.sumCompl (fun q=>F (f q)))

theorem complement_card (F : Q→Prop) :
    Nat.card {q // F q}+Nat.card {q // ¬F q}=Nat.card Q := preCount_compl F id

theorem shrink_iff_extend (F : Q→Prop) (f : Q→Q) :
    PreCount F f<Nat.card {q // F q} ↔
      Nat.card {q // ¬F q}<PreCount (fun q=>¬F q) f := by
  have h1 := preCount_compl F f
  have h2 := complement_card F
  omega

theorem word_shrink_iff_extend (δ : Γ→Q→Q) (F : Q→Prop) :
    (∃ w : List Γ,PreCount F (Run δ w)<Nat.card {q // F q}) ↔
      (∃ w : List Γ,Nat.card {q // ¬F q}<PreCount (fun q=>¬F q) (Run δ w)) := by
  constructor
  · rintro ⟨w,hw⟩
    exact ⟨w,(shrink_iff_extend F (Run δ w)).mp hw⟩
  · rintro ⟨w,hw⟩
    exact ⟨w,(shrink_iff_extend F (Run δ w)).mpr hw⟩
end Extension

theorem exact_binary_extensibility_reduction [Finite A] [Finite Alphabet] (k : ℕ) (hk : 3≤k)
    (a₀ : A) (δ : Alphabet→A→A) (hs : ∀ c, δ c a₀=a₀)
    (F_A : A→Prop) (hA : F_A a₀) (hcardA : Nat.card {a // F_A a}=2)
    (hkA : k≤Nat.card A) :
    ∃ m : ℕ, 0<m ∧ ∃ δ' : Bool→(A⊕Fin k)×ZMod m→(A⊕Fin k)×ZMod m,
      (∀ p q, ∃ w : List Bool, Run δ' w p=q) ∧
      Nat.card {z : (A⊕Fin k)×ZMod m // LayerMark m (Mark F_A (GuardSideMark k)) z}=k ∧
      ((∃ w : List Alphabet, Nat.card {a // ¬F_A a}<PreCount (fun a=>¬F_A a) (Run δ w)) ↔
       (∃ w : List Bool, Nat.card {z // ¬LayerMark m (Mark F_A (GuardSideMark k)) z}<
          PreCount (fun z=>¬LayerMark m (Mark F_A (GuardSideMark k)) z) (Run δ' w))) := by
  obtain ⟨m,hm,δ',hsc,hcard,he⟩ := canonical_guard_binary_reduction k hk a₀ δ hs F_A hA hcardA hkA
  letI : NeZero m := ⟨by omega⟩
  letI : Finite (ZMod m) := Finite.of_fintype _
  refine ⟨m,hm,δ',hsc,hcard,?_⟩
  rw [←word_shrink_iff_extend δ F_A,←word_shrink_iff_extend δ' (LayerMark m (Mark F_A (GuardSideMark k))),
    hcardA,hcard]
  exact he

end DoubleStar

#print axioms DoubleStar.run_nil
#print axioms DoubleStar.run_cons
#print axioms DoubleStar.run_append
#print axioms DoubleStar.guard_cross
#print axioms DoubleStar.cross_distinct
#print axioms DoubleStar.step_preserves_cross
#print axioms DoubleStar.step_preserves_guard
#print axioms DoubleStar.run_preserves_cross
#print axioms DoubleStar.run_preserves_guard
#print axioms DoubleStar.ordinary_run_left
#print axioms DoubleStar.ordinary_run_right
#print axioms DoubleStar.word_dichotomy
#print axioms DoubleStar.special_collapse
#print axioms DoubleStar.one_letter_strong_connectivity
#print axioms DoubleStar.strong_connectivity
#print axioms DoubleStar.mark_card
#print axioms DoubleStar.ordinary_precount
#print axioms DoubleStar.guard_hits_mark
#print axioms DoubleStar.collapsed_precount
#print axioms DoubleStar.special_word_not_shrink
#print axioms DoubleStar.guard_reduction
#print axioms DoubleStar.target_exact_card
#print axioms DoubleStar.no_reset_word
#print axioms DoubleStar.binary_run_formula
#print axioms DoubleStar.binary_preimage_iff
#print axioms DoubleStar.binary_precount
#print axioms DoubleStar.layer_mark_card
#print axioms DoubleStar.rotate_run
#print axioms DoubleStar.encode_letter_run
#print axioms DoubleStar.encode_run
#print axioms DoubleStar.encode_zero_rot
#print axioms DoubleStar.encoded_precount
#print axioms DoubleStar.binary_reduction
#print axioms DoubleStar.binary_strong_connectivity
#print axioms DoubleStar.relabel_run
#print axioms DoubleStar.relabel_run_forward
#print axioms DoubleStar.relabel_shrink
#print axioms DoubleStar.relabel_sc
#print axioms DoubleStar.finite_alphabet_binary_exists
#print axioms DoubleStar.canonicalSideCard
#print axioms DoubleStar.canonical_guard_binary_reduction
#print axioms DoubleStar.preCount_compl
#print axioms DoubleStar.complement_card
#print axioms DoubleStar.shrink_iff_extend
#print axioms DoubleStar.word_shrink_iff_extend
#print axioms DoubleStar.exact_binary_extensibility_reduction
