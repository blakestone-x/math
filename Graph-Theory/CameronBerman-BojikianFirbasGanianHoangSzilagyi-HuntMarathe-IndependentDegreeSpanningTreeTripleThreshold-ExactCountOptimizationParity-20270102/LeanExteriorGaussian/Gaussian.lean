import Local
namespace DegreeParity
noncomputable section
open scoped BigOperators
open Matrix
variable {I : Type*} [Fintype I] [DecidableEq I] [LinearOrder I]
abbrev V (I : Type*) := I→ZMod 2
local instance extCommRingGaussian : CommRing (E (V I)) where
  __ := (inferInstance : Ring (E (V I)))
  mul_comm := fun x y=>(all_commute x y).eq

def unitVec (i : I) : V I := Pi.single i 1
def pairSet : Finset (I×I) := Finset.univ.filter (fun p=>p.1<p.2)
def pairWedge (p : I×I) : E (V I) := wedge (unitVec p.1)*wedge (unitVec p.2)
def rankTwo (u v : V I) : Matrix I I (ZMod 2) := fun i j=>u i*v j+v i*u j
def Gaussian (A : Matrix I I (ZMod 2)) : E (V I) :=
  ∏ p ∈ (pairSet : Finset (I×I)),(1+algebraMap (ZMod 2) (E (V I)) (A p.1 p.2)*pairWedge p)
omit [Fintype I] [LinearOrder I] in
theorem pairWedge_sq (p : I×I) : pairWedge p*pairWedge p=0 := by
  unfold pairWedge
  calc
    _ = (wedge (unitVec p.1)*wedge (unitVec p.1))*(wedge (unitVec p.2)*wedge (unitVec p.2)) := by ring
    _ = 0 := by simp
theorem Gaussian_zero : Gaussian (0 : Matrix I I (ZMod 2))=1 := by simp [Gaussian]
theorem Gaussian_add (A B : Matrix I I (ZMod 2)) : Gaussian (A+B)=Gaussian A*Gaussian B := by
  unfold Gaussian
  rw [←Finset.prod_mul_distrib]
  apply Finset.prod_congr rfl
  intro p hp
  simp only [Matrix.add_apply,map_add]
  have hh : pairWedge p*pairWedge p=0 := pairWedge_sq p
  linear_combination -(algebraMap (ZMod 2) (E (V I)) (A p.1 p.2)*
    algebraMap (ZMod 2) (E (V I)) (B p.1 p.2))*hh

omit [Fintype I] [DecidableEq I] [LinearOrder I] in
theorem rankTwo_add_left (u v w : V I) : rankTwo (u+v) w=rankTwo u w+rankTwo v w := by
  ext i j
  simp [rankTwo,Matrix.add_apply,Pi.add_apply]
  ring
omit [Fintype I] [DecidableEq I] [LinearOrder I] in
theorem rankTwo_add_right (u v w : V I) : rankTwo u (v+w)=rankTwo u v+rankTwo u w := by
  ext i j
  simp [rankTwo,Matrix.add_apply,Pi.add_apply]
  ring
omit [Fintype I] [DecidableEq I] [LinearOrder I] in
theorem rankTwo_comm (u v : V I) : rankTwo u v=rankTwo v u := by
  ext i j
  simp [rankTwo,add_comm]
omit [Fintype I] [DecidableEq I] [LinearOrder I] in
theorem rankTwo_zero_left (v : V I) : rankTwo 0 v=0 := by ext i j; simp [rankTwo]
omit [Fintype I] [DecidableEq I] [LinearOrder I] in
theorem rankTwo_zero_right (v : V I) : rankTwo v 0=0 := by ext i j; simp [rankTwo]

omit [Fintype I] [LinearOrder I] in
theorem rankTwo_basis_self (i : I) : rankTwo (unitVec i) (unitVec i)=0 := by
  ext j k
  exact CharTwo.add_self_eq_zero _

