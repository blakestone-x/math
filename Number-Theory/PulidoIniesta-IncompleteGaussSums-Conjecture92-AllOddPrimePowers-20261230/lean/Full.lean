import Mathlib.RingTheory.Int.Basic
import Mathlib.RingTheory.Polynomial.Cyclotomic.Roots
import Mathlib.RingTheory.PrincipalIdealDomain
import Mathlib.Tactic
namespace PulidoIntervals
open Finset

noncomputable def interval (K L : ℤ) : Finset ℤ := Icc K (K+L-1)

def oddSign (k : ℤ) : ℤ := if k%2=0 then 1 else -1

theorem sign_nonzero (k : ℤ) : oddSign k ≠ 0 := by
  unfold oddSign
  split <;> decide

theorem sign_flip (k : ℤ) : oddSign (k+1) = -oddSign k := by
  unfold oddSign
  split <;> split <;> omega

theorem sign_opposite_odd (x y : ℤ) (h : oddSign y = -oddSign x) : (x+y)%2=1 := by
  unfold oddSign at h
  split at h <;> split at h <;> omega

theorem sign_odd_shift (x w : ℤ) (hw : w%2=1) : oddSign (x+w) = -oddSign x := by
  unfold oddSign
  split <;> split <;> omega

theorem odd_multiple_unique (w A B : ℤ) (hw : 0<w) (hwo : w%2=1)
    (ha : w∣A) (hb : w∣B) (hao : A%2=1) (hbo : B%2=1)
    (hlo : -2*w < A-B) (hhi : A-B < 2*w) : A=B := by
  obtain ⟨a,rfl⟩ := ha
  obtain ⟨b,rfl⟩ := hb
  rw [Int.mul_emod, hwo,one_mul,Int.emod_emod] at hao hbo
  have he : a=b := by
    by_contra hn
    rcases lt_or_gt_of_ne hn with h|h
    · have h2 : a+2≤b := by omega
      have hh := mul_le_mul_of_nonneg_left h2 hw.le
      nlinarith
    · have h2 : b+2≤a := by omega
      have hh := mul_le_mul_of_nonneg_left h2 hw.le
      nlinarith
  rw [he]

theorem not_two_nonunits (p x : ℤ) (hp : 2≤p) (h : p∣x) : ¬ p∣x+1 := by
  intro hh
  have h1 : p∣1 := by simpa using dvd_sub hh h
  obtain ⟨z,hz⟩ := h1
  have hp0 : 0<p := by omega
  rcases lt_trichotomy z 0 with hn|he|hpos
  · have hmul := mul_neg_of_pos_of_neg hp0 hn
    omega
  · simp [he] at hz
  · have hle : 1≤z := by omega
    have hmul := mul_le_mul_of_nonneg_left hle hp0.le
    nlinarith

theorem not_two_nonunits_back (p x : ℤ) (hp : 2≤p) (h : p∣x) : ¬ p∣x-1 := by
  intro hh
  apply not_two_nonunits p (x-1) hp hh
  simpa using h

theorem short_interval_rigidity (p w K L : ℤ) (hp : 2≤p) (hw : 0<w) (hwo : w%2=1)
    (hL : 2≤L) (hLw : L≤w) (hLe : L%2=0)
    (hpair : ∀ x ∈ interval K L, ¬p∣x →
      ∃ y ∈ interval K L, ¬p∣y ∧ w∣x+y ∧ (x+y)%2=1) :
    w ∣ 2*K+L-1 := by
  let lo := if p∣K then K+1 else K
  let hi := if p∣K+L-1 then K+L-2 else K+L-1
  have hlo : lo∈interval K L ∧ ¬p∣lo := by
    by_cases h : p∣K
    · simp [lo,h,interval,not_two_nonunits p K hp h]
      omega
    · simp [lo,h,interval]
      omega
  have hhi : hi∈interval K L ∧ ¬p∣hi := by
    by_cases h : p∣K+L-1
    · have hh := not_two_nonunits_back p (K+L-1) hp h
      have he : K+L-1-1=K+L-2 := by omega
      rw [he] at hh
      simp [hi,h,interval,hh]
      omega
    · simp [hi,h,interval]
      omega
  have hmin : ∀ x∈interval K L, ¬p∣x → lo≤x := by
    intro x hx hu
    rw [interval,mem_Icc] at hx
    unfold lo
    split
    · rename_i h
      by_contra! hn
      have he : x=K := by omega
      exact hu (he.symm ▸ h)
    · exact hx.1
  have hmax : ∀ x∈interval K L, ¬p∣x → x≤hi := by
    intro x hx hu
    rw [interval,mem_Icc] at hx
    unfold hi
    split
    · rename_i h
      by_contra! hn
      have he : x=K+L-1 := by omega
      exact hu (he.symm ▸ h)
    · exact hx.2
  obtain ⟨y,hy,hyu,hyw,hyo⟩ := hpair lo hlo.1 hlo.2
  obtain ⟨z,hz,hzu,hzw,hzo⟩ := hpair hi hhi.1 hhi.2
  have hs : lo+y=hi+z := by
    apply odd_multiple_unique w _ _ hw hwo hyw hzw hyo hzo
    · simp [interval] at hlo hhi hy hz
      omega
    · simp [interval] at hlo hhi hy hz
      omega
  have h_y := hmax y hy hyu
  have h_z := hmin z hz hzu
  have h1 : y=hi := by omega
  have h2 : z=lo := by omega
  rw [h1] at hyw hyo
  have he : lo+hi=2*K+L-1 := by
    by_cases h1 : p∣K <;> by_cases h2 : p∣K+L-1 <;> simp [lo,hi,h1,h2] at hyo ⊢ <;> omega
  exact he ▸ hyw

theorem unit_square_roots (p a x y : ℤ) (hp : Prime p) (h2 : ¬p∣(2:ℤ))
    (ha : ¬p∣a) (hx : ¬p∣x) (e : ℕ)
    (h : p^e ∣ a*(x^2-y^2)) :
    p^e∣x-y ∨ p^e∣x+y := by
  have hca := ((hp.coprime_iff_not_dvd).mpr ha).pow_left (m := e)
  have hdiff := hca.dvd_of_dvd_mul_left h
  have hd : p^e∣(x-y)*(x+y) := by convert hdiff using 1; ring
  by_cases he : p∣x-y
  · have hn : ¬p∣x+y := by
      intro hh
      have hm : p∣2*x := by convert dvd_add he hh using 1; ring
      exact (hp.dvd_mul.mp hm).elim h2 hx
    exact Or.inl (((hp.coprime_iff_not_dvd).mpr hn).pow_left (m := e) |>.dvd_of_dvd_mul_right hd)
  · exact Or.inr (((hp.coprime_iff_not_dvd).mpr he).pow_left (m := e) |>.dvd_of_dvd_mul_left hd)

theorem same_residue_short (w K L x y : ℤ) (hw : 0<w) (hLw : L≤w)
    (hx : x∈interval K L) (hy : y∈interval K L) (h : w∣x-y) : x=y := by
  obtain ⟨z,hz⟩ := h
  simp only [interval,mem_Icc] at hx hy
  by_contra hn
  have hne : z≠0 := by intro he; simp [he] at hz; omega
  rcases lt_or_gt_of_ne hne with hzneg|hzpos
  · have hh : z≤-1 := by omega
    have hmul := mul_le_mul_of_nonneg_left hh hw.le
    nlinarith
  · have hh : 1≤z := by omega
    have hmul := mul_le_mul_of_nonneg_left hh hw.le
    nlinarith

noncomputable def squareCoeff (w a K L x : ℤ) : ℤ :=
  ∑ y ∈ (interval K L).filter (fun y => w∣a*(x^2-y^2)), oddSign y

