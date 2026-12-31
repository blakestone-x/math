import Mathlib.NumberTheory.Zsqrtd.Basic
import Mathlib.Data.ZMod.Basic
import Mathlib.Tactic
namespace DujellaZ
open Zsqrtd
abbrev O := Zsqrtd (-2)
def w : O := Zsqrtd.sqrtd
def zpair (a b:ℤ) : O := ⟨a,b⟩
theorem w_sq : w^2=(-2:O) := by rw [pow_two,w,dmuld];norm_num
theorem norm_pair (a b:ℤ) : (zpair a b).norm=a^2+2*b^2 := by simp [zpair,norm_def];ring
instance : IsDomain O := by
  letI : NoZeroDivisors O := ⟨by
    intro a b h
    have hh:=congrArg Zsqrtd.norm h
    rw [norm_mul,norm_zero] at hh
    rcases mul_eq_zero.1 hh with ha|hb
    · exact Or.inl ((norm_eq_zero_iff (by norm_num : (-2:ℤ)<0) _).1 ha)
    · exact Or.inr ((norm_eq_zero_iff (by norm_num : (-2:ℤ)<0) _).1 hb)⟩
  exact NoZeroDivisors.to_isDomain _
theorem int_dvd_pair (n:ℤ) (a b:ℤ) : (n:O)∣zpair a b↔n∣a∧n∣b := by
  constructor
  · rintro ⟨q,hq⟩
    have hr:=congrArg Zsqrtd.re hq
    have hi:=congrArg Zsqrtd.im hq
    exact ⟨⟨q.re,by simpa [zpair,re_mul] using hr⟩,⟨q.im,by simpa [zpair,im_mul] using hi⟩⟩
  · rintro ⟨⟨x,hx⟩,⟨y,hy⟩⟩
    exact ⟨zpair x y,by ext <;> simp [zpair,hx,hy]⟩
theorem w_dvd_pair (a b:ℤ) : w∣zpair a b↔2∣a := by
  constructor
  · rintro ⟨q,hq⟩
    have hr:=congrArg Zsqrtd.re hq
    exact ⟨-q.im,by simpa [w,zpair,re_mul] using hr⟩
  · rintro ⟨q,hq⟩
    exact ⟨zpair b (-q),by ext <;> simp [w,zpair,hq]⟩
theorem pdvd_pair {p:ℕ} (a b:ℤ) : (p:O)∣zpair a b↔(p:ℤ)∣a∧(p:ℤ)∣b := by exact int_dvd_pair p a b
section Residue
variable {p:ℕ} [Fact p.Prime]
def residue (t:ZMod p) (ht:t*t=(-2:ZMod p)) : O→+*ZMod p :=
    Zsqrtd.lift ⟨t,by simpa using ht⟩
theorem residue_pair (t:ZMod p) (ht:t*t=(-2:ZMod p)) (a b:ℤ) :
    residue t ht (zpair a b)=(a:ZMod p)+(b:ZMod p)*t := rfl
theorem root_from_norm {x y:ℤ} (hn:x^2+2*y^2=p) (hy:(y:ZMod p)≠0) :
    (-(x:ZMod p)/(y:ZMod p))*(-(x:ZMod p)/(y:ZMod p))=(-2:ZMod p) := by
  have h : (x:ZMod p)^2+2*(y:ZMod p)^2=0 := by
    have hh:=congrArg (fun a:ℤ=>(a:ZMod p)) hn
    push_cast at hh
    simpa using hh
  field_simp
  linear_combination h
