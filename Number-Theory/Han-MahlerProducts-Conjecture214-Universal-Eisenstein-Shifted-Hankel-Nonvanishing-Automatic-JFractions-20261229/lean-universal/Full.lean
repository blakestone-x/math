import Mathlib.Tactic
namespace EisensteinMahlerFormal
set_option maxHeartbeats 0
set_option maxRecDepth 100000
abbrev E := Int × Int
abbrev Triple := E × E × E
abbrev Col := Triple × Nat × E
abbrev State := Nat × Triple × Triple

def z : E := (0,0)
def one : E := (1,0)
def w : E := (0,1)
def addE (x y : E) : E := (x.1+y.1,x.2+y.2)
def negE (x : E) : E := (-x.1,-x.2)
def mulE (x y : E) : E := (x.1*y.1-x.2*y.2,x.1*y.2+x.2*y.1-x.2*y.2)
def powE (x : E) : Nat → E
  | 0 => one
  | n+1 => mulE (powE x n) x
def sumE (xs : List E) : E := xs.foldr addE z
def units : List E := [(1,0),(-1,0),(0,1),(0,-1),(-1,-1),(1,1)]
def isUnit (x : E) : Bool := units.contains x

def tr (v : Triple) (i : Nat) : E := if i=0 then v.1 else if i=1 then v.2.1 else v.2.2
def table : List (List Col) := [[(((0,0),(0,0),(1,0)),1,(0,1)),(((1,0),(0,0),(0,0)),0,(1,0)),(((1,0),(1,1),(0,1)),2,(-1,0))],[(((0,0),(1,0),(0,0)),1,(1,0)),(((0,0),(1,0),(1,1)),1,(-1,0)),(((1,0),(1,1),(0,1)),2,(0,1))],[(((0,0),(0,0),(1,0)),1,(0,1)),(((1,0),(0,0),(1,1)),2,(1,1)),(((1,0),(0,1),(0,0)),2,(-1,-1))]]
def getCol (q : List Col) (i : Nat) : Col := q[i]?.getD ((z,z,z),0,z)
def det2 (a b c d : E) : E := addE (mulE a d) (negE (mulE b c))
def det3 (q : List Col) : E :=
  let a := (getCol q 0).1
  let b := (getCol q 1).1
  let c := (getCol q 2).1
  sumE [mulE a.1 (det2 b.2.1 c.2.1 b.2.2 c.2.2),
    negE (mulE b.1 (det2 a.2.1 c.2.1 a.2.2 c.2.2)),
    mulE c.1 (det2 a.2.1 b.2.1 a.2.2 b.2.2)]
def minor (q : List Col) (r : Nat) (I : List Nat) : E :=
  if r=0 then one else if r=1 then
    let a := (getCol q (I[0]?.getD 0)).1
    let b := (getCol q (I[1]?.getD 0)).1
    det2 a.2.1 b.2.1 a.2.2 b.2.2
  else (getCol q (I[0]?.getD 0)).1.2.2
def choices (r : Nat) : List (List Nat) :=
  if r=0 then [[]] else if r=1 then [[0,1],[0,2],[1,2]] else [[0],[1],[2]]
def component (q : List Col) (m : Nat) (F G : Triple) (r : Nat) : E :=
  let N := (m+(if r=0 then 0 else 1))%6
  let factor := powE (det3 q) ((6-(2*N)%6)%6)
  let term := fun I : List Nat =>
    let f := fun i : Nat =>
      let col := getCol q i
      if r=0 ∨ i∈I then mulE (powE col.2.2 m) (tr F col.2.1)
      else mulE (powE col.2.2 N) (tr G col.2.1)
    let d := minor q r I
    mulE (mulE (mulE (mulE d d) (f 0)) (f 1)) (f 2)
  mulE factor (sumE ((choices r).map term))
def value (m : Nat) (F G : Triple) (r : Nat) : Triple :=
  (component (table[0]?.getD []) m F G r,component (table[1]?.getD []) m F G r,component (table[2]?.getD []) m F G r)
def initial : State := (0,(one,one,one),(one,w,addE one w))
def step (s : State) (r : Nat) : State :=
  let (m,F,G) := s
  let a := value m F G r
  let b := if r=2 then value ((m+1)%6) G (z,z,z) 0 else value m F G (r+1)
  ((3*m+r)%6,a,b)
