import Mathlib.Tactic
open scoped BigOperators
namespace PolynomialWindows
section Extreme
variable {A R : Type*} [LinearOrder A] [Semiring R]
def conv (op : A → A → A) (s t : Finset A) (f g : A → R) (z : A) : R :=
    ∑ x ∈ s, ∑ y ∈ t, if op x y=z then f x*g y else 0
theorem extreme_unique (op : A → A → A)
    (hl : ∀ y, StrictMono (fun x => op x y)) (hr : ∀ x, StrictMono (op x))
    (a b x y : A) (hx : x≤a) (hy : y≤b) (h : op x y=op a b) :
    x=a ∧ y=b := by
  have hxx : x=a := by
    by_contra hn
    have hlt : x<a := lt_of_le_of_ne hx hn
    have h1 := hl y hlt
    have h2 := (hr a).monotone hy
    exact (ne_of_lt (lt_of_lt_of_le h1 h2)) h
  subst x
  exact ⟨rfl,(hr a).injective h⟩
theorem conv_extreme (op : A → A → A)
    (hl : ∀ y, StrictMono (fun x => op x y)) (hr : ∀ x, StrictMono (op x))
    (s t : Finset A) (f g : A → R) (a b : A)
    (ha : a∈s) (hb : b∈t)
    (hf : ∀ x∈s, f x≠0 → x≤a) (hg : ∀ y∈t, g y≠0 → y≤b) :
    conv op s t f g (op a b)=f a*g b := by
  unfold conv
  rw [Finset.sum_eq_single a]
  · rw [Finset.sum_eq_single b]
    · simp
    · intro y hy hne
      by_cases h0 : f a=0 ∨ g y=0
      · rcases h0 with h|h <;> simp [h]
      · have hfa : f a≠0 := fun h=>h0 (Or.inl h)
        have hgy : g y≠0 := fun h=>h0 (Or.inr h)
        have hh : op a y≠op a b := fun h=>hne (extreme_unique op hl hr a b a y le_rfl (hg y hy hgy) h).2
        simp [hh]
    · exact fun hn => False.elim (hn hb)
  · intro x hx hne
    apply Finset.sum_eq_zero
    intro y hy
    by_cases h0 : f x=0 ∨ g y=0
    · rcases h0 with h|h <;> simp [h]
    · have hfx : f x≠0 := fun h=>h0 (Or.inl h)
      have hgy : g y≠0 := fun h=>h0 (Or.inr h)
      have hh : op x y≠op a b := fun h=>hne (extreme_unique op hl hr a b x y (hf x hx hfx) (hg y hy hgy) h).1
      simp [hh]
  · exact fun hn=>False.elim (hn ha)
theorem conv_mask_extreme (op : A → A → A)
    (hl : ∀ y, StrictMono (fun x => op x y)) (hr : ∀ x, StrictMono (op x))
    (s t : Finset A) (f g : A → R) (a b : A)
    (ha : a∈s) (hb : b∈t)
    (hf : ∀ x∈s, f x≠0 → x≤a) (hg : ∀ y∈t,g y≠0 → y≤b)
    (active : A → Bool) (hactive : active a=true) :
    conv op s t (fun x => if active x then f x else 0) g (op a b)=f a*g b := by
  rw [conv_extreme op hl hr s t _ g a b ha hb _ hg]
  · simp [hactive]
  · intro x hx hfx
    by_cases h : active x
    · exact hf x hx (by simpa [h] using hfx)
    · simp [h] at hfx
theorem conv_nonzero_mask (op : A → A → A)
    (hl : ∀ y, StrictMono (fun x => op x y)) (hr : ∀ x, StrictMono (op x))
    (s t : Finset A) (f g : A → R)
    (hf : ∃ x∈s, f x≠0) (hg : ∃ y∈t,g y≠0)
    (hn : ∀ x∈s, ∀ y∈t, f x≠0 → g y≠0 → f x*g y≠0) :
    ∃ a∈s, ∃ b∈t, ∀ active : A → Bool, active a=true →
      conv op s t (fun x => if active x then f x else 0) g (op a b)≠0 := by
  classical
  let sf := s.filter (fun x => f x≠0)
  let tg := t.filter (fun y => g y≠0)
  have hs : sf.Nonempty := Finset.filter_nonempty_iff.mpr hf
  have ht : tg.Nonempty := Finset.filter_nonempty_iff.mpr hg
  let a := sf.max' hs
  let b := tg.max' ht
  have ha : a∈sf := Finset.max'_mem _ _
  have hb : b∈tg := Finset.max'_mem _ _
  obtain ⟨ha1,ha2⟩ := Finset.mem_filter.mp ha
  obtain ⟨hb1,hb2⟩ := Finset.mem_filter.mp hb
  refine ⟨a,ha1,b,hb1,?_⟩
  intro active hactive
  rw [conv_mask_extreme op hl hr s t f g a b ha1 hb1 _ _ active hactive]
  · exact hn a ha1 b hb1 ha2 hb2
  · intro x hx hfx
    exact Finset.le_max' sf x (Finset.mem_filter.mpr ⟨hx,hfx⟩)
  · intro y hy hgy
    exact Finset.le_max' tg y (Finset.mem_filter.mpr ⟨hy,hgy⟩)
