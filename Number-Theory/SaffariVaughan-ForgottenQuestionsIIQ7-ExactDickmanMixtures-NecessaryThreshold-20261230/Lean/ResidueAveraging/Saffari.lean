import Mathlib.Data.ZMod.Basic
import Mathlib.Data.Nat.ModEq
import Mathlib.Data.Nat.GCD.Basic
import Mathlib.Tactic

open scoped BigOperators
namespace Saffari

def period (L s : ℕ) : ℕ := s / L.gcd s
def reduced (L s : ℕ) : ℕ := L / L.gcd s

theorem reduced_coprime (L s : ℕ) (hs : 0<s) :
    (reduced L s).Coprime (period L s) := by
  exact Nat.coprime_div_gcd_div_gcd (Nat.gcd_pos_of_pos_right L hs)

theorem period_pos (L s : ℕ) (hs : 0<s) : 0<period L s := by
  have h := Nat.div_mul_cancel (Nat.gcd_dvd_right L s)
  unfold period
  by_contra hz
  have hh : s/L.gcd s=0 := Nat.eq_zero_of_not_pos hz
  rw [hh,zero_mul] at h
  omega

-- Literal compression of the residue of Lk modulo s to the reduced period.
theorem residue_compression (L s k : ℕ) :
    (L*k)%s = L.gcd s * ((reduced L s*k)%period L s) := by
  have hL := Nat.div_mul_cancel (Nat.gcd_dvd_left L s)
  have hs := Nat.div_mul_cancel (Nat.gcd_dvd_right L s)
  unfold reduced period
  calc
    (L*k)%s = (L.gcd s*((L/L.gcd s)*k))%(L.gcd s*(s/L.gcd s)) := by
      rw [←mul_assoc,mul_comm (L.gcd s) (L/L.gcd s),hL,mul_comm (L.gcd s) (s/L.gcd s),hs]
    _ = _ := Nat.mul_mod_mul_left _ _ _

def affinePerm (d l : ℕ) (h : l.Coprime d) (a : ZMod d) : Equiv.Perm (ZMod d) where
  toFun z := (l : ZMod d)*z+a
  invFun z := (↑((ZMod.unitOfCoprime l h)⁻¹) : ZMod d)*(z-a)
  left_inv z := by
    change (↑((ZMod.unitOfCoprime l h)⁻¹) : ZMod d)*((l : ZMod d)*z+a-a)=z
    rw [add_sub_cancel_right,←mul_assoc,←ZMod.coe_unitOfCoprime l h,←Units.val_mul,
      inv_mul_cancel,Units.val_one,one_mul]
  right_inv z := by
    change (l : ZMod d)*((↑((ZMod.unitOfCoprime l h)⁻¹) : ZMod d)*(z-a))+a=z
    rw [←mul_assoc,←ZMod.coe_unitOfCoprime l h,←Units.val_mul,
      mul_inv_cancel,Units.val_one,one_mul,sub_add_cancel]

theorem affine_sum (d l : ℕ) [NeZero d] (h : l.Coprime d) (a : ZMod d)
    (F : ZMod d→ℝ) :
    (∑ z, F ((l : ZMod d)*z+a)) = ∑ z,F z :=
  Equiv.sum_comp (affinePerm d l h a) F

theorem finEquiv_natCast (d : ℕ) [NeZero d] (k : Fin d) :
    ZMod.finEquiv d k = (k.val : ZMod d) := by
  apply (ZMod.val_injective)
  rw [ZMod.val_natCast, Nat.mod_eq_of_lt k.isLt]
  cases d with
  | zero => exact (Nat.not_lt_zero _ k.isLt).elim
  | succ d => rfl

theorem full_period_sum (d : ℕ) [NeZero d] (F : ZMod d→ℝ) (a : ℕ) :
    (∑ k∈Finset.range d, F ((a+k : ℕ) : ZMod d)) = ∑ z,F z := by
  rw [←Fin.sum_univ_eq_sum_range]
  have h : (∑ k : Fin d, F ((a+k.val : ℕ) : ZMod d)) =
      ∑ z : ZMod d, F ((a : ZMod d)+z) := by
    apply Fintype.sum_equiv (ZMod.finEquiv d).toEquiv
    intro k
    change F ((a+k.val : ℕ) : ZMod d) = F ((a : ZMod d)+ZMod.finEquiv d k)
    rw [Nat.cast_add,finEquiv_natCast]
  rw [h]
  exact Equiv.sum_comp (Equiv.addLeft (a : ZMod d)) F