theorem zero_sum_opposite {A : Type*} [DecidableEq A] (S : Finset A) (f : A → ℤ) (x : A)
    (hx : x∈S) (hs : ∑ y∈S, f y=0) (hf : ∀ y∈S, f y=1 ∨ f y=-1) :
    ∃ y∈S, f y = -f x := by
  by_contra! hn
  have he (y : A) (hy : y∈S) : f y=f x := by
    rcases hf y hy with h1|h1 <;> rcases hf x hx with h2|h2
    · omega
    · exact (hn y hy (by omega)).elim
    · exact (hn y hy (by omega)).elim
    · omega
  have hh : ∑ y∈S, f y = ∑ _y∈S, f x := Finset.sum_congr rfl he
  rw [hh,Finset.sum_const,nsmul_eq_mul] at hs
  have hp : 0 < S.card := card_pos.mpr ⟨x,hx⟩
  rcases hf x hx with h|h <;> rw [h] at hs <;> omega

theorem square_coeff_partner (p a K L x : ℤ) (e : ℕ)
    (hp : Prime p) (h2 : ¬p∣(2:ℤ)) (ha : ¬p∣a) (he : 0<e)
    (hw : 0<p^e) (hLw : L≤p^e)
    (hx : x∈interval K L) (hu : ¬p∣x)
    (hc : squareCoeff (p^e) a K L x = 0) :
    ∃ y∈interval K L, ¬p∣y ∧ p^e∣x+y ∧ (x+y)%2=1 := by
  let S := (interval K L).filter (fun y => p^e∣a*(x^2-y^2))
  have hxs : x∈S := by simp [S,hx]
  obtain ⟨y,hy,hsign⟩ := zero_sum_opposite S oddSign x hxs hc
    (fun _ _ => by unfold oddSign; split <;> simp)
  have hy' := mem_filter.mp hy
  have ho := sign_opposite_odd x y hsign
  rcases unit_square_roots p a x y hp h2 ha hu e hy'.2 with hneg|hpos
  · have heq := same_residue_short (p^e) K L x y hw hLw hx hy'.1 hneg
    rw [heq] at ho
    omega
  · refine ⟨y,hy'.1,?_,hpos,ho⟩
    intro hpy
    have hpd : p∣p^e := dvd_pow_self _ he.ne'
    have hxy : p∣x+y := hpd.trans hpos
    exact hu (by simpa using dvd_sub hxy hpy)

theorem short_prime_power_coeff_rigidity (p a K L : ℤ) (e : ℕ)
    (hp : Prime p) (hp2 : 3≤p) (h2 : ¬p∣(2:ℤ)) (ha : ¬p∣a) (he : 0<e)
    (hw : 0<p^e) (hwo : (p^e)%2=1) (hL : 2≤L) (hLw : L≤p^e)
    (hLe : L%2=0) (hc : ∀ x∈interval K L, squareCoeff (p^e) a K L x=0) :
    p^e∣2*K+L-1 := by
  apply short_interval_rigidity p (p^e) K L (by omega) hw hwo hL hLw hLe
  intro x hx hu
  exact square_coeff_partner p a K L x e hp h2 ha he hw hLw hx hu (hc x hx)


theorem interval_append (K : ℤ) (n : ℕ) :
    interval K ((n+1 : ℕ) : ℤ) = insert (K+(n:ℤ)) (interval K (n:ℤ)) := by
  ext x
  simp [interval]
  omega

theorem interval_sign_sum (K : ℤ) (n : ℕ) :
    ∑ x∈interval K (n:ℤ), oddSign x = if n%2=0 then 0 else oddSign K := by
  induction n with
  | zero =>
    have he : interval K 0=∅ := by ext x; simp [interval]
    simp [he]
  | succ n ih =>
    rw [interval_append,sum_insert]
    · rw [ih]
      have hsign (n : ℕ) : oddSign (K+(n:ℤ)) =
          if n%2=0 then oddSign K else -oddSign K := by
        unfold oddSign
        split <;> split <;> split <;> omega
      rw [hsign]
      split <;> split <;> omega
    · simp [interval]

theorem interval_sign_abs (K L : ℤ) :
    |∑ x∈interval K L, oddSign x| ≤ 1 := by
  by_cases h : 0≤L
  · have he : ((L.toNat:ℕ) : ℤ)=L := Int.toNat_of_nonneg h
    rw [← he,interval_sign_sum]
    unfold oddSign
    split <;> simp
    split <;> decide
  · have he : interval K L=∅ := by ext x; simp [interval]; omega
    simp [he]

theorem odd_progression_sign (r d t : ℤ) (hd : d%2=1) :
    oddSign (r+d*t) = oddSign (r+t) := by
  have h : (r+d*t)%2=(r+t)%2 := by
    calc (r+d*t)%2 = (r%2+(d*t)%2)%2 := Int.add_emod _ _ _
         _ = (r%2+t%2)%2 := by rw [Int.mul_emod,hd,one_mul,Int.emod_emod]
         _ = (r+t)%2 := (Int.add_emod _ _ _).symm
  simp [oddSign,h]

theorem affine_interval_shift (A B r : ℤ) :
    ((Icc A B : Finset ℤ).image (fun t => r+t))=Icc (r+A) (r+B) := by
  ext z
  simp only [mem_image,mem_Icc]
  constructor
  · rintro ⟨t,⟨ht1,ht2⟩,rfl⟩
    omega
  · intro h
    exact ⟨z-r,by omega,by omega⟩

theorem progression_interval_abs (K L r d : ℤ) (hd : 0<d) (hodd : d%2=1) :
    |∑ x ∈ (interval K L).filter (fun x => d∣x-r), oddSign x|≤1 := by
  let A := -((r-K)/d)
  let B := (K+L-1-r)/d
  have he : ((Icc A B : Finset ℤ).image (fun t => r+d*t)) =
      (interval K L).filter (fun x => d∣x-r) := by
    ext x
    simp only [mem_image,mem_filter,interval,mem_Icc]
    constructor
    · rintro ⟨t,⟨hA,hB⟩,rfl⟩
      have h1 : K-r≤d*t := by
        have h := (Int.le_ediv_iff_mul_le hd).mp (show -t≤(r-K)/d by omega)
        nlinarith
      have h2 : d*t≤K+L-1-r := by have h := (Int.le_ediv_iff_mul_le hd).mp hB; nlinarith
      exact ⟨⟨by omega,by omega⟩,⟨t,by ring⟩⟩
    · rintro ⟨⟨hK,hL⟩,t,ht⟩
      refine ⟨t,⟨?_,?_⟩,by omega⟩
      · have hh : -t≤(r-K)/d := (Int.le_ediv_iff_mul_le hd).mpr (by nlinarith)
        omega
      · exact (Int.le_ediv_iff_mul_le hd).mpr (by nlinarith)
  rw [← he,Finset.sum_image]
  · have hs : ∑ t∈Icc A B, oddSign (r+d*t) = ∑ t∈Icc A B, oddSign (r+t) :=
      Finset.sum_congr rfl (fun t _ => odd_progression_sign r d t hodd)
    rw [hs,← Finset.sum_image,affine_interval_shift]
    · have h := interval_sign_abs (r+A) (B-A+1)
      have hI : interval (r+A) (B-A+1) = Icc (r+A) (r+B) := by
        unfold interval
        congr 1; omega
      simpa only [hI] using h
    · intro x _ y _ h
      omega
  · intro x _ y _ h
    exact mul_left_cancel₀ hd.ne' (by linarith : d*x=d*y)