def goodTriple (t : Triple) : Bool := isUnit t.1 && isUnit t.2.1 && isUnit t.2.2
def good (s : State) : Bool := goodTriple s.2.1 && goodTriple s.2.2
def cert : List State := [
  (0,((1,0),(1,0),(1,0)),((1,0),(0,1),(1,1))),
  (1,((1,0),(0,1),(1,1)),((1,1),(-1,-1),(0,1))),
  (2,((1,1),(-1,-1),(0,1)),((1,0),(0,1),(1,1))),
  (3,((1,0),(0,1),(1,1)),((1,1),(-1,-1),(0,1))),
  (4,((1,1),(-1,-1),(0,1)),((0,1),(1,0),(-1,0))),
  (5,((0,1),(1,0),(-1,0)),((1,1),(-1,-1),(0,1))),
  (0,((1,1),(-1,-1),(0,1)),((1,0),(1,0),(-1,0))),
  (1,((1,0),(1,0),(-1,0)),((1,1),(-1,-1),(0,1))),
  (0,((1,1),(-1,-1),(0,1)),((0,1),(1,0),(-1,0))),
  (1,((0,1),(1,0),(-1,0)),((-1,0),(0,1),(-1,-1))),
  (2,((-1,0),(0,1),(-1,-1)),((0,1),(1,0),(-1,0))),
  (3,((0,1),(1,0),(-1,0)),((1,1),(0,1),(-1,-1))),
  (4,((1,1),(0,1),(-1,-1)),((0,1),(1,0),(-1,0))),
  (1,((1,0),(1,0),(-1,0)),((1,1),(0,1),(-1,-1))),
  (2,((1,1),(0,1),(-1,-1)),((1,0),(1,0),(-1,0))),
  (3,((1,0),(1,0),(-1,0)),((1,1),(0,1),(-1,-1))),
  (3,((0,1),(1,0),(-1,0)),((-1,0),(0,1),(-1,-1))),
  (4,((-1,0),(0,1),(-1,-1)),((-1,-1),(-1,-1),(0,-1))),
  (5,((-1,-1),(-1,-1),(0,-1)),((-1,0),(0,1),(-1,-1))),
  (0,((-1,0),(0,1),(-1,-1)),((0,1),(-1,-1),(0,-1))),
  (1,((0,1),(-1,-1),(0,-1)),((-1,0),(0,1),(-1,-1))),
  (4,((1,1),(0,1),(-1,-1)),((0,1),(-1,-1),(0,-1))),
  (5,((0,1),(-1,-1),(0,-1)),((1,1),(0,1),(-1,-1))),
  (0,((1,1),(0,1),(-1,-1)),((0,1),(-1,-1),(0,-1))),
  (0,((1,1),(0,1),(-1,-1)),((1,0),(-1,-1),(0,-1))),
  (1,((1,0),(-1,-1),(0,-1)),((1,1),(0,1),(-1,-1))),
  (0,((-1,0),(0,1),(-1,-1)),((-1,-1),(-1,-1),(0,-1))),
  (1,((-1,-1),(-1,-1),(0,-1)),((0,-1),(1,0),(1,0))),
  (2,((0,-1),(1,0),(1,0)),((-1,-1),(-1,-1),(0,-1))),
  (3,((-1,-1),(-1,-1),(0,-1)),((-1,0),(1,0),(1,0))),
  (4,((-1,0),(1,0),(1,0)),((-1,-1),(-1,-1),(0,-1))),
  (1,((0,1),(-1,-1),(0,-1)),((-1,0),(1,0),(1,0))),
  (2,((-1,0),(1,0),(1,0)),((0,1),(-1,-1),(0,-1))),
  (3,((0,1),(-1,-1),(0,-1)),((-1,0),(1,0),(1,0))),
  (3,((0,1),(-1,-1),(0,-1)),((1,1),(1,0),(1,0))),
  (4,((1,1),(1,0),(1,0)),((0,1),(-1,-1),(0,-1))),
  (1,((1,0),(-1,-1),(0,-1)),((1,1),(1,0),(1,0))),
  (2,((1,1),(1,0),(1,0)),((1,0),(-1,-1),(0,-1))),
  (3,((1,0),(-1,-1),(0,-1)),((1,1),(1,0),(1,0))),
  (3,((-1,-1),(-1,-1),(0,-1)),((0,-1),(1,0),(1,0))),
  (4,((0,-1),(1,0),(1,0)),((1,0),(0,1),(1,1))),
  (5,((1,0),(0,1),(1,1)),((0,-1),(1,0),(1,0))),
  (0,((0,-1),(1,0),(1,0)),((-1,-1),(0,1),(1,1))),
  (1,((-1,-1),(0,1),(1,1)),((0,-1),(1,0),(1,0))),
  (4,((-1,0),(1,0),(1,0)),((-1,-1),(0,1),(1,1))),
  (5,((-1,-1),(0,1),(1,1)),((-1,0),(1,0),(1,0))),
  (0,((-1,0),(1,0),(1,0)),((-1,-1),(0,1),(1,1))),
  (0,((-1,0),(1,0),(1,0)),((0,1),(0,1),(1,1))),
  (1,((0,1),(0,1),(1,1)),((-1,0),(1,0),(1,0))),
  (4,((1,1),(1,0),(1,0)),((0,1),(0,1),(1,1))),
  (5,((0,1),(0,1),(1,1)),((1,1),(1,0),(1,0))),
  (0,((1,1),(1,0),(1,0)),((0,1),(0,1),(1,1))),
  (0,((1,1),(1,0),(1,0)),((1,0),(0,1),(1,1))),
  (1,((1,0),(0,1),(1,1)),((1,1),(1,0),(1,0))),
  (0,((0,-1),(1,0),(1,0)),((1,0),(0,1),(1,1))),
  (3,((1,0),(0,1),(1,1)),((0,-1),(-1,-1),(0,1))),
  (4,((0,-1),(-1,-1),(0,1)),((1,0),(0,1),(1,1))),
  (1,((-1,-1),(0,1),(1,1)),((0,-1),(-1,-1),(0,1))),
  (2,((0,-1),(-1,-1),(0,1)),((-1,-1),(0,1),(1,1))),
  (3,((-1,-1),(0,1),(1,1)),((0,-1),(-1,-1),(0,1))),
  (3,((-1,-1),(0,1),(1,1)),((-1,0),(-1,-1),(0,1))),
  (4,((-1,0),(-1,-1),(0,1)),((-1,-1),(0,1),(1,1))),
  (1,((0,1),(0,1),(1,1)),((-1,0),(-1,-1),(0,1))),
  (2,((-1,0),(-1,-1),(0,1)),((0,1),(0,1),(1,1))),
  (3,((0,1),(0,1),(1,1)),((-1,0),(-1,-1),(0,1))),
  (3,((0,1),(0,1),(1,1)),((1,1),(-1,-1),(0,1))),
  (4,((1,1),(-1,-1),(0,1)),((0,1),(0,1),(1,1))),
  (4,((0,-1),(-1,-1),(0,1)),((1,0),(1,0),(-1,0))),
  (5,((1,0),(1,0),(-1,0)),((0,-1),(-1,-1),(0,1))),
  (0,((0,-1),(-1,-1),(0,1)),((1,0),(1,0),(-1,0))),
  (0,((0,-1),(-1,-1),(0,1)),((-1,-1),(1,0),(-1,0))),
  (1,((-1,-1),(1,0),(-1,0)),((0,-1),(-1,-1),(0,1))),
  (4,((-1,0),(-1,-1),(0,1)),((-1,-1),(1,0),(-1,0))),
  (5,((-1,-1),(1,0),(-1,0)),((-1,0),(-1,-1),(0,1))),
  (0,((-1,0),(-1,-1),(0,1)),((-1,-1),(1,0),(-1,0))),
  (0,((-1,0),(-1,-1),(0,1)),((0,1),(1,0),(-1,0))),
  (1,((0,1),(1,0),(-1,0)),((-1,0),(-1,-1),(0,1))),
  (3,((1,0),(1,0),(-1,0)),((0,-1),(0,1),(-1,-1))),
  (4,((0,-1),(0,1),(-1,-1)),((1,0),(1,0),(-1,0))),
  (1,((-1,-1),(1,0),(-1,0)),((0,-1),(0,1),(-1,-1))),
  (2,((0,-1),(0,1),(-1,-1)),((-1,-1),(1,0),(-1,0))),
  (3,((-1,-1),(1,0),(-1,0)),((0,-1),(0,1),(-1,-1))),
  (3,((-1,-1),(1,0),(-1,0)),((-1,0),(0,1),(-1,-1))),
  (4,((-1,0),(0,1),(-1,-1)),((-1,-1),(1,0),(-1,0))),
  (4,((0,-1),(0,1),(-1,-1)),((1,0),(-1,-1),(0,-1))),
  (5,((1,0),(-1,-1),(0,-1)),((0,-1),(0,1),(-1,-1))),
  (0,((0,-1),(0,1),(-1,-1)),((1,0),(-1,-1),(0,-1))),
  (0,((0,-1),(0,1),(-1,-1)),((-1,-1),(-1,-1),(0,-1))),
  (1,((-1,-1),(-1,-1),(0,-1)),((0,-1),(0,1),(-1,-1))),
  (3,((1,0),(-1,-1),(0,-1)),((0,-1),(1,0),(1,0))),
  (4,((0,-1),(1,0),(1,0)),((1,0),(-1,-1),(0,-1)))]