theorem full_affine_period (d l : ℕ) [NeZero d] (h : l.Coprime d)
    (F : ZMod d→ℝ) (a : ℕ) :
    (∑ k∈Finset.range d, F ((l*(a+k) : ℕ) : ZMod d)) = ∑ z,F z := by
  have h' := full_period_sum d (fun z=>F ((l : ZMod d)*z)) a
  have ha := affine_sum d l h (0:ZMod d) F
  simp only [add_zero] at ha
  rw [ha] at h'
  simpa [Nat.cast_mul] using h'

theorem crt_natCast (p q : ℕ) (h : p.Coprime q) (k : ℕ) :
    ZMod.chineseRemainder h (k : ZMod (p*q)) = ((k : ZMod p),(k : ZMod q)) := by
  rw [map_natCast]
  rfl

-- Full-period factorization, with arbitrary real observables, arbitrary start,
-- and independent coprime affine multipliers.
theorem crt_period_product (p q l m : ℕ) [NeZero p] [NeZero q]
    (hpq : p.Coprime q) (hl : l.Coprime p) (hm : m.Coprime q)
    (F : ZMod p→ℝ) (G : ZMod q→ℝ) (a : ℕ) :
    (∑ k∈Finset.range (p*q), F ((l*(a+k) : ℕ) : ZMod p)*G ((m*(a+k) : ℕ) : ZMod q)) =
    (∑ z,F z)*(∑ z,G z) := by
  let H : ZMod (p*q)→ℝ := fun z =>
    F ((l : ZMod p)*(ZMod.chineseRemainder hpq z).1)*
    G ((m : ZMod q)*(ZMod.chineseRemainder hpq z).2)
  have h1 := full_period_sum (p*q) H a
  have h2 : (∑ z,H z)=∑ w : ZMod p × ZMod q, F ((l : ZMod p)*w.1)*G ((m : ZMod q)*w.2) :=
    Fintype.sum_equiv (ZMod.chineseRemainder hpq).toEquiv _ _ (fun _ => rfl)
  have h3 : (∑ w : ZMod p × ZMod q,F ((l : ZMod p)*w.1)*G ((m : ZMod q)*w.2)) =
      (∑ z : ZMod p,F ((l : ZMod p)*z))*(∑ z : ZMod q,G ((m : ZMod q)*z)) := by
    rw [Fintype.sum_prod_type,Finset.sum_mul]
    simp_rw [Finset.mul_sum]
  rw [h2,h3] at h1
  have ha := affine_sum p l hl 0 F
  have hb := affine_sum q m hm 0 G
  simp only [add_zero] at ha hb
  rw [ha,hb] at h1
  simpa [H,crt_natCast,Nat.cast_mul] using h1

-- A generic consecutive-period block sum, with literal finite remainder.
theorem periodic_prefix (F : ℕ→ℝ) (d : ℕ) (h : ∀ k,F (k+d)=F k)
    (q r : ℕ) :
    (∑ k∈Finset.range (q*d+r),F k) =
      q*(∑ k∈Finset.range d,F k)+(∑ k∈Finset.range r,F k) := by
  have hshift (j k : ℕ) : F (j*d+k)=F k := by
    induction j with
    | zero => simp
    | succ j ih =>
      rw [Nat.succ_mul,show j*d+d+k=(j*d+k)+d by omega,h,ih]
  induction q with
  | zero => simp
  | succ q ih =>
    rw [Nat.succ_mul,show q*d+d+r=d+(q*d+r) by omega,Finset.sum_range_add]
    simp_rw [show ∀ k,F (d+k)=F k by intro k; rw [add_comm,h]]
    rw [ih,Nat.cast_succ]
    ring

noncomputable def mean (F : ℕ→ℝ) (d : ℕ) : ℝ := (∑ k∈Finset.range d,F k)/d

theorem mean_unit (F : ℕ→ℝ) (d : ℕ) (hd : 0<d)
    (hF : ∀ k,0≤F k ∧ F k≤1) : 0≤mean F d ∧ mean F d≤1 := by
  unfold mean
  constructor
  · exact div_nonneg (Finset.sum_nonneg fun k _=>(hF k).1) (Nat.cast_nonneg _)
  · apply (div_le_iff₀ (by positivity : 0<(d:ℝ))).2
    simpa using Finset.sum_le_sum (s:=Finset.range d) fun k _ => (hF k).2

