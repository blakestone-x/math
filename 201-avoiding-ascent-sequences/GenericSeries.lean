import Lean
/-! An arbitrary coefficient-ring version of OrdinarySeries's elementary Cauchy arithmetic. -/
open Lean Grind
namespace A202062.GenericSeries
/-- An ordinary formal power series, in its coefficient representation. -/
structure Series (R : Type u) where cf : Nat → R
variable {R : Type u} [CommRing R]
local notation "S" => Series R
attribute [local instance] Semiring.natCast Ring.intCast
omit [CommRing R] in
@[ext] theorem ext {a b:S} (h:∀ n, a.cf n=b.cf n): a=b := by cases a; cases b; congr; funext n; exact h n

def const (a:R): S := ⟨fun n => if n=0 then a else 0⟩
def X : S := ⟨fun n => if n=1 then 1 else 0⟩
def plus (a b:S) : S := ⟨fun n => a.cf n+b.cf n⟩
def neg (a:S) : S := ⟨fun n => -a.cf n⟩
def sc (u:R) (a:S) : S := ⟨fun n => u*a.cf n⟩
def tail (a:S) : S := ⟨fun n => a.cf (n+1)⟩
def conv (a b:S) : Nat → R
| 0 => a.cf 0*b.cf 0
| n+1 => a.cf 0*b.cf (n+1)+conv (tail a) b n
def times (a b:S):S := ⟨conv a b⟩
@[simp] theorem c0 (a b:S) : conv a b 0=a.cf 0*b.cf 0 := rfl
@[simp] theorem cS (a b:S)(n:Nat):conv a b (n+1)=a.cf 0*b.cf (n+1)+conv (tail a) b n := rfl
theorem conv_right (a b:S)(n:Nat):conv a b (n+1)=conv a (tail b) n + a.cf (n+1)*b.cf 0 := by
 induction n generalizing a with
 | zero => simp [conv,tail]
 | succ n ih =>
   change a.cf 0 * b.cf (n+2)+conv (tail a) b (n+1) = a.cf 0*b.cf (n+2)+conv (tail a) (tail b) n + a.cf (n+2)*b.cf 0
   rw [ih]; exact (Semiring.add_assoc _ _ _).symm

theorem comm (a b:S)(n:Nat):conv a b n=conv b a n := by
 induction n generalizing a b with
 | zero => simp [conv]; grind
 | succ n ih => rw [conv_right, cS, ih]; simp [CommSemiring.mul_comm, Semiring.add_comm]

theorem linear (a b c:S)(n:Nat):conv (plus a b) c n = conv a c n + conv b c n := by
 induction n generalizing a b with
 | zero => simp [conv,plus,Semiring.right_distrib]
 | succ n ih =>
   change (a.cf 0+b.cf 0)*c.cf (n+1)+conv (plus (tail a) (tail b)) c n = (a.cf 0*c.cf (n+1)+conv (tail a) c n)+(b.cf 0*c.cf (n+1)+conv (tail b) c n)
   rw [ih]; grind

theorem scale (t:R)(a b:S)(n:Nat):conv (sc t a) b n = t*conv a b n := by
 induction n generalizing a with
 | zero => simp [conv,sc,Semiring.mul_assoc]
 | succ n ih =>
   change (t*a.cf 0)*b.cf (n+1)+conv (sc t (tail a)) b n = t*(a.cf 0*b.cf (n+1)+conv (tail a) b n)
   rw [ih]; grind

theorem assoc (a b c:S)(n:Nat):conv (times a b) c n=conv a (times b c) n := by
 induction n generalizing a with
 | zero => simp [conv,times,Semiring.mul_assoc]
 | succ n ih =>
   change (a.cf 0*b.cf 0)*c.cf (n+1) + conv (plus (sc (a.cf 0) (tail b)) (times (tail a) b)) c n = a.cf 0*(b.cf 0*c.cf (n+1)+conv (tail b) c n)+conv (tail a) (times b c) n
   rw [linear, scale, ih]; grind

