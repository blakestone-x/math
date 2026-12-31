import Mathlib.Tactic
import Mathlib.Algebra.Algebra.Subalgebra.Tower
import Mathlib.LinearAlgebra.Dual.Lemmas
open scoped BigOperators
namespace LeibnizSpectrum
variable {K A:Type*} [CommRing K] [AddCommGroup A] [Module K A]
structure LeftLeibniz (K A:Type*) [CommRing K] [AddCommGroup A] [Module K A] where
  left : A→ₗ[K] Module.End K A
  leibniz : ∀ x y z,left x (left y z)=left (left x y) z+left y (left x z)
variable (L:LeftLeibniz K A)
theorem commutator_left (x y:A) : L.left (L.left x y)=L.left x*L.left y-L.left y*L.left x := by
  ext z
  change L.left (L.left x y) z = L.left x (L.left y z)-L.left y (L.left x z)
  have h:=L.leibniz x y z
  exact (eq_sub_iff_add_eq).2 h.symm
-- The finite alphabet is literally the image of the left-multiplication map.
def Alphabet := Set.range L.left
def letter (x:A) : Alphabet L := ⟨L.left x,x,rfl⟩
theorem letter_surj : Function.Surjective (letter L) := by
  intro x
  obtain ⟨a,h⟩:=x.property
  exact ⟨a,Subtype.ext h⟩
variable {I:Type*}
abbrev OperatorFunction (I:Type*) := (I→Alphabet L)→Module.End K A
def coordinate (i:I) : OperatorFunction L I := fun x=>(x i).val
def OperatorRing (I:Type*) : Subalgebra K (OperatorFunction L I) :=
  Algebra.adjoin K (Set.range (coordinate L : I→OperatorFunction L I))
theorem coordinate_mem (i:I) : coordinate L i∈OperatorRing L I :=
  Algebra.subset_adjoin ⟨i,rfl⟩
inductive Term (K I:Type*)
  | var : I→Term K I
  | zero : Term K I
  | add : Term K I→Term K I→Term K I
  | neg : Term K I→Term K I
  | smul : K→Term K I→Term K I
  | bracket : Term K I→Term K I→Term K I
def evaluate (x:I→A) : Term K I→A
  | .var i=>x i
  | .zero=>0
  | .add u v=>evaluate x u+evaluate x v
  | .neg u=> -evaluate x u
  | .smul k u=>k•evaluate x u
  | .bracket u v=>L.left (evaluate x u) (evaluate x v)
def operator : Term K I→OperatorFunction L I
  | .var i=>coordinate L i
  | .zero=>0
  | .add u v=>operator u+operator v
  | .neg u=> -operator u
  | .smul k u=>k•operator u
  | .bracket u v=>operator u*operator v-operator v*operator u
theorem operator_mem (t:Term K I) : operator L t∈OperatorRing L I := by
  induction t with
  | var i=>exact coordinate_mem L i
  | zero=>exact (OperatorRing L I).zero_mem
  | add u v hu hv=>exact (OperatorRing L I).add_mem hu hv
  | neg u hu=>exact (OperatorRing L I).neg_mem hu
  | smul k u hu=>exact (OperatorRing L I).smul_mem hu k
  | bracket u v hu hv=>exact (OperatorRing L I).sub_mem ((OperatorRing L I).mul_mem hu hv) ((OperatorRing L I).mul_mem hv hu)
theorem operator_evaluate (t:Term K I) (x:I→A) :
    operator L t (letter L ∘ x)=L.left (evaluate L x t) := by
  induction t with
  | var i=>rfl
  | zero=>change _=L.left 0;rw [map_zero];rfl
  | add u v hu hv=>simp [operator,evaluate,hu,hv]
  | neg u hu=>simp [operator,evaluate,hu]
  | smul k u hu=>simp [operator,evaluate,hu]
  | bracket u v hu hv=>simp [operator,evaluate,hu,hv,commutator_left L]
