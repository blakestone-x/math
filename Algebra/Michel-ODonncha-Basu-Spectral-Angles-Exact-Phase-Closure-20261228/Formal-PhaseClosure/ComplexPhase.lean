import PhaseClosure
import Mathlib.Analysis.SpecialFunctions.Complex.Arg
import Mathlib.Topology.Instances.AddCircle.Defs
import Mathlib.Order.Interval.Set.Infinite
import Mathlib.GroupTheory.OrderOfElement
import Mathlib.Tactic

namespace ComplexPhase
noncomputable section
open scoped Real BigOperators
open Set

abbrev LinePhase := AddCircle Real.pi

local instance : Fact (0<Real.pi) := ⟨Real.pi_pos⟩

theorem linePhase_infinite : Infinite LinePhase := by
  let f : Set.Ioo (0:ℝ) Real.pi→LinePhase := fun x=>(x:ℝ)
  have hI : Infinite (Set.Ioo (0:ℝ) Real.pi) := Set.Ioo.infinite Real.pi_pos
  letI := hI
  apply Infinite.of_injective f
  intro x y he
  apply Subtype.ext
  have hx : (x:ℝ)∈Set.Ico (0:ℝ) (0+Real.pi) := ⟨x.2.1.le,by simpa using x.2.2⟩
  have hy : (y:ℝ)∈Set.Ico (0:ℝ) (0+Real.pi) := ⟨y.2.1.le,by simpa using y.2.2⟩
  exact (AddCircle.coe_eq_coe_iff_of_mem_Ico hx hy).1 he

local instance : Infinite LinePhase := linePhase_infinite
local instance : DecidableEq LinePhase := Classical.decEq _

def linePhase (z : ℂ) : LinePhase := (Complex.arg z : LinePhase)

def rotation (t : ℝ) : ℂ := Complex.exp ((t:ℂ)*Complex.I)

theorem rotation_ne_zero (t : ℝ) : rotation t≠0 := Complex.exp_ne_zero _

