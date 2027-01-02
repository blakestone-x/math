import ProfileCancellation
import Cancellation
import Mathlib.RingTheory.PowerSeries.Order
import Mathlib.RingTheory.PowerSeries.Inverse
import Mathlib.Algebra.Polynomial.BigOperators
import Mathlib.Data.Nat.Choose.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity

universe uV

namespace TreeFirstLevel
open Finset Polynomial PowerSeries
open scoped BigOperators Polynomial PowerSeries
noncomputable section

def chooseWeight (R : Type*) [CommRing R] [Algebra ℚ R] (M a b : ℕ) : Polynomial R :=
  Polynomial.C (algebraMap ℚ R (1/((a.factorial:ℚ)*(b.factorial:ℚ)))) *
    TreeCancellation.touchedPoly R M a b

theorem chooseWeight_degree (R : Type*) [CommRing R] [Algebra ℚ R] (M a b : ℕ) :
    (chooseWeight R M a b).natDegree≤a+b :=
  (Polynomial.natDegree_C_mul_le _ _).trans (TreeCancellation.touched_degree R M a b)

theorem chooseWeight_eval (R : Type*) [CommRing R] [Algebra ℚ R] (M a b s:ℕ) (hs:s≤M) :
    (chooseWeight R M a b).eval (s:R) = ((M-s).choose a:R) * (s.choose b:R) := by
  unfold chooseWeight
  rw [Polynomial.eval_mul,Polynomial.eval_C,TreeCancellation.touched_eval R M a b s hs]
  have he : (1/((a.factorial:ℚ)*(b.factorial:ℚ))) *
      (((M-s).descFactorial a:ℚ)*(s.descFactorial b:ℚ)) =
      ((M-s).choose a:ℚ)*(s.choose b:ℚ) := by
    rw [Nat.descFactorial_eq_factorial_mul_choose,Nat.descFactorial_eq_factorial_mul_choose]
    push_cast
    have ha : (a.factorial:ℚ)≠0 := by positivity
    have hb : (b.factorial:ℚ)≠0 := by positivity
    field_simp
  simpa using congrArg (algebraMap ℚ R) he

theorem power_expand {R : Type*} [CommRing R] (A:PowerSeries R) (n M:ℕ) (h:n≤M) :
    A^n = ∑a∈range (M+1),(A-1)^a * PowerSeries.C (n.choose a:R) := by
  have hA : A=(A-1)+1 := by ring
  conv_lhs => rw [hA,add_pow]
  simp only [one_pow,mul_one, ←map_natCast PowerSeries.C]
  apply Finset.sum_subset (range_mono (Nat.succ_le_succ h))
  intro a ha hnot
  have hn:n<a := by
    rw [mem_range] at hnot
    omega
  simp [Nat.choose_eq_zero_of_lt hn]

theorem positive_power_product_vanishes {R : Type*} [CommRing R] (A B:PowerSeries R)
    (ha:PowerSeries.constantCoeff A=1) (hb:PowerSeries.constantCoeff B=1) (a b n:ℕ)
    (h:n<a+b) : PowerSeries.coeff n ((A-1)^a*(B-1)^b)=0 := by
  have ha0:PowerSeries.constantCoeff (A-1)=0 := by simp [ha]
  have hb0:PowerSeries.constantCoeff (B-1)=0 := by simp [hb]
  have ha':(a:ℕ∞)≤PowerSeries.order ((A-1)^a) := PowerSeries.le_order_pow_of_constantCoeff_eq_zero a ha0
  have hb':(b:ℕ∞)≤PowerSeries.order ((B-1)^b) := PowerSeries.le_order_pow_of_constantCoeff_eq_zero b hb0
  apply PowerSeries.coeff_of_lt_order
  exact lt_of_lt_of_le (show (n:ℕ∞)<(a:ℕ∞)+(b:ℕ∞) by exact_mod_cast h)
    ((add_le_add ha' hb').trans (PowerSeries.le_order_mul _ _))

def coeffPoly {R : Type*} [CommRing R] [Algebra ℚ R] (A B:PowerSeries R) (M n:ℕ) : Polynomial R :=
  ∑ a∈range (M+1), ∑ b∈range (M+1), if a+b≤n then
    Polynomial.C (PowerSeries.coeff n ((A-1)^a*(B-1)^b)) * chooseWeight R M a b else 0

theorem coeffPoly_degree {R : Type*} [CommRing R] [Algebra ℚ R] (A B:PowerSeries R) (M n:ℕ) :
    (coeffPoly A B M n).natDegree≤n := by
  unfold coeffPoly
  apply Polynomial.natDegree_sum_le_of_forall_le
  intro a ha
  apply Polynomial.natDegree_sum_le_of_forall_le
  intro b hb
  by_cases h:a+b≤n
  · rw [if_pos h]
    exact (Polynomial.natDegree_C_mul_le _ _).trans ((chooseWeight_degree R M a b).trans h)
  · simp [h]

