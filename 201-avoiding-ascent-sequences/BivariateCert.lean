import Lean

/-! A small executable coefficient normalizer for two-variable integer
polynomials, with a soundness theorem over any commutative ring. -/
open Lean Grind
namespace A202062.Bivariate

private def addL [Add C] : List C→List C→List C
  | [], q => q
  | p, [] => p
  | a::p,b::q => (a+b)::addL p q

private def mulL [Add C] [Mul C] [Zero C] : List C→List C→List C
  | [], _ => []
  | a::p,q => addL (q.map (a*·)) (0::mulL p q)

private def evalL [CommRing R] (f:C→R) (x:R) : List C→R
  | [] => 0
  | a::p => f a+x*evalL f x p

private theorem eAdd {R C:Type} [CommRing R] [Add C] (f:C→R)
    (h : ∀ a b,f (a+b)=f a+f b) (x:R) (p q:List C) :
    evalL f x (addL p q)=evalL f x p+evalL f x q := by
  induction p generalizing q with
  | nil => simp only [evalL,addL]; grind only
  | cons a p ih =>
    cases q with
    | nil => simp only [evalL,addL]; grind only
    | cons b q => simp only [evalL,addL,h,ih]; grind only

private theorem eScale {R C:Type} [CommRing R] [Mul C] (f:C→R)
    (h:∀ a b,f (a*b)=f a*f b) (a:C) (x:R) (q:List C) :
    evalL f x (q.map (a*·))=f a*evalL f x q := by
  induction q with
  | nil => simp only [List.map_nil,evalL]; grind only
  | cons b q ih => simp only [List.map_cons,evalL,h,ih]; grind only

private theorem eMul {R C:Type} [CommRing R] [Add C] [Mul C] [Zero C] (f:C→R)
    (ha : ∀ a b,f (a+b)=f a+f b) (hm:∀ a b,f (a*b)=f a*f b) (hz:f 0=0)
    (x:R) (p q:List C) :
    evalL f x (mulL p q)=evalL f x p*evalL f x q := by
  induction p with
  | nil => simp only [mulL,evalL]; grind only
  | cons a p ih =>
    simp only [mulL,evalL,eAdd f ha,eScale f hm,ih,hz]
    grind only

private abbrev ZP := List Int
private abbrev BP := List ZP
private local instance : Add ZP := ⟨addL⟩
private local instance : Mul ZP := ⟨mulL⟩
private local instance : Zero ZP := ⟨[]⟩

attribute [local instance] Ring.intCast
private def evalZ {R:Type} [CommRing R] (z:R) : ZP→R := evalL (fun a:Int=>(↑a:R)) z
private def evalB {R:Type} [CommRing R] (z x:R) : BP→R := evalL (evalZ z) x

private theorem eZA {R:Type} [CommRing R] (z:R) (a b:ZP) :
    evalZ z (a+b)=evalZ z a+evalZ z b := by
  apply eAdd
  intro a b; grind

private theorem eZM {R:Type} [CommRing R] (z:R) (a b:ZP) :
    evalZ z (a*b)=evalZ z a*evalZ z b := by
  apply eMul
  · intro a b; grind
  · intro a b; grind
  · exact Ring.intCast_ofNat 0

private theorem eBA {R:Type} [CommRing R] (z x:R) (a b:BP) :
    evalB z x (addL a b)=evalB z x a+evalB z x b := eAdd _ (eZA z) _ _ _

private theorem eBM {R:Type} [CommRing R] (z x:R) (a b:BP) :
    evalB z x (mulL a b)=evalB z x a*evalB z x b := eMul _ (eZA z) (eZM z) rfl _ _ _

inductive Expr where
  | con (a:Int)
  | z
  | x
  | add (a b:Expr)
  | mul (a b:Expr)
  | sub (a b:Expr)
  | pow (a:Expr) (n:Nat)

instance : Add Expr := ⟨Expr.add⟩
instance : Mul Expr := ⟨Expr.mul⟩
instance : Sub Expr := ⟨Expr.sub⟩
instance : Neg Expr := ⟨fun a=>Expr.sub (Expr.con 0) a⟩
instance (n:Nat) : OfNat Expr n := ⟨Expr.con (n:Int)⟩
instance : Pow Expr Nat := ⟨Expr.pow⟩

def Expr.eval {R:Type} [CommRing R] (z x:R) : Expr→R
  | .con a => ↑a
  | .z => z
  | .x => x
  | .add a b => a.eval z x+b.eval z x
  | .sub a b => a.eval z x-b.eval z x
  | .mul a b => a.eval z x*b.eval z x
  | .pow a n => a.eval z x^n

private def powB (a:BP) : Nat→BP
  | 0 => [[1]]
  | n+1 => mulL (powB a n) a

private def normal : Expr→BP
  | .con a => [[a]]
  | .z => [[0,1]]
  | .x => [[],[1]]
  | .add a b => addL (normal a) (normal b)
  | .mul a b => mulL (normal a) (normal b)
  | .sub a b => addL (normal a) (mulL [[-1]] (normal b))
  | .pow a n => powB (normal a) n

