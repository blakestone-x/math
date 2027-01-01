import ClipBands
namespace Compact.Inside
open List Engine Jump Machine

variable {b : Nat}
def fieldI (b : Nat) (v : Int) := (min (4*(b:Int)+2) (v+(2*(b:Int)+1))).toNat
def unfieldI (b v : Nat) := (v:Int)-(2*b+1)
theorem fieldI_ok (n : Int) (h : n≤2*(b:Int)) (v : Int) :
    near n v (unfieldI b (fieldI b v)) := by unfold near unfieldI fieldI;omega
theorem fieldI_small (v : Int) : fieldI b v ≤ 8*b+15 := by unfold fieldI;omega
def packArgs (b : Nat) (s : Shape) (x : Reg) :=
  [s.test.hh.toNat,s.test.lh.toNat,s.test.ll.toNat,s.left.toNat,s.right.toNat] ++
  [x.r,x.h,x.g,x.gap,x.a.slack,x.a.loss,x.b.slack,x.b.loss].map (fieldI b)

def make (s : Shape) (x : Reg) (z : Piece b) : Packet b :=
  ⟨z.steps,packArgs b s x,z.ok,z.fits,by simp [packArgs],by
    intro v m
    rw [packArgs,mem_append] at m
    rcases m with h|h
    · have g (a : Bool) : a.toNat ≤ 8*b+15 := by cases a <;> simp
      simp only [mem_cons,not_mem_nil,or_false] at h
      rcases h with rfl|rfl|rfl|rfl|rfl <;> exact g _
    · obtain ⟨i,_,rfl⟩ := mem_map.mp h;exact fieldI_small _⟩

abbrev Reply := Stop × Tag

def computeKey (p : Packet b) : Reply :=
  match p.params with
  | [h,k,l,e,d,r,g,t,y,i,j,m,n] =>
    let s := Shape.mk ⟨h==1,k==1,l==1⟩ (e==1) (d==1)
    let v := unfieldI b
    let x := Reg.mk (v r) (v g) (v t) (v y) ⟨v i,v j⟩ ⟨v m,v n⟩
    (play s p.code x,p.code.foldl (advanceTag s) start)
  | _ => (.more,start)

theorem compute_ok (s : Shape) (x : Reg) (z : Piece b) :
    computeKey (make s x z) = (play s z.steps x,z.steps.foldl (advanceTag s) start) := by
  simp only [computeKey,make,packArgs,nil_append,cons_append,map_cons,map_nil,bit]
  cases s with
  | mk f u v =>
    cases f
    refine Prod.ext ?_ rfl
    symm;apply clipLaw
    have k := fieldI_ok (b:=b) (2*(Machine.volume z.steps:Int)) (by have := z.fits;omega)
    exact ⟨k _,k _,k _,k _,⟨k _,k _⟩,⟨k _,k _⟩⟩

def issueKey (c : Cuts) (t : Code) (b : Nat) (f : Tail) :=
  make (shape c) (readReg c (labels (view c.t t)) f) (gather c t b)

theorem interior_key (c : Cuts) (t : Code) (b : Nat) (f : Tail) (p : Real f)
    (h : c.l≤c.h) (k : Within c (labels (view c.t t))) :
    let z := computeKey (issueKey c t b f)
    let g := lift c z.2 f
    (want c.t t f ↔ Continue z.1 (want c.t (rest c t b) g)) ∧ (z.1=.more → Real g) := by
  simp only [issueKey,compute_ok,lifting c _ f p]
  exact interior c t b f p h k

end Compact.Inside
#print axioms Compact.Inside.interior_key
