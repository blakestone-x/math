import Mathlib.Data.Nat.Factorial.Basic
import Mathlib.Data.Int.ModEq
import Mathlib.Data.Finset.Card
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Tactic

open scoped BigOperators
namespace FactorialConjugacy

def period (n : ℕ) : ℤ := n.factorial

theorem period_positive (n : ℕ) : 0 < period n := by unfold period; exact_mod_cast Nat.factorial_pos n

theorem period_dvd (a b : ℕ) (h : a ≤ b) : period a∣period b := by
  unfold period
  exact_mod_cast Nat.factorial_dvd_factorial h

theorem late_factorial_gcd (s n : ℕ) (hs : 0 < s) (hn : s ≤ n) :
    Nat.gcd n.factorial s=s := Nat.gcd_eq_right (Nat.dvd_factorial hs hn)

theorem positive_factorial_gt (k T : ℕ) : k  <  (k+T+2).factorial := by
  have h := Nat.dvd_factorial (show 0 < k+1 by omega) (show k+1 ≤ k+T+2 by omega)
  have hh := Nat.le_of_dvd (Nat.factorial_pos _) h
  omega

theorem small_period_divides_large (a b : ℕ) (L : ℤ)
    (ha : period a ≤ L) (hb : L < period b) :
    period a∣period b := by
  have h : a ≤ b := by
    by_contra! hn
    have hh : period b ≤ period a := by unfold period; exact_mod_cast (Nat.factorial_le hn.le)
    omega
  exact period_dvd a b h

theorem short_modEq_eq (m a b L : ℤ) (hm : L < m) (hL : 0 ≤ L)
    (hlo : -L ≤ b-a) (hhi : b-a ≤ L) (h : Int.ModEq m a b) :
    a=b := by
  have hmp : 0 < m := by omega
  have hf : (b-a).natAbs  <  m.natAbs := by
    have habs : |b-a|  <  |m| := by
      rw [abs_of_pos hmp]
      exact abs_lt.mpr ⟨by omega,by omega⟩
    simpa only [Int.abs_eq_natAbs,Int.ofNat_lt] using habs
  have hz := Int.eq_zero_of_dvd_of_natAbs_lt_natAbs h.dvd hf
  omega

theorem short_congruent_eq (m a b L : ℤ) (hm : 4*L < m) (hL : 0 ≤ L)
    (ha : -2*L ≤ a ∧ a ≤ 2*L) (hb : -2*L ≤ b ∧ b ≤ 2*L)
    (h : Int.ModEq m a b) : a=b :=
  short_modEq_eq m a b (4*L) hm (by omega) (by omega) (by omega) h

def Compatible (p : Option ℕ) (r a : ℤ) : Prop :=
  match p with
  | none => r=a
  | some n => Int.ModEq (period n) r a

def IsLarge (L : ℤ) (p : Option ℕ) : Prop :=
  ∀ n, p=some n → 4*L < period n

theorem compatible_self (p : Option ℕ) (a : ℤ) : Compatible p a a := by
  cases p  <;> simp [Compatible,Int.ModEq]

theorem large_pair (p q : Option ℕ) (L r a b : ℤ)
    (hL : 0 ≤ L) (hp : IsLarge L p) (hq : IsLarge L q)
    (ha : -2*L ≤ a ∧ a ≤ 2*L) (hb : -2*L ≤ b ∧ b ≤ 2*L)
    (hpa : Compatible p r a) (hqb : Compatible q r b) :
    a=b := by
  cases p with
  | none =>
    change r=a at hpa
    cases q with
    | none => exact hpa.symm.trans hqb
    | some q =>
      change Int.ModEq (period q) r b at hqb
      exact short_congruent_eq _ a b L (hq q rfl) hL ha hb (hpa ▸ hqb)
  | some p =>
    change Int.ModEq (period p) r a at hpa
    cases q with
    | none =>
      change r=b at hqb
      exact short_congruent_eq _ a b L (hp p rfl) hL ha hb (hqb ▸ hpa.symm)
    | some q =>
      change Int.ModEq (period q) r b at hqb
      rcases le_total p q with hle | hge
      · exact short_congruent_eq _ a b L (hp p rfl) hL ha hb (hpa.symm.trans (hqb.of_dvd (period_dvd p q hle)))
      · exact short_congruent_eq _ a b L (hq q rfl) hL ha hb ((hpa.of_dvd (period_dvd q p hge)).symm.trans hqb)