private theorem eB_const {R:Type} [CommRing R] (z x:R) (a:Int) :
    evalB z x [[a]]=↑a := by
  simp only [evalB,evalZ,evalL]
  grind only

private theorem eB_pow {R:Type} [CommRing R] (z x:R) (a:BP) (n:Nat) :
    evalB z x (powB a n)=evalB z x a^n := by
  induction n with
  | zero => rw [powB,eB_const,Semiring.pow_zero]; exact Ring.intCast_ofNat 1
  | succ n ih => rw [powB,eBM,ih,Semiring.pow_succ]

private theorem correctness {R:Type} [CommRing R] (z x:R) (f:Expr) :
    evalB z x (normal f)=f.eval z x := by
  induction f with
  | con a => exact eB_const z x a
  | z =>
    simp only [normal,Expr.eval,evalB,evalZ,evalL]
    have e1 := Ring.intCast_ofNat (α:=R) 1
    have e0 := Ring.intCast_ofNat (α:=R) 0
    grind only
  | x =>
    simp only [normal,Expr.eval,evalB,evalZ,evalL]
    have e1 := Ring.intCast_ofNat (α:=R) 1
    grind only
  | add a b ih jh => simp only [normal,Expr.eval,eBA,ih,jh]
  | mul a b ih jh => simp only [normal,Expr.eval,eBM,ih,jh]
  | sub a b ih jh =>
    simp only [normal,Expr.eval,eBA,eBM,eB_const,ih,jh]
    have e1 := Ring.intCast_ofNat (α:=R) 1
    have e := Ring.intCast_neg (α:=R) 1
    grind only
  | pow a n ih => simp only [normal,Expr.eval,eB_pow,ih]

private theorem eZero {R C:Type} [CommRing R] [BEq C] [LawfulBEq C] [Zero C] (f:C→R)
    (h0:f 0=0) (x:R) (p:List C) (h:p.all (· == 0)=true) : evalL f x p=0 := by
  induction p with
  | nil => rfl
  | cons a p ih =>
    simp only [List.all_cons,Bool.and_eq_true,beq_iff_eq] at h
    rw [evalL,h.1,h0,ih h.2]
    grind only

def zeroCert (f:Expr) : Bool := (normal f).all (fun p=>p.all (· == 0))

private theorem eval_B_zero {R:Type} [CommRing R] (z x:R) (p:BP)
    (h:p.all (fun row=>row.all (· == 0))=true) : evalB z x p=0 := by
  unfold evalB
  induction p with
  | nil => rfl
  | cons a r ih =>
    have h' : a.all (· == 0)=true ∧ r.all (fun p=>p.all (· == 0))=true := by
      simpa only [List.all_cons,Bool.and_eq_true] using h
    have he : evalZ z a=0 := eZero _ (Ring.intCast_ofNat (α:=R) 0) _ _ h'.1
    rw [evalL,he,ih h'.2]
    grind only

theorem zeroCert_sound {R:Type} [CommRing R] (z x:R) (f:Expr) (h:zeroCert f=true) :
    f.eval z x=0 := by
  rw [←correctness z x f]
  exact eval_B_zero z x (normal f) h


/-- Signed coefficient table, low x-degree first and low z-degree within a row. -/
abbrev Data := List (List Int)
def normalizeData (e:Expr) : Data := normal e
def dataAdd (p q:Data) : Data := addL p q
def dataMul (p q:Data) : Data := mulL p q
def dataSub (p q:Data) : Data := addL p (mulL [[-1]] q)
def dataEval {R:Type} [CommRing R] (z x:R) (p:Data) : R := evalB z x p
def dataEq (p q:Data) : Bool := (dataSub p q).all (fun row=>row.all (· == 0))

theorem data_eval_normal {R:Type} [CommRing R] (z x:R) (e:Expr) :
    dataEval z x (normalizeData e)=e.eval z x := correctness z x e

theorem data_eval_add {R:Type} [CommRing R] (z x:R) (p q:Data) :
    dataEval z x (dataAdd p q)=dataEval z x p+dataEval z x q := eBA z x p q

theorem data_eval_mul {R:Type} [CommRing R] (z x:R) (p q:Data) :
    dataEval z x (dataMul p q)=dataEval z x p*dataEval z x q := eBM z x p q

theorem data_eval_sub {R:Type} [CommRing R] (z x:R) (p q:Data) :
    dataEval z x (dataSub p q)=dataEval z x p-dataEval z x q := by
  unfold dataSub dataEval
  rw [eBA,eBM,eB_const]
  have e₁ := Ring.intCast_ofNat (α:=R) 1
  have e := Ring.intCast_neg (α:=R) 1
  grind only

theorem dataEq_sound {R:Type} [CommRing R] (z x:R) (p q:Data) (h:dataEq p q=true) :
    dataEval z x p=dataEval z x q := by
  have e : dataEval z x (dataSub p q)=0 := eval_B_zero z x _ h
  rw [data_eval_sub] at e
  grind only

#print axioms dataEq_sound
#print axioms zeroCert_sound
end A202062.Bivariate
