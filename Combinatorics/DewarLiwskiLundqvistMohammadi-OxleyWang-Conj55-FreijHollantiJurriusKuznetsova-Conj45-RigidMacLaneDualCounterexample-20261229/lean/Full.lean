import Mathlib.Tactic
namespace MacLaneCertificateFormal

abbrev Q := ℤ×ℤ
abbrev Vec := Q×Q×Q

def add (a b : Q) : Q := (a.1+b.1,a.2+b.2)
def neg (a : Q) : Q := (-a.1,-a.2)
def sub (a b : Q) : Q := add a (neg b)
def mul (a b : Q) : Q := (a.1*b.1-a.2*b.2,a.1*b.2+a.2*b.1+a.2*b.2)
def rat (n : ℤ) : Q := (n,0)
def w : Q := (0,1)
def w' : Q := (1,-1)
def zero (a : Q) : Bool := decide (a=(0,0))
def cross (a b : Vec) : Vec :=
  (sub (mul a.2.1 b.2.2) (mul a.2.2 b.2.1),
   sub (mul a.2.2 b.1) (mul a.1 b.2.2),
   sub (mul a.1 b.2.1) (mul a.2.1 b.1))
def dot (a b : Vec) : Q :=
  add (add (mul a.1 b.1) (mul a.2.1 b.2.1)) (mul a.2.2 b.2.2)
def det (a b c : Vec) : Q := dot a (cross b c)
def vzero (x : Vec) : Bool := zero x.1 && zero x.2.1 && zero x.2.2

def v (a b c : ℤ) : Vec := (rat a,rat b,rat c)
def R : List Vec :=
  [v 1 0 0,v 0 1 0,v 0 0 1,v 1 1 1,v (-1) (-1) 1,v (-1) 0 1,v (-1) 1 1,v (-1) 2 1,
   v 0 (-1) 1,v 0 1 1,v 0 2 1,v 1 (-1) 1,v 1 0 1,v 1 2 1,v 2 (-1) 1,v 2 0 1,
   v 2 1 1,v 2 2 1,v 1 1 0,v 1 (-1) 0]
def P (x : Q) : List Vec :=
  [(rat 0,rat 1,x),(rat 1,rat 1,x),(rat 1,x,x),(rat 1,x,rat 0)]
def T (x : Vec) : Vec :=
  (dot (v (-6) 1 1) x,dot (v 0 1 (-1)) x,dot (v 0 (-1) (-1)) x)
def A (x y : Q) : List Vec := R++P x++(P y).map T

def point (x y : Q) (i : ℕ) : Vec := (A x y).getD i (v 0 0 0)
def line (x y : Q) (i j : ℕ) : Vec := cross (point x y i) (point x y j)
def triple (x y : Q) (i j k : ℕ) : Bool := zero (det (point x y i) (point x y j) (point x y k))

def cases4 : List (Q×Q) := [(w,w),(w,w'),(w',w),(w',w')]
def pairCheckAt (i : ℕ) : Bool :=
  (List.range 28).all fun j=>if i<j then cases4.all (fun c=> !(vzero (line c.1 c.2 i j))) else true
def tripleCheckAt (i : ℕ) : Bool :=
  (List.range 28).all fun j=> (List.range 28).all fun k=>
    if i<j ∧ j<k then cases4.all (fun c=>triple c.1 c.2 i j k==triple w w i j k) else true

theorem lengths (x y : Q) : (A x y).length=28 := by simp [A,R,P]

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem all_pairs (i : Fin 28) : pairCheckAt i.val=true := by
  fin_cases i <;> decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem all_triples (i : Fin 28) : tripleCheckAt i.val=true := by
  fin_cases i <;> decide

def members (x y : Q) (i j : ℕ) : List ℕ :=
  (List.range 28).filter fun k=>zero (dot (line x y i j) (point x y k))
