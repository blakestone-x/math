import Mathlib.Data.Fintype.Card
import Mathlib.Data.Fintype.Powerset
import Mathlib.Data.Fintype.EquivFin
import Mathlib.Data.Fin.Tuple.Basic
import Mathlib.Data.Finset.Sort
import Mathlib.NumberTheory.Divisors
import Mathlib.Data.Nat.Sqrt
import Mathlib.Tactic

set_option linter.unusedVariables false

namespace DescentStretch
noncomputable section
open Finset

variable {m d : ℕ}

abbrev BlockRank (m d : ℕ) := (Fin m × Fin d) ≃ Fin (m*d)

/-- Coarse relation induced by arbitrary prescribed adjacent orientations. -/
def coarse (J : Fin m → Bool) (a b : Fin m) : Prop :=
  (a.val+1=b.val ∧ J a=false) ∨ (b.val+1=a.val ∧ J b=true)

/-- True chain blow-up rank assignments, with every cross-chain inequality. -/
def LexRank (R : Fin m → Fin m → Prop) (r : BlockRank m d) : Prop :=
  (∀ b : Fin m, StrictMono fun j : Fin d => r (b,j)) ∧
  ∀ a b : Fin m, R a b → ∀ j k : Fin d, r (a,j)<r (b,k)

def Internal (I : Fin m → Fin d → Bool) (p : ∀ b : Fin m, Equiv.Perm (Fin d)) : Prop :=
  ∀ (b : Fin m) (j k : Fin d), j.val+1=k.val → (p b j<p b k ↔ I b j=false)

/-- Exact descent conditions on all physically adjacent positions. -/
def Exact (I : Fin m → Fin d → Bool) (J : Fin m → Bool) (r : BlockRank m d) : Prop :=
  (∀ b j k, j.val+1=k.val → (r (b,j)<r (b,k) ↔ I b j=false)) ∧
  ∀ (a b : Fin m) (j k : Fin d), a.val+1=b.val → j.val+1=d → k.val=0 →
    (r (a,j)<r (b,k) ↔ J a=false)

def blockPerm (p : ∀ b : Fin m, Equiv.Perm (Fin d)) : Equiv.Perm (Fin m × Fin d) where
  toFun x := (x.1,p x.1 x.2)
  invFun x := (x.1,(p x.1).symm x.2)
  left_inv x := by rcases x with ⟨a,j⟩; simp
  right_inv x := by rcases x with ⟨a,j⟩; simp

def transport (p : ∀ b : Fin m, Equiv.Perm (Fin d)) (r : BlockRank m d) :
    BlockRank m d := (blockPerm p).trans r

theorem transport_injective (p : ∀ b : Fin m, Equiv.Perm (Fin d)) :
    Function.Injective (transport p) := by
  intro r s h
  apply Equiv.ext
  intro x
  have hh := congrArg (fun e : BlockRank m d => e ((blockPerm p).symm x)) h
  simpa [transport] using hh

theorem lex_transport_exact (I : Fin m → Fin d → Bool) (J : Fin m → Bool)
    (p : ∀ b, Equiv.Perm (Fin d)) (hp : Internal I p)
    (r : BlockRank m d) (hr : LexRank (coarse J) r) :
    Exact I J (transport p r) := by
  constructor
  · intro b j k hj
    change r (b,p b j)<r (b,p b k) ↔ I b j=false
    exact ((hr.1 b).lt_iff_lt).trans (hp b j k hj)
  · intro a b j k hab _ _
    change r (a,p a j)<r (b,p b k) ↔ J a=false
    cases h : J a
    · simp only [iff_true]
      exact hr.2 a b (Or.inl ⟨hab,h⟩) _ _
    · simp only [Bool.true_eq_false, iff_false]
      exact not_lt_of_gt (hr.2 b a (Or.inr ⟨hab,h⟩) _ _)