noncomputable def coefficient [DecidableEq I] : Term K I→I→OperatorFunction L I
  | .var i,j=>if j=i then 1 else 0
  | .zero,_=>0
  | .add u v,j=>coefficient u j+coefficient v j
  | .neg u,j=> -coefficient u j
  | .smul k u,j=>k•coefficient u j
  | .bracket u v,j=>operator L u*coefficient v j
theorem coefficient_mem [DecidableEq I] (t:Term K I) (j:I) :
    coefficient L t j∈OperatorRing L I := by
  induction t with
  | var i=>by_cases h:j=i <;> simp [coefficient,h]
  | zero=>exact (OperatorRing L I).zero_mem
  | add u v hu hv=>exact (OperatorRing L I).add_mem hu hv
  | neg u hu=>exact (OperatorRing L I).neg_mem hu
  | smul k u hu=>exact (OperatorRing L I).smul_mem hu k
  | bracket u v hu hv=>exact (OperatorRing L I).mul_mem (operator_mem L u) hv
theorem evaluate_coefficients [DecidableEq I] [Fintype I] (t:Term K I) (x:I→A) :
    evaluate L x t=∑ j:I,coefficient L t j (letter L ∘ x) (x j) := by
  induction t with
  | var i=>
    simp only [evaluate,coefficient]
    rw [Finset.sum_eq_single i]
    · simp
    · intro j _ h
      simp [h]
    · simp
  | zero=>simp [evaluate,coefficient]
  | add u v hu hv=>
    simp only [evaluate,coefficient,Pi.add_apply,LinearMap.add_apply,Finset.sum_add_distrib]
    rw [←hu,←hv]
  | neg u hu=>
    simp only [evaluate,coefficient,Pi.neg_apply,LinearMap.neg_apply,Finset.sum_neg_distrib]
    rw [←hu]
  | smul k u hu=>
    simp only [evaluate,coefficient,Pi.smul_apply,LinearMap.smul_apply,←Finset.smul_sum]
    rw [←hu]
  | bracket u v hu hv=>
    simp only [evaluate,coefficient,Pi.mul_apply,operator_evaluate L]
    rw [hv,map_sum]
    rfl
def TermFunctions (I:Type*) := Set.range (fun t:Term K I=>fun x:I→A=>evaluate L x t)
noncomputable def representative (f:TermFunctions L I) : Term K I := Classical.choose f.property
theorem representative_eval (f:TermFunctions L I) (x:I→A) :
    evaluate L x (representative L f)=f.val x:=congrFun (Classical.choose_spec f.property) x
noncomputable def coefficientsOf [DecidableEq I] (f:TermFunctions L I) : I→↥(OperatorRing L I) :=
    fun j=>⟨coefficient L (representative L f) j,coefficient_mem L _ _⟩
theorem coefficientsOf_injective [DecidableEq I] [Fintype I] :
    Function.Injective (coefficientsOf L : TermFunctions L I→I→↥(OperatorRing L I)) := by
  intro f g h
  apply Subtype.ext
  funext x
  rw [←representative_eval L f x,←representative_eval L g x,evaluate_coefficients L,evaluate_coefficients L]
  apply Finset.sum_congr rfl
  intro j _
  have hh:=congrArg Subtype.val (congrFun h j)
  exact DFunLike.congr_fun (congrFun hh (letter L ∘ x)) (x j)
theorem operatorRing_finite [Finite A] [Finite I] : Finite ↥(OperatorRing L I) := by
  letI:Finite (Module.End K A):=Finite.of_injective (fun f:Module.End K A=>fun x=>f x) DFunLike.coe_injective
  letI:Finite (Alphabet L):=Finite.of_injective Subtype.val Subtype.val_injective
  letI:Finite (OperatorFunction L I):=inferInstance
  exact Finite.of_injective Subtype.val Subtype.val_injective