theorem coeffPoly_eval {R : Type*} [CommRing R] [Algebra ℚ R] (A B:PowerSeries R)
    (ha:PowerSeries.constantCoeff A=1) (hb:PowerSeries.constantCoeff B=1) (M n s:ℕ) (hs:s≤M) :
    (coeffPoly A B M n).eval (s:R)=PowerSeries.coeff n (A^(M-s)*B^s) := by
  rw [power_expand A (M-s) M (by omega),power_expand B s M hs,Finset.sum_mul]
  simp_rw [Finset.mul_sum]
  unfold coeffPoly
  change (Polynomial.evalRingHom (s:R)) _ = _
  simp only [map_sum,apply_ite,Polynomial.coe_evalRingHom,Polynomial.eval_mul,Polynomial.eval_C,chooseWeight_eval R M _ _ _ hs,
    Polynomial.eval_zero]
  apply Finset.sum_congr rfl
  intro a ha'
  apply Finset.sum_congr rfl
  intro b hb'
  have he: ((A-1)^a * PowerSeries.C ((M-s).choose a:R)) *
      ((B-1)^b * PowerSeries.C (s.choose b:R)) =
      ((A-1)^a*(B-1)^b)*PowerSeries.C (((M-s).choose a:R)*(s.choose b:R)) := by
    rw [map_mul]; ring
  rw [he,PowerSeries.coeff_mul_C]
  by_cases h:a+b≤n
  · simp [h]
  · rw [if_neg h,positive_power_product_vanishes A B ha hb a b n (by omega),zero_mul]

#print axioms chooseWeight_degree
#print axioms chooseWeight_eval
#print axioms power_expand
#print axioms positive_power_product_vanishes
#print axioms coeffPoly_degree
#print axioms coeffPoly_eval
def readoutPoly {R S : Type*} [CommRing R] [CommRing S] [Algebra ℚ S] (f:R→+S)
    (A B:PowerSeries R) (M n:ℕ) : Polynomial S :=
  ∑ a∈range (M+1), ∑ b∈range (M+1), if a+b≤n then
    Polynomial.C (f (PowerSeries.coeff n ((A-1)^a*(B-1)^b))) * chooseWeight S M a b else 0

theorem readoutPoly_degree {R S : Type*} [CommRing R] [CommRing S] [Algebra ℚ S]
    (f:R→+S) (A B:PowerSeries R) (M n:ℕ) :
    (readoutPoly f A B M n).natDegree≤n := by
  unfold readoutPoly
  apply Polynomial.natDegree_sum_le_of_forall_le
  intro a ha
  apply Polynomial.natDegree_sum_le_of_forall_le
  intro b hb
  by_cases h:a+b≤n
  · rw [if_pos h]
    exact (Polynomial.natDegree_C_mul_le _ _).trans ((chooseWeight_degree S M a b).trans h)
  · simp [h]

theorem readout_nat_mul {R S : Type*} [CommRing R] [CommRing S]
    (f:R→+S) (x:R) (a b:ℕ) :
    f (x*((a:R)*(b:R))) = f x*((a:S)*(b:S)) := by
  rw [←Nat.cast_mul,←Nat.cast_mul,mul_comm x,mul_comm (f x),←nsmul_eq_mul,←nsmul_eq_mul,map_nsmul]

theorem readoutPoly_eval {R S : Type*} [CommRing R] [CommRing S] [Algebra ℚ S]
    (f:R→+S) (A B:PowerSeries R)
    (ha:PowerSeries.constantCoeff A=1) (hb:PowerSeries.constantCoeff B=1) (M n s:ℕ) (hs:s≤M) :
    (readoutPoly f A B M n).eval (s:S)=f (PowerSeries.coeff n (A^(M-s)*B^s)) := by
  rw [power_expand A (M-s) M (by omega),power_expand B s M hs,Finset.sum_mul]
  simp_rw [Finset.mul_sum]
  unfold readoutPoly
  change (Polynomial.evalRingHom (s:S)) _ = _
  simp only [map_sum,apply_ite,Polynomial.coe_evalRingHom,Polynomial.eval_mul,Polynomial.eval_C,chooseWeight_eval S M _ _ _ hs,
    Polynomial.eval_zero]
  apply Finset.sum_congr rfl
  intro a ha'
  apply Finset.sum_congr rfl
  intro b hb'
  have he: ((A-1)^a * PowerSeries.C ((M-s).choose a:R)) *
      ((B-1)^b * PowerSeries.C (s.choose b:R)) =
      ((A-1)^a*(B-1)^b)*PowerSeries.C (((M-s).choose a:R)*(s.choose b:R)) := by
    rw [map_mul]; ring
  rw [he,PowerSeries.coeff_mul_C,readout_nat_mul]
  by_cases h:a+b≤n
  · simp [h]
  · rw [if_neg h,positive_power_product_vanishes A B ha hb a b n (by omega),map_zero,zero_mul]

#print axioms readoutPoly_degree
#print axioms readout_nat_mul
#print axioms readoutPoly_eval

end
end TreeFirstLevel

namespace TreeFirstLevel
open TreeAllocation Finset Polynomial PowerSeries
open scoped BigOperators Polynomial PowerSeries
noncomputable section
attribute [local instance] Classical.propDecidable

theorem grading_const {L R : Type*} [CommRing R] (P:MvPolynomial L R)
    (h:MvPolynomial.constantCoeff P=1) :
    PowerSeries.constantCoeff (gradingHom P)=1 := by
  ext d
  rw [←PowerSeries.coeff_zero_eq_constantCoeff,grading_coeff,MvPolynomial.coeff_one]
  by_cases hd:d=0
  · subst d
    rw [if_pos (map_zero _),if_pos rfl]
    exact h
  · have hh:d.degree≠0 := fun h=>hd ((Finsupp.degree_eq_zero_iff d).mp h)
    simp [hh,Ne.symm hd]

