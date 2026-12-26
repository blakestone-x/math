import NechitaGeneral
import Mathlib.LinearAlgebra.Matrix.NonsingularInverse
open scoped BigOperators Matrix
namespace NechitaNormalize
open NechitaRigidity NechitaCut NechitaGeneral
noncomputable section
set_option maxHeartbeats 3000000
set_option linter.unusedVariables false
set_option linter.unusedSimpArgs false
set_option linter.unnecessarySeqFocus false

abbrev M3 := Matrix (Fin 3) (Fin 3) ℝ
def cross (x y : Vec) : Vec :=
  ![x 1*y 2-x 2*y 1,x 2*y 0-x 0*y 2,x 0*y 1-x 1*y 0]
def second (s : ℝ) (x y : Vec) : Vec := fun k=>(2*y k+x k)/s
def frame (s : ℝ) (x y : Vec) : M3 :=
  ![x,second s x y,cross x (second s x y)]
def rotate (B : M3) (x : Vec) : Vec := B.mulVec x

theorem dot_comm (x y : Vec) : dot x y=dot y x := by simp [dot,mul_comm]
theorem self_dot (x : Vec) : dot x x=normSq x := by simp [dot,normSq,pow_two]
theorem norm_nonneg (x : Vec) : 0≤normSq x := normSq_nonneg x

theorem cross_dot_left (x y : Vec) : dot x (cross x y)=0 := by
  simp [dot,cross,Fin.sum_univ_three]; ring
theorem cross_dot_right (x y : Vec) : dot y (cross x y)=0 := by
  simp [dot,cross,Fin.sum_univ_three]; ring
theorem cross_norm (x y : Vec) : normSq (cross x y)=normSq x*normSq y-(dot x y)^2 := by
  simp [dot,normSq,cross,Fin.sum_univ_three]; ring

theorem zero_triangle_pair (x y z : Vec) (hx : normSq x=1) (hy : normSq y=1) (hz : normSq z=1)
    (he : ∀ k,x k+y k+z k=0) : dot x y= -1/2 := by
  have hZ : z=(fun k=> -x k-y k) := by ext k; linarith only [he k]
  rw [hZ] at hz
  simp [normSq,dot,Fin.sum_univ_three] at hx hy hz ⊢
  nlinarith only [hx,hy,hz]

theorem second_dot (s : ℝ) (x y : Vec) (hs : s≠0) (hx : normSq x=1) (hxy : dot x y= -1/2) :
    dot x (second s x y)=0 := by
  simp [dot,second,normSq,Fin.sum_univ_three] at hx hxy ⊢
  field_simp
  nlinarith only [hx,hxy]

theorem second_norm (s : ℝ) (x y : Vec) (hs : s^2=3) (hs0 : s≠0)
    (hx : normSq x=1) (hy : normSq y=1) (hxy : dot x y= -1/2) :
    normSq (second s x y)=1 := by
  simp [dot,second,normSq,Fin.sum_univ_three] at hx hy hxy ⊢
  field_simp
  nlinarith only [hx,hy,hxy,hs]

theorem frame_orthonormal (s : ℝ) (x y : Vec) (hs : s^2=3) (hs0 : s≠0)
    (hx : normSq x=1) (hy : normSq y=1) (hxy : dot x y= -1/2) :
    ∀ i j : Fin 3,dot (frame s x y i) (frame s x y j)=(if i=j then 1 else 0) := by
  have ht := second_dot s x y hs0 hx hxy
  have hn := second_norm s x y hs hs0 hx hy hxy
  have hc : normSq (cross x (second s x y))=1 := by rw [cross_norm,hx,hn,ht]; norm_num
  intro i j
  fin_cases i <;> fin_cases j <;> simp [frame,self_dot,hx,hn,hc,ht,cross_dot_left,cross_dot_right,
    dot_comm (second s x y) x,dot_comm (cross x (second s x y)) x,
    dot_comm (cross x (second s x y)) (second s x y)]