theorem norm_conj (x y:ℤ) : zpair x y*zpair x (-y)=((x^2+2*y^2:ℤ):O) := by ext <;> simp [zpair,pow_two] <;> ring
theorem residue_kernel {x y:ℤ} (hn:x^2+2*y^2=p) (hy:(y:ZMod p)≠0) (z:O) :
    residue (-(x:ZMod p)/(y:ZMod p)) (root_from_norm hn hy) z=0↔zpair x y∣z := by
  let t := -(x:ZMod p)/(y:ZMod p)
  let h := residue t (root_from_norm hn hy)
  have hπ : h (zpair x y)=0 := by
    change (x:ZMod p)+(y:ZMod p)*t=0
    dsimp [t];field_simp;ring
  constructor
  · intro hz
    have hz' : h z=0 := hz
    rcases z with ⟨a,b⟩
    change (a:ZMod p)+(b:ZMod p)*t=0 at hz'
    have hrel : (a:ZMod p)*(y:ZMod p)=(b:ZMod p)*(x:ZMod p) := by
      dsimp [t] at hz'
      field_simp at hz'
      linear_combination hz'
    have hnorm : (x:ZMod p)^2+2*(y:ZMod p)^2=0 := by
      have hh:=congrArg (fun a:ℤ=>(a:ZMod p)) hn
      push_cast at hh
      simpa using hh
    have hreal : (a:ZMod p)*x+2*(b:ZMod p)*y=0 := by
      apply (mul_right_cancel₀ hy : _* (y:ZMod p)=0*(y:ZMod p)→_)
      linear_combination (x:ZMod p)*hrel+(b:ZMod p)*hnorm
    have himag : (b:ZMod p)*x-(a:ZMod p)*y=0 := by linear_combination -hrel
    have h1 : (p:ℤ)∣a*x+2*b*y := by
      apply (ZMod.intCast_zmod_eq_zero_iff_dvd _ _).1
      push_cast
      exact hreal
    have h2 : (p:ℤ)∣b*x-a*y := by
      apply (ZMod.intCast_zmod_eq_zero_iff_dvd _ _).1
      push_cast
      exact himag
    have hp : (p:O)∣zpair a b*zpair x (-y) := by
      have he : zpair a b*zpair x (-y)=zpair (a*x+2*b*y) (b*x-a*y) := by
        apply Zsqrtd.ext
        · simp [zpair]
        · simp [zpair];ring
      rw [he]
      exact (pdvd_pair _ _).2 ⟨h1,h2⟩
    obtain ⟨q,hq⟩ := hp
    refine ⟨q,?_⟩
    have hc : zpair x (-y)≠0 := by
      intro he
      have hh:=congrArg Zsqrtd.im he
      simp [zpair] at hh
      exact hy (by simp [hh])
    apply mul_right_cancel₀ hc
    calc zpair a b*zpair x (-y)=(p:O)*q := hq
      _=(zpair x y*zpair x (-y))*q := by rw [norm_conj,hn,Int.cast_natCast]
      _=(zpair x y*q)*zpair x (-y) := by ring
  · rintro ⟨q,rfl⟩
    change h (zpair x y*q)=0
    rw [map_mul,hπ,zero_mul]
end Residue
def oddZ (A B:ℤ) : O := zpair (8*A+5) (4*B+2)
def evenZ (A B:ℤ) : O := zpair (8*A+2) (4*B+2)
def oddPi (X Y:ℤ) : O := zpair (2*X+1) (2*Y+1)
structure Data where
  e : O
  f : O
  u : O
  r : O
  s : O
def oddData (A B X Y:ℤ) : Fin 4→Data := ![
  ⟨1,3*oddZ A B,w*oddPi X Y,zpair (6*A+2*Y+5) (3*B-X+1),zpair (12*A+7) (6*B+3)⟩,
  ⟨3,oddZ A B,w*oddPi X Y,zpair (2*A+2*Y+3) (B-X),zpair (4*A+1) (2*B+1)⟩,
  ⟨1+w,(1-w)*oddZ A B,oddPi X Y,zpair (2*A+2*B-X+2) (B-2*A-Y-1),zpair (4*A+4*B+4) (2*B-4*A-2)⟩,
  ⟨1-w,(1+w)*oddZ A B,oddPi X Y,zpair (2*A-2*B-X) (2*A+B-Y+1),zpair (4*A-4*B) (4*A+2*B+4)⟩]
