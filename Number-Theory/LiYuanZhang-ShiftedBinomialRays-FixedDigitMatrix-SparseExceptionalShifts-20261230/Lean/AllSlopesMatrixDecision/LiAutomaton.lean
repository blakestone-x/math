import Nonzero
import Mathlib.Data.Matrix.Basic
import Mathlib.Data.Fintype.Prod
import Mathlib.SetTheory.Cardinal.Finite

namespace LiAutomaton
open SignedRayFormal SignedRayShiftFormal
open scoped BigOperators
open Finset
noncomputable section

def value (p : ℕ) : List (Fin p)→ℕ
  | []=>0
  | e::es=>e.val+p*value p es

inductive Digits (p : ℕ) : List (Fin p)→ℕ→ℕ→Prop
  | nil : Digits p [] 0 0
  | cons (e : Fin p) {es : List (Fin p)} {U V : ℕ}
      (i j : ℕ) (hij : i+j<p) :
      Digits p es U V→Digits p (e::es) (i+p*U) (j+p*V)

theorem digits_cf {p : ℕ} {es : List (Fin p)} {U V : ℕ} (h : Digits p es U V) : CarryFree p U V := by
  induction h with
  | nil => exact CarryFree.zero
  | cons e i j hij h ih => exact CarryFree.step i j hij ih

theorem zero_digits (p : ℕ) (hp : 0<p) (es : List (Fin p)) : Digits p es 0 0 := by
  induction es with
  | nil => exact Digits.nil
  | cons e es ih => simpa using Digits.cons e 0 0 hp ih

theorem cf_digits_eventual (p : ℕ) (hp : 0<p) {U V : ℕ} (h : CarryFree p U V) :
    ∃ L : ℕ,∀ es : List (Fin p), L≤es.length→Digits p es U V := by
  induction h with
  | zero => exact ⟨0,fun es _=>zero_digits p hp es⟩
  | @step U V i j hij h ih =>
    obtain ⟨L,hL⟩ := ih
    refine ⟨L+1,?_⟩
    intro es hes
    cases es with
    | nil => simp at hes
    | cons e es => exact Digits.cons e i j hij (hL es (by simpa using hes))

theorem value_append_zeros (p : ℕ) (hp : 0<p) (es : List (Fin p)) (m : ℕ) :
    value p (es++List.replicate m ⟨0,hp⟩)=value p es := by
  have hz : ∀ m : ℕ,value p (List.replicate m (⟨0,hp⟩ : Fin p))=0 := by
    intro m
    induction m with
    | zero => rfl
    | succ m ih => simp [List.replicate_succ,value,ih]
  induction es with
  | nil => simpa [value] using hz m
  | cons e es ih => simp [value,ih]