theorem Gaussian_basis_ordered (i j : I) (hij : i<j) :
    Gaussian (rankTwo (unitVec i) (unitVec j))=1+wedge (unitVec i)*wedge (unitVec j) := by
  unfold Gaussian
  rw [Finset.prod_eq_single (i,j)]
  · simp [rankTwo,unitVec,ne_of_lt hij,pairWedge]
  · intro p hp hne
    have hp' := (Finset.mem_filter.mp hp).2
    rcases p with ⟨r,s⟩
    have hxs : r<s := hp'
    have he : rankTwo (unitVec i) (unitVec j) r s=0 := by
      unfold rankTwo unitVec
      simp only [Pi.single_apply]
      split_ifs with h₁ h₂ h₃ h₄
      all_goals first | rfl | simp_all
      exact (lt_asymm hij hp').elim
    rw [he,map_zero,zero_mul,add_zero]
  · intro hp
    exact (hp (Finset.mem_filter.mpr ⟨Finset.mem_univ _,hij⟩)).elim

theorem Gaussian_basis (i j : I) :
    Gaussian (rankTwo (unitVec i) (unitVec j))=1+wedge (unitVec i)*wedge (unitVec j) := by
  rcases lt_trichotomy i j with hij|hij|hij
  · exact Gaussian_basis_ordered i j hij
  · subst j
    rw [rankTwo_basis_self,Gaussian_zero,wedge_sq,add_zero]
  · rw [rankTwo_comm,Gaussian_basis_ordered j i hij,mul_comm (wedge (unitVec j)) (wedge (unitVec i))]

omit [Fintype I] [DecidableEq I] [LinearOrder I] in
theorem one_wedge_add_fixed_left (a b c : V I) :
    (1+wedge (a+b)*wedge c)=(1+wedge a*wedge c)*(1+wedge b*wedge c) := by
  rw [anchor_two]
  have hh : (wedge a*wedge c)*(wedge b*wedge c)=0 := by
    calc
      _ = (wedge a*wedge b)*(wedge c*wedge c) := by ring
      _ = 0 := by rw [wedge_sq,mul_zero]
  linear_combination -hh

theorem fixed_left_add (a u v : V I) :
    Gaussian (rankTwo a (u+v))=Gaussian (rankTwo a u)*Gaussian (rankTwo a v) := by rw [rankTwo_add_right,Gaussian_add]

omit [LinearOrder I] in
theorem basis_decomp (v : V I) : ∑ i : I,v i • unitVec i=v := by
  funext j
  rw [Finset.sum_apply]
  simp [unitVec,Pi.single_apply]

theorem Gaussian_basis_any (i : I) (v : V I) :
    Gaussian (rankTwo (unitVec i) v)=1+wedge (unitVec i)*wedge v := by
  have he : ∀ S : Finset I, Gaussian (rankTwo (unitVec i) (∑ j∈S,v j • unitVec j))=
      1+wedge (unitVec i)*wedge (∑ j∈S,v j • unitVec j) := by
    intro S
    induction S using Finset.induction_on with
    | empty => simp [rankTwo_zero_right,Gaussian_zero,wedge]
    | insert j S hj ih =>
      rw [Finset.sum_insert hj,rankTwo_add_right,Gaussian_add,ih]
      have hv : v j=0∨v j=1 := by exact (show ∀x : ZMod 2,x=0∨x=1 by decide) _
      have hsingle : Gaussian (rankTwo (unitVec i) (v j • unitVec j))=1+wedge (unitVec i)*wedge (v j • unitVec j) := by
        rcases hv with hv|hv
        · rw [hv,zero_smul,rankTwo_zero_right,Gaussian_zero]; simp [wedge]
        · rw [hv,one_smul,Gaussian_basis]
      rw [hsingle]
      rw [mul_comm (wedge (unitVec i)) (wedge (v j • unitVec j)),
        mul_comm (wedge (unitVec i)) (wedge (∑ j ∈ S,v j • unitVec j)),
        mul_comm (wedge (unitVec i)) (wedge (v j • unitVec j+∑ j ∈ S,v j • unitVec j))]
      exact (one_wedge_add_fixed_left _ _ _).symm
  simpa only [basis_decomp] using he Finset.univ

theorem Gaussian_rankTwo (u v : V I) : Gaussian (rankTwo u v)=1+wedge u*wedge v := by
  have he : ∀ S : Finset I, Gaussian (rankTwo (∑ j∈S,u j • unitVec j) v)=
      1+wedge (∑ j∈S,u j • unitVec j)*wedge v := by
    intro S
    induction S using Finset.induction_on with
    | empty => simp [rankTwo_zero_left,Gaussian_zero,wedge]
    | insert j S hj ih =>
      rw [Finset.sum_insert hj,rankTwo_add_left,Gaussian_add,ih]
      have hu : u j=0∨u j=1 := by exact (show ∀x : ZMod 2,x=0∨x=1 by decide) _
      have hsingle : Gaussian (rankTwo (u j • unitVec j) v)=1+wedge (u j • unitVec j)*wedge v := by
        rcases hu with hu|hu
        · rw [hu,zero_smul,rankTwo_zero_left,Gaussian_zero]; simp [wedge]
        · rw [hu,one_smul,Gaussian_basis_any]
      rw [hsingle]
      exact (one_wedge_add_fixed_left _ _ _).symm
  simpa only [basis_decomp] using he Finset.univ

def vectorSum (L : List (V I)) : V I := L.sum
def edgeMatrix : List (V I)→Matrix I I (ZMod 2)
  | []=>0
  | v::L=>rankTwo v (vectorSum L)+edgeMatrix L
theorem Gaussian_optional_sequence (L : List (V I)) :
    (L.map (fun v=>1+wedge v)).prod=(1+wedge (vectorSum L))*Gaussian (edgeMatrix L) := by
  induction L with
  | nil => simp [vectorSum,edgeMatrix,Gaussian_zero,wedge]
  | cons v L ih =>
    simp only [List.map_cons,List.prod_cons,ih,edgeMatrix,vectorSum,List.sum_cons,Gaussian_add,Gaussian_rankTwo,anchor_two]
    have hh : wedge v*wedge v=0 := wedge_sq v
    have hh' : wedge L.sum*wedge L.sum=0 := wedge_sq _
    ring_nf at hh hh' ⊢
    rw [hh,hh']
    ring
end
end DegreeParity

#print axioms DegreeParity.pairWedge_sq
#print axioms DegreeParity.Gaussian_zero
#print axioms DegreeParity.Gaussian_add
#print axioms DegreeParity.rankTwo_add_left
#print axioms DegreeParity.rankTwo_add_right
#print axioms DegreeParity.rankTwo_comm
#print axioms DegreeParity.rankTwo_zero_left
#print axioms DegreeParity.rankTwo_zero_right
#print axioms DegreeParity.rankTwo_basis_self
#print axioms DegreeParity.Gaussian_basis_ordered
#print axioms DegreeParity.Gaussian_basis
#print axioms DegreeParity.one_wedge_add_fixed_left
#print axioms DegreeParity.fixed_left_add
#print axioms DegreeParity.basis_decomp
#print axioms DegreeParity.Gaussian_basis_any
#print axioms DegreeParity.Gaussian_rankTwo
#print axioms DegreeParity.Gaussian_optional_sequence