theorem term_card_upper [Finite A] [Finite I] :
    Nat.card (TermFunctions L I)≤(Nat.card ↥(OperatorRing L I))^(Nat.card I) := by
  classical
  letI:Fintype I:=Fintype.ofFinite _
  letI:Finite ↥(OperatorRing L I):=operatorRing_finite L
  have h:=Nat.card_le_card_of_injective (coefficientsOf L) (coefficientsOf_injective (I:=I) L)
  rwa [Nat.card_fun] at h
def extendInput (x:I→A) (y:A) : I⊕Unit→A :=
    Sum.elim x (fun _=>y)
theorem action_term (b:OperatorFunction L I) (hb:b∈OperatorRing L I)
    (z:Term K (I⊕Unit)) :
    ∃ t:Term K (I⊕Unit),∀ x y,evaluate L (extendInput x y) t=
      b (letter L ∘ x) (evaluate L (extendInput x y) z) := by
  revert z
  induction hb using Algebra.adjoin_induction with
  | mem b hb =>
    obtain ⟨i,rfl⟩:=hb
    intro z
    exact ⟨Term.bracket (.var (.inl i)) z,fun x y=>rfl⟩
  | algebraMap k =>
    intro z
    refine ⟨Term.smul k z,fun x y=>?_⟩
    rw [Algebra.algebraMap_eq_smul_one]
    rfl
  | add b c hb hc ihb ihc =>
    intro z
    obtain ⟨t,ht⟩:=ihb z
    obtain ⟨s,hs⟩:=ihc z
    exact ⟨Term.add t s,fun x y=>by simp [evaluate,ht,hs]⟩
  | mul b c hb hc ihb ihc =>
    intro z
    obtain ⟨s,hs⟩:=ihc z
    obtain ⟨t,ht⟩:=ihb s
    exact ⟨t,fun x y=>by rw [ht,hs];rfl⟩
theorem action_extra (b:OperatorFunction L I) (hb:b∈OperatorRing L I) :
    ∃ t:Term K (I⊕Unit),∀ x y,evaluate L (extendInput x y) t=b (letter L ∘ x) y :=
  action_term L b hb (.var (.inr ()))
noncomputable def actionRepresentative (b:↥(OperatorRing L I)) : Term K (I⊕Unit) :=
    Classical.choose (action_extra L b.val b.property)
theorem actionRepresentative_eval (b:↥(OperatorRing L I)) (x:I→A) (y:A) :
    evaluate L (extendInput x y) (actionRepresentative L b)=b.val (letter L ∘ x) y :=
  Classical.choose_spec (action_extra L b.val b.property) x y
noncomputable def actionFunction (b:↥(OperatorRing L I)) : TermFunctions L (I⊕Unit) :=
    ⟨fun x=>evaluate L x (actionRepresentative L b),actionRepresentative L b,rfl⟩
theorem actionFunction_injective :
    Function.Injective (actionFunction L : ↥(OperatorRing L I)→TermFunctions L (I⊕Unit)) := by
  classical
  intro b c h
  apply Subtype.ext
  funext a
  ext y
  choose x hx using fun i=>letter_surj L (a i)
  have ha:letter L ∘ x=a:=funext hx
  have hh:=congrFun (congrArg Subtype.val h) (extendInput x y)
  change evaluate L (extendInput x y) (actionRepresentative L b)=
    evaluate L (extendInput x y) (actionRepresentative L c) at hh
  rw [actionRepresentative_eval,actionRepresentative_eval,ha] at hh
  exact hh
theorem termFunctions_finite [Finite A] [Finite I] : Finite (TermFunctions L I) := by
  exact Finite.of_injective Subtype.val Subtype.val_injective
theorem term_card_lower [Finite A] [Finite I] :
    Nat.card ↥(OperatorRing L I)≤Nat.card (TermFunctions L (I⊕Unit)) := by
  letI:Finite (TermFunctions L (I⊕Unit)):=termFunctions_finite L
  exact Nat.card_le_card_of_injective (actionFunction L) (actionFunction_injective L)
