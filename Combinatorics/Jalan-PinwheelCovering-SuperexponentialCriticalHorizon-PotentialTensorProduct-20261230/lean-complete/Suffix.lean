import Mathlib.Tactic

namespace PinwheelSuffix

def Marks {N k : ℕ} (w : Fin N→Fin k) (j : ℕ) : Finset (Fin N) :=
  Finset.univ.filter (fun x => j ≤ (w x).val)

noncomputable def marked {N k : ℕ} (w : Fin N→Fin k) (j : ℕ) :
    Fin (Marks w j).card→Fin N := fun i => ((Marks w j).orderIsoOfFin rfl i).val

theorem marked_mem {N k : ℕ} (w : Fin N→Fin k) (j : ℕ) (i : Fin (Marks w j).card) :
    j ≤ (w (marked w j i)).val := by
  have h := ((Marks w j).orderIsoOfFin rfl i).prop
  change marked w j i ∈ Marks w j at h
  exact (Finset.mem_filter.mp h).2

theorem marked_strict {N k : ℕ} (w : Fin N→Fin k) (j : ℕ) :
    StrictMono (marked w j) := by
  intro a b hab
  exact ((Marks w j).orderIsoOfFin rfl).strictMono hab

theorem marked_surj {N k : ℕ} (w : Fin N→Fin k) (j : ℕ) (x : Fin N)
    (hx : j ≤ (w x).val) : ∃ i, marked w j i=x := by
  let z : (Marks w j) := ⟨x,by simp [Marks,hx]⟩
  refine ⟨((Marks w j).orderIsoOfFin rfl).symm z,?_⟩
  simp [marked,z]

def PrefixBound {N k : ℕ} (w : Fin N→Fin k) (j F : ℕ) : Prop :=
  ∀ a b : ℕ, a ≤ b → b ≤ N →
    (∀ x : Fin N, a ≤ x.val → x.val < b → (w x).val < j) → b-a < F

def LegalWord {N k : ℕ} (p : Fin k→ℕ) (w : Fin N→Fin k) : Prop :=
  ∀ x y : Fin N, x<y → w x=w y → p (w x) ≤ y.val-x.val

theorem marked_gap {N k : ℕ} (w : Fin N→Fin k) (j F : ℕ) (hp : PrefixBound w j F)
    (i : ℕ) (hi : i+1<(Marks w j).card) :
    (marked w j ⟨i+1,hi⟩).val-(marked w j ⟨i,by omega⟩).val ≤ F := by
  let a := marked w j ⟨i,by omega⟩
  let b := marked w j ⟨i+1,hi⟩
  have hab : a<b := marked_strict w j (by show i < i+1; omega)
  have hpre : ∀ x : Fin N, a.val+1 ≤ x.val → x.val < b.val → (w x).val < j := by
    intro x hax hxb
    by_contra! hn
    obtain ⟨l,hl⟩ := marked_surj w j x hn
    have h1 : (⟨i,by omega⟩ : Fin (Marks w j).card)<l := (marked_strict w j).lt_iff_lt.mp (by simpa [a,hl] using (show a<x by omega))
    have h2 : l<(⟨i+1,hi⟩ : Fin (Marks w j).card) := (marked_strict w j).lt_iff_lt.mp (by simpa [b,hl] using (show x<b by omega))
    change i<l.val at h1
    change l.val < i+1 at h2
    omega
  have hh := hp (a.val+1) b.val (by omega) (by have h := b.isLt; omega) hpre
  change b.val-a.val ≤ F
  omega

theorem marked_distance {N k : ℕ} (w : Fin N→Fin k) (j F : ℕ) (hp : PrefixBound w j F)
    (a b : ℕ) (hab : a ≤ b) (hb : b<(Marks w j).card) :
    (marked w j ⟨b,hb⟩).val ≤ (marked w j ⟨a,by omega⟩).val + (b-a)*F := by
  induction b generalizing a with
  | zero =>
    have he : a=0 := by omega
    subst a
    simp
  | succ b ih =>
    by_cases h : a=b+1
    · subst a
      simp
    · have hprev : b<(Marks w j).card := by omega
      have h1 := ih a (by omega) hprev
      have h2 := marked_gap w j F hp b hb
      have he : b+1-a=(b-a)+1 := by omega
      rw [he,Nat.add_mul]
      omega

