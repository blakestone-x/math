import Mathlib.Tactic
namespace GoldenMahlerFormal
set_option maxRecDepth 100000
set_option maxHeartbeats 0
abbrev E := Int × Int
abbrev Triple := E × E × E
abbrev Col := List E × Nat × E
abbrev Edge := E × E
abbrev Joint := Nat × E

def z : E := (0,0)
def one : E := (1,0)
def c : E := (0,1)
def cp : E := (1,1)
def addE (x y : E) : E := (x.1+y.1,x.2+y.2)
def negE (x : E) : E := (-x.1,-x.2)
def subE (x y : E) : E := addE x (negE y)
def mulE (x y : E) : E := (x.1*y.1+x.2*y.2,x.1*y.2+x.2*y.1-x.2*y.2)
def powE (x : E) : Nat → E
  | 0 => one
  | n+1 => mulE (powE x n) x
def normE (x : E) : Int := x.1^2-x.1*x.2-x.2^2
def unitE (x : E) : Prop := normE x=1 ∨ normE x= -1
def unitB (x : E) : Bool := normE x==1 || normE x== -1
def invE (x : E) : E := ((x.1-x.2)*normE x,-x.2*normE x)
def divE (x y : E) : E := mulE x (invE y)
def sumE (xs : List E) : E := xs.foldr addE z
def prodE (xs : List E) : E := xs.foldr mulE one
def c2 : E := mulE c c
def cp2 : E := mulE cp cp
def tr (v : Triple) (i : Nat) : E := if i=0 then v.1 else if i=1 then v.2.1 else v.2.2
def table : List (List Col) :=
  [[([one,z,z,z,z],0,one),([z,z,z,one,z],1,c),([z,z,z,one,negE c],1,negE c),
    ([z,one,negE c,negE c,one],2,one),([one,z,negE one,c,c],2,negE one)],
   [([z,z,z,one,z],1,one),([z,z,one,negE c,z],1,c),([z,z,one,negE c,negE c],1,negE c),
    ([one,z,negE one,c,c],2,c),([one,negE c,negE c,one,z],2,negE c)],
   [([z,z,z,one,z],1,cp),([z,z,z,one,negE cp],1,negE cp),([z,one,z,negE cp,cp],2,one),
    ([one,negE cp,z,cp,negE one],2,negE one),([one,negE cp,one,z,z],2,one)]]
def getCol (q : List Col) (i : Nat) : Col := q[i]?.getD ([],0,z)
def getEntry (q : List Col) (i j : Nat) : E := (getCol q j).1[i]?.getD z
def det : Nat → List (List E) → E
  | 0,_ => one
  | n+1,M =>
    let f := fun i : Nat =>
      let v := mulE ((M[0]?.getD [])[i]?.getD z)
        (det n (M.drop 1 |>.map (fun row => row.eraseIdx i)))
      if i%2=0 then v else negE v
    sumE ((List.range (n+1)).map f)
def digit (i : Nat) : E := [one,c,one,z,z][i]?.getD z
def pencilEntry (t i j : Nat) (second : Bool) : E :=
  let f := fun s : Nat =>
    let k := i+j+s
    if second then (if k<5 then z else digit (k-5))
    else if k<5 then digit k else z
  if t=0 then f 0 else if t=1 then f 1 else addE (f 0) (f 1)
def bil (t : Nat) (u v : List E) (second : Bool) : E :=
  sumE ((List.range 5).map (fun i =>
    sumE ((List.range 5).map (fun j =>
      mulE (mulE (u[i]?.getD z) (pencilEntry t i j second)) (v[j]?.getD z)))))
def validate : Bool :=
  (List.range 3).all (fun t =>
    let q := table[t]?.getD []
    let D := det 5 (q.map Prod.fst)
    unitB D && (D==[c,negE c2,cp][t]?.getD z) &&
    (prodE (q.map (fun v => v.2.2))==mulE D D) &&
    ((q.filter (fun v=>v.2.1==1)).length == [2,3,2][t]?.getD 0) &&
    ((q.filter (fun v=>v.2.1==2)).length == [2,2,3][t]?.getD 0) &&
    (List.range 5).all (fun i =>
      let qi := getCol q i
      unitB qi.2.2 &&
      (List.range 5).all (fun j =>
        let qj := getCol q j
        (bil t qi.1 qj.1 false == (if i=j ∧ qi.2.1≠1 then qi.2.2 else z)) &&
        (bil t qi.1 qj.1 true == (if i=j ∧ qi.2.1≠0 then qi.2.2 else z)))))