def firstForestPoly {L R : Type*} [Fintype L] [CommRing R] [Algebra ℚ R]
    (P Q:MvPolynomial L R) (M:ℕ) (J:Finset L) : Polynomial R :=
  readoutPoly (MvPolynomial.coeffAddMonoidHom (mask J)) (gradingHom P) (gradingHom Q) M J.card

theorem firstForestPoly_degree {L R : Type*} [Fintype L] [CommRing R] [Algebra ℚ R]
    (P Q:MvPolynomial L R) (M:ℕ) (J:Finset L) :
    (firstForestPoly P Q M J).natDegree≤J.card :=
  readoutPoly_degree _ _ _ _ _

theorem firstForestPoly_eval {L R : Type*} [Fintype L] [CommRing R] [Algebra ℚ R]
    (P Q:MvPolynomial L R) (hP:MvPolynomial.constantCoeff P=1) (hQ:MvPolynomial.constantCoeff Q=1)
    (M:ℕ) (J:Finset L) (s:ℕ) (hs:s≤M) :
    (firstForestPoly P Q M J).eval (s:R)=MvPolynomial.coeff (mask J) (P^(M-s)*Q^s) := by
  unfold firstForestPoly
  rw [readoutPoly_eval _ _ _ (grading_const P hP) (grading_const Q hQ) M J.card s hs]
  rw [←map_pow,←map_pow,←map_mul]
  change MvPolynomial.coeff (mask J) (PowerSeries.coeff J.card (gradingHom (P^(M-s)*Q^s)))=_
  rw [grading_coeff,mask_degree,if_pos rfl]

theorem firstForestPoly_const {L R : Type*} [Fintype L] [CommRing R] [Algebra ℚ R]
    (P Q:MvPolynomial L R) (hP:MvPolynomial.constantCoeff P=1) (hQ:MvPolynomial.constantCoeff Q=1)
    (M:ℕ) : firstForestPoly P Q M ∅=1 := by
  have hh:=firstForestPoly_degree P Q M ∅
  rw [Finset.card_empty] at hh
  have he:=firstForestPoly_eval P Q hP hQ M ∅ 0 (by omega)
  have hm:mask (∅:Finset L)=0 := by ext i; simp [mask_apply]
  rw [hm,←MvPolynomial.constantCoeff_eq,map_mul,map_pow,map_pow,hP,hQ,one_pow,one_pow,mul_one] at he
  have hc:=Polynomial.eq_C_of_natDegree_le_zero hh
  rw [hc,Polynomial.eval_C] at he
  rw [hc,he,map_one]

#print axioms grading_const
#print axioms firstForestPoly_degree
#print axioms firstForestPoly_eval
#print axioms firstForestPoly_const
def profilePush {G H : Type*} (f:G→H) : MonoidAlgebra ℚ G →+ MonoidAlgebra ℚ H :=
  MonoidAlgebra.coeffAddEquiv.symm.toAddMonoidHom.comp
    ((Finsupp.mapDomain.addMonoidHom f).comp MonoidAlgebra.coeffAddEquiv.toAddMonoidHom)

theorem profilePush_basis {G H : Type*} [CommMonoid G] [CommMonoid H] (f:G→H) (g:G) :
    profilePush f (groupBasis g)=groupBasis (f g) := by
  change MonoidAlgebra.ofCoeff (Finsupp.mapDomain f (Finsupp.single g 1))=_
  rw [Finsupp.mapDomain_single]
  rfl

theorem profilePush_one {G H : Type*} [CommMonoid G] [CommMonoid H] (f:G→H) (h:f 1=1) :
    profilePush f 1=1 := by rw [←groupBasis_one,profilePush_basis,h,groupBasis_one]

def rootReadout {L G H : Type*} [Fintype L] [CommMonoid G] [CommMonoid H] (f:G→H) (J:Finset L) :
    MvPolynomial L (MonoidAlgebra ℚ G) →+ MonoidAlgebra ℚ H :=
  (profilePush f).comp (MvPolynomial.coeffAddMonoidHom (mask J))

def rootReadoutPoly {L G H : Type*} [Fintype L] [CommMonoid G] [CommMonoid H]
    (f:G→H) (P Q:MvPolynomial L (MonoidAlgebra ℚ G)) (M:ℕ) (J:Finset L) :
    Polynomial (MonoidAlgebra ℚ H) :=
  readoutPoly (rootReadout f J) (gradingHom P) (gradingHom Q) M J.card

theorem rootReadoutPoly_degree {L G H : Type*} [Fintype L] [CommMonoid G] [CommMonoid H]
    (f:G→H) (P Q:MvPolynomial L (MonoidAlgebra ℚ G)) (M:ℕ) (J:Finset L) :
    (rootReadoutPoly f P Q M J).natDegree≤J.card :=
  readoutPoly_degree _ _ _ _ _

theorem rootReadoutPoly_eval {L G H : Type*} [Fintype L] [CommMonoid G] [CommMonoid H]
    (f:G→H) (P Q:MvPolynomial L (MonoidAlgebra ℚ G))
    (hP:MvPolynomial.constantCoeff P=1) (hQ:MvPolynomial.constantCoeff Q=1)
    (M:ℕ) (J:Finset L) (s:ℕ) (hs:s≤M) :
    (rootReadoutPoly f P Q M J).eval (s:MonoidAlgebra ℚ H)=
      profilePush f (MvPolynomial.coeff (mask J) (P^(M-s)*Q^s)) := by
  unfold rootReadoutPoly
  rw [readoutPoly_eval _ _ _ (grading_const P hP) (grading_const Q hQ) M J.card s hs]
  rw [←map_pow,←map_pow,←map_mul]
  change profilePush f (MvPolynomial.coeff (mask J) (PowerSeries.coeff J.card (gradingHom (P^(M-s)*Q^s))))=_
  rw [grading_coeff,mask_degree,if_pos rfl]

