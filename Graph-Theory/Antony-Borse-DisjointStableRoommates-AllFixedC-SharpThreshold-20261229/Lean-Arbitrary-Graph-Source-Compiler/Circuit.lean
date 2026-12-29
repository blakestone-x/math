import Transfer
import Mathlib.Data.ZMod.Basic
import Mathlib.Algebra.Field.ZMod
namespace Roommates
variable {I W : Type*} {R c s : ℕ}

def KneserColoring (src : I→W) (flip : I→I) (c s : ℕ) (A : W→Finset (Fin c)) : Prop :=
  (∀ w,(A w).card=s) ∧ ∀ i,Disjoint (A (src i)) (A (src (flip i)))

def shiftCount (next : I→I) (head : I→ℕ) : ℕ→I→ℕ
  | 0,_ => 0
  | n+1,i => head i+shiftCount next head n (next i)

theorem circuit_iterate {X : Type*} (A : I→ZMod R→X) (next : I→I) (head : I→ℕ)
    (h : ∀ i a,A i a=A (next i) (a-(head i:ZMod R))) :
    ∀ n i a,A i a=A (next^[n] i) (a-(shiftCount next head n i:ZMod R)) := by
  intro n
  induction n with
  | zero => intro i a; simp [shiftCount]
  | succ n ih =>
    intro i a
    rw [h i a,ih (next i),Function.iterate_succ_apply,shiftCount,Nat.cast_add,sub_add_eq_sub_sub]

theorem clone_constant [Fact R.Prime] {X : Type*} (A : ZMod R→X) (d : ℕ)
    (hd : 0<d) (hR : d<R) (h : ∀ a,A a=A (a-(d:ZMod R))) :
    ∀ a b,A a=A b := by
  have hd0 : (d:ZMod R)≠0 := by
    intro he
    have hv := congrArg ZMod.val he
    rw [ZMod.val_natCast_of_lt hR,ZMod.val_zero] at hv
    omega
  have hstep : ∀ n : ℕ,∀ a,A a=A (a-(n:ZMod R)*d) := by
    intro n
    induction n with
    | zero => intro a; simp
    | succ n ih =>
      intro a
      rw [h a,ih (a-(d:ZMod R))]
      congr 1
      push_cast
      ring
  intro a b
  let x : ZMod R := (a-b)/(d:ZMod R)
  have hx : (x.val:ZMod R)=x := ZMod.natCast_zmod_val x
  have hh:=hstep x.val a
  rw [hx] at hh
  have hxd : x*(d:ZMod R)=a-b := by dsimp [x]; exact div_mul_cancel₀ _ hd0
  rwa [hxd,sub_sub_cancel] at hh

theorem even_circuit_constant [Fact R.Prime] {X : Type*} (A : I→ZMod R→X)
    (next : I→I) (head : I→ℕ) (length : I→ℕ)
    (h : ∀ i a,A i a=A (next i) (a-(head i:ZMod R)))
    (hreturn : ∀ i,next^[length i] i=i)
    (hpositive : ∀ i,0<shiftCount next head (length i) i)
    (hsmall : ∀ i,shiftCount next head (length i) i<R) :
    ∀ i a b,A i a=A i b := by
  intro i
  apply clone_constant (A i) (shiftCount next head (length i) i) (hpositive i) (hsmall i)
  intro a
  have he:=circuit_iterate A next head h (length i) i a
  rwa [hreturn i] at he

-- Literal connector assumptions are exact equalities of actual graph neighbors.
-- Agent (i,a) is entrance at incidence i; (flip i,a) is its exit.
theorem odd_source_homomorphism (G : Instance (I×ZMod R) c) (C : Coloring G)
    (hs : ∀ v r,better C v r=worse C (G.nbr v r) r.rev)
    (src : I→W) (flip next : I→I) (rep : W→I)
    (htrans : ∀ i,∃ n, next^[n] i=rep (src i))
    (hflip : ∀ i,flip (flip i)=i)
    (hcs : c=2*s+1) (hs0 : 0<s)
    (ho : ∀ i a,G.nbr (flip i,a) ⟨s-1,by omega⟩=(next i,a))
    (hm : ∀ i a,G.nbr (i,a) ⟨s,by omega⟩=(flip i,a)) :
    ∃ A : W→Finset (Fin c),KneserColoring src flip c s A := by
  let B : I→ZMod R→Finset (Fin c):=fun i a=>bottomSet C s (i,a)
  have hmiddle : ∀ i a,B i a=topSet C s (flip i,a) := by
    intro i a
    have he:=middle_transfer_set C hs (flip i,a) ⟨s,by omega⟩
    change topSet C s (flip i,a)=bottomSet C s (G.nbr (flip i,a) ⟨s,by omega⟩) at he
    rw [hm,hflip] at he
    exact he.symm
  have houter : ∀ i a,topSet C s (flip i,a)=B (next i) a := by
    intro i a
    have he:=edge_transfer_set C hs (flip i,a) ⟨s-1,by omega⟩
    have hr : s-1+1=s := by omega
    change topSet C (s-1+1) (flip i,a)=bottomSet C (s-1+1) (G.nbr (flip i,a) ⟨s-1,by omega⟩) at he
    rw [ho,hr] at he
    exact he
  have hstep : ∀ i a,B i a=B (next i) a := fun i a=>(hmiddle i a).trans (houter i a)
  have hi : ∀ n i a,B i a=B (next^[n] i) a := by
    intro n
    induction n with
    | zero => simp
    | succ n ih => intro i a; rw [hstep i a,ih (next i),Function.iterate_succ_apply]
  let A : W→Finset (Fin c) := fun w=>B (rep w) 0
  have hA : ∀ i,B i 0=A (src i) := by
    intro i
    obtain ⟨n,hn⟩:=htrans i
    have he:=hi n i 0
    rwa [hn] at he
  refine ⟨A,⟨?_,?_⟩⟩
  · intro w; exact bottom_card C s (by omega) _
  · intro i
    have he := (hmiddle (flip i) 0)
    rw [hflip] at he
    rw [←hA i,←hA (flip i),he]
    exact (top_bottom_disjoint C s (by omega) (i,0)).symm

