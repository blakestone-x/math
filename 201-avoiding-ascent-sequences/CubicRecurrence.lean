import OrdinarySeries
import ScalarDifferential
import CoefficientBridge
open Lean Grind
namespace A202062.Power
open A202062.Scalar
set_option maxRecDepth 12000
set_option maxHeartbeats 4000000
set_option linter.unusedSimpArgs false

@[simp] theorem X0 : X.cf 0=0 := rfl
@[simp] theorem cf_lit0 (i:Nat): (OfNat.ofNat i:S).cf 0=(i:Int) := rfl
private theorem fg0 (g:S) : (fg X g).cf 0 = 1 := by
 unfold fg; simp only [cf_add,cf_sub,cf_mul0,cf_pow0,cf_lit0,X0,Int.zero_mul,Int.zero_pow (by decide : 3 ≠ 0),Int.zero_pow (by decide : 6 ≠ 0),Int.zero_add,Int.add_zero]; rfl
private theorem de_curve (g:S) : D (curve X g) = fg X g * D g + fz X g := by
 unfold curve fg fz
 simp only [D_pow,D_add,D_sub,D_neg,D_mul,D_num,DX,D_num 12000,D_num 4,D_num 335,D_num 1419,D_num 2082,D_num 1249,D_num 272,D_num 27,D_num 1,D_num 148,D_num 226,D_num 1952,D_num 2819,D_num 1512,D_num 298,D_num 28,D_num 3,D_num 16,D_num 400,D_num 1136,D_num 1008,D_num 2,D_num 6,D_num 64,D_num 128,D_num 2010,D_num 7095,D_num 8328,D_num 3747,D_num 544,D_num 8,D_num 1036,D_num 1356,D_num 9760,D_num 11276,D_num 4536,D_num 596,D_num 2800,D_num 6816,D_num 5040,D_num 1088,D_num 48,D_num 5,D_num 512,D_num 896,D_num 384,D_num 32,D_num 800,D_num 2272,D_num 2016,D_num 192,D_num 168,D_num 10050,D_num 7494,D_num 56,D_num 6216,D_num 6780,D_num 9072,D_num 16800,D_num 3264,D_num 96,D_num 3584,D_num 5376,D_num 1920,D_num 256,D_num 5600,D_num 13632,D_num 10080,D_num 2176,D_num 1536,D_num 2688,D_num 1152,D_num 768]
 grind only
private theorem de_fz (g:S) : D (fz X g) = fzz X g + fzg X g * D g := by
 unfold fz fzz fzg
 simp only [D_pow,D_add,D_sub,D_neg,D_mul,D_num,DX,D_num 12000,D_num 4,D_num 335,D_num 1419,D_num 2082,D_num 1249,D_num 272,D_num 27,D_num 1,D_num 148,D_num 226,D_num 1952,D_num 2819,D_num 1512,D_num 298,D_num 28,D_num 3,D_num 16,D_num 400,D_num 1136,D_num 1008,D_num 2,D_num 6,D_num 64,D_num 128,D_num 2010,D_num 7095,D_num 8328,D_num 3747,D_num 544,D_num 8,D_num 1036,D_num 1356,D_num 9760,D_num 11276,D_num 4536,D_num 596,D_num 2800,D_num 6816,D_num 5040,D_num 1088,D_num 48,D_num 5,D_num 512,D_num 896,D_num 384,D_num 32,D_num 800,D_num 2272,D_num 2016,D_num 192,D_num 168,D_num 10050,D_num 7494,D_num 56,D_num 6216,D_num 6780,D_num 9072,D_num 16800,D_num 3264,D_num 96,D_num 3584,D_num 5376,D_num 1920,D_num 256,D_num 5600,D_num 13632,D_num 10080,D_num 2176,D_num 1536,D_num 2688,D_num 1152,D_num 768]
 grind only