theorem small_modulus_transfer (p : Option ℕ) (L r a d b : ℤ) (s : ℕ)
    (hp : IsLarge L p) (hs : period s ≤ 4*L) (hd : d∣period s)
    (ha : Compatible p r a) :
    Int.ModEq d r b ↔ Int.ModEq d a b := by
  have hmod : Int.ModEq d r a := by
    cases p with
    | none => change r=a at ha; rw [ha]
    | some n =>
      change Int.ModEq (period n) r a at ha
      exact ha.of_dvd (hd.trans (small_period_divides_large s n (4*L) hs (hp n rfl)))
  exact ⟨fun h => hmod.symm.trans h,fun h => hmod.trans h⟩

theorem central_compatibility {I J : Type*} (p : I→Option ℕ) (a : I→ℤ)
    (s : J→ℕ) (d b : J→ℤ) (L : ℤ) (i₀ : I)
    (hL : 0 ≤ L) (hp : ∀ i, IsLarge L (p i))
    (ha : ∀ i, -2*L ≤ a i ∧ a i ≤ 2*L)
    (hs : ∀ j, period (s j) ≤ 4*L) (hd : ∀ j, d j∣period (s j)) :
    (∃ r : ℤ, (∀ i, Compatible (p i) r (a i)) ∧ (∀ j, Int.ModEq (d j) r (b j))) ↔
    (∀ i, a i=a i₀) ∧ (∀ j, Int.ModEq (d j) (a i₀) (b j)) := by
  constructor
  · rintro ⟨r,hr,hc⟩
    exact ⟨fun i => large_pair (p i) (p i₀) L r (a i) (a i₀) hL (hp i) (hp i₀)
      (ha i) (ha i₀) (hr i) (hr i₀),
      fun j => (small_modulus_transfer (p i₀) L r (a i₀) (d j) (b j) (s j)
      (hp i₀) (hs j) (hd j) (hr i₀)).mp (hc j)⟩
  · rintro ⟨hrep,hsmall⟩
    exact ⟨a i₀,fun i => by rw [hrep i]; exact compatible_self _ _,hsmall⟩

def supported (S : Finset ℤ) (f : ℤ→ℤ) : Prop := ∀ i, i∉S → f i=0

def bounded (S : Finset ℤ) (L : ℤ) : Prop := ∀ i∈S, -L ≤ i ∧ i ≤ L

def reduce (m : ℤ) (S : Finset ℤ) (f : ℤ→ℤ) (r z : ℤ) : ℤ :=
  ∑ i ∈ S, if Int.ModEq m (i+r) z then f i else 0

theorem reduce_congr_shift (m : ℤ) (S : Finset ℤ) (f : ℤ→ℤ) {r a z : ℤ}
    (h : Int.ModEq m r a) : reduce m S f r z=reduce m S f a z := by
  unfold reduce
  apply Finset.sum_congr rfl
  intro i hi
  have hh := h.add_left i
  have he : Int.ModEq m (i+r) z ↔ Int.ModEq m (i+a) z :=
    ⟨fun hz => hh.symm.trans hz,fun hz => hh.trans hz⟩
  simp only [he]