theorem mark_count {N k : ℕ} (w : Fin N→Fin k) (p : Fin k→ℕ) (j F : ℕ)
    (hj : j≤k) (hp : PrefixBound w j F) (hl : LegalWord p w)
    (hcap : ∀ a : Fin k, j≤a.val → (k-j)*F < p a) :
    (Marks w j).card ≤ k-j := by
  by_contra! hn
  let r := k-j
  let f : Fin (r+1)→Fin r := fun i =>
    ⟨(w (marked w j ⟨i.val,by dsimp [r] at i; omega⟩)).val-j,by
      have h := (w (marked w j ⟨i.val,by dsimp [r] at i; omega⟩)).isLt
      have h' := marked_mem w j ⟨i.val,by dsimp [r] at i; omega⟩
      dsimp [r]; omega⟩
  have hle (a b : Fin (r+1)) (hab : a<b) (hf : f a=f b) : False := by
    let x := marked w j ⟨a.val,by have := a.isLt; dsimp [r] at *; omega⟩
    let y := marked w j ⟨b.val,by have := b.isLt; dsimp [r] at *; omega⟩
    have hxa : j≤(w x).val := marked_mem w j _
    have hya : j≤(w y).val := marked_mem w j _
    have hxy : x<y := marked_strict w j (by exact hab)
    have he : w x=w y := by
      apply Fin.ext
      have hh := congrArg Fin.val hf
      change (w x).val-j=(w y).val-j at hh
      omega
    have hdist := marked_distance w j F hp a.val b.val (by omega) (by have := b.isLt; dsimp [r] at *; omega)
    change y.val≤x.val+(b.val-a.val)*F at hdist
    have hsep := hl x y hxy he
    have hcap' := hcap (w x) hxa
    have hr : b.val-a.val≤k-j := by have := b.isLt; dsimp [r] at *; omega
    have hm := Nat.mul_le_mul_right F hr
    omega
  have hinj : Function.Injective f := by
    intro a b he
    rcases lt_trichotomy a b with h|h|h
    · exact (hle a b h he).elim
    · exact h
    · exact (hle b a h he.symm).elim
  have hc := Fintype.card_le_of_injective f hinj
  simp at hc

theorem prefix_first {N k : ℕ} (w : Fin N→Fin k) (j F : ℕ)
    (hp : PrefixBound w j F) (h : 0<(Marks w j).card) :
    (marked w j ⟨0,h⟩).val < F := by
  let a := marked w j ⟨0,h⟩
  have hh := hp 0 a.val (by omega) (by have := a.isLt; omega) (by
    intro x hx hxa
    by_contra! hn
    obtain ⟨l,hl⟩ := marked_surj w j x hn
    have hc : l<(⟨0,h⟩ : Fin (Marks w j).card) := (marked_strict w j).lt_iff_lt.mp (by simpa [a,hl] using (show x<a by omega))
    change l.val<0 at hc
    omega)
  simpa [a] using hh

theorem prefix_last {N k : ℕ} (w : Fin N→Fin k) (j F : ℕ)
    (hp : PrefixBound w j F) (h : 0<(Marks w j).card) :
    N-((marked w j ⟨(Marks w j).card-1,by omega⟩).val+1) < F := by
  let a := marked w j ⟨(Marks w j).card-1,by omega⟩
  exact hp (a.val+1) N (by have := a.isLt; omega) le_rfl (by
    intro x hax hx
    by_contra! hn
    obtain ⟨l,hl⟩ := marked_surj w j x hn
    have hc : (⟨(Marks w j).card-1,by omega⟩ : Fin (Marks w j).card)<l := (marked_strict w j).lt_iff_lt.mp (by simpa [a,hl] using (show a<x by omega))
    change (Marks w j).card-1<l.val at hc
    have hlc := l.isLt
    omega)

theorem window_marks {N k : ℕ} (w : Fin N→Fin k) (j F : ℕ) (hp : PrefixBound w j F) :
    N+1 ≤ ((Marks w j).card+1)*F := by
  let s := (Marks w j).card
  by_cases h : s=0
  · have hh := hp 0 N (by omega) le_rfl (by
      intro x hx hx'
      by_contra! hn
      obtain ⟨i,hi⟩ := marked_surj w j x hn
      have hil := i.isLt
      dsimp [s] at h
      omega)
    change N+1≤(s+1)*F
    rw [h]
    simpa using hh
  · have hpos : 0<(Marks w j).card := by dsimp [s] at h; omega
    have h0 := prefix_first w j F hp hpos
    have hl := prefix_last w j F hp hpos
    have hd := marked_distance w j F hp 0 ((Marks w j).card-1) (by omega) (by omega)
    have hlen := (marked w j ⟨(Marks w j).card-1,by omega⟩).isLt
    have he : ((Marks w j).card+1)*F=((Marks w j).card-1)*F+F+F := by
      rw [show (Marks w j).card+1=(Marks w j).card-1+1+1 by omega,Nat.add_mul,Nat.add_mul]
      simp
    rw [he]
    simp only [Nat.sub_zero] at hd
    omega

theorem sorted_suffix_compression {N k : ℕ} (w : Fin N→Fin k) (p : Fin k→ℕ) (j F : ℕ)
    (hj : j≤k) (hp : PrefixBound w j F) (hl : LegalWord p w)
    (hcap : ∀ a : Fin k, j≤a.val → (k-j)*F < p a) :
    N+1≤(k-j+1)*F :=
  (window_marks w j F hp).trans (Nat.mul_le_mul_right _ (by have hh := mark_count w p j F hj hp hl hcap; omega))