def check : Bool :=
  cert.contains initial &&
  cert.all (fun s => good s &&
    cert.contains (step s 0) &&
    cert.contains (step s 1) &&
    cert.contains (step s 2))

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certificate_all : check=true := by decide

def mat (A : Triple × Triple × Triple) (i j : Nat) : E :=
  tr (if i=0 then A.1 else if i=1 then A.2.1 else A.2.2) j
def RA : Triple × Triple × Triple := ((one,w,z),(w,z,z),(z,z,z))
def SA : Triple × Triple × Triple := ((z,z,z),(z,z,one),(z,one,w))
def RB : Triple × Triple × Triple := ((w,z,z),(z,z,z),(z,z,z))
def SB : Triple × Triple × Triple := ((z,z,one),(z,one,w),(one,w,z))
def entry (t i j : Nat) (second : Bool) : E :=
  let A := if second then mat SA i j else mat RA i j
  let B := if second then mat SB i j else mat RB i j
  if t=0 then A else if t=1 then B else addE A B

def bil (t : Nat) (u v : Triple) (second : Bool) : E :=
  sumE ((List.range 3).map (fun i =>
    sumE ((List.range 3).map (fun j => mulE (mulE (tr u i) (entry t i j second)) (tr v j)))))

def validate : Bool :=
  (List.range 3).all (fun t =>
    let q := table[t]?.getD []
    isUnit (det3 q) &&
    (List.range 3).all (fun i =>
      let qi := getCol q i
      isUnit qi.2.2 &&
      (List.range 3).all (fun j =>
        let qj := getCol q j
        (bil t qi.1 qj.1 false == (if i=j ∧ qi.2.1≠1 then qi.2.2 else z)) &&
        (bil t qi.1 qj.1 true == (if i=j ∧ qi.2.1≠0 then qi.2.2 else z)))))