theorem reduce_at_single (m : ℤ) (S : Finset ℤ) (f : ℤ→ℤ) (L r i : ℤ)
    (hL : 0 ≤ L) (hm : 2*L < m) (hS : bounded S L) (hi : i∈S) :
    reduce m S f r (i+r)=f i := by
  unfold reduce
  rw [Finset.sum_eq_single i]
  · simp [Int.ModEq]
  · intro j hj hne
    have hn : ¬ Int.ModEq m (j+r) (i+r) := by
      intro hh
      have he := short_modEq_eq m (j+r) (i+r) (2*L) hm (by omega)
        (by have := hS j hj; have := hS i hi; omega)
        (by have := hS j hj; have := hS i hi; omega) hh
      exact hne (by omega)
    rw [if_neg hn]
  · intro hn; contradiction

theorem reduce_local_value (m : ℤ) (S : Finset ℤ) (f : ℤ→ℤ) (L r z : ℤ)
    (hL : 0 ≤ L) (hm : L < m) (hS : supported S f)
    (hnear : ∀ i∈S, -L ≤ z-(i+r) ∧ z-(i+r) ≤ L) :
    reduce m S f r z=f (z-r) := by
  unfold reduce
  rw [Finset.sum_eq_single (z-r)]
  · simp [Int.ModEq]
  · intro i hi hn
    have hh := hnear i hi
    have hne : ¬ Int.ModEq m (i+r) z := by
      intro hc
      have he := short_modEq_eq m (i+r) z L hm hL hh.1 hh.2 hc
      exact hn (by omega)
    rw [if_neg hne]
  · intro hi
    rw [hS _ hi]
    simp