def evenData (A B X Y:ℤ) : Fin 4→Data := ![
  ⟨w,-3*w*zpair (4*A+1) (2*B+1),oddPi X Y,zpair (3*B-X+1) (-3*A-Y-1),zpair (6*B+3) (-6*A-2)⟩,
  ⟨3*w,-w*zpair (4*A+1) (2*B+1),oddPi X Y,zpair (B-X) (-A-Y),zpair (2*B+1) (-2*A-2)⟩,
  ⟨w*(1+w),-w*(1-w)*zpair (4*A+1) (2*B+1),oddPi X Y,zpair (-2*A+B-X-1) (-A-B-Y-1),zpair (-4*A+2*B+1) (-2*A-2*B-2)⟩,
  ⟨w*(1-w),-w*(1+w)*zpair (4*A+1) (2*B+1),oddPi X Y,zpair (2*A+B-X+1) (-A+B-Y),zpair (4*A+2*B+1) (-2*A+2*B)⟩]
def Conditions (z:O) (d:Data) : Prop :=
    d.e*d.f=3*z ∧ d.e+d.f=2*d.u+4*d.r ∧ d.f-d.e=2*d.s
theorem odd_conditions (A B X Y:ℤ) (i:Fin 4) : Conditions (oddZ A B) (oddData A B X Y i) := by
  fin_cases i <;> unfold Conditions <;> constructor <;> try constructor
  all_goals ext <;> simp [oddData,oddZ,oddPi,w,zpair] <;> ring
theorem even_conditions (A B X Y:ℤ) (i:Fin 4) : Conditions (evenZ A B) (evenData A B X Y i) := by
  fin_cases i <;> unfold Conditions <;> constructor <;> try constructor
  all_goals ext <;> simp [evenData,evenZ,oddPi,w,zpair] <;> ring
theorem w_nonzero : w≠0 := by
  intro h
  have hh:=congrArg Zsqrtd.im h
  simp [w] at hh
theorem oddPi_nonzero (X Y:ℤ) : oddPi X Y≠0 := by
  intro h
  have hh:=congrArg Zsqrtd.re h
  change 2*X+1=0 at hh
  omega
theorem odd_u_nonzero (A B X Y:ℤ) (i:Fin 4) : (oddData A B X Y i).u≠0 := by
  fin_cases i <;> simp [oddData,w_nonzero,oddPi_nonzero]
theorem even_u_nonzero (A B X Y:ℤ) (i:Fin 4) : (evenData A B X Y i).u≠0 := by
  fin_cases i <;> exact oddPi_nonzero X Y
theorem odd_w_divisor (A B X Y:ℤ) (i:Fin 4) (hi:i.val<2) :
    w∣(oddData A B X Y i).r^2-oddZ A B := by
  fin_cases i <;> norm_num at hi
  · have he : (oddData A B X Y 0).r^2-oddZ A B =
        zpair ((6*A+2*Y+5)^2-2*(3*B-X+1)^2-(8*A+5))
               (2*(6*A+2*Y+5)*(3*B-X+1)-(4*B+2)) := by ext <;> simp [oddData,oddZ,zpair,pow_two] <;> ring
    change w∣(oddData A B X Y 0).r^2-oddZ A B
    rw [he,w_dvd_pair]
    refine ⟨18*A^2+12*A*Y+30*A+2*Y^2+10*Y+10-4*A-(3*B-X+1)^2,?_⟩
    ring
  · have he : (oddData A B X Y 1).r^2-oddZ A B =
        zpair ((2*A+2*Y+3)^2-2*(B-X)^2-(8*A+5))
               (2*(2*A+2*Y+3)*(B-X)-(4*B+2)) := by ext <;> simp [oddData,oddZ,zpair,pow_two] <;> ring
    change w∣(oddData A B X Y 1).r^2-oddZ A B
    rw [he,w_dvd_pair]
    refine ⟨2*A^2+4*A*Y+2*A+2*Y^2+6*Y+2-(B-X)^2,?_⟩
    ring
theorem oddPi_coprime (X Y:ℤ) : IsCoprime w (oddPi X Y) := by
  refine ⟨zpair (-(2*Y+1)) X,1,?_⟩
  ext <;> simp [zpair,w,oddPi]
