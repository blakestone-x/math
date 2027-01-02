import Endpoint
import Mathlib.Analysis.Complex.Basic
import Mathlib.Data.Complex.BigOperators
import Mathlib.Data.Nat.Choose.Cast
open scoped BigOperators
namespace BapatWedge
variable {I B : Type*} [Fintype I] [LinearOrder I] [Fintype B] [LinearOrder B]
theorem pair_sum_symm {K : Type*} [Fintype K] [LinearOrder K] (f : K×K→ℝ)
  (hs : ∀ a b,f (a,b)=f (b,a)) (hd : ∀ a,f (a,a)=0) :
  (∑ p : K×K,f p)=2*∑ p∈(orderedPairs : Finset (K×K)),f p := by
  classical
  have hSwap : (∑ p : K×K, if p.2<p.1 then f p else 0)=
      ∑ p : K×K, if p.1<p.2 then f p else 0 := by
    apply Fintype.sum_equiv (Equiv.prodComm K K)
    intro p
    rcases p with ⟨a,b⟩
    simp [hs a b]
  calc
    _ = (∑ p : K×K,if p.1<p.2 then f p else 0)+(∑ p : K×K,if p.2<p.1 then f p else 0) := by
      rw [←Finset.sum_add_distrib]
      apply Finset.sum_congr rfl
      rintro ⟨a,b⟩ hp
      rcases lt_trichotomy a b with h|rfl|h
      · simp [h,not_lt_of_ge h.le]
      · simp [hd]
      · simp [h,not_lt_of_ge h.le]
    _ = _ := by rw [hSwap,←Finset.sum_filter]; unfold orderedPairs; ring
def dot (a b : B→ℝ) : ℝ := ∑ k,a k*b k
def wedgeComp (a b : B→ℝ) (i j : B) : ℝ := a i*b j-a j*b i
theorem lagrange_wedge (a b c d : B→ℝ) :
  dot a c*dot b d-dot a d*dot b c =
    ∑ p∈(orderedPairs : Finset (B×B)),wedgeComp a b p.1 p.2*wedgeComp c d p.1 p.2 := by
  classical
  let f : B×B→ℝ := fun p=>wedgeComp a b p.1 p.2*wedgeComp c d p.1 p.2
  have hs : ∀ i j,f (i,j)=f (j,i) := by intro i j; dsimp [f,wedgeComp]; ring
  have hd : ∀ i,f (i,i)=0 := by intro i; simp [f,wedgeComp]
  have hsum := pair_sum_symm f hs hd
  have h1 : (∑ p : B×B,f p)=2*(dot a c*dot b d-dot a d*dot b c) := by
    rw [Fintype.sum_prod_type]
    calc
      _ = ∑ i : B,∑ j : B,
          ((a i*c i)*(b j*d j)-(a i*d i)*(b j*c j)-(b i*c i)*(a j*d j)+(b i*d i)*(a j*c j)) := by
          apply Finset.sum_congr rfl
          intro i hi
          apply Finset.sum_congr rfl
          intro j hj
          dsimp [f,wedgeComp]
          ring
      _ = _ := by
          simp only [Finset.sum_add_distrib,Finset.sum_sub_distrib,←Finset.mul_sum,←Finset.sum_mul,dot]
          ring
  dsimp [f] at hsum
  linarith
def gram (v : I→B→ℝ) : Matrix I I ℝ := fun i j=>dot (v i) (v j)
omit [Fintype I] [LinearOrder I] in theorem gram_minor_wedge (v : I→B→ℝ) (i j k l : I) :
  gram v i k*gram v j l-gram v i l*gram v j k=
    ∑ p∈(orderedPairs : Finset (B×B)),wedgeComp (v i) (v j) p.1 p.2*wedgeComp (v k) (v l) p.1 p.2 :=
  lagrange_wedge (v i) (v j) (v k) (v l)
def gramWedgeSum (v : I→B→ℝ) : ℝ :=
  ∑ p∈(orderedPairs : Finset (I×I)),∑ σ : Equiv.Perm I,if σ p.1<σ p.2 then
    (∑ ab∈(orderedPairs : Finset (B×B)),wedgeComp (v p.1) (v p.2) ab.1 ab.2*
      wedgeComp (v (σ p.1)) (v (σ p.2)) ab.1 ab.2)*completionProduct (gram v) p.1 p.2 σ else 0
theorem endpoint_gram_wedge (v : I→B→ℝ) :
  2*endpointDerivative (gram v)=((orderedPairs : Finset (I×I)).card:ℝ)*(gram v).permanent-gramWedgeSum v := by
  rw [endpoint_minor_identity]
  congr 1
  unfold minorWedgeSum gramWedgeSum
  simp_rw [gram_minor_wedge]