theorem lex_count_le_exact (I : Fin m → Fin d → Bool) (J : Fin m → Bool)
    (p : ∀ b, Equiv.Perm (Fin d)) (hp : Internal I p) :
    Nat.card {r : BlockRank m d // LexRank (coarse J) r} ≤
    Nat.card {r : BlockRank m d // Exact I J r} := by
  apply Nat.card_le_card_of_injective (f := fun r =>
    (⟨transport p r.val,lex_transport_exact I J p hp r.val r.property⟩ :
      {r : BlockRank m d // Exact I J r}))
  intro a b h
  exact Subtype.ext (transport_injective p (congrArg Subtype.val h))


/-- Every Boolean descent word has a permutation, by appending a new extreme. -/
theorem word_realizable (n : ℕ) : ∀ I : Fin n → Bool,
    ∃ p : Equiv.Perm (Fin n), ∀ j k : Fin n, j.val+1=k.val →
       (p j<p k ↔ I j=false) := by
  induction n with
  | zero =>
    intro I
    exact ⟨Equiv.refl _,fun j=>Fin.elim0 j⟩
  | succ n ih =>
    intro I
    obtain ⟨p,hp⟩ := ih (fun j=>I j.castSucc)
    by_cases hn : n=0
    · subst n
      exact ⟨Equiv.refl _,by intro j k hj; omega⟩
    let last : Fin n := ⟨n-1,by omega⟩
    let desc := I last.castSucc
    let g : Fin (n+1) → Fin (n+1) :=
      Fin.lastCases (if desc then 0 else Fin.last n)
        (fun j => if desc then (p j).succ else (p j).castSucc)
    have hinj : Function.Injective g := by
      intro a b hab
      revert hab
      refine Fin.lastCases ?_ (fun a' => ?_) a <;>
        refine Fin.lastCases ?_ (fun b' => ?_) b <;>
        simp [g] <;> split <;> intro h
      · have hh := congrArg Fin.val h; simp at hh
      · have hh := congrArg Fin.val h; simp at hh; omega
      · have hh := congrArg Fin.val h; simp at hh
      · have hh := congrArg Fin.val h; simp at hh; omega
      · exact p.injective (Fin.succ_injective _ h)
      · exact p.injective (Fin.castSucc_injective _ h)
    let q : Equiv.Perm (Fin (n+1)) := Equiv.ofBijective g ⟨hinj,
      (Finite.injective_iff_surjective).mp hinj⟩
    refine ⟨q,?_⟩
    intro j k hj
    have hnj : j.val<n := by omega
    let j' : Fin n := ⟨j.val,hnj⟩
    have hj' : j=j'.castSucc := by rfl
    by_cases hk : k.val<n
    · let k' : Fin n := ⟨k.val,hk⟩
      have hk' : k=k'.castSucc := by rfl
      rw [hj',hk']
      change g j'.castSucc<g k'.castSucc ↔ I j'.castSucc=false
      simp only [g,Fin.lastCases_castSucc]
      split <;> simpa using hp j' k' hj
    · have hk' : k=Fin.last n := by apply Fin.ext; simp; omega
      have hlast : j'=last := by apply Fin.ext; simp [j',last]; omega
      rw [hj',hlast,hk']
      change g last.castSucc<g (Fin.last n) ↔ I last.castSucc=false
      simp only [g,Fin.lastCases_castSucc,Fin.lastCases_last]
      cases h : desc
      · simp [h,desc] 
      · simp [h,desc]

theorem internal_realizable (I : Fin m → Fin d → Bool) :
    ∃ p : ∀ b : Fin m, Equiv.Perm (Fin d), Internal I p := by
  choose p hp using (fun b : Fin m => word_realizable d (I b))
  exact ⟨p,hp⟩

theorem lex_count_unconditional (I : Fin m → Fin d → Bool) (J : Fin m → Bool) :
    Nat.card {r : BlockRank m d // LexRank (coarse J) r} ≤
    Nat.card {r : BlockRank m d // Exact I J r} := by
  obtain ⟨p,hp⟩ := internal_realizable I
  exact lex_count_le_exact I J p hp


def flat (m d : ℕ) : Fin m × Fin d ≃ Fin (m*d) := finProdFinEquiv

theorem flat_val (a : Fin m) (j : Fin d) :
    (flat m d (a,j)).val=j.val+d*a.val := rfl

theorem flat_adjacent (a b : Fin m) (j k : Fin d)
    (h : (flat m d (a,j)).val+1=(flat m d (b,k)).val) :
    (a=b ∧ j.val+1=k.val) ∨
      (a.val+1=b.val ∧ j.val+1=d ∧ k.val=0) := by
  rw [flat_val,flat_val] at h
  have h₁ : a.val≤b.val := by
    by_contra! hlt
    have hh := Nat.mul_le_mul_left d (show b.val+1≤a.val by omega)
    rw [Nat.mul_add,Nat.mul_one] at hh
    omega
  have h₂ : b.val≤a.val+1 := by
    by_contra! hlt
    have hh := Nat.mul_le_mul_left d (show a.val+2≤b.val by omega)
    rw [Nat.mul_add] at hh
    omega
  rcases Nat.eq_or_lt_of_le h₁ with he|hl
  · have he' : a=b := Fin.ext he
    left
    rw [he] at h
    exact ⟨he',by omega⟩
  · have he : b.val=a.val+1 := by omega
    right
    rw [he,Nat.mul_add,Nat.mul_one] at h
    exact ⟨he.symm,by omega,by omega⟩

def internalWord (I : Fin (m*d) → Bool) : Fin m → Fin d → Bool :=
  fun a j => I (flat m d (a,j))

def boundaryWord (hd : 0<d) (I : Fin (m*d) → Bool) : Fin m → Bool :=
  fun a => I (flat m d (a,⟨d-1,by omega⟩))

def WordRank (n : ℕ) (I : Fin n→Bool) (p : Equiv.Perm (Fin n)) : Prop :=
  ∀ j k : Fin n, j.val+1=k.val → (p j<p k ↔ I j=false)

theorem flatten_exact (hd : 0<d) (I : Fin (m*d)→Bool) (r : BlockRank m d)
    (hr : Exact (internalWord I) (boundaryWord hd I) r) :
    WordRank (m*d) I ((flat m d).symm.trans r) := by
  intro u v huv
  generalize hu : (flat m d).symm u = x
  obtain ⟨a,j⟩ := x
  generalize hv : (flat m d).symm v = y
  obtain ⟨b,k⟩ := y
  have huw : flat m d (a,j)=u := by rw [←hu]; simp
  have hvw : flat m d (b,k)=v := by rw [←hv]; simp
  have hh : (flat m d (a,j)).val+1=(flat m d (b,k)).val := by rwa [huw,hvw]
  change r ((flat m d).symm u)<r ((flat m d).symm v) ↔ I u=false
  rw [hu,hv,←huw]
  rcases flat_adjacent a b j k hh with ⟨rfl,hjk⟩|⟨hab,hjd,hk⟩
  · exact hr.1 a j k hjk
  · have hj : j=(⟨d-1,by omega⟩ : Fin d) := by apply Fin.ext; simp; omega
    simpa [boundaryWord,hj] using hr.2 a b j k hab hjd hk

theorem flatten_injective :
    Function.Injective (fun r : BlockRank m d => (flat m d).symm.trans r) := by
  intro r s h
  apply Equiv.ext
  intro x
  have hh := congrArg (fun e : Equiv.Perm (Fin (m*d)) => e (flat m d x)) h
  simpa using hh

theorem exact_word_count_bound (hd : 0<d) (I : Fin (m*d)→Bool) :
    Nat.card {r : BlockRank m d // LexRank (coarse (boundaryWord hd I)) r} ≤
    Nat.card {p : Equiv.Perm (Fin (m*d)) // WordRank (m*d) I p} := by
  apply (lex_count_unconditional (internalWord I) (boundaryWord hd I)).trans
  apply Nat.card_le_card_of_injective (f:=fun r=>
    (⟨(flat m d).symm.trans r.val,flatten_exact hd I r.val r.property⟩ :
      {p : Equiv.Perm (Fin (m*d)) // WordRank (m*d) I p}))
  intro r s h
  exact Subtype.ext (flatten_injective (congrArg Subtype.val h))


theorem lex_transitive (hd : 0<d) (R : Fin m → Fin m → Prop) (r : BlockRank m d) :
    LexRank R r ↔ LexRank (Relation.TransGen R) r := by
  constructor
  · intro h
    refine ⟨h.1,?_⟩
    intro a b hab
    induction hab with
    | single h₁ => exact h.2 _ _ h₁
    | tail h₁ h₂ ih =>
      intro j k
      let z : Fin d := ⟨0,hd⟩
      exact (ih j z).trans (h.2 _ _ h₂ z k)
  · intro h
    exact ⟨h.1,fun a b hab=> h.2 a b (.single hab)⟩

theorem small_divisor_factor (n B : ℕ) (hn : n≠0) (hB : n<(B+1)*(B+1))
    (x : n.divisors) : x.val≤B ∨ n/x.val≤B := by
  have hdiv := Nat.dvd_of_mem_divisors x.property
  have hmul := Nat.mul_div_cancel' hdiv
  by_contra! h
  have hle := Nat.mul_le_mul (show B+1≤x.val by omega) (show B+1≤n/x.val by omega)
  rw [hmul] at hle
  omega

theorem divisor_count_bound (n B : ℕ) (hn : n≠0) (hB : n<(B+1)*(B+1)) :
    n.divisors.card≤2*B := by
  let f : n.divisors → Bool × Fin B := fun x =>
    if hx : x.val≤B then
      (false,⟨x.val-1,by have hp := Nat.pos_of_mem_divisors x.property; omega⟩)
    else
      (true,⟨n/x.val-1,by
        have hsmall := (small_divisor_factor n B hn hB x).resolve_left hx
        have hh := Nat.mul_div_cancel' (Nat.dvd_of_mem_divisors x.property)
        have hp : 0<n/x.val := by by_contra! h; simp [Nat.eq_zero_of_le_zero h] at hh; omega
        omega⟩)
  have hinj : Function.Injective f := by
    intro a b h
    have ha := Nat.pos_of_mem_divisors a.property
    have hb := Nat.pos_of_mem_divisors b.property
    have hma := Nat.mul_div_cancel' (Nat.dvd_of_mem_divisors a.property)
    have hmb := Nat.mul_div_cancel' (Nat.dvd_of_mem_divisors b.property)
    have hpa : 0<n/a.val := by by_contra! h'; simp [Nat.eq_zero_of_le_zero h'] at hma; omega
    have hpb : 0<n/b.val := by by_contra! h'; simp [Nat.eq_zero_of_le_zero h'] at hmb; omega
    dsimp [f] at h
    split at h <;> split at h
    · have hh := congrArg (fun z : Bool × Fin B => z.2.val) h
      exact Subtype.ext (by simp at hh; omega)
    · simp at h
    · simp at h
    · have hh := congrArg (fun z : Bool × Fin B => z.2.val) h
      simp at hh
      have he : n/a.val=n/b.val := by omega
      rw [←he] at hmb
      exact Subtype.ext (Nat.eq_of_mul_eq_mul_right hpa (hma.trans hmb.symm))
  have hh := Fintype.card_le_of_injective f hinj
  simpa using hh

theorem divisor_count_sqrt (n : ℕ) (hn : n≠0) :
    n.divisors.card ≤ 2*n.sqrt := by
  apply divisor_count_bound n n.sqrt hn
  exact Nat.lt_succ_sqrt n

abbrev Interleave (d : ℕ) := {S : Finset (Fin (2*d)) // S.card=d}

def leftRank (S : Interleave d) : Fin d ↪o Fin (2*d) :=
  S.val.orderEmbOfFin S.property

theorem complement_card (S : Interleave d) : S.valᶜ.card=d := by
  rw [Finset.card_compl,S.property,Fintype.card_fin]
  omega

def rightRank (S : Interleave d) : Fin d ↪o Fin (2*d) :=
  S.valᶜ.orderEmbOfFin (complement_card S)

theorem left_mem (S : Interleave d) (j : Fin d) :
    leftRank S j∈S.val := by
  unfold leftRank
  rw [← Finset.coe_orderIsoOfFin_apply]
  exact (S.val.orderIsoOfFin S.property j).property

theorem right_notmem (S : Interleave d) (j : Fin d) :
    rightRank S j∉S.val := by
  unfold rightRank
  rw [← Finset.coe_orderIsoOfFin_apply]
  exact Finset.mem_compl.mp (S.valᶜ.orderIsoOfFin (complement_card S) j).property

theorem left_surj (S : Interleave d) (x : Fin (2*d)) (hx : x∈S.val) :
    ∃ j, leftRank S j=x := by
  refine ⟨(S.val.orderIsoOfFin S.property).symm ⟨x,hx⟩,?_⟩
  unfold leftRank
  rw [← Finset.coe_orderIsoOfFin_apply]
  simp

theorem leftRank_injective : Function.Injective (leftRank (d:=d)) := by
  intro S T h
  apply Subtype.ext
  ext x
  constructor <;> intro hx
  · obtain ⟨j,hj⟩ := left_surj S x hx
    rw [←hj,h]
    exact left_mem T j
  · obtain ⟨j,hj⟩ := left_surj T x hx
    rw [←hj,←h]
    exact left_mem S j

def interleaveMap (S : Interleave d) (x : Fin 2 × Fin d) : Fin (2*d) :=
  if x.1=0 then leftRank S x.2 else rightRank S x.2

theorem interleave_injective (S : Interleave d) : Function.Injective (interleaveMap S) := by
  intro a b h
  rcases a with ⟨a,j⟩
  rcases b with ⟨b,k⟩
  fin_cases a <;> fin_cases b <;> simp [interleaveMap] at h ⊢
  · exact h
  · exact (right_notmem S k) (h ▸ left_mem S j)
  · exact (right_notmem S j) (h.symm ▸ left_mem S k)
  · exact h

def interleaveRank (S : Interleave d) : BlockRank 2 d :=
  Equiv.ofBijective (interleaveMap S) ((Fintype.bijective_iff_injective_and_card _).mpr ⟨interleave_injective S,Fintype.card_congr (flat 2 d)⟩)

theorem interleave_lex (S : Interleave d) :
    LexRank (fun _ _ : Fin 2=>False) (interleaveRank S) := by
  constructor
  · intro a j k hj
    change interleaveMap S (a,j) < interleaveMap S (a,k)
    fin_cases a
    · exact (leftRank S).strictMono hj
    · exact (rightRank S).strictMono hj
  · intro a b h
    contradiction

theorem interleaveRank_injective : Function.Injective (interleaveRank (d:=d)) := by
  intro S T h
  apply leftRank_injective
  ext j
  have hh := congrArg (fun r : BlockRank 2 d => r (0,j)) h
  exact congrArg Fin.val hh

theorem two_chain_binomial (d : ℕ) :
    Nat.choose (2*d) d ≤ Nat.card {r : BlockRank 2 d // LexRank (fun _ _ : Fin 2=>False) r} := by
  classical
  have hc : Nat.card (Interleave d)=Nat.choose (2*d) d := by
    unfold Interleave
    rw [Nat.card_eq_fintype_card,Fintype.card_finset_len,Fintype.card_fin]
  rw [←hc]
  apply Nat.card_le_card_of_injective (f:=fun S=>
    (⟨interleaveRank S,interleave_lex S⟩ :
      {r : BlockRank 2 d // LexRank (fun _ _ : Fin 2=>False) r}))
  intro S T h
  exact interleaveRank_injective (congrArg Subtype.val h)

def loSlot (u x : ℕ) : ℕ := if x=u+1 then u else x
def hiSlot (u x : ℕ) : ℕ := if x=u then u+1 else x

theorem slot_separate (u x y : ℕ) (hxy : x<y) (hpair : ¬(x=u ∧ y=u+1)) :
    hiSlot u x < loSlot u y := by
  unfold hiSlot loSlot
  split <;> split <;> omega

def shuffleNat (S : Interleave d) (u x : ℕ) (j : Fin d) : ℕ :=
  if x=u then u*d+(leftRank S j).val
  else if x=u+1 then u*d+(rightRank S j).val
  else x*d+j.val

theorem shuffle_bounds (S : Interleave d) (u x : ℕ) (j : Fin d) :
    loSlot u x*d ≤ shuffleNat S u x j ∧ shuffleNat S u x j < (hiSlot u x+1)*d := by
  unfold shuffleNat loSlot hiSlot
  by_cases h : x=u
  · subst x
    have hn : u≠u+1 := by omega
    simp only [if_neg hn,ite_true,Nat.add_mul,Nat.one_mul]
    have hb := (leftRank S j).isLt
    omega
  · by_cases hh : x=u+1
    · subst x
      have hb := (rightRank S j).isLt
      simp only [if_neg h,ite_true,Nat.add_mul,Nat.one_mul]
      omega
    · simp [h,hh,Nat.add_mul]

theorem shuffle_mono (S : Interleave d) (u x : ℕ) :
    StrictMono (shuffleNat S u x) := by
  intro j k hj
  unfold shuffleNat
  split
  · have h := (leftRank S).strictMono hj
    omega
  · split
    · have h := (rightRank S).strictMono hj
      omega
    · exact Nat.add_lt_add_left hj _

theorem shuffle_separate (S : Interleave d) (u x y : ℕ) (j k : Fin d)
    (hxy : x<y) (hpair : ¬(x=u ∧ y=u+1)) :
    shuffleNat S u x j < shuffleNat S u y k := by
  have h := slot_separate u x y hxy hpair
  have hh := Nat.mul_le_mul_right d (show hiSlot u x+1≤loSlot u y by omega)
  exact (shuffle_bounds S u x j).2.trans_le (hh.trans (shuffle_bounds S u y k).1)

theorem shuffle_pair_distinct (S : Interleave d) (u : ℕ) (j k : Fin d) :
    shuffleNat S u u j ≠ shuffleNat S u (u+1) k := by
  intro h
  unfold shuffleNat at h
  have hn : u+1≠u := by omega
  simp only [if_neg hn,ite_true] at h
  have he : leftRank S j=rightRank S k := by apply Fin.ext; omega
  exact right_notmem S k (he ▸ left_mem S j)

def fullShuffle (S : Interleave d) (u : ℕ) (hu : u+1<m) (e : Equiv.Perm (Fin m))
    (x : Fin m × Fin d) : Fin (m*d) :=
  ⟨shuffleNat S u (e x.1).val x.2,by
    have hh : hiSlot u (e x.1).val+1≤m := by unfold hiSlot; split <;> omega
    exact (shuffle_bounds S u (e x.1).val x.2).2.trans_le (Nat.mul_le_mul_right d hh)⟩

theorem fullShuffle_injective (S : Interleave d) (u : ℕ) (hu : u+1<m)
    (e : Equiv.Perm (Fin m)) : Function.Injective (fullShuffle S u hu e) := by
  intro x y h
  have hh := congrArg Fin.val h
  change shuffleNat S u (e x.1).val x.2=shuffleNat S u (e y.1).val y.2 at hh
  have hne (a b : Fin m × Fin d)
      (hab : (e a.1).val < (e b.1).val) :
      shuffleNat S u (e a.1).val a.2 ≠ shuffleNat S u (e b.1).val b.2 := by
    by_cases hp : (e a.1).val=u ∧ (e b.1).val=u+1
    · rw [hp.1,hp.2]
      exact shuffle_pair_distinct S u a.2 b.2
    · exact ne_of_lt (shuffle_separate S u _ _ a.2 b.2 hab hp)
  have he : (e x.1).val=(e y.1).val := by
    rcases lt_trichotomy (e x.1).val (e y.1).val with hl|he|hr
    · exact False.elim (hne x y hl hh)
    · exact he
    · exact False.elim (hne y x hr hh.symm)
  have hxy : x.1=y.1 := e.injective (Fin.ext he)
  have h2 : x.2=y.2 := (shuffle_mono S u (e x.1).val).injective (by rwa [←he] at hh)
  exact Prod.ext hxy h2

def fullShuffleRank (S : Interleave d) (u : ℕ) (hu : u+1<m) (e : Equiv.Perm (Fin m)) :
    BlockRank m d := Equiv.ofBijective (fullShuffle S u hu e)
      ((Fintype.bijective_iff_injective_and_card _).mpr
       ⟨fullShuffle_injective S u hu e,Fintype.card_congr (flat m d)⟩)

theorem fullShuffle_lex (S : Interleave d) (u : ℕ) (hu : u+1<m)
    (e : Equiv.Perm (Fin m)) (R : Fin m → Fin m → Prop)
    (he : ∀ a b, R a b → e a < e b)
    (hinc : ∀ a b, R a b → ¬((e a).val=u ∧ (e b).val=u+1)) :
    LexRank R (fullShuffleRank S u hu e) := by
  refine ⟨?_,?_⟩
  · intro b j k hj
    exact shuffle_mono S u (e b).val hj
  · intro a b hab j k
    exact shuffle_separate S u _ _ j k (he a b hab) (hinc a b hab)

theorem fullShuffleRank_injective (u : ℕ) (hu : u+1<m) (e : Equiv.Perm (Fin m)) :
    Function.Injective (fun S : Interleave d => fullShuffleRank S u hu e) := by
  intro S T h
  let a := e.symm ⟨u,by omega⟩
  have ha : (e a).val=u := by simp [a]
  apply leftRank_injective
  ext j
  have hh := congrArg (fun r : BlockRank m d => (r (a,j)).val) h
  change shuffleNat S u (e a).val j=shuffleNat T u (e a).val j at hh
  rw [ha] at hh
  simp [shuffleNat] at hh
  exact hh

theorem adjacent_incomparable_binomial (d u : ℕ) (hu : u+1<m)
    (e : Equiv.Perm (Fin m)) (R : Fin m → Fin m → Prop)
    (he : ∀ a b, R a b → e a < e b)
    (hinc : ∀ a b, R a b → ¬((e a).val=u ∧ (e b).val=u+1)) :
    Nat.choose (2*d) d ≤ Nat.card {r : BlockRank m d // LexRank R r} := by
  classical
  have hc : Nat.card (Interleave d)=Nat.choose (2*d) d := by
    unfold Interleave
    rw [Nat.card_eq_fintype_card,Fintype.card_finset_len,Fintype.card_fin]
  rw [←hc]
  apply Nat.card_le_card_of_injective (f:=fun S=>
    (⟨fullShuffleRank S u hu e,fullShuffle_lex S u hu e R he hinc⟩ :
      {r : BlockRank m d // LexRank R r}))
  intro S T h
  exact fullShuffleRank_injective u hu e (congrArg Subtype.val h)

theorem adjacent_incomparable_exists (e : Equiv.Perm (Fin m))
    (R : Fin m → Fin m → Prop) (htrans : ∀ ⦃a b c⦄, R a b → R b c → R a c)
    (hnc : ∃ a b, a≠b ∧ ¬R a b ∧ ¬R b a) :
    ∃ u : ℕ, ∃ hu : u+1<m,
      ¬R (e.symm ⟨u,by omega⟩) (e.symm ⟨u+1,hu⟩) := by
  classical
  by_contra h
  push Not at h
  have hall (y : ℕ) : ∀ (hy : y<m) (x : ℕ) (hx : x<y),
      R (e.symm ⟨x,by omega⟩) (e.symm ⟨y,hy⟩) := by
    induction y using Nat.strong_induction_on with
    | h y ih =>
      intro hy x hx
      let z := y-1
      have hz : z+1=y := by omega
      have hzm : z+1<m := by omega
      have hstep := h z hzm
      by_cases he : x=z
      · subst x
        have heq : (⟨z+1,hzm⟩ : Fin m)=⟨y,hy⟩ := Fin.ext hz
        rwa [heq] at hstep
      · have hlt : x<z := by omega
        have hprev := ih z (by omega) (by omega) x hlt
        have heq : (⟨z+1,hzm⟩ : Fin m)=⟨y,hy⟩ := Fin.ext hz
        rw [heq] at hstep
        exact htrans hprev hstep
  obtain ⟨a,b,hab,hnab,hnba⟩ := hnc
  rcases lt_trichotomy (e a).val (e b).val with hl|he|hr
  · apply hnab
    simpa using hall (e b).val (e b).isLt (e a).val hl
  · exact hab (e.injective (Fin.ext he))
  · apply hnba
    simpa using hall (e a).val (e a).isLt (e b).val hr

theorem nonchain_binomial (d : ℕ) (e : Equiv.Perm (Fin m))
    (R : Fin m → Fin m → Prop) (htrans : ∀ ⦃a b c⦄, R a b → R b c → R a c)
    (he : ∀ a b, R a b → e a < e b)
    (hnc : ∃ a b, a≠b ∧ ¬R a b ∧ ¬R b a) :
    Nat.choose (2*d) d ≤ Nat.card {r : BlockRank m d // LexRank R r} := by
  obtain ⟨u,hu,hi⟩ := adjacent_incomparable_exists e R htrans hnc
  apply adjacent_incomparable_binomial d u hu e R he
  intro a b hab ⟨ha,hb⟩
  have ha' : a=e.symm ⟨u,by omega⟩ := by
    apply e.injective
    rw [Equiv.apply_symm_apply]
    exact Fin.ext ha
  have hb' : b=e.symm ⟨u+1,hu⟩ := by
    apply e.injective
    rw [Equiv.apply_symm_apply]
    exact Fin.ext hb
  exact hi ((congrArg₂ R ha' hb') ▸ hab)

theorem coarse_extension (J : Fin m→Bool) :
    ∃ e : Equiv.Perm (Fin m), ∀ a b, Relation.TransGen (coarse J) a b → e a < e b := by
  obtain ⟨e,he⟩ := word_realizable m J
  have hstep : ∀ x y, coarse J x y → e x < e y := by
    intro x y hxy
    rcases hxy with ⟨h,hJ⟩|⟨h,hJ⟩
    · exact (he _ _ h).mpr hJ
    · have hne : e x ≠ e y := by intro h'; have hh := congrArg Fin.val (e.injective h'); omega
      have hn : ¬ e y < e x := by rw [he _ _ h,hJ]; decide
      exact lt_of_le_of_ne (le_of_not_gt hn) hne
  refine ⟨e,?_⟩
  intro a b h
  induction h with
  | single hab => exact hstep _ _ hab
  | tail h₁ h₂ ih => exact ih.trans (hstep _ _ h₂)

theorem compressed_nonchain_binomial (hd : 0<d) (J : Fin m→Bool)
    (hnc : ∃ a b, a≠b ∧ ¬Relation.TransGen (coarse J) a b ∧
      ¬Relation.TransGen (coarse J) b a) :
    Nat.choose (2*d) d ≤ Nat.card {r : BlockRank m d // LexRank (coarse J) r} := by
  obtain ⟨e,he⟩ := coarse_extension J
  have hh := nonchain_binomial d e (Relation.TransGen (coarse J)) (fun _ _ _ h₁ h₂=>Relation.TransGen.trans h₁ h₂) he hnc
  apply hh.trans
  apply Nat.card_le_card_of_injective (f:=fun r=>
    (⟨r.val,(lex_transitive hd (coarse J) r.val).mpr r.property⟩ :
      {r : BlockRank m d // LexRank (coarse J) r}))
  intro a b h
  exact Subtype.ext (congrArg (fun z : {r : BlockRank m d // LexRank (coarse J) r} => z.val) h)

theorem original_word_nonchain_bound (hd : 0<d) (I : Fin (m*d)→Bool)
    (hnc : ∃ a b, a≠b ∧ ¬Relation.TransGen (coarse (boundaryWord hd I)) a b ∧
      ¬Relation.TransGen (coarse (boundaryWord hd I)) b a) :
    Nat.choose (2*d) d ≤ Nat.card {p : Equiv.Perm (Fin (m*d)) // WordRank (m*d) I p} :=
  (compressed_nonchain_binomial hd (boundaryWord hd I) hnc).trans (exact_word_count_bound hd I)

end
end DescentStretch

#print axioms DescentStretch.transport_injective
#print axioms DescentStretch.lex_transport_exact
#print axioms DescentStretch.lex_count_le_exact
#print axioms DescentStretch.word_realizable
#print axioms DescentStretch.internal_realizable
#print axioms DescentStretch.lex_count_unconditional
#print axioms DescentStretch.flat_val
#print axioms DescentStretch.flat_adjacent
#print axioms DescentStretch.flatten_exact
#print axioms DescentStretch.flatten_injective
#print axioms DescentStretch.exact_word_count_bound
#print axioms DescentStretch.lex_transitive
#print axioms DescentStretch.small_divisor_factor
#print axioms DescentStretch.divisor_count_bound
#print axioms DescentStretch.divisor_count_sqrt
#print axioms DescentStretch.complement_card
#print axioms DescentStretch.left_mem
#print axioms DescentStretch.right_notmem
#print axioms DescentStretch.left_surj
#print axioms DescentStretch.leftRank_injective
#print axioms DescentStretch.interleave_injective
#print axioms DescentStretch.interleave_lex
#print axioms DescentStretch.interleaveRank_injective
#print axioms DescentStretch.two_chain_binomial
#print axioms DescentStretch.slot_separate
#print axioms DescentStretch.shuffle_bounds
#print axioms DescentStretch.shuffle_mono
#print axioms DescentStretch.shuffle_separate
#print axioms DescentStretch.shuffle_pair_distinct
#print axioms DescentStretch.fullShuffle_injective
#print axioms DescentStretch.fullShuffle_lex
#print axioms DescentStretch.fullShuffleRank_injective
#print axioms DescentStretch.adjacent_incomparable_binomial
#print axioms DescentStretch.adjacent_incomparable_exists
#print axioms DescentStretch.nonchain_binomial
#print axioms DescentStretch.coarse_extension
#print axioms DescentStretch.compressed_nonchain_binomial
#print axioms DescentStretch.original_word_nonchain_bound