theorem periodic_mean_error (F : ℕ→ℝ) (d K : ℕ) (hd : 0<d) (hK : 0<K)
    (h : ∀ k,F (k+d)=F k) (hF : ∀ k,0≤F k ∧ F k≤1) :
    |mean F K-mean F d| ≤ (d : ℝ)/K := by
  let q:=K/d
  let r:=K%d
  have he : q*d+r=K := by dsimp [q,r]; rw [mul_comm,add_comm]; exact Nat.mod_add_div K d
  have hsum := periodic_prefix F d h q r
  rw [he] at hsum
  have hr : r<d := Nat.mod_lt K hd
  have hs : 0≤∑ k∈Finset.range r,F k := Finset.sum_nonneg fun k _=>(hF k).1
  have hs' : (∑ k∈Finset.range r,F k)≤r := by
    simpa using Finset.sum_le_sum (s:=Finset.range r) fun k _ => (hF k).2
  have hu := mean_unit F d hd hF
  have hde : (d:ℝ)*mean F d=∑ k∈Finset.range d,F k := by
    unfold mean
    field_simp [show (d:ℝ)≠0 by positivity]
  have hke : (K:ℝ)*mean F K=∑ k∈Finset.range K,F k := by
    unfold mean
    field_simp [show (K:ℝ)≠0 by positivity]
  have hcast : (q:ℝ)*d+r=K := by exact_mod_cast he
  have hdiff : (K:ℝ)*(mean F K-mean F d) =
      (∑ k∈Finset.range r,F k)-(r:ℝ)*mean F d := by
    have hde' := congrArg (fun z : ℝ => (q:ℝ)*z) hde
    have hcast' := congrArg (fun z : ℝ => z*mean F d) hcast
    nlinarith [hde',hcast']
  have hp : 0≤(r:ℝ)*mean F d := mul_nonneg (Nat.cast_nonneg _) hu.1
  have hq : (r:ℝ)*mean F d≤r := by simpa using mul_le_mul_of_nonneg_left hu.2 (Nat.cast_nonneg r)
  have habs : |(∑ k∈Finset.range r,F k)-(r:ℝ)*mean F d|≤r := abs_le.mpr ⟨by linarith,by linarith⟩
  rw [←hdiff,abs_mul,abs_of_nonneg (Nat.cast_nonneg _)] at habs
  apply (le_div_iff₀ (by positivity : 0<(K:ℝ))).2
  have hr' : (r:ℝ)≤d := by exact_mod_cast (le_of_lt hr)
  linarith

noncomputable def seq (d l a : ℕ) (F : ZMod d→ℝ) (k : ℕ) : ℝ :=
  F ((l*(a+k) : ℕ) : ZMod d)

theorem seq_periodic (d l a : ℕ) (F : ZMod d→ℝ) :
    ∀ k, seq d l a F (k+d)=seq d l a F k := by
  intro k
  unfold seq
  push_cast
  rw [ZMod.natCast_self,add_zero]

theorem seq_periodic_multiple (d l a : ℕ) (F : ZMod d→ℝ) (e : ℕ) :
    ∀ k, seq d l a F (k+d*e)=seq d l a F k := by
  intro k
  unfold seq
  push_cast
  rw [ZMod.natCast_self,zero_mul,add_zero]

theorem crt_full_mean_product (p q l m : ℕ) [NeZero p] [NeZero q]
    (hpq : p.Coprime q) (hl : l.Coprime p) (hm : m.Coprime q)
    (F : ZMod p→ℝ) (G : ZMod q→ℝ) (a : ℕ) :
    mean (fun k=>seq p l a F k*seq q m a G k) (p*q) =
      mean (seq p l a F) p*mean (seq q m a G) q := by
  unfold mean seq
  rw [crt_period_product p q l m hpq hl hm F G a,
    full_affine_period p l hl F a,full_affine_period q m hm G a,Nat.cast_mul]
  ring