def prefixPeriods {k : ℕ} (p : Fin k→ℕ) (j : ℕ) (hj : j≤k) : Fin j→ℕ :=
  fun a => p ⟨a.val,by have h := a.isLt; omega⟩

theorem prefix_bound_of_subteam {N k : ℕ} (w : Fin N→Fin k) (p : Fin k→ℕ) (j F : ℕ)
    (hj : j≤k) (hl : LegalWord p w)
    (hsub : ∀ n : ℕ, ∀ v : Fin n→Fin j, LegalWord (prefixPeriods p j hj) v → n+1≤F) :
    PrefixBound w j F := by
  intro a b hab hb hpre
  let f : Fin (b-a)→Fin N := fun i => ⟨a+i.val,by have h := i.isLt; omega⟩
  let v : Fin (b-a)→Fin j := fun i => ⟨(w (f i)).val,hpre (f i) (by dsimp [f]; omega) (by dsimp [f]; have h := i.isLt; omega)⟩
  have hv : LegalWord (prefixPeriods p j hj) v := by
    intro x y hxy he
    have hf : f x<f y := by change a+x.val<a+y.val; omega
    have hwe : w (f x)=w (f y) := by
      apply Fin.ext
      have h' := congrArg (fun z : Fin j => z.val) he
      exact h'
    have hh := hl _ _ hf hwe
    change p (w (f x)) ≤ y.val-x.val
    change p (w (f x)) ≤ a+y.val-(a+x.val) at hh
    omega
  have hh := hsub _ v hv
  omega

theorem sorted_word_suffix {N k : ℕ} (w : Fin N→Fin k) (p : Fin k→ℕ) (j F : ℕ)
    (hj : j<k) (hp : Monotone p) (hl : LegalWord p w)
    (hsub : ∀ n : ℕ, ∀ v : Fin n→Fin j, LegalWord (prefixPeriods p j hj.le) v → n+1≤F)
    (hcap : (k-j)*F < p ⟨j,hj⟩) : N+1≤(k-j+1)*F := by
  apply sorted_suffix_compression w p j F hj.le (prefix_bound_of_subteam w p j F hj.le hl hsub) hl
  intro a ha
  exact hcap.trans_le (hp (show (⟨j,hj⟩:Fin k)≤a from ha))

open scoped BigOperators

theorem reverse_factorial (k : ℕ) : (∏ i : Fin k, (k-i.val))=k.factorial := by
  induction k with
  | zero => simp
  | succ k ih =>
    rw [Fin.prod_univ_succ,Nat.factorial_succ]
    simp [ih]

theorem factorial_large (k : ℕ) (hk : 3≤k) : k+1≤k.factorial := by
  induction k with
  | zero => omega
  | succ k ih =>
    by_cases h : k<3
    · have he : k=2 := by omega
      subst k
      decide
    · have hh := ih (by omega)
      rw [Nat.factorial_succ]
      have hm := Nat.mul_le_mul_left (k+1) hh
      nlinarith

theorem global_sorted_window {N k : ℕ} (w : Fin N→Fin k) (p : Fin k→ℕ) (f : ℕ→ℕ)
    (hk : 3≤k) (hp : Monotone p) (hl : LegalWord p w)
    (hf : ∀ j, 1≤f j) (hmono : Monotone f)
    (hsub : ∀ (j : Fin k) (n : ℕ) (v : Fin n→Fin j.val),
      LegalWord (prefixPeriods p j.val j.isLt.le) v → n+1≤f j.val)
    (hstate : N+1≤∏ a : Fin k, p a) :
    N+1≤k.factorial*(∏ j : Fin k, f j.val) := by
  by_cases hcaps : ∀ j : Fin k, p j≤(k-j.val)*f j.val
  · have hh := Finset.prod_le_prod (s := (Finset.univ : Finset (Fin k)))
      (fun i hi => Nat.zero_le (p i)) (fun i hi => hcaps i)
    rw [Finset.prod_mul_distrib,reverse_factorial] at hh
    exact hstate.trans hh
  · push Not at hcaps
    obtain ⟨j,hj⟩ := hcaps
    have hh := sorted_word_suffix w p j.val (f j.val) j.isLt hp hl (hsub j) hj
    have h1 : (k-j.val+1)*f j.val≤(k+1)*f (k-1) := Nat.mul_le_mul (by omega) (hmono (by have := j.isLt; omega))
    have h2 : f (k-1)≤∏ j : Fin k, f j.val := by
      let i : Fin k := ⟨k-1,by omega⟩
      have hprod : (∏ j : Fin k, f j.val)= f i.val*(∏ j ∈ Finset.univ.erase i, f j.val) := by
        rw [← Finset.mul_prod_erase _ _ (Finset.mem_univ i)]
      rw [hprod]
      have hnon : 1≤∏ j ∈ Finset.univ.erase i, f j.val := Finset.one_le_prod' (fun a ha => hf a.val)
      simpa [i] using Nat.mul_le_mul_left (f i.val) hnon
    exact hh.trans (h1.trans (Nat.mul_le_mul (factorial_large k hk) h2))