def ActionRing : Subalgebra K (Module.End K A) := Algebra.adjoin K (Set.range L.left)
theorem alphabet_action_mem (a:Alphabet L) : a.val∈ActionRing L:=Algebra.subset_adjoin a.property
def coordinateSmall (i:I) : (I→Alphabet L)→↥(ActionRing L) :=
    fun a=>⟨(a i).val,alphabet_action_mem L (a i)⟩
def OperatorRingSmall (I:Type*) : Subalgebra K ((I→Alphabet L)→↥(ActionRing L)) :=
    Algebra.adjoin K (Set.range (coordinateSmall L : I→(I→Alphabet L)→↥(ActionRing L)))
def embedOp : ((I→Alphabet L)→↥(ActionRing L))→ₐ[K] OperatorFunction L I where
  toFun f x:=(f x).val
  map_one':=rfl
  map_zero':=rfl
  map_mul' _ _:=rfl
  map_add' _ _:=rfl
  commutes' _:=rfl
theorem embedOp_injective : Function.Injective (embedOp L (I:=I)) := by
  intro x y h
  funext a
  exact Subtype.ext (congrFun h a)
theorem embedOp_map :
    (OperatorRingSmall L I).map (embedOp L)=OperatorRing L I := by
  unfold OperatorRingSmall OperatorRing
  rw [AlgHom.map_adjoin]
  congr 1
  ext f
  constructor
  · rintro ⟨g,⟨i,rfl⟩,rfl⟩
    exact ⟨i,rfl⟩
  · rintro ⟨i,rfl⟩
    exact ⟨coordinateSmall L i,⟨i,rfl⟩,rfl⟩
noncomputable def operatorRingEquiv :
    ↥(OperatorRingSmall L I)≃ₐ[K]↥(OperatorRing L I) :=
    ((OperatorRingSmall L I).equivMapOfInjective (embedOp L) (embedOp_injective L)).trans
      (((OperatorRingSmall L I).map (embedOp L)).equivOfEq _ (embedOp_map L))
theorem operatorRing_card_eq :
    Nat.card ↥(OperatorRingSmall L I)=Nat.card ↥(OperatorRing L I) :=
    Nat.card_congr (operatorRingEquiv L).toEquiv
theorem actual_alphabet_card_upper [Finite A] [Finite I] :
    Nat.card (TermFunctions L I)≤(Nat.card ↥(OperatorRingSmall L I))^(Nat.card I) := by
  rw [operatorRing_card_eq];exact term_card_upper L
theorem actual_alphabet_card_lower [Finite A] [Finite I] :
    Nat.card ↥(OperatorRingSmall L I)≤Nat.card (TermFunctions L (I⊕Unit)) := by
  rw [operatorRing_card_eq];exact term_card_lower L
section IntegerSignature
variable {A₀:Type*} [AddCommGroup A₀] (L₀:LeftLeibniz ℤ A₀)
def ScalarFree : Term ℤ I→Prop
  | .var _=>True
  | .zero=>True
  | .add u v=>ScalarFree u∧ScalarFree v
  | .neg u=>ScalarFree u
  | .smul _ _=>False
  | .bracket u v=>ScalarFree u∧ScalarFree v
def repeatNat (t:Term ℤ I) : ℕ→Term ℤ I
  | 0=>.zero
  | n+1=>.add (repeatNat t n) t
def repeatInt (t:Term ℤ I) : ℤ→Term ℤ I
  | .ofNat n=>repeatNat t n
  | .negSucc n=>.neg (repeatNat t (n+1))