private theorem de_fg (g:S) : D (fg X g) = fzg X g + fgg X g * D g := by
 unfold fg fzg fgg
 simp only [D_pow,D_add,D_sub,D_neg,D_mul,D_num,DX,D_num 12000,D_num 4,D_num 335,D_num 1419,D_num 2082,D_num 1249,D_num 272,D_num 27,D_num 1,D_num 148,D_num 226,D_num 1952,D_num 2819,D_num 1512,D_num 298,D_num 28,D_num 3,D_num 16,D_num 400,D_num 1136,D_num 1008,D_num 2,D_num 6,D_num 64,D_num 128,D_num 2010,D_num 7095,D_num 8328,D_num 3747,D_num 544,D_num 8,D_num 1036,D_num 1356,D_num 9760,D_num 11276,D_num 4536,D_num 596,D_num 2800,D_num 6816,D_num 5040,D_num 1088,D_num 48,D_num 5,D_num 512,D_num 896,D_num 384,D_num 32,D_num 800,D_num 2272,D_num 2016,D_num 192,D_num 168,D_num 10050,D_num 7494,D_num 56,D_num 6216,D_num 6780,D_num 9072,D_num 16800,D_num 3264,D_num 96,D_num 3584,D_num 5376,D_num 1920,D_num 256,D_num 5600,D_num 13632,D_num 10080,D_num 2176,D_num 1536,D_num 2688,D_num 1152,D_num 768]
 grind only

theorem concrete_ode (g:S) (h:curve X g=0):
 l0 X g+l1 X*D g+l2 X*D (D g)=0 := by
 have h1 := congrArg D h
 rw [de_curve, D_num 0] at h1
 have h2 := congrArg D h1
 rw [D_add,D_mul,de_fg,de_fz,D_num 0] at h2
 have h3 := elim X g
 rw [h] at h3
 apply cancel_leading_one (fg0 g)
 apply cancel_leading_one (fg0 g)
 apply cancel_leading_one (fg0 g)
 grind only

theorem Xmul0 (a:S) : (X*a).cf 0=0 := by change 0 * a.cf 0 = 0; omega
theorem XmulS (a:S)(n:Nat) : (X*a).cf (n+1)=a.cf n := by
 change 0*a.cf (n+1)+conv (tail X) a n=_
 have h:tail X=const 1 := by apply ext; intro k; cases k <;> simp [tail,X,const]
 rw [h,conv_const]; omega
theorem shift_pow (a:S)(k n:Nat): (X^k*a).cf (n+k)=a.cf n := by
 induction k with
 | zero => rw [Semiring.pow_zero,Semiring.one_mul]; rfl
 | succ k ih =>
   rw [Semiring.pow_succ,CommSemiring.mul_comm (X^k) X,Semiring.mul_assoc]
   exact (XmulS _ (n+k)).trans ih

theorem const_act (c:Int)(a:S)(n:Nat): (const c*a).cf n=c*a.cf n := conv_const _ _ _
theorem theta_cf (a:S)(n:Nat): (X*D a).cf n=(n:Int)*a.cf n := by
 cases n with
 | zero => rw [Xmul0]; simp
 | succ n => rw [XmulS]; rfl
def sh (j:Int)(a:S):S := X*D a-const j*a
def wt (u v w j:Int)(a:S):S := const u*sh j (sh j a)+const v*sh j a+const w*a
theorem sh_cf (j:Int)(a:S)(n:Nat): (sh j a).cf n=((n:Int)-j)*a.cf n := by
 simp only [sh,cf_sub,theta_cf,const_act]; grind
theorem wt_cf (u v w j:Int)(a:S)(n:Nat):
 (wt u v w j a).cf n=(u*((n:Int)-j)*((n:Int)-j)+v*((n:Int)-j)+w)*a.cf n := by
 simp only [wt,cf_add,sh_cf,const_act]; grind

def eu (a:S):S :=
 X^5 * wt 2 1 0 0 a+X^4 * wt 6 45 60 1 a+X^3 * wt (-34) (-263) (-480) 2 a+
 X^2 * wt 44 421 984 3 a+X^1 * wt (-20) (-235) (-684) 4 a+X^0 * wt 2 31 120 5 a