theorem cancel_common_square (p : ℤ) (hp : p ≠ 0) (u v : ℤ) (h : ℕ) :
    p^(h+2) ∣ (p*u)^2-(p*v)^2 ↔ p^h ∣ u^2-v^2 := by
  rw [show (p*u)^2-(p*v)^2 = p^2*(u^2-v^2) by ring,pow_add,mul_comm (p^h)]
  exact mul_dvd_mul_iff_left (pow_ne_zero _ hp)

theorem unit_mod_pow_cancel (p a z : ℤ) (hp : Prime p) (ha : ¬p∣a) (h : ℕ) :
    p^h∣a*z ↔ p^h∣z := by
  refine ⟨?_,fun h => dvd_mul_of_dvd_right h a⟩
  intro hz
  exact (((hp.coprime_iff_not_dvd).mpr ha).pow_left (m := h)).dvd_of_dvd_mul_left hz

theorem square_zero_pow (p : ℤ) (hp : Prime p) (y : ℤ) (k : ℕ) :
    p^(2*k)∣y^2 ↔ p^k∣y := by
  induction k generalizing y with
  | zero => simp
  | succ k ih =>
    constructor
    · intro h
      have hpdy : p∣y := by
        have hh : p∣y^2 := (dvd_pow_self p (by omega : 2*(k+1)≠0)).trans h
        rw [pow_two] at hh
        exact (hp.dvd_mul.mp hh).elim id id
      obtain ⟨z,rfl⟩ := hpdy
      have h' : p^(2*k)∣z^2 := by
        have hh : p^(2*k+2)∣(p*z)^2-(p*0)^2 := by simpa [show 2*(k+1)=2*k+2 by omega] using h
        have hh' := (cancel_common_square p hp.ne_zero z 0 (2*k)).mp hh
        simpa using hh'
      have hz := ih z |>.mp h'
      rw [pow_succ,mul_comm (p^k)]
      exact mul_dvd_mul_left p hz
    · intro h
      rw [show 2*(k+1)= (k+1)*2 by omega,pow_mul]
      exact pow_dvd_pow_of_dvd h _

theorem square_zero_odd_pow (p : ℤ) (hp : Prime p) (y : ℤ) (k : ℕ) :
    p^(2*k+1)∣y^2 ↔ p^(k+1)∣y := by
  induction k generalizing y with
  | zero =>
    norm_num only [Nat.mul_zero,zero_add,pow_one]
    rw [pow_two]
    exact ⟨fun h => (hp.dvd_mul.mp h).elim id id,fun h => dvd_mul_of_dvd_left h _⟩
  | succ k ih =>
    constructor
    · intro h
      have hpdy : p∣y := by
        have hh : p∣y^2 := (dvd_pow_self p (by omega : 2*(k+1)+1≠0)).trans h
        rw [pow_two] at hh
        exact (hp.dvd_mul.mp hh).elim id id
      obtain ⟨z,rfl⟩ := hpdy
      have hh : p^(2*k+1+2)∣(p*z)^2-(p*0)^2 := by simpa [show 2*(k+1)+1=2*k+1+2 by omega] using h
      have h' : p^(2*k+1)∣z^2 := by simpa using (cancel_common_square p hp.ne_zero z 0 (2*k+1)).mp hh
      have hz := (ih z).mp h'
      rw [pow_succ,mul_comm (p^(k+1))]
      exact mul_dvd_mul_left p hz
    · intro h
      have hh := pow_dvd_pow_of_dvd h 2
      rw [← pow_mul] at hh
      exact (pow_dvd_pow p (by omega)).trans hh

theorem square_zero_general (p : ℤ) (hp : Prime p) (y : ℤ) (h : ℕ) :
    p^h∣y^2 ↔ p^((h+1)/2)∣y := by
  by_cases he : h%2=0
  · have hh : h=2*(h/2) := by omega
    have h1 : (h+1)/2=h/2 := by omega
    rw [h1]
    conv_lhs => rw [hh]
    exact square_zero_pow p hp y _
  · have hh : h=2*(h/2)+1 := by omega
    have h1 : (h+1)/2=h/2+1 := by omega
    rw [h1]
    conv_lhs => rw [hh]
    exact square_zero_odd_pow p hp y _

