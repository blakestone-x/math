import Lean
/-! The coefficient model of ℤ[[X]], implemented using only Lean 4.24. Its Cauchy product is recursive on the requested coefficient, peeling the first factor's constant term. -/
open Lean Grind
namespace A202062.Power
/-- A formal series over the integers, in its coefficient representation. -/
structure S where cf : Nat → Int
@[ext] theorem ext {a b:S} (h:∀ n, a.cf n=b.cf n): a=b := by cases a; cases b; congr; funext n; exact h n

def const (a:Int): S := ⟨fun n => if n=0 then a else 0⟩
def X : S := ⟨fun n => if n=1 then 1 else 0⟩
def plus (a b:S) : S := ⟨fun n => a.cf n+b.cf n⟩
def neg (a:S) : S := ⟨fun n => -a.cf n⟩
def sc (u:Int) (a:S) : S := ⟨fun n => u*a.cf n⟩
def tail (a:S) : S := ⟨fun n => a.cf (n+1)⟩
def conv (a b:S) : Nat → Int
| 0 => a.cf 0*b.cf 0
| n+1 => a.cf 0*b.cf (n+1)+conv (tail a) b n
def times (a b:S):S := ⟨conv a b⟩
def D (a:S):S := ⟨fun n=>((n+1:Nat):Int)*a.cf (n+1)⟩
@[simp] theorem c0 (a b:S) : conv a b 0=a.cf 0*b.cf 0 := rfl
@[simp] theorem cS (a b:S)(n:Nat):conv a b (n+1)=a.cf 0*b.cf (n+1)+conv (tail a) b n := rfl
theorem conv_right (a b:S)(n:Nat):conv a b (n+1)=conv a (tail b) n + a.cf (n+1)*b.cf 0 := by
 induction n generalizing a with
 | zero => simp [conv,tail]
 | succ n ih =>
   change a.cf 0 * b.cf (n+2)+conv (tail a) b (n+1) = a.cf 0*b.cf (n+2)+conv (tail a) (tail b) n + a.cf (n+2)*b.cf 0
   rw [ih]; exact (Int.add_assoc _ _ _).symm

theorem comm (a b:S)(n:Nat):conv a b n=conv b a n := by
 induction n generalizing a b with
 | zero => simp [conv]; grind
 | succ n ih => rw [conv_right, cS, ih]; simp [Int.mul_comm, Int.add_comm]

theorem linear (a b c:S)(n:Nat):conv (plus a b) c n = conv a c n + conv b c n := by
 induction n generalizing a b with
 | zero => simp [conv,plus,Int.add_mul]
 | succ n ih =>
   change (a.cf 0+b.cf 0)*c.cf (n+1)+conv (plus (tail a) (tail b)) c n = (a.cf 0*c.cf (n+1)+conv (tail a) c n)+(b.cf 0*c.cf (n+1)+conv (tail b) c n)
   rw [ih]; grind

theorem scale (t:Int)(a b:S)(n:Nat):conv (sc t a) b n = t*conv a b n := by
 induction n generalizing a with
 | zero => simp [conv,sc,Int.mul_assoc]
 | succ n ih =>
   change (t*a.cf 0)*b.cf (n+1)+conv (sc t (tail a)) b n = t*(a.cf 0*b.cf (n+1)+conv (tail a) b n)
   rw [ih]; grind

theorem assoc (a b c:S)(n:Nat):conv (times a b) c n=conv a (times b c) n := by
 induction n generalizing a with
 | zero => simp [conv,times,Int.mul_assoc]
 | succ n ih =>
   change (a.cf 0*b.cf 0)*c.cf (n+1) + conv (plus (sc (a.cf 0) (tail b)) (times (tail a) b)) c n = a.cf 0*(b.cf 0*c.cf (n+1)+conv (tail b) c n)+conv (tail a) (times b c) n
   rw [linear, scale, ih]; grind

theorem conv_zero (a:S)(n:Nat):conv (const 0) a n=0 := by
 induction n with
 | zero => simp [conv,const]
 | succ n ih =>
   have h : tail (const 0) = const 0 := by apply ext; intro i; simp [tail,const]
   rw [cS,h,ih]; simp [const]
theorem conv_const (t:Int)(a:S)(n:Nat):conv (const t) a n=t * a.cf n := by
 cases n with
 | zero => simp [conv,const]
 | succ n =>
   have h : tail (const t) = const 0 := by apply ext; intro i; simp [tail,const]
   rw [cS,h,conv_zero]; simp [const]

theorem tail_D (a:S): tail (D a)=plus (D (tail a)) (tail (tail a)) := by
 apply ext; intro n; simp [tail,D,plus]; grind
theorem product_rule (a b:S)(n:Nat):
   (D (times a b)).cf n=conv (D a) b n+conv a (D b) n := by
 induction n generalizing a b with
 | zero => simp [D,times,conv,tail]; grind
 | succ n ih =>
   have e := ih (tail a) b
   change ((n+1:Nat):Int)*conv (tail a) b (n+1)=_ at e
   change ((n+2:Nat):Int)*(a.cf 0*b.cf (n+2)+conv (tail a) b (n+1)) =
    (D a).cf 0*b.cf (n+1)+conv (tail (D a)) b n+
    (a.cf 0*(D b).cf (n+1)+conv (tail a) (D b) n)
   rw [tail_D,linear]
   have w := cS (tail a) b n
   change conv (tail a) b (n+1) = a.cf 1 * b.cf (n+1) + conv (tail (tail a)) b n at w
   simp only [D] at *
   grind