def E : ℕ→ℕ
  | 0 => 0
  | n+1 => 2*E n+(n+1)^2

theorem exponent_identity (n : ℕ) : E n+n^2+4*n+6=6*2^n := by
  induction n with
  | zero => decide
  | succ n ih =>
    rw [E,pow_succ]
    calc
      _ = 2*(E n+n^2+4*n+6) := by ring
      _ = _ := by rw [ih]; ring

theorem nat_le_two_pow (n : ℕ) : n≤2^n := by
  induction n with
  | zero => decide
  | succ n ih =>
    rw [pow_succ]
    have hh : 0<2^n := by positivity
    omega

theorem factorial_exponent (n : ℕ) : n.factorial ≤ 2^(n^2) := by
  calc
    n.factorial ≤ n^n := Nat.factorial_le_pow n
    _ ≤ (2^n)^n := Nat.pow_le_pow_left (nat_le_two_pow n) n
    _ = _ := by rw [←pow_mul,pow_two]

theorem recurrence_double_exponential (f : ℕ→ℕ)
    (h0 : f 0=1) (h1 : f 1=2) (h2 : f 2=4) (hpos : ∀ n, 1≤f n)
    (hr : ∀ k≥3, f k≤k.factorial*(∏ j ∈ Finset.range k, f j)) :
    ∀ k, f k≤2^(6*2^k) := by
  have hprod : ∀ k, (∏ j ∈ Finset.range (k+1), f j)≤2^(E k) := by
    intro k
    induction k with
    | zero => simp [E,h0]
    | succ k ih =>
      rw [Finset.prod_range_succ]
      by_cases h : k<2
      · have he : k=0 ∨ k=1 := by omega
        rcases he with h|h <;> subst k <;> norm_num [E,h0,h1,h2,Finset.prod_range_succ]
      · have hh := hr (k+1) (by omega)
        have hfac := factorial_exponent (k+1)
        have hmul := Nat.mul_le_mul ih (Nat.mul_le_mul hfac ih)
        have hle := Nat.mul_le_mul_left (∏ j ∈ Finset.range (k+1), f j) hh
        have he : 2^(E k)*(2^((k+1)^2)*2^(E k))=2^(E (k+1)) := by
          simp only [←pow_add,E]
          congr 1
          omega
        exact hle.trans (hmul.trans_eq he)
  intro k
  have hfirst : f k≤∏ j ∈ Finset.range (k+1), f j := by
    rw [Finset.prod_range_succ]
    have hh : 1≤∏ j ∈ Finset.range k, f j := Finset.one_le_prod' (fun a ha => hpos a)
    simpa using Nat.mul_le_mul_right (f k) hh
  have hb : E k≤6*2^k := by have hh := exponent_identity k; omega
  exact hfirst.trans ((hprod k).trans (Nat.pow_le_pow_right (by decide) hb))

def Unschedulable {k : ℕ} (p : Fin k→ℕ) : Prop :=
  ¬ ∀ n : ℕ, ∃ w : Fin n→Fin k, LegalWord p w

theorem unsched_prefix {k : ℕ} (p : Fin k→ℕ) (j : ℕ) (hj : j≤k)
    (h : Unschedulable p) : Unschedulable (prefixPeriods p j hj) := by
  intro hn
  apply h
  intro n
  obtain ⟨w,hw⟩ := hn n
  let v : Fin n→Fin k := fun a => ⟨(w a).val,by have hh := (w a).isLt; omega⟩
  refine ⟨v,?_⟩
  intro x y hxy he
  have hwe : w x=w y := by
    apply Fin.ext
    exact congrArg (fun z : Fin k => z.val) he
  exact hw x y hxy hwe

noncomputable section
local instance (p : Prop) : Decidable p := Classical.propDecidable p

def memtimer (u : Set ℤ) : ℕ → ℤ → ℕ
  | 0,_ => 0
  | n+1,t => if t-1∈u then n+1 else memtimer u n (t-1)

theorem memtimer_bound (u : Set ℤ) (n : ℕ) (t : ℤ) : memtimer u n t ≤ n := by
  induction n generalizing t with
  | zero => rfl
  | succ n ih =>
    simp only [memtimer]
    split
    · rfl
    · exact (ih _).trans (Nat.le_succ _)

theorem memtimer_sub (u : Set ℤ) (n : ℕ) (t : ℤ) : memtimer u (n+1) t-1=memtimer u n t := by
  induction n generalizing t with
  | zero => simp [memtimer]; split <;> omega
  | succ n ih =>
    simp only [memtimer]
    split
    · omega
    · exact ih _

theorem memtimer_next (u : Set ℤ) (n : ℕ) (t : ℤ) :
    memtimer u n (t+1)=if t∈u then n else memtimer u n t-1 := by
  cases n with
  | zero => simp only [memtimer]; split <;> omega
  | succ n =>
    rw [memtimer_sub]
    simp only [memtimer,add_sub_cancel_right]