def eraseScalars : Term ℤ I→Term ℤ I
  | .var i=>.var i
  | .zero=>.zero
  | .add u v=>.add (eraseScalars u) (eraseScalars v)
  | .neg u=>.neg (eraseScalars u)
  | .smul k u=>repeatInt (eraseScalars u) k
  | .bracket u v=>.bracket (eraseScalars u) (eraseScalars v)
theorem repeatNat_scalarFree (t:Term ℤ I) (h:ScalarFree t) (n:ℕ) :
    ScalarFree (repeatNat t n) := by
  induction n with
  | zero=>trivial
  | succ n ih=>exact ⟨ih,h⟩
theorem repeatInt_scalarFree (t:Term ℤ I) (h:ScalarFree t) (n:ℤ) :
    ScalarFree (repeatInt t n) := by
  cases n with
  | ofNat n=>exact repeatNat_scalarFree t h n
  | negSucc n=>exact repeatNat_scalarFree t h (n+1)
theorem eraseScalars_scalarFree (t:Term ℤ I) : ScalarFree (eraseScalars t) := by
  induction t with
  | var=>trivial
  | zero=>trivial
  | add u v hu hv=>exact ⟨hu,hv⟩
  | neg u hu=>exact hu
  | smul k u hu=>exact repeatInt_scalarFree _ hu k
  | bracket u v hu hv=>exact ⟨hu,hv⟩
theorem repeatNat_eval (x:I→A₀) (t:Term ℤ I) (n:ℕ) :
    evaluate L₀ x (repeatNat t n)=n•evaluate L₀ x t := by
  induction n with
  | zero=>simp [repeatNat,evaluate]
  | succ n ih=>simp [repeatNat,evaluate,ih,succ_nsmul,add_comm]
theorem repeatInt_eval (x:I→A₀) (t:Term ℤ I) (n:ℤ) :
    evaluate L₀ x (repeatInt t n)=n•evaluate L₀ x t := by
  cases n with
  | ofNat n=>simpa [repeatInt] using repeatNat_eval L₀ x t n
  | negSucc n=>simp [repeatInt,evaluate,repeatNat_eval L₀]
theorem eraseScalars_eval (x:I→A₀) (t:Term ℤ I) :
    evaluate L₀ x (eraseScalars t)=evaluate L₀ x t := by
  induction t with
  | var=>rfl
  | zero=>rfl
  | add u v hu hv=>simp [eraseScalars,evaluate,hu,hv]
  | neg u hu=>simp [eraseScalars,evaluate,hu]
  | smul k u hu=>simp [eraseScalars,evaluate,repeatInt_eval L₀,hu]
  | bracket u v hu hv=>simp [eraseScalars,evaluate,hu,hv]
def OrdinaryFunctions (I:Type*) : Set ((I→A₀)→A₀) :=
    {f|∃ t:Term ℤ I,ScalarFree t∧(fun x=>evaluate L₀ x t)=f}
theorem ordinaryFunctions_eq : OrdinaryFunctions L₀ I=TermFunctions L₀ I := by
  ext f
  constructor
  · rintro ⟨t,_,ht⟩
    exact ⟨t,ht⟩
  · rintro ⟨t,rfl⟩
    exact ⟨eraseScalars t,eraseScalars_scalarFree t,funext (fun x=>eraseScalars_eval L₀ x t)⟩
theorem ordinary_card_upper [Finite A₀] [Finite I] :
    Nat.card ↥(OrdinaryFunctions L₀ I)≤(Nat.card ↥(OperatorRingSmall L₀ I))^(Nat.card I) := by
  rw [ordinaryFunctions_eq];exact actual_alphabet_card_upper L₀
theorem ordinary_card_lower [Finite A₀] [Finite I] :
    Nat.card ↥(OperatorRingSmall L₀ I)≤Nat.card ↥(OrdinaryFunctions L₀ (I⊕Unit)) := by
  rw [ordinaryFunctions_eq];exact actual_alphabet_card_lower L₀