def powN (a:S) : Nat → S
| 0 => const 1
| k+1 => times (powN a k) a
instance ringS : CommRing S where
 add := plus
 mul := times
 neg := neg
 sub := fun a b => plus a (neg b)
 natCast := ⟨fun n=>const (n:Int)⟩
 ofNat := fun n=>⟨const (n:Int)⟩
 intCast := ⟨const⟩
 nsmul := ⟨fun n=>sc (n:Int)⟩
 zsmul := ⟨sc⟩
 npow := ⟨powN⟩
 add_zero a := by apply ext; intro n; change a.cf n+(const 0).cf n=a.cf n; simp [const]
 add_comm a b := by apply ext; intro n; exact Int.add_comm _ _
 add_assoc a b c := by apply ext; intro n; exact Int.add_assoc _ _ _
 mul_assoc a b c := by apply ext; exact assoc a b c
 mul_comm a b := by apply ext; exact comm a b
 mul_one a := by apply ext; intro n; change conv a (const 1) n = _; rw [comm,conv_const]; simp
 one_mul a := by apply ext; intro n; change conv (const 1) a n = _; rw [conv_const]; simp
 left_distrib a b c := by apply ext; intro n; exact (comm a (plus b c) n).trans (by rw [linear,comm b a,comm c a]; rfl)
 right_distrib a b c := by apply ext; exact linear a b c
 zero_mul a := by apply ext; intro n; change conv (const 0) a n= _; rw [conv_zero]; simp [const]
 mul_zero a := by apply ext; intro n; change conv a (const 0) n= _; rw [comm, conv_zero]; simp [const]
 pow_zero _ := rfl
 pow_succ _ _ := rfl
 ofNat_succ k := by apply ext; intro n; change (const ↑(k+1)).cf n=(const ↑k).cf n+(const 1).cf n; cases n <;> simp [const]
 nsmul_eq_natCast_mul k a := by apply ext; intro n; exact (conv_const _ _ _).symm
 neg_add_cancel a := by apply ext; intro n; change -a.cf n+a.cf n=(const 0).cf n; simp [const]; omega
 sub_eq_add_neg _ _ := rfl
 neg_zsmul i a := by apply ext; intro n; exact Int.neg_mul _ _
 intCast_neg i := by apply ext; intro n; change (const (-i)).cf n= -(const i).cf n; cases n <;> simp [const]

@[simp] theorem cf_add (a b:S)(n:Nat) : (a+b).cf n=a.cf n+b.cf n := rfl
@[simp] theorem cf_sub (a b:S)(n:Nat) : (a-b).cf n=a.cf n-b.cf n := by change a.cf n + -b.cf n = _; omega
@[simp] theorem cf_neg (a:S)(n:Nat) : (-a).cf n= -a.cf n := rfl
@[simp] theorem cf_num (i n:Nat): (OfNat.ofNat i:S).cf n= if n=0 then (i:Int) else 0 := rfl
@[simp] theorem cf_mul0 (a b:S): (a*b).cf 0=a.cf 0*b.cf 0 := rfl
@[simp] theorem cf_pow0 (a:S)(j:Nat) : (a^j).cf 0=(a.cf 0)^j := by
 induction j with
 | zero => rfl
 | succ j ih => rw [Semiring.pow_succ, cf_mul0, ih, Int.pow_succ]

theorem vanish (a b:S)(n:Nat)(h:∀ k, k≤n→b.cf k=0):conv a b n=0 := by
 induction n generalizing a with
 | zero => simp [h 0 (by omega)]
 | succ n ih => rw [cS, h (n+1) (by omega), ih (tail a) (by intro k hk; apply h; omega)]; simp
theorem cancel_leading_one {a b:S} (h0:a.cf 0=1)(h:a*b=0):b=0 := by
 apply ext; intro n; change b.cf n=(const 0).cf n; simp only [const,ite_self]
 induction n using Nat.strongRecOn with
 | ind n ih =>
   have e := congrArg (fun v:S=>v.cf n) h
   change conv a b n=(const 0).cf n at e
   simp only [const,ite_self] at e
   cases n with
   | zero => simpa [h0] using e
   | succ n =>
     rw [cS,h0,vanish (tail a) b n (by intro k hk; apply ih; omega)] at e
     simpa using e

@[simp] theorem D_num (n:Nat):D (OfNat.ofNat n:S)=0 := by apply ext; intro i; change ((i+1:Nat):Int)*(const _).cf (i+1)=(const 0).cf i; simp [const]
@[simp] theorem D_add (a b:S):D (a+b)=D a+D b := by apply ext; intro i; simp [D,Int.mul_add]
@[simp] theorem D_sub (a b:S):D (a-b)=D a-D b := by apply ext; intro i; simp [D,Int.mul_sub]
@[simp] theorem D_neg (a:S):D (-a)= -D a := by apply ext; intro i; simp [D,Int.mul_neg]
@[simp] theorem D_mul (a b:S):D (a*b)=D a*b+a*D b := by apply ext; exact product_rule a b
@[simp] theorem DX:D X=1 := by apply ext; intro n; change ((n+1:Nat):Int)*X.cf (n+1)=(const 1).cf n; cases n <;> simp [X,const]
theorem D_pow (a:S)(j:Nat):D (a^j)=(OfNat.ofNat j:S)*a^(j-1)*D a := by
 cases j with
 | zero => rw [Semiring.pow_zero,D_num]; grind
 | succ j =>
   induction j with
   | zero => rw [Semiring.pow_succ,Semiring.pow_zero]; grind [D_mul,D_num]
   | succ j ih =>
     rw [Semiring.pow_succ,D_mul,ih]
     simp only [Nat.add_one_sub_one]
     rw [Semiring.ofNat_succ (j+1), Semiring.pow_succ a j]
     grind
end A202062.Power
