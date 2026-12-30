import MixedWord
import Mathlib.Data.Nat.Multiplicity
open scoped BigOperators commutatorElement
noncomputable section
namespace MixedWord
universe u v
variable {F:Type u} [CommRing F]

theorem ut_pow_coordinates (x:UT4 F) (n:ℕ):
    x^n=⟨(n:F)*x.a,(n:F)*x.b+(n.choose 2:F)*x.a*x.d,
    (n:F)*x.c+(n.choose 2:F)*(x.a*x.e+x.b*x.f)+(n.choose 3:F)*x.a*x.d*x.f,
    (n:F)*x.d,(n:F)*x.e+(n.choose 2:F)*x.d*x.f,(n:F)*x.f⟩:=by
  induction n with
  | zero => change unitUT F=_; simp [unitUT]
  | succ n ih =>
    rw [pow_succ,ih]
    change prodUT _ x=_
    have h2:(n+1).choose 2=n.choose 2+n:=by
      rw [Nat.choose_succ_succ]; simp [Nat.choose_one_right,add_comm]
    have h3:(n+1).choose 3=n.choose 3+n.choose 2:=by
      rw [Nat.choose_succ_succ]; ring
    rw [h2,h3]
    push_cast
    ext <;> simp [prodUT] <;> ring

theorem ut_pow_prime_pow (p s:ℕ) (hp:Nat.Prime p) (hs:0<s) (hsize:3<p^s)
    (x:UT4 (ZMod p)):x^(p^s)=1:=by
  have h1:(p^s:ℕ)≠0:=pow_ne_zero _ hp.ne_zero
  have h2:p∣(p^s).choose 2:=hp.dvd_choose_pow (by norm_num) (by omega)
  have h3:p∣(p^s).choose 3:=hp.dvd_choose_pow (by norm_num) (by omega)
  have hcast:(p:ZMod p)=0:=ZMod.natCast_self p
  have hz:(↑(p^s):ZMod p)=0:=by rw [Nat.cast_pow,hcast,zero_pow (by omega)]
  have hz2:(↑((p^s).choose 2):ZMod p)=0:=by
    obtain ⟨a,ha⟩:=h2
    rw [ha,Nat.cast_mul,hcast,zero_mul]
  have hz3:(↑((p^s).choose 3):ZMod p)=0:=by
    obtain ⟨a,ha⟩:=h3
    rw [ha,Nat.cast_mul,hcast,zero_mul]
  rw [ut_pow_coordinates,hz,hz2,hz3]
  change _=unitUT (ZMod p)
  simp [unitUT]

section ShiftExponent
variable {G:Type u} {T:Type v} [Group G] [AddCommGroup T]
theorem pow_shift (x:Wreath G T) (n:ℕ):(x^n).shift=n•x.shift:=by
  induction n with
  | zero => rw [pow_zero,zero_nsmul]; rfl
  | succ n ih =>
    rw [pow_succ]
    change (x^n).shift+x.shift=(n+1)•x.shift
    rw [ih,succ_nsmul]

theorem base_zero_pow (x:Wreath G T) (hx:x.shift=0) (n:ℕ) (i:T):
    (x^n).base i=(x.base i)^n:=by
  induction n with
  | zero => rw [pow_zero,pow_zero]; rfl
  | succ n ih =>
    rw [pow_succ,pow_succ]
    rw [base_mul_zero _ _ (by rw [pow_shift,hx,nsmul_zero]),ih]

theorem wreath_exponent_bound (x:Wreath G T) (m n:ℕ)
    (hT:m•x.shift=0) (hG:∀g:G,g^n=1):
    x^(m*n)=1:=by
  rw [pow_mul]
  apply Wreath.ext
  · funext i
    rw [base_zero_pow _ (by rw [pow_shift,hT]),hG]
    rfl
  · rw [pow_shift,pow_shift,hT,nsmul_zero]
    rfl
end ShiftExponent