theorem memtimer_zero (u : Set ℤ) (n : ℕ) (t : ℤ)
    (h : ∀ x : ℤ, t-(n:ℤ)≤x → x<t → x∉u) : memtimer u n t=0 := by
  induction n generalizing t with
  | zero => rfl
  | succ n ih =>
    simp only [memtimer]
    rw [if_neg (h (t-1) (by omega) (by omega))]
    exact ih _ (fun x hx hx' => h x (by omega) (by omega))

def stateUse {N k : ℕ} (w : Fin N→Fin k) (a : Fin k) : Set ℤ :=
  {t | ∃ i : Fin N, (i.val:ℤ)=t ∧ w i=a}

def State {k : ℕ} (p : Fin k→ℕ) := ∀ a : Fin k, Fin (p a)

noncomputable def wordState {N k : ℕ} (w : Fin N→Fin k) (p : Fin k→ℕ)
    (hp : ∀ a, 0<p a) (t : ℕ) : State p :=
  fun a => ⟨memtimer (stateUse w a) (p a-1) t,by have h := memtimer_bound (stateUse w a) (p a-1) t; have h' := hp a; omega⟩

theorem wordState_ready {N k : ℕ} (w : Fin N→Fin k) (p : Fin k→ℕ) (hp : ∀ a,0<p a)
    (hl : LegalWord p w) (i : Fin N) : (wordState w p hp i.val (w i)).val=0 := by
  change memtimer (stateUse w (w i)) (p (w i)-1) i.val=0
  apply memtimer_zero
  intro x hx hxi hxu
  obtain ⟨j,he,hje⟩ := hxu
  have hji : j < i := by change j.val < i.val; omega
  have hh := hl j i hji hje
  rw [hje] at hh
  have hpos := hp (w i)
  omega

theorem wordState_step {N k : ℕ} (w : Fin N→Fin k) (p : Fin k→ℕ) (hp : ∀ a,0<p a)
    (i : Fin N) (a : Fin k) :
    (wordState w p hp (i.val+1) a).val=
      if w i=a then p a-1 else (wordState w p hp i.val a).val-1 := by
  change memtimer (stateUse w a) (p a-1) ((i.val:ℤ)+1)=
    if w i=a then p a-1 else memtimer (stateUse w a) (p a-1) i.val-1
  rw [memtimer_next]
  have he : (i.val:ℤ) ∈ stateUse w a ↔ w i=a := by
    constructor
    · rintro ⟨j,hj,hja⟩
      have hji : j=i := Fin.ext (by omega)
      simpa [hji] using hja
    · intro h
      exact ⟨i,rfl,h⟩
  rw [he]
  by_cases hh : w i=a <;> simp [hh]

theorem cyclic_states_legal {k : ℕ} (p : Fin k→ℕ) (s : ℕ→State p) (w : ℕ→Fin k)
    (hready : ∀ n, (s n (w n)).val=0)
    (hstep : ∀ n a, (s (n+1) a).val=if w n=a then p a-1 else (s n a).val-1) :
    ∀ N : ℕ, LegalWord p (fun i : Fin N => w i.val) := by
  have hdesc (n d : ℕ) (a : Fin k) : (s n a).val ≤ (s (n+d) a).val+d := by
    induction d with
    | zero => simp
    | succ d ih =>
      rw [show n+(d+1)=n+d+1 by omega,hstep]
      split
      · have hbound := (s (n+d) a).isLt
        omega
      · omega
  intro N x y hxy he
  change w x.val=w y.val at he
  have hne : x.val+1≤y.val := by change x.val<y.val at hxy; omega
  have hh := hdesc (x.val+1) (y.val-x.val-1) (w x.val)
  have he' : x.val+1+(y.val-x.val-1)=y.val := by omega
  rw [he',hstep,if_pos rfl,he,hready] at hh
  change p (w x.val)≤y.val-x.val
  have hpos := (s y.val (w y.val)).isLt
  rw [he]
  omega

theorem repeated_state_pumps {N k : ℕ} (w : Fin N→Fin k) (p : Fin k→ℕ)
    (hp : ∀ a,0<p a) (hl : LegalWord p w) (i j : Fin (N+1))
    (hij : i<j) (he : wordState w p hp i.val=wordState w p hp j.val) :
    ¬Unschedulable p := by
  intro hu
  apply hu
  let d := j.val-i.val
  have hd : 0<d := by dsimp [d]; change i.val<j.val at hij; omega
  have hN : j.val≤N := by have hh := j.isLt; omega
  let idx : ℕ→Fin N := fun n => ⟨i.val+n%d,by
    have hm := Nat.mod_lt n hd
    have hde : d=j.val-i.val := rfl
    omega⟩
  let v : ℕ→Fin k := fun n => w (idx n)
  let s : ℕ→State p := fun n => wordState w p hp (idx n).val
  have hready (n : ℕ) : (s n (v n)).val=0 := wordState_ready w p hp hl (idx n)
  have hstep (n : ℕ) (a : Fin k) : (s (n+1) a).val=if v n=a then p a-1 else (s n a).val-1 := by
    have h := wordState_step w p hp (idx n) a
    have hmod := Nat.mod_lt n hd
    have hemod : (n+1)%d=(n%d+1)%d := by rw [Nat.add_mod]; simp
    by_cases hwrap : n%d+1=d
    · have he1 : (idx n).val+1=j.val := by dsimp [idx,d] at *; omega
      have he2 : (idx (n+1)).val=i.val := by simp [idx,hemod,hwrap]
      change (wordState w p hp (idx (n+1)).val a).val=
        if w (idx n)=a then p a-1 else (wordState w p hp (idx n).val a).val-1
      rw [he2,he,←he1]
      exact h
    · have he1 : (idx (n+1)).val=(idx n).val+1 := by
        dsimp [idx]
        rw [hemod,Nat.mod_eq_of_lt (by omega : n%d+1<d)]
        omega
      change (wordState w p hp (idx (n+1)).val a).val=
        if w (idx n)=a then p a-1 else (wordState w p hp (idx n).val a).val-1
      rw [he1]
      exact h
  intro n
  exact ⟨fun i => v i.val,cyclic_states_legal p s v hready hstep n⟩

instance stateFintype {k : ℕ} (p : Fin k→ℕ) : Fintype (State p) := inferInstanceAs (Fintype (∀ a : Fin k, Fin (p a)))

theorem state_product_bound {N k : ℕ} (w : Fin N→Fin k) (p : Fin k→ℕ)
    (hp : ∀ a,0<p a) (hl : LegalWord p w) (hu : Unschedulable p) :
    N+1≤∏ a : Fin k, p a := by
  let F : Fin (N+1)→State p := fun i => wordState w p hp i.val
  have hinj : Function.Injective F := by
    intro i j hij
    rcases lt_trichotomy i j with h|h|h
    · exact (repeated_state_pumps w p hp hl i j h hij hu).elim
    · exact h
    · exact (repeated_state_pumps w p hp hl j i h hij.symm hu).elim
  have hc := Fintype.card_le_of_injective F hinj
  change Fintype.card (Fin (N+1))≤Fintype.card (∀ a : Fin k, Fin (p a)) at hc
  simpa only [Fintype.card_fin,Fintype.card_pi] using hc

end

theorem maximum_recurrence (f : ℕ→ℕ) (hpos : ∀ n, 1≤f n) (hmono : Monotone f)
    (hbound : ∀ k (p : Fin k→ℕ), (∀ a,0<p a) → Unschedulable p →
      ∀ n (w : Fin n→Fin k), LegalWord p w → n+1≤f k)
    (hattain : ∀ k, ∃ (p : Fin k→ℕ) (n : ℕ) (w : Fin n→Fin k),
      Monotone p ∧ (∀ a, 0<p a) ∧ Unschedulable p ∧ LegalWord p w ∧ n+1=f k)
    :
    ∀ k≥3, f k≤k.factorial*(∏ j ∈ Finset.range k, f j) := by
  intro k hk
  obtain ⟨p,n,w,hs,hp,hu,hl,he⟩ := hattain k
  have hsub (j : Fin k) (m : ℕ) (v : Fin m→Fin j.val)
      (hv : LegalWord (prefixPeriods p j.val j.isLt.le) v) : m+1≤f j.val :=
    hbound j.val (prefixPeriods p j.val j.isLt.le) (fun a => hp _) (unsched_prefix p j.val j.isLt.le hu) m v hv
  have hh := global_sorted_window w p f hk hs hl hpos hmono hsub (state_product_bound w p hp hl hu)
  rw [←he]
  convert hh using 1
  rw [Finset.prod_fin_eq_prod_range]
  congr 1
  apply Finset.prod_congr rfl
  intro i hi
  simp [Finset.mem_range.mp hi]

theorem maximum_double_exponential (f : ℕ→ℕ)
    (h0 : f 0=1) (h1 : f 1=2) (h2 : f 2=4) (hpos : ∀ n, 1≤f n) (hmono : Monotone f)
    (hbound : ∀ k (p : Fin k→ℕ), (∀ a,0<p a) → Unschedulable p →
      ∀ n (w : Fin n→Fin k), LegalWord p w → n+1≤f k)
    (hattain : ∀ k, ∃ (p : Fin k→ℕ) (n : ℕ) (w : Fin n→Fin k),
      Monotone p ∧ (∀ a, 0<p a) ∧ Unschedulable p ∧ LegalWord p w ∧ n+1=f k)
    :
    ∀ k, f k≤2^(6*2^k) :=
  recurrence_double_exponential f h0 h1 h2 hpos (maximum_recurrence f hpos hmono hbound hattain)

def G : ℕ→ℕ
  | 0 => 1
  | n+1 => 2^(E n+(n+1)^2)

theorem G_pos (k : ℕ) : 1≤G k := by
  cases k with
  | zero => decide
  | succ k =>
    simp only [G]
    have h : 0<2^(E k+(k+1)^2) := by positivity
    omega

theorem E_mono : Monotone E := by
  apply monotone_nat_of_le_succ
  intro n
  simp only [E]
  omega

theorem G_mono : Monotone G := by
  apply monotone_nat_of_le_succ
  intro n
  cases n with
  | zero => decide
  | succ n =>
    simp only [G]
    apply Nat.pow_le_pow_right (by decide)
    have he := E_mono (show n≤n+1 by omega)
    exact Nat.add_le_add he (Nat.pow_le_pow_left (by omega) 2)

theorem G_prod (k : ℕ) : (∏ j ∈ Finset.range (k+1), G j)=2^(E k) := by
  induction k with
  | zero => simp [G,E]
  | succ k ih =>
    rw [Finset.prod_range_succ,ih,G]
    simp only [←pow_add,E]
    congr 1
    omega

theorem G_factorial (k : ℕ) : k.factorial*(∏ j : Fin k, G j.val)≤G k := by
  cases k with
  | zero => simp [G]
  | succ k =>
    have he : (∏ j : Fin (k+1), G j.val)=(∏ j ∈ Finset.range (k+1), G j) := by
      rw [Finset.prod_fin_eq_prod_range]
      apply Finset.prod_congr rfl
      intro i hi
      simp [Finset.mem_range.mp hi]
    rw [he,G_prod,G]
    calc
      _ ≤ 2^((k+1)^2)*2^(E k) := Nat.mul_le_mul_right _ (factorial_exponent (k+1))
      _ = _ := by rw [←pow_add,add_comm]

theorem G_le_double (k : ℕ) : G k≤2^(6*2^k) := by
  cases k with
  | zero => decide
  | succ k =>
    simp only [G]
    apply Nat.pow_le_pow_right (by decide)
    have he := exponent_identity (k+1)
    rw [E] at he
    omega

theorem all_sorted_word_bound (k : ℕ) (p : Fin k→ℕ) (hp : ∀ a,0<p a)
    (hs : Monotone p) (hu : Unschedulable p) (N : ℕ) (w : Fin N→Fin k)
    (hl : LegalWord p w) : N+1≤G k := by
  induction k using Nat.strong_induction_on generalizing N with
  | h k ih =>
    have hsub (j : Fin k) (n : ℕ) (v : Fin n→Fin j.val)
        (hv : LegalWord (prefixPeriods p j.val j.isLt.le) v) : n+1≤G j.val := by
      apply ih j.val j.isLt _ (fun a => hp _) _ (unsched_prefix p j.val j.isLt.le hu) n v hv
      intro a b hab
      exact hs hab
    have hstate := state_product_bound w p hp hl hu
    by_cases hk : 3≤k
    · exact (global_sorted_window w p G hk hs hl G_pos G_mono hsub hstate).trans (G_factorial k)
    · by_cases hcaps : ∀ j : Fin k, p j≤(k-j.val)*G j.val
      · have hh := Finset.prod_le_prod (s := (Finset.univ : Finset (Fin k)))
          (fun i hi => Nat.zero_le (p i)) (fun i hi => hcaps i)
        rw [Finset.prod_mul_distrib,reverse_factorial] at hh
        exact hstate.trans (hh.trans (G_factorial k))
      · push Not at hcaps
        obtain ⟨j,hj⟩ := hcaps
        have hh := sorted_word_suffix w p j.val (G j.val) j.isLt hs hl (hsub j) hj
        have hpos : 0<k := by have := j.isLt; omega
        have h1 : (k-j.val+1)*G j.val≤(k+1)*G (k-1) := Nat.mul_le_mul (by omega) (G_mono (by have := j.isLt; omega))
        have h2 : (k+1)*G (k-1)≤G k := by
          have h : k=1 ∨ k=2 := by omega
          rcases h with he|he <;> rw [he] <;> decide
        exact hh.trans (h1.trans h2)

def orderKey {k : ℕ} (p : Fin k→ℕ) (a : Fin k) : ℕ := p a*k+a.val

theorem key_comparison {k : ℕ} (p : Fin k→ℕ) (a b : Fin k)
    (h : orderKey p a≤orderKey p b) : p a≤p b := by
  by_contra! hn
  have hh : p b+1≤p a := by omega
  have hm := Nat.mul_le_mul_right k hh
  have hb := b.isLt
  unfold orderKey at h
  rw [Nat.add_mul] at hm
  omega

theorem key_injective {k : ℕ} (p : Fin k→ℕ) : Function.Injective (orderKey p) := by
  intro a b he
  have h1 := key_comparison p a b he.le
  have h2 := key_comparison p b a he.ge
  have hp : p a=p b := le_antisymm h1 h2
  unfold orderKey at he
  rw [hp] at he
  exact Fin.ext (by omega)

theorem sort_periods {k : ℕ} (p : Fin k→ℕ) : ∃ e : Fin k≃Fin k, Monotone (fun a => p (e a)) := by
  classical
  let S := Finset.univ.image (orderKey p)
  have hcard : S.card=k := by
    dsimp [S]
    rw [Finset.card_image_of_injective _ (key_injective p)]
    simp
  let g : Fin k→S := fun a => ⟨orderKey p a,Finset.mem_image.mpr ⟨a,Finset.mem_univ _,rfl⟩⟩
  have hgi : Function.Injective g := fun a b h => key_injective p (congrArg Subtype.val h)
  have hgs : Function.Surjective g := by
    intro z
    obtain ⟨a,ha,he⟩ := Finset.mem_image.mp z.prop
    exact ⟨a,Subtype.ext he⟩
  let ge : Fin k≃S := Equiv.ofBijective g ⟨hgi,hgs⟩
  let eo := S.orderIsoOfFin hcard
  let e := eo.toEquiv.trans ge.symm
  refine ⟨e,?_⟩
  intro a b hab
  apply key_comparison p
  have hh := eo.monotone hab
  change (eo a).val≤(eo b).val at hh
  have he (x : Fin k) : orderKey p (e x)=(eo x).val := by
    have h := ge.apply_symm_apply (eo x)
    exact congrArg Subtype.val h
  rwa [he,he]

theorem permuted_legal {N k : ℕ} (p : Fin k→ℕ) (w : Fin N→Fin k)
    (e : Fin k≃Fin k) (hl : LegalWord p w) :
    LegalWord (fun a => p (e a)) (fun i => e.symm (w i)) := by
  intro x y hxy he
  simp only [Equiv.apply_symm_apply]
  exact hl x y hxy (e.symm.injective he)

theorem permuted_unsched {k : ℕ} (p : Fin k→ℕ) (e : Fin k≃Fin k) (hu : Unschedulable p) :
    Unschedulable (fun a => p (e a)) := by
  intro hn
  apply hu
  intro n
  obtain ⟨w,hw⟩ := hn n
  refine ⟨fun i => e (w i),?_⟩
  intro x y hxy he
  exact hw x y hxy (e.injective he)

theorem all_word_double_exponential {N k : ℕ} (p : Fin k→ℕ) (hp : ∀ a,0<p a)
    (hu : Unschedulable p) (w : Fin N→Fin k) (hl : LegalWord p w) :
    N+1≤2^(6*2^k) := by
  obtain ⟨e,hs⟩ := sort_periods p
  exact (all_sorted_word_bound k (fun a => p (e a)) (fun a => hp _) hs
    (permuted_unsched p e hu) N (fun i => e.symm (w i)) (permuted_legal p w e hl)).trans (G_le_double k)

end PinwheelSuffix

#print axioms PinwheelSuffix.marked_mem
#print axioms PinwheelSuffix.marked_strict
#print axioms PinwheelSuffix.marked_surj
#print axioms PinwheelSuffix.marked_gap
#print axioms PinwheelSuffix.marked_distance
#print axioms PinwheelSuffix.mark_count
#print axioms PinwheelSuffix.prefix_first
#print axioms PinwheelSuffix.prefix_last
#print axioms PinwheelSuffix.window_marks
#print axioms PinwheelSuffix.sorted_suffix_compression
#print axioms PinwheelSuffix.prefix_bound_of_subteam
#print axioms PinwheelSuffix.sorted_word_suffix
#print axioms PinwheelSuffix.reverse_factorial
#print axioms PinwheelSuffix.factorial_large
#print axioms PinwheelSuffix.global_sorted_window
#print axioms PinwheelSuffix.exponent_identity
#print axioms PinwheelSuffix.nat_le_two_pow
#print axioms PinwheelSuffix.factorial_exponent
#print axioms PinwheelSuffix.recurrence_double_exponential
#print axioms PinwheelSuffix.unsched_prefix
#print axioms PinwheelSuffix.memtimer_bound
#print axioms PinwheelSuffix.memtimer_sub
#print axioms PinwheelSuffix.memtimer_next
#print axioms PinwheelSuffix.memtimer_zero
#print axioms PinwheelSuffix.wordState_ready
#print axioms PinwheelSuffix.wordState_step
#print axioms PinwheelSuffix.cyclic_states_legal
#print axioms PinwheelSuffix.repeated_state_pumps
#print axioms PinwheelSuffix.state_product_bound
#print axioms PinwheelSuffix.maximum_recurrence
#print axioms PinwheelSuffix.maximum_double_exponential
#print axioms PinwheelSuffix.G_pos
#print axioms PinwheelSuffix.E_mono
#print axioms PinwheelSuffix.G_mono
#print axioms PinwheelSuffix.G_prod
#print axioms PinwheelSuffix.G_factorial
#print axioms PinwheelSuffix.G_le_double
#print axioms PinwheelSuffix.all_sorted_word_bound
#print axioms PinwheelSuffix.key_comparison
#print axioms PinwheelSuffix.key_injective
#print axioms PinwheelSuffix.sort_periods
#print axioms PinwheelSuffix.permuted_legal
#print axioms PinwheelSuffix.permuted_unsched
#print axioms PinwheelSuffix.all_word_double_exponential