theorem congruences : validate=true := by decide

def edges : List Edge := [(c,cp),(negE cp2,negE one),(negE c2,negE one),(one,cp2),(one,c2)]
def nextTable : List (List Nat) := [[0,1,2,3,4],[3,1,4,3,4],[2,1,2,3,4],[3,1,2,3,4],[2,1,4,3,4]]
def ex (i : Nat) : Edge := edges[i]?.getD (z,z)
def nextIndex (i r : Nat) : Nat := (nextTable[i]?.getD [])[r]?.getD 0
def weights (e : Edge) : List E :=
  let (t,u) := e
  let d := subE t u
  [one,negE (mulE c d),divE d c,negE (divE (prodE [c,t,u]) d),divE (mulE t u) (mulE c d)]
def nextPairs (e : Edge) : List Edge :=
  let (t,u) := e
  let d := subE t u
  [(negE (mulE c d),negE (mulE cp d)),(negE cp2,negE one),
    (divE (mulE c t) d,divE (mulE c u) d),(one,cp2),(one,c2)]
def allSubsets : List (List Nat) := (List.range 32).map (fun m => (List.range 5).filter (fun i => Nat.testBit m i))
def normalizedMinor (q : List Col) (r : Nat) (e : Edge) : E :=
  let E := if r=0 then [] else (List.range 5).drop r
  let Is := allSubsets.filter (fun I => I.length==E.length)
  sumE (Is.map (fun I =>
    let d := det E.length (E.map (fun i => I.map (getEntry q i)))
    let factors := (List.range 5).map (fun i =>
      let col := getCol q i
      if i∈I then invE col.2.2 else if r=0 then one else tr (one,e.1,e.2) col.2.1)
    mulE (mulE d d) (prodE factors)))
def explicitW (e : Edge) : List Triple :=
  let (t,u) := e
  let d := subE t u
  let d2 := mulE d d
  [(one,one,one),(one,negE (mulE c d),negE (mulE cp d)),
    (negE (mulE c d),negE d2,negE d2),
    (negE d2,negE (mulE t d2),negE (mulE u d2)),
    (prodE [c,t,u,d],prodE [c,t,t,u,d],prodE [cp,t,u,u,d])]
def goodTriple (x : Triple) : Bool := unitB x.1 && unitB x.2.1 && unitB x.2.2
def ratioChecks : Bool :=
  (List.range 5).all (fun i =>
    let e := ex i
    let W := explicitW e
    let gains := W.map (fun (a,b,g) => (divE b a,divE g a)) ++ [e]
    let as := W.map Prod.fst ++ [prodE [e.1,e.1,e.2,e.2]]
    unitB e.1 && unitB e.2 && unitB (subE e.1 e.2) &&
    (nextPairs e == (List.range 5).map (fun r=>ex (nextIndex i r))) &&
    (List.range 5).all (fun r =>
      let ww := W[r]?.getD (z,z,z)
      let g := gains[r]?.getD (z,z)
      let g' := gains[r+1]?.getD (z,z)
      let k := (weights e)[r]?.getD z
      goodTriple ww &&
      (ww == (normalizedMinor (table[0]?.getD []) r e,
        normalizedMinor (table[1]?.getD []) r e,normalizedMinor (table[2]?.getD []) r e)) &&
      ((divE g'.1 g.1,divE g'.2 g.2)==ex (nextIndex i r)) &&
      unitB k && (k==divE (as[r+1]?.getD z) (as[r]?.getD z))))

theorem ratios_exact : ratioChecks=true := by decide

def joint : List Joint := [(0,c),(1,negE cp2),(2,negE c2),(3,negE cp2),(3,one),(4,negE c2),(4,one)]
def jointStep (s : Joint) (r : Nat) : Joint :=
  let k := weights (ex s.1)
  let b := if r<4 then divE (k[r+1]?.getD z) (k[r]?.getD z) else divE s.2 (k[4]?.getD z)
  (nextIndex s.1 r,b)
def jointCheck : Bool :=
  joint.contains (0,c) &&
  joint.all (fun s => unitB s.2 && (List.range 5).all (fun r => joint.contains (jointStep s r)))

theorem joint_exact : jointCheck=true := by decide

theorem unitB_iff (x : E) : unitB x=true ↔ unitE x := by
  simp [unitB,unitE]
theorem norm_mul (x y : E) : normE (mulE x y)=normE x*normE y := by
  simp [normE,mulE]
  ring