theorem wreath_prime_exponent {T:Type v} [AddCommGroup T] (p s:ℕ)
    (hp:Nat.Prime p) (hs:0<s) (hsize:3<p^s)
    (hT:∀t:T,p•t=0) (x:Wreath (UT4 (ZMod p)) T):
    x^(p^(s+1))=1:=by
  rw [pow_succ']
  exact wreath_exponent_bound x p (p^s) (hT _) (ut_pow_prime_pow p s hp hs hsize)

def ElementaryWreath (p m:ℕ):=Wreath (UT4 (ZMod p)) (Fin m→ZMod p)
instance (p m:ℕ):Group (ElementaryWreath p m):=
  inferInstanceAs (Group (Wreath (UT4 (ZMod p)) (Fin m→ZMod p)))

theorem elem_shift_torsion (p m:ℕ) (x:Fin m→ZMod p):p•x=0:=by
  funext i
  change p•(x i)=0
  rw [nsmul_eq_mul,ZMod.natCast_self,zero_mul]

theorem elementary_exponent (p m:ℕ) (hp:Nat.Prime p) (x:ElementaryWreath p m):
    x^(if 3<p then p^2 else p^3)=1:=by
  by_cases h:3<p
  · rw [if_pos h]
    exact wreath_prime_exponent p 1 hp (by norm_num) (by simpa using h) (elem_shift_torsion p m) x
  · rw [if_neg h]
    exact wreath_prime_exponent p 2 hp (by norm_num) (by nlinarith [hp.two_le]) (elem_shift_torsion p m) x

theorem elementary_shift_card (p m:ℕ):Nat.card (Fin m→ZMod p)=p^m:=by
  rw [Nat.card_fun,Nat.card_fin,Nat.card_zmod]

theorem elementary_wreath_card (p m:ℕ) (hp:Nat.Prime p):
    Nat.card (ElementaryWreath p m)=p^(6*p^m+m):=by
  unfold ElementaryWreath
  letI:NeZero p:=⟨hp.ne_zero⟩
  rw [card_regular_wreath,card_ut,Nat.card_zmod,elementary_shift_card,←pow_mul,←pow_add]

theorem elementary_wreath_p_group (p m:ℕ) (hp:Nat.Prime p):IsPGroup p (ElementaryWreath p m):=
  IsPGroup.of_card (elementary_wreath_card p m hp)

theorem elementary_wreath_finite (p m:ℕ) (hp:Nat.Prime p):Finite (ElementaryWreath p m):=by
  letI:NeZero p:=⟨hp.ne_zero⟩
  exact Finite.of_fintype (Wreath (UT4 (ZMod p)) (Fin m→ZMod p))

theorem elementary_wreath_derived_length (p m:ℕ) (hp:Nat.Prime p) (hm:0<m):
    derivedSeries (ElementaryWreath p m) 3=⊥ ∧ derivedSeries (ElementaryWreath p m) 2≠⊥:=by
  letI:Fact (1<p):=⟨hp.one_lt⟩
  refine ⟨wreath_derived_three_eq_bot (F:=ZMod p) (T:=Fin m→ZMod p),?_⟩
  apply wreath_derived_two_ne_bot (F:=ZMod p) (fun _:Fin m=>(1:ZMod p))
  intro h
  have he:=congrFun h ⟨0,hm⟩
  exact one_ne_zero he

theorem elementary_failure_ratio (p m:ℕ) (hp:Nat.Prime p):
    let g:ElementaryWreath p m:=lamp (lampB (ZMod p))
    failureFraction g=(1-1/(p:ℚ))/(p^m:ℕ):=by
  letI:NeZero p:=⟨hp.ne_zero⟩
  dsimp only [failureFraction]
  have hh:=exact_failure_ratio (F:=ZMod p) (T:=Fin m→ZMod p)
  change (Nat.card {x:Wreath (UT4 (ZMod p)) (Fin m→ZMod p) // mixedWord x (lamp (lampB (ZMod p)))≠1}:ℚ)/
      Nat.card (Wreath (UT4 (ZMod p)) (Fin m→ZMod p))=_
  rw [hh,Nat.card_zmod,elementary_shift_card]

/-- The source bounded-exponent strengthening, with a bound p² for p≥5
    and p³ for p=2,3, independent of the requested error tolerance. -/
theorem no_real_uniform_gap_bounded_exponent (p:ℕ) (hp:Nat.Prime p) (ε:ℝ) (hε:0<ε):
    ∃ m:ℕ,0<m ∧ Finite (ElementaryWreath p m) ∧ IsPGroup p (ElementaryWreath p m) ∧
      derivedSeries (ElementaryWreath p m) 3=⊥ ∧ derivedSeries (ElementaryWreath p m) 2≠⊥ ∧
      (∀x:ElementaryWreath p m,x^(if 3<p then p^2 else p^3)=1) ∧
      let g:ElementaryWreath p m:=lamp (lampB (ZMod p))
      0<(failureFraction g:ℝ) ∧ (failureFraction g:ℝ)<ε:=by
  obtain ⟨m,hm,_,_,_,_,hlo,hhi⟩:=no_real_uniform_gap p hp ε hε
  obtain ⟨h3,h2⟩:=elementary_wreath_derived_length p m hp hm
  refine ⟨m,hm,elementary_wreath_finite p m hp,elementary_wreath_p_group p m hp,h3,h2,
    elementary_exponent p m hp,?_⟩
  have hcyc:failureFraction (lamp (lampB (ZMod p)):PrimeWreath p m)=
      (1-1/(p:ℚ))/(p^m:ℕ):=prime_failure_ratio p m hp
  have he:failureFraction (lamp (lampB (ZMod p)):ElementaryWreath p m)=
      failureFraction (lamp (lampB (ZMod p)):PrimeWreath p m):=(elementary_failure_ratio p m hp).trans hcyc.symm
  change 0<(failureFraction (lamp (lampB (ZMod p)):ElementaryWreath p m):ℝ) ∧
    (failureFraction (lamp (lampB (ZMod p)):ElementaryWreath p m):ℝ)<ε
  rw [he]
  exact ⟨hlo,hhi⟩

end MixedWord

#print axioms MixedWord.ut_pow_coordinates
#print axioms MixedWord.ut_pow_prime_pow
#print axioms MixedWord.pow_shift
#print axioms MixedWord.base_zero_pow
#print axioms MixedWord.wreath_exponent_bound
#print axioms MixedWord.wreath_prime_exponent
#print axioms MixedWord.elem_shift_torsion
#print axioms MixedWord.elementary_exponent
#print axioms MixedWord.elementary_shift_card
#print axioms MixedWord.elementary_wreath_card
#print axioms MixedWord.elementary_wreath_p_group
#print axioms MixedWord.elementary_wreath_finite
#print axioms MixedWord.elementary_wreath_derived_length
#print axioms MixedWord.elementary_failure_ratio
#print axioms MixedWord.no_real_uniform_gap_bounded_exponent