def rootedProfilePoly {L G H : Type*} [Fintype L] [CommMonoid G] [CommMonoid H]
    (f0 f1:G→H) (P Q:MvPolynomial L (MonoidAlgebra ℚ G)) (M:ℕ) (J:Finset L) :
    Polynomial (MonoidAlgebra ℚ H) :=
  rootReadoutPoly f0 P Q M J + ∑l∈J, rootReadoutPoly f1 P Q M (J.erase l)

theorem rootedProfilePoly_degree {L G H : Type*} [Fintype L] [CommMonoid G] [CommMonoid H]
    (f0 f1:G→H) (P Q:MvPolynomial L (MonoidAlgebra ℚ G)) (M:ℕ) (J:Finset L) :
    (rootedProfilePoly f0 f1 P Q M J).natDegree≤J.card := by
  unfold rootedProfilePoly
  have hs:(∑l∈J,rootReadoutPoly f1 P Q M (J.erase l)).natDegree≤J.card := by
    apply Polynomial.natDegree_sum_le_of_forall_le
    intro l hl
    exact (rootReadoutPoly_degree _ _ _ _ _).trans (Finset.card_erase_le)
  simpa using Polynomial.natDegree_add_le_of_le (rootReadoutPoly_degree f0 P Q M J) hs

theorem rootedProfilePoly_eval {L G H : Type*} [Fintype L] [CommMonoid G] [CommMonoid H]
    (f0 f1:G→H) (P Q:MvPolynomial L (MonoidAlgebra ℚ G))
    (hP:MvPolynomial.constantCoeff P=1) (hQ:MvPolynomial.constantCoeff Q=1)
    (M:ℕ) (J:Finset L) (s:ℕ) (hs:s≤M) :
    (rootedProfilePoly f0 f1 P Q M J).eval (s:MonoidAlgebra ℚ H)=
      profilePush f0 (MvPolynomial.coeff (mask J) (P^(M-s)*Q^s))+
      ∑ l∈J, profilePush f1 (MvPolynomial.coeff (mask (J.erase l)) (P^(M-s)*Q^s)) := by
  unfold rootedProfilePoly
  change (Polynomial.evalRingHom (s:MonoidAlgebra ℚ H)) _ = _
  simp only [map_add,map_sum,Polynomial.coe_evalRingHom,rootReadoutPoly_eval _ _ _ hP hQ M _ s hs]

theorem rootedProfilePoly_const {L G H : Type*} [Fintype L] [CommMonoid G] [CommMonoid H]
    (f0 f1:G→H) (hf:f0 1=1) (P Q:MvPolynomial L (MonoidAlgebra ℚ G))
    (hP:MvPolynomial.constantCoeff P=1) (hQ:MvPolynomial.constantCoeff Q=1) (M:ℕ) :
    rootedProfilePoly f0 f1 P Q M ∅=1 := by
  have hh:=rootedProfilePoly_degree f0 f1 P Q M ∅
  rw [Finset.card_empty] at hh
  have he:=rootedProfilePoly_eval f0 f1 P Q hP hQ M ∅ 0 (by omega)
  have hm:mask (∅:Finset L)=0 := by ext i; simp [mask_apply]
  rw [hm,←MvPolynomial.constantCoeff_eq,map_mul,map_pow,map_pow,hP,hQ,one_pow,one_pow,mul_one,
    Finset.sum_empty,add_zero,profilePush_one f0 hf] at he
  have hc:=Polynomial.eq_C_of_natDegree_le_zero hh
  rw [hc,Polynomial.eval_C] at he
  rw [hc,he,map_one]

#print axioms profilePush_basis
#print axioms profilePush_one
#print axioms rootReadoutPoly_degree
#print axioms rootReadoutPoly_eval
#print axioms rootedProfilePoly_degree
#print axioms rootedProfilePoly_eval
#print axioms rootedProfilePoly_const

def rootMark {L : Type*} (o:Option L) : Partial L PUnit.{1} :=
  ⟨fun i=>if o=some i then some PUnit.unit else none,by
    intro i j v hi hj
    change (if o=some i then some PUnit.unit else none)=some v at hi
    change (if o=some j then some PUnit.unit else none)=some v at hj
    by_cases hi':o=some i <;> by_cases hj':o=some j <;> simp_all⟩

theorem rootMark_injective {L : Type*} : Function.Injective (@rootMark L) := by
  intro p q h
  cases p with
  | none=>
    cases q with
    | none=>rfl
    | some j=>
      have hh:=congrArg (fun f:Partial L PUnit.{1}=>f.1 j) h
      simp [rootMark] at hh
  | some i=>
    have hh:=congrArg (fun f:Partial L PUnit.{1}=>f.1 i) h
    cases q with
    | none=>simp [rootMark] at hh
    | some j=>
      by_cases he:i=j
      · simp [he]
      · simp [rootMark,Ne.symm he] at hh