theorem unit_mul {x y : E} (hx : unitE x) (hy : unitE y) : unitE (mulE x y) := by
  unfold unitE at *
  rw [norm_mul]
  rcases hx with h|h <;> rcases hy with k|k <;> simp [h,k]
theorem unit_inv {x : E} (hx : unitE x) : unitE (invE x) := by
  have he : normE (invE x)=normE x^3 := by
    simp [normE,invE]
    ring
  rw [unitE,he]
  rcases hx with h|h <;> simp [h]
theorem unit_div {x y : E} (hx : unitE x) (hy : unitE y) : unitE (divE x y) :=
  unit_mul hx (unit_inv hy)
theorem unit_pow {x : E} (hx : unitE x) (n : Nat) : unitE (powE x n) := by
  induction n with
  | zero => norm_num [powE,unitE,one,normE]
  | succ n ih => exact unit_mul ih hx
theorem mul_inv_sound {x : E} (hx : unitE x) : mulE x (invE x)=one := by
  have h : mulE x (invE x)=(normE x^2,0) := by
    apply Prod.ext <;> simp [mulE,invE,normE] <;> ring
  rw [h]
  rcases hx with h|h <;> simp [h,one]

theorem joint_init : (0,c)∈joint :=
  List.contains_iff_mem.mp ((Bool.and_eq_true _ _).mp joint_exact).1
theorem joint_good_closed {s : Joint} (hs : s∈joint) :
    unitE s.2 ∧ ∀ r : Fin 5,jointStep s r.val∈joint := by
  have ha := List.all_eq_true.mp ((Bool.and_eq_true _ _).mp joint_exact).2 s hs
  have hb := (Bool.and_eq_true _ _).mp ha
  exact ⟨(unitB_iff _).mp hb.1,fun r => List.contains_iff_mem.mp (List.all_eq_true.mp hb.2 _ (List.mem_range.mpr r.isLt))⟩

theorem joint_root_stable : jointStep (0,c) 0=(0,c) := by decide

theorem recurrence_joint_units (S : Nat → Joint) (hbase : S 0=(0,c))
    (hrec : ∀ n : Nat, ∀ r : Fin 5,S (5*n+r.val)=jointStep (S n) r.val) :
    ∀ n, S n∈joint ∧ unitE (S n).2 := by
  have hm : ∀ n,S n∈joint := by
    intro n
    induction n using Nat.strong_induction_on with
    | h n ih =>
      by_cases hn : n=0
      · subst n; rw [hbase]; exact joint_init
      · let r : Fin 5 := ⟨n%5,Nat.mod_lt _ (by decide)⟩
        have hd : n/5<n := Nat.div_lt_self (by omega) (by decide)
        have he : 5*(n/5)+r.val=n := by dsimp [r]; omega
        rw [← he,hrec]
        exact (joint_good_closed (ih _ hd)).2 r
  intro n
  exact ⟨hm n,(joint_good_closed (hm n)).1⟩

def unitTriple (F : Triple) : Prop := unitE F.1 ∧ unitE F.2.1 ∧ unitE F.2.2

theorem W_units (i r : Fin 5) : unitTriple ((explicitW (ex i.val))[r.val]?.getD (z,z,z)) := by
  have h : ∀ i r : Fin 5, goodTriple ((explicitW (ex i.val))[r.val]?.getD (z,z,z))=true := by decide
  have hi := h i r
  simp only [goodTriple,Bool.and_eq_true,unitB_iff] at hi
  exact ⟨hi.1.1,hi.1.2,hi.2⟩

def normalized (F G : Triple) (e : Edge) (r : Nat) : Triple :=
  let X := divE F.2.1 F.1
  let Y := divE F.2.2 F.1
  let factor := mulE (powE F.1 (5-r)) (powE G.1 r)
  let W := (explicitW e)[r]?.getD (z,z,z)
  (mulE factor (mulE (mulE (powE X 2) (powE Y 2)) W.1),
   mulE factor (mulE (mulE (powE X 3) (powE Y 2)) W.2.1),
   mulE factor (mulE (mulE (powE X 2) (powE Y 3)) W.2.2))

theorem normalized_units (F G : Triple) (hF : unitTriple F) (hG : unitTriple G) (i r : Fin 5) :
    unitTriple (normalized F G (ex i.val) r.val) := by
  have hx := unit_div hF.2.1 hF.1
  have hy := unit_div hF.2.2 hF.1
  have hf := unit_mul (unit_pow hF.1 (5-r.val)) (unit_pow hG.1 r.val)
  have hw := W_units i r
  exact ⟨unit_mul hf (unit_mul (unit_mul (unit_pow hx 2) (unit_pow hy 2)) hw.1),
    unit_mul hf (unit_mul (unit_mul (unit_pow hx 3) (unit_pow hy 2)) hw.2.1),
    unit_mul hf (unit_mul (unit_mul (unit_pow hx 2) (unit_pow hy 3)) hw.2.2)⟩