theorem conv_zero (a:S)(n:Nat):conv (const 0) a n=0 := by
 induction n with
 | zero => simp [conv,const,Semiring.zero_mul]
 | succ n ih =>
   have h : tail (const (0:R)) = const 0 := by apply ext; intro i; simp [tail,const]
   rw [cS,h,ih]; simp [const,Semiring.zero_mul,Semiring.add_zero]
theorem conv_const (t:R)(a:S)(n:Nat):conv (const t) a n=t * a.cf n := by
 cases n with
 | zero => simp [conv,const]
 | succ n =>
   have h : tail (const t) = const 0 := by apply ext; intro i; simp [tail,const]
   rw [cS,h,conv_zero]; simp [const, Semiring.add_zero]

def powN (a:S) : Nat → S
| 0 => const 1
| k+1 => times (powN a k) a
instance ringS : CommRing S where
 add := plus
 mul := times
 neg := neg
 sub := fun a b => plus a (neg b)
 natCast := ⟨fun n=>const (↑n:R)⟩
 ofNat := fun n=>⟨const (@OfNat.ofNat R n (Semiring.ofNat n))⟩
 intCast := ⟨fun n=>const (↑n:R)⟩
 nsmul := ⟨fun n=>sc (↑n:R)⟩
 zsmul := ⟨fun n=>sc (↑n:R)⟩
 npow := ⟨powN⟩
 add_zero a := by apply ext; intro n; change a.cf n+(const 0).cf n=a.cf n; simp [const, Semiring.add_zero]
 add_comm a b := by apply ext; intro n; exact Semiring.add_comm _ _
 add_assoc a b c := by apply ext; intro n; exact Semiring.add_assoc _ _ _
 mul_assoc a b c := by apply ext; exact assoc a b c
 mul_comm a b := by apply ext; exact comm a b
 mul_one a := by apply ext; intro n; change conv a (const 1) n = _; rw [comm,conv_const]; exact Semiring.one_mul _
 one_mul a := by apply ext; intro n; change conv (const 1) a n = _; rw [conv_const]; exact Semiring.one_mul _
 left_distrib a b c := by apply ext; intro n; exact (comm a (plus b c) n).trans (by rw [linear,comm b a,comm c a]; rfl)
 right_distrib a b c := by apply ext; exact linear a b c
 zero_mul a := by apply ext; intro n; change conv (const 0) a n= _; rw [conv_zero]; simp [const]
 mul_zero a := by apply ext; intro n; change conv a (const 0) n= _; rw [comm, conv_zero]; simp [const]
 pow_zero _ := rfl
 pow_succ _ _ := rfl
 ofNat_succ k := by apply ext; intro n; change (const (OfNat.ofNat (k+1):R)).cf n=(const (OfNat.ofNat k:R)).cf n+(const 1).cf n; cases n with | zero => simpa [const] using (Semiring.ofNat_succ (α:=R) k) | succ n => simp [const, Semiring.add_zero]
 ofNat_eq_natCast k := by apply congrArg const; exact Semiring.ofNat_eq_natCast k
 nsmul_eq_natCast_mul k a := by apply ext; intro n; exact (conv_const _ _ _).symm
 neg_add_cancel a := by apply ext; intro n; change -a.cf n+a.cf n=(const 0).cf n; simp [const]; grind
 sub_eq_add_neg _ _ := rfl
 neg_zsmul i a := by apply ext; intro n; change (↑(-i):R)*a.cf n = -(↑i*a.cf n); grind [Ring.intCast_neg]
 zsmul_natCast_eq_nsmul n a := by apply ext; intro k; change (↑(OfNat.ofNat n:Int):R)*a.cf k = (↑n:R)*a.cf k; rw [Ring.intCast_ofNat,Semiring.ofNat_eq_natCast]
 intCast_ofNat n := by
  apply ext; intro k
  change (const (↑(OfNat.ofNat n:Int):R)).cf k = (const (OfNat.ofNat n:R)).cf k
  rw [Ring.intCast_ofNat]
 intCast_neg i := by
  apply ext; intro n
  change (const (↑(-i):R)).cf n= -(const (↑i:R)).cf n
  cases n with | zero => simp [const, Ring.intCast_neg] | succ n => simp only [const, Nat.succ_ne_zero, if_false]; grind