theorem rootMark_surjective {L : Type*} : Function.Surjective (@rootMark L) := by
  intro f
  by_cases h:∃i,f.1 i=some PUnit.unit
  · obtain ⟨i,hi⟩:=h
    refine ⟨some i,?_⟩
    apply Subtype.ext
    funext j
    by_cases he:j=i
    · subst j; simp [rootMark,hi]
    · have hn:f.1 j=none := by
        cases hj:f.1 j with
        | none=>rfl
        | some v=>
          cases v
          exact False.elim (he (f.2 j i PUnit.unit hj hi))
      simp [rootMark,Ne.symm he,hn]
  · refine ⟨none,?_⟩
    apply Subtype.ext
    funext j
    have hn:f.1 j=none := by
      cases hj:f.1 j with
      | none=>rfl
      | some v=>cases v; exact False.elim (h ⟨j,hj⟩)
    simp [rootMark,hn]

def rootMarkEquiv (L:Type*) : Option L ≃ Partial L PUnit.{1} :=
  Equiv.ofBijective rootMark ⟨rootMark_injective,rootMark_surjective⟩

theorem support_rootMark_none {L : Type*} [Fintype L] :
    TreeAllocation.support (@rootMark L none)=∅ := by ext i; simp [mem_support,active,rootMark]

theorem support_rootMark_some {L : Type*} [Fintype L] (l:L) :
    TreeAllocation.support (rootMark (some l))={l} := by
  ext i
  rw [mem_support,Finset.mem_singleton]
  unfold active rootMark
  by_cases h:l=i
  · subst i; simp
  · simp [h,Ne.symm h]

theorem root_compatible_none {L W:Type*} [Fintype L] (f:Partial L W) (J:Finset L) :
    compatible (rootMark none) f ∧ TreeAllocation.support (rootMark none)∪TreeAllocation.support f=J ↔ TreeAllocation.support f=J := by
  rw [compatible_iff_disjoint,support_rootMark_none]
  simp

theorem root_compatible_some {L W:Type*} [Fintype L] (f:Partial L W) (J:Finset L) (l:L) :
    compatible (rootMark (some l)) f ∧ TreeAllocation.support (rootMark (some l))∪TreeAllocation.support f=J ↔
      l∈J ∧ TreeAllocation.support f=J.erase l := by
  rw [compatible_iff_disjoint,support_rootMark_some,Finset.disjoint_singleton_left]
  constructor
  · rintro ⟨hl,hJ⟩
    constructor
    · rw [←hJ]; simp
    · rw [←hJ]
      ext i
      simp only [Finset.mem_erase,Finset.mem_union,Finset.mem_singleton]
      by_cases hi:i=l
      · subst i; simp [hl]
      · simp [hi]
  · rintro ⟨hl,hf⟩
    rw [hf]
    constructor
    · simp
    · simpa only [Finset.singleton_union] using Finset.insert_erase hl

#print axioms rootMark_injective
#print axioms rootMark_surjective
#print axioms support_rootMark_none
#print axioms support_rootMark_some
#print axioms root_compatible_none
#print axioms root_compatible_some

def rootedProfile {L W G H : Type*} [Fintype L]
    (f0 f1:G→H) (p:Partial L W→G) (a:Partial L (PUnit.{1}⊕W)) : H :=
  if TreeAllocation.support (left a)=∅ then f0 (p (right a)) else f1 (p (right a))

theorem marked_sum_split {L V W R : Type*} [Fintype L] [Fintype V] [Fintype W] [AddCommMonoid R]
    (w:Partial L (V⊕W)→R) (J:Finset L) :
    (∑ a:Partial L (V⊕W), if TreeAllocation.support a=J then w a else 0)=
      ∑p:Partial L V × Partial L W,
        if compatible p.1 p.2 ∧ TreeAllocation.support p.1∪TreeAllocation.support p.2=J then w (merge p.1 p.2) else 0 := by
  rw [←Finset.sum_filter,←Finset.sum_filter]
  rw [←Finset.sum_subtype_eq_sum_filter,←Finset.sum_subtype_eq_sum_filter]
  simp only [Finset.subtype_univ]
  apply Fintype.sum_equiv (markedSplitEquiv J)
  intro x
  change w x.1 = w (merge (left x.1) (right x.1))
  rw [merge_split]

theorem root_none_sum {L W G H : Type*} [Fintype L] [Fintype W] [CommMonoid G] [CommMonoid H]
    (f0 f1:G→H) (p:Partial L W→G) (J:Finset L) :
    (∑f:Partial L W, if compatible (rootMark none) f ∧ TreeAllocation.support (rootMark none)∪TreeAllocation.support f=J then
      groupBasis (rootedProfile f0 f1 p (merge (rootMark none) f)) else 0)=
      profilePush f0 (MvPolynomial.coeff (mask J) (encoding (fun f=>groupBasis (p f)))) := by
  rw [coefficient_encoding,map_sum]
  apply Finset.sum_congr rfl
  intro f hf
  by_cases h:TreeAllocation.support f=J
  · have hc:compatible (rootMark none) f ∧ TreeAllocation.support (rootMark none)∪TreeAllocation.support f=J :=
      (root_compatible_none f J).2 h
    rw [if_pos hc,if_pos h,profilePush_basis]
    unfold rootedProfile
    rw [left_merge,right_merge _ _ hc.1,support_rootMark_none,if_pos rfl]
  · rw [if_neg (fun hh=>h ((root_compatible_none f J).1 hh)),if_neg h,map_zero]