theorem row_orthogonal (B : M3) (h : ∀ i j : Fin 3, dot (B i) (B j)=(if i=j then 1 else 0)) :
    B*B.transpose=1 := by
  ext i j
  simpa [Matrix.mul_apply,Matrix.transpose_apply,Matrix.one_apply,dot] using h i j

theorem rotation_dot (B : M3) (h : B*B.transpose=1) (x y : Vec) :
    dot (rotate B x) (rotate B y)=dot x y := by
  have hc : B.transpose*B=1 := mul_eq_one_comm.mp h
  change (B.mulVec x) ⬝ᵥ (B.mulVec y)=x ⬝ᵥ y
  rw [Matrix.dotProduct_mulVec,←Matrix.mulVec_transpose,Matrix.mulVec_mulVec,hc,Matrix.one_mulVec]

theorem rotation_norm (B : M3) (h : B*B.transpose=1) (x : Vec) : normSq (rotate B x)=normSq x := by
  simpa only [self_dot] using rotation_dot B h x x

theorem rotate_apply (B : M3) (x : Vec) (i : Fin 3) : rotate B x i=dot (B i) x := rfl

theorem rotate_add (B : M3) (x y : Vec) : rotate B (fun k=>x k+y k)=(fun k=>rotate B x k+rotate B y k) := by
  ext k; simp [rotate_apply,dot,mul_add,Finset.sum_add_distrib]

theorem rotate_smul (B : M3) (a : ℝ) (x : Vec) : rotate B (fun k=>a*x k)=(fun k=>a*rotate B x k) := by
  ext k
  simp only [rotate_apply,dot,Finset.mul_sum]
  apply Finset.sum_congr rfl; intro j hj; ring