@[simp] theorem cf_add (a b:S)(n:Nat) : (a+b).cf n=a.cf n+b.cf n := rfl
@[simp] theorem cf_sub (a b:S)(n:Nat) : (a-b).cf n=a.cf n-b.cf n := by change a.cf n + -b.cf n = _; grind
@[simp] theorem cf_neg (a:S)(n:Nat) : (-a).cf n= -a.cf n := rfl
@[simp] theorem cf_num (i n:Nat): (OfNat.ofNat i:S).cf n= if n=0 then (OfNat.ofNat i:R) else 0 := rfl
@[simp] theorem cf_mul0 (a b:S): (a*b).cf 0=a.cf 0*b.cf 0 := rfl
@[simp] theorem cf_pow0 (a:S)(j:Nat) : (a^j).cf 0=(a.cf 0)^j := by
 induction j with
 | zero => rw [Semiring.pow_zero, Semiring.pow_zero]; rfl
 | succ j ih => rw [Semiring.pow_succ, cf_mul0, ih, Semiring.pow_succ]

theorem vanish (a b:S)(n:Nat)(h:∀ k, k≤n→b.cf k=0):conv a b n=0 := by
 induction n generalizing a with
 | zero => simp [h 0 (by omega), Semiring.mul_zero]
 | succ n ih => rw [cS, h (n+1) (by omega), ih (tail a) (by intro k hk; apply h; omega)]; grind
theorem cancel_leading_one {a b:S} (h0:a.cf 0=1)(h:a*b=0):b=0 := by
 apply ext; intro n; change b.cf n=(const 0).cf n; simp only [const,ite_self]
 induction n using Nat.strongRecOn with
 | ind n ih =>
   have e := congrArg (fun v:S=>v.cf n) h
   change conv a b n=(const 0).cf n at e
   simp only [const,ite_self] at e
   cases n with
   | zero => simpa [h0, Semiring.one_mul] using e
   | succ n =>
     rw [cS,h0,vanish (tail a) b n (by intro k hk; apply ih; omega)] at e
     simpa [Semiring.one_mul, Semiring.add_zero] using e



@[simp] theorem const_zero : const (0:R) = (0:S) := rfl
@[simp] theorem const_one : const (1:R) = (1:S) := rfl
@[simp] theorem const_add (a b:R) : const (a+b) = (const a + const b : S) := by
  apply ext
  intro n
  cases n with | zero => simp [const] | succ n => simp [const, Semiring.add_zero]
@[simp] theorem const_mul (a b:R) : const (a*b) = (const a * const b : S) := by
  apply ext
  intro n
  change (const (a*b)).cf n = conv (const a) (const b) n
  rw [conv_const]
  cases n <;> simp [const, Semiring.mul_zero]
@[simp] theorem const_neg (a:R) : const (-a) = (-const a : S) := by
  apply ext
  intro n
  cases n <;> simp [const]
  grind
@[simp] theorem cf_X0 : (X:S).cf 0 = 0 := rfl
@[simp] theorem XmulS (a:S)(n:Nat) : (X*a).cf (n+1) = a.cf n := by
  have h : tail (X:S) = const 1 := by apply ext; intro i; cases i <;> simp [tail,X,const]
  change conv X a (n+1) = _
  rw [cS, h, conv_const]
  simp [X, Semiring.zero_mul, Semiring.one_mul]; grind
@[simp] theorem cf_const0 (a:R) : (const a).cf 0 = a := rfl
@[simp] theorem Xmul0 (a:S) : (X*a).cf 0 = 0 := by rw [cf_mul0, cf_X0, Semiring.zero_mul]

theorem Xtail (a:S) : a = const (a.cf 0) + X*tail a := by
  apply ext
  intro i
  cases i with
  | zero => simp [Semiring.zero_mul, Semiring.add_zero]
  | succ i => simp [const, tail]; grind