def divisors3 : Fin 4→O := ![1,3,1+w,1-w]
theorem odd_e (A B X Y:ℤ) (i:Fin 4) : (oddData A B X Y i).e=divisors3 i := by fin_cases i <;> rfl
theorem even_e (A B X Y:ℤ) (i:Fin 4) : (evenData A B X Y i).e=w*divisors3 i := by fin_cases i <;> simp [evenData,divisors3,mul_comm]
theorem odd_u (A B X Y:ℤ) (i:Fin 4) : (oddData A B X Y i).u=if i.val<2 then w*oddPi X Y else oddPi X Y := by fin_cases i <;> rfl
theorem even_u (A B X Y:ℤ) (i:Fin 4) : (evenData A B X Y i).u=oddPi X Y := by fin_cases i <;> rfl
theorem conjugate_divisors : (1+w)*(1-w)=3 := by rw [show (1+w)*(1-w)=1-w^2 by ring,w_sq];ring
section FieldTest
variable {K:Type*} [Field K]
theorem w_nonzero_map (h:O→+*K) (h2:(2:K)≠0) : h w≠0 := by
  intro he
  have hh:=congrArg h w_sq
  rw [map_pow,he,zero_pow (by decide),map_neg,map_ofNat] at hh
  exact h2 (by linear_combination hh)
theorem divisor_nonzero_map (h:O→+*K) (h3:(3:K)≠0) (i:Fin 4) : h (divisors3 i)≠0 := by
  have hp : h (1+w)*h (1-w)=3 := by rw [←map_mul,conjugate_divisors,map_ofNat]
  fin_cases i
  · simp [divisors3]
  · change h 3≠0
    rw [map_ofNat]
    exact h3
  · change h (1+w)≠0
    intro he
    rw [he,zero_mul] at hp
    exact h3 hp.symm
  · change h (1-w)≠0
    intro he
    rw [he,mul_zero] at hp
    exact h3 hp.symm
theorem mapped_factor (h:O→+*K) (z:O) (d:Data) (hd:Conditions z d) (hu:h d.u=0) :
    (16:K)*(h d.e)^2*(h d.r^2-h z)=(h d.e^2-h z)*(h d.e^2-9*h z) := by
  have h1:=congrArg h hd.1
  have h2:=congrArg h hd.2.1
  simp only [map_mul,map_add,map_ofNat,hu,mul_zero,zero_add] at h1 h2
  have hh : 4*h d.e*h d.r=(h d.e)^2+3*h z := by linear_combination -(h d.e)*h2+h1
  have hs:=congrArg (fun a:K=>a^2) hh
  dsimp at hs
  linear_combination hs
theorem mapped_square (h:O→+*K) (z:O) (d:Data) (hd:Conditions z d)
    (hu:h d.u=0) (he:h d.e≠0) (h2:(2:K)≠0)
    (hs:h d.e^2=h z∨h d.e^2=9*h z) :
    h (d.r^2-z)=0 := by
  have hh:=mapped_factor h z d hd hu
  have hzero : (h d.e^2-h z)*(h d.e^2-9*h z)=0 := by
    rcases hs with h₁|h₁
    · rw [h₁,sub_self,zero_mul]
    · rw [h₁,sub_self,mul_zero]
  rw [hzero] at hh
  have hn : (16:K)*(h d.e)^2≠0 := mul_ne_zero (by
    have hhh : (16:K)=2^4 := by norm_num
    rw [hhh];exact pow_ne_zero _ h2) (pow_ne_zero _ he)
  rw [map_sub,map_pow]
  exact (mul_eq_zero.1 hh).resolve_left hn
end FieldTest
section PrimeApplication
variable {p:ℕ} [Fact p.Prime]
theorem char2_nonzero (hp:3<p) : (2:ZMod p)≠0 := by
  intro h
  have hd: p∣2 := (ZMod.natCast_eq_zero_iff 2 p).1 (by exact h)
  exact (by omega : ¬p≤2) (Nat.le_of_dvd (by decide) hd)