theorem congruence_table : validate=true := by decide
theorem cert_size : cert.length=91 := by decide
theorem root_stable : step initial 0=initial := by decide
theorem six_units : ∀ x ∈ units, powE x 6=one := by decide

theorem initial_mem : initial∈cert :=
  List.contains_iff_mem.mp ((Bool.and_eq_true _ _).mp certificate_all).1

theorem good_and_closed {s : State} (hs : s∈cert) :
    good s=true ∧ ∀ r : Fin 3, step s r.val ∈ cert := by
  have ha := List.all_eq_true.mp ((Bool.and_eq_true _ _).mp certificate_all).2 s hs
  simp only [Bool.and_eq_true] at ha
  refine ⟨ha.1.1.1,?_⟩
  intro r
  fin_cases r
  · exact List.contains_iff_mem.mp ha.1.1.2
  · exact List.contains_iff_mem.mp ha.1.2
  · exact List.contains_iff_mem.mp ha.2

def readWord (word : List (Fin 3)) : State :=
  word.foldl (fun s r => step s r.val) initial

theorem fold_closed (word : List (Fin 3)) (s : State) (hs : s∈cert) :
    word.foldl (fun s r => step s r.val) s∈cert := by
  induction word generalizing s with
  | nil => exact hs
  | cons r word ih => exact ih _ ((good_and_closed hs).2 r)

theorem all_words_good (word : List (Fin 3)) : good (readWord word)=true :=
  (good_and_closed (fold_closed word _ initial_mem)).1

def stateOf (D : Nat → Triple) (n : Nat) : State := (n%6,D n,D (n+1))