end Extreme

structure Affine where
  slope : ℚ
  offset : ℚ
  pos : 0<slope
deriving DecidableEq
def affLex (a : Affine) : Lex (ℚ×ℚ) := toLex (a.slope,a.offset)
theorem affLex_inj : Function.Injective affLex := by
  intro a b h
  have h' := toLex.injective h
  rcases a with ⟨a,c,ha⟩
  rcases b with ⟨b,d,hb⟩
  simp only [Prod.mk.injEq] at h'
  obtain ⟨rfl,rfl⟩ := h'
  rfl
noncomputable instance : LinearOrder Affine := LinearOrder.lift' affLex affLex_inj
theorem aff_lt (a b : Affine) :
    a<b ↔ a.slope<b.slope ∨ a.slope=b.slope ∧ a.offset<b.offset := by
  change affLex a<affLex b ↔ _
  exact Prod.Lex.lt_iff
def comp (a b : Affine) : Affine :=
  ⟨a.slope*b.slope,a.slope*b.offset+a.offset,mul_pos a.pos b.pos⟩
def affId : Affine := ⟨1,0,by norm_num⟩
theorem comp_assoc (a b c : Affine) : comp (comp a b) c=comp a (comp b c) := by
  apply affLex_inj
  apply toLex.injective.eq_iff.mpr
  simp only [comp,Prod.mk.injEq]
  constructor <;> ring
theorem comp_left_strict (b : Affine) : StrictMono (fun a => comp a b) := by
  intro a a' h
  rw [aff_lt] at h ⊢
  rcases h with h|⟨hs,ho⟩
  · exact Or.inl (mul_lt_mul_of_pos_right h b.pos)
  · right
    change a.slope*b.slope=a'.slope*b.slope ∧
      a.slope*b.offset+a.offset<a'.slope*b.offset+a'.offset
    rw [hs]
    exact ⟨rfl,by linarith⟩
theorem comp_right_strict (a : Affine) : StrictMono (comp a) := by
  intro b b' h
  rw [aff_lt] at h ⊢
  rcases h with h|⟨hs,ho⟩
  · exact Or.inl (mul_lt_mul_of_pos_left h a.pos)
  · right
    change a.slope*b.slope=a.slope*b'.slope ∧
      a.slope*b.offset+a.offset<a.slope*b'.offset+a.offset
    rw [hs]
    exact ⟨rfl,add_lt_add_left (mul_lt_mul_of_pos_left ho a.pos) _⟩
theorem affine_distinct_mask {R : Type*} [Semiring R] [Nontrivial R]
    (s t : Finset Affine) (f : Affine → R)
    (hf : ∃ a∈s,f a≠0) (ht : t.Nonempty) :
    ∃ a∈s, ∃ b∈t, ∀ active : Affine → Bool, active a=true →
      conv comp s t (fun x => if active x then f x else 0) (fun _ => 1) (comp a b)≠0 := by
  obtain ⟨b,hb⟩ := ht
  exact conv_nonzero_mask comp comp_left_strict comp_right_strict s t f (fun _ => 1) hf
    ⟨b,hb,one_ne_zero⟩ (fun x _ y _ h _ => by simpa using h)
theorem shift_distinct_mask {R : Type*} [Semiring R] [Nontrivial R]
    (s t : Finset ℤ) (f : ℤ → R) (hf : ∃ a∈s,f a≠0) (ht : t.Nonempty) :
    ∃ a∈s, ∃ b∈t, ∀ active : ℤ → Bool, active a=true →
      conv (·+·) s t (fun x => if active x then f x else 0) (fun _ => 1) (a+b)≠0 := by
  obtain ⟨b,hb⟩ := ht
  exact conv_nonzero_mask (·+·) (fun y _ _ h=>add_lt_add_left h y)
    (fun x _ _ h=>add_lt_add_right h x) s t f (fun _ => 1) hf
    ⟨b,hb,one_ne_zero⟩ (fun x _ y _ h _ => by simpa using h)

section Prime
theorem prime_witness (q : ℕ) (hqn : q≠0) (z : ℤ) (hz : ¬(q:ℤ)∣z) :
    ∃ p : ℕ, p.Prime ∧ z.natAbs.factorization p<q.factorization p ∧ p∣q := by
  have hz0 : z≠0 := fun h=>hz (h ▸ dvd_zero _)
  have hnat : ¬q∣z.natAbs := by rwa [Int.natCast_dvd] at hz
  have hle : ¬q.factorization≤z.natAbs.factorization :=
    fun h=>hnat ((Nat.factorization_le_iff_dvd hqn (Int.natAbs_ne_zero.mpr hz0)).mp h)
  rw [Finsupp.le_def] at hle
  push Not at hle
  obtain ⟨p,hp⟩ := hle
  have hprime : p.Prime := by
    by_contra hn
    rw [Nat.factorization_eq_zero_of_not_prime q hn] at hp
    omega
  exact ⟨p,hprime,hp,(hprime.dvd_iff_one_le_factorization hqn).mpr (by omega)⟩