theorem char3_nonzero (hp:3<p) : (3:ZMod p)≠0 := by
  intro h
  have hd:p∣3 := (ZMod.natCast_eq_zero_iff 3 p).1 (by exact h)
  exact (by omega : ¬p≤3) (Nat.le_of_dvd (by decide) hd)
theorem odd_y_nonzero (X Y:ℤ) (hp:3<p)
    (hn:(2*X+1)^2+2*(2*Y+1)^2=p) : ((2*Y+1:ℤ):ZMod p)≠0 := by
  intro h
  obtain ⟨k,hk⟩ := (ZMod.intCast_zmod_eq_zero_iff_dvd _ _).1 h
  have hk0:k≠0 := by intro he;rw [he,mul_zero] at hk;omega
  have hk2 : 1≤k^2 := by
    have hh:k≤ -1∨1≤k := by omega
    rcases hh with hh|hh <;> nlinarith [sq_nonneg (k-1),sq_nonneg (k+1)]
  have hp' : (3:ℤ)<p := by exact_mod_cast hp
  have hp2 : (p:ℤ)≤p^2 := by nlinarith
  rw [hk] at hn
  have hl := mul_le_mul_of_nonneg_left hk2 (show 0≤(p:ℤ)^2 by positivity)
  nlinarith [sq_nonneg (2*X+1)]
def primeResidue (X Y:ℤ) (hp:3<p)
    (hn:(2*X+1)^2+2*(2*Y+1)^2=p) : O→+*ZMod p :=
    residue (-( (2*X+1:ℤ):ZMod p)/((2*Y+1:ℤ):ZMod p)) (root_from_norm hn (odd_y_nonzero X Y hp hn))
theorem primeResidue_kernel (X Y:ℤ) (hp:3<p)
    (hn:(2*X+1)^2+2*(2*Y+1)^2=p) (z:O) :
    primeResidue X Y hp hn z=0↔oddPi X Y∣z :=
  residue_kernel hn (odd_y_nonzero X Y hp hn) z
theorem odd_local_success (A B X Y:ℤ) (hp:3<p)
    (hn:(2*X+1)^2+2*(2*Y+1)^2=p) (i:Fin 4)
    (hs:let h:=primeResidue X Y hp hn
      (h (oddData A B X Y i).e)^2=h (oddZ A B)∨
      (h (oddData A B X Y i).e)^2=9*h (oddZ A B)) :
    (oddData A B X Y i).u∣(oddData A B X Y i).r^2-oddZ A B := by
  let h:=primeResidue X Y hp hn
  let d:=oddData A B X Y i
  have hpi : h (oddPi X Y)=0 := (primeResidue_kernel X Y hp hn _).2 (dvd_refl _)
  have hu:h d.u=0 := by
    dsimp [d]
    rw [odd_u]
    split_ifs <;> simp [hpi]
  have he:h d.e≠0 := by dsimp [d];rw [odd_e];exact divisor_nonzero_map h (char3_nonzero hp) i
  have hz := mapped_square h (oddZ A B) d (odd_conditions A B X Y i) hu he (char2_nonzero hp) hs
  have hpdiv : oddPi X Y∣d.r^2-oddZ A B := (primeResidue_kernel X Y hp hn _).1 hz
  change d.u∣d.r^2-oddZ A B
  dsimp [d] at *
  rw [odd_u]
  split_ifs with hi
  · exact (oddPi_coprime X Y).mul_dvd (odd_w_divisor A B X Y i hi) hpdiv
  · exact hpdiv