theorem root_some_sum {L W G H : Type*} [Fintype L] [Fintype W] [CommMonoid G] [CommMonoid H]
    (f0 f1:G→H) (p:Partial L W→G) (J:Finset L) (l:L) :
    (∑f:Partial L W, if compatible (rootMark (some l)) f ∧ TreeAllocation.support (rootMark (some l))∪TreeAllocation.support f=J then
      groupBasis (rootedProfile f0 f1 p (merge (rootMark (some l)) f)) else 0)=
      if l∈J then profilePush f1 (MvPolynomial.coeff (mask (J.erase l)) (encoding (fun f=>groupBasis (p f)))) else 0 := by
  by_cases hl:l∈J
  · rw [if_pos hl,coefficient_encoding,map_sum]
    apply Finset.sum_congr rfl
    intro f hf
    by_cases h:TreeAllocation.support f=J.erase l
    · have hc:compatible (rootMark (some l)) f ∧ TreeAllocation.support (rootMark (some l))∪TreeAllocation.support f=J :=
        (root_compatible_some f J l).2 ⟨hl,h⟩
      rw [if_pos hc,if_pos h,profilePush_basis]
      unfold rootedProfile
      rw [left_merge,right_merge _ _ hc.1,support_rootMark_some,if_neg (Finset.singleton_ne_empty _)]
    · rw [if_neg (fun hh=>h ((root_compatible_some f J l).1 hh).2),if_neg h,map_zero]
  · rw [if_neg hl]
    apply Finset.sum_eq_zero
    intro f hf
    rw [if_neg (fun hh=>hl ((root_compatible_some f J l).1 hh).1)]

theorem rooted_distribution {L W G H : Type*} [Fintype L] [Fintype W] [CommMonoid G] [CommMonoid H]
    (f0 f1:G→H) (p:Partial L W→G) (J:Finset L) :
    MvPolynomial.coeff (mask J) (encoding (fun a=>groupBasis (rootedProfile f0 f1 p a))) =
      profilePush f0 (MvPolynomial.coeff (mask J) (encoding (fun f=>groupBasis (p f))))+
      ∑l∈J,profilePush f1 (MvPolynomial.coeff (mask (J.erase l)) (encoding (fun f=>groupBasis (p f)))) := by
  rw [coefficient_encoding,marked_sum_split,Fintype.sum_prod_type]
  let w : Partial L PUnit.{1}→MonoidAlgebra ℚ H := fun a=>
    ∑f:Partial L W, if compatible a f ∧ TreeAllocation.support a∪TreeAllocation.support f=J then
      groupBasis (rootedProfile f0 f1 p (merge a f)) else 0
  change (∑a:Partial L PUnit.{1},w a)=_
  rw [←(rootMarkEquiv L).sum_comp w,Fintype.sum_option]
  change w (rootMark none)+(∑l:L,w (rootMark (some l)))=_
  unfold w
  rw [root_none_sum]
  congr 1
  simp_rw [root_some_sum]
  rw [←Finset.sum_filter]
  congr 1
  ext l
  simp

#print axioms marked_sum_split
#print axioms root_none_sum
#print axioms root_some_sum
#print axioms rooted_distribution

def emptyPartial (L V : Type*) : Partial L V := ⟨fun _=>none,by simp⟩

theorem support_emptyPartial {L V:Type*} [Fintype L] :
    TreeAllocation.support (emptyPartial L V)=∅ := by
  ext i
  simp [emptyPartial,mem_support,active]

theorem support_empty_iff {L V:Type*} [Fintype L] (f:Partial L V) :
    TreeAllocation.support f=∅ ↔ f=emptyPartial L V := by
  constructor
  · intro h
    apply Subtype.ext
    funext i
    change f.1 i=none
    have hn:¬active f i := by rw [←mem_support,h]; simp
    unfold active at hn
    cases hf:f.1 i <;> simp_all
  · rintro rfl
    exact support_emptyPartial

theorem encoding_unmarked_const {L V G : Type*} [Fintype L] [Fintype V] [CommMonoid G]
    (p:Partial L V→G) (h:p (emptyPartial L V)=1) :
    MvPolynomial.constantCoeff (encoding (fun f=>groupBasis (p f)))=1 := by
  have hm:mask (∅:Finset L)=0 := by ext i; simp [mask_apply]
  rw [MvPolynomial.constantCoeff_eq,←hm,coefficient_encoding]
  simp only [support_empty_iff]
  simp [h,groupBasis_one]

def mixedProfile {L V G : Type*} (p0 p1:Partial L V→G) (M s i:ℕ) : Partial L V→G :=
  if i<M-s then p0 else p1

theorem mixed_product {R : Type*} [CommMonoid R] (a b:R) (M s:ℕ) (hs:s≤M) :
    (∏i∈range M, if i<M-s then a else b)=a^(M-s)*b^s := by
  have hM : M-s+s=M := Nat.sub_add_cancel hs
  have h1:(∏i∈range (M-s),if i<M-s then a else b)=a^(M-s) := by
    calc
      _ = ∏i∈range (M-s),a := by
        apply Finset.prod_congr rfl
        intro i hi
        rw [if_pos (mem_range.mp hi)]
      _ = _ := by simp
  have h2:(∏i∈range s,if M-s+i<M-s then a else b)=b^s := by
    calc
      _ = ∏i∈range s,b := by
        apply Finset.prod_congr rfl
        intro i hi
        rw [if_neg (by omega)]
      _ = _ := by simp
  calc
    _ = ∏i∈range (M-s+s), if i<M-s then a else b := by rw [hM]
    _ = _ := by rw [prod_range_add,h1,h2]

