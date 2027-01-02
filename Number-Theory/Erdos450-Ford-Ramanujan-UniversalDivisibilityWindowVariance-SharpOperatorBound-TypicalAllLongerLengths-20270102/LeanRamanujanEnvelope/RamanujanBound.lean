import FourierOrbit
import Mathlib.NumberTheory.ArithmeticFunction.Moebius

noncomputable section

namespace DivisorWindow
open BigOperators Finset
open scoped ArithmeticFunction.Moebius

def ramOne (d : ℕ) : ℂ :=
  if h : d=0 then 0 else
    letI : NeZero d := ⟨h⟩
    ∑ u : (ZMod d)ˣ,chi (u:ZMod d)

theorem ramOne_eq (d : ℕ) [NeZero d] :
    ramOne d=∑ u : (ZMod d)ˣ,chi (u:ZMod d) := by
  simp [ramOne,NeZero.ne d]

theorem class_char_sum (g d : ℕ) [NeZero d] [NeZero (g*d)] (hg : 0<g) :
    ∑ k∈classes (P:=g*d) g,chi k=ramOne d := by
  rw [class_eq_image g d hg,Finset.sum_image (liftPrimitive_injective g d hg).injOn,ramOne_eq]
  apply Finset.sum_congr rfl
  intro u hu
  simpa using chi_lift g d hg u 1

theorem class_char_sum_div (P g : ℕ) [NeZero P] (hg : g∣P) :
    ∑ k∈classes (P:=P) g,chi k=ramOne (P/g) := by
  obtain ⟨d,rfl⟩ := hg
  have hgd : 0<g ∧ 0<d := by
    constructor <;> apply Nat.pos_of_ne_zero <;> intro h <;> exact NeZero.ne (g*d) (by simp [h])
  letI : NeZero d := ⟨hgd.2.ne'⟩
  rw [class_char_sum g d hgd.1,Nat.mul_div_cancel_left _ hgd.1]