theorem rotate_triangle (s : ℝ) (x y z : Vec) (hs : s^2=3) (hs0 : s≠0)
    (hx : normSq x=1) (hy : normSq y=1) (hz : normSq z=1)
    (he : ∀ k,x k+y k+z k=0) :
    ∃ B : M3,B*B.transpose=1 ∧ rotate B x=tri s 0 ∧ rotate B y=tri s 1 ∧ rotate B z=tri s 2 := by
  have hxy := zero_triangle_pair x y z hx hy hz he
  let B := frame s x y
  have hrow := frame_orthonormal s x y hs hs0 hx hy hxy
  have hB := row_orthogonal B hrow
  have hsecond : dot (second s x y) y=s/2 := by
    simp [dot,second,Fin.sum_univ_three,normSq] at hy hxy ⊢
    field_simp
    nlinarith only [hy,hxy,hs]
  have hcross : dot (cross x (second s x y)) y=0 := by
    have hc := cross_dot_right x (second s x y)
    have hc2 := cross_dot_left x (second s x y)
    simp [dot,second,Fin.sum_univ_three] at hc
    field_simp at hc
    simp [dot,Fin.sum_univ_three] at hc2 ⊢
    nlinarith only [hc,hc2]
  have hX : rotate B x=tri s 0 := by
    ext i; fin_cases i <;> simp [rotate_apply,B,frame,tri,self_dot,hx,
      dot_comm (second s x y) x,second_dot s x y hs0 hx hxy,
      dot_comm (cross x (second s x y)) x,cross_dot_left]
  have hY : rotate B y=tri s 1 := by
    ext i; fin_cases i <;> simp [rotate_apply,B,frame,tri,hxy,hsecond,hcross]
  have hz' : z=(fun k=> -x k-y k) := by ext k; linarith only [he k]
  have hZ : rotate B z=tri s 2 := by
    rw [hz']
    have hneg : (fun k=> -x k-y k)=(fun k=> (-1:ℝ)*(x k+y k)) := by ext k; ring
    rw [hneg,rotate_smul,rotate_add,hX,hY]
    ext i; fin_cases i <;> simp [tri] <;> ring
  exact ⟨B,hB,hX,hY,hZ⟩


def GlobalSigns (g : L→ℝ) : Prop := ∀ i,g i=1 ∨ g i= -1

theorem global_sq (g : L→ℝ) (hg : GlobalSigns g) (i : L) : (g i)^2=1 := by
  rcases hg i with h|h <;> rw [h] <;> norm_num

theorem global_pair (a b : Fin 3→ℝ) (ha : AllSigns a) (hb : AllSigns b) : GlobalSigns (pair a b) := by
  intro j; cases j with
  | inl k => exact ha k
  | inr k => exact hb k

def switched (u : L→Vec) (e : L≃L) (g : L→ℝ) : L→Vec :=
  fun i k=>g i*u (e i) k

theorem switched_unit (u : L→Vec) (e : L≃L) (g : L→ℝ) (hg : GlobalSigns g)
    (hu : ∀ i,normSq (u i)=1) : ∀ i,normSq (switched u e g i)=1 := by
  intro i
  simpa [normSq,switched,mul_pow,global_sq g hg i] using hu (e i)

theorem switched_tight (u : L→Vec) (e : L≃L) (g : L→ℝ) (hg : GlobalSigns g)
    (ht : UFullTight u) : UFullTight (switched u e g) := by
  intro k l
  calc
    _ = ∑ i : L,u (e i) k*u (e i) l := by
      apply Finset.sum_congr rfl
      intro i hi
      rcases hg i with h|h <;> simp [switched,h]
    _ = ∑ i : L,u i k*u i l := e.sum_comp (fun i=>u i k*u i l)
    _ = _ := ht k l

theorem switched_max (u : L→Vec) (e : L≃L) (g : L→ℝ) (hg : GlobalSigns g)
    (hm : UMax u) : UMax (switched u e g) := by
  intro a b ha hb
  let q : L→ℝ := fun j=>pair a b (e.symm j)*g (e.symm j)
  have hq : GlobalSigns q := by
    intro i
    rcases global_pair a b ha hb (e.symm i) with hp|hp <;>
      rcases hg (e.symm i) with h|h <;> simp [q,hp,h]
  have hpair : ∀ j : L,pair (fun k=>q (Sum.inl k)) (fun k=>q (Sum.inr k)) j=q j := by
    intro j; cases j <;> rfl
  have he : USum (switched u e g) a b=
      USum u (fun k=>q (Sum.inl k)) (fun k=>q (Sum.inr k)) := by
    ext k
    unfold USum
    calc
      _ = ∑ i : L,q (e i)*u (e i) k := by
        apply Finset.sum_congr rfl
        intro i hi
        simp [switched,q]
        ring
      _ = ∑ i : L,q i*u i k := e.sum_comp (fun i=>q i*u i k)
      _ = _ := by simp [hpair]
  rw [he]
  exact hm _ _ (fun j=>hq (Sum.inl j)) (fun j=>hq (Sum.inr j))

theorem rotation_unit (B : M3) (hB : B*B.transpose=1) (u : L→Vec)
    (hu : ∀ i,normSq (u i)=1) : ∀ i,normSq (rotate B (u i))=1 := by
  intro i; rw [rotation_norm B hB,hu]

theorem rotation_tight (B : M3) (hB : B*B.transpose=1) (u : L→Vec) (ht : UFullTight u) :
    UFullTight (fun i=>rotate B (u i)) := by
  intro k l
  have hrow : dot (B k) (B l)=(if k=l then 1 else 0) := by
    have h := congrFun (congrFun hB k) l
    simpa [Matrix.mul_apply,Matrix.transpose_apply,Matrix.one_apply,dot] using h
  calc
    _ = ∑ a : Fin 3,∑ b : Fin 3,(B k a*B l b)*(∑ i : L,u i a*u i b) := by
      simp only [rotate_apply,dot,Finset.sum_mul,Finset.mul_sum]
      conv_lhs => arg 2; ext i; rw [Finset.sum_comm]
      rw [Finset.sum_comm]
      apply Finset.sum_congr rfl; intro a ha
      rw [Finset.sum_comm]
      apply Finset.sum_congr rfl; intro b hb
      apply Finset.sum_congr rfl; intro i hi
      ring
    _ = 2*dot (B k) (B l) := by
      unfold UFullTight at ht
      simp [ht,mul_ite,dot,Finset.mul_sum,mul_assoc,mul_comm,mul_left_comm]
    _ = _ := by rw [hrow]; split <;> norm_num

theorem rotate_signed_sum (B : M3) (u : L→Vec) (a b : Fin 3→ℝ) :
    USum (fun i=>rotate B (u i)) a b=rotate B (USum u a b) := by
  ext k
  simp only [USum,rotate_apply,dot,Finset.mul_sum]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl; intro j hj
  apply Finset.sum_congr rfl; intro i hi
  ring

theorem rotation_max (B : M3) (hB : B*B.transpose=1) (u : L→Vec) (hm : UMax u) :
    UMax (fun i=>rotate B (u i)) := by
  intro a b ha hb
  rw [rotate_signed_sum,rotation_norm B hB]
  exact hm a b ha hb

theorem triple_relabel (i j k : L) (hij : i≠j) (hik : i≠k) (hjk : j≠k) :
    ∃ e : L≃L,e (Sum.inl 0)=i ∧ e (Sum.inl 1)=j ∧ e (Sum.inl 2)=k := by
  let e1 := Equiv.swap (Sum.inl (0:Fin 3)) i
  let e2 := e1.trans (Equiv.swap (e1 (Sum.inl 1)) j)
  have h1 : e1 (Sum.inl 0)=i := Equiv.swap_apply_left _ _
  have h2 : e2 (Sum.inl 0)=i := by
    change Equiv.swap (e1 (Sum.inl 1)) j (e1 (Sum.inl 0))=i
    rw [h1]
    apply Equiv.swap_apply_of_ne_of_ne _ hij
    rw [←h1]; exact fun h=>by have hh := e1.injective h; cases hh
  have h3 : e2 (Sum.inl 1)=j := Equiv.swap_apply_left _ _
  let e3 := e2.trans (Equiv.swap (e2 (Sum.inl 2)) k)
  refine ⟨e3,?_,?_,Equiv.swap_apply_left _ _⟩
  · change Equiv.swap (e2 (Sum.inl 2)) k (e2 (Sum.inl 0))=i
    rw [h2]
    apply Equiv.swap_apply_of_ne_of_ne _ hik
    rw [←h2]; exact fun h=>by have hh := e2.injective h; cases hh
  · change Equiv.swap (e2 (Sum.inl 2)) k (e2 (Sum.inl 1))=j
    rw [h3]
    apply Equiv.swap_apply_of_ne_of_ne _ hjk
    rw [←h3]; exact fun h=>by have hh := e2.injective h; cases hh

def firstSigns (a b e : ℝ) : L→ℝ :=
  pair (![a,b,e]) (fun _=>1)

theorem firstSigns_valid (a b e : ℝ) (ha : a=1 ∨ a= -1) (hb : b=1 ∨ b= -1) (he : e=1 ∨ e= -1) :
    GlobalSigns (firstSigns a b e) := by
  apply global_pair
  · intro j; fin_cases j <;> assumption
  · exact constant_sign_valid

theorem switched_zero (u : L→Vec) (e : L≃L) (a b d : ℝ) (i j k : L)
    (hi : e (Sum.inl 0)=i) (hj : e (Sum.inl 1)=j) (hk : e (Sum.inl 2)=k)
    (hz : ∀ l,a*u i l+b*u j l+d*u k l=0) :
    ∀ l, switched u e (firstSigns a b d) (Sum.inl 0) l+
      switched u e (firstSigns a b d) (Sum.inl 1) l+
      switched u e (firstSigns a b d) (Sum.inl 2) l=0 := by
  intro l
  simpa [switched,firstSigns,pair,hi,hj,hk] using hz l



/-- Fully general equality classification in explicit orthogonal coordinates.
The two possible code triples are the two complementary midpoint orientations,
up to a permutation of the three remaining labels. -/
theorem actual_arbitrary_six_coordinate_rigidity {F : Type*} [Fintype F] (u : L→Vec)
    (c d : F→Fin 3→ℝ) (hfacet : FacetTypes c d) (hcomplete : CompleteFacets c d)
    (hu : ∀ i,normSq (u i)=1) (ht : UFullTight u) (hm : UMax u) :
    ∃ (B : M3) (e : L≃L) (g : L→ℝ) (q : Fin 3→Fin 6),
      B*B.transpose=1 ∧ GlobalSigns g ∧ Function.Injective q ∧
      ((∀ j,(q j).val<3) ∨ (∀ j,3≤(q j).val)) ∧
      (∀ j : Fin 3,rotate B (switched u e g (Sum.inl j))=tri (Real.sqrt 3) j) ∧
      let v : Fin 3→Vec := fun j=>rotate B (switched u e g (Sum.inr j))
      ∀ j,orientSign v j*v j 0=(cx (q j):ℝ)/2 ∧
        orientSign v j*v j 1=(cy (q j):ℝ)/(2*Real.sqrt 3) ∧
        orientSign v j*v j 2=Real.sqrt (2/3) := by
  obtain ⟨i,j,k,hij,hik,hjk,a,b,z,ha,hb,hz,hzero⟩ :=
    actual_distinct_signed_zero_triangle u c d hfacet hcomplete hu ht hm
  obtain ⟨e,hei,hej,hek⟩ := triple_relabel i j k hij hik hjk
  let g := firstSigns a b z
  let w := switched u e g
  have hg : GlobalSigns g := firstSigns_valid a b z ha hb hz
  have huw : ∀ i,normSq (w i)=1 := switched_unit u e g hg hu
  have htw : UFullTight w := switched_tight u e g hg ht
  have hmw : UMax w := switched_max u e g hg hm
  have hzw := switched_zero u e a b z i j k hei hej hek hzero
  let s : ℝ := Real.sqrt 3
  have hs : s^2=3 := Real.sq_sqrt (by norm_num)
  have hspos : 0<s := Real.sqrt_pos.mpr (by norm_num)
  obtain ⟨B,hB,hX,hY,hZ⟩ := rotate_triangle s (w (Sum.inl 0)) (w (Sum.inl 1)) (w (Sum.inl 2))
    hs (ne_of_gt hspos) (huw _) (huw _) (huw _) hzw
  have htri : ∀ j : Fin 3,rotate B (w (Sum.inl j))=tri s j := by
    intro j; fin_cases j <;> assumption
  let v : Fin 3→Vec := fun j=>rotate B (w (Sum.inr j))
  have hvec : ∀ i : L,rotate B (w i)=vec s v i := by
    intro i; cases i with
    | inl j => exact htri j
    | inr j => rfl
  have hvt : FullTight s v := by
    intro k l
    have h := rotation_tight B hB w htw k l
    simpa only [hvec] using h
  have hvm : MaximumBound s v := by
    intro a b ha hb
    have h := rotation_max B hB w hmw a b ha hb
    have he : USum (fun i=>rotate B (w i)) a b=signedSum s v a b := by
      ext k
      simp only [USum,hvec,vec_sum]
    simpa only [he] using h
  have hvu : ∀ j,normSq (v j)=1 := fun j=>rotation_unit B hB w huw (Sum.inr j)
  obtain ⟨q,hqi,hqg,hq⟩ := actual_tight_cut_hull_rigidity s v c d hfacet hcomplete hs hspos hvu hvt hvm
  exact ⟨B,e,g,q,hB,hg,hqi,hqg,htri,hq⟩


end
end NechitaNormalize