/-- Equality modulo X^n, expressed without division. -/
def Agree (n:Nat)(a b:S):Prop := ∀ i, i<n → a.cf i = b.cf i
omit [CommRing R] in
theorem agree_refl (n:Nat)(a:S):Agree n a a := by intro _ _; rfl
omit [CommRing R] in
theorem agree_down {m n:Nat}{a b:S}(h:Agree n a b)(hk:m≤n):Agree m a b := by
 intro i hi; exact h i (by omega)
theorem agree_conv (a b c d:S)(k:Nat)(u:Agree (k+1) a b)(v:Agree (k+1) c d):
 conv a c k=conv b d k := by
 induction k generalizing a b c d with
 | zero => rw [c0,c0,u 0 (by decide),v 0 (by decide)]
 | succ k ih =>
   rw [cS,cS,u 0 (by omega), v (k+1) (by omega)]
   rw [ih (tail a) (tail b) c d (by intro i hi; apply u (i+1); omega) (agree_down v (by omega))]
theorem agree_mul {n:Nat}{a b c d:S}(u:Agree n a b)(v:Agree n c d):Agree n (a*c) (b*d) := by
 intro k hk; exact agree_conv _ _ _ _ k (agree_down u (by omega)) (agree_down v (by omega))
theorem agree_add {n:Nat}{a b c d:S}(u:Agree n a b)(v:Agree n c d):Agree n (a+c) (b+d) := by
 intro k hk; simp only [cf_add,u k hk,v k hk]
theorem agree_sub {n:Nat}{a b c d:S}(u:Agree n a b)(v:Agree n c d):Agree n (a-c) (b-d) := by
 intro k hk; simp only [cf_sub,u k hk,v k hk]
theorem agree_pow {n:Nat}{a b:S}(u:Agree n a b)(j:Nat):Agree n (a^j) (b^j) := by
 induction j with
 | zero => rw [Semiring.pow_zero,Semiring.pow_zero]; exact agree_refl _ _
 | succ j ih => rw [Semiring.pow_succ,Semiring.pow_succ]; exact agree_mul ih u


theorem agree_step_of_mulX {n:Nat}{a b:S}(u:Agree n a b) : Agree (n+1) (X*a) (X*b) := by
 intro k hk
 cases k with
 | zero => simp [Semiring.zero_mul]
 | succ k => simp only [XmulS, u k (by omega)]

/-- The special case of the formal implicit function theorem needed below:
a guarded equation has precisely one formal power series solution. -/
theorem fixed_point (f:S→S) (hf:∀ n a b, Agree n a b → Agree (n+1) (f a) (f b)) :
    ∃ a, a = f a ∧ ∀ b, b = f b → b = a := by
  let F : Nat → S := Nat.rec 0 (fun _ t => f t)
  have hsucc (n) : F (n+1) = f (F n) := rfl
  have adj (n:Nat) : Agree n (F n) (F (n+1)) := by
    induction n with
    | zero => intro k h; omega
    | succ n ih => exact hf n _ _ ih
  have stable (a b:Nat)(h:a≤b) : Agree a (F a) (F b) := by
    induction b with
    | zero =>
      have e : a=0 := by omega
      rw [e]; exact agree_refl _ _
    | succ b ih =>
      by_cases h':a≤b
      · intro k hk; exact (ih h' k hk).trans (adj b k (by omega))
      · have e : a=b+1 := by omega
        rw [e]; exact agree_refl _ _
  let root : S := ⟨fun n => (F (n+1)).cf n⟩
  have root_agree (n:Nat) : Agree n root (F n) := by
    intro k hk
    exact stable _ _ (show k+1≤n by omega) k (by omega)
  have e : root = f root := by
    apply ext; intro n
    exact (hf n _ _ (root_agree n) n (by omega)).symm
  refine ⟨root,e,?_⟩
  intro a ea
  have ha (n:Nat) : Agree n a (F n) := by
    induction n with
    | zero => intro k hk; omega
    | succ n ih => exact ea ▸ hf n _ _ ih
  apply ext; intro n
  exact ha (n+1) n (by omega)

end A202062.GenericSeries