theorem int_adjoin_subring {B:Type*} [Ring B] [Algebra ℤ B] (s:Set B) :
    (Algebra.adjoin ℤ s).toSubring=Subring.closure s := by
  apply le_antisymm
  · intro b hb
    change b∈Algebra.adjoin ℤ s at hb
    induction hb using Algebra.adjoin_induction with
    | mem x hx=>exact Subring.subset_closure hx
    | algebraMap r =>
      have hh:(algebraMap ℤ B) r=(r:B):=by simpa only [Int.cast_id] using map_intCast (algebraMap ℤ B) r
      rw [hh,←zsmul_one]
      exact (Subring.closure s).zsmul_mem (Subring.closure s).one_mem r
    | add x y _ _ hx hy=>exact (Subring.closure s).add_mem hx hy
    | mul x y _ _ hx hy=>exact (Subring.closure s).mul_mem hx hy
  · exact Subring.closure_le.2 Algebra.subset_adjoin
theorem integer_action_eq_subring : (ActionRing L₀).toSubring=Subring.closure (Set.range L₀.left) :=
  int_adjoin_subring _
theorem integer_operator_eq_subring : (OperatorRingSmall L₀ I).toSubring=
    Subring.closure (Set.range (coordinateSmall L₀ : I→(I→Alphabet L₀)→↥(ActionRing L₀))) :=
  int_adjoin_subring _
end IntegerSignature
section Affine
variable (k:Type*) [Field k]
def lower (c b d:k) : Module.End k (k×k) where
  toFun x:=(c*x.1,b*x.1+d*x.2)
  map_add' x y:=by ext <;> simp <;> ring
  map_smul' a x:=by ext <;> simp <;> ring
theorem lower_apply (c b d:k) (x:k×k) : lower k c b d x=(c*x.1,b*x.1+d*x.2):=rfl
theorem lower_add (c b d c' b' d':k) :
    lower k c b d+lower k c' b' d'=lower k (c+c') (b+b') (d+d') := by
  ext <;> simp [lower_apply]