theorem even_source_homomorphism [Fact R.Prime] (G : Instance (I×ZMod R) c) (C : Coloring G)
    (hs : ∀ v r,better C v r=worse C (G.nbr v r) r.rev)
    (src : I→W) (flip next : I→I) (rep : W→I) (head : I→ℕ) (length : I→ℕ)
    (htrans : ∀ i,∃ n,next^[n] i=rep (src i))
    (hflip : ∀ i,flip (flip i)=i)
    (hreturn : ∀ i,next^[length i] i=i)
    (hpositive : ∀ i,0<shiftCount next head (length i) i)
    (hsmall : ∀ i,shiftCount next head (length i) i<R)
    (hcs : c=2*s+2) (hs0 : 0<s)
    (ho : ∀ i a,G.nbr (flip i,a) ⟨s-1,by omega⟩=(next i,a))
    (hm : ∀ i a,G.nbr (flip i,a) ⟨s,by omega⟩=(i,a+(head i:ZMod R))) :
    ∃ A : W→Finset (Fin c),KneserColoring src flip c s A := by
  let B : I→ZMod R→Finset (Fin c):=fun i a=>bottomSet C s (i,a)
  have hmiddle : ∀ i a,B i a=topSet C s (flip i,a-(head i:ZMod R)) := by
    intro i a
    have he:=middle_transfer_set C hs (flip i,a-(head i:ZMod R)) ⟨s,by omega⟩
    change topSet C s (flip i,a-(head i:ZMod R))=bottomSet C s (G.nbr (flip i,a-(head i:ZMod R)) ⟨s,by omega⟩) at he
    rw [hm,sub_add_cancel] at he
    exact he.symm
  have houter : ∀ i a,topSet C s (flip i,a)=B (next i) a := by
    intro i a
    have he:=edge_transfer_set C hs (flip i,a) ⟨s-1,by omega⟩
    have hr : s-1+1=s := by omega
    change topSet C (s-1+1) (flip i,a)=bottomSet C (s-1+1) (G.nbr (flip i,a) ⟨s-1,by omega⟩) at he
    rw [ho,hr] at he
    exact he
  have hstep : ∀ i a,B i a=B (next i) (a-(head i:ZMod R)) := fun i a=>(hmiddle i a).trans (houter i _)
  have hconst:=even_circuit_constant B next head length hstep hreturn hpositive hsmall
  let A : W→Finset (Fin c) := fun w=>B (rep w) 0
  have hA : ∀ i a,B i a=A (src i) := by
    intro i a
    obtain ⟨n,hn⟩:=htrans i
    have he:=circuit_iterate B next head hstep n i a
    rw [hn] at he
    exact he.trans (hconst _ _ 0)
  refine ⟨A,⟨?_,?_⟩⟩
  · intro w; exact bottom_card C s (by omega) _
  · intro i
    have he := hmiddle (flip i) (head (flip i):ZMod R)
    rw [hflip,sub_self] at he
    rw [←hA i 0,←hA (flip i) (head (flip i):ZMod R),he]
    exact (top_bottom_disjoint C s (by omega) (i,0)).symm

end Roommates
#print axioms Roommates.KneserColoring
#print axioms Roommates.shiftCount
#print axioms Roommates.circuit_iterate
#print axioms Roommates.clone_constant
#print axioms Roommates.even_circuit_constant
#print axioms Roommates.odd_source_homomorphism
#print axioms Roommates.even_source_homomorphism