theorem mixed_encoding_coeff {L V G : Type*} [Fintype L] [Fintype V] [CommMonoid G]
    (p0 p1:Partial L V→G) (M s:ℕ) (hs:s≤M) (J:Finset L) :
    MvPolynomial.coeff (mask J)
      ((encoding (fun f=>groupBasis (p0 f)))^(M-s)*(encoding (fun f=>groupBasis (p1 f)))^s) =
      MvPolynomial.coeff (mask J)
        (encoding (fun f=>groupBasis (profileProduct (mixedProfile p0 p1 M s) M f))) := by
  have h:=many_branch_allocation (V:=fun _=>V) (fun i f=>groupBasis (mixedProfile p0 p1 M s i f)) M J
  have he : aggregate (V:=fun _=>V) (fun i f=>groupBasis (mixedProfile p0 p1 M s i f)) M =
      (fun f=>groupBasis (profileProduct (mixedProfile p0 p1 M s) M f)) :=
    funext (aggregate_groupBasis (mixedProfile p0 p1 M s) M)
  rw [he] at h
  have hm : (∏i∈range M,encoding (fun f=>groupBasis (mixedProfile p0 p1 M s i f)))=
      (encoding (fun f=>groupBasis (p0 f)))^(M-s)*(encoding (fun f=>groupBasis (p1 f)))^s := by
    rw [←mixed_product _ _ M s hs]
    apply Finset.prod_congr rfl
    intro i hi
    unfold mixedProfile
    split <;> rfl
  rw [hm] at h
  exact h

def firstLevelProfile {L V G H : Type*} [Fintype L] [CommMonoid G]
    (p0 p1:Partial L V→G) (f0 f1:G→H) (M s:ℕ) :
    Partial L (PUnit.{1} ⊕ vertexUnion (fun _=>V) M)→H :=
  rootedProfile f0 f1 (profileProduct (mixedProfile p0 p1 M s) M)

theorem firstLevel_injection_poly_eval {L V G H : Type*} [Fintype L] [Fintype V] [CommMonoid G] [CommMonoid H]
    (p0 p1:Partial L V→G) (h0:p0 (emptyPartial L V)=1) (h1:p1 (emptyPartial L V)=1)
    (f0 f1:G→H) (M s:ℕ) (hs:s≤M) (J:Finset L) :
    (rootedProfilePoly f0 f1 (encoding (fun f=>groupBasis (p0 f))) (encoding (fun f=>groupBasis (p1 f))) M J).eval
        (s:MonoidAlgebra ℚ H)=
      ∑e:J↪(PUnit.{1} ⊕ vertexUnion (fun _=>V) M),groupBasis (firstLevelProfile p0 p1 f0 f1 M s ((markedEquiv J).symm e).1) := by
  rw [←injection_encoding (fun a=>groupBasis (firstLevelProfile p0 p1 f0 f1 M s a)) J]
  unfold firstLevelProfile
  rw [rooted_distribution,rootedProfilePoly_eval _ _ _ _ (encoding_unmarked_const p0 h0) (encoding_unmarked_const p1 h1) M J s hs]
  simp_rw [mixed_encoding_coeff p0 p1 M s hs]

#print axioms support_emptyPartial
#print axioms support_empty_iff
#print axioms encoding_unmarked_const
#print axioms mixed_product
#print axioms mixed_encoding_coeff
#print axioms firstLevel_injection_poly_eval

theorem twoLevelForest_same_histogram {L V G H : Type*} [Fintype L] [Fintype V] [CommMonoid G] [CommMonoid H]
    (p0 p1:Partial L V→G) (h0:p0 (emptyPartial L V)=1) (h1:p1 (emptyPartial L V)=1)
    (f0 f1:G→H) (hf:f0 1=1) (M:ℕ) (J:Finset L) (hJ:J.card<M) (z:H) :
    parityCount (V:=fun _=>PUnit.{1} ⊕ vertexUnion (fun _=>V) M)
      (firstLevelProfile p0 p1 f0 f1 M) M true J z =
    parityCount (V:=fun _=>PUnit.{1} ⊕ vertexUnion (fun _=>V) M)
      (firstLevelProfile p0 p1 f0 f1 M) M false J z := by
  apply parity_forest_same_histogram _
    (rootedProfilePoly f0 f1 (encoding (fun f=>groupBasis (p0 f))) (encoding (fun f=>groupBasis (p1 f))) M)
  · exact rootedProfilePoly_const _ _ hf _ _ (encoding_unmarked_const p0 h0) (encoding_unmarked_const p1 h1) M
  · exact rootedProfilePoly_degree _ _ _ _ M
  · intro s hs K
    exact firstLevel_injection_poly_eval p0 p1 h0 h1 f0 f1 M s hs K
  · exact hJ

theorem forest_histogram_to_encoding {L H : Type*} [Fintype L] [CommMonoid H]
    {V:ℕ→Type*} [∀i,Fintype (V i)] (p:∀i,Partial L (V i)→H) (M:ℕ)
    (J:Finset L) (h:∀z:H,parityCount p M true J z=parityCount p M false J z) :
    MvPolynomial.coeff (mask J) (encoding (fun f=>groupBasis (parityProfile p M true f))) =
      MvPolynomial.coeff (mask J) (encoding (fun f=>groupBasis (parityProfile p M false f))) := by
  apply MonoidAlgebra.coeff_injective
  ext z
  change (MvPolynomial.coeff (mask J) (encoding (fun f=>groupBasis (parityProfile p M true f)))) z=
    (MvPolynomial.coeff (mask J) (encoding (fun f=>groupBasis (parityProfile p M false f)))) z
  rw [group_profile_count,group_profile_count]
  exact_mod_cast h z