theorem all_determinants_units (D : Nat → Triple) (labels : Nat → Fin 5)
    (h0 : D 0=(one,one,one)) (h1 : D 1=(one,c,cp))
    (hrec : ∀ n : Nat, ∀ r : Fin 5,D (5*n+r.val)=normalized (D n) (D (n+1)) (ex (labels n).val) r.val) :
    ∀ n,unitTriple (D n) := by
  intro n
  induction n using Nat.strong_induction_on with
  | h n ih =>
    by_cases hn : n=0
    · subst n; rw [h0]; norm_num [unitTriple,unitE,normE,one]
    · by_cases hn1 : n=1
      · subst n; rw [h1]; norm_num [unitTriple,unitE,normE,one,c,cp]
      · let r : Fin 5 := ⟨n%5,Nat.mod_lt _ (by decide)⟩
        have hd : n/5<n := Nat.div_lt_self (by omega) (by decide)
        have hd1 : n/5+1<n := by omega
        have he : 5*(n/5)+r.val=n := by dsimp [r]; omega
        rw [← he,hrec]
        exact normalized_units _ _ (ih _ hd) (ih _ hd1) _ _

section Specialization
variable {R : Type*} [CommRing R]
def eval (x : R) (u : E) : R := (u.1:R)+(u.2:R)*x
theorem eval_mul (x : R) (hx : x^2+x-1=0) (a b : E) :
    eval x (mulE a b)=eval x a*eval x b := by
  simp [eval,mulE]
  linear_combination -((a.2:R)*(b.2:R))*hx
theorem eval_unit (x : R) (hx : x^2+x-1=0) (u : E) (hu : unitE u) :
    eval x u*eval x (invE u)=1 := by
  rw [← eval_mul x hx,mul_inv_sound hu]
  simp [eval,one]
theorem eval_nonzero [Nontrivial R] (x : R) (hx : x^2+x-1=0) (u : E) (hu : unitE u) :
    eval x u≠0 := by
  intro h
  have he := eval_unit x hx u hu
  simp [h] at he
theorem all_specialized_nonzero [Nontrivial R] (x : R) (hx : x^2+x-1=0)
    (D : Nat → Triple) (labels : Nat → Fin 5)
    (h0 : D 0=(one,one,one)) (h1 : D 1=(one,c,cp))
    (hrec : ∀ n : Nat, ∀ r : Fin 5,D (5*n+r.val)=normalized (D n) (D (n+1)) (ex (labels n).val) r.val) :
    ∀ n,eval x (D n).1≠0 ∧ eval x (D n).2.1≠0 ∧ eval x (D n).2.2≠0 := by
  intro n
  have h := all_determinants_units D labels h0 h1 hrec n
  exact ⟨eval_nonzero x hx _ h.1,eval_nonzero x hx _ h.2.1,eval_nonzero x hx _ h.2.2⟩
end Specialization
end GoldenMahlerFormal
#print axioms GoldenMahlerFormal.congruences
#print axioms GoldenMahlerFormal.ratios_exact
#print axioms GoldenMahlerFormal.joint_exact
#print axioms GoldenMahlerFormal.unitB_iff
#print axioms GoldenMahlerFormal.norm_mul
#print axioms GoldenMahlerFormal.unit_mul
#print axioms GoldenMahlerFormal.unit_inv
#print axioms GoldenMahlerFormal.unit_div
#print axioms GoldenMahlerFormal.unit_pow
#print axioms GoldenMahlerFormal.mul_inv_sound
#print axioms GoldenMahlerFormal.joint_init
#print axioms GoldenMahlerFormal.joint_good_closed
#print axioms GoldenMahlerFormal.joint_root_stable
#print axioms GoldenMahlerFormal.recurrence_joint_units
#print axioms GoldenMahlerFormal.W_units
#print axioms GoldenMahlerFormal.normalized_units
#print axioms GoldenMahlerFormal.all_determinants_units
#print axioms GoldenMahlerFormal.eval_mul
#print axioms GoldenMahlerFormal.eval_unit
#print axioms GoldenMahlerFormal.eval_nonzero
#print axioms GoldenMahlerFormal.all_specialized_nonzero