theorem even_local_success (A B X Y:ℤ) (hp:3<p)
    (hn:(2*X+1)^2+2*(2*Y+1)^2=p) (i:Fin 4)
    (hs:let h:=primeResidue X Y hp hn
      (h (evenData A B X Y i).e)^2=h (evenZ A B)∨
      (h (evenData A B X Y i).e)^2=9*h (evenZ A B)) :
    (evenData A B X Y i).u∣(evenData A B X Y i).r^2-evenZ A B := by
  let h:=primeResidue X Y hp hn
  let d:=evenData A B X Y i
  have hpi : h (oddPi X Y)=0 := (primeResidue_kernel X Y hp hn _).2 (dvd_refl _)
  have hu:h d.u=0 := by dsimp [d];rw [even_u];exact hpi
  have he:h d.e≠0 := by
    dsimp [d];rw [even_e,map_mul]
    exact mul_ne_zero (w_nonzero_map h (char2_nonzero hp)) (divisor_nonzero_map h (char3_nonzero hp) i)
  have hz := mapped_square h (evenZ A B) d (even_conditions A B X Y i) hu he (char2_nonzero hp) hs
  change d.u∣d.r^2-evenZ A B
  dsimp [d]
  rw [even_u]
  exact (primeResidue_kernel X Y hp hn _).1 hz