def concurrentDet (x y : Q) : Q := det (line x y 0 1) (line x y 4 15) (line x y 21 24)

theorem line_members : cases4.all (fun c =>
    decide (members c.1 c.2 0 1=[0,1,18,19,23] ∧
      members c.1 c.2 4 15=[4,15] ∧ members c.1 c.2 21 24=[21,24]))=true := by decide

theorem hidden_concurrence : concurrentDet w w=(6,0) ∧ concurrentDet w w'=(0,0) ∧
    concurrentDet w' w=(0,0) ∧ concurrentDet w' w'=(6,0) := by decide

theorem frame_determinants : cases4.all (fun c=>decide (det (point c.1 c.2 0) (point c.1 c.2 1) (point c.1 c.2 2)=(1,0)))=true := by decide

theorem pairwise_nonzero (i j : Fin 28) (hij : i<j) (c : Q×Q) (hc : c∈cases4) :
    vzero (line c.1 c.2 i.val j.val)=false := by
  have H := List.all_eq_true.mp (all_pairs i) j.val (List.mem_range.mpr j.isLt)
  have H' : i.val<j.val := hij
  rw [if_pos H'] at H
  have hh := List.all_eq_true.mp H c hc
  simpa using hh

theorem collinearity_equal (i j k : Fin 28) (hij : i<j) (hjk : j<k)
    (c : Q×Q) (hc : c∈cases4) :
    triple c.1 c.2 i.val j.val k.val=triple w w i.val j.val k.val := by
  have H := List.all_eq_true.mp (all_triples i) j.val (List.mem_range.mpr j.isLt)
  have H' := List.all_eq_true.mp H k.val (List.mem_range.mpr k.isLt)
  have hh : i.val<j.val ∧ j.val<k.val := ⟨hij,hjk⟩
  rw [if_pos hh] at H'
  exact beq_iff_eq.mp (List.all_eq_true.mp H' c hc)

section Eval
variable {F : Type*} [CommRing F]

def ev (r : F) (a : Q) : F := (a.1:F)+(a.2:F)*r

theorem ev_add (r : F) (a b : Q) : ev r (add a b)=ev r a+ev r b := by
  simp [ev,add]
  ring

theorem ev_mul (r : F) (hr : r^2-r+1=0) (a b : Q) :
    ev r (mul a b)=ev r a*ev r b := by
  simp [ev,mul]
  linear_combination -((a.2:F)*(b.2:F))*hr

theorem ev_sub (r : F) (a b : Q) : ev r (sub a b)=ev r a-ev r b := by
  simp [ev,sub,add,neg]
  ring

theorem ev_det (r : F) (hr : r^2-r+1=0) (a b c : Vec) :
    ev r (det a b c) =
      ev r a.1*(ev r b.2.1*ev r c.2.2-ev r b.2.2*ev r c.2.1)+
      ev r a.2.1*(ev r b.2.2*ev r c.1-ev r b.1*ev r c.2.2)+
      ev r a.2.2*(ev r b.1*ev r c.2.1-ev r b.2.1*ev r c.1) := by
  unfold det dot cross
  simp only [ev_add,ev_mul r hr,ev_sub]

end Eval
end MacLaneCertificateFormal
#print axioms MacLaneCertificateFormal.lengths
#print axioms MacLaneCertificateFormal.all_pairs
#print axioms MacLaneCertificateFormal.all_triples
#print axioms MacLaneCertificateFormal.line_members
#print axioms MacLaneCertificateFormal.hidden_concurrence
#print axioms MacLaneCertificateFormal.frame_determinants
#print axioms MacLaneCertificateFormal.pairwise_nonzero
#print axioms MacLaneCertificateFormal.collinearity_equal
#print axioms MacLaneCertificateFormal.ev_add
#print axioms MacLaneCertificateFormal.ev_mul
#print axioms MacLaneCertificateFormal.ev_sub
#print axioms MacLaneCertificateFormal.ev_det