theorem recurrence_global_units (D : Nat → Triple)
    (hbase : stateOf D 0=initial)
    (hrec : ∀ n : Nat, ∀ r : Fin 3, stateOf D (3*n+r.val)=step (stateOf D n) r.val) :
    ∀ n, good (stateOf D n)=true := by
  have hmem : ∀ n, stateOf D n∈cert := by
    intro n
    induction n using Nat.strong_induction_on with
    | h n ih =>
      by_cases hn : n=0
      · subst n
        rw [hbase]
        exact initial_mem
      · let r : Fin 3 := ⟨n%3,Nat.mod_lt _ (by decide)⟩
        have hdiv : n/3<n := Nat.div_lt_self (by omega) (by decide)
        have he : 3*(n/3)+r.val=n := by dsimp [r]; omega
        rw [← he,hrec]
        exact (good_and_closed (ih _ hdiv)).2 r
  intro n
  exact (good_and_closed (hmem n)).1

theorem all_coordinates_units (D : Nat → Triple)
    (hbase : stateOf D 0=initial)
    (hrec : ∀ n : Nat, ∀ r : Fin 3, stateOf D (3*n+r.val)=step (stateOf D n) r.val) :
    ∀ n, (D n).1∈units ∧ (D n).2.1∈units ∧ (D n).2.2∈units := by
  intro n
  have h := recurrence_global_units D hbase hrec n
  simp only [good,goodTriple,stateOf,Bool.and_eq_true,isUnit,List.contains_iff_mem] at h
  exact ⟨h.1.1.1,h.1.1.2,h.1.2⟩

section Specialization
variable {R : Type*} [CommRing R]

def eval (c : R) (u : E) : R := (u.1:R)+(u.2:R)*c

theorem eval_add (c : R) (x y : E) : eval c (addE x y)=eval c x+eval c y := by
  simp [eval,addE]
  ring

theorem eval_neg (c : R) (x : E) : eval c (negE x)=-eval c x := by
  simp [eval,negE]
  ring

theorem eval_mul (c : R) (hc : c^2+c+1=0) (x y : E) :
    eval c (mulE x y)=eval c x*eval c y := by
  simp [eval,mulE]
  linear_combination -((x.2:R)*(y.2:R))*hc

theorem eval_power (c : R) (hc : c^2+c+1=0) (x : E) (n : Nat) :
    eval c (powE x n)=(eval c x)^n := by
  induction n with
  | zero => simp [powE,eval,one]
  | succ n ih => rw [powE,eval_mul c hc,ih,pow_succ]

theorem unit_specializes (c : R) (hc : c^2+c+1=0) (x : E) (hx : x∈units) :
    (eval c x)^6=1 := by
  rw [← eval_power c hc,six_units x hx]
  simp [eval,one]

theorem specialized_nonzero [Nontrivial R] (c : R) (hc : c^2+c+1=0) (x : E) (hx : x∈units) :
    eval c x≠0 := by
  have h := unit_specializes c hc x hx
  intro hn
  rw [hn] at h
  norm_num at h

theorem recurrence_specialized_nonzero [Nontrivial R] (c : R) (hc : c^2+c+1=0)
    (D : Nat → Triple) (hbase : stateOf D 0=initial)
    (hrec : ∀ n : Nat, ∀ r : Fin 3, stateOf D (3*n+r.val)=step (stateOf D n) r.val) :
    ∀ n, eval c (D n).1≠0 ∧ eval c (D n).2.1≠0 ∧ eval c (D n).2.2≠0 := by
  intro n
  obtain ⟨h1,h2,h3⟩ := all_coordinates_units D hbase hrec n
  exact ⟨specialized_nonzero c hc _ h1,specialized_nonzero c hc _ h2,specialized_nonzero c hc _ h3⟩

end Specialization
end EisensteinMahlerFormal
#print axioms EisensteinMahlerFormal.certificate_all
#print axioms EisensteinMahlerFormal.congruence_table
#print axioms EisensteinMahlerFormal.cert_size
#print axioms EisensteinMahlerFormal.root_stable
#print axioms EisensteinMahlerFormal.six_units
#print axioms EisensteinMahlerFormal.initial_mem
#print axioms EisensteinMahlerFormal.good_and_closed
#print axioms EisensteinMahlerFormal.fold_closed
#print axioms EisensteinMahlerFormal.all_words_good
#print axioms EisensteinMahlerFormal.recurrence_global_units
#print axioms EisensteinMahlerFormal.all_coordinates_units
#print axioms EisensteinMahlerFormal.eval_add
#print axioms EisensteinMahlerFormal.eval_neg
#print axioms EisensteinMahlerFormal.eval_mul
#print axioms EisensteinMahlerFormal.eval_power
#print axioms EisensteinMahlerFormal.unit_specializes
#print axioms EisensteinMahlerFormal.specialized_nonzero
#print axioms EisensteinMahlerFormal.recurrence_specialized_nonzero