theorem outerRoot_preserves {L H K : Type*} [Fintype L] [CommMonoid H] [CommMonoid K]
    {V W:Type*} [Fintype V] [Fintype W] (p:Partial L V→H) (q:Partial L W→H)
    (g0 g1:H→K) (M:ℕ) (J:Finset L) (hJ:J.card<M)
    (h:∀I:Finset L,I.card<M →
      MvPolynomial.coeff (mask I) (encoding (fun f=>groupBasis (p f))) =
        MvPolynomial.coeff (mask I) (encoding (fun f=>groupBasis (q f)))) :
    MvPolynomial.coeff (mask J) (encoding (fun f=>groupBasis (rootedProfile g0 g1 p f))) =
      MvPolynomial.coeff (mask J) (encoding (fun f=>groupBasis (rootedProfile g0 g1 q f))) := by
  rw [rooted_distribution,rooted_distribution,h J hJ]
  congr 1
  apply Finset.sum_congr rfl
  intro l hl
  rw [h (J.erase l) (Finset.card_erase_le.trans_lt hJ)]

def twoLevelRootProfile {L V G H K : Type*} [Fintype L] [CommMonoid G] [CommMonoid H]
    (p0 p1:Partial L V→G) (f0 f1:G→H) (g0 g1:H→K) (M:ℕ) (ε:Bool) :=
  rootedProfile g0 g1 (parityProfile (V:=fun _=>PUnit.{1} ⊕ vertexUnion (fun _=>V) M)
    (firstLevelProfile p0 p1 f0 f1 M) M ε)

theorem twoLevelRoot_same_histogram {L V G H K : Type*} [Fintype L] [Fintype V]
    [CommMonoid G] [CommMonoid H] [CommMonoid K]
    (p0 p1:Partial L V→G) (h0:p0 (emptyPartial L V)=1) (h1:p1 (emptyPartial L V)=1)
    (f0 f1:G→H) (hf:f0 1=1) (g0 g1:H→K) (M:ℕ) (J:Finset L) (hJ:J.card<M) (z:K) :
    ((MvPolynomial.coeff (mask J) (encoding (fun f=>groupBasis (twoLevelRootProfile p0 p1 f0 f1 g0 g1 M true f)))) z) =
    ((MvPolynomial.coeff (mask J) (encoding (fun f=>groupBasis (twoLevelRootProfile p0 p1 f0 f1 g0 g1 M false f)))) z) := by
  apply congrArg (fun a:MonoidAlgebra ℚ K=>a z)
  unfold twoLevelRootProfile
  apply outerRoot_preserves _ _ _ _ M J hJ
  intro I hI
  apply forest_histogram_to_encoding
  intro w
  exact twoLevelForest_same_histogram p0 p1 h0 h1 f0 f1 hf M I hI w

#print axioms twoLevelForest_same_histogram
#print axioms forest_histogram_to_encoding
#print axioms outerRoot_preserves
#print axioms twoLevelRoot_same_histogram

def fullVertexType (V:Type uV) (M:ℕ) (ε:Bool) : Type uV :=
  PUnit.{1} ⊕ vertexUnion (parityVertexTypes (fun _=>PUnit.{1} ⊕ vertexUnion (fun _=>V) M) M ε) (paritySize M ε)

instance fullVertexFintype (V:Type uV) [Fintype V] (M:ℕ) (ε:Bool) :
    Fintype (fullVertexType V M ε) := by unfold fullVertexType; infer_instance

def twoLevelCount {L V G H K : Type*} [Fintype L] [Fintype V] [CommMonoid G] [CommMonoid H]
    (p0 p1:Partial L V→G) (f0 f1:G→H) (g0 g1:H→K) (M:ℕ) (ε:Bool) (J:Finset L) (z:K) :
    ℕ :=
  ((univ:Finset (Partial L (fullVertexType V M ε))).filter
    (fun f=>TreeAllocation.support f=J ∧ twoLevelRootProfile p0 p1 f0 f1 g0 g1 M ε f=z)).card

theorem twoLevelRoot_same_integer_counts {L V G H K : Type*} [Fintype L] [Fintype V]
    [CommMonoid G] [CommMonoid H] [CommMonoid K]
    (p0 p1:Partial L V→G) (h0:p0 (emptyPartial L V)=1) (h1:p1 (emptyPartial L V)=1)
    (f0 f1:G→H) (hf:f0 1=1) (g0 g1:H→K) (M:ℕ) (J:Finset L) (hJ:J.card<M) (z:K) :
    twoLevelCount p0 p1 f0 f1 g0 g1 M true J z =
      twoLevelCount p0 p1 f0 f1 g0 g1 M false J z := by
  have h:=twoLevelRoot_same_histogram p0 p1 h0 h1 f0 f1 hf g0 g1 M J hJ z
  rw [group_profile_count,group_profile_count] at h
  exact_mod_cast h

#print axioms twoLevelRoot_same_integer_counts

end
end TreeFirstLevel