abbrev M (A b : ℕ) := max A b
abbrev Carry (A b : ℕ) := {t : ℤ // -(M A b:ℤ)-1≤t ∧ t≤(M A b:ℤ)+1}

instance carryFinite (A b : ℕ) : Finite (Carry A b) := by
  let f : Carry A b→Fin (2*M A b+3) := fun t=>⟨(t.val+(M A b:ℤ)+1).toNat,by
    have h1 := t.property.1
    have h2 := t.property.2
    omega⟩
  apply Finite.of_injective f
  intro a c he
  have hh := congrArg Fin.val he
  change (a.val+(M A b:ℤ)+1).toNat=(c.val+(M A b:ℤ)+1).toNat at hh
  apply Subtype.ext
  have h1 := a.property.1
  have h2 := c.property.1
  omega

abbrev State (A b : ℕ) := Carry A b × ZMod A × ZMod A

def t {A b : ℕ} (s : State A b) : ℤ := s.1.val
def w {A b : ℕ} (s : State A b) : ZMod A := s.2.1
def z {A b : ℕ} (s : State A b) : ZMod A := s.2.2

def Step (p A b : ℕ) (e : Fin p) (s s' : State A b) : Prop :=
  ∃ i j : ℕ, i+j<p ∧ t s+(A:ℤ)*i-(b:ℤ)*j-e.val=(p:ℤ)*t s' ∧
    w s'=w s+z s*(j:ZMod A) ∧ z s'=(p:ZMod A)*z s

def Run (p A b : ℕ) : List (Fin p)→State A b→State A b→Prop
  | [],s,f=>s=f
  | e::es,s,f=>∃ s',Step p A b e s s' ∧ Run p A b es s' f

theorem carry_bound (p A b : ℕ) (hp : 0<p) (e : Fin p) (s : State A b)
    (i j : ℕ) (hij : i+j<p) (q : ℤ)
    (he : t s+(A:ℤ)*i-(b:ℤ)*j-e.val=(p:ℤ)*q) :
    -(M A b:ℤ)-1≤q ∧ q≤(M A b:ℤ)+1 := by
  have hs1 : -(M A b:ℤ)-1≤t s := s.1.property.1
  have hs2 : t s≤(M A b:ℤ)+1 := s.1.property.2
  have hA : (A:ℤ)≤M A b := by exact_mod_cast le_max_left A b
  have hb : (b:ℤ)≤M A b := by exact_mod_cast le_max_right A b
  have hi : (i:ℤ)≤(p:ℤ)-1 := by omega
  have hj : (j:ℤ)≤(p:ℤ)-1 := by omega
  have he' : (e.val:ℤ)≤(p:ℤ)-1 := by have := e.isLt; omega
  have hp' : 0<(p:ℤ) := by omega
  have hAi : (A:ℤ)*i≤(M A b:ℤ)*((p:ℤ)-1) :=
    mul_le_mul hA hi (by positivity) (by positivity)
  have hbj : (b:ℤ)*j≤(M A b:ℤ)*((p:ℤ)-1) :=
    mul_le_mul hb hj (by positivity) (by positivity)
  constructor
  · apply (le_of_mul_le_mul_left _ hp')
    nlinarith [mul_nonneg (show 0≤(A:ℤ) by positivity) (show 0≤(i:ℤ) by positivity)]
  · apply (le_of_mul_le_mul_left _ hp')
    nlinarith [mul_nonneg (show 0≤(b:ℤ) by positivity) (show 0≤(j:ℤ) by positivity),
      show (0:ℤ)≤e.val by positivity]

theorem run_digits (p A b : ℕ) (hp : 0<p) (es : List (Fin p)) (s f : State A b) :
    Run p A b es s f ↔
    ∃ U V : ℕ, Digits p es U V ∧
      t s+(A:ℤ)*U-(b:ℤ)*V-value p es=(p:ℤ)^es.length*t f ∧
      w f=w s+z s*(V:ZMod A) ∧
      z f=(p:ZMod A)^es.length*z s := by
  induction es generalizing s f with
  | nil =>
    constructor
    · intro h
      change s=f at h
      subst f
      exact ⟨0,0,Digits.nil,by simp [value],by simp,by simp⟩
    · rintro ⟨U,V,hd,ht,hw,hz⟩
      cases hd
      change s=f
      simp [value] at ht hw hz
      rcases s with ⟨ts,ws,zs⟩
      rcases f with ⟨tf,wf,zf⟩
      simp [t,w,z] at ht hw hz
      exact Prod.ext (Subtype.ext ht) (Prod.ext hw.symm hz.symm)
  | cons e es ih =>
    constructor
    · rintro ⟨s',⟨i,j,hij,ht,hw,hz⟩,hr⟩
      obtain ⟨U,V,hd,ht',hw',hz'⟩ := (ih s' f).mp hr
      refine ⟨i+p*U,j+p*V,Digits.cons e i j hij hd,?_,?_,?_⟩
      · simp only [value,List.length_cons,Nat.cast_add,Nat.cast_mul,pow_succ]
        linear_combination ht+(p:ℤ)*ht'
      · rw [hw',hw,hz]
        push_cast
        ring
      · rw [hz',hz,List.length_cons,pow_succ]
        ring
    · rintro ⟨U,V,hd,ht,hw,hz⟩
      cases hd with
      | @cons _ _ U' V' i j hij hd =>
        let q : ℤ := (p:ℤ)^es.length*t f-(A:ℤ)*U'+(b:ℤ)*V'+value p es
        have he : t s+(A:ℤ)*i-(b:ℤ)*j-e.val=(p:ℤ)*q := by
          simp only [value,List.length_cons,Nat.cast_add,Nat.cast_mul,pow_succ] at ht
          dsimp [q]
          linear_combination ht
        let s' : State A b := ⟨⟨q,carry_bound p A b hp e s i j hij q he⟩,
          w s+z s*(j:ZMod A),(p:ZMod A)*z s⟩
        refine ⟨s',⟨i,j,hij,he,rfl,rfl⟩,(ih s' f).mpr ⟨U',V',hd,?_,?_,?_⟩⟩
        · change q+(A:ℤ)*U'-(b:ℤ)*V'-value p es=(p:ℤ)^es.length*t f
          dsimp [q]
          ring
        · change w f=w s+z s*(j:ZMod A)+(p:ZMod A)*z s*(V':ZMod A)
          rw [hw]
          push_cast
          ring
        · change z f=(p:ZMod A)^es.length*((p:ZMod A)*z s)
          rw [hz,List.length_cons,pow_succ]
          ring

instance carryFintype (A b : ℕ) : Fintype (Carry A b) := Fintype.ofFinite _

theorem run_append (p A b : ℕ) (es fs : List (Fin p)) (s f : State A b) :
    Run p A b (es++fs) s f ↔ ∃ u,Run p A b es s u ∧ Run p A b fs u f := by
  induction es generalizing s with
  | nil =>
    simp only [List.nil_append,Run]
    constructor
    · intro h; exact ⟨s,rfl,h⟩
    · rintro ⟨u,rfl,h⟩; exact h
  | cons e es ih =>
    simp only [List.cons_append,Run]
    constructor
    · rintro ⟨s',hs,h⟩
      obtain ⟨u,hu,hf⟩ := (ih s').mp h
      exact ⟨u,⟨s',hs,hu⟩,hf⟩
    · rintro ⟨u,⟨s',hs,hu⟩,hf⟩
      exact ⟨s',hs,(ih s').mpr ⟨u,hu,hf⟩⟩

def start (A b : ℕ) : State A b := ⟨⟨0,by constructor <;> omega⟩,0,1⟩
def terminal (h : ZMod A) (s : State A b) := t s=0 ∧ w s=h

def ZeroWithin (p A b : ℕ) (hp : 0<p) (h : ZMod A) : ℕ→State A b→Prop
  | 0,s=>terminal h s
  | n+1,s=>ZeroWithin p A b hp h n s ∨ ∃ s',Step p A b ⟨0,hp⟩ s s' ∧ ZeroWithin p A b hp h n s'

theorem zero_mono (p A b : ℕ) (hp : 0<p) (h : ZMod A) (n m : ℕ) (hnm : n≤m)
    (s : State A b) : ZeroWithin p A b hp h n s→ZeroWithin p A b hp h m s := by
  induction hnm with
  | refl => exact id
  | step hnm ih => intro hs; exact Or.inl (ih hs)

theorem zeroWithin_run (p A b : ℕ) (hp : 0<p) (h : ZMod A) (n : ℕ) (s : State A b) :
    ZeroWithin p A b hp h n s ↔ ∃ m≤n,∃ f,Run p A b (List.replicate m ⟨0,hp⟩) s f ∧ terminal h f := by
  induction n generalizing s with
  | zero =>
    constructor
    · intro ht; exact ⟨0,le_rfl,s,rfl,ht⟩
    · rintro ⟨m,hm,f,hr,ht⟩
      have he : m=0 := by omega
      subst m
      change s=f at hr
      exact hr.symm ▸ ht
  | succ n ih =>
    constructor
    · rintro (hs|⟨s',he,hs⟩)
      · obtain ⟨m,hm,f,hr,ht⟩ := (ih s).mp hs
        exact ⟨m,by omega,f,hr,ht⟩
      · obtain ⟨m,hm,f,hr,ht⟩ := (ih s').mp hs
        exact ⟨m+1,by omega,f,⟨s',he,hr⟩,ht⟩
    · rintro ⟨m,hm,f,hr,ht⟩
      cases m with
      | zero =>
        change s=f at hr
        exact Or.inl (zero_mono p A b hp h 0 n (by omega) s (hr.symm ▸ ht))
      | succ m =>
        change ∃ s',Step p A b ⟨0,hp⟩ s s' ∧ Run p A b (List.replicate m ⟨0,hp⟩) s' f at hr
        obtain ⟨s',he,hr⟩ := hr
        exact Or.inr ⟨s',he,(ih s').mpr ⟨m,by omega,f,hr,ht⟩⟩

def zeroSet (p A b : ℕ) (hp : 0<p) (h : ZMod A) (n : ℕ) [NeZero A] : Finset (State A b) := by
  classical
  exact univ.filter (ZeroWithin p A b hp h n)

theorem mem_zeroSet (p A b : ℕ) (hp : 0<p) (h : ZMod A) (n : ℕ) [NeZero A] (s : State A b) :
    s∈zeroSet p A b hp h n ↔ ZeroWithin p A b hp h n s := by
  classical
  simp [zeroSet]

theorem zeroSet_mono (p A b : ℕ) (hp : 0<p) (h : ZMod A) [NeZero A] {n m : ℕ} (hnm : n≤m) :
    zeroSet p A b hp h n ⊆ zeroSet p A b hp h m := by
  intro s hs
  exact (mem_zeroSet p A b hp h m s).mpr (zero_mono p A b hp h n m hnm s ((mem_zeroSet p A b hp h n s).mp hs))

theorem exists_stable_zeroSet (p A b : ℕ) (hp : 0<p) (h : ZMod A) [NeZero A] :
    ∃ n≤Fintype.card (State A b),zeroSet p A b hp h (n+1)=zeroSet p A b hp h n := by
  classical
  by_contra! hcontra
  have hstep (n : ℕ) (hn : n≤Fintype.card (State A b)) :
      (zeroSet p A b hp h n).card<(zeroSet p A b hp h (n+1)).card := by
    apply card_lt_card
    exact ssubset_of_subset_of_ne (zeroSet_mono p A b hp h (by omega)) (Ne.symm (hcontra n hn))
  have hgrow (n : ℕ) (hn : n≤Fintype.card (State A b)+1) :
      n≤(zeroSet p A b hp h n).card := by
    induction n with
    | zero => omega
    | succ n ih =>
      have hi := ih (by omega)
      have hs := hstep n (by omega)
      omega
  have hg := hgrow (Fintype.card (State A b)+1) le_rfl
  have hle := card_le_univ (zeroSet p A b hp h (Fintype.card (State A b)+1))
  omega

theorem zero_bounded (p A b : ℕ) (hp : 0<p) (h : ZMod A) [NeZero A] (s : State A b) :
    (∃ m : ℕ,∃ f,Run p A b (List.replicate m ⟨0,hp⟩) s f ∧ terminal h f)
    ↔ ZeroWithin p A b hp h (Fintype.card (State A b)) s := by
  classical
  constructor
  · rintro ⟨m,f,hr,ht⟩
    obtain ⟨n,hn,he⟩ := exists_stable_zeroSet p A b hp h
    have hstable (s' : State A b) :
        ZeroWithin p A b hp h (n+1) s'→ZeroWithin p A b hp h n s' := by
      intro h
      apply (mem_zeroSet p A b hp _ n s').mp
      rw [←he]
      exact (mem_zeroSet p A b hp _ (n+1) s').mpr h
    have hreach : ZeroWithin p A b hp h n s := by
      induction m generalizing s with
      | zero =>
        change s=f at hr
        exact zero_mono p A b hp h 0 n (by omega) s (hr.symm ▸ ht)
      | succ m ih =>
        change ∃ s',Step p A b ⟨0,hp⟩ s s' ∧ Run p A b (List.replicate m ⟨0,hp⟩) s' f at hr
        obtain ⟨s',h1,h2⟩ := hr
        exact hstable s (Or.inr ⟨s',h1,ih s' h2⟩)
    exact zero_mono p A b hp h n _ hn s hreach
  · intro hs
    obtain ⟨m,_,f,hr,ht⟩ := (zeroWithin_run p A b hp h _ s).mp hs
    exact ⟨m,f,hr,ht⟩

def Bmat (p A b : ℕ) (e : Fin p) : Matrix (State A b) (State A b) ℕ := by
  classical
  exact fun s s'=>if Step p A b e s s' then 1 else 0

def wordMatrix (p A b : ℕ) [NeZero A] : List (Fin p)→Matrix (State A b) (State A b) ℕ
  | []=>1
  | e::es=>Bmat p A b e*wordMatrix p A b es

theorem nat_mul_pos_iff (a b : ℕ) : 0<a*b ↔ 0<a ∧ 0<b := by
  simp [Nat.pos_iff_ne_zero]

theorem matrix_pos_iff_run (p A b : ℕ) [NeZero A] (es : List (Fin p)) (s f : State A b) :
    0<wordMatrix p A b es s f ↔ Run p A b es s f := by
  classical
  induction es generalizing s f with
  | nil => by_cases h : s=f <;> simp [wordMatrix,Run,Matrix.one_apply,h]
  | cons e es ih =>
    change 0<(Bmat p A b e*wordMatrix p A b es) s f ↔ _
    rw [Matrix.mul_apply,Finset.sum_pos_iff_of_nonneg (fun _ _=>Nat.zero_le _)]
    simp only [mem_univ,true_and,nat_mul_pos_iff,ih,Run]
    constructor
    · rintro ⟨s',hp,hr⟩
      refine ⟨s',?_,hr⟩
      by_contra h; simp [Bmat,h] at hp
    · rintro ⟨s',hs,hr⟩
      exact ⟨s',by simp [Bmat,hs],hr⟩

def accepts (p A b : ℕ) (hp : 0<p) (h : ZMod A) [NeZero A] (es : List (Fin p)) : Prop :=
  0<∑ s : State A b, wordMatrix p A b es (start A b) s*
    (if s∈zeroSet p A b hp h (Fintype.card (State A b)) then 1 else 0)

theorem accepts_iff_padded_run (p A b : ℕ) (hp : 0<p) (h : ZMod A) [NeZero A] (es : List (Fin p)) :
    accepts p A b hp h es ↔
      ∃ m : ℕ, ∃ f, Run p A b (es++List.replicate m ⟨0,hp⟩) (start A b) f ∧ terminal h f := by
  classical
  unfold accepts
  rw [Finset.sum_pos_iff_of_nonneg (fun _ _=>Nat.zero_le _)]
  constructor
  · rintro ⟨s,_,hs⟩
    rw [nat_mul_pos_iff,matrix_pos_iff_run] at hs
    have hmem : s∈zeroSet p A b hp h (Fintype.card (State A b)) := by
      by_contra hnot
      rw [if_neg hnot] at hs
      exact (Nat.lt_irrefl _ hs.2)
    obtain ⟨m,f,hr,ht⟩ := (zero_bounded p A b hp h s).mpr ((mem_zeroSet p A b hp h _ s).mp hmem)
    exact ⟨m,f,(run_append p A b es _ (start A b) f).mpr ⟨s,hs.1,hr⟩,ht⟩
  · rintro ⟨m,f,hr,ht⟩
    obtain ⟨s,hs,hr'⟩ := (run_append p A b es _ (start A b) f).mp hr
    have hmem := (mem_zeroSet p A b hp h _ s).mpr ((zero_bounded p A b hp h s).mp ⟨m,f,hr',ht⟩)
    exact ⟨s,mem_univ _,(nat_mul_pos_iff _ _).mpr ⟨(matrix_pos_iff_run p A b es _ _).mpr hs,by
      rw [if_pos hmem]
      decide⟩⟩

/-- Fixed finite digit-matrix product is positive iff there is an exact
carry-free signed-digit representation with the requisite complementary residue. -/
theorem matrix_criterion (p A b : ℕ) (hp : 0<p) (h : ZMod A) [NeZero A] (es : List (Fin p)) :
    accepts p A b hp h es ↔ ∃ U V : ℕ, CarryFree p U V ∧
      (A:ℤ)*U-(b:ℤ)*V=value p es ∧ (V:ZMod A)=h := by
  rw [accepts_iff_padded_run]
  constructor
  · rintro ⟨m,f,hr,ht,hw⟩
    obtain ⟨U,V,hd,he,hw',hz⟩ := (run_digits p A b hp _ _ _).mp hr
    have h1 : (A:ℤ)*U-(b:ℤ)*V=value p es := by
      rw [value_append_zeros,ht,mul_zero] at he
      simp [t,start] at he
      omega
    have h2 : (V:ZMod A)=h := by
      rw [hw] at hw'
      simpa [w,z,start] using hw'.symm
    exact ⟨U,V,digits_cf hd,h1,h2⟩
  · rintro ⟨U,V,hcf,he,hw⟩
    obtain ⟨L,hL⟩ := cf_digits_eventual p hp hcf
    let E := es++List.replicate L (⟨0,hp⟩ : Fin p)
    have hd : Digits p E U V := hL E (by simp [E])
    let f : State A b := ⟨⟨0,by constructor <;> omega⟩,h,(p:ZMod A)^E.length⟩
    refine ⟨L,f,(run_digits p A b hp E (start A b) f).mpr ⟨U,V,hd,?_,?_,?_⟩,rfl,rfl⟩
    · simp [E,value_append_zeros,t,start,f,he]
    · simp [w,z,start,f,hw]
    · simp [z,start,f]

theorem carry_card (A b : ℕ) : Fintype.card (Carry A b)=2*M A b+3 := by
  let f : Carry A b≃Fin (2*M A b+3) :=
    ⟨fun t=>⟨(t.val+(M A b:ℤ)+1).toNat,by have h1:=t.property.1; have h2:=t.property.2; omega⟩,
    fun i=>⟨(i.val:ℤ)-(M A b:ℤ)-1,by have h:=i.isLt; constructor <;> omega⟩,
    fun t=>by apply Subtype.ext; have h:=t.property.1; change ((t.val+(M A b:ℤ)+1).toNat:ℤ)-(M A b:ℤ)-1=t.val; omega,
    fun i=>by apply Fin.ext; change ((i.val:ℤ)-(M A b:ℤ)-1+(M A b:ℤ)+1).toNat=i.val; omega⟩
  rw [Fintype.card_congr f,Fintype.card_fin]

theorem state_card (A b : ℕ) [NeZero A] : Fintype.card (State A b)=(2*M A b+3)*A*A := by
  simp [State,Fintype.card_prod,carry_card,ZMod.card,mul_assoc]

theorem exists_digit_word (p : ℕ) (hp : 2≤p) (n : ℕ) : ∃ es : List (Fin p),value p es=n := by
  induction n using Nat.strong_induction_on with
  | h n ih =>
    by_cases hn : n=0
    · exact ⟨[],hn.symm⟩
    · have hsmall : n/p<n := Nat.div_lt_self (by omega) hp
      obtain ⟨es,he⟩ := ih (n/p) hsmall
      exact ⟨⟨n%p,Nat.mod_lt _ (by omega)⟩::es,by simp [value,he,Nat.mod_add_div]⟩

end
end LiAutomaton
#print axioms LiAutomaton.digits_cf
#print axioms LiAutomaton.zero_digits
#print axioms LiAutomaton.cf_digits_eventual
#print axioms LiAutomaton.value_append_zeros
#print axioms LiAutomaton.carry_bound
#print axioms LiAutomaton.run_digits
#print axioms LiAutomaton.run_append
#print axioms LiAutomaton.zero_mono
#print axioms LiAutomaton.zeroWithin_run
#print axioms LiAutomaton.mem_zeroSet
#print axioms LiAutomaton.zeroSet_mono
#print axioms LiAutomaton.exists_stable_zeroSet
#print axioms LiAutomaton.zero_bounded
#print axioms LiAutomaton.nat_mul_pos_iff
#print axioms LiAutomaton.matrix_pos_iff_run
#print axioms LiAutomaton.accepts_iff_padded_run
#print axioms LiAutomaton.matrix_criterion
#print axioms LiAutomaton.carry_card
#print axioms LiAutomaton.state_card
#print axioms LiAutomaton.exists_digit_word