theorem lower_mul (c b d c' b' d':k) :
    lower k c b d*lower k c' b' d'=lower k (c*c') (b*c'+d*b') (d*d') := by
  ext <;> simp [lower_apply,Module.End.mul_apply]
theorem lower_scalar (c:k) :
    (algebraMap k (Module.End k (k×k))) c=lower k c 0 c := by
  ext <;> simp [lower_apply,Algebra.algebraMap_eq_smul_one]
def affineLeft : (k×k)→ₗ[k] Module.End k (k×k) where
  toFun x:=lower k 0 (-x.2) x.1
  map_add' x y:=by
    rw [lower_add]
    simp [add_comm]
  map_smul' a x:=by
    ext <;> simp [lower_apply]
def affineLeibniz : LeftLeibniz k (k×k) where
  left:=affineLeft k
  leibniz x y z:=by
    change lower k 0 (-x.2) x.1 (lower k 0 (-y.2) y.1 z)=
      lower k 0 (-(lower k 0 (-x.2) x.1 y).2) (lower k 0 (-x.2) x.1 y).1 z+
        lower k 0 (-y.2) y.1 (lower k 0 (-x.2) x.1 z)
    ext <;> simp [lower_apply]
    all_goals ring
theorem affine_alternating (x:k×k) : (affineLeibniz k).left x x=0 := by
  change lower k 0 (-x.2) x.1 x=0
  ext <;> simp [lower_apply]
  ring
theorem affine_actionRing_lower (f:Module.End k (k×k)) :
    f∈ActionRing (affineLeibniz k)↔∃ c b d:k,f=lower k c b d := by
  constructor
  · intro hf
    induction hf using Algebra.adjoin_induction with
    | mem f h =>
      obtain ⟨x,rfl⟩:=h
      exact ⟨0,-x.2,x.1,rfl⟩
    | algebraMap r=>exact ⟨r,0,r,lower_scalar k r⟩
    | add x y _ _ hx hy=>
      obtain ⟨c,b,d,rfl⟩:=hx
      obtain ⟨c',b',d',rfl⟩:=hy
      exact ⟨_,_,_,lower_add k c b d c' b' d'⟩
    | mul x y _ _ hx hy=>
      obtain ⟨c,b,d,rfl⟩:=hx
      obtain ⟨c',b',d',rfl⟩:=hy
      exact ⟨_,_,_,lower_mul k c b d c' b' d'⟩
  · rintro ⟨c,b,d,rfl⟩
    have h1:(algebraMap k (Module.End k (k×k))) c∈ActionRing (affineLeibniz k):=
      (ActionRing (affineLeibniz k)).algebraMap_mem c
    have h2:(affineLeibniz k).left (d-c,-b)∈ActionRing (affineLeibniz k):=Algebra.subset_adjoin ⟨_,rfl⟩
    have h:= (ActionRing (affineLeibniz k)).add_mem h1 h2
    have hh:(algebraMap k (Module.End k (k×k))) c+(affineLeibniz k).left (d-c,-b)=lower k c b d:=by
      change _+lower k 0 (- -b) (d-c)=_
      rw [lower_scalar,lower_add]
      simp
    rwa [hh] at h
theorem lower_diagonal (c b d:k) :
    ((lower k c b d (1,0)).1,(lower k c b d (0,1)).2)=(c,d) := by
  simp [lower_apply]
def affineDiag : ↥(ActionRing (affineLeibniz k))→+*(k×k) where
  toFun a:=( (a.val (1,0)).1,(a.val (0,1)).2 )
  map_zero':=by simp
  map_one':=by simp
  map_add' a b:=by
    obtain ⟨c,b₀,d,ha⟩:=(affine_actionRing_lower k a.val).1 a.property
    obtain ⟨c',b₀',d',hb⟩:=(affine_actionRing_lower k b.val).1 b.property
    change (((a.val+b.val) (1,0)).1,((a.val+b.val) (0,1)).2)=_
    simp [ha,hb,lower_apply]
  map_mul' a b:=by
    obtain ⟨c,b₀,d,ha⟩:=(affine_actionRing_lower k a.val).1 a.property
    obtain ⟨c',b₀',d',hb⟩:=(affine_actionRing_lower k b.val).1 b.property
    change (((a.val*b.val) (1,0)).1,((a.val*b.val) (0,1)).2)=_
    simp [ha,hb,lower_mul,lower_apply]
theorem affineDiag_surj : Function.Surjective (affineDiag k) := by
  rintro ⟨c,d⟩
  exact ⟨⟨lower k c 0 d,(affine_actionRing_lower k _).2 ⟨c,0,d,rfl⟩⟩,lower_diagonal k c 0 d⟩
theorem affineDiag_nilpotent (a:↥(ActionRing (affineLeibniz k))) (h:affineDiag k a=0) :
    a^2=0 := by
  obtain ⟨c,b,d,ha⟩:=(affine_actionRing_lower k a.val).1 a.property
  change ((a.val (1,0)).1,(a.val (0,1)).2)=0 at h
  rw [ha,lower_diagonal] at h
  have hc:c=0:=congrArg Prod.fst h
  have hd:d=0:=congrArg Prod.snd h
  apply Subtype.ext
  change a.val*a.val=0
  rw [ha,hc,hd,lower_mul]
  ext <;> simp [lower_apply]
def affineAlphabetDiag (a:Alphabet (affineLeibniz k)) : k×k :=
    affineDiag k ⟨a.val,alphabet_action_mem _ a⟩
theorem affineAlphabetDiag_value (x:k×k) : affineAlphabetDiag k (letter (affineLeibniz k) x)=(0,x.1) := by
  exact lower_diagonal k 0 (-x.2) x.1
theorem affineAlphabetDiag_range :
    Set.range (affineAlphabetDiag k)={v:k×k|v.1=0} := by
  ext v
  constructor
  · rintro ⟨a,rfl⟩
    obtain ⟨x,rfl⟩:=letter_surj (affineLeibniz k) a
    rw [affineAlphabetDiag_value]
    rfl
  · intro hv
    refine ⟨letter (affineLeibniz k) (v.2,0),?_⟩
    rw [affineAlphabetDiag_value]
    exact Prod.ext hv.symm rfl
theorem affineAlphabetDiag_card :
    Nat.card ↥(Set.range (affineAlphabetDiag k))=Nat.card k := by
  rw [affineAlphabetDiag_range]
  exact Nat.card_congr ⟨fun x=>x.val.2,fun u=>⟨(0,u),rfl⟩,
    fun x=>Subtype.ext (Prod.ext x.property.symm rfl),fun _=>rfl⟩
end Affine
end LeibnizSpectrum
#print axioms LeibnizSpectrum.commutator_left
#print axioms LeibnizSpectrum.letter_surj
#print axioms LeibnizSpectrum.coordinate_mem
#print axioms LeibnizSpectrum.operator_mem
#print axioms LeibnizSpectrum.operator_evaluate
#print axioms LeibnizSpectrum.coefficient_mem
#print axioms LeibnizSpectrum.evaluate_coefficients
#print axioms LeibnizSpectrum.representative_eval
#print axioms LeibnizSpectrum.coefficientsOf_injective
#print axioms LeibnizSpectrum.operatorRing_finite
#print axioms LeibnizSpectrum.term_card_upper
#print axioms LeibnizSpectrum.action_term
#print axioms LeibnizSpectrum.action_extra
#print axioms LeibnizSpectrum.actionRepresentative_eval
#print axioms LeibnizSpectrum.actionFunction_injective
#print axioms LeibnizSpectrum.termFunctions_finite
#print axioms LeibnizSpectrum.term_card_lower
#print axioms LeibnizSpectrum.alphabet_action_mem
#print axioms LeibnizSpectrum.embedOp_injective
#print axioms LeibnizSpectrum.embedOp_map
#print axioms LeibnizSpectrum.operatorRing_card_eq
#print axioms LeibnizSpectrum.actual_alphabet_card_upper
#print axioms LeibnizSpectrum.actual_alphabet_card_lower
#print axioms LeibnizSpectrum.repeatNat_scalarFree
#print axioms LeibnizSpectrum.repeatInt_scalarFree
#print axioms LeibnizSpectrum.eraseScalars_scalarFree
#print axioms LeibnizSpectrum.repeatNat_eval
#print axioms LeibnizSpectrum.repeatInt_eval
#print axioms LeibnizSpectrum.eraseScalars_eval
#print axioms LeibnizSpectrum.ordinaryFunctions_eq
#print axioms LeibnizSpectrum.ordinary_card_upper
#print axioms LeibnizSpectrum.ordinary_card_lower
#print axioms LeibnizSpectrum.int_adjoin_subring
#print axioms LeibnizSpectrum.integer_action_eq_subring
#print axioms LeibnizSpectrum.integer_operator_eq_subring
#print axioms LeibnizSpectrum.lower_apply
#print axioms LeibnizSpectrum.lower_add
#print axioms LeibnizSpectrum.lower_mul
#print axioms LeibnizSpectrum.lower_scalar
#print axioms LeibnizSpectrum.affine_alternating
#print axioms LeibnizSpectrum.affine_actionRing_lower
#print axioms LeibnizSpectrum.lower_diagonal
#print axioms LeibnizSpectrum.affineDiag_surj
#print axioms LeibnizSpectrum.affineDiag_nilpotent
#print axioms LeibnizSpectrum.affineAlphabetDiag_value
#print axioms LeibnizSpectrum.affineAlphabetDiag_range
#print axioms LeibnizSpectrum.affineAlphabetDiag_card