theorem square_factor_lift (p : ℤ) (hp : Prime p) (u : ℤ) (hu : ¬p∣u)
    (b k : ℕ) (hk : 0<k) (y : ℤ)
    (h : p^(2*b+k)∣(p^b*u)^2-y^2) :
    ∃ v : ℤ, y=p^b*v ∧ ¬p∣v ∧ p^k∣u^2-v^2 := by
  induction b generalizing y with
  | zero =>
    simp only [Nat.mul_zero,zero_add,pow_zero,one_mul] at h ⊢
    have hv : ¬p∣y := by
      intro hy
      have hh : p∣u^2-y^2 := (dvd_pow_self p hk.ne').trans h
      have hsq : p∣u^2 := by
        have hyy := dvd_mul_of_dvd_left hy y
        rw [← pow_two] at hyy
        convert dvd_add hh hyy using 1; ring
      rw [pow_two] at hsq
      exact (hp.dvd_mul.mp hsq).elim hu hu
    exact ⟨y,rfl,hv,h⟩
  | succ b ih =>
    have hh : p∣(p^(b+1)*u)^2-y^2 := (dvd_pow_self p (by omega : 2*(b+1)+k≠0)).trans h
    have hsq : p∣(p^(b+1)*u)^2 := by
      rw [pow_two]
      exact dvd_mul_of_dvd_left (dvd_mul_of_dvd_left (dvd_pow_self p (by omega : b+1≠0)) u) _
    have hy : p∣y := by
      have hyy : p∣y^2 := by convert dvd_sub hsq hh using 1; ring
      rw [pow_two] at hyy
      exact (hp.dvd_mul.mp hyy).elim id id
    obtain ⟨z,rfl⟩ := hy
    have ht : p^(2*b+k+2)∣(p*(p^b*u))^2-(p*z)^2 := by
      rw [show 2*b+k+2=2*(b+1)+k by omega]
      convert h using 1
      rw [pow_succ]; ring
    obtain ⟨v,hv,hn,hd⟩ := ih z ((cancel_common_square p hp.ne_zero _ _ _).mp ht)
    refine ⟨v,?_,hn,hd⟩
    rw [hv,pow_succ]
    ring

theorem square_nonzero_progression (p : ℤ) (hp : Prime p) (h2 : ¬p∣(2:ℤ))
    (u : ℤ) (hu : ¬p∣u) (b k : ℕ) (hk : 0<k) (y : ℤ) :
    p^(2*b+k)∣(p^b*u)^2-y^2 ↔
      p^(b+k)∣y-p^b*u ∨ p^(b+k)∣y+p^b*u := by
  constructor
  · intro h
    obtain ⟨v,rfl,hv,hd⟩ := square_factor_lift p hp u hu b k hk y h
    rcases unit_square_roots p 1 u v hp h2 hp.not_dvd_one hu k (by simpa using hd) with h1|h2
    · left
      rw [pow_add,← mul_sub]
      exact mul_dvd_mul_left _ (by convert dvd_neg.mpr h1 using 1; ring)
    · right
      rw [pow_add,← mul_add]
      exact mul_dvd_mul_left _ (by simpa [add_comm] using h2)
  · intro h
    have hy : p^b∣y := by
      rcases h with h|h
      · have hh := (pow_dvd_pow p (show b≤b+k by omega)).trans h
        convert dvd_add hh (dvd_mul_right (p^b) u) using 1; ring
      · have hh := (pow_dvd_pow p (show b≤b+k by omega)).trans h
        convert dvd_sub hh (dvd_mul_right (p^b) u) using 1; ring
    have hx : p^b∣p^b*u := dvd_mul_right _ _
    have hm : p^(2*b+k)∣(y-p^b*u)*(y+p^b*u) := by
      rcases h with h|h
      · have hh := mul_dvd_mul h (dvd_add hy hx)
        rw [← pow_add,show b+k+b=2*b+k by omega] at hh
        exact hh
      · have hh := mul_dvd_mul (dvd_sub hy hx) h
        rw [← pow_add,show b+(b+k)=2*b+k by omega] at hh
        exact hh
    convert dvd_neg.mpr hm using 1
    ring


theorem bounded_factor (p x : ℤ) (n : ℕ) :
    p^n∣x ∨ ∃ b<n, ∃ u : ℤ, x=p^b*u ∧ ¬p∣u := by
  induction n generalizing x with
  | zero => simp
  | succ n ih =>
    by_cases h : p∣x
    · obtain ⟨y,rfl⟩ := h
      rcases ih y with h|⟨b,hb,u,rfl,hu⟩
      · left
        rw [pow_succ,mul_comm (p^n)]
        exact mul_dvd_mul_left p h
      · right
        refine ⟨b+1,by omega,u,?_,hu⟩
        rw [pow_succ]
        ring
    · right
      exact ⟨0,by omega,x,by simp,h⟩

theorem two_progressions_disjoint (p : ℤ) (hp : Prime p) (h2 : ¬p∣(2:ℤ))
    (u : ℤ) (hu : ¬p∣u) (b k : ℕ) (hk : 0<k) (y : ℤ) :
    ¬ (p^(b+k)∣y-p^b*u ∧ p^(b+k)∣y+p^b*u) := by
  rintro ⟨h1,h2'⟩
  have hh : p^(b+k)∣p^b*(2*u) := by convert dvd_sub h2' h1 using 1; ring
  rw [pow_add,mul_dvd_mul_iff_left (pow_ne_zero _ hp.ne_zero)] at hh
  have he : p∣2*u := (dvd_pow_self p hk.ne').trans hh
  exact (hp.dvd_mul.mp he).elim h2 hu

theorem power_odd (p : ℤ) (ho : p%2=1) (k : ℕ) : (p^k)%2=1 := by
  induction k with
  | zero => simp
  | succ k ih =>
    rw [pow_succ,Int.mul_emod,ih,ho]
    decide

theorem square_coeff_bound (p a K L x : ℤ) (h : ℕ)
    (hp : Prime p) (hp0 : 0<p) (hpo : p%2=1) (h2 : ¬p∣(2:ℤ)) (ha : ¬p∣a) :
    |squareCoeff (p^h) a K L x|≤2 := by
  rcases bounded_factor p x ((h+1)/2) with hx|⟨b,hb,u,hx,hu⟩
  · have he := (square_zero_general p hp x h).mpr hx
    have hf : (interval K L).filter (fun y => p^h∣a*(x^2-y^2)) =
        (interval K L).filter (fun y => p^((h+1)/2)∣y) := by
      ext y
      simp only [mem_filter,unit_mod_pow_cancel p a _ hp ha h]
      constructor
      · rintro ⟨hy,hd⟩
        refine ⟨hy,(square_zero_general p hp y h).mp ?_⟩
        convert dvd_sub he hd using 1; ring
      · rintro ⟨hy,hd⟩
        exact ⟨hy,dvd_sub he ((square_zero_general p hp y h).mpr hd)⟩
    unfold squareCoeff
    rw [hf]
    have hh := progression_interval_abs K L 0 (p^((h+1)/2)) (pow_pos hp0 _) (power_odd p hpo _)
    simp at hh
    omega
  · let k := h-2*b
    have hk : 0<k := by unfold k; omega
    have he : h=2*b+k := by unfold k; omega
    let A := (interval K L).filter (fun y => p^(b+k)∣y-x)
    let B := (interval K L).filter (fun y => p^(b+k)∣y+x)
    have hf : (interval K L).filter (fun y => p^h∣a*(x^2-y^2)) = A∪B := by
      ext y
      simp only [mem_filter,mem_union,A,B,unit_mod_pow_cancel p a _ hp ha h]
      rw [he,hx,square_nonzero_progression p hp h2 u hu b k hk y]
      constructor
      · rintro ⟨hy,hd|hd⟩
        · exact Or.inl ⟨hy,hd⟩
        · exact Or.inr ⟨hy,hd⟩
      · rintro (⟨hy,hd⟩|⟨hy,hd⟩)
        · exact ⟨hy,Or.inl hd⟩
        · exact ⟨hy,Or.inr hd⟩
    have hd : Disjoint A B := by
      apply Finset.disjoint_left.mpr
      intro y hy hz
      apply two_progressions_disjoint p hp h2 u hu b k hk y
      rw [← hx]
      exact ⟨(mem_filter.mp hy).2,(mem_filter.mp hz).2⟩
    unfold squareCoeff
    rw [hf,sum_union hd]
    have hA := progression_interval_abs K L x (p^(b+k)) (pow_pos hp0 _) (power_odd p hpo _)
    have hB := progression_interval_abs K L (-x) (p^(b+k)) (pow_pos hp0 _) (power_odd p hpo _)
    have hA' : |∑ y∈A, oddSign y|≤1 := hA
    have hB' : |∑ y∈B, oddSign y|≤1 := by simpa [B,sub_neg_eq_add] using hB
    exact (abs_add_le _ _).trans (by omega)

noncomputable def coeff (w a K L r : ℤ) : ℤ :=
  ∑ k∈(interval K L).filter (fun k => w∣a*k^2-r), oddSign k

theorem coeff_prime_power_bound (p a K L r : ℤ) (h : ℕ)
    (hp : Prime p) (hp0 : 0<p) (hpo : p%2=1) (h2 : ¬p∣(2:ℤ)) (ha : ¬p∣a) :
    |coeff (p^h) a K L r|≤2 := by
  classical
  let S := (interval K L).filter (fun k => p^h∣a*k^2-r)
  by_cases hn : S.Nonempty
  · obtain ⟨x,hx⟩ := hn
    have hx' := (mem_filter.mp hx).2
    have he : S = (interval K L).filter (fun y => p^h∣a*(x^2-y^2)) := by
      ext y
      simp only [S,mem_filter]
      constructor
      · rintro ⟨hy,hd⟩
        refine ⟨hy,?_⟩
        convert dvd_sub hx' hd using 1; ring
      · rintro ⟨hy,hd⟩
        refine ⟨hy,?_⟩
        convert dvd_sub hx' hd using 1; ring
    change |∑ x∈S,oddSign x|≤2
    rw [he]
    exact square_coeff_bound p a K L x h hp hp0 hpo h2 ha
  · have he : S=∅ := not_nonempty_iff_eq_empty.mp hn
    change |∑ x∈S,oddSign x|≤2
    simp [he]


theorem residue_block_unique (p : ℕ) (hp : 0<p) (w z : ℤ) (hw : w≠0)
    (h : w∣z) : ∃! j : Fin p, (p:ℤ)*w∣z-(j.val:ℤ)*w := by
  obtain ⟨q,rfl⟩ := h
  let j : Fin p := ⟨(q%(p:ℤ)).toNat,by
    have h1 := Int.emod_nonneg q (by omega : (p:ℤ)≠0)
    have h2 := Int.emod_lt_of_pos q (by omega : (0:ℤ)<p)
    omega⟩
  have hj : (j.val:ℤ)=q%(p:ℤ) := Int.toNat_of_nonneg (Int.emod_nonneg _ (by omega))
  have hq : (p:ℤ)∣q-(j.val:ℤ) := by
    rw [hj]
    exact ⟨q/(p:ℤ),by have h := Int.emod_add_mul_ediv q (p:ℤ); linarith⟩
  refine ⟨j,?_,?_⟩
  · change (p:ℤ)*w∣w*q-(j.val:ℤ)*w
    rw [mul_comm (p:ℤ),show w*q-(j.val:ℤ)*w=w*(q-(j.val:ℤ)) by ring]
    exact mul_dvd_mul_left w hq
  · intro i hi
    rw [mul_comm (p:ℤ),show w*q-(i.val:ℤ)*w=w*(q-(i.val:ℤ)) by ring,
      mul_dvd_mul_iff_left hw] at hi
    have he : (p:ℤ)∣(i.val:ℤ)-(j.val:ℤ) := by convert dvd_sub hq hi using 1; ring
    have hi0 : (i.val:ℤ)∈interval 0 (p:ℤ) := by simp [interval]
    have hj0 : (j.val:ℤ)∈interval 0 (p:ℤ) := by simp [interval]
    exact Fin.ext (by exact_mod_cast same_residue_short (p:ℤ) 0 (p:ℤ) _ _ (by omega) le_rfl hi0 hj0 he)

theorem coeff_as_indicator (w a K L r : ℤ) :
    coeff w a K L r = ∑ x∈interval K L, if w∣a*x^2-r then oddSign x else 0 := by
  unfold coeff
  rw [Finset.sum_filter]

theorem block_sum (p : ℕ) (hp : 0<p) (w a K L r : ℤ) (hw : w ≠ 0) :
    (∑ j : Fin p, coeff ((p:ℤ)*w) a K L (r+(j.val:ℤ)*w)) = coeff w a K L r := by
  classical
  simp only [coeff_as_indicator]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro x hx
  by_cases h : w∣a*x^2-r
  · obtain ⟨j,hj,huniq⟩ := residue_block_unique p hp w (a*x^2-r) hw h
    have hj' : (p:ℤ)*w∣a*x^2-(r+(j.val:ℤ)*w) := by convert hj using 1; ring
    rw [if_pos h,Finset.sum_eq_single j]
    · simp [hj']
    · intro i hi hine
      apply if_neg
      intro hi'
      exact hine (huniq i (by convert hi' using 1; ring))
    · simp
  · rw [if_neg h]
    apply Finset.sum_eq_zero
    intro j hj
    apply if_neg
    intro hh
    have h1 : w∣a*x^2-(r+(j.val:ℤ)*w) := (dvd_mul_left w (p:ℤ)).trans hh
    have h2 : w∣(j.val:ℤ)*w := dvd_mul_left _ _
    exact h (by convert dvd_add h1 h2 using 1; ring)

theorem equal_block_zero (p : ℕ) (hp : 3≤p) (w a K L r : ℤ) (hw : w≠0)
    (B : ℤ) (hB : ∀ j : Fin p, coeff ((p:ℤ)*w) a K L (r+(j.val:ℤ)*w)=B)
    (hb : |coeff w a K L r|≤2) : B=0 := by
  have h := block_sum p (by omega) w a K L r hw
  simp only [hB,Finset.sum_const,card_univ,Fintype.card_fin,nsmul_eq_mul] at h
  rw [← h] at hb
  rw [abs_mul,abs_of_nonneg (by omega : 0≤(p:ℤ))] at hb
  by_contra hne
  have hh : 1≤|B| := by have hpos := abs_pos.mpr hne; omega
  have hm := mul_le_mul_of_nonneg_left hh (show 0≤(p:ℤ) by omega)
  nlinarith

theorem prime_power_blocks_zero (p : ℕ) (hp : Nat.Prime p) (hp3 : 3≤p)
    (hpo : (p:ℤ)%2=1) (h2 : ¬(p:ℤ)∣(2:ℤ)) (a K L r : ℤ) (ha : ¬(p:ℤ)∣a)
    (h : ℕ) (B : ℤ)
    (hB : ∀ j : Fin p, coeff ((p:ℤ)^(h+1)) a K L (r+(j.val:ℤ)*(p:ℤ)^h)=B) :
    B=0 := by
  apply equal_block_zero p hp3 ((p:ℤ)^h) a K L r (pow_ne_zero _ (by omega)) B
  · intro j
    rw [← pow_succ']
    exact hB j
  · exact coeff_prime_power_bound (p:ℤ) a K L r h (Nat.prime_iff_prime_int.mp hp)
      (by omega) hpo h2 ha


theorem interval_split (K L M : ℤ) (hL : 0≤L) (hM : 0≤M) :
    interval K (L+M) = interval K L ∪ interval (K+L) M := by
  ext x
  simp [interval]
  omega

theorem coeff_split (w a K L M r : ℤ) (hL : 0≤L) (hM : 0≤M) :
    coeff w a K (L+M) r = coeff w a K L r + coeff w a (K+L) M r := by
  unfold coeff
  rw [interval_split K L M hL hM,filter_union,sum_union]
  apply Finset.disjoint_left.mpr
  intro x hx hy
  have h1 := (mem_filter.mp hx).1
  have h2 := (mem_filter.mp hy).1
  simp [interval] at h1 h2
  omega

theorem coeff_shift (w a K L r : ℤ) (hwo : w%2=1) :
    coeff w a (K+w) L r = -coeff w a K L r := by
  unfold coeff
  have he : ((interval K L).filter (fun k => w∣a*k^2-r)).image (fun k => k+w) =
      (interval (K+w) L).filter (fun k => w∣a*k^2-r) := by
    ext x
    simp only [mem_image,mem_filter,interval,mem_Icc]
    constructor
    · rintro ⟨k,⟨⟨h1,h2⟩,h3⟩,rfl⟩
      refine ⟨⟨by omega,by omega⟩,?_⟩
      have hh : w∣w*(a*(2*k+w)) := dvd_mul_right _ _
      convert dvd_add h3 hh using 1; ring
    · rintro ⟨⟨h1,h2⟩,h3⟩
      refine ⟨x-w,⟨⟨by omega,by omega⟩,?_⟩,by omega⟩
      have hh : w∣w*(a*(2*x-w)) := dvd_mul_right _ _
      convert dvd_sub h3 hh using 1; ring
  rw [← he,sum_image]
  · simp [sign_odd_shift _ _ hwo,Finset.sum_neg_distrib]
  · intro x _ y _ h
    change x+w=y+w at h
    omega

theorem coeff_full_period (w a K r : ℤ) (hw : 0<w) (hwo : w%2=1) :
    coeff w a K (2*w) r=0 := by
  rw [show 2*w=w+w by ring,coeff_split w a K w w r hw.le hw.le,coeff_shift w a K w r hwo]
  ring

theorem coeff_add_periods (w a K L r : ℤ) (hw : 0<w) (hwo : w%2=1) (hL : 0≤L)
    (n : ℕ) : coeff w a K (L+2*w*(n:ℤ)) r=coeff w a K L r := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [show L+2*w*((n+1 : ℕ):ℤ)=(L+2*w*(n:ℤ))+2*w by push_cast;ring,
      coeff_split w a K _ _ r (by positivity) (by positivity),coeff_full_period w a _ r hw hwo,add_zero,ih]

theorem coeff_rem_period (w a K L r : ℤ) (hw : 0<w) (hwo : w%2=1) (hL : 0≤L) :
    coeff w a K L r=coeff w a K (L%(2*w)) r := by
  let n := (L/(2*w)).toNat
  have hn : (n:ℤ)=L/(2*w) := Int.toNat_of_nonneg (Int.ediv_nonneg hL (by omega))
  have he : L=L%(2*w)+2*w*(n:ℤ) := by rw [hn]; exact (Int.emod_add_mul_ediv L (2*w)).symm
  have h := coeff_add_periods w a K (L%(2*w)) r hw hwo (Int.emod_nonneg _ (by omega)) n
  calc coeff w a K L r = coeff w a K (L%(2*w)+2*w*(n:ℤ)) r := congrArg (fun t => coeff w a K t r) he
    _ = _ := h

theorem coeff_all_even (w a K L : ℤ) (hw : 0<w) (hL : 0≤L)
    (hC : ∀ r : ℤ, coeff w a K L r=0) : L%2=0 := by
  let p := w.toNat
  have hp : 0<p := by omega
  have he : (p:ℤ)=w := Int.toNat_of_nonneg hw.le
  have h := block_sum p hp 1 a K L 0 (by decide)
  simp only [mul_one,he,hC,sum_const_zero] at h
  have hs : coeff 1 a K L 0 = ∑ x∈interval K L,oddSign x := by simp [coeff_as_indicator]
  have hcast : (L.toNat:ℤ)=L := Int.toNat_of_nonneg hL
  rw [hs,← hcast,interval_sign_sum] at h
  by_cases hn : L.toNat%2=0
  · omega
  · rw [if_neg hn] at h
    exact (sign_nonzero K h.symm).elim

theorem coeff_square_eq (w a K L x : ℤ) :
    squareCoeff w a K L x = coeff w a K L (a*x^2) := by
  unfold squareCoeff coeff
  congr 1
  ext y
  simp only [mem_filter]
  have he : a*(x^2-y^2)= -(a*y^2-a*x^2) := by ring
  rw [he,dvd_neg]

theorem all_coeff_necessary (p a K L : ℤ) (e : ℕ)
    (hp : Prime p) (hp3 : 3≤p) (h2 : ¬p∣(2:ℤ)) (ha : ¬p∣a) (he : 0<e)
    (hw : 0<p^e) (hwo : (p^e)%2=1) (hL : 0≤L)
    (hC : ∀ r : ℤ, coeff (p^e) a K L r=0) :
    L%2=0 ∧ (p^e∣L ∨ p^e∣2*K+L-1) := by
  let w := p^e
  have hLe := coeff_all_even w a K L hw hL hC
  refine ⟨hLe,?_⟩
  let l := L%(2*w)
  have hl0 : 0≤l := Int.emod_nonneg _ (by omega)
  have hl2 : l<2*w := Int.emod_lt_of_pos _ (by omega)
  have hCl : ∀ r, coeff w a K l r=0 := by
    intro r
    rw [← coeff_rem_period w a K L r hw hwo hL]
    exact hC r
  have hle := coeff_all_even w a K l hw hl0 hCl
  have hdiff : w∣L-l := by
    refine ⟨2*(L/(2*w)),?_⟩
    have h := Int.emod_add_mul_ediv L (2*w)
    change L-l = _
    dsimp [l]
    linarith
  by_cases hz : l=0
  · left
    simpa [hz] using hdiff
  · right
    have hl : 2≤l := by omega
    by_cases hlw : l≤w
    · have hD : w∣2*K+l-1 := short_prime_power_coeff_rigidity p a K l e hp hp3 h2 ha he hw hwo hl hlw hle
        (fun x _ => by rw [coeff_square_eq]; exact hCl _)
      convert dvd_add hD hdiff using 1; ring
    · let M := 2*w-l
      have hM : 0≤M := by unfold M; omega
      have hMle : M≤w := by unfold M; omega
      have hCM : ∀ r, coeff w a (K+l) M r=0 := by
        intro r
        have h := coeff_split w a K l M r hl0 hM
        rw [show l+M=2*w by unfold M; ring,coeff_full_period w a K r hw hwo,hCl,zero_add] at h
        exact h.symm
      have hMe := coeff_all_even w a (K+l) M hw hM hCM
      have hM2 : 2≤M := by unfold M at *; omega
      have hD := short_prime_power_coeff_rigidity p a (K+l) M e hp hp3 h2 ha he hw hwo hM2 hMle hMe
        (fun x _ => by rw [coeff_square_eq]; exact hCM _)
      have hD' : w∣2*K+l-1 := by
        have h2w : w∣2*w := dvd_mul_left _ _
        convert dvd_sub hD h2w using 1; unfold M; ring
      convert dvd_add hD' hdiff using 1; ring


theorem coeff_reflection_zero (w a K L r : ℤ) (_hL : 0≤L) (hLe : L%2=0)
    (hD : w∣2*K+L-1) : coeff w a K L r=0 := by
  let D := 2*K+L-1
  let S := (interval K L).filter (fun x => w∣a*x^2-r)
  have hdvd : w∣D := hD
  have hDo : D%2=1 := by unfold D; omega
  have hf (x : ℤ) : w∣a*(D-x)^2-r ↔ w∣a*x^2-r := by
    have hh := dvd_mul_of_dvd_left hdvd (a*(D-2*x))
    constructor
    · intro h
      convert dvd_sub h hh using 1; ring
    · intro h
      convert dvd_add h hh using 1; ring
  have hb (x : ℤ) : x∈interval K L ↔ D-x∈interval K L := by
    simp [interval,D]
    omega
  have he : S.image (fun x => D-x)=S := by
    ext x
    simp only [S,mem_image,mem_filter]
    constructor
    · rintro ⟨y,⟨hy,hwy⟩,rfl⟩
      exact ⟨(hb y).mp hy,(hf y).mpr hwy⟩
    · rintro ⟨hx,hwx⟩
      exact ⟨D-x,⟨(hb x).mp hx,(hf x).mpr hwx⟩,by ring⟩
  have hs : ∑ x∈S, oddSign (D-x) = -(∑ x∈S,oddSign x) := by
    rw [← Finset.sum_neg_distrib]
    apply Finset.sum_congr rfl
    intro x hx
    unfold oddSign
    split <;> split <;> omega
  have hS : ∑ x∈S.image (fun x => D-x),oddSign x = ∑ x∈S,oddSign (D-x) := by
    rw [Finset.sum_image]
    intro x hx y hy h
    change D-x=D-y at h
    omega
  rw [he,hs] at hS
  change ∑ x∈S,oddSign x=0
  omega

theorem all_coeff_sufficient (w a K L : ℤ) (hw : 0<w) (hwo : w%2=1) (hL : 0≤L)
    (hLe : L%2=0) (h : w∣L ∨ w∣2*K+L-1) :
    ∀ r : ℤ, coeff w a K L r=0 := by
  intro r
  rcases h with hz|hz
  · obtain ⟨z,hz⟩ := hz
    have hz0 : z%2=0 := by rw [hz,Int.mul_emod,hwo,one_mul,Int.emod_emod] at hLe; exact hLe
    have hdiv : 2*w∣L := by
      obtain ⟨q,hq⟩ := Int.dvd_of_emod_eq_zero hz0
      exact ⟨q,by rw [hz,hq]; ring⟩
    have hrem : L%(2*w)=0 := Int.emod_eq_zero_of_dvd hdiv
    rw [coeff_rem_period w a K L r hw hwo hL,hrem]
    simp [coeff,interval]
  · exact coeff_reflection_zero w a K L r hL hLe hz

theorem prime_power_all_coeff_iff (p a K L : ℤ) (e : ℕ)
    (hp : Prime p) (hp3 : 3≤p) (h2 : ¬p∣(2:ℤ)) (hpo : p%2=1)
    (ha : ¬p∣a) (he : 0<e) (hL : 0≤L) :
    (∀ r : ℤ, coeff (p^e) a K L r=0) ↔ L%2=0 ∧ (p^e∣L ∨ p^e∣2*K+L-1) := by
  have hw : 0<p^e := pow_pos (by omega) _
  have hwo := power_odd p hpo e
  exact ⟨all_coeff_necessary p a K L e hp hp3 h2 ha he hw hwo hL,
    fun h => all_coeff_sufficient _ _ _ _ hw hwo hL h.1 h.2⟩


section Poly
open Polynomial

theorem geometric_block_coeff {R : Type*} [CommRing R] (Q : R[X]) (p w r i : ℕ)
    (_hw : 0<w) (hr : r<w) (hi : i<p) (hQ : Q.natDegree<w) :
    (Q*(∑ j ∈ range p, X^(j*w))).coeff (r+i*w) = Q.coeff r := by
  rw [Finset.mul_sum,finset_sum_coeff]
  rw [Finset.sum_eq_single i]
  · rw [coeff_mul_X_pow']
    rw [if_pos (by omega),show r+i*w-i*w=r by omega]
  · intro j hj hne
    rw [coeff_mul_X_pow']
    split
    · rename_i hjw
      have hjlt : j < i := by
        by_contra! hn
        have h : i+1 ≤ j := by omega
        have hm := Nat.mul_le_mul_right w h
        nlinarith
      apply coeff_eq_zero_of_natDegree_lt
      have h : j+1 ≤ i := by omega
      have hh := Nat.mul_le_mul_right w h
      have hwe : w≤r+i*w-j*w := by
        rw [Nat.add_mul,one_mul] at hh
        omega
      omega
    · rfl
  · exact fun h => (h (mem_range.mpr hi)).elim

theorem cyclotomic_block_coeff (p h : ℕ) (hp : Nat.Prime p) (P Q : ℤ[X])
    (hP : P=cyclotomic (p^(h+1)) ℤ*Q) (hQ : Q.natDegree<p^h)
    (r : ℕ) (hr : r<p^h) (i : Fin p) :
    P.coeff (r+i.val*p^h)=Q.coeff r := by
  rw [hP,mul_comm,cyclotomic_prime_pow_eq_geom_sum hp]
  simp only [← pow_mul,mul_comm (p^h)]
  exact geometric_block_coeff Q p (p^h) r i.val (pow_pos hp.pos _) hr i.isLt hQ

noncomputable def countPoly (N : ℕ) (a K L : ℤ) : ℤ[X] :=
  ∑ j ∈ range N, C (coeff (N:ℤ) a K L (j:ℤ))*X^j

theorem countPoly_coeff (N j : ℕ) (a K L : ℤ) (hj : j<N) :
    (countPoly N a K L).coeff j = coeff (N:ℤ) a K L (j:ℤ) := by
  unfold countPoly
  rw [finset_sum_coeff,Finset.sum_eq_single j]
  · simp
  · intro i hi hn
    simp [Ne.symm hn]
  · exact fun h => (h (mem_range.mpr hj)).elim

theorem countPoly_natDegree (N : ℕ) (hN : 0<N) (a K L : ℤ) :
    (countPoly N a K L).natDegree<N := by
  apply Nat.lt_of_le_of_lt _ (show N-1<N by omega)
  rw [natDegree_le_iff_coeff_eq_zero]
  intro j hj
  unfold countPoly
  rw [finset_sum_coeff]
  apply Finset.sum_eq_zero
  intro i hi
  have hn : i≠j := by have hi' := mem_range.mp hi; omega
  simp [Ne.symm hn]

theorem coeff_residue_congr (w a K L r s : ℤ) (h : w∣r-s) :
    coeff w a K L r=coeff w a K L s := by
  unfold coeff
  congr 1
  ext x
  simp only [mem_filter]
  constructor
  · rintro ⟨hx,hd⟩
    exact ⟨hx,by convert dvd_add hd h using 1; ring⟩
  · rintro ⟨hx,hd⟩
    exact ⟨hx,by convert dvd_sub hd h using 1; ring⟩

theorem cyclotomic_implies_zero_coeffs (p : ℕ) (hp : Nat.Prime p) (hp3 : 3≤p)
    (hpo : (p:ℤ)%2=1) (h2 : ¬(p:ℤ)∣(2:ℤ)) (a K L : ℤ) (ha : ¬(p:ℤ)∣a) (h : ℕ)
    (hd : cyclotomic (p^(h+1)) ℤ ∣ countPoly (p^(h+1)) a K L) :
    ∀ r : ℤ, coeff ((p:ℤ)^(h+1)) a K L r=0 := by
  obtain ⟨Q,hQ⟩ := hd
  have hw : 0<p^h := pow_pos hp.pos _
  have hw' : 0<p^(h+1) := pow_pos hp.pos _
  have hdeg : Q.natDegree<p^h := by
    by_cases h0 : Q=0
    · simp [h0, hw]
    · have hh := countPoly_natDegree (p^(h+1)) hw' a K L
      rw [hQ,natDegree_mul (cyclotomic_ne_zero _ _) h0,natDegree_cyclotomic,Nat.totient_prime_pow_succ hp,
        pow_succ] at hh
      have h1 : p-1+1=p := by omega
      nlinarith
  have hblock (r : ℕ) (hr : r<p^h) :
      ∀ j : Fin p, coeff ((p:ℤ)^(h+1)) a K L ((r:ℤ)+(j.val:ℤ)*(p:ℤ)^h)=Q.coeff r := by
    intro j
    have hj : r+j.val*p^h<p^(h+1) := by
      have hj' : j.val+1≤p := by omega
      have hm := Nat.mul_le_mul_right (p^h) hj'
      rw [pow_succ]
      nlinarith
    have he := cyclotomic_block_coeff p h hp _ Q hQ hdeg r hr j
    rw [countPoly_coeff _ _ _ _ _ hj] at he
    push_cast at he
    exact he
  have hzero (j : ℕ) (hj : j<p^(h+1)) :
      coeff ((p:ℤ)^(h+1)) a K L (j:ℤ)=0 := by
    let r := j%(p^h)
    let i := j/(p^h)
    have hr : r<p^h := Nat.mod_lt _ hw
    have hi : i<p := by
      apply (Nat.div_lt_iff_lt_mul hw).mpr
      simpa [pow_succ,mul_comm] using hj
    have hb := hblock r hr
    have hB := prime_power_blocks_zero p hp hp3 hpo h2 a K L (r:ℤ) ha h (Q.coeff r) hb
    have hh := hb ⟨i,hi⟩
    have he : r+i*p^h=j := by dsimp [r,i]; rw [Nat.mul_comm (j/p^h)]; exact Nat.mod_add_div _ _
    rw [← Nat.cast_pow,← Nat.cast_pow,← Nat.cast_mul,← Nat.cast_add,he] at hh
    push_cast at hh
    exact hh.trans hB
  intro r
  let N := (p:ℤ)^(h+1)
  let j := (r%N).toNat
  have hN : 0<N := pow_pos (by omega) _
  have hj : (j:ℤ)=r%N := Int.toNat_of_nonneg (Int.emod_nonneg _ hN.ne')
  have hj' : j<p^(h+1) := by
    have hh := Int.emod_lt_of_pos r hN
    have hcast : ((p^(h+1):ℕ):ℤ)=N := by simp [N]
    omega
  have hc : N∣r-(j:ℤ) := by
    rw [hj]
    exact ⟨r/N,by have he := Int.emod_add_mul_ediv r N; linarith⟩
  exact (coeff_residue_congr N a K L r (j:ℤ) hc).trans (hzero j hj')


theorem countPoly_zero_of_all_coeffs (N : ℕ) (a K L : ℤ)
    (h : ∀ r : ℤ, coeff (N:ℤ) a K L r=0) :
    countPoly N a K L=0 := by simp [countPoly,h]

theorem eval_countPoly {F : Type*} [Field F] [CharZero F] (N : ℕ) (hN : 0<N)
    (μ : F) (hμ : IsPrimitiveRoot μ N) (a K L : ℤ) :
    (countPoly N a K L).eval₂ (Int.castRingHom F) μ =
      ∑ k∈interval K L, (oddSign k : F)*μ^(a*k^2) := by
  classical
  unfold countPoly
  simp only [eval₂_finset_sum,eval₂_mul,eval₂_C,eval₂_X_pow,coeff_as_indicator, map_sum]
  simp_rw [Finset.sum_mul]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro k hk
  let z := a*k^2
  let j := (z%(N:ℤ)).toNat
  have hN0 : (0:ℤ)<N := by omega
  have hj0 : (j:ℤ)=z%(N:ℤ) := Int.toNat_of_nonneg (Int.emod_nonneg _ hN0.ne')
  have hj : j<N := by have h := Int.emod_lt_of_pos z hN0; omega
  have hdiv : (N:ℤ)∣z-(j:ℤ) := by
    rw [hj0]
    exact ⟨z/(N:ℤ),by have h := Int.emod_add_mul_ediv z (N:ℤ); linarith⟩
  have hpow : μ^(z:ℤ)=μ^j := by
    have hμ0 := hμ.ne_zero hN.ne'
    calc μ^(z:ℤ) = μ^((j:ℤ)+(N:ℤ)*(z/(N:ℤ))) := by
          congr 1
          rw [hj0,Int.emod_add_mul_ediv]
         _ = _ := by rw [zpow_add₀ hμ0,zpow_mul,zpow_natCast,zpow_natCast,hμ.pow_eq_one,one_zpow,mul_one]
  rw [Finset.sum_eq_single j]
  · rw [if_pos hdiv,← hpow]
    rfl
  · intro i hi hine
    have hn : ¬(N:ℤ)∣z-(i:ℤ) := by
      intro hh
      have hdiff : (N:ℤ)∣(i:ℤ)-(j:ℤ) := by convert dvd_sub hdiv hh using 1; ring
      have hi' : (i:ℤ)∈interval 0 (N:ℤ) := by have he := mem_range.mp hi; simp [interval]; omega
      have hj' : (j:ℤ)∈interval 0 (N:ℤ) := by simp [interval]; omega
      exact hine (by exact_mod_cast same_residue_short (N:ℤ) 0 (N:ℤ) _ _ hN0 le_rfl hi' hj' hdiff)
    simp [hn,z]
  · exact fun h => (h (mem_range.mpr hj)).elim

theorem gauss_prime_power_iff {F : Type*} [Field F] [CharZero F] (p h : ℕ)
    (hp : Nat.Prime p) (hp3 : 3≤p) (hpo : (p:ℤ)%2=1) (h2 : ¬(p:ℤ)∣(2:ℤ))
    (a K L : ℤ) (ha : ¬(p:ℤ)∣a) (hL : 0≤L)
    (μ : F) (hμ : IsPrimitiveRoot μ (p^(h+1))) :
    (∑ k∈interval K L, (oddSign k : F)*μ^(a*k^2))=0 ↔
      L%2=0 ∧ (((p:ℤ)^(h+1))∣L ∨ ((p:ℤ)^(h+1))∣2*K+L-1) := by
  have hN : 0<p^(h+1) := pow_pos hp.pos _
  rw [← eval_countPoly _ hN μ hμ a K L]
  constructor
  · intro hzero
    have he : (countPoly (p^(h+1)) a K L).aeval μ=0 := by
      simpa [aeval_def] using hzero
    have hdiv := minpoly.isIntegrallyClosed_dvd (hμ.isIntegral hN) he
    rw [← cyclotomic_eq_minpoly hμ hN] at hdiv
    have hc := cyclotomic_implies_zero_coeffs p hp hp3 hpo h2 a K L ha h hdiv
    exact (prime_power_all_coeff_iff (p:ℤ) a K L (h+1) (Nat.prime_iff_prime_int.mp hp)
      (by omega) h2 hpo ha (by omega) hL).mp hc
  · intro hcond
    have hc := (prime_power_all_coeff_iff (p:ℤ) a K L (h+1) (Nat.prime_iff_prime_int.mp hp)
      (by omega) h2 hpo ha (by omega) hL).mpr hcond
    have hzero := countPoly_zero_of_all_coeffs (p^(h+1)) a K L (by simpa using hc)
    simp [hzero]


end Poly


end PulidoIntervals
#print axioms PulidoIntervals.sign_nonzero
#print axioms PulidoIntervals.sign_flip
#print axioms PulidoIntervals.sign_opposite_odd
#print axioms PulidoIntervals.sign_odd_shift
#print axioms PulidoIntervals.odd_multiple_unique
#print axioms PulidoIntervals.not_two_nonunits
#print axioms PulidoIntervals.not_two_nonunits_back
#print axioms PulidoIntervals.short_interval_rigidity
#print axioms PulidoIntervals.unit_square_roots
#print axioms PulidoIntervals.same_residue_short
#print axioms PulidoIntervals.zero_sum_opposite
#print axioms PulidoIntervals.square_coeff_partner
#print axioms PulidoIntervals.short_prime_power_coeff_rigidity
#print axioms PulidoIntervals.interval_append
#print axioms PulidoIntervals.interval_sign_sum
#print axioms PulidoIntervals.interval_sign_abs
#print axioms PulidoIntervals.odd_progression_sign
#print axioms PulidoIntervals.affine_interval_shift
#print axioms PulidoIntervals.progression_interval_abs
#print axioms PulidoIntervals.cancel_common_square
#print axioms PulidoIntervals.unit_mod_pow_cancel
#print axioms PulidoIntervals.square_zero_pow
#print axioms PulidoIntervals.square_zero_odd_pow
#print axioms PulidoIntervals.square_zero_general
#print axioms PulidoIntervals.square_factor_lift
#print axioms PulidoIntervals.square_nonzero_progression
#print axioms PulidoIntervals.bounded_factor
#print axioms PulidoIntervals.two_progressions_disjoint
#print axioms PulidoIntervals.power_odd
#print axioms PulidoIntervals.square_coeff_bound
#print axioms PulidoIntervals.coeff_prime_power_bound
#print axioms PulidoIntervals.residue_block_unique
#print axioms PulidoIntervals.coeff_as_indicator
#print axioms PulidoIntervals.block_sum
#print axioms PulidoIntervals.equal_block_zero
#print axioms PulidoIntervals.prime_power_blocks_zero
#print axioms PulidoIntervals.interval_split
#print axioms PulidoIntervals.coeff_split
#print axioms PulidoIntervals.coeff_shift
#print axioms PulidoIntervals.coeff_full_period
#print axioms PulidoIntervals.coeff_add_periods
#print axioms PulidoIntervals.coeff_rem_period
#print axioms PulidoIntervals.coeff_all_even
#print axioms PulidoIntervals.coeff_square_eq
#print axioms PulidoIntervals.all_coeff_necessary
#print axioms PulidoIntervals.coeff_reflection_zero
#print axioms PulidoIntervals.all_coeff_sufficient
#print axioms PulidoIntervals.prime_power_all_coeff_iff
#print axioms PulidoIntervals.geometric_block_coeff
#print axioms PulidoIntervals.cyclotomic_block_coeff
#print axioms PulidoIntervals.countPoly_coeff
#print axioms PulidoIntervals.countPoly_natDegree
#print axioms PulidoIntervals.coeff_residue_congr
#print axioms PulidoIntervals.cyclotomic_implies_zero_coeffs
#print axioms PulidoIntervals.countPoly_zero_of_all_coeffs
#print axioms PulidoIntervals.eval_countPoly
#print axioms PulidoIntervals.gauss_prime_power_iff
