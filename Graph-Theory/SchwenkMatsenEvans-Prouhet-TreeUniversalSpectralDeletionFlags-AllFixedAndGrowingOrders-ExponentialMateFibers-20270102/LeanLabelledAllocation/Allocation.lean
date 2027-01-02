import Mathlib.Algebra.MvPolynomial.Basic
import Mathlib.Algebra.MvPolynomial.Eval
import Mathlib.Data.Finsupp.Weight
import Mathlib.RingTheory.PowerSeries.Basic
import Mathlib.Algebra.MonoidAlgebra.Defs
import Mathlib.Algebra.MonoidAlgebra.Basic
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Data.Fintype.EquivFin
import Mathlib.Data.Fintype.Option
import Mathlib.Data.Fintype.Pi
import Mathlib.Data.Fintype.Sum

open scoped BigOperators
open Finset
namespace TreeAllocation
noncomputable section
attribute [local instance] Classical.propDecidable

def Partial (L V : Type*) :=
  {f : L → Option V // ∀ i j v, f i = some v → f j = some v → i=j}

instance {L V : Type*} [Fintype L] [Fintype V] : Fintype (Partial L V) :=
  by unfold Partial; exact Fintype.ofFinite _

def active {L V : Type*} (f : Partial L V) (i : L) : Prop := (f.1 i).isSome

def support {L V : Type*} [Fintype L] (f : Partial L V) : Finset L :=
  univ.filter (active f)

theorem mem_support {L V : Type*} [Fintype L] (f : Partial L V) (i : L) :
    i ∈ support f ↔ active f i := by simp [support]

def leftOption {V W : Type*} : Option (V ⊕ W) → Option V
  | some (.inl x) => some x
  | _ => none

def rightOption {V W : Type*} : Option (V ⊕ W) → Option W
  | some (.inr x) => some x
  | _ => none

theorem left_some {V W : Type*} (o : Option (V ⊕ W)) (x : V) :
    leftOption o=some x ↔ o=some (.inl x) := by
  cases o with
  | none=>simp [leftOption]
  | some y=>cases y <;> simp [leftOption]

theorem right_some {V W : Type*} (o : Option (V ⊕ W)) (x : W) :
    rightOption o=some x ↔ o=some (.inr x) := by
  cases o with
  | none=>simp [rightOption]
  | some y=>cases y <;> simp [rightOption]

def left {L V W : Type*} (f : Partial L (V ⊕ W)) : Partial L V :=
  ⟨fun i=>leftOption (f.1 i),fun i j v hi hj=>f.2 i j (.inl v) ((left_some _ _).1 hi) ((left_some _ _).1 hj)⟩

def right {L V W : Type*} (f : Partial L (V ⊕ W)) : Partial L W :=
  ⟨fun i=>rightOption (f.1 i),fun i j v hi hj=>f.2 i j (.inr v) ((right_some _ _).1 hi) ((right_some _ _).1 hj)⟩

def compatible {L V W : Type*} (f : Partial L V) (g : Partial L W) : Prop :=
  ∀ i, ¬(active f i ∧ active g i)

theorem split_compatible {L V W : Type*} (f : Partial L (V ⊕ W)) :
    compatible (left f) (right f) := by
  intro i
  change ¬((leftOption (f.1 i)).isSome ∧ (rightOption (f.1 i)).isSome)
  cases f.1 i with
  | none=>simp [leftOption,rightOption]
  | some x=>cases x <;> simp [leftOption,rightOption]

def mergeOption {V W : Type*} (x:Option V) (y:Option W) : Option (V ⊕ W) :=
  match x with
  | some v=>some (.inl v)
  | none=>y.map Sum.inr

theorem merge_left_some {V W : Type*} (x:Option V) (y:Option W) (v:V) :
    mergeOption x y=some (.inl v) ↔ x=some v := by cases x <;> cases y <;> simp [mergeOption]

theorem merge_right_some {V W : Type*} (x:Option V) (y:Option W) (w:W) :
    mergeOption x y=some (.inr w) ↔ x=none ∧ y=some w := by cases x <;> cases y <;> simp [mergeOption]

def merge {L V W : Type*} (f : Partial L V) (g : Partial L W) : Partial L (V ⊕ W) :=
  ⟨fun i=>mergeOption (f.1 i) (g.1 i),by
    intro i j v hi hj
    cases v with
    | inl x=>exact f.2 i j x ((merge_left_some _ _ _).1 hi) ((merge_left_some _ _ _).1 hj)
    | inr y=>exact g.2 i j y ((merge_right_some _ _ _).1 hi).2 ((merge_right_some _ _ _).1 hj).2⟩

theorem left_merge {L V W : Type*} (f : Partial L V) (g : Partial L W) : left (merge f g)=f := by
  apply Subtype.ext
  funext i
  change leftOption (mergeOption (f.1 i) (g.1 i))=f.1 i
  cases f.1 i <;> cases g.1 i <;> rfl

theorem right_merge {L V W : Type*} (f : Partial L V) (g : Partial L W) (h:compatible f g) :
    right (merge f g)=g := by
  apply Subtype.ext
  funext i
  change rightOption (mergeOption (f.1 i) (g.1 i))=g.1 i
  have hi:=h i
  unfold active at hi
  cases hf:f.1 i <;> cases hg:g.1 i <;> simp_all [mergeOption,rightOption]

theorem merge_split {L V W : Type*} (f : Partial L (V ⊕ W)) :
    merge (left f) (right f)=f := by
  apply Subtype.ext
  funext i
  change mergeOption (leftOption (f.1 i)) (rightOption (f.1 i))=f.1 i
  cases f.1 i with
  | none=>rfl
  | some x=>cases x <;> rfl

def splitEquiv (L V W : Type*) :
    Partial L (V ⊕ W) ≃ {p : Partial L V × Partial L W // compatible p.1 p.2} where
  toFun f:=⟨(left f,right f),split_compatible f⟩
  invFun p:=merge p.1.1 p.1.2
  left_inv:=merge_split
  right_inv p:=by
    apply Subtype.ext
    exact Prod.ext (left_merge _ _) (right_merge _ _ p.2)

theorem compatible_iff_disjoint {L V W : Type*} [Fintype L] (f:Partial L V) (g:Partial L W) :
    compatible f g ↔ Disjoint (support f) (support g) := by
  simp [compatible,Finset.disjoint_left,mem_support]

theorem support_merge {L V W : Type*} [Fintype L] (f:Partial L V) (g:Partial L W) :
    support (merge f g)=support f ∪ support g := by
  ext i
  simp only [mem_support,mem_union,active]
  change (mergeOption (f.1 i) (g.1 i)).isSome = true ↔ _
  cases f.1 i <;> cases g.1 i <;> simp [mergeOption]

#print axioms mem_support
#print axioms left_some
#print axioms right_some
#print axioms split_compatible
#print axioms merge_left_some
#print axioms merge_right_some
#print axioms left_merge
#print axioms right_merge
#print axioms merge_split
#print axioms compatible_iff_disjoint
#print axioms support_merge
def mask {L : Type*} [Finite L] (J : Finset L) : L →₀ ℕ :=
  Finsupp.equivFunOnFinite.symm (fun i=>if i∈J then 1 else 0)

theorem mask_apply {L : Type*} [Finite L] (J : Finset L) (i : L) :
    mask J i = if i∈J then 1 else 0 := rfl

theorem mask_injective {L : Type*} [Finite L] : Function.Injective (@mask L _) := by
  intro J K h
  ext i
  have hi:=congrArg (fun p : L→₀ℕ=>p i) h
  simp only [mask_apply] at hi
  by_cases hJ:i∈J <;> by_cases hK:i∈K <;> simp_all

theorem mask_sum_iff {L : Type*} [Finite L] (J K T : Finset L) :
    mask J+mask K=mask T ↔ Disjoint J K ∧ J∪K=T := by
  constructor
  · intro h
    have hall : ∀ i, (if i∈J then 1 else 0)+(if i∈K then 1 else 0)=(if i∈T then 1 else 0) := by
      intro i
      simpa only [Finsupp.add_apply,mask_apply] using congrArg (fun p:L→₀ℕ=>p i) h
    constructor
    · rw [Finset.disjoint_left]
      intro i hi hj
      have he:=hall i
      by_cases ht:i∈T <;> simp_all
    · ext i
      have he:=hall i
      rw [Finset.mem_union]
      by_cases hi:i∈J <;> by_cases hj:i∈K <;> by_cases ht:i∈T <;> simp_all
  · rintro ⟨h,rfl⟩
    ext i
    simp only [Finsupp.add_apply,mask_apply,Finset.mem_union]
    have hh:=Finset.disjoint_left.mp h
    by_cases hi:i∈J <;> by_cases hj:i∈K <;> simp_all

def encoding {L V R : Type*} [Fintype L] [Fintype V] [CommSemiring R]
    (w:Partial L V→R) : MvPolynomial L R :=
  ∑ f : Partial L V, MvPolynomial.monomial (mask (support f)) (w f)

theorem coefficient_encoding {L V R : Type*} [Fintype L] [Fintype V] [CommSemiring R]
    (w:Partial L V→R) (J:Finset L) :
    MvPolynomial.coeff (mask J) (encoding w) =
      ∑f:Partial L V, if support f=J then w f else 0 := by
  unfold encoding
  simp only [MvPolynomial.coeff_sum,MvPolynomial.coeff_monomial]
  apply Finset.sum_congr rfl
  intro f hf
  simp only [mask_injective.eq_iff]

theorem pair_coefficient {L V W R : Type*} [Fintype L] [Fintype V] [Fintype W] [CommSemiring R]
    (w:Partial L V→R) (z:Partial L W→R) (J:Finset L) :
    MvPolynomial.coeff (mask J) (encoding w*encoding z) =
    ∑p:Partial L V × Partial L W,
      if compatible p.1 p.2 ∧ support p.1∪support p.2=J then w p.1*z p.2 else 0 := by
  unfold encoding
  rw [Finset.sum_mul]
  simp_rw [Finset.mul_sum,MvPolynomial.coeff_sum,MvPolynomial.monomial_mul,MvPolynomial.coeff_monomial]
  rw [Fintype.sum_prod_type]
  apply Finset.sum_congr rfl
  intro f hf
  apply Finset.sum_congr rfl
  intro g hg
  simp only [mask_sum_iff,compatible_iff_disjoint]

#print axioms mask_apply
#print axioms mask_injective
#print axioms mask_sum_iff
#print axioms coefficient_encoding
#print axioms pair_coefficient

def markedEquiv {L V : Type*} [Fintype L] (J:Finset L) :
    {f : Partial L V // support f=J} ≃ (J ↪ V) where
  toFun f :=
    ⟨fun i=> (f.1.1 i).get (by
        have h:i.1∈support f.1 := by rw [f.2]; exact i.2
        exact (mem_support _ _).1 h),
     by
       intro i j h
       apply Subtype.ext
       have hi : (f.1.1 i).isSome := by
         apply (mem_support _ _).1
         rw [f.2]; exact i.2
       have hj : (f.1.1 j).isSome := by
         apply (mem_support _ _).1
         rw [f.2]; exact j.2
       change (f.1.1 i).get hi = (f.1.1 j).get hj at h
       exact f.1.2 i j ((f.1.1 i).get hi) (Option.some_get hi).symm (by rw [h,Option.some_get])⟩
  invFun e :=
    ⟨⟨fun i=>if h:i∈J then some (e ⟨i,h⟩) else none,
      by
        intro i j v hi hj
        change (if h:i∈J then some (e ⟨i,h⟩) else none)=some v at hi
        change (if h:j∈J then some (e ⟨j,h⟩) else none)=some v at hj
        by_cases hI:i∈J <;> by_cases hJ:j∈J
        · rw [dif_pos hI,Option.some.injEq] at hi
          rw [dif_pos hJ,Option.some.injEq] at hj
          exact congrArg Subtype.val (e.injective (hi.trans hj.symm))
        · simp [hJ] at hj
        · simp [hI] at hi
        · simp [hI] at hi⟩,
      by
        ext i
        rw [mem_support]
        unfold active
        dsimp
        by_cases h:i∈J <;> simp_all⟩
  left_inv f:=by
    apply Subtype.ext
    apply Subtype.ext
    funext i
    dsimp
    by_cases h:i∈J
    · rw [dif_pos h]
      exact Option.some_get _
    · rw [dif_neg h]
      have hh:¬active f.1 i := by
        intro hi
        apply h
        rw [←f.2,mem_support]
        exact hi
      unfold active at hh
      cases hfi:f.1.1 i <;> simp_all
  right_inv e:=by
    ext i
    simp

#print axioms markedEquiv

def markedSplitEquiv {L V W : Type*} [Fintype L] (J : Finset L) :
    {f : Partial L (V ⊕ W) // support f=J} ≃
      {p : Partial L V × Partial L W // compatible p.1 p.2 ∧ support p.1∪support p.2=J} where
  toFun f:=⟨(left f.1,right f.1),⟨split_compatible f.1,by
    rw [←support_merge,merge_split,f.2]⟩⟩
  invFun p:=⟨merge p.1.1 p.1.2,by rw [support_merge,p.2.2]⟩
  left_inv f:=Subtype.ext (merge_split f.1)
  right_inv p:=Subtype.ext (Prod.ext (left_merge _ _) (right_merge _ _ p.2.1))

theorem coefficient_allocates {L V W R : Type*} [Fintype L] [Fintype V] [Fintype W] [CommSemiring R]
    (w:Partial L V→R) (z:Partial L W→R) (J:Finset L) :
    MvPolynomial.coeff (mask J) (encoding w*encoding z) =
      MvPolynomial.coeff (mask J) (encoding (fun f:Partial L (V⊕W)=>w (left f)*z (right f))) := by
  rw [pair_coefficient,coefficient_encoding]
  rw [←Finset.sum_filter,←Finset.sum_filter]
  rw [←Finset.sum_subtype_eq_sum_filter,←Finset.sum_subtype_eq_sum_filter]
  simp only [Finset.subtype_univ]
  exact ((markedSplitEquiv J).sum_comp (fun p=>w p.1.1*z p.1.2)).symm

#print axioms markedSplitEquiv
#print axioms coefficient_allocates

theorem squarefree_components {L : Type*} [Finite L] (a b : L→₀ℕ) (J:Finset L)
    (h:a+b=mask J) : a=mask a.support ∧ b=mask b.support := by
  have hall : ∀i,a i+b i≤1 := by
    intro i
    have hi:=congrArg (fun p:L→₀ℕ=>p i) h
    simp only [Finsupp.add_apply,mask_apply] at hi
    by_cases hh:i∈J <;> simp_all
  constructor
  · ext i
    simp only [mask_apply,Finsupp.mem_support_iff]
    have hi:=hall i
    by_cases hz:a i=0
    · simp [hz]
    · simp [hz]
      omega
  · ext i
    simp only [mask_apply,Finsupp.mem_support_iff]
    have hi:=hall i
    by_cases hz:b i=0
    · simp [hz]
    · simp [hz]
      omega

def SquarefreeEq {L R : Type*} [Finite L] [CommSemiring R] (p q:MvPolynomial L R) : Prop :=
  ∀ J:Finset L, MvPolynomial.coeff (mask J) p=MvPolynomial.coeff (mask J) q

theorem squarefreeEq_mul {L R : Type*} [Finite L] [CommSemiring R] {p q r s:MvPolynomial L R}
    (h:SquarefreeEq p q) (k:SquarefreeEq r s) : SquarefreeEq (p*r) (q*s) := by
  intro J
  rw [MvPolynomial.coeff_mul,MvPolynomial.coeff_mul]
  apply Finset.sum_congr rfl
  intro x hx
  have hh:=squarefree_components x.1 x.2 J (Finset.mem_antidiagonal.mp hx)
  rw [hh.1,hh.2,h,k]

theorem squarefreeEq_pair {L V W R : Type*} [Fintype L] [Fintype V] [Fintype W] [CommSemiring R]
    (w:Partial L V→R) (z:Partial L W→R) :
    SquarefreeEq (encoding w*encoding z)
      (encoding (fun f:Partial L (V⊕W)=>w (left f)*z (right f))) :=
  coefficient_allocates w z

#print axioms squarefree_components
#print axioms squarefreeEq_mul
#print axioms squarefreeEq_pair

universe uV

def vertexUnion (V : ℕ→Type uV) : ℕ→Type uV
  | 0=>PEmpty
  | n+1=>vertexUnion V n ⊕ V n

instance unionFintype (V : ℕ→Type*) [∀ i,Fintype (V i)] (n:ℕ) :
    Fintype (vertexUnion V n) := by
  induction n with
  | zero=>change Fintype PEmpty; infer_instance
  | succ n ih=>change Fintype (vertexUnion V n ⊕ V n); letI := ih; infer_instance

def aggregate {L R : Type*} [CommSemiring R] {V : ℕ→Type*}
    (w : ∀ i,Partial L (V i)→R) : ∀n, Partial L (vertexUnion V n)→R
  | 0,_=>1
  | n+1,f=>aggregate w n (left f) * w n (right f)

theorem no_marks_empty {L : Type*} (f:Partial L PEmpty) : ∀i, f.1 i=none := by
  intro i
  cases f.1 i with
  | none=>rfl
  | some v=>exact PEmpty.elim v

theorem empty_assignment_unique {L : Type*} (f g:Partial L PEmpty) : f=g := by
  apply Subtype.ext
  funext i
  rw [no_marks_empty,no_marks_empty]

theorem empty_encoding {L R : Type*} [Fintype L] [CommSemiring R] :
    encoding (fun _ : Partial L PEmpty=>(1:R))=1 := by
  let f:Partial L PEmpty:=⟨fun _=>none,by simp⟩
  have hs : (univ:Finset (Partial L PEmpty))={f} := by
    ext g; simp only [Finset.mem_univ,Finset.mem_singleton,true_iff]; exact empty_assignment_unique g f
  unfold encoding
  rw [hs,Finset.sum_singleton]
  have hempty : support f=∅ := by
    ext i
    simp [mem_support,active,no_marks_empty]
  have hm : mask (∅:Finset L)=0 := by ext i; simp [mask_apply]
  rw [hempty,hm,MvPolynomial.monomial_zero',map_one]

theorem many_branch_allocation {L R : Type*} [Fintype L] [CommSemiring R]
    {V : ℕ→Type*} [∀i,Fintype (V i)] (w : ∀i,Partial L (V i)→R) (n:ℕ) :
    SquarefreeEq (∏i∈range n,encoding (w i)) (encoding (aggregate w n)) := by
  induction n with
  | zero=>
    intro J
    simp only [range_zero,prod_empty]
    change _=MvPolynomial.coeff _ (encoding (fun _ : Partial L PEmpty=>1))
    rw [empty_encoding]
  | succ n ih=>
    rw [prod_range_succ]
    have h₁:=squarefreeEq_mul ih (show SquarefreeEq (encoding (w n)) (encoding (w n)) from fun _=>rfl)
    have h₂:=squarefreeEq_pair (aggregate w n) (w n)
    intro J
    exact (h₁ J).trans (h₂ J)

#print axioms no_marks_empty
#print axioms empty_assignment_unique
#print axioms empty_encoding
#print axioms many_branch_allocation

def groupBasis {G : Type*} [CommMonoid G] (g:G) : MonoidAlgebra ℚ G :=
  MonoidAlgebra.single g 1

theorem groupBasis_mul {G : Type*} [CommMonoid G] (g h:G) :
    groupBasis g*groupBasis h=groupBasis (g*h) := by
  rw [groupBasis,groupBasis,MonoidAlgebra.single_mul_single,one_mul]
  rfl

theorem groupBasis_one {G : Type*} [CommMonoid G] :
    groupBasis (1:G)=1 := rfl

def profileProduct {L G : Type*} [CommMonoid G] {V : ℕ→Type*}
    (p : ∀i,Partial L (V i)→G) : ∀ n,Partial L (vertexUnion V n)→G
  | 0,_=>1
  | n+1,f=>profileProduct p n (left f)*p n (right f)

theorem aggregate_groupBasis {L G : Type*} [CommMonoid G] {V : ℕ→Type*}
    (p : ∀i,Partial L (V i)→G) (n:ℕ) (f:Partial L (vertexUnion V n)) :
    aggregate (fun i e=>groupBasis (p i e)) n f = groupBasis (profileProduct p n f) := by
  induction n with
  | zero=>simp [aggregate,profileProduct,groupBasis_one]
  | succ n ih=>
    change aggregate (fun i e=>groupBasis (p i e)) n (left f)*groupBasis (p n (right f))=
      groupBasis (profileProduct p n (left f)*p n (right f))
    rw [ih,groupBasis_mul]

theorem group_profile_count {L V G : Type*} [Fintype L] [Fintype V] [CommMonoid G]
    (p:Partial L V→G) (J:Finset L) (g:G) :
    (MvPolynomial.coeff (mask J) (encoding (fun f=>groupBasis (p f)))) g =
      (((univ:Finset (Partial L V)).filter (fun f=>support f=J ∧ p f=g)).card : ℚ) := by
  rw [coefficient_encoding]
  change (MonoidAlgebra.coeff (∑f:Partial L V, if support f=J then groupBasis (p f) else 0)) g = _
  rw [MonoidAlgebra.coeff_sum]
  let ev : (G →₀ ℚ) →+ ℚ := {toFun:=fun f=>f g,map_zero':=rfl,map_add':=fun _ _=>rfl}
  change ev (∑ i:Partial L V, (if support i=J then groupBasis (p i) else 0).coeff) = _
  rw [map_sum]
  rw [Finset.card_filter,Nat.cast_sum]
  apply Finset.sum_congr rfl
  intro f hf
  change (if support f=J then groupBasis (p f) else 0) g = _
  by_cases hs : support f=J <;> by_cases h : p f=g <;> simp [hs,h,groupBasis] <;> rfl

theorem many_group_profile_counts {L G : Type*} [Fintype L] [CommMonoid G]
    {V : ℕ→Type*} [∀i,Fintype (V i)] (p : ∀i,Partial L (V i)→G) (n:ℕ)
    (J:Finset L) (g:G) :
    (MvPolynomial.coeff (mask J) (∏i∈range n,encoding (fun f=>groupBasis (p i f)))) g =
      (((univ:Finset (Partial L (vertexUnion V n))).filter
        (fun f=>support f=J ∧ profileProduct p n f=g)).card : ℚ) := by
  rw [many_branch_allocation (fun i f=>groupBasis (p i f)) n J]
  have he : aggregate (fun i e=>groupBasis (p i e)) n = (fun f=>groupBasis (profileProduct p n f)) := funext (aggregate_groupBasis p n)
  rw [he,group_profile_count]

#print axioms groupBasis_mul
#print axioms groupBasis_one
#print axioms aggregate_groupBasis
#print axioms group_profile_count
#print axioms many_group_profile_counts
theorem injection_encoding {L V R : Type*} [Fintype L] [Fintype V] [CommSemiring R]
    (w:Partial L V→R) (J:Finset L) :
    MvPolynomial.coeff (mask J) (encoding w) = ∑e:J↪V, w ((markedEquiv J).symm e).1 := by
  rw [coefficient_encoding,←Finset.sum_filter,←Finset.sum_subtype_eq_sum_filter,Finset.subtype_univ]
  exact (markedEquiv J).symm.sum_comp (fun f=>w f.1) |>.symm

#print axioms injection_encoding

def gradingHom {L R : Type*} [CommSemiring R] :
    MvPolynomial L R →+* PowerSeries (MvPolynomial L R) :=
  MvPolynomial.eval₂Hom (PowerSeries.C.comp MvPolynomial.C)
    (fun i=>PowerSeries.C (MvPolynomial.X i)*PowerSeries.X)

theorem grading_monomial {L R : Type*} [CommSemiring R] (d:L→₀ℕ) (r:R) :
    gradingHom (MvPolynomial.monomial d r) =
      PowerSeries.C (MvPolynomial.monomial d r)*PowerSeries.X^d.degree := by
  unfold gradingHom
  rw [MvPolynomial.eval₂Hom_monomial]
  simp only [RingHom.coe_comp,Function.comp_apply,Finsupp.prod,mul_pow,←map_pow,
    Finset.prod_mul_distrib,←map_prod]
  rw [Finset.prod_pow_eq_pow_sum,←mul_assoc,←map_mul,MvPolynomial.prod_X_pow_eq_monomial,MvPolynomial.C_mul_monomial,mul_one]
  rfl

theorem grading_coeff {L R : Type*} [CommSemiring R] (p:MvPolynomial L R) (n:ℕ) (d:L→₀ℕ) :
    MvPolynomial.coeff d (PowerSeries.coeff n (gradingHom p)) =
      if d.degree=n then MvPolynomial.coeff d p else 0 := by
  induction p using MvPolynomial.induction_on' with
  | monomial e r=>
    rw [grading_monomial,PowerSeries.coeff_C_mul_X_pow]
    by_cases h:d=e
    · subst d
      by_cases hn:n=e.degree
      · simp [hn,MvPolynomial.coeff_monomial]
      · simp [hn,Ne.symm hn]
    · by_cases hn:n=e.degree <;> simp [hn,Ne.symm h,MvPolynomial.coeff_monomial]
  | add p q hp hq=>
    rw [map_add,map_add,MvPolynomial.coeff_add,hp,hq,MvPolynomial.coeff_add]
    by_cases h:d.degree=n <;> simp [h]

theorem mask_degree {L : Type*} [Fintype L] (J:Finset L) : (mask J).degree=J.card := by
  rw [Finsupp.degree_eq_sum]
  simp [mask_apply]

theorem graded_recovers_squarefree {L R : Type*} [Fintype L] [CommSemiring R]
    (p q:MvPolynomial L R) (M:ℕ)
    (h:∀n<M,PowerSeries.coeff n (gradingHom p)=PowerSeries.coeff n (gradingHom q))
    (J:Finset L) (hJ:J.card<M) : MvPolynomial.coeff (mask J) p=MvPolynomial.coeff (mask J) q := by
  have hh:=congrArg (MvPolynomial.coeff (mask J)) (h J.card hJ)
  simpa [grading_coeff,mask_degree] using hh

#print axioms grading_monomial
#print axioms grading_coeff
#print axioms mask_degree
#print axioms graded_recovers_squarefree

end
end TreeAllocation