theorem reduce_angle {x y : ℝ} (h : (x:Real.Angle)=(y:Real.Angle)) :
    (x:LinePhase)=(y:LinePhase) := by
  have hz : ((x-y:ℝ):Real.Angle)=0 := by
    rw [Real.Angle.coe_sub,h,sub_self]
  obtain ⟨n,hn⟩ := (AddCircle.coe_eq_zero_iff (2*Real.pi)).1 hz
  have hz' : ((x-y:ℝ):LinePhase)=0 := by
    refine (AddCircle.coe_eq_zero_iff Real.pi).2 ⟨2*n,?_⟩
    simp only [zsmul_eq_mul] at hn ⊢
    push_cast
    linarith
  exact sub_eq_zero.mp (by simpa only [AddCircle.coe_sub Real.pi] using hz')

theorem linePhase_mul {x y : ℂ} (hx : x≠0) (hy : y≠0) :
    linePhase (x*y)=linePhase x+linePhase y := by
  have h := Complex.arg_mul_coe_angle hx hy
  rw [← Real.Angle.coe_add] at h
  have he := reduce_angle h
  simpa only [linePhase,AddCircle.coe_add Real.pi] using he

theorem linePhase_div {x y : ℂ} (hx : x≠0) (hy : y≠0) :
    linePhase (x/y)=linePhase x-linePhase y := by
  have h := Complex.arg_div_coe_angle hx hy
  rw [← Real.Angle.coe_sub] at h
  have he := reduce_angle h
  simpa only [linePhase,AddCircle.coe_sub Real.pi] using he

theorem linePhase_rotation (t : ℝ) : linePhase (rotation t)=(t:LinePhase) := by
  apply reduce_angle
  unfold rotation
  have h := Complex.arg_cos_add_sin_mul_I_coe_angle (t:Real.Angle)
  rw [Complex.exp_mul_I]
  simpa [Real.Angle.cos_coe,Real.Angle.sin_coe,Complex.ofReal_cos,Complex.ofReal_sin] using h

theorem linePhase_surjective : ∀ p : LinePhase, ∃ z : ℂ,z≠0 ∧ linePhase z=p := by
  intro p
  obtain ⟨t,rfl⟩ := QuotientAddGroup.mk_surjective p
  exact ⟨rotation t,rotation_ne_zero t,linePhase_rotation t⟩

theorem linePhase_zero_iff {z : ℂ} (hz : z≠0) :
    linePhase z=0 ↔ z.im=0 := by
  unfold linePhase
  rw [AddCircle.coe_eq_zero_iff]
  have h : (∃ n : ℤ,n • Real.pi=Complex.arg z) ↔ Real.sin (Complex.arg z)=0 := by
    rw [Real.sin_eq_zero_iff]
    simp [zsmul_eq_mul]
  rw [h,Complex.sin_arg,div_eq_zero_iff]
  simp [hz]

theorem linePhase_equal_real {x y : ℂ} (hx : x≠0) (hy : y≠0) :
    linePhase x=linePhase y ↔ ∃ r : ℝ,x=(r:ℂ)*y := by
  have hdiv : x/y≠0 := div_ne_zero hx hy
  constructor
  · intro he
    have hz : linePhase (x/y)=0 := by rw [linePhase_div hx hy,he,sub_self]
    have hi := (linePhase_zero_iff hdiv).1 hz
    refine ⟨(x/y).re,?_⟩
    have hr : x/y=((x/y).re:ℂ) := by apply Complex.ext <;> simp [hi]
    calc
      x = (x/y)*y := (div_mul_cancel₀ x hy).symm
      _ = _ := congrArg (fun z : ℂ=>z*y) hr
  · rintro ⟨r,he⟩
    have h : x/y=(r:ℂ) := by rw [he,mul_div_cancel_right₀ _ hy]
    have hz : linePhase (x/y)=0 := (linePhase_zero_iff hdiv).2 (by simp [h])
    rw [linePhase_div hx hy,sub_eq_zero] at hz
    exact hz

theorem two_span {u v : ℂ} (hu : u≠0) (hv : v≠0)
    (h : linePhase u≠linePhase v) (w : ℂ) :
    ∃ a b : ℝ,w=(a:ℂ)*u+(b:ℂ)*v := by
  have him : (u/v).im≠0 := by
    intro hi
    have hz := (linePhase_zero_iff (div_ne_zero hu hv)).2 hi
    rw [linePhase_div hu hv,sub_eq_zero] at hz
    exact h hz
  let a := (w/v).im/(u/v).im
  let b := (w/v).re-a*(u/v).re
  have he : w/v=(a:ℂ)*(u/v)+(b:ℂ) := by
    apply Complex.ext
    · simp [Complex.mul_re,b]
    · simp [Complex.mul_im,a,him]
  refine ⟨a,b,?_⟩
  calc
    w = (w/v)*v := (div_mul_cancel₀ w hv).symm
    _ = _ := by rw [he,add_mul,mul_assoc,div_mul_cancel₀ _ hv]

variable {V : Type*} [Fintype V] [LinearOrder V]

def RowRealizable (S : Finset V) (z : V→ℂ) (w : ℂ) : Prop :=
  ∃ a : V→ℝ, (∑ j∈S,(a j:ℂ)*z j)=w

theorem row_from_phase (S : Finset V) (r : V) (hr : r∈S) (z : V→ℂ)
    (hz : ∀ j,z j≠0) (w : ℂ) (hw : w≠0)
    (h : (∀ j∈S,linePhase (z j)=linePhase (z r)) → linePhase w=linePhase (z r)) :
    RowRealizable S z w := by
  classical
  by_cases he : ∀ j∈S,linePhase (z j)=linePhase (z r)
  · obtain ⟨a,ha⟩ := (linePhase_equal_real hw (hz r)).1 (h he)
    refine ⟨fun j=>if j=r then a else 0,?_⟩
    simp [apply_ite,ite_mul,Finset.sum_ite_eq',hr,← ha]
  · push_neg at he
    obtain ⟨j,hj,hne⟩ := he
    obtain ⟨a,b,hab⟩ := two_span (hz j) (hz r) hne w
    let c := fun k : V=> (if k=j then a else 0)+(if k=r then b else 0)
    refine ⟨c,?_⟩
    have hne' : j≠r := fun h=>hne (congrArg (fun k=>linePhase (z k)) h)
    have hc : ∀ k, (c k:ℂ)*z k = (if k=j then (a:ℂ)*z k else 0)+(if k=r then (b:ℂ)*z k else 0) := by
      intro k
      by_cases h1 : k=j <;> by_cases h2 : k=r <;> simp [c,h1,h2,hne',hne'.symm,Complex.ofReal_add,add_mul]
    simp only [hc,Finset.sum_add_distrib,Finset.sum_ite_eq',hj,hr,if_true]
    exact hab.symm

theorem row_to_phase (S : Finset V) (r : V) (hr : r∈S) (z : V→ℂ)
    (hz : ∀ j,z j≠0) (w : ℂ) (hw : w≠0) (h : RowRealizable S z w)
    (he : ∀ j∈S,linePhase (z j)=linePhase (z r)) :
    linePhase w=linePhase (z r) := by
  classical
  obtain ⟨a,ha⟩ := h
  have H : ∀ j : V,∃ b : ℝ,j∈S → z j=(b:ℂ)*z r := by
    intro j
    by_cases hj : j∈S
    · obtain ⟨b,hb⟩ := (linePhase_equal_real (hz j) (hz r)).1 (he j hj)
      exact ⟨b,fun _=>hb⟩
    · exact ⟨0,fun h=>False.elim (hj h)⟩
  choose b hb using H
  apply (linePhase_equal_real hw (hz r)).2
  refine ⟨∑ j∈S,a j*b j,?_⟩
  calc
    w = ∑ j∈S,(a j:ℂ)*z j := ha.symm
    _ = ∑ j∈S,((a j*b j:ℝ):ℂ)*z r := by
      apply Finset.sum_congr rfl
      intro j hj
      rw [hb j hj,Complex.ofReal_mul,mul_assoc]
    _ = _ := by rw [←Finset.sum_mul,Complex.ofReal_sum]

theorem row_iff_phase (S : Finset V) (r : V) (hr : r∈S) (z : V→ℂ)
    (hz : ∀ j,z j≠0) (w : ℂ) (hw : w≠0) :
    RowRealizable S z w ↔
      ((∀ j∈S,linePhase (z j)=linePhase (z r)) → linePhase w=linePhase (z r)) :=
  ⟨fun h=>row_to_phase S r hr z hz w hw h,row_from_phase S r hr z hz w hw⟩

def MatrixRows (pred : V→Finset V) (lam : ℂ) (z : V→ℂ) : Prop :=
  ∃ M : V→V→ℝ, (∀ i j,j∉pred i → M i j=0) ∧
    ∀ i,(∑ j,(M i j:ℂ)*z j)=lam*z i

theorem matrix_rows_iff (pred : V→Finset V) (lam : ℂ) (z : V→ℂ) :
    MatrixRows pred lam z ↔ ∀ i,RowRealizable (pred i) z (lam*z i) := by
  classical
  constructor
  · rintro ⟨M,hs,he⟩ i
    refine ⟨M i,?_⟩
    rw [Finset.sum_subset (Finset.subset_univ (pred i))
      (fun j _ hj=>by simp [hs i j hj])]
    exact he i
  · intro h
    choose a ha using h
    let M := fun i j=>if j∈pred i then a i j else 0
    refine ⟨M,?_,?_⟩
    · intro i j hj
      simp [M,hj]
    · intro i
      have he : (∑ j,(M i j:ℂ)*z j)=∑ j∈pred i,(a i j:ℂ)*z j := by
        calc
          _ = ∑ j,if j∈pred i then (a i j:ℂ)*z j else 0 := by
            apply Finset.sum_congr rfl
            intro j hj
            by_cases h : j∈pred i <;> simp [M,h]
          _ = _ := by simp
      rw [he]
      exact ha i

def FullRealizable (pred : V→Finset V) (lam : ℂ) : Prop :=
  ∃ z : V→ℂ,(∀ i,z i≠0) ∧ MatrixRows pred lam z

theorem full_phase_iff (P : PhaseClosure.Pattern V) (t : ℝ) :
    FullRealizable P.pred (rotation t) ↔
      ∃ φ : V→LinePhase,PhaseClosure.Solves P (t:LinePhase) φ := by
  classical
  constructor
  · rintro ⟨z,hz,hM⟩
    let φ := fun i=>linePhase (z i)
    refine ⟨φ,?_⟩
    intro i hi
    have hrow := (matrix_rows_iff P.pred (rotation t) z).1 hM i
    have he := row_to_phase (P.pred i) (P.first i) (P.first_mem i) z hz _ (mul_ne_zero (rotation_ne_zero t) (hz i)) hrow hi
    rw [linePhase_mul (rotation_ne_zero t) (hz i),linePhase_rotation] at he
    change linePhase (z i)=linePhase (z (P.first i))-(t:LinePhase)
    calc
      _ = (t:LinePhase)+linePhase (z i)-(t:LinePhase) := by abel
      _ = _ := by rw [he]
  · rintro ⟨φ,hφ⟩
    have hp : ∀ i,∃ z:ℂ,z≠0 ∧ linePhase z=φ i := fun i=>linePhase_surjective (φ i)
    choose z hz hphase using hp
    refine ⟨z,hz,(matrix_rows_iff P.pred (rotation t) z).2 ?_⟩
    intro i
    apply row_from_phase (P.pred i) (P.first i) (P.first_mem i) z hz _ (mul_ne_zero (rotation_ne_zero t) (hz i))
    intro hi
    have he : φ i=φ (P.first i)-(t:LinePhase) := hφ i (by simpa only [hphase] using hi)
    rw [linePhase_mul (rotation_ne_zero t) (hz i),linePhase_rotation,hphase,hphase,he]
    abel

theorem solve_matrix_iff (P : PhaseClosure.Pattern V) (t : ℝ) :
    (∃ s,PhaseClosure.solve P (t:LinePhase)=some s) ↔ FullRealizable P.pred (rotation t) :=
  (PhaseClosure.solve_correct P (t:LinePhase)).trans (full_phase_iff P t).symm

theorem rational_order (r : ℚ) :
    addOrderOf (((r:ℝ)*Real.pi:ℝ):LinePhase)=r.den :=
  AddCircle.addOrderOf_coe_rat (p:=Real.pi)

theorem denominator_matrix_iff (P : PhaseClosure.Pattern V) (r s : ℚ)
    (h : r.den=s.den) :
    FullRealizable P.pred (rotation ((r:ℝ)*Real.pi)) ↔
    FullRealizable P.pred (rotation ((s:ℝ)*Real.pi)) := by
  have ho : addOrderOf (((r:ℝ)*Real.pi:ℝ):LinePhase)=addOrderOf (((s:ℝ)*Real.pi:ℝ):LinePhase) :=
    (rational_order r).trans (h.trans (rational_order s).symm)
  rw [← solve_matrix_iff,← solve_matrix_iff,PhaseClosure.solve_same_order P _ _ ho]

theorem irrational_order {t : ℝ} (h : Irrational (t/Real.pi)) :
    addOrderOf (t:LinePhase)=0 := by
  rw [addOrderOf_eq_zero_iff]
  exact (AddCircle.not_isOfFinAddOrder_iff_forall_rat_ne_div (p:=Real.pi)).2
    (fun q hq => h ⟨q,hq⟩)

theorem generic_matrix_iff (P : PhaseClosure.Pattern V) (t u : ℝ)
    (ht : addOrderOf (t:LinePhase)=0 ∨ Fintype.card V<addOrderOf (t:LinePhase))
    (hu : addOrderOf (u:LinePhase)=0 ∨ Fintype.card V<addOrderOf (u:LinePhase)) :
    FullRealizable P.pred (rotation t) ↔ FullRealizable P.pred (rotation u) := by
  rw [← solve_matrix_iff,← solve_matrix_iff,PhaseClosure.solve_generic_order P _ _ ht hu]

def support (z : V→ℂ) : Finset V := Finset.univ.filter fun i=>z i≠0

def GrowSupport (pred : V→Finset V) : Prop :=
  ∀ S : Finset V, S.Nonempty → S≠Finset.univ →
    ∃ i∉S,∃ j∈S,j∈pred i

def StronglyConnected (pred : V→Finset V) : Prop :=
  ∀ u v,Relation.ReflTransGen (fun j i=>j∈pred i) u v

theorem path_exit (pred : V→Finset V) (S : Finset V) {u v : V}
    (hu : u∈S) (hv : v∉S) (h : Relation.ReflTransGen (fun j i=>j∈pred i) u v) :
    ∃ i∉S,∃ j∈S,j∈pred i := by
  induction h with
  | refl => exact (hv hu).elim
  | @tail x y hstep hxy ih =>
    by_cases hx : x∈S
    · exact ⟨y,hv,x,hx,hxy⟩
    · exact ih hx

theorem strong_grows (pred : V→Finset V) (hc : StronglyConnected pred) :
    GrowSupport pred := by
  intro S hs hne
  obtain ⟨u,hu⟩ := hs
  have h : S.card<Fintype.card V := by
    have hss : S⊂(Finset.univ : Finset V) :=
      Finset.ssubset_iff_subset_ne.mpr ⟨Finset.subset_univ _,hne⟩
    simpa using Finset.card_lt_card hss
  obtain ⟨v,_,hv⟩ := Finset.exists_mem_notMem_of_card_lt_card
    (t := (Finset.univ : Finset V)) (by simpa using h)
  exact path_exit pred S hu hv (hc u v)

theorem extend_support (pred : V→Finset V) (lam : ℂ) (hl : lam≠0) (z : V→ℂ)
    (hM : MatrixRows pred lam z) (i j : V) (hi : z i=0) (hj : z j≠0) (hji : j∈pred i) :
    ∃ z' : V→ℂ, MatrixRows pred lam z' ∧ support z'=insert i (support z) := by
  classical
  let z' := fun v=>if v=i then z j/lam else z v
  have hne : j≠i := fun h=>hj (h ▸ hi)
  have hzi : z' i=z j/lam := by simp [z']
  have hzj : z' j=z j := by simp [z',hne]
  have hpos : z' i≠0 := by rw [hzi]; exact div_ne_zero hj hl
  have hother : ∀ v,v≠i → z' v=z v := by intro v hv; simp [z',hv]
  refine ⟨z',?_,?_⟩
  · apply (matrix_rows_iff pred lam z').2
    intro v
    by_cases hv : v=i
    · subst v
      refine ⟨fun k=>if k=j then 1 else 0,?_⟩
      simp [apply_ite,ite_mul,Finset.sum_ite_eq',hji,hzj,hzi,mul_div_cancel₀ _ hl,mul_comm]
    · obtain ⟨a,ha⟩ := (matrix_rows_iff pred lam z).1 hM v
      let b := fun k=>if k=i then 0 else a k
      refine ⟨b,?_⟩
      calc
        _ = ∑ k∈pred v,(a k:ℂ)*z k := by
          apply Finset.sum_congr rfl
          intro k hk
          by_cases hki : k=i
          · simp [b,hki,hi]
          · simp [b,hki,hother k hki]
        _ = _ := by rw [ha,hother v hv]
  · ext v
    by_cases hv : v=i
    · subst v
      simp [support,hpos]
    · simp [support,hv,hother v hv]

def Realizable (pred : V→Finset V) (lam : ℂ) : Prop :=
  ∃ z : V→ℂ,(∃ i,z i≠0) ∧ MatrixRows pred lam z

theorem full_support_growth (pred : V→Finset V) (lam : ℂ) (hl : lam≠0)
    (hg : GrowSupport pred) :
    Realizable pred lam → FullRealizable pred lam := by
  intro h
  obtain ⟨z,⟨i,hi⟩,hM⟩ := h
  have aux : ∀ n : ℕ,∀ z : V→ℂ,MatrixRows pred lam z →
      (support z).Nonempty → Fintype.card V-(support z).card=n →
      FullRealizable pred lam := by
    intro n
    induction n using Nat.strong_induction_on with
    | h n ih =>
      intro z hM hne hn
      by_cases he : support z=Finset.univ
      · refine ⟨z,?_,hM⟩
        intro v
        have h : v∈support z := by rw [he]; simp
        simpa [support] using h
      · obtain ⟨i,hi,j,hj,hji⟩ := hg (support z) hne he
        have hzi : z i=0 := by simpa [support] using hi
        have hzj : z j≠0 := by simpa [support] using hj
        obtain ⟨z',hM',hs⟩ := extend_support pred lam hl z hM i j hzi hzj hji
        have hcard := Finset.card_le_univ (support z')
        rw [hs,Finset.card_insert_of_notMem hi] at hcard
        have hdec : Fintype.card V-(support z').card<n := by
          rw [hs,Finset.card_insert_of_notMem hi]
          omega
        exact ih _ hdec z' hM' (by rw [hs]; exact Finset.insert_nonempty _ _) rfl
  exact aux _ z hM ⟨i,by simp [support,hi]⟩ rfl

theorem strong_realizable_iff_full [Nonempty V] (pred : V→Finset V) (lam : ℂ) (hl : lam≠0)
    (hc : StronglyConnected pred) :
    Realizable pred lam ↔ FullRealizable pred lam := by
  constructor
  · exact full_support_growth pred lam hl (strong_grows pred hc)
  · rintro ⟨z,hz,hM⟩
    obtain ⟨i⟩ := (inferInstance : Nonempty V)
    exact ⟨z,⟨i,hz i⟩,hM⟩

theorem strong_solver_correct [Nonempty V] (P : PhaseClosure.Pattern V) (hc : StronglyConnected P.pred)
    (t : ℝ) :
    (∃ s,PhaseClosure.solve P (t:LinePhase)=some s) ↔ Realizable P.pred (rotation t) :=
  (solve_matrix_iff P t).trans (strong_realizable_iff_full P.pred (rotation t) (rotation_ne_zero t) hc).symm

end
end ComplexPhase

#print axioms ComplexPhase.LinePhase
#print axioms ComplexPhase.linePhase_infinite
#print axioms ComplexPhase.linePhase
#print axioms ComplexPhase.rotation
#print axioms ComplexPhase.rotation_ne_zero
#print axioms ComplexPhase.reduce_angle
#print axioms ComplexPhase.linePhase_mul
#print axioms ComplexPhase.linePhase_div
#print axioms ComplexPhase.linePhase_rotation
#print axioms ComplexPhase.linePhase_surjective
#print axioms ComplexPhase.linePhase_zero_iff
#print axioms ComplexPhase.linePhase_equal_real
#print axioms ComplexPhase.two_span
#print axioms ComplexPhase.RowRealizable
#print axioms ComplexPhase.row_from_phase
#print axioms ComplexPhase.row_to_phase
#print axioms ComplexPhase.row_iff_phase
#print axioms ComplexPhase.MatrixRows
#print axioms ComplexPhase.matrix_rows_iff
#print axioms ComplexPhase.FullRealizable
#print axioms ComplexPhase.full_phase_iff
#print axioms ComplexPhase.solve_matrix_iff
#print axioms ComplexPhase.rational_order
#print axioms ComplexPhase.denominator_matrix_iff
#print axioms ComplexPhase.irrational_order
#print axioms ComplexPhase.generic_matrix_iff
#print axioms ComplexPhase.support
#print axioms ComplexPhase.GrowSupport
#print axioms ComplexPhase.StronglyConnected
#print axioms ComplexPhase.path_exit
#print axioms ComplexPhase.strong_grows
#print axioms ComplexPhase.extend_support
#print axioms ComplexPhase.Realizable
#print axioms ComplexPhase.full_support_growth
#print axioms ComplexPhase.strong_realizable_iff_full
#print axioms ComplexPhase.strong_solver_correct