theorem sorted_gini (x : I→ℝ) (h : Monotone x) :
  (∑ p∈(orderedPairs : Finset (I×I)),(x p.2-x p.1))=(∑ p : I×I,|x p.1-x p.2|)/2 := by
  have hs : ∀ i j, |x i-x j|=|x j-x i| := fun i j=>abs_sub_comm _ _
  have hd : ∀ i, |x i-x i|=0 := by intro i; simp
  have H := pair_sum_symm (fun p : I×I=>|x p.1-x p.2|) hs hd
  have h1 : (∑ p∈(orderedPairs : Finset (I×I)),(x p.2-x p.1))=
    ∑ p∈(orderedPairs : Finset (I×I)),|x p.1-x p.2| := by
    apply Finset.sum_congr rfl
    intro p hp
    have hle := h (Finset.mem_filter.mp hp).2.le
    rw [abs_of_nonpos (sub_nonpos.mpr hle)]; ring
  rw [h1]
  linarith
noncomputable def cWedge (u v : B→ℂ) (a b : B) : ℂ := u a*v b-u b*v a
noncomputable def cDot (z w : B→ℂ) : ℂ := ∑ a,z a*w a
omit [LinearOrder B] in theorem contraction_pair (z u v : B→ℂ) (b : B) :
  (∑ a,z a*cWedge u v a b)=cDot z u*v b-cDot z v*u b := by
  unfold cWedge cDot
  calc
    _ = ∑ a,((z a*u a)*v b-(z a*v a)*u b) := by
      apply Finset.sum_congr rfl
      intro a ha
      ring
    _ = _ := by simp only [Finset.sum_sub_distrib,←Finset.sum_mul]
noncomputable def orderedWedge (w : I→B→ℂ) (a b : B) : ℂ := ∑ p∈(orderedPairs : Finset (I×I)),cWedge (w p.1) (w p.2) a b
omit [LinearOrder B] in theorem ordered_contraction (z : B→ℂ) (w : I→B→ℂ) (hn : ∀ i,cDot z (w i)=1) (b : B) :
  (∑ a,z a*orderedWedge w a b)=∑ p∈(orderedPairs : Finset (I×I)),(w p.2 b-w p.1 b) := by
  unfold orderedWedge
  simp_rw [Finset.mul_sum]
  rw [Finset.sum_comm]
  simp_rw [contraction_pair,hn,one_mul]
theorem orderedPairs_card : (orderedPairs : Finset (I×I)).card=(Fintype.card I).choose 2 := by
  classical
  let f : I×I→ℝ := fun p=>if p.1≠p.2 then 1 else 0
  have hs : ∀ a b : I,f (a,b)=f (b,a) := by
    intro a b
    by_cases h : a=b
    · subst b; rfl
    · simp [f,h,Ne.symm h]
  have hd : ∀ a : I,f (a,a)=0 := by intro a; simp [f]
  have H := pair_sum_symm f hs hd
  have he : (Finset.univ : Finset (I×I)).filter (fun p=>p.1≠p.2)=(Finset.univ : Finset I).offDiag := by
    ext p; simp
  have hl : (∑ p : I×I,f p)=((Finset.univ : Finset I).offDiag.card:ℝ) := by
    unfold f
    rw [←Finset.sum_filter,he]
    simp
  have hr : (∑ p∈(orderedPairs : Finset (I×I)),f p)=((orderedPairs : Finset (I×I)).card:ℝ) := by
    calc
      _ = ∑ _∈(orderedPairs : Finset (I×I)),(1:ℝ) := Finset.sum_congr rfl (fun p hp=>by simp [f,(Finset.mem_filter.mp hp).2.ne])
      _ = _ := by simp
  rw [hl,hr,Finset.offDiag_card,Finset.card_univ,Nat.cast_sub (Nat.le_mul_self _),Nat.cast_mul] at H
  have H' : (((orderedPairs : Finset (I×I)).card:ℕ):ℝ)=((Fintype.card I).choose 2:ℝ) := by
    rw [Nat.cast_choose_two]
    nlinarith
  exact_mod_cast H'
theorem endpoint_gram_wedge_derivative (v : I→B→ℝ) :
  2*deriv (qPermanent (gram v)) 1 = ((Fintype.card I).choose 2:ℝ)*(gram v).permanent-gramWedgeSum v := by
  rw [(endpoint_actual_deriv (gram v)).deriv,endpoint_gram_wedge,orderedPairs_card]
end BapatWedge
#print axioms BapatWedge.pair_sum_symm
#print axioms BapatWedge.dot
#print axioms BapatWedge.wedgeComp
#print axioms BapatWedge.lagrange_wedge
#print axioms BapatWedge.gram
#print axioms BapatWedge.gram_minor_wedge
#print axioms BapatWedge.gramWedgeSum
#print axioms BapatWedge.endpoint_gram_wedge
#print axioms BapatWedge.sorted_gini
#print axioms BapatWedge.cWedge
#print axioms BapatWedge.cDot
#print axioms BapatWedge.contraction_pair
#print axioms BapatWedge.orderedWedge
#print axioms BapatWedge.ordered_contraction
#print axioms BapatWedge.orderedPairs_card
#print axioms BapatWedge.endpoint_gram_wedge_derivative