theorem prime_coverage_of_gcd {K A : Type*} (q : ℕ) (families : Finset (K×A)) (w : K→A→ℤ)
    (h : Nat.gcd q (families.gcd (fun e => (w e.1 e.2).natAbs))=1) :
    ∀ p : ℕ, p.Prime → p∣q → ∃ e∈families, ¬(p:ℤ)∣w e.1 e.2 := by
  intro p hp hpd
  by_contra! hn
  have hh : p∣families.gcd (fun e => (w e.1 e.2).natAbs) :=
    Finset.dvd_gcd (fun b hb => Int.natCast_dvd.mp (hn b hb))
  have h1 := Nat.dvd_gcd hpd hh
  rw [h] at h1
  exact hp.ne_one (Nat.dvd_one.mp h1)
variable {A : Type*} [LinearOrder A]
theorem conv_int_scale (op : A→A→A) (s t : Finset A) (f g : A→ℤ) (k : ℤ) (z : A) :
    conv op s t (fun a=>k*f a) g z=k*conv op s t f g z := by
  simp only [conv,Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro a _
  apply Finset.sum_congr rfl
  intro b _
  by_cases h : op a b=z <;> simp [h,mul_assoc]
theorem conv_cast (p : ℕ) (op : A→A→A) (s t : Finset A) (f g : A→ℤ) (z : A) :
    ((conv op s t f g z:ℤ):ZMod p)=conv op s t (fun a=> (f a:ZMod p)) (fun b=>(g b:ZMod p)) z := by
  simp only [conv,Int.cast_sum]
  apply Finset.sum_congr rfl
  intro a _
  apply Finset.sum_congr rfl
  intro b _
  by_cases h : op a b=z <;> simp [h,Int.cast_mul]
theorem weighted_nonzero_mask {K : Type*} (op : A→A→A)
    (hl : ∀ y, StrictMono (fun x => op x y)) (hr : ∀ x, StrictMono (op x))
    (q : ℕ) (hqn : q≠0) (s : Finset A) (f : A→ℤ)
    (t : K→Finset A) (g : K→A→ℤ)
    (hf : ∃ x∈s, ¬(q:ℤ)∣f x)
    (hg : ∀ p : ℕ, p.Prime → p∣q → ∃ k, ∃ y∈t k, ¬(p:ℤ)∣g k y) :
    ∃ k, ∃ a∈s, ∃ b∈t k, ∀ active : A→Bool, active a=true →
      ¬(q:ℤ)∣conv op s (t k) (fun x=>if active x then f x else 0) (g k) (op a b) := by
  classical
  obtain ⟨a0,ha0,hfa0⟩ := hf
  obtain ⟨p,hp,hpval,hpq⟩ := prime_witness q hqn (f a0) hfa0
  have ha00 : f a0≠0 := fun he=>hfa0 (he ▸ dvd_zero _)
  let sf := s.filter (fun x=>f x≠0)
  have hs : sf.Nonempty := Finset.filter_nonempty_iff.mpr ⟨a0,ha0,ha00⟩
  obtain ⟨a1,ha1,hmin⟩ := Finset.exists_min_image sf (fun x => (f x).natAbs.factorization p) hs
  let r := (f a1).natAbs.factorization p
  have hr0 : r≤(f a0).natAbs.factorization p := hmin a0 (Finset.mem_filter.mpr ⟨ha0,ha00⟩)
  have hrv : r<q.factorization p := lt_of_le_of_lt hr0 hpval
  have hpow : p^(r+1)∣q := (hp.pow_dvd_iff_le_factorization hqn).mpr (by omega)
  have hfa1 : f a1≠0 := (Finset.mem_filter.mp ha1).2
  have hdiv : ∀ x∈s, ((p^r:ℕ):ℤ)∣f x := by
    intro x hx
    by_cases h : f x=0
    · rw [h]; exact dvd_zero _
    · exact Int.natCast_dvd.mpr ((hp.pow_dvd_iff_le_factorization (Int.natAbs_ne_zero.mpr h)).mpr
        (hmin x (Finset.mem_filter.mpr ⟨hx,h⟩)))
  let scale : ℤ := ((p^r:ℕ):ℤ)
  have hscale : scale≠0 := by dsimp [scale]; exact_mod_cast pow_ne_zero r hp.ne_zero
  let f' : A→ℤ := fun x=>f x/scale
  have hf' : ∀ x∈s, f x=scale*f' x := by
    intro x hx
    rw [mul_comm]
    exact (Int.ediv_mul_cancel (hdiv x hx)).symm
  have hnot : ¬(p:ℤ)∣f' a1 := by
    intro hh
    have hh' := (Int.dvd_div_iff_mul_dvd (hdiv a1 (Finset.mem_filter.mp ha1).1)).mp hh
    have hnat : p^(r+1)∣(f a1).natAbs := by
      rw [pow_succ,←Int.natCast_dvd, Nat.cast_mul]
      exact hh'
    have hfac := (hp.pow_dvd_iff_le_factorization (Int.natAbs_ne_zero.mpr hfa1)).mp hnat
    change r+1≤r at hfac
    omega
  obtain ⟨k,b0,hb0,hgb0⟩ := hg p hp hpq
  letI : Fact p.Prime := ⟨hp⟩
  let F : A→ZMod p := fun x=>(f' x:ZMod p)
  let G : A→ZMod p := fun y=>(g k y:ZMod p)
  have hF : F a1≠0 := fun h => hnot ((ZMod.intCast_zmod_eq_zero_iff_dvd _ p).mp h)
  have hG : G b0≠0 := fun h => hgb0 ((ZMod.intCast_zmod_eq_zero_iff_dvd _ p).mp h)
  obtain ⟨a,ha,b,hb,hh⟩ := conv_nonzero_mask op hl hr s (t k) F G
    ⟨a1,(Finset.mem_filter.mp ha1).1,hF⟩ ⟨b0,hb0,hG⟩ (fun _ _ _ _ h1 h2=>mul_ne_zero h1 h2)
  refine ⟨k,a,ha,b,hb,?_⟩
  intro active hactive hbad
  have hconv : conv op s (t k) (fun x=>if active x then f x else 0) (g k) (op a b)=
      scale*conv op s (t k) (fun x=>if active x then f' x else 0) (g k) (op a b) := by
    rw [←conv_int_scale]
    unfold conv
    apply Finset.sum_congr rfl
    intro x hx
    apply Finset.sum_congr rfl
    intro y hy
    dsimp only
    rw [hf' x hx]
    by_cases h : active x <;> simp [h]
  rw [hconv] at hbad
  have hpowI : (scale*(p:ℤ)) ∣ (q:ℤ) := by
    change ((p^r:ℕ):ℤ)*(p:ℤ) ∣ (q:ℤ)
    rw [←Nat.cast_mul,←pow_succ,Int.natCast_dvd,Int.natAbs_natCast]
    exact hpow
  have hcancel := (Int.mul_dvd_mul_iff_left hscale).mp (dvd_trans hpowI hbad)
  have hz : ((conv op s (t k) (fun x=>if active x then f' x else 0) (g k) (op a b):ℤ):ZMod p)=0 :=
    (ZMod.intCast_zmod_eq_zero_iff_dvd _ p).mpr hcancel
  rw [conv_cast] at hz
  apply hh active hactive
  simpa only [Int.cast_ite,Int.cast_zero,F,G] using hz
end Prime

section Gcd
variable {A K : Type*} [LinearOrder A]
theorem weighted_gcd_mask (op : A→A→A)
    (hl : ∀ y, StrictMono (fun x => op x y)) (hr : ∀ x, StrictMono (op x))
    (q : ℕ) (hqn : q≠0) (s : Finset A) (f : A→ℤ)
    (t : K→Finset A) (g : K→A→ℤ) (pairs : Finset (K×A))
    (hpairs : ∀ e∈pairs,e.2∈t e.1)
    (hf : ∃ x∈s, ¬(q:ℤ)∣f x)
    (hgcd : Nat.gcd q (pairs.gcd (fun e => (g e.1 e.2).natAbs))=1) :
    ∃ k, ∃ a∈s, ∃ b∈t k, ∀ active : A→Bool, active a=true →
      ¬(q:ℤ)∣conv op s (t k) (fun x=>if active x then f x else 0) (g k) (op a b) := by
  apply weighted_nonzero_mask op hl hr q hqn s f t g hf
  intro p hp hpq
  obtain ⟨e,he,hn⟩ := prime_coverage_of_gcd q pairs g hgcd p hp hpq
  exact ⟨e.1,e.2,hpairs e he,hn⟩
theorem convolution_common_divisor (op : A→A→A) (s t : Finset A) (f g : A→ℤ)
    (d : ℤ) (hd : ∀ y∈t,d∣g y) (z : A) :
    d∣conv op s t f g z := by
  unfold conv
  apply Finset.dvd_sum
  intro x hx
  apply Finset.dvd_sum
  intro y hy
  by_cases h : op x y=z
  · rw [if_pos h]
    exact dvd_mul_of_dvd_right (hd y hy) _
  · rw [if_neg h]
    exact dvd_zero d
theorem gcd_obstruction (q : ℕ) (op : A→A→A) (s : Finset A) (f : A→ℤ)
    (t : K→Finset A) (g : K→A→ℤ) (pairs : Finset (K×A))
    (hpairs : ∀ k,∀ y∈t k,(k,y)∈pairs)
    (hbad : Nat.gcd q (pairs.gcd (fun e => (g e.1 e.2).natAbs))≠1) :
    ∃ p : ℕ, p.Prime ∧ p∣q ∧
      ∀ k z, ∀ active : A→Bool,
        (p:ℤ)∣conv op s (t k) (fun x=>if active x then f x else 0) (g k) z := by
  let d := Nat.gcd q (pairs.gcd (fun e => (g e.1 e.2).natAbs))
  obtain ⟨p,hp,hpd⟩ := Nat.exists_prime_and_dvd hbad
  refine ⟨p,hp,dvd_trans hpd (Nat.gcd_dvd_left _ _),?_⟩
  intro k z active
  apply convolution_common_divisor
  intro y hy
  apply Int.natCast_dvd.mpr
  exact dvd_trans hpd (dvd_trans (Nat.gcd_dvd_right _ _) (Finset.gcd_dvd (hpairs k y hy)))
end Gcd
section Corollaries
variable {K : Type*}
theorem shift_weighted_gcd_mask (q : ℕ) (hqn : q≠0) (s : Finset ℤ) (f : ℤ→ℤ)
    (t : K→Finset ℤ) (g : K→ℤ→ℤ) (pairs : Finset (K×ℤ))
    (hpairs : ∀ e∈pairs,e.2∈t e.1)
    (hf : ∃ x∈s, ¬(q:ℤ)∣f x)
    (hgcd : Nat.gcd q (pairs.gcd (fun e => (g e.1 e.2).natAbs))=1) :
    ∃ k, ∃ a∈s, ∃ b∈t k, ∀ active : ℤ→Bool, active a=true →
      ¬(q:ℤ)∣conv (·+·) s (t k) (fun x=>if active x then f x else 0) (g k) (a+b) :=
  weighted_gcd_mask (·+·) (fun y _ _ h=>add_lt_add_left h y)
    (fun x _ _ h=>add_lt_add_right h x) q hqn s f t g pairs hpairs hf hgcd
theorem affine_weighted_gcd_mask (q : ℕ) (hqn : q≠0) (s : Finset Affine) (f : Affine→ℤ)
    (t : K→Finset Affine) (g : K→Affine→ℤ) (pairs : Finset (K×Affine))
    (hpairs : ∀ e∈pairs,e.2∈t e.1)
    (hf : ∃ x∈s, ¬(q:ℤ)∣f x)
    (hgcd : Nat.gcd q (pairs.gcd (fun e => (g e.1 e.2).natAbs))=1) :
    ∃ k, ∃ a∈s, ∃ b∈t k, ∀ active : Affine→Bool, active a=true →
      ¬(q:ℤ)∣conv comp s (t k) (fun x=>if active x then f x else 0) (g k) (comp a b) :=
  weighted_gcd_mask comp comp_left_strict comp_right_strict q hqn s f t g pairs hpairs hf hgcd
end Corollaries

def affineEval (a : Affine) (z : ℂ) : ℂ := (a.slope:ℂ)*z+(a.offset:ℂ)
theorem affineEval_injective (a : Affine) : Function.Injective (affineEval a) := by
  intro x y h
  unfold affineEval at h
  have h' : (a.slope:ℂ)*x=(a.slope:ℂ)*y := add_right_cancel h
  exact mul_left_cancel₀ (by exact_mod_cast ne_of_gt a.pos) h'
theorem affineEval_comp (a b : Affine) (z : ℂ) : affineEval (comp a b) z=affineEval a (affineEval b z) := by
  simp [affineEval,comp]
  ring
theorem affineEval_norm_diff (a : Affine) (z w : ℂ) :
    ‖affineEval a z-affineEval a w‖=(a.slope:ℝ)*‖z-w‖ := by
  have he : affineEval a z-affineEval a w=(a.slope:ℂ)*(z-w) := by unfold affineEval; ring
  rw [he,norm_mul,Complex.norm_ratCast,abs_of_pos (Rat.cast_pos.mpr a.pos)]
theorem finite_affine_stabilizer (a : Affine) (S : Finset ℂ)
    (hS : ∃ z∈S, ∃ w∈S,z≠w)
    (hinv : S.image (affineEval a)=S) :
    a=affId := by
  classical
  let E : ℝ := ∑ z ∈ S, ∑ w ∈ S, ‖z-w‖^2
  obtain ⟨z,hz,w,hw,hn⟩ := hS
  have hE : 0<E := by
    have h1 : ‖z-w‖^2≤∑ w' ∈ S, ‖z-w'‖^2 :=
      Finset.single_le_sum (fun w' _ => sq_nonneg (‖z-w'‖)) hw
    have h2 : (∑ w' ∈ S, ‖z-w'‖^2)≤E := Finset.single_le_sum
      (fun z' _ => Finset.sum_nonneg (fun w' _ => sq_nonneg (‖z'-w'‖))) hz
    exact lt_of_lt_of_le (pow_pos (norm_pos_iff.mpr (sub_ne_zero.mpr hn)) _) (le_trans h1 h2)
  have hinj : Set.InjOn (affineEval a) ↑S := (affineEval_injective a).injOn
  have hsum : ∀ f : ℂ→ℝ, (∑ z ∈ S,f (affineEval a z))=∑ z ∈ S,f z := by
    intro f
    rw [←Finset.sum_image hinj,hinv]
  have hEv : (∑ z ∈ S, ∑ w ∈ S, ‖affineEval a z-affineEval a w‖^2)=E := by
    calc
      _ = ∑ z ∈ S, ∑ w ∈ S, ‖affineEval a z-w‖^2 := by
        apply Finset.sum_congr rfl
        intro z hz
        exact hsum (fun w => ‖affineEval a z-w‖^2)
      _ = _ := hsum (fun z => ∑ w ∈ S, ‖z-w‖^2)
  have hscale : (∑ z ∈ S, ∑ w ∈ S, ‖affineEval a z-affineEval a w‖^2)=
      (a.slope:ℝ)^2*E := by
    simp only [affineEval_norm_diff,mul_pow,←Finset.mul_sum,E]
  have hsq : (a.slope:ℝ)^2=1 := by
    have h := hEv.symm.trans hscale
    exact mul_right_cancel₀ hE.ne' (by simpa only [one_mul] using h.symm)
  have h1 : a.slope=1 := by
    have hp : 0<(a.slope:ℝ) := Rat.cast_pos.mpr a.pos
    have hh : (a.slope:ℝ)=1 := by nlinarith
    exact_mod_cast hh
  have hsumC : (∑ z ∈ S, affineEval a z)=∑ z ∈ S,z := by
    calc
      _ = ∑ z ∈ S.image (affineEval a), z := (Finset.sum_image (f:=fun z:ℂ => z) hinj).symm
      _ = _ := by rw [hinv]
  simp only [affineEval,h1,Rat.cast_one,one_mul,Finset.sum_add_distrib,Finset.sum_const] at hsumC
  have h0 : (S.card:ℂ)*(a.offset:ℂ)=0 := by
    have hh : S.card • (a.offset:ℂ)=0 := by exact add_left_cancel (hsumC.trans (add_zero _).symm)
    simpa only [nsmul_eq_mul] using hh
  have hnS : S.card≠0 := by have := Finset.card_pos.mpr ⟨z,hz⟩; omega
  have h2 : a.offset=0 := by
    rcases mul_eq_zero.mp h0 with h|h
    · exact False.elim (hnS (by exact_mod_cast h))
    · exact_mod_cast h
  apply affLex_inj
  simp [affLex,affId,h1,h2]

theorem polynomial_affine_stabilizer (p : Polynomial ℂ) (hp : p≠0) (a : Affine)
    (hroots : ∃ z w : ℂ, z≠w ∧ p.eval z=0 ∧ p.eval w=0)
    (k : ℂ) (h : p.comp (Polynomial.C (a.slope:ℂ)*Polynomial.X+Polynomial.C (a.offset:ℂ))=
      Polynomial.C k*p) : a=affId := by
  classical
  let S := p.roots.toFinset
  have hmem : ∀ z : ℂ, z∈S ↔ p.eval z=0 := by
    intro z
    change z∈p.roots.toFinset ↔ _
    rw [Multiset.mem_toFinset,Polynomial.mem_roots hp]
    rfl
  have hinv : S.image (affineEval a)=S := by
    apply Finset.eq_of_subset_of_card_le
    · apply Finset.image_subset_iff.mpr
      intro z hz
      have he := congrArg (Polynomial.eval z) h
      rw [Polynomial.eval_comp,Polynomial.eval_add,Polynomial.eval_mul,Polynomial.eval_C,
        Polynomial.eval_X,Polynomial.eval_C,Polynomial.eval_mul,Polynomial.eval_C,(hmem z).mp hz,mul_zero] at he
      exact (hmem _).mpr he
    · rw [Finset.card_image_of_injective _ (affineEval_injective a)]
  obtain ⟨z,w,hn,hz,hw⟩ := hroots
  exact finite_affine_stabilizer a S ⟨z,(hmem z).mpr hz,w,(hmem w).mpr hw,hn⟩ hinv

def L1 (n : ℕ) := 2*n+3
def L2 (n : ℕ) := n+1
def L3 (n : ℕ) := 2*n+1
def F (n : ℕ) := n^2-1
theorem triangle_factorizations (n : ℕ) :
    F (L1 n)=4*(n+1)*(n+2) ∧ F (L2 n)=n*(n+2) ∧ F (L3 n)=4*n*(n+1) := by
  unfold F L1 L2 L3
  constructor
  · rw [Nat.sub_eq_iff_eq_add (Nat.succ_le_iff.mpr (by positivity))]
    ring
  · constructor
    · rw [Nat.sub_eq_iff_eq_add (Nat.succ_le_iff.mpr (by positivity))]
      ring
    · rw [Nat.sub_eq_iff_eq_add (Nat.succ_le_iff.mpr (by positivity))]
      ring
theorem triangle_not_four (p : ℕ) (hp : Nat.Prime p) (h : 2<p) : ¬p∣4 := by
  intro hd
  have h4 : (4:ℕ)=2*2 := by decide
  rw [h4,hp.dvd_mul] at hd
  have hh : p∣2 := hd.elim id id
  have := Nat.le_of_dvd (by decide : 0<2) hh
  omega
theorem triangle_roots_disjoint (n p : ℕ) (h : 2<p) :
    ¬(p∣n ∧ p∣n+1) ∧ ¬(p∣n ∧ p∣n+2) ∧ ¬(p∣n+1 ∧ p∣n+2) := by
  constructor
  · intro ⟨h0,h1⟩
    have hh := Nat.dvd_sub h1 h0
    have he : n+1-n=1 := by omega
    rw [he,Nat.dvd_one] at hh
    omega
  · constructor
    · intro ⟨h0,h1⟩
      have hh := Nat.dvd_sub h1 h0
      have he : n+2-n=2 := by omega
      rw [he] at hh
      have := Nat.le_of_dvd (by decide : 0<2) hh
      omega
    · intro ⟨h0,h1⟩
      have hh := Nat.dvd_sub h1 h0
      have he : n+2-(n+1)=1 := by omega
      rw [he,Nat.dvd_one] at hh
      omega
def dividesIndicator (p n : ℕ) : ℕ := if p∣n then 1 else 0
theorem triangle_distinct_parity (n p : ℕ) (hp : p.Prime) (h : 2<p) :
    dividesIndicator p (F (L1 n))+dividesIndicator p (F (L2 n))+dividesIndicator p (F (L3 n))=
    2*(dividesIndicator p n+dividesIndicator p (n+1)+dividesIndicator p (n+2)) := by
  obtain ⟨h1,h2,h3⟩ := triangle_factorizations n
  obtain ⟨h01,h02,h12⟩ := triangle_roots_disjoint n p h
  simp only [dividesIndicator,h1,h2,h3,hp.dvd_mul,triangle_not_four p hp h,false_or]
  by_cases h0 : p∣n <;> by_cases h1 : p∣n+1 <;> by_cases h2 : p∣n+2 <;> simp_all
theorem triangle_multiplicity_parity (n p : ℕ) (hn : 0<n) (hp : p.Prime) (h : 2<p) :
    (F (L1 n)).factorization p+(F (L2 n)).factorization p+(F (L3 n)).factorization p =
    2*(n.factorization p+(n+1).factorization p+(n+2).factorization p) := by
  obtain ⟨h1,h2,h3⟩ := triangle_factorizations n
  rw [h1,h2,h3,Nat.factorization_mul (by positivity) (by positivity),
    Nat.factorization_mul (by positivity) (by positivity),
    Nat.factorization_mul (by positivity) (by positivity),
    Nat.factorization_mul (by positivity) (by positivity),
    Nat.factorization_mul (by positivity) (by positivity)]
  simp only [Finsupp.add_apply,Nat.factorization_eq_zero_of_not_dvd (triangle_not_four p hp h)]
  omega
theorem triangle_window_distinct (n : ℕ) (W : Finset ℕ) (hW : ∀ p∈W,p.Prime ∧ 2<p) :
    (∑ p∈W,dividesIndicator p (F (L1 n)))+
      (∑ p∈W,dividesIndicator p (F (L2 n)))+(∑ p∈W,dividesIndicator p (F (L3 n))) =
    2*(∑ p∈W, (dividesIndicator p n+dividesIndicator p (n+1)+dividesIndicator p (n+2))) := by
  rw [←Finset.sum_add_distrib,←Finset.sum_add_distrib]
  calc
    _ = ∑ p∈W, 2*(dividesIndicator p n+dividesIndicator p (n+1)+dividesIndicator p (n+2)) :=
      Finset.sum_congr rfl (fun p hp=>triangle_distinct_parity n p (hW p hp).1 (hW p hp).2)
    _ = _ := by rw [←Finset.mul_sum]
theorem triangle_window_multiplicity (n : ℕ) (hn : 0<n) (W : Finset ℕ) (hW : ∀ p∈W,p.Prime ∧ 2<p) :
    (∑ p∈W,(F (L1 n)).factorization p)+
      (∑ p∈W,(F (L2 n)).factorization p)+(∑ p∈W,(F (L3 n)).factorization p) =
    2*(∑ p∈W,(n.factorization p+(n+1).factorization p+(n+2).factorization p)) := by
  rw [←Finset.sum_add_distrib,←Finset.sum_add_distrib]
  calc
    _ = ∑ p∈W, 2*(n.factorization p+(n+1).factorization p+(n+2).factorization p) :=
      Finset.sum_congr rfl (fun p hp=>triangle_multiplicity_parity n p hn (hW p hp).1 (hW p hp).2)
    _ = _ := by rw [←Finset.mul_sum]

open Polynomial in
theorem irreducible_affine_stabilizer (p : Polynomial ℚ) (hp : Irreducible p) (hn : 1<p.natDegree)
    (a : Affine) (k : ℚ)
    (h : p.comp (C a.slope*X+C a.offset)=C k*p) : a=affId := by
  classical
  let P := p.map (Rat.castHom ℂ)
  have hP : P≠0 := map_ne_zero hp.ne_zero
  have hs : P.Separable := hp.separable.map
  have hd : P.natDegree=p.natDegree := natDegree_map _
  have hc : 1<P.roots.toFinset.card := by
    rw [Multiset.toFinset_card_of_nodup (nodup_roots hs),←(IsAlgClosed.splits P).natDegree_eq_card_roots,hd]
    exact hn
  obtain ⟨z,w,hz,hw,hne⟩ := Finset.one_lt_card_iff.mp hc
  have hroots : ∃ z w : ℂ, z≠w ∧ P.eval z=0 ∧ P.eval w=0 := by
    exact ⟨z,w,hne,(mem_roots hP).mp (Multiset.mem_toFinset.mp hz),
      (mem_roots hP).mp (Multiset.mem_toFinset.mp hw)⟩
  apply polynomial_affine_stabilizer P hP a hroots (k:ℂ)
  have hh := congrArg (Polynomial.map (Rat.castHom ℂ)) h
  simpa [P,Polynomial.map_comp,Polynomial.map_add,Polynomial.map_mul,Polynomial.map_C,Polynomial.map_X] using hh

def affInv (a : Affine) : Affine :=
  ⟨a.slope⁻¹,-a.offset/a.slope,inv_pos.mpr a.pos⟩
theorem comp_inv (a : Affine) : comp a (affInv a)=affId := by
  apply affLex_inj
  apply toLex.injective.eq_iff.mpr
  simp only [comp,affInv,affId,Prod.mk.injEq]
  constructor
  · exact mul_inv_cancel₀ a.pos.ne'
  · field_simp [a.pos.ne']
    ring
theorem inv_comp (a : Affine) : comp (affInv a) a=affId := by
  apply affLex_inj
  apply toLex.injective.eq_iff.mpr
  simp only [comp,affInv,affId,Prod.mk.injEq]
  constructor
  · exact inv_mul_cancel₀ a.pos.ne'
  · field_simp [a.pos.ne']
    ring
theorem comp_id (a : Affine) : comp a affId=a := by
  apply affLex_inj
  simp [affLex,comp,affId]
theorem id_comp (a : Affine) : comp affId a=a := by
  apply affLex_inj
  simp [affLex,comp,affId]
noncomputable def affinePoly (a : Affine) : Polynomial ℚ := Polynomial.C a.slope*Polynomial.X+Polynomial.C a.offset
theorem affinePoly_id : affinePoly affId=Polynomial.X := by simp [affinePoly,affId]
theorem affinePoly_comp (a b : Affine) :
    (affinePoly a).comp (affinePoly b)=affinePoly (comp a b) := by
  simp only [affinePoly,Polynomial.add_comp,Polynomial.mul_comp,Polynomial.C_comp,Polynomial.X_comp,comp]
  rw [mul_add,←mul_assoc,←Polynomial.C_mul,←Polynomial.C_mul,add_assoc,←Polynomial.C_add]
theorem irreducible_affine_unique (p : Polynomial ℚ) (hp : Irreducible p) (hn : 1<p.natDegree)
    (a b : Affine) (k : ℚ)
    (h : p.comp (affinePoly a)=Polynomial.C k*p.comp (affinePoly b)) : a=b := by
  have hh := congrArg (fun f : Polynomial ℚ => f.comp (affinePoly (affInv b))) h
  simp only [Polynomial.comp_assoc,Polynomial.mul_comp,Polynomial.C_comp,affinePoly_comp,
    comp_inv,affinePoly_id,Polynomial.comp_X] at hh
  have he := irreducible_affine_stabilizer p hp hn (comp a (affInv b)) k hh
  have hh' := congrArg (fun x => comp x b) he
  dsimp only at hh'
  rw [comp_assoc,inv_comp,comp_id,id_comp] at hh'
  exact hh'
end PolynomialWindows

#print axioms PolynomialWindows.extreme_unique
#print axioms PolynomialWindows.conv_extreme
#print axioms PolynomialWindows.conv_mask_extreme
#print axioms PolynomialWindows.conv_nonzero_mask
#print axioms PolynomialWindows.affLex_inj
#print axioms PolynomialWindows.aff_lt
#print axioms PolynomialWindows.comp_assoc
#print axioms PolynomialWindows.comp_left_strict
#print axioms PolynomialWindows.comp_right_strict
#print axioms PolynomialWindows.affine_distinct_mask
#print axioms PolynomialWindows.shift_distinct_mask
#print axioms PolynomialWindows.prime_witness
#print axioms PolynomialWindows.prime_coverage_of_gcd
#print axioms PolynomialWindows.conv_int_scale
#print axioms PolynomialWindows.conv_cast
#print axioms PolynomialWindows.weighted_nonzero_mask
#print axioms PolynomialWindows.weighted_gcd_mask
#print axioms PolynomialWindows.convolution_common_divisor
#print axioms PolynomialWindows.gcd_obstruction
#print axioms PolynomialWindows.shift_weighted_gcd_mask
#print axioms PolynomialWindows.affine_weighted_gcd_mask
#print axioms PolynomialWindows.affineEval_injective
#print axioms PolynomialWindows.affineEval_comp
#print axioms PolynomialWindows.affineEval_norm_diff
#print axioms PolynomialWindows.finite_affine_stabilizer
#print axioms PolynomialWindows.polynomial_affine_stabilizer
#print axioms PolynomialWindows.triangle_factorizations
#print axioms PolynomialWindows.triangle_not_four
#print axioms PolynomialWindows.triangle_roots_disjoint
#print axioms PolynomialWindows.triangle_distinct_parity
#print axioms PolynomialWindows.triangle_multiplicity_parity
#print axioms PolynomialWindows.triangle_window_distinct
#print axioms PolynomialWindows.triangle_window_multiplicity
#print axioms PolynomialWindows.irreducible_affine_stabilizer
#print axioms PolynomialWindows.comp_inv
#print axioms PolynomialWindows.inv_comp
#print axioms PolynomialWindows.comp_id
#print axioms PolynomialWindows.id_comp
#print axioms PolynomialWindows.affinePoly_id
#print axioms PolynomialWindows.affinePoly_comp
#print axioms PolynomialWindows.irreducible_affine_unique