end PrimeApplication
def numerators : Fin 7→O := ![1,9,81,zpair (-9) 18,zpair (-9) (-18),zpair (-1) 2,zpair (-1) (-2)]
theorem numerator_norm_bound : ∀ i j:Fin 7,i≠j→0<(numerators i-numerators j).norm ∧ (numerators i-numerators j).norm<10000 := by decide
section LocalLoci
variable {p:ℕ} [Fact p.Prime]
def values (t:ZMod p) (ht:t*t=(-2:ZMod p)) (j:Fin 7) : ZMod p := residue t ht (numerators j)/9
theorem values_injective (hp:10000<p) (t:ZMod p) (ht:t*t=(-2:ZMod p)) :
    Function.Injective (values t ht) := by
  intro i j he
  by_contra hn
  let h := residue t ht
  have hp3:3<p := by omega
  have h9 : (9:ZMod p)≠0 := by
    have hh : (9:ZMod p)=3^2 := by norm_num
    rw [hh];exact pow_ne_zero _ (char3_nonzero hp3)
  have hh : h (numerators i)=h (numerators j) := by
    change h (numerators i)/9=h (numerators j)/9 at he
    exact (div_left_inj' h9).1 he
  have hzero : h (numerators i-numerators j)=0 := by rw [map_sub,hh,sub_self]
  have hnorm : h (((numerators i-numerators j).norm:ℤ):O)=0 := by rw [norm_eq_mul_conj,map_mul,hzero,zero_mul]
  rw [map_intCast] at hnorm
  have hd := (ZMod.intCast_zmod_eq_zero_iff_dvd _ _).1 hnorm
  obtain ⟨hpos,hlt⟩ := numerator_norm_bound i j hn
  have hle := Int.le_of_dvd hpos hd
  have hp' : (10000:ℤ)<p := by exact_mod_cast hp
  linarith
theorem value_covered (hp:3<p) (t:ZMod p) (ht:t*t=(-2:ZMod p)) (j:Fin 7) :
    ∃ i:Fin 4,(residue t ht (divisors3 i))^2=values t ht j∨
      (residue t ht (divisors3 i))^2=9*values t ht j := by
  have h9 : (9:ZMod p)≠0 := by
    have hh : (9:ZMod p)=3^2 := by norm_num
    rw [hh];exact pow_ne_zero _ (char3_nonzero hp)
  have hw : residue t ht w=t := by rw [show w=zpair 0 1 by rfl,residue_pair];simp
  fin_cases j
  · refine ⟨0,Or.inr ?_⟩
    simp [divisors3,values,numerators]
    field_simp
  · refine ⟨0,Or.inl ?_⟩
    simp [divisors3,values,numerators,map_ofNat,h9]
  · refine ⟨1,Or.inl ?_⟩
    simp [divisors3,values,numerators,map_ofNat]
    field_simp
    norm_num
  · refine ⟨2,Or.inl ?_⟩
    simp [divisors3,values,numerators,residue_pair,hw]
    field_simp
    linear_combination 9*ht
  · refine ⟨3,Or.inl ?_⟩
    simp [divisors3,values,numerators,residue_pair,hw]
    field_simp
    linear_combination 9*ht
  · refine ⟨2,Or.inr ?_⟩
    simp [divisors3,values,numerators,residue_pair,hw]
    field_simp
    linear_combination ht
  · refine ⟨3,Or.inr ?_⟩
    simp [divisors3,values,numerators,residue_pair,hw]
    field_simp
    linear_combination ht
theorem even_values_injective (hp:10000<p) (t:ZMod p) (ht:t*t=(-2:ZMod p)) :
    Function.Injective (fun j:Fin 7=>(-2:ZMod p)*values t ht j) :=
  fun i j h=>values_injective hp t ht (mul_left_cancel₀ (neg_ne_zero.2 (char2_nonzero (by omega))) h)
theorem even_value_covered (hp:3<p) (t:ZMod p) (ht:t*t=(-2:ZMod p)) (j:Fin 7) :
    ∃ i:Fin 4,(residue t ht (w*divisors3 i))^2=(-2)*values t ht j∨
      (residue t ht (w*divisors3 i))^2=9*((-2)*values t ht j) := by
  obtain ⟨i,hi⟩:=value_covered hp t ht j
  have hw : residue t ht w=t := by rw [show w=zpair 0 1 by rfl,residue_pair];simp
  have ht' : t^2=(-2:ZMod p) := by rw [pow_two];exact ht
  refine ⟨i,?_⟩
  rw [map_mul,mul_pow,hw,ht']
  rcases hi with h|h
  · exact Or.inl (by rw [h])
  · exact Or.inr (by rw [h];ring)
end LocalLoci
section SplitCount
variable {p:ℕ} [Fact p.Prime]
def splitCoordinates (t:ZMod p) (h2:(2:ZMod p)≠0) (ht:t≠0) : (ZMod p×ZMod p) ≃ (ZMod p×ZMod p) where
  toFun ab := (ab.1+ab.2*t,ab.1-ab.2*t)
  invFun rs := ((rs.1+rs.2)/2,(rs.1-rs.2)/(2*t))
  left_inv ab := by ext <;> dsimp <;> field_simp <;> ring
  right_inv rs := by ext <;> dsimp <;> field_simp <;> ring
theorem split_survivor_count (t:ZMod p) (h2:(2:ZMod p)≠0) (ht:t≠0) (S T:Finset (ZMod p)) :
    (Finset.univ.filter (fun ab:ZMod p×ZMod p=>ab.1+ab.2*t∉S∧ab.1-ab.2*t∉T)).card =
      (p-S.card)*(p-T.card) := by
  classical
  let e:=splitCoordinates t h2 ht
  have he : (Finset.univ.filter (fun ab:ZMod p×ZMod p=>ab.1+ab.2*t∉S∧ab.1-ab.2*t∉T)).map e.toEmbedding =
      Sᶜ ×ˢ Tᶜ := by
    ext rs
    simp only [Finset.mem_map,Finset.mem_filter,Finset.mem_univ,true_and,Finset.mem_product,Finset.mem_compl]
    constructor
    · rintro ⟨ab,hab,rfl⟩
      exact hab
    · intro h
      refine ⟨e.symm rs,?_,e.apply_symm_apply rs⟩
      change (e (e.symm rs)).1∉S∧(e (e.symm rs)).2∉T
      rw [e.apply_symm_apply]
      exact h
  calc _ = ((Finset.univ.filter (fun ab:ZMod p×ZMod p=>ab.1+ab.2*t∉S∧ab.1-ab.2*t∉T)).map e.toEmbedding).card := by rw [Finset.card_map]
    _ = _ := by rw [he,Finset.card_product,Finset.card_compl,Finset.card_compl,ZMod.card]
end SplitCount
section ExactCount
variable {p:ℕ} [Fact p.Prime]
theorem seven_card (hp:10000<p) (t:ZMod p) (ht:t*t=(-2:ZMod p)) :
    (Finset.univ.image (values t ht)).card=7 := by
  rw [Finset.card_image_of_injective _ (values_injective hp t ht),Finset.card_univ,Fintype.card_fin]
theorem seven_even_card (hp:10000<p) (t:ZMod p) (ht:t*t=(-2:ZMod p)) :
    (Finset.univ.image (fun j:Fin 7=>(-2:ZMod p)*values t ht j)).card=7 := by
  rw [Finset.card_image_of_injective _ (even_values_injective hp t ht),Finset.card_univ,Fintype.card_fin]
theorem split_odd_seven_survivors (hp:10000<p) (t:ZMod p) (ht:t*t=(-2:ZMod p)) :
    (Finset.univ.filter (fun ab:ZMod p×ZMod p=>
      ab.1+ab.2*t∉Finset.univ.image (values t ht) ∧
      ab.1-ab.2*t∉Finset.univ.image (values (-t) (by simpa using ht)))).card=(p-7)^2 := by
  have h2:=char2_nonzero (p:=p) (by omega)
  have ht0:t≠0 := by intro he;rw [he,zero_mul] at ht;exact h2 (by linear_combination ht)
  rw [split_survivor_count t h2 ht0,seven_card hp,seven_card hp,pow_two]
theorem split_even_seven_survivors (hp:10000<p) (t:ZMod p) (ht:t*t=(-2:ZMod p)) :
    (Finset.univ.filter (fun ab:ZMod p×ZMod p=>
      ab.1+ab.2*t∉Finset.univ.image (fun j:Fin 7=>(-2:ZMod p)*values t ht j) ∧
      ab.1-ab.2*t∉Finset.univ.image (fun j:Fin 7=>(-2:ZMod p)*values (-t) (by simpa using ht) j))).card=(p-7)^2 := by
  have h2:=char2_nonzero (p:=p) (by omega)
  have ht0:t≠0 := by intro he;rw [he,zero_mul] at ht;exact h2 (by linear_combination ht)
  rw [split_survivor_count t h2 ht0,seven_even_card hp,seven_even_card hp,pow_two]
end ExactCount
end DujellaZ

#print axioms DujellaZ.w_sq
#print axioms DujellaZ.norm_pair
#print axioms DujellaZ.int_dvd_pair
#print axioms DujellaZ.w_dvd_pair
#print axioms DujellaZ.pdvd_pair
#print axioms DujellaZ.residue_pair
#print axioms DujellaZ.root_from_norm
#print axioms DujellaZ.norm_conj
#print axioms DujellaZ.residue_kernel
#print axioms DujellaZ.odd_conditions
#print axioms DujellaZ.even_conditions
#print axioms DujellaZ.w_nonzero
#print axioms DujellaZ.oddPi_nonzero
#print axioms DujellaZ.odd_u_nonzero
#print axioms DujellaZ.even_u_nonzero
#print axioms DujellaZ.odd_w_divisor
#print axioms DujellaZ.oddPi_coprime
#print axioms DujellaZ.odd_e
#print axioms DujellaZ.even_e
#print axioms DujellaZ.odd_u
#print axioms DujellaZ.even_u
#print axioms DujellaZ.conjugate_divisors
#print axioms DujellaZ.w_nonzero_map
#print axioms DujellaZ.divisor_nonzero_map
#print axioms DujellaZ.mapped_factor
#print axioms DujellaZ.mapped_square
#print axioms DujellaZ.char2_nonzero
#print axioms DujellaZ.char3_nonzero
#print axioms DujellaZ.odd_y_nonzero
#print axioms DujellaZ.primeResidue_kernel
#print axioms DujellaZ.odd_local_success
#print axioms DujellaZ.even_local_success
#print axioms DujellaZ.numerator_norm_bound
#print axioms DujellaZ.values_injective
#print axioms DujellaZ.value_covered
#print axioms DujellaZ.even_values_injective
#print axioms DujellaZ.even_value_covered
#print axioms DujellaZ.split_survivor_count
#print axioms DujellaZ.seven_card
#print axioms DujellaZ.seven_even_card
#print axioms DujellaZ.split_odd_seven_survivors
#print axioms DujellaZ.split_even_seven_survivors