def corr : S := 4*X^4-30*X^3+48*X^2-36*X+15
theorem convert (a:S) : eu a = l0 X a + l1 X*D a + l2 X*D (D a)+corr := by
 unfold eu wt sh l0 l1 l2 corr
 have dn (i:Int) : D (const i)=0 := by
   apply ext; intro n; change ((n+1:Nat):Int)*(const i).cf (n+1)=(const 0).cf n; simp [const]
 simp only [D_add,D_sub,D_mul,dn,DX]
 have cn (i:Int) : const (-i)= -const i := by apply ext; intro n; cases n <;> simp [const,neg]
 simp only [cn]
 have h0 : const 0 = (0:S) := rfl
 have h1 : const 1 = (1:S) := rfl
 have h2 : const 2 = (2:S) := rfl
 have h3 : const 3 = (3:S) := rfl
 have h4 : const 4 = (4:S) := rfl
 have h5 : const 5 = (5:S) := rfl
 have h6 : const 6 = (6:S) := rfl
 have h20 : const 20 = (20:S) := rfl
 have h31 : const 31 = (31:S) := rfl
 have h34 : const 34 = (34:S) := rfl
 have h44 : const 44 = (44:S) := rfl
 have h45 : const 45 = (45:S) := rfl
 have h60 : const 60 = (60:S) := rfl
 have h120 : const 120 = (120:S) := rfl
 have h235 : const 235 = (235:S) := rfl
 have h263 : const 263 = (263:S) := rfl
 have h421 : const 421 = (421:S) := rfl
 have h480 : const 480 = (480:S) := rfl
 have h684 : const 684 = (684:S) := rfl
 have h984 : const 984 = (984:S) := rfl
 grind only

theorem extract (a:S)(n:Nat) : (eu a).cf (n+5)=A202062.recurrence a.cf n := by
 unfold eu A202062.recurrence A202062.poly
 simp only [cf_add]
 rw [show (X^5 * wt 2 1 0 0 a).cf (n+5)=_ from shift_pow _ 5 (n+0)]
 rw [show (X^4 * wt 6 45 60 1 a).cf (n+5)=_ from shift_pow _ 4 (n+1)]
 rw [show (X^3 * wt (-34) (-263) (-480) 2 a).cf (n+5)=_ from shift_pow _ 3 (n+2)]
 rw [show (X^2 * wt 44 421 984 3 a).cf (n+5)=_ from shift_pow _ 2 (n+3)]
 rw [show (X^1 * wt (-20) (-235) (-684) 4 a).cf (n+5)=_ from shift_pow _ 1 (n+4)]
 rw [show (X^0 * wt 2 31 120 5 a).cf (n+5)=_ from shift_pow _ 0 (n+5)]
 simp only [wt_cf, Int.natCast_add]; grind

theorem Xpow_late (k n:Nat): (X^k).cf ((n+1)+k)=0 := by
 have h := shift_pow (1:S) k (n+1)
 rw [Semiring.mul_one] at h
 exact h.trans rfl
theorem corr_late (n:Nat):corr.cf (n+5)=0 := by
 unfold corr
 rw [show (4:S)=const 4 from rfl,show (30:S)=const 30 from rfl,show (48:S)=const 48 from rfl,show (36:S)=const 36 from rfl]
 simp only [cf_add,cf_sub,const_act]
 rw [Xpow_late 4 n,Xpow_late 3 (n+1),Xpow_late 2 (n+2)]
 have hx : X.cf (n+5)=0 := rfl
 have hn : (15:S).cf (n+5)=0 := rfl
 rw [hx,hn]; decide
/-- A concrete integral formal-power-series solution of the primitive cubic
satisfies every coefficient equation, with no differential or regularity hypotheses. -/
theorem cubic_implies_recurrence (a:S)(ha:curve X a=0)(n:Nat) :
 A202062.recurrence a.cf n=0 := by
 rw [← extract,convert,concrete_ode a ha,cf_add,corr_late]
 change 0+0=0; decide
end A202062.Power
#print axioms A202062.Power.cubic_implies_recurrence