theorem sum_ramOne (d : ℕ) (hd : 0<d) :
    ∑ e∈d.divisors,ramOne e=if d=1 then 1 else 0 := by
  letI : NeZero d := ⟨hd.ne'⟩
  rw [← Nat.sum_div_divisors d ramOne]
  have hh : (∑ k : ZMod d,chi k)=∑ g∈d.divisors, ∑ k∈classes (P:=d) g,chi k := by
    symm
    exact Finset.sum_fiberwise_of_maps_to
      (g:=fun k : ZMod d=>k.val.gcd d)
      (fun k _=>Nat.mem_divisors.mpr ⟨Nat.gcd_dvd_right _ _,hd.ne'⟩) chi
  have hh' : (∑ g∈d.divisors,∑ k∈classes (P:=d) g,chi k)=∑ g∈d.divisors,ramOne (d/g) := by
    apply Finset.sum_congr rfl
    intro g hg
    exact class_char_sum_div d g (Nat.mem_divisors.mp hg).1
  rw [← hh',← hh]
  have hs := chi_sum (1:ZMod d)
  simp only [one_mul] at hs
  rw [hs]
  have hzero : (1:ZMod d)=0 ↔ d=1 := by
    constructor
    · intro h
      have hv := congrArg ZMod.val h
      rw [← Nat.cast_one,ZMod.val_natCast,ZMod.val_zero] at hv
      exact Nat.eq_one_of_dvd_one (Nat.dvd_of_mod_eq_zero hv)
    · rintro rfl; exact Subsingleton.elim _ _
  rw [if_congr hzero rfl rfl]
  split <;> simp_all

theorem ramOne_moebius (d : ℕ) (hd : 0<d) :
    ramOne d=(ArithmeticFunction.moebius d:ℂ) := by
  have h := ArithmeticFunction.sum_eq_iff_sum_mul_moebius_eq.mp sum_ramOne d hd
  rw [← h]
  simp_rw [mul_ite,mul_one,mul_zero]
  have he : (d,1)∈d.divisorsAntidiagonal := by simp [Nat.mem_divisorsAntidiagonal,hd.ne']
  rw [← Finset.sum_erase_add _ _ he]
  have hz : (∑ x∈d.divisorsAntidiagonal.erase (d,1),if x.2=1 then (ArithmeticFunction.moebius x.1:ℂ) else 0)=0 := by
    apply Finset.sum_eq_zero
    intro x hx
    split
    next hx2 =>
      have hm := (Nat.mem_divisorsAntidiagonal.mp (Finset.mem_erase.mp hx).2).1
      have heq : x=(d,1) := by apply Prod.ext <;> simp_all
      exact ((Finset.mem_erase.mp hx).1 heq).elim
    next => rfl
  simp [hz]

theorem ramOne_abs (d : ℕ) (hd : 0<d) : ‖ramOne d‖≤1 := by
  rw [ramOne_moebius d hd]
  rcases ArithmeticFunction.moebius_eq_or d with h|h|h <;> simp [h]

end DivisorWindow

namespace DivisorWindow
open BigOperators Finset

theorem sum_surjective_group {G H : Type*} [Group G] [Group H] [Fintype G] [Fintype H]
    (f : G→*H) (hf : Function.Surjective f) (b : H→ℂ) :
    (Fintype.card H:ℂ)*(∑ u:G,b (f u))=(Fintype.card G:ℂ)*(∑ v:H,b v) := by
  classical
  have hs (v : H) : (∑ u:G,b (v*f u))=∑ u:G,b (f u) := by
    obtain ⟨w,rfl⟩ := hf v
    exact Fintype.sum_equiv (Equiv.mulLeft w) _ _ (fun x=>by simp)
  calc
    _ = ∑ v:H,∑ u:G,b (v*f u) := by simp [hs,nsmul_eq_mul]
    _ = ∑ u:G,∑ v:H,b (v*f u) := Finset.sum_comm
    _ = _ := by
      have hh (u : G) : (∑ v:H,b (v*f u))=∑ v:H,b v :=
        Fintype.sum_equiv (Equiv.mulRight (f u)) _ _ (fun x=>rfl)
      simp [hh,nsmul_eq_mul]

def ramSum {d : ℕ} [NeZero d] (k : ZMod d) : ℂ :=
  ∑ u : (ZMod d)ˣ,chi ((u:ZMod d)*k)

theorem ramSum_unit {d : ℕ} [NeZero d] (k : ZMod d) (v : (ZMod d)ˣ) :
    ramSum ((v:ZMod d)*k)=ramSum k := by
  unfold ramSum
  apply Fintype.sum_equiv (Equiv.mulRight v)
  intro u
  simp [mul_assoc]

theorem ramSum_gcd {d : ℕ} [NeZero d] (x y : ZMod d) (h : x.val.gcd d=y.val.gcd d) :
    ramSum x=ramSum y := by
  obtain ⟨u,rfl⟩ := (gcd_orbit x y).mp h
  exact (ramSum_unit x u).symm

theorem chi_unit_reduce (g q : ℕ) [NeZero q] [NeZero (g*q)] (hg : 0<g)
    (u : (ZMod (g*q))ˣ) :
    chi ((u:ZMod (g*q))*(g:ZMod (g*q))) =
      chi ((ZMod.unitsMap (dvd_mul_left q g) u: (ZMod q)ˣ):ZMod q) := by
  rw [ZMod.unitsMap_val,ZMod.cast_eq_val,← ZMod.natCast_zmod_val (u:ZMod (g*q)),← Nat.cast_mul,chi_nat,chi_nat]
  simp only [ZMod.natCast_zmod_val]
  congr 1
  push_cast
  field_simp [Nat.cast_ne_zero.mpr hg.ne',NeZero.ne (q:ℂ)]

theorem ramSum_reduced (g q : ℕ) [NeZero q] [NeZero (g*q)] (hg : 0<g) :
    (q.totient:ℂ)*ramSum (g:ZMod (g*q)) =
      ((g*q).totient:ℂ)*ramOne q := by
  have hs := sum_surjective_group (ZMod.unitsMap (dvd_mul_left q g))
    (ZMod.unitsMap_surjective (dvd_mul_left q g)) (fun u=>chi (u:ZMod q))
  rw [ZMod.card_units_eq_totient,ZMod.card_units_eq_totient] at hs
  unfold ramSum
  simp_rw [chi_unit_reduce g q hg]
  rw [ramOne_eq]
  exact hs

theorem ramSum_divisor {d g : ℕ} [NeZero d] (hg : 0<g) (hd : g∣d) :
    ((d/g).totient:ℂ)*ramSum (g:ZMod d)=(d.totient:ℂ)*ramOne (d/g) := by
  obtain ⟨q,rfl⟩ := hd
  have hq0 : q≠0 := by intro h; exact NeZero.ne (g*q) (by simp [h])
  letI : NeZero q := ⟨hq0⟩
  rw [Nat.mul_div_cancel_left _ hg]
  exact ramSum_reduced g q hg

theorem ramSum_exact {d : ℕ} [NeZero d] (k : ZMod d) :
    ((d/(k.val.gcd d)).totient:ℂ)*ramSum k =
      (d.totient:ℂ)*ramOne (d/(k.val.gcd d)) := by
  let g := k.val.gcd d
  have hg : 0<g := Nat.gcd_pos_of_pos_right _ (NeZero.pos d)
  have hd : g∣d := Nat.gcd_dvd_right _ _
  have he : k.val.gcd d=(g:ZMod d).val.gcd d := (gcd_cast_divisor g hd).symm
  rw [ramSum_gcd k _ he]
  change ((d/g).totient:ℂ)*ramSum (g:ZMod d)=(d.totient:ℂ)*ramOne (d/g)
  exact ramSum_divisor hg hd

theorem ramSum_bound {d : ℕ} [NeZero d] (k : ZMod d) :
    ‖ramSum k‖ ≤ (d.totient:ℝ)/((d/(k.val.gcd d)).totient:ℝ) := by
  let q := d/(k.val.gcd d)
  have hg : 0<k.val.gcd d := Nat.gcd_pos_of_pos_right _ (NeZero.pos d)
  have hq : 0<q := Nat.div_pos (Nat.gcd_le_right _ (NeZero.pos d)) hg
  have hqp : 0<(q.totient:ℝ) := by exact_mod_cast Nat.totient_pos.mpr hq
  have hdp : 0≤(d.totient:ℝ) := by positivity
  have h := congrArg norm (ramSum_exact k)
  rw [Complex.norm_mul,Complex.norm_mul,Complex.norm_natCast,Complex.norm_natCast] at h
  change (q.totient:ℝ)*‖ramSum k‖=(d.totient:ℝ)*‖ramOne q‖ at h
  change ‖ramSum k‖≤(d.totient:ℝ)/(q.totient:ℝ)
  apply (le_div_iff₀ hqp).mpr
  nlinarith [mul_le_mul_of_nonneg_left (ramOne_abs q hq) hdp]

end DivisorWindow

namespace DivisorWindow
open BigOperators Finset
variable {d : ℕ} [NeZero d]

theorem raw_unit_double (L : ℕ) :
    (∑ u : (ZMod d)ˣ,Complex.normSq (rawKernel L (u:ZMod d))) =
      ∑ a∈Finset.range L,∑ b∈Finset.range L,
        (ramSum (((b:ZMod d)-(a:ZMod d)))).re := by
  have h : ((∑ u : (ZMod d)ˣ,Complex.normSq (rawKernel L (u:ZMod d))):ℂ) =
      ∑ a∈Finset.range L,∑ b∈Finset.range L,
        ramSum (((b:ZMod d)-(a:ZMod d))) := by
    simp only [← Complex.mul_conj,rawKernel,map_sum,Finset.sum_mul,Finset.mul_sum]
    rw [Finset.sum_comm]
    apply Finset.sum_congr rfl
    intro a ha
    rw [Finset.sum_comm]
    apply Finset.sum_congr rfl
    intro b hb
    unfold ramSum
    apply Finset.sum_congr rfl
    intro u hu
    rw [chi_star,← chi_add]
    congr 1
    push_cast
    ring
  simpa [Complex.re_sum] using congrArg Complex.re h

theorem ramSum_zero : ramSum (0:ZMod d)=(d.totient:ℂ) := by
  simp [ramSum,chi,AddChar.map_zero_eq_one,ZMod.card_units_eq_totient]

omit [NeZero d] in
theorem gcd_neg (x : ZMod d) : (-x).val.gcd d=x.val.gcd d := by
  simpa using gcd_unit_mul (-1:(ZMod d)ˣ) x

omit [NeZero d] in
theorem small_difference_gcd (L : ℕ) (hLd : L≤d) (a b : ℕ) (ha : a<L) (hb : b<L) (hne : a≠b) :
    (((b:ZMod d)-(a:ZMod d))).val.gcd d≤L := by
  by_cases hab : a≤b
  · have hlt : b-a<d := by omega
    rw [← Nat.cast_sub hab,ZMod.val_natCast_of_lt hlt]
    exact (Nat.gcd_le_left d (by omega)).trans (by omega)
  · have hba : b≤a := by omega
    rw [show (b:ZMod d)-(a:ZMod d)= -((a:ZMod d)-(b:ZMod d)) by ring,gcd_neg,
      ← Nat.cast_sub hba,ZMod.val_natCast_of_lt (by omega : a-b<d)]
    exact (Nat.gcd_le_left d (by omega)).trans (by omega)

omit [NeZero d] in
theorem denominator_large (L : ℕ) (hLd : L≤d) (hd : L*L<d)
    (a b : ℕ) (ha : a<L) (hb : b<L) (hne : a≠b) :
    L<d / ((((b:ZMod d)-(a:ZMod d))).val.gcd d) := by
  let g := (((b:ZMod d)-(a:ZMod d))).val.gcd d
  have hg : g≤L := small_difference_gcd L hLd a b ha hb hne
  have he : d/g*g=d := Nat.div_mul_cancel (Nat.gcd_dvd_right _ _)
  change L<d/g
  by_contra H
  have hq : d/g≤L := by omega
  have hh := Nat.mul_le_mul hq hg
  omega

theorem primitive_large_bound (L : ℕ) (hL : 0<L) (hd : L*L<d)
    (B : ℝ) (hB : ∀ q : ℕ,L<q → (1:ℝ)/(q.totient:ℝ)≤B) :
    primitiveEnergy d L≤1/(L:ℝ)+B*((L:ℝ)-1)/(L:ℝ) := by
  have hLd : L≤d := by nlinarith
  have hp : 0<(d.totient:ℝ) := by exact_mod_cast Nat.totient_pos.mpr (NeZero.pos d)
  have hl : 0<(L:ℝ) := by exact_mod_cast hL
  have hterm (a b : ℕ) (ha : a<L) (hb : b<L) (hne : a≠b) :
      (ramSum ((b:ZMod d)-(a:ZMod d))).re≤(d.totient:ℝ)*B := by
    have hq := denominator_large L hLd hd a b ha hb hne
    have hh := hB _ hq
    have hram := ramSum_bound ((b:ZMod d)-(a:ZMod d))
    have hmul := mul_le_mul_of_nonneg_left hh hp.le
    rw [mul_one_div] at hmul
    exact (Complex.re_le_norm _).trans (hram.trans hmul)
  have hsum : (∑ u : (ZMod d)ˣ,Complex.normSq (rawKernel L (u:ZMod d))) ≤
      (L:ℝ)*((d.totient:ℝ)+((L:ℝ)-1)*(d.totient:ℝ)*B) := by
    rw [raw_unit_double]
    calc
      _ ≤ ∑ a∈Finset.range L,((d.totient:ℝ)+((L:ℝ)-1)*(d.totient:ℝ)*B) := by
        apply Finset.sum_le_sum
        intro a ha
        rw [← Finset.sum_erase_add _ _ ha,sub_self,ramSum_zero]
        have hle : (∑ b∈(Finset.range L).erase a,(ramSum ((b:ZMod d)-(a:ZMod d))).re)≤
            ∑ _b∈(Finset.range L).erase a,(d.totient:ℝ)*B := by
          apply Finset.sum_le_sum
          intro b hb
          exact hterm a b (Finset.mem_range.mp ha) (Finset.mem_range.mp (Finset.mem_erase.mp hb).2) (Finset.mem_erase.mp hb).1.symm
        rw [Finset.sum_const,Finset.card_erase_of_mem ha,Finset.card_range,nsmul_eq_mul] at hle
        have hcast : ((L-1:ℕ):ℝ)=(L:ℝ)-1 := by rw [Nat.cast_sub (by omega : 1≤L),Nat.cast_one]
        rw [hcast] at hle
        simp only [Complex.natCast_re]
        linarith
      _ = _ := by simp [nsmul_eq_mul]; ring
  unfold primitiveEnergy
  simp_rw [kernel_raw L hL]
  rw [← Finset.sum_div]
  apply (div_le_iff₀ hp).mpr
  apply (div_le_iff₀ (sq_pos_of_pos hl)).mpr
  convert hsum using 1
  field_simp [hl.ne']

end DivisorWindow

namespace DivisorWindow
open BigOperators Finset

theorem primitive_uniform (d L : ℕ) [NeZero d] (hd : 1<d) (hL : 0<L)
    (C : ℝ) (hC : 0≤C)
    (hsmall : ∀ e : ℕ,1<e → e≤L*L → (e:ℝ)/(e.totient:ℝ)≤C)
    (hlarge : ∀ q : ℕ,L<q → (1:ℝ)/(q.totient:ℝ)≤C/(L:ℝ)) :
    primitiveEnergy d L≤(1+C)/(L:ℝ) := by
  have hp : 0<(d.totient:ℝ) := by exact_mod_cast Nat.totient_pos.mpr (NeZero.pos d)
  have hl : 0<(L:ℝ) := by exact_mod_cast hL
  by_cases hLd : d≤L
  · have hh := primitive_small_bound d L hd hL
    have hdsq : d≤L*L := hLd.trans (by nlinarith)
    have hc := (div_le_iff₀ hp).mp (hsmall d hd hdsq)
    have hdl : (d:ℝ)≤L := by exact_mod_cast hLd
    apply hh.trans
    apply (le_div_iff₀ hl).mpr
    rw [div_mul_eq_mul_div]
    apply (div_le_iff₀ (mul_pos hp (sq_pos_of_pos hl))).mpr
    have h2 := mul_le_mul_of_nonneg_right hdl (mul_nonneg (mul_nonneg hC hp.le) hl.le)
    nlinarith [mul_le_mul_of_nonneg_right hc (mul_nonneg (show 0≤(d:ℝ) by positivity) hl.le),
      mul_nonneg hp.le (sq_nonneg (L:ℝ))]
  · by_cases hs : d≤L*L
    · have hh := primitive_middle_bound d L hL (by omega)
      have hc := (div_le_iff₀ hp).mp (hsmall d hd hs)
      apply hh.trans
      apply (le_div_iff₀ hl).mpr
      rw [div_mul_eq_mul_div]
      apply (div_le_iff₀ (mul_pos hp hl)).mpr
      nlinarith [mul_le_mul_of_nonneg_right hc hl.le,mul_nonneg hp.le hl.le]
    · have hh := primitive_large_bound (d:=d) L hL (by omega) (C/(L:ℝ)) hlarge
      apply hh.trans
      apply (le_div_iff₀ hl).mpr
      field_simp [hl.ne']
      nlinarith [mul_nonneg hC hl.le]

theorem universal_from_totient_envelope {P : ℕ} [NeZero P] (L : ℕ) (hL : 0<L)
    (C : ℝ) (hC : 0≤C)
    (hsmall : ∀ e : ℕ,1<e → e≤L*L → (e:ℝ)/(e.totient:ℝ)≤C)
    (hlarge : ∀ q : ℕ,L<q → (1:ℝ)/(q.totient:ℝ)≤C/(L:ℝ))
    (f : ZMod P→ℂ) (hf : GcdEven f) :
    avgNormSq (fun x=>win L f x-mean f)≤((1+C)/(L:ℝ))*variance f := by
  apply orbit_bound L hL _ _ f hf
  intro g hg hne
  obtain ⟨d,hP⟩ := hg
  have hgd : 0<g ∧ 0<d := by
    constructor <;> apply Nat.pos_of_ne_zero <;> intro h <;> exact NeZero.ne P (by simp [hP,h])
  have hd : 1<d := by
    by_contra h
    have : d=1 := by omega
    exact hne (by simp [hP,this])
  subst P
  letI : NeZero d := ⟨hgd.2.ne'⟩
  rw [orbitEnergy_primitive g d hgd.1 L]
  exact primitive_uniform d L hd hL C hC hsmall hlarge

end DivisorWindow

#print axioms DivisorWindow.ramOne_eq
#print axioms DivisorWindow.class_char_sum
#print axioms DivisorWindow.class_char_sum_div
#print axioms DivisorWindow.sum_ramOne
#print axioms DivisorWindow.ramOne_moebius
#print axioms DivisorWindow.ramOne_abs
#print axioms DivisorWindow.sum_surjective_group
#print axioms DivisorWindow.ramSum_unit
#print axioms DivisorWindow.ramSum_gcd
#print axioms DivisorWindow.chi_unit_reduce
#print axioms DivisorWindow.ramSum_reduced
#print axioms DivisorWindow.ramSum_divisor
#print axioms DivisorWindow.ramSum_exact
#print axioms DivisorWindow.ramSum_bound
#print axioms DivisorWindow.raw_unit_double
#print axioms DivisorWindow.ramSum_zero
#print axioms DivisorWindow.gcd_neg
#print axioms DivisorWindow.small_difference_gcd
#print axioms DivisorWindow.denominator_large
#print axioms DivisorWindow.primitive_large_bound
#print axioms DivisorWindow.primitive_uniform
#print axioms DivisorWindow.universal_from_totient_envelope