theorem product_mean_error (f g : ℕ→ℝ) (p q K : ℕ) (hp : 0<p) (hq : 0<q) (hK : 0<K)
    (hf : ∀ k,0≤f k ∧ f k≤1) (hg : ∀ k,0≤g k ∧ g k≤1)
    (hfp : ∀ k,f (k+p)=f k) (hgq : ∀ k,g (k+q)=g k)
    (hfg : ∀ k,f (k+p*q)*g (k+p*q)=f k*g k)
    (hfull : mean (fun k=>f k*g k) (p*q)=mean f p*mean g q) :
    |mean (fun k=>f k*g k) K-mean f K*mean g K| ≤ ((p*q+p+q : ℕ):ℝ)/K := by
  have h1 := periodic_mean_error f p K hp hK hfp hf
  have h2 := periodic_mean_error g q K hq hK hgq hg
  have h3 := periodic_mean_error (fun k=>f k*g k) (p*q) K (Nat.mul_pos hp hq) hK hfg
    (fun k=>⟨mul_nonneg (hf k).1 (hg k).1, by
      change f k*g k≤1
      simpa using mul_le_mul (hf k).2 (hg k).2 (hg k).1 (by norm_num : (0:ℝ)≤1)⟩)
  rw [hfull] at h3
  have hfK := mean_unit f K hK hf
  have hgq' := mean_unit g q hq hg
  have h4 : |mean f p*mean g q-mean f K*mean g K| ≤ (p:ℝ)/K+(q:ℝ)/K := by
    rw [show mean f p*mean g q-mean f K*mean g K =
      (mean f p-mean f K)*mean g q + mean f K*(mean g q-mean g K) by ring]
    calc
      _ ≤ |(mean f p-mean f K)*mean g q|+|mean f K*(mean g q-mean g K)| := abs_add_le _ _
      _ ≤ _ := by
        rw [abs_mul,abs_mul,abs_of_nonneg hgq'.1,abs_of_nonneg hfK.1,abs_sub_comm (mean f p),abs_sub_comm (mean g q)]
        have hp' := mul_le_mul h1 hgq'.2 hgq'.1 (by positivity : 0≤(p:ℝ)/K)
        have hq' := mul_le_mul hfK.2 h2 (abs_nonneg _) (by norm_num : (0:ℝ)≤1)
        linarith
  rw [show mean (fun k=>f k*g k) K-mean f K*mean g K =
    (mean (fun k=>f k*g k) K-mean f p*mean g q)+(mean f p*mean g q-mean f K*mean g K) by ring]
  calc
    _ ≤ |mean (fun k=>f k*g k) K-mean f p*mean g q|+
      |mean f p*mean g q-mean f K*mean g K| := abs_add_le _ _
    _ ≤ ((p*q : ℕ):ℝ)/K+((p:ℝ)/K+(q:ℝ)/K) := add_le_add h3 h4
    _ = _ := by push_cast; ring

theorem crt_covariance_bound (p q l m K : ℕ) [NeZero p] [NeZero q]
    (hpq : p.Coprime q) (hl : l.Coprime p) (hm : m.Coprime q) (hK : 0<K)
    (F : ZMod p→ℝ) (G : ZMod q→ℝ) (a : ℕ)
    (hF : ∀ z,0≤F z ∧ F z≤1) (hG : ∀ z,0≤G z ∧ G z≤1) :
    |mean (fun k=>seq p l a F k*seq q m a G k) K-
       mean (seq p l a F) K*mean (seq q m a G) K| ≤ ((p*q+p+q : ℕ):ℝ)/K := by
  apply product_mean_error (seq p l a F) (seq q m a G) p q K (Nat.pos_of_ne_zero (NeZero.ne _)) (Nat.pos_of_ne_zero (NeZero.ne _)) hK
    (fun k=>hF _) (fun k=>hG _) (seq_periodic p l a F) (seq_periodic q m a G)
  · intro k
    rw [seq_periodic_multiple p l a F q, mul_comm p q,seq_periodic_multiple q m a G p]
  · exact crt_full_mean_product p q l m hpq hl hm F G a

-- Source observable: shifted fractional residue of Lk/s, represented by
-- ZMod s. The shift is any integer, in particular 0 or -1.
noncomputable def residueStat (L s : ℕ) (σ : ℤ) (α : ℝ) (k : ℕ) : ℝ :=
  if ((↑(L*k) + (σ:ZMod s)).val : ℝ)/s < α then 1 else 0

noncomputable def compressedStat (L s : ℕ) (σ : ℤ) (α : ℝ) (z : ZMod (period L s)) : ℝ :=
  if ((↑(L.gcd s*z.val) + (σ:ZMod s)).val : ℝ)/s < α then 1 else 0

theorem residueStat_compressed (L s : ℕ) (σ : ℤ) (α : ℝ) (k : ℕ) :
    residueStat L s σ α k =
      compressedStat L s σ α ((reduced L s*k : ℕ) : ZMod (period L s)) := by
  unfold residueStat compressedStat
  rw [ZMod.val_natCast,←residue_compression]
  rw [ZMod.natCast_mod]

theorem compressedStat_unit (L s : ℕ) (σ : ℤ) (α : ℝ) (z : ZMod (period L s)) :
    0≤compressedStat L s σ α z ∧ compressedStat L s σ α z≤1 := by
  unfold compressedStat
  split <;> norm_num

-- Exact covariance estimate on the actual shifted residue indicators over
-- any K consecutive multiplier integers when reduced periods are coprime.
theorem shifted_residue_covariance (L s r a K : ℕ) (hs : 0<s) (hr : 0<r) (hK : 0<K)
    (h : (period L s).Coprime (period L r)) (σ τ : ℤ) (α β : ℝ) :
    |mean (fun k=>residueStat L s σ α (a+k)*residueStat L r τ β (a+k)) K -
      mean (fun k=>residueStat L s σ α (a+k)) K*mean (fun k=>residueStat L r τ β (a+k)) K| ≤
    ((period L s*period L r+period L s+period L r : ℕ):ℝ)/K := by
  letI : NeZero (period L s) := ⟨ne_of_gt (period_pos L s hs)⟩
  letI : NeZero (period L r) := ⟨ne_of_gt (period_pos L r hr)⟩
  simp_rw [residueStat_compressed]
  exact crt_covariance_bound (period L s) (period L r) (reduced L s) (reduced L r) K
    h (reduced_coprime L s hs) (reduced_coprime L r hr) hK
    (compressedStat L s σ α) (compressedStat L r τ β) a
    (compressedStat_unit L s σ α) (compressedStat_unit L r τ β)

noncomputable def gridIndicator (d : ℕ) (δ α : ℝ) (j : ℕ) : ℝ :=
  if (j:ℝ)/d+δ<α then 1 else 0

theorem grid_mean_error (d : ℕ) (hd : 0<d) (δ α : ℝ)
    (hδ : 0≤δ) (hδ' : δ<1/(d:ℝ)) (hα : 0≤α) (hα' : α≤1) :
    |mean (gridIndicator d δ α) d-α|≤1/(d:ℝ) := by
  have hdp : 0<(d:ℝ) := by positivity
  let T := (α-δ)*(d:ℝ)
  have hT : T≤d := by dsimp [T]; nlinarith [mul_le_mul_of_nonneg_right (show α-δ≤1 by linarith) (le_of_lt hdp)]
  have hceil : ⌈T⌉₊≤d := Nat.ceil_le.mpr hT
  have hf : (Finset.range d).filter (fun j : ℕ =>(j:ℝ)/d+δ<α)=Finset.range ⌈T⌉₊ := by
    ext j
    simp only [Finset.mem_filter,Finset.mem_range,Nat.lt_ceil]
    have he : (j:ℝ)/d+δ<α ↔ (j:ℝ)<T := by
      dsimp [T]
      rw [←lt_sub_iff_add_lt,div_lt_iff₀ hdp]
    rw [he]
    constructor
    · exact And.right
    · intro h
      exact ⟨lt_of_lt_of_le (Nat.lt_ceil.mpr h) hceil,h⟩
  have hm : mean (gridIndicator d δ α) d=(⌈T⌉₊:ℝ)/d := by
    unfold mean gridIndicator
    rw [Finset.sum_boole,hf,Finset.card_range]
  rw [hm]
  apply abs_le.mpr
  have hδd : δ*(d:ℝ)<1 := (lt_div_iff₀ hdp).mp hδ'
  have hlow : T≤(⌈T⌉₊:ℝ) := Nat.le_ceil _
  have hhigh : (⌈T⌉₊:ℝ)≤α*d+1 := by
    by_cases ht : 0≤T
    · have hh := Nat.ceil_lt_add_one ht
      dsimp [T] at hh
      nlinarith [mul_nonneg hδ (le_of_lt hdp)]
    · rw [Nat.ceil_eq_zero.mpr (le_of_not_ge ht),Nat.cast_zero]
      positivity
  constructor
  · apply (neg_le_sub_iff_le_add.mpr ?_)
    have h : α≤(⌈T⌉₊:ℝ)/d+1/d := by
      rw [←add_div]
      apply (le_div_iff₀ hdp).2
      dsimp [T] at hlow
      linarith
    linarith
  · have hh : (⌈T⌉₊:ℝ)/d ≤ α+1/d := by
      rw [← (mul_div_cancel_right₀ α (ne_of_gt hdp)),←add_div]
      exact (div_le_div_iff_of_pos_right hdp).2 hhigh
    linarith

theorem gcd_mul_period (L s : ℕ) : L.gcd s*period L s=s := by
  unfold period
  rw [mul_comm,Nat.div_mul_cancel (Nat.gcd_dvd_right L s)]

theorem compressed_zero_grid (L s : ℕ) (hs : 0<s) (α : ℝ)
    (z : ZMod (period L s)) :
    compressedStat L s 0 α z=gridIndicator (period L s) 0 α z.val := by
  letI : NeZero (period L s) := ⟨ne_of_gt (period_pos L s hs)⟩
  have hg := Nat.gcd_pos_of_pos_right L hs
  have hlt : L.gcd s*z.val<s := by
    exact (Nat.mul_lt_mul_of_pos_left (ZMod.val_lt z) hg).trans_eq (gcd_mul_period L s)
  unfold compressedStat gridIndicator
  simp only [Int.cast_zero,add_zero,ZMod.val_natCast,Nat.mod_eq_of_lt hlt]
  have he : (↑(L.gcd s*z.val):ℝ)/s=(z.val:ℝ)/period L s := by
    push_cast
    have h : (L.gcd s : ℝ)*period L s=s := by exact_mod_cast gcd_mul_period L s
    rw [←h]
    field_simp [show (L.gcd s:ℝ)≠0 by positivity,show (period L s:ℝ)≠0 by exact_mod_cast (ne_of_gt (period_pos L s hs))]
  rw [he]

theorem compressed_minus_grid (L s : ℕ) (hs : 0<s) (α : ℝ)
    (z : ZMod (period L s)) :
    compressedStat L s (-1) α (z+1) =
      gridIndicator (period L s) (((L.gcd s-1 : ℕ):ℝ)/s) α z.val := by
  letI : NeZero (period L s) := ⟨ne_of_gt (period_pos L s hs)⟩
  have hg := Nat.gcd_pos_of_pos_right L hs
  have hlt : L.gcd s*(z.val+1)-1<s := by
    have h1 := Nat.mul_le_mul_left (L.gcd s) (Nat.succ_le_of_lt (ZMod.val_lt z))
    rw [gcd_mul_period L s] at h1
    have hpos : 0<L.gcd s*(z.val+1) := Nat.mul_pos hg (Nat.succ_pos _)
    exact (Nat.sub_lt hpos (by decide)).trans_le h1
  have hcast : (↑(L.gcd s*(z+1).val):ZMod s) =
      (↑(L.gcd s*(z.val+1)):ZMod s) := by
    have hz : z+1=((z.val+1:ℕ):ZMod (period L s)) := by push_cast; rw [ZMod.natCast_zmod_val]
    rw [hz,ZMod.val_natCast,←Nat.mul_mod_mul_left,gcd_mul_period,ZMod.natCast_mod]
  have hsub : (↑(L.gcd s*(z.val+1)):ZMod s)-1 = (↑(L.gcd s*(z.val+1)-1):ZMod s) := by
    rw [Nat.cast_sub (Nat.succ_le_of_lt (Nat.mul_pos hg (Nat.succ_pos z.val))),Nat.cast_one]
  unfold compressedStat gridIndicator
  simp only [Int.cast_neg,Int.cast_one,←sub_eq_add_neg,hcast,hsub,ZMod.val_natCast,Nat.mod_eq_of_lt hlt]
  have he : (↑(L.gcd s*(z.val+1)-1):ℝ)/s =
      (z.val:ℝ)/period L s + (↑(L.gcd s-1):ℝ)/s := by
    rw [Nat.cast_sub (Nat.succ_le_of_lt (Nat.mul_pos hg (Nat.succ_pos z.val))),Nat.cast_sub (by omega : 1≤L.gcd s)]
    push_cast
    have h : (L.gcd s : ℝ)*period L s=s := by exact_mod_cast gcd_mul_period L s
    rw [←h]
    field_simp [show (L.gcd s:ℝ)≠0 by positivity,show (period L s:ℝ)≠0 by exact_mod_cast (ne_of_gt (period_pos L s hs))]
    ring
  rw [he]

theorem grid_sum_zmod (d : ℕ) [NeZero d] (δ α : ℝ) :
    (∑ z : ZMod d, gridIndicator d δ α z.val) =
      ∑ k∈Finset.range d, gridIndicator d δ α k := by
  rw [←full_period_sum d (fun z=>gridIndicator d δ α z.val) 0]
  apply Finset.sum_congr rfl
  intro k hk
  simp [ZMod.val_natCast,Nat.mod_eq_of_lt (Finset.mem_range.mp hk)]

theorem compressed_full_mean (L s a : ℕ) (hs : 0<s) (σ : ℤ) (hσ : σ=0 ∨ σ=-1)
    (α : ℝ) (hα : 0≤α) (hα' : α≤1) :
    |mean (fun k=>residueStat L s σ α (a+k)) (period L s)-α|≤1/(period L s:ℝ) := by
  let d:=period L s
  have hd : 0<d := period_pos L s hs
  letI : NeZero d := ⟨ne_of_gt hd⟩
  have hsum : (∑ k∈Finset.range d,residueStat L s σ α (a+k)) =
      ∑ z : ZMod d, compressedStat L s σ α z := by
    simp_rw [residueStat_compressed]
    exact full_affine_period d (reduced L s) (reduced_coprime L s hs) (compressedStat L s σ α) a
  unfold mean
  change |(∑ k∈Finset.range d,residueStat L s σ α (a+k))/(d:ℝ)-α|≤1/(d:ℝ)
  rw [hsum]
  rcases hσ with rfl|rfl
  · have hh : (∑ z : ZMod d,compressedStat L s 0 α z)=∑ z : ZMod d,gridIndicator d 0 α z.val := by
      apply Finset.sum_congr rfl
      intro z _
      exact compressed_zero_grid L s hs α z
    rw [hh,grid_sum_zmod d 0 α]
    exact grid_mean_error d hd 0 α (le_refl _) (by positivity) hα hα'
  · have hEq := Equiv.sum_comp (Equiv.addRight (1:ZMod d)) (compressedStat L s (-1) α)
    rw [←hEq]
    let δ := (↑(L.gcd s-1):ℝ)/s
    have hh : (∑ z : ZMod d,compressedStat L s (-1) α (z+1))=∑ z : ZMod d,gridIndicator d δ α z.val := by
      apply Finset.sum_congr rfl
      intro z _
      exact compressed_minus_grid L s hs α z
    change |(∑ z : ZMod d,compressedStat L s (-1) α (z+1))/(d:ℝ)-α|≤1/(d:ℝ)
    rw [hh,grid_sum_zmod d δ α]
    have hδ : 0≤δ := by dsimp [δ]; positivity
    have hδ' : δ<1/(d:ℝ) := by
      dsimp [δ,d]
      have hg := Nat.gcd_pos_of_pos_right L hs
      have he : (L.gcd s:ℝ)*period L s=s := by exact_mod_cast gcd_mul_period L s
      rw [div_lt_div_iff₀ (by positivity : 0<(s:ℝ)) (by positivity : 0<(d:ℝ))]
      change (↑(L.gcd s-1):ℝ)*period L s<1*(s:ℝ)
      rw [one_mul,Nat.cast_sub (by omega : 1≤L.gcd s),Nat.cast_one,←he]
      have hd' : (0:ℝ)<period L s := by exact_mod_cast hd
      nlinarith
    exact grid_mean_error d hd δ α hδ hδ' hα hα'

-- Actual finite mean of fractional residue indicators, all consecutive starts,
-- both signs and all interior thresholds.
theorem shifted_residue_mean_error (L s a K : ℕ) (hs : 0<s) (hK : 0<K)
    (σ : ℤ) (hσ : σ=0 ∨ σ=-1) (α : ℝ) (hα : 0≤α) (hα' : α≤1) :
    |mean (fun k=>residueStat L s σ α (a+k)) K-α|≤
      1/(period L s:ℝ)+(period L s:ℝ)/K := by
  let f := fun k=>residueStat L s σ α (a+k)
  have hf : ∀ k, f k=seq (period L s) (reduced L s) a (compressedStat L s σ α) k :=
    fun k=>residueStat_compressed L s σ α (a+k)
  have hper (k : ℕ) : f (k+period L s)=f k := by
    rw [hf,hf,seq_periodic]
  have hunit (k : ℕ) : 0≤f k ∧ f k≤1 := by
    rw [hf]; exact compressedStat_unit _ _ _ _ _
  have h1 := periodic_mean_error f (period L s) K (period_pos L s hs) hK hper hunit
  have h2 := compressed_full_mean L s a hs σ hσ α hα hα'
  change |mean f K-α|≤_
  rw [show mean f K-α=(mean f K-mean f (period L s))+(mean f (period L s)-α) by ring]
  calc
    _ ≤ |mean f K-mean f (period L s)|+|mean f (period L s)-α| := abs_add_le _ _
    _ ≤ _ := by linarith

noncomputable def covariance (f g : ℕ→ℝ) (K : ℕ) : ℝ :=
  mean (fun k=>f k*g k) K-mean f K*mean g K

noncomputable def weightedSum {ι : Type*} (I : Finset ι) (w : ι→ℝ)
    (F : ι→ℕ→ℝ) (k : ℕ) : ℝ := ∑ i∈I,w i*F i k

theorem mean_weighted {ι : Type*} (I : Finset ι) (w : ι→ℝ) (F : ι→ℕ→ℝ) (K : ℕ) :
    mean (weightedSum I w F) K=∑ i∈I,w i*mean (F i) K := by
  unfold mean weightedSum
  rw [Finset.sum_comm,Finset.sum_div]
  apply Finset.sum_congr rfl
  intro i _
  rw [←Finset.mul_sum]
  ring

theorem variance_expand {ι : Type*} (I : Finset ι) (w : ι→ℝ) (F : ι→ℕ→ℝ) (K : ℕ) :
    covariance (weightedSum I w F) (weightedSum I w F) K =
    ∑ i∈I, ∑ j∈I, w i*w j*covariance (F i) (F j) K := by
  have h (k : ℕ) : weightedSum I w F k*weightedSum I w F k =
      weightedSum I w (fun i k=>weightedSum I w (fun j k=>F i k*F j k) k) k := by
    unfold weightedSum
    rw [Finset.sum_mul]
    apply Finset.sum_congr rfl
    intro i _
    rw [Finset.mul_sum,Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro j _
    ring
  unfold covariance
  simp_rw [h,mean_weighted,Finset.sum_mul,Finset.mul_sum]
  rw [←Finset.sum_sub_distrib]
  apply Finset.sum_congr rfl
  intro i _
  rw [←Finset.sum_sub_distrib]
  apply Finset.sum_congr rfl
  intro j _
  ring

-- Exact weighted variance control: independent-period pairs incur ε,
-- exceptional pairs incur at most one. No probability distribution
-- abstraction is needed: means are literal averages over K integers.
theorem weighted_variance_bound {ι : Type*} (I : Finset ι) (w : ι→ℝ)
    (F : ι→ℕ→ℝ) (K : ℕ) (bad : ι→ι→Prop) [DecidableRel bad]
    (ε : ℝ) (hε : 0≤ε) (hw : ∀ i∈I,0≤w i)
    (hgood : ∀ i∈I,∀ j∈I,¬bad i j→covariance (F i) (F j) K≤ε)
    (hbad : ∀ i∈I,∀ j∈I,bad i j→covariance (F i) (F j) K≤1) :
    covariance (weightedSum I w F) (weightedSum I w F) K ≤
      ε*(∑ i∈I,w i)^2 + ∑ i∈I, ∑ j∈I, if bad i j then w i*w j else 0 := by
  rw [variance_expand]
  have h := Finset.sum_le_sum (s:=I) (fun i hi=>Finset.sum_le_sum (s:=I) (fun j hj=>show
      w i*w j*covariance (F i) (F j) K ≤ ε*(w i*w j)+(if bad i j then w i*w j else 0) from by
    by_cases hb : bad i j
    · rw [if_pos hb]
      nlinarith [mul_le_mul_of_nonneg_left (hbad i hi j hj hb) (mul_nonneg (hw i hi) (hw j hj)),
        mul_nonneg hε (mul_nonneg (hw i hi) (hw j hj))]
    · rw [if_neg hb,add_zero,mul_comm ε]
      exact mul_le_mul_of_nonneg_left (hgood i hi j hj hb) (mul_nonneg (hw i hi) (hw j hj))))
  refine h.trans_eq ?_
  simp_rw [Finset.sum_add_distrib,←Finset.mul_sum]
  rw [←Finset.sum_mul]
  ring

end Saffari

#print axioms Saffari.reduced_coprime
#print axioms Saffari.period_pos
#print axioms Saffari.residue_compression
#print axioms Saffari.affine_sum
#print axioms Saffari.finEquiv_natCast
#print axioms Saffari.full_period_sum
#print axioms Saffari.full_affine_period
#print axioms Saffari.crt_natCast
#print axioms Saffari.crt_period_product
#print axioms Saffari.periodic_prefix
#print axioms Saffari.mean_unit
#print axioms Saffari.periodic_mean_error
#print axioms Saffari.seq_periodic
#print axioms Saffari.seq_periodic_multiple
#print axioms Saffari.crt_full_mean_product
#print axioms Saffari.product_mean_error
#print axioms Saffari.crt_covariance_bound
#print axioms Saffari.residueStat_compressed
#print axioms Saffari.compressedStat_unit
#print axioms Saffari.shifted_residue_covariance
#print axioms Saffari.grid_mean_error
#print axioms Saffari.gcd_mul_period
#print axioms Saffari.compressed_zero_grid
#print axioms Saffari.compressed_minus_grid
#print axioms Saffari.grid_sum_zmod
#print axioms Saffari.compressed_full_mean
#print axioms Saffari.shifted_residue_mean_error
#print axioms Saffari.mean_weighted
#print axioms Saffari.variance_expand
#print axioms Saffari.weighted_variance_bound
