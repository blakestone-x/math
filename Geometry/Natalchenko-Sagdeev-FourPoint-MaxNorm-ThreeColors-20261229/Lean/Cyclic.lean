import Coloring
import Mathlib.Data.ZMod.Basic
namespace FourPoint
open scoped Pointwise

def TrPoly {G:Type*} [Add G] (c:G→Color) (S:Set G):Prop :=
  ∀ p:G,∀ k:Color,∃ t∈S,c (p+t)=k

def ReflPoly {G:Type*} [AddGroup G] (c:G→Color) (S:Set G):Prop :=
  TrPoly c S ∧ ∀ p:G,∀ k:Color,∃ t∈S,c (p-t)=k

def parallelogram {G:Type*} [AddZero G] (A B:G):Set G:={0,A,B,A+B}

theorem central_parallelogram {G:Type*} [AddCommGroup G] (A B t:G)
    (ht:t∈parallelogram A B):A+B-t∈parallelogram A B:=by
  simp [parallelogram] at ht ⊢
  rcases ht with h|h|h|h
  · right; right; right; subst t; simp
  · right; right; left; subst t; abel
  · right; left; subst t; abel
  · left; subst t; abel

theorem central_reflection {G:Type*} [AddCommGroup G] (c:G→Color) (S:Set G) (h:G)
    (hc:∀ t∈S,h-t∈S) (hp:TrPoly c S):ReflPoly c S:=by
  refine ⟨hp,?_⟩
  intro p k
  obtain ⟨t,ht,he⟩:=hp (p-h) k
  refine ⟨h-t,hc t ht,?_⟩
  convert he using 2
  abel

theorem parallelogram_reflection {G:Type*} [AddCommGroup G] (c:G→Color) (A B:G)
    (hp:TrPoly c (parallelogram A B)):ReflPoly c (parallelogram A B):=
  central_reflection c _ (A+B) (central_parallelogram A B) hp

theorem cyclic_shape (a b c:ℕ) (hab:a≤b) (hac:a≤c):
    let m:=c-a+b
    let A:ZMod m:=(b-a:ℕ)
    let B:ZMod m:=b
    (({0,(a:ZMod m),(b:ZMod m),(c:ZMod m)}:Set (ZMod m)) + {A}) =
      parallelogram A B:=by
  dsimp only
  let m:=c-a+b
  let A:ZMod m:=(b-a:ℕ)
  let B:ZMod m:=b
  have hA:A=(b:ZMod m)-(a:ZMod m):=Nat.cast_sub hab
  have ha:(a:ZMod m)+A=B:=by rw [hA]; dsimp [B]; abel
  have hc:(c:ZMod m)+A=0:=by
    have he:c+(b-a)=m:=by dsimp [m]; omega
    rw [show (c:ZMod m)+A=((c+(b-a):ℕ):ZMod m) by push_cast; rfl,he,ZMod.natCast_self]
  have hb:(b:ZMod m)+A=A+B:=by dsimp [B]; abel
  -- Pointwise set addition by the singleton A.
  change (({0,(a:ZMod m),(b:ZMod m),(c:ZMod m)}:Set (ZMod m)) + {A})=parallelogram A B
  ext t
  constructor
  · intro ht
    obtain ⟨x,hx,y,hy,hxy⟩:=Set.mem_add.mp ht
    have he:y=A:=by simpa using hy
    subst y
    simp only [Set.mem_insert_iff,Set.mem_singleton_iff] at hx
    rcases hx with h|h|h|h
    · subst x; rw [zero_add] at hxy; rw [←hxy]; simp [parallelogram]
    · subst x; rw [ha] at hxy; rw [←hxy]; simp [parallelogram]
    · subst x; rw [hb] at hxy; rw [←hxy]; simp [parallelogram]
    · subst x; rw [hc] at hxy; rw [←hxy]; simp [parallelogram]
  · intro ht
    simp only [parallelogram,Set.mem_insert_iff,Set.mem_singleton_iff] at ht
    rcases ht with h|h|h|h
    · subst t; exact Set.mem_add.mpr ⟨c,by simp,A,by simp,hc⟩
    · subst t; exact Set.mem_add.mpr ⟨0,by simp,A,by simp,zero_add _⟩
    · subst t; exact Set.mem_add.mpr ⟨a,by simp,A,by simp,ha⟩
    · subst t; exact Set.mem_add.mpr ⟨b,by simp,A,by simp,hb⟩

end FourPoint

#print axioms FourPoint.central_parallelogram
#print axioms FourPoint.central_reflection
#print axioms FourPoint.parallelogram_reflection
#print axioms FourPoint.cyclic_shape