theorem large_modular_match (m : ℤ) (S T : Finset ℤ) (f g : ℤ→ℤ) (L r : ℤ)
    (hL : 0 ≤ L) (hm : 4*L < m) (hS : bounded S L) (hT : bounded T L)
    (hf : supported S f) (hg : supported T g)
    (hne : ∃ i, f i ≠ 0)
    (hmatch : ∀ z, reduce m S f r z=reduce m T g 0 z) :
    ∃ a : ℤ, -2*L ≤ a ∧ a ≤ 2*L ∧ Int.ModEq m r a ∧
      ∀ i, f i=g (i+a) := by
  obtain ⟨i,hi⟩ := hne
  have hiS : i∈S := by by_contra hn; exact hi (hf i hn)
  have hred := reduce_at_single m S f L r i hL (by omega) hS hiS
  have hsum : reduce m T g 0 (i+r)  ≠  0 := by rw [← hmatch,hred]; exact hi
  unfold reduce at hsum
  obtain ⟨j,hj,hjn⟩ := Finset.exists_ne_zero_of_sum_ne_zero hsum
  have hjc : Int.ModEq m j (i+r) := by
    by_contra hn
    simp [hn] at hjn
  let a := j-i
  have hal : -2*L ≤ a := by have := hS i hiS; have := hT j hj; dsimp [a]; omega
  have hah : a ≤ 2*L := by have := hS i hiS; have := hT j hj; dsimp [a]; omega
  have hra : Int.ModEq m r a := by
    have hh := hjc.symm.sub_right i
    simpa [a] using hh
  have hmatch' (z : ℤ) : reduce m S f a z=reduce m T g 0 z := (reduce_congr_shift m S f hra).symm.trans (hmatch z)
  refine ⟨a,hal,hah,hra,?_⟩
  intro x
  by_cases hx : x∈S
  · have hxB := hS x hx
    have hfs := reduce_at_single m S f L a x hL (by omega) hS hx
    have hgt := reduce_local_value m T g (4*L) 0 (x+a) (by omega) hm hg (by
      intro y hy; have := hT y hy; omega)
    simpa using hfs.symm.trans ((hmatch' (x+a)).trans hgt)
  · by_cases hy : x+a∈T
    · have hyB := hT (x+a) hy
      have hgt := reduce_at_single m T g L 0 (x+a) hL (by omega) hT hy
      have hfs := reduce_local_value m S f (4*L) a (x+a) (by omega) hm hf (by
        intro y hy; have := hS y hy; omega)
      have hh := hfs.symm.trans ((hmatch' (x+a)).trans (by simpa using hgt))
      simpa using hh
    · rw [hf x hx,hg (x+a) hy]

theorem ordinary_shift_unique (S : Finset ℤ) (f g : ℤ→ℤ)
    (hf : supported S f) (hne : ∃ i, f i ≠ 0)
    {a b : ℤ} (ha : ∀ i, f i=g (i+a)) (hb : ∀ i, f i=g (i+b)) :
    a=b := by
  let T := S.filter fun i => f i ≠ 0
  have hT : T.Nonempty := by
    obtain ⟨i,hi⟩ := hne
    exact ⟨i,Finset.mem_filter.mpr ⟨by by_contra hn; exact hi (hf i hn),hi⟩⟩
  let i := T.max' hT
  have hi : i∈T := Finset.max'_mem _ _
  have hfi : f i ≠ 0 := (Finset.mem_filter.mp hi).2
  by_contra hn
  rcases lt_or_gt_of_ne hn with hlt | hgt
  · let j := i+b-a
    have he : f j=f i := by rw [ha j,hb i]; congr 1; dsimp [j]; omega
    have hj : j∈T := Finset.mem_filter.mpr ⟨by by_contra hn; exact hfi (he ▸ hf j hn),by rwa [he]⟩
    have hh := Finset.le_max' T j hj
    change j ≤ i at hh
    dsimp [j] at hh
    omega
  · let j := i+a-b
    have he : f j=f i := by rw [hb j,ha i]; congr 1; dsimp [j]; omega
    have hj : j∈T := Finset.mem_filter.mpr ⟨by by_contra hn; exact hfi (he ▸ hf j hn),by rwa [he]⟩
    have hh := Finset.le_max' T j hj
    change j ≤ i at hh
    dsimp [j] at hh
    omega

theorem reduce_support_independent (m : ℤ) (S T : Finset ℤ) (f : ℤ→ℤ) (r z : ℤ)
    (hS : supported S f) (hT : supported T f) :
    reduce m S f r z=reduce m T f r z := by
  unfold reduce
  calc
    _ = ∑ i ∈ S∪T, if Int.ModEq m (i+r) z then f i else 0 := by
      apply Finset.sum_subset (Finset.subset_union_left)
      intro i hi hn
      simp [hS i hn]
    _ = _ := by
      symm
      apply Finset.sum_subset (Finset.subset_union_right)
      intro i hi hn
      simp [hT i hn]

theorem shifted_reduction (m : ℤ) (S T : Finset ℤ) (f g : ℤ→ℤ) (a : ℤ)
    (hf : supported S f) (hg : supported T g)
    (hshift : ∀ i, f i=g (i+a)) (z : ℤ) :
    reduce m S f a z=reduce m T g 0 z := by
  let U := S.image (fun i => i+a)
  have hU : supported U g := by
    intro j hj
    have hi : j-a∉S := by
      intro hmem
      exact hj (Finset.mem_image.mpr ⟨j-a,hmem,by omega⟩)
    have he := hshift (j-a)
    rw [show j-a+a=j by omega,hf _ hi] at he
    exact he.symm
  calc
    _ = reduce m U g 0 z := by
      unfold reduce U
      rw [Finset.sum_image (by intro i hi j hj he; change i+a=j+a at he; omega)]
      simp only [add_zero,hshift]
    _ = _ := reduce_support_independent m U T g 0 z hU hg

theorem large_match_iff (m : ℤ) (S T : Finset ℤ) (f g : ℤ→ℤ) (L r : ℤ)
    (hL : 0 ≤ L) (hm : 4*L < m) (hS : bounded S L) (hT : bounded T L)
    (hf : supported S f) (hg : supported T g) (hne : ∃ i, f i ≠ 0) :
    (∀ z, reduce m S f r z=reduce m T g 0 z) ↔
    ∃ a : ℤ, -2*L ≤ a ∧ a ≤ 2*L ∧ Int.ModEq m r a ∧ ∀ i, f i=g (i+a) := by
  refine ⟨large_modular_match m S T f g L r hL hm hS hT hf hg hne,?_⟩
  rintro ⟨a,ha,hb,hmod,hshift⟩ z
  exact (reduce_congr_shift m S f hmod).trans (shifted_reduction m S T f g a hf hg hshift z)

def extremes (f : ℤ→ℤ) (p q : ℤ) : Prop :=
  f p ≠ 0 ∧ f q ≠ 0 ∧ ∀ i, f i ≠ 0 → p ≤ i ∧ i ≤ q

def wedgeAt (u w : ℤ→ℤ) (k i : ℤ) : ℤ :=
  u i*w (i+k)-w i*u (i+k)

theorem extreme_order (f : ℤ→ℤ) (p q : ℤ) (h : extremes f p q) : p ≤ q :=
  (h.2.2 p h.1).2

theorem extreme_outside_zero (f : ℤ→ℤ) (p q i : ℤ) (h : extremes f p q)
    (hi : i < p ∨ q < i) : f i=0 := by
  by_contra hn
  have hh := h.2.2 i hn
  omega

theorem extreme_gap_support (u w : ℤ→ℤ) (p q pu qu : ℤ)
    (hw : extremes w p q) (hu : extremes u pu qu) :
    let k := max (qu-p) (q-pu)
    supported {p,pu} (wedgeAt u w k) := by
  dsimp
  intro i hi
  have hn1 : i ≠ p := fun hh => hi (by simp [hh])
  have hn2 : i ≠ pu := fun hh => hi (by simp [hh])
  have hk1 : qu-p ≤ max (qu-p) (q-pu) := le_max_left _ _
  have hk2 : q-pu ≤ max (qu-p) (q-pu) := le_max_right _ _
  unfold wedgeAt
  have h1 : u i*w (i+max (qu-p) (q-pu))=0 := by
    by_contra hn
    have hu' := hu.2.2 i (fun hh => hn (by rw [hh,zero_mul]))
    have hw' := hw.2.2 _ (fun hh => hn (by rw [hh,mul_zero]))
    omega
  have h2 : w i*u (i+max (qu-p) (q-pu))=0 := by
    by_contra hn
    have hw' := hw.2.2 i (fun hh => hn (by rw [hh,zero_mul]))
    have hu' := hu.2.2 _ (fun hh => hn (by rw [hh,mul_zero]))
    omega
  rw [h1,h2,sub_zero]

theorem extreme_gap_nonzero (u w : ℤ→ℤ) (p q pu qu D : ℤ)
    (hw : extremes w p q) (hu : extremes u pu qu) (hD : 0 ≤ D)
    (hout : ∃ i, u i ≠ 0 ∧ (i < p-D ∨ q+D < i)) :
    let k := max (qu-p) (q-pu)
    D < k ∧ q-p < k ∧
      (∃ i∈({p,pu}:Finset ℤ), wedgeAt u w k i ≠ 0) := by
  obtain ⟨i,hi,hout⟩ := hout
  have huI := hu.2.2 i hi
  have hpq := extreme_order w p q hw
  let k := max (qu-p) (q-pu)
  have hk1 : qu-p ≤ k := le_max_left _ _
  have hk2 : q-pu ≤ k := le_max_right _ _
  have hkd : D < k := by omega
  have hwid : q-p < k := by omega
  refine ⟨hkd,hwid,?_⟩
  rcases le_total (qu-p) (q-pu) with hh | hh
  · have he : k=q-pu := max_eq_right hh
    have hpu : pu < p := by omega
    have hz := extreme_outside_zero w p q pu hw (Or.inl hpu)
    refine ⟨pu,by simp,?_⟩
    change wedgeAt u w k pu ≠ 0
    unfold wedgeAt
    rw [he,show pu+(q-pu)=q by omega,hz,zero_mul,sub_zero]
    exact mul_ne_zero hu.1 hw.2.1
  · have he : k=qu-p := max_eq_left hh
    have hqu : q < qu := by omega
    have hz := extreme_outside_zero w p q qu hw (Or.inr hqu)
    refine ⟨p,by simp,?_⟩
    change wedgeAt u w k p ≠ 0
    unfold wedgeAt
    rw [he,show p+(qu-p)=qu by omega,hz,mul_zero,zero_sub]
    exact neg_ne_zero.mpr (mul_ne_zero hw.1 hu.2.1)

theorem extreme_gap_mod_nonzero (u w : ℤ→ℤ) (p q pu qu D m : ℤ)
    (hw : extremes w p q) (hu : extremes u pu qu) (hD : 0 ≤ D)
    (hout : ∃ i, u i ≠ 0 ∧ (i < p-D ∨ q+D < i))
    (hm : max (qu-p) (q-pu) < m) :
    ∃ z, reduce m {p,pu} (wedgeAt u w (max (qu-p) (q-pu))) 0 z ≠ 0 := by
  let k := max (qu-p) (q-pu)
  obtain ⟨hk,hwid,i,hi,hn⟩ := extreme_gap_nonzero u w p q pu qu D hw hu hD hout
  have hpq := extreme_order w p q hw
  have hpuqu := extreme_order u pu qu hu
  have hk1 : qu-p ≤ k := le_max_left _ _
  have hk2 : q-pu ≤ k := le_max_right _ _
  have hdom : supported ({p,pu}:Finset ℤ) (wedgeAt u w k) := extreme_gap_support u w p q pu qu hw hu
  refine ⟨i,?_⟩
  rw [reduce_local_value m {p,pu} (wedgeAt u w k) k 0 i (by omega) hm hdom]
  · simpa using hn
  · intro j hj
    simp only [Finset.mem_insert,Finset.mem_singleton] at hi hj
    rcases hi with rfl | rfl  <;> rcases hj with rfl | rfl  <;> omega

theorem wedge_support_interval (u w : ℤ→ℤ) (p q pu qu D : ℤ)
    (hw : extremes w p q) (hu : extremes u pu qu) (hD : 0 ≤ D)
    (hvanish : ∀ k > D, (∀ i, wedgeAt u w k i=0) ∨
      ∃ m : ℤ, k < m ∧ ∃ S : Finset ℤ, supported S (wedgeAt u w k) ∧
        ∀ z, reduce m S (wedgeAt u w k) 0 z=0) :
    ∀ i, u i ≠ 0 → p-D ≤ i ∧ i ≤ q+D := by
  intro i hi
  by_contra! hn
  have hout : ∃ i, u i ≠ 0 ∧ (i < p-D ∨ q+D < i) := ⟨i,hi,by omega⟩
  let k := max (qu-p) (q-pu)
  obtain ⟨hk,hwid,j,hj,hjn⟩ := extreme_gap_nonzero u w p q pu qu D hw hu hD hout
  rcases hvanish k hk with hz | ⟨m,hm,S,hS,hzero⟩
  · exact hjn (hz j)
  · obtain ⟨z,hzn⟩ := extreme_gap_mod_nonzero u w p q pu qu D m hw hu hD hout hm
    exact hzn ((reduce_support_independent m {p,pu} S (wedgeAt u w k) 0 z
      (extreme_gap_support u w p q pu qu hw hu) hS).trans (hzero z))

theorem finite_support_extremes (f : ℤ→ℤ) (S : Finset ℤ) (hS : supported S f)
    (hn : ∃ i, f i ≠ 0) : ∃ p q, extremes f p q := by
  let T := S.filter fun i => f i ≠ 0
  have hT : T.Nonempty := by
    obtain ⟨i,hi⟩ := hn
    exact ⟨i,Finset.mem_filter.mpr ⟨by by_contra h; exact hi (hS _ h),hi⟩⟩
  let p := T.min' hT
  let q := T.max' hT
  have hp : p∈T := Finset.min'_mem _ _
  have hq : q∈T := Finset.max'_mem _ _
  refine ⟨p,q,(Finset.mem_filter.mp hp).2,(Finset.mem_filter.mp hq).2,?_⟩
  intro i hi
  have hm : i∈T := Finset.mem_filter.mpr ⟨by by_contra hn; exact hi (hS _ hn),hi⟩
  exact ⟨Finset.min'_le _ _ hm,Finset.le_max' _ _ hm⟩

def delayedPeriod (k : ℤ) (T : ℕ) : ℤ := period (k.toNat+T+2)

theorem delayedPeriod_gt (k : ℤ) (T : ℕ) (hk : 0 ≤ k) :
    k < delayedPeriod k T := by
  have h : (k.toNat : ℤ)=k := Int.toNat_of_nonneg hk
  unfold delayedPeriod period
  rw [← h]
  exact_mod_cast positive_factorial_gt k.toNat T

def vanishes_component (u w : ℤ→ℤ) (delay : ℤ→Option ℕ) (k : ℤ) : Prop :=
  match delay k with
  | none => ∀ i, wedgeAt u w k i=0
  | some T => ∃ S : Finset ℤ, supported S (wedgeAt u w k) ∧
      ∀ z, reduce (delayedPeriod k T) S (wedgeAt u w k) 0 z=0

theorem factorial_wedge_bound (u w : ℤ→ℤ) (p q D : ℤ)
    (hw : extremes w p q) (U : Finset ℤ) (hu : supported U u) (hD : 0 ≤ D)
    (delay : ℤ→Option ℕ)
    (hvanish : ∀ k > D, vanishes_component u w delay k) :
    ∀ i, u i ≠ 0 → p-D ≤ i ∧ i ≤ q+D := by
  intro i hi
  obtain ⟨pu,qu,he⟩ := finite_support_extremes u U hu ⟨i,hi⟩
  apply wedge_support_interval u w p q pu qu D hw he hD _ i hi
  intro k hk
  have hh := hvanish k hk
  unfold vanishes_component at hh
  cases ht : delay k with
  | none => rw [ht] at hh; exact Or.inl hh
  | some T => rw [ht] at hh; exact Or.inr ⟨delayedPeriod k T,delayedPeriod_gt k T (by omega),hh⟩

end FactorialConjugacy

#print axioms FactorialConjugacy.period_positive
#print axioms FactorialConjugacy.period_dvd
#print axioms FactorialConjugacy.late_factorial_gcd
#print axioms FactorialConjugacy.positive_factorial_gt
#print axioms FactorialConjugacy.small_period_divides_large
#print axioms FactorialConjugacy.short_modEq_eq
#print axioms FactorialConjugacy.short_congruent_eq
#print axioms FactorialConjugacy.compatible_self
#print axioms FactorialConjugacy.large_pair
#print axioms FactorialConjugacy.small_modulus_transfer
#print axioms FactorialConjugacy.central_compatibility
#print axioms FactorialConjugacy.reduce_congr_shift
#print axioms FactorialConjugacy.reduce_at_single
#print axioms FactorialConjugacy.reduce_local_value
#print axioms FactorialConjugacy.large_modular_match
#print axioms FactorialConjugacy.ordinary_shift_unique
#print axioms FactorialConjugacy.reduce_support_independent
#print axioms FactorialConjugacy.shifted_reduction
#print axioms FactorialConjugacy.large_match_iff
#print axioms FactorialConjugacy.extreme_order
#print axioms FactorialConjugacy.extreme_outside_zero
#print axioms FactorialConjugacy.extreme_gap_support
#print axioms FactorialConjugacy.extreme_gap_nonzero
#print axioms FactorialConjugacy.extreme_gap_mod_nonzero
#print axioms FactorialConjugacy.wedge_support_interval
#print axioms FactorialConjugacy.finite_support_extremes
#print axioms FactorialConjugacy.delayedPeriod_gt
#print axioms FactorialConjugacy.factorial_wedge_bound
